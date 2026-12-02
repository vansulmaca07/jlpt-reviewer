-- ============================================================
-- 耳から覚える N3 - Words 581-600
-- Lesson L30 = words 581-600: 10 な-adjectives, 10 adverbs.
-- 非常に is also a Soumatome word; this upsert enriches its meaning and keeps the Soumatome link.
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
  v_adjective_type_id INTEGER;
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

  SELECT id INTO v_adjective_type_id
  FROM public.word_types
  WHERE (LOWER(type_name) LIKE '%adjective%' OR type_name LIKE '%形容詞%')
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
  IF v_adjective_type_id IS NULL THEN
    RAISE EXCEPTION 'Adjective not found in word_types.';
  END IF;
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, CASE data.word_type WHEN 'adj' THEN v_adjective_type_id WHEN 'adv' THEN v_adverb_type_id END,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('特別な', 'とくべつな', 'special; particular; especially (特別 as an adverb)', 'adj', NULL),
    ('完全な', 'かんぜんな', 'complete; perfect; total', 'adj', NULL),
    ('盛んな', 'さかんな', 'flourishing; thriving; enthusiastic; frequent', 'adj', NULL),
    ('様々な', 'さまざまな', 'various; diverse', 'adj', NULL),
    ('可能な', 'かのうな', 'possible; feasible', 'adj', NULL),
    ('不可能な', 'ふかのうな', 'impossible', 'adj', NULL),
    ('基本的な', 'きほんてきな', 'basic; fundamental; basically (基本的に)', 'adj', NULL),
    ('国際的な', 'こくさいてきな', 'international; cosmopolitan', 'adj', NULL),
    ('ばらばらな', 'ばらばらな', 'scattered; disjointed; divided (opinions); separately', 'adj', NULL),
    ('ぼろぼろな', 'ぼろぼろな', 'ragged; tattered; worn out; dilapidated', 'adj', NULL),
    ('非常に', 'ひじょうに', 'very; extremely; (非常) emergency', 'adv', NULL),
    ('大変', 'たいへん', 'very; greatly; terribly (formal); also 大変に', 'adv', NULL),
    ('ほとんど', 'ほとんど', 'almost; nearly all; hardly (with negative)', 'adv', NULL),
    ('大体', 'だいたい', 'mostly; generally; roughly; about', 'adv', NULL),
    ('かなり', 'かなり', 'fairly; quite; considerably', 'adv', NULL),
    ('ずいぶん', 'ずいぶん', 'considerably; very; a lot (more than expected)', 'adv', NULL),
    ('けっこう', 'けっこう', 'quite; fairly; pretty (better than expected)', 'adv', NULL),
    ('大分', 'だいぶ', 'considerably; greatly; a lot (also read だいぶん)', 'adv', NULL),
    ('もっと', 'もっと', 'more; further', 'adv', NULL),
    ('すっかり', 'すっかり', 'completely; totally; quite', 'adv', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 30
  FROM public.vocabulary v
  WHERE v.word IN (
    '特別な', '完全な', '盛んな', '様々な', '可能な',
    '不可能な', '基本的な', '国際的な', 'ばらばらな', 'ぼろぼろな',
    '非常に', '大変', 'ほとんど', '大体', 'かなり',
    'ずいぶん', 'けっこう', '大分', 'もっと', 'すっかり'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('特別な', '彼女には音楽家としての特別な才能がある。', 'She has a special talent as a musician.'),
    ('特別な', '合格祝いに母が特別にごちそうを作ってくれた。', 'My mother made a special feast to celebrate my passing the exam.'),
    ('特別な', 'わがままな人は、自分だけは特別だと思っていることが多い。', 'Selfish people often think that they alone are special.'),
    ('特別な', '今年の冬は寒いが、きょうは特別寒い。', 'This winter is cold, but today is especially cold.'),
    ('完全な', '土の中から古代の器が完全な形で出てきた。', 'An ancient vessel came out of the ground in perfect condition.'),
    ('完全な', '準備は完全だったのに、結果はよくなかった。', 'The preparations were perfect, but the result was not good.'),
    ('完全な', '試合は私たちの完全な勝利だった。', 'The match was a complete victory for us.'),
    ('完全な', '実験は完全に失敗してしまった。', 'The experiment was a total failure.'),
    ('盛んな', '私のふるさとは農業が盛んだ。', 'Agriculture thrives in my hometown.'),
    ('盛んな', '日本で海外旅行が盛んになったのは80年代だ。', 'Overseas travel became popular in Japan in the 1980s.'),
    ('盛んな', '観客は歌手に盛んな拍手を送った。', 'The audience gave the singer enthusiastic applause.'),
    ('盛んな', '最近大学では公開講座が盛んに開かれるようになった。', 'Recently, universities have frequently been holding open lectures.'),
    ('様々な', 'インターネットからさまざまな情報が得られる。', 'You can get various kinds of information from the internet.'),
    ('様々な', 'このガラスは光の当たり方でさまざまに色が変わる。', 'This glass changes color in various ways depending on how the light hits it.'),
    ('様々な', '何を幸せと思うかは、人によってさまざまだ。', 'What people consider happiness varies from person to person.'),
    ('可能な', '科学が進歩して、今まで不可能だったことも可能になった。', 'As science has advanced, things that were impossible until now have become possible.'),
    ('可能な', 'この成績なら希望の大学に合格することは十分可能だ。', 'With these grades, getting into your preferred university is quite possible.'),
    ('可能な', '成功のためには可能なかぎり何でもするつもりだ。', 'I intend to do everything possible to succeed.'),
    ('不可能な', '不可能な計画ならはじめから立てないほうがいい。', 'If a plan is impossible, it is better not to make it in the first place.'),
    ('不可能な', '1カ月でこの実験を終わらせるのは不可能だ。', 'It is impossible to finish this experiment in one month.'),
    ('基本的な', 'パソコンの基本的な使い方はマニュアルに書いてある。', 'The basic way to use the computer is written in the manual.'),
    ('基本的な', 'うちの会社は、基本的に9時から18時までが勤務時間だ。', 'At our company, working hours are basically from 9:00 to 18:00.'),
    ('国際的な', '東京で国際的なアニメフェスティバルが開かれた。', 'An international anime festival was held in Tokyo.'),
    ('国際的な', 'あのピアニストは国際的に活躍している。', 'That pianist is active internationally.'),
    ('国際的な', 'この大学は留学生が多くてとても国際的ですね。', 'This university has many international students and is very international.'),
    ('ばらばらな', 'みんなの意見がばらばらで、なかなか結論が出ない。', 'Everyone''s opinions are divided, so we cannot reach a conclusion.'),
    ('ばらばらな', '今は、家族がばらばらに暮らしている。', 'My family now lives separately.'),
    ('ぼろぼろな', 'ひどい目にあって身も心もぼろぼろになってしまった。', 'After a terrible experience, I was worn out in body and mind.'),
    ('非常に', 'これは非常に高価なものですので、気をつけて運んでください。', 'This is extremely expensive, so please carry it carefully.'),
    ('非常に', '直接さわるのは非常に危険です。', 'Touching it directly is extremely dangerous.'),
    ('非常に', '非常の際は、この下のレバーを引いてください。', 'In an emergency, please pull the lever below.'),
    ('大変', '朝夕は電車が大変込むので疲れる。', 'Trains are terribly crowded in the morning and evening, so it is tiring.'),
    ('大変', '計画が中止になったのは大変残念だ。', 'It is very unfortunate that the plan was canceled.'),
    ('大変', 'これまで大変お世話になりました。', 'Thank you very much for everything you have done for me.'),
    ('ほとんど', '準備はほとんどできた。', 'The preparations are almost done.'),
    ('ほとんど', '村上春樹の小説はほとんど読んだ。', 'I have read almost all of Haruki Murakami''s novels.'),
    ('ほとんど', '来日したとき、日本語はほとんどわからなかった。', 'When I came to Japan, I hardly understood any Japanese.'),
    ('ほとんど', 'あの人とはほとんど話したことがありません。', 'I have hardly ever spoken with that person.'),
    ('大体', 'きょうの試験はだいたいできた。', 'I was able to do most of today''s exam.'),
    ('大体', 'だいたいの人がそのニュースを知っていた。', 'Most people knew that news.'),
    ('大体', '1カ月の収入はだいたい15万円ぐらいです。', 'My monthly income is about 150,000 yen.'),
    ('かなり', '頭痛の薬を飲んだら、30分ぐらいでかなりよくなった。', 'After taking headache medicine, I felt considerably better in about 30 minutes.'),
    ('かなり', 'きのうの台風で、九州ではかなりの被害が出たそうだ。', 'I heard yesterday''s typhoon caused considerable damage in Kyushu.'),
    ('ずいぶん', 'しばらく会わない間に、チンさんはずいぶん日本語が上手になっていた。', 'In the time we had not met, Chin''s Japanese had become much better.'),
    ('ずいぶん', 'ずいぶんよくなりましたが、まだ運動はできません。', 'I have gotten a lot better, but I still cannot exercise.'),
    ('けっこう', '日曜日なので込んでいるかと思ったら、けっこうすいていた。', 'I thought it would be crowded because it was Sunday, but it was fairly empty.'),
    ('けっこう', '初めて作った料理だが、けっこうおいしくできた。', 'It was the first time I made this dish, but it turned out pretty tasty.'),
    ('大分', '病気はだいぶよくなった。', 'My illness has gotten a lot better.'),
    ('大分', '仕事がまだだいぶん残っている。', 'There is still a lot of work left.'),
    ('もっと', 'リンゴよりイチゴのほうが好きだ。でも、メロンはもっと好きだ。', 'I like strawberries more than apples. But I like melons even more.'),
    ('もっと', 'もっと大きな声で話してください。', 'Please speak in a louder voice.'),
    ('もっと', 'これだけでは足りない。もっとほしい。', 'This alone is not enough. I want more.'),
    ('すっかり', 'さくらの花はもうすっかり散ってしまった。', 'The cherry blossoms have already completely fallen.'),
    ('すっかり', '友人との約束をすっかり忘れていた。', 'I completely forgot my promise with my friend.'),
    ('すっかり', 'おかげさまで、すっかりよくなりました。', 'Thanks to you, I have completely recovered.')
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

-- Verification: L30 must contain 20 entries (10 adjectives, 10 adverbs),
-- no verb groups, and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  30 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adjective%' OR wt.type_name LIKE '%形容詞%')) AS adjective_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adjective%' OR wt.type_name LIKE '%形容詞%')) = 10
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) = 10
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 0
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 30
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
  AND vb.lesson_number = 30
ORDER BY v.word;
