-- Other words for the pages that come most often. S.vary(key, base, a) answers one text of the page: the usual one
-- first, then each of these in turn, so a text comes back only after all the others were read. The number is kept in
-- the scene (a.vn), so the page does not change while it is looked at.
local S = Sim
local WORDS = S.data({
  -- the hard task of the week, by its game
  hc_field = {
    {'Участок достался самый дальний, а солнце уже за трубой. Хватит на один круг, не на два.', 'You were given the farthest plot, and the sun is already behind the chimney. There is time for one round, not two.'},
    {'Напарник не пришёл. Его половина осталась вам вместе с его шапкой.', 'Your partner did not come. His half is yours now, together with his cap.'},
    {'К вечеру обещали ливень. До первой капли надо пройти всё и нигде не ходить дважды.', 'A downpour is promised by evening. Everything must be done before the first drop, with no step taken twice.'},
    {'Приехал проверяющий и сел на пригорке с биноклем. Смотрит, как вы ходите.', 'An inspector has come and sat on a hillock with field glasses. He is watching how you walk.'},
    {'Начальник поспорил с соседом, что вы управитесь до обеда. Вас он предупредил только что.', 'The boss has bet a neighbour that you will finish by noon. He has only just told you.'},
    {'Вчера всё сделали кое-как, и сегодня надо переделать, пока никто не видел.', 'Yesterday it was done anyhow. Today it must be redone before anybody sees.'},
    {'Тележка скрипит, колесо держится на честном слове. Лишний крюк она не переживёт.', 'The cart creaks and its wheel hangs on by a promise. It will not survive a detour.'},
  },
  hc_lathe = {
    {'Чертёж есть, но на нём круг от стакана, ровно там, где главный размер.', 'There is a drawing, but a glass has left its ring exactly where the main measure was.'},
    {'Сломалась деталь, которую не делают уже двадцать лет. Мастер, что её делал, стоит рядом и сомневается в вас.', 'A part has broken that nobody has made for twenty years. The man who made it stands beside you, doubting.'},
    {'Заказ для часовой башни. Ошибётесь на волос, и весь город будет опаздывать.', 'It is an order for the clock tower. Miss by a hair and the whole town will be late.'},
    {'Начальник принёс обломок в носовом платке и спросил шёпотом: «Такую же можно?»', 'The boss brought a broken piece in a handkerchief and whispered: "Could you make another?"'},
    {'Последний хороший резец. Остальные одолжили, и никто не помнит кому.', 'This is the last good cutter. The others were lent, and nobody remembers to whom.'},
    {'Двое уже запороли по детали и теперь стоят у вас за спиной. Дышат.', 'Two others have already spoiled a part each and now stand behind you. Breathing.'},
  },
  hc_order = {
    {'Карандаш сломался, бумага кончилась, а просьбы нет. Придётся держать всё в голове.', 'The pencil is broken and the paper has run out, but the requests have not. You will have to keep it all in your head.'},
    {'Пришла целая свадьба, и каждый хочет не то, что сосед.', 'A whole wedding has arrived, and each wants something other than his neighbour.'},
    {'Сменщик заболел и оставил записку, кому что нужно. Почерк тоже болел.', 'The one on the other shift fell ill and left a note of who needs what. The handwriting was ill too.'},
    {'Глухой старик, трое детей и дама, которая всё время передумывает. Все сразу.', 'A deaf old man, three children and a lady who keeps changing her mind. All at once.'},
    {'Перепутаете порядок, и двое в очереди подерутся. Они уже разминаются.', 'Mix up the order and two men in the queue will fight. They are limbering up already.'},
    {'Хозяин привёл приятелей и хвастает, что у вас никогда ничего не путают.', 'The owner has brought his friends and boasts that nothing here is ever mixed up.'},
  },
  hc_till = {
    {'Праздник завтра, и весь город вспомнил об этом сегодня в пять часов.', 'The holiday is tomorrow, and the whole town remembered it today at five.'},
    {'Мелочь кончилась, терпение у людей тоже. Остались вы.', 'The small change has run out and so has the patience. Only you are left.'},
    {'Покупатель платит мешком медяков и просит при нём не торопиться.', 'A customer pays with a sack of coppers and asks you not to hurry in front of him.'},
    {'Вчера не сошлось на доллар, и хозяин сел рядом на табурет. С блокнотом.', 'Yesterday a dollar was missing, and the owner has sat down beside you. With a notebook.'},
    {'В очереди спорят, кто за кем стоял. Помирить их может только скорость.', 'The queue is arguing over who stood behind whom. Only speed can make peace.'},
  },
  hc_quiz = {
    {'Приехала комиссия, шесть человек. Двое в ссоре, один глуховат, а место у окна одно.', 'A commission of six has arrived. Two are not on speaking terms, one is hard of hearing, and there is one seat by the window.'},
    {'Надо рассадить экзамен так, чтобы списывать было не у кого. Ученики тоже готовились.', 'The exam must be seated so that there is nobody to copy from. The pupils have made plans too.'},
    {'Общая фотография. Каждый знает, с кем рядом стоять не будет.', 'A group photograph. Everybody knows whom they will not stand next to.'},
    {'Родительское собрание, шесть стульев и четыре старые обиды.', 'A parents\' meeting, six chairs and four old grudges.'},
  },
  hc_seek = {
    {'По старой записи нужное место «напротив дуба». Дуб спилили.', 'According to an old note the place is "opposite the oak". The oak has been cut down.'},
    {'Пропало то, что вчера точно было. Искали все, теперь очередь дошла до вас.', 'Something is missing that was certainly there yesterday. Everyone has looked, and now it is your turn.'},
    {'На карте крестик, а карту складывали столько раз, что крестик попал на сгиб.', 'There is a cross on the map, but the map was folded so often that the cross fell into the crease.'},
    {'Времени на три попытки. Предыдущий искал две недели и советует начать с угла.', 'There is time for three tries. The one before you searched for two weeks and advises starting from the corner.'},
  },
  hc_cut = {
    {'Ночью привезли человека на [1940:телеге. Возница|грузовике. Водитель] мнёт шапку и смотрит только на вас.', 'A man was brought at night [1940:on a cart|in a lorry]. The driver crumples his cap and looks only at you.'},
    {'Случай редкий, в книге о нём полстраницы. Вторую половину кто-то вырвал.', 'It is a rare case, and the book gives it half a page. The other half has been torn out.'},
    {'Свет мигает, руки должны быть твёрдыми. Сестра уже держит лампу.', 'The light flickers and the hands must be steady. The nurse is already holding a lamp.'},
    {'Больной шутит, чтобы вы не волновались. Значит, видно.', 'The patient makes jokes so that you will not worry. So it shows.'},
  },
  hc_dx = {
    {'У больного болит всё, но по очереди. Сегодня очередь спины.', 'Everything hurts the patient, but in turn. Today it is the turn of the back.'},
    {'Троих лечили от разного, а болеют они одинаково.', 'Three people were treated for different things, and they are all ill in the same way.'},
    {'Больной говорит, что здоров. Его привела жена, и она с ним не согласна.', 'The patient says he is well. His wife brought him, and she disagrees.'},
    {'Ребёнок молчит и показывает на живот медведя. Медведь тоже молчит.', 'The child is silent and points at the belly of his toy bear. The bear is silent too.'},
  },
  hc_scale = {
    {'Рецепт написан врачом в поезде. Поезд, видимо, трясло.', 'The prescription was written by a doctor on a train. The train must have been shaking.'},
    {'Нужна одна крупинка сверх, не две. Весы старые и любят, когда с ними не спорят.', 'One grain more is needed, not two. The scales are old and do not like to be argued with.'},
    {'Мать ждёт у окошка и держит пузырёк наготове. Порошка в шкафу осталось на один раз.', 'A mother waits at the window with the bottle ready. There is powder in the cupboard for one try.'},
    {'Две склянки без ярлыков. Одна лечит, другой моют раковину.', 'Two jars without labels. One is a cure, the other is for cleaning the sink.'},
  },
  hc_pipes = {
    {'В подвале вода, в квартирах нет. Жильцы считают, что должно быть наоборот.', 'There is water in the cellar and none in the flats. The tenants think it should be the other way round.'},
    {'Прошлый мастер соединил всё со всем и уехал. Адреса не оставил.', 'The last man connected everything with everything and left town. He left no address.'},
    {'Давление падает, стрелка дрожит. Дрожит и начальник, но он не прибор.', 'The pressure is falling and the needle trembles. So does the boss, but he is not an instrument.'},
    {'Где-то стучит. Дом старый, труб много, стук один.', 'Something knocks somewhere. The house is old, the pipes are many and the knock is one.'},
  },
  hc_ledger = {
    {'В отчёте лишний ноль. Все его видели, и каждый думал, что так надо.', 'There is an extra nought in the report. Everybody saw it, and each thought it was meant to be there.'},
    {'Ревизор уже снял пальто. Разница между столбцами маленькая и очень упрямая.', 'The auditor has taken off his coat. The difference between the columns is small and very stubborn.'},
    {'Прежний счетовод писал семёрки как единицы. Или наоборот, спросить не у кого.', 'The last bookkeeper wrote his sevens like ones. Or the other way round, there is nobody to ask.'},
    {'Три человека вели одну книгу, и каждый по-своему округлял.', 'Three people kept one book, and each rounded in his own way.'},
  },
  hc_truth = {
    {'Четверо пришли сами и рассказали всё. Беда в том, что рассказали они разное.', 'Four people came of their own will and told everything. The trouble is that each told something else.'},
    {'Все были в одной комнате, и никто не видел, кто открыл окно.', 'They were all in one room, and nobody saw who opened the window.'},
    {'Один врёт из страха, один по привычке, двое говорят правду и обижены.', 'One lies out of fear, one out of habit, and two tell the truth and are offended.'},
    {'Свидетели сидят рядком и поправляют друг друга. Пора разбираться.', 'The witnesses sit in a row and correct each other. It is time to sort it out.'},
  },
  hc_tune = {
    {'Солист охрип, публика уже села. В программе написана ваша фамилия, от руки.', 'The soloist has lost his voice and the public is seated. Your name is in the programme, written in by hand.'},
    {'Мелодию напели по памяти, один раз и быстро. Повторить стесняются.', 'The tune was hummed from memory, once and quickly. They are too shy to repeat it.'},
    {'Старый заказчик просит ту самую песню, что играли на его свадьбе. Названия он не помнит.', 'An old customer asks for the song played at his wedding. He does not remember the title.'},
    {'Дирижёр в зале. Сел в последний ряд и думает, что его не видно.', 'The conductor is in the hall. He has taken the last row and thinks nobody can see him.'},
  },
  -- the body and the nerves speak
  care_4 = {
    {'Вы второй раз за день поругались с дверью. Дверь была права.', 'You quarrelled with a door for the second time today. The door was right.'},
    {'Кто-то уронил крышку, и вы придумали три ответа, все обидные. Крышку уронили вы.', 'Somebody dropped a lid and you thought of three replies, all of them rude. It was you who dropped it.'},
    {'Ночью вы лежали и сочиняли письмо человеку, который вас не обижал. Вышло на четыре страницы.', 'At night you lay composing a letter to somebody who had done you no harm. It came to four pages.'},
    {'Знакомые стали говорить с вами тише и короче. Так говорят с собакой, которую ещё не поняли.', 'Friends have begun to speak to you softly and briefly, the way one speaks to a dog one has not yet understood.'},
    {'Вы пересчитали ступеньки, потом фонари, потом свои вдохи. Ничего не сошлось.', 'You counted the steps, then the street lamps, then your own breaths. Nothing added up.'},
    {'Вас спросили, который час, и вы чуть не заплакали. Было без четверти.', 'Somebody asked you the time and you nearly cried. It was a quarter to.'},
  },
  care_3 = {
    {'В животе заиграл марш. Прохожий снял шляпу.', 'Your stomach struck up a march. A passer-by took off his hat.'},
    {'Вам приснился суп. Подробно, с петрушкой.', 'You dreamed of soup. In detail, with parsley.'},
    {'Вы нюхали хлебную лавку с другой стороны улицы, пока вас не попросили отойти.', 'You stood smelling the bakery from across the street until somebody asked you to move on.'},
  },
  care_2 = {
    {'Вы уснули стоя. Никто не заметил, потому что рядом стоял ещё один такой же.', 'You fell asleep standing up. Nobody noticed, because there was another one just like you beside you.'},
    {'Вы посолили чай и выпили. Разницу вы поняли через час.', 'You salted your tea and drank it. An hour later you understood the difference.'},
    {'Лестница сегодня длиннее, чем вчера. Вы посидели на середине, как на вокзале.', 'The stairs are longer today than yesterday. You sat halfway up, as if at a station.'},
    {'Вам что-то говорили, вы кивали. Теперь вы, кажется, что-то обещали.', 'Somebody was talking and you nodded. Now it seems you have promised something.'},
  },
  care_1 = {
    {'Пальто стало велико. Пальто не менялось.', 'Your coat has become too big. The coat has not changed.'},
    {'Соседка посмотрела на вас и молча принесла банку варенья. Так она смотрела только на больных.', 'A neighbour looked at you and silently brought a jar of jam. She only looks that way at the sick.'},
    {'В зеркале кто-то бледный ждал, пока вы отойдёте.', 'Somebody pale in the mirror was waiting for you to move away.'},
  },
  -- what happens at work
  wk_e1 = {
    {'Заказчик стоит в дверях и не уходит. Начальник обещает {1} тому, кто останется на вечер.', 'The customer stands in the doorway and will not leave. The boss promises {1} to whoever stays for the evening.'},
    {'Обещали сдать завтра, а «завтра» оказалось сегодня. За вечер платят {1}.', 'It was promised for tomorrow, and tomorrow turned out to be today. The evening pays {1}.'},
  },
  wk_e2 = {
    {'Новичок в первый же день надел фартук задом наперёд и гордится им. Кому-то надо за ним смотреть.', 'On the first day the new hand put the apron on back to front and is proud of it. Somebody has to keep an eye out.'},
    {'К вам подвели племянника начальника. «Он способный», сказал начальник и быстро ушёл.', 'You were presented with the boss\'s nephew. "He is gifted," said the boss and quickly left.'},
  },
  wk_e3 = {
    {'Готовую работу уже заворачивают, а вы видите, что внутри не так. Больше не видит никто. За такое удерживают {3}.', 'The finished work is being wrapped, and you can see what is wrong inside. Nobody else can. The fine for it is {3}.'},
    {'Кто-то из ночной смены поторопился и ушёл спать. Утром придёт проверка, а с ней и вычет в {3}.', 'Somebody on the night shift hurried and went off to sleep. The inspection comes in the morning, and with it a {3} fine.'},
  },
  wk_e4 = {
    {'Одну и ту же вещь носят через весь двор и обратно. Вы один раз прошли следом и всё поняли.', 'The same thing is carried across the yard and back again. You walked behind it once and understood everything.'},
    {'Вы переставили два ящика, и стало быстрее. Дальше надо либо записать это, либо поставить ящики назад.', 'You moved two boxes and things went faster. Now either write it down or put the boxes back.'},
  },
  wk_e5 = {
    {'В день получки кассир повесил на окошко записку «Скоро буду» и ушёл через двор.', 'On pay day the cashier hung a note on his window, "Back soon", and left through the yard.'},
    {'Вместо денег раздали листок с печатью: «Обязуемся». Самые спокойные уже надевают шапки.', 'Instead of money they handed out a stamped sheet: "We undertake to pay". The calmest are already putting on their caps.'},
    {'Хозяин говорит, что деньги едут. Который день едут, никто не помнит.', 'The owner says the money is on its way. Nobody remembers how many days it has been.'},
  },
  wk_e6 = {
    {'Сосед по смене побелел и сел на пол. Говорит, что посидит минутку. Минутка идёт к концу смены.', 'The one beside you turned pale and sat down on the floor. "Just a minute," they say. The minute is lasting till the end of the shift.'},
    {'Сослуживец пришёл с температурой, потому что дома четверо. Работа из рук валится.', 'A workmate came in with a fever, because there are four to feed at home. Everything slips from their hands.'},
    {'Место рядом пустует, на крючке висит чужая куртка. Норму на двоих никто не отменял.', 'The place next to yours is empty, a jacket hangs on the hook. Nobody has cancelled the quota for two.'},
  },
  wk_e7 = {
    {'Человек с портфелем спросил, где тут выход на случай пожара. Начальник показал на вас.', 'A man with a briefcase asked where the fire exit was. The boss pointed at you.'},
    {'Проверяющий пишет в тетрадь и ни о чём не спрашивает. Потом спрашивает, и сразу у вас.', 'The inspector writes in his notebook and asks nothing. Then he does ask, and he asks you.'},
  },
  wk_e8 = {
    {'Кто-то женится, кто-то уходит на покой, и всё в один вечер. С каждого по $3 и по песне.', 'Somebody is getting married, somebody is retiring, and all on one evening. Each gives $3 and a song.'},
    {'Бухгалтерия принесла пирог, и дальше всё пошло само. Скидываются по $3, вставать рано.', 'The accounts office brought a pie, and the rest followed by itself. Everyone chips in $3, and tomorrow starts early.'},
  },
  wk_e9 = {
    {'В ящике лежит новая машина и письмо от завода: «Поздравляем». Больше в письме ничего нет.', 'In the crate there is a new machine and a letter from its makers: "Congratulations". The letter says nothing else.'},
    {'Теперь всё положено делать по-новому. Как именно, расскажут потом, а делать надо с утра.', 'Everything must now be done the new way. How exactly will be explained later, but it starts this morning.'},
  },
  wk_tof = {
    {'На столе у начальника билет. Билет на ваше имя, город {c}. «Сюрприз», — говорит начальник.', 'There is a ticket on the boss\'s desk. It is in your name, to {c}. "Surprise," says the boss.'},
    {'Тот, кто всегда ездил в город {c}, женился и больше не хочет. Остались вы.', 'The one who always went to {c} has married and no longer wants to. That leaves you.'},
    {'Из города {c} пришла телеграмма в три слова: «Приезжайте. Сами увидите». Начальник смотрит на вас.', 'A telegram of three words came from {c}: "Come. You\'ll see." The boss is looking at you.'},
    {'Карту разложили на столе. Город {c} оказался под чернильницей, поэтому про него и забыли. Надо съездить.', 'The map was spread on the desk. {c} turned out to be under the inkwell, which is why it had been forgotten. Somebody must go.'},
    {'«Дело пустяковое, — говорит начальник. — Город {c}. Прошлый, правда, ещё не вернулся».', '"It is a trifle," says the boss. "The town of {c}. True, the last one has not come back yet."'},
    {'Бухгалтерия нашла деньги на поездку. Город {c}. Ехать надо быстро, пока не нашли, куда их деть.', 'Accounts have found money for a trip. The town is {c}. You must go quickly, before they find another use for it.'},
    {'В городе {c} вас помнят. Кто и за что, не пишут, но просят прислать именно вас.', 'They remember you in {c}. They do not write who or what for, but they ask for you by name.'},
  },
  wk_j1 = {
    {'Начальник уехал на три дня и сказал: «Вы тут за меня». Сказал при всех, и все запомнили.', 'The boss has left for three days and said: "You are in charge." He said it before everybody, and everybody remembered.'},
    {'На столе начальника записка: «Решайте сами». Кому записка, не указано, но стол поставили к вам.', 'There is a note on the boss\'s desk: "Decide for yourselves." It does not say to whom, but the desk has been moved next to yours.'},
  },
  wk_j2 = {
    {'Новенький спрашивает обо всём, даже о том, что вы всегда делали не задумываясь. Вы задумались.', 'The newcomer asks about everything, even things you have always done without thinking. You are thinking now.'},
    {'Вам дали ученика. Он пришёл раньше вас, сел и ждёт, когда начнётся жизнь.', 'You have been given a pupil. The pupil came before you did and is sitting there waiting for life to begin.'},
  },
  wk_j3 = {
    {'По плану дверь открывается в стену. План красивый, в рамке, его делал брат директора.', 'According to the plan the door opens into a wall. The plan is handsome and framed, and the director\'s brother drew it.'},
    {'В бумаге перепутаны метры и сантиметры. Получается очень большой шкаф или очень маленький склад.', 'The paper mixes up metres and centimetres. The result is a very large cupboard or a very small warehouse.'},
  },
  wk_j4 = {
    {'Конторе исполнилось столько лет, что никто не помнит сколько. На торте поставили знак вопроса.', 'The firm is so old that nobody remembers how old. The cake has a question mark on it.'},
    {'Директор сказал: «Без церемоний». Речь у него на шести листах.', 'The director said: "No ceremony." His speech is on six sheets.'},
    {'Наряжали зал всей сменой, и гирлянда упала на бухгалтера. Он сказал, что так и надо.', 'The whole shift decorated the hall, and a garland fell on the accountant. He said that it was meant to be so.'},
  },
  -- what the paper writes about
  wev_flood = {
    {'Река в городе {c} вышла погулять и не вернулась. По главной улице проплыло крыльцо, на крыльце кот.', 'The river in {c} went out for a walk and did not come back. A porch floated down the main street with a cat on it.'},
    {'Ночью в городе {c} звонил колокол. К утру воды по колено, в подвалах по горло.', 'The bell of {c} rang in the night. By morning the water is knee-deep, and neck-deep in the cellars.'},
    {'Дамба у города {c} держалась сорок лет и устала. Люди несут на чердаки стулья, детей и муку.', 'The dam near {c} held for forty years and grew tired. People carry chairs, children and flour up to the attics.'},
    {'Дожди шли девять дней. На десятый в городе {c} поплыли заборы, а за ними и хозяева.', 'It rained for nine days. On the tenth the fences of {c} floated away, and their owners after them.'},
  },
  wev_harvest = {
    {'Хлеб выбило градом за двадцать минут. Старики ходят по полю и молчат.', 'Hail beat down the crops in twenty minutes. The old people walk about the field in silence.'},
    {'Лето стояло сухое, колос пустой. У пекарни очередь с шести утра, булки стали меньше кулака.', 'The summer was dry and the ears are empty. The queue at the bakery begins at six, and the rolls are smaller than a fist.'},
    {'Саранча поела всё и полетела дальше, сытая. Газета советует есть меньше и бодрее.', 'Locusts ate everything and flew on, well fed. The newspaper advises eating less and more cheerfully.'},
  },
  wev_epidemic = {
    {'Колокол в городе {c} звонит второй день. Школу закрыли, дети сначала обрадовались.', 'The bell of {c} has been ringing for two days. The school is closed, and at first the children were glad.'},
    {'В городе {c} здороваются издалека. На окнах белые занавески, доктор спит в [1930:пролётке|машине] между вызовами.', 'In {c} people greet each other from afar. White curtains hang in the windows, and the doctor sleeps between calls.'},
    {'Началось с одной улицы. Теперь в городе {c} кашляют все, даже те, кто не верил.', 'It began in one street. Now everybody in {c} is coughing, even those who did not believe in it.'},
  },
  wev_strike = {
    {'В городе {c} с утра тихо: не гудит ни одна труба. У ворот стоят люди, руки в карманах.', 'It is quiet in {c} this morning: no chimney smokes. People stand at the gates with their hands in their pockets.'},
    {'Урезали расценки, и город {c} не вышел на работу. Ваше место в цепи пока свободно, его держат.', 'Rates were cut and {c} did not go to work. Your place in the line is still free, they are keeping it.'},
  },
  wev_building = {
    {'За городом {c} вбили первый колышек. К вечеру вокруг стояли бараки, столовая и один фотограф.', 'The first peg was driven outside {c}. By evening there were huts around it, a canteen and one photographer.'},
    {'Через город {c} третий день идут подводы с камнем. Берут всех, у кого две руки и хоть одна рукавица.', 'Loads of stone have been passing through {c} for three days. They take anyone with two hands and at least one glove.'},
  },
  wev_fair = {
    {'Площадь города {c} за ночь выросла в шатры. Пахнет пряниками, лошадьми и чужими деньгами.', 'Overnight the square of {c} has grown tents. It smells of gingerbread, horses and other people\'s money.'},
    {'В город {c} привезли колесо обозрения. Сверху видно соседнюю деревню и собственное бельё на верёвке.', 'A big wheel has come to {c}. From the top you can see the next village and your own washing on the line.'},
    {'Ярмарка в городе {c}. Силач гнёт подковы, рядом кузнец их разгибает и продаёт.', 'It is fair time in {c}. A strongman bends horseshoes, and next to him a smith straightens them and sells them.'},
  },
  wev_crisis = {
    {'Биржа упала во вторник. В среду уволили тех, кто не знал, что такое биржа.', 'The exchange fell on Tuesday. On Wednesday those who had never heard of an exchange were dismissed.'},
    {'Лавки пишут на стёклах «Распродажа», потом «Полная распродажа», потом просто «Сдаётся».', 'Shops write "Sale" on their windows, then "Everything must go", then simply "To let".'},
  },
  wev_boom = {
    {'На заборах висят объявления «Требуются», одно поверх другого. Плотники стали выбирать, кому строить.', 'Notices saying "Wanted" hang on the fences, one over another. Carpenters have begun to choose whom to build for.'},
    {'Люди покупают шляпы. Газета считает, что это лучший признак.', 'People are buying hats. The newspaper considers it the best of signs.'},
  },
  -- letters from home
  f_kin_parcel = {
    {'В посылке пирог, завёрнутый в четыре газеты. {n} {написал|написала} на бумажке: «Ешь сразу, а газеты потом прочти».', 'There is a pie in the parcel, wrapped in four newspapers. {n} wrote on a slip: "Eat it at once and read the papers later."'},
    {'Коробка перевязана верёвкой, которую вы помните с детства. Внутри сушёные яблоки, носки и ваш старый шарф: {n} {нашёл|нашла} его за шкафом.', 'The box is tied with a cord you remember from childhood. Inside are dried apples, socks and your old scarf: {n} found it behind the wardrobe.'},
    {'{n} {прислал|прислала} банку грибов и носки. На банке год, на носках заплатка в форме сердца, случайная.', '{n} sent a jar of mushrooms and some socks. The jar has a year on it, the socks have a patch shaped like a heart, by accident.'},
    {'Посылка пришла мятая: мёд, носки и письмо в пятнах мёда. Главное, пишет {n}, что ничего не пролилось.', 'The parcel arrived battered: honey, socks and a letter stained with honey. The main thing, writes {n}, is that nothing leaked.'},
  },
  f_kin_help = {
    {'{n} пишет о погоде две страницы подряд. На третьей выясняется, что погода теперь бывает и в комнате.', '{n} writes about the weather for two whole pages. The third explains that the weather now comes indoors too.'},
    {'«Не беспокойся», начинает письмо {n}. Дальше про крышу, про лестницу и про то, что до крыши оставалось чуть-чуть.', '"Do not worry," begins the letter from {n}. Then come the roof, the ladder, and how the roof was almost within reach.'},
    {'{n} {прислал|прислала} рисунок крыши с точками. Точек одиннадцать. Подпись: «В остальных местах сухо».', '{n} sent a drawing of the roof with dots on it. There are eleven dots. Below it says: "Dry everywhere else."'},
  },
  -- the street
  -- war before there were loudspeakers in the squares
  war_old = { {'На рассвете в город {c} [1930:прискакал верховой, конь в мыле|примчался мотоциклист, весь в пыли]. Границу перешли ночью. Очереди за солью выстроились раньше, чем [1950:писарь|диктор] дочитал до конца.', 'At dawn [1930:a rider came into {c}, his horse in a lather|a motorcyclist tore into {c}, white with dust]. The border was crossed in the night. Queues for salt formed before the [1950:clerk|announcer] had read to the end.'} },
  sw_6 = {
    {'Дорогу загородили трое. Старший вежливо поднял шляпу и показал, что под ней нет ничего доброго.', 'Three men blocked the way. The eldest politely raised his hat and showed there was nothing kind under it.'},
    {'«Закурить не найдётся?» Вы сказали, что нет. «А если вместе поищем?» Их трое.', '"Got a light?" You said no. "And if we look for it together?" There are three of them.'},
    {'Фонарь погас как раз над вами. Рядом кто-то вздохнул, ещё кто-то кашлянул, третий сказал: «Кошелёк».', 'The lamp went out just above you. Somebody sighed, somebody coughed, and a third voice said: "Wallet."'},
  },
  sw_7 = {
    {'Замок цел, а шкаф пуст. На столе записка: «Извините, спешили».', 'The lock is whole and the wardrobe is empty. There is a note on the table: "Sorry, we were in a hurry."'},
    {'Ушли через окно, оставили след на подоконнике. Сорок третий, стоптан внутрь. Цветок аккуратно отставлен.', 'They left through the window and a footprint stayed on the sill. A large one, worn on the inside. The flower pot had been moved aside with care.'},
  },
})
S.WORDS = WORDS
-- how long a page that was seen stays away: twice as long after ten years of a life, three times after twenty
function S.gap(n) return n * (1 + (S.st.day - S.st.hero.day0) // 3360) end
-- The one rule of what comes back: a page already read returns after years * the number of times it was read (first after
-- 8, then after 16 more...), so that late in a life there is silence rather than the same page. mark: it has been shown.
-- State: st.pgs { key = times << 17 | day }
function S.fresh(key, years, mark)
  local st = S.st
  local g = st.pgs or {}
  local v = g[key]
  if mark then st.pgs = g; g[key] = ((v or 0) >> 17) + 1 << 17 | st.day; return true end
  return not v or st.day - (v & 0x1FFFF) >= years * 336 * (v >> 17)
end
function S.vary(key, base, a)
  local list = WORDS:get(key)
  if not list or not a then return base end
  if not a.vn then
    local st = S.st
    st.vary = st.vary or {}
    local n = (st.vary[key] or -1) + 1
    if n > #list then n = 0 end
    st.vary[key], a.vn = n, n
  end
  return list[a.vn] or base
end
