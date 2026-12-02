-- ============================================================
-- 耳から覚える N3 - Words 781-800
-- Lesson L40 = words 781-800: 15 verbs, 5 nouns.
-- 解く covers the book's single entry とく / とかす (解く / 溶く / 溶かす).
-- 現れる is also a Soumatome word; this upsert sets its verb type and group and keeps the Soumatome link.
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
    ('混ぜる', 'まぜる', 'to mix; to stir; to blend (also 交ぜる when the parts remain distinct)', 'verb', 'Group 2 (Ichidan)'),
    ('解ける', 'とける', 'to be solved; to melt; to dissolve (溶ける for melting or dissolving)', 'verb', 'Group 2 (Ichidan)'),
    ('解く', 'とく', 'to solve; to dissolve or beat (eggs) (溶く); also 溶かす (とかす): to melt; to dissolve', 'verb', 'Group 1 (Godan)'),
    ('含む', 'ふくむ', 'to contain; to include', 'verb', 'Group 1 (Godan)'),
    ('含める', 'ふくめる', 'to include; to count in', 'verb', 'Group 2 (Ichidan)'),
    ('抜ける', 'ぬける', 'to come out; to fall out; to leak out; to be missing; to leave (a group)', 'verb', 'Group 2 (Ichidan)'),
    ('抜く', 'ぬく', 'to pull out; to remove; to relax (one''s body); to skip (a meal); to overtake', 'verb', 'Group 1 (Godan)'),
    ('現れる', 'あらわれる', 'to appear; to show up; to emerge; to take effect', 'verb', 'Group 2 (Ichidan)'),
    ('現す', 'あらわす', 'to show; to reveal; to appear', 'verb', 'Group 1 (Godan)'),
    ('表れる', 'あらわれる', 'to be expressed; to show (on one''s face)', 'verb', 'Group 2 (Ichidan)'),
    ('表す', 'あらわす', 'to express; to show; to represent; to stand for', 'verb', 'Group 1 (Godan)'),
    ('散る', 'ちる', 'to fall (petals, leaves); to scatter', 'verb', 'Group 1 (Godan)'),
    ('散らす', 'ちらす', 'to scatter; to spread', 'verb', 'Group 1 (Godan)'),
    ('明ける', 'あける', 'to dawn; to begin (new year); to end (rainy season)', 'verb', 'Group 2 (Ichidan)'),
    ('差す', 'さす', 'to shine (sunlight); to open (an umbrella); to apply (eye drops)', 'verb', 'Group 1 (Godan)'),
    ('パートナー', 'パートナー', 'partner', 'noun', NULL),
    ('リーダー', 'リーダー', 'leader', 'noun', NULL),
    ('ボランティア', 'ボランティア', 'volunteer; volunteer work', 'noun', NULL),
    ('コミュニケーション', 'コミュニケーション', 'communication (コミュニケーションする)', 'noun', NULL),
    ('ユーモア', 'ユーモア', 'humor', 'noun', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 40
  FROM public.vocabulary v
  WHERE v.word IN (
    '混ぜる', '解ける', '解く', '含む', '含める',
    '抜ける', '抜く', '現れる', '現す', '表れる',
    '表す', '散る', '散らす', '明ける', '差す',
    'パートナー', 'リーダー', 'ボランティア', 'コミュニケーション', 'ユーモア'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('混ぜる', 'お米に豆を交ぜてたいた。', 'I cooked rice mixed with beans.'),
    ('混ぜる', '彼は日本語と中国語を交ぜて話す。', 'He speaks a mix of Japanese and Chinese.'),
    ('混ぜる', '赤と黄色を混ぜるとオレンジ色になる。', 'Mixing red and yellow makes orange.'),
    ('混ぜる', 'さとうを入れてよく混ぜてください。', 'Add sugar and mix well.'),
    ('解ける', '3時間かかって、やっと問題が解けた。', 'After three hours, I finally solved the problem.'),
    ('解ける', '長い間の疑問が解けた。', 'A question I had for a long time was resolved.'),
    ('解ける', '春になって雪がとけた。', 'Spring came and the snow melted.'),
    ('解ける', 'この洗剤は冷たい水に溶けにくい。', 'This detergent does not dissolve easily in cold water.'),
    ('解く', '数学の問題を解く。', 'Solve a math problem.'),
    ('解く', '電子レンジでバターをとかす。', 'Melt butter in the microwave.'),
    ('解く', 'コーヒーにさとうを溶かす。', 'Dissolve sugar in coffee.'),
    ('解く', '卵をといてフライパンに流す。', 'Beat the eggs and pour them into the frying pan.'),
    ('含む', 'レモンはビタミンCを多くふくんでいる。', 'Lemons contain a lot of vitamin C.'),
    ('含む', 'この値段には消費税がふくまれている。', 'This price includes consumption tax.'),
    ('含める', 'うちの家族は、私をふくめて5人です。', 'There are five people in my family, including me.'),
    ('含める', '毎日の昼食代は、飲み物もふくめると1000円ぐらいだ。', 'My daily lunch costs about 1,000 yen including drinks.'),
    ('抜ける', '髪の毛が抜ける。', 'Hair falls out.'),
    ('抜ける', 'タイヤの空気が抜けた。', 'The air leaked out of the tire.'),
    ('抜ける', 'この書類は3ページ目が抜けている。', 'Page three is missing from this document.'),
    ('抜ける', '中村選手が抜けて、チームが弱くなった。', 'The team became weaker after Nakamura left.'),
    ('抜く', '虫歯を抜く。', 'Pull out a decayed tooth.'),
    ('抜く', 'ビールのせんを抜く。', 'Uncork a beer.'),
    ('抜く', '体の力を抜く。', 'Relax one''s body.'),
    ('抜く', '朝食を抜く。', 'Skip breakfast.'),
    ('抜く', 'マラソンで、前の3人を抜いて、トップになった。', 'In the marathon, I passed the three runners ahead of me and took the lead.'),
    ('現れる', '犯人は金を取りに現れたところを逮捕された。', 'The criminal was arrested when he showed up to get the money.'),
    ('現れる', '雲の間から月が現れた。', 'The moon appeared from between the clouds.'),
    ('現れる', '新しい薬の効果がすぐに現れた。', 'The new medicine took effect right away.'),
    ('現す', '雲がなくなって、富士山が姿を現した。', 'The clouds cleared, and Mount Fuji came into view.'),
    ('現す', '新しい薬がすぐに効果を現した。', 'The new medicine showed its effect right away.'),
    ('表れる', '彼の顔には合格した喜びが表れていた。', 'The joy of passing showed on his face.'),
    ('表す', '気持ちを言葉で表す。', 'Express one''s feelings in words.'),
    ('表す', '地図では〒は郵便局を表す。', 'On maps, 〒 stands for a post office.'),
    ('散る', '風で桜が散ってしまった。', 'The cherry blossoms fell because of the wind.'),
    ('散らす', '風が桜を散らしてしまった。', 'The wind scattered the cherry blossoms.'),
    ('明ける', '夜が明ける。', 'Day breaks.'),
    ('明ける', '年が明ける。', 'The new year begins.'),
    ('明ける', '梅雨が明ける。', 'The rainy season ends.'),
    ('差す', '雨がやんで、日が差してきた。', 'The rain stopped and the sun began to shine.'),
    ('差す', 'かさをさす。', 'Put up an umbrella.'),
    ('差す', '目薬をさす。', 'Put in eye drops.'),
    ('パートナー', 'あの人は仕事のいいパートナーだ。', 'That person is a good work partner.'),
    ('パートナー', 'うちの犬はただのペットではなくて、私のパートナーです。', 'Our dog is not just a pet but my partner.'),
    ('リーダー', 'グループのリーダーを決める。', 'Choose the group leader.'),
    ('リーダー', 'この国に新しいリーダーが誕生した。', 'A new leader has emerged in this country.'),
    ('ボランティア', '老人ホームでボランティアをしている。', 'I volunteer at a nursing home.'),
    ('ボランティア', 'ボランティアで日本語を教えている。', 'I teach Japanese as a volunteer.'),
    ('ボランティア', '介護のボランティアを募集する。', 'Recruit caregiving volunteers.'),
    ('コミュニケーション', '同僚とはじゅうぶんコミュニケーションをとったほうがよい。', 'You should communicate well with your coworkers.'),
    ('コミュニケーション', 'うちの家族は最近コミュニケーションが少ない。', 'My family has not been communicating much lately.'),
    ('ユーモア', 'ユーモアがある彼はクラスの人気者だ。', 'He has a sense of humor and is popular in class.'),
    ('ユーモア', '旅行の話を、ユーモアたっぷりに話す。', 'Tell travel stories with lots of humor.')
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

-- Verification: L40 must contain 20 entries (15 verbs, 5 nouns),
-- verb groups (7 Group 2 (Ichidan), 8 Group 1 (Godan)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  40 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) AS verb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) AS noun_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) = 15
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%noun%' OR wt.type_name LIKE '%名詞%')) = 5
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 15
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 40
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
  AND vb.lesson_number = 40
ORDER BY v.word;
