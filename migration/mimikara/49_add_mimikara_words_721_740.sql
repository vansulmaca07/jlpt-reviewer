-- ============================================================
-- 耳から覚える N3 - Words 721-740
-- Lesson L37 = words 721-740: 20 verbs.
-- 過ぎる is also a Soumatome word; this upsert sets its verb type and group and keeps the Soumatome link.
-- 信じる is also a Soumatome word; this upsert sets its verb type and group and keeps the Soumatome link.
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
    ('通す', 'とおす', 'to let through; to pass through; to thread; to build (a railway); to show in (a guest); to push through (a proposal)', 'verb', 'Group 1 (Godan)'),
    ('越える', 'こえる', 'to cross (over); to go beyond; to exceed (超える for numbers or limits)', 'verb', 'Group 2 (Ichidan)'),
    ('過ぎる', 'すぎる', 'to pass (by); to go past; to elapse (time)', 'verb', 'Group 2 (Ichidan)'),
    ('過ごす', 'すごす', 'to spend (time); to pass (time)', 'verb', 'Group 1 (Godan)'),
    ('移る', 'うつる', 'to move; to relocate; to transfer; to be transmitted (illness)', 'verb', 'Group 1 (Godan)'),
    ('移す', 'うつす', 'to move; to transfer; to relocate; to give (an illness to someone)', 'verb', 'Group 1 (Godan)'),
    ('連れる', 'つれる', 'to take or bring (someone) along', 'verb', 'Group 2 (Ichidan)'),
    ('寄る', 'よる', 'to approach; to move closer; to lean to one side; to stop by', 'verb', 'Group 1 (Godan)'),
    ('寄せる', 'よせる', 'to bring near; to move (something) toward; to pull over', 'verb', 'Group 2 (Ichidan)'),
    ('与える', 'あたえる', 'to give; to provide; to award; to cause (damage or influence)', 'verb', 'Group 2 (Ichidan)'),
    ('得る', 'える', 'to obtain; to get; to gain', 'verb', 'Group 2 (Ichidan)'),
    ('向く', 'むく', 'to face; to turn toward; to be suited for', 'verb', 'Group 1 (Godan)'),
    ('向ける', 'むける', 'to turn (something) toward; to direct; to aim at; to target', 'verb', 'Group 2 (Ichidan)'),
    ('勧める', 'すすめる', 'to recommend; to advise; to encourage; to offer', 'verb', 'Group 2 (Ichidan)'),
    ('薦める', 'すすめる', 'to recommend (a person or thing); to suggest', 'verb', 'Group 2 (Ichidan)'),
    ('任せる', 'まかせる', 'to entrust; to leave (something) to (someone)', 'verb', 'Group 2 (Ichidan)'),
    ('守る', 'まもる', 'to keep (a rule or promise); to obey; to protect; to defend', 'verb', 'Group 1 (Godan)'),
    ('争う', 'あらそう', 'to quarrel; to argue; to compete; to fight over', 'verb', 'Group 1 (Godan)'),
    ('望む', 'のぞむ', 'to wish for; to desire; to hope', 'verb', 'Group 1 (Godan)'),
    ('信じる', 'しんじる', 'to believe; to trust; to have faith in (a religion)', 'verb', 'Group 2 (Ichidan)')
  ) AS data(word, reading, meaning, word_type, verb_group)
  ON CONFLICT (word) DO UPDATE
    SET reading = EXCLUDED.reading,
        meaning = EXCLUDED.meaning,
        word_type_id = EXCLUDED.word_type_id,
        verb_group = EXCLUDED.verb_group;

  INSERT INTO public.vocabulary_books (vocab_id, book_id, lesson_number)
  SELECT v.id, v_book_id, 37
  FROM public.vocabulary v
  WHERE v.word IN (
    '通す', '越える', '過ぎる', '過ごす', '移る',
    '移す', '連れる', '寄る', '寄せる', '与える',
    '得る', '向く', '向ける', '勧める', '薦める',
    '任せる', '守る', '争う', '望む', '信じる'
  )
  ON CONFLICT (vocab_id, book_id) DO UPDATE
    SET lesson_number = EXCLUDED.lesson_number;

  INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, examples.japanese_sentence, examples.english_translation
  FROM (VALUES
    ('通す', 'カーテンを通して光が部屋の中に入ってくる。', 'Light comes into the room through the curtains.'),
    ('通す', 'この布は、空気は通すが水は通さない。', 'This cloth lets air through but not water.'),
    ('通す', '針に糸を通す。', 'Thread a needle.'),
    ('通す', 'すみません、ちょっと通してください。', 'Excuse me, please let me through.'),
    ('通す', '客を応接室に通す。', 'Show a guest into the reception room.'),
    ('通す', 'この提案を会議で通したい。', 'I want to get this proposal approved at the meeting.'),
    ('越える', 'この山を越えると隣の県だ。', 'Once you cross this mountain, you are in the next prefecture.'),
    ('越える', '汽車は夜中に国境を越えた。', 'The train crossed the border in the middle of the night.'),
    ('越える', 'テストの平均点は80点を超えた。', 'The average test score exceeded 80 points.'),
    ('越える', '最高気温が30度を超える日を真夏日という。', 'A day when the high temperature exceeds 30 degrees is called a midsummer day.'),
    ('過ぎる', '列車は広島駅を過ぎた。', 'The train passed Hiroshima Station.'),
    ('過ぎる', 'デモ行進が過ぎて行った。', 'The demonstration march passed by.'),
    ('過ぎる', '約束の時間が過ぎても友だちは来なかった。', 'Even after the appointed time passed, my friend did not come.'),
    ('過ぎる', '東京に来てから10年が過ぎた。', 'Ten years have passed since I came to Tokyo.'),
    ('過ごす', '大学時代を東京で過ごした。', 'I spent my college years in Tokyo.'),
    ('過ごす', '日曜日は家でテレビを見て過ごすことが多い。', 'On Sundays, I often spend time at home watching TV.'),
    ('移る', '黒板の字が見えにくかったので、前の席に移った。', 'The writing on the blackboard was hard to see, so I moved to a seat in front.'),
    ('移る', '来月から営業部に移ることになった。', 'I will be transferred to the sales department next month.'),
    ('移る', '日本の首都は19世紀後半に京都から東京に移った。', 'Japan''s capital moved from Kyoto to Tokyo in the late 19th century.'),
    ('移る', 'かぜをひいた。たぶん、田中さんからうつったのだと思う。', 'I caught a cold. I think I probably caught it from Tanaka.'),
    ('移す', '本社を大阪から東京に移した。', 'We moved the head office from Osaka to Tokyo.'),
    ('移す', '母をもっと設備のいい病院に移したい。', 'I want to transfer my mother to a better-equipped hospital.'),
    ('移す', '田中さんにかぜをうつされてしまった。', 'Tanaka gave me a cold.'),
    ('連れる', '子どもを動物園へ連れて行った。', 'I took my child to the zoo.'),
    ('連れる', '犬を連れて散歩する。', 'Go for a walk with the dog.'),
    ('連れる', 'あした娘が恋人を家に連れて来ることになっている。', 'My daughter is going to bring her boyfriend home tomorrow.'),
    ('寄る', '窓のそばに寄って外を見た。', 'I went over to the window and looked outside.'),
    ('寄る', 'ポスターが左に寄っていますから、直してください。', 'The poster is leaning to the left, so please straighten it.'),
    ('寄る', '会社からの帰りに、雑誌を買いに本屋へ寄った。', 'On my way home from work, I stopped by a bookstore to buy a magazine.'),
    ('寄せる', '地震のときは、車を道の左側に寄せて止めなければならない。', 'During an earthquake, you must pull your car over to the left side of the road and stop.'),
    ('与える', '成績のよい学生に奨学金を与える。', 'Award scholarships to students with good grades.'),
    ('与える', '犬にえさを与える。', 'Feed the dog.'),
    ('与える', '影響を与える。', 'Have an influence.'),
    ('得る', '情報を得る。', 'Obtain information.'),
    ('得る', '会議では、司会者の許可を得てからでなければ発言してはいけない。', 'At meetings, you must not speak without first getting permission from the chair.'),
    ('向く', '私の部屋は、東南を向いている。', 'My room faces southeast.'),
    ('向く', 'こちらを向いてください。', 'Please look this way.'),
    ('向く', '彼女は子どもが好きだから、幼稚園の先生に向いている。', 'She likes children, so she is suited to being a kindergarten teacher.'),
    ('向く', '新しいゲームは、子どもよりも大人に向いている。', 'The new game is better suited for adults than children.'),
    ('向ける', '顔を右に向ける。', 'Turn one''s face to the right.'),
    ('向ける', '世界に向けてニュースが報道される。', 'The news is broadcast to the world.'),
    ('向ける', 'オリンピックに向けて練習をする。', 'Practice for the Olympics.'),
    ('向ける', '化粧品会社が、女子高生に向けてリップクリームを発売した。', 'A cosmetics company released a lip balm aimed at high school girls.'),
    ('勧める', 'ダイエットしている友人に、いっしょにウォーキングをしようと勧めた。', 'I suggested to my dieting friend that we go walking together.'),
    ('勧める', '親の勧めで公務員になった。', 'I became a civil servant on my parents'' advice.'),
    ('勧める', '客にお茶を勧めた。', 'I offered the guest some tea.'),
    ('薦める', '先生にすすめられた本を買った。', 'I bought the book my teacher recommended.'),
    ('薦める', '議長にはだれがいいですか。山田さんをすすめます。', 'Who would be good as chair? I recommend Yamada.'),
    ('薦める', 'おすすめの店があったら教えてください。', 'Please tell me if there is a shop you recommend.'),
    ('任せる', '責任の重い仕事を新人に任せてみた。', 'I tried entrusting a job with heavy responsibility to a newcomer.'),
    ('任せる', 'パーティーの司会、よろしく頼むよ。任せてください。', 'I am counting on you to host the party. Leave it to me.'),
    ('守る', '法律を守る。', 'Obey the law.'),
    ('守る', '順番を守って並んでください。', 'Please wait your turn in line.'),
    ('守る', '環境を守る。', 'Protect the environment.'),
    ('守る', '子どもを危険から守る。', 'Protect children from danger.'),
    ('争う', 'あの兄弟はいつも小さなことで争っている。', 'Those brothers are always fighting over small things.'),
    ('争う', '山田選手と高橋選手がトップを争っている。', 'Yamada and Takahashi are competing for first place.'),
    ('望む', '卒業後は、教師になることを望んでいる。', 'After graduation, I hope to become a teacher.'),
    ('望む', '望んでいたものが手に入った。', 'I got what I had wished for.'),
    ('望む', '世界が平和になることを望む。', 'I hope for world peace.'),
    ('信じる', 'きのう、ゆうれいを見たよ。うそ！　信じられない！', 'I saw a ghost yesterday. No way! I cannot believe it!'),
    ('信じる', 'がんばれば成功すると信じている。', 'I believe that if I work hard, I will succeed.'),
    ('信じる', '友人を信じてお金を預けた。', 'I trusted my friend and left my money with him.'),
    ('信じる', '私は仏教を信じています。', 'I believe in Buddhism.')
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

-- Verification: L37 must contain 20 entries (20 verbs),
-- verb groups (9 Group 1 (Godan), 11 Group 2 (Ichidan)), and an example for every entry.
-- An empty lesson reports CHECK.
SELECT
  b.book_name,
  37 AS lesson_number,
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
LEFT JOIN public.vocabulary_books vb ON vb.book_id = b.id AND vb.lesson_number = 37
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
  AND vb.lesson_number = 37
ORDER BY v.word;
