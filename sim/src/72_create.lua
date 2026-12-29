-- A new life, step by step, as the old game had it: the hero (name, looks, six qualities), the world, the fate.
-- The screens are laid out by hand, like the old ones; nothing here decides the rules.
local S = Sim
local L, U, Hero, Face, P = S.L, S.U, S.Hero, S.Face, S.People
local scr = U.screens
local clamp = S.clamp
local C = { year = 1900, place = 2, code = '', origin = 1, nations = 3, size = 3 }
S.Create = C
for _, n in ipairs{ 'creator', 'letter', 'face', 'world', 'code', 'origin' } do U.bare[n] = true; U.plain[n] = true end

local g
local function head(s) U.bold(16, 12, s, 24); g:line(0, 50, 480, 50); g:line(0, 51, 480, 51) end
local function btn(x, y, w, h, label, fn, heavy) U.btn(x, y, w - 2, h - 3, label, fn, heavy) end
local function card(x, y, w, h, fn) U.round(x, y, w, h); if fn then U.hit(x, y, w, h, fn) end end
local function page(fn) return { { 'img', 10, function(canvas) g = canvas; fn() end } } end
-- the two arrows of a turning knob: the reader's font has no such signs
local function turn(x, y, w, h, left, fn)
  U.round(x, y, w - 2, h - 3); U.foot(x, y, w - 2, h - 3); U.chevron(x + w // 2, y + h // 2 - 1, left); U.hit(x, y, w, h, fn)
end
local function scale(...) U.scale(...) end

-- The hero to be -------------------------------------------------------------------------------------------------
local function rollName(p) p.n, p.s, p.name = Face.dice(12), Face.dice(16), nil end
function C.reroll()
  local p = { sex = Face.dice(2), stats = { 2, 2, 2, 2, 2, 2 } }
  p.age = 16 + math.min(Face.dice(40), Face.dice(40))
  rollName(p)
  for _ = 1, Hero.POINTS - 12 do
    local k = Face.dice(6)
    while p.stats[k] >= Hero.TOP do k = k % 6 + 1 end
    p.stats[k] = p.stats[k] + 1
  end
  p.look = Face.random(p.sex)
  C.p = p
  return p
end
local function free(p) local s = p.stats; return Hero.POINTS - (s[1] + s[2] + s[3] + s[4] + s[5] + s[6]) end
local function years(n)
  if S.zh then return n .. '岁' end
  if not S.ru then return n .. (n == 1 and ' year' or ' years') end
  local d, dd = n % 10, n % 100
  return n .. ((d == 1 and dd ~= 11) and ' год' or (d >= 2 and d <= 4 and (dd < 12 or dd > 14)) and ' года' or ' лет')
end
S.years = years

scr.creator = function()
  local p = C.p or C.reroll()
  return page(function()
    local left = free(p)
    head(L('Герой', 'Hero'))
    card(8, 66, 464, 114)
    Face.draw(g, 18, 70, 0.95, p.look, p.age)
    U.bold(130, 74, Hero.name(p), 22)
    U.text(130, 104, (p.sex == 1 and L('Муж.', 'Male') or L('Жен.', 'Female')) .. ' · ' .. years(p.age), 18)
    btn(130, 132, 165, 44, L('Имя', 'Name'), function() C.edit = Hero.name(p); C.lat = not S.ru; C.cap = false; U.go('letter') end)
    btn(300, 132, 164, 44, L('Внешность', 'Looks'), U.link('face'))
    U.hit(12, 68, 112, 108, U.link('face'))
    btn(8, 186, 148, 48, L('Случайно', 'Random'), C.reroll)
    btn(160, 186, 148, 48, L('Пол', 'Sex'), function() p.sex = 3 - p.sex; p.look = Face.random(p.sex); if not p.name then rollName(p) end end)
    btn(312, 186, 78, 48, L('-1 г', '-1 y'), function() p.age = clamp(p.age - 1, 17, 65) end)
    btn(394, 186, 78, 48, L('+1 г', '+1 y'), function() p.age = clamp(p.age + 1, 17, 65) end)
    for i = 1, 6 do
      local y = 246 + (i - 1) * 66
      U.bold(14, y + 6, S.T(Hero.STATS[i][1]), 20)
      U.bold(186, y + 5, tostring(p.stats[i]), 22)
      -- what the stat does, in the room left of the '-' button (x 224): the reader's font is wider than the
      -- emulator's, so the line is measured by the reader's own font and goes to a second line when it must
      local why = S.T(Hero.STATS[i][2])
      if U.width(why, 16) <= 204 then U.text(14, y + 32, why, 16)
      else for k, row in ipairs(U.wrap(why, 14, 204)) do if k <= 2 then U.text(14, y + 30 + (k - 1) * 16, row, 14) end end end
      btn(224, y, 60, 56, '-', function() p.stats[i] = math.max(1, p.stats[i] - 1) end)
      for k = 1, Hero.TOP do local x = 278 + k * 15; if k <= p.stats[i] then U.fill(x, y + 18, 9, 20) else g:rect(x, y + 18, 9, 20) end end
      btn(410, y, 60, 56, '+', function()
        if left <= 0 then S.note(L('Свободных очков нет: убавьте что-нибудь.', 'No free points: lower something first.'))
        elseif p.stats[i] < Hero.TOP then p.stats[i] = p.stats[i] + 1
        else S.note(L('Больше 7 при рождении не бывает: остальное даст жизнь.', 'Nobody is born above 7: life gives the rest.')) end
      end)
    end
    if S.said then
      U.paper(8, 644, 464, 64); g:rect(8, 644, 464, 64); U.fill(8, 644, 5, 64)
      for k, line in ipairs(U.wrap(S.said, 18, 440)) do if k <= 2 then U.text(22, 650 + (k - 1) * 26, line, 18) end end
    else
      U.mid(0, 480, 650, L('Свободных очков: ', 'Free points: ') .. left, 21, true)
      U.mid(0, 480, 680, L('от 1 до 7, 24 очка на шесть свойств', 'from 1 to 7, 24 points for the six'), 16)
    end
    btn(8, 722, 148, 66, L('Назад', 'Back'), function() U.back() end)
    btn(164, 722, 308, 66, L('Дальше: мир', 'Next: the world'), function()
      if left > 0 and not p.warned then p.warned = true; S.note(L('Остались свободные очки. Нажмите ещё раз, если так и надо.', 'Free points are left. Press again if you mean it.')); return end
      U.go('world')
    end, true)
  end)
end

-- The name, a letter at a tap ------------------------------------------------------------------------------------
scr.letter = function()
  return page(function()
    head(L('Имя персонажа', 'Character name'))
    card(10, 74, 460, 66)
    U.mid(10, 460, 94, C.edit .. '_', 24, true)
    local lo = C.lat and 'abcdefghijklmnopqrstuvwxyz' or 'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'
    local up = C.lat and 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' or 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
    local alpha = C.cap and up or lo
    local step = C.lat and 1 or 2
    local function add(ch)
      local _, len = C.edit:gsub('[^\128-\191]', '')
      if len < 24 then C.edit = C.edit .. ch; C.cap = (ch == ' ' or ch == '-') end
    end
    for j = 1, #alpha // step do
      local ch = alpha:sub(1 + (j - 1) * step, j * step)
      btn(6 + ((j - 1) % 7) * 67, 156 + (j - 1) // 7 * 68, 66, 66, ch, function() add(ch) end)
    end
    if S.zh then -- the keyboard of the reader itself has pinyin
      btn(8, 510, 102, 60, L('Система', 'System'), function()
        local ok, r = pcall(function()
          return ctx.input:text({ title = L('Имя персонажа', 'Character name'), text = #C.edit <= 36 and C.edit or '', max_bytes = 36 }, function(_, s)
            if type(s) == 'string' then C.edit = s:gsub('[%c]', '') end
            U.redraw()
          end)
        end)
        if not ok or r == false then S.note(L('Клавиатура читалки не открылась.', 'The keyboard of the reader did not open.')) end
      end)
    else btn(8, 510, 102, 60, C.lat and 'АБВ' or 'ABC', function() C.lat = not C.lat end) end
    btn(114, 510, 96, 60, C.cap and 'abc' or 'ABC', function() C.cap = not C.cap end)
    btn(214, 510, 168, 60, L('Пробел', 'Space'), function() add(' ') end)
    btn(386, 510, 86, 60, '-', function() add('-') end)
    btn(8, 576, 224, 60, L('Очистить', 'Clear'), function() C.edit = ''; C.cap = true end)
    btn(238, 576, 234, 60, L('Удалить', 'Del'), function() C.edit = C.edit:gsub('[^\128-\191][\128-\191]*$', ''); if C.edit == '' then C.cap = true end end)
    btn(8, 646, 168, 68, L('Отмена', 'Cancel'), function() U.back() end)
    btn(182, 646, 290, 68, L('Готово', 'Done'), function()
      local s = C.edit:match('^%s*(.-)%s*$')
      local p = C.who or C.p
      if s ~= '' and p then p.name = s end
      C.who = nil
      U.back()
    end, true)
  end)
end

-- The looks: twelve parts, each turned with two arrows --------------------------------------------------------------
scr.face = function()
  local live = S.st and S.st.hero and not C.p
  local p = live and S.st.hero or C.p
  if not p then return { { 't', '' } } end
  return page(function()
    local f = Face.parse(p.look)
    local age = C.old and 70 or p.age or Hero.age()
    head(L('Внешность', 'Appearance'))
    g:rect(144, 62, 192, 206); Face.draw(g, 160, 84, 1.6, p.look, age)
    btn(8, 84, 128, 60, L('Случайно', 'Random'), function() p.look = Face.random(p.sex or 1) end)
    btn(344, 84, 128, 60, C.old and L('Сейчас', 'Now') or L('Старость', 'Grow old'), function() C.old = not C.old end)
    for k, d in ipairs(Face.PARTS) do
      local x, y = 8 + (k - 1) % 2 * 236, 278 + (k - 1) // 2 * 72
      local function by(n) f[k] = (f[k] - 1 + n) % d[2] + 1; p.look = table.concat(f, '.') end
      U.mid(x, 228, y, S.T(d[1]), 16)
      turn(x, y + 20, 72, 46, true, function() by(-1) end)
      U.mid(x + 72, 84, y + 33, f[k] .. ' / ' .. d[2], 18, true)
      turn(x + 156, y + 20, 72, 46, false, function() by(1) end)
    end
    btn(8, 724, 464, 64, L('Готово', 'Done'), function() C.old = nil; if live then S.save() end; U.back() end, true)
  end)
end

-- The world ----------------------------------------------------------------------------------------------------------
local ERA = {
  { 1925, {'Лошади, паровозы, керосин. Письмо идёт неделю.', 'Horses, steam and kerosene. A letter takes a week.'} },
  { 1945, {'Автомобили, радио, первые самолёты.', 'Motor cars, radio, the first aeroplanes.'} },
  { 1970, {'Шоссе, холодильники, телевизор у соседей.', 'Highways, fridges, a television next door.'} },
  { 9999, {'Телевизор у всех, компьютер в институте.', 'A television for all, a computer at the institute.'} },
}
local LO, HI = 1900, 1960
-- A sketch of the island to be: the shore, two lines of water and the towns, as on the old map
local BUMP = { 94, 100, 88, 97, 82, 92, 100, 90, 96, 84, 93, 100, 87, 95, 90, 98, 83, 92, 99, 88 }
local function sketch(x, y, w, h)
  g:rect(x, y, w, h); g:rect(x + 3, y + 3, w - 6, h - 6)
  -- the island grows with the size of the world; the countries share it, each with a capital; a ruler of 50 km
  local z, nn = S.W.sizeOf(C.size), C.nations
  local k = ({ 0.55, 0.75, 0.95 })[C.size]
  local cx, cy = x + w // 2, y + h // 2 - 6
  local rx, ry = (w // 2 - 14) * k, (h // 2 - 18) * k
  local function rim(a, r0)
    local n = math.floor(a) % 20
    local r = (BUMP[n + 1] + (BUMP[(n + 1) % 20 + 1] - BUMP[n + 1]) * (a - math.floor(a))) / 100 * r0
    local t = a * math.pi / 10
    return math.floor(cx + rx * r * math.cos(t) + 0.5), math.floor(cy + ry * r * math.sin(t) + 0.5)
  end
  for e = 1, 3 do
    local pts = {}
    for a = 0, 20 do local u, v = rim(a, 1 + (e - 1) * 4 / rx); pts[#pts + 1], pts[#pts + 2] = u, v end
    if e == 1 then g:polyline(pts) else for a = e, 19, 2 do g:line(pts[a * 2 - 1], pts[a * 2], pts[a * 2 + 1], pts[a * 2 + 2]) end end
  end
  -- borders: dotted lines from the middle to the shore
  if nn > 1 then
    for j = 1, nn do
      local a = (j - 0.5) * 20 / nn
      for q = 1, 9, 2 do
        local u1, v1 = rim(a, 0.1 + q * 0.09); local u2, v2 = rim(a, 0.1 + (q + 1) * 0.09)
        g:line(u1, v1, u2, v2)
      end
    end
  end
  -- towns: each country gets its share, its first town is its capital
  for t = 1, z[3] do
    local c = (t - 1) % nn
    local f = ((t - 1) // nn * 0.618 + 0.21) % 1
    local u, v = rim((c - 0.5 + 0.15 + f * 0.7) * 20 / nn, 0.3 + 0.55 * ((t * 0.414 + 0.1) % 1))
    if t <= nn then U.fill(u - 3, v - 3, 7, 7); U.paper(u - 1, v - 1, 3, 3) else U.fill(u - 1, v - 1, 3, 3) end
  end
  local km = z[1] * S.W.KM
  local bar = math.floor(50 * rx * 2 / km + 0.5)
  U.fill(x + 10, y + h - 14, bar, 3); g:line(x + 10, y + h - 18, x + 10, y + h - 11); g:line(x + 10 + bar, y + h - 18, x + 10 + bar, y + h - 11)
  U.text(x + 16 + bar, y + h - 24, L('50 км', '50 km'), 14)
end
scr.world = function()
  return page(function()
    C.year = clamp(C.year, LO, HI)
    head(L('Мир', 'The world'))
    sketch(8, 68, 184, 124)
    local era; for _, e in ipairs(ERA) do if C.year < e[1] then era = S.T(e[2]); break end end
    for k, line in ipairs(U.wrap(era, 18, 264)) do if k <= 3 then U.text(204, 74 + (k - 1) * 24, line, 18) end end
    local z = S.W.sizeOf(C.size)
    U.text(204, 150, U.pick(268, 16, S.F(L('Городов и сёл: {1}, {2} × {3} км', 'Towns and villages: {1}, {2} × {3} km'), z[3], z[1] * S.W.KM, z[2] * S.W.KM), S.F(L('Мест: {1}, {2} × {3} км', 'Towns: {1}, {2} × {3} km'), z[3], z[1] * S.W.KM, z[2] * S.W.KM)), 16)
    U.text(204, 172, ({ L('Создаётся за полминуты', 'Ready in half a minute'), L('Создаётся меньше минуты', 'Ready in under a minute'), L('Создаётся около минуты', 'Ready in about a minute') })[C.size], 16)
    U.text(14, 206, L('Год начала', 'First year'), 19); U.bold(168, 205, tostring(C.year), 20)
    scale(92, 236, 296, C.year - LO + 1, HI - LO + 1, tostring(LO), tostring(HI), function(k) C.year = LO + k - 1 end)
    btn(8, 226, 60, 50, '-1', function() C.year = math.max(LO, C.year - 1) end)
    btn(412, 226, 60, 50, '+1', function() C.year = math.min(HI, C.year + 1) end)
    U.text(14, 300, L('Стран', 'Countries'), 19); U.bold(168, 299, tostring(C.nations), 20)
    scale(26, 330, 428, C.nations, 6, '1', '6', function(k) C.nations = k end)
    U.text(14, 388, L('у каждой страны свои власти и свой закон', 'every country has its own masters and its own law'), 16)
    card(8, 420, 464, 62, U.link('code'))
    U.text(22, 309 + 120, L('Код мира', 'World code'), 19); U.bold(168, 428, C.code == '' and L('случайный', 'random') or C.code, 20)
    U.text(22, 454, L('один код всегда даёт один и тот же мир', 'the same code always gives the same world'), 16)
    U.chevron(452, 451)
    local SZ = { L('малый', 'small'), L('средний', 'middling'), L('большой', 'large') }
    U.text(14, 500, L('Размер мира', 'World size'), 19); U.bold(168, 499, SZ[C.size], 20)
    scale(26, 530, 428, C.size, 3, SZ[1], SZ[3], function(k) C.size = k end)
    btn(8, 722, 148, 66, L('Назад', 'Back'), function() U.back() end)
    local levels = { L('История', 'Story'), L('Симуляция', 'Simulation'), L('Реализм', 'Realism') }
    local level = C.level or 2
    U.bold(14, 590, L('Сложность', 'Difficulty'), 19)
    for i = 1, 3 do
      U.btn(8 + (i - 1) * 156, 618, 150, 48, levels[i], function() C.level = i end, false, level == i)
    end
    U.text(14, 679, level == 1 and L('Меньше болезней и травм. Лечение -25%.', 'Lower risks. Care costs 25% less.')
      or level == 3 and L('Риски выше. Лечение дороже на 50%.', 'Higher risks. Care costs 50% more.')
      or L('Обычные риски и цены на лечение.', 'Normal risks and medical costs.'), 16)
    btn(164, 722, 308, 66, L('Дальше: судьба', 'Next: fate'), U.link('origin'), true)
  end)
end
scr.code = function()
  return page(function()
    head(L('Код мира', 'World code'))
    for k, line in ipairs(U.wrap(L('Код можно записать и дать другу: у него будет такая же карта. Пустая строка значит случайный мир.', 'Write the code down or give it to a friend: the map will be the same. An empty line means a random world.'), 20, 444)) do U.text(17, 68 + (k - 1) * 26, line, 20) end
    card(8, 190, 464, 78)
    U.mid(8, 464, 212, C.code == '' and L('случайный', 'random') or C.code .. (#C.code < 6 and '_' or ''), 30, true)
    for k = 1, 12 do
      local x, y = 8 + (k - 1) % 3 * 157, 292 + (k - 1) // 3 * 88
      if k == 12 then turn(x, y, 150, 80, true, function() C.code = C.code:sub(1, -2) end)
      else
        local s = k == 10 and L('Стереть', 'Clear') or k == 11 and '0' or tostring(k)
        btn(x, y, 150, 80, s, function() if k == 10 then C.code = '' elseif #C.code < 6 then C.code = C.code .. s end end)
      end
    end
    btn(8, 722, 464, 66, L('Готово', 'Done'), function() U.back() end, true)
  end)
end
