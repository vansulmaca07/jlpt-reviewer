import { supabase } from '../supabaseClient'

export const CAPTURE_SOURCES = [
  { value: 'reading', label: 'Reading' },
  { value: 'listening', label: 'Listening' },
  { value: 'class', label: 'Class' },
  { value: 'mimikara', label: 'Mimikara' },
  { value: 'other', label: 'Other' },
]

export function sourceLabel(value) {
  return CAPTURE_SOURCES.find(s => s.value === value)?.label || value
}

const VOCAB_FIELDS = `id, word, reading, meaning, word_type_id, jlpt_level_id,
  word_types(type_name), jlpt_levels(level),
  vocabulary_books(book_id, lesson_number, books(id, book_name)),
  example_sentences(id, japanese_sentence, english_translation)`

// ============================================================
// LOOKUP DATA
// ============================================================

export async function loadLookupTables() {
  const [{ data: types, error: tErr }, { data: levels, error: lErr }] = await Promise.all([
    supabase.from('word_types').select('id, type_name').order('id'),
    supabase.from('jlpt_levels').select('id, level').order('id'),
  ])
  if (tErr) throw tErr
  if (lErr) throw lErr
  return { wordTypes: types || [], jlptLevels: levels || [] }
}

// Existing vocabulary whose word OR reading matches exactly.
export async function findExistingVocab(text) {
  const t = (text || '').trim()
  if (!t) return []
  const [byWord, byReading] = await Promise.all([
    supabase.from('vocabulary').select(VOCAB_FIELDS).eq('word', t).limit(10),
    supabase.from('vocabulary').select(VOCAB_FIELDS).eq('reading', t).limit(10),
  ])
  if (byWord.error) throw byWord.error
  if (byReading.error) throw byReading.error
  const map = new Map()
  for (const v of [...(byWord.data || []), ...(byReading.data || [])]) map.set(v.id, v)
  return [...map.values()]
}

// SRS state for these words: Map(vocab_id → { state, suspended })
export async function getSrsStatus(userId, vocabIds) {
  if (!userId || !vocabIds.length) return new Map()
  const { data, error } = await supabase.from('srs_cards')
    .select('vocab_id, state, suspended').eq('user_id', userId).in('vocab_id', vocabIds)
  if (error) throw error
  return new Map((data || []).map(r => [r.vocab_id, r]))
}

// ============================================================
// SAVE
// ============================================================

async function insertVocab(draft) {
  const { data, error } = await supabase.from('vocabulary').insert({
    word: draft.word.trim(),
    reading: draft.reading.trim(),
    meaning: draft.meaning.trim(),
    word_type_id: draft.word_type_id || null,
    jlpt_level_id: draft.jlpt_level_id || null,
  }).select('id').single()
  if (error) throw error

  const examples = (draft.examples || []).filter(e => e.japanese?.trim())
  if (examples.length) {
    const { error: exError } = await supabase.from('example_sentences').insert(examples.map(e => ({
      vocab_id: data.id,
      japanese_sentence: e.japanese.trim(),
      english_translation: (e.english || '').trim(),
    })))
    if (exError) console.error('example_sentences insert error:', exError)
  }
  return data.id
}

async function upsertEncounter(userId, vocabId, { source, contextSentence, contextMeaning }) {
  const { data: existing, error: selError } = await supabase.from('encountered_words')
    .select('id, encounter_count').eq('user_id', userId).eq('vocab_id', vocabId).maybeSingle()
  if (selError) throw selError

  const now = new Date().toISOString()
  if (existing) {
    const patch = { encounter_count: existing.encounter_count + 1, last_seen_at: now, source }
    if (contextSentence) {
      patch.context_sentence = contextSentence
      patch.context_meaning = contextMeaning || null
    }
    const { error } = await supabase.from('encountered_words').update(patch).eq('id', existing.id)
    if (error) throw error
    return { repeat: true, count: patch.encounter_count }
  }

  const { error } = await supabase.from('encountered_words').insert({
    user_id: userId,
    vocab_id: vocabId,
    source,
    context_sentence: contextSentence || null,
    context_meaning: contextSentence ? (contextMeaning || null) : null,
  })
  if (error) throw error
  return { repeat: false, count: 1 }
}

/**
 * Save a captured word.
 * - vocabId given → existing word, only the encounter is recorded.
 * - draft given → new word; checked once more against the DB (dictionary form) before inserting.
 */
export async function saveCapture({ userId, vocabId = null, draft = null, source, contextSentence, contextMeaning, unsuspend = false }) {
  let id = vocabId
  let created = false

  if (!id) {
    const matches = await findExistingVocab(draft.word)
    const same = matches.find(m => m.word === draft.word.trim() && m.reading === draft.reading.trim())
      || matches.find(m => m.word === draft.word.trim())
    if (same) {
      id = same.id
    } else {
      id = await insertVocab(draft)
      created = true
    }
  }

  const encounter = await upsertEncounter(userId, id, { source, contextSentence: contextSentence?.trim() || '', contextMeaning })

  if (unsuspend) {
    const { error } = await supabase.from('srs_cards')
      .update({ suspended: false, updated_at: new Date().toISOString() })
      .eq('user_id', userId).eq('vocab_id', id)
    if (error) console.error('unsuspend error:', error)
  }

  return { vocabId: id, created, ...encounter }
}

// ============================================================
// MY WORDS
// ============================================================

export async function listMyWords(userId) {
  const { data, error } = await supabase.from('encountered_words')
    .select(`id, vocab_id, source, context_sentence, context_meaning, encounter_count, created_at, last_seen_at, vocabulary(${VOCAB_FIELDS})`)
    .eq('user_id', userId)
    .order('created_at', { ascending: false })
  if (error) throw error
  const rows = (data || []).filter(r => r.vocabulary)
  const status = await getSrsStatus(userId, rows.map(r => r.vocab_id))
  return rows.map(r => ({ ...r, srs: status.get(r.vocab_id) || null }))
}

// Removes only the capture record — the word and its SRS progress stay.
export async function deleteMyWord(encounterId) {
  const { error } = await supabase.from('encountered_words').delete().eq('id', encounterId)
  if (error) throw error
}

export async function updateVocabBasics(vocabId, { reading, meaning }) {
  const { error } = await supabase.from('vocabulary')
    .update({ reading: reading.trim(), meaning: meaning.trim() }).eq('id', vocabId)
  if (error) throw error
}
