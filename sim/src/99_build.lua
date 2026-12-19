-- Building: one way for every building, the hero's home or business, or the mayor's for the town. First the plan:
-- what it is, the walls, and for a home how many floors and rooms. Then who builds: a crew of the town (98_halls:
-- the same list as for repair, with owners, their name in the town and a talk with them), or the hero himself, a
-- wooden home only. Then the money: one's own, or the bank's (84_money). The rooms of a home are given their use on
-- its plan when it stands (75_house): what the plan had stays, the rest are empty rooms.
-- Building it oneself: only the materials are paid; the site waits for the hero's evenings, three and a half hours
-- a day (a man with a post can give no more), and the work makes him hungry, tired and worn.
-- st.self = { t, i, left: days of work }; st.plans[plot key] = { k, r }; walls are kept by 75_house (H.setWall)
local S = Sim
local L, T, Town, U, K, Hero = S.L, S.T, S.Town, S.U, S.K, S.Hero
local clamp, max, min = S.clamp, math.max, math.min
local Hall, H = S.Hall, S.House

local job = {}
local function town(a) return a and S.st.towns[a.t] end
-- what a house is for: one's own, rooms to let, or rooms to let over shops and workshops. The kind follows from it:
-- one's own of wood is a wooden house, of anything else a house; to let, up to three floors a row house, higher a tenement
local USE = { {'Свой дом','A house of my own'}, {'Доходный: комнаты жильцам','Rooms to let'}, {'Лавки и цеха внизу, комнаты наверху','Shops and workshops below, rooms above'}, {'Контора: кабинеты внаём','Offices to let'} }
-- the most floors the walls carry: wood and stone two, brick four, concrete five
local TALL = { 2, 4, 2, 5 }
local function woodOk(k) return k.cap > 0 or k.id == 'farm' or k.id == 'fishery' or k.id == 'sawmill' end
local function cur()
  if not job.home then return K.list[K.by[job.kinds[job.n]]] end
  return K.list[K.by[job.p == 4 and 'offices' or job.p == 1 and (job.w == 1 and 'hut' or 'house') or job.fl <= 3 and 'rows' or 'tenement']]
end
local function most() return math.min(TALL[job.w], job.p == 1 and 2 or 5) end
-- the plan: one's own keeps the usual rooms of the kind, to let every room is a tenant's, the ground floor maybe shops
local function rowsFor(k)
  if not (job.home and job.fl) then return H.plan(k) end
  local base, r = H.plan(k), {}
  for f = 1, job.fl do
    local q = ''
    for c = 1, job.rm do
      local x = job.p == 1 and (base[f] and base[f]:sub(c, c) or '') or job.p == 4 and 'f' or job.p == 3 and f == 1 and (c % 2 == 1 and 's' or 'p') or 'r'
      q = q .. (x ~= '' and x or 'e')
    end
    r[f] = q
  end
  return r
end
-- what the building itself costs here, before the crew's price
local function base(t, k) return H.cost(t, k, rowsFor(k), job.w) end
local function needLand(t) return not (job.at and Town.ownerOf(t.plots[job.at]) == 2) end

-- put it up: the money leaves, the plot is taken, the builders start; true when it went
local function start(t, k, sum)
  local st, h = S.st, S.st.hero
  local who, c = job.who, job.c > 0 and Hall.crews(t)[job.c]
  local land = who == 'hero' and needLand(t) and Town.land(t) or 0
  -- a ruin or a shut building on the plot is pulled down first, at the builder's cost
  local old = job.at and t.plots[job.at] ~= 0 and Town.at(t, job.at)
  local clear = old and Hall.razeCost(t, old) or 0
  sum = sum + clear
  if Hall.purse(t, who) < sum + land then S.note(who == 'hero' and L('Не хватает денег.', 'You are short of money.') or L('В казне не хватает денег.', 'The treasury is short of money.')); return false end
  if old and Town.condOf(t.plots[job.at]) > 0 then Town.close(t, job.at, 'razed') end
  if old and t.rp then t.rp[job.at] = nil end
  local i = Town.build(t, K.by[k.id], false, who == 'hero' and 2 or nil, job.at)
  if not i then S.note(L('Свободной земли в городе не осталось: что-то надо снести.', 'There is no free land left: something must go.')); return false end
  if land > 0 then S.pay('hero', { t.id, 'gov' }, land, 'land') end
  S.pay(Hall.acc(t, who), who == 'hero' and { t.id, 'biz' } or { t.id, 'folk' }, sum, 'build') -- the crews are the town's people
  local weeks = c and K.weeks(k) * Hall.KIND:get(c.k)[5] // 100 or 255
  local late = c and Hall.late(c)
  if late then weeks = weeks + 2 + S.rnd(3) end
  t.plots[i] = t.plots[i] & ~(255 << 8) | clamp(weeks, 1, 255) << 8
  H.setWall(t, i, job.w)
  if k.cap > 0 or k.id == 'offices' then st.plans = st.plans or {}; st.plans[t.id * 1000 + i] = { k = K.by[k.id], r = rowsFor(k) } end
  if c then Hall.done(c, late) else st.self = { t = t.id, i = i, left = K.weeks(k) * 10 } end
  if who == 'hero' then S.Legacy.site(t,i,k) end
  if job.biz and S.Biz.start then S.Biz.start(t, i) end
  local of = who == 'gov' and Hall.mayorHere(t)
  if of then of.appr = min(100, of.appr + 3) end
  Town.touch(t)
  S.note(c and S.F(L('Подряд взял {1}. Обещают за {2} нед.', '{1} took the job. They promise {2} weeks.'), S.People.name(c), K.weeks(k) * Hall.KIND:get(c.k)[5] // 100)
    or S.F(L('Участок ваш, материалы завезли. Работы дней на {1}: «Своя стройка» на участке.', 'The plot is yours and the materials are there. About {1} days of work: "My building site" on the plot.'), st.self.left))
  U.back(); U.back()
  return true
end

-- ---------------------------------------------------------------- the plan
U.screens.project = function(a)
  local t = town(a)
  if not t then return { { 'h', L('Стройка', 'Building') } } end
  if job.a ~= a then
    job = { a = a, who = a.who or 'hero', at = a.at, biz = a.biz, kinds = a.kinds or {}, home = a.home, n = 1, c = 3, p = 1, fl = 1, rm = 2 }
    local k = cur()
    job.w = (job.home or not woodOk(k)) and 2 or 1
  end
  local b = { {}, { 's', Town.name(t) .. L(' · шаг 1 из 2: что строим', ' · step 1 of 2: what to build') } }
  if job.home then
    b[#b + 1] = { 't', L('Назначение', 'What it is for') }
    for n, u in ipairs(USE) do b[#b + 1] = { 'b', (job.p == n and '[x]  ' or '[  ]  ') .. T(u), function()
      job.p = n; if n > 1 and job.rm < 3 then job.fl, job.rm = 2, 4 end
    end } end
  elseif #job.kinds > 1 then
    local row = { 'g' }
    for n, id in ipairs(job.kinds) do row[#row + 1] = { T(K.list[K.by[id]].name), function() job.n = n end, job.n == n } end
    b[#b + 1] = row
  end
  local k = cur()
  if not k.open then
    b[#b + 1] = { 't', L('Стены', 'Walls') }
    local row, year = { 'g' }, S.year()
    for w = 1, H.walls().n do
      local x = H.walls():get(w)
      if year >= x[4] and (w ~= 1 or woodOk(k)) then row[#row + 1] = { T(x[1]) .. (job.home and S.F(L(' · до {1} эт.', ' · {1} fl.'), TALL[w]) or ''), function() job.w = w end, job.w == w } end
    end
    b[#b + 1] = row
    if not woodOk(k) then b[#b + 1] = { 's', L('Деревом такое здание не строят.', 'Such a building is not built of wood.') } end
  end
  if job.w == 1 and not woodOk(k) then job.w = 2 end
  k = cur()
  local wl = H.walls():get(job.w)
  if job.home then
    local top = most()
    job.fl, job.rm = clamp(job.fl, 1, top), clamp(job.rm, 1, 5)
    k = cur()
    if top > 1 then b[#b + 1] = { 'slide', L('Этажей', 'Floors'), job.fl, top, function(v) job.fl = v end }
    else b[#b + 1] = { 'r', L('Этажей', 'Floors'), '1' } end
    b[#b + 1] = { 'slide', L('Комнат на этаже', 'Rooms a floor'), job.rm, 5, function(v) job.rm = v end }
    b[#b + 1] = { 's', L('Назначение каждой комнаты можно сменить на плане дома, когда он встанет. Первый этаж дороже: фундамент.', 'Each room can be given another use on the plan of the house once it stands. The ground floor costs more: the foundation.') }
  else
    local n = 0
    for _, r in ipairs(rowsFor(k)) do n = n + #r end
    b[#b + 1] = { 's', S.F(L('Помещений по проекту: {1}. Пристроить можно потом, на плане здания.', 'Rooms in the plan: {1}. More can be added later on the plan of the building.'), n) }
  end
  b[1] = { 'h', S.F(L('Проект: {1}', 'The plan: {1}'), T(k.name)) .. (k.open and '' or ', ' .. S.lower(T(wl[1]))) }
  local sum = base(t, k)
  b[#b + 1] = { 'r', L('Здание', 'The building'), S.money(sum) }
  if job.who == 'hero' and needLand(t) then b[#b + 1] = { 'r', L('Участок', 'The plot'), S.money(Town.land(t)) } end
  if not k.open then b[#b + 1] = { 's', S.F(L('Стены: {1} · цена клетки {2}% от обычной.', 'Walls: {1} · {2}% of the usual price of a cell.'), S.lower(T(wl[1])), wl[2]) } end
  b[#b + 1] = { 'b', L('Дальше: кто будет строить', 'Next: who will build it'), function() U.go('tender', a) end }
  return b
end

-- ---------------------------------------------------------------- who builds, and the money
U.screens.tender = function(a)
  local t = town(a)
  if not t or job.a ~= a then return { { 'h', L('Стройка', 'Building') } } end
  local k = cur()
  local sum0 = base(t, k)
  local b = { { 'h', S.F(L('Стройка: {1}', 'Building: {1}'), T(k.name)) }, { 's', Town.name(t) .. L(' · шаг 2 из 2: кто строит и на какие деньги', ' · step 2 of 2: who builds and with what money') } }
  -- one's own hands: a wooden home, and one site at a time
  local mine = job.who == 'hero' and k.cap > 0 and k.cap <= 8 and job.w == 1 and not S.st.self
  if not mine and job.c == 0 then job.c = 3 end
  local c = job.c > 0 and Hall.crews(t)[job.c]
  local sum = c and Hall.price(c, sum0, job.who == 'hero') or sum0 * 45 // 100
  local land = job.who == 'hero' and needLand(t) and Town.land(t) or 0
  local old = job.at and t.plots[job.at] ~= 0 and Town.at(t, job.at)
  if old then land = land + Hall.razeCost(t, old) end
  b[#b + 1] = { 'h', L('Кто будет строить', 'Who will build it') }
  if mine then
    b[#b + 1] = { 'b', (job.c == 0 and '[x]  ' or '[  ]  ') .. L('Сам, своими руками', 'Myself, with my own hands'), function() job.c = 0 end, S.money(sum0 * 45 // 100) }
    b[#b + 1] = { 's', L('Платите только за материалы. Долго: по 3–4 часа в день. Есть надо больше, силы и здоровье уходят быстрее.', 'You pay for materials only. It is slow: three or four hours a day. You eat more and lose strength and health faster.') }
  end
  Hall.crewRows(b, t, sum0, job.c, function(n) job.c = n end, job.who)
  b[#b + 1] = { 'h', L('Деньги', 'The money') }
  b[#b + 1] = { 'r', L('Цена', 'Price'), S.money(sum + land) .. (land > 0 and L(' с участком', ' with the plot') or '') }
  b[#b + 1] = { 'r', L('Срок', 'Time'), c and S.F(L('около {1} нед.', 'about {1} weeks'), K.weeks(k) * Hall.KIND:get(c.k)[5] // 100) or S.F(L('{1} дней вашей работы', '{1} days of your own work'), K.weeks(k) * 10) }
  local short = Hall.purse(t, job.who) < sum + land and (job.who == 'hero' and L('Не хватает ваших денег.', 'You are short of money.') or L('В казне не хватает денег.', 'The treasury is short of money.')) or nil
  b[#b + 1] = { 'b', job.who == 'hero' and S.F(L('Строить на свои · {1}', 'Build with my own money · {1}'), S.money(sum + land)) or S.F(L('Строить из казны · {1}', 'Build from the treasury · {1}'), S.money(sum)),
    function() start(t, k, sum) end, nil, short }
  if job.who == 'hero' and S.Money then b[#b + 1] = S.Money.creditRow(k.cap > 0 and 'h' or 'b', sum + land, function() return start(t, k, sum) end) end
  return b
end

-- ---------------------------------------------------------------- one's own hands on one's own site
local function mySite(t, i)
  local s = S.st.self
  if s and s.t == t.id and s.i == i then
    -- sold or pulled down before it stood: the hands are free again
    if Town.ownerOf(t.plots[i]) ~= 2 or Town.stageOf(t.plots[i]) ~= 1 then S.st.self = nil; return end
    return s
  end
end
function Hall.selfSite(t, i) return mySite(t, i) ~= nil end
local function work(t, i)
  local st, h = S.st, S.st.hero
  local s = mySite(t, i)
  if not s then return end
  s.left = s.left - 1
  s.day = st.day
  st.min = st.min + 210
  Hero.fx({ energy = -Hero.tire(22, true), food = -12 })
  if s.left % 3 == 0 then Hero.fx({ health = -1 }, 'tired') end
  if s.left <= 0 then
    st.self = nil
    -- the last nail: the house is finished with the next week's turn
    t.plots[i] = t.plots[i] & ~(255 << 8) | 1 << 8
    S.note(L('Последний гвоздь забит. С понедельника можно въезжать.', 'The last nail is in. You can move in from Monday.'))
  else S.note(S.F(L('Ещё день на стройке. Осталось дней: {1}.', 'Another day on the site. Days left: {1}.'), s.left)) end
end
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local s = mySite(t, i)
  if not s then return end
  local st, h = S.st, S.st.hero
  local off = h.town ~= t.id and L('Стройка в другом городе.', 'The site is in another town.')
    or st.min + 210 > S.DAY and L('Сегодня уже поздно.', 'It is too late today.')
    or h.job and s.day == st.day and L('С работой — не больше одной смены на стройке в день.', 'With a post: one turn on the site a day at most.')
    or h.energy < 25 and L('Нет сил.', 'No strength left.') or nil
  b[#b + 1] = { 'b', L('Своя стройка: поработать', 'My building site: work'), function() work(t, i) end, L('3,5 ч', '3.5 h'), off }
  b[#b + 1] = { 's', S.F(L('Осталось дней работы: {1}.', 'Days of work left: {1}.'), s.left) }
end
