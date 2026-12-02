import { State } from 'ts-fsrs'
import { supabase } from '../supabaseClient'
import {
  dayStart, nextDayStart, loadSrsSettings, getSrsSummary, formatLesson,
  CAPTURED_SOURCE_KEY, LEECH_LAPSES,
} from './srsService'

// ============================================================
// CONSTANTS
// ============================================================

export const DEFAULT_EXAM_DATE = '2026-12-06' // first Sunday of December — editable on the page
export const SECTION_MAX = 60
export const SECTION_MIN = 19          // JLPT sectional pass mark
export const PASS_TOTAL = 95           // JLPT N3 total pass mark (out of 180)
export const SECTION_TARGET = 32       // 95 / 3 → average needed per section
export const MATURE_DAYS = 21
export const BUFFER_DAYS = 14          // last 2 weeks: reviews + mocks only, no new words
export const MOCK_STALE_DAYS = 21
export const MILESTONES = [100, 250, 500, 1000, 1500]
const HISTORY_DAYS = 60
const PAGE_SIZE = 1000
const DAY_MS = 86400000

export const SECTIONS = [
  { key: 'vg', label: 'Vocab / Grammar', field: 'vg_score' },
  { key: 'reading', label: 'Reading', field: 'reading_score' },
  { key: 'listening', label: 'Listening', field: 'listening_score' },
]

// ============================================================
// HELPERS
// ============================================================

async function fetchAll(buildQuery) {
  let rows = []
  for (let from = 0; ; from += PAGE_SIZE) {
    const { data, error } = await buildQuery().range(from, from + PAGE_SIZE - 1)
    if (error) throw error
    rows = rows.concat(data || [])
    if (!data || data.length < PAGE_SIZE) return rows
  }
}

// Study-day key in local time with the SRS 4 AM rollover (YYYY-MM-DD of the day's start).
export function dayKey(date) {
  const d = dayStart(new Date(date))
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`
}

function addDays(date, n) {
  const d = new Date(date)
  d.setDate(d.getDate() + n)
  return d
}

export function daysUntil(examDate, now = new Date()) {
  const [y, m, d] = String(examDate).split('-').map(Number)
  const exam = new Date(y, m - 1, d)
  const today = new Date(now.getFullYear(), now.getMonth(), now.getDate())
  return Math.round((exam - today) / DAY_MS)
}

export function sectionStatus(score) {
  if (score === null || score === undefined) return 'none'
  if (score < SECTION_MIN) return 'danger'
  if (score < SECTION_TARGET) return 'borderline'
  return 'good'
}

export function mockTotal(m) {
  return (m.vg_score || 0) + (m.reading_score || 0) + (m.listening_score || 0)
}

export function mockPassed(m) {
  return mockTotal(m) >= PASS_TOTAL && SECTIONS.every(s => (m[s.field] ?? 0) >= SECTION_MIN)
}

export function rawToScaled(raw, total) {
  if (!total || raw === null || raw === undefined || raw === '') return null
  return Math.max(0, Math.min(SECTION_MAX, Math.round((Number(raw) / Number(total)) * SECTION_MAX)))
}

// ============================================================
// FETCH
// ============================================================

async function fetchExamDate(userId) {
  const { data, error } = await supabase.from('profiles').select('exam_date').eq('id', userId).maybeSingle()
  if (error) return { examDate: DEFAULT_EXAM_DATE, examDateSaved: false } // column missing → migration 36 not run
  return { examDate: data?.exam_date || DEFAULT_EXAM_DATE, examDateSaved: true }
}

export async function saveExamDate(userId, examDate) {
  const { error } = await supabase.from('profiles').upsert({ id: userId, exam_date: examDate, updated_at: new Date().toISOString() })
  if (error) throw error
}

export async function fetchMockTests(userId) {
  const { data, error } = await supabase.from('mock_tests').select('*')
    .eq('user_id', userId).order('taken_on', { ascending: false }).order('id', { ascending: false })
  if (error) return null // table missing → migration 36 not run
  return data || []
}

export async function addMockTest(userId, mock) {
  const { error } = await supabase.from('mock_tests').insert({ user_id: userId, ...mock })
  if (error) throw error
}

export async function deleteMockTest(id) {
  const { error } = await supabase.from('mock_tests').delete().eq('id', id)
  if (error) throw error
}

async function fetchEncountered(userId) {
  const { data, error } = await supabase.from('encountered_words')
    .select('vocab_id, source, encounter_count, created_at, last_seen_at, vocabulary(word, reading, meaning)')
    .eq('user_id', userId)
  if (error) return []
  return data || []
}

async function fetchBookProgress(settings, cardsByVocab, books) {
  const sources = (settings.sources || []).filter(s => s.enabled !== false && s.bookId)
  return Promise.all(sources.map(async src => {
    const links = await fetchAll(() => {
      let q = supabase.from('vocabulary_books').select('id, vocab_id, lesson_number').eq('book_id', src.bookId)
      if (src.lessonFrom !== null) q = q.gte('lesson_number', src.lessonFrom)
      if (src.lessonTo !== null) q = q.lte('lesson_number', src.lessonTo)
      return q.order('id')
    })
    const book = books.find(b => b.id === src.bookId)
    let introduced = 0, mature = 0, maxLesson = null
    for (const l of links) {
      if (l.lesson_number !== null && (maxLesson === null || l.lesson_number > maxLesson)) maxLesson = l.lesson_number
      const c = cardsByVocab.get(l.vocab_id)
      if (!c) continue
      introduced++
      if (c.suspended || (c.state === State.Review && c.stability >= MATURE_DAYS)) mature++
    }
    return {
      bookId: src.bookId,
      name: book?.book_name || `Book ${src.bookId}`,
      range: [src.lessonFrom, src.lessonTo].every(v => v === null) ? 'All lessons'
        : `${src.lessonFrom !== null ? formatLesson(src.lessonFrom, book) : 'start'}–${src.lessonTo !== null ? formatLesson(src.lessonTo, book) : 'end'}`,
      latestLesson: maxLesson !== null ? formatLesson(maxLesson, book) : null,
      total: links.length,
      introduced,
      mature,
    }
  }))
}

async function fetchVocabWords(ids) {
  if (!ids.length) return new Map()
  const { data, error } = await supabase.from('vocabulary').select('id, word, reading, meaning').in('id', ids.slice(0, 100))
  if (error) return new Map()
  return new Map((data || []).map(v => [v.id, v]))
}

// Everything the Stats page needs, in one call.
export async function loadInsights(userId, now = new Date()) {
  const since = addDays(dayStart(now), -(HISTORY_DAYS - 1)).toISOString()
  const [settings, booksRes, exam, mocks, encountered, cards, logs] = await Promise.all([
    loadSrsSettings(userId),
    supabase.from('books').select('id, book_name').order('id'),
    fetchExamDate(userId),
    fetchMockTests(userId),
    fetchEncountered(userId),
    fetchAll(() => supabase.from('srs_cards')
      .select('id, vocab_id, state, due, stability, lapses, suspended, created_at').eq('user_id', userId).order('id')),
    fetchAll(() => supabase.from('srs_review_logs')
      .select('id, review, rating, state, duration_ms').eq('user_id', userId).gte('review', since).order('id')),
  ])
  const books = booksRes.data || []
  const summary = await getSrsSummary(userId, settings)
  const cardsByVocab = new Map(cards.map(c => [c.vocab_id, c]))
  const bookProgress = await fetchBookProgress(settings, cardsByVocab, books)

  const leechIds = cards.filter(c => !c.suspended && c.lapses >= LEECH_LAPSES - 2)
    .sort((a, b) => b.lapses - a.lapses).map(c => c.vocab_id)
  const leechWords = await fetchVocabWords(leechIds)

  return computeInsights({
    now, settings, summary, cards, logs, mocks, encountered, bookProgress, leechWords, ...exam,
  })
}

// ============================================================
// COMPUTE (pure — no network)
// ============================================================

export function computeInsights({ now, settings, summary, cards, logs, mocks, encountered, bookProgress, leechWords, examDate, examDateSaved }) {
  const todayStart = dayStart(now)
  const todayKey = dayKey(now)
  const daysLeft = daysUntil(examDate, now)

  // ---- activity per study day ----
  const perDay = new Map()
  for (const l of logs) {
    const k = dayKey(l.review)
    const e = perDay.get(k) || { reviews: 0, ms: 0 }
    e.reviews++
    e.ms += l.duration_ms || 0
    perDay.set(k, e)
  }
  const todayReviews = perDay.get(todayKey)?.reviews || 0

  // streak: today counts if studied; otherwise it's still alive from yesterday
  let streak = 0
  let cursor = perDay.has(todayKey) ? todayStart : addDays(todayStart, -1)
  while (perDay.has(dayKey(cursor)) && streak < HISTORY_DAYS) {
    streak++
    cursor = addDays(cursor, -1)
  }

  const last28 = []
  for (let i = 27; i >= 0; i--) {
    const d = addDays(todayStart, -i)
    const k = dayKey(d)
    last28.push({ key: k, date: d, reviews: perDay.get(k)?.reviews || 0 })
  }

  const sumMs = (fromDay, toDay) => {
    let ms = 0
    for (let i = fromDay; i < toDay; i++) ms += perDay.get(dayKey(addDays(todayStart, -i)))?.ms || 0
    return ms
  }
  const minutesThisWeek = Math.round(sumMs(0, 7) / 60000)
  const minutesLastWeek = Math.round(sumMs(7, 14) / 60000)
  const activeDaysThisWeek = last28.slice(-7).filter(d => d.reviews > 0).length

  // ---- cards ----
  const active = cards.filter(c => !c.suspended)
  const mature = cards.filter(c => c.suspended || (c.state === State.Review && c.stability >= MATURE_DAYS)).length
  const weekAgo = new Date(now.getTime() - 7 * DAY_MS)
  const newThisWeek = cards.filter(c => new Date(c.created_at) >= weekAgo).length

  const forecast = []
  for (let i = 0; i < 7; i++) {
    const start = addDays(todayStart, i)
    const end = addDays(todayStart, i + 1)
    const count = active.filter(c => {
      if (c.state === State.New) return false
      const due = new Date(c.due)
      return i === 0 ? due < end : due >= start && due < end
    }).length
    forecast.push({ date: start, count })
  }
  const peak = forecast.reduce((a, b) => (b.count > a.count ? b : a), forecast[0])

  const leechCards = active.filter(c => c.lapses >= LEECH_LAPSES)
  const nearLeechCards = active.filter(c => c.lapses >= LEECH_LAPSES - 2 && c.lapses < LEECH_LAPSES)
  const toWord = c => ({ ...(leechWords.get(c.vocab_id) || { word: '?' }), lapses: c.lapses, vocab_id: c.vocab_id })
  const leeches = leechCards.sort((a, b) => b.lapses - a.lapses).map(toWord)
  const nearLeeches = nearLeechCards.sort((a, b) => b.lapses - a.lapses).map(toWord)

  // ---- pace ----
  const remaining = summary.newAvailable
  const learnDays = daysLeft - BUFFER_DAYS
  const neededPerDay = learnDays > 0 ? Math.ceil(remaining / learnDays) : null
  const currentPerDay = summary.effectiveNewPerDay
  const finishDate = addDays(todayStart, Math.max(0, learnDays))
  let paceStatus = 'good'
  if (learnDays <= 0) paceStatus = remaining > 0 ? 'buffer' : 'good'
  else if (currentPerDay < neededPerDay) paceStatus = currentPerDay >= neededPerDay * 0.8 ? 'borderline' : 'danger'

  // ---- mocks & readiness ----
  const mockList = mocks || []
  const latestMock = mockList[0] || null
  const mockAgeDays = latestMock ? Math.floor((now - new Date(latestMock.taken_on)) / DAY_MS) : null
  const mockStale = latestMock ? mockAgeDays > MOCK_STALE_DAYS : true
  const totalSourceWords = bookProgress.reduce((s, b) => s + b.total, 0)
  const vocabEstimate = totalSourceWords > 0 ? Math.round((bookProgress.reduce((s, b) => s + b.mature, 0) / totalSourceWords) * SECTION_MAX) : null

  const readiness = SECTIONS.map(s => {
    if (latestMock && !mockStale) {
      const score = latestMock[s.field]
      return { ...s, score, status: sectionStatus(score), basis: 'mock' }
    }
    if (latestMock && mockStale) {
      const score = latestMock[s.field]
      return { ...s, score, status: 'stale', basis: 'stale' }
    }
    if (s.key === 'vg' && vocabEstimate !== null) {
      return { ...s, score: vocabEstimate, status: 'estimate', basis: 'estimate' }
    }
    return { ...s, score: null, status: 'none', basis: 'none' }
  })

  // ---- my words ----
  const enc = encountered || []
  const encThisWeek = enc.filter(e => new Date(e.last_seen_at || e.created_at) >= weekAgo)
  const bySource = encThisWeek.reduce((acc, e) => ({ ...acc, [e.source]: (acc[e.source] || 0) + 1 }), {})
  const topRepeated = enc.filter(e => e.encounter_count > 1 && e.vocabulary)
    .sort((a, b) => b.encounter_count - a.encounter_count).slice(0, 5)

  // ---- milestone ----
  const milestone = [...MILESTONES].reverse().find(m => mature >= m) || null
  const nextMilestone = MILESTONES.find(m => mature < m) || null

  const dueNow = summary.dueReviews + summary.dueLearning
  const retention = summary.retention

  // ---- focus list ----
  const focus = []
  if (dueNow > 0) {
    focus.push({ priority: 1, kind: 'srs', text: `${dueNow} reviews pa ngayon — unahin ito bago ang bago.`, action: 'srs' })
  }
  if (latestMock && !mockStale) {
    readiness.filter(r => r.status === 'danger').forEach(r => focus.push({
      priority: 1, kind: 'section',
      text: `${r.label} ${r.score}/60 — kulang sa minimum na ${SECTION_MIN}. ${r.key === 'listening' ? 'Listening araw-araw' : r.key === 'reading' ? 'Timed reading araw-araw' : 'Grammar + vocab drill araw-araw'} hanggang sa susunod na mock.`,
    }))
  }
  if (!latestMock) {
    focus.push({ priority: 2, kind: 'mock', text: 'Wala ka pang Reading/Listening data. Mag-mock test na may timer ngayong linggo.', action: 'mock' })
  } else if (mockStale) {
    focus.push({ priority: 2, kind: 'mock', text: `${mockAgeDays} araw na mula sa huling mock test. Panahon na para sa bago.`, action: 'mock' })
  }
  if (retention !== null && retention < 0.85) {
    focus.push({ priority: 2, kind: 'retention', text: `Retention ${Math.round(retention * 100)}%. Ibaba muna ang new/day sa ${Math.max(5, Math.min(20, Math.floor(currentPerDay / 2)))} hanggang umabot ulit sa 88%.`, action: 'srs' })
  }
  if (peak && peak.count > 250) {
    focus.push({ priority: 2, kind: 'forecast', text: `${peak.date.toLocaleDateString('en-US', { weekday: 'short' })}: ${peak.count} reviews. Hinaan muna ang new cards ngayong linggo.`, action: 'srs' })
  }
  if (paceStatus === 'borderline' || paceStatus === 'danger') {
    focus.push({ priority: 2, kind: 'pace', text: `Kailangan ${neededPerDay} new/day para matapos bago ${finishDate.toLocaleDateString('en-US', { month: 'short', day: 'numeric' })}; ${currentPerDay} ka ngayon.`, action: 'srs' })
  }
  if (leeches.length >= 3) {
    focus.push({ priority: 3, kind: 'leech', text: `${leeches.length} words ang paulit-ulit mong nakakalimutan. Basahin ang examples at gumawa ng sariling pangungusap.`, action: 'leeches' })
  }
  if (latestMock && !mockStale && !readiness.some(r => r.status === 'danger')) {
    const weakest = [...readiness].sort((a, b) => a.score - b.score)[0]
    if (weakest.score < SECTION_MAX) {
      focus.push({ priority: 3, kind: 'weakest', text: `${weakest.label} ang pinakamababa (${weakest.score}). Dagdagan ito ngayong araw.` })
    }
  }
  focus.sort((a, b) => a.priority - b.priority)

  return {
    examDate, examDateSaved, daysLeft,
    streak, streakCapped: streak >= HISTORY_DAYS, todayReviews, doneToday: dueNow === 0, dueNow,
    newRemainingToday: Math.min(summary.newRemaining, summary.newAvailable),
    mature, newThisWeek, activeCards: summary.activeCards, knownCards: summary.knownCards,
    milestone, nextMilestone,
    retention, retentionTarget: settings.retention,
    forecast, peak, leeches, nearLeeches,
    pace: { remaining, neededPerDay, currentPerDay, learnDays, finishDate, status: paceStatus, throttleReason: summary.throttleReason },
    bookProgress, capturedWaiting: summary.newBySource?.[CAPTURED_SOURCE_KEY] ?? 0,
    last28, minutesThisWeek, minutesLastWeek, activeDaysThisWeek,
    mocks, latestMock, mockStale, mockAgeDays, readiness,
    myWords: { total: enc.length, thisWeek: encThisWeek.length, bySource, topRepeated },
    focus: focus.slice(0, 3),
    hasSrsData: cards.length > 0,
    nextDayStart: nextDayStart(now),
  }
}
