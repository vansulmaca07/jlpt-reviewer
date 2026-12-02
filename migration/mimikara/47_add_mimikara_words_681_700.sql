-- ============================================================
-- 耳から覚える N3 - Words 681-700
-- Lesson L35 = words 681-700: 20 nouns.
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
    ('共通', 'きょうつう', 'common; shared (共通する)', 'noun', NULL),
    ('強調', 'きょうちょう', 'emphasis; stress (強調する)', 'noun', NULL),
    ('省略', 'しょうりゃく', 'abbreviation; omission (省略する)', 'noun', NULL),
    ('挑戦', 'ちょうせん', 'challenge; attempt (挑戦する)', 'noun', NULL),
    ('やる気', 'やるき', 'motivation; willingness; drive', 'noun', NULL),
    ('勇気', 'ゆうき', 'courage; bravery', 'noun', NULL),
    ('資格', 'しかく', 'qualification; license; eligibility; right (to do)', 'noun', NULL),
    ('申請', 'しんせい', 'application; request (申請する)', 'noun', NULL),
    ('本人', 'ほんにん', 'the person in question; the person himself or herself', 'noun', NULL),
    ('契約', 'けいやく', 'contract; agreement (契約する)', 'noun', NULL),
    ('証明', 'しょうめい', 'proof; evidence; certification (証明する)', 'noun', NULL),
    ('変更', 'へんこう', 'change; alteration; modification (変更する)', 'noun', NULL),
    ('保存', 'ほぞん', 'preservation; storage; saving (data) (保存する)', 'noun', NULL),
    ('保護', 'ほご', 'protection; conservation; custody; (social) welfare (保護する)', 'noun', NULL),
    ('環境', 'かんきょう', 'environment; surroundings', 'noun', NULL),
    ('資源', 'しげん', 'resources', 'noun', NULL),
    ('不足', 'ふそく', 'shortage; insufficiency; lack (不足する)', 'noun', NULL),
    ('平均', 'へいきん', 'average; mean; evenness (平均する)', 'noun', NULL),
    ('割合', 'わりあい', 'ratio; proportion; rate; relatively (割合に as an adverb)', 'noun', NULL),
    ('商売', 'しょうばい', 'business; trade; commerce (商売する)', 'noun', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 35
  FROM public.vocabulary v
  WHERE v.word IN (
    '共通', '強調', '省略', '挑戦', 'やる気',
    '勇気', '資格', '申請', '本人', '契約',
    '証明', '変更', '保存', '保護', '環境',
    '資源', '不足', '平均', '割合', '商売'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('共通', '二人の共通の趣味は音楽だ。', 'The hobby the two share is music.'),
    ('共通', '横浜と神戸の共通点は、大きな港があることだ。', 'What Yokohama and Kobe have in common is that they have large ports.'),
    ('共通', '少子高齢化は先進国に共通する問題だ。', 'The declining birthrate and aging population is a problem common to developed countries.'),
    ('強調', '大事な点を強調して説明する。', 'Explain while emphasizing the important points.'),
    ('省略', 'くわしい説明を省略して簡単に話す。', 'Omit the detailed explanation and speak simply.'),
    ('挑戦', 'むずかしい課題に挑戦する。', 'Take on a difficult task.'),
    ('挑戦', '世界記録への挑戦', 'An attempt at the world record'),
    ('やる気', 'やる気のある人', 'A motivated person'),
    ('やる気', 'ほめられてやる気になる。', 'Being praised makes me motivated.'),
    ('勇気', '困難に立ち向かう勇気', 'The courage to face difficulties'),
    ('勇気', '勇気を出してプロポーズする。', 'Summon up courage and propose.'),
    ('資格', '弁護士の資格を取る。', 'Obtain a lawyer''s qualification.'),
    ('資格', '彼女は奨学金をもらう資格が十分ある。', 'She is fully eligible to receive a scholarship.'),
    ('資格', 'あなたも同じことをしたのだから、あなたに彼を悪く言う資格はない。', 'You did the same thing, so you have no right to speak ill of him.'),
    ('申請', 'パスポートの申請', 'A passport application'),
    ('申請', '大使館でビザを申請する。', 'Apply for a visa at the embassy.'),
    ('本人', '通帳は貯金をする本人が作らなければならない。', 'A bankbook must be opened by the person who will make the deposits.'),
    ('契約', 'アパートを2年間借りる契約をした。', 'I signed a contract to rent the apartment for two years.'),
    ('契約', 'わが社は今度、A社と契約を結ぶことになった。', 'Our company is going to sign a contract with Company A.'),
    ('証明', '銀行口座を開くときには、身分を証明するものが必要だ。', 'When opening a bank account, you need something that proves your identity.'),
    ('証明', '無実を証明する。', 'Prove one''s innocence.'),
    ('変更', '予定の変更を行う。', 'Make a change to the schedule.'),
    ('変更', '旅行先を沖縄から北海道に変更する。', 'Change the travel destination from Okinawa to Hokkaido.'),
    ('保存', '食料の保存', 'Food preservation'),
    ('保存', 'パソコンにデータを保存する。', 'Save data on the computer.'),
    ('保護', '自然を保護する。', 'Protect nature.'),
    ('保護', 'プライバシーの保護', 'Protection of privacy'),
    ('保護', '警察に保護される。', 'Be taken into police custody.'),
    ('保護', '病気で働けないので、生活保護を受けている。', 'I cannot work because of illness, so I am receiving welfare.'),
    ('環境', '都心より、環境のいい郊外に住みたい。', 'I would rather live in the suburbs with a good environment than in the city center.'),
    ('資源', '資源を有効に利用する。', 'Use resources effectively.'),
    ('不足', '野菜が不足した食事', 'A meal lacking vegetables'),
    ('不足', '戦争で食料が不足する。', 'Food runs short because of the war.'),
    ('平均', 'テストの点を平均する。', 'Average the test scores.'),
    ('平均', '1日に平均1800キロカロリーの食事をとる。', 'I eat an average of 1,800 kilocalories a day.'),
    ('平均', '商品の質が平均している。', 'The quality of the products is uniform.'),
    ('割合', 'デパートの客は女性の割合が高い。', 'Women make up a high proportion of department store customers.'),
    ('割合', '年に10%の割合で売り上げが伸びている。', 'Sales are growing at a rate of 10% per year.'),
    ('割合', '試験は割合簡単だった。', 'The exam was relatively easy.'),
    ('商売', '父は衣料品の商売をしている。', 'My father is in the clothing business.')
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

-- Verification: L35 must contain 20 entries (20 nouns),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  35 AS lesson_number,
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
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 35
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
  AND vb.lesson_number = 35
ORDER BY v.word;
