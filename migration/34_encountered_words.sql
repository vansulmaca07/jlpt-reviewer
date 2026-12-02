-- ============================================================
-- Migration 34: encountered_words (Word Capture / My Words)
-- Run this in Supabase SQL Editor.
-- SAFE TO RE-RUN.
-- One row per user per word you met but didn't know.
-- The word itself lives in public.vocabulary, so SRS / Flashcard / MC all work on it.
-- ============================================================

CREATE TABLE IF NOT EXISTS public.encountered_words (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  vocab_id UUID NOT NULL REFERENCES public.vocabulary(id) ON DELETE CASCADE,
  source TEXT NOT NULL DEFAULT 'other'
    CHECK (source IN ('reading', 'listening', 'class', 'mimikara', 'other')),
  context_sentence TEXT,          -- the sentence where you met the word
  context_meaning TEXT,           -- meaning of the word IN that sentence (from Gemini)
  encounter_count INT NOT NULL DEFAULT 1 CHECK (encounter_count >= 1),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (user_id, vocab_id)
);

CREATE INDEX IF NOT EXISTS idx_encountered_words_user_created
  ON public.encountered_words(user_id, created_at DESC);

ALTER TABLE public.encountered_words ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users can view own encountered words" ON public.encountered_words;
DROP POLICY IF EXISTS "Users can insert own encountered words" ON public.encountered_words;
DROP POLICY IF EXISTS "Users can update own encountered words" ON public.encountered_words;
DROP POLICY IF EXISTS "Users can delete own encountered words" ON public.encountered_words;

CREATE POLICY "Users can view own encountered words"
  ON public.encountered_words FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own encountered words"
  ON public.encountered_words FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can update own encountered words"
  ON public.encountered_words FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can delete own encountered words"
  ON public.encountered_words FOR DELETE USING (auth.uid() = user_id);


-- ------------------------------------------------------------
-- Quick check
--  1. encountered_words_table should be 1
--  2. The policy list shows who may INSERT into vocabulary / example_sentences.
--     Word Capture inserts new words as the logged-in user, so there must be an
--     INSERT policy for authenticated users on BOTH tables (migration 01 notes
--     vocabulary is "authenticated write"). If one is missing, tell Claude.
-- ------------------------------------------------------------
SELECT
  (SELECT COUNT(*) FROM information_schema.tables
    WHERE table_schema = 'public' AND table_name = 'encountered_words') AS encountered_words_table;

SELECT tablename, policyname, cmd, roles, with_check
FROM pg_policies
WHERE schemaname = 'public' AND tablename IN ('vocabulary', 'example_sentences')
ORDER BY tablename, cmd;
