-- 40_gigs.lua: everything beside the ordinary job is a small game: a pocket, a lock, a shop with a watchful owner, a cart to load.
-- The board of odd jobs is new every day, some of it honest
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L, roll = V.L, V.roll
local W, Civic, Hero, Scene, Week, O, H = V.World, V.Civic, V.Hero, V.Scene, V.Week, V.Odds, V.Hands
local G, act, finish, dice = H.G, H.act, H.finish, Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local M = {}
V.Gigs = M
local S = { day = -1, n = 0 }
function M.get() return S end
local function eye(n) return O.has('eye') or O.s(6) >= n end

-- ---------------------------------------------------------------- 1. a pocket: the eyes of the victim go round in a circle
local LOOK = { {'читает газету','reads the paper'}, {'смотрит на трамвай','looks at the tram'}, {'поправляет шляпу','adjusts the hat'}, {'смотрит на вас','looks at you'} }
G.purse = { name = {'Чужой карман','Someone else\'s pocket'}, how = {'Взгляд прохожего ходит по кругу, и круг повторяется. Понаблюдайте, запомните порядок и тяните кошелёк, когда он отвернётся. Тянуть под взглядом опасно. Трамвай придёт через двенадцать ходов.','The eyes of the passer-by go round, and the round repeats itself. Watch, remember the order and pull the purse when he looks away. Pulling under his eyes is dangerous. The tram comes in twelve moves.'} }
function G.purse.new(c, lv)
  local n = 3 + (lv >= 2 and 1 or 0) + (lv >= 3 and dice(2) - 1 or 0)
  c.p = {}; for k = 1, n do c.p[k] = dice(3) end; c.p[dice(n)] = 4; if n >= 5 then local k = dice(n); c.p[k] = 4 end
  c.need, c.got, c.al, c.i, c.left, c.h, c.who = 3 + (lv >= 2 and 1 or 0), 0, 0, dice(n), 12 + (O.has('pick') and 2 or 0), {}, dice(9999)
  c.h[1] = c.p[c.i]
end
local function glance(c) c.i = c.i % #c.p + 1; c.left = c.left - 1; c.h[#c.h + 1] = c.p[c.i]; if #c.h > 8 then table.remove(c.h, 1) end
  if c.left <= 0 and c.got < c.need then c.quit = 1; finish(0, L('Пришёл трамвай и увёз кошелёк вместе с хозяином.', 'The tram came and took the purse away together with its owner.')) end end
function G.purse.draw(c, y)
  local here = c.p[c.i]
  V.card(8, y, 180, 196); V.Face.who(16, y + 10, 1.55, { name = 'm' .. c.who, cid = 1, fem = false, age = 25 + c.who % 45 }, c.al >= 50 and 2 or nil)
  -- the pocket with stitches and the purse climbing out of it
  local px, py, up = 250, y + 92, round(54 * c.got / c.need)
  for k = 0, 2 do V.box(px + 40 + k, py - up - 16 + k, 100 - k * 2, 80 - k * 2) end
  V.ink(px + 82, py - up - 4, 16, 10); V.cut(px + 86, py - up - 1, 8, 4)
  V.cut(px, py, 190, 100); for k = 0, 1 do V.box(px + k, py + k, 188 - k * 2, 100 - k * 2) end
  for k = 0, 15 do V.ink(px + 8 + k * 11, py + 8, 6, 2) end; for k = 0, 7 do V.ink(px + 8, py + 14 + k * 11, 2, 6); V.ink(px + 178, py + 14 + k * 11, 2, 6) end
  for k = 0, 8 do V.line(px + 24 + k * 16, py + 92, px + 34 + k * 16, py + 78) end
  y = y + 208
  V.bold(16, y, L('Сейчас ', 'Now he ') .. T(LOOK[here]), 448, 23)
  local t = {}; for k = 1, #c.h do t[k] = T(({ {'газета','paper'}, {'трамвай','tram'}, {'шляпа','hat'}, {'ВЫ','YOU'} })[c.h[k]]) end
  V.wrap(L('Было: ', 'So far: ') .. table.concat(t, ', ') .. '.', y + 32, 444, 22, 2)
  if eye(7) then V.text(16, y + 80, L('Глаз подсказывает: дальше ', 'Your eye tells you: next he ') .. T(LOOK[c.p[c.i % #c.p + 1]]) .. '.', 448, 17) end
  V.bar(y + 106, L('Подозрение', 'Suspicion'), c.al, 100)
  V.text(16, y + 134, L('До трамвая ходов: ', 'Moves until the tram: ') .. c.left .. L(' · вытянуто ', ' · pulled out ') .. c.got .. '/' .. c.need, 448, 18)
  y = y + 168
  V.btn(8, y, 228, 70, L('Тянуть', 'Pull'), act(function()
    if here == 4 then c.al = c.al + max(18, 62 - O.s(3) * 4 - (O.has('soft') and 10 or 0)) else c.al = c.al + 3 end
    c.got = c.got + 1
    if c.al >= 100 then finish(0, L('Его рука накрыла вашу. «Вам помочь?» Вокруг стало очень тихо.', 'A hand covered yours. "Can I help you?" It became very quiet around.')); return end
    if c.got >= c.need then finish(c.al < 15 and 3 or c.al < 55 and 2 or 1, L('Кошелёк сменил хозяина. Прохожий поблагодарил вас за то, что вы подвинулись.', 'The purse changed its owner. The passer-by thanked you for making room.')); return end
    glance(c)
  end))
  V.btn(244, y, 228, 70, L('Наблюдать', 'Watch'), act(function() c.al = max(0, c.al - 8); glance(c) end))
  V.btn(8, y + 76, 464, 56, L('Отойти с пустыми руками', 'Walk away empty-handed'), act(function() c.quit = 1; finish(0, L('Вы передумали. Это тоже ремесло.', 'You changed your mind. That is a craft too.')) end))
end

-- ---------------------------------------------------------------- 2. a lock: pins at secret heights, every turn tells how many are right
G.lock = { name = {'Замок','A lock'}, how = {'Каждый штифт стоит на своей высоте, от 1 до 4. Поднимайте штифты касанием и пробуйте повернуть. Замок скажет, сколько штифтов стоит верно, но не скажет каких. Попытки кончаются.','Every pin has a height of its own, 1 to 4. Raise the pins by tapping and try to turn. The lock tells how many pins are right, but not which ones. The tries run out.'} }
function G.lock.new(c, lv) c.a, c.s, c.h = {}, {}, {}; for k = 1, lv >= 2 and 4 or 3 do c.a[k] = dice(4); c.s[k] = 1 end; c.left = (lv >= 2 and 7 or 6) + (O.s(3) >= 7 and 1 or 0) + (O.has('pick') and 2 or 0) end
function G.lock.draw(c, y)
  local n = #c.a; local w = 64; local x0 = 20
  V.box(8, y, 300, 250); V.box(11, y + 3, 294, 244)
  for k = 0, 11 do V.line(12, y + 8 + k * 20, 20, y + 4 + k * 20) end
  for k = 1, n do
    local x = x0 + (k - 1) * 70 + 8; local up = c.s[k] * 30
    V.box(x, y + 14, w - 12, 200)
    local z = y + 18; local bottom = y + 190 - up
    for q = 0, 5 do local a, b = z + (bottom - z - 26) * q / 6, z + (bottom - z - 26) * (q + 1) / 6; V.line(x + 6, round(a), x + w - 20, round(b)); V.line(x + w - 20, round(b), x + 6, round(b)) end
    V.ink(x + 8, bottom - 22, w - 28, 22); V.box(x + 8, bottom, w - 28, 22 + up); V.cut(x + 14, bottom + 4, w - 40, 12)
    V.bold(x, y + 220, tostring(c.s[k]), w - 12, 20, true)
    V.hit(x - 6, y + 6, w + 4, 240, act(function() c.s[k] = c.s[k] % 4 + 1 end), 'pin ' .. k)
  end
  V.text(318, y, L('Попыток: ', 'Tries: ') .. c.left, 150, 20)
  for k = 1, #c.h do V.text(318, y + 24 + (k - 1) * 25, table.concat(c.h[k], ' ', 1, n) .. '  =  ' .. c.h[k][n + 1], 150, 19) end
  y = y + 262
  V.text(16, y, L('Справа: что пробовали и сколько стояло верно.', 'On the right: what was tried and how many were right.'), 448, 16)
  if c.tip then V.text(16, y + 24, c.tip, 448, 17) end
  V.btn(8, y + 52, 464, 72, L('Повернуть', 'Turn'), act(function()
    local ok = 0; for k = 1, n do if c.s[k] == c.a[k] then ok = ok + 1 end end
    local r = {}; for k = 1, n do r[k] = c.s[k] end; r[n + 1] = ok; c.h[#c.h + 1] = r; c.left = c.left - 1
    if #c.h > 9 then table.remove(c.h, 1) end
    if ok == n then finish(c.left >= 3 and 3 or c.left >= 1 and 2 or 1, L('Щелчок, тихий и вежливый. Открыто.', 'A click, quiet and polite. It is open.')); return end
    if c.left <= 0 then finish(0, L('Отмычка сломалась внутри. Теперь замок не откроет и хозяин.', 'The pick broke inside. Now even the owner will not open it.')); return end
    c.tip = nil
    if eye(7) and ok > 0 and dice(2) == 1 then for k = 1, n do if c.s[k] == c.a[k] then c.tip = L('Пальцы чувствуют: верно стоит штифт ', 'Your fingers feel it: this pin is right: ') .. k .. '.'; break end end end
  end))
  V.btn(8, y + 130, 464, 54, L('Бросить', 'Give up'), act(function() c.quit = 1; finish(0, L('Замок остался при своём мнении.', 'The lock kept its opinion.')) end))
end

-- ---------------------------------------------------------------- 3. a shop: shelves, an owner on his round and a door
local MAPS = { { '......', '.##.#.', '......', '.#.##.', '......', '..D...' }, { '......', '.#.##.', '......', '.##.#.', '......', '...D..' }, { '......', '.##.##', '......', '.#.#.#', '......', '...D..' } }
G.shelf = { name = {'Лавка','The shop'}, how = {'Хозяин ходит по лавке по кругу. Точками показано, куда он смотрит, полки закрывают обзор. Один ваш шаг, один его. Соберите до трёх вещей и выйдите в дверь. Попадётесь на глаза второй раз, и всё.','The owner walks round the shop. Dots show where he looks, shelves block the view. One step of yours, one of his. Take up to three things and leave by the door. Seen twice, and it is over.'} }
local function wall(c, x, y) local r = MAPS[c.m][y]; return not r or x < 1 or x > 6 or r:sub(x, x) == '#' or y == 6 and r:sub(x, x) ~= 'D' end
local function walk(c, i) -- his round: along the walls
  i = (i - 1) % 18 + 1
  if i <= 5 then return i, 1, 1, 0 elseif i <= 9 then return 6, i - 5, 0, 1 elseif i <= 14 then return 6 - (i - 10), 5, -1, 0 else return 1, 5 - (i - 15), 0, -1 end
end
local function sees(c)
  local x, y, dx, dy = walk(c, c.at); local out = {}
  for k = 1, 3 do local a, b = x + dx * k, y + dy * k; if wall(c, a, b) or b > 5 then break end; out[a * 10 + b] = true end
  return out, x, y, dx, dy
end
G.shelf.sees, G.shelf.wall = sees, wall
function G.shelf.new(c, lv)
  c.m = dice(2); c.x = MAPS[c.m][6]:find('D'); c.y, c.at, c.g, c.got, c.seen, c.n = 6, 4 + dice(4), {}, 0, 0, 0
  local spots = { 11, 61, 31, 41, 13, 33, 43, 63, 23, 53 }
  for _ = 1, 3 do local k = table.remove(spots, dice(#spots)); c.g[k] = true end
  c.lv = lv
end
function G.shelf.draw(c, y)
  local s = 68; local x0 = 36; local o = V.oy
  local see, kx, ky, dx, dy = sees(c)
  V.text(16, y, L('Под полой: ', 'Under the coat: ') .. c.got .. L(' · замечены: ', ' · seen: ') .. c.seen .. L(' из 2', ' of 2'), 448, 19); y = y + 28
  for b = 1, 6 do for a = 1, 6 do
    local x, z = x0 + (a - 1) * s, y + (b - 1) * s
    local ch = MAPS[c.m][b]:sub(a, a)
    if b < 6 or ch == 'D' then
      V.box(x, z, s + 1, s + 1)
      if ch == '#' then for q = 0, 3 do V.ink(x + 4, z + 14 + q * 15, s - 8, 3); for e = 0, 4 do V.ink(x + 8 + e * 12 + q % 2 * 3, z + 5 + q * 15, 7 - e % 2 * 2, 9) end end; V.box(x + 3, z + 3, s - 5, s - 5)
      elseif ch == 'D' then V.box(x + 14, z + 4, 40, 60); V.box(x + 18, z + 8, 32, 24); V.ink(x + 46, z + 38, 4, 4) end
      local key = a * 10 + b
      if c.g[key] then V.box(x + 18, z + 24, 32, 26); V.line(x + 18, z + 34, x + 50, z + 34); V.line(x + 34, z + 24, x + 34, z + 50); V.line(x + 26, z + 16, x + 34, z + 24); V.line(x + 42, z + 16, x + 34, z + 24) end
      if see[key] then for q = 0, 8 do V.ink(x + 12 + q % 3 * 20, z + 12 + fl(q / 3) * 20, 4, 4) end end
      if abs(a - c.x) + abs(b - c.y) == 1 and ch ~= '#' then V.hit(x, z, s, s, act(function()
        c.x, c.y, c.n = a, b, c.n + 1
        if c.g[key] then c.g[key] = nil; c.got = c.got + 1 end
        if ch == 'D' and c.got > 0 then finish(c.got == 3 and c.seen == 0 and 3 or c.got >= 2 and 2 or 1, L('Колокольчик на двери звякнул, вы придержали дверь даме. Вышли.', 'The bell on the door rang, you held the door for a lady. Out.')); return end
        local x1, y1 = walk(c, c.at); if x1 == a and y1 == b then c.bump = true end
        c.at = c.at % 18 + 1
        local v, nx, ny = sees(c)
        if v[key] or nx == a and ny == b or c.bump then
          c.bump = nil
          if O.hit(clamp(8 + (O.s(3) - 5) * 4 + (O.has('soft') and 12 or 0), 0, 40)) then V.err = L('Он смотрел прямо на вас и думал о налогах.', 'He looked straight at you and thought of taxes.') else c.seen = c.seen + 1; V.err = L('«Что-то ищете?» Вы рассматриваете мыло.', '"Looking for something?" You study the soap.') end
          if c.seen >= 2 then finish(0, L('«А теперь вывернем карманы». Лавка закрылась на переучёт, вы внутри.', '"And now the pockets, please." The shop closed for stock-taking with you inside.')) end
        end
      end), a .. ':' .. b) end
    end
  end end
  local function man(a, b, black, ux, uy)
    local x, z = x0 + (a - 1) * s + 34, y + (b - 1) * s + 34
    V.cut(x - 15, z - 26, 30, 52)
    local p = {}; for k = 0, 10 do p[#p + 1] = round(x + math.cos(k * 0.6283) * 8); p[#p + 1] = round(z - 16 + math.sin(k * 0.6283) * 8 + o) end; V.g:polyline(p)
    if black then V.ink(x - 10, z - 6, 20, 24); V.ink(x - 8, z + 18, 6, 8); V.ink(x + 2, z + 18, 6, 8); V.ink(x - 12, z - 24, 24, 4); V.ink(x - 7, z - 30, 14, 7)
    else V.box(x - 11, z - 6, 22, 26); V.line(x - 11, z - 6, x + 11, z + 20); V.line(x + 11, z - 6, x - 11, z + 20); V.ink(x - 8, z + 20, 6, 6); V.ink(x + 2, z + 20, 6, 6) end
    if ux then V.ink(x + ux * 18 - 3, z + uy * 22 - 3, 7, 7) end
  end
  man(kx, ky, false, dx, dy); man(c.x, c.y, true)
  y = y + s * 6 + 8
  V.text(16, y, L('Вы в чёрном. Нажмите на соседнюю клетку.', 'You are in black. Tap a neighbouring square.'), 448, 17)
  V.btn(8, y + 26, 228, 54, L('Ждать', 'Wait'), act(function()
    c.at = c.at % 18 + 1; local v, nx, ny = sees(c)
    if c.y < 6 and (v[c.x * 10 + c.y] or nx == c.x and ny == c.y) then c.seen = c.seen + 1; V.err = L('«Вы давно тут стоите».', '"You have been standing here for long."'); if c.seen >= 2 then finish(0, L('«А теперь вывернем карманы».', '"And now the pockets, please."')) end end
  end))
  V.btn(244, y + 26, 228, 54, L('Бросить затею', 'Give it up'), act(function() c.quit = 1; finish(0, L('Вы вернули всё на полки и купили спички.', 'You put everything back and bought matches.')) end))
end

-- ---------------------------------------------------------------- 4. a cart: fill it to the brim and no further
G.load = { name = {'Погрузка','Loading'}, how = {'Телега выдержит ровно столько, сколько написано. Выберите ящики так, чтобы вес был как можно ближе к пределу. Сильный увезёт немного больше.','The cart bears exactly what is written on it. Choose crates so that the weight comes as close to the limit as possible. A strong one will manage a little more.'} }
function G.load.new(c, lv)
  c.w, c.on = {}, {}; local n = 7 + (lv >= 2 and 2 or 0)
  for k = 1, n do c.w[k] = 6 + dice(34) end
  local ids, sum = {}, 0; for k = 1, n do ids[k] = k end
  for _ = 1, 3 + (lv >= 2 and 1 or 0) do local k = table.remove(ids, dice(#ids)); sum = sum + c.w[k] end
  c.cap = sum
end
function G.load.draw(c, y)
  local sum = 0; for k = 1, #c.w do if c.on[k] then sum = sum + c.w[k] end end
  local extra = max(0, O.s(1) - 5) + (O.has('pack') and 4 or 0)
  V.bold(16, y, L('Предел ', 'The limit ') .. c.cap .. L(' кг · на телеге ', ' kg · on the cart ') .. sum .. L(' кг', ' kg'), 448, 22)
  V.text(16, y + 28, extra > 0 and L('Вы сильны: лишние кг не страшны, до ', 'You are strong: extra kg you can manage: ') .. extra or L('Перегруз сломает ось.', 'Overload will break the axle.'), 448, 17); y = y + 58
  -- the cart with two wheels
  V.box(30, y + 100, 400, 14); V.box(30, y + 8, 6, 92); V.box(424, y + 8, 6, 92); V.line(430, y + 106, 470, y + 120); V.line(430, y + 110, 470, y + 124)
  for _, cx in ipairs({ 110, 350 }) do for r = 24, 30, 3 do local p = {}; for k = 0, 24 do p[#p + 1] = round(cx + math.cos(k * 0.2618) * r); p[#p + 1] = round(y + 134 + math.sin(k * 0.2618) * r + V.oy) end; V.g:polyline(p) end; for k = 0, 3 do local a, b = math.cos(k * 0.7854) * 24, math.sin(k * 0.7854) * 24; V.line(round(cx - a), round(y + 134 - b), round(cx + a), round(y + 134 + b)) end end
  local x = 42; for k = 1, #c.w do if c.on[k] then local w = 14 + c.w[k]; if x + w < 422 then V.box(x, y + 96 - w, w, w); V.line(x, y + 96 - w, x + w, y + 96); V.line(x + w, y + 96 - w, x, y + 96) end; x = x + w + 3 end end
  y = y + 176
  for k = 1, #c.w do local a, b = 8 + (k - 1) % 3 * 156, y + fl((k - 1) / 3) * 66; V.btn(a, b, 152, 60, (c.on[k] and '● ' or '') .. c.w[k] .. L(' кг', ' kg'), act(function() c.on[k] = not c.on[k] or nil end)); if c.on[k] then V.box(a + 4, b + 4, 144, 52) end end
  y = y + fl((#c.w + 2) / 3) * 66 + 8
  V.btn(8, y, 464, 66, L('Поехали!', 'Off we go!'), act(function()
    local over = sum - c.cap
    if over > extra then finish(0, L('Ось сказала «крак» посреди моста. Ящики поплыли, один с гусем.', 'The axle said "crack" in the middle of the bridge. The crates floated away, one with a goose.')); return end
    local lack = -over
    finish(lack <= 0 and 3 or lack <= c.cap * 0.06 and 2 or lack <= c.cap * 0.2 and 1 or 0, lack <= 0 and L('Грамм в грамм. Хозяин телеги пересчитал дважды и молча пожал руку.', 'To the gram. The owner counted twice and silently shook your hand.') or lack <= c.cap * 0.2 and L('Доехали. Немного места осталось, хозяин вёз там шляпу.', 'You got there. A little room was left; the owner carried his hat in it.') or L('Полтелеги воздуха. Воздух тут не покупают.', 'Half a cart of air. Nobody buys air here.'))
  end))
end

-- ---------------------------------------------------------------- the board of odd jobs
-- id, name, what is said, game, minutes, energy, pay as a share of a day's wage, craft, { months }, dark = { charge, base, fine, days }, least class
local JOB = {
  { 'fair_till', {'На ярмарке за прилавком','Behind a stall at the fair'}, {'Торговка отошла на час и оставила вам кассу. Час длинный.','The stallholder left you the till for an hour. A long hour.'}, 'till', 150, 12, 0.8, 9, { 5, 10 } },
  { 'fair_load', {'Ставить шатры на ярмарке','Put up tents at the fair'}, {'Столбы, канаты и слон, который помогает не туда.','Poles, ropes and an elephant that helps the wrong way.'}, 'load', 180, 22, 1, 21, { 5, 10 } },
  { 'till', {'Подменить кассира','Stand in for the cashier'}, {'Кассир рожает, вернее, его жена, но он тоже не может.','The cashier is having a baby. His wife is, but he cannot work either.'}, 'till', 180, 12, 0.9, 9 },
  { 'cart', {'Погрузить телегу','Load a cart'}, {'Купец спешит, лошадь нет.','The merchant is in a hurry, the horse is not.'}, 'load', 150, 22, 0.9, 21 },
  { 'feast', {'Разносить на свадьбе','Wait at a wedding'}, {'Сорок гостей, три официанта и один тамада, который считает вас племянником.','Forty guests, three waiters and a toastmaster who takes you for a nephew.'}, 'order', 210, 16, 1, 20 },
  { 'books', {'Проверить счета лавочника','Check a shopkeeper\'s books'}, {'Лавочник подозревает, что его обманывает кот. Кот спокоен.','The shopkeeper suspects the cat of cheating him. The cat is calm.'}, 'ledger', 120, 8, 1, 11 },
  { 'key', {'Открыть замок вдове','Open a lock for a widow'}, {'Сундук мужа, ключ ушёл вместе с ним.','Her husband\'s chest. The key went with him.'}, 'lock', 90, 8, 0.9, 3 },
  { 'lost', {'Найти пропажу','Find a lost thing'}, {'Обручальное кольцо где-то в огороде. Жених тоже, но его уже нашли.','A wedding ring is somewhere in the garden. So was the groom, but he has been found.'}, 'seek', 120, 14, 0.8, 8 },
  { 'mow', {'Скосить луг','Mow a meadow'}, {'Луг большой, роса короткая.','The meadow is large, the dew is short.'}, 'field', 180, 22, 0.9, 8, { 6, 9 } },
  { 'fence', {'Помирить соседей','Settle a quarrel'}, {'Четверо говорят разное о гусе. Гусь молчит.','Four people tell different stories about a goose. The goose is silent.'}, 'truth', 120, 8, 0.8, 14 },
  { 'pipe', {'Починить трубы в подвале','Mend pipes in a cellar'}, {'В подвале по щиколотку. Хозяин уже ловит там рыбу.','The cellar is ankle-deep. The owner has begun to fish there.'}, 'pipes', 150, 16, 1.1, 18 },
  { 'snow', {'Развезти дрова','Deliver firewood'}, {'Печи голодны, сани узкие.','The stoves are hungry, the sledge is narrow.'}, 'load', 180, 22, 1, 10, { 11, 3 } },
  { 'cheat', {'Касса с секретом','A till with a secret'}, {'«Считай быстро, сдачу давай медленно, разницу пополам». Хозяин подмигивает обоими глазами.','"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'}, 'till', 150, 12, 2.2, 9, nil, { {'Обман покупателей','Cheating customers'}, 16, 14, 7 } },
  { 'cook', {'Поправить чужие книги','Correct someone\'s books'}, {'В книге должно стать меньше, чем было. Налоговый инспектор приедет завтра.','The book must show less than there was. The tax inspector comes tomorrow.'}, 'ledger', 120, 8, 2.6, 11, nil, { {'Подделка бумаг','Forging papers'}, 18, 30, 10 } },
  { 'safe', {'Вскрыть конторский сейф','Open an office safe'}, {'«Сейф мой. Почти. Контора тоже не совсем».','"The safe is mine. Almost. So is the office."'}, 'lock', 120, 12, 3, 3, nil, { {'Взлом','Breaking in'}, 22, 40, 14 } },
  { 'night', {'Ночная погрузка без накладной','Night loading without papers'}, {'Ящики тёплые и тикают. «Часы», говорит человек в кепке.','The crates are warm and they tick. "Clocks," says the man in the cap.'}, 'load', 180, 24, 2.4, 19, nil, { {'Контрабанда','Smuggling'}, 18, 30, 12 } },
}
local function byId(id) for _, j in ipairs(JOB) do if j[1] == id then return j end end end
function M.pay(cid, j) return max(2, round((Civic.meanWeeklyWage(W.Cities()[cid]) or 20) / 5 * j[7])) end
function M.offers(cid)
  local out, used, mo = {}, {}, V.current()
  for k = 1, 12 do
    local i = roll(cid * 37 + k, 981 + now(), #JOB); local j = JOB[i]; local m = j[9]
    local dark = #out == 3 -- the last line of the board is for those who do not ask questions
    if not used[i] and (not m or m[1] <= m[2] and mo >= m[1] and mo <= m[2] or m[1] > m[2] and (mo >= m[1] or mo <= m[2])) and (j[10] ~= nil) == dark then used[i] = true; out[#out + 1] = j; if #out == 4 then break end end
  end
  if #out < 4 then for _, j in ipairs(JOB) do if j[10] and roll(cid + now(), 985, 4) == 1 then out[#out + 1] = j; break end end end
  return out
end
function M.take(id)
  local p, cid, j = V.person, W.S(V.hero), byId(id)
  if not cid or not j then return false end
  if S.day == now() then V.err = L('Одна подработка в день. Завтра доска будет новая.', 'One odd job a day. Tomorrow the board is new.'); return false end
  if p.energy < j[6] + 6 then V.err = L('Не хватает бодрости. Выспитесь.', 'Not enough energy. Get some sleep.'); return false end
  if H.cur and not H.cur.stars then V.screen = 'hands'; return false end
  if not Week.spend(j[5]) then return false end
  return App.tx(function()
    S.day = now(); p.energy = p.energy - j[6]; p.satiety = max(0, p.satiety - 5)
    local lv = Hero.craftLevel(p, j[8]) >= 45 and 3 or Hero.craftLevel(p, j[8]) >= 15 and 2 or 1
    return H.gig(j[4], { id = id, c = cid, lv = lv, dark = j[10] and 1 or nil, back = 'gigs' })
  end)
end
-- other modules hand in their own endings: pocket, shop, burglary, a big job, seasonal work
M.ENDS, M.NAMES = {}, {}
App.mods.street.wire()
function M.title(c) local j = byId(c.gig.id); return j and T(j[2]) or M.NAMES[c.gig.id] and T(M.NAMES[c.gig.id]) or nil end
function M.done(c, stars)
  local g, p = c.gig, V.person
  if M.ENDS[g.id] then return M.ENDS[g.id](c, stars, g) or '' end
  local j = byId(g.id); if not j then return '' end
  S.n = S.n + 1
  local n = round(M.pay(g.c, j) * ({ 0.25, 0.75, 1, 1.35 })[stars + 1] * (O.has('deft') and 1.25 or 1))
  if c.quit then n = 0 end
  p.cash = p.cash + n
  local s = n > 0 and L('Заплатили ', 'Paid ') .. V.dollars(n) .. '. ' or L('Не заплатили. ', 'Not paid. ')
  local up = ({ 0, 1, 2, 3 })[stars + 1]; if up > 0 then Hero.gainCraft(p, j[8], up); s = s .. Hero.craftName(j[8]) .. ' +' .. up .. '. ' end
  if stars == 3 then p.mood = min(100, (p.mood or 60) + 6); if not j[10] then V.Politics.addFame(g.c, 2); s = s .. L('О вас говорят. ', 'People talk of you. ') end end
  if j[10] then
    local d = j[10]; V.Street.name(1)
    local n2 = O.caught(g.c, d[2] + (stars == 0 and 14 or stars == 3 and -8 or 0))
    if O.hit(n2) then V.EduLaw.openCase(g.c, T(d[1]), d[3], d[4], 4); V.Politics.addFame(g.c, -6); s = s .. L('Вечером пришёл участковый. Будет суд.', 'In the evening a policeman came. There will be a trial.') else s = s .. L('Никто ничего не видел.', 'Nobody saw a thing.') end
  end
  V.log(L('Подработка','Odd job'), T(j[2]) .. (n > 0 and ': ' .. V.dollars(n) or '') .. '.')
  return s
end
function M.leave(g) V.screen = g.back or (W.S(V.hero) and 'place' or 'map'); if V.screen == 'street' then V.filter = 1 end end

local GAME = { till = {'сдача','change'}, load = {'погрузка','loading'}, order = {'память','memory'}, ledger = {'ошибки в счетах','mistakes in figures'}, lock = {'замок','a lock'}, seek = {'поиск','a search'}, field = {'путь без повторов','a path without repeats'}, truth = {'кто лжёт','who lies'}, pipes = {'трубы','pipes'} }
local function draw()
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not t or t.ghost then V.screen = 'map'; return end
  V.header(L('Подработки', 'Odd jobs'), W.title(t) .. L(' · доска меняется каждый день', ' · the board changes every day'))
  local y = V.wrap(S.day == now() and L('На сегодня вы отработали. Завтра повесят новые бумажки.', 'You have done your share today. New papers tomorrow.') or L('Чем лучше сыграете, тем больше заплатят. Одна работа в день.', 'The better you play, the better the pay. One job a day.'), 72, 444, 22, 2) + 8
  for _, j in ipairs(M.offers(cid)) do
    V.card(8, y, 464, 114, function() M.take(j[1]) end)
    V.bold(20, y + 8, T(j[2]), 330, 20); V.bold(352, y + 8, L('до ', 'up to ') .. V.dollars(round(M.pay(cid, j) * 1.35)), 112, 19)
    V.wrapAt(T(j[3]), 20, y + 36, 436, 21, 2)
    local h = j[5] / 60; V.text(20, y + 88, (h % 1 == 0 and fl(h) or fl(h) .. (V.ru and ',5' or '.5')) .. L(' ч · бодрость -', ' h · energy -') .. j[6] .. ' · ' .. T(GAME[j[4]]) .. (j[10] and L(' · поймают: ', ' · caught: ') .. O.caught(cid, j[10][2]) .. '%' or ''), 440, 16)
    y = y + 119
  end
  V.btn(8, 622, 464, 56, L('Сезонная работа', 'Seasonal work'), V.go('season_work'))
  V.bottom(V.go('go_walk'))
end
-- whoever walks away from a dark deed half-way has still been seen
local function day() local c = H.cur; if c and c.gig and not c.stars and now() >= (c.day or 0) + 1 then c.quit = 1; H.finish(0, L('Время вышло, и дело развалилось само.', 'Time ran out and the job fell apart by itself.')); H.cur = nil end end
-- those with no work and no money are not left to die in a street: day labour pays for bread, and a charity bed takes the sick
local function week(p, led)
  local cid = W.S(V.hero); local t = cid and W.Cities()[cid]
  if not p.alive or not t or t.ghost or V.jailed and V.jailed() or V.noEvents then return end
  if not V.Jobs.current and p.cash < 6 and p.health > 15 then
    local n = max(5, round((Civic.meanWeeklyWage(t) or 20) * (0.3 + O.s(1) * 0.02)))
    p.cash = p.cash + n; p.energy = max(10, p.energy - 12)
    if now() >= (S.poor or 0) then S.poor = now() + 28; V.log(L('Подёнщина','Day labour'), L('Денег не осталось. Разгружали вагоны за ', 'No money left. You unloaded wagons for ') .. V.dollars(n) .. L(' в неделю. На хлеб хватает, на мечты нет.', ' a week. Enough for bread, not for dreams.')) end
  end
  if p.cash < 12 and p.health < 45 and now() >= (S.bed or 0) then
    S.bed = now() + 35; p.illness = max(0, (p.illness or 0) - 2); Hero.heal(p, 22)
    V.log(L('Больница для бедных','The charity ward'), L('Соседи отвели вас в бесплатную палату. Лечат кипятком и строгостью.', 'The neighbours took you to the free ward. They cure with hot water and strictness.'))
  end
end
App.reg('gigs', {
  week_end = week,
  reset = function() S = { day = -1, n = 0 } end, day_step = day,
  extra = function() return S end, setExtra = function(x) S = { day = -1, n = 0 }; for k, v in pairs(x or {}) do S[k] = v end end,
  deal_cards = function(cards) local cid = W.S(V.hero); if cid and not W.Cities()[cid].ghost then cards[#cards + 1] = { L('Подработки: доска на сегодня', 'Odd jobs: today\'s board'), V.go('gigs') } end end,
  screens = { gigs = draw },
})
