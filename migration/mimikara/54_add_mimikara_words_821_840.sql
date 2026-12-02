-- ============================================================
-- 耳から覚える N3 - Words 821-840
-- Lesson L42 = words 821-840: 15 nouns, 5 verbs.
-- 煮える and 煮る share the book's single example sentence.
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
    ('ヒット', 'ヒット', 'hit; success (ヒットする)', 'noun', NULL),
    ('ブランド', 'ブランド', 'brand; designer brand', 'noun', NULL),
    ('レンタル', 'レンタル', 'rental (レンタルする)', 'noun', NULL),
    ('リサイクル', 'リサイクル', 'recycling (リサイクルする)', 'noun', NULL),
    ('ラベル', 'ラベル', 'label', 'noun', NULL),
    ('タイプ', 'タイプ', 'type; kind; sort; model', 'noun', NULL),
    ('スタイル', 'スタイル', 'style; figure', 'noun', NULL),
    ('セット', 'セット', 'set; setting (a clock or alarm) (セットする)', 'noun', NULL),
    ('ウイルス', 'ウイルス', 'virus', 'noun', NULL),
    ('ロボット', 'ロボット', 'robot', 'noun', NULL),
    ('エネルギー', 'エネルギー', 'energy', 'noun', NULL),
    ('デジタル', 'デジタル', 'digital', 'noun', NULL),
    ('マイク', 'マイク', 'microphone (short for マイクロホン)', 'noun', NULL),
    ('ブレーキ', 'ブレーキ', 'brake; check; curb', 'noun', NULL),
    ('ペンキ', 'ペンキ', 'paint', 'noun', NULL),
    ('炊ける', 'たける', '(rice) to be cooked', 'verb', 'Group 2 (Ichidan)'),
    ('炊く', 'たく', 'to cook (rice); to boil', 'verb', 'Group 1 (Godan)'),
    ('煮える', 'にえる', 'to be boiled; to be cooked; to simmer', 'verb', 'Group 2 (Ichidan)'),
    ('煮る', 'にる', 'to boil; to simmer; to stew', 'verb', 'Group 2 (Ichidan)'),
    ('炒める', 'いためる', 'to stir-fry; to fry; to saute', 'verb', 'Group 2 (Ichidan)')
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 42
  FROM public.vocabulary v
  WHERE v.word IN (
    'ヒット', 'ブランド', 'レンタル', 'リサイクル', 'ラベル',
    'タイプ', 'スタイル', 'セット', 'ウイルス', 'ロボット',
    'エネルギー', 'デジタル', 'マイク', 'ブレーキ', 'ペンキ',
    '炊ける', '炊く', '煮える', '煮る', '炒める'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('ヒット', 'あの歌手の新曲はヒットしている。', 'That singer''s new song is a hit.'),
    ('ブランド', '海外でブランドのバッグを買った。', 'I bought a designer bag abroad.'),
    ('ブランド', '彼女は一流ブランドのものしか使わない。', 'She only uses top-brand items.'),
    ('レンタル', 'このスーツケースはレンタルだ。', 'This suitcase is a rental.'),
    ('レンタル', 'パーティードレスはレンタルすることにした。', 'I decided to rent a party dress.'),
    ('リサイクル', '古くなった服をリサイクルに出した。', 'I put my old clothes out for recycling.'),
    ('リサイクル', '新聞紙はリサイクルされて、トイレットペーパーなどになる。', 'Newspaper is recycled into toilet paper and other products.'),
    ('ラベル', 'ビンのラベルをはがして、リサイクルに出す。', 'Peel the label off the bottle and put it out for recycling.'),
    ('タイプ', 'このクラスにはいろいろなタイプの学生がいる。', 'There are many types of students in this class.'),
    ('タイプ', '彼女は私の理想のタイプだ。', 'She is my ideal type.'),
    ('タイプ', 'このタイプのパソコンはもう売っていない。', 'This model of computer is no longer sold.'),
    ('スタイル', '彼女はスタイルを気にしてダイエットしている。', 'She is dieting because she is conscious of her figure.'),
    ('セット', 'テーブルといすをセットで買う。', 'Buy a table and chairs as a set.'),
    ('セット', 'このグラスは5個で1セットです。', 'These glasses come in a set of five.'),
    ('セット', '目覚まし時計を6時にセットした。', 'I set the alarm clock for 6:00.'),
    ('ウイルス', 'この病気はウイルスによって起こる。', 'This disease is caused by a virus.'),
    ('ウイルス', 'ウイルスが入ってパソコンが故障した。', 'My computer broke down because of a virus.'),
    ('ロボット', '子どもはロボットのアニメが好きだ。', 'Children like robot anime.'),
    ('ロボット', 'ロボットは工場で危険な作業をする。', 'Robots do dangerous work in factories.'),
    ('エネルギー', '地球ではさまざまなエネルギーが不足している。', 'Various kinds of energy are in short supply on Earth.'),
    ('エネルギー', '機械を動かすにはエネルギーが必要だ。', 'Energy is needed to run machines.'),
    ('エネルギー', '仕事で疲れてしまって、もうエネルギーが残っていない。', 'I am so tired from work that I have no energy left.'),
    ('デジタル', 'デジタルの時計は見やすい。', 'Digital clocks are easy to read.'),
    ('マイク', 'みんなの前でマイクを持って話す。', 'Speak holding a microphone in front of everyone.'),
    ('ブレーキ', 'ブレーキを踏んでスピードを落とした。', 'I stepped on the brake and slowed down.'),
    ('ブレーキ', '石油の値上がりで、経済の発展にブレーキがかかった。', 'Rising oil prices put the brakes on economic growth.'),
    ('ブレーキ', '弟のいたずらがひどいときは、ブレーキをかけるようにしている。', 'When my younger brother''s mischief gets out of hand, I try to rein him in.'),
    ('ペンキ', 'かべにペンキを塗る。', 'Paint the wall.'),
    ('炊ける', 'ごはんがたけた。', 'The rice is cooked.'),
    ('炊く', 'ごはんをたく。', 'Cook rice.'),
    ('煮える', 'この野菜をスープで煮て、煮えたら塩で味をつけてください。', 'Boil these vegetables in soup, and once they are cooked, season them with salt.'),
    ('煮る', 'この野菜をスープで煮て、煮えたら塩で味をつけてください。', 'Boil these vegetables in soup, and once they are cooked, season them with salt.'),
    ('炒める', 'フライパンに油をひいて、肉と野菜をいためる。', 'Oil a frying pan and stir-fry the meat and vegetables.')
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

-- Verification: L42 must contain 20 entries (5 verbs, 15 nouns),
-- verb groups (4 Group 2 (Ichidan), 1 Group 1 (Godan)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  42 AS lesson_number,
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
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 42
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
  AND vb.lesson_number = 42
ORDER BY v.word;
