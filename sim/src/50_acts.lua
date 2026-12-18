-- Everything the hero can do is one entry of one list. An entry says what building it needs, when it is open, what
-- it takes (minutes, money, strength) and what it gives. A.can() checks all of that and changes nothing; A.run()
-- does the thing only when A.can() has no objection, so nothing is ever done by half.
local S = Sim
local L, K, W, Town, Hero = S.L, S.K, S.W, S.Town, S.Hero
local A = { list = {}, by = {} }
S.A = A
local function act(id, cat, name, t)
  t.id, t.cat, t.name = id, cat, name
  t.mins, t.cost, t.tire = t.mins or 0, t.cost or 0, t.tire or 0
  t.from, t.to = t.from or 0, t.to or S.DAY + 1
  A.list[#A.list + 1] = t
  A.by[id] = t
  return t
end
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
local function costOf(a, t, i) return type(a.cost) == 'function' and a.cost(t, i) or a.cost end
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
  if a.fx then Hero.fx(a.fx) end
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
  run = function(h) h.stock = h.stock + 7; return L('Еды в запасе теперь на несколько дней.', 'There is food for several days now.') end })
act('meal', 'food', {'Пообедать','Have a meal'}, { tag = 'meal', mins = 40, cost = 18, from = 120, fx = { food = 45, mood = 3 },
  done = {'Горячий обед.','A hot meal.'} })
act('dine', 'food', {'Поужинать в ресторане','Dine at the restaurant'}, { tag = 'dine', mins = 90, cost = 60, from = 360, fx = { food = 60, mood = 10 },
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
act('drink', 'rest', {'Посидеть в трактире','Sit in the tavern'}, { tag = 'drink', mins = 90, cost = 15, from = 600, fx = { mood = 12, energy = -5 },
  done = {'Вечер в трактире.','An evening in the tavern.'}, meet = true })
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
act('medicine', 'care', {'Купить лекарство','Buy medicine'}, { tag = 'medicine', mins = 20, cost = 25, to = 720,
  test = function(h)
    if not h.ill then return L('Вы не больны.', 'You are not ill.') end
    if h.ill.sev == 2 then return L('Аптекарь говорит: здесь нужна больница.', 'The chemist says: this needs a hospital.') end
  end,
  run = function(h) h.ill.len = h.ill.len - 3; return L('Лекарство ускорит выздоровление.', 'The medicine will speed your recovery.') end })

-- Study: evening classes; a level takes many evenings ----------------------------------------------------------------
A.NEED = { 100, 160, 240 }
for lv = 1, 3 do
  act('study' .. lv, 'study', ({ {'Урок в вечерней школе','A lesson at evening school'}, {'Занятие в училище','A class at the college'}, {'Лекция в университете','A lecture at the university'} })[lv],
    { tag = 'study' .. lv, mins = 180, cost = ({ 0, 12, 30 })[lv], tire = 15, week = true, from = 660, once = true,
      test = function(h)
        if h.edu >= lv then return L('Это вы уже окончили.', 'You have finished this already.') end
        if h.edu < lv - 1 then return S.F(L('Сначала нужно: {1}.', 'First you need: {1}.'), S.T(K.edu[lv])) end
      end,
      run = function(h)
        -- quick wits take two lessons out of one now and then; slow ones lose a lesson the same way
        local wits = Hero.q(4)
        if wits == 0 or S.rnd(10) > math.abs(wits) then h.learnt = h.learnt + 1 elseif wits > 0 then h.learnt = h.learnt + 2 end
        if h.learnt >= A.NEED[lv] then
          h.edu, h.learnt = lv, 0
          S.news({ 'Вы получили образование: {1}.', 'You have completed: {1}.' }, h.town, K.edu[lv + 1])
          return S.F(L('Учёба окончена: {1}!', 'Your studies are over: {1}!'), S.T(K.edu[lv + 1]))
        end
        return S.F(L('Занятие {1} из {2}.', 'Class {1} of {2}.'), h.learnt, A.NEED[lv])
      end })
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
    job.due = job.due + Hero.pay(t, job.tier) // 6
    h.did.shift = S.st.day
    h.shifts = h.shifts + 1
    if h.skill < K.tier[job.tier].top and h.mood >= 15 and h.shifts % ((8 - Hero.q(3)) * job.tier) == 0 then h.skill = h.skill + 1 end -- the higher the post, the slower the craft grows
    Hero.fx({ food = -10, mood = -2, clean = -5 })
    if k.risk and S.rnd(10000) <= k.risk * 2 then
      Hero.fx({ health = -25 }, 'work')
      S.news({ 'Несчастный случай на работе. Вы пострадали.', 'An accident at work. You are hurt.' }, h.town)
      return L('Несчастный случай на работе! Вы пострадали.', 'An accident at work! You are hurt.')
    end
    return S.F(L('Смена отработана. К получке: {1}.', 'The shift is done. Due on pay day: {1}.'), S.money(job.due))
  end })
A.ODD = 45
act('odd', 'work', {'Подработать полдня','Half a day of odd work'}, { tag = 'odd', mins = 240, tire = 30, to = 540, once = true,
  test = function(h, t, i)
    local k = Town.at(t, i)
    if k.season and S.winter() then return L('Зимой здесь подработки нет.', 'There is no odd work here in winter.') end
    if S.hash(S.st.seed, S.st.day, t.id * 1000 + i, 31) % 100 >= 60 then return L('Сегодня рук хватает.', 'They have hands enough today.') end
  end,
  run = function(h, t, i)
    local k = Town.at(t, i)
    S.pay({ t.id, k.pub and 'gov' or 'biz' }, 'hero', A.ODD, 'wages')
    Hero.fx({ food = -6, clean = -5 })
    return S.F(L('Заработано {1}.', 'Earned {1}.'), S.money(A.ODD))
  end })
-- x is a vacancy from Hero.vacancies: { plot, tier }
act('apply', 'work', {'Попроситься на место','Ask for the post'}, { mins = 60, week = true, to = 660,
  test = function(h, t, i, x)
    local open
    for _, v in ipairs(Hero.vacancies(t)) do if v.plot == x.plot and v.tier == x.tier then open = true end end
    if not open then return L('Места уже нет.', 'The post is gone.') end
    if h.job and h.job.town == t.id and h.job.plot == x.plot and h.job.tier == x.tier then return L('Вы здесь и работаете.', 'This is the post you hold.') end
    if h.tried[x.plot * 10 + x.tier] then return L('Вам уже отказали. Приходите через неделю.', 'You have been refused already. Come back in a week.') end
    return Hero.unfit(x.tier)
  end,
  run = function(h, t, i, x)
    local w, _, j = Town.labour(t)
    local chance = (j > w and 90 or 55) - (x.tier - 1) * 15 + h.skill // 3 - (h.clean < 30 and 30 or 0) + ((h.dress or 0) > 50 and 15 or 0) + Hero.q(5) * 4 + Hero.q(6) * 2 - Hero.marked() + (h.hasRec and 10 or 0)
    if S.rnd(100) > chance then
      h.tried[x.plot * 10 + x.tier] = true
      return L('Отказали: взяли другого.', 'Refused: they took someone else.')
    end
    if h.job then Hero.lose({ 'Вы ушли с прежнего места.', 'You have left your old post.' }) end
    Hero.hire(t, x.plot, x.tier)
    return S.F(L('Вас взяли: {1}, {2}. Плата {3} в неделю. Смена с 6 до 9 утра, шесть дней.', 'You are taken on: {1}, {2}. Pay {3} a week. Shifts start between 6 and 9, six days.'),
      S.T(Town.at(t, x.plot).name), S.T(K.tier[x.tier].name), S.money(Hero.pay(t, x.tier)))
  end })
act('raise', 'work', {'Просить повышения','Ask for promotion'}, { job = true, mins = 30, week = true, to = 660,
  test = function(h, t)
    local job = h.job
    local k = Town.at(t, job.plot)
    local nxt
    for c in k.tiers:gmatch('%d') do if tonumber(c) > job.tier and not nxt then nxt = tonumber(c) end end
    if not nxt then return L('Выше здесь расти некуда.', 'There is nowhere higher to rise here.') end
    if S.st.day - job.asked < 28 and job.asked > 0 then return L('Вы недавно просили. Подождите месяц.', 'You asked not long ago. Wait a month.') end
    return Hero.unfit(nxt)
  end,
  run = function(h, t)
    local job = h.job
    local k = Town.at(t, job.plot)
    local nxt
    for c in k.tiers:gmatch('%d') do if tonumber(c) > job.tier and not nxt then nxt = tonumber(c) end end
    job.asked = S.st.day
    if S.rnd(100) > 25 + (h.skill - K.tier[nxt].skill) then return L('Пока нет: «Поработайте ещё».', 'Not yet: "Work on a while."') end
    job.tier = nxt
    return S.F(L('Повышение! Теперь вы {1}, плата {2} в неделю.', 'Promoted! You are now a {1}, pay {2} a week.'), S.T(K.tier[nxt].name), S.money(Hero.pay(t, nxt)))
  end })
act('quit', 'work', {'Уволиться','Leave the job'}, { job = true,
  run = function() Hero.lose({ 'Вы уволились.', 'You have left your job.' }); return L('Вы уволились.', 'You have left your job.') end })

-- Home ----------------------------------------------------------------------------------------------------------
-- x is the plot of a home with room in it
act('rent', 'home', {'Снять жильё','Rent a room'}, { mins = 60,
  cost = function(t, i) return 0 end,
  test = function(h, t, i, x)
    if not (x and Town.isOpen(t, x)) then return L('Такого дома нет.', 'There is no such house.') end
    local k = Town.at(t, x)
    if not Town.roomAt(t, x) then return L('В этом доме нет места.', 'There is no room in this house.') end
    if h.home and h.home.town == t.id and h.home.plot == x then return L('Вы здесь и живёте.', 'This is where you live.') end
    if h.cash < Town.rent(t, k, x) then return S.F(L('Плата за первую неделю — {1}.', 'The first week costs {1}.'), S.money(Town.rent(t, k, x))) end
  end,
  run = function(h, t, i, x)
    local k = Town.at(t, x)
    S.pay('hero', { t.id, 'biz' }, Town.rent(t, k, x), 'rent')
    h.home = { town = t.id, plot = x, rent = true, owe = 0 }
    return S.F(L('Вы сняли жильё: {1}. Плата {2} по понедельникам.', 'You have rented: {1}. {2} is due every Monday.'), S.T(k.name), S.money(Town.rent(t, k, x)))
  end })
A.PRICE = function(k) return K.cost(k) // (k.cap > 8 and 8 or 1) end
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
    h.home = { town = t.id, plot = x, own = true }
    return S.F(L('Теперь это ваш дом: {1}. Платить за жильё больше не нужно.', 'This house is yours now: {1}. No more rent to pay.'), S.T(k.name))
  end })
act('sell_home', 'home', {'Продать дом','Sell the house'}, { home = true, mins = 120, week = true, to = 660,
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
act('leave_home', 'home', {'Съехать','Move out'}, {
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
-- x is 'hut' or 'house', or { kind, plot } to build on a chosen empty plot or in place of a ruin
local function site(t, x)
  local id, at = x, nil
  if type(x) == 'table' then id, at = x[1], x[2] end
  return K.list[K.by[id] or 0], at
end
act('build_home', 'home', {'Построить свой дом','Build a house of your own'}, { tag = 'office', mins = 120, week = true, to = 660,
  test = function(h, t, i, x)
    local k, at = site(t, x)
    if not k or k.cap == 0 or k.cap > 8 then return L('Такой дом самому не построить.', 'Such a house cannot be built by one man.') end
    if at then
      local p = t.plots[at]
      if not p or not (p == 0 or Town.condOf(p) == 0 and Town.ownerOf(p) ~= 1) then return L('Этот участок занят.', 'This plot is taken.') end
    elseif Town.scan(t).free == 0 then return L('В городе нет свободной земли.', 'There is no free land in the town.') end
    local sum = Town.cost(t, k) + Town.land(t)
    if h.cash < sum then return S.F(L('Участок и стройка стоят {1}.', 'The plot and the building cost {1}.'), S.money(sum)) end
  end,
  run = function(h, t, i, x)
    local k, at = site(t, x)
    S.pay('hero', { t.id, 'gov' }, Town.land(t), 'land')
    S.pay('hero', { t.id, 'biz' }, Town.cost(t, k), 'build')
    Town.build(t, K.by[k.id], false, 2, at)
    return S.F(L('Участок ваш. Дом будет готов через {1} нед.', 'The plot is yours. The house will be ready in {1} weeks.'), K.weeks(k))
  end })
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
act('sell', 'own', {'Продать здание','Sell the building'}, { mins = 120, week = true, to = 660,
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
act('repair', 'own', {'Ремонт','Repairs'}, { mins = 60, week = true, to = 660,
  test = function(h, t, i, x)
    local k, p = Town.at(t, x or 0)
    if not k or Town.ownerOf(p) ~= 2 then return L('Чинить можно только своё.', 'You can only mend what is yours.') end
    if Town.condOf(p) == 0 then return L('Руины не починить: только снести.', 'Ruins cannot be mended, only pulled down.') end
    if Town.condOf(p) >= 10 then return L('Чинить нечего.', 'Nothing to mend.') end
    if h.cash < Town.fix(t, x) then return S.F(L('Ремонт стоит {1}.', 'The repairs cost {1}.'), S.money(Town.fix(t, x))) end
  end,
  run = function(h, t, i, x)
    local k, p = Town.at(t, x)
    S.pay('hero', { t.id, 'biz' }, Town.fix(t, x), 'repair')
    local cond = Town.condOf(p) + 1
    p = Town.setCond(p, cond)
    local opened = Town.stageOf(p) == 2 and cond >= 3
    if opened then p = p & ~(3 << 6) & ~(255 << 8) end
    t.plots[x] = p
    Town.touch(t)
    return S.F(opened and L('Состояние {1} из 10. Здание снова открыто.', 'Condition {1} of 10. The building is open again.') or L('Состояние {1} из 10.', 'Condition {1} of 10.'), cond)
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
    h.home = { town = t.id, plot = x, own = true }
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
