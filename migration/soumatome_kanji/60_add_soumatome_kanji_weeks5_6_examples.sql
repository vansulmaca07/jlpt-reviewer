-- Run 57_add_soumatome_kanji_weeks1_6.sql first.
-- Original N5-N3 practice for every distinct (word, reading) in source weeks 5-6.
-- 239 source rows become 236 distinct pairs across 235 exact word keys.
-- Source keys, including markers, are preserved; markers are attached naturally in examples.
-- Reading annotations distinguish formal 昨日（さくじつ） from casual 昨日（きのう）.
-- Repeated identical pairs share one example, including the two senses of 改める;
-- its example practices changing a habit, not the separate inspection sense.
-- Rerun safe: matching (vocab_id, Japanese) examples and their existing translations
-- are reused unchanged, even if their English wording differs from this migration.
-- No definitions, existing examples, book links, shared words, or SRS records are updated.

BEGIN;

CREATE TEMP TABLE kanji_examples_w5_6 (
  word TEXT NOT NULL,
  source_reading TEXT NOT NULL,
  japanese_sentence TEXT NOT NULL,
  english_translation TEXT NOT NULL,
  PRIMARY KEY (word, source_reading)
) ON COMMIT DROP;

INSERT INTO kanji_examples_w5_6
  (word, source_reading, japanese_sentence, english_translation)
VALUES
  -- Week 5, day 1.
  ('お礼', 'おれい', '引っ越しを手伝ってくれた友達に、お礼の手紙を書いた。', 'I wrote a thank-you letter to the friend who helped me move.'),
  ('伺う', 'うかがう', '明日の午後、先生のお宅に伺ってもよろしいでしょうか。', 'May I visit your home tomorrow afternoon, Professor?'),
  ('遅刻', 'ちこく', '遅刻をしないように、目覚まし時計を二つ用意した。', 'I set two alarm clocks so that I would not be late.'),
  ('遅い', 'おそい', 'このパソコンは動きが遅いので、写真を開くのにも時間がかかる。', 'This computer is slow, so even opening a photo takes time.'),
  ('遅れる', 'おくれる', 'バスが十分ほど遅れるそうなので、駅まで歩くことにした。', 'I heard the bus would be about ten minutes late, so I decided to walk to the station.'),
  ('失礼（な）', 'しつれい（な）', '人が話している途中で笑うのは、失礼なことだと思う。', 'I think it is rude to laugh while someone is speaking.'),
  ('失礼する', 'しつれいする', '次の授業の準備があるので、今日はこれで失礼します。', 'I have to prepare for my next class, so I will be leaving now.'),
  ('失敗', 'しっぱい', '料理の失敗をノートに書いて、次は同じ間違いをしないようにした。', 'I wrote down my cooking mistakes so that I would not make the same ones next time.'),
  ('汗', 'あせ', '駅まで走ったら、汗でシャツがぬれてしまった。', 'After I ran to the station, my shirt was soaked with sweat.'),
  ('汗をかく', 'あせをかく', '暑い日に外で働いて汗をかいたので、すぐにシャワーを浴びた。', 'I sweated while working outside on a hot day, so I took a shower right away.'),
  ('残念（な）', 'ざんねん（な）', '残念なことに、楽しみにしていた試合は雨で中止になった。', 'Unfortunately, the game I had been looking forward to was canceled because of rain.'),
  ('記念', 'きねん', '卒業の記念に、クラスのみんなで桜の木を植えた。', 'Our whole class planted a cherry tree to commemorate our graduation.'),
  ('涙', 'なみだ', '母からの手紙を読んでいるうちに、涙で字が見えなくなった。', 'As I read the letter from my mother, tears made it impossible to see the words.'),
  ('涙を流す', 'なみだをながす', '妹は飼っていた犬が見つかって、うれしくて涙を流した。', 'My little sister shed tears of joy when the dog she had been keeping was found.'),
  ('笑う', 'わらう', '赤ちゃんは父が変な顔をするたびに、声を出して笑う。', 'The baby laughs out loud whenever my father makes a funny face.'),
  ('笑い', 'わらい', '弟の面白い話で、静かだった部屋が笑いでいっぱいになった。', 'My younger brother told a funny story, filling the quiet room with laughter.'),
  ('笑顔', 'えがお', '店員が笑顔で迎えてくれたので、初めての店でも安心した。', 'The staff welcomed me with a smile, so I felt at ease even though it was my first visit.'),
  -- Week 5, day 2.
  ('調子', 'ちょうし', '今日はのどの調子が悪くて、大きな声が出せない。', 'My throat is not in good shape today, so I cannot speak loudly.'),
  ('強調', 'きょうちょう', '先生は、答えよりも考え方が大切だと強調した。', 'The teacher emphasized that the way of thinking matters more than the answer.'),
  ('調べる', 'しらべる', '旅行に行く前に、その町のバスの時間を調べておこう。', 'Let us check the bus times in that town before going on the trip.'),
  ('調査', 'ちょうさ', '学校で朝ご飯についての調査をしたところ、毎日食べる人が多かった。', 'A survey at school about breakfast found that many people eat it every day.'),
  ('移動', 'いどう', '次の教室への移動に時間がかかるので、早めに片付けた。', 'Since moving to the next classroom takes time, I packed up early.'),
  ('移る', 'うつる', '来月から駅に近いアパートに移ることになった。', 'It has been arranged that I will move to an apartment near the station next month.'),
  ('移す', 'うつす', '雨が降りそうだったので、ベランダのいすを部屋の中に移した。', 'It looked like rain, so I moved the chair from the balcony into the room.'),
  ('困難（な）', 'こんなん（な）', '雪が深くて車で進むのが困難なため、駅から歩いた。', 'The snow was deep and driving was difficult, so I walked from the station.'),
  ('難問', 'なんもん', '最後の難問は、一人では解けなかったが、友達と考えたら解けた。', 'I could not solve the difficult final problem alone, but I solved it by thinking it through with a friend.'),
  ('難しい', 'むずかしい', 'この字は形が似ている字が多くて、覚えるのが難しい。', 'This character is difficult to memorize because many other characters look similar to it.'),
  ('簡単（な）', 'かんたん（な）', '忙しい朝でも作れるように、簡単なスープの作り方を教えてもらった。', 'I was taught how to make a simple soup so that I could prepare it even on busy mornings.'),
  ('単語', 'たんご', '新しい単語は、短い文の中で使うと覚えやすい。', 'New vocabulary words are easier to remember when you use them in short sentences.'),
  ('単位', 'たんい', 'この授業の単位を取るには、最後にレポートを出す必要がある。', 'To earn credit for this class, you need to submit a report at the end.'),
  ('感じる', 'かんじる', '窓を開けると、風が冷たく感じるようになった。', 'When I open the window, the breeze has started to feel cold.'),
  ('感動', 'かんどう', '子どもたちが最後まで歌いきった姿に感動した。', 'I was moved by the sight of the children singing all the way to the end.'),
  ('感想', 'かんそう', '映画を見た後で友達の感想を聞いたら、自分とは違っていて面白かった。', 'After the movie, I found it interesting to hear that my friend had a different impression from mine.'),
  ('予想', 'よそう', '予想より多くのお客さんが来たため、いすが足りなくなった。', 'More guests came than expected, so there were not enough chairs.'),
  -- Week 5, day 3.
  ('練習', 'れんしゅう', '人前で落ち着いて話せるように、鏡の前で練習している。', 'I practice in front of a mirror so that I can speak calmly in front of people.'),
  ('最近', 'さいきん', '最近、駅の近くにパン屋ができて、朝の楽しみが増えた。', 'A bakery opened near the station recently, giving me something else to look forward to in the morning.'),
  ('最初', 'さいしょ', '最初は箸を使えなかったが、今は豆もつかめる。', 'At first I could not use chopsticks, but now I can even pick up beans.'),
  ('最後', 'さいご', '最後まで話を聞いてから、質問してください。', 'Please listen to the end before asking questions.'),
  ('最も', 'もっとも', '一年の中で、この町に観光客が最も多く来るのは八月だ。', 'August is the month when the most tourists visit this town.'),
  ('適当（な）', 'てきとう（な）', '家族四人で泊まれる適当な宿が、駅の近くに見つかった。', 'We found a suitable inn near the station where our family of four could stay.'),
  ('快適（な）', 'かいてき（な）', '窓を開けて風を入れたら、部屋が快適になった。', 'After I opened the windows to let in a breeze, the room became comfortable.'),
  ('選挙', 'せんきょ', '初めて選挙に行く前に、町の問題について家族と話した。', 'Before voting in an election for the first time, I talked with my family about problems in our town.'),
  ('選手', 'せんしゅ', 'けがをしていた選手が、来週の試合から戻るそうだ。', 'I hear the injured player will return starting with next week''s game.'),
  ('選ぶ', 'えらぶ', '長く歩く旅行なので、見た目よりも軽さで靴を選んだ。', 'Since the trip involves a lot of walking, I chose shoes for their lightness rather than their appearance.'),
  ('違う', 'ちがう', 'このかばんは私のと色は同じだが、形が違う。', 'This bag is the same color as mine, but its shape is different.'),
  ('間違い', 'まちがい', '名前に間違いがないか、もう一度確かめてください。', 'Please check once more that there are no mistakes in the name.'),
  ('間違う', 'まちがう', '途中で道を間違ったが、近くの人が駅まで案内してくれた。', 'I took the wrong road on the way, but someone nearby guided me to the station.'),
  ('間違える', 'まちがえる', '弟の傘と自分の傘を間違えないように、持ち手に名前を書いた。', 'I wrote my name on the handle so I would not mix up my umbrella with my younger brother''s.'),
  ('直線', 'ちょくせん', '地図に駅と学校を結ぶ直線を引いて、距離を比べた。', 'I drew a straight line connecting the station and the school on the map and compared distances.'),
  ('直接', 'ちょくせつ', 'メールでは説明しにくいので、会って直接話すことにした。', 'It is hard to explain by email, so I decided to meet and talk in person.'),
  ('直る', 'なおる', '壊れた時計が直ったら、また毎日使うつもりだ。', 'Once my broken watch is repaired, I plan to use it every day again.'),
  ('直す', 'なおす', '父は古い自転車を直して、私に貸してくれた。', 'My father repaired an old bicycle and lent it to me.'),
  ('復習', 'ふくしゅう', '授業で習ったことを忘れないうちに、電車の中で復習した。', 'I reviewed what I had learned in class on the train before I forgot it.'),
  ('往復', 'おうふく', '学校まで自転車で往復すると、四十分ぐらいかかる。', 'A round trip to school by bicycle takes about forty minutes.'),
  ('回復', 'かいふく', '一週間休んだおかげで体力が回復し、散歩に出られるようになった。', 'Thanks to a week of rest, my strength returned and I became able to go out for walks.'),
  ('辞書', 'じしょ', '辞書で意味を調べても分からなかったので、先生に例を聞いた。', 'Even after looking up the meaning in a dictionary, I did not understand, so I asked the teacher for an example.'),
  ('辞める', 'やめる', '留学するために、三年間続けたアルバイトを辞めることにした。', 'I decided to quit the part-time job I had held for three years in order to study abroad.'),
  ('宿題', 'しゅくだい', '宿題を終えたところで、友達から遊びに来ないかと電話があった。', 'Just as I finished my homework, a friend called to ask if I wanted to come over.'),
  ('下宿', 'げしゅく', '大学の近くの下宿では、毎朝大家さんが朝ご飯を作ってくれる。', 'At my boarding house near the university, the landlady makes breakfast for us every morning.'),
  ('宿', 'やど', '山の宿に着くころには、外はすっかり暗くなっていた。', 'By the time we arrived at the inn in the mountains, it was completely dark outside.'),
  -- Week 5, day 4: formal and casual readings have separate contexts.
  ('昨日', 'さくじつ', '昨日（さくじつ）はお電話をいただき、ありがとうございました。', 'Thank you for calling yesterday.'),
  ('昨日', 'きのう', '昨日（きのう）、駅で高校の友達に会ったんだ。', 'Yesterday, I ran into a friend from high school at the station.'),
  ('昨夜', 'さくや', '昨夜は風の音が大きくて、なかなか眠れなかった。', 'The wind was so loud last night that I had trouble getting to sleep.'),
  ('昨年', 'さくねん', '昨年植えた木に、今年は初めて花が咲いた。', 'The tree we planted last year bloomed for the first time this year.'),
  ('○○君', '○○くん', '先生は「田中君、窓を閉めてくれるかな」と言った。', 'The teacher said, “Tanaka, could you close the window?”'),
  ('君', 'きみ', '君が作ったこの歌を、もう一度聞かせてほしい。', 'I would like you to let me hear this song you wrote once more.'),
  ('結構（な）', 'けっこう（な）', '結構なお庭ですね。季節ごとに違う花が楽しめそうです。', 'What a splendid garden. It looks as though you can enjoy different flowers each season.'),
  ('結局', 'けっきょく', 'どの店も満員で、結局家に帰って夕飯を作った。', 'Every restaurant was full, so in the end I went home and made dinner.'),
  ('結ぶ', 'むすぶ', '走っている途中でほどけないように、靴のひもをしっかり結んだ。', 'I tied my shoelaces firmly so that they would not come undone while I was running.'),
  ('いいえ、結構です', 'いいえ、けっこうです', '「お茶をもう一杯いかがですか」「いいえ、結構です。もう十分いただきました。」', '“Would you like another cup of tea?” “No, thank you. I have had plenty.”'),
  ('結婚', 'けっこん', '姉の結婚が決まって、家族みんなで写真を撮ることになった。', 'My older sister is getting married, and our whole family has arranged to have a photo taken.'),
  ('新婚旅行', 'しんこんりょこう', '二人とも海が好きなので、新婚旅行は沖縄に行くそうだ。', 'They both like the sea, so I hear they are going to Okinawa for their honeymoon.'),
  ('婚約', 'こんやく', '友達から婚約の知らせが届いたので、すぐにお祝いの電話をした。', 'I received news of my friend''s engagement, so I immediately called to congratulate them.'),
  ('祝日', 'しゅくじつ', '月曜日が祝日なので、今週末は三日続けて休める。', 'Monday is a public holiday, so I can have three days off in a row this weekend.'),
  ('祝う', 'いわう', '祖母の八十歳の誕生日を祝うために、親戚が集まった。', 'Relatives gathered to celebrate my grandmother''s eightieth birthday.'),
  ('お祝い', 'おいわい', '入学のお祝いに、叔父から新しい時計をもらった。', 'My uncle gave me a new watch to celebrate my starting school.'),
  ('曲', 'きょく', 'ラジオから流れてきた曲を聞いて、故郷を思い出した。', 'Hearing a piece of music on the radio reminded me of my hometown.'),
  ('曲線', 'きょくせん', '子どもは紙に大きな曲線を描いて、海の波の絵を作った。', 'The child drew large curved lines on the paper to make a picture of ocean waves.'),
  ('曲がる', 'まがる', '次の角を右に曲がると、左側に図書館が見えるはずだ。', 'If you turn right at the next corner, you should see the library on your left.'),
  ('曲げる', 'まげる', '体操の先生に、ひざを少し曲げるように言われた。', 'The exercise instructor told me to bend my knees slightly.'),
  ('奥さん', 'おくさん', '隣の奥さんは、私が留守の間、花に水をやってくれた。', 'The wife next door watered my flowers while I was away.'),
  ('奥', 'おく', '店の奥に静かな席があったので、そこで本を読んだ。', 'There was a quiet seat at the back of the shop, so I read a book there.'),
  ('寝る', 'ねる', '明日は朝早く出るので、今夜は十時までに寝るつもりだ。', 'I am leaving early tomorrow morning, so I plan to go to bed by ten tonight.'),
  ('寝坊', 'ねぼう', '寝坊したせいで朝ご飯を食べる時間がなくなった。', 'Because I overslept, I had no time to eat breakfast.'),
  ('昼寝', 'ひるね', '昼休みに十五分だけ昼寝をしたら、午後は頭がすっきりした。', 'After a nap of just fifteen minutes during my lunch break, my head felt clear in the afternoon.'),
  -- Week 5, day 5.
  ('頭痛', 'ずつう', '頭痛が続いているので、今日は画面を見る時間を減らした。', 'My headache has not gone away, so I reduced my screen time today.'),
  ('腹痛', 'ふくつう', '授業中に腹痛がひどくなり、先生に言って保健室へ行った。', 'My stomachache got worse during class, so I told the teacher and went to the school nurse''s office.'),
  ('痛い', 'いたい', '転んだときに打ったひざがまだ痛いので、階段はゆっくり下りている。', 'The knee I hit when I fell still hurts, so I am going down the stairs slowly.'),
  ('熱', 'ねつ', '熱が下がったばかりなので、今日は家で休むことにした。', 'My fever has only just gone down, so I decided to rest at home today.'),
  ('熱心（な）', 'ねっしん（な）', '熱心な学生たちは、授業が終わっても先生に質問していた。', 'The enthusiastic students kept asking the teacher questions even after class ended.'),
  ('熱い', 'あつい', 'このスープはまだ熱いから、少し冷ましてから飲んでね。', 'This soup is still hot, so let it cool a little before you drink it.'),
  ('虫', 'むし', '窓を開けたままにしていたら、小さな虫が部屋に入ってきた。', 'I left the window open, and a small insect came into the room.'),
  ('歯科', 'しか', '駅前の歯科は土曜日も開いているので、予約を入れた。', 'The dental clinic in front of the station is open on Saturdays too, so I made an appointment.'),
  ('歯', 'は', '食事の後に歯を磨く習慣が、子どものころからついている。', 'I have had the habit of brushing my teeth after meals since childhood.'),
  ('歯医者', 'はいしゃ', '歯医者に痛む場所を伝えてから、口を大きく開けた。', 'I told the dentist where it hurt and then opened my mouth wide.'),
  ('虫歯', 'むしば', '虫歯が見つかったので、来週もう一度病院に行くことになった。', 'A cavity was found, so I have to go back to the clinic next week.'),
  ('政治', 'せいじ', '町の政治に関心を持つようになってから、ニュースをよく読む。', 'Since becoming interested in local politics, I have been reading the news often.'),
  ('治療', 'ちりょう', 'けがの治療が終わるまで、サッカーの練習を休んでいる。', 'I am taking a break from soccer practice until the treatment for my injury is finished.'),
  ('治る', 'なおる', '風邪が治るまでは、無理をせず早く寝るようにしている。', 'Until my cold gets better, I am trying not to overdo things and to go to bed early.'),
  ('治す', 'なおす', 'ひざのけがをしっかり治してから、また走りたい。', 'I want to get my knee injury fully healed before running again.'),
  ('汚い', 'きたない', '汚い靴のまま部屋に入らないで、玄関で脱いでください。', 'Please take your dirty shoes off at the entrance instead of wearing them into the room.'),
  ('汚れる', 'よごれる', '白いシャツが汚れないように、料理の前にエプロンを着けた。', 'I put on an apron before cooking so that my white shirt would not get dirty.'),
  ('並ぶ', 'ならぶ', '店が開く三十分前から、入口に人が並んでいた。', 'People were lining up at the entrance thirty minutes before the shop opened.'),
  ('並べる', 'ならべる', 'お客さんが来る前に、テーブルに人数分の皿を並べた。', 'Before the guests arrived, I set out a plate on the table for each person.'),
  ('歯並び', 'はならび', '娘の歯並びが気になって、歯医者で相談した。', 'I was concerned about the alignment of my daughter''s teeth, so I consulted a dentist.'),
  ('他の', 'ほかの', 'この靴は少し小さいので、他のサイズも試してみたい。', 'These shoes are a little small, so I would like to try another size too.'),
  ('その他', 'そのほか', '参加する人は、名前と電話番号を書いてください。その他の情報は必要ありません。', 'Participants should write their names and telephone numbers. No other information is needed.'),
  -- Week 5, day 6: 呼吸 appears twice in the source.
  ('身長', 'しんちょう', '一年で身長が五センチ伸びて、制服が短くなった。', 'I grew five centimeters in a year, and my uniform became too short.'),
  ('独身（の）', 'どくしん（の）', '独身の兄は、休日によく友達と旅行に出かける。', 'My unmarried older brother often goes on trips with friends on his days off.'),
  ('身分', 'みぶん', '昔は身分によって、着られる服が違ったそうだ。', 'I hear that in the past, the clothes people could wear differed according to their social status.'),
  ('刺身', 'さしみ', '港の近くの店で、新鮮な魚の刺身を食べた。', 'I ate sashimi made from fresh fish at a restaurant near the harbor.'),
  ('日本酒', 'にほんしゅ', 'この日本酒は、冷やして飲むとおいしいと店の人が教えてくれた。', 'The shopkeeper told me that this sake tastes good when served chilled.'),
  ('料理酒', 'りょうりしゅ', '魚を煮る前に、料理酒を少し用意しておいてください。', 'Please have a little cooking sake ready before simmering the fish.'),
  ('お酒', 'おさけ', '今日は車で来たので、お酒の代わりにお茶を頼んだ。', 'I came by car today, so I ordered tea instead of alcohol.'),
  ('酒屋', 'さかや', '駅前の酒屋で、父の誕生日に贈るお酒を選んだ。', 'I chose some alcohol to give my father for his birthday at the liquor store in front of the station.'),
  ('呼吸', 'こきゅう', '面接の前にゆっくり呼吸をすると、少し落ち着いた。', 'Breathing slowly before the interview helped me calm down a little.'),
  ('吸う', 'すう', '窓を開けて朝の空気を吸うと、目が覚めてきた。', 'Opening the window and breathing in the morning air helped me wake up.'),
  ('食欲', 'しょくよく', '暑さで食欲がなかったが、冷たいうどんなら食べられた。', 'The heat had taken away my appetite, but I could manage some cold udon noodles.'),
  ('意欲', 'いよく', '初めて日本語で買い物ができて、勉強への意欲が高まった。', 'Managing to shop in Japanese for the first time increased my motivation to study.'),
  ('欲しい', 'ほしい', '誕生日には何が欲しいかと聞かれて、新しい辞書と答えた。', 'When asked what I wanted for my birthday, I said a new dictionary.'),
  ('睡眠', 'すいみん', '試験前でも睡眠の時間を減らさないようにしている。', 'Even before exams, I try not to cut down on my sleeping hours.'),
  ('眠い', 'ねむい', '昨夜遅くまで本を読んでいたので、今朝はとても眠い。', 'I was reading until late last night, so I am very sleepy this morning.'),
  ('眠る', 'ねむる', '赤ちゃんがやっと眠ったので、静かに部屋を出た。', 'The baby finally fell asleep, so I quietly left the room.'),
  ('疲れる', 'つかれる', '一日中立っていたため、足が疲れてしまった。', 'My legs got tired because I had been standing all day.'),
  ('息', 'いき', '冷たい朝の空気の中で、吐く息が白く見えた。', 'In the cold morning air, my breath looked white as I breathed out.'),
  ('息切れ', 'いきぎれ', '階段を五階まで上がったら、息切れがして話せなかった。', 'After climbing the stairs to the fifth floor, I was too out of breath to speak.'),
  ('息子', 'むすこ', '息子が一人で学校へ行けるようになり、少し安心した。', 'My son became able to go to school on his own, which put me a little more at ease.'),
  ('呼ぶ', 'よぶ', '道に迷った子どもがいたので、近くの店の人を呼んだ。', 'There was a lost child, so I called someone from a nearby shop.'),
  -- Week 6, day 1.
  ('予報', 'よほう', '天気の予報では午後から雨になるそうなので、傘を持って出た。', 'The weather forecast said it would rain from the afternoon, so I took an umbrella.'),
  ('報告', 'ほうこく', '作業が終わったら、先生に結果を報告することになっている。', 'We are supposed to report the results to the teacher when the work is finished.'),
  ('晴れる', 'はれる', '明日晴れたら、洗った布団を外に干したい。', 'If it is sunny tomorrow, I want to hang the washed bedding outside to dry.'),
  ('晴れ', 'はれ', '旅行中は毎日晴れで、予定どおり山に登れた。', 'The weather was fine every day during our trip, so we were able to climb the mountain as planned.'),
  ('雲', 'くも', '山の上に黒い雲が見えてきたので、早めに帰ることにした。', 'Dark clouds began to appear above the mountain, so we decided to go home early.'),
  ('吹く', 'ふく', '強い風が吹くたびに、窓ががたがた鳴った。', 'The window rattled whenever a strong gust of wind blew.'),
  ('暖房', 'だんぼう', '暖房をつけたばかりなので、部屋はまだ寒い。', 'I have only just turned on the heating, so the room is still cold.'),
  ('暖かい', 'あたたかい', 'このコートは軽いのに暖かいので、冬の旅行に便利だ。', 'This coat is light yet warm, making it useful for winter trips.'),
  ('雪', 'ゆき', '朝起きると庭に雪が積もっていて、道が見えなくなっていた。', 'When I woke up, snow had piled up in the garden and the path was no longer visible.'),
  ('地震', 'じしん', '地震のときに慌てないように、家族で集合場所を決めた。', 'Our family chose a meeting place so that we would not panic during an earthquake.'),
  ('震度', 'しんど', 'この町では震度三の揺れだったと、ラジオで伝えていた。', 'The radio reported shaking of seismic intensity three in this town.'),
  ('電波', 'でんぱ', '山の中では携帯電話の電波が弱くて、電話ができなかった。', 'The mobile phone signal was weak in the mountains, so I could not make a call.'),
  ('波', 'なみ', '今日は波が高いので、海に入らずに砂浜で遊んだ。', 'The waves are high today, so we played on the sandy beach instead of going into the sea.'),
  ('津波', 'つなみ', '津波に備えて、海辺の町では高い場所へ逃げる練習をしている。', 'In preparation for a tsunami, the seaside town practices evacuating to higher ground.'),
  -- Week 6, day 2.
  ('要求', 'ようきゅう', '学生たちは図書館をもっと遅くまで開けてほしいという要求を出した。', 'The students submitted a request for the library to stay open later.'),
  ('求人', 'きゅうじん', '店の窓に求人の紙があったので、働く時間を聞いてみた。', 'There was a help-wanted sign in the shop window, so I asked about the working hours.'),
  ('請求書', 'せいきゅうしょ', '請求書に書かれた金額を確かめてから、お金を払った。', 'I checked the amount on the invoice before paying.'),
  ('求める', 'もとめる', '道が分からなくなったので、駅員に助けを求めた。', 'I lost my way, so I asked a station employee for help.'),
  ('募集', 'ぼしゅう', '公園を掃除するボランティアの募集を見て、申し込んだ。', 'I saw a call for volunteers to clean the park and signed up.'),
  ('職場', 'しょくば', '新しい職場では、昼休みにみんなで食事をすることが多い。', 'At my new workplace, we often eat together during the lunch break.'),
  ('職業', 'しょくぎょう', '子どもたちは、家族の職業について調べて発表した。', 'The children researched their family members'' occupations and gave presentations.'),
  ('転職', 'てんしょく', '通勤時間を短くしたくて、家の近くの会社への転職を考えている。', 'I want a shorter commute, so I am considering changing jobs to a company near my home.'),
  ('職員', 'しょくいん', '図書館の職員に聞いたところ、その本は二階にあるそうだ。', 'I asked a library staff member and was told that the book is on the second floor.'),
  ('美容院', 'びよういん', '髪を短くしようと思って、土曜日に美容院を予約した。', 'I decided to get my hair cut short, so I booked a hair salon appointment for Saturday.'),
  ('内容', 'ないよう', '会議の内容を忘れないように、ノートにまとめておいた。', 'I summarized the contents of the meeting in my notebook so that I would not forget them.'),
  ('技術', 'ぎじゅつ', 'この学校では、料理の技術を基本から学ぶことができる。', 'At this school, you can learn cooking techniques from the basics.'),
  ('技術者', 'ぎじゅつしゃ', '機械が動かなくなったので、技術者に見てもらうことになった。', 'The machine stopped working, so it was arranged for a technician to look at it.'),
  ('一般', 'いっぱん', 'この部屋は職員だけが使えるので、一般の人は入れません。', 'This room is for staff use only, so members of the public cannot enter.'),
  ('一般に', 'いっぱんに', '一般に、山の上は低い場所より気温が低い。', 'In general, the temperature is lower on a mountaintop than at lower elevations.'),
  ('事務', 'じむ', '午前中は事務の仕事をして、午後はお客さんの案内をしている。', 'I do office work in the morning and guide customers in the afternoon.'),
  ('公務員', 'こうむいん', '姉は市役所で働く公務員で、町の人の相談を聞いている。', 'My older sister is a civil servant at city hall, where she listens to local residents'' concerns.'),
  ('事務所', 'じむしょ', '書類を届けるために、駅の隣にある事務所へ行った。', 'I went to the office next to the station to deliver some documents.'),
  ('税務署', 'ぜいむしょ', '税金の書類の書き方が分からず、税務署に電話した。', 'I did not know how to fill out the tax documents, so I called the tax office.'),
  ('第１課', 'だいいっか', '第１課を復習してから、第２課の練習問題に進んだ。', 'I reviewed Lesson One before moving on to the exercises in Lesson Two.'),
  ('課長', 'かちょう', '課長に相談したら、明日は一時間早く帰ってもよいと言われた。', 'When I consulted my section chief, I was told I could leave an hour early tomorrow.'),
  -- Week 6, day 3.
  ('地球', 'ちきゅう', '地球の写真を見て、海がとても広いことに驚いた。', 'Looking at a photograph of the earth, I was surprised at how vast the oceans are.'),
  ('野球', 'やきゅう', '父と野球を見に行った日は、試合が長く続いて帰りが遅くなった。', 'On the day I went to watch baseball with my father, the game lasted a long time and we got home late.'),
  ('電球', 'でんきゅう', '廊下の電球が切れたので、新しいものに取り替えた。', 'The light bulb in the hallway burned out, so I replaced it with a new one.'),
  ('決して', 'けっして', 'この川は浅く見えても、決して一人では入らないでください。', 'Even if this river looks shallow, never enter it alone.'),
  ('決定', 'けってい', '旅行先の決定は、全員の希望を聞いてからにしよう。', 'Let us wait until we have heard everyone''s preferences before deciding on the travel destination.'),
  ('決める', 'きめる', '毎月使える金額を決めて、買い物の前に確認している。', 'I set an amount I can spend each month and check it before shopping.'),
  ('決まる', 'きまる', '引っ越しの日が決まったら、すぐに知らせてください。', 'Please let me know as soon as the moving date is decided.'),
  ('優勝', 'ゆうしょう', '私たちのチームは初めて優勝し、みんなで喜び合った。', 'Our team won the championship for the first time, and we all celebrated together.'),
  ('決勝', 'けっしょう', '決勝に進めるのは二チームだけなので、次の試合は特に大切だ。', 'Only two teams can advance to the final, so the next game is especially important.'),
  ('勝つ', 'かつ', '一度も勝ったことのない相手に、今日は初めて勝てた。', 'Today I finally beat an opponent I had never beaten before.'),
  ('1対2', 'いちたいに', '前半は1対2で負けていたが、後半に二点取って勝った。', 'We were losing one to two in the first half, but scored twice in the second half and won.'),
  ('反対', 'はんたい', '駅は川の反対側にあるので、この橋を渡ろう。', 'The station is on the opposite side of the river, so let us cross this bridge.'),
  ('流れる', 'ながれる', '公園の中を流れる小さな川には、魚がたくさんいる。', 'There are many fish in the small river flowing through the park.'),
  ('流す', 'ながす', '使い終わった筆は、水を流しながら丁寧に洗った。', 'I carefully washed the brush under running water after using it.'),
  ('勝負', 'しょうぶ', 'この勝負に負けたほうが、夕飯を作ることになっている。', 'We have agreed that whoever loses this match will cook dinner.'),
  ('負ける', 'まける', '試合に負けたが、最後まで頑張ったので後悔はしていない。', 'We lost the game, but I have no regrets because we did our best to the end.'),
  ('投手', 'とうしゅ', 'あの投手は、速い球だけでなく遅い球も上手に使う。', 'That pitcher makes good use of slow pitches as well as fast ones.'),
  ('投げる', 'なげる', '弟が取れるように、ボールを少し低く投げた。', 'I threw the ball a little low so that my younger brother could catch it.'),
  ('結果', 'けっか', '健康診断の結果が届いたので、家でゆっくり読んだ。', 'The results of my medical checkup arrived, so I read them at home at my leisure.'),
  ('果物', 'くだもの', '朝は時間がないので、皮をむかずに食べられる果物を選ぶ。', 'I have little time in the morning, so I choose fruit I can eat without peeling.'),
  -- Week 6, day 4.
  ('戦後', 'せんご', '祖父の写真を見ながら、戦後の町の様子について話を聞いた。', 'Looking at my grandfather''s photographs, I listened to stories about what the town was like after the war.'),
  ('戦争', 'せんそう', '戦争で学校に通えなかった人の話を、授業で読んだ。', 'In class, we read the story of someone who could not attend school because of war.'),
  ('戦う', 'たたかう', '次の試合では、去年優勝したチームと戦うことになった。', 'It has been decided that we will play against last year''s championship team in the next game.'),
  ('経験', 'けいけん', '外国で暮らした経験が、今の仕事に役立っている。', 'My experience living abroad is useful in my current job.'),
  ('経営', 'けいえい', '叔母は小さな喫茶店を経営していて、毎朝自分でケーキを焼く。', 'My aunt runs a small cafe and bakes the cakes herself every morning.'),
  ('経済', 'けいざい', '町の経済について知るために、店の人たちに話を聞いた。', 'To learn about the town''s economy, I spoke with local shopkeepers.'),
  ('済む', 'すむ', '用事が早く済んだので、帰りに図書館へ寄ることができた。', 'My errand was finished early, so I was able to stop at the library on the way home.'),
  ('成長', 'せいちょう', '子どもの成長に合わせて、自転車のいすの高さを変えた。', 'I adjusted the height of the bicycle seat as my child grew.'),
  ('完成', 'かんせい', '半年かけて作った本棚が、ようやく完成した。', 'The bookshelf I spent six months making is finally complete.'),
  ('貿易', 'ぼうえき', '貿易についての授業で、外国との物の売り買いを学んだ。', 'In a class about trade, we learned about buying and selling goods with other countries.'),
  ('易しい', 'やさしい', 'この本は易しい日本語で書かれているので、一人でも読める。', 'This book is written in easy Japanese, so I can read it on my own.'),
  ('輸出', 'ゆしゅつ', 'この町で作られた自転車は、外国にも輸出されている。', 'Bicycles made in this town are also exported to other countries.'),
  ('輸入', 'ゆにゅう', 'この店では、外国から輸入したチーズを売っている。', 'This shop sells cheese imported from abroad.'),
  ('輸送', 'ゆそう', '大きな家具の輸送には大きなトラックが必要だと言われた。', 'I was told that transporting large furniture requires a large truck.'),
  ('相談', 'そうだん', '一人で決めずに、まず家族に相談してみようと思う。', 'Rather than deciding on my own, I think I will talk it over with my family first.'),
  ('首相', 'しゅしょう', '首相が外国を訪問したニュースを、朝のテレビで見た。', 'I saw news of the prime minister''s visit to another country on television this morning.'),
  ('相手', 'あいて', 'テニスの相手がまだ来ていないので、一人で準備運動をしている。', 'My tennis opponent has not arrived yet, so I am warming up on my own.'),
  -- Week 6, day 5.
  ('文化', 'ぶんか', '留学生と一緒に料理を作りながら、お互いの国の文化について話した。', 'While cooking with an international student, we talked about the cultures of our countries.'),
  ('○○化', '○○か', '町の国際化が進み、店でもいろいろな国の言葉を聞くようになった。', 'As the town has become more international, I have started hearing various languages in the shops too.'),
  ('化学', 'かがく', '化学の授業で、水に塩を入れる実験をした。', 'In chemistry class, we did an experiment adding salt to water.'),
  ('化粧', 'けしょう', '急いで出かけたので、今朝は化粧をする時間がなかった。', 'I left in a hurry, so I had no time to put on makeup this morning.'),
  ('比べる', 'くらべる', '去年の写真と比べると、庭の木がずいぶん大きくなっている。', 'Compared with last year''s photograph, the tree in the garden has grown considerably.'),
  ('原料', 'げんりょう', 'この工場では、牛乳を原料にしてチーズを作っている。', 'This factory makes cheese using milk as its raw material.'),
  ('原因', 'げんいん', '電車が止まった原因は、線路に木が倒れたことだった。', 'The train stopped because a tree had fallen onto the tracks.'),
  ('国際（の）', 'こくさい（の）', '朝は国際ニュースを見て、外国で何が起きているか調べている。', 'In the morning, I watch international news to find out what is happening abroad.'),
  ('交際', 'こうさい', '二人は三年間交際していて、来春結婚することになった。', 'The couple have been dating for three years and have decided to marry next spring.'),
  ('会議', 'かいぎ', '会議が始まる前に、人数分の資料を机に置いた。', 'Before the meeting started, I placed a copy of the materials on the desks for each person.'),
  ('議員', 'ぎいん', '町の議員が学校を訪れ、生徒たちの質問に答えた。', 'A town council member visited the school and answered the students'' questions.'),
  ('生活', 'せいかつ', '一人で生活するようになって、家事の大変さが分かった。', 'After I started living on my own, I realized how hard housework is.'),
  ('活動', 'かつどう', '地域の活動に参加したおかげで、近所に知り合いが増えた。', 'Thanks to taking part in community activities, I got to know more people in my neighborhood.'),
  ('大変（な）', 'たいへん（な）', '祖母の家が火事になったと聞いて、大変なことが起きたと思った。', 'When I heard that there had been a fire at my grandmother''s house, I thought something terrible had happened.'),
  ('変化', 'へんか', '毎日同じ場所で写真を撮ると、木の葉の色の変化がよく分かる。', 'Taking a photograph in the same place every day makes it easy to see the changes in the color of the leaves.'),
  ('変わる', 'かわる', '駅の名前が変わったので、古い地図では見つからなかった。', 'The station''s name had changed, so I could not find it on the old map.'),
  ('変える', 'かえる', '朝の時間を増やすために、寝る時間を一時間早く変えた。', 'To have more time in the morning, I moved my bedtime an hour earlier.'),
  -- Week 6, day 6: 政治 is covered above; identical 改める pairs are deduplicated.
  ('政治家', 'せいじか', 'その政治家は、子どものころこの町の学校に通っていたそうだ。', 'I hear that politician attended school in this town as a child.'),
  ('政府', 'せいふ', '政府は、子どもがいる家庭を助ける新しい計画を発表した。', 'The government announced a new plan to help families with children.'),
  ('都道府県', 'とどうふけん', '日本の都道府県の名前を、地図を見ながら少しずつ覚えている。', 'I am gradually learning the names of Japan''s prefectures by looking at a map.'),
  ('改正', 'かいせい', '交通のルールの改正について、学校で説明を受けた。', 'We received an explanation at school about an amendment to the traffic rules.'),
  ('改札口', 'かいさつぐち', '切符が見つからず、改札口の前でかばんの中を探した。', 'I could not find my ticket, so I searched my bag in front of the ticket gate.'),
  ('改める', 'あらためる', '夜遅くに食べる習慣を改めてから、朝ご飯がおいしくなった。', 'Since changing my habit of eating late at night, I have enjoyed breakfast more.'),
  ('否定', 'ひてい', '友達の意見をすぐに否定せず、まず理由を聞くようにしている。', 'I try to ask my friends for their reasons first instead of immediately rejecting their opinions.'),
  ('否定的（な）', 'ひていてき（な）', '最初は旅行の計画に否定的だった父も、写真を見て行きたくなった。', 'My father was initially negative about the travel plan, but after seeing the photos, he wanted to go too.'),
  ('目的', 'もくてき', '今回日本へ来た目的は、料理を勉強することです。', 'The purpose of my visit to Japan this time is to study cooking.'),
  ('国際的（な）', 'こくさいてき（な）', 'この町では毎年、外国からも選手が集まる国際的な大会が開かれる。', 'Every year, this town holds an international competition that attracts athletes from abroad as well.'),
  ('個人的（な）', 'こじんてき（な）', 'これは個人的な意見ですが、会議は午前中のほうがよいと思います。', 'This is my personal opinion, but I think the morning would be better for the meeting.'),
  ('実際に', 'じっさいに', '写真では小さく見えたが、実際に行ってみると大きな建物だった。', 'It looked small in the photograph, but when I actually went there, it was a large building.'),
  ('実は', 'じつは', '平気そうに見えるかもしれませんが、実はとても緊張しています。', 'I may look calm, but the truth is that I am very nervous.'),
  ('実験', 'じっけん', '実験を始める前に、使う道具とやり方を確認した。', 'Before starting the experiment, we checked the equipment and how to carry it out.'),
  ('欠点', 'けってん', 'この部屋は家賃が安いが、駅から遠いという欠点がある。', 'This room has a low rent, but its drawback is that it is far from the station.'),
  ('欠席', 'けっせき', '熱があるため、今日の授業を欠席することを先生に伝えた。', 'I told the teacher I would be absent from class today because I had a fever.'),
  ('欠ける', 'かける', '茶碗のふちが少し欠けているので、別のものを使ってください。', 'The rim of the rice bowl is slightly chipped, so please use another one.'),
  ('専門', 'せんもん', '私の専門は歴史ですが、大学では外国語も勉強しています。', 'My specialty is history, but I also study foreign languages at university.'),
  ('専門家', 'せんもんか', '古い家を買う前に、建物の専門家に状態を調べてもらった。', 'Before buying the old house, I had a building expert examine its condition.');

DO $$
DECLARE
  v_book_count BIGINT;
  v_book_id INTEGER;
  v_missing_words BIGINT;
  v_missing_memberships BIGINT;
BEGIN
  SELECT COUNT(*) INTO v_book_count
  FROM public.books
  WHERE book_name = 'Soumatome N3 Kanji';

  IF v_book_count <> 1 THEN
    RAISE EXCEPTION 'Weeks 5-6 examples require exactly one Soumatome N3 Kanji book; found %. Run migration 57 first.', v_book_count;
  END IF;

  SELECT id INTO STRICT v_book_id
  FROM public.books
  WHERE book_name = 'Soumatome N3 Kanji';

  SELECT COUNT(*) INTO v_missing_words
  FROM kanji_examples_w5_6 s
  WHERE NOT EXISTS (
    SELECT 1 FROM public.vocabulary v WHERE v.word = s.word
  );

  SELECT COUNT(*) INTO v_missing_memberships
  FROM kanji_examples_w5_6 s
  WHERE EXISTS (
    SELECT 1 FROM public.vocabulary v WHERE v.word = s.word
  )
  AND NOT EXISTS (
    SELECT 1
    FROM public.vocabulary v
    JOIN public.vocabulary_books vb ON vb.vocab_id = v.id
    WHERE v.word = s.word AND vb.book_id = v_book_id
  );

  -- Repeated words may belong to earlier lessons; membership alone is required.
  IF v_missing_words <> 0 OR v_missing_memberships <> 0 THEN
    RAISE EXCEPTION 'Weeks 5-6 preflight failed: % source pairs lack vocabulary; % source pairs lack Soumatome N3 Kanji membership. Run migration 57 first.',
      v_missing_words, v_missing_memberships;
  END IF;
END $$;

INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
SELECT v.id, s.japanese_sentence, s.english_translation
FROM kanji_examples_w5_6 s
JOIN public.vocabulary v ON v.word = s.word
WHERE NOT EXISTS (
  SELECT 1
  FROM public.example_sentences existing
  WHERE existing.vocab_id = v.id
    AND existing.japanese_sentence = s.japanese_sentence
);

DO $$
DECLARE
  v_missing_examples BIGINT;
BEGIN
  -- Match the skip key exactly: existing English translations remain untouched.
  SELECT COUNT(*) INTO v_missing_examples
  FROM kanji_examples_w5_6 s
  WHERE NOT EXISTS (
    SELECT 1
    FROM public.vocabulary v
    JOIN public.example_sentences es ON es.vocab_id = v.id
    WHERE v.word = s.word
      AND es.japanese_sentence = s.japanese_sentence
  );

  IF v_missing_examples <> 0 THEN
    RAISE EXCEPTION 'Weeks 5-6 postflight failed: % source pairs lack their Japanese example.', v_missing_examples;
  END IF;
END $$;

COMMIT;
