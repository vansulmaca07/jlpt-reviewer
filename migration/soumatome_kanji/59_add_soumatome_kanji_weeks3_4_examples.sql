-- Run 57_add_soumatome_kanji_weeks1_6.sql first.
-- Original practice sentences for every distinct (word, reading) in weeks 3-4.
-- Supporting vocabulary and grammar are intended for N5-N3 learners.
-- Source keys retain counters, placeholders and optional markers; sentences use
-- natural surface forms. 込む illustrates inward movement in 詰め込む.
-- Reading annotations distinguish the two source readings of 二十歳.
-- Re-run safe: matching (vocab_id, japanese_sentence) examples are reused,
-- including their existing English translations, even when wording differs.
-- No definitions, existing examples, book links or SRS data are changed.

BEGIN;

CREATE TEMP TABLE kanji_examples_w3_4 (
  word TEXT NOT NULL,
  source_reading TEXT NOT NULL,
  japanese_sentence TEXT NOT NULL,
  english_translation TEXT NOT NULL,
  PRIMARY KEY (word, source_reading)
) ON COMMIT DROP;

INSERT INTO kanji_examples_w3_4
  (word, source_reading, japanese_sentence, english_translation)
VALUES
  -- Week 3, day 1 (the repeated 必要 entry is included only once).
  ('必要', 'ひつよう', '海外で車を運転するには、どんな書類が必要ですか。', 'What documents do I need to drive abroad?'),
  ('要る', 'いる', '引っ越しに段ボールがまだ要るので、店でもらってくる。', 'We still need cardboard boxes for the move, so I will go get some from a shop.'),
  ('重要', 'じゅうよう', '重要なメールを間違って消さないように、別の場所に保存した。', 'I saved the important email in a separate location so I would not delete it by mistake.'),
  ('冷房', 'れいぼう', '電車の冷房が強すぎて、上着を着ても寒かった。', 'The air conditioning on the train was so strong that I was cold even with a jacket on.'),
  ('冷やす', 'ひやす', 'お客さんが来るまでに、ジュースを冷やしておこう。', 'Let us chill the juice before the guests arrive.'),
  ('冷める', 'さめる', '電話で話している間に、せっかくのスープが冷めてしまった。', 'The soup I had been looking forward to went cold while I was on the phone.'),
  ('冷たい', 'つめたい', '走った後に飲む冷たい水は、いつもよりおいしく感じる。', 'Cold water tastes better than usual after a run.'),
  ('冷える', 'ひえる', '夜になると足が冷えるので、厚い靴下をはいて寝ている。', 'My feet get cold at night, so I wear thick socks to bed.'),
  ('冷ます', 'さます', '子どもがやけどをしないように、おかゆを少し冷ましてから出した。', 'I let the rice porridge cool a little before serving it so the child would not get burned.'),
  ('冷蔵庫', 'れいぞうこ', '冷蔵庫にある物を確認してから買い物に行けば、買いすぎずに済む。', 'If you check what is in the refrigerator before shopping, you can avoid buying too much.'),
  ('冷凍庫', 'れいとうこ', '週末に作ったカレーを小さな容器に入れて、冷凍庫にしまった。', 'I put the curry I made over the weekend into small containers and stored them in the freezer.'),
  ('凍る', 'こおる', '朝、庭のバケツの水が凍っていて、冬が来たと感じた。', 'In the morning, the water in the bucket in the garden was frozen, and I felt that winter had arrived.'),
  ('金庫', 'きんこ', '店を閉める前に、その日の売り上げを金庫に入れることになっている。', 'We are supposed to put the money from the day''s sales in the safe before closing the shop.'),
  ('車庫', 'しゃこ', '車庫の前に自転車があると、車を出せなくなる。', 'If there is a bicycle in front of the garage, we cannot get the car out.'),
  ('召し上がる', 'めしあがる', '先生、お弁当を召し上がる前に、こちらで手をお洗いください。', 'Professor, please wash your hands here before eating your boxed lunch.'),
  ('保存する', 'ほぞんする', '会議で使う資料は、みんなが見られる場所に保存するようにしてください。', 'Please make sure to save the meeting materials somewhere everyone can view them.'),
  ('ご存じです', 'ごぞんじです', '田中さんの新しい連絡先をご存じですか。', 'Do you know Tanaka''s new contact details?'),
  ('存じません', 'ぞんじません', '申し訳ありませんが、担当の者がいつ戻るかは存じません。', 'I am sorry, but I do not know when the person in charge will return.'),
  ('必ず', 'かならず', '薬を飲む前に、袋に書いてある説明を必ず読んでください。', 'Be sure to read the instructions on the packet before taking the medicine.'),
  ('必死', 'ひっし', '終電に間に合うように必死に走ったが、駅に着くと電車は出た後だった。', 'I ran desperately to catch the last train, but it had already left when I reached the station.'),
  -- Week 3, day 2.
  ('費用', 'ひよう', '自分で壁を塗れば、部屋の修理にかかる費用を減らせそうだ。', 'It looks as though I can reduce the cost of repairing the room if I paint the walls myself.'),
  ('旅費', 'りょひ', '旅費をためるために、外で昼ご飯を食べる回数を減らしている。', 'I am eating lunch out less often to save up for travel expenses.'),
  ('消費者', 'しょうひしゃ', '消費者が安心して選べるように、食品の材料が袋に書かれている。', 'The ingredients are listed on food packages so consumers can choose with confidence.'),
  ('会費', 'かいひ', 'このサークルの会費には、体育館を借りるお金も含まれている。', 'The membership fee for this club also includes the cost of renting the gym.'),
  ('期間', 'きかん', '工事の期間中は、裏の入り口を使ってください。', 'Please use the rear entrance during the construction period.'),
  ('定期券', 'ていきけん', '定期券を家に忘れたことに、改札口の前で気がついた。', 'I realized in front of the ticket gate that I had left my commuter pass at home.'),
  ('長期', 'ちょうき', '長期の旅行に出る前に、新聞を止めてもらうことにした。', 'Before going on a long trip, I decided to have my newspaper delivery suspended.'),
  ('短期', 'たんき', '夏休みを利用して、短期の日本語コースに通う予定だ。', 'I plan to attend a short-term Japanese course during the summer vacation.'),
  ('期限', 'きげん', '申し込みの期限まであと三日あるので、家族と相談してから決めよう。', 'There are still three days until the application deadline, so I will decide after talking with my family.'),
  ('限る', 'かぎる', 'この部屋を使えるのは、予約した人に限るそうだ。', 'I hear that use of this room is restricted to people who have reserved it.'),
  ('限度', 'げんど', '一日に使える金額の限度を決めたら、無駄な買い物が減った。', 'Once I set a limit on how much I could spend each day, I made fewer unnecessary purchases.'),
  ('限定', 'げんてい', '週末限定のパンを買うために、開店前から並んだ。', 'I lined up before opening time to buy bread available only on weekends.'),
  ('〇〇製', '〇〇せい', '毎日使う物だから、少し高くても日本製のはさみを選んだ。', 'Since I use them every day, I chose scissors made in Japan even though they cost a little more.'),
  ('製品', 'せいひん', 'この製品は水に弱いので、台所では使わないでください。', 'This product is not water-resistant, so please do not use it in the kitchen.'),
  ('製造', 'せいぞう', '工場の見学では、お菓子の製造に使う機械を近くで見られた。', 'On the factory tour, we were able to see the machines used to make sweets up close.'),
  ('造る', 'つくる', 'この町では、昔から川のそばで船を造ってきた。', 'People in this town have built boats beside the river for generations.'),
  ('賞', 'しょう', '妹の絵が学校で賞をもらい、家族みんなでお祝いした。', 'My younger sister''s painting won an award at school, and the whole family celebrated.'),
  ('賞金', 'しょうきん', '大会の賞金で、新しいラケットを買うつもりだ。', 'I intend to buy a new racket with the prize money from the tournament.'),
  ('賞味期限', 'しょうみきげん', '贈り物のお菓子を選ぶときは、賞味期限も確認している。', 'When choosing sweets as a gift, I also check the best-before date.'),
  ('賞品', 'しょうひん', 'クイズ大会の賞品は、近所の本屋で使えるカードだった。', 'The prize in the quiz contest was a card that could be used at the local bookshop.'),
  ('方法', 'ほうほう', '駅員さんに、階段を使わずにホームへ行く方法を教えてもらった。', 'A station employee told me how to get to the platform without using the stairs.'),
  ('文法', 'ぶんぽう', '新しい文法を覚えるときは、自分の生活について短い文を作るようにしている。', 'When learning a new grammar pattern, I make a point of writing short sentences about my own life.'),
  ('温度', 'おんど', '赤ちゃんをお風呂に入れる前に、お湯の温度を確かめた。', 'I checked the water temperature before putting the baby in the bath.'),
  ('温かい', 'あたたかい', '雨で体が冷えていたので、温かいうどんを注文した。', 'I ordered warm udon noodles because I was chilled from the rain.'),
  ('気温', 'きおん', '明日は気温が下がるらしいので、コートを出しておいた。', 'It seems the temperature will fall tomorrow, so I got my coat out.'),
  ('常温', 'じょうおん', 'この飲み物は、開ける前なら常温で置いておける。', 'This drink can be kept at room temperature before it is opened.'),
  -- Week 3, day 3.
  ('販売', 'はんばい', '祭りのチケットの販売は、来週の月曜日に始まる予定だ。', 'Tickets for the festival are scheduled to go on sale next Monday.'),
  ('自動販売機', 'じどうはんばいき', '自動販売機に千円札を入れたのに、そのまま戻ってきた。', 'I put a thousand-yen note into the vending machine, but it came straight back out.'),
  ('飛行機', 'ひこうき', '飛行機に乗るのは初めてだったので、窓からずっと外を見ていた。', 'It was my first time on an airplane, so I kept looking out the window.'),
  ('機械', 'きかい', '変な音がしたら、すぐに機械を止めるように言われている。', 'We have been told to stop the machine immediately if it makes an unusual noise.'),
  ('機会', 'きかい', '日本語を話す機会を増やしたくて、町のサークルに入った。', 'I joined a local club because I wanted more opportunities to speak Japanese.'),
  ('増加', 'ぞうか', '駅を利用する人の増加に合わせて、朝の電車の本数が増えた。', 'More morning trains were added to match the increase in people using the station.'),
  ('増える', 'ふえる', '春になると、公園でお弁当を食べる人が増える。', 'When spring comes, more people eat boxed lunches in the park.'),
  ('増やす', 'ふやす', '運動する時間を増やすために、一駅手前で降りて歩いている。', 'I get off one station early and walk to increase the time I spend exercising.'),
  ('減少', 'げんしょう', '町の人口が減少しているため、小学校が一つになることになった。', 'Because the town''s population is decreasing, its elementary schools will be combined into one.'),
  ('減る', 'へる', '家で料理するようになってから、食事に使うお金が減った。', 'Since I started cooking at home, I have been spending less on meals.'),
  ('減らす', 'へらす', '健康のために、コーヒーに入れる砂糖を少しずつ減らしている。', 'For my health, I am gradually reducing the sugar I put in my coffee.'),
  ('量', 'りょう', 'この店の料理は量が多いので、二人で一皿を分けてもよさそうだ。', 'The portions at this restaurant are large, so it looks like two people could share one dish.'),
  ('数量', 'すうりょう', '注文した数量と届いた数が違っていたので、店に電話した。', 'I called the shop because the number of items delivered differed from the quantity I ordered.'),
  ('増量', 'ぞうりょう', 'ご飯の増量が無料だと聞いて、大盛りを頼んだ。', 'I heard there was no charge for extra rice, so I ordered a large serving.'),
  ('減量', 'げんりょう', '減量を始めてからも、朝ご飯はきちんと食べるようにしている。', 'Even since starting to lose weight, I make sure to eat a proper breakfast.'),
  ('氷', 'こおり', '氷が溶けると味が薄くなるので、紅茶は少し濃く入れた。', 'I made the tea a little stronger because melting ice would dilute it.'),
  ('返事', 'へんじ', '旅行に行けるかどうか、金曜日までに返事をもらえると助かる。', 'It would help if you could let me know by Friday whether you can go on the trip.'),
  ('返す', 'かえす', '借りた傘を返そうとしたら、友達はもう帰ったところだった。', 'When I tried to return the umbrella I had borrowed, my friend had just left.'),
  ('返却', 'へんきゃく', '図書館が閉まっていても、入り口の箱に本を返却できる。', 'Even when the library is closed, you can return books using the box at the entrance.'),
  ('お湯', 'おゆ', 'お湯が沸くまでの間に、カップを人数分並べた。', 'While waiting for the water to boil, I set out a cup for each person.'),
  -- Week 3, day 4: 表 has separate chart and front-side contexts.
  ('教材', 'きょうざい', '電車の中でも勉強できるように、CDの付いた教材を選んだ。', 'I chose study materials with a CD so I could study on the train too.'),
  ('材料', 'ざいりょう', '冷蔵庫に残っている材料だけで、夕食を作ってみた。', 'I tried making dinner using only the ingredients left in the refrigerator.'),
  ('卵', 'たまご', '卵をゆでている間に、サラダの野菜を切った。', 'I cut the vegetables for the salad while the eggs were boiling.'),
  ('卵焼き', 'たまごやき', '母に教わったとおりに作ったら、卵焼きがきれいにできた。', 'When I made it just as my mother had taught me, the Japanese omelet turned out nicely.'),
  ('牛乳', 'ぎゅうにゅう', '牛乳を買って帰るように頼まれたのに、忘れてしまった。', 'I was asked to buy milk on the way home, but I forgot.'),
  ('粉', 'こな', 'この薬は粉なので、水と一緒に飲んでください。', 'This medicine is a powder, so please take it with water.'),
  ('小麦粉', 'こむぎこ', '小麦粉が足りなかったので、パンを作る前に買いに行った。', 'I did not have enough wheat flour, so I went to buy some before making bread.'),
  ('袋', 'ふくろ', '雨で中の物がぬれないように、袋の口をしっかり閉じた。', 'I closed the bag tightly so the things inside would not get wet in the rain.'),
  ('ごみ袋', 'ごみぶくろ', 'ごみ袋が破れていたので、新しい袋に入れ直した。', 'The garbage bag was torn, so I put the rubbish into a new one.'),
  ('紙袋', 'かみぶくろ', 'ケーキの箱は横にしないで、紙袋に入れたまま運んでください。', 'Please carry the cake box in its paper bag without turning it on its side.'),
  ('手袋', 'てぶくろ', '雪で遊んだ後、ぬれた手袋をストーブの近くに干した。', 'After playing in the snow, I hung my wet gloves near the heater to dry.'),
  ('足袋', 'たび', '着物を着る日のために、白い足袋を用意しておいた。', 'I got white tabi socks ready for the day I would wear a kimono.'),
  ('混雑', 'こんざつ', '昼は混雑するため、十一時にレストランへ行った。', 'I went to the restaurant at eleven because it gets crowded at lunchtime.'),
  ('混ぜる', 'まぜる', '卵と牛乳をよく混ぜてから、フライパンに流し入れた。', 'I mixed the eggs and milk well before pouring them into the frying pan.'),
  ('焼く', 'やく', '魚を焼いているところなので、もう少し待ってください。', 'I am grilling the fish now, so please wait a little longer.'),
  ('焼ける', 'やける', 'パンが焼けるいいにおいで、朝早く目が覚めた。', 'The lovely smell of bread baking woke me early in the morning.'),
  ('表', 'ひょう', 'クラスで好きなスポーツを調べて、結果を表にまとめた。', 'We asked our classmates about their favorite sports and organized the results in a table.'),
  ('表面', 'ひょうめん', '机の表面に傷がつかないように、布を一枚敷いた。', 'I laid down a cloth to keep the surface of the desk from getting scratched.'),
  ('発表', 'はっぴょう', '来週の発表に向けて、家族の前で話す練習をした。', 'I practiced speaking in front of my family to prepare for next week''s presentation.'),
  ('代表', 'だいひょう', 'クラスの代表として、先生に旅行の予定を伝えた。', 'As the class representative, I told the teacher our travel plans.'),
  ('表', 'おもて', '封筒の表には住所を書き、裏には自分の名前を書いた。', 'I wrote the address on the front of the envelope and my own name on the back.'),
  ('表す', 'あらわす', 'うれしい気持ちを言葉で表すのが難しくて、何度もお礼を言った。', 'It was hard to express my happiness in words, so I thanked them over and over.'),
  ('裏', 'うら', '答えは紙の裏にあるので、問題を解くまでは見ないでください。', 'The answers are on the back of the paper, so please do not look until you have solved the questions.'),
  ('裏返す', 'うらがえす', '片面が焼けたら、肉を裏返してもう少し焼きます。', 'Once one side is cooked, turn the meat over and cook it a little longer.'),
  -- Week 3, day 5 (the repeated 留守 entry is included only once).
  ('留学', 'りゅうがく', '留学することになったので、住む場所を探し始めた。', 'Now that I am going to study abroad, I have started looking for a place to live.'),
  ('保留', 'ほりゅう', '店員さんは電話を保留にして、商品の数を調べに行った。', 'The shop assistant put the call on hold and went to check how many items were in stock.'),
  ('留守番', 'るすばん', '両親が買い物をしている間、弟と二人で留守番をした。', 'My younger brother and I stayed home while our parents went shopping.'),
  ('書留', 'かきとめ', '大切な書類なので、郵便局の窓口から書留で送った。', 'Since the documents were important, I sent them by registered mail from the post office counter.'),
  ('守備', 'しゅび', '弟のチームは守備が上手で、相手に一点も取られなかった。', 'My younger brother''s team played good defense and did not let the other team score a single point.'),
  ('守る', 'まもる', '小さな子どもを事故から守るために、家の前の道ではゆっくり運転している。', 'I drive slowly on the road in front of my house to protect small children from accidents.'),
  ('留守', 'るす', '隣の家は留守だったので、借りた物は明日返すことにした。', 'No one was home next door, so I decided to return what I had borrowed tomorrow.'),
  ('濃い', 'こい', 'このお茶は少し濃いから、お湯を足して飲もう。', 'This tea is a little strong, so let us add some hot water before drinking it.'),
  ('薄い', 'うすい', '今日は暖かいので、薄い上着だけで出かけられそうだ。', 'It is warm today, so it looks like I can go out wearing just a light jacket.'),
  ('部分', 'ぶぶん', '説明の分からなかった部分に線を引いて、後で先生に聞いた。', 'I underlined the parts of the explanation I did not understand and asked the teacher about them later.'),
  ('部長', 'ぶちょう', '部長に相談したところ、来月から休みの日を変えてもらえることになった。', 'When I consulted my department manager, it was agreed that my days off could be changed starting next month.'),
  ('学部', 'がくぶ', '大学の案内を読んで、どの学部で勉強したいか考えている。', 'I am reading the university guide and thinking about which faculty I want to study in.'),
  ('部屋', 'へや', '友達が泊まりに来る前に、部屋を片付けておかなければならない。', 'I have to tidy my room before my friend comes to stay.'),
  ('数字', 'すうじ', '電話番号の最後の数字が読めなかったので、もう一度聞いた。', 'I could not read the last digit of the phone number, so I asked again.'),
  ('数', 'かず', '参加する人の数が分かったら、店を予約しよう。', 'Let us book the restaurant once we know the number of people taking part.'),
  ('数学', 'すうがく', '数学の宿題で困っていたら、姉が図を描いて説明してくれた。', 'When I was struggling with my math homework, my older sister drew a diagram to explain it.'),
  ('数える', 'かぞえる', 'バスが出発する前に、先生が子どもの人数を数えた。', 'Before the bus left, the teacher counted the children.'),
  ('件名', 'けんめい', 'メールの件名に日付を入れておくと、後で探しやすくなる。', 'Putting the date in an email''s subject line makes it easier to find later.'),
  ('用件', 'ようけん', '電話に出られないときは、名前と用件をメッセージに残してください。', 'When I cannot answer the phone, please leave your name and the reason for your call in a message.'),
  ('事件', 'じけん', '近所で事件があったと聞いて、その夜は一人で外に出なかった。', 'I heard there had been an incident nearby, so I did not go out alone that night.'),
  ('再入国', 'さいにゅうこく', '夏休みに国へ帰る前に、日本へ再入国するための手続きを確認した。', 'Before going back to my home country for the summer vacation, I checked the procedures for re-entering Japan.'),
  ('再生', 'さいせい', '集めた古い紙は、工場で新しい紙に再生される。', 'The old paper that is collected is recycled into new paper at a factory.'),
  ('再ダイヤル', 'さいダイヤル', '話し中だったので、少し待ってから再ダイヤルのボタンを押した。', 'The line was busy, so I waited a little before pressing the redial button.'),
  ('再来週', 'さらいしゅう', '再来週の試験までに、この参考書を最後まで読むつもりだ。', 'I intend to finish this reference book before the exam the week after next.'),
  -- Week 3, day 6 (the repeated 接続 entry is included only once).
  ('接続', 'せつぞく', 'インターネットへの接続が切れて、会議の声が聞こえなくなった。', 'The internet connection dropped, and I could no longer hear the meeting.'),
  ('面接', 'めんせつ', '面接で緊張しないように、友達と何度も練習した。', 'I practiced many times with a friend so I would not be nervous at the interview.'),
  ('続く', 'つづく', '雨が三日も続いているので、洗濯物がなかなか乾かない。', 'It has been raining for three days, so the laundry is taking a long time to dry.'),
  ('続ける', 'つづける', '少しずつでも毎日勉強を続ければ、読める漢字が増えるはずだ。', 'If I keep studying every day, even a little at a time, I should be able to read more kanji.'),
  ('表示', 'ひょうじ', '駅の表示を見たら、次の電車は十分遅れると書いてあった。', 'When I looked at the station display, it said the next train would be ten minutes late.'),
  ('示す', 'しめす', '地図の赤い線は、駅から会場までの道を示している。', 'The red line on the map shows the route from the station to the venue.'),
  ('指示', 'しじ', '作業を始める前に、先生の指示を最後まで聞いてください。', 'Please listen to all of the teacher''s instructions before starting the task.'),
  ('戻る', 'もどる', '財布を忘れたことに気づいて、急いで家に戻った。', 'I realized I had forgotten my wallet and hurried back home.'),
  ('戻す', 'もどす', '使った道具は、次の人のために元の場所へ戻しておこう。', 'Let us put the tools we used back where they belong for the next person.'),
  ('完了', 'かんりょう', '予約が完了すると、確認のメールが届くことになっている。', 'Once the reservation is complete, you are supposed to receive a confirmation email.'),
  ('完全', 'かんぜん', '風邪が完全に治るまでは、無理をせず休んだほうがいい。', 'You should rest without pushing yourself until your cold is completely gone.'),
  ('了解', 'りょうかい', '集合時間の変更を伝えると、友達から「了解」と返事が来た。', 'When I told my friend the meeting time had changed, they replied, "Got it."'),
  ('終了', 'しゅうりょう', '受付は五時に終了するので、それまでに来てください。', 'Registration closes at five, so please come before then.'),
  ('登録', 'とうろく', '図書館で登録を済ませたので、今日から本が借りられる。', 'I have completed registration at the library, so I can borrow books starting today.'),
  ('登る', 'のぼる', '丘に登ると、町の向こうに海が見えた。', 'When I climbed the hill, I could see the sea beyond the town.'),
  ('登山', 'とざん', '初めての登山なので、経験のある友達と一緒に行くことにした。', 'Since it is my first mountain climb, I decided to go with an experienced friend.'),
  ('記録', 'きろく', '毎朝歩いた距離をノートに記録している。', 'I record the distance I walk each morning in a notebook.'),
  ('録音', 'ろくおん', '自分の声を録音して聞いてみると、発音の間違いに気づいた。', 'When I recorded my own voice and listened to it, I noticed mistakes in my pronunciation.'),
  ('録画', 'ろくが', '見たい番組の時間に帰れそうにないので、録画しておいた。', 'I recorded the program I wanted to watch because it did not look like I could get home in time.'),
  -- Week 4, day 1.
  ('砂糖', 'さとう', '砂糖を入れなくても、かぼちゃの甘さだけで十分おいしい。', 'Even without adding sugar, the sweetness of the pumpkin makes it delicious enough.'),
  ('砂', 'すな', '海から帰ったら、靴の中に砂がたくさん入っていた。', 'When I got home from the beach, there was a lot of sand in my shoes.'),
  ('食塩', 'しょくえん', '食塩を取りすぎないように、スープは全部飲まないことにしている。', 'I make a point of not drinking all the soup so I do not consume too much salt.'),
  ('塩', 'しお', '味を見てから塩を足せば、しょっぱくなりすぎずに済む。', 'If you taste it before adding salt, you can avoid making it too salty.'),
  ('しょう油', 'しょうゆ', 'しょう油をこぼしてしまったので、すぐにテーブルを拭いた。', 'I spilled some soy sauce, so I wiped the table straight away.'),
  ('灯油', 'とうゆ', '寒くなる前に、ストーブで使う灯油を買っておいた。', 'I bought kerosene for the heater before the weather got cold.'),
  ('石油', 'せきゆ', '石油の値段が上がると、物を運ぶ費用も高くなるそうだ。', 'I hear that when petroleum prices rise, the cost of transporting goods also increases.'),
  ('油', 'あぶら', 'フライパンに油を少し入れてから、切った野菜を炒めた。', 'I put a little oil in the frying pan and then stir-fried the chopped vegetables.'),
  ('緑茶', 'りょくちゃ', '祖母の家に行くと、いつも温かい緑茶を出してくれる。', 'Whenever I visit my grandmother, she serves me warm green tea.'),
  ('緑（色）', 'みどり（いろ）', '公園で絵を描いていたら、緑色の鉛筆だけ短くなった。', 'While I was drawing in the park, only my green pencil got short.'),
  ('紅茶', 'こうちゃ', '紅茶にレモンを入れるか、ミルクを入れるか迷っている。', 'I am trying to decide whether to put lemon or milk in my tea.'),
  ('口紅', 'くちべに', '出かける直前に、鏡を見ながら口紅を塗り直した。', 'Just before going out, I reapplied my lipstick while looking in the mirror.'),
  ('～冊', '～さつ', '旅行に持っていく本は、荷物が重くならないように二冊だけにした。', 'I limited the books I would take on the trip to two so my luggage would not get heavy.'),
  ('冊数', 'さっすう', '今月読んだ本の冊数を数えたら、思っていたより多かった。', 'When I counted the books I had read this month, there were more than I had thought.'),
  ('～個', '～こ', '家族の人数に合わせて、りんごを五個買った。', 'I bought five apples to match the number of people in my family.'),
  ('個数', 'こすう', '箱に入っているクッキーの個数は、袋に書いてある。', 'The number of cookies in the box is written on the wrapper.'),
  ('個人', 'こじん', 'この大会には、チームだけでなく個人でも参加できる。', 'You can enter this tournament as an individual as well as in a team.'),
  ('団体', 'だんたい', '十人以上の団体なら、入場料が少し安くなる。', 'The admission fee is a little cheaper for groups of ten or more.'),
  ('～枚', '～まい', '住所を書き間違えたときのために、はがきを三枚余分に買った。', 'I bought three extra postcards in case I wrote an address incorrectly.'),
  ('枚数', 'まいすう', '印刷を始める前に、必要な紙の枚数を確認した。', 'I checked how many sheets of paper were needed before starting to print.'),
  -- Week 4, day 2.
  ('広告', 'こうこく', '駅で新しいパン屋の広告を見て、帰りに寄ってみることにした。', 'I saw an advertisement for a new bakery at the station and decided to stop by on my way home.'),
  ('便利（な）', 'べんり（な）', '駅にもスーパーにも近いので、一人暮らしに便利な場所だ。', 'It is a convenient place to live alone because it is close to both the station and a supermarket.'),
  ('利用', 'りよう', '雨の日は自転車に乗らず、バスを利用することにしている。', 'On rainy days, I make a point of using the bus instead of riding my bicycle.'),
  ('割る', 'わる', '皿を割ってしまい、けがをしないように厚い手袋をして片付けた。', 'I broke a plate and wore thick gloves to clean it up so I would not get hurt.'),
  ('割れる', 'われる', 'かばんを落としたら、中に入れていた鏡が割れてしまった。', 'When I dropped my bag, the mirror inside broke.'),
  ('割合', 'わりあい', 'この学校では、自転車で通う生徒の割合が去年より高くなった。', 'At this school, the proportion of students who commute by bicycle is higher than last year.'),
  ('割引', 'わりびき', '学生の割引を受けるには、学生証を見せる必要がある。', 'You need to show your student ID to get the student discount.'),
  ('～倍', '～ばい', 'お客さんが増えたので、いつもの三倍のカレーを作ることになった。', 'Since there would be more guests, we decided to make three times the usual amount of curry.'),
  ('倍', 'ばい', '今年は去年の倍の野菜が取れて、近所の人にも分けられた。', 'We harvested twice as many vegetables as last year and could share some with our neighbors.'),
  ('値段', 'ねだん', '同じような靴でも、店によって値段がかなり違う。', 'Even for similar shoes, prices vary considerably from shop to shop.'),
  ('値上げ', 'ねあげ', '来月から値上げになると聞いて、いつものお茶を二袋買った。', 'I heard the price would go up next month, so I bought two bags of my usual tea.'),
  ('値下げ', 'ねさげ', '欲しかったコートが値下げされていたので、試着してみた。', 'The coat I wanted had been reduced in price, so I tried it on.'),
  ('商品', 'しょうひん', 'この商品は人気があるため、届くまで一週間かかるそうだ。', 'This item is popular, so I hear it takes a week to arrive.'),
  ('商店', 'しょうてん', '駅前の商店で、店の人と話しながら夕食の魚を選んだ。', 'At a shop in front of the station, I chose fish for dinner while talking with the shopkeeper.'),
  ('支店', 'してん', '近くの支店には欲しいサイズがなかったので、別の店から送ってもらった。', 'The nearby branch did not have the size I wanted, so I had it sent from another shop.'),
  ('本店', 'ほんてん', 'このケーキは本店でしか売っていないと聞いて、わざわざ買いに行った。', 'I heard this cake was sold only at the main store, so I made a special trip to buy it.'),
  ('支社', 'ししゃ', '来月から大阪の支社で働くことになり、引っ越しの準備をしている。', 'I will be working at the Osaka branch office from next month, so I am preparing to move.'),
  ('本社', 'ほんしゃ', '会議の日は、本社に九時までに集まるように言われた。', 'We were told to gather at the head office by nine on the day of the meeting.'),
  ('払う', 'はらう', '食事代は私がまとめて払うので、後で一人千円ずつください。', 'I will pay the whole bill, so please give me a thousand yen each afterward.'),
  ('支払い', 'しはらい', '支払いが済んだら、この紙を持って受付に来てください。', 'Once payment is complete, please bring this paper to the reception desk.'),
  -- Week 4, day 3 (the repeated 大型 entry is included only once).
  ('米国', 'べいこく', '姉は米国の大学に通っているので、時差を考えて電話している。', 'My older sister attends a university in the United States, so I keep the time difference in mind when calling her.'),
  ('米', 'こめ', '米を洗って炊飯器に入れたところで、水が足りないことに気づいた。', 'Just after washing the rice and putting it in the rice cooker, I noticed there was not enough water.'),
  ('高級', 'こうきゅう', '高級なレストランより、気軽に入れる食堂のほうが落ち着く。', 'I feel more at ease in a casual diner than in a high-class restaurant.'),
  ('上級', 'じょうきゅう', '上級のクラスに進むために、毎日ニュースを読む練習をしている。', 'I practice reading the news every day so I can move up to the advanced class.'),
  ('中級', 'ちゅうきゅう', '中級の教科書になると、会話の文がずいぶん長くなった。', 'The dialogues became much longer when we started the intermediate textbook.'),
  ('残業', 'ざんぎょう', '今日は残業をしないで帰れるように、朝から仕事を急いでいる。', 'I have been hurrying through my work since this morning so I can go home without working overtime today.'),
  ('残る', 'のこる', '閉店の時間になっても、店にはまだ何人かお客さんが残っていた。', 'Even at closing time, a few customers were still in the shop.'),
  ('残り', 'のこり', '宿題の残りは、夕食を食べてからやるつもりだ。', 'I intend to do the rest of my homework after dinner.'),
  ('残す', 'のこす', '後で帰ってくる弟のために、ケーキを一切れ残しておいた。', 'I saved a slice of cake for my younger brother, who would come home later.'),
  ('大型', 'おおがた', '大型の家具を買う前に、部屋の入り口の幅を測った。', 'I measured the width of the doorway before buying large furniture.'),
  ('新型', 'しんがた', '新型のカメラは、前の物より軽くて持ち歩きやすい。', 'The new camera model is lighter and easier to carry around than the previous one.'),
  ('小型', 'こがた', '台所が狭いので、小型の冷蔵庫を置くことにした。', 'Since the kitchen is small, I decided to put in a compact refrigerator.'),
  ('消費税', 'しょうひぜい', 'メニューの値段に消費税が含まれているか、店員さんに聞いた。', 'I asked the server whether the menu prices included consumption tax.'),
  ('税金', 'ぜいきん', '引っ越した後、税金の書類が新しい住所に届くように手続きをした。', 'After moving, I completed the paperwork so my tax documents would arrive at my new address.'),
  ('込む', 'こむ', '旅行の服をかばんに詰め込んだら、ファスナーが閉まらなくなった。', 'When I stuffed my travel clothes into my bag, I could no longer close the zipper.'),
  ('振り込む', 'ふりこむ', '家賃を振り込むのを忘れないように、毎月カレンダーに印を付けている。', 'I mark my calendar every month so I do not forget to transfer the rent.'),
  ('税込', 'ぜいこみ', 'この弁当は税込で六百円なので、予算内で買える。', 'This boxed lunch costs six hundred yen including tax, so I can buy it within my budget.'),
  ('価格', 'かかく', 'ホテルの価格は、泊まる日によって変わることがある。', 'Hotel prices can change depending on the dates you stay.'),
  ('定価', 'ていか', 'この本はどの店でも定価で売っているので、近くの本屋で買った。', 'This book sells at its list price in every shop, so I bought it at the nearest bookshop.'),
  ('合格', 'ごうかく', '試験に合格したと聞いて、毎晩一緒に勉強した友達も喜んでくれた。', 'When my friend who had studied with me every evening heard I had passed the exam, they were happy for me too.'),
  ('格安', 'かくやす', '早めに予約したおかげで、海の近くのホテルに格安で泊まれた。', 'Thanks to booking early, I was able to stay at a hotel near the sea at a bargain price.'),
  -- Week 4, day 4: explicit age readings prevent ambiguity in plain text.
  ('申し込む', 'もうしこむ', '料理教室に申し込もうとしたら、もういっぱいだと言われた。', 'When I tried to sign up for the cooking class, I was told it was already full.'),
  ('申告', 'しんこく', '空港で申告が必要な物があるかどうか、係の人に確認した。', 'At the airport, I checked with a staff member whether I had anything that needed to be declared.'),
  ('申す', 'もうす', '本日からこちらでお世話になります、山田と申します。', 'My name is Yamada, and I will be joining you here starting today.'),
  ('申込書', 'もうしこみしょ', '申込書を書き終えたら、写真を貼って受付に出してください。', 'When you finish filling out the application form, please attach a photo and submit it at reception.'),
  ('申請', 'しんせい', 'パスポートの申請に行く前に、必要な写真の大きさを調べた。', 'Before going to apply for a passport, I checked the required photo size.'),
  ('申し上げる', 'もうしあげる', '長い間ご指導くださった先生方に、心からお礼を申し上げます。', 'I offer my heartfelt thanks to the teachers who have guided me for so long.'),
  ('記入', 'きにゅう', '名前の記入を忘れると、テストを返してもらえないことがある。', 'If you forget to fill in your name, you may not get your test back.'),
  ('記号', 'きごう', '地図のこの記号が何を表しているのか、先生に質問した。', 'I asked the teacher what this symbol on the map represents.'),
  ('日記', 'にっき', '日本語で日記を書くようになってから、新しい言葉を使う機会が増えた。', 'Since I started writing a diary in Japanese, I have had more opportunities to use new words.'),
  ('記事', 'きじ', '新聞で読んだ記事について、昼休みに同僚と話した。', 'I talked with a coworker during lunch about an article I had read in the newspaper.'),
  ('例', 'れい', '先生が簡単な例を出して説明してくれたので、よく分かった。', 'The teacher explained using a simple example, so I understood well.'),
  ('例えば', 'たとえば', '例えば雨の日には何をするか、旅行の前に考えておこう。', 'For example, let us think about what to do on rainy days before the trip.'),
  ('年齢', 'ねんれい', 'この教室では、年齢に関係なく誰でも絵を習える。', 'Anyone can learn to paint in this class, regardless of age.'),
  ('高齢', 'こうれい', '祖父は高齢になっても、毎朝近所の友達と散歩を続けている。', 'Even in old age, my grandfather continues taking a walk with his neighborhood friends every morning.'),
  ('～歳', '～さい', '妹は来月六歳になるので、誕生日に自転車を贈るつもりだ。', 'My younger sister turns six next month, so I intend to give her a bicycle for her birthday.'),
  ('二十歳', 'にじゅっさい', 'このアンケートは、二十歳（にじゅっさい）以上の人が答えることになっている。', 'This questionnaire is intended to be answered by people aged twenty or over.'),
  ('二十歳', 'はたち', '姉が二十歳（はたち）になったお祝いに、家族で写真を撮った。', 'We took a family photograph to celebrate my older sister turning twenty.'),
  ('性別', 'せいべつ', 'このスポーツ教室では、性別に関係なく同じクラスで練習できる。', 'At this sports school, people can practice in the same class regardless of gender.'),
  ('女性', 'じょせい', '受付にいた女性が、会議室まで案内してくれた。', 'The woman at reception showed me to the meeting room.'),
  ('性格', 'せいかく', '兄とは性格が違うが、一緒に旅行するととても楽しい。', 'My older brother and I have different personalities, but traveling together is great fun.'),
  ('男性', 'だんせい', '道に迷っていた男性に声をかけて、駅までの行き方を教えた。', 'I spoke to a man who looked lost and told him how to get to the station.'),
  ('連休', 'れんきゅう', '今度の連休は道が混むはずなので、電車で実家に帰ることにした。', 'The roads are bound to be busy over the coming holiday break, so I decided to go to my parents'' home by train.'),
  ('連れて行く', 'つれていく', '子どもが動物を見たがっているので、日曜日に動物園へ連れて行くつもりだ。', 'My child wants to see animals, so I intend to take them to the zoo on Sunday.'),
  ('連れて来る', 'つれてくる', '明日のパーティーには、弟も連れて来ると言っていた。', 'They said they would bring their younger brother to tomorrow''s party too.'),
  ('連絡', 'れんらく', '電車が止まっていたので、遅れると会社に連絡した。', 'The trains were not running, so I contacted my company to say I would be late.'),
  -- Week 4, day 5.
  ('届ける', 'とどける', '忘れた弁当を学校まで届けてもらって、母に何度もお礼を言った。', 'I thanked my mother over and over for bringing my forgotten lunch to school.'),
  ('届く', 'とどく', '注文した本が届いたばかりなので、まだ一ページも読んでいない。', 'The book I ordered has only just arrived, so I have not read a single page yet.'),
  ('自宅', 'じたく', '明日は自宅で仕事をするので、書類を持って帰らなければならない。', 'I will be working from home tomorrow, so I have to take the documents home with me.'),
  ('お宅', 'おたく', '先生のお宅に伺う前に、駅の近くでお菓子を買った。', 'Before visiting my teacher''s home, I bought some sweets near the station.'),
  ('宅配', 'たくはい', '米は重いので、店の宅配サービスを利用している。', 'Rice is heavy, so I use the shop''s home delivery service.'),
  ('配達', 'はいたつ', '雨が強い中でも、いつもの時間に新聞を配達してくれた。', 'Even in the heavy rain, they delivered the newspaper at the usual time.'),
  ('配送料', 'はいそうりょう', '配送料を含めると、近所の店で買うほうが安かった。', 'Once the delivery charge was included, buying it at a nearby shop was cheaper.'),
  ('心配', 'しんぱい', '帰りが遅くなるときは、家族が心配しないように電話している。', 'When I will be home late, I call so my family will not worry.'),
  ('配る', 'くばる', '会議が始まる前に、資料を一人一枚ずつ配った。', 'Before the meeting started, I handed out one copy of the materials to each person.'),
  ('希望', 'きぼう', '休みの希望を早めに出したので、友達と旅行に行けることになった。', 'I submitted my preferred days off early, so I will be able to go on a trip with my friends.'),
  ('失望', 'しつぼう', '楽しみにしていた映画が思ったほど面白くなくて、少し失望した。', 'The movie I had been looking forward to was not as interesting as I expected, and I was a little disappointed.'),
  ('望む', 'のぞむ', '両親は、私が健康で楽しく暮らすことを望んでいる。', 'My parents hope that I will live a healthy and happy life.'),
  ('入荷', 'にゅうか', '欲しい靴が売り切れていたので、次の入荷はいつか聞いた。', 'The shoes I wanted were sold out, so I asked when the next delivery to the shop would be.'),
  ('出荷', 'しゅっか', '農家の人たちは、朝早くから野菜の出荷の準備をしていた。', 'The farmers were preparing vegetables for shipment from early in the morning.'),
  ('荷物', 'にもつ', '荷物が多くて階段を上れず、エレベーターを探した。', 'I had too much luggage to go up the stairs, so I looked for an elevator.'),
  ('手荷物', 'てにもつ', '飛行機の座席の下に入るように、手荷物は小さなかばん一つにした。', 'I limited my hand luggage to one small bag so it would fit under the airplane seat.'),
  ('交換', 'こうかん', '買った服のサイズが合わなかったので、店で交換してもらった。', 'The clothes I bought did not fit, so I had them exchanged at the shop.'),
  ('乗り換え', 'のりかえ', '乗り換えの時間が短いので、降りるドアの位置を調べておいた。', 'There is little time to change trains, so I checked in advance which door to get off at.'),
  ('代金引換', 'だいきんひきかえ', '代金引換で注文したので、商品が届いたときに配達の人にお金を払った。', 'I ordered cash on delivery, so I paid the delivery person when the goods arrived.'),
  ('代引き', 'だいびき', '代引きで届く荷物があるため、母に現金を預けて出かけた。', 'Since a cash-on-delivery package was due, I left cash with my mother before going out.'),
  ('金額', 'きんがく', 'レシートの金額が違っていたので、その場で確かめてもらった。', 'The amount on the receipt was wrong, so I had it checked on the spot.'),
  ('半額', 'はんがく', '閉店前のスーパーで弁当が半額になっていたので、一つ買った。', 'The boxed lunches were half price at the supermarket before closing, so I bought one.'),
  -- Week 4, day 6.
  ('不在', 'ふざい', '不在の間に荷物が届いたらしく、郵便受けに紙が入っていた。', 'Apparently a parcel arrived while I was away, as there was a notice in the mailbox.'),
  ('現在', 'げんざい', '現在使っているパソコンは、大学に入ったときに買った物だ。', 'The computer I currently use is one I bought when I entered university.'),
  ('取る', 'とる', '棚の上の箱を取ろうとしたが、手が届かなかった。', 'I tried to get the box on top of the shelf, but I could not reach it.'),
  ('受け取る', 'うけとる', '窓口で新しいカードを受け取るときに、名前を確認された。', 'When I received my new card at the counter, I was asked to confirm my name.'),
  ('受取人', 'うけとりにん', '受取人の名前を書き忘れていたので、窓口でもう一度書いた。', 'I had forgotten to write the recipient''s name, so I filled it in at the counter.'),
  ('預金', 'よきん', '留学の費用にするために、銀行の預金を少しずつ増やしている。', 'I am gradually building up my bank savings to pay for studying abroad.'),
  ('預ける', 'あずける', '買い物の間、大きな荷物を駅のロッカーに預けた。', 'I left my large bags in a station locker while I went shopping.'),
  ('衣類', 'いるい', '旅行から帰ったら、かばんの中の衣類を全部洗濯した。', 'When I got home from the trip, I washed all the clothing in my bag.'),
  ('衣服', 'いふく', '雨で衣服がぬれたままでは風邪をひくので、すぐに着替えた。', 'I changed immediately because staying in clothes wet from the rain could give me a cold.'),
  ('参加', 'さんか', '町の掃除に参加したら、近所に住む人たちと知り合えた。', 'When I took part in the neighborhood cleanup, I got to know people living nearby.'),
  ('参考書', 'さんこうしょ', '問題集の説明だけでは分からず、参考書で調べてみた。', 'I could not understand from the workbook explanation alone, so I looked it up in a reference book.'),
  ('参る', 'まいる', '明日は私が書類を持って、そちらへ参ります。', 'Tomorrow I will come to your office with the documents.'),
  ('上達', 'じょうたつ', '毎週友達と練習したおかげで、泳ぎが少し上達した。', 'Thanks to practicing with a friend every week, my swimming improved a little.'),
  ('速達', 'そくたつ', '締め切りに間に合うように、申込書を速達で送った。', 'I sent the application form by express mail so it would arrive before the deadline.'),
  ('友達', 'ともだち', '引っ越してきたばかりのころ、友達ができるかどうか心配だった。', 'When I had just moved here, I was worried about whether I would make friends.'),
  ('通勤', 'つうきん', '通勤に一時間かかるので、電車の中で本を読むことにしている。', 'My commute takes an hour, so I make a point of reading on the train.'),
  ('勤める', 'つとめる', '父は長い間、駅の近くの小さな会社に勤めていた。', 'My father worked for a small company near the station for many years.'),
  ('携帯（電話）', 'けいたい（でんわ）', '携帯電話の電池が切れて、待ち合わせの相手に連絡できなかった。', 'My mobile phone battery died, and I could not contact the person I was meeting.'),
  ('時間帯', 'じかんたい', 'この時間帯は道が混むので、少し早く家を出たほうがいい。', 'The roads are busy at this time of day, so you should leave home a little earlier.'),
  ('帯', 'おび', '着物の帯を一人で結べなかったので、祖母に手伝ってもらった。', 'I could not tie my kimono sash by myself, so I asked my grandmother to help.');

DO $$
DECLARE
  v_book_id INTEGER;
  v_book_count BIGINT;
  v_missing_words TEXT;
  v_missing_examples TEXT;
  v_reused BIGINT;
  v_inserted BIGINT;
BEGIN
  SELECT COUNT(*) INTO v_book_count
  FROM public.books
  WHERE book_name = 'Soumatome N3 Kanji';

  IF v_book_count <> 1 THEN
    RAISE EXCEPTION
      'Weeks 3-4 examples require exactly one book named Soumatome N3 Kanji; found %. Run migration 57 first.',
      v_book_count;
  END IF;

  SELECT id INTO STRICT v_book_id
  FROM public.books
  WHERE book_name = 'Soumatome N3 Kanji';

  SELECT string_agg(m.word, ', ' ORDER BY m.word) INTO v_missing_words
  FROM (
    SELECT DISTINCT e.word
    FROM kanji_examples_w3_4 e
    WHERE NOT EXISTS (
      SELECT 1
      FROM public.vocabulary v
      JOIN public.vocabulary_books vb ON vb.vocab_id = v.id
      WHERE v.word = e.word AND vb.book_id = v_book_id
    )
  ) m;

  IF v_missing_words IS NOT NULL THEN
    RAISE EXCEPTION
      'Weeks 3-4 examples: vocabulary or Soumatome N3 Kanji membership missing for: %. Run migration 57 first.',
      v_missing_words;
  END IF;

  SELECT COUNT(*) INTO v_reused
  FROM kanji_examples_w3_4 e
  JOIN public.vocabulary v ON v.word = e.word
  WHERE EXISTS (
    SELECT 1 FROM public.example_sentences x
    WHERE x.vocab_id = v.id AND x.japanese_sentence = e.japanese_sentence
  );

  INSERT INTO public.example_sentences
    (vocab_id, japanese_sentence, english_translation)
  SELECT v.id, e.japanese_sentence, e.english_translation
  FROM kanji_examples_w3_4 e
  JOIN public.vocabulary v ON v.word = e.word
  JOIN public.vocabulary_books vb
    ON vb.vocab_id = v.id AND vb.book_id = v_book_id
  WHERE NOT EXISTS (
    SELECT 1 FROM public.example_sentences x
    WHERE x.vocab_id = v.id AND x.japanese_sentence = e.japanese_sentence
  );
  GET DIAGNOSTICS v_inserted = ROW_COUNT;

  -- Match the skip key exactly. Reused English translations remain untouched.
  SELECT string_agg(
    e.word || ' [' || e.source_reading || ']', ', ' ORDER BY e.word, e.source_reading
  ) INTO v_missing_examples
  FROM kanji_examples_w3_4 e
  WHERE NOT EXISTS (
    SELECT 1
    FROM public.vocabulary v
    JOIN public.example_sentences x ON x.vocab_id = v.id
    WHERE v.word = e.word AND x.japanese_sentence = e.japanese_sentence
  );

  IF v_missing_examples IS NOT NULL THEN
    RAISE EXCEPTION 'Weeks 3-4 example coverage verification failed for: %', v_missing_examples;
  END IF;

  RAISE NOTICE
    'Weeks 3-4 examples: % inserted; % matching existing Japanese sentences and their translations reused unchanged.',
    v_inserted, v_reused;
END $$;

COMMIT;
