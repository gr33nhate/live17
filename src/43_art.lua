-- 43_art.lua: the burin for small scenes. Everything is drawn from the front to the back with the hidden lines left out (see 01b_iso.lua),
-- worked out once and kept; also the page with the rules of a game and the seal that ends it
local V = App.V
local Iso = V.Iso
local fl, min, max, round, abs = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.abs
local L = V.L
local path, mark = Iso.path, Iso.mark
local Pen = {}
V.Pen = Pen
local sin, cos, pi = math.sin, math.cos, math.pi

-- ---------------------------------------------------------------- ready pictures
local kept, order = {}, {}
-- x0..y1 in real pixels; fn draws with the parts below. view = { hx, hy, ox, oy } for a bird's-eye plan
function Pen.show(key, x0, y0, x1, y1, fn, view)
  local out = kept[key]
  if not out then
    view = view or { 0.5, 0.5, 0, 0 }
    Iso.begin(x0, y0, x1, y1, view[1], view[2], view[3], view[4]); Iso.at(0, 0)
    local lod = Iso.lod; Iso.lod = 0
    fn()
    Iso.lod = lod
    V.pause(4) -- a break between a big picture and its tidying, so the reader does not think the app hung
    out = Iso.tidy(14); Iso.out = {}
    kept[key] = out; order[#order + 1] = key
    if #order > 4 then kept[table.remove(order, 1)] = nil end
  end
  if V.dry then return end
  Iso.show(out)
end
function Pen.forget() kept, order = {}, {} end

-- ---------------------------------------------------------------- parts
local function box(x, y, w, h) path({ x, y, x + w, y, x + w, y + h, x, y + h, x, y }); mark({ x, y, x + w, y, x + w, y + h, x, y + h }) end
-- a closed figure through soft corners
local function soft(p, times)
  for _ = 1, times or 2 do
    local q, n = {}, #p
    for k = 1, n, 2 do
      local a, b = p[k], p[k + 1]; local c, d = p[k + 2] or p[1], p[k + 3] or p[2]
      local m = #q; q[m + 1], q[m + 2], q[m + 3], q[m + 4] = a * 0.75 + c * 0.25, b * 0.75 + d * 0.25, a * 0.25 + c * 0.75, b * 0.25 + d * 0.75
    end
    p = q
  end
  return p
end
-- rows of a figure: step 1 makes it black; part = which share of a row is drawn, counted from the right
local function rows(p, step, part, from)
  local lo, hi = 1e9, -1e9
  for k = 2, #p, 2 do lo = min(lo, p[k]); hi = max(hi, p[k]) end
  local line, flip, before = {}, false, 0
  local function out() if #line >= 4 then path(line) end; line = {} end
  for y = fl(lo) + 1, fl(hi), step do
    local xs, n = {}, #p
    for k = 1, n, 2 do
      local a, b, c, d = p[k], p[k + 1], p[k + 2] or p[1], p[k + 3] or p[2]
      if (b <= y) ~= (d <= y) then xs[#xs + 1] = a + (c - a) * (y - b) / (d - b) end
    end
    table.sort(xs)
    if #xs ~= before then out() end
    before = #xs
    for k = 1, #xs - 1, 2 do
      local a, b = xs[k], xs[k + 1]
      if part then a = a + (b - a) * (1 - part) * (1 + (y * 7 % 5 - 2) * 0.12); if from then b = b - (b - a) * from end end
      if b - a >= 1 then
        if flip then a, b = b, a end; flip = not flip
        if #xs > 2 then path({ a, y, b, y }) else local m = #line; line[m + 1], line[m + 2], line[m + 3], line[m + 4] = a, y, b, y end
      end
    end
  end
  out()
end
-- kind: 1 black, 2 white, 3 shaded on the right, 4 grey all over
local function shape(p, kind, smooth)
  if smooth then p = soft(p, smooth) end
  if kind == 1 then rows(p, 1) elseif kind == 3 then rows(p, 3, 0.45) elseif kind == 4 then rows(p, 3) end
  local q = {}; for k = 1, #p do q[k] = p[k] end; q[#q + 1] = p[1]; q[#q + 1] = p[2]
  path(q); mark(p)
end
local function oval(x, y, a, b, n) local p = {}; n = n or 14; for k = 0, n - 1 do local e = k / n * 2 * pi; p[#p + 1] = x + a * cos(e); p[#p + 1] = y + (b or a) * sin(e) end; return p end
local function ball(x, y, r, kind, b) shape(oval(x, y, r, b, r > 60 and 44 or r > 12 and 20 or 12), kind or 1) end
local function limb(x1, y1, r1, x2, y2, r2, kind)
  local d = max(1, ((x2 - x1) ^ 2 + (y2 - y1) ^ 2) ^ 0.5); local a, b = (x2 - x1) / d, (y2 - y1) / d
  shape({ x1 - a * r1 * 0.6 - b * r1, y1 - b * r1 * 0.6 + a * r1, x2 + a * r2 * 0.6 - b * r2, y2 + b * r2 * 0.6 + a * r2, x2 + a * r2 - 0, y2 + b * r2, x2 + a * r2 * 0.6 + b * r2, y2 + b * r2 * 0.6 - a * r2, x1 - a * r1 * 0.6 + b * r1, y1 - b * r1 * 0.6 - a * r1 }, kind)
end
local function slope(x, y, w, h, step) -- slanting strokes inside a rectangle
  for a = step, w + h - 1, step do path({ x + min(a, w), y + max(0, a - w), x + max(0, a - h), y + min(a, h) }) end
end
local function lines(x, y, w, h, step) Iso.hatch(x, y, x, y + h, x + w, y + h, x + w, y, step or 3) end
Pen.box, Pen.shape, Pen.ball, Pen.limb, Pen.slope, Pen.lines, Pen.oval, Pen.soft, Pen.path, Pen.mark = box, shape, ball, limb, slope, lines, oval, soft, path, mark
function Pen.solid(x, y, w, h) shape({ x, y, x + w, y, x + w, y + h, x, y + h }, 1) end
function Pen.tree(x, y, s, fir) Iso.tree(x + y, y - x, s, fir) end

-- a person, h pixels from the hat to the soles. o: coat (1 black, 2 white, 3 shaded), legs, hat ('cap','bowler','top','helm','scarf'), fem, back (seen from behind),
-- arms = { x, y of the front hand, x, y of the back hand } in hundredths of the height from the soles, face = -1 or 1
function Pen.man(x, g, h, o)
  o = o or {}
  local k = h / 100
  local function X(a) return x + a * k end
  local function Y(b) return g - b * k end
  local d, coat = o.face or 1, o.coat or 1
  local arm = o.arms or { 15, 46, -15, 46 }
  local function reach(sx, hx, hy, kind)
    local mx, my = (sx + hx) / 2 + (hx >= sx and 3 or -3), (74 + hy) / 2 - 5
    ball(X(hx), Y(hy), max(1, 3.4 * k), 2); limb(X(mx), Y(my), 3.8 * k, X(hx), Y(hy), 3 * k, kind); limb(X(sx), Y(73), 4.8 * k, X(mx), Y(my), 4 * k, kind)
  end
  if o.hold then o.hold(X, Y, k) end
  reach(9 * d, arm[1] * d, arm[2], coat)
  -- the head
  local hy = 89
  if o.hat == 'cap' then shape({ X(-8), Y(hy + 3), X(-7), Y(hy + 9), X(0), Y(hy + 11), X(7), Y(hy + 9), X(8), Y(hy + 4), X(8 + 5 * d), Y(hy + 3), X(-8 + 5 * min(0, d)), Y(hy + 3) }, 1)
  elseif o.hat == 'bowler' then shape({ X(-12), Y(hy + 3), X(12), Y(hy + 3), X(12), Y(hy + 5), X(7), Y(hy + 5), X(6), Y(hy + 11), X(-6), Y(hy + 11), X(-7), Y(hy + 5), X(-12), Y(hy + 5) }, 1)
  elseif o.hat == 'top' then shape({ X(-12), Y(hy + 3), X(12), Y(hy + 3), X(12), Y(hy + 5), X(7), Y(hy + 5), X(7), Y(hy + 18), X(-7), Y(hy + 18), X(-7), Y(hy + 5), X(-12), Y(hy + 5) }, 1)
  elseif o.hat == 'helm' then shape({ X(-9), Y(hy + 2), X(9), Y(hy + 2), X(8), Y(hy + 8), X(1), Y(hy + 12), X(0), Y(hy + 16), X(-1), Y(hy + 12), X(-8), Y(hy + 8) }, 3)
  elseif o.hat == 'scarf' then shape({ X(-8), Y(hy - 8), X(-9), Y(hy + 4), X(0), Y(hy + 10), X(9), Y(hy + 4), X(8), Y(hy - 8), X(5), Y(hy - 2), X(5), Y(hy + 3), X(-5), Y(hy + 3), X(-5), Y(hy - 2) }, 4)
  elseif o.fem then shape({ X(-9), Y(hy - 6), X(-9), Y(hy + 5), X(-3), Y(hy + 10), X(4), Y(hy + 10), X(9), Y(hy + 5), X(9), Y(hy - 6), X(6), Y(hy - 2), X(5), Y(hy + 4), X(-5), Y(hy + 4), X(-6), Y(hy - 2) }, 1)
  else shape({ X(-8), Y(hy), X(-7), Y(hy + 7), X(0), Y(hy + 10), X(7), Y(hy + 7), X(8), Y(hy), X(5), Y(hy + 4), X(-5), Y(hy + 4) }, 1) end
  if o.back then ball(X(0), Y(hy), 7.4 * k, 1) else
    if h >= 60 then path({ X(2 * d - 3), Y(hy), X(2 * d - 1), Y(hy) }); path({ X(2 * d + 2), Y(hy), X(2 * d + 4), Y(hy) }); path({ X(2 * d), Y(hy - 4), X(2 * d + 3), Y(hy - 4) }) end
    ball(X(0), Y(hy), 7.4 * k, 2, 8 * k)
  end
  -- collar, coat, skirt or trousers
  if coat ~= 2 and h >= 56 and not o.back then shape({ X(-3), Y(80), X(3), Y(80), X(1), Y(66), X(0), Y(64) }, 2) end
  if o.belt then shape({ X(-9), Y(53), X(9), Y(53), X(9), Y(50), X(-9), Y(50) }, coat == 1 and 2 or 1) end
  if o.fem then shape({ X(-9), Y(78), X(9), Y(78), X(8), Y(60), X(15), Y(16), X(-15), Y(16), X(-8), Y(60) }, coat)
  else shape({ X(-10), Y(78), X(10), Y(78), X(11), Y(60), X(11), Y(44), X(-11), Y(44), X(-11), Y(60) }, coat) end
  local lk = o.legs or (coat == 1 and 4 or 1)
  local st = o.step and 7 or 0
  for s = -1, 1, 2 do local fx = s * (5 + st)
    shape({ X(fx - 3), Y(3), X(fx + 3 + 4 * max(0, d)), Y(3), X(fx + 3 + 4 * max(0, d)), Y(0), X(fx - 3 - 4 * max(0, -d)), Y(0), X(fx - 3 - 4 * max(0, -d)), Y(3) }, 1)
    shape({ X(s * 5 - 4.4), Y(o.fem and 17 or 45), X(s * 5 + 4.4), Y(o.fem and 17 or 45), X(fx + 3.4), Y(3), X(fx - 3.4), Y(3) }, o.fem and 2 or lk)
  end
  reach(-9 * d, arm[3] * d, arm[4], coat)
end
-- a small house by its ground line: front wall, side wall, roof and chimney
function Pen.house(x, g, s, big)
  local w, d, h, r = s, s * 0.6, s * (big and 0.9 or 0.45), s * 0.42
  shape({ x - w * 0.24, g - h * 0.2 - 1, x - w * 0.24, g, x - w * 0.08, g, x - w * 0.08, g - h * (big and 0.35 or 0.7), x - w * 0.24, g - h * (big and 0.35 or 0.7) }, 1)
  for f = 0, big and 2 or 0 do for k = 0, 1 do local a, b = x - w * 0.5 + w * (0.12 + k * 0.5), g - h * (big and 0.42 + f * 0.2 or 0.75); if not (f == 0 and k == 0 and not big) then box(a, b, w * 0.16, s * 0.13) end end end
  box(x + w * 0.2, g - h - r - s * 0.16, s * 0.1, r * 0.7)
  local a, b, c = x - w * 0.56, x + w * 0.5, g - h
  shape({ a, c, a + d * 0.35, c - r, b + d * 0.1, c - r, b, c }, 4)
  Iso.hatch(b, c, b + d * 0.5, c - 3, b + d * 0.5, g - 3, b, g, 3); path({ b, g, b + d * 0.5, g - 4, b + d * 0.5, c - 4, b + d * 0.1, c - r }); mark({ b, g, b + d * 0.5, g - 4, b + d * 0.5, c - 4, b + d * 0.1, c - r, b, c })
  box(x - w * 0.5, c, w, h)
end
function Pen.water(x, y, a, b) for k = -1, 1 do path({ x - a * 0.5 + k * 5, y + k * b * 0.42, x + a * 0.4 + k * 4, y + k * b * 0.42 }) end; shape(soft({ x - a, y + 2, x - a * 0.5, y - b, x + a * 0.4, y - b * 0.8, x + a, y - 2, x + a * 0.6, y + b, x - a * 0.5, y + b * 0.8 }), 2) end
function Pen.wheat(x, y) local p = {}; for k = -1, 1 do local a = x + k * 8; for q, v in ipairs({ a, y, a, y - 15, a - 3, y - 19, a, y - 12, a + 3, y - 18, a, y - 9, a - 4, y - 14, a, y - 7, a, y }) do p[#p + 1] = v end end; path(p) end
function Pen.hill(x, y, w, h) local p = {}; for k = 0, 8 do local t = k / 8; p[#p + 1] = x - w + 2 * w * t; p[#p + 1] = y - h * sin(pi * t) end; for k = 5, 7 do local t = k / 8; local a, b = x - w + 2 * w * t, y - h * sin(pi * t); path({ a, b + 2, a + 4, b + h * 0.55 }); path({ a - 5, b + 1, a, b + h * 0.6 }) end; path(p); mark(p) end
-- a street lamp with its light
function Pen.lamp(x, g, h)
  shape({ x - 7, g - h, x + 7, g - h, x + 5, g - h + 14, x - 5, g - h + 14 }, 2); shape({ x - 9, g - h, x, g - h - 7, x + 9, g - h }, 1)
  for k = 0, 6 do local a = pi * (0.1 + k * 0.8 / 6); path({ x + cos(a) * 14, g - h + 8 + sin(a) * 12, x + cos(a) * 30, g - h + 8 + sin(a) * 26 }) end
  Pen.solid(x - 1.5, g - h + 14, 3, h - 14); Pen.solid(x - 5, g - 5, 10, 5)
end

-- ---------------------------------------------------------------- the seal at the end of a game: 0 failed .. 3 brilliant
local WORD = { {'Не вышло','It failed'}, {'Вышло, но без блеска','Done, without shine'}, {'Хорошо сделано','Well done'}, {'Блестяще!','Brilliant!'} }
function Pen.seal(stars, word)
  local x, y = 240, 190
  Pen.show('seal' .. stars, 60, 92, 420, 290, function()
    if stars == 0 then -- a sheet torn in two
      for e = -1, 1, 2 do local a = x + e * 40
        for k = 0, 4 do path({ a - 24, y - 46 + k * 20 + e * 3, a + 24, y - 46 + k * 20 + e * 3 }) end
        local inner, outer = x + e * 9, x + e * 78
        shape({ outer, y - 72 + e * 4, inner + e * 4, y - 72 - e * 4, inner - 4, y - 50, inner + 5, y - 30, inner - 5, y - 8, inner + 6, y + 14, inner - 4, y + 36, inner + 3, y + 66, outer, y + 70 + e * 4 }, e > 0 and 3 or 2)
      end
      return
    end
    -- a tick cut into a shield
    for q = 0, 5 do path({ x - 19, y - 8 + q, x - 6, y + 8 + q, x + 22, y - 22 + q }) end
    mark({ x - 20, y - 8, x - 6, y + 14, x + 23, y - 22, x + 22, y - 16 }); mark({ x - 20, y - 9, x - 5, y + 6, x - 6, y + 14 })
    ball(x, y - 2, 33, 2); ball(x, y - 2, 37, 1)
    if stars == 3 then ball(x, y - 2, 43, 2) end
    -- laurels
    if stars >= 2 then for e = -1, 1, 2 do for k = 0, 8 do
      local a = pi * (0.42 - k * 0.12); local cx, cy = x + e * cos(a) * 60, y - 2 + sin(a) * 60
      local u, v = -sin(a) * e, -cos(a) * -1
      local dx, dy = e * (cos(a) * 0.55 + sin(a) * 0.85), sin(a) * 0.55 - cos(a) * 0.85
      shape({ cx, cy, cx + dx * 9 - dy * 5, cy + dy * 9 + dx * 5, cx + dx * 21, cy + dy * 21, cx + dx * 9 + dy * 5, cy + dy * 9 - dx * 5 }, e * (u + v) > 0 and 1 or 3, 1)
      dx, dy = e * (-cos(a) * 0.5 + sin(a) * 0.8), -sin(a) * 0.5 - cos(a) * 0.8
      shape({ cx, cy, cx + dx * 7 - dy * 4, cy + dy * 7 + dx * 4, cx + dx * 15, cy + dy * 15, cx + dx * 7 + dy * 4, cy + dy * 7 - dx * 4 }, 1, 1)
    end end end
    -- the ribbon
    for e = -1, 1, 2 do shape({ x + e * 4, y + 36, x + e * 26, y + 30, x + e * 40, y + 84, x + e * 27, y + 78, x + e * 20, y + 90 }, e > 0 and 4 or 2) end
    if stars == 3 then for k = 0, 35 do local a = k * pi / 18; local r, s = k % 2 == 0 and 92 or 100, k % 2 == 0 and 112 or 106; if sin(a) < 0.75 then path({ x + cos(a) * r, y + sin(a) * r * 0.9, x + cos(a) * s, y + sin(a) * s * 0.9 }) end end end
  end)
  V.bold(10, 296 - V.oy, word or L(WORD[stars + 1][1], WORD[stars + 1][2]), 460, 30, true)
end

-- ---------------------------------------------------------------- the rules: what to do, how, and when it ends. Shown once by itself, later by the question mark
local Rules = { over = nil, seen = {} }
V.Rules = Rules
local PAGE = {}
Rules.PAGE = PAGE
function Rules.add(key, name, ...) PAGE[key] = { name, ... } end
-- the rules go into the common text box: what does not fit above the button is turned over in pages
local HEAD = { {'Что нужно','The aim'}, {'Как играть','How to play'}, {'Чем кончится','How it ends'} }
function Rules.page(key, y, bottom)
  local r, b = PAGE[key], {}
  for k = 2, #r do b[#b + 1] = { L(HEAD[k - 1][1], HEAD[k - 1][2]), L(r[k][1], r[k][2]) } end
  local _, n = V.flow(b, y, bottom or 760, 'rules:' .. key)
  return n
end
-- call it first on a game's own screen: true means the rules are shown instead
function Rules.gate(key)
  local r = PAGE[key]
  if Rules.seen[key] and Rules.over ~= key then return false end
  V.header(L(r[1][1], r[1][2]), L('правила', 'the rules'))
  Rules.page(key, 84, 592)
  V.btn(8, 600, 464, 70, L('Понятно', 'I see'), function() Rules.seen[key] = 1; Rules.over = nil; V.dirty = true end)
  return true
end
function Rules.mark(key, x, y, fn)
  x, y = x or 440, y or 67
  V.cut(x, y, 30, 28); V.box(x, y, 30, 28); V.bold(x, y + 3, '?', 30, 20, true)
  V.hit(x, y, 30, 28, fn or function() Rules.over = key end, '?')
end
App.reg('art', {
  reset = function() Rules.over, Rules.seen = nil, {} end,
  extra = function() return Rules.seen end,
  setExtra = function(x) Rules.over, Rules.seen = nil, x or {} end,
})
