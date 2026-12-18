-- The country and its big works. A tax has two parts: the town's (its mayor raises and lowers it) and the
-- country's (the same in every town of the country; the mayor has no say in it). Both are taken from the official
-- pay of the residents and of the hero; odd jobs and dark dealings pay none. The country's tax goes to the country's
-- treasury, kept in the capital as an account of its own (capital.state), apart from the capital's own town
-- treasury. From it the country helps towns whose treasury is empty, and builds big works: railways, water mains,
-- electric power, highways. They cost a great deal, as a country's works do, and are begun only when the money is
-- there. A country short of money raises its tax, one with money to spare lowers it; wars and the times raise it.
-- A town has big works of its own (a new station, a tram, a water main), paid from its treasury: the hero-mayor
-- begins them, other mayors begin them when the treasury allows.
-- st.nt[nation] = { base, r = rate %, i/o = this year's in/out, li/lo = last year's, d = {done id = year},
--   c = { id, weeks left, cents a week, town } }; t.big = { done id = year }; t.bw = { id, weeks left, cents a week }
local S = Sim
local L, T, Town, U, W, K = S.L, S.T, S.Town, S.U, S.W, S.K
local TL = S.Towns
local clamp, max, min, hash = S.clamp, math.max, math.min, S.hash
local ST = {}
S.State = ST

-- ---------------------------------------------------------------- what the works give
-- id, first year, dollars for each person of the country (the town's: dollars + dollars a resident), weeks,
-- what it gives: sick/crime/trade per cent, care/clean/safe scales, reach (the road to market), pull (newcomers),
-- mud (no spring mud), and for a town the least people and what must be there
local NATW = {
  { 'rail', 1860, 0, 0 },
  { 'water', 1880, 14, 52, { sick = -30, clean = 1 } },
  { 'univ', 1890, 10, 60, {} },
  { 'med', 1890, 9, 40, { care = 1, sick = -10 } },
  { 'police', 1900, 7, 30, { crime = -20, safe = 1 } },
  { 'power', 1910, 22, 80, { trade = 8 } },
  { 'roads', 1925, 18, 70, { reach = 4, mud = 1 } },
  { 'air', 1935, 16, 60, { reach = 2 } },
  { 'housing', 1955, 25, 90, { pull = 5, care = 1 } },
}
local TOWNW = {
  { 'station', 1880, 20000, 4, 30, { reach = 3, pull = 5 }, 1500, 'rail' },
  { 'paving', 1870, 10000, 3, 20, { clean = 1, mud = 1 }, 600 },
  { 'water', 1880, 15000, 5, 30, { sick = -30, clean = 1 }, 1000 },
  { 'square', 1880, 12000, 3, 20, { pull = 5, clean = 1 }, 800 },
  { 'hospital', 1890, 30000, 4, 40, { care = 1 }, 2000, nil, 'hospital' },
  { 'tram', 1895, 30000, 6, 50, { trade = 6, pull = 5 }, 3000 },
  { 'power', 1905, 25000, 5, 40, { trade = 5, safe = 1 }, 1500 },
  { 'stadium', 1925, 40000, 4, 40, { pull = 5 }, 4000, nil, 'stadium' },
}
local NBY, TBY = {}, {}
for k, e in ipairs(NATW) do NBY[e[1]] = k end
for k, e in ipairs(TOWNW) do TBY[e[1]] = k end
-- name, what it is; the third line is the paper's when it is done
local DECK = S.data({
  n_rail = { {'Железная дорога','A railway'}, {'Рельсы до {1}: товар уходит на рынок почти без потерь, ходят поезда.','Rails to {1}: goods reach the market with hardly any loss, and trains run.'}, {'К {1} пришла железная дорога. Первый поезд встречал весь город и оркестр.','The railway has reached {1}. The whole town and a band met the first train.'} },
  n_water = { {'Водопровод и канализация по всей стране','Water mains and sewers across the country'}, {'Чистая вода в каждом городе: эпидемии реже, улицы чище.','Clean water in every town: fewer epidemics, cleaner streets.'}, {'Страна достроила водопровод. Колодцы закрыли, вёдра скучают.','The country has finished its water mains. The wells are shut and the buckets are bored.'} },
  n_univ = { {'Университет в столице','A university in the capital'}, {'Большой университет для всей страны.','A great university for the whole country.'}, {'В столице открылся университет. Студенты уже спорят с профессорами.','A university has opened in the capital. The students already argue with the professors.'} },
  n_med = { {'Земская медицина','Country doctors'}, {'Врачи и фельдшеры на жалованье страны в каждом городе.','Doctors and nurses paid by the country in every town.'}, {'По всей стране работают врачи на жалованье казны. Знахари в обиде.','Doctors paid by the treasury now work across the country. The quacks are offended.'} },
  n_police = { {'Государственная полиция','A national police'}, {'Полиция страны помогает городовым: краж меньше, улицы спокойнее.','The country\'s police help the constables: less theft, calmer streets.'}, {'Создана полиция страны. Карманники собрались на совещание.','A national police has been formed. The pickpockets have called a meeting.'} },
  n_power = { {'Электрификация','Electrification'}, {'Электростанции и провода по всей стране: мастерские и лавки работают дольше.','Power stations and wires across the country: workshops and shops work longer.'}, {'Страна зажгла лампочки. Керосинщики переучиваются на монтёров.','The country has switched the bulbs on. The oil sellers are retraining as electricians.'} },
  n_roads = { {'Шоссейные дороги','Paved highways'}, {'Шоссе между городами: товар доезжает лучше, распутица больше не страшна.','Paved roads between towns: goods arrive in better shape, the spring mud no longer matters.'}, {'Страна проложила шоссе. Возчики жалуются, что не на что жаловаться.','The country has laid its highways. The carters complain there is nothing to complain about.'} },
  n_air = { {'Авиалинии','Airlines'}, {'Аэродромы и почтовые самолёты: срочный товар и почта летят по воздуху.','Airfields and mail planes: urgent goods and post go by air.'}, {'Над страной полетели почтовые самолёты. Голуби подали жалобу.','Mail planes fly over the country. The pigeons have lodged a complaint.'} },
  n_housing = { {'Жилищная программа','A housing programme'}, {'Страна строит и ремонтирует жильё в каждом городе: переезжать проще, живут здоровее.','The country builds and mends housing in every town: moving is easier, people live healthier.'}, {'Страна закончила жилищную программу. Новосёлы спорят, кому достался балкон.','The country has finished its housing programme. The newcomers argue over who got the balcony.'} },
  t_station = { {'Новый вокзал','A new railway station'}, {'Большой каменный вокзал: больше поездов, приезжим удобнее.','A big stone station: more trains, easier for newcomers.'}, {'{1}: открыт новый вокзал. Часы на башне спешат, но красиво.','{1}: the new station is open. The clock on the tower runs fast, but it is beautiful.'} },
  t_paving = { {'Мощёные улицы','Paved streets'}, {'Булыжник на всех улицах: чище, и весной возы не вязнут.','Cobbles in every street: cleaner, and the carts do not get stuck in spring.'}, {'{1}: улицы замостили. Грязь уехала жить в соседний город.','{1}: the streets are paved. The mud has moved to the next town.'} },
  t_water = { {'Городской водопровод','A town water main'}, {'Вода в каждом доме: болеют реже, на улицах чище.','Water in every house: less illness, cleaner streets.'}, {'{1}: заработал водопровод. Водовозы открыли трактир.','{1}: the water main works. The water carriers have opened a tavern.'} },
  t_square = { {'Набережная и сквер','An embankment and a square'}, {'Место для прогулок: город красивее, сюда охотнее переезжают.','A place to walk: the town is prettier and people move here more gladly.'}, {'{1}: открыли сквер. Голуби заняли лучшие скамейки.','{1}: the square is open. The pigeons took the best benches.'} },
  t_hospital = { {'Новая больница','A new hospital'}, {'Больница на сорок коек с хирургом.','A hospital of forty beds with a surgeon.'}, {'{1}: открылась новая больница. Чихать теперь не страшно.','{1}: a new hospital has opened. Sneezing is no longer frightening.'} },
  t_tram = { {'Трамвай','A tram'}, {'Трамвай через весь город: торговля бойчее, жить удобнее.','A tram across the town: brisker trade, easier living.'}, {'{1}: пошёл трамвай. Извозчики смотрят ему вслед.','{1}: the tram runs. The cabmen watch it go.'} },
  t_power = { {'Городская электростанция','A town power station'}, {'Свет в домах и на улицах: лавки работают дольше, ночью спокойнее.','Light in houses and streets: shops stay open later, the nights are calmer.'}, {'{1}: дали электричество. Свечной лавке посочувствовали.','{1}: the electricity is on. The candle shop has everyone\'s sympathy.'} },
  t_stadium = { {'Большой стадион','A great stadium'}, {'Стадион на десять тысяч мест: город становится заметным.','A stadium for ten thousand: the town gets noticed.'}, {'{1}: открыт большой стадион. На трибунах уже спорят о судье.','{1}: the great stadium is open. The stands are already arguing about the referee.'} },
  up = {'{1}: страна подняла налог до {2}% — казне не хватает денег.','{1}: the country has raised its tax to {2}% — the treasury is short of money.'},
  down = {'{1}: страна снизила налог до {2}% — в казне есть запас.','{1}: the country has lowered its tax to {2}% — the treasury has a reserve.'},
  times = {'{1}: время тревожное, страна подняла налог до {2}%.','{1}: these are uneasy times; the country has raised its tax to {2}%.'},
  start = {'{1}: страна начала большую стройку — {2}.','{1}: the country has begun a great work — {2}.'},
})

-- ---------------------------------------------------------------- the country's treasury and tax
local function natOf(t) return t.nat or 1 end
local function era() local y = S.year(); return (y >= 1914 and 3 or 0) + (y >= 1940 and 4 or 0) end
local function rec(n)
  local st = S.st
  st.nt = st.nt or {}
  local r = st.nt[n]
  if not r then
    r = { base = 3 + hash(st.seed, n, 9701) % 5, i = 0, o = 0, d = {}, e = era() }
    r.r = r.base + r.e
    st.nt[n] = r
  end
  return r
end
ST.rec = rec
function TL.ntax(t) return rec(natOf(t)).r end
-- the country's account: the capital's 'state'
function TL.stateAcc(t)
  local cap = TL.capital(t)
  if not cap then return end
  if not cap.state then cap.state = 0 end
  return { cap.id, 'state' }, cap
end
-- the country may go into debt to help its towns, as far as a few dollars a head of its people
function TL.canLend(t, sum)
  local _, cap = TL.stateAcc(t)
  return cap and cap.state - sum >= -TL.people(cap) * 400
end
-- a week of a town's taxes at a rate, as money() in 30_town takes them
function TL.taxes(t, rate)
  local c, e = Town.scan(t), t.emp or 0
  if c.jobs == 0 then return 0 end
  return (e * 620 + c.prod * e // c.jobs * 400 + c.trade * e // c.jobs * 200) * rate // 100
end
-- what came into and went out of each country's treasury this year
local pay0 = S.pay
function S.pay(from, to, sum, why)
  pay0(from, to, sum, why)
  local tw = S.st and S.st.towns
  if type(to) == 'table' and to[2] == 'state' then local r = rec(natOf(tw[to[1]])); r.i = r.i + sum // 100 end
  if type(from) == 'table' and from[2] == 'state' then local r = rec(natOf(tw[from[1]])); r.o = r.o + sum // 100 end
end

-- ---------------------------------------------------------------- what the done works give
local function add(e, key) return e and e[key] or 0 end
local function sum(t, key)
  local n = 0
  local r = S.st.nt and S.st.nt[natOf(t)]
  -- a work that is not kept up (below 4/10) gives nothing
  if r then for id in pairs(r.d) do local e = NATW[NBY[id]]; if (r.q and r.q[id] or 10) >= 4 then n = n + add(e and e[5], key) end end end
  if t.big then for id in pairs(t.big) do local e = TOWNW[TBY[id]]; if (t.bq and t.bq[id] or 10) >= 4 then n = n + add(e and e[6], key) end end end
  return n
end
function ST.has(t, key) return sum(t, key) > 0 end
local R = S.Rules
local pct0, scales0 = R.pct, R.scales
function R.pct(t, what) return max(10, pct0(t, what) + sum(t, what)) end
function R.scales(t, d)
  scales0(t, d)
  d.care, d.clean, d.safe = d.care + sum(t, 'care'), d.clean + sum(t, 'clean'), d.safe + sum(t, 'safe')
end
local market0 = TL.market
function TL.market(t)
  local reach, mk, km, rail = market0(t)
  if mk then
    reach = reach + sum(t, 'reach')
    local mo = S.month()
    if not rail and (mo == 3 or mo == 4) and sum(t, 'mud') > 0 then reach = reach + 15 end
    reach = min(99, reach)
  end
  return reach, mk, km, rail
end
local pull0 = Town.pull
function Town.pull(t) return pull0(t) + sum(t, 'pull') end

-- ---------------------------------------------------------------- the works of a country
local function people(n) local cap = TL.capital({ nat = n }); return cap and TL.people(cap) or 0 end
-- the biggest town of the country without rails that a road joins to the rails
local function railTarget(n)
  local best
  for _, t in ipairs(S.st.towns) do
    if natOf(t) == n and not t.cap and Town.pop(t) >= 400 and not Town.rail(t) and not (S.Towns.gone and S.Towns.gone(t)) and (not best or Town.pop(t) > Town.pop(best)) then best = t end
  end
  if not best then return end
  local cap = TL.capital(best)
  local path = cap and W.route(best.id, cap.id, 'foot')
  if not path then return end
  local km = 0
  for _, leg in ipairs(path.legs) do if leg[4] ~= 1 then km = km + leg[3] end end
  return best, path, km
end
-- what a work of the country costs and how long it takes
local function natCost(n, e)
  if e[1] == 'rail' then
    local t, _, km = railTarget(n)
    if not t then return end
    return max(50000, km * 2500) * 100, 20 + km // 2, t
  end
  if e[1] == 'univ' then local cap = TL.capital({ nat = n }); if not cap or Town.count(cap, 'university') > 0 then return end end
  return max(150000, people(n) * e[3]) * 100, e[4]
end
-- the next work the country wants, if any
local function natNext(n, r)
  local y = S.year()
  for _, e in ipairs(NATW) do
    if y >= e[2] and (e[1] == 'rail' or not r.d[e[1]]) then
      local cost, weeks, t = natCost(n, e)
      if cost then return e, cost, weeks, t end
    end
  end
end
function ST.next(n, r) return natNext(n, r) end
local function natDone(n, r)
  local c = r.c
  r.c = nil
  local e = NATW[NBY[c[1]]]
  local cap = TL.capital({ nat = n })
  local hn = S.st.hero and natOf(S.Hero.town())
  if c[1] == 'rail' then
    local t = S.st.towns[c[4]]
    local path = t and cap and W.route(t.id, cap.id, 'foot')
    if path then for _, leg in ipairs(path.legs) do leg[4] = 1 end end
    W.graph, W.nets = nil, nil
    if S.st.tl then for _, x in pairs(S.st.tl) do x.mm = nil end end
    if t and hn == n then S.news(DECK:get('n_rail')[3], S.st.hero.town, Town.pair(t)) end
    return
  end
  r.d[c[1]] = S.year()
  if c[1] == 'univ' and cap then Town.build(cap, K.by.university, true, 1) end
  if hn == n then S.news(DECK:get('n_' .. c[1])[3], S.st.hero.town) end
  Town.touch(cap or S.st.towns[1])
end

-- ---------------------------------------------------------------- the works of a town
local function townCost(t, e) return (e[3] + Town.scan(t).res * e[4]) * 100, e[5] end
-- why a town cannot have a work yet; nil when it can
local function townWhy(t, e)
  if t.big and t.big[e[1]] then return L('построено', 'built') end
  if S.year() < e[2] then return S.F(L('появится в {1} году', 'comes in {1}'), e[2]) end
  if Town.scan(t).res < e[7] then return S.F(L('нужно {1} жителей', 'needs {1} residents'), e[7]) end
  if e[8] == 'rail' and not Town.rail(t) then return L('нужна железная дорога', 'needs a railway') end
end
local function townBegin(t, e)
  local cost, weeks = townCost(t, e)
  t.bw = { e[1], weeks, cost // weeks + 1 }
  Town.touch(t)
end
local function townDone(t)
  local id = t.bw[1]
  t.bw = nil
  t.big = t.big or {}
  t.big[id] = S.year()
  local e = TOWNW[TBY[id]]
  if e[9] then Town.build(t, K.by[e[9]], true, 1) end
  local of = S.st.civ and S.st.civ.of
  if of and of.c == t.id then of.appr = clamp(of.appr + 6, 0, 100) end
  if S.Press and S.Press.note then S.Press.note('town', DECK:get('t_' .. id)[3], t.id, Town.pair(t)) else S.news(DECK:get('t_' .. id)[3], t.id, Town.pair(t)) end
  Town.touch(t)
end

-- ---------------------------------------------------------------- the week and the year
-- a week of upkeep of a finished work: paid, it holds and is mended a step a month; unpaid, it loses a step every
-- six weeks. Returns the new condition
local function keep(acc, purse, fee, t, q, wk)
  q = q or 10
  if purse >= fee then
    S.pay(acc, { t.id, 'folk' }, fee, 'upkeep')
    if q < 10 and wk % 4 == 0 then q = q + 1 end
  elseif wk % 6 == 0 and q > 0 then q = q - 1 end
  return q
end
S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  for _, t in ipairs(st.towns) do
    -- a town's work goes on while its treasury pays; the money goes to the builders, who live in the town
    -- the town's finished works want keeping out of its treasury, the country's out of the country's (keep, below)
    local wk = st.day // 7
    if t.big then
      t.bq = t.bq or {}
      for id in pairs(t.big) do
        local e = TOWNW[TBY[id]]
        if e then t.bq[id] = keep({ t.id, 'gov' }, t.gov, townCost(t, e) // 1500, t, t.bq[id], wk) end
      end
    end
    local bw = t.bw
    if bw then
      if t.gov >= bw[3] then
        S.pay({ t.id, 'gov' }, { t.id, 'folk' }, bw[3], 'works')
        bw[2] = bw[2] - 1
        if bw[2] <= 0 then townDone(t) end
      end
    end
    if t.cap then
      local n = natOf(t)
      local r = rec(n)
      local c = r.c
      local acc = TL.stateAcc(t)
      r.q = r.q or {}
      for id in pairs(r.d) do
        local e = NATW[NBY[id]]
        if e and e[3] > 0 then r.q[id] = keep(acc, t.state, people(n) * e[3] * 100 // 1500, t, r.q[id], wk) end
      end
      if c and t.state >= c[3] then
        -- the country's builders are paid where the work is
        local at = st.towns[c[4] or t.id] or t
        S.pay(acc, { at.id, 'folk' }, c[3], 'works')
        c[2] = c[2] - 1
        if c[2] <= 0 then natDone(n, r) end
      end
      -- a treasury too full for any need of the country gives the rest back to the world
      local top = TL.people(t) * 3000 + 30000000
      if t.state > top then S.pay(acc, 'world', t.state - top, 'reserve') end
    end
  end
end)
S.on('year', function()
  local st = S.st
  if not st or not st.towns then return end
  local h = st.hero
  local hn = h and natOf(S.Hero.town())
  local of = st.civ and st.civ.of
  for _, t in ipairs(st.towns) do
    if t.cap then
      local n = natOf(t)
      local r = rec(n)
      TL.stateAcc(t)
      r.li, r.lo, r.i, r.o = r.i, r.o, 0, 0
      local was, times = r.r, era() - (r.e or 0)
      local e, cost, weeks, at = natNext(n, r)
      -- a war or uneasy times raise the tax at once; after that the treasury decides
      if times > 0 then r.r, r.e = min(30, r.r + times), era()
      elseif t.state < 0 or r.lo > r.li and t.state < r.li * 100 then r.r = min(30, r.r + 1)
      elseif r.r > 2 and t.state > r.li * 200 and not (e and t.state >= cost) then r.r = r.r - 1 end
      if r.r ~= was and hn == n then
        S.news(DECK:get(r.r > was and (times > 0 and 'times' or 'up') or 'down'), h.town, W.NATIONS[(n + st.seed) % #W.NATIONS + 1], r.r)
      end
      -- a work is begun only with its whole price in the treasury
      if not r.c and e and t.state >= cost then
        r.c = { e[1], weeks, cost // weeks + 1, at and at.id or t.id }
        if hn == n then
          local name = S.lower(T(DECK:get('n_' .. e[1])[1])) .. (at and ' — ' .. Town.name(at) or '')
          S.news(DECK:get('start'), h.town, W.NATIONS[(n + st.seed) % #W.NATIONS + 1], name)
        end
      end
    end
    -- other mayors begin a town's work when the treasury holds its price and a half
    if not t.bw and not (of and of.c == t.id) and hash(st.seed, t.id, S.year(), 9702) % 3 == 0 then
      for _, e in ipairs(TOWNW) do
        if not townWhy(t, e) then
          local cost = townCost(t, e)
          if t.gov >= cost * 3 // 2 then townBegin(t, e) end
          break
        end
      end
    end
  end
end)

-- ---------------------------------------------------------------- the screen
local function money(c) return S.money(c) end
U.screens.works = function()
  local st = S.st
  local t = S.Hero.town()
  local n = natOf(t)
  local r = rec(n)
  local acc, cap = TL.stateAcc(t)
  local of = st.civ and st.civ.of
  local mayor = of and of.c == t.id and st.hero.town == t.id
  local b = { { 'h', L('Страна и большие стройки', 'The country and great works') } }
  b[#b + 1] = { 't', L('Налог состоит из двух частей. Городской назначает мэр. Налог страны одинаков во всех её городах, и мэр его не меняет. Оба берут с официальной зарплаты; подработки и тёмные дела налогом не облагаются.',
    'The tax has two parts. The town\'s is set by the mayor. The country\'s is the same in all its towns, and the mayor cannot change it. Both are taken from official pay; odd jobs and dark dealings pay none.') }
  b[#b + 1] = { 'r', L('Страна', 'Country'), W.natName(n) }
  b[#b + 1] = { 'r', L('Налог страны', 'Country tax'), r.r .. '%' }
  b[#b + 1] = { 'r', L('Налог города', 'Town tax'), TL.tax(t) .. '%' }
  if cap then
    b[#b + 1] = { 'r', L('Казна страны', 'Country treasury'), cap.state >= 0 and money(cap.state) or L('долг ', 'debt ') .. money(-cap.state) }
    if r.li then b[#b + 1] = { 's', S.F(L('За прошлый год в казну страны пришло {1}, ушло {2}: помощь городам с пустой казной и стройки.', 'Last year the country\'s treasury took in {1} and paid out {2}: help for towns with an empty treasury, and works.'), money(r.li * 100), money(r.lo * 100)) } end
    b[#b + 1] = { 's', L('Не хватает денег — страна поднимает налог; есть запас — снижает. В войну и в тревожные годы налог растёт.', 'Short of money, the country raises its tax; with a reserve, it lowers it. In war and uneasy years the tax grows.') }
  end
  b[#b + 1] = { 'h', L('Стройки страны', 'Works of the country') }
  if r.c then
    local w = DECK:get('n_' .. r.c[1])
    local at = st.towns[r.c[4]]
    b[#b + 1] = { 'note', S.F(L('Строится: {1}. Осталось {2} нед., {3} в неделю.', 'Being built: {1}. {2} weeks left, {3} a week.'), T(w[1]) .. (r.c[1] == 'rail' and at and ' — ' .. Town.name(at) or ''), r.c[2], money(r.c[3])) }
  end
  for _, e in ipairs(NATW) do
    if r.d[e[1]] then
      local q = r.q and r.q[e[1]] or 10
      b[#b + 1] = { 's', S.F(L('{1}: построено в {2} году, состояние {3}/10{4}.', '{1}: built in {2}, condition {3}/10{4}.'), T(DECK:get('n_' .. e[1])[1]), r.d[e[1]], q, q < 4 and L(', в упадке', ', decayed') or '') }
    end
  end
  local e, cost, _, at = natNext(n, r)
  if e and not r.c then
    local w = DECK:get('n_' .. e[1])
    b[#b + 1] = { 's', S.F(L('Следующая: {1} — {2} Стоит {3}; начнут, когда в казне будет вся сумма.', 'Next: {1} — {2} It costs {3}; it begins when the treasury holds the whole sum.'), T(w[1]), S.F(T(w[2]), at and Town.name(at) or ''), money(cost)) }
  end
  b[#b + 1] = { 'h', S.F(L('Стройки города — {1}', 'Works of the town — {1}'), Town.name(t)) }
  b[#b + 1] = { 'r', L('Казна города', 'Town treasury'), money(t.gov) }
  if t.bw then
    b[#b + 1] = { 'note', S.F(L('Строится: {1}. Осталось {2} нед., {3} в неделю.', 'Being built: {1}. {2} weeks left, {3} a week.'), T(DECK:get('t_' .. t.bw[1])[1]), t.bw[2], money(t.bw[3])) }
  end
  for _, e in ipairs(TOWNW) do
    local w = DECK:get('t_' .. e[1])
    local why = townWhy(t, e)
    if not (why and S.year() < e[2]) then
      local cost, weeks = townCost(t, e)
      b[#b + 1] = { 'h', T(w[1]) }
      b[#b + 1] = { 's', T(w[2]) }
      if why then
        local q = t.big and t.big[e[1]] and (t.bq and t.bq[e[1]] or 10)
        b[#b + 1] = { 's', S.cap(why) .. (q and S.F(L(' в {1} году. Состояние {2}/10, содержание {3} в нед.', ' in {1}. Condition {2}/10, upkeep {3} a week.'), t.big[e[1]], q, money(townCost(t, e) // 1500)) .. (q < 4 and L(' В упадке: толку нет.', ' Decayed: no use.') or '') or '.') }
      else
        b[#b + 1] = { 'r', L('Стоит', 'Costs'), S.F(L('{1}, {2} нед.', '{1}, {2} weeks'), money(cost), weeks) }
        if mayor then
          local wait = t.bw and L('Город уже строит.', 'The town is building already.') or t.gov < cost and L('В казне города не хватает денег.', 'The town\'s treasury is short of money.') or nil
          b[#b + 1] = { 'b', L('Начать стройку', 'Begin the work'), function()
            townBegin(t, e)
            S.note(S.F(L('Стройка начата: {1}. Казна платит каждую неделю.', 'The work has begun: {1}. The treasury pays every week.'), T(w[1])))
          end, nil, wait }
        end
      end
    end
  end
  if not mayor then b[#b + 1] = { 's', L('Стройки города начинает мэр, когда в казне есть деньги.', 'The mayor begins the town\'s works when the treasury has the money.') } end
  return b
end
local office0 = U.screens.office
U.screens.office = function()
  local b = office0()
  local of = S.st.civ and S.st.civ.of
  if of and S.st.hero.town == of.c then table.insert(b, 5, { 'b', L('Большие стройки и налог страны', 'Great works and the country tax'), function() S.Civic.tab(3); U.go('great') end }) end
  return b
end
local city0 = U.screens.city
U.screens.city = function()
  local b = city0()
  local t = S.Hero.town()
  local done = {}
  if t.big then for _, e in ipairs(TOWNW) do if t.big[e[1]] then done[#done + 1] = S.lower(T(DECK:get('t_' .. e[1])[1])) end end end
  if done[1] then b[#b + 1] = { 's', L('Построено городом: ', 'Built by the town: ') .. table.concat(done, ', ') .. '.' } end
  b[#b + 1] = { 'b', L('Великие стройки, налог страны', 'Great works, the country tax'), function() S.Civic.tab(3); U.go('great') end }
  return b
end
