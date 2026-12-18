-- The house: a home of the hero's own cut open, as the old game had it. Rooms with purposes, comforts for the whole
-- house, a room or a floor added, and the choice between living there, letting to a family and letting by the room.
-- The rules are the new ones: the house is a plot of the town (kind, condition, residents), the rent comes from the
-- town's residents through S.pay, and a house never returns more than about an eighth of its worth a year.
-- What is kept: S.st.houses[town * 1000 + plot] = { k = kind, r = { 'kl', 'b' } (rooms by floor, the ground floor
-- first, a letter a room), up = 'sg' (comforts), inv = cents put into rooms and comforts, m = 0 | 1 a family | 2 by
-- the room, q = the size of the family, w = wear from lodgers, own = the hero owns it }. A house nobody has changed
-- has no record: its rooms come from its look.
local S = Sim
local L, K, Town, Hero, A, U, Iso, Scene = S.L, S.K, S.Town, S.Hero, S.A, S.U, S.Iso, S.Scene
local scr = U.screens
local fl, min, max, clamp = math.floor, math.min, math.max, S.clamp
local RATE = 40                     -- one dollar of the old game in cents of this one
local H = {}
S.House = H
local function sums(s) return (s:gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)) end

-- letter, name, price in old dollars, what it gives, ground floor only, from what year, needs land of its own
local ROOMS = {
  { 'b', {'Спальня','Bedroom'}, 14, {'хватает одной: без спальни утром меньше сил','one is enough: without a bedroom you rise less rested'} },
  { 'k', {'Кухня','Kitchen'}, 20, {'хватает одной: сытость +5 в день','one is enough: food +5 a day'} },
  { 'l', {'Гостиная','Living room'}, 18, {'хватает одной: настроение +2 в день','one is enough: mood +2 a day'} },
  { 'o', {'Библиотека','Library'}, 28, {'умение +1 в неделю за каждую, до двух','skill +1 a week for each, up to two'} },
  { 'w', {'Мастерская','Workshop'}, 48, {'вечерний заработок по вашему ремеслу','evening earnings from your craft'} },
  { 'n', {'Детская','Nursery'}, 30, {'близость с детьми +1 в неделю','closeness with the children +1 a week'} },
  { 'g', {'Спортзал','Gym'}, 30, {'здоровье +1 в неделю, настроение +1 в день','health +1 a week, mood +1 a day'} },
  { 'f', {'Кабинет','Office'}, 36, {'ваши заведения в этом городе приносят на двадцатую долю больше','your businesses in this town bring in a twentieth more'} },
  { 'r', {'Комната жильцу','Room to let'}, 26, {'жилец платит каждую неделю, тихо и спокойно','a lodger pays every week, quiet and calm'} },
  { 'd', {'Койки','Bunk beds'}, 34, {'четыре койки: доход в полтора раза больше, износ быстрее','four bunks: one and a half times the income, faster wear'} },
  { 's', {'Магазин','Shop'}, 70, {'аренда под магазин, только первый этаж; в большом городе платят больше','let as a shop, ground floor only; a big town pays more'}, true },
  { 'p', {'Цех','Production'}, 95, {'аренда под производство, только первый этаж; шум: настроение -2','let for production, ground floor only; noise: mood -2'}, true },
  { 'a', {'Баня','Bathhouse'}, 36, {'настроение +3 каждый вечер, всегда чисто; только первый этаж','mood +3 every evening, always clean; ground floor only'}, true, nil, true },
  { 'c', {'Гараж','Garage'}, 55, {'машины не ржавеют, ремонт вдвое дешевле; только первый этаж','vehicles do not rust, repairs are half price; ground floor only'}, true, 1905, true },
}
local ROOM = {}
for _, d in ipairs(ROOMS) do ROOM[d[1]] = d end
-- letter, name, price in old dollars, what it gives, from what year, the short name
-- What a whole house can be bettered with. Light, water and the garden are not bought: the mains reach every house
-- in their year (light 1912, water 1925), and a wooden house stands in its garden. Furniture comes with each room:
-- its quality is chosen room by room (QUAL below). Old saves keep their letters: s is the boiler, f the facade
local UP = {
  { 's', {'Модернизация котельной','A new boiler'}, 24, {'зимой здоровье крепче: +1 в неделю','better health in winter: +1 a week'}, nil, {'Котёл','Boiler'} },
  { 'o', {'Дорогие окна','Fine windows'}, 30, {'тихо и тепло: настроение +1 в день','quiet and warm: mood +1 a day'}, nil, {'Окна','Windows'} },
  { 'f', {'Внешняя отделка','Facing of the front'}, 22, {'плата жильцов +20%, дом дороже','tenants pay 20% more, the house is worth more'}, nil, {'Фасад','Front'} },
  { 'y', {'Фильтр для воды','A water filter'}, 18, {'здоровье +1 в неделю','health +1 a week'}, 1925, {'Фильтр','Filter'} },
}
-- the quality of a room: plain comes with it; good costs 60% of the room again, fine 150% more (not in a wooden house)
local QUAL = { {'простая','plain'}, {'хорошая','good'}, {'элитная','fine'} }
local QCOST = { 0, 60, 210 }
local UPBY = {}
for _, u in ipairs(UP) do UPBY[u[1]] = u end
local MAX_ROOMS, MAX_ROW, MAX_FLOORS = 12, 5, 5 -- no building is wider than five cells or taller than five floors
-- what a house has when nobody has changed it yet: by the kind and by the look, in the order of the catalogue
local PLAN = {
  hut = { { 'kb' }, { 'kb', up = 'g' }, { 'kbw' }, { 'b' }, { 'klb' } },
  house = { { 'kl', 'b' }, { 'kl', 'bb', up = 's' }, { 'kl', 'b', 'e' }, { 'kb', 'kb' } },
  rows = { { 'rrrr', 'rrrr' }, { 'ddddd' }, { 'rrrrr', 'rrrrr', up = 's' }, { 'srrr', 'rrrr' } },
  tenement = { { 'rrrr', 'rrrr', 'rrrr' }, { 'rrr', 'rrr', 'rrr', 'rrr', up = 'w' }, { 'rrrr', 'rrrr', 'rrrr', up = 'g' }, { 'rrr', 'rrr', 'rrr', 'rrr' } },
  block = { { 'rrrrr', 'rrrrr', 'rrrrr', up = 'spw' }, { 'rrr', 'rrr', 'rrr', 'rrr', 'rrr', up = 'spw' }, { 'rrrr', 'rrrr', 'rrrr', 'rrrr', up = 'spw' } },
  -- every other building is drawn by the same engine with rooms of its own (the capital letters below, and the
  -- house's: f office, k kitchen, o books, s shop, p production, a bath, c garage, l lounge, g gym, r rooms)
  farm = { { 'WWF' } }, fishery = { { 'FWN' } }, sawmill = { { 'ppF' } }, mine = { { 'BMF', 'f' } }, workshop = { { 'pF', 'f' } },
  factory = { { 'MYYF', 'fNB' } }, plant = { { 'MMYYF', 'MYYYB', 'ffNff' } }, market = { { 'CCCCG' } }, offices = { { 'fff', 'fff' } }, shop = { { 'sF' } },
  store = { { 'sssN', 'sssF', 'ff' } }, tavern = { { 'AAkF', 'rr' } }, cafe = { { 'AAk' } }, restaurant = { { 'AAAk', 'ff' } },
  inn = { { 'AkN', 'rrr' } }, bank = { { 'NNO', 'ff' } }, bath = { { 'aaB' } }, church = { { 'AAAT', 'U' } }, club = { { 'AAVk' } },
  cinema = { { 'AAAV', 'fN' } }, theatre = { { 'AAAV', 'fff' } }, library = { { 'ooo', 'of' } }, stadium = { { 'DPPPD' } },
  park = { { 'GLQSE' } }, school = { { 'JJJk', 'JJf' } }, college = { { 'JJJZ', 'AAf' } }, university = { { 'AAAZ', 'ooof', 'ffff' } },
  clinic = { { 'NH' } }, hospital = { { 'NHIXB', 'HHHRZ', 'HHHHf' } }, pharmacy = { { 'sF', 'Z' } }, townhall = { { 'NAAf', 'ffff' } },
  post = { { 'NFF', 'f' } }, police = { { 'NKKK', 'ff' } }, fire = { { 'cccB', 'rrU' } }, court = { { 'NAAf', 'ff' } },
  paper = { { 'ppf', 'ff' } }, station = { { 'AANA', 'kf' } }, depot = { { 'ccAN' } }, port = { { 'FFFN', 'f' } },
}
-- the rooms of buildings that are not homes: name, what it is, what its fittings cost in dollars
local XROOM = S.data({
  A = { {'Зал','Hall'}, {'Ряды скамей под люстрой.','Rows of benches under a chandelier.'}, 25 },
  T = { {'Алтарь','Altar'}, {'Престол, крест и свечи под высоким окном.','The altar table, a cross and candles under a tall window.'}, 80 },
  U = { {'Колокольня','Bell tower'}, {'Колокол и верёвка до самого низа.','A bell and a rope all the way down.'}, 100 },
  J = { {'Класс','Classroom'}, {'Доска, парты и ученики.','A blackboard, desks and pupils.'}, 20 },
  H = { {'Палата','Ward'}, {'Койки больных и крест на стене.','Beds for the sick and a cross on the wall.'}, 30 },
  I = { {'Операционная','Surgery'}, {'Стол под яркой лампой и хирург.','A table under a bright lamp, and the surgeon.'}, 150 },
  K = { {'Камера','Cell'}, {'Нары за решёткой.','A plank bed behind bars.'}, 25 },
  N = { {'Стойка','Counter'}, {'Окошко с решёткой: касса, приём, дежурный.','A barred window: the cashier, the clerk, the man on duty.'}, 20 },
  F = { {'Склад','Store'}, {'Ящики до потолка.','Crates up to the ceiling.'}, 8 },
  O = { {'Хранилище','Vault'}, {'Несгораемый шкаф с колесом замка.','A fireproof safe with a wheel lock.'}, 200 },
  V = { {'Сцена','Stage'}, {'Занавес и тот, кто сейчас на сцене.','The curtain and whoever is on stage now.'}, 60 },
  Z = { {'Лаборатория','Laboratory'}, {'Колбы, склянки и длинный стол.','Flasks, jars and a long table.'}, 120 },
  B = { {'Котельная','Boiler room'}, {'Котёл, манометр и труба.','A boiler, a gauge and a pipe.'}, 90 },
  W = { {'Амбар','Barn'}, {'Тюки сена и скотина.','Bales of hay and the animals.'}, 15 },
  M = { {'Плавильный цех','Smelting shop'}, {'Печь, ковш и жар до потолка: самое дорогое оборудование.','A furnace, a ladle and heat to the ceiling: the dearest plant of all.'}, 350 },
  Y = { {'Сборочный цех','Assembly shop'}, {'Верстаки, станки и лента с деталями.','Benches, machines and a belt of parts.'}, 180 },
  R = { {'Родильное отделение','Maternity ward'}, {'Колыбели в ряд и акушерка.','Cradles in a row and the midwife.'}, 60 },
  X = { {'Рентген','X-ray room'}, {'Тяжёлый аппарат за свинцовой ширмой.','A heavy apparatus behind a lead screen.'}, 250 },
  -- places under the open sky (k.open): a park, a market, a stadium have squares of ground, not rooms
  G = { {'Цветник','Flower beds'}, {'Клумбы: весной тюльпаны, летом розы.','Beds of flowers: tulips in spring, roses in summer.'}, 10 },
  Q = { {'Фонтан','Fountain'}, {'Чаша, струи и монетки на дне.','A basin, jets of water and coins on the bottom.'}, 60 },
  S = { {'Памятник','Statue'}, {'Бронзовый горожанин на гранитном постаменте.','A bronze townsman on a granite plinth.'}, 80 },
  E = { {'Живая изгородь','Hedge'}, {'Подстриженный кустарник в рост человека.','Clipped bushes as tall as a man.'}, 5 },
  L = { {'Аллея','Avenue'}, {'Липы, фонарь и скамейка.','Limes, a lamp and a bench.'}, 12 },
  C = { {'Торговые ряды','Stalls'}, {'Навес, прилавок и торговка с весами.','An awning, a counter and a market woman with scales.'}, 15 },
  D = { {'Трибуна','Stand'}, {'Скамьи уступами и болельщики.','Benches in tiers and the fans.'}, 40 },
  P = { {'Поле','Pitch'}, {'Трава, разметка и ворота.','Grass, white lines and a goal.'}, 20 },
})
-- the walls a building is put up with: per cent of the price of a cell, how fast it wears, the year it comes
local WALL = S.data({
  { {'Дерево','Wood'}, 80, 130, 0 },
  { {'Кирпич','Brick'}, 115, 90, 0 },
  { {'Камень','Stone'}, 150, 70, 0 },
  { {'Бетон','Concrete'}, 130, 60, 1930 },
})

-- ---------------------------------------------------------------------------------------------------- the record
local function keyOf(t, i) return t.id * 1000 + i end
local function total(r) local n = 0; for f = 1, #r do n = n + #r[f] end; return n end
local function count(r, code)
  local n = 0
  for f = 1, #r do local _, c = r[f]:gsub(code, ''); n = n + c end
  return n
end
local function lets(r) return count(r, '[rdsp]') end
local function has(rec, code)
  if code == 'p' then return S.year() >= 1912 end
  if code == 'w' then return S.year() >= 1925 end
  if code == 'g' then local k = K.list[rec.k or 0]; return k ~= nil and k.garden == true end
  return rec.up:find(code, 1, true) ~= nil
end
local function qOf(rec, f, c) return tonumber((rec.ql and rec.ql[f] or ''):sub(c, c)) or 1 end
-- how much finer than plain the rooms are, all together
local function fineness(rec) local n = 0; for f = 1, #rec.r do for c = 1, #rec.r[f] do n = n + qOf(rec, f, c) - 1 end end; return n end
local function priceOf(code) local d = ROOM[code]; return d and d[3] * RATE or 0 end
-- ------------------------------------------------------------------------------- what a building is worth
-- A building is its cells: each costs the walls and the floor, the ground floor more for the foundation, a stone
-- building more than a wooden one; then the fittings of each room by what it is (a smelting shop dearest of all);
-- then the comforts of a home. A village pays less for all of it and a big town more (Town.loc); wear takes off
-- what the building has lost (Town.price)
local CELL, GROUND = 14000, 140 -- cents a cell; per cent for a cell of the ground floor
local CLASS = { offices = 130, hut = 80, rows = 120, tenement = 160, block = 180, church = 150, school = 150, college = 150, university = 150,
  hospital = 150, townhall = 150, court = 150, bank = 150, police = 150, post = 130, theatre = 150, station = 150,
  mine = 130, factory = 130, plant = 130, sawmill = 110 }
local function fitting(code, k)
  if ROOM[code] then return priceOf(code) end
  local x = code:find('%u') and XROOM:get(code)
  if x then return x[3] * 100 end
  return S.Biz and S.Biz.fitting(code, k) or 0 -- a room of a business (85_biz)
end
local function cells(rows, k, cls)
  local v = 0
  cls = cls or k.open and 35 or CLASS[k.id] or 100
  for f = 1, #rows do
    for c in rows[f]:gmatch('.') do v = v + CELL * (f == 1 and GROUND or 100) // 100 * cls // 100 + fitting(c, k) end
  end
  return v
end
local function comforts(up) local v = 0; for c in (up or ''):gmatch('.') do v = v + (UPBY[c] and UPBY[c][3] or 0) * RATE end; return v end
-- a kind's price never changes: counted once
local WORTH = {}
function K.worth(k)
  local v = WORTH[k.id]
  if not v then local list = PLAN[k.id]; v = list and cells(list[1], k) + comforts(list[1].up) or false; WORTH[k.id] = v end
  return v or nil
end
-- a village is cheap to build in, a big town dear: per cent, counted once a day (a count of the town is dear)
local LOC = setmetatable({}, { __mode = "k" })
function Town.loc(t)
  local day = S.st and S.st.day or 0
  local c = LOC[t]
  if not c or c[1] ~= day then c = { day, S.px(clamp(70 + Town.pop(t) // 60, 70, 170) * 100) // 100 }; LOC[t] = c end
  return c[2]
end
-- a sum times the town's per cent, safe in 32 bits when prices have grown
local function byLoc(v, t) local l = Town.loc(t); return v // 100 * l + v % 100 * l // 100 end
H.byLoc = byLoc
function Town.cost(t, k) return byLoc(K.cost(k), t) end
local function famSize(t, i, cap) return min(cap, 2 + S.hash(S.st.seed, keyOf(t, i), 77) % 4) end
-- the house as its look gives it; nothing is kept
function H.drawn(k) return PLAN[k.id] ~= nil end
local function plan(t, i)
  local k, p = Town.at(t, i)
  local list = PLAN[k.id] or PLAN.hut
  local pl = list[((k.v or 1) - 1) % #list + 1] or list[1]
  local rec = { k = p & 63, r = {}, up = '', inv = 0, m = 0, w = 0, q = famSize(t, i, k.cap) }
  for f = 1, #pl do rec.r[f] = pl[f] end
  -- a house put up by a plan of the hero's own (99_build) has that plan's rooms
  local own = S.st.plans and S.st.plans[keyOf(t, i)]
  if own and own.k == rec.k then rec.r = {}; for f = 1, #own.r do rec.r[f] = own.r[f] end end
  local year = S.year()
  for c in (pl.up or ''):gmatch('.') do if UPBY[c] and (not UPBY[c][5] or year >= UPBY[c][5]) then rec.up = rec.up .. c end end
  return rec
end
local function get(t, i)
  local hs = S.st.houses
  local rec = hs and hs[keyOf(t, i)]
  if rec and rec.k == t.plots[i] & 63 then return rec end
end
local function view(t, i) return get(t, i) or plan(t, i) end
local function lives(t, i) local home = S.st.hero.home; return home ~= nil and home.own == true and home.town == t.id and home.plot == i end
-- the record of a house of the hero's own: made the first time it is needed
local function ensure(t, i)
  local rec = get(t, i)
  if not rec then
    local k, p = Town.at(t, i)
    rec = plan(t, i)
    if S.st.plans then S.st.plans[keyOf(t, i)] = nil end
    -- a business keeps its rooms and workshops as cells on the plan (85_biz)
    local more = k.cap == 0 and S.Biz and S.Biz.cells(t, i) or ''
    for c in more:gmatch('.') do
      local top = rec.r[#rec.r]
      if #top < MAX_ROW and (#rec.r == 1 or #top < #rec.r[#rec.r - 1]) then rec.r[#rec.r] = top .. c
      elseif #rec.r < MAX_FLOORS then rec.r[#rec.r + 1] = c end
    end
    -- people who lived in a small house when it was bought stay as a family of tenants
    if k.cap <= 8 and Town.numOf(p) > 0 and not lives(t, i) then rec.m, rec.q = 1, min(k.cap, Town.numOf(p)) end
    S.st.houses = S.st.houses or {}
    S.st.houses[keyOf(t, i)] = rec
  end
  rec.own = Town.ownerOf(t.plots[i]) == 2 or nil
  return rec
end
H.ensure = ensure
local function setNum(t, i, n)
  local p = t.plots[i]
  local old = Town.numOf(p)
  if n == old then return end
  S.st.outside = S.st.outside + old - n
  t.plots[i] = p & ~(255 << 8) | n << 8
  Town.touch(t)
end
-- how many people a small house of the hero's is meant to hold besides him; nil for a big one: the town fills it
local function want(t, i, rec, live, k)
  if k.cap > 8 then return nil end
  if Town.condOf(t.plots[i]) < 3 then return 0 end
  if rec.m == 1 and not live then return min(k.cap, rec.q or 3) end
  return min(k.cap - (live and 1 or 0), count(rec.r, 'r') + 4 * count(rec.r, 'd'))
end
-- people leave at once when there is no place for them any more; new ones come with the weeks (grow: at once)
local function sync(t, i, rec, grow)
  if not Town.isOpen(t, i) then return end
  local k, p = Town.at(t, i)
  local w = want(t, i, rec, lives(t, i), k)
  if not w then return end
  local n = Town.numOf(p)
  if n > w or grow and n < w then setNum(t, i, w) end
end

-- ----------------------------------------------------------------------------------------------------- the money
-- What a home of the hero's brings in a week. The whole of it, rooms and comforts, is worth K.cost + inv, and a
-- tenth of that a year is what it brings when it is full, sound and let: a family pays a little less, lodgers and
-- shops a little more, and never more than a quarter above that
local function income(t, i, live)
  local k, p = Town.at(t, i)
  if not k or k.cap == 0 or Town.stageOf(p) ~= 0 then return 0 end
  local cond = Town.condOf(p)
  if cond < 3 then return 0 end
  local rec = get(t, i)
  local full = (K.cost(k) + (rec and rec.inv or 0)) // 500
  local sound = 70 + cond * 3
  local num = Town.numOf(p)
  if k.cap > 8 then
    local y = full * num // k.cap * sound // 100
    if live then local n = total((rec or plan(t, i)).r); y = y * (n - 1) // n end
    return y
  end
  rec = rec or plan(t, i)
  local w = want(t, i, rec, live, k)
  local y
  if rec.m == 1 and not live then
    y = full * (has(rec, 'f') and 102 or 85) // 100
  else
    local furn = has(rec, 'f') and 120 or 100
    local pop = Town.pop(t)
    local sum = (count(rec.r, 'r') * 100 + count(rec.r, 'd') * 150) * furn // 100
      + count(rec.r, 's') * (pop < 150 and 70 or pop < 1500 and 110 or 140) + count(rec.r, 'p') * (has(rec, 'p') and 150 or 110)
    if sum == 0 then return 0 end
    y = full * sum // (total(rec.r) * 100)
    if y > full * 5 // 4 then y = full * 5 // 4 end
  end
  if w > 0 then y = y * min(num, w) // w end
  return y * sound // 100
end
H.income = income
local function homeRec()
  local st = S.st
  local home = st and st.hero and st.hero.home
  if not (home and home.own) then return end
  local t = st.towns[home.town]
  if not Town.isOpen(t, home.plot) then return end
  local k = Town.at(t, home.plot)
  if not k or k.cap == 0 then return end
  return view(t, home.plot), t, home.plot
end
-- Does the home the hero lives in have such a room ('garage', 'nursery'...) or such a comfort ('power'...)?
local NAMES = { bed = 'b', kitchen = 'k', living = 'l', books = 'o', work = 'w', nursery = 'n', gym = 'g', office = 'f', rent = 'r', dorm = 'd',
  shop = 's', plant = 'p', bath = 'a', garage = 'c' }
local UPS = { stove = 's', garden = 'g', furn = 'f', power = 'p', pipes = 'w' }
function H.has(name)
  local rec = homeRec()
  if not rec then return false end
  if UPS[name] then return has(rec, UPS[name]) end
  return NAMES[name] ~= nil and count(rec.r, NAMES[name]) > 0
end

local price0, fix0, yield0, rent0 = Town.price, Town.fix, Town.yield, Town.rent
-- what this very building is worth here: its own cells and rooms, as they stand now
-- the walls of a plot, when they were chosen at the building of it (99_build): kept by the plot, with the kind
local function wallOf(t, i)
  local v = S.st.wall and S.st.wall[keyOf(t, i)]
  return v and v // 8 == t.plots[i] & 63 and v % 8 or nil
end
H.wallOf = wallOf
function H.walls() return WALL end
function H.setWall(t, i, w) S.st.wall = S.st.wall or {}; S.st.wall[keyOf(t, i)] = (t.plots[i] & 63) * 8 + w end
-- wood wears faster than stone: per cent of the usual wear (30_town)
function Town.wear(t, i) local w = wallOf(t, i); return w and WALL:get(w)[3] or 100 end
-- what a plan costs to put up in this town: its cells with these walls, and the fittings of its rooms
function H.cost(t, k, rows, w) return byLoc(cells(rows, k, w and WALL:get(w)[2]) + (k.cap > 0 and comforts(((PLAN[k.id] or PLAN.hut)[1]).up) or 0), t) end
function H.plan(k) return (PLAN[k.id] or PLAN.hut)[1] end
local function worth(t, i)
  local k = Town.at(t, i)
  local rec = get(t, i)
  local w = wallOf(t, i)
  return byLoc(rec and cells(rec.r, k, w and WALL:get(w)[2]) + comforts(rec.up) or K.cost(k), t)
end
-- what it would fetch: the building as worn, the land, and the place (Town.spot: the quarter, the neighbours, the
-- town's trade and its streets)
function Town.price(t, i)
  local k, p = Town.at(t, i)
  local v
  if not k or Town.condOf(p) == 0 then v = price0(t, i)
  else
    v = worth(t, i) // 100 * (30 + Town.condOf(p) * 7)
    if Town.stageOf(p) == 2 then v = v // 5 * 3 end
    v = v + Town.land(t)
  end
  local sp = Town.spot(t, i)
  return v // 100 * sp + v % 100 * sp // 100
end
function Town.fix(t, i) return Town.at(t, i) and worth(t, i) // 25 or 0 end
function Town.yield(t, i)
  local k, p = Town.at(t, i)
  if not k then return 0 end
  -- an office building: every office is let, dearer in a big town, less in a worn house
  if k.id == 'offices' then
    if Town.stageOf(p) ~= 0 or Town.condOf(p) < 3 then return 0 end
    -- as much a year as a house of rooms to let returns on its worth, more in a big town
    local pop = Town.pop(t)
    return Town.price(t, i) // 500 * (pop < 600 and 80 or pop < 3000 and 100 or 125) // 100
  end
  if k.cap == 0 then
    local y = yield0(t, i)
    -- an office at home: the owner keeps his books himself
    if y > 0 then local rec, ht = homeRec(); if rec and ht == t and count(rec.r, 'f') > 0 then y = y + y // 20 end end
    return y
  end
  if Town.ownerOf(p) ~= 2 then return yield0(t, i) end
  return income(t, i, false)
end
function Town.rent(t, k, i)
  local v = rent0(t, k, i)
  local rec = i and get(t, i)
  if rec and rec.inv > 0 then v = v + v * #rec.up * 3 // 100 end
  return v
end

-- ------------------------------------------------------------------------------------------------------ the deeds
local function yardOf(k) return k.cap > 0 and k.cap <= 30 end           -- land of its own: the house can grow
local function ready(t, i, sum)
  local h = S.st.hero
  if h.town ~= t.id then S.note(L('Вы не в этом городе.', 'You are not in this town.')); return false end
  if Town.ownerOf(t.plots[i]) ~= 2 then S.note(L('Это не ваше.', 'It is not yours.')); return false end
  if Town.condOf(t.plots[i]) < 4 then S.note(L('Сначала ремонт: состояние дома ниже 4.', 'Repair first: the house is below 4.')); return false end
  if h.cash < sum then S.note(L('Не хватает ', 'You are short of ') .. S.money(sum - h.cash) .. '.'); return false end
  return true
end
local function ownRooms(rec) return total(rec.r) - lets(rec.r) end
local function setRoom(t, i, f, c, code)
  local rec = ensure(t, i)
  local k = Town.at(t, i)
  local row, d = rec.r[f], ROOM[code]
  local old = row and row:sub(c, c)
  if not d or not old or old == '' or old == code then return false end
  if d[7] and not yardOf(k) then S.note(L('В квартире это не построить: нужен свой дом.', 'Not in a flat: it takes a house of your own.')); return false end
  if d[6] and S.year() < d[6] then S.note(L('Этого ещё не придумали. Подождите до ', 'Not invented yet. Wait until ') .. d[6] .. L(' года.', '.')); return false end
  if d[5] and f > 1 then S.note(L('Это можно только на первом этаже.', 'Only on the ground floor.')); return false end
  local let, was = code:find('[rdsp]') ~= nil, old:find('[rdsp]') ~= nil
  if let and not was and lives(t, i) and ownRooms(rec) <= 1 then S.note(L('Это последняя комната, где живёте вы сами.', 'This is the last room you live in yourself.')); return false end
  local sum = d[3] * RATE
  if not ready(t, i, sum) then return false end
  S.pay('hero', { t.id, 'biz' }, sum, 'build')
  rec.r[f] = row:sub(1, c - 1) .. code .. row:sub(c + 1)
  rec.inv = max(0, rec.inv + sum - priceOf(old))
  Hero.fx({ mood = 3 })
  sync(t, i, rec)
  return true
end
-- one more room: at the end of a floor, or the first one of a new floor
-- a home on land of its own grows up to twelve rooms; a business of the hero's as far as five by five
local function canAdd(rec, k, f, biz)
  local r = rec.r
  if not (yardOf(k) and total(r) < MAX_ROOMS or biz and total(r) < MAX_ROW * MAX_FLOORS) then return false end
  if f == #r + 1 then return f <= MAX_FLOORS end
  return r[f] ~= nil and #r[f] < (f == 1 and MAX_ROW or #r[f - 1])
end
-- one more cell: walls and floor, the ground floor with its foundation; fittings come when its purpose is chosen
local function addCost(t, k, f) return CELL * (f == 1 and GROUND or 100) // 100 * (CLASS[k.id] or 100) // 100 * Town.loc(t) // 100 end
local function addRoom(t, i, f)
  local k = Town.at(t, i)
  local rec = ensure(t, i)
  local sum = addCost(t, k, f)
  if not canAdd(rec, k, f, k.cap == 0 and S.Biz and S.Biz.of(t, i)) or not ready(t, i, sum) then return false end
  S.pay('hero', { t.id, 'biz' }, sum, 'build')
  rec.r[f] = (rec.r[f] or '') .. 'e'
  rec.inv = rec.inv + sum
  S.note((f > 1 and L('Новая комната наверху, всего ', 'A new room upstairs, rooms now: ') or L('Пристройка готова, комнат ', 'The extension is ready, rooms now: ')) .. total(rec.r) .. '.')
  return true
end
-- what heats a home: a stove in a village or an old house, radiators in a modern town
local function modernTown(t) return Town.pop(t) >= 600 end
local function upName(u, t)
  if u[1] == 's' then return not modernTown(t) and L('Новая печь', 'A new stove') or S.year() >= 1950 and L('Батареи отопления', 'Radiators') or S.T(u[2]) end
  return S.T(u[2])
end
-- a room made finer: the difference is paid and stays in the worth of the house
local function setQ(t, i, f, c, q)
  local rec = ensure(t, i)
  local k = Town.at(t, i)
  local d = ROOM[rec.r[f]:sub(c, c)]
  local now = qOf(rec, f, c)
  if not d or q <= now then return false end
  if q == 3 and (k.id == 'hut' or H.wallOf(t, i) == 1) then S.note(L('В деревянном доме элитных комнат не делают.', 'No fine rooms in a wooden house.')); return false end
  local sum = d[3] * RATE * (QCOST[q] - QCOST[now]) // 100
  if not ready(t, i, sum) then return false end
  S.pay('hero', { t.id, 'biz' }, sum, 'build')
  rec.ql = rec.ql or {}
  local row = rec.ql[f] or ''
  while #row < #rec.r[f] do row = row .. '1' end
  rec.ql[f] = row:sub(1, c - 1) .. q .. row:sub(c + 1)
  rec.inv = rec.inv + sum
  Hero.fx({ mood = 3 })
  return true
end
local function comfort(t, i, code)
  local u = UPBY[code]
  local rec = ensure(t, i)
  if has(rec, code) then return false end
  if u[5] and S.year() < u[5] then S.note(L('Этого ещё не придумали. Подождите до ', 'Not invented yet. Wait until ') .. u[5] .. L(' года.', '.')); return false end
  if not ready(t, i, u[3] * RATE) then return false end
  S.pay('hero', { t.id, 'biz' }, u[3] * RATE, 'build')
  rec.up = rec.up .. code
  rec.inv = rec.inv + u[3] * RATE
  Hero.fx({ mood = 8 })
  S.note(upName(u, t) .. L(': готово.', ': done.'))
  return true
end
-- An evening at the bench of the workshop at home: three hours, a little money from the neighbours and the craft
local function evening(t, i)
  local st, h = S.st, S.st.hero
  local rec = view(t, i)
  if not (lives(t, i) and h.town == t.id and count(rec.r, 'w') > 0) then return false end
  if h.did.bench == st.day then S.note(L('На сегодня верстак свободен не будет: отдых.', 'Enough at the bench for today.')); return false end
  local tire = Hero.tire(15)
  if h.energy < tire + 5 then S.note(L('Не хватает бодрости.', 'Not enough energy.')); return false end
  if st.min + 180 > S.DAY then S.note(L('Сегодня уже не успеть.', 'Too late for that today.')); return false end
  local sum = 16 + h.skill // 4 + S.rnd(8)
  if t.folk < sum then S.note(L('Заказов сегодня нет: у соседей пусто в карманах.', 'No orders today: the neighbours have empty pockets.')); return false end
  st.min = st.min + 180
  h.energy = h.energy - tire
  h.did.bench = st.day
  S.pay({ t.id, 'folk' }, 'hero', sum, 'wages')
  h.bench = (h.bench or 0) + 1
  local grew = h.bench % 4 == 0 and h.skill < 60
  if grew then h.skill = h.skill + 1 end
  S.note(L('Вечер за верстаком: +', 'An evening at the bench: +') .. S.money(sum) .. (grew and L(', умение +1', ', skill +1') or ''))
  return true
end
-- the three ways to use a small house
local function useLive(t, i)
  local h = S.st.hero
  if h.town ~= t.id then S.note(L('Вы не в этом городе.', 'You are not in this town.')); return end
  if not Town.isOpen(t, i) then S.note(L('В доме сейчас жить нельзя.', 'Nobody can live in the house now.')); return end
  local rec = ensure(t, i)
  if lives(t, i) then return end
  if ownRooms(rec) == 0 then S.note(L('Все комнаты сданы, самому лечь негде. Освободите хотя бы одну.', 'Every room is let, there is nowhere to sleep. Keep at least one.')); return end
  rec.m = 0
  h.home = { town = t.id, plot = i, own = true }
  sync(t, i, rec)
  S.note(L('Вы дома. Свой дом!', 'You are home. A house of your own!'))
end
local function useLet(t, i, mode)
  local h = S.st.hero
  if h.town ~= t.id then S.note(L('Вы не в этом городе.', 'You are not in this town.')); return end
  if Town.condOf(t.plots[i]) < 3 or not Town.isOpen(t, i) then S.note(L('Сначала ремонт: хотя бы 3/10.', 'Repair first: at least 3/10.')); return end
  local rec = ensure(t, i)
  local live = lives(t, i)
  if live then h.home = nil end
  rec.m = mode
  sync(t, i, rec)
  S.note(live and L('Сдано. Теперь вам самому нужен угол: «Дом и ночлег».', 'Let. Now you need a bed yourself: see Home and bed.')
    or mode == 1 and L('Ищем семью жильцов.', 'Looking for a family of tenants.') or L('Ищем жильцов в комнаты.', 'Looking for lodgers for the rooms.'))
end

-- acts of the other modules that change who owns a house or who lives in it
local function after(id, fn)
  local a = A.by[id]
  if not a then return end
  local run = a.run
  a.run = function(h, t, i, x)
    local plot = (id == 'sell_home' or id == 'move_in') and (id == 'sell_home' and h.home.plot or x or (A.ownHome(t))) or x
    local out = run(h, t, i, x)
    fn(t, plot)
    return out
  end
end
local function bought(t, i) local k = Town.at(t, i); if k and k.cap > 0 then local rec = ensure(t, i); if lives(t, i) then rec.m = 0; sync(t, i, rec) end end end
local function sold(t, i) local rec = get(t, i); if rec then rec.own = nil; if rec.inv == 0 then S.st.houses[keyOf(t, i)] = nil end end end
after('buy', bought); after('buy_home', bought); after('move_in', bought)
after('sell', sold); after('sell_home', sold)

-- ---------------------------------------------------------------------------------------------------- the weeks
local function mine()
  local hs, list = S.st.houses, {}
  if hs then for key in pairs(hs) do list[#list + 1] = key end end
  table.sort(list)
  return list
end
local function fx(e)
  local st, h = S.st, S.st.hero
  local t = st.towns[h.town]
  for k, v in pairs(e) do
    if k == 'cash' then
      if v > 0 then S.pay('world', 'hero', v * RATE, 'story') else S.pay('hero', { t.id, 'folk' }, min(h.cash, -v * RATE), 'story') end
    elseif k == 'cond' then
      local home = h.home
      if home and home.own then
        local ht = st.towns[home.town]
        local p = ht.plots[home.plot]
        ht.plots[home.plot] = Town.setCond(p, clamp(Town.condOf(p) + v, 1, 10)); Town.touch(ht)
      end
    elseif k == 'skill' then h.skill = min(100, h.skill + v)
    elseif k == 'stock' then h.stock = min(20, h.stock + v)
    elseif k == 'fame' then S.Self.fame(t.id, v)
    elseif k == 'health' then Hero.fx({ health = v }, 'tired')
    else Hero.fx({ [k] = v }) end
  end
end
local function short(n) return function() if S.st.hero.cash < n * RATE then return S.F(L('Нужно {1}.', 'You need {1}.'), S.money(n * RATE)) end end end
if Scene then
  Scene.def('house_leak', { t = {'Капает', 'Dripping'}, x = {'Ночью с потолка упала первая капля. К утру их уже хватает на кастрюлю, ведро и вашу любимую кружку.', 'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
    o = { { function() return sums(L('Нанять кровельщика · $14', 'Hire a roofer · $14')) end, function() fx({ cash = -14, cond = 1 }); return L('Он нашёл в крыше гнездо и аккуратно обошёл его.', 'He found a nest in the roof and carefully worked around it.') end, can = short(14) },
      { {'Лезть самому', 'Climb up yourself'}, function()
        local ok = S.rnd(100) <= 45 + S.st.hero.skill // 2 + Hero.q(3) * 5
        fx(ok and { energy = -20, skill = 1 } or { energy = -20, health = -8, cond = -1 })
        return ok and L('Сухо! Почти.', 'Dry! Almost.') or L('Вы спустились быстрее, чем поднялись.', 'You came down faster than you went up.')
      end },
      { {'Подставить ещё одно ведро', 'Put another basin'}, function() fx({ cond = -1, mood = -4 }); return L('Ночью квартира играет на вёдрах. Мелодия однообразная.', 'At night the house plays the basins. The tune is dull.') end } } })
  Scene.def('house_mice', { t = {'Мыши', 'Mice'}, x = {'Кто-то прогрыз мешок с крупой и оставил записку из трёх точек. По ночам за стеной слышно, как они отмечают.', 'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
    o = { { {'Завести кота', 'Get a cat'}, function() fx({ mood = 12, cash = -2 }); return L('Кот посмотрел на мышей, на вас и лёг спать. Но мыши ушли.', 'The cat looked at the mice, at you, and went to sleep. But the mice left.') end },
      { {'Забить щели', 'Block the holes'}, function() fx({ energy = -12, skill = 1 }); return L('Девятнадцать щелей. Двадцатую вы оставили из уважения.', 'Nineteen holes. You left the twentieth out of respect.') end } } })
  Scene.def('house_wall', { t = {'Что за обоями', 'Behind the wallpaper'}, x = {'Обои отошли, а под ними газеты полувековой давности, детский рисунок и заколоченная ниша.', 'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
    o = { { {'Вскрыть нишу', 'Open the niche'}, function()
        local r = S.rnd(3)
        fx(r == 1 and { cash = 18, mood = 8 } or r == 2 and { mood = 10 } or { cond = -1 })
        return r == 1 and L('Там стояла банка с монетами.', 'There was a jar of coins.') or r == 2 and L('Там лежал оловянный солдатик. Он дождался.', 'There was a tin soldier. He had waited long enough.') or L('Там была труба. Теперь она в комнате.', 'There was a pipe. Now it is in the room.')
      end },
      { {'Сохранить рисунок и заклеить', 'Keep the drawing and paper over'}, function() fx({ mood = 13 }); return L('Рисунок повесили в рамку. На нём этот же дом, только с флагом.', 'You framed the drawing. It shows this very house, with a flag.') end } } })
  Scene.def('house_lodger', { t = {'Жилец', 'The lodger'}, x = {'Ваш жилец тихий, платит вовремя и вдруг просит об одном: можно ли поставить в комнате пианино?', 'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},
    o = { { {'Можно', 'Yes'}, function() fx({ mood = 20, fame = 2 }); return L('Теперь прохожие останавливаются под вашими окнами. Некоторые с тапком.', 'Passers-by now stop under your windows. Some with a slipper in hand.') end },
      { function() return sums(L('Можно, но за $6', 'Yes, for $6')) end, function()
        local t = Hero.town()
        if t.folk >= 6 * RATE then S.pay({ t.id, 'folk' }, 'hero', 6 * RATE, 'profit') end
        fx({ mood = 4 }); return L('Он заплатил сразу и сыграл что-то ироничное.', 'He paid at once and played something ironic.')
      end },
      { {'Нельзя', 'No'}, function() fx({ mood = -4 }); return L('Пианино увезли. Жилец по вечерам стучит пальцами по столу.', 'The piano was taken away. In the evenings he drums his fingers on the table.') end } } })
  Scene.def('house_orchard', { t = {'Урожай', 'Harvest'}, x = {'Яблоня решила отыграться за все годы: ветки лежат на земле, соседи приносят вёдра и смотрят с надеждой.', 'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
    o = { { {'Раздать соседям', 'Give to the neighbours'}, function() fx({ fame = 4, mood = 8 }); return L('Месяц вас угощали вашими же яблоками в разных пирогах.', 'For a month you were treated to your own apples in various pies.') end },
      { {'Отвезти на рынок', 'Take to the market'}, function()
        local t = Hero.town()
        if t.folk >= 11 * RATE then S.pay({ t.id, 'folk' }, 'hero', 11 * RATE, 'trade') end
        fx({ energy = -14 }); return L('Купили всё. Даже червивые, «для честности».', 'Everything was sold. Even the wormy ones, "for honesty".')
      end },
      { {'Варить варенье', 'Make jam'}, function() fx({ stock = 4, energy = -10 }); return L('Двадцать банок. Крышек было девятнадцать.', 'Twenty jars. There were nineteen lids.') end } } })
  Scene.def('house_guests', { t = {'Просители', 'Visitors asking'}, x = {'С тех пор как у вас завелись деньги, в дверь стучат чаще. Сегодня трое: дальний родственник, изобретатель и дама из общества помощи.', 'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
    o = { { function() return sums(L('Дать обществу $25', 'Give the society $25')) end, function() fx({ cash = -25, fame = 14, mood = 8 }); return L('В приюте появились новые одеяла. И ваша фамилия, с ошибкой.', 'The shelter got new blankets. And your surname, misspelled.') end, can = short(25) },
      { function() return sums(L('Дать изобретателю $30', 'Give the inventor $30')) end, function()
        local ok = S.rnd(5) <= 2
        if ok then S.pay('world', 'hero', 45 * RATE, 'story') else S.pay('hero', 'world', min(S.st.hero.cash, 30 * RATE), 'story') end
        fx({ mood = 4 })
        return ok and L('Машинка для чистки картошки пошла! Ваша доля уже здесь.', 'The potato peeler sells! Here is your share.') or L('Аппарат взлетел. Это был аппарат для чистки картошки.', 'The machine took off. It was a potato peeler.')
      end, can = short(30) },
      { {'Никого не принимать', 'See nobody'}, function() fx({ fame = -4, mood = 2 }); return L('За дверью долго спорили, кто из них виноват.', 'They argued outside for a long time about whose fault it was.') end } } })
end

S.on('week', function()
  local st, h = S.st, S.st.hero
  if not h or h.dead then return end
  local week = st.day // 7
  -- a house built, given or bought in the town where the hero is gets its record here
  local ht = st.towns[h.town]
  for i = 1, #ht.plots do
    local p = ht.plots[i]
    if p >> 16 & 3 == 2 and p >> 6 & 3 == 0 and K.list[p & 63] and K.list[p & 63].cap > 0 and not get(ht, i) then ensure(ht, i) end
  end
  local owned = 0
  for _, key in ipairs(mine()) do
    local rec = st.houses[key]
    local t, i = st.towns[key // 1000], key % 1000
    local p = t and t.plots[i] or 0
    local own = p >> 16 & 3 == 2
    local kk = K.list[p & 63]
    if p & 63 ~= rec.k or Town.condOf(p) == 0 or not own and rec.inv == 0 or not own and kk and kk.cap == 0 then st.houses[key] = nil
    elseif kk and kk.cap == 0 then -- the plan of a business: its money is 85_biz's
    elseif not own then rec.own = nil
    else
      rec.own = true
      owned = owned + 1
      local k = Town.at(t, i)
      local live = lives(t, i)
      if live and rec.m ~= 0 then rec.m = 0 end
      local cond = Town.condOf(p)
      local w = Town.isOpen(t, i) and want(t, i, rec, live, k)
      if w then
        local n = Town.numOf(p)
        if cond < 3 and n > 0 then
          setNum(t, i, 0)
          S.news({ '{1}: жильцы съехали из вашего дома. Нужен ремонт.', '{1}: the tenants have left your house. It needs repair.' }, 0, Town.pair(t))
        elseif n > w then setNum(t, i, w)
        elseif n < w then
          -- tenants are found sooner for a sound house, and slower where homes stand empty
          local c = Town.scan(t)
          local odds = 35 + cond * 5 + (has(rec, 'f') and 10 or 0) - (c.cap - c.res > c.cap // 4 and 20 or 0)
          if S.hash(st.seed, week, key, 78) % 100 < odds then
            setNum(t, i, w)
            S.news({ '{1}: в ваш дом въехали жильцы.', '{1}: tenants have moved into your house.' }, 0, Town.pair(t))
          end
        end
        -- lodgers wear a house out: a step in three years, in two where there are bunks
        if rec.m ~= 1 and Town.numOf(t.plots[i]) > 0 then
          rec.w = (rec.w or 0) + (count(rec.r, 'd') > 0 and 3 or 2)
          if rec.w >= 288 then
            rec.w = 0
            if cond > 1 then
              t.plots[i] = Town.setCond(t.plots[i], cond - 1); Town.touch(t)
              S.news({ '{1}: ваш дом ветшает от жильцов. Состояние {2} из 10.', '{1}: the lodgers are wearing your house out. Condition {2} of 10.' }, 0, Town.pair(t), cond - 1)
            end
          end
        end
      end
      -- the rooms let in the house the hero lives in himself (the rest of his houses are paid for with his other buildings)
      if live then
        local y = income(t, i, true)
        if y > 0 and t.folk >= y then
          S.pay({ t.id, 'folk' }, 'hero', y, 'profit')
          S.news({ 'Жильцы вашего дома заплатили {1}.', 'The lodgers of your house have paid {1}.' }, 0, S.money(y))
        end
      end
      -- every home beyond the first is taxed once in four weeks
      if week % 4 == 0 and owned > 1 then
        local tax = min(h.cash, 4 * RATE)
        if tax > 0 then S.pay('hero', { t.id, 'gov' }, tax, 'tax') end
      end
    end
  end
  -- what the home gives to the one who lives in it
  local rec, t, i = homeRec()
  if rec and t.id == h.town then
    local m = S.month()
    local shelves = count(rec.r, 'o')
    if shelves > 0 and h.skill < 70 then h.skill = min(70, h.skill + min(2, shelves)) end
    local heal = (count(rec.r, 'g') > 0 and 1 or 0) + (has(rec, 's') and (m >= 11 or m <= 3) and 1 or 0) + (has(rec, 'w') and 2 or 0) + (has(rec, 'y') and 1 or 0)
    if heal > 0 then Hero.fx({ health = heal }) end
    if has(rec, 'g') and m >= 5 and m <= 10 and h.stock < 12 then h.stock = h.stock + 2 end
  end
  -- now and then something happens at home
  if not Scene then return end
  if not h.houseGap then h.houseGap = st.day + 30 end
  if st.day < h.houseGap then return end
  local can = {}
  if rec and t.id == h.town then
    can = { 'house_mice', 'house_wall' }
    if Town.condOf(t.plots[i]) <= 7 then can[#can + 1] = 'house_leak'; can[#can + 1] = 'house_leak' end
    if count(rec.r, 'r') > 0 and Town.numOf(t.plots[i]) > 0 then can[#can + 1] = 'house_lodger' end
    if has(rec, 'g') and (S.month() == 9 or S.month() == 8) then can[#can + 1] = 'house_orchard'; can[#can + 1] = 'house_orchard' end
  end
  if h.cash >= 600 * RATE then can[#can + 1] = 'house_guests' end
  if #can > 0 and S.rnd(3) == 1 then
    local id = S.Self.choose(can)   -- weighed by who the hero is (42_self)
    if id ~= h.houseLast and Scene.push(id, {}) then h.houseLast = id; h.houseGap = st.day + 35 + S.rnd(30) end
  end
end)
S.on('night', function(where)
  local h = S.st.hero
  if where ~= 'home' or not h or h.dead then return end
  local rec, t = homeRec()
  if not rec or t.id ~= h.town then return end
  local r = rec.r
  if count(r, 'b') == 0 and h.energy > 85 then h.energy = 85 end
  local mood = (count(r, 'l') > 0 and 2 or 0) + (has(rec, 'p') and 2 or 0) + (has(rec, 'o') and 1 or 0) + math.min(3, fineness(rec) // 2) + (count(r, 'g') > 0 and 1 or 0) + (count(r, 'a') > 0 and 3 or 0) - (count(r, 'p') > 0 and 2 or 0)
  if mood ~= 0 then Hero.fx({ mood = mood }) end
  if count(r, 'k') > 0 then Hero.fx({ food = 5 }) end
  if count(r, 'a') > 0 or has(rec, 'w') then h.clean = 100 end
end)

-- ------------------------------------------------------------------------------------------------------- the pen
-- The house is drawn with the pen of the bird's-eye pictures: what is drawn first hides what comes after it
local path, mark = Iso.path, Iso.mark
local function frame(x, y, w, h) path({ x, y, x + w, y, x + w, y + h, x, y + h, x, y }); mark({ x, y, x + w, y, x + w, y + h, x, y + h }) end
local function solid(x, y, w, h)
  local p, flip = {}, false
  if w >= h then for k = 0, h - 1 do local a, b = x, x + w - 1; if flip then a, b = b, a end; flip = not flip; p[#p + 1] = a; p[#p + 1] = y + k; p[#p + 1] = b; p[#p + 1] = y + k end
  else for k = 0, w - 1 do local a, b = y, y + h - 1; if flip then a, b = b, a end; flip = not flip; p[#p + 1] = x + k; p[#p + 1] = a; p[#p + 1] = x + k; p[#p + 1] = b end end
  path(p); mark({ x, y, x + w - 1, y, x + w - 1, y + h - 1, x, y + h - 1 })
end
local function shade(x, y, w, h, step) Iso.hatch(x, y, x + w, y, x + w, y + h, x, y + h, step or 3) end
local function rows(x, y, w, h, step) Iso.hatch(x, y, x, y + h, x + w, y + h, x + w, y, step or 3) end
local function ball(x, y, r)
  local p, flip = {}, false
  for k = -r, r do local q = fl((r * r - k * k) ^ 0.5 + 0.5); local a, b = x - q, x + q; if flip then a, b = b, a end; flip = not flip; p[#p + 1] = a; p[#p + 1] = y + k; p[#p + 1] = b; p[#p + 1] = y + k end
  path(p); mark({ x - r, y - r, x + r, y - r, x + r, y + r, x - r, y + r })
end
local function ring(x, y, r) local p = {}; for k = 0, 10 do local a = k * math.pi / 5; p[#p + 1] = x + r * math.cos(a); p[#p + 1] = y + r * math.sin(a) end; path(p) end
local function person(x, g, sit)
  ball(x, g - (sit and 15 or 20), 2)
  if sit then solid(x - 2, g - 12, 5, 7); path({ x + 2, g - 6, x + 7, g - 6, x + 7, g, x + 8, g, x + 8, g - 7, x + 2, g - 7 })
  else solid(x - 2, g - 17, 5, 9); path({ x - 2, g - 8, x - 2, g, x - 1, g, x - 1, g - 8, x + 2, g - 8, x + 2, g, x + 1, g, x + 1, g - 8 }) end
end
local function picture(x, y, w, h) path({ x + 2, y + h - 3, x + w * 0.4, y + 4, x + w * 0.6, y + h - 5, x + w * 0.75, y + 5, x + w - 2, y + h - 3 }); frame(x, y, w, h) end
local function window(x, y, w, h)
  path({ x + w / 2, y, x + w / 2, y + h, x + w / 2, y + h * 0.4, x, y + h * 0.4, x + w, y + h * 0.4 })
  path({ x + 1, y, x + 4, y + h * 0.5, x + 1, y + h, x + 2, y, x + 1, y + h }); path({ x + w - 1, y, x + w - 4, y + h * 0.5, x + w - 1, y + h, x + w - 2, y, x + w - 1, y + h })
  frame(x, y, w, h); path({ x - 2, y + h + 1, x + w + 2, y + h + 1 })
end
local function lamp(x, y, n) path({ x, y, x, y + n, x - 5, y + n + 5, x + 5, y + n + 5, x, y + n, x - 3, y + n + 4, x + 3, y + n + 4 }) end

-- rooms: x, w = the free width, t = ceiling, g = floor, s = variant
local year = 1900
local DRAW = {}
function DRAW.b(x, w, t, g, s)
  local b = min(w - 4, 46)
  solid(x + 2, g - 20, 3, 20); frame(x + 5, g - 15, 9, 5); shade(x + 15, g - 14, b - 18, 8, 3); frame(x + 5, g - 14, b - 6, 9); solid(x + b - 2, g - 12, 2, 12); path({ x + 5, g - 4, x + b - 2, g - 4 })
  if w > 58 then frame(x + w - 12, g - 11, 10, 11); path({ x + w - 7, g - 11, x + w - 7, g - 16, x + w - 11, g - 16, x + w - 9, g - 22, x + w - 5, g - 22, x + w - 3, g - 16, x + w - 7, g - 16 }) end
  window(x + fl(w / 2) - 7, t + 6, 15, 17)
end
function DRAW.k(x, w, t, g, s, modern)
  -- a stove with a pot, a shelf, a table
  path({ x + 9, g - 27, x + 7, g - 31, x + 10, g - 34, x + 8, g - 38 })
  solid(x + 6, g - 25, 9, 4); frame(x + 2, g - 20, 17, 20); solid(x + 6, g - 12, 9, 7); path({ x + 4, g - 16, x + 17, g - 16 })
  if modern and w > 50 then frame(x + 21, g - 33, 13, 33); path({ x + 21, g - 22, x + 34, g - 22 }); solid(x + 23, g - 19, 2, 6); x, w = x + 14, w - 14 end
  local q = x + 24
  if w > 44 then path({ q, g, q, g - 13, q - 2, g - 13, x + w - 3, g - 13, x + w - 3, g - 14, q - 2, g - 14, q - 2, g - 13 }); path({ x + w - 6, g - 13, x + w - 6, g }); ring(q + 7, g - 17, 2); frame(q + 13, g - 19, 4, 5) end
  local y = t + 15
  for k = 0, 2 do frame(x + w - 8 - k * 7, y - 6 - k % 2 * 2, 4, 6 + k % 2 * 2) end
  path({ x + w - 26, y, x + w - 2, y, x + w - 2, y + 1, x + w - 26, y + 1 })
end
function DRAW.l(x, w, t, g, s)
  if w > 60 then -- a set on legs: a radio, later a television
    if year >= 1955 then frame(x + w - 17, g - 20, 15, 12); frame(x + w - 15, g - 18, 9, 8); path({ x + w - 10, g - 20, x + w - 14, g - 28, x + w - 10, g - 20, x + w - 5, g - 27 }) else frame(x + w - 16, g - 20, 14, 12); rows(x + w - 14, g - 18, 10, 8, 2) end
    path({ x + w - 15, g - 8, x + w - 15, g, x + w - 15, g - 8, x + w - 4, g - 8, x + w - 4, g })
  end
  person(x + 16, g - 2, true)
  local b = min(w - 8, 42)
  frame(x + 2, g - 14, 5, 12); frame(x + b - 2, g - 14, 5, 12); frame(x + 7, g - 9, b - 9, 6); shade(x + 8, g - 19, b - 11, 9, 5); frame(x + 7, g - 20, b - 9, 12)
  path({ x + 4, g - 2, x + 4, g }); path({ x + b, g - 2, x + b, g })
  picture(x + fl(w / 2) - 10, t + 8, 20, 13)
end
function DRAW.o(x, w, t, g, s)
  local b = w > 52 and w - 22 or w - 4
  if w > 52 then person(x + w - 11, g - 1, true); frame(x + w - 17, g - 10, 12, 9); path({ x + w - 18, g - 10, x + w - 18, g - 22, x + w - 15, g - 22, x + w - 15, g - 10 }) end
  local n = max(3, fl((g - t - 10) / 13))
  for k = 0, n - 1 do
    local y = g - 2 - k * 13
    local p, flip, q = {}, false, x + 4
    while q < x + b - 2 do
      local h = 7 + (q * 7 + k * 5 + s) % 4
      if (q + k) % 11 ~= 0 then for j = 0, 1 do local a, e = y, y - h; if flip then a, e = e, a end; flip = not flip; p[#p + 1] = q + j; p[#p + 1] = a; p[#p + 1] = q + j; p[#p + 1] = e end end
      q = q + 3
    end
    if #p >= 4 then path(p) end
    path({ x + 2, y + 1, x + b, y + 1 })
  end
  path({ x + 2, g, x + 2, g - n * 13, x + b, g - n * 13, x + b, g, x + b - 1, g, x + b - 1, g - n * 13 })
end
function DRAW.w(x, w, t, g, s)
  local b = min(w - 4, 48)
  solid(x + 8, g - 22, 10, 5); path({ x + 13, g - 22, x + 13, g - 27, x + 9, g - 27, x + 17, g - 27 }); frame(x + b - 16, g - 23, 11, 6)
  solid(x + 2, g - 17, b, 3); solid(x + 5, g - 14, 3, 14); solid(x + b - 4, g - 14, 3, 14); path({ x + 8, g - 5, x + b - 4, g - 5 })
  -- tools on the wall
  local y = t + 10
  path({ x + 6, y, x + 20, y + 4, x + 20, y + 9, x + 18, y + 7, x + 16, y + 8, x + 14, y + 6, x + 12, y + 7, x + 10, y + 5, x + 8, y + 5, x + 6, y })
  solid(x + 25, y, 8, 4); path({ x + 28, y + 4, x + 28, y + 14, x + 29, y + 14, x + 29, y + 4 }); path({ x + 38, y, x + 38, y + 8, x + 36, y + 13, x + 40, y + 13, x + 39, y + 8, x + 39, y })
end
function DRAW.n(x, w, t, g, s)
  local b = min(w - 16, 36)
  for k = 0, 5 do local q = x + 3 + k * b / 5; path({ q, g - 4, q, g - 20 }) end
  path({ x + 2, g - 20, x + 3 + b, g - 20, x + 3 + b, g, x + 3 + b, g - 4, x + 2, g - 4, x + 2, g, x + 2, g - 20 }); solid(x + 5, g - 9, b - 4, 4)
  frame(x + w - 9, g - 7, 7, 7); frame(x + w - 8, g - 14, 6, 6); ball(x + w - 14, g - 3, 3)
  local c = x + fl(b / 2)
  path({ c, t, c, t + 8, c - 12, t + 10, c - 12, t + 15, c - 14, t + 18, c - 10, t + 18, c - 12, t + 15, c - 12, t + 10, c, t + 8, c, t + 17, c - 2, t + 20, c + 2, t + 20, c, t + 17, c, t + 8, c + 12, t + 10, c + 12, t + 15, c + 10, t + 18, c + 14, t + 18, c + 12, t + 15 })
end
function DRAW.g(x, w, t, g, s)
  local c = x + 13
  path({ c, t, c, t + 12 }); frame(c - 6, t + 12, 12, 26); shade(c, t + 13, 6, 24, 2); person(x + 29, g)
  if w > 46 then local q = x + w - 13; solid(q - 2, g - 6, 3, 6); solid(q + 8, g - 6, 3, 6); path({ q, g - 3, q + 9, g - 3 }) end
  path({ x + w - 12, t + 8, x + w - 12, g - 12, x + w - 4, g - 12, x + w - 4, t + 8, x + w - 4, t + 14, x + w - 12, t + 14, x + w - 12, t + 20, x + w - 4, t + 20, x + w - 4, t + 26, x + w - 12, t + 26 })
end
function DRAW.f(x, w, t, g, s)
  local b = min(w - 6, 44)
  person(x + 12, g - 1, true); frame(x + 23, g - 22, 12, 6); path({ x + 25, g - 22, x + 25, g - 28, x + 33, g - 28, x + 33, g - 22 })
  solid(x + 16, g - 16, b - 14, 3); frame(x + b - 10, g - 13, 11, 12); path({ x + b - 10, g - 7, x + b + 1, g - 7 }); path({ x + 18, g - 13, x + 18, g })
  picture(x + fl(w / 2) - 13, t + 7, 26, 15)
end
function DRAW.r(x, w, t, g, s)
  local b = min(w - 14, 36)
  solid(x + 2, g - 16, 2, 16); frame(x + 4, g - 13, 7, 4); frame(x + 4, g - 11, b - 4, 6); shade(x + 12, g - 11, b - 13, 5, 4); path({ x + b, g - 5, x + b, g })
  frame(x + w - 11, g - 9, 10, 9); path({ x + w - 8, g - 9, x + w - 8, g - 12, x + w - 4, g - 12, x + w - 4, g - 9 }) -- a suitcase
  if s % 2 == 0 then person(x + w - 6, g - 10) end
  window(x + fl(w / 2) - 8, t + 6, 15, 16)
end
function DRAW.d(x, w, t, g, s)
  local n = w > 62 and 2 or 1
  local b = n == 2 and fl((w - 8) / 2) or min(w - 4, 46)
  for k = 0, n - 1 do
    local q = x + 2 + k * (b + 4)
    for j = 0, 1 do
      local y = g - 6 - j * 20
      frame(q + 3, y - 7, 7, 4); frame(q + 2, y - 4, b - 4, 5)
      if (s + k + j) % 3 ~= 0 then ball(q + 8, y - 8, 2); shade(q + 12, y - 9, b - 17, 6, 2); path({ q + 11, y - 4, q + 12, y - 9, q + b - 5, y - 8, q + b - 3, y - 4 }) end
    end
    solid(q, g - 36, 2, 36); solid(q + b - 2, g - 36, 2, 36)
  end
end
function DRAW.s(x, w, t, g, s)
  local b = min(w - 6, 40)
  person(x + b - 8, g - 10); frame(x + 8, g - 24, 10, 3); path({ x + 13, g - 21, x + 13, g - 17 })
  solid(x + 3, g - 17, b, 2); rows(x + 4, g - 14, b - 2, 14, 5); frame(x + 4, g - 15, b - 2, 15)
  for k = 0, 1 do
    local y = t + 13 + k * 12
    for q = 0, fl((w - 8) / 8) - 1 do local h = 4 + (q * 3 + k + s) % 4; if (q + k) % 3 == 0 then solid(x + 4 + q * 8, y - h, 5, h) else frame(x + 4 + q * 8, y - h, 5, h) end end
    path({ x + 2, y, x + w - 3, y, x + w - 3, y + 1, x + 2, y + 1 })
  end
end
function DRAW.p(x, w, t, g, s)
  local c = x + 16
  ring(c, g - 22, 10); ring(c, g - 22, 4); for k = 0, 3 do local a = k * math.pi / 4; path({ c - 10 * math.cos(a), g - 22 - 10 * math.sin(a), c + 10 * math.cos(a), g - 22 + 10 * math.sin(a) }) end
  path({ c - 4, g - 32, x + w - 14, t + 9, x + w - 12, t + 13, c + 8, g - 14 }); ring(x + w - 12, t + 10, 4)
  frame(x + 4, g - 12, 24, 12); shade(x + 5, g - 11, 22, 10, 3)
  if w > 42 then person(x + w - 12, g) end
  if w > 60 then frame(x + w - 32, g - 8, 9, 8); frame(x + w - 30, g - 15, 8, 7) end
end
function DRAW.a(x, w, t, g, s)
  -- a stove with hot stones and steam, two benches of steps, a tub with a bundle of twigs
  path({ x + 9, g - 25, x + 9, t }); path({ x + 11, g - 25, x + 11, t })
  for k = 0, 2 do ball(x + 6 + k * 4, g - 24 - k % 2 * 2, 2) end
  solid(x + 5, g - 11, 9, 6); frame(x + 2, g - 21, 16, 21)
  for k = 0, 2 do local q = x + 22 + k * 7; path({ q, g - 32, q + 3, g - 36, q, g - 40, q + 3, g - 44, q, g - 48 }) end
  local b = min(w - 24, 44)
  local q = x + w - b
  person(q + b - 12, g - 23, true)
  solid(q + fl(b / 2), g - 23, b - fl(b / 2), 3); solid(q, g - 11, b, 3)
  path({ q + b - 2, g - 20, q + b - 2, g }); path({ q + fl(b / 2) + 1, g - 20, q + fl(b / 2) + 1, g - 11 }); path({ q + 2, g - 8, q + 2, g })
  if w > 52 then frame(q + 5, g - 18, 9, 7); path({ q + 5, g - 15, q + 14, g - 15 }); path({ q + 9, g - 18, q + 6, g - 25, q + 9, g - 18, q + 9, g - 27, q + 9, g - 18, q + 13, g - 25 }) end
end
function DRAW.c(x, w, t, g, s)
  -- the car itself, or the place where it will stand
  local b = min(w - 4, 66)
  local a = x + 2
  ball(a + fl(b * 0.22), g - 5, 5); ball(a + fl(b * 0.78), g - 5, 5)
  path({ a + b * 0.34, g - 17, a + b * 0.4, g - 25, a + b * 0.68, g - 25, a + b * 0.76, g - 17 }); path({ a + b * 0.54, g - 25, a + b * 0.54, g - 8 })
  solid(a + b - 3, g - 14, 3, 3); path({ a + b * 0.46, g - 13, a + b * 0.5, g - 13 })
  path({ a, g - 7, a, g - 15, a + 4, g - 17, a + b * 0.3, g - 18, a + b * 0.38, g - 27, a + b * 0.7, g - 27, a + b * 0.8, g - 18, a + b, g - 16, a + b, g - 7, a, g - 7 })
  mark({ a, g - 7, a, g - 16, a + b * 0.3, g - 18, a + b * 0.38, g - 27, a + b * 0.7, g - 27, a + b * 0.8, g - 18, a + b, g - 16, a + b, g - 7 })
  -- spare wheels and a shelf with cans
  ring(x + 8, t + 11, 6); ring(x + 8, t + 11, 3)
  local y = t + 16
  for k = 0, 2 do frame(x + w - 9 - k * 8, y - 8, 6, 8) end
  path({ x + w - 28, y, x + w - 2, y, x + w - 2, y + 1, x + w - 28, y + 1 })
end
-- the rooms of other buildings
function DRAW.A(x, w, t, g, s)
  lamp(x + fl(w / 2), t, 6)
  local b = fl(w / 2) - 6
  for k = 0, 1 do
    local q = x + 3 + k * (b + 4)
    frame(q, g - 9, b, 4); path({ q + 1, g - 5, q + 1, g, q + 1, g - 5, q + b - 1, g - 5, q + b - 1, g })
    if (s + k) % 2 == 0 then person(q + 8, g - 4, true) end
  end
  if w > 60 then window(x + 4, t + 6, 12, 18) end
end
function DRAW.T(x, w, t, g, s)
  local c = x + fl(w / 2)
  frame(c - 14, g - 14, 28, 14); shade(c - 13, g - 13, 26, 4, 2)
  path({ c, g - 16, c, g - 36, c, g - 30, c - 6, g - 30, c + 6, g - 30 })
  for k = -1, 1, 2 do local q = c + k * 11; solid(q - 1, g - 22, 3, 8); path({ q, g - 23, q, g - 27 }) end
  path({ c - 8, t + 26, c - 8, t + 10, c - 4, t + 5, c + 4, t + 5, c + 8, t + 10, c + 8, t + 26, c - 8, t + 26 })
end
function DRAW.U(x, w, t, g, s)
  local c = x + fl(w / 2)
  path({ c, t, c, t + 6 })
  path({ c - 11, t + 26, c - 8, t + 12, c - 4, t + 6, c + 4, t + 6, c + 8, t + 12, c + 11, t + 26, c - 11, t + 26 }); ball(c, t + 29, 2)
  path({ c + 7, t + 26, c + 7, g - 3, c + 5, g, c + 9, g })
end
function DRAW.J(x, w, t, g, s)
  frame(x + 4, t + 6, min(38, w - 10), 18); path({ x + 8, t + 11, x + 20, t + 11, x + 8, t + 16, x + 26, t + 16 })
  for k = 0, 1 do
    local q = x + 6 + k * 26
    if q + 20 < x + w then solid(q, g - 12, 18, 3); path({ q + 2, g - 9, q + 2, g, q + 2, g - 9, q + 16, g - 9, q + 16, g }); person(q + 9, g - 1, true) end
  end
end
function DRAW.H(x, w, t, g, s)
  for k = 0, w > 66 and 1 or 0 do
    local q = x + 2 + k * 34
    solid(q, g - 16, 2, 16); frame(q + 2, g - 11, 28, 5); path({ q + 29, g - 6, q + 29, g })
    if (s + k) % 2 == 0 then ball(q + 7, g - 14, 2); shade(q + 10, g - 15, 18, 4, 2) end
  end
  path({ x + w - 8, t + 6, x + w - 8, t + 18, x + w - 8, t + 11, x + w - 13, t + 11, x + w - 3, t + 11 })
end
function DRAW.I(x, w, t, g, s)
  frame(x + 4, g - 14, 32, 4); path({ x + 8, g - 10, x + 8, g, x + 8, g - 10, x + 32, g - 10, x + 32, g }); shade(x + 8, g - 18, 22, 4, 2)
  lamp(x + 20, t, 9); if w > 48 then person(x + w - 10, g) end
end
function DRAW.K(x, w, t, g, s)
  frame(x + 3, g - 9, 24, 5); if s % 2 == 0 then person(x + 12, g - 4, true) end
  for q = x + w - 30, x + w - 4, 5 do path({ q, t + 2, q, g }) end
  path({ x + w - 32, t + 18, x + w - 2, t + 18 })
end
function DRAW.N(x, w, t, g, s)
  person(x + 14, g - 12)
  solid(x + 2, g - 16, w - 4, 3); frame(x + 2, g - 13, w - 4, 13)
  for q = x + 6, x + 26, 5 do path({ q, g - 16, q, g - 34 }) end
  path({ x + 4, g - 34, x + 28, g - 34 })
  if w > 50 then person(x + w - 12, g) end
end
function DRAW.F(x, w, t, g, s)
  for k = 0, max(1, fl((w - 6) / 14)) - 1 do
    for j = 0, (s + k) % 3 do local a, b = x + 3 + k * 14, g - 12 - j * 12; frame(a, b, 12, 12); path({ a, b, a + 12, b + 12 }) end
  end
end
function DRAW.O(x, w, t, g, s)
  local c = x + fl(w / 2)
  frame(c - 16, g - 34, 32, 34); frame(c - 13, g - 31, 26, 28); ring(c, g - 17, 7); path({ c - 7, g - 17, c + 7, g - 17, c, g - 17, c, g - 24, c, g - 10 })
end
function DRAW.V(x, w, t, g, s)
  solid(x, t, w, 4); solid(x, g - 8, w, 3)
  path({ x + 2, t + 4, x + 12, g - 11, x + 2, g - 11 }); path({ x + w - 2, t + 4, x + w - 12, g - 11, x + w - 2, g - 11 })
  person(x + fl(w / 2), g - 8)
end
function DRAW.Z(x, w, t, g, s)
  solid(x + 3, g - 15, w - 8, 3); path({ x + 5, g - 12, x + 5, g, x + 5, g - 12, x + w - 7, g - 12, x + w - 7, g })
  for k = 0, 2 do local q = x + 9 + k * 10; path({ q, g - 15, q - 4, g - 20, q - 1, g - 24, q - 1, g - 29, q + 1, g - 29, q + 1, g - 24, q + 4, g - 20, q, g - 15 }) end
  for k = 0, 3 do frame(x + 6 + k * 8, t + 8, 5, 7) end
  path({ x + 4, t + 15, x + 40, t + 15 })
end
function DRAW.B(x, w, t, g, s)
  frame(x + 4, g - 28, 26, 28); ring(x + 17, g - 19, 4); solid(x + 8, g - 8, 18, 5)
  path({ x + 24, g - 28, x + 24, t + 6, x + w - 4, t + 6 })
  if w > 46 then person(x + w - 10, g) end
end
function DRAW.W(x, w, t, g, s)
  for k = 0, 1 do local a = x + 3 + k * 14; frame(a, g - 10, 12, 10); path({ a + 2, g - 7, a + 10, g - 7 }) end
  frame(x + 10, g - 20, 12, 10)
  if w > 54 then local q = x + w - 28; frame(q, g - 16, 20, 9); path({ q + 2, g - 7, q + 2, g, q + 2, g - 7, q + 17, g - 7, q + 17, g }); frame(q + 18, g - 20, 7, 6) end
end
function DRAW.M(x, w, t, g, s)
  -- a furnace with its mouth glowing, a ladle on a chain, a man with a bar
  frame(x + 4, g - 30, 24, 30); shade(x + 9, g - 16, 14, 8, 2); path({ x + 8, g - 30, x + 12, t + 4, x + 20, t + 4, x + 24, g - 30 })
  path({ x + w - 18, t, x + w - 18, g - 26 }); path({ x + w - 26, g - 26, x + w - 10, g - 26, x + w - 13, g - 18, x + w - 23, g - 18, x + w - 26, g - 26 })
  if w > 50 then person(x + 36, g) end
end
function DRAW.Y(x, w, t, g, s)
  -- a belt on rollers with parts on it, a man at a bench
  solid(x + 3, g - 14, w - 8, 3); for q = x + 6, x + w - 8, 9 do ring(q, g - 9, 3) end
  for q = x + 8, x + w - 12, 14 do frame(q, g - 21, 7, 7) end
  person(x + w - 10, g - 14); path({ x + 4, t + 8, x + w - 4, t + 8 }); lamp(x + fl(w / 2), t + 8, 4)
end
function DRAW.R(x, w, t, g, s)
  -- cradles in a row and the midwife
  for q = x + 4, x + w - 18, 14 do frame(q, g - 12, 11, 7); path({ q + 1, g - 5, q + 1, g, q + 10, g - 5, q + 10, g }); ball(q + 5, g - 14, 2) end
  person(x + w - 8, g); window(x + fl(w / 2) - 7, t + 6, 14, 15)
end
function DRAW.X(x, w, t, g, s)
  -- a heavy apparatus on a stand, a lead screen, a man behind it
  frame(x + 4, g - 10, 26, 4); path({ x + 8, g - 6, x + 8, g, x + 26, g - 6, x + 26, g })
  path({ x + 17, g - 10, x + 17, t + 6, x + 10, t + 6 }); frame(x + 6, t + 6, 9, 12)
  solid(x + w - 18, g - 30, 3, 30); frame(x + w - 15, g - 30, 12, 26); person(x + w - 8, g)
end
-- squares under the open sky: they stand on the ground, nothing over them
function DRAW.G(x, w, t, g, s)
  for q = 0, (w - 8) // 10 do
    local a, hh = x + 5 + q * 10, 20 + (s + q) % 3 * 6
    path({ a, g, a, g - hh }); ring(a, g - hh - 4, 4); path({ a, g - hh // 2, a + 4, g - hh // 2 - 4 })
  end
  frame(x + 1, g - 4, w - 2, 4)
end
function DRAW.Q(x, w, t, g, s)
  local m = x + w // 2
  frame(m - 28, g - 14, 56, 14); frame(m - 31, g - 17, 62, 3); solid(m - 3, g - 46, 7, 32); frame(m - 14, g - 51, 28, 5)
  for q = -1, 1, 2 do path({ m, g - 54, m + q * 10, g - 64, m + q * 18, g - 58, m + q * 24, g - 18 }) end
  path({ m, g - 54, m, g - 68 })
end
function DRAW.S(x, w, t, g, s)
  local m = x + w // 2
  frame(m - 14, g - 28, 28, 28); frame(m - 18, g - 32, 36, 4)
  solid(m - 4, g - 58, 9, 24); ball(m, g - 64, 5); path({ m + 4, g - 54, m + 16, g - 70 }); path({ m - 4, g - 54, m - 12, g - 42 })
  path({ m - 3, g - 34, m - 3, g - 38 }); path({ m + 3, g - 34, m + 3, g - 38 })
end
function DRAW.E(x, w, t, g, s)
  shade(x + 2, g - 34, w - 4, 34, 3)
  local p = { x + 2, g - 34 }
  for q = 0, (w - 4) // 12 do p[#p + 1] = x + 8 + q * 12; p[#p + 1] = g - 42; p[#p + 1] = x + 14 + q * 12; p[#p + 1] = g - 34 end
  path(p)
end
function DRAW.L(x, w, t, g, s)
  Iso.tree(x + 14, 0, 64, true)
  path({ x + w - 12, g, x + w - 12, g - 60 }); path({ x + w - 12, g - 60, x + w - 18, g - 60 }); ring(x + w - 19, g - 56, 4)
  local m = x + w // 2 + 4
  solid(m - 16, g - 14, 32, 4); path({ m - 14, g - 10, m - 14, g }); path({ m + 14, g - 10, m + 14, g })
  path({ m - 16, g - 14, m - 16, g - 26, m + 16, g - 26 }); person(m - 4, g - 10, true)
end
function DRAW.C(x, w, t, g, s)
  local a, b = x + 2, x + w - 2
  local p = { a, g - 46 }
  for q = 0, (b - a) // 10 do p[#p + 1] = a + q * 10 + 5; p[#p + 1] = g - 40; p[#p + 1] = math.min(b, a + q * 10 + 10); p[#p + 1] = g - 46 end
  path(p); path({ a, g - 46, a + 8, g - 60, b - 8, g - 60, b, g - 46 }); path({ a + 2, g - 46, a + 2, g }); path({ b - 2, g - 46, b - 2, g })
  frame(a + 5, g - 18, b - a - 10, 18)
  for q = 0, 3 do ball(a + 12 + q * 9, g - 22, 4) end
  person(b - 12, g - 18)
end
function DRAW.D(x, w, t, g, s)
  local p = { x + 2, g }
  for q = 0, 4 do p[#p + 1] = x + 2 + q * (w - 4) // 5; p[#p + 1] = g - 10 - q * 11; p[#p + 1] = x + 2 + (q + 1) * (w - 4) // 5; p[#p + 1] = g - 10 - q * 11 end
  p[#p + 1] = x + w - 2; p[#p + 1] = g
  path(p)
  for q = 0, 4 do ball(x + 7 + q * (w - 4) // 5, g - 16 - q * 11, 3) end
end
function DRAW.P(x, w, t, g, s)
  path({ x + 2, g - 2, x + w - 2, g - 2 }); path({ x + w // 2, g, x + w // 2, g - 6 })
  if s % 2 == 0 then frame(x + 4, g - 30, 12, 28); path({ x + 4, g - 30, x + 10, g - 24, x + 10, g - 2 }) end
  ball(x + w // 2 + s % 7 * 2, g - 7, 4); person(x + w // 2 - 14 + s % 5 * 3, g - 2)
end
function DRAW.e(x, w, t, g, s)
  path({ x + w - 14, g, x + w - 9, g - 34, x + w - 8, g - 34, x + w - 3, g, x + w - 8, g - 34, x + w - 6, g - 14, x + w - 12, g - 14, x + w - 10, g - 24, x + w - 7, g - 24, x + w - 5, g - 6, x + w - 13, g - 6 })
  frame(x + 8, g - 8, 9, 8); path({ x + 8, g - 8, x + 12, g - 14, x + 17, g - 8 })
  path({ x, t + 8, x + 8, t, x, t + 4, x + 4, t, x, t + 12, x + 12, t })
end

-- the house: the ground line and the top of the picture on the screen
local BASE, PT = 430, 136
local cache
local function layout(r)
  local wide = 0
  for f = 1, #r do wide = max(wide, #r[f]) end
  local cw = min(90, 330 // wide)
  local rh = min(76, (BASE - PT - 62) // #r)
  return wide, cw, rh, 240 - wide * cw // 2
end
local function roof(x, w, y, cond, home)
  local rise = 34
  local a, b = x - 9, x + w + 9
  local ins = min(fl(w / 2) - 4, 34)
  if home and cond >= 3 then local p = {}; for q = 0, 3 do local cx, cy, r = x + w - 18 + q * 8, y - rise - 14 - q * 5, 2 + q; for k = 0, 5 do p[#p + 1] = cx - r * math.cos(k * 1.05); p[#p + 1] = cy - r * math.sin(k * 1.05) end end; path(p) end
  if home then frame(x + w - 27, y - rise - 10, 12, 4); shade(x + w - 21, y - rise - 6, 5, 22, 2); frame(x + w - 25, y - rise - 6, 8, 24) end
  ring(x + fl(w / 2), y - 15, 6); path({ x + fl(w / 2) - 6, y - 15, x + fl(w / 2) + 6, y - 15, x + fl(w / 2), y - 15, x + fl(w / 2), y - 21, x + fl(w / 2), y - 9 }); mark({ x + fl(w / 2) - 7, y - 22, x + fl(w / 2) + 7, y - 22, x + fl(w / 2) + 7, y - 8, x + fl(w / 2) - 7, y - 8 })
  -- tiles: rows of scales
  for k = 0, 4 do
    local yy = y - 3 - k * 7
    local l, rr = a + ins * (y - yy) / rise, b - ins * (y - yy) / rise
    local p, q = { l, yy }, l + (k % 2) * 5
    while q < rr - 4 do p[#p + 1] = q; p[#p + 1] = yy; p[#p + 1] = q; p[#p + 1] = yy - 4; p[#p + 1] = q; p[#p + 1] = yy; q = q + 9 end
    p[#p + 1] = rr; p[#p + 1] = yy
    path(p)
  end
  solid(a - 2, y - 2, b - a + 5, 3)
  path({ a, y, a + ins, y - rise, b - ins, y - rise, b, y }); path({ a + ins, y - rise - 1, b - ins, y - rise - 1 })
  mark({ a, y, a + ins, y - rise, b - ins, y - rise, b, y })
end
-- a panel block has a flat roof: a parapet, an aerial, a lift house
local function flatRoof(x, w, y)
  solid(x - 4, y - 5, w + 9, 4)
  frame(x + w - 30, y - 22, 18, 17); path({ x + w - 26, y - 5, x + w - 26, y - 16, x + w - 18, y - 16, x + w - 18, y - 5 })
  path({ x + 16, y - 5, x + 16, y - 34, x + 8, y - 30, x + 24, y - 30, x + 16, y - 30, x + 16, y - 25, x + 10, y - 25, x + 22, y - 25 })
end
local function build(rec, k, cond, t, seed)
  local r = rec.r
  local wide, cw, rh, x0 = layout(r)
  year = S.year()
  local town = modernTown(t)
  local modern = town and year >= 1950
  local power, stove, garden = has(rec, 'p'), has(rec, 's'), has(rec, 'g')
  local open = k.open
  Iso.lod = 0
  Iso.begin(0, PT - 4, 479, BASE + 20, 1, 0, 0, BASE)
  Iso.at(0, 0)
  for f = #r, 1, -1 do
    local y1 = BASE - (f - 1) * rh
    local y0 = y1 - rh
    local n = #r[f]
    for c = 1, n do
      local kd = r[f]:sub(c, c)
      local x = x0 + (c - 1) * cw
      local s = seed + f * 5 + c * 3
      if open then
        ;(DRAW[kd] or DRAW.e)(x + 5, cw - 9, y0 + 4, y1, s, modern)
        -- a low fence at the two ends
        if c == 1 then path({ x - 4, y1, x - 4, y1 - 16, x - 1, y1 - 16, x - 1, y1 }); path({ x - 16, y1 - 10, x - 4, y1 - 10 }) end
        if c == n then path({ x + cw + 1, y1, x + cw + 1, y1 - 16, x + cw + 4, y1 - 16, x + cw + 4, y1 }); path({ x + cw + 4, y1 - 10, x + cw + 16, y1 - 10 }) end
      elseif power and kd ~= 'n' and kd ~= 's' and kd ~= 'o' then lamp(x + cw // 2 + (kd == 'l' and 24 or kd == 'f' and 22 or 0), y0 + 4, 3) end
      if not open then
      if cond < 5 then local q = x + 8 + s * 7 % (cw - 24); path({ q, y0 + 4, q + 5, y0 + 12, q + 1, y0 + 18, q + 7, y0 + 27, q + 4, y0 + 34 }); path({ q + 5, y0 + 12, q + 11, y0 + 15 }) end
      ;(DRAW[kd] or DRAW[S.Biz and S.Biz.alias(kd) or 'e'] or DRAW.e)(x + 5, cw - 9, y0 + 4, y1 - 5, s, modern)
      if stove and kd ~= 'k' and kd ~= 'p' and town and cw > 70 then shade(x + cw - 17, y1 - 14, 11, 8, 2); path({ x + cw - 17, y1 - 14, x + cw - 6, y1 - 14, x + cw - 6, y1 - 6, x + cw - 17, y1 - 6, x + cw - 17, y1 - 14 }) end
      -- wallpaper low on the wall, floor boards
      local p = {}
      for q = 0, (cw - 8) // 7 do local a = x + 4 + q * 7; p[#p + 1] = a; p[#p + 1] = y1 - 4; p[#p + 1] = a + 3; p[#p + 1] = y1 - 1; p[#p + 1] = a + 3; p[#p + 1] = y1 - 4 end
      path(p)
      -- walls: thick outside, thinner between rooms
      solid(x - (c == 1 and 2 or 1), y0, c == 1 and 5 or 3, rh)
      if c == n then solid(x + cw - 2, y0, 5, rh) end
      solid(x - 2, y1 - 1, cw + 5, 3)
      if f == #r or c > #r[f + 1] then solid(x - 2, y0 - 1, cw + 5, 4) end
      end
      mark({ x, y0, x + cw, y0, x + cw, y1, x, y1 })
    end
    -- a terrace over the rooms that have nothing above
    local over = r[f + 1] and #r[f + 1] or 0
    if f < #r and n > over then
      local a, b = x0 + over * cw + 4, x0 + n * cw
      local p = {}
      for q = 0, (b - a) // 8 do
        local v = a + q * 8
        local e = min(b, v + 8)
        p[#p + 1] = v; p[#p + 1] = y0 - 2; p[#p + 1] = v; p[#p + 1] = y0 - 13; p[#p + 1] = e; p[#p + 1] = y0 - 13; p[#p + 1] = v; p[#p + 1] = y0 - 13
        p[#p + 1] = v; p[#p + 1] = y0 - 11; p[#p + 1] = e; p[#p + 1] = y0 - 11; p[#p + 1] = v; p[#p + 1] = y0 - 11; p[#p + 1] = v; p[#p + 1] = y0 - 2
      end
      path(p)
    end
  end
  local topY = BASE - #r * rh
  if open then elseif k.id == 'block' then flatRoof(x0, #r[#r] * cw, topY) else roof(x0, #r[#r] * cw, topY, cond, k.cap > 0) end
  if garden then for q = 0, 11 do local x = 70 + q * 31; path({ x, BASE + 14, x, BASE + 9, x - 4, BASE + 6, x, BASE + 9, x + 4, BASE + 6, x, BASE + 9, x, BASE + 5 }) end; path({ 60, BASE + 15, 420, BASE + 15 }) end
  if garden then Iso.tree(60, 0, 46); Iso.tree(24, 0, 58) else Iso.tree(30, 0, 60); Iso.tree(54, 0, 40, true) end
  Iso.tree(452, 0, 64, true); Iso.tree(430, 0, 44, true)
  if power then path({ 400, BASE, 400, BASE - 150, 402, BASE - 150, 402, BASE, 402, BASE - 142, 390, BASE - 142, 413, BASE - 142 }); path({ 413, BASE - 142, 440, BASE - 132, 479, BASE - 136 }) end
  -- clouds and birds
  local sky = PT + 40
  path({ 30, sky, 36, sky - 8, 46, sky - 7, 52, sky - 14, 64, sky - 12, 70, sky - 6, 80, sky - 6, 84, sky, 30, sky }); path({ 396, sky - 20, 401, sky - 24, 406, sky - 20, 411, sky - 24, 416, sky - 20 }); path({ 424, sky - 10, 428, sky - 13, 432, sky - 10, 436, sky - 13, 440, sky - 10 })
  -- the ground
  path({ 0, BASE + 1, 479, BASE + 1 }); path({ 0, BASE + 2, 479, BASE + 2 })
  Iso.hatch(0, BASE + 4, 479, BASE + 4, 470, BASE + 18, -9, BASE + 18, 9)
  local out = Iso.tidy(16)
  Iso.out = {}
  return out
end
local function stamp(t, i, rec, cond)
  return table.concat({ t.id, i, rec.k, cond < 3 and 0 or cond < 5 and 1 or 2, S.year(), rec.up, table.concat(rec.r, ','), modernTown(t) and 1 or 0 }, ';')
end
local function drawing(t, i, rec)
  local k, p = Town.at(t, i)
  local cond = Town.condOf(p)
  local key = stamp(t, i, rec, cond)
  if not (cache and cache.key == key) then
    cache = nil
    cache = { key = key, out = build(rec, k, cond, t, S.hash(S.st.seed, keyOf(t, i), 79) % 97) }
  end
  return cache.out
end
function H.forget() cache = nil end

-- A small front view for lists: as many windows as rooms
local function facade(g, x, y, r)
  local wide = 0
  for f = 1, #r do wide = max(wide, #r[f]) end
  local cw, ch = min(20, 80 // wide), min(18, 46 // #r)
  local x0 = x + 42 - wide * cw // 2
  for f = 1, #r do
    local n = #r[f]
    g:rect(x0, y - f * ch, n * cw, ch + 1)
    for c = 1, n do
      if f == 1 and c == 1 then U.fill(x0 + cw // 2 - 3, y - ch + 5, 6, ch - 5) else U.fill(x0 + (c - 1) * cw + cw // 2 - 3, y - f * ch + 5, 6, max(4, ch - 10)) end
    end
    local over = r[f + 1] and #r[f + 1] or 0
    if n > over then
      local a, b, yy = x0 + over * cw - 3, x0 + n * cw + 3, y - f * ch
      local p, flip = {}, false
      for q = 0, over == 0 and 12 or 2 do
        local l, e = a + q, b - q
        if l > e then break end
        if flip then l, e = e, l end; flip = not flip
        p[#p + 1] = l; p[#p + 1] = yy - q; p[#p + 1] = e; p[#p + 1] = yy - q
      end
      if #p >= 4 then g:polyline(p) end
    end
  end
  g:line(x, y, x + 84, y)
end

-- --------------------------------------------------------------------------------------------------- the screens
-- what a cell is: its name and a line about it, a home's room, a room of another building or of a business
local function about(code)
  if code == 'e' then return L('Пустая комната', 'Empty room'), L('Голые стены и ведро с краской. Решите, что здесь будет.', 'Bare walls and a bucket of paint. Decide what it will be.') end
  if ROOM[code] then return S.T(ROOM[code][2]), S.cap(S.T(ROOM[code][4])) .. '.' end
  local x = code:find('%u') and XROOM:get(code)
  if x then return S.T(x[1]), S.T(x[2]) end
  local b = S.Biz and S.Biz.room(code)
  if b then return b[1], b[2] end
  return '?', ''
end
local function roomName(code) return (about(code)) end
-- one line about what the house does now
local function status(t, i, rec)
  local k, p = Town.at(t, i)
  if Town.stageOf(p) == 1 then return L('Ещё строится', 'Still being built') end
  if Town.stageOf(p) == 2 then return L('Заколочен: нужен ремонт', 'Boarded up: needs repair') end
  local live = lives(t, i)
  local y = income(t, i, live)
  if live then return y > 0 and L('Здесь вы живёте; жильцы платят ', 'You live here; the lodgers pay ') .. S.money(y) .. L(' в нед.', ' a week') or L('Здесь вы живёте', 'You live here') end
  if Town.condOf(p) < 3 then return L('Жильцов нет: нужен ремонт', 'No tenants: needs repair') end
  if y > 0 then return L('Доход ', 'Income ') .. S.money(y) .. L(' в неделю', ' a week') end
  local w = want(t, i, rec, false, k)
  if w and w > 0 then return L('Жильцов пока нет: ищут', 'No tenants yet: looking') end
  return L('Пустует', 'Empty')
end
-- what a house would bring if it were used another way: counted on a copy, nothing is changed
local function wouldPay(t, i, rec, mode)
  local k, p = Town.at(t, i)
  local cond = Town.condOf(p)
  if cond < 3 then return 0 end
  local full = (K.cost(k) + rec.inv) // 500
  local y
  if mode == 1 then y = full * (has(rec, 'f') and 102 or 85) // 100
  else
    local furn = has(rec, 'f') and 120 or 100
    local pop = Town.pop(t)
    local sum = (count(rec.r, 'r') * 100 + count(rec.r, 'd') * 150) * furn // 100
      + count(rec.r, 's') * (pop < 150 and 70 or pop < 1500 and 110 or 140) + count(rec.r, 'p') * (has(rec, 'p') and 150 or 110)
    y = full * sum // (total(rec.r) * 100)
    if y > full * 5 // 4 then y = full * 5 // 4 end
  end
  return y * (70 + cond * 3) // 100
end

-- Everything the hero owns, town by town: houses, other buildings, empty land, a flat. With more than one town the
-- towns come first, each opening its own list
local function holdings()
  local st, by, towns = S.st, {}, {}
  for _, t in ipairs(st.towns) do
    for i = 1, #t.plots do
      if Town.ownerOf(t.plots[i]) == 2 then
        if not by[t.id] then by[t.id] = {}; towns[#towns + 1] = t end
        local l = by[t.id]; l[#l + 1] = i
      end
    end
  end
  local home = st.hero.home
  if home and home.flat and not by[home.town] then by[home.town] = {}; towns[#towns + 1] = st.towns[home.town] end
  return by, towns
end
H.holdings = holdings
scr.estates = function(a)
  local st, h = S.st, S.st.hero
  local by, towns = holdings()
  local b = { { 'h', L('Моя собственность', 'What I own') } }
  if #towns == 0 then b[#b + 1] = { 't', L('У вас ничего нет. Дом или участок покупают и строят в разделе «Дом и ночлег».', 'You own nothing. Houses and land are bought and built under "Home and bed".') }; return b end
  if not a and #towns > 1 then
    for _, t in ipairs(towns) do b[#b + 1] = { 'b', Town.name(t), function() U.go('estates', t.id) end, S.F(L('{1} шт.', '{1}'), #by[t.id] + (h.home and h.home.flat and h.home.town == t.id and 1 or 0)) } end
    return b
  end
  local t = st.towns[a or towns[1].id]
  b[#b + 1] = { 's', Town.name(t) }
  local home = h.home
  if home and home.flat and home.town == t.id then
    b[#b + 1] = { 'b', S.F(L('Квартира, комнат: {1}', 'A flat of {1} rooms'), home.flat), function() U.go('home') end }
  end
  for _, i in ipairs(by[t.id] or {}) do
    local k, p = Town.at(t, i)
    local here = h.town == t.id
    if not k then
      b[#b + 1] = { 'b', L('Пустой участок', 'An empty plot'), function() if here then U.go('spot', i) else S.note(L('Участок в другом городе.', 'The plot is in another town.')) end end }
    else
      local open = Town.condOf(p) > 0 and PLAN[k.id]
      b[#b + 1] = { 'g', { S.T(k.name), function()
        if open then if here then ensure(t, i) end; U.go('house', { t = t.id, i = i, own = true })
        elseif here then U.go('spot', i) else S.note(L('Здание в другом городе.', 'The building is in another town.')) end
      end }, { L('На карте', 'On the map'), function()
        local M = S.Map
        if M then M.sel = t.cells[1]; M.center = M.sel; M.big = false end
        U.home('map')
      end } }
      -- a business that runs here has its page from the same row of the one list of property
      local key = S.Biz and S.Biz.of and S.Biz.of(t, i)
      if key then b[#b][4] = { L('Дело', 'Business'), function() U.go('biz_one', key) end } end
      b[#b + 1] = { 's', k.cap > 0 and Town.condOf(p) > 0 and status(t, i, view(t, i)) .. '.' or Town.condOf(p) == 0 and L('Руины.', 'A ruin.')
        or S.F(L('Состояние {1}/10.', 'Condition {1}/10.'), Town.condOf(p)) }
    end
  end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Собственность','What I own'}, 'estates', function() local _, towns = holdings(); return #towns > 0 end }
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k, p = Town.at(t, i)
  if not k or k.cap == 0 or Town.condOf(p) == 0 or Town.stageOf(p) == 1 then return end
  if Town.ownerOf(p) == 2 then
    b[#b + 1] = { 'b', L('Дом: комнаты и жильцы', 'The house: rooms and tenants'), function() ensure(t, i); U.go('house', { t = t.id, i = i, own = true }) end }
  else
    b[#b + 1] = { 'b', L('Заглянуть в дом', 'Look inside'), function() U.go('house', { t = t.id, i = i }) end }
  end
end

-- The house cut open: every room can be tapped, changed or added
local ui = {}
local function cell(g, x, y, w, h, top, sub, fn, on)
  g:rect(x, y, w, h)
  if on then g:rect(x + 1, y + 1, w - 2, h - 2); g:rect(x + 2, y + 2, w - 4, h - 4) end
  U.bold(x + 5, y + 3, top, U.width(top, 16) > w - 10 and 13 or 16)
  if sub then U.text(x + 5, y + 22, sub, 14) end
  if fn then U.hit(x, y, w, h, fn) end
end
local function lines(s, y, n)
  for q, line in ipairs(U.wrap(s, 17, 444)) do if q <= n then U.text(16, y + (q - 1) * 21, line, 17) end end
end
local function page(g, a)
  local st, h = S.st, S.st.hero
  local t, i = st.towns[a.t], a.i
  local k, p = Town.at(t, i)
  if not k or not PLAN[k.id] or Town.condOf(p) == 0 then
    U.bold(16, 92, L('Дома больше нет.', 'The house is gone.'), 22)
    U.btn(16, 140, 200, 50, L('Назад', 'Back'), function() U.back() end)
    return
  end
  local rec = view(t, i)
  local r = rec.r
  local own = Town.ownerOf(p) == 2
  local biz = k.cap == 0 and S.Biz and S.Biz.of(t, i)
  local can = own and h.town == t.id and (k.cap > 0 or biz)
  local key = keyOf(t, i)
  if ui.key ~= key then ui = { key = key, f = 1, c = 1, up = a.own and own and 'own' or nil } end
  ui.f = clamp(ui.f, 1, #r); ui.c = clamp(ui.c, 1, #r[ui.f])
  local grow = yardOf(k) or biz
  local cond = Town.condOf(p)
  U.bold(16, 87, S.T(k.name), 22)
  U.text(16, 114, Town.name(t) .. L(' · состояние ', ' · condition ') .. cond .. (k.open and L('/10 · участков ', '/10 · squares ') or L('/10 · комнат ', '/10 · rooms ')) .. total(r) .. (grow and (biz and L(' из 25', ' of 25') or L(' из 12', ' of 12')) or ''), 16)
  Iso.show(g, drawing(t, i, rec))
  local wide, cw, rh, x0 = layout(r)
  for f = 1, #r do
    for c = 1, #r[f] do
      local x, y = x0 + (c - 1) * cw, BASE - f * rh
      if not ui.up and not ui.add and f == ui.f and c == ui.c then for q = 3, 5 do g:rect(x + q, y + q, cw - 2 * q, rh - 2 * q) end end
      U.hit(x, y, cw, rh, function() ui.f, ui.c, ui.up, ui.add, ui.pick = f, c, nil, nil, false end)
    end
  end
  if can and grow then
    for f = 1, #r + 1 do
      if canAdd(rec, k, f, biz) then
        local n = r[f] and #r[f] or 0
        local x, y = x0 + n * cw + (f == 1 and 8 or cw // 2 - 18), BASE - f * rh + rh // 2 - 18
        if f == #r + 1 then x, y = x0 - 46 > 4 and x0 - 46 or 6, max(PT, BASE - #r * rh - 38) elseif f == 1 then x = min(438, x) end
        U.paper(x, y, 36, 36); g:rect(x, y, 36, 36); g:rect(x + 1, y + 1, 34, 34); U.fill(x + 9, y + 16, 18, 4); U.fill(x + 16, y + 9, 4, 18)
        U.hit(x, y, 36, 36, function() ui.add, ui.up, ui.pick = f, nil, false end)
      end
    end
  end
  local said = S.said
  if k.cap == 0 then
    -- a building that is not a home. A business of the hero's grows like a house: a cell, then what it will be
    local f = ui.add
    if f and can and canAdd(rec, k, f, biz) then
      U.bold(16, 454, f == #r + 1 and L('Новый этаж', 'A new floor') or f == 1 and L('Пристройка сбоку', 'An extension at the side') or L('Помещение на этаже ', 'A room on floor ') .. f, 20)
      lines(L('Стены и пол; первый этаж дороже из-за фундамента. Что в нём будет, решите потом.', 'Walls and floor; the ground floor costs more for the foundation. You decide later what it will be.'), 481, 2)
      U.btn(8, 530, 464, 54, L('Пристроить · ', 'Build it · ') .. S.money(addCost(t, k, f)), function()
        if addRoom(t, i, f) then ui.f, ui.c, ui.add = f, #view(t, i).r[f], nil end
      end, true)
    elseif ui.pick and can then
      local j = 0
      for _, o in ipairs(S.Biz.rooms(t, i) or {}) do
        local x, y = 8 + j % 3 * 156, 454 + j // 3 * 40
        if y < 650 then
          cell(g, x, y, 152, 38, o[2], o[3], function()
            if o[4]() then
              local rc = ensure(t, i)
              rc.r[ui.f] = rc.r[ui.f]:sub(1, ui.c - 1) .. o[1] .. rc.r[ui.f]:sub(ui.c + 1)
              H.forget(); ui.pick = false
            end
          end)
          j = j + 1
        end
      end
      cell(g, 8 + j % 3 * 156, 454 + j // 3 * 40, 152, 38, L('Отмена', 'Cancel'), nil, function() ui.pick = false end)
    else
      local code = r[ui.f]:sub(ui.c, ui.c)
      local name, text = about(code)
      U.bold(16, 454, name .. (#r > 1 and L(' · этаж ', ' · floor ') .. ui.f or ''), 20)
      lines(text, 481, 2)
      if code == 'e' and can then U.btn(8, 530, 464, 54, L('Что здесь будет?', 'What will it be?'), function() ui.pick = true end, true)
      elseif S.Hall then S.Hall.panel(t, i, k, p, 530) end
    end
    if said then lines(said, 656, 2) end
    return
  end
  if ui.pick and can then -- what the room will be
    local j = 0
    for _, d in ipairs(ROOMS) do
      if grow or not d[7] then
        local x, y = 8 + j % 3 * 156, 454 + j // 3 * 40
        cell(g, x, y, 152, 38, S.T(d[2]), S.money(d[3] * RATE), function() if setRoom(t, i, ui.f, ui.c, d[1]) then ui.pick = false end end, r[ui.f]:sub(ui.c, ui.c) == d[1])
        j = j + 1
      end
    end
    cell(g, 8 + j % 3 * 156, 454 + j // 3 * 40, 152, 38, L('Отмена', 'Cancel'), nil, function() ui.pick = false end)
    if said then lines(said, 656, 2) end
    return
  end
  -- comforts for the whole house
  local list = {}
  -- someone else's house shows only what it has; nothing is offered before its year
  for _, u in ipairs(UP) do
    local got = has(rec, u[1])
    if got or own and not (u[5] and S.year() < u[5]) then list[#list + 1] = u end
  end
  local step = own and 464 // (#list + 1) or 93
  for n, u in ipairs(list) do
    local x = 8 + (n - 1) * step
    local got = has(rec, u[1])
    cell(g, x, 454, step - 3, 40, S.T(u[6]), not got and S.money(u[3] * RATE) or nil, function() ui.up, ui.add, ui.sell = u[1], nil, nil end, ui.up == u[1])
    if got then U.fill(x + 6, 481, 30, 4); U.text(x + 42, 474, L('есть', 'in'), 14) end
  end
  -- the owner's cell: how the house is used, what it brings, repair and sale (one page for one house)
  if own then cell(g, 8 + #list * step, 454, step - 3, 40, L('Хозяйство', 'Affairs'), nil, function() ui.up, ui.add, ui.sell = 'own', nil, nil end, ui.up == 'own') end
  local y = 502
  local f = ui.add
  if f and can and canAdd(rec, k, f) then
    U.bold(16, y, f == #r + 1 and L('Новый этаж', 'A new floor') or f == 1 and L('Пристройка сбоку', 'An extension at the side') or L('Комната на этаже ', 'A room on floor ') .. f, 20)
    lines(L('Дом станет на одну комнату больше, до 12. Что в ней будет, решите потом.', 'The house grows by a room, up to 12. You decide later what it will be.'), y + 27, 2)
    U.btn(8, y + 76, 464, 54, L('Построить комнату · ', 'Build the room · ') .. S.money(addCost(t, k, f)), function()
      if addRoom(t, i, f) then ui.f, ui.c, ui.add = f, #view(t, i).r[f], nil end
    end, true)
  elseif ui.up == 'own' and own then
    local live, away = lives(t, i), not can and L('Вы не в этом городе.', 'You are not in this town.') or nil
    U.bold(16, y, status(t, i, rec), 18)
    if k.cap <= 8 then
      local by = wouldPay(t, i, rec, 2)
      local function use(fn) return function() if away then S.note(away) else fn() end end end
      cell(g, 8, y + 24, 152, 40, L('Живу сам', 'I live here'), nil, use(function() useLive(t, i) end), live)
      cell(g, 164, y + 24, 152, 40, L('Сдаю семье', 'To a family'), S.money(wouldPay(t, i, rec, 1)) .. L('/нед', '/wk'), use(function() useLet(t, i, 1) end), not live and rec.m == 1)
      cell(g, 320, y + 24, 152, 40, L('По комнатам', 'Room by room'), by > 0 and S.money(by) .. L('/нед', '/wk') or L('нет комнат', 'no rooms'), use(function()
        if by > 0 then useLet(t, i, 2) else S.note(L('Сначала отведите комнаты под сдачу: нажмите на комнату на рисунке.', 'First set rooms aside to let: tap a room in the picture.')) end
      end), not live and rec.m ~= 1 and lets(rec.r) > 0)
    else lines(S.F(L('Жильцов в большой дом селит город: сейчас {1} из {2}.', 'The town fills a big house: {1} of {2} now.'), Town.numOf(p), k.cap), y + 24, 2) end
    -- servants live with the owner who lives here: a cook feeds, a maid keeps the house and the owner rested
    if live then
      local h = S.st.hero
      h.staff = h.staff or {}
      for n, w in ipairs{ { 'c', L('Кухарка', 'A cook'), 60 }, { 'm', L('Прислуга', 'A maid'), 50 } } do
        local pay = Hero.pay(t, 1) * w[3] // 100
        cell(g, 8 + (n - 1) * 232, y + 70, 228, 42, w[2], h.staff[w[1]] and L('служит · ', 'in service · ') .. S.money(pay) .. L('/нед', '/wk') or L('нанять · ', 'hire · ') .. S.money(pay) .. L('/нед', '/wk'),
          function() h.staff[w[1]] = not h.staff[w[1]] or nil; S.note(h.staff[w[1]] and L('Нанята. Жалованье — каждую неделю.', 'Hired. Wages are paid every week.') or L('Рассчитали.', 'Paid off.')) end, h.staff[w[1]])
      end
    end
    local sum = Town.price(t, i) * 4 // 5
    if S.Hall.razing(t, i) then lines(S.F(L('Дом сносят: осталось около {1} нед.', 'The house is being pulled down: about {1} weeks left.'), t.rz[i][1]), y + 116, 2); return end
    U.btn(8, y + 118, 112, 48, L('Ремонт', 'Repair'), function() if cond < 10 then U.go('repair', { t = a.t, i = i }) else S.note(L('Чинить нечего.', 'Nothing to mend.')) end end)
    -- the same rules as under the plan of any building (Hall.canRaze), and the one page of "sure?" for a sale
    U.btn(124, y + 118, 112, 48, L('Снести', 'Pull down'), function()
      if S.Hall.canRaze(t, k, p, i) then U.go('hall_raze', { t = a.t, i = i }) else S.note(L('Это здание сейчас снести нельзя.', 'This building cannot be pulled down now.')) end
    end)
    U.btn(240, y + 118, 232, 48, L('Продать · ', 'Sell · ') .. S.money(sum), function()
      if away then S.note(away); return end
      U.ask(L('Продать дом?', 'Sell the house?'), S.money(sum), L('Продать', 'Sell'), function()
        local ok, no = A.run(A.by[live and 'sell_home' or 'sell'], nil, not live and i or nil)
        if ok then ui = {}; U.back() end
        return not ok and no or nil
      end)
    end)
  elseif ui.up then
    local u = UPBY[ui.up]
    U.bold(16, y, upName(u, t), 20)
    lines(S.cap(S.T(u[4])) .. (u[5] and S.year() < u[5] and L('. Появится в ', '. Available from ') .. u[5] .. L(' году', '') or '') .. '.', y + 27, 2)
    if has(rec, u[1]) then U.text(16, y + 90, L('Уже есть.', 'Already there.'), 18)
    elseif can then U.btn(8, y + 76, 464, 54, L('Провести · ', 'Install · ') .. S.money(u[3] * RATE), function() comfort(t, i, u[1]) end, true) end
  else
    local kind = r[ui.f]:sub(ui.c, ui.c)
    local d = ROOM[kind]
    local q = qOf(rec, ui.f, ui.c)
    U.bold(16, y, roomName(kind) .. (d and ', ' .. S.T(QUAL[q]) or '') .. (#r > 1 and L(' · этаж ', ' · floor ') .. ui.f or ''), 20)
    if d and can then
      -- the quality of the room, from plain to fine
      for n = 1, 3 do
        cell(g, 8 + (n - 1) * 156, y + 24, 152, 36, S.cap(S.T(QUAL[n])), n > q and S.money(d[3] * RATE * (QCOST[n] - QCOST[q]) // 100) or nil,
          function() setQ(t, i, ui.f, ui.c, n) end, n == q)
      end
      lines(S.cap(S.T(d[4])) .. '.', y + 62, 1)
      y = y + 10
    else lines(d and S.cap(S.T(d[4])) .. '.' or L('Голые стены и ведро с краской. Решите, что здесь будет.', 'Bare walls and a bucket of paint. Decide what it will be.'), y + 27, 2) end
    if can then
      local bench = kind == 'w' and lives(t, i)
      U.btn(8, y + 76, bench and 228 or 464, 54, d and L('Сменить назначение', 'Change purpose') or L('Что здесь будет?', 'What will it be?'), function() ui.pick = true end, true)
      if bench then U.btn(244, y + 76, 228, 54, L('Вечер за работой · 3 ч', 'An evening · 3 h'), function() evening(t, i) end) end
    end
  end
  local fy = ui.up == 'own' and own and 676 or 646
  if said then lines(said, fy - 4, 2)
  elseif not own then U.text(16, fy, L('Дом не ваш: можно только смотреть.', 'The house is not yours: you can only look.'), 16)
  elseif not can then U.text(16, fy, L('Вы не в этом городе: можно только смотреть.', 'You are not in this town: you can only look.'), 16)
  else
    local inc = income(t, i, lives(t, i))
    local s = inc > 0 and L('Дом приносит ', 'The house brings in ') .. S.money(inc) .. L(' в неделю.', ' a week.') or grow and L('Знак + на рисунке: пристроить комнату.', 'The + sign on the picture adds a room.') or L('Этот дом расширить нельзя: за стеной соседи.', 'This house cannot grow: there are neighbours.')
    U.text(16, fy, s, 16)
  end
end
scr.house = function(a) return { { 'img', 0, function(g) page(g, a) end } } end
-- the picture of a house is long work: it is done between two frames, with a word on the screen meanwhile
U.heavy.house = function()
  local a = U.stack[#U.stack][2]
  local st = S.st
  local t = st and a and st.towns[a.t]
  if not t then return end
  local k, p = Town.at(t, a.i)
  if not k or not PLAN[k.id] or Town.condOf(p) == 0 then return end
  local rec = view(t, a.i)
  if cache and cache.key == stamp(t, a.i, rec, Town.condOf(p)) then return end
  return function() drawing(t, a.i, rec) end, L('Рисую дом…', 'Drawing the house…')
end
S.on('begin', function() cache = nil; ui = {} end)

-- servants and the summer dacha: wages every week, their good every night
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead then return end
  local m = S.month()
  if h.dacha == S.year() and m >= 6 and m <= 8 then Hero.fx({ mood = 5, health = 1 }) end
  local f = h.staff
  if not (f and (f.c or f.m)) then return end
  local home = h.home
  local t = home and st.towns[home.town]
  if not t or not home.own then h.staff = nil; return S.note(L('Прислуга ушла: своего дома больше нет.', 'The servants have gone: there is no house of your own any more.')) end
  for k, w in pairs{ c = 60, m = 50 } do
    if f[k] then
      local pay = Hero.pay(t, 1) * w // 100
      if h.cash < pay then f[k] = nil; S.note(L('Прислуге нечем платить: ушли.', 'No money for the servants\' wages: they left.'))
      else S.pay('hero', { t.id, 'folk' }, pay, 'staff') end
    end
  end
end)
S.on('night', function()
  local h = S.st and S.st.hero
  local f = h and h.staff
  if not f or h.dead or not h.home or h.town ~= h.home.town then return end
  if f.c and h.food < 75 then Hero.fx({ food = 75 - h.food, mood = 1 }) end
  if f.m then Hero.fx({ clean = 100 - h.clean, energy = 5 }) end
end)
