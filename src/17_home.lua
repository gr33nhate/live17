-- 17_home.lua: improving your own house, what happens in it, and what being well-off costs
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Hero, Items, Store, Scene = V.World, V.Hero, V.Items, V.Store, V.Scene
if not Scene then return end
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end

local Home = { gap = 30, mon = nil, workDay = -1, free = 300 }
V.Home = Home

-- id, name, price, what it gives
local UP = {
  { 'stove', {'Отопление','Heating'}, 24, {'зимой бодрость +5 за ночь, здоровье крепче','in winter energy +5 a night, better health'} },
  { 'garden', {'Огород и сад','Garden and orchard'}, 16, {'с мая по октябрь 2 пайка в неделю в кладовую','May to October: 2 rations a week to the store'} },
  { 'furn', {'Мебель для жильцов','Furniture for tenants'}, 22, {'плата жильцов +20%','tenants pay 20% more'} },
  { 'power', {'Электричество','Electricity'}, 40, {'свет по вечерам: настроение +2 в день','light in the evenings: mood +2 a day'}, 1900 },
  { 'pipes', {'Водопровод и ванная','Running water and bathroom'}, 46, {'здоровье +2 в неделю, нервы -1 в день','health +2 a week, stress -1 a day'}, 1885 },
}
Home.UP = UP

-- A house is made of rooms: h.r[floor][number] = purpose, the first floor is the lowest. 1 to 12 rooms,
-- up to 6 in a row and 4 floors high; an upper floor never hangs over the edge of the one below
local MAX_ROOMS, MAX_ROW, MAX_FLOORS = 12, 6, 4
Home.MAX_ROOMS = MAX_ROOMS
-- id, name, price, what it gives, ground floor only, from what year, not in a flat
local ROOMS = {
  { 'bed', {'Спальня','Bedroom'}, 14, {'хватает одной: бодрость +4 за ночь','one is enough: energy +4 a night'} },
  { 'kitchen', {'Кухня','Kitchen'}, 20, {'хватает одной: сытость +5 в день','one is enough: food +5 a day'} },
  { 'living', {'Гостиная','Living room'}, 18, {'хватает одной: настроение +2 в день','one is enough: mood +2 a day'} },
  { 'books', {'Библиотека','Library'}, 28, {'главное ремесло +1 в неделю за каждую, до двух','main craft +1 a week for each, up to two'} },
  { 'work', {'Мастерская','Workshop'}, 48, {'вечерний заработок по вашему ремеслу','evening earnings from your craft'} },
  { 'nursery', {'Детская','Nursery'}, 30, {'близость с детьми +1 в неделю','closeness with the children +1 a week'} },
  { 'gym', {'Спортзал','Gym'}, 30, {'здоровье +1 в неделю, нервы -1 в день','health +1 a week, stress -1 a day'} },
  { 'office', {'Кабинет','Office'}, 36, {'управление +1 в неделю, нужно мэру и хозяину дела','management +1 a week, useful for a mayor or an owner'} },
  { 'rent', {'Комната жильцу','Room to let'}, 26, {'жилец платит каждую неделю, тихо и спокойно','a lodger pays every week, quiet and calm'} },
  { 'dorm', {'Койки','Bunk beds'}, 34, {'четыре койки: доход в полтора раза больше, износ быстрее','four bunks: one and a half times the income, faster wear'} },
  { 'shop', {'Магазин','Shop'}, 70, {'аренда под магазин, только первый этаж; в большом городе платят больше','let as a shop, ground floor only; a big town pays more'}, true },
  { 'plant', {'Цех','Production'}, 95, {'аренда под производство, только первый этаж; шум: настроение -2','let for production, ground floor only; noise: mood -2'}, true },
  { 'bath', {'Баня','Bathhouse'}, 36, {'нервы -3 каждый вечер; только первый этаж','stress -3 every evening; ground floor only'}, true, nil, true },
  { 'garage', {'Гараж','Garage'}, 55, {'машины не ржавеют, ремонт вдвое дешевле; только первый этаж','vehicles do not rust, repairs are half price; ground floor only'}, true, 1905, true },
}
Home.ROOMS = ROOMS
local ROOM = {}
for _, r in ipairs(ROOMS) do ROOM[r[1]] = r end
function Home.roomName(k) return k == 'empty' and L('Пустая комната','Empty room') or T(ROOM[k][2]) end
function Home.total(h) local n = 0; for _, f in ipairs(Home.rooms(h)) do n = n + #f end; return n end
function Home.count(h, kind) local n = 0; for _, f in ipairs(Home.rooms(h)) do for _, k in ipairs(f) do if k == kind then n = n + 1 end end end; return n end
function Home.shape(h) local t = {}; for k, f in ipairs(Home.rooms(h)) do t[k] = #f end; return t end
-- Rooms of a home; one from an older save or just bought gets them here
-- A bathhouse and a garage used to stand in the yard: now they are rooms of the ground floor
local function sheds(h)
  local r, up = h.r, h.up
  for _, k in ipairs({ 'bath', 'garage' }) do
    if up[k] then
      up[k] = nil
      local n, at = 0, nil
      for _, f in ipairs(r) do n = n + #f end
      for c, v in ipairs(r[1]) do if v == 'empty' then at = c end end
      if not at and n < MAX_ROOMS and #r[1] < MAX_ROW then at = #r[1] + 1 end
      if not at then for _, plain in ipairs({ 'living', 'kitchen', 'nursery', 'bed', 'books', 'gym', 'office', 'rent', 'dorm' }) do for c, v in ipairs(r[1]) do if v == plain then at = at or c end end end end
      if at then r[1][at] = k end
    end
  end
end
function Home.rooms(h, shape)
  if h.r then if h.up and (h.up.bath or h.up.garage) then sheds(h) end; return h.r end
  local M = V.Market
  shape = shape or h.tp and M and M.HOMES[h.tp] and M.HOMES[h.tp][8][1] or { 2, 1 }
  local all, r = {}, {}
  for f, n in ipairs(shape) do r[f] = {}; for c = 1, n do r[f][c] = 'empty'; all[#all + 1] = { f, c } end end
  local up = h.up or {}
  -- an improvement that was paid for never gets lost: without a free room it takes a plain one
  local function first(kind)
    for _, spare in ipairs({ 'empty', 'living', 'kitchen', 'bed' }) do
      if spare == 'bed' and kind == 'rent' then return end
      for _, p in ipairs(all) do if r[p[1]][p[2]] == spare then r[p[1]][p[2]] = kind; return end end
    end
  end
  if #all > 1 then r[#r][#r[#r]] = 'bed'; first('kitchen'); if #all > 2 then first('living') end else r[1][1] = 'bed' end
  for _, k in ipairs({ 'work', 'books', 'nursery', 'lodger' }) do if up[k] then first(k == 'lodger' and 'rent' or k); up[k] = nil end end
  if up.beds then for _, p in ipairs(all) do r[p[1]][p[2]] = 'dorm' end; up.beds = nil end
  if h.mode == 'beds' then h.mode = 'rooms' end
  h.r = r
  if h.up and (h.up.bath or h.up.garage) then sheds(h) end
  return r
end
-- Weekly income of the rooms let one by one
local PAY = { rent = 0.42, dorm = 0.66, shop = 0.72, plant = 0.8 }
-- Rooms left to the owner: without one there is nowhere to sleep
function Home.ownRooms(h) local n = 0; for _, f in ipairs(Home.rooms(h)) do for _, k in ipairs(f) do if not PAY[k] then n = n + 1 end end end; return n end
function Home.roomIncome(h, t)
  if not t or t.ghost then return 0 end
  local up, list = h.up or {}, {}
  for _, f in ipairs(Home.rooms(h)) do for _, k in ipairs(f) do
    if PAY[k] then
      local v = PAY[k]
      if k == 'shop' then v = v * (0.6 + 0.2 * (t.class or 1)) elseif k == 'plant' then v = v * (up.power and 1.2 or 0.8) else v = v * (up.furn and 1.2 or 1) end
      list[#list + 1] = v
    end
  end end
  table.sort(list, function(a, b) return a > b end)
  local sum = 0
  for k, v in ipairs(list) do sum = sum + v * (k > 6 and 0.7 or 1) end -- a small town has only so many lodgers
  if sum == 0 then return 0 end
  return max(1, round((Items.weeklyRoomRent(t) or 6) * sum * (0.5 + 0.06 * h.cond) * (1 + (up.pipes and 0.12 or 0) + (up.power and 0.08 or 0) + (up.stove and 0.05 or 0))))
end
local function ready(h, price)
  local p = V.person
  if h.cond < 4 then V.err = L('Сначала ремонт: состояние дома ниже 4.', 'Repair first: the house is below 4.'); return false end
  if p.cash < price then V.err = L('Не хватает ', 'You are short of ') .. V.dollars(price - p.cash) .. '.'; return false end
  return true
end
function Home.setRoom(h, f, c, kind)
  local row, d = Home.rooms(h)[f], ROOM[kind]
  if not row or not row[c] or not d or row[c] == kind then return false end
  if d[7] and not V.Market.hasYard(h) then V.err = L('В квартире это не построить: нужен свой дом.', 'Not in a flat: it takes a house of your own.'); return false end
  if d[6] and V.year < d[6] then V.err = L('Этого ещё не придумали. Подождите до ', 'Not invented yet. Wait until ') .. d[6] .. L(' года.', '.'); return false end
  if d[5] and f > 1 then V.err = L('Это можно только на первом этаже.', 'Only on the ground floor.'); return false end
  if PAY[kind] and not PAY[row[c]] and not h.tenant and h == Home.here() and Home.ownRooms(h) <= 1 then V.err = L('Это последняя комната, где живёте вы сами.', 'This is the last room you live in yourself.'); return false end
  if not ready(h, d[3]) then return false end
  return App.tx(function()
    local p = V.person
    p.cash = p.cash - d[3]; row[c] = kind
    p.mood = clamp((p.mood or 60) + 3, 0, 100)
    return true
  end)
end
-- All rooms that bring nothing become rooms to let
function Home.allLet(h, kind)
  local n = 0
  for _, f in ipairs(Home.rooms(h)) do for _, k in ipairs(f) do if not PAY[k] then n = n + 1 end end end
  local price = n * ROOM[kind][3]
  return n, price, function()
    if not ready(h, price) then return false end
    return App.tx(function()
      V.person.cash = V.person.cash - price
      for _, f in ipairs(h.r) do for c, k in ipairs(f) do if not PAY[k] then f[c] = kind end end end
      return true
    end)
  end
end
-- One more room: at the end of a floor, or the first one of a new floor
function Home.canAdd(h, f)
  local r = Home.rooms(h)
  if not V.Market.hasYard(h) or Home.total(h) >= MAX_ROOMS then return false end
  if f == #r + 1 then return f <= MAX_FLOORS end
  return r[f] ~= nil and #r[f] < (f == 1 and MAX_ROW or #r[f - 1])
end
function Home.addCost(cid, f) return max(16, round((Items.homePrice(W.Cities()[cid]) or 300) * (f > 1 and 0.19 or 0.22))) end
function Home.addRoom(h, cid, f)
  local price = Home.addCost(cid, f)
  if not Home.canAdd(h, f) or not ready(h, price) then return false end
  return App.tx(function()
    V.person.cash = V.person.cash - price
    local r = Home.rooms(h)
    r[f] = r[f] or {}
    r[f][#r[f] + 1] = 'empty'
    h.f = (h.f or 1) + 0.18
    h.upkeep = (h.upkeep or 4) + 1
    V.log(L('Дом','Home'), (f > 1 and L('Новая комната наверху, всего ', 'A new room upstairs, rooms now: ') or L('Пристройка готова, комнат ', 'The extension is ready, rooms now: ')) .. Home.total(h) .. '.')
    if V.Town then V.Town.touch() end
    return true
  end)
end

-- What heats a home: a stove in a village or an old house, radiators in a modern town
function Home.upName(u, cid)
  if u[1] == 'stove' then return V.modernTown(cid) and L('Батареи отопления','Radiators') or L('Новая печь','A new stove') end
  if u[1] == 'garden' and V.modernTown(cid) then return L('Сад и теплица','Garden and greenhouse') end
  if u[1] == 'power' and V.year >= 1945 then return L('Новая проводка','New wiring') end
  return T(u[2])
end
-- The property being improved: any own one in this town, let or not
function Home.target()
  local cid = W.S(V.hero)
  if not cid then return nil end
  for _, h in ipairs(Items.props(cid)) do if h == V.estate then return h, cid end end
  return Home.here()
end
function Home.here()
  local p, cid = V.person, W.S(V.hero)
  local h = cid and Items.ownedHome[cid]
  if h and not h.tenant and p.housing == 'own' then return h, cid end
end
function Home.has(h, k) return h ~= nil and Home.count(h, k) > 0 end
local function has(h, k) return h and (h.up and h.up[k] or ROOM[k] and Home.count(h, k) > 0) end
local function topCraft(p)
  local top, lv = 4, 0
  for c, v in pairs(p.crafts or {}) do if v > lv then top, lv = c, v end end
  return top, lv
end

-- Improvements are known by name as well as by number
function Home.buildKey(k) for i, u in ipairs(UP) do if u[1] == k then return Home.build(i) end end end
function Home.build(i)
  local u, p = UP[i], V.person
  local h, cid = Home.target()
  if not h or has(h, u[1]) then return false end
  if u[5] and V.year < u[5] then V.err = L('Этого ещё не придумали. Подождите до ', 'Not invented yet. Wait until ') .. u[5] .. L(' года.', '.'); return false end
  if h.cond < 4 then V.err = L('Сначала ремонт: состояние дома ниже 4.', 'Repair first: the house is below 4.'); return false end
  if p.cash < u[3] then V.err = L('Не хватает ', 'You are short of ') .. V.dollars(u[3] - p.cash); return false end
  return App.tx(function()
    p.cash = p.cash - u[3]
    h.up = h.up or {}; h.up[u[1]] = 1
    p.mood = clamp((p.mood or 60) + 8, 0, 100)
    V.log(L('Дом','Home'), Home.upName(u, cid) .. L(': готово.', ': done.'))
    return true
  end)
end

function Home.evening()
  local p = V.person
  local h = Home.here()
  if not has(h, 'work') then return false end
  if Home.workDay == V.elapsed then V.err = L('На сегодня верстак свободен не будет: отдых.', 'Enough at the bench for today.'); return false end
  if p.energy < 20 then V.err = L('Не хватает бодрости.', 'Not enough energy.'); return false end
  if not V.Week.spend(180) then return false end
  return App.tx(function()
    local c, lv = topCraft(p)
    local pay = 2 + fl(lv / 12) + dice(2)
    Home.workDay = V.elapsed
    p.energy = p.energy - 15; p.cash = p.cash + pay
    Hero.gainCraft(p, c, 1)
    V.err = Hero.craftName(c) .. ': +$' .. pay .. L(', ремесло +1',', craft +1')
    return true
  end)
end

Scene.ext.cond = function(_, v) local h = Home.here(); if h then h.cond = clamp(h.cond + v, 1, 10); return L('Дом ','House ') .. (v > 0 and '+' or '') .. v .. '.' end end
Scene.add({
  leak = { t = {'Капает', 'Dripping'}, x = {'Ночью с потолка упала первая капля. К утру их уже хватает на кастрюлю, ведро и вашу любимую кружку.', 'The first drop fell from the ceiling at night. By morning there are enough for a basin, a bucket and your favourite mug.'},
    o = { { {'Нанять кровельщика · $14', 'Hire a roofer · $14'}, { cash = -14, cond = 1 }, {'Он нашёл в крыше гнездо и аккуратно обошёл его.', 'He found a nest in the roof and carefully worked around it.'} }, { {'Лезть самому', 'Climb up yourself'}, function(p, a) local ok = dice(100) <= 45 + (p.crafts[4] or 0); return Scene.fx(p, ok and { energy = -20, craft = {4, 3} } or { energy = -20, health = -8, cond = -1 }, a) .. (ok and L(' Сухо! Почти.', ' Dry! Almost.') or L(' Вы спустились быстрее, чем поднялись.', ' You came down faster than you went up.')) end }, { {'Подставить ещё одно ведро', 'Put another basin'}, { cond = -1, stress = 4 }, {'Ночью квартира играет на вёдрах. Мелодия однообразная.', 'At night the house plays the basins. The tune is dull.'} } } },
  mice = { t = {'Мыши', 'Mice'}, x = {'Кто-то прогрыз мешок с крупой и оставил записку из трёх точек. По ночам за стеной слышно, как они отмечают.', 'Someone chewed through the grain sack and left a note of three dots. At night you can hear them celebrating behind the wall.'},
    o = { { {'Завести кота', 'Get a cat'}, { mood = 8, stress = -4, cash = -2 }, {'Кот посмотрел на мышей, на вас и лёг спать. Но мыши ушли.', 'The cat looked at the mice, at you, and went to sleep. But the mice left.'} }, { {'Забить щели', 'Block the holes'}, { energy = -12, craft = {4, 1} }, {'Девятнадцать щелей. Двадцатую вы оставили из уважения.', 'Nineteen holes. You left the twentieth out of respect.'} } } },
  wall = { t = {'Что за обоями', 'Behind the wallpaper'}, x = {'Обои отошли, а под ними газеты полувековой давности, детский рисунок и заколоченная ниша.', 'The wallpaper came loose. Under it are newspapers half a century old, a child\'s drawing and a boarded-up niche.'},
    o = { { {'Вскрыть нишу', 'Open the niche'}, function(p, a) local r = dice(3); return Scene.fx(p, r == 1 and { cash = 18, mood = 8 } or r == 2 and { mood = 10 } or { cond = -1 }, a) .. (r == 1 and L(' Там стояла банка с монетами.', ' There was a jar of coins.') or r == 2 and L(' Там лежал оловянный солдатик. Он дождался.', ' There was a tin soldier. He had waited long enough.') or L(' Там была труба. Теперь она в комнате.', ' There was a pipe. Now it is in the room.')) end }, { {'Сохранить рисунок и заклеить', 'Keep the drawing and paper over'}, { mood = 8, stress = -5 }, {'Рисунок повесили в рамку. На нём этот же дом, только с флагом.', 'You framed the drawing. It shows this very house, with a flag.'} } } },
  lodger = { t = {'Жилец', 'The lodger'}, x = {'Ваш жилец тихий, платит вовремя и вдруг просит об одном: можно ли поставить в комнате пианино?', 'Your lodger is quiet, pays on time and suddenly asks for one thing: may there be a piano in the room?'},
    more = { {'Инструмент уже стоит на улице, под дождём.', 'The instrument is already outside, in the rain.'}, {'Играет он, по его словам, «почти».', 'He plays, in his own words, "almost".'} },
    o = { { {'Можно', 'Yes'}, { mood = 12, stress = -8, fame = 2 }, {'Теперь прохожие останавливаются под вашими окнами. Некоторые с тапком.', 'Passers-by now stop under your windows. Some with a slipper in hand.'} }, { {'Можно, но за $6', 'Yes, for $6'}, { cash = 6, mood = 4 }, {'Он заплатил сразу и сыграл что-то ироничное.', 'He paid at once and played something ironic.'} }, { {'Нельзя', 'No'}, { mood = -4 }, {'Пианино увезли. Жилец по вечерам стучит пальцами по столу.', 'The piano was taken away. In the evenings he drums his fingers on the table.'} } } },
  orchard = { t = {'Урожай', 'Harvest'}, x = {'Яблоня решила отыграться за все годы: ветки лежат на земле, соседи приносят вёдра и смотрят с надеждой.', 'The apple tree decided to make up for all the years: its branches lie on the ground, and neighbours come with buckets and hope.'},
    o = { { {'Раздать соседям', 'Give to the neighbours'}, { trust = 8, fame = 4, mood = 8 }, {'Месяц вас угощали вашими же яблоками в разных пирогах.', 'For a month you were treated to your own apples in various pies.'} }, { {'Отвезти на рынок', 'Take to the market'}, { cash = 11, energy = -14 }, {'Купили всё. Даже червивые, «для честности».', 'Everything was sold. Even the wormy ones, "for honesty".'} }, { {'Варить варенье', 'Make jam'}, { rations = 4, energy = -10 }, {'Двадцать банок. Крышек было девятнадцать.', 'Twenty jars. There were nineteen lids.'} } } },
  guests = { t = {'Просители', 'Visitors asking'}, x = {'С тех пор как у вас завелись деньги, в дверь стучат чаще. Сегодня трое: дальний родственник, изобретатель и дама из общества помощи.', 'Since you have money, there are more knocks on the door. Three today: a distant relative, an inventor and a lady from the aid society.'},
    o = { { {'Дать обществу $25', 'Give the society $25'}, { cash = -25, fame = 14, mood = 8 }, {'В приюте появились новые одеяла. И ваша фамилия, с ошибкой.', 'The shelter got new blankets. And your surname, misspelled.'} }, { {'Дать изобретателю $30', 'Give the inventor $30'}, function(p, a) if p.cash < 30 then V.err = L('Нужно $30.', 'You need $30.'); return false end; local ok = dice(5) <= 2; return Scene.fx(p, { cash = ok and 45 or -30, mood = 4 }, a) .. (ok and L(' Машинка для чистки картошки пошла! Ваша доля уже здесь.', ' The potato peeler sells! Here is your share.') or L(' Аппарат взлетел. Это был аппарат для чистки картошки.', ' The machine took off. It was a potato peeler.')) end }, { {'Никого не принимать', 'See nobody'}, { fame = -4, stress = -2 }, {'За дверью долго спорили, кто из них виноват.', 'They argued outside for a long time about whose fault it was.'} } } },
})

local function week(p, led)
  for _, e in ipairs(Items.allProps()) do
    local cid, h = e[1], e[2]
    local t = W.Cities()[cid]
    if not h.tenant and h.cond >= 3 then
      local n = Home.roomIncome(h, t)
      if n > 0 then
        p.cash = p.cash + n; h.wear = (h.wear or 0) + 1
        if led then led.earned = led.earned + n end
      end
    end
    if has(h, 'garden') and V.current() >= 5 and V.current() <= 10 and cid == W.S(V.hero) then
      local st = Store.swapActiveTown(cid)
      if (st.locker[1] or 0) < 12 then st.locker[1] = (st.locker[1] or 0) + 2; st.dirty = true end
    end
  end
  local h = Home.here()
  if h then
    local shelves = Home.count(h, 'books')
    if shelves > 0 then local c, lv = topCraft(p); if lv > 0 then Hero.gainCraft(p, c, min(2, shelves)) end end
    if has(h, 'gym') then Hero.heal(p, 1) end
    if has(h, 'office') then Hero.gainCraft(p, 16, 1) end
    if has(h, 'stove') and (V.current() >= 11 or V.current() <= 3) then Hero.heal(p, 1) end
    if has(h, 'pipes') then Hero.heal(p, 2) end
    if has(h, 'nursery') and V.Family then for _, k in ipairs(V.Family.atHome()) do k.bond = min(100, k.bond + 1) end end
  end
  if (V.elapsed or 0) < Home.gap then return end
  local can = {}
  if h then
    can = { 'mice', 'wall' }
    if h.cond <= 7 then can[#can + 1] = 'leak'; can[#can + 1] = 'leak' end
    if has(h, 'rent') then can[#can + 1] = 'lodger' end
    if has(h, 'garden') and (V.current() == 9 or V.current() == 8) then can[#can + 1] = 'orchard'; can[#can + 1] = 'orchard' end
  end
  if p.cash >= 600 and W.S(V.hero) then can[#can + 1] = 'guests' end
  if #can > 0 and dice(3) == 1 then
    local k = can[dice(#can)]
    if k ~= Home.last and Scene.push(k, {}) then Home.last = k; Home.gap = (V.elapsed or 0) + 35 + dice(30) end
  end
end

-- Money draws expenses: each month a share of what lies above $300, and something for every spare house
function Home.monthTax(p)
  local extra = -1
  extra = extra + #Items.allProps()
  return max(0, round((p.cash - Home.free) * 0.015)) + max(0, extra) * 4
end

local function day(p, led)
  local h = Home.here()
  if h then
    if has(h, 'stove') and (V.current() >= 11 or V.current() <= 3) then p.energy = min(100, p.energy + 5) end
    if has(h, 'bed') then p.energy = min(100, p.energy + 4) end
    if has(h, 'kitchen') then p.satiety = min(100, p.satiety + 5) end
    if has(h, 'living') then p.mood = min(100, (p.mood or 60) + 2) end
    if has(h, 'gym') then p.stress = max(0, (p.stress or 0) - 1) end
    if has(h, 'plant') then p.mood = max(0, (p.mood or 60) - 2) end
    if has(h, 'power') then p.mood = min(100, (p.mood or 60) + 2) end
    if has(h, 'pipes') then p.stress = max(0, (p.stress or 0) - 1) end
    if has(h, 'bath') then p.stress = max(0, (p.stress or 0) - 3) end
  end
  local m = V.current()
  if Home.mon ~= m then
    if Home.mon then
      local tax = min(p.cash, Home.monthTax(p))
      if tax > 0 then p.cash = p.cash - tax; if led then led.tax = (led.tax or 0) + tax end end
    end
    Home.mon = m
  end
end

local function drawHome()
  local h, cid = Home.target()
  if not h then V.screen = W.S(V.hero) and 'housing' or 'map'; return end
  V.House.screen(h, cid)
end

local function reset() Home.gap, Home.mon, Home.workDay, Home.last = 30, nil, -1, nil end
App.reg('home', {
  reset = reset,
  day_step = day,
  week_end = week,
  extra = function()
    local up = {}
    for cid, h in pairs(Items.ownedHome) do if h.up then up[cid] = h.up end end
    return { u = up, g = Home.gap, m = Home.mon, w = Home.workDay, l = Home.last }
  end,
  setExtra = function(x)
    reset()
    for cid, up in pairs(x.u or {}) do if Items.ownedHome[cid] then Items.ownedHome[cid].up = up end end
    Home.gap, Home.mon, Home.workDay, Home.last = x.g or (V.elapsed or 0) + 30, x.m, x.w or -1, x.l
  end,
  screens = { home_up = drawHome },
})
