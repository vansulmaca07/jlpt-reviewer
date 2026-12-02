-- ============================================================
-- 耳から覚える N3 - Words 601-620
-- Lesson L31 = words 601-620: 20 adverbs.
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
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, v_adverb_type_id,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('一杯', 'いっぱい', 'a lot; full; to the fullest (いっぱいに); the whole (~いっぱい)', 'adv', NULL),
    ('ぎりぎり', 'ぎりぎり', 'barely; just in time; at the last minute; the limit', 'adv', NULL),
    ('ぴったり', 'ぴったり', 'exactly; closely; perfectly (fitting); suddenly (stop); also ぴたりと', 'adv', NULL),
    ('たいてい', 'たいてい', 'usually; mostly; most', 'adv', NULL),
    ('同時に', 'どうじに', 'simultaneously; at the same time; while also', 'adv', NULL),
    ('前もって', 'まえもって', 'in advance; beforehand', 'adv', NULL),
    ('すぐ', 'すぐ', 'immediately; right away; right (nearby); also すぐに', 'adv', NULL),
    ('もうすぐ', 'もうすぐ', 'soon; before long; almost', 'adv', NULL),
    ('突然', 'とつぜん', 'suddenly; abruptly; sudden', 'adv', NULL),
    ('あっという間に', 'あっというまに', 'in an instant; in a flash; before you know it', 'adv', NULL),
    ('いつの間にか', 'いつのまにか', 'before one knows it; unnoticed', 'adv', NULL),
    ('しばらく', 'しばらく', 'for a while; for a moment; for a long time', 'adv', NULL),
    ('ずっと', 'ずっと', 'by far; much (more); long (ago); all the time; the whole time', 'adv', NULL),
    ('相変わらず', 'あいかわらず', 'as usual; as ever; unchanged', 'adv', NULL),
    ('次々に', 'つぎつぎに', 'one after another; in succession (also 次々と)', 'adv', NULL),
    ('どんどん', 'どんどん', 'rapidly; steadily; more and more; (sound) bang; knock', 'adv', NULL),
    ('ますます', 'ますます', 'increasingly; more and more', 'adv', NULL),
    ('やっと', 'やっと', 'finally; at last; barely; just barely', 'adv', NULL),
    ('とうとう', 'とうとう', 'finally; at long last; after all (in the end, with negative)', 'adv', NULL),
    ('ついに', 'ついに', 'at last; finally; in the end (with negative)', 'adv', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 31
  FROM public.vocabulary v
  WHERE v.word IN (
    '一杯', 'ぎりぎり', 'ぴったり', 'たいてい', '同時に',
    '前もって', 'すぐ', 'もうすぐ', '突然', 'あっという間に',
    'いつの間にか', 'しばらく', 'ずっと', '相変わらず', '次々に',
    'どんどん', 'ますます', 'やっと', 'とうとう', 'ついに'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('一杯', '会場には子どもたちがいっぱいいて、とてもにぎやかだった。', 'There were lots of children at the venue, and it was very lively.'),
    ('一杯', 'もう、おなかがいっぱいだ。', 'I am already full.'),
    ('一杯', '姉の部屋は本でいっぱいだ。', 'My older sister''s room is full of books.'),
    ('一杯', '窓をいっぱいに開く。', 'Open the window all the way.'),
    ('ぎりぎり', '走れば、9時の電車にぎりぎり間に合うだろう。', 'If you run, you will probably just make the 9:00 train.'),
    ('ぎりぎり', 'ぎりぎりまで待ったが、田中君は来なかった。', 'I waited until the last minute, but Tanaka did not come.'),
    ('ぎりぎり', 'ぎりぎりで1級に合格することができた。', 'I barely passed Level 1.'),
    ('ぴったり', '7時ぴったりにめざまし時計をセットした。', 'I set the alarm clock for exactly 7:00.'),
    ('ぴったり', '窓をぴったり閉めてください。', 'Please close the window tightly.'),
    ('ぴったり', '二人の意見はぴったり一致した。', 'Their opinions matched perfectly.'),
    ('ぴったり', 'そのネクタイ、きょうのスーツにぴったりだね。', 'That tie goes perfectly with today''s suit.'),
    ('ぴったり', '薬を飲むとせきがぴたりとやんだ。', 'When I took the medicine, my cough stopped suddenly.'),
    ('たいてい', '日曜日はたいていうちにいます。', 'I am usually at home on Sundays.'),
    ('たいてい', 'たいていの人が田中さんの意見に賛成した。', 'Most people agreed with Tanaka''s opinion.'),
    ('同時に', '二人は同時にゴールした。', 'The two reached the finish line at the same time.'),
    ('同時に', '電気が消えた。同時に非常ベルが鳴り始めた。', 'The lights went out. At the same time, the emergency bell began to ring.'),
    ('同時に', '駅から近いアパートは便利だが、同時に、家賃も高い。', 'Apartments near the station are convenient, but at the same time, the rent is high.'),
    ('同時に', '彼女は私の妻であると同時に、仕事のパートナーでもある。', 'She is my wife and at the same time my business partner.'),
    ('前もって', 'もし欠席する場合は、前もってご連絡します。', 'If I am absent, I will contact you in advance.'),
    ('前もって', 'デートするときは、いいレストランを前もって調べておくようにしている。', 'When I go on a date, I make sure to look up a good restaurant beforehand.'),
    ('すぐ', 'チャイムを鳴らすと、すぐにドアが開いた。', 'When I rang the chime, the door opened right away.'),
    ('すぐ', '火事です。すぐ来てください。', 'There is a fire. Please come right away.'),
    ('すぐ', 'うちのすぐ近くで殺人事件があって、とても怖かった。', 'There was a murder right near my house, and it was very frightening.'),
    ('もうすぐ', '日本へ来て、もうすぐ3年になる。', 'It will soon be three years since I came to Japan.'),
    ('もうすぐ', 'もうすぐ夏休みだ。', 'Summer vacation is coming soon.'),
    ('突然', '子どもが突然飛び出して来たので、急ブレーキをかけた。', 'A child suddenly ran out, so I slammed on the brakes.'),
    ('突然', '友人が亡くなった。突然のことで、まだ信じられない。', 'My friend died. It was so sudden that I still cannot believe it.'),
    ('あっという間に', '子どもの成長は早い。あっという間に、もう小学生だ。', 'Children grow up fast. In a flash, they are already in elementary school.'),
    ('あっという間に', '駅でかばんをとられてしまった。あっという間のできごとだった。', 'My bag was stolen at the station. It happened in an instant.'),
    ('あっという間に', '楽しい時間が過ぎるのは、あっという間だ。', 'Fun times pass in the blink of an eye.'),
    ('いつの間にか', 'いつの間にか、外は暗くなっていた。', 'Before I knew it, it had gotten dark outside.'),
    ('いつの間にか', '子どもはいつの間にか、私より背が高くなっていた。', 'Before I knew it, my child had grown taller than me.'),
    ('しばらく', 'ただ今窓口が込んでいますので、もうしばらくお待ちください。', 'The counter is crowded right now, so please wait a little longer.'),
    ('しばらく', 'しばらく会わないうちに大きくなったね。', 'You have grown so much since I last saw you.'),
    ('ずっと', 'バスよりも地下鉄で行くほうがずっと速い。', 'Going by subway is much faster than by bus.'),
    ('ずっと', 'あの人とはずっと前に一度会ったことがある。', 'I met that person once a long time ago.'),
    ('ずっと', '私は小さいころからずっとピアノを習っている。', 'I have been learning piano ever since I was little.'),
    ('ずっと', 'きのうは体調が悪かったので、ずっと寝ていた。', 'I was not feeling well yesterday, so I slept the whole time.'),
    ('相変わらず', 'あの女優は、年を取った今もあいかわらずきれいだ。', 'That actress is as beautiful as ever even now that she has grown older.'),
    ('相変わらず', '久しぶりに会ったが、彼女の気の強さはあいかわらずだった。', 'We met for the first time in a while, but she was as strong-willed as ever.'),
    ('次々に', '新しいタイプのインスタント食品が次々に発売されている。', 'New types of instant food are being released one after another.'),
    ('次々に', 'あの小説家は次々と新しい作品を発表している。', 'That novelist is publishing new works one after another.'),
    ('どんどん', 'きょうは体調もよく、仕事がどんどん進んだ。', 'I felt good today, and my work progressed rapidly.'),
    ('どんどん', '待ってと頼んでも、彼はどんどん先に行ってしまった。', 'Even though I asked him to wait, he kept going on ahead.'),
    ('どんどん', 'ドンドンとドアをノックする大きな音が聞こえた。', 'I heard a loud banging knock on the door.'),
    ('ますます', '朝から降っていた雨は、午後になるとますます強くなった。', 'The rain that had been falling since morning grew even stronger in the afternoon.'),
    ('ますます', '彼女、子どものころからかわいかったけど、最近ますますきれいになったね。', 'She has been cute since childhood, but recently she has become more and more beautiful.'),
    ('やっと', '30分も待って、やっとバスが来た。', 'After waiting a whole 30 minutes, the bus finally came.'),
    ('やっと', 'ずいぶん探して、やっと目的地に着くことができた。', 'After searching for a long time, I finally reached my destination.'),
    ('やっと', '安い給料しかもらっていないので、生活が苦しく、食べていくのがやっとだ。', 'I earn only a low salary, so life is hard and I can barely get by.'),
    ('とうとう', '長い間使っていた洗たく機がとうとう壊れてしまった。', 'The washing machine I had used for a long time finally broke.'),
    ('とうとう', 'とうとう人間が月へ行ける日がやって来た。', 'The day has finally come when humans can go to the moon.'),
    ('とうとう', '3時間待ったが、彼はとうとう来なかった。', 'I waited three hours, but in the end he never came.'),
    ('ついに', '若いころの夢をついに実現することができた。', 'I was finally able to realize my youthful dream.'),
    ('ついに', '兄は土日も休まず働き続け、ついに過労で倒れてしまった。', 'My brother kept working without rest even on weekends and finally collapsed from overwork.'),
    ('ついに', 'がんばって練習したが、ついに全国大会に出場することはできなかった。', 'I practiced hard, but in the end I could not compete in the national tournament.')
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

-- Verification: L31 must contain 20 entries (20 adverbs),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  31 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 0
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 31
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
  AND vb.lesson_number = 31
ORDER BY v.word;
