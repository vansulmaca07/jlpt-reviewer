-- ============================================================
-- 耳から覚える N3 - Words 841-860
-- Lesson L43 = words 841-860: 5 verbs, 15 adverbs.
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
  v_verb_type_id INTEGER;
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

  SELECT id INTO v_verb_type_id
  FROM public.word_types
  WHERE ((LOWER(type_name) LIKE '%verb%' AND LOWER(type_name) NOT LIKE '%adverb%') OR type_name LIKE '%動詞%')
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
  IF v_verb_type_id IS NULL THEN
    RAISE EXCEPTION 'Verb not found in word_types.';
  END IF;
  IF v_adverb_type_id IS NULL THEN
    RAISE EXCEPTION 'Adverb not found in word_types.';
  END IF;

  INSERT INTO public.vocabulary (word, reading, meaning, word_type_id, jlpt_level_id, verb_group)
  SELECT data.word, data.reading, data.meaning, CASE data.word_type WHEN 'verb' THEN v_verb_type_id WHEN 'adv' THEN v_adverb_type_id END,
         v_n3_level_id, data.verb_group
  FROM (VALUES
    ('焼ける', 'やける', 'to be cooked; to be baked; to be roasted; to be grilled', 'verb', 'Group 2 (Ichidan)'),
    ('焼く', 'やく', 'to cook; to bake; to roast; to grill; to toast', 'verb', 'Group 1 (Godan)'),
    ('ゆでる', 'ゆでる', 'to boil (in water)', 'verb', 'Group 2 (Ichidan)'),
    ('揚げる', 'あげる', 'to deep-fry', 'verb', 'Group 2 (Ichidan)'),
    ('蒸す', 'むす', 'to steam', 'verb', 'Group 1 (Godan)'),
    ('ぐっすり', 'ぐっすり', 'soundly; deeply (sleep)', 'adv', NULL),
    ('きちんと', 'きちんと', 'properly; neatly; accurately; exactly (きちんとする; casual: ちゃんと)', 'adv', NULL),
    ('しっかり', 'しっかり', 'firmly; tightly; thoroughly; reliable; steady (しっかりする)', 'adv', NULL),
    ('はっきり', 'はっきり', 'clearly; distinctly; definitely (はっきりする)', 'adv', NULL),
    ('じっと', 'じっと', 'still; motionless; intently; patiently (じっとする)', 'adv', NULL),
    ('そっと', 'そっと', 'quietly; softly; gently; leave alone (そっとする)', 'adv', NULL),
    ('別々に', 'べつべつに', 'separately; individually (別々: separate)', 'adv', NULL),
    ('それぞれ', 'それぞれ', 'each; respectively; each one', 'adv', NULL),
    ('互いに', 'たがいに', 'mutually; each other (互い / お互い)', 'adv', NULL),
    ('直接', 'ちょくせつ', 'directly; in person; firsthand', 'adv', NULL),
    ('本当に', 'ほんとうに', 'really; truly; actually (本当: truth; 本当は: actually)', 'adv', NULL),
    ('必ず', 'かならず', 'certainly; without fail; always', 'adv', NULL),
    ('絶対に', 'ぜったいに', 'absolutely; definitely; never (with negative) (also 絶対)', 'adv', NULL),
    ('特に', 'とくに', 'especially; particularly; (not) in particular', 'adv', NULL),
    ('ただ', 'ただ', 'just; only; merely; simply', 'adv', NULL)
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 43
  FROM public.vocabulary v
  WHERE v.word IN (
    '焼ける', '焼く', 'ゆでる', '揚げる', '蒸す',
    'ぐっすり', 'きちんと', 'しっかり', 'はっきり', 'じっと',
    'そっと', '別々に', 'それぞれ', '互いに', '直接',
    '本当に', '必ず', '絶対に', '特に', 'ただ'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('焼ける', 'よく焼けていないぶた肉は食べないほうがいい。', 'You should not eat pork that is not cooked through.'),
    ('焼く', 'フライパンでオムレツを焼く。', 'Cook an omelet in a frying pan.'),
    ('焼く', 'トースターでパンを焼く。', 'Toast bread in a toaster.'),
    ('焼く', '炭火で肉を焼く。', 'Grill meat over charcoal.'),
    ('ゆでる', '熱い湯で卵をゆでる。', 'Boil eggs in hot water.'),
    ('揚げる', '油で天ぷらをあげる。', 'Deep-fry tempura in oil.'),
    ('蒸す', '湯をわかして、その湯気でギョーザをむす。', 'Boil water and steam the gyoza with the steam.'),
    ('ぐっすり', '子どもはぐっすり眠っていて、起こしてもなかなか起きなかった。', 'The child was sleeping so soundly that he would not wake up even when I tried to wake him.'),
    ('ぐっすり', 'ぐっすり寝たので疲れが取れた。', 'I slept soundly, so my fatigue went away.'),
    ('きちんと', '背中をまっすぐにして、きちんと座りなさい。', 'Straighten your back and sit properly.'),
    ('きちんと', '鈴木さんはいつも言われたことをきちんとやる人だ。', 'Suzuki is someone who always does exactly what he is told.'),
    ('きちんと', 'あしたはきちんとした服で来てください。', 'Please come in proper clothes tomorrow.'),
    ('しっかり', 'まず基礎をしっかり身につけることが大切だ。', 'First, it is important to thoroughly master the basics.'),
    ('しっかり', '二人はしっかり握手した。', 'The two shook hands firmly.'),
    ('しっかり', '長女はしっかりしているとよく言われるが、本当だろうか。', 'People often say eldest daughters are reliable, but is that true?'),
    ('しっかり', 'だいじょうぶか。しっかりしろ！', 'Are you all right? Pull yourself together!'),
    ('はっきり', '富士山がはっきり見える。', 'Mount Fuji can be seen clearly.'),
    ('はっきり', '音がはっきり聞こえる。', 'The sound can be heard clearly.'),
    ('はっきり', '山田さんはイエスかノーかはっきり言わないから困る。', 'It is a problem that Yamada does not clearly say yes or no.'),
    ('はっきり', 'かぜ薬を飲んだせいか、頭がはっきりしない。', 'Maybe because I took cold medicine, my head is not clear.'),
    ('はっきり', '態度をはっきりさせる。', 'Make one''s position clear.'),
    ('じっと', 'じっと見る。', 'Stare intently.'),
    ('じっと', '暑くて、じっと座っていても汗が出てくる。', 'It is so hot that I sweat even when sitting still.'),
    ('じっと', '小さい子どもはなかなかじっとしていない。', 'Small children rarely keep still.'),
    ('そっと', '寝ている人を起こさないように、そっと部屋を出た。', 'I quietly left the room so as not to wake the sleeping person.'),
    ('そっと', '壊さないように、そっと持ってください。', 'Please hold it gently so you do not break it.'),
    ('そっと', '今はだれとも話したくないので、そっとしておいてください。', 'I do not want to talk to anyone right now, so please leave me alone.'),
    ('別々に', 'チョコレートとクッキーは別々に包んでください。', 'Please wrap the chocolate and cookies separately.'),
    ('別々に', '今までは二人でやってきたが、これからは別々の道を行くことにした。', 'We have done things together until now, but we decided to go our separate ways.'),
    ('それぞれ', 'みんなはそれぞれ意見を言った。', 'Everyone gave their own opinion.'),
    ('それぞれ', 'これらの絵には、それぞれよいところがある。', 'Each of these paintings has its good points.'),
    ('それぞれ', 'うちは家族のそれぞれがパソコンを持っている。', 'In our home, each family member has a computer.'),
    ('互いに', '彼らは互いにはげまし合って練習した。', 'They encouraged each other as they practiced.'),
    ('互いに', '国際理解のためには、お互いの文化を尊敬しなければならない。', 'For international understanding, we must respect each other''s cultures.'),
    ('直接', '新聞記者は、関係者から直接話を聞く必要がある。', 'Newspaper reporters need to hear directly from the people involved.'),
    ('直接', '集合時間に遅れたので、一人で直接目的地に行かなければならなかった。', 'I was late for the meeting time, so I had to go directly to the destination alone.'),
    ('本当に', '優勝できて、本当にうれしい。', 'I am really happy that we won.'),
    ('本当に', '私は本当に悪いことはしていないんです。信じてください。', 'I really have not done anything wrong. Please believe me.'),
    ('本当に', '本当のことを話してください。', 'Please tell the truth.'),
    ('本当に', '行くと返事をしたが、本当は行きたくない。', 'I said I would go, but actually I do not want to.'),
    ('必ず', 'この書類はあした必ず出してください。', 'Please be sure to submit this document tomorrow.'),
    ('必ず', 'あしたのパーティーにぜひ来てください。わあ、うれしい。必ず行きます。', 'Please come to tomorrow''s party. Oh, I am so happy. I will definitely come.'),
    ('必ず', '私は毎朝必ず牛乳を飲むことにしています。', 'I make a point of drinking milk every morning without fail.'),
    ('絶対に', '今年は絶対合格するつもりだ。', 'I am absolutely determined to pass this year.'),
    ('絶対に', '約束は守ってください。絶対ですよ。', 'Please keep your promise. Absolutely.'),
    ('絶対に', 'あしたは大事な試験だから、絶対遅刻できない。', 'Tomorrow is an important exam, so I absolutely cannot be late.'),
    ('絶対に', '「絶対に見るな」と言われていたのに、見てしまった。', 'I was told never to look, but I looked anyway.'),
    ('特に', 'くだものは何でも好きですが、特にメロンが好きです。', 'I like all fruit, but I especially like melon.'),
    ('特に', 'かぜがはやっている。特に子どもとお年寄りは注意が必要だ。', 'Colds are going around. Children and the elderly especially need to be careful.'),
    ('特に', '何かほしいもの、ある？　特にないよ。', 'Is there anything you want? Not really.'),
    ('ただ', '子どもは何を聞いてもただ泣いているだけだった。', 'No matter what I asked, the child just kept crying.'),
    ('ただ', '私はただ、あなたを助けたいと思って手伝ったのです。', 'I helped simply because I wanted to help you.'),
    ('ただ', 'その学校で、私はただ一人の日本人だった。', 'I was the only Japanese person at that school.')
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

-- Verification: L43 must contain 20 entries (5 verbs, 15 adverbs),
-- verb groups (3 Group 2 (Ichidan), 2 Group 1 (Godan)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  43 AS lesson_number,
  COUNT(DISTINCT vb.vocab_id) AS distinct_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) AS verb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) AS adverb_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) AS grouped_word_count,
  COUNT(DISTINCT vb.vocab_id) FILTER (
    WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
  ) AS words_with_examples,
  CASE
    WHEN COUNT(DISTINCT vb.vocab_id) = 20
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE ((LOWER(wt.type_name) LIKE '%verb%' AND LOWER(wt.type_name) NOT LIKE '%adverb%') OR wt.type_name LIKE '%動詞%')) = 5
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE (LOWER(wt.type_name) LIKE '%adverb%' OR wt.type_name LIKE '%副詞%')) = 15
     AND COUNT(DISTINCT vb.vocab_id) FILTER (WHERE v.verb_group IS NOT NULL) = 5
     AND COUNT(DISTINCT vb.vocab_id) FILTER (
      WHERE EXISTS (SELECT 1 FROM public.example_sentences e WHERE e.vocab_id = v.id)
    ) = 20
    THEN 'PASS'
    ELSE 'CHECK'
  END AS validation_status
FROM public.books b
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 43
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
  AND vb.lesson_number = 43
ORDER BY v.word;
