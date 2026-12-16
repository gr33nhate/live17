-- 47_night.lua: a stranger's house at night. The houses are the same as those one can buy (19b_house.lua): other floors, other rooms, stairs
-- and doors every time. A move of the thief is a move of the house
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Hero, House, Home, Pen, Iso, O = V.World, V.Hero, V.House, V.Home, V.Pen, V.Iso, V.Odds
local M, EduLaw = V.Street, V.EduLaw
local K, dice = M.kit, V.Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

-- the kinds: name, type of the house (19_market.lua), shapes, what the ground floor and the upper floors are made of
local DWELL = {
  { {'Домик на окраине','A cottage on the outskirts'}, { 4, 3 }, { { 2, 1 }, { 3 }, { 2, 2 }, { 4 }, { 1, 1, 1 } }, { 'kitchen', 'living', 'work', 'empty' }, { 'nursery', 'empty', 'living' } },
  { {'Квартира над лавкой','A flat above a shop'}, { 6, 5 }, { { 3, 2 }, { 3, 3 }, { 4 }, { 5 }, { 2, 2, 1 } }, { 'shop', 'kitchen', 'empty', 'living' }, { 'living', 'books', 'nursery', 'kitchen' } },
  { {'Дом доктора','The doctor\'s house'}, { 4 }, { { 3, 3 }, { 4, 2 }, { 4, 3 }, { 3, 2, 1 } }, { 'office', 'kitchen', 'living', 'bath', 'garage' }, { 'books', 'office', 'nursery', 'living' } },
  { {'Особняк фабриканта','The factory owner\'s mansion'}, { 7 }, { { 4, 4 }, { 4, 3, 2 }, { 5, 4 }, { 3, 3, 3 }, { 5, 3, 1 } }, { 'living', 'kitchen', 'garage', 'bath', 'gym', 'office' }, { 'office', 'books', 'living', 'nursery', 'gym', 'bed' } },
}
M.DWELL = DWELL
-- what lies in a room; the price is for a middling house
local LOOT = {
  hall = { 3, {'зонт и мелочь в кармане пальто','an umbrella and change in a coat'}, {'перчатки, и обе на одну руку','gloves, both for one hand'} },
  kitchen = { 8, {'серебряные ложки, одна гнутая','silver spoons, one bent'}, {'банка с крупой, в крупе купюры','a jar of grain with notes in it'} },
  living = { 12, {'каминные часы','a mantel clock'}, {'портрет в рамке: рамка хорошая','a portrait in a frame: the frame is good'} },
  bed = { 24, {'шкатулка с кольцами','a box of rings'}, {'часы на тумбочке, рядом с чужим ухом','a watch on the night table, next to an ear'} },
  books = { 14, {'старинный атлас с золотым обрезом','an old atlas with gilt edges'}, {'деньги между страницами, на слове «честность»','money between the pages, at the word "honesty"'} },
  office = { 30, {'конверт под стопкой счетов','an envelope under the bills'}, {'печатка и пачка облигаций','a signet ring and a wad of bonds'} },
  nursery = { 3, {'копилка-поросёнок. Вам стало неловко','a piggy bank. You felt awkward'}, {'плюшевый заяц, в нём зашита монета','a plush hare with a coin sewn in'} },
  work = { 10, {'набор резцов в бархате','a set of chisels in velvet'}, {'микрометр, дорогой и точный','a micrometer, dear and exact'} },
  shop = { 18, {'выручка в жестянке из-под чая','the takings in a tea tin'}, {'коробка лучших перчаток','a box of the best gloves'} },
  gym = { 6, {'кубок за второе место','a cup for the second place'}, {'боксёрские перчатки с автографом','signed boxing gloves'} },
  bath = { 4, {'флакон духов, почти полный','a bottle of scent, nearly full'}, {'серебряная мыльница','a silver soap dish'} },
  garage = { 11, {'инструменты и канистра','tools and a can of petrol'}, {'фара в коробке, новая','a headlamp in its box, new'} },
  empty = { 9, {'коробка старых писем, на дне монеты','a box of old letters, coins beneath'}, {'картина лицом к стене','a painting with its face to the wall'} },
}
local function roomName(k) return k == 'hall' and L('Прихожая','Hall') or Home.roomName(k) end

-- the n-th house of kind k in this town this week: rooms, stairs, the door, a dog, light
function M.plan(k, cid, n)
  local d, salt, q = DWELL[k], 611 + fl(now() / 7) * 4 + n, 0
  local function pick(m) q = q + 1; return roll(cid * 53 + k * 7 + q, salt, m) end
  local tp, shape = d[2][pick(#d[2])], d[3][pick(#d[3])]
  if tp == 5 then shape = { 3 + pick(2) } end
  local r, used = {}, {}
  local function kind(f)
    local list = f == 1 and d[4] or d[5]
    for _ = 1, 12 do local z = list[pick(#list)]; if (not used[z] or z == 'empty' and pick(3) == 1) and not (z == 'garage' and V.year < 1905) and not (tp == 5 and (z == 'garage' or z == 'bath' or z == 'shop')) then used[z] = true; return z end end
    for _, z in ipairs(list) do if not used[z] and not (z == 'garage' and V.year < 1905) then used[z] = true; return z end end
    return 'empty'
  end
  for f, c in ipairs(shape) do r[f] = {}; for i = 1, c do r[f][i] = 'empty' end end
  local side = shape[1] > (shape[2] or 0) and 1 or pick(2)
  local door = side == 1 and 1 or shape[1]; r[1][door] = 'hall'
  -- the owner sleeps as far from the door as the house allows
  local top = #shape == 1 and 1 or #shape == 2 and 2 or 1 + pick(2)
  local bed = top == 1 and (door == 1 and shape[1] or 1) or pick(shape[top]); r[top][bed] = 'bed'; used.bed = k < 4
  local must = k == 2 and tp ~= 5 and { 'shop', 'kitchen' } or { 'kitchen', 'living' }
  for f, row in ipairs(r) do for i, z in ipairs(row) do if z == 'empty' then
    local m = must[1]; if m and (f == 1 or #shape == 1) and not used[m] then r[f][i] = m; used[m] = true; table.remove(must, 1) else r[f][i] = kind(f) end
  end end end
  local st = {} -- st[f] = columns where stairs lead from floor f up; a large house has two flights
  for f = 1, #shape - 1 do local c = pick(shape[f + 1]); st[f] = { c }; if shape[f + 1] >= 3 and k >= 3 then st[f][2] = (c + 1 + pick(shape[f + 1] - 2) - 1) % shape[f + 1] + 1; if st[f][2] == c then st[f][2] = nil end end end
  local up = {}; if V.year >= 1905 and pick(3) > 1 then up.power = 1 end; if pick(2) == 1 then up.garden = 1 end
  return { tp = tp, r = r, st = st, door = door, up = up, cond = 3 + pick(3) + k, rentRate = pick(90), dog = k >= 2 and pick(5 - k) == 1 or nil, n = n }
end
local function count(r) local n = 0; for _, row in ipairs(r) do n = n + #row end; return n end
-- rooms are numbered from the ground floor, left to right
local function place(h, i) for f, row in ipairs(h.b.r) do if i <= #row then return f, i end; i = i - #row end end
local function number(h, f, c) local n = c; for k = 1, f - 1 do n = n + #h.b.r[k] end; return n end
function M.near(h, i)
  local f, c = place(h, i); local out, row = {}, h.b.r[f]
  if c > 1 then out[#out + 1] = i - 1 end; if c < #row then out[#out + 1] = i + 1 end
  for _, x in ipairs(h.b.st[f] or {}) do if x == c then out[#out + 1] = number(h, f + 1, c) end end
  for _, x in ipairs(h.b.st[f - 1] or {}) do if x == c then out[#out + 1] = number(h, f - 1, c) end end
  return out
end
local function joined(h, a, b) for _, k in ipairs(M.near(h, a)) do if k == b then return true end end end
-- the next room on the way from a to b
function M.onward(a, b, h)
  h = h or M.get().h
  if a == b then return a end
  local from, q = { [a] = a }, { a }
  for _, r in ipairs(q) do for _, k in ipairs(M.near(h, r)) do if not from[k] then from[k] = r; q[#q + 1] = k end end end
  if not from[b] then return a end
  while from[b] ~= a do b = from[b] end
  return b
end
local function kindOf(h, i) local f, c = place(h, i); return h.b.r[f][c] end

V.Rules.add('burgle', {'Чужой дом','A stranger\'s house'},
  {'Обойти комнаты, взять ценное и выйти через прихожую до рассвета.','Go through the rooms, take what is dear and leave by the hall before dawn.'},
  {'Нажмите на соседнюю комнату, чтобы перейти: двери соединяют комнаты, лестницы этажи. Тихий обыск занимает два хода, быстрый один, но шумит втрое. Замрите, и шум уляжется. Лучшее в спальне и кабинете, но хозяин спит в спальне.','Tap a neighbouring room to go there: doors join the rooms and stairs join the floors. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the office, and the owner sleeps in the bedroom.'},
  {'От шума хозяин просыпается и идёт на звук с лампой. Встретитесь: бежать, прятаться или драться. С первого этажа можно уйти и в окно, но это слышно. На рассвете просыпается весь дом.','Noise wakes the owner, who walks towards the sound with a lamp. If you meet you must run, hide or fight. From the ground floor you may also leave by a window, but it is heard. At dawn the whole house wakes.'})

-- ---------------------------------------------------------------- choosing a house
function M.scout(k)
  local cid = W.S(V.hero)
  if not cid or k > W.Cities()[cid].class + 1 then V.err = L('Таких домов здесь нет.', 'There are no such houses here.'); return false end
  M.look = k; V.screen = 'houses'; return true
end
function M.burgle(k, n)
  local cid, p, S = W.S(V.hero), V.person, M.get()
  if not cid or k > W.Cities()[cid].class + 1 then V.err = L('Таких домов здесь нет.', 'There are no such houses here.'); return false end
  if S.h and not S.h.over then V.screen = 'burgle'; return false end
  if not K.can(20, 150) then return false end
  return App.tx(function()
    S = M.get(); S.last = now(); S.jobs = S.jobs + 1; p.energy = p.energy - 20
    return V.Hands.gig('lock', { id = 'burgle', c = cid, k = k, n = n or 1, lv = k >= 3 and 2 or 1, dark = 1, back = 'street' })
  end)
end
local function drawHouses()
  local cid, k = W.S(V.hero), M.look or 1
  local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(T(DWELL[k][1]), L('выберите дом · дело на 2,5 ч', 'choose a house · a job of 2.5 h'))
  local y = 72
  for n = 1, 3 do
    local b = M.plan(k, cid, n); local yard = V.Market.HOMES[b.tp][4]
    V.card(8, y, 464, 162, function() M.burgle(k, n) end)
    local shape = {}; for f, row in ipairs(b.r) do shape[f] = #row end
    House.facade(30, y + 128, shape, yard)
    V.bold(150, y + 12, T(({ {'Напротив аптеки','Opposite the pharmacy'}, {'За углом','Round the corner'}, {'В конце улицы','At the end of the street'} })[n]), 310, 21)
    V.text(150, y + 44, L('комнат ', 'rooms ') .. count(b.r) .. L(' · этажей ', ' · floors ') .. #b.r .. (yard and '' or L(' · соседи за стеной', ' · neighbours')), 310, 17)
    local s = b.dog and L('Во дворе миска с надписью «Граф». Миска большая.', 'There is a bowl marked "Count" in the yard. A large bowl.') or T(({
      b.up.power and {'Свет гасят рано. На окне кабинета новая решётка.','Lights go out early. There is a new grating on the office window.'} or {'По вечерам здесь одна свеча. Экономят или прячутся.','One candle in the evening. They are saving, or hiding.'},
      {'Почтальон сказал, что хозяин глуховат. Почтальон всем так говорит.','The postman says the owner is hard of hearing. He says so to everyone.'},
      b.up.garden and {'Сад запущен, зато до самых окон.','The garden is wild, but it reaches the windows.'} or {'На двери написано «Осторожно, ремонт». Написано давно.','The door says "Beware of repairs". It has said so for years.'} })[n])
    V.wrapAt(s, 150, y + 72, 312, 22, 3)
    y = y + 169
  end
  V.text(16, y + 4, L('Дома меняются каждую неделю.', 'The houses change every week.'), 448, 17)
  V.btn(8, 614, 464, 60, L('Передумать', 'Change your mind'), V.go('street'))
end

-- ---------------------------------------------------------------- inside; a clean lock lets the house sleep deeper
function M.enter(k, cid, stars, n)
  return App.tx(function()
    local b = M.plan(k, cid, n or 1)
    local h = { k = k, c = cid, b = b, at = b.door, up = 0, noise = 0, wake = 52 - k * 5 + (stars or 1) * 7, left = 8 + round(count(b.r) * 1.75), got = 0, n = 0, seen = {} }
    for i = 1, count(b.r) do if kindOf(h, i) == 'bed' and not h.bed then h.bed = i end end
    h.own, h.goal = h.bed, h.bed
    if b.dog then repeat h.dog = dice(count(b.r)) until h.dog ~= h.at and h.dog ~= h.bed end
    h.note = L('Замок поддался. Вы в прихожей. Слышно часы и чьё-то дыхание.', 'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')
    M.get().h = h; V.screen = 'burgle'; return true
  end)
end
local function leaveHouse(h, why)
  local p = V.person
  h.over = true; K.warm(h.c, why and 14 or 7); K.take(p, h.got)
  if h.got > 0 then K.name(why and 1 or 3) end
  h.case = K.caught(h.c, L('Кража со взломом', 'Burglary'), 40 + h.got, 12 + h.k * 4, why and 35 or -12)
  V.log(L('Ночь','Night'), L('Чужой дом. Унесено на ', 'A stranger\'s house. Taken: ') .. V.dollars(h.got) .. '.')
end
-- up: 0 asleep, 1 stirring, 2 walks with a lamp
local function tick(h, loud)
  h.left, h.n = h.left - 1, h.n + 1
  if loud > 0 then h.noise = min(100, h.noise + loud) else h.noise = max(0, h.noise - 14) end
  if h.up < 2 then
    if h.noise >= h.wake then h.up = 2; h.calm = 0; h.goal = h.at; h.say = L('Зажёгся свет. Хозяин идёт на звук.', 'A light came on. The owner is coming to the sound.')
    else h.up = h.noise >= h.wake * 0.6 and 1 or 0 end
  else
    if loud >= 6 then h.goal = h.at; h.calm = 0 end
    if h.own ~= h.goal then h.own = M.onward(h.own, h.goal, h)
    else h.calm = (h.calm or 0) + 1; if h.calm >= 2 then h.goal = h.bed; if h.own == h.bed then h.up = 0; h.noise = min(h.noise, 12); h.say = L('Хозяин лёг. Пружины вздохнули, и всё стихло.', 'The owner went back to bed. The springs sighed and all was quiet.') end end end
  end
  if h.up == 2 and h.own == h.at then h.met = true; h.say = L('Дверь открылась, и лампа осветила вас обоих.', 'The door opened and the lamp lit you both.')
  elseif h.left <= 0 then h.met = true; h.own = h.at; h.up = 2; h.say = L('Рассвело. Хозяин вышел варить кофе, а тут вы.', 'It is dawn. The owner came out to make coffee, and here you are.') end
end
local function quiet() return round(O.s(3) * 0.8 + Hero.craftLevel(V.person, 24) / 16 + (O.has('soft') and 4 or 0)) end
local function busy(h) return not h or h.over or h.met end
function M.step(i)
  local h = M.get().h
  if busy(h) or not joined(h, h.at, i) then return false end
  return App.tx(function()
    local f, g = place(h, h.at), place(h, i)
    local loud = max(2, 9 + dice(5) - quiet() + (f ~= g and 4 or 0))
    h.note, h.say = (f ~= g and L('Лестница скрипнула на третьей ступени. Вы здесь: ', 'The third stair creaked. You are here: ') or L('Вы перешли: ', 'You moved to: ')) .. V.lower(roomName(kindOf(h, i))) .. '.', nil; h.at = i
    if h.dog == i then
      h.dog = nil; local p = V.person
      if (p.rations or 0) > 0 then p.rations = p.rations - 1; h.note = L('В темноте открылись два глаза. Граф взял вашу еду и отвернулся.', 'Two eyes opened in the dark. Count took your food and turned away.')
      else loud = loud + 22; h.note = L('В темноте открылись два глаза. Граф гавкнул. Еды для него у вас не было.', 'Two eyes opened in the dark. Count barked. You had no food for him.') end
    end
    tick(h, loud); return true
  end)
end
function M.search(fast)
  local h = M.get().h
  if busy(h) then return false end
  if h.seen[h.at] then V.err = L('Здесь вы уже всё обыскали.', 'You have searched this room.'); return false end
  return App.tx(function()
    local i = h.at; local q = LOOT[kindOf(h, i)] or LOOT.empty; h.seen[i] = true; h.say = nil
    local v = max(1, round(q[1] * (0.5 + h.k * 0.5) * (40 + dice(80)) / 100 * (fast and 0.8 or 1)))
    if dice(8) == 1 then h.note = L('Здесь пусто, только половица вздохнула.', 'Nothing here, only a floorboard sighed.')
    else h.got = h.got + v; h.note = L('Нашли: ', 'Found: ') .. T(q[1 + dice(2)]) .. ', ' .. V.dollars(v) .. '.' end
    local loud = max(fast and 14 or 4, (fast and 30 or 11) + (i == h.own and 6 or 0) + dice(5) - quiet())
    tick(h, loud); if not fast and not h.met then tick(h, 1) end
    return true
  end)
end
function M.still() local h = M.get().h; if busy(h) then return false end; return App.tx(function() h.note, h.say = L('Вы замерли и считаете чужие вздохи.', 'You keep still and count someone\'s breaths.'), nil; tick(h, 0); return true end) end
function M.out()
  local h = M.get().h; if busy(h) then return false end
  local f = place(h, h.at)
  if h.at ~= h.b.door and f > 1 then V.err = L('Отсюда не выйти: спуститесь на первый этаж.', 'No way out from here: go down to the ground floor.'); return false end
  return App.tx(function()
    h.say = nil
    if h.at == h.b.door then leaveHouse(h); h.note = L('Дверь закрыта за собой. Воспитание.', 'You closed the door behind you. Good manners.'); return true end
    local ok = O.hit((O.run(58)))
    if ok then h.note = L('Рама вздохнула, куст принял вас как родного.', 'The frame sighed and a bush took you in like family.')
    else V.person.health = max(5, V.person.health - 6); h.note = L('Стекло, кактус, клумба. Именно в таком порядке. Свет зажгли даже соседи.', 'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.') end
    leaveHouse(h, not ok); return true
  end)
end
function M.awake(a) -- 1 run, 2 hide, 3 fight
  local h, p, S = M.get().h, V.person, M.get()
  if not h or h.over or not h.met then return false end
  App.tx(function()
    local r = dice(100); h.say = nil
    if a == 1 then
      if r <= O.run(place(h, h.at) == 1 and 72 or 52) then h.note = L('Забор, огород, чужое бельё на плечах. Ушли.', 'A fence, a garden, somebody\'s washing on your shoulders. Away.'); leaveHouse(h, dice(2) == 1)
      else h.got = fl(h.got / 2); p.health = max(5, p.health - 12); h.note = L('Прыгнули с окна неудачно, половина добычи осталась в клумбе.', 'A bad jump from the window, half of the loot stayed in the flower bed.'); leaveHouse(h, true) end
    elseif a == 2 then
      if r <= O.sneak(52) and h.left > 0 then
        h.met, h.calm, h.goal, h.noise = nil, 2, h.bed, max(0, h.noise - 30)
        local n = M.near(h, h.at); h.own = h.at == h.bed and n[dice(#n)] or M.onward(h.at, h.bed, h)
        h.note = L('Хозяин постоял с лампой в двух шагах от вас, зевнул и пошёл к себе.', 'The owner stood two steps away with a lamp, yawned and went back.')
      else h.note = L('Из-за шторы торчали ваши сапоги. Хозяин вежливо попросил их выйти.', 'Your boots showed under the curtain. The owner politely asked them to come out.'); h.got = 0; leaveHouse(h, true) end
    else
      K.warm(h.c, 15)
      if r <= 8 + h.k * 2 then
        S.kills = S.kills + 1; S.ghost = now() + 10 + dice(20); K.name(6); p.stress = clamp(p.stress + 35, 0, 100); p.mood = clamp((p.mood or 60) - 30, 0, 100); K.warm(h.c, 25)
        h.note = L('Лампа упала и погасла. Хозяин лежал тихо. В детской заплакали.', 'The lamp fell and went out. The owner lay still. A child began to cry.'); leaveHouse(h, true)
        EduLaw.openCase(h.c, L('Убийство', 'Murder'), 150, 60, 5); h.case = true
      elseif r <= 50 + K.nerve(p) + K.armed() then h.note = L('Короткая возня в темноте. Вы сильнее, дверь ближе.', 'A short struggle in the dark. You are stronger, the door is nearer.'); leaveHouse(h, true)
      else p.health = max(5, p.health - 20); h.got = 0; h.note = L('У хозяина оказалось ружьё и спокойные руки. Солью, но метко.', 'The owner had a gun and steady hands. Only salt, but well aimed.'); leaveHouse(h, true) end
    end
    return true
  end)
end

-- ---------------------------------------------------------------- the picture
local kept
local function picture(h)
  local lit = h.up == 2 and not h.over and h.own
  local key = h.k .. ':' .. h.b.n .. ':' .. h.c .. ':' .. h.at .. ':' .. h.own .. ':' .. h.up .. (h.over and 1 or 0) .. (h.got > 0 and 1 or 0) .. (h.dog or 0)
  if kept and kept.k == key then return kept.out end
  local BASE = House.BASE
  local out = House.build(h.b, h.c, function(r, cw, rh, x0)
    local function at(i) local f, c = place(h, i); return x0 + (c - 1) * cw, BASE - (f - 1) * rh end
    local tall = min(56, rh - 10)
    if not h.over then
      local x, g = at(h.at)
      Pen.man(x + cw / 2 - (h.at == h.own and cw * 0.24 or 0), g - 4, tall, { coat = 1, hat = 'cap', arms = { 16, 48, -15, 40 }, hold = h.got > 0 and function(X, Y) Pen.ball(X(-18), Y(44), 7, 3) end or nil })
    end
    local x, g = at(h.own)
    if lit then Pen.man(x + cw / 2 + (h.at == h.own and cw * 0.2 or 4), g - 4, tall, { coat = 2, legs = 2, hat = 'scarf', fem = true, face = -1, arms = { 24, 62, -14, 46 }, hold = function(X, Y)
      for k = 0, 7 do local a = k * 0.785; Pen.path({ X(26) + math.cos(a) * 8, Y(60) + math.sin(a) * 8, X(26) + math.cos(a) * 16, Y(60) + math.sin(a) * 16 }) end; Pen.ball(X(26), Y(60), 5, 2) end })
    elseif not h.over then -- the sleeper: a head on the pillow, letters of sleep or a restless wave
      Pen.ball(x + 17, g - 22, 4, 2)
      if h.up == 1 then for k = 0, 2 do Pen.path({ x + 24 + k * 8, g - 32 - k * 4, x + 28 + k * 8, g - 37 - k * 4, x + 32 + k * 8, g - 32 - k * 4 }) end
      else for k = 0, 2 do local a, b = x + 26 + k * 9, g - 36 - k * 8; Pen.path({ a, b, a + 6, b, a, b + 6, a + 6, b + 6 }) end end
    end
    if h.dog then local u, v = at(h.dog); Pen.shape({ u + cw - 34, v - 4, u + cw - 34, v - 13, u + cw - 16, v - 14, u + cw - 14, v - 21, u + cw - 6, v - 19, u + cw - 6, v - 13, u + cw - 11, v - 11, u + cw - 11, v - 4 }, 1) end
    V.pause(3)
    for f, row in ipairs(r) do for c = 1, #row do
      local a, b = x0 + (c - 1) * cw, BASE - (f - 1) * rh
      if c < #row then Pen.shape({ a + cw - 4, b - 42, a + cw + 4, b - 42, a + cw + 4, b - 3, a + cw - 4, b - 3 }, 2) end -- a doorway
      for _, q in ipairs(h.b.st[f] or {}) do if q == c then -- a flight of stairs through the ceiling
        local n = 7; local w, t = min(34, cw * 0.42), rh / n; local s = a + cw * 0.5
        Pen.shape({ s + w - 12, b - rh - 2, s + w + 8, b - rh - 2, s + w + 8, b - rh + 3, s + w - 12, b - rh + 3 }, 2)
        local p = { s, b - 3 }; for k = 1, n do p[#p + 1] = s + (k - 1) * w / n; p[#p + 1] = b - k * t; p[#p + 1] = s + k * w / n; p[#p + 1] = b - k * t end
        for k = n, 1, -1 do p[#p + 1] = s + k * w / n; p[#p + 1] = b - k * t + t * 1.7 > b - 3 and b - 3 or b - k * t + t * 1.7 end
        Pen.shape(p, 4)
      end end
    end end
  end, function(x, y, cw, rh, f, c) -- the night lies on every room but the lit one
    local i = number(h, f, c)
    if not h.over and i ~= lit and i ~= h.at then Pen.slope(x + 3, y + 3, cw - 6, rh - 6, 8) end
  end)
  kept = { k = key, out = out }
  return out
end
local function draw()
  local S = M.get(); local h = S.h
  if not h then V.screen = 'street'; return end
  if not h.b then local k, c = h.k, h.c; M.enter(k, c, 1); h = M.get().h end -- a night begun in an older version
  if V.Rules.gate('burgle') then return end
  V.header(L('Чужой дом', 'A stranger\'s house'), T(DWELL[h.k][1]) .. (h.over and '' or L(' · до рассвета ходов ', ' · moves until dawn ') .. h.left))
  local out = picture(h)
  if V.dry then return end
  local r, _, cw, rh, x0 = House.layout(h.b)
  local oy = V.oy; V.oy = 0
  Iso.show(out)
  if not busy(h) then for _, i in ipairs(M.near(h, h.at)) do
    local f, c = place(h, i); local x, y, s = x0 + (c - 1) * cw, House.BASE - f * rh, roomName(r[f][c])
    local n = h.seen[i] and 13 or 15
    V.cut(x + 4, y + 4, cw - 7, 20); V.box(x + 4, y + 4, cw - 7, 20); V.text(x + 5, y + 6, s, cw - 9, n, true)
    V.hit(x, y, cw, rh, function() M.step(i) end, s)
  end end
  V.oy = oy
  V.bar(408, h.up == 2 and L('Хозяин идёт','Owner is up') or h.up == 1 and L('Ворочается','He stirs') or L('Шум','Noise'), min(100, round(h.noise / h.wake * 100)), 100)
  V.bold(16, 438, L('В мешке: ', 'In the bag: ') .. V.dollars(h.got), 400, 20)
  if not h.over then V.Rules.mark('burgle', 440, 438) end
  local y = V.wrap((h.say and h.say .. ' ' or '') .. h.note, 468, 444, 22, 3) + 4
  if h.over then
    V.wrap(h.case and L('Вас узнали. Через три дня суд.', 'You were recognised. Court in three days.') or L('Утром в газете напишут «неизвестные». Это вы.', 'In the morning the paper will say "persons unknown". That is you.'), y, 444, 22)
    V.btn(8, 610, 464, 68, L('Уйти в ночь', 'Into the night'), function() App.tx(function() M.get().h = nil end); V.screen = 'street' end)
  elseif h.met then
    for k, d in ipairs({ {'Бежать','Run'}, {'Спрятаться','Hide'}, {'Драться','Fight'} }) do V.btn(8 + (k - 1) * 156, 556, 152, 72, T(d), function() M.awake(k) end) end
  else
    local done = h.seen[h.at]
    V.btn(8, 546, 228, 60, done and L('Обыскано', 'Searched') or L('Обыскать тихо', 'Search quietly'), function() M.search() end)
    V.btn(244, 546, 228, 60, done and L('Обыскано', 'Searched') or L('Обыскать быстро', 'Search quickly'), function() M.search(true) end)
    V.btn(8, 614, 228, 60, L('Замереть', 'Keep still'), M.still)
    V.btn(244, 614, 228, 60, h.at == h.b.door and L('Уйти с добычей', 'Leave with the loot') or place(h, h.at) == 1 and L('Вылезти в окно', 'Out of the window') or L('Выход: прихожая', 'Way out: the hall'), M.out)
  end
end
App.reg('night', { reset = function() kept, M.look = nil, nil end, screens = { burgle = draw, houses = drawHouses } })
