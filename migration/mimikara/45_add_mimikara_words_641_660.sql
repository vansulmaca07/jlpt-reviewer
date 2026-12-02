-- ============================================================
-- 耳から覚える N3 - Words 641-660
-- Lesson L33 = words 641-660: 20 nouns.
-- 禁止 is also a Soumatome word; this upsert enriches its meaning and keeps the Soumatome link.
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
    ('治療', 'ちりょう', 'medical treatment; therapy (治療する)', 'noun', NULL),
    ('症状', 'しょうじょう', 'symptom; condition (of illness)', 'noun', NULL),
    ('予防', 'よぼう', 'prevention; precaution (予防する)', 'noun', NULL),
    ('栄養', 'えいよう', 'nutrition; nourishment', 'noun', NULL),
    ('手術', 'しゅじゅつ', 'surgery; operation (手術する)', 'noun', NULL),
    ('死亡', 'しぼう', 'death (死亡する)', 'noun', NULL),
    ('命', 'いのち', 'life', 'noun', NULL),
    ('一生', 'いっしょう', 'whole life; lifetime; forever (as an adverb)', 'noun', NULL),
    ('誤解', 'ごかい', 'misunderstanding (誤解する)', 'noun', NULL),
    ('後悔', 'こうかい', 'regret (後悔する)', 'noun', NULL),
    ('訳', 'わけ', 'reason; cause; meaning; sense', 'noun', NULL),
    ('態度', 'たいど', 'attitude; manner; behavior', 'noun', NULL),
    ('癖', 'くせ', 'habit; quirk; peculiarity', 'noun', NULL),
    ('礼儀', 'れいぎ', 'manners; etiquette; courtesy', 'noun', NULL),
    ('文句', 'もんく', 'complaint; objection; words; phrase (of a song or text)', 'noun', NULL),
    ('表情', 'ひょうじょう', '(facial) expression', 'noun', NULL),
    ('表面', 'ひょうめん', 'surface; outside; appearance', 'noun', NULL),
    ('禁煙', 'きんえん', 'no smoking; quitting smoking (禁煙する)', 'noun', NULL),
    ('禁止', 'きんし', 'prohibition; ban (禁止する)', 'noun', NULL),
    ('完成', 'かんせい', 'completion (完成する)', 'noun', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 33
  FROM public.vocabulary v
  WHERE v.word IN (
    '治療', '症状', '予防', '栄養', '手術',
    '死亡', '命', '一生', '誤解', '後悔',
    '訳', '態度', '癖', '礼儀', '文句',
    '表情', '表面', '禁煙', '禁止', '完成'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('治療', '病気を治療した。', 'I had my illness treated.'),
    ('治療', '虫歯の治療を受けた。', 'I received treatment for a cavity.'),
    ('症状', 'かぜの症状は、熱、せき、鼻水などだ。', 'The symptoms of a cold are fever, cough, runny nose, and so on.'),
    ('予防', 'かぜの予防', 'Cold prevention'),
    ('予防', '災害を予防する。', 'Prevent disasters.'),
    ('栄養', '栄養のある食べ物', 'Nutritious food'),
    ('栄養', '健康のために、栄養に気をつけましょう。', 'Let us pay attention to nutrition for our health.'),
    ('手術', '胃の手術を受けた。', 'I had stomach surgery.'),
    ('死亡', '死亡の原因を調べる。', 'Investigate the cause of death.'),
    ('死亡', '事故で3名死亡した。', 'Three people died in the accident.'),
    ('命', '命は大切にしなければならない。', 'Life must be treasured.'),
    ('一生', 'ピカソの一生を調べる。', 'Research Picasso''s life.'),
    ('一生', '幸せな一生を送る。', 'Live a happy life.'),
    ('一生', 'あなたのことは、一生忘れません。', 'I will never forget you as long as I live.'),
    ('誤解', '誤解がないようにするには、よく話し合うことが大切だ。', 'To avoid misunderstandings, it is important to talk things through.'),
    ('誤解', 'テストで問題の意味を誤解して答えを間違えた。', 'I misunderstood the meaning of the question on the test and got the answer wrong.'),
    ('後悔', '私は若いころに勉強しなかったことを、とても後悔している。', 'I deeply regret not studying when I was young.'),
    ('訳', '遅刻したわけを話す。', 'Explain the reason for being late.'),
    ('訳', '二人が別れたわけを知りたい。', 'I want to know why the two of them broke up.'),
    ('訳', '彼が言っていることは、わけがわからない。', 'What he is saying makes no sense.'),
    ('態度', 'あの学生は、授業中の態度が悪い。', 'That student has a bad attitude in class.'),
    ('態度', 'あいまいな態度をとる。', 'Take an ambiguous stance.'),
    ('態度', '好きか嫌いか、態度をはっきりさせる。', 'Make it clear whether you like it or not.'),
    ('癖', '私のくせは、困ったとき頭をかくことだ。', 'My habit is scratching my head when I am in trouble.'),
    ('癖', '正しい形を見て練習しないと、字にへんなくせがつく。', 'If you do not practice by looking at the correct shapes, your handwriting will develop strange habits.'),
    ('礼儀', '目上の人への礼儀', 'Courtesy toward one''s superiors'),
    ('礼儀', 'あの人は礼儀を知らない。', 'That person has no manners.'),
    ('文句', '給料に文句がある。', 'I have complaints about my salary.'),
    ('文句', '店に商品について文句を言う。', 'Complain to the store about a product.'),
    ('文句', '小説の文句を引用する。', 'Quote a passage from a novel.'),
    ('表情', 'あの人は表情が豊かだ。', 'That person is very expressive.'),
    ('表情', '表情を変える。', 'Change one''s expression.'),
    ('表面', '水の表面', 'The surface of the water'),
    ('表面', 'あのビルは表面にタイルが張ってある。', 'That building has tiles on its surface.'),
    ('表面', 'あの人は表面はやさしそうだが、実はいじが悪い。', 'That person seems kind on the surface, but is actually mean.'),
    ('禁煙', 'この部屋は禁煙です。', 'Smoking is not allowed in this room.'),
    ('禁煙', '子どもが生まれるので、禁煙することにした。', 'Because our child is going to be born, I decided to quit smoking.'),
    ('禁止', '美術館の中では、写真をとることは禁止されている。', 'Taking pictures is prohibited inside the museum.'),
    ('禁止', '館内への食べ物、飲み物の持ち込みは禁止です。', 'Bringing food and drinks into the building is prohibited.'),
    ('完成', '建物が完成した。', 'The building was completed.'),
    ('完成', '半年かけて論文を完成させた。', 'I spent six months completing my thesis.')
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

-- Verification: L33 must contain 20 entries (20 nouns),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  33 AS lesson_number,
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
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 33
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
  AND vb.lesson_number = 33
ORDER BY v.word;
