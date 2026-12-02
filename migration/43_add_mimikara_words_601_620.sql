-- ============================================================
-- 耳から覚える N3 - Words 601-620
-- Lesson L31 = words 601-620: adverbs of degree, time, and change.
-- Adverb word type is added by migration 42.
-- いっぱい includes adverbial, predicate, and noun + いっぱい uses.
-- Safe to re-run: existing vocabulary, links, and examples are reused.
-- ============================================================

BEGIN;

ALTER TABLE public.vocabulary
  ADD COLUMN IF NOT EXISTS verb_group TEXT;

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
  WHERE LOWER(type_name) LIKE '%adverb%'
     OR type_name LIKE '%副詞%'
  ORDER BY id
  LIMIT 1;

  IF v_book_id IS NULL THEN
    RAISE EXCEPTION '耳から覚える book not found. Run migrations 06-10 first.';
  END IF;
  IF v_n3_level_id IS NULL THEN
    RAISE EXCEPTION 'N3 not found in jlpt_levels.';
  END IF;
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types. Run migration 42 first.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, v_adverb_type_id, v_n3_level_id, NULL
  FROM (VALUES
    ('いっぱい', 'いっぱい', 'full; many; completely; with all one''s strength (also noun + いっぱい)', 'adverb'),
    ('ぎりぎり', 'ぎりぎり', 'barely; just in time; at the last possible moment', 'adverb'),
    ('ぴったり', 'ぴったり', 'exactly; closely; perfectly; just right; suddenly (ぴったりと)', 'adverb'),
    ('たいてい', 'たいてい', 'usually; mostly; generally', 'adverb'),
    ('同時に', 'どうじに', 'at the same time; simultaneously', 'adverb'),
    ('前もって', 'まえもって', 'beforehand; in advance', 'adverb'),
    ('すぐ', 'すぐ', 'immediately; right away; nearby (すぐ近く)', 'adverb'),
    ('もうすぐ', 'もうすぐ', 'soon; before long', 'adverb'),
    ('突然', 'とつぜん', 'suddenly; unexpectedly', 'adverb'),
    ('あっという間に', 'あっというまに', 'in a flash; in no time', 'adverb'),
    ('いつの間にか', 'いつのまにか', 'before one knows it; without realizing when', 'adverb'),
    ('しばらく', 'しばらく', 'for a while; for a moment', 'adverb'),
    ('ずっと', 'ずっと', 'all along; continuously; much more; far (comparisons)', 'adverb'),
    ('相変わらず', 'あいかわらず', 'as usual; as before; unchanged', 'adverb'),
    ('次々に', 'つぎつぎに', 'one after another; in succession (also 次々と)', 'adverb'),
    ('どんどん', 'どんどん', 'steadily; rapidly; more and more; with a banging sound', 'adverb'),
    ('ますます', 'ますます', 'increasingly; more and more', 'adverb'),
    ('やっと', 'やっと', 'finally; at last; barely; with difficulty', 'adverb'),
    ('とうとう', 'とうとう', 'finally; at long last; in the end', 'adverb'),
    ('ついに', 'ついに', 'finally; at last; in the end', 'adverb')
  ) AS data(word, reading, meaning, word_type)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 31
  FROM public.vocabulary v
  WHERE v.word IN (
    'いっぱい', 'ぎりぎり', 'ぴったり', 'たいてい', '同時に',
    '前もって', 'すぐ', 'もうすぐ', '突然', 'あっという間に',
    'いつの間にか', 'しばらく', 'ずっと', '相変わらず', '次々に',
    'どんどん', 'ますます', 'やっと', 'とうとう', 'ついに'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('いっぱい', '会場には子どもたちがいっぱいいて、とてもにぎやかだった。', 'The venue was full of children and very lively.'),
    ('いっぱい', 'もう、おなかがいっぱいだ。', 'I am already full.'),
    ('いっぱい', 'あの部屋は本でいっぱいだ。', 'That room is full of books.'),
    ('いっぱい', '窓をいっぱいに開く。', 'Open the window all the way.'),
    ('いっぱい', '精いっぱいがんばるつもりだ。', 'I intend to do my very best.'),
    ('いっぱい', 'きのうのテストは難しくて、時間いっぱいかかってしまった。', 'Yesterday''s test was difficult and took the entire time.'),
    ('ぎりぎり', '走れば、9時の電車にぎりぎり間に合うだろう。', 'If I run, I will probably just make the 9 o''clock train.'),
    ('ぎりぎり', 'ぎりぎりまで待ったが、田中君は来なかった。', 'I waited until the last minute, but Tanaka did not come.'),
    ('ぎりぎり', 'ぎりぎりで1級に合格することができた。', 'I managed to pass Level 1 by the narrowest margin.'),
    ('ぴったり', '7時ぴったりに目覚まし時計をセットした。', 'I set the alarm for exactly seven o''clock.'),
    ('ぴったり', '高橋さんはいつも、約束の時間ぴったりにやってくる。', 'Takahashi always arrives exactly on time.'),
    ('ぴったり', '二人はぴったりとくっついて、離れようとしなかった。', 'The two clung tightly together and would not separate.'),
    ('ぴったり', '窓をぴったり閉めてください。', 'Please shut the window tightly.'),
    ('ぴったり', '二人の意見はぴったり一致した。', 'The two people''s opinions matched exactly.'),
    ('ぴったり', 'このバッグは2〜3日の旅行にぴったりの大きさだ。', 'This bag is just the right size for a two- or three-day trip.'),
    ('ぴったり', '子どもが生まれてから、夫はぴったりとたばこをやめた。', 'After our child was born, my husband quit smoking completely.'),
    ('たいてい', '日曜日はたいていうちにいます。', 'I am usually at home on Sundays.'),
    ('たいてい', 'たいていの人が田中さんの意見に賛成した。', 'Most people agreed with Tanaka''s opinion.'),
    ('同時に', '彼女は私の妻であると同時に、仕事のパートナーでもある。', 'She is my wife and, at the same time, my business partner.'),
    ('前もって', 'もし欠席する場合は、前もってご連絡します。', 'If I have to be absent, I will contact you in advance.'),
    ('前もって', 'デートするときは、いいレストランを前もって調べておくようにしている。', 'When I go on a date, I try to look up a good restaurant beforehand.'),
    ('すぐ', 'チャイムを鳴らすと、すぐにドアが開いた。', 'When I rang the doorbell, the door opened immediately.'),
    ('すぐ', '「火事です。すぐ来てください」', '\"There is a fire. Please come right away.\"'),
    ('すぐ', 'うちのすぐ近くで殺人事件があって、とても怖かった。', 'There was a murder very close to my house, and it was very frightening.'),
    ('もうすぐ', '日本へ来て、もうすぐ3年になる。', 'It will soon be three years since I came to Japan.'),
    ('もうすぐ', 'もうすぐ夏休みだ。', 'Summer vacation will start soon.'),
    ('突然', '子どもが突然飛び出して来たので、急ブレーキをかけた。', 'A child suddenly darted out, so I slammed on the brakes.'),
    ('突然', '友人が亡くなった。突然のことで、まだ信じられない。', 'My friend passed away. It was so sudden that I still cannot believe it.'),
    ('あっという間に', '子どもの成長は早い。あっという間に、もう小学生だ。', 'Children grow quickly. Before you know it, they are already in elementary school.'),
    ('あっという間に', '駅でかばんをとられてしまった。あっという間のできごとだった。', 'My bag was stolen at the station. It happened in a flash.'),
    ('あっという間に', '楽しい時間が過ぎるのは、あっという間だ。', 'When you are having fun, time passes in a flash.'),
    ('いつの間にか', 'いつの間にか、外は暗くなっていた。', 'Before I knew it, it had gotten dark outside.'),
    ('いつの間にか', '子どもはいつの間にか、私より背が高くなっていた。', 'Before I knew it, my child had grown taller than me.'),
    ('しばらく', '「ただ今窓口が込んでいますので、もうしばらくお待ちください」', '\"The counter is busy at the moment, so please wait a little longer.\"'),
    ('しばらく', '友人の子どもに久しぶりに会って、「しばらく会わないうちに大きくなったね」。', 'I saw my friend''s child after a long time and said, \"You have grown so much while we haven''t seen each other.\"'),
    ('ずっと', 'バスよりも地下鉄で行くほうがずっと速い。', 'It is much faster to go by subway than by bus.'),
    ('ずっと', '太陽は地球よりもずっと大きい。', 'The sun is much larger than the Earth.'),
    ('ずっと', 'あの人とはずっと前に一度会ったことがある。', 'I met that person once a long time ago.'),
    ('ずっと', 'ずっと遠くに船が小さく見える。', 'A ship looks small far in the distance.'),
    ('ずっと', '私は小さいころからずっとピアノを習っている。', 'I have been taking piano lessons ever since I was little.'),
    ('相変わらず', 'あの女優は、年を取った今も相変わらずきれいだ。', 'That actress is still as beautiful as ever, even now that she is older.'),
    ('相変わらず', '久しぶりに会ったが、彼女の気の強さは相変わらずだった。', 'I saw her after a long time, but she was as strong-willed as ever.'),
    ('次々に', '新しいタイプのインスタント食品が次々に発売されている。', 'New types of instant food are being released one after another.'),
    ('次々に', 'あの小説家は次々と新しい作品を発表している。', 'That novelist is announcing new works one after another.'),
    ('どんどん', 'きょうは体調もよく、仕事がどんどん進んだ。', 'I felt well today, and my work progressed steadily.'),
    ('どんどん', '「待って」と頼んでも、彼はどんどん先に行ってしまった。', 'Even though I asked him to wait, he kept going farther ahead.'),
    ('どんどん', '「おなかがすいてるでしょ。どんどん食べて」', '\"You must be hungry. Eat as much as you like.\"'),
    ('どんどん', 'ドンドンとドアをノックする大きな音が聞こえた。', 'I heard a loud banging as someone knocked on the door.'),
    ('ますます', '朝から降っていた雨は、午後になるとますます強くなった。', 'The rain that had been falling since morning became even heavier in the afternoon.'),
    ('ますます', '「彼女、子どものころからかわいかったけど、最近ますますきれいになったね」', '\"She was cute even as a child, but she has become even more beautiful lately.\"'),
    ('やっと', '30分も待って、やっとバスが来た。', 'After waiting for 30 minutes, the bus finally came.'),
    ('やっと', 'ずいぶん探して、やっと目的地に着くことができた。', 'After searching for a long time, I finally managed to reach my destination.'),
    ('やっと', '安い給料しかもらっていないので、生活が苦しく、食べていくのがやっとだ。', 'Because I earn only a small salary, life is hard and I can barely make ends meet.'),
    ('やっと', 'うちの子はまだ小さくて、電車のつり革にやっと手が届くぐらいの身長です。', 'My child is still small and is just tall enough to reach the train strap.'),
    ('とうとう', '長い間使っていた洗濯機がとうとう壊れてしまった。', 'The washing machine I had used for a long time finally broke down.'),
    ('とうとう', 'とうとう人間が月へ行ける日がやって来た。', 'At long last, the day came when humans could go to the moon.'),
    ('とうとう', '3時間待ったが、彼はとうとう来なかった。', 'I waited for three hours, but he never came.'),
    ('ついに', '若いころの夢をついに実現することができた。', 'I was finally able to realize my dream from when I was young.'),
    ('ついに', '兄は土日も休まず働き続け、ついに過労で倒れてしまった。', 'My older brother kept working without taking weekends off and finally collapsed from overwork.'),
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

-- Verification: L31 must contain 20 adverbs, no verb groups,
-- and an example for every entry. An empty lesson reports CHECK.
SELECT
  b.book_name,
  31 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%'
  ) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NULL) AS ungrouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
       WHERE LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%'
     ) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NULL) = 20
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
