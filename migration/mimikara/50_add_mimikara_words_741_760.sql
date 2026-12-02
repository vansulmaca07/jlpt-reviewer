-- ============================================================
-- 耳から覚える N3 - Words 741-760
-- Lesson L38 = words 741-760: 20 verbs.
-- 熱中する is a する-verb, stored as Group 3 (Irregular).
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
    ('通じる', 'つうじる', 'to be understood; to get across; to lead to; to get through (phone)', 'verb', 'Group 2 (Ichidan)'),
    ('飽きる', 'あきる', 'to get tired of; to lose interest in; to be fed up with', 'verb', 'Group 2 (Ichidan)'),
    ('思いつく', 'おもいつく', 'to think of; to come up with; to hit upon', 'verb', 'Group 1 (Godan)'),
    ('思いやる', 'おもいやる', 'to be considerate of; to sympathize with; to care about', 'verb', 'Group 1 (Godan)'),
    ('熱中する', 'ねっちゅうする', 'to be absorbed in; to be crazy about; to be into', 'verb', 'Group 3 (Irregular)'),
    ('暮らす', 'くらす', 'to live; to make a living; to get by', 'verb', 'Group 1 (Godan)'),
    ('巻く', 'まく', 'to wrap; to wind; to roll up', 'verb', 'Group 1 (Godan)'),
    ('結ぶ', 'むすぶ', 'to tie; to bind; to connect; to link; to conclude (a contract or treaty)', 'verb', 'Group 1 (Godan)'),
    ('済む', 'すむ', 'to be finished; to end; to get by (with or without)', 'verb', 'Group 1 (Godan)'),
    ('済ませる', 'すませる', 'to finish; to complete; to make do with (also 済ます)', 'verb', 'Group 2 (Ichidan)'),
    ('出来る', 'できる', 'to be built; to be formed; to come into being; to be done; to be good at; to be made (of)', 'verb', 'Group 2 (Ichidan)'),
    ('切れる', 'きれる', 'to cut well; to expire; to run out; to be used up', 'verb', 'Group 2 (Ichidan)'),
    ('切らす', 'きらす', 'to run out of; to be out of', 'verb', 'Group 1 (Godan)'),
    ('伝わる', 'つたわる', 'to be conveyed; to spread (rumor); to be handed down; to be introduced; to be transmitted', 'verb', 'Group 1 (Godan)'),
    ('伝える', 'つたえる', 'to tell; to convey; to pass on; to introduce; to conduct (heat)', 'verb', 'Group 2 (Ichidan)'),
    ('続く', 'つづく', 'to continue; to last; to follow; to occur in succession', 'verb', 'Group 1 (Godan)'),
    ('続ける', 'つづける', 'to continue (something); to keep doing; to do in a row', 'verb', 'Group 2 (Ichidan)'),
    ('繋がる', 'つながる', 'to be connected; to be linked; to lead to; to line up; to get through (phone)', 'verb', 'Group 1 (Godan)'),
    ('繋ぐ', 'つなぐ', 'to connect; to join; to tie; to hold (hands); to put through (a call)', 'verb', 'Group 1 (Godan)'),
    ('繋げる', 'つなげる', 'to connect; to link; to tie (something) to', 'verb', 'Group 2 (Ichidan)')
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 38
  FROM public.vocabulary v
  WHERE v.word IN (
    '通じる', '飽きる', '思いつく', '思いやる', '熱中する',
    '暮らす', '巻く', '結ぶ', '済む', '済ませる',
    '出来る', '切れる', '切らす', '伝わる', '伝える',
    '続く', '続ける', '繋がる', '繋ぐ', '繋げる'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('通じる', '日本に来たとき、私の日本語が通じるかどうか心配だった。', 'When I came to Japan, I was worried whether my Japanese would be understood.'),
    ('通じる', '何も言わなければ、気持ちは通じない。', 'If you say nothing, your feelings will not get across.'),
    ('通じる', 'この地下道は駅に通じている。', 'This underground passage leads to the station.'),
    ('通じる', 'コンサートチケット申し込みの電話がやっと通じた。', 'My call to apply for concert tickets finally got through.'),
    ('飽きる', '好きなものでも、毎日食べるとあきてしまう。', 'Even food you like gets tiresome if you eat it every day.'),
    ('飽きる', 'もうこのゲームにはあきた。', 'I am already tired of this game.'),
    ('思いつく', 'アイディアを思いつく。', 'Come up with an idea.'),
    ('思いつく', 'スピーチを頼まれたのだが、なかなかいい表現が思いつかない。', 'I was asked to give a speech, but I cannot think of good expressions.'),
    ('思いやる', '父親の言葉は厳しかったが、その言葉には子どもを思いやる気持ちが表れていた。', 'The father''s words were harsh, but they showed his care for his child.'),
    ('熱中する', '母は今カラオケに熱中している。', 'My mother is really into karaoke now.'),
    ('熱中する', 'テレビのボクシング中継に熱中して、つい大声を出してしまった。', 'I got so absorbed in the televised boxing match that I shouted without thinking.'),
    ('暮らす', '都会で暮らすのは便利だが、お金がかかる。', 'Living in the city is convenient but expensive.'),
    ('暮らす', 'この給料では暮らしていけない。', 'I cannot get by on this salary.'),
    ('巻く', 'マフラーを首に巻く。', 'Wrap a scarf around one''s neck.'),
    ('巻く', '指に包帯を巻く。', 'Wrap a bandage around a finger.'),
    ('巻く', 'コードを巻いて片づける。', 'Wind up the cord and put it away.'),
    ('結ぶ', 'くつのひもを結ぶ。', 'Tie one''s shoelaces.'),
    ('結ぶ', '髪をリボンで結ぶ。', 'Tie one''s hair with a ribbon.'),
    ('結ぶ', '東京とニューヨークを結ぶ飛行機は、1日何便ですか。', 'How many flights a day connect Tokyo and New York?'),
    ('結ぶ', '契約を結ぶ。', 'Conclude a contract.'),
    ('済む', '仕事が済んだらすぐ帰る。', 'I will go home as soon as my work is finished.'),
    ('済む', 'きょうは暖かいから、コートを着ないですんだ。', 'It was warm today, so I managed without a coat.'),
    ('済む', 'きょうの昼食は300円ですんだ。', 'Today''s lunch only cost 300 yen.'),
    ('済ませる', 'お金の支払いを済ませる。', 'Complete the payment.'),
    ('済ませる', '仕事を済ませて早く帰ろう。', 'Let us finish our work and go home early.'),
    ('済ませる', '朝はパンと牛乳ですます。', 'For breakfast, I make do with bread and milk.'),
    ('出来る', '駅前に新しいスーパーができた。', 'A new supermarket opened in front of the station.'),
    ('出来る', '急用ができたので、お先に失礼します。', 'Something urgent has come up, so I will excuse myself.'),
    ('出来る', '2時間もかかって、やっと料理ができた。', 'After two whole hours, the meal was finally ready.'),
    ('出来る', '彼女は仕事もできるし、性格もよい。', 'She is good at her job and has a good personality.'),
    ('出来る', 'このいすは木でできている。', 'This chair is made of wood.'),
    ('切れる', 'このはさみはよく切れる。', 'These scissors cut well.'),
    ('切れる', '定期が切れる。', 'The commuter pass expires.'),
    ('切れる', '電池が切れて、ラジオが聞こえなくなった。', 'The batteries ran out, and I could no longer hear the radio.'),
    ('切れる', '料理を作ろうとして、塩が切れていることに気がついた。', 'When I tried to cook, I noticed that we were out of salt.'),
    ('切らす', 'うっかりしていて、さとうを切らしてしまった。', 'I was careless and ran out of sugar.'),
    ('切らす', '申し訳ありません、名刺を切らしておりまして……', 'I am very sorry, but I have run out of business cards...'),
    ('伝わる', '彼が結婚するといううわさが伝わってきた。', 'The rumor that he is getting married reached us.'),
    ('伝わる', 'この地方には昔から伝わる不思議な話がある。', 'This region has a mysterious story handed down from long ago.'),
    ('伝わる', '漢字は中国から伝わってきた。', 'Kanji were introduced from China.'),
    ('伝わる', '空気がないと音は伝わらない。', 'Sound does not travel without air.'),
    ('伝える', '電話で用事を伝える。', 'Convey a message by phone.'),
    ('伝える', 'みなさんによろしくお伝えください。', 'Please give my regards to everyone.'),
    ('伝える', 'ふるさとの料理を若い人に伝える。', 'Pass on hometown cooking to young people.'),
    ('伝える', 'ザビエルがキリスト教を日本に伝えた。', 'Xavier introduced Christianity to Japan.'),
    ('伝える', '金属は熱をよく伝える。', 'Metal conducts heat well.'),
    ('続く', '雨の日が続く。', 'Rainy days continue.'),
    ('続く', '美しい砂浜が続いている。', 'A beautiful sandy beach stretches on.'),
    ('続く', '地震が続いて起こる。', 'Earthquakes occur one after another.'),
    ('続く', '前の人に続いてお乗りください。', 'Please board after the person in front of you.'),
    ('続く', 'このまんがの続きが早く読みたい。', 'I want to read the continuation of this manga soon.'),
    ('続ける', 'もう3時間も会議を続けている。', 'We have been continuing the meeting for three hours already.'),
    ('続ける', '国へ帰っても日本語の勉強を続けてください。', 'Please continue studying Japanese even after you return to your country.'),
    ('続ける', '3回続けて遅刻して、先生に怒られた。', 'I was late three times in a row and got scolded by my teacher.'),
    ('繋がる', '本州と四国は橋でつながっている。', 'Honshu and Shikoku are connected by bridges.'),
    ('繋がる', 'この道は駅につながっている。', 'This road leads to the station.'),
    ('繋がる', '努力が合格につながった。', 'Hard work led to passing the exam.'),
    ('繋がる', '渋滞で車が1キロもつながっている。', 'Cars are lined up for a whole kilometer in the traffic jam.'),
    ('繋がる', 'やっと電話がつながった。', 'The phone call finally got through.'),
    ('繋ぐ', 'この橋は本州と四国をつないでいる。', 'This bridge connects Honshu and Shikoku.'),
    ('繋ぐ', 'パソコンにプリンターをつなぐ。', 'Connect a printer to the computer.'),
    ('繋ぐ', '恋人と手をつないで歩く。', 'Walk holding hands with one''s sweetheart.'),
    ('繋ぐ', 'もしもし、102号室をお願いします。はい、おつなぎします。', 'Hello, room 102, please. Certainly, I will put you through.'),
    ('繋げる', 'このチャンスをぜひ成功につなげたい。', 'I really want to turn this chance into success.')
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

-- Verification: L38 must contain 20 entries (20 verbs),
-- verb groups (8 Group 2 (Ichidan), 11 Group 1 (Godan), 1 Group 3 (Irregular)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  38 AS lesson_number,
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
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 38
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
  AND vb.lesson_number = 38
ORDER BY v.word;
