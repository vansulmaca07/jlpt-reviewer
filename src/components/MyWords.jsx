import { useCallback, useEffect, useMemo, useState } from 'react'
import {
  Box, Card, Typography, Chip, CircularProgress, Alert, Dialog, DialogTitle, DialogContent,
  DialogActions, Button, TextField, List, ListItemButton, ListItemText, IconButton, Divider
} from '@mui/material'
import CloseIcon from '@mui/icons-material/Close'
import { CAPTURE_SOURCES, sourceLabel, listMyWords, deleteMyWord, updateVocabBasics } from '../utils/captureService'
import { formatLesson } from '../utils/srsService'

const STATUS = {
  none: { label: 'Waiting', color: 'info' },
  0: { label: 'New', color: 'info' },
  1: { label: 'Learning', color: 'error' },
  2: { label: 'Review', color: 'success' },
  3: { label: 'Relearning', color: 'error' },
  known: { label: 'Known', color: 'default' },
}

function statusOf(row) {
  if (!row.srs) return STATUS.none
  if (row.srs.suspended) return STATUS.known
  return STATUS[row.srs.state] || STATUS.none
}

function formatDate(iso) {
  return new Date(iso).toLocaleDateString('en-US', { month: 'short', day: 'numeric' })
}

function MyWords({ userId, refreshKey }) {
  const [rows, setRows] = useState(null)
  const [error, setError] = useState('')
  const [filter, setFilter] = useState('all')
  const [openRow, setOpenRow] = useState(null)
  const [editing, setEditing] = useState(null) // { reading, meaning }
  const [busy, setBusy] = useState(false)

  const load = useCallback(async () => {
    if (!userId) return
    try {
      setRows(await listMyWords(userId))
      setError('')
    } catch (err) {
      console.error('listMyWords error:', err)
      setError('Hindi ma-load ang My Words. Na-run na ba ang migration 34 sa Supabase?')
      setRows([])
    }
  }, [userId])

  useEffect(() => { load() }, [load, refreshKey])

  const shown = useMemo(
    () => (rows || []).filter(r => filter === 'all' || r.source === filter),
    [rows, filter]
  )

  if (!userId) return <Alert severity="info">Mag-login para magamit ang My Words.</Alert>
  if (!rows) return <Box textAlign="center" py={4}><CircularProgress size={24} /></Box>

  const counts = (rows || []).reduce((acc, r) => ({ ...acc, [r.source]: (acc[r.source] || 0) + 1 }), {})

  async function handleDelete() {
    setBusy(true)
    try {
      await deleteMyWord(openRow.id)
      setOpenRow(null)
      await load()
    } catch (err) {
      setError(`Hindi na-delete: ${err.message}`)
    } finally {
      setBusy(false)
    }
  }

  async function handleSaveEdit() {
    if (!editing.reading.trim() || !editing.meaning.trim()) return
    setBusy(true)
    try {
      await updateVocabBasics(openRow.vocab_id, editing)
      setEditing(null)
      setOpenRow(null)
      await load()
    } catch (err) {
      setError(`Hindi na-save: ${err.message}`)
    } finally {
      setBusy(false)
    }
  }

  const v = openRow?.vocabulary

  return (
    <Box>
      <Box display="flex" alignItems="baseline" justifyContent="space-between" mb={1}>
        <Typography fontWeight={700} fontSize="16px">My Words</Typography>
        <Typography fontSize="12px" color="text.secondary">{rows.length} total</Typography>
      </Box>

      <Box display="flex" gap={0.75} flexWrap="wrap" mb={1.5}>
        <Chip label={`All ${rows.length}`} size="small" clickable
          color={filter === 'all' ? 'primary' : 'default'} variant={filter === 'all' ? 'filled' : 'outlined'}
          onClick={() => setFilter('all')} />
        {CAPTURE_SOURCES.filter(s => counts[s.value]).map(s => (
          <Chip key={s.value} label={`${s.label} ${counts[s.value]}`} size="small" clickable
            color={filter === s.value ? 'primary' : 'default'} variant={filter === s.value ? 'filled' : 'outlined'}
            onClick={() => setFilter(s.value)} />
        ))}
      </Box>

      {error && <Alert severity="warning" sx={{ mb: 1.5 }} onClose={() => setError('')}>{error}</Alert>}

      {rows.length === 0 && !error && (
        <Alert severity="info">
          Wala pa. Pindutin ang ＋ sa kanang ibaba kapag may word kang hindi alam habang nagbabasa o nakikinig.
        </Alert>
      )}

      {shown.length > 0 && (
        <Card variant="outlined">
          <List dense disablePadding>
            {shown.map(r => {
              const st = statusOf(r)
              return (
                <ListItemButton key={r.id} divider onClick={() => { setOpenRow(r); setEditing(null) }}>
                  <ListItemText
                    primary={
                      <Box display="flex" alignItems="center" gap={1}>
                        <Typography fontSize="17px" fontWeight={600} lang="ja">{r.vocabulary.word}</Typography>
                        <Typography fontSize="12px" color="text.secondary" lang="ja">{r.vocabulary.reading}</Typography>
                        <Box flex={1} />
                        {r.encounter_count > 1 && <Typography fontSize="12px" fontWeight={700} color="warning.main">×{r.encounter_count}</Typography>}
                        <Chip label={st.label} size="small" color={st.color} variant="outlined" sx={{ height: 20, fontSize: '10px' }} />
                      </Box>
                    }
                    secondary={`${r.vocabulary.meaning} · ${sourceLabel(r.source)} · ${formatDate(r.last_seen_at || r.created_at)}`}
                  />
                </ListItemButton>
              )
            })}
          </List>
        </Card>
      )}

      <Dialog open={!!openRow} onClose={() => setOpenRow(null)} fullWidth maxWidth="xs">
        {openRow && (
          <>
            <DialogTitle sx={{ display: 'flex', alignItems: 'center', py: 1.25, pr: 1 }}>
              <Typography fontWeight={700} fontSize="15px" flex={1}>Word details</Typography>
              <IconButton size="small" onClick={() => setOpenRow(null)} aria-label="Close"><CloseIcon fontSize="small" /></IconButton>
            </DialogTitle>
            <DialogContent dividers>
              <Typography fontSize="30px" fontWeight={700} lang="ja" lineHeight={1.2}>{v.word}</Typography>
              {editing ? (
                <Box display="flex" flexDirection="column" gap={1.25} mt={1}>
                  <TextField label="Reading" size="small" value={editing.reading}
                    onChange={e => setEditing(s => ({ ...s, reading: e.target.value }))} inputProps={{ lang: 'ja' }} />
                  <TextField label="Meaning" size="small" value={editing.meaning}
                    onChange={e => setEditing(s => ({ ...s, meaning: e.target.value }))} />
                </Box>
              ) : (
                <>
                  <Typography fontSize="16px" color="text.secondary" lang="ja">{v.reading}</Typography>
                  <Typography fontSize="15px" mt={0.5}>{v.meaning}</Typography>
                </>
              )}
              <Box display="flex" gap={0.75} flexWrap="wrap" mt={1.25}>
                <Chip label={statusOf(openRow).label} size="small" color={statusOf(openRow).color} variant="outlined" />
                <Chip label={sourceLabel(openRow.source)} size="small" variant="outlined" />
                {openRow.encounter_count > 1 && <Chip label={`×${openRow.encounter_count}`} size="small" color="warning" variant="outlined" />}
                {v.jlpt_levels?.level && <Chip label={v.jlpt_levels.level} size="small" variant="outlined" />}
                {(v.vocabulary_books || []).filter(vb => vb.books).map(vb => (
                  <Chip key={vb.book_id} size="small" variant="outlined"
                    label={`${vb.books.book_name}${vb.lesson_number ? ' ' + formatLesson(vb.lesson_number, vb.books) : ''}`} />
                ))}
              </Box>

              {openRow.context_sentence && (
                <Box mt={1.5} p={1.25} sx={{ borderRadius: 1, bgcolor: 'action.hover' }}>
                  <Typography fontSize="12px" color="text.secondary" mb={0.25}>Kung saan mo nakita</Typography>
                  <Typography fontSize="14px" lang="ja">「{openRow.context_sentence}」</Typography>
                  {openRow.context_meaning && <Typography fontSize="12px" color="text.secondary">→ {openRow.context_meaning}</Typography>}
                </Box>
              )}

              {v.example_sentences?.length > 0 && (
                <>
                  <Divider sx={{ my: 1.5 }} />
                  {v.example_sentences.slice(0, 3).map(ex => (
                    <Box key={ex.id} mb={0.75}>
                      <Typography fontSize="14px" lang="ja">{ex.japanese_sentence}</Typography>
                      <Typography fontSize="12px" color="text.secondary">{ex.english_translation}</Typography>
                    </Box>
                  ))}
                </>
              )}
            </DialogContent>
            <DialogActions sx={{ px: 2 }}>
              <Button color="error" size="small" disabled={busy} onClick={handleDelete} sx={{ mr: 'auto' }}>
                Remove
              </Button>
              {editing ? (
                <>
                  <Button size="small" onClick={() => setEditing(null)}>Cancel</Button>
                  <Button size="small" variant="contained" disabled={busy} onClick={handleSaveEdit}>Save</Button>
                </>
              ) : (
                <Button size="small" onClick={() => setEditing({ reading: v.reading || '', meaning: v.meaning || '' })}>Edit</Button>
              )}
            </DialogActions>
          </>
        )}
      </Dialog>
    </Box>
  )
}

export default MyWords
