-- 18_town.lua: the plan of a town. Every building can be tapped; land is bought, cleared and built on;
-- the mayor repairs and builds; a factory grows over the neighbouring plots
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero, Items = V.World, V.Civic, V.Know, V.Hero, V.Items
local function T(v) return L(v[1], v[2]) end

local COLS, ROWS = 6, 6
local PER = COLS * ROWS
-- own[town][plot] = { k = firm|shop|store|lot|home|rent|m|clear, f = firm id, w = weeks of work left, b = what stands on a bought lot, s = municipal kind }
-- fix[town]["kind:number"] = day of the last repair
local Town = { own = {}, fix = {}, cid = nil, d = 1, sel = nil, mode = nil }
V.Town = Town
local cache = {}
local function now() return V.elapsed or 0 end
local function touch() cache = {}; V.dirty = true end
Town.touch = touch

-- short caption, what one can do there
local CAP = {
  [1]={'Школа','School'}, [2]={'ВУЗ','University'}, [3]={'Больница','Hospital'}, [4]={'Полиция','Police'}, [5]={'Автобус','Coaches'}, [6]={'Вокзал','Station'},
  [7]={'Депо','Depot'}, [8]={'Терминал','Freight'}, [9]={'Памятник','Landmark'}, [10]={'Почта','Post'}, [11]={'Пожарка','Fire st.'}, [12]={'Музей','Museum'},
  [13]={'Завод','Plant'}, [14]={'Аэродром','Airfield'}, [15]={'Станция','Power'}, [16]={'Вода','Water'}, [17]={'Очистные','Sewage'}, [18]={'Свалка','Waste'},
  [19]={'Магазин','Shop'}, [20]={'Контора','Office'}, [21]={'Рынок','Market'}, [22]={'Роддом','Maternity'}, [23]={'Приют','Care home'},
  hall={'Ратуша','Town Hall'}, bank={'Банк','Bank'}, flat={'Квартиры','Flats'}, bc={'Офисы','Offices'}, sq={'Сквер','Square'}, club={'Клуб','Club'}, park={'Парк','Park'}, church={'Собор','Church'},
}
-- what the mayor can build: kind, name, weekly income or upkeep, approval when finished, effect, first year
local MUN = {
  { 'park', {'Парк','Park'}, -4, 5, {'чистота +1','cleanliness +1'} },
  { 1, {'Школа','School'}, -6, 7, {'школа в городе','a school'} },
  { 3, {'Больница','Hospital'}, -8, 7, {'медицина +1','health care +1'} },
  { 4, {'Участок полиции','Police station'}, -6, 4, {'безопасность +1','safety +1'} },
  { 11, {'Пожарная часть','Fire station'}, -5, 5, {'безопасность +1','safety +1'} },
  { 'social', {'Социальное жильё','Social housing'}, -6, 0, {'бедные рады, богатые нет','the poor are glad, the rich are not'} },
  { 'homes', {'Жилые дома','Housing'}, 24, 5, {'казне +$24 в неделю','treasury +$24 a week'} },
  { 21, {'Рынок','Market hall'}, 18, 4, {'казне +$18 в неделю','treasury +$18 a week'} },
  { 16, {'Водокачка','Water works'}, -6, 5, {'чистота +1','cleanliness +1'} },
  { 17, {'Очистные','Sewage works'}, -6, 4, {'чистота +1','cleanliness +1'} },
  { 18, {'Свалка','Landfill'}, -3, 0, {'чистота +1','cleanliness +1'} },
  { 15, {'Электростанция','Power station'}, -8, 5, {'свет и станки','light and machines'}, 1885 },
  { 22, {'Роддом','Maternity home'}, -5, 6, {'медицина +1','health care +1'} },
  { 23, {'Приют','Care home'}, -4, 5, {'забота о слабых','care for the weak'} },
  { 10, {'Почта','Post office'}, -3, 3, {'почта в городе','a post office'} },
  { 12, {'Музей','Museum'}, -4, 4, {'есть куда сходить','a place to go'} },
  { 2, {'Университет','University'}, -10, 8, {'свой вуз в городе','a university'} },
  { 'flat', {'Многоквартирный дом','Block of flats'}, 30, 6, {'казне +$30 в неделю','treasury +$30 a week'} },
  { 'bc', {'Бизнес-центр','Business centre'}, 40, 2, {'казне +$40 в неделю, конторы и биржа','treasury +$40 a week, offices and an exchange'}, 1925 },
  { 13, {'Завод','Plant'}, 34, 1, {'казне +$34 в неделю, и дым','treasury +$34 a week, and smoke'} },
  { 'sq', {'Сквер','Square'}, -2, 3, {'скамейки и воробьи','benches and sparrows'} },
  { 9, {'Памятник','Monument'}, -1, 2, {'голуби уже ждут','the pigeons are waiting'} },
}
Town.MUN = MUN
local MKEY = {}
for _, m in ipairs(MUN) do MKEY[tostring(m[1])] = m end
Town.MKEY = MKEY
local LAND = { free = {'Пустырь','Waste ground'}, wood = {'Роща','Grove'}, field = {'Огороды','Allotments'}, ruin = {'Развалины','Ruins'}, bld = {'Здание','Building'}, house = {'Жилой дом','Dwelling house'} }

function Town.districts(t) return t.ghost and 1 or clamp(t.class or 1, 1, 4) end
Town.LAND = LAND
local function rec(cid) local r = Town.own[cid]; if not r then r = {}; Town.own[cid] = r end; return r end
local function near8(i)
  local out, z = {}, i - 1
  local base, c, r = fl(z / PER) * PER, z % PER % COLS, fl(z % PER / COLS)
  for dy = -1, 1 do for dx = -1, 1 do
    local a, b = c + dx, r + dy
    if (dx ~= 0 or dy ~= 0) and a >= 0 and a < COLS and b >= 0 and b < ROWS then out[#out + 1] = base + b * COLS + a + 1 end
  end end
  return out
end

-- What stands on the plots. Buildings keep their places from year to year: first ones are placed first
function Town.plan(cid)
  local c = cache[cid]
  local ruined = V.Past and fl(V.Past.ruinLevel(cid) / 10) * 10 or 0
  if c and c.y == V.year and c.z == ruined then return c end
  local t = W.Cities()[cid]
  local n = Town.districts(t) * PER
  c = { y = V.year, n = n, z = ruined, shown = {}, at = {} }
  cache[cid] = c
  local own = rec(cid)
  local gone = V.Works and V.Works.gone[cid] or {}
  local function put(o, first, key)
    local lim = first and PER or n
    local s = roll(cid * 131 + key, 811, lim)
    for j = 0, lim - 1 do
      local i = (s + j * 7 - 1) % lim + 1
      if lim % 7 == 0 then i = (s + j - 1) % lim + 1 end
      if not c[i] and not own[i] then c[i] = o; if o.k then c.at[o.k .. ':' .. o.u] = i end; return i end
    end
  end
  if not t.ghost then
    put({ t = 'hall' }, true, 1); if not gone['church:1'] then put({ t = 'church' }, true, 2) end
    if t.class >= 2 then put({ t = 'bank' }, true, 3); if not gone['park:1'] then put({ t = 'park' }, true, 4) end; put({ t = 'club' }, true, 5) end
  end
  local cap = fl(n * (t.class == 1 and 0.42 or 0.5))
  local placed = 0
  -- the mayor's own buildings count as open ones too, but stand on plots of their own
  local left = {}
  for k = 1, 23 do local g = t.services and t.services[k] or t.business and t.business[k]; if g then left[k] = g.open - (V.Works and not Civic.private(k) and select(2, V.Works.gains(cid, k)) or 0) end end
  for u = 1, 24 do
    for k = 1, 23 do
      local g = t.services and t.services[k] or t.business and t.business[k]
      local lim = k == 19 and 24 or k == 20 and 12 or 5
      if g and not g.built and u <= g.count and u <= lim and (u == 1 or placed < cap) then
        local mine = false
        local st = gone[k .. ':' .. u]
        local open = not st and left[k] > 0
        if open then left[k] = left[k] - 1 end
        for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if f.cid == cid and f.acqK == k and f.acqU == u then mine = true end end
        if not mine and (u == 1 and k <= 12 or roll(cid * 17 + k * 100 + u, 816, 100) > ruined * 0.7) then
          c.shown[k] = (c.shown[k] or 0) + 1
          if st ~= 'x' then put({ t = 'obj', k = k, u = u, open = open }, u == 1 and k ~= 13, k * 100 + u) end
          placed = placed + 1
        end
      end
    end
  end
  local poor = t.d and t.d.poor and t.d.pop and t.d.poor / max(1, t.d.pop) or 0.3
  local up = {}; for d = 1, n / PER do up[d] = V.Ward and V.Ward.shift(cid, d) or 0 end
  for i = 1, n do
    if not c[i] then
      local q = roll(cid * 977 + i, 812, 100)
      local h = t.class == 1 and 46 or 62
      if t.ghost then c[i] = { t = q < 50 and 'ruin' or 'wood' }
      elseif ruined > 0 and roll(cid * 29 + i, 817, 100) <= ruined * 0.8 then c[i] = { t = 'ruin' }
      elseif q <= h then c[i] = { t = 'house', c = clamp(10 - roll(cid * 13 + i, 813, 6) - round(poor * 4) + roll(cid + i * 3, 814, 3) + up[fl((i - 1) / PER) + 1], 1, 10) }
      elseif q <= h + 12 then c[i] = { t = 'wood' }
      elseif q <= h + 24 then c[i] = { t = 'free' }
      elseif q <= h + 34 then c[i] = { t = 'field' }
      else c[i] = { t = 'ruin' } end
    end
  end
  for i, o in pairs(own) do if i <= n then c[i] = o.k == 'alt' and { t = o.tt, c = o.cc } or { t = 'own', o = o } end end
  return c
end

-- The plot where a bought business has always stood
local function spot(cid, f)
  if (f.acqK or 0) <= 0 then return nil end
  local own, k, at = rec(cid), f.acqK, nil
  for i, o in pairs(own) do if o.f == f.id then if o.k ~= 'firm' then return nil end; at = i end end
  local was = at and own[at]
  if at then own[at] = nil end
  f.acqK = 0; cache[cid] = nil
  local plan = Town.plan(cid)
  f.acqK = k; if at then own[at] = was end
  cache[cid] = nil
  for i = 1, plan.n do local o = plan[i]; if o.t == 'obj' and o.k == k and o.u == f.acqU then return i, at end end
end

-- Firms and the hero's house take plots of their own the first time somebody looks for them
function Town.settle(cid)
  local own, alive = rec(cid), {}
  local t = W.Cities()[cid]
  if not t or t.ghost then return end
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do
    if f.cid == cid and not f.at and (f.acqK or 0) > 0 then
      f.at = true
      local i, old = spot(cid, f)
      if i and i ~= old then if old then own[old] = nil end; own[i] = { k = 'firm', f = f.id }; touch() end
    end
  end
  local plan = Town.plan(cid)
  local changed = false
  local function take(list, o)
    for _, want in ipairs({ 'free', 'field', 'wood', 'ruin', 'house' }) do
      for _, i in ipairs(list) do
        if plan[i] and plan[i].t == want and not own[i] then own[i] = o; changed = true; plan[i] = { t = 'own', o = o }; return i end
      end
    end
  end
  local all
  local function any()
    if not all then all = {}; local s = roll(cid, 815, plan.n); for j = 0, plan.n - 1 do all[j + 1] = (s + j * 5 - 1) % plan.n + 1 end end
    return all
  end
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do
    if f.cid == cid then
      alive[f.id] = true
      local at, shops = nil, 0
      for i, o in pairs(own) do if o.f == f.id then if o.k == 'firm' then at = i elseif o.k == 'shop' and not o.w then shops = shops + 1 end end end
      local q = not at and V.Block.want; if q and q[1] == cid and own[q[2]] and own[q[2]].k == 'lot' and not own[q[2]].b then at = q[2]; own[at] = { k = 'firm', f = f.id }; V.Block.want = nil; changed = true end
      if not at then at = take(any(), { k = 'firm', f = f.id }) end
      -- older saves: every workshop already open gets its building
      if at and not V.Biz.retail(f) and not f.illegal then
        while shops < (f.ext or f.level or 1) - (f.ext and 0 or 1) do
          local list = near8(at)
          for i, o in pairs(own) do if o.f == f.id and o.k == 'shop' then for _, j in ipairs(near8(i)) do list[#list + 1] = j end end end
          if not (take(list, { k = 'shop', f = f.id }) or take(any(), { k = 'shop', f = f.id })) then break end
          shops = shops + 1
        end
      end
    end
  end
  local homes, want = 0, #Items.props(cid)
  for i, o in pairs(own) do
    if o.f and not alive[o.f] then own[i] = nil; changed = true
    elseif o.k == 'home' and not o.w then
      if homes < want then homes = homes + 1 else own[i] = nil; changed = true end
    end
  end
  while homes < want and take(any(), { k = 'home' }) do homes = homes + 1 end
  if changed then touch() end
end

-- ---------------------------------------------------------------- condition and repair
-- Closed and pulled-down neighbours do not count when the town census numbers its open buildings
function Town.rank(cid, k, u)
  local n = u
  for key, v in pairs(V.Works and V.Works.gone[cid] or {}) do local a, b = key:match('^(%d+):(%d+)$'); if v and tonumber(a) == k and tonumber(b) < u then n = n - 1 end end
  return n
end
function Town.grade(cid, k, u)
  local t = W.Cities()[cid]
  local shut = V.Works and V.Works.gone[cid] and V.Works.gone[cid][k .. ':' .. u]
  if shut then return max(1, 7 - roll(cid * 7 + k * 31 + u, 821, 3) - fl((now() - (tonumber(shut) or 0)) / 130)), V.year end
  local own = u
  if not Civic.private(k) then u = Town.rank(cid, k, u) end
  local _, g, closed = Civic.condition(t, k, u)
  g = g or 5
  if not closed and not Civic.private(k) and not t.ghost then
    -- every public building has a flaw of its own, and a cut budget shows on the walls
    g = g - roll(cid * 7 + k * 31 + u, 821, 4) + 1
    if V.Mayor then for _, ln in ipairs(V.Mayor.LINES) do for _, q in ipairs(ln[4] or {}) do if q == k then g = g - fl(max(0, 100 - V.Mayor.level(cid, ln[1])) / 40) end end end end
    -- a poor district is looked after worse
    local i = V.Ward and Town.plan(cid).at[k .. ':' .. own]
    if i then g = g + round(V.Ward.shift(cid, V.Ward.of(i)) * 0.7) end
    g = clamp(g, 1, 10)
  end
  local day = Town.fix[cid] and Town.fix[cid][k .. ':' .. u]
  if day and not closed then g = min(10, g + max(0, 4 - fl((now() - day) / 180))) end
  return g, closed
end
local function word(g)
  return g >= 9 and L('отличное','excellent') or g >= 7 and L('хорошее','good') or g >= 5 and L('среднее','fair') or g >= 3 and L('плохое','poor') or L('аварийное','dangerous')
end
Town.word = word
local function mayorOf(cid) return V.Politics and V.Politics.mayorCid == cid end
function Town.fixCost(cid, k, g) return 8 + round((10 - g) * V.Works.wage(cid) * ((k == 2 or k == 3 or k >= 14) and 0.8 or 0.5)) end
function Town.repair(cid, k, u)
  local Pol = V.Politics
  local g, closed = Town.grade(cid, k, u)
  if not mayorOf(cid) or closed or g >= 9 then return false, L('Ремонт не нужен.', 'No repair needed.') end
  local cost = Town.fixCost(cid, k, g)
  local _, treas = Pol.ensureCityGov(cid)
  if treas < cost then return false, L('В казне ', 'The treasury has ') .. V.dollars(treas) .. '.' end
  return App.tx(function()
    Pol.treasury[cid] = treas - cost
    Town.fix[cid] = Town.fix[cid] or {}; Town.fix[cid][k .. ':' .. u] = now()
    Pol.changeApproval(cid, 2)
    Civic.refresh(); touch()
    V.log(L('Мэрия','Mayor'), Civic.placeName(k) .. L(': ремонт сделан, -$', ': repaired, -$') .. cost .. L(' казны.', ' of the treasury.'))
    return true
  end)
end

function Town.revenue(cid)
  local n = 0
  for _, o in pairs(Town.own[cid] or {}) do if o.k == 'm' and not o.w then n = n + MKEY[o.s][3] end end
  return n
end
function Town.store(f)
  for _, o in pairs(Town.own[f.cid] or {}) do if o.k == 'store' and o.f == f.id and not o.w then return true end end
  return false
end

-- ---------------------------------------------------------------- land and building
local function worth(cid) return Items.homePrice(W.Cities()[cid]) or 400 end
function Town.landPrice(cid, i)
  local o = Town.plan(cid)[i]
  local s = ({ free = 0.045, field = 0.06, wood = 0.05, ruin = 0.035 })[o.t] or o.t == 'house' and 0.16 + 0.04 * (o.c or 5)
  -- a rich district costs more than a poor one
  return s and max(8, round(worth(cid) * s * V.Ward.land(cid, i)))
end
local firmNear
function Town.firmNear(cid, i)
  local own = Town.own[cid] or {}
  for _, j in ipairs(near8(i)) do
    local o = own[j]
    if o and o.f and (o.k == 'firm' or o.k == 'shop' or o.k == 'store') then
      for n, f in ipairs(V.Biz.firms) do if f.id == o.f and not V.Biz.retail(f) and not f.illegal and f.cond > 0 then return f, n end end
    end
  end
end
firmNear = Town.firmNear
function Town.buyLand(cid, i)
  local p, o = V.person, Town.plan(cid)[i]
  local price = Town.landPrice(cid, i)
  if not price then return false, L('Этот участок не продаётся.', 'This plot is not for sale.') end
  if p.cash < price then return false, L('Не хватает ', 'You are short of ') .. V.dollars(price - p.cash) .. '.' end
  return App.tx(function()
    p.cash = p.cash - price
    rec(cid)[i] = { k = 'lot', b = o.t ~= 'free' and o.t or nil, c = price }
    touch()
    V.log(L('Земля','Land'), L('Куплен участок в г. ', 'Bought a plot in ') .. W.title(W.Cities()[cid]) .. ', ' .. V.dollars(price) .. '.')
    return true
  end)
end
-- off = the chosen contractor; without one the middle offer is taken
local function go(job, off) return V.Works.start(job, off or V.Works.offers(job)[2]) end
function Town.clearLand(cid, i, off)
  local o = rec(cid)[i]
  if not o or o.w or o.k == 'lot' and not o.b or not ({ lot = 1, rent = 1, home = 1, store = 1, shop = 1, block = 1 })[o.k] then return false end
  return go(V.Works.plan(cid, i, 'raze', nil, 'me'), off)
end
-- what: shop, store, home, rent
function Town.buildCost(cid, what, f)
  if what == 'shop' then return V.Biz.upgradeCost(f) elseif what == 'store' then return 220
  elseif what:sub(1, 2) == 'g:' then return V.Block.price(cid, what)
  elseif what == 'home' then return round(worth(cid) * 0.75) else return round(worth(cid) * 0.95) end
end
function Town.shopsPlanned(f)
  local n = 0
  for _, o in pairs(Town.own[f.cid] or {}) do if o.k == 'shop' and o.f == f.id and o.w then n = n + 1 end end
  return n
end
function Town.canBuild(cid, i, what)
  local o = rec(cid)[i]
  if not o or o.k ~= 'lot' then return false end
  if o.b then return false, L('Сначала расчистите участок.', 'Clear the plot first.') end
  local f = (what == 'shop' or what == 'store') and firmNear(cid, i)
  if (what == 'shop' or what == 'store') and not f then return false, L('Рядом нет вашего завода.', 'Your plant is not next to this plot.') end
  if what == 'shop' and V.Plant.total(f) + Town.shopsPlanned(f) + (f.b and 1 or 0) >= V.Plant.limit(f) then return false, L('Больше помещений завод не потянет.', 'The plant cannot take more rooms.') end
  return true
end
function Town.build(cid, i, what, off)
  local ok, m = Town.canBuild(cid, i, what)
  if not ok then return false, m end
  return go(V.Works.plan(cid, i, 'build', what, 'me'), off)
end
function Town.sellLot(cid, i)
  local o = rec(cid)[i]
  if not o or o.w or (o.k ~= 'lot' and o.k ~= 'rent' and o.k ~= 'block') then return false end
  return App.tx(function()
    local got = fl((o.c or 20) * 0.75)
    V.person.cash = V.person.cash + got
    rec(cid)[i] = (o.k == 'rent' or o.k == 'block') and nil or (not o.b and { k = 'clear' } or nil)
    touch()
    V.err = L('Продано за ', 'Sold for ') .. V.dollars(got) .. '.'
    return true
  end)
end
function Town.canCity(cid, i)
  local o = Town.plan(cid)[i]
  if not mayorOf(cid) or not (LAND[o.t] or o.t == 'own' and o.o.k == 'clear') then return false end
  if o.t == 'house' and (o.c or 5) > 2 then return false, L('Здесь крепкий дом. Сначала его надо снести.', 'A sound house stands here. Pull it down first.') end
  return true
end
function Town.cityBuild(cid, i, key, off)
  local ok, m = Town.canCity(cid, i)
  if not ok or not MKEY[key] then return false, m end
  return go(V.Works.plan(cid, i, 'build', key, 'city'), off)
end
-- The town finds a plot by itself: waste ground first, shacks last
function Town.site(cid)
  Town.settle(cid)
  local plan = Town.plan(cid)
  for _, want in ipairs({ 'clear', 'free', 'ruin', 'field', 'wood', 'house' }) do
    for i = 1, plan.n do
      local o = plan[i]
      if o.t == want and (want ~= 'house' or (o.c or 5) <= 2) or want == 'clear' and o.t == 'own' and o.o.k == 'clear' then return i end
    end
  end
end
function Town.autoBuild(cid, key, off)
  local i = Town.site(cid)
  if not i then return false, L('Свободной земли в городе не осталось.', 'There is no free land left in the town.') end
  return Town.cityBuild(cid, i, key, off)
end
-- The list of what the town can build, for two screens
function Town.menu(cid, y, per, at)
  local list = {}
  for _, m in ipairs(MUN) do if not m[6] or V.year >= m[6] then list[#list + 1] = m end end
  local a, b = V.pager(at, #list, per)
  return list, a, b
end
function Town.ownName(o)
  if o.k == 'm' then return o.mn and V.Alive.monument(o.mn) or T(MKEY[o.s][2]) end
  if o.k == 'block' or o.k:sub(1, 2) == 'g:' then return V.Block.name(o) end
  local N = { firm = {'Ваше дело','Your business'}, shop = {'Ваш цех','Your workshop'}, store = {'Склад завода','Plant warehouse'}, home = {'Ваш дом','Your house'}, rent = {'Доходный дом','Tenement'}, lot = {'Ваш участок','Your plot'}, clear = {'Пустырь','Waste ground'}, raze = {'Снос','Demolition'} }
  return T(N[o.k] or N.clear)
end

local function week(p, led)
  local after = {}
  for cid, own in pairs(Town.own) do
    local t = W.Cities()[cid]
    for i, o in pairs(own) do
      if o.w then
        if V.Works.tick(cid, o, led) then
          o.w, o.mw, o.ct, o.cw, o.st = nil, nil, nil, nil, nil; cache = {}
          local name = Town.ownName(o)
          if o.k == 'raze' then after[#after + 1] = function() V.Works.cleared(cid, i, o) end
          elseif o.k == 'shop' then
            for _, f in ipairs(V.Biz.firms) do
              if f.id == o.f then
                local prod = V.Biz.nextWorkshopProduct(f)
                V.Plant.rooms(f); f.ext = (f.ext or 0) + 1; V.Plant.grow(f); f.cond = min(10, (f.cond or 8) + 1)
                name = L('цех №', 'workshop #') .. f.level .. (f.level <= 3 and ' (' .. prod .. ')' or '') .. L('. Нужны рабочие', '. It needs workers')
                f.lastEvent = L('Открыт ', 'Opened ') .. name .. '.'
              end
            end
          elseif o.k:sub(1, 2) == 'g:' then V.Block.made(o)
          elseif o.k == 'home' then
            local rent = Civic.monthlyRoomRent(t) or 40
            Items.addProp(cid, { cond = 10, upkeep = max(4, round(rent * 0.18)), tenant = false, rentRate = rent, tp = 4, f = 1 })
          elseif o.k == 'm' then
            if o.mv then after[#after + 1] = function() V.Works.moved(cid, o) end
            elseif o.s == 'social' then local a, b = V.Works.social(cid, i); V.Politics.changeApproval(cid, a - b); name = name .. L('. Бедные +', '. The poor +') .. a .. L('%, состоятельные -', '%, the well-off -') .. b .. '%'
            elseif not o.ci then V.Politics.changeApproval(cid, MKEY[o.s][4]) end
            local s = tonumber(o.s)
            if s == 1 and t.services and not t.services[1] then name = name .. L('. Откроется с нового года', '. It opens with the new year') end
            Civic.refresh()
          end
          if not o.ci or cid == W.S(V.hero) then V.log(L('Стройка','Building'), L('Готово: ', 'Finished: ') .. name .. '.') end
          if led and not o.ci and not led.stopReason then led.stopReason = L('Стройка закончена: ', 'Building finished: ') .. name .. '.' end
        end
      elseif o.k == 'rent' and not o.g and t and not t.ghost then
        local n = round((Items.weeklyRoomRent(t) or 6) * 1.5)
        p.cash = p.cash + n
        if led then led.earned = (led.earned or 0) + n end
      end
    end
  end
  for _, fn in ipairs(after) do fn() end
  if #after > 0 then touch(); Civic.refresh() end
end

Town.week = week

-- ---------------------------------------------------------------- drawing
-- The picture itself is in 18b_townart.lua; here are only the labels over it
local function labels(cid, plan, d)
  local art, seen = V.TownArt, {}
  local ads, biz = {}, nil
  if cid == W.S(V.hero) and V.Owner then ads, biz = V.Owner.notice(cid) end
  for n = 1, PER do
    local o = plan[(d - 1) * PER + n]
    if o.t == 'own' then
      local q = o.o
      local s = tonumber(q.s) or q.s
      local cap = q.w and (q.k == 'raze' and L('снос ', 'razing ') or L('стройка ', 'works ')) .. q.w or q.k == 'm' and T(CAP[s] or {'Дома','Homes'})
        or ({ lot = L('участок','plot'), firm = L('дело','firm'), shop = L('цех','shop'), store = L('склад','store'), rent = L('доход','rent'), block = L('моё','mine'), home = L('мой дом','home') })[q.k]
      if cap then art.label(n, cap, q.k ~= 'm' and q.k ~= 'clear') end
    else
      local k = o.t == 'obj' and o.k or o.t
      if ads[(d - 1) * PER + n] then art.label(n, L('продажа','for sale'), true) elseif art.named(o, not seen[k]) then seen[k] = true; art.label(n, T(CAP[k])) end
    end
  end
end

-- What can be done with the chosen plot: title, text, buttons { label, action }
local function describe(cid, i, here)
  local t, o = W.Cities()[cid], Town.plan(cid)[i]
  local p, mayor = V.person, mayorOf(cid)
  local acts = {}
  local function add(label, fn) if #acts < 4 then acts[#acts + 1] = { label, fn } end end
  local function try(fn) return function() local ok, m = fn(); if m or not ok then V.err = V.err or not ok and (m or L('Сейчас нельзя.', 'Not now.')) or nil end end end
  local function rest(mins, cash, fx)
    return function()
      if p.cash < cash then V.err = L('Нужно ', 'You need ') .. V.dollars(cash) .. '.'; return end
      if not V.Week.spend(mins) then return end
      App.tx(function() p.cash = p.cash - cash; V.err = fx() end)
    end
  end
  local function calm(n, m) p.stress = max(0, (p.stress or 0) - n); p.mood = min(100, (p.mood or 60) + m) end
  local function cityBuild()
    if mayor then add(L('Построить от города','Build for the town'), function() Town.mode = 'city'; V.page = 1 end) end
  end
  local function orders() if mayor then add(L('Решить судьбу','Decide its fate'), V.go('orders')) end end
  local function see(q) add(q.town and L('К мэру о покупке','Ask the mayor to sell') or L('К хозяину','See the owner'), function() V.Owner.go(cid, i) end) end
  local function tender(a, key) return function() V.Works.tender(V.Works.plan(cid, i, a, key, 'me')) end end
  local function about(a, key) return ' · ' .. L('около ','about ') .. V.dollars(V.Works.usual(cid, V.Works.plan(cid, i, a, key, 'me'))) end
  if o.t == 'obj' then
    local g, closed = Town.grade(cid, o.k, o.u)
    local name = o.k == 19 and select(2, Civic.shopProfile(t, o.u)) or o.k >= 15 and o.k <= 18 and Civic.utility(t, o.k) or o.k == 13 and (Civic.placeName(13):gsub('ы$', '') .. ': ' .. (t.items[o.u] and W.product(t, o.u) or '')) or Civic.placeName(o.k)
    local text = L('Построено в ', 'Built in ') .. Civic.yearBuilt(t, o.k, o.u) .. L(', состояние ', ', condition ') .. word(g) .. ', ' .. g .. '/10. '
    if not o.open then text = text .. L('Закрыто.', 'Closed.')
    else
      local grp = t.services and t.services[o.k] or t.business and t.business[o.k]
      local n = Civic.staff(grp, Civic.private(o.k) and o.u or Town.rank(cid, o.k, o.u))
      if (n or 0) > 0 then text = text .. L('Работают ', 'Staff ') .. n .. L(' чел. ', '. ') end
      if Civic.private(o.k) then local s, tax = Civic.company(t, o.k, o.u); text = text .. L('Оборот ', 'Turnover ') .. V.dollars(round(s)) .. L(' в год, налог ', ' a year, tax ') .. V.dollars(round(tax)) .. '.' end
    end
    if here and o.open then
      local k = o.k
      if k == 1 or k == 2 then add(L('Учиться','Study'), function() V.open('edu_law', 1) end)
      elseif k == 3 or k == 22 then add(L('К врачу','See a doctor'), V.go('clinic'))
      elseif k == 5 or k == 6 or k == 14 then add(L('Билеты','Tickets'), function() V.open('transit', 1) end)
      elseif k == 19 or k == 21 then add(L('Войти','Go in'), V.go('shop'))
      elseif k == 13 then add(L('Работа здесь','Jobs here'), function() V.open('jobs', 1) end)
      elseif k == 20 then add(L('Вакансии','Vacancies'), function() V.open('jobs', 2) end)
      elseif k == 9 then add(L('Осмотреть · 30 мин','Have a look · 30 min'), rest(30, 0, function() calm(5, 5); return L('Постояли, прочли табличку. Нервы -5.', 'You stood and read the plaque. Stress -5.') end))
      elseif k == 12 then add(L('Зайти · 1 ч, $1','Visit · 1 h, $1'), rest(60, 1, function() calm(8, 8); if p.museumDay ~= now() then p.museumDay = now(); Hero.gainCraft(p, 13, 1) end; return L('Тихие залы. Нервы -8, знания +1.', 'Quiet halls. Stress -8, knowledge +1.') end)) end
    end
    local q = V.Owner.of(cid, i)
    if q then text = text .. (q.town and L(' Здание города, говорить с мэром.', ' Town property: talk to the mayor.') or L(' Хозяин: ', ' Owner: ') .. q.name .. (V.Owner.sells(q) and L(', продаёт.', ', sells.') or '.')); if here then see(q) end end
    if V.Works.can(cid, i) then orders() end
    return name, text, acts
  elseif o.t == 'own' then
    local q = o.o
    local name = Town.ownName(q)
    if q.w then
      local mine = q.py ~= 'c'
      if q.st then
        if mine or mayor then add(L('Нанять других','Hire somebody else'), function() V.Works.tender(V.Works.plan(cid, i, 'go', nil, mine and 'me' or 'city')) end) end
        return name, L('Подрядчик исчез с авансом, работа стоит.', 'The contractor vanished with the advance, the work has stopped.'), acts
      end
      if q.cw then
        add(L('Отправить ещё одного','Send one more'), try(function() return V.Works.crew(cid, i, 1) end))
        if q.cw.n > 0 then add(L('Вернуть одного в цех','Recall one'), try(function() return V.Works.crew(cid, i, -1) end)) end
        return name, L('Работают свои, человек: ', 'Your own people at work: ') .. q.cw.n .. (q.cw.n > 0 and L('. Осталось недель: ', '. Weeks left: ') .. q.w or L('. Работа стоит', '. The work has stopped')) .. '.', acts
      end
      return name, (q.ct and q.ct.n .. L(', людей ', ', people ') .. q.ct.p .. '. ' or '') .. L('Осталось недель: ', 'Weeks left: ') .. q.w .. '.' .. (q.ct and q.ct.r > 0 and L(' Ещё заплатить ', ' Still to pay ') .. V.dollars(q.ct.r) .. '.' or '') .. (q.ct and q.ct.w and L(' Работа стоит: нет денег.', ' Stopped: no money.') or '') .. (q.mv and L(' Потом снесут старое здание.', ' Then the old building goes.') or ''), acts
    end
    if q.k == 'm' then
      if q.s == 'bc' and here then add(L('Биржа','The exchange'), function() V.open('stock', 1) end); add(L('Вакансии','Vacancies'), function() V.open('jobs', 2) end) end
      if (q.s == 'park' or q.s == 'sq') and here then add(L('Погулять · 1 ч','Take a walk · 1 h'), rest(60, 0, function() calm(10, 6); return L('Час без спешки. Нервы -10.', 'An hour without hurry. Stress -10.') end)) end
      orders(); local w = V.Owner.of(cid, i); if here and w then see(w) end
      return name, (q.mn and L('Бронза, цветы и голубь на голове.', 'Bronze, flowers and a pigeon on the head.') or L('Построено городом: ', 'Built by the town: ') .. T(MKEY[q.s][5]) .. '.'), acts
    elseif q.k == 'firm' or q.k == 'shop' or q.k == 'store' then
      local f, n
      for j, e in ipairs(V.Biz.firms) do if e.id == q.f then f, n = e, j end end
      if not f then return name, '', acts end
      add(L('Управлять делом','Run the business'), function() V.Biz.selIdx = n; V.open('business', 1) end)
      if V.Plant.has(f) and q.k == 'firm' then add(L('Здание','The building'), function() V.Plant.open(f) end) end
      local grow = not V.Biz.retail(f) and not f.illegal
      if q.k == 'firm' and here then add(L('Закрыть под снос','Close and clear'), function()
        V.confirm(L('Закрыть дело под снос?', 'Close it to pull it down?'), f.name .. L(': вы получите ', ': you will get ') .. V.dollars(V.Biz.liquidationValue(f)) .. L(' за кассу, товар и станки. Здание останется вам под снос, дело не вернуть.', ' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'), try(function() return V.Power.shut(cid, i) end), L('Закрыть','Close'))
      end) end
      if q.k ~= 'firm' and here then add(L('Снести','Pull down') .. about('raze'), tender('raze')) end
      return q.k == 'firm' and f.name or name, L('Касса ', 'Cash ') .. V.dollars(f.cash) .. L(', цехов ', ', workshops ') .. (f.level or 1) .. L(', станки ', ', gear ') .. f.cond .. '/10. '
        .. (not grow and L('Отделы добавляют в самом здании.', 'Departments are added inside the building.') or V.Plant.total(f) >= V.Plant.limit(f) and L('Завод построен целиком.', 'The plant is complete.')
        or L('Цех можно пристроить к зданию или поставить на соседнем участке.', 'A workshop can be added to the building or put on a neighbouring plot.')), acts
    elseif q.k == 'home' then
      local mine = V.Works.homeAt(cid, i)
      if not mine then return name, '', acts end
      if here then add(L('Управлять','Manage'), function() V.estate = mine; V.screen = 'estate' end); add(L('Комнаты','Rooms'), function() V.estate = mine; V.screen = 'home_up' end); add(L('Этажи','Floors'), function() V.Block.open(cid, i) end); add(L('Снести','Pull down') .. about('raze'), tender('raze')) end
      return V.Market.homeName(mine), L('Состояние ', 'Condition ') .. mine.cond .. '/10. ' .. (mine.tenant and L('Сдано жильцам.', 'Let to tenants.') or ''), acts
    elseif q.k == 'rent' or q.k == 'block' then
      if here then add(L('Этажи и помещения','Floors and rooms'), function() V.Block.open(cid, i) end); add(L('Продать','Sell'), function() V.confirm(L('Продать здание?', 'Sell the building?'), L('Вы получите ', 'You will get ') .. V.dollars(fl((q.c or 20) * 0.75)) .. '.', try(function() return Town.sellLot(cid, i) end), L('Продать','Sell')) end); add(L('Снести','Pull down') .. about('raze'), tender('raze')) end
      return name, L('Жильцы платят ', 'Tenants pay ') .. V.dollars(q.g and V.Block.income(cid, q) or round((Items.weeklyRoomRent(t) or 6) * 1.5)) .. L(' в неделю.', ' a week.'), acts
    elseif q.k == 'lot' then
      if here then
        if q.b then add((q.b == 'house' and L('Снести дом','Pull down') or q.b == 'bld' and L('Снести','Pull down') or q.b == 'wood' and L('Вырубить','Fell it') or L('Расчистить','Clear')) .. about('raze'), tender('raze'))
          if q.b == 'house' or q.b == 'bld' then add(L('Переделать под своё · ','Convert it · ') .. V.dollars(V.Block.takeCost(cid)), function() V.Block.take(cid, i) end) end
        else
          local f = firmNear(cid, i)
          local function b(label, what) add(label .. about('build', what), function() local ok, m = Town.canBuild(cid, i, what); if ok then tender('build', what)() else V.err = m end end) end
          if f and V.Plant.total(f) + Town.shopsPlanned(f) < V.Plant.limit(f) then b(L('Цех','Workshop'), 'shop') end
          if f and not Town.store(f) then b(L('Склад','Warehouse'), 'store') end
          add(L('Построить...','Build...'), function() V.Block.raise(cid, i) end)
        end
        if #acts < 4 then add(L('Продать','Sell'), function() V.confirm(L('Продать участок?', 'Sell the plot?'), L('Вы получите ', 'You will get ') .. V.dollars(fl((q.c or 20) * 0.75)) .. '.', try(function() return Town.sellLot(cid, i) end), L('Продать','Sell')) end) end
      end
      return name, q.b and (L('На нём стоит: ', 'On it: ') .. V.lower(q.bk and Civic.placeName(q.bk) ~= '' and Civic.placeName(q.bk) or T(CAP[q.bk] or LAND[q.b])) .. L('. Перед стройкой участок надо расчистить.', '. It must be cleared before building.')) or L('Участок чист, можно строить. Склад вдвое удешевит доставку сырья на завод.', 'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'), acts
    end
    cityBuild(); local w = V.Owner.of(cid, i); if here and w then see(w) end
    return name, L('Земля города.', 'Town land.'), acts
  elseif CAP[o.t] then
    local k = o.t
    local txt = ({ hall = {'Мэр, выборы, вакансии и бюджет города.','The mayor, elections, vacancies and the budget.'}, bank = {'Кредиты и платежи.','Loans and payments.'}, club = {'Ставки, займы, риск.','Bets, loans, risk.'}, park = {'Скамейки, липы и оркестр по воскресеньям. Здесь успокаиваются нервы.','Benches, lime trees and a band on Sundays. A good place to calm down.'}, church = {'Тихо, прохладно, пахнет воском.','Quiet, cool and smelling of wax.'} })[k]
    if here then
      if k == 'hall' then add(mayor and L('В кабинет','To your office') or L('Войти','Go in'), V.go('politics'))
      elseif k == 'bank' then add(L('Войти','Go in'), function() V.open('edu_law', 2) end)
      elseif k == 'club' then add(L('Войти','Go in'), function() V.open('underworld', 1) end)
      elseif k == 'park' then add(L('Погулять · 1 ч','Take a walk · 1 h'), rest(60, 0, function() calm(10, 6); return L('Час без спешки. Нервы -10.', 'An hour without hurry. Stress -10.') end))
      else add(L('Посидеть в тишине · 30 мин','Sit in silence · 30 min'), rest(30, 0, function() calm(6, 3); return L('Свечи, тишина. Нервы -6.', 'Candles and silence. Stress -6.') end)) end
    end
    if k == 'park' or k == 'church' then orders() end
    local w = V.Owner.of(cid, i); if here and w then see(w) end
    return T(CAP[k]), T(txt), acts
  end
  local price = Town.landPrice(cid, i)
  local text = o.t == 'house' and (L('Состояние ', 'Condition ') .. word(o.c or 5) .. ', ' .. (o.c or 5) .. '/10. ') or ''
  if price then
    text = text .. (V.Works.razeMan(o) > 0 and (L('Расчистка около ', 'Clearing about ') .. V.dollars(V.Works.usual(cid, V.Works.plan(cid, i, 'raze', nil, 'me'))) .. '. ') or '')
    local f = firmNear(cid, i)
    if f then text = text .. L('Рядом ваш завод: здесь можно поставить цех.', 'Your plant is next door: a workshop fits here.') end
    local q = V.Owner.of(cid, i)
    if q then
      local ad = V.Owner.notice(cid)[i]
      text = text .. (ad and o.t == 'house' and L('Продаётся: ', 'For sale: ') .. V.lower(T(ad.h[1])) .. L(', состояние ', ', condition ') .. ad.cond .. L('/10, комнат ', '/10, rooms ') .. ad.rooms .. '. '
        or V.Owner.sells(q) and L('Продаётся за ', 'For sale for ') .. V.dollars(V.Owner.price(q)) .. '. ' or L('Не продаётся, но спросить можно. ', 'Not for sale, but you may ask. ')) .. (q.town and L('Земля города.', 'Town land.') or L('Хозяин: ', 'Owner: ') .. q.name .. '.')
      if here then
        if ad and o.t == 'house' then add(L('Купить · ','Buy · ') .. V.dollars(ad.price), function() V.confirm(L('Купить: ', 'Buy: ') .. T(ad.h[1]) .. '?', L('Состояние ', 'Condition ') .. ad.cond .. L('/10, комнат ', '/10, rooms ') .. ad.rooms .. '.', try(function() return V.Market.buyHome(cid, ad) end), L('Купить','Buy')) end) end
        see(q)
      end
    elseif here then
      add(L('Купить · ','Buy · ') .. V.dollars(price), function()
        V.confirm(L('Купить участок?', 'Buy the plot?'), T(LAND[o.t]) .. '. ' .. L('Цена ', 'Price ') .. V.dollars(price) .. L(', у вас ', ', you have ') .. V.dollars(p.cash) .. '.', try(function() return Town.buyLand(cid, i) end), L('Купить','Buy'))
      end)
    end
    if o.t ~= 'house' or (o.c or 5) <= 2 then cityBuild() end
    if mayor and o.t ~= 'free' then orders() end
  end
  return T(LAND[o.t]), text, acts
end
Town.describe = describe
function Town.nameOf(cid, i) return (describe(cid, i, false)) end

local function viewed()
  local cid = Town.cid or W.S(V.hero)
  local t = cid and W.Cities()[cid]
  if not t then return nil end
  return cid, t, cid == W.S(V.hero)
end

function Town.show(cid, i)
  Town.cid = cid; Town.mode = nil; Town.back = nil
  Town.settle(cid)
  if i then Town.sel = i; Town.d = fl((i - 1) / PER) + 1 end
  V.screen = 'town'
end
function Town.showFirm(f)
  Town.settle(f.cid)
  for i, o in pairs(Town.own[f.cid] or {}) do if o.k == 'firm' and o.f == f.id then return Town.show(f.cid, i) end end
  Town.show(f.cid)
end

local function drawTown()
  local cid, t, here = viewed()
  if not cid then V.screen = 'map'; return end
  Town.settle(cid)
  local n = Town.districts(t)
  Town.d = clamp(Town.d or 1, 1, n)
  local plan = Town.plan(cid)
  if not Town.sel or fl((Town.sel - 1) / PER) + 1 ~= Town.d or not plan[Town.sel] then Town.sel = (Town.d - 1) * PER + 1; for i = (Town.d - 1) * PER + 1, Town.d * PER do if plan[i].t == 'own' or plan[i].t == 'hall' then Town.sel = i; break end end end
  V.header(W.title(t) .. ': ' .. L('план города','town plan'), (V.Past and V.Past.ruinText(cid) and L('После беды: ','After the disaster: ') .. V.Past.ruinText(cid) or L('Нажмите на здание или участок','Tap a building or a plot')) .. (here and '' or L(' · вы далеко, только смотреть',' · you are away, look only')))
  local w = fl(464 / (n + 1))
  for k = 1, n do
    V.btn(8 + (k - 1) * w, 68, w - 4, 42, V.Ward.name(cid, k), function() Town.d = k; Town.sel = nil; Town.mode = nil end)
    if k == Town.d then V.ink(12 + (k - 1) * w, 103, w - 12, 4) end
  end
  V.btn(8 + n * w, 68, w, 42, L('Списком','A list'), function() V.Ward.show(cid, Town.d) end)
  V.tabCount, V.tabActions = n, {}
  for k = 1, n do V.tabActions[k] = function() Town.d = k; Town.sel = nil; Town.mode = nil; V.filter = k end end
  V.filter = Town.d
  local art, oy = V.TownArt, V.oy
  V.oy = 0
  art.draw(cid, Town.d, plan)
  art.pick((Town.sel - 1) % PER + 1)
  labels(cid, plan, Town.d)
  V.hit(0, 130, 480, 396, function(x, y)
    local k = x and art.touch(x, y)
    if k then Town.sel = (Town.d - 1) * PER + k; Town.mode = nil end
  end, 'plan')
  V.oy = oy
  if Town.mode == 'city' and mayorOf(cid) then
    local _, treas = V.Politics.ensureCityGov(cid)
    V.bold(16, 511, L('Что строим? В казне ','What to build? Treasury ') .. V.dollars(treas), 448, 19)
    local list, a, b = Town.menu(cid, 0, 6, 635)
    for k = a, b do
      local m = list[k]
      local job = V.Works.plan(cid, Town.sel, 'build', tostring(m[1]), 'city')
      V.btn(8 + (k - a) % 2 * 234, 532 + fl((k - a) / 2) * 34, 230, 32, T(m[2]) .. ' ' .. V.dollars(V.Works.usual(cid, job)), function()
        local ok, e = Town.canCity(cid, Town.sel)
        if ok then V.Works.tender(job) else V.err = e or L('Здесь нельзя.', 'Not here.') end
      end)
    end
    V.bottom(V.go('place')); return
  end
  local name, text, acts = describe(cid, Town.sel, here)
  V.bold(16, 511, name, 448, 21)
  V.wrap(text, 536, 448, 21, #acts > 2 and 2 or 3)
  for k, a in ipairs(acts) do
    local two = #acts > 2
    local last = #acts % 2 == 1 and k == #acts
    V.btn(8 + (k - 1) % 2 * 234, (two and 584 or 614) + fl((k - 1) / 2) * 50, last and 464 or 230, two and 46 or 60, a[1], a[2])
  end
  V.bottom(V.go(Town.back or 'place'))
end

-- ---------------------------------------------------------------- the town in figures
local function drawSum()
  local cid, t, here = viewed()
  if not cid then V.screen = 'map'; return end
  local d, Pol = t.d, V.Politics
  V.header(L('Сводка: ', 'Figures: ') .. W.title(t), mayorOf(cid) and L('ваш город','your town') or L('мэр ','mayor ') .. Civic.mayor(t))
  V.tabs({ L('Люди','People'), L('Здания','Buildings'), L('Деньги','Money') })
  local y = 212
  local function row(a, b) V.text(16, y, a, 290, 19); V.bold(300, y, tostring(b), 168, 19, true); y = y + 31 end
  local function num(n) n = round(n or 0); local s = tostring(n); while true do local k; s, k = s:gsub('^(%-?%d+)(%d%d%d)', '%1 %2'); if k == 0 then break end end; return s end
  if t.ghost or not d then V.wrap(L('Здесь никто не живёт.', 'Nobody lives here.'), 212, 444, 26); V.bottom(V.go('town')); return end
  if V.filter == 1 then
    row(L('Жителей','People'), num(d.pop)); row(L('Дети','Children'), num(d.kids)); row(L('Взрослые','Adults'), num(d.adults)); row(L('Старики','Elderly'), num(d.old))
    V.line(16, y, 464, y); y = y + 8
    row(L('Работают','At work'), num(d.work)); row(L('Ищут работу','Looking for work'), num(d.seek)); row(L('Служат городу и стране','Public service'), num(d.public)); row(L('На частных предприятиях','In private firms'), num(d.private))
    V.line(16, y, 464, y); y = y + 8
    row(L('Бедные','Poor'), num(d.poor)); row(L('Средний достаток','Middle'), num(d.middle)); row(L('Богатые','Rich'), num(d.rich))
    V.line(16, y, 464, y); y = y + 8
    row(L('Родилось и умерло за год','Born and died in a year'), num(d.births) .. ' / ' .. num(d.deaths)); row(L('Врачей','Doctors'), num(d.doctors)); row(L('Преступлений за год','Crimes in a year'), num(d.crimes))
    V.text(16, y + 2, L('Медицина ','Care ') .. d.care .. L(' · чистота ',' · clean ') .. d.clean .. L(' · порядок ',' · safety ') .. d.safe .. L(' · дороги ',' · roads ') .. d.road, 448, 18)
  elseif V.filter == 2 then
    local list = {}
    for k = 1, 23 do
      local g = t.services and t.services[k] or t.business and t.business[k]
      if g and g.count > 0 then
        local low, lu, sum, m = 11, 1, 0, 0
        for u = 1, min(g.open, 5) do local q = Town.grade(cid, k, u); sum = sum + q; m = m + 1; if q < low then low, lu = q, u end end
        list[#list + 1] = { k = k, n = g.count, o = g.open, low = low, u = lu, avg = m > 0 and round(sum / m) or 0 }
      end
    end
    local a, b = V.pager(716, #list, 8)
    for q = a, b do
      local e = list[q]
      V.card(8, y - 4, 464, 58, function()
        local plan = Town.plan(cid)
        for i = 1, plan.n do if plan[i].t == 'obj' and plan[i].k == e.k and plan[i].u == e.u then Town.show(cid, i); return end end
        V.err = L('На плане этого здания нет.', 'It is not on the plan.')
      end)
      V.bold(18, y + 2, Civic.placeName(e.k), 290, 19)
      V.bold(316, y + 2, e.o .. (e.n > e.o and L(' из ',' of ') .. e.n or ''), 120, 19, true)
      V.text(18, y + 28, e.avg > 0 and (L('состояние в среднем ','average condition ') .. e.avg .. '/10' .. (e.low < 5 and L(' · худшее ',' · worst ') .. e.low .. L(', нужен ремонт',', needs repair') or '')) or L('закрыто','closed'), 440, 16)
      V.bold(446, y + 8, '›', 22, 26)
      y = y + 62
    end
  else
    row(L('Предприятий','Firms'), num(t.firms)); row(L('Оборот за год','Turnover a year'), '$' .. num(t.turnover)); row(L('Налоги за год','Taxes a year'), '$' .. num(t.tax))
    for _, k in ipairs({ 19, 20, 21, 13 }) do local g = t.business and t.business[k]; if g then row('  ' .. Civic.placeName(k) .. ' · ' .. g.open, '$' .. num(g.tax)) end end
    V.line(16, y, 464, y); y = y + 8
    if mayorOf(cid) or V.Jobs and V.Jobs.current and V.Jobs.current.cid == cid and V.Jobs.current.craftId == 16 then
      local tax, treas, appr = Pol.ensureCityGov(cid)
      local rev, spend, net = Pol.cityBudgetNumbers(cid)
      row(L('Казна мэра','Town treasury'), V.dollars(treas)); row(L('Местный налог','Local tax'), tax .. '%'); row(L('Сборы за неделю','Weekly revenue'), V.dollars(rev)); row(L('Расходы за неделю','Weekly spending'), V.dollars(spend))
      row(L('  из них постройки мэра','  mayor\'s buildings'), V.dollars(Town.revenue(cid))); row(L('Итог недели','Weekly result'), V.dollars(net)); row(L('Одобрение','Approval'), appr .. '%')
      if mayorOf(cid) and here then V.btn(8, y + 6, 464, 54, L('В кабинет мэра','To the mayor\'s office'), V.go('politics')) end
    else V.wrap(L('Казну и еженедельные расходы видят только мэр и служащие ратуши.', 'Only the mayor and the town hall staff see the treasury and weekly spending.'), y + 4, 444, 24) end
  end
  V.bottom(V.go('town'))
end

-- ---------------------------------------------------------------- my places: everything worth coming back to
function Town.tags(cid)
  local out, t = {}, W.Cities()[cid]
  local p = V.person
  local np = #Items.props(cid)
  if np > 0 then out[#out + 1] = np == 1 and L('ваше жильё','your home') or L('ваше жильё: ','your homes: ') .. np elseif Items.lease and Items.lease.cid == cid then out[#out + 1] = L('снимаете жильё','rented room') end
  if V.Jobs and V.Jobs.current and V.Jobs.current.cid == cid then out[#out + 1] = L('работа','job') end
  if V.Politics and V.Politics.mayorCid == cid then out[#out + 1] = L('вы мэр','you are the mayor') end
  local firms = 0
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if f.cid == cid then firms = firms + 1; if firms == 1 then out[#out + 1] = f.name end end end
  if firms > 1 then out[#out + 1] = L('и ещё дел: ','more firms: ') .. (firms - 1) end
  local cells = {}
  for _, c in ipairs(t.cells) do cells[c] = true end
  for _, v in ipairs(V.Transit and V.Transit.vehicles or {}) do if cells[v.hex] then out[#out + 1] = V.Transit.name(v) end end
  for _, o in pairs(Town.own[cid] or {}) do if o.k == 'lot' or o.k == 'rent' then out[#out + 1] = L('земля','land'); break end end
  local q = V.Family and V.Family.p
  if q and q.cid == cid then out[#out + 1] = q.n end
  if p and p.home == cid and not p.noKin then out[#out + 1] = L('родные','family') end
  return out
end
local function ago(day)
  local n = now() - day
  return n <= 0 and L('сегодня','today') or n < 60 and n .. L(' дн. назад',' days ago') or n < 720 and fl(n / 30) .. L(' мес. назад',' months ago') or fl(n / 365) .. L(' г. назад',' years ago')
end
local function drawSpots()
  V.header(L('Мои места','My places'), L('Нажмите, чтобы увидеть на карте','Tap to see it on the map'))
  V.tabs({ L('Здесь у меня','Mine'), L('Где я был','Been there') })
  local list = {}
  for cid, t in ipairs(W.Cities()) do
    if V.filter == 1 then
      local tg = Town.tags(cid)
      if #tg > 0 then list[#list + 1] = { hex = t.cells[1], cid = cid, name = W.title(t), sub = table.concat(tg, ', '), key = -#tg } end
    elseif Know.seenDay[cid] and Know.visited[cid] then
      list[#list + 1] = { hex = t.cells[1], cid = cid, name = W.title(t), sub = L('последний раз ','last time ') .. ago(Know.seenDay[cid]), key = -Know.seenDay[cid] }
    end
  end
  if V.filter == 1 then
    for _, v in ipairs(V.Transit and V.Transit.vehicles or {}) do
      if not W.S(v.hex) then list[#list + 1] = { hex = v.hex, name = V.Transit.name(v), sub = L('стоит в дороге: ','left on the way: ') .. W.name(v.hex), key = 0 } end
    end
  end
  table.sort(list, function(a, b) if a.key == b.key then return a.hex < b.hex end; return a.key < b.key end)
  if #list == 0 then V.wrap(L('Пока нигде ничего вашего. Дом, работа, завод и машина появятся здесь сами.', 'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'), 216, 444, 26) end
  local a, b = V.pager(716, #list, 6)
  for k = a, b do
    local e = list[k]
    local y = 208 + (k - a) * 83
    local at = e.hex == V.hero or e.cid and e.cid == W.S(V.hero)
    V.card(8, y, 464, 77); V.hit(8, y, at and 464 or 334, 77, function() V.sel, V.center, V.layerKey = e.hex, e.hex, nil; V.screen = 'map' end)
    V.bold(18, y + 7, e.name, 310, 21)
    V.wrap(e.sub, y + 34, 310, 19, 2)
    if at then V.text(344, y + 26, L('вы здесь','you are here'), 120, 18, true)
    else V.btn(344, y + 10, 122, 56, L('Поехать','Go there'), function()
      V.sel, V.center, V.layerKey = e.hex, e.hex, nil
      if e.cid and W.S(V.hero) then V.open('transit', 1) else V.screen = 'trip' end
    end) end
  end
  V.bottom(V.go('map'))
end

-- ---------------------------------------------------------------- nerves: what loads them and what helps right now
local function drawNerves()
  local p = V.person
  local s = round(p.stress or 0)
  local cid = W.S(V.hero)
  local t = cid and W.Cities()[cid]
  if t and t.ghost then cid, t = nil, nil end
  V.header(L('Нервы: ','Nerves: ') .. s .. L(' из 100',' of 100'), s >= 70 and L('предел: ремесло растёт вдвое медленнее, легче заболеть','the limit: crafts grow half as fast, illness is easier') or s >= 45 and L('напряжение растёт, пора отдохнуть','tension is building, time to rest') or L('всё спокойно','all calm'))
  V.box(8, 72, 464, 18); V.ink(10, 74, fl(460 * clamp(s, 0, 100) / 100), 14)
  local _, shName = V.Week.shelterInfo(p)
  local kind = p.housing
  local night = (kind == 'own' or kind == 'relatives') and 8 or kind == 'rent' and 5 or 2
  local why = L('Ночь сейчас снимает ', 'A night now takes off ') .. night .. ' (' .. shName .. L('; в своём доме 8, под крышей 5, на улице 2). ', '; 8 in your own house, 5 under a roof, 2 outdoors). ')
  if V.Week.tempo == 'hard' then why = why .. L('Тяжёлый темп работы добавляет 6 за каждую смену. ', 'The hard pace adds 6 with every shift. ') end
  if p.traits and p.traits.shell then why = why .. L('Контузия добавляет 2 в день. ', 'Shell shock adds 2 a day. ') end
  if (p.rentDebt or 0) > 0 then why = why .. L('Долг за жильё тоже не даёт покоя. ', 'The housing debt gives no peace either. ') end
  why = why .. L('Ещё нервы тратят ссоры, облавы, долги и неприятные решения.', 'Quarrels, raids, debts and hard decisions cost nerves too.')
  local y = V.wrap(why, 100, 444, 23, 6) + 8
  V.bold(16, y, L('Что поможет сейчас:', 'What helps now:'), 448, 19); y = y + 28
  local function act(label, mins, cash, down, food, mood)
    V.btn(8, y, 464, 52, label, function()
      if p.cash < cash then V.err = L('Нужно ', 'You need ') .. V.dollars(cash) .. '.'; return end
      if not V.Week.spend(mins) then return end
      App.tx(function() p.cash = p.cash - cash; p.stress = max(0, (p.stress or 0) - down); p.satiety = min(100, p.satiety + food); p.mood = min(100, (p.mood or 60) + mood); V.err = L('Стало легче: нервы -', 'That helped: stress -') .. down .. '.' end)
    end)
    y = y + 57
  end
  if V.Week.tempo == 'hard' then V.btn(8, y, 464, 52, L('Сбавить темп работы','Slow down at work'), function() App.tx(function() V.Week.tempo = 'normal'; V.weekTempo = 'normal' end); V.err = L('Теперь работаете в обычном темпе.', 'You now work at a normal pace.') end); y = y + 57 end
  if t then
    act(L('Парк · 1 ч · нервы -10','Park · 1 h · stress -10'), 60, 0, 10, -2, 6)
    act(L('Бар · 1 ч 30 мин, $4 · нервы -18','Bar · 1 h 30 min, $4 · stress -18'), 90, 4, 18, 12, 10)
    if t.class >= 2 then act(L('Ресторан · 1 ч 30 мин, $9 · нервы -14','Restaurant · 1 h 30 min, $9 · stress -14'), 90, 9, 14, 65, 14) end
    V.btn(8, y, 464, 52, L('Поговорить с людьми · нервы -3 за беседу','Talk to people · stress -3 each'), function() V.open('place', 3) end); y = y + 57
  else
    act(L('Посидеть у огня · 1 ч · нервы -7','Sit by the fire · 1 h · stress -7'), 60, 0, 7, 0, 4)
  end
  if y < 626 then V.btn(8, y, 464, 52, L('День отдыха · нервы -12','A day of rest · stress -12'), function() App.tx(function() V.Week.restDay() end) end); y = y + 57 end
  V.bottom(V.go('hero'))
end

local function reset() Town.own, Town.fix, Town.cid, Town.sel, Town.d, Town.mode = {}, {}, nil, nil, 1, nil; cache = {} end
App.reg('town', {
  reset = reset,
  week_end = week,
  year_end = function() cache = {} end,
  extra = function() return { o = Town.own, f = Town.fix } end,
  setExtra = function(x)
    reset()
    Town.own, Town.fix = x.o or {}, x.f or {}
    if (next(Town.own) or next(Town.fix)) and #W.Cities() > 0 then Civic.refresh() end
  end,
  screens = { town = drawTown, town_sum = drawSum, spots = drawSpots, nerves = drawNerves },
})
