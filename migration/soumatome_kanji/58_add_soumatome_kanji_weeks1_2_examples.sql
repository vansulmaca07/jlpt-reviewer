-- ============================================================
-- Soumatome N3 Kanji - Weeks 1-2 original practice examples.
-- Run 57_add_soumatome_kanji_weeks1_6.sql first.
-- N5-N3 supporting vocabulary/grammar, with N3-level practice contexts.
-- One example per distinct source (word, reading); source keys stay exact.
-- Shared vocabulary definitions, GOI/mimikara book links, and SRS are preserved.
-- Safe to re-run: identical vocabulary/Japanese pairs are skipped.
-- Matching existing sentences and their translations are reused unchanged,
-- even when their English wording differs from the translation supplied here.
-- ============================================================

BEGIN;

CREATE TEMP TABLE kanji_examples_w1_2 (
  word TEXT NOT NULL,
  source_reading TEXT NOT NULL,
  japanese_sentence TEXT NOT NULL,
  english_translation TEXT NOT NULL,
  PRIMARY KEY (word, source_reading)
) ON COMMIT DROP;

INSERT INTO kanji_examples_w1_2
  (word, source_reading, japanese_sentence, english_translation)
VALUES
  ('駐車', 'ちゅうしゃ', '店の前に駐車するとバスが通れなくなるので、車を移してください。', 'Please move your car, because parking in front of the shop prevents buses from getting through.'),
  ('駐車場', 'ちゅうしゃじょう', '新しい駐車場ができたおかげで、病院へ車で通いやすくなった。', 'Thanks to the new parking lot, it has become easier to drive to the hospital.'),
  ('無い', 'ない', '財布が無いことに気づいて、さっき入った店に戻った。', 'I noticed that my wallet was missing and went back to the shop I had just visited.'),
  ('無料', 'むりょう', '日曜日は入場が無料になるので、家族で行くつもりだ。', 'Admission is free on Sundays, so I plan to go with my family.'),
  ('無理', 'むり', '熱があるのに山に登るなんて、無理をしないほうがいい。', 'You should not push yourself by doing something like climbing a mountain when you have a fever.'),
  ('無休', 'むきゅう', '駅前の薬局は年中無休なので、祝日でも薬を買える。', 'The pharmacy in front of the station is open every day of the year, so you can buy medicine even on public holidays.'),
  ('満員', 'まんいん', '雨の日はバスが満員になりやすいので、いつもより早く家を出る。', 'Buses tend to be packed on rainy days, so I leave home earlier than usual.'),
  ('満車', 'まんしゃ', '入口に満車と書いてあったため、別の駐車場を探した。', 'The entrance sign said the parking lot was full, so I looked for another one.'),
  ('不満', 'ふまん', '説明もなく予定が変わったことに、みんな不満を持っている。', 'Everyone is unhappy that the schedule changed without any explanation.'),
  ('向こう', 'むこう', '橋の向こうに見える白い建物が、今日泊まるホテルのはずだ。', 'The white building visible on the other side of the bridge should be the hotel where we are staying tonight.'),
  ('向かう', 'むかう', '駅へ向かう途中で雨が降り始めたので、店で傘を買った。', 'It started raining on my way to the station, so I bought an umbrella at a shop.'),
  ('～向き', '～むき', 'このコースは初心者向きだが、歩きやすい靴を用意したほうがいい。', 'This route is suitable for beginners, but you should bring comfortable walking shoes.'),
  ('方向', 'ほうこう', '地図を逆に持っていたせいで、反対の方向に歩いてしまった。', 'I ended up walking in the opposite direction because I was holding the map upside down.'),
  ('禁止', 'きんし', '動物を守るために、この池で魚を釣ることは禁止されている。', 'Fishing in this pond is prohibited in order to protect the animals.'),
  ('関する', 'かんする', 'ごみの出し方に関する説明を読んでから、袋を買いに行った。', 'After reading the instructions about how to put out the trash, I went to buy bags.'),
  ('関心', 'かんしん', '弟は料理に関心を持つようになり、週末には夕食を作ってくれる。', 'My younger brother has developed an interest in cooking and makes dinner for us on weekends.'),
  ('係', 'かかり', '落とした切符が届いていないか、改札の係に聞いてみた。', 'I asked the person at the ticket gate whether someone had handed in the ticket I dropped.'),
  ('関係', 'かんけい', 'この二つの出来事には関係があるようだが、まだ理由は分からない。', 'These two events seem to be connected, but I do not yet know why.'),
  ('断る', 'ことわる', '先に約束があったので、残念だが食事の誘いを断った。', 'I already had plans, so I regrettably turned down the invitation to a meal.'),
  ('断水', 'だんすい', '明日は朝から断水するそうなので、今夜のうちに水を用意しておく。', 'I hear the water supply will be cut off from tomorrow morning, so I will prepare some water tonight.'),
  ('無断', 'むだん', '友達の写真でも、無断でインターネットに載せてはいけない。', 'Even if it is a photo of a friend, you must not post it online without permission.'),
  ('横', 'よこ', '祖母が転ばないように、横を歩きながら手を貸した。', 'I walked beside my grandmother and gave her a hand so that she would not fall.'),
  ('横断歩道', 'おうだんほどう', '横断歩道の前で待っていたら、車が止まってくれた。', 'When I was waiting in front of the pedestrian crossing, a car stopped for me.'),
  ('横断', 'おうだん', 'この広い道路を横断するには、向こうの信号まで行く必要がある。', 'To cross this wide road, you need to go to the traffic light over there.'),
  ('押す', 'おす', 'ドアを何度押しても開かなかったが、引いたらすぐに開いた。', 'The door would not open no matter how many times I pushed it, but it opened immediately when I pulled it.'),
  ('押さえる', 'おさえる', '風で紙が飛ばないように、角を指で押さえていてください。', 'Please hold down the corner with your finger so that the paper does not blow away.'),
  ('押し入れ', 'おしいれ', '客が来ることになったので、押し入れから布団を出した。', 'We are expecting a guest, so I took a futon out of the closet.'),
  ('入学式', 'にゅうがくしき', '娘の入学式に出るために、仕事を一日休むことにした。', 'I decided to take a day off work to attend my daughter''s school entrance ceremony.'),
  ('押しボタン式', 'おしボタンしき', '押しボタン式の信号だと気づかず、しばらく待ってしまった。', 'I waited for a while without realizing that the traffic light was push-button operated.'),
  ('数式', 'すうしき', '先生が黒板に書いた数式を見ても、どう計算すればいいか分からなかった。', 'Even after looking at the formula the teacher wrote on the blackboard, I did not know how to do the calculation.'),
  ('信じる', 'しんじる', '自分で見たわけではないので、その話をすぐに信じることはできない。', 'I did not see it myself, so I cannot believe the story right away.'),
  ('信用', 'しんよう', '約束を何度も破ると、友達の信用を失ってしまう。', 'If you repeatedly break promises, you will lose your friends'' trust.'),
  ('自信', 'じしん', '毎日声に出して練習したら、人前で話す自信がついてきた。', 'After practicing aloud every day, I have started gaining confidence in speaking in front of people.'),
  ('送信', 'そうしん', '写真が多すぎたせいか、メールの送信に時間がかかっている。', 'Perhaps because there are too many photos, the email is taking a long time to send.'),
  ('～号車', '～ごうしゃ', '友達は五号車に乗っているはずなので、次の駅で会いに行く。', 'My friend should be in car number five, so I will go and see her at the next station.'),
  ('信号', 'しんごう', '信号が青に変わっても、左右を見てから渡るようにしている。', 'Even when the traffic light turns green, I make a point of looking both ways before crossing.'),
  ('確かめる', 'たしかめる', '旅行に出る前に、パスポートの名前が正しいか確かめた。', 'Before leaving on my trip, I checked that the name on my passport was correct.'),
  ('確か', 'たしか', '誰が忘れたのかは分からないが、この傘が私のではないことは確かだ。', 'I do not know who left it behind, but it is certain that this umbrella is not mine.'),
  ('正確', 'せいかく', '正確な時間を知りたくて、駅の時計と腕時計を比べた。', 'I compared my watch with the station clock because I wanted to know the exact time.'),
  ('認める', 'みとめる', '自分の間違いを認めて、もう一度やり直したいと伝えた。', 'I admitted my mistake and said that I wanted to try again.'),
  ('確認', 'かくにん', '出発前に窓が全部閉まっているか確認しておこう。', 'Let us check that all the windows are closed before leaving.'),
  ('飛ぶ', 'とぶ', 'けがをしていた鳥が、やっと空を飛べるようになった。', 'The bird that was injured has finally become able to fly again.'),
  ('飛行機', 'ひこうき', '飛行機に乗るのは初めてだったので、窓からずっと外を見ていた。', 'It was my first time on an airplane, so I kept looking out the window.'),
  ('飛行場', 'ひこうじょう', '町の小さな飛行場では、週末に飛行機を見ることができる。', 'At the small airfield in town, you can see airplanes on weekends.'),
  ('非常に', 'ひじょうに', 'この道は夜になると非常に暗いので、一人では歩かないほうがいい。', 'This road gets extremely dark at night, so you should not walk along it alone.'),
  ('非常', 'ひじょう', '非常の場合に備えて、家族で集まる場所を決めてある。', 'We have decided on a place for the family to meet in case of an emergency.'),
  ('非常口', 'ひじょうぐち', '映画が始まる前に、非常口がどこにあるか見ておいた。', 'Before the movie started, I checked where the emergency exits were.'),
  ('正常', 'せいじょう', '修理が終わり、エアコンは正常に動くようになった。', 'The repairs are finished, and the air conditioner now works normally.'),
  ('日常', 'にちじょう', '留学してから、日常の買い物でも日本語を使うようになった。', 'Since going abroad to study, I have started using Japanese even for everyday shopping.'),
  ('～階', '～かい', '教室が六階に変わったことを知らず、二階で待っていた。', 'I was waiting on the second floor, not knowing that the classroom had moved to the sixth floor.'),
  ('階段', 'かいだん', '運動不足を防ぐため、会社では階段を使うことにしている。', 'To avoid getting too little exercise, I make it a rule to use the stairs at work.'),
  ('箱', 'はこ', '引っ越しの荷物が分かるように、箱に中身を書いておいた。', 'I wrote the contents on the boxes so that I could identify my belongings when moving.'),
  ('ごみ箱', 'ごみばこ', 'ごみ箱がいっぱいになっていたので、新しい袋に取り替えた。', 'The trash bin was full, so I replaced the bag with a new one.'),
  ('危ない', 'あぶない', 'ぬれた床は滑って危ないから、走らないでください。', 'The wet floor is slippery and dangerous, so please do not run.'),
  ('危険', 'きけん', '川の水が増えているので、近づくと危険だと放送している。', 'An announcement is warning that it is dangerous to approach the river because the water level is rising.'),
  ('捨てる', 'すてる', 'まだ使える物を捨てるのはもったいないので、欲しい人にあげた。', 'It would be a waste to throw away things that can still be used, so I gave them to someone who wanted them.'),
  ('～番線', '～ばんせん', '案内を聞いたところ、次の電車は二番線に来るそうだ。', 'According to the announcement I heard, the next train will arrive at platform two.'),
  ('線', 'せん', 'はさみで切りやすいように、紙に太い線を引いた。', 'I drew a thick line on the paper to make it easier to cut with scissors.'),
  ('画面', 'がめん', '画面が小さくて読みにくかったので、文字を大きくした。', 'The screen was small and hard to read, so I made the text larger.'),
  ('全面', 'ぜんめん', '窓の全面に紙を貼ったら、外から中が見えなくなった。', 'After I covered the entire surface of the window with paper, people could no longer see inside from outside.'),
  ('～方面', '～ほうめん', '大阪方面へ行くバスに乗るつもりが、反対のバス停に並んでいた。', 'I meant to take a bus toward Osaka, but I was lining up at the stop for the opposite direction.'),
  ('普通', 'ふつう', '特別な道具がなくても、普通の鍋でこの料理は作れる。', 'You can make this dish in an ordinary pot without any special equipment.'),
  ('各国', 'かっこく', '各国から来た学生が、自分の国の正月について話してくれた。', 'Students from various countries told us about New Year celebrations in their own countries.'),
  ('各駅', 'かくえき', '各駅に止まる電車なら、目的の駅を通り過ぎる心配はない。', 'With a train that stops at every station, there is no need to worry about it passing your destination without stopping.'),
  ('各自', 'かくじ', '昼食は各自で用意することになったので、私は弁当を持っていく。', 'We have agreed that everyone will prepare their own lunch, so I will bring a packed lunch.'),
  ('次', 'つぎ', '次のバスまで三十分もあるので、近くの店で待つことにした。', 'There are still thirty minutes until the next bus, so I decided to wait at a nearby shop.'),
  ('次回', 'じかい', '今日は時間が足りなかったので、続きは次回話し合うことになった。', 'We did not have enough time today, so we decided to discuss the rest next time.'),
  ('目次', 'もくじ', '全部読まなくても、目次を見れば必要なページが探せるはずだ。', 'You should be able to find the page you need by looking at the table of contents without reading everything.'),
  ('快速', 'かいそく', '快速に乗り換えたおかげで、約束の時間に間に合った。', 'Thanks to changing to a rapid train, I made it in time for my appointment.'),
  ('速い', 'はやい', '姉は歩くのが速いので、一緒にいると少し疲れる。', 'My older sister walks fast, so being with her makes me a little tired.'),
  ('速度', 'そくど', '雨で前が見えにくくなったため、車の速度を落とした。', 'I reduced the speed of the car because the rain made it hard to see ahead.'),
  ('高速道路', 'こうそくどうろ', '高速道路が混んでいなければ、二時間で着くはずだ。', 'We should arrive in two hours if the expressway is not congested.'),
  ('過去', 'かこ', '過去の失敗を思い出して、今回は早めに準備を始めた。', 'Remembering a past failure, I started preparing early this time.'),
  ('過ぎる', 'すぎる', '話に夢中になっているうちに、降りる駅を過ぎてしまった。', 'While I was absorbed in conversation, I went past the station where I was supposed to get off.'),
  ('通過', 'つうか', '次の列車はこの駅を通過するので、黄色い線の内側で待とう。', 'The next train will pass through this station without stopping, so let us wait behind the yellow line.'),
  ('鉄道', 'てつどう', '雪で鉄道が止まったため、今日は家で仕事をすることになった。', 'The railway service stopped because of snow, so I will be working from home today.'),
  ('鉄', 'てつ', '鉄でできたこの橋は、古いのに今も毎日使われている。', 'This bridge made of iron is old, but it is still used every day.'),
  ('地下鉄', 'ちかてつ', '地下鉄なら道路が混んでいても、予定どおりに着けるだろう。', 'By subway, we can probably arrive on schedule even if the roads are congested.'),
  ('指', 'ゆび', '包丁で指を切ってしまい、料理を続けられなくなった。', 'I cut my finger with the kitchen knife and could no longer continue cooking.'),
  ('指輪', 'ゆびわ', '母にもらった指輪をなくさないように、小さな箱に入れてある。', 'I keep the ring my mother gave me in a small box so that I do not lose it.'),
  ('指定', 'してい', 'ごみは市が指定した袋に入れて出すことになっている。', 'Trash must be put out in bags designated by the city.'),
  ('指定席', 'していせき', '祖父が長く立たずに済むように、指定席を予約しておいた。', 'I reserved a seat so that my grandfather would not have to stand for a long time.'),
  ('安定', 'あんてい', 'この机は足の長さが違うため、安定していない。', 'This desk is not stable because its legs are different lengths.'),
  ('定休日', 'ていきゅうび', '店まで行ったのに、定休日だったので何も買えなかった。', 'Even though I went all the way to the shop, it was its regular closing day, so I could not buy anything.'),
  ('席', 'せき', '後から来る友達のために、隣の席を空けておいた。', 'I kept the seat next to me free for a friend who was coming later.'),
  ('欠席', 'けっせき', '病気で授業を欠席したので、友達にノートを見せてもらった。', 'I missed class because I was sick, so I had a friend show me their notes.'),
  ('出席', 'しゅっせき', '明日の会議に出席できるかどうか、今日中に返事をください。', 'Please reply by the end of today about whether you can attend tomorrow''s meeting.'),
  ('自由', 'じゆう', '午後は自由に過ごしていいと言われたので、一人で町を歩いた。', 'We were told we could spend the afternoon as we liked, so I walked around town alone.'),
  ('自由席', 'じゆうせき', '自由席しか残っていなかったので、早めにホームに並んだ。', 'Only unreserved seats were left, so I lined up on the platform early.'),
  ('理由', 'りゆう', '急に仕事を辞めた理由を聞いたが、彼は何も話してくれなかった。', 'I asked why he had suddenly quit his job, but he would not tell me anything.'),
  ('～番', '～ばん', '受付でもらった十二番の札を持って、名前を呼ばれるまで待った。', 'Holding the number twelve ticket I received at reception, I waited until my name was called.'),
  ('番号', 'ばんごう', '電話番号を変えたばかりなので、まだ覚えていない。', 'I have only just changed my phone number, so I have not memorized it yet.'),
  ('窓', 'まど', '料理のにおいが部屋に残らないように、窓を少し開けた。', 'I opened the window a little so that the smell of cooking would not linger in the room.'),
  ('窓口', 'まどぐち', '切符の買い方が分からず、窓口で駅員に説明してもらった。', 'I did not know how to buy a ticket, so I had a station employee explain at the ticket counter.'),
  ('両側', 'りょうがわ', '道の両側に桜が咲いていて、駅まで歩くのが楽しみだ。', 'Cherry blossoms are blooming on both sides of the road, so I look forward to walking to the station.'),
  ('窓側', 'まどがわ', '景色を見たかったので、窓側の席にしてもらった。', 'I wanted to see the scenery, so I asked for a window seat.'),
  ('右側', 'みぎがわ', 'この道は右側に歩道がないため、左側を歩いたほうがいい。', 'This road has no sidewalk on the right, so it is better to walk on the left.'),
  ('通路', 'つうろ', 'ほかの人が通れるように、通路に置いたかばんを足元に移した。', 'I moved the bag I had put in the aisle to my feet so that other people could get through.'),
  ('道路', 'どうろ', '道路の工事が終わってから、駅まで行く時間が短くなった。', 'Since the roadwork finished, it has taken less time to get to the station.'),
  ('線路', 'せんろ', '線路に物を落としても、自分で取りに降りてはいけない。', 'Even if you drop something onto the railway tracks, you must not climb down to retrieve it yourself.'),
  ('バス停', 'バスてい', 'バス停が移ったことを知らず、古い場所で待ち続けていた。', 'Not knowing that the bus stop had moved, I kept waiting at the old location.'),
  ('停車', 'ていしゃ', 'この列車は次の駅に十分間停車するので、飲み物を買いに行ける。', 'This train will stop at the next station for ten minutes, so we can go and buy drinks.'),
  ('整理', 'せいり', '机の上を整理したら、探していた書類が見つかった。', 'When I tidied up my desk, I found the documents I had been looking for.'),
  ('整理券', 'せいりけん', 'バスに乗るときに取った整理券は、降りるまでなくさないようにしよう。', 'Make sure you do not lose the numbered ticket you took when boarding the bus until you get off.'),
  ('乗車券', 'じょうしゃけん', '改札を出るときにも必要なので、乗車券は捨てずに持っていてください。', 'Please keep your train ticket rather than throwing it away, because you will also need it to exit the ticket gate.'),
  ('駐車券', 'ちゅうしゃけん', '買い物をした店で駐車券を見せたら、二時間分の料金が無料になった。', 'When I showed my parking ticket at the shop where I made a purchase, two hours of parking became free.'),
  ('回数券', 'かいすうけん', '何度もこのバスを使うなら、一回ずつ払うより回数券のほうが安い。', 'If you use this bus often, a booklet of tickets is cheaper than paying for each ride.'),
  ('現れる', 'あらわれる', '待ち合わせの時間を十分過ぎたころ、友達が走って現れた。', 'About ten minutes after our meeting time, my friend appeared, running toward me.'),
  ('表現', 'ひょうげん', '同じ気持ちでも、相手によって表現を変えたほうがいい場合がある。', 'Even when expressing the same feeling, sometimes it is better to change your wording depending on whom you are speaking to.'),
  ('現金', 'げんきん', 'この店ではカードが使えないので、現金を用意しておいてください。', 'Cards cannot be used at this shop, so please have cash ready.'),
  ('両親', 'りょうしん', '一人暮らしを始めてから、両親のありがたさが分かるようになった。', 'Since I started living alone, I have come to appreciate my parents.'),
  ('～両', '～りょう', '朝は八両だった電車が、昼には四両になっていた。', 'The train that had eight cars in the morning had four cars by midday.'),
  ('取り替える', 'とりかえる', '時計が止まったので電池を取り替えたが、まだ動かない。', 'I replaced the battery because the clock had stopped, but it still does not work.'),
  ('着替える', 'きがえる', '雨で服がぬれてしまったので、帰るとすぐに着替えた。', 'My clothes got wet in the rain, so I changed as soon as I got home.'),
  ('両替', 'りょうがえ', 'バスで一万円札は使えないため、乗る前に両替しておいた。', 'Since ten-thousand-yen notes cannot be used on the bus, I changed one into smaller money before boarding.'),
  ('優しい', 'やさしい', '失敗しても優しく教えてくれるので、この先生には質問しやすい。', 'This teacher explains things kindly even when I make mistakes, so I find it easy to ask questions.'),
  ('女優', 'じょゆう', 'あの女優が出ていると聞いて、普段は見ないドラマを見始めた。', 'Hearing that that actress was in it, I started watching a drama I would not normally watch.'),
  ('優先席', 'ゆうせんせき', '優先席の近くにお年寄りが立っていたので、席を譲った。', 'An elderly person was standing near the priority seats, so I offered them my seat.'),
  ('座る', 'すわる', '長い間歩いたので、公園のベンチに座って少し休んだ。', 'After walking for a long time, I sat on a park bench and rested for a while.'),
  ('正座', 'せいざ', '正座に慣れていないので、十分ほどで足がしびれてきた。', 'I am not used to sitting in the seiza position, so my legs began to go numb after about ten minutes.'),
  ('座席', 'ざせき', '荷物で座席をふさがないように、かばんをひざの上に置いた。', 'I put my bag on my lap so that my luggage would not take up a seat.'),
  ('降りる', 'おりる', '電車を降りたところで、車内に傘を忘れたことに気づいた。', 'Just after getting off the train, I realized that I had left my umbrella on board.'),
  ('以降', 'いこう', '午後六時以降は入口が変わるので、裏のドアを使ってください。', 'From six in the evening onward, the entrance changes, so please use the back door.'),
  ('降る', 'ふる', '今夜は雪が降るそうだから、洗濯物を中に入れておこう。', 'I hear it will snow tonight, so let us bring the laundry inside.'),
  ('降車口', 'こうしゃぐち', '降りる人の邪魔にならないように、降車口から少し離れて立った。', 'I stood a little away from the exit door so as not to block people getting off.'),
  ('準備', 'じゅんび', '旅行の準備をしているうちに、夜中になってしまった。', 'It became the middle of the night while I was getting ready for the trip.'),
  ('備える', 'そなえる', '地震に備えて、水と食べ物を家に置いてある。', 'I keep water and food at home to prepare for earthquakes.'),
  ('営業', 'えいぎょう', '台風が近づいているため、今日は午後三時で営業を終えるそうだ。', 'Because a typhoon is approaching, I hear they will close for business at three this afternoon.'),
  ('閉まる', 'しまる', '店が閉まるまでに、注文したケーキを取りに行かなければならない。', 'I have to pick up the cake I ordered before the shop closes.'),
  ('閉める', 'しめる', '外の音がうるさかったので、窓を閉めてから勉強を続けた。', 'It was noisy outside, so I closed the window before continuing to study.'),
  ('開閉', 'かいへい', 'ドアの開閉を何度も試して、安全に使えるか確かめた。', 'I tested opening and closing the door repeatedly to check whether it could be used safely.'),
  ('案', 'あん', '費用を減らすために、会場を学校に変える案が出た。', 'Someone proposed changing the venue to the school to reduce costs.'),
  ('案内', 'あんない', '初めて来た友達に町を案内するため、地図を用意した。', 'I prepared a map to show a friend around town on their first visit.'),
  ('内側', 'うちがわ', 'なくしたと思っていた鍵は、かばんの内側のポケットに入っていた。', 'The key I thought I had lost was in a pocket on the inside of my bag.'),
  ('以内', 'いない', '申し込んでから三日以内に、確認のメールが届くはずだ。', 'A confirmation email should arrive within three days of applying.'),
  ('国内', 'こくない', '今年の休みは短いので、海外ではなく国内を旅行するつもりだ。', 'My holiday is short this year, so I plan to travel within the country rather than abroad.'),
  ('家内', 'かない', '家内は今買い物に出ておりますので、戻りましたら電話させます。', 'My wife is out shopping now, so I will have her call you when she returns.'),
  ('予定', 'よてい', '雨で試合が中止になり、午後の予定がなくなってしまった。', 'The game was canceled because of rain, leaving me with no plans for the afternoon.'),
  ('予習', 'よしゅう', '予習をしておいたおかげで、今日の授業はよく分かった。', 'Thanks to studying ahead, I understood today''s lesson well.'),
  ('約～', 'やく～', '駅から宿までは約二十分かかるので、歩いて行くことにした。', 'It takes about twenty minutes from the station to the inn, so I decided to walk.'),
  ('予約', 'よやく', '週末は混むはずだから、今のうちにレストランの予約をしておこう。', 'It is bound to be busy on the weekend, so let us reserve a table at the restaurant now.'),
  ('煙', 'けむり', '台所から煙が出ていたので、火を止めて窓を開けた。', 'Smoke was coming from the kitchen, so I turned off the heat and opened the window.'),
  ('禁煙', 'きんえん', '父は禁煙を始めてから、食事がおいしくなったと言っている。', 'My father says that food tastes better since he stopped smoking.'),
  ('当たる', 'あたる', 'くじで旅行が当たったので、母と二人で温泉に行くことになった。', 'I won a trip in a lottery, so my mother and I will be going to a hot spring.'),
  ('当たり前', 'あたりまえ', '手伝ってもらうのが当たり前だと思わず、きちんとお礼を言おう。', 'Do not take receiving help for granted; make sure to say thank you.'),
  ('当〇〇', 'とう〇〇', '当店では食事を注文した方に、無料で飲み物をお出ししています。', 'At this shop, we serve a free drink to customers who order a meal.'),
  ('本当', 'ほんとう', 'うわさが本当かどうか知りたくて、本人に直接聞いた。', 'I wanted to know whether the rumor was true, so I asked the person concerned directly.'),
  ('安全', 'あんぜん', '子どもが安全に通えるように、学校までの道を一緒に歩いてみた。', 'I tried walking the route to school with my child so that they could get there safely.'),
  ('全席', 'ぜんせき', 'この劇場は全席から舞台がよく見えるように作られている。', 'This theater is designed so that the stage can be seen clearly from every seat.'),
  ('全部', 'ぜんぶ', '冷蔵庫の野菜を全部使って、大きな鍋でスープを作った。', 'I used all the vegetables in the refrigerator to make soup in a large pot.'),
  ('客', 'きゃく', '急に客が来ることになり、部屋を片付け始めた。', 'A guest was suddenly coming over, so I started tidying the room.'),
  ('お客様', 'おきゃくさま', 'お待ちのお客様に、あと十分ほどかかるとお伝えしました。', 'I told the waiting customers that it would take about another ten minutes.'),
  ('〇〇様', '〇〇さま', '受付で「田中様、お部屋の準備ができました」と呼ばれた。', 'At reception, they called out, “Mr. Tanaka, your room is ready.”'),
  ('様子', 'ようす', '弟の様子がいつもと違うので、何かあったのか聞いてみた。', 'My younger brother seemed different from usual, so I asked whether something had happened.'),
  ('理解', 'りかい', '図を見ながら説明を聞いたら、機械の仕組みが理解できた。', 'After listening to the explanation while looking at the diagram, I understood how the machine worked.'),
  ('解答', 'かいとう', '解答を見る前に、もう一度自分の答えを考えてみよう。', 'Before looking at the answer, let us think about our own answers once more.'),
  ('解説', 'かいせつ', '問題を解くだけでなく、間違えたところの解説も読むようにしている。', 'I make a point of not only doing the exercises but also reading the explanations for the parts I got wrong.'),
  ('分解', 'ぶんかい', '古い時計を分解してみたが、元に戻せなくなってしまった。', 'I tried taking apart an old clock, but then I could not put it back together.'),
  ('協力', 'きょうりょく', '近所の人たちが協力してくれたおかげで、祭りの準備が早く終わった。', 'Thanks to the neighbors working together with us, we finished preparing for the festival early.'),
  ('願う', 'ねがう', '遠くで暮らす友達の幸せを願って、手紙を書いた。', 'I wrote a letter wishing happiness to a friend who lives far away.'),
  ('観客', 'かんきゃく', '試合が終わると、観客は立ち上がって大きな拍手を送った。', 'When the match ended, the spectators stood up and applauded loudly.'),
  ('観光', 'かんこう', '仕事が早く終わったので、夕方まで町を観光することにした。', 'Work finished early, so I decided to go sightseeing around town until evening.'),
  ('動物園', 'どうぶつえん', '動物園へ行くたびに、子どもはキリンの前から動こうとしない。', 'Every time we go to the zoo, my child refuses to leave the giraffes.'),
  ('港', 'みなと', '船が出るまで時間があったので、港の近くで朝ご飯を食べた。', 'There was time before the boat left, so I had breakfast near the port.'),
  ('〇〇港', '〇〇こう', '横浜港に船が着くのを見ようと、朝早く家を出た。', 'I left home early in the morning to see the ship arrive at the Port of Yokohama.'),
  ('空港', 'くうこう', '空港に着いてから困らないように、乗る便を調べておいた。', 'I looked up my flight in advance so that I would not have any trouble after arriving at the airport.'),
  ('遊ぶ', 'あそぶ', '宿題が終わるまでは遊ばないと、弟と約束した。', 'I promised my younger brother that I would not play until I finished my homework.'),
  ('遊園地', 'ゆうえんち', '新しい遊園地ができたと聞いて、春休みに行くことにした。', 'I heard that a new amusement park had opened, so I decided to go during spring break.'),
  ('美しい', 'うつくしい', '山の上から見た朝日は、写真で見るよりずっと美しかった。', 'The sunrise I saw from the mountaintop was far more beautiful than in photographs.'),
  ('美人', 'びじん', '祖母の若いころの写真を見たら、とても美人で驚いた。', 'When I saw a photograph of my grandmother when she was young, I was surprised at how beautiful she was.'),
  ('美術館', 'びじゅつかん', '美術館では写真を撮れない場合があるので、先に確認した。', 'Photography is sometimes not allowed in art museums, so I checked in advance.'),
  ('技術', 'ぎじゅつ', 'この工場では、長年働いている人が若い人に技術を教えている。', 'At this factory, long-serving workers teach their skills to younger workers.'),
  ('美術', 'びじゅつ', '美術の授業で友達の顔を描いたら、本人によく似ていると言われた。', 'I drew my friend''s face in art class and was told it looked just like them.'),
  ('手術', 'しゅじゅつ', '手術を受けてから、前より楽に歩けるようになった。', 'Since having surgery, I have been able to walk more easily than before.'),
  ('神様', 'かみさま', '試合の朝、力を出せるように神様に祈った。', 'On the morning of the match, I prayed to God that I would be able to do my best.'),
  ('神経質', 'しんけいしつ', '兄は音に神経質で、時計の音がするだけでも眠れないそうだ。', 'My older brother is very sensitive to noise and says that even the sound of a clock keeps him awake.'),
  ('神社', 'じんじゃ', '正月に近所の神社へ行き、家族の健康を祈った。', 'At New Year, I went to the local shrine and prayed for my family''s health.'),
  ('お寺', 'おてら', '散歩の途中で古いお寺を見つけたので、少し中を見せてもらった。', 'I found an old Buddhist temple during my walk, so I was allowed to look around inside for a while.'),
  ('〇〇寺', '〇〇じ', '金閣寺を訪ねるのは初めてだったので、バスの運転手に降りる場所を聞いた。', 'It was my first visit to Kinkakuji Temple, so I asked the bus driver where to get off.'),
  ('市役所', 'しやくしょ', '引っ越したら何をすればいいか、市役所に電話で聞いてみた。', 'I called city hall to ask what I needed to do after moving.'),
  ('役に立つ', 'やくにたつ', '学生のころに習った料理が、一人暮らしで役に立っている。', 'The cooking I learned as a student is proving useful now that I live alone.'),
  ('役員', 'やくいん', '町内会の役員になったので、毎月の会議に出ることになった。', 'I became an officer of the neighborhood association, so I will be attending its monthly meetings.'),
  ('郵便', 'ゆうびん', '祖父はメールを使わないので、写真は郵便で送ることにした。', 'My grandfather does not use email, so I decided to send the photos by post.'),
  ('薬局', 'やっきょく', '病院でもらった紙を持って、隣の薬局へ薬を取りに行った。', 'I took the paper I received at the hospital to the pharmacy next door to collect my medicine.'),
  ('郵便局', 'ゆうびんきょく', '荷物を送ろうと郵便局に行ったら、窓口はもう閉まっていた。', 'When I went to the post office to send a package, the counter had already closed.'),
  ('交換', 'こうかん', 'サイズが合わなかったので、店で一つ大きい物と交換してもらった。', 'It did not fit, so I had the shop exchange it for one size larger.'),
  ('交通', 'こうつう', 'この町は交通が便利なので、車がなくても困らない。', 'Transportation is convenient in this town, so I have no trouble even without a car.'),
  ('交番', 'こうばん', '道に迷ったとき、交番で地図を見せながら説明してもらった。', 'When I got lost, someone at the police box explained the way while showing me a map.'),
  ('差', 'さ', '二つの商品の値段に大きな差がないので、軽いほうを選んだ。', 'There is not much difference in price between the two products, so I chose the lighter one.'),
  ('差し出す', 'さしだす', '受付で名前を呼ばれたので、用意していた書類を差し出した。', 'My name was called at reception, so I handed over the documents I had prepared.'),
  ('差出人', 'さしだしにん', '差出人の名前がなかったが、字を見て姉からの手紙だと分かった。', 'There was no sender''s name, but I recognized from the handwriting that the letter was from my older sister.'),
  ('点数', 'てんすう', '前の試験より点数が上がったので、勉強を続ける自信がついた。', 'My score improved compared with the previous test, giving me confidence to keep studying.'),
  ('交差点', 'こうさてん', '次の交差点を左に曲がると、右手に図書館が見えるはずだ。', 'If you turn left at the next intersection, you should see the library on your right.'),
  ('～点', '～てん', '合格には六十点必要なのに、今回は五十八点しか取れなかった。', 'I needed sixty points to pass, but this time I scored only fifty-eight.'),
  ('橋', 'はし', '橋の工事が終わるまで、隣の町を通って帰らなければならない。', 'Until the bridge repairs are finished, I have to go home through the neighboring town.'),
  ('歩道橋', 'ほどうきょう', '車の多い道を渡るために、少し遠回りして歩道橋を使った。', 'To cross the busy road, I took a small detour and used the pedestrian bridge.'),
  ('公園', 'こうえん', '公園で弁当を食べていたら、近所の子どもたちが遊びに来た。', 'While I was eating my packed lunch in the park, some neighborhood children came to play.'),
  ('受ける', 'うける', '医者から説明を受けてから、どの薬を飲むか決めた。', 'After receiving an explanation from the doctor, I decided which medicine to take.'),
  ('受験', 'じゅけん', '大学を受験するために、毎朝早く起きて勉強している。', 'I get up early every morning to study for university entrance examinations.'),
  ('受信', 'じゅしん', '電波が弱いせいか、山の中ではメールの受信ができなかった。', 'Perhaps because the signal was weak, I could not receive emails in the mountains.'),
  ('付ける', 'つける', '自分の傘が分かるように、持ち手に赤いリボンを付けた。', 'I attached a red ribbon to the handle so that I could recognize my umbrella.'),
  ('付く', 'つく', 'シャツに油が付いてしまい、洗ってもなかなか落ちない。', 'Oil got on my shirt, and it will not come off easily even when I wash it.'),
  ('片付ける', 'かたづける', '食べ終わった人から、自分の皿を片付けることになっている。', 'Everyone is expected to clear away their own plate when they finish eating.'),
  ('受付', 'うけつけ', '予約の時間より早く着いたので、受付で待っていていいか聞いた。', 'I arrived before my appointment time, so I asked at reception whether I could wait.'),
  ('外科', 'げか', '手を深く切って血が止まらなかったので、外科で診てもらった。', 'I cut my hand deeply and the bleeding would not stop, so I was examined in the surgery department.'),
  ('教科書', 'きょうかしょ', '教科書を忘れたことに気づき、隣の人に一緒に見せてもらった。', 'I realized I had forgotten my textbook, so I shared the one belonging to the person next to me.'),
  ('内科', 'ないか', 'せきが一週間も続いているため、明日は内科に行くつもりだ。', 'My cough has lasted a whole week, so I plan to visit the internal medicine department tomorrow.'),
  ('科学', 'かがく', '科学に興味を持ってから、身近な物の仕組みを調べるようになった。', 'Since becoming interested in science, I have started looking up how everyday things work.'),
  ('鼻', 'はな', '鼻が詰まっているせいで、料理のにおいがよく分からない。', 'Because my nose is blocked, I cannot smell the food very well.'),
  ('耳鼻科', 'じびか', '耳の痛みが治らないので、駅前の耳鼻科を予約した。', 'My earache is not getting better, so I made an appointment at the ear, nose, and throat clinic in front of the station.'),
  ('産婦人科', 'さんふじんか', '赤ちゃんができたかもしれないと思い、産婦人科で診てもらった。', 'I thought I might be pregnant, so I was examined at an obstetrics and gynecology clinic.'),
  ('婦人', 'ふじん', '電車で隣に座った婦人が、落とした手袋を拾ってくれた。', 'The woman sitting next to me on the train picked up the glove I dropped.'),
  ('主婦', 'しゅふ', '主婦になった姉は、家事の合間に家で英語を勉強している。', 'My older sister, who has become a homemaker, studies English at home between household chores.'),
  ('整形外科', 'せいけいげか', '転んでひざが痛くなったため、整形外科で骨に問題がないか調べてもらった。', 'My knee hurt after a fall, so I had it checked for bone problems at the orthopedics department.'),
  ('人形', 'にんぎょう', '娘が人形に服を着せている姿を見て、自分の子どものころを思い出した。', 'Seeing my daughter dress her doll reminded me of my own childhood.'),
  ('形式', 'けいしき', '申し込みの形式が変わったので、古い用紙は使えなくなった。', 'The application format has changed, so the old forms can no longer be used.'),
  ('図形', 'ずけい', '同じ図形を二つ並べると、別の形に見えるのが面白い。', 'It is interesting how placing two identical geometric figures side by side makes them look like a different shape.'),
  ('形', 'かたち', 'この箱は形が変わっているので、紙で包むのが難しい。', 'This box has an unusual shape, so it is difficult to wrap in paper.'),
  ('骨', 'ほね', '魚の骨が残らないように、子どもに出す前によく確かめた。', 'Before serving the fish to my child, I checked it carefully to make sure no bones remained.'),
  ('骨折', 'こっせつ', '足を骨折したため、しばらく自転車で通うことができなくなった。', 'I broke my leg, so I will not be able to commute by bicycle for a while.'),
  ('折る', 'おる', '手紙を三つに折ってから、封筒に入れた。', 'I folded the letter into thirds and then put it in an envelope.'),
  ('折れる', 'おれる', '風で傘の骨が折れてしまったので、駅までぬれて帰った。', 'A rib of my umbrella broke in the wind, so I got wet on my way back to the station.'),
  ('折り紙', 'おりがみ', '折り紙で鶴を作れるようになるまで、何度も動画を見た。', 'I watched the video many times until I could make a crane with origami.'),
  ('左折', 'させつ', 'ここでは左折できないので、次の交差点までまっすぐ進んでください。', 'You cannot turn left here, so please continue straight to the next intersection.'),
  ('右折', 'うせつ', '右折しようとしたところ、前から自転車が来たので止まった。', 'Just as I was about to turn right, a bicycle came toward me, so I stopped.'),
  ('困る', 'こまる', '鍵を家の中に忘れてしまい、部屋に入れなくて困っている。', 'I left my key inside the house and am in trouble because I cannot get into my room.'),
  ('消える', 'きえる', '急に電気が消えたので、携帯電話の明かりで出口を探した。', 'The lights suddenly went out, so I used the light from my phone to look for the exit.'),
  ('消す', 'けす', '料理の途中で電話が鳴ったので、まず火を消してから出た。', 'The phone rang while I was cooking, so I first turned off the heat and then answered it.'),
  ('消しゴム', 'けしゴム', '消しゴムで強くこすりすぎて、ノートの紙が破れてしまった。', 'I rubbed too hard with the eraser and tore the paper in my notebook.'),
  ('消防', 'しょうぼう', '消防の仕事に興味があり、近くの消防署で話を聞かせてもらった。', 'I am interested in firefighting work, so I was allowed to hear about it at a nearby fire station.'),
  ('防ぐ', 'ふせぐ', '自転車を盗まれるのを防ぐために、鍵を二つかけている。', 'I use two locks to prevent my bicycle from being stolen.'),
  ('予防', 'よぼう', 'かぜの予防のために、帰宅したらすぐ手を洗うようにしている。', 'To prevent colds, I make a point of washing my hands as soon as I get home.'),
  ('救う', 'すくう', '川でおぼれた子どもを救った人に、みんなが感謝していた。', 'Everyone was grateful to the person who saved the child who was drowning in the river.'),
  ('救急車', 'きゅうきゅうしゃ', '祖父が急に倒れたので、すぐに救急車を呼んだ。', 'My grandfather suddenly collapsed, so I called an ambulance right away.'),
  ('警官', 'けいかん', '道に迷って泣いていた子どもに、警官が優しく話しかけていた。', 'A police officer was speaking kindly to a child who was crying after getting lost.'),
  ('警察署', 'けいさつしょ', '財布を落としたので警察署に行ったら、もう届いていた。', 'I went to the police station because I had lost my wallet, and it had already been handed in.'),
  ('警察', 'けいさつ', '夜中に大きな音を聞いたため、何かあったのかと警察に連絡した。', 'I heard a loud noise in the middle of the night and contacted the police, thinking something might have happened.'),
  ('故障', 'こしょう', '洗濯機が故障したせいで、週末は近くの店で洗濯することになった。', 'Because my washing machine broke down, I will be doing my laundry at a nearby shop this weekend.'),
  ('事故', 'じこ', '駅へ行く途中で事故があったため、バスが三十分も遅れた。', 'There was an accident on the way to the station, so the bus was a full thirty minutes late.'),
  ('故〇〇', 'こ〇〇', '故山田先生が書いた本を読み返すと、授業中の声を思い出す。', 'When I reread the book written by the late Professor Yamada, I remember his voice in class.'),
  ('伝える', 'つたえる', '聞き間違いがないように、住所は口で伝えるだけでなく紙にも書いた。', 'To avoid any mishearing, I wrote down the address as well as giving it verbally.'),
  ('伝言', 'でんごん', '机の上に伝言があったおかげで、会議の場所が変わったと分かった。', 'Thanks to a message on my desk, I learned that the meeting location had changed.'),
  ('手伝う', 'てつだう', '一人では終わりそうになかったので、友達に引っ越しを手伝ってもらった。', 'It did not look as though I could finish on my own, so I had a friend help me move.');

DO $$
DECLARE
  v_book_count BIGINT;
  v_book_id public.books.id%TYPE;
  v_missing_count BIGINT;
BEGIN
  SELECT COUNT(*) INTO v_book_count
  FROM public.books
  WHERE book_name = 'Soumatome N3 Kanji';

  IF v_book_count <> 1 THEN
    RAISE EXCEPTION
      'Expected exactly one book named Soumatome N3 Kanji; found %. Run migration 57 first.',
      v_book_count;
  END IF;

  SELECT id INTO STRICT v_book_id
  FROM public.books
  WHERE book_name = 'Soumatome N3 Kanji';

  -- Repeated vocabulary can belong to any lesson in this book.
  SELECT COUNT(DISTINCT e.word) INTO v_missing_count
  FROM kanji_examples_w1_2 e
  WHERE NOT EXISTS (
    SELECT 1
    FROM public.vocabulary v
    JOIN public.vocabulary_books vb ON vb.vocab_id = v.id
    WHERE v.word = e.word AND vb.book_id = v_book_id
  );

  IF v_missing_count <> 0 THEN
    RAISE EXCEPTION
      'Soumatome N3 Kanji examples preflight failed: % source words lack vocabulary/book membership. Run migration 57 first.',
      v_missing_count;
  END IF;
END $$;

INSERT INTO public.example_sentences (vocab_id, japanese_sentence, english_translation)
SELECT v.id, e.japanese_sentence, e.english_translation
FROM kanji_examples_w1_2 e
JOIN public.vocabulary v ON v.word = e.word
WHERE NOT EXISTS (
  SELECT 1
  FROM public.example_sentences existing
  WHERE existing.vocab_id = v.id
    AND existing.japanese_sentence = e.japanese_sentence
);

-- Verify the same key used for skipping; existing English is never overwritten.
DO $$
DECLARE
  v_mismatch_count BIGINT;
BEGIN
  SELECT COUNT(*) INTO v_mismatch_count
  FROM kanji_examples_w1_2 e
  WHERE NOT EXISTS (
    SELECT 1
    FROM public.vocabulary v
    JOIN public.example_sentences existing ON existing.vocab_id = v.id
    WHERE v.word = e.word
      AND existing.japanese_sentence = e.japanese_sentence
  );

  IF v_mismatch_count <> 0 THEN
    RAISE EXCEPTION
      'Soumatome N3 Kanji examples verification failed: % source pairs lack a vocabulary/Japanese match.',
      v_mismatch_count;
  END IF;
END $$;

COMMIT;
