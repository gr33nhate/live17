-- 01b_iso.lua: bird's-eye drawing. The reader only has thin lines and rectangles, so the game itself works out
-- what hides what: things are drawn from the front to the back, and every finished wall or roof closes its pixels
local V = App.V
local fl, min, max, round = App.math.fl, App.math.min, App.math.max, App.math.round
local Iso = { out = {}, lod = 0 }
V.Iso = Iso
local WORDS, BITS = 16, 30
local black = {} -- what the pen has drawn already
local mask, X0, Y0, X1, Y1 = {}, 0, 0, 479, 799
local hx, hy, ox, oy = 40, 25, 240, 190
local bu, bv = 0, 0 -- the plot being drawn
local FULL = (1 << BITS) - 1

function Iso.begin(x0, y0, x1, y1, w, h, cx, cy)
  X0, Y0, X1, Y1 = x0, y0, x1, y1
  hx, hy, ox, oy = w, h, cx, cy
  mask = {}
  for k = 0, (y1 - y0 + 1) * WORDS do mask[k] = 0 end
  black = {}
  for k = 0, (y1 - y0 + 1) * WORDS do black[k] = 0 end
  Iso.out = {}
end
function Iso.at(u, v) bu, bv = u, v end
local function P(u, v, z) u, v = u + bu, v + bv; return ox + (u - v) * hx, oy + (u + v) * hy - (z or 0) end
Iso.P = P

-- Close a figure {x1, y1, x2, y2, ...}
local function mark(p)
  local n = #p
  local lo, hi = 1e9, -1e9
  for k = 2, n, 2 do if p[k] < lo then lo = p[k] end; if p[k] > hi then hi = p[k] end end
  for y = max(Y0, fl(lo + 0.5)), min(Y1, fl(hi + 0.5)) do
    local a, b = 1e9, -1e9
    local yy = min(hi, max(lo, y))
    local px, py = p[n - 1], p[n]
    for k = 1, n, 2 do
      local qx, qy = p[k], p[k + 1]
      if (py <= yy and qy >= yy) or (qy <= yy and py >= yy) then
        if py == qy then
          if px < a then a = px end; if qx < a then a = qx end; if px > b then b = px end; if qx > b then b = qx end
        else
          local x = px + (yy - py) * (qx - px) / (qy - py)
          if x < a then a = x end; if x > b then b = x end
        end
      end
      px, py = qx, qy
    end
    a, b = max(0, fl(a + 0.5)), min(479, fl(b + 0.5))
    if a <= b then
      local row = (y - Y0) * WORDS
      local wa, wb = a // BITS, b // BITS
      for w = wa, wb do
        local m = FULL
        if w == wa then m = m & (FULL << (a % BITS)) end
        if w == wb then m = m & (FULL >> (BITS - 1 - b % BITS)) end
        mask[row + w] = mask[row + w] | (m & FULL)
      end
    end
  end
end
Iso.mark = mark

-- A pen line; only what is still open gets onto the paper
local function path(p)
  local out = Iso.out
  local cur
  local lx, ly
  local function add(x, y)
    if not cur or #cur >= 112 then
      local from = cur
      cur = {}
      if from then cur[1], cur[2] = from[#from - 1], from[#from] end
      out[#out + 1] = cur
    end
    cur[#cur + 1] = x; cur[#cur + 1] = y
  end
  local on = false
  for k = 1, #p - 3, 2 do
    local xa, ya, xb, yb = fl(p[k] + 0.5), fl(p[k + 1] + 0.5), fl(p[k + 2] + 0.5), fl(p[k + 3] + 0.5)
    local n = max(math.abs(xb - xa), math.abs(yb - ya))
    if ya < Y0 and yb < Y0 or ya > Y1 and yb > Y1 or xa < X0 and xb < X0 or xa > X1 and xb > X1 then
      if on and (cur[#cur - 1] ~= lx or cur[#cur] ~= ly) then add(lx, ly) end
      on, n = false, -1
    end
    local sx, sy = n > 0 and (xb - xa) / n or 0, n > 0 and (yb - ya) / n or 0
    for q = (k == 1 and 0 or 1), n do
      local x, y = (xa + sx * q + 0.5) // 1 | 0, (ya + sy * q + 0.5) // 1 | 0
      local w, bit = 0, 0
      local free = x >= X0 and x <= X1 and y >= Y0 and y <= Y1
      if free then w = (y - Y0) * WORDS + x // BITS; bit = 1 << (x % BITS); free = mask[w] & bit == 0 end
      if free then
        if not on then cur = nil; add(x, y); on = true end
        lx, ly = x, y
        black[w] = black[w] | bit
      elseif on then
        if cur[#cur - 1] ~= lx or cur[#cur] ~= ly then add(lx, ly) end
        on = false
      end
    end
    if on and (cur[#cur - 1] ~= xb or cur[#cur] ~= yb) then add(xb, yb) end
  end
end
Iso.path = path
-- points given on the ground plan: {u, v, z, ...}
local function line(t)
  local p = {}
  for k = 1, #t, 3 do p[#p + 1], p[#p + 2] = P(t[k], t[k + 1], t[k + 2]) end
  path(p)
end
Iso.line = line
local function cover(t)
  local p = {}
  for k = 1, #t, 3 do p[#p + 1], p[#p + 2] = P(t[k], t[k + 1], t[k + 2]) end
  mark(p)
end
Iso.cover = cover
-- Parallel strokes between the sides a-b and d-c, one pen line for all of them
local function hatch(ax, ay, bx, by, cx, cy, dx, dy, step)
  if Iso.lod > 0 then step = step + Iso.lod end
  local len = max(math.abs(bx - ax), math.abs(by - ay), math.abs(cx - dx))
  local n = fl(len / step)
  if n < 1 then return end
  local p, flip = {}, false
  for k = 1, n do
    local t = k / (n + 1)
    local x1, y1, x2, y2 = ax + (bx - ax) * t, ay + (by - ay) * t, dx + (cx - dx) * t, dy + (cy - dy) * t
    if flip then x1, y1, x2, y2 = x2, y2, x1, y1 end
    flip = not flip
    p[#p + 1] = x1; p[#p + 1] = y1; p[#p + 1] = x2; p[#p + 1] = y2
  end
  path(p)
end
Iso.hatch = hatch
local function quad(a, b, c, d, step) -- corners as {u,v,z}
  local ax, ay = P(a[1], a[2], a[3]); local bx, by = P(b[1], b[2], b[3]); local cx, cy = P(c[1], c[2], c[3]); local dx, dy = P(d[1], d[2], d[3])
  hatch(ax, ay, bx, by, cx, cy, dx, dy, step)
end

-- A row of dark windows on a wall from A to B; the pen runs along the sill between them
local function windows(ax, ay, bx, by, z, h, n, w)
  local p = {}
  local len = bx - ax
  for k = 1, n do
    local c = ax + len * k / (n + 1) - w / 2
    for q = 0, w - 1 do
      local x = c + q
      local y = ay + (by - ay) * (x - ax) / len - z
      local a, b = y, y - h
      if q % 2 == 1 then a, b = b, a end
      p[#p + 1] = x; p[#p + 1] = a; p[#p + 1] = x; p[#p + 1] = b
    end
    if w % 2 == 1 then local x = c + w - 1; p[#p + 1] = x; p[#p + 1] = ay + (by - ay) * (x - ax) / len - z end
  end
  if #p >= 4 then path(p) end
end

-- Walls of a block. o: nl, nr = windows in a row on the left and the right wall; fl = floors; dark = step of shading (0 = none); bare = no roof line
local function walls(u0, v0, u1, v1, z0, z1, o)
  o = o or {}
  local lx, ly = P(u0, v1, z0); local mx, my = P(u1, v1, z0); local rx, ry = P(u1, v0, z0)
  local h = z1 - z0
  local f = o.fl or 1
  local fh = h / f
  local wh = max(2, min(o.wh or 5, fl(fh * 0.5)))
  if (o.nl or 0) > 0 then for k = 0, f - 1 do windows(lx, ly, mx, my, k * fh + fh * 0.32, wh, o.nl, o.w or 2) end end
  if (o.dark or 3) > 0 then hatch(mx, my, rx, ry, rx, ry - h, mx, my - h, o.dark or 3) end
  line({ u0, v1, z0, u1, v1, z0, u1, v0, z0, u1, v0, z1, u1, v1, z1, u1, v1, z0, u1, v1, z1, u0, v1, z1, u0, v1, z0 })
  cover({ u0, v1, z0, u1, v1, z0, u1, v0, z0, u1, v0, z1, u1, v1, z1, u0, v1, z1 })
end
Iso.walls = walls
local function flat(u0, v0, u1, v1, z, rim)
  rim = rim or 0.06
  line({ u0, v1, z, u0, v0, z, u1, v0, z, u1, v1, z, u0, v1, z })
  if rim > 0 then line({ u0 + rim, v1 - rim, z, u0 + rim, v0 + rim, z, u1 - rim, v0 + rim, z, u1 - rim, v1 - rim, z, u0 + rim, v1 - rim, z }) end
  cover({ u0, v1, z, u0, v0, z, u1, v0, z, u1, v1, z })
end
Iso.flat = flat
-- A roof with a ridge along u or v, r pixels high
local function gable(u0, v0, u1, v1, z, r, axis, step)
  local e = 0.035
  u0, v0, u1, v1 = u0 - e, v0 - e, u1 + e, v1 + e
  step = step or 3
  if axis == 'v' then
    local m = (u0 + u1) / 2
    quad({ u1, v1, z }, { u1, v0, z }, { m, v0, z + r }, { m, v1, z + r }, max(2, step - 1))
    line({ u0, v1, z, u1, v1, z, m, v1, z + r, u0, v1, z, m, v1, z + r, m, v0, z + r, u1, v0, z, u1, v1, z })
    cover({ u0, v1, z, u1, v1, z, u1, v0, z, m, v0, z + r, m, v1, z + r })
  else
    local m = (v0 + v1) / 2
    quad({ u0, v1, z }, { u1, v1, z }, { u1, m, z + r }, { u0, m, z + r }, step + 2)
    quad({ u1, v1, z }, { u1, v0, z }, { u1, m, z + r }, { u1, m, z + r }, 2)
    line({ u1, v0, z, u1, v1, z, u1, m, z + r, u1, v0, z, u1, v1, z, u0, v1, z, u0, m, z + r, u1, m, z + r })
    cover({ u0, v1, z, u1, v1, z, u1, v0, z, u1, m, z + r, u0, m, z + r })
  end
end
Iso.gable = gable
local function hip(u0, v0, u1, v1, z, r, step)
  local e = 0.035
  u0, v0, u1, v1 = u0 - e, v0 - e, u1 + e, v1 + e
  local du, dv = u1 - u0, v1 - v0
  local a, b, c, d -- the two ends of the ridge
  if du >= dv then a, b, c, d = u0 + dv / 2, v0 + dv / 2, u1 - dv / 2, v0 + dv / 2 else a, b, c, d = u0 + du / 2, v1 - du / 2, u0 + du / 2, v0 + du / 2 end
  step = step or 3
  local p1, p2 = { a, b, z + r }, { c, d, z + r }
  if du >= dv then
    quad({ u0, v1, z }, { u1, v1, z }, p2, p1, step + 2); quad({ u1, v1, z }, { u1, v0, z }, p2, p2, 2)
    line({ u0, v1, z, u1, v1, z, u1, v0, z, c, d, z + r, u1, v1, z, c, d, z + r, a, b, z + r, u0, v1, z })
    cover({ u0, v1, z, u1, v1, z, u1, v0, z, c, d, z + r, a, b, z + r })
  else
    quad({ u0, v1, z }, { u1, v1, z }, p1, p1, step + 2); quad({ u1, v1, z }, { u1, v0, z }, p2, p1, 2)
    line({ u0, v1, z, u1, v1, z, u1, v0, z, c, d, z + r, a, b, z + r, u1, v1, z, a, b, z + r, u0, v1, z })
    cover({ u0, v1, z, u1, v1, z, u1, v0, z, c, d, z + r, a, b, z + r })
  end
end
Iso.hip = hip
-- A round thing: chimney, tank, tower. rt = radius at the top; cap: nil flat, 'dome', 'cone'
local function round3(u, v, r, rt, z0, z1, cap, dark)
  local x, y = P(u, v, 0)
  local k = hy / hx
  local p = {}
  local function arc(cx, cy, rr, from, to, n) for q = 0, n do local a = from + (to - from) * q / n; p[#p + 1] = cx + rr * math.cos(a); p[#p + 1] = cy + rr * k * math.sin(a) end end
  local n = r >= 7 and 8 or 4
  if cap == 'dome' or cap == 'cone' then
    local q = {}
    local h = cap == 'dome' and rt or rt * 2
    if cap == 'dome' then for j = 0, 8 do local a = math.pi * (1 - j / 8); q[#q + 1] = x + rt * math.cos(a); q[#q + 1] = y - z1 - h * math.sin(a) end
    else q = { x - rt - 1, y - z1, x, y - z1 - h, x + rt + 1, y - z1 } end
    for j = 1, min(4, fl(rt / 2)) do local a = j / (fl(rt / 2) + 1); local t = cap == 'dome' and (1 - a * a) ^ 0.5 or 1 - a
      q[#q + 1] = x + rt * a; q[#q + 1] = y - z1 + 1; q[#q + 1] = x + rt * a; q[#q + 1] = y - z1 - h * t; q[#q + 1] = x + rt * a; q[#q + 1] = y - z1 + 1 end
    path(q)
    local m = {}
    if cap == 'dome' then for j = 0, 8 do local a = math.pi * (1 - j / 8); m[#m + 1] = x + rt * math.cos(a); m[#m + 1] = y - z1 - h * math.sin(a) end else m = { x - rt - 1, y - z1, x, y - z1 - h, x + rt + 1, y - z1 } end
    mark(m)
  else
    arc(x, y - z1, rt, 0, 2 * math.pi, 2 * n); path(p); mark(p); p = {}
  end
  -- shading of the right side, then the outline
  if (dark or 2) > 0 and r >= 2 then
    local q, flip = {}, false
    local a = r * 0.25
    while a < r do
      local t = a / r
      local yy = (1 - t * t) ^ 0.5 * k
      local x1, y1, x2, y2 = x + a, y - z0 + r * yy, x + rt * t, y - z1 + rt * yy
      if flip then x1, y1, x2, y2 = x2, y2, x1, y1 end
      flip = not flip
      q[#q + 1] = x1; q[#q + 1] = y1; q[#q + 1] = x2; q[#q + 1] = y2
      a = a + (dark or 2) + Iso.lod
    end
    if #q >= 4 then path(q) end
  end
  p = { x - rt, y - z1 }
  arc(x, y - z0, r, math.pi, 0, n)
  p[#p + 1] = x + rt; p[#p + 1] = y - z1
  path(p); mark(p)
end
Iso.round = round3
local function disc(u, v, r, marked)
  local x, y = P(u, v, 0)
  local p = {}
  for q = 0, 12 do local a = math.pi * q / 6; p[#p + 1] = x + r * math.cos(a); p[#p + 1] = y + r * hy / hx * math.sin(a) end
  path(p); if marked then mark(p) end
end
Iso.disc = disc
-- Trees: a crown with the dark side on the right, one pen line each
local function tree(u, v, s, fir)
  local x, y = P(u, v, 0)
  if fir then
    local p, w = {}, s * 0.36
    for q = 0, 3 do
      local yy = y - s + s * 0.27 * q
      local a = w * (0.25 + q * 0.25)
      p[#p + 1] = x + a * 0.45; p[#p + 1] = yy; p[#p + 1] = x - a; p[#p + 1] = yy + s * 0.2; p[#p + 1] = x + a; p[#p + 1] = yy + s * 0.2
      p[#p + 1] = x + 1; p[#p + 1] = yy + s * 0.05; p[#p + 1] = x + a * 0.8; p[#p + 1] = yy + s * 0.13
    end
    p[#p + 1] = x; p[#p + 1] = y - 2; p[#p + 1] = x; p[#p + 1] = y
    path(p); mark({ x, y - s, x - w, y - 2, x + w, y - 2 })
  else
    local r = s * 0.36
    local cy = y - s * 0.62
    local p, m = { x, y, x, cy + r }, {}
    for q = 0, 9 do
      local a = math.pi / 2 + q * math.pi * 2 / 9
      local j = r * (0.92 + (q * 7 + fl(x)) % 3 * 0.1)
      p[#p + 1] = x + j * math.cos(a); p[#p + 1] = cy + j * math.sin(a); m[#m + 1] = p[#p - 1]; m[#m + 1] = p[#p]
    end
    local q = 1
    while q < r * 1.5 do
      local yy = cy + r * 0.75 - q
      local half = max(0, r * r - (yy - cy) * (yy - cy)) ^ 0.5
      local a, b = x + half * 0.1, x + half * 0.9
      if fl(q / 2) % 2 == 1 then a, b = b, a end
      p[#p + 1] = a; p[#p + 1] = yy; p[#p + 1] = b; p[#p + 1] = yy
      q = q + 2 + Iso.lod
    end
    path(p); mark(m); mark({ x - 1, y, x + 1, y, x + 1, cy, x - 1, cy })
  end
end
Iso.tree = tree
-- A flag, a cross or another thin sign over a roof
function Iso.flag(u, v, z, h)
  local x, y = P(u, v, z)
  path({ x, y, x, y - h, x + 8, y - h + 1, x + 8, y - h + 5, x, y - h + 5, x, y - h + 2, x + 8, y - h + 3 })
end
function Iso.cross(u, v, z, s)
  local x, y = P(u, v, z)
  path({ x, y, x, y - s, x, y - s * 0.65, x - s * 0.3, y - s * 0.65, x + s * 0.3, y - s * 0.65 })
end
-- A white board with a black cross: a hospital
function Iso.redcross(u, v, z, s)
  local x, y = P(u, v, z)
  local a = s / 2
  local p = {}
  for q = -1, 1 do p[#p + 1] = x - a + 2; p[#p + 1] = y + q; p[#p + 1] = x + a - 2; p[#p + 1] = y + q end
  path(p); p = {}
  for q = -1, 1 do p[#p + 1] = x + q; p[#p + 1] = y - a + 2; p[#p + 1] = x + q; p[#p + 1] = y + a - 2 end
  path(p)
  p = { x - a, y - a, x + a, y - a, x + a, y + a, x - a, y + a, x - a, y - a }
  path(p); mark(p)
end
function Iso.smoke(u, v, z, s)
  local x, y = P(u, v, z)
  local p = {}
  for q = 0, 3 do
    local cx, cy, r = x + 3 + q * s * 0.9, y - 3 - q * s * 0.55, 2 + q * 1.3
    for a = 0, 5 do p[#p + 1] = cx - r * math.cos(a * 1.05); p[#p + 1] = cy - r * math.sin(a * 1.05) end
  end
  path(p)
end
function Iso.car(u, v, along)
  local x, y = P(u, v, 0)
  local k = hy / hx * (along and 1 or -1)
  local p = {}
  for q = 0, 3 do local a, b = -5, 5; if q % 2 == 1 then a, b = b, a end; p[#p + 1] = x + a; p[#p + 1] = y + a * k - q; p[#p + 1] = x + b; p[#p + 1] = y + b * k - q end
  path(p)
  path({ x - 3, y - 3 * k - 4, x - 2, y - 2 * k - 6, x + 2, y + 2 * k - 6, x + 3, y + 3 * k - 4 })
  mark({ x - 5, y - 5 * k - 4, x + 5, y + 5 * k - 4, x + 5, y + 5 * k, x - 5, y - 5 * k })
end
-- The pen lines onto the screen
function Iso.show(out)
  local g = V.g
  for k = 1, #out do
    local p = out[k]
    if #p >= 4 then if g.polyline then g:polyline(p) else for j = 1, #p - 3, 2 do g:line(p[j], p[j + 1], p[j + 2], p[j + 3]) end end
    elseif #p == 2 then V.g:line(p[1], p[2], p[1], p[2]) end
  end
end
-- The reader obeys about a thousand commands per redraw, so strokes are chained into long ones: from the end of
-- a stroke the pen goes on to a near one if the way there is black already (or just a step long)
function Iso.tidy(reach)
  reach = reach or 18
  local CELL = 13
  local src, n = {}, 0
  for _, p in ipairs(Iso.out) do
    local len = 0
    for k = 1, #p - 3, 2 do len = len + max(math.abs(p[k + 2] - p[k]), math.abs(p[k + 3] - p[k + 1])) end
    if len >= 3 then n = n + 1; src[n] = p end
  end
  local grid, done = {}, {}
  local function put(x, y, v) local key = (y // CELL) * 64 + x // CELL; local c = grid[key]; if not c then c = {}; grid[key] = c end; c[#c + 1] = v end
  for k = 1, n do local p = src[k]; put(p[1], p[2], k); put(p[#p - 1], p[#p], -k) end
  local function way(xa, ya, xb, yb, d)
    if d <= 2 then return true end
    local miss = 0
    local sx, sy = (xb - xa) / d, (yb - ya) / d
    for q = 1, d - 1 do
      local x, y = (xa + sx * q + 0.5) // 1 | 0, (ya + sy * q + 0.5) // 1 | 0
      if (black[(y - Y0) * WORDS + x // BITS] >> (x % BITS)) & 1 == 0 then miss = miss + 1; if miss > 1 then return false end end
    end
    return true
  end
  local function nearest(x, y)
    local best, bd = nil, reach + 1
    local cx, cy = x // CELL, y // CELL
    for ring = 0, 2 do
      for gy = cy - ring, cy + ring do for gx = cx - ring, cx + ring do
        if ring == 0 or gy == cy - ring or gy == cy + ring or gx == cx - ring or gx == cx + ring then
          local c = grid[gy * 64 + gx]
          if c then
            for j = #c, 1, -1 do
              local v = c[j]
              local k = v < 0 and -v or v
              if done[k] then c[j] = c[#c]; c[#c] = nil
              else
                local p = src[k]
                local px, py = p[1], p[2]
                if v < 0 then px, py = p[#p - 1], p[#p] end
                local d = max(math.abs(px - x), math.abs(py - y))
                if d < bd and way(x, y, px, py, d) then best, bd = v, d end
              end
            end
          end
        end
      end end
      if best and bd <= ring * CELL then break end
    end
    return best
  end
  local keep = {}
  local cur
  local function add(x, y)
    if #cur >= 112 then local a, b = cur[#cur - 1], cur[#cur]; cur = { a, b }; keep[#keep + 1] = cur end
    if cur[#cur - 1] ~= x or cur[#cur] ~= y then cur[#cur + 1] = x; cur[#cur + 1] = y end
  end
  for s = 1, n do
    if not done[s] then
      cur = {}; keep[#keep + 1] = cur
      local v = s
      while v do
        local k = v < 0 and -v or v
        local p = src[k]
        done[k] = true
        if v > 0 then for j = 1, #p, 2 do add(p[j], p[j + 1]) end else for j = #p - 1, 1, -2 do add(p[j], p[j + 1]) end end
        v = nearest(cur[#cur - 1], cur[#cur])
      end
    end
  end
  for k, p in ipairs(keep) do keep[k] = { table.unpack(p) } end -- tables of the exact size: half the memory
  Iso.out = keep
  mask, black = {}, {}
  return keep
end
App.reg('iso', { reset = function() end })
