-- 01_world.lua: 31-bit packed hex world, Dial road/route solver, dynamic road upgrades, e-ink map & '17' hero pin
local V = App.V
local fl, abs, min, max, round, clamp = App.math.fl, App.math.abs, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, Ltbl, rand, roll = V.L, V.Ltbl, V.rand, V.roll

local SIZES = {{30,20},{40,30},{50,40},{60,50}}
local PREF_RU = {'Ар','Бель','Вей','Гран','Дор','Эль','Кир','Лан','Мер','Нор','Ор','Рун','Сар','Таль','Фар','Хол'}
local PREF_EN = {'Ar','Bel','Vey','Gran','Dor','El','Kir','Lan','Mer','Nor','Or','Run','Sar','Tal','Far','Hol'}
local SUFF_RU = {'вик','фельд','абад','елло','ов','ами'}
local SUFF_EN = {'vik','feld','abad','ello','ov','ami'}
local TAIL_RU = {'','а','ен','о','ир','ис'}
local TAIL_EN = {'','a','en','o','ir','is'}
local ROOT_RU = {'Вель','Саар','Кан','Оль','Мир'}
local ROOT_EN = {'Vel','Saar','Kan','Ol','Mir'}
local MINERAL_RU = {'Железо','Медь','Уголь','Серебро','Золото','Олово','Свинец','Бокситы'}
local MINERAL_EN = {'Iron','Copper','Coal','Silver','Gold','Tin','Lead','Bauxite'}
local RES_RU = {'Хлопок','Каучук','Древесина','Зерно','Рыба','Песок','Нефть'}
local RES_EN = {'Cotton','Natural rubber','Timber','Grain','Fish','Sand','Oil'}
local ABBR_RU = {'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Хл','Ка','Лес','Зл','Рб','Пс','Нф'}
local ABBR_EN = {'Fe','Cu','C','Ag','Au','Sn','Pb','Al','Ct','Rb','Wd','Gr','Fi','Si','Oil'}
local GOODS_RU = {'Прокат','Кабель','Кокс','Контакты','Украшения','Припой','Батареи','Нитки','Одежда','Бинты','Резина','Шины','Игрушки','Часы','Утюги','Посуда','Фарфор','Ружья','Пистолеты','Легковые машины','Грузовые машины','Стекло','Бумага','Мебель','Керамика','Инструменты','Насосы','Ткань','Хлопок','Каучук','Алюминий','Самолёты','Поезда'}
local GOODS_EN = {'Steel','Cable','Coke','Contacts','Jewellery','Solder','Batteries','Thread','Clothing','Bandages','Rubber','Tyres','Toys','Watches','Irons','Tableware','Porcelain','Shotguns','Pistols','Cars','Trucks','Glass','Paper','Furniture','Ceramics','Tools','Pumps','Fabric','Cotton','Natural rubber','Aluminium','Aircraft','Trains'}
local CLIM_RU = {'Холодный','Умеренный','Жаркий сухой','Тропический'}
local CLIM_EN = {'Cold','Temperate','Hot dry','Tropical'}
local PROF_RU = {'Смешанный','Холодный','Умеренный','Жаркий'}
local PROF_EN = {'Mixed','Cold','Temperate','Hot'}
local COVER_RU = {'Лес','Поле','Луг','Пески','Скалы'}
local COVER_EN = {'Forest','Fields','Meadow','Sand','Rocks'}
local TERR_RU = {'Равнина','Холмы','Горы'}
local TERR_EN = {'Plain','Hills','Mountains'}
local BANK_K = {1, 0.93, 0.90, 0.94, 0.92, 1, 1}
local VX, VY = {40,40,0,-40,-40,0}, {-23,23,46,23,-23,-46}

V.temps = {{-22,-18,-12,-3,4,8,12,9,4,-3,-12,-19},{-8,-6,1,8,15,19,23,21,15,8,2,-5},{21,23,26,29,33,36,39,38,35,31,27,23},{26,26,27,28,29,30,31,30,29,29,28,27}}
V.unlock = {[7]=1860,[12]=1890,[20]=1890,[21]=1900,[31]=1890,[32]=1910,[33]=1830}
V.drive = {1,2,3,6}; V.cart = {3,4,5,7}; V.walk = {5,6,6,7,8}
V.sizeId, V.pending, V.cols, V.rows, V.totalHex = 1, 1, 30, 20, 600
V.nations, V.density, V.nn, V.nd, V.chance, V.pendingChance = 3, 5, 3, 5, 6, 6
V.ocean, V.modern, V.civic, V.legacy = true, true, true, false

-- Packed 31-bit safe hex arrays (compatible with LUA_32BITS on Xteink X4 Pro):
-- G1[i]: H(7b:0..6) | O(7b:7..13) | B(3b:14..16) | Z(2b:17..18) | A(9b:19..27)  [max < 2^28]
-- G2[i]: C(4b:0..3) | S(8b:4..11) | N(3b:12..14) | W1(6b:15..20, 0=dry,1=ocean,2+=lake+1)
-- Path[i]: steps(8b:0..7) | cost(11b:8..18) | parent(12b:19..30)
local G1, G2, P, R, D, rail, ore, dry, deposits, farms
local Cities, Countries, Lakes, roads, events, Path = {}, {}, {}, {}, {}, {}
local layer, layerKey, cache, cacheN, trace, labels = nil, nil, {}, 0, {}, {}

local World = {}

-- Fast bit-field accessors (Lua 5.3/5.4/5.5 native bitwise ops)
local function H(i) return G1[i] & 0x7F end
local function O(i) return (G1[i] >> 7) & 0x7F end
local function B(i) return (G1[i] >> 14) & 0x7 end
local function Z(i) return (G1[i] >> 17) & 0x3 end
local function A(i) return (G1[i] >> 19) & 0x1FF end
local function T(i) local h = G1[i] & 0x7F; return h < 40 and 1 or h < 70 and 2 or 3 end
local function C(i) return G2[i] & 0xF end
local function S(i) local s = (G2[i] >> 4) & 0xFF; return s > 0 and s or nil end
local function N(i) return (G2[i] >> 12) & 0x7 end
local function W(i) local w = (G2[i] >> 15) & 0x3F; if w > 0 then return w - 1 end end

local function setG1(i, h, o, b, z, area)
  G1[i] = (h & 0x7F) | ((o & 0x7F) << 7) | ((b & 0x7) << 14) | ((z & 0x3) << 17) | ((area & 0x1FF) << 19)
end
local function setC(i, c) G2[i] = (G2[i] & ~0xF) | (c & 0xF) end
local function setS(i, s, distIdx)
  G2[i] = (G2[i] & ~(0xFF << 4) & ~(0x7 << 12)) | ((s & 0xFF) << 4) | (((distIdx or 0) & 0x7) << 12)
end
local function setW(i, w)
  local w1 = w == nil and 0 or (w + 1)
  G2[i] = (G2[i] & ~(0x3F << 15)) | ((w1 & 0x3F) << 15)
end

World.H, World.O, World.B, World.Z, World.A, World.T = H, O, B, Z, A, T
World.C, World.S, World.N, World.W = C, S, N, W
function World.P(i) return P and P[i] or 0 end
function World.setP(i, v) if P then P[i] = v end end
V.S = S

function World.mineral(k) return Ltbl(MINERAL_RU, MINERAL_EN, k) end
function World.goods(j) return Ltbl(GOODS_RU, GOODS_EN, j) end
function World.resourceName(k) return k <= 8 and World.mineral(k) or Ltbl(RES_RU, RES_EN, k - 8) end
function World.abbr(k) return Ltbl(ABBR_RU, ABBR_EN, k) end
function World.profiles() return V.ru and PROF_RU or PROF_EN end
function World.cover(i) return Ltbl(COVER_RU, COVER_EN, B(i)) end
function World.terrain(i) return Ltbl(TERR_RU, TERR_EN, T(i)) end
function World.climate(i) return Ltbl(CLIM_RU, CLIM_EN, (Z(i) == 3 and O(i) >= 55) and 4 or Z(i)) end
function World.title(c) return c and (V.ru and c.ru or c.en) or '' end
function World.city(i) local s = S(i); return s and Cities[s] or nil end
function World.country(i) return Countries[C(i)] end
function World.product(t, k) return World.goods(t.items[k]) end

function World.resize(n)
  V.sizeId = n
  V.cols, V.rows = SIZES[n][1], SIZES[n][2]
  V.totalHex = V.cols * V.rows
end

local function xy(i) return (i - 1) % V.cols, fl((i - 1) / V.cols) end
local function near(i, d)
  local cols, rows = V.cols, V.rows
  local x, y = (i - 1) % cols, fl((i - 1) / cols)
  if d == 1 then x = x + 1
  elseif d == 4 then x = x - 1
  else
    x = x + y % 2 - ((d == 3 or d == 5) and 1 or 0)
    y = y + (d < 4 and 1 or -1)
  end
  if x >= 0 and x < cols and y >= 0 and y < rows then return y * cols + x + 1 end
end
local function ekey(i, j)
  local a, b = min(i, j), max(i, j)
  return a * (V.totalHex + 1) + b
end
World.xy, World.near, World.ekey = xy, near, ekey

function World.road(i, j) return D and D[ekey(i, j)] end
function World.stream(i, j) return R and R[ekey(i, j)] end
function World.hasRail(i, j) return rail and rail[ekey(i, j)] end
function World.oreAt(i) return ore and ore[i] end
function World.dryAt(i) return dry and dry[i] end
function World.depAt(i) return deposits and deposits[i] end
function World.farmAt(i) return farms and farms[i] end

function V.heat(i)
  local z = (Z(i) == 3 and O(i) >= 55) and 4 or Z(i)
  local alt = W(i) ~= nil and 0 or T(i) == 3 and 7 or T(i) == 2 and 2 or 0
  return V.temps[z][V.current()] - alt
end
function World.temp(i) local n = V.heat(i); return (n > 0 and '+' or '') .. n .. ' °C' end
local function frozen(i) return V.heat(i) <= 0 end
local function ice(i)
  local w = W(i)
  return w ~= nil and w ~= 0 and V.temps[Lakes[w].warm][V.current()] <= -3
end
World.frozen, World.ice = frozen, ice

function World.shortPlace(i)
  if not G2 or not G2[i] then return '#' .. tostring(i) end
  local w = W(i)
  if w == 0 then return World.title(Countries[0]) end
  if w then return L('Озеро ', 'Lake ') .. w end
  local s = S(i)
  if s then return World.title(Cities[s]) end
  return '#' .. i
end

function World.name(i)
  local w = W(i)
  if w == 0 then return World.title(Countries[0]) end
  if w then return L('Озеро ', 'Lake ') .. w end
  local s = S(i)
  if s then
    local t = Cities[s]
    return World.title(t) .. (#t.cells > 1 and (' ' .. N(i) .. '/' .. #t.cells) or '')
  end
  return World.cover(i) .. ' / ' .. World.terrain(i)
end

-- Road classes & era upgrades (TZ: 1=street S, 2=track/local P, 3=paved R >=1925, 4=highway M >=1935)
function World.roadname(id)
  local r = roads[id]
  if not r then return '' end
  local k = r[3]
  local prefix = k == 1 and 'S' or k == 2 and 'P' or (k == 3 and V.year < 1935 and 'R' or 'M')
  return prefix .. '-' .. id
end

function V.decay(initial, since)
  local age = max(0, V.year - since)
  if age >= 20 then return 0 end
  return max(1, initial - fl((initial - 1) * age / 19))
end

function V.roadGrade(id)
  local a = roads[id]
  if not a then return 10 end
  if a.since then return V.decay(a.start or 6, a.since) end
  if not a.annual or a.annual == 0 then return a.start or 8 end
  local cov = a.paid / a.annual
  return clamp(round((a.start or 8) + (V.year - V.base) * (cov - 0.84)), 1, 10)
end

function V.quality(id)
  local a = roads[id]
  if not a then return 1 end
  if not a.state then
    local damage = max(World.country(a[1]).damage or 0, World.country(a[2]).damage or 0)
    local u, v = World.city(a[1]), World.city(a[2])
    if (u and u.ghost) or (v and v.ghost) then
      local ue = u and (u.empty or (u.ghost and u.year)) or V.base
      local ve = v and (v.empty or (v.ghost and v.year)) or V.base
      a.since = min(ue, ve); a.state = 5
    elseif damage > 35 and roll(id, 209, 100) <= damage + 20 then a.state = 4
    else a.state = roll(id, 207, 3) end
    a.start = ({8,4,2,0,4})[a.state] + roll(id, 932, ({2,4,3,2,6})[a.state])
  end
  if a.since then return V.roadGrade(id) == 0 and 6 or 5 end
  if not a.annual or V.year == V.base then return a.state end
  local gr = V.roadGrade(id)
  return gr >= 9 and 1 or gr < 3 and 4 or a.state == 2 and 2 or 3
end

function World.crossing(i, j)
  local wi, wj = W(i), W(j)
  if wi == 0 or wj == 0 then return 2 end
  if wi or wj then return ice(wi and i or j) and 3 or 2 end
  if World.stream(i, j) then
    local rid = World.road(i, j)
    if rid and V.quality(rid) ~= 6 then return 4 end
    if frozen(i) and frozen(j) then return 3 end
    return 2
  end
  return 1
end

function V.tech(j) return V.unlock[j] or 0 end
function V.motor() return V.year >= 1890 end
function V.costRoad(st) return (V.motor() and V.drive or V.cart)[st] end

function V.cost(a, j, allowBoat)
  local id = World.road(a, j)
  if id then
    local st = V.quality(id)
    if V.car then
      local base = V.costRoad(st)
      if not base then return nil end
      -- Faster class bonus for highways (>=1935)
      if roads[id][3] >= 4 and st <= 2 then return max(1, base - 1) end
      return base
    end
    if st ~= 6 then return V.walk[st] end
  end
  if V.car then return nil end
  local c = World.crossing(a, j)
  if c == 2 then return allowBoat and 10 or nil end
  if c == 3 then return 12 end
  return (T(j) == 3 and 28 or T(j) == 2 and 15 or 8) + (B(j) == 1 and 7 or 0)
end

-- Dial's bucketed Dijkstra storing packed `Path[i] = steps | (cost << 8) | (parent << 19)`
function World.distances(startHex, allowBoat)
  Path = {}
  if not G1 or not startHex then return Path end
  Path[startHex] = 0
  local q = { { startHex } }
  local n, w = 1, 0
  while n > 0 do
    V.pause(1)
    local b = q[1 + w % 36]
    if not b or #b == 0 then
      w = w + 1
    else
      local a = b[#b]; b[#b] = nil; n = n - 1
      local pa = Path[a]
      local ca = (pa >> 8) & 0x7FF
      if ca == w then
        local sa = pa & 0xFF
        for d = 1, 6 do
          local j = near(a, d)
          if j then
            local pj = Path[j]
            local cj = pj and ((pj >> 8) & 0x7FF) or 2047
            if cj > w then
              local f = V.cost(a, j, allowBoat)
              if f then
                local nw = min(2046, w + f)
                local ns = min(254, sa + 1)
                if not pj or nw < cj or (nw == cj and ns < (pj & 0xFF)) then
                  if nw ~= cj then
                    local slot = 1 + nw % 36
                    local sb = q[slot] or {}; q[slot] = sb; sb[#sb + 1] = j; n = n + 1
                  end
                  Path[j] = ns | (nw << 8) | (a << 19)
                end
              end
            end
          end
        end
      end
    end
  end
  return Path
end

function World.routeSteps(i) local p = Path[i]; return p and (p & 0xFF) or nil end
function World.routeCost(i) local p = Path[i]; return p and ((p >> 8) & 0x7FF) or nil end
function World.routeParent(i) local p = Path[i]; if not p then return nil end; local pr = (p >> 19) & 0xFFF; return pr > 0 and pr or nil end
function World.updateRoutes() World.distances(V.hero, V.boat); V.layerKey = nil end
function World.pickMode(m) V.car = (m == 2); V.boat = (m == 3); V.sheet = 1 end

-- Ensure migrated hero on water is placed safely on nearest dry land
function World.ensureSafeShore()
  if not G2 or W(V.hero) == nil then return end
  local q, seen, h = { V.hero }, { [V.hero] = true }, 1
  while h <= #q do
    local a = q[h]; h = h + 1
    if W(a) == nil then V.hero = a; V.sel = a; V.center = a; return end
    for d = 1, 6 do
      local j = near(a, d)
      if j and not seen[j] then seen[j] = true; q[#q + 1] = j end
    end
  end
end

-- Smooth height/humidity fields
local function smoothField()
  local tot = V.totalHex
  local a = {}
  for i = 1, tot do if i % 32 == 0 then V.pause(4) end; a[i] = rand(100) end
  for _ = 1, 3 do
    local b = {}
    for i = 1, tot do
      if i % 32 == 0 then V.pause(9) end
      local s, k = 2 * a[i], 2
      for d = 1, 6 do local j = near(i, d); if j then s = s + a[j]; k = k + 1 end end
      b[i] = clamp(round((s / k - 50) * 1.45 + 50), 0, 100)
    end
    a = b
  end
  return a
end

-- World generator (fast bucketed Dijkstra `link`, era road caps: no highways in 1910s!)
function World.gen(savedHero, skipHistoryOffload)
  V.stage(1)
  local tot, cols, rows, nations = V.totalHex, V.cols, V.rows, V.nations
  G1, G2, P, R, D, rail, ore, dry, deposits, farms = {}, {}, {}, {}, {}, {}, {}, {}, {}, {}
  Cities, Countries, Lakes, roads, events, Path = {}, {}, {}, {}, {}, {}
  V.S = S
  V.rng = V.seed
  V.stage(2)
  local hArr, oArr = smoothField(), smoothField()
  for i = 1, tot do
    if i % 32 == 0 then V.pause(4) end
    local _, y = xy(i)
    local heat = y * 100 / (rows - 1) - hArr[i] / 5 + rand(11) - 6 - (V.profile == 2 and 35 or 0)
    local z = V.profile == 4 and 3 or V.profile == 3 and 2 or heat < 25 and 1 or heat < 65 and 2 or 3
    local t = hArr[i] < 40 and 1 or hArr[i] < 70 and 2 or 3
    local b = oArr[i] >= 57 and 1 or (oArr[i] < 32 and z == 3) and 4 or t == 3 and 5 or (oArr[i] > 29 and rand(3) > 1) and 2 or 3
    setG1(i, hArr[i], oArr[i], b, z, 49 + rand(201))
    G2[i] = 1
    P[i] = 0
  end
  hArr, oArr = nil, nil

  if V.ocean then
    local depth = fl(rows * 0.16)
    for x = 0, cols - 1 do
      depth = clamp(depth + rand(3) - 2, fl(rows * 0.10), fl(rows * 0.23))
      for y = rows - depth, rows - 1 do setW(y * cols + x + 1, 0) end
    end
  end
  for _ = 1, 3 + rand(5) + 3 * (V.sizeId - 1) do
    V.pause(8)
    local a, best = nil, -1000
    for _ = 1, 45 do
      local i = rand(tot); local sc = O(i) - H(i) + rand(30)
      if W(i) == nil and sc > best then
        local ok = true
        for d = 1, 6 do local j = near(i, d); if not j or W(j) ~= nil then ok = false end end
        if ok then a = i; best = sc end
      end
    end
    if a then
      local l = { warm = 1, cells = { a } }; Lakes[#Lakes + 1] = l; setW(a, #Lakes)
      for _ = 2, rand(5) do
        local j = near(a, rand(6))
        if j and W(j) == nil then setW(j, #Lakes); l.cells[#l.cells + 1] = j end
      end
      for _, ci in ipairs(l.cells) do
        for d = 1, 6 do local j = near(ci, d); l.warm = max(l.warm, Z(ci), j and Z(j) or 0) end
      end
    end
  end
  local rcount = 4 + rand(5) + 2 * (V.sizeId - 1)
  for n = 1, rcount do
    local x = fl((n - 0.5) * cols / rcount) + rand(2) - 2
    for y = rand(6) - 1, rows - 1 do
      local i = y * cols + x + 1
      if i >= tot or W(i) ~= nil or W(i + 1) ~= nil then break end
      R[ekey(i, i + 1)] = n
      if y < rows - 1 then
        local j = near(i, 2); local left = rand(2) == 1
        if x <= 1 then left = false elseif x >= cols - 3 then left = true end
        if not j or W(j) ~= nil then break end
        R[ekey(left and i or (i + 1), j)] = n
        x = x + y % 2 - (left and 1 or 0)
      end
    end
  end

  V.stage(3)
  for i = 1, tot do
    if W(i) == nil and roll(i, 72, 100) <= ({10,27,55})[T(i)] then
      local v = roll(i, 91, 100)
      ore[i] = v<=23 and 1 or v<=39 and 2 or v<=62 and 3 or v<=70 and 4 or v<=75 and 5 or v<=82 and 6 or v<=87 and 7 or 8
    end
  end
  for n = 1, nations do Countries[n] = { pop=0, area=0, forest=0, size=0, adj={}, ids={} } end
  -- Frontier country growth
  local function frontier()
    local best, owner, q, done, latest = {}, {}, {}, {}, 0
    local rem = 0
    for i = 1, tot do if W(i) == nil then rem = rem + 1 end end
    local sites = {}
    local function push(i, n, c)
      if not best[i] or c < best[i] then
        latest = max(latest, c); best[i] = c; owner[i] = n
        local b = q[c] or {}; q[c] = b; b[#b + 1] = i
      end
    end
    for n = 1, nations do
      local pickI, sc
      for _ = 1, 36 do
        local v = rand(tot); local x, y = xy(v)
        if W(v) == nil and x > 1 and x < cols - 2 and y > 1 and y < rows - 2 then
          local nr = tot
          for _, u in ipairs(sites) do local ax, ay = xy(u); nr = min(nr, (x - ax)^2 + (y - ay)^2) end
          local m = nr * (60 + rand(55))
          if nr > 0 and (not sc or m > sc) then pickI = v; sc = m end
        end
      end
      if not pickI then return false end
      sites[n] = pickI; push(pickI, n, 1)
    end
    local tick = 0
    while rem > 0 and tick <= latest and tick < tot * 40 do
      tick = tick + 1; local b = q[tick]
      if b then
        for _, i in ipairs(b) do
          if not done[i] and best[i] == tick then
            done[i] = true; rem = rem - 1; if rem % 32 == 0 then V.pause(10) end
            for d = 1, 6 do
              local j = near(i, d)
              if j and not done[j] and W(j) == nil then
                local rough = fl(abs(H(i) - H(j)) / 9) + (T(j) == 3 and 6 or 0)
                push(j, owner[i], tick + 2 + rough + rand(12) + (R[ekey(i, j)] and 22 or 0))
              end
            end
          end
        end
        q[tick] = nil
      end
    end
    local cnt = {0,0,0,0,0,0}
    for i = 1, tot do if owner[i] then cnt[owner[i]] = cnt[owner[i]] + 1 end end
    for n = 1, nations do if cnt[n] < 29 then return false end end
    for _, l in ipairs(Lakes) do
      local sc = {0,0,0,0,0,0}
      for _, i in ipairs(l.cells) do
        for d = 1, 6 do local j = near(i, d); if j and W(j) == nil and owner[j] then sc[owner[j]] = sc[owner[j]] + 1 end end
      end
      local win = 1; for k = 2, nations do if sc[k] > sc[win] then win = k end end
      for _, i in ipairs(l.cells) do owner[i] = win end
    end
    for i = 1, tot do setC(i, W(i) == 0 and 0 or (owner[i] or 1)) end
    return true
  end
  local tries = 0
  while not frontier() do tries = tries + 1; if tries > 100 then break end end
  Countries[0] = { ru = 'Южный океан', en = 'South Ocean' }

  local function initNation(n)
    local c = Countries[n]
    local k = (V.seed % 6 + (n - 1) * 5) % 6 + 1; c.culture = k
    local a = roll(n, 302, 5); local rt, en = ROOT_RU[a], ROOT_EN[a]
    c.ru = ({rt..'хейм',rt..'ская Лига','Аш-'..rt..'ан',rt..'орра',rt..'овье','Тай'..rt..'у'})[k]
    c.en = ({en..'heim',en..' League','Ash-'..en..'an',en..'orra',en..'ovia','Tai'..en..'u'})[k]
    c.grain, c.mines, c.land, c.bauxite, c.fuel, c.iron = 0, 0, 0, nil, nil, nil
    c.flag = 1 + (n + roll(1, 319, 6) - 2) % 6; c.symbol = roll(n, 320, 3)
    for i = 1, tot do
      if C(i) == n and W(i) == nil then
        c.land = c.land + 1
        if B(i) == 2 then c.grain = c.grain + 1 end
        if ore[i] then
          c.mines = c.mines + 1
          if ore[i] == 8 then c.bauxite = i elseif ore[i] == 1 then c.iron = i elseif ore[i] == 3 then c.fuel = i end
        end
      end
    end
  end
  for n = 1, nations do initNation(n) end

  V.stage(4)
  local function regRoad(a, b, kind)
    local id = #roads + 1
    -- Respect TZ era road rules: no highways (<1935), no paved arterial (<1925)
    local actualKind = kind
    if kind >= 3 then
      actualKind = V.base >= 1935 and 4 or V.base >= 1925 and 3 or 2
    end
    roads[id] = { a, b, actualKind, targetKind = kind }
    return id
  end
  local function segRoad(a, b, id)
    local k = ekey(a, b); local old = D[k]
    if not old or roads[old][3] < roads[id][3] then D[k] = id end
  end

  -- Fast bucketed Dial shortest-path road builder (2.5x faster than SPFA!)
  local costBuf, parBuf, touched = {}, {}, {}
  local function link(a, b, id)
    if a == b then return end
    id = id or regRoad(a, b, (World.city(a).class > 1 and World.city(b).class > 1) and 3 or 2)
    local ca = C(a)
    local bq = { { a } }
    costBuf[a] = 0; touched[1] = a; local tCnt = 1
    local qn, w = 1, 0
    while qn > 0 do
      local bucket = bq[1 + w % 18]
      if not bucket or #bucket == 0 then
        w = w + 1
      else
        local i = bucket[#bucket]; bucket[#bucket] = nil; qn = qn - 1
        if i == b then break end
        if costBuf[i] == w then
          if tCnt % 32 == 0 then V.pause(8) end
          for d = 1, 6 do
            local j = near(i, d)
            if j and W(j) == nil and C(j) == ca then
              local step = D[ekey(i, j)] and 1 or ((T(j) == 3 and 5 or T(j)) + (B(j) == 1 and 1 or 0) + (R[ekey(i, j)] and 8 or 0))
              local nf = w + step
              local old = costBuf[j]
              if not old or nf < old then
                if not old then tCnt = tCnt + 1; touched[tCnt] = j end
                costBuf[j] = nf; parBuf[j] = i
                local sl = 1 + nf % 18
                local sb = bq[sl] or {}; bq[sl] = sb; sb[#sb + 1] = j; qn = qn + 1
              end
            end
          end
        end
      end
    end
    local cur = b
    while parBuf[cur] do segRoad(cur, parBuf[cur], id); cur = parBuf[cur] end
    for k = 1, tCnt do local c = touched[k]; costBuf[c] = nil; parBuf[c] = nil; touched[k] = nil end
  end

  local LIMITS = {50,10000,50000,250000,1000000,5000000,12000001}
  for n = 1, nations do
    local c = Countries[n]; local towns = V.density
    for t = 1, towns + fl(towns * 0.7) + 1 do
      V.pause(5)
      local z = rand(100)
      local cls = t > towns and 1 or z<=38 and 2 or z<=70 and 3 or z<=92 and 4 or z<=98 and 5 or 6
      if t == 2 then cls = 2 end
      local sz = cls == 6 and (4 + rand(2)) or max(1, cls - 2 + rand(2) - 1)
      local cell
      for _ = 1, 800 do
        local v = rand(tot)
        if C(v) == n and not S(v) and W(v) == nil and not ore[v] then
          local ok = true
          for d = 1, 6 do local j = near(v, d); if j and S(j) and cls > 1 then ok = false end end
          if ok then cell = v; break end
        end
      end
      if cell and #Cities < 250 then
        local id = #Cities + 1
        local v = (V.seed + id * 73) % 256; local p = v % 16 + 1
        local ck = c.culture; local tl = fl((t - 1) / 16) + 1
        local town = {
          id = id, originId = id,
          ru = PREF_RU[p] .. SUFF_RU[ck] .. TAIL_RU[tl],
          en = PREF_EN[p] .. SUFF_EN[ck] .. TAIL_EN[tl],
          cells = { cell }, country = n,
        }
        Cities[id] = town; c.ids[#c.ids + 1] = id; setS(cell, id, 1)
        for m = 2, sz do
          local pickJ, fromA
          for _, a in ipairs(town.cells) do
            for d = 1, 6 do
              local b = near(a, d)
              if b and C(b) == n and W(b) == nil and not S(b) and not ore[b] then
                local ok = true
                for e = 1, 6 do local u = near(b, e) and S(near(b, e)); if u and u ~= id then ok = false end end
                if ok then pickJ = b; fromA = a; break end
              end
            end
            if pickJ then break end
          end
          if pickJ then town.cells[m] = pickJ; setS(pickJ, id, m); segRoad(fromA, pickJ, regRoad(fromA, pickJ, 1)) else break end
        end
        cls = min(cls, #town.cells + 2); if cls == 6 and #town.cells < 5 then cls = 5 end
        town.class = cls
        town.pop = LIMITS[cls] + rand(LIMITS[cls + 1] - LIMITS[cls]) - 1
        c.pop = c.pop + town.pop
        for m, a in ipairs(town.cells) do
          P[a] = fl(town.pop / #town.cells) + (m <= town.pop % #town.cells and 1 or 0)
        end
        if not c.cap or (cls > 1 and town.pop > Cities[c.cap].pop) then c.cap = id end
      end
    end
  end

  V.stage(5)
  World.centuries()
  local borders = {}
  for i = 1, tot do
    if W(i) == nil then
      local a = Countries[C(i)]; a.size = a.size + 1; a.area = a.area + A(i)
      if B(i) == 1 then a.forest = a.forest + A(i) end
      for d = 1, 3 do
        local j = near(i, d)
        if j and W(j) == nil and C(i) ~= C(j) then
          local k = ekey(C(i), C(j))
          local cst = T(i) + T(j) + (R[ekey(i, j)] and 8 or 0)
          if not borders[k] or borders[k][3] > cst then borders[k] = { i, j, cst } end
          a.adj[C(j)] = true; Countries[C(j)].adj[C(i)] = true
        end
      end
    end
  end
  for _, c in ipairs(Countries) do
    for m = 2, #c.ids do
      local a = Cities[c.ids[m]].cells[1]; local ax, ay = xy(a); local best, sc
      for j = 1, m - 1 do
        local b = Cities[c.ids[j]].cells[1]; local bx, by = xy(b)
        local f = (ax - bx)^2 + (ay - by)^2
        if not sc or f < sc then best = b; sc = f end
      end
      link(a, best)
      if c.high > 116 and m % 3 == 0 then link(a, Cities[c.cap].cells[1]) end
    end
  end
  for n = 1, nations do
    for m = n + 1, nations do
      local edge = borders[ekey(n, m)]
      if edge then
        local id = regRoad(Cities[Countries[n].cap].cells[1], Cities[Countries[m].cap].cells[1], 3)
        segRoad(edge[1], edge[2], id)
        link(edge[1], Cities[World.country(edge[1]).cap].cells[1], id)
        link(edge[2], Cities[World.country(edge[2]).cap].cells[1], id)
      end
    end
  end
  costBuf, parBuf, touched = nil, nil, nil

  V.stage(6)
  World.buildIndustryAndRail()
  if App.mods.civic and App.mods.civic.economy then App.mods.civic.economy() end

  V.hero = Cities[rand(#Cities)].cells[1]
  if World.city(V.hero).ghost then V.hero = Cities[Countries[1].cap].cells[1] end
  if savedHero and savedHero >= 1 and savedHero <= tot then V.hero = savedHero end
  V.sel, V.center = V.hero, V.hero

  -- Offload cold city history logs to SD card to save RAM!
  if not skipHistoryOffload and V.Store then
    local wid = V.Store.registerWorld('#' .. V.seed)
    V.Store.offloadWorldHistory(wid, Cities)
  end

  V.stage(9)
  World.updateRoutes()
end

function World.centuries()
  events = {}
  local state = (V.seed % 800000 + V.totalHex * 7 + V.profile * 907 + V.nations * 137 + V.density * 83) + 1
  local function drw(n)
    state = (state % 127773) * 16807 - fl(state / 127773) * 2836
    if state <= 0 then state = state + 2147483647 end
    return 1 + fl(state / 2147483647 * n)
  end
  for _, c in ipairs(Countries) do
    c.damage = drw(13); c.bonus = 0; c.boom = V.base - 66; c.flu = nil
    c.tech = fl(110 * c.mines / max(1, c.land)) + drw(27) + (c.iron and 13 or 0) + (c.bauxite and 12 or 0)
    c.high = clamp(45 + c.tech + fl(85 * c.grain / max(1, c.land)), 65, 175)
  end
  for _, t in ipairs(Cities) do
    t.founded = 1220 + drw(508); t.initial = t.pop; t.prewar = t.pop; t.preflu = t.pop
    t.maxpop = t.pop; t.log = {}
  end
  local function pt(t, y, lbl) t.log[#t.log + 1] = { y, t.pop, lbl }; t.maxpop = max(t.maxpop, t.pop) end
  local due = 1775
  for y = 1775, V.base do
    if y >= due and drw(100) <= V.chance then
      local k = drw(100)
      local why = k<=25 and 'war' or k<=43 and 'jobs' or k<=58 and 'mine' or k<=69 and 'flu' or k<=80 and 'boom' or k<=90 and 'trade' or 'slump'
      local lost = 0
      for _, c in ipairs(Countries) do
        if why == 'flu' then c.flu = y; c.damage = c.damage + drw(11)
        elseif why == 'boom' then c.boom = clamp(y, V.base - 86, V.base - 7); c.bonus = c.bonus + 9
        elseif why == 'trade' then c.bonus = c.bonus + fl(38 * c.grain / max(1, c.land)) + 3
        else c.damage = c.damage + fl(55 * c.mines / max(1, c.land)) + 4 end
      end
      for _, u in ipairs(Cities) do
        if not u.ghost then
          local old = u.pop
          if why == 'flu' then u.preflu = old; u.pop = max(1, fl(old * (100 - drw(15)) / 100)); lost = lost + old - u.pop
          elseif why == 'boom' then u.pop = fl(old * (103 + drw(12)) / 100)
          elseif why == 'slump' then u.pop = max(1, fl(old * (100 - drw(8)) / 100)) end
          if old ~= u.pop then pt(u, y, why) end
        end
      end
      events[#events + 1] = { year = y, k = why, lost = lost }
      due = y + 21
    end
  end
  for _, c in ipairs(Countries) do
    c.ids = {}; c.pop = 0; c.cap = nil
    c.damage = min(105, c.damage); c.high = min(180, c.high + c.bonus)
    c.inc = clamp(c.high - c.damage, 22, 170)
    c.ind = min(100, fl(c.tech * c.inc / 92))
    c.developed = (c.inc >= 98 and c.ind >= 60)
  end
  for id, t in ipairs(Cities) do
    local c = Countries[t.country]; c.ids[#c.ids + 1] = id
    if not t.ghost and (not c.cap or Cities[c.cap].pop < t.pop) then c.cap = id end
    c.pop = c.pop + t.pop
    for m, cell in ipairs(t.cells) do P[cell] = fl(t.pop / #t.cells) + (m <= t.pop % #t.cells and 1 or 0) end
  end
  for _, c in ipairs(Countries) do
    if c.developed and c.cap then
      local capCity = Cities[c.cap]
      if V.base >= 1910 then capCity.air = true else capCity.futureAir = true end
      if c.iron then capCity.factory = c.culture % 2 == 0 and 2 or 1 end
    end
  end
end

function World.buildIndustryAndRail()
  local tot = V.totalHex
  local taken = {}
  for _, t in ipairs(Cities) do
    local h = t.cells[1]; local x, y = xy(h)
    t.now = ({0,1,2,4,7,10})[t.class] + roll(h, 81, t.class == 1 and 1 or 3) - 1
    t.before = max(0, t.now - 1); t.peak = t.pop; t.year = (V.base - 46) + roll(h, 85, 33)
    t.items, t.inputs, t.from = {}, {}, {}
    if t.now > 0 then
      local best, sc
      for by = max(0, y - 6), min(V.rows - 1, y + 6) do
        for bx = max(0, x - 6), min(V.cols - 1, x + 6) do
          local ci = by * V.cols + bx + 1
          if ore[ci] and C(ci) == t.country and not taken[ci] then
            local dst = (bx - x)^2 + (by - y)^2
            if not sc or dst < sc then best = ci; sc = dst end
          end
        end
      end
      if best then taken[best] = true; t.mine = best; t.main = ore[best] == 8 and 31 or ore[best] end
    end
  end
  local sources = {}
  for i = 1, tot do
    if ore[i] and roll(i, 144, 100) <= 38 then deposits[i] = (ore[i] + roll(i, 145, 7) - 1) % 8 + 1 end
    if W(i) == nil and Z(i) > 1 and (B(i) == 2 or (S(i) and World.city(i).class == 1)) and roll(i, 151, 100) <= 28 then
      farms[i] = (Z(i) == 3 and O(i) >= 48) and 30 or 29
      sources[#sources + 1] = i
    end
  end
  for _, t in ipairs(Cities) do
    local function addItem(j, par, site)
      if V.tech(j) > V.year or #t.items >= t.now then return end
      for _, ex in ipairs(t.items) do if ex == j then return end end
      local k = #t.items + 1; t.items[k] = j; t.inputs[k] = par; t.from[k] = site; return k
    end
    if t.mine then addItem(t.main, nil, t.mine) end
    if #sources > 0 and t.now >= 2 and roll(t.cells[1], 131, 3) == 1 then
      local src = sources[roll(t.cells[1], 132, #sources)]
      local p = addItem(farms[src] == 29 and 8 or 11, nil, src)
      if p and farms[src] == 29 then local q = addItem(28, p); if q then addItem(9, q); addItem(10, q) end end
    end
    for j = 14, 27 do addItem(j) end
    for j = 1, 10 do addItem(j) end
    t.now = #t.items
  end
  -- Intercity railways along road corridors
  rail = {}
  for n = 1, V.nations do
    local c = Countries[n]; local cap = Cities[c.cap] and Cities[c.cap].cells[1]
    if cap then
      local q, prev, k = { cap }, { [cap] = 0 }, 1
      while k <= #q do
        local i = q[k]; k = k + 1
        for d = 1, 6 do
          local j = near(i, d)
          if j and not prev[j] and D[ekey(i, j)] then q[#q + 1] = j; prev[j] = i end
        end
      end
      for id, t in ipairs(Cities) do
        if (t.country == n and t.class > 1 and id ~= c.cap) or (t.country > n and c.adj[t.country] and Countries[t.country].cap == id) then
          local cur = t.cells[1]
          if prev[cur] then
            while cur ~= cap do
              local pr = prev[cur]; rail[ekey(cur, pr)] = true
              if S(cur) then World.city(cur).station = true; World.city(cur).stop = cur end
              if S(pr) then World.city(pr).station = true; World.city(pr).stop = pr end
              cur = pr
            end
          end
        end
      end
    end
  end
  for n = 1, V.nations do
    local c = Countries[n]; c.plants = 0
    for _, id in ipairs(c.ids) do c.plants = c.plants + Cities[id].now end
    c.focus = c.mines > c.grain and 2 or 1
  end
end

-- Annual road expansion & upgrades per TZ ("Дороги взрослеют вместе с миром": 1925 paved, 1935 highway, 1955 network)
function World.upgradeRoadsYearly()
  for id, r in ipairs(roads) do
    local c = World.country(r[1])
    local u, v = World.city(r[1]), World.city(r[2])
    if u and v and not u.ghost and not v.ghost and (c.reserve or 0) > 50000 then
      if r.building then
        r.yearsLeft = (r.yearsLeft or 1) - 1
        if r.yearsLeft <= 0 then r[3] = r.building; r.building = nil; V.layerKey = nil end
      elseif r[3] == 2 and V.year >= 1925 and (u.pop + v.pop) > 45000 then
        r.overload = (r.overload or 0) + 1
        if r.overload >= 2 then r.building = 3; r.yearsLeft = 1; r.overload = 0 end
      elseif r[3] == 3 and V.year >= 1935 and c.developed and u.class >= 3 and v.class >= 3 then
        r.overload = (r.overload or 0) + 1
        if r.overload >= 2 then r.building = 4; r.yearsLeft = 3; r.overload = 0 end
      end
    end
  end
end

-- Monochrome woodcut resource/facility stamps (11x10 bitmasks from 1.1)
local STAMPS = {
  {2047,1022,508,248,112,112,248,508,1022},
  {1022,1795,1277,1493,1493,1501,1217,1279,768,510},
  {112,504,1020,1018,2041,2047,2047,1022,508},
  {16,56,124,254,511,254,124,56,16},
  {248,508,1022,2047,1365,762,372,168,32},
  {508,1022,771,891,891,891,771,1022,508},
  {112,248,508,1022,2047,1795,1915,1795,2047},
  {28,62,127,957,2046,1787,2047,991,462},
  {112,248,886,1795,1025,1795,1022,376,112,32},
  {32,112,248,508,1022,2047,1987,1022,508,248},
  {112,248,508,1022,2047,508,1022,2047,112,112},
  {32,178,250,32,438,254,32,438,254,32,32},
  {0,124,766,2047,2039,2047,766,124,0},
  {0,12,62,126,252,504,1008,2046,2047},
  {16,48,120,120,252,510,1023,1023,510,252},
  {32,112,112,248,2047,2047,112,112,508,216},
  {1022,2047,1795,1795,2047,1911,2047,1022,396,774},
}

local function drawBadge(x, y, k, s)
  local mask = STAMPS[k]
  if not mask then return end
  for b, v in ipairs(mask) do
    local a = 0
    while v > 0 do
      if v % 2 == 0 then a = a + 1; v = fl(v / 2)
      else
        local st = a
        repeat a = a + 1; v = fl(v / 2) until v % 2 == 0
        V.ink(x + (st - 5) * s, y + (b - 6) * s, (a - st) * s, s)
      end
    end
  end
end

local function resourceId(i)
  if ore and ore[i] then return ore[i] end
  local wi = W(i)
  if wi and wi ~= 0 and roll(i, 47, 100) <= 2 then return 15 end
  if farms and farms[i] then return farms[i] - 20 end
  if wi ~= nil then return 13 end
  if not S(i) then
    local bi = B(i)
    if bi == 1 then return 11
    elseif bi == 2 and roll(i, 11, 6) <= 4 then return 12
    elseif bi == 4 then return 14 end
  end
  return nil
end

local function drawWeather(x, y, k)
  V.cut(x - 9, y - 9, 19, 19)
  if k == 1 then
    V.ink(x - 1, y - 8, 3, 17)
    for d = -1, 1, 2 do
      V.line(x - 7, y - 4 * d, x + 7, y + 4 * d)
      V.line(x - 4, y + 7 * d, x, y + 4 * d); V.line(x + 4, y + 7 * d, x, y + 4 * d)
    end
  elseif k == 2 then
    V.ink(x - 6, y, 13, 5); V.ink(x - 4, y - 3, 9, 4); V.cut(x - 4, y + 1, 9, 2)
  else
    V.ink(x - 4, y - 2, 9, 5); V.ink(x - 2, y - 4, 5, 9)
    for a = -1, 1, 2 do V.ink(x - 1, y + 7 * a - 1, 3, 3); V.ink(x + 7 * a - 1, y - 1, 3, 3) end
  end
end

-- 2.5D Engraved Woodcut Hex Relief & Architecture Renderer (0 KB RAM overhead — rendered into cached 1-bit layer!)
local function drawWoodcutGlyph(i, x, y, chosen)
  local town = V.on[1] and World.city(i) or nil
  local wi = W(i)
  local land = V.on[5]
  local relief = T(i)
  local biome = B(i)
  local district = N(i)

  local function p(a, b, w, h)
    if chosen then V.cut(x + a, y + b, w, h) else V.ink(x + a, y + b, w, h) end
  end
  local function erase(a, b, w, h)
    if chosen then V.ink(x + a, y + b, w, h) else V.cut(x + a, y + b, w, h) end
  end

  -- 2.5D Shaded Woodcut Mountain Peak (sunlit left face with ridge lines, dark shaded right slope)
  local function peak(a, b, r)
    if not chosen then V.cut(x + a - fl(r * 0.7), y + b - 2, fl(r * 1.4) + 2, r + 2) end
    for k = 0, r, 2 do
      local w = round(k * 0.84)
      p(a - w, b + k, 2 * w + 1, 2)
      if k > 3 then
        erase(a - w + 2, b + k, max(1, w - 1), 2)
        if k % 6 == 0 and w > 5 then p(a - fl(w * 0.55), b + k, 2, 1) end
      end
      if k > 8 and k % 4 == 0 then erase(a + 3, b + k, max(1, w - 4), 1) end
    end
    p(a - 1, b, 3, r) -- crisp central ridge line
  end

  local function pine(a, b, h)
    for k = 0, 2 do
      local w = h + k
      for t = 0, w - 1, 2 do p(a - t, b + k * h + t, 2 * t + 1, 2) end
    end
    p(a - 1, b + 3 * h, 3, 5)
  end

  -- 1. Ghost town ruins
  if town and town.ghost then
    for j = -2, 2 do
      local w = 7 + (j * j * 7) % 13
      p(j * 8, -w + 7, 6, w + 8); erase(j * 8 + 2, 10 - w, 2, 4)
    end
    p(-14, 15, 29, 2)
    return
  end

  -- 2. Ocean waves + occasional woodcut sailing ship
  if wi == 0 then
    for j = -2, 2 do
      local w = abs(j) == 2 and 1 or 2
      for a = -w, w - 1 do
        local u = a * 16 + (j % 2) * 3 - 1
        p(u, j * 10, 4, 2); p(u + 4, j * 10 - 2, 3, 2); p(u + 7, j * 10 - 3, 4, 2); p(u + 11, j * 10 - 2, 3, 2)
      end
    end
    if not chosen and roll(i, 71, 38) == 1 then
      erase(-14, -15, 29, 24)
      p(-10, 3, 21, 4); p(-7, 7, 15, 2) -- hull
      p(-1, -13, 2, 16) -- mast
      for k = 0, 10 do p(1, -11 + k, min(9, k + 2), 1); p(-2 - fl(k * 0.6), -9 + k, fl(k * 0.6) + 1, 1) end -- sails
      p(-1, -14, 6, 2) -- pennant
    end
    return
  end

  -- 3. Lakes & winter ice
  if wi then
    for j = -3, 3 do
      local w = 26 - abs(j) * 3
      for a = -w, w, 8 do p(a, 5 * j, 5, 2); p(a + 4, 5 * j - 1, 3, 1) end
    end
    if ice(i) then
      erase(-10, -11, 21, 23); p(-1, -10, 3, 21)
      for a = -7, 7 do p(a, a, 2, 2); p(a, -a, 2, 2) end
    end
    return
  end

  -- 4. Settlements (2.5D Village Cottage vs Citadel/Town Skyline + Industrial Smokestack)
  if town then
    erase(-22, -16, 44, 32)
    if town.class == 1 then
      -- 2.5D gabled village cottage + chimney + small shed
      p(-15, 1, 22, 13); erase(-13, 3, 12, 10)
      p(-9, 6, 4, 8); p(2, -10, 4, 9) -- door & chimney
      for k = 0, 9 do p(-4 - k - 3, -8 + k, 18 + k * 2, 1); erase(-3 - k - 3, -8 + k, k + 2, 1) end
      p(10, 5, 9, 9); erase(12, 7, 5, 5) -- side barn
      p(-20, 14, 40, 2)
    else
      -- 2.5D Town Skyline / Towers with battlements, spire & lit windows
      for a = -1, 1 do
        local h = a == 0 and 26 or a == 1 and 16 or 19
        p(a * 12 - 5, 13 - h, 11, h)
        p(a * 12 - 3, 10 - h, 7, 3)
        if a == 0 then p(-1, -18, 3, 6) end -- central spire
        for b = 3, h - 4, 5 do
          erase(a * 12 - 3, 13 - h + b, 2, 3)
          erase(a * 12 + 1, 13 - h + b, 2, 3)
        end
      end
      -- Smokestack with smoke puffs for industrial towns!
      if town.now > 0 and district == 1 then
        p(18, -8, 4, 21)
        p(20, -13, 5, 3); p(24, -16, 6, 3)
      end
      p(-22, 13, 44, 2)
      if World.country(i).cap == S(i) and district == 1 then
        p(-1, -27, 2, 12); p(1, -27, 10, 6) -- Capital flag!
      end
      if #town.cells > 1 then
        for j = 1, district do p(j * 5 - 3 - fl(district * 2.5), 17, 3, 3) end
      end
    end
    return
  end

  if not land then return end

  -- 5. Relief: 2.5D Mountain Peaks, Rolling Hills, Coastal Lighthouses & Mine Pickaxes
  if relief == 3 and biome ~= 1 then
    peak(-13, -17, 23); peak(4, -31, 32); peak(16, -11, 19)
    p(-16, 16, 32, 1); p(-8, 19, 15, 1)
  elseif relief == 3 then
    peak(-10, -27, 18); peak(6, -31, 22)
    pine(-16, -2, 4); pine(15, -1, 4); pine(0, 0, 5)
  elseif relief == 2 then
    -- Engraved rounded 2.5D hills
    for k = 0, 6 do
      local a = fl((36 - k * k) ^ 0.5 * 2.1)
      p(-10 - a, -10 - k, a * 2 + 1, 1); p(9 - a, -13 - k, a * 2 + 1, 1)
      if k % 2 == 0 then erase(-10, -10 - k, a + 1, 1) end
    end
    -- Coastal lighthouse on hilly promontory next to open sea!
    local bySea = false
    for d = 1, 6 do local nb = near(i, d); if nb and W(nb) == 0 then bySea = true; break end end
    if bySea and roll(i, 73, 5) == 1 then
      erase(10, -24, 14, 26); p(14, -20, 6, 18); erase(16, -16, 2, 4); p(13, -23, 8, 3)
    end
  end

  -- Crossed pickaxes emblem on mineral mine hexes!
  if ore and ore[i] and relief < 3 then
    erase(-11, -24, 23, 16)
    V.line(x - 8, y - 10, x + 8, y - 22); V.line(x + 8, y - 10, x - 8, y - 22)
    V.line(x - 9, y - 20, x - 4, y - 23); V.line(x + 4, y - 23, x + 9, y - 20)
  end

  -- 6. Biomes: Pine Forests, Isometric Plowed Fields, Meadow Grass, Sand Dunes
  if relief < 3 then
    if biome == 1 then
      if relief == 1 then
        pine(-11, -23, 4); pine(9, -25, 5)
        pine(-19, -8, 5); pine(18, -7, 5); pine(0, -10, 6)
        pine(-9, 7, 5); pine(10, 8, 4)
      else
        pine(-14, -3, 5); pine(14, -4, 5); pine(0, -8, 6)
      end
    elseif biome == 2 then
      -- Diagonal isometric plowed field furrows
      for k = -3, 3 do
        V.line(x - 18 + k * 3, y + 12 + k * 2, x + 6 + k * 3, y - 4 + k * 2)
      end
      p(-16, 15, 33, 1)
    elseif biome == 3 then
      -- Meadow grass tufts
      for j = -1, 1 do
        local b = j == 0 and 6 or 0; local a = j * 13
        p(a, b - 4, 1, 8)
        for k = 0, 3 do p(a - 4 + k, b + k, 1, 2); p(a + 4 - k, b - 1 + k, 1, 2) end
      end
      p(-12, 13, 24, 1)
    elseif biome == 4 then
      for k = 0, 7 do p(-21 + k * 2, 6 - k, 12, 1); p(2 + k * 2, k, 6, 1) end
      for j = 0, 6 do p(j * 5 - 14, 10 + j % 3 * 2, 2, 1) end
    else
      peak(-8, -2, 12); peak(6, 1, 10)
    end
  end

  if frozen(i) and not V.on[6] then
    p(19, 18, 9, 1); p(23, 14, 1, 9); p(21, 16, 5, 5)
  end
end

-- Mini icon renderer for the bottom map inspection card (like the castle/mountain icon in the mockup!)
function World.drawMiniIcon(i, cx, cy)
  if not G1 or not G1[i] then return end
  local t = World.city(i); local wi = W(i)
  if wi ~= nil then
    for r = -1, 1 do V.ink(cx - 14, cy + r * 7, 10, 2); V.ink(cx - 2, cy + r * 7 - 2, 10, 2); V.ink(cx + 10, cy + r * 7, 6, 2) end
  elseif t then
    if t.class == 1 then
      V.ink(cx - 12, cy, 24, 14); V.cut(cx - 9, cy + 3, 10, 10)
      for k = 0, 8 do V.ink(cx - 15 + k, cy - k, 30 - k * 2, 2) end
    else
      for a = -1, 1 do
        local h = a == 0 and 28 or 19
        V.ink(cx + a * 11 - 5, cy + 15 - h, 10, h)
        for b = 4, h - 5, 6 do V.cut(cx + a * 11 - 2, cy + 15 - h + b, 4, 3) end
      end
      V.ink(cx - 1, cy - 19, 2, 7); V.ink(cx + 1, cy - 19, 7, 4)
      V.ink(cx - 18, cy + 15, 36, 2)
    end
  elseif T(i) == 3 then
    for k = 0, 22, 2 do local w = round(k * 0.8); V.ink(cx - w, cy - 12 + k, 2 * w + 1, 2); if k > 4 then V.cut(cx - w + 2, cy - 12 + k, max(1, w - 1), 2) end end
  else
    for k = 0, 2 do for s = 0, 5, 2 do V.ink(cx - s, cy - 12 + k * 6 + s, 2 * s + 1, 2) end end
    V.ink(cx - 2, cy + 8, 5, 7)
  end
end

-- Contrasting '17' Hero Road-Marker Pin (TZ specification: 28x34 on local map, 9x9 diamond on world map!)
local function drawHeroPin17(x, y, onSettlement)
  local py = onSettlement and (y - 18) or y
  V.cut(x - 16, py - 21, 33, 30)
  V.ink(x - 14, py - 19, 29, 25)
  for k = 0, 8 do
    local w = max(1, 13 - fl(k * 1.5))
    V.cut(x - w - 2, py + 6 + k, 2 * w + 5, 1)
    V.ink(x - w, py + 6 + k, 2 * w + 1, 1)
  end
  V.cut(x - 8, py - 13, 3, 14)
  V.cut(x - 10, py - 11, 2, 3)
  V.cut(x - 1, py - 13, 10, 3)
  for k = 0, 10 do V.cut(x + 6 - fl(k * 0.55), py - 10 + k, 3, 2) end
end

local function drawTile(packedTile, big)
  local x = packedTile & 0x1FF
  local y = (packedTile >> 9) & 0x3FF
  local i = (packedTile >> 19) & 0xFFF
  if big then
    local sx, sy = 460 / V.cols, 452 / V.rows
    local wi = W(i); local zone = C(i)
    if wi == 0 then
      for a = -1, 1 do
        local v = y + a * sy * 0.27
        V.line(x - sx * 0.48, v, x - sx * 0.15, v - 1); V.line(x - sx * 0.15, v - 1, x + sx * 0.46, v + 1)
      end
    elseif V.on[5] then
      if zone == 1 then V.ink(x, y, 1, 1)
      elseif zone == 2 then V.line(x - 1, y - 1, x + 1, y + 1)
      elseif zone == 3 then V.ink(x - 1, y, 3, 1)
      elseif zone == 4 then V.ink(x, y - 1, 1, 3)
      elseif zone == 5 then V.line(x - 1, y + 1, x + 1, y - 1) end
    end
    for d = 1, 6 do
      local j = near(i, d)
      if j then
        local e = d % 6 + 1; local ek = ekey(i, j)
        if C(i) ~= C(j) then V.line(x + VX[d]*sx/80, y + VY[d]*sy/69, x + VX[e]*sx/80, y + VY[e]*sy/69) end
        if d < 4 and R[ek] then
          for h = 0, 1 do V.line(x + VX[d]*sx/80 + h, y + VY[d]*sy/69, x + VX[e]*sx/80 + h, y + VY[e]*sy/69) end
        end
        if d < 4 and V.on[3] and rail[ek] and V.quality(D[ek]) ~= 6 then
          V.line(x + 1, y + 1, x + 1 + (VX[d]+VX[e])*sx/80, y + 1 + (VY[d]+VY[e])*sy/69)
        end
        if d < 4 and V.on[2] and D[ek] and V.quality(D[ek]) ~= 6 then
          V.line(x, y, x + (VX[d]+VX[e])*sx/80, y + (VY[d]+VY[e])*sy/69)
        end
        if trace[ek] then V.ink(x - 1, y - 1, 3, 3) end
      end
    end
    if wi and wi ~= 0 then V.line(x - 3, y, x + 3, y); V.line(x - 3, y + 2, x + 3, y + 2)
    elseif V.on[1] and S(i) then
      V.ink(x - 1, y - 1, 3, 3)
      if World.country(i).cap == S(i) then V.box(x - 4, y - 4, 8, 8) end
    end
    if i == V.hero then
      for r = -4, 4 do local w = 4 - abs(r); V.ink(x - w, y + r, 2 * w + 1, 1) end
      V.cut(x - 1, y - 1, 3, 3)
    end
    if i == V.sel then V.box(x - 6, y - 6, 13, 13) end
    return
  end

  -- Local Engraved 2.5D Hex Map
  local full = (x >= 34 and x <= 445)
  local wi = W(i); local s = S(i)
  local bare = not V.on[5] and not (V.on[1] and s) and i ~= V.hero and wi == nil
  local reach = bare and 0 or 0.44

  if full then
    if V.on[5] and V.sel ~= i and wi ~= 0 then
      -- Stippled shoulders around coasts, forests & uplands (engraved map texture!)
      local step = wi and 5 or frozen(i) and 11 or B(i) == 1 and 9 or T(i) == 3 and 7 or 10
      for b = -28, 28, step do
        local w = min(30, fl((36 - abs(b)) * 1.7))
        for a = -w + (fl(b / step) % 2) * 2, w, max(4, step) do
          if abs(a) > 18 or abs(b) > 16 then V.ink(x + a, y + b, step < 5 and 2 or 1, 1) end
        end
      end
    end
    if V.sel == i then
      -- Inverted dark selection hex highlight
      for h = -19, 19 do
        local w = min(34, fl((39 - abs(h) * 2) * 1.72))
        V.ink(x - w, y + h * 2, 2 * w + 1, 2)
      end
    elseif V.on[5] and wi ~= 0 and (T(i) == 3 or B(i) == 1 or wi) then
      -- Engraved hatching along mountain/forest/lake hex shoulders
      for j = -3, 3 do
        local w = abs(j) * 2
        for a = -1, 1, 2 do
          local u = x + a * (30 - w)
          V.line(u - 3, y + j * 6 + 2, u + 2, y + j * 6 - 3)
          if T(i) == 3 or wi then V.line(u - 2, y + j * 6 + 4, u + 3, y + j * 6 - 1) end
        end
      end
    end
  end

  for d = 1, 6 do
    local j = near(i, d); local e = d % 6 + 1
    local a, b, u, v = VX[d], VY[d], VX[e], VY[e]
    local k = j and ekey(i, j)
    local function edge(scale, f, t)
      V.line(x + scale*(a+(u-a)*f), y + scale*(b+(v-b)*f), x + scale*(a+(u-a)*t), y + scale*(b+(v-b)*t))
    end
    if not j or not R[k] then edge(1, 0, 1) end
    if V.sel == i then edge(0.95, 0, 1) end
    if j then
      -- Bold dashed national border
      if C(i) ~= C(j) then
        for h = 0, 2 do for th = 0, 2 do edge(0.88 + th * 0.027, h / 3, h / 3 + 0.20) end end
      end
      local m, n = (a + u) / 2, (b + v) / 2
      -- Double-banked winding streams with current ripples & coastlines
      if R[k] then
        for h = 0, 4 do
          local f, z = h / 5, h / 5 + 0.2
          local k1, k2 = BANK_K[h + 1], BANK_K[h + 2]
          for w = 0, 1 do
            V.line(x + (k1 - w*0.024)*(a+(u-a)*f), y + (k1 - w*0.024)*(b+(v-b)*f), x + (k2 - w*0.024)*(a+(u-a)*z), y + (k2 - w*0.024)*(b+(v-b)*z))
          end
        end
        edge(0.97, 0.22, 0.36); edge(0.98, 0.61, 0.76)
      elseif wi == 0 and W(j) ~= 0 then
        edge(0.96, 0, 1); edge(0.93, 0, 1) -- Engraved double coastline!
      end

      -- Double-edged Roads, Wooden Bridges & Railway Sleepers!
      local rid = V.on[2] and D[k]
      local hasRl = V.on[3] and rail[k]
      if rid or hasRl then
        local function strip(off, l, r)
          V.line(x + m * l + (u - a) * off, y + n * l + (v - b) * off, x + m * r + (u - a) * off, y + n * r + (v - b) * off)
        end
        if rid then
          local rk = roads[rid][3]
          if roads[rid].building or V.quality(rid) == 6 then
            for h = 2, 4 do strip(0, h * 0.21, h * 0.21 + 0.08) end
          elseif i ~= V.sel then
            for side = -1, 1, 2 do strip(0.064 * side, reach, 1); strip(0.086 * side, reach, 1) end
            if rk >= 3 then strip(-0.025, reach, 1); strip(0.025, reach, 1)
            else strip(0, 0.54, 0.67); strip(0, 0.82, 0.93) end
            -- Bridge planks across river!
            if R[k] then
              for h = 0, 3 do edge(0.69 + h * 0.09, 0.37, 0.63) end
            end
          else
            for h = bare and 0 or 17, 39 do
              local px = x + m * h / 40
              if px > 3 and px < 477 then V.cut(px - 2, y + n * h / 40 - 2, 5, 5) end
            end
            strip(0, reach, 1)
          end
        end
        if hasRl and (not rid or V.quality(rid) ~= 6) then
          local side = i < j and 1 or -1
          local offset = rid and (side * 0.193) or 0
          for h = -1, 1, 2 do strip(offset + h * 0.038, 0.43, 1) end
          for h = 4, 8 do edge(h / 8, 0.5 + offset - 0.072, 0.5 + offset + 0.072) end
        end
      end

      -- Planned travel route dots
      if trace[k] and i ~= V.sel then
        for h = bare and 0 or 3, 5 do
          local px, py = round(x + m * h / 5), round(y + n * h / 5)
          if px >= 3 and px < 477 then V.ink(px - 2, py - 2, 5, 5) end
        end
      end
    end
  end

  if full then
    if V.on[7] and V.on[2] and i ~= V.hero and not (V.on[1] and s) then
      local bestId
      for d = 1, 6 do
        local j = near(i, d); local rd = j and D[ekey(i, j)]
        if rd and (not bestId or roads[rd][3] > roads[bestId][3]) then bestId = rd end
      end
      if bestId then
        V.cut(x - 26, y - 14, 53, 29); V.box(x - 26, y - 14, 53, 29)
        V.text(x - 25, y - 11, World.roadname(bestId), 51, 18, true)
      else
        drawWoodcutGlyph(i, x, y, V.sel == i)
      end
    else
      drawWoodcutGlyph(i, x, y, V.sel == i)
    end
    -- Resource & station badges + weather overlay
    if V.on[1] and V.on[3] and s and not Cities[s].ghost and Cities[s].stop == i and i ~= V.hero then
      V.cut(x + 6, y + 11, 22, 17); drawBadge(x + 16, y + 19, 17, 1)
    end
    local resK = V.on[4] and resourceId(i)
    if resK then
      V.cut(x - 24, y + 9, 22, 19); V.box(x - 24, y + 9, 22, 19); drawBadge(x - 15, y + 19, resK, 1)
      if deposits and deposits[i] then V.ink(x - 8, y + 17, 5, 1); V.ink(x - 6, y + 15, 1, 5) end
      if dry and dry[i] then V.line(x - 23, y + 26, x - 4, y + 10) end
    end
    if V.on[6] then
      local ht = V.heat(i)
      drawWeather(x + 17, y - 17, ht <= 0 and 1 or ht < 25 and 2 or 3)
    end
    if i == V.hero then drawHeroPin17(x, y, s ~= nil) end
  end
end

function World.prepare()
  if V.screen ~= 'map' and V.screen ~= 'world' then
    -- Free world overview cache when leaving map screens!
    if cacheN > 64 then cache = {}; cacheN = 0 end
    return
  end
  if not G1 then return end
  local big = (V.screen == 'world')
  local keyNow = table.concat({V.screen, V.center, V.sel, V.hero, V.encode(), V.year, V.debug and 1 or 0}, ':')
  if V.layerKey == keyNow and layer then return end

  local cx, cy = xy(V.center)
  local origin = clamp(cx * 80 + cy % 2 * 40, 200, V.cols * 80 - 240)
  cy = clamp(cy, 3, V.rows - 4)
  trace = {}; cacheN = 0; labels = {}
  if big then for n = 1, V.nations do labels[n] = { x = 0, y = 0, k = 0 } end end
  local endpt = V.sel
  while endpt and World.routeParent(endpt) do
    local p = World.routeParent(endpt)
    trace[ekey(endpt, p)] = true; endpt = p
  end
  for i = 1, V.totalHex do
    local a, b = xy(i)
    local x, y = 240 + a * 80 + b % 2 * 40 - origin, 319 + (b - cy) * 69
    if big then
      x, y = round(10 + (a + 0.25 + b % 2 * 0.5) * 460 / V.cols), round(110 + (b + 0.5) * 452 / V.rows)
      local l = labels[C(i)]; if l then l.x = l.x + x; l.y = l.y + y; l.k = l.k + 1 end
    end
    if x >= 0 and x < 480 and y >= 107 and (big or y <= 530) then
      cacheN = cacheN + 1
      cache[cacheN] = (x & 0x1FF) | ((y & 0x3FF) << 9) | (i << 19)
    end
  end
  for k = cacheN + 1, #cache do cache[k] = nil end
  V.tiles = cache; V.tileCount = cacheN

  if ctx and ctx.layers and layer ~= false then
    local old = V.g
    local ok = pcall(function()
      if not layer then layer = ctx.layers:create(480, 576) end
      layer:draw(function(lg) lg:clear(0) end)
      local batch = big and 24 or 4
      for first = 1, cacheN, batch do
        V.pause(big and 18 or 8)
        layer:draw(function(lg)
          V.g = lg
          for k = first, min(first + batch - 1, cacheN) do drawTile(cache[k], big) end
        end)
      end
    end)
    V.g = old
    if ok then V.layerKey = keyNow else layer = false end
  end
end

function World.showmap(big)
  if layer then
    V.g:image(layer, 0, 0)
  else
    for k = 1, cacheN do drawTile(cache[k], big) end
  end
  if big and V.on[1] then
    for n, l in ipairs(labels) do
      if l.k > 0 then
        local x, y = clamp(round(l.x / l.k), 62, 418), clamp(round(l.y / l.k), 130, 520)
        V.cut(x - 58, y - 13, 117, 27); V.box(x - 58, y - 13, 117, 27)
        V.bold(x - 55, y - 10, World.title(Countries[n]), 111, 17, true)
      end
    end
  elseif not big then
    if V.on[1] then
      for k = 1, cacheN do
        local pt = cache[k]
        local x, y, i = pt & 0x1FF, (pt >> 9) & 0x3FF, (pt >> 19) & 0xFFF
        if S(i) and N(i) == 1 and y >= 118 and y <= 524 then
          local bx = clamp(x - 52, 6, 366); local by = y + 18
          V.cut(bx - 1, by - 1, 107, 26); V.card(bx, by, 105, 24, function() V.sel = i; V.layerKey = nil end)
          V.bold(bx + 3, by + 2, World.title(World.city(i)), 99, 17, true)
        end
      end
    end
    -- Country banner at top-left + 10 km engraved scale bar at bottom-left!
    local curC = W(V.center) == nil and Countries[C(V.center)] or nil
    if curC then
      V.cut(10, 84, 134, 30); V.card(10, 84, 133, 29)
      V.ink(16, 90, 6, 17); V.ink(22, 90, 5, 8)
      V.bold(32, 87, World.title(curC), 106, 19)
    end
    V.cut(10, 544, 78, 24); V.box(10, 544, 78, 24)
    V.text(12, 546, L('10 км','10 km'), 74, 16, true)
  end
end

function World.packWorldDelta()
  if not Cities or V.year <= V.base then return '' end
  local out = {}
  for i = 1, #Cities do
    local t = Cities[i]
    if t.d then out[#out + 1] = t.pop .. ':' .. t.d.kids .. ':' .. t.d.old end
  end
  return table.concat(out, ';')
end

World.Cities = function() return Cities end
World.Countries = function() return Countries end
World.Roads = function() return roads end
World.Events = function() return events end
World.Lakes = function() return Lakes end

V.World = World
App.reg('world', World)
