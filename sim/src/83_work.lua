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
-- One trade ID for the displayed specialty, training, job search and pay.
function M.craftId(k)
  local r = k and ROLES:get(k.id)
  return r and r[1] or 10
end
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
    o = { { {'Взять подработку (+{1}, -10 сил, +7 напр.)','Work late (+{1}, +7 stress)'}, { pay = 16, en = -10, st = 7, rec = 1 }, {'Последний ящик заколотили при свете фонаря. Заказчик пересчитал всё и впервые за день сел.', 'The last crate was nailed up by lamplight. The customer counted everything and sat down for the first time that day.'} }, { {'Помочь 1 час (+{2}, успеть на учёбу)','Help 1h (+{2}, keep evening)'}, { pay = 8, en = -5, st = 3 }, {'Час вы работали за двоих, потом честно посмотрели на часы. Это видели все.', 'For an hour you worked for two, then you looked at the clock. Everybody saw you do it.'} }, { {'Отказаться и уйти вовремя','Decline & leave on time'}, false, {'На улице ещё светло. Вы успели забыть, как это выглядит.', 'It is still light outside. You had forgotten what that looks like.'} } } },
  e2 = { t = {'Обучение стажёра','Mentoring a Newcomer'}, x = {'К вам на участок ({e}) прислали неопытного новичка. Если взяться его обучать — потеряете темп, но заработаете авторитет и рост мастерства.','A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'},
    o = { { {'Взять шефство (+2 к навыку, рекомендация, +5 напр.)','Mentor rookie (+2 skill, rec, +5 stress)'}, { skill = 4, rec = 1, st = 5 }, {'Через неделю у вас спрашивали уже умные вопросы. На два пришлось искать ответ в книге.', 'In a week the questions became clever. For two of them you had to look in a book.'} }, { {'Показать только основы (+1 к навыку)','Show the basics (+1 skill)'}, { skill = 2 }, {'Показали, где что лежит и чего не трогать. Второе заинтересовало больше.', 'You showed where things are and what not to touch. The second part was found more interesting.'} }, { {'Заниматься только своей нормой','Focus on own quota'}, false, {'К обеду новое лицо стояло у чужого места и кивало. Норма у вас сошлась.', 'By noon the new face stood at somebody else\'s place, nodding. Your quota came out right.'} } } },
  e3 = { t = {'Брак в партии / Ошибка в отчёте','Batch Defect / Audit Glitch'}, x = {'Перед сдачей обнаружилась чужая недоделка. Если промолчать — могут оштрафовать всю смену на {3}; если исправить самому — потратите силы.','Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a {3} shift fine.'},
    o = { { {'Исправить самому (-14 сил, +2 к навыку, премия +{2})','Fix it yourself (-14 en, +2 skill, +{2})'}, { en = -14, pay = 8, skill = 3 }, {'Успели за минуту до проверки. Похвалили не вас, но премию выписали вам.', 'You finished a minute before the inspection. Somebody else was praised, but the bonus went to you.'} }, { {'Доложить старшему по инструкции (+4 напр.)','Report formally (+4 stress)'}, { st = 4 }, {'Составили бумагу в трёх экземплярах. Виноватым в ней вышел гвоздь.', 'A paper was drawn up in three copies. It found that a nail was to blame.'} }, { {'Авось пронесёт (риск вычета -{3})','Hope nobody notices (risk -{3})'}, false, {'Проверяющий долго смотрел на это самое место. Оказалось, задумался о своём.', 'The inspector stared at that very spot for a long time. He was thinking of something else.'}, odds = 55, bad = { pay = -12 }, bt = {'Нашли сразу. Удержали со всей смены, и смена это запомнила.','It was found at once. The whole shift was fined, and the shift will remember it.'} } } },
  e4 = { t = {'Рацпредложение на работе','Efficiency Idea at Work'}, x = {'Вы заметили, как ускорить процесс в «{e}». Оформление займёт вечер, зато поднимет оклад и репутацию!','You spotted a way to streamline work at {e}. Drafting it raises your base pay!'},
    o = { { {'Внедрить идею (-12 сил, постоянный оклад +$3/нед!)','Implement idea (-12 en, base pay +$3/wk!)'}, { en = -12, raise = 3 }, {'Чертёж повесили на стену, под ним вашу фамилию. С одной ошибкой, зато крупно.', 'The drawing was hung on the wall with your name under it. Misspelt, but in large letters.'} }, { {'Поделиться с коллегами (+дружба на работе)','Share with coworkers (+trust)'}, { mood = 8, trust = 6 }, {'Теперь так делают все, и каждый говорит, что придумал это первым. Чай вам наливают без очереди.', 'Everybody does it that way now, and each claims to have thought of it. You are served tea first.'} }, { {'Не высовываться (сберечь силы)','Keep quiet (save energy)'}, false, {'Вы по-прежнему делаете по-своему, когда никто не смотрит. Выходит быстрее.', 'You still do it your own way when nobody is looking. It is quicker.'} } } },
  e5 = { t = {'Задержка жалованья','Late wages'}, x = {'Касса пуста, мастер просит всех потерпеть. Люди собираются идти к хозяину.','The till is empty and the foreman asks everyone to wait. People want to go to the owner.'},
    o = { { {'Идти со всеми (+6 нервы, +6 доверия)','Go with them (+6 stress, +6 trust)'}, { st = 6, trust = 6, cash = 3 }, {'Хозяин вышел на крыльцо, увидел, сколько вас, и ушёл за ключами. Выдали часть.', 'The owner came out, saw how many you were and went back for his keys. Part of it was paid.'} }, { {'Договориться о своём тихо (+$4)','Settle your own quietly (+$4)'}, { cash = 4, trust = -3 }, {'Вам отсчитали под столом и попросили не шуршать. Шуршало громко.', 'It was counted out to you under the table, and you were asked not to rustle. It rustled loudly.'} }, { {'Подождать молча (+3 нервы)','Wait in silence (+3 stress)'}, { st = 3 }, {'Заплатили через несколько дней, мелочью. Считали до темноты.', 'They paid some days later, in small change. The counting lasted till dark.'} } } },
  e6 = { t = {'Напарник поранился','A coworker is hurt'}, t2 = {'Коллега слёг','A colleague is ill'}, x = {'Человек рядом не может работать. Смену всё равно надо закрыть.','The person next to you cannot work, but the shift must be finished.'},
    o = { { {'Сделать за двоих (-16 сил, рекомендация)','Work for two (-16 en, recommendation)'}, { en = -16, rec = 1, trust = 5 }, {'Смену закрыли. Начальник записал вашу фамилию, а ноги вы нашли только дома.', 'The shift was finished. The boss wrote down your name, and you found your legs again only at home.'} }, { {'Помочь и позвать врача (-6 сил, +4 доверия)','Help and call a medic (-6 en, +4 trust)'}, { en = -6, trust = 4 }, {'Врач сказал: покой и бульон. На следующий день вам передали пирожок в платке.', 'The doctor prescribed rest and broth. Next day a small pie in a handkerchief was passed to you.'} }, { {'Делать только своё (-4 доверия)','Do only your part (-4 trust)'}, { trust = -4 }, {'Своё вы сделали хорошо. Обедать в этот день к вам никто не подсел.', 'You did your own part well. That day nobody sat down to lunch with you.'} } } },
  e7 = { t = {'Проверка из управы','Town inspection'}, x = {'Инспектор спрашивает о порядках на месте. Начальник смотрит на вас.','An inspector asks how things are run here. The boss is watching you.'},
    o = { { {'Сказать правду (+6 известности, +8 нервы)','Tell the truth (+6 fame, +8 stress)'}, { fame = 6, st = 8 }, {'Стало так тихо, что было слышно перо инспектора. К вечеру об этом говорил весь город.', 'It grew so quiet that you could hear the inspector\'s pen. By evening the whole town was talking about it.'} }, { {'Ответить уклончиво (+2 нервы)','Stay vague (+2 stress)'}, { st = 2 }, {'«В целом, как везде», сказали вы. Инспектор записал это дословно.', '"On the whole, as everywhere," you said. The inspector took it down word for word.'} }, { {'Похвалить начальника (+$5, -3 доверия)','Praise the boss (+$5, -3 trust)'}, { cash = 5, trust = -3 }, {'Начальник покраснел от удовольствия и нашёл для вас премию. Остальные нашли для вас прозвище.', 'The boss blushed with pleasure and found you a bonus. The others found you a nickname.'} } } },
  e8 = { t = {'Праздник в коллективе','A staff party'}, x = {'Сегодня отмечают юбилей. Скидываются по $3, завтра рано вставать.','An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'},
    o = { { {'Остаться до конца (-$3, -10 сил, -12 нервы)','Stay to the end (-$3, -10 en, -12 stress)'}, { cash = -3, en = -10, st = -12, mood = 8, trust = 5 }, {'Пели до двух, расходились до трёх. Утром все здоровались шёпотом.', 'There was singing until two and goodbyes until three. In the morning everybody greeted each other in whispers.'} }, { {'Заглянуть на час (-$3, -5 нервы)','Drop in for an hour (-$3, -5 stress)'}, { cash = -3, st = -5, trust = 2 }, {'Вы успели к пирогу и ушли до речей. Лучший час вечера.', 'You came in time for the pie and left before the speeches. It was the best hour of the evening.'} }, { {'Пойти домой спать (+6 сил)','Go home to sleep (+6 en)'}, { en = 6, trust = -1 }, {'Вы выспались. На работе весь день вспоминали то, чего вы не видели.', 'You slept well. All next day at work they recalled things you had not seen.'} } } },
  e9 = { t = {'Новый станок, новые правила','New equipment'}, x = {'Привезли новинку, и никто не знает, как с ней работать. Инструкция толстая.','New equipment has arrived and nobody knows how to use it. The manual is thick.'},
    o = { { {'Разобраться самому (-12 сил, +3 навыка)','Figure it out (-12 en, +3 skill)'}, { en = -12, skill = 5 }, {'К ночи вы поняли инструкцию и нашли в ней ошибку. Теперь спрашивают вас, а не её.', 'By night you understood the manual and found a mistake in it. Now they ask you instead of the book.'} }, { {'Учиться вместе (-5 сил, +1 навыка)','Learn together (-5 en, +1 skill)'}, { en = -5, skill = 2, trust = 2 }, {'Один читал вслух, другой нажимал, третий отскакивал. К вечеру поменялись местами.', 'One read aloud, one pressed the levers, one jumped back. By evening you had all changed places.'} }, { {'Работать по-старому','Keep to the old way'}, false, {'Новинка стоит под чехлом. На чехле удобно держать чай.', 'The novelty stands under its cover. The cover is a good place for a cup of tea.'} } } },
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
  -- the pages of 0.46: by the years behind, the post, the time and the trade (when each may come: WHEN in M.happen)
  n1 = { t = {'Ученик обогнал','The pupil got ahead'}, x = {'<Парень|Девушка>, которо<му|й> вы когда-то показывали, где вешать шапку, сегодня объясняет вам новые правила. Говорит медленно и громко, как вы тогда.','The one you once showed where to hang a cap is explaining the new rules to you today. Slowly and loudly, just as you did.'},
    o = { { {'Слушать и записывать','Listen and take notes'}, { skill = 4, st = 4 }, {'Правила оказались дельные. Манера объяснять тоже ваша, до последнего вздоха.','The rules made sense. The manner was yours too, down to the last sigh.'} },
      { {'Поправить в двух местах','Correct two points'}, { trust = 4, mood = 5 }, {'<Он|Она> покраснел<|а> и переписал<|а> листок. Теперь он висит с двумя подписями.','They blushed and rewrote the sheet. It now hangs with two signatures.'} },
      { {'Пойти вешать шапку','Go and hang up your cap'}, { mood = 7 }, {'Крючок был занят. Вам освободили.','The hook was taken. They cleared it for you.'} } } },
  n2 = { t = {'Человек с секундомером','A man with a stopwatch'}, x = {'Из главной конторы прислали человека мерить, сколько минут вы тратите впустую. Он ходит за вами третий час и устал больше вас.','Head office has sent a man to measure how many minutes you waste. He has followed you for three hours and is more tired than you are.'},
    o = { { {'Работать как всегда','Work as usual'}, { fame = 2, en = -5 }, {'В отчёте написали: «Лишних движений нет, лишних слов много».','The report said: "No wasted movements, many wasted words."'} },
      { {'Показать класс','Show what you can do'}, { pay = 15, en = -12 }, {'Секундомер встал. Норму подняли всем, премию дали вам. Обедали вы отдельно.','The stopwatch stopped. The quota went up for all, the bonus went to you. You had lunch by yourself.'}, q = 3, add = 3, bad = { st = 8, en = -12 }, bt = {'Вы торопились и всё переделывали. Он записал и это.','You hurried and did it all twice. He wrote that down too.'} },
      { {'Усадить его пить чай','Sit him down to tea'}, { mood = 6, trust = 3 }, {'Чай занял сорок минут. В графе «потери» он честно поставил две фамилии.','Tea took forty minutes. Under "losses" he honestly put two names.'} } } },
  n3 = { t = {'Мелкий шрифт','Small print'}, x = {'Бумага та же, буквы те же, а рука почему-то стала коротка: дальше не отодвинуть. Сосед молча протянул свои очки.','The paper is the same and so are the letters, but your arm has grown too short to hold it far enough away. Your neighbour silently offers a pair of glasses.'},
    o = { { {'Взять очки','Take the glasses'}, { skill = 3, trust = 3 }, {'Мир оказался подробным. Полы, как выяснилось, моют плохо.','The world turned out to be full of detail. The floors, it seems, are badly washed.'} },
      { {'Сказать, что тут темно','Say it is dark in here'}, { mood = -3, st = 3 }, {'Вам принесли лампу. Потом вторую. Потом очки.','They brought you a lamp. Then another. Then the glasses.'} } } },
  n4 = { t = {'Стул','A chair'}, x = {'Утром на вашем месте стоит стул. Остальные работают стоя. Никто ничего не говорит, но все посматривают.','In the morning there is a chair at your place. Everyone else works standing. Nobody says a word, but they all glance.'},
    o = { { {'Сесть','Sit down'}, { st = -10, en = 6 }, {'Стул не скрипнул. К обеду к вам выстроилась очередь: спросить совета и посидеть.','The chair did not creak. By noon there was a queue: to ask advice and to sit a little.'} },
      { {'Отдать тому, у кого болит нога','Give it to the one with the bad leg'}, { trust = 6, en = -5 }, {'Назавтра стульев стало два.','The next day there were two chairs.'} },
      { {'Поставить на него ящик','Put a crate on it'}, { en = -6, fame = 2 }, {'Ящик сидел до вечера. Вы нет.','The crate sat till evening. You did not.'} } } },
  n5 = { t = {'Ваш крючок','Your hook'}, x = {'Новенький повесил пальто на ваш крючок. Старые работники замолчали и отложили ложки.','A newcomer has hung a coat on your hook. The old hands fell silent and put down their spoons.'},
    o = { { {'Повесить своё сверху','Hang yours on top'}, { mood = 5, trust = 2 }, {'К концу смены пальто подружились. Хозяева тоже.','By the end of the shift the coats were friends. So were their owners.'} },
      { {'Взять другой крючок','Take another hook'}, { st = 3, trust = 5 }, {'Другой крючок ещё полгода называли «новым».','For half a year they went on calling it "the new one".'} },
      { {'Рассказать историю крючка','Tell the story of the hook'}, { mood = 8, fame = 1 }, {'История заняла обед. Новенький вбил рядом свой гвоздь.','The story took up the whole lunch. The newcomer hammered in a nail of their own beside it.'} } } },
  n6 = { t = {'На всякий случай','Just in case'}, x = {'Начальник положил перед вами чистую тетрадь: «Запишите всё, что знаете. На всякий случай». Какой случай, он не уточнил.','The boss laid a blank notebook before you: "Write down everything you know. Just in case." In case of what, he did not say.'},
    o = { { {'Записать честно','Write it honestly'}, { cash = 12, en = -10, fame = 3 }, {'Уместилось в половину тетради. Вторую половину заняли исключения.','It fitted into half the notebook. The exceptions filled the other half.'} },
      { {'Записать всё, кроме главного','Write all but the main thing'}, { cash = 12, st = 4 }, {'На последней странице вы написали: «Остальное спросить у меня».','On the last page you wrote: "For the rest, ask me."'} },
      { {'Вернуть пустой','Return it blank'}, { mood = 4, trust = -2 }, {'«Так много?» — спросил он с уважением.','"That much?" he asked with respect.'} } } },
  n7 = { t = {'Часы с гравировкой','An engraved watch'}, x = {'За верную службу вам вручили часы. На крышке гравировка: «Дорогому Геннадию». Весь зал хлопает.','For loyal service you were given a watch. The lid is engraved: "To dear Gennady". The whole hall is clapping.'},
    o = { { {'Поблагодарить и носить','Say thank you and wear it'}, { mood = 6, fame = 2 }, {'Часы ходят прекрасно. На «Геннадия» вы теперь иногда оборачиваетесь.','It keeps perfect time. Now and then you turn round at "Gennady".'} },
      { {'Найти Геннадия','Find Gennady'}, { trust = 6, mood = 9, en = -5 }, {'Геннадий нашёлся на складе. У него были ваши, и он три года стеснялся спросить.','Gennady was in the storeroom. He had yours and had been too shy to ask for three years.'} },
      { {'Продать','Sell it'}, { cash = 14, mood = -4 }, {'Часовщик прочёл крышку и пожал вам руку: «Держитесь, Геннадий».','The watchmaker read the lid and shook your hand: "Chin up, Gennady."'} } } },
  n8 = { t = {'На выброс','To be thrown out'}, x = {'Во двор вынесли старые столы и инструмент. Сверху лежит то, с чем вы начинали. На ручке ещё видна ваша отметина.','The old tables and tools have been carried into the yard. On top lies the thing you began with. Your mark still shows on the handle.'},
    o = { { {'Унести домой','Take it home'}, { mood = 10 }, {'Дома оно ни к чему не подошло. Висит на стене и смотрит с одобрением.','At home it was of no use for anything. It hangs on the wall and looks on with approval.'} },
      { {'Отдать новичку','Give it to a beginner'}, { trust = 5, mood = 4 }, {'Рядом с вашей отметиной появилась вторая.','A second mark appeared beside yours.'} },
      { {'Помочь грузить','Help with the loading'}, { cash = 3, en = -8 }, {'Телега ушла. Вы ещё постояли: для порядка.','The cart left. You stood there a little longer, for form\'s sake.'} } } },
  n9 = { t = {'Одно место на двоих','One post for two'}, x = {'Наверху освободилось место. Хотят вас или того, с кем вы десять лет делите обед. Он уже знает и сегодня принёс вам два пирожка.','A post has opened up above. They want you or the friend you have shared lunch with for ten years. He knows already, and today he brought you two pies.'},
    o = { { {'Сказать, что хотите сами','Say you want it'}, { raise = 1, trust = -4, st = 5 }, {'Прибавку дали вам. Пирожок в тот день вы ели один.','You got the raise. That day you ate your pie alone.'}, q = 5, add = 2, bad = { st = 7, trust = -2 }, bt = {'Взяли третьего, племянника. Обедаете опять вдвоём и очень дружно.','They took a third one, a nephew. You two are back to sharing lunch, closer than ever.'} },
      { {'Назвать его','Name him'}, { trust = 9, mood = 6 }, {'Теперь у вас есть друг наверху. Обед он спускается есть вниз.','Now you have a friend upstairs. He still comes down for lunch.'} },
      { {'Предложить бросить монету','Suggest tossing a coin'}, { mood = 8 }, {'Монета укатилась под шкаф. Место отдали тому, кто полез её доставать.','The coin rolled under a cupboard. The post went to the one who crawled in after it.'} } } },
  n10 = { t = {'Последняя смена','The last shift'}, x = {'Самый старый работник сегодня уходит на покой. Он вручил вам кактус: «Поливать раз в месяц. Разговаривать каждый день».','The oldest hand retires today. He handed you a cactus: "Water it once a month. Talk to it every day."'},
    o = { { {'Взять кактус','Take the cactus'}, { mood = 7, st = -5 }, {'Кактус слушает хорошо. Через год он расцвёл, и не вовремя.','The cactus listens well. A year later it flowered, at quite the wrong time.'} },
      { {'Проводить старика до дома','See the old man home'}, { trust = 6, en = -6 }, {'У калитки он спросил, во сколько завтра начало. Потом засмеялся.','At the gate he asked when work starts tomorrow. Then he laughed.'} } } },
  n11 = { t = {'Табличка','The name plate'}, x = {'На дверь повесили табличку с вашим именем. В имени ошибка, зато буквы золотые.','A plate with your name has been put on the door. The name is misspelt, but the letters are gold.'},
    o = { { {'Оставить как есть','Leave it as it is'}, { mood = 6 }, {'Письма теперь приходят и на то имя. Там пишут вежливее.','Letters now come to that name as well. They are more polite.'} },
      { {'Исправить гвоздём','Correct it with a nail'}, { skill = 1, mood = 4 }, {'Видно издалека: золото, а посередине характер.','You can see it from afar: gold, with some character in the middle.'} },
      { {'Попросить без таблички','Ask for no plate at all'}, { trust = 5 }, {'Дверь находят и так: по следам на полу.','People find the door anyway, by the marks on the floor.'} } } },
  n12 = { t = {'Один из трёх','One of three'}, x = {'Сверху велели убрать одного. Первый опаздывает, но держит всю смену шутками. Второй точен, и его никто не любит. Третий вчера взял ссуду.','The order from above is to let one go. The first is late but keeps the shift laughing. The second is exact and nobody likes him. The third took out a loan yesterday.'},
    o = { { {'Отстоять всех троих','Fight for all three'}, { trust = 9, st = 8 }, {'Наверху махнули рукой. Все трое поздоровались с вами дважды.','Upstairs they gave up. All three said good morning to you twice.'}, q = 5, add = 2, bad = { st = 12, trust = 3, fame = -2 }, bt = {'Вас выслушали и убрали сами, наугад. Жребий пал на точного.','They heard you out and chose one themselves, at random. It was the exact one.'} },
      { {'Выбрать самому','Choose yourself'}, { cash = 10, st = 9, trust = -5 }, {'Вы сказали сами, глядя в глаза. За это потом благодарили. Не сразу.','You said it yourself, looking him in the eye. He thanked you for that. Not at once.'} },
      { {'Урезать часы всем поровну','Cut everyone\'s hours evenly'}, { trust = 4, pay = -10 }, {'Недовольны были все одинаково. Это и есть справедливость.','Everyone was equally unhappy. That is what fairness is.'} } } },
  n13 = { t = {'Ящик для записок','The suggestion box'}, x = {'Вы поставили ящик для предложений. За месяц в нём одна записка: «Начальство доброе, но поёт».','You put up a suggestion box. In a month it got one note: "The boss is kind, but sings."'},
    o = { { {'Перестать петь','Stop singing'}, { st = 4, trust = 3 }, {'Через неделю пришла вторая записка: «Верните».','A week later came a second note: "Bring it back."'} },
      { {'Петь лучше','Sing better'}, { mood = 9 }, {'Записок больше нет. Окна теперь закрывают.','There are no more notes. They shut the windows now.'} },
      { {'Искать автора по почерку','Trace the handwriting'}, { trust = -6, st = 3 }, {'Почерк оказался ваш. Вы вспомнили этот вечер.','The handwriting was yours. You remembered that evening.'} } } },
  n14 = { t = {'Кабинет','The office'}, x = {'Вам дали кабинет. Окна нет, зато есть картина с окном. За окном на картине хорошая погода.','You have been given an office. It has no window, but there is a painting of one. The weather in it is fine.'},
    o = { { {'Въехать','Move in'}, { fame = 2, mood = 5 }, {'Стучат теперь трижды. Вы полюбили эту погоду.','They knock three times now. You have grown fond of that weather.'} },
      { {'Остаться со всеми','Stay with the others'}, { trust = 7 }, {'Кабинет отдали швабрам. Погода у них прекрасная.','The office went to the mops. They have lovely weather.'} } } },
  n15 = { t = {'Речь перед всеми','A speech to everyone'}, x = {'Раз в год начальство говорит речь. В этом году начальство вы. В зале двести человек и один стул, и он скрипит.','Once a year the management makes a speech. This year the management is you. There are two hundred people in the hall and one chair, and it squeaks.'},
    o = { { {'Сказать, как есть','Tell it as it is'}, { trust = 7, st = 5, fame = 3 }, {'Хлопали не сразу. Потом долго.','They did not clap at once. Then they clapped for a long time.'}, q = 5, add = 3, bad = { st = 9 }, bt = {'На слове «трудности» скрипнул стул. Дальше слушали стул.','At the word "difficulties" the chair squeaked. After that they listened to the chair.'} },
      { {'Пообещать премию','Promise a bonus'}, { cash = -25, trust = 9, mood = 4 }, {'Речь признали лучшей за сорок лет. В ней было пять слов.','It was judged the best speech in forty years. It had five words.'}, need = 25 },
      { {'Прочитать прошлогоднюю','Read last year\'s'}, { st = -3, fame = -1 }, {'Заметил один человек. Он её и писал.','One man noticed. He had written it.'} } } },
  n16 = { t = {'Радио на стене','A radio on the wall'}, x = {'На работе повесили радио. Половина хочет музыку, половина тишину, а сторож просит погоду.','They have hung a radio at work. Half want music, half want silence, and the watchman asks for the weather.'},
    o = { { {'Музыка','Music'}, { mood = 9, en = -2 }, {'Работали в такт. Вальс оказался медленнее нормы.','Everyone worked in time. A waltz, it turned out, is slower than the quota.'} },
      { {'Погода','The weather'}, { trust = 4, mood = 3 }, {'Обещали дождь. Сторож кивнул: он так и думал.','Rain was forecast. The watchman nodded: he had thought so.'} },
      { {'Тишина','Silence'}, { st = -6, skill = 1 }, {'Стало слышно, кто чем занят. Кое-кто взялся за дело.','Now you could hear who was doing what. Some began to do it.'} } } },
  n17 = { t = {'Машина, которая считает','The counting machine'}, x = {'Привезли машину размером с комнату. Она считает за всех. Человек в халате при ней ходит на цыпочках.','They brought a machine the size of a room. It counts for everybody. The man in a white coat tiptoes round it.'},
    o = { { {'Напроситься в помощники','Ask to be the helper'}, { skill = 6, en = -8 }, {'Вы кормили её карточками. В третьем часу она ошиблась, и вы заметили первым из людей.','You fed it cards. At about three it made a mistake, and you were the first human to notice.'} },
      { {'Пересчитать за ней карандашом','Check it with a pencil'}, { fame = 3, st = 3 }, {'Сошлось до копейки. Халат выдохнул. Машина, кажется, тоже.','It matched to the penny. The coat breathed out. So, it seems, did the machine.'} },
      { {'Греться возле неё','Warm yourself beside it'}, { en = 5, mood = 5 }, {'Самое тёплое место в здании. Зимой к ней выстраивалась очередь.','It is the warmest place in the building. In winter there was a queue.'} } } },
  n18 = { t = {'Пароль','The password'}, x = {'На всех компьютерах теперь пароль: большая буква, цифра и знак. Менять каждый месяц, никому не говорить, не записывать. Вы стоите перед чёрным экраном.','All the computers have passwords now: a capital, a digit and a symbol. Change it monthly, tell nobody, write nothing down. You are facing a black screen.'},
    o = { { {'Вспоминать','Try to remember'}, { st = 8, skill = 1 }, {'С девятой попытки. Это был день рождения собаки, у которой нет дня рождения.','On the ninth try. It was the birthday of a dog that has no birthday.'} },
      { {'Приклеить бумажку под клавиатуру','Stick a note under the keyboard'}, { st = -4 }, {'Там уже было три чужие. Одна подошла и вам.','There were three there already. One of them worked for you too.'} },
      { {'Пойти к молодым','Go to the young ones'}, { trust = 4, mood = 3 }, {'Сделали за минуту, не глядя. Взамен попросили научить точить карандаш.','They did it in a minute without looking. In return they asked to be taught to sharpen a pencil.'} } } },
  n19 = { t = {'Общий чат','The group chat'}, x = {'Работа завела общий чат. За ночь сто сорок сообщений. Сто тридцать девять из них «+».','Work has started a group chat. A hundred and forty messages overnight. A hundred and thirty-nine of them say "+1".'},
    o = { { {'Прочитать все','Read them all'}, { st = 7, trust = 2 }, {'Одно было важное. Оно касалось не вас.','One was important. It did not concern you.'} },
      { {'Поставить «+»','Post "+1"'}, { trust = 3 }, {'Вы согласились. С чем, выяснится в понедельник.','You agreed. To what will be known on Monday.'} },
      { {'Выключить звук навсегда','Mute it for ever'}, { st = -9, mood = 4 }, {'Важное вам сказали голосом. Как раньше.','The important thing was told to you aloud. As before.'} } } },
  n20 = { t = {'Электрический свет','Electric light'}, x = {'Провели электрический свет. Повесили табличку: «Не задувать». Старый сторож всё равно подул.','Electric light has been put in. A notice says: "Do not blow out." The old watchman blew at it anyway.'},
    o = { { {'Повернуть выключатель самому','Turn the switch yourself'}, { mood = 9 }, {'Стало как днём. Все увидели потолок и расстроились.','It was as bright as day. Everyone saw the ceiling and was upset.'} },
      { {'Подождать, не взорвётся ли','Wait to see if it explodes'}, { st = 3 }, {'Не взорвалось. Работать теперь можно до ночи, и это заметил хозяин.','It did not. Now one can work till night, and the owner has noticed that.'} } } },
  n22 = { t = {'День сплочения','Team spirit day'}, x = {'Чтобы вы доверяли друг другу, всех вывезли в лес. Надо падать назад с закрытыми глазами, а сзади ловит бухгалтерия.','So that you trust each other, everyone was driven out to a wood. You must fall backwards with your eyes shut, and Accounts will catch you.'},
    o = { { {'Падать','Fall'}, { trust = 7, mood = 6 }, {'Поймали. Бухгалтерия ничего не роняет, только списывает.','They caught you. Accounts never drops anything, it only writes things off.'}, odds = 25, bad = { hp = -4, trust = 5, mood = 4 }, bt = {'Они отвлеклись на белку. Зато извинялись сплочённо.','They were distracted by a squirrel. But they apologised as a team.'} },
      { {'Ловить','Catch'}, { en = -8, trust = 5 }, {'На вас упал весь отдел снабжения, по очереди и с удовольствием.','The whole supply department fell on you, one by one and with pleasure.'} },
      { {'Уйти за грибами','Go looking for mushrooms'}, { food = 12, st = -8 }, {'Вернулись с корзиной. Сплотились вокруг неё.','You came back with a basket. Everyone united around it.'} } } },
  n23 = { t = {'Спор у окна','The window war'}, x = {'Одним душно, другим дует. Окно открывают и закрывают шестой день. Сегодня обе стороны пришли к вам и смотрят.','Some are stifled, some feel a draught. The window has been opened and shut for six days. Today both sides have come to you and are looking.'},
    o = { { {'Открыть','Open it'}, { trust = 2, st = 3 }, {'Половина надела пальто. Вторая половина сказала, что свежо.','Half put their coats on. The other half said it was chilly.'} },
      { {'Закрыть','Shut it'}, { trust = 2, st = 3 }, {'Через час попросили открыть. Те же, кто закрывал.','An hour later they asked to open it. The same ones who had wanted it shut.'} },
      { {'Пересадить всех','Move everybody round'}, { trust = 6, en = -8 }, {'Мёрзнущие сели к печке, душные к окну. Шесть дней никто до этого не додумался.','The cold ones sat by the stove, the stifled by the window. In six days nobody had thought of it.'} } } },
  n24 = { t = {'Кот в ведомости','A cat on the payroll'}, x = {'В ведомости нашли лишнего работника. Это кот: ловит мышей, получает рыбой, расписывается лапой. Проверяющий просит объяснить.','An extra worker was found on the payroll. It is the cat: he catches mice, is paid in fish and signs with his paw. The auditor wants an explanation.'},
    o = { { {'Заступиться за кота','Stand up for the cat'}, { trust = 6, mood = 8 }, {'Проверяющий посмотрел на мышей. Коту дали отпуск.','The auditor looked at the mice. The cat was given a holiday.'} },
      { {'Предложить повысить','Suggest a promotion'}, { mood = 10, fame = 1 }, {'Теперь он старший по складу. Здоровается не со всеми.','He is now in charge of the storeroom. He does not greet everyone.'} },
      { {'Вычеркнуть','Strike him off'}, { cash = 4, mood = -5 }, {'Кот ушёл с достоинством. Мыши пришли без него.','The cat left with dignity. The mice arrived without any.'} } } },
  n25 = { t = {'Забыли','They forgot'}, x = {'Сегодня ваш день рождения. Никто не вспомнил. В обед все куда-то ушли на цыпочках.','Today is your birthday. Nobody remembered. At lunch everybody went off somewhere on tiptoe.'},
    o = { { {'Пойти следом','Follow them'}, { mood = 10, food = 15 }, {'Пирог, свечи и плакат. На плакате «С юбилеем», до юбилея вам ещё два года.','A pie, candles and a banner. It said "Happy jubilee", which is two years off.'} },
      { {'Поздравить себя','Congratulate yourself'}, { mood = 5, food = 8 }, {'Вы съели булку с чувством. Потом пришли все с пирогом и застали вас с булкой.','You ate a bun with feeling. Then everyone came in with a pie and caught you with the bun.'} } } },
  n26 = { t = {'Билет вскладчину','A shared ticket'}, x = {'Вся смена скинулась на лотерейный билет. Хранить поручили вам: «Вы не потеряете». Розыгрыш вечером.','The whole shift chipped in for a lottery ticket. You are to keep it: "You will not lose it." The draw is tonight.'},
    o = { { {'Хранить у сердца','Keep it next to your heart'}, { cash = 3, trust = 5, mood = 5 }, {'Выиграли немного. Поделили на всех, вышло по пуговице и по радости.','You won a little. Shared out, it came to a button and some joy each.'}, odds = 60, bad = { trust = 3, mood = 2 }, bt = {'Не выиграли. Неделю обсуждали, что купили бы.','You did not win. For a week you discussed what you would have bought.'} },
      { {'Отдать кассиру под расписку','Give it to the cashier for a receipt'}, { trust = 2 }, {'Билет проиграл. Расписку храните до сих пор.','The ticket lost. You still have the receipt.'} } } },
  n27 = { t = {'Два начальника','Two bosses'}, x = {'Утром один велел перенести всё налево. В обед другой велел перенести направо. Сейчас они идут по коридору навстречу друг другу.','In the morning one told you to move everything to the left. At noon the other told you to move it to the right. Now they are walking down the corridor towards each other.'},
    o = { { {'Поставить посередине','Put it in the middle'}, { st = -3, trust = 3, en = -6 }, {'Каждый решил, что вы на полпути к его приказу. Оба похвалили.','Each decided you were halfway through his order. Both praised you.'} },
      { {'Познакомить их','Introduce them'}, { mood = 8, fame = 1 }, {'Оказалось, они работают тут девять лет и ни разу не разговаривали.','It turned out they had worked here for nine years and never spoken.'} },
      { {'Уйти на обед','Go to lunch'}, { food = 10, st = -4 }, {'Когда вы вернулись, всё уже перенесли. Они сами.','When you came back it had all been moved. By the two of them.'} } } },
  n28 = { t = {'Пропал обед','The missing lunch'}, x = {'Третий день кто-то съедает чужие обеды. Сегодня съели ваш и оставили записку: «Мало соли».','For three days somebody has been eating other people\'s lunches. Today it was yours, with a note: "Needs salt."'},
    o = { { {'Принести завтра с перцем','Bring one with pepper tomorrow'}, { mood = 10, food = -8 }, {'В два часа из конторы вышел главный инженер и выпил ведро воды.','At two the chief engineer came out of the office and drank a bucket of water.'} },
      { {'Принести два обеда','Bring two lunches'}, { trust = 7, food = -5, cash = -1 }, {'Второй пропал. На его месте лежали деньги и «Спасибо, в самый раз».','The second vanished. In its place lay some money and "Thank you, just right."'} },
      { {'Приложить соль','Put some salt with it'}, { mood = 6, food = -6 }, {'Новая записка: «Вот теперь другое дело». Воровать у вас перестали: стало неловко.','A new note: "Now that is better." They stopped stealing yours: it had become awkward.'} } } },
  n29 = { t = {'Гусь в благодарность','A grateful goose'}, x = {'Выздоровевший привёл в приёмную гуся: «Это вам, доктор». Гусь живой и против.','A recovered patient has brought a goose to the waiting room: "For you, doctor." The goose is alive and objects.'},
    o = { { {'Принять с поклоном','Accept it with a bow'}, { food = 25, mood = 5 }, {'Гусь ушиб двоих больных и одного здорового. Вечером он был прощён.','The goose bruised two of the sick and one of the well. By evening he was forgiven.'} },
      { {'Прописать гуся вдове с третьей улицы','Prescribe the goose to a widow in Third Street'}, { trust = 7, mood = 6 }, {'По одному перу на ночь. Вдова пошла на поправку, гусь тоже.','One feather at bedtime. The widow is getting better, and so is the goose.'} } } },
  n30 = { t = {'Рецепт','A prescription'}, x = {'Больной вернул рецепт: ни в одной аптеке не разобрали. Вы смотрите на свою руку, рука ваша, слово не ваше.','A patient has brought back a prescription: no pharmacy could read it. You look at it. The hand is yours, the word is not.'},
    o = { { {'Признаться и написать заново','Admit it and write it again'}, { trust = 5, st = 2 }, {'Печатными буквами. Больной обещал повесить на стену.','In capitals. The patient promised to hang it on the wall.'} },
      { {'Прочесть уверенно','Read it with confidence'}, { st = 6, mood = 3 }, {'«Прогулки», прочли вы. Помогло.','"Walks," you read. It helped.'} } } },
  n31 = { t = {'Чужое признание','A confession'}, x = {'Пришёл старик и сознался во всех нераскрытых делах за двадцать лет. Просит камеру с видом на реку.','An old man came in and confessed to every unsolved case of the last twenty years. He asks for a cell with a view of the river.'},
    o = { { {'Напоить чаем и проводить','Give him tea and see him home'}, { trust = 7, mood = 6 }, {'Дома у него никого. Теперь вы заходите по средам, он сознаётся в новом.','There is nobody at his home. You now drop in on Wednesdays, and he confesses to something new.'} },
      { {'Записать всё','Take it all down'}, { en = -10, fame = 3, skill = 3 }, {'Девятнадцать дел он придумал. Двадцатое нет, и вы его закрыли.','Nineteen he had made up. The twentieth he had not, and you closed it.'} } } },
  n33 = { t = {'Сочинение','An essay'}, x = {'Задали сочинение «Кем я не хочу стать». В четырёх тетрадях написано про вас.','The essay was called "What I do not want to become". Four of them are about you.'},
    o = { { {'Поставить честные отметки','Give honest marks'}, { trust = 7, st = 4 }, {'Две пятёрки: убедительно и с примерами.','Two top marks: convincing, with examples.'} },
      { {'Прочесть вслух, не называя имён','Read them aloud without names'}, { mood = 8, fame = 2 }, {'Смеялись все, вы громче других. Четверо смотрели в парту.','Everybody laughed, you the loudest. Four of them studied their desks.'} },
      { {'Задать новое: «Почему»','Set a new one: "Why"'}, { skill = 3, trust = 3 }, {'«Потому что у вас грустное пальто». Пальто вы сменили.','"Because your coat is sad." You changed the coat.'} } } },
  n34 = { t = {'Всё встало','A standstill'}, x = {'Всё вдруг остановилось. Стало слышно муху и начальника, который бежит сюда по железной лестнице.','Suddenly everything stopped. You can hear a fly, and the boss running this way down the iron stairs.'},
    o = { { {'Лезть смотреть','Climb in and look'}, { skill = 4, fame = 3, en = -8 }, {'В шестернях сидела чья-то варежка. Вы вынули её и включили всё обратно.','A mitten was sitting in the gears. You took it out and started everything up again.'}, q = 4, add = 4, bad = { hp = -5, en = -8 }, bt = {'Варежку вы нашли. Она вас тоже.','You found the mitten. It found you too.'} },
      { {'Позвать механика','Call the mechanic'}, { st = 3, skill = 1 }, {'Механик послушал тишину, стукнул один раз и выписал счёт за то, что знал куда.','The mechanic listened to the silence, knocked once and sent a bill for knowing where.'} },
      { {'Слушать муху','Listen to the fly'}, { st = -8 }, {'Лучшие десять минут за год. Муха тоже так считает.','The best ten minutes of the year. The fly thinks so too.'} } } },
  n35 = { t = {'Опечатка','A misprint'}, x = {'В номере вышло: «Мэр торжественно открыл рот». Должно было быть «мост». Тираж уже на улицах.','The paper came out with: "The mayor solemnly opened his mouth." It should have been "the bridge". The issue is already in the streets.'},
    o = { { {'Напечатать поправку','Print a correction'}, { st = 4, trust = 4 }, {'Поправку прочли все, кто не заметил опечатки. Их оказалось много.','The correction was read by everyone who had missed the misprint. There were many.'} },
      { {'Пойти к мэру самому','Go to the mayor yourself'}, { fame = 4, st = 3 }, {'Мэр повесил вырезку в кабинете. Сказал, что это самое точное о нём.','The mayor hung the cutting in his office. He said it was the most accurate thing ever written about him.'} },
      { {'Скупить тираж на углу','Buy up the copies on the corner'}, { cash = -6, en = -6 }, {'Назавтра газету ждали с четырёх утра: вдруг опять.','The next day they were waiting for the paper from four in the morning, just in case.'}, need = 6 } } },
  n36 = { t = {'Лишний пассажир','One too many'}, x = {'По бумагам в рейсе двадцать человек. Вы насчитали двадцать одного, пересчитали и получили двадцать два.','The papers say twenty people are travelling. You counted twenty-one, counted again and got twenty-two.'},
    o = { { {'Считать до утра','Count until morning'}, { en = -10, skill = 2 }, {'Близнецы. Две пары. Они пересаживались нарочно.','Twins. Two pairs. They had been changing seats on purpose.'} },
      { {'Попросить лишних поднять руку','Ask the extra ones to raise a hand'}, { mood = 7, trust = 3, cash = 4 }, {'Подняли трое и заплатили. Третьего вы так и не заметили бы.','Three did, and paid. You would never have noticed the third.'} },
      { {'Поехать','Set off'}, { st = 4 }, {'Доехало девятнадцать. В бумагах всё сошлось с другой стороны.','Nineteen arrived. The papers balanced from the other end.'} } } },
  n37 = { t = {'Мешочек монет','A bag of coins'}, x = {'Старушка принесла мешочек мелочи: сорок лет копила. Просит пересчитать при ней, вслух и без спешки. За ней очередь до двери.','An old lady has brought a bag of small change, saved for forty years. She wants it counted in front of her, aloud and without hurry. The queue behind her reaches the door.'},
    o = { { {'Считать вслух','Count aloud'}, { trust = 7, en = -8, mood = 4 }, {'На третьей сотне считала вся очередь хором. Сошлось. Она заплакала, очередь тоже.','By the third hundred the whole queue was counting in chorus. It was right. She wept, and so did the queue.'} },
      { {'Взвесить на весах','Weigh it on the scales'}, { skill = 3, st = 2 }, {'Весы ошиблись на одну пуговицу. Пуговицу она забрала: любимая.','The scales were out by one button. She took it back: it was her favourite.'} } } },
  n38 = { t = {'Справка о справке','A certificate of a certificate'}, x = {'Человек пришёл за справкой о том, что ему нужна справка. Он обошёл шесть окон. Ваше седьмое и последнее.','A man wants a certificate stating that he needs a certificate. He has been to six windows. Yours is the seventh and last.'},
    o = { { {'Выписать от руки','Write one by hand'}, { trust = 7, st = 3 }, {'Печать вы поставили донышком стакана. Приняли везде.','You stamped it with the bottom of a glass. It was accepted everywhere.'} },
      { {'Пройти с ним все окна назад','Walk him back through all the windows'}, { en = -10, fame = 4 }, {'У первого окна сидел тот, кто всё начал. Он пил чай. Допил быстро.','At the first window sat the one who had started it all. He was having tea. He finished it quickly.'} },
      { {'Закрыть окно на обед','Shut the window for lunch'}, { food = 8, trust = -5 }, {'Он пообедал напротив, глядя на вас. Компот не пошёл.','He had his lunch opposite, looking at you. The stewed fruit would not go down.'} } } },
  n39 = { t = {'Покупатель, который не покупает','The customer who does not buy'}, x = {'Он приходит каждый день, всё трогает, всё хвалит и уходит. Сегодня он пришёл с женой и показывает ей товар, как свой.','He comes every day, touches everything, praises everything and leaves. Today he has brought his wife and is showing her the goods as if they were his.'},
    o = { { {'Подыграть','Play along'}, { mood = 7, trust = 4 }, {'«Вам как обычно?» — спросили вы. Он вырос на полголовы и купил пуговицу.','"The usual, sir?" you asked. He grew half a head taller and bought a button.'} },
      { {'Предложить ему место','Offer him a job'}, { cash = 9, fame = 1 }, {'К вечеру он продал то, что не брали с весны. Жена купила первой.','By evening he had sold what nobody had taken since spring. His wife was the first to buy.'} },
      { {'Попросить не трогать','Ask him not to touch'}, { mood = -4 }, {'Он ушёл. Товар выглядит теперь как товар.','He left. The goods now look like goods.'} } } },
  n40 = { t = {'Поклон повару','Compliments to the cook'}, x = {'Из зала просят передать поклон тому, кто готовил. Готовили сегодня вы, кот и сквозняк.','Somebody in the dining room sends compliments to whoever cooked. Today it was you, the cat and the draught.'},
    o = { { {'Выйти и поклониться','Go out and take a bow'}, { fame = 3, mood = 9 }, {'Просили добавки и рецепт. Рецепт вы сочиняли на ходу.','They asked for seconds and for the recipe. You made up the recipe as you went along.'} },
      { {'Вынести кота','Carry out the cat'}, { mood = 11 }, {'Кот принял поклон спокойно. Чаевых ему оставили больше.','The cat took it calmly. His tip was bigger than yours.'} } } },
  n41 = { t = {'Примета','A sign'}, x = {'Старики говорят: завтра буря. Газета говорит: ясно. Работы на улице ещё на два дня, и всё лежит под небом.','The old men say there will be a storm tomorrow. The paper says fair. There are two days of outdoor work left, and everything lies under the open sky.'},
    o = { { {'Поверить старикам и работать ночью','Trust the old men and work through the night'}, { cash = 10, en = -16, fame = 3 }, {'Буря пришла к завтраку. Всё было под крышей, кроме газеты.','The storm came at breakfast. Everything was under a roof, except the paper.'} },
      { {'Поверить газете','Trust the paper'}, { en = 6, mood = 4 }, {'Было ясно. Старики сказали, что имели в виду другую бурю.','It was fair. The old men said they had meant a different storm.'}, odds = 55, bad = { cash = -6, st = 6 }, bt = {'Ясно было до обеда. Потом стало ясно, кто прав.','It was clear till noon. Then it was clear who had been right.'} },
      { {'Накрыть половину','Cover half of it'}, { en = -6, st = 2 }, {'Намокла вторая половина. Старики и газета довольны.','The other half got wet. Both the old men and the paper are pleased.'} } } },
  n42 = { t = {'Тот самый ребёнок','That very child'}, x = {'В приёмную вошёл великан и нагнулся в дверях. «Вы меня в детстве лечили. Говорили, не жилец». Он улыбается и держит шляпу.','A giant walked into the waiting room and had to stoop at the door. "You treated me as a child. They said I would not live." He is smiling and holding his hat.'},
    o = { { {'Послушать его сердце','Listen to his heart'}, { mood = 14, st = -8 }, {'Стучит, как молот. Вы слушали дольше, чем надо.','It beats like a hammer. You listened longer than you needed to.'} },
      { {'Спросить, чем он теперь занят','Ask what he does now'}, { mood = 9, trust = 5 }, {'Носит рояли. Предложил занести вам один.','He carries grand pianos. He offered to bring you one.'} } } },
  n43 = { t = {'Второе поколение','The second generation'}, x = {'На первой парте сидит ребёнок с лицом вашего давнего ученика. И рисует на полях тот же корабль.','At the front desk sits a child with the face of a pupil you had long ago. And draws the same ship in the margin.'},
    o = { { {'Достать старую тетрадь','Take out the old exercise book'}, { mood = 12, trust = 4 }, {'Корабли сошлись до последней пушки. Отец пришёл посмотреть и сел за парту.','The ships matched to the last gun. The father came to look and sat down at the desk.'} },
      { {'Попросить дорисовать море','Ask for a sea to be added'}, { mood = 8, skill = 2 }, {'За урок корабль доплыл до обложки.','By the end of the lesson the ship had sailed as far as the cover.'} } } },
  n44 = { t = {'Старый знакомый','An old acquaintance'}, x = {'Привели вора, которого вы ловили ещё молодым. Оба поседели. «Начальник, — говорит он, — я бежал, но колено».','They have brought in a thief you used to catch when you were young. You have both gone grey. "Chief," he says, "I did run, but the knee."'},
    o = { { {'Посидеть и вспомнить','Sit and remember'}, { mood = 10, st = -7 }, {'Он вспомнил погоню по крышам. По его словам, вы бежали красиво.','He remembered the chase over the roofs. According to him, you ran beautifully.'} },
      { {'Оформить как положено','Book him by the rules'}, { fame = 3, skill = 2, mood = -3 }, {'Он сам подсказывал вам пункты. Знает лучше.','He prompted you with the clauses. He knows them better.'} },
      { {'Найти ему место сторожа','Find him a watchman\'s job'}, { trust = 8, mood = 5 }, {'Лучший сторож в городе: он знает, откуда полезут.','The best watchman in town: he knows where they will climb in.'} } } },
  n45 = { t = {'Последний рейс','The last run'}, x = {'Старую машину списывают. Вы знаете, где она кашляет и на каком подъёме вздыхает. Остался один рейс, до кладбища железа.','The old engine is being scrapped. You know where she coughs and on which hill she sighs. There is one run left, to the scrapyard.'},
    o = { { {'Повести самому','Drive her yourself'}, { mood = 10, en = -6 }, {'На подъёме она не вздохнула. Впервые. Сдали с опозданием: ехали в объезд.','On the hill she did not sigh. For the first time. You were late: you took the long way round.'} },
      { {'Открутить табличку на память','Unscrew the plate as a keepsake'}, { mood = 8 }, {'Номер стёрся, но пальцы помнят.','The number has worn off, but the fingers remember.'} } } },
  n46 = { t = {'Леденец','A lollipop'}, x = {'Солидный господин мнётся у прилавка. «Вы мне в детстве дали леденец в долг. Я двадцать семь лет собирался зайти».','A solid gentleman is hesitating at the counter. "When I was little you gave me a lollipop on credit. I have been meaning to come in for twenty-seven years."'},
    o = { { {'Взять с процентами','Take it with interest'}, { cash = 8, mood = 8 }, {'Он отсчитал и облегчённо вздохнул. Спал он, оказывается, плохо.','He counted it out and sighed with relief. He had, it turned out, been sleeping badly.'} },
      { {'Дать ещё один в долг','Give him another on credit'}, { mood = 13, trust = 4 }, {'Ушёл с леденцом за щекой. Придёт лет через двадцать семь.','He left with it in his cheek. He will be back in twenty-seven years or so.'} } } },
  n47 = { t = {'Их столик','Their table'}, x = {'Каждый год в этот день приходила пара и садилась у окна. Сегодня пришёл он один и заказал на двоих.','Every year on this day a couple came and sat by the window. Today he came alone and ordered for two.'},
    o = { { {'Накрыть на двоих','Lay the table for two'}, { mood = 6, trust = 6 }, {'Он рассказывал второму прибору новости. Чаевые оставил от обоих.','He told the second plate the news. He left a tip from both of them.'} },
      { {'Подсесть, когда зал опустеет','Sit down with him when the room is empty'}, { mood = 9, st = -4 }, {'До закрытия вы узнали, как они познакомились. Она тогда облила его супом. Здесь же.','By closing time you knew how they had met. She spilt soup on him. Right here.'} } } },
  n48 = { t = {'Деталь вернулась','The part came back'}, x = {'Принесли в починку вещь, которую сделали здесь тридцать лет назад. Внутри клеймо, а рядом нацарапано ваше имя и «простите за шов».','Something made here thirty years ago has come in for repair. Inside is the stamp, and next to it are scratched your name and "sorry about the seam".'},
    o = { { {'Переделать шов','Redo the seam'}, { mood = 11, skill = 2, en = -6 }, {'Шов держал тридцать лет. Новый красивее, но вы за него не ручаетесь.','The seam had held for thirty years. The new one is prettier, but you would not vouch for it.'} },
      { {'Дописать: «держит»','Add: "it holds"'}, { mood = 13 }, {'Закрыли, отдали. Кто-нибудь прочтёт ещё лет через тридцать.','You closed it and gave it back. Somebody will read it in another thirty years.'} } } },
  n49 = { t = {'Вырезка','The cutting'}, x = {'Женщина принесла пожелтевшую вырезку: ваша старая заметка в пять строк. «После неё меня нашёл брат. Я носила её в кошельке».','A woman has brought a yellowed cutting: an old piece of yours, five lines long. "My brother found me because of it. I have carried it in my purse."'},
    o = { { {'Написать, чем всё кончилось','Write how it ended'}, { fame = 5, mood = 9, en = -5 }, {'Вышло шесть строк. Теперь в кошельке обе.','It came to six lines. Now she carries both.'} },
      { {'Перечитать и вернуть','Read it again and give it back'}, { mood = 12 }, {'В третьей строке ошибка. Вы промолчали: брат-то нашёлся.','There is a mistake in the third line. You said nothing: the brother was found, after all.'} } } },
  n50 = { t = {'Последний взнос','The last payment'}, x = {'Человек, которому вы когда-то поверили на слово и дали ссуду, принёс последний взнос. Он в новом костюме и просит разрешения самому поставить печать.','A man you once trusted on his word and gave a loan has brought the last payment. He is wearing a new suit and asks if he may stamp it himself.'},
    o = { { {'Дать печать','Hand him the stamp'}, { mood = 11, trust = 5 }, {'Стукнул так, что подпрыгнули чернильницы. Потом поставил ещё одну, на манжету.','He banged it so hard that the inkwells jumped. Then he put another one on his cuff.'} },
      { {'Предложить новую','Offer a new loan'}, { cash = 8, mood = 3 }, {'Он побледнел, потом засмеялся, потом взял. На корову.','He turned pale, then laughed, then took it. For a cow.'} } } },
  n51 = { t = {'Ваша подпись','Your signature'}, x = {'В архиве нашли бумагу, по которой двадцать лет назад посадили бульвар. Подпись ваша. Вы помните только, что в тот день болел зуб.','In the archive they found the paper that had a boulevard planted twenty years ago. The signature is yours. All you remember is that you had toothache that day.'},
    o = { { {'Сходить посмотреть','Go and look'}, { mood = 12, en = -4 }, {'Липы выше крыш. На скамейке целовались. Зуб давно не болит.','The limes are taller than the roofs. A couple was kissing on a bench. The tooth stopped hurting long ago.'} },
      { {'Подписать ещё один бульвар','Sign for another boulevard'}, { fame = 5, st = 3 }, {'Под неё у вас нашлась бумага, а у города лопаты.','You had the paper for it, and the town had the spades.'} } } },
  n52 = { t = {'Старые приметы','Old landmarks'}, x = {'Молодые спрашивают, откуда вы знаете, где копать, где ставить сеть и когда вставать. Вы хотели объяснить и не смогли: просто знаете.','The young ones ask how you know where to dig, where to set the net and when to get up. You wanted to explain and could not: you just know.'},
    o = { { {'Взять их с собой в четыре утра','Take them along at four in the morning'}, { trust = 6, en = -8, mood = 6 }, {'Двое уснули на ходу. Третий посмотрел, куда смотрите вы, и увидел.','Two fell asleep on their feet. The third looked where you were looking, and saw.'} },
      { {'Сказать, что болит колено','Say it is your knee'}, { mood = 6 }, {'Теперь у них у всех болит колено. Урожай, однако, вырос.','Now they all have a bad knee. The yield, however, has gone up.'} } } },
  n53 = { t = {'Самый старый здесь','The oldest here'}, x = {'Вы посчитали и вышло, что старше вас тут только здание. Здание, впрочем, недавно красили.','You did the sum, and only the building is older than you here. The building, however, has been painted lately.'},
    o = { { {'Покраситься тоже','Get painted too'}, { mood = 7, cash = -4 }, {'Парикмахер сделал что мог. На проходной попросили пропуск.','The barber did his best. At the gate they asked for your pass.'}, need = 4 },
      { {'Обойти здание кругом','Walk round the building'}, { mood = 9, st = -4 }, {'Сзади его не красили. Вы понимающе кивнули друг другу.','They had not painted the back. You nodded to each other in understanding.'} } } },
  n54 = { t = {'Письмо с фамилией','A letter by name'}, x = {'Соседняя контора зовёт к себе: на треть больше жалованье и на треть дальше ходить. Ваш начальник уже знает и ходит вокруг с пирогом.','The firm next door wants you: a third more pay and a third longer to walk. Your boss knows already and is circling you with a pie.'},
    o = { { {'Показать письмо начальнику','Show the letter to your boss'}, { raise = 1, st = 3 }, {'Прибавили. Пирог вы тоже съели.','You got a raise. You ate the pie as well.'}, q = 5, add = 3, bad = { trust = -3, st = 4 }, bt = {'Он прочёл и сказал: «Хорошая контора». Пирог унёс.','He read it and said: "A good firm." He took the pie away.'} },
      { {'Порвать и промолчать','Tear it up and say nothing'}, { trust = 5, mood = 4 }, {'Обрывки он склеил. Теперь вам кивают первым.','He pieced the scraps together. Now he nods to you first.'} } } },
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
local function craft(r) return r and S.Body.craftName(r[1]) or L('Умение', 'Skill') end
-- who pays the hero's wages, a week of them, the town, the kind of the building
local boss = Hero.boss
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
    s = s:gsub('{([^{}|]*)|([^{}|]*)}', a.f and '%2' or '%1') -- of the one on the page, where S.L has seen to the hero
    local _, pay, _, k = boss()
    pay = pay or 420
    s = s:gsub('{(%w)}', function(c)
      if c == 'c' then return Town.name(S.st.towns[a.c])
      elseif c == 'e' then return k and T(k.name) or ''
      elseif c == 'w' then return T(KIND:get(a.kd)[1])
      elseif c == 'm' then return type(a.m) == 'number' and money(a.m) or a.m or ''
      elseif c == 'q' or c == 'h' then return T(c == 'q' and S.vary('hc_' .. a.kd, HAND:get(a.kd)[2], a) or HAND:get(a.kd)[3])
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
  Scene.def('wk' .. n, { t = function(a) local d = SC:get(a.id); return T(a.t2 and d.t2 or d.t) end, x = function(a) return fill(T(S.vary('wk_' .. a.id, SC:get(a.id).x, a)), a) end, o = o })
end

-- What happens at work. id, age from-to, tiers from-to, years from-to, weeks at the place, the buildings (0 any).
-- Every page is read once before it returns, and returns after years (S.fresh); who the hero is weighs the choice (42_self)
function M.happen(r)
  local WHEN = 'e1 0-99 1-5 0-9999 0 0|e2 0-99 1-5 0-9999 0 0|e3 0-99 1-5 0-9999 0 0|e4 0-99 1-5 0-9999 0 0|'
    .. 'e5 0-99 1-5 0-9999 0 0|e6 0-99 1-5 0-9999 0 0|e7 0-99 1-5 0-9999 0 0|e8 0-99 1-5 0-9999 0 0|'
    .. 'e9 0-99 1-5 0-9999 0 0|j1 0-99 1-5 0-9999 2 0|j2 0-99 1-5 0-9999 2 0|j3 0-99 1-5 0-9999 2 0|'
    .. 'j4 0-99 1-5 0-9999 2 0|n1 42-99 1-5 0-9999 20 0|n2 0-99 1-2 1905-1970 4 0|n3 44-99 1-5 0-9999 4 0|'
    .. 'n4 57-99 1-2 0-9999 20 0|n5 30-99 1-5 0-9999 90 0|n6 58-99 1-5 0-9999 40 0|n7 40-99 1-5 0-9999 90 0|'
    .. 'n8 42-99 1-5 0-9999 20 0|n9 32-58 2-4 0-9999 30 0|n10 30-99 1-5 0-9999 10 0|n11 35-99 2-5 0-9999 10 0|'
    .. 'n12 30-99 3-5 0-9999 10 0|n13 28-99 3-5 0-9999 10 0|n14 28-99 3-5 0-9999 4 0|n15 35-99 4-5 0-9999 10 0|'
    .. 'n16 0-99 1-5 1925-1950 2 0|'
    .. 'n17 0-99 2-5 1955-1982 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices|'
    .. 'n18 30-99 2-5 1988-2012 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices+shop+store+library+post+police+school+clinic+pharmacy+court|'
    .. 'n19 0-99 1-5 2011-9999 2 bank+plant+factory+townhall+university+college+hospital+paper+station+port+offices+shop+store+library+post+police+school+clinic+pharmacy+court|'
    .. 'n20 0-99 1-5 1882-1912 2 0|n22 0-99 2-5 1972-9999 10 0|n23 0-99 1-5 0-9999 4 0|n24 0-99 1-5 0-9999 4 0|'
    .. 'n25 20-99 1-5 0-9999 20 0|n26 0-99 1-5 0-9999 4 0|n27 0-99 1-3 0-9999 4 0|n28 0-99 1-5 0-9999 4 0|'
    .. 'n29 0-99 3-5 0-9999 4 clinic+hospital|n30 0-99 3-5 0-9999 4 clinic+hospital|n31 0-99 2-5 0-9999 4 police|'
    .. 'n33 0-99 2-5 0-9999 4 school|n34 0-99 1-3 0-9999 4 factory+plant+workshop+sawmill|n35 0-99 2-5 0-9999 4 paper|'
    .. 'n36 0-99 1-5 0-9999 4 station+depot|n37 0-99 2-5 0-9999 4 bank|n38 0-99 2-5 0-9999 4 townhall|'
    .. 'n39 0-99 1-5 0-9999 4 shop+store+market|n40 0-99 1-5 0-9999 4 tavern+restaurant+cafe+inn|'
    .. 'n41 0-99 1-5 0-9999 4 farm+fishery|n42 48-99 3-5 0-9999 20 clinic+hospital|n43 46-99 2-5 0-9999 20 school|'
    .. 'n44 45-99 2-5 0-9999 20 police|n45 40-99 2-5 0-9999 20 station+depot|n46 48-99 1-5 0-9999 20 shop+store+market|'
    .. 'n47 38-99 1-5 0-9999 20 tavern+restaurant+cafe+inn|n48 48-99 1-5 0-9999 20 factory+plant+workshop|'
    .. 'n49 42-99 2-5 0-9999 20 paper|n50 38-99 2-5 0-9999 20 bank|n51 45-99 3-5 0-9999 20 townhall|'
    .. 'n52 40-99 1-5 0-9999 20 farm+fishery|n53 62-99 1-5 0-9999 20 0|n54 28-57 2-5 0-9999 40 0|'
  local h, l, n = S.st.hero, {}, tonumber
  local j, age, y = h.job, Hero.age(), S.year()
  local at = Town.at(S.st.towns[j.town], j.plot)
  for id, a, b, c, d, e, f, w, k in WHEN:gmatch('(%w+) (%d+)-(%d+) (%d)-(%d) (%d+)-(%d+) (%d+) ([^|]+)') do
    if age >= n(a) and age <= n(b) and j.tier >= n(c) and j.tier <= n(d) and y >= n(e) and y <= n(f) and (j.wks or 0) >= n(w)
      and (k == '0' or at and ('+' .. k .. '+'):find('+' .. at.id .. '+', 1, true)) and S.fresh('w_' .. id, 8) then l[#l + 1] = id end
  end
  local id = S.Self.choose(l, 'wk')
  if id and Scene.push('wk' .. #SC:get(id).o, { id = id, t2 = r and r[2] == 1 or nil, f = S.rnd(2) == 1 }) then return S.fresh('w_' .. id, 0, true) end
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
  if S.weekday() == 3 and st.day - w.ev >= (st.detail==1 and 130 or st.detail==3 and 35 or 84) and Scene.waiting()==0 and S.rnd(100) <= 40 and not (h.jail or h.army) then
    M.happen(r)
    w.ev = st.day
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
  elseif h.tried[Hero.vacancyKey(t,x)] then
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
  if Hero.held(h) then return S.note(Hero.held(h)) end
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
    if S.Echo and S.rnd(100) <= 30 then S.Echo.push('rn_' .. (mode == 'train' and 5 + S.rnd(2) or S.rnd(S.year() < 1912 and 4 or 5)), {}) end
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
    local nxt=Hero.nextTier(k,job.tier)
    if nxt and jt == t then b[#b + 1] = button('raise', nil, nil, L('Повышение: ', 'Promotion: ') .. M.title(jt, job.plot, nxt), money(weekPay(h, {town=jt.id, plot=job.plot, tier=nxt, plus=job.plus})) .. L(' в нед.', ' a week')) end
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
        .. L(' · нужно: ', ' · needs: ') .. (S.zh and K.tier[v.tier].edu == 0 and '不限学历' or T(K.edu[K.tier[v.tier].edu + 1])) .. ' · ' .. craft(r) }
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
  b[4] = { 'b', F(L('Уволиться, получить расчёт (+{1}) и ехать', 'Resign, collect earned pay (+{1}) & depart'), money(S.Funds.net(jt,job.due))), function() Hero.lose({ 'Вы уволились.', 'You have left your job.' }); leave() end }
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
-- A page in the middle of a week does not end the week: when it is answered, the days go on by themselves. The hero
-- stays where he is when the answer changed his plans: another screen, illness, a lost job or home, a task taken.
local flow
local function onward()
  local f = flow
  if not f or U.busy then return end
  local st = S.st
  local h, top = st and st.hero, U.stack[#U.stack]
  local name = top and top[1]
  if f.st ~= st or not h or h.dead then flow = nil; return end
  if name == 'scene' or name == 'story' or Scene.waiting() > 0 or st.story and st.story.pend and not st.story.off then return end
  flow = nil
  local w = wk()
  if name ~= f.top or w.rem <= 0 or f.day ~= st.day or h.jail or h.army or st.way or h.ill and not f.ill or f.job and not h.job
    or f.home and not h.home or w.hc ~= f.hc or w.trip ~= f.trip or h.health < f.health - 15 or h.food <= 0 then return end
  D.live(w.rem, true)
  S.Story.tick()
end
Scene.onward = onward
function Scene.left() return flow and wk().rem or 0 end
function Scene.halt() flow = nil end
S.on('clear', Scene.halt)   -- it remembers the world
-- the week in one line: what changed for the hero, small things left out
local function brief(r)
  local h, out = S.st.hero, { L('Неделя прошла: ', 'A week went by: ') .. S.Funds.signed(r.diff) }
  if r.done > 0 then out[#out + 1] = L('смен ', 'shifts ') .. r.done end
  local function ch(label, now, was, least)
    if math.abs(now - was) >= least then out[#out + 1] = label .. (now > was and ' +' or ' ') .. now - was end
  end
  ch(L('умение', 'skill'), h.skill, r.sk, 1)
  ch(L('здоровье', 'health'), h.health, r.hl, 4)
  ch(L('настрой', 'mood'), h.mood, r.md, 8)
  if h.food < 35 then out[#out + 1] = L('вы голодны', 'you are hungry') end
  if h.energy < 25 then out[#out + 1] = L('сил мало', 'little energy') end
  return table.concat(out, ' · ')
end
local function finish(r, stop)
  local h, w = S.st.hero, wk()
  flow = nil
  if h.dead then S.forget(); U.home('dead'); return end
  w.rem = r.want - r.n
  r.stop, r.paid, r.ru = stop, paid, S.tongueNo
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
    return
  end
  local top = U.stack[#U.stack]
  if not stop and w.rem > 0 and Scene.waiting() > 0 then
    -- the page comes first, then the rest of the days
    if top[1] == 'week_report' and #U.stack > 1 then U.back(); top = U.stack[#U.stack] end
    flow = { st = S.st, top = top[1], day = S.st.day, ill = h.ill, job = h.job, home = h.home, hc = w.hc, trip = w.trip, health = h.health }
  elseif not stop and r.want == 7 and w.rem <= 0 then
    if top[1] == 'week_report' and #U.stack > 1 then U.back() end
    if not S.saveError then S.note(brief(r)) end
  elseif top[1] ~= 'week_report' then U.go('week_report') else U.page=1 end
end
-- Each slice is at most a week. A month continues over timers on the reader.
local function advance(st, r)
  if st ~= S.st then return end
  local h, w, B = st.hero, wk(), S.Body
  local stop
  if ctx.budget and ctx.budget.extend then pcall(ctx.budget.extend,ctx.budget) end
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
    if r.stop and r.stop ~= '' then b[#b+1] = {'note', r.ru == S.tongueNo and r.stop or L('План прерван.', 'Plan paused.')} end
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
        w.tc = (w.tc or 0) + 1
        w.tn = day + (75 + S.rnd(60)) * min(3, 1 + w.tc // 8)
        if Scene.push('wk3', { id = 'tof', c = list[S.rnd(#list)], kd = kd, n = KIND:get(kd)[3] + S.rnd(3), m = 40 + Hero.pay(t, job.tier, job.plot) * 6 // 100 }) then return end
      end
    end
    if day >= w.tw and Scene.waiting()==0 and wks >= 2 and S.rnd(3) == 1 then
      M.happen(r)
      w.tw = day + (st.detail==1 and 240 or st.detail==3 and 70 or 140) + S.rnd(50)
    elseif r and day >= w.hn and day - w.hl >= 7 and wks >= 1 and Scene.waiting() == 0 and HAND:get(r[3])[2] then
      if Scene.push('wk2', { id = 'hc', kd = r[3] }) then w.hn = day + ((st.detail == 1 and 90 or st.detail == 3 and 28 or 56) + S.rnd(28)) * min(6, 1 + (w.hi or 0) // 3); w.hi = (w.hi or 0) + 1 end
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
