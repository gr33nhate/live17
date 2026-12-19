-- The price of things and the place of a house.
-- Prices (S.st.px) move every week by what goes on in the world: a war drives them up fast, a bad harvest and the
-- rationing years too, a crisis brings them down a little, good times and peace let them creep. Wages (S.st.wx)
-- follow the prices, late: they close a twelfth of the gap a week when prices run ahead, a twenty-fourth when prices
-- fall. Both are per ten thousand of the first day; S.px and S.wx (00_base) bring any sum to today's.
-- The place of a plot (Town.spot, per cent of the price and the rent): the middle of the old town is dear, the far
-- quarters cheaper; a park beside it adds, a works or a ruin takes away; a town whose trade is up, whose streets are
-- safe, is dear; a town in decline is cheap.
-- An epidemic goes along the roads: from a town where it rages to the towns near by.
-- In winter a house of one's own wants fuel.
local S = Sim
local L, F, K, W, Town, Hero, U = S.L, S.F, S.K, S.W, S.Town, S.Hero, S.U
local clamp, min, max, hash = S.clamp, math.min, math.max, S.hash
local Life = {}
S.Life = Life

-- ------------------------------------------------------------------ prices and wages
-- the year's rise in tenths of a per cent, and why, as the paper says it
local function drivers()
  local st, h = S.st, S.st.hero
  local t = h and st.towns[h.town]
  local P = S.Press and S.Press.active
  local y, out, sum = S.year(), {}, 5            -- peace: half a per cent a year
  local function add(v, ru, en) sum = sum + v; out[#out + 1] = { v, { ru, en } } end
  if P and t then
    if P('war', t.id) then add(200, 'война', 'the war') end
    if P('harvest', t.id) then add(15, 'неурожай', 'the failed harvest') end
    if P('crisis', t.id) then add(-30, 'кризис', 'the crisis') end
    if P('boom', t.id) then add(5, 'хорошие времена', 'the good times') end
  end
  if y >= 1930 and y < 1936 then add(-20, 'великая депрессия', 'the depression') end
  if y >= 1939 and y < 1947 then add(30, 'карточки и дефицит', 'rationing and shortages') end
  local cap = t and S.Towns and S.Towns.capital and S.Towns.capital(t)
  if cap and (cap.state or 0) < 0 then add(15, 'долги казны страны', 'the country\'s debts') end
  return sum, out
end
Life.drivers = drivers
local function week()
  local st = S.st
  if not st or not st.hero then return end
  st.px, st.wx = st.px or 10000, st.wx or 10000
  local a = drivers()
  -- tenths of a per cent a year spread over 48 weeks: px * a / 1000 / 48
  local d = st.px * a // 48000
  if d == 0 and a > 0 and hash(st.seed, st.day, 9801) % 48000 < st.px * a % 48000 then d = 1 end
  st.px = clamp(st.px + d, 5000, 90000)
  local gap = st.px - st.wx
  st.wx = st.wx + (gap > 0 and (gap + 11) // 12 or gap < 0 and gap // 24 or 0)
end
S.on('week', week)
-- the year: the paper prints what things cost now against a year ago
S.on('year', function()
  local st = S.st
  if not st or not st.hero then return end
  local lp, lw = st.lpx or 10000, st.lwx or 10000
  local p, w = st.px or 10000, st.wx or 10000
  st.lpx, st.lwx = p, w
  local dp, dw = (p - lp) * 1000 // lp, (w - lw) * 1000 // lw
  if dp >= 30 or dp <= -10 then
    S.news({ 'Цены за год: {1}, жалованье: {2}.', 'Prices over the year: {1}, wages: {2}.' }, 0, Life.pct(dp), Life.pct(dw))
  end
end)
-- tenths of a per cent as a person says it: +4,5 %
function Life.pct(v)
  local a = math.abs(v)
  return (v > 0 and '+' or v < 0 and '-' or '') .. a // 10 .. (a % 10 > 0 and (S.ru and ',' or '.') .. a % 10 or '') .. ' %'
end
-- wages follow the prices: every pay of the town grows with S.wx
local wage0 = Town.wage
function Town.wage(t, base) return S.wx(wage0(t, base)) end

-- ------------------------------------------------------------------ the place of a plot
local WARD_EDGE = 4                                  -- each quarter beyond the first is this much cheaper
local SPOT = setmetatable({}, { __mode = 'k' })      -- town -> { week, [plot] = per cent }
local function near(t, i)
  local d, c = (i - 1) // 36, (i - 1) % 36
  local x, y = c % 6, c // 6
  local v = 0
  for dy = -1, 1 do
    for dx = -1, 1 do
      local nx, ny = x + dx, y + dy
      if (dx ~= 0 or dy ~= 0) and nx >= 0 and nx < 6 and ny >= 0 and ny < 6 then
        local k, p = Town.at(t, d * 36 + ny * 6 + nx + 1)
        if k then
          if Town.condOf(p) == 0 or Town.stageOf(p) == 2 then v = v - 3
          elseif k.id == 'park' then v = v + 8
          elseif k.cat == 'prod' then v = v - (k.jobs >= 40 and 8 or 4)
          elseif k.cat == 'fun' or k.cat == 'shop' then v = v + 2 end
        end
      end
    end
  end
  return clamp(v, -24, 20)
end
local function middle(i)
  local d, c = (i - 1) // 36, (i - 1) % 36
  if d > 0 then return -WARD_EDGE * d end
  local r = math.abs(2 * (c // 6) - 5) + math.abs(2 * (c % 6) - 5)   -- 2 at the very middle, 10 at the corners
  return r <= 2 and 15 or r <= 4 and 8 or r <= 6 and 3 or 0
end
local function townPart(t)
  local v = 0
  local e = S.Civic and S.Civic.econ and S.Civic.econ(t)
  v = v + (e == 1 and 10 or e == 3 and -8 or e == 4 and -20 or 0)
  local sc = S.Civic and S.Civic.scales and S.Civic.scales(t)
  if sc then v = v + ((sc.safe or 5) - 5) * 3 end
  if S.Towns and S.Towns.gone and S.Towns.gone(t) then v = v - 40 end
  if S.Towns and S.Towns.sick and S.Towns.sick(t) then v = v - 5 end
  return v
end
Life.townPart = townPart
function Town.spot(t, i)
  if not (S.st and i and t.plots[i]) then return 100 end
  local wk = S.st.day // 7
  local c = SPOT[t]
  if not c or c.w ~= wk then c = { w = wk, town = townPart(t) }; SPOT[t] = c end
  local v = c[i]
  if not v then
    -- Negative cache slots are the local housing premium, shared by 36 plots for the week.
    local d=1+(i-1)//36
    if not c[-d] then c[-d]=(S.Civic.wardInfo(t,d).prestige-5)*2 end
    v=clamp(100+middle(i)+near(t,i)+c.town+c[-d],40,165)
    c[i]=v
  end
  return v
end
-- the reasons of a plot's price, for the page of the plot
function Life.why(t, i)
  local out = {}
  local m, n, tp = middle(i), near(t, i), townPart(t)
  local prestige=S.Civic.wardInfo(t,1+(i-1)//36).prestige
  if prestige>=7 then out[#out+1]=L('престижный район','prestigious district')
  elseif prestige<=3 then out[#out+1]=L('недорогой район','low-cost district') end
  if m >= 8 then out[#out + 1] = L('центр города', 'the middle of the town') elseif m < 0 then out[#out + 1] = L('окраина', 'the edge of the town') end
  if n >= 6 then out[#out + 1] = L('хорошие соседи (парк, лавки)', 'good neighbours (a park, shops)') elseif n <= -6 then out[#out + 1] = L('рядом завод или развалины', 'a works or ruins next door') end
  if tp >= 8 then out[#out + 1] = L('город богатеет, улицы спокойны', 'the town does well, the streets are quiet')
  elseif tp <= -8 then out[#out + 1] = L('город в упадке или неспокоен', 'the town is in decline or unsafe') end
  return out
end
-- the rent follows the place too
local rent0 = Town.rent
function Town.rent(t, k, i)
  local v = rent0(t, k, i)
  if not i then return v end
  local sp = Town.spot(t, i)
  return v * sp // 100
end

-- ------------------------------------------------------------------ an epidemic along the roads
S.on('week', function()
  local st = S.st
  if not (st and st.towns and S.Towns and S.Towns.outbreak) then return end
  local y = S.year()
  for _, a in ipairs(st.towns) do
    local r = st.tl and st.tl[a.id]
    if r and r.sick and r.sick >= 2 then
      for _, b in ipairs(st.towns) do
        local rb = st.tl and st.tl[b.id]
        if b ~= a and not (rb and (rb.sick or rb.sy == y)) and Town.pop(b) >= 30 then
          local d = W.dist(a.cells[1], b.cells[1])
          local rail = Town.rail(a) and Town.rail(b)
          -- a cart road carries it some forty kilometres, a railway three times as far
          if d * W.KM <= 40 or rail and d * W.KM <= 120 then
            local sc = S.Civic and S.Civic.scales and S.Civic.scales(b)
            local guard = sc and (sc.care or 4) + (sc.clean or 5) or 9
            -- of a thousand a week: near and dirty towns catch it, far and clean ones seldom
            local odds = clamp(130 - guard * 6, 15, 130) // (1 + d // (rail and 8 or 4))
            if hash(st.seed, st.day, a.id * 97 + b.id, 9802) % 1000 < odds then S.Towns.outbreak(b, r.sk, a) end
          end
        end
      end
    end
  end
end)

-- ------------------------------------------------------------------ fuel for a house of one's own in winter
S.on('week', function()
  local st = S.st
  local h = st and st.hero
  if not h or h.dead or h.jail or h.army or not S.winter() then return end
  local hm = h.home
  if not (hm and hm.own) then return end
  local t = st.towns[hm.town]
  local k = t and Town.at(t, hm.plot)
  if not k then return end
  -- coal or wood by the size of the house: a cottage a dollar a week, a big house more
  local sum = S.px(100 + min(k.cap, 30) * 8)
  local paid = min(sum, h.cash)
  if paid > 0 then S.pay('hero', { t.id, 'biz' }, paid, 'fuel') end
  if paid < sum then h.mood = max(0, h.mood - 6); S.news({ 'Дома холодно: на топливо не хватило денег.', 'It is cold at home: there was no money for fuel.' }, 0) end
end)

-- ------------------------------------------------------------------ the pages
-- the page of the times shows what money is worth
local era0 = U.screens.era
if era0 then
  U.screens.era = function(...)
    local b = era0(...)
    local st = S.st
    local p, w = st.px or 10000, st.wx or 10000
    local _, why = drivers()
    local list = {}
    for _, e in ipairs(why) do list[#list + 1] = S.T(e[2]) end
    table.insert(b, 2, { 'r', L('Цены с начала жизни', 'Prices since you were born'), Life.pct((p - 10000) // 10) })
    table.insert(b, 3, { 'r', L('Жалованье с начала жизни', 'Wages since you were born'), Life.pct((w - 10000) // 10) })
    table.insert(b, 4, { 's', #list > 0 and F(L('Цены сейчас двигает: {1}.', 'What moves prices now: {1}.'), table.concat(list, ', '))
      or L('Цены растут медленно: на дворе мирное время.', 'Prices creep slowly: these are peaceful times.') })
    return b
  end
end
