-- The second half of a life. At six turns (35, 43, 50, 58, 65, 73) a new story opens in the engine of 74_fate, chosen
-- by what this life has been: at fifty the story the hero began with comes back. Between the stories, pages of an age
-- (the entries ag_* of the deck in 95_echo), each once in a life.
-- State: hero.turn the last turn taken, hero.tales { ids told }, hero.cid0 the town of the first story, hero.ag { pages
--   seen }, hero.agn the day of the next page; S.st.tale the story put aside. Written for this game, not taken from the old one.
local S = Sim
local L, U, Hero, Town, Scene, Story = S.L, S.U, S.Hero, S.Town, S.Scene, S.Story
local R, K = Story.STORIES, Story.kit
local at, pay, calm, fame, train, effect, befriend, depart, near, worked = K.at, K.pay, K.calm, K.fame, K.train, K.effect, K.befriend, K.depart, K.near, K.worked
local min, max, clamp = math.min, math.max, S.clamp
local function hero() return S.st.hero end
local function passed(n) return function(_, s) return S.st.day - s.day >= n end end
local function here(s, cid) s.cid = cid end
-- the first name of somebody as a pair
local function first(q) return (S.People.pairs(q)) end
local function kids() return S.st.fam and S.st.fam.kids or {} end
local function grand() return S.st.fam and S.st.fam.gk or {} end
local function child() for i, k in ipairs(kids()) do local a = S.Family.age(k); if a >= 10 and a <= 17 and not k.away then return i end end end
local function small() for i, g in ipairs(grand()) do local a = S.Family.age(g); if a >= 5 and a <= 13 then return i end end end
local function bond(q, n) if q then q.bond = clamp((q.bond or 40) + n, 0, 100) end end
local function closer(n) for _, q in ipairs(hero().pp) do if q.rel >= 50 then q.rel = min(100, q.rel + n) end end end
-- the people of these stories, in the form of cast() in 74_fate
local function ignat() return { {'Игнат', 'Ignatius'}, {'ваша другая жизнь', 'your other life'}, Hero.age(), 'workshop shop' } end
local function leo() return { {'Лёва', 'Leo'}, {'работали рядом', 'worked beside you'}, 24, 'workshop offices factory' } end
local function faina() return { {'Фаина', 'Faina'}, {'хранила ваш зонт', 'kept your umbrella'}, Hero.age() + 3, 'shop market post', 1 } end
local function zoya() return { {'Зоя', 'Zoya'}, {'ваша ученица', 'your pupil'}, 16, 'workshop market', 1 } end
local function darya() return { {'Дарья', 'Daria'}, {'лавка напротив', 'the shop opposite'}, 30, 'shop market', 1 } end
local function luka() return { {'Лука', 'Luke'}, {'сосед по скамейке', 'from the same bench'}, Hero.age() + 2, nil } end
local function yefim() return { {'Ефим', 'Yefim'}, {'красит скамейки', 'paints benches'}, 46, 'park workshop' } end
-- so many days have passed, and the hero is not standing in the town the letter comes from
local function letter(n) return function(_, s) local d = S.st.day - s.day; return d >= n and (not at(s.cid) or d >= n * 3) end end

-- Thirty-five and forty-three -------------------------------------------------------------------------------------
R.other = function() return { t = {'Другая жизнь', 'The other life'},
  { x = {'На вокзале напротив вас сел человек. Ваше пальто, ваша походка, ваш способ складывать билет вчетверо. Разговорились. В юности он стоял у той же двери, что и вы, только вошёл в соседнюю. Живёт в городе {c}.',
         'At the station a man sat down opposite. Your coat, your walk, your way of folding a ticket in four. You began to talk. When young he stood at the same door as you, only he went in at the next one. He lives in {c}.'},
    o = { { {'Расспросить обо всём', 'Ask him about everything'}, function(p, s) s.n = 1; calm(p, 6) end },
          { {'Рассказать о себе так, будто всё вышло нарочно', 'Tell your own life as if it had all been on purpose'}, function(p, s) s.n = 2; calm(p, 8) end } },
    start = function(s, cid) s.cid = near(cid, 2) end, aim = {'Навестить его: город {c}', 'Visit him in {c}'}, done = function(p, s) return at(s.cid) end },
  { x = {'У него дом, тихий двор и три стула на крыльце. Один всегда пустой. «Я всё думаю, кто на нём должен сидеть, — говорит он. — Вы ведь тоже так думаете?»',
         'He has a house, a quiet yard and three chairs on the porch. One is always empty. "I keep wondering who should be sitting on it," he says. "You wonder too, don\'t you?"'},
    xs = { [2] = {'У него дом, тихий двор и три стула на крыльце. Один всегда пустой. «Вы так хорошо рассказывали на вокзале, — говорит он. — Я три дня жалел, что вошёл не в ту дверь. Потом понял, что вы тоже».',
           'He has a house, a quiet yard and three chairs on the porch. One is always empty. "You told it so well at the station," he says. "For three days I was sorry I took the wrong door. Then I saw that you were too."'} },
    o = { { {'Сесть на пустой стул', 'Sit down on the empty chair'}, function(p, s) s.n = 3; befriend(ignat(), s.cid, 64); calm(p, 16) end },
          { {'Спросить, о чём он жалеет', 'Ask what he regrets'}, function(p, s) s.n = 4; befriend(ignat(), s.cid, 56); train(8) end },
          { {'Успеть на вечерний поезд', 'Catch the evening train'}, function(p, s) s.n = 5 end } },
    aim = {'Прожить три месяца своей жизнью', 'Live three months of your own life'}, days = 84, done = letter(84) },
  { x = {'Игнат прислал письмо на одной странице. «Сел и посчитал, кто из нас прожил лучше. Вышло поровну, если не считать стул. Стул отправил вам багажом».',
         'Ignatius sent a one-page letter. "I sat down and counted which of us has lived better. It came out even, not counting the chair. I have sent you the chair by freight."'},
    xs = { [4] = {'Игнат прислал письмо на одной странице. «Вы спросили, о чём я жалею. Я писал список неделю, вышло четыре пункта, и три из них — про погоду. Четвёртый сделал вчера. Спасибо». Стул он отправил вам багажом.',
           'Ignatius sent a one-page letter. "You asked what I regret. I wrote the list for a week; it came to four points, and three are about the weather. The fourth I did yesterday. Thank you." He has sent you the chair by freight.'},
           [5] = {'Игнат прислал письмо на одной странице. «Вы уехали так быстро, что я понял: у вас дома тоже есть пустой стул. Мой теперь лишний. Отправил вам багажом».',
           'Ignatius sent a one-page letter. "You left so quickly that I understood: you have an empty chair at home too. Mine is one too many. I have sent it to you by freight."'} },
    o = { { {'Поставить стул у окна', 'Put the chair by the window'}, function(p) calm(p, 26) end },
          { {'Послать ему взамен свой', 'Send him yours in return'}, function(p, s) closer(6); calm(p, 20); fame(s.cid, 5) end } } } } end

R.grown = function() return { t = {'Закрытая комната', 'The shut room'},
  { x = {'{p} закрыл{|а} дверь. Не хлопнул{|а}, а закрыл{|а}, вежливо, как постоялец. Раньше дверь в этой комнате была только для игры в прятки.',
         '{p} has shut the door. Not slammed it: shut it, politely, like a lodger. Until now that door was only for playing hide-and-seek.'},
    start = function(s) s.k = child(); local k = kids()[s.k]; if k then s.nm, s.f = first({ f = k.f, n = k.n, s = 1 }), k.f and true or nil end end,
    o = { { {'Постучать', 'Knock'}, function(p, s) s.n = 1; bond(kids()[s.k], 5) end },
          { {'Оставить под дверью чай', 'Leave tea by the door'}, function(p, s) s.n = 2; bond(kids()[s.k], 7); calm(p, 4) end } },
    aim = {'Подождать два месяца', 'Wait two months'}, days = 56, done = passed(56) },
  { x = {'Дверь открылась сама. {p} держит тетрадь. Там план: куда уехать, сколько это стоит и в каком порядке кому сообщать. Вы в списке под номером четыре.',
         'The door opened by itself. {p} is holding a notebook. There is a plan in it: where to go, what it costs and whom to tell in what order. You are number four on the list.'},
    xs = { [2] = {'Чашки из-под двери возвращались пустыми. Сегодня вместе с чашкой вышел{|а} {p} и вынес{|ла} тетрадь. Там план: куда уехать, сколько это стоит и кому сообщить первым. Первым номером стоите вы, вписаны недавно.',
           'The cups by the door came back empty. Today {p} came out with the cup, and with a notebook. There is a plan in it: where to go, what it costs and whom to tell first. You are number one, written in not long ago.'} },
    o = { { {'Дать $10 на первый пункт', 'Give $10 for the first point'}, function(p, s) if not pay(p, 10) then return false end; s.n = 1; bond(kids()[s.k], 14); calm(p, 8) end },
          { {'Спросить, чем помочь', 'Ask how to help'}, function(p, s) s.n = 2; bond(kids()[s.k], 10); calm(p, 10) end },
          { {'Объяснить, почему это глупость', 'Explain why it is foolish'}, function(p, s) s.n = 3; bond(kids()[s.k], -18); effect({ mood = -6 }) end } },
    aim = {'Прожить ещё полгода под одной крышей', 'Live half a year more under one roof'}, days = 168, done = passed(168) },
  { x = {'План лежит на вашем столе. Все пункты зачёркнуты, кроме последнего, он дописан другими чернилами: «Приезжать домой». Без даты и без числа раз.',
         'The plan lies on your desk. Every point is crossed out except the last, added in another ink: "Come home." No date, and it does not say how many times.'},
    xs = { [3] = {'Тетрадь нашлась за шкафом. План переписан начисто, вас в списке нет. Через страницу, мелко: «Спросить, как {он|она} сам{|а} уезжал{|а} из дома». Подчёркнуто дважды.',
           'The notebook turned up behind the wardrobe. The plan has been copied out clean, and you are not on the list. A page later, in small letters: "Ask how they left home themselves." Underlined twice.'} },
    o = { { {'Рассказать, как уезжали вы', 'Tell how you left home'}, function(p, s) bond(kids()[s.k], 16); calm(p, 24) end },
          { {'Дописать пункт своей рукой', 'Add a point in your own hand'}, function(p, s) bond(kids()[s.k], 12); calm(p, 20) end } } } } end

R.bench = function() return { t = {'Новенький', 'The new one'},
  { x = {'На вашу работу взяли Лёву. Он делает за утро то, что вы делаете за день, и при этом свистит. Начальник стал приходить смотреть. Не на вас.',
         'They have hired Leo at your work. He does in a morning what takes you a day, and whistles while he does it. The boss has started coming to watch. Not you.'},
    o = { { {'Показать ему, где он ошибается', 'Show him where he goes wrong'}, function(p, s) s.n = 1; calm(p, 4) end },
          { {'Учиться у него', 'Learn from him'}, function(p, s) s.n = 2; train(12) end },
          { {'Спрятать свисток', 'Hide the whistle'}, function(p, s) s.n = 3; calm(p, 6); S.note(L('Свистка у него не оказалось. Он свистит сам.', 'It turned out he has no whistle. He does it himself.')) end } },
    start = here, aim = {'Отработать десять недель', 'Work ten weeks'}, weeks = 10, done = function(p, s) return worked(p, s, 10) end },
  { x = {'Лёва ошибся. Сильно, на виду у всех, и впервые не свистит. Начальник спрашивает, кто вчера стоял рядом. Рядом стояли вы.',
         'Leo has made a mistake. A bad one, in front of everybody, and for the first time he is not whistling. The boss asks who was standing next to him yesterday. You were.'},
    o = { { mark = 'loyal', {'Взять половину вины на себя', 'Take half the blame'}, function(p, s) s.n = 1; befriend(leo(), s.cid, 70); effect({ mood = 6 }) end },
          { mark = 'honest', {'Сказать, как было', 'Say how it was'}, function(p, s) s.n = 2; befriend(leo(), s.cid, 48); p.hasRec = true end },
          { {'Посмотреть в потолок', 'Look at the ceiling'}, function(p, s) s.n = 3; effect({ mood = -8 }) end } },
    aim = {'Отработать ещё восемь недель', 'Work eight weeks more'}, weeks = 8, done = function(p, s) return worked(p, s, 8) end },
  { x = {'Лёва задержался после смены. «Вы однажды спросили глазами, как я всё успеваю. Никак. Я свищу, чтобы не было слышно, как я боюсь». Он помолчал. «Вас боюсь больше всех».',
         'Leo stayed behind after the shift. "You once asked me with your eyes how I manage it all. I do not. I whistle so that nobody hears how afraid I am." He paused. "Of you most of all."'},
    xs = { [3] = {'Лёву перевели. На его месте лежит листок: «Спасибо, что не сказали ничего. Я тоже видел потолок. Там трещина, похожая на реку». Вы посмотрели вверх. Правда похожа.',
           'Leo has been moved elsewhere. A slip of paper lies in his place: "Thank you for saying nothing. I saw the ceiling too. There is a crack like a river." You looked up. It really is like one.'} },
    o = { { {'Засвистеть', 'Start whistling'}, function(p) calm(p, 26) end },
          { {'Признаться, что тоже боялись', 'Admit that you were afraid too'}, function(p) closer(6); calm(p, 20) end } } } } end

R.roof = function() return { t = {'Ключ без двери', 'A key without a door'},
  { x = {'Умер сосед, и вы помогали выносить вещи. Сорок лет по чужим углам поместились в одну [1935:телегу|машину]. Сверху лежал ключ, который не подошёл ни к чему. Хозяйка отдала его вам: «Берите. У него тоже своего не было».',
         'A neighbour died, and you helped to carry out his things. Forty years in rented corners fitted into one [1935:cart|van]. On top lay a key that fitted nothing. The landlady gave it to you: "Take it. He had no place of his own either."'},
    o = { { {'Повесить ключ на гвоздь', 'Hang the key on a nail'}, function(p) calm(p, 4) end },
          { {'Носить его в кармане', 'Carry it in your pocket'}, function(p) train(4) end } },
    start = here, aim = {'Жить в собственном жилье', 'Live in a home of your own'}, done = function() local q = hero().home; return q and q.own end },
  { x = {'Ключ не подошёл и к вашей двери. Вы заказали к нему замок. Слесарь сказал, что так никто не делает, взял деньги и сделал. Теперь дверь открывается ключом человека, у которого не было двери.',
         'The key did not fit your door either. You ordered a lock to fit it. The locksmith said nobody does it that way round, took the money and did it. Now your door opens with the key of a man who had no door.'},
    o = { { {'Открыть и закрыть три раза', 'Open and shut it three times'}, function(p) calm(p, 30) end },
          { {'Заказать второй ключ для гостей', 'Order a second key for guests'}, function(p) closer(10); calm(p, 22) end } } } } end

R.loan = function() return { t = {'До весны', 'Until spring'},
  { x = {'В старом пальто нашлась записка вашей рукой: «Вернуть Фаине $12 до весны». Вёсен с тех пор было много. Адрес тоже вашей рукой: город {c}.',
         'In an old coat you found a note in your own hand: "Return $12 to Faina before spring." There have been many springs since. The address is in your hand too: {c}.'},
    o = { { {'Поехать', 'Go there'} },
          { {'Сначала вспомнить, на что занимали', 'First remember what the money was for'}, function(p) calm(p, 6); S.note(L('На билет. Вы тогда торопились, и правильно делали.', 'For a ticket. You were in a hurry then, and you were right to be.')) end } },
    start = function(s, cid) s.cid = near(cid, 3) end, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
  { x = {'Фаина помнит не долг, а вас: вы бежали на поезд и забыли у неё зонт. Зонт стоит в углу. «Я всё ждала дождя, чтобы был повод написать. А дождей у нас хватает, просто повод каждый раз казался мал».',
         'Faina does not remember the debt; she remembers you: you were running for a train and left your umbrella. It stands in the corner. "I kept waiting for rain, to have a reason to write. We have plenty of rain here; it is just that the reason always seemed too small."'},
    o = { { mark = 'honest', {'Вернуть $12', 'Return the $12'}, function(p, s) if not pay(p, 12) then return false end; s.n = 1; befriend(faina(), s.cid, 66); calm(p, 12) end },
          { {'Остаться на чай, про долг молчать', 'Stay for tea and not mention the debt'}, function(p, s) s.n = 2; befriend(faina(), s.cid, 54); calm(p, 14) end } },
    aim = {'Прожить два месяца', 'Live two months'}, days = 56, done = letter(56) },
  { x = {'От Фаины пришла посылка: зонт, починенный, и ваша записка. Поперёк неё написано: «Получено. Теперь нас ничего не связывает, так что приезжайте просто так».',
         'A parcel came from Faina: the umbrella, mended, and your note. Across it is written: "Received. Now nothing ties us, so come for no reason at all."'},
    xs = { [2] = {'От Фаины пришла посылка: зонт, починенный, и записка: «$12 вы так и не отдали. Я нарочно не напомнила. Пока должны, приедете».',
           'A parcel came from Faina: the umbrella, mended, and a note: "You never did return the $12. I did not remind you on purpose. As long as you owe me, you will come."'} },
    o = { { {'Раскрыть зонт в комнате', 'Open the umbrella indoors'}, function(p) calm(p, 26) end },
          { {'Написать ей, не дожидаясь дождя', 'Write to her without waiting for rain'}, function(p) closer(8); calm(p, 20) end } } } } end

-- Fifty and fifty-eight -------------------------------------------------------------------------------------------
-- the beginning comes back: a page for each of the eighteen, by its number in Story.ORIGINS
R.past = function() return { t = {'То, с чего началось', 'What it began with'},
  { x = {'Пришло письмо из города {c}. Почерк незнакомый, а история в нём ваша, самая первая. Просят приехать.', 'A letter came from {c}. The hand is strange to you, but the story in it is yours, the very first. They ask you to come.'},
    xo = {
      {'Пришёл конверт, который пахнет хлебом. Пишет внучка Евсея: пекарня в городе {c} в пятницу топит печь последний раз, а на стене до сих пор висит в рамке старая расписка. «Дед велел отдать только вам».',
       'An envelope came that smells of bread. Yevsey\'s granddaughter writes: on Friday the bakery in {c} will heat its oven for the last time, and an old promissory note still hangs framed on the wall. "Grandfather said to give it to you alone."'},
      {'Из вашей деревни пришло приглашение с печатью. Печати там раньше не было. Пускают поезд, первый рейс идёт в город {c}, и ленту некому резать: «Ты уехал<|а> раньше всех. Кому ещё».',
       'An invitation with a seal came from your village. There was no seal there before. They are getting a train; the first one goes to {c}, and there is nobody to cut the ribbon: "You left before everyone. Who else?"'},
      {'Город, который поднимали из кирпича, прислал вам счёт за воду. На обороте приписка: «Это шутка, не знали, как начать. Приезжайте в {c}: архитектор собирает тех, кто помнит, как стояли дома».',
       'The town that was raised from rubble has sent you a water bill. On the back: "This is a joke, we did not know how to begin. Come to {c}: the architect is gathering those who remember how the houses stood."'},
      {'Артель, где никто не отводил глаз, празднует круглую дату. В письме из города {c} список гостей, и против вашей фамилии пометка: «Придёт. Медленно, но придёт».',
       'The workshop where nobody looked away is keeping an anniversary. The letter from {c} has a list of guests, and against your name a note: "Will come. Slowly, but will come."'},
      {'Роза прислала билет на свою последнюю выставку, город {c}. На билете ваш портрет, самый первый. Снизу карандашом: «Без тебя не открою».',
       'Rosa has sent a ticket to her last exhibition, in {c}. On the ticket is your portrait, the very first. Below, in pencil: "I shall not open without you."'},
      {'Завод, от которого вы уезжали, гасит трубу. В городе {c} собирают тех, кто ей надышался, и просят сказать несколько слов. «Коротких, — добавлено в скобках. — Мы понимаем».',
       'The factory you once left is putting out its chimney. In {c} they are gathering those who breathed it, and ask you to say a few words. "Short ones," it adds in brackets. "We understand."'},
      {'Из города {c} пришла посылка без письма: карманные часы, которые стоят. Внутри на крышке нацарапано рукой Акима: «Последние. Не тороплю».',
       'A parcel without a letter came from {c}: a pocket watch that has stopped. Inside the lid, scratched in Akim\'s hand: "The last one. No hurry."'},
      {'Пришло письмо от нотариуса из города {c}: «Лазарь просил передать вам тетрадь, когда его не станет. Он велел не торопиться, и мы не торопились».',
       'A letter came from a notary in {c}: "Lazar asked us to give you a notebook when he was gone. He told us not to hurry, and we have not hurried."'},
      {'Гриша прислал три строчки: в городе {c} выпускают парня, которого некому встретить. «Ты знаешь, какой там первый месяц. Скажи ему что-нибудь. Меня он уже слышал».',
       'Gregory sent three lines: in {c} they are letting out a lad whom nobody will meet. "You know what the first month is like. Tell him something. Me he has already heard."'},
      {'Нотариус переслал вам ключ. Старый господин Н., который всю жизнь переписывался с вашей тёткой, тоже оставил дом, в городе {c}. В бумаге одна строка: «Ваша очередь решать, до какой зимы он достоит».',
       'A notary has forwarded a key. Old Mr N., who wrote to your aunt all his life, has left a house too, in {c}. The paper has one line: "Your turn to decide which winter will finish it."'},
      {'В городе {c} открыли приют для тех, кто перешёл границу. Им нужен человек, который помнит, как это: не знать слов. В письме три ошибки, и вам понятно, что писали его тоже не на родном.',
       'In {c} they have opened a shelter for those who crossed the border. They need somebody who remembers what it is not to know the words. There are three mistakes in the letter, and you can tell that the writer was not using a native tongue either.'},
      {'Приют, где вас с сестрой развели по разным коридорам, сносят. Архивариус из города {c} пишет, что в стене нашлась ещё одна открытка. На ней та же мельница, только ветер с другой стороны.',
       'The orphanage where you and your sister were led down different corridors is being pulled down. The archivist in {c} writes that another postcard was found in the wall. The same windmill, only the wind is from the other side.'},
      {'Сын Андрея построил мост. Открывают в городе {c}. В приглашении две строчки: «Первым проедет поезд. Первыми пройдут те, кто помнит папу».',
       'Andrew\'s son has built a bridge. It opens in {c}. There are two lines in the invitation: "A train will be the first to cross. Those who remember Father will be the first to walk."'},
      {'Боцман прислал телеграмму, как всегда без знаков: «Приезжай {c} спускаем новую назвали угадай как точка». Точку он всё-таки написал словом.',
       'The boatswain sent a telegram, as always without stops: "Come {c} launching new one guess the name stop." The stop he did write after all, as a word.'},
      {'Больница, что открылась в отцовском доме, просит вас приехать. Пишет новый главный врач, сам он сейчас в городе {c}: там чинят старую мебель, и за креслом у окна кое-что нашлось.',
       'The hospital that opened in your father\'s house asks you to come. The new head doctor writes from {c}: the old furniture is being repaired there, and something was found behind the chair by the window.'},
      {'Вашу первую картину украли. Потом вернули, в город {c}, с запиской: «Смотрел год. Спасибо». Следователь не знает, как это оформить, и просит вас приехать.',
       'Your first painting was stolen. Then it was brought back, to {c}, with a note: "Looked at it for a year. Thank you." The detective does not know how to file this and asks you to come.'},
      {'Умер пристав, у которого вы отмечались по пятницам. В завещании строчка для вас: та самая книга и просьба отвезти её в музей, в город {c}. «Пусть видят, какой был почерк».',
       'The officer you reported to on Fridays has died. There is a line for you in his will: that very book, and a request to take it to the museum in {c}. "Let them see what handwriting that was."'},
      {'Соседский мальчишка с межи вырос и пишет из города {c}: он теперь сам учит людей пахать и всем рассказывает про вас. Ученики не верят, что вы существуете.',
       'The neighbour\'s boy from the edge of your field has grown up and writes from {c}: he now teaches others to plough and tells everybody about you. His pupils do not believe that you exist.'},
    },
    o = { { {'Собраться и поехать', 'Pack and go'}, function(p) calm(p, 6) end },
          { {'Спросить, можно ли не ехать', 'Ask whether you may stay away'}, function() S.note(L('Ответили быстро: «Можно. Ждём».', 'The answer was quick: "You may. We are waiting for you."')) end } },
    start = function(s, cid)
      local h = hero(); s.o = h.origin
      -- those the letter tells of as gone are no longer among the people one knows
      local gone = ({ [1] = 'yevsey', [7] = 'akim', [8] = 'lazar', [10] = 'mrn', [17] = 'hans' })[s.o or 0]
      if gone then depart(gone) end
      s.cid = h.cid0 and h.cid0 ~= cid and h.cid0 or near(cid, 2)
    end,
    aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
  { x = {'Вас узнали сразу, хотя вы сами себя на старой карточке не нашли.', 'They knew you at once, though you did not find yourself in the old photograph.'},
    xo = {
      {'Последний хлеб вынули при вас. Внучка отдала рамку, а потом достала из печи ещё один каравай: про него забыли все, кроме Евсея. На нижней корке его рукой процарапано: «В расчёте».',
       'The last bread was taken out in front of you. The granddaughter gave you the frame, and then took one more loaf out of the oven: everyone had forgotten it except Yevsey. Scratched into the bottom crust in his hand: "We are even."'},
      {'К поезду вышли молодые из деревни с ножницами на подушке. Половина уезжает, половина пришла просто вас увидеть. Ножницы оказались тупые, и ленту рвали все вместе.',
       'Young people from the village came to the train with scissors on a cushion. Half of them are leaving, half came just to see you. The scissors turned out to be blunt, and you all tore the ribbon together.'},
      {'На столе макет вашей улицы до беды. Не хватает одного дома, и все смотрят на вас. Вы поставили спичечный коробок туда, где в ту ночь горел единственный фонарь. «Теперь всё», — сказал архитектор.',
       'On the table is a model of your street before the disaster. One house is missing, and everybody looks at you. You put a matchbox where the only lamp burned that night. "Now it is complete," said the architect.'},
      {'К столу шли каждый своим ходом: кто с палкой, кто на колёсах, кто держась за стену. Сели одновременно. Вера сказала, что тридцать лет этого добивалась.',
       'Everyone came to the table in their own way: some with a stick, some on wheels, some holding on to the wall. They sat down at the same moment. Vera said it had taken her thirty years to arrange.'},
      {'В зале одна стена, и на ней ваше лицо, год за годом. Люди идут вдоль неё медленно и к последнему снимку улыбаются. Роза стоит сзади и считает тех, кто вернулся посмотреть ещё раз. Сбилась на второй сотне.',
       'There is one wall in the hall, and on it your face, year after year. People walk along it slowly and smile by the last picture. Rosa stands behind and counts those who go back for another look. She lost count in the second hundred.'},
      {'Дым кончился в полдень. Все замолчали и стали слушать, как дышат соседи. Потом вы сказали свои несколько слов. Вышло длинно, и всё на одном вдохе.',
       'The smoke ended at noon. Everyone fell silent and listened to the others breathing. Then you said your few words. It came out long, and all in one breath.'},
      {'Вас встретила женщина, которую Аким тоже учил руками. Часы чинили вдвоём, целый день и без единого слова. Когда они пошли, вы оба положили на них ладони, чтобы услышать.',
       'You were met by a woman whom Akim had also taught with his hands. You mended the watch together, all day and without a word. When it started, you both laid your palms on it to hear.'},
      {'В тетради все, кто был должен Лазарю. Против отцовской фамилии длинный столбик, внизу приписка: «Сошлось. Жаль, больше не о чем разговаривать». Остальные долги он вычеркнул сам, все до одного.',
       'The notebook holds everyone who owed Lazar. Against your father\'s name is a long column, and below it: "Settled. A pity, now there is nothing left to talk about." The other debts he had crossed out himself, every one.'},
      {'Парень вышел, огляделся и никого не увидел. Вы подождали, пока он увидит вас. В кармане у него $11 и справка. Вы спросили, голоден ли он, и до самого вечера не дали ни одного совета.',
       'The lad came out, looked round and saw nobody. You waited until he saw you. In his pocket were $11 and a paper. You asked if he was hungry, and gave him no advice at all until evening.'},
      {'Дом крошечный, но стоит прямо. На столе вторая половина переписки: тёткины письма, все до одного, по годам. Вы затопили печь и читали вслух, чтобы дом тоже слышал.',
       'The house is tiny but stands straight. On the table is the other half of the correspondence: your aunt\'s letters, every one, year by year. You lit the stove and read them aloud, so that the house could hear too.'},
      {'Девочка с узлом сказала вам что-то на языке, которого вы давно не слышали. Вы ответили. Хозяйка приюта записала её имя без ошибки: вы продиктовали по буквам.',
       'A girl with a bundle said something to you in a language you had not heard for years. You answered. The keeper of the shelter wrote her name without a mistake: you spelled it out.'},
      {'На обороте детской рукой ваше имя, имя сестры и ещё одно, третье. Архивариус снял очки: «Это я. Я был в соседнем коридоре. Потому и пошёл сюда работать».',
       'On the back, in a child\'s hand, are your name, your sister\'s and a third one. The archivist took off his glasses: "That is me. I was in the next corridor. That is why I came to work here."'},
      {'Вы шли по мосту и слушали. Он гудел ровно, как и должен. На середине сын Андрея остановился и молча показал на одну заклёпку. На ней выбито: «Строй».',
       'You walked across the bridge and listened. It hummed evenly, as it should. In the middle Andrew\'s son stopped and pointed without a word at one rivet. Stamped on it: "Build."'},
      {'Борт новой «Чайки» ещё пахнет краской. Бутылка разбилась с третьего раза. Боцман сказал, что это к долгой жизни, и отвернулся. Палуба под вами качнулась. Наконец-то.',
       'The side of the new "Seagull" still smells of paint. The bottle broke at the third try. The boatswain said it meant a long life, and turned away. The deck moved under your feet. At last.'},
      {'На деревянной раме за креслом зарубки: ваш рост в семь лет, в девять, в двенадцать. А выше, другим ножом и уже дрожащей рукой, ещё одна, с подписью: «У проходной. На глаз».',
       'There are notches on the wooden frame behind the chair: your height at seven, at nine, at twelve. And higher up, cut with another knife and by a shaking hand, one more, with a note: "At the factory gate. By eye."'},
      {'Вор сам пришёл на вокзал, старый, в чистой рубашке. Спросил, закончена ли она. Вы посмотрели на картину его глазами и попросили кисть. Хватило одного мазка.',
       'The thief came to the station himself, old, in a clean shirt. He asked whether it was finished. You looked at the painting with his eyes and asked for a brush. One stroke was enough.'},
      {'Книгу положили под стекло. Экскурсовод говорит о суровом времени, а на раскрытой странице видно пятно от чая и приписку пристава: «Сегодня снова проиграл мне. Поддался<|ась>, по-моему».',
       'The book lies under glass. The guide speaks of stern times, while on the open page there is a tea stain and a note by the officer: "Lost to me again today. On purpose, I think."'},
      {'Двадцать учеников смотрели, как вы берёте землю в горсть. Вы понюхали её, подумали и сказали: «Рано». Все записали. Назавтра пошёл снег.',
       'Twenty pupils watched you take a handful of earth. You smelled it, thought and said: "Too early." Everybody wrote it down. The next day it snowed.'},
    },
    o = { { mark = 'honest', {'Рассказать, как всё было на самом деле', 'Tell how it really was'}, function(p, s) fame(s.cid, 10); calm(p, 26) end },
          { {'Помолчать вместе', 'Be silent together'}, function(p) closer(5); calm(p, 26) end },
          { {'Взять что-нибудь на память', 'Take something to remember it by'}, function(p) train(6); p.hasRec = true; calm(p, 18) end } } } } end

R.pupil = function() return { t = {'Чужие инструменты', 'Somebody else\'s tools'},
  { x = {'К вам пришла девочка лет пятнадцати с инструментами, завёрнутыми в полотенце. Инструменты не её, полотенце тоже. «Мне сказали, вы злитесь, когда сделано плохо. Мне такое и нужно».',
         'A girl of about fifteen came to you with tools wrapped in a towel. The tools are not hers, nor is the towel. "They told me you get angry when a thing is badly made. That is what I need."'},
    o = { { mark = 'kind', {'Взять', 'Take her on'}, function(p, s) s.n = 1; calm(p, 6) end },
          { {'Дать одно задание и посмотреть', 'Give her one task and see'}, function(p, s) s.n = 2 end },
          { ends = true, {'Отказать', 'Refuse'}, function(p) effect({ mood = -6 }); S.note(L('Она кивнула и ушла. Полотенце осталось на вашем стуле.', 'She nodded and left. The towel stayed on your chair.')) end } },
    start = here, aim = {'Прожить с ученицей три месяца', 'Three months with a pupil'}, days = 84, done = passed(84) },
  { x = {'Зоя испортила вещь, которую нельзя было портить, и сама принесла её вам, не дожидаясь вопроса. Глаза красные, подбородок вперёд.',
         'Zoya has spoiled a thing that must not be spoiled, and brought it to you herself, without waiting to be asked. Red eyes, chin forward.'},
    xs = { [2] = {'Задание Зоя сделала плохо. Потом ещё раз, плохо, но иначе. Сегодня принесла седьмое, положила на стол и отвернулась к окну, чтобы не видеть вашего лица.',
           'Zoya did the task badly. Then once more, badly but in another way. Today she brought the seventh, put it on the table and turned to the window so as not to see your face.'} },
    o = { { mark = 'modest', {'Показать ей свою первую испорченную', 'Show her the first one you spoiled'}, function(p, s) s.n = 1; calm(p, 14) end },
          { {'Велеть переделать до утра', 'Tell her to do it again by morning'}, function(p, s) s.n = 2; train(6) end },
          { {'Сделать вместе, молча', 'Do it together, in silence'}, function(p, s) s.n = 3; effect({ energy = -15 }); calm(p, 10) end } },
    aim = {'Учить ещё полгода', 'Teach for half a year more'}, days = 168, done = passed(168) },
  { x = {'Заказчик спросил, чья работа. Вы хотели сказать «моя», посмотрели внимательнее и поняли, что нет. Лучше.',
         'The customer asked whose work it was. You were going to say "mine", looked more closely and saw that it was not. It was better.'},
    xs = { [2] = {'Зоя закончила до утра, как вы велели, и ушла спать. Заказчик спросил, чья работа. Вы хотели сказать «моя», посмотрели внимательнее и поняли, что нет. Лучше. И строже.',
           'Zoya finished before morning, as you told her, and went to sleep. The customer asked whose work it was. You were going to say "mine", looked more closely and saw that it was not. It was better. And sterner.'} },
    o = { { mark = 'modest', {'Сказать: «Её»', 'Say: "Hers"'}, function(p, s) befriend(zoya(), s.cid, 82); fame(s.cid, 12); calm(p, 26) end },
          { {'Сказать: «Наша»', 'Say: "Ours"'}, function(p, s) befriend(zoya(), s.cid, 70); p.cash = p.cash + 25; calm(p, 18) end } } } } end

R.chair = function() return { t = {'Отцовский стул', 'Father\'s chair'},
  { x = {'Стул отца вы возили с места на место и никогда на него не садились. Сегодня сели: больше было некуда. Спинка щёлкнула, и из неё выпал билет до города {c}. Неиспользованный.',
         'You have carried your father\'s chair from place to place and never sat on it. Today you did: there was nowhere else. The back clicked, and a ticket to {c} fell out of it. Unused.'},
    o = { { {'Поехать по адресу на обороте', 'Go to the address on the back'} },
          { {'Посмотреть, какого он года', 'Look at the year on it'}, function(p) calm(p, 6); S.note(L('Год вашего рождения. Число за неделю до.', 'The year you were born. The date is a week earlier.')) end } },
    start = function(s, cid) s.cid = near(cid, 3) end, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
  { x = {'По адресу живёт старый часовщик. «Он собирался у меня учиться. Двенадцать лет собирался. Потом написал, что родились вы и что он передумал. Без обиды написал, даже весело».',
         'An old watchmaker lives at the address. "He was going to study with me. He was going to for twelve years. Then he wrote that you had been born and he had changed his mind. He wrote it without a grudge, even cheerfully."'},
    o = { { {'Попросить письмо', 'Ask for the letter'}, function(p, s) s.n = 1; calm(p, 12) end },
          { {'Попросить один урок, за него', 'Ask for one lesson, on his behalf'}, function(p, s) s.n = 2; S.Body.gain(7, 700); S.note(L('Ремесло часовщика теперь немного ваше.', 'The watchmaker\'s craft is a little yours now.')); train(14) end },
          { {'Поблагодарить и уйти', 'Thank him and leave'}, function(p, s) s.n = 3; calm(p, 6) end } },
    aim = {'Прожить ещё три месяца', 'Live three months more'}, days = 84, done = passed(84) },
  { x = {'Стул вы поставили к столу. На нём сидят гости, и никто не знает, почему вы смотрите на него, когда они уходят.',
         'You put the chair at the table. Guests sit on it, and nobody knows why you look at it when they have gone.'},
    xs = { {'Письмо вы читали по строчке в день. Последняя такая: «Тут поселилось существо, которое кричит точно в шесть утра. Так что часы у меня теперь есть».',
            'You read the letter a line a day. The last one is this: "A creature has moved in here that screams at exactly six in the morning. So I have a clock now."'},
           {'Вы собрали часы. Плохо, с третьего раза, но они пошли. Стул больше не щёлкает. Наверное, этого он и ждал.',
            'You put a clock together. Badly, at the third try, but it goes. The chair no longer clicks. Perhaps that is what it was waiting for.'} },
    o = { { {'Сесть на стул', 'Sit down on the chair'}, function(p) calm(p, 30) end },
          { {'Отдать стул тому, кому нужнее', 'Give the chair to somebody who needs it more'}, function(p) fame(hero().town, 6); calm(p, 22) end } } } } end

R.oppo = function() return { t = {'Лавка напротив', 'The shop across the street'},
  { x = {'Напротив вашего дела открылась лавка. Вывеска та же, что висела здесь до вас, только буквы подновили. За прилавком молодая женщина. Она кивает вам каждое утро, и это хуже, чем если бы не кивала.',
         'A shop has opened opposite your business. The sign is the one that hung here before you came, only repainted. There is a young woman behind the counter. She nods to you every morning, and that is worse than if she did not.'},
    o = { { {'Зайти и что-нибудь купить · $5', 'Go in and buy something · $5'}, function(p, s) if not pay(p, 5) then return false end; s.n = 1 end },
          { mark = 'greedy', {'Сбить цены', 'Undercut her'}, function(p, s) s.n = 2; p.cash = p.cash + 20; fame(s.cid, -5) end },
          { {'Кивать в ответ', 'Nod back'}, function(p, s) s.n = 3; calm(p, 4) end } },
    start = here, aim = {'Прожить три месяца напротив', 'Three months across the street'}, days = 84, done = passed(84) },
  { x = {'Вы кивали друг другу три месяца. Сегодня она перешла улицу. «Отец просил спросить, крепко ли держится крыльцо. Он его сам ставил, когда дом был наш». Крыльцо держится крепко. Лучше всего остального.',
         'You have been nodding to each other for three months. Today she crossed the street. "Father asks whether the porch is holding. He built it himself when the house was ours." The porch is holding. Better than the rest.'},
    xs = { {'Она завернула покупку и сказала: «Отец говорил, что вы придёте. Двадцать лет говорил». Отец сидит у окна под пледом и смотрит на вашу дверь без всякой злости, как на погоду.',
            'She wrapped your purchase and said: "Father said you would come. He said it for twenty years." Father sits at the window under a rug and looks at your door without any anger, as at the weather.'},
           {'Через месяц после ваших цен она пришла сама, с тетрадью. «Отец всё записывал. Вот прошлый раз: те же цены и тот же месяц. Вы и тогда сдались к октябрю. Я подожду».',
            'A month after your prices she came herself, with a notebook. "Father wrote everything down. Here is the last time: the same prices and the same month. You gave up by October then too. I shall wait."'} },
    o = { { mark = 'generous', {'Предложить одно дело на двоих', 'Offer to do one job together'}, function(p, s) s.n = 1; befriend(darya(), s.cid, 64); fame(s.cid, 12) end },
          { mark = 'honest', {'Поговорить с отцом', 'Talk to the father'}, function(p, s) s.n = 2; befriend(darya(), s.cid, 56); calm(p, 14) end },
          { {'Вернуться на свою сторону', 'Go back to your side'}, function(p, s) s.n = 3; effect({ mood = -5 }) end } },
    aim = {'Прожить ещё полгода', 'Live half a year more'}, days = 168, done = passed(168) },
  { x = {'Вывески две, а очередь одна: люди переходят улицу, как им удобно. Старик у окна считает покупателей и вечером объявляет счёт. Сегодня ничья.',
         'There are two signs and one queue: people cross the street as it suits them. The old man at the window counts the customers and announces the score in the evening. Today it is a draw.'},
    xs = { [2] = {'Вы говорили со стариком всю зиму, всё больше о крыльце. Весной он сказал: «Тогда, двадцать лет назад, я бы тоже так сделал. Потому и злился». Счёт покупателей он теперь ведёт за обе стороны. Сегодня ничья.',
           'You talked to the old man all winter, mostly about the porch. In spring he said: "Twenty years ago I would have done the same. That is why I was angry." He now counts customers for both sides. Today it is a draw.'},
           [3] = {'Ночью у них обвалилась полка, и вы услышали это через улицу. Утром вы стояли там с молотком раньше, чем решили, что пойдёте. Старик считал гвозди вслух.',
           'At night a shelf fell in their shop, and you heard it across the street. In the morning you stood there with a hammer before you had decided to go. The old man counted the nails aloud.'} },
    o = { { {'Перейти улицу', 'Cross the street'}, function(p, s) closer(6); calm(p, 26) end },
          { {'Повесить общий фонарь', 'Hang one lamp for both'}, function(p, s) fame(s.cid, 14); calm(p, 20) end } } } } end

R.pulse = function() return { t = {'Вторая смена', 'The second shift'},
  { x = {'Врач слушал вас долго, потом попросил помолчать и слушал ещё. «Ничего страшного. Просто оно у вас работает в две смены. Когда вы последний раз ничего не делали?» Вы стали вспоминать, и он записал это в карту.',
         'The doctor listened to you for a long time, then asked for silence and listened more. "Nothing terrible. It simply works two shifts. When did you last do nothing?" You tried to remember, and he wrote that down on the card.'},
    o = { { {'Обещать отдых', 'Promise to rest'}, function(p) calm(p, 6) end },
          { {'Спросить, что будет, если нет', 'Ask what happens if you do not'}, function(p) S.note(L('«Тогда отдохнёте сразу за всё», ответил врач.', '"Then you will rest for all of it at once," said the doctor.')) end } },
    start = here, aim = {'Прожить месяц спокойнее', 'Live more quietly for a month'}, days = 28, done = passed(28) },
  { x = {'Вы сидите на скамейке по назначению врача. Рядом сидит человек, которому назначили то же самое. Через час выяснилось, что он тоже не умеет.',
         'You are sitting on a bench by doctor\'s orders. Beside you sits a man with the same prescription. After an hour it turned out that he cannot do it either.'},
    o = { { {'Учиться вдвоём: завтра в это же время', 'Learn together: tomorrow at the same time'}, function(p, s) s.n = 1; befriend(luka(), s.cid, 58); calm(p, 14) end },
          { {'Кормить голубей строго по расписанию', 'Feed the pigeons strictly by the clock'}, function(p, s) s.n = 2; calm(p, 12) end },
          { mark = 'diligent', {'Починить скамейку', 'Mend the bench'}, function(p, s) s.n = 3; train(8); fame(s.cid, 5) end } },
    aim = {'Прожить так два месяца', 'Go on like this for two months'}, days = 56, done = passed(56) },
  { x = {'Врач послушал снова и позвал коллегу: «Вот, послушайте. Человек научился». Коллега слушал с завистью.',
         'The doctor listened again and called in a colleague: "Here, listen. This one has learned how." The colleague listened with envy.'},
    xs = { [3] = {'Врач послушал снова и вздохнул: «Стучит, как молоток. Что вы делали?» Вы рассказали про скамейку. Он подумал и спросил, не посмотрите ли вы его стул.',
           'The doctor listened again and sighed: "Going like a hammer. What have you been doing?" You told him about the bench. He thought and asked whether you would look at his chair.'} },
    o = { { {'Поблагодарить и пойти пешком', 'Thank him and walk home'}, function(p) effect({ health = 16 }); calm(p, 20) end },
          { {'Посидеть у него ещё немного', 'Sit there a little longer'}, function(p) effect({ health = 10 }); calm(p, 26) end } } } } end

-- Sixty-five and seventy-three ------------------------------------------------------------------------------------
R.voyage = function() return { t = {'Зелёный город', 'The green town'},
  { x = {'В атласе, который вы листали в детстве, город {c} был закрашен зелёным, и вы решили, что он весь зелёный. Так и не проверили. Ноги ещё ходят, поезд тоже. Когда-нибудь одно из двух кончится.',
         'In the atlas you looked at as a child {c} was coloured green, and you decided that the whole town was green. You never checked. Your legs still go, and so does the train. Some day one of the two will stop.'},
    o = { { {'Собрать чемодан', 'Pack a suitcase'}, function(p) calm(p, 8) end },
          { {'Собрать чемодан и взять атлас', 'Pack a suitcase and take the atlas'}, function(p, s) s.n = 1; calm(p, 8) end } },
    start = function(s, cid) s.home = cid; s.cid = near(cid, 5) end, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
  { x = {'Город {c} оказался обычного цвета. Вы сели на площади, огорчились и только потом прочли табличку на скамейке. Её утром покрасили. Теперь вы тоже зелён<ый|ая>.',
         '{c} turned out to be of the ordinary colour. You sat down in the square, disappointed, and only then read the notice on the bench. It was painted this morning. Now you are green too.'},
    o = { { {'Смеяться, пока не придёт маляр', 'Laugh until the painter comes'}, function(p, s) befriend(yefim(), s.cid, 60); calm(p, 24) end },
          { {'Обойти весь город в этом пальто', 'Walk round the whole town in that coat'}, function(p, s) fame(s.cid, 10); calm(p, 20) end } },
    aim = {'Вернуться домой: {h}', 'Go back home: {h}'},
    done = function(p, s) return at(s.home) or S.st.day - s.day >= 168 end },
  { x = {'Дома вас спросили, какой он, город {c}. Вы подумали и честно ответили: зелёный.',
         'At home they asked you what {c} is like. You thought about it and answered truthfully: green.'},
    o = { { {'Закрыть атлас', 'Shut the atlas'}, function(p) calm(p, 30) end },
          { {'Отдать атлас тому, кто помладше', 'Give the atlas to somebody younger'}, function(p) for _, q in ipairs(grand()) do bond(q, 10) end; closer(4); calm(p, 26) end } } } } end

R.memo = function() return { t = {'Тетрадь', 'The notebook'},
  { x = {'Вы купили тетрадь, чтобы записать, как всё было. На первой странице написали «Всё было так» и просидели над ней до вечера.',
         'You bought a notebook to write down how it all was. On the first page you wrote "It was like this" and sat over it until evening.'},
    o = { { {'Начать с начала', 'Begin at the beginning'}, function(p, s) s.n = 1 end },
          { {'Начать с того, что помнится лучше всего', 'Begin with what you remember best'}, function(p, s) s.n = 2; calm(p, 6) end },
          { {'Начать с того, о чём молчали', 'Begin with what you never told'}, function(p, s) s.n = 3 end } },
    start = here, aim = {'Писать два месяца', 'Write for two months'}, days = 56, done = passed(56) },
  { x = {'Начало вышло длинное. К сороковой странице вам всё ещё девять лет, и у вас болит зуб.', 'The beginning came out long. By page forty you are still nine years old, and you have a toothache.'},
    xs = { [2] = {'Лучше всего, оказалось, помнится не главное. Три страницы про суп. Про суп и про то, кто его варил.', 'What you remember best turned out not to be the main thing. Three pages about soup. About the soup, and about who cooked it.'},
           [3] = {'Вы записали то, о чём молчали. Вышло четыре строки. Вы думали, на это уйдёт вся тетрадь.', 'You wrote down what you had never told. It came to four lines. You had thought it would take the whole notebook.'} },
    o = { { mark = 'honest', {'Писать дальше, как было', 'Go on writing it as it was'}, function(p, s) s.n = 1; calm(p, 8) end },
          { {'Кое-что поправить', 'Improve a few things'}, function(p, s) s.n = 2; calm(p, 10) end },
          { {'Вырвать одну страницу', 'Tear out one page'}, function(p, s) s.n = 3; effect({ mood = -4 }) end } },
    aim = {'Дописать: ещё три месяца', 'Finish it: three months more'}, days = 84, done = passed(84) },
  { x = {'Тетрадь попросил сосед. Вернул через неделю и долго стоял в дверях: «Тут и про меня есть. Я не знал, что вы это видели».',
         'A neighbour asked to read the notebook. He brought it back in a week and stood in the doorway for a long time: "I am in it too. I did not know you had seen that."'},
    xs = { [2] = {'В исправленной жизни вы выше ростом и всегда знаете, что ответить. Читается хорошо. Последнюю страницу вы всё-таки написали, как было. Она короче, и её перечитывают.',
           'In the improved life you are taller and always know what to answer. It reads well. The last page you did write as it was. It is shorter, and people go back to it.'},
           [3] = {'Вырванную страницу вы сожгли, а потом записали заново, по памяти. Вышло короче и, кажется, добрее. Теперь она на своём месте.',
           'You burned the page you had torn out, and then wrote it again from memory. It came out shorter and, it seems, kinder. Now it is back in its place.'} },
    o = { { {'Положить в ящик, где найдут', 'Put it in the drawer where it will be found'}, function(p) for _, k in ipairs(kids()) do bond(k, 5) end; calm(p, 28) end },
          { {'Отнести в библиотеку', 'Take it to the library'}, function(p) fame(hero().town, 16); calm(p, 22) end } } } } end

R.apple = function() return { t = {'Яблоня', 'The apple tree'},
  { x = {'На рынке старик продаёт саженец яблони. «Плоды лет через семь». Посмотрел на вас и сбавил цену вдвое. Вы обиделись и заплатили полную.',
         'An old man at the market is selling an apple sapling. "Fruit in seven years or so." He looked at you and halved the price. You took offence and paid in full.'},
    o = { { {'Посадить под окном', 'Plant it under the window'}, function(p, s) s.n = 1; effect({ energy = -8 }); calm(p, 10) end },
          { {'Посадить у школы', 'Plant it by the school'}, function(p, s) s.n = 2; effect({ energy = -8 }); fame(s.cid, 8) end } },
    start = here, aim = {'Подождать, пока саженец перезимует', 'Wait until the sapling has wintered'},
    done = function(_, s) local m = S.month(); return S.st.day - s.day >= 84 and m >= 3 and m <= 6 end },
  { x = {'Зимой саженец погрызли зайцы. Соседи говорят, что не выживет. Про вас они в прошлом году говорили то же самое, вы слышали.',
         'In winter hares gnawed the sapling. The neighbours say it will not live. They said the same about you last year; you heard them.'},
    xs = { [2] = {'Зимой саженец погрызли зайцы, а весной в него попали мячом. Сторож говорит, что не выживет. Школьники поставили вокруг забор из четырёх лыж.',
           'In winter hares gnawed the sapling, and in spring a ball hit it. The caretaker says it will not live. The schoolchildren have put up a fence of four skis around it.'} },
    o = { { {'Обмотать ствол мешковиной', 'Wrap the trunk in sacking'}, function(p) effect({ energy = -8 }); calm(p, 10) end },
          { {'Сказать дереву пару слов', 'Have a word with the tree'}, function(p) calm(p, 14) end } },
    aim = {'Дождаться яблок', 'Wait for the apples'},
    done = function(_, s) local m = S.month(); return S.st.day - s.day >= 336 and m >= 8 and m <= 10 end },
  { x = {'На яблоне одно яблоко. На пять лет раньше срока, кривое и кислое до слёз. Вы съели половину и не поморщились: дерево смотрело.',
         'There is one apple on the tree. Five years early, crooked, and sour enough to make you weep. You ate half and did not pull a face: the tree was watching.'},
    o = { { {'Отдать вторую половину детям', 'Give the other half to the children'}, function(p) for _, q in ipairs(grand()) do bond(q, 8) end; fame(hero().town, 6); calm(p, 28) end },
          { {'Сохранить семечки', 'Keep the seeds'}, function(p) effect({ health = 5 }); calm(p, 28) end } } } } end

R.share = function() return { t = {'Опись', 'The inventory'},
  { x = {'Вы решили составить опись: что у вас есть и кому это нужно. В первом столбце вышло две страницы. Во втором пока одно слово: «спросить».',
         'You decided to draw up an inventory: what you have and who needs it. The first column came to two pages. In the second there is one word so far: "ask".'},
    o = { { {'Спросить', 'Ask'}, function(p, s) s.n = 1 end }, { {'Решить без них', 'Decide without them'}, function(p, s) s.n = 2 end } },
    start = here, aim = {'Закончить опись за месяц', 'Finish the inventory in a month'}, days = 28, done = passed(28) },
  { x = {'Вы спросили. Сервиз не нужен никому. Всем нужна кастрюля с отбитой ручкой, и о ней уже спорят вполголоса.',
         'You asked. Nobody needs the dinner service. Everybody needs the pot with the broken handle, and they are already arguing about it in low voices.'},
    xs = { [2] = {'Вы всё решили без них и проговорились за ужином. Оказалось, сервиз не нужен никому. А о кастрюле с отбитой ручкой никто не решался спросить, но думали все.',
           'You decided it all without them and let it slip at supper. It turned out that nobody needs the dinner service. And nobody had dared to ask about the pot with the broken handle, though everyone had thought of it.'} },
    o = { { {'Варить в ней суп для всех по очереди', 'Cook soup in it for each of them in turn'}, function(p) closer(8); for _, k in ipairs(kids()) do bond(k, 8) end; calm(p, 14) end },
          { mark = 'generous', {'Раздать вещи сейчас, пока видно лица', 'Give things away now, while you can see the faces'}, function(p, s) fame(s.cid, 8); for _, k in ipairs(kids()) do bond(k, 6) end; calm(p, 16) end },
          { {'Продать сервиз', 'Sell the dinner service'}, function(p) p.cash = p.cash + 30 end } },
    aim = {'Прожить два месяца', 'Live two months'}, days = 56, done = passed(56) },
  { x = {'Опись готова. В ней осталась одна строка, вписанная чужой рукой: «Кастрюля. Стоит на плите. Никому не отдавать». Вы не стали исправлять.',
         'The inventory is finished. One line is left in it, written in somebody else\'s hand: "The pot. Stays on the stove. Not to be given to anyone." You did not correct it.'},
    o = { { {'Поставить суп', 'Put the soup on'}, function(p) closer(6); calm(p, 28) end },
          { {'Подписать опись', 'Sign the inventory'}, function(p) calm(p, 22); p.hasRec = true end } } } } end

R.summer = function() return { t = {'Лето с камнями', 'A summer of stones'},
  { x = {'{p} приехал{|а} на всё лето с чемоданом, в котором только камни. «Это коллекция. А у вас какая?»',
         '{p} has come for the whole summer with a suitcase that holds nothing but stones. "It is a collection. What do you collect?"'},
    start = function(s, cid) s.cid = cid; s.k = small(); local g = grand()[s.k]; if g then s.nm, s.f = first({ f = g.f, n = g.n, s = 1 }), g.f and true or nil end end,
    o = { { {'Показать свои вещи', 'Show your own things'}, function(p, s) s.n = 1; bond(grand()[s.k], 8); calm(p, 10) end },
          { {'Пойти искать камни вместе', 'Go and look for stones together'}, function(p, s) s.n = 2; effect({ energy = -8 }); bond(grand()[s.k], 12); calm(p, 12) end },
          { {'Спросить, где рубашки', 'Ask where the shirts are'}, function(p, s) s.n = 3; bond(grand()[s.k], 2) end } },
    aim = {'Прожить месяц лета', 'Live a month of the summer'}, days = 28, done = passed(28) },
  { x = {'{p} спрашивает, правда ли, что вы раньше были молод<ым|ой>, и чем вы это докажете. Фотографий мало. Свидетелей ещё меньше.',
         '{p} asks whether it is true that you used to be young, and how you can prove it. There are few photographs. There are even fewer witnesses.'},
    o = { { {'Добежать до калитки', 'Run to the gate'}, function(p, s) s.n = 1; effect({ energy = -12, health = -1 }); bond(grand()[s.k], 14); calm(p, 16) end },
          { {'Показать шрам и рассказать, откуда он', 'Show a scar and tell where it came from'}, function(p, s) s.n = 2; bond(grand()[s.k], 12); calm(p, 12) end },
          { mark = 'honest', {'Признать, что доказать нечем', 'Admit that there is no proof'}, function(p, s) s.n = 3; bond(grand()[s.k], 8); calm(p, 8) end } },
    aim = {'Дожить до конца лета', 'Live to the end of the summer'}, days = 28, done = passed(28) },
  { x = {'Чемодан уехал легче, чем приехал. На вашем окне остался самый обычный камень и записка: «Это лучший. Если подержать, он тёплый».',
         'The suitcase left lighter than it came. On your window sill there is a most ordinary stone and a note: "This is the best one. If you hold it, it gets warm."'},
    xs = { [3] = {'Чемодан уехал легче, чем приехал. На вашем окне остался камень и записка: «Я проверил{|а}. Вы были. У вас на шкафу лежит рогатка».',
           'The suitcase left lighter than it came. On your window sill there is a stone and a note: "I have checked. You were. There is a catapult on top of your wardrobe."'} },
    o = { { {'Подержать камень', 'Hold the stone'}, function(p, s) bond(grand()[s.k], 6); calm(p, 30) end },
          { {'Послать в ответ свой', 'Send one back'}, function(p, s) bond(grand()[s.k], 12); calm(p, 24) end } } } } end

-- When and which --------------------------------------------------------------------------------------------------
local TURNS = { 35, 43, 50, 58, 65, 73 }
local function owns(kind) for _, a in ipairs(S.Self.assets()) do if a[1] == kind then return true end end end
local function always() return true end
-- a story: who it is for. Those with a condition are twice as likely as the ones that fit everybody
local POOL = {
  { { 'other', always }, { 'loan', always }, { 'grown', child, 2 }, { 'bench', function(h) return h.job end, 2 }, { 'roof', function(h) return not (h.home and h.home.own) end, 1 } },
  { { 'pulse', always }, { 'pupil', function(h) return h.skill >= 50 end, 2 }, { 'oppo', function() return owns('biz') end, 3 },
    { 'chair', function(h)
      -- somebody who came with one bundle, or never knew his father, has no such chair
      if h.noKin or h.origin == 12 then return false end
      for _, q in ipairs(h.pp) do if q.kin == 2 then return false end end
      return true
    end, 1 } },
  { { 'voyage', always }, { 'memo', always }, { 'apple', always }, { 'summer', small, 4 }, { 'share', function(h) return #kids() > 0 or h.cash + h.bank > 400000 end, 1 } },
}
function Story.turn(age) local n = 0; for i, a in ipairs(TURNS) do if age >= a then n = i end end return n end
local function told(h, id) for _, v in ipairs(h.tales or {}) do if v == id then return true end end end
local function pick(h, n)
  if n == 3 and h.origin and h.far0 and not told(h, 'past') then return 'past' end
  if h.sum and small() and not told(h, 'summer') then return 'summer' end
  local l = {}
  for _, e in ipairs(POOL[(n + 1) // 2]) do
    if not told(h, e[1]) and e[2](h) then for _ = 1, e[3] or 1 do l[#l + 1] = e[1] end end
  end
  return l[1] and l[S.rnd(#l)]
end
-- the next story of the later years, if its time has come
function Story.later()
  local st, h = S.st, hero()
  local age = Hero.age()
  local n = age >= TURNS[1] and Story.turn(age) or 0
  if n <= (h.turn or 0) or st.day - h.day0 < 336 then return false end
  local s = st.story
  local o = Story.ORIGINS[h.origin or 0]
  if s and o and o.story == s.id then h.cid0 = s.cid1 or s.cid; if s.ended or s.ch > 1 then h.far0 = true end end
  if s and not s.ended then
    -- a story under way is let finish for two years; then it is put aside and can be gone back to
    if not s.off and age < TURNS[n] + 2 then return false end
    if not st.tale then st.tale = s end
  end
  local id = pick(h, n)
  -- a grandchild comes for the summer when it is summer
  if id == 'summer' and (S.month() < 6 or S.month() > 7) then h.sum = true; return false end
  h.turn, h.sum = n, nil
  if not id then return false end
  h.tales = h.tales or {}; h.tales[#h.tales + 1] = id
  Story.start(id, h.town)
  S.news({ 'Вам {1}. Начинается новая история: {2}.', 'You are {1}. A new story begins: {2}.' }, 0, age, Story.def().t)
  return true
end
-- the pages of an age: ag_1..ag_10 from thirty-five, ag_11..ag_20 from fifty, ag_21..ag_30 from sixty-five
local PER = 10
local function page()
  local h, day = hero(), S.st.day
  if day < (h.agn or 0) then return end
  local age = Hero.age()
  local g = age >= 65 and 2 or age >= 50 and 1 or 0
  local seen, can = h.ag or {}, {}
  h.agn = day + 150 + S.rnd(200)
  for i = g * PER + 1, g * PER + PER do if not seen[i] then can[#can + 1] = i end end
  local i = can[1] and can[S.rnd(#can)]
  if i and S.Echo.push('ag_' .. i, { m = age }) then h.ag = seen; seen[i] = 1 end
end
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or st.way or Scene.waiting() > 0 or Hero.age() < TURNS[1] then return end
  if not Story.later() and not (st.story and st.story.pend and not st.story.off) then page() end
end)
-- whoever goes on has a story of his own; the one put aside was the late hero's
S.on('begin', function() S.st.tale = nil end)
