-- ============================================================
-- 耳から覚える N3 - Words 621-640
-- Lesson L32 = words 621-640: 15 adverbs, 5 nouns.
-- Missing Adverb word types are created automatically.
-- Safe to re-run: existing vocabulary, links, and examples are reused.
-- ============================================================

BEGIN;

ALTER TABLE public.vocabulary
  ADD COLUMN IF NOT EXISTS verb_group TEXT;

INSERT INTO public.word_types (type_name)
SELECT 'Adverb'
WHERE NOT EXISTS (
  SELECT 1 FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%adverb%' OR type_name LIKE '%副詞%')
);

DO $$
DECLARE
  v_book_id INTEGER;
  v_n3_level_id INTEGER;
  v_noun_type_id INTEGER;
  v_adverb_type_id INTEGER;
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

  SELECT id INTO v_adverb_type_id
  FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%adverb%' OR type_name LIKE '%副詞%')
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
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, CASE data.word_type WHEN 'noun' THEN v_noun_type_id WHEN 'adv' THEN v_adverb_type_id END,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('もちろん', 'もちろん', 'of course; naturally', 'adv', NULL),
    ('やはり', 'やはり', 'as expected; after all; still; also やっぱり (casual)', 'adv', NULL),
    ('きっと', 'きっと', 'surely; certainly; without fail', 'adv', NULL),
    ('ぜひ', 'ぜひ', 'by all means; really (want to); certainly', 'adv', NULL),
    ('なるべく', 'なるべく', 'as much as possible; if possible', 'adv', NULL),
    ('案外', 'あんがい', 'unexpectedly; surprisingly', 'adv', NULL),
    ('もしかすると', 'もしかすると', 'maybe; perhaps; possibly (also もしかしたら / もしかして)', 'adv', NULL),
    ('まさか', 'まさか', 'no way; surely not; never (dreamed of)', 'adv', NULL),
    ('うっかり', 'うっかり', 'carelessly; absentmindedly; inadvertently (うっかりする)', 'adv', NULL),
    ('つい', 'つい', 'unintentionally; in spite of oneself; just (a moment ago)', 'adv', NULL),
    ('思わず', 'おもわず', 'instinctively; involuntarily; unconsciously', 'adv', NULL),
    ('ほっと', 'ほっと', 'relieved; with a sigh of relief (ほっとする)', 'adv', NULL),
    ('いらいら', 'いらいら', 'irritated; impatient; on edge (いらいらする)', 'adv', NULL),
    ('のんびり', 'のんびり', 'leisurely; carefree; relaxed (のんびりする)', 'adv', NULL),
    ('実は', 'じつは', 'actually; to tell the truth; as a matter of fact', 'adv', NULL),
    ('読書', 'どくしょ', 'reading (books) (読書する)', 'noun', NULL),
    ('演奏', 'えんそう', 'musical performance; playing an instrument (演奏する)', 'noun', NULL),
    ('芸術', 'げいじゅつ', 'art; the arts', 'noun', NULL),
    ('検査', 'けんさ', 'inspection; examination; (medical) test (検査する)', 'noun', NULL),
    ('血液', 'けつえき', 'blood', 'noun', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 32
  FROM public.vocabulary v
  WHERE v.word IN (
    'もちろん', 'やはり', 'きっと', 'ぜひ', 'なるべく',
    '案外', 'もしかすると', 'まさか', 'うっかり', 'つい',
    '思わず', 'ほっと', 'いらいら', 'のんびり', '実は',
    '読書', '演奏', '芸術', '検査', '血液'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('もちろん', 'マンションを買った。もちろん、ローンでだ。', 'I bought a condo. With a loan, of course.'),
    ('もちろん', 'あしたのパーティーに行く？　もちろん。', 'Are you going to tomorrow''s party? Of course.'),
    ('もちろん', '彼は中国に10年住んでいたから、もちろん中国語が話せるはずだ。', 'He lived in China for ten years, so of course he should be able to speak Chinese.'),
    ('やはり', 'やはりAチームが勝った。予想通りだった。', 'As expected, Team A won. It was just as predicted.'),
    ('やはり', '私のふるさとでは、今でもやはり旧暦で正月を祝うんです。', 'In my hometown, we still celebrate New Year according to the old calendar.'),
    ('やはり', '赤いのがいいなあ。あ、黒いのもいいかなあ……やっぱり赤いのにしよう。', 'The red one looks good. Oh, maybe the black one too... After all, I will go with the red one.'),
    ('きっと', '田中さんはいつも遅刻するから、きょうもきっと遅れてくるだろう。', 'Tanaka is always late, so he will surely be late today too.'),
    ('きっと', 'あなたなら、きっと合格できますよ。', 'You will surely pass.'),
    ('きっと', '来週中にはきっと返すよ。', 'I will definitely pay you back sometime next week.'),
    ('ぜひ', '若いときに、ぜひ留学したいと思っている。', 'I really want to study abroad while I am young.'),
    ('ぜひ', '日本へいらっしゃったら、ぜひ私のうちに泊まってください。', 'When you come to Japan, please be sure to stay at my house.'),
    ('なるべく', 'なるべく辞書を見ないで、この本を読んでみてください。', 'Try to read this book without looking at a dictionary as much as possible.'),
    ('なるべく', 'かぜがはやっているときは、人の多いところへはなるべく行かないほうがいい。', 'When colds are going around, it is better to avoid crowded places as much as possible.'),
    ('案外', 'きょうはくもっているが、案外暖かい。', 'It is cloudy today, but surprisingly warm.'),
    ('案外', '道が込んでいたが、案外早く着いた。', 'The roads were crowded, but I arrived surprisingly early.'),
    ('もしかすると', '体調が悪いので、もしかすると、あした休むかもしれません。', 'I am not feeling well, so I may possibly be absent tomorrow.'),
    ('もしかすると', 'このごろ成績が上がってきたから、もしかしたらT大学に合格できるかもしれない。', 'My grades have been improving lately, so I might be able to get into T University.'),
    ('もしかすると', '北村さん、もしかして河内さんのことが好きなんじゃない？', 'Kitamura, could it be that you like Kawachi?'),
    ('まさか', 'あの二人、離婚するそうだよ。まさか！　あんなに仲がよかったのに。', 'I heard those two are getting divorced. No way! They got along so well.'),
    ('まさか', 'あの成績のいい小林さんが、まさかT大学に落ちるとは思わなかった。', 'I never dreamed that Kobayashi, with such good grades, would fail to get into T University.'),
    ('うっかり', 'うっかりして、さとうと塩を間違えて入れてしまった。', 'I carelessly put in salt instead of sugar.'),
    ('うっかり', '買い物に行くのに、うっかりさいふを忘れて出かけてしまった。', 'I went out shopping and absentmindedly forgot my wallet.'),
    ('つい', '禁煙しようと思うのだが、食事の後などについ吸ってしまう。', 'I try to quit smoking, but I end up smoking after meals in spite of myself.'),
    ('つい', '疲れていたので、会議中につい居眠りしてしまった。', 'I was tired, so I accidentally dozed off during the meeting.'),
    ('思わず', '夜道で急に肩をたたかれ、思わずワーッと叫んでしまった。', 'Someone suddenly tapped my shoulder on a dark street, and I involuntarily screamed.'),
    ('ほっと', '試験が終わってほっとした。', 'I was relieved that the exam was over.'),
    ('ほっと', 'ガンではないとわかってほっとした。', 'I was relieved to learn it was not cancer.'),
    ('いらいら', '急いでいるのにバスがなかなか来なくていらいらした。', 'I was in a hurry, but the bus would not come, and I got irritated.'),
    ('のんびり', '半年ほどとても忙しかった。温泉へでも行ってのんびりしたい。', 'I have been very busy for about six months. I want to go to a hot spring and relax.'),
    ('のんびり', '定年退職後はふるさとへ帰ってのんびり暮らしたい。', 'After retirement, I want to return to my hometown and live a relaxed life.'),
    ('のんびり', '準備できた？　まだ。のんびりしてると間に合わないよ。', 'Are you ready? Not yet. If you dawdle, you will not make it in time.'),
    ('実は', 'きのう言ったことは、実はうそなんです。', 'What I said yesterday was actually a lie.'),
    ('実は', 'あら、鈴木さん。何かご用ですか。ええ、実は、お願いがあって……', 'Oh, Suzuki. Is there something you need? Yes, actually, I have a favor to ask...'),
    ('読書', '趣味は読書だ。', 'My hobby is reading.'),
    ('読書', '休日に読書をする。', 'I read books on my days off.'),
    ('演奏', '楽器を演奏する。', 'Play a musical instrument.'),
    ('芸術', '美術、音楽、文学、演劇などは、みな、芸術の一種であると言える。', 'Fine art, music, literature, theater, and so on can all be called forms of art.'),
    ('検査', '空港では、必ず持ち物の検査がある。', 'At the airport, there is always an inspection of your belongings.'),
    ('検査', '病院で脳の検査を受けた。', 'I had a brain examination at the hospital.'),
    ('血液', '体の中を血液が流れている。', 'Blood flows through the body.')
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

-- Verification: L32 must contain 20 entries (5 nouns, 15 adverbs),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  32 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) AS noun_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) = 5
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) = 15
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 0
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 32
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
  AND vb.lesson_number = 32
ORDER BY v.word;
