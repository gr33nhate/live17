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

-- ---------------------------------------------------------------- 2. the wheel: four plain steps, one rule: the next nut lies across, never beside
G.wheel = { name = {'Сменить колесо','Change the wheel'}, at = { 438, 64 } }
Rules.add('wheel', G.wheel.name,
  {'Снять спущенное колесо и поставить запасное. Ошибок должно быть меньше четырёх.','Take off the flat wheel and put on the spare. Make fewer than four mistakes.'},
  {'Сначала решите, нужна ли машине опора. Потом откручивайте гайки: число на гайке это сколько раз её ещё повернуть. После каждого поворота берите гайку через одну, не соседнюю и не ту же: годные обведены. Думайте наперёд, чтобы не застрять.','First decide whether the car needs a support. Then undo the nuts: the number on a nut is how many turns it still needs. After each turn take the next nut but one, not a neighbour and not the same one: the good ones are ringed. Think ahead so as not to get stuck.'},
  {'Капля масла одна: после неё можно взять любую гайку. Без ошибок три звезды, с каждой ошибкой меньше.','There is one drop of oil: after it any nut may be taken. No mistakes is three stars, each mistake costs.'})
local STEP = { {'Опора','Support'}, {'Открутить','Undo'}, {'Поднять','Lift'}, {'Закрутить','Tighten'} }
local PLACE = {
  { {'Бутылка из багажника сама покатилась по дороге и скрылась за поворотом.','A bottle from the boot rolled off down the road by itself and vanished round the bend.'}, {'Машина поехала вслед за бутылкой. Поймали у канавы.','The car went after the bottle. You caught it by the ditch.'} },
  { {'Ночью шёл дождь. Каблук ушёл в обочину по самый шнурок.','It rained at night. Your heel sank into the roadside up to the lace.'}, {'Домкрат ушёл в землю, машина осталась на месте. Откопали.','The jack went down, the car stayed where it was. You dug it out.'} },
  { {'Сухая ровная дорога, хоть танцуй. Кузнечики уже начали.','A dry level road, fit for dancing. The grasshoppers have begun.'}, {'Подложили, постояли, убрали. Здесь и так всё стояло.','You put it there, stood a while and took it away. All was steady anyway.'} } }
function G.wheel.new(c, lv)
  c.st, c.where, c.n, c.err, c.oil, c.last = 1, dice(3), { 0, 0, 0, 0, 0 }, 0, 1, nil
  -- the turns are counted along a walk across the wheel, so there is always a way without mistakes
  local k = dice(5)
  local function go(d) k = (k - 1 + d) % 5 + 1; c.n[k] = c.n[k] + 1 end
  for _ = 1, 5 do go(2) end
  for _ = 1, 1 + lv * 2 do go(dice(2) == 1 and 2 or 3) end
end
local function bad(c, why)
  c.err = c.err + 1; c.msg = why
  if c.err >= 4 then finish(0, L('Колесо перекосило намертво. Гайки лежат в траве, и две из них кузнечики.', 'The wheel is jammed askew. The nuts lie in the grass, and two of them are grasshoppers.')); return true end
end
function G.wheel.prop(c, k) -- 1 stones, 2 a board, 3 nothing
  c.put = k ~= 3 and c.where == k and k or nil
  if c.where == k then c.msg = k == 3 and L('Верно: здесь и так ровно.', 'Right: it is level here.') or k == 1 and L('Камни под колёса. Машина передумала ехать.', 'Stones under the wheels. The car thought better of leaving.') or L('Доска под домкрат. Теперь он не утонет.', 'A board under the jack. It will not sink now.')
  else if bad(c, T(PLACE[c.where][2])) then return end; c.put = c.where ~= 3 and c.where or nil end
  c.st = 2
end
function G.wheel.across(c, k) return not c.last or (k - c.last) % 5 == 2 or (k - c.last) % 5 == 3 end
function G.wheel.nut(c, k)
  if c.st ~= 2 and c.st ~= 4 then return end
  if c.n[k] < 1 then V.err = c.st == 2 and L('Эта уже откручена.', 'This one is off already.') or L('Эта уже затянута.', 'This one is tight already.'); return end
  local fine = G.wheel.across(c, k) or c.free
  c.n[k] = c.n[k] - 1; c.msg = nil
  if not fine and bad(c, c.last == k and L('Та же гайка два раза подряд. Колесо скрипнуло и повернулось боком.', 'The same nut twice in a row. The wheel creaked and turned sideways.') or L('Соседняя гайка. Колесо перекосило.', 'A neighbouring nut. The wheel went askew.')) then return end
  c.free = nil; c.last = k
  local left = 0; for q = 1, 5 do left = left + c.n[q] end
  if left > 0 then return end
  if c.st == 2 then c.st, c.last, c.msg = 3, nil, nil; return end
  finish(c.err == 0 and 3 or c.err == 1 and 2 or 1, c.err == 0 and L('Колесо встало как родное. Старое легло в багажник думать.', 'The wheel sits as if born there. The old one lies in the boot, thinking.') or L('Едет. Слегка виляет, как собака, которая рада.', 'It goes. It wags a little, like a happy dog.'))
end
function G.wheel.lift(c) c.st, c.last, c.msg = 4, nil, nil; for q = 1, 5 do c.n[q] = 1 end end
-- the pictures: what is nearer is drawn first
local function tyre(x, y, r, flat)
  if flat then Pen.ball(x, y, 5, 1); Pen.ball(x, y, r * 0.5, 2); Pen.ball(x, y + 3, r + 5, 1, r - 5); return end
  Pen.ball(x, y, 5, 1); for k = 0, 4 do local a = k * 2 * pi / 5; Pen.ball(x + cos(a) * r * 0.36, y + sin(a) * r * 0.36, 2.5, 1) end
  Pen.ball(x, y, r * 0.58, 2); Pen.ball(x, y, r, 1)
end
local function scene(c)
  local old, up, slope = V.year < 1948, c.st == 3, c.where == 1 and 0.085 or 0
  local bx, by = 128, 372
  local function at(a, x, y) return bx + x * cos(a) - y * sin(a), by + x * sin(a) + y * cos(a) end
  local ang = slope - (up and 0.075 or 0)
  local function P(...) local q, o = { ... }, {}; for k = 1, #q, 2 do o[k], o[k + 1] = at(ang, q[k], q[k + 1]) end; return o end
  local function S(kind, ...) Pen.shape(P(...), kind) end
  local function E(x, y, r, kind, b) local a, d = at(ang, x, y); Pen.ball(a, d, r, kind, b) end
  local r = old and 37 or 34
  -- supports lie on the ground, not on the car
  local function G0(x, y) return at(slope, x, y) end
  if c.put == 1 then for _, q in ipairs({ { 46, 0 }, { -46, 0 } }) do local x, y = G0(q[1], q[2] - 9); Pen.shape(Pen.soft({ x - 13, y + 9, x - 10, y - 8, x + 4, y - 12, x + 13, y - 3, x + 13, y + 9 }, 1), 3) end end
  if up then
    local x, y = G0(150, 0); local _, t = at(ang, 150, old and -42 or -26)
    Pen.solid(x - 18, t, 36, 5); local h = y - t - 12
    for k = 0, 1 do local a, b = t + 5 + h * k / 2, t + 5 + h * (k + 1) / 2; Pen.path({ x - 14, a, x + 14, b }); Pen.path({ x + 14, a, x - 14, b }); Pen.path({ x - 11, a, x + 17, b }); Pen.path({ x + 11, a, x - 17, b }) end
    Pen.solid(x - 22, y - 8, 44, 8)
    if c.put == 2 then Pen.box(x - 40, y, 80, 9) end
    local a, b = at(ang, 210, -r); Pen.ball(a, b, 5, 1); Pen.ball(a, b, 15, 2) -- the bare hub
    local u, v = G0(304, 0); tyre(u, v - r, r) -- the spare waits
  elseif c.put == 2 then local x, y = G0(150, 0); Pen.box(x - 40, y - 2, 80, 9) end
  local sunk = c.where == 2 and 6 or 0
  do local x, y = at(ang, 0, -r + sunk); tyre(x, y, r) end
  if not up then local x, y = at(ang, 210, -r + sunk); tyre(x, y, r, true) end
  local function arch(x, R, base) local p = {}; for k = 0, 12 do local e = pi + k * pi / 12; p[#p + 1] = x + cos(e) * R; p[#p + 1] = base + sin(e) * R end; return P(table.unpack(p)) end
  if old then
    Pen.shape(arch(0, 50, -38), 4); Pen.shape(arch(210, 50, -38), 4); S(1, 44, -34, 166, -34, 166, -27, 44, -27)
    E(250, -98, 12, 2); E(250, -98, 5, 1); S(1, 244, -86, 250, -86, 250, -60, 244, -60)
    S(3, -24, -92, -24, -126, 24, -126, 24, -92); S(3, 34, -92, 34, -126, 84, -126, 90, -92)
    Pen.path(P(29, -130, 29, -40)); Pen.path(P(94, -86, 94, -40)); S(1, 68, -78, 84, -78, 84, -74, 68, -74)
    for k = 0, 5 do Pen.path(P(124 + k * 13, -82, 124 + k * 13, -52)) end
    S(1, 232, -96, 240, -96, 240, -40, 232, -40)
    S(1, -44, -140, 104, -140, 108, -132, -44, -132)
    S(2, -38, -34, -38, -134, 92, -134, 100, -96, 236, -92, 236, -34)
  else
    Pen.shape(arch(0, 42, -26), 2); Pen.shape(arch(210, 42, -26), 2)
    E(256, -56, 8, 2, 9); S(1, -66, -62, -58, -62, -58, -50, -66, -50)
    S(1, 236, -36, 270, -36, 270, -27, 236, -27); S(1, -74, -36, -44, -36, -44, -27, -74, -27)
    S(3, 12, -82, 30, -112, 72, -112, 72, -82); S(3, 79, -82, 79, -112, 116, -112, 150, -82)
    Pen.path(P(76, -116, 76, -30)); Pen.path(P(154, -78, 150, -30)); S(1, 84, -70, 100, -70, 100, -66, 84, -66); S(1, 12, -70, 28, -70, 28, -66, 12, -66)
    Pen.path(P(-60, -58, 250, -56))
    S(2, -66, -26, -68, -66, -56, -78, -6, -84, 20, -116, 34, -122, 112, -122, 124, -116, 162, -80, 246, -72, 264, -58, 266, -26)
  end
  -- the road and what stands by it
  local a1, b1 = at(slope, -124, 0)
  for e = 0, 3 do Pen.path({ 8, b1 + e + (8 - a1) * slope, 471, b1 + e + (471 - a1) * slope }) end
  if c.where == 1 then local x, y = G0(318, 0); Pen.solid(x - 3, y - 62, 5, 62); Pen.shape({ x - 22, y - 62, x, y - 100, x + 22, y - 62 }, 2); Pen.shape({ x - 9, y - 68, x + 9, y - 68, x + 9, y - 80 }, 1)
  elseif c.where == 2 then for k, q in ipairs({ { 58, 390, 34 }, { 190, 398, 44 }, { 330, 392, 50 }, { 424, 400, 30 } }) do Pen.ball(q[1], q[2], q[3], k % 2 == 0 and 4 or 3, 7) end
    for k = 0, 14 do local x, y = 20 + k * 31, 146 + k * 47 % 90; Pen.path({ x, y, x - 7, y + 16 }) end
  else for k = 0, 3 do Pen.solid(40 + k * 120, 396, 56, 5) end end
  for k = 0, 2 do local x = 28 + k * 170; local y = 158 + k * 47 % 30; Pen.path({ x, y, x + 10, y - 8, x + 20, y }) end
  Pen.hill(150, 340, 130, 70); Pen.hill(370, 340, 150, 96)
end
local X, Y0, R = 240, 280, 140
local function close(c)
  Pen.show('wheel_n' .. (c.st == 2 and 1 or 2), 8, 128, 471, 432, function()
    if c.st == 4 then Pen.ball(X, Y0, 20, 2) else Pen.ball(X, Y0, 20, 3) end
    for k = 0, 4 do local a = (k + 0.5) * 2 * pi / 5 - pi / 2; Pen.ball(X + cos(a) * 82, Y0 + sin(a) * 82, 11, 1) end
    Pen.ball(X, Y0, 100, 2); Pen.ball(X, Y0, 106, 2); Pen.ball(X, Y0, 121, 1); Pen.ball(X, Y0, 124, 2)
    if c.st == 2 then Pen.ball(X, Y0 + 6, R + 8, 1, R - 2) else Pen.ball(X, Y0, R, 1) end
    local p = {}; for k = 0, 24 do local a = pi + k * pi / 24; p[#p + 1] = X + cos(a) * 168; p[#p + 1] = Y0 + 16 + sin(a) * 160 end
    Pen.path(p); for e = 1, 2 do local q = {}; for k = 1, #p, 2 do q[k], q[k + 1] = p[k], p[k + 1] - e end; Pen.path(q) end; Pen.mark(p)
    Pen.path({ 8, Y0 + 16, X - 168, Y0 + 16 }); Pen.path({ X + 168, Y0 + 16, 471, Y0 + 16 }); Pen.lines(8, 150, 463, 9, 4)
    for e = 0, 3 do Pen.path({ 8, (c.st == 2 and 422 or 427) + e, 471, (c.st == 2 and 422 or 427) + e }) end
  end)
  local function hex(x, y, r) local p = {}; for e = 0, 6 do p[#p + 1] = round(x + cos(e * pi / 3) * r); p[#p + 1] = round(y + sin(e * pi / 3) * r) end; V.g:polyline(p) end
  for k = 1, 5 do
    local a = (k - 1) * 2 * pi / 5 - pi / 2; local x, z = round(X + cos(a) * 58), round(Y0 + sin(a) * 58)
    local n = c.n[k]
    if c.st == 2 and n == 0 then V.ink(x - 4, z - 4, 9, 9); hex(x, z, 10)
    elseif c.st == 4 and n == 0 then for r = 1, 18 do hex(x, z, r) end
    else
      hex(x, z, 19); hex(x, z, 18)
      if c.st == 2 then V.bold(x - 18, z - 12, tostring(n), 36, 22, true) else V.ink(x - 3, z - 3, 7, 7) end
      if c.last and (c.free or G.wheel.across(c, k)) then for r = 23, 26 do hex(x, z, r) end end
    end
    V.hit(x - 32, z - 32, 64, 64, act(function() G.wheel.nut(c, k) end), 'nut ' .. k)
  end
end
function G.wheel.draw(c, y)
  if not c.st then G.wheel.new(c, 2) end -- a wheel begun in an older version
  for k, t in ipairs(STEP) do local x = 8 + (k - 1) * 106
    if k == c.st then V.bold(x, 68, k .. '. ' .. T(t), 106, 16); V.line(x, 90, x + 92, 90); V.line(x, 91, x + 92, 91); V.line(x, 92, x + 92, 92) else V.text(x, 68, k .. '. ' .. T(t), 106, 16) end end
  local o = V.oy; V.oy = 0
  if c.st == 1 or c.st == 3 then Pen.show('wheel_c' .. c.st .. c.where .. (c.put or 0) .. (V.year < 1948 and 1 or 2), 8, 128, 471, 412, function() scene(c) end) else close(c) end
  V.oy = o
  local e = L('Ошибок: ', 'Mistakes: ') .. c.err .. L(' из 4', ' of 4')
  if c.st == 1 then
    local yy = V.wrap(T(PLACE[c.where][1]), 402, 444, 24, 3)
    V.bold(16, yy + 4, L('Что подложить?', 'What goes under?'), 440, 20)
    for k, t in ipairs({ L('Камни под колёса', 'Stones under the wheels'), L('Доску под домкрат', 'A board under the jack'), L('Ничего, и так стоит', 'Nothing, it stands well') }) do V.btn(8, 490 + (k - 1) * 56, 464, 50, t, act(function() G.wheel.prop(c, k) end)) end
  elseif c.st == 3 then
    V.wrap(L('Гайки сняты, машина на домкрате. Запасное колесо ждёт рядом.', 'The nuts are off and the car is on the jack. The spare is waiting.'), 406, 444, 24, 2)
    V.text(16, 462, e, 440, 18)
    V.btn(8, 500, 464, 62, L('Поставить запасное', 'Put on the spare'), act(function() G.wheel.lift(c) end))
  else
    V.bold(16, 424, e, 440, 19)
    local yy = 452; if c.msg then yy = V.wrap(c.msg, yy, 444, 24, 2) end
    if not c.msg or not c.last then V.wrap((c.free and L('Масло капнуло. Сейчас можно взять любую гайку.', 'The oil has dripped. Any nut will do now.'))
      or (not c.last and (c.st == 2 and L('Откручивайте гайки. Число это сколько поворотов осталось. Начните с любой.', 'Undo the nuts. The number is how many turns are left. Begin with any.') or L('Теперь закрутите каждую по разу. Начните с любой.', 'Now tighten each one once. Begin with any.')))
      or L('Следующая через одну: годные обведены.', 'Next but one: the good ones are ringed.'), yy, 444, 24, 3) end
    if c.st == 2 then V.btn(8, 548, 464, 56, c.free and L('Капнули: берите любую', 'Dripped: take any') or c.oil > 0 and L('Капнуть масла · один раз', 'A drop of oil · once') or L('Масло кончилось', 'The oil is gone'), act(function() if c.oil > 0 and c.last then c.oil, c.free, c.msg = 0, 1, nil elseif c.oil > 0 then V.err = L('Пока не нужно: начать можно с любой.', 'Not needed yet: begin with any.') end end)) end
  end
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
