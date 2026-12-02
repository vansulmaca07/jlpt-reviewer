import { useEffect, useRef, useState } from 'react'
import {
  Box, Fab, Dialog, DialogTitle, DialogContent, DialogActions, IconButton, Typography,
  TextField, Button, Chip, CircularProgress, Alert, Snackbar, MenuItem, Switch,
  FormControlLabel, Divider, List, ListItemButton, ListItemText, useMediaQuery, useTheme
} from '@mui/material'
import AddIcon from '@mui/icons-material/Add'
import CloseIcon from '@mui/icons-material/Close'
import ArrowBackIcon from '@mui/icons-material/ArrowBack'
import StarIcon from '@mui/icons-material/Star'
import { enrichWord } from '../utils/geminiService'
import {
  CAPTURE_SOURCES, loadLookupTables, findExistingVocab, getSrsStatus, saveCapture
} from '../utils/captureService'
import { formatLesson } from '../utils/srsService'

const SOURCE_STORAGE_KEY = 'wordCapture.source'
const STATE_LABEL = { 0: 'New', 1: 'Learning', 2: 'Review', 3: 'Relearning' }

function readStoredSource() {
  try { return localStorage.getItem(SOURCE_STORAGE_KEY) || 'reading' } catch { return 'reading' }
}

function storeSource(value) {
  try { localStorage.setItem(SOURCE_STORAGE_KEY, value) } catch { /* storage blocked */ }
}

function emptyDraft(word = '') {
  return { word, reading: '', meaning: '', word_type_id: '', jlpt_level_id: '', examples: [] }
}

function bookLabels(vocab) {
  return (vocab?.vocabulary_books || [])
    .filter(vb => vb.books?.book_name)
    .map(vb => `${vb.books.book_name}${vb.lesson_number ? ' ' + formatLesson(vb.lesson_number, vb.books) : ''}`)
}

function srsLine(srs) {
  if (!srs) return 'Papasok sa SRS bilang new card (una sa queue).'
  if (srs.suspended) return 'Naka-mark na "Known" ito sa SRS.'
  return `Nasa SRS na (${STATE_LABEL[srs.state] || 'In SRS'}) — +1 encounter lang ang itatala.`
}

function WordCapture({ userId, onSaved }) {
  const theme = useTheme()
  const isMobile = useMediaQuery(theme.breakpoints.down('sm'))

  const [open, setOpen] = useState(false)
  const [step, setStep] = useState('input') // input | loading | choose | preview
  const [word, setWord] = useState('')
  const [sentence, setSentence] = useState('')
  const [source, setSource] = useState(readStoredSource)
  const [tables, setTables] = useState(null)
  const [error, setError] = useState('')

  const [choices, setChoices] = useState([])      // [{ kind: 'existing', vocab, srs } | { kind: 'gemini', cand }]
  const [bestIndex, setBestIndex] = useState(0)
  const [contextMeaning, setContextMeaning] = useState(null)
  const [isGrammar, setIsGrammar] = useState(false)

  const [selected, setSelected] = useState(null)  // { kind: 'existing', vocab, srs } | { kind: 'new' }
  const [draft, setDraft] = useState(emptyDraft())
  const [unsuspend, setUnsuspend] = useState(true)
  const [saving, setSaving] = useState(false)
  const [toast, setToast] = useState('')

  const wordRef = useRef(null)

  useEffect(() => {
    if (!open || tables) return
    loadLookupTables().then(setTables).catch(err => {
      console.error('loadLookupTables error:', err)
      setTables({ wordTypes: [], jlptLevels: [] })
    })
  }, [open, tables])

  if (!userId) return null

  function resetForNext() {
    setStep('input')
    setWord('')
    setSentence('')
    setError('')
    setChoices([])
    setBestIndex(0)
    setContextMeaning(null)
    setIsGrammar(false)
    setSelected(null)
    setDraft(emptyDraft())
    setUnsuspend(true)
    setTimeout(() => wordRef.current?.focus(), 50)
  }

  function close() {
    setOpen(false)
    resetForNext()
  }

  function chooseSource(value) {
    setSource(value)
    storeSource(value)
  }

  function selectExisting(vocab, srs) {
    setSelected({ kind: 'existing', vocab, srs })
    setUnsuspend(true)
    setStep('preview')
  }

  function draftFromCandidate(cand) {
    const t = tables || { wordTypes: [], jlptLevels: [] }
    return {
      word: cand.word,
      reading: cand.reading,
      meaning: cand.meaning,
      word_type_id: t.wordTypes.find(w => w.type_name === cand.word_type)?.id ?? '',
      jlpt_level_id: t.jlptLevels.find(l => l.level === cand.jlpt_level)?.id ?? '',
      examples: cand.examples || [],
    }
  }

  async function pickCandidate(cand) {
    // Gemini may return the dictionary form of what was typed — check the DB again for it.
    try {
      const matches = await findExistingVocab(cand.word)
      const same = matches.find(m => m.word === cand.word && m.reading === cand.reading) || matches.find(m => m.word === cand.word)
      if (same) {
        const status = await getSrsStatus(userId, [same.id])
        selectExisting(same, status.get(same.id) || null)
        return
      }
    } catch (err) {
      console.error('dedupe check error:', err)
    }
    setSelected({ kind: 'new' })
    setDraft(draftFromCandidate(cand))
    setStep('preview')
  }

  function manualEntry() {
    setSelected({ kind: 'new' })
    setDraft(emptyDraft(word.trim()))
    setError(prev => prev || 'Punan mo nang manual ang reading at meaning.')
    setStep('preview')
  }

  async function runGemini() {
    setStep('loading')
    setError('')
    try {
      const res = await enrichWord({
        word: word.trim(),
        sentence: sentence.trim(),
        wordTypes: (tables?.wordTypes || []).map(t => t.type_name),
      })
      setContextMeaning(res.context_meaning)
      setIsGrammar(res.is_grammar)
      if (!res.candidates.length) {
        setError('Walang nahanap si Gemini. Punan mo nang manual.')
        manualEntry()
        return
      }
      if (res.candidates.length === 1) {
        await pickCandidate(res.candidates[0])
        return
      }
      setChoices(res.candidates.map(cand => ({ kind: 'gemini', cand })))
      setBestIndex(res.best_index)
      setStep('choose')
    } catch (err) {
      console.error('enrichWord error:', err)
      setError(`Hindi naabot si Gemini (${err.message}). Subukan ulit o punan nang manual.`)
      setStep('input')
    }
  }

  async function lookUp() {
    const w = word.trim()
    if (!w) return
    setStep('loading')
    setError('')
    try {
      const existing = await findExistingVocab(w)
      if (existing.length) {
        const status = await getSrsStatus(userId, existing.map(v => v.id))
        if (existing.length === 1) {
          selectExisting(existing[0], status.get(existing[0].id) || null)
        } else {
          setChoices(existing.map(vocab => ({ kind: 'existing', vocab, srs: status.get(vocab.id) || null })))
          setBestIndex(-1)
          setStep('choose')
        }
        return
      }
    } catch (err) {
      console.error('findExistingVocab error:', err)
    }
    await runGemini()
  }

  async function handleSave() {
    setError('')
    if (selected?.kind === 'new' && (!draft.word.trim() || !draft.reading.trim() || !draft.meaning.trim())) {
      setError('Kailangan ang word, reading, at meaning.')
      return
    }
    setSaving(true)
    try {
      const res = await saveCapture({
        userId,
        vocabId: selected.kind === 'existing' ? selected.vocab.id : null,
        draft: selected.kind === 'new' ? draft : null,
        source,
        contextSentence: sentence,
        contextMeaning,
        unsuspend: selected.kind === 'existing' && selected.srs?.suspended && unsuspend,
      })
      const shown = selected.kind === 'existing' ? selected.vocab.word : draft.word
      setToast(res.repeat ? `${shown} ×${res.count} · na-update` : `${shown} added · nasa SRS queue na`)
      onSaved?.()
      resetForNext()
    } catch (err) {
      console.error('saveCapture error:', err)
      const hint = /encountered_words/.test(err?.message || '') ? ' I-run muna ang migration 34 sa Supabase.' : ''
      setError(`Hindi na-save: ${err.message}.${hint}`)
    } finally {
      setSaving(false)
    }
  }

  function onWordKeyDown(e) {
    // Japanese IME: Enter confirms the composition first — don't submit on that one.
    if (e.key === 'Enter' && !e.nativeEvent.isComposing && e.keyCode !== 229) {
      e.preventDefault()
      lookUp()
    }
  }

  const updateDraft = patch => setDraft(d => ({ ...d, ...patch }))

  // ---------- RENDER PIECES ----------

  const inputStep = (
    <Box display="flex" flexDirection="column" gap={1.5} pt={0.5}>
      <TextField
        inputRef={wordRef} autoFocus label="Word (kanji o kana)" value={word} required
        onChange={e => setWord(e.target.value)} onKeyDown={onWordKeyDown}
        inputProps={{ lang: 'ja', style: { fontSize: 20 } }}
      />
      <TextField
        label="Sentence (optional)" value={sentence} multiline minRows={2}
        onChange={e => setSentence(e.target.value)} inputProps={{ lang: 'ja' }}
        helperText="Kung saan mo nakita — para makuha ang tamang meaning"
      />
      <Box>
        <Typography fontSize="12px" color="text.secondary" mb={0.5}>Source</Typography>
        <Box display="flex" flexWrap="wrap" gap={0.75}>
          {CAPTURE_SOURCES.map(s => (
            <Chip key={s.value} label={s.label} size="small" clickable
              color={source === s.value ? 'primary' : 'default'}
              variant={source === s.value ? 'filled' : 'outlined'}
              onClick={() => chooseSource(s.value)} />
          ))}
        </Box>
      </Box>
      {error && (
        <Alert severity="warning" action={word.trim() ? <Button size="small" onClick={manualEntry}>Manual</Button> : null}>
          {error}
        </Alert>
      )}
    </Box>
  )

  const loadingStep = (
    <Box textAlign="center" py={5}>
      <CircularProgress size={28} />
      <Typography fontSize="12px" color="text.secondary" mt={1.5}>Hinahanap ang 「{word.trim()}」…</Typography>
    </Box>
  )

  const chooseStep = (
    <Box>
      <Typography fontSize="14px" mb={1}>
        「{word.trim()}」 — alin dito?
      </Typography>
      <List dense disablePadding>
        {choices.map((c, i) => {
          const v = c.kind === 'existing' ? c.vocab : c.cand
          const books = c.kind === 'existing' ? bookLabels(c.vocab) : []
          return (
            <ListItemButton key={i} divider
              onClick={() => (c.kind === 'existing' ? selectExisting(c.vocab, c.srs) : pickCandidate(c.cand))}>
              <ListItemText
                primary={
                  <Box display="flex" alignItems="center" gap={1}>
                    <Typography fontSize="18px" fontWeight={600} lang="ja">{v.word}</Typography>
                    <Typography fontSize="13px" color="text.secondary" lang="ja">{v.reading}</Typography>
                    {i === bestIndex && <Chip icon={<StarIcon />} label="likely" size="small" color="warning" variant="outlined" />}
                    {c.kind === 'existing' && <Chip label="IN DB" size="small" color="success" variant="outlined" />}
                  </Box>
                }
                secondary={[v.meaning, ...books].filter(Boolean).join(' · ')}
              />
            </ListItemButton>
          )
        })}
      </List>
      {choices[0]?.kind === 'existing' && (
        <Button size="small" sx={{ mt: 1 }} onClick={runGemini}>Wala rito — itanong kay Gemini</Button>
      )}
    </Box>
  )

  function renderExistingPreview() {
    const { vocab, srs } = selected
    const books = bookLabels(vocab)
    return (
      <Box>
        <Box display="flex" gap={0.75} flexWrap="wrap" mb={1.5}>
          <Chip label={books.length ? `IN DB · ${books.join(', ')}` : 'IN DB'} size="small" color="success" variant="outlined" />
          {vocab.jlpt_levels?.level && <Chip label={vocab.jlpt_levels.level} size="small" variant="outlined" />}
        </Box>
        <Typography fontSize="30px" fontWeight={700} lang="ja" lineHeight={1.2}>{vocab.word}</Typography>
        <Typography fontSize="16px" color="text.secondary" lang="ja" mb={1}>{vocab.reading}</Typography>
        <Typography fontSize="15px" mb={0.5}>{vocab.meaning}</Typography>
        {vocab.word_types?.type_name && <Typography fontSize="12px" color="text.secondary">{vocab.word_types.type_name}</Typography>}
        <Divider sx={{ my: 1.5 }} />
        <Typography fontSize="12px" color="text.secondary">{srsLine(srs)}</Typography>
        {srs?.suspended && (
          <FormControlLabel sx={{ mt: 0.5 }}
            control={<Switch size="small" checked={unsuspend} onChange={e => setUnsuspend(e.target.checked)} />}
            label={<Typography fontSize="13px">Ibalik sa SRS</Typography>} />
        )}
        {vocab.example_sentences?.[0] && (
          <Box mt={1.5}>
            <Typography fontSize="12px" color="text.secondary" mb={0.5}>Example</Typography>
            <Typography fontSize="14px" lang="ja">{vocab.example_sentences[0].japanese_sentence}</Typography>
            <Typography fontSize="12px" color="text.secondary">{vocab.example_sentences[0].english_translation}</Typography>
          </Box>
        )}
      </Box>
    )
  }

  function renderNewPreview() {
    const t = tables || { wordTypes: [], jlptLevels: [] }
    return (
      <Box display="flex" flexDirection="column" gap={1.25}>
        <Box display="flex" gap={0.75}>
          <Chip label="NEW" size="small" color="primary" variant="outlined" />
        </Box>
        <Box display="flex" gap={1}>
          <TextField label="Word" value={draft.word} size="small" sx={{ flex: 1 }}
            onChange={e => updateDraft({ word: e.target.value })} inputProps={{ lang: 'ja', style: { fontSize: 18 } }} />
          <TextField label="Reading" value={draft.reading} size="small" sx={{ flex: 1 }}
            onChange={e => updateDraft({ reading: e.target.value })} inputProps={{ lang: 'ja' }} />
        </Box>
        <TextField label="Meaning" value={draft.meaning} size="small" required
          onChange={e => updateDraft({ meaning: e.target.value })} />
        <Box display="flex" gap={1}>
          <TextField select label="Type" value={draft.word_type_id} size="small" sx={{ flex: 2 }}
            onChange={e => updateDraft({ word_type_id: e.target.value })}>
            <MenuItem value="">—</MenuItem>
            {t.wordTypes.map(w => <MenuItem key={w.id} value={w.id}>{w.type_name}</MenuItem>)}
          </TextField>
          <TextField select label="Level" value={draft.jlpt_level_id} size="small" sx={{ flex: 1 }}
            onChange={e => updateDraft({ jlpt_level_id: e.target.value })}>
            <MenuItem value="">—</MenuItem>
            {t.jlptLevels.map(l => <MenuItem key={l.id} value={l.id}>{l.level}</MenuItem>)}
          </TextField>
        </Box>
        {draft.examples.length > 0 && (
          <Box>
            <Typography fontSize="12px" color="text.secondary" mb={0.5}>Examples</Typography>
            {draft.examples.map((ex, i) => (
              <Box key={i} mb={0.75}>
                <Typography fontSize="14px" lang="ja">{i + 1}. {ex.japanese}</Typography>
                <Typography fontSize="12px" color="text.secondary" pl={2}>{ex.english}</Typography>
              </Box>
            ))}
          </Box>
        )}
      </Box>
    )
  }

  const previewStep = selected && (
    <Box>
      {isGrammar && (
        <Alert severity="info" sx={{ mb: 1.5, py: 0 }}>Mukhang grammar pattern ito — puwede pa ring i-save.</Alert>
      )}
      {selected.kind === 'existing' ? renderExistingPreview() : renderNewPreview()}
      {sentence.trim() && (
        <Box mt={1.5} p={1.25} sx={{ borderRadius: 1, bgcolor: 'action.hover' }}>
          <Typography fontSize="12px" color="text.secondary" mb={0.25}>In your sentence</Typography>
          <Typography fontSize="14px" lang="ja">「{sentence.trim()}」</Typography>
          {contextMeaning && <Typography fontSize="12px" color="text.secondary">→ {contextMeaning}</Typography>}
        </Box>
      )}
      {error && <Alert severity="warning" sx={{ mt: 1.5 }}>{error}</Alert>}
    </Box>
  )

  let saveLabel = 'Save to SRS ✓'
  if (selected?.kind === 'existing' && selected.srs && !(selected.srs.suspended && unsuspend)) saveLabel = 'Save (seen again)'

  return (
    <>
      <Fab size="medium" aria-label="Capture word" onClick={() => setOpen(true)}
        sx={{
          position: 'fixed', right: 16, bottom: 68, zIndex: 1250,
          bgcolor: '#1a3a5c', color: 'white', '&:hover': { bgcolor: '#24507d' },
        }}>
        <AddIcon />
      </Fab>

      <Dialog open={open} onClose={close} fullScreen={isMobile} fullWidth maxWidth="xs">
        <DialogTitle sx={{ display: 'flex', alignItems: 'center', gap: 1, py: 1.25, pr: 1 }}>
          {(step === 'choose' || step === 'preview') && (
            <IconButton size="small" onClick={() => { setStep('input'); setError('') }} aria-label="Back">
              <ArrowBackIcon fontSize="small" />
            </IconButton>
          )}
          <Typography fontWeight={700} fontSize="15px" flex={1}>Capture word</Typography>
          <IconButton size="small" onClick={close} aria-label="Close"><CloseIcon fontSize="small" /></IconButton>
        </DialogTitle>

        <DialogContent dividers>
          {step === 'input' && inputStep}
          {step === 'loading' && loadingStep}
          {step === 'choose' && chooseStep}
          {step === 'preview' && previewStep}
        </DialogContent>

        <DialogActions sx={{ px: 2, py: 1.25 }}>
          {step === 'input' && (
            <Button fullWidth variant="contained" disabled={!word.trim()} onClick={lookUp}
              sx={{ bgcolor: '#1a3a5c', '&:hover': { bgcolor: '#24507d' } }}>
              Look up →
            </Button>
          )}
          {step === 'preview' && (
            <>
              <Button onClick={() => { setStep('input'); setError('') }}>Cancel</Button>
              <Button variant="contained" onClick={handleSave} disabled={saving}
                sx={{ bgcolor: '#1a3a5c', '&:hover': { bgcolor: '#24507d' } }}>
                {saving ? <CircularProgress size={18} sx={{ color: 'white' }} /> : saveLabel}
              </Button>
            </>
          )}
        </DialogActions>
      </Dialog>

      <Snackbar open={!!toast} autoHideDuration={2500} onClose={() => setToast('')}
        message={toast} anchorOrigin={{ vertical: 'top', horizontal: 'center' }} />
    </>
  )
}

export default WordCapture
