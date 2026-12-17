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
-- d: 1 right, then clockwise. The busiest function of the whole program, so every step counts
local function near(i, d)
  local cols = V.cols
  local y = (i - 1) // cols
  local x = i - 1 - y * cols
  if d == 1 then if x + 1 < cols then return i + 1 end; return end
  if d == 4 then if x > 0 then return i - 1 end; return end
  if d == 3 or d == 5 then x = x + y % 2 - 1 else x = x + y % 2 end
  if x < 0 or x >= cols then return end
  if d < 4 then y = y + 1; if y >= V.rows then return end else y = y - 1; if y < 0 then return end end
  return y * cols + x + 1
end
local function ekey(i, j)
  if i < j then return i * (V.totalHex + 1) + j end
  return j * (V.totalHex + 1) + i
end
World.xy, World.near, World.ekey = xy, near, ekey

function World.road(i, j) return D and D[ekey(i, j)] end
function World.railed(i, j) return rail and rail[ekey(i, j)] end
function World.stream(i, j) return R and R[ekey(i, j)] end
function World.oreAt(i) return ore and ore[i] end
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
  if not G1 or not startHex then Path = {}; return Path end
  for i = 1, V.totalHex do Path[i] = false end -- the same table every time: a new one is a hundred kilobytes
  for i = #Path, V.totalHex + 1, -1 do Path[i] = nil end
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
  V.rng = max(1, V.seed % 2147483647)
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
            local old = j and costBuf[j]
            -- a step costs at least one, so a hex reached this cheaply cannot be improved
            if j and not (old and old <= w + 1) and W(j) == nil and C(j) == ca then
              local key = ekey(i, j)
              local step = D[key] and 1 or ((T(j) == 3 and 5 or T(j)) + (B(j) == 1 and 1 or 0) + (R[key] and 8 or 0))
              local nf = w + step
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
    if i % 32 == 0 then V.pause(4) end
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
  World.buildNets()
  if V.restoredDelta then World.restoreDelta(V.restoredDelta) end
  if V.restored11 then
    for id, r in ipairs(V.restored11) do
      local t = Cities[id]
      if t then t.basePop = t.pop; t.live, t.children, t.seniors = r[1], r[2], r[3] end
    end
  end
  for _, t in ipairs(Cities) do
    if t.futureAir and V.year >= World.airYear() then t.air = true; t.futureAir = nil end
    if t.live then
      for m, cell in ipairs(t.cells) do P[cell] = fl(t.live / #t.cells) + (m <= t.live % #t.cells and 1 or 0) end
    end
  end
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

-- Passenger aviation starts in 1925 (old saves keep the 1910 rule they were generated with)
function World.airYear() return (V.gv or 1) >= 2 and 1925 or 1910 end

function World.cityHex(id) local t = Cities[id]; return t and t.cells[1] end

-- Connected components of the road and rail graphs: t.roadNet / t.railNet (equal = reachable)
function World.buildNets()
  local tot = V.totalHex
  for pass = 1, 2 do
    local seen, net = {}, 0
    for _, t in ipairs(Cities) do
      local start = t.cells[1]
      if pass == 2 then start = t.stop or start end
      if not seen[start] then
        net = net + 1
        local q, k = { start }, 1
        seen[start] = net
        while k <= #q do
          local i = q[k]; k = k + 1
          if k % 16 == 0 then V.pause(4) end
          for d = 1, 6 do
            local j = near(i, d)
            if j and not seen[j] and ((pass == 1 and D[ekey(i, j)]) or (pass == 2 and rail[ekey(i, j)])) then
              seen[j] = net; q[#q + 1] = j
            end
          end
        end
      end
      if pass == 1 then t.roadNet = seen[start] else t.railNet = t.station and seen[start] or nil end
    end
  end
  -- Largest road network: a new hero must never start on a cut-off shore
  local cnt, best = {}, 1
  for _, t in ipairs(Cities) do cnt[t.roadNet] = (cnt[t.roadNet] or 0) + 1 end
  for n, c in pairs(cnt) do if c > (cnt[best] or 0) or (c == cnt[best] and n < best) then best = n end end
  World.mainNet = best
end

-- Re-apply saved population and road upgrades on top of the regenerated world
function World.restoreDelta(raw)
  local pops, rds = raw:match('^([^|]*)|?(.*)$')
  local id = 0
  for tok in pops:gmatch('[^;]+') do
    id = id + 1
    local t, pop = Cities[id], tonumber(tok:match('^(%d+)'))
    if t and pop then t.basePop = t.basePop or t.pop; t.live = pop end
  end
  for tok in (rds or ''):gmatch('[^;]+') do
    local rid, kind, over, bld, yl = tok:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
    local r = roads[tonumber(rid or 0)]
    if r then
      r[3], r.overload = tonumber(kind), tonumber(over)
      if bld ~= '0' then r.building, r.yearsLeft = tonumber(bld), tonumber(yl) end
      r.changed = true
    end
  end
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
    -- Old wounds heal: without this a later start year meant a poorer world (gv 1 keeps old saves intact)
    if (V.gv or 1) >= 2 then
      for _, c in ipairs(Countries) do c.damage = c.damage * 0.985 end
    end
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
    c.damage = fl(min(105, c.damage)); c.high = min(180, c.high + c.bonus)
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
      if V.base >= World.airYear() then capCity.air = true else capCity.futureAir = true end
      if c.iron then capCity.factory = c.culture % 2 == 0 and 2 or 1 end
    end
  end
end

function World.buildIndustryAndRail()
  local tot = V.totalHex
  local taken = {}
  for _, t in ipairs(Cities) do
    V.pause(1)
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
    if i % 32 == 0 then V.pause(4) end
    if ore[i] and roll(i, 144, 100) <= 38 then deposits[i] = (ore[i] + roll(i, 145, 7) - 1) % 8 + 1 end
    if W(i) == nil and Z(i) > 1 and (B(i) == 2 or (S(i) and World.city(i).class == 1)) and roll(i, 151, 100) <= 28 then
      farms[i] = (Z(i) == 3 and O(i) >= 48) and 30 or 29
      sources[#sources + 1] = i
    end
  end
  for _, t in ipairs(Cities) do
    V.pause(1)
    local function addItem(j, par, site)
      if V.tech(j) > V.base or #t.items >= t.now then return end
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
        if k % 16 == 0 then V.pause(4) end
        local i = q[k]; k = k + 1
        for d = 1, 6 do
          local j = near(i, d)
          if j and not prev[j] and D[ekey(i, j)] then q[#q + 1] = j; prev[j] = i end
        end
      end
      for id, t in ipairs(Cities) do
        V.pause(1)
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
    local was = (r.overload or 0) + (r.yearsLeft or 0) * 10 + r[3] * 100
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
    if (r.overload or 0) + (r.yearsLeft or 0) * 10 + r[3] * 100 ~= was then r.changed = true end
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

-- Mini icon renderer for the bottom map inspection card (like the castle/mountain icon in the mockup!)
function World.drawMiniIcon(i, cx, cy)
  if not G1 or not G1[i] then return end
  local t = World.city(i)
  V.pic(W(i) ~= nil and 'sea' or t and (t.class == 1 and 'hut' or 'place') or T(i) == 3 and 'peak' or 'pine', cx, cy)
end

-- Contrasting hero pin: a small person, so it is clear at a glance who stands here
local MAN = { {-1,1},{-2,2},{-2,2},{-1,1},{-3,3},{-4,4},{-4,-4,-2,2,4,4},{-4,-4,-2,2,4,4},{-2,2},{-2,2},{-2,-1,1,2},{-2,-1,1,2},{-2,-1,1,2} }
local manRuns
function World.drawMan(x, y, put, s)
  s = s or 1
  if not manRuns then
    local rows = {}
    for k = 1, #MAN do rows[k] = {}; for j = 1, #MAN[k], 2 do rows[k][j] = MAN[k][j]; rows[k][j + 1] = MAN[k][j + 1] - MAN[k][j] + 1 end end
    manRuns = V.mergeRuns(rows)
  end
  for k = 1, #manRuns do local r = manRuns[k]; put(x + r[1] * s, y + r[2] * s, r[3] * s, r[4] * s) end
end
local function drawHeroPin(x, y, onSettlement)
  if V.follow then return end -- a driver sees the vehicle instead
  local py = onSettlement and (y - 22) or y
  V.cut(x - 13, py - 21, 27, 30)
  V.ink(x - 11, py - 19, 23, 23)
  for k = 0, 8 do
    local w = max(1, 11 - fl(k * 1.3))
    V.cut(x - w - 2, py + 4 + k, 2 * w + 5, 1)
    V.ink(x - w, py + 4 + k, 2 * w + 1, 1)
  end
  World.drawMan(x, py - 15, V.cut)
end

-- ============================================================================
-- MAP RENDERER. The reader carries out about 1024 drawing commands per redraw and silently drops the rest,
-- so everything is built from long polylines (one command each) and the total is kept below MAP_BUDGET.
-- ============================================================================
local MAP_BUDGET, MAX_PTS = 520, 56
-- The middle of the map may wait for a second frame, drawn over the first without clearing it: the reader obeys
-- about a thousand commands per redraw, so two frames carry twice the engraving. MORE is its budget
local MORE_BUDGET, FIRST_BUDGET = 500, 380
local more, flat -- strokes of the second frame; the first frame's strokes when there are no layers
local thin = false -- too little of the budget is left for full forests
local spent = 0

local function stroke(pts)
  if #pts < 4 then return end
  spent = spent + 1
  if V.g.polyline then V.g:polyline(pts)
  else for k = 1, #pts - 3, 2 do V.g:line(pts[k], pts[k + 1], pts[k + 2], pts[k + 3]) end end
end
local function ink(x, y, w, h) spent = spent + 1; V.ink(x, y, w, h) end

-- Cut a segment to the map area; nil when it lies outside
local function clip(x1, y1, x2, y2)
  if x1 >= 0 and x2 >= 0 and x1 <= 479 and x2 <= 479 and y1 >= 0 and y2 >= 0 and y1 <= 575 and y2 <= 575 then
    return fl(x1 + 0.5), fl(y1 + 0.5), fl(x2 + 0.5), fl(y2 + 0.5)
  end
  local t0, t1, dx, dy = 0, 1, x2 - x1, y2 - y1
  for s = 1, 4 do
    local p = s == 1 and -dx or s == 2 and dx or s == 3 and -dy or dy
    local q = s == 1 and x1 or s == 2 and 479 - x1 or s == 3 and y1 or 575 - y1
    if p == 0 then if q < 0 then return nil end
    else
      local r = q / p
      if p < 0 then if r > t1 then return nil elseif r > t0 then t0 = r end
      else if r < t0 then return nil elseif r < t1 then t1 = r end end
    end
  end
  return round(x1 + t0 * dx), round(y1 + t0 * dy), round(x1 + t1 * dx), round(y1 + t1 * dy)
end

-- A pen collects segments in any order and then draws them in as few strokes as it can, going back over
-- its own line when that is cheaper than lifting
local function newPen() return { id = {}, x = {}, y = {}, nb = {}, n = 0 } end
local function vertex(pen, x, y)
  local key = x * 1024 + y
  local v = pen.id[key]
  if not v then v = pen.n + 1; pen.n = v; pen.id[key] = v; pen.x[v], pen.y[v], pen.nb[v] = x, y, {} end
  return v
end
local function seg(pen, x1, y1, x2, y2)
  x1, y1, x2, y2 = clip(x1, y1, x2, y2)
  if not x1 or (x1 == x2 and y1 == y2) then return end
  local a, b = vertex(pen, x1, y1), vertex(pen, x2, y2)
  local na = pen.nb[a]
  for k = 1, #na do if na[k] == b then return end end
  local nb = pen.nb[b]
  na[#na + 1] = b; nb[#nb + 1] = a
end
local function ply(pen, pts) for k = 1, #pts - 3, 2 do seg(pen, pts[k], pts[k + 1], pts[k + 2], pts[k + 3]) end end
local function drawPen(pen)
  local out, nbs = {}, pen.nb
  local function put(v)
    if #out >= MAX_PTS * 2 then
      local x, y = out[#out - 1], out[#out]
      stroke(out); out = { x, y }
    end
    out[#out + 1] = pen.x[v]; out[#out + 1] = pen.y[v]
  end
  -- the next line from here, taken off the lists of both its ends
  local function take(v)
    local l = nbs[v]
    local n = #l
    local w = l[n]
    if not w then return end
    l[n] = nil
    local b = nbs[w]
    local m = #b
    for k = 1, m do if b[k] == v then b[k] = b[m]; b[m] = nil; break end end
    return w
  end
  local function walk(s)
    local st = { s }
    out = {}; put(s)
    while #st > 0 do
      local v = st[#st]
      local w = take(v)
      if w then st[#st + 1] = w; put(w)
      else
        -- dead end: walk back to the last fork
        local k = #st - 1
        while k > 0 and #nbs[st[k]] == 0 do k = k - 1 end
        if k == 0 then break end
        if #st - k <= 24 then for j = #st - 1, k, -1 do put(st[j]) end
        else stroke(out); out = {}; put(st[k]) end
        for j = #st, k + 1, -1 do st[j] = nil end
      end
    end
    stroke(out); out = {}
    V.pause(1)
  end
  -- loose ends first: an open line is then drawn from end to end
  for v = 1, pen.n do if #nbs[v] == 1 then walk(v) end end
  for v = 1, pen.n do while #nbs[v] > 0 do walk(v) end end
end

-- Solid figure from rows {left, right} going down one pixel at a time
local function solid(x, y, rows)
  local pts, flip = {}, false
  for k = 1, #rows do
    local a, b = x + rows[k][1], x + rows[k][2]
    if flip then a, b = b, a end
    flip = not flip
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = a, y + k - 1, b, y + k - 1
    if #pts >= MAX_PTS * 2 then stroke(pts); pts = { b, y + k - 1 } end
  end
  stroke(pts)
end

-- Coasts, rivers and borders run along hex edges; a "raw" line set is rounded off so no hexagon shows through
local function newRaw() return { id = {}, x = {}, y = {}, nb = {}, n = 0 } end
local function rawVertex(r, x, y)
  x, y = round(x), round(y)
  local key = (x + 2048) * 8192 + y + 2048
  local v = r.id[key]
  if not v then v = r.n + 1; r.n = v; r.id[key] = v; r.x[v], r.y[v], r.nb[v] = x, y, {} end
  return v
end
local function rawSeg(r, x1, y1, x2, y2)
  local a, b = rawVertex(r, x1, y1), rawVertex(r, x2, y2)
  if a == b then return end
  local na = r.nb[a]
  for k = 1, #na do if na[k] == b then return end end
  na[#na + 1] = b; r.nb[b][#r.nb[b] + 1] = a
end
-- `put(x1,y1,x2,y2)` receives the rounded pieces; `wob` is the size of the natural unevenness
local function rounded(r, put, wob, steps)
  steps = steps or 3
  for v = 1, r.n do
    if v % 50 == 0 then V.pause(2) end
    local nb, x, y = r.nb[v], r.x[v], r.y[v]
    if #nb == 2 then
      local ax, ay = (x + r.x[nb[1]]) / 2, (y + r.y[nb[1]]) / 2
      local bx, by = (x + r.x[nb[2]]) / 2, (y + r.y[nb[2]]) / 2
      local lx, ly = ax, ay
      for k = 1, steps do
        local t = k / steps
        local px = (1 - t) * (1 - t) * ax + 2 * t * (1 - t) * x + t * t * bx
        local py = (1 - t) * (1 - t) * ay + 2 * t * (1 - t) * y + t * t * by
        if k < steps and wob > 0 then
          local h = (x * 31 + y * 17 + k * 53) % 7 - 3
          px, py = px + h * wob / 3, py + ((h * 5) % 7 - 3) * wob / 3
        end
        put(lx, ly, px, py); lx, ly = px, py
      end
    else
      for k = 1, #nb do put((x + r.x[nb[k]]) / 2, (y + r.y[nb[k]]) / 2, x, y) end
    end
  end
end

-- Engraved trees: light left side, hatched right side. Two neighbours share one stroke along the ground
local function firPts(pts, x, y, h)
  local w = round(h * 0.42)
  local n = #pts
  local function p(a, b) pts[n + 1], pts[n + 2] = a, b; n = n + 2 end
  p(x - w, y - 3); p(x - round(w * 0.35), y - 3 - fl(h / 3)); p(x - round(w * 0.72), y - 3 - fl(h / 3))
  p(x - round(w * 0.2), y - 3 - fl(h * 0.66)); p(x - round(w * 0.45), y - 3 - fl(h * 0.66)); p(x, y - 3 - h)
  local flip = false
  for yy = 2, h, 2 do
    local tier = yy <= h / 3 and yy / (h / 3) * 0.45 or yy <= h * 0.67 and 0.2 + (yy - h / 3) / (h / 3) * 0.52 or 0.35 + (yy - h * 0.67) / (h / 3) * 0.65
    local a, b = x, x + round(w * tier)
    if flip then a, b = b, a end
    flip = not flip
    p(a, y - 3 - h + yy); p(b, y - 3 - h + yy)
  end
  p(x, y - 3); p(x, y)
end
local function oakPts(pts, x, y, s)
  local n = #pts
  local function p(a, b) pts[n + 1], pts[n + 2] = x + round(a * s), y + round(b * s); n = n + 2 end
  p(-1, 0); p(-1, -5); p(-5, -5); p(-7, -8); p(-5, -11); p(-5, -14); p(-1, -16); p(3, -15); p(6, -12); p(7, -8); p(5, -5); p(1, -5)
  p(5, -6); p(6, -8); p(1, -7); p(6, -10); p(5, -12); p(1, -10); p(1, 0)
end
local function trees(list)
  local k = 1
  if thin and #list > 4 then for j = #list, 1, -1 do if j % 3 == 2 then table.remove(list, j) end end end
  while k <= #list do
    local t, n = list[k], list[k + 1]
    local pts = {}
    local pair = n and not (t[4] and n[4]) and abs(n[1] - t[1]) <= 24 and abs(n[2] - t[2]) <= 5
    for j = k, pair and k + 1 or k do
      local u = list[j]
      if u[4] then oakPts(pts, u[1], u[2], u[3] / 15) else firPts(pts, u[1], u[2], u[3]) end
    end
    if #pts <= MAX_PTS * 2 then stroke(pts); k = k + (pair and 2 or 1)
    else
      pts = {}
      if t[4] then oakPts(pts, t[1], t[2], t[3] / 15) else firPts(pts, t[1], t[2], t[3]) end
      stroke(pts); k = k + 1
    end
  end
end

-- A mountain: uneven outline, a broken ridge and hachures running down the dark side.
-- `lim(y)` is the left edge of a nearer mountain
local function mountain(i, x, y, r, wl, wr, lim)
  local function j(k, n) return roll(i, 930 + k + r, n) - 1 end
  local pts = { x - wl, y + r }
  for k = 3, 1, -1 do pts[#pts + 1] = x - round(wl * k / 4) + j(k, 5) - 2; pts[#pts + 1] = y + round(r * k / 4) - j(k + 4, 4) end
  pts[#pts + 1] = x; pts[#pts + 1] = y
  local function edge(yy) return x + (yy - y) * wr / r end
  for k = 1, 4 do
    local yy = y + round(r * k / 4) - (k < 4 and j(k + 8, 4) or 0)
    local xx = round(edge(yy)) + (k < 4 and j(k + 12, 4) - 1 or 0)
    if lim and xx > lim(yy) then break end
    pts[#pts + 1] = xx; pts[#pts + 1] = yy
  end
  stroke(pts)
  pts = {}
  local flip = false
  local rx = x
  for k = 0, r - 5, 3 do
    if k % 9 == 6 then rx = rx - 2 elseif k > 0 then rx = rx + (k % 2 == 0 and 1 or 2) end
    rx = max(x - 2, min(rx, edge(y + k) - 1))
    local len = k < r * 0.35 and r * 0.62 or (r - k) * (0.55 + j(k, 5) / 10)
    local ex, ey = rx, y + k
    while ey - y - k < len and ey < y + r and not (lim and ex + wr / r * 2 > lim(ey + 2)) do ey = ey + 2; ex = ex + wr / r * 1.7 end
    local a, b, c, d = rx, y + k, ex, ey
    if flip then a, b, c, d = c, d, a, b end
    flip = not flip
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = round(a), round(b), round(c), round(d)
  end
  if #pts > MAX_PTS * 2 then for k = #pts, MAX_PTS * 2 + 1, -1 do pts[k] = nil end end
  stroke(pts)
  -- a spur on the light side
  if r > 26 then
    local sx, sy = x - round(wl * 0.45), y + round(r * 0.55)
    stroke({ x - 3, y + round(r * 0.2), x - 5, y + round(r * 0.38), sx + 3, sy - 2, sx + 2, sy + round(r * 0.2), sx - 3, y + round(r * 0.9), sx + 2, sy + round(r * 0.2), sx + 5, y + round(r * 0.86), sx + 3, sy - 2 })
  end
end

local function wave(x, y, half, step, amp)
  local pts, up = {}, false
  for a = -half, half, step do pts[#pts + 1] = x + a; pts[#pts + 1] = y + (up and -amp or 0); up = not up end
  stroke(pts)
end
local function at(x, y, pts)
  local out = {}
  for k = 1, #pts, 2 do out[k] = x + pts[k]; out[k + 1] = y + pts[k + 1] end
  stroke(out)
end
-- A rounded hill with hachures under its crest
local function hill(x, y, w, h)
  local pts = {}
  for k = 0, 8 do
    local t = k / 8
    pts[#pts + 1] = x - w + round(2 * w * t); pts[#pts + 1] = y - round(h * math.sin(3.14 * t) * (1.12 - 0.24 * t))
  end
  for k = 7, 3, -1 do
    local t = k / 8
    local cx, cy = x - w + 2 * w * t, y - h * math.sin(3.14 * t) * (1.12 - 0.24 * t)
    local l = h * (0.25 + 0.09 * (k % 3) + 0.05 * k)
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4], pts[n + 5], pts[n + 6] = round(cx), round(cy), round(cx + 3), round(cy + l), round(cx), round(cy)
  end
  stroke(pts)
end

-- Small bitmap drawn as strokes: neighbouring pixels are joined
local function badge(x, y, k)
  local rows = STAMPS[k]
  if not rows then return end
  local pen = newPen()
  local function on(r, c) local v = rows[r]; return v and c >= 0 and (v >> c) & 1 == 1 end
  for r = 1, #rows do
    for c = 0, 10 do
      if on(r, c) then
        local px, py = x + c - 5, y + r - 6
        if on(r, c + 1) then seg(pen, px, py, px + 1, py) end
        if on(r + 1, c) then seg(pen, px, py, px, py + 1) end
      end
    end
  end
  drawPen(pen)
end

-- Buildings of the map and of the town plan. (x, y) is the left end of the ground line
local Art = {}
function Art.house(x, y, w, h, r, win)
  spent = spent + 1; V.cut(x, y - h, w, h)
  local pts, flip = {}, false
  for k = 0, r do
    local ins = round(k * 0.8)
    local a, b = x - 2 + ins, x + w + 1 - ins
    if flip then a, b = b, a end
    flip = not flip
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = a, y - h - k, b, y - h - k
  end
  stroke(pts)
  local wy = y - fl(h * 0.55)
  stroke({ x, y - h, x, y, x + w - 1, y, x + w - 1, y - h })
  for k = 1, win or 1 do ink(x + round(w * k / ((win or 1) + 1)) - 1, wy - 1, 2, 3) end
end
function Art.block(x, y, w, h, flag)
  spent = spent + 1; V.cut(x, y - h, w, h)
  stroke({ x, y, x, y - h, x + w - 1, y - h, x + w - 1, y, x, y })
  stroke({ x - 1, y - h - 1, x + w, y - h - 1, x + w, y - h - 2, x - 1, y - h - 2 })
  -- dark right side
  local pts, flip = {}, false
  for xx = x + w - 4, x + w - 2 do
    local a, b = y - h, y
    if flip then a, b = b, a end
    flip = not flip
    pts[#pts + 1] = xx; pts[#pts + 1] = a; pts[#pts + 1] = xx; pts[#pts + 1] = b
  end
  stroke(pts)
  for yy = y - h + 4, y - 4, 5 do
    local row = {}
    for xx = x + 3, x + w - 7, 4 do
      row[#row + 1] = { xx, yy }
    end
    if #row > 0 then
      local p2 = {}
      for k = 1, #row do
        local a, b = row[k][1], row[k][2]
        for _, v in ipairs({ a, b, a, b + 2, a, b }) do p2[#p2 + 1] = v end
      end
      if #row == 1 then stroke(p2) else stroke({ row[1][1], yy, row[#row][1] + 1, yy, row[#row][1] + 1, yy + 1, row[1][1], yy + 1 }) end
    end
  end
  if flag then stroke({ x + fl(w / 2), y - h, x + fl(w / 2), y - h - 10, x + fl(w / 2) + 8, y - h - 8, x + fl(w / 2), y - h - 6 }) end
end
function Art.church(x, y, w, h)
  spent = spent + 1; V.cut(x, y - h, w, h)
  stroke({ x, y, x, y - h, x + w, y - h, x + w, y, x, y })
  local rows = {}
  for k = 0, h - 1 do local q = fl(k * (w / 2 + 1) / h); rows[#rows + 1] = { -q, q } end
  solid(x + fl(w / 2), y - 2 * h, rows)
  stroke({ x + fl(w / 2), y - 2 * h, x + fl(w / 2), y - 2 * h - 6, x + fl(w / 2), y - 2 * h - 4, x + fl(w / 2) - 2, y - 2 * h - 4, x + fl(w / 2) + 2, y - 2 * h - 4 })
  ink(x + fl(w / 2) - 1, y - h + 3, 2, 4)
end
function Art.plant(x, y, n, h, smoke)
  local w = n * 10
  spent = spent + 1; V.cut(x, y - h, w, h)
  local pts = { x, y, x, y - h }
  for k = 0, n - 1 do
    local a = x + k * 10
    for _, v in ipairs({ a, y - h - 6, a + 10, y - h }) do pts[#pts + 1] = v end
  end
  pts[#pts + 1] = x + w; pts[#pts + 1] = y; pts[#pts + 1] = x; pts[#pts + 1] = y
  stroke(pts)
  for k = 0, n - 1 do
    local a = x + k * 10
    stroke({ a + 1, y - h, a + 1, y - h - 5, a + 3, y - h, a + 3, y - h - 4, a + 5, y - h })
  end
  stroke({ x + 3, y - 5, x + w - 3, y - 5, x + w - 3, y - 3, x + 3, y - 3 })
  ink(x + w - 7, y - h - 17, 4, 17)
  if smoke then stroke({ x + w - 5, y - h - 19, x + w - 2, y - h - 22, x + w + 2, y - h - 21, x + w + 4, y - h - 24, x + w + 9, y - h - 23, x + w + 12, y - h - 26, x + w + 18, y - h - 25, x + w + 11, y - h - 24, x + w + 8, y - h - 21, x + w + 3, y - h - 20, x + w, y - h - 19, x + w - 4, y - h - 18 }) end
end
Art.stroke, Art.solid, Art.ink, Art.at, Art.trees, Art.hill = stroke, solid, ink, at, trees, hill
World.Art = Art

-- Towns are woodcuts: {middle, ground, strokes, white ground under them}
local TOWNS = {
  v1 = { 39, 42, 'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd', 'L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.' },
  v2 = { 39, 42, 'E?G?G@E@EAGAGBEBECHC@C@D?DIDIEJEAEAFKFKGLGBGCGCHLHIHIICICNFN<N<H=H=G=H<H<NENEJENCNCIGIGJGIIIIJVJVKWKJKKKKLWLWMXMLMLNYNYO YOZOMONONQ[QNQNVHVKVKWMWMXLXLYMYMZLZL[M[M]K]K^L^G^I^I_J_J`I`IaJaJ^K^K]L]LVNVNQPQPWOWWWSWSXPXPYQYQZPZP[Q[Q]P]P^Q^Q_P_P`O` O`R`RaOaObRbR`Q`QWRWRTRWTWTRTWVWVVVWPWPQRQRRRQVQVRVQXQXTVTXTXVXQZQZS[S[T[SZSZPPP _BhBhCiC^C`C`DjDjEkE`EaEaFlFlGbGbHmHbHbMZMlMhMhNfNfOhOhPfPfQkQ^Q^R]RlRlSmS_S_TnTnU`U`VoVaVaWaVcVcWpWpXbXbYqYbYbaXapaXaXX XXXa]a]`^`^_]_]^^^^]]]]adadZdafaf]fahahZhajaj_jalal]j]l]lZlananZnapapZpababYfYfZfYjYjZjQhQhMZMZG[G[F[GZGZMdMdIdMfMfKfMhM hMhIhMjMjIjMlMlIlMbMbHfHfI TCTDUDUESESFTFTGUGUHVHSH 0D4D4E5E3E4E4F5F5G4G4H5H5I4I4J5J3J3K4K/K1K1L2L2M1M1N2N ^I_I_J^J^K_K ?J@J@K?K?L@L 3P>P>Q?Q2Q4Q4R@R@SAS4S5S5TATAUBU5U6U6V6U8U8VCVCW7W7XDX7X7`.`C`.`.W.`2`2_3_3^2^2]3]3[2[2`9`9Y9`;`;[;`=`=Y=`?`?Y?`A`AYA`C` C`CYC`7`7X;X;Y FPFU IRKRKSISJSJT 0e4e 9e=e BeFe KeOe TeXe ^ebe geke', 'E:+.0@d./Fg.1Ld..Rk..Xl.._k.0ed,' },
  v3 = { 39, 42, 'k4k5l5j5j6l6l7i7i8k8k9h9h:g:j:i:i;g;g<f<i<h<h=c=c>f>f?a?a@g@gAaAaBgBgCiC`C`DbDbE_E_FaFaG^G^H]HaHaI]I]J[JaJ^J^K[K[L^L]L]M ]M]J`J`KaKaL`L`P`CdCdDkDkEmEdEdFgFgGdGdHgHgIhIdIdJhJhKdKdLhLhMdMdNhNhOdOdPhPhQiQaQdQdEiEiFoFoGpGkGmGmHpHoHoIoFmFmEkEkDiD iDiCgCg@f@f=h=h>h=d=d< X8X9Z9Z:]:W:X:X;_;_<a<Z<]<]=a=`=`>_> 6@6A7A7B5B5C6C6E7E5E5F8F8G9G4G4H4G6G6H7H7I8I5I5J4J8J8K1K5K5L6L6M5M5K2K2J HCQCQDRDGDIDIESESFTFIFJFJGUGUHKHKIVIKIKNDNUNDNDHEHEGEHDHDNMNMJMNONOLONQNQJQNSNSJSNUNUJUNKNKIOIOJ =E=F>F<F<G=G=I>I<I<J?J>J>K=K=L<L?L?M@M9M9N:N:O9O9P=P1P1Q0Q>Q>R?R2R2S@S@T3T3UAU4U4V4U6U6VBVBW5W5XBX5X5`,`B`,`,W,`0`0_1_1^ 1^0^0]1]1[0[0`7`7Y7`9`9[9`;`;Y;`=`=^=`?`?[=[?[?Y?`A`A_B_B^A^A]B]B[A[AZBZBYAYA`5`5X9X9Y9X=X=Y=P:P:M<M<N=N=M:M:L9L GJHJHKGKGLHL QP^P^Q_QPQRQRR`R`SaSRSSSSTaTaUbUSUTUTVTUVUVVcVcWUWUXdXUXU`L`c`L`L^L`W`WYW`Y`Y[Y`[`[Y[`^`^^^````[^[`[`Y``b`b_c_c^b^b]c]c[ c[b[bZcZcYbYb`U`UXYXYYYX^X^Y mTnTnUpUpVqVoVpVpWqWqXrXpXpYrYqYqZpZp[q[o[o]p]k]m]m^n^n_m_m`n`n]m]m[l[ HWJWJXKXIXJXJYKYKZJZJ[K[K]I]I^J^E^G^G_H_H`G`GaHa PYQYQZPZP[Q[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd', 'X4<.W:;.5@a.1Fh.0Lb.,Rn.,Xo.,_k.' },
  t1 = { 39, 42, 'V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@n@nAoAcAdAdBoBoCpCeCeDqDqEfEfFrFqFqGpGqGqIdIeIeJpJpKqKfKfLrLrMsMgMhMhOtOhOhRhOjOjPlPlQjQjRlRkRkSjSjTnTbTbUaUoUoVpVcVcW cWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rc rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOnOnRnOpOpPpOrOrPsPsQrQrRsRpRrRrSsSsTrTrUsUsVrVrNsNjNjOhOhHbHoHcHcGbG .B.C-C-D bBbCaCaD AECECFBF `E`K KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q `N`T 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP cPePeQcQdQdR [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_', 'T4..B:B.,@n.,Fo.2Lk.-Ro.)Xt.)_s.' },
  t2 = { 39, 42, 'G=Q=Q>F>F?E?Q?E?EFE?K?K@Q@N@NAKAKBJBNBNCQCKCKDJDQDQEJEJFGFQFHFHEGEHEHCICGCGBHBHFJFJDKDKCPCPBQBQAPA Y?d?d@e@Y@Z@ZAeAeBfB[B[CgCgD]D]EgE]E]K_KVKVDVK_K_F_K]K]EaEaF 6@?@?A@A6A7A7B@B@CAC8C8DBDBE9E9FCF=F=G=F?F?K@K XAXBWBWC 5B5C4C4D kBqBqCrCjCjDjClClDsDlDlElDnDnEtEtFnFpFpGuGqGqHqGsGsHtHtIsIsJtJtKsKsLtLpLqLqJ .C0C0D1D/D0D0E1E1F0F0H/H;H/H/I+I-I-J.J-J-K-I/I/H1H1I=I<I<J2J3J3K=K=L>L3L4L4M?M5M5O@O5O5V6V-V-N-V5V5O7O7U7O9O9P9O;O;R;O=O =O=P=O?O?R=R?R?N7N XFZFZGXGYGYH GHPHPIGIGJPJ cHnHnIbIbJaJnJaJaRaJjJjKnKkKkLjLjMkMkNjNnNnOjOjPnPkPkQjQjRnRnSjSjTnTnUjUjVnVmVmWjWkWkXlXlRmRmQnQnRkRkNmNmMnMnLmL EKELCLTLTMVMAMBMBNUNBNBPAPEPEQAQARERCRCSASATET:T:U9UFUFVGV;V;WHWHXIX<X=X=YIY>Y>[I[>[>c5cJc5c5Z6Z6Y6Z5Z5c9c9b:b:a9a9`:`:_ :_9_9c@c@]@cBcB_BcDcD]DcFcFaFcHcH_F_H_H]HcJcJ_Jc>c>[B[B]B[F[F]FZIZ@Z@[>[>TATAPBPBNUNUWRWSWSPSWUWUMTMTLRLRK cMdMdNcN fMgMgNfN 0P2P2Q0Q1Q1R HPIPIQHQHRIRISHSHTITIUHUIUIV LPLV OPPPPQOQORPRPSOSOTPTPUOUPUPV cQdQdRcR fQgQgRfR YTeTeUfUXUZUZVgVgWhWZW[W[XiXiYjY]Y^Y^[k[^[^cTcjcTcTZUZUYUZTZTcXcXbYbYaXaX`Y`Y_X_Xc`c`]`cbcb_bcdcd]dcfcfafchch_f_h_h]hcjc jcj]jc^c^[b[b]b[f[f]fZjZ`Z pWtWtXuXsXtXtYuYuZtZt[u[u]t]t^u^s^s_t_o_q_q`r`raqaqbrb OXQXQYRYPYQYQZRZR[Q[Q]R]R^P^P_Q_L_N_N`O`OaNaNbOb 0f4f 9f=f BfFf KfOf TfXf ^fbf gfkf', 'E:G..@o.+Fs.-Lp.-Rp.5Xi.5_h.0ed,' },
  t3 = { 39, 42, 'v3v4u4u5v5v8u8v8v; V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 r5s5r5r7t7p7p8q8p8p9o9p9p;q;q<u<r<r=p=q=q@r@rAqAqBrBrCqCqDrDrEqEqFrFrGqGqHrHrIqIqJrJrKqKqLrLpLpMrMrNnNnOsO_O_U_OjOjPkPkQ kQlQiQiRlRkRkSjSjTnTbTbUaUoUoVpVcVcWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_ n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOsOsWsOdOdN_N_M`M_M_KaKaLbLbMcMbMbLaLaK_K_J_OfOfNhNgNgM gMfMfKhKhLhKfKfJfOjOjNlNlMjMjLlLlKkKkJlJjJjIlIlHjHjGlGlFjFjElElDjDjClClBjBjAlAl@n@j@n@nAn@l@l?k?k>j>j=k=k<m<m=n=n>o>m>m; m;l;m;m:n: B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@h@hAcAdAdBhBhCeCeDhDhEfEfFhFfFfGfFhFhG .B.C-C-D bBbCaCaD AECECFBF KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP aRdRaRaS nRqRqSpS [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_', 'v.).T4J.B:].,@o.,Fo.2Lj.-Ro.)Xt.)_s.' },
  c1 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0_2P2P9L9L>R>R=R>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8 E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(..<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  c2 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_DZDZEYEYD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._. _.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(I.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  c3 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_D_EYEYF]FZFZGYGYH_H_IYIYH]H]G]H_H_F_HZHZD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7 ]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3 G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5s5d5d6c6r6c6cIc6l6l7o7n7n8l8l9p9m9m:l:l;k;l;l=m=m>q>q?l?m?mBqBqCmCmDqDoDoEmEmFqFqGmGmHnHnImIsInInJmJmKnKnLmLmMnMnN nNlNlOnOnPjPjQoQZQZSZQoQoRsRsSuSoSoTrTrUpUpVrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pdrdr`rdtdtcucubtbtaua uau`t`t_u_u^t^tdndn]r]r^rSuSuNvNqNqQqNsNsOsMqMvMuMuLqLqKtKtJqJqNuNuSsSsQsRoRoQ`Q`PZPZO[OZOZM]M]N^N^O_O^O^N]N]MZMZLZQbQbP bPdPcPcObObMdMdNdMbMbLbQfQfPhPhOfOfNhNhMgMgLhLfLfKhKhJfJfIhIhHfHfGhGhFfFfEhEhDfDfChChBiBfBfAeAiAgAg@f@f?g?g>i>e>i>i?j?j@ j@k@i@i>f>f=e=e>h>h=i=i<j<i<i>g>gQjQjPlPlNmNmFqFqEqFoFo@oBqBq@qBmBm=l=l6q6q7r7r9v9r9r:q:r:r=r5s5s4v4 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH .H.I/I.I.J 1H1I2I1I1J 6L7L7M6M 9L:L:M9M 9P:P:Q9Q gThThUgU jTmTkTkUjU VUbUbVcVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f] f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(I.<.K.,4s.,:o.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  c4 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0U0U+W+W*U*Z*Z)[)U)U(W(W+U+U2P2P9L9L>R>R=R>I>I<G<G; G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(F.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  gh = { 39, 42, 'I<I=H=H?G?G@F@FAGAFAFS NANBOBMBOBOEPEPFOFPFPHQHQIRIPIPJQJQS .F.Q 3F3G2G2H1H1I TFUFTFTHVHUHUITITJSJTJTR jFjGiGjGjHkHkIlIlJkJlJlQ JHKHKIJIJJKJKKJK bHcHbHbIaIaJ`J`KaK_K_L`L_L_Q 7K9K9M:M:N9N:N:Q 2L3L3M2M2N3N3O2O dMeMeNdNdOeOePdP ?PBPAPAQ@Q 9T9U8U8V9V8V8W7W7X6X6Y7Y6Y6a VTVa fUfa ^V_V_W`W]W]XZXZYZX]X]W`W`XaXaYbYbZcZ AWAXBX?X?Y<Y<Z=Z;Z;[<[<];];^<^<Y?Y?XBXBYCYCZEZE[F[D[E[E]F]Fa ]Z^Z^[][]]^]^^]^ ._1_0_0`/` N`Q`P`PaOa k`n`m`mala 2e5e >eAe JeMe VeYe cefe', 'G:+.F@3..Fg..Lg.7RW.6XX.._i.2e],' },
  mh = { 5, 5, '-(-).),),*+*/*/+0+*+*,),1,1-)-)11110-0-/1/1.-.', '' },
  mt = { 8, 7, '2)3)3*4*1*1+0+5+5,0,0-5-5.0.0/1/10)0)181)1)4*4*5)58584,4,38382,2,5*5*4)4)13130505/4/411110.0./*/+/+.-.,.,-', '' },
  mc = { 10, 9, '2(2,5,/,/-5-/-//2/2050/0/25253/3/55556/6/85859/9/:5:5828272848475758/8/525242545445455/5/222212242415152/2/0404/5/5.4.40 40202. 7/</<07072<2<37375<5<67678<8<9797:<:<8:8:7:8<8<7<87875:5:4:5<5<4<57572:2:1:2<2<1 (1-1-2(2(4-4-5(5(7-7+7+8(8(:-:+:+9+:-:-8-:(:(7+7+6+7-7-6-7(7(4+4+3+4-4-3', '' },
}
local function townPic(name, x, y)
  local d = TOWNS[name]
  local function num(b) return b - (b > 92 and 41 or 40) end
  for k = 1, #d[4], 4 do
    local p, q, w, h = d[4]:byte(k, k + 3)
    local l = x + num(p) - d[1]
    local r = min(480, l + num(w)); l = max(0, l)
    if r > l then spent = spent + 1; V.cut(l, y + num(q) - d[2], r - l, num(h)) end
  end
  for w in d[3]:gmatch('%S+') do
    local t = { w:byte(1, -1) }
    for k = 1, #t, 2 do t[k], t[k + 1] = clamp(num(t[k]) - d[1] + x, 0, 479), num(t[k + 1]) - d[2] + y end
    stroke(t)
  end
end
-- which picture a place gets: its size, its industry and its own turn of chance, the same every time
local function townName(i, t)
  if t.ghost then return 'gh' end
  local plant, r = t.now > 0 and N(i) == 1, roll(i, 77, 6)
  if t.class == 1 then return 'v' .. (r % 3 + 1) end
  if t.class == 2 then return plant and 't3' or 't' .. (r % 2 + 1) end
  if World.country(i).cap == S(i) and N(i) == 1 then return 'c4' end
  return plant and r > 2 and 'c3' or 'c' .. (r % 2 + 1)
end
-- Grown towns take many hexes. When engravings for all of them do not fit, the suburbs are drawn smaller first, then plainly:
-- what is over the limit the reader would drop without a word, and that could be the hero
local plainness = 0
local function townLevel(i, t, lv)
  if lv == 4 and not t.ghost and i ~= V.hero and (t.class == 1 or N(i) == 1) then return t.class >= 3 and 't1' or nil end -- small places become plain signs
  if t.ghost or t.class == 1 or lv == 0 or i == V.hero then return townName(i, t) end
  if N(i) == 1 then return lv < 3 and townName(i, t) or 't3' end
  if lv == 1 then return 't' .. (roll(i, 77, 6) % 2 + 1) end
  if lv == 4 and roll(i, 78, 5) % 5 < 2 then return false end -- the last resort: a part of the suburbs is left out
end
local function choosePlainness(left)
  for lv = 0, 4 do
    local n = 0
    for k = 1, cacheN do
      local x, i = cache[k] & 0x1FF, (cache[k] >> 19) & 0xFFF
      local t = V.on[1] and World.city(i)
      if t and (x >= 26 and x <= 453 or i == V.hero) then
        local name = townLevel(i, t, lv)
        if name then local d = TOWNS[name]; local _, c = d[3]:gsub('%S+', ''); n = n + c + #d[4] // 4 elseif name == nil then n = n + (t.class > 1 and 24 or 9) end
      end
    end
    plainness = lv
    if n <= left then return end
  end
end
local function drawTown(i, x, y, t)
  local name = not V.mapLite and townLevel(i, t, plainness)
  if name then townPic(name, x, y); return elseif name == false and not V.mapLite then return end
  -- the plain map: one small sign and the name
  if t.ghost then at(x, y, { -8,6, -8,-4, -3,0, 0,-7, 4,-1, 8,-5, 8,6, -8,6 }); return end
  local big = t.class > 1
  V.pic(big and 'place' or 'hut', x, y); spent = spent + (big and 24 or 9)
end

-- Relief and nature. `busy` = a road crosses the hex, so its middle stays free
local function drawNature(i, x, y, busy)
  local wi = W(i)
  local function r(k, n) return roll(i, 900 + k, n) - 1 end
  if wi == 0 then
    local a, b = r(1, 24) - 12, r(2, 16) - 8
    at(x + a, y - 14 + b, { -12,1, -8,-1, -4,1, 0,-1, 4,1, 8,-1, 12,1 }); at(x - a, y + 12 + b, { -8,1, -4,-1, 0,1, 4,-1, 8,1 })
    if roll(i, 71, 30) == 1 then
      at(x, y - 4, { -13,4, 14,3, 10,10, -9,10, -13,4, 0,4, 0,-17, 10,-2, 1,-2, 1,-15, 0,-17, -8,0, -1,0 })
      at(x, y - 4, { -9,6, 10,6, 9,8, -8,8 })
    end
    return
  elseif wi then
    for k = -2, 2 do local l = 24 - math.abs(k) * 5 + r(k + 5, 6); at(x + r(k + 9, 8) - 4, y + k * 8, { -l,0, l,0 }) end
    if ice(i) then at(x, y, { -8,-8, 8,8, 0,0, 8,-8, -8,8, 0,0, 0,-11, 0,11, 0,0, -11,0, 11,0 }) end
    return
  end
  local relief, biome = T(i), B(i)
  local cold = Z(i) == 1
  if busy then
    if relief == 3 then mountain(i, x - 20, y - 30, 20, 13, 13); mountain(i, x + 21, y + 4, 19, 13, 13)
    elseif biome == 1 then
      trees({ { x - 27, y - 8, 14, not cold and r(1, 3) == 0 }, { x - 14, y - 19, 14 }, { x + 14, y - 18, 15 }, { x + 27, y - 8, 13, not cold and r(2, 3) == 0 }, { x - 24, y + 22, 14 }, { x + 23, y + 23, 14 } })
    elseif relief == 2 then hill(x - 18, y - 12, 13, 9); hill(x + 18, y + 20, 13, 8)
    elseif biome == 2 then at(x, y, { -34,-12, -18,-21, -14,-18, -30,-9, -26,-6, -10,-15 }); at(x, y, { 10,22, 26,13, 30,16, 14,25, 10,22 })
    elseif biome == 3 then trees({ { x - 20, y - 12, 13, true }, { x + 22, y + 22, 13, true } }) end
    return
  end
  if relief == 3 then
    local f = r(3, 3)
    if f == 0 then
      local mx, my = x + 18, y - 8
      mountain(i, x - 9, y - 38, 48, 24, 25, function(yy) return yy < my and 999 or mx - (yy - my) * 15 / 30 end)
      mountain(i, mx, my, 30, 15, 17)
    elseif f == 1 then
      local mx, my = x - 14, y - 14
      mountain(i, mx, my, 36, 20, 20)
      mountain(i, x + 14, y - 34, 30, 13, 18)
      stroke({ x + 8, y + 4, x + 14, y - 2, x + 20, y + 5, x + 28, y + 14, x + 20, y + 7, x + 23, y + 14, x + 16, y + 3, x + 17, y + 12 })
    else
      mountain(i, x, y - 40, 34, 18, 20)
      mountain(i, x - 19, y - 2, 26, 15, 14); mountain(i, x + 18, y, 25, 14, 15)
    end
    if biome == 1 then trees({ { x - 6, y + 29, 12 }, { x + 5, y + 33, 12 }, { x + 30, y + 22, 11 } }) end
  elseif biome == 1 then
    local list = {}
    local rows = relief == 2 and { { -12, 2, 24 }, { 4, 4, 18 }, { 19, 4, 18 }, { 33, 2, 18 } } or { { -24, 2, 18 }, { -9, 4, 18 }, { 6, 4, 18 }, { 20, 4, 18 }, { 33, 2, 18 } }
    if relief == 2 then hill(x - 12, y - 20, 18, 12); hill(x + 17, y - 16, 15, 10) end
    for q, rw in ipairs(rows) do
      for k = 1, rw[2] do
        local tx = x + (k - (rw[2] + 1) / 2) * rw[3] + (q % 2 == 0 and 4 or -4) + r(q * 7 + k, 5) - 2
        list[#list + 1] = { round(tx), y + rw[1] + r(q * 5 + k, 5) - 2, 13 + r(q * 3 + k, 4), not cold and r(q * 11 + k, 4) == 0 }
      end
    end
    trees(list)
  elseif relief == 2 then
    hill(x + 4, y - 12, 22, 13); hill(x - 16, y + 8, 19, 12); hill(x + 18, y + 12, 18, 11)
    if biome == 3 then trees({ { x - 4, y + 27, 12, true }, { x - 28, y - 8, 12, true } })
    elseif biome == 2 then at(x, y, { -18,20, 12,20, 8,23, -14,23, -10,26, 6,26 }) end
  elseif biome == 2 then
    -- patchwork of fields: every parcel is ploughed its own way
    local function parcel(ox, oy, w, h, dir, step)
      local pts, flip = {}, false
      local function q(u, v) return round(x + ox + u + v * 0.45), round(y + oy + v - u * 0.22) end
      local function p(u, v) local a, b = q(u, v); pts[#pts + 1] = a; pts[#pts + 1] = b end
      p(0, 0); p(w, 0); p(w, h); p(0, h); p(0, 0)
      for k = step, (dir and w or h) - 1, step do
        local a, b = dir and k or 0, dir and 0 or k
        local c, d = dir and k or w, dir and h or k
        if flip then a, b, c, d = c, d, a, b end
        flip = not flip
        p(a, b); p(c, d)
      end
      stroke(pts)
    end
    local f = r(4, 2) == 0
    parcel(-34, -12, 26, 17, f, 4); parcel(-4, -20, 30, 18, not f, 3); parcel(-24, 10, 22, 17, not f, 99); parcel(3, 3, 25, 18, f, 5)
    if r(5, 3) == 0 then Art.house(x - 18, y + 20, 10, 6, 5) else trees({ { x - 14, y + 24, 12, true }, { x - 33, y + 8, 11, true } }) end
  elseif biome == 3 then
    for k = 0, 4 do at(x + ({ -24, 4, 24, -10, 15 })[k + 1] + r(k, 7) - 3, y + ({ -10, -20, -6, 12, 18 })[k + 1] + r(k + 6, 6) - 3, { -5,-3, -2,2, -2,-5, 0,2, 2,-5, 3,2, 6,-3 }) end
    if r(8, 3) > 0 then trees({ { x - 18, y + 26, 13, true }, { x + 3, y + 2, 14, true } }) end
  elseif biome == 4 then
    for k = 0, 2 do
      local dx, dy = x + ({ -8, 8, -10 })[k + 1], y + ({ -16, 2, 20 })[k + 1]
      at(dx, dy, { -24,5, -14,-1, -5,-5, 2,-4, 5,1, 12,4, 22,5, 12,4, 5,1, 9,-2, 2,-4, 6,-4, -5,-5, 0,-1, -1,3, 5,1 })
    end
  else
    for k = 0, 3 do
      local dx, dy, s = x + ({ -18, 12, -6, 22 })[k + 1], y + ({ -6, -14, 20, 14 })[k + 1], 1 + r(k + 3, 2) * 0.3
      local pts = {}
      for _, v in ipairs({ -10,4, -8,-4, -2,-9, 5,-7, 9,-1, 10,4, -10,4, 2,4, 1,-2, -2,-9, 1,-2, 5,-7, 4,0, 7,-4, 6,2, 9,-1, 8,4 }) do pts[#pts + 1] = round(v * s) end
      at(dx, dy, pts)
    end
  end
end

-- Roads and railways run from edge to edge through the middle of a hex, rounded off; towns keep their square free
local function hexPaths(list, x, y, town)
  local out = {}
  if town then
    for k = 1, #list do local a, b = list[k][1], list[k][2]; out[k] = { { a, b }, { a + (x - a) * 0.3, b + (y - b) * 0.3 } } end
    return out
  end
  local function bend(p, q)
    local pts = {}
    for k = 0, 4 do
      local t = k / 4
      pts[k + 1] = { (1 - t) ^ 2 * p[1] + 2 * t * (1 - t) * x + t * t * q[1], (1 - t) ^ 2 * p[2] + 2 * t * (1 - t) * y + t * t * q[2] }
    end
    return pts
  end
  if #list == 1 then return { { list[1], { x, y } } } end
  out[1] = bend(list[1], list[2])
  local mid = out[1][3]
  for k = 3, #list do out[k - 1] = { list[k], mid } end
  return out
end
local function offset(pts, o)
  local out = {}
  for k = 1, #pts do
    local a, b = pts[max(1, k - 1)], pts[min(#pts, k + 1)]
    local ux, uy = b[1] - a[1], b[2] - a[2]
    local len = max(0.1, (ux * ux + uy * uy) ^ 0.5)
    out[#out + 1] = pts[k][1] - uy / len * o; out[#out + 1] = pts[k][2] + ux / len * o
  end
  return out
end
-- Points every `gap` pixels along the path with the direction across it
local function along(pts, gap, fn)
  local left = gap / 2
  for k = 1, #pts - 1 do
    local ax, ay, bx, by = pts[k][1], pts[k][2], pts[k + 1][1], pts[k + 1][2]
    local len = ((bx - ax) ^ 2 + (by - ay) ^ 2) ^ 0.5
    local d = left
    while d < len do
      local t = d / len
      fn(ax + (bx - ax) * t, ay + (by - ay) * t, -(by - ay) / len, (bx - ax) / len)
      d = d + gap
    end
    left = d - len
  end
end

-- Only the middle of the map may wait for the second frame: near the edges it would cover the bars and buttons
local function middle(x, y) return y >= 140 and y <= 530 and not (x > 380 and y > 280) and not (x < 100 and y > 500) and not (x < 150 and y < 160) end

local function drawLocal()
  local grid, river, road, rails, line, water = newPen(), newPen(), newPen(), newPen(), newPen(), newPen()
  local rawRiver, rawCoast, rawLine, sea = newRaw(), newRaw(), newRaw(), {}
  local seen, busy = {}, {}
  local function to(pen) return function(a, b, c, d) seg(pen, a, b, c, d) end end
  for k = 1, cacheN do
    local pt = cache[k]
    local x, y, i = pt & 0x1FF, (pt >> 9) & 0x3FF, (pt >> 19) & 0xFFF
    local rd, rl, weak, heavy = {}, {}, {}, nil
    if k % 6 == 0 then V.pause(2) end
    for d = 1, 6 do
      local j, e = near(i, d), d % 6 + 1
      local key = j and ekey(i, j)
      local x1, y1, x2, y2 = x + VX[d], y + VY[d], x + VX[e], y + VY[e]
      -- only the corners of the hexes are marked: enough to aim at, and the land stays visible
      if W(i) ~= 0 then
        local ux, uy = (x2 - x1) / 46, (y2 - y1) / 46
        seg(grid, x1, y1, x1 + ux * 4, y1 + uy * 4); seg(grid, x2, y2, x2 - ux * 4, y2 - uy * 4)
      end
      if j and not seen[key] then
        seen[key] = true
        if R[key] then rawSeg(rawRiver, x1, y1, x2, y2) end
        if (W(i) == nil) ~= (W(j) == nil) then
          rawSeg(rawCoast, x1, y1, x2, y2)
          local wx, wy = x, y
          if W(i) == nil then wx, wy = x + VX[d] + VX[e], y + VY[d] + VY[e] end
          for q = 1, 2 do
            local px, py = q == 1 and x1 or x2, q == 1 and y1 or y2
            local kk = (px + 2048) * 8192 + py + 2048
            local s = sea[kk] or { 0, 0, px, py }; sea[kk] = s
            s[1], s[2] = s[1] + (wx - px) / 46, s[2] + (wy - py) / 46
          end
          sea[#sea + 1] = { x1, y1, x2, y2 }
        elseif C(i) ~= C(j) and W(i) == nil and W(j) == nil then rawSeg(rawLine, x1, y1, x2, y2) end
      end
      if j then
        local rid, isRail = V.on[2] and D[key], V.on[3] and rail[key]
        local mx, my = (x1 + x2) / 2, (y1 + y2) / 2
        if rid then
          if roads[rid].building or V.quality(rid) == 6 then weak[#weak + 1] = { mx, my }
          else rd[#rd + 1] = { mx, my }; if roads[rid][3] >= 3 then heavy = true end end
        end
        if isRail then rl[#rl + 1] = { mx, my } end
        if rid or isRail then busy[i] = true end
      end
    end
    local town = V.on[1] and S(i)
    if #weak > 0 then
      for _, p in ipairs(hexPaths(weak, x, y, town)) do
        along(p, 8, function(a, b, nx, ny) seg(road, a - ny * 2, b + nx * 2, a + ny * 2, b - nx * 2) end)
      end
    end
    if #rd > 0 then
      for _, p in ipairs(hexPaths(rd, x, y, town)) do
        if V.mapLite then ply(road, offset(p, 0)); ply(road, offset(p, 1)) else ply(road, offset(p, 2.5)); ply(road, offset(p, -2.5)) end
        if heavy and not V.mapLite then ply(road, offset(p, 0)) end
      end
    end
    if #rl > 0 then
      for _, p in ipairs(hexPaths(rl, x, y, town)) do
        local o = #rd > 0 and 8 or 0
        local last
        local side = {}
        local q = offset(p, o)
        for h = 1, #q, 2 do side[#side + 1] = { q[h], q[h + 1] } end
        last = side[1]
        along(side, 6, function(a, b, nx, ny)
          seg(rails, last[1], last[2], a, b); seg(rails, a, b, a + nx * 3, b + ny * 3); seg(rails, a, b, a - nx * 3, b - ny * 3)
          last = { a, b }
        end)
        seg(rails, last[1], last[2], side[#side][1], side[#side][2])
      end
    end
  end
  rounded(rawRiver, function(a, b, c, d) seg(river, a - 1, b - 1, c - 1, d - 1); seg(river, a + 1, b + 1, c + 1, d + 1) end, 3)
  rounded(rawCoast, function(a, b, c, d) seg(line, a, b, c, d); seg(line, a, b + 1, c, d + 1) end, 2.5)
  rounded(rawLine, function(a, b, c, d)
    local nx, ny = (d - b) * 0.12, (a - c) * 0.12
    seg(grid, a, b, a + (c - a) * 0.6, b + (d - b) * 0.6); seg(grid, a + nx, b + ny, a + (c - a) * 0.6 + nx, b + (d - b) * 0.6 + ny)
  end, 0)
  -- water lines along the shore, as on old engraved maps
  for q = 5, V.mapLite and 0 or 15, 5 do
    local r = newRaw()
    for _, s in ipairs(sea) do
      local a, b = sea[(s[1] + 2048) * 8192 + s[2] + 2048], sea[(s[3] + 2048) * 8192 + s[4] + 2048]
      local la, lb = max(0.3, (a[1] ^ 2 + a[2] ^ 2) ^ 0.5), max(0.3, (b[1] ^ 2 + b[2] ^ 2) ^ 0.5)
      rawSeg(r, a[3] + a[1] / la * q, a[4] + a[2] / la * q, b[3] + b[1] / lb * q, b[4] + b[2] / lb * q)
    end
    rounded(r, q == 15 and function(a, b, c, d) if fl(a + b) % 3 > 0 then seg(water, a, b, c, d) end end or to(water), 1)
  end
  drawPen(line); drawPen(river); drawPen(road); drawPen(rails); drawPen(grid); drawPen(water)

  local hx, hy, hs, late = nil, nil, nil, {}
  local whole = V.twoPass and FIRST_BUDGET + MORE_BUDGET or MAP_BUDGET
  if not V.mapLite then choosePlainness(whole - 150 - spent) end
  for k = 1, cacheN do
    local pt = cache[k]
    local x, y, i = pt & 0x1FF, (pt >> 9) & 0x3FF, (pt >> 19) & 0xFFF
    local t = V.on[1] and World.city(i)
    if k % 8 == 0 then V.pause(2) end
    if t and x >= 26 and x <= 453 and i ~= V.hero then if V.twoPass and i ~= V.sel and middle(x, y) then late[#late + 1] = k else drawTown(i, x, y, t) end end
    if t and i == V.hero then drawTown(i, x, y, t) end
    if V.Great and x >= 34 and x <= 445 then V.Great.mark(i, x, y, at) end
    -- a flag over every town where the hero owns, works or is awaited
    if t and N(i) == 1 and x >= 26 and x <= 440 and V.Town and V.person and #V.Town.tags(S(i)) > 0 then
      spent = spent + 1; V.cut(x + 19, y - 37, 17, 20); ink(x + 21, y - 36, 2, 20); ink(x + 23, y - 36, 11, 8)
    end
    if i == V.sel then
      for q = 0.94, 0.84, -0.05 do
        local pts = {}
        for d = 1, 7 do local e = (d - 1) % 6 + 1; pts[#pts + 1] = clamp(round(x + VX[e] * q), 0, 479); pts[#pts + 1] = round(y + VY[e] * q) end
        stroke(pts)
      end
    end
    if i == V.hero then hx, hy, hs = x, y, t end
    for d = 1, 6 do
      local j = near(i, d)
      if j and i < j and trace[ekey(i, j)] then
        local ux, uy = VX[d] + VX[d % 6 + 1], VY[d] + VY[d % 6 + 1]
        for h = 1, 3 do
          local px, py = round(x + ux * h / 4), round(y + uy * h / 4)
          if px > 3 and px < 476 then ink(px - 2, py - 2, 5, 5) end
        end
      end
    end
  end

  -- Decoration comes last and stops at the budget: roads, towns and the hero are never lost.
  -- The hexes are taken in a scattered order, so a shortage never leaves the lower half of the map empty
  local room = ((V.follow and 540 or whole) - spent) / max(1, cacheN)
  thin = room < 10
  local jump = 1
  for _, q in ipairs({ 17, 19, 23 }) do if cacheN % q ~= 0 then jump = q; break end end
  -- the chosen hex is drawn first and in full; when the budget grows short, the rest get one quiet sign each instead of nothing
  local top = V.follow and 540 or V.twoPass and math.max(FIRST_BUDGET, spent + 40) or MAP_BUDGET
  local first, hero, order, inner = nil, nil, {}, {}
  for k = 1, cacheN do local i = (cache[k] >> 19) & 0xFFF; if i == V.sel then first = k end; if i == V.hero then hero = k end end
  order[1] = first; if hero and hero ~= first then order[#order + 1] = hero end
  -- only the middle may wait for the second frame: near the edges it would cover the bars and buttons
  for n = 1, cacheN do
    local k = (n * jump) % cacheN + 1
    if k ~= first and k ~= hero then
      local pt = cache[k]; local x, y = pt & 0x1FF, (pt >> 9) & 0x3FF
      if V.twoPass and middle(x, y) then inner[#inner + 1] = k else order[#order + 1] = k end
    end
  end
  local edge = #order
  for _, k in ipairs(inner) do order[#order + 1] = k end
  local rec2, pages2, g1 = nil, nil, V.g
  local function second() -- the towns of the middle open the second frame
    rec2, pages2 = World.recorder(); V.g = rec2; spent = 0; top = MORE_BUDGET
    for _, k in ipairs(late) do V.pause(2); local pt = cache[k]; local i = (pt >> 19) & 0xFFF; drawTown(i, pt & 0x1FF, (pt >> 9) & 0x3FF, World.city(i)) end
  end
  for n = 1, #order do
    if n % 4 == 0 then V.pause(2) end
    local k = order[n]
    if n > edge and not rec2 and (late[1] or spent >= top and V.twoPass) then second() end
    if spent >= top and (rec2 or not V.twoPass or n > edge) then break end
    local pt = cache[k]
    local left = (rec2 or not V.twoPass) and #order - n + 1 or n <= edge and edge - n + 1 or 0
    local lite = V.mapLite or n > 1 and top - spent < left * 3
    local x, y, i = pt & 0x1FF, (pt >> 9) & 0x3FF, (pt >> 19) & 0xFFF
    local town = V.on[1] and S(i)
    if x >= 34 and x <= 445 then
      local res = V.on[4] and resourceId(i)
      if res then
        local bx, by = town and x - 24 or x, town and y + 18 or y
        badge(bx, by, res)
        if deposits and deposits[i] then at(bx + 10, by, { -3,0, 3,0, 0,0, 0,-3, 0,3 }) end
        if dry and dry[i] then at(bx, by, { -9,8, 9,-8 }) end
      elseif V.on[5] and not town and i ~= V.hero and lite then
        -- one quiet sign for a hex instead of a drawing
        local ox = busy[i] and 20 or 0
        if W(i) == 0 then if i % 3 == 0 then at(x, y, { -8,1, -4,-1, 0,1, 4,-1, 8,1 }) end
        elseif W(i) then at(x, y, { -14,0, 14,0 })
        elseif T(i) == 3 then at(x - ox, y - ox / 2, { -12,9, -1,-10, 11,9, 4,-2, 1,4, -1,-10 })
        elseif B(i) == 1 then trees({ { x - ox - 6, y + 8, 13 }, { x - ox + 7, y + 9, 12 } })
        elseif T(i) == 2 then at(x - ox, y + 4, { -12,3, -6,-3, 1,-4, 7,-1, 12,3 })
        elseif B(i) == 5 then at(x - ox, y + 4, { -11,5, -7,-3, -1,-6, 5,-2, 9,5, -11,5 })
        elseif B(i) == 4 then at(x - ox, y + 2, { -12,3, -4,-1, 4,2, 12,-1 })
        elseif B(i) == 3 then trees({ { x - ox, y + 8, 12, true } }) end
      elseif V.on[5] and not town and i ~= V.hero and not (V.Great and V.Great.busy(i)) then
        drawNature(i, x, y, busy[i])
      end
      if town and V.on[3] and Cities[town] and Cities[town].stop == i and not Cities[town].ghost and not res then badge(x + 25, y + 20, 17) end
      if V.on[7] and V.on[2] and busy[i] and not town and i ~= V.hero then
        local best
        for d = 1, 6 do
          local j = near(i, d); local rd = j and D[ekey(i, j)]
          if rd and (not best or roads[rd][3] > roads[best][3]) then best = rd end
        end
        if best then spent = spent + 3; V.cut(x - 26, y - 11, 53, 23); V.box(x - 26, y - 11, 53, 23); V.text(x - 25, y - 9, World.roadname(best), 51, 16, true) end
      end
      if V.on[6] then
        local ht = V.heat(i)
        if ht <= 0 then at(x + 20, y - 20, { -6,0, 6,0, 0,0, -3,-5, 3,5, 0,0, 3,-5, -3,5 })
        elseif ht < 25 then at(x + 20, y - 20, { -8,3, -8,-1, -4,-2, -2,-6, 3,-6, 5,-2, 8,-1, 8,3, -8,3 })
        else at(x + 20, y - 20, { -3,-3, 3,-3, 3,3, -3,3, -3,-3, -6,-6, -3,-3, 3,-3, 6,-6, 3,-3, 3,3, 6,6, 3,3, -3,3, -6,6 }) end
      end
    end
  end
  if late[1] and not rec2 then second() end
  if rec2 then more = pages2; V.g = g1 end
  V.pause(2)
  if hx and hx > 16 and hx < 463 then drawHeroPin(hx, hy, hs) end
end

local function drawOverview()
  local sx, sy = 460 / V.cols, 452 / V.rows
  local coast, border, river, road, rails, lake = newPen(), newPen(), newPen(), newPen(), newPen(), newPen()
  local rc, rb, rr = newRaw(), newRaw(), newRaw()
  local cols, rows, all = V.cols, V.rows, V.totalHex
  local function pos(i) local a, b = (i - 1) % cols, (i - 1) // cols; return 10.001 + (a + 0.25 + b % 2 * 0.5) * sx, 110.001 + (b + 0.5) * sy end
  local ex, ey = {}, {}; for d = 1, 4 do ex[d], ey[d] = VX[d] * sx / 80, VY[d] * sy / 69 end
  local showRoads, showRails = V.on[2], V.on[3]
  for i = 1, all do
    if i % 60 == 0 then V.pause(4) end
    local a, b = (i - 1) % cols, (i - 1) // cols
    local x, y = 10.001 + (a + 0.25 + b % 2 * 0.5) * sx, 110.001 + (b + 0.5) * sy
    local g = G2[i]
    local wi, ci = (g >> 15) & 0x3F, g & 0xF
    for d = 1, 3 do
      local e = d + 1
      -- the neighbours to the right and below, as near() gives them
      local j
      if d == 1 then if a + 1 < cols then j = i + 1 end
      elseif b + 1 < rows then local c = a + b % 2 - (d == 3 and 1 or 0); if c >= 0 and c < cols then j = (b + 1) * cols + c + 1 end end
      if j then
        local key = i * (all + 1) + j
        local h = G2[j]
        local wj = (h >> 15) & 0x3F
        local shore = (wi == 0) ~= (wj == 0)
        local line = not shore and wi == 0 and wj == 0 and ci ~= h & 0xF
        if shore or line or R[key] then
          local x1, y1, x2, y2 = x + ex[d], y + ey[d], x + ex[e], y + ey[e]
          if shore then rawSeg(rc, x1, y1, x2, y2) elseif line then rawSeg(rb, x1, y1, x2, y2) end
          if R[key] then rawSeg(rr, x1, y1, x2, y2) end
        end
        local way, track = showRoads and D[key], showRails and rail[key]
        local qx, qy = x + ex[d] + ex[e], y + ey[d] + ey[e]
        if way and V.quality(way) ~= 6 then
          seg(road, x, y, qx, qy); seg(road, x, y, x, y + 1); seg(road, x, y + 1, qx, qy + 1)
        end
        if track then
          seg(rails, x + 2, y + 3, qx + 2, qy + 3)
          local mx, my = (x + qx) / 2 + 2, (y + qy) / 2 + 3
          if V.totalHex <= 1200 then seg(rails, mx, my, mx - (qy - y) * 0.2, my + (qx - x) * 0.2) end
        end
      end
    end
    if wi > 1 then seg(lake, x - sx / 3, y, x + sx / 3, y) end
  end
  local st = V.totalHex > 1200 and 2 or 3
  rounded(rc, function(a, b, c, d) seg(coast, a, b, c, d); seg(coast, a, b + 1, c, d + 1) end, 1, st)
  rc = nil; drawPen(coast); coast = nil; drawPen(road); road = nil -- every pen is let go as soon as it has drawn
  local dash = 0
  rounded(rb, function(a, b, c, d) dash = dash + 1; if dash % 3 > 0 then seg(border, a, b, c, d); seg(border, a + 1, b, c + 1, d) end end, 0, 2)
  rb = nil; drawPen(border); border = nil
  rounded(rr, function(a, b, c, d) seg(river, a, b, c, d) end, 1, st)
  rr = nil; drawPen(river); river = nil
  drawPen(lake); drawPen(rails); lake, rails = nil, nil
  local traced = next(trace) ~= nil
  for k = 1, cacheN do
    local pt = cache[k]
    local x, y, i = pt & 0x1FF, (pt >> 9) & 0x3FF, (pt >> 19) & 0xFFF
    if V.on[1] and S(i) and N(i) == 1 then
      local big = World.city(i).class >= 3
      ink(x - (big and 3 or 2), y - (big and 3 or 2), big and 7 or 5, big and 7 or 5)
      if World.country(i).cap == S(i) then spent = spent + 1; V.box(x - 6, y - 6, 13, 13) end
    end
    if k % 100 == 0 then V.pause(3) end
    if traced then for d = 1, 3 do local j = near(i, d); if j and trace[ekey(i, j)] then ink(x - 1, y - 1, 4, 4) end end end
    if i == V.hero then V.cut(x - 10, y - 27, 21, 22); V.ink(x - 9, y - 26, 19, 18); World.drawMan(x, y - 24, V.cut); solid(x, y - 8, { {-5,5},{-4,4},{-3,3},{-2,2},{-1,1},{0,0} }) end
    if i == V.sel then spent = spent + 1; V.box(x - 8, y - 8, 17, 17) end
  end
  -- Waves along whole rows of sea, then mountains and forests
  for b = 1, V.rows - 1, 2 do
    local pts = {}
    V.pause(2)
    for a = 0, V.cols do
      local i = a < V.cols and 1 + a + b * V.cols
      if i and W(i) == 0 and spent < MAP_BUDGET then
        local x, y = pos(i)
        local n = #pts
        pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = round(x - sx * 0.25), round(y + 1), round(x + sx * 0.25), round(y - 1)
        if #pts >= MAX_PTS * 2 then stroke(pts); pts = {} end
      else stroke(pts); pts = {} end
    end
  end
  if V.on[5] then
    local every = max(1, fl(V.totalHex / 700))
    for n = 1, V.totalHex do
      if spent >= (V.follow and 540 or MAP_BUDGET) then break end
      local i = (n * 37) % V.totalHex + 1
      if n % 60 == 0 then V.pause(3) end
      if W(i) == nil and not S(i) and roll(i, 5, every) == 1 then
        local x, y = pos(i); x, y = round(x), round(y)
        if T(i) == 3 then stroke({ x - 5, y + 4, x - 1, y - 4, x + 5, y + 4, x + 2, y - 1, x + 1, y + 3, x, y - 2 })
        elseif B(i) == 1 then stroke({ x - 3, y + 3, x - 3, y - 3, x - 5, y + 1, x - 1, y + 1, x - 3, y - 3 }); stroke({ x + 3, y + 5, x + 3, y - 1, x + 1, y + 3, x + 5, y + 3, x + 3, y - 1 })
        elseif T(i) == 2 and i % 2 == 0 then stroke({ x - 5, y + 2, x - 2, y - 1, x + 2, y - 1, x + 5, y + 2 }) end
      end
    end
  end
end

function World.prepare()
  if V.screen ~= 'map' and V.screen ~= 'world' then
    -- Free world overview cache when leaving map screens!
    if cacheN > 64 then cache = {}; cacheN = 0 end
    more, flat = nil, nil
    return
  end
  if not G1 then return end
  local big = (V.screen == 'world')
  local keyNow = table.concat({V.screen, V.center, V.sel, V.hero, V.encode(), V.year, V.debug and 1 or 0, V.follow and V.follow.key or 0}, ':')
  if V.layerKey == keyNow and (layer or flat) then return end

  local cx, cy = xy(V.center)
  local origin = clamp(cx * 80 + cy % 2 * 40, 200, V.cols * 80 - 240)
  cy = clamp(cy, 3, V.rows - 4)
  trace = {}; cacheN = 0; labels = {}
  if big then for n = 1, V.nations do labels[n] = { x = 0, y = 0, k = 0 } end end
  local endpt = V.sel
  if V.follow then
    endpt = nil
    for k = V.follow.at, #V.follow.path - 1 do trace[ekey(V.follow.path[k], V.follow.path[k + 1])] = true end
  end
  while endpt and World.routeParent(endpt) do
    local p = World.routeParent(endpt)
    trace[ekey(endpt, p)] = true; endpt = p
  end
  for i = 1, V.totalHex do
    if i % 200 == 0 then V.pause(3) end
    local a, b = xy(i)
    local x, y = 240 + a * 80 + b % 2 * 40 - origin, 319 + (b - cy) * 69
    if big then
      x, y = round(10 + (a + 0.25 + b % 2 * 0.5) * 460 / V.cols), round(110 + (b + 0.5) * 452 / V.rows)
      local l = labels[C(i)]; if l then l.x = l.x + x; l.y = l.y + y; l.k = l.k + 1 end
    end
    if x >= 0 and x < 480 and y >= 107 and (big or y <= (V.follow and 470 or 530)) then
      cacheN = cacheN + 1
      cache[cacheN] = (x & 0x1FF) | ((y & 0x3FF) << 9) | (i << 19)
    end
  end
  for k = cacheN + 1, #cache do cache[k] = nil end
  V.tiles = cache; V.tileCount = cacheN

  local old = V.g
  local ok, err = pcall(function()
    local rec, pages = World.recorder()
    V.g, spent, more, flat = rec, 0, nil, nil
    V.twoPass = not big and not V.follow and not V.mapLite and (V.hostFilm or ctx and ctx.after) and true or nil
    if big then drawOverview() else drawLocal() end
    V.g = old
    if layer == nil and ctx and ctx.layers then
      local made, l = pcall(function() return ctx.layers:create(480, 576) end)
      layer = made and l or false
    end
    if layer then layer:draw(function(lg) lg:clear(0); World.replay(lg, pages) end) else flat = pages end
  end)
  V.g = old
  if ok then V.layerKey, V.mapAgain = keyNow, nil
  elseif V.full and V.full(err) and not V.mapAgain then V.mapAgain = true; V.clean(); return World.prepare()
  elseif V.full and V.full(err) then V.mapAgain = nil; V.err = L('Карте не хватило памяти. Нажмите ещё раз.', 'Not enough memory for the map. Tap again.')
  else error(err, 0) end
end

-- The strokes are worked out first, where breaks are possible, and kept as numbers: x, y and a mark (0 = the line
-- goes on, 1 = a new line, 2 = a box, 3 = a filled box, 4 = a text), in pages of 512. As tables they took a megabyte
function World.recorder()
  local pages, page, n = {}, nil, 0
  local function add(v)
    if not page or n == 512 then page = {}; pages[#pages + 1] = page; n = 0 end
    n = n + 1; page[n] = v
  end
  local function at(x, y, mark)
    x, y = (x + 512.5) // 1 | 0, (y + 512.5) // 1 | 0
    add((x < 0 and 0 or x > 2047 and 2047 or x) | (y < 0 and 0 or y > 2047 and 2047 or y) << 11 | mark << 22)
  end
  return {
    polyline = function(_, p) for k = 1, #p - 1, 2 do at(p[k], p[k + 1], k == 1 and 1 or 0) end; V.pause(#p > 60 and 2 or 0) end,
    rect = function(_, x, y, w, h, f) at(x, y, (f or 0) ~= 0 and 3 or 2); at(w, h, 0); if (f or 0) ~= 0 then add(f) end end,
    line = function(_, a, b, c, d) at(a, b, 1); at(c, d, 0) end,
    text = function(_, x, y, t, f) at(x, y, 4); add(t); add(f or 0) end,
  }, pages
end

-- ...and drawn all at once: inside layer:draw the firmware waits, so there are no calls per point here
function World.replay(lg, pages)
  local line, m, args, need = nil, 0, nil, 0
  local function done()
    if m == 4 or not lg.polyline then for q = 1, m - 3, 2 do lg:line(line[q], line[q + 1], line[q + 2], line[q + 3]) end else lg:polyline(line) end
    line = nil
  end
  for a = 1, #pages do
    local page = pages[a]
    for k = 1, #page do
      local v = page[k]
      if need > 0 then -- the rest of a box or a text
        args[#args + 1] = v; need = need - 1
        if need == 0 then
          local mark, x, y = args[1], args[2], args[3]
          if mark == 4 then if args[5] == 0 then lg:text(x, y, args[4]) else lg:text(x, y, args[4], args[5]) end
          else
            local w, h = (args[4] & 2047) - 512, (args[4] >> 11 & 2047) - 512
            if mark == 3 then lg:rect(x, y, w, h, args[5]) else lg:rect(x, y, w, h) end
          end
        end
      elseif v < 4194304 then line[m + 1] = (v & 2047) - 512; line[m + 2] = (v >> 11) - 512; m = m + 2
      else
        if line then done() end
        local mark, x, y = v >> 22, (v & 2047) - 512, (v >> 11 & 2047) - 512
        if mark == 1 then line = { x, y }; m = 2 else args = { mark, x, y }; need = mark == 2 and 1 or 2 end
      end
    end
  end
  if line then done() end
end

-- The second frame: the middle of the map is drawn over the first one, then the town names again on top
function World.askMore()
  if not more or V.dry or V.screen ~= 'map' then return end
  V.mapMore = true
  if not V.hostFilm and ctx and ctx.after then
    pcall(function() return ctx:after(60, function() if V.mapMore then V.mapGo = true; if ctx.invalidate then ctx:invalidate() end end end) end)
  end
end
-- The second frame. With a layer the middle goes into the layer itself and the whole page is drawn anew:
-- the frame then does not depend on what the screen still holds, and later taps need no second frame at all.
-- Without a layer the middle is drawn over the first frame, as before.
function World.drawMore(g)
  V.mapMore = nil
  if not more or V.screen ~= 'map' then return false end
  if layer then
    local m = more; more = nil
    local ok = pcall(function() layer:draw(function(lg) World.replay(lg, m) end) end)
    if ok then return false end
    more = m
  end
  V.g = g; World.replay(g, more); World.names(true)
  return true
end

function World.showmap(big)
  if layer then V.g:image(layer, 0, 0) elseif flat then World.replay(V.g, flat) end
  World.names(false, big)
end

-- Names of countries or towns over the map; again=true only draws them, the buttons are there already
function World.names(again, big)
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
          local by = y + 18; local bx = clamp(x - 52, 6, by > 298 and 314 or 366) -- not under the side buttons
          V.cut(bx - 1, by - 1, 107, 26); V.card(bx, by, 105, 24, not again and function() V.sel = i; V.layerKey = nil end or nil)
          V.bold(bx + 3, by + 2, World.title(World.city(i)), 99, 17, true)
        end
      end
    end
    if again then return end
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

-- The same map under way: the vehicle is in the middle, the road ahead is marked
function World.travel(path, at, plane)
  local s, c, l, h, n = V.screen, V.center, V.sel, V.hero, V.hitCount
  local i = path[at]
  V.screen, V.center, V.sel, V.hero = 'map', i, i, i
  V.follow = { path = plane and {} or path, at = at, key = (plane and 'p' or 'r') .. at .. '.' .. path[#path] }
  local ok, e = pcall(function() World.prepare(); if not V.dry then World.showmap(false) end end)
  V.screen, V.center, V.sel, V.hero, V.follow, V.hitCount = s, c, l, h, nil, n
  if not ok then error(e, 0) end
  if V.dry then error('ready', 0) end
  local cx, cy = xy(i)
  local origin = clamp(cx * 80 + cy % 2 * 40, 200, V.cols * 80 - 240)
  cy = clamp(cy, 3, V.rows - 4)
  return function(k) local a, b = xy(k); return 240 + a * 80 + b % 2 * 40 - origin, 319 + (b - cy) * 69 end
end

-- A way along the roads from one hex to the first one that suits
function World.roadPath(from, ok)
  local q, prev, k = { from }, { [from] = 0 }, 1
  while k <= #q do
    local i = q[k]; k = k + 1
    if i ~= from and ok(i) then local out = {}; while i ~= 0 do out[#out + 1] = i; i = prev[i] end; return out end
    for d = 1, 6 do local j = near(i, d); if j and not prev[j] and D[ekey(i, j)] then q[#q + 1] = j; prev[j] = i end end
  end
end
function World.layRail(path)
  for k = 1, #path do
    local i = path[k]
    if k > 1 then rail[ekey(i, path[k - 1])] = true end
    local t = World.city(i); if t and not t.ghost then t.station = true; t.stop = t.stop or i end
  end
  World.buildNets(); V.layerKey = nil
end
function World.paveRoad(path, kind)
  for k = 2, #path do local r = roads[D[ekey(path[k], path[k - 1])]]; if r and r[3] < kind then r[3] = kind; r.building = nil; r.changed = true end end
  V.layerKey = nil
end
function World.packWorldDelta()
  if not Cities or V.year <= V.base then return '' end
  local out, rds = {}, {}
  for i = 1, #Cities do
    local t = Cities[i]
    out[i] = string.format('%d', t.live or t.pop)
  end
  for id, r in ipairs(roads) do
    if r.changed then
      rds[#rds + 1] = string.format('%d:%d:%d:%d:%d', id, r[3], r.overload or 0, r.building or 0, r.yearsLeft or 0)
    end
  end
  return table.concat(out, ';') .. '|' .. table.concat(rds, ';')
end

World.Cities = function() return Cities end
World.Countries = function() return Countries end
World.drawCost = function() return spent end
World.Roads = function() return roads end
World.Events = function() return events end
World.Lakes = function() return Lakes end

V.World = World
App.reg('world', World)
