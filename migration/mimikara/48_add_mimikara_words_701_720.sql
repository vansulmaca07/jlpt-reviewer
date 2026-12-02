-- ============================================================
-- 耳から覚える N3 - Words 701-720
-- Lesson L36 = words 701-720: 15 nouns, 5 verbs.
-- Safe to re-run: existing vocabulary, links, and examples are reused.
-- ============================================================

BEGIN;

ALTER TABLE public.vocabulary
  ADD COLUMN IF NOT EXISTS verb_group TEXT;

DO $$
DECLARE
  v_book_id INTEGER;
  v_n3_level_id INTEGER;
  v_verb_type_id INTEGER;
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

  SELECT id INTO v_verb_type_id
  FROM public.word_types
  WHERE ((LOWER(type_name) LIKE '%verb%' AND LOWER(type_name) NOT LIKE '%adverb%') OR type_name LIKE '%動詞%')
  ORDER BY id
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
  IF v_verb_type_id IS NULL THEN
    RAISE EXCEPTION 'Verb not found in word_types.';
  END IF;
  IF v_noun_type_id IS NULL THEN
    RAISE EXCEPTION 'Noun not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, CASE data.word_type WHEN 'verb' THEN v_verb_type_id WHEN 'noun' THEN v_noun_type_id END,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('商品', 'しょうひん', 'product; goods; merchandise', 'noun', NULL),
    ('質', 'しつ', 'quality', 'noun', NULL),
    ('型', 'かた', 'model; type; style; pattern (~がた as a suffix)', 'noun', NULL),
    ('生産', 'せいさん', 'production; manufacturing (生産する)', 'noun', NULL),
    ('消費', 'しょうひ', 'consumption; spending (消費する)', 'noun', NULL),
    ('物価', 'ぶっか', 'prices (of commodities); cost of living', 'noun', NULL),
    ('倒産', 'とうさん', 'bankruptcy; going out of business (倒産する)', 'noun', NULL),
    ('携帯', 'けいたい', 'carrying (on one''s person); portable; cell phone (携帯する)', 'noun', NULL),
    ('現代', 'げんだい', 'the present age; modern times; today', 'noun', NULL),
    ('世紀', 'せいき', 'century', 'noun', NULL),
    ('文化', 'ぶんか', 'culture', 'noun', NULL),
    ('都市', 'とし', 'city; urban area', 'noun', NULL),
    ('地方', 'ちほう', 'region; area; the provinces; rural areas', 'noun', NULL),
    ('戦争', 'せんそう', 'war (戦争する)', 'noun', NULL),
    ('平和', 'へいわ', 'peace; peaceful (平和な)', 'noun', NULL),
    ('上る', 'のぼる', 'to go up; to climb; to rise; to reach (a number)', 'verb', 'Group 1 (Godan)'),
    ('下る', 'くだる', 'to go down; to descend', 'verb', 'Group 1 (Godan)'),
    ('進む', 'すすむ', 'to advance; to move forward; to progress; to be fast (clock); to go on to (school); to worsen (illness)', 'verb', 'Group 1 (Godan)'),
    ('進める', 'すすめる', 'to move forward; to advance; to proceed with; to set (a clock) forward', 'verb', 'Group 2 (Ichidan)'),
    ('通る', 'とおる', 'to pass (through); to go through; to run (road); to be cooked through; to pass (an exam); to be accepted (opinion)', 'verb', 'Group 1 (Godan)')
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 36
  FROM public.vocabulary v
  WHERE v.word IN (
    '商品', '質', '型', '生産', '消費',
    '物価', '倒産', '携帯', '現代', '世紀',
    '文化', '都市', '地方', '戦争', '平和',
    '上る', '下る', '進む', '進める', '通る'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('商品', '店に商品を並べる。', 'Display merchandise in a store.'),
    ('質', 'このメーカーの製品は質がいい。', 'This manufacturer''s products are of good quality.'),
    ('型', '新しい型のパソコンを買った。', 'I bought a new model of computer.'),
    ('生産', '日本は農作物の生産が少ない。', 'Japan produces few agricultural crops.'),
    ('生産', '工場でカメラを生産する。', 'Produce cameras at a factory.'),
    ('消費', '牛乳の消費が減っている。', 'Milk consumption is decreasing.'),
    ('消費', '運動してカロリーを消費する。', 'Burn calories by exercising.'),
    ('物価', '東京は物価が高い。', 'Prices in Tokyo are high.'),
    ('倒産', '会社が倒産する。', 'A company goes bankrupt.'),
    ('携帯', '外国人はいつも外国人登録証を携帯していなければならない。', 'Foreigners must always carry their alien registration card.'),
    ('携帯', '私はたばこを吸うので、いつも携帯用灰皿を持ち歩いている。', 'I smoke, so I always carry a portable ashtray.'),
    ('現代', '現代は情報の時代だと言われている。', 'The present day is said to be the age of information.'),
    ('世紀', '21世紀が始まった。', 'The 21st century began.'),
    ('文化', '日本の文化', 'Japanese culture'),
    ('文化', '文化が発達する。', 'A culture develops.'),
    ('都市', '都市に人口が集中する。', 'The population concentrates in cities.'),
    ('都市', '新しい都市を建設する。', 'Build a new city.'),
    ('地方', '雨が多い地方では、植物がよく育つ。', 'Plants grow well in regions with a lot of rain.'),
    ('地方', '地方から都会へ出て働く。', 'Leave the countryside to work in the city.'),
    ('戦争', 'A国とB国の間で戦争が起きた。', 'War broke out between Country A and Country B.'),
    ('戦争', '戦争が終わって平和になった。', 'The war ended and peace came.'),
    ('平和', '世界の平和を守る。', 'Protect world peace.'),
    ('平和', '争いを平和的に解決した。', 'The dispute was resolved peacefully.'),
    ('平和', '平和な家庭', 'A peaceful home'),
    ('平和', '平和に暮らす。', 'Live in peace.'),
    ('上る', '東京タワーに上る。', 'Go up Tokyo Tower.'),
    ('上る', '煙が空に上る。', 'Smoke rises into the sky.'),
    ('上る', '地震の死者は、5,000人に上った。', 'The death toll from the earthquake reached 5,000.'),
    ('下る', '坂を下る。', 'Go down a slope.'),
    ('下る', '川を下る。', 'Go down a river.'),
    ('進む', '出口に向かって進む。', 'Move toward the exit.'),
    ('進む', '1歩前にお進みください。', 'Please step forward.'),
    ('進む', '工事は予定通り進んでいる。', 'The construction is progressing as scheduled.'),
    ('進む', '日本は科学技術が進んでいる。', 'Japan is advanced in science and technology.'),
    ('進む', 'この時計は5分進んでいる。', 'This clock is five minutes fast.'),
    ('進む', '4月から高校に進みます。', 'I will go on to high school in April.'),
    ('進む', '病気はかなり進んでいる。', 'The illness has progressed considerably.'),
    ('進める', 'もう少し車を前に進めてください。', 'Please move the car forward a little more.'),
    ('進める', '会議の準備を進める。', 'Proceed with preparations for the meeting.'),
    ('進める', 'オフィスのコンピュータ化を進める。', 'Push ahead with computerizing the office.'),
    ('進める', '時計を10分進める。', 'Set the clock forward ten minutes.'),
    ('通る', 'この道は車がたくさん通る。', 'Many cars pass along this road.'),
    ('通る', '改札を通ってホームに上がる。', 'Go through the ticket gate and up to the platform.'),
    ('通る', '私の町の真ん中に大きな道が通っている。', 'A big road runs through the middle of my town.'),
    ('通る', 'この肉はよく火が通っていない。', 'This meat is not cooked through.'),
    ('通る', '無事、試験に通った。', 'I safely passed the exam.'),
    ('通る', '会議で私の意見が通った。', 'My opinion was accepted at the meeting.')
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

-- Verification: L36 must contain 20 entries (5 verbs, 15 nouns),
-- verb groups (4 Group 1 (Godan), 1 Group 2 (Ichidan)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  36 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) AS verb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) AS noun_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) = 5
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) = 15
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 5
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 36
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
  AND vb.lesson_number = 36
ORDER BY v.word;
