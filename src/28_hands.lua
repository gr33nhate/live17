-- 28_hands.lua: the work itself, done by hand. Ten small puzzles without haste: an operation, a diagnosis, scales,
-- pipes and wires, a lathe, change, a ledger, an order, testimonies and a field. Each trade has its own
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L = V.L
local W, Hero, Scene, Jobs = V.World, V.Hero, V.Scene, V.Jobs
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local H = { cur = nil, next = 10, last = -9, n = 0, three = 0, log = {} }
V.Hands = H

local BY = { 'lathe', 'lathe', 'lathe', 'lathe', 'lathe', 'lathe', 'lathe', 'field', 'till', 'field', 'ledger', 'dx', 'ledger', 'truth', 'truth', 'ledger', 'pipes', 'pipes', 'lathe', 'order', 'lathe', 'pipes', 'order', 'truth', 'tune', 'seek' }
local ROLE = { [96] = 'till', [98] = 'till', [99] = 'quiz', [100] = 'quiz', [106] = 'order', [112] = 'quiz', [16] = 'quiz', [80] = 'quiz', [81] = 'quiz', [84] = 'order', [87] = 'quiz', [92] = 'seek', [61] = 'seek', [62] = 'seek', [63] = 'seek', [82] = 'dx', [86] = 'tune', [90] = 'ledger', [77] = 'quiz', [14] = 'cut', [15] = 'cut', [13] = 'dx', [54] = 'scale', [55] = 'scale', [56] = 'scale', [42] = 'pipes', [64] = 'pipes', [50] = 'order', [34] = 'pipes', [53] = 'truth', [65] = 'order', [57] = 'ledger' }
H.BY, H.ROLE = BY, ROLE
function H.kind(j) return j and (ROLE[j.roleId] or BY[j.craftId or 3]) end
-- A doctor does all three
function H.pick(j)
  local k = H.kind(j)
  if k == 'cut' then return ({ 'cut', 'dx', 'cut', 'scale' })[dice(4)] elseif k == 'dx' then return dice(2) == 1 and 'dx' or 'scale' elseif k == 'scale' and j.roleId == 55 then return dice(2) == 1 and 'dx' or 'scale' end
  if k == 'motor' or k == 'wheel' then if V.year < 1912 then return 'load' end; return dice(3) == 1 and (k == 'motor' and 'wheel' or 'motor') or k end
  if k == 'wire' and V.year < 1890 then return 'pipes' end
  if H.more and H.more[k] then return H.more[k](j) end
  return k
end
local function level() local j = Jobs.current; local n = Hero.craftLevel(V.person, j and j.craftId or 3); return n < 30 and 1 or n < 60 and 2 or 3 end
local G = {}
H.G = G

-- how it ended: 0 failed .. 3 brilliant
local function finish(stars, text)
  local c, p, j = H.cur, V.person, Jobs.current
  c.stars, c.text = stars, text
  V.Odds.xp(2 + stars * 3)
  if c.gig then c.gain = V.Gigs.done(c, stars); return end
  local run = V.Runs and V.Runs.cur
  if run and run.at and run.todo then run.todo, run.stars = nil, stars end
  if #H.log < 4 and (stars == 3 and dice(2) == 1 or stars == 0 and dice(3) == 1) then H.log[#H.log + 1] = { k = c.k, s = stars, d = now() + 15 + dice(40) } end
  local s = ''
  H.n = H.n + 1; if stars == 3 then H.three = H.three + 1 end
  if j then
    local pay = stars > 0 and max(1, round(j.weeklyPay * ({ 0.04, 0.09, 0.16 })[stars])) or 0
    if pay > 0 then p.cash = p.cash + pay; s = L('Доплата ', 'Extra pay ') .. V.dollars(pay) .. '. ' end
    local up = ({ 1, 1, 2, 4 })[stars + 1]; Hero.gainCraft(p, j.craftId or 3, up); s = s .. Hero.craftName(j.craftId or 3) .. ' +' .. up .. '. '
    if stars == 0 then p.stress = min(100, (p.stress or 0) + 8); s = s .. L('Нервы +8. ', 'Stress +8. ') end
    if stars == 3 then
      p.mood = min(100, (p.mood or 60) + 8)
      if V.Politics then V.Politics.addFame(j.cid, 2) end
      s = s .. L('О вас говорят. ', 'People talk of you. ')
      if H.three % 5 == 0 then p.hasRec = true; s = s .. L('Начальник написал вам рекомендацию. ', 'The boss wrote you a reference. ') end
    end
  end
  c.gain = s
  V.log(L('Работа', 'Work'), T(G[c.k].name) .. ': ' .. ({ L('не вышло', 'a failure'), L('сойдёт', 'it will do'), L('хорошо', 'well done'), L('блестяще', 'brilliant') })[stars + 1] .. '.')
end
-- a solid shape row by row: f(row) gives its half-width
local function solid(x, y, r, f) for k = -r, r, 2 do local w = fl(f(k)); if w > 0 then V.ink(x - w, y + k, w * 2 + 1, 2) end end end
local function act(fn) return function() App.tx(function() fn(H.cur); return true end) end end
H.finish, H.act = finish, act

-- ---------------------------------------------------------------- 2. the diagnosis
local SIGN = {
  { {'чисто','clear'}, {'хрипы','rattling'}, {'шум в сердце','a murmur in the heart'} }, { {'36,6','98.6'}, {'37,5','99.5'}, {'39,4','103'} }, { {'мягкий','soft'}, {'больно справа','sore on the right'}, {'больно под ложечкой','sore in the pit'} },
  { {'в норме','normal'}, {'воспаление','inflammation'}, {'мало железа','low iron'} }, { {'обычное','as usual'}, {'красное','red'}, {'белый налёт','a white coating'} }, { {'ест как все','eats as everybody'}, {'грибы вчера','mushrooms yesterday'}, {'одни сухари','nothing but rusks'} },
}
local ILL = {
  { {'Простуда','A cold'}, 1, 2, 1, 1, 2, 1 }, { {'Воспаление лёгких','Pneumonia'}, 2, 3, 1, 2, 1, 1 }, { {'Ангина','Tonsillitis'}, 1, 3, 1, 2, 3, 1 }, { {'Аппендицит','Appendicitis'}, 1, 2, 2, 2, 1, 1 }, { {'Отравление','Poisoning'}, 1, 2, 3, 1, 1, 2 },
  { {'Малокровие','Anaemia'}, 3, 1, 1, 3, 1, 3 }, { {'Язва желудка','A stomach ulcer'}, 1, 1, 3, 3, 1, 3 }, { {'Больное сердце','A weak heart'}, 3, 1, 1, 1, 1, 1 }, { {'Переутомление','Overwork'}, 1, 1, 1, 1, 1, 1 }, { {'Бронхит','Bronchitis'}, 2, 2, 1, 2, 2, 1 },
}
H.ILL = ILL
G.dx = { name = {'Приём больного','Seeing a patient'} }
function G.dx.new(c, lv)
  c.ill, c.seen, c.max, c.who = dice(#ILL), {}, lv == 1 and 4 or 3, dice(900)
  local o, used = { c.ill }, { [c.ill] = true }
  while #o < 5 do local k = dice(#ILL); if not used[k] then used[k] = true; o[#o + 1] = k end end
  table.sort(o); c.o = o
end
local function book(c)
  local y = 72
  for _, i in ipairs(c.o) do
    local s = ''
    for k = 1, 6 do local n = ILL[i][k + 1]; if n > 1 then s = s .. (s ~= '' and ', ' or '') .. T(SIGN[k][n]) end end
    V.bold(16, y, T(ILL[i][1]), 448, 20)
    y = V.wrap(s == '' and L('всё остальное в норме', 'everything else is normal') or s, y + 26, 444, 21, 3) + 12
  end
  V.btn(8, 622, 464, 60, L('К больному', 'Back to the patient'), act(function() c.book = nil end))
end

-- ---------------------------------------------------------------- 3. the scales
local DRUG = { {'соды','soda'}, {'аспирина','aspirin'}, {'хинина','quinine'}, {'мяты','mint'}, {'серы','sulphur'}, {'цинка','zinc'} }
G.scale = { name = {'Лекарство по рецепту','A medicine by prescription'} }
function G.scale.new(c, lv)
  c.w = lv == 1 and { 1, 3, 9 } or { 1, 3, 9, 27 }
  c.need, c.drug, c.i, c.l, c.r, c.miss = {}, {}, 1, {}, {}, 0
  for k = 1, 3 do c.need[k] = 1 + dice(lv == 1 and 12 or 39); c.drug[k] = (dice(2) + (k - 1) * 2 - 1) % #DRUG + 1 end
  for k = 1, #c.w do c.l[k], c.r[k] = false, false end
end
H.DRUG = DRUG
-- ---------------------------------------------------------------- 4. pipes and wires
G.pipes = { name = {'Сеть','The network'} }
local DX, DY = { 0, 1, 0, -1 }, { -1, 0, 1, 0 }
local function spin(m, n) for _ = 1, n do m = ((m << 1) & 15) | (m >> 3) end; return m end
function G.pipes.new(c, lv)
  c.w, c.h = lv == 1 and 4 or 5, lv == 3 and 5 or 4
  local w, h = c.w, c.h
  local best
  for _ = 1, 60 do -- a random walk from corner to corner
    local at, used, path = 1, { [1] = true }, { 1 }
    while at ~= w * h do
      local o = {}
      for d = 1, 4 do local x, y = (at - 1) % w + DX[d], fl((at - 1) / w) + DY[d]; if x >= 0 and x < w and y >= 0 and y < h and not used[1 + x + y * w] then o[#o + 1] = 1 + x + y * w end end
      if #o == 0 then break end
      at = o[dice(#o)]; used[at] = true; path[#path + 1] = at
    end
    if at == w * h and (not best or abs(#path - (w + h + 1)) < abs(#best - (w + h + 1))) then best = path end
  end
  best = best or (function() local q = {}; for x = 1, w do q[x] = x end; for y = 2, h do q[#q + 1] = y * w end; return q end)()
  local m = {}
  for i = 1, w * h do m[i] = ({ 5, 3, 3, 7, 5 })[dice(5)] end
  local function dir(a, b) local e = b - a; return e == 1 and 2 or e == -1 and 4 or e == w and 3 or 1 end
  for k, i in ipairs(best) do
    local a = k == 1 and 4 or dir(i, best[k - 1]); local b = k == #best and 2 or dir(i, best[k + 1])
    m[i] = (1 << (a - 1)) | (1 << (b - 1))
  end
  local need = 0
  for i = 1, w * h do local n = dice(4) - 1; local was = m[i]; m[i] = spin(was, n) end
  for _, i in ipairs(best) do for n = 0, 3 do local a = m[i]; local k = _; local p1 = k == 1 and 4 or dir(i, best[k - 1]); local p2 = k == #best and 2 or dir(i, best[k + 1]); if spin(a, n) == (1 << (p1 - 1)) | (1 << (p2 - 1)) then need = need + n; break end end end
  c.m, c.need, c.n = m, need, 0
end
function G.pipes.lit(c)
  local w, h, lit, q, k = c.w, c.h, {}, {}, 1
  if c.m[1] & 8 ~= 0 then q[1] = 1; lit[1] = true end
  while k <= #q do
    local i = q[k]; k = k + 1
    for d = 1, 4 do if c.m[i] & (1 << (d - 1)) ~= 0 then
      local x, y = (i - 1) % w + DX[d], fl((i - 1) / w) + DY[d]; local j = 1 + x + y * w
      if x >= 0 and x < w and y >= 0 and y < h and not lit[j] and c.m[j] & (1 << ((d + 1) % 4)) ~= 0 then lit[j] = true; q[#q + 1] = j end
    end end
  end
  return lit, lit[w * h] and c.m[w * h] & 2 ~= 0
end
function G.pipes.draw(c, y)
  local lit = G.pipes.lit(c)
  local s = fl(min(420 / c.w, 440 / c.h)); local x0 = fl(240 - s * c.w / 2)
  V.text(16, y, L('Поворотов: ', 'Turns: ') .. c.n .. L(' · мастер уложится в ', ' · a master needs ') .. c.need, 448, 18); y = y + 32
  V.ink(x0 - 16, y + s / 2 - 5, 16, 11); V.ink(x0 + s * c.w, y + s * (c.h - 0.5) - 5, 16, 11)
  for i = 1, c.w * c.h do
    local x, yy = x0 + (i - 1) % c.w * s, y + fl((i - 1) / c.w) * s
    V.box(x, yy, s, s)
    local cx, cy, t = x + s / 2, yy + s / 2, 7
    for d = 1, 4 do if c.m[i] & (1 << (d - 1)) ~= 0 then
      local bx, by = d == 4 and x or d == 2 and cx or cx - t, d == 1 and yy or d == 3 and cy or cy - t
      local bw, bh = d % 2 == 0 and s / 2 or t * 2, d % 2 == 1 and s / 2 or t * 2
      V.ink(bx, by, bw, bh); if not lit[i] then if d % 2 == 0 then V.cut(bx, by + 3, bw, bh - 6) else V.cut(bx + 3, by, bw - 6, bh) end end
    end end
    if lit[i] then V.ink(cx - 10, cy - 10, 20, 20) else V.ink(cx - 10, cy - 10, 20, 20); V.cut(cx - 7, cy - 7, 14, 14) end
    V.hit(x, yy, s, s, act(function()
      c.m[i] = spin(c.m[i], 1); c.n = c.n + 1
      local _, ok = G.pipes.lit(c)
      if ok then finish(c.n <= c.need + 3 and 3 or c.n <= c.need * 2 + 4 and 2 or 1, L('Пошло! Где-то в доме ахнули и сказали спасибо стене.', 'It runs! Somewhere in the house they gasped and thanked the wall.')) end
    end), 'piece')
  end
end

-- ---------------------------------------------------------------- 5. the lathe, the plane, the scissors
G.lathe = { name = {'Точная деталь','An exact part'} }
local TOOL = { { {'Шпатель','Scraper'}, {'Резак','Cutter'}, {'Шкурка','Sandpaper'} }, { {'Большие ножницы','Big shears'}, {'Ножницы','Scissors'}, {'Лезвие','A blade'} }, { {'Обдирочный резец','Roughing tool'}, {'Чистовой резец','Finishing tool'}, {'Шлифовка','Grinding'} }, { {'Топор','Axe'}, {'Рубанок','Plane'}, {'Шкурка','Sandpaper'} } }
local SET = { 1, 2, 3, 4, 3, 3, 3, [19] = 3, [21] = 4 }
function G.lathe.new(c, lv) c.over, c.size, c.n, c.max, c.a = 26 + dice(22), 40 + dice(50), 0, 9 - lv, c.gig and lv or level() end
function G.lathe.draw(c, y)
  local j = Jobs.current; local t = TOOL[SET[j and j.craftId or 3] or 3]
  V.bold(16, y, L('Нужно ', 'Wanted ') .. c.size .. L(' мм, сейчас ', ' mm, now ') .. c.size + c.over, 448, 22)
  V.text(16, y + 30, L('Проходов осталось: ', 'Passes left: ') .. c.max - c.n, 448, 18); y = y + 66
  local o, w = V.oy, 40 + c.over * 1.7
  V.ink(20, y + 20, 34, 170); V.cut(26, y + 30, 8, 150); V.ink(54, y + 78, 14, 54)
  V.box(68, y + 105 - w, 300, w * 2); V.box(69, y + 106 - w, 298, w * 2 - 2)
  for k = 0, 7 do V.line(80 + k * 36, y + 105 - w, 72 + k * 36, y + 105 + w) end
  for k = 0, 18 do V.ink(68 + k * 16, y + 64, 9, 2); V.ink(68 + k * 16, y + 145, 9, 2) end
  V.g:polyline({ 368, y + 105 - fl(w) + o, 386, y + 85 - fl(w) + o, 440, y + 85 - fl(w) + o, 440, y + 105 - fl(w) + o, 368, y + 105 - fl(w) + o })
  V.text(372, y + 52, L('до', 'to'), 60, 16)
  y = y + 226
  if c.msg then V.text(16, y, c.msg, 448, 19, true) end
  y = y + 34
  local sp = ({ 3, 2, 1 })[c.a]
  local R3 = { { 9, 3 + sp }, { 4, sp - 1 > 0 and sp - 1 or 1 }, { 1, 0 } }
  for k = 1, 3 do
    local x = 8 + (k - 1) * 156
    V.btn(x, y, 152, 92, '', act(function()
      local a, b = R3[k][1], R3[k][2]; local cut = max(1, a - b + dice(b * 2 + 1) - 1)
      c.over = c.over - cut; c.n = c.n + 1; c.msg = L('Снято ', 'Taken off ') .. cut .. L(' мм', ' mm')
      if c.over < 0 then
        if c.over == -1 then finish(1, L('На миллиметр тоньше. Деталь взяли, но с лицом.', 'A millimetre too thin. They took the part, but made a face.')) else finish(0, L('Запороли. Деталь повесили на стену как пример.', 'Spoilt. The part was hung on the wall as an example.')) end
      elseif c.over == 0 then finish(3, L('Размер в размер. Мастер приложил мерку, снял очки и пожал руку станку.', 'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))
      elseif c.n >= c.max then finish(c.over <= 2 and 2 or c.over <= 6 and 1 or 0, L('Инструмент сел. Осталось лишних миллиметров: ', 'The tool is blunt. Millimetres over: ') .. c.over .. '.') end
    end))
    V.text(x + 4, y + 12, T(t[k]), 144, 16, true); V.bold(x + 4, y + 50, R3[k][2] == 0 and '1' or max(1, R3[k][1] - R3[k][2]) .. '-' .. R3[k][1] + R3[k][2], 144, 22, true)
  end
  V.btn(8, y + 106, 464, 58, L('Сдать как есть', 'Hand it in as it is'), act(function() finish(c.over <= 1 and 3 or c.over <= 3 and 2 or c.over <= 8 and 1 or 0, L('Сдали. Лишних миллиметров: ', 'Handed in. Millimetres over: ') .. c.over .. '.') end))
end

-- ---------------------------------------------------------------- 6. the change
local COIN = { 1, 5, 10, 25, 50, 100, 200 }
local BUYER = { {'Дама с собачкой','A lady with a lapdog'}, {'Мальчик с запиской','A boy with a note'}, {'Моряк','A sailor'}, {'Старик, считает вслух','An old man who counts aloud'}, {'Учительница','A schoolmistress'} }
G.till = { name = {'Очередь у кассы','The queue at the till'} }
local function fewest(n) local k = 0; for i = #COIN, 1, -1 do k = k + n // COIN[i]; n = n % COIN[i] end; return k end
local function money(n) return '$' .. n // 100 .. '.' .. (n % 100 < 10 and '0' or '') .. n % 100 end
function G.till.new(c, lv) c.i, c.q, c.put, c.bad, c.more = 1, {}, {}, 0, 0; for k = 1, 3 do local price = lv == 1 and dice(38) * 5 or dice(380); c.q[k] = { price, price <= 100 and (dice(2) == 1 and 100 or 200) or price <= 200 and 200 or 500, dice(#BUYER) } end end
H.BUYER = BUYER
function H.change(c, sum, n)
  local q = c.q[c.i]; local need = q[2] - q[1]
  if sum ~= need then c.bad = c.bad + 1; c.note = L('Прошлый покупатель: ошибка, надо было ', 'Last buyer: wrong, it should be ') .. money(need) .. '.' else c.more = c.more + n - fewest(need); c.note = L('Прошлый покупатель доволен.', 'The last buyer is content.') end
  c.put = {}; c.i = c.i + 1
  if c.i > 3 then c.i = 3; finish(c.bad == 0 and (c.more <= 1 and 3 or 2) or c.bad == 1 and 1 or 0, c.bad == 0 and L('Очередь растаяла. Собачка даже поклонилась.', 'The queue melted away. Even the lapdog bowed.') or L('Считали вместе, громко, всем магазином.', 'You counted it together, aloud, with the whole shop.')) end
end

-- ---------------------------------------------------------------- 7. the ledger and the copybook
-- ---------------------------------------------------------------- 8. keep the order in mind
local MENU = { {'Борщ','Borscht'}, {'Котлета','Cutlet'}, {'Блины','Pancakes'}, {'Уха','Fish soup'}, {'Гуляш','Goulash'}, {'Каша','Porridge'}, {'Пирог','Pie'}, {'Чай','Tea'}, {'Кисель','Jelly'} }
local REEL = { {'Титры','Titles'}, {'Погоня','The chase'}, {'Поцелуй','The kiss'}, {'Дуэль','The duel'}, {'Свадьба','The wedding'}, {'Поезд','The train'}, {'Буря','The storm'}, {'Слёзы','Tears'}, {'Конец','The end'} }
G.order = { name = {'Всё по порядку','Everything in order'} }
function G.order.new(c, lv) c.s, c.put = {}, {}; local used = {}; while #c.s < 3 + lv do local k = dice(9); if not used[k] then used[k] = true; c.s[#c.s + 1] = k end end end
function G.order.draw(c, y)
  local j = Jobs.current; local M = not c.gig and j and j.craftId == 23 and REEL or MENU
  if not c.go then
    y = V.wrap(M == REEL and L('Плёнка порвалась. Склейте куски так:', 'The film tore. Join the pieces like this:') or L('Официант выпалил на одном дыхании:', 'The waiter said it in one breath:'), y, 444, 26) + 12
    for k, i in ipairs(c.s) do V.bold(60, y + (k - 1) * 46, k .. '. ' .. T(M[i]), 380, 26) end
    V.btn(8, 600, 464, 70, L('Запомнил<|а>', 'Got it'):gsub('<(.-)|(.-)>', V.person.sex == 2 and '%2' or '%1') .. '', act(function() c.go = 1 end)); return
  end
  V.text(16, y, L('Что было под номером ', 'What was number ') .. #c.put + 1 .. '?', 448, 21); y = y + 36
  for k = 1, #c.s do V.box(8 + (k - 1) * 77, y, 72, 40); if c.put[k] then V.text(10 + (k - 1) * 77, y + 12, T(M[c.put[k]]), 68, 14, true) end end
  y = y + 60
  for i = 1, 9 do V.btn(8 + (i - 1) % 3 * 156, y + fl((i - 1) / 3) * 92, 152, 84, T(M[i]), act(function()
    c.put[#c.put + 1] = i
    if #c.put == #c.s then
      local ok = 0; for k = 1, #c.s do if c.s[k] == c.put[k] then ok = ok + 1 end end
      local lost = #c.s - ok
      finish(lost == 0 and 3 or lost == 1 and 2 or lost == 2 and 1 or 0, lost == 0 and L('Слово в слово. Кто-то за третьим столом заплакал от удовольствия.', 'Word for word. Somebody at the third table wept with pleasure.') or M == REEL and L('Свадьба оказалась раньше знакомства. Зал решил, что это искусство.', 'The wedding came before they met. The hall decided it was art.') or L('Моряку принесли кисель. Он съел и попросил объяснений.', 'The sailor was brought jelly. He ate it and asked for an explanation.'))
    end
  end)) end
end

-- ---------------------------------------------------------------- 9. who is lying
local WHO = { {'Повар','The cook'}, {'Сторож','The watchman'}, {'Шофёр','The driver'}, {'Швея','The seamstress'} }
G.truth = { name = {'Показания','Testimonies'} }
local function truths(c, who) local n = 0; for k = 1, 4 do local s = c.s[k]; local v; if s[1] == 1 then v = who == s[2] elseif s[1] == 2 then v = who ~= s[2] else v = who == s[2] or who == s[3] end; if v then n = n + 1 end end; return n end
H.truths = truths
function G.truth.new(c, lv)
  for _ = 1, 400 do
    c.s = {}
    for k = 1, 4 do local t = dice(lv == 1 and 2 or 3); local a = dice(4); local b = a % 4 + 1; if t == 2 and dice(2) == 1 then a = k end; c.s[k] = { t, a, b } end
    c.n = dice(2) == 1 and 1 or lv == 1 and 3 or dice(3)
    local hit, who = 0, 0
    for g = 1, 4 do if truths(c, g) == c.n then hit = hit + 1; who = g end end
    if hit == 1 then c.who = who; break end
  end
  if not c.who then c.s = { { 1, 2, 3 }, { 2, 2, 3 }, { 2, 3, 4 }, { 1, 1, 2 } }; c.n = 2; c.who = 1; for g = 1, 4 do if truths(c, g) == 2 then c.who = g end end end
  c.lives = 2; c.loot = dice(4)
end
local LOOT = { {'самовар','the samovar'}, {'касса клуба','the club\'s cash box'}, {'породистый петух','a pedigree cock'}, {'печать управы','the Town Hall seal'} }
function G.truth.draw(c, y)
  y = V.wrap(L('Пропал предмет: ', 'Missing: ') .. T(LOOT[c.loot]) .. L('. Правду сказали: ', '. Told the truth: ') .. c.n .. L(' из 4.', ' of 4.'), y, 444, 26, 3) + 14
  for k = 1, 4 do
    local s = c.s[k]
    V.card(8, y, 464, 92, act(function()
      if k == c.who then finish(c.lives == 2 and 3 or 1, L('Всё сошлось. Виноватый вздохнул и спросил, где вы были раньше.', 'It all fits. The guilty one sighed and asked where you had been before.'))
      else c.lives = c.lives - 1; if c.lives == 0 then finish(0, L('Невиновный обиделся навсегда, а виноватый принёс вам цветы.', 'The innocent one took offence for ever, and the guilty one brought you flowers.')) else V.err = L('Не сходится. Остался один ответ.', 'It does not fit. One answer is left.') end end
    end))
    V.bold(20, y + 12, T(WHO[k]), 430, 20)
    local a, b = T(WHO[s[2]]), T(WHO[s[3]])
    V.text(20, y + 48, s[1] == 1 and L('«Виноват: ', '"Guilty: ') .. V.lower(a) .. L('»', '"') or s[1] == 2 and (s[2] == k and L('«Это не я»', '"It was not me"') or L('«Точно не виноват: ', '"Certainly not: ') .. V.lower(a) .. L('»', '"')) or L('«Или ', '"Either ') .. V.lower(a) .. L(', или ', ' or ') .. V.lower(b) .. L('»', '"'), 440, 19)
    y = y + 100
  end
  V.text(16, y + 4, L('Нажмите на того, кто виноват.', 'Tap the guilty one.'), 448, 18, true)
end

-- ---------------------------------------------------------------- 10. the field and the street
G.field = { name = {'Одним проходом','In one pass'} }
function G.field.new(c, lv)
  local w, h = 5, lv == 1 and 4 or 5
  -- obstacles first, some of them inside the field; then a way through all the rest is searched with steps back
  local best
  for k = 1, 60 do
    V.pause(2)
    local block, n = {}, (lv == 1 and 2 or 3) + dice(2) - 1
    for q = 1, n do local x, y
      if q <= (lv == 1 and 1 or 2) then x, y = dice(w - 2), dice(h - 2) else x, y = dice(w) - 1, dice(h) - 1 end
      block[1 + x + y * w] = true end
    -- a way through every square goes black, white, black...: the two colours may differ by one at most
    local free, odd = 0, 0; for j = 1, w * h do if not block[j] then free = free + 1; if ((j - 1) % w + fl((j - 1) / w)) % 2 == 1 then odd = odd + 1 end end end
    local diff = free - odd * 2 -- even squares minus odd ones
    if diff > 1 or diff < -1 then goto again end
    local start; repeat start = dice(w * h) until not block[start] and (diff == 0 or ((start - 1) % w + fl((start - 1) / w)) % 2 == (diff > 0 and 0 or 1))
    local path, used, budget = { start }, { [start] = true }, 2500
    local function deg(j) local m = 0; local x, y = (j - 1) % w, fl((j - 1) / w)
      for d = 1, 4 do local a, b = x + DX[d], y + DY[d]; local e = 1 + a + b * w; if a >= 0 and a < w and b >= 0 and b < h and not block[e] and not used[e] then m = m + 1 end end; return m end
    local function walk(at)
      if #path == free then return true end
      budget = budget - 1; if budget <= 0 then return false end
      if budget % 150 == 0 then V.pause(1) end
      local x, y, o = (at - 1) % w, fl((at - 1) / w), {}
      for d = 1, 4 do local a, b = x + DX[d], y + DY[d]; local e = 1 + a + b * w
        if a >= 0 and a < w and b >= 0 and b < h and not block[e] and not used[e] then o[#o + 1] = { e, deg(e) * 10 + dice(9) } end end
      table.sort(o, function(p, q) return p[2] < q[2] end)
      for _, e in ipairs(o) do used[e[1]] = true; path[#path + 1] = e[1]
        if walk(e[1]) then return true end
        used[e[1]] = nil; path[#path] = nil end
      return false
    end
    if walk(start) then best = path; break end
    ::again::
  end
  best = best or { 1, 2, 3, 4, 5, 10, 9, 8, 7, 6 }
  c.w, c.h, c.p, c.all, c.back = w, h, { best[1] }, #best, 0
  c.free = {}; for i = 1, w * h do c.free[i] = 0 end; for _, i in ipairs(best) do c.free[i] = 1 end
  c.best = best
end
function H.pass(c, i, step, farm)
  local last = c.p[#c.p]
  if #c.p > 1 and i == c.p[#c.p - 1] then c.p[#c.p] = nil; c.back = c.back + 1; return end
  if step[i] then return end
  if i == c.best[#c.best] and #c.p < c.all - 1 then V.err = L('Сюда только последним шагом.', 'This square only with the last step.'); return end
  local dx, dy = abs((i - 1) % c.w - (last - 1) % c.w), abs(fl((i - 1) / c.w) - fl((last - 1) / c.w))
  if dx + dy ~= 1 then V.err = L('Только на соседнюю клетку.', 'Only to the next square.'); return end
  c.p[#c.p + 1] = i
  if #c.p == c.all then finish(c.back <= 2 and 3 or c.back <= 10 and 2 or 1, farm and L('Поле лежит ровно, как причёсанное. Грачи пришли проверить и одобрили.', 'The field lies as if combed. The rooks came to check and approved.') or L('Квартал обойдён, и ни одной собаки дважды.', 'The block is done, and no dog was met twice.')) end
end

-- ---------------------------------------------------------------- taking a job and the screen around it
-- ---------------------------------------------------------------- 13. the search: every try says how far it is
G.seek = { name = {'Поиск','The search'} }
function G.seek.new(c, lv) c.w = 5 + (lv > 1 and 1 or 0); c.x, c.y, c.t, c.left, c.n = dice(c.w), dice(c.w), {}, 6 - fl(lv / 3), 0 end
function H.dig(c, a, b)
  local d = abs(a - c.x) + abs(b - c.y); c.t[a * 10 + b] = d; c.n = c.n + 1; c.left = c.left - 1
  if d == 0 then finish(c.n <= 4 and 3 or c.left >= 1 and 2 or 1, L('Вот оно. Лежало и молчало, как всегда.', 'Here it is. It lay and kept silent, as always.')) elseif c.left <= 0 then finish(0, L('Вечер. Искать надо было там, где вы обедали.', 'Evening. It was where you had your lunch.')) end
end

-- ---------------------------------------------------------------- the desk
-- the same puzzles for odd jobs and dark deeds: g = { id, lv, back, ... }; the result goes to Gigs
function H.gig(k, g)
  if H.cur and not H.cur.stars then V.err = L('Сначала закончите начатое.', 'First finish what you began.'); V.screen = 'hands'; return false end
  local c = { k = k, gig = g, day = now(), z = 3 }
  H.cur = c; G[k].new(c, g.lv or 1); V.screen = 'hands'
  return true
end
function H.start(k)
  local j = Jobs.current
  k = k or H.pick(j)
  if not k or H.cur and not H.cur.stars then return false end
  local c = { k = k, z = 3 }
  H.cur = c; G[k].new(c, level()); H.last = now(); H.next = now() + 14 + dice(14)
  V.screen = 'hands'
  return true
end
function H.ready() local j = Jobs.current; return j and H.kind(j) and W.S(V.hero) == j.cid and now() - H.last >= 7 end
function H.take()
  if H.cur and not H.cur.stars then V.screen = 'hands'; return true end
  if not H.ready() then V.err = L('Трудное дело дают раз в неделю. Следующее через дней: ', 'A hard task is given once a week. The next one in days: ') .. max(1, 7 - (now() - H.last)) .. '.'; return false end
  if V.person.energy < 20 then V.err = L('Руки не слушаются: нужно 20 бодрости.', 'Your hands do not obey: you need 20 energy.'); return false end
  return App.tx(function() V.person.energy = V.person.energy - 8; return H.start() end)
end
local function draw()
  local c = H.cur
  if not c then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  local g = G[c.k]
  V.header(T(g.name), c.gig and V.Gigs.title(c) or Jobs.current and Jobs.current.posTitle or nil)
  if c.stars then
    V.Pen.seal(c.stars, c.quit and L('Вы отступили','You stepped back') or nil)
    local y = V.wrap(c.text, 330, 444, 28, 5) + 12
    V.wrap(c.gain, y, 444, 24, 4)
    V.btn(8, 560, 464, 70, L('Дальше', 'Go on'), function() local gig = c.gig; H.cur = nil; if gig then V.Gigs.leave(gig) elseif V.Runs and V.Runs.cur and V.Runs.cur.at then V.screen = 'run' elseif H.back == 'week' then H.back = nil; Scene.close() else V.screen = 'jobs' end end)
    return
  end
  if not c.seenHow then
    V.Rules.page(c.k, 78, 540)
    V.btn(8, 548, 464, 70, c.was and L('Продолжить', 'Go on playing') or L('Начать', 'Begin'), act(function() c.seenHow, c.was = 1, 1 end))
    if c.gig and not c.gig.dark and not c.gig.hard and not c.was then V.btn(8, 624, 464, 54, L('Сделать как все, без игры', 'Do it like everybody, no game'), act(function() finish(1, L('Сделали без блеска, но сделали. Спина подтверждает.', 'Done without shine, but done. Your back confirms it.')) end)) end
    return
  end
  if c.book then return book(c) end
  g.draw(c, 72)
  if H.cur == c and not c.stars then V.Rules.mark(c.k, (g.at or { 438, 64 })[1], (g.at or { 438, 64 })[2], act(function() c.seenHow = nil end)) end
end
H.drawing = draw

Scene.add({ hand_call = { t = {'Трудное дело','A hard task'}, x = {'{n}','{n}'},
  o = { { {'Взяться самому','Do it yourself'}, function(_, a) H.start(a.k); H.back = 'week'; return L('Вы засучили рукава.', 'You rolled up your sleeves.') end, {'',''} },
    { {'Уступить другому','Leave it to another'}, { stress = -3 }, {'Другой справился. Теперь рассказывает об этом за обедом, каждый раз с новыми подробностями.','Somebody else managed. Now he tells it at lunch, each time with new details.'} } } } })
local CALL = { tune = {'Через час играть, а ноты доставили только что. Мокрые.','You play in an hour and the notes have just come. Wet.'}, quiz = {'Шестеро гостей стоят в дверях, и у каждого своё условие, где сидеть.','Six guests stand in the doorway, each with a condition on where to sit.'}, seek = {'Участок большой, день короткий. Искать надо с умом.','The plot is large and the day is short. Search with wit.'},
  cut = {'Привезли больного. Хирург один, и это вы.','A patient was brought in. There is one surgeon, and it is you.'}, dx = {'Больной сидит в коридоре второй час, и никто не понимает, что с ним.','A patient has sat in the corridor for two hours and nobody can tell what is wrong.'}, scale = {'Рецепт сложный, аптекарь в отпуске, больной ждёт.','The prescription is tricky, the chemist is on leave, the patient waits.'},
  pipes = {'Где-то разрыв, полдома без света и воды. Схема есть, но на ней стоял чайник.','There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'}, lathe = {'Нужна одна деталь, но точная. Заготовка тоже одна.','One part is needed, but an exact one. There is also one blank.'}, till = {'Кассир заболел, а очередь нет.','The cashier is ill, the queue is not.'},
  ledger = {'На столе три листа, и в каждом что-то не так. Отдать надо до вечера.','Three sheets on the desk, and something is wrong in each. They are due by evening.'}, order = {'Час пик, все говорят сразу, записать некогда.','Rush hour, everybody talks at once, no time to write.'}, truth = {'Четверо говорят разное, и все смотрят честными глазами.','Four people say four things, and all have honest eyes.'}, field = {'Надо обойти всё до темноты и не делать лишних шагов.','Everything must be covered before dark without a wasted step.'} }
-- What was done comes back: thanks or a complaint, weeks later
local THANKS = { tune = {'Под вашим окном насвистывают ту мелодию. Почти верно.','That melody is whistled under your window. Almost right.'}, quiz = {'Двое из той рассадки поженились. Вас зовут на свадьбу, рассаживать.','Two from that seating got married. You are invited to the wedding, to seat the guests.'}, seek = {'Вашу находку поставили под стекло. Ваша фамилия там мельче, чем инвентарный номер.','Your find stands under glass. Your name is smaller than the inventory number.'},
  cut = {'Человек с тростью стоит под окном. Вы его зашивали. Он принёс рыбу и шрам, показать.','A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'}, dx = {'Бывший больной узнал вас на улице и при всех задышал глубоко и чисто.','A former patient met you in the street and breathed deep and clear for all to see.'}, scale = {'Старушка, которой помог ваш порошок, теперь лечит им соседку, кота и ревматизм.','The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
  pipes = {'Жильцы дома, где вы починили сеть, назвали вашим именем кран. Он не капает.','The tenants of the house you repaired named a tap after you. It does not drip.'}, lathe = {'Вашу вещь привезли обратно. Не сломалась: просят вторую такую же, для сына.','Your piece was brought back. Not broken: they want another just like it, for the son.'}, till = {'Дама с собачкой нашла вас, чтобы сказать: сошлось до цента, и она пересчитала дважды.','The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
  ledger = {'Ревизия искала ошибку три дня и не нашла. Ревизор обиделся и пожал вам руку.','The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'}, order = {'Гости до сих пор пересказывают тот вечер. С каждым разом вы в нём выше ростом.','The guests still retell that evening. Each time you grow taller in it.'}, truth = {'Тот, кого вы оправдали, прислал открытку. «Гуляю. Спасибо».','The one you cleared sent a postcard. "Out walking. Thank you."'}, field = {'На вашу работу приехали смотреть из соседнего района. Стояли молча, потом попросили вас показать ещё раз.','People came from the next district to see your work. They stood in silence, then asked to see it again.'} }
Scene.add({ hand_thanks = { t = {'Вас вспомнили','You are remembered'}, x = {'{n}','{n}'}, o = {
    { {'Посидеть вместе','Sit together'}, { mood = 12, stress = -10, fame = 2 }, {'Чай остыл дважды.','The tea went cold twice.'} },
    { {'Попросить замолвить слово начальству','Ask to put in a good word'}, { trust = 4, rec = 1 }, {'Слово замолвили. Длинное, на двух листах.','They put in a word. A long one, on two sheets.'} } } },
  hand_claim = { t = {'Жалоба','A complaint'}, x = {'Начальник кладёт на стол письмо. В нём про вашу работу, с подробностями и кляксой.','The boss lays a letter on the desk. It is about your work, with details and a blot.'}, o = {
    { {'Переделать за свой счёт','Redo it at your own cost'}, { cash = -8, energy = -15, trust = 3, skl = 2 }, {'Переделали. Вторую жалобу тот же человек написал на погоду.','You redid it. The same person wrote the next complaint about the weather.'} },
    { {'Объяснить, что так бывает','Explain that such things happen'}, { stress = 8, fine = 10 }, {'Начальник согласился, что бывает, и удержал за это.','The boss agreed that it happens and docked you for it.'} } } } })
H.CALL, H.THANKS = CALL, THANKS
local function week(p)
  for k = #H.log, 1, -1 do local e = H.log[k]
    if now() >= e.d and p.alive and not V.noEvents and not Scene.q[1] and (e.s == 3 or Jobs.current) then table.remove(H.log, k); Scene.push(e.s == 3 and 'hand_thanks' or 'hand_claim', { n = T(THANKS[e.k]) }); break end
  end
  local j = Jobs.current
  if not (H.cur and H.cur.gig) and (not j or H.cur and now() - H.last > 13) then H.cur = nil end -- a task left for two weeks is done by others
  if not p.alive or V.noEvents or not j or now() < H.next or Scene.q[1] or not H.ready() or (j.weeksWorked or 0) < 1 or (p.illness or 0) > 1 or V.Trip and V.Trip.away() or H.cur then return end
  local k = H.pick(j)
  if k and Scene.push('hand_call', { k = k, n = T(CALL[k]) }) then H.next = now() + round((28 + dice(21)) * min(3, 1 + H.n / 15)) end -- an old hand is called less often; one can always take a task
end
App.reg('hands', {
  reset = function() H.cur, H.next, H.last, H.n, H.three, H.back, H.log, H.kept = nil, 10, -9, 0, 0, nil, {}, nil end, week_end = week,
  extra = function() return { c = H.cur, n = H.next, l = H.last, k = H.n, t = H.three, g = H.log, kp = H.kept } end,
  setExtra = function(x) H.kept = x.kp; H.cur, H.next, H.last, H.n, H.three, H.log = x.c, x.n or now() + 5, x.l or -9, x.k or 0, x.t or 0, x.g or {}; local c = H.cur; if c and not c.stars and c.z ~= 3 and G[c.k] then local g = c.gig; H.cur = { k = c.k, gig = g, day = c.day or now(), z = 3 }; G[c.k].new(H.cur, g and g.lv or 1) end end,
  deal_cards = function(cards) if H.cur and not H.cur.stars then cards[#cards + 1] = { L('Закончить: ', 'Finish: ') .. T(G[H.cur.k].name), V.go('hands') } elseif H.ready() then cards[#cards + 1] = { L('Взять трудное дело на работе', 'Take a hard task at work'), H.take } end end,
  screens = { hands = draw },
})
