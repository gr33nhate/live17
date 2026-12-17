-- 44_play.lua: small games one can understand at a glance: an operation, a melody, seating guests, a lock, a safe, a shop to rob,
-- and the drawn boards of the till, the single pass and the search
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L = V.L
local W, Scene, Jobs, O, H, Pen, Iso, Rules = V.World, V.Scene, V.Jobs, V.Odds, V.Hands, V.Pen, V.Iso, V.Rules
local G, act, finish, dice = H.G, H.act, H.finish, Scene.dice
local function T(v) return L(v[1], v[2]) end
local sin, cos, pi = math.sin, math.cos, math.pi

-- ---------------------------------------------------------------- 1. the operation: five steps, vessels that bleed, two clamps
G.cut = { name = {'Операция','An operation'}, at = { 438, 412 } }
Rules.add('cut', G.cut.name,
  {'Провести больного через пять шагов: разрезать, раздвинуть, убрать причину, зашить, зашить.','Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
  {'Каждый шаг открывает сосуды; капли под сосудом показывают, сколько сил уходит за ход. Зажим ставится сразу, но их только два. Нитка на зажатый сосуд стоит хода, остальные в это время текут. Через три хода зажим соскальзывает.','Each step opens vessels; the drops show how much strength is lost each move. A clamp goes on at once, but there are only two. Tying a clamped vessel costs a move while the rest bleed. After three moves a clamp slips.'},
  {'Силы кончились: больной не выдержал. Проснулся: ещё 8 сил за ход. Чем больше сил в конце, тем лучше.','No strength left: the patient gives in. No sleep left: they wake and lose 8 more strength each move. The more strength is left, the better.'})
local CASE = { {'аппендикс','the appendix'}, {'осколок','the splinter'}, {'язву','the ulcer'}, {'камень','the stone'}, {'грыжу','the hernia'} }
local STEP = { {'Разрезать кожу','Cut the skin'}, {'Раздвинуть мышцы','Open the muscle'}, {'Убрать: ','Remove '}, {'Зашить мышцы','Sew the muscle'}, {'Зашить кожу','Sew the skin'} }
local SPOT = { { -118, -44 }, { -44, -72 }, { 44, -74 }, { 118, -46 }, { -92, 54 }, { 0, 76 }, { 92, 56 } }
function G.cut.new(c, lv)
  c.lv, c.case, c.blood, c.st, c.v, c.drip, c.ether, c.sleep, c.lost, c.ct = lv, dice(#CASE), 100, 0, {}, 2, 2, 15 - lv, 0, {}
  for k = 1, #SPOT do c.v[k] = 0; c.ct[k] = 0 end
  c.s = {}
end
local function clamps(c) local n = 2; for k = 1, #SPOT do if c.v[k] == 2 then n = n - 1 end end; return n end
G.cut.clamps = clamps
local function leak(c) local n = 0; for k = 1, #SPOT do if c.v[k] == 1 then n = n + c.s[k] * 2 end end; return n + (c.sleep <= 0 and 8 or 0) end
local function moved(c)
  c.ct = c.ct or {} -- an operation saved by an older version
  local n = leak(c); c.blood = c.blood - n; c.lost = c.lost + n
  -- a clamp left too long slips: what is clamped has to be tied soon
  for k = 1, #SPOT do if c.v[k] == 2 then c.ct[k] = (c.ct[k] or 0) + 1; if c.ct[k] >= 3 then c.v[k] = 1; c.msg = L('Зажим соскользнул, сосуд снова кровит.', 'A clamp slipped and the vessel bleeds again.') end end end
  if c.sleep > 0 then c.sleep = c.sleep - 1; if c.sleep == 0 then c.msg = L('Больной открыл глаза и спросил, долго ли ещё.', 'The patient opened their eyes and asked how much longer.') end end
  if c.blood > 0 then return end
  c.blood = 0
  if dice(10) <= 4 then if V.Politics then V.Politics.addFame(W.S(V.hero) or 1, -3) end; finish(0, L('Сердце остановилось. Вы долго сидели в коридоре рядом с пальто больного.', 'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
  else finish(0, L('Пришлось закрыть рану и звать старшего. Больной выжил, вы тоже, но не сразу.', 'You had to close the wound and call the senior. The patient lived; so did you, but not at once.')) end
end
function G.cut.step(c)
  if c.st >= 3 then for k = 1, #SPOT do if c.v[k] == 1 or c.v[k] == 2 then V.err = L('Нельзя зашивать: сначала перевяжите все сосуды.', 'You cannot sew yet: first tie every vessel.'); return end end end
  c.st = c.st + 1
  if c.st == 5 then finish(c.blood >= 70 and 3 or c.blood >= 48 and 2 or c.blood >= 25 and 1 or 0, c.blood >= 25 and L('Последний стежок. Больной проснулся и попросил щей. Щи пока нельзя.', 'The last stitch. The patient woke and asked for soup. No soup yet.') or L('Зашили, но больного увезли под капельницами, и старший долго молчал.', 'It is sewn up, but the patient was wheeled away on drips and the senior said nothing for a long time.')); return end
  c.msg = nil
  local n = ({ 2, 3, 2, 0 })[c.st] + (c.st < 4 and dice(4) < c.lv and 1 or 0) -- more bleeding than clamps: choose
  for _ = 1, n do local free = {}; for k = 1, #SPOT do if c.v[k] == 0 then free[#free + 1] = k end end
    if #free > 0 then local k = free[dice(#free)]; c.v[k] = 1; c.s[k] = dice(3) end end
  moved(c)
end
function G.cut.tap(c, k)
  c.ct = c.ct or {}
  if c.v[k] == 1 then
    if clamps(c) == 0 then V.err = L('Оба зажима заняты. Перевяжите один сосуд, зажим освободится.', 'Both clamps are in use. Tie a vessel and one is free.'); return end
    c.v[k], c.ct[k] = 2, 0; c.msg = L('Зажим держит.', 'The clamp holds.'); return -- a clamp goes on at once
  else c.v[k] = 3; c.msg = L('Перевязано.', 'Tied.') end
  moved(c) -- a knot takes a move, and everything without a clamp bleeds meanwhile
end
local function patient(c)
  local x, y = 240, 284; local s = c.st
  local a, b = ({ [0] = 0, 122, 140, 140, 122 })[s], ({ [0] = 0, 26, 62, 62, 24 })[s]
  local function lens(p, q) local t = {}; for k = 0, 11 do local e = k / 12 * 2 * pi; t[#t + 1] = x + p * cos(e); t[#t + 1] = y + q * sin(e) * (abs(cos(e)) > 0.8 and 0.7 or 1) end; return Pen.soft(t, 1) end
  if s == 2 or s == 3 then
    -- hooks that hold the wound open
    for e = -1, 1, 2 do for q = -1, 1, 2 do local hx = x + q * 62
      Pen.shape({ hx - 5, y + e * 44, hx + 5, y + e * 44, hx + 5, y + e * 112, hx - 5, y + e * 112 }, 2); Pen.shape({ hx - 15, y + e * 112, hx + 15, y + e * 112, hx + 15, y + e * 119, hx - 15, y + e * 119 }, 1) end end
    if s == 2 then
      local k = c.case
      if k == 1 then Pen.shape({ x - 8, y + 4, x + 14, y - 4, x + 40, y + 4, x + 56, y + 20, x + 48, y + 28, x + 30, y + 14, x + 8, y + 10, x - 4, y + 14 }, 3, 2)
      elseif k == 2 then Pen.shape({ x - 20, y + 18, x - 2, y - 24, x + 8, y - 8, x + 26, y - 18, x + 12, y + 22 }, 4)
      elseif k == 3 then for q = 0, 4 do Pen.ball(x + cos(q * 1.26) * 13, y + sin(q * 1.26) * 9, 2) end; Pen.ball(x, y, 24, 2, 17)
      elseif k == 4 then Pen.ball(x + 4, y + 2, 17, 3); else Pen.shape({ x - 26, y + 6, x - 14, y - 18, x + 12, y - 20, x + 28, y - 2, x + 18, y + 18, x - 10, y + 20 }, 3, 2) end
    end
    -- bowels
    for q = -2, 2 do local cx = x + q * 44; Pen.shape({ cx - 30, y + 26, cx - 26, y + 2, cx, y - 10 + q % 2 * 8, cx + 26, y + 4, cx + 30, y + 28, cx, y + 38 }, 3, 2) end
    for q = -1, 1 do local cx = x + q * 50; Pen.shape({ cx - 32, y - 8, cx - 24, y - 34, cx + 4, y - 42, cx + 30, y - 30, cx + 32, y - 6, cx, y + 2 }, 3, 2) end
  end
  if s > 0 then
    if s == 4 then for k = -4, 4 do local cx = x + k * 24; Pen.path({ cx - 5, y - 13, cx + 5, y + 13 }); Pen.path({ cx + 5, y - 13, cx - 5, y + 13 }) end; Pen.path({ x - 110, y, x - 40, y + 2, x + 40, y - 2, x + 110, y }) end
    Pen.shape(lens(a, b), s == 1 and 4 or s == 4 and 2 or 1)
    Pen.shape(lens(a + 7, b + 7), 2); Pen.shape(lens(a + 16, b + 15), 4)
  else for k = 0, 11 do local u = x - 118 + k * 21; Pen.path({ u, y + sin(k * 0.6) * 2, u + 11, y + sin(k * 0.6 + 0.3) * 2 }) end end
  -- skin: ribs above, folds at the sides, then the sheet
  for e = -1, 1, 2 do Pen.path({ x + e * 30, y - 104, x + e * 80, y - 98, x + e * 128, y - 80, x + e * 164, y - 50 }); Pen.path({ x + e * 150, y + 70, x + e * 176, y + 40, x + e * 186, y + 8 }) end
  Pen.shape(Pen.oval(x, y, 208, 122, 26), 2)
  for k = 0, 43 do local e = k / 44 * 2 * pi; local r = 1.06 + k % 3 * 0.07; Pen.path({ x + cos(e) * 212, y + sin(e) * 126, x + cos(e + 0.04) * 212 * r, y + sin(e + 0.04) * 126 * (r + 0.03) }) end
  Pen.mark(Pen.oval(x, y, 216, 129, 26))
  Iso.hatch(8, 152, 472, 152, 472, 418, 8, 418, 12); Pen.box(8, 152, 463, 266)
end
function G.cut.draw(c, y)
  V.bar(y - 4, L('Силы больного','Strength'), c.blood, 100); V.bar(y + 26, L('Спит ходов','Sleeps, moves'), c.sleep, 20)
  local o = V.oy
  Pen.show('cut' .. c.st .. c.case, 8, 152, 471, 418, function() patient(c) end)
  V.oy = 0
  for k, s in ipairs(SPOT) do if c.v[k] > 0 then
    local x, z = 240 + s[1], 284 + s[2]
    for q = -20, 20, 2 do local w = round((1 - (q / 22) ^ 2) ^ 0.5 * 27); V.cut(x - w, z + q, w * 2, 2) end
    for q = 0, 4 do V.g:polyline({ x - 25, z - 7 + q, x - 8, z - 3 + q, x + 6, z - 1 + q, x + 25, z + 5 + q }) end
    for q = 0, 2 do V.g:polyline({ x - 4, z - 2 + q, x + 4, z - 11 + q, x + 12, z - 15 + q }); V.g:polyline({ x + 4, z + 2 + q, x - 3, z + 10 + q, x - 10, z + 13 + q }) end
    if c.v[k] == 1 then
      for q = 0, 1 do local p = {}; for e = 0, 24 do p[#p + 1] = round(x + cos(e * pi / 12) * (29 + q)); p[#p + 1] = round(z + sin(e * pi / 12) * (22 + q)) end; V.g:polyline(p) end
      for q = 1, c.s[k] do local a = x + (q - (c.s[k] + 1) / 2) * 15; V.cut(a - 7, z + 23, 14, 20); for r = 0, 7 do local w = r < 5 and 2 + r * 2 or 14 - r; V.ink(a - fl(w / 2), z + 25 + r * 2, w, 2) end end
    elseif c.v[k] == 2 then
      for q = 0, 2 do V.line(x - 12 + q, z - 26, x + 5 + q, z + 10); V.line(x + 12 + q, z - 26, x - 5 + q, z + 10) end
      for e = -1, 1, 2 do local p = {}; for r = 0, 8 do p[#p + 1] = round(x + e * 15 + cos(r * 0.7854) * 7); p[#p + 1] = round(z - 32 + sin(r * 0.7854) * 7) end; V.g:polyline(p) end
    else for q = -2, 2 do V.line(x + q * 2 - 2, z - 9, x + q * 2 + 2, z + 9) end end
    if c.v[k] < 3 then V.hit(x - 34, z - 30, 68, 62, act(function() G.cut.tap(c, k) end), 'vessel ' .. k) end
  end end
  V.oy = o
  y = 408
  local n = leak(c)
  V.wrap((c.msg and c.msg .. ' ' or '') .. (n > 0 and L('За ход уходит сил: ', 'Lost each move: ') .. n .. '. ' or '') .. L('Свободных зажимов: ', 'Free clamps: ') .. clamps(c) .. '.', y, 412, 22, 2)
  local s = STEP[c.st + 1]
  V.btn(8, 462, 464, 66, c.st + 1 .. L(' из 5. ', ' of 5. ') .. T(s) .. (c.st == 2 and T(CASE[c.case]) or ''), act(function() G.cut.step(c) end))
  V.btn(8, 536, 228, 60, L('Капельница · ', 'Drip · ') .. c.drip, act(function() if c.drip > 0 then c.drip = c.drip - 1; c.blood = min(100, c.blood + 20); c.msg = L('Щёки порозовели.', 'The cheeks grew pink.'); moved(c) else V.err = L('Капельниц больше нет.', 'No drips left.') end end))
  V.btn(244, 536, 228, 60, L('Эфир · ', 'Ether · ') .. c.ether, act(function() if c.ether > 0 then c.ether = c.ether - 1; c.sleep = min(20, c.sleep + 5); c.blood = c.blood - 4; c.msg = L('Дыхание ровное, пульс тише.', 'Even breath, a fainter pulse.'); moved(c) else V.err = L('Эфир кончился.', 'The ether has run out.') end end))
  V.text(16, 604, L('Капельница: силы +20. Эфир: сон +5 ходов, силы -4.', 'Drip: strength +20. Ether: sleep +5 moves, strength -4.'), 448, 17)
end

-- ---------------------------------------------------------------- 2. a melody: it grows by a note each time
G.tune = { name = {'Мелодия','A melody'}, at = { 440, 67 } }
Rules.add('tune', G.tune.name,
  {'Повторить мелодию. Она растёт: сначала три ноты, потом те же и ещё одна.','Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
  {'Шарики с номерами стоят прямо над клавишами: 1 нажимают первой, 2 второй. Запомните и сыграйте. Можно подсмотреть ещё раз.','Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
  {'Четвёртая ошибка заканчивает концерт. Без ошибок и подсказок выйдет блестяще.','The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})
local NOTE = { {'До','Do'}, {'Ре','Re'}, {'Ми','Mi'}, {'Фа','Fa'}, {'Соль','Sol'} }
function G.tune.new(c, lv)
  c.q, c.n, c.last, c.bad, c.peek, c.put, c.look = {}, 3, ({ 5, 6, 7 })[lv], 0, 0, {}, 1
  local k = dice(5); for i = 1, c.last do c.q[i] = k; local s = dice(4) == 1 and 2 or 1; k = k + (dice(2) == 1 and s or -s); if k < 1 then k = 1 + s elseif k > 5 then k = 5 - s end end
end
local function piano()
  for e = -1, 1, 2 do local x = 240 + e * 222 -- candles
    Pen.shape({ x - 3, 128, x, 118, x + 3, 128, x, 133 }, 1, 1); Pen.solid(x - 3, 135, 6, 20); Pen.shape({ x - 9, 151, x + 9, 151, x + 5, 158, x - 5, 158 }, 3); Pen.path({ x, 158, x, 168, x - e * 6, 172 }) end
  for k = 0, 4 do local x = 54 + k * 93; Pen.path({ x, 136, x, 356 }) end
  Pen.box(22, 130, 436, 228); Pen.box(17, 126, 446, 237)
  Pen.lines(8, 120, 464, 6, 2); Pen.box(8, 116, 464, 11)
  Pen.lines(8, 364, 464, 12, 2); Pen.box(8, 363, 464, 14)
end
function G.tune.draw(c, y)
  V.text(16, y - 4, L('Нот: ', 'Notes: ') .. c.n .. L(' из ', ' of ') .. c.last .. L(' · ошибок ', ' · mistakes ') .. c.bad .. L(' из 4', ' of 4'), 400, 19)
  Pen.show('piano', 8, 114, 471, 380, piano)
  local o = V.oy; V.oy = 0
  local l = c.look and c.q or c.put; local n = c.look and c.n or #c.put
  local px, pz
  for k = 1, n do
    local x, z = 54 + (l[k] - 1) * 93, 152 + fl((k - 1) * 190 / max(1, c.n - 1))
    if px then local d = max(1, ((x - px) ^ 2 + (z - pz) ^ 2) ^ 0.5); local a, b = (x - px) / d, (z - pz) / d; for q = 18, d - 22, 9 do V.line(px + a * q, pz + b * q, px + a * (q + 4), pz + b * (q + 4)) end end
    for q = -15, 15 do local w = round((1 - (q / 16) ^ 2) ^ 0.5 * 16); V.ink(x - w, z + q, w * 2, 1) end
    for q = -11, 11 do local w = round((1 - (q / 12) ^ 2) ^ 0.5 * 12); V.cut(x - w, z + q, w * 2, 1) end
    V.bold(x - 15, z - 12, tostring(k), 30, 20, true)
    px, pz = x, z
  end
  V.oy = o
  y = 362
  for k = 1, 5 do local x = 8 + (k - 1) * 93
    V.box(x, y, 92, 178); V.box(x + 1, y + 1, 90, 176); if k > 1 and k ~= 4 then V.ink(x - 23, y, 45, 96) end
    V.bold(x, y + 140, T(NOTE[k]), 92, 21, true)
    if not c.look then V.hit(x, y, 92, 178, act(function()
      local i = #c.put + 1
      if c.q[i] ~= k then
        c.bad = c.bad + 1; c.put, c.look = {}, 1; c.note = L('Не та: после номера ', 'Wrong one: after number ') .. i - 1 .. L(' идёт ', ' comes ') .. T(NOTE[c.q[i]]) .. '.'
        if c.bad > 3 then finish(0, L('Публика захлопала раньше, чем вы закончили. Из вежливости.', 'The public clapped before you had finished. Out of politeness.')) end
        return
      end
      c.put[i] = k; c.note = nil
      if i == c.n then
        if c.n == c.last then local e = c.bad + c.peek; finish(e == 0 and 3 or e <= 2 and 2 or 1, e <= 2 and L('Последняя нота ещё висит под потолком, а в дверях уже стоят слушатели.', 'The last note still hangs under the ceiling and listeners stand in the doorway.') or L('Мелодия узнала себя не сразу. Но узнала.', 'The melody did not know itself at once. But it did.'))
        else c.n, c.put, c.look, c.note = c.n + 1, {}, 1, L('Верно! Теперь на ноту длиннее.', 'Right! Now one note longer.') end
      end
    end), L('клавиша ', 'key ') .. k) end
  end
  V.text(16, 546, c.note or c.look and L('Запомните порядок по номерам.', 'Remember the order by the numbers.') or L('Сыграно нот: ', 'Notes played: ') .. #c.put .. L(' из ', ' of ') .. c.n, 448, 19)
  if c.look then V.btn(8, 578, 464, 70, L('Запомнил, играю', 'I have it, I play'), act(function() c.look, c.note = nil, nil end))
  else V.btn(8, 578, 464, 70, L('Подсмотреть ещё раз', 'Look once more'), act(function() c.look, c.put, c.peek = 1, {}, c.peek + 1 end)) end
end

-- ---------------------------------------------------------------- 3. the seating: six people, each with a wish
G.quiz = { name = {'Рассадка','The seating'}, at = { 440, 67 } }
Rules.add('quiz', G.quiz.name,
  {'Рассадить шестерых так, чтобы исполнились все желания.','Seat six people so that every wish comes true.'},
  {'Нажмите на одного, потом на другого: они поменяются местами. Рядом значит сбоку, спереди или сзади, но не наискосок. Чёрная метка у желания: исполнено.','Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
  {'Как только все довольны, дело сделано. Чем меньше пересадок, тем лучше, а после одиннадцатой терпение кончится.','As soon as all are content the job is done. The fewer moves the better, and after the eleventh patience runs out.'})
local GUEST = { {'Пётр','Peter'}, {'Вера','Vera'}, {'Лука','Luke'}, {'Нина','Nina'}, {'Фома','Thomas'}, {'Ада','Ada'} }
local function beside(a, b) local x, y, u, v = (a - 1) % 3, fl((a - 1) / 3), (b - 1) % 3, fl((b - 1) / 3); return abs(x - u) + abs(y - v) == 1 end
local function place(at, p) for k = 1, 6 do if at[k] == p then return k end end end
local function granted(at, w)
  local s = place(at, w[1])
  if w[2] == 1 then return beside(s, place(at, w[3])) elseif w[2] == 2 then return not beside(s, place(at, w[3])) elseif w[2] == 3 then return s <= 3 elseif w[2] == 4 then return s > 3 elseif w[2] == 5 then return s % 3 == 1 else return s % 3 == 0 end
end
local function content(at, l) local n = 0; for _, w in ipairs(l) do if granted(at, w) then n = n + 1 end end; return n end
G.quiz.content = content
local function deal() local l, o = { 1, 2, 3, 4, 5, 6 }, {}; for k = 1, 6 do o[k] = table.remove(l, dice(#l)) end; return o end
function G.quiz.new(c, lv)
  local right, l = deal(), {}
  local who = deal()
  for k = 1, lv + 3 do local p = who[k]
    for _ = 1, 30 do
      local t = dice(6); if t > 2 and dice(2) == 1 then t = dice(2) end
      local w = { p, t, t <= 2 and (p + dice(5) - 1) % 6 + 1 or nil }
      local twin; for _, q in ipairs(l) do if q[2] <= 2 and q[3] == p and q[1] == w[3] then twin = true end end
      if not twin and granted(right, w) then l[#l + 1] = w; break end
    end
  end
  c.w, c.n, c.seed = l, 0, dice(900)
  for _ = 1, 60 do c.at = deal(); if content(c.at, l) <= #l - 3 then break end end
end
function G.quiz.swap(c, k)
  if not c.pick then c.pick = k; return end
  if c.pick == k then c.pick = nil; return end
  c.at[k], c.at[c.pick] = c.at[c.pick], c.at[k]; c.pick = nil; c.n = c.n + 1
  if content(c.at, c.w) == #c.w then finish(c.n <= 5 and 3 or c.n <= 9 and 2 or 1, L('Все сидят и улыбаются друг другу. На фотографии никто не отвернулся.', 'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))
  elseif c.n >= 11 then finish(0, L('Гости устали пересаживаться и ушли стоять в коридор. Там им хорошо.', 'The guests got tired of changing seats and went to stand in the corridor. They are happy there.')) end
end
function G.quiz.draw(c, y)
  V.text(16, y - 4, L('Окно', 'Window'), 90, 18); V.text(110, y - 4, L('Пересадок: ', 'Moves: ') .. c.n .. L(' из 11', ' of 11'), 220, 18, true); V.text(340, y - 4, L('Дверь', 'Door'), 88, 18, true)
  y = y + 28
  for k = 1, 6 do
    V.pause(3)
    local p = c.at[k]; local x, z = 8 + (k - 1) % 3 * 156, y + fl((k - 1) / 3) * 162
    local want, ok = false, true
    for _, w in ipairs(c.w) do if w[1] == p then want = true; if not granted(c.at, w) then ok = false end end end
    V.card(x, z, 152, 156); if c.pick == k then for q = 2, 5 do V.box(x + q, z + q, 152 - q * 2, 156 - q * 2) end end
    V.Face.coarse = true; V.Face.who(x + 30, z + 12, 0.951, { name = 'guest ' .. c.seed .. ' ' .. p, fem = p % 2 == 0, age = 20 + (c.seed + p * 37) % 50, craftId = 11 }, want and (ok and 1 or 2) or nil); V.Face.coarse = nil
    V.cut(x + 6, z + 124, 140, 26); V.bold(x + 6, z + 125, T(GUEST[p]), 140, 19, true)
    V.hit(x, z, 152, 156, act(function() G.quiz.swap(c, k) end), 'seat ' .. k)
  end
  y = y + 332
  local WISH = { {'рядом: ','next to: '}, {'не рядом: ','not next to: '}, {'в первом ряду','in the front row'}, {'во втором ряду','in the back row'}, {'у окна','by the window'}, {'у двери','by the door'} }
  for k, w in ipairs(c.w) do
    local z = y + (k - 1) * 27; V.box(18, z + 3, 16, 16); if granted(c.at, w) then V.ink(20, z + 5, 12, 12) end
    V.text(44, z, T(GUEST[w[1]]) .. ': ' .. T(WISH[w[2]]) .. (w[3] and T(GUEST[w[3]]) or ''), 420, 19)
  end
  y = y + #c.w * 27 + 8
  V.btn(8, max(y, 600), 464, 54, L('Пусть сидят так', 'Let them sit like this'), act(function() local left = #c.w - content(c.at, c.w); finish(left == 1 and 1 or 0, left == 1 and L('Один гость весь вечер вздыхал. Остальные были довольны.', 'One guest sighed all evening. The rest were content.') or L('Через полчаса все пересели сами, громко.', 'In half an hour they all changed seats by themselves, loudly.')) end))
end

-- ---------------------------------------------------------------- 4. a lock: lift every pin up to the line
G.lock = { name = {'Замок','A lock'}, at = { 440, 67 } }
Rules.add('lock', G.lock.name,
  {'Поднять каждый штифт ровно до черты. Встанет на место, и он щёлкнет и почернеет.','Lift every pin exactly to the line. Once in place it clicks and turns black.'},
  {'Выберите штифт и толкайте его на 1, 2 или 3. Слово под штифтом говорит, сколько осталось: «туго» 1 или 2, «упруго» 3 или 4, «легко» 5 и больше. Перестараетесь, и штифт упадёт вниз.','Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
  {'Ходы кончатся раньше, чем встанут все штифты: вас услышат. Быстрее откроете, чище сделаете.','If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})
function G.lock.new(c, lv)
  local n = 2 + lv; c.a, c.s, c.on = {}, {}, 1
  for k = 1, n do c.a[k] = 3 + dice(6); c.s[k] = 0 end
  c.left = n * 3 + 4 - lv + (O.s(3) >= 7 and 1 or 0) + (O.has('pick') and 2 or 0)
end
function G.lock.push(c, n)
  local k = c.on
  if c.s[k] == c.a[k] then V.err = L('Этот штифт уже на месте. Выберите другой.', 'This pin is set. Choose another.'); return end
  c.s[k] = c.s[k] + n; c.left = c.left - 1
  local done = true
  if c.s[k] > c.a[k] then c.s[k] = 0; c.left = c.left - 1; c.msg = L('Слишком сильно: штифт упал, и это было слышно.', 'Too hard: the pin fell and it was heard.')
  elseif c.s[k] == c.a[k] then c.msg = L('Щёлк! Штифт на месте.', 'Click! The pin is set.') else c.msg = nil end
  for q = 1, #c.a do if c.s[q] ~= c.a[q] then done = false end end
  if done then finish(c.left >= 3 and 3 or c.left >= 1 and 2 or 1, L('Щелчок, тихий и вежливый. Открыто.', 'A click, quiet and polite. It is open.')); return end
  if c.left <= 0 then finish(0, L('За дверью зажгли свет. Отмычка осталась в замке, вы в переулке.', 'A light came on behind the door. The pick stayed in the lock, you in the lane.')); return end
  if c.s[k] == c.a[k] then for q = 1, #c.a do if c.s[q] ~= c.a[q] then c.on = q; break end end end
end
function G.lock.word(c, k) local d = c.a[k] - c.s[k]; return d == 0 and L('стоит','set') or d <= 2 and L('туго','tight') or d <= 4 and L('упруго','springy') or L('легко','easy') end
local function brass(n)
  local w = fl(400 / n)
  for k = 1, n do local x = 40 + (k - 0.5) * w; Pen.box(x - 21, 138, 42, 226) end
  for e = -1, 1, 2 do Pen.ball(240 + e * 208, 134, 6, 2); Pen.ball(240 + e * 208, 366, 6, 2) end
  -- the pick below, with a hook
  Pen.shape({ 60, 388, 300, 384, 312, 376, 320, 384, 316, 392, 60, 396 }, 2); Pen.shape({ 320, 380, 440, 376, 462, 384, 462, 396, 440, 402, 320, 398 }, 4, 1)
  Pen.slope(20, 122, 440, 252, 7); Pen.box(20, 122, 440, 252); Pen.box(14, 116, 452, 264)
end
function G.lock.draw(c, y)
  local n = #c.a; local w = fl(400 / n)
  V.text(16, y - 4, L('Ходов осталось: ', 'Moves left: ') .. c.left, 400, 20)
  Pen.show('lock' .. n, 8, 114, 471, 404, function() brass(n) end)
  local o = V.oy; V.oy = 0
  for k = 1, n do
    local x = 40 + fl((k - 0.5) * w); local ok = c.s[k] == c.a[k]
    -- two halves of a pin meet at the line when it is set; before that the cut is hidden
    local low = 346 - fl(c.s[k] * 110 / (ok and c.a[k] or max(c.a[k] + 1, 10)))
    local top = low - 46
    local p, flip = {}, false
    for q = 0, 7 do local z = 142 + (top - 144) * q / 7; p[#p + 1] = x + (flip and 13 or -13); p[#p + 1] = round(z); flip = not flip end; V.g:polyline(p)
    if ok then V.ink(x - 15, top, 30, 360 - top); V.cut(x - 15, 234, 30, 2)
    else V.cut(x - 15, top, 30, 360 - top); for q = 0, 1 do V.box(x - 15 + q, top + q, 30 - q * 2, 360 - top - q * 2) end; for q = top + 8, 352, 8 do V.line(x + 2, q, x + 12, q) end end
    if c.on == k and not ok then V.g:polyline({ x - 8, 372, x, 364, x + 8, 372, x - 8, 372 }); V.ink(x - 2, 370, 4, 12) end
    V.hit(x - 34, 110, 68, 262, act(function() c.on = k end), 'pin ' .. k)
  end
  for q = 0, 1 do for x = 24, 452, 12 do V.line(x, 234 + q, x + 7, 234 + q) end end
  V.oy = o
  for k = 1, n do local x = 40 + fl((k - 0.5) * w); if c.on == k then V.box(x - 40, 394, 80, 30) end; V.bold(x - 42, 398, G.lock.word(c, k), 84, 18, true) end
  V.wrap(c.msg or (O.has('eye') or O.s(6) >= 7) and c.a[c.on] > c.s[c.on] and L('Пальцы подсказывают: осталось ', 'Your fingers tell you: left to go ') .. (c.a[c.on] - c.s[c.on]) .. '.' or L('Черта на рисунке: сюда надо поднять штифт.', 'The dashed line: lift the pin up to it.'), 434, 444, 22, 2)
  for k, t in ipairs({ {'Чуть · 1','Gently · 1'}, {'Ровно · 2','Evenly · 2'}, {'Сильно · 3','Hard · 3'} }) do V.btn(8 + (k - 1) * 156, 486, 152, 76, T(t), act(function() G.lock.push(c, k) end)) end
  V.btn(8, 572, 464, 56, L('Бросить', 'Give up'), act(function() c.quit = 1; finish(0, L('Замок остался при своём мнении.', 'The lock kept its opinion.')) end))
end

-- ---------------------------------------------------------------- 5. a safe: listen round the dial, then decide how much to carry away
G.safe = { name = {'Сейф','A safe'}, at = { 440, 67 } }
Rules.add('safe', G.safe.name,
  {'Быстро найти три числа на диске и успеть вынести побольше мешков.','Find three numbers on the dial quickly and carry out as many bags as you can.'},
  {'Нажимайте на деления и слушайте. Рядом с делением остаётся метка: три дуги значит верное число совсем рядом, две близко, одна далековато, точка значит тишина. Сколько попыток осталось, столько мешков успеете взять: мешок тоже стоит хода.','Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. Every try you have left is a bag you can still take: a bag costs a move too.'},
  {'Ходы общие на диск и на мешки. Кончились до того, как открыли: сторож застанет вас у сейфа.','The moves are shared by the dial and the bags. If they run out before it opens, the watchman finds you at the safe.'})
local RIM, BAGS = 16, 6
function G.safe.new(c, lv) c.left, c.i, c.t, c.bags = 16 - lv + (O.has('pick') and 2 or 0), 1, {}, 0; c.a = dice(RIM) end
local function away(a, b) local d = abs(a - b); return min(d, RIM - d) end
G.safe.away = away
function G.safe.listen(c, k)
  if c.t[k] then return end
  local d = away(k, c.a); c.left = c.left - 1
  if d == 0 then
    c.i = c.i + 1; c.t = {}; c.msg = c.i <= 3 and L('Щёлк! Диск пошёл в другую сторону. Ищите следующее число.', 'Click! The dial turns the other way. Find the next number.')
    if c.i > 3 then c.open = 1; c.left = max(1, c.left); c.msg = L('Дверь открылась. Успевайте, пока сторож далеко.', 'The door opened. Be quick while the watchman is far.') else c.a = (c.a + 2 + dice(RIM - 5)) % RIM + 1 end
    if c.i <= 3 and c.left <= 0 then c.msg = nil; finish(0, L('Щелчок услышали: сторож вышел раньше, чем нашлось последнее число.', 'The click was heard: the watchman came out before the last number was found.')) end -- the last try may find a number, not the door
    return
  end
  c.t[k] = d == 1 and 3 or d <= 3 and 2 or d <= 5 and 1 or 4
  c.msg = ({ L('Глухо, далековато.', 'Dull, rather far.'), L('Отчётливо. Где-то близко.', 'Clear. Somewhere near.'), L('Звенит! Совсем рядом.', 'It rings! Right beside.'), L('Тишина.', 'Silence.') })[c.t[k]]
  if c.left <= 0 then c.msg = nil; finish(0, L('Сторож вышел проверить, кто так терпеливо крутит диск.', 'The watchman came to see who turns the dial so patiently.')) end
end
function G.safe.take(c)
  c.bags = c.bags + 1; c.left = c.left - 1; c.msg = nil
  if c.bags >= BAGS or c.left <= 0 then finish(c.bags >= 4 and 3 or c.bags >= 2 and 2 or 1, c.bags >= BAGS and L('Вынесли всё, даже табличку «Касса закрыта».', 'You carried out everything, even the sign "Till closed".') or L('Сторож уже звенел ключами, когда последний мешок ушёл в окно.', 'The watchman was jingling his keys as the last bag went out of the window.')) end
end
local function vault(open)
  local x, y = 240, 294
  if open then
    for k = 6 - open, 5 do local a, b = 176 + k % 3 * 62, 372 - fl(k / 3) * 66; Pen.path({ a - 8, b - 14, a + 8, b - 14 }); Pen.shape({ a - 22, b + 20, a - 26, b, a - 14, b - 20, a - 8, b - 28, a + 8, b - 28, a + 14, b - 20, a + 26, b, a + 22, b + 20 }, k % 2 == 0 and 3 or 2, 1) end
    Pen.lines(128, 396, 220, 24, 3); Pen.box(124, 150, 228, 272)
    Pen.ball(420, 284, 10, 1, 26); Pen.shape({ 360, 128, 452, 150, 452, 424, 360, 444 }, 4); Pen.box(112, 138, 252, 296)
  else
    Pen.ball(x, y, 12, 1); for k = 0, 3 do local a = k * pi / 2 + 0.4; Pen.limb(x, y, 5, x + cos(a) * 46, y + sin(a) * 46, 4, 2); end
    Pen.ball(x, y, 56, 3); Pen.ball(x, y, 62, 2)
    for k = 1, RIM do local a = (k - 1) / RIM * 2 * pi - pi / 2; Pen.path({ x + cos(a) * 64, y + sin(a) * 64, x + cos(a) * 76, y + sin(a) * 76 }) end
    Pen.ball(x, y, 80, 2); Pen.ball(x, y, 148, 2)
    for k = 0, 3 do Pen.ball(k % 2 == 0 and 60 or 420, k < 2 and 142 or 446, 8, 3) end
  end
  if not open then Pen.slope(36, 124, 408, 340, 9) end
  Pen.box(36, 124, 408, 340); Pen.box(28, 116, 424, 354)
end
function G.safe.draw(c, y)
  local o = V.oy
  if c.open then
    V.bold(16, y - 4, L('Вынесли мешков: ', 'Bags taken: ') .. c.bags .. L(' из ', ' of ') .. BAGS, 400, 20)
    Pen.show('vault' .. c.bags, 8, 114, 471, 472, function() vault(BAGS - c.bags) end)
    V.wrap(c.msg or L('До обхода сторожа ходов: ', 'Moves until the watchman comes: ') .. c.left .. '.', 462, 444, 24, 2)
    V.btn(8, 516, 464, 70, L('Взять мешок · ходов осталось ', 'Take a bag · moves left ') .. c.left, act(G.safe.take))
    V.btn(8, 594, 464, 60, L('Хватит, уходим', 'Enough, we leave'), act(function() finish(c.bags >= 4 and 3 or c.bags >= 2 and 2 or c.bags == 1 and 1 or 0, c.bags > 0 and L('Дверь закрыли за собой. Утром кассир долго искал, что не так.', 'You closed the door behind you. In the morning the cashier long wondered what was wrong.') or L('Открыли, посмотрели и закрыли. Экскурсия.', 'Opened, looked and closed. An excursion.')) end))
    return
  end
  V.text(16, y - 4, L('Число ', 'Number ') .. c.i .. L(' из 3 · попыток ', ' of 3 · tries ') .. c.left, 400, 20)
  Pen.show('safe', 8, 114, 471, 472, function() vault() end)
  V.oy = 0
  for k = 1, RIM do
    local a = (k - 1) / RIM * 2 * pi - pi / 2; local x, z = round(240 + cos(a) * 114), round(294 + sin(a) * 114)
    local t = c.t[k]
    if t then
      V.cut(x - 17, z - 15, 34, 30)
      if t == 4 then V.ink(x - 3, z - 3, 6, 6) else for q = 1, t do for e = 0, 1 do local p = {}; for r = -3, 3 do p[#p + 1] = round(x - 12 + cos(r * 0.3) * (q * 8 + e)); p[#p + 1] = round(z + sin(r * 0.3) * (q * 8 + e)) end; V.g:polyline(p) end end; V.ink(x - 14, z - 2, 4, 4) end
    else V.text(x - 18, z - 10, tostring(k * 5), 36, 18, true) end
    V.hit(x - 21, z - 21, 42, 42, act(function() G.safe.listen(c, k) end), 'mark ' .. k)
  end
  V.oy = o
  V.wrap(c.msg or L('Приложите ухо и крутите: нажмите на любое деление.', 'Put your ear to it and turn: tap any mark.'), 462, 444, 24, 2)
  V.btn(8, 594, 464, 60, L('Уйти, пока тихо', 'Leave while it is quiet'), act(function() c.quit = 1; finish(0, L('Сейф остался при деньгах.', 'The safe kept the money.')) end))
end

-- ---------------------------------------------------------------- 6. a shop seen from above: an owner who may turn round, four things to take
G.shelf = { name = {'Лавка','The shop'}, at = { 440, 67 } }
Rules.add('shelf', G.shelf.name,
  {'Взять с прилавков что подороже и выйти в дверь. Вы в чёрном, у двери.','Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
  {'Нажимайте на соседнюю клетку. Один ваш шаг, один шаг хозяина. Заштрихованы клетки, которые он видит, стеллажи закрывают обзор. Над полем написано, что он сделает следующим: пойдёт, постоит или обернётся. Монета отвлечёт его на три хода.','Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
  {'Замечены второй раз: выход через участок. Через 32 хода лавка закрывается, и всё придётся вернуть. Чем дороже добыча, тем лучше.','Seen a second time: you leave through the police station. After 32 moves the shop closes and it all goes back. The dearer the loot, the better.'})
local MAPS = { { '......', '.##.#.', '......', '.#.##.', '......', '..D...' }, { '......', '.#.##.', '......', '.##.#.', '......', '...D..' } }
local THING = { { {'сыр','cheese'}, 1 }, { {'банка кофе','a tin of coffee'}, 2 }, { {'часы','a clock'}, 3 }, { {'шкатулка','a casket'}, 5 } }
local function wall(c, x, y) local r = MAPS[c.m][y]; return not r or x < 1 or x > 6 or r:sub(x, x) == '#' or y == 6 and r:sub(x, x) ~= 'D' end
local function walk(i) i = (i - 1) % 18 + 1; if i <= 5 then return i, 1 elseif i <= 9 then return 6, i - 5 elseif i <= 14 then return 6 - (i - 10), 5 else return 1, 5 - (i - 15) end end
local function sees(c)
  local x, y = walk(c.o); local u, v = walk(c.o + c.d); local dx, dy = u - x, v - y; local out = {}
  if c.blind == 0 then for k = 1, 3 + c.seen do local a, b = x + dx * k, y + dy * k; if wall(c, a, b) or b > 5 then break end; out[a * 10 + b] = true end end
  return out, x, y, dx, dy
end
local function stroll(c)
  if c.blind > 0 then c.blind = c.blind - 1 elseif c.nx == 1 then c.o = (c.o + c.d - 1) % 18 + 1 elseif c.nx == 3 then c.d = -c.d end
  local r = dice(100); c.nx = r <= 6 + c.lv * 4 and 3 or r <= 16 + c.lv * 6 and 2 or 1
end
G.shelf.sees, G.shelf.wall, G.shelf.THING = sees, wall, THING
function G.shelf.new(c, lv)
  c.lv, c.m, c.o, c.d, c.nx, c.blind, c.g, c.bag, c.sum, c.seen, c.coin, c.n = lv, dice(2), 5 + dice(3), 1, 1, 0, {}, 0, 0, 0, 2 + (O.has('soft') and 1 or 0), 0
  c.x, c.y = MAPS[c.m][6]:find('D'), 6
  local near, far = { 13, 33, 43, 63, 23, 53 }, { 11, 61, 31, 41, 21, 51 }
  for k = 1, 2 do c.g[table.remove(near, dice(#near))] = k end
  for k = 3, 4 do c.g[table.remove(far, dice(#far))] = k end
end
local SHUT = 32 -- the shop closes: patience alone does not win
local function spotted(c)
  if c.n >= SHUT and not c.stars then V.err = nil; finish(0, L('«Закрываемся!» Хозяин встал у двери, и мимо него с полными карманами не пройти. Пришлось всё вернуть.', '"Closing time!" The owner stood at the door, and nobody passes him with full pockets. You put it all back.')); return end
  local v, x, y = sees(c)
  if c.y == 6 or not (v[c.x * 10 + c.y] or x == c.x and y == c.y) then return end
  if O.hit(clamp(6 + (O.s(3) - 5) * 4 + (O.has('soft') and 12 or 0), 0, 40)) then V.err = L('Он смотрел прямо на вас и думал о налогах.', 'He looked straight at you and thought of taxes.'); return end
  c.seen = c.seen + 1; V.err = L('«Что-то ищете?» Вы рассматриваете мыло.', '"Looking for something?" You study the soap.')
  if c.seen >= 2 then V.err = nil; finish(0, L('«А теперь вывернем карманы». Лавка закрылась на переучёт, вы внутри.', '"And now the pockets, please." The shop closed for stock-taking with you inside.')) end
end
function G.shelf.go(c, a, b)
  if abs(a - c.x) + abs(b - c.y) ~= 1 or wall(c, a, b) then return end
  local _, ox, oy = sees(c)
  if ox == a and oy == b then V.err = L('Там стоит хозяин. Лучше не толкаться.', 'The owner stands there. Better not push.'); return end
  c.x, c.y, c.n = a, b, c.n + 1
  local key = a * 10 + b; local k = c.g[key]
  if k then c.g[key] = nil; c.bag = c.bag + 1; c.sum = c.sum + THING[k][2]; V.err = L('В кармане теперь: ', 'In your pocket now: ') .. T(THING[k][1]) .. '.' end
  if b == 6 and c.bag > 0 then V.err = nil; finish(c.sum >= 9 and c.seen == 0 and 3 or c.sum >= 5 and 2 or 1, L('Колокольчик на двери звякнул, вы придержали дверь даме. Вышли.', 'The bell on the door rang, you held the door for a lady. Out.')); return end
  stroll(c); spotted(c)
end
-- the parts of a room seen from above; cells are counted from 1
local function thing(k, u, v)
  local x, y = Iso.P(u, v, 13)
  if k == 1 then Pen.ball(x - 2, y - 4, 1.4); Pen.ball(x + 5, y - 3, 1.2); Pen.shape({ x - 11, y, x + 10, y, x + 10, y - 8, x - 11, y - 1 }, 2)
  elseif k == 2 then Pen.lines(x - 6, y - 11, 12, 5, 2); Pen.box(x - 7, y - 16, 14, 16); Pen.solid(x - 8, y - 18, 16, 2)
  elseif k == 3 then Pen.path({ x, y - 11, x, y - 16, x, y - 11, x + 4, y - 10 }); Pen.ball(x, y - 11, 7, 2); Pen.shape({ x - 11, y, x - 10, y - 14, x, y - 23, x + 10, y - 14, x + 11, y }, 1)
  else Pen.ball(x, y - 6, 2); Pen.shape({ x - 12, y - 9, x - 9, y - 16, x + 9, y - 16, x + 12, y - 9 }, 4); Pen.box(x - 12, y - 9, 24, 9) end
  Iso.flat(u - 0.27, v - 0.27, u + 0.27, v + 0.27, 13, 0); Iso.walls(u - 0.27, v - 0.27, u + 0.27, v + 0.27, 0, 13, { dark = 3 })
end
local function shade(u, v) -- a floor square under somebody's eyes
  for k = 1, 5 do local t = k / 6; Iso.line({ u + t, v + 0.08, 0, u + t, v + 0.92, 0 }) end
end
function Pen.board(w, h, back) -- the floor and two walls behind it
  for k = 0, w do Iso.line({ k, 0, 0, k, h, 0 }) end; for k = 0, h do Iso.line({ 0, k, 0, w, k, 0 }) end
  local a, b = { Iso.P(0, 0, 0) }, { Iso.P(w, 0, 0) }; local e = { Iso.P(0, h, 0) }
  Pen.path({ e[1], e[2], e[1], e[2] - back, a[1], a[2] - back, b[1], b[2] - back, b[1], b[2] }); Pen.path({ a[1], a[2], a[1], a[2] - back })
  Iso.hatch(a[1], a[2] - back, b[1], b[2] - back, b[1], b[2] - back + 6, a[1], a[2] - back + 6, 5)
end
function G.shelf.draw(c, y)
  local see, ox, oy, dx, dy = sees(c)
  V.text(16, y - 4, L('В кармане вещей: ', 'Things in pocket: ') .. c.bag .. L(' · замечены ', ' · seen ') .. c.seen .. L(' из 2', ' of 2'), 410, 18)
  V.bold(16, y + 20, c.blind > 0 and L('Хозяин ищет монету, ходов: ', 'The owner looks for the coin, moves: ') .. c.blind or L('Хозяин сейчас ', 'The owner will ') .. ({ L('пойдёт дальше.', 'walk on.'), L('постоит на месте.', 'stand still.'), L('обернётся!', 'turn round!') })[c.nx], 410, 19)
  local key = 'shop' .. c.m .. c.x .. c.y .. ':' .. c.o .. c.d .. c.blind .. c.seen; for k in pairs(c.g) do key = key .. ',' .. k end
  -- the order of the things is always the same, whatever pairs() says
  Pen.show('shop' .. c.n .. ':' .. #key .. key:sub(1, 22), 4, 134, 475, 492, function()
    local front = {}
    for b = 1, 6 do for a = 1, 6 do local ch = MAPS[c.m][b]:sub(a, a)
      local id = a * 10 + b
      if a == c.x and b == c.y then front[#front + 1] = { a + b + 0.2, 1, a, b } end
      if a == ox and b == oy then front[#front + 1] = { a + b + 0.1, 2, a, b } end
      if b < 6 and ch == '#' then front[#front + 1] = { a + b, 3, a, b } elseif c.g[id] then front[#front + 1] = { a + b, 4, a, b, c.g[id] } end
    end end
    table.sort(front, function(p, q) if p[1] ~= q[1] then return p[1] > q[1] end; return p[3] > q[3] end)
    for _, t in ipairs(front) do
      local u, v = t[3] - 0.5, t[4] - 0.5; local x, g = Iso.P(u, v, 0)
      if t[2] == 1 then Pen.man(x, g + 5, 50, { coat = 1, hat = 'cap' })
      elseif t[2] == 2 then Pen.man(x, g + 5, 54, { coat = 2, legs = 1, belt = true, face = (dx - dy) < 0 and -1 or 1, back = dx + dy < 0, arms = { 22, 60, -14, 46 } })
      elseif t[2] == 3 then
        for q = 0, 2 do Iso.round(u - 0.28 + q * 0.28, v - 0.1 + q % 2 * 0.2, 5, q % 2 == 0 and 4 or 3, 34, 44 + q % 2 * 5) end
        Iso.flat(u - 0.44, v - 0.4, u + 0.44, v + 0.4, 34, 0)
        for q = 1, 2 do Iso.line({ u - 0.44, v + 0.4, q * 11, u + 0.44, v + 0.4, q * 11 }); for e = 0, 4 do local a, b = Iso.P(u - 0.36 + e * 0.18, v + 0.4, q * 11); Pen.box(a - 2, b - 6 - e % 2 * 2, 4, 5 + e % 2 * 2) end end
        Iso.walls(u - 0.44, v - 0.4, u + 0.44, v + 0.4, 0, 34, { dark = 3 })
      else thing(t[5], u, v) end
    end
    for k in pairs(see) do shade(fl(k / 10) - 1, k % 10 - 1) end
    -- the doorstep: a mat
    local d = MAPS[c.m][6]:find('D'); Iso.line({ d - 0.85, 5.15, 0, d - 0.15, 5.15, 0, d - 0.15, 5.85, 0, d - 0.85, 5.85, 0, d - 0.85, 5.15, 0 }); for q = 1, 4 do Iso.line({ d - 0.85 + q * 0.14, 5.2, 0, d - 0.85 + q * 0.14, 5.8, 0 }) end
    Iso.line({ d - 1, 5, 0, d - 1, 6, 0, d, 6, 0, d, 5, 0 })
    -- shelves on the walls, a window
    for q = 0, 2 do local a, b = Iso.P(1 + q * 1.8, 0, 26); local e, f = Iso.P(2.2 + q * 1.8, 0, 26); for r = 0, 4 do local s, z = a + (e - a) * (r + 0.5) / 5, b + (f - b) * (r + 0.5) / 5; Pen.box(s - 3, z - 9 - r % 2 * 3, 6, 9 + r % 2 * 3) end; Pen.path({ a, b, e, f }); Pen.path({ a, b + 2, e, f + 2 }) end
    for q = 0, 1 do local a, b = Iso.P(0, 1 + q * 2.2, 20); local e, f = Iso.P(0, 2.3 + q * 2.2, 20); Pen.path({ a, b, e, f, e, f - 30, a, b - 30, a, b, (a + e) / 2, (b + f) / 2, (a + e) / 2, (b + f) / 2 - 30 }); Pen.path({ a, b - 15, e, f - 15 }) end
    Pen.board(6, 5, 62)
  end, { 38, 23, 240, 206 })
  local o = V.oy; V.oy = 0
  for k = 1, 4 do local a, b = c.x + ({ 1, -1, 0, 0 })[k], c.y + ({ 0, 0, 1, -1 })[k]
    if not wall(c, a, b) then local x, z = 240 + (a - b) * 38, 206 + (a + b - 1) * 23; V.hit(x - 37, z - 22, 74, 44, function(p, q)
      if p then local s, t = (p - 240) / 38, (q - 206) / 23; local e, f = fl((s + t) / 2) + 1, fl((t - s) / 2) + 1; if abs(e - c.x) + abs(f - c.y) == 1 and not wall(c, e, f) then a, b = e, f end end
      act(function() G.shelf.go(c, a, b) end)()
    end, a .. ':' .. b); if not (a == ox and b == oy) then V.g:polyline({ x - 30, z, x, z - 18, x + 30, z, x, z + 18, x - 30, z }) end end
  end
  V.oy = o
  V.text(16, 480, L('Ромбами показано, куда можно шагнуть. До закрытия ходов: ', 'Diamonds show where you may step. Moves until closing: ') .. max(0, SHUT - c.n), 448, 17)
  V.btn(8, 506, 228, 62, L('Ждать', 'Wait'), act(function() c.n = c.n + 1; stroll(c); spotted(c) end))
  V.btn(244, 506, 228, 62, L('Бросить монету · ', 'Toss a coin · ') .. c.coin, act(function() if c.coin > 0 then c.coin, c.blind, c.n = c.coin - 1, 3, c.n + 1; V.err = L('Монета покатилась под прилавок. Хозяин пошёл её слушать.', 'The coin rolled under a counter. The owner went to listen to it.') else V.err = L('Монет больше нет.', 'No coins left.') end end))
  V.btn(8, 576, 464, 56, L('Вернуть всё и уйти', 'Put it all back and leave'), act(function() c.quit = 1; finish(0, L('Вы вернули всё на полки и купили спички.', 'You put everything back and bought matches.')) end))
end

-- ---------------------------------------------------------------- 7. the till: the buyer, the counter and real coins
Rules.add('till', G.till.name,
  {'Дать сдачу точно, трём покупателям подряд.','Give exact change to three buyers in a row.'},
  {'Сверху цена и сколько дали. Нажимайте на монеты и бумажки, они лягут на прилавок. Чем меньше монет, тем лучше.','Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},
  {'Ошибка в сдаче портит дело, две ошибки губят.','One wrong change spoils the job, two ruin it.'})
G.till.at = { 440, 67 }
local FACE = { {'1','1'}, {'5','5'}, {'10','10'}, {'25','25'}, {'50','50'}, {'$1','$1'}, {'$2','$2'} }
local function coin(x, y, k, r)
  local o = V.oy
  if k >= 6 then local w, h = round(r * 1.5), round(r * 0.85); V.cut(x - w, y - h, w * 2, h * 2); V.box(x - w, y - h, w * 2, h * 2); V.box(x - w + 4, y - h + 4, w * 2 - 8, h * 2 - 8)
    if r > 16 then for e = -1, 1, 2 do for q = 0, 5 do V.line(x + e * (w - 8) - 3, y - h + 10 + q * 4, x + e * (w - 8) + 3, y - h + 8 + q * 4) end end end
    V.bold(x - w, y - (r > 16 and 13 or 9), FACE[k][1], w * 2, r > 16 and 22 or 15, true); return end
  for q = 0, 1 do local p = {}; for a = 0, 20 do p[#p + 1] = round(x + cos(a * 0.31416) * (r - q)); p[#p + 1] = round(y + sin(a * 0.31416) * (r - q) + o) end; V.g:polyline(p) end
  if r > 16 then
    local p = {}; for a = 0, 35 do local e = a * pi / 18 * 1; local s = a % 2 == 0 and r - 4 or r - 1; p[#p + 1] = round(x + cos(e) * s); p[#p + 1] = round(y + sin(e) * s + o) end; V.g:polyline(p)
  end
  V.bold(x - r, y - (r > 16 and 12 or 8), FACE[k][1], r * 2, r > 16 and 21 or 15, true)
end
local function counter()
  for k = 0, 3 do for q = 0, 2 do Pen.box(384 + k * 17, 168 + q * 13, 11, 8) end end -- the cash register
  Pen.box(388, 132, 60, 18); Pen.box(380, 126, 76, 28); Pen.shape({ 374, 220, 380, 158, 456, 158, 464, 220 }, 2); Pen.lines(364, 222, 104, 12, 3); Pen.box(364, 220, 104, 16)
  Pen.shape({ 182, 236, 190, 222, 226, 218, 234, 236 }, 3); Pen.path({ 196, 221, 200, 208, 216, 206, 220, 219 })
  Pen.lines(8, 238, 464, 10, 2); Pen.box(8, 236, 464, 13)
  for k = 0, 5 do Pen.box(16 + k * 76, 340, 68, 14) end; Pen.box(8, 334, 464, 26)
end
function G.till.draw(c, y)
  local COIN = { 1, 5, 10, 25, 50, 100, 200 }
  local function money(n) return '$' .. n // 100 .. '.' .. (n % 100 < 10 and '0' or '') .. n % 100 end
  local q = c.q[c.i]; local sum, n = 0, #c.put
  for _, k in ipairs(c.put) do sum = sum + COIN[k] end
  Pen.show('till', 8, 92, 471, 362, counter)
  local o = V.oy; V.oy = 0
  V.Face.who(22, 112, 1.1, { name = 'buyer' .. q[3], fem = q[3] == 1 or q[3] == 5, age = ({ 45, 12, 33, 74, 38 })[q[3]], craftId = 9 }, c.bad > 0 and 2 or nil)
  V.text(146, 100, T(H.BUYER[q[3]]), 224, 17)
  V.text(146, 130, L('Цена ', 'Price ') .. money(q[1]), 220, 21); V.text(146, 158, L('Дали ', 'Given ') .. money(q[2]), 220, 21)
  V.text(16, 254, L('На прилавке ', 'On the counter ') .. money(sum), 330, 19)
  for k, i in ipairs(c.put) do coin(30 + (k - 1) % 14 * 32, 304, i, i >= 6 and 11 or 10 + i) end
  V.oy = o
  y = 352
  for k = 1, 7 do local x, z = 8 + (k - 1) % 4 * 117, y + fl((k - 1) / 4) * 88; coin(x + 56, z + 40, k, k >= 6 and 34 or 25 + k * 3); V.hit(x, z, 112, 82, act(function() if #c.put < 14 then c.put[#c.put + 1] = k end end), FACE[k][1] .. (k < 6 and L(' ц', 'c') or '')) end
  V.btn(359, y + 92, 113, 74, L('Убрать', 'Undo'), act(function() c.put[#c.put] = nil end))
  V.btn(8, y + 182, 464, 66, L('Отдать сдачу', 'Give the change'), act(function() H.change(c, sum, n) end))
  if c.note then V.text(16, y + 252, c.note, 448, 17, true) else V.text(16, y + 252, L('Покупатель ', 'Buyer ') .. c.i .. L(' из 3', ' of 3'), 448, 17, true) end
end

-- ---------------------------------------------------------------- 8. a board drawn as a piece of the map
local function ground(x, y, s, k, r) -- what stands in a square: 1 wood, 2 pond, 3 houses, 4 hill, 5 corn, 6 bushes
  local m = s / 2; local cx, g = x + m, y + s - 10
  if k == 1 then for q = 0, 4 do Pen.tree(round(cx + ({ -18, 14, -2, -26, 26 })[q + 1] * s / 84), round(g - ({ 0, 3, 14, 22, 26 })[q + 1] * s / 84), round((34 + (r + q) % 3 * 4) * s / 84), (r + q) % 3 > 0) end
  elseif k == 2 then Pen.tree(round(x + s * 0.82), round(y + s * 0.62), round(s * 0.3)); Pen.water(cx, y + m + 4, s * 0.38, s * 0.24)
  elseif k == 3 then Pen.house(cx - s * 0.06, g, s * 0.42); if r % 2 == 0 then Pen.tree(round(x + s * 0.86), round(g), round(s * 0.34)) end; if s > 70 then Pen.house(cx + s * 0.08, g - s * 0.36, s * 0.3) end
  elseif k == 4 then Pen.hill(cx - 8, g, s * 0.34, s * 0.3); Pen.hill(cx + s * 0.14, g - s * 0.22, s * 0.28, s * 0.26)
  elseif k == 5 then for q = 0, 5 do Pen.wheat(x + s * (0.22 + q % 3 * 0.28), y + s * (0.46 + fl(q / 3) * 0.42)) end
  else for q = 0, 2 do local a, b = x + s * (0.25 + q * 0.24), y + s * (0.4 + (q + r) % 3 * 0.2); Pen.path({ a - 6, b, a - 3, b - 7, a, b, a + 3, b - 8, a + 6, b }) end end
end
Rules.add('seek', G.seek.name,
  {'Найти то, за чем вас послали. Оно лежит в одной из клеток.','Find what you were sent for. It lies in one of the squares.'},
  {'Нажмите на клетку, и появится табличка с числом: сколько шагов до находки, считая вверх, вниз и вбок, но не наискосок. Табличка 1 значит: ищите в соседней клетке. Дальше трёх шагов табличка пишет только «4+», поэтому от углов толку мало.','Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A board with 1 means the next square. Beyond three steps a board only says "4+", so the corners tell little.'},
  {'Пробы кончатся: найдёт кто-то другой. Чем меньше проб, тем лучше.','When the tries run out somebody else will find it. The fewer tries, the better.'})
G.seek.at = { 440, 67 }
function G.seek.draw(c, y)
  local s = fl(460 / c.w); local x0, top = 240 - fl(s * c.w / 2), 118
  local town = c.gig == nil and Jobs.current and (Jobs.current.roleId == 61 or Jobs.current.roleId == 62 or Jobs.current.roleId == 63)
  c.seed = c.seed or c.x * 7 + c.y * 3 + dice(50)
  V.text(16, y - 4, L('Проб осталось: ', 'Tries left: ') .. c.left, 410, 20)
  Pen.show('seek' .. c.w .. ':' .. c.seed, 4, top - 2, 475, top + c.w * s + 2, function()
    for b = c.w, 1, -1 do for a = 1, c.w do local r = (a * 11 + b * 17 + a * b * 5 + c.seed) % 12
      local k = town and (r < 7 and 3 or r < 10 and 1 or 2) or ({ 1, 4, 5, 3, 6, 1, 5, 2, 4, 6, 3, 1 })[r + 1]
      ground(x0 + (a - 1) * s, top + (b - 1) * s, s, k, r) end end
    for k = 0, c.w do for q = 0, c.w * 4 - 1 do Pen.path({ x0 + k * s, top + q * s / 4 + 3, x0 + k * s, top + q * s / 4 + 11 }); Pen.path({ x0 + q * s / 4 + 3, top + k * s, x0 + q * s / 4 + 11, top + k * s }) end end
  end)
  local o = V.oy; V.oy = 0
  for b = 1, c.w do for a = 1, c.w do
    local x, z = x0 + (a - 1) * s, top + (b - 1) * s; local k = a * 10 + b; local v = c.t[k]
    if v then local m = x + fl(s / 2); local h = z + fl(s / 2) - 24; V.cut(m - 22, h - 4, 44, 52); V.box(m - 20, h, 40, 34); V.box(m - 18, h + 2, 36, 30); V.ink(m - 2, h + 34, 4, 14); V.bold(m - 20, h + 5, v >= 4 and '4+' or tostring(v), 40, 23, true)
    else V.hit(x, z, s, s, act(function() H.dig(c, a, b) end), a .. ':' .. b) end
  end end
  V.oy = o
  local at = top - 18 + c.w * s + 12
  V.wrap(c.n == 0 and L('Начните ближе к середине: так отсекается больше.', 'Start near the middle: that rules out more.') or L('Число на табличке: столько шагов до находки.', 'The number on a board: that many steps to the find.'), at, 444, 22, 2)
end

-- ---------------------------------------------------------------- the rules of the games that stay as they were
Rules.add('pipes', G.pipes.name, {'Провести линию от входа слева до выхода справа внизу.','Lead the line from the inlet on the left to the outlet at the lower right.'}, {'Нажмите на кусок, и он повернётся. Куски соединяются краями.','Tap a piece to turn it. Pieces join at their edges.'}, {'Линия сошлась: готово. Чем меньше поворотов, тем лучше.','When the line is whole, it is done. The fewer turns, the better.'})
Rules.add('lathe', G.lathe.name, {'Снять с заготовки ровно столько, сколько нужно.','Take off the blank exactly as much as is needed.'}, {'Грубый проход снимает много, чистый мало, и оба чуть гуляют. Сначала грубо, у размера осторожно.','A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'}, {'Снять лишнее нельзя исправить.','What is cut off cannot be put back.'})
Rules.add('order', G.order.name, {'Повторить заказ по памяти, в том же порядке.','Repeat the order from memory, in the same order.'}, {'Прочитайте список, нажмите «Запомнил», потом выбирайте карточки по порядку.','Read the list, tap "Got it", then choose the cards in order.'}, {'Ошибки считают. Без них выйдет блестяще.','Mistakes are counted. Without them it is brilliant.'})
Rules.add('truth', G.truth.name, {'Найти виноватого.','Find the guilty one.'}, {'Сверху сказано, сколько из четырёх сказали правду. Примерьте вину на каждого: виноват тот, при ком правдой оказывается ровно столько слов. Нажмите на него.','The top line says how many of the four told the truth. Try the blame on each: the guilty one is the one with whom exactly that many statements come true. Tap them.'}, {'Две попытки. Со второй выйдет только одна звезда, после двух ошибок виноватый уйдёт.','Two tries. The second one earns a single star; after two mistakes the guilty one walks away.'})
Rules.add('purse', G.purse.name, {'Вытащить кошелёк в трамвае за четыре движения, пока хозяин не вышел.','Get the purse out in four moves of the hand on a tram, before its owner gets off.'}, {'Видно путь впереди. Каждое движение руки шумит, а тряска вагона прячет шум: стык немного, остановка больше, поворот лучше всего. Самое громкое движение третье, его берегите для поворота. «Ждать» успокаивает. «Отвлечь» на два хода вдвое глушит руку.','You see the track ahead. Each move of the hand makes noise and the shaking of the car hides it: a joint a little, a stop more, a curve best. The third move is the loudest; keep it for a curve. Waiting calms him. Distracting halves the noise for two moves.'}, {'Подозрение до края: поймали. Встревоженный хлопает по карману: застегнётся, а с кошельком в руке вы попались. Его остановка: он ушёл.','Suspicion full: you are caught. A worried man pats his pocket: he buttons up, and with the purse in your hand you are caught. His stop: he is gone.'})

-- ---------------------------------------------------------------- 9. the escape: a prison yard at night, two searchlights, a guard
-- everything moves by a known plan and the next place is shown, so the way out is found by looking, not by luck
Rules.add('escape', {'Побег','The escape'},
  {'Перейти двор, добраться до верёвки у стены и перелезть. На это нужно два хода.','Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},
  {'Нажмите на соседнюю клетку: вы шагнёте, и сразу сдвинутся лучи и часовой. Белое освещено сейчас. Крестами помечены клетки, которые увидят на следующем ходу: туда не ступайте. За ящиками луч вас не видит, а часовой видит. Он смотрит на клетку перед собой.','Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
  {'Попались в луч или часовому: двор поднят по тревоге. До рассвета тридцать ходов.','Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})
local E = {}
V.Escape = E
local N = 7
E.N = N
local function turn(a, b, t) local n = b - a; t = t % (2 * n); return t <= n and a + t or b - (t - n), t < n and 1 or -1 end -- there and back
function E.light(e, k, t)
  t = t + e.o[k]
  if k == 1 then t = t % 12; if t < 3 then return 2 + t, 2 elseif t < 6 then return 5, 2 + t - 3 elseif t < 9 then return 5 - (t - 6), 5 else return 2, 5 - (t - 9) end end
  return (turn(2, 6, t)), e.row
end
function E.guard(e, t) local x, d = turn(1, N, t + e.o[3]); return x, e.gr, d end
function E.seen(e, x, y, t)
  if not e.box[x * 10 + y] then for k = 1, 2 do local a, b = E.light(e, k, t); if abs(a - x) + abs(b - y) <= 1 then return k end end end
  local a, b, d = E.guard(e, t)
  return b == y and (a == x or a + d == x) and 3 or nil
end
-- the shortest way out, or nothing
function E.solve(e)
  local q, done, k = { { e.x, e.y, e.t, e.up or 0, 0 } }, {}, 1
  while q[k] do
    local s = q[k]; k = k + 1
    for d = 1, 6 do
      local x, y, u = s[1] + ({ 1, -1, 0, 0, 0, 0 })[d], s[2] + ({ 0, 0, 1, -1, 0, 0 })[d], 0
      if d == 6 then u = s[4] + 1 end
      if x >= 1 and x <= N and y >= 1 and y <= N and (d < 6 or x == e.gx and y == 1) and s[3] + 1 <= 30 then
        if u == 2 then return s[5] + 1 end
        local key = ((s[3] + 1) * 100 + x * 10 + y) * 2 + u
        if not done[key] and not E.seen(e, x, y, s[3] + 1) then done[key] = true; q[#q + 1] = { x, y, s[3] + 1, u, s[5] + 1 } end
      end
    end
  end
end
function E.new()
  local e
  for k = 1, 40 do
    e = { x = 1 + dice(2), y = N, t = 0, gx = 2 + dice(4), o = { dice(12), dice(8), dice(12) }, row = 2 + dice(3), gr = 3 + dice(2), box = {}, left = 0 + (O.s(3) >= 7 and 1 or 0) + (V.Hero.craftLevel(V.person, 24) >= 40 and 1 or 0) }
    if e.row == e.gr then e.row = e.row == 3 and 5 or 3 end
    for _ = 1, 7 - k // 10 do local a, b = dice(N), 1 + dice(N - 2); e.box[a * 10 + b] = 1 end
    if not E.seen(e, e.x, e.y, 0) then local n = E.solve(e); if n and n >= 9 then break end end
    V.pause(1)
  end
  return e
end
function E.go(x, y, climb)
  local e = V.Prison.e
  if not e or e.over then return false end
  if not climb and (abs(x - e.x) + abs(y - e.y) > 1 or x < 1 or x > N or y < 1 or y > N) then return false end
  if climb and not (e.x == e.gx and e.y == 1) then V.err = L('Сначала доберитесь до верёвки у стены.', 'First reach the rope at the wall.'); return false end
  return App.tx(function()
    local gx0 = E.guard(e, e.t)
    local ox, oy = e.x, e.y
    e.t = e.t + 1; e.x, e.y = x, y; e.say = nil
    if climb then e.up = (e.up or 0) + 1 else e.up = nil end
    if e.up == 2 then e.over, e.win = true, true; e.say = L('Колючая проволока взяла на память рукав. По ту сторону пахло рекой и чужим ужином.', 'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.'); return true end
    local s = E.seen(e, x, y, e.t)
    local g = E.guard(e, e.t)
    if oy == e.gr and y == oy and x == gx0 and g == ox then s = 3 end -- you walked into each other
    if s then
      if e.left > 0 then e.left = e.left - 1; e.up = nil; e.say = s == 3 and L('Часовой остановился, прислушался и чихнул. Пронесло. Второй раз не пронесёт.', 'The guard stopped, listened and sneezed. Lucky. Not twice.') or L('Луч прошёл по вам. Вы стали столбом, и вам поверили. Второй раз не поверят.', 'The beam passed over you. You became a post and were believed. Not twice.')
      else e.over = true; e.say = s == 3 and L('«Куда собрались?» Часовой говорил почти сочувственно.', '"Going somewhere?" The guard sounded almost sorry.') or L('Луч остановился, вернулся и больше не уходил. Завыла сирена.', 'The beam stopped, came back and stayed. The siren began to howl.') end
    elseif e.t >= 30 then e.over = true; e.say = L('Небо посерело, ударил колокол на подъём. Вас пересчитали посреди двора.', 'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.') end
    return true
  end)
end
local HX, HY, OX, OY = 32, 19, 240, 198
local function yard(e)
  local front = {}
  local gx, gy, gd = E.guard(e, e.t)
  for y = 1, N do for x = 1, N do
    if x == e.x and y == e.y and not (e.over and e.win) then front[#front + 1] = { x + y + 0.2, 1, x, y } end
    if x == gx and y == gy then front[#front + 1] = { x + y + 0.1, 2, x, y } end
    if e.box[x * 10 + y] then front[#front + 1] = { x + y + (0.3), 3, x, y } end
  end end
  table.sort(front, function(p, q) if p[1] ~= q[1] then return p[1] > q[1] end; return p[3] > q[3] end)
  for _, t in ipairs(front) do
    local u, v = t[3] - 0.5, t[4] - 0.5; local x, g = Iso.P(u, v, 0)
    if t[2] == 1 then Pen.man(x, g - (e.up == 1 and 26 or -4) - (e.box[t[3] * 10 + t[4]] and 4 or 0), 42, { coat = 4, legs = 4, hat = 'cap', back = true, arms = e.up and { 8, 100, -8, 92 } or nil })
    elseif t[2] == 2 then local d = gd; Pen.man(x, g + 4, 48, { coat = 1, hat = 'helm', face = d, belt = true, arms = { 14, 60, -14, 46 }, hold = function(X, Y) Pen.limb(X(16 * d), Y(48), 1, X(20 * d), Y(104), 0.7, 1) end })
    else Iso.line({ u - 0.1, v + 0.42, 0, u - 0.1, v + 0.42, 15 }); Iso.flat(u - 0.42, v + 0.02, u + 0.2, v + 0.42, 15, 0); Iso.walls(u - 0.42, v + 0.02, u + 0.2, v + 0.42, 0, 15, { dark = 3 }); Iso.flat(u + 0.06, v - 0.3, u + 0.42, v + 0.02, 22, 0); Iso.walls(u + 0.06, v - 0.3, u + 0.42, v + 0.02, 0, 22, { dark = 3 }) end
  end
  -- the beams leave the paper white, with a firm edge; night is everywhere else
  local now = {}
  for k = 1, 2 do local a, b = E.light(e, k, e.t); now[k] = { a, b } end
  local function bright(x, y) for k = 1, 2 do if abs(now[k][1] - x) + abs(now[k][2] - y) <= 1 then return true end end end
  for y = 1, N do for x = 1, N do if bright(x, y) then for q = 0, 1 do local d = 0.03 + q * 0.04
    if not bright(x + 1, y) then Iso.line({ x - d, y - 1, 0, x - d, y, 0 }) end; if not bright(x - 1, y) then Iso.line({ x - 1 + d, y - 1, 0, x - 1 + d, y, 0 }) end
    if not bright(x, y + 1) then Iso.line({ x - 1, y - d, 0, x, y - d, 0 }) end; if not bright(x, y - 1) then Iso.line({ x - 1, y - 1 + d, 0, x, y - 1 + d, 0 }) end
  end end end end
  for y = 1, N do for x = 1, N do
    local lit = false; for k = 1, 2 do if abs(now[k][1] - x) + abs(now[k][2] - y) <= 1 then lit = true end end
    if not lit then for q = 0, 3 do local t = q / 4 + 0.1; Iso.line({ x - 1 + t, y - 1, 0, x - 1 + t, y, 0 }) end end
  end end
  -- the wall with wire, the rope, a tower on the corner
  local r1, r2 = Iso.P(e.gx - 0.5, 0, 0); for q = -1, 1 do Pen.path({ r1 + q, r2, r1 + q + 2, r2 - 30, r1 + q, r2 - 64 }) end; for q = 1, 5 do Pen.path({ r1 - 3, r2 - q * 10, r1 + 5, r2 - q * 10 - 2 }) end
  local tx, ty = Iso.P(0, 0, 0)
  Pen.ball(tx, ty - 84, 5, 2); Pen.box(tx - 16, ty - 92, 32, 20); Pen.shape({ tx - 24, ty - 92, tx, ty - 112, tx + 24, ty - 92 }, 4); Pen.lines(tx - 12, ty - 72, 24, 80, 4); Pen.box(tx - 12, ty - 72, 24, 78)
  for k = 0, 27 do for s = 1, 2 do local t = k / 4; local x, y = Iso.P(s == 1 and t or 0, s == 1 and 0 or t, 56); Pen.path({ x - 3, y - 6, x + 3, y - 1 }); Pen.path({ x + 3, y - 6, x - 3, y - 1 }) end end
  for s = 1, 2 do for z = 1, 5 do Iso.line(s == 1 and { 0, 0, z * 9, N, 0, z * 9 } or { 0, 0, z * 9, 0, N, z * 9 }); for k = 0, 13 do local t = (k + z % 2 * 0.5) / 2; Iso.line(s == 1 and { t, 0, z * 9 - 9, t, 0, z * 9 } or { 0, t, z * 9 - 9, 0, t, z * 9 }) end end end
  Pen.board(N, N, 56)
end
local function drawEscape()
  local e = V.Prison.e
  if not e then V.screen = 'prison'; return end
  if not e.over and Rules.gate('escape') then return end
  V.header(L('Тюремный двор', 'The prison yard'), e.over and (e.win and L('свобода', 'freedom') or L('тревога', 'alarm')) or L('до рассвета ходов: ', 'moves until dawn: ') .. 30 - e.t)
  Pen.show('yard' .. e.t .. ':' .. e.x .. e.y .. e.o[1] .. e.o[2] .. e.gx .. (e.up or 0) .. (e.over and 1 or 0), 8, 88, 471, 486, function() yard(e) end, { HX, HY, OX, OY })
  if V.dry then return end
  if not e.over then
    local o = V.oy; V.oy = 0
    local function at(x, y) return OX + (x - y) * HX, OY + (x + y - 1) * HY end
    for b = 1, N do for a = 1, N do if E.seen(e, a, b, e.t + 1) then local x, y = at(a, b); for q = 0, 1 do V.line(x - 9, y - 5 + q, x + 9, y + 5 + q); V.line(x + 9, y - 5 + q, x - 9, y + 5 + q) end end end end
    for k = 1, 4 do local u, v = e.x + ({ 1, -1, 0, 0 })[k], e.y + ({ 0, 0, 1, -1 })[k]
      if u >= 1 and u <= N and v >= 1 and v <= N then local x, y = at(u, v); for q = 0, 1 do V.g:polyline({ x - 24 + q, y, x, y - 14 + q, x + 24 - q, y, x, y + 14 - q, x - 24 + q, y }) end; V.hit(x - 31, y - 18, 62, 36, function() E.go(u, v) end, u .. ':' .. v) end end
    V.oy = o
  end
  if e.over then V.wrap(e.say, 470, 444, 28, 4); V.btn(8, 620, 464, 70, e.win and L('Бежать к реке', 'Run for the river') or L('Руки вверх', 'Hands up'), function() V.Prison.escaped(e.win) end); return end
  V.wrap(e.say or e.x == e.gx and e.y == 1 and L('Верёвка в руках. Два хода на стену, если луч не придёт раньше.', 'The rope is in your hands. Two moves up the wall, if the beam does not come first.') or L('Ромбы: куда можно шагнуть. Кресты: там вас увидят на следующем ходу.', 'Diamonds: where you may step. Crosses: there you will be seen on the next move.'), 478, 410, 22, 3)
  Rules.mark('escape', 440, 478)
  V.btn(8, 560, 464, 64, L('Переждать ход', 'Wait a move'), function() E.go(e.x, e.y) end)
  V.btn(8, 632, 464, 64, (e.up == 1 and L('Ещё рывок!', 'One more pull!') or L('Лезть на стену', 'Climb the wall')), function() E.go(e.x, e.y, true) end)
end
App.reg('play', { screens = { escape = drawEscape } })

-- ---------------------------------------------------------------- 10. the hall around a fight: drawn once, the fighters stand over it
Rules.add('fight', {'Бой','A fight'},
  {'Свалить соперника или быть впереди после трёх раундов.','Knock him down or be ahead after three rounds.'},
  {'По позе видно, что он сделает: плечо назад значит сильный удар, руки у груди защита. Уклон наказывает сильный удар, быстрый ловит того, кто уклоняется, защита гасит быстрый, а сильный пробивает защиту. Одним ударом весь бой не выиграть. Тяжёлые удары съедают дыхание, защита его возвращает.','His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. A dodge punishes a heavy blow, a quick one catches a dodger, a guard stops a quick one and a heavy one breaks a guard. No single move wins a fight. Heavy blows use up breath, a guard gives it back.'},
  {'Силы кончились: нокаут. Сдаться можно, но без приза.','No strength left: a knockout. You may give up, but without the prize.'})
function Pen.hall(kind)
  Pen.show('hall' .. kind, 8, 172, 471, 432, function()
    if kind ~= 2 then
      for e = -1, 1, 2 do local x = 240 + e * 222; Pen.solid(x - 9, 206, 18, 12); for k = 0, 2 do Pen.box(x - 12, 224 + k * 40, 24, 16) end; Pen.lines(x - 6, 218, 12, 190, 3); Pen.box(x - 6, 216, 12, 194) end
      for k = 0, 2 do local y = 230 + k * 40; Pen.shape({ 24, y, 240, y + 3, 456, y, 456, y + 4, 240, y + 7, 24, y + 4 }, k == 1 and 2 or 1) end
    end
    Pen.solid(8, 410, 464, 4); for k = 0, 15 do Pen.path({ 8 + k * 31, 432, 60 + k * 24, 414 }) end
    local HAT = { 'cap', 'bowler', false, 'scarf', 'cap', false, 'top' }
    for row = 0, 1 do for k = 0, 8 - row % 2 do
      local x, z = 24 + k * 54 + row % 2 * 27, 412 - row * 44; local n = k * 5 + row * 3
      Pen.man(x, z, 128, { coat = n % 3 == 0 and 4 or n % 3 == 1 and 2 or 3, legs = 2, hat = HAT[n % 7 + 1] or nil, fem = n % 7 == 3, face = x < 240 and 1 or -1, arms = n % 4 == 0 and { 18, 104, -14, 60 } or { 12, 62, -10, 60 } })
    end end
    for e = -1, 1 do local x = 240 + e * 150; Pen.ball(x, 194, 6, 2); Pen.shape({ x - 24, 192, x - 8, 180, x + 8, 180, x + 24, 192 }, 1); for k = -2, 2 do Pen.path({ x + k * 10, 200, x + k * 17, 216 }) end end
    Pen.mark({ 8, 172, 471, 172, 471, 180, 8, 180 })
  end)
end
