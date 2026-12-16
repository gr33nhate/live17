-- 19_market.lua: vehicles of many makes and homes of many kinds, each with its own price and condition
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Hero, Items, Transit = V.World, V.Civic, V.Hero, V.Items, V.Transit
local function T(v) return L(v[1], v[2]) end

local function Town_word(g) return V.Town and V.Town.word(g) or '' end
local Market = { sold = {}, seen = {} }
V.Market = Market
local function now() return V.elapsed or 0 end

-- id, kind, name, sold new from, to, price, hours per hex (off road, on a good road), breakdown % off road, tank, cargo kg and litres, what it is
local CARS = {
  {1, 'cart', {'Велосипед «Стриж»','"Swift" bicycle'}, 1890, 2100, 22, 1.5, 1.1, 0, 0, 10, 15, {'легко и без сена','light, needs no hay'}},
  {2, 'cart', {'Телега','Farm cart'}, 0, 1960, 38, 2.0, 1.7, 0, 0, 60, 90, {'возит много, едет медленно','carries a lot, moves slowly'}},
  {3, 'cart', {'Рессорная бричка','Sprung chaise'}, 0, 1945, 66, 1.5, 1.1, 0, 0, 40, 60, {'быстрая, для поездок','quick, made for travel'}},
  {4, 'cart', {'Крытый фургон','Covered wagon'}, 0, 1945, 88, 2.1, 1.8, 0, 0, 120, 190, {'почти дом на колёсах','almost a house on wheels'}},
  {5, 'car', {'«Форвард-Т»','Forward T'}, 1910, 1930, 260, 1.1, 0.75, 14, 18, 90, 140, {'простая и живучая','simple and tough'}},
  {6, 'car', {'«Лань»','Fallow'}, 1928, 1952, 340, 1.0, 0.6, 18, 20, 110, 170, {'семейная легковая','a family car'}},
  {7, 'car', {'«Волан Люкс»','Volant Luxe'}, 1932, 1960, 620, 0.9, 0.5, 24, 24, 120, 190, {'быстрая и дорогая','fast and expensive'}},
  {8, 'car', {'Полуторка «Битюг»','Percheron lorry'}, 1924, 1962, 480, 1.2, 0.8, 9, 26, 320, 520, {'грузовик для дела','a lorry for business'}},
  {9, 'car', {'Мотоцикл «Кузнечик»','Grasshopper motorcycle'}, 1920, 2100, 140, 0.9, 0.55, 12, 12, 15, 20, {'дёшево и с ветром','cheap and breezy'}},
  {10, 'car', {'«Заря»','Dawn'}, 1954, 1986, 420, 0.9, 0.45, 15, 24, 120, 200, {'надёжная городская','a reliable town car'}},
  {11, 'car', {'«Кабан 4×4»','Boar off-roader'}, 1947, 2100, 560, 0.8, 0.6, 4, 28, 170, 260, {'не боится бездорожья','not afraid of bad roads'}},
  {12, 'car', {'«Пони»','Pony'}, 1958, 1992, 250, 1.0, 0.55, 20, 16, 70, 110, {'крошечная, но своя','tiny, but your own'}},
  {13, 'car', {'«Меридиан»','Meridian'}, 1978, 2100, 720, 0.8, 0.35, 16, 30, 140, 230, {'дальняя дорога в радость','made for long roads'}},
  {14, 'car', {'Грузовик «Атлант»','Atlas truck'}, 1960, 2100, 900, 1.0, 0.6, 8, 36, 650, 1100, {'возит целый цех','carries a whole workshop'}},
  {15, 'boat', {'Плоскодонка','Punt'}, 0, 2100, 30, 2.2, 2.2, 0, 0, 40, 60, {'для озёр и тихих берегов','for lakes and quiet shores'}},
  {16, 'boat', {'Парусная лодка','Sailing boat'}, 0, 2100, 74, 1.4, 1.4, 0, 0, 70, 110, {'ходит под парусом','goes under sail'}},
  {17, 'boat', {'Катер «Чайка»','Seagull launch'}, 1918, 2100, 280, 0.8, 0.8, 0, 0, 90, 140, {'самый быстрый на воде','the fastest on water'}},
}
Market.CARS = CARS
-- vehicles bought before the market existed have no make: the nearest one stands in for it
local OLD = { cart = 2, car = 6, boat = 15 }
function Transit.spec(v) return CARS[v.m or OLD[v.kind] or 2] end
function Transit.name(v)
  local s = CARS[v.m or 0]
  return s and T(s[3]) or v.kind == 'car' and L('Автомобиль','Automobile') or v.kind == 'cart' and L('Повозка','Cart') or L('Лодка','Boat')
end
function Transit.hexHours(v, good) local s = Transit.spec(v); return s[good and 8 or 7] end
function Transit.tank(v) return max(1, Transit.spec(v)[10]) end
function Transit.fixCost(v)
  local garage = Items.ownedHome[W.S(V.hero) or 0]
  return max(4, round(Transit.spec(v)[6] * 0.045 * (V.Home.has(garage, 'garage') and 0.5 or 1)))
end
function Transit.value(v) return max(3, round(Transit.spec(v)[6] * (0.1 + 0.055 * v.cond))) end

local function bucket(d) return fl(now() / d) + (V.year or 0) * 3 end
local WHO = { {'вдова аптекаря','the pharmacist\'s widow'}, {'отставной капитан','a retired captain'}, {'гараж на выезде','a garage at the edge of town'}, {'учитель физики','a physics teacher'}, {'наследники','the heirs'}, {'фермер с холмов','a hill farmer'}, {'бывший таксист','a former cabman'}, {'комиссионер','a dealer'} }

-- What is on offer this fortnight. The seller names a condition, the real one may be worse
function Market.vehicles(cid)
  local t = W.Cities()[cid]
  if not t or t.ghost then return {} end
  local b, out = bucket(14), {}
  local can = {}
  local shore = false
  for _, c in ipairs(t.cells) do for d = 1, 6 do local n = W.near(c, d); if n and W.W(n) ~= nil then shore = true end end end
  for _, s in ipairs(CARS) do
    if V.year >= s[4] and V.year <= s[5] + 22 and (s[2] ~= 'boat' or shore) then can[#can + 1] = s end
  end
  local n = 3 + min(3, t.class)
  local used = {}
  for k = 1, n do
    local s = can[roll(cid * 71 + k, b + 91, #can)]
    if s and not used[s[1]] then
      used[s[1]] = true
      local new = V.year <= s[5] and roll(cid * 73 + k, b + 92, 3) == 1 and (s[2] ~= 'car' or t.class >= 2)
      local cond = new and 10 or 1 + roll(cid * 79 + k, b + 93, 8)
      local said = new and 10 or min(9, cond + roll(cid * 83 + k, b + 94, 3) - 1)
      local old = V.year > s[5] and 0.8 or 1
      local price = max(4, round(s[6] * (new and 1 or (0.16 + 0.065 * said)) * old * (88 + roll(cid * 89 + k, b + 95, 27)) / 100))
      local key = cid .. ':' .. b .. ':' .. s[1]
      if not Market.sold[key] then out[#out + 1] = { s = s, new = new, cond = cond, said = said, price = price, key = key, who = WHO[roll(cid + k * 7, b + 96, #WHO)] } end
    end
  end
  return out
end
function Market.sharp(p) return Hero.craftLevel(p, 6) >= 20 or Hero.craftLevel(p, 19) >= 20 end
function Market.buyVehicle(o)
  local p = V.person
  if p.cash < o.price then return false, L('Не хватает ', 'You are short of ') .. V.dollars(o.price - p.cash) .. '.' end
  return App.tx(function()
    p.cash = p.cash - o.price
    Market.sold[o.key] = now()
    local vid = 1
    for _, v in ipairs(Transit.vehicles) do vid = max(vid, v.id + 1) end
    Transit.vehicles[#Transit.vehicles + 1] = { id = vid, kind = o.s[2], hex = V.hero, cond = o.cond, fuel = o.s[2] == 'car' and fl(o.s[10] / (o.new and 1 or 3)) or 0, m = o.s[1] }
    Transit.activeVid = vid; Transit.syncHere()
    V.log(L('Покупка','Purchase'), T(o.s[3]) .. ', ' .. V.dollars(o.price) .. '.')
    if o.said > o.cond then V.err = L('Дома выяснилось: состояние не ', 'It turned out the condition is not ') .. o.said .. L(', а ', ' but ') .. o.cond .. '/10.' end
    return true
  end)
end
function Market.sellVehicle(v)
  local got = Transit.value(v)
  return App.tx(function()
    V.person.cash = V.person.cash + got
    for k, e in ipairs(Transit.vehicles) do if e == v then table.remove(Transit.vehicles, k); break end end
    Transit.activeVid = 0; Transit.syncHere(); W.updateRoutes()
    V.err = L('Продано за ', 'Sold for ') .. V.dollars(got) .. '.'
    return true
  end)
end

-- Side view of a vehicle, one or two strokes
local function carIcon(x, y, s)
  local A, oy = W.Art, V.oy
  y = y + oy; V.oy = 0
  local id, k = s[1], s[2]
  local function wheel(cx, r) A.stroke({ cx - r, y, cx - fl(r * 0.7), y - fl(r * 0.7), cx, y - r, cx + fl(r * 0.7), y - fl(r * 0.7), cx + r, y, cx + fl(r * 0.7), y + fl(r * 0.7), cx, y + r, cx - fl(r * 0.7), y + fl(r * 0.7), cx - r, y }); A.ink(cx - 1, y - 1, 3, 3) end
  if id == 1 or id == 9 then
    wheel(x + 12, 10); wheel(x + 46, 10)
    A.stroke({ x + 12, y, x + 22, y - 16, x + 40, y - 16, x + 28, y, x + 12, y, x + 22, y - 16, x + 20, y - 20, x + 26, y - 20, x + 22, y - 16, x + 28, y, x + 40, y - 16, x + 46, y, x + 39, y - 22, x + 45, y - 24 })
    if id == 9 then A.ink(x + 24, y - 12, 14, 9); A.ink(x + 18, y - 22, 18, 4) end
  elseif k == 'cart' then
    wheel(x + 14, 9); wheel(x + 46, 9)
    A.stroke({ x + 4, y - 10, x + 58, y - 10, x + 62, y - 22, x + 2, y - 22, x + 4, y - 10, x + 4, y - 16, x + 60, y - 16 })
    if id == 4 then A.stroke({ x + 4, y - 22, x + 6, y - 38, x + 20, y - 43, x + 44, y - 43, x + 58, y - 38, x + 60, y - 22, x + 44, y - 22, x + 44, y - 43, x + 20, y - 43, x + 20, y - 22 }) elseif id == 3 then A.stroke({ x + 4, y - 22, x + 8, y - 36, x + 30, y - 38, x + 34, y - 30, x + 14, y - 22 }) end
    A.stroke({ x + 60, y - 14, x + 74, y - 12 })
  elseif k == 'boat' then
    A.stroke({ x + 2, y - 8, x + 70, y - 8, x + 60, y + 4, x + 12, y + 4, x + 2, y - 8, x + 12, y - 4, x + 66, y - 4 })
    if id == 16 then A.stroke({ x + 34, y - 8, x + 34, y - 44, x + 60, y - 12, x + 34, y - 12, x + 34, y - 40, x + 14, y - 12, x + 34, y - 12 }) elseif id == 17 then A.stroke({ x + 24, y - 8, x + 28, y - 20, x + 46, y - 20, x + 50, y - 8, x + 37, y - 8, x + 37, y - 20 }) end
    A.stroke({ x - 2, y + 8, x + 8, y + 6, x + 18, y + 8, x + 28, y + 6, x + 38, y + 8, x + 48, y + 6, x + 58, y + 8, x + 70, y + 6 })
  elseif id == 8 or id == 14 then
    wheel(x + 14, 8); wheel(x + 58, 8)
    A.stroke({ x + 2, y - 5, x + 2, y - 30, x + 42, y - 30, x + 42, y - 5, x + 2, y - 5, x + 2, y - 22, x + 42, y - 22, x + 42, y - 14, x + 2, y - 14 })
    A.stroke({ x + 44, y - 5, x + 44, y - 28, x + 58, y - 28, x + 63, y - 16, x + 72, y - 14, x + 72, y - 5, x + 44, y - 5 }); A.stroke({ x + 48, y - 17, x + 48, y - 24, x + 56, y - 24, x + 59, y - 17, x + 48, y - 17 })
  else
    local low = id == 13 or id == 10 or id == 12
    wheel(x + 15, 8); wheel(x + 56, 8)
    A.stroke({ x + 2, y - 4, x + 2, y - 15, x + 14, y - 18, x + 20, y - (low and 29 or 33), x + (low and 42 or 46), y - (low and 29 or 33), x + (low and 52 or 48), y - 18, x + 70, y - 14, x + 72, y - 4, x + 2, y - 4, x + 2, y - 10, x + 72, y - 10 })
    A.stroke({ x + 19, y - 18, x + 23, y - 27, x + 32, y - 27, x + 32, y - 18, x + 19, y - 18 }); A.stroke({ x + 35, y - 18, x + 35, y - 27, x + 42, y - 27, x + 46, y - 18, x + 35, y - 18 })
  end
  V.oy = oy
end

local function drawCars()
  local cid, p = W.S(V.hero), V.person
  local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(L('Рынок транспорта','Vehicle market'), L('Кошелёк ','Wallet ') .. V.dollars(p.cash) .. L(' · объявления меняются раз в две недели',' · offers change every two weeks'))
  local list = Market.vehicles(cid)
  if #list == 0 then V.wrap(L('Сейчас никто ничего не продаёт. Загляните через пару недель.', 'Nobody is selling anything now. Come back in a couple of weeks.'), 84, 444, 26) end
  local a, b = V.pager(632, #list, 4)
  for k = a, b do
    local o = list[k]
    local s, y = o.s, 70 + (k - a) * 138
    local known = o.new or Market.sharp(p) or Market.seen[o.key]
    V.card(8, y, 464, 132)
    carIcon(20, y + 56, s)
    V.bold(108, y + 8, T(s[3]), 240, 20)
    V.bold(352, y + 8, V.dollars(o.price), 112, 20, true)
    V.text(108, y + 34, o.new and L('новая, 10/10','new, 10/10') or known and (L('проверено: ','checked: ') .. o.cond .. '/10') or (L('со слов хозяина ','the owner says ') .. o.said .. '/10'), 250, 17)
    V.text(108, y + 56, T(s[13]) .. (o.new and '' or ' · ' .. T(o.who)), 356, 16)
    V.text(18, y + 80, L('груз +','cargo +') .. s[11] .. L(' кг',' kg') .. (s[10] > 0 and L(' · бак ',' · tank ') .. s[10] or ''), 216, 16)
    V.text(18, y + 102, L('час пути: ','an hour: ') .. fl(5 / s[8] + 0.5) .. L(' км по шоссе',' km on a road'), 216, 16)
    if not known then
      V.btn(236, y + 80, 112, 46, L('Осмотр $3','Check $3'), function()
        if p.cash < 3 then V.err = L('Нужно $3.', 'You need $3.'); return end
        App.tx(function() p.cash = p.cash - 3; Market.seen[o.key] = now() end)
        V.err = o.cond < o.said and L('Механик покачал головой: на деле ', 'The mechanic shook his head: really ') .. o.cond .. '/10.' or L('Механик кивнул: хозяин не врёт.', 'The mechanic nodded: the owner is honest.')
      end)
    end
    V.btn(352, y + 80, 112, 46, L('Купить','Buy'), function()
      V.confirm(L('Купить: ', 'Buy: ') .. T(s[3]) .. '?', L('Цена ', 'Price ') .. V.dollars(o.price) .. L(', состояние ', ', condition ') .. (known and o.cond or o.said) .. '/10' .. (known and '' or L(' со слов хозяина', ' by the owner\'s word')) .. L('. У вас ', '. You have ') .. V.dollars(p.cash) .. '.', function()
        local ok, m = Market.buyVehicle(o); if ok then V.open('transit', 2) else V.err = m end
      end, L('Купить','Buy'))
    end)
  end
  V.bottom(V.go('transit'))
end

-- ---------------------------------------------------------------- homes
-- name, share of the standard house price, rooms, has a yard, improvements already there, from class, text
local HOMES = {
  { {'Комната в мансарде','Attic room'}, 0.30, 1, false, {}, 1, {'низкий потолок и лучший вид в городе','a low ceiling and the best view in town'}, { { 1 } } },
  { {'Квартира','Flat'}, 0.62, 2, false, {}, 2, {'две комнаты, соседи слышат всё','two rooms, the neighbours hear everything'}, { { 2 } } },
  { {'Старый домик','Old cottage'}, 0.55, 2, true, { garden = 1 }, 1, {'скрипит, зато с яблоней','it creaks, but has an apple tree'}, { { 2 }, { 1, 1 } } },
  { {'Дом','House'}, 1.0, 3, true, {}, 1, {'крепкие стены и двор','solid walls and a yard'}, { { 2, 1 }, { 3 } } },
  { {'Большая квартира','Large flat'}, 1.15, 4, false, { books = 1 }, 3, {'высокие окна, паркет, библиотека','tall windows, parquet, a library'}, { { 4 } } },
  { {'Дом с мастерской','House with a workshop'}, 1.3, 4, true, { work = 1 }, 1, {'прежний хозяин был столяром','the former owner was a joiner'}, { { 4 }, { 2, 2 }, { 3, 1 } } },
  { {'Особняк','Mansion'}, 2.6, 8, true, { stove = 1, books = 1, garden = 1 }, 2, {'лепнина, сад и эхо в коридорах','stucco, a garden and echoing halls'}, { { 4, 4 }, { 3, 3, 2 } } },
  { {'Длинный барак','Long barrack'}, 0.95, 6, true, {}, 1, {'один этаж, шесть дверей в ряд','one floor, six doors in a row'}, { { 6 } } },
  { {'Длинный двухэтажный дом','Long two-storey house'}, 2.4, 10, true, { stove = 1 }, 2, {'два этажа по пять комнат, хоть гостиницу открывай','two floors of five rooms, fit for an inn'}, { { 5, 5 } } },
  { {'Доходный дом','Tenement house'}, 3.0, 12, true, { pipes = 1 }, 3, {'двенадцать комнат, четыре этажа и вечный сквозняк на лестнице','twelve rooms, four floors and an eternal draught on the stairs'}, { { 3, 3, 3, 3 }, { 4, 4, 4 } } },
  { {'Дом-башня','Tower house'}, 0.9, 3, true, {}, 1, {'по комнате на этаж: за чаем ходят вверх','one room per floor: tea is upstairs'}, { { 1, 1, 1 }, { 1, 1, 1, 1 } } },
}
Market.HOMES = HOMES
function Market.homeName(h) return h and h.tp and HOMES[h.tp] and T(HOMES[h.tp][1]) or L('Собственный дом','Own house') end
function Market.hasYard(h) return not h.tp or HOMES[h.tp] == nil or HOMES[h.tp][4] end
function Market.homes(cid)
  local t = W.Cities()[cid]
  local base = t and not t.ghost and Items.homePrice(t)
  if not base then return {} end
  local b, out, used = bucket(28), {}, {}
  for k = 1, 3 + min(3, t.class) do
    local tp = roll(cid * 61 + k, b + 71, #HOMES)
    local var = roll(cid * 71 + k, b + 74, #HOMES[tp][8])
    local h = HOMES[tp]
    if t.class >= h[6] and not used[tp] then
      used[tp] = true
      local cond = 1 + roll(cid * 67 + k, b + 72, 9)
      local key = 'h' .. cid .. ':' .. b .. ':' .. tp
      if not Market.sold[key] then
        local rooms = 0
        for _, q in ipairs(h[8][var]) do rooms = rooms + q end
        out[#out + 1] = { tp = tp, h = h, shape = h[8][var], rooms = rooms, cond = cond, key = key, price = max(20, round(base * h[2] * (0.34 + 0.07 * cond) * (90 + roll(cid + k, b + 73, 21)) / 100)) }
      end
    end
  end
  table.sort(out, function(x, y) return x.price < y.price end)
  return out
end
function Market.buyHome(cid, o)
  local p, t = V.person, W.Cities()[cid]
  if p.cash < o.price then return false, L('Не хватает ', 'You are short of ') .. V.dollars(o.price - p.cash) .. '.' end
  return App.tx(function()
    p.cash = p.cash - o.price
    local rent = round((Civic.monthlyRoomRent(t) or 40) * o.h[2])
    local up = {}
    for k in pairs(o.h[5]) do up[k] = 1 end
    local new = { cond = o.cond, upkeep = max(4, round(rent * 0.18)), tenant = false, rentRate = rent, tp = o.tp, f = o.h[2], up = up }
    V.Home.rooms(new, o.shape)
    for i, h in pairs(V.Owner.notice(cid)) do if h ~= true and h.key == o.key then new.at = i end end
    V.estate = Items.addProp(cid, new)
    if new.at then V.Town.own[cid] = V.Town.own[cid] or {}; V.Town.own[cid][new.at] = { k = 'home' }; V.Town.touch() end
    Market.sold[o.key] = now()
    V.log(L('Дом','Home'), T(o.h[1]) .. ', ' .. W.title(t) .. L(': куплено за ', ': bought for ') .. V.dollars(o.price) .. '.')
    return true
  end)
end
local function homeIcon(x, y, shape, yard) V.House.facade(x, y, shape, yard) end
local function drawHomes()
  local cid, p = W.S(V.hero), V.person
  local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(L('Жильё на продажу','Homes for sale'), W.title(t) .. L(' · кошелёк ',' · wallet ') .. V.dollars(p.cash) .. L(' · новое каждый месяц',' · new every month'))
  local list = Market.homes(cid)
  if #list == 0 then V.wrap(L('Сейчас ничего не продают. Загляните через месяц.', 'Nothing is for sale now. Come back in a month.'), 84, 444, 26) end
  local a, b = V.pager(632, #list, 4)
  for k = a, b do
    local o = list[k]
    local y = 70 + (k - a) * 138
    V.card(8, y, 464, 132)
    homeIcon(14, y + 84, o.shape, o.h[4])
    V.bold(104, y + 8, T(o.h[1]), 250, 20)
    V.bold(356, y + 8, V.dollars(o.price), 108, 20, true)
    V.text(104, y + 34, L('комнат ','rooms ') .. o.rooms .. (#o.shape > 1 and L(', этажей ',', floors ') .. #o.shape or '') .. L(' · сост. ',' · cond. ') .. o.cond .. '/10' .. (o.h[4] and L(' · двор',' · yard') or ''), 356, 17)
    V.text(104, y + 56, T(o.h[7]), 356, 16)
    local x = {}
    for _, u in ipairs(V.Home and V.Home.UP or {}) do if o.h[5][u[1]] then x[#x + 1] = V.lower(V.Home.upName(u, cid)) end end
    for _, u in ipairs(V.Home and V.Home.ROOMS or {}) do if o.h[5][u[1]] then x[#x + 1] = V.lower(T(u[2])) end end
    V.text(18, y + 94, #x > 0 and L('уже есть: ','included: ') .. table.concat(x, ', ') or o.cond < 4 and L('нужен большой ремонт','needs a lot of repair') or '', 326, 16)
    V.btn(352, y + 80, 112, 46, L('Купить','Buy'), function()
      V.confirm(L('Купить: ', 'Buy: ') .. T(o.h[1]) .. '?', L('Цена ', 'Price ') .. V.dollars(o.price) .. L(', состояние ', ', condition ') .. o.cond .. L('/10. У вас ', '/10. You have ') .. V.dollars(p.cash) .. '.', function()
        local ok, m = Market.buyHome(cid, o); if ok then V.screen = 'estate' else V.err = m end
      end, L('Купить','Buy'))
    end)
  end
  V.bottom(V.go('housing'))
end

-- ---------------------------------------------------------------- one property: live in it, let it, equip it, sell it
local function drawEstate()
  local h, cid = V.Home.target()
  if not h then V.screen = W.S(V.hero) and 'housing' or 'map'; return end
  local p, t = V.person, W.Cities()[cid]
  local up = h.up or {}
  local living = h == Items.ownedHome[cid] and p.housing == 'own'
  V.header(Market.homeName(h), W.title(t) .. L(' · состояние ',' · condition ') .. h.cond .. '/10 · ' .. Town_word(h.cond))
  V.card(8, 72, 464, 96)
  homeIcon(14, 160, V.Home.shape(h), Market.hasYard(h))
  V.text(116, 82, L('Содержание $','Upkeep $') .. max(1, round(h.upkeep / 4)) .. L(' в неделю',' a week'), 348, 18)
  V.text(116, 108, L('Продать можно за ','Would sell for ') .. V.dollars(Items.homeValue(cid, h)), 348, 18)
  V.bold(116, 134, h.tenant and (h.cond >= 3 and L('Доход $','Income $') .. Items.rentIncome(h, t) .. L(' в неделю',' a week') or L('Жильцов нет: нужен ремонт','No tenants: needs repair')) or living and L('Здесь вы живёте','You live here') or L('Пустует','Empty'), 348, 19)
  V.bold(16, 182, L('Как используется','How it is used'), 448, 19)
  local function mode(y, on, label, sub, fn)
    V.card(8, y, 464, 58, fn)
    if on then V.box(11, y + 3, 458, 52); V.box(12, y + 4, 456, 50) end
    V.bold(20, y + 6, (on and '● ' or '') .. label, 440, 19)
    V.text(20, y + 32, sub, 440, 16)
  end
  mode(210, living, L('Живу здесь сам','I live here'), L('свой дом: +75 бодрости, нервы -8 за ночь','your own home: +75 energy, stress -8 a night'), function()
    if V.Home.ownRooms(h) == 0 then V.err = L('Все комнаты сданы, самому лечь негде. Освободите хотя бы одну.', 'Every room is let, there is nowhere to sleep. Keep at least one.'); return end
    App.tx(function() Items.moveInto(cid, h) end)
  end)
  mode(274, h.tenant and h.mode == nil, L('Сдаю семье','Let to a family'), '$' .. Items.rentIncome(h, t, 'family') .. L(' в неделю, износ спокойный',' a week, calm wear'), function()
    if h.cond < 3 then V.err = L('Сначала ремонт: хотя бы 3/10.', 'Repair first: at least 3/10.'); return end
    App.tx(function() h.tenant, h.mode = true, nil; Items.syncHousing() end)
    if p.housing == 'none' then V.err = L('Сдано. Теперь вам самому нужен угол: «Где живу».', 'Let. Now you need a bed yourself: see Where I live.') end
  end)
  local by = V.Home.roomIncome(h, t)
  mode(338, h.tenant and h.mode ~= nil, L('Сдаю по комнатам','Let room by room'), by > 0 and ('$' .. by .. L(' в неделю, комнат под сдачу: ',' a week, rooms let: ') .. V.Home.count(h, 'rent') + V.Home.count(h, 'dorm') + V.Home.count(h, 'shop') + V.Home.count(h, 'plant')) or L('сначала отведите под это комнаты','first set rooms aside for it'), function()
    if h.cond < 3 then V.err = L('Сначала ремонт: хотя бы 3/10.', 'Repair first: at least 3/10.'); return end
    local function on() App.tx(function() h.tenant, h.mode = true, 'rooms'; Items.syncHousing() end) end
    if by > 0 then on() else
      local n, price, go = V.Home.allLet(h, 'rent')
      V.confirm(L('Переделать все комнаты под сдачу?', 'Turn every room into one to let?'), L('Комнат: ', 'Rooms: ') .. n .. L(', цена ', ', price ') .. V.dollars(price) .. L('. По одной их можно менять в «Комнатах».', '. One by one they can be changed in Rooms.'), function() if go() then on() end end, L('Переделать','Do it'))
    end
  end)
  V.btn(8, 408, 228, 56, L('Ремонт $','Repair $') .. Items.repairCost(cid, h) .. ' (+1)', function()
    local c = Items.repairCost(cid, h)
    if h.cond >= 10 then V.err = L('Всё в отличном состоянии.', 'It is in top condition.'); return end
    if p.cash < c then V.err = L('Не хватает денег.', 'Not enough money.'); return end
    App.tx(function() p.cash = p.cash - c; h.cond = h.cond + 1; h.wear = 0 end)
  end)
  V.btn(244, 408, 228, 56, L('Комнаты','Rooms') .. ': ' .. V.Home.total(h), V.go('home_up'))
  if not up.furn then V.btn(8, 470, 464, 52, L('Мебель для жильцов · $22 (плата +20%)','Furniture for tenants · $22 (+20% rent)'), function() V.Home.buildKey('furn') end)
  else V.text(16, 484, L('Мебель для жильцов есть: плата +20%.', 'Furnished for tenants: +20% rent.'), 448, 18) end
  V.btn(8, 530, 464, 52, L('Продать за ','Sell for ') .. V.dollars(Items.homeValue(cid, h)), function()
    local v = Items.homeValue(cid, h)
    V.confirm(L('Продать?', 'Sell it?'), Market.homeName(h) .. L('. Вы получите ', '. You will get ') .. V.dollars(v) .. L('. Вернуть сделку нельзя.', '. The deal cannot be undone.'), function()
      App.tx(function() p.cash = p.cash + v; Items.removeProp(cid, h); V.estate = nil; V.log(L('Дом','Home'), Market.homeName(h) .. ', ' .. W.title(t) .. L(': продано за ', ': sold for ') .. V.dollars(v) .. '.') end)
      V.open('housing', 2)
    end, L('Продать','Sell'))
  end)
  V.wrap(L('За каждое жильё сверх первого берут $4 налога в месяц. Плата растёт с состоянием, отоплением, водой и светом.', 'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'), 594, 444, 22, 4)
  V.bottom(function() V.open('housing', 2) end)
end

App.reg('market', {
  reset = function() Market.sold, Market.seen = {}, {} end,
  week_end = function()
    for _, t in ipairs({ Market.sold, Market.seen }) do for k, d in pairs(t) do if now() - d > 60 then t[k] = nil end end end
    -- machines age; a garage keeps them
    for _, v in ipairs(Transit.vehicles) do
      local h = Items.ownedHome[W.S(v.hex) or 0]
      if not V.Home.has(h, 'garage') then
        v.wear = (v.wear or 0) + 1
        if v.wear >= 20 then v.wear = 0; v.cond = max(1, v.cond - 1) end
      end
    end
  end,
  extra = function()
    local vs, hs = {}, {}
    for _, v in ipairs(Transit.vehicles) do vs[v.id] = { m = v.m, w = v.wear } end
    for cid, h in pairs(Items.ownedHome) do hs[cid] = { t = h.tp, f = h.f, m = h.mode, r = h.r, a = h.at } end
    return { v = vs, h = hs, s = Market.sold, e = Market.seen }
  end,
  setExtra = function(x)
    Market.sold, Market.seen = x.s or {}, x.e or {}
    for _, v in ipairs(Transit.vehicles) do local a = x.v and x.v[v.id]; if a then v.m, v.wear = a.m, a.w end end
    for cid, a in pairs(x.h or {}) do local h = Items.ownedHome[cid]; if h then h.tp, h.f, h.mode, h.r, h.at = a.t, a.f, a.m, a.r, a.a end end
  end,
  screens = { cars = drawCars, homes = drawHomes, estate = drawEstate },
})
