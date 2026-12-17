-- 19c_plant.lua: the building of a business cut open. A plant is made of workshops, a shop of departments:
-- each has a purpose and equipment, and the building grows sideways and upwards like a house
local V = App.V
local House, Biz, Works, Iso = V.House, V.Biz, V.Works, V.Iso
if not (House and Biz and Works) then return end
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local ceil = math.ceil
local L = V.L
local W, Town = V.World, V.Town
local function T(v) return L(v[1], v[2]) end
local P = { f = 1, c = 1 }
V.Plant = P
local pen = House.pen
local frame, solid, shade, rows, ball, ring, person, window, plus = pen.frame, pen.solid, pen.shade, pen.rows, pen.ball, pen.ring, pen.person, pen.window, pen.plus
local path, mark = Iso.path, Iso.mark

-- ---------------------------------------------------------------- what a building consists of
local ROW, FLOORS = 6, 4
local LIMIT = { 2, 12, 6, 12, 12, [9] = 12 }
function P.limit(f) return LIMIT[f.fmt] or 0 end
function P.has(f) return f ~= nil and not f.illegal and LIMIT[f.fmt] ~= nil end
-- id, name, short effect, what it gives, share of the price of the business
local AUX = {
  { 'store', {'Склад','Storeroom'}, {'закупка -5%','supplies -5%'}, {'закупка дешевле на 5%, считаются два','supplies cost 5% less, up to two count'}, 0.10 },
  { 'office', {'Контора','Office'}, {'порядок в делах','keeps order'}, {'без потерь работают на два цеха или шесть отделов больше, считаются две','two more workshops or six more departments run without losses, up to two count'}, 0.12 },
  { 'canteen', {'Столовая','Canteen'}, {'работа +6%, тихо','work +6%, calm'}, {'люди работают на 6% лучше, аварий и стачек на треть меньше','people work 6% better, a third fewer accidents and strikes'}, 0.10 },
  { 'fix', {'Ремонтная','Repair shop'}, {'износ вдвое реже','half the wear'}, {'оборудование изнашивается вдвое медленнее','equipment wears out half as fast'}, 0.12 },
  { 'power', {'Силовая','Engine house'}, {'свой ток','own power'}, {'завод не встаёт, когда в городе нет света','the plant runs on when the town has no power'}, 0.16 },
  { 'lab', {'Конструкторы','Drawing office'}, {'цена +$1','price +$1'}, {'изделия дороже на $1, считаются два','goods sell for $1 more, up to two count'}, 0.18 },
  { 'dock', {'Отгрузка','Loading bay'}, {'доставка -50%','delivery -50%'}, {'доставка вдвое дешевле, покупателей на 5% больше','delivery at half price, 5% more buyers'}, 0.12 },
  { 'show', {'Витрина','Show window'}, {'покупателей +8%','buyers +8%'}, {'покупателей на 8% больше, считаются две','8% more buyers, up to two count'}, 0.10 },
}
local IND, RET = { 'store', 'office', 'canteen', 'fix', 'power', 'lab', 'dock' }, { 'store', 'office', 'canteen', 'show', 'dock' }
-- id, name, goods on the shelf, share of the price, dearer by, buyers, smallest town, from what year
local DEPT = {
  { 'bread', {'Хлеб и бакалея','Bread and grocery'}, 'loaf', 0.10, 0, 1.15, 1 },
  { 'meat', {'Мясо и рыба','Meat and fish'}, 'sausage', 0.14, 1, 1.05, 1 },
  { 'fruit', {'Овощи и фрукты','Fruit and greens'}, 'apple', 0.08, 0, 1.05, 1 },
  { 'wear', {'Одежда','Clothes'}, 'coat', 0.16, 2, 0.9, 1 },
  { 'shoes', {'Обувь и сумки','Shoes and bags'}, 'boot', 0.16, 2, 0.85, 1 },
  { 'ware', {'Посуда, хозтовары','Household goods'}, 'pot', 0.12, 1, 0.95, 1 },
  { 'toys', {'Игрушки и книги','Toys and books'}, 'ball', 0.12, 1, 0.85, 2 },
  { 'beauty', {'Духи и галантерея','Perfume and haberdashery'}, 'bottle', 0.16, 3, 0.75, 2 },
  { 'furn', {'Мебель','Furniture'}, 'chair', 0.22, 4, 0.65, 2 },
  { 'tech', {'Радио и техника','Radio and appliances'}, 'radio', 0.28, 5, 0.7, 2, 1925 },
  { 'jewel', {'Часы и золото','Watches and gold'}, 'watch', 0.34, 7, 0.5, 3 },
  { 'cafe', {'Буфет','Cafe'}, 'cup', 0.14, 1, 1, 1 },
}
local LINEICON = { { 'pot', 'radiator', 'tool' }, { 'roll', 'coat', 'boot' }, { 'crate', 'chair', 'roll' }, { 'loaf', 'can', 'bottle' }, { 'battery', 'radio', 'wheel' } }
local D, A = {}, {}
for _, d in ipairs(DEPT) do D[d[1]] = d end
for _, d in ipairs(AUX) do A[d[1]] = d end
local LN = { a = 1, b = 2, c = 3 }
-- Equipment: people needed, output, dearer by, buyers, wear, share of the price, from what year
local GEAR = {
  { 1, 1, 0, 1, 1, 0.04, 0 }, { 1, 1.4, 0, 1, 1.5, 0.30, 1870 }, { 1, 0.9, 3, 1, 1, 0.38, 1860 }, { 0.5, 1.6, 0, 1, 2, 0.85, 1955 },
}
local SHOPGEAR = { { 1, 1, 0, 1, 1, 0.04, 0 }, { 1, 1, 1, 1.05, 1, 0.22, 1880 }, { 0.5, 1.15, 0, 1.2, 1.3, 0.45, 1950 } }
local GNAME = {
  { {'Горн и наковальня','Forge and anvil'}, {'Токарные станки','Lathes'}, {'Точные станки','Precision machines'}, {'Линия штамповки','Stamping line'} },
  { {'Ручные станки','Hand looms'}, {'Механические станки','Power looms'}, {'Узорные станки','Jacquard looms'}, {'Ткацкий конвейер','Automatic line'} },
  { {'Верстаки и пилы','Benches and saws'}, {'Пилорама','Frame saw'}, {'Столярные станки','Joinery machines'}, {'Линия раскроя','Cutting line'} },
  { {'Печи и чаны','Ovens and vats'}, {'Паровые котлы','Steam boilers'}, {'Медные чаны','Copper vats'}, {'Линия розлива','Bottling line'} },
  { {'Столы сборки','Assembly tables'}, {'Намоточные станки','Winding machines'}, {'Стенды точной сборки','Precision benches'}, {'Сборочный конвейер','Assembly line'} },
}
local SNAME = { {'Прилавок','Counter'}, {'Витрины и касса','Glass cases and a till'}, {'Самообслуживание','Self-service'} }
function P.gears(f) return Biz.retail(f) and SHOPGEAR or GEAR end
function P.gearName(f, n) return T((Biz.retail(f) and SNAME or GNAME[f.prof or 1] or GNAME[1])[n]) end
-- A section is written as its purpose and the number of its equipment: 'a2', 'wear1', 'store'
local function split(s) local k, g = s:match('^(%a+)(%d*)$'); return k, tonumber(g) or 1 end
P.split = split
function P.works(k) return LN[k] ~= nil or D[k] ~= nil end
function P.name(f, k)
  if k == 'empty' then return L('Пустое помещение','Empty space') end
  if LN[k] then local b = Biz.branchDef(f.prof or 1); return (V.ru and b[6] or b[7])[LN[k]] end
  return T((D[k] or A[k])[2])
end
local START = { 'ware', 'wear', 'furn', 'bread', 'tech' }
local function price(f) return Biz.FORMATS[f.fmt][4] end
function P.rooms(f)
  if f.r then return f.r end
  local n, r = clamp(f.level or 1, 1, 5), { {} }
  if f.fmt == 9 then r = { { 'bread1', 'ware1', 'show' }, { 'wear1', 'shoes1', 'office' } }
  elseif Biz.retail(f) then
    local first = START[f.prof or 1]
    if first == 'tech' and V.year < 1925 or f.fmt == 1 and first == 'furn' then first = 'ware' end
    r[1][1] = first .. 1
    for _, d in ipairs(DEPT) do if #r[1] < n and d[1] ~= first and d[7] == 1 then r[1][#r[1] + 1] = d[1] .. 1 end end
  else for k = 1, n do r[1][k] = ({ 'a', 'b', 'c', 'a', 'b' })[k] .. 1 end end
  f.r = r
  if not Biz.retail(f) then f.ext = f.ext or n - 1 end -- workshops that stand on plots of their own
  P.sync(f)
  return r
end
function P.total(f) local n = 0; for _, r in ipairs(P.rooms(f)) do n = n + #r end; return n end
function P.sync(f)
  local n = 0
  for _, r in ipairs(f.r) do for _, s in ipairs(r) do if P.works(split(s)) then n = n + 1 end end end
  f.level = max(1, n); f.st = nil
end
-- Everything the week needs to know about the building; counted again only after a change
function P.stats(f)
  local r = P.rooms(f)
  local t = W.Cities()[f.cid]
  local class = t and t.class or 1
  if f.st and f.st.y == V.year and f.st.cl == class then return f.st end
  local d, G = Biz.FORMATS[f.fmt], P.gears(f)
  local s = { y = V.year, cl = class, slots = 0, cap = 0, dem = 0, val = 0, n = 0, kinds = 0, wear = 0, total = 0 }
  local seen, aux = {}, {}
  for _, row in ipairs(r) do for _, e in ipairs(row) do
    local k, g = split(e)
    s.total = s.total + 1
    if P.works(k) then
      local q, dept = G[g] or G[1], D[k]
      s.n = s.n + 1
      seen[k] = (seen[k] or 0) + 1
      if seen[k] == 1 then s.kinds = s.kinds + 1 end
      local cap = d[5] * d[6] * q[2]
      s.slots = s.slots + max(1, ceil(d[5] * q[1]))
      s.cap = s.cap + cap
      -- a town buys less of the same thing from every further workshop
      local want = cap * q[4] * max(0.35, 1 - 0.09 * (s.n - 1)) * (seen[k] > 1 and (dept and 0.6 or 0.9) or 1)
      if dept then want = want * dept[6] * (class < dept[7] and 0.5 or 1) end
      s.dem = s.dem + want
      s.val = s.val + cap * (q[3] + (dept and dept[5] or 0))
      s.wear = s.wear + q[5]
    else aux[k] = (aux[k] or 0) + 1 end
  end end
  local function a(k, m) return min(aux[k] or 0, m) end
  s.val = round(s.val / max(1, s.cap)) + (Biz.retail(f) and 0 or (s.kinds - 1)) + a('lab', 2)
  s.dem = s.dem * (1 + 0.08 * a('show', 2) + 0.05 * a('dock', 1))
  s.work = 1 + 0.06 * a('canteen', 1)
  s.calm = 1 - 0.33 * a('canteen', 1)
  s.wear = s.wear / max(1, s.n) * (a('fix', 1) > 0 and 0.5 or 1)
  s.raw = 1 - 0.05 * a('store', 2)
  s.del = a('dock', 1) > 0 and 0.5 or 1
  s.power = a('power', 1) > 0
  s.order = 2 * a('office', 2)
  s.teams = Biz.retail(f) and ceil(s.n / 3) or s.n
  s.keep = max(0, s.total - 1) * max(1, round(d[11] * 0.25))
  f.st = s
  return s
end
function P.line(f)
  local out, seen = {}, {}
  for _, row in ipairs(P.rooms(f)) do for _, e in ipairs(row) do local k = split(e); if P.works(k) and not seen[k] then seen[k] = true; out[#out + 1] = P.name(f, k) end end end
  return table.concat(out, ', ')
end

-- ---------------------------------------------------------------- changes
local function purse(f) return V.person.cash + max(0, f.cash) end
local function spend(f, n, fn)
  if purse(f) < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. L(' в кассе и кошельке вместе.', ' in the cash box and wallet together.'); return false end
  return App.tx(function() Biz.payFrom(f, n); fn(); P.sync(f); return true end)
end
local function share(f, k)
  if LN[k] then return 0.10 + 0.05 * LN[k] end
  return D[k] and D[k][4] or A[k][5]
end
function P.roomCost(f, k) return max(6, round(price(f) * share(f, k))) end
function P.gearCost(f, g) return max(5, round(price(f) * P.gears(f)[g][6])) end
function P.setRoom(f, a, c, k)
  local row = P.rooms(f)[a]
  if not row or not row[c] or not (P.works(k) or A[k]) then return false end
  local was = split(row[c])
  if was == k then return false end
  if D[k] and D[k][8] and V.year < D[k][8] then V.err = L('Такого ещё не продают. Подождите до ', 'Nobody sells that yet. Wait until ') .. D[k][8] .. L(' года.', '.'); return false end
  if P.works(was) and not P.works(k) and P.stats(f).n <= 1 then V.err = L('Это последнее место, где дело зарабатывает.', 'This is the last place where the business earns.'); return false end
  return spend(f, P.roomCost(f, k), function() row[c] = P.works(k) and k .. 1 or k end)
end
function P.setGear(f, a, c, g)
  local row = P.rooms(f)[a]
  local k, was = split(row and row[c] or 'empty')
  local q = P.gears(f)[g]
  if not P.works(k) or not q or was == g then return false end
  if V.year < q[7] then V.err = L('Такого оборудования ещё нет. Подождите до ', 'No such equipment yet. Wait until ') .. q[7] .. L(' года.', '.'); return false end
  return spend(f, P.gearCost(f, g), function()
    row[c] = k .. g; f.cond = min(10, f.cond + 1)
    V.log(L('Дело','Business'), f.name .. ': ' .. V.lower(P.gearName(f, g)) .. ', ' .. V.lower(P.name(f, k)) .. '.')
  end)
end
function P.canAdd(f, a)
  local r = P.rooms(f)
  if P.total(f) >= P.limit(f) or f.b then return false end
  if a == #r + 1 then return a <= FLOORS and P.limit(f) > 2 end
  return r[a] ~= nil and #r[a] < (a == 1 and ROW or #r[a - 1])
end
function P.job(f, a)
  local n = P.total(f)
  local c = round(price(f) * 0.36 * (1 + 0.12 * (n - 1)) * (a > 1 and 1.15 or 1))
  local b = f.b
  if b then return { cid = f.cid, i = 2000 + f.id, a = 'sec', fid = f.id, fl = b.fl, mw = max(1, ceil(b.mw)), mat = 0 } end
  return { cid = f.cid, i = 2000 + f.id, a = 'sec', fid = f.id, fl = a, mw = max(3, round(c * 0.5 / Works.wage(f.cid))), mat = round(c * 0.3) }
end
-- A contractor or the owner's own people: off as in Works.start
function P.begin(job, off)
  local f = Works.firm(job.fid)
  if not f or not f.b and not P.canAdd(f, job.fl) then return false end
  local cost = off.crew and job.mat or off.first
  if purse(f) < cost then return false, L('Нужно ', 'You need ') .. V.dollars(cost) .. '.' end
  if off.crew and off.crew > (f.workers or 0) - Works.away(f) then return false, L('Свободных рабочих нет.', 'There are no free workers.') end
  return App.tx(function()
    Biz.payFrom(f, cost)
    local o = { k = 'shop', f = f.id, fl = job.fl, mw = job.mw }
    if off.crew then o.cw = { f = f.id, n = off.crew }; o.w = Works.crewWeeks(job.mw, off.crew)
    else local rest = off.price - off.first; o.w = off.weeks; o.ct = { n = T(off.name), p = off.pace or off.n, r = rest, q = ceil(rest / off.weeks), d = off.late, s = off.scam, e = off.early, t = off.weeks } end
    f.b = o
    V.log(L('Стройка','Building'), f.name .. L(': начата пристройка, недель: ', ': the extension has begun, weeks: ') .. o.w .. '.')
    return true
  end)
end
local function push(f, a, what)
  local r = P.rooms(f)
  if a > 1 and (not r[a - 1] or #(r[a] or {}) >= #r[a - 1]) then a = 1 end
  r[a] = r[a] or {}
  r[a][#r[a] + 1] = what
  P.sync(f)
end
-- A workshop built on a neighbouring plot joins the plan
function P.grow(f)
  local r = P.rooms(f)
  if P.total(f) >= P.limit(f) then return false end
  local have = {}
  for _, row in ipairs(r) do for _, e in ipairs(row) do have[split(e)] = true end end
  local k = not have.a and 'a' or not have.b and 'b' or not have.c and 'c' or 'a'
  if Biz.retail(f) then k = 'bread'; for _, d in ipairs(DEPT) do if not have[d[1]] and d[7] == 1 then k = d[1]; break end end end
  for a = 1, FLOORS do if a == #r + 1 or r[a] and #r[a] < (a == 1 and ROW or #r[a - 1]) then push(f, a, k .. 1); return true end end
end
function P.shrink(f)
  local r = P.rooms(f)
  if P.total(f) < 2 then return end
  local top = r[#r]
  -- never the last one that earns
  local k = split(top[#top])
  if P.works(k) and P.stats(f).n <= 1 then return end
  table.remove(top); if #top == 0 then r[#r] = nil end
  P.sync(f)
end
local function week(_, led)
  for _, f in ipairs(Biz.firms) do
    if f.b and f.cond > 0 and Works.tick(f.cid, f.b, led) then
      push(f, f.b.fl, 'empty'); f.b = nil
      f.lastEvent = L('Пристройка готова. Решите, что в ней будет.', 'The extension is ready. Decide what it will be.')
      V.log(L('Стройка','Building'), f.name .. L(': пристройка готова.', ': the extension is ready.'))
      if led and not led.stopReason then led.stopReason = f.name .. L(': пристройка готова.', ': the extension is ready.') end
    end
  end
end

-- ---------------------------------------------------------------- goods, about 10 by 10, standing on y
local ICON = {}
function ICON.loaf(x, y) path({ x, y, x, y - 4, x + 2, y - 7, x + 8, y - 7, x + 10, y - 4, x + 10, y, x, y }); path({ x + 3, y - 6, x + 4, y - 3 }); path({ x + 6, y - 6, x + 7, y - 3 }) end
function ICON.sausage(x, y) for k = 0, 1 do solid(x + 1 + k * 5, y - 9, 3, 8) end; path({ x, y - 11, x + 10, y - 11 }) end
function ICON.apple(x, y) ball(x + 4, y - 3, 3); path({ x + 4, y - 6, x + 6, y - 9 }) end
function ICON.coat(x, y) path({ x + 3, y - 10, x + 7, y - 10, x + 10, y - 6, x + 8, y - 5, x + 8, y, x + 2, y, x + 2, y - 5, x, y - 6, x + 3, y - 10 }); path({ x + 5, y - 10, x + 5, y }) end
function ICON.boot(x, y) solid(x + 1, y - 9, 4, 7); solid(x + 1, y - 3, 9, 3) end
function ICON.pot(x, y) solid(x + 1, y - 6, 8, 6); path({ x - 1, y - 5, x + 11, y - 5 }); path({ x + 1, y - 8, x + 8, y - 8, x + 5, y - 8, x + 5, y - 10 }) end
function ICON.ball(x, y) ring(x + 5, y - 5, 4); path({ x + 1, y - 5, x + 9, y - 5 }) end
function ICON.bottle(x, y) for k = 0, 1 do frame(x + k * 6, y - 6, 4, 6); path({ x + 2 + k * 6, y - 6, x + 2 + k * 6, y - 10 }) end end
function ICON.chair(x, y) path({ x + 1, y, x + 1, y - 10, x + 2, y - 10, x + 2, y - 5, x + 8, y - 5, x + 8, y, x + 7, y, x + 7, y - 4, x + 2, y - 4, x + 2, y }) end
function ICON.radio(x, y) frame(x, y - 8, 11, 8); ring(x + 4, y - 4, 2); path({ x + 8, y - 6, x + 8, y - 2 }) end
function ICON.watch(x, y) ring(x + 5, y - 5, 5); path({ x + 5, y - 8, x + 5, y - 5, x + 7, y - 4 }) end
function ICON.cup(x, y) frame(x + 1, y - 5, 6, 5); path({ x + 7, y - 4, x + 9, y - 4, x + 9, y - 1, x + 7, y - 1 }); path({ x + 3, y - 7, x + 4, y - 10 }) end
function ICON.radiator(x, y) for k = 0, 3 do path({ x + k * 3, y, x + k * 3, y - 9, x + k * 3 + 1, y - 9, x + k * 3 + 1, y }) end; path({ x, y - 8, x + 10, y - 8 }); path({ x, y - 2, x + 10, y - 2 }) end
function ICON.tool(x, y) solid(x, y - 10, 9, 4); solid(x + 3, y - 6, 2, 6) end
function ICON.roll(x, y) ring(x + 3, y - 4, 4); path({ x + 3, y - 8, x + 10, y - 8, x + 10, y, x + 3, y }) end
function ICON.crate(x, y) frame(x, y - 9, 10, 9); path({ x, y - 9, x + 10, y }); path({ x, y, x + 10, y - 9 }) end
function ICON.can(x, y) for k = 0, 1 do frame(x + k * 6, y - 8, 5, 8); solid(x + k * 6, y - 6, 5, 3) end end
function ICON.battery(x, y) frame(x, y - 7, 10, 7); solid(x + 1, y - 9, 3, 2); solid(x + 7, y - 9, 3, 2); path({ x, y - 4, x + 10, y - 4 }) end
function ICON.wheel(x, y) ring(x + 5, y - 5, 5); ball(x + 5, y - 5, 1) end
local function shelf(x, w, y, icon, n, skip)
  local step = 14
  n = min(n or 9, fl((w - 6) / step))
  local a = x + w - n * step
  for k = 0, n - 1 do if (k + (skip or 1)) % 4 ~= 0 then ICON[icon](a + k * step, y - 1) end end
  path({ a - 2, y, x + w - 2, y }); path({ a - 2, y + 1, x + w - 2, y + 1 })
end

-- ---------------------------------------------------------------- equipment
local M = {}
-- by hand, one picture for every branch
M[1] = {
  function(x, w, t, g)
    path({ x + 6, g - 28, x + 10, t, x + 18, t, x + 22, g - 28, x + 6, g - 28 }); frame(x + 4, g - 14, 20, 14); rows(x + 5, g - 13, 18, 12, 4)
    path({ x + 8, g - 14, x + 11, g - 21, x + 13, g - 16, x + 16, g - 23, x + 20, g - 14 })
    local q = x + min(w - 18, 44); solid(q - 2, g - 14, 16, 3); solid(q + 2, g - 11, 7, 5); solid(q - 1, g - 6, 13, 6); person(q - 10, g)
  end,
  function(x, w, t, g)
    local b = min(w - 18, 40)
    frame(x + 3, g - 34, b, 34); for k = 1, fl(b / 5) - 1 do path({ x + 3 + k * 5, g - 32, x + 3 + k * 5, g - 13 }) end
    solid(x + 1, g - 35, b + 4, 3); solid(x + 1, g - 14, b + 4, 4); shade(x + 4, g - 24, b - 2, 10, 2); person(x + b + 11, g - 1, true)
  end,
  function(x, w, t, g)
    local b = min(w - 14, 44)
    solid(x + 2, g - 16, b, 3); path({ x + 5, g - 13, x + 5, g, x + 8, g - 13 }); path({ x + b - 2, g - 13, x + b - 2, g, x + b - 5, g - 13 })
    frame(x - 1 + 6, g - 21, b - 2, 4); path({ x + 22, g - 21, x + 32, g - 33, x + 37, g - 30, x + 28, g - 21, x + 26, g - 23 }); person(x + b + 7, g)
  end,
  function(x, w, t, g)
    path({ x + 2, g, x + 2, g - 22, x + 6, g - 29, x + 15, g - 32, x + 24, g - 29, x + 28, g - 22, x + 28, g, x + 2, g }); path({ x + 9, g - 6, x + 9, g - 15, x + 15, g - 19, x + 21, g - 15, x + 21, g - 6, x + 9, g - 6 }); shade(x + 10, g - 14, 10, 7, 2)
    path({ x + 13, g - 32, x + 13, t }); path({ x + 17, g - 32, x + 17, t })
    if w > 56 then local q = x + w - 20; path({ q, g, q - 2, g - 8, q, g - 17, q + 14, g - 17, q + 16, g - 8, q + 14, g, q, g }); path({ q - 1, g - 5, q + 15, g - 5 }); path({ q - 1, g - 12, q + 15, g - 12 }) end
    person(x + 35, g)
  end,
  function(x, w, t, g)
    local b = min(w - 6, 54)
    solid(x + 3, g - 15, b, 3); path({ x + 6, g - 12, x + 6, g }); path({ x + b, g - 12, x + b, g })
    for k = 0, 2 do ring(x + 22 + k * 5, g - 20, 4) end
    path({ x + b - 6, g - 15, x + b - 6, g - 28, x + b - 14, g - 32, x + b - 18, g - 26, x + b - 11, g - 26, x + b - 14, g - 32 }); person(x + 12, g - 1, true)
  end,
}
-- a belt-driven machine
M[2] = function(x, w, t, g, b)
  local q = x + min(w - 12, 46)
  solid(x + 2, t + 5, w - 6, 2); ring(x + 14, t + 6, 6); ring(x + 14, g - 20, 6)
  path({ x + 8, t + 6, x + 8, g - 20 }); path({ x + 20, t + 6, x + 20, g - 20 })
  solid(x + 5, g - 13, 40, 4); solid(x + 7, g - 9, 5, 9); solid(x + 37, g - 9, 5, 9)
  frame(x + 8, g - 26, 13, 13)
  if b == 2 then for k = 0, 4 do path({ x + 24 + k * 4, g - 13, x + 24 + k * 4, g - 25 }) end; path({ x + 22, g - 25, x + 42, g - 25 })
  elseif b == 3 then ring(x + 32, g - 15, 8); for k = 0, 5 do local a = k * 1.05; path({ x + 32 + 8 * math.cos(a), g - 15 + 8 * math.sin(a), x + 32 + 10 * math.cos(a + 0.3), g - 15 + 10 * math.sin(a + 0.3) }) end
  elseif b == 4 then path({ x + 24, g - 13, x + 24, g - 25, x + 28, g - 30, x + 38, g - 30, x + 42, g - 25, x + 42, g - 13 }); ring(x + 33, g - 21, 3); path({ x + 33, g - 30, x + 33, g - 36, x + 37, g - 36 })
  else solid(x + 21, g - 21, 12, 2); frame(x + 33, g - 24, 8, 11) end
  if w > 58 then person(x + w - 9, g) end
end
-- a fine machine on a column
M[3] = function(x, w, t, g, b)
  local c = x + 10
  solid(c - 3, g - 38, 6, 34); solid(c - 7, g - 4, 26, 4); frame(c + 3, g - 37, 15, 10); solid(c + 9, g - 27, 3, 7); solid(c + 2, g - 15, 18, 3); ring(c + 22, g - 32, 4)
  if b == 2 then rows(c + 4, g - 36, 13, 8, 2) elseif b == 4 then ring(c + 11, g - 18, 5) else solid(c + 7, g - 19, 8, 4) end
  if w > 50 then person(c + 32, g - 1, true) end
  if w > 70 then frame(x + w - 14, g - 22, 12, 22); path({ x + w - 14, g - 15, x + w - 2, g - 15 }); path({ x + w - 14, g - 8, x + w - 2, g - 8 }) end
end
-- a conveyor with an arm
M[4] = function(x, w, t, g, b, icon)
  solid(x + 2, g - 14, w - 5, 2); solid(x + 2, g - 7, w - 5, 2)
  for k = 0, fl((w - 8) / 9) - 1 do ring(x + 7 + k * 9, g - 9, 2) end
  path({ x + 6, g - 5, x + 6, g }); path({ x + w - 8, g - 5, x + w - 8, g })
  for k = 0, fl((w - 26) / 17) do ICON[icon](x + 4 + k * 17, g - 15) end
  local q = x + w - 12
  frame(q - 4, t + 6, 12, 8); path({ q + 2, t + 14, q + 2, t + 22, q - 5, g - 26, q - 8, g - 22, q - 5, g - 26, q - 1, g - 23 })
end
-- a shop
local S = {}
S[1] = function(x, w, t, g, icon)
  local b = min(w - 6, 46)
  person(x + b - 8, g - 10); frame(x + 7, g - 23, 9, 3); path({ x + 12, g - 20, x + 12, g - 17 })
  solid(x + 3, g - 17, b, 2); rows(x + 4, g - 14, b - 2, 14, 5); frame(x + 4, g - 15, b - 2, 15)
end
S[2] = function(x, w, t, g, icon)
  local b = min(w - 5, 62)
  person(x + b - 5, g - 10); frame(x + b - 22, g - 25, 10, 8); path({ x + b - 22, g - 25, x + b - 19, g - 29, x + b - 12, g - 29, x + b - 12, g - 25 })
  frame(x + 3, g - 17, b, 17); path({ x + 3, g - 4, x + 3 + b, g - 4 })
  for k = 0, fl((b - 6) / 15) - 1 do ICON[icon](x + 7 + k * 15, g - 5) end
end
S[3] = function(x, w, t, g, icon)
  local b = w - 22
  for j = 0, 1 do for k = 0, fl(b / 14) - 1 do ICON[icon](x + 5 + k * 14, g - 4 - j * 15) end; path({ x + 3, g - 3 - j * 15, x + 3 + b, g - 3 - j * 15 }) end
  path({ x + 2, g, x + 2, g - 32, x + 4 + b, g - 32, x + 4 + b, g })
  person(x + w - 7, g); path({ x + w - 17, g - 11, x + w - 15, g - 4, x + w - 11, g - 4, x + w - 10, g - 11, x + w - 17, g - 11 })
end
local R = {}
function R.store(x, w, t, g, s)
  for j = 0, 2 do for k = 0, fl((w - 6) / 13) - 1 do if (k * 2 + j + s) % 5 ~= 0 and not (j == 2 and k % 2 == 1) then frame(x + 3 + k * 13, g - 12 - j * 13, 12, 12); path({ x + 3 + k * 13, g - 7 - j * 13, x + 15 + k * 13, g - 7 - j * 13 }) end end end
end
R.office = pen.DRAW.office
function R.canteen(x, w, t, g, s)
  for k = 0, w > 60 and 1 or 0 do local q = x + 6 + k * 34; person(q, g - 1, true); solid(q + 9, g - 13, 14, 2); path({ q + 16, g - 11, q + 16, g }); ICON.cup(q + 11, g - 14) end
  path({ x + w - 12, g - 20, x + w - 3, g - 20 }); window(x + fl(w / 2) - 8, t + 6, 16, 14)
end
function R.fix(x, w, t, g, s)
  pen.DRAW.work(x, w, t, g, s); if w > 58 then person(x + w - 7, g) end
end
function R.power(x, w, t, g, s)
  local c = x + 18
  ring(c, g - 18, 15); ring(c, g - 18, 12); ball(c, g - 18, 2)
  for k = 0, 2 do local a = k * 1.05; path({ c - 12 * math.cos(a), g - 18 - 12 * math.sin(a), c + 12 * math.cos(a), g - 18 + 12 * math.sin(a) }) end
  path({ c, g - 18, x + w - 22, g - 16 }); frame(x + w - 24, g - 23, 20, 14); solid(x + w - 26, g - 9, 24, 9); path({ x + w - 8, g - 23, x + w - 8, t }); path({ x + w - 12, g - 23, x + w - 12, t })
end
function R.lab(x, w, t, g, s)
  for k = 0, w > 62 and 1 or 0 do local q = x + 4 + k * 36; path({ q + 12, g, q + 17, g - 14, q + 22, g }); path({ q + 8, g - 12, q + 24, g - 32, q + 28, g - 28, q + 12, g - 8, q + 8, g - 12 }); path({ q + 14, g - 16, q + 22, g - 26, q + 23, g - 21 }); person(q + 3, g) end
end
function R.dock(x, w, t, g, s)
  frame(x + w - 34, g - 40, 32, 40); rows(x + w - 33, g - 39, 30, 13, 4)
  ICON.crate(x + w - 29, g - 1); ICON.crate(x + w - 17, g - 1); ICON.crate(x + w - 23, g - 11); person(x + w - 44, g)
  if w > 62 then ICON.crate(x + 4, g - 1); ICON.crate(x + 4, g - 11) end
end
function R.show(x, w, t, g, s)
  frame(x + 3, t + 8, w - 8, g - t - 16); path({ x + 8, t + 30, x + 22, t + 12 }); path({ x + 13, t + 32, x + 27, t + 14 })
  ICON.coat(x + 14, g - 12); ball(x + 19, g - 25, 2); path({ x + 19, g - 12, x + 19, g - 9 }); ICON.chair(x + w - 26, g - 9); path({ x + 3, g - 9, x + w - 5, g - 9 })
  path({ x + w - 12, t + 8, x + w - 12, t + 14, x + w - 16, t + 18, x + w - 8, t + 18, x + w - 12, t + 14 })
end
R.empty = pen.DRAW.empty

-- ---------------------------------------------------------------- the picture
local BASE, TOP = 404, 88
local cache
local function layout(f)
  local r = P.rooms(f)
  local wide = 0
  for _, row in ipairs(r) do wide = max(wide, #row) end
  local cw = min(90, fl(336 / wide))
  local rh = min(76, fl((BASE - TOP - 54) / #r))
  return r, wide, cw, rh, 240 - fl(wide * cw / 2)
end
local function top(f, x, w, y, plant)
  if plant then -- saw-tooth glass roof and a chimney
    local n = max(1, round(w / 45))
    local s = w / n
    local h = x + w - 20
    solid(h, y - 60, 11, 60); solid(h - 2, y - 62, 15, 3)
    if f.cond > 0 and not f.conserved then for k = 0, 2 do ring(h + 10 + k * 9, y - 66 - k * 5, 4 + k) end end
    mark({ h - 2, y - 62, h + 13, y - 62, h + 13, y, h - 2, y })
    for k = 0, n - 1 do
      local a = x + k * s
      path({ a, y, a, y - 22, a + s, y, a, y }); for q = 1, 3 do path({ a + 3, y - 3 - q * 4, a + s * (1 - (3 + q * 4) / 22) - 3, y - 3 - q * 4 }) end
      path({ a + 1, y - 22, a + 1, y }); mark({ a, y, a, y - 22, a + s, y })
    end
    solid(x - 4, y - 2, w + 8, 4)
  else -- a flat roof with a signboard
    local b = min(w + 6, 150)
    local a = x + fl((w - b) / 2)
    frame(a, y - 30, b, 20); frame(a + 2, y - 28, b - 4, 16); path({ a + 10, y - 10, a + 10, y - 4 }); path({ a + b - 10, y - 10, a + b - 10, y - 4 })
    solid(x - 5, y - 4, w + 10, 5); path({ x - 2, y - 7, x + w + 2, y - 7 })
  end
end
local function build(f)
  local r, wide, cw, rh, x0 = layout(f)
  local shop = Biz.retail(f)
  Iso.begin(0, 84, 479, 424, 1, 0, 0, BASE)
  Iso.at(0, 0)
  for a = #r, 1, -1 do
    local y1 = BASE - (a - 1) * rh
    local y0 = y1 - rh
    for c, e in ipairs(r[a]) do
      local x, k, n = x0 + (c - 1) * cw, split(e)
      local s = f.id * 3 + a * 5 + c * 3
      local X, w, t, g = x + 5, cw - 9, y0 + 4, y1 - 5
      if f.cond < 5 then local q = x + 8 + s * 7 % (cw - 24); path({ q, y0 + 4, q + 5, y0 + 12, q + 1, y0 + 18, q + 7, y0 + 27 }) end
      if LN[k] then
        local icon = LINEICON[f.prof or 1][LN[k]]
        if n == 1 then M[1][f.prof or 1](X, w, t, g) elseif n == 4 then M[4](X, w, t, g, f.prof, icon) else M[n](X, w, t, g, f.prof) end
        if rh > 60 then shelf(X + w - (n == 4 and 30 or 44), n == 4 and 14 or 44, t + 18, icon, n == 4 and 0 or 3, 0) end
      elseif D[k] then
        S[n](X, w, t, g, D[k][3])
        if n < 3 then if rh > 58 then shelf(X, w, t + 14, D[k][3], 9, s); end; shelf(X, w, t + (rh > 58 and 29 or 14), D[k][3], 9, s + 2) end
      else R[k](X, w, t, g, s) end
      if not shop then path({ x + 4, y1 - 4, x + cw - 4, y1 - 4 }) else local p = {}; for q = 0, fl((cw - 8) / 8) do local v = x + 4 + q * 8; for _, z in ipairs({ v, y1 - 4, v, y1 - 1, v, y1 - 4 }) do p[#p + 1] = z end end; path(p) end
      solid(x - (c == 1 and 2 or 1), y0, c == 1 and 5 or 3, rh)
      if c == #r[a] then solid(x + cw - 2, y0, 5, rh) end
      solid(x - 2, y1 - 1, cw + 5, 3)
      if a == #r or c > #r[a + 1] then solid(x - 2, y0 - 1, cw + 5, 4) end
      mark({ x, y0, x + cw, y0, x + cw, y1, x, y1 })
    end
    local over = r[a + 1] and #r[a + 1] or 0
    if a < #r and #r[a] > over then local p, b = x0 + over * cw + 4, x0 + #r[a] * cw; path({ p, y0 - 9, b, y0 - 9, b, y0 - 2 }); path({ p, y0 - 5, b, y0 - 5 }) end
  end
  top(f, x0, #r[#r] * cw, BASE - #r * rh, not shop)
  if f.b then -- scaffolding where the new part grows
    local n = f.b.fl
    local x = x0 + #(r[n] or {}) * cw + 6
    local y = BASE - (n - 1) * rh
    if x + 46 < 478 then path({ x, y, x, y - 56 }); path({ x + 40, y, x + 40, y - 56 }); for k = 1, 3 do path({ x - 3, y - k * 17, x + 43, y - k * 17 }) end; path({ x, y, x + 40, y - 17, x, y - 34, x + 40, y - 51 }); solid(x + 8, y - 22, 16, 4) end
  end
  -- the street: lamps, a lorry at a plant, trees at a shop
  path({ 14, BASE, 14, BASE - 62, 24, BASE - 66, 24, BASE - 62 })
  Iso.tree(466, 0, 52)
  if x0 > 70 then if shop then Iso.tree(44, 0, 46, true) else local g = BASE; ball(28, g - 4, 4); ball(58, g - 4, 4); frame(38, g - 26, 28, 18); rows(39, g - 25, 26, 16, 6); path({ 20, g - 5, 20, g - 14, 25, g - 22, 37, g - 22, 37, g - 5, 20, g - 5 }) end end
  path({ 0, BASE + 1, 479, BASE + 1 }); path({ 0, BASE + 2, 479, BASE + 2 })
  Iso.hatch(0, BASE + 4, 479, BASE + 4, 470, BASE + 18, -9, BASE + 18, 9)
  return Iso.tidy(16)
end
local function key(f)
  local t = { f.id, f.cond < 5 and 1 or 0, f.conserved and 1 or 0, V.year, f.b and f.b.fl or 0 }
  for _, row in ipairs(P.rooms(f)) do t[#t + 1] = table.concat(row, ',') end
  return table.concat(t, ';')
end

-- ---------------------------------------------------------------- screens
function P.open(f) P.h = nil; for n, e in ipairs(Biz.firms) do if e == f then Biz.selIdx = n end end; V.err = nil; V.screen = 'plant' end
local function sel() local f = Biz.firms[Biz.selIdx]; return P.has(f) and f or nil end
local function screen()
  local f = sel()
  if not f then V.screen = 'business'; return end
  local r, wide, cw, rh, x0 = layout(f)
  if P.h ~= f.id then P.h, P.f, P.c, P.add = f.id, 1, 1, nil end
  P.f = clamp(P.f, 1, #r); P.c = clamp(P.c, 1, #r[P.f])
  local shop = Biz.retail(f)
  V.header(f.name, W.title(W.Cities()[f.cid]) .. L(' · помещений ',' · rooms ') .. P.total(f) .. L(' из ',' of ') .. P.limit(f) .. L(' · оборудование ',' · equipment ') .. f.cond .. '/10')
  local k = key(f)
  if not cache or cache.k ~= k then cache = { k = k, out = build(f) } end
  local oy = V.oy
  V.oy = 0
  Iso.show(cache.out)
  if shop then V.bold(x0 + fl(#r[#r] * cw / 2) - 73, BASE - #r * rh - 29, f.fmt == 9 and L('УНИВЕРМАГ','STORE') or L('МАГАЗИН','SHOP'), 146, 15, true) end
  for a, row in ipairs(r) do for c in ipairs(row) do
    local x, y = x0 + (c - 1) * cw, BASE - a * rh
    if not P.add and a == P.f and c == P.c then for q = 3, 5 do V.box(x + q, y + q, cw - 2 * q, rh - 2 * q) end end
    V.hit(x, y, cw, rh, function() P.f, P.c, P.add = a, c, nil end, 'section ' .. a .. ':' .. c)
  end end
  if f.cond > 0 then for a = 1, #r + 1 do if P.canAdd(f, a) then
    local n = r[a] and #r[a] or 0
    local x, y = x0 + n * cw + (a == 1 and 8 or fl(cw / 2) - 18), BASE - a * rh + fl(rh / 2) - 18
    if a == #r + 1 then x, y = x0 - 46 > 4 and x0 - 46 or 6, max(88, BASE - #r * rh - 38) elseif a == 1 then x = min(438, x) end
    plus(x, y, function() P.add = a end)
  end end end
  V.oy = oy
  local y = 412
  local s = P.stats(f)
  local kind, g = split(r[P.f][P.c])
  if P.add and P.canAdd(f, P.add) then
    local job = P.job(f, P.add)
    V.bold(16, y, P.add == #r + 1 and L('Новый этаж','A new floor') or P.add == 1 and L('Пристройка сбоку','An extension at the side') or L('Пристройка на этаже ','An extension on floor ') .. P.add, 448, 21)
    V.wrap(L('Построят подрядчики или ваши рабочие. Что там будет, решите, когда закончат.', 'Contractors or your own workers build it. You decide what goes in when it is done.'), y + 28, 444, 21, 2)
    V.btn(8, y + 80, 464, 54, L('Выбрать строителей · около ','Choose builders · about ') .. V.dollars(Works.usual(f.cid, job)), function() Works.tender(job) end)
  else
    V.bold(16, y, P.name(f, kind) .. (#r > 1 and L(' · этаж ',' · floor ') .. P.f or ''), 448, 21)
    local txt
    if P.works(kind) then
      local q, d = P.gears(f)[g], Biz.FORMATS[f.fmt]
      txt = P.gearName(f, g) .. L('. Мест: ', '. Places: ') .. max(1, ceil(d[5] * q[1])) .. L(', выпуск до ', ', output up to ') .. round(d[5] * d[6] * q[2]) .. L(' в неделю.', ' a week.')
        .. (D[kind] and (W.Cities()[f.cid].class or 1) < D[kind][7] and L(' Город мал, берут плохо.', ' The town is small, few buy.') or '')
    else txt = A[kind] and V.upper(T(A[kind][4])) .. '.' or L('Голые стены и эхо. Решите, что здесь будет.', 'Bare walls and an echo. Decide what it will be.') end
    V.wrap(txt, y + 28, 444, 21, 2)
    local two = P.works(kind)
    V.btn(8, y + 80, two and 228 or 464, 54, kind == 'empty' and L('Что здесь будет?','What will it be?') or L('Назначение','Purpose'), function() P.mode = 'room'; V.screen = 'plant_pick' end)
    if two then V.btn(244, y + 80, 228, 54, L('Оборудование','Equipment'), function() P.mode = 'gear'; V.screen = 'plant_pick' end) end
  end
  if f.b then
    local stuck = f.b.st or f.b.cw and f.b.cw.n < 1
    V.text(16, y + 146, stuck and L('Стройка стоит.', 'The building has stopped.') or L('Строится. Осталось недель: ', 'Being built. Weeks left: ') .. f.b.w .. (f.b.ct and f.b.ct.r > 0 and L(', ещё заплатить ', ', still to pay ') .. V.dollars(f.b.ct.r) or '') .. '.', 448, 18)
    if stuck then V.btn(268, y + 138, 204, 42, L('Найти людей','Find people'), function() Works.tender(P.job(f, f.b.fl)) end) end
  else V.text(16, y + 146, L('Всего мест для рабочих ','Places for workers ') .. s.slots .. L(', надбавка к цене $', ', price bonus $') .. s.val .. '.', 448, 18) end
  local most = (f.hasManager and ({ 2, 3, 12 })[f.mgrTier] or 1) + s.order
  V.wrap(s.teams > most and L('Одному не уследить: теряется треть выручки. Нужен управляющий или контора.', 'Too much for one: a third of the income is lost. Get a manager or an office.')
    or shop and L('Разные отделы продают больше, чем одинаковые.', 'Different departments sell more than equal ones.') or L('Разные изделия поднимают цену, одинаковых город берёт меньше.', 'Different goods raise the price; the town buys less of the same.'), y + 172, 444, 20, 2)
  V.btn(8, y + 218, 228, 52, L('На выставку','To a trade fair'), function() if V.Trip then V.Trip.owner(f) end end)
  if shop then V.btn(244, y + 218, 228, 52, L('Касса и люди','Cash and staff'), function() V.open('business', 1) end)
  else V.btn(244, y + 218, 228, 52, L('Земля вокруг','Land around'), function() Town.showFirm(f) end) end
  V.bottom(function() V.open('business', 1) end)
end
local function pick()
  local f = sel()
  if not f then V.screen = 'business'; return end
  local row = P.rooms(f)[P.f]
  local e = row and row[P.c]
  if not e then V.screen = 'plant'; return end
  local kind, g = split(e)
  local back = V.go('plant')
  if P.mode == 'gear' and P.works(kind) then
    V.header(L('Оборудование','Equipment'), P.name(f, kind))
    local y = 78
    for n, q in ipairs(P.gears(f)) do
      local late = V.year < q[7]
      V.card(8, y, 464, 116)
      V.bold(18, y + 8, P.gearName(f, n), 440, 20)
      local out = round((q[2] - 1) * 100)
      local t = {}
      if out ~= 0 then t[#t + 1] = L('выпуск ', 'output ') .. (out > 0 and '+' or '') .. out .. '%' end
      if q[1] < 1 then t[#t + 1] = L('людей вдвое меньше', 'half the people') end
      if q[3] > 0 then t[#t + 1] = L('цена +$', 'price +$') .. q[3] end
      if q[4] > 1 then t[#t + 1] = L('покупателей +', 'buyers +') .. round((q[4] - 1) * 100) .. '%' end
      if q[5] > 1 and #t < 3 then t[#t + 1] = L('износ быстрее', 'faster wear') end
      V.wrap(#t > 0 and V.upper(table.concat(t, ', ')) .. '.' or L('Дёшево и просто. Ломаться нечему.', 'Cheap and simple. Nothing to break.'), y + 34, 440, 18, 2)
      if n == g then V.text(18, y + 84, L('Стоит сейчас','Installed now'), 440, 18)
      elseif late then V.text(18, y + 84, L('Появится в ', 'Available from ') .. q[7] .. L(' году', ''), 440, 18)
      else V.btn(264, y + 70, 200, 42, L('Купить · ','Buy · ') .. V.dollars(P.gearCost(f, n)), function() if P.setGear(f, P.f, P.c, n) then V.screen = 'plant' end end) end
      y = y + 124
    end
    V.wrap(L('Старое оборудование идёт на лом. Платят из кассы дела, потом из кошелька.', 'Old equipment goes for scrap. The firm pays first, then your wallet.'), y + 4, 444, 21, 2)
    V.bottom(back); return
  end
  V.header(L('Что здесь будет?','What will it be?'), L('касса и кошелёк: ','cash and wallet: ') .. V.dollars(purse(f)))
  local list = {}
  if Biz.retail(f) then for _, d in ipairs(DEPT) do list[#list + 1] = { d[1], d[8] and V.year < d[8] and L('с ', 'from ') .. d[8] .. L(' года', '') or (W.Cities()[f.cid].class or 1) < d[7] and L('город мал', 'town too small') or d[5] > 0 and L('дороже на $', 'dearer by $') .. d[5] or L('берут каждый день', 'bought daily') } end
  else for _, k in ipairs({ 'a', 'b', 'c' }) do list[#list + 1] = { k, L('цех', 'workshop') } end end
  for _, k in ipairs(Biz.retail(f) and RET or IND) do list[#list + 1] = { k, T(A[k][3]) } end
  for j, d in ipairs(list) do
    local x, y = 8 + (j - 1) % 2 * 234, 76 + fl((j - 1) / 2) * 67
    V.card(x, y, 230, 61, function() if d[1] == kind or P.setRoom(f, P.f, P.c, d[1]) then V.screen = 'plant' end end)
    V.bold(x + 10, y + 7, P.name(f, d[1]), 212, 18)
    V.text(x + 10, y + 34, (d[1] == kind and L('сейчас','now') or V.dollars(P.roomCost(f, d[1]))) .. ' · ' .. d[2], 212, 16)
  end
  V.bottom(back)
end

function P.forget() cache = nil end
App.reg('plant', {
  reset = function() cache = nil; P.h = nil end,
  week_end = week,
  extra = function()
    local out = {}
    for _, f in ipairs(Biz.firms) do if f.r then out[f.id] = { r = f.r, b = f.b, x = f.ext, d = f.deal } end end
    return { f = out }
  end,
  setExtra = function(x)
    for _, f in ipairs(Biz.firms) do local a = x.f and x.f[f.id]; if a then f.r, f.b, f.ext, f.deal = a.r, a.b, a.x, a.d; P.sync(f) end end
  end,
  screens = { plant = screen, plant_pick = pick },
})
