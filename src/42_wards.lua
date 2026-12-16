-- 42_wards.lua: the districts of a town. Each has a name, its own wealth, condition and order;
-- the list of all buildings by district; where an illegal business is safer and who is paid to look away
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Items, Town, Biz = V.World, V.Civic, V.Items, V.Town, V.Biz
local function T(v) return L(v[1], v[2]) end
local PER = 36

local D = { pick = nil }
V.Ward = D

local KINDS = { {'центр','the centre'}, {'пригород','a suburb'}, {'за рекой','over the river'}, {'окраина','the outskirts'} }
local RICH = { {'Риверсайд','Riverside'}, {'Липки','The Limes'}, {'Горка','The Hill'}, {'Сады','Gardens'}, {'Бельвю','Belleview'}, {'Дубки','The Oaks'} }
local POOR = { {'Слобода','Old Row'}, {'Затон','Backwater'}, {'Выселки','Far End'}, {'Кирпичи','Brickyard'}, {'Пески','The Sands'}, {'Овраги','Gullies'} }
local FAIR = { {'Вишнёвый','Cherry Row'}, {'Посад','Newgate'}, {'Мельницы','The Mills'}, {'Северный','Northside'}, {'Южный','Southside'}, {'Ямская','Coachway'} }

function D.count(cid) return Town.districts(W.Cities()[cid]) end
-- 1 the rich one, -1 the poor one, 0 between them; a small village has one district and no such difference
local function rank(cid, d)
  local n = D.count(cid)
  if n < 2 then return 0 end
  -- in half of the towns the centre is not the best place to live
  local r = roll(cid * 37, 981, 100) <= 45 and 1 or 1 + roll(cid * 41, 982, n - 1)
  local s = roll(cid * 43, 983, n - 1)
  local p = (r + s - 1) % n + 1
  return d == r and 1 or d == p and -1 or 0
end
function D.name(cid, d)
  local n = D.count(cid)
  if n < 2 then return L('Деревня', 'Village') end
  if d == 1 then return L('Центр', 'Centre') end
  local r = rank(cid, d)
  local pool = r > 0 and RICH or r < 0 and POOR or FAIR
  return T(pool[(roll(cid * 47, 984, 6) + d) % 6 + 1])
end
function D.kind(d) return T(KINDS[d] or KINDS[4]) end
function D.of(i) return fl((i - 1) / PER) + 1 end

-- Wealth the district was born with, 1..10. The plan builds its houses by it
function D.base(cid, d)
  local t = W.Cities()[cid]
  local poor = t.d and t.d.poor and t.d.poor / max(1, t.d.pop or 1) or 0.3
  local v = 4.2 + (t.class or 1) * 0.6 - poor * 3 + rank(cid, d) * 3 + roll(cid * 53 + d, 985, 3) - 2
  return clamp(round(v), 1, 10)
end
-- How much better or worse than the town its houses are
function D.shift(cid, d) return rank(cid, d) * 3 end

local memo = {}
-- Everything known about a district now: wealth, condition, order, what stands in it
function D.info(cid, d)
  local plan = Town.plan(cid)
  local m = memo[cid .. ':' .. d]
  if m and m.plan == plan then return m end
  m = { plan = plan, houses = 0, works = 0, land = 0, police = false, smoke = 0, green = 0 }
  memo[cid .. ':' .. d] = m
  local sum, n, ruins = 0, 0, 0
  for i = (d - 1) * PER + 1, min(plan.n, d * PER) do
    local o = plan[i]
    local q = o.t == 'own' and o.o
    local k = o.t == 'obj' and o.open and o.k or q and q.k == 'm' and not q.w and (tonumber(q.s) or q.s) or o.t
    if o.t == 'house' then m.houses = m.houses + 1; sum = sum + (o.c or 5); n = n + 1
    elseif o.t == 'obj' then m.works = m.works + 1; sum = sum + (o.open and Town.grade(cid, o.k, o.u) or 2); n = n + 1
    elseif o.t == 'ruin' then ruins = ruins + 1; m.land = m.land + 1; sum = sum + 1.5; n = n + 0.5
    elseif o.t == 'free' or o.t == 'wood' or o.t == 'field' or q and (q.k == 'lot' and (not q.b or q.b ~= 'house' and q.b ~= 'bld') or q.k == 'clear') then m.land = m.land + 1
    else m.works = m.works + 1 end
    if k == 4 then m.police = true elseif k == 13 or k == 15 or k == 18 then m.smoke = m.smoke + 1 elseif k == 'park' or k == 'sq' or k == 12 or k == 9 then m.green = m.green + 1 end
    if q and q.k == 'shop' then m.smoke = m.smoke + 1 end
  end
  m.cond = clamp(round(sum / max(1, n)), 1, 10)
  -- a park brings money to a street, a chimney and ruins take it away
  m.wealth = clamp(D.base(cid, d) + min(1, m.green) - (m.smoke >= 3 and 1 or 0) - (ruins >= 12 and 2 or ruins >= 8 and 1 or 0), 1, 10)
  local t = W.Cities()[cid]
  m.safe = clamp(round((t.d and t.d.safe or 5) + (m.wealth - 5) * 0.5 + (m.police and 1 or 0)), 1, 10)
  return m
end
function D.word(w) return w >= 9 and L('очень богатый', 'very rich') or w >= 7 and L('богатый', 'rich') or w >= 5 and L('среднего достатка', 'of modest means') or w >= 3 and L('бедный', 'poor') or L('нищий', 'destitute') end
-- Land and walls cost more where the rich live; trade goes better there too
function D.land(cid, i) local d = D.of(i); return (0.7 + 0.06 * D.base(cid, d)) * (d == 1 and D.count(cid) > 1 and 1.1 or 1) end

local function find(f)
  for i, o in pairs(Town.own[f.cid] or {}) do if o.f == f.id and o.k == 'firm' then return i end end
end
function D.firm(f) -- the district a business stands in
  if not f.id then return f.d or 1 end
  local i = find(f)
  if not i then Town.settle(f.cid); i = find(f) end
  return clamp(i and D.of(i) or 1, 1, D.count(f.cid))
end

function D.trade(f) -- a shop by the Town Hall sells more: that is what the dear land is for
  local d = D.firm(f); local i = f.id and find(f)
  return (0.8 + 0.04 * D.info(f.cid, d).wealth) * (i and 1 + (Town.address(f.cid, i) - 1) / 3 or 1)
end

-- ---------------------------------------------------------------- the weekly risk of a raid, with its reasons
function D.raid(f, d)
  local cid = f.cid
  local t = W.Cities()[cid]
  local m = D.info(cid, d or D.firm(f))
  local st = V.Street and V.Street.get() or { cop = {}, turf = {} }
  local P = V.Power
  return V.Odds.calc(8, {
    { (m.wealth - 5) * 3, m.wealth > 5 and {'богатый район','a rich district'} or {'бедный район','a poor district'} },
    { ((t.d and t.d.safe or 5) - 5) * 2, {'порядок в городе','order in the town'} },
    { (P.law(cid) - 5) * 0.8, P.law(cid) > 5 and {'строгая страна','a strict country'} or {'слабый закон','weak laws'} },
    { m.police and 6 or 0, {'участок рядом','a station nearby'} },
    { V.Street and V.Street.heat(cid) / 6 or 0, {'вас ищут','you are wanted'} },
    { P.paid(cid) and -12 or 0, {'начальник полиции куплен','the police chief is bought'} },
    { P.roofed(cid) and -9 or 0, {'мэр прикрывает','the mayor covers you'} },
    { -(st.turf[cid] or 0) / 12, {'улицы ваши','the streets are yours'} },
    { ((f.level or 1) - 1) * 2, {'большой размах','a large scale'} },
    { k = 4, w = -0.6 }, { k = 6, w = -0.6 },
  }, 1, 60)
end

-- ---------------------------------------------------------------- opening in a chosen district and moving there
function D.open(cid, fmt, d)
  local ok, f
  if fmt == 6 and V.Under then ok, f = V.Under.openBookie(cid, false, Biz.start(6)) else ok, f = Biz.openNew(cid, fmt, Biz.start(fmt)) end
  if not ok then return false, f end
  V.Power.settle(Biz.firms[#Biz.firms], { d = d })
  return true
end
function D.moveCost(f) return max(20, round(Biz.FORMATS[f.fmt][4] * 0.25)) end
function D.move(f, d)
  local p, n = V.person, D.moveCost(f)
  if p.cash < n then return false, L('Не хватает ', 'You are short of ') .. V.dollars(n - p.cash) .. '.' end
  local was = find(f)
  return App.tx(function()
    if was then Town.own[f.cid][was] = nil; Town.touch() end
    if not V.Power.settle(f, { d = d }) then if was then Town.own[f.cid][was] = { k = 'firm', f = f.id }; Town.touch() end; V.err = L('Там нет места.', 'No room there.'); return false end
    p.cash = p.cash - n
    V.log(L('Дело','Business'), f.name .. L(': ночной переезд, ', ': moved by night, ') .. D.name(f.cid, d) .. '.')
    return true
  end)
end
local function firm() for n, f in ipairs(Biz.firms) do if D.pick and f.id == D.pick.id then return f, n end end end

local function drawShady()
  local q = D.pick
  local f = q and q.id and firm()
  local here = W.S(V.hero)
  local cid = f and f.cid or here
  local t = cid and W.Cities()[cid]
  if not q or q.id and not f or not t or t.ghost then V.screen = 'business'; return end
  local def = Biz.FORMATS[f and f.fmt or q.fmt]
  local at = f and D.firm(f)
  V.header(f and L('Риск облавы', 'The risk of a raid') or L('В каком районе открыть?', 'In which district?'), (f and f.name or L(def[2], def[3]) .. ' · ' .. V.dollars(def[4] + Biz.start(def[1]))) .. ' · ' .. W.title(t))
  local n, y = D.count(cid), 76
  for d = 1, n do
    local m = D.info(cid, d)
    local pct, why = D.raid(f or { cid = cid, level = 1 }, d)
    V.card(8, y, 464, 88, function()
      if not f then
        V.confirm(L('Открыть незаконное дело?', 'Open an illegal business?'), L(def[2], def[3]) .. ', ' .. D.name(cid, d) .. '. ' .. L('Риск облавы в неделю ', 'Weekly raid risk ') .. pct .. L('%. Цена ', '%. Price ') .. V.dollars(def[4] + Biz.start(def[1])) .. '.', function()
          local ok, e = D.open(cid, q.fmt, d)
          if ok then V.open('business', 1) else V.err = e end
        end, L('Открыть', 'Open'))
      elseif d == at then V.err = L('Дело уже здесь.', 'The business is already here.')
      elseif here ~= cid then V.err = L('Переезжать надо на месте, а вы в другом городе.', 'You must be in the town to move it.')
      else V.confirm(L('Перевезти дело?', 'Move the business?'), D.name(cid, d) .. L(', риск облавы ', ', raid risk ') .. pct .. L('% в неделю. Подвода, ночь и молчание: ', '% a week. A cart, a night and silence: ') .. V.dollars(D.moveCost(f)) .. '.', function() local ok, e = D.move(f, d); if not ok then V.err = V.err or e end end, L('Перевезти', 'Move')) end
    end)
    if d == at then V.ink(8, y + 6, 6, 76) end
    V.bold(22, y + 7, D.name(cid, d) .. (n > 1 and d > 1 and ' · ' .. D.kind(d) or '') .. (d == at and L(' · здесь', ' · here') or ''), 330, 20)
    V.bold(360, y + 5, pct .. '%', 102, 26, true)
    V.text(22, y + 35, L('Достаток ', 'Wealth ') .. m.wealth .. L(' · дома ', ' · houses ') .. m.cond .. L(' · порядок ', ' · order ') .. m.safe, 440, 17)
    V.text(22, y + 60, #why > 0 and V.Odds.why(why, 3) or '', 440, 16)
    y = y + 94
  end
  y = y + 6
  local P = V.Power
  local mayor = V.Politics.mayorCid == cid
  if here == cid then
    V.btn(8, y, 464, 54, L('Начальник полиции: ', 'Police chief: ') .. (P.paid(cid) and L('на вашей стороне', 'on your side') or P.knownChief(cid) == false and L('честный', 'honest') or L('поговорить', 'have a talk')), function() P.go({ k = 'chief', back = 'shady' }) end)
    if not mayor then V.btn(8, y + 60, 464, 54, L('Мэр: ', 'Mayor: ') .. (P.roofed(cid) and L('прикрывает ещё дней ', 'covers you, days left ') .. P.roofed(cid) or P.known(cid) == false and L('честный', 'honest') or L('поговорить', 'have a talk')), function() P.go({ k = 'roof', back = 'shady' }) end) end
    y = y + 124
  end
  if y < 620 then V.wrap(L('В богатом районе платят больше, но и жалуются чаще. В бедном никто ничего не видел.', 'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'), y, 444, 22, 3) end
  V.bottom(function() if f then V.open('business', 1) else V.open('business', 3) end end)
end
function D.choose(fmt) D.pick = { fmt = fmt }; V.screen = 'shady' end
function D.risk(f) D.pick = { id = f.id }; V.screen = 'shady' end

-- ---------------------------------------------------------------- all buildings of a district as a list
local function order(o) -- the hero's own first, then public, shops, houses
  if o.t == 'own' then return o.o.k == 'm' and 3 or (o.o.k == 'lot' or o.o.k == 'clear') and 99 or 1 end
  if o.t == 'obj' then return Civic.private(o.k) and 4 or 2 end
  if o.t == 'house' then return 5 end
  if o.t == 'free' or o.t == 'wood' or o.t == 'field' or o.t == 'ruin' then return 99 end
  return 2
end
function D.list(cid, d)
  local plan, list = Town.plan(cid), {}
  for i = (d - 1) * PER + 1, min(plan.n, d * PER) do
    local s = order(plan[i])
    if s < 99 then list[#list + 1] = { i = i, s = s, c = plan[i].c or 0, k = plan[i].k or 0 } end
  end
  table.sort(list, function(a, b) if a.s ~= b.s then return a.s < b.s end; if a.k ~= b.k then return a.k < b.k end; if a.c ~= b.c then return a.c > b.c end; return a.i < b.i end)
  return list
end
local function line(cid, i, o, ads)
  local s
  if o.t == 'obj' then
    if not o.open then s = L('закрыто', 'closed') else local g = Town.grade(cid, o.k, o.u); s = L('состояние ', 'condition ') .. Town.word(g) .. ', ' .. g .. '/10' end
  elseif o.t == 'house' then s = L('состояние ', 'condition ') .. Town.word(o.c or 5) .. ', ' .. (o.c or 5) .. '/10'
  elseif o.t == 'own' then s = o.o.w and L('стройка, недель ', 'works, weeks ') .. o.o.w or o.o.k == 'm' and L('построил город', 'built by the town') or L('ваше', 'yours')
  else s = o.t ~= 'hall' and o.t ~= 'park' and o.t ~= 'church' and L('частное', 'private') or L('городское', 'of the town') end
  if ads[i] then s = s .. L(' · продаётся', ' · for sale') end
  local q = o.t ~= 'own' and V.Owner.of(cid, i)
  if q and not q.town then s = s .. ' · ' .. q.name end
  return s
end
local function drawWards()
  local cid = Town.cid or W.S(V.hero)
  local t = cid and W.Cities()[cid]
  if not t then V.screen = 'map'; return end
  Town.settle(cid)
  local n = D.count(cid)
  V.header(W.title(t) .. L(': здания', ': buildings'), L('по районам, нажмите и увидите на плане', 'by district, tap to see it on the plan'))
  local names = {}
  for d = 1, n do names[d] = D.name(cid, d) end
  V.tabs(names)
  local d = V.filter
  Town.d = d
  if t.ghost then V.wrap(L('Здесь никто не живёт.', 'Nobody lives here.'), 212, 444, 26); V.bottom(V.go('town')); return end
  local m = D.info(cid, d)
  V.bold(16, 212, L('Район ', 'District: ') .. D.word(m.wealth) .. (n > 1 and ', ' .. D.kind(d) or ''), 290, 19)
  V.btn(312, 206, 160, 42, L('Сводка ›', 'Figures ›'), function() V.open('town_sum', 1) end)
  V.bar(246, L('Достаток', 'Wealth'), m.wealth); V.bar(272, L('Дома', 'Houses'), m.cond); V.bar(298, L('Порядок', 'Order'), m.safe)
  V.text(16, 327, L('Жилых домов ', 'Dwellings ') .. m.houses .. L(' · других зданий ', ' · other buildings ') .. m.works .. L(' · пустых мест ', ' · empty plots ') .. m.land, 448, 16)
  local list = D.list(cid, d)
  local plan, ads = Town.plan(cid), {}
  if cid == W.S(V.hero) then ads = V.Owner.notice(cid) end
  local a, b = V.pager(718, #list, 6)
  for k = a, b do
    local i = list[k].i
    local y = 352 + (k - a) * 60
    V.card(8, y, 464, 55, function() Town.show(cid, i); Town.back = nil end)
    V.bold(18, y + 6, Town.nameOf(cid, i), 420, 19)
    V.text(18, y + 31, line(cid, i, plan[i], ads), 420, 16)
    V.bold(446, y + 12, '›', 22, 26)
  end
  V.bottom(V.go('town'))
end
function D.show(cid, d) Town.cid = cid; V.open('wards', d or 1) end

App.reg('ward', { reset = function() D.pick, memo = nil, {} end, screens = { wards = drawWards, shady = drawShady } })
