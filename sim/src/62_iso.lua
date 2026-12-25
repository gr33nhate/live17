-- Bird's-eye drawing, brought over from the old game. The reader only has thin lines and rectangles, so the game
-- itself works out what hides what: things are drawn from the front to the back, and every finished wall or roof
-- closes its pixels
local S = Sim
-- a long picture on a host without layers is made in steps: it stops here now and then and goes on at the next call
local V = {}
local fl, min, max = math.floor, math.min, math.max
local function round(v) return fl(v + 0.5) end
local Iso = { out = {}, lod = 0 } -- co: the coroutine such a picture is made in
function V.pause() if Iso.co and coroutine.running() == Iso.co then coroutine.yield() end end
S.Iso = Iso
-- 480 points across. The two masks are the largest thing the drawing holds, so a word takes all the bits it can
local wide, bytes = pcall(string.packsize, 'j')
local WORDS, BITS = 16, 30
if wide and bytes == 8 then WORDS, BITS = 8, 60 end
local black = {} -- what the pen has drawn already
local mask, X0, Y0, X1, Y1 = {}, 0, 0, 479, 799
local hx, hy, ox, oy = 40, 25, 240, 190
local bu, bv = 0, 0 -- the plot being drawn
local FULL = (1 << BITS) - 1

-- With a layer nothing has to be worked out: what is drawn from the front to the back is only written down (ops, and
-- fills for the figures that close what lies behind) and then laid on the layer the other way round, from the back to
-- the front, with the closing figures filled white (Iso.play)
local ops, fills

function Iso.begin(x0, y0, x1, y1, w, h, cx, cy)
  ops = nil
  X0, Y0, X1, Y1 = x0, y0, x1, y1
  hx, hy, ox, oy = w, h, cx, cy
  local n = (y1 - y0 + 1) * WORDS
  mask = table.create and table.create(n, 1) or {}
  black = table.create and table.create(n, 1) or {}
  for k = 0, n do mask[k], black[k] = 0, 0 end
  Iso.out = {}
end
function Iso.canvas(w, h, cx, cy) hx, hy, ox, oy = w, h, cx, cy end
function Iso.at(u, v) bu, bv = u, v end
local function P(u, v, z) u, v = u + bu, v + bv; return ox + (u - v) * hx, oy + (u + v) * hy - (z or 0) end
Iso.P = P

function Iso.record(on) ops, fills = on and {} or nil, {} end
-- low: the last row of the picture; there is no clipping on a layer, so what goes lower is cut here
local function above(p, n, low, closed)
  local q = {}
  local ax, ay = p[1], p[2]
  if closed then ax, ay = p[n - 1], p[n] end
  local lines = closed and { q } or {}
  if not closed and ay <= low then q[1], q[2] = ax, ay; lines[1] = q end
  for k = closed and 1 or 3, n - 1, 2 do
    local bx, by = p[k], p[k + 1]
    if (ay <= low) ~= (by <= low) then
      local x = round(ax + (bx - ax) * (low - ay) / (by - ay))
      if not closed and ay > low then q = {}; lines[#lines + 1] = q end
      q[#q + 1] = x; q[#q + 1] = low
    end
    if by <= low then q[#q + 1] = bx; q[#q + 1] = by end
    ax, ay = bx, by
  end
  return lines
end
local PAPER = { fill = true, color = 0 }
function Iso.play(g, low)
  local list, fill = ops, fills
  for k = #list, 1, -1 do
    local p = list[k]
    list[k] = nil
    local n, q = #p, {}
    local xa, xb, ya, yb = 1e9, -1e9, 1e9, -1e9
    for j = 1, n, 2 do
      local x, y = (p[j] + 0.5) // 1 | 0, (p[j + 1] + 0.5) // 1 | 0
      if x < xa then xa = x end; if x > xb then xb = x end; if y < ya then ya = y end; if y > yb then yb = y end
      q[j], q[j + 1] = x, y
    end
    if xb >= 0 and xa < 480 and yb >= 0 and ya <= low then
      for _, part in ipairs(yb > low and above(q, n, low, fill[k]) or { q }) do
        local m = #part
        if fill[k] then if m >= 6 then g:polygon(part, PAPER) end
        elseif m <= 256 then if m >= 4 then g:polyline(part) end
        else for a = 1, m - 3, 254 do g:polyline(table.move(part, a, min(a + 255, m), 1, {})) end end
      end
    end
    fill[k] = nil
  end
end

local worked = 0 -- how much has been done since the last break
-- Close a figure {x1, y1, x2, y2, ...}. Every side is walked once and widens the rows it crosses
local A, B = {}, {}
local function row(p, n, yy) -- the figure at one height
  local a, b = 1e9, -1e9
  local px, py = p[n - 1], p[n]
  for k = 1, n, 2 do
    local qx, qy = p[k], p[k + 1]
    if (py <= yy and qy >= yy) or (qy <= yy and py >= yy) then
      local x, z = px, qx
      if py ~= qy then x = px + (yy - py) * (qx - px) / (qy - py); z = x end
      if x < a then a = x end; if z < a then a = z end; if x > b then b = x end; if z > b then b = z end
    end
    px, py = qx, qy
  end
  return a, b
end
local function mark(p)
  if ops then ops[#ops + 1] = p; fills[#ops] = true; return end
  local n = #p
  local lo, hi = 1e9, -1e9
  for k = 2, n, 2 do local y = p[k]; if y < lo then lo = y end; if y > hi then hi = y end end
  local y0, y1 = max(Y0, fl(lo + 0.5)), min(Y1, fl(hi + 0.5))
  if y0 > y1 then return end
  worked = worked + (y1 - y0) * 3
  for y = y0, y1 do A[y], B[y] = 1e9, -1e9 end
  local px, py = p[n - 1], p[n]
  for k = 1, n, 2 do
    local qx, qy = p[k], p[k + 1]
    local xa, ya, xb, yb = px, py, qx, qy
    if ya > yb then xa, ya, xb, yb = xb, yb, xa, ya end
    local from, to = -(-ya // 1) | 0, yb // 1 | 0
    if from < y0 then from = y0 end; if to > y1 then to = y1 end
    if ya == yb then
      if from == to then
        if xb < xa then xa, xb = xb, xa end
        if xa < A[from] then A[from] = xa end; if xb > B[from] then B[from] = xb end
      end
    elseif from <= to then
      local d = (xb - xa) / (yb - ya)
      local x = xa + (from - ya) * d
      for y = from, to do
        if x < A[y] then A[y] = x end; if x > B[y] then B[y] = x end
        x = x + d
      end
    end
    px, py = qx, qy
  end
  -- the first and the last row may lie just outside the figure: they take its very edge
  if y0 < lo then A[y0], B[y0] = row(p, n, lo) end
  if y1 > hi then A[y1], B[y1] = row(p, n, hi) end
  local at = (y0 - Y0) * WORDS
  for y = y0, y1 do
    local a, b = (A[y] + 0.5) // 1 | 0, (B[y] + 0.5) // 1 | 0
    if a < 0 then a = 0 end; if b > 479 then b = 479 end
    if a <= b then
      local wa, wb = at + a // BITS, at + b // BITS
      local m, e = FULL << (a % BITS) & FULL, FULL >> (BITS - 1 - b % BITS)
      if wa == wb then mask[wa] = mask[wa] | (m & e)
      else
        mask[wa] = mask[wa] | m
        for w = wa + 1, wb - 1 do mask[w] = FULL end
        mask[wb] = mask[wb] | e
      end
    end
    at = at + WORDS
  end
end
Iso.mark = mark

-- A pen line; only what is still open gets onto the paper
local cur
-- the stroke before is finished: from here on it is kept as a string
local function laid()
  local out = Iso.out
  local n = #out
  if n > 0 and type(out[n]) == 'table' then out[n] = Iso.pack(out[n]) end
  out[n + 1] = cur
end
local function add(x, y)
  local n = #cur
  if n >= 112 then local from = cur; cur = { from[n - 1], from[n] }; n = 2; laid() end
  cur[n + 1] = x; cur[n + 2] = y
end
local strokes = 0
-- every new stroke counts; a long picture takes a break now and then, so the reader does not think the app hung
local function start(x, y) cur = { x, y }; laid(); strokes = strokes + 1; if strokes >= 150 then strokes = 0; V.pause(1) end end
local function stop(x, y) local n = #cur; if cur[n - 1] ~= x or cur[n] ~= y then add(x, y) end end
local function path(p)
  if ops then ops[#ops + 1] = p; return end
  if worked > 2500 then worked = 0; V.pause(8) end
  local mask, black, X0, Y0, X1, Y1 = mask, black, X0, Y0, X1, Y1
  local on = false
  local xb, yb = (p[1] + 0.5) // 1 | 0, (p[2] + 0.5) // 1 | 0
  for k = 3, #p - 1, 2 do
    local xa, ya = xb, yb
    xb, yb = (p[k] + 0.5) // 1 | 0, (p[k + 1] + 0.5) // 1 | 0
    local dx, dy = xb - xa, yb - ya
    local n, m = dx < 0 and -dx or dx, dy < 0 and -dy or dy
    if m > n then n = m end
    worked = worked + n + 2
    local q0 = k == 3 and 0 or 1
    if ya < Y0 and yb < Y0 or ya > Y1 and yb > Y1 or xa < X0 and xb < X0 or xa > X1 and xb > X1 then
      on = false
    elseif xa < X0 or xb < X0 or xa > X1 or xb > X1 or ya < Y0 or yb < Y0 or ya > Y1 or yb > Y1 then
      -- over the edge of the picture: every point is checked
      local sx, sy = n > 0 and dx / n or 0, n > 0 and dy / n or 0
      local lx, ly = xa, ya
      for q = q0, n do
        local x, y = (xa + sx * q + 0.5) // 1 | 0, (ya + sy * q + 0.5) // 1 | 0
        local w, bit = 0, 0
        local free = x >= X0 and x <= X1 and y >= Y0 and y <= Y1
        if free then w = (y - Y0) * WORDS + x // BITS; bit = 1 << (x % BITS); free = mask[w] & bit == 0 end
        if free then
          if not on then start(x, y); on = true end
          black[w] = black[w] | bit
        elseif on then stop(lx, ly); on = false end
        lx, ly = x, y
      end
    elseif dx == 0 then
      local step = dy < 0 and -1 or 1
      local bit, dw = 1 << (xa % BITS), step * WORDS
      local w = (ya + step * q0 - Y0) * WORDS + xa // BITS
      for q = q0, n do
        if mask[w] & bit == 0 then
          if not on then start(xa, ya + step * q); on = true end
          black[w] = black[w] | bit
        elseif on then stop(xa, ya + step * (q - 1)); on = false end
        w = w + dw
      end
    else
      local sx, sy = dx / n, dy / n
      local fx, fy = xa + 0.5, ya - Y0 + 0.5
      for q = q0, n do
        local x, y = (fx + sx * q) // 1 | 0, (fy + sy * q) // 1 | 0
        local w, bit = y * WORDS + x // BITS, 1 << (x % BITS)
        if mask[w] & bit == 0 then
          if not on then start(x, y + Y0); on = true end
          black[w] = black[w] | bit
        elseif on then stop((fx + sx * (q - 1)) // 1 | 0, ((fy + sy * (q - 1)) // 1 | 0) + Y0); on = false end
      end
    end
    if on then stop(xb, yb) end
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
-- A stroke kept for long is a string, two bytes a coordinate offset by 1024: a table of numbers costs the reader
-- about eight times the memory. Iso.show fills one table again for each packed stroke
local byte, spack, unpack = string.byte, string.pack, table.unpack
local FMT, sc = {}, {}
function Iso.pack(p)
  local n = #p
  local f = FMT[n]
  if not f then f = '>' .. string.rep('I2', n); FMT[n] = f end
  for k = 1, n do
    local v = math.floor(p[k] + 0.5) + 1024
    sc[k] = v < 0 and 0 or v > 65535 and 65535 or v
  end
  return spack(f, unpack(sc, 1, n))
end
-- one call unpacks a stroke into a new table (the reader may keep what it is given until the frame is drawn);
-- the offset of 1024 is taken off in place
local sunpack, tpack = string.unpack, table.pack
function Iso.unpack(s)
  local n = #s // 2
  local f = FMT[n]
  if not f then f = '>' .. string.rep('I2', n); FMT[n] = f end
  local p = tpack(sunpack(f, s))
  p[n + 1], p.n = nil, nil
  for j = 1, n do p[j] = p[j] - 1024 end
  return p, n
end
-- The pen lines onto the screen
function Iso.show(g, out)
  for k = 1, #out do
    local p, n = out[k], nil
    if type(p) == 'string' then p, n = Iso.unpack(p) else n = #p end
    if n >= 4 then g:polyline(p) elseif n == 2 then g:line(p[1], p[2], p[1], p[2]) end
  end
end
-- The reader obeys about a thousand commands per redraw, so strokes are chained into long ones: from the end of
-- a stroke the pen goes on to a near one if the way there is black already (or just a step long)
function Iso.tidy(reach)
  reach = reach or 18
  local CELL = 13
  -- Compact in place. A consumed stroke is also the visited flag for its endpoints.
  -- head and tail hold the ends of a stroke, 15 bits a coordinate.
  local src, n = Iso.out, 0
  local head, tail = {}, {}
  for _, s in ipairs(src) do
    local p = type(s) == 'string' and Iso.unpack(s) or s
    local len = 0
    for k = 1, #p - 3, 2 do -- only the tiniest marks are dropped, so counting may stop early
      local a, b = p[k + 2] - p[k], p[k + 3] - p[k + 1]
      if a < 0 then a = -a end; if b < 0 then b = -b end
      len = len + (a > b and a or b); if len >= 3 then break end
    end
    if len >= 3 then
      n = n + 1
      src[n] = type(s) == 'string' and s or Iso.pack(s)
      head[n], tail[n] = p[1] + 1024 << 15 | p[2] + 1024, p[#p - 1] + 1024 << 15 | p[#p] + 1024
    end
  end
  for i = #src, n+1, -1 do src[i] = nil end
  Iso.out, mask, A, B, cur = {}, {}, {}, {}, nil
  local grid = {}
  local function put(x, y, v) local key = (y // CELL) * 64 + x // CELL; local c = grid[key]; if not c then c = {}; grid[key] = c end; c[#c + 1] = v end
  for k = 1, n do
    local a, b = head[k], tail[k]
    put((a >> 15) - 1024, (a & 32767) - 1024, k); put((b >> 15) - 1024, (b & 32767) - 1024, -k)
  end
  local function way(xa, ya, xb, yb, d)
    if d <= 2 then return true end
    local miss = 0
    local black = black
    local sx, sy = (xb - xa) / d, (yb - ya) / d
    local fx, fy = xa + 0.5, ya - Y0 + 0.5
    for q = 1, d - 1 do
      local x = (fx + sx * q) // 1 | 0
      if black[((fy + sy * q) // 1 | 0) * WORDS + x // BITS] >> x % BITS & 1 == 0 then miss = miss + 1; if miss > 1 then return false end end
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
              if not src[k] then c[j] = c[#c]; c[#c] = nil
              else
                local e = v < 0 and tail[k] or head[k]
                local px, py = (e >> 15) - 1024, (e & 32767) - 1024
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
  local keep, tight = {}, 0
  local cur
  local walked = 0
  local function add(x, y)
    if #cur >= 112 then local a, b = cur[#cur - 1], cur[#cur]; cur = { a, b }; keep[#keep + 1] = cur end
    if cur[#cur - 1] ~= x or cur[#cur] ~= y then cur[#cur + 1] = x; cur[#cur + 1] = y end
  end
  for s = 1, n do
    if src[s] then
      cur = {}; keep[#keep + 1] = cur
      local v = s
      while v do
        local k = v < 0 and -v or v
        local p = Iso.unpack(src[k])
        src[k] = false
        if v > 0 then
          if #cur + #p <= 112 then -- straight on: the points are simply taken over
            local n, from = #cur, 1
            if n > 0 and cur[n - 1] == p[1] and cur[n] == p[2] then from = 3 end
            table.move(p, from, #p, n + 1, cur)
          else for j = 1, #p, 2 do add(p[j], p[j + 1]) end end
        else for j = #p - 1, 1, -2 do add(p[j], p[j + 1]) end end
        walked = walked + 1; if walked % 25 == 0 then V.pause(8) end
        v = nearest(cur[#cur - 1], cur[#cur])
      end
      while tight < #keep do
        tight = tight + 1
        keep[tight] = Iso.pack(keep[tight])
      end
    end
  end
  Iso.out = keep
  mask, black = {}, {}
  return keep
end

