-- The law. Every country has a criminal code of its own; a crime that was noticed opens a case in the country where
-- it was done, and only there is the hero looked for. A case ends in court (acquittal, a fine, a suspended term,
-- prison, prison for life, the gallows), or grows old while he hides abroad. A sentence is served where a prison
-- stands (the country's capital when no town has one). The words are those of the old game (src/09_edu_law.lua,
-- src/54_code.lua, src/21_prison.lua, src/49_court.lua); a year is 336 days here and an old dollar is 40 cents.
--   S.Law.crime(kind, townId, sum, sure) -> true when it was noticed and a case is open
--   S.Law.wanted(nat) -> true while a case is open against the hero in that country
--   S.Law.risk(town) -> how watchful the town is, in words;  S.Law.code(nat) -> the country's code
--   S.Law.open(townId, kind, fine, days, due, sum) opens a case outright;  S.Law.jail(kind, days) locks the hero up
--   h.jail is a table while the hero serves, nil otherwise
local S = Sim
local L, U, Hero, Town, W, K, Scene, A = S.L, S.U, S.Hero, S.Town, S.W, S.K, S.Scene, S.A
local scr, clamp, min, max, F = U.screens, S.clamp, math.min, math.max, S.F
local Law = {}
S.Law = Law
local YEAR, EVER, RATE = 336, 99999, 40
local sums = S.Story and S.Story.sums or function(s) return s end
local function T(p) if type(p) ~= 'table' then return p end return L(p[1], p[2]) end

-- the articles: the name, the usual term in days, 1 = a life was taken, 2 = not forgiven in a war
local KIND = S.data({
  resist = { {'Неподчинение полиции','Resisting the police'}, 10, 0 }, arson = { {'Поджог','Arson'}, 400, 0 },
  murder = { {'Убийство','Murder'}, 5040, 1 }, felony = { {'Тяжкое преступление','Violent felony'}, 5040, 1 },
  armed = { {'Вооружённый налёт','Armed raid'}, 2016, 0 }, raid = { {'Налёт','Assault & raid'}, 672, 0 },
  raid_try = { {'Попытка налёта','An attempted raid'}, 300, 0 }, robbery = { {'Грабёж','Robbery'}, 500, 0 },
  robbery_try = { {'Попытка грабежа','Attempted robbery'}, 120, 0 }, banditry = { {'Разбой и вымогательство','Robbery and extortion'}, 1344, 0 },
  extortion = { {'Вымогательство','Extortion'}, 300, 0 }, threats = { {'Угрозы и вымогательство','Threats and extortion'}, 240, 0 },
  burglary = { {'Кража со взломом','Burglary'}, 270, 0 }, illegal = { {'Нелегальный промысел','Illegal enterprise'}, 300, 0 },
  bribe_try = { {'Подкуп','Attempted bribery'}, 60, 0 }, bribe = { {'Дача взятки','Bribery'}, 150, 0 }, graft = { {'Взятки','Corruption'}, 672, 0 },
  desertion = { {'Дезертирство','Desertion'}, 672, 2 }, carry = { {'Провоз краденого','Carrying stolen goods'}, 60, 0 },
  keep = { {'Хранение краденого','Keeping stolen goods'}, 90, 0 }, confess = { {'Явка с повинной','Confession'}, 200, 0 },
  tip = { {'Донос бывшего подельника','A tip from a former partner'}, 336, 0 }, theft = { {'Кража','Theft'}, 14, 0 },
  escape = { {'Побег','Escape'}, 40, 0 }, treasury = { {'Кража из казны','Theft from the treasury'}, 45, 0 },
  debt = { {'Долг','A debt'}, 7, 0 },
})

-- Prison stories: 1..20 come by turns, `first` and `back` open a sentence, `eve` is the last evening.
-- An option: { label, { what it changes, text } } or, with a test { base, quality, weight, quality, weight }, a second
-- outcome for the day it goes wrong. Changes: resp, guard, dig, days, health, mood, food, cash (cents), skill, lore
local JAIL = S.data({
  { t = {'Пайка', 'The ration'}, x = {'Здоровяк из соседней камеры забрал ваш хлеб и смотрит, что будет. Весь стол тоже смотрит. Ложки замерли.', 'A big man from the next cell took your bread and waits to see what happens. The whole table waits too. Spoons have stopped.'},
    o = { { {'Вернуть силой', 'Take it back'}, { { resp = 16, health = -5, guard = -8 }, {'Вы устояли.', 'You held your ground.'} }, { { resp = -4, health = -16, guard = -8 }, {'Вышло больно.', 'It went badly.'} }, test = { 50, 1, 8 } },
      { {'Отдать и вторую половину', 'Give him the other half too'}, { { food = -14, resp = 6 }, {'Он растерялся. Назавтра принёс сахар.', 'He was taken aback. The next day he brought sugar.'} } },
      { {'Позвать охрану', 'Call the guards'}, { { guard = 10, resp = -16 }, {'Хлеб вернули. Разговоры за столом стихли надолго.', 'The bread was returned. The talk at the table stopped for a long time.'} } } } },
  { t = {'Письмо', 'A letter'}, x = {'Конверт вскрыт и заклеен криво. Почерк знакомый, две строки вымараны чернилами, зато остальное целиком ваше: дома дождь, сосед завёл гуся, вас ждут.', 'The envelope was opened and glued crookedly. The hand is familiar, two lines are blacked out, but the rest is all yours: it rains at home, the neighbour has a goose, they are waiting.'},
    o = { { {'Перечитать и ответить', 'Reread it and answer'}, { { mood = 26 }, {'Ответ вы писали три вечера. Про гуся вышло лучше всего.', 'The answer took three evenings. The part about the goose came out best.'} } },
      { {'Читать вслух камере', 'Read it aloud to the cell'}, { { resp = 8, mood = 8 }, {'За гуся переживали все. Имя ему выбирали голосованием.', 'Everyone worried about the goose. His name was put to a vote.'} } } } },
  { t = {'Обыск', 'The search'}, x = {'Ночью перевернули всю камеру. Под вашим матрасом заточка. Вы видите её впервые, а человек с якорем почему-то смотрит в потолок.', 'At night they turned the whole cell over. Under your mattress is a shiv. You see it for the first time, and the man with the anchor is for some reason studying the ceiling.'},
    o = { { {'Взять на себя', 'Take the blame'}, { { days = 7, resp = 22, guard = -14 }, {'Карцер, холод и кипяток дважды в день. Зато спина теперь прикрыта.', 'The punishment cell, cold, hot water twice a day. But your back is now covered.'} } },
      { {'«Не моё»', '"It is not mine"'}, { { guard = -4, resp = 2, mood = -8 }, {'Не поверили, но и не доказали.', 'They did not believe you, but could not prove it.'} } },
      { {'Показать на соседа', 'Point at your neighbour'}, { { guard = 14, resp = -26, health = -8 }, {'Вас перевели в другую камеру. Слух дошёл туда раньше.', 'You were moved to another cell. The rumour got there first.'} } } } },
  { t = {'Партия с начальником', 'A game with the governor'}, x = {'Начальник тюрьмы ищет, с кем сыграть в шахматы. Все отказались: выиграть опасно, проиграть обидно. Доска уже расставлена.', 'The prison governor wants a chess partner. Everyone refused: winning is dangerous, losing is a shame. The board is set.'},
    o = { { {'Играть честно', 'Play fair'}, { { guard = 16, resp = 8 }, {'Мат на тридцатом ходу. Он молчал минуту, потом попросил реванш.', 'Mate in thirty. He was silent for a minute, then asked for a rematch.'} }, { { guard = 8, mood = 4 }, {'Вы проиграли красиво. Он это оценил.', 'You lost beautifully. He appreciated it.'} }, test = { 40, 4, 10 } },
      { {'Поддаться', 'Let him win'}, { { guard = 10, mood = -4 }, {'Он заметил. Но ему было приятно.', 'He noticed. But he was pleased.'} } },
      { {'Отказаться', 'Refuse'}, { { resp = 5 }, {'В камере одобрили. Доска до вечера стояла пустая.', 'The cell approved. The board stood empty until evening.'} } } } },
  { t = {'Карты из хлеба', 'Cards made of bread'}, x = {'Колода вылеплена из мякиша и подкрашена свёклой. На кону сахар, носки и очередь в душ.', 'The pack is moulded from bread and coloured with beet. At stake are sugar, socks and a place in the shower queue.'},
    o = { { {'Сесть играть', 'Sit down to play'}, { { resp = 8, food = 12 }, {'Вы выиграли пиковую даму и съели её.', 'You won the queen of spades and ate her.'} }, { { food = -8, mood = -4 }, {'Носки ушли. Хорошие были носки.', 'The socks are gone. They were good socks.'} }, test = { 50, 6, 4 } },
      { {'Судить игру', 'Be the judge'}, { { resp = 6, mood = 4 }, {'Судья спит спокойнее всех.', 'The judge sleeps best of all.'} } } } },
  { t = {'Бунт', 'The riot'}, x = {'Из столовой летят миски. Кто-то поджёг матрас, кто-то открыл чужую дверь. Охрана отступила к воротам и строится.', 'Bowls are flying out of the canteen. Someone set fire to a mattress, someone opened a door. The guards fell back to the gate and are forming up.'},
    o = { { {'Увести раненого охранника', 'Pull a wounded guard out'}, { { guard = 30, days = -10, resp = -8, health = -4 }, {'Он пожал вам руку через решётку. Бумаги пошли наверх.', 'He shook your hand through the bars. The papers went upstairs.'} } },
      { {'Запереться и ждать', 'Lock yourself in and wait'}, { { mood = -8 }, {'К утру пахло гарью и кашей.', 'By morning it smelled of smoke and porridge.'} } },
      { {'Быть впереди', 'Be in front'}, { { resp = 28, guard = -30, days = 14, health = -10 }, {'Вы продержались ночь. О ней будут рассказывать дольше.', 'You held out one night. It will be told about for longer.'} } } } },
  { t = {'Грамота', 'Letters'}, x = {'Старик с соседней койки сознался шёпотом: он не умеет читать. Сорок лет ему читали другие, и он подозревает, что врали.', 'The old man on the next bunk confessed in a whisper: he cannot read. For forty years others read to him, and he suspects they lied.'},
    o = { { {'Учить его по вечерам', 'Teach him in the evenings'}, { { skill = 3, resp = 10, mood = 10 }, {'Первым он прочёл свой приговор. Сказал: «Складно написано».', 'The first thing he read was his own sentence. "Nicely put," he said.'} } },
      { {'Читать ему самому', 'Read to him yourself'}, { { resp = 5, mood = 6 }, {'Вы читали честно. Даже скучные места.', 'You read honestly. Even the dull parts.'} } } } },
  { t = {'Предложение', 'An offer'}, x = {'Человек в хорошем пальто пришёл на свидание, хотя вы его не знаете. «Выйдете, отвезёте чемодан. Один раз. А пока вас здесь никто не тронет».', 'A man in a good coat came to visit, though you do not know him. "When you get out, you will carry a suitcase. Once. Until then nobody here will touch you."'},
    o = { { {'Согласиться', 'Agree'}, { { cash = 720, resp = 20, guard = -8, mood = -6 }, {'Вам передали сигареты и чужую фамилию.', 'You were handed cigarettes and somebody else\'s surname.'} } },
      { {'Отказаться', 'Refuse'}, { {}, {'Он не обиделся. Он записал.', 'He was not offended. He made a note.'} } } } },
  { t = {'Крыса Матильда', 'Matilda the rat'}, x = {'Крыса приходит каждый вечер, садится у двери и слушает разговоры. Камера спорит: доносит или скучает.', 'A rat comes every evening, sits by the door and listens. The cell argues whether she informs or is just bored.'},
    o = { { {'Делиться коркой', 'Share a crust'}, { { food = -5, mood = 12 }, {'На третий вечер она принесла пуговицу. От начальника.', 'On the third evening she brought a button. The governor\'s.'} } },
      { {'Учить её носить записки', 'Teach her to carry notes'}, { { resp = 16, mood = 6 }, {'Почта заработала. Берёт сыром.', 'The post is running. She charges cheese.'} }, { { mood = 2 }, {'Записку она съела. Видимо, прочла.', 'She ate the note. Apparently after reading it.'} }, test = { 25, 4, 10 } } } },
  { t = {'Зуб', 'A tooth'}, x = {'У соседа раздуло щёку. Врач будет в четверг, а сегодня пятница. Есть нитка, дверь и шесть советчиков.', 'Your neighbour\'s cheek is swollen. The doctor comes on Thursday; today is Friday. There are a thread, a door and six advisers.'},
    o = { { {'Взяться самому', 'Do it yourself'}, { { skill = 2, resp = 12, mood = -4 }, {'Зуб вылетел в коридор. Охрана подняла тревогу.', 'The tooth flew into the corridor. The guards raised the alarm.'} } },
      { {'Требовать врача', 'Demand a doctor'}, { { guard = -6, resp = 8 }, {'Стучали всей камерой. Врач пришёл в тапках.', 'The whole cell banged. The doctor came in slippers.'} } } } },
  { t = {'Хор', 'The choir'}, x = {'Священник собирает хор к празднику. Теноров нет, есть два взломщика и один очень громкий мошенник.', 'The priest is gathering a choir. There are no tenors, only two burglars and one very loud swindler.'},
    o = { { {'Петь', 'Sing'}, { { skill = 2, guard = 8, mood = 8 }, {'На высокой ноте треснуло стекло. Решётка, к сожалению, нет.', 'A pane cracked on the high note. The bars, sadly, did not.'} } },
      { {'Переворачивать ноты', 'Turn the pages'}, { { guard = 5, mood = 4 }, {'Вы перевернули две сразу. Никто не заметил.', 'You turned two at once. Nobody noticed.'} } } } },
  { t = {'Стук в стене', 'Knocking in the wall'}, x = {'За стеной кто-то выстукивает азбуку. Три ночи подряд одно и то же слово.', 'Someone taps letters behind the wall. The same word for three nights.'},
    o = { { {'Разобрать слово', 'Work the word out'}, { { dig = 12 }, {'«Кирпич третий слева». Кирпич и правда шатается.', '"Third brick from the left." The brick is indeed loose.'} }, { {}, {'Выходит «каша». Возможно, он просто голоден.', 'It says "porridge". Perhaps he is simply hungry.'} }, test = { 20, 4, 12, 6, 6 } },
      { {'Постучать в ответ', 'Knock back'}, { { mood = 14 }, {'Вы обменялись анекдотом. Смеялись оба, через метр кирпича.', 'You traded a joke. Both laughed, through a metre of brick.'} } },
      { {'Сказать охране', 'Tell the guards'}, { { guard = 14, resp = -18 }, {'Стук прекратился. Тишина оказалась хуже.', 'The knocking stopped. The silence was worse.'} } } } },
  { t = {'Повар заболел', 'The cook is ill'}, x = {'Повар слёг, отведав своего. На кухне триста мисок, мешок крупы и половина лука.', 'The cook fell ill after tasting his own. In the kitchen: three hundred bowls, a sack of groats and half an onion.'},
    o = { { {'Встать к котлу', 'Take the cauldron'}, { { skill = 3, resp = 12, food = 18, guard = 6 }, {'Добавки просили даже с вышки.', 'Even the watchtower asked for seconds.'} } },
      { {'Унести лук', 'Carry off the onion'}, { { resp = 6, food = 6 }, {'Его делили ниткой, на восемь.', 'It was divided with a thread, into eight.'} } } } },
  { t = {'Мундир начальника', 'The governor\'s uniform'}, x = {'Начальник растолстел, а смотр завтра. Он стоит в коридоре и держит брюки руками.', 'The governor has grown stout and the parade is tomorrow. He stands in the corridor holding his trousers.'},
    o = { { {'Расставить швы', 'Let out the seams'}, { { skill = 3, guard = 16 }, {'На смотре он дышал. Впервые за год.', 'At the parade he breathed. For the first time in a year.'} } },
      { {'Зашить в подкладку жалобу', 'Sew a complaint into the lining'}, { { resp = 18, guard = -6, mood = 10 }, {'Инспектор нашёл её, когда вешал мундир. Кашу стали солить.', 'The inspector found it while hanging the coat up. They began to salt the porridge.'} } } } },
  { t = {'Двор', 'The yard'}, x = {'На прогулке дали лопаты. Двор маленький, небо большое, охранник мёрзнет сильнее вас.', 'Shovels were handed out at exercise. The yard is small, the sky is large, and the guard is colder than you.'},
    o = { { {'Работать в охотку', 'Work with a will'}, { { health = 4, guard = 6, mood = 8 }, {'Руки вспомнили, что они руки.', 'Your hands remembered they were hands.'} } },
      { {'Слепить начальника', 'Build the governor'}, { { resp = 12, guard = -4, mood = 8 }, {'Вышел похож. Особенно живот. Он сам приходил смотреть.', 'A good likeness, the belly above all. He came to see it himself.'} } } } },
  { t = {'Сосед-судья', 'The judge next door'}, x = {'Новый сосед сам был судьёй. Говорит, что сажал за меньшее, и просит верхнюю койку.', 'The new neighbour used to be a judge. He says he jailed people for less, and asks for the upper bunk.'},
    o = { { {'Уступить за уроки права', 'Give it up for law lessons'}, { { lore = 16, resp = -2 }, {'Он разбирал ваше дело два вечера и нашёл в нём три ошибки. Две ваши.', 'He went through your case for two evenings and found three mistakes. Two of them yours.'} } },
      { {'Устроить ему суд', 'Put him on trial'}, { { resp = 14, mood = 8 }, {'Приговорили к мытью полов. Обжаловать он не стал.', 'He was sentenced to mop the floor. He did not appeal.'} } } } },
  { t = {'Сапоги', 'Boots'}, x = {'Человек уходит на волю и оставляет сапоги. Хорошие, почти без истории. Смотрят на них все.', 'A man is leaving and his boots stay. Good ones, with hardly any history. Everyone is looking at them.'},
    o = { { {'Бороться за них', 'Wrestle for them'}, { { resp = 14, health = -3, mood = 8 }, {'Вы устояли.', 'You held your ground.'} }, { { health = -9, resp = 4 }, {'Вышло больно.', 'It went badly.'} }, test = { 50, 1, 8 } },
      { {'Предложить жребий', 'Propose drawing lots'}, { { resp = 8 }, {'Выиграл человек с деревянной ногой. Он взял один.', 'The man with the wooden leg won. He took one.'} } } } },
  { t = {'Больничка', 'The sick ward'}, x = {'Доктор устал и добрый. «Жалобы есть?» Там чистые простыни и окно на реку.', 'The doctor is tired and kind. "Any complaints?" There are clean sheets there and a window on the river.'},
    o = { { {'Кашлять убедительно', 'Cough convincingly'}, { { health = 10, mood = 12 }, {'Неделя у реки. Пароходы гудели вам лично.', 'A week by the river. The steamers hooted for you personally.'} }, { { guard = -5, mood = -3 }, {'«Кашель театральный, пятый ряд», записал доктор.', '"A stage cough, fifth row," the doctor wrote.'} }, test = { 30, 5, 10 } },
      { {'Помочь ему с больными', 'Help him with the sick'}, { { skill = 3, guard = 10 }, {'Он научил вас бинтовать и молчать.', 'He taught you to bandage and to keep quiet.'} } } } },
  { t = {'Портрет', 'The portrait'}, x = {'Охранник просит нарисовать невесту по описанию. Описание: «красивая».', 'A guard asks you to draw his bride from a description. The description is: "beautiful".'},
    o = { { {'Нарисовать', 'Draw her'}, { { guard = 12, mood = 6 }, {'Невеста сказала, что похожа. Свадьба не отменилась.', 'The bride said it was like her. The wedding was not called off.'} } },
      { {'Взять хлебом вперёд', 'Take payment in bread first'}, { { food = 16, resp = 6 }, {'Рисовали вчетвером. Нос вышел коллективный.', 'Four of you drew it. The nose was a joint effort.'} } } } },
  { t = {'Птица в коридоре', 'A bird in the corridor'}, x = {'В корпус залетела галка и не может найти выход. Вся тюрьма болеет за неё молча.', 'A jackdaw flew into the block and cannot find the way out. The whole prison is silently on her side.'},
    o = { { {'Выпустить через окно прачечной', 'Let her out by the laundry window'}, { { mood = 14, resp = 6 }, {'Улетела. В тот вечер никто не ругался.', 'She flew. Nobody swore that evening.'} } },
      { {'Запомнить, где окно', 'Remember where the window is'}, { { dig = 10, mood = 4 }, {'Птица показала дорогу. Осталось стать тоньше.', 'The bird showed the way. All that remains is to be thinner.'} } } } },
  { t = {'Чужая посылка', 'Someone else\'s parcel'}, x = {'Вам отдали посылку на чужую фамилию. Внутри носки, сало и пирог с надписью «Коленьке». Коленьку перевели в марте.', 'They gave you a parcel in another name. Inside are socks, bacon and a pie that says "For Nicky". Nicky was moved in March.'},
    o = { { {'Послать следом за ним', 'Send it on after him'}, { { resp = 12, guard = 4, mood = 6 }, {'Пирог вы оставили: не доехал бы. Носки дошли.', 'You kept the pie: it would not have lasted. The socks got there.'} } },
      { {'Разделить на камеру', 'Share it with the cell'}, { { food = 24, resp = 8 }, {'Ели молча. Потом хором сказали: «Спасибо, мама».', 'You ate in silence. Then said all together: "Thank you, Mother."'} } } } },
  { t = {'Окно', 'The window'}, x = {'Камеру красят, и на два дня вас перевели в другую. Там окно. Не щель, а окно: видно трубу, угол базара и женщину, которая вешает бельё.', 'Your cell is being painted, and for two days you are in another. It has a window. Not a slit, a window: one can see a chimney, a corner of the market and a woman hanging out washing.'},
    o = { { {'Смотреть оба дня', 'Look for two days'}, { { mood = 24 }, {'К вечеру вы знали, что у неё трое детей и нет прищепок.', 'By evening you knew she had three children and no clothes pegs.'} } },
      { {'Выстрогать прищепку и бросить', 'Whittle a peg and throw it'}, { { mood = 14, resp = 5, skill = 1 }, {'Долетела. На следующий день она повесила рубашку отдельно, рукавом к вам.', 'It got there. The next day she hung one shirt apart, a sleeve towards you.'} }, { { mood = 6, guard = -4 }, {'Прищепка попала в караульного. Он искал снайпера до ужина.', 'The peg hit the sentry. He looked for the sniper until supper.'} }, test = { 45, 2, 7 } } } },
  { t = {'Перепись', 'The census'}, x = {'Пришёл человек с анкетой: переписывают всех. В графе «место жительства» он поднял глаза и стал ждать, что вы скажете.', 'A man came with a form: everyone is being counted. At "place of residence" he looked up and waited for what you would say.'},
    o = { { {'«Временно здесь»', '"Here for the time being"'}, { { mood = 14, guard = 3 }, {'Так и записал. Временно. Вы перечитали слово дважды.', 'He wrote it just so. For the time being. You read the words twice.'} } },
      { {'Назвать домашний адрес', 'Give your home address'}, { { mood = 18, resp = 3 }, {'Вы назвали улицу, дом и какая ступенька скрипит. Ступеньку он тоже внёс.', 'You named the street, the house and which step creaks. He put the step in too.'} } } } },
  { t = {'Прогулка под дождём', 'Exercise in the rain'}, x = {'На прогулке хлынул дождь. Охрана ушла под навес и машет: внутрь. Никто не двинулся. Сорок человек стоят с поднятыми лицами.', 'Rain came down during exercise. The guards went under the roof and wave: inside. Nobody moved. Forty men stand with their faces up.'},
    o = { { {'Стоять со всеми', 'Stand with the rest'}, { { mood = 20, health = -3, resp = 6 }, {'Простудились одиннадцать человек. Не пожалел никто.', 'Eleven caught cold. Nobody was sorry.'} } },
      { {'Увести старика, он кашляет', 'Take the old man in, he is coughing'}, { { resp = 10, guard = 8, mood = 6 }, {'Он шёл и держал ладонь наружу, до самой двери.', 'He walked with his palm held out, right up to the door.'} } } } },
  -- for those who have been inside for a year and longer (0.46)
  { t = {'Новенький', 'The new man'}, x = {'Привели мальчишку. Он сел на край койки в пальто и спрашивает, скоро ли обед. Ему дали четыре года. Все смотрят на вас: вы здесь дольше.', 'They brought in a boy. He sat on the edge of the bunk in his coat and asked if lunch was soon. He got four years. Everyone looks at you: you have been here longer.'},
    o = { { {'Объяснить, как тут живут', 'Explain how one lives here'}, { { resp = 8, mood = 10 }, {'К вечеру он снял пальто.', 'By evening he had taken off the coat.'} } },
      { {'Отдать ему свой обед', 'Give him your lunch'}, { { food = -10, resp = 10, mood = 6 }, {'Он съел и заплакал. Суп тут ни при чём.', 'He ate and wept. It was not about the soup.'} } },
      { {'Отвернуться', 'Turn away'}, { { mood = -4, resp = -3 }, {'Он сидел в пальто три дня.', 'He sat in his coat for three days.'} } } } },
  { t = {'Дерево за стеной', 'The tree behind the wall'}, x = {'Когда вас привели, за стеной торчал прутик. Сегодня над стеной показалась макушка. В ней кто-то строит гнездо.', 'When you were brought here there was a twig behind the wall. Today its crown showed above the wall. Somebody is building a nest in it.'},
    o = { { {'Смотреть каждый день', 'Watch it every day'}, { { mood = 16 }, {'Птенцов было четверо. Весь двор спорил, кто полетит первым.', 'There were four chicks. The whole yard argued over which would fly first.'} } },
      { {'Не смотреть: так легче', 'Do not look: it is easier'}, { { mood = -2, resp = 4 }, {'Вам всё равно рассказывали. Каждый вечер.', 'They told you about it anyway. Every evening.'} } } } },
  { t = {'Охранник на пенсию', 'The guard retires'}, x = {'Старый охранник сегодня дежурит в последний раз. «Я тут отсидел дольше вас», — говорит он и угощает папиросой через решётку.', 'The old guard is on duty for the last time. "I have done more time here than you," he says and offers a cigarette through the bars.'},
    o = { { {'Поздравить с освобождением', 'Congratulate him on his release'}, { { guard = 10, mood = 8 }, {'Он засмеялся и забыл запереть. Потом вернулся и извинился.', 'He laughed and forgot to lock up. Then he came back and apologised.'} } },
      { {'Попросить передать письмо', 'Ask him to carry a letter'}, { { mood = 14, guard = -3 }, {'Письмо дошло без цензуры, впервые. Там ни одной вымаранной строки.', 'The letter arrived uncensored, for the first time. Not a line was blacked out.'} } } } },
  { t = {'Зарубки', 'The notches'}, x = {'Белили стены и закрасили ваши зарубки. Сколько дней прошло, теперь знает только канцелярия.', 'They whitewashed the walls and painted over your notches. Only the office now knows how many days have passed.'},
    o = { { {'Начать считать заново', 'Start counting again'}, { { mood = 8 }, {'Первая зарубка вышла самой красивой.', 'The first notch was the handsomest.'} } },
      { {'Больше не считать', 'Stop counting'}, { { mood = 5, resp = 5 }, {'Дни стали просто днями. Некоторые даже хорошими.', 'The days became simply days. Some of them even good.'} } },
      { {'Написать в канцелярию', 'Write to the office'}, { { lore = 2, guard = 4 }, {'Ответили через месяц: «Много».', 'The answer came in a month: "Many."'} } } } },
  { t = {'Мир снаружи', 'The world outside'}, x = {'В обрывке газеты реклама вещи, которой вы никогда не видели. Все спорят, для чего она. На картинке дама счастлива.', 'A scrap of newspaper has an advertisement for a thing you have never seen. Everyone argues about what it is for. The lady in the picture is happy.'},
    o = { { {'«Это для супа»', '"It is for soup"'}, { { resp = 6, mood = 8 }, {'Проголосовали: для супа. Новенький знал правду и промолчал.', 'It was put to the vote: for soup. The new man knew the truth and kept quiet.'} } },
      { {'Спросить новенького', 'Ask the new man'}, { { lore = 1, mood = -3 }, {'Он объяснил. Вы поняли каждое слово отдельно.', 'He explained. You understood each word separately.'} } } } },
  { t = {'Огород', 'The kitchen garden'}, x = {'Во дворе разрешили вскопать грядку: метр на два. Семена одни, и какие, никто не знает.', 'They have allowed a bed to be dug in the yard: one metre by two. There is one packet of seeds, and nobody knows of what.'},
    o = { { {'Копать', 'Dig'}, { { health = 6, mood = 12, food = 6 }, {'Выросла редиска. Делили по-честному, с понятыми.', 'It was radishes. They were shared out fairly, before witnesses.'} } },
      { {'Сторожить по ночам', 'Guard it at night'}, { { resp = 8, guard = 3 }, {'Воровать пришли двое. Редиску не тронули: поливали.', 'Two came at night. They did not touch the radishes: they were watering them.'} } } } },
  { t = {'Чужое письмо', 'Somebody else\'s letter'}, x = {'Сосед не умеет читать. Ему пришло письмо, и он просит вас. В письме написано, что ждать его больше не будут.', 'Your neighbour cannot read. A letter came for him and he asks you. The letter says that nobody will be waiting for him any more.'},
    o = { { {'Прочесть как есть', 'Read it as it is'}, { { mood = -6, resp = 9 }, {'Он кивнул. Ночью сказал в темноту: «Спасибо, что не соврали».', 'He nodded. At night he said into the dark: "Thank you for not lying."'} } },
      { {'Прочесть другое', 'Read something else'}, { { mood = 4 }, {'Вы сочинили корову и сестру. Он просил перечитать корову.', 'You made up a cow and a sister. He asked for the cow again.'} } },
      { {'Научить его читать', 'Teach him to read'}, { { mood = 8, resp = 6, lore = 1 }, {'К весне он прочёл сам. И сел писать ответ, печатными буквами.', 'By spring he read it himself. Then he sat down to write an answer, in capitals.'} } } } },
  { t = {'Последняя страница', 'The last page'}, x = {'Во всех романах тюремной библиотеки вырвана последняя страница. Третий вечер камера спорит, кто убил садовника, и вы один дочитали до места, где это почти ясно.', 'The last page has been torn out of every novel in the prison library. For three evenings the cell has argued over who killed the gardener, and you alone have read as far as the place where it is almost clear.'},
    o = { { {'Сочинить конец', 'Make up an ending'}, { { resp = 10, mood = 10 }, {'Убил дворецкий, но из жалости. Камера плакала. Теперь вам носят все книги подряд.', 'It was the butler, but out of pity. The cell wept. Now they bring you every book there is.'} } },
      { {'Сказать честно: «Не знаю»', 'Say honestly: "I do not know"'}, { { mood = 5, lore = 1 }, {'Спор пошёл на второй месяц и перешёл в право. Садовника почти оправдали.', 'The argument went into its second month and turned to law. The gardener was nearly acquitted.'} } } } },
  { t = {'Комиссия', 'The commission'}, x = {'Приехала комиссия и спрашивает, есть ли жалобы. За спиной комиссии стоит начальник и улыбается вам одному.', 'A commission has come to ask if there are any complaints. Behind it stands the governor, smiling at you alone.'},
    o = { { {'«Есть: суп»', '"Yes: the soup"'}, { { resp = 14, guard = -8, food = 8 }, {'Суп улучшили. Начальник улыбается теперь реже.', 'The soup got better. The governor smiles less now.'} } },
      { {'«Жалоб нет»', '"No complaints"'}, { { guard = 9, resp = -5 }, {'Комиссия записала и уехала обедать. Не сюда.', 'The commission wrote it down and went to lunch. Not here.'} } },
      { {'Пожаловаться на погоду', 'Complain about the weather'}, { { mood = 10, resp = 5 }, {'Записали и это. Весной ответили: принимаются меры.', 'They wrote that down too. In spring the answer came: measures are being taken.'} } } } },
  { t = {'Годовщина', 'The anniversary'}, x = {'Сегодня ровно столько-то лет, как вас привели. Кто-то из камеры помнит дату лучше вас и подарил пуговицу.', 'It is some round number of years today since you were brought in. Somebody in the cell remembers the date better than you do and gave you a button.'},
    o = { { {'Пришить её', 'Sew it on'}, { { mood = 12 }, {'Пальто теперь застёгивается. Осталось дождаться погоды.', 'The coat buttons up now. All that is left is to wait for the weather.'} } },
      { {'Поставить на неё в карты', 'Stake it at cards'}, { { resp = 10, mood = 5 }, {'Вы выиграли вторую.', 'You won another.'} }, { { resp = 3, mood = -3 }, {'Пуговица ушла по этапу раньше вас.', 'The button was moved to another prison before you were.'} }, test = { 45, 4, 8, 6, 4 } } } },
  first = { t = {'Камера', 'The cell'}, x = {'Дверь закрылась так, будто навсегда. Шесть коек, пять пар глаз. Старший, с наколотым якорем, кивает на место у двери: «Новенький спит на сквозняке. Или есть что сказать?»', 'The door shut as if for good. Six bunks, five pairs of eyes. The eldest, with an anchor tattoo, nods at the place by the door: "The new one sleeps in the draught. Or have you something to say?"'},
    o = { { {'Лечь у двери', 'Take the place by the door'}, { { guard = 4, health = -3, resp = 2 }, {'Неделю вы изучали сквозняк. Он приходил ровно в три.', 'For a week you studied the draught. It came at three sharp.'} } },
      { {'Рассказать историю', 'Tell a story'}, { { resp = 10, mood = 6 }, {'Слушали до утра. Место дали у окна: за продолжение.', 'They listened till dawn. You got the place by the window, for the sequel.'} } },
      { {'«Есть: подвинься»', '"Yes: move over"'}, { { resp = 18, health = -4, guard = -6 }, {'Вы устояли.', 'You held your ground.'} }, { { resp = 4, health = -14, guard = -6 }, {'Вышло больно.', 'It went badly.'} }, test = { 50, 1, 8 } } } },
  back = { t = {'Снова здесь', 'Here again'}, x = {'Старший с якорем даже не удивился. «Койку держали. Подушку, правда, проиграли». На стене всё ещё ваши зарубки.', 'The eldest with the anchor was not even surprised. "We kept your bunk. The pillow we lost at cards." Your notches are still on the wall.'},
    o = { { {'Обнять старших', 'Embrace the old hands'}, { { resp = 12, mood = 4 }, {'Вам налили чаю, чёрного, как приговор.', 'They poured you tea as black as a sentence.'} } },
      { {'Отыграть подушку', 'Win the pillow back'}, { { resp = 14, mood = 6 }, {'Подушка вернулась, и с ней одеяло.', 'The pillow came back, and a blanket with it.'} }, { { resp = 2, food = -6 }, {'Теперь и одеяло не ваше.', 'Now the blanket is not yours either.'} }, test = { 35, 4, 8, 6, 4 } },
      { {'Лечь лицом к стене', 'Lie facing the wall'}, { { mood = 4, guard = 4 }, {'Зарубки пришлось продолжить.', 'The notches had to go on.'} } } } },
  eve = { t = {'Последний вечер', 'The last evening'}, x = {'Охранник принёс чай в стакане, а не в кружке, и долго не уходил. Завтра утром. За окном кто-то учится играть на гармони.', 'The guard brought tea in a glass instead of a mug and stayed a while. Tomorrow morning. Outside somebody is learning the accordion.'},
    o = { { {'Написать домой', 'Write home'}, { { mood = 30 }, {'Письмо вышло длинным. Про завтра там ни слова.', 'The letter came out long. There is not a word in it about tomorrow.'} } },
      { {'Слушать гармонь', 'Listen to the accordion'}, { { mood = 15 }, {'К ночи мелодия получилась.', 'By night the tune came right.'} } } } },
  acts = { { {'Сидеть тихо','Keep quiet'}, {'нервы спокойнее, охрана довольна','calmer nerves, the guards are pleased'} },
    { {'Работать в цехе','Work in the shop'}, {'$1 в день, охрана +, растёт умение','$1 a day, guards +, the craft grows'} },
    { {'Библиотека','The library'}, {'право и наука растут, нервы спокойнее','law and science grow, calmer nerves'} },
    { {'Двор и гири','The yard and weights'}, {'сила и умение драться, здоровье','strength and fighting, health'} },
    { {'Держаться блатных','Stay with the gang'}, {'уважение +, охрана -, полезные знакомства','respect +, guards -, useful contacts'} },
    { {'Готовить побег','Prepare an escape'}, {'лаз растёт, но могут поймать: срок +10%','the tunnel grows, but if caught: term +10%'} } },
})

-- The six court cases of the old game and the words of its two court games, for whoever plays them
-- (S.Games.plead, S.Games.judge). A case: 1 who, 2 a woman, 3 age, 4 gravity, 5 the charge, 6 four pieces of evidence,
-- 7 the witness for the prosecution, 8 the witness for the defence: name, four statements, which one may be a lie,
-- the evidence that breaks it, the honest version
local CASES = S.data({
  { {'Фёдор Кряж','Fedor Kryazh'}, false, 52, 1, {'Увёл с площади бронзового осла. Осёл весит как настоящий.','Made off with a bronze donkey from the square. It weighs as much as a real one.'},
    { { {'Тачка Кряжа','Kryazh\'s barrow'}, {'Колесо смазали вчера, на ободе бронзовая пыль.','The wheel was greased yesterday, there is bronze dust on the rim.'} }, { {'Лунный календарь','The moon calendar'}, {'В ту ночь новолуние: ни зги не видно.','A new moon that night: pitch dark.'} },
      { {'Шапка','A cap'}, {'Такие шапки продают на рынке сотнями.','Caps like this are sold by the hundred at the market.'} }, { {'Колея','Wheel tracks'}, {'Ведёт от площади к реке и обрывается.','Leads from the square to the river and stops.'} } },
    { {'Дворник','The sweeper'}, { {'Я подметал площадь около полуночи.','I was sweeping the square around midnight.'}, {'Осёл уехал на тачке, она скрипела.','The donkey left on a barrow, which creaked.'}, {'При полной луне я ясно видел лицо Кряжа.','By the full moon I clearly saw Kryazh\'s face.'}, {'Утром осла уже не было.','By morning the donkey was gone.'} }, 3, 2, {'Лица я не видел, только шапку, как у Кряжа.','I did not see a face, only a cap like Kryazh\'s.'} },
    { {'Жена Кряжа','Kryazh\'s wife'}, { {'Муж весь вечер чинил крышу.','My husband mended the roof all evening.'}, {'Тачку он не трогал: она сломана с весны.','He never touched the barrow: it has been broken since spring.'}, {'В десять мы пили чай с соседкой.','At ten we had tea with the neighbour.'}, {'Ночью он храпел, как всегда.','At night he snored as usual.'} }, 2, 1, {'Тачку брал сосед, вернул утром.','The neighbour borrowed the barrow and brought it back in the morning.'} } },
  { {'Клара Мюллер','Clara Muller'}, true, 44, 2, {'Продавала билеты на конец света. Конец не наступил, деньги не вернула.','Sold tickets to the end of the world. It did not come, and the money was not returned.'},
    { { {'Квитанция типографии','A printer\'s receipt'}, {'Афиши заказаны 3 мая, подпись Клары, в городе.','Posters ordered on 3 May, signed by Clara, in town.'} }, { {'Табличка киоска','The kiosk sign'}, {'«По средам закрыто».','"Closed on Wednesdays".'} },
      { {'Билет','A ticket'}, {'На обороте печать «Общество астрономов».','On the back, a stamp: "Society of Astronomers".'} }, { {'Афиша','The poster'}, {'«Конец света 12 мая. Вход $1».','"End of the world, 12 May. Entry $1".'} } },
    { {'Покупатель','A buyer'}, { {'Афишу я увидел у вокзала.','I saw the poster at the station.'}, {'Купил билет у неё лично, в среду, в киоске.','I bought the ticket from her in person, on Wednesday, at the kiosk.'}, {'Двенадцатого ждал до ночи. Ничего.','On the twelfth I waited till night. Nothing.'}, {'Деньги мне не вернули.','I did not get my money back.'} }, 2, 2, {'Купил билет в киоске, продавца не разглядел.','I bought the ticket at the kiosk; I did not see the seller.'} },
    { {'Сестра Клары','Clara\'s sister'}, { {'Клара добрая, кормит голубей.','Clara is kind, she feeds the pigeons.'}, {'Всю весну она жила у меня у моря и не уезжала.','All spring she lived with me by the sea and never left.'}, {'Об астрономах она не знает ничего.','She knows nothing about astronomers.'}, {'Денег у неё и сейчас нет.','She has no money even now.'} }, 2, 1, {'В город она ездила один раз, к зубному врачу.','She went to town once, to the dentist.'} } },
  { {'Роман Стригун','Roman Strigun'}, false, 33, 4, {'Ограбил банк и застрелил сторожа. Взял ровно на новую шляпу.','Robbed a bank and shot the watchman. Took just enough for a new hat.'},
    { { {'Револьвер Романа','Roman\'s revolver'}, {'Ржавый насквозь, не стрелял лет двадцать.','Rusted through, not fired in twenty years.'} }, { {'Часы банка','The bank clock'}, {'Остановлены пулей в 22:40.','Stopped by a bullet at 22:40.'} },
      { {'Расписание','The timetable'}, {'Последний поезд из Заречья приходит в 23:30.','The last train from Zarechye arrives at 23:30.'} }, { {'Шляпа','A hat'}, {'Размер 62, найдена у банка.','Size 62, found by the bank.'} } },
    { {'Кассир','The cashier'}, { {'Грабитель вошёл перед закрытием.','The robber came in before closing.'}, {'Он застрелил сторожа вот из этого ржавого револьвера.','He shot the watchman with this very rusty revolver.'}, {'Убегая, он потерял шляпу.','Running away, he lost his hat.'}, {'Голос у него был низкий.','His voice was low.'} }, 2, 1, {'Он стрелял из чего-то новенького, блестящего.','He fired something new and shiny.'} },
    { {'Сестра Романа','Roman\'s sister'}, { {'Роман ездил в Заречье к тётке.','Roman went to Zarechye to see our aunt.'}, {'Вернулся последним поездом в девять вечера.','He came back on the last train at nine in the evening.'}, {'Сразу лёг и не выходил.','Went straight to bed and did not go out.'}, {'Шляпы он не носит, ему не идёт.','He never wears hats, they do not suit him.'} }, 2, 3, {'Вернулся последним поездом, около полуночи, весь в саже.','He came back on the last train, near midnight, covered in soot.'} } },
  { {'Агата Вереск','Agatha Veresk'}, true, 61, 2, {'Подсыпала соль в варенье соперниц на ярмарке. Трое судей в больнице.','Put salt in her rivals\' jam at the fair. Three judges are in hospital.'},
    { { {'Протокол','The record'}, {'Банки опечатали в 11. Все печати целы.','The jars were sealed at 11. All seals are intact.'} }, { {'Снимок с ярмарки','A photograph of the fair'}, {'Агата в платке у столов. Снимок не цветной.','Agatha in a headscarf by the tables. Black and white.'} },
      { {'Лавочник','The grocer'}, {'В пятницу соль купила женщина в синем платке.','On Friday a woman in a blue scarf bought salt.'} }, { {'Рецепт победительницы','The winner\'s recipe'}, {'Малина, сахар и щепотка соли.','Raspberries, sugar and a pinch of salt.'} } },
    { {'Судья конкурса','The jam judge'}, { {'Мы пробовали по ложке из каждой банки.','We tasted a spoonful from every jar.'}, {'В три часа нам стало плохо.','At three o\'clock we felt ill.'}, {'В час дня я видел, как Агата вскрыла чужую банку.','At one o\'clock I saw Agatha open somebody else\'s jar.'}, {'Её банка была единственной сладкой.','Hers was the only sweet jar.'} }, 3, 1, {'Утром Агата крутилась у чужих банок, до печатей.','In the morning Agatha hung about other jars, before the seals.'} },
    { {'Подруга Агаты','Agatha\'s friend'}, { {'Агата варит варенье сорок лет.','Agatha has made jam for forty years.'}, {'Платков она не носит, у неё от шерсти чих.','She never wears scarves, wool makes her sneeze.'}, {'Соперниц она жалеет.','She feels sorry for her rivals.'}, {'Приз ей не нужен, нужна слава.','She does not need the prize, only the glory.'} }, 2, 2, {'Платков у неё пять, все синие, как у всех.','She has five scarves, all blue, like everybody\'s.'} } },
  { {'Тихон Грач','Tikhon Grach'}, false, 27, 1, {'Украл любимого гуся мэра. Гусь пропал во вторник.','Stole the mayor\'s favourite goose. It vanished on Tuesday.'},
    { { {'Перо','A feather'}, {'Серое, гусиное, из кармана Грача.','Grey, a goose feather, from Grach\'s pocket.'} }, { {'Ветеринар','The vet'}, {'Гусь мэра белый, без единого пятна.','The mayor\'s goose is white, without a spot.'} },
      { {'Мост','The bridge'}, {'Закрыт на ремонт с понедельника.','Closed for repairs since Monday.'} }, { {'Чек из [1950:трактир|бар]а','A [1950:tavern|bar] bill'}, {'Грач, вторник: щи и пирог, 14:10.','Grach, Tuesday: soup and pie, 14:10.'} } },
    { {'Сторож мэра','The mayor\'s watchman'}, { {'Гусь гулял у пруда до обеда.','The goose walked by the pond until lunch.'}, {'Во вторник Грач нёс белого гуся через мост.','On Tuesday Grach carried a white goose over the bridge.'}, {'Гусь кричал «га», я узнал голос.','The goose cried "honk", I knew the voice.'}, {'Потом я пошёл к мэру.','Then I went to the mayor.'} }, 2, 3, {'Во вторник Грач крутился у пруда с мешком.','On Tuesday Grach was hanging about the pond with a sack.'} },
    { {'Трактирщик','The innkeeper'}, { {'Грач у меня постоянный.','Grach is my regular.'}, {'Во вторник сидел с утра до ночи и ничего не заказывал.','On Tuesday he sat from morning to night and ordered nothing.'}, {'Гуся я при нём не видел.','I saw no goose with him.'}, {'Мешок? Он всегда с мешком.','A sack? He always has a sack.'} }, 2, 4, {'Во вторник пришёл к обеду, съел щи и ушёл в три.','On Tuesday he came at lunch, had soup and left at three.'} } },
  { {'Нина Ласточкина','Nina Lastochkina'}, true, 38, 3, {'Подожгла шляпную лавку соперника. Сгорели сорок шляп.','Set fire to a rival\'s hat shop. Forty hats burned.'},
    { { {'Пожарные','The firemen'}, {'Огонь начался в подвале. Окон в подвале нет.','The fire started in the cellar. The cellar has no windows.'} }, { {'Ключ от подвала','The cellar key'}, {'Один, висит у хозяина на шее.','There is one, it hangs on the owner\'s neck.'} },
      { {'Сводка погоды','The weather report'}, {'Всю ночь лил дождь.','It rained all night.'} }, { {'Билет в синематограф','A cinema ticket'}, {'На 21:00, на имя Нины, надорван.','For 21:00, in Nina\'s name, torn.'} } },
    { {'Хозяин лавки','The shop owner'}, { {'Мы с Ниной давно в ссоре.','Nina and I have quarrelled for years.'}, {'Она бросила факел в окно подвала, я видел.','She threw a torch through the cellar window, I saw it.'}, {'Шляпы были лучшие в городе.','They were the best hats in town.'}, {'Ключ всегда при мне.','The key is always on me.'} }, 2, 1, {'Вечером я видел её у лавки, она улыбалась.','In the evening I saw her by the shop, smiling.'} },
    { {'Брат Нины','Nina\'s brother'}, { {'Нина мухи не обидит.','Nina would not hurt a fly.'}, {'Весь вечер мы гуляли под звёздами.','All evening we walked under the stars.'}, {'Шляпы она шьёт лучше всех.','She makes the best hats.'}, {'Хозяина она давно простила.','She forgave the owner long ago.'} }, 2, 3, {'Весь вечер она была в синематографе, вернулась мокрая.','All evening she was at the cinema and came back soaked.'} } },
  fine = { {'Отпустить с предупреждением','Let off with a warning'}, {'Штраф','A fine'}, {'Исправительные работы','Corrective labour'}, {'Тюрьма','Prison'}, {'Высшая мера','The highest measure'} },
  soft = { {'Дома трое детей и бабушка с характером. Раньше никто в роду не судился.','Three children at home and a granny with a temper. Nobody in the family has been in court before.'}, {'Ущерб уже возместили, даже с пирогом.','The damage has been paid for, and a pie was added.'}, {'Весь город просит о снисхождении. Одна подпись лапой.','The whole town asks for mercy. One signature is a paw.'} },
  hard = { {'Это уже третий раз. Прошлые два дела в папке потолще.','It is the third time. The other two files are in a thicker folder.'}, {'Пострадавшая осталась без дров и без веры в людей.','The victim was left without firewood or faith in people.'}, {'На допросе смеялись. Громко, по протоколу.','There was laughter at the questioning. Loud, according to the record.'} },
  calm = { {'Отвечает спокойно и смотрит прямо.','Answers calmly and looks straight at you.'}, {'Повторяет слово в слово.','Repeats it word for word.'}, {'Пожимает плечами: так и было.','Shrugs: that is how it was.'} },
  sweat = { {'Вытирает лоб и просит воды.','Wipes the forehead and asks for water.'}, {'Начинает рассказывать про погоду.','Starts talking about the weather.'}, {'Смотрит на обвиняемого, потом в пол.','Looks at the accused, then at the floor.'} },
  obj = { {'Протест принят: это к делу не относится. Судья хмурится.','Objection sustained: that is beside the point. The judge frowns.'}, {'Свидетель только пожал плечами. Присяжные зевают.','The witness only shrugged. The jurors yawn.'}, {'Улика хорошая, но не про это. Зал хихикает.','A good piece of evidence, but not about this. The room giggles.'} },
  plead = { {'Речь защиты','For the defence'},
    {'Ваш подзащитный невиновен, а свидетель обвинения где-то врёт. Поймайте его.','Your client is innocent, and the prosecution\'s witness is lying somewhere. Catch them.'},
    {'Выберите фразу свидетеля, затем улику, которая ей противоречит, и нажмите «Предъявить». Пример: свидетель видел лицо при луне, а улика говорит, что луны не было.','Choose one of the witness\'s statements, then the evidence that contradicts it, and press Present. For example, the witness saw a face by moonlight, but the evidence says there was no moon.'},
    {'Ошибка стоит доверия суда: после трёх (на трудном деле двух) вы проиграли. «Давить» подсказывает: лгущий чаще нервничает, но и честный иногда тоже. Чем меньше ошибок, тем больше звёзд.','A mistake costs the court\'s trust: after three (two in a hard case) you lose. Pressing hints: a liar is nervous more often, but an honest witness sometimes is too. The fewer mistakes, the more stars.'},
    {'Подзащитный невиновен, но свидетель обвинения клянётся в обратном. Где-то он врёт.','Your client is innocent, but the prosecution\'s witness swears otherwise. Somewhere they are lying.'},
    {'Ваш бывший подзащитный открыл лавку и назвал пирог вашим именем. Пирог с капустой.','Your former client opened a shop and named a pie after you. A cabbage pie.'} },
  judge = { {'Судебное заседание','In court'},
    {'Один из двух свидетелей лжёт. Найдите ложь, и станет ясно, виновен ли человек. Потом выберите наказание.','One of two witnesses is lying. Find the lie and it will be clear whether the person is guilty. Then choose the sentence.'},
    {'Вверху переключатель: свидетель обвинения и свидетель защиты. Выберите фразу, потом улику, которая ей противоречит, и нажмите «Предъявить». Солгал обвинитель: человек невиновен. Солгала защита: виновен. Три ошибки, и решать придётся вслепую.','At the top you switch between the witness for the prosecution and the one for the defence. Choose a statement, then the evidence that contradicts it, and press Present. The prosecution lied: innocent. The defence lied: guilty. After three mistakes you must decide blind.'},
    {'Закон советует обычное наказание. Смягчающие обстоятельства делают его на ступень легче, отягчающие на ступень строже, но не выше тюрьмы, если закон сам не советует высшую меру. Каждая неверно предъявленная улика стоит звезды.','The law suggests the usual sentence. Mitigating circumstances make it a step lighter, aggravating ones a step harsher, but no further than prison unless the law itself suggests the highest measure. Every wrong piece of evidence costs a star.'},
    {'Дело на сегодня: два свидетеля, и один из них приврёт. Зал уже полон, буфет тоже.','Today\'s case: two witnesses, and one of them will lie. The courtroom is full, and so is the buffet.'},
    {'На улице вам поклонились оба: и тот, кого вы осудили, и тот, кого нет. Говорят, вышло справедливо.','Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'} },
})
Law.CASES = CASES

local function hero() return S.st.hero end
local q = Hero.q
local function state()
  local st = S.st
  if not st.law then st.law = { cs = {}, terms = 0, lore = 0 } end
  return st.law
end
local function natHere() return W.natOf(Hero.town()) end
local function fameAt(id) local f = hero().fame; return f and f[id] or 0 end
Hero.CAUSE.verdict = {'казнь по приговору суда','execution by sentence of the court'}
-- a line for the diary, shown on the screen as well
local function say(pair, a, b)
  if S.Press then S.Press.note('law', pair, 0, a, b) else S.news(pair, 0, a, b) end
  S.note(F(T(pair), T(a), T(b)))
end
-- a mini-game of the old game by its old name, or the hero's qualities when nobody plays it here: done(0..100)
local function game(id, a, done)
  local G = S.Games and S.Games[id]
  if G then return G(a, done) end
  done(clamp(45 + q(a.q or 4) * 9 + q(a.q2 or 6) * 5 + (a.plus or 0) + S.rnd(41) - 21, 0, 100))
end
-- a chance told in words
local function odds(n)
  return n < 8 and L('надежды почти нет', 'next to no hope') or n < 20 and L('надежды мало', 'little hope') or n < 40 and L('как повезёт', 'it may go either way')
    or n < 60 and L('надежда есть', 'there is hope') or L('надежда большая', 'the hope is good')
end

-- ---------------------------------------------------------------- the code of a country
function Law.code(nat)
  local st = S.st
  local function r(k, n) return S.hash(st.seed, nat * 131 + 17, 870 + k) % n + 1 end
  local s, e, y, x = r(1, 10), r(2, 10), S.year(), S.hash(st.seed, nat, 97)
  local harsh = s <= 3 and 1 or s <= 7 and 2 or 3
  local gone = (e <= 2 and 1868 + r(3, 50) or e <= 8 and 1920 + r(3, 75) or 9999) + (harsh == 3 and 25 or harsh == 1 and -15 or 0)
  return { harsh = harsh, death = y < gone, life = not (harsh == 1 and y >= 1975), top = (harsh == 1 and 21 or harsh == 2 and 25 or 30) * YEAR, k = harsh == 1 and 7 or harsh == 2 and 10 or 14,
    board = (harsh == 1 and 12 or harsh == 2 and 18 or 25) * YEAR, bet = x % 3, debt = x % 4 == 0, indep = clamp(4 + x // 8 % 6 + (y >= 1970 and 1 or 0), 2, 10) }
end
-- "6 years 3 months", "40 days", "for life"
local function span(d)
  if d >= 90000 then return L('пожизненно', 'for life') end
  if d < 60 then return d .. L(' дн.', ' days') end
  local y, s = d // YEAR, ''
  local m, a, b = (d - y * YEAR) // 28, y % 10, y % 100
  if y > 0 and S.lang == 'vi' then s = S.F(L('{1} лет', '{1} yrs'), y) -- a term is năm, an age tuổi
  elseif y > 0 then
    s = y .. (y == 1 and L(' год', ' year') or a == 1 and b ~= 11 and L(' год', ' years') or a >= 2 and a <= 4 and (b < 12 or b > 14) and L(' года', ' years') or L(' лет', ' years'))
  end
  if m > 0 and y < 10 then s = s .. (s ~= '' and ' ' or '') .. m .. (m == 1 and L(' мес.', ' month') or L(' мес.', ' months')) end
  return s
end
Law.span = span
-- stealing is measured in years of an ordinary person's pay: a year of it costs a year and a bit, a hundred years twelve
local function theft(t, n)
  local x = min(n, 20000000) * 100 // max(20000, Town.wage(t, 420) * 48)
  local r = min(x, 40000)
  while r * r > x do r = (r + x // r) // 2 end
  return clamp(403 * r // 10, 45, 30 * YEAR)
end
local function charge(ch)
  local s = ''
  for i, id in ipairs(ch) do local n = T(KIND:get(id)[1]); s = i == 1 and n or s .. ', ' .. S.lower(n) end
  return s
end
-- where the case is heard: the nearest town of the country with a court, or its capital
local function seat(nat, here, kind)
  local best, cap, bd
  for _, t in ipairs(S.st.towns) do
    if W.natOf(t) == nat then
      if t.cap then cap = t end
      if K.by[kind] and Town.count(t, kind) > 0 then
        local d = W.dist(t.cells[1], here.cells[1])
        if not bd or d < bd then best, bd = t, d end
      end
    end
  end
  return best or cap or here
end

-- one court hears everything together: the gravest term and half of the rest
function Law.open(town, kind, fine, days, due, sum)
  S.Story.court()
  local accused=S.st.hero; accused.cases=(accused.cases or 0)+1
  S.Self.mark('crook', days and days >= 30 and 2 or 1)
  local st, lw = S.st, state()
  local k = KIND:get(kind)
  if not k then kind = 'theft'; k = KIND:get(kind) end
  local t = st.towns[town] or Hero.town()
  days = max(days or 0, k[2]) * (4 + min(4, lw.terms)) // 4
  if (lw.prob or 0) > st.day then days = days + max(10, days // 4); lw.prob = nil end   -- the suspended sentence is added
  local nat, lc = W.natOf(t), nil
  for _, c in ipairs(lw.cs) do if c.nat == nat then lc = c end end
  if lc then
    local seen
    for _, id in ipairs(lc.ch) do seen = seen or id == kind end
    if not seen then lc.ch[#lc.ch + 1] = kind end
    lc.fine = min(1000000000, lc.fine + fine)
    lc.days = min(60000, max(lc.days, days) + min(lc.days, days) // 2)
  else
    lc = { nat = nat, town = t.id, court = seat(nat, t, 'court').id, ch = { kind }, due = st.day + (due or 3), fine = fine, days = days, sum = 0 }
    lw.cs[#lw.cs + 1] = lc
  end
  lc.sum = min(500000000, lc.sum + (sum or 0))
  if k[3] == 1 then lc.kills = (lc.kills or 0) + 1 end
  if k[3] == 2 and S.Army and S.Army.war and S.Army.war() then lc.war = 1 end
  return lc
end
-- how likely a crime is to be noticed in a town, of a hundred: the police that stand there, the capital, the
-- hero's wits, luck and hands, and his name in the town
local function watch(t)
  local f = fameAt(t.id)
  return clamp(18 + min(Town.count(t, 'police'), 3) * 14 + (t.cap and 10 or 0) + (f < 0 and 10 or -min(10, f // 5)) - q(4) * 5 - q(6) * 4 - q(3) * 4, 5, 95)
end
function Law.risk(t)
  local n = watch(t or Hero.town())
  return n < 25 and L('За порядком здесь почти не смотрят.', 'Hardly anyone keeps order here.') or n < 45 and L('Полиция здесь смотрит вполглаза.', 'The police here watch with half an eye.')
    or n < 65 and L('Полиция здесь не дремлет.', 'The police here are awake.') or L('Здесь полицейский на каждом углу.', 'There is a policeman on every corner here.')
end
function Law.crime(kind, town, sum, sure)
  local st = S.st
  local h = st and st.hero
  if not h or h.dead then return false end
  local t = st.towns[town] or Hero.town()
  sum = min(sum or 0, 500000000)
  if not sure and S.rnd(100) > watch(t) then return false end
  local lc = Law.open(t.id, kind, sum > 0 and sum * 2 or 60 * RATE, kind == 'treasury' and theft(t, sum) or 0, 3, kind == 'treasury' and sum or 0)
  if kind == 'treasury' and sum // 2 >= t.gov // 3 + sum // 3 then lc.grand = 1 end
  for _, p in ipairs(h.pp) do if p.town == t.id and p.rel then p.rel = max(0, p.rel - 18) end end
  say({'{1}. Задержание! Назначено судебное разбирательство через 3 дня.', '{1}. Detained! Court hearing scheduled in 3 days.'}, (KIND:get(kind) or KIND:get('theft'))[1])
  return true
end
function Law.case(nat)
  local lw = S.st and S.st.law
  if lw then for _, c in ipairs(lw.cs) do if c.nat == nat then return c end end end
end
function Law.wanted(nat) return Law.case(nat) ~= nil end

-- everything that makes a judge kinder, of a hundred
local function soft(lc)
  local k, sp = 100, lc.speech
  if lc.lawyer then k = lc.lawyer == 2 and 60 or 78 end
  if sp then k = k * (sp >= 26 and 60 or sp >= 16 and 75 or sp > 0 and 88 or 110) // 100 end
  if lc.plea then k = k * (lc.plea == 'back' and 55 or 70) // 100 end
  -- the court meets a gentleman softer than a labourer (42_self): from +30 % at -3 to -21 % at +3
  k = k * (100 - S.Self.regard(S.st.towns[lc.town]) * 7) // 100
  -- the police and the officials who think well of the hero speak for him (47_rep)
  k = k * (100 - S.clamp((S.Rep.get('police') + S.Rep.get('gov')) // 8, -15, 15)) // 100
  return k
end
-- may this end on the gallows here?
local function capital(lc, law)
  local n = lc.kills or 0
  return law.death and (n >= 2 or law.harsh >= 2 and (n >= 1 or lc.war == 1) or law.harsh == 3 and lc.grand == 1) or false
end
-- what may be given: from, to and the highest measure (nil, 'life' or 'death')
local function range(lc)
  local law = Law.code(lc.nat)
  local d, n = lc.days * law.k // 10 * soft(lc) // 100, lc.kills or 0
  local b = d * 5 // 4
  return min(d * 3 // 4, law.top), min(b, law.top), capital(lc, law) and 'death' or (b > law.top or n >= 1) and law.life and (b > law.top or n >= 2 or law.harsh >= 2) and 'life' or nil
end
local function fee(days, base, per, star) return (base + min(days, 25 * YEAR) * per // 100 + 2) // 5 * 5 * RATE * (star and 4 or 1) end
-- the chance that the court lets the hero go: wits, a tongue, a good name, a lawyer, a speech, knowing the law
local function mercy(lc)
  local lw = state()
  local n = clamp(6 + q(4) * 6 + q(5) * 6 + fameAt(lc.town) // 5 + (lc.lawyer and 22 or 0) + (lc.speech or 0) + (lw.lore >= 50 and 15 or 0) - 7 * min(4, lw.terms), 2, 75)
  if lc.plea then return 0 end
  return (n + (lc.lawyer == 2 and 10 or 0)) * (lc.days > 10 * YEAR and 45 or lc.days > 2 * YEAR and 65 or lc.days > 200 and 85 or 100) // 100
end

-- ---------------------------------------------------------------- prison
local function left(j)
  if j.kill then return L('казнь через дней: ', 'execution in days: ') .. max(0, j.kill - S.st.day) end
  if j.kind == 'life' then return L('пожизненно · отсижено ', 'for life · served ') .. span(j.served) end
  return L('осталось ', 'left ') .. span(j.left) .. L(' из ', ' of ') .. span(max(j.total, j.left + j.served))
end
-- the day the sentence begins: work, office and good name are gone
local function jail(lc, days, kind)
  local st, h, lw = S.st, hero(), state()
  local here, day = Hero.town(), S.st.day
  h.traits = h.traits or {}
  h.traits.record, h.traits.recDay, h.shame = true, day, here.id
  if h.job then Hero.lose({'Вы под стражей: место на работе потеряно.', 'You are in custody: your job is lost.'}) end
  local j = { left = days, total = days, served = 0, kind = kind, kills = lc.kills, ch = lc.ch, nat = lc.nat, day = day, act = 1, resp = 15, guard = 50, dig = 0,
    asked = -99, next = day + 8 + S.rnd(4), kill = kind == 'death' and day + 90 + S.rnd(60) or nil }
  if days > 7 then
    local to = seat(lc.nat, here, 'prison')
    if to ~= here then
      j.from, h.town, h.seen[to.id] = here.id, to.id, true
      say({'В вашем городе тюрьмы нет. Этапом, в вагоне с решёткой, вас привезли в город {1}.', 'Your town has no prison. A barred railway car took you to {1}.'}, Town.pair(to))
    end
    if h.fame then for id, f in pairs(h.fame) do if f > 0 then h.fame[id] = f * 45 // 100 end end end
    for _, p in ipairs(h.pp) do if p.rel then p.rel = max(5, p.rel * 3 // 4) end end
    if h.mayor then
      S.Civic.fall({'Приговор вступил в силу: вы больше не мэр.', 'The sentence is in force: you are no longer mayor.'})
      h.mayor = nil
    end
    if h.home and h.home.rent then h.home = nil end
  end
  lw.terms = lw.terms + 1
  st.scenes = {}
  h.jail = j
  Scene.push('lawsaid', { s = kind or days })
  if lw.terms <= 2 then Scene.push('jail', { k = lw.terms == 2 and 'back' or 'first' }) else j.next = day + 3 end
end
function Law.jail(kind, days) jail({ nat = natHere(), ch = { KIND:get(kind) and kind or 'debt' } }, days) end
-- a new term instead of the old one
local function cut(j, n, pair, a)
  j.kind, j.kill = nil, nil
  j.total, j.left = j.served + n, max(1, n)
  say(pair, a)
end
-- when the board first hears a prisoner: half of a short term, two thirds of a long one, many years of a life sentence
local function board(j)
  if j.kind == 'death' then return EVER end
  if j.kind == 'life' then return Law.code(j.nat).board end
  return j.total * (j.total > 8 * YEAR and 66 or 50) // 100
end
-- the board reads the trail of deeds and how the town meets the man (42_self)
local function paroleOdds(j) return clamp(j.guard - 10 + q(5) * 4 + state().lore // 6 - state().terms * 8 - (j.kills or 0) * 12 + S.Self.trail('honest') * 2 + S.Self.regard() * 2, 3, 92) end
local function appealOdds(j, star) return clamp(14 + Law.code(j.nat).indep * 3 + (star and 22 or 0) + q(4) * 4, 5, 80) end
local function begOdds(j)
  local h = hero()
  return clamp(6 + j.served * 3 // YEAR + fameAt(h.town) // 8 + (j.guard - 50) // 5 + (h.vet and 8 or 0) - (j.kills or 0) * 8 + (h.mood > 60 and 2 or 0) + S.Self.regard() * 3, 2, 70)
end
local function parole()
  local j, day = hero().jail, S.st.day
  local wait = board(j) - j.served
  if wait > 0 then return S.note(j.kind == 'death' and L('Приговорённых к казни комиссия не слушает.', 'The board does not hear those sentenced to death.') or S.dot(L('Просить можно через: ', 'You may ask in: ') .. span(wait))) end
  if day - j.asked < 14 then return S.note(L('Комиссия собирается раз в две недели.', 'The board meets every two weeks.')) end
  j.asked = day
  if S.rnd(100) <= paroleOdds(j) then
    j.left, j.kind, j.kill = 1, nil, nil
    S.note(L('Комиссия согласилась: завтра вы свободны.', 'The board agreed: you are free tomorrow.'))
  else S.note(L('Комиссия отказала. Помогают работа и хорошие отношения с охраной.', 'The board refused. Work and good terms with the guards help.')) end
end
local function appeal(j, star)
  local law = Law.code(j.nat)
  S.pay('hero', { seat(j.nat, Hero.town(), 'court').id, 'biz' }, fee(j.total, 60, 15, star), 'lawyer')
  j.app = 1
  if S.rnd(100) > appealOdds(j, star) then return say({'Жалобу отклонили. Бумага красивая, с гербом.', 'The appeal was rejected. A handsome paper, with a crest.'}) end
  if j.kind == 'death' and law.life then
    j.kind, j.kill = 'life', nil
    say({'Казнь заменили пожизненным заключением.', 'Death was replaced by prison for life.'})
  elseif j.kind then cut(j, law.top * 4 // 5, {'Высший суд назначил другой срок: {1}.', 'The higher court set another term: {1}.'}, span(law.top * 4 // 5))
  else
    local d = max(1, j.left * (45 + S.rnd(30)) // 100)
    cut(j, d, {'Высший суд сократил срок. Осталось: {1}.', 'The higher court cut the term. Left: {1}.'}, span(d))
  end
end
-- the head of the country reads petitions twice a year
local function beg(j)
  j.beg = S.st.day
  if S.rnd(100) > begOdds(j) then return S.note(L('Ответ: «Рассмотрено». Больше в письме ничего нет.', 'The answer: "Considered." There is nothing else in the letter.')) end
  if j.kind == 'death' then
    j.kind, j.kill = 'life', nil
    say({'Помилование: вместо казни пожизненное заключение.', 'A pardon: prison for life instead of death.'})
  elseif j.kind == 'life' then cut(j, 15 * YEAR, {'Помилование: вместо пожизненного осталось 15 лет.', 'A pardon: fifteen years left instead of life.'})
  else cut(j, max(1, j.left // 2), {'Помилование: остаток срока сокращён вдвое.', 'A pardon: what was left is cut by half.'}) end
end
local function escape()
  local h = hero()
  local j = h.jail
  game('escape', { q = 3, q2 = 6, plus = j.resp // 10 }, function(score)
    if score >= 50 then
      local rest = j.kind and 25 * YEAR or j.left
      h.jail = nil
      Law.open(h.town, 'escape', 200 * RATE, min(25 * YEAR, rest) + 40 + min(YEAR, rest // 4), 10).kills = j.kills
      say({'Вы на воле. За десять дней лучше пересечь границу.', 'You are out. Better cross the border within ten days.'})
      U.home('place')
    else
      local add = max(25, min(j.total, 9000) // 10)   -- an attempt costs a tenth of the term
      j.dig, j.guard = 20, max(0, j.guard - 30)
      if not j.kind then j.left, j.total = j.left + add, j.total + add end
      h.health = max(8, h.health - 10)
      say({'Поймали во дворе. Срок +{1}.', 'Caught in the yard. Term +{1}.'}, span(add))
      U.back()
    end
  end)
end

-- ---------------------------------------------------------------- the court
local function verdict(lc)
  local st, h, lw = S.st, hero(), state()
  local law, s = Law.code(lc.nat), soft(lc)
  if S.rnd(100) <= mercy(lc) then
    return say({'Суд вас оправдал: {1}. Судья попросил больше не попадаться ему на глаза.', 'The court acquitted you: {1}. The judge asked you to keep out of his sight.'}, charge(lc.ch))
  end
  local d, n = lc.days * law.k // 10 * s // 100 * (75 + S.rnd(50)) // 100, lc.kills or 0
  if capital(lc, law) and S.rnd(100) <= (law.harsh == 3 and 60 or 35) * s // 100 + (n >= 2 and 20 or 0) then
    jail(lc, EVER, 'death')
    return say({'Суд приговорил вас к смертной казни. Есть время на жалобу и прошение.', 'The court sentenced you to death. There is time for an appeal and a petition.'})
  end
  -- how many murderers of a hundred never come out
  if law.life and (d > law.top or S.rnd(100) <= (n >= 2 and 50 or n == 1 and (law.harsh == 3 and 35 or law.harsh == 2 and 14 or 0) or 0) * s // 100) then
    jail(lc, EVER, 'life')
    return say({'Приговор: пожизненное заключение.', 'The sentence: prison for life.'})
  end
  d = min(d, law.top)
  if not lw.prob and lw.terms == 0 and not (h.traits and h.traits.record) and d <= 90 and h.cash < lc.fine then
    lw.prob = st.day + YEAR // 2
    return say({'Первый раз: срок условный. Полгода лучше не попадаться, иначе добавят.', 'First offence: a suspended sentence. Keep clean for half a year or it will be added.'})
  elseif h.cash >= lc.fine and d <= 21 or lc.lawyer and d <= 120 and S.hash(st.seed, lc.town, st.day) % 10 < law.indep then
    local sum = min(h.cash, d <= 21 and lc.fine or lc.fine + d * 4 * RATE)
    S.pay('hero', { lc.town, 'gov' }, sum, 'fine')
    return say({'Суд ограничился штрафом: {1}.', 'The court was content with a fine: {1}.'}, S.money(sum))
  end
  jail(lc, max(1, d))
  say({'Приговор: {1} тюрьмы.', 'The sentence: {1} in prison.'}, span(d))
end
local function hearing(lw, i)
  local lc, day = lw.cs[i], S.st.day
  if natHere() ~= lc.nat then
    if not lc.absent and day >= lc.due + 30 then
      -- hiding abroad: convicted in absence, the sentence waits at the border
      lc.absent, lc.days, lc.fine = day, min(60000, lc.days * 115 // 100 + 7), lc.fine // 2 * 3
      say({'Суд прошёл без вас: вернётесь, и приговор исполнят строже.', 'Tried in absence: a harsher sentence waits if you return.'})
    elseif lc.absent and not lc.kills and day > lc.absent + clamp(lc.days, 3 * YEAR, 15 * YEAR) then
      table.remove(lw.cs, i)
      say({'Срок давности истёк: дома вас больше не ищут. Следователь даже прислал открытку.', 'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'})
    end
    return
  end
  if day < lc.due then return end
  if lc.days > 60 and not lc.asked then
    lc.asked = 1
    if Scene.push('lawday', { n = lc.nat }) then return end
  end
  table.remove(lw.cs, i)
  verdict(lc)
end

-- what a prison story changes; answers the words about it
local TAGS = { 'resp', {' Уважение ',' Respect '}, 'guard', {' Охрана ',' Guards '}, 'days', {' Срок, дней: ',' Term, days: '} }
local function apply(fx)
  local h, lw, out = hero(), state(), ''
  local j = h.jail
  for k, v in pairs(fx) do
    if k == 'resp' or k == 'guard' or k == 'dig' then if j then j[k] = clamp(j[k] + v, 0, 100) end
    elseif k == 'days' then if j and not j.kind then j.left, j.total = max(1, j.left + v), max(1, j.total + v) end
    elseif k == 'cash' then S.pay('world', 'hero', v, 'prison')
    elseif k == 'lore' then lw.lore = min(100, lw.lore + v) end
  end
  -- the body and the craft: the one applier of 42_self (prison keeps the hero above 8, as before)
  S.Self.apply(fx, { as = { cash = '_', resp = '_', guard = '_', dig = '_', days = '_' }, floor = 8 })
  if h.health < 8 then h.health = 8 end
  for i = 1, 5, 2 do
    local v = fx[TAGS[i]]
    if v and j then out = out .. T(TAGS[i + 1]) .. (v > 0 and '+' or '') .. v .. '.' end
  end
  return out
end
-- the choices of a scene are made when it is shown: Scene reads them through this
local function choices(fn)
  return setmetatable({}, { __index = function(_, i)
    local e = S.st.scenes and S.st.scenes[1]
    return e and fn(e.a)[i]
  end })
end
Scene.def('jail', { t = function(a) return T(JAIL:get(a.k).t) end, x = function(a) return T(JAIL:get(a.k).x) end,
  o = choices(function(a)
    local out = {}
    for i, o in ipairs(JAIL:get(a.k).o) do
      out[i] = { o[1], function()
        local r, t = o[2], o.test
        if t and S.rnd(100) > t[1] + q(t[2]) * t[3] + (t[4] and q(t[4]) * t[5] or 0) then r = o[3] end
        return T(r[2]) .. apply(r[1])
      end }
    end
    return out
  end) })
Scene.def('lawday', { t = {'День суда', 'The day of the trial'},
  x = function(a)
    local lc = Law.case(a.n)
    return (F(L('Зал полон, кто-то принёс бутерброды. Секретарь читает: {1}. Судья поднимает глаза: «Подсудим{ый|ая}, что скажете?» До утра суд решит.', 'The room is full and somebody brought sandwiches. The clerk reads: {1}. The judge looks up: "What does the accused say?" By morning the court will decide.'),
      lc and charge(lc.ch) or ''):gsub('{([^{}|]*)|([^{}|]*)}', hero().sex == 2 and '%2' or '%1'))
  end,
  o = choices(function(a)
    local h, lc = hero(), Law.case(a.n) or {}
    local o = { { {'Вину не признаю. Слово защите', 'Not guilty. Let the defence speak'}, function()
        if lc.speech or lc.lawyer then return L('Говорили долго. Один присяжный плакал, другой считал мух.', 'They spoke for a long time. One juror wept, another counted flies.') end
        lc.speech = S.rnd(100) <= 25 + q(5) * 10 + q(4) * 6 and 8 or -6
        return lc.speech > 0 and L('Адвоката нет, говорили сами. Вышло коротко и по-человечески.', 'With no lawyer you spoke yourself. It came out short and human.') or L('Адвоката нет, говорили сами. Судья дважды посмотрел на часы.', 'With no lawyer you spoke yourself. The judge looked at the clock twice.')
      end },
      { {'Признаю вину и раскаиваюсь', 'I am guilty and I am sorry'}, function()
        lc.plea = 'guilty'
        return L('В зале стало тихо. Оправдания не будет, но срок станет короче.', 'The room went quiet. There will be no acquittal, but the term will be shorter.')
      end } }
    local owe = lc.sum or 0
    if owe > 0 and h.cash * 2 >= owe then
      o[3] = { function() return L('Вернуть деньги: ', 'Give the money back: ') .. S.money(min(h.cash, owe)) end, function()
        S.pay('hero', { lc.town, 'gov' }, min(h.cash, owe), 'fine')
        lc.plea, lc.grand, lc.sum = 'back', nil, 0
        return L('Чемодан вернулся в казну. Судья впервые за день улыбнулся.', 'The suitcase went back to the treasury. The judge smiled for the first time that day.')
      end }
    end
    return o
  end) })
local function said(a, more)
  local s = a.s == 'death' and L('Смертная казнь. Через три-четыре месяца приговор исполнят. До этого можно обжаловать его и просить о помиловании. Или уйти раньше.', 'Death. In three or four months it will be carried out. Before that you may appeal and ask for a pardon. Or leave earlier.')
    or a.s == 'life' and L('Пожизненное заключение. Комиссия впервые выслушает вас через много лет. Приговор можно обжаловать.', 'Prison for life. The board will hear you for the first time in many years. You may appeal.')
    or S.dot(L('Срок: ', 'The term: ') .. span(a.s)) .. L(' Обжаловать можно в течение месяца.', ' You may appeal within a month.')
  return more and s .. L(' Повторили. Не изменилось.', ' They repeated it. It was the same.') or s
end
Scene.def('lawsaid', { t = {'Приговор', 'The sentence'},
  x = function() local j = hero().jail; return F(L('{1}. Все встали, даже те, кто спал. Судья читал ровно, без запятых.', '{1}. All rose, even those asleep. The judge read evenly, without commas.'), j and charge(j.ch) or '') end,
  o = { { {'Выслушать стоя', 'Hear it standing'}, said }, { {'Попросить повторить', 'Ask to hear it again'}, function(a) return said(a, true) end } } })

-- ---------------------------------------------------------------- the days
-- a day behind bars: the prison feeds and keeps; nothing else can be done
local function jailDay()
  local h = hero()
  -- enough for the body to mend at night (a night takes 40), and the prison infirmary takes a grave illness
  if h.food < 85 then h.food = 85 end
  if h.clean < 50 then h.clean = 50 end
  if h.ill and h.ill.sev == 2 then h.ill.sev, h.ill.len = 1, h.ill.days + 5 end
  Hero.night('jail')
end
local one = S.Day.one
S.Day.one = function() if hero().jail then jailDay() else one() end end
local can = A.can
A.can = function(a, i, x)
  if hero().jail then return L('Вы в тюрьме.', 'You are in prison.'), 'other' end
  return can(a, i, x)
end
local home = U.home
U.home = function(name, arg)
  local h = S.st and S.st.hero
  if h and h.jail and not h.dead and (not name or name == 'town' or name == 'place' or name == 'map' or name == 'deals') then name = 'prison' end
  home(name, arg)
end
-- many days at a tap: lived a fortnight at a time, so that the reader sees the app is alive
local function pass(n)
  local h = hero()
  local function chunk()
    local b = ctx and ctx.budget
    if b and b.extend then pcall(b.extend, b) end
    for _ = 1, min(n, 14) do
      if not h.jail or h.dead or Scene.waiting() > 0 then n = 0 break end
      jailDay()
      n = n - 1
    end
    U.busy, U.busyGo = nil, nil
    if h.dead then S.forget(); home('dead')
    elseif n > 0 and h.jail and Scene.waiting() == 0 and ctx and ctx.after and pcall(ctx.after, ctx, 30, chunk) then U.busy, U.busyGo = L('Идут дни…', 'The days go by…'), chunk
    else S.save() end
    U.redraw()
  end
  chunk()
end
S.on('night', function()
  local st = S.st
  local h, lw, day = st.hero, st.law, st.day
  if not h or h.dead or not lw then return end
  local j = h.jail
  if not j then
    if h.army then return end -- the court waits until he is back from the front
    for i = #lw.cs, 1, -1 do if not h.jail then hearing(lw, i) end end
    return
  end
  if j.kill then
    local e = st.scenes and st.scenes[1]
    if day >= j.kill - 1 and not j.eve then j.eve = 1; Scene.push('jail', { k = 'eve' }) end
    if day >= j.kill and not (e and e.a.k == 'eve') then
      j.kill = nil
      if S.rnd(100) > 8 then h.health, h.hurt = 0, { verdict = 1000 } return end
      j.kind = 'life'
      say({'На рассвете пришёл курьер, запыхавшийся и без шапки: казнь отменена. Теперь это пожизненное.', 'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'})
    end
  end
  -- an amnesty for a new ruler, a victory or a wedding in the palace: about once in seven years
  if j.served % 84 == 0 and j.served > 0 and j.kind ~= 'death' and S.rnd(28) == 1 then
    if j.kind == 'life' then cut(j, 20 * YEAR, {'Амнистия: пожизненное заменили двадцатью годами.', 'An amnesty: life was replaced by twenty years.'})
    elseif (j.kills or 0) > 0 then cut(j, max(1, j.left * 4 // 5), {'Амнистия: срок стал на пятую часть короче.', 'An amnesty: the term is a fifth shorter.'})
    else cut(j, j.left < YEAR and 1 or j.left * 3 // 5, {'Амнистия: в стране праздник, сроки сокращают.', 'An amnesty: the country is celebrating and terms are cut.'}) end
  end
  j.served = j.served + 1
  if not j.kind then j.left = j.left - 1 end
  local a, n, t = j.act, j.served, Hero.town()
  if a == 1 then Hero.fx({ mood = 3 }); if n % 3 == 0 then j.guard = min(100, j.guard + 1) end
  elseif a == 2 then
    if t.gov >= RATE then S.pay({ t.id, 'gov' }, 'hero', RATE, 'prison') end
    j.guard = min(100, j.guard + 1)
    if n % 4 == 0 then h.skill = min(100, h.skill + 1) end
  elseif a == 3 then Hero.fx({ mood = 2 }); if n % 3 == 0 then lw.lore = min(100, lw.lore + 1) end
  elseif a == 4 then Hero.fx({ mood = 1, health = 1 })
  elseif a == 5 then j.resp = min(100, j.resp + 1); if n % 2 == 0 then j.guard = max(0, j.guard - 1) end
  else
    j.dig = min(100, j.dig + 5 + q(1))
    if S.rnd(100) <= (j.guard < 35 and 5 or 3) then
      local add = max(20, min(j.total, 9000) // 10)
      if not j.kind then j.left, j.total = j.left + add, j.total + add end
      j.dig, j.guard, j.act = 0, max(0, j.guard - 25), 1
      say({'Лаз нашли. Срок +{1}.', 'The tunnel was found. Term +{1}.'}, span(add))
    end
  end
  -- the weak and unprotected have a harder time
  if j.resp < 12 and S.rnd(12) == 1 then
    h.health = max(8, h.health - 6)
    Hero.fx({ mood = -6 })
    S.news({'Ночью отобрали одеяло и посылку.', 'At night they took your blanket and parcel.'}, 0)
  end
  if not j.kind and j.left <= 0 then
    h.jail = nil
    if j.from then
      S.pay(t.gov >= 8 * RATE and { t.id, 'gov' } or 'world', 'hero', 8 * RATE, 'prison')
      say({'Вы свободны. Вы в городе {1}, на дорогу домой выдали {2}.', 'You are free. This is {1}; you were given {2} for the way home.'}, Town.pair(t), S.money(8 * RATE))
    else say({'Срок окончен, вы на свободе.', 'Sentence served, you are free.'}) end
  elseif day >= j.next and (j.kind or j.left > 2) and Scene.waiting() == 0 then
    -- every story is told once before any of them is told again
    local told, rest = j.told or 0, {}
    for i = 1, JAIL.n do if told >> (i - 1) & 1 == 0 and (i <= JAIL.n - 10 or j.served > 300) and S.fresh('jl' .. i, 8) then rest[#rest + 1] = i end end
    -- the longer the hero has been inside, the less there is to tell: from a page a fortnight to one in a season
    j.next = day + 7 + S.rnd(6) + min(j.total, 9000) // 60 + min(80, j.served // 12)
    local i = rest[1] and rest[S.rnd(#rest)]
    if i and Scene.push('jail', { k = i }) then S.fresh('jl' .. i, 0, true) end
  end
end)

-- ---------------------------------------------------------------- screens
local function title(b, s) b[#b + 1] = { 'img', 30, function(_, x, y) U.bold(x, y + 4, s, 20) end } end
-- what threatens in an open case
local function card(b, lc, here)
  local st, h = S.st, hero()
  local lo, hi, top = range(lc)
  local d = lc.due - st.day
  local function add(v) b[#b + 1] = v end
  add({ 'gap', 8 })
  add({ 'note', L('Дело: ', 'Case: ') .. charge(lc.ch) .. ' · ' .. W.natName(lc.nat) })
  add({ 'r', L('Срок', 'Term'), (lo >= hi and span(hi) or span(lo) .. ' — ' .. span(hi)) .. (hi <= 30 and L(' или штраф ', ' or a fine of ') .. S.money(lc.fine) or '') })
  add({ 'r', L('Суд', 'Court'), Town.name(st.towns[lc.court]) })
  add({ 't', (top == 'death' and L('Возможна смертная казнь', 'The death penalty is possible') or top == 'life' and L('Возможно пожизненное', 'Prison for life is possible') or L('Высшая мера не грозит', 'No highest measure here')) .. ' · '
    .. (lc.absent and L('осуждены заочно, домой нельзя', 'convicted in absence, do not go home') or not here and L('за границей вас не ищут', 'nobody looks for you across the border')
      or d > 0 and L('суд через ', 'hearing in ') .. d .. L(' дн.', ' d') or L('суд вас ждёт', 'the court is waiting')) })
  if not lc.lawyer then
    for star = 1, 2 do
      local n = fee(lc.days, 35, 25, star == 2)
      add({ 'b', star == 2 and L('Известный адвокат', 'A famous lawyer') or L('Адвокат', 'A lawyer'), function()
        S.pay('hero', { lc.court, 'biz' }, n, 'lawyer')
        lc.lawyer = star
      end, S.money(n), h.cash < n and L('Нужно ', 'You need ') .. S.money(n) .. '.' or nil })
    end
  else add({ 't', lc.lawyer == 2 and L('Знаменитый адвокат точит перо.', 'The famous lawyer is sharpening a pen.') or L('Адвокат готовится к заседанию.', 'Your lawyer is preparing.') }) end
  if not lc.speech then
    add({ 'b', L('Подготовить речь самому · 2 ч', 'Prepare your own speech · 2 h'), function()
      st.min, h.energy = st.min + 120, h.energy - 10
      game('plead', { id = 'own_case', lv = lc.days > 1500 and 3 or lc.days > 120 and 2 or 1, q = 5, q2 = 4, plus = state().lore // 10 }, function(score)
        lc.speech = score >= 85 and 26 or score >= 60 and 16 or score >= 35 and 6 or -6
        S.note(lc.speech < 0 and L('Судья записал «настаивает на своём» и подчеркнул.', 'The judge wrote "persists" and underlined it.') or L('Речь приобщили к делу. Она поможет в день суда.', 'The speech was added to the file. It will help on the day of the hearing.'))
      end)
    end, nil, h.energy < 20 and L('Нужно 20 бодрости.', 'You need 20 energy.') or st.min + 120 > S.DAY and L('Сегодня уже не успеть.', 'Too late for that today.') or nil })
  end
  add({ 's', L('Оправдание: ', 'Acquittal: ') .. odds(mercy(lc)) .. (lc.lawyer and L(' · адвокат', ' · the lawyer') or '') .. ((lc.speech or 0) > 0 and L(' · ваша речь', ' · your speech') or '')
    .. (fameAt(lc.town) >= 10 and L(' · ваше имя', ' · your name') or '') .. (state().lore >= 50 and L(' · знание законов', ' · knowing the law') or '') .. (state().terms > 0 and L(' · прошлые сроки', ' · earlier terms') or '') })
end
scr.law = function()
  local st, h, lw = S.st, hero(), state()
  local nat = natHere()
  local law = Law.code(nat)
  local b = { { 'h', L('Суд и закон', 'Court and law') }, { 's', W.natName(nat) .. ' · ' .. Law.risk() },
    { 't', (law.bet == 0 and L('Ставки разрешены. ', 'Betting is allowed. ') or law.bet == 1 and L('Ставки только по лицензии. ', 'Betting needs a licence. ') or L('Ставки запрещены. ', 'Betting is banned. '))
      .. (law.debt and L('За долги могут посадить на неделю. ', 'Debtors may be jailed for a week. ') or L('За долги не сажают. ', 'No jail for debts. '))
      .. (law.indep >= 7 and L('Суд независимый, адвокат часто помогает.', 'Courts are independent and a lawyer often helps.') or L('Суд зависим, на адвоката надежды мало.', 'Courts are not independent; a lawyer helps little.')) },
    { 'b', L('Кодекс страны', 'The code'), U.link('lawcode') } }
  if h.jail then b[#b + 1] = { 'b', L('Тюрьма', 'Prison'), function() U.home('prison') end } end
  if (lw.prob or 0) > st.day then b[#b + 1] = { 's', L('Условный срок: дней осталось ', 'A suspended sentence: days left ') .. lw.prob - st.day } end
  for _, lc in ipairs(lw.cs) do card(b, lc, lc.nat == nat) end
  if scr.street and not h.jail then b[#b + 1] = { 'gap', 8 }; b[#b + 1] = { 'b', L('Тёмные дела', 'Dark deeds'), U.link('street') } end
  return b
end
-- the code as it hangs on the wall of the court
scr.lawcode = function()
  local nat, t = natHere(), Hero.town()
  local law, wk = Law.code(nat), Town.wage(t, 420) * 48
  local rows = { { {'Мелкая кража','Petty theft'}, 12 }, { {'Кража со взломом','Burglary'}, 270 }, { {'Грабёж','Robbery'}, 500 }, { {'Вооружённый налёт','Armed raid'}, 6 * YEAR },
    { {'Убийство','Murder'}, 15 * YEAR }, { {'Взятки на посту','Bribes in office'}, 2 * YEAR }, { {'Подпольное дело','Illegal business'}, 300 }, { {'Дезертирство','Desertion'}, 2 * YEAR },
    { L('Казна: взять ', 'Treasury: taking ') .. S.money(wk), theft(t, wk) }, { L('Казна: взять ', 'Treasury: taking ') .. S.money(wk * 100), theft(t, wk * 100) } }
  return { { 'h', L('Уголовный кодекс', 'The criminal code') }, { 's', W.natName(nat) },
    { 't', (law.harsh == 1 and L('Законы мягкие. ', 'The laws are mild. ') or law.harsh == 2 and L('Законы обычные. ', 'The laws are ordinary. ') or L('Законы суровые. ', 'The laws are stern. '))
      .. (law.death and L('Смертная казнь есть: за убийство', 'There is a death penalty: for murder') .. (law.harsh == 1 and L(' нескольких человек', ' of several people') or '') .. L(', дезертирство в войну', ', desertion in war') .. (law.harsh == 3 and L(' и кражу всей казны. ', ' and stealing a whole treasury. ') or '. ') or L('Смертной казни нет. ', 'There is no death penalty. '))
      .. (law.life and L('Есть пожизненное. ', 'There is prison for life. ') or L('Пожизненного нет. ', 'There is no prison for life. ')) .. L('Самый долгий срок: ', 'The longest term: ') .. span(law.top) .. '.' },
    { 'img', #rows * 30 + 4, function(g, x, y, w)
      for i, r in ipairs(rows) do
        local yy = y + i * 30 - 26
        U.text(x, yy, T(r[1]), 18)
        U.bold(x + 280, yy, '~ ' .. span(min(law.top, max(1, r[2] * law.k // 10))), 18)
        g:line(x, yy + 25, x + w, yy + 25)
      end
    end },
    { 's', L('Второй срок длиннее на четверть. Несколько дел складывают. Признание, адвокат, речь и возврат денег сокращают. За границей дело стареет: через несколько лет его закроют, если никто не погиб.', 'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.') } }
end
scr.plea = function()
  local h, day = hero(), S.st.day
  local j = h.jail
  if not j then return { { 'h', L('Вы на свободе', 'You are free') } } end
  local late = not j.kind and day - j.day > 28
  local b = { { 'h', L('Жалобы и прошения', 'Appeals and petitions') }, { 's', left(j) },
    { 't', L('Приговор: ', 'Sentence: ') .. charge(j.ch) .. '. ' .. (j.kind == 'death' and L('Смертная казнь.', 'Death.') or j.kind == 'life' and L('Пожизненное заключение.', 'Prison for life.') or span(j.total) .. '.') } }
  title(b, L('Обжаловать приговор', 'Appeal'))
  b[#b + 1] = { 's', j.app and L('Жалобу уже рассмотрели, второй раз не берут.', 'It has been heard; they do not take a second one.') or late and L('Жалобу берут в первый месяц. Он прошёл.', 'An appeal is taken in the first month. It has passed.')
    or L('Одна попытка. Успех: срок короче вдвое, казнь меняют на пожизненное, пожизненное на срок.', 'One try. If it works: the term is halved, death becomes life, life becomes a term.') }
  if not j.app and not late then
    for star = 1, 2 do
      local n = fee(j.total, 60, 15, star == 2)
      b[#b + 1] = { 'b', (star == 2 and L('Знаменитый · ', 'A famous one · ') or L('Обычный адвокат · ', 'An ordinary lawyer · ')) .. odds(appealOdds(j, star == 2)), function() appeal(j, star == 2) end, S.money(n),
        h.cash < n and L('Нужно ', 'You need ') .. S.money(n) .. '.' or nil }
    end
  end
  title(b, L('Просить о помиловании', 'Ask for a pardon'))
  local wait = j.beg and 168 - (day - j.beg) or 0
  b[#b + 1] = { 's', L('Бесплатно, раз в полгода. Помогают отсиженные годы, известность, военные заслуги и добрые отношения с охраной.', 'Free, twice a year. Years served, fame, war service and good terms with the guards help.') }
  b[#b + 1] = { 'b', L('Написать прошение · ', 'Write a petition · ') .. odds(begOdds(j)), function() beg(j) end, nil,
    wait > 0 and L('Прошения читают раз в полгода. Дней до следующего: ', 'Petitions are read twice a year. Days until the next: ') .. wait .. '.' or nil }
  title(b, L('Досрочное освобождение', 'Parole'))
  wait = board(j) - j.served
  b[#b + 1] = { 's', j.kind == 'death' and L('Приговорённых к казни комиссия не слушает.', 'The board does not hear those sentenced to death.') or wait > 0 and L('Комиссия выслушает вас через: ', 'The board will hear you in: ') .. span(wait) .. '.'
    or L('Комиссия готова вас выслушать.', 'The board is ready to hear you.') }
  if wait <= 0 then b[#b + 1] = { 'b', L('Просить досрочно · ', 'Ask for parole · ') .. odds(paroleOdds(j)), parole } end
  return b
end
scr.breakout = function()
  return { { 'h', L('Бежать сегодня ночью?', 'Escape tonight?') },
    { 't', L('Если поймают, срок вырастет на десятую часть. Если уйдёте, вас будут искать в этой стране.', 'If caught, the term grows by a tenth. If you get away, this country will look for you.') },
    { 'b', L('Бежать', 'Escape'), escape, nil, not hero().jail and '' or nil } }
end
scr.prison = function()
  local h = hero()
  local j = h.jail
  if not j then return { { 'h', L('Вы на свободе', 'You are free') }, { 'b', L('Выйти за ворота', 'Walk out of the gate'), function() U.home('place') end } } end
  local acts, terms = JAIL:get('acts'), state().terms
  local row = not U.big() and 46 or S.zh and 56 or 50 -- the reader's own large letters want higher rows
  return { { 'h', L('Тюрьма города ', 'Prison of ') .. Town.name(Hero.town()) }, { 's', left(j) .. (terms > 1 and L(' · срок номер ', ' · sentence number ') .. terms or '') },
    { 'bar', L('Здоровье', 'Health'), h.health }, { 'bar', L('Нервы', 'Stress'), 100 - h.mood }, { 'bar', L('Уважение', 'Respect'), j.resp }, { 'bar', L('Охрана', 'Guards'), j.guard },
    { 'img', 28 + #acts * row, function(_, x, y, w)
      U.bold(x, y + 2, L('Чем заняты дни', 'How the days are spent'), 19)
      for i, a in ipairs(acts) do
        local yy, on = y + 28 + (i - 1) * row, j.act == i
        U.round(x, yy, w, row - 4)
        if on then U.round(x + 3, yy + 3, w - 6, row - 10, 6); U.fill(x + 10, yy + 9, 8, 8) end
        U.bold(x + (on and 26 or 12), yy + 2, T(a[1]) .. (i == 6 and j.dig > 0 and ' · ' .. j.dig .. '%' or ''), 18)
        U.text(x + 12, yy + (row - 2) // 2, U.clip(sums(T(a[2])), 15, w - 20), 15)
        U.hit(x, yy, w, row - 4, function() j.act = i end)
      end
    end },
    { 'g', { L('Месяц', 'Month'), function() pass(28) end }, { (j.kind or j.left >= YEAR) and L('Год', 'Year') or L('До конца', 'To the end'), function() pass(min(YEAR, j.kind and YEAR or j.left)) end },
      j.dig >= 100 and { L('Бежать!', 'Escape!'), U.link('breakout') } or { L('Досрочно', 'Parole'), parole }, { L('Прошения', 'Petitions'), U.link('plea') } } }
end
U.dealsMore[#U.dealsMore + 1] = { {'Суд и закон', 'Court and law'}, 'law' }
-- the court and the police station lead to the law; the court also takes a juror for a day
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k = Town.at(t, i)
  if not k or k.id ~= 'court' and k.id ~= 'police' or not Town.isOpen(t, i) then return end
  local st, h = S.st, hero()
  b[#b + 1] = { 'b', L('Суд и закон', 'Court and law'), U.link('law') }
  if k.id ~= 'court' then return end
  b[#b + 1] = { 's', L('Одиннадцать человек уже согласны. Вы двенадцатый, и вас ждут к обеду.', 'Eleven people already agree. You are the twelfth, and they want their lunch.') }
  b[#b + 1] = { 'b', L('Присяжный на один день', 'Juror for a day'), function()
    local n = S.rnd(CASES.n)
    local c = CASES:get(n)
    st.min, h.energy, h.did.jury = st.min + 180, max(0, h.energy - 8), st.day // 7
    game('judge', { id = 'jury', lv = 1, n = n, q = 4, q2 = 5 }, function(score)
      local sum = min(t.gov, 8 * RATE * max(score, 25) // 100)
      S.pay({ t.id, 'gov' }, 'hero', sum, 'jury')
      S.note(T(c[1]) .. ': ' .. sums(T(c[5])) .. ' ' .. (score >= 50 and L('Виновен, и наказание по мерке. Зал молча встал.', 'Guilty, and the sentence fits. The room rose in silence.') or L('Осудили невиновного. Через неделю нашёлся настоящий.', 'You convicted an innocent person. A week later the real culprit was found.')) .. ' +' .. S.money(sum))
    end)
  end, '3' .. L(' ч', ' h'), h.jail and L('Вы в тюрьме.', 'You are in prison.') or h.traits and h.traits.record and L('С судимостью в присяжные не берут.', 'A juror cannot have a record.')
    or h.did.jury == st.day // 7 and L('На этой неделе вы уже заседали.', 'You have already sat this week.') or st.min + 180 > S.DAY and L('Сегодня уже не успеть.', 'Too late for that today.') or nil }
end
-- cases, terms and suspicions belong to the one who did it, not to the heir
S.on('begin', function() S.st.law = nil end)
