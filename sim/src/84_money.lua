-- The hero's money: the bank and its loans, the exchange, the owners of buildings and the bargaining with them,
-- the notices, the journalist of the town paper, and the town's own purse (gifts, a mayor's theft and flight).
-- Carried over from the old game (src/38_stock, 39_owner, 53_purse, the bank of 09_edu_law) onto the new rules:
-- every sum goes through S.pay; a loan and a paper are bought from the rest of the country ('world'), interest goes
-- to the town of the bank, dividends come out of the till of the plant's own town and are skipped when it is empty.
-- The state is S.st.mon: ln loans { k, p, r, w, s, t, at }, a papers, own[i] = { n, b }, ipo[key] = { s, m },
-- o[town * 1000 + plot] = a deal with an owner, j[town] = the journalist, g[town] = given to the town.
local S = Sim
local L, T, F, K, W, Town, Hero, A, U, P, Scene = S.L, S.T, S.F, S.K, S.W, S.Town, S.Hero, S.A, S.U, S.People, S.Scene
local scr, hash, clamp, money, pay = U.screens, S.hash, S.clamp, S.money, S.pay
local min, max = math.min, math.max
local RATE = 40
local M = {}
S.Money = M
local function mon()
  local s = S.st
  local m = s.mon
  if not m then m = { ln = {}, own = {}, ipo = {}, o = {}, j = {}, g = {} }; s.mon = m end
  return m
end
local function hero() return S.st.hero end
local function fame(id, n) local h = hero(); h.fame = h.fame or {}; h.fame[id] = (h.fame[id] or 0) + (n or 0); return h.fame[id] end
local function sums(s) return S.Story.sums(s) end
local function spend(mins)
  local st = S.st
  if st.min + mins > S.DAY then S.note(L('Сегодня уже не успеть.', 'Too late for that today.')); return false end
  st.min = st.min + mins
  return true
end
-- a chance is told in words, never as a number
local function odds(n)
  return n >= 70 and L('почти наверняка', 'almost certain') or n >= 50 and L('скорее да', 'likely') or n >= 30 and L('как повезёт', 'a toss-up')
    or n >= 15 and L('вряд ли', 'unlikely') or L('почти без шансов', 'next to no chance')
end
local function hit(n) return S.rnd(100) <= n end
local function ask(title, text, label, fn) U.go('m_sure', { title, text, label, fn }) end
scr.m_sure = function(a)
  if not a then return { { 'h', L('Дела', 'Affairs') } } end
  return { { 'h', a[1] }, { 't', a[2] }, { 'gap', 8 }, { 'b', a[3], function() U.back(); a[4]() end }, { 'b', L('Нет', 'No'), function() U.back() end } }
end
local function ab(id, x, label, sub, after)
  local a = A.by[id]
  return { 'b', label or T(a.name), function()
    local ok = A.run(a, nil, x)
    if hero().dead then S.forget(); U.home('dead') elseif ok and after then after() end
  end, sub, A.can(a, nil, x) }
end
local function person(key, salt)
  local r = hash(S.st.seed, key, salt)
  return { f = r % 5 < 2, n = r // 5 % 12 + 1, s = r // 60 % 16 + 1, age = 30 + r // 960 % 41, tm = r // 39360 % 4 + 1 }
end
local function fameWord(id)
  local n = fame(id)
  return n >= 50 and L('вас здесь любят', 'you are loved here') or n >= 15 and L('о вас говорят хорошо', 'people speak well of you') or n > -15 and L('вас почти не знают', 'hardly anybody knows you')
    or n > -50 and L('о вас говорят дурное', 'people speak ill of you') or L('вас здесь боятся', 'you are feared here')
end
local function face(b, q, l1, l2, l3)
  b[#b + 1] = { 'img', 104, function(g, x, y)
    S.Face.who(g, x, y, 0.85, q)
    U.bold(x + 104, y + 6, F(L('{1} лет', '{1} years old'), q.age), 19); U.text(x + 104, y + 34, l1, 17)
    if l2 then U.text(x + 104, y + 58, l2, 16) end
    if l3 then U.text(x + 104, y + 80, l3, 16) end
  end }
end

-- The lines that are only read when their page is open
local TX = S.data({
  stage = { {'платежи в срок','on time'}, {'просрочка','overdue'}, {'второе письмо банка','second notice'}, {'удержание из жалованья','wage garnishment'}, {'решение суда','court order'} },
  brand = { {'Заря','Dawn'}, {'Прогресс','Progress'}, {'Титан','Titan'}, {'Братья Линд','Lind Brothers'}, {'Север','North'}, {'Феникс','Phoenix'}, {'Орион','Orion'}, {'Надежда','Hope'}, {'Гранит','Granite'}, {'Меркурий','Mercury'}, {'Атлант','Atlas'}, {'Рассвет','Sunrise'} },
  coin = { {'крона','crown'}, {'лира','lira'}, {'талер','thaler'}, {'франк','franc'}, {'динар','dinar'}, {'песо','peso'}, {'дукат','ducat'}, {'марка','mark'} },
  good = { {'получил заказ от флота','won an order from the navy'}, {'нанял ночную смену','hired a night shift'}, {'выпустил новинку, её раскупили до обеда','made a novelty, sold out before noon'}, {'расплатился с долгами','paid off its debts'} },
  bad = { {'пожар на складе','a fire in the warehouse'}, {'директор уехал и не оставил адреса','the director left no address'}, {'партию вернули целиком','a whole batch was sent back'}, {'рабочие остановили станки','the workers stopped the machines'} },
  temper = { {'жадный: любит цифры','greedy: loves figures'}, {'упрямый: это дом его деда','stubborn: it was his grandfather\'s'}, {'добрый: слушает людей','kind: listens to people'}, {'робкий: боится темноты','timid: afraid of the dark'} },
  hi = { {'«Опять покупатель? Садитесь. Считать будем вслух».','"Another buyer? Sit down. We shall count aloud."'}, {'«Если вы насчёт продажи, то до свидания. Если насчёт чая, то здравствуйте».','"If it is about selling, goodbye. If it is about tea, good day."'}, {'«Заходите. Осторожно, кошка».','"Come in. Mind the cat."'}, {'«Вы от кого? Ни от кого? Это ещё страшнее».','"Who sent you? Nobody? That is even worse."'} },
  coax = { {'«Красиво говорите. Я прямо слышу, как дорожает».','"You speak well. I can hear the price going up."'}, {'«Здесь дед умер, отец родился, а я обедаю. Нет».','"My grandfather died here, my father was born here and I am having dinner. No."'}, {'«Простите. Я к этим стенам привык больше, чем к людям».','"Forgive me. I am used to these walls more than to people."'}, {'«Мне надо посоветоваться с мамой». Мама сказала нет.','"I must ask my mother." Mother said no.'} },
  pro = { {'«{1}: человек, который вернул зонт»','"{1}: the one who returned the umbrella"'}, {'«Город держится на таких, как {1}»','"The town rests on people like {1}"'}, {'«{1} кормит голубей и, кажется, нас всех»','"{1} feeds the pigeons and, it seems, all of us"'}, {'«Интервью с {1}: о хлебе, совести и погоде»','"{1} on bread, conscience and the weather"'} },
  con = { {'«Откуда деньги, {1}?»','"Where is the money from, {1}?"'}, {'«{1} и тень на заборе»','"{1} and the shadow on the fence"'}, {'«Семь вопросов, на которые {1} не ответит»','"Seven questions {1} will not answer"'}, {'«Вчера {1} не поздоровался с памятником»','"{1} did not greet the monument yesterday"'} },
  serv = { { 'care', {'Больницы','Hospitals'} }, { 'edu', {'Школы и вузы','Schools'} }, { 'safe', {'Полиция, пожарные','Police and fire'} }, { 'clean', {'Вода и уборка','Water and streets'} } },
  care = { { {'Врачи','Doctors'}, 42, 22 }, { {'Медсёстры, санитары','Nurses, orderlies'}, 30, 9 }, { {'Лекарства и бинты','Medicines, bandages'}, 16, 0 }, { {'Ремонт, отопление, еда','Repairs, heating, food'}, 12, 0 } },
  edu = { { {'Учителя','Teachers'}, 62, 13 }, { {'Сторожа, уборка','Caretakers'}, 12, 6 }, { {'Книги, отопление, ремонт','Books, heating, repairs'}, 26, 0 } },
  safe = { { {'Полицейские','Policemen'}, 48, 11 }, { {'Пожарные','Firemen'}, 26, 10 }, { {'Машины, форма, рации','Cars, uniforms, radios'}, 26, 0 } },
  clean = { { {'Слесари, инженеры','Fitters, engineers'}, 28, 11 }, { {'Дворники, мусорщики','Sweepers, dustmen'}, 34, 6 }, { {'Трубы, насосы, грузовики','Pipes, pumps, lorries'}, 38, 0 } },
  gift = { { 'town', {'Казна','Treasury'}, {'Город решит сам, на что потратить. Это видно по дорогам.','The town decides what to spend it on. The roads will show.'} },
    { 'care', {'Больница','Hospital'}, {'Лекарства, врачи, койки. Больницу починят на ваши деньги.','Medicines, doctors, beds. The hospital is mended with your money.'}, {'Купили бинты и градусник. Градусник подписали вашим именем.','They bought bandages and a thermometer. Your name is on the thermometer.'} },
    { 'edu', {'Школы','Schools'}, {'Книги, печи, учителя. Школу починят на ваши деньги.','Books, stoves, teachers. The school is mended with your money.'}, {'Купили глобус. На нём уже ищут, откуда вы.','They bought a globe. They are looking for where you come from.'} },
    { 'clean', {'Парки','Parks'}, {'Деревья, дворники, чистая вода. Городское здание починят на ваши деньги.','Trees, sweepers, clean water. A town building is mended with your money.'}, {'Посадили липу. Первая собака уже одобрила.','They planted a lime tree. The first dog has approved it.'} },
    { 'poor', {'Бедным','The poor'}, {'Супная кухня и уголь на зиму. Благодарят не все, но помнят все.','A soup kitchen and coal for winter. Not all say thanks, but all remember.'} } },
  rank = { { 50, {'имя на табличке','your name on a plaque'} }, { 500, {'почётный гражданин','an honorary citizen'} }, { 5000, {'улица вашего имени','a street named after you'} } },
  way = { { {'Ночной поезд, чужой паспорт','A night train, a false passport'}, 66, {'Паспорт на имя человека с усами. Усы придётся отрастить.','The passport belongs to a man with a moustache. You will have to grow one.'}, {'Пограничник посмотрел на паспорт, на вас и спросил, где усы. Деньги забрали.','The guard looked at the passport, at you, and asked where the moustache was. The money is taken.'} },
    { {'Лодка контрабандистов','A smugglers\' boat'}, 84, {'Надёжно, но возьмут шестую часть всего, что при вас.','Reliable, but they take a sixth of all you carry.'}, {'Лодка села на мель под прожектором. Деньги забрали.','The boat ran aground under a searchlight. The money is taken.'} },
    { {'Официальный визит','An official visit'}, 78, {'Бесплатно и с оркестром. Если вас ещё ни в чём не подозревают.','Free and with a band. If nobody suspects you yet.'}, {'Оркестр играл, пока чемодан открывали. Деньги забрали.','The band played while the suitcase was opened. The money is taken.'} } },
})

-- ------------------------------------------------------------------------------------------------ the bank
local KIND = { g = {'Кредит','Loan'}, s = {'Учебный заём','Student loan'}, b = {'Кредит на дело','Business loan'}, h = {'Ипотека','Mortgage'} }
local function loanOf(k) for _, l in ipairs(mon().ln) do if l.k == k then return l end end end
-- How much the bank trusts this person with: eight weekly incomes, more against property
function M.limit()
  local h, t = hero(), Hero.town()
  local lim, own = h.job and Hero.pay(S.st.towns[h.job.town], h.job.tier) * 8 or S.st.civ and S.st.civ.of and 1240 * 8 or 0, false
  for i = 1, #t.plots do if t.plots[i] >> 16 & 3 == 2 then own = true; lim = lim + Town.price(t, i) // 4 end end
  for _, l in ipairs(mon().ln) do if l.k ~= 's' then lim = lim - l.p end end
  if h.traits and h.traits.record then lim = lim // 2 end
  if own and lim < 1000 * RATE then lim = 1000 * RATE end
  return clamp(lim, 0, 4000000) // 1000 * 1000
end
local function borrow(k, sum, rate, wk, at)
  local m = mon()
  pay('world', 'hero', sum, 'loan')
  m.ln[#m.ln + 1] = { k = k, p = sum, r = rate, w = wk, s = 0, t = hero().town, at = at }
end
local function closed(m, n)
  table.remove(m.ln, n)
  S.news({ 'Долг банку выплачен.', 'The debt to the bank is paid off.' }, 0)
end
local function repay(n, sum)
  local m, h = mon(), hero()
  local l = m.ln[n]
  sum = min(sum, l.p)
  if h.cash < sum then return S.note(S.F(L('Нужно {1}.', 'You need {1}.'), money(sum))) end
  pay('hero', 'world', sum, 'loan')
  l.p = l.p - sum
  if l.p <= 0 then closed(m, n) end
end
-- the bank takes what stands as the pledge, then the dearest building, and the papers before that
local function seize(h, m, l)
  for i in pairs(m.own) do M.sell(i, false, true) end
  if h.cash < l.p then
    local bt, bi, bv
    for _, t in ipairs(S.st.towns) do
      for i = 1, #t.plots do
        if t.plots[i] >> 16 & 3 == 2 and not (h.home and h.home.town == t.id and h.home.plot == i) then
          local v = t.id * 1000 + i == l.at and 2000000000 or Town.price(t, i)
          if v > (bv or 0) then bt, bi, bv = t, i, v end
        end
      end
    end
    if bt then
      local name = Town.at(bt, bi).name
      A.by.sell.run(h, bt, nil, bi)
      S.news({ 'Банк продал за долги ваше здание: {1}.', 'The bank sold your building for the debt: {1}.' }, 0, name)
    end
  end
  local x = min(h.cash, l.p)
  if x > 0 then pay('hero', 'world', x, 'loan'); l.p = l.p - x end
end
local function loans(h, m)
  for n = #m.ln, 1, -1 do
    local l = m.ln[n]
    local int = l.p * l.r // 48000
    local due = min(l.w, l.p + int)
    if h.cash < due and h.cash + h.bank >= due then pay('bank', 'hero', due - h.cash, 'deposit') end
    l.p = l.p + int
    if h.cash >= due then
      pay('hero', { l.t, 'biz' }, min(int, due), 'interest'); pay('hero', 'world', due - min(int, due), 'loan')
      l.p, l.s = l.p - due, 0
    else
      l.s = min(5, l.s + 1)
      if l.s == 1 then S.news({ 'Просрочен платёж по кредиту: {1}.', 'Loan payment overdue: {1}.' }, 0, money(due))
      elseif l.s == 3 then S.news({ 'Банк будет удерживать четверть жалованья.', 'The bank will take a quarter of your wages.' }, 0)
      elseif l.s == 4 then S.news({ 'Судебное решение о взыскании долга', 'Court debt judgment issued' }, 0) end
      if l.s >= 4 then seize(h, m, l)
      elseif l.s == 3 then
        local x = min(h.cash, l.p)
        if x > 0 then pay('hero', 'world', x, 'loan'); l.p = l.p - x end
      end
      if l.s == 5 then fame(l.t, -3); Hero.fx({ mood = -6 }) end
    end
    if l.p <= 0 then closed(m, n) end
  end
end
local function pct(r) return r // 10 .. L(',', '.') .. r % 10 .. '%' end
scr.bank = function()
  local h, m, t = hero(), mon(), Hero.town()
  local here = Town.has(t, 'bank')
  local b = { { 'h', L('Банк', 'The bank') }, { 'r', L('На счёте', 'On deposit'), money(h.bank) .. L(' · 2% в год', ' · 2% a year') } }
  if here then
    if h.cash > 0 then b[#b + 1] = ab('put', h.cash, L('Положить всё: ', 'Put in everything: ') .. money(h.cash)) end
    if h.bank > 0 then b[#b + 1] = ab('take', h.bank, L('Снять всё: ', 'Take out everything: ') .. money(h.bank)) end
  else b[#b + 1] = { 's', L('Банк есть только в городе.', 'Banks are only in towns.') } end
  if h.debt then
    b[#b + 1] = { 'r', L('Семейный долг', 'Family debt'), money(h.debt) }
    b[#b + 1] = { 'b', L('Внести ', 'Pay ') .. money(min(h.debt, 10 * RATE)), function() S.Story.repay() end }
  end
  for n, l in ipairs(m.ln) do
    b[#b + 1] = { 'r', T(KIND[l.k]), money(l.p) }
    b[#b + 1] = { 's', pct(l.r) .. L(' в год · ', ' a year · ') .. money(l.w) .. L('/нед · ', '/wk · ') .. T(TX:get('stage')[min(4, l.s) + 1]) }
    local part = min(l.p, max(25 * RATE, l.w * 4))
    b[#b + 1] = { 'g', { L('Внести ', 'Pay ') .. money(part), function() repay(n, part) end }, { L('Закрыть весь', 'Pay off'), function() repay(n, l.p) end } }
  end
  if #m.ln == 0 and not h.debt then b[#b + 1] = { 's', L('Кредитов у вас нет.', 'You have no loans.') } end
  if not here then return b end
  local lim = M.limit()
  b[#b + 1] = { 't', lim > 0 and F(L('Банк готов дать до {1} под 10,4% в год.', 'The bank offers up to {1} at 10.4% a year.'), money(lim))
    or L('Без работы, дела или дома банк даёт только учебный заём.', 'Without a job, business or house only a student loan is possible.') }
  local g = { 'g' }
  for k = 1, 3 do
    local amt = lim > 4000 * RATE and lim * k // 3000 * 1000 or lim >= 100 * RATE and ({ 100, 400, 1000 })[k] * RATE or k == 1 and lim or 0
    if amt > 0 and amt <= lim and not loanOf('g') then
      local wk = (amt * (amt > 4000 * RATE and 10 or 25) + 999) // 1000
      g[#g + 1] = { money(amt), function()
        ask(F(L('Взять кредит {1}?', 'Take a loan of {1}?'), money(amt)), F(L('Платёж {1} в неделю, 10,4% годовых. После трёх просрочек банк удерживает четверть жалованья.', 'Payment {1} a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'), money(wk)),
          L('Взять', 'Take it'), function() borrow('g', amt, 104, wk) end)
      end }
    end
  end
  if #g > 1 then b[#b + 1] = g elseif loanOf('g') then b[#b + 1] = { 's', L('Такой кредит у вас уже есть. Сначала погасите его.', 'You already have such a loan. Pay it off first.') } end
  local pal = h.job
  for _, p in ipairs(h.pp) do if p.rel >= 60 then pal = true end end
  b[#b + 1] = { 'b', sums(L('Учебный заём $120 · 7,5% · $8 в неделю', 'Student loan $120 · 7.5% · $8 a week')), function() borrow('s', 120 * RATE, 75, 8 * RATE) end, nil,
    loanOf('s') and L('Такой кредит у вас уже есть. Сначала погасите его.', 'You already have such a loan. Pay it off first.')
    or not pal and L('Для студенческого займа нужен поручитель (знакомый с доверием 60+) или доход', 'Student loan requires guarantor (trust 60+) or income') or nil }
  return b
end

-- ------------------------------------------------------------------------------------------------ the exchange
-- a paper: k 1 the state loan, 2 a plant of a real town, 3 a currency, 4 the fund, 5 the coin; c town or country,
-- u the kind of the works, b the brand, p price, v what it is worth, o what it was worth at first, x the day an
-- empty shell falls, s the day the hero saw the plant, r what he saw, h old prices
local function papers()
  local m, st = mon(), S.st
  local a = m.a
  if not a then
    a = { { k = 1, p = 1000, v = 1000, h = {} } }
    m.a = a
    for id, t in ipairs(st.towns) do
      local u = Town.count(t, 'plant') > 0 and K.by.plant or Town.count(t, 'factory') > 0 and K.by.factory or Town.count(t, 'mine') > 0 and K.by.mine
      if u and #a < 7 and hash(st.seed, id, 901) % 4 > 0 then
        local v = 320 + hash(st.seed, id, 902) % 40 * 40
        a[#a + 1] = { k = 2, c = id, u = u, b = (#a + st.seed) % 12 + 1, p = v * (70 + hash(st.seed, id, 903) % 70) // 100, v = v, o = v, h = {} }
      end
    end
    if a[3] then a[3].x = st.day + 60 + S.rnd(490) end
  end
  local y, has = S.year(), {}
  for _, q in ipairs(a) do has[q.k] = true end
  if y >= 1971 and not has[3] then
    for c = 1, min(4, st.nn or 1) do
      local v = 500 + hash(st.seed, c, 905) % 30 * 120
      if c ~= W.natOf(st.towns[1]) then a[#a + 1] = { k = 3, c = c, p = v, v = v, h = {} } end
    end
  end
  if y >= 1976 and not has[4] then a[#a + 1] = { k = 4, p = 2000, v = 2000, h = {} } end
  if y >= 2010 and not has[5] then a[#a + 1] = { k = 5, p = 360, v = 360, h = {} } end
  return a
end
local function brand(q) return TX:get('brand')[q.b] end
local function nameOf(q)
  if q.k == 2 then return '«' .. T(brand(q)) .. '»' end
  if q.k == 3 then return T(TX:get('coin')[(q.c - 1) % 8 + 1]) .. ' · ' .. W.natName(q.c) end
  return q.k == 1 and L('Государственный заём', 'State loan') or q.k == 4 and L('Фонд всего рынка', 'Whole market fund') or L('Цифровая монета', 'Digital coin')
end
local function about(q)
  if q.k == 2 then return T(K.list[q.u].name) .. ', ' .. Town.name(S.st.towns[q.c]) end
  return q.k == 3 and L('валюта', 'currency') or q.k == 1 and L('4% в год, цена почти не ходит', '4% a year, a steady price') or q.k == 4 and L('понемногу от каждого завода', 'a little of every plant')
    or L('держится на честном слове', 'rests on a word of honour')
end
-- where the orders are given: a bank of a big town, a wire to the broker, later a telephone in the pocket. In thousandths
local function fee()
  local t = Hero.town()
  if S.year() >= 1998 then return 3 end
  if Town.has(t, 'bank') then return Town.pop(t) >= 1500 and 10 or 25 end
  if S.year() >= 1905 and Town.has(t, 'mail') then return 25 end
end
local function worthOf(q, n) return n * q.p // 1000 * 1000 + n * q.p % 1000 end
function M.buy(i, cash)
  local m, h, f = mon(), hero(), fee()
  local q = m.a[i]
  if not f or q.dead then return S.note(L('Отсюда до маклера не достучаться.', 'No broker can be reached from here.')) end
  local o = m.own[i] or { n = 0, b = 0 }
  local unit = q.p * (1000 + f)
  local n = min(min(cash, h.cash, 400000) * 1000 // unit, 320000 // q.p - o.n)
  if n < 1 then return S.note(L('Не хватает даже на одну, или столько вам не продадут.', 'Not enough for a single one, or no more are sold to you.')) end
  local c = (n * unit + 999) // 1000
  pay('hero', 'world', c, 'stock')
  o.n, o.b = o.n + n, o.b + c
  m.own[i] = o
  S.note(F(L('Куплено: {1} шт. за {2}.', 'Bought: {1} for {2}.'), n, money(c)))
end
function M.sell(i, half, force)
  local m, f = mon(), fee()
  local q, o = m.a[i], m.own[i]
  if force then f = f or 25 end
  if not f or not o then return S.note(L('Продать сейчас нельзя.', 'Cannot sell now.')) end
  local n = half and max(1, o.n // 2) or o.n
  local v = n * q.p
  local got = v // 1000 * (1000 - f) + v % 1000 * (1000 - f) // 1000
  local base = n == o.n and o.b or o.b // 2
  pay('world', 'hero', got, 'stock')
  o.n, o.b = o.n - n, o.b - base
  if o.n < 1 then m.own[i] = nil end
  S.note(F(got >= base and L('Продано за {1}, прибыль {2}.', 'Sold for {1}, profit {2}.') or L('Продано за {1}, убыток {2}.', 'Sold for {1}, loss {2}.'), money(got), money(math.abs(got - base))))
end
local function seen(q)
  if not q.s or S.st.day - q.s > 120 then return L('Акции в газете одно, а завод другое. Съездите и посмотрите сами.', 'Shares in the paper are one thing, the plant is another. Go and see for yourself.') end
  if q.r == 0 then return L('Вы видели: свежие ворота, вывеска, за ними пустырь и сторож. Станки нарисованы на заборе.', 'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.') end
  return q.r >= 115 and L('Вы видели: три смены, очередь грузовиков, в столовой смеются. Акции стоят дешевле завода.', 'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')
    or q.r <= 87 and L('Вы видели: половина цехов под замком, директор с новым автомобилем. Акции переоценены.', 'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
    or L('Вы видели: обычный завод, обычный дым. Цена честная.', 'You saw an ordinary plant and ordinary smoke. The price is fair.')
end
local function fall(m, i, q)
  q.p, q.v, q.x, q.dead = 4, 4, nil, true
  m.nw = { S.st.day, i, 9 }
end
-- a sum out of a real till: nothing is paid when the till is empty
local function give(acc, sum)
  if sum <= 0 or S.st.towns[acc[1]][acc[2]] < sum then return 0 end
  pay(acc, 'hero', sum, 'dividend')
  return sum
end
local function market(m)
  local a, st = m.a, S.st
  local wk = st.day // 7
  local function d(i, s, n) return hash(st.seed, wk, i * 8 + s) % n + 1 end
  local crash = d(0, 0, 420) == 1
  local sum, cnt = 0, 0
  for i, q in ipairs(a) do
    local was, k = q.p, q.k
    if k == 2 and not q.dead then
      local t = st.towns[q.c]
      local c = Town.scan(t)
      local tv = q.o * ((c.n[q.u] or 0) == 0 and 50 or 70 + (c.jobs > 0 and (t.emp or 0) * 30 // c.jobs or 0)) // 100
      q.v = max(24, q.v + (tv - q.v) // 40 + q.v * (d(i, 1, 41) - 21) // 2000)
      if d(i, 2, 60) == 1 then
        local up = d(i, 3, 2) == 1
        q.v, q.p = q.v * (up and 115 or 85) // 100, q.p * (up and 108 or 92) // 100
        m.nw = { st.day, i, up and d(i, 4, 4) or 4 + d(i, 4, 4) }
        if next(m.own) then S.news({ '«{1}»: {2}', '"{1}": {2}' }, 0, brand(q), TX:get(up and 'good' or 'bad')[m.nw[3] - (up and 0 or 4)]) end
      end
      if q.x then
        q.p = q.p * 126 // 125 + 1
        if st.day > q.x then
          fall(m, i, q)
          if next(m.own) then S.news({ '«{1}»: завода не существовало. Были ворота и вывеска.', '"{1}": there was no plant. Only a gate and a sign.' }, 0, brand(q)) end
        end
      else q.p = q.p + (q.v - q.p) // 20 end
      if not q.dead then q.p = max(4, q.p * (975 + d(i, 5, 49)) // 1000); sum = sum + q.p * 1000 // q.o; cnt = cnt + 1 end
    elseif k == 3 then
      q.v = clamp((q.v * (995 + d(i, 1, 9)) + 500) // 1000, 100, 40000)
      if d(i, 2, 220) == 1 then q.v = q.v * 3 // 5; m.nw = { st.day, i, 10 } end
      q.p = max(50, q.p + (q.v - q.p) * 3 // 10 + d(i, 3, 21) - 11)
    elseif k == 5 then q.p = clamp(q.p * (856 + d(i, 1, 287)) // 1000, 20, 900000) end
    if crash and (k == 2 and not q.dead or k >= 4) then q.p = max(4, q.p * 62 // 100) end
    local hh = q.h
    hh[#hh + 1] = was
    if #hh > 24 then table.remove(hh, 1) end
  end
  for _, q in ipairs(a) do if q.k == 4 and cnt > 0 and m.mean then q.p = max(50, q.p * clamp(sum // cnt * 1000 // m.mean, 500, 1500) // 1000) end end
  m.mean = cnt > 0 and sum // cnt or nil
  if crash then
    m.nw = { st.day, 0, 11 }
    if next(m.own) then S.news({ 'Обвал на бирже. Маклеры считают, сколько стоит карандаш.', 'The exchange has crashed. Brokers are counting what a pencil costs.' }, 0) end
  end
  -- dividends four times a year: the state pays out of the capital's treasury, a plant out of the till of its town
  m.q = (m.q or 0) + 1
  if m.q >= 12 then
    m.q = 0
    local got, cap = 0, 1
    for id, t in ipairs(st.towns) do if t.cap and t.nat == W.natOf(Hero.town()) then cap = id end end
    for i, o in pairs(m.own) do
      local q = a[i]
      if q.k == 1 then got = got + give({ cap, 'gov' }, o.n * 10)
      elseif q.k == 2 and not q.dead and not q.x then got = got + give({ q.c, 'biz' }, o.n * q.v * 9 // 1000)
      elseif q.k == 4 and a[2] then got = got + give({ a[2 + wk % cnt].c, 'biz' }, o.n * q.p * 7 // 1000) end
    end
    if got > 0 then S.news({ 'Дивиденды и проценты: {1}.', 'Dividends and interest: {1}.' }, 0, money(got)) end
  end
end
local function nwLine(m)
  local e = m.nw
  local q = e and m.a[e[2]]
  if not e or S.st.day - e[1] >= 14 then return end
  if e[3] == 11 then return L('Обвал на бирже. Маклеры считают, сколько стоит карандаш.', 'The exchange has crashed. Brokers are counting what a pencil costs.') end
  if e[3] == 10 then return nameOf(q) .. L(': курс обрушили указом, в пятницу вечером.', ': devalued by decree, on a Friday evening.') end
  if e[3] == 9 then return nameOf(q) .. L(': завода не существовало. Были ворота и вывеска.', ': there was no plant. Only a gate and a sign.') end
  return nameOf(q) .. ': ' .. T(TX:get(e[3] > 4 and 'bad' or 'good')[(e[3] - 1) % 4 + 1])
end
local function chart(g, q, x, y, w, h)
  local hh, lo, hi = q.h, q.p, q.p
  for _, v in ipairs(hh) do lo, hi = min(lo, v), max(hi, v) end
  if (hi - lo) * 16 < q.p then lo, hi = lo - q.p // 20 - 1, hi + q.p // 20 + 1 end
  local n, pts = #hh + 1, {}
  for k = 1, n do
    local v = hh[k] or q.p
    pts[#pts + 1] = x + (k - 1) * w // max(1, n - 1); pts[#pts + 1] = y + h - (v - lo) * h // (hi - lo)
  end
  if n > 1 then g:polyline(pts) end
end
local function change(q)
  local o = q.h[max(1, #q.h - 3)] or q.p
  local n = (q.p - o) * 100 // max(1, o)
  return (n > 0 and '+' or '') .. n .. '%'
end
local function mine(t, i) local h = hero(); return t.plots[i] >> 16 & 3 == 2 and not (h.home and h.home.town == t.id and h.home.plot == i) end
local tab = 1
scr.stock = function()
  local m, t = mon(), Hero.town()
  local a = papers()
  local sum = 0
  for i, o in pairs(m.own) do sum = sum + worthOf(a[i], o.n) end
  local b = { { 'h', L('Биржа', 'The exchange') }, { 's', L('акции, займы, валюта', 'shares, loans, currencies') },
    { 't', L('Ваши бумаги стоят ', 'Your papers are worth ') .. money(sum) }, { 'g' } }
  for k, name in ipairs{ L('Торги', 'Market'), L('Мои', 'Mine'), L('Свой выпуск', 'My issue') } do b[4][k + 1] = { name, function() tab = k; U.page = 1 end, tab == k } end
  if tab == 3 then
    local any
    for i = 1, #t.plots do
      if mine(t, i) then
        local key, w = t.id * 1000 + i, Town.price(t, i)
        local q = m.ipo[key]
        any = true
        b[#b + 1] = { 'r', T(Town.at(t, i).name), L('стоит ', 'worth ') .. money(w) .. (q and F(L(' · чужих акций {1}%', ' · sold {1}%'), q.s) or '') }
        if q then b[#b + 1] = { 'bar', L('Акционеры', 'Holders'), q.m, q.m >= 50 and L('рады', 'glad') or q.m >= 15 and L('ждут', 'wait') or L('злы', 'angry') } end
        local g = { 'g' }
        for _, s in ipairs{ 10, 25, 40 } do
          g[#g + 1] = { s .. '%', function()
            if w < 5000 * RATE then return S.note(F(L('Биржа берёт дело от {1}. Ваше тянет на {2}.', 'The exchange lists firms from {1}. Yours makes {2}.'), money(5000 * RATE), money(w))) end
            if (q and q.s or 0) + s > 80 then return S.note(L('Больше 80% продать нельзя.', 'No more than 80% can be sold.')) end
            local got = w // 100 * s * 92 // 100
            ask(F(L('Продать акции: {1}%?', 'Sell shares: {1}%?'), s), F(L('Вам {1}. Эта часть прибыли будет уходить людям каждую неделю.', 'You get {1}. This part of the profit will go to people every week.'), money(got)), L('Выпустить', 'Issue'), function()
              pay('world', 'hero', got, 'issue')
              local e = m.ipo[key] or { s = 0, m = 60 }
              e.s = e.s + s
              m.ipo[key] = e
              S.news({ '{1}: продано акций {2}%.', '{1}: shares sold {2}%.' }, 0, Town.at(t, i).name, e.s)
            end)
          end }
        end
        if q then
          local c = w // 100 * q.s * 11 // 10
          g[#g + 1] = { L('Выкупить', 'Buy back'), function()
            ask(L('Выкупить акции?', 'Buy the shares back?'), money(c) .. '.', L('Выкупить', 'Buy'), function()
              if hero().cash < c then return S.note(F(L('Нужно {1}.', 'You need {1}.'), money(c))) end
              pay('hero', 'world', c, 'issue'); m.ipo[key] = nil
            end)
          end }
        end
        b[#b + 1] = g
      end
    end
    if not any then b[#b + 1] = { 't', L('Когда у вас будет завод или магазин, часть его можно продать людям. Деньги сразу, зато прибылью придётся делиться, а больше половины отдать опасно: уволят.', 'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.') } end
    return b
  end
  local any
  for i, q in ipairs(a) do
    local o = m.own[i]
    if tab == 1 or o then
      any = true
      b[#b + 1] = { 'img', 64, function(g, x, y, w)
        U.round(x - 8, y, w + 16, 58)
        U.bold(x + 2, y + 6, nameOf(q), 18); U.text(x + 2, y + 32, o and L('у вас ', 'you hold ') .. o.n .. ' · ' .. money(worthOf(q, o.n)) or about(q), 15)
        chart(g, q, x + 270, y + 10, 70, 38)
        U.bold(x + 352, y + 6, money(q.p), 17); U.text(x + 352, y + 32, q.dead and L('пусто', 'void') or change(q), 16)
        U.hit(x - 8, y, w + 16, 58, function() U.go('paper', i) end)
      end }
    end
  end
  if not any then b[#b + 1] = { 't', L('Бумаг пока нет. Самые спокойные: государственный заём.', 'No papers yet. The calmest is the state loan.') } end
  local s = nwLine(m)
  if s then b[#b + 1] = { 's', s } end
  return b
end
scr.paper = function(i)
  local m, h, f = mon(), hero(), fee()
  local q = m.a and m.a[i or 0]
  if not q then return { { 'h', L('Биржа', 'The exchange') } } end
  local o = m.own[i]
  local b = { { 'h', nameOf(q) }, { 's', about(q) }, { 'img', 150, function(g, x, y, w)
    U.bold(x, y, money(q.p), 26); U.text(x + 200, y + 8, L('за месяц ', 'in a month ') .. change(q), 18)
    U.round(x - 2, y + 40, w + 4, 104); chart(g, q, x + 4, y + 48, w - 8, 88)
  end }, { 't', o and F(L('У вас {1} шт. на {2}, заплачено {3}', 'You hold {1} worth {2}, paid {3}'), o.n, money(worthOf(q, o.n)), money(o.b)) or L('У вас таких нет', 'You hold none') },
    { 's', f and L('Комиссия маклера ', 'Broker\'s fee ') .. pct(f) or L('Биржа в больших городах. Отсюда не торговать.', 'The exchange is in big towns. No trading from here.') } }
  if q.k == 2 and not q.dead then
    b[#b + 1] = { 't', seen(q) }
    b[#b + 1] = { 'b', L('Посмотреть завод · 2 ч', 'See the plant · 2 h'), function()
      if not spend(120) then return end
      q.s, q.r = S.st.day, q.x and 0 or q.v * 100 // q.p
      Hero.fx({ energy = -8 })
    end, nil, h.town ~= q.c and L('Завод в городе ', 'The plant is in ') .. Town.name(S.st.towns[q.c]) .. '.' or nil }
    if q.x and q.r == 0 and q.s and S.st.day - q.s <= 120 then
      b[#b + 1] = { 'b', L('Рассказать газете', 'Tell the paper'), function()
        fall(m, i, q)
        local t = Hero.town()
        pay(t.biz >= 60 * RATE and { t.id, 'biz' } or 'world', 'hero', 60 * RATE, 'story')
        fame(t.id, 10)
        S.note(sums(L('Газета вышла с фотографией забора. Вам $60 и известность +10.', 'The paper printed the photo of the fence. You get $60 and fame +10.')))
        S.news({ 'Вы разоблачили завод, которого не было: «{1}».', 'You exposed a plant that never was: "{1}".' }, 0, brand(q))
      end }
    end
  end
  if f and not q.dead then
    local g = { 'g' }
    for _, v in ipairs{ 25, 100, 500 } do g[#g + 1] = { L('На ', 'For ') .. money(v * RATE), function() M.buy(i, v * RATE) end } end
    b[#b + 1] = g
    b[#b + 1] = { 'b', L('Купить на всё: ', 'Buy for all: ') .. money(h.cash), function()
      ask(L('Вложить всё?', 'Put in everything?'), L('Есть и платить за жильё будет нечем, пока не продадите.', 'There will be nothing for food and rent until you sell.'), L('Купить', 'Buy'), function() M.buy(i, h.cash) end)
    end }
  end
  if o then b[#b + 1] = { 'g', { L('Продать половину', 'Sell half'), function() M.sell(i, true) end }, { L('Продать всё', 'Sell all'), function() M.sell(i) end } } end
  return b
end
-- shares of one's own building: the holders take their part of what it brings, and of what it is sold for
local sell0 = A.by.sell.run
A.by.sell.run = function(h, t, i, x)
  local m = mon()
  local key = t.id * 1000 + x
  local q = m.ipo[key]
  local due = q and Town.price(t, x) // 100 * q.s
  local out = sell0(h, t, i, x)
  if q then pay('hero', 'world', min(h.cash, due), 'issue'); m.ipo[key] = nil end
  m.o[key] = nil
  return out
end
local function holders(h, m)
  for key, q in pairs(m.ipo) do
    local t, i = S.st.towns[key // 1000], key % 1000
    if not mine(t, i) then m.ipo[key] = nil
    else
      local y = Town.yield(t, i)
      pay('hero', 'world', min(h.cash, y * q.s // 100), 'issue')
      q.m = clamp(q.m + (y > 0 and 1 or -3), 0, 100)
      if q.s > 50 and q.m < 15 then
        S.news({ '{1}: акционеры сняли вас с поста. Вам выплатили вашу долю.', '{1}: the shareholders removed you and paid you your part.' }, 0, Town.at(t, i).name)
        A.by.sell.run(h, t, nil, i)
      elseif hash(S.st.seed, S.st.day, key, 7) % 40 == 0 and t.id == h.town and Scene.waiting() == 0 then Scene.push('sx_meet', { key = key })
      end
    end
  end
end
local function mood(a, n) local q = mon().ipo[a.key]; if q then q.m = clamp(q.m + n, 0, 100) end end
Scene.def('sx_meet', { t = {'Собрание акционеров','The shareholders meet'},
  x = function(a) return T(Town.at(S.st.towns[a.key // 1000], a.key % 1000).name) .. L('. Сорок человек, у каждого по пять акций и по десять вопросов. Первый: почему на собрании нет бутербродов.', '. Forty people with five shares and ten questions each. The first: why are there no sandwiches.') end,
  o = { { function() return sums(L('Подать бутерброды · $10', 'Serve sandwiches · $10')) end, function(a)
      if hero().cash < 10 * RATE then S.note(sums(L('Нужно $10.', 'You need $10.'))); return false end
      pay('hero', { hero().town, 'biz' }, 10 * RATE, 'issue'); mood(a, 12)
      return L('Остальные вопросы сняли единогласно.', 'The other questions were dropped unanimously.') end },
    { {'Показать честный отчёт','Show an honest report'}, function(a) mood(a, hit(50) and 10 or -4); Hero.fx({ mood = -2 }); return L('Цифры читали вслух. Одна старушка нашла ошибку на цент.', 'The figures were read aloud. One old lady found an error of one cent.') end },
    { {'Пообещать золотые горы','Promise mountains of gold'}, function(a) mood(a, 16); Hero.fx({ mood = -5 }); return L('Аплодировали стоя. Теперь вам надо где-то взять горы.', 'They applauded standing. Now you must find the mountains.') end } } })
Scene.def('sx_tip', { t = {'Шёпот у кассы','A whisper at the desk'},
  x = function(a) return F(L('Маклер наклоняется: «{1}. Не спрашивайте откуда. Только завтра все узнают».', 'The broker leans over: "{1}. Do not ask how I know. Tomorrow everybody will."'), nameOf(mon().a[a.i])) end,
  o = { { function() return sums(L('Купить на $30', 'Buy for $30')) end, function(a)
      local q = mon().a[a.i]
      if hero().cash < 30 * RATE or not fee() or q.dead then S.note(sums(L('Нужно $30.', 'You need $30.'))); return false end
      q.p = q.p * (hit(45) and 125 or 80) // 100
      M.buy(a.i, 30 * RATE)
      return L('Вы купили. Маклер тоже: у вас.', 'You bought. So did the broker: from you.') end },
    { {'Поблагодарить и уйти','Thank him and leave'}, function() Hero.fx({ mood = 1 }); return L('К вечеру он шептал это уже всему залу.', 'By evening he was whispering it to the whole hall.') end } } })

-- ------------------------------------------------------------------------------------------------ owners
-- Every private building has an owner with a name, a face and a temper. What the notices sell is sold at the
-- price on the door; everybody else must be asked, and names a sum of his own that is never shown.
local price0 = Town.price
local function ad(t, i, p)
  local k = K.list[p & 63]
  return p >> 6 & 3 == 2 or k.cap > 0 and k.cap <= 8 and p >> 8 & 255 == 0 or hash(S.st.seed, t.id * 1000 + i, 954 + S.st.day // 56) % 5 == 0
end
local function owner(t, i)
  local k, p = Town.at(t, i)
  if not k or p >> 16 & 3 ~= 0 or p >> 6 & 3 == 1 or p >> 18 & 15 == 0 then return end
  local key = t.id * 1000 + i
  local q = person(key, 951)
  q.key, q.d, q.i, q.t, q.k, q.ad = key, mon().o[key] or {}, i, t, k, ad(t, i, p)
  return q
end
-- a deal changes the price of this one plot: the sum agreed on; and what was bought cheap is not sold dear at once
function Town.price(t, i)
  local v = price0(t, i)
  local m = S.st.mon
  local d = m and m.o[t.id * 1000 + i]
  if d then
    local own = (t.plots[i] or 0) >> 16 & 3
    if d.a and own == 0 then return d.a end
    if d.paid and own == 2 and (d.f or S.st.day - d.u < 336) and d.paid * 5 // 4 < v then return d.paid * 5 // 4 end
  end
  return v
end
-- the sum below which the owner only laughs. It is never shown
local function least(q)
  local d = q.d
  local kf = (q.ad and 100 or ({ 135, 180, 110, 115 })[q.tm]) * (100 - Hero.q(5) * 3) // 100 * (600 - clamp(fame(q.t.id), -60, 60)) // 600 * (100 - (d.m or 0)) // 100
  if d.f then kf = kf * 3 // 4 end
  return price0(q.t, q.i) // 100 * max(kf, d.f and 54 or 72)
end
local function keep(q) q.d.u = S.st.day; mon().o[q.key] = q.d; return q.d end
local function shut(q)
  local no = (q.d.no or 0) - S.st.day
  if no > 0 then S.note(L('Дверь закрыта. Попробуйте через дней: ', 'The door is closed. Try again in days: ') .. no .. '.'); return true end
end
local function coaxOdds(q) return clamp(({ 35, 18, 55, 45 })[q.tm] + Hero.q(5) * 8 + fame(q.t.id) // 5, 5, 90) end
local function pressOdds(q) return clamp(22 + ({ 0, -18, 5, 30 })[q.tm] + Hero.q(1) * 6 - fame(q.t.id) // 4, 5, 85) end
-- the hero names a sum; the owner answers by how far it is from the hidden one
local function bid(q, n)
  if shut(q) then return end
  if hero().cash < n then return S.note(L('У вас нет таких денег.', 'You do not have that much.')) end
  if not spend(20) then return end
  local d = keep(q)
  local r = n * 100 // max(1, least(q) // 100) // 100
  if r >= 100 then
    d.a, d.no, d.t = n, nil, nil
    S.note(r >= 160 and L('Рука протянулась раньше, чем вы договорили. «Согласен. Сегодня. Сейчас». Кажется, можно было дешевле.', 'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
      or F(L('Долгое молчание, вздох. «Ладно. Продам за {1}».', 'A long silence, a sigh. "All right. I will sell for {1}."'), money(n)))
    return true
  end
  d.t = (d.t or 0) + (r < 40 and 2 or 1)
  local left = (Hero.q(5) >= 2 and 4 or 3) - d.t
  local s = r < 40 and L('Громкий смех. «За это я продам вам ручку от двери. Одну».', 'Loud laughter. "For that I will sell you the door handle. One."') or r < 75 and L('«Мало. Вы торгуетесь или здороваетесь?»', '"Too little. Are you bargaining or saying hello?"')
    or L('Рука потянулась к перу и остановилась. «Почти. Ещё немного».', 'The hand reached for the pen and stopped. "Almost. A little more."')
  if left <= 0 then d.t, d.no = nil, S.st.day + 10; s = s .. L(' Разговор окончен на десять дней.', ' The talk is over for ten days.')
  else s = s .. L(' Можно назвать ещё раз: ', ' You may name another sum, times: ') .. left .. '.' end
  S.note(s)
  return left <= 0
end
-- an honest talk: the hidden sum goes down
local function coax(q)
  local d = q.d
  if shut(q) then return end
  if d.day == S.st.day then return S.note(L('Сегодня уже уговаривали. Завтра.', 'You have already tried today. Tomorrow.')) end
  if (d.m or 0) >= 15 then return S.note(L('Уступать больше некуда. Назовите сумму.', 'There is nothing more to give. Name a sum.')) end
  if not spend(60) then return end
  keep(q).day = S.st.day
  if hit(coaxOdds(q)) then
    d.m = (d.m or 0) + 5
    S.note(L('«Знаете, а мне одному тут и правда тяжело». Теперь согласится и на меньшие деньги.', '"You know, it is hard for me here alone." Now a smaller sum will do.'))
  else
    S.note(T(TX:get('coax')[q.tm]))
    if hit(25) then d.no = S.st.day + 5 end
  end
end
-- a threat: a crime. The court of the new game is not mine: one who is seen pays a fine on the spot
local function press(q)
  local d, h, id = q.d, hero(), q.t.id
  if shut(q) then return end
  if d.f then return S.note(L('Здесь вас уже боятся. Назовите сумму.', 'You are already feared here. Name a sum.')) end
  if not spend(60) then return end
  keep(q)
  if hit(pressOdds(q)) then
    d.a, d.f = nil, 1
    fame(id, -5)
    return S.note(L('Газету складывали долго, руки дрожали. «Хорошо. Назовите вашу цену».', 'The paper was folded for a long time, with shaking hands. "Very well. Name your price."'))
  end
  d.no = S.st.day + 30
  local s = fame(id) >= 25 and L('«Вы? Да вас вся улица знает, вы кошек снимаете с крыш. Идите домой».', '"You? The whole street knows you, you take cats down from roofs. Go home."')
    or q.tm == 2 and L('Со стены сняли ружьё и попросили повторить громче.', 'A gun was taken from the wall and you were asked to say it louder.') or L('«Вон». Дверь закрылась, за ней щёлкнул телефон.', '"Out." The door closed, and behind it a telephone clicked.')
  fame(id, -3)
  if hit(26 + (h.fame[id] < 0 and 10 or 0)) then
    local fine = min(h.cash, 60 * RATE)
    if fine > 0 then pay('hero', { id, 'gov' }, fine, 'fine') end
    Hero.fx({ mood = -20 })
    S.news({ 'Суд: {1}. Штраф {2}.', 'The court: {1}. A fine of {2}.' }, 0, { 'Угрозы и вымогательство', 'Threats and extortion' }, money(fine))
    s = s .. L(' Будет суд.', ' There will be a trial.')
  end
  S.note(s)
end
-- a notice or an agreed sum opens the sale; the purchase closes the deal and remembers what was paid
for _, id in ipairs{ 'buy', 'buy_home' } do
  local a = A.by[id]
  local test, run = a.test, a.run
  a.test = function(h, t, i, x)
    local q = id == 'buy' and x and owner(t, x)
    if q and not (q.d.a or q.ad) then return L('Хозяин объявления не давал. Спросите его самого: кнопка «Хозяин» на странице здания.', 'The owner has put up no notice. Ask him yourself: the Owner button on the page of the building.') end
    return test(h, t, i, x)
  end
  a.run = function(h, t, i, x)
    local m, key = mon(), t.id * 1000 + x
    local d = m.o[key]
    local v = d and d.a and price0(t, x)
    local out = run(h, t, i, x)
    m.o[key] = v and d.a < v * 4 // 5 and { paid = d.a, u = S.st.day, f = d.f } or nil
    return out
  end
end
-- Buying on credit, one way for every purchase: a home on a mortgage (a fifth of one's own, the rest at 6% over
-- about nine years), a business, a works or a building to let on a business loan (two fifths of one's own, the rest
-- at 8%). The bank lends the sum, the purchase is made as usual, and the loan stays only if it went through; what
-- was bought stands as the pledge. kind 'h' or 'b'
local TERMS = { h = { 80, 60, 30 }, b = { 60, 80, 75 } } -- per cent lent, rate in tenths of a per cent, weekly in 0.01%
local function lent(kind, cost) return cost * TERMS[kind][1] // 100 end
function M.own(kind, cost) return cost - lent(kind, cost) end
local function weekly(kind, n) return (n * TERMS[kind][3] + 9999) // 10000 end
function M.credit(kind, cost, fn, key)
  local h = hero()
  local n = lent(kind, cost)
  local before = h.cash
  pay('world', 'hero', n, 'loan')
  local ok = fn()
  -- it went through when the price has left the purse
  if ok == false or h.cash > before + n - cost // 2 then pay('hero', 'world', min(n, h.cash), 'loan'); return false end
  local m = mon()
  m.ln[#m.ln + 1] = { k = kind, p = n, r = TERMS[kind][2], w = weekly(kind, n), s = 0, t = h.town, at = key }
  S.news({ 'Банк дал {1}: {2}, {3} в неделю.', 'The bank lent {1}: {2}, {3} a week.' }, 0, KIND[kind], money(n), money(weekly(kind, n)))
  return true
end
-- the button next to a price: what of one's own is needed, the weekly payment, or why the bank says no
function M.creditRow(kind, cost, fn, key, after)
  local h, t = hero(), Hero.town()
  local own = cost - lent(kind, cost)
  local off = not Town.has(t, 'bank') and L('В городе нет банка.', 'There is no bank in the town.')
    or loanOf(kind) and (kind == 'h' and L('Ипотека уже есть: сначала погасите её.', 'You have a mortgage already: pay it off first.') or L('Сначала погасите прежний кредит на дело.', 'Pay off the earlier business loan first.'))
    or h.traits and h.traits.record and L('С судимостью банк в долг не даёт.', 'With a record the bank lends nothing.')
    or kind == 'h' and not h.job and not (S.st.civ and S.st.civ.of) and L('Ипотеку дают тем, у кого есть работа.', 'A mortgage is for those with a job.')
    or h.cash < own and F(L('Своих нужно {1}.', 'You need {1} of your own.'), money(own)) or nil
  return { 'b', F(kind == 'h' and L('В ипотеку: своих {1}', 'On a mortgage: {1} of your own') or L('В кредит: своих {1}', 'On credit: {1} of your own'), money(own)),
    function() if M.credit(kind, cost, fn, key) then S.note(F(L('Куплено в долг. Платёж {1} в неделю, долг в разделе «Банк».', 'Bought on credit. {1} a week; the debt is under "The bank".'), money(weekly(kind, lent(kind, cost))))); if after then after() end end end,
    F(L('{1} в нед.', '{1} a week'), money(weekly(kind, lent(kind, cost)))), off }
end

-- what the hero thinks the owner would take; a simple soul knows nothing
local function hint(q)
  local h = hero()
  local e = 44 - h.edu * 8 - Hero.q(4) * 4
  if e > 44 then return L('Настоящей цены вы не знаете: мало читали.', 'You do not know the real price: too few books read.') end
  e = max(6, e)
  local mid = least(q) // 100 * (100 + hash(S.st.seed, q.key, 977) % (e + 1) - e // 2) // 100
  return F(L('По-вашему, сговориться можно где-то за {1}–{2}.', 'You would say a deal could be struck at {1} to {2}.'), money(mid * (100 - e // 2)), money(mid * (100 + e // 2)))
end
local sum = 0
scr.owner = function(i)
  local t, h = Hero.town(), hero()
  local q = i and owner(t, i)
  if not q then return { { 'h', L('Хозяин', 'The owner') }, { 't', L('Здесь больше не с кем говорить.', 'There is nobody to talk to here any more.') } } end
  local d, id = q.d, t.id
  local b = { { 'h', P.name(q) } }
  face(b, q, L('владелец: ', 'owner: ') .. S.lower(T(q.k.name)), T(TX:get('temper')[q.tm]), fameWord(id))
  b[#b + 1] = { 't', T(TX:get('hi')[q.tm]) }
  b[#b + 1] = { 't', d.a and L('Договорились: продаёт вам за ', 'Agreed: will sell to you for ') .. money(d.a) or q.ad and L('Продаётся по объявлению: ', 'Advertised for sale: ') .. money(Town.price(t, i))
    or d.f and L('Напуган и ждёт вашу цену', 'Frightened, waits for your price') or (d.m or 0) > 0 and L('Готов слушать про цену', 'Ready to hear a price') or L('Объявления не давал, но спросить можно', 'No notice was put up, but you may ask') }
  if not d.a then
    b[#b + 1] = { 's', L('Уговоры: ', 'Persuading: ') .. odds(coaxOdds(q)) .. L('. Угроза: ', '. A threat: ') .. odds(pressOdds(q)) .. '.' }
    b[#b + 1] = { 's', hint(q) }
  end
  if d.a or q.ad then
    local act = q.k.cap > 0 and q.k.cap <= 8 and Town.numOf(t.plots[i]) == 0 and Town.isOpen(t, i) and 'buy_home' or 'buy'
    local cost = Town.price(t, i)
    b[#b + 1] = ab(act, i, L('Купить за эту цену', 'Buy at this price'), money(cost), U.back)
    local row = M.creditRow(act == 'buy_home' and 'h' or 'b', cost, function() return A.run(A.by[act], nil, i) and true or false end, q.key, U.back)
    row[5] = row[5] or A.can(A.by[act], nil, i) and L('Сейчас купить нельзя.', 'It cannot be bought now.') or nil
    b[#b + 1] = row
  end
  if not d.a then
    b[#b + 1] = { 'b', L('Назвать свою цену', 'Name your price'), function() sum = min(h.cash, least(q) * 4 // 5) // 100; U.go('bid', i) end }
    b[#b + 1] = { 'b', L('Уговорить уступить · 1 ч', 'Talk the price down · 1 h'), function() coax(q) end }
  end
  b[#b + 1] = { 'b', L('Просто поговорить', 'Just talk'), function()
    if shut(q) or not spend(30) then return end
    Hero.fx({ mood = 2 })
    local who = P.chance(t, i, 30)
    S.note(L('Поговорили о погоде и о ценах. О ценах дольше.', 'You talked of the weather and of prices. Of prices, longer.') .. (who and ' ' .. F(L('Вы познакомились: {1}.', 'You have met {1}.'), P.name(who)) or ''))
  end }
  if not d.a then b[#b + 1] = { 'b', L('Угрожать, чтобы продал', 'Threaten: sell it to me'), function() press(q) end } end
  return b
end
-- the number pad: any sum, in whole dollars
local function pad(b, limit)
  sum = clamp(sum, 0, max(0, limit))
  b[#b + 1] = { 'img', 282, function(g, x, y, w)
    U.round(x, y, w, 48); U.mid(x, w, y + 9, money(sum * 100), 26, true)
    local function key(c, r, kw, label, fn) U.btn(x + c * 90, y + 58 + r * 56, kw, 46, label, fn) end
    local function add(n, mul) return function() sum = sum > (limit - n) // mul and limit or sum * mul + n end end
    for n = 1, 9 do key((n - 1) % 3, (n - 1) // 3, 84, tostring(n), add(n, 10)) end
    key(0, 3, 84, '0', add(0, 10)); key(1, 3, 84, '00', add(0, 100)); key(2, 3, 84, L('Стереть', 'Erase'), function() sum = sum // 10 end)
    key(3, 0, 178, L('Всё', 'Everything'), function() sum = limit end); key(3, 1, 178, L('Половина', 'Half'), function() sum = limit // 2 end)
    key(3, 2, 178, L('Десятая часть', 'One tenth'), function() sum = limit // 10 end); key(3, 3, 178, L('Сначала', 'Clear'), function() sum = 0 end)
  end }
end
scr.bid = function(i)
  local t, h = Hero.town(), hero()
  local q = i and owner(t, i)
  if not q or q.d.a then return { { 'h', L('Покупка', 'Buying') }, { 'b', L('Дальше', 'Go on'), function() U.back() end } } end
  local b = { { 'h', L('Покупка: ', 'Buying: ') .. S.lower(T(q.k.name)) },
    { 't', L('Сколько вы готовы заплатить за это место? Слишком маленькая сумма обидит, после трёх отказов разговор закончится.', 'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.') }, { 's', hint(q) } }
  pad(b, h.cash // 100)
  b[#b + 1] = { 'b', F(L('Предложить {1} за это место', 'Offer {1} for this place'), money(sum * 100)), function() if bid(q, sum * 100) then U.back() end end, nil, sum < 1 and L('Наберите сумму.', 'Enter the sum.') or nil }
  return b
end
-- notices: one list for the plan and the paper
scr.ads = function()
  local t = Hero.town()
  local b = { { 'h', L('Объявления', 'Notices') }, { 's', Town.name(t) .. L(' · на плане то же самое', ' · the plan shows the same') } }
  local free = 0
  for i = 1, #t.plots do
    local p = t.plots[i]
    if p == 0 then
      free = free + 1
      if free <= 3 then b[#b + 1] = { 'b', L('Участок под стройку', 'A plot to build on'), function() U.go('spot', i) end, money(Town.land(t)) } end
    elseif p >> 16 & 3 == 0 and p >> 6 & 3 ~= 1 and p >> 18 & 15 > 0 and ad(t, i, p) then
      b[#b + 1] = { 'b', T(Town.at(t, i).name) .. (p >> 6 & 3 == 2 and L(', закрыто', ', closed') or ''), function() U.go('spot', i) end, money(Town.price(t, i)) }
    end
  end
  if #b == 2 then b[#b + 1] = { 't', L('Сегодня никто ничего не продаёт. Поговорите с хозяевами на плане города.', 'Nobody sells today. Talk to the owners on the town plan.') } end
  return b
end

-- ------------------------------------------------------------------------------------------------ the journalist
local function reporter(t)
  if not Town.has(t, 'ads') then return end
  local j = mon().j[t.id] or { r = 0 }
  local q = person(t.id * 1000, 3000)
  q.j, q.honest = j, q.tm == 2 or q.tm == 3
  return q
end
local function article(t, j, good)
  local k = S.rnd(4)
  local pair = TX:get(good and 'pro' or 'con')[k]
  fame(t.id, good and 4 or -4)
  j.last = { S.st.day, k, good }
  S.news({ 'Газета: {1}. Известность {2}.', 'The paper: {1}. Fame {2}.' }, t.id, F(T(pair), Hero.name()), good and '+4' or '-4')
  return F(T(pair), Hero.name())
end
scr.press_man = function()
  local t, h = Hero.town(), hero()
  local q = reporter(t)
  if not q then return { { 'h', L('Журналист', 'The journalist') }, { 't', L('В этом городе нет газеты.', 'This town has no newspaper.') } } end
  local j, day = q.j, S.st.day
  local b = { { 'h', P.name(q) } }
  face(b, q, L('журналист городской газеты', 'journalist of the town paper'), q.honest and L('пишет, что видит', 'writes what is seen') or L('пишет, что закажут', 'writes what is ordered'), fameWord(t.id))
  b[#b + 1] = { 't', j.r >= 25 and L('«А, герой моей рубрики! Чай горячий, новости тоже».', '"Ah, the hero of my column! The tea is hot, so is the news."') or j.r <= -25 and L('«Вы? Сами пришли? Подождите, я возьму блокнот».', '"You? Here by yourself? Wait, let me take my notebook."')
    or L('«Садитесь на стопку газет. Нет, на вчерашнюю».', '"Sit down on that pile of papers. No, on yesterday\'s."') }
  b[#b + 1] = { 's', (j.hush or 0) > day and L('Молчит и о вас не пишет.', 'Silent: writes nothing about you.') or (j.paid or 0) > day and L('Куплен: пишет хорошее.', 'Bought: writes good things.') or j.r >= 25 and L('Пишет о вас с теплом.', 'Writes of you warmly.')
    or j.r <= -25 and L('Копает под вас.', 'Digs for dirt on you.') or L('Присматривается.', 'Is watching you.') }
  if j.last and day - j.last[1] < 7 then b[#b + 1] = { 's', L('Газета: ', 'The paper: ') .. F(T(TX:get(j.last[3] and 'pro' or 'con')[j.last[2]]), Hero.name()) } end
  local cost = (25 + (Town.pop(t) >= 3000 and 60 or 40)) * RATE
  local function act(label, mins, fn, sub, off)
    b[#b + 1] = { 'b', label, function()
      if j.day == day then return S.note(L('На сегодня разговоров хватит.', 'Enough talk for today.')) end
      if not spend(mins) then return end
      j.day = day
      mon().j[t.id] = j
      S.note(fn())
    end, sub, off }
  end
  act(L('Выпить чаю · 1 ч', 'Have tea · 1 h'), 60, function() j.r = min(100, j.r + 5 + S.rnd(5)); return L('Говорили о запятых. Расстались почти друзьями.', 'You talked of commas and parted almost friends.') end)
  act(L('Дать интервью', 'Give an interview'), 90, function() j.int = day; return L('Завтра выйдет: ', 'Tomorrow in print: ') .. article(t, j, j.r > -25) end, nil,
    day - (j.int or -99) < 28 and L('Интервью дают раз в месяц.', 'One interview a month.') or nil)
  act(L('Подкупить', 'Bribe'), 60, function()
    if q.honest then j.r = max(-100, j.r - 35); return L('Конверт сфотографировали и вернули. ', 'The envelope was photographed and returned. ') .. article(t, j, false) end
    pay('hero', { t.id, 'folk' }, cost, 'bribe')
    j.paid, j.r = day + 120, max(j.r, 20)
    return L('Конверт лёг в ящик с рукописями. Ящик закрылся сам.', 'The envelope went into the drawer with manuscripts. The drawer closed by itself.')
  end, money(cost), h.cash < cost and L('Не хватает денег.', 'Not enough money.') or nil)
  act(L('Запугать', 'Frighten'), 60, function()
    if hit(clamp(20 + (q.tm == 4 and 30 or 0) + Hero.q(1) * 6, 5, 85)) then j.hush, j.r = day + 180, min(j.r, -20); return L('Колонка полгода будет о погоде.', 'For half a year the column will be about the weather.') end
    j.r = max(-100, j.r - 40)
    return L('Угрозу напечатали. С ошибкой в вашей фамилии, нарочно. ', 'The threat was printed. With your name misspelt, on purpose. ') .. article(t, j, false)
  end)
  return b
end

-- ------------------------------------------------------------------------------------------------ the town's money
-- What the treasury of the new world really gets and pays (Town.week): a share of every wage and of every works,
-- the pay of those who work in the town's own buildings and the upkeep of these buildings.
local function group(k) local s = k.tags or ''; return s:find('heal', 1, true) and 'care' or s:find('study', 1, true) and 'edu' or (k.id == 'police' or k.id == 'fire' or k.id == 'court') and 'safe' or 'clean' end
local function service(t, key)
  local c = Town.scan(t)
  local _, e, j = Town.labour(t)
  local staff, halls = 0, 0
  for kind, n in pairs(c.n) do
    local k = K.list[kind]
    if k.pub and (not key or group(k) == key) then staff, halls = staff + k.jobs * n, halls + n end
  end
  return (j > 0 and staff * e // j or 0) * 620 + halls * 200
end
local function mayor(t) return hero().mayor == t.id end
scr.purse = function()
  local t = Hero.town()
  local c = Town.scan(t)
  local _, e, j = Town.labour(t)
  j = max(1, j)
  local firms = c.prod * e // j * 40 + c.trade * e // j * 20
  local out = service(t)
  local b = { { 'h', L('Деньги города', 'The town\'s money') }, { 's', Town.name(t) .. L(' · казна ', ' · treasury ') .. money(t.gov) },
    { 't', L('Приходит за неделю ', 'Comes in a week ') .. money(e * 31 + firms) },
    { 'r', L('С зарплат, 5%', 'From wages, 5%'), money(e * 31) }, { 's', e .. L(' чел. получают в среднем ', ' people earn on average ') .. money(620) },
    { 'r', L('С предприятий', 'From firms'), money(firms) }, { 's', L('предприятий ', 'firms ') .. c.shops },
    { 't', L('Уходит за неделю ', 'Goes out a week ') .. money(out) } }
  for _, s in ipairs(TX:get('serv')) do b[#b + 1] = { 'b', T(s[2]), function() U.go('purse_line', s[1]) end, money(service(t, s[1])) } end
  local net = e * 31 + firms - out
  b[#b + 1] = { 't', L('Итог недели ', 'Result of the week ') .. (net >= 0 and '+' or '') .. money(net) }
  b[#b + 1] = { 'b', L('Пожертвовать городу', 'A gift to the town'), function() sum = 0; U.go('gift') end }
  if mayor(t) then
    b[#b + 1] = { 'b', L('Взять из казны', 'Take from the treasury'), function() sum = 0; U.go('steal') end }
    b[#b + 1] = { 'b', L('Бежать за границу', 'Flee abroad'), function() U.go('flee') end }
  end
  return b
end
scr.purse_line = function(key)
  local t = Hero.town()
  key = key or 'care'
  local cost, name = service(t, key)
  for _, s in ipairs(TX:get('serv')) do if s[1] == key then name = T(s[2]) end end
  local b = { { 'h', name }, { 't', L('В неделю ', 'A week ') .. money(cost) } }
  if cost == 0 then b[#b + 1] = { 't', L('Сейчас город за это не платит: таких учреждений нет или деньги остановлены.', 'The town pays nothing for this now: there are no such places or the money is stopped.') } return b end
  for _, e in ipairs(TX:get(key)) do
    local part = cost * e[2] // 100
    b[#b + 1] = { 'r', T(e[1]), money(part) }
    b[#b + 1] = { 's', e[3] > 0 and max(1, part // (62 * e[3])) .. L(' чел. · по ', ' people · ') .. money(62 * e[3]) .. L(' в неделю', ' a week each') or L('вещи, а не люди', 'things, not people') }
  end
  b[#b + 1] = { 's', L('Средняя зарплата в городе ', 'The average wage in town is ') .. money(620) .. L(' в неделю.', ' a week.') }
  return b
end
-- gifts: fame grows with everything given so far, so ten small gifts are worth one big one
local function bits(v) local n = 0; while v > 0 do v, n = v >> 1, n + 1 end; return n end
local function rank(n)
  local r
  for _, q in ipairs(TX:get('rank')) do if n >= q[1] * 620 then r = q end end
  return r
end
local function gift(t, e, n)
  local h, m, id = hero(), mon(), t.id
  local what, s = e[1], nil
  if what == 'poor' then
    pay('hero', { id, 'folk' }, n, 'gift')
    Hero.fx({ mood = min(15, 3 + n // (100 * RATE)) })
    s = L('Обедов хватит на ', 'Enough for meals: ') .. n // 10 .. L('. Очередь вежливая, суп густой.', '. The queue is polite, the soup is thick.')
  else
    pay('hero', { id, 'gov' }, n, 'gift')
    if what == 'town' then
      if mayor(t) and (m.took or 0) > 0 then -- paying back what was taken
        local back = min(n, m.took)
        m.susp, m.took = max(0, m.susp - 40 * back // m.took), m.took - back
        s = L('Деньги вернулись в сейф. Бухгалтер выдохнул и пошёл пить чай.', 'The money is back in the safe. The accountant breathed out and went for tea.')
      else s = F(L('В казну легло {1}.', 'The treasury received {1}.'), money(n)) end
    else
      -- the worst of the town's buildings of this kind is mended as far as the money goes
      local at, low = nil, 10
      for i = 1, #t.plots do
        local k, p = Town.at(t, i)
        if k and k.pub and p >> 6 & 3 == 0 and group(k) == what and p >> 18 & 15 < low then at, low = i, p >> 18 & 15 end
      end
      local steps = at and min(n // Town.fix(t, at), 10 - low) or 0
      if steps > 0 then
        pay({ id, 'gov' }, 'world', steps * Town.fix(t, at), 'repair')
        t.plots[at] = Town.setCond(t.plots[at], low + steps)
        Town.touch(t)
        s = F(L('Починили: {1}. Состояние теперь {2} из 10.', 'Mended: {1}. Its condition is now {2} of 10.'), S.lower(T(Town.at(t, at).name)), low + steps)
      else s = T(e[4]) end
    end
  end
  local was = m.g[id] or 0
  local now = min(1000000000, was + n)
  local up = max(n >= 20 * RATE and was == 0 and 1 or 0, (bits(1 + now // 1240) - bits(1 + was // 1240)) * 4)
  local r0, r = rank(was), rank(now)
  m.g[id] = now
  fame(id, up)
  if r and r ~= r0 then S.news({ 'Меценат, {1}: {2}.', 'Patron of {1}: {2}.' }, 0, Town.pair(t), r[2]) end
  S.note(s .. (up > 0 and L(' Известность +', ' Fame +') .. up .. '.' or '') .. (r and r ~= r0 and L(' Теперь вы: ', ' You now have: ') .. T(r[2]) .. '.' or ''))
  sum = 0
end
local pick = 1
scr.gift = function()
  local t, h, m = Hero.town(), hero(), mon()
  local given = m.g[t.id] or 0
  local r = rank(given)
  local list = TX:get('gift')
  local b = { { 'h', L('Пожертвовать городу', 'A gift to the town') }, { 's', L('у вас ', 'you have ') .. money(h.cash) .. (given > 0 and L(' · уже дали ', ' · given so far ') .. money(given) or '') },
    { 's', r and L('Город помнит: ', 'The town remembers: ') .. T(r[2]) or L('Хоть сто, хоть десять тысяч: сумму называете вы.', 'A hundred or ten thousand: you name the sum.') }, { 'g' } }
  for k, e in ipairs(list) do b[4][k + 1] = { T(e[2]), function() pick = k end, pick == k } end
  b[#b + 1] = { 's', T(list[pick][3]) }
  pad(b, h.cash // 100)
  b[#b + 1] = { 'b', sum > 0 and L('Пожертвовать ', 'Give ') .. money(sum * 100) or L('Наберите сумму', 'Enter the sum'), function() gift(t, list[pick], sum * 100) end, nil, sum < 1 and L('Наберите сумму.', 'Enter the sum.') or nil }
  return b
end
-- a mayor's hand in the treasury: the bigger the part, the louder it is missed
function M.took() local m = S.st and S.st.mon; return m and m.took or 0, m and m.susp or 0 end
scr.steal = function()
  local t, m = Hero.town(), mon()
  if not mayor(t) then return { { 'h', L('Взять из казны', 'Take from the treasury') }, { 't', L('Казной распоряжается мэр.', 'The treasury is in the mayor\'s hands.') } } end
  local treas = max(0, t.gov)
  local took = m.took or 0
  local b = { { 'h', L('Взять из казны', 'Take from the treasury') }, { 's', L('в казне ', 'in the treasury ') .. money(treas) },
    { 't', took > 0 and F(L('Вы уже взяли {1}. Сколько ещё?', 'You have already taken {1}. How much more?'), money(took)) or L('Сколько? Чем больше доля казны, тем быстрее её хватятся.', 'How much? The bigger the part of the treasury, the sooner it is missed.') } }
  pad(b, treas // 100)
  local n = sum * 100
  local part = n * 100 // max(1, treas)
  if n > 0 then b[#b + 1] = { 's', part >= 50 and L('Заметят почти сразу. Есть куда бежать?', 'Noticed almost at once. Have you a place to flee?') or part >= 15 and L('Заметят скоро', 'It will be noticed soon') or part >= 3 and L('Могут заметить', 'It may be noticed') or L('Потеряется в бумагах', 'It will be lost in the papers') } end
  b[#b + 1] = { 'b', n > 0 and L('Взять ', 'Take ') .. money(n) or L('Наберите сумму', 'Enter the sum'), function()
    ask(L('Взять ', 'Take ') .. money(n) .. '?', L('Деньги ваши, пока не пришла ревизия. Потом суд, а украденное заберут.', 'The money is yours until the audit. Then a trial, and what was stolen is taken back.'), L('Взять', 'Take'), function()
      pay({ t.id, 'gov' }, 'hero', n, 'theft')
      m.took, m.susp = took + n, min(100, (m.susp or 0) + clamp(7 + part * 3 // 2 + (part >= 5 and 15 or 0), 7, 100))
      Hero.fx({ mood = -2 - part // 8 })
      sum = 0
      S.note(part >= 80 and L('В сейфе осталась скрепка. Бухгалтер смотрит на неё и молчит. До ревизии считанные дни.', 'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
        or part >= 30 and L('Чемодан еле закрылся. Учителям задержат зарплату, и они об этом спросят.', 'The suitcase barely shut. Teachers will be paid late and will ask why.')
        or part >= 5 and L('Провели как «ремонт фонтана». Фонтана в городе нет.', 'Entered as "fountain repairs". The town has no fountain.') or L('Никто не заметил. Кажется.', 'Nobody noticed. It seems.'))
    end)
  end, nil, n < 1 and L('Наберите сумму.', 'Enter the sum.') or nil }
  return b
end
-- what was stolen goes back to the treasury it came from
local function takeBack(id, n)
  local h = hero()
  if h.cash < n and h.bank > 0 then pay('bank', 'hero', min(h.bank, n - h.cash), 'deposit') end
  n = min(h.cash, n)
  if n > 0 then pay('hero', { id, 'gov' }, n, 'theft') end
  return n
end
local function unseat(m, id, lost)
  local h = hero()
  h.mayor = nil
  fame(id, -lost)
  m.took, m.susp = nil, nil
end
-- The nearest towns of other countries, one in each
local function havens(t)
  local best, out = {}, {}
  for id, q in ipairs(S.st.towns) do
    if q.nat ~= t.nat then
      local d = W.dist(t.cells[1], q.cells[1])
      if not best[q.nat] or d < best[q.nat][2] then best[q.nat] = { id, d } end
    end
  end
  for n = 1, S.st.nn or 1 do if best[n] and #out < 3 then out[#out + 1] = best[n][1] end end
  return out
end
local way, to = 1, 1
local function fleeOdds(k, base) return clamp(base + Hero.q(3) * 4 + Hero.q(6) * 4 - (mon().susp or 0) * (k == 3 and 15 or k == 1 and 7 or 4) // 20, 5, 95) end
scr.flee = function()
  local t, h, m = Hero.town(), hero(), mon()
  local list = mayor(t) and havens(t) or {}
  local b = { { 'h', L('Бежать за границу', 'Flee abroad') }, { 's', L('при вас ', 'you carry ') .. money(h.cash) .. L(' · из казны ', ' · from the treasury ') .. money(m.took or 0) } }
  if #list == 0 then b[#b + 1] = { 't', L('Других стран в этом мире не осталось. Бежать некуда.', 'No other countries are left in this world. There is nowhere to flee.') } return b end
  to = clamp(to, 1, #list)
  local g = { 'g' }
  for k, id in ipairs(list) do g[#g + 1] = { Town.name(S.st.towns[id]), function() to = k end, to == k } end
  b[#b + 1] = { 't', L('Куда', 'Where to') }; b[#b + 1] = g; b[#b + 1] = { 't', L('Как', 'How') }
  local ways = TX:get('way')
  local fare = way == 1 and 620 * 6 or way == 2 and max(50 * RATE, h.cash // 6) or 0
  for k, q in ipairs(ways) do
    b[#b + 1] = { 'b', T(q[1]), function() way = k end, k == way and L('выбрано', 'chosen') or nil }
    if k == way then b[#b + 1] = { 's', T(q[3]) .. L(' Удача: ', ' Luck: ') .. odds(fleeOdds(k, q[2])) .. '. ' .. (fare > 0 and money(fare) or L('бесплатно', 'free')) .. '.' } end
  end
  b[#b + 1] = { 'b', L('Бежать', 'Flee'), function()
    local dest = S.st.towns[list[to]]
    ask(L('Бежать?', 'Flee?'), Town.name(dest) .. L('. Домой вернуться будет нельзя: там суд. Если поймают, деньги заберут.', '. You will not be able to come home: a court waits there. If you are caught, the money is taken.'), L('Бежать', 'Flee'), function()
      if not spend(240) then return end
      local took, q = m.took or 0, ways[way]
      pay('hero', 'world', fare, 'fare')
      Hero.fx({ mood = -8 })
      if hit(fleeOdds(way, q[2])) then
        unseat(m, t.id, 60)
        if took > 0 then m.hunt = { t.nat or 1, took, S.st.day + 25 + S.rnd(40), t.id } end
        h.town, h.job, h.seen[dest.id] = dest.id, nil, true
        if S.Map then S.Map.pin, S.Map.center = dest.cells[1], dest.cells[1] end
        S.news({ 'Побег за границу с казной: {1}, {2}.', 'Fled abroad with the treasury: {1}, {2}.' }, 0, Town.pair(dest), money(took))
        S.note(L('Граница позади. ', 'The border is behind you. ') .. Town.name(dest) .. L(': новый город, старый чемодан. Домой теперь нельзя, там суд.', ': a new town, an old suitcase. You cannot go home now: a court is waiting.'))
      else
        takeBack(t.id, took + 120 * RATE)
        unseat(m, t.id, 40)
        S.news({ 'Мэра сняли с границы вместе с чемоданом.', 'The mayor was taken off at the border together with the suitcase.' }, 0)
        S.note(T(q[4]))
      end
      U.home('place')
    end)
  end, nil, h.cash < fare and F(L('Нужно {1}.', 'You need {1}.'), money(fare)) or nil }
  return b
end
Scene.def('p_hunt', { t = {'Человек в сером плаще', 'The man in a grey coat'},
  x = function(a) return F(L('Он садится напротив и кладёт на стол вашу фотографию. «Город просит вернуть {1}. Я прошу меньше».', 'He sits down opposite and puts your photograph on the table. "The town wants {1} back. I want less."'), money(a.s)) end,
  o = { { {'Откупиться пятой частью', 'Buy him off with a fifth'}, function(a)
      local m, h = mon(), hero()
      local n = min(h.cash, a.s // 5)
      pay('hero', 'world', n, 'bribe')
      if n >= a.s // 10 then m.hunt = nil elseif m.hunt then m.hunt[3] = S.st.day + 30 end
      return money(n) .. (m.hunt and L('. Он пересчитал и поморщился: «Я ещё зайду».', '. He counted it and winced: "I will be back."') or L('. Фотографию он порвал. Обрывки забрал с собой.', '. He tore the photograph up. He took the scraps with him.')) end },
    { {'Уйти через кухню', 'Leave through the kitchen'}, function(a)
      local m = mon()
      Hero.fx({ energy = -15 })
      if hit(clamp(62 + Hero.q(3) * 6, 10, 90)) then
        if m.hunt then m.hunt[3] = S.st.day + 60 + S.rnd(60) end
        return L('Повар показал чёрный ход и попросил рецепт успеха. Через пару месяцев вас найдут снова.', 'The cook showed you the back door and asked for the recipe of success. In a couple of months they will find you again.')
      end
      m.hunt = nil
      Hero.fx({ mood = -12 })
      return L('У чёрного хода ждал второй. Забрали всё, что нашли: ', 'A second one was waiting at the back door. They took all they found: ') .. money(takeBack(a.t, a.s)) .. '.' end },
    { {'Вернуть всё, что осталось', 'Give back all that is left'}, function(a)
      mon().hunt = nil
      Hero.fx({ mood = 10 })
      return L('Вы вернули ', 'You gave back ') .. money(takeBack(a.t, a.s)) .. L('. Дело закрыли. Спать стало легче, жить дороже.', '. The case is closed. Sleep is easier, life is dearer.') end } } })

-- ------------------------------------------------------------------------------------------------ the week
S.on('week', function()
  local st = S.st
  local h, m = st.hero, st.mon
  if not m or not h or h.dead then return end
  local day, t = st.day, Hero.town()
  if m.ln[1] then loans(h, m) end
  if m.a then
    market(m)
    if next(m.own) and fee() and Scene.waiting() == 0 and hash(st.seed, day, 5, 71) % 30 == 0 then
      local i = 2 + hash(st.seed, day, 6, 71) % (#m.a - 1)
      if m.a[i].k == 2 and not m.a[i].dead then Scene.push('sx_tip', { i = i }) end
    end
  end
  if next(m.ipo) then holders(h, m) end
  -- deals grow stale: an agreed sum stands for eight weeks, a closed door opens, a cheap purchase is forgotten in a year
  for key, d in pairs(m.o) do
    local age = day - (d.u or 0)
    if d.paid then if not d.f and age >= 336 then m.o[key] = nil end
    elseif age > 56 then m.o[key] = nil end
  end
  -- the journalist writes of those he has an opinion about
  local j = m.j[t.id]
  if j and j.r ~= 0 and (j.hush or 0) < day and Town.has(t, 'ads') and S.rnd(6) == 1 then
    if (j.paid or 0) > day or j.r >= 25 then article(t, j, true) elseif j.r <= -25 then article(t, j, false) end
  end
  -- the audit: the louder the theft, the sooner
  if (m.took or 0) > 0 and h.mayor and hit((m.susp or 0) // 8) then
    local id = h.mayor
    local n = takeBack(id, m.took)
    unseat(m, id, 40)
    S.news({ 'Ревизия нашла недостачу. Украденное вернули в казну: {1}. Вас сняли с поста.', 'The audit found the shortage. What was stolen went back to the treasury: {1}. You were removed from office.' }, 0, money(n))
  end
  local hunt = m.hunt
  if hunt and day >= hunt[3] and not h.jail then
    if W.natOf(t) == hunt[1] then
      m.hunt = nil
      S.news({ 'Суд: {1}. Украденное вернули в казну: {2}.', 'The court: {1}. What was stolen went back to the treasury: {2}.' }, 0, { 'Казнокрадство', 'Embezzlement' }, money(takeBack(hunt[4], hunt[2])))
    elseif Scene.push('p_hunt', { s = hunt[2], t = hunt[4] }) then hunt[3] = day + 45 end
  end
end)

-- ------------------------------------------------------------------------------------------------ the doors
local function add(pair, name, shown) U.dealsMore[#U.dealsMore + 1] = { pair, name, shown } end
add({'Банк','The bank'}, 'bank')
add({'Биржа','The exchange'}, 'stock')
add({'Объявления','Notices'}, 'ads')
add({'Журналист','Journalist'}, 'press_man', function() return Town.has(Hero.town(), 'ads') end)
add({'Деньги города','Town money'}, 'purse')
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local q = owner(t, i)
  if q then b[#b + 1] = { 'b', L('Хозяин: ', 'The owner: ') .. P.name(q), function() U.go('owner', i) end, (q.d.a or q.ad) and L('продаёт', 'sells') or nil } end
  local k = Town.at(t, i)
  local s = k and Town.isOpen(t, i) and k.tags or ''
  if s:find('bank', 1, true) then
    b[#b + 1] = { 'b', L('Кредиты и вклады', 'Loans and deposits'), function() U.go('bank') end }
    b[#b + 1] = { 'b', L('Биржа: акции, займы, валюта', 'The exchange: shares, loans, currencies'), function() U.go('stock') end }
  elseif s:find('ads', 1, true) then b[#b + 1] = { 'b', L('Журналист городской газеты', 'The journalist of the town paper'), function() U.go('press_man') end }
  elseif s:find('office', 1, true) then b[#b + 1] = { 'b', L('Деньги города', 'The town\'s money'), function() U.go('purse') end } end
end
