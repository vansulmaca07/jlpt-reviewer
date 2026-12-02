-- ============================================================
-- 耳から覚える N3 - Words 861-880
-- Lesson L44 = words 861-880: 11 adverbs, 2 連体詞 stored as adverbs, 7 conjunctions.
-- たった and ほんの are 連体詞 (prenominal adjectivals), stored under the Adverb word type.
-- Missing Adverb / Conjunction word types are created automatically.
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

INSERT INTO public.word_types (type_name)
SELECT 'Conjunction'
WHERE NOT EXISTS (
  SELECT 1 FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%conjunction%' OR type_name LIKE '%接続詞%')
);

DO $$
DECLARE
  v_book_id INTEGER;
  v_n3_level_id INTEGER;
  v_adverb_type_id INTEGER;
  v_conjunction_type_id INTEGER;
BEGIN
  SELECT id INTO v_book_id
  FROM public.books
  WHERE book_name = '耳から覚える'
  LIMIT 1;

  SELECT id INTO v_n3_level_id
  FROM public.jlpt_levels
  WHERE level = 'N3'
  LIMIT 1;

  SELECT id INTO v_adverb_type_id
  FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%adverb%' OR type_name LIKE '%副詞%')
  ORDER BY id
  LIMIT 1;

  SELECT id INTO v_conjunction_type_id
  FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%conjunction%' OR type_name LIKE '%接続詞%')
  ORDER BY id
  LIMIT 1;

  IF v_book_id IS NULL THEN
    RAISE EXCEPTION '耳から覚える book not found. Run migrations 06-10 first.';
  END IF;
  IF v_n3_level_id IS NULL THEN
    RAISE EXCEPTION 'N3 not found in jlpt_levels.';
  END IF;
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types.';
  END IF;
  IF v_conjunction_type_id IS NULL THEN
    RAISE EXCEPTION 'Conjunction not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, CASE data.word_type WHEN 'adv' THEN v_adverb_type_id WHEN 'conj' THEN v_conjunction_type_id END,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('少なくとも', 'すくなくとも', 'at least', 'adv', NULL),
    ('決して', 'けっして', 'never; by no means (with negative)', 'adv', NULL),
    ('少しも', 'すこしも', '(not) at all; (not) in the least (with negative)', 'adv', NULL),
    ('ちっとも', 'ちっとも', '(not) at all; (not) a bit (casual; with negative)', 'adv', NULL),
    ('全く', 'まったく', '(not) at all; completely; entirely; really; truly', 'adv', NULL),
    ('とても', 'とても', 'very; extremely; (cannot) possibly (with negative); casual: とっても', 'adv', NULL),
    ('どんなに', 'どんなに', 'how (much); however; no matter how', 'adv', NULL),
    ('どうしても', 'どうしても', 'by all means; no matter what; (cannot) no matter how hard one tries', 'adv', NULL),
    ('まるで', 'まるで', 'just like; as if; (not) at all (with negative)', 'adv', NULL),
    ('一体', 'いったい', '(what) in the world; (what) on earth (used with question words)', 'adv', NULL),
    ('別に', 'べつに', '(not) particularly; nothing in particular (with negative)', 'adv', NULL),
    ('たった', 'たった', 'only; just; merely (連体詞; used with numbers; colloquial form of ただ)', 'adv', NULL),
    ('ほんの', 'ほんの', 'just; merely; a mere; only a little (連体詞)', 'adv', NULL),
    ('それで', 'それで', 'so; therefore; and then; and so (what happened?) (conversational)', 'conj', NULL),
    ('そこで', 'そこで', 'so; therefore; accordingly; thereupon', 'conj', NULL),
    ('その上', 'そのうえ', 'besides; moreover; in addition; what is more', 'conj', NULL),
    ('また', 'また', 'and; also; moreover; in addition', 'conj', NULL),
    ('又は', 'または', 'or; either ... or', 'conj', NULL),
    ('それとも', 'それとも', 'or; or else (in questions)', 'conj', NULL),
    ('つまり', 'つまり', 'that is; in other words; in short', 'conj', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 44
  FROM public.vocabulary v
  WHERE v.word IN (
    '少なくとも', '決して', '少しも', 'ちっとも', '全く',
    'とても', 'どんなに', 'どうしても', 'まるで', '一体',
    '別に', 'たった', 'ほんの', 'それで', 'そこで',
    'その上', 'また', '又は', 'それとも', 'つまり'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('少なくとも', 'ここから駅まで歩いたら、少なくとも30分はかかるだろう。', 'If you walk from here to the station, it will take at least 30 minutes.'),
    ('少なくとも', '毎日予習をしてください。少なくとも、言葉の意味は調べてきてください。', 'Please prepare every day. At the very least, look up the meanings of the words.'),
    ('決して', 'このことは、決してほかの人には言わないつもりだ。', 'I will never tell anyone else about this.'),
    ('決して', '最後まで決してあきらめるな。', 'Never give up until the very end.'),
    ('少しも', '毎日運動しているのに、少しも体重が減らない。', 'Even though I exercise every day, I do not lose any weight at all.'),
    ('少しも', 'あの人がうそをついているとは、少しも思わなかった。', 'I never suspected in the least that that person was lying.'),
    ('ちっとも', 'あの二人、付き合っているらしいよ。へえ、ちっとも知らなかった。', 'I hear those two are dating. Really? I had no idea at all.'),
    ('ちっとも', 'まわりがうるさいので、ちっとも勉強が進まない。', 'It is so noisy around me that I am not making any progress in my studies.'),
    ('全く', 'タンさんが帰国したことを、私は全く知らなかった。', 'I had no idea at all that Tan had returned home.'),
    ('全く', 'この二つは全く同じように見えるが、実はこちらは偽物なのだ。', 'These two look exactly the same, but this one is actually a fake.'),
    ('全く', '上田君は勉強もしないし欠席も多い。全く困った学生だ。', 'Ueda does not study and is often absent. He is truly a problem student.'),
    ('全く', '最近の若い人たちのマナーはひどいですね。まったくですねえ。', 'The manners of young people these days are terrible. Absolutely.'),
    ('とても', 'このレポートはとてもよく書けている。', 'This report is very well written.'),
    ('とても', 'このケーキ、とってもおいしい。', 'This cake is really delicious.'),
    ('とても', 'こんな大変な仕事、私にはとてもできそうもない。', 'I could not possibly do such a difficult job.'),
    ('どんなに', 'どうして連絡してくれなかったの？　どんなに心配したか、わかる？', 'Why did you not contact me? Do you know how worried I was?'),
    ('どんなに', 'どんなにがんばってもあの人には勝てない。', 'No matter how hard I try, I cannot beat that person.'),
    ('どうしても', 'このレポートはどうしてもあしたまでに完成させなければならない。', 'I absolutely must finish this report by tomorrow.'),
    ('どうしても', 'あしたのパーティーにはどうしても行きたい。', 'I really want to go to tomorrow''s party no matter what.'),
    ('どうしても', 'この問題がどうしてもわからない。', 'No matter how hard I try, I cannot understand this problem.'),
    ('まるで', 'まだ5月なのに、まるで真夏のように暑い。', 'It is still May, but it is as hot as midsummer.'),
    ('まるで', '宝くじが当たった。まるで夢を見ているみたいな気分だ。', 'I won the lottery. It feels just like a dream.'),
    ('まるで', 'きょうの試験は難しくて、まるでできなかった。', 'Today''s exam was so hard that I could not do it at all.'),
    ('一体', 'あの人はいったい何をしているのだろう。', 'What in the world is that person doing?'),
    ('一体', 'あなたはいったい何が言いたいのですか。', 'What on earth are you trying to say?'),
    ('一体', '困った。いったいどうしたらいいのだろう。', 'I am in trouble. What on earth should I do?'),
    ('別に', '別に用はなかったが、声が聞きたくなって母に電話した。', 'I had no particular reason, but I wanted to hear my mother''s voice, so I called her.'),
    ('別に', '何か意見がありますか。いいえ、別に……', 'Do you have any opinions? No, not really...'),
    ('たった', '5,000人の会場に、たった100人しかお客さんが来なかった。', 'Only 100 people came to a venue for 5,000.'),
    ('たった', 'インスタントラーメンは、湯を注いでたった3分でできる。', 'Instant ramen is ready in just three minutes after adding hot water.'),
    ('たった', 'あの人にはたった一度会っただけなのに、なぜか忘れられない。', 'I only met that person once, but for some reason I cannot forget them.'),
    ('ほんの', 'ここから隣町まで、バスでほんの5分しかかからない。', 'It only takes five minutes by bus from here to the next town.'),
    ('ほんの', 'あの子はまだほんの子どもで、何が悪いかよくわかっていない。', 'That kid is still just a child and does not really understand what is wrong.'),
    ('ほんの', 'お世話になり、ありがとうございました。これはほんの気持ちですが、どうぞお受け取りください。', 'Thank you for everything. This is just a small token of my gratitude, but please accept it.'),
    ('ほんの', 'ずっと日照りが続いていたが、きのうほんの少し雨が降った。', 'There has been a long drought, but it rained just a little yesterday.'),
    ('それで', 'けさ駅で事故があった。それで、2～3時間電車が遅れた。', 'There was an accident at the station this morning. So the trains were delayed two to three hours.'),
    ('それで', '彼、インフルエンザなんだって。それで、この1週間お休みだったのか。', 'I heard he has the flu. So that is why he has been off this week.'),
    ('それで', '今の仕事、辞めようかと思っているんだ。それで、その後どうするつもり？', 'I am thinking of quitting my current job. And then what are you going to do?'),
    ('そこで', '新しいパソコンが必要になった。そこで、銀行から貯金を少しおろすことにした。', 'I needed a new computer. So I decided to withdraw some of my savings from the bank.'),
    ('そこで', '今までの薬では治らなかった。そこで、新しい薬をためしてみることにした。', 'The medicine I had been taking did not cure me. So I decided to try a new medicine.'),
    ('その上', '彼女は優秀な研究者だ。そのうえ、性格もいいので、みんなから尊敬されている。', 'She is an excellent researcher. Moreover, she has a good personality, so everyone respects her.'),
    ('その上', 'かぜをひき、そのうえ、おなかもこわして、結局試験を受けられなかった。', 'I caught a cold and on top of that got an upset stomach, so in the end I could not take the exam.'),
    ('また', '彼は銀行員で、また、有名な作家でもある。', 'He is a banker and also a famous writer.'),
    ('また', 'お酒は、飲み方によって、健康のためにもなり、また害にもなる。', 'Depending on how you drink it, alcohol can be good for your health or harmful.'),
    ('また', '正月は、多くの人がうちでお祝いをする。また、最近では旅行先や海外で過ごす人も増えている。', 'Many people celebrate New Year at home. In addition, more people recently spend it traveling or abroad.'),
    ('又は', 'この書類は、黒または青のペンで書くこと。', 'Fill out this document in black or blue pen.'),
    ('又は', '試験に欠席した人は、追試験を受けるか、またはレポートを出してください。', 'Those who missed the exam should either take a makeup exam or submit a report.'),
    ('それとも', 'コーヒーにしますか、それとも紅茶にしますか？', 'Would you like coffee or tea?'),
    ('それとも', '卒業後は国に帰るか、それとも日本で就職するか、迷っている。', 'I cannot decide whether to return to my country after graduation or get a job in Japan.'),
    ('つまり', '彼は、父の姉の息子、つまり私のいとこにあたる。', 'He is my father''s older sister''s son, in other words, my cousin.'),
    ('つまり', 'この仕事は、知識と経験が必要だと思いますが、私にはありません。つまり、あなたには無理だということですか。', 'I think this job requires knowledge and experience, which I do not have. So you are saying it is impossible for you?')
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

-- Verification: L44 must contain 20 entries (13 adverbs, 7 conjunctions),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  44 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%conjunction%' OR wt.type_name LIKE '%接続詞%')) AS conjunction_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) = 13
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%conjunction%' OR wt.type_name LIKE '%接続詞%')) = 7
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 0
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 44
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
  AND vb.lesson_number = 44
ORDER BY v.word;
