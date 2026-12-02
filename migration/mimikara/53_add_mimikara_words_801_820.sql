-- ============================================================
-- 耳から覚える N3 - Words 801-820
-- Lesson L41 = words 801-820: 20 nouns.
-- オフィス has no example in the book; its example sentence is self-written.
-- Safe to re-run: existing vocabulary, links, and examples are reused.
-- ============================================================

BEGIN;

ALTER TABLE public.vocabulary
  ADD COLUMN IF NOT EXISTS verb_group TEXT;

DO $$
DECLARE
  v_book_id INTEGER;
  v_n3_level_id INTEGER;
  v_noun_type_id INTEGER;
BEGIN
  SELECT id INTO v_book_id
  FROM public.books
  WHERE book_name = '耳から覚える'
  LIMIT 1;

  SELECT id INTO v_n3_level_id
  FROM public.jlpt_levels
  WHERE level = 'N3'
  LIMIT 1;

  SELECT id INTO v_noun_type_id
  FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%noun%' OR type_name LIKE '%名詞%')
  ORDER BY id
  LIMIT 1;

  IF v_book_id IS NULL THEN
    RAISE EXCEPTION '耳から覚える book not found. Run migrations 06-10 first.';
  END IF;
  IF v_n3_level_id IS NULL THEN
    RAISE EXCEPTION 'N3 not found in jlpt_levels.';
  END IF;
  IF v_noun_type_id IS NULL THEN
    RAISE EXCEPTION 'Noun not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, v_noun_type_id,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('ショック', 'ショック', 'shock; (physical) impact', 'noun', NULL),
    ('ストレス', 'ストレス', 'stress', 'noun', NULL),
    ('バランス', 'バランス', 'balance', 'noun', NULL),
    ('レベル', 'レベル', 'level; standard', 'noun', NULL),
    ('アップ', 'アップ', 'up; increase; raise; close-up (アップする)', 'noun', NULL),
    ('ダウン', 'ダウン', 'down; decrease; reduction; being knocked out (by a cold) (ダウンする)', 'noun', NULL),
    ('プラス', 'プラス', 'plus; addition; surplus; advantage (プラスする)', 'noun', NULL),
    ('マイナス', 'マイナス', 'minus; subtraction; deficit; disadvantage (マイナスする)', 'noun', NULL),
    ('イメージ', 'イメージ', 'image; impression (イメージする)', 'noun', NULL),
    ('コンテスト', 'コンテスト', 'contest; competition', 'noun', NULL),
    ('マスコミ', 'マスコミ', 'mass media; the press (short for マス・コミュニケーション)', 'noun', NULL),
    ('プライバシー', 'プライバシー', 'privacy', 'noun', NULL),
    ('オフィス', 'オフィス', 'office (オフィス街: business district)', 'noun', NULL),
    ('ルール', 'ルール', 'rule; regulation', 'noun', NULL),
    ('マナー', 'マナー', 'manners; etiquette', 'noun', NULL),
    ('ミス', 'ミス', 'mistake; error (ミスする)', 'noun', NULL),
    ('スケジュール', 'スケジュール', 'schedule', 'noun', NULL),
    ('タイトル', 'タイトル', 'title', 'noun', NULL),
    ('テーマ', 'テーマ', 'theme; topic; subject', 'noun', NULL),
    ('ストーリー', 'ストーリー', 'story; plot', 'noun', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 41
  FROM public.vocabulary v
  WHERE v.word IN (
    'ショック', 'ストレス', 'バランス', 'レベル', 'アップ',
    'ダウン', 'プラス', 'マイナス', 'イメージ', 'コンテスト',
    'マスコミ', 'プライバシー', 'オフィス', 'ルール', 'マナー',
    'ミス', 'スケジュール', 'タイトル', 'テーマ', 'ストーリー'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('ショック', '彼女にほかの恋人がいて、ショックだった。', 'I was shocked that she had another boyfriend.'),
    ('ショック', '親友の突然の死にショックを受けた。', 'I was shocked by my best friend''s sudden death.'),
    ('ショック', 'シートベルトをすれば、ショックが小さくなる。', 'Wearing a seatbelt reduces the impact.'),
    ('ショック', 'この時計はショックに強い。', 'This watch is shock-resistant.'),
    ('ストレス', 'ストレスがたまったときは、カラオケに行く。', 'When stress builds up, I go to karaoke.'),
    ('ストレス', 'ストレスで胃に穴があいた。', 'I got a stomach ulcer from stress.'),
    ('バランス', '栄養のバランスがいい食事をする。', 'Eat nutritionally balanced meals.'),
    ('バランス', 'このデザインは左右のバランスが悪い。', 'This design is unbalanced left and right.'),
    ('レベル', 'マリアさんは日本語のレベルが高い。', 'Maria''s Japanese is at a high level.'),
    ('レベル', 'レベル別にクラスを分ける。', 'Divide classes by level.'),
    ('アップ', '時給がアップした。', 'My hourly wage went up.'),
    ('アップ', '写真をアップでとる。', 'Take a close-up photo.'),
    ('ダウン', '給料ダウンで生活が苦しい。', 'Life is hard because of the pay cut.'),
    ('ダウン', 'かぜでダウンした。', 'I was knocked out by a cold.'),
    ('プラス', 'まじめに働いていたら、時給が20円プラスされた。', 'I worked diligently, and my hourly wage was raised by 20 yen.'),
    ('プラス', '今月の収支はプラスだった。', 'This month''s balance was in the black.'),
    ('プラス', '漢字を覚えることは、日本語の勉強にプラスになります。', 'Learning kanji is beneficial for studying Japanese.'),
    ('マイナス', '今月の給料は1万円のマイナスだった。', 'This month''s salary was 10,000 yen less.'),
    ('マイナス', '今月の収支はマイナスだった。', 'This month''s balance was in the red.'),
    ('マイナス', 'こんなことをしていたら、あなたにとってマイナスになりますよ。', 'If you keep doing this, it will be a disadvantage for you.'),
    ('イメージ', '私はこの曲から広い海をイメージした。', 'This song made me picture a wide ocean.'),
    ('イメージ', 'イメージがいい女優をCMに使う。', 'Use an actress with a good image in commercials.'),
    ('コンテスト', 'スピーチのコンテストで優勝した。', 'I won the speech contest.'),
    ('マスコミ', 'このニュースはマスコミに注目されている。', 'This news is attracting media attention.'),
    ('マスコミ', 'マスコミ関係の仕事がしたい。', 'I want to work in the media industry.'),
    ('プライバシー', '現代社会では個人のプライバシーが守られないことが多い。', 'In modern society, personal privacy is often not protected.'),
    ('オフィス', '駅前のオフィス街で働いている。', 'I work in the business district in front of the station.'),
    ('ルール', 'サッカーのルールを覚える。', 'Learn the rules of soccer.'),
    ('ルール', '交通ルールは国によって違う。', 'Traffic rules differ by country.'),
    ('マナー', 'フランス料理のマナーは難しい。', 'French dining etiquette is difficult.'),
    ('ミス', '試合でミスをして、負けてしまった。', 'I made a mistake in the match and we lost.'),
    ('スケジュール', '今週のスケジュールを確認する。', 'Check this week''s schedule.'),
    ('スケジュール', '週末はスケジュールがいっぱいだ。', 'My schedule is full this weekend.'),
    ('タイトル', 'タイトルをよく見てから文章を読む。', 'Look carefully at the title before reading the text.'),
    ('タイトル', '有名な映画のタイトルが思い出せない。', 'I cannot remember the title of a famous movie.'),
    ('テーマ', 'この映画のテーマは「愛」だ。', 'The theme of this movie is love.'),
    ('テーマ', '論文のテーマが決まらない。', 'I cannot decide on a topic for my thesis.'),
    ('ストーリー', 'あの映画のストーリーを教えてください。', 'Please tell me the plot of that movie.')
  ) AS examples(word, japanese_sentence, english_translation)
  JOIN public.vocabulary v ON v.word = examples.word
  WHERE NOT EXISTS (
    SELECT 1
    FROM public.example_sentences existing
    WHERE existing.vocab_id = v.id
      AND existing.japanese_sentence = examples.japanese_sentence
  );
END $$;

COMMIT;

-- Verification: L41 must contain 20 entries (20 nouns),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  41 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) AS noun_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 0
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 41
LEFT JOIN public.vocabulary v ON v.id = vb.vocab_id
LEFT JOIN public.word_types wt ON wt.id = v.word_type_id
WHERE b.book_name = '耳から覚える'
GROUP BY b.id, b.book_name;

SELECT v.word, v.reading, v.meaning, wt.type_name, v.verb_group
FROM public.vocabulary_books vb
JOIN public.books b ON b.id = vb.book_id
JOIN public.vocabulary v ON v.id = vb.vocab_id
LEFT JOIN public.word_types wt ON wt.id = v.word_type_id
WHERE b.book_name = '耳から覚える'
  AND vb.lesson_number = 41
ORDER BY v.word;
