-- Everything the hero can do is one entry of one list. An entry says what building it needs, when it is open, what
-- it takes (minutes, money, strength) and what it gives. A.can() checks all of that and changes nothing; A.run()
-- does the thing only when A.can() has no objection, so nothing is ever done by half.
local S = Sim
local L, K, W, Town, Hero = S.L, S.K, S.W, S.Town, S.Hero
local A = { list = {}, by = {} }
S.A = A
local defaults = { __index = { mins = 0, cost = 0, tire = 0, from = 0, to = S.DAY + 1 } }
local function act(id, cat, name, t)
  if A.by[id] then error('duplicate id '..id) end
  t.id, t.cat, t.name = id, cat, name
  setmetatable(t, defaults)
  A.list[#A.list + 1] = t
  A.by[id] = t
  return t
end
A.register = act
A.CATS = { {'food', {'Еда','Food'}}, {'rest', {'Отдых','Leisure'}}, {'care', {'Здоровье','Health'}}, {'study', {'Учёба','Study'}}, {'deal', {'Поручения','Errands'}} }

-- The building an action would use: the plot given, or the first open one with the tag
function A.place(a, i)
  local t = Hero.town()
  if not a.tag then return 0 end
  if i then
    if not Town.isOpen(t, i) then return end
    for tag in (Town.at(t, i).tags or ''):gmatch('%S+') do if tag == a.tag then return i end end
    return
  end
  return Town.find(t, a.tag)[1]
end
-- the price of an act is a price of the first day: S.px brings it to today's (98_life)
function S.medCost(c)
  return S.st.level == 1 and c * 3 // 4 or S.st.level == 3 and c * 3 // 2 or c
end
local function costOf(a, t, i)
  local c = type(a.cost) == 'function' and a.cost(t, i) or a.cost
  if not c or c <= 0 then return c end
  c = S.px(c)
  if a.cat == 'care' and a.id ~= 'cure' then return S.medCost(c) end
  return c
end
A.costOf = costOf
-- When the action would begin: now, or when the place opens if that is still ahead today. Nobody has to tap
-- "wait" on a slow screen: a thing that opens at five is simply done at five
function A.start(a) local m = S.st.min; return m < a.from and a.from or m end
-- nil when the action can be done today; otherwise the reason and its kind: place, hours, time, cash, tired, other
function A.can(a, i, x)
  local st, h, t = S.st, S.st.hero, Hero.town()
  if h.dead then return L('Жизнь окончена.', 'The life is over.'), 'other' end
  local plot = A.place(a, i)
  if not plot then return L('В этом городе такого нет.', 'There is no such place in this town.'), 'place' end
  if a.home and not (h.home and h.home.town == t.id and Town.isOpen(t, h.home.plot)) then return L('У вас здесь нет жилья.', 'You have no home here.'), 'place' end
  if a.job and not (h.job and h.job.town == t.id and Town.isOpen(t, h.job.plot)) then return L('У вас здесь нет работы.', 'You have no job here.'), 'place' end
  if a.week and S.weekday() == 7 then return L('В воскресенье закрыто.', 'Closed on Sunday.'), 'hours' end
  local start = A.start(a)
  if start >= a.to and a.late then return S.T(a.late), 'hours' end
  if start >= a.to then return S.F(L('Сегодня уже закрыто (до {1}).', 'Closed for today (open till {1}).'), S.clock(a.to)), 'hours' end
  if start + a.mins > S.DAY then return L('Сегодня уже не успеть.', 'Too late for that today.'), 'time' end
  local cost = costOf(a, t, plot)
  if h.cash < cost then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(cost)), 'cash' end
  if h.energy < Hero.tire(a.tire, a.id == 'shift' and h.job and h.job.tier == 1) then return L('Нет сил.', 'No strength left.'), 'tired' end
  if a.once and h.did[a.id .. (a.tag and plot or '')] == st.day then return L('Сегодня уже было.', 'Done already today.'), 'other' end
  -- what the act asks of the hero himself: the one check of 42_self
  if a.need and S.Self then
    local no = S.Self.need(a.need)
    if no then return no, 'other' end
  end
  if a.test then
    local no = a.test(h, t, plot, x)
    if no then return no, 'other' end
  end
end
-- Do it. Answers true and what came of it, or false and the reason
function A.run(a, i, x)
  local no, kind = A.can(a, i, x)
  if no then return false, no, kind end
  local st, h, t = S.st, S.st.hero, Hero.town()
  local plot = A.place(a, i)
  local cost = costOf(a, t, plot)
  st.min = A.start(a) + a.mins
  if cost > 0 then
    local k = plot > 0 and Town.at(t, plot)
    S.pay('hero', { t.id, k and k.pub and 'gov' or 'biz' }, cost, a.id)
  end
  if a.tire > 0 then h.energy = h.energy - Hero.tire(a.tire, a.id == 'shift' and h.job and h.job.tier == 1) end
  if a.fx then S.Self.apply(a.fx, { floor = 0 }) end
  if a.once then h.did[a.id .. (a.tag and plot or '')] = st.day end
  local text = a.run and a.run(h, t, plot, x) or a.done and S.T(a.done) or S.T(a.name)
  if S.People and not h.dead and (a.meet or a.id == 'shift') and plot then
    local who = S.People.chance(t, a.job and h.job and h.job.plot or plot, a.meet and 30 or 8)
    if who then text = text .. ' ' .. S.F(L('Вы познакомились: {1}.', 'You have met {1}.'), S.People.name(who)) end
  end
  S.note(text)
  return true, text
end

-- Food ----------------------------------------------------------------------------------------------------------
-- the same week of food costs less at the market and more at a department store, which is quicker to get round
local FOODAT = { market = 55, shop = 70, store = 85 }
act('buy_food', 'food', {'Купить еды на неделю','Buy food for a week'}, { tag = 'food', mins = 30, to = 720,
  cost = function(t, i) local k = i and i > 0 and Town.at(t, i); return k and FOODAT[k.id] or 70 end,
  test = function(h) if h.stock > 14 then return L('Запас и так полон.', 'The larder is full as it is.') end end,
  run = function(h) h.stock = h.stock + 14; return L('Куплено 14 порций на семь дней.', 'Bought 14 portions for seven days.') end })
act('meal', 'food', {'Пообедать','Have a meal'}, { tag = 'meal', mins = 40, cost = 18, from = 120, fx = { food = 45, mood = 3 },
  done = {'Горячий обед.','A hot meal.'} })
act('dine', 'food', {'Поужинать в ресторане','Dine at the restaurant'}, { tag = 'dine', mins = 90, cost = 60, from = 360, fx = { food = 60, mood = 10 },
  need = { rule = '!dirty', regard = -2, why = {'Швейцар загородил дверь: «У нас приличное общество».', 'The doorman blocks the door: "This is a respectable establishment."'} },
  done = {'Хороший ужин.','A fine dinner.'} })
act('coffee', 'food', {'Выпить кофе','Have a coffee'}, { tag = 'coffee', mins = 30, cost = 8, from = 60, fx = { energy = 8, mood = 4 },
  done = {'Кофе взбодрил.','The coffee has woken you up.'} })
act('snack', 'food', {'Перекусить из запаса','Eat from your larder'}, { mins = 15,
  test = function(h)
    if h.stock < 1 then return L('Запаса нет.', 'The larder is empty.') end
    if h.food > 75 then return L('Вы сыты.', 'You are not hungry.') end
  end,
  run = function(h) h.stock = h.stock - 1; Hero.fx({ food = 35 }); return L('Перекусили.', 'You have eaten.') end })

-- Leisure -------------------------------------------------------------------------------------------------------
act('drink', 'rest', {'Посидеть в [1950:трактир|бар]е','Sit in the [1950:tavern|bar]'}, { tag = 'drink', mins = 90, cost = 15, from = 600, fx = { mood = 12, energy = -5 },
  done = {'Вечер в [1950:трактир|бар]е.','An evening in the [1950:tavern|bar].'}, meet = true })
act('movie', 'rest', {'Сходить в кино','Go to the pictures'}, { tag = 'movie', mins = 120, cost = 10, from = 600, fx = { mood = 14 },
  done = {'Хорошая картина.','A good picture.'} })
act('show', 'rest', {'Пойти на спектакль','See a play'}, { tag = 'show', mins = 180, cost = 40, from = 720, fx = { mood = 22 },
  done = {'Спектакль запомнится.','A play to remember.'} })
act('dance', 'rest', {'Пойти на танцы','Go dancing'}, { tag = 'dance', mins = 150, cost = 6, tire = 10, from = 720, fx = { mood = 12 },
  done = {'Танцы до упаду.','Dancing till you drop.'}, meet = true })
act('read', 'rest', {'Почитать в библиотеке','Read in the library'}, { tag = 'read', mins = 90, week = true, to = 780, fx = { mood = 5 },
  run = function(h) if h.skill < 30 then h.skill = h.skill + 1 end; return L('Тихий час над книгой.', 'A quiet hour over a book.') end })
act('sport', 'rest', {'Позаниматься на стадионе','Train at the stadium'}, { tag = 'sport', mins = 120, cost = 4, tire = 15, fx = { mood = 8, health = 1 },
  done = {'Тренировка.','A training session.'} })
act('walk', 'rest', {'Погулять в парке','Walk in the park'}, { tag = 'walk', mins = 60, fx = { mood = 6 }, done = {'Прогулка в парке.','A walk in the park.'} })
act('pray', 'rest', {'Зайти в церковь','Go to church'}, { tag = 'pray', mins = 60, to = 720, fx = { mood = 6 }, done = {'В церкви тихо.','It is quiet in the church.'}, meet = true })
act('stroll', 'rest', {'Пройтись по улице','Take a stroll'}, { mins = 60, fx = { mood = 3 }, once = true, done = {'Прошлись, подышали.','A stroll and some air.'} })
act('wash', 'rest', {'Помыться в бане','Wash at the bathhouse'}, { tag = 'wash', mins = 60, cost = 6, from = 120, fx = { mood = 3 },
  run = function(h) h.clean = 100; return L('Чисто и легко.', 'Clean and light.') end })

-- Health --------------------------------------------------------------------------------------------------------
act('doctor', 'care', {'Сходить к врачу','See the doctor'}, { tag = 'heal1', mins = 60, cost = 40, week = true, to = 720,
  test = function(h)
    if h.ill and h.ill.sev == 2 then return L('Врач разводит руками: только больница.', 'The doctor shakes his head: only a hospital will do.') end
    if not h.ill and h.health >= Hero.top() - 10 then return L('Вы здоровы.', 'You are in good health.') end
  end,
  run = function(h)
    if h.ill then h.ill = nil; Hero.fx({ health = 6 }); return L('Врач помог: болезнь отступила.', 'The doctor has helped: the illness is gone.') end
    Hero.fx({ health = 10 }); return L('Врач назначил лечение. Стало лучше.', 'The doctor prescribed a cure. You feel better.')
  end })
act('ward', 'care', {'Лечь в больницу на пять дней','Five days in hospital'}, { tag = 'heal2', cost = 300, week = true, to = 720,
  test = function(h) if not h.ill and h.health >= 50 then return L('Вас не кладут: вы не так плохи.', 'They will not take you in: you are not that bad.') end end,
  run = function(h)
    h.ill = nil
    for _ = 1, 5 do
      if h.dead then break end
      Hero.fx({ food = 40, health = 5 }); Hero.night('ward')
    end
    return L('Пять дней в больнице. Вы на ногах.', 'Five days in hospital. You are on your feet.')
  end })
local function medicineTest(h)
  if not h.ill then return L('Вы не больны.', 'You are not ill.') end
  if h.ill.sev == 2 then return L('Аптекарь говорит: здесь нужна больница.', 'The chemist says: this needs a hospital.') end
  if h.ill.len<=h.ill.days+1 then return L('Ещё одна доза не ускорит выздоровление.', 'Another dose will not speed recovery.') end
end
act('medicine', 'care', {'Купить лекарство','Buy medicine'}, { tag = 'medicine', mins = 20, cost = 25, to = 720,
  test=medicineTest, run=function(h)
    Hero.medicate(h,3)
    return L('Лекарство ускорит выздоровление.', 'The medicine will speed your recovery.')
  end })

-- Study: evening classes; a level takes many evenings ----------------------------------------------------------------
for lv = 1, 3 do
  act('study' .. lv, 'study', ({ {'Урок в вечерней школе','A lesson at evening school'}, {'Занятие в училище','A class at the college'}, {'Лекция в университете','A lecture at the university'} })[lv],
    { tag = 'study' .. lv, once = true }) -- what a lesson is and does: 82_body
end

-- Errands -------------------------------------------------------------------------------------------------------
act('put', 'deal', {'Положить деньги в банк','Put money in the bank'}, { tag = 'bank', mins = 20, week = true, to = 660,
  test = function(h, t, i, x) if (x or 0) <= 0 or h.cash < x then return L('Столько у вас нет.', 'You have not got that much.') end end,
  run = function(h, t, i, x) S.pay('hero', 'bank', x, 'deposit'); return S.F(L('В банке теперь {1}.', 'There is {1} in the bank now.'), S.money(h.bank)) end })
act('take', 'deal', {'Снять деньги в банке','Take money from the bank'}, { tag = 'bank', mins = 20, week = true, to = 660,
  test = function(h, t, i, x) if (x or 0) <= 0 or h.bank < x then return L('Столько на счёте нет.', 'There is not that much in the account.') end end,
  run = function(h, t, i, x) S.pay('bank', 'hero', x, 'deposit'); return S.F(L('В банке осталось {1}.', '{1} is left in the bank.'), S.money(h.bank)) end })

act('paper', 'deal', {'Купить газету с объявлениями','Buy a paper with the notices'}, { tag = 'ads', mins = 20, cost = 2, once = true,
  run = function(h) h.paper = S.st.day // 7; return L('В газете — места во всех окрестных городах. Смотрите в разделе «Работа».', 'The paper lists posts in all the towns around. See "Work".') end })
act('clothes', 'deal', {'Купить приличный костюм','Buy a decent suit'}, { tag = 'goods', mins = 40, cost = 250, to = 720,
  test = function(h) if (h.dress or 0) > 60 then return L('Ваш костюм ещё хорош.', 'Your suit is still good.') end end,
  run = function(h) h.dress = 100; return L('В хорошем костюме охотнее берут на работу.', 'A good suit helps when you ask for a post.') end })
-- x is a person who lives in another town
act('letter', 'deal', {'Написать письмо','Write a letter'}, { tag = 'mail', mins = 30, cost = 3, week = true, to = 660,
  test = function(h, t, i, p)
    if not p or not p.rel then return L('Некому писать.', 'There is nobody to write to.') end
    if p.town == t.id then return L('Этот человек здесь, в городе.', 'This person is here in town.') end
    if not Town.has(S.st.towns[p.town], 'mail') then return L('Там, где он живёт, нет почты.', 'There is no post office where this person lives.') end
    if p.last == S.st.day then return L('Сегодня вы уже писали.', 'You have written already today.') end
  end,
  run = function(h, t, i, p) p.rel = S.clamp(p.rel + 3, 0, 100); p.last = S.st.day; return S.F(L('Письмо ушло: {1}.', 'The letter has gone to {1}.'), S.People.name(p)) end })

-- Work ----------------------------------------------------------------------------------------------------------
act('shift', 'work', {'Отработать смену','Work a shift'}, { job = true, mins = 480, tire = 45, to = 181, once = true, late = {'Смена начинается до 9 утра. Сегодня вы опоздали.','The shift starts before nine. You are too late today.'},
  test = function(h)
    if S.weekday() == 7 then return L('Воскресенье — выходной.', 'Sunday is a day off.') end
    if h.ill then return L('Вы больны. Больного прогулом не считают.', 'You are ill. A sick day is not counted against you.') end
    if h.clean < 10 then return L('В таком виде к работе не допустят. Вымойтесь.', 'You will not be let in looking like this. Wash first.') end
  end,
  run = function(h, t)
    local job = h.job
    local k = Town.at(t, job.plot)
    job.due = job.due + (S.Work and S.Work.shiftPay(h, job) or Hero.pay(t, job.tier, job.plot) // 6)
    h.did.shift = S.st.day
    h.shifts = h.shifts + 1
    if S.Story then S.Story.shift(t.id) end
    if h.skill < K.tier[job.tier].top and h.mood >= 15 and h.shifts % ((8 - Hero.q(3)) * job.tier) == 0 then h.skill = h.skill + 1 end -- the higher the post, the slower the craft grows
    Hero.fx({ food = -10, mood = -2, clean = -5 })
    if k.risk and S.rnd(10000) <= S.risk(k.risk * 2) then
      Hero.fx({ health = -25 }, 'work')
      S.news({ 'Несчастный случай на работе. Вы пострадали.', 'An accident at work. You are hurt.' }, h.town)
      return L('Несчастный случай на работе! Вы пострадали.', 'An accident at work! You are hurt.')
    end
    return S.F(L('Смена отработана. К получке: {1}.', 'The shift is done. Due on pay day: {1}.'), S.money(job.due))
  end })
A.ODD = 45
-- Seasonal work, one a day where hands are wanted: months (from*100+to), where (a tag of the building or any), name,
-- what happened, pay (per cent of A.ODD), food, mood, food in store, injury of a hundred, last year (fridges and radiators)
local SEASON = S.data({
  { 305, 'farm', {'Весенний сев','Spring sowing'}, {'Земля холодная и пахнет железом. К вечеру спина знает каждую борозду.','The soil is cold and smells of iron. By evening your back knows every furrow.'}, 90, 10, 0, 0 },
  { 404, 'port', {'Сплав леса по высокой воде','Log driving on high water'}, {'Брёвна идут стеной. Вы держались за багор и за песню бригадира.','The logs come like a wall. You held on to your pole and to the foreman\'s song.'}, 200, 0, -3, 0, 12 },
  { 304, 'market', {'Берёзовый сок на продажу','Birch sap to sell'}, {'Сок сладкий, покупатели сонные, солнце уже греет.','The sap is sweet, the buyers are sleepy and the sun is warm already.'}, 50, 12, 4, 0 },
  { 508, 'fishery', {'Рыбалка с артелью','Fishing with the crew'}, {'Сеть вытянули вдвоём со стариком, и старик перестал вас учить.','You and an old man hauled in the net, and he stopped teaching you.'}, 60, 0, 5, 2 },
  { 607, 'farm', {'Сенокос','Haymaking'}, {'Встали до росы. Обедали под стогом, молоко из крынки по кругу.','You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}, 110, 8, 3, 1 },
  { 608, 'market', {'Ягоды из дальнего леса','Berries from the far wood'}, {'Полный туесок и синий рот. Медведь оставил вам половину поляны.','A full basket and a blue mouth. The bear left you half of the clearing.'}, 40, 10, 5, 2 },
  { 609, 'any', {'Чинить крыши до дождей','Mend roofs before the rains'}, {'Сверху город маленький и очень понятный.','From above the town is small and makes perfect sense.'}, 160, 0, 2, 0, 8 },
  { 810, 'farm', {'Уборка картошки','Potato harvest'}, {'Платят частью урожая. Честная валюта: её можно съесть.','You are paid partly in potatoes. An honest currency: you can eat it.'}, 60, 0, 0, 3 },
  { 810, 'market', {'Грибы на продажу','Mushrooms to sell'}, {'Тишина, мох, корзина. Одного гриба вы не узнали и оставили его лесу.','Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}, 40, 0, 6, 1 },
  { 911, 'farm', {'Подмастерье на мельнице','Helping at the mill'}, {'Мельник глухой от жерновов и оттого кричит добрые слова.','The miller is deaf from the stones and so he shouts kind words.'}, 110, 8, 2, 0 },
  { 1202, 'port', {'Заготовка льда на реке','Cutting river ice'}, {'Глыбы прозрачные, внутри видно травинку. Летом на них будут беречь масло.','The blocks are clear, with a blade of grass inside. In summer they will keep the butter on them.'}, 180, 0, 0, 0, 8, 1935 },
  { 1102, 'station', {'Дрова и уголь по дворам','Wood and coal round the yards'}, {'В каждом дворе наливают чаю. На девятом дворе вы взмолились.','Every yard offers tea. At the ninth you begged for mercy.'}, 110, 4, 2, 0, 0, 1955 },
  { 1203, 'fishery', {'Подлёдный лов','Ice fishing'}, {'Один окунь, но с характером.','One perch, but with character.'}, 40, 0, 4, 1 },
  { 1103, 'market', {'Шить и чинить при лампе','Sewing and mending by lamplight'}, {'За окном метель, игла ходит сама. Хозяйка читает вслух роман с конца.','A blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}, 70, 0, 3, 0 },
  { 1202, 'station', {'Чистить снег на площади','Clear snow in the square'}, {'К концу первой дорожки её начало снова заносить.','By the end of the first path it was snowing over again.'}, 70, 0, 0, 0 },
  { 0, 'any', {'Подсобить где придётся','Lend a hand wherever'}, {'Таскали, держали, подавали. К вечеру вас звали по имени.','You carried, held and handed things. By evening they called you by name.'}, 100, 0, 0, 0 },
})
-- what each row needs, so the rows themselves are read only when chosen: months place last-year
local SEASONS = { '305 farm 9999', '404 port 9999', '304 market 9999', '508 fishery 9999', '607 farm 9999', '608 market 9999', '609 any 9999', '810 farm 9999', '810 market 9999', '911 farm 9999', '1202 port 1935', '1102 station 1955', '1203 fishery 9999', '1103 market 9999', '1202 station 9999', '0 any 9999' }
-- the season's work at a building today; the last row when nothing else fits
function A.season(t, i)
  local k, m, y = Town.at(t, i), S.month(), S.year()
  for n = 1, #SEASONS - 1 do
    local mm, w, last = SEASONS[n]:match('(%d+) (%a+) (%d+)')
    local a, b = tonumber(mm) // 100, tonumber(mm) % 100
    if (w == 'any' or k.id == w) and (a <= b and m >= a and m <= b or a > b and (m >= a or m <= b)) and y <= tonumber(last) then return SEASON:get(n), n end
  end
  return SEASON:get(SEASON.n), SEASON.n
end
act('odd', 'work', {'Сезонная работа','Seasonal work'}, { tag = 'odd', mins = 240, tire = 30, to = 540, once = true,
  test = function(h, t, i)
    local k = Town.at(t, i)
    if k.season and S.winter() and select(2, A.season(t, i)) == SEASON.n then return L('Зимой здесь работы нет.', 'There is no work here in winter.') end
    if S.hash(S.st.seed, S.st.day, t.id * 1000 + i, 31) % 100 >= 60 then return L('Сегодня рук хватает.', 'They have hands enough today.') end
  end,
  run = function(h, t, i)
    local k, w = Town.at(t, i), A.season(t, i)
    local n = A.ODD * w[5] // 100
    S.pay({ t.id, k.pub and 'gov' or 'biz' }, 'hero', n, 'wages')
    Hero.fx({ food = w[6] - 6, mood = w[7], clean = -5 })
    h.stock = h.stock + w[8]
    local s = S.T(w[3]) .. '. ' .. S.T(w[4]) .. ' ' .. S.F(L('Заработано {1}.', 'Earned {1}.'), S.money(n)) .. (w[8] > 0 and S.F(L(' Еды в запас: +{1}.', ' Food in store: +{1}.'), w[8]) or '')
    if (w[9] or 0) > 0 and S.rnd(100) <= w[9] then Hero.fx({ health = -7 }, 'work'); s = s .. L(' Не обошлось без ушиба.', ' You got hurt.') end
    return s
  end })
-- Luxury: what money is for when there is too much of it. Shown only to those who could pay (rich) and in its years
local function glory(n) S.Self.fame(S.st.hero.town, n) end
local function after() if S.Echo and S.rnd(100) <= 22 then S.Echo.luxury() end end
local function lux(id, name, t) t.rich, t.cat = true, 'rest'; return act(id, 'rest', name, t) end
lux('opera', {'Ложа в опере','A box at the opera'}, { tag = 'show', y0 = 1860, mins = 200, cost = 1800, from = 720, fx = { mood = 20 }, meet = true,
  run = function() glory(3); after(); return S.T(({ {'Герой умирал сорок минут. В третьем ряду успели вздремнуть и проснуться.','The hero took forty minutes to die. The third row managed to nap and wake up.'}, {'Тенор взял ноту и не отдавал. Публика хлопала, чтобы он отпустил.','The tenor took a note and would not give it back. The audience clapped to make him let go.'} })[S.rnd(2)]) end })
lux('races', {'День на скачках','A day at the races'}, { tag = 'sport', y0 = 1870, mins = 240, cost = 1600, from = 600, fx = { mood = 10 }, meet = true,
  run = function(h)
    after()
    if S.rnd(100) <= 13 + S.Hero.q(6) * 3 then S.pay('world', 'hero', 1600 * 6, 'win'); return S.F(L('Ваша лошадь испугалась шляпы и прибежала первой. Выигрыш {1}.', 'Your horse was frightened by a hat and came first. You won {1}.'), S.money(9600)) end
    return L('Ваша лошадь бежала красиво и думала о своём. Пришла, но потом.', 'Your horse ran beautifully, thinking of other things. It arrived, but later.')
  end })
lux('waters', {'День на водах','A day at the spa'}, { tag = 'wash', y0 = 1850, mins = 300, cost = 1200, fx = { mood = 15, health = 4, energy = 30 },
  done = {'Вода пахла яйцом, соседи генералом. Целый день никто ничего от вас не хотел.','The water smelt of eggs and the neighbours of generals. All day nobody wanted anything from you.'} })
lux('portrait', {'Портрет маслом','A portrait in oils'}, { mins = 180, cost = 12000, from = 480, to = 960,
  test = function(h) if (h.oilY or -9) > S.year() - 5 then return L('Краска на прошлом ещё не высохла: раз в пять лет.', 'The paint on the last one is still wet: once in five years.') end end,
  run = function(h) h.oilY = S.year(); glory(5); Hero.fx({ mood = 14 }); return L('Художник убрал второй подбородок и добавил коня. Коня у вас нет, но вопросов никто не задаёт.', 'The painter removed the double chin and added a horse. You have no horse, but nobody asks.') end })
lux('balloon', {'Полёт на воздушном шаре','A balloon flight'}, { tag = 'walk', y0 = 1880, y1 = 1940, mins = 180, cost = 6000, from = 480, to = 900,
  run = function(h)
    glory(8); after()
    if S.rnd(100) <= 8 then Hero.fx({ health = -12 }, 'road'); return L('Сели в пруд мэра. Мэр сидел там же, с удочкой. Зато познакомились.', 'You landed in the mayor\'s pond. The mayor was there with a rod. But you got acquainted.') end
    Hero.fx({ mood = 26 }); return L('Сверху город маленький, а долги и вовсе не видно.', 'From above the town is small, and debts cannot be seen at all.')
  end })
lux('ball', {'Бал у себя дома','A ball at your house'}, { home = true, mins = 300, cost = 20000, from = 600,
  test = function(h, t)
    if not h.home.own or h.home.flat then return L('Бал дают в собственном доме, а не в съёмной комнате.', 'A ball is given in a house of one\'s own, not in a rented room.') end
    if (h.ballD or -99) > S.st.day - 60 then return L('Паркет ещё не простил прошлый бал.', 'The parquet has not forgiven the last ball yet.') end
  end,
  run = function(h, t)
    h.ballD = S.st.day; glory(15); Hero.fx({ mood = 24 }); after()
    for _, p in ipairs(h.pp) do if p.town == t.id then p.rel = math.min(100, p.rel + 6) end end
    return L('Танцевали до утра. Пропали две ложки и один граф, граф нашёлся. Все знакомые в городе стали ближе.', 'They danced until morning. Two spoons and a count went missing; the count was found. Everyone you know in town is closer now.')
  end })
lux('fountain', {'Фонтан вашего имени','A fountain with your name'}, { tag = 'walk', mins = 120, cost = 480000, from = 480, to = 900,
  test = function(h, t) if h.font and h.font[t.id] then return L('Ваш фонтан здесь уже есть. Голуби довольны.', 'Your fountain is already here. The pigeons are pleased.') end end,
  run = function(h, t)
    h.font = h.font or {}; h.font[t.id] = S.year(); glory(40); Hero.fx({ mood = 30 })
    S.news({ 'Открыт фонтан имени {1}.', 'A fountain was opened, named after {1}.' }, t.id, Hero.name(h))
    return L('Оркестр, ленточка, речь. Вода пошла на третий раз и прямо в мэра.', 'A band, a ribbon, a speech. The water came at the third attempt, straight at the mayor.')
  end })
lux('steamer', {'Прогулка на пароходе','A trip on a steamer'}, { tag = 'sea', y0 = 1850, mins = 360, cost = 3600, from = 480, to = 600, fx = { mood = 30, health = 3, energy = 20 }, meet = true,
  run = function() after(); return L('Айсберг видели, но издалека. Капитан разрешил подержать штурвал и пожалел.', 'An iceberg was seen, but from afar. The captain let you hold the wheel, and regretted it.') end })
-- the dacha: taken for a summer in May or June, then every summer week rests the body
act('dacha', 'rest', {'Снять дачу на лето','Rent a dacha for the summer'}, { tag = 'train', rich = true, y0 = 1860, mins = 60, cost = 3000, to = 960,
  test = function(h) local m = S.month(); if m < 5 or m > 6 then return L('Дачи снимают в мае и июне.', 'Dachas are taken in May and June.') end; if h.dacha == S.year() then return L('Дача на это лето уже есть.', 'You have a dacha this summer already.') end end,
  run = function(h) h.dacha = S.year(); return L('Веранда, самовар, гамак между двух берёз. С июня по август каждая неделя будет легче.', 'A veranda, a samovar, a hammock between two birches. From June to August every week will be easier.') end })
-- whether a thing is offered at all: its years, and luxury only to those who could pay for it
function A.shown(a)
  local y = S.year()
  return not (a.y0 and y < a.y0 or a.y1 and y > a.y1 or a.rich and S.st.hero.cash < costOf(a, Hero.town(), 0) // 2)
end
-- x is a vacancy from Hero.vacancies: { plot, tier }
act('apply', 'work', {'Попроситься на место','Ask for the post'}, { mins = 60, week = true, to = 660,
  test = function(h, t, i, x)
    local open
    for _, v in ipairs(Hero.vacancies(t)) do if v.plot == x.plot and v.tier == x.tier then open = true end end
    if not open then return L('Места уже нет.', 'The post is gone.') end
    if S.st.civ and S.st.civ.of then return L('Мэр служит только городу: другую должность не взять, своё дело — можно.', 'A mayor serves only the town: no other post, though a business of his own is allowed.') end
    if h.job and h.job.town == t.id and h.job.plot == x.plot and h.job.tier == x.tier then return L('Вы здесь и работаете.', 'This is the post you hold.') end
    if h.tried[Hero.vacancyKey(t,x)] then return L('Вам уже отказали. Приходите через неделю.', 'You have been refused already. Come back in a week.') end
    return Hero.unfit(x.tier, t, x.plot)
  end,
  run = function(h, t, i, x)
    local w, _, j = Town.labour(t)
    -- how the town meets the hero (42_self) weighs as much as a good suit
    local chance = S.Self.regard(t) * 6 + (j > w and 90 or 55) - (x.tier - 1) * 15 + h.skill // 3 - (h.clean < 30 and 30 or 0) + ((h.dress or 0) > 50 and 15 or 0) + Hero.q(5) * 4 + Hero.q(6) * 2 - Hero.marked() + (h.hasRec and 10 or 0)
      + S.Rep.hire(t, x.plot)   -- the circle of the building, and who there remembers the hero (47_rep, 99_memory)
    if S.rnd(100) > chance then
      h.tried[Hero.vacancyKey(t,x)] = true
      return L('Отказали: взяли другого.', 'Refused: they took someone else.')
    end
    if h.job then Hero.lose({ 'Вы ушли с прежнего места.', 'You have left your old post.' }) end
    Hero.hire(t, x.plot, x.tier)
    return S.F(L('Вас взяли: {1}, {2}. Плата {3} в неделю. Смена с 6 до 9 утра, шесть дней.', 'You are taken on: {1}, {2}. Pay {3} a week. Shifts start between 6 and 9, six days.'),
      S.T(Town.at(t, x.plot).name), S.T(K.tier[x.tier].name), S.money(Hero.pay(t, x.tier, x.plot)))
  end })
act('raise', 'work', {'Просить повышения','Ask for promotion'}, { job = true, mins = 30, week = true, to = 660,
  test = function(h, t)
    local job = h.job
    local k = Town.at(t, job.plot)
    local nxt=Hero.nextTier(k,job.tier)
    if not nxt then return L('Выше здесь расти некуда.', 'There is nowhere higher to rise here.') end
    if S.st.day - job.asked < 28 and job.asked > 0 then return L('Вы недавно просили. Подождите месяц.', 'You asked not long ago. Wait a month.') end
    return Hero.unfit(nxt, t, job.plot)
  end,
  run = function(h, t)
    local job = h.job
    local k = Town.at(t, job.plot)
    local nxt=Hero.nextTier(k,job.tier)
    job.asked = S.st.day
    -- the boss promotes sooner one the town looks up to (42_self)
    if S.rnd(100) > 25 + (h.skill - K.tier[nxt].skill) + S.Self.regard(t) * 5 + S.Perks.bonus('work') + S.Rep.hire(t, job.plot) // 2 + S.Check.q(10) * 3 + (S.Career and S.Career.support(h) or 0) then return L('Пока нет: «Поработайте ещё».', 'Not yet: "Work on a while."') end
    job.tier = nxt
    S.Check.cnt('promo')
    return S.F(L('Повышение! Теперь вы {1}, плата {2} в неделю.', 'Promoted! You are now a {1}, pay {2} a week.'), S.T(K.tier[nxt].name), S.money(Hero.pay(t, nxt, job.plot)))
  end })
act('quit', 'work', {'Уволиться','Leave the job'}, { job = true, sure = true,
  run = function() Hero.lose({ 'Вы уволились.', 'You have left your job.' }); return L('Вы уволились.', 'You have left your job.') end })

-- Home ----------------------------------------------------------------------------------------------------------
-- x is the plot of a home with room in it
-- A flat in a house of many families: bought by its rooms, its share of what the house is worth. One lives in it
-- free of rent and pays a little for the upkeep of the house; leaving it for another home sells it back.
-- h.home = { town, plot, flat = rooms }
function A.flatPrice(t, i, n) local k = Town.at(t, i); return Town.price(t, i) * 3 * n // (2 * k.cap) end
function A.flatFee(t, i, n) return Town.rentAt(t,i) * n // 4 end
function A.sellFlat(h)
  local home = h.home
  if not (home and home.flat) then return 0 end
  local t = S.st.towns[home.town]
  local sum = Town.at(t, home.plot) and A.flatPrice(t, home.plot, home.flat) * 4 // 5 or 0
  if sum > 0 then S.pay({ t.id, 'biz' }, 'hero', sum, 'sale') end
  h.home = nil
  return sum
end
act('rent', 'home', {'Снять жильё','Rent a room'}, { mins = 60,
  cost = function(t, i) return 0 end,
  test = function(h, t, i, x)
    if not (x and Town.isOpen(t, x)) then return L('Такого дома нет.', 'There is no such house.') end
    if not Town.roomAt(t, x) then return L('В этом доме нет места.', 'There is no room in this house.') end
    if h.home and h.home.town == t.id and h.home.plot == x then return L('Вы здесь и живёте.', 'This is where you live.') end
    if h.cash < Town.rentAt(t,x) then return S.F(L('Плата за первую неделю — {1}.', 'The first week costs {1}.'), S.money(Town.rentAt(t,x))) end
  end,
  run = function(h, t, i, x)
    local k = Town.at(t, x)
    S.pay('hero', { t.id, 'biz' }, Town.rentAt(t,x), 'rent')
    A.sellFlat(h)
    h.home = { town = t.id, plot = x, rent = true, owe = 0 }
    return S.F(L('Вы сняли жильё: {1}. Плата {2} по понедельникам.', 'You have rented: {1}. {2} is due every Monday.'), S.T(k.name), S.money(Town.rentAt(t,x)))
  end })
act('buy_home', 'home', {'Купить дом','Buy a house'}, { mins = 120, week = true, to = 660,
  test = function(h, t, i, x)
    if not (x and Town.isOpen(t, x)) then return L('Такого дома нет.', 'There is no such house.') end
    local k, p = Town.at(t, x)
    if k.cap == 0 or k.cap > 8 then return L('Такие дома целиком не продают.', 'Such houses are not sold whole.') end
    if Town.numOf(p) > 0 then return L('В доме живут.', 'People live in the house.') end
    if Town.ownerOf(p) == 2 then return L('Это и так ваш дом.', 'The house is yours already.') end
    if h.cash < Town.price(t, x) then return S.F(L('Дом стоит {1}.', 'The house costs {1}.'), S.money(Town.price(t, x))) end
  end,
  run = function(h, t, i, x)
    local k, p = Town.at(t, x)
    S.pay('hero', { t.id, 'biz' }, Town.price(t, x), 'house')
    t.plots[x] = p | 2 << 16
    Town.touch(t)
    A.sellFlat(h)
    h.home = { town = t.id, plot = x, own = true }
    if S.Bio then S.Bio.mile('home', Town.pair(t)) end
    return S.F(L('Теперь это ваш дом: {1}. Платить за жильё больше не нужно.', 'This house is yours now: {1}. No more rent to pay.'), S.T(k.name))
  end })
act('sell_home', 'home', {'Продать дом','Sell the house'}, { home = true, sure = true, mins = 120, week = true, to = 660,
  test = function(h) if not h.home.own then return L('Дом не ваш.', 'The house is not yours.') end end,
  run = function(h, t)
    local k, p = Town.at(t, h.home.plot)
    local sum = Town.price(t, h.home.plot) * 4 // 5
    S.pay({ t.id, 'biz' }, 'hero', sum, 'house')
    t.plots[h.home.plot] = p & ~(3 << 16)
    Town.touch(t)
    h.home = nil
    return S.F(L('Дом продан за {1}.', 'The house is sold for {1}.'), S.money(sum))
  end })
act('leave_home', 'home', {'Съехать','Move out'}, { sure = true,
  test = function(h)
    if not h.home then return L('У вас нет жилья.', 'You have no home.') end
    if h.home.own then return L('Свой дом можно только продать.', 'A house of your own can only be sold.') end end,
  run = function(h) h.home = nil; return L('Вы съехали.', 'You have moved out.') end })

-- a home of the hero's own in this town that he does not live in yet
function A.ownHome(t)
  local h = S.st.hero
  for i = 1, #t.plots do
    local k, p = Town.at(t, i)
    if k and k.cap > 0 and Town.ownerOf(p) == 2 and not (h.home and h.home.town == t.id and h.home.plot == i) then return i, Town.isOpen(t, i) end
  end
end
-- at the town hall: only a door to «Дом и ночлег», where houses are planned (99_build)
act('build_home', 'home', {'Построить свой дом','Build a house of your own'}, { tag = 'office', test = function() return L('Дом строят из раздела «Дом и ночлег».', 'Houses are built from "Home and bed".') end, run = function() return '' end })
-- Any private building can be bought: x is its plot. A home lets its rooms, a business pays out of its till
act('buy', 'own', {'Купить здание','Buy the building'}, { mins = 120, week = true, to = 660,
  test = function(h, t, i, x)
    local k, p = Town.at(t, x or 0)
    if not k then return L('Здесь нечего покупать.', 'There is nothing to buy here.') end
    local own = Town.ownerOf(p)
    if own == 2 then return L('Это и так ваше.', 'It is yours already.') end
    if own == 1 then return L('Это здание города: оно не продаётся.', 'This belongs to the town: it is not for sale.') end
    if Town.condOf(p) == 0 then return L('Это руины: их можно только снести.', 'These are ruins: they can only be pulled down.') end
    if Town.stageOf(p) == 1 then return L('Здание ещё строится.', 'It is still being built.') end
    if h.cash < Town.price(t, x) then return S.F(L('Просят {1}.', 'The price is {1}.'), S.money(Town.price(t, x))) end
  end,
  run = function(h, t, i, x)
    local k, p = Town.at(t, x)
    S.pay('hero', { t.id, k.cap > 0 and 'folk' or 'biz' }, Town.price(t, x), 'house')
    t.plots[x] = p | 2 << 16
    Town.touch(t)
    return S.F(L('Куплено: {1}. Доход приходит по понедельникам, за состоянием следите сами.', 'Bought: {1}. The income comes on Mondays; the upkeep is yours.'), S.T(k.name))
  end })
act('sell', 'own', {'Продать здание','Sell the building'}, { sure = true, mins = 120, week = true, to = 660,
  test = function(h, t, i, x)
    local k, p = Town.at(t, x or 0)
    if not k or Town.ownerOf(p) ~= 2 then return L('Это не ваше.', 'It is not yours.') end
    if h.home and h.home.town == t.id and h.home.plot == x then return L('Вы здесь живёте: продать можно в разделе «Дом и ночлег».', 'You live here: sell it under Home and bed.') end
  end,
  run = function(h, t, i, x)
    local sum = Town.price(t, x) * 4 // 5
    S.pay({ t.id, 'biz' }, 'hero', sum, 'house')
    t.plots[x] = t.plots[x] & ~(3 << 16)
    Town.touch(t)
    return S.F(L('Продано за {1}.', 'Sold for {1}.'), S.money(sum))
  end })
act('move_in', 'home', {'Въехать в свой дом','Move into your own house'}, { mins = 60,
  -- x: the plot of the house; without it the first house of one's own here
  test = function(h, t, i, x)
    local k, p
    if x then k, p = Town.at(t, x) end
    if not (k and k.cap > 0 and Town.ownerOf(p) == 2) then x = A.ownHome(t) end
    if not x then return L('У вас нет здесь своего дома.', 'You have no house of your own here.') end
    if h.home and h.home.town == t.id and h.home.plot == x then return L('Вы здесь и живёте.', 'This is where you live.') end
    if not Town.isOpen(t, x) then return L('Дом ещё строится.', 'The house is still being built.') end
  end,
  run = function(h, t, i, x)
    local k, p
    if x then k, p = Town.at(t, x) end
    if not (k and k.cap > 0 and Town.ownerOf(p) == 2) then x = A.ownHome(t) end
    A.sellFlat(h)
    h.home = { town = t.id, plot = x, own = true }
    if S.Bio then S.Bio.mile('home', Town.pair(t)) end
    return L('Вы дома. Свой дом!', 'You are home. A house of your own!')
  end })

-- The night: where the hero can sleep here and now
act('sleep_home', 'sleep', {'Лечь спать дома','Go to bed at home'}, { home = true, run = function() Hero.night('home'); return L('Утро.', 'Morning.') end })
act('sleep_inn', 'sleep', {'Снять комнату на ночь','A room for the night'}, { tag = 'bed', cost = 20, run = function() Hero.night('inn'); return L('Утро в чужой комнате: чистые простыни и чей-то кашель за стеной.', 'Morning in a hired room: clean sheets and somebody coughing behind the wall.') end })
act('sleep_out', 'sleep', {'Ночевать на улице','Sleep in the street'}, { run = function() Hero.night('street'); return L('Утро. Ночь на улице не прошла даром.', 'Morning. The night in the street has left its mark.') end })

-- The road: x = { to = town, mode = one of W.MODES }
act('go', 'road', {'Ехать','Travel'}, {
  test = function(h, t, i, x)
    local road
    for _, r in ipairs(W.roadsOf(t.id)) do if r[1] == x.to or r[2] == x.to then road = r end end
    if not road then return L('Туда нет дороги.', 'There is no road there.') end
    local mins, fare, tire = W.leg(road, x.mode)
    if not mins then return L('Так туда не добраться.', 'There is no such way of getting there.') end
    if S.st.min + mins > S.DAY then return L('Сегодня уже не успеть. Выходите с утра.', 'Too late today. Set out in the morning.') end
    if h.cash < fare then return S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(fare)) end
    tire = Hero.tire(tire, not x.mode.tag)
    if h.energy < tire then return L('Нет сил на такую дорогу.', 'No strength for such a journey.') end
  end,
  run = function(h, t, i, x)
    local road
    for _, r in ipairs(W.roadsOf(t.id)) do if r[1] == x.to or r[2] == x.to then road = r end end
    local mins, fare, tire = W.leg(road, x.mode)
    S.st.min = S.st.min + mins
    if fare > 0 then S.pay('hero', x.mode.tag and { t.id, 'gov' } or { t.id, 'folk' }, fare, 'fare') end
    h.energy = h.energy - Hero.tire(tire, not x.mode.tag)
    Hero.fx({ food = -mins // 40 })
    h.town = x.to
    h.seen[x.to] = true
    return S.F(L('Вы прибыли: {1}. Дорога заняла {2}.', 'You have arrived: {1}. The journey took {2}.'), Town.name(S.st.towns[x.to]), S.span(mins))
  end })
