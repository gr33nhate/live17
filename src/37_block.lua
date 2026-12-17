-- 37_block.lua: a building of one's own by floors and rooms: flats, a shop, a restaurant, offices, a workshop, a hotel.
-- A purpose may take one room, a whole floor or several floors; everything can be rebuilt
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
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
-- walls and fittings of a room against a shop. A trading house costs many homes: it is no purchase for a worker's savings
local WALLS = { 0.62, 1, 1.1, 1, 1.2, 0.9, 1.25, 0.5, 0.62 }
local DEAR = 5
local function dear(o) return o and o.k == 'home' and 1.4 or DEAR end -- one's own cottage is built of cheaper stuff
function M.large(job)
  if job.a == 'build' then return job.key == 'rent' or tostring(job.key):sub(1, 2) == 'g:' end
  local o = job.a == 'floor' and Town.own[job.cid] and Town.own[job.cid][job.i]
  return o and o.k ~= 'home' or false
end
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
local function layout(key)
  if key == 'rent' then return { row(1), row(1), row(1) } end
  local u = KEY[key:sub(3)] or 1
  local g = { row(u), row(u == 2 and 1 or u == 4 and 1 or u == 6 and 5 or u) }
  if u == 5 or u == 7 then g[3] = row(u) end
  return g
end
function M.made(o) o.g = layout(o.k); if o.k ~= 'rent' then o.k = 'block' end; o.oc, o.q, o.z, o.pr = 20, 10, nil, nil end
local function worth(cid) return Items.homePrice(W.Cities()[cid]) or 400 end
-- what it takes to put up such a building: every next floor is dearer than the last
function M.cost(cid, g, o)
  local n = 0
  for f, r in ipairs(g) do for _, u in ipairs(r) do n = n + (1 + (f - 1) * 0.12) * (WALLS[math.abs(u)] or 1) / 3 end end
  return round(worth(cid) * 1.1 * dear(o) * n)
end
function M.name(o)
  if o.k ~= 'block' then return L('Здание: ', 'Building: ') .. V.lower(useName(KEY[o.k:sub(3)] or 1)) end
  local n, best = {}, 8
  for _, r in ipairs(o.g) do for _, u in ipairs(r) do u = math.abs(u); n[u] = (n[u] or 0) + 1; if u ~= 8 and n[u] > (n[best] or 0) then best = u end end end
  return L('Ваше здание: ', 'Your building: ') .. V.lower(useName(best))
end
local function count(g) local n = {}; for _, r in ipairs(g) do for _, u in ipairs(r) do u = math.abs(u); n[u] = (n[u] or 0) + 1 end end return n end
M.count = count
function M.where(cid, o) for i, q in pairs(Town.own[cid] or {}) do if q == o then return i end end end
-- what the owner asks of every kind of guest: name, pay, how many come more or less
local LEVEL = { [-1] = { {'низкая','low'}, 0.8, 12 }, [0] = { {'обычная','usual'}, 1, 0 }, [1] = { {'высокая','high'}, 1.25, -19 } }
function M.level(o, u) return LEVEL[o.pr and o.pr[u] or o.rl or 0] or LEVEL[0] end
function M.busy(o, u) return o.z and o.z[u] or o.oc or 70 end
-- rooms of a kind in all the buildings of the owner in this town: buyers and clerks are shared
local function townwide(cid, u)
  local n = 0
  for _, q in pairs(Town.own[cid] or {}) do if q.g and not q.w then for _, r in ipairs(q.g) do for _, x in ipairs(r) do if math.abs(x) == u then n = n + 1 end end end end end
  return n
end
local CAP = { 12, 4, 3, 3, 4, 4, 4 } -- rooms of a kind for every step in the size of the town
local GAIN = { 2.1, 2.9, 3.2, 2.8, 2.95, 3.3, 3.5 }
-- Managers: name, pay in wages of a worker, how many guests more
local MGR = {
  { {'Сторож с тетрадкой','Watchman with a notebook'}, 0.7, 0, {'Держит порядок, пока вас нет. Иногда путает вашу кассу со своей.','Keeps order while you are away. Sometimes mistakes your till for his own.'} },
  { {'Опытный управляющий','Seasoned manager'}, 1.2, 5, {'Комнаты полнее, ремонт заказывает без напоминаний, за ваш счёт.','Fuller rooms, and repairs are ordered without reminders, at your cost.'} },
  { {'Директор из столицы','Director from the capital'}, 2.2, 10, {'Гостей заметно больше. Чинит здание и сам меняет цены, как выгоднее.','Clearly more guests. Repairs the building and sets the best prices himself.'} },
}
M.MGR = MGR
local function trade(n) local k = 0; for u = 2, 7 do k = k + (n[u] or 0) end return k end
function M.needsMan(o) return o.k ~= 'home' and trade(count(o.g)) > 3 end
function M.manPay(cid, t) return max(5, round(V.Works.wage(cid) * MGR[t][2])) end
-- How many rooms out of a hundred are taken in the end, for one kind; the second result says what stands in the way
function M.fill(cid, o, u, n)
  local t, e, q = W.Cities()[cid], nil, o.q or 8
  n = n or count(o.g); e = Civic.econState(t).id
  local want, worst, why = 78, 2, nil
  local function add(d, ru, en) want = want + d; if -d > worst then worst, why = -d, L(ru, en) end end
  add(M.level(o, u)[3], 'цена отпугивает', 'the price scares people')
  if q >= 8 then add(min(8, (q - 7) * 3)) else add((q - 8) * 6, 'здание ветшает', 'the building is run down') end
  if e == 'boom' then add(u == 1 and 5 or 9) elseif e == 'decline' then add(({ -6, -15, -24, -12, -19, -14, -22 })[u], 'в городе спад', 'the town is in decline') end
  local over = townwide(cid, u) - (t.class or 1) * CAP[u]
  if over > 0 then add(-min(45, over * (u == 1 and 2 or 5)), 'столько городу не нужно', 'more than the town needs') end
  local i = M.where(cid, o); local near = i and Town.address(cid, i) or 1
  if u == 1 then add(6) elseif u ~= 6 then add(near >= 1.2 and 4 or near > 1 and 0 or -9, 'место глухое', 'an out-of-the-way place') end
  if u == 7 then add(({ -12, -12, -6, 0, 5, 9, 11, 11, 5, 0, -8, -5 })[V.current()] or 0, 'не сезон', 'out of season') end
  if (n[6] or 0) > 0 and (u == 1 or u == 7) then add(-14, 'внизу гремят станки', 'machines rattle below') end
  if o.add then add(-8, 'наверху стройка', 'building work above') end
  if u ~= 1 and not o.mg and o.k ~= 'home' and (M.needsMan(o) or W.S(V.hero) ~= cid) then add(-24, 'некому вести дела', 'nobody runs the place') end
  if o.mg then add(MGR[o.mg.t][3]) end
  return clamp(want, 5, 100), why
end
-- what one kind of rooms takes in a week with so many of them let; costs are not taken off yet
function M.take1(cid, o, u, part, n)
  if not M.fit(cid, u) then return 0 end
  local d, sum = USE[u], 0
  for f, r in ipairs(o.g) do for _, x in ipairs(r) do if x == u then sum = sum + d[2] * (f == 1 and d[3] or d[4]) end end end
  if sum == 0 then return 0 end
  local i = M.where(cid, o)
  return sum * GAIN[u] * (1 + min(8, (n[u] or 1) - 1) * d[5]) * rent(cid) * (Civic.econState(W.Cities()[cid]).mult or 1) * (i and Town.address(cid, i) or 1) * part * (o.k == 'home' and 0.5 or 1)
end
-- heating, the janitor and the town are paid whether the rooms are let or not
function M.keep(cid, o, n)
  n = n or count(o.g)
  local all = 0; for u = 1, 7 do if n[u] then all = all + M.take1(cid, o, u, 1, n) end end
  return round(all * 0.2), o.mg and o.mg.y or 0
end
-- what is left to the owner in a week
function M.income(cid, o)
  local n, sum = count(o.g), 0
  for u = 1, 7 do if n[u] then sum = sum + M.take1(cid, o, u, M.level(o, u)[2] * M.busy(o, u) / 100, n) end end
  local a, b = M.keep(cid, o, n)
  return round(sum - a - b)
end
function M.fixCost(cid, o) return max(4, round(M.cost(cid, o.g, o) * 0.011 * (10 - (o.q or 8)))) end
function M.fix(cid, i)
  local g, o = M.grid(cid, i); local n, p = M.fixCost(cid, o), V.person
  if (o.q or 8) >= 10 then return false end
  if p.cash < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - n; o.q = 10; Town.touch(); return true end)
end
-- What a buyer gives: money put in, the state of the walls, the tenants and the times
function M.value(cid, i)
  local o = Town.own[cid] and Town.own[cid][i]; if not o then return 0 end
  local land = round(Town.land(cid, i))
  if not o.g then return max(6, round(max(o.c or 0, land + (o.b == 'bld' and worth(cid) * 0.3 or 0)) * 0.9)) end
  local e = Civic.econState(W.Cities()[cid]).id
  local base = max(o.c or 0, land + M.cost(cid, o.g, o) * 0.55)
  return round(base * (0.55 + 0.04 * (o.q or 8)) * (0.85 + 0.002 * (o.oc or 70)) * (e == 'boom' and 1.1 or e == 'decline' and 0.8 or 1))
end
-- a week in the life of a building: guests come and go little by little, walls get older, the manager does what he is paid for
function M.live(cid, o, p)
  local n, z, all, sum = count(o.g), o.z or {}, 0, 0
  for u = 1, 7 do
    if n[u] then
      local want, oc = M.fill(cid, o, u, n), z[u] or (o.z and 10) or o.oc or 70
      local d = want - oc
      z[u] = clamp(oc + (d > 0 and min(d, max(2, fl(d / 6))) or max(d, -max(2, fl(-d / 5)))), 0, 100)
      all = all + n[u]; sum = sum + z[u] * n[u]
    else z[u] = nil end
  end
  o.z = z; o.oc = all > 0 and round(sum / all) or 0
  if V.Scene.dice(40) == 1 then o.q = max(1, (o.q or 8) - 1); if o.q == 4 then V.log(L('Дом','House'), M.name(o) .. L(': течёт крыша, жильцы ворчат. Нужен ремонт.', ': the roof leaks, the tenants grumble. It needs repair.')) end end
  local m = o.mg
  if not m then return end
  if m.t >= 2 and (o.q or 8) <= 7 then local c = M.fixCost(cid, o); if p.cash >= c * 2 then p.cash = p.cash - c; o.q = 10; V.log(L('Дом','House'), M.name(o) .. L(': управляющий починил крышу и прислал счёт, ', ': the manager had the roof mended and sent the bill, ') .. V.dollars(c) .. '.') end end
  if m.t == 1 and V.Scene.dice(45) == 1 then local c = max(5, round(max(0, M.income(cid, o)) * 2)); p.cash = p.cash - min(max(0, p.cash), c); V.log(L('Дом','House'), M.name(o) .. L(': в кассе не хватает ', ': the till is short of ') .. V.dollars(c) .. L('. Сторож говорит, что мыши.', '. The watchman says it was mice.')) end
  if m.t == 3 and fl((V.elapsed or 0) / 7) % 4 == 0 then
    o.pr = o.pr or {}
    for u = 1, 7 do if n[u] then
      local best, top = 0, -1
      for k = -1, 1 do o.pr[u] = k; local v = LEVEL[k][2] * M.fill(cid, o, u, n); if v > top then best, top = k, v end end
      o.pr[u] = best
    end end
  end
end
function M.hire(cid, i, t)
  local _, o = M.grid(cid, i); if not o then return false end
  return App.tx(function()
    o.mg = t and { t = t, n = M.man(cid, i, t), y = M.manPay(cid, t) } or nil; Town.touch()
    if t then V.log(L('Кадры','Staff'), M.name(o) .. ': ' .. V.lower(T(MGR[t][1])) .. ', ' .. o.mg.n .. '.') end
    return true
  end)
end
function M.man(cid, i, t) return Civic.mayor({ originId = cid * 23 + i * 5 + t }) end
function M.week(p, led)
  local all = 0
  for cid, own in pairs(Town.own) do for _, o in pairs(own) do if o.g and not o.w then
    all = all + M.income(cid, o)
    for _, r in ipairs(o.g) do for k, u in ipairs(r) do if u < 0 then r[k] = -u end end end
    M.live(cid, o, p)
    local a = o.add
    if a and V.Works.tick(cid, a, led) then
      o.g[#o.g + 1] = { 8, 8, 8 }; o.c = (o.c or 0) + (a.c or 0); o.add = nil; Town.touch()
      local s = M.name(o) .. L(': этаж готов, комнаты пока пустые.', ': the floor is ready, the rooms are empty so far.')
      V.log(L('Стройка','Building'), s); if led and not led.stopReason then led.stopReason = s end
    end
  end end end
  all = round(all - max(0, all - 250) * 0.4) -- above $250 a week the tax man comes
  if all < 0 and p.cash + all < 0 then all = -max(0, p.cash) end -- the janitor waits for his pay once more
  p.cash = p.cash + all
  if led and all > 0 then led.earned = (led.earned or 0) + all end
end
function M.fitCost(cid, u, o) return max(4, round(worth(cid) * dear(o) * (0.02 + 0.3 * max(0, WALLS[u] - 0.5)))) end
function M.set(cid, i, f, k, u, all)
  local g, o = M.grid(cid, i)
  if not g or not g[f] then return false end
  if not M.fit(cid, u) then V.err = L('Для этого город слишком мал.', 'The town is too small for it.'); return false end
  if u == 6 and f > 1 then V.err = L('Станки ставят только на первом этаже.', 'Machines stand on the ground floor only.'); return false end
  local n, mine = 0, 0
  for q, r in ipairs(g) do for j, x in ipairs(r) do local hit = q == f and (all or j == k); if hit and math.abs(x) ~= u then n = n + 1 end; if x == MINE and not hit then mine = mine + 1 end end end
  if n == 0 then return false end
  if o.k == 'home' and mine == 0 then V.err = L('Одну комнату оставьте себе: вы тут живёте.', 'Keep one room: you live here.'); return false end
  local cost = n * M.fitCost(cid, u, o)
  if V.person.cash < cost then V.err = L('Нужно ', 'You need ') .. V.dollars(cost) .. '.'; return false end
  return App.tx(function()
    V.person.cash = V.person.cash - cost
    for j = 1, 3 do if all or j == k then if math.abs(g[f][j]) ~= u then g[f][j] = -u end end end
    o.c = (o.c or 0) + round(cost / 2); Town.touch(); return true
  end)
end
function M.floorCost(cid, g, o) return round(worth(cid) * 0.75 * dear(o) * (1 + #g * 0.12)) end
function M.maxFloors(cid) return min(5, 2 + (W.Cities()[cid].class or 1)) end
function M.addFloor(cid, i)
  local g, o = M.grid(cid, i)
  if not g then return false end
  if o.add and o.add.ct then V.err = L('Этаж уже строят.', 'The floor is being built already.'); return false end
  if #g >= M.maxFloors(cid) then V.err = L('Выше здесь строить не разрешают.', 'Nothing higher is allowed here.'); return false end
  V.Works.tender(V.Works.plan(cid, i, 'floor', nil, 'me')); return true -- walls are not put up by magic: the usual three contractors
end
-- a bought house or shop need not be pulled down: it can be taken over with its walls
local function shell(cid, b) local g = {}; for f = 1, min(M.maxFloors(cid), b == 'bld' and 3 or 2) do g[f] = { -8, -8, -8 } end; return g end
function M.takeCost(cid, b) return round(M.cost(cid, shell(cid, b)) * 0.4) end
function M.take(cid, i)
  local o, p = Town.own[cid][i], V.person
  if o.k ~= 'lot' or o.b ~= 'house' and o.b ~= 'bld' then return false end
  local cost = M.takeCost(cid, o.b)
  if p.cash < cost then V.err = L('Нужно ', 'You need ') .. V.dollars(cost) .. '.'; return false end
  return App.tx(function()
    p.cash = p.cash - cost
    Town.own[cid][i] = { k = 'block', g = shell(cid, o.b), c = (o.c or 0) + cost, oc = 10, q = 7 }; Town.touch(); M.open(cid, i); return true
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
    V.btn(x, y, 228, 45, T(USE[u][1]) .. ' · ' .. V.dollars(M.fitCost(cid, u, o) * (M.all and 3 or 1)), function() M.set(cid, i, M.f, M.k, u, M.all) end) end
  local a = o.add
  V.btn(8, 628, 228, 50, a and a.ct and L('Строят этаж: ', 'Floor: ') .. a.w .. L(' нед', ' wk') or a and L('Этаж: найти людей', 'Floor: find builders') or #g >= M.maxFloors(cid) and L('Выше не разрешают', 'No higher here') or L('Этаж · около ', 'Floor · about ') .. V.dollars(M.floorCost(cid, g, o)), function() M.addFloor(cid, i) end)
  V.btn(244, 628, 228, 50, L('Доход и жильцы', 'Income and tenants'), function() V.screen = 'lets' end)
  V.bottom(function() V.screen = 'town' end)
end

-- Where the money comes from and what the owner can do about it: every kind of rooms has figures of its own
local FIG = { { 4, {'жильцов ','tenants '} }, { 40, {'покупателей в день ','buyers a day '} }, { 30, {'обедов в день ','dinners a day '} }, { 70, {'гостей в день ','guests a day '} }, { 3, {'фирм ','firms '} }, { 7, {'заказов в неделю ','orders a week '} }, { 6, {'постояльцев ','guests '} } }
function M.figure(u, n, oc) return T(FIG[u][2]) .. round(FIG[u][1] * n * oc / 100) end
local function drawLets()
  local cid, i = M.at and M.at[1], M.at and M.at[2]
  local g, o = nil, nil
  if cid then g, o = M.grid(cid, i) end
  if not g then V.screen = 'town'; return end
  local t, n, q = W.Cities()[cid], count(g), o.q or 8
  local fix, pay = M.keep(cid, o, n)
  V.header(M.name(o), L('за неделю ', 'a week ') .. V.dollars(M.income(cid, o)) .. L(', расходы уже вычтены', ', costs are taken off'))
  local y, kinds = 70, 0; for u = 1, 7 do if n[u] then kinds = kinds + 1 end end
  local tall = kinds <= 5
  for u = 1, 7 do if n[u] then
    local oc, lv = M.busy(o, u), M.level(o, u)
    local want, why = M.fill(cid, o, u, n)
    local h, fig = tall and 78 or 56, M.figure(u, n[u], oc)
    local move = want > oc + 1 and L('растёт', 'rising') or want < oc - 1 and L('падает', 'falling') or nil
    why = why and want < 80 and why or nil
    V.card(8, y, 464, h)
    V.bold(18, y + 4, useName(u) .. ' · ' .. V.dollars(round(M.take1(cid, o, u, lv[2] * oc / 100, n))), 318, 18)
    V.text(18, y + 29, L('занято ', 'taken ') .. oc .. '% · ' .. fig .. (not tall and why and ' · ' .. why or ''), 318, 16)
    if tall then V.text(18, y + 51, (move and (move .. (why and ', ' or '')) or '') .. (why or not move and L('всё спокойно', 'all is well') or ''), 318, 16) end
    V.btn(342, y + 5, 124, 46, L('цена ', 'price ') .. T(lv[1]), function() App.tx(function()
      local k = o.pr and o.pr[u] or o.rl or 0; o.pr = o.pr or {}; if o.rl then for x = 1, 7 do o.pr[x] = o.pr[x] or o.rl end; o.rl = nil end
      o.pr[u] = k == 1 and -1 or k + 1; return true end) end)
    y = y + h + 4
  end end
  if y == 70 then y = V.wrap(L('Пока все комнаты пустые. Решите, что здесь будет, на схеме этажей.', 'All the rooms are empty so far. Decide what they will be on the plan of the floors.'), 80, 444, 24) + 8 end
  local near, e = round((Town.address(cid, i) - 1) * 100), Civic.econState(t).id
  y = V.wrap(L('Топка, дворник, налог: ', 'Heating, janitor, tax: ') .. V.dollars(fix) .. (pay > 0 and L(', управляющий: ', ', manager: ') .. V.dollars(pay) or '') .. L('. Платите и за пустые комнаты. ', '. Empty rooms cost it too. ') .. (near > 0 and L('Центр даёт +', 'The centre gives +') .. near .. '%' or L('Место на окраине', 'The place is on the outskirts')) .. L(', в городе ', ', the town: ') .. (e == 'boom' and L('подъём', 'boom') or e == 'decline' and L('спад', 'decline') or L('обычные времена', 'ordinary times')) .. '.', y + 2, 448, 20, 3) + 6
  y = min(max(y, 500), 566)
  local m = o.mg
  V.btn(8, y, 228, 52, m and m.n or M.needsMan(o) and L('Нужен управляющий', 'A manager is needed') or L('Нанять управляющего', 'Hire a manager'), function() V.screen = 'letsman' end)
  V.btn(244, y, 228, 52, L('Здание ', 'Walls ') .. q .. '/10' .. (q < 10 and L(' · ремонт ', ' · repair ') .. V.dollars(M.fixCost(cid, o)) or ''), function() M.fix(cid, i) end)
  if o.k ~= 'home' then
    local v = M.value(cid, i)
    V.text(16, y + 58, L('Вложено ', 'Put in ') .. V.dollars(o.c or 0) .. L('. Полное и крепкое дороже пустого.', '. Full and sound sells for more than empty.'), 448, 16)
    if not o.add and y + 80 + 46 <= 694 then V.btn(8, y + 80, 464, 46, L('Продать · ', 'Sell · ') .. V.dollars(v), function() Town.askSell(cid, i) end) end
  end
  V.bottom(function() V.screen = 'block' end)
end
local function drawMan()
  local cid, i = M.at and M.at[1], M.at and M.at[2]
  local g, o = nil, nil
  if cid then g, o = M.grid(cid, i) end
  if not g then V.screen = 'town'; return end
  V.header(L('Управляющий', 'Manager'), M.name(o))
  local y = V.wrap(L('Больше трёх торговых комнат одному не потянуть, а когда вас нет в городе, и одной. Жильё справляется само.', 'Nobody manages more than three rooms of trade alone, and not even one from another town. Flats look after themselves.'), 74, 444, 23) + 8
  for t, d in ipairs(MGR) do
    V.card(8, y, 464, 122)
    V.bold(18, y + 6, M.man(cid, i, t), 310, 20)
    V.text(18, y + 33, T(d[1]) .. ' · ' .. V.dollars(M.manPay(cid, t)) .. L(' в неделю', ' a week'), 310, 17)
    V.wrap(T(d[4]), y + 60, 440, 21, 2)
    if o.mg and o.mg.t == t then V.text(340, y + 16, L('работает', 'works here'), 124, 18, true)
    else V.btn(340, y + 6, 124, 46, L('Нанять', 'Hire'), function() M.hire(cid, i, t); V.screen = 'lets' end) end
    y = y + 128
  end
  if o.mg then V.btn(8, y + 4, 464, 54, L('Уволить', 'Dismiss'), function() M.hire(cid, i, nil); V.screen = 'lets' end) end
  V.bottom(function() V.screen = 'lets' end)
end

-- ---------------------------------------------------------------- what to build on a clean plot
local LIST = { { 'home', {'Дом для себя','A house to live in'} }, { 'rent', {'Доходный дом','Tenement'} }, { 'g:shop', {'Магазин, сверху жильё','Shop with flats above'} }, { 'g:rest', {'Ресторан в два этажа','Restaurant on two floors'} }, { 'g:cafe', {'Кафе или пекарня','Café or bakery'} },
  { 'g:office', {'Офисное здание','Office building'} }, { 'g:work', {'Мастерская с конторой','Workshop with an office'} }, { 'g:hotel', {'Гостиница','Hotel'} } }
function M.label(key) for _, d in ipairs(LIST) do if d[1] == key then return V.lower(T(d[2])) end end return key end
function M.price(cid, key) return M.cost(cid, layout(key)) end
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
App.reg('block', { reset = function() M.at, M.want = nil, nil end, week_end = function(p, led) if p.alive then M.week(p, led) end end, screens = { block = draw, raise = drawRaise, lets = drawLets, letsman = drawMan } })
