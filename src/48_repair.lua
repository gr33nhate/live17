-- 48_repair.lua: three games with tools in hand: a circuit on a board, a wheel by the road, an engine that will not start;
-- and what comes of them: breakdowns on the way, the garage at home and the mechanic who takes money
local V = App.V
local fl, min, max, round, clamp, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp, App.math.abs
local L, H, Pen, Rules, O = V.L, V.Hands, V.Pen, V.Rules, V.Odds
local G, finish, act, dice = H.G, H.finish, H.act, V.Scene.dice
local W, Hero, Transit, Gigs = V.World, V.Hero, V.Transit, V.Gigs
local sin, cos, pi = math.sin, math.cos, math.pi
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

-- ---------------------------------------------------------------- 1. the circuit: join every device with its fuse, wires never cross
G.wire = { name = {'Собрать цепь','The circuit'}, at = { 438, 64 } }
Rules.add('wire', G.wire.name,
  {'Соединить каждый прибор с предохранителем того же номера.','Join every device to the fuse with the same number.'},
  {'Нажмите на прибор, потом ведите провод: нажимайте на соседний гвоздик или сразу на дальний по прямой. Провода не пересекаются и не проходят сквозь балки. Нажали на свой провод: он укорачивается до этого места, но метр пропадает.','Tap a device, then lead the wire: tap the next nail or a farther one in a straight line. Wires do not cross and do not go through beams. Tap your own wire to cut it back to that place, but a metre is lost.'},
  {'Провод в катушке считан. Чем меньше перекладывали, тем выше оценка.','The wire on the reel is counted. The less you relay, the higher the mark.'})
local DX, DY = { 0, 1, 0, -1 }, { -1, 0, 1, 0 }
function G.wire.new(c, lv)
  local w, h, n = lv == 1 and 5 or 6, lv == 3 and 6 or 5, lv == 1 and 3 or 4
  local best
  for try = 1, 60 do
    if try % 4 == 0 then V.pause(3) end
    local used, list, all = {}, {}, 0
    for _ = 1, n do
      local path
      for _ = 1, 12 do
        local at = dice(w * h)
        if not used[at] then
          local p, mine, want = { at }, { [at] = true }, 4 + dice(5)
          while #p < want do
            local o = {}
            for d = 1, 4 do local x, y = (at - 1) % w + DX[d], fl((at - 1) / w) + DY[d]; local j = 1 + x + y * w
              if x >= 0 and x < w and y >= 0 and y < h and not used[j] and not mine[j] then
                -- a wire never lies beside itself: it would be shorter another way
                local near = 0; for e = 1, 4 do local a, b = x + DX[e], y + DY[e]; if a >= 0 and a < w and b >= 0 and b < h and mine[1 + a + b * w] then near = near + 1 end end
                if near == 1 then o[#o + 1] = j end
              end end
            if #o == 0 then break end
            at = o[dice(#o)]; mine[at] = true; p[#p + 1] = at
          end
          local a, b = p[1], p[#p]
          if #p >= 4 and abs((a - 1) % w - (b - 1) % w) + abs(fl((a - 1) / w) - fl((b - 1) / w)) >= 2 then path = p; break end
        end
      end
      if not path then break end
      for _, i in ipairs(path) do used[i] = true end
      list[#list + 1] = path; all = all + #path - 1
    end
    if #list == n and (not best or all > best.all) then best = { list = list, used = used, all = all }; if all >= n * 4.6 then break end end
  end
  if not best then best = { list = { { 1, 2, 3, 4 }, { w + 1, w + 2, w + 3, w + 4 }, { 2 * w + 1, 2 * w + 2, 2 * w + 3, 2 * w + 4 } }, used = {}, all = 9 } end
  c.w, c.h, c.p, c.l, c.b, c.cut = w, h, {}, {}, {}, 0
  for k, p in ipairs(best.list) do c.p[k] = { p[1], p[#p] }; c.l[k] = {} end
  for i = 1, w * h do if not best.used[i] and dice(5) <= 2 and #best.list == n then c.b[#c.b + 1] = i end end
  c.m = best.all + 7 - lv; c.look = dice(99999); c.sol = best.list
end
-- whose square it is: pair, and whether it is an end
local function owner(c, i)
  for k, p in ipairs(c.p) do if p[1] == i or p[2] == i then return k, true end; for _, j in ipairs(c.l[k]) do if j == i then return k, false end end end
  for _, j in ipairs(c.b) do if j == i then return 0, true end end
end
function G.wire.left(c) local n = c.m - c.cut; for _, l in ipairs(c.l) do n = n - max(0, #l - 1) end; return n end
local function joined(c, k) local l, p = c.l[k], c.p[k]; return #l > 1 and (l[#l] == p[1] or l[#l] == p[2]) end
G.wire.joined = joined
function G.wire.tap(c, i)
  local k, tip = owner(c, i)
  local at = c.at
  local l = at and c.l[at]
  -- on from the end of the wire in hand
  if l and #l > 0 and i ~= l[#l] and (not k or k == at and tip and l[1] ~= i) and not joined(c, at) then
    local a = l[#l]; local x, y, u, v = (a - 1) % c.w, fl((a - 1) / c.w), (i - 1) % c.w, fl((i - 1) / c.w)
    if x ~= u and y ~= v then V.err = L('Провод идёт только прямо: вверх, вниз или вбок.', 'A wire goes only straight: up, down or sideways.'); return end
    local n = max(abs(u - x), abs(v - y)); local dx, dy = (u > x and 1 or u < x and -1 or 0), (v > y and 1 or v < y and -1 or 0)
    for s = 1, n do local j = 1 + x + dx * s + (y + dy * s) * c.w; local o, e = owner(c, j); if o and not (j == i and o == at and e) then V.err = L('Там занято. Провода не должны касаться.', 'That place is taken. Wires must not touch.'); return end end
    if n > G.wire.left(c) then V.err = L('Провод в катушке кончился. Снимите лишнее.', 'The reel is empty. Take off what is too long.'); return end
    for s = 1, n do l[#l + 1] = 1 + x + dx * s + (y + dy * s) * c.w end
    if joined(c, at) then
      c.at = nil
      local all = true; for q = 1, #c.p do all = all and joined(c, q) end
      if all then finish(c.cut <= 1 and 3 or c.cut <= 4 and 2 or 1, L('Щёлк рубильником: горит, звонит и крутится. Искр нет, и это лучшая часть.', 'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.')) end
    end
    return
  end
  if not k or k == 0 then V.err = not at and L('Сначала нажмите на прибор или предохранитель.', 'First tap a device or a fuse.') or L('Сюда провод не дотянуть.', 'The wire does not reach there.'); return end
  local own = c.l[k]
  if tip then -- begin anew from this end
    if #own == 1 and own[1] == i then c.l[k] = {}; c.at = nil; return end
    if #own > 1 then c.cut = c.cut + 1 end
    c.l[k] = { i }; c.at = k
  else for q, j in ipairs(own) do if j == i then if q < #own then for z = #own, q + 1, -1 do own[z] = nil end; c.cut = c.cut + 1 end; c.at = k; break end end end
  if c.cut >= c.m - 4 then finish(0, L('Катушка ушла в обрезки. Хозяин зажёг свечу, молча.', 'The whole reel went to scraps. The owner lit a candle without a word.')) end
end
-- the devices, about 40 pixels wide
local function device(k, x, y)
  if k == 1 then -- a bulb
    Pen.path({ x - 5, y - 2, x - 2, y - 10, x, y - 3, x + 2, y - 10, x + 5, y - 2 }); Pen.box(x - 5, y + 8, 10, 9); Pen.path({ x - 5, y + 12, x + 5, y + 12 }); Pen.ball(x, y - 4, 13, 2)
  elseif k == 2 then -- a bell
    Pen.ball(x, y + 14, 3, 1); Pen.shape({ x - 15, y + 10, x - 10, y + 2, x - 9, y - 8, x - 3, y - 15, x + 3, y - 15, x + 9, y - 8, x + 10, y + 2, x + 15, y + 10 }, 3)
  elseif k == 3 then -- a fan
    Pen.ball(x, y - 3, 3, 1); for q = 0, 2 do local a = q * 2.094 + 0.4; Pen.shape(Pen.oval(x + cos(a) * 8, y - 3 + sin(a) * 8, 6, 5, 8), 4) end; Pen.ball(x, y - 3, 15, 2); Pen.solid(x - 9, y + 13, 18, 4)
  else -- a wireless set
    Pen.ball(x - 5, y - 1, 7, 4); Pen.solid(x + 6, y - 7, 8, 3); Pen.ball(x + 10, y + 4, 3, 1); Pen.box(x - 16, y - 13, 32, 27)
  end
end
local function grid(c) local s = fl(min(438 / c.w, 400 / c.h)); return s, fl(240 - s * c.w / 2), 130 end
local function wireAt(k, x1, y1, x2, y2) -- a piece of wire between two squares, each wire with a pattern of its own
  local flat = y1 == y2; local a, b = min(x1, x2), min(y1, y2); local n = max(abs(x1 - x2), abs(y1 - y2))
  if k == 1 then if flat then V.ink(a, b - 3, n, 7) else V.ink(a - 3, b, 7, n) end
  elseif k == 2 then if flat then V.ink(a, b - 5, n, 3); V.ink(a, b + 3, n, 3) else V.ink(a - 5, b, 3, n); V.ink(a + 3, b, 3, n) end
  elseif k == 3 then for q = 0, n - 8, 14 do if flat then V.ink(a + q, b - 4, 9, 9) else V.ink(a - 4, b + q, 9, 9) end end
  else if flat then V.ink(a, b - 1, n, 3) else V.ink(a - 1, b, 3, n) end; for q = 4, n - 4, 14 do if flat then V.ink(a + q, b - 6, 3, 13) else V.ink(a - 6, b + q, 13, 3) end end end
end
function G.wire.draw(c, y)
  local s, x0, y0 = grid(c)
  local left = G.wire.left(c)
  V.text(16, 70, L('Провода в катушке, м: ', 'Wire on the reel, m: ') .. left .. L(' · обрезков ', ' · scraps ') .. c.cut, 410, 19)
  local function at(i) return x0 + ((i - 1) % c.w + 0.5) * s, y0 + (fl((i - 1) / c.w) + 0.5) * s end
  Pen.show('wire' .. c.look, 8, 116, 471, 548, function()
    for k, p in ipairs(c.p) do for e = 1, 2 do
      local x, z = at(p[e]); local r = s / 2 - 8
      if e == 1 then device(k, x, z) else Pen.solid(x - 4, z - 16, 8, 5); Pen.solid(x - 4, z + 12, 8, 5); Pen.shape({ x - 9, z - 11, x + 9, z - 11, x + 9, z + 12, x - 9, z + 12 }, 2) end
      Pen.box(x - r, z - r, r * 2, r * 2); Pen.box(x - r - 3, z - r - 3, r * 2 + 6, r * 2 + 6)
    end end
    for _, i in ipairs(c.b) do local x, z = at(i); local r = s / 2 - 5
      for q = 0, 2 do Pen.path({ x - r, z - r + 12 + q * (r * 0.6), x + r * 0.2, z - r + 9 + q * (r * 0.6), x + r, z - r + 13 + q * (r * 0.6) }) end
      Pen.shape({ x - r, z - r, x + r, z - r, x + r, z + r, x - r, z + r }, 4) end
    for i = 1, c.w * c.h do local x, z = at(i); Pen.ball(x, z, 3, 1) end
    for e = 0, 3 do Pen.ball(e % 2 == 0 and x0 - 4 or x0 + s * c.w + 4, e < 2 and y0 - 4 or y0 + s * c.h + 4, 4, 2) end
    Pen.box(x0 - 10, y0 - 10, s * c.w + 20, s * c.h + 20); Pen.box(x0 - 13, y0 - 13, s * c.w + 26, s * c.h + 26)
  end)
  V.oy = V.oy or 0; local o = V.oy; V.oy = 0
  for k, l in ipairs(c.l) do
    for q = 2, #l do local x1, z1 = at(l[q - 1]); local x2, z2 = at(l[q]); local r = s / 2 - 5
      local _, e1 = owner(c, l[q - 1]); local _, e2 = owner(c, l[q]); local dx, dy = (x2 > x1 and 1 or x2 < x1 and -1 or 0), (z2 > z1 and 1 or z2 < z1 and -1 or 0)
      if e1 then x1, z1 = x1 + dx * r, z1 + dy * r end; if e2 then x2, z2 = x2 - dx * r, z2 - dy * r end
      wireAt(k, x1, z1, x2, z2)
    end
    for q, j in ipairs(l) do local _, e = owner(c, j); if not e then local x, z = at(j); local last = c.at == k and q == #l; local r = last and 11 or 6; V.ink(x - r, z - r, r * 2 + 1, r * 2 + 1); if last then V.cut(x - 6, z - 6, 13, 13) end end end
  end
  for k, p in ipairs(c.p) do for e = 1, 2 do local x, z = at(p[e]); local r = s / 2 - 8
    V.cut(x + r - 19, z - r + 1, 18, 20); V.bold(x + r - 20, z - r + 1, tostring(k), 18, 17, true)
    if c.at == k and #c.l[k] > 0 and c.l[k][1] == p[e] then for q = 4, 6 do V.box(x - r - q, z - r - q, (r + q) * 2, (r + q) * 2) end end
  end end
  for i = 1, c.w * c.h do local x, z = at(i); V.hit(x - s / 2, z - s / 2, s, s, act(function() G.wire.tap(c, i) end), 'nail ' .. i) end
  V.oy = o
  V.wrap(c.at and L('Ведите провод ', 'Lead wire ') .. c.at .. L(' к паре с тем же номером.', ' to its pair with the same number.') or L('Нажмите на прибор и ведите провод к предохранителю с тем же номером.', 'Tap a device and lead the wire to the fuse with the same number.'), 534, 444, 23, 2)
  V.btn(8, 594, 464, 58, L('Позвать другого мастера', 'Call another man'), act(function() c.quit = 1; finish(0, L('Свет провёл другой. Вы подержали стремянку.', 'Another man put in the light. You held the ladder.')) end))
end

-- ---------------------------------------------------------------- 2. the wheel: loosen, lift, change, tighten crosswise
G.wheel = { name = {'Сменить колесо','Change the wheel'}, at = { 438, 64 } }
Rules.add('wheel', G.wheel.name,
  {'Снять колесо, поставить запасное и успеть до темноты.','Take the wheel off, put the spare on, and be done before dark.'},
  {'Сначала на земле сорвите все пять гаек: выберите инструмент и нажмите на гайку. Точки у гайки это ржавчина. Ключ берёт чистую, масло снимает точку, труба срывает любую, но может сломать шпильку. Посмотрите на дорогу: на уклоне нужны камни, на мягкой земле доска. Потом домкрат.','First loosen all five nuts on the ground: choose a tool and tap a nut. Dots by a nut are rust. The wrench takes a clean one, oil removes a dot, the pipe takes any but may snap a stud. Look at the road: a slope needs stones, soft ground needs a board. Then the jack.'},
  {'Запасное затягивают крест-накрест, через одну гайку, иначе колесо поведёт.','The spare is tightened crosswise, every other nut, or the wheel goes askew.'})
local TOOL = { { {'Ключ','Wrench'}, 2 }, { {'Масло','Oil'}, 3 }, { {'Труба','Pipe'}, 2 } }
function G.wheel.new(c, lv)
  c.t, c.n, c.tool, c.bad, c.snap, c.skew, c.seq = 29 + lv * 4, {}, 1, 0, 0, 0, {}
  for k = 1, 5 do c.n[k] = min(3, dice(lv + 2) - 1) end; if lv > 1 then c.n[dice(5)] = 3 end
  c.slope, c.soft = dice(2) == 1, dice(2) == 1
end
local function spend(c, n) c.t = c.t - n; if c.t <= 0 and not c.stars then finish(0, L('Стемнело. Колесо так и лежит рядом, похожее на луну.', 'It grew dark. The wheel lies beside you, looking like the moon.')) return true end end
function G.wheel.nut(c, k)
  if c.up then
    for _, q in ipairs(c.seq) do if q == k then V.err = L('Эта уже затянута.', 'This one is tight.'); return end end
    local was = c.seq[#c.seq]; c.seq[#c.seq + 1] = k
    if was and (abs(was - k) == 1 or abs(was - k) == 4) and #c.seq < 5 then c.skew = c.skew + 1; c.msg = L('Соседняя. Колесо чуть повело.', 'A neighbour. The wheel went a little askew.') else c.msg = L('Легла ровно.', 'It sits well.') end
    if #c.seq == 5 then
      local e = c.bad + c.snap + (c.skew > 0 and 1 or 0)
      finish(e == 0 and 3 or e == 1 and 2 or 1, c.skew > 0 and L('Едет. Слегка виляет, как собака, которая рада.', 'It goes. It wags a little, like a happy dog.') or L('Опустили, постучали, поехали. Старое колесо легло в багажник думать.', 'Down, a tap, and off. The old wheel lies in the boot, thinking.'))
    else spend(c, 1) end
    return
  end
  local r = c.n[k]
  if r < 0 then V.err = L('Эта уже сорвана.', 'This one is loose already.'); return end
  if c.tool == 2 then if r == 0 then V.err = L('Здесь чисто.', 'It is clean here.'); return end; c.n[k] = r - 1; c.msg = L('Масло зашипело и пошло в резьбу.', 'The oil hissed and crept into the thread.')
  elseif c.tool == 1 then
    if dice(100) <= ({ 100, 88, 45, 12 })[r + 1] + (O.s(1) - 5) * 4 then c.n[k] = -1; c.msg = L('Пошла!', 'It turns!') else c.msg = L('Ни с места. Ключ соскочил, костяшки запомнили.', 'Not an inch. The wrench slipped and the knuckles will remember.') end
  else
    c.n[k] = -1
    if dice(100) <= r * 15 then c.snap = c.snap + 1; c.msg = L('Хрустнуло. Гайка сошла вместе со шпилькой.', 'A crack. The nut came off together with the stud.') else c.msg = L('Труба длинная, спорить с ней трудно. Сорвалась.', 'The pipe is long and hard to argue with. It gave way.') end
    if c.snap >= 3 then finish(0, L('Трёх шпилек нет. Колесо держится на уважении, ехать так нельзя.', 'Three studs are gone. The wheel holds on respect alone; you cannot drive so.')); return end
  end
  spend(c, TOOL[c.tool][2])
end
function G.wheel.jack(c)
  local loose = true; for k = 1, 5 do loose = loose and c.n[k] < 0 end
  if not loose then c.bad = c.bad + 1; c.msg = L('Подняли, а гайки держат, и колесо крутится вместе с ключом. Опустили обратно.', 'You lifted it, but the nuts hold and the wheel turns with the wrench. Down again.'); spend(c, 5); return end
  if c.slope and not c.stones then c.bad = c.bad + 1; c.stones = 1; c.msg = L('Машина тихо покатилась с домкрата. Поймали, подложили камни.', 'The car rolled quietly off the jack. You caught it and put stones under the wheels.'); spend(c, 8); return end
  if c.soft and not c.board then c.bad = c.bad + 1; c.board = 1; c.msg = L('Домкрат ушёл в землю, машина осталась. Нашли доску.', 'The jack went down, the car did not go up. You found a board.'); spend(c, 6); return end
  c.up = 1; c.msg = L('Запасное на месте. Теперь затяните гайки через одну.', 'The spare is on. Now tighten the nuts, every other one.'); spend(c, 4)
end
function G.wheel.draw(c, y)
  local X, Y0, R = 240, 290, 128
  V.text(16, 70, L('До темноты, мин: ', 'Until dark, min: ') .. c.t, 200, 19)
  V.wrapAt((c.slope and L('Дорога идёт под уклон. ', 'The road goes downhill. ') or L('Место ровное. ', 'The place is level. ')) .. (c.soft and L('Обочина мягкая.', 'The roadside is soft.') or L('Земля твёрдая.', 'The ground is hard.')), 16, 94, 410, 20, 2)
  Pen.show('wheel' .. (c.up or 0) .. (c.slope and 1 or 0) .. (c.stones or 0) .. (c.board or 0), 8, 140, 471, 452, function()
    local g = 440
    if c.stones then Pen.ball(86, g - 14, 18, 3, 14); Pen.ball(400, g - 12, 16, 3, 12) end
    if c.up then -- the jack stands by the wheel
      Pen.solid(392, g - 62, 40, 6); Pen.path({ 396, g - 12, 430, g - 34, 396, g - 34, 430, g - 56 }); Pen.path({ 430, g - 12, 396, g - 34 }); Pen.path({ 430, g - 34, 396, g - 56 }); Pen.box(390, g - 12, 44, 8)
    end
    if c.board then Pen.box(372, g - 4, 84, 8); Pen.path({ 380, g, 440, g + 1 }) end
    Pen.ball(X, Y0, 15, 1)
    for k = 0, 4 do local a = k * 2 * pi / 5 - pi / 2; Pen.ball(X + cos(a) * 52, Y0 + sin(a) * 52, 20, 2) end
    Pen.ball(X, Y0, 80, 2); Pen.ball(X, Y0, 86, c.up and 2 or 3)
    for k = 0, 23 do local a = k * pi / 12; Pen.path({ X + cos(a) * (R - 12), Y0 + sin(a) * (R - 12), X + cos(a + 0.07) * (R - 1), Y0 + sin(a + 0.07) * (R - 1) }) end
    if c.up then Pen.ball(X, Y0, R - 14, 4); Pen.ball(X, Y0, R, 2) else Pen.ball(X, Y0, R - 14, 4); Pen.shape(Pen.oval(X, Y0 + 4, R + 4, R - 3, 40), 2) end
    -- the wing and the side of the car
    Pen.slope(20, 152, 440, 20, 7)
    local p = { 8, 172 }; for k = 0, 16 do local a = pi + k * pi / 16; p[#p + 1] = X + cos(a) * (R + 22); p[#p + 1] = Y0 + 8 + sin(a) * (R + 24) end
    p[#p + 1] = 471; p[#p + 1] = 298; p[#p + 1] = 471; p[#p + 1] = 144; p[#p + 1] = 8; p[#p + 1] = 144; p[#p + 1] = 8; p[#p + 1] = 298
    Pen.path({ 8, 298, X - R - 22, 298 }); Pen.path({ X + R + 22, 298, 471, 298 }); Pen.path({ 8, 160, 471, 160 })
    local q = {}; for k = 0, 24 do local a = pi + k * pi / 24; q[#q + 1] = X + cos(a) * (R + 22); q[#q + 1] = Y0 + 8 + sin(a) * (R + 24) end; Pen.path(q)
    local tilt = c.slope and 10 or 0
    for e = 0, 2 do Pen.path({ 8, g - tilt + e, 471, g + tilt * 0.3 + e }) end
    if c.soft then for k = 0, 12 do Pen.path({ 20 + k * 36, g + 8, 26 + k * 36, g + 2, 32 + k * 36, g + 8 }) end end
  end)
  local o = V.oy; V.oy = 0
  for k = 1, 5 do
    local a = (k - 1) * 2 * pi / 5 - pi / 2; local x, z = round(X + cos(a) * 52), round(Y0 + sin(a) * 52)
    local tight = false; for _, q in ipairs(c.seq) do tight = tight or q == k end
    local p = {}; for e = 0, 6 do p[#p + 1] = round(x + cos(e * pi / 3) * 12); p[#p + 1] = round(z + sin(e * pi / 3) * 12) end
    V.g:polyline(p)
    if (c.up and tight) or (not c.up and c.n[k] >= 0) then V.ink(x - 6, z - 6, 13, 13) end
    if not c.up and c.n[k] > 0 then for e = 1, c.n[k] do local b = a + (e - (c.n[k] + 1) / 2) * 0.32; V.ink(round(X + cos(b) * 79) - 3, round(Y0 + sin(b) * 79) - 3, 7, 7) end end
    V.hit(x - 25, z - 25, 50, 50, act(function() G.wheel.nut(c, k) end), 'nut ' .. k)
  end
  V.oy = o
  if c.msg then V.wrap(c.msg, 430, 444, 22, 2) end
  if c.up then V.text(16, 492, L('Затянуто гаек: ', 'Nuts tightened: ') .. #c.seq .. L(' из 5', ' of 5'), 448, 20); V.wrap(L('Нажимайте на гайки через одну, не на соседние.', 'Tap every other nut, not the next one.'), 522, 444, 24, 2); return end
  for k, t in ipairs(TOOL) do
    local x = 8 + (k - 1) * 156
    V.btn(x, 480, 152, 54, T(t[1]) .. ' · ' .. t[2] .. L(' мин', ' min'), act(function() c.tool = k end)); if c.tool == k then for q = 2, 4 do V.box(x + q, 480 + q, 152 - q * 2, 54 - q * 2) end end
  end
  V.btn(8, 540, 228, 50, c.stones and L('Камни лежат', 'Stones in place') or L('Подложить камни · 2', 'Put stones · 2'), act(function() if not c.stones then c.stones = 1; spend(c, 2) end end))
  V.btn(244, 540, 228, 50, c.board and L('Доска лежит', 'Board in place') or L('Подложить доску · 2', 'Put a board · 2'), act(function() if not c.board then c.board = 1; spend(c, 2) end end))
  V.btn(8, 596, 464, 58, L('Поднять домкратом и сменить', 'Jack it up and change'), act(function() G.wheel.jack(c) end))
end

-- ---------------------------------------------------------------- 3. the engine: petrol and spark go along two rows; find where they stop
G.motor = { name = {'Мотор молчит','The engine is silent'}, at = { 438, 64 } }
Rules.add('motor', G.motor.name,
  {'Найти, что сломалось, заменить и завести.','Find what broke, replace it and start the engine.'},
  {'Сверху путь бензина, снизу путь искры. Нажмите на кружок за деталью: увидите, дошло ли до этого места. Галочка значит дошло, крестик нет. Сломана та деталь, до которой дошло, а после неё уже нет. Нажмите на деталь и замените её.','The upper row is the way of petrol, the lower one the way of the spark. Tap a circle behind a part to see whether it reaches that place: a tick means yes, a cross means no. The broken part is the one it reaches but does not leave. Tap the part and replace it.'},
  {'Проверка три минуты, замена восемь. Начинайте с середины: так быстрее.','A check takes three minutes, a replacement eight. Begin in the middle, it is faster.'})
local PART = { { {'Бак','Tank'}, {'Кран','Tap'}, {'Насос','Pump'}, {'Фильтр','Filter'}, {'Карбюратор','Carburettor'} }, { {'Батарея','Battery'}, {'Провод','Cable'}, {'Катушка','Coil'}, {'Трамблёр','Distributor'}, {'Свечи','Plugs'} } }
function G.motor.new(c, lv)
  local n = lv == 1 and 1 or lv == 2 and dice(2) or 2
  c.f, c.s = {}, {}; while #c.f < n do local a, b = dice(2), dice(5); if not c.f[1] or c.f[1][1] ~= a or c.f[1][2] ~= b then c.f[#c.f + 1] = { a, b } end end
  c.all, c.t, c.wrong, c.looks = n, 14 + n * 21, 0, 0
end
local function broken(c, r, k) for i, f in ipairs(c.f) do if f[1] == r and f[2] == k then return i end end end
-- does it come as far as the place behind part k
function G.motor.flows(c, r, k) for q = 1, k do if broken(c, r, q) then return false end end; return true end
local function key(r, k) return r * 10 + k end
local function tired(c, n) c.t = c.t - n; if c.t <= 0 and not c.stars then finish(0, L('Час прошёл, мотор нет. Капот закрыли вежливо и позвали мастера.', 'The hour is gone, the engine is not. You closed the bonnet politely and sent for a mechanic.')); return true end end
function G.motor.look(c, r, k) if c.s[key(r, k)] then return end; c.looks = c.looks + 1; c.s[key(r, k)] = G.motor.flows(c, r, k) and 1 or 2; c.msg = c.s[key(r, k)] == 1 and L('Дошло. Значит, до этого места всё цело.', 'It comes through. All is sound up to here.') or L('Сухо и темно. Поломка где-то раньше.', 'Dry and dark. The fault is somewhere before.'); tired(c, 3) end
function G.motor.swap(c)
  local r, k = c.pr, c.pk; if not r then return end
  local i = broken(c, r, k); c.pr, c.pk = nil, nil
  if i then
    table.remove(c.f, i); for q = 1, 5 do if c.s[key(r, q)] == 2 then c.s[key(r, q)] = nil end end
    c.msg = L('Старая деталь рассыпалась в руках. Она и была виновата.', 'The old part fell to pieces in your hands. It was the one.')
  else c.wrong = c.wrong + 1; c.msg = L('Сняли, посмотрели на свет: целая. Поставили новую, жалко.', 'You took it off and held it to the light: sound. You put in a new one, a pity.') end
  tired(c, 8)
end
function G.motor.start(c)
  if #c.f == 0 then finish(c.wrong == 0 and c.looks <= c.all * 3 and 3 or c.wrong <= 1 and 2 or 1, L('Чихнул, подумал и заговорил ровно. Птицы взлетели, вы тоже почти.', 'It sneezed, thought and began to speak evenly. The birds flew up, and so nearly did you.')); return end
  c.msg = G.motor.sign(c); tired(c, 2)
end
function G.motor.sign(c)
  local a, b = not G.motor.flows(c, 1, 5), not G.motor.flows(c, 2, 5)
  return a and b and L('Не схватывает, свечи сухие и тёмные: нет ни бензина, ни искры.', 'It does not catch, the plugs are dry and dark: neither petrol nor spark.') or a and L('Искра есть, а свечи сухие: бензин не доходит.', 'There is a spark but the plugs are dry: no petrol comes.') or L('Бензином пахнет, а искры нет.', 'It smells of petrol, but there is no spark.')
end
local function part(r, k, x, y)
  if r == 1 then
    if k == 1 then Pen.solid(x - 5, y - 24, 10, 5); Pen.path({ x - 20, y + 4, x + 20, y + 4 }); Pen.shape({ x - 26, y - 14, x - 18, y - 19, x + 18, y - 19, x + 26, y - 14, x + 26, y + 18, x - 26, y + 18 }, 3)
    elseif k == 2 then Pen.solid(x - 14, y - 20, 28, 6); Pen.solid(x - 2, y - 14, 5, 12); Pen.ball(x, y + 4, 10, 2); Pen.box(x - 26, y - 2, 52, 12)
    elseif k == 3 then Pen.limb(x - 8, y - 4, 3, x - 24, y - 22, 3, 2); Pen.ball(x, y, 8, 1); Pen.ball(x, y, 20, 3)
    elseif k == 4 then for q = -2, 2 do Pen.path({ x + q * 6, y - 10, x + q * 6, y + 16 }) end; Pen.solid(x - 18, y - 18, 36, 6); Pen.shape({ x - 16, y - 12, x + 16, y - 12, x + 13, y + 20, x - 13, y + 20 }, 2)
    else Pen.ball(x, y - 14, 18, 4, 6); Pen.box(x - 10, y - 10, 20, 12); Pen.shape({ x - 20, y + 2, x + 20, y + 2, x + 14, y + 20, x - 14, y + 20 }, 3); Pen.solid(x - 24, y - 2, 8, 4) end
  else
    if k == 1 then Pen.solid(x - 18, y - 22, 8, 7); Pen.solid(x + 10, y - 22, 8, 7); Pen.path({ x - 18, y, x - 8, y }); Pen.path({ x + 8, y, x + 18, y }); Pen.path({ x + 13, y - 5, x + 13, y + 5 }); Pen.box(x - 25, y - 15, 50, 34)
    elseif k == 2 then for e = 0, 2 do Pen.path({ x - 26, y + e, x - 14, y - 12 + e, x - 2, y + e, x + 10, y + 12 + e, x + 26, y - 4 + e }) end; Pen.ball(x - 25, y, 4, 1); Pen.ball(x + 25, y - 4, 4, 1)
    elseif k == 3 then for q = 0, 5 do Pen.path({ x - 15, y - 12 + q * 5, x + 15, y - 9 + q * 5 }) end; Pen.solid(x - 5, y - 24, 10, 8); Pen.box(x - 15, y - 16, 30, 36)
    elseif k == 4 then for q = -2, 2 do Pen.solid(x + q * 8 - 2, y - 24 + abs(q) * 3, 5, 9) end; Pen.shape({ x - 22, y - 8, x - 14, y - 16, x + 14, y - 16, x + 22, y - 8, x + 22, y + 4, x - 22, y + 4 }, 1); Pen.box(x - 10, y + 4, 20, 16)
    else for q = -1, 1 do local a = x + q * 16; Pen.solid(a - 2, y - 24, 4, 8); Pen.box(a - 4, y - 16, 8, 14); Pen.solid(a - 6, y - 2, 12, 7); Pen.path({ a, y + 5, a, y + 16, a + 5, y + 18 }) end end
  end
end
function G.motor.draw(c, y)
  V.text(16, 70, L('Осталось минут: ', 'Minutes left: ') .. c.t, 400, 19)
  local function at(r, k) return 46 + (k - 1) * 79, r == 1 and 196 or 346 end
  Pen.show('motor', 8, 116, 471, 448, function()
    for r = 1, 2 do for k = 1, 5 do local x, z = at(r, k); part(r, k, x, z) end end
    -- the engine on the right: cylinders, ribs, a fan
    Pen.ball(438, 196, 12, 1); for k = 0, 3 do local a = k * pi / 2 + 0.6; Pen.shape(Pen.oval(438 + cos(a) * 20, 196 + sin(a) * 20, 11, 9, 8), 2) end
    for k = 0, 2 do local b = 250 + k * 46; for q = 0, 3 do Pen.path({ 412, b + 8 + q * 8, 464, b + 8 + q * 8 }) end; Pen.box(410, b, 56, 40) end
    Pen.shape({ 404, 152, 471, 152, 471, 402, 404, 402 }, 2); Pen.lines(404, 402, 67, 14, 3); Pen.box(404, 402, 67, 14)
    for r = 1, 2 do local z = r == 1 and 196 or 346; for e = 0, r == 1 and 5 or 1 do if r == 2 or e == 0 or e == 5 then Pen.path({ 20, z + 34 + e, 404, z + 34 + e }) end end
      for k = 1, 5 do local x = at(r, k); Pen.path({ x, z + 22, x, z + 34 }) end end
  end)
  local o = V.oy; V.oy = 0
  for r = 1, 2 do
    V.bold(14, r == 1 and 132 or 282, r == 1 and L('Бензин', 'Petrol') or L('Искра', 'Spark'), 200, 17)
    for k = 1, 5 do
      local x, z = at(r, k)
      if c.pr == r and c.pk == k then for q = 0, 2 do V.box(x - 36 + q, z - 30 + q, 72 - q * 2, 58 - q * 2) end end
      local s = c.s[key(r, k)]; local cx = x + 26
      V.cut(cx - 13, z + 24, 26, 26); V.box(cx - 13, z + 24, 26, 26); V.box(cx - 12, z + 25, 24, 24)
      if s == 1 then V.g:polyline({ cx - 7, z + 37, cx - 2, z + 43, cx + 8, z + 30 }); V.g:polyline({ cx - 7, z + 38, cx - 2, z + 44, cx + 8, z + 31 })
      elseif s == 2 then for e = 0, 1 do V.line(cx - 7 + e, z + 30, cx + 7 + e, z + 44); V.line(cx + 7 + e, z + 30, cx - 7 + e, z + 44) end
      else V.ink(cx - 2, z + 35, 5, 5) end
      V.text(x - 38, z + 54, T(PART[r][k]), 76, 13, true)
      V.hit(x - 38, z - 32, 76, 54, act(function() c.pr, c.pk = r, k end), 'part ' .. r .. k)
      V.hit(cx - 22, z + 22, 44, 34, act(function() G.motor.look(c, r, k) end), 'look ' .. r .. k)
    end
  end
  V.oy = o
  V.wrap(c.msg or G.motor.sign(c), 424, 444, 25, 3)
  V.btn(8, 512, 464, 62, c.pr and L('Заменить: ', 'Replace: ') .. V.lower(T(PART[c.pr][c.pk])) .. L(' · 8 мин', ' · 8 min') or L('Чтобы заменить, нажмите на деталь', 'Tap a part to replace it'), act(function() if c.pr then G.motor.swap(c) end end))
  V.btn(8, 582, 464, 68, L('Завести · 2 мин', 'Start it · 2 min'), act(function() G.motor.start(c) end))
end

-- ---------------------------------------------------------------- breakdowns: by one's own hands, for money, or waiting for a kind soul
local F = {}
V.Fix = F
local SAY = { wheel = { {'Хлопок, и машина захромала. Колесо спустило.','A bang, and the car began to limp. A flat tyre.'}, {'Колесо тихо вышло из игры. На нём написано «вечное».','A wheel quietly left the game. It says "everlasting" on it.'} }, motor = { {'Мотор кашлянул и замолчал, будто вспомнил обиду.','The engine coughed and fell silent as if it remembered an insult.'}, {'Под капотом вздохнуло, и стало слышно кузнечиков.','Something sighed under the bonnet, and one could hear the grasshoppers.'} } }
function F.breakdown(c, kind)
  c.broken = kind or (dice(2) == 1 and 'wheel' or 'motor'); c.tried = nil
  c.msg = (c.msg and c.msg .. ' ' or '') .. T(SAY[c.broken][dice(2)])
end
local function skill() local p = V.person; local n = max(Hero.craftLevel(p, 6), Hero.craftLevel(p, 19)); return n >= 35 and 1 or n >= 12 and 2 or 3 end
F.level = skill
-- begins a repair over whatever else lies on the desk
function F.begin(kind, id, back, more)
  if H.cur and not H.cur.stars then H.kept = H.cur end
  H.cur = nil
  local g = { id = id, lv = skill(), back = back, hard = 1 }; for k, v in pairs(more or {}) do g[k] = v end
  return H.gig(kind, g)
end
function F.price(c, back) local j = V.Jobs.current; local v = back == 'way' and Transit.getVehicle(c.v); return v and Transit.fixCost(v) or max(2, round((j and j.weeklyPay or 30) * 0.12)) end
local function late(c, back, t) if back == 'run' then V.Runs.lose(c, t) else V.Way.apply(c, { t = t }) end end
function F.self(c, back) if c.tried then return false end; return App.tx(function() c.msg = nil; return F.begin(c.broken, 'fix_' .. back, back) end) end
function F.hire(c, back)
  local n = F.price(c, back)
  if V.person.cash < n then V.err = L('Мастер просит ', 'The mechanic asks for ') .. V.dollars(n) .. L('. Столько у вас нет.', '. You do not have that much.'); return false end
  return App.tx(function() V.person.cash = V.person.cash - n; late(c, back, 50); c.broken, c.tried = nil, nil; c.msg = L('Мастер приехал, хмыкнул, стукнул один раз. Деньги взял за то, что знал куда.', 'The mechanic came, hummed and struck once. He took the money for knowing where.'); return true end)
end
function F.wait(c, back)
  return App.tx(function()
    if back == 'way' and (V.hour or 8) >= 19 then V.Way.night(); c = V.Way.cur; if not c then return true end else late(c, back, 150) end
    c.broken, c.tried = nil, nil; c.msg = L('Через два с лишним часа мимо ехал человек с ключами. Денег не взял, взял слово, что поможете следующему.', 'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.'); return true
  end)
end
function F.panel(c, y, back)
  if c.tried then y = V.wrap(L('Сами не справились. Остаётся мастер.', 'You did not manage it yourself. The mechanic is left.'), y, 444, 22, 2) + 4 end
  local top = 560
  if not c.tried then V.btn(8, top, 464, 56, c.broken == 'wheel' and L('Сменить колесо самому', 'Change the wheel yourself') or L('Искать поломку самому', 'Look for the fault yourself'), function() F.self(c, back) end) end
  V.btn(8, top + 62, 464, 56, L('Вызвать мастера · 50 мин, ', 'Call a mechanic · 50 min, ') .. V.dollars(F.price(c, back)), function() F.hire(c, back) end)
  V.btn(8, top + 124, 464, 56, L('Ждать попутной помощи · 2,5 ч', 'Wait for a kind soul · 2.5 h'), function() F.wait(c, back) end)
end
-- at home or in the garage
function F.service(v)
  local p, n = V.person, Transit.fixCost(v)
  if v.cond >= 9 then V.err = L('Чинить нечего.', 'Nothing to mend.'); return false end
  if p.cash < n then V.err = L('Нужно ', 'You need ') .. V.dollars(n) .. '.'; return false end
  return App.tx(function() p.cash = p.cash - n; v.cond = min(10, v.cond + 4); Transit.syncHere(); V.err = L('Починили. Счёт длиннее списка поломок.', 'Mended. The bill is longer than the list of faults.'); return true end)
end
function F.garage(v)
  local p = V.person
  if v.cond >= 9 then V.err = L('Чинить нечего.', 'Nothing to mend.'); return false end
  if F.day == now() then V.err = L('Сегодня вы уже лежали под машиной.', 'You have lain under the car today already.'); return false end
  if p.energy < 22 then V.err = L('Нужно 22 бодрости.', 'You need 22 energy.'); return false end
  if not V.Week.spend(120) then return false end
  return App.tx(function() F.day = now(); p.energy = p.energy - 12; return F.begin(v.kind == 'car' and dice(3) > 1 and 'motor' or 'wheel', 'fix_home', 'transit', { v = v.id }) end)
end
Gigs.NAMES.fix_run, Gigs.NAMES.fix_way, Gigs.NAMES.fix_home = {'На обочине','By the roadside'}, {'На обочине','By the roadside'}, {'Своими руками','With your own hands'}
local function learn(stars) if stars > 0 then Hero.gainCraft(V.person, 6, stars); return Hero.craftName(6) .. ' +' .. stars .. '. ' end; return '' end
local MIN = { 40, 35, 25, 15 }
function Gigs.ENDS.fix_run(c, stars)
  local r = V.Runs.cur; if not r then return '' end
  V.Runs.lose(r, MIN[stars + 1]); r.msg = nil
  if stars > 0 then r.broken, r.tried = nil, nil; return learn(stars) .. L('Ушло минут: ', 'It took minutes: ') .. MIN[stars + 1] .. '.' end
  r.tried = 1; return L('Нужен мастер, а он берёт деньгами.', 'A mechanic is needed, and he takes money.')
end
function Gigs.ENDS.fix_way(c, stars)
  local r = V.Way.cur; if not r then return '' end
  V.Way.apply(r, { t = MIN[stars + 1], e = -5 }); r.msg = nil
  if stars > 0 then r.broken, r.tried = nil, nil; return learn(stars) .. L('Ушло минут: ', 'It took minutes: ') .. MIN[stars + 1] .. '.' end
  r.tried = 1; return L('Нужен мастер, а он берёт деньгами.', 'A mechanic is needed, and he takes money.')
end
function Gigs.ENDS.fix_home(c, stars, g)
  local v = Transit.getVehicle(g.v); if not v then return '' end
  local n = ({ -1, 2, 4, 6 })[stars + 1]; v.cond = clamp(v.cond + n, 1, 10); Transit.syncHere()
  return stars == 0 and L('Стало хуже. Теперь только автосервис.', 'It got worse. Now only the garage can help.') or learn(stars) .. L('Состояние: ', 'Condition: ') .. v.cond .. '/10.'
end
-- who does it for a living
H.ROLE[34], H.ROLE[31], H.ROLE[110], H.ROLE[32], H.ROLE[33], H.ROLE[85] = 'motor', 'load', 'load', 'wheel', 'wheel', 'wheel'
H.BY[17] = 'wire'
H.CALL.wire = {'В новом доме темно, а жильцы уже въехали и держат лампочки в руках.','The new house is dark, and the tenants have moved in with bulbs in their hands.'}
H.CALL.wheel = {'Колесо на ободе, рейс через час, гайки помнят прошлый век.','The wheel is on its rim, the run is in an hour, and the nuts remember the last century.'}
H.CALL.motor = {'Машина директора молчит. Директор пока нет.','The director\'s car is silent. The director is not.'}
H.THANKS.wire = {'В доме, где вы тянули провод, до сих пор ни разу не перегорело. Соседи ходят смотреть.','In the house you wired nothing has blown yet. The neighbours come to look.'}
H.THANKS.wheel = {'Шофёр, которому вы ставили колесо, приехал сказать, что оно ещё круглое.','The driver you changed a wheel for came to say it is still round.'}
H.THANKS.motor = {'Мотор, который вы подняли, теперь заводится от взгляда. Вам передали привет и банку масла.','The engine you revived now starts at a glance. They send you greetings and a can of oil.'}
Gigs.GAME.wire, Gigs.GAME.wheel, Gigs.GAME.motor = {'электрическая цепь','a circuit'}, {'колесо','a wheel'}, {'мотор','an engine'}
Gigs.JOB[#Gigs.JOB + 1] = { 'shed', {'Провести свет в сарай','Put light in a shed'}, {'Хозяин боится темноты, корова электричества.','The owner fears the dark, the cow fears electricity.'}, 'wire', 150, 12, 1.1, 17, nil, nil, nil, 1895 }
Gigs.JOB[#Gigs.JOB + 1] = { 'flat', {'Колесо у обочины','A wheel by the road'}, {'Свадебная машина стоит, невеста держит фонарь.','The wedding car has stopped and the bride holds the lantern.'}, 'wheel', 90, 14, 0.9, 6, nil, nil, nil, 1912 }
Gigs.JOB[#Gigs.JOB + 1] = { 'tractor', {'Оживить трактор','Revive a tractor'}, {'Стоит с весны. В кабине уже свили гнездо, просили не шуметь.','It has stood since spring. There is a nest in the cab; please keep quiet.'}, 'motor', 150, 14, 1.2, 6, nil, nil, nil, 1920 }
App.reg('repair', { reset = function() F.day = nil end })
