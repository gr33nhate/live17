-- The diary, the newspaper and the events of the world. The words are those of the old game (src/14_press.lua,
-- src/13_story.lua, src/34_facts.lua, the journal of src/12_ui_shell.lua); what they change is told in the things of
-- this world: the hero's body and purse, the people he knows, the accounts of the towns, prices, pay and posts.
--   Press.note(rubric, pair, town, ...)   a line for the diary under a rubric (a key of the deck entry `rub`); the rest as S.news
--   Press.active(kind, townId)            the event of a kind that touches a town now, or nil
--   Press.spawn(kind, townId)             begin an event
--   U.journalTabs { { pair, fn(blocks) } } one more tab of the diary, from another module
local S = Sim
local L, U, Hero, Town, W, K, A, Scene, P = S.L, S.U, S.Hero, S.Town, S.W, S.K, S.A, S.Scene, S.People
local scr = U.screens
local clamp, max, min = S.clamp, math.max, math.min
local Press = {}
S.Press = Press
local RATE = S.Story and S.Story.RATE or 40
local function T(v) return v and L(v[1], v[2]) or '' end
-- the sums of the old game counted over into the money of this world
local function sums(s) return (s:gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)) end

-- What the module keeps in the save. Made when first asked for: an older save has none
local function state()
  local st = S.st
  local pr = st.press
  if not pr then
    pr = { rng = (st.seed or 1) % 99991 + 7, gap = 3, recent = {}, mon = 0, ev = {}, next = st.day + 25, iss = {} }
    st.press = pr
  end
  return pr
end
-- A row of chances of its own: the news must not shift the luck of work, health and the rest
local function dice(n)
  local pr = state()
  pr.rng = (pr.rng * 16807 + 11) % 100003
  return 1 + pr.rng // 7 % n
end

-- ============================================================================
-- THE DIARY: every line of the news is kept as two finished texts, so a new build cannot spoil it
-- ============================================================================
local CAP = 200
-- the short words of the module: rubrics of the diary, names of what a small thing changes, months, papers and
-- invented neighbours. One entry is read when a screen or a line needs it
local WORDS = S.data({
  rub = { work = {'Работа','Work'}, home = {'Дом','Home'}, body = {'Здоровье','Health'}, town = {'Город','Town'},
  world = {'Мир','The world'}, event = {'Событие','Event'}, case = {'Случай','Incident'}, ad = {'Объявление','Small ad'},
  life = {'Жизнь','Life'}, cash = {'Деньги','Money'}, law = {'Суд','Court'} },
  name = { health = {'здоровье','health'}, energy = {'бодрость','energy'}, food = {'сытость','food'}, mood = {'настроение','mood'},
  stock = {'еда в запасе','food in store'}, med = {'лекарство','medicine'}, skill = {'умение','skill'}, trust = {'доверие','trust'},
  fame = {'доброе имя','good name'} },
  far = { {'Поморье','Pomorye'}, {'Заречье','Zarechye'}, {'Нагорье','The Highlands'}, {'Полесье','Polesye'} },
  months = { {'январь','January'},{'февраль','February'},{'март','March'},{'апрель','April'},{'май','May'},{'июнь','June'},{'июль','July'},{'август','August'},{'сентябрь','September'},{'октябрь','October'},{'ноябрь','November'},{'декабрь','December'} },
  papers = { {'Утренний вестник','Morning Herald'}, {'Голос края','Voice of the Land'}, {'Свободное слово','Free Word'}, {'Новое время','New Times'}, {'Дорожный листок','Road Gazette'}, {'Правдивый сосед','Honest Neighbour'} },
})
local function words(k) return WORDS:get(k) end
-- The rubric of a line that came without one, by its Russian words: rubric=word, and =1 for what is written every
-- week and is the first to be forgotten
local GUESS = 'cash=Получка=1;cash=принесли за неделю=1;home=Вы платите за жильё=1;body=Еды почти нет=1;body=Ночь под открытым=1;life=Новый год;life=семнадцать;life=образовани;life=истори;'
  .. 'cash=Pay day=1;cash=brought in=1;home=You are paying for a room=1;body=Almost no food=1;body=A night in the open=1;life=New year;life=seventeen;life=chool;life=histor;'
  .. 'life=Родител;cash=долг;body=забол;body=поправ;body=Болезнь;body=голод;body=пострада;body=на улице;work=работ;work=уволи;home=жиль;home=высел;home=дров;home=мыла;home=дом;'
-- {c}, {f}, {w} of a line: each is a list of pairs joined by a space
local function fillX(text, x)
  if not x then return text end
  return (text:gsub('{(%a)}', function(c)
    local v = x[c]
    if not v then return nil end
    local o = {}
    for i, p in ipairs(v) do o[i] = S.T(p) end
    return (table.concat(o, ' '):gsub('%s+$', ''))
  end))
end
-- A piece of news in the diary is kept as one text: as tables the 180 lines of a long life weighed 100 KB, more
-- than all the towns. The mark in front tells it from a line written out
local NEWS = '\1'
local function isNews(v) return type(v) == 'table' or type(v) == 'string' and v:sub(1, 1) == NEWS end
Press.isNews = isNews
local pend, pendSt, nextTag = {}, nil, nil
-- The lines that wait are put into the diary in both languages: the second language is resolved on demand
local function flush()
  local st = S.st
  if pendSt ~= st then pend, pendSt = {}, st end
  if not st or #pend == 0 then return end
  local list = pend
  pend = {}
  local d = st.diary
  if not d then d = {}; st.diary = d end
  local cur, other = {}, {}
  for i, p in ipairs(list) do cur[i] = fillX(S.newsText(p[1]), p[1].x) end
  -- (the other language is not read: it would load a second bank of texts at once, more than the reader has;
  -- a diary read after a change of language shows these lines as they were written)
  local was = S.ru
  for i, p in ipairs(list) do
    -- the line in this language is written out; the other one keeps the news itself, to be read when shown
    local news = NEWS .. S.dump(p[1])
    local ru, en = was and cur[i] or news, was and news or cur[i]
    local tag, dull = p[2], nil
    if not tag then
      tag = p[1][2] ~= 0 and 'town' or 'life'
      for rub, word, often in GUESS:gmatch('(%a+)=([^=;]+)=?(1?);') do
        if cur[i]:find(word, 1, true) then tag, dull = rub, often ~= '' and 1 or nil; break end
      end
    end
    d[#d + 1] = { p[1][1], tag, ru, en, dull }
  end
  if #d > CAP then
    -- the weekly trifles of the oldest third go first, then whatever is oldest
    local out, third, plain = {}, #d // 3, #d - CAP + 20
    for i = 1, third do if d[i][5] then plain = plain - 1 end end
    for i = 1, #d do
      if i <= third and d[i][5] then                               -- forgotten
      elseif plain > 0 then plain = plain - 1
      else out[#out + 1] = d[i] end
    end
    st.diary = out
  end
end
-- the text of a diary line in one language: a line kept as news is read now, in the language of the screen
function Press.line(e, ru)
  local k = ru and 3 or 4
  local v = e[k]
  if isNews(v) then
    local ok, s = false, nil
    local here = (S.ru and true or false) == (ru and true or false)
    -- the other language only when texts are read by line: a whole second bank does not fit in the reader's memory
    if here or S.bankMode == 'line' then
      local was = S.ru
      S.ru = ru
      ok, s = pcall(function() if type(v) == 'string' then v = S.parse(v, 2) end return fillX(S.newsText(v), v.x) end)
      S.ru = was
    end
    v = ok and s or e[7 - k]
  end
  return type(v) == 'string' and not isNews(v) and v or ''
end
-- after an update the texts are numbered anew: a line kept as news falls back to the one written out
S.on('load', function(st)
  if st.build == S.ver then return end
  for _, e in ipairs(st.diary or {}) do
    if isNews(e[3]) then e[3] = not isNews(e[4]) and e[4] or '' end
    if isNews(e[4]) then e[4] = e[3] end
  end
end)
-- the waiting lines belong to one life: a new or loaded one must not keep the old world through them
-- (an heir goes on in the same world: his first lines are written before 'begin' and stay)
S.on('begin', function() if pendSt ~= S.st then pend, pendSt, nextTag = {}, nil, nil end end)
S.on('clear', function() pend, pendSt, nextTag = {}, nil, nil end)
S.on('beforeSave', flush)
local oldNews = S.news
function S.news(pair, town, ...)
  local st = S.st
  if not st then nextTag = nil; return end
  local n = st.news
  local top = n and n[1]
  oldNews(pair, town, ...)
  local e = st.news and st.news[1]
  if e and e ~= top and st.hero then
    if pendSt ~= st then pend, pendSt = {}, st end
    pend[#pend + 1] = { e, nextTag or false }
    if #pend >= 40 then pcall(flush) end   -- a long stretch without a save must not pile the lines up
  end
  nextTag = nil
end
function Press.note(tag, pair, town, ...)
  nextTag = tag
  S.news(pair, town, ...)
end
-- A line made of whole texts and of what changed: tell('case', town, { pair, pair }, parts, x). A part is a ready
-- string ("+$0.40") or { pair of the name, ' +3' }. Answers the same line in the language of the screen
local function tell(tag, town, texts, parts, x)
  local fmt, args = {}, {}
  for i, p in ipairs(texts) do args[i] = p; fmt[i] = '{' .. i .. '}' end
  local s = table.concat(fmt, ' ')
  if parts and #parts > 0 then
    local out = {}
    for _, p in ipairs(parts) do
      if type(p) ~= 'table' then out[#out + 1] = p
      elseif #args < 9 then args[#args + 1] = p[1]; out[#out + 1] = '{' .. #args .. '}' .. p[2] end
    end
    s = s .. ' (' .. table.concat(out, ', ') .. ')'
  end
  local top = S.st.news[1]
  nextTag = tag
  S.news({ s, s }, town, table.unpack(args))
  local e = S.st.news[1]
  if x and e and e ~= top then e.x = x end
  local shown = {}
  for i, a in ipairs(args) do shown[i] = S.T(a) end
  return fillX(S.F(s, table.unpack(shown)), x)
end
Press.tell=tell

-- ============================================================================
-- WHAT A SMALL THING CHANGES, in the things of this world. The old tables are kept as they were:
-- cash in old dollars, satiety is food, stress is mood the other way round, a ration is two meals in the larder
-- ============================================================================
local function friendHere(id)
  local best
  for _, p in ipairs(S.st.hero.pp) do if p.town == id and (not best or p.rel > best.rel) then best = p end end
  return best
end
-- money found or earned comes from an account of the town, money lost or paid goes to one
-- what a small thing of the world gives: the one applier of 42_self; a friend here is the one who gains trust
local function applyFx(fx, t, parts)
  if not fx then return parts or {} end
  local h = S.st.hero
  parts = S.Self.apply(fx, { as = { satiety = 'food', craft = '_', town = '_' }, town = t, parts = parts, who = fx.trust and friendHere(t.id) or nil, pay = 'luck' })
  if fx.craft and h.skill < 40 then h.skill = h.skill + 1; parts[#parts + 1] = { words('name').skill, ' +1' } end
  if fx.town then for _, p in ipairs(h.pp) do if p.town == t.id then p.rel = clamp(p.rel + fx.town, 0, 100) end end end
  return parts
end

-- ============================================================================
-- EVENTS OF THE WORLD: something happens around the hero every three to six weeks
-- ============================================================================
-- the hero's own country and another one: the countries of this world, or invented neighbours when it has one
local function natPair(k) local N = S.W.NATIONS; return N[(k + S.st.seed) % #N + 1] end
local function ownNat() local h = S.st.hero; return S.W.natOf(S.st.towns[h and h.town or 1]) end
local function LAND(n, own)
  local nn = S.st.nn or 1
  if nn < 2 then return words('far')[n % 4 + 1] end
  local k = n % (nn - 1) + 1
  if k >= (own or ownNat()) then k = k + 1 end
  return natPair(k)
end
local function hero() return S.st.hero end
local function jobHere(id) local j = hero().job; return j and j.town == id and j or nil end
local function fallIll(h) h.ill = { sev = 1, days = 0, len = 4 + dice(4) } end
-- weeks: how long; land: the whole country. What an event changes while it lasts is below the deck, by the name of
-- the kind. o: the choices of the page that announces it, as data for optCan and optRun: need (strength asked for),
-- fx (what it changes, as applyFx reads it), guard, ill (odds of a hundred, with the texts out and bad),
-- sp (what only this choice does)
local KINDS = S.data({
  panic={weeks=6,land=true,t={'Банковская паника','A bank run'},
    x={'У касс очередь с рассвета. Кредитный комитет заседает за закрытой дверью.','The queue began at dawn. The credit committee meets behind closed doors.'},
    e={'Новые кредитные лимиты вдвое ниже. Выручка предприятий падает. Вклады сохраняются.','New credit limits are halved. Business income falls. Deposits remain intact.'},
    o={{{'Проверить отчёт','Audit the figures'},sk='money',g='biz',s=4,need=10,fx={energy=-10}},
       {{'Оставить вклад','Leave savings alone'}}}},
  grid={weeks=8,t={'Электрификация','Electric light'},
    x={'Монтёры тянут провода в город {c}. К первой лампе ведут целые классы.','Linemen are wiring {c}. Whole classes come to see the first light bulb.'},
    e={'Фабрики работают дольше. На восемь недель растёт оклад, подключение оплачивает город.','Factories run longer. Wages rise for eight weeks. The town pays for the grid.'},
    o={{{'Взяться за проводку','Wire the houses'},sk='eng',g='workers',s=3,need=18,fx={energy=-18}},
       {{'Пойти на показ','See the demonstration'},fx={mood=4}}}},
  motors={weeks=5,t={'Автомобили на улицах','Cars on the streets'},
    x={'В город {c} пригнали первые грузовики. Извозчики требуют места на стоянке.','A fleet of lorries arrives in {c}. Cab drivers want a place to park.'},
    e={'Пять недель проезд дешевле. Магазины получают больше товара.','Tickets cost less for five weeks. Shops receive more goods.'},
    o={{{'Провести пробный рейс','Drive a trial route'},sk='drive',g='biz',s=3,need=16,fx={energy=-16}},
       {{'Поддержать извозчиков','Back the cab drivers'},sp='drivers'},{{'Посмотреть','Watch'}}}},
  air={weeks=4,land=true,t={'Радиоэфир','On the air'},
    x={'На площади поставили громкоговоритель. Станция ищет местные голоса.','The square has a loudspeaker. The station seeks local voices.'},
    e={'Реклама на радио на месяц увеличивает выручку предприятий.','Radio advertising lifts business takings for a month.'},
    o={{{'Рассказать о городе','Speak about the town'},sk='speech',g='press',s=5,need=10,fx={energy=-10}},
       {{'Слушать дома','Listen at home'},fx={stress=-5}}}},
  television={weeks=4,land=true,t={'Прямой эфир','Live television'},
    x={'Камеры приехали снимать передачу о местных заработках.','A television crew is filming a report about local pay.'},
    e={'Предприятия получают новые заказы. На месяц растут зарплаты.','Businesses receive new orders. Wages rise for a month.'},
    o={{{'Показать своё дело','Show your craft'},sk='trade',g='biz',s=5,need=12,fx={energy=-12}},
       {{'Рассказать о нарушениях','Expose abuses'},sk='law',g='workers',s=7,need=12,fx={energy=-12}},{{'Отказаться','Decline'}}}},
  research={weeks=7,t={'Научная выставка','Science exhibition'},
    x={'В городе {c} врачи показывают способ обеззараживания воды. Нужны помощники.','In {c}, doctors demonstrate water treatment. Volunteers are needed.'},
    e={'Занятия у врачей дают опыт. Город финансирует лабораторию семь недель.','Practice with the doctors gives experience. The town funds a lab for seven weeks.'},
    o={{{'Работать в лаборатории','Work in the lab'},sk='med',g='med',s=4,need=15,fx={energy=-15}},
       {{'Привести школьников','Bring a class'},sk='teach',g='intel',s=5,need=10,fx={energy=-10}},{{'Прочесть афишу','Read the poster'}}}},
  influx={weeks=6,t={'Новые соседи','New neighbours'},
    x={'На площади в городе {c} ночуют семьи, приехавшие за работой.','Families looking for work sleep in the square of {c}.'},
    e={'Шесть недель вакансий меньше, доход от сдачи жилья выше.','Fewer vacancies and higher rental yields for six weeks.'},
    o={{{'Помочь с устройством','Help a family settle'},sp='welcome',need=18,fx={energy=-18}},
       {{'Нанять грузчиков','Hire porters'},fx={cash=-3,to='folk',energy=15}},{{'Пройти мимо','Walk past'}}}},
  revolt={weeks=8,land=true,t={'Смена власти','Revolution'},
    x={'Над ратушей новое знамя. На площади спорят о судьбе старых контрактов.','A new flag flies over town hall. The crowd argues about the old contracts.'},
    e={'Оклады и доходы предприятий падают. Часть казны идёт на помощь жителям.','Wages and business income fall. Part of the treasury goes to relief.'},
    o={{{'Представлять рабочих','Represent the workers'},sk='lead',g='workers',s=11,need=15,fx={energy=-15}},
       {{'Защитить договоры','Defend contracts'},sk='law',g='gov',s=4,need=15,fx={energy=-15}},{{'Переждать дома','Stay home'}}}},

  epidemic = { weeks = 5, t = {'Эпидемия', 'Epidemic'},
    x = {'В городе {c} болеют целыми домами. Врачи не успевают, на дверях лавок висят замки. Говорят, это на месяц.', 'Whole houses are ill in {c}. The doctors cannot keep up and shops are locked. They say it will last a month.'},
    e = {'Риск заболеть намного выше. Помогают сытость, чистота и осторожность.', 'Much higher risk of illness. Food, cleanliness and care help.'},
    o = { { {'Беречься: запастись лекарством ($6)', 'Take care: buy medicine ($6)'}, fx = { cash = -6, to = 'biz', why = 'medicine' }, guard = true },
      { {'Ухаживать за больными (25 сил)', 'Nurse the sick (25 energy)'}, need = 30, fx = { energy = -25, craft = 1, town = 8, fame = 10 }, ill = 30, out = {'Вас благодарили всей улицей.', 'The whole street thanked you.'}, bad = {'Вас благодарили всей улицей. Через день вы слегли сами.', 'The whole street thanked you. A day later you were in bed yourself.'} },
      { {'Жить как жили', 'Carry on as usual'} } } },
  harvest = { weeks = 8, land = true, t = {'Неурожай', 'Crop failure'},
    x = {'В стране неурожай. Хлеб дорожает с каждым базарным днём, в деревнях режут скот.', 'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
    e = {'Еда в лавках в полтора раза дороже, обед в [1950:трактир|бар]е дороже на четверть.', 'Shop food costs half as much again, a meal out costs a quarter more.'},
    o = { { {'Запастись: 3 пайка за $6', 'Stock up: 3 rations for $6'}, fx = { cash = -6, to = 'biz', why = 'buy_food', rations = 3 } },
      { {'Перетерпеть', 'Bear with it'} } } },
  strike = { weeks = 2, t = {'Забастовка', 'Strike'},
    x = {'Рабочие города {c} вышли на площадь. Требуют прибавки. Ваши сослуживцы стоят у ворот и смотрят, куда пойдёте вы.', 'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
    e = {'Выбор запомнят и соседи, и хозяин. На новые места в эти дни не берут.', 'Both neighbours and the boss will remember your choice. Nobody is taken on these days.'},
    o = { { {'Бастовать вместе (неделя без денег)', 'Join the strike (a week unpaid)'}, fx = { town = 10 }, sp = 'strike' },
      { {'Работать за двоих (+$8)', 'Work for two (+$8)'}, fx = { cash = 8, from = 'biz', why = 'wages', energy = -15, town = -12 } },
      { {'Сказаться больным', 'Call in sick'}, fx = { stress = 6 } } } },
  building = { weeks = 10, t = {'Большая стройка', 'Big construction'},
    x = {'В городе {c} начали строить: тянут рельсы, везут кирпич, вербовщик записывает всех подряд.', 'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},
    e = {'Платят лучше, а на стройке всегда найдётся работа на день.', 'Pay is better, and the site always has a day of work.'},
    o = { { {'Поработать день на стройке (+$9, 25 сил)', 'Work there for a day (+$9, 25 energy)'}, need = 30, fx = { energy = -25, cash = 9, from = 'gov', why = 'wages', craft = 1 }, sp = 'site' },
      { {'Учту', 'Good to know'} } } },
  fair = { weeks = 1, t = {'Ярмарка', 'The fair'},
    x = {'В город {c} приехала ярмарка. Карусель, медовый запах, торговцы кричат наперебой.', 'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
    e = {'Неделю товары дешевле, а своё дело продаёт больше.', 'For a week goods are cheaper and your business sells more.'},
    o = { { {'Погулять от души ($4)', 'Enjoy yourself ($4)'}, fx = { cash = -4, to = 'biz', why = 'fair', stress = -18, town = 3 } },
      { {'Встать за чужой прилавок (+$7, 18 сил)', 'Mind a stall (+$7, 18 energy)'}, need = 22, fx = { energy = -18, cash = 7, from = 'biz', why = 'wages', craft = 1 } },
      { {'Пройти мимо', 'Walk past'} } } },
  flood = { weeks = 6, t = {'Паводок', 'Flood'},
    x = {'Вода поднялась за ночь. В нижних кварталах города {c} плавают лавки и заборы.', 'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},
    e = {'Вода грязная, болеть будут чаще.', 'The water is dirty, so illness will spread.'},
    o = { { {'Носить мешки с песком (22 силы)', 'Carry sandbags (22 energy)'}, need = 26, fx = { energy = -22, town = 8, fame = 12 }, sp = 'flood' },
      { {'Спасать свои вещи', 'Save your own things'} } } },
  crisis = { weeks = 20, land = true, t = {'Кризис', 'Economic crisis'},
    x = {'Банки закрыли двери на день, потом на неделю. Газеты пишут бодро, но у бирж труда стоят очереди.', 'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
    e = {'По всей стране меньше вакансий и ниже жалованье, примерно на пять месяцев.', 'Fewer jobs and lower pay across the country for about five months.'},
    o = { { {'Понятно', 'I see'} } } },
  boom = { weeks = 16, land = true, t = {'Хорошие времена', 'Good times'},
    x = {'Заводы получили заказы на год вперёд. Даже ворчуны признают: стало легче.', 'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
    e = {'По стране выше жалованье, дела идут в гору.', 'Better pay across the country, and business is looking up.'},
    o = { { {'Понятно', 'I see'} } } },
  war = { weeks = 44, land = true, t = {'Война', 'War'},
    x = {'Утром из репродукторов на площади города {c} вместо музыки заговорил ровный голос. Границу перешли на рассвете. Очереди за солью выстроились раньше, чем он договорил.', 'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
    e = {'Еда дороже, работы меньше. Мужчин от 18 до 40 лет призывают. Кто победит, станет ясно через много месяцев.', 'Food is dearer and work scarcer. Men from 18 to 40 are called up. Who wins will be clear in many months.'},
    o = { { {'Ждать повестки', 'Wait for the papers'}, sp = 'wait' },
      { {'Уйти добровольцем', 'Volunteer'}, sp = 'vol' },
      { {'Собирать посылки на фронт ($5)', 'Send parcels to the front ($5)'}, fx = { cash = -5, to = 'world', why = 'gift', town = 6, fame = 6 } } } },
})
Press.KINDS = KINDS
Press.history={'crisis','war','strike','epidemic','harvest','building','fair','flood','boom','panic','grid','motors','air','television','research','influx','revolt'}
local waves={'grid','motors','air','television','research','influx','revolt','panic'}
function Press.wave(kind)
  local e=S.Echo.era()
  if kind=='grid' then return S.year()>=1880 and e.i<=3 end
  if kind=='motors' then return S.year()>=1900 and e.i<=4 end
  if kind=='air' then return e.i>=2 and e.i<=5 end
  if kind=='television' then return S.year()>=1950 end
  return true
end
-- Money that moves every week while an event lasts: from, to, thousandths of the smaller-known side. Modest, and
-- every cent stays in the books
local FLOW = { epidemic = 'folk gov 4', flood = 'gov biz 5', building = 'gov folk 6', fair = 'world biz 3',
  harvest = 'folk world 2', crisis = 'biz world 2', boom = 'world biz 2', war = 'gov world 3', grid='gov biz 3', research='gov folk 2', revolt='gov folk 4' }
local ILL = { epidemic = 10, flood = 4 }                                   -- more nights of a thousand that end in illness
local WAGE = { revolt=90, grid=106, television=103, crisis = 95, boom = 105, war = 97, building = 105 }         -- pay, of a hundred
local FOOD = { harvest = { 150, 125 }, war = { 125, 125 } }                -- the larder and a meal out, of a hundred
local CUT = { influx=4, crisis = 3, war = 4 }                                        -- every which open post is gone

-- an event of a town touches that town; an event of a country touches the towns of that country
local function hits(ev, id)
  if ev.town ~= 0 then return ev.town == id end
  local t = S.st.towns[id]
  return not ev.nat or not t or S.W.natOf(t) == ev.nat
end
local function events() local pr = S.st and S.st.press; return pr and pr.ev end
function Press.active(kind, id)
  local l = events()
  if not l then return end
  for _, ev in ipairs(l) do if ev.k == kind and hits(ev, id) then return ev end end
end
local function whereOf(ev) return ev.town == 0 and natPair(ev.nat or ownNat()) or Town.pair(S.st.towns[ev.town]) end
function Press.spawn(kind, id)
  local pr, k, h = state(), KINDS:get(kind), hero()
  local ev = { k = kind, town = k.land and 0 or id, at = id, left = k.weeks, nat = k.land and S.W.natOf(S.st.towns[id]) or nil }
  pr.ev[#pr.ev + 1] = ev
  if k.o[1].sk or kind=='influx' then
    pr.waves=pr.waves or {}
    pr.waves[kind]=S.st.day+(kind=='revolt' and 3360 or 672)
  end
  if kind == 'war' then pr.war = S.st.day end
  Press.note('event', { '{1} · {2}.', '{1} · {2}.' }, 0, k.t, whereOf(ev))
  if h and not h.dead and hits(ev,h.town) then
    S.Bio.event(kind)
    -- Keep routine repeats in the paper. Market effects and urgent events are unchanged.
    -- The paper always writes about it; a page with a choice comes once in a year and a half. A war always comes.
    if h.jail or h.army then return ev end
    if kind~='war' then
      pr.shown=pr.shown or {}
      if Scene.waiting()>0 or (pr.shown[kind] or 0)>S.st.day or not S.fresh('ev'..kind,3) then
        S.news({'{1}: {2}.','{1}: {2}.'},h.town,k.t,whereOf(ev))
        return ev
      end
      S.fresh('ev'..kind,0,true)
      pr.shown[kind]=S.st.day+(S.st.detail==1 and 1008 or S.st.detail==3 and 168 or 504)
    end
    Scene.push('wev'..#k.o,{k=kind,town=k.land and h.town or id})
  end
  return ev
end
-- why a choice cannot be made: nil when it can
local function optCan(o, h, t)
  local c = o.fx and o.fx.cash
  if o.sp == 'site' then
    -- a day at the big building site: once a day, and the treasury pays
    if h.did.site == S.st.day then return L('Сегодня уже было.', 'Done already today.') end
    if t.gov < c * RATE then return L('Сегодня на стройке нечем платить.', 'The site has nothing to pay with today.') end
    c = nil
  end
  if o.need and h.energy < o.need then return L('Не хватает сил.', 'Not enough energy.') end
  if c and c < 0 and h.cash < -c * RATE then return L('Не хватает денег.', 'Not enough money.') end
end
-- a choice is made; answers the text of what came of it, or nil
local function optRun(o, h, t, ev)
  local sp = o.sp
  applyFx(o.fx, t)
  if o.sk then
    local c={s={o.s,8},sk=o.sk,g=o.g,dom='work',d=12}
    local r,n,parts=S.Check.roll(c,'wave'..o.sk..t.id)
    S.Check.learn(o.sk,3,'teacher')
    S.Rep.add(o.g,r>=0 and 6 or -2,true)
    if r>=0 then
      S.Self.fame(t.id,3)
      if o.g=='gov' then S.Rep.add('workers',-3,true)
      elseif o.g=='workers' then S.Rep.add('biz',-2,true) end
      if r==0 then S.Mind.change(h,5) end
    else S.Mind.change(h,8) end
    return S.Check.say(r,n,parts)
  elseif sp=='drivers' then S.Rep.add('workers',5,true); S.Rep.add('biz',-3,true)
  elseif sp=='welcome' then
    local p=S.Memory.meet(t,20+dice(30))
    S.Self.mark('kind')
    if p then S.Memory.remember(p,'help'); p.rel=35; return S.People.name(p) end
  end
  if o.guard and ev then ev.guard = true end
  if o.ill then
    if not h.ill and dice(100) <= o.ill then fallIll(h); return T(o.bad) end
    return T(o.out)
  end
  if sp == 'site' then h.did.site = S.st.day
  elseif sp == 'flood' then if ev then ev.left = max(1, ev.left - 3) end
  elseif sp == 'strike' then
    local j = jobHere(t.id)
    if not j then return end
    j.due, j.out = 0, S.st.day + 7
    if dice(100) <= 60 and (j.plus or 0) < 9 * RATE then
      j.plus = (j.plus or 0) + 3 * RATE
      return sums(L('Хозяин уступил: +$3 в неделю.', 'The boss gave in: +$3 a week.'))
    end
    return L('Хозяин не уступил.', 'The boss did not give in.')
  elseif sp == 'wait' or sp == 'vol' then
    if Hero.age() > 50 then return sp == 'vol' and (h.sex == 2 and L('Вам сказали: «Спасибо, мать. Без вас».', 'They said: "Thank you, but no."') or L('Вам сказали: «Спасибо, отец. Без вас».', 'They said: "Thank you, but no."')) or nil end
    if sp == 'wait' and (h.sex == 2 or Hero.age() < 18 or Hero.age() > 40) then return L('Почтальон прошёл мимо вашей двери. Повестки носят другим.', 'The postman walked past your door. The papers are for others.') end
    if Scene.defs.draft then Scene.push('draft', {}); return end
    if sp == 'vol' then return L('На призывном пункте очередь до вечера. Вас записали и отпустили: «Вызовем».', 'The queue at the recruiting office lasted till evening. They took your name and sent you home: "We shall call you."') end
  end
end
-- one page for all event kinds, in three forms by the number of choices: the scene is told its kind, and the choices
-- read theirs from the deck
do
  local function opt(a, n) local k = KINDS:get(a.k); return k and k.o[n] or {} end
  local function town(a) return S.st.towns[a.town] or Hero.town() end
  local O = {}
  for n = 1, 3 do
    O[n] = { function(a) return sums(T(opt(a, n)[1])) end,
      function(a) return optRun(opt(a, n), hero(), town(a), Press.active(a.k, a.town)) end,
      can = function(a) return optCan(opt(a, n), hero(), town(a)) end }
  end
  local function title(a) local k, t = KINDS:get(a.k), S.st.towns[a.town]; return T(k.t) .. ' · ' .. (k.land and T(natPair(S.W.natOf(t or Hero.town()))) or t and Town.name(t) or '?') end
  local function text(a) local k, t = KINDS:get(a.k), S.st.towns[a.town]; return (T(a.k == 'war' and (a.y or S.year()) < 1928 and S.WORDS:get('war_old')[1] or S.vary('wev_' .. a.k, k.x, a)):gsub('{c}', t and Town.name(t) or '?')) .. '\n\n' .. T(k.e) end
  for n = 1, 3 do
    local o = {}
    for q = 1, n do o[q] = O[q] end
    Scene.def('wev' .. n, { t = title, x = text, o = o })
  end
end

local function rollEvent()
  local st, pr, h = S.st, state(), hero()
  local id = h.town
  if dice(100) <= 30 then id = dice(#st.towns) end
  local t = st.towns[id]
  local pool = { 'epidemic', 'building', 'fair', 'fair', 'harvest' }
  if S.hash(st.seed,st.day,id)%3==0 then
    local kind=waves[S.hash(st.seed,st.day,112)%#waves+1]
    if Press.wave(kind) and (not pr.waves or (pr.waves[kind] or 0)<=st.day) then pool[#pool+1]=kind; pool[#pool+1]=kind end
  end
  if jobHere(id) and Town.pop(t) >= 150 then pool[#pool + 1] = 'strike' end
  if W.around(t, 'w') > 0 then pool[#pool + 1] = 'flood' end
  -- a war: never in the first three years of a world, then at most once in fifteen
  if dice(12) == 1 and st.day >= 3 * 336 and not (pr.war and st.day - pr.war < 15 * 336) then pool = { 'war' } end
  if #pool > 1 and dice(4) == 1 then pool[#pool + 1] = 'crisis'; pool[#pool + 1] = 'boom' end
  for _ = 1, 4 do
    local kind = pool[dice(#pool)]
    local busy = kind == pr.last
    for _, ev in ipairs(pr.ev) do if hits(ev, id) and (ev.k == kind or KINDS:get(kind).land and KINDS:get(ev.k).land) then busy = true end end
    if not busy then pr.last = kind; Press.spawn(kind, id); return end
  end
end

-- What the events change. Other modules are asked through their own doors: the price of an action, the pay of a
-- post, the list of open posts, the takings of the hero's business
local function pct(list, id, col)
  local l, v = events(), 100
  if not l or not l[1] then return v end
  for _, ev in ipairs(l) do
    local m = list[ev.k]
    if m and hits(ev, id) then v = v * (col and m[col] or m) // 100 end
  end
  return v
end
for _, id in ipairs{ 'buy_food', 'meal', 'dine', 'clothes' } do
  local a = A.by[id]
  local base = a and a.cost
  if a and (type(base) == 'number' and base > 0 or type(base) == 'function') then
    local col = id == 'buy_food' and 1 or 2
    a.cost = function(t, i)
      local v = type(base) == 'function' and base(t, i) or base
      if not events() or not S.st.press.ev[1] then return v end
      if id ~= 'clothes' then v = v * pct(FOOD, t.id, col) // 100 end
      if Press.active('fair', t.id) then v = v * 85 // 100 end
      return v
    end
  end
end
local oldWage = Town.wage
function Town.wage(t, base)
  local v = oldWage(t, base)
  local l = events()
  if l and l[1] then v = v * pct(WAGE, t.id) // 100 end
  return v
end
local oldYield = Town.yield
function Town.yield(t, i)
  local y = oldYield(t, i)
  if y>0 and events() and events()[1] then
    local k=Town.at(t,i)
    if k and k.cap>0 and Press.active('influx',t.id) then y=y*11//10
    elseif k and k.cap==0 then
      if Press.active('panic',t.id) or Press.active('crisis',t.id) or Press.active('revolt',t.id) then y=y*4//5 end
      if Press.active('air',t.id) or Press.active('television',t.id) or K.retail(k) and Press.active('motors',t.id) then y=y*11//10 end
    end
  end
  if y > 0 and events() and Press.active('fair', t.id) then
    local k = Town.at(t, i)
    if k and k.cap == 0 then y = y * 13 // 10 end
  end
  return y
end
local oldVac = Hero.vacancies
function Hero.vacancies(t)
  local out = oldVac(t)
  local l = events()
  if l and l[1] then
    local c = Town.scan(t)
    if c.cutWeek ~= c.vacWeek then
      c.cutWeek = c.vacWeek
      local nth
      for _, ev in ipairs(l) do if CUT[ev.k] and hits(ev, t.id) then nth = min(nth or 9, CUT[ev.k]) end end
      if nth then for n = #out, 1, -1 do if n % nth == 0 then table.remove(out, n) end end end
    end
  end
  return out
end
if A.by.apply then
  local oldTest = A.by.apply.test
  A.by.apply.test = function(h, t, i, x)
    if events() and Press.active('strike', t.id) then return L('Забастовка: в конторах никого нет. Приходите, когда всё уляжется.', 'A strike: the offices are empty. Come back when it is over.') end
    return oldTest and oldTest(h, t, i, x)
  end
end

local function weekEvents()
  local st, pr, h = S.st, state(), hero()
  for n = #pr.ev, 1, -1 do
    local ev = pr.ev[n]
    ev.left = ev.left - 1
    local from, to, pm = (FLOW[ev.k] or ''):match('(%a+) (%a+) (%d)')
    if from then
      for id = ev.town == 0 and 1 or ev.town, ev.town == 0 and #st.towns or ev.town do
        local t = st.towns[id]
        local sum = hits(ev, id) and (from == 'world' and t[to] or t[from]) // 1000 * tonumber(pm) or 0
        if sum > 0 then S.pay(from == 'world' and 'world' or { id, from }, to == 'world' and 'world' or { id, to }, sum, 'event') end
      end
    end
    if ev.left <= 0 then
      table.remove(pr.ev, n)
      if hits(ev, h.town) then Press.note('event', {'{1}: всё позади.', '{1}: it is over.'}, 0, KINDS:get(ev.k).t) end
    end
  end
  -- Job raises are already prorated by Work.shiftPay on each shift.
  -- what the paper foretold comes true
  local pl = pr.plan
  if pl and st.day >= pl.day then
    pr.plan = nil
    local dup
    for _, ev in ipairs(pr.ev) do if ev.k == pl.k and hits(ev, pl.town) then dup = true end end
    if not dup and st.towns[pl.town] then Press.spawn(pl.k, pl.town) end
  elseif st.day >= pr.next then
    pr.next = st.day + 18 + dice(24)
    rollEvent()
  end
end

-- ============================================================================
-- THE WIDE WORLD: what was made in which year. Written in the diary in March and printed in the paper
-- ============================================================================
local YEAR = S.data({
  {1826, {'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'}},
  {1844, {'Морзе передал по проводу первую телеграмму между городами.','Morse sent the first telegram between two cities.'}},
  {1846, {'Врачи впервые усыпили больного эфиром перед операцией.','Doctors put a patient to sleep with ether before surgery.'}},
  {1863, {'В Лондоне открыли железную дорогу под землёй.','London opened a railway under the ground.'}},
  {1869, {'Менделеев разложил элементы по таблице и оставил пустые места. Их заполнят.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'}},
  {1876, {'Белл запатентовал телефон.','Bell patented the telephone.'}},
  {1879, {'Эдисон показал лампу, которая горит ночь напролёт.','Edison showed a lamp that burns all night.'}},
  {1885, {'Пастер впервые привил человека от бешенства.','Pasteur gave the first rabies vaccine to a person.'}},
  {1886, {'Бенц получил патент на коляску без лошади.','Benz patented a carriage without a horse.'}},
  {1895, {'Рентген увидел кости сквозь кожу. Братья Люмьер показали кино.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'}},
  {1901, {'Вручили первые Нобелевские премии.','The first Nobel Prizes were awarded.'}},
  {1903, {'Братья Райт пролетели двенадцать секунд.','The Wright brothers flew for twelve seconds.'}},
  {1911, {'Амундсен дошёл до Южного полюса.','Amundsen reached the South Pole.'}},
  {1912, {'«Титаник» не дошёл до Нью-Йорка.','The Titanic never reached New York.'}},
  {1922, {'Инсулин спас первого больного диабетом.','Insulin saved the first patient with diabetes.'}},
  {1927, {'Линдберг перелетел океан один. Кино заговорило.','Lindbergh crossed the ocean alone. Films began to talk.'}},
  {1928, {'Флеминг забыл вымыть посуду и открыл пенициллин.','Fleming forgot to wash the dishes and found penicillin.'}},
  {1930, {'Нашли Плутон. Имя предложила школьница.','Pluto was found. A schoolgirl suggested the name.'}},
  {1937, {'Открыли мост Золотые Ворота. Работавших на нём спасала сетка.','The Golden Gate Bridge opened. A net saved many of its builders.'}},
  {1938, {'В Венгрии запатентовали шариковую ручку.','The ballpoint pen was patented in Hungary.'}},
  {1947, {'Изобрели транзистор. Он меньше спички.','The transistor was invented. It is smaller than a match.'}},
  {1953, {'Люди поднялись на Эверест и прочли, как свёрнута молекула жизни.','People climbed Everest and learned how the molecule of life is coiled.'}},
  {1957, {'Первый спутник пищит над головой. Его слышно по радио.','The first satellite beeps overhead. The radio picks it up.'}},
  {1961, {'Гагарин облетел Землю за 108 минут.','Gagarin went round the Earth in 108 minutes.'}},
  {1967, {'В Кейптауне впервые пересадили сердце.','The first heart transplant was done in Cape Town.'}},
  {1969, {'Человек наступил на Луну. Следы останутся на миллионы лет.','A man stepped on the Moon. The prints will last for millions of years.'}},
  {1971, {'По сети отправили первое электронное письмо. Текст его забыли.','The first e-mail was sent. Nobody remembers what it said.'}},
  {1973, {'Сделали первый звонок с мобильного телефона. Позвонили конкуренту.','The first mobile phone call was made. It was to a rival.'}},
  {1980, {'Оспы на Земле больше нет: объявили врачи всего мира.','Smallpox is gone from the Earth, the doctors of the world declared.'}},
  {1986, {'Комета Галлея вернулась, как обещала.','Halley\'s comet came back as promised.'}},
  {1989, {'Стена в Берлине пала за одну ночь.','The wall in Berlin fell in one night.'}},
  {1990, {'На орбиту вывели телескоп «Хаббл». Он близорук, ему сделают очки.','The Hubble telescope went up. It is short-sighted and will get glasses.'}},
  {1991, {'Открыли первый сайт. На нём написано, что такое сайт.','The first website opened. It explains what a website is.'}},
  {1997, {'Компьютер обыграл чемпиона мира по шахматам.','A computer beat the world chess champion.'}},
  {2001, {'Начала работу энциклопедия, которую пишут все.','An encyclopedia that everybody writes has started.'}},
  {2004, {'Два марсохода рассчитаны на девяносто дней. Один проработает четырнадцать лет.','Two Mars rovers were built for ninety days. One will work for fourteen years.'}},
  {2012, {'Нашли частицу, которую искали почти полвека.','A particle sought for almost half a century was found.'}},
  {2015, {'Гравитационные волны впервые услышали: две чёрные дыры столкнулись миллиард лет назад.','Gravitational waves were first heard: two black holes met a billion years ago.'}},
  {2019, {'Показали первый снимок чёрной дыры. Похоже на бублик.','The first picture of a black hole was shown. It looks like a bagel.'}},
})
local FACT = S.data({
  {'У осьминога три сердца и голубая кровь.','An octopus has three hearts and blue blood.'},
  {'Мёд не портится: в древних гробницах находили съедобный.','Honey does not spoil: edible honey was found in ancient tombs.'},
  {'Банан с точки зрения ботаники ягода, а клубника нет.','To a botanist a banana is a berry and a strawberry is not.'},
  {'День на Венере длиннее её года.','A day on Venus is longer than its year.'},
  {'Молния в несколько раз горячее поверхности Солнца.','Lightning is several times hotter than the surface of the Sun.'},
  {'Эйфелева башня летом выше, чем зимой: железо расширяется.','The Eiffel Tower is taller in summer: iron expands.'},
  {'Сердце креветки находится в голове.','The heart of a shrimp is in its head.'},
  {'Вомбаты оставляют помёт кубиками.','Wombats leave droppings shaped like cubes.'},
  {'У жирафа столько же шейных позвонков, сколько у человека: семь.','A giraffe has as many neck bones as a human: seven.'},
  {'Вороны узнают лица людей и помнят обиды годами.','Crows recognise human faces and hold grudges for years.'},
  {'Морские выдры во сне держатся за лапы, чтобы не уплыть друг от друга.','Sea otters hold paws in their sleep so as not to drift apart.'},
  {'Деревьев на Земле больше, чем звёзд в нашей Галактике.','There are more trees on Earth than stars in our Galaxy.'},
  {'Самая короткая война в истории длилась меньше часа: Занзибар, 1896 год.','The shortest war in history lasted under an hour: Zanzibar, 1896.'},
  {'Оксфордский университет старше империи ацтеков.','Oxford University is older than the Aztec Empire.'},
  {'Клеопатра жила ближе к нашим дням, чем к постройке пирамиды Хеопса.','Cleopatra lived closer to our own day than to the building of the Great Pyramid.'},
  {'Спички появились позже зажигалок: 1826 год против 1823-го.','The friction match came after the lighter: 1826 against 1823.'},
  {'Консервную банку изобрели на полвека раньше, чем открывалку.','The tin can is about half a century older than the tin opener.'},
  {'Первый светофор поставили в Лондоне в 1868 году. Он был газовым и взорвался.','The first traffic light stood in London in 1868. It ran on gas and exploded.'},
  {'Отпечатки пальцев коалы почти не отличить от человеческих.','The fingerprints of a koala are hard to tell from human ones.'},
  {'Шмель машет крыльями около двухсот раз в секунду.','A bumblebee beats its wings about two hundred times a second.'},
  {'Одно облако средних размеров весит сотни тонн.','One cloud of middling size weighs hundreds of tons.'},
  {'Горячая вода порой замерзает быстрее холодной. Почему, спорят до сих пор.','Hot water sometimes freezes faster than cold. Why is still argued.'},
  {'Медведи-панды едят по двенадцать часов в день.','Giant pandas eat for about twelve hours a day.'},
  {'Бабочки пробуют еду лапками.','Butterflies taste with their feet.'},
  {'Человек чуть выше утром, чем вечером.','A person is a little taller in the morning than in the evening.'},
  {'Шахматных партий возможно больше, чем атомов в видимой Вселенной.','There are more possible games of chess than atoms in the visible Universe.'},
  {'Пустынная улитка может проспать несколько лет подряд.','A desert snail can sleep for several years on end.'},
  {'Пизанская башня начала крениться ещё во время постройки.','The Tower of Pisa began to lean while it was being built.'},
  {'Кошки проводят во сне две трети жизни.','Cats sleep for two thirds of their lives.'},
  {'У улитки тысячи зубов, все на языке.','A snail has thousands of teeth, all on its tongue.'},
  {'Золото есть в морской воде, но добывать его дороже, чем оно стоит.','There is gold in sea water, but getting it costs more than it is worth.'},
  {'Бумагу можно складывать пополам, но рекорд всего двенадцать раз.','Paper can be folded in half, but the record is only twelve times.'},
  {'Киты поют, и песни со временем меняются, как мода.','Whales sing, and their songs change with time like fashion.'},
  {'Тихоходка переживает и кипяток, и лютый мороз.','A tardigrade can survive both boiling water and bitter frost.'},
  {'В Антарктиде есть водопад красного цвета: в воде много железа.','Antarctica has a red waterfall: the water is full of iron.'},
  {'Ленивец может задержать дыхание дольше дельфина.','A sloth can hold its breath longer than a dolphin.'},
  {'По-английски «зарплата» и «соль» слова-родственники: от римлян.','The word "salary" is related to salt.'},
  {'Сатурн легче воды: в огромной ванне он бы плавал.','Saturn is lighter than water: in a huge bath it would float.'},
  {'Муравьи есть на всех материках, кроме Антарктиды.','Ants live on every continent but Antarctica.'},
  {'У берёзы бересту можно зажечь даже мокрой.','Birch bark burns even when it is wet.'},
  {'Розовые фламинго родятся серыми.','Pink flamingos are born grey.'},
  {'Первый в мире роман написала женщина в Японии тысячу лет назад.','The first novel in the world was written by a woman in Japan a thousand years ago.'},
  {'Луна удаляется от Земли почти на четыре сантиметра в год.','The Moon moves away from the Earth by almost four centimetres a year.'},
  {'Запах будит воспоминания сильнее, чем картинка.','Smells bring back memories more strongly than pictures do.'},
})
-- the years that have news, in the order of the deck
local YEARS = '182618441846186318691876187918851886189519011903191119121922192719281930193719381947195319571961196719691971197319801986198919901991199720012004201220152019'
local function yearNews(y) y = tostring(y); for i = 1, #YEARS // 4 do if YEARS:sub(i * 4 - 3, i * 4) == y then return i end end end

-- ============================================================================
-- THE NEWSPAPER: once a month; the world, work nearby, politics, oddities with a small ad
-- ============================================================================
-- issues: { n = the number of the month, a = { { rubric, kind, ... } }, ad = index, done = the ad is answered, c = town }.
-- Only numbers and short keys are kept; the texts stay in the tables below
local KEEP = 6
local function monthName(n) return S.cap(T(words('months')[(n - 1) % 12 + 1])) .. ' ' .. (n - 1) // 12 end
local function monthNo(day) return (S.st.y0 + day // 336) * 12 + day % 336 // 28 + 1 end
local function paperName(t) return T(words('papers')[S.hash(S.st.seed, t.id, 13) % 6 + 1]) end

-- {title, text, from year, to year}. {a} {b} towns, {l} {k} countries, {m} mayor of {a}, {n} a number from 2 to 9
local TPL = S.data({
  { {'{l} и {k} спорят о границе','{l} and {k} argue over the border'}, {'Комиссия {n дня|дней} меряет ручей шагами. У каждой стороны свой ручей и свои шаги.','A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'} },
  { {'Подписан договор о торговле','Trade treaty signed'}, {'{l} и {k} снизили пошлины на зерно и гвозди. Министры пожали руки и перепутали портфели.','{l} and {k} cut duties on grain and nails. The ministers shook hands and swapped briefcases by mistake.'} },
  { {'Мост у города {a} открыт','Bridge at {a} opened'}, {'Строили {n года|лет}, ленту резали дважды: в первый раз ножницы оказались тупыми.','It took {n} years to build. The ribbon was cut twice: the first scissors were blunt.'} },
  { {'Наводнение на юге','Floods in the south'}, {'{k}: вода ушла, но {n деревни|деревень} остались без мельниц. Собирают одежду и посуду.','{k}: the water is gone, but {n} villages have lost their mills. Clothes and dishes are being collected.'} },
  { {'Экспедиция вернулась','Expedition returns'}, {'Учёные из города {a} искали древний храм, а нашли {n колодца|колодцев} и одного отшельника.','Scholars from {a} sought an ancient temple and found {n} wells and a hermit.'} },
  { {'Перелёт через горы','Flight over the mountains'}, {'Лётчица поднялась в городе {a} и села в городе {b}. Говорит, сверху всё помещается в ладонь.','A pilot took off at {a} and landed at {b}. She says that from above it all fits in a palm.'}, 1910, 1960 },
  { {'Радио дошло до окраин','Radio reaches the outskirts'}, {'{l}: теперь погоду узнают сразу, а не через неделю. Старики не верят ни тому ни другому.','{l}: the weather is now known at once and not a week later. The old trust neither.'}, 1922, 1950 },
  { {'Телевизор в каждом клубе','A television in every club'}, {'{l}: на первый показ в городе {a} пришли со своими стульями, подушками и бабушками.','{l}: for the first show in {a} people brought chairs, pillows and grandmothers.'}, 1950, 1970 },
  { {'Спутник над головой','A satellite overhead'}, {'Яркую точку видели над городами {a} и {b}. Астроном просит больше не звонить ему ночью.','A bright dot was seen over {a} and {b}. The astronomer asks people to stop calling at night.'}, 1957, 1985 },
  { {'Машины считают быстрее людей','Machines count faster than people'}, {'В конторе города {a} поставили компьютер. Бухгалтер обогнал его, но только до обеда.','An office in {a} installed a computer. The accountant beat it, but only until lunch.'}, 1965, 1999 },
  { {'Мир в одной сети','The world in one network'}, {'{l} подключает школы к интернету. Первым письмом ученики попросили отменить уроки.','{l} connects schools to the internet. The first message from pupils asked to cancel lessons.'}, 1995, 2100 },
  { {'Урожай без рекордов','A harvest without records'}, {'{k} собирает хлеб. Говорят «нормально», а от крестьян это высшая похвала.','{k} brings in the grain. They call it "all right", which is high praise from a farmer.'} },
  { {'Найдено старое судно','Old ship found'}, {'У берега подняли лодку, которой {n века|веков}. На дне лежал замок без ключа.','A boat {n} centuries old was raised near the shore. A lock without a key lay in it.'} },
  { {'Беженцы идут через {a}','Refugees pass through {a}'}, {'{k}: на севере неспокойно. Жители открыли школу под ночлег и варят суп по очереди.','{k}: trouble in the north. Locals opened the school as a shelter and take turns cooking soup.'} },
  { {'Лекарство проверено','A medicine is proven'}, {'Врачи города {a} лечат кашель вдвое быстрее. Аптекари просят не скупать всё сразу.','Doctors in {a} cure coughs twice as fast. Chemists ask people not to buy it all at once.'} },
  { {'Пожар на складах','Warehouse fire'}, {'Город {b}: сгорело {n амбара|амбаров} с шерстью. Людей вывели, сторож вынес кота и кассу.','{b}: {n} wool barns burned down. Everyone got out, the watchman carried the cat and the cash box.'} },
  { {'Затмение','Eclipse'}, {'{l}: на {n минуты|минут} стало темно. Петухи города {a} пропели дважды и обиделись.','{l}: dark for {n} minutes. The roosters of {a} crowed twice and took offence.'} },
  { {'Новая железная дорога','New railway'}, {'Инженеры тянут линию в сторону города {b}. Обещают за {n года|лет}, рабочие смеются.','Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'}, 1900, 1975 },
  { {'Министр ушёл в отставку','Minister resigns'}, {'{l}: причиной назвали здоровье. Здоровый румянец министра видела вся площадь.','{l}: health was given as the reason. The whole square saw how rosy the minister looked.'} },
  { {'Парламент спорил до утра','Parliament argued till dawn'}, {'Обсуждали налог на окна. Приняли {n поправки|поправок}, а сам закон потеряли.','They debated a window tax, passed {n} amendments and lost the bill itself.'} },
  { {'Мэр города {a} обещает фонтан','Mayor of {a} promises a fountain'}, {'{m} обещает его {n}-й год подряд. Трубы уже привезли, воды пока нет.','{m} has promised it for {n} years. The pipes have arrived, the water has not.'} },
  { {'Проверка в ратуше','Town hall audited'}, {'Город {a}: в казне не хватает денег и {n} стульев. {m} говорит, что стулья найдутся.','{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'} },
  { {'Школы получат деньги','Money for schools'}, {'{l}: на учебники выделили втрое больше. Учителя просят ещё и мел.','{l}: three times more for textbooks. Teachers ask for firewood as well.'} },
  { {'Спор о хлебных ценах','Row over bread prices'}, {'Одни хотят твёрдую цену, другие свободную. Пекари города {a} хотят выспаться.','Some want a fixed price, some a free one. The bakers of {a} want some sleep.'} },
  { {'Выборы без неожиданностей','Elections without surprises'}, {'Город {b}: победил тот, кто чинил дорогу. Соперник обещал чинить её дольше.','{b}: the one who mended the road won. The rival had promised to mend it for longer.'} },
  { {'Женщины в совете','Women on the council'}, {'Город {a}: впервые {n советницы|советниц}. На первом же заседании нашли пропавший бюджет бани.','{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'}, 1900, 1965 },
  { {'Новая форма полиции','New police uniform'}, {'{l}: пуговиц вдвое больше. Жулики города {b} довольны: стало слышно издалека.','{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'} },
  { {'Сокращают чиновников','Officials to be cut'}, {'Для этого создан комитет из {n} отделов. Отделы уже просят помощников.','A committee of {n} departments was set up for it. The departments already want assistants.'} },
  { {'Закон о тишине','The quiet law'}, {'Город {a}: после десяти вечера нельзя петь. Хор репетирует шёпотом.','{a}: no singing after ten at night. The choir rehearses in a whisper.'} },
  { {'Соседи обменялись послами','Ambassadors exchanged'}, {'{l} и {k} снова разговаривают. Послы уже сыграли {n партии|партий} в шашки, счёт ничейный.','{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'} },
  { {'Бунт из-за бани','Bathhouse riot'}, {'Город {b}: цену подняли вдвое. Народ пришёл мыться в ратушу, цену вернули.','{b}: the price doubled. People came to wash in the town hall and the price came back down.'} },
  { {'Памятник без имени','Nameless monument'}, {'Город {a} поставил бронзового всадника. Чей он, решит комиссия через {n месяца|месяцев}.','{a} put up a bronze horseman. A commission will decide who he is in {n} months.'} },
  { {'Козёл избран старостой','Goat elected elder'}, {'Деревня под городом {a}: козёл набрал больше голосов, чем оба соперника. Жалоб пока нет.','A village near {a}: the goat beat both rivals. No complaints so far.'} },
  { {'Часы на башне идут назад','Tower clock runs backwards'}, {'Город {a} помолодел на {n часа|часов}. Мастер требует плату за каждый.','{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'} },
  { {'Рыба с кольцом','Fish with a ring'}, {'Рыбак нашёл в щуке обручальное кольцо. Жена узнала своё, рыбаку предстоит разговор.','An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'} },
  { {'Призрак оказался сторожем','Ghost was the watchman'}, {'Город {b}: белая фигура пугала прохожих {n недели|недель}. Сторож мёрз и ходил в простыне.','{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'} },
  { {'Тыква больше телеги','Pumpkin bigger than a cart'}, {'Везли на ярмарку в город {a}, не довезли: в ней поселились ежи.','It was bound for the fair in {a} but never arrived: hedgehogs moved in.'} },
  { {'Дом передвинули ночью','House moved overnight'}, {'Город {b}: хозяин уснул на одной улице, проснулся на другой. Соседи молчат и улыбаются.','{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'} },
  { {'Попугай дал показания','Parrot testifies'}, {'Суд города {a} выслушал птицу. Она назвала вора, судью и {n неприличных слова|неприличных слов}.','The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'} },
  { {'Самая длинная свадьба','The longest wedding'}, {'Гуляли {n дня|дней}. Жених из города {b} помнит только первый.','It lasted {n} days. The groom from {b} remembers only the first.'} },
  { {'Огни над полем','Lights over the field'}, {'Пастух видел {n огня|огней}, которые стояли на месте. Трава там примята, овцы задумчивы.','A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'} },
  { {'Письмо шло сорок лет','Letter took forty years'}, {'Город {a}: почтальон вручил признание в любви. Адресат просит передать ответ: «Да».','{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'} },
  { {'Украли крыльцо','Porch stolen'}, {'Город {b}: хозяин вышел утром за газетой и упал. Ищут крыльцо о трёх ступенях.','{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'} },
  { {'Кот получает жалованье','Cat on the payroll'}, {'Мельница города {a} записала кота в штат. За месяц {n дюжины|дюжин} мышей и ни одного опоздания.','A mill in {a} hired a cat. {n} dozen mice in a month and never late.'} },
  { {'Спор о самом старом жителе','Who is the oldest?'}, {'Двое стариков города {b} прибавляют себе по году в неделю. Сейчас обоим за сто двадцать.','Two old men of {b} add a year each week. Both are now over a hundred and twenty.'} },
  { {'Дождь из лягушек','A rain of frogs'}, {'Шёл {n минуты|минут}. Профессор объяснил всё ветром, аптекарь собрал лягушек в банку.','It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'} },
  { {'Съел сапог на спор','Ate a boot on a bet'}, {'Житель города {a} справился за {n часа|часов}. Второй сапог отдаёт даром.','A man from {a} did it in {n} hours. He gives the other boot away.'} },
  { {'Говорящий колодец','The talking well'}, {'Колодец отвечал на вопросы {n дня|дней}, пока из него не вынули мальчика с ведром.','The well answered questions for {n} days, until a boy with a bucket was taken out of it.'} },
  { {'Вор вернул кошелёк','Thief returns purse'}, {'В записке сказано: «Стыдно стало, там одни долги». Хозяин тронут.','The note said: "I felt ashamed, there are only debts in it." The owner is touched.'} },
  { {'Холодильник на балконе','Fridge on the balcony'}, {'Город {b}: голуби научились его открывать. Пропало {n котлеты|котлет}.','{b}: the pigeons learned to open it. {n} cutlets are missing.'}, 1955, 2100 },
  { {'Гороскоп: месяц перемен','Horoscope: a month of change'}, {'Звёзды советуют не спорить с начальством, не брать в долг и доесть суп.','The stars say: do not argue with the boss, do not borrow, finish your soup.'} },
  { {'Гороскоп: ждите гостей','Horoscope: expect guests'}, {'Возможна дорога, возможны деньги. Если не придёт ни то ни другое, ложитесь раньше.','A journey is possible, so is money. If neither comes, go to bed early.'} },
})
-- the deck holds the world (18), politics (14) and oddities (20) one after another; the few that belong to their years
local OFF, CNT = { 0, 0, 18, 32 }, { 18, 0, 14, 20 }
local SPAN = { [6] = 19101960, [7] = 19221950, [8] = 19501970, [9] = 19571985, [10] = 19651999, [11] = 19952100, [18] = 19001975, [26] = 19001965, [50] = 19552100 }

-- Small ads: one per issue, can be answered once. {text, button, minutes, energy, effect, lucky text, unlucky text}
local ADS = S.data({
  { {'Нужны руки разгрузить фургон с мукой. Плата сразу.','Hands wanted to unload flour. Paid at once.'}, {'Помочь: 2 ч, 14 сил, $5','Help: 2 h, 14 energy, $5'}, 120, 14, { cash = 5, from = 'biz' } },
  { {'Пропала рыжая собака. Отзывается на колбасу. Нашедшему награда.','Lost: a ginger dog. Answers to sausage. Reward.'}, {'Искать: 3 ч, 10 сил','Search: 3 h, 10 energy'}, 180, 10, { cash = 4, stress = -4 }, {'Собака сама вас нашла. Хозяйка плакала и совала деньги.','The dog found you. The owner wept and pressed money on you.'}, {'Собаку не нашли, зато обошли весь город.','No dog, but you walked the whole town.'} },
  { {'Учитель на пенсии ищет, кому рассказать про механику. Даром, с чаем.','A retired teacher seeks someone to tell about mechanics. Free, with tea.'}, {'Послушать: 2 ч, 6 сил','Listen: 2 h, 6 energy'}, 120, 6, { craft = { 6, 4 }, satiety = 4 } },
  { {'Отдам тёплую еду за наколотые дрова. Старушка, первый этаж.','Hot food for firewood. Old lady, ground floor.'}, {'Нарубить: 2 ч, 12 сил','Chop: 2 h, 12 energy'}, 120, 12, { satiety = 25, trust = 2 } },
  { {'Любительский театр ищет дерево. Роль без слов.','Amateur theatre needs a tree. No lines.'}, {'Сыграть дерево: 3 ч, 8 сил','Play the tree: 3 h, 8 energy'}, 180, 8, { stress = -14, trust = 3 } },
  { {'Редакции нужен человек переписать список жильцов. Почерк важен.','The editors need a list of tenants copied. Handwriting matters.'}, {'Переписать: 3 ч, 8 сил, $4','Copy: 3 h, 8 energy, $4'}, 180, 8, { cash = 4, from = 'biz', craft = { 15, 3 } } },
  { {'Продаю чудо-воду от всех болезней. Почти не мутная.','Miracle water against all ills. Hardly cloudy.'}, {'Купить за $2','Buy for $2'}, 30, 0, { cash = -2, health = 4 }, {'Вкус как у чая с гвоздём, но стало легче.','Tastes like tea with a nail, but you feel better.'}, {'Обычная вода. Продавца уже нет.','Plain water. The seller is gone.'} },
  { {'Ищу партнёра в шашки. Предыдущий сдался.','Draughts partner wanted. The last one gave up.'}, {'Сыграть: 2 ч, 3 силы','Play: 2 h, 3 energy'}, 120, 3, { stress = -10, trust = 2 } },
})
local DONE = {'Сделано.','Done.'}

-- The latest issue that has reached this town: the office prints it, the post brings it later, a village waits longest.
-- nil where neither stands
local function currentNo(t)
  local d = S.st.day
  local n = monthNo(d)
  if Town.has(t, 'ads') then return n end
  if Town.has(t, 'mail') then return d % 28 >= (Town.pop(t) < 150 and 4 or 1) and n or n - 1 end
end
local function issue(n) for _, it in ipairs(state().iss) do if it.n == n then return it end end end
local function mayorOf(t)
  if S.Civic and S.Civic.mayor then return S.Civic.mayor(t) end
  local r = S.hash(S.st.seed, t.id, 77)
  return P.name({ f = false, n = r % 12 + 1, s = r // 12 % 16 + 1 })
end

-- The pool is walked in order from a place that depends on the world, so nothing repeats until it is used up
local function pick(rub, n, count, out)
  local ok, off = {}, OFF[rub]
  local y = (n - 1) // 12
  for i = 1, CNT[rub] do
    local span = SPAN[off + i]
    if not span or y >= span // 10000 and y <= span % 10000 then ok[#ok + 1] = i end
  end
  local seed, nt = S.st.seed, #S.st.towns
  for j = 1, count do
    local i = ok[(S.hash(seed, rub * 91, 17) % #ok + n * 3 + j) % #ok + 1]
    local a = S.hash(seed, n * 11 + rub * 5 + j, 3) % nt + 1
    local b = S.hash(seed, n * 13 + rub * 7 + j, 9) % nt + 1
    if b == a then b = b % nt + 1 end
    out[#out + 1] = { rub, 'T', i, a, b, 2 + S.hash(seed, n * 5 + j, rub) % 8 }
  end
end
local function compose(n, t)
  local st, pr, h = S.st, state(), hero()
  local a = {}
  -- 1. what really happens in the world of the game, what is coming, and the news of the wide world
  local cnt = 0
  for _, ev in ipairs(pr.ev) do
    if cnt < 2 then a[#a + 1] = { 1, 'E', ev.k, ev.town, ev.left, ev.nat }; cnt = cnt + 1 end
  end
  local pl = pr.plan
  if pl and pl.day > st.day and cnt < 2 then a[#a + 1] = { 1, 'F', pl.k, pl.town }; cnt = cnt + 1 end
  local yn = yearNews((n - 1) // 12)
  if yn and cnt < 3 then a[#a + 1] = { 1, 'Y', yn }; cnt = cnt + 1 end
  pick(1, n, 3 - cnt, a)
  -- 2. politics: the hero when the town talks of him, otherwise the mayor
  local f = h.fame and h.fame[t.id] or 0
  if f >= 40 then a[#a + 1] = { 3, 'H', t.id, f } else
    -- how the town thinks of its hall, 15..88: by what stands shut, by the treasury and by the work there is
    local c = Town.scan(t)
    local w, _, j = Town.labour(t)
    a[#a + 1] = { 3, 'M', t.id, clamp(58 - (c.shut * 2 + c.ruins * 3) * 40 // max(1, #t.plots) + (t.gov > 0 and 6 or -10) + (j >= w and 6 or -6), 15, 88) }
  end
  pick(3, n, 2, a)
  pick(4, n, 2, a)
  -- 3. did you know: every fourth month something that is true of this very map
  if n % 4 == 0 then a[#a + 1] = { 4, 'G', S.hash(st.seed, n, 5) % 4 + 1, 0, 0 }
  else a[#a + 1] = { 4, 'K', (n * 17 + st.seed % 1000) % FACT.n + 1 } end
  return a
end
-- Posts are looked up only for a paper that has been bought: the towns one road away
local function addJobs(a, t)
  local st = S.st
  local bad
  -- the same leads as the work page's (Hero.leads); the ninth field is the way in minutes (old issues keep km in the eighth)
  for _, e in ipairs(Hero.leads(t, 5)) do
    local q, best = st.towns[e.id], e.best
    a[#a + 1] = { 2, 'J', e.id, Town.kindOf(q.plots[best.plot]), best.tier, S.Work.weekPay(st.hero,{town=q.id,plot=best.plot,tier=best.tier}), e.n, 0, e.mins, best.plot }
  end
  for _, r in ipairs(W.roadsOf(t.id)) do
    local id = r[1] == t.id and r[2] or r[1]
    local q = st.towns[id]
    local w, _, j = Town.labour(q)
    if not bad and w - j > w // 10 then bad = id end
  end
  if bad then a[#a + 1] = { 2, 'D', bad } end
  local uni, path = W.nearest(t.id, 'study3')
  if uni and not Town.has(t, 'study3') then a[#a + 1] = { 2, 'U', uni, path.mins } end
  -- the facts of the map are counted now, once
  for _, e in ipairs(a) do
    if e[2] == 'G' then
      local big, small, all = 1, 1, 0
      for id, q in ipairs(st.towns) do
        local p = Town.pop(q)
        all = all + p
        if p > Town.pop(st.towns[big]) then big = id end
        if p < Town.pop(st.towns[small]) then small = id end
      end
      if e[3] == 1 then e[4], e[5] = big, Town.pop(st.towns[big])
      elseif e[3] == 2 then e[4], e[5] = small, Town.pop(st.towns[small])
      elseif e[3] == 3 then e[5] = all end
    end
  end
end
-- The issue is bought at the office that prints it or at the post: one action for each of the two doors
for id, tag in ('issue ads issue2 mail'):gmatch('(%w+) (%a+)') do
  local a = { id = id, cat = 'press', tag = tag, mins = 10, cost = RATE, tire = 0, from = 0, to = S.DAY + 1,
    name = tag == 'ads' and {'Купить свежий номер газеты','Buy the new issue of the paper'} or {'Купить газету на почте','Buy the paper at the post office'},
    test = function(h, t)
      local n = currentNo(t)
      if not n then return L('Сюда газеты не доходят.', 'No papers reach this place.') end
      if issue(n) then
        if n < monthNo(S.st.day) then return L('Свежий номер ещё не привезли.', 'The new issue has not come yet.') end
        return L('Этот номер у вас уже есть.', 'You have this issue already.')
      end
    end,
    run = function(h, t)
      local pr, n = state(), currentNo(t)
      local it = { n = n, a = compose(n, t), ad = (S.hash(S.st.seed, 7, 3) % ADS.n + n) % ADS.n + 1, c = t.id }
      addJobs(it.a, t)
      for _,r in ipairs(S.st.reports or {}) do
        if monthNo(r.day)+1==n then table.insert(it.a,1,{1,'local',r}) end
      end
      pr.iss[#pr.iss + 1] = it
      table.sort(pr.iss, function(x, y) return x.n < y.n end)
      while #pr.iss > KEEP do table.remove(pr.iss, 1) end
      Press.view = n
      h.paper = S.st.day // 7           -- the notices come with it: "Work" lists the posts elsewhere
      return L('Свежий номер у вас. Читайте: «Дела», раздел «Газета».', 'The new issue is yours. Read it under Affairs, "Newspaper".')
    end }
  A.list[#A.list + 1] = a; A.by[id] = a
end

-- One article as title, text, town to travel to
local function article(e)
  local st = S.st
  local function nm(id) local t = st.towns[id or 0]; return t and Town.name(t) or '?' end
  local kind = e[2]
  if kind=='local' then
    local r=e[3]
    return S.Legacy.article(r)
  elseif kind == 'T' then
    local it = e[3] <= CNT[e[1]] and TPL:get(OFF[e[1]] + e[3])
    if not it then return '?', '' end
    local ta, tb = st.towns[e[4]], st.towns[e[5]]
    -- the country is that of the first town; the other country is that of the second town when it lies abroad
    local na, nb = ta and S.W.natOf(ta) or ownNat(), tb and S.W.natOf(tb)
    local rep = { a = nm(e[4]), b = nm(e[5]), m = ta and mayorOf(ta) or '?', n = tostring(e[6]), l = T(natPair(na)),
      k = T(nb and nb ~= na and (S.st.nn or 1) > 1 and natPair(nb) or LAND(e[4] + e[6], na)) }
    -- {n дня|дней}: the number with the word in the right case, 2..4 or more
    local text = T(it[2]):gsub('{n ([^|}]*)|([^}]*)}', function(few, many) return e[6] .. ' ' .. (e[6] < 5 and few or many) end)
    return (T(it[1]):gsub('{(%a)}', rep)), (text:gsub('{(%a)}', rep))
  elseif kind == 'E' or kind == 'F' then
    local k = KINDS:get(e[3])
    if not k then return '?', '' end
    local town = (e[4] or 0) > 0 and e[4] or nil
    local where = town and nm(town) or T(natPair(e[6] or ownNat()))
    if kind == 'E' then return T(k.t) .. ' · ' .. where, T(k.e) .. S.F(L(' Продлится недель: {1}.', ' Weeks to go: {1}.'), e[5]), town end
    return L('Ждут: ', 'Expected: ') .. T(k.t) .. ' · ' .. where, L('Наш человек на месте уверен: начнётся в ближайшие недели. ', 'Our man on the spot is sure it starts within weeks. ') .. T(k.e), town
  elseif kind == 'Y' then
    local y = YEAR:get(e[3])
    return L('Из большого мира', 'From the wide world'), y and T(y[2]) or ''
  elseif kind == 'J' then
    local k = K.list[e[4]]
    local title=e[10] and k and S.Work.postName(k.id,e[10],e[5],S.year()) or S.T(K.tier[e[5]].name)
    return nm(e[3]) .. ' · ' .. S.money(e[6]) .. L(' в нед.', ' a week'),
      (e[9] and S.F(L('{1}, {2}. Всего мест: {3}, дорога {4}.', '{1}, {2}. Openings: {3}, {4} away.'), k and S.T(k.name) or '?', title, e[7], S.span(e[9]))
        or S.F(L('{1}, {2}. Всего мест: {3}, до города около {4} км.', '{1}, {2}. Openings: {3}, about {4} km away.'), k and S.T(k.name) or '?', title, e[7], e[8])), e[3]
  elseif kind == 'D' then
    return nm(e[3]) .. L(' теряет работу', ' is losing jobs'), L('Цеха стоят, жалованье урезали. За работой туда лучше не ехать.', 'Workshops are idle and pay is down. Do not go there for work.')
  elseif kind == 'U' then
    return L('Университет ждёт', 'The university is waiting'), S.F(L('Ближайший университет: {1}, дорога {2}.', 'The nearest university: {1}, {2} away.'), nm(e[3]), S.span(e[4])), e[3]
  elseif kind == 'M' then
    local t = st.towns[e[3]]
    local s = e[4]
    return L('Мэр: ', 'Mayor: ') .. (t and mayorOf(t) or '?'), nm(e[3]) .. L(': довольны примерно ', ': about ') .. clamp((s + 5) // 10, 1, 9) .. L(' из 10. ', ' in 10 are satisfied. ')
      .. (s >= 60 and L('Сместить его будет трудно.', 'Hard to unseat.') or s >= 45 and L('На выборах возможен спор.', 'An election could go either way.') or L('Горожане ждут, кто бросит вызов.', 'People are waiting for a challenger.'))
  elseif kind == 'H' then
    return L('Человек, о котором говорят', 'The person everyone talks about'), Hero.name() .. L(' всё чаще на устах. ', ' is on everyone\'s lips. ') .. nm(e[3]) .. L(': гадают, не пойдёт ли этот человек в мэры.', ': will this be the next candidate for mayor?')
  elseif kind == 'K' then
    return L('А знаете ли вы?', 'Did you know?'), T(FACT:get(e[3]) or FACT:get(1))
  elseif kind == 'G' then
    local q = e[3]
    local s
    if q == 1 and e[4] > 0 then s = S.F(L('Самое большое место на карте: {1}, {2} жителей.', 'The largest place on the map: {1}, {2} people.'), nm(e[4]), e[5])
    elseif q == 2 and e[4] > 0 then s = S.F(L('{1}: здесь живут всего {2} человек, и все знают, чья это собака.', '{1}: only {2} people live here, and everyone knows whose dog that is.'), nm(e[4]), e[5])
    elseif q == 3 and e[5] > 0 then s = S.F(L('Во всём этом краю живут {1} человек. Вы один из них.', 'This whole land holds {1} people. You are one of them.'), e[5])
    else s = L('Старики говорят: самые верные приметы пишут в газетах, но на следующий день.', 'Old people say the surest omens are printed in the papers, but a day later.') end
    return L('А знаете ли вы?', 'Did you know?'), s
  end
  return '?', ''
end

-- ============================================================================
-- SMALL HAPPENINGS: about once a week something is written in the diary
-- ============================================================================
-- {needed tags, text, effects}. Tags come from the hero's life; {f} closest friend, {c} town, {w} workplace
local DAILY = S.data({
  { 'town', {'На мостовой блеснула монета. Никто не обернулся.','A coin shone on the pavement. Nobody turned round.'}, { cash = 1 } },
  { 'town', {'Порвался карман, мелочь осталась где-то на улице.','A pocket tore and the change stayed somewhere in the street.'}, { cash = -2 } },
  { 'town', {'Соседка вынесла тарелку пирожков: испекла лишние.','A neighbour brought a plate of pies: she had baked too many.'}, { satiety = 14, stress = -3 } },
  { 'town', {'Всю ночь во дворе выли коты. Утром у всех одинаковые лица.','Cats howled all night. In the morning everyone had the same face.'}, { energy = -8 } },
  { 'town', {'Старик на лавке час рассказывал, как плавал юнгой. Не хотелось уходить.','An old man on a bench told of his days as a ship\'s boy. Hard to leave.'}, { stress = -8 } },
  { 'town', {'Приняли за другого и крепко обняли. Было неловко и приятно.','Mistaken for someone else and hugged hard. Awkward and nice.'}, { stress = -5 } },
  { 'town', {'В очереди обругали ни за что. Весь день придумывался ответ.','Scolded in a queue for nothing. The right reply took all day to find.'}, { stress = 7 } },
  { 'town', {'Подвернулась работа на час: перенести чужой шкаф.','An hour\'s work turned up: moving someone\'s wardrobe.'}, { cash = 3, energy = -7 } },
  { 'town', {'Бродячий пёс проводил до дверей и ушёл, будто выполнил задание.','A stray dog walked you to the door and left, as if on duty.'}, { stress = -6 } },
  { 'town', {'На рынке попробовали сыр, потом ещё сыр. Купить забыли.','Tasted the cheese at the market, then more cheese. Forgot to buy.'}, { satiety = 8 } },
  { 'town', {'Уличный музыкант сыграл ту самую песню. Пришлось дать монету.','A street musician played that very song. He earned a coin.'}, { cash = -1, stress = -10 } },
  { 'town', {'Несвежая котлета. Подробностей дневник не выдержит.','A bad cutlet. The diary would not survive the details.'}, { health = -4, satiety = -12 } },
  { 'town', {'Гадалка обещала дорогу и деньги. Деньги взяла сразу.','A fortune teller promised a journey and money. She took the money at once.'}, { cash = -1, stress = -3 } },
  { 'city', {'В толпе вытащили бумажник. Хорошо, что полупустой.','A wallet was lifted in the crowd. Luckily half empty.'}, { cash = -4, stress = 6 } },
  { 'city', {'Заблудились в переулках и нашли крошечный сад с фонтаном.','Got lost in the lanes and found a tiny garden with a fountain.'}, { stress = -9, energy = -4 } },
  { 'city', {'Раздавали пробный номер журнала и суп. Журнал так себе.','They gave out a trial magazine and soup. The magazine was so-so.'}, { satiety = 10 } },
  { 'small', {'Город {c}: корова заняла дорогу. Движение встало до вечера.','{c}: a cow took the road. Traffic stopped till evening.'}, { stress = -4 } },
  { 'small', {'Позвали копать картошку. Заплатили картошкой.','Asked to dig potatoes. Paid in potatoes.'}, { energy = -9, rations = 1 } },
  { 'small', {'Звёзд над крышами столько, что забыли лечь вовремя.','So many stars over the roofs that bedtime was forgotten.'}, { stress = -9, energy = -5 } },
  { 'job', {'{w}: начальник вдруг похвалил при всех. Уши горели до обеда.','{w}: sudden praise from the boss in front of everyone. Ears burned till lunch.'}, { stress = -8 } },
  { 'job', {'{w}: кто-то съел ваш обед и оставил записку «спасибо».','{w}: someone ate your lunch and left a note saying "thanks".'}, { satiety = -10, stress = 3 } },
  { 'job', {'{w}: помогли новенькому, он отдал долг пирогом.','{w}: you helped a newcomer, who repaid you with a pie.'}, { satiety = 9, energy = -3 } },
  { 'job', {'{w}: сломанный инструмент вычли из общей копилки.','{w}: a broken tool was paid for from the common box.'}, { cash = -2 } },
  { 'job', {'{w}: весь день смеялись над одной шуткой. Утром она уже не смешная.','{w}: laughed all day at one joke. By morning it was no longer funny.'}, { stress = -7 } },
  { 'street', {'Ночной сторож пустил погреться и налил чаю.','A night watchman let you in to warm up and poured some tea.'}, { health = 2, energy = 10 } },
  { 'street', {'Прохожий молча оставил рядом свёрток с хлебом.','A passer-by quietly left a parcel of bread.'}, { rations = 1 } },
  { 'street', {'Под утро прошёл ливень. Сухих вещей не осталось.','A downpour before dawn. Nothing is dry.'}, { health = -4, stress = 5 } },
  { 'home', {'Под половицей нашлась жестянка с монетами и чьим-то зубом.','A tin under the floorboard held coins and somebody\'s tooth.'}, { cash = 4 } },
  { 'home', {'Протекла крыша. Капало точно в кастрюлю, и это успокаивало.','The roof leaked straight into a pot. It was oddly calming.'}, { cash = -2, stress = -2 } },
  { 'home', {'Перестановка: кровать теперь у окна. Спится лучше.','Furniture moved: the bed is by the window now. Sleep is better.'}, { energy = 9 } },
  { 'friend', {'{f} заходит без повода. Просидели до темноты.','{f} drops in for no reason. You sat till dark.'}, { stress = -9, trust = 3 } },
  { 'friend', {'{f} и вы поспорили из-за ерунды. К вечеру оба правы.','You and {f} argued over nothing. By evening both were right.'}, { stress = 5, trust = -3 } },
  { 'friend', {'{f} приносит банку варенья: «Девать некуда».','{f} brings a jar of jam: "Nowhere to put it."'}, { satiety = 8, trust = 2 } },
  { 'friend ill', {'{f} узнаёт о болезни и оставляет у двери лекарство.','{f} hears you are ill and leaves medicine at the door.'}, { meds = 1 } },
  { 'firm', {'Первый покупатель за утро купил не глядя и ушёл, насвистывая.','The first customer bought without looking and left whistling.'}, { cash = 3, stress = -4 } },
  { 'firm', {'Кто-то написал на вывеске ещё одну букву. Смысл сильно изменился.','Someone added a letter to your sign. The meaning changed a lot.'}, { stress = 4 } },
  { 'mayor', {'Просители заняли крыльцо с рассвета. Один пришёл просто поздороваться.','Petitioners filled the porch from dawn. One came just to say hello.'}, { energy = -5, stress = 2 } },
  { 'poor', {'Булочник посмотрел на пустой кошелёк и завернул вчерашний хлеб.','The baker looked at the empty purse and wrapped up yesterday\'s bread.'}, { satiety = 15 } },
  { 'rich', {'Объявился дальний родственник. Очень дальний и очень в долгах.','A distant relative appeared. Very distant and deep in debt.'}, { cash = -6, stress = 3 } },
  { 'rich', {'Портной узнал в лицо и открыл дверь первым. Приятная мелочь.','The tailor knew your face and opened the door. A pleasant trifle.'}, { stress = -5 } },
  { 'winter old', {'Мороз нарисовал на стекле целый лес. Жалко было топить.','Frost drew a whole forest on the glass. A pity to light the stove.'}, { stress = -5 } },
  { 'winter town', {'Поскользнулись на углу. Прохожие оценили на восемь из десяти.','Slipped at the corner. Passers-by gave it eight out of ten.'}, { health = -3 } },
  { 'spring town', {'Лёд пошёл, весь город стоял на берегу и молчал.','The ice broke and the whole town stood silent on the bank.'}, { stress = -8 } },
  { 'summer', {'Купались до темноты. Одежду унесла коза, потом вернула.','Swam till dark. A goat took the clothes and later returned them.'}, { stress = -10, energy = -4 } },
  { 'autumn', {'Набрали грибов. Все съедобные, проверено.','Gathered mushrooms. All edible, as tested.'}, { satiety = 12 } },
  { 'road', {'Попутчик делил хлеб и молчал. Лучший собеседник за год.','A fellow traveller shared bread and silence. The best talk of the year.'}, { satiety = 12, stress = -4 } },
  { 'road', {'Стёрли ногу до крови. Дальше шли по-утиному.','A foot rubbed raw. The rest was walked like a duck.'}, { health = -2, energy = -6 } },
  { 'road', {'У дороги стоял дуб с вырезанными именами. Добавили своё.','An oak by the road was carved with names. Yours is there now.'}, { stress = -6 } },
  { 'prison', {'Сосед по камере вылепил из хлеба шахматы. Проиграли ферзя мышам.','A cellmate made chessmen of bread. The queen was lost to the mice.'}, { stress = -6 } },
  { 'prison', {'На прогулке над стеной показался воздушный змей. Его обсуждали до отбоя.','A kite rose above the wall at exercise time. It was discussed until lights out.'}, { stress = -4 } },
  { 'prison', {'В каше нашлась пуговица. Владельца искали всем блоком.','A button turned up in the porridge. The whole block looked for its owner.'}, { satiety = -5, stress = -2 } },
  { 'prison', {'Отключили воду. Мылись дождём, по очереди, у окна.','The water was cut off. Everyone washed with rain, in turn, at the window.'}, { health = -2 } },
  { 'prison', {'Сосед храпел так, что ему подарили угол подальше.','A cellmate snored so loudly he was given a far corner as a present.'}, { energy = -8 } },
  { 'prison', {'На стене нашлись зарубки прежнего жильца. Он сбился со счёта на сороковой.','The notches of a former tenant were on the wall. He lost count at forty.'}, { stress = 4 } },
  { 'prison', {'Повар пересолил суп и извинился. Такого здесь не помнят.','The cook oversalted the soup and apologised. Nobody here remembers such a thing.'}, { stress = -5 } },
  { 'prison', {'Воробей залетел в цех и отработал полсмены.','A sparrow flew into the workshop and did half a shift.'}, { stress = -7 } },
  { 'modern home', {'В доме отключили горячую воду. Чайник работал сверхурочно.','The hot water was cut off in the house. The kettle worked overtime.'}, { stress = 4 } },
  { 'modern home', {'Лифт застрял между третьим и четвёртым. Познакомились все пятеро.','The lift stuck between the third and fourth floors. All five got acquainted.'}, { stress = -2, energy = -4 } },
  { 'modern home', {'Холодильник всю ночь гудел что-то похожее на гимн.','The fridge hummed something like an anthem all night.'}, { energy = -5 } },
  { 'modern home', {'Соседи сверху купили пианино. Гаммы начались в семь.','The neighbours upstairs bought a piano. Scales began at seven.'}, { stress = 6 } },
  { 'modern home winter', {'Батареи грели так, что окно держали открытым в мороз.','The radiators were so hot that the window stayed open in the frost.'}, { stress = -4 } },
  { 'modern town', {'Автобус ушёл из-под носа. Следующий пришёл пустым и тёплым.','The bus left right under your nose. The next one came empty and warm.'}, { stress = -2 } },
  { 'modern city', {'В кино порвалась плёнка. Конец фильма зал досочинил вслух.','The film tore at the cinema. The audience made up the ending aloud.'}, { stress = -9 } },
  { 'modern city', {'Светофор мигал жёлтым весь день. Водители впервые здоровались.','The traffic light blinked yellow all day. Drivers greeted each other for once.'}, { stress = -3 } },
  { 'tv home', {'Весь подъезд смотрел матч у одного телевизора. Кричали дружно.','The whole block watched the match on one TV. They shouted in unison.'}, { stress = -8, energy = -3 } },
  { 'tv home', {'Мастер чинил телевизор и задержался на два фильма.','The repairman came for the TV and stayed for two films.'}, { cash = -2, stress = -6 } },
  { 'net town', {'Компьютер в конторе завис. Полчаса все разговаривали.','The office computer froze. For half an hour everyone talked.'}, { stress = -5 } },
  { 'net home', {'Пришло письмо от принца с просьбой о переводе. Отвечать не стали.','An e-mail came from a prince asking for a transfer. It went unanswered.'}, { stress = -3 } },
  { 'old home', {'Печь дымила, пока не прогнали голубя из трубы.','The stove smoked until a pigeon was chased out of the chimney.'}, { stress = 3 } },
  { 'old town', {'Лошадь молочника сама знала все адреса. Молочник спал.','The milkman\'s horse knew every address. The milkman slept.'}, { stress = -5 } },
  { 'prison', {'Пришло письмо без подписи: «Держись».','An unsigned letter came: "Hold on."'}, { stress = -9 } },
  { 'prison', {'За стеной всю ночь пели. Охрана подпевала.','They sang behind the wall all night. The guards joined in.'}, { energy = -4, stress = -4 } },
})
-- what each line of the deck needs, in its order: the tags of the old table, cN when it takes N old dollars, tire when it takes strength
local NEED = 'town;town c2;town;town tire;town;town;town;town tire;town;town;town c1;town;town c1;city c4;city tire;city;small;small tire;small tire;job;job;'
  .. 'job tire;job c2;job;street;street;street;home;home c2;home;friend;friend;friend;friend ill;firm;firm;mayor tire;poor;rich c6;rich;winter old;'
  .. 'winter town;spring town;summer tire;autumn;road;road tire;road;prison;prison;prison;prison;prison tire;prison;prison;prison;modern home;'
  .. 'modern home tire;modern home tire;modern home;modern home winter;modern town;modern city;modern city;tv home tire;tv home c2;net town;net home;'
  .. 'old home;old town;prison;prison tire;'
Press.DAILY, Press.ADS = DAILY, ADS
local WORK = {'Работа','Work'}
-- what the hero's life is like tonight; where: how the night was spent
local function lifeTags(h, t, where, pr)
  local s = { tire = not (h.ill and h.ill.sev >= 2) }                -- in bed nothing takes strength
  for n = 1, 6 do if h.cash >= n * RATE then s['c' .. n] = true end end
  if h.jail or h.prison then s.prison = true; return s end
  local m = S.month()
  s[(m == 12 or m <= 2) and 'winter' or m <= 5 and 'spring' or m <= 8 and 'summer' or 'autumn'] = true
  if pr.town and pr.town ~= t.id then s.road = true; return s end   -- a day spent on the road
  s.town = true
  local y, pop = S.year(), Town.pop(t)
  if y >= 1975 or y >= 1955 and Town.count(t, 'block') > 0 then s.modern = true elseif pop < 1500 and y < 1985 then s.old = true end
  if y >= 1958 and (s.modern or y >= 1975) then s.tv = true end
  if y >= 1996 then s.net = true end
  s[pop >= 1500 and 'city' or 'small'] = true
  if h.job and h.job.town == t.id and S.weekday() <= 5 then s.job = true end
  if where == 'home' then s.home = true elseif where == 'street' then s.street = true end
  local f = friendHere(t.id)
  if f and f.rel >= 35 then s.friend = true end
  if h.ill then s.ill = true end
  for i = 1, #t.plots do
    local p = t.plots[i]
    if p >> 16 & 3 == 2 and p & 63 > 0 and K.list[p & 63].cap == 0 then s.firm = true; break end
  end
  if h.mayor == t.id then s.mayor = true end
  if h.cash < 5 * RATE then s.poor = true elseif h.cash >= 400 * RATE then s.rich = true end
  return s
end
function Press.happen(where, forced)
  local pr, h, t = state(), hero(), Hero.town()
  local tags = lifeTags(h, t, where, pr)
  local i = forced
  if not i then
    local fit, k = {}, 0
    for need in NEED:gmatch('([^;]*);') do
      k = k + 1
      local ok, own = true, false
      for w in need:gmatch('%w+') do
        if not tags[w] then ok = false end
        if w ~= 'town' and w ~= 'tire' and not w:find('^c%d') then own = true end
      end
      for _, r in ipairs(pr.recent) do if r == k then ok = false end end
      if ok then
        fit[#fit + 1] = k
        -- what belongs to this very life is twice as likely as what may happen to anyone
        if own then fit[#fit + 1] = k end
      end
    end
    if #fit == 0 then return end
    i = fit[dice(#fit)]
  end
  local d = DAILY:get(i)
  if not d then return end
  pr.recent[#pr.recent + 1] = i
  if #pr.recent > 16 then table.remove(pr.recent, 1) end
  local f, j = friendHere(t.id), h.job
  local jk = j and Town.at(S.st.towns[j.town], j.plot)
  local x = { c = { Town.pair(t) }, f = f and { P.pairs(f) } or { {'Знакомый','A friend'} }, w = { jk and jk.name or WORK } }
  return tell('case', h.town, { d[2] }, applyFx(d[3], t), x)
end

local function night(where)
  local st, h = S.st, hero()
  if not h or h.dead then return end
  local pr = state()
  local n = monthNo(st.day)
  if n ~= pr.mon then
    pr.mon = n
    -- every other month the paper knows of something before it happens
    if not pr.plan and dice(2) == 1 then
      local kinds = { 'fair', 'building', 'fair', 'flood', 'epidemic' }
      local id = dice(3) > 1 and h.town or dice(#st.towns)
      local kind = kinds[dice(#kinds)]
      if kind == 'flood' and W.around(st.towns[id], 'w') == 0 then kind = 'fair' end
      pr.plan = { k = kind, town = id, day = st.day + 12 + dice(14) }
    end
  end
  -- the wide world goes on beyond the map
  local y = S.year()
  if not pr.y then pr.y = y
  elseif pr.y ~= y and S.month() >= 3 then
    pr.y = y
    local i = yearNews(y)
    if i then Press.note('world', YEAR:get(i)[2], 0) end
  end
  -- an epidemic or dirty water: more nights end in illness
  if pr.ev[1] and not h.ill then
    local odds = 0
    for _, ev in ipairs(pr.ev) do
      if ILL[ev.k] and hits(ev, h.town) then odds = odds + (ev.guard and ILL[ev.k] // 2 or ILL[ev.k]) end
    end
    if odds > 0 then
      if h.food < 30 then odds = odds * 2 end
      if h.clean < 20 then odds = odds * 2 end
      odds = odds * (8 - Hero.q(6)) // 8
      if dice(1000) <= odds then
        fallIll(h)
        Press.note('body', {'Вы заболели: зараза ходит по городу. Лежите дома или сходите к врачу.', 'You have fallen ill: it is going round the town. Stay in bed or see a doctor.'}, h.town)
      end
    end
  end
  -- on strike: the week is not paid
  local j = h.job
  if j and j.out then if st.day < j.out then j.due = 0 else j.out = nil end end
  pr.gap = pr.gap - 1
  if pr.gap <= 0 and dice(4) == 1 then pr.gap = 3; Press.happen(where) end
  pr.town = h.town
end
S.on('night', night)
S.on('week', function()
  local h = S.st and hero()
  if not h or h.dead then return end
  weekEvents()
  -- whoever holds the month's issue has its notices every week: "Work" lists the posts elsewhere
  local iss = state().iss
  if iss[1] and iss[#iss].n >= monthNo(S.st.day) - 1 then h.paper = S.st.day // 7 end
end)
-- the weekly sheet of notices of the first build is a part of the monthly issue now: one paper, not two
if A.by.paper then
  for n = #A.list, 1, -1 do if A.list[n].id == 'paper' then table.remove(A.list, n) end end
  A.by.paper = nil
end

-- ============================================================================
-- SCREENS
-- ============================================================================
local tabRow = U.tabs -- the one row of tabs (60_ui)
-- a heading in bold of the size of the text
local function head(s)
  local lines = U.wrap(s, 20, 446)
  return { 'img', #lines * 26 + 2, function(g, x, y) for i, l in ipairs(lines) do U.bold(x, y + (i - 1) * 26, l, 20) end end }
end
local function rule() return { 'img', 14, function(g, x, y, w) g:line(x - 2, y + 6, x + w + 2, y + 6) end } end

-- The diary ---------------------------------------------------------------------------------------------------
local jtab, jmon = 1, nil
U.journalTabs = U.journalTabs or {}
local function chronicle(b)
  local d = S.st.diary or {}
  if #d == 0 then b[#b + 1] = { 't', L('Пока ничего не случилось.', 'Nothing has happened yet.') }; return end
  -- the months that have lines, the newest first
  local months, at = {}, 1
  for i = #d, 1, -1 do
    local m = d[i][1] // 28
    if months[#months] ~= m then months[#months + 1] = m; if m == jmon then at = #months end end
  end
  local m = months[at]
  b[#b + 1] = { 'img', 46, function(g, x, y, w)
    if months[at + 1] then
      g:rect(x, y, 64, 38); U.chevron(x + 32, y + 19, true)
      U.hit(x, y, 64, 38, function() jmon = months[at + 1]; U.page = 1 end)
    end
    U.mid(x, w, y + 6, monthName(monthNo(m * 28)), 22, true)
    if at > 1 then
      g:rect(x + w - 64, y, 64, 38); U.chevron(x + w - 32, y + 19)
      U.hit(x + w - 64, y, 64, 38, function() jmon = months[at - 1]; U.page = 1 end)
    end
  end }
  local rub = words('rub')
  for i = #d, 1, -1 do
    local e = d[i]
    if e[1] // 28 == m then
      local day = e[1]
      local when = string.format('%d.%02d.%d', day % 28 + 1, day % 336 // 28 + 1, S.st.y0 + day // 336) .. ' · ' .. T(rub[e[2]] or rub.life)
      local lines = U.wrap(Press.line(e, S.ru), 20, 446)
      local tall = 24 + #lines * 26
      b[#b + 1] = { 'img', tall + 12, function(g, x, y, w)
        U.text(x, y, when, 16)
        for k, l in ipairs(lines) do U.text(x, y + 22 + (k - 1) * 26, l, 20) end
        g:line(x - 2, y + tall + 5, x + w + 2, y + tall + 5)
      end }
    elseif e[1] // 28 < m then break end
  end
end
local function papers(b)
  local iss = state().iss
  if #iss == 0 then b[#b + 1] = { 't', L('Вы ещё не покупали газет. Свежий номер выходит раз в месяц: «Дела», раздел «Газета».', 'No papers yet. A new issue comes out every month: Affairs, "Newspaper".') } end
  for i = #iss, 1, -1 do
    local n = iss[i].n
    b[#b + 1] = { 'b', monthName(n), function() Press.view = n; U.go('press') end }
    b[#b + 1] = { 's', (article(iss[i].a[1])) }
    b[#b + 1] = { 'gap', 6 }
  end
  b[#b + 1] = { 'b', L('Газета', 'Newspaper'), function() Press.view = nil; U.go('press') end }
end
scr.journal = function()
  flush()
  local names, tabs = { L('Хроника', 'Chronicle'), L('Газеты', 'Papers') }, { chronicle, papers }
  for _, e in ipairs(U.journalTabs) do names[#names + 1] = S.T(e[1]); tabs[#tabs + 1] = e[2] end
  if jtab > #tabs then jtab = 1 end
  local b = { { 'h', L('Дневник', 'Journal') }, tabRow(names, jtab, function(d) jtab = d end) }
  tabs[jtab](b)
  return b
end

-- What is going on: the cards of the events in Affairs ---------------------------------------------------------------
scr.events = function()
  local pr, h, t = state(), hero(), Hero.town()
  local b = { { 'h', L('События', 'Events') } }
  for _, ev in ipairs(pr.ev) do
    local k = KINDS:get(ev.k)
    local here = hits(ev, t.id)
    b[#b + 1] = head(T(k.t) .. ' · ' .. T(whereOf(ev)))
    b[#b + 1] = { 't', T(k.e) }
    b[#b + 1] = { 's', S.F(L('Осталось недель: {1}.', 'Weeks to go: {1}.'), ev.left) .. (here and '' or ' ' .. L('Вас это не касается: вы в другом городе.', 'It does not touch you: you are in another town.')) }
    if ev.k == 'building' and here then
      b[#b + 1] = { 'b', sums(T(k.o[1][1])), function() optRun(k.o[1], h, t); S.note(L('День на стройке. Заплатили сразу.', 'A day at the site. Paid at once.')); S.save() end, nil, optCan(k.o[1], h, t) }
    elseif not here and ev.town > 0 then
      b[#b + 1] = { 'b', L('Маршрут', 'Route'), function() U.go('trip', ev.town) end }
    end
    b[#b + 1] = rule()
  end
  if #pr.ev == 0 then b[#b + 1] = { 't', L('Сейчас всё тихо.', 'All is quiet now.') } end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'События','Events'}, 'events', function() local l = events(); return l and l[1] ~= nil end }

-- The newspaper -----------------------------------------------------------------------------------------------
local ptab = 1
local cover = {}
S.on('begin', function() cover = {} end); S.on('clear', function() cover = {} end) -- it remembers the world
scr.press = function()
  local st, pr, h, t = S.st, state(), hero(), Hero.town()
  local n = currentNo(t)
  local it = issue(Press.view or n or 0)
  if not it then
    Press.view = nil
    local b = { { 'h', paperName(t) }, { 's', L('Выходит раз в месяц', 'Comes out once a month') } }
    if n then
      if cover.n ~= n or cover.t ~= t.id or cover.st ~= st or cover.ru ~= S.ru then cover = { n = n, t = t.id, st = st, ru = S.ru, s = (article(compose(n, t)[1])) } end
      b[#b + 1] = head(monthName(n))
      b[#b + 1] = { 't', L('На первой полосе: ', 'On the front page: ') .. '«' .. cover.s .. '».' }
      b[#b + 1] = { 't', L('Внутри новости мира, работа в округе, политика и всякая всячина. Объявление внизу последней полосы иногда приносит деньги.', 'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.') }
      local a = A.by[Town.has(t, 'ads') and 'issue' or 'issue2']
      b[#b + 1] = { 'b', sums(L('Купить номер за $1', 'Buy this issue for $1')), function()
        A.run(a)
        if h.dead then S.forget(); U.home('dead') else ptab = 1; S.save() end
      end, S.span(a.mins), A.can(a) }
    else
      b[#b + 1] = { 't', L('Здесь газет не продают: в этом месте нет ни редакции, ни почты.', 'No papers are sold here: the place has neither a newspaper office nor a post office.') }
    end
    if #pr.iss > 0 then
      b[#b + 1] = { 'b', L('Перечитать прошлый номер', 'Reread the last issue'), function() Press.view = pr.iss[#pr.iss].n; ptab = 1 end }
    end
    return b
  end
  local b = { { 'h', paperName(st.towns[it.c] or t) .. ' · ' .. monthName(it.n) },
    tabRow({ L('Мир', 'World'), L('Работа', 'Jobs'), L('Политика', 'Politics'), L('Всякое', 'Oddities') }, ptab, function(d) ptab = d end) }
  local any
  for _, e in ipairs(it.a) do
    if e[1] == ptab then
      local title, body, go = article(e)
      any = true
      b[#b + 1] = head(title)
      b[#b + 1] = { 't', body }
      if go and go ~= t.id and st.towns[go] then b[#b + 1] = { 'b', L('Маршрут', 'Route') .. ': ' .. Town.name(st.towns[go]), function() U.go('trip', go) end } end
      b[#b + 1] = rule()
    end
  end
  if ptab == 4 then
    local ad = ADS:get(it.ad) or ADS:get(1)
    b[#b + 1] = head(L('Объявление', 'Small ad'))
    b[#b + 1] = { 't', T(ad[1]) }
    if it.done then b[#b + 1] = { 's', L('Вы уже откликнулись.', 'You have already answered.') }
    elseif it.n ~= n or it.c ~= t.id then b[#b + 1] = { 's', L('Объявление устарело.', 'This ad is out of date.') }
    else
      b[#b + 1] = { 'b', sums(T(ad[2])), function()
        st.min = st.min + ad[3]
        h.energy = max(0, h.energy - Hero.tire(ad[4]))
        it.done = true
        local lucky = not ad[7] or dice(100) <= 60
        local fx = lucky and ad[5] or { cash = (ad[5].cash or 0) < 0 and ad[5].cash or nil }
        S.note(tell('ad', h.town, { ad[1], ad[6] and (lucky and ad[6] or ad[7]) or DONE }, applyFx(fx, t)))
        S.save()
      end, nil, h.energy < Hero.tire(ad[4]) + 5 and L('Не хватает сил.', 'Not enough energy.')
        or (ad[5].cash or 0) < 0 and h.cash < -ad[5].cash * RATE and L('Не хватает денег.', 'Not enough money.')
        or st.min + ad[3] > S.DAY and L('Сегодня уже не успеть.', 'Too late for that today.') or nil }
    end
  elseif ptab == 2 and not any then b[#b + 1] = { 't', L('Сейчас никто не ищет людей.', 'Nobody is hiring now.') } end
  b[#b + 1] = { 'gap', 8 }
  local at = 1
  for i, x in ipairs(pr.iss) do if x == it then at = i end end
  local g = { 'g' }
  local function to(m, label) g[#g + 1] = { label or monthName(m), function() Press.view = m; U.page = 1 end } end
  if at > 1 then to(pr.iss[at - 1].n) end
  if at < #pr.iss then to(pr.iss[at + 1].n) elseif n and it.n < n then to(n, L('Свежий номер', 'New issue')) end
  if #g > 1 then b[#b + 1] = g end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Газета','Newspaper'}, 'press' }
-- where the paper is sold, a button leads to it
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  if not Town.isOpen(t, i) then return end
  local tags = Town.at(t, i).tags or ''
  if tags:find('ads', 1, true) or tags:find('mail', 1, true) then
    b[#b + 1] = { 'b', L('Читать газету', 'Read the newspaper'), function() Press.view = nil; U.go('press') end }
  end
end
