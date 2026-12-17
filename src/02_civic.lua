-- 02_civic.lua: Dense-array municipal services, private sector, census & player economy feedback
-- Eliminates ~570 KB of per-city string-keyed hash tables on 60x50 worlds via integer-indexed metatables.
local V = App.V
local fl, abs, min, max, round, clamp = App.math.fl, App.math.abs, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Ltbl, roll = V.L, V.Ltbl, V.roll
local W = V.World

local PLACE_RU = {'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local PLACE_EN = {'School','University','Hospital','Police station','Bus station','Rail station','Rail depot','Freight terminal','Landmarks','Post office','Fire station','Museum','Factories','Airport','Power station','Water works','Sewage plant','Waste service','Shop','Office','Shopping mall','Maternity clinic','Nursing home'}
local MAYOR_FIRST_RU = {'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}
local MAYOR_FIRST_EN = {'Lev','Roman','Mark','Philip','Adam','Viktor','Yuri','Arthur','Pavel','Timur','Ilya','Anton','Michael','Daniel','Boris','Jan'}
local MAYOR_LAST_RU = {'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}
local MAYOR_LAST_EN = {'Vetrov','Koval','Belov','Meyer','Lange','Severin','Rudin','Lind','Turov','Green','Kim','Stein','Nord','Berg','Sato','Kramer'}
local SHOP_RU = {'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}
local SHOP_EN = {'Groceries','Bakery','Clothing','Hardware','Books','Electronics','Pharmacy','Outdoor gear','Auto parts','Second-hand'}

local PRICES = {390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}
local NORM = {38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}
local SECTORS = {19, 20, 21, 13}

-- Dense service/business record metatable (11 compact integer slots instead of hash nodes!)
local SVC_KEYS = {count=1, open=2, health=3, unit=4, cost=5, repair=6, kw=7, m3=8, kg=9, slots=10, filled=11}
-- constants used for every town: written in place they were built anew thousands of times a year
local K_OPEN, K_MULT = { 2, 0, 0.3, 0.6, 1, 0, 0, 0, 0, 3, 0.5, 0 }, { 5, 1, 2, 2, 1, 1, 1, 1, 1, 3, 2, 1 }
local K_FAV, K_KEEP = { 3, 16, 15, 4, 18 }, { 3000, 12000, 26000, 41000 }
local SVC_MT = {
  __index = function(t, k) local i = SVC_KEYS[k]; if i then return rawget(t, i) end end,
  __newindex = function(t, k, v) rawset(t, SVC_KEYS[k] or k, v) end,
}
local BIZ_KEYS = {count=1, open=2, weight=3, tax=4, sales=5, slots=6, filled=7}
local BIZ_MT = {
  __index = function(t, k) local i = BIZ_KEYS[k]; if i then return rawget(t, i) end end,
  __newindex = function(t, k, v) rawset(t, BIZ_KEYS[k] or k, v) end,
}

-- Dense 32-field census record metatable (`t.d` shrunk from ~1.5 KB hash table to ~280 bytes!)
local D_FIELDS = {'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local D_KEYS = {}
for idx, name in ipairs(D_FIELDS) do D_KEYS[name] = idx end
local D_MT = {
  __index = function(t, k) local i = D_KEYS[k]; if i then return rawget(t, i) end end,
  __newindex = function(t, k, v) rawset(t, D_KEYS[k] or k, v) end,
}

local Civic = {}

function Civic.counts()
  local d = {}
  for i = 1, #D_FIELDS do d[i] = 0 end
  return setmetatable(d, D_MT)
end

function Civic.addCounts(dst, src)
  for i = 1, 32 do dst[i] = dst[i] + src[i] end
end

function Civic.pickLocal(t, s, n)
  local h = t.cells[1]
  return roll(h, 7000 + s * 37 + (s * h) % 853, n)
end
V.pickLocal = Civic.pickLocal

function Civic.mayor(t, real)
  if not real and t and t.id and V.Owner and V.Owner.vacant(t.id) > 0 then return L('выбирают нового', 'being chosen') end
  if t and t.id and V.Politics and V.Politics.mayorCid == t.id and V.person then
    return V.person.name
  end
  local u = (t.originId or t.id or 1) + (V.Power and t.id and V.Power.epoch(t.id) * 37 or 0)
  local a = (V.seed + u * 5) % 16 + 1
  local b = (fl((V.seed % 256 + u * 5) / 16) + u * 3) % 16 + 1
  return Ltbl(MAYOR_FIRST_RU, MAYOR_FIRST_EN, a) .. ' ' .. Ltbl(MAYOR_LAST_RU, MAYOR_LAST_EN, b)
end
V.mayor = Civic.mayor

function Civic.placeName(k)
  if k == 5 and V.year < 1900 then return L('Почтовая станция', 'Coach station') end
  if k == 21 and V.year < 1955 then return L('Торговые ряды', 'Market hall') end
  return Ltbl(PLACE_RU, PLACE_EN, k) or ''
end

function Civic.nuclear(t)
  local Countries = W.Countries()
  return V.year >= 1960 and not t.ghost and Countries[t.country].developed and t.class >= 3 and Civic.pickLocal(t, 773, 4) == 1
end

function Civic.utility(t, k)
  local Countries = W.Countries()
  if k == 15 then
    if (t.startFall or V.year + 1) - 1 < 1885 then return L('Паровая котельная', 'Steam boiler house') end
    if Civic.nuclear(t) then return L('Атомная электростанция', 'Nuclear power station') end
    for _, i in ipairs(t.cells) do
      for d = 1, 6 do local j = W.near(i, d); if j and W.stream(i, j) then return L('Гидроэлектростанция', 'Hydropower station') end end
    end
    return (V.year < 1950 or Countries[t.country].fuel) and L('Угольная ТЭЦ', 'Coal power plant') or L('Газовая ТЭЦ', 'Gas power plant')
  end
  if k == 16 then return L('Водозабор и насосы', 'Water pumping') end
  if k == 17 then return L('Очистные сооружения', 'Sewage treatment') end
  if k == 18 then return (V.year >= 1900 and Countries[t.country].high > 135 and t.class > 2) and L('Мусоросжигание', 'Waste incinerator') or L('Полигон отходов', 'Landfill') end
  return Civic.placeName(k)
end
V.utility = Civic.utility

function Civic.amount(t, k)
  local Countries = W.Countries()
  local endYear = (t.startFall or V.year + 1) - 1
  if (k == 14 and endYear < 1910) or (k >= 6 and k <= 8 and endYear < 1830) then return 0 end
  local base = t.ghost and t.peak or t.basePop or t.pop
  local w = Countries[t.country].high or Countries[t.country].inc or 90
  if k == 22 or k == 23 then
    if t.class == 1 then return (k == 23 and base >= 3000 and w > 95 and roll(t.cells[1], 412, 5) == 1) and 1 or 0 end
    if base < (k == 22 and 12000 or 8000) and roll(t.cells[1], 410 + k, 4) > 1 then return 0 end
    return clamp(1 + fl(base * w / (k == 22 and 9500000 or 6800000)), 1, 96)
  end
  if k >= 15 and k <= 18 then return 1 end
  if k == 13 then return t.ghost and (t.was or 0) or t.now end
  if k == 14 then return t.air and 1 or 0 end
  if k == 6 then return t.station and 1 or 0 end
  if k == 7 then return (Countries[t.country].developed and t.station and (t.class >= 4 or Countries[t.country].cap == t.id)) and 1 or 0 end
  if k == 8 then return (t.station and t.now > 1) and 1 or 0 end
  if k == 9 then return t.class == 1 and (roll(t.cells[1], 225, 4) == 1 and 1 or 0) or min(4, t.class - 1) end
  if t.class == 1 then
    if k == 2 or k == 12 then return 0 end
    return (roll(t.cells[1], 220 + k, 1000) <= w * K_OPEN[k] and base > 700) and 1 or 0
  end
  if k == 5 then return max(1, fl(t.class * w / 215)) end
  if k == 2 and (t.class < 3 or (t.class == 3 and w < 85)) then return 0 end
  local mult = K_MULT[k] or 1
  return min(96, fl((t.class - 1)^2 * w * mult / 155 + roll(t.cells[1], 233 + k, 100) / 100))
end

function Civic.yearBuilt(t, k, u)
  local earliest = k == 14 and 1910 or k == 5 and 1900 or (k >= 6 and k <= 8) and 1830 or (k == 21 and 1955) or 0
  local raw
  if t.ghost then raw = max(t.founded or 1750, (t.startFall or 1950) - 1 - Civic.pickLocal(t, k * 1000 + u, 62))
  elseif k == 13 then raw = max(t.founded or 1800, V.tech(t.items[u] or 1), (V.base - 66) + roll(t.cells[1], 13501 + u * 9, 64))
  elseif k >= 19 then raw = (V.base - 67) + Civic.pickLocal(t, k * 500 + u, 66)
  else raw = (V.base - 88) + Civic.pickLocal(t, k * 1000 + u, 86) end
  return max(earliest, min(V.year, raw))
end
V.yearBuilt = Civic.yearBuilt

-- Does the town have an open place of this kind: services (school, hospital...) and firms (shop 19...) alike
function Civic.has(t, k)
  local g = t and (t.services and t.services[k] or t.business and t.business[k])
  return g ~= nil and (g.open or 0) > 0
end

function Civic.private(k) return k == 13 or (k >= 19 and k <= 21) end

function Civic.shopProfile(t, u)
  -- Deterministic profile for shop #u (1=Groceries, 2=Bakery, 3=Clothing, 4=Hardware, 5=Books, 6=Electronics/Haberdashery, 7=Pharmacy, 8=Outdoor, 9=AutoParts, 10=Pawn/Second-hand)
  if t.class == 1 and u == 1 then return 1, L('Сельская лавка', 'Village general store') end
  local idx = u == 1 and 1 or u == 2 and 7 or Civic.pickLocal(t, u + 2500, 10)
  if idx == 6 and V.year < App.cfg.techYears.mobile then
    return 4, L('Галантерея', 'Haberdashery')
  end
  if idx == 9 and V.year < 1920 then
    return 4, (V.modernTown(t.id) and L('Авторемонт и прокат', 'Garage & car hire') or V.year >= 1945 and L('Ремонт машин и телег', 'Car & cart repairs') or L('Шорная и кузница', 'Saddlery & smithy'))
  end
  return idx, Ltbl(SHOP_RU, SHOP_EN, idx) .. ' №' .. u
end

function Civic.staff(g, u)
  if not g or u > g.open or not g.filled then return 0, 0 end
  local function sh(v) return fl(v / g.open) + (u <= v % g.open and 1 or 0) end
  return sh(g.filled), sh(g.slots)
end
V.staff = Civic.staff

function Civic.company(t, k, u)
  local Countries = W.Countries()
  local g = t.business and t.business[k]
  if not g then return 0, 0, 0, 0, V.base, V.base, 0, 5 end
  local tag = k * 501 + u
  local start = Civic.pickLocal(t, tag + 660, 5) + 5
  local closed = u > g.open and (t.empty or (V.base + 1 - Civic.pickLocal(t, tag + 12, 26))) or nil
  local yr = Civic.yearBuilt(t, k, u)
  local w = Countries[t.country].inc or 80
  local score = closed and V.decay(start, closed) or clamp(round(start + w / 35 + Civic.pickLocal(t, tag + 92, 4) - 5), 1, 10)
  local sales = closed and 0 or fl(t.market * g.weight * (67 + Civic.pickLocal(t, tag + 10, 44) + score) / 100)
  -- If player owns this specific firm (`k, u`), substitute actual player firm turnover & staff (no double counting!)
  if App.mods.business and App.mods.business.getOwnedOverride then
    local ov = App.mods.business.getOwnedOverride(t.id, k, u)
    if ov then
      sales = ov.annualSales
      score = ov.condition
    end
  end
  local tax = fl(1.0 * sales * Countries[t.country].rate / 100)
  local upkeep = fl(sales * (4.0 + Civic.pickLocal(t, tag + 73, 6)) / 100)
  local workers = closed and 0 or max(1, min(fl(t.pop * 0.05), fl(sales / (30000 + Civic.pickLocal(t, tag + 5, 30000)))))
  if g.filled then workers = Civic.staff(g, u) end
  return sales, tax, upkeep, score, closed, yr, workers, start
end
V.company = Civic.company

function Civic.commerce(t)
  local Countries = W.Countries()
  local c = Countries[t.country]; local n = t.class
  local base = t.ghost and t.peak or t.pop
  t.business = {}; t.tax = 0.0; t.turnover = 0.0; t.firms = 0; t.privateCost = 0
  local weight = 0
  for _, k in ipairs(SECTORS) do
    local cnt, w
    if k == 19 then cnt = min(96, 1 + fl(base / 1800) + Civic.pickLocal(t, 91, n) - 1); w = 1
    elseif k == 20 then cnt = n >= 2 and min(54, 1 + fl(base / 8500)) or 0; w = 3
    elseif k == 21 then cnt = (n >= 3 and V.year >= 1910) and min(15, 1 + fl(base / 110000)) or 0; w = 18
    else cnt = t.ghost and (t.was or 0) or max(t.now, t.before or 0); w = 14 end
    if cnt > 0 then
      local act = t.ghost and 0 or k == 13 and t.now or max(k == 19 and 1 or 0, cnt - fl(cnt * max(0, 100 - c.inc) / 260))
      t.business[k] = setmetatable({cnt, act, w, 0.0, 0.0, 0, 0}, BIZ_MT)
      weight = weight + w * cnt
    end
  end
  t.market = t.pop * (2630.0 + c.inc * 70 + t.now * 90 + Civic.pickLocal(t, 57, 850)) / max(1, weight)
  for _, k in ipairs(SECTORS) do
    local g = t.business[k]
    if g then
      for u = 1, g.open do
        if u % 16 == 0 then V.pause(4) end
        local sales, tax, cost = Civic.company(t, k, u)
        g.tax = g.tax + tax; g.sales = g.sales + sales; t.privateCost = t.privateCost + cost
      end
      t.firms = t.firms + g.open; t.tax = t.tax + g.tax; t.turnover = t.turnover + g.sales
    end
  end
  -- Add net delta from player-created new stalls/workshops (without double-counting acquired firms)
  if App.mods.business and App.mods.business.getNewFirmsCityDelta then
    local extraSales, extraTax = App.mods.business.getNewFirmsCityDelta(t.id, c.rate)
    t.turnover = t.turnover + extraSales
    t.tax = t.tax + extraTax
  end
end
V.commerce = Civic.commerce

function Civic.condition(t, k, u)
  if Civic.private(k) then
    local _, _, _, h, closed, _, _, start = Civic.company(t, k, u)
    return closed and (h == 0 and 6 or 5) or h >= 9 and 2 or h >= 5 and 3 or 4, h, closed, start
  end
  local g = t.services and t.services[k]
  if not g or u > g.open then
    local since = t.empty or (V.base - 10)
    local sc = V.decay(6, since)
    return sc == 0 and 6 or 5, sc, since, 6
  end
  local score = g.health
  if g.count > 1 then
    local age = min(1, (V.year + 1 - Civic.yearBuilt(t, k, u)) / 20)
    score = clamp(96 + (score - 96) * age + Civic.pickLocal(t, k * 1000 + u, 17) - 9, 4, 100)
  end
  local gr = clamp(round(score / 10), 1, 10)
  return (gr == 10 and Civic.yearBuilt(t, k, u) >= V.year - 7) and 1 or gr >= 8 and 2 or gr >= 5 and 3 or 4, gr
end
V.condition = Civic.condition

function Civic.resolve(t)
  local Countries = W.Countries()
  local c = Countries[t.country]; local pop = t.pop; local base = t.ghost and t.peak or pop
  t.style = Civic.pickLocal(t, 11, 5)
  t.birth = (t.empty or V.base) - 32 - Civic.pickLocal(t, 12, 36)
  t.support = clamp(48 + fl((c.inc - 85) / 2) + Civic.pickLocal(t, 14, 55) - 26 - (t.origin and 20 or 0), 1, 99)
  t.tenure = (t.empty or V.base) - min(Civic.pickLocal(t, 17, 15), (t.empty or V.base) - t.birth - 27)
  local svc, loads, biases = {}, {}, {}
  t.services = svc
  local raw = 0
  for k = 1, 23 do
    local cnt = Civic.private(k) and 0 or Civic.amount(t, k)
    if cnt > 0 then
      local ld = PRICES[k] * (60 + Civic.pickLocal(t, 350 + k, 80))
      raw = raw + ld * cnt
      local fav = K_FAV[t.style]
      local bias = (fav == k and 49 or 0) + Civic.pickLocal(t, 520 + k, 37) - 19
      loads[k], biases[k] = ld, bias
      svc[k] = setmetatable({cnt, cnt, 77 + Civic.pickLocal(t, 83 + k, 22), 0, 0, 0, 0, 0, 0, 0, 0}, SVC_MT)
    end
  end
  local need = 0.0
  for k = 1, 23 do
    local g = svc[k]
    if g then
      g.unit = max(80, fl(base * (335 + 2.15 * c.high) * loads[k] / max(1, raw) + loads[k] * 0.08))
      need = need + 1.0 * g.unit * g.count
    end
  end
  t.need = t.ghost and 0 or need
  t.spend, t.repairs, t.closed, t.waterUse, t.powerUse, t.trash = 0.0, 0.0, 0, 0, 0, 0
  if t.ghost then
    for _, g in pairs(svc) do g.open = 0; g.health = 0; t.closed = t.closed + g.count end
    t.cover, t.med, t.risk, t.doctors = 0, 0, 0, 0
    return
  end
  t.cover = min(100, fl(t.income * 100.0 / max(1, need)))
  for k = 1, 23 do
    local g = svc[k]
    if g then
      if t.cover < 80 and biases[k] < 5 and k ~= 13 and k ~= 6 and k ~= 14 then
        local cut = clamp((80 - t.cover - biases[k]) / 100, 0, 0.7)
        g.open = g.count - fl(g.count * cut)
      end
      t.closed = t.closed + g.count - g.open
      local baseCost = 1.0 * g.open * g.unit
      local frac = clamp(t.cover / 100.0 * (1 + biases[k] / 200.0), 0.15, 1.0)
      local paid = fl(baseCost * frac)
      local wear = 5.7 + Civic.pickLocal(t, 400 + k, 26) / 10
      g.health = clamp(g.health + 6 * (1.25 * frac - wear * (1 - frac)), 4, 100)
      g.cost = paid; g.repair = max(0, paid - fl(baseCost * 0.68))
      g.kw = fl(g.unit / 35) + 2; g.m3 = fl(g.unit / 145) + 1; g.kg = fl(g.unit / 24) + 5
      t.spend = t.spend + paid; t.repairs = t.repairs + g.repair
      t.powerUse = t.powerUse + g.kw * g.open; t.waterUse = t.waterUse + g.m3 * g.open; t.trash = t.trash + g.kg * g.open
    end
  end
  local function svcScore(k)
    local g = svc[k]; if not g or g.count == 0 then return 0 end
    return round(g.health * g.open / g.count)
  end
  t.power = svcScore(15)
  t.water = round(svcScore(16) * (0.38 + 0.0062 * t.power))
  t.sewer = round(svcScore(17) * (0.45 + 0.0055 * t.power))
  t.waste = svcScore(18)
  local trn = svc[2] and svcScore(2) or (t.class == 1 and 24 or 40)
  t.med = round(svcScore(3) * (0.4 + 0.006 * trn) * (0.6 + 0.004 * t.power))
  t.doctors = fl(t.med * (svc[3] and svc[3].count or 0) * 0.54)
  t.risk = clamp(round(100 - (t.water * 0.26 + t.sewer * 0.21 + t.waste * 0.2 + t.med * 0.26 + t.power * 0.07)), 1, 99)
  t.cases = fl(pop * t.risk / 1900)
end
V.resolve = Civic.resolve

-- Cuts and ruins close institutions for a while; the census remembers how many there really are
function Civic.setOpen(t, k, n)
  if t.open0 ~= t.services then t.open0, t.openN = t.services, {} end
  if t.openN[k] == nil then t.openN[k] = t.services[k].open end
  t.services[k].open = n
end
-- A building the town did not have before
function Civic.newService(t, k)
  if not t.services[k] then
    t.services[k] = setmetatable({1, 1, 92, 0, 0, 0, 0, 0, 0, 0, 0}, SVC_MT)
    t.services[k].built = 1
  end
  return t.services[k]
end
-- Radiators instead of stoves: depends on the year, the size of the town and how rich the country is
function V.modernTown(cid)
  local t = W.Cities()[cid or 0]
  if not t or t.ghost then return false end
  local inc = (W.Countries()[t.country] or {}).inc or 80
  local from = t.class >= 3 and 1925 or t.class == 2 and 1938 or 1968
  return V.year >= from + (inc < 50 and 22 or inc < 75 and 8 or 0)
end

function Civic.census(t)
  if t.openN and t.open0 == t.services then for k, n in pairs(t.openN) do t.services[k].open = n end; t.openN = {} end
  local Countries = W.Countries()
  local d = Civic.counts(); t.d = d
  if t.ghost then return end
  local c = Countries[t.country]; local p = t.pop
  local function pk(a, b) return Civic.pickLocal(t, 3020 + a, b) end
  local rg = (t.gradeCount or 0) > 0 and (t.gradeSum / t.gradeCount) or 6
  local prosp = clamp(0.52 * c.inc + 0.27 * t.cover + 1.6 * rg + 1.2 * t.now + pk(2, 15) - 20, 5, 100)
  d.pop = p; d.towns = 1
  d.kids = t.children or round(p * (140 + pk(3, 82) + prosp * 0.41) / 1000)
  d.old = t.seniors or round(p * (105 + pk(4, 85) + (t.class == 1 and 45 or 0) + 0.23 * (100 - prosp)) / 1000)
  d.adults = max(1, p - d.kids - d.old)
  d.outside = round(d.adults * (0.10 + pk(5, 8) / 100))
  local labor = max(1, d.adults - d.outside)
  local demand = 0
  for k = 1, 23 do
    local g = t.services[k] or t.business[k]
    if g then
      if Civic.private(k) then
        g.slots = g.open == 0 and 0 or max(g.open, round(g.sales / (k == 13 and 21500 or k == 19 and 55000 or 31000)))
      else
        g.slots = g.open == 0 and 0 or max(g.open, round(g.open * NORM[k] * (0.42 + 0.58 * g.health / 100) * min(1, (t.basePop or p) / 3500)))
      end
      demand = demand + g.slots
    end
  end
  local target = round(labor * (0.62 + 0.003 * prosp))
  local indep = max(0, target - demand)
  d.jobs = demand + indep
  -- Add net new jobs created by player's standalone stalls/workshops
  if App.mods.business and App.mods.business.getNewFirmsJobs then
    d.jobs = d.jobs + App.mods.business.getNewFirmsJobs(t.id)
  end
  d.work = min(d.jobs, labor)
  d.seek = max(0, labor - d.work)
  local slotsAcc, fillAcc = 0, 0
  for k = 1, 23 do
    local g = t.services[k] or t.business[k]
    if g then
      slotsAcc = slotsAcc + g.slots
      local upto = round(1.0 * slotsAcc * d.work / max(1, d.jobs))
      g.filled = upto - fillAcc; fillAcc = upto
      if Civic.private(k) then d.private = d.private + g.filled else d.public = d.public + g.filled end
    end
  end
  d.own = max(0, d.work - fillAcc)
  local unemp = d.seek / max(1, labor)
  local means = clamp(prosp - 35 * unemp, 0, 100)
  d.poor = round(p * clamp(0.52 - 0.0045 * means + unemp * 0.42, 0.04, 0.82))
  d.rich = min(p - d.poor, round(p * (0.015 + 0.00155 * means)))
  d.middle = max(0, p - d.rich - d.poor)
  d.pay = 1.0 * d.work * round(205 + means * 19 + pk(10, 160))
  d.road = clamp(round(rg), 1, 10)
  -- Pipes and carts set the ceiling; factory smoke, poverty and plain habit take their share
  d.clean = clamp(round(1 + 9 * (0.28 * t.water + 0.33 * t.sewer + 0.39 * t.waste) / 100
    - min(3, (t.now or 0) * 0.9) - (means < 40 and 1.5 or 0) - pk(21, 4) * 0.8), 1, 10)
  local polG = t.services[4]
  local pol = (polG and polG.open > 0) and ((polG.health / 100) * min(1, polG.filled * 400 / max(1, p))) or 0
  d.safe = clamp(round(3.4 + 3 * pol + means * 0.032 - 4.8 * unemp + pk(11, 17) * 0.1 - 0.9), 1, 10)
  d.crimes = fl(p * (11 - d.safe) * 0.003)
  d.doctors = t.doctors
  d.care = clamp(round(1 + 5.1 * t.med / 100 + 1.4 * min(1, d.doctors * 900 / max(1, p)) + 0.08 * rg), 1, 10)
  -- Mayor decrees, origin scars and world events sit on top of the census and survive any recount
  App.emit('city_mod', t, d)
  d.safeSum, d.careSum, d.cleanSum, d.roadsSum = d.safe * p, d.care * p, d.clean * p, rg * p
  d.births = fl(d.adults * (8 + means * 0.1 + d.care * 0.4) / 1000)
  d.deaths = min(p - 1, fl(p * (4 + (10 - d.care) * 0.8 + (10 - d.clean) * 0.4) / 1000))
end
V.census = Civic.census

-- Mean weekly wage calibrated to Life17 purchasing power ($22..$68/wk: food $14-$28/wk, rent $5-$15/wk, uni $95, car $320)
function Civic.meanWeeklyWage(t)
  if not t or t.ghost or not t.d or t.d.work <= 0 then return nil end
  return clamp(round((t.d.pay / t.d.work) / 34), 22, 68)
end

-- Dynamic City Economic Climate: 'boom' | 'stable' | 'stagnant' | 'decline' | 'ghost'
function Civic.econState(t)
  if not t or t.ghost or not t.d then
    return { id = 'ghost', tag = L('Заброшен','Abandoned'), mult = 0, ratio = 0,
      desc = L('Поселение опустело, предприятия закрыты.','Settlement stands abandoned.') }
  end
  local totLab = max(1, (t.d.work or 0) + (t.d.seek or 0))
  local unemp = (t.d.seek or 0) / totLab
  local struct = 22 + (t.cover or 72) * 0.22 + (1.0 - unemp) * 16 + min(10, (t.now or 0) * 3) + ((t.class or 1) >= 3 and 4 or 0)
  local cycle = (((V.seed or 1) + (t.id or 1) * 37 + fl((V.year or 1932) / 2) * 13) % 41) - 20
  local score = round(struct + cycle + (t.econMod or 0))
  if score >= 66 then
    return { id = 'boom', tag = L('На подъёме','Booming'), mult = 1.18, ratio = 1.0,
      desc = L('Процветание и подъём: цеха и конторы активно ищут людей (+18% к окладам).','Economic boom: plants and offices are actively hiring (+18% pay).') }
  elseif score >= 51 then
    return { id = 'stable', tag = L('Стабильно','Stable'), mult = 1.00, ratio = 0.80,
      desc = L('Спокойная жизнь: работа в городе есть, расценки обычные.','Steady local economy with normal wages and openings.') }
  elseif score >= 39 then
    return { id = 'stagnant', tag = L('Застой','Stagnant'), mult = 0.88, ratio = 0.45,
      desc = L('В экономике застой: свободных вакансий мало, оклады скромные (-12%).','Local stagnation: few open positions and modest pay (-12%).') }
  else
    return { id = 'decline', tag = L('В упадке','In decline'), mult = 0.75, ratio = 0.22,
      desc = L('Упадок и безработица: мест почти нет (-25% к оплате), жители ищут работу у соседей.','Economic decline: scarce jobs (-25% pay); locals look to neighboring towns.') }
  end
end

-- What life costs here against a middling town: a village feeds one cheaply, a capital takes its share of every plate
local LIVE, PAY, ROOM = { 0.72, 0.9, 1.1, 1.35, 1.7 }, { 0.92, 0.96, 1.1, 1.24, 1.4 }, { 0.75, 0.9, 1.15, 1.4, 1.75 }
local MOOD = { boom = 1.1, stable = 1, stagnant = 0.95, decline = 0.88 }
function Civic.living(t)
  if not t or t.ghost or not t.d then return 1 end
  return (LIVE[t.class or 1] or 1.7) * (MOOD[Civic.econState(t).id] or 1) * (0.95 + ((t.id or 1) * 29 + (V.seed or 1)) % 11 / 100)
end
function Civic.payLevel(t) return PAY[t and t.class or 1] or 1.4 end
function Civic.here() return Civic.living(W.city(V.hero)) end
-- a price of a small thing in the town where the hero stands
function Civic.at(n) return max(1, round(n * Civic.here())) end

function Civic.monthlyRoomRent(t)
  local w = Civic.meanWeeklyWage(t)
  if not w then return nil end
  local monthlyMean = w * 52 / 12
  return max(14, round(monthlyMean * App.cfg.rentShareOfWage * (ROOM[t.class or 1] or 1.75)))
end

function Civic.economy()
  local Cities, Countries, roads = W.Cities(), W.Countries(), W.Roads()
  for _, t in ipairs(Cities) do
    if not t.basePop then t.basePop = t.pop end
    t.pop = t.live or t.basePop
  end
  V.stage(7)
  for n, c in ipairs(Countries) do
    c.central = (V.seed + n) % 2 == 0; c.rate = 7 + roll(n, 917, 4); c.share = 14 + roll(n, 918, 12)
    c.tax, c.turnover, c.income, c.need, c.spend, c.repairs, c.closed = 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0
    local weights = 0.0
    for _, id in ipairs(c.ids) do
      V.pause(2)
      local t = Cities[id]
      t.ruin = t.empty and (V.year >= t.empty + 20) or false
      Civic.commerce(t)
      c.tax = c.tax + t.tax; c.turnover = c.turnover + t.turnover
      t.claim = t.ghost and 0 or (t.pop * (135.0 - min(40, t.class * 6)) + 12000)
      weights = weights + t.claim
    end
    local pool = fl(c.tax * (100.0 - c.share) / 100)
    local cum, paid = 0.0, 0.0
    for _, id in ipairs(c.ids) do
      local t = Cities[id]
      t.sent = c.central and t.tax or fl(1.0 * t.tax * c.share / 100)
      if c.central and weights > 0 then
        cum = cum + t.claim
        local tgt = cum == weights and pool or fl(pool * (cum / weights))
        t.grant = tgt - paid; paid = tgt
      else t.grant = 0 end
      t.income = t.tax - t.sent + t.grant
      c.income = c.income + t.income
    end
    c.reserve = c.tax - c.income
    c.roadNeed, c.roadPaid = 0, 0
  end
  for id, a in ipairs(roads) do
    local c = W.country(a[1]); local q = V.quality(id)
    local x, y = W.xy(a[1]); local u, v = W.xy(a[2])
    a.annual = q >= 5 and 0 or (1 + abs(x - u) + abs(y - v)) * K_KEEP[a[3] or 2]
    c.roadNeed = (c.roadNeed or 0) + a.annual
  end
  for _, a in ipairs(roads) do
    local c = W.country(a[1])
    a.paid = fl(a.annual * min(1, fl((c.reserve or 0) * 0.6) / max(1, c.roadNeed or 1)))
    c.roadPaid = (c.roadPaid or 0) + a.paid
  end
  for _, t in ipairs(Cities) do
    V.pause(3); Civic.resolve(t)
    local c = Countries[t.country]
    c.need = c.need + t.need; c.spend = c.spend + t.spend; c.repairs = c.repairs + t.repairs; c.closed = c.closed + t.closed
    t.gradeCount, t.gradeSum = 0, 0
  end
  V.stage(8)
  for id, a in ipairs(roads) do
    local u, v = W.city(a[1]), W.city(a[2])
    local gr = V.roadGrade(id)
    if u then u.gradeCount = u.gradeCount + 1; u.gradeSum = u.gradeSum + gr end
    if v and v ~= u then v.gradeCount = v.gradeCount + 1; v.gradeSum = v.gradeSum + gr end
  end
  V.world = Civic.counts()
  for _, c in ipairs(Countries) do c.d = Civic.counts() end
  for _, t in ipairs(Cities) do
    V.pause(2)
    Civic.census(t)
    Civic.addCounts(Countries[t.country].d, t.d)
  end
  for _, c in ipairs(Countries) do c.pop = c.d.pop; Civic.addCounts(V.world, c.d) end
end

-- Recount people and scores only (after loading module state, a decree or an event)
function Civic.refresh()
  if V.quiet then return end -- a save is being read: everything is counted once at the end
  local Cities, Countries = W.Cities(), W.Countries()
  V.world = Civic.counts()
  for _, c in ipairs(Countries) do c.d = Civic.counts() end
  for _, t in ipairs(Cities) do
    V.pause(1)
    Civic.census(t)
    Civic.addCounts(Countries[t.country].d, t.d)
  end
  for _, c in ipairs(Countries) do c.pop = c.d.pop; Civic.addCounts(V.world, c.d) end
end

function Civic.yearEnd()
  local Cities = W.Cities()
  for _, t in ipairs(Cities) do
    if not t.ghost and t.d then
      t.live = max(10, t.d.pop + t.d.births - t.d.deaths)
      t.pop = t.live
      for m, cell in ipairs(t.cells) do W.setP(cell, fl(t.pop / #t.cells) + (m <= t.pop % #t.cells and 1 or 0)) end
      if V.year >= W.airYear() and t.futureAir then t.air = true; t.futureAir = nil end
    end
  end
  W.upgradeRoadsYearly()
  Civic.economy()
end

V.Civic = Civic
App.reg('civic', { economy = Civic.economy, year_end = Civic.yearEnd })
