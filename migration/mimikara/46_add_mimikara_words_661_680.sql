-- ============================================================
-- 耳から覚える N3 - Words 661-680
-- Lesson L34 = words 661-680: 20 nouns.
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
    ('課題', 'かだい', 'issue; problem; task; (school) assignment', 'noun', NULL),
    ('例外', 'れいがい', 'exception', 'noun', NULL),
    ('基本', 'きほん', 'basics; fundamentals; basis', 'noun', NULL),
    ('記録', 'きろく', 'record; documentation (記録する)', 'noun', NULL),
    ('状態', 'じょうたい', 'condition; state; situation', 'noun', NULL),
    ('出来事', 'できごと', 'event; happening; incident', 'noun', NULL),
    ('場面', 'ばめん', 'scene; situation; sight', 'noun', NULL),
    ('機会', 'きかい', 'opportunity; chance', 'noun', NULL),
    ('距離', 'きょり', 'distance', 'noun', NULL),
    ('提案', 'ていあん', 'proposal; suggestion (提案する)', 'noun', NULL),
    ('やり取り', 'やりとり', 'exchange; giving and taking (やり取りする)', 'noun', NULL),
    ('知識', 'ちしき', 'knowledge', 'noun', NULL),
    ('実力', 'じつりょく', 'real ability; capability', 'noun', NULL),
    ('手段', 'しゅだん', 'means; way; measure', 'noun', NULL),
    ('代表', 'だいひょう', 'representative; representation; typical (代表する)', 'noun', NULL),
    ('影響', 'えいきょう', 'influence; effect; impact (影響する)', 'noun', NULL),
    ('効果', 'こうか', 'effect; effectiveness; result', 'noun', NULL),
    ('印象', 'いんしょう', 'impression', 'noun', NULL),
    ('印', 'しるし', 'mark; sign; symbol; token', 'noun', NULL),
    ('合図', 'あいず', 'signal; sign (合図する)', 'noun', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 34
  FROM public.vocabulary v
  WHERE v.word IN (
    '課題', '例外', '基本', '記録', '状態',
    '出来事', '場面', '機会', '距離', '提案',
    'やり取り', '知識', '実力', '手段', '代表',
    '影響', '効果', '印象', '印', '合図'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('課題', '現在の日本には、高齢化、ごみ問題など、多くの課題がある。', 'Japan today faces many issues, such as an aging society and garbage problems.'),
    ('課題', '鈴木先生の授業では、毎週課題が出される。', 'In Professor Suzuki''s class, assignments are given every week.'),
    ('例外', 'どんな規則にも例外がある。', 'Every rule has exceptions.'),
    ('例外', '休むと試験は受けられないが、病気の場合は例外だ。', 'If you are absent you cannot take the exam, but illness is an exception.'),
    ('基本', '何の練習でも、基本が大切だ。', 'Whatever you practice, the basics are important.'),
    ('記録', '先週の会議の記録を読んだ。', 'I read the record of last week''s meeting.'),
    ('記録', 'この事件を記録に残す必要がある。', 'This incident needs to be put on record.'),
    ('記録', '北島選手は世界新記録で優勝した。', 'Kitajima won with a new world record.'),
    ('記録', 'きのうの雨量は過去最高を記録したそうだ。', 'I heard yesterday''s rainfall set an all-time record.'),
    ('状態', 'あの会社は、いま経営の状態がよくない。', 'That company''s business is in bad shape right now.'),
    ('出来事', '大きなできごと', 'A major event'),
    ('出来事', '毎日のできごとをブログに書く。', 'Write about daily happenings on a blog.'),
    ('場面', '目の前でトラックとバスが衝突した。その場面が夢に出てきた。', 'A truck and a bus collided in front of me. That scene appeared in my dreams.'),
    ('場面', 'ドラマの場面が変わる。', 'The scene of the drama changes.'),
    ('機会', '彼女と二人で話したいのだが、なかなか機会がない。', 'I want to talk with her alone, but I never get the chance.'),
    ('機会', 'バレンタインデーは愛の告白のいい機会だ。', 'Valentine''s Day is a good opportunity to confess your love.'),
    ('距離', '駅からの距離を測る。', 'Measure the distance from the station.'),
    ('距離', 'ここから学校までは、かなり距離がある。', 'It is quite a distance from here to the school.'),
    ('提案', '会議で提案をする。', 'Make a proposal at a meeting.'),
    ('提案', '社長に新しい計画を提案する。', 'Propose a new plan to the company president.'),
    ('やり取り', '友だちとメールをやりとりする。', 'Exchange emails with friends.'),
    ('やり取り', '情報のやりとり', 'An exchange of information'),
    ('知識', '本を読んで知識を身につける。', 'Gain knowledge by reading books.'),
    ('実力', '試合で実力を出す。', 'Show one''s true ability in a match.'),
    ('手段', '問題を解決するために必要な手段をとる。', 'Take the necessary measures to solve the problem.'),
    ('手段', '目的のためには手段を選ばない。', 'Use any means necessary to achieve one''s goal.'),
    ('手段', '手術は最後の手段だ。', 'Surgery is the last resort.'),
    ('代表', 'クラスの代表として会議に参加する。', 'Attend the meeting as the class representative.'),
    ('代表', '結婚式で友人を代表してスピーチする。', 'Give a speech at the wedding on behalf of our friends.'),
    ('代表', '富士山は日本を代表する山だ。', 'Mount Fuji is the mountain that represents Japan.'),
    ('代表', 'この映画はA監督の代表的な作品だ。', 'This movie is one of Director A''s most representative works.'),
    ('影響', '両親の影響で、私も子どものころから絵をかき始めた。', 'Influenced by my parents, I also started drawing as a child.'),
    ('影響', 'アメリカの経済が世界に影響を与えた。', 'The American economy influenced the world.'),
    ('影響', '親の考え方は子どもに影響する。', 'Parents'' ways of thinking influence their children.'),
    ('効果', 'この薬を飲んだら、すぐに効果が出た。', 'When I took this medicine, it took effect right away.'),
    ('印象', '彼女と初めて会ったとき、優しそうな人だという印象を受けた。', 'When I first met her, I got the impression that she was a kind person.'),
    ('印象', '彼は昔、よく先生に怒られていたという印象がある。', 'I have the impression that he was often scolded by teachers in the past.'),
    ('印', '地図の目的地にしるしをつける。', 'Put a mark on the destination on the map.'),
    ('印', '〒は郵便局のしるしだ。', '〒 is the symbol for a post office.'),
    ('印', 'ハトは平和のしるしだ。', 'The dove is a symbol of peace.'),
    ('印', '愛のしるしに恋人に指輪を贈る。', 'Give a ring to one''s sweetheart as a token of love.'),
    ('合図', '友だちに目で合図する。', 'Signal to a friend with one''s eyes.'),
    ('合図', '友だちに目で合図を送る。', 'Send a signal to a friend with one''s eyes.')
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

-- Verification: L34 must contain 20 entries (20 nouns),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  34 AS lesson_number,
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
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 34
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
  AND vb.lesson_number = 34
ORDER BY v.word;
