-- ============================================================
-- 耳から覚える N3 - Words 581-600
-- Lesson L30 = words 581-600: 10 な-adjectives and 10 adverbs.
-- First batch with adverbs: 'Adverb' is seeded into word_types
-- if no adverb/副詞 type exists yet.
-- 大変 and けっこう are recorded as adverbs; the な-adjective
-- forms 大変な / けっこうな already exist in L15 (migration 27).
-- 大分 is read だいぶ; the variant だいぶん is noted in its meaning.
-- The second example for ぼろぼろな is an original sentence;
-- the screenshot only shows the usage pattern ぼろぼろ(な/の)「服/家…」.
-- Safe to re-run: existing vocabulary, links, and examples are reused.
-- ============================================================

BEGIN;

ALTER TABLE public.vocabulary
  ADD COLUMN IF NOT EXISTS verb_group TEXT;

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
  WHERE LOWER(type_name) LIKE '%adjective%'
     OR type_name LIKE '%形容詞%'
  ORDER BY id
  LIMIT 1;

  INSERT INTO public.word_types (type_name)
  SELECT 'Adverb'
  WHERE NOT EXISTS (
    SELECT 1
    FROM public.word_types
    WHERE LOWER(type_name) LIKE '%adverb%'
       OR type_name LIKE '%副詞%'
  );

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
  IF v_adjective_type_id IS NULL THEN
    RAISE EXCEPTION 'Adjective not found in word_types.';
  END IF;
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT
    data.word,
    data.reading,
    data.meaning,
    CASE WHEN data.word_type = 'adverb' THEN v_adverb_type_id ELSE v_adjective_type_id END,
    v_n3_level_id,
    NULL
  FROM (VALUES
    ('特別な', 'とくべつな', 'special; particular', 'adjective'),
    ('完全な', 'かんぜんな', 'complete; total; perfect', 'adjective'),
    ('盛んな', 'さかんな', 'flourishing; thriving; frequent; enthusiastic', 'adjective'),
    ('様々な', 'さまざまな', 'various; diverse', 'adjective'),
    ('可能な', 'かのうな', 'possible', 'adjective'),
    ('不可能な', 'ふかのうな', 'impossible', 'adjective'),
    ('基本的な', 'きほんてきな', 'basic; fundamental', 'adjective'),
    ('国際的な', 'こくさいてきな', 'international; cosmopolitan', 'adjective'),
    ('ばらばらな', 'ばらばらな', 'scattered; greatly divided; disjointed', 'adjective'),
    ('ぼろぼろな', 'ぼろぼろな', 'ragged; dilapidated; worn out', 'adjective'),
    ('非常に', 'ひじょうに', 'very; extremely (formal; 非常 as a noun: emergency)', 'adverb'),
    ('大変', 'たいへん', 'terribly; greatly; very (often 大変に; 大変な as a な-adjective)', 'adverb'),
    ('ほとんど', 'ほとんど', 'nearly; almost; hardly (with negative)', 'adverb'),
    ('大体', 'だいたい', 'most; mostly; about; roughly', 'adverb'),
    ('かなり', 'かなり', 'fairly; quite; considerably', 'adverb'),
    ('ずいぶん', 'ずいぶん', 'considerably; very (more than expected)', 'adverb'),
    ('けっこう', 'けっこう', 'pretty; quite; very (compared with expectations)', 'adverb'),
    ('大分', 'だいぶ', 'mostly; fairly; considerably (also だいぶん)', 'adverb'),
    ('もっと', 'もっと', 'more; further', 'adverb'),
    ('すっかり', 'すっかり', 'completely; quite; entirely', 'adverb')
  ) AS data(word, reading, meaning, word_type)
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
    ('特別な', '彼女には音楽家として特別な才能がある。', 'She has a special talent as a musician.'),
    ('特別な', '合格祝いに母は特別にごちそうを作ってくれた。', 'To celebrate my passing the exam, my mother made a special feast.'),
    ('特別な', 'わがままな人は、自分だけは特別だと思っていることが多い。', 'Selfish people often think that they alone are special.'),
    ('特別な', '今年の冬は寒いが、きょうは特別寒い。', 'This winter is cold, but today is especially cold.'),
    ('完全な', '土の中から古代の器が完全な形で出てきた。', 'An ancient vessel was unearthed from the ground in perfect condition.'),
    ('完全な', '準備は完全だったのに、結果はよくなかった。', 'The preparation was perfect, yet the result was not good.'),
    ('完全な', '試合は私たちの完全な勝利だった。', 'The match was a complete victory for us.'),
    ('完全な', '実験は完全に失敗してしまった。', 'The experiment ended in complete failure.'),
    ('盛んな', '私のふるさとは農業が盛んだ。', 'Agriculture is thriving in my hometown.'),
    ('盛んな', '日本で海外旅行が盛んになったのは80年代だ。', 'It was in the 1980s that overseas travel became popular in Japan.'),
    ('盛んな', '親は歌手に盛んな拍手を送った。', 'The parents gave the singer enthusiastic applause.'),
    ('盛んな', '今「グローバル化」ということが盛んに言われている。', 'Nowadays, "globalization" is frequently talked about.'),
    ('盛んな', '最近大学で公開講座が盛んに開かれるようになった。', 'Recently, public lectures have come to be held frequently at universities.'),
    ('様々な', 'インターネットからさまざまな情報が得られる。', 'Various kinds of information can be obtained from the Internet.'),
    ('様々な', 'このガラスは光の当たり方でさまざまに色が変わる。', 'This glass changes into various colors depending on how the light hits it.'),
    ('様々な', '何を幸せと思うかは、人によってさまざまだ。', 'What people consider happiness varies from person to person.'),
    ('可能な', '科学が進歩して、今まで不可能だったことも可能になった。', 'Science has advanced, and what was once impossible has become possible.'),
    ('可能な', 'この成績なら希望の大学に合格することは十分可能だ。', 'With these grades, it is quite possible to get into the university of your choice.'),
    ('可能な', '成功のためには可能なかぎり何でもするつもりだ。', 'I intend to do everything possible in order to succeed.'),
    ('不可能な', '不可能な計画ならはじめから立てないほうがいい。', 'If a plan is impossible, it is better not to make it in the first place.'),
    ('不可能な', '1か月でこの実験を終わらせるのは不可能だ。', 'It is impossible to finish this experiment in one month.'),
    ('基本的な', 'パソコンの基本的な使い方はマニュアルに書いてある。', 'The basic way to use a computer is written in the manual.'),
    ('基本的な', 'うちの会社は、基本的に9時から18時までが勤務時間だ。', 'At my company, working hours are basically from 9 to 6.'),
    ('国際的な', '東京で国際的なアニメフェスティバルが開かれた。', 'An international anime festival was held in Tokyo.'),
    ('国際的な', 'あのピアニストは国際的に活躍している。', 'That pianist is active internationally.'),
    ('国際的な', '「この大学は留学生が多くてとても国際的ですね」', '"This university has many international students and is very cosmopolitan."'),
    ('ばらばらな', 'みんなの意見がばらばらで、なかなか結論が出ない。', 'Everyone''s opinions are so divided that we can hardly reach a conclusion.'),
    ('ばらばらな', '今は、家族がばらばらに暮らしている。', 'Right now, my family lives scattered in different places.'),
    ('ぼろぼろな', 'ひどい目にあって身も心もぼろぼろになってしまった。', 'I had a terrible experience and became worn out in body and mind.'),
    ('ぼろぼろな', '長年使っているかばんは、もうぼろぼろだ。', 'The bag I have used for many years is already worn out.'),
    ('非常に', 'これは非常に高価なものですので、気をつけて運んでください。', 'This is a very expensive item, so please carry it with care.'),
    ('非常に', '直接さわるのは非常に危険です。', 'Touching it directly is extremely dangerous.'),
    ('非常に', '「非常の際は、この下のレバーを引いてください」', '"In an emergency, pull the lever below this."'),
    ('大変', '朝夕は電車が大変込むので疲れる。', 'The trains are terribly crowded in the mornings and evenings, so I get tired.'),
    ('大変', '計画が中止になったのは大変残念だ。', 'It is a great shame that the plan was cancelled.'),
    ('大変', '「これまで大変お世話になりました」', '"Thank you very much for all your help."'),
    ('ほとんど', '準備はほとんどできた。', 'The preparations are nearly complete.'),
    ('ほとんど', '村上春樹の小説はほとんど読んだ。', 'I have read almost all of Haruki Murakami''s novels.'),
    ('ほとんど', '来たとき、日本語はほとんどわからなかった。', 'When I arrived, I hardly understood any Japanese.'),
    ('ほとんど', 'あの人とはほとんど話したことがありません。', 'I have hardly ever spoken with that person.'),
    ('大体', 'きょうの試験はだいたいできた。', 'I did most of today''s exam.'),
    ('大体', 'だいたいの人がそのニュースを知っていた。', 'Most people knew the news.'),
    ('大体', '1か月の収入はだいたい15万円ぐらいです。', 'My monthly income is about 150,000 yen.'),
    ('かなり', '頭痛の薬を飲んだら、30分ぐらいでかなりよくなった。', 'After taking headache medicine, I felt considerably better in about 30 minutes.'),
    ('かなり', 'きのうの台風で、九州ではかなりの被害が出たそうだ。', 'I heard that yesterday''s typhoon caused considerable damage in Kyushu.'),
    ('ずいぶん', 'しばらく会わない間に、チンさんはずいぶん日本語が上手になっていた。', 'While I had not seen him for a while, Chin''s Japanese had improved considerably.'),
    ('ずいぶん', '「けがの具合はどうですか」「ずいぶんよくなりましたが、まだ運動はできません」', '"How is your injury?" "It has gotten much better, but I still cannot exercise."'),
    ('けっこう', '日曜日なので込んでいるかと思ったら、けっこうすいていた。', 'I thought it would be crowded because it was Sunday, but it was pretty empty.'),
    ('けっこう', '初めて作った料理だが、けっこうおいしくできた。', 'It was the first dish I ever made, but it turned out pretty tasty.'),
    ('大分', '病気はだいぶよくなった。', 'My illness has mostly gotten better.'),
    ('大分', '仕事がまだだいぶん残っている。', 'There is still a fair amount of work left.'),
    ('もっと', 'リンゴよりイチゴのほうが好きだ。でも、メロンはもっと好きだ。', 'I like strawberries more than apples. But I like melons even more.'),
    ('もっと', '「もっと大きな声で話してください」', '"Please speak in a louder voice."'),
    ('もっと', 'これだけでは足りない。もっとほしい。', 'This alone is not enough. I want more.'),
    ('すっかり', 'さくらの花はもうすっかり散ってしまった。', 'The cherry blossoms have already completely fallen.'),
    ('すっかり', '友人との約束をすっかり忘れていた。', 'I completely forgot about my promise to my friend.'),
    ('すっかり', '「病気の具合はどうですか」「おかげさまで、すっかりよくなりました」', '"How are you feeling?" "Thanks to you, I have completely recovered."')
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

-- Verification: L30 must contain 20 words (10 な-adjectives, 10 adverbs),
-- no verb groups, and an example for every entry. An empty lesson reports CHECK.
SELECT
  b.book_name,
  30 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE LOWER(wt.type_name) LIKE '%adjective%' OR wt.type_name LIKE '%形容詞%'
  ) AS adjective_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%'
  ) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.word LIKE '%な') AS na_adjective_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NULL) AS ungrouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
       WHERE LOWER(wt.type_name) LIKE '%adjective%' OR wt.type_name LIKE '%形容詞%'
     ) = 10
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
       WHERE LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%'
     ) = 10
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.word LIKE '%な') = 10
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NULL) = 20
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
