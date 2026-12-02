-- ============================================================
-- Migration 36: mock_tests + profiles.exam_date (Stats page)
-- Run this in Supabase SQL Editor.
-- SAFE TO RE-RUN.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Exam date on profile (default: first Sunday of December 2026)
-- ------------------------------------------------------------
ALTER TABLE public.profiles
  ADD COLUMN IF NOT EXISTS exam_date DATE DEFAULT '2026-12-06';

UPDATE public.profiles SET exam_date = '2026-12-06' WHERE exam_date IS NULL;


-- ------------------------------------------------------------
-- 2. Mock test scores (scaled 0–60 per N3 section; raw optional)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.mock_tests (
  id BIGSERIAL PRIMARY KEY,
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  taken_on DATE NOT NULL DEFAULT CURRENT_DATE,
  source TEXT,
  vg_score SMALLINT NOT NULL CHECK (vg_score BETWEEN 0 AND 60),               -- Language Knowledge (Vocab/Grammar)
  reading_score SMALLINT NOT NULL CHECK (reading_score BETWEEN 0 AND 60),
  listening_score SMALLINT NOT NULL CHECK (listening_score BETWEEN 0 AND 60),
  vg_raw SMALLINT, vg_total SMALLINT,
  reading_raw SMALLINT, reading_total SMALLINT,
  listening_raw SMALLINT, listening_total SMALLINT,
  notes TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_mock_tests_user_taken ON public.mock_tests(user_id, taken_on DESC);

ALTER TABLE public.mock_tests ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users can view own mock tests" ON public.mock_tests;
DROP POLICY IF EXISTS "Users can insert own mock tests" ON public.mock_tests;
DROP POLICY IF EXISTS "Users can update own mock tests" ON public.mock_tests;
DROP POLICY IF EXISTS "Users can delete own mock tests" ON public.mock_tests;

CREATE POLICY "Users can view own mock tests"
  ON public.mock_tests FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own mock tests"
  ON public.mock_tests FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can update own mock tests"
  ON public.mock_tests FOR UPDATE USING (auth.uid() = user_id) WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can delete own mock tests"
  ON public.mock_tests FOR DELETE USING (auth.uid() = user_id);


-- ------------------------------------------------------------
-- 3. Quick check — both should be 1
-- ------------------------------------------------------------
SELECT
  (SELECT COUNT(*) FROM information_schema.tables
    WHERE table_schema = 'public' AND table_name = 'mock_tests') AS mock_tests_table,
  (SELECT COUNT(*) FROM information_schema.columns
    WHERE table_schema = 'public' AND table_name = 'profiles' AND column_name = 'exam_date') AS profiles_exam_date;
