-- 37_block.lua: a building of one's own by floors and rooms: flats, a shop, a restaurant, offices, a workshop, a hotel.
-- A purpose may take one room, a whole floor or several floors; everything can be rebuilt
local V = App.V
local fl, min, max, round = App.math.fl, App.math.min, App.math.max, App.math.round
local L = V.L
local W, Civic, Town, Items = V.World, V.Civic, V.Town, V.Items
local function T(v) return L(v[1], v[2]) end
local M = {}
V.Block = M
-- name, pay of a room, on the ground floor, higher up, gain of every next room of the same kind, smallest town
local USE = {
  { {'Жильё','Flats'}, 1, 0.9, 1, 0, 1 }, { {'Магазин','Shop'}, 1.9, 1.2, 0.6, 0.06, 1 }, { {'Ресторан','Restaurant'}, 1.6, 1.1, 0.85, 0.12, 2 }, { {'Кафе, пекарня','Café, bakery'}, 1.7, 1.2, 0.6, 0.03, 1 },
  { {'Офисы','Offices'}, 1.5, 0.9, 1.1, 0.07, 2 }, { {'Мастерская','Workshop'}, 1.6, 1.1, 0.4, 0.08, 1 }, { {'Гостиница','Hotel'}, 1.2, 0.8, 1.1, 0.1, 2 }, { {'Пусто','Empty'}, 0, 1, 1, 0, 1 },
}
M.USE = USE
local MINE = 9 -- the owner lives here
local function useName(u) return u == MINE and L('Ваши комнаты', 'Your rooms') or T(USE[u][1]) end
local KEY = { shop = 2, rest = 3, cafe = 4, office = 5, work = 6, hotel = 7 }
local function row(u) return { u, u, u } end
local function rent(cid) return (Items.weeklyRoomRent(W.Cities()[cid]) or 6) / 5 end
function M.fit(cid, u) return (W.Cities()[cid].class or 1) >= USE[u][6] end
-- the grid appears the first time somebody looks at the building as at rooms
function M.grid(cid, i)
  local o = Town.own[cid] and Town.own[cid][i]
  if not o or o.w then return nil end
  if not o.g then
    if o.k == 'rent' then o.g = { row(1), row(1), row(1) }
    elseif o.k == 'home' then local h = V.Works.homeAt(cid, i); local n = h and V.Home.shape and #V.Home.shape(h) or 1; o.g = {}; for f = 1, max(1, min(5, n)) do o.g[f] = row(MINE) end
    else return nil end
  end
  return o.g, o
end
-- a new or bought building gets its rooms
function M.made(o)
  local u = KEY[o.k:sub(3)] or 1
  o.k = 'block'; o.g = { row(u) }
  o.g[2] = row(u == 2 and 1 or u == 4 and 1 or u == 6 and 5 or u)
  if u == 5 or u == 7 then o.g[3] = row(u) end
end
function M.name(o)
  if o.k ~= 'block' then return L('Здание: ', 'Building: ') .. V.lower(useName(KEY[o.k:sub(3)] or 1)) end
  local n, best = {}, 8
  for _, r in ipairs(o.g) do for _, u in ipairs(r) do u = math.abs(u); n[u] = (n[u] or 0) + 1; if u ~= 8 and n[u] > (n[best] or 0) then best = u end end end
  return L('Ваше здание: ', 'Your building: ') .. V.lower(useName(best))
end
-- what the rooms bring in a week, all costs paid
function M.income(cid, o)
  local n, sum, loud, t = {}, 0, false, W.Cities()[cid]
  for _, r in ipairs(o.g) do for _, u in ipairs(r) do if u > 0 then n[u] = (n[u] or 0) + 1; if u == 6 then loud = true end end end end
  for f, r in ipairs(o.g) do for _, u in ipairs(r) do
    local d = USE[u]
    if d and M.fit(cid, u) then sum = sum + d[2] * (f == 1 and d[3] or d[4]) * (1 + min(8, n[u] - 1) * d[5]) * ((loud and (u == 1 or u == 7)) and 0.75 or 1) end
  end end
  local many = 0; for _, q in pairs(Town.own[cid] or {}) do if q.g and not q.w then many = many + 1 end end
  return round(sum * rent(cid) * (Civic.econState(t).mult or 1) / (1 + max(0, many - 1) * 0.12)) -- the tenants of one town are shared
end
function M.week(p, led)
  local all = 0
  for cid, own in pairs(Town.own) do for _, o in pairs(own) do if o.g and not o.w then
    all = all + M.income(cid, o)
    for _, r in ipairs(o.g) do for k, u in ipairs(r) do if u < 0 then r[k] = -u end end end
  end end end
  all = round(all - max(0, all - 250) * 0.4); p.cash = p.cash + all -- above $250 a week the tax man comes
  if led and all > 0 then led.earned = (led.earned or 0) + all end
end
function M.fitCost(cid, u) return max(4, round(rent(cid) * (u == 8 and 3 or 15) * max(1, USE[u][2]))) end
function M.set(cid, i, f, k, u, all)
  local g, o = M.grid(cid, i)
  if not g or not g[f] then return false end
  if not M.fit(cid, u) then V.err = L('Для этого город слишком мал.', 'The town is too small for it.'); return false end
  if u == 6 and f > 1 then V.err = L('Станки ставят только на первом этаже.', 'Machines stand on the ground floor only.'); return false end
  local n, mine = 0, 0
  for q, r in ipairs(g) do for j, x in ipairs(r) do local hit = q == f and (all or j == k); if hit and math.abs(x) ~= u then n = n + 1 end; if x == MINE and not hit then mine = mine + 1 end end end
  if n == 0 then return false end
  if o.k == 'home' and mine == 0 then V.err = L('Одну комнату оставьте себе: вы тут живёте.', 'Keep one room: you live here.'); return false end
  local cost = n * M.fitCost(cid, u)
  if V.person.cash < cost then V.err = L('Нужно ', 'You need ') .. V.dollars(cost) .. '.'; return false end
  return App.tx(function()
    V.person.cash = V.person.cash - cost
    for j = 1, 3 do if all or j == k then if math.abs(g[f][j]) ~= u then g[f][j] = -u end end end
    o.c = (o.c or 0) + round(cost / 2); Town.touch(); return true
  end)
end
function M.floorCost(cid, g) return round((Items.homePrice(W.Cities()[cid]) or 400) * (0.2 + #g * 0.03)) end
function M.maxFloors(cid) return min(5, 2 + (W.Cities()[cid].class or 1)) end
function M.addFloor(cid, i)
  local g, o = M.grid(cid, i); local p = V.person
  if #g >= M.maxFloors(cid) then V.err = L('Выше здесь строить не разрешают.', 'Nothing higher is allowed here.'); return false end
  local cost = M.floorCost(cid, g)
  if p.cash < cost then V.err = L('Нужно ', 'You need ') .. V.dollars(cost) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - cost; g[#g + 1] = { -8, -8, -8 }; o.c = (o.c or 0) + round(cost * 0.6); Town.touch(); return true end)
end
-- a bought house or shop need not be pulled down: it can be taken over with its walls
function M.takeCost(cid) return round((Items.homePrice(W.Cities()[cid]) or 400) * 0.3) end
function M.take(cid, i)
  local o, p = Town.own[cid][i], V.person
  if o.k ~= 'lot' or o.b ~= 'house' and o.b ~= 'bld' then return false end
  local cost = M.takeCost(cid)
  if p.cash < cost then V.err = L('Нужно ', 'You need ') .. V.dollars(cost) .. '.'; return false end
  return App.tx(function()
    p.cash = p.cash - cost
    local g = {}; for f = 1, min(M.maxFloors(cid), o.b == 'bld' and 3 or 2) do g[f] = { -8, -8, -8 } end
    Town.own[cid][i] = { k = 'block', g = g, c = (o.c or 0) + cost }; Town.touch(); M.open(cid, i); return true
  end)
end
function M.has(cid) for _, o in pairs(Town.own[cid] or {}) do if o.g and o.k ~= 'home' and not o.w then return true end end return false end
function M.open(cid, i) M.at = { cid, i }; M.f, M.k, M.all = 1, 1, true; V.screen = 'block' end

local function cell(x, y, w, h, u, ground)
  V.box(x, y, w, h)
  local a = math.abs(u)
  if u < 0 then for q = 1, 5 do V.line(x + q * 22, y + h, x + q * 22 + 18, y) end; V.cut(x + 6, y + h / 2 - 13, w - 12, 26)
  elseif a == 1 or a == 7 or a == MINE then for q = 0, 2 do V.box(x + 16 + q * 42, y + 6, 22, 15); V.line(x + 27 + q * 42, y + 6, x + 27 + q * 42, y + 21) end
  elseif a == 5 then V.box(x + 8, y + 5, w - 16, 16); for q = 1, 7 do V.line(x + 8 + q * 16, y + 5, x + 8 + q * 16, y + 21) end
  elseif a == 6 then for q = 0, 3 do V.line(x + 10 + q * 32, y + 21, x + 10 + q * 32, y + 6); V.line(x + 10 + q * 32, y + 6, x + 42 + q * 32, y + 21) end
  elseif a < 8 then for q = 0, 7 do if q % 2 == 0 then V.ink(x + 8 + q * 16, y + 5, 16, 8) else V.box(x + 8 + q * 16, y + 5, 17, 8) end end; V.line(x + 8, y + 21, x + w - 8, y + 21) end
  V.text(x + 3, y + h - 25, useName(a), w - 6, 16, true)
end
local function draw()
  local cid, i = M.at and M.at[1], M.at and M.at[2]
  local g, o = nil, nil
  if cid then g, o = M.grid(cid, i) end
  if not g then V.screen = 'town'; return end
  M.f = min(M.f or 1, #g)
  V.header(o.k == 'home' and L('Свой дом по этажам', 'Your house by floors') or o.k == 'rent' and L('Доходный дом', 'Tenement') or M.name(o), W.title(W.Cities()[cid]) .. L(' · за неделю ', ' · a week ') .. V.dollars(M.income(cid, o)))
  local h = 58; local top = 96 + (5 - #g) * h / 2
  V.ink(16, top - 8, 448, 5)
  for f = #g, 1, -1 do local y = top + (#g - f) * h
    for k = 1, 3 do local x = 20 + (k - 1) * 147
      cell(x, y, 146, h, g[f][k], f == 1)
      if M.f == f and (M.all or M.k == k) then V.box(x + 2, y + 2, 142, h - 4); V.box(x + 3, y + 3, 140, h - 6) end
      V.hit(x, y, 146, h, function() if M.f == f and M.k == k then M.all = not M.all end; M.f, M.k = f, k end, L('Этаж ', 'Floor ') .. f)
    end
  end
  V.ink(6, top + #g * h, 468, 4)
  V.text(16, 398, (M.all and L('Этаж ', 'Floor ') .. M.f or L('Этаж ', 'Floor ') .. M.f .. L(', комната ', ', room ') .. M.k) .. L('. Повторное нажатие: весь этаж или комната.', '. Tap again: whole floor or one room.'), 448, 16)
  for u = 1, 8 do local x, y = 8 + (u - 1) % 2 * 236, 424 + fl((u - 1) / 2) * 50
    V.btn(x, y, 228, 45, T(USE[u][1]) .. ' · ' .. V.dollars(M.fitCost(cid, u) * (M.all and 3 or 1)), function() M.set(cid, i, M.f, M.k, u, M.all) end) end
  V.btn(8, 628, 464, 50, #g >= M.maxFloors(cid) and L('Выше не разрешают', 'No higher here') or L('Надстроить этаж · ', 'Add a floor · ') .. V.dollars(M.floorCost(cid, g)), function() M.addFloor(cid, i) end)
  V.bottom(function() V.screen = 'town' end)
end

-- ---------------------------------------------------------------- what to build on a clean plot
local LIST = { { 'home', {'Дом для себя','A house to live in'} }, { 'rent', {'Доходный дом','Tenement'} }, { 'g:shop', {'Магазин, сверху жильё','Shop with flats above'} }, { 'g:rest', {'Ресторан в два этажа','Restaurant on two floors'} }, { 'g:cafe', {'Кафе или пекарня','Café or bakery'} },
  { 'g:office', {'Офисное здание','Office building'} }, { 'g:work', {'Мастерская с конторой','Workshop with an office'} }, { 'g:hotel', {'Гостиница','Hotel'} } }
function M.label(key) for _, d in ipairs(LIST) do if d[1] == key then return V.lower(T(d[2])) end end return key end
function M.price(cid, key) local w = Items.homePrice(W.Cities()[cid]) or 400; return round(w * (({ ['g:shop'] = 0.9, ['g:cafe'] = 0.85, ['g:rest'] = 1, ['g:work'] = 0.8 })[key] or 1.35)) end
function M.raise(cid, i) M.at = { cid, i }; V.screen = 'raise' end
local function drawRaise()
  local cid, i = M.at and M.at[1], M.at and M.at[2]
  local o = cid and Town.own[cid] and Town.own[cid][i]
  if not o or o.k ~= 'lot' then V.screen = 'town'; return end
  V.header(L('Что построить', 'What to build'), L('потом всё можно перестроить по этажам', 'every floor can be rebuilt later'))
  for q, d in ipairs(LIST) do local fit = d[1]:sub(1, 2) ~= 'g:' or M.fit(cid, KEY[d[1]:sub(3)])
    V.btn(8, 76 + (q - 1) * 60, 464, 54, T(d[2]) .. (fit and L(' · около ', ' · about ') .. V.dollars(V.Works.usual(cid, V.Works.plan(cid, i, 'build', d[1], 'me'))) or L(' · город мал', ' · small town')), function()
      if not fit then V.err = L('Для этого город слишком мал.', 'The town is too small for it.'); return end
      local ok, m = Town.canBuild(cid, i, d[1]); if ok then V.Works.tender(V.Works.plan(cid, i, 'build', d[1], 'me')) else V.err = m end end) end
  V.btn(8, 562, 464, 54, L('Завод или лавка: своё дело здесь', 'A plant or a stall: a business here'), function() M.want = { cid, i }; V.open('business', 2) end)
  V.wrap(L('Завод растёт цехами на соседних участках.', 'A plant grows with workshops on the next plots.'), 626, 444, 22, 2)
  V.bottom(function() V.screen = 'town' end)
end
App.reg('block', { reset = function() M.at, M.want = nil, nil end, week_end = function(p, led) if p.alive then M.week(p, led) end end, screens = { block = draw, raise = drawRaise } })
