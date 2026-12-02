-- ============================================================
-- 耳から覚える N3 - Words 761-780
-- Lesson L39 = words 761-780: 20 verbs.
-- 交じる / 混じる, 交ざる / 混ざる, and 交ぜる / 混ぜる use the 混 spelling; 交 variants appear in examples.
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

  IF v_book_id IS NULL THEN
    RAISE EXCEPTION '耳から覚える book not found. Run migrations 06-10 first.';
  END IF;
  IF v_n3_level_id IS NULL THEN
    RAISE EXCEPTION 'N3 not found in jlpt_levels.';
  END IF;
  IF v_verb_type_id IS NULL THEN
    RAISE EXCEPTION 'Verb not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, v_verb_type_id,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('伸びる', 'のびる', 'to grow (longer or taller); to stretch; to straighten; to increase; to get soggy (noodles); to lose elasticity', 'verb', 'Group 2 (Ichidan)'),
    ('伸ばす', 'のばす', 'to grow (hair or a beard); to stretch; to straighten; to smooth out; to improve (a record)', 'verb', 'Group 1 (Godan)'),
    ('延びる', 'のびる', 'to be postponed; to be extended; to be prolonged', 'verb', 'Group 2 (Ichidan)'),
    ('延ばす', 'のばす', 'to postpone; to extend; to prolong', 'verb', 'Group 1 (Godan)'),
    ('重なる', 'かさなる', 'to pile up; to overlap; to fall on the same day; to clash', 'verb', 'Group 1 (Godan)'),
    ('重ねる', 'かさねる', 'to pile up; to stack; to put on top of another; to accumulate; to repeat', 'verb', 'Group 2 (Ichidan)'),
    ('広がる', 'ひろがる', 'to widen; to spread; to expand; to stretch out', 'verb', 'Group 1 (Godan)'),
    ('広げる', 'ひろげる', 'to widen; to expand; to spread out; to open (up)', 'verb', 'Group 2 (Ichidan)'),
    ('載る', 'のる', 'to be placed on; to fit (in a car); to be published; to appear (in print)', 'verb', 'Group 1 (Godan)'),
    ('載せる', 'のせる', 'to put on; to place on; to load; to publish', 'verb', 'Group 2 (Ichidan)'),
    ('揃う', 'そろう', 'to be all present; to be complete (set); to match; to be uniform', 'verb', 'Group 1 (Godan)'),
    ('揃える', 'そろえる', 'to gather; to get (everything) ready; to complete (a set); to match; to arrange neatly', 'verb', 'Group 2 (Ichidan)'),
    ('纏まる', 'まとまる', 'to be settled; to come together; to be organized; to be united', 'verb', 'Group 1 (Godan)'),
    ('纏める', 'まとめる', 'to gather together; to put in order; to organize; to summarize; to unite; to complete (a paper)', 'verb', 'Group 2 (Ichidan)'),
    ('付く', 'つく', 'to be attached; to stick; to be stained; to be gained (ability, knowledge); to come with; to accompany', 'verb', 'Group 1 (Godan)'),
    ('付ける', 'つける', 'to put on; to apply; to attach; to acquire (knowledge); to provide; to season; to keep (a diary)', 'verb', 'Group 2 (Ichidan)'),
    ('溜まる', 'たまる', 'to accumulate; to pile up; to be saved up (money)', 'verb', 'Group 1 (Godan)'),
    ('溜める', 'ためる', 'to save (money); to accumulate; to let pile up', 'verb', 'Group 2 (Ichidan)'),
    ('混じる', 'まじる', 'to be mixed; to be mingled with (also 交じる when the parts remain distinct)', 'verb', 'Group 1 (Godan)'),
    ('混ざる', 'まざる', 'to be mixed; to be blended (also 交ざる when the parts remain distinct)', 'verb', 'Group 1 (Godan)')
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 39
  FROM public.vocabulary v
  WHERE v.word IN (
    '伸びる', '伸ばす', '延びる', '延ばす', '重なる',
    '重ねる', '広がる', '広げる', '載る', '載せる',
    '揃う', '揃える', '纏まる', '纏める', '付く',
    '付ける', '溜まる', '溜める', '混じる', '混ざる'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('伸びる', '背が伸びる。', 'Grow taller.'),
    ('伸びる', '体操をしたら、腰が伸びた。', 'After doing exercises, my back straightened out.'),
    ('伸びる', '売り上げが伸びる。', 'Sales increase.'),
    ('伸びる', 'ラーメンがのびる。', 'The ramen gets soggy.'),
    ('伸びる', '下着のゴムがのびてはけなくなった。', 'The elastic in my underwear stretched out and I cannot wear it anymore.'),
    ('伸ばす', '髪を伸ばす。', 'Grow one''s hair long.'),
    ('伸ばす', 'アイロンをかけてしわを伸ばす。', 'Iron out the wrinkles.'),
    ('伸ばす', '腰を伸ばす体操', 'Exercises to stretch one''s back'),
    ('伸ばす', '練習して、水泳の記録を伸ばす。', 'Practice and improve one''s swimming record.'),
    ('延びる', 'レポートのしめ切りが延びてよかった。', 'I am glad the report deadline was extended.'),
    ('延びる', '2時間の予定だった会議が延びて3時間になった。', 'The meeting scheduled for two hours ran over to three hours.'),
    ('延びる', '日本では、平均寿命が延びている。', 'In Japan, average life expectancy is increasing.'),
    ('延びる', '鉄道が、となりの市まで延びた。', 'The railway was extended to the neighboring city.'),
    ('延ばす', 'チケットが取れなかったので、帰国の日を延ばした。', 'I could not get a ticket, so I postponed my return home.'),
    ('延ばす', 'みんなが終わらないので、先生がテストの時間を10分延ばしてくれた。', 'Since no one had finished, the teacher extended the test by ten minutes.'),
    ('延ばす', '道路を20キロ先まで延ばした。', 'The road was extended by 20 kilometers.'),
    ('重なる', '印刷したら、紙が2枚重なって出てきた。', 'When I printed, two sheets of paper came out stuck together.'),
    ('重なる', '日曜日と祝日が重なると、次の月曜日が休みになる。', 'When a national holiday falls on a Sunday, the following Monday becomes a holiday.'),
    ('重ねる', '皿を重ねて置いておく。', 'Stack the plates.'),
    ('重ねる', '寒かったので、セーターを2枚重ねて着た。', 'It was cold, so I wore two sweaters on top of each other.'),
    ('重ねる', '経験を重ねる。', 'Gain more and more experience.'),
    ('広がる', '道幅が広がって、歩きやすくなった。', 'The road was widened, and it became easier to walk.'),
    ('広がる', '1位と2位の選手の差が広がっている。', 'The gap between the first- and second-place players is widening.'),
    ('広がる', '強風のため、火事がどんどん広がっている。', 'Due to strong winds, the fire is spreading rapidly.'),
    ('広がる', '長雨の被害が広がっている。', 'Damage from the long rains is spreading.'),
    ('広がる', '空が広がっている。', 'The sky stretches out.'),
    ('広げる', 'お客さんが増えているので、もっと店を広げたい。', 'Customers are increasing, so I want to expand the shop.'),
    ('広げる', '道路を広げる。', 'Widen a road.'),
    ('広げる', '机の上に新聞を広げて読む。', 'Spread a newspaper on the desk and read it.'),
    ('広げる', 'かさを広げる。', 'Open an umbrella.'),
    ('載る', 'この荷物は大きすぎて、私の車にはのらないだろう。', 'This luggage is too big and probably will not fit in my car.'),
    ('載る', '新聞に、私の書いた記事が載った。', 'An article I wrote appeared in the newspaper.'),
    ('載せる', 'たなに荷物をのせる。', 'Put luggage on the shelf.'),
    ('載せる', 'いい作品は文集に載せますから、がんばって書いてください。', 'Good works will be published in the anthology, so please do your best writing.'),
    ('揃う', '全員がそろったら出発しましょう。', 'Let us leave once everyone is here.'),
    ('揃う', 'このまんがのシリーズは、全部はそろっていない。', 'This manga series is not complete.'),
    ('揃う', 'この本屋にはパソコン関係の本がそろっている。', 'This bookstore has a full range of computer books.'),
    ('揃う', 'カーテンとカーペットの色がそろっていると、部屋がきれいに見える。', 'When the curtains and carpet match in color, the room looks nice.'),
    ('揃う', 'みんなの意見がなかなかそろわない。', 'Everyone''s opinions just will not come together.'),
    ('揃える', 'マージャンをするため、メンバーをそろえた。', 'I gathered players to play mahjong.'),
    ('揃える', '料理の前に材料をそろえておく。', 'Get all the ingredients ready before cooking.'),
    ('揃える', 'カーテンとカーペットの色をそろえる。', 'Match the colors of the curtains and carpet.'),
    ('揃える', '脱いだくつはそろえておくのがエチケットだ。', 'It is good etiquette to line up shoes neatly after taking them off.'),
    ('纏まる', '3時間話し合って、やっとクラスの意見がまとまった。', 'After three hours of discussion, the class finally reached a consensus.'),
    ('纏まる', 'あしたスピーチをしなければならないのに、なかなか考えがまとまらない。', 'I have to give a speech tomorrow, but I cannot organize my thoughts.'),
    ('纏まる', 'チームがまとまる。', 'The team comes together.'),
    ('纏める', '引っ越しの前に、いらなくなったものをまとめて捨てた。', 'Before moving, I gathered up everything I no longer needed and threw it all away.'),
    ('纏める', '話す前に考えをまとめておく。', 'Organize your thoughts before speaking.'),
    ('纏める', '小学校の先生は、クラスをまとめるのが大変だ。', 'It is hard for elementary school teachers to keep their class together.'),
    ('纏める', '来月までに論文をまとめなければならない。', 'I have to finish my thesis by next month.'),
    ('纏める', '会議の最後に司会者が内容のまとめをした。', 'At the end of the meeting, the chair summarized the content.'),
    ('付く', 'けがをしてシャツに血がついた。', 'I got hurt and got blood on my shirt.'),
    ('付く', '新しいバッグにすぐきずがついてしまった。', 'My new bag got scratched right away.'),
    ('付く', 'ウォーキングを毎日したら体力がついた。', 'Walking every day built up my stamina.'),
    ('付く', 'このおかしにはおまけがついている。', 'This snack comes with a free gift.'),
    ('付く', 'この本には英語の訳がついている。', 'This book comes with an English translation.'),
    ('付く', 'このスープには味がついていない。', 'This soup has no flavor.'),
    ('付ける', 'パンにジャムをつける。', 'Spread jam on bread.'),
    ('付ける', '口紅をつける。', 'Put on lipstick.'),
    ('付ける', '日本へ来ていろいろな知識を身につけた。', 'I acquired all kinds of knowledge after coming to Japan.'),
    ('付ける', '英語ができない人には通訳をつけます。', 'We will provide an interpreter for those who cannot speak English.'),
    ('付ける', '塩でスープに味をつける。', 'Season the soup with salt.'),
    ('付ける', '採用のとき、いろいろと条件をつけられた。', 'When I was hired, various conditions were attached.'),
    ('付ける', '毎日日記をつけている。', 'I keep a diary every day.'),
    ('溜まる', 'お金がたまる。', 'Money is saved up.'),
    ('溜まる', 'ストレスがたまる。', 'Stress builds up.'),
    ('溜める', 'お金をためる。', 'Save money.'),
    ('溜める', '宿題をためてしまい、休みの最後の日にまとめてやった。', 'I let my homework pile up and did it all on the last day of vacation.'),
    ('混じる', '女の子が男の子に交じってサッカーをしている。', 'Girls are playing soccer together with the boys.'),
    ('混じる', '合格発表の前は、期待に不安が混じって落ち着かなかった。', 'Before the exam results were announced, I was restless with hope mixed with anxiety.'),
    ('混ざる', '男女が交ざってサッカーをした。', 'Boys and girls played soccer together.'),
    ('混ざる', '材料が十分混ざっていないと、おいしいケーキはできない。', 'If the ingredients are not mixed well, you cannot make a good cake.'),
    ('混ざる', '白いペンキに青が混ざって、水色になってしまった。', 'Blue got mixed into the white paint, and it turned light blue.')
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

-- Verification: L39 must contain 20 entries (20 verbs),
-- verb groups (9 Group 2 (Ichidan), 11 Group 1 (Godan)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  39 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) AS verb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 39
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
  AND vb.lesson_number = 39
ORDER BY v.word;
