-- Work and career as the old game had them (src/07_jobs_career.lua, 40_gigs.lua, 23_trips.lua, 27_runs.lua,
-- 28_hands.lua, 06_time_week.lua), on the rules of this world: an employer is a building that stands, a post is one
-- of its tiers, and every cent of pay comes out of its owner's account. Here: the names of the professions, the Work
-- screen with its tabs, the pace of the week, what happens on a shift, leave, the board of odd jobs, the hard task,
-- business trips, runs and calls, the plan of the week and its summary.
-- A mini-game is asked for through game(id, args, done): S.Games[id] when there is one, else a throw by the hero's
-- qualities and skill. Ids: till load order ledger lock seek field truth pipes lathe dx cut scale tune quiz run.
local S = Sim
local L, K, W, Town, Hero, A, U, P, Scene = S.L, S.K, S.W, S.Town, S.Hero, S.A, S.U, S.People, S.Scene
local scr, clamp, max, min, F, T, money = U.screens, S.clamp, math.max, math.min, S.F, S.T, S.money
local RATE = 40
local M = {}
S.Work = M
local res, paid, halt, tab = nil, 0, nil, 1

-- The professions of a building: craft, load (1 desk, 2 on your feet, 3 heavy), the hard task, where the post is
-- sent on business, a run ('lorry', 'bus', 'train') or what a call to a village is about, then the names by tier
-- rate keys are tier * 10 + post index. No translation lookup during payroll.
local ROLES = S.data({
  farm = { rate={[11]=-5}, 8, 3, 'field', '', false, { {'Подёнщик на ферме','Farm day-laborer'} } },
  fishery = { 26, 3, 'seek', '', false, { {'Рыбак артели','Fisherman'} } },
  sawmill = { rate={[21]=20}, 4, 3, 'lathe', 'work', 'lorry', { {'Лесоруб','Lumberjack'} }, { {'Водитель грузовика','Lorry driver'} }, was = {'Извозчик','Cab driver'} },
  mine = { rate={[21]=15,[31]=15}, 26, 3, 'seek', 'work study', false, { {'Рабочий у геологов','Survey labourer'} }, { {'Шахтёр','Miner'} }, { {'Геолог','Geologist'} } },
  workshop = { rate={[12]=-5,[13]=-5,[22]=10}, 3, 2, 'lathe', 'work fair', {'трактор встал посреди поля','a tractor stopped in mid-field'},
    { {'Ученик мастерской','Workshop apprentice'}, {'Сапожник','Cobbler'}, {'Гончар','Potter'} }, { {'Мастер участка','Workshop artisan'}, {'Краснодеревщик','Cabinetmaker'}, {'Портной на заказ','Tailor'}, {'Автомеханик','Car mechanic'} } },
  factory = { rate={[12]=15,[22]=15,[23]=15}, 6, 3, 'lathe', 'work study fair', false, { {'Ученик мастерской','Workshop apprentice'}, {'Ученик электрика',"Electrician's helper"} }, { {'Мастер участка','Workshop artisan'}, {'Электрик','Electrician'}, {'Сварщик','Welder'} },
    { {'Бригадир смены','Shift foreman'}, {'Начальник цеха','Workshop manager'} }, { {'Управляющий производством','Production manager'} } },
  plant = { rate={[12]=10,[22]=15}, 6, 3, 'lathe', 'work fair audit study', false, { {'Рабочий на стройке','Building labourer'}, {'Подручный сантехника',"Plumber's mate"} }, { {'Техник производства','Plant technician'}, {'Крановщик','Crane operator'} },
    { {'Главный инженер цеха','Chief engineer'}, {'Инженер-энергетик','Power engineer'} }, { {'Директор компании','Company director'} } },
  market = { rate={[12]=-10}, 9, 2, 'till', 'fair', false, { {'Подсобник лавки','Shop helper'}, {'Курьер','Courier'} } },
  shop = { rate={[13]=5,[22]=5}, 9, 2, 'till', 'fair', false, { {'Подсобник лавки','Shop helper'}, {'Пекарь','Baker'}, {'Парикмахер','Barber'} }, { {'Старший продавец','Senior shop clerk'}, {'Кондитер','Confectioner'} } },
  store = { rate={[12]=5}, 9, 2, 'till', 'fair', false, { {'Подсобник лавки','Shop helper'}, {'Охранник','Security guard'} }, { {'Старший продавец','Senior shop clerk'}, {'Снабженец','Buyer for the plant'} }, { {'Бухгалтер предприятия','Senior accountant'} } },
  tavern = { rate={[11]=-10}, 20, 2, 'order', '', false, { {'Официант','Waiter'} }, { {'Повар','Cook'} } },
  cafe = { rate={[11]=-10,[21]=5}, 20, 2, 'order', '', false, { {'Официант','Waiter'} }, { {'Кондитер','Confectioner'} } },
  restaurant = { rate={[11]=-10,[31]=10}, 20, 2, 'order', 'fair', false, { {'Официант','Waiter'} }, { {'Повар','Cook'} }, { {'Шеф-повар','Head cook'} } },
  inn = { 9, 1, 'order', '', false, { {'Портье гостиницы','Hotel porter'} }, { {'Повар','Cook'} } },
  bank = { rate={[32]=15}, 11, 1, 'ledger', 'audit study', false, false, { {'Кассир банка','Bank teller'}, {'Счетовод конторы','Junior bookkeeper'} }, { {'Бухгалтер предприятия','Senior accountant'}, {'Аудитор','Auditor'}, {'Биржевой маклер','Stockbroker'} }, { {'Главный экономист','Chief economist'} } },
  bath = { rate={[11]=5}, 10, 2, 'order', '', false, { {'Парикмахер','Barber'} } },
  club = { rate={[11]=5}, 25, 1, 'tune', '', false, { {'Охранник','Security guard'} }, { {'Музыкант оркестра','Orchestra musician'} } },
  cinema = { rate={[11]=-5}, 23, 1, 'order', '', false, { {'Тапёр в кинотеатре','Cinema pianist'} }, { {'Киномеханик','Projectionist'} } },
  theatre = { 25, 1, 'tune', 'fair', false, { {'Музыкант оркестра','Orchestra musician'} }, { {'Артист театра','Actor'} }, { {'Дирижёр','Conductor'} } },
  library = { 13, 1, 'order', 'study', false, false, false, { {'Библиотекарь','Librarian'} } },
  stadium = { rate={[11]=5}, 24, 2, 'tune', '', false, { {'Охранник','Security guard'} }, { {'Тренер','Sports coach'} } },
  park = { rate={[11]=-15}, 10, 2, 'field', '', false, { {'Дворник службы','Municipal janitor'} } },
  school = { rate={[11]=-15}, 13, 1, 'quiz', 'study fair', false, { {'Дворник службы','Municipal janitor'} }, false, { {'Школьный учитель','School teacher'} } },
  college = { rate={[11]=-5}, 13, 1, 'quiz', 'study fair', false, { {'Секретарь-машинист','Typist'} }, false, { {'Школьный учитель','School teacher'}, {'Переводчик','Translator'} }, { {'Профессор кафедры','University professor'} } },
  university = { rate={[11]=-5,[33]=20}, 13, 1, 'quiz', 'study fair', false, { {'Секретарь-машинист','Typist'} }, false, { {'Переводчик','Translator'}, {'Археолог','Archaeologist'}, {'Архитектор','Architect'} }, { {'Профессор кафедры','University professor'} } },
  clinic = { 12, 2, 'dx', 'aid study', {'больной в селе, дороги размыло','a patient in a village, the roads are washed out'}, { {'Санитар','Orderly'} }, false, { {'Лечащий врач','Attending doctor'}, {'Фельдшер приёмного','Clinic paramedic'} } },
  hospital = { 12, 2, 'cut', 'aid study', {'больной в селе, дороги размыло','a patient in a village, the roads are washed out'}, { {'Санитар','Orderly'} }, { {'Медицинская сестра, медбрат','Nurse'} }, { {'Лечащий врач','Attending doctor'} }, { {'Главврач больницы','Chief physician'} } },
  pharmacy = { 12, 1, 'scale', 'study', false, false, { {'Фельдшер приёмного','Clinic paramedic'} }, { {'Аптекарь','Pharmacist'} } },
  townhall = { 16, 1, 'ledger', 'audit study', false, false, { {'Служащий городской управы','Town hall clerk'} }, { {'Помощник мэра города','Deputy mayor aide'} }, { {'Глава гор. департамента','Department head'} } },
  post = { 10, 2, 'order', '', false, { {'Почтальон','Postman'} }, { {'Телефонист на станции','Telephone operator'} } },
  police = { rate={[31]=10}, 24, 2, 'truth', 'audit', {'пропажа, и все показывают друг на друга','something is missing and all point at each other'}, false, { {'Постовой','Constable'} }, { {'Следователь','Detective'} }, { {'Городской прокурор','City prosecutor'} } },
  fire = { 10, 3, 'pipes', '', false, { {'Пожарный','Firefighter'} }, { {'Бригадир смены','Shift foreman'} } },
  court = { rate={[32]=25,[41]=20}, 14, 1, 'truth', 'audit', {'два брата делят одну корову','two brothers divide one cow'}, false, false, { {'Помощник адвоката','Legal counsel'}, {'Адвокат','Barrister'} }, { {'Судья','Judge'} } },
  paper = { 15, 1, 'truth', 'fair audit', {'там видели такое, что телефон не верит','they saw something the telephone does not believe'}, false, { {'Репортёр газеты','Newspaper reporter'}, {'Наборщик типографии','Typesetter'}, {'Фотограф','Photographer'} }, { {'Художник-оформитель','Designer'}, {'Рекламный агент','Advertising agent'} } },
  station = { rate={[12]=10,[21]=25}, 19, 2, 'lathe', 'work study', 'train', { {'Проводник поезда','Train attendant'}, {'Помощник машиниста','Fireman on a locomotive'} }, { {'Машинист поезда','Engine driver'} } },
  depot = { rate={[11]=-10,[21]=15}, 19, 2, 'lathe', 'work', 'bus', { {'Курьер','Courier'} }, { {'Водитель автобуса','Bus driver'} } },
  port = { rate={[21]=15}, 26, 3, 'seek', 'work', false, { {'Матрос','Sailor'} }, { {'Штурман','Navigator'} } },
})
local CRAFT = S.data({ {'Кожевник','Leatherworker'}, {'Ткач и портной','Weaver & Tailor'}, {'Слесарь-металлист','Metalworker'}, {'Столяр-плотник','Carpenter'}, {'Гончар-стекольщик','Potter & Glazier'},
  {'Механик-сборщик','Mechanic'}, {'Часовщик-ювелир','Watchmaker'}, {'Земледелец','Farmer'}, {'Торговец','Merchant'}, {'Городской мастер','Public Worker'},
  {'Учёт и финансы','Accounting & Finance'}, {'Лечебное дело','Medicine'}, {'Наука и школа','Teaching & Science'}, {'Право и закон','Law & Justice'}, {'Журналистика','Journalism'}, {'Госслужба и политика','Politics & Governance'},
  {'Электрик и связист','Electrician & Telecom'}, {'Сантехник','Plumber'}, {'Водитель','Driver'}, {'Повар и пекарь','Cook & Baker'}, {'Строитель','Builder'}, {'Программист','Programmer'}, {'Фото и кино','Photo & Film'}, {'Военное дело','Soldiering'}, {'Музыка и сцена','Music and stage'}, {'Море и недра','Sea and earth'} })
local CARGO = S.data({ {'мука','flour'}, {'кирпич','bricks'}, {'посуда','crockery'}, {'яблоки','apples'}, {'рояль','a grand piano'}, {'стекло','glass'}, {'почта','mail'}, {'мебель','furniture'} })
-- the games: the name of the task, what the boss calls for, how it comes back weeks later, what the board calls it
local HAND = S.data({
  tune = { {'Мелодия','A melody'}, {'Через час играть, а ноты доставили только что. Мокрые.','You play in an hour and the notes have just come. Wet.'}, {'Под вашим окном насвистывают ту мелодию. Почти верно.','That melody is whistled under your window. Almost right.'} },
  quiz = { {'Рассадка','The seating'}, {'Шестеро гостей стоят в дверях, и у каждого своё условие, где сидеть.','Six guests stand in the doorway, each with a condition on where to sit.'}, {'Двое из той рассадки поженились. Вас зовут на свадьбу, рассаживать.','Two from that seating got married. You are invited to the wedding, to seat the guests.'} },
  seek = { {'Поиск','The search'}, {'Участок большой, день короткий. Искать надо с умом.','The plot is large and the day is short. Search with wit.'}, {'Вашу находку поставили под стекло. Ваша фамилия там мельче, чем инвентарный номер.','Your find stands under glass. Your name is smaller than the inventory number.'}, {'поиск','a search'} },
  cut = { {'Операция','An operation'}, {'Привезли больного. Хирург один, и это вы.','A patient was brought in. There is one surgeon, and it is you.'}, {'Человек с тростью стоит под окном. Вы его зашивали. Он принёс рыбу и шрам, показать.','A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'} },
  dx = { {'Приём больного','Seeing a patient'}, {'Больной сидит в коридоре второй час, и никто не понимает, что с ним.','A patient has sat in the corridor for two hours and nobody can tell what is wrong.'}, {'Бывший больной узнал вас на улице и при всех задышал глубоко и чисто.','A former patient met you in the street and breathed deep and clear for all to see.'} },
  scale = { {'Лекарство по рецепту','A medicine by prescription'}, {'Рецепт сложный, аптекарь в отпуске, больной ждёт.','The prescription is tricky, the chemist is on leave, the patient waits.'}, {'Старушка, которой помог ваш порошок, теперь лечит им соседку, кота и ревматизм.','The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'} },
  pipes = { {'Сеть','The network'}, {'Где-то разрыв, полдома без света и воды. Схема есть, но на ней стоял чайник.','There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'}, {'Жильцы дома, где вы починили сеть, назвали вашим именем кран. Он не капает.','The tenants of the house you repaired named a tap after you. It does not drip.'}, {'трубы','pipes'} },
  lathe = { {'Точная деталь','An exact part'}, {'Нужна одна деталь, но точная. Заготовка тоже одна.','One part is needed, but an exact one. There is also one blank.'}, {'Вашу вещь привезли обратно. Не сломалась: просят вторую такую же, для сына.','Your piece was brought back. Not broken: they want another just like it, for the son.'} },
  till = { {'Очередь у кассы','The queue at the till'}, {'Кассир заболел, а очередь нет.','The cashier is ill, the queue is not.'}, {'Дама с собачкой нашла вас, чтобы сказать: сошлось до цента, и она пересчитала дважды.','The lady with the lapdog found you to say it was right to the cent, and she counted twice.'}, {'сдача','change'} },
  ledger = { {'Найти ошибку','Find the mistake'}, {'На столе три листа, и в каждом что-то не так. Отдать надо до вечера.','Three sheets on the desk, and something is wrong in each. They are due by evening.'}, {'Ревизия искала ошибку три дня и не нашла. Ревизор обиделся и пожал вам руку.','The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'}, {'ошибки в бумагах','mistakes in papers'} },
  order = { {'Всё по порядку','Everything in order'}, {'Час пик, все говорят сразу, записать некогда.','Rush hour, everybody talks at once, no time to write.'}, {'Гости до сих пор пересказывают тот вечер. С каждым разом вы в нём выше ростом.','The guests still retell that evening. Each time you grow taller in it.'}, {'память','memory'} },
  truth = { {'Показания','Testimonies'}, {'Четверо говорят разное, и все смотрят честными глазами.','Four people say four things, and all have honest eyes.'}, {'Тот, кого вы оправдали, прислал открытку. «Гуляю. Спасибо».','The one you cleared sent a postcard. "Out walking. Thank you."'}, {'кто лжёт','who lies'} },
  field = { {'Одним проходом','In one pass'}, {'Надо обойти всё до темноты и не делать лишних шагов.','Everything must be covered before dark without a wasted step.'}, {'На вашу работу приехали смотреть из соседнего района. Стояли молча, потом попросили вас показать ещё раз.','People came from the next district to see your work. They stood in silence, then asked to see it again.'}, {'путь без повторов','a path without repeats'} },
  load = { {'Погрузка','Loading'}, false, false, {'погрузка','loading'} },
  lock = { {'Замок','A lock'}, false, false, {'замок','a lock'} },
  run = { {'Рейс','A run'}, false, false, false },
})
-- The board of odd jobs: name, what is said, game, minutes, energy, pay in tenths of a day's wage, craft,
-- dark = { charge, odds, fine, days }. GI is what is needed to choose without reading the card: months, dark, building
local GIGS = S.data({
  { {'На ярмарке за прилавком','Behind a stall at the fair'}, {'Торговка отошла на час и оставила вам кассу. Час длинный.','The stallholder left you the till for an hour. A long hour.'}, 'till', 150, 12, 8, 9 },
  { {'Ставить шатры на ярмарке','Put up tents at the fair'}, {'Столбы, канаты и слон, который помогает не туда.','Poles, ropes and an elephant that helps the wrong way.'}, 'load', 180, 22, 10, 21 },
  { {'Подменить кассира','Stand in for the cashier'}, {'Кассир рожает, вернее, его жена, но он тоже не может.','The cashier is having a baby. His wife is, but he cannot work either.'}, 'till', 180, 12, 9, 9 },
  { {'Погрузить прицеп','Load a trailer'}, {'Хозяин спешит, шофёр обедает.','The owner is in a hurry, the driver is at lunch.'}, 'load', 150, 22, 9, 21 },
  { {'Разносить на свадьбе','Wait at a wedding'}, {'Сорок гостей, три официанта и один тамада, который считает вас племянником.','Forty guests, three waiters and a toastmaster who takes you for a nephew.'}, 'order', 210, 16, 10, 20 },
  { {'Проверить счета лавочника',"Check a shopkeeper's books"}, {'Лавочник подозревает, что его обманывает кот. Кот спокоен.','The shopkeeper suspects the cat of cheating him. The cat is calm.'}, 'ledger', 120, 8, 10, 11 },
  { {'Открыть замок вдове','Open a lock for a widow'}, {'Сундук мужа, ключ ушёл вместе с ним.',"Her husband's chest. The key went with him."}, 'lock', 90, 8, 9, 3 },
  { {'Найти пропажу','Find a lost thing'}, {'Обручальное кольцо где-то в огороде. Жених тоже, но его уже нашли.','A wedding ring is somewhere in the garden. So was the groom, but he has been found.'}, 'seek', 120, 14, 8, 8 },
  { {'Скосить луг','Mow a meadow'}, {'Луг большой, роса короткая.','The meadow is large, the dew is short.'}, 'field', 180, 22, 9, 8 },
  { {'Помирить соседей','Settle a quarrel'}, {'Четверо говорят разное о гусе. Гусь молчит.','Four people tell different stories about a goose. The goose is silent.'}, 'truth', 120, 8, 8, 14 },
  { {'Починить трубы в подвале','Mend pipes in a cellar'}, {'В подвале по щиколотку. Хозяин уже ловит там рыбу.','The cellar is ankle-deep. The owner has begun to fish there.'}, 'pipes', 150, 16, 11, 18 },
  { {'Развезти дрова','Deliver firewood'}, {'Печи голодны, прицеп узкий.','The stoves are hungry, the trailer is narrow.'}, 'load', 180, 22, 10, 10 },
  { {'Касса с секретом','A till with a secret'}, {'«Считай быстро, сдачу давай медленно, разницу пополам». Хозяин подмигивает обоими глазами.','"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'}, 'till', 150, 12, 22, 9, { {'Обман покупателей','Cheating customers'}, 16, 14, 7 } },
  { {'Поправить чужие книги',"Correct someone's books"}, {'В книге должно стать меньше, чем было. Налоговый инспектор приедет завтра.','The book must show less than there was. The tax inspector comes tomorrow.'}, 'ledger', 120, 8, 26, 11, { {'Подделка бумаг','Forging papers'}, 18, 30, 10 } },
  { {'Вскрыть конторский сейф','Open an office safe'}, {'«Сейф мой. Почти. Контора тоже не совсем».','"The safe is mine. Almost. So is the office."'}, 'lock', 120, 12, 30, 3, { {'Взлом','Breaking in'}, 22, 40, 14 } },
  { {'Ночная погрузка без накладной','Night loading without papers'}, {'Ящики тёплые и тикают. «Часы», говорит человек в кепке.','The crates are warm and they tick. "Clocks," says the man in the cap.'}, 'load', 180, 24, 24, 19, { {'Контрабанда','Smuggling'}, 18, 30, 12 } },
})
local GI = { '510 market', '510 market', '0 shop', '0', '0 tavern', '0 shop', '0', '0', '609 farm', '0', '0', '1103', 'd shop', 'd', 'd', 'd' }
-- What the hero is sent for: where to, what it is about, days
local KIND = S.data({
  work = { {'на другой завод','to another plant'}, {'Там пускают новый цех, и нужен человек, который уже видел такое живым.','They are starting a new shop and need someone who has seen one run.'}, 5 },
  study = { {'на курсы','on a course'}, {'Учат новому делу, кормят в столовой и в конце ставят отметку.','They teach new methods, feed you in a canteen and give a mark at the end.'}, 8 },
  fair = { {'на выставку','to a trade fair'}, {'Павильоны, оркестр и люди с карточками. Надо показать товар и присмотреть чужое.','Pavilions, a band and people with cards. Show the goods and look at what others have.'}, 4 },
  audit = { {'с проверкой','on an inspection'}, {'В тамошних бумагах концы не сходятся с концами. Разберитесь тихо.','The papers there do not add up. Sort it out quietly.'}, 5 },
  aid = { {'на помощь','to help out'}, {'Там не хватает рук: больных много, врачей мало.','They are short of hands: many sick and few doctors.'}, 6 },
})
-- what can be done there: name, hours, energy, points, quality (0: no luck needed), what it gives, the words, what a failure gives, the words, the kind
local ACTS = S.data({
  { {'Разобрать чужой станок по винтику','Take their machine apart'}, 4, 22, 3, 4, { skill = 2 }, {'Одна деталь осталась лишней. Станок пошёл быстрее.','One part was left over. The machine runs faster.'}, { st = 6 }, {'Лишних деталей осталось семь. Вечером собирали всем цехом.','Seven parts were left over. The whole shop put it back by evening.'}, 'work' },
  { {'Чай с местными мастерами','Tea with the local foremen'}, 2, 6, 2, 5, { pal = 1 }, {'К третьему стакану вам рассказали то, чего нет в чертежах.','By the third glass they told you what the drawings leave out.'}, { mood = 4 }, {'Говорили о рыбалке. Тоже полезно.','They talked about fishing. Useful too.'}, 'work' },
  { {'Остаться на ночную смену','Stay for the night shift'}, 6, 34, 3, 0, { st = 8 }, {'Ночью завод честнее. Вы нашли, где теряется пар.','A plant is more honest at night. You found where the steam escapes.'}, false, false, 'work' },
  { {'Спор с главным инженером','Argue with the chief engineer'}, 2, 10, 4, 4, { fame = 2, mood = 6 }, {'Он снял очки, протёр, надел и сказал: «Делайте».','He took off his glasses, wiped them and said: "Do it."'}, { st = 10, p = -1 }, {'Прав оказался он. Об этом узнали все три смены.','He was right. All three shifts heard about it.'}, 'work' },
  { {'Записать всё, что говорят','Write everything down'}, 5, 14, 2, 0, { skill = 2 }, {'Тетрадь кончилась, дальше писали на манжете.','The notebook ran out, so you went on writing on your cuff.'}, false, false, 'study' },
  { {'Вечер в читальном зале','An evening in the reading room'}, 4, 12, 2, 4, { skill = 2 }, {'Нужная книга стояла не там. Зато рядом нашлась лучше.','The right book was in the wrong place. A better one stood next to it.'}, { en = -4 }, {'Вы уснули на оглавлении. Библиотекарь укрыла вас газетой.','You fell asleep on the contents page. The librarian covered you with a newspaper.'}, 'study' },
  { {'Задать вопрос профессору','Ask the professor a question'}, 1, 6, 3, 4, { fame = 1, mood = 6 }, {'Профессор помолчал и сказал: «Вот это и есть тема».','The professor paused and said: "Now that is the subject."'}, { st = 6 }, {'Ответ был на странице четыре. Все уже были на девяностой.','The answer was on page four. Everybody else was on page ninety.'}, 'study' },
  { {'Помочь соседу по парте','Help the one at the next desk'}, 3, 8, 2, 5, { pal = 1 }, {'Вы объясняли и наконец сами поняли.','You explained it and finally understood it yourself.'}, { mood = 4 }, {'Теперь не понимаете вдвоём.','Now you both do not understand.'}, 'study' },
  { {'Обойти все павильоны','Walk round every pavilion'}, 4, 18, 2, 0, { mood = 8 }, {'Вы видели машину, которая чистит картошку, и картошку, которая от неё убегала.','You saw a machine that peels potatoes, and potatoes running away from it.'}, false, false, 'fair' },
  { {'Встать у своего стенда','Stand at your own stall'}, 5, 20, 3, 5, { fame = 2 }, {'К обеду у стенда толпа. Кто-то купил даже образец и стул.','By noon there is a crowd. Somebody even bought the sample and the chair.'}, { st = 5 }, {'Подошли двое. Спросили, где здесь пиво.','Two people came up. They asked where the beer was.'}, 'fair' },
  { {'Раздать карточки','Hand out cards'}, 2, 8, 2, 5, { pal = 1 }, {'Одну карточку вам вернули с адресом на обороте.','One card came back with an address on the other side.'}, { mood = -2 }, {'Карточками играли дети. Счёт был крупный.','Children played a game with your cards. It was a high-scoring one.'}, 'fair' },
  { {'Подсмотреть новинку у соседей',"Peek at the neighbours' novelty"}, 2, 8, 4, 6, { skill = 3 }, {'Чехол сдуло ветром ровно на минуту. Вам хватило.','The wind lifted the cover for exactly a minute. It was enough.'}, { p = -2, st = 8 }, {'Вас попросили выйти. Очень вежливо, вдвоём.','You were asked to leave. Very politely, by two men.'}, 'fair' },
  { {'Поднять все накладные','Go through every invoice'}, 5, 16, 2, 4, { skill = 2 }, {'Один и тот же мешок купили шесть раз.','The same sack was bought six times.'}, { st = 6 }, {'Пыль, чихание, ничего. Зато теперь тут порядок.','Dust, sneezing, nothing. At least the shelf is tidy now.'}, 'audit' },
  { {'Пересчитать мешки на складе','Count the sacks in the store'}, 4, 22, 2, 0, { mood = 2 }, {'По бумагам двести, на складе сто сорок и одна удивлённая кошка.','Two hundred on paper, a hundred and forty in the store and one surprised cat.'}, false, false, 'audit' },
  { {'Разговорить кладовщика','Get the storekeeper talking'}, 2, 6, 3, 5, { pal = 1 }, {'Он ждал этого вопроса четыре года.','He had waited four years for that question.'}, { st = 4 }, {'Он глухой. Или очень умный.','He is deaf. Or very clever.'}, 'audit' },
  { {'Принять конверт и не заметить','Take the envelope and see nothing'}, 1, 2, -4, 0, { bribe = 1 }, {'Конверт лёгкий, на душе тяжело.','The envelope is light, the heart is heavy.'}, false, false, 'audit' },
  { {'Принять всю очередь','See the whole queue'}, 6, 28, 3, 0, { fame = 3, skill = 2 }, {'Последним зашёл сторож. Просто поговорить.','The last one in was the watchman. Just to talk.'}, false, false, 'aid' },
  { {'Объехать дальние дворы','Visit the far farms'}, 5, 22, 3, 2, { trust = 3, mood = 6 }, {'Заплатили яйцами, мёдом и честным словом.','They paid in eggs, honey and their word.'}, { hp = -4 }, {'Дорогу размыло. Обратно вас вели под руки больные.','The road was washed out. The patients helped you back.'}, 'aid' },
  { {'Научить местных сестёр','Teach the local nurses'}, 3, 12, 2, 5, { pal = 1 }, {'Через день они поправляли уже вас.','A day later they were correcting you.'}, { mood = 2 }, {'Они и так всё умели. Не хватало бинтов.','They knew it all. What they lacked was bandages.'}, 'aid' },
  { {'Погулять по чужому городу','Wander about the strange town'}, 2, 6, 0, 0, { st = -12, mood = 8 }, {'Вы заблудились ровно настолько, насколько хотелось.','You got lost exactly as much as you wanted to.'}, false, false, false },
  { {'Открытки и гостинцы домой · $4','Postcards and presents for home · $4'}, 1, 2, 0, 0, { gift = 1 }, {'Продавец выбрал за вас. Вкус у него лучше.','The shopkeeper chose for you. His taste is better.'}, false, false, false },
})
-- The pages: t title, x text, o = { label, what it changes, what came of it; q: the quality it takes (add: how much
-- easier), odds: the share of bad luck, bad and bt: what a failure changes and its words, need: dollars, act: see special() }
local SC = S.data({
  e1 = { t = {'Срочный заказ на участке','Urgent Order on Shift'}, x = {'Поступил горящий заказ ({e}). Начальник предлагает двойную оплату за вечер (+{1}), но полная задержка сорвёт вечерние занятия.','A rush order arrived ({e}). The boss offers +{1} for evening overtime, which conflicts with evening study.'},
    o = { { {'Взять подработку (+{1}, -10 сил, +7 напр.)','Work late (+{1}, +7 stress)'}, { pay = 16, en = -10, st = 7, rec = 1 } }, { {'Помочь 1 час (+{2}, успеть на учёбу)','Help 1h (+{2}, keep evening)'}, { pay = 8, en = -5, st = 3 } }, { {'Отказаться и уйти вовремя','Decline & leave on time'}, false } } },
  e2 = { t = {'Обучение стажёра','Mentoring a Newcomer'}, x = {'В {e} прислали неопытного новичка. Если взяться его обучать — потеряете темп, но заработаете авторитет и рост мастерства.','A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'},
    o = { { {'Взять шефство (+4 к навыку, рекомендация, +5 напр.)','Mentor rookie (+4 skill, rec, +5 stress)'}, { skill = 4, rec = 1, st = 5 } }, { {'Показать только основы (+2 к навыку)','Show basics (+2 skill)'}, { skill = 2 } }, { {'Заниматься только своей нормой','Focus on own quota'}, false } } },
  e3 = { t = {'Брак в партии / Ошибка в отчёте','Batch Defect / Audit Glitch'}, x = {'Перед сдачей обнаружилась чужая недоделка. Если промолчать — могут оштрафовать всю смену на {3}; если исправить самому — потратите силы.','Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a {3} shift fine.'},
    o = { { {'Исправить самому (-14 сил, +3 к навыку, премия +{2})','Fix it yourself (-14 en, +3 skill, +{2})'}, { en = -14, pay = 8, skill = 3 } }, { {'Доложить старшему по инструкции (+4 напр.)','Report formally (+4 stress)'}, { st = 4 } }, { {'Авось пронесёт (риск вычета -{3})','Hope nobody notices (risk -{3})'}, false, false, odds = 55, bad = { pay = -12 } } } },
  e4 = { t = {'Рацпредложение на работе','Efficiency Idea at Work'}, x = {'Вы заметили, как ускорить процесс в «{e}». Оформление займёт вечер, зато поднимет оклад и репутацию!','You spotted a way to streamline work at {e}. Drafting it raises your base pay!'},
    o = { { {'Внедрить идею (-12 сил, постоянный оклад +$3/нед!)','Implement idea (-12 en, base pay +$3/wk!)'}, { en = -12, raise = 3 } }, { {'Поделиться с коллегами (+дружба на работе)','Share with coworkers (+trust)'}, { mood = 8, trust = 6 } }, { {'Не высовываться (сберечь силы)','Keep quiet (save energy)'}, false } } },
  e5 = { t = {'Задержка жалованья','Late wages'}, x = {'Касса пуста, мастер просит всех потерпеть. Люди собираются идти к хозяину.','The till is empty and the foreman asks everyone to wait. People want to go to the owner.'},
    o = { { {'Идти со всеми (+6 нервы, +6 доверия)','Go with them (+6 stress, +6 trust)'}, { st = 6, trust = 6, cash = 3 } }, { {'Договориться о своём тихо (+$4)','Settle your own quietly (+$4)'}, { cash = 4, trust = -3 } }, { {'Подождать молча (+3 нервы)','Wait in silence (+3 stress)'}, { st = 3 } } } },
  e6 = { t = {'Напарник поранился','A coworker is hurt'}, t2 = {'Коллега слёг','A colleague is ill'}, x = {'Человек рядом не может работать. Смену всё равно надо закрыть.','The person next to you cannot work, but the shift must be finished.'},
    o = { { {'Сделать за двоих (-16 сил, рекомендация)','Work for two (-16 en, recommendation)'}, { en = -16, rec = 1, trust = 5 } }, { {'Помочь и позвать врача (-6 сил, +4 доверия)','Help and call a medic (-6 en, +4 trust)'}, { en = -6, trust = 4 } }, { {'Делать только своё (-4 доверия)','Do only your part (-4 trust)'}, { trust = -4 } } } },
  e7 = { t = {'Проверка из управы','Town inspection'}, x = {'Инспектор спрашивает о порядках на месте. Начальник смотрит на вас.','An inspector asks how things are run here. The boss is watching you.'},
    o = { { {'Сказать правду (+6 известности, +8 нервы)','Tell the truth (+6 fame, +8 stress)'}, { fame = 6, st = 8 } }, { {'Ответить уклончиво (+2 нервы)','Stay vague (+2 stress)'}, { st = 2 } }, { {'Похвалить начальника (+$5, -3 доверия)','Praise the boss (+$5, -3 trust)'}, { cash = 5, trust = -3 } } } },
  e8 = { t = {'Праздник в коллективе','A staff party'}, x = {'Сегодня отмечают юбилей. Скидываются по $3, завтра рано вставать.','An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'},
    o = { { {'Остаться до конца (-$3, -10 сил, -12 нервы)','Stay to the end (-$3, -10 en, -12 stress)'}, { cash = -3, en = -10, st = -12, mood = 8, trust = 5 } }, { {'Заглянуть на час (-$3, -5 нервы)','Drop in for an hour (-$3, -5 stress)'}, { cash = -3, st = -5, trust = 2 } }, { {'Пойти домой спать (+6 сил)','Go home to sleep (+6 en)'}, { en = 6, trust = -1 } } } },
  e9 = { t = {'Новый станок, новые правила','New equipment'}, x = {'Привезли новинку, и никто не знает, как с ней работать. Инструкция толстая.','New equipment has arrived and nobody knows how to use it. The manual is thick.'},
    o = { { {'Разобраться самому (-12 сил, +5 навыка)','Figure it out (-12 en, +5 skill)'}, { en = -12, skill = 5 } }, { {'Учиться вместе (-5 сил, +2 навыка)','Learn together (-5 en, +2 skill)'}, { en = -5, skill = 2, trust = 2 } }, { {'Работать по-старому','Keep to the old way'}, false } } },
  j1 = { t = {'За старшего','In charge'}, x = {'Начальник заболел и оставил вам ключи, печать и записку «Только ничего не трогайте».','The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},
    o = { { {'Навести порядок','Put things in order'}, { fame = 3, cash = 6, en = -14 }, {'Начальник вернулся и неделю ничего не мог найти. Потом понял, что всё на месте.','The boss came back and could find nothing for a week. Then he saw that everything was in its place.'}, q = 4, add = 2, bad = { st = 10 }, bt = {'Вы тронули.','You touched something.'} },
      { {'Ничего не трогать','Touch nothing'}, { st = -4, mood = 3 }, {'Печать пролежала неделю. Мир не рухнул.','The stamp lay there for a week. The world did not end.'} }, { {'Отпустить всех пораньше','Send everyone home early'}, { trust = 8, st = -6 }, {'Вас будут вспоминать на каждом юбилее.','They will remember you at every anniversary.'} } } },
  j2 = { t = {'Новенький','The new one'}, x = {'К вам приставили новичка. Он записывает каждое ваше слово, включая «ой».','A newcomer has been put next to you. They write down every word you say, including "oops".'},
    o = { { {'Учить как следует','Teach properly'}, { en = -10, trust = 5, skill = 2 }, {'Объясняя, вы нашли собственную ошибку десятилетней давности.','While explaining you found your own mistake, ten years old.'} }, { {'Отправить за квадратным сверлом','Send for a square drill'}, { mood = 10 }, {'Вернулся к вечеру. С квадратным сверлом.','Back by evening. With a square drill.'} },
      { {'Дать спокойно смотреть','Let them just watch'}, { st = -3 }, {'Через месяц он работал вашими движениями.','A month later they worked with your gestures.'} } } },
  j3 = { t = {'Ошибка в чертеже','A mistake in the drawing'}, x = {'По чертежу труба проходит сквозь главного бухгалтера. Подписали уже трое.','According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},
    o = { { {'Сказать вслух','Say it aloud'}, { fame = 4, st = 5, mood = 6 }, {'Тишина. Потом бухгалтер пожал<|а> вам руку.','Silence. Then the accountant shook your hand.'} }, { {'Поправить тихо','Correct it quietly'}, { en = -8, skill = 2 }, {'Трубу провели в обход. Никто не узнал, чем рисковали.','The pipe went round. Nobody ever knew the risk.'} },
      { {'Подписать четвёртым','Sign as the fourth'}, { st = 8 }, {'Трубу провели. Бухгалтера пересадили.','The pipe was laid. The accountant was moved.'} } } },
  j4 = { t = {'Юбилей конторы',"The firm's anniversary"}, x = {'Накрыли столы, вывесили стенгазету. В ней ваш портрет. Нос явно не ваш.','Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},
    o = { { {'Сказать тост','Propose a toast'}, { trust = 8, fame = 3, food = 20 }, {'Смеялись даже в бухгалтерии.','Even the accounts office laughed.'}, q = 5, add = 2, bad = { st = 6, food = 20 }, bt = {'Тост был длиннее, чем терпение.','The toast was longer than the patience.'} },
      { {'Танцевать','Dance'}, { mood = 14, en = -10, st = -10 }, {'Вы и не знали, что умеете. Теперь знают все.','You did not know you could. Now everybody knows.'} }, { {'Есть и наблюдать','Eat and watch'}, { food = 35, mood = 4 }, {'Салат был лучшим докладчиком вечера.','The salad was the best speaker of the night.'} } } },
  r1 = { t = {'Попутчик с шахматами','A fellow traveller with chess'}, x = {'Старик напротив расставил фигуры. Вместо ладьи у него солонка, вместо ферзя напёрсток.','The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
    o = { { {'Сыграть','Play'}, { mood = 10, st = -8 }, {'Вы взяли напёрсток. Старик снял шляпу.','You took the thimble. The old man raised his hat.'}, q = 4, add = 1, bad = { mood = 5, st = -8 }, bt = {'Мат солонкой.','Checkmated by a salt cellar.'} },
      { {'Попросить рассказать о себе','Ask about his life'}, { trust = 3, mood = 6 }, {'Он проехал эту дорогу сорок раз и ни разу не смотрел в окно.','He has travelled this road forty times and never once looked out of the window.'} }, { {'Спать','Sleep'}, { en = 10 }, {'Вам снилось, что вы конь.','You dreamt you were a knight.'} } } },
  r2 = { t = {'Весёлая компания','Merry company'}, x = {'Трое в кепках предлагают сыграть «просто так, по доллару». Колода у них своя, тёплая.','Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
    o = { { {'Сыграть · $6','Play · $6'}, { cash = 14 }, {'Они не ожидали. Вы вышли на станцию раньше.','They did not expect it. You got off early.'}, need = 6, odds = 80, bad = { cash = -6 }, bt = {'Пять тузов. Вы видели все пять.','Five aces. You saw all five.'} },
      { {'Позвать проводника','Call the conductor'}, { fame = 2, st = 3 }, {'Проводник сел четвёртым.','The conductor sat down as the fourth.'} }, { {'Отвернуться к окну','Turn to the window'}, { mood = 2 }, {'В окне поле, корова и никакого обмана.','In the window there are a field, a cow and no tricks.'} } } },
  r3 = { t = {'Чужой ребёнок',"Somebody's child"}, x = {'Мальчик лет пяти сел рядом и сообщил, что его мама «сейчас придёт». Это было две станции назад.','A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
    o = { { {'Искать маму по вагонам','Look for the mother'}, { en = -12, trust = 5, fame = 3, mood = 8 }, {'Нашли в вагоне-ресторане. Она искала его там же.','You found her in the dining car. She was looking for him there.'} }, { {'Кормить пирожком и ждать · $1','Feed him a pie and wait · $1'}, { cash = -1, mood = 10 }, {'Мама пришла. Мальчик представил вас как старого друга.','The mother came. The boy introduced you as an old friend.'} },
      { {'Сдать дежурному','Hand him to the guard'}, { st = 3 }, {'Дежурный вздохнул и достал вторую кружку.','The guard sighed and took out a second mug.'} } } },
  r4 = { t = {'Стоим','Not moving'}, x = {'Впереди замело дорогу, или упало дерево, или уснул стрелочник. Говорят разное. Стоим уже два часа.','Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
    o = { { {'Идти расчищать','Go and clear the way'}, { en = -20, fame = 3, mood = 6 }, {'Это был уснувший стрелочник. Расчистили и его.','It was the sleeping signalman. You cleared him too.'} }, { {'Развести чай на всех','Make tea for everybody'}, { trust = 4, mood = 6, st = -5 }, {'К отправлению вагон был одной семьёй. Довольно шумной.','By the time you left, the carriage was one family. A rather loud one.'} },
      { {'Ругаться с начальником поезда','Quarrel with the train master'}, { st = 6 }, {'Он согласился со всем. Поезд стоял дальше.','He agreed with everything. The train stayed where it was.'} } } },
  r5 = { t = {'Чемодан не тот','The wrong suitcase'}, x = {'Вы открыли чемодан, а там чужое: ноты, фрак и живая черепаха.','You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},
    o = { { {'Вернуть на вокзал','Take it back to the station'}, { mood = 8, fame = 3, en = -6 }, {'Скрипач плакал и обнимал черепаху. Вам вручили билеты и ваш чемодан.','The violinist wept and hugged the tortoise. You got tickets and your own case.'} }, { {'Продать фрак','Sell the tailcoat'}, { cash = 11, mood = -6 }, {'Черепаху вы отпустили. Она ушла, не оглядываясь, к вечеру.','You let the tortoise go. It left without looking back, by evening.'} } } },
  r6 = { t = {'Песня до поворота','A song to the bend'}, x = {'Попутчик поёт. Громко и одну и ту же песню. До города ещё далеко.','Your companion sings. Loudly, and always the same song. The town is still far.'},
    o = { { {'Подпевать','Sing along'}, { mood = 10, st = -10 }, {'К концу дороги у вас было два голоса и одна хрипота.','By the end of the road there were two voices and one sore throat.'} }, { {'Предложить другую песню','Suggest another song'}, { mood = 8, trust = 3 }, {'Он знал и эту. Мотив оказался тот же.','He knew that one too. The tune was the same.'}, odds = 50, bad = { st = 4 }, bt = {'Он знал и эту. Мотив оказался тот же.','He knew that one too. The tune was the same.'} },
      { {'Терпеть','Bear it'}, { st = 5 }, {'Ночью вы поймали себя на втором куплете.','At night you caught yourself on the second verse.'} } } },
  r7 = { t = {'Стоянка пять минут','A five-minute stop'}, x = {'На перроне торгуют варёной картошкой с укропом. Запах слышен до последнего вагона. Паровоз уже свистнул один раз.','Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
    o = { { {'Бежать за картошкой · $1','Run for the potatoes · $1'}, { cash = -1, food = 35, mood = 8 }, {'Успели. Весь вагон вам завидует.','You made it. The whole carriage envies you.'}, need = 1, q = 3, add = 3, bad = { cash = -1, en = -16, food = 20 }, bt = {'Поезд вы догнали на бегу, с картошкой в шапке.','You caught the train at a run, potatoes in your cap.'} },
      { {'Купить в окно, что дадут · $2','Buy from the window · $2'}, { cash = -2, food = 20, stock = 2 }, {'Дали солёный огурец и совет.','You got a pickled cucumber and some advice.'}, need = 2 }, { {'Нюхать','Just smell it'}, { mood = 2, food = -3 }, {'Это тоже немного еда.','That is a little like eating.'} } } },
  r8 = { t = {'Разговор в темноте','Talk in the dark'}, x = {'Свет погас. Голос сверху вдруг спросил: «А вы бы поменяли свою жизнь, если бы дали?»','The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
    o = { { {'«Поменял<|а> бы»','"I would"'}, { mood = -3, st = -8 }, {'«И я», ответили сверху. Стало легче обоим.','"So would I," came the answer. It helped you both.'} }, { {'«Нет»','"No"'}, { mood = 10 }, {'Вы сами удивились, как быстро ответили.','You were surprised how fast you said it.'} },
      { {'Сделать вид, что спите','Pretend to be asleep'}, { st = 2 }, {'Утром все делали вид, что спали.','In the morning everybody pretended they had slept.'} } } },
  tof = { t = {'Командировка','A business trip'}, x = {'Вас вызывают в контору. «Собирайтесь. Город {c}. Билет и гостиница за наш счёт, суточные каждый день, комната дома подождёт».','You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
    o = { { {'Ехать {w} · дней {n}, по {m}','Go {w} · {n} days, {m} each'}, false, false, act = 'go' }, { {'Просить суточные побольше','Ask for a bigger allowance'}, false, {'Поторговались и поехали.','You bargained and went.'}, act = 'more' },
      { {'Отказаться','Refuse'}, { st = 3 }, {'Поехал племянник директора. Потеряли обоих: его и чемодан.',"The director's nephew went. They lost both him and the suitcase."}, act = 'no' } } },
  te1 = { t = {'Домой','Home again'}, x = {'Город {c} остался за окном вагона. {m}','The town of {c} is behind the carriage window. {m}'}, o = { { {'Промолчать о поездке','Say nothing about it'}, { mood = 3, st = -4 }, {'Спросили только про погоду. Погода была хорошая.','They only asked about the weather. It was good.'} } } },
  te2 = { t = {'Домой','Home again'}, x = {'Город {c} остался за окном вагона. {m}','The town of {c} is behind the carriage window. {m}'}, o = { { {'Рассказать в двух словах','Tell it in two words'}, { mood = 6, st = -4 }, {'«Нормально», сказали вы. Вас поняли.','"Fine," you said. They understood.'} } } },
  te3 = { t = {'Домой','Home again'}, x = {'Город {c} остался за окном вагона. {m}','The town of {c} is behind the carriage window. {m}'}, o = { { {'Рассказать за ужином','Tell it over supper'}, { mood = 9, st = -4 }, {'Слушали внимательно. Даже чайник.','Everyone listened. Even the kettle.'} } } },
  te4 = { t = {'Домой','Home again'}, x = {'Город {c} остался за окном вагона. {m}','The town of {c} is behind the carriage window. {m}'}, o = { { {'Рассказывать неделю','Tell it for a week'}, { mood = 12, st = -4 }, {'К пятнице история обросла медведем.','By Friday the story had grown a bear.'} } } },
  hc = { t = {'Трудное дело','A hard task'}, x = {'{q}','{q}'}, o = { { {'Взяться самому','Do it yourself'}, false, {'Вы засучили рукава. Дело ждёт: «Работа», «Трудное дело».','You rolled up your sleeves. The task waits: Work, A hard task.'}, act = 'hard' },
    { {'Уступить другому','Leave it to another'}, { st = -3 }, {'Другой справился. Теперь рассказывает об этом за обедом, каждый раз с новыми подробностями.','Somebody else managed. Now he tells it at lunch, each time with new details.'} } } },
  ht = { t = {'Вас вспомнили','You are remembered'}, x = {'{h}','{h}'}, o = { { {'Посидеть вместе','Sit together'}, { mood = 12, st = -10, fame = 2 }, {'Чай остыл дважды.','The tea went cold twice.'} },
    { {'Попросить замолвить слово начальству','Ask to put in a good word'}, { trust = 4, rec = 1 }, {'Слово замолвили. Длинное, на двух листах.','They put in a word. A long one, on two sheets.'} } } },
  hcl = { t = {'Жалоба','A complaint'}, x = {'Начальник кладёт на стол письмо. В нём про вашу работу, с подробностями и кляксой.','The boss lays a letter on the desk. It is about your work, with details and a blot.'}, o = {
    { {'Переделать за свой счёт','Redo it at your own cost'}, { cash = -8, en = -15, trust = 3, skill = 2 }, {'Переделали. Вторую жалобу тот же человек написал на погоду.','You redid it. The same person wrote the next complaint about the weather.'} },
    { {'Объяснить, что так бывает','Explain that such things happen'}, { st = 8, pay = -10 }, {'Начальник согласился, что бывает, и удержал за это.','The boss agreed that it happens and docked you for it.'} } } },
})

-- What the module keeps in the save --------------------------------------------------------------------------------
local function wk()
  local st = S.st
  local w = st.wk
  if not w then
    w = { tempo = 2, ev = -30, ei = 0, gig = -1, hl = -9, hn = st.day + 10, hk = 0, h3 = 0, log = {}, tn = st.day + 21, tno = 0, tw = st.day + 14, rn = 0, rest = 0, rem = 0, road = 0 }
    st.wk = w
  end
  return w
end
local function TT(v) if type(v) == 'string' then return L(v, v) end return T(v) end
function M.resetTab() tab=1 end
local function roleAt(t, plot) local k = Town.at(t, plot); return k and ROLES:get(k.id), k end
-- Pay is not the same for every post of a tier: the trade, the danger and the load of the building, and the post itself
-- (an electrician's helper earns more than a waiter, who lives on tips). Per cent of the tier's pay.
local KPAY = { farm = -15, fishery = -5, sawmill = 5, mine = 25, workshop = 0, factory = 10, plant = 15, market = -10, shop = -10, store = -5,
  tavern = -10, cafe = -10, restaurant = 0, inn = -10, bank = 15, bath = -10, club = 0, cinema = -5, theatre = 5, library = -5, stadium = 0,
  park = -15, school = 0, college = 5, university = 10, clinic = 0, hospital = 5, pharmacy = 5, townhall = 10, post = -5, police = 10,
  fire = 15, court = 20, paper = 5, station = 10, depot = 5, port = 10 }
function M.payPct(t, plot, tier)
  local r, k = roleAt(t, plot)
  if not k then return 100 end
  local n = 100 + (KPAY[k.id] or 0) + (r and r[2] == 3 and 5 or 0)
  local l = r and r[5 + tier]
  return n + (l and r.rate and r.rate[tier*10+plot%#l+1] or 0)
end
-- the name of a post: by the building, the tier and the plot (two shops need not call their people alike)
function M.title(t, plot, tier)
  local k=Town.at(t,plot)
  return M.postName(k and k.id,plot,tier,S.year())
end
function M.postName(id, plot, tier,year)
  local r = id and ROLES:get(id)
  local l = r and r[5 + tier]
  if not l then return S.cap(T(K.tier[tier].name)) end
  if r.was and tier == 2 and year < 1912 then return TT(r.was) end
  return TT(l[plot % #l + 1])
end
local function craft(r) return r and T(CRAFT:get(r[1])) or L('Умение', 'Skill') end
-- who pays the hero's wages, a week of them, the town, the kind of the building
local function boss()
  local job = S.st.hero.job
  if not job then return end
  local t = S.st.towns[job.town]
  local k = Town.at(t, job.plot)
  return { t.id, k and k.pub and 'gov' or 'biz' }, Hero.pay(t, job.tier, job.plot), t, k
end
-- money to the hero from an account, as much as it has; below zero: from the hero, as much as he has. Answers the sum
local function give(acct, n, why)
  if n > 0 then
    if acct ~= 'world' then n = min(n, max(0, S.st.towns[acct[1]][acct[2]])) end
    if n > 0 then S.pay(acct, 'hero', n, why) end
  elseif n < 0 then
    n = -min(-n, max(0, S.st.hero.cash))
    if n < 0 then S.pay('hero', acct, -n, why) end
  end
  return n
end
-- skill pays: up to a quarter on top of the pay of the post
local function plusPct(h, tier) return clamp((h.skill - K.tier[tier].skill) // 3, 0, 25) end
-- One calculation for a real shift, the character sheet, vacancies and the forecast.
local function weekPay(h, job, tempo)
  local t = S.st.towns[job.town]
  local base = Hero.pay(t, job.tier, job.plot)
  if job.tier>=2 and t.scarcity then base=base+base*t.scarcity//100 end
  local wage = base + S.Body.craftBonus(Town.at(t, job.plot), base)
  tempo = tempo or (S.st.wk and S.st.wk.tempo) or 2
  local extra = tempo == 3 and wage * 15 // 100 or tempo == 1 and -(wage // 10) or 0
  if S.Career.spec(h,job) then extra=extra+base*5//100 end
  return max(0, wage + wage * plusPct(h, job.tier) // 100 + extra + (job.plus or 0))
end
function M.shiftPay(h, job, tempo)
  -- Only divide once, after all bonuses. The first shifts receive the leftover cents.
  local total = weekPay(h, job, tempo)
  return total // 6 + ((job.wn or 0) % 6 < total % 6 and 1 or 0)
end
M.weekPay = weekPay
M.week = wk
local function learn(n)
  local h = S.st.hero
  n = min(100, h.skill + n) - h.skill
  if n <= 0 then return '' end
  h.skill = h.skill + n
  return ' ' .. craft(h.job and roleAt(S.st.towns[h.job.town], h.job.plot)) .. ' +' .. n .. '.'
end
-- fame goes through S.Self.fame (42_self): a good name grows as the town lets it
local function fame(n) S.Self.fame(S.st.hero.town, n) end
local function dead() if S.st.hero.dead then S.forget(); U.home('dead'); return true end end
-- What a page changes, written as data: cash (old dollars), pay (per cent of a week's pay), en, mood, st (nerves
-- are mood here), hp, food, stock, skill, rec, fame, trust, raise. Answers it in words
local function fx(e)
  local h, out = S.st.hero, {}
  local acct, pay = boss()
  local c = (e.cash or 0) * RATE + (e.pay or 0) * (pay or 420) // 100
  if c ~= 0 then
    c = give(acct or { h.town, 'biz' }, c, 'bonus')
    if c ~= 0 then out[1] = (c > 0 and '+' or '-') .. money(c > 0 and c or -c) end
  end
  -- the rest that is common goes through the one applier of 42_self; money comes from the employer above
  S.Self.apply(e, { as = { en = 'energy', st = 'stress', hp = 'health', cash = '_', pay = '_', skill = '_', raise = '_' }, why = 'work', parts = out })
  local s = S.Self.words(out)
  if e.skill then s = s .. learn((e.skill + 1) // 2) end
  local job = h.job
  if e.raise and job and (job.raises or 0) < 6 then
    job.plus, job.raises = (job.plus or 0) + e.raise * RATE, (job.raises or 0) + 1
    s = s .. ' ' .. F(L('Жалованье теперь {1} в неделю.', 'Your pay is now {1} a week.'), money(weekPay(h, job)))
  end
  return (s:gsub('^ ', ''))
end
-- 0 failed .. 3 brilliant
local function stars(score) return score < 35 and 0 or score < 60 and 1 or score < 85 and 2 or 3 end
local STAT = 'ledger4 dx4 quiz4 truth4 till4 order4 lathe3 pipes3 lock3 cut3 scale3 tune3 run3 field2 load1 seek6'
local function game(id, args, done)
  local G = S.Games
  if G and G[id] then return G[id](args, done) end
  local h = S.st.hero
  done(clamp(20 + h.skill * 2 // 5 + Hero.q(tonumber(STAT:match(id .. '(%d)')) or 3) * 7 + S.rnd(46), 0, 100))
end
-- the law has seen a dark deed: 87 may put a court here. charge: a pair; fine in old dollars
function M.caught(t, charge, fine, days)
  local n = -give({ t.id, 'gov' }, -fine * RATE, 'fine')
  fame(-6)
  S.news({ '{1}: штраф {2}.', '{1}: a fine of {2}.' }, t.id, charge, money(n))
  return F(L('Штраф {1}.', 'A fine of {1}.'), money(n))
end
local function show(s, kind, text, title)
  res = { s = s, k = kind, g = text, t = title }
  U.go('work_done')
end

-- Pages ---------------------------------------------------------------------------------------------------------------
local function fill(s, a)
  if s:find('$', 1, true) and S.Story then s = S.Story.sums(s) end
  if s:find('<', 1, true) then
    local fem = a.f
    if fem == nil then fem = S.st.hero.sex == 2 end
    s = s:gsub('<(.-)|(.-)>', fem and '%2' or '%1')
  end
  if s:find('{', 1, true) then
    local _, pay, _, k = boss()
    pay = pay or 420
    s = s:gsub('{(%w)}', function(c)
      if c == 'c' then return Town.name(S.st.towns[a.c])
      elseif c == 'e' then return k and T(k.name) or ''
      elseif c == 'w' then return T(KIND:get(a.kd)[1])
      elseif c == 'm' then return type(a.m) == 'number' and money(a.m) or a.m or ''
      elseif c == 'q' or c == 'h' then return T(HAND:get(a.kd)[c == 'q' and 2 or 3])
      elseif c == '1' then return money(pay * 16 // 100) elseif c == '2' then return money(pay * 8 // 100) elseif c == '3' then return money(pay * 12 // 100) end
      return tostring(a[c] or '')
    end)
  end
  return s
end
local special
local function opt(i)
  return { function(a) return fill(T(SC:get(a.id).o[i][1]), a) end, function(a)
    local o = SC:get(a.id).o[i]
    local h = S.st.hero
    local e, text, pre = o[2], o[3], ''
    if o.need and h.cash < o.need * RATE then S.note(F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), money(o.need * RATE))); return false end
    if o.q and S.rnd(100) > 45 + Hero.q(o.q) * 10 + o.add * 6 or o.odds and S.rnd(100) <= o.odds then e, text = o.bad, o.bt end
    if o.act then pre = special(o.act, a) end
    local s = e and fx(e) or ''
    text = pre .. (text and fill(T(text), a) or '')
    return text .. (s ~= '' and (text ~= '' and '\n' or '') .. s or '')
  end }
end
local O = { opt(1), opt(2), opt(3) }
for n = 1, 3 do
  local o = {}
  for i = 1, n do o[i] = O[i] end
  Scene.def('wk' .. n, { t = function(a) local d = SC:get(a.id); return T(a.t2 and d.t2 or d.t) end, x = function(a) return fill(T(SC:get(a.id).x), a) end, o = o })
end

-- The pace, the shift and the week of work -----------------------------------------------------------------------------
local shift = A.by.shift
local oldShift = shift.run
shift.run = function(h, t, i, x)
  local job, hl = h.job, h.health
  local due = job.due
  local s = oldShift(h, t, i, x)
  if h.dead or h.job ~= job then return s end
  local w, st = wk(), S.st
  if w.tempo == 3 then h.energy = max(0, h.energy - 8); Hero.fx({ mood = -2 })
  elseif w.tempo == 1 and h.skill < K.tier[job.tier].top and S.rnd(10) == 1 then h.skill = h.skill + 1 end
  job.wn = (job.wn or 0) + 1
  h.workDay=st.day
  S.Career.shift(h,t)
  local r, k = roleAt(t, job.plot)
  -- the paper and the town hall make a name in the town
  if r and (r[1] == 15 or r[1] == 16) and S.weekday() == 6 then fame(1) end
  if job.due > due and h.health >= hl then s = F(L('Смена отработана. К получке: {1}.', 'The shift is done. Due on pay day: {1}.'), money(job.due)) end
  if S.weekday() == 3 and st.day - w.ev >= (st.detail==1 and 75 or st.detail==3 and 20 or 40) and Scene.waiting()==0 and S.rnd(100) <= 40 and not (h.jail or h.army) then
    -- what happens at work follows who the hero is there (42_self), and the last one does not come twice running
    local l = {}
    for n = 1, 9 do if n ~= w.ei then l[#l + 1] = n end end
    local pick = S.Self.choose(l, 'wk')
    if Scene.push('wk3', { id = 'e' .. pick, t2 = r and r[2] == 1 or nil }) then w.ev, w.ei = st.day, pick end
  end
  return s
end
-- years of work for the high posts: half of the years after 22 count too
local oldUnfit = Hero.unfit
function Hero.unfit(tier, t, plot)
  local no = oldUnfit(tier, t, plot)
  -- a post that drives (a lorry, a bus, the footplate of a train) asks for a body that can (41_body)
  local r = t and plot and roleAt(t, plot)
  local x = r and r[5]
  if not no and tier == 2 and (x == 'lorry' or x == 'bus' or x == 'train') then
    no = S.BodyParts.able(S.st.hero, x == 'train' and 'see' or 'drive')
    if no then return no end
  end
  if no or tier < 3 then return no end
  local need = tier == 4 and 208 or 40
  local served = S.st.hero.shifts // 6 + max(0, Hero.age() - 22) * 26
  if served < need then return F(L('Отказ: нужен стаж, ещё недель: {1}', 'Refused: more weeks of work needed: {1}'), need - served) end
end
local apply = A.by.apply
local oldTest, oldApply = apply.test, apply.run
apply.test = function(h, t, i, x)
  if h.mayor then return L('Мэр не может работать по найму.', 'A mayor cannot hold another job.') end
  if h.jail then return L('Вы под стражей.', 'You are in custody.') end
  local k = Town.at(t, x.plot)
  if k and h.traits and h.traits.record and (k.id == 'court' or k.id == 'bank' or k.id == 'police' or k.id == 'townhall') and S.st.day - (h.freed or h.day0) < 1008 then
    return L('Отказ: с судимостью сюда не берут три года.', 'Refused: no one with a record for three years.')
  end
  return oldTest(h, t, i, x)
end
apply.run = function(h, t, i, x)
  local s = oldApply(h, t, i, x)
  local job = h.job
  if job and job.since == S.st.day and job.plot == x.plot and job.tier == x.tier and job.due == 0 then
    return F(L('Вы приняты: {1} ({2}), {3} в неделю. Смена с 6 до 9 утра, шесть дней.', 'Hired as: {1} ({2}), {3} a week. Shifts start between 6 and 9, six days.'), M.title(t, x.plot, x.tier), T(Town.at(t, x.plot).name), money(weekPay(h, job)))
  elseif h.tried[x.plot * 10 + x.tier] then
    local tip = not h.hasRec and L('Поможет рекомендация', 'A recommendation helps') or h.shifts < 72 and L('Нужен стаж', 'Get more tenure') or L('Нужен навык', 'Get more skill')
    if (h.dress or 0) <= 50 then tip = tip .. L(' или деловой костюм', ' or a formal suit') end
    return s .. ' ' .. tip .. '.'
  end
  return s
end
local raise = A.by.raise
local oldRaise = raise.run
raise.run = function(h, t)
  local tier = h.job.tier
  local s = oldRaise(h, t)
  local job = h.job
  if job.tier ~= tier then S.Bio.post(h); return F(L('Повышение! Теперь вы — {1}, плата {2} в неделю.', 'Promoted! You are now: {1}, pay {2} a week.'), M.title(t, job.plot, job.tier), money(weekPay(h, job))) end
  return s
end
-- on leave, on a business trip and on a run nobody counts the days missed
local oldNight = Hero.night
function Hero.night(where)
  local st, h = S.st, S.st.hero
  local job, w = h.job, st.wk
  local due = job and job.due or 0
  if job and ((job.leave or 0) >= st.day or w and (w.run or w.trip and w.trip.on)) then h.did.shift = st.day end
  oldNight(where)
  if due > 0 and st.day % 7 == 6 then paid = paid + due end
end

-- The hard task --------------------------------------------------------------------------------------------------------
local function hardWhy()
  local st, h, w = S.st, S.st.hero, wk()
  local job = h.job
  if not (job and job.town == h.town and roleAt(st.towns[job.town], job.plot)) then return L('У вас здесь нет работы.', 'You have no job here.') end
  if st.day - w.hl < 7 and not w.hc then return F(L('Трудное дело дают раз в неделю. Следующее через дней: {1}.', 'A hard task is given once a week. The next one in days: {1}.'), max(1, 7 - (st.day - w.hl))) end
  if h.energy < 20 then return L('Руки не слушаются: нужно 20 бодрости.', 'Your hands do not obey: you need 20 energy.') end
end
function M.hard()
  local no = hardWhy()
  if no then return S.note(no) end
  local st, h, w = S.st, S.st.hero, wk()
  local kind = w.hc or roleAt(st.towns[h.job.town], h.job.plot)[3]
  h.energy = h.energy - 8
  w.hc, w.hl, w.hn = nil, st.day, max(w.hn, st.day + 14 + S.rnd(14))
  game(kind, { lv = h.skill < 30 and 1 or h.skill < 60 and 2 or 3, hard = true }, function(score)
    local s = stars(score)
    if #w.log < 4 and (s == 3 and S.rnd(2) == 1 or s == 0 and S.rnd(3) == 1) then w.log[#w.log + 1] = { k = kind, s = s, d = st.day + 15 + S.rnd(40) } end
    w.hk = w.hk + 1
    local text = ''
    local acct, pay = boss()
    if acct then
      local n = s > 0 and give(acct, max(RATE, pay * ({ 4, 9, 16 })[s] // 100), 'bonus') or 0
      if n > 0 then text = F(L('Доплата {1}.', 'Extra pay {1}.'), money(n)) end
      text = text .. learn(({ 1, 1, 2, 4 })[s + 1])
      if s == 0 then Hero.fx({ mood = -8 }); text = text .. L(' Нервы +8.', ' Stress +8.') end
      if s == 3 then
        Hero.fx({ mood = 8 }); fame(2); w.h3 = w.h3 + 1
        text = text .. L(' О вас говорят.', ' People talk of you.')
        if w.h3 % 5 == 0 then h.hasRec = true; text = text .. L(' Начальник написал вам рекомендацию.', ' The boss wrote you a reference.') end
      end
    end
    show(s, kind, text)
  end)
end

-- The board of odd jobs ---------------------------------------------------------------------------------------------------
local function offers(t)
  local out, used, mo, day = {}, {}, S.month(), S.st.day
  for k = 1, 24 do
    local i = S.hash(S.st.seed, day, t.id * 37 + k, 981) % #GI + 1
    if not used[i] then
      used[i] = true
      local s = GI[i]
      local m, need = tonumber(s:match('^%d+')) or 0, s:match(' (%a+)$')
      local a, b = m // 100, m % 100
      if (m == 0 or a <= b and mo >= a and mo <= b or a > b and (mo >= a or mo <= b)) and (s:sub(1, 1) == 'd') == (#out == 3) and (not need or Town.count(t, need) > 0) then
        out[#out + 1] = i
        if #out == 4 then break end
      end
    end
  end
  return out
end
local function gigPay(t, j) return max(2 * RATE, Hero.pay(t, 1) // 6 * j[6] // 10) end
-- how likely a dark deed is to be seen, of a hundred
local function seen(t, base) return base + (Town.count(t, 'police') > 0 and 8 or 0) - Hero.q(6) * 2 - Hero.q(3) * 2 end
local function gig(i, plain)
  local st, h, t, w = S.st, S.st.hero, Hero.town(), wk()
  local j = GIGS:get(i)
  if w.gig == st.day then return S.note(L('Одна подработка в день. Завтра доска будет новая.', 'One odd job a day. Tomorrow the board is new.')) end
  if h.energy < j[5] + 6 then return S.note(L('Не хватает бодрости. Выспитесь.', 'Not enough energy. Get some sleep.')) end
  if st.min + j[4] > S.DAY then return S.note(L('Сегодня уже не успеть.', 'Too late for that today.')) end
  w.gig, st.min, h.energy = st.day, st.min + j[4], h.energy - j[5]
  Hero.fx({ food = -5 })
  local function done(score)
    local s = plain and 1 or stars(score)
    local d = j[8]
    local n = give({ t.id, 'biz' }, gigPay(t, j) * ({ 25, 75, 100, 135 })[s + 1] // 100, 'gig')
    local text = n > 0 and F(L('Заплатили {1}.', 'Paid {1}.'), money(n)) or L('Не заплатили.', 'Not paid.')
    text = text .. (s > 0 and learn(s) or '')
    if s == 3 then
      Hero.fx({ mood = 6 })
      if not d then fame(2); text = text .. L(' О вас говорят.', ' People talk of you.') end
    end
    if d then
      if S.rnd(100) <= seen(t, d[2] + (s == 0 and 14 or s == 3 and -8 or 0)) then text = text .. L(' Вечером пришёл участковый. ', ' In the evening a policeman came. ') .. (M.caught(t, d[1], d[3], d[4]) or '')
      else text = text .. L(' Никто ничего не видел.', ' Nobody saw a thing.') end
    end
    S.news({ 'Подработка: {1}.', 'Odd job: {1}.' }, t.id, j[1])
    show(s, j[3], plain and L('Сделали без блеска, но сделали. Спина подтверждает.', 'Done without shine, but done. Your back confirms it.') .. ' ' .. text or text, T(j[1]))
  end
  if plain then return done(0) end
  game(j[3], { lv = h.skill >= 45 and 3 or h.skill >= 15 and 2 or 1, dark = j[8] and true or nil }, done)
end
scr.gigs = function()
  local st, h, t, w = S.st, S.st.hero, Hero.town(), wk()
  local b = { { 'h', L('Подработки', 'Odd jobs') }, { 's', Town.name(t) .. L(' · доска меняется каждый день', ' · the board changes every day') },
    { 't', w.gig == st.day and L('На сегодня вы отработали. Завтра повесят новые бумажки.', 'You have done your share today. New papers tomorrow.') or L('Чем лучше сыграете, тем больше заплатят. Одна работа в день.', 'The better you play, the better the pay. One job a day.') } }
  for _, i in ipairs(offers(t)) do
    local j = GIGS:get(i)
    local d = j[8]
    local risk = d and seen(t, d[2])
    b[#b + 1] = { 's', T(j[2]) .. ' ' .. S.span(j[4]) .. L(' · бодрость -', ' · energy -') .. j[5] .. ' · ' .. T(HAND:get(j[3])[4])
      .. (d and L(' · могут поймать: ', ' · you may be caught: ') .. (risk < 12 and L('едва ли', 'hardly') or risk < 22 and L('как повезёт', 'with bad luck') or L('скорее всего', 'most likely')) or '') }
    b[#b + 1] = { 'b', T(j[1]), function() gig(i) end, L('до ', 'up to ') .. money(gigPay(t, j) * 135 // 100) }
    if not d and w.gig ~= st.day then b[#b + 1] = { 'b', L('Сделать как все, без игры', 'Do it like everybody, no game'), function() gig(i, true) end } end
  end
  local odd = Town.find(t, 'odd')
  if #odd > 0 then
    b[#b + 1] = { 'gap', 6 }
    b[#b + 1] = { 't', L('Сезонная работа, раз в день:', 'Seasonal work, once a day:') }
    for _, i in ipairs(odd) do
      local no, w = A.can(A.by.odd, i), A.season(t, i)
      b[#b + 1] = { 'b', T(w[3]), function() A.run(A.by.odd, i); dead() end, T(Town.at(t, i).name) .. ' · ' .. money(A.ODD * w[5] // 100) .. ((w[9] or 0) > 0 and L(' · опасно', ' · risky') or ''), no }
    end
  end
  return b
end

-- Business trips -------------------------------------------------------------------------------------------------------
-- the employer pays the way: true when the hero has arrived
local function ride(to)
  local h, w = S.st.hero, wk()
  if h.town == to then return true end
  local road, best, bm, fare
  for _, r in ipairs(W.roadsOf(h.town)) do if r[1] == to or r[2] == to then road = r end end
  if not road then return false, L('Туда нет дороги.', 'There is no road there.') end
  for _, m in ipairs(W.MODES) do
    local mins, f = W.leg(road, m)
    if mins and (not best or mins < best) then best, bm, fare = mins, m, f end
  end
  local acct = boss() or 'world'
  local adv = give(acct, fare, 'fare')
  local ok, why = A.run(A.by.go, nil, { to = to, mode = bm })
  if not ok or h.town ~= to then
    if adv > 0 then S.pay('hero', acct, min(adv, h.cash), 'fare') end
    return false, why
  end
  if bm.tag and S.st.day >= w.road and Scene.waiting() == 0 and S.rnd(100) <= 55 and not h.dead then
    local k = S.rnd(8)
    if k == w.rl then k = k % 8 + 1 end
    if Scene.push(k == 5 and 'wk2' or 'wk3', { id = 'r' .. k, c = to }) then w.rl, w.road = k, S.st.day + 6 end
  end
  return true
end
-- the hero has come to the town he was sent to: the days are counted from now
local function tripSync(c)
  local h = S.st.hero
  if not c.on and h.town == c.c then
    c.on, c.e = true, S.st.day + c.days
    give(boss() or 'world', c.m, 'trip')
  end
end
local function tripStart(a)
  local w, h = wk(), S.st.hero
  w.tno = 0
  local c = { c = a.c, h = h.town, k = a.kd, s = S.st.day, e = S.st.day + a.n + 3, days = a.n, p = 0, n = 5 + a.n // 2, d = -1, u = {}, m = a.m }
  w.trip = c
  local ok = ride(a.c)
  tripSync(c)
  return T(KIND:get(a.kd)[2]) .. ' ' .. (c.on and L('Вы на месте. Дела ждут: «Дела», «Командировка».', 'You have arrived. Your tasks are under Affairs, Business trip.')
    or L('Билет оплачен. Выезжайте, как будете готовы: «Дела», «Командировка».', 'The ticket is paid. Set out when you are ready: Affairs, Business trip.'))
end
special = function(act, a)
  local w, h = wk(), S.st.hero
  if act == 'go' then return tripStart(a)
  elseif act == 'more' then
    if S.rnd(100) <= 51 + Hero.q(5) * 10 then a.m = a.m + max(RATE, a.m * 6 // 10) else Hero.fx({ mood = -4 }) end
    return F(L('Суточные: {1}. ', 'The allowance: {1}. '), money(a.m)) .. tripStart(a) .. ' '
  elseif act == 'no' then
    w.tno = w.tno + 1; w.tn = S.st.day + 45 * w.tno
    return w.tno > 1 and L('Записали в тетрадь. Звать будут реже. ', 'They wrote it down. You will be asked less often. ') or ''
  end
  w.hc = a.kd
  return ''
end
local function grade(c) local q = c.p * 10 // c.n; return q < 6 and 1 or q < 10 and 2 or q < 15 and 3 or 4 end
local function tripEnd()
  local w, h, st = wk(), S.st.hero, S.st
  local c, job = w.trip, h.job
  local g = grade(c)
  w.trip, w.tc = nil, (w.tc or 0) + 1
  local s = ''
  if c.g then
    for _, p in ipairs(h.pp) do if p.town == c.h then p.rel = clamp(p.rel + 3, 0, 100) end end
    Hero.fx({ mood = 4 })
    s = L('Гостинцам обрадовались.', 'The presents were welcome.')
  end
  if job then
    local acct, pay = boss()
    local n = give(acct, pay * ({ 0, 10, 25, 45 })[g] // 100, 'bonus')
    if n > 0 then s = s .. F(L(' Премия {1}.', ' Bonus {1}.'), money(n)) end
    local up = ({ 0, 1, 3, 6 })[g] + (c.k == 'study' and g > 1 and 3 or 0)
    if up > 0 then s = s .. learn(up) end
    if g == 4 or g == 3 and c.k == 'study' then s = s .. ' ' .. fx({ rec = 1, raise = g == 4 and 3 or 2 })
    elseif g == 1 then Hero.fx({ mood = -10 }); w.tn = st.day + 90 end
  end
  S.news(g == 1 and { 'Командировка: вернулись ни с чем.', 'Business trip: back with nothing.' } or g == 2 and { 'Командировка: съездили, как все.', 'Business trip: it went as usual.' }
    or g == 3 and { 'Командировка: дело сделано.', 'Business trip: the job is done.' } or { 'Командировка: съездили блестяще.', 'Business trip: a brilliant trip.' }, h.town)
  Scene.push('wk1', { id = 'te' .. g, c = c.c, m = s })
end
local function tripAct(i)
  local w, h, st = wk(), S.st.hero, S.st
  local c, a = w.trip, ACTS:get(i)
  if st.day > c.e then return S.note(L('Срок вышел, пора домой.', 'Time is up, go home.')) end
  if h.energy < a[3] + 4 then return S.note(L('Не хватает бодрости. Переночуйте.', 'Not enough energy. Sleep on it.')) end
  if st.min + a[2] * 60 > S.DAY then return S.note(L('Сегодня уже не успеть.', 'Too late for that today.')) end
  local e, text, pts = a[6], a[7], a[4]
  if e.gift and h.cash < 4 * RATE then return S.note(F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), money(4 * RATE))) end
  st.min, h.energy, c.u[i] = st.min + a[2] * 60, h.energy - a[3], 1
  if a[5] > 0 and S.rnd(100) > 57 + Hero.q(a[5]) * 10 then e, text, pts = a[8] or {}, a[9], 0 end
  local s = T(text)
  local t = st.towns[c.c]
  if e.pal then
    local who = P.chance(t, Town.find(t, 'bed')[1] or 1, 100)
    if who then s = s .. F(L(' Новый знакомый: {1}.', ' A new acquaintance: {1}.'), P.name(who)) end
  elseif e.bribe then
    local n = give({ t.id, 'biz' }, (8 + S.rnd(10)) * RATE, 'bribe')
    Hero.fx({ mood = -8 }); s = s .. ' +' .. money(n) .. '.'
    if S.rnd(100) <= 25 then s = s .. L(' Вас видели. ', ' You were seen. ') .. (M.caught(t, { 'Взятка при проверке', 'A bribe at an inspection' }, 90, 14) or '') end
  elseif e.gift then give({ t.id, 'biz' }, -4 * RATE, 'gift'); c.g = 1
  else
    local r = fx(e)
    if r ~= '' then s = s .. ' ' .. r end
    pts = e.p or pts
  end
  if pts ~= 0 then
    c.p = max(0, c.p + pts)
    if pts > 0 then c.d = st.day end
    s = s .. F(L(' Дело: {1}.', ' Task: {1}.'), (pts > 0 and '+' or '') .. pts)
  end
  S.note(s)
end
scr.mission = function()
  local st, h, w = S.st, S.st.hero, wk()
  local c = w.trip
  local b = { { 'h', L('Командировка', 'Business trip') } }
  if not c then b[2] = { 't', L('Сейчас вас никуда не посылают.', 'Nobody is sending you anywhere now.') }; return b end
  tripSync(c)
  local goal = st.towns[c.c]
  b[2] = { 's', Town.name(goal) .. ', ' .. T(KIND:get(c.k)[1]) .. L(' · осталось дней ', ' · days left ') .. max(0, c.e - st.day) }
  b[3] = { 'img', 30, function(g, x, y, wd)
    U.bold(x, y, L('Сделано', 'Done'), 19)
    local cw = 280 // c.n
    for k = 1, c.n do
      local bx = x + 104 + (k - 1) * cw
      if k <= c.p then U.fill(bx, y + 4, cw - 5, 14) else g:rect(bx, y + 4, cw - 5, 14) end
    end
    U.bold(x + wd - 50, y, c.p .. '/' .. c.n, 19)
  end }
  local home = function()
    local ok, why = ride(c.h)
    if dead() then return end
    if ok then tripEnd(); U.back() elseif why then S.note(why) end
  end
  if not c.on then
    b[4] = { 't', F(L('Вас ждут: {1}. Билет оплачен.', 'You are expected in {1}. The ticket is paid.'), Town.name(goal)) }
    b[5] = { 'b', L('Ехать', 'Travel'), function() local ok, why = ride(c.c); if dead() then return end; tripSync(c); if not ok and why then S.note(why) end end }
    b[6] = { 'b', L('Отказаться', 'Refuse'), function() w.trip = nil; U.back() end }
    return b
  end
  if h.town == c.c then
    b[4] = { 't', T(KIND:get(c.k)[2]) .. L(' Рабочий день без дел тоже даёт одно очко.', ' A working day without extra tasks still gives one point.') }
    for i = 1, ACTS.n do
      local a = ACTS:get(i)
      if not a[10] or a[10] == c.k then
        local used = c.u[i]
        b[#b + 1] = { 's', used and L('уже сделано', 'done') or a[2] .. L(' ч · бодрость -', ' h · energy -') .. a[3] .. (a[4] ~= 0 and L(' · дело ', ' · task ') .. (a[4] > 0 and '+' or '') .. a[4] or '') .. (a[5] > 0 and L(' · как повезёт', ' · with luck') or '') }
        b[#b + 1] = { 'b', fill(T(a[1]), c), function() tripAct(i) end, nil, used and '' or nil }
      end
    end
  else b[4] = { 't', h.town == c.h and L('Вы дома. Осталось отчитаться.', 'You are home. It remains to report.') or L('Вы не в городе командировки. Вернуться домой можно отсюда, дорогу оплатят.', 'You are not in the town you were sent to. You can go home from here, the fare is paid.') } end
  local g = grade(c)
  b[#b + 1] = { 'b', L('Вернуться домой · ', 'Go home · ') .. (g == 1 and L('провал', 'failed') or g == 2 and L('так себе', 'so-so') or g == 3 and L('хорошо', 'good') or L('блестяще', 'brilliant')), home,
    nil, nil }
  if g < 3 and st.day < c.e then b[#b + 1] = { 's', L('Дело ещё не сделано: премии почти не будет.', 'The job is not done: there will be hardly any bonus.') } end
  return b
end

-- Runs and calls ----------------------------------------------------------------------------------------------------------
local PER = { lorry = 3, bus = 2, train = 1 }
-- what the hero's post drives, or 'call' for those who go out to the villages
function M.mode()
  local h = S.st.hero
  local job = h.job
  if not job or job.tier < 2 then return end
  local r = roleAt(S.st.towns[job.town], job.plot)
  local x = r and r[5]
  if not x then return end
  if PER[x] then return job.tier == 2 and not (r.was and S.year() < 1912) and x or nil end
  return 'call', x
end
local function runs(t, mode)
  local list = {}
  for _, r in ipairs(W.roadsOf(t.id)) do if mode ~= 'train' or r[4] == 1 then list[#list + 1] = r end end
  table.sort(list, function(a, b) if a[3] ~= b[3] then return a[3] < b[3] end return a[1] + a[2] < b[1] + b[2] end)
  local n = #list
  if n > 3 then list = { list[1], list[(n + 1) // 2], list[n] } end
  if wk().rn < 6 and #list > 2 then list[3] = nil end
  return list
end
local function runWhy(mins, back)
  local st, h = S.st, S.st.hero
  if h.ill then return L('Вы больны. Больного прогулом не считают.', 'You are ill. A sick day is not counted against you.') end
  if h.energy < 30 then return L('Сначала выспитесь: нужно 30 бодрости.', 'Sleep first: you need 30 energy.') end
  if st.min > 600 or st.min + mins > S.DAY then return L('На ночь глядя не выпустят. Утром.', 'They will not let you out at night. In the morning.') end
  if not back and (h.did.shift == st.day or S.weekday() == 7) then return L('Сегодня уже было.', 'Done already today.') end
end
local function credit()
  local st, h = S.st, S.st.hero
  local job = h.job
  if job and h.did.shift ~= st.day and S.weekday() <= 6 then
    h.did.shift, h.shifts, h.workDay = st.day, h.shifts + 1, st.day
    S.Career.shift(h,st.towns[job.town])
    S.Story.shift(h.town)
    job.due, job.wn = job.due + M.shiftPay(h, job), (job.wn or 0) + 1
  end
end
local function runGo(to, km, mode, back)
  local st, h, w = S.st, S.st.hero, wk()
  local mins = km * PER[mode] + 20
  local no = runWhy(mins, back)
  if no then return S.note(no) end
  local from = h.town
  game('run', { m = mode, km = km }, function(score)
    local late, load, msg = max(0, 70 - score) * mins // 100, clamp(50 + score // 2 + S.rnd(12), 0, 100), ''
    st.min = st.min + mins
    h.energy = max(5, h.energy - Hero.tire(15 + mins // 30))
    Hero.fx({ food = -mins // 40 })
    if score < 18 and S.rnd(100) <= 35 then
      load, late = max(0, load - 35), late + 50
      if S.rnd(100) <= 5 then
        h.health, h.hurt, w.run = 0, { work = 100 }, nil
        S.news({ 'До города оставалось немного. Груз довезли другие.', 'It was not far to the town. Others delivered the load.' }, 0)
        Hero.die()
        return dead()
      end
      Hero.fx({ health = -min(20, max(0, h.health - 10)) }, 'work')
      msg = L('Авария в рейсе. ', 'An accident on the run. ')
    end
    h.town, h.seen[to] = to, true
    credit()
    local c = w.run
    if not back then
      local _, pay = boss()
      w.run = { h = from, to = to, m = mode, km = km, late = late, load = load, day = st.day, pay = max(3 * RATE, (pay or 420) * (10 + mins * 16 // 600) // 100) }
      give(boss() or 'world', 40, 'trip')
      return S.note(msg .. F(L('Вы в городе {1}', 'You are in {1}'), Town.name(st.towns[to])) .. (late > 5 and F(L(', опоздание минут: {1}', ', minutes late: {1}'), late) or L(', вовремя', ', on time')) .. '.')
    end
    late, load = late + c.late, (load + c.load) // 2
    local g = 3 - (late > 10 and 1 or 0) - (late > 45 and 1 or 0) - (late > 120 and 1 or 0) - (load < 75 and 1 or 0) - (load < 45 and 1 or 0)
    if g < 0 then g = 0 end
    local n = give(boss() or { to, 'biz' }, c.pay * ({ 20, 60, 100, 135 })[g + 1] // 100, 'wages')
    w.run, w.rn = nil, w.rn + 1
    local s = msg .. (g == 0 and L('Рейс вышел боком.', 'The run went badly.') or g == 1 and L('Доехали, и ладно.', 'You got there, and that will do.') or g == 2 and L('Хороший рейс.', 'A good run.') or L('Рейс как по нотам.', 'A run like clockwork.'))
      .. ' ' .. (late > 5 and F(L('Опоздание, минут: {1}', 'Minutes late: {1}'), late) or L('Вовремя', 'On time')) .. '. '
      .. (mode == 'lorry' and L('Груз', 'Load') or mode == 'bus' and L('Пассажиры довольны', 'Happy riders') or L('Состав цел', 'The train is whole')) .. ': ' .. load .. '%. '
      .. F(L('Рейсовые {1}.', 'Run money {1}.'), money(n)) .. learn((2 + g) // 2)
    if w.rn % 6 == 0 and w.rn <= 18 then s = s .. L(' Вам доверили рейсы подальше.', ' You are trusted with longer runs.') end
    S.news({ 'Рейс: {1}. Рейсовые {2}.', 'A run: {1}. Run money {2}.' }, to, Town.pair(st.towns[c.to]), money(n))
    show(g, 'run', s)
    if S.Echo and S.rnd(100) <= 30 then S.Echo.push('rn_' .. (mode == 'train' and 5 + S.rnd(2) or S.rnd(5)), {}) end
  end)
end
local function call()
  local st, h, w = S.st, S.st.hero, wk()
  if h.energy < 15 then return S.note(L('Сначала передохните: нужно 15 бодрости.', 'Rest first: you need 15 energy.')) end
  if st.min + 240 > S.DAY then return S.note(L('Сегодня уже не успеть.', 'Too late for that today.')) end
  local _, pay, t = boss()
  local kind = roleAt(t, h.job.plot)[3]
  st.min, w.rest = st.min + 240, st.day + 10
  h.energy = max(5, h.energy - Hero.tire(20))
  game(kind, { lv = h.skill < 30 and 1 or h.skill < 60 and 2 or 3, call = true }, function(score)
    local s = stars(score)
    local n = give(boss() or 'world', max(3 * RATE, pay * 6 // 100) * ({ 20, 60, 100, 135 })[s + 1] // 100, 'wages')
    if s > 1 then fame(s - 1) end
    show(s, kind, F(L('Рейсовые {1}.', 'Run money {1}.'), money(n)) .. learn((2 + s) // 2))
  end)
end
scr.run = function()
  local st, h, w = S.st, S.st.hero, wk()
  local c = w.run
  if c and h.town ~= c.to then w.run = nil; c = nil end
  if c then
    local km, mode = c.km, c.m
    return { { 'h', Town.name(st.towns[c.h]) .. ' — ' .. Town.name(st.towns[c.to]) },
      { 't', F(L('Вы в городе {1}. Ночлег оплачен. Можно погулять, навестить знакомых и вернуться в течение пяти дней.', 'You are in {1}. The night is paid for. Walk about, see friends and go back within five days.'), Town.name(st.towns[c.to])) },
      { 'b', L('Обратный рейс', 'The run home'), function() runGo(c.h, km, mode, true) end, S.span(km * PER[mode] + 20), runWhy(km * PER[mode] + 20, true) },
      { 'b', L('Осмотреть город', 'Look round the town'), function() U.home('place') end } }
  end
  local mode, what = M.mode()
  local b = { { 'h', mode == 'call' and L('Выезды к людям', 'Calls to the villages') or L('Рейсы', 'Runs') } }
  local job = h.job
  if not mode or job.town ~= h.town then b[2] = { 't', L('У вас здесь нет работы.', 'You have no job here.') }; return b end
  local t = st.towns[job.town]
  if mode == 'call' then
    if st.day < w.rest then b[2] = { 't', F(L('Вызовов пока нет. Следующий через дней: {1}.', 'No calls yet. The next one in days: {1}.'), w.rest - st.day) }
    else
      b[2] = { 't', S.cap(TT(what)) .. '.' }
      b[3] = { 'b', L('Взяться за дело', 'Get to work'), call, S.span(240) }
    end
    b[#b + 1] = { 's', L('Дорогу вы ведёте сами, на месте делаете своё дело руками. Вызов бывает раз в десять дней, от него зависит и плата, и слава.', 'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.') }
    return b
  end
  b[2] = { 's', L('выходят утром · рейсов ', 'leave in the morning · runs ') .. w.rn }
  local list = runs(t, mode)
  local _, pay = boss()
  for _, r in ipairs(list) do
    local to = r[1] == t.id and r[2] or r[1]
    local mins = r[3] * PER[mode] + 20
    b[#b + 1] = { 's', r[3] .. L(' км · в одну сторону ', ' km · one way ') .. S.span(mins) .. ' · ' .. (mode == 'lorry' and L('груз: ', 'load: ') .. T(CARGO:get(S.hash(st.day, to, 5) % CARGO.n + 1))
      or mode == 'train' and L('пассажирский состав', 'a passenger train') or L('с остановками по дороге', 'with stops on the way')) }
    b[#b + 1] = { 'b', Town.name(st.towns[to]), function() runGo(to, r[3], mode) end, money(max(3 * RATE, pay * (10 + mins * 16 // 600) // 100)), runWhy(mins) }
  end
  b[#b + 1] = #list == 0 and { 't', L('Отсюда некуда ехать: ни один город не связан с этим.', 'Nowhere to go: no town is linked with this one.') }
    or { 's', L('В рейсе вы ведёте сами: скорость, погода, люди на дороге. В чужом городе можно задержаться и погулять. За рейс платят сверх жалованья.', 'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.') }
  return b
end

-- How a task ended: the seal ------------------------------------------------------------------------------------------------
local C16 = { 64, 59, 45, 24, 0, -24, -45, -59, -64, -59, -45, -24, 0, 24, 45, 59 }
local function seal(g, x, y, w)
  local r = res
  local s, cx, cy = r.s, x + w // 2, y + 78
  local function at(i, rad) return cx + C16[i % 16 + 1] * rad // 64, cy + C16[(i + 12) % 16 + 1] * rad // 64 end
  local function ring(rad)
    local p = {}
    for i = 0, 16 do p[#p + 1], p[#p + 2] = at(i, rad) end
    g:polyline(p)
  end
  if r.t then U.mid(x, w, y, r.t, 17) end
  if s == 0 then   -- a sheet torn in two
    for e = -1, 1, 2 do
      local a, i, o = cx + e * 40, cx + e * 9, cx + e * 78
      for k = 0, 4 do g:line(a - 24, cy - 40 + k * 18 + e * 3, a + 24, cy - 40 + k * 18 + e * 3) end
      g:polyline({ o, cy - 60 + e * 4, i + e * 4, cy - 60 - e * 4, i - 4, cy - 40, i + 5, cy - 22, i - 5, cy - 4, i + 6, cy + 14, i - 4, cy + 32, i + 3, cy + 54, o, cy + 58 + e * 4, o, cy - 60 + e * 4 })
    end
  else             -- a tick cut into a shield, laurels for good work, rays for the best
    for q = 0, 4 do g:polyline({ cx - 19, cy - 8 + q, cx - 6, cy + 8 + q, cx + 22, cy - 22 + q }) end
    ring(33); ring(37)
    if s == 3 then ring(42) end
    for i = 0, 15 do
      if i ~= 4 and i ~= 12 then
        if s >= 2 then
          local ax, ay = at(i, 52)
          local bx, by = at(i + (i > 4 and i < 12 and 1 or -1), 60)
          local dx, dy = (by - ay) // 4, (ax - bx) // 4
          g:polyline({ ax, ay, (ax + bx) // 2 + dx, (ay + by) // 2 + dy, bx, by, (ax + bx) // 2 - dx, (ay + by) // 2 - dy, ax, ay })
        end
        if s == 3 and (i > 6 and i < 15 or i < 2) then local ax, ay = at(i, 68); local bx, by = at(i, 76); g:line(ax, ay, bx, by) end
      end
    end
    for e = -1, 1, 2 do g:polyline({ cx + e * 4, cy + 36, cx + e * 22, cy + 32, cx + e * 34, cy + 70, cx + e * 23, cy + 64, cx + e * 17, cy + 74, cx + e * 4, cy + 36 }) end
  end
  U.mid(x, w, y + 160, r.k == 'run' and '' or s == 0 and L('Не вышло', 'It failed') or s == 1 and L('Вышло, но без блеска', 'Done, without shine') or s == 2 and L('Хорошо сделано', 'Well done') or L('Блестяще!', 'Brilliant!'), 26, true)
end
scr.work_done = function()
  local r = res
  local b = {}
  if r then b[1] = { 'img', 196, seal }; b[2] = { 't', r.g } else b[1] = { 'h', L('Работа', 'Work') } end
  b[#b + 1] = { 'gap', 8 }
  b[#b + 1] = { 'b', L('Дальше', 'Go on'), function() res = nil; U.back() end }
  return b
end

-- The Work screen -----------------------------------------------------------------------------------------------------------
local function button(id, i, x, label, sub)
  local a = A.by[id]
  return { 'b', label or T(a.name), function() A.run(a, i, x); dead() end, sub, (A.can(a, i, x)) }
end
local function tabs() return U.tabs({ L('Ремёсла', 'Trades'), L('Конторы', 'Offices'), L('Ратуша', 'Town Hall'), L('Газета', 'Region') }, tab, function(i) tab = i end) end
-- from the papers: the towns that are hiring, the best post there for this hero, a way to set out
local function leads(b, t, most)
  local st = S.st
  local list = Hero.leads(t, most)
  for _, e in ipairs(list) do
    local q, best = st.towns[e.id], e.best
    b[#b + 1] = { 's', Town.name(q) .. L(' · дорога ', ' · the way ') .. S.span(e.mins) .. ' · ' .. T(Town.at(q, best.plot).name) .. L(' · вакансий: ', ' · openings: ') .. e.n }
    b[#b + 1] = { 'b', M.title(q, best.plot, best.tier), function() U.go('trip', e.id) end, money(weekPay(S.st.hero, { town = q.id, plot = best.plot, tier = best.tier })) .. L(' в нед.', ' a week') }
  end
  if #list == 0 then b[#b + 1] = { 't', L('В ближайших городах сейчас тихо — новых крупных наборов в прессе не отмечено.', 'No major hiring waves reported in nearby cities right now.') } end
  return b
end
scr.work = function()
  local st, h, t, w = S.st, S.st.hero, Hero.town(), wk()
  local b = { { 'h', L('Работа', 'Work') }, tabs() }
  if tab == 4 then
    b[3] = { 't', L('Из свежих газет: где сейчас ищут людей', 'From the papers: who is hiring now') }
    if h.paper ~= st.day // 7 then
      b[4] = { 's', L('Свежей газеты у вас нет.', 'You have no fresh paper.') }
      -- the monthly newspaper (76_press.lua) replaces the weekly sheet: its issue brings the notices
      b[5] = A.by.paper and button('paper') or { 'b', L('Газета: купить номер', 'Newspaper: buy an issue'), U.link('press') }
      return b
    end
    return leads(b, t, 15)
  end
  local job = h.job
  if job then
    local jt = st.towns[job.town]
    local r, k = roleAt(jt, job.plot)
    local pct = plusPct(h, job.tier)
    b[#b + 1] = { 't', M.title(jt, job.plot, job.tier) .. ' · ' .. (job.tier == 4 and L('Руководитель (4/4)', 'Executive (4/4)') or job.tier == 3 and L('Старший специалист (3/4)', 'Senior (3/4)') or job.tier == 2 and L('Специалист (2/4)', 'Specialist (2/4)') or L('Новичок (1/4)', 'Entry (1/4)')) }
    b[#b + 1] = { 's', T(k.name) .. (jt ~= t and ', ' .. Town.name(jt) or '') .. ' · ' .. money(weekPay(h, job)) .. L(' в нед.', ' a week') .. (pct > 0 and ' (+' .. pct .. '%)' or '') }
    b[#b + 1] = { 's', craft(r) .. ': ' .. h.skill .. '/100 · ' .. F(L('смен {1}/6 · к получке {2} · прогулов {3} из 3', 'shifts {1}/6 · due {2} · days missed {3} of 3'), job.wn or 0, money(job.due), job.miss) }
    b[#b + 1] = button('shift')
    b[#b+1]={'g',{L('Специализация','Specialization'),U.link('career')},{L('Коллектив','Team'),U.link('team')}}
    b[#b+1] = {'b', L('Возможности профессии','Trade skills'),U.link('trade_skill')}
    if w.run or M.mode() then b[#b + 1] = { 'b', w.run and L('Ваш рейс', 'Your run') or M.mode() == 'call' and L('Выезды', 'Calls') or L('Рейсы', 'Runs'), U.link('run') } end
    if r and jt == t then b[#b + 1] = { 'b', (st.day - w.hl >= 7 or w.hc) and L('Трудное дело', 'A hard task') or L('Трудное дело: позже', 'A hard task: later'), M.hard, nil, hardWhy() } end
    local nxt
    for c in k.tiers:gmatch('%d') do if tonumber(c) > job.tier and not nxt then nxt = tonumber(c) end end
    if nxt and jt == t then b[#b + 1] = button('raise', nil, nil, L('Повышение: ', 'Promotion: ') .. M.title(jt, job.plot, nxt), money(weekPay(h, {town=jt.id, plot=job.plot, tier=nxt})) .. L(' в нед.', ' a week')) end
    if w.trip then b[#b + 1] = { 'b', L('Командировка', 'Business trip'), U.link('mission') } end
    b[#b + 1] = { 'g', { L('План недели', 'Week plan'), U.link('week_plan') }, { L('Уволиться', 'Resign'), function() U.ask(L('Уволиться?', 'Leave the job?'), L('Место займут сразу.', 'The post will be filled at once.'), L('Уволиться', 'Leave'), function() return (select(2, A.run(A.by.quit))) end) end } }
  elseif st.civ and st.civ.of and st.towns[st.civ.of.c] then
    -- the mayor's office is the hero's post: its pay and its work are in the town hall
    local of = st.civ.of
    b[#b + 1] = { 't', Hero.post(h) .. L(' · полная должность', ' · a full post') }
    b[#b + 1] = { 's', F(L('Жалованье {1} в нед. из казны · до выборов недель: {2}. Другую службу мэру брать нельзя, своё дело — можно.', 'Pay {1} a week from the treasury · weeks to the election: {2}. A mayor takes no other post; a business of his own he may keep.'), money(S.Civic.salary(st.towns[of.c])), of.left) }
    b[#b + 1] = { 'b', L('Мэрия', 'The town hall'), U.link('office') }
    return b
  else
    b[#b + 1] = { 't', F(L('Работы нет. Образование: {1}. Умение: {2} из 100.', 'No job. Schooling: {1}. Skill: {2} of 100.'), T(K.edu[h.edu + 1]), h.skill) }
  end
  b[#b + 1] = { 'gap', 6 }
  local vac, shown = Hero.vacancies(t), 0
  for _, v in ipairs(vac) do
    local r, k = roleAt(t, v.plot)
    local load = v.tier >= 3 and 1 or r and r[2] or 2
    if (k.cat == 'civic' and k.pub and 3 or (v.tier >= 3 or load == 1) and 2 or 1) == tab then
      shown = shown + 1
      b[#b + 1] = { 's', T(k.name) .. ' · ' .. (load == 3 and L('тяжёлая', 'heavy') or load == 2 and L('на ногах', 'on your feet') or L('сидячая', 'desk'))
        .. L(' · нужно: ', ' · needs: ') .. T(K.edu[K.tier[v.tier].edu + 1]) .. ' · ' .. craft(r) }
      b[#b + 1] = button('apply', nil, v, M.title(t, v.plot, v.tier), money(weekPay(h, {town=t.id, plot=v.plot, tier=v.tier})) .. L(' в нед.', ' a week'))
    end
  end
  if shown <= 1 then
    b[#b + 1] = { 't', shown == 0 and L('В этом поселении сейчас нет открытых вакансий по профилю. Объявления из свежей газеты по соседним городам:', 'No local openings in this category. Regional newspaper job ads nearby:')
      or L('В газете пишут — больше вакансий у соседей:', 'Newspaper ads — booming neighbor towns:') }
    leads(b, t, 2)
  end
  b[#b + 1] = { 'b', L('Подработки: доска на сегодня', "Odd jobs: today's board"), U.link('gigs') }
  return b
end
-- "The job keeps you in town": asked when an employed hero opens the way to another town
local oldGo = U.go
function U.go(name, arg)
  local st = S.st
  local h = st and st.hero
  local job = h and h.job
  if name == 'trip' and job and type(arg) == 'number' and job.town == h.town and arg ~= h.town and (job.leave or 0) < st.day and not (st.wk and (st.wk.trip or st.wk.run)) and not h.dead then name = 'job_leave' end
  return oldGo(name, arg)
end
scr.job_leave = function(to)
  local st, h = S.st, S.st.hero
  local job = h.job
  local goal = st.towns[to]
  local b = { { 'h', L('Работа держит в городе!', 'Active Job in Town!') } }
  local function leave() U.back(); oldGo('trip', to) end
  if not goal then b[2] = { 'b', L('Назад', 'Back'), U.back }; return b end
  if not job then b[2] = { 'b', L('Дальше', 'Go on'), leave }; return b end
  local jt = st.towns[job.town]
  b[2] = { 't', M.title(jt, job.plot, job.tier) .. ' (' .. T(Town.at(jt, job.plot).name) .. ')' }
  b[3] = { 't', F(L('Вы числитесь на работе в этом городе ({1} в неделю). Нельзя просто бросить смены и уехать ({2}) без решения:', 'You are employed in this town ({1} a week). Choose how to handle your job before leaving for {2}:'), money(weekPay(h, job)), Town.name(goal)) }
  b[4] = { 'b', F(L('Уволиться, получить расчёт (+{1}) и ехать', 'Resign, collect earned pay (+{1}) & depart'), money(job.due)), function() Hero.lose({ 'Вы уволились.', 'You have left your job.' }); leave() end }
  local can = (job.wks or 0) >= 1 or job.tier >= 2 or h.hasRec
  b[5] = { 'b', L('Взять отпуск без оплаты на 7 дней и ехать', 'Take 7-day unpaid leave & depart'), function() job.leave = st.day + 7; leave() end, nil, not can and L('Отработайте хотя бы 1 неделю для отпуска', 'Work at least 1 week first') or nil }
  b[6] = { 'b', L('Остаться в городе (отменить поездку)', 'Stay in town (cancel trip)'), function() U.back() end }
  return b
end

-- The plan of the week and its summary ----------------------------------------------------------------------------------------
local D = S.Day
local function clearWork() res, paid, halt, tab = nil, 0, nil, 1; S.Plan.running=nil end
S.on('load', clearWork)
S.on('begin', function()
  clearWork()
  S.st.wk = nil
end)
local function finish(r, stop)
  local h, w = S.st.hero, wk()
  if h.dead then S.forget(); U.home('dead'); return end
  w.rem = r.want - r.n
  r.stop, r.paid, r.ru = stop, paid, S.ru
  r.balance, r.diff = h.cash, h.cash + h.bank - r.cash
  r.done, r.skill, r.after = h.shifts - r.sh, h.skill, { h.health, h.energy, h.food, h.mood }
  r.tasks = (S.Plan.get().count or 0) - r.tasks0
  r.press=h.stress or 0
  w.pending=nil
  if r.want>1 then
    local a=h.reviews or {}
    h.reviews=a
    if a[1] and a[1][1]==r.day then table.remove(a,1) end
    table.insert(a,1,{r.day,r.n,r.diff,h.health-r.hl,h.mood-r.md,h.skill-r.sk,r.press-(r.stress or 0)})
    a[7]=nil
  end
  w.report = r
  S.save()
  if r.want == 1 then
    if not S.saveError then S.note((stop and stop .. ' ' or '') .. S.dateText() .. ' · ' .. S.Funds.signed(r.diff)
      .. (r.done > 0 and L(' · смена отработана', ' · shift done') or '')) end
  elseif U.stack[#U.stack][1] ~= 'week_report' then U.go('week_report') else U.page=1 end
end
-- Each slice is at most a week. A month continues over timers on the reader.
local function advance(st, r)
  if st ~= S.st then return end
  local h, w, B = st.hero, wk(), S.Body
  local stop
  if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget,20000) end
  for _ = 1, min(r.want - r.n, 7) do
    if Scene.waiting() > 0 or st.story and st.story.pend and not st.story.off then
      stop = L('Сначала примите решение.', 'Make the pending decision first.'); break
    end
    local day, ill, job, home = st.day, h.ill, h.job, h.home
    if r.want>1 then
      local p=S.Plan.get()
      if p.auto and ill then
        local a=A.by.doctor
        if ill.sev==2 or h.army or h.jail or st.way or A.can(a)
          or h.cash-A.costOf(a,Hero.town(),A.place(a))<p.floor or not A.run(a) or h.ill then
          stop=L('Нужен врач. Проверьте резерв и часы приёма.','Check your reserve and clinic hours.'); break
        end
        r.visits=(r.visits or 0)+1
        if Scene.waiting()>0 or h.dead then break end
      end
      if p.quiet then S.Plan.running=r end
    end
    if S.Plan.running then
      local ok,err=pcall(D.one)
      S.Plan.running=nil
      if not ok then error(err) end
    else D.one() end
    r.n = r.n + st.day - day
    stop = h.dead and '' or st.day == day and L('Нужно ваше участие.', 'Your input is needed.')
      or h.ill and (not ill and (r.want==1 or not S.Plan.get().auto) or h.ill.sev == 2 and r.want > 1) and L('Требуется лечение.', 'Treatment needed.')
      or job and not h.job and L('Вы остались без работы.', 'You are out of work.')
      or home and not h.home and L('Вы остались без жилья.', 'You have lost your home.')
      or h.food <= 0 and L('Вам нечего есть.', 'You have nothing to eat.')
      or halt or B.stop ~= '' and B.stop or (r.want > 1 and S.Plan.stop(h)) or nil
    if not stop and not Hero.works(h) and h.cash < 20 * RATE and st.day >= (w.pd or 0) and not (h.jail or h.army) then
      w.pd = st.day + 14
      stop = L('Деньги на исходе. Проверьте вакансии и подработки.', 'Money is running low. Check jobs and gigs.')
    end
    if stop or Scene.waiting() > 0 or h.army or st.way then break end
  end
  B.stop = nil
  if stop or r.n >= r.want or Scene.waiting() > 0 or h.army or st.way then return finish(r,stop) end
  r.paid=paid
  w.rem, w.report = r.want - r.n, nil
  if not S.save() then return end
  local function resume()
    if U.busyGo ~= resume then return end
    U.busy, U.busyGo = nil, nil
    if S.st ~= st then return end
    local ok, err = S.Log.call('plan', advance, st, r)
    if not ok then S.err = err; S.note(tostring(err)) end
    if not U.busy and not h.dead then S.Story.tick(); Scene.tick() end
    U.redraw()
  end
  U.busy, U.busyGo = L('Прошло дней','Days passed') .. ' ' .. r.n, resume
  if ctx.after then
    local ok, v, err = pcall(ctx.after, ctx, 30, resume)
    if ok and v ~= false and not err then return end
  end
  resume()
end
function D.live(n,resume)
  local st, h = S.st, S.st.hero
  if not h or h.dead or U.busy or n <= 0 then return end
  paid, halt, S.Body.stop = 0, nil, nil
  local w=wk()
  local r=resume and (w.pending or w.report)
  if r and r.want-r.n==n and r.day+r.n==st.day then
    paid=r.paid or 0
    r.inflow=(r.inflow or 0)+(r.pauseinflow or 0)
    r.outflow=(r.outflow or 0)+(r.pauseoutflow or 0)
    r.pauseinflow,r.pauseoutflow=nil,nil
  else
    r={ stress=h.stress or 0, want=min(28,n), n=0, cash=h.cash+h.bank, hl=h.health, en=h.energy, fd=h.food,
    md=h.mood, sk=h.skill, sh=h.shifts, day=st.day, tasks0=S.Plan.get().count or 0 }
  end
  w.pending,w.report=r,nil
  advance(st,r)
end
local function pace(g, x, y, wd)
  local w = wk()
  local cw = (wd - 12) // 3
  for i = 1, 3 do
    U.btn(x + (i - 1) * (cw + 6), y, cw, 42, i == 1 and L('Учиться', 'Learn') or i == 2 and L('Обычно', 'Normal') or L('Сверхурочно', 'Overtime'), function() w.tempo = i end, nil, w.tempo == i)
  end
end
scr.week_plan = function()
  local st, h, t, w = S.st, S.st.hero, Hero.town(), wk()
  local job, home = h.job, h.home
  local f = S.Funds.forecast()
  local b = { {'h', L('План недели', 'Week plan')},
    {'b', L('Прогноз на 7 дней', '7-day estimate'), U.link('budget'), S.Funds.signed(f.net)},
    {'s', S.F(L('На руки {1} · дом {2} · еда {3}', 'Take-home {1} · home {2} · food {3}'), money(f.pay), money(f.rent), money(f.food))},
    {'s', S.F(L('Смен {1}. По сегодняшним ценам, без случайных трат и выплат по долгам.',
      '{1} shifts at current prices, before unexpected costs and debt payments.'), f.shifts)} }
  if f.living>0 then b[#b+1]={'b',L('Уровень расходов','Living expenses'),U.link('living'),money(f.living)} end
  if f.short then b[#b+1] = {'s', L('Нет магазина с припасами. Найдите еду.', 'No groceries here. Find food.')} end
  if job then
    b[#b+1] = {'img', 50, pace}
    b[#b+1] = {'s', w.tempo == 1 and L('Навык растёт быстрее, оклад -10%', 'Faster learning, base pay -10%')
      or w.tempo == 3 and L('Оклад +15%, силы -8 за смену', 'Base pay +15%, energy -8 per shift') or L('Обычный темп работы','Regular work pace')}
    local gain = home and home.town == t.id and 100 or S.winter() and 40 or 60
    local cost = Hero.tire(45,job.tier == 1) + (w.tempo == 3 and 8 or 0)
    b[#b+1] = {'s', S.F(L('Силы на смену {1} · после сна до {2}', 'Shift energy {1} · after sleep up to {2}'),cost,gain)}
  else b[#b+1] = {'g', {L('Найти работу','Find work'),U.link('work')},{L('Подработки','Odd jobs'),U.link('gigs')}} end
  S.Plan.rows(b)
  if w.rem > 0 then b[#b + 1] = { 'b', L('Дожить прерванные дни: ', 'Live the paused days: ') .. w.rem, function() D.live(w.rem,true) end } end
  b[#b + 1] = { 'g', { L('Неделя', 'One week'), function() D.live(7) end }, { L('Месяц', 'One month'), function() D.live(28) end } }
  if w.report then b[#b + 1] = { 'b', L('Последний итог', 'Last result'), U.link('week_report') } end
  return b
end
scr.week_report = function()
  local h, w = S.st.hero, wk()
  local r = w.report
  local b = { { 'h', r and F(L('Итог: {1} дн.', 'Result: {1} d'), r.n) or L('Итог', 'Result') } }
  if r then
    if r.stop and r.stop ~= '' then b[#b+1] = {'note', r.ru == S.ru and r.stop or L('План прерван.', 'Plan paused.')} end
    b[#b+1] = {'b', L('Изменение средств','Net change'), U.link('budget'), S.Funds.signed(r.diff)}
    b[#b+1] = {'s', S.F(L('Смен {1} · начислено {2} · занятий по плану {3}', 'Shifts {1} · gross pay {2} · activities {3}'), r.done, money(r.paid), r.tasks)}
    if r.inflow or r.outflow then b[#b+1]={'s',F(L('Получено {1} · уплачено {2}','Received {1} · paid {2}'),money(r.inflow or 0),money(r.outflow or 0))} end
    if r.visits or r.minor then b[#b+1]={'s',F(L('Приёмов врача {1} · пропущено поручений {2}','Doctor visits {1} · errands skipped {2}'),r.visits or 0,r.minor or 0)} end
    if r.press then b[#b+1]={'s',L('Стресс','Stress')..' '..(r.stress or 0)..' → '..r.press} end
    if r.skill > r.sk then b[#b+1] = {'s', L('Умение +','Skill +') .. (r.skill-r.sk)} end
    local function need(label, now, was) b[#b + 1] = { 'bar', label .. (now ~= was and (now > was and ' +' or ' ') .. now - was or ''), now } end
    need(L('Здоровье', 'Health'), r.after[1], r.hl); need(L('Бодрость', 'Energy'), r.after[2], r.en)
    need(L('Сытость', 'Food'), r.after[3], r.fd); need(L('Настрой', 'Mood'), r.after[4], r.md)
    if h.ill then
      b[#b + 1] = { 't', L('Болезнь отнимает здоровье и силы. Сама она проходит плохо: нужен врач или лекарство.', 'Illness drains health and strength. It passes badly by itself: see a doctor or take medicine.') }
      b[#b + 1] = { 'b', L('К врачу', 'See a doctor'), U.link('clinic') }
    elseif not Hero.works(h) then b[#b + 1] = { 'b', L('Работа', 'Work'), U.link('work') }
    elseif h.food < 35 then b[#b + 1] = { 'b', L('Еда', 'Food'), function() U.go('cat', 'food') end } end
    if w.rem > 0 then b[#b + 1] = { 'b', L('Жить дальше, осталось дней: ', 'Carry on, days left: ') .. w.rem, function() D.live(w.rem,true) end } end
  end
  b[#b + 1] = { 'b', L('Закрыть', 'Close'), function() U.back() end }
  return b
end

-- The week and the night ---------------------------------------------------------------------------------------------------------
S.on('week', function()
  local st, h = S.st, S.st.hero
  if not h or h.dead then return end
  local w, day, job = wk(), st.day, h.job
  local r, t
  if job then
    t = st.towns[job.town]
    r = roleAt(t, job.plot)
    if (job.wn or 0) >= 3 then
      local n = (job.wks or 0) + 1
      job.wks = n
      if n % 4 == 0 then h.hasRec = true end
      -- a month at one place: somebody older takes the hero under his wing
      if n == 4 and h.town == t.id then
        local who = P.chance(t, job.plot, 100)
        if who then who.rel = who.rel + 10; S.news({ 'На работе у вас появился наставник: {1}.', 'You have a supervisor at work now: {1}.' }, t.id, P.full(who)) end
      end
      -- long work trains the body or the mind
      if n % 96 == 0 and h.stats then
        local k = r and (r[2] == 3 and 1 or r[2] == 2 and 2 or 4) or 2
        if h.stats[k] < 6 then h.stats[k] = h.stats[k] + 1 end
      end
    end
    job.wn = 0
  end
  if h.jail or h.army then return end
  for k = #w.log, 1, -1 do
    local e = w.log[k]
    if day >= e.d and Scene.waiting() == 0 and (e.s == 3 or job) then table.remove(w.log, k); Scene.push('wk2', { id = e.s == 3 and 'ht' or 'hcl', kd = e.k }); break end
  end
  if job and h.town == t.id and not w.trip and not w.run and not h.ill then
    local wks = job.wks or 0
    if day >= w.tn and wks >= 3 and not h.mayor and r and r[4] ~= '' and (job.tier >= 2 or S.rnd(4) == 1) then
      local kinds, list = {}, {}
      for k in r[4]:gmatch('%a+') do kinds[#kinds + 1] = k end
      for _, road in ipairs(W.roadsOf(t.id)) do
        local q = st.towns[road[1] == t.id and road[2] or road[1]]
        if W.natOf(q) == W.natOf(t) and Town.has(q, 'bed') then list[#list + 1] = q.id end
      end
      if list[1] then
        local kd = kinds[S.rnd(#kinds)]
        w.tn = day + 75 + S.rnd(60)
        if Scene.push('wk3', { id = 'tof', c = list[S.rnd(#list)], kd = kd, n = KIND:get(kd)[3] + S.rnd(3), m = 40 + Hero.pay(t, job.tier, job.plot) * 6 // 100 }) then return end
      end
    end
    if day >= w.tw and Scene.waiting()==0 and wks >= 2 and S.rnd(3) == 1 then
      local k = S.Self.choose({ 1, 2, 3, 4 }, 'wj')
      if k ~= w.tl and Scene.push('wk3', { id = 'j' .. k, f = S.rnd(2) == 1 }) then w.tl, w.tw = k, day + (st.detail==1 and 140 or st.detail==3 and 40 or 70) + S.rnd(30) end
    elseif r and day >= w.hn and day - w.hl >= 7 and wks >= 1 and Scene.waiting() == 0 and HAND:get(r[3])[2] then
      if Scene.push('wk2', { id = 'hc', kd = r[3] }) then w.hn = day + (28 + S.rnd(21)) * min(3, 1 + w.hk // 15) end
    end
  end
  -- those with no work and no money are not left to die in the street: day labour pays for bread
  if not job and h.cash < 6 * RATE and h.health > 15 then
    local n = give({ h.town, 'biz' }, Hero.pay(Hero.town(), 1) * (30 + Hero.q(1) * 2) // 100, 'wages')
    h.energy = max(10, h.energy - 12)
    if n > 0 and day >= (w.poor or 0) then
      w.poor = day + 28
      S.news({ 'Денег не осталось. Разгружали вагоны за {1} в неделю. На хлеб хватает, на мечты нет.', 'No money left. You unloaded wagons for {1} a week. Enough for bread, not for dreams.' }, h.town, money(n))
    end
  end
end)
S.on('night', function()
  local st, h = S.st, S.st.hero
  if not h or h.dead then return end
  local day = st.day
  if day % 7 == 0 then Hero.fx({ mood = 4 }) end   -- a Sunday behind: the nerves have rested
  local w = st.wk
  if not w then return end
  local c, r = w.trip, w.run
  if c then
    tripSync(c)
    if not c.on then
      if day > c.s + 3 then w.trip = nil end
    elseif h.town == c.c and day - 1 <= c.e then
      give(boss() or 'world', c.m, 'trip')
      if day % 7 ~= 0 then
        local job = h.job
        if job then
          job.due, job.wn = job.due + M.shiftPay(h, job), (job.wn or 0) + 1
          h.workDay=day-1
          S.Career.shift(h,st.towns[job.town],day-1)
        end
        if c.d ~= day - 1 then c.p = c.p + 1 end
      end
      if day == c.e then halt = L('Командировка закончена. Пора домой.', 'The business trip is over. Time to go home.') end
    elseif day > c.e + 4 then
      w.trip = nil
      S.news({ 'Командировка: вы не вернулись в срок.', 'Business trip: you did not come back in time.' }, 0)
    end
  end
  if r then
    if h.town ~= r.to or day > r.day + 5 then w.run = nil else give(boss() or 'world', 40, 'trip') end
  end
end)

local more = U.dealsMore
more[#more + 1] = { { 'Подработки', 'Odd jobs' }, 'gigs' }
more[#more + 1] = { { 'План недели', 'Week plan' }, 'week_plan' }
more[#more + 1] = { { 'Командировка', 'Business trip' }, 'mission', function() return S.st.wk and S.st.wk.trip ~= nil end }
