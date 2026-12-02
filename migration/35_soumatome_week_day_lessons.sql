-- ============================================================
-- Migration 35: Soumatome N3 lesson numbers → Week × 10 + Day
--   W1 Day 1–6 (lesson 1–6)  →  11–16
--   From now on upload with this scheme: W2D6 = 26, W3D1 = 31, ...
-- Run this in Supabase SQL Editor.
-- SAFE TO RE-RUN: only lessons 1–7 are moved, and after the move they are 11–17.
-- SRS progress is NOT affected (srs_cards is keyed by vocab_id, not lesson).
-- ============================================================

BEGIN;

DO $$
DECLARE
  v_book_id INTEGER;
  v_odd INTEGER;
  v_moved INTEGER;
BEGIN
  SELECT id INTO v_book_id FROM public.books WHERE book_name = 'Soumatome N3' LIMIT 1;
  IF v_book_id IS NULL THEN
    RAISE EXCEPTION 'Soumatome N3 book not found';
  END IF;

  -- Stop if something unexpected is there (lesson 8–10 has no meaning in either scheme).
  SELECT COUNT(*) INTO v_odd
  FROM public.vocabulary_books
  WHERE book_id = v_book_id AND lesson_number BETWEEN 8 AND 10;
  IF v_odd > 0 THEN
    RAISE EXCEPTION 'Found % Soumatome rows with lesson 8–10. Nothing changed — check the data first.', v_odd;
  END IF;

  UPDATE public.vocabulary_books
  SET lesson_number = 10 + lesson_number
  WHERE book_id = v_book_id AND lesson_number BETWEEN 1 AND 7;

  GET DIAGNOSTICS v_moved = ROW_COUNT;
  RAISE NOTICE 'Moved % Soumatome rows to Week×10+Day numbering', v_moved;
END $$;

COMMIT;


-- ------------------------------------------------------------
-- Verify: you should see only 11–16 (W1D1–W1D6), and the same total as before.
-- ------------------------------------------------------------
SELECT
  vb.lesson_number,
  'W' || (vb.lesson_number / 10) || 'D' || (vb.lesson_number % 10) AS week_day,
  COUNT(*) AS words
FROM public.vocabulary_books vb
JOIN public.books b ON b.id = vb.book_id
WHERE b.book_name = 'Soumatome N3'
GROUP BY vb.lesson_number
ORDER BY vb.lesson_number;
