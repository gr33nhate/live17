-- The town seen from above: every kind of building, yards, woods and fields around. The buildings came over from
-- the old game; which one stands on a plot is read from the plots of the town
local S = Sim
local Iso, K, Town, Wd, hash = S.Iso, S.K, S.Town, S.W, S.hash
local fl, min, max = math.floor, math.min, math.max
local function round(v) return fl(v + 0.5) end
local clamp = S.clamp
local walls, flat, gable, hip, cyl, tree, line, cover, P = Iso.walls, Iso.flat, Iso.gable, Iso.hip, Iso.round, Iso.tree, Iso.line, Iso.cover, Iso.P
local N = 6
local HX, HY, CX, TOP, BOT, CY = 40, 30, 240, 130, 526, 165
local Art = { cache = nil }
S.TownArt = Art

-- ---------------------------------------------------------------- parts
local function cottage(u, v, w, d, h, r, axis, nl) gable(u, v, u + w, v + d, h, r, axis); walls(u, v, u + w, v + d, 0, h, { nl = nl or 2, wh = 4 }) end
local function slab(u0, v0, u1, v1, h, floors, nl, w) flat(u0, v0, u1, v1, h); walls(u0, v0, u1, v1, 0, h, { nl = nl, fl = floors, w = w or 2 }) end
local function columns(u0, v1, u1, z0, z1, n)
  local t = {}
  for k = 0, n - 1 do
    local u = u0 + (u1 - u0) * (k + 0.5) / n
    local x, y = P(u, v1, 0)
    for q = 0, 2 do local a, b = y - z0, y - z1; if q % 2 == 1 then a, b = b, a end; t[#t + 1] = x - 1 + q; t[#t + 1] = a; t[#t + 1] = x - 1 + q; t[#t + 1] = b end
    if k < n - 1 then local x2, y2 = P(u0 + (u1 - u0) * (k + 1.5) / n, v1, 0); t[#t + 1] = x + 1; t[#t + 1] = y - z1; t[#t + 1] = x2 - 1; t[#t + 1] = y2 - z1; t[#t + 1] = x2 - 1; t[#t + 1] = y2 - z0 end
  end
  Iso.path(t)
end
local function temple(u0, v0, u1, v1, h, r, n)
  gable(u0, v0, u1, v1, h, r, 'v', 3)
  columns(u0 + 0.02, v1, u1 - 0.02, 1, h - 1, n)
  walls(u0, v0, u1, v1, 0, h, {})
  line({ u0 - 0.04, v1 + 0.05, 0, u1 + 0.04, v1 + 0.05, 0, u1 + 0.04, v0, 0 })
end
local function fence(u0, v0, u1, v1)
  local t = {}
  local function side(a, b, c, d, n) for k = 0, n do local q = k / n; local u, v = a + (c - a) * q, b + (d - b) * q; for _, z in ipairs({ 3, 5, 0, 3 }) do t[#t + 1] = u; t[#t + 1] = v; t[#t + 1] = z end end end
  side(u0, v1, u1, v1, 7); side(u1, v1, u1, v0, 7)
  line(t)
end
local function beds(u0, v0, u1, v1, n)
  local t = {}
  for k = 0, n do local u = u0 + (u1 - u0) * k / n; local a, b = v0, v1; if k % 2 == 1 then a, b = b, a end; for _, w in ipairs({ u, a, 0, u, b, 0 }) do t[#t + 1] = w end end
  line(t)
end
local function rails(v)
  local t = {}
  for k = 0, 10 do local u = k / 10; for _, w in ipairs({ u, v - 0.03, 0, u, v + 0.07, 0, u, v + 0.04, 0, min(1, u + 0.1), v + 0.04, 0, min(1, u + 0.1), v, 0, u, v, 0, u, v - 0.03, 0 }) do t[#t + 1] = w end end
  line(t)
end
local function wagon(u0, u1, v, h, win) flat(u0, v - 0.05, u1, v + 0.05, h, 0); walls(u0, v - 0.05, u1, v + 0.05, 1, h, { nl = win, wh = 3, dark = 2 }) end
local function awning(u0, u1, v, z)
  local t = {}
  for k = 0, 6 do local u = u0 + (u1 - u0) * k / 6; for _, w in ipairs(k % 2 == 0 and { u, v, z, u, v + 0.1, z - 4 } or { u, v + 0.1, z - 4, u, v, z }) do t[#t + 1] = w end end
  for _, w in ipairs({ u1, v + 0.1, z - 4, u0, v + 0.1, z - 4, u0, v, z, u1, v, z }) do t[#t + 1] = w end
  line(t); cover({ u0, v, z, u1, v, z, u1, v + 0.1, z - 4, u0, v + 0.1, z - 4 })
end
local function door(u, v, h)
  local x, y = P(u, v, 0)
  local t = {}
  for q = 0, 3 do local a, b = y + q * 0.6, y + q * 0.6 - h; if q % 2 == 1 then a, b = b, a end; t[#t + 1] = x + q; t[#t + 1] = a; t[#t + 1] = x + q; t[#t + 1] = b end
  Iso.path(t)
end
local function closed()
  local a, b = { P(0.1, 0.9, 4) }, { P(0.9, 0.9, 20) }
  for q = 0, 1 do Iso.path({ a[1], a[2] - q, b[1], b[2] - q }); local c, d = { P(0.1, 0.9, 22) }, { P(0.9, 0.9, 2) }; Iso.path({ c[1], c[2] - q, d[1], d[2] - q }) end
end

-- ---------------------------------------------------------------- public and business buildings: KIND[k](seed, year, rich) -> height in pixels
local KIND = {}
KIND[1] = function(s) -- a school: long, two floors, a flag and a yard
  tree(0.86, 0.86, 13); tree(0.62, 0.92, 12)
  Iso.flag(0.5, 0.4, 24, 14); hip(0.14, 0.2, 0.86, 0.58, 17, 8); door(0.5, 0.58, 7); walls(0.14, 0.2, 0.86, 0.58, 0, 17, { nl = 7, fl = 2, wh = 4 }); return 40
end
KIND[2] = function() -- a university: dome and columns
  Iso.flag(0.42, 0.42, 40, 10); cyl(0.42, 0.42, 9, 9, 20, 29, 'dome')
  temple(0.3, 0.5, 0.56, 0.8, 15, 7, 4)
  slab(0.1, 0.16, 0.88, 0.6, 18, 2, 8); tree(0.85, 0.85, 13); tree(0.1, 0.9, 12); return 46
end
KIND[3] = function() -- a hospital: tall, white, a cross on the roof
  Iso.redcross(0.42, 0.34, 46, 13)
  slab(0.52, 0.54, 0.88, 0.84, 13, 1, 3); slab(0.14, 0.16, 0.74, 0.54, 36, 4, 6); Iso.car(0.3, 0.8, true); tree(0.12, 0.78, 11); return 56
end
KIND[22] = function() Iso.redcross(0.4, 0.4, 30, 11); slab(0.16, 0.2, 0.7, 0.62, 21, 2, 5); tree(0.84, 0.7, 15); tree(0.8, 0.88, 12); tree(0.4, 0.86, 10); return 40 end
KIND[23] = function() cottage(0.12, 0.18, 0.6, 0.36, 15, 10, 'u', 5); tree(0.84, 0.36, 15); tree(0.86, 0.66, 14); line({ 0.3, 0.74, 0, 0.36, 0.74, 9, 0.42, 0.74, 0, 0.36, 0.74, 9, 0.6, 0.74, 9, 0.54, 0.74, 0, 0.6, 0.74, 9, 0.66, 0.74, 0 }); fence(0.08, 0.1, 0.94, 0.92); return 34 end
KIND[4] = function() -- the police: a heavy cube, a lamp, a car
  Iso.car(0.5, 0.88, true); Iso.flag(0.36, 0.36, 24, 13)
  flat(0.16, 0.18, 0.76, 0.66, 22); door(0.46, 0.66, 8)
  walls(0.16, 0.18, 0.76, 0.66, 18, 22, { dark = 1 }); walls(0.16, 0.18, 0.76, 0.66, 0, 18, { nl = 5, fl = 2, wh = 4 }); return 38
end
KIND[5] = function() -- coaches under a canopy
  flat(0.14, 0.56, 0.86, 0.8, 11, 0); wagon(0.2, 0.5, 0.7, 7, 5); wagon(0.55, 0.85, 0.7, 7, 5)
  line({ 0.16, 0.8, 0, 0.16, 0.8, 11 }); line({ 0.5, 0.8, 0, 0.5, 0.8, 11 }); line({ 0.84, 0.8, 0, 0.84, 0.8, 11 })
  slab(0.14, 0.16, 0.6, 0.4, 14, 1, 5, 3); tree(0.8, 0.28, 14); return 24
end
KIND[6] = function() -- a railway station with a clock tower and a train
  wagon(0.02, 0.3, 0.84, 9, 4); wagon(0.34, 0.62, 0.84, 9, 4); wagon(0.66, 0.9, 0.84, 10, 2); rails(0.84)
  local x, y = P(0.5, 0.56, 33)
  hip(0.4, 0.36, 0.6, 0.56, 40, 12); Iso.path({ x - 6, y - 6, x - 2, y - 5, x - 2, y, x - 6, y - 1, x - 6, y - 6, x - 4, y - 3, x - 3, y - 4 }); walls(0.4, 0.36, 0.6, 0.56, 14, 40, {})
  hip(0.08, 0.28, 0.92, 0.58, 14, 8); walls(0.08, 0.28, 0.92, 0.58, 0, 14, { nl = 9, wh = 6 }); return 58
end
KIND[7] = function() wagon(0.3, 0.62, 0.8, 8, 0); wagon(0.64, 0.86, 0.8, 12, 1); rails(0.8); cottage(0.12, 0.14, 0.34, 0.46, 13, 8, 'v', 1); cottage(0.5, 0.14, 0.34, 0.46, 13, 8, 'v', 1); return 28 end
KIND[8] = function() -- freight: containers and a crane
  for k = 2, 0, -1 do slab(0.12 + k * 0.26, 0.7, 0.34 + k * 0.26, 0.84, 8 + (k % 2) * 8, 1 + k % 2, 0) end
  line({ 0.2, 0.6, 0, 0.2, 0.6, 34, 0.8, 0.6, 34, 0.8, 0.6, 0, 0.8, 0.6, 37, 0.2, 0.6, 37, 0.2, 0.6, 34, 0.3, 0.6, 37, 0.4, 0.6, 34, 0.5, 0.6, 37, 0.6, 0.6, 34, 0.7, 0.6, 37, 0.8, 0.6, 34 }); line({ 0.55, 0.6, 34, 0.55, 0.6, 18 })
  cottage(0.1, 0.14, 0.76, 0.34, 12, 8, 'u', 0); return 40
end
KIND[9] = function(s) -- a monument in a round flower bed
  for k = 0, 5 do local a = k * 1.05 + 0.5; if math.sin(a) + math.cos(a) > 0 then tree(0.5 + 0.38 * math.cos(a), 0.5 + 0.38 * math.sin(a), 8) end end
  if s % 2 == 0 then
    local x, y = P(0.5, 0.5, 34); Iso.path({ x, y - 13, x - 2, y - 11, x - 2, y - 8, x + 2, y - 8, x + 2, y - 11, x, y - 13, x, y - 8, x - 4, y - 5, x + 6, y - 9, x - 4, y - 5, x - 2, y, x + 2, y, x + 3, y - 7 }); cyl(0.5, 0.5, 3, 3, 8, 34)
  else cyl(0.5, 0.5, 4, 1, 8, 44) end
  slab(0.4, 0.4, 0.6, 0.6, 8, 1, 0); Iso.disc(0.5, 0.5, 17); Iso.disc(0.5, 0.5, 24)
  for k = 0, 5 do local a = k * 1.05 + 0.5; if math.sin(a) + math.cos(a) <= 0 then tree(0.5 + 0.38 * math.cos(a), 0.5 + 0.38 * math.sin(a), 8) end end
  return 46
end
KIND[10] = function() -- the post office: an envelope over the door
  local x, y = P(0.44, 0.68, 13); Iso.path({ x - 7, y - 4, x + 5, y + 3, x + 5, y - 5, x - 7, y - 12, x - 7, y - 4, x - 7, y - 12, x - 1, y - 3, x + 5, y - 5 })
  hip(0.16, 0.22, 0.74, 0.66, 20, 9); walls(0.16, 0.22, 0.74, 0.66, 0, 20, { nl = 5, wh = 5 }); tree(0.86, 0.56, 14); tree(0.6, 0.88, 11); return 36
end
KIND[20] = function(s, year) local h = year >= 1950 and 52 or 34; slab(0.24, 0.22, 0.68, 0.64, h, fl(h / 7), 5); slab(0.16, 0.2, 0.86, 0.8, 8, 1, 7); return h + 6 end
KIND[11] = function() -- a fire station: wide gates and a watch tower
  hip(0.66, 0.24, 0.84, 0.42, 42, 9); walls(0.66, 0.24, 0.84, 0.42, 0, 42, { nl = 1, fl = 5 })
  flat(0.12, 0.26, 0.64, 0.68, 17); for k = 0, 2 do local u0, u1 = 0.16 + k * 0.16, 0.27 + k * 0.16; line({ u0, 0.68, 0, u0, 0.68, 11, u1, 0.68, 11, u1, 0.68, 0, u0, 0.68, 4, u1, 0.68, 4, u1, 0.68, 8, u0, 0.68, 8 }) end
  walls(0.12, 0.26, 0.64, 0.68, 0, 17, {}); Iso.car(0.46, 0.88, true); return 54
end
KIND[12] = function() temple(0.2, 0.14, 0.8, 0.7, 19, 12, 6); tree(0.12, 0.88, 11); tree(0.9, 0.82, 12); return 38 end
KIND[13] = function(s, _, _, shut) -- a factory: saw-tooth roof, chimneys, tanks
  if not shut then Iso.smoke(0.2, 0.2, 60, 8); Iso.smoke(0.4, 0.2, 50, 7) end
  cyl(0.86, 0.72, 6, 6, 0, 12, 'dome')
  for k = 3, 0, -1 do
    local u0, u1 = 0.08 + k * 0.17, 0.25 + k * 0.17
    line({ u0, 0.84, 14, u0, 0.84, 23, u1, 0.84, 14, u1, 0.38, 14, u0, 0.38, 23, u0, 0.84, 23 })
    local a, b = { P(u0, 0.84, 23) }, { P(u0, 0.38, 23) }; local c, d = { P(u1, 0.38, 14) }, { P(u1, 0.84, 14) }
    Iso.hatch(a[1], a[2], b[1], b[2], c[1], c[2], d[1], d[2], 4); cover({ u0, 0.84, 14, u0, 0.84, 23, u0, 0.38, 23, u1, 0.38, 14, u1, 0.84, 14 })
  end
  walls(0.08, 0.38, 0.76, 0.84, 0, 14, { nl = 8, wh = 6 }); cyl(0.2, 0.2, 4, 3, 0, 60); cyl(0.4, 0.2, 4, 3, 0, 50); fence(0.04, 0.04, 0.96, 0.95); return 62
end
KIND[14] = function() -- an airfield: a hangar, a runway and a plane on it
  local x, y = P(0.56, 0.7, 0)
  Iso.path({ x - 20, y - 12, x - 22, y - 20, x - 18, y - 19, x - 13, y - 12, x + 12, y + 3, x + 16, y + 7, x + 10, y + 7, x - 18, y - 9, x - 20, y - 12 })
  Iso.path({ x - 2, y - 5, x + 12, y - 15, x + 17, y - 14, x + 6, y - 1 }); Iso.path({ x - 5, y - 2, x - 16, y + 8, x - 11, y + 9, x + 4, y + 3, x - 6, y - 2, x - 15, y + 8 })
  Iso.mark({ x - 22, y - 20, x - 18, y - 19, x - 13, y - 12, x + 16, y + 7, x + 10, y + 7, x - 18, y - 9 }); Iso.mark({ x - 2, y - 5, x + 12, y - 15, x + 17, y - 14, x + 6, y - 1 }); Iso.mark({ x - 5, y - 2, x - 16, y + 8, x - 11, y + 9, x + 4, y + 3 })
  line({ 0, 0.56, 0, 1, 0.56, 0, 1, 0.9, 0, 0, 0.9, 0, 0, 0.56, 0 }); for k = 0, 4 do line({ 0.05 + k * 0.2, 0.73, 0, 0.15 + k * 0.2, 0.73, 0 }) end
  cottage(0.14, 0.1, 0.42, 0.34, 10, 10, 'v', 0); cyl(0.78, 0.26, 3, 3, 0, 22); return 30
end
KIND[15] = function(_, _, _, shut) -- a power station: cooling towers
  if not shut then Iso.smoke(0.74, 0.6, 38, 9) end
  cyl(0.74, 0.64, 14, 9, 0, 36); cyl(0.3, 0.72, 14, 9, 0, 34)
  slab(0.16, 0.14, 0.7, 0.4, 20, 2, 6); cyl(0.84, 0.2, 3, 2, 0, 54); return 56
end
KIND[16] = function() -- a water tower
  cyl(0.48, 0.48, 11, 13, 26, 40, 'cone')
  line({ 0.34, 0.6, 0, 0.42, 0.56, 26, 0.6, 0.6, 0, 0.56, 0.52, 26, 0.64, 0.4, 0, 0.6, 0.6, 0, 0.5, 0.58, 13, 0.34, 0.6, 0, 0.58, 0.56, 13 }); cyl(0.48, 0.48, 3, 3, 0, 26)
  cottage(0.1, 0.16, 0.26, 0.24, 8, 6, 'u', 1); tree(0.84, 0.82, 12); tree(0.14, 0.82, 13); return 68
end
KIND[17] = function() for _, c in ipairs({ { 0.7, 0.7 }, { 0.3, 0.72 }, { 0.7, 0.3 } }) do local x, y = P(c[1], c[2], 5); Iso.path({ x - 13, y, x + 13, y, x, y - 8, x, y + 8 }); cyl(c[1], c[2], 15, 15, 0, 5) end; cottage(0.14, 0.14, 0.26, 0.26, 9, 6, 'u', 2); return 20 end
KIND[18] = function(s) -- a dump: heaps and a crow
  for _, c in ipairs({ { 0.66, 0.66, 18 }, { 0.3, 0.56, 14 }, { 0.6, 0.26, 12 } }) do
    local x, y = P(c[1], c[2], 0); local r = c[3]
    local t = { x - r, y, x - r * 0.6, y - r * 0.5, x - r * 0.3, y - r * 0.45, x, y - r * 0.8, x + r * 0.3, y - r * 0.55, x + r * 0.7, y - r * 0.4, x + r, y, x - r, y }
    Iso.path(t); for k = 0, 4 do local a = x - r * 0.6 + k * r * 0.3; Iso.path({ a, y - 2 - k % 3 * 2, a + 4, y - 4 - k % 2 * 2, a + 3, y - 1 }) end
    Iso.mark(t)
  end
  return 18
end
KIND[19] = function(s) -- a shop: an awning over the window, flats above
  local h = s % 3 == 0 and 24 or 15
  awning(0.18, 0.68, 0.64, 11)
  if h > 20 then flat(0.16, 0.22, 0.7, 0.64, h) else hip(0.16, 0.22, 0.7, 0.64, h, 8) end
  if h > 20 then walls(0.16, 0.22, 0.7, 0.64, 12, h, { nl = 5, wh = 5 }) end
  walls(0.16, 0.22, 0.7, 0.64, 0, min(h, 12), { nl = 3, w = 5, wh = 4 }); if h <= 20 then walls(0.16, 0.22, 0.7, 0.64, 12, h, {}) end
  tree(0.86, 0.5, 12); tree(0.5, 0.9, 10); return h + 10
end
KIND[21] = function() -- a market: rows of striped stalls
  for _, c in ipairs({ { 0.56, 0.58 }, { 0.12, 0.58 }, { 0.56, 0.14 }, { 0.12, 0.14 } }) do gable(c[1], c[2], c[1] + 0.32, c[2] + 0.24, 8, 6, 'u', 2); line({ c[1], c[2] + 0.24, 0, c[1], c[2] + 0.24, 8 }); line({ c[1] + 0.32, c[2] + 0.24, 0, c[1] + 0.32, c[2] + 0.24, 8 }); slab(c[1] + 0.03, c[2] + 0.05, c[1] + 0.29, c[2] + 0.2, 4, 1, 0) end
  return 22
end
KIND.hall = function(s) -- the town hall: a clock tower with a spire
  Iso.flag(0.46, 0.5, 70, 12); hip(0.37, 0.42, 0.57, 0.62, 46, 24, 2)
  local x, y = P(0.47, 0.62, 38); Iso.path({ x - 3, y - 3, x + 3, y, x + 3, y + 5, x - 3, y + 2, x - 3, y - 3, x, y + 1, x + 1, y - 2 })
  walls(0.37, 0.42, 0.57, 0.62, 10, 46, {}); hip(0.1, 0.2, 0.88, 0.6, 20, 9)
  walls(0.1, 0.2, 0.88, 0.6, 0, 20, { nl = 8, fl = 2, wh = 5 }); tree(0.14, 0.86, 11); tree(0.86, 0.84, 12); return 82
end
KIND.flat = function(s) slab(0.18, 0.22, 0.82, 0.54, 60, 9, 7); tree(0.3, 0.8, 12); tree(0.7, 0.82, 13); Iso.car(0.5, 0.94, s % 2 == 0); return 62 end
KIND.bc = function(s) slab(0.3, 0.24, 0.66, 0.58, 76, 12, 6, 3); slab(0.16, 0.18, 0.86, 0.76, 9, 1, 8); line({ 0.48, 0.4, 76, 0.48, 0.4, 92 }); Iso.car(0.5, 0.94, s % 2 == 0); return 92 end
KIND.sq = function() for k = 0, 3 do local a = 0.8 + k * 1.57; tree(0.5 + 0.36 * math.cos(a), 0.5 + 0.36 * math.sin(a), 12) end; Iso.disc(0.5, 0.5, 9); Iso.disc(0.5, 0.5, 19); return 24 end
KIND.bank = function() temple(0.22, 0.2, 0.78, 0.72, 22, 10, 5); Iso.car(0.5, 0.92, true); return 40 end
KIND.club = function(s) -- a club: a long front and a lit sign on the roof
  local a, b = { P(0.2, 0.62, 22) }, { P(0.66, 0.62, 22) }
  Iso.path({ a[1], a[2], b[1], b[2], b[1], b[2] - 9, a[1], a[2] - 9, a[1], a[2], a[1] + 3, a[2] - 3, a[1] + 6, a[2] - 4, b[1] - 5, b[2] - 7, b[1] - 3, b[2] - 3 }); Iso.mark({ a[1], a[2], b[1], b[2], b[1], b[2] - 9, a[1], a[2] - 9 })
  slab(0.14, 0.2, 0.74, 0.64, 18, 1, 0); door(0.42, 0.64, 9); tree(0.88, 0.7, 13); return 34
end
KIND.church = function(s) -- a church: a tower with a cross, a nave, old trees
  tree(0.86, 0.86, 14); tree(0.9, 0.5, 13)
  if s % 2 == 0 then Iso.cross(0.3, 0.66, 56, 11); cyl(0.3, 0.66, 8, 8, 34, 46, 'dome') else Iso.cross(0.3, 0.66, 66, 10); hip(0.2, 0.56, 0.4, 0.76, 38, 28, 2) end
  walls(0.2, 0.56, 0.4, 0.76, 0, 38, { nl = 1, fl = 3, wh = 6 }); gable(0.34, 0.2, 0.7, 0.72, 17, 14, 'v', 3); walls(0.34, 0.2, 0.7, 0.72, 0, 17, { nl = 1, wh = 8 }); return 74
end
KIND.park = function(s) -- a park: a pond, paths and big trees
  for _, c in ipairs({ { 0.88, 0.88, 16 }, { 0.6, 0.9, 15 }, { 0.9, 0.56, 17 }, { 0.26, 0.9, 14 } }) do tree(c[1], c[2], c[3]) end
  local x, y = P(0.52, 0.56, 0); Iso.path({ x - 6, y - 2, x - 1, y - 2, x + 4, y, x + 9, y }); Iso.path({ x - 10, y + 2, x - 4, y + 3 })
  Iso.disc(0.52, 0.56, 15, true); Iso.disc(0.52, 0.56, 18)
  for _, c in ipairs({ { 0.88, 0.2, 17 }, { 0.14, 0.6, 17 }, { 0.5, 0.16, 16 }, { 0.18, 0.24, 18 } }) do tree(c[1], c[2], c[3]) end
  return 26
end

local function wood(s, thin)
  local list = { { 0.78, 0.82 }, { 0.46, 0.88 }, { 0.9, 0.48 }, { 0.2, 0.74 }, { 0.6, 0.54 }, { 0.36, 0.48 }, { 0.8, 0.2 }, { 0.14, 0.36 }, { 0.5, 0.18 } }
  for k, c in ipairs(list) do if not (thin and (k + s) % 2 == 0 or Iso.lod > 0 and k % 3 == 2) then tree(c[1], c[2], 15 + (s * 7 + k * 5) % 7, (s + k * 3) % 5 < 3) end end
  return 26
end
local function field(s)
  local h = s % 3
  if h == 0 then beds(0.1, 0.1, 0.9, 0.9, 9) elseif h == 1 then local t = {}; for k = 0, 9 do local v = 0.1 + k * 0.09; local a, b = 0.1, 0.9; if k % 2 == 1 then a, b = b, a end; for _, w in ipairs({ a, v, 0, b, v, 0 }) do t[#t + 1] = w end end; line(t)
  else for k = 0, 2 do for q = 0, 2 do if (k + q) % 2 == 0 then cyl(0.22 + k * 0.28, 0.22 + q * 0.28, 4, 4, 0, 3, 'dome') end end end end
  return 10
end
local function ruin(s) -- walls without a roof, beams and rubble
  local function wall(u0, v0, u1, v1, n, dark)
    local t, m = { u0, v0, 0 }, {}
    for k = 0, n do local q = k / n; local z = k % 2 == 0 and 15 - (s + k) % 3 * 3 or 5 + (s + k) % 4 * 2; for _, w in ipairs({ u0 + (u1 - u0) * q, v0 + (v1 - v0) * q, z }) do t[#t + 1] = w end end
    for _, w in ipairs({ u1, v1, 0, u0, v0, 0 }) do t[#t + 1] = w end
    line(t)
    if dark then local a, b, c, d = { P(u0, v0, 0) }, { P(u1, v1, 0) }, { P(u1, v1, 8) }, { P(u0, v0, 8) }; Iso.hatch(a[1], a[2], b[1], b[2], c[1], c[2], d[1], d[2], 3) end
    cover(t)
  end
  for k = 0, 3 do local x, y = P(0.2 + k * 0.2, 0.84 + (k % 2) * 0.06, 0); Iso.path({ x - 4, y, x - 1, y - 4, x + 3, y - 3, x + 5, y, x - 4, y }) end
  wall(0.2, 0.66, 0.72, 0.66, 4); wall(0.72, 0.66, 0.72, 0.2, 3, true)
  line({ 0.3, 0.3, 0, 0.6, 0.5, 16 }); wall(0.2, 0.2, 0.2, 0.62, 3); wall(0.2, 0.2, 0.72, 0.2, 4)
  return 24
end
local function waste(s) for k = 0, 3 do local x, y = P(0.25 + (k * 37 + s * 13) % 50 / 100, 0.25 + (k * 23 + s * 29) % 55 / 100, 0); Iso.path({ x - 4, y - 4, x - 1, y, x - 1, y - 6, x, y, x + 3, y - 5 }) end; return 6 end
local function water(s) for k = 0, 2 do local x, y = P(0.3 + k * 0.2, 0.7 - k * 0.22 + (s + k) % 3 * 0.1, 0); Iso.path({ x - 12, y, x - 7, y - 2, x - 2, y, x + 3, y - 2, x + 8, y }) end; return 2 end
local function works() -- scaffolding and a crane
  line({ 0.76, 0.3, 0, 0.76, 0.3, 58, 0.2, 0.3, 58, 0.2, 0.3, 55, 0.79, 0.3, 55, 0.79, 0.3, 0 }); line({ 0.3, 0.3, 55, 0.3, 0.3, 34 })
  walls(0.2, 0.26, 0.68, 0.66, 0, 16, { nl = 4, fl = 1, wh = 6 })
  for k = 0, 4 do line({ 0.2 + k * 0.12, 0.66, 16, 0.2 + k * 0.12, 0.66, 30 }) end
  line({ 0.2, 0.66, 23, 0.68, 0.66, 23, 0.68, 0.26, 23 }); line({ 0.2, 0.66, 30, 0.68, 0.66, 30, 0.68, 0.26, 30 })
  local x, y = P(0.46, 0.86, 0); Iso.path({ x - 9, y, x - 3, y - 5, x + 3, y - 5, x + 9, y, x - 9, y }); return 60
end
-- ---------------------------------------------------------------- what stands on a plot of the new town
local function workshop() Iso.smoke(0.8, 0.3, 40, 7); cyl(0.8, 0.3, 3, 2, 0, 40); gable(0.1, 0.16, 0.4, 0.84, 13, 9, 'v'); walls(0.1, 0.16, 0.4, 0.84, 0, 13, { nl = 2 }); gable(0.42, 0.4, 0.72, 0.84, 13, 9, 'v'); walls(0.42, 0.4, 0.72, 0.84, 0, 13, { nl = 2 }); return 44 end
local function heap(u, v, r)
  local x, y = P(u, v, 0)
  local t = { x - r, y, x - r * 0.6, y - r * 0.5, x - r * 0.3, y - r * 0.45, x, y - r * 0.8, x + r * 0.3, y - r * 0.55, x + r * 0.7, y - r * 0.4, x + r, y, x - r, y }
  Iso.path(t); for k = 0, 4 do local a = x - r * 0.6 + k * r * 0.3; Iso.path({ a, y - 2 - k % 3 * 2, a + 4, y - 4 - k % 2 * 2, a + 3, y - 1 }) end
  Iso.mark(t)
end
local DRAW = {
  -- homes: the look of the plot (K var) picks the drawing, so that the name and the picture agree
  hut = function(s, _, _, _, v)
    if v == 2 then tree(0.84, 0.72, 15, true); cottage(0.16, 0.2, 0.44, 0.4, 11, 10, 'v', 2); beds(0.14, 0.72, 0.56, 0.9, 6); beds(0.66, 0.14, 0.92, 0.5, 4); return 28
    elseif v == 3 then cottage(0.4, 0.3, 0.46, 0.36, 11, 10, 'u', 2); cottage(0.12, 0.62, 0.22, 0.22, 7, 6, 'v', 0); tree(0.84, 0.84, 12); fence(0.08, 0.08, 0.94, 0.94); return 26
    elseif v == 4 then tree(0.2, 0.3, 16); tree(0.8, 0.8, 13, true); cottage(0.4, 0.36, 0.3, 0.3, 8, 8, s % 2 == 0 and 'u' or 'v', 1); return 24
    elseif v == 5 then tree(0.84, 0.3, 14); cottage(0.2, 0.2, 0.46, 0.4, 12, 10, 'v', 2); flat(0.2, 0.6, 0.66, 0.8, 7); for k = 0, 3 do line({ 0.2 + k * 0.15, 0.8, 0, 0.2 + k * 0.15, 0.8, 7 }) end; line({ 0.66, 0.6, 0, 0.66, 0.6, 7 }); return 28 end
    tree(0.18, 0.8, 13); cottage(0.28, 0.24, 0.5, 0.4, 12, 11, s % 2 == 0 and 'u' or 'v', 3); fence(0.1, 0.12, 0.92, 0.92); return 28
  end,
  house = function(s, _, _, _, v)
    if v == 2 then -- brick: dark walls, a hipped roof and a chimney
      cyl(0.3, 0.34, 2, 2, 0, 30); hip(0.16, 0.2, 0.7, 0.66, 15, 9); walls(0.16, 0.2, 0.7, 0.66, 0, 15, { nl = 3, wh = 5, dark = 2 }); tree(0.86, 0.84, 13); fence(0.08, 0.08, 0.94, 0.94); return 30
    elseif v == 3 then -- an attic: a tall steep roof with a window in it
      cottage(0.2, 0.22, 0.46, 0.44, 12, 18, 'v', 2); line({ 0.38, 0.66, 17, 0.38, 0.66, 23, 0.48, 0.66, 23, 0.48, 0.66, 17, 0.38, 0.66, 17 }); tree(0.84, 0.3, 14); beds(0.6, 0.72, 0.92, 0.92, 4); return 34
    elseif v == 4 then cottage(0.52, 0.5, 0.34, 0.32, 9, 9, 'u', 2); cottage(0.14, 0.16, 0.34, 0.34, 10, 9, 'v', 1); tree(0.8, 0.26, 14); tree(0.24, 0.78, 12); return 28 end
    tree(0.84, 0.72, 15); cottage(0.16, 0.2, 0.5, 0.42, 13, 11, s % 2 == 0 and 'u' or 'v', 3); beds(0.14, 0.72, 0.56, 0.9, 7); return 30
  end,
  rows = function(s, _, _, _, v)
    if v == 2 then -- a barrack: one long low roof, many small windows
      gable(0.08, 0.3, 0.92, 0.6, 9, 7, 'u', 6); walls(0.08, 0.3, 0.92, 0.6, 0, 9, { nl = 7, wh = 3 }); line({ 0.2, 0.8, 0, 0.2, 0.8, 9, 0.7, 0.8, 9, 0.7, 0.8, 0 }); return 20
    elseif v == 3 then slab(0.16, 0.24, 0.8, 0.6, 20, 2, 5); walls(0.16, 0.24, 0.8, 0.6, 0, 20, { nl = 0, dark = 2 }); tree(0.3, 0.84, 12); tree(0.7, 0.86, 11); return 26
    elseif v == 4 then -- a shop below: a wide window and an awning
      gable(0.2, 0.22, 0.74, 0.62, 20, 10, 'v'); walls(0.2, 0.22, 0.74, 0.62, 0, 20, { nl = 3, fl = 2, wh = 5 })
      line({ 0.26, 0.62, 9, 0.26, 0.74, 6, 0.68, 0.74, 6, 0.68, 0.62, 9 }); tree(0.88, 0.8, 11); return 32 end
    for k = 2, 0, -1 do cottage(0.12 + k * 0.25, 0.22, 0.23, 0.4, 16, 10, 'v', 2) end; tree(0.36, 0.84, 10); tree(0.74, 0.86, 11); return 30
  end,
  tenement = function(s, _, _, _, v)
    if v == 2 then slab(0.14, 0.2, 0.84, 0.5, 34, 4, 8); walls(0.14, 0.2, 0.84, 0.5, 0, 34, { nl = 0, dark = 2 }); cyl(0.3, 0.3, 2, 2, 34, 42); cyl(0.7, 0.3, 2, 2, 34, 42); tree(0.5, 0.8, 13); return 44
    elseif v == 3 then -- a yard between two wings
      slab(0.12, 0.14, 0.4, 0.86, 30, 4, 3); slab(0.4, 0.14, 0.88, 0.4, 30, 4, 6); tree(0.66, 0.66, 14); tree(0.8, 0.84, 11); return 34
    elseif v == 4 then -- an old one: a pitched roof over four floors
      gable(0.16, 0.22, 0.82, 0.52, 30, 9, 'u', 5); walls(0.16, 0.22, 0.82, 0.52, 0, 30, { nl = 7, fl = 4, wh = 4 }); tree(0.3, 0.8, 12); return 42 end
    slab(0.14, 0.2, 0.84, 0.5, 32, 4, 8); tree(0.3, 0.76, 13); tree(0.62, 0.8, 14); return 36
  end,
  block = function(s, _, _, _, v)
    if v == 2 then slab(0.3, 0.3, 0.7, 0.66, 78, 12, 4); tree(0.84, 0.8, 12); tree(0.16, 0.86, 13); Iso.car(0.5, 0.95, s % 2 == 0); return 80
    elseif v == 3 then slab(0.06, 0.3, 0.94, 0.54, 40, 6, 11); tree(0.3, 0.8, 12); tree(0.7, 0.84, 13); Iso.car(0.5, 0.95, true); return 42 end
    slab(0.2, 0.24, 0.8, 0.56, 54, 8, 7); tree(0.84, 0.8, 12); tree(0.5, 0.86, 13); Iso.car(0.5, 0.95, s % 2 == 0); return 56
  end,
  farm = function(s) tree(0.86, 0.2, 13); beds(0.5, 0.5, 0.92, 0.92, 7); cottage(0.1, 0.56, 0.3, 0.3, 8, 8, 'u', 1); cottage(0.14, 0.14, 0.4, 0.3, 11, 9, 'v', 2); fence(0.06, 0.06, 0.95, 0.95); return 26 end,
  fishery = function(s)
    for k = 0, 2 do local x, y = P(0.3 + k * 0.2, 0.86 - k * 0.04, 0); Iso.path({ x - 12, y, x - 7, y - 2, x - 2, y, x + 3, y - 2, x + 8, y }) end
    local x, y = P(0.7, 0.66, 0); Iso.path({ x - 12, y - 2, x + 12, y - 2, x + 8, y + 4, x - 8, y + 4, x - 12, y - 2, x, y - 2, x, y - 20, x + 9, y - 5, x, y - 5 })
    line({ 0.3, 0.62, 0, 0.3, 0.62, 12, 0.56, 0.62, 12, 0.56, 0.62, 0 }); line({ 0.3, 0.62, 12, 0.43, 0.62, 3, 0.56, 0.62, 12 })
    cottage(0.14, 0.14, 0.44, 0.32, 10, 9, 'u', 2); return 26
  end,
  sawmill = function(s)
    for k = 0, 2 do local a, b = { P(0.56, 0.6 + k * 0.1, 3) }, { P(0.92, 0.6 + k * 0.1, 3) }; Iso.path({ a[1], a[2], b[1], b[2], b[1], b[2] - 3, a[1], a[2] - 3, a[1], a[2] }) end
    Iso.smoke(0.2, 0.2, 30, 6); cyl(0.2, 0.2, 3, 2, 0, 30); gable(0.1, 0.28, 0.76, 0.52, 12, 9, 'u', 4); walls(0.1, 0.28, 0.76, 0.52, 0, 12, { nl = 0 }); tree(0.2, 0.86, 13, true); return 34
  end,
  mine = function(s)
    heap(0.68, 0.72, 17); heap(0.3, 0.8, 12)
    line({ 0.36, 0.44, 0, 0.42, 0.4, 44, 0.56, 0.44, 0, 0.5, 0.4, 44, 0.42, 0.4, 44, 0.46, 0.4, 52, 0.5, 0.4, 44, 0.86, 0.3, 14 })
    line({ 0.38, 0.44, 14, 0.54, 0.44, 14, 0.4, 0.44, 28, 0.52, 0.44, 28 })
    cottage(0.62, 0.14, 0.28, 0.3, 14, 8, 'v', 1); cottage(0.1, 0.12, 0.3, 0.24, 9, 7, 'u', 2); return 54
  end,
  workshop = workshop,
  factory = function(s, y, c, shut) return KIND[13](s, y, c, shut) end,
  plant = function(s, y, c, shut) return KIND[15](s, y, c, shut) end,
  market = function() return KIND[21]() end,
  shop = function(s) return KIND[19](s) end,
  store = function(s, y) return KIND[20](s, y) end,
  tavern = function(s) awning(0.2, 0.62, 0.62, 10); hip(0.16, 0.2, 0.7, 0.6, 14, 9); walls(0.16, 0.2, 0.7, 0.6, 0, 14, { nl = 3, w = 3, wh = 5 }); local x, y = P(0.8, 0.8, 0); Iso.path({ x - 6, y, x - 6, y - 8, x + 6, y - 8, x + 6, y, x - 6, y, x - 6, y - 4, x + 6, y - 4 }); tree(0.86, 0.36, 13); return 26 end,
  cafe = function(s) awning(0.18, 0.7, 0.66, 10); flat(0.16, 0.22, 0.72, 0.64, 14); walls(0.16, 0.22, 0.72, 0.64, 0, 14, { nl = 4, w = 4, wh = 5 }); for k = 0, 2 do Iso.disc(0.3 + k * 0.2, 0.86, 4) end; tree(0.88, 0.5, 12); return 24 end,
  restaurant = function(s) return KIND.club(s) end,
  inn = function(s) cottage(0.56, 0.5, 0.32, 0.34, 11, 9, 'u', 2); hip(0.12, 0.16, 0.6, 0.46, 22, 9); walls(0.12, 0.16, 0.6, 0.46, 0, 22, { nl = 4, fl = 2, wh = 4 }); fence(0.08, 0.08, 0.94, 0.94); return 34 end,
  bank = function() return KIND.bank() end,
  bath = function(s) Iso.smoke(0.72, 0.3, 30, 7); cyl(0.72, 0.3, 3, 2, 0, 30); cottage(0.14, 0.24, 0.5, 0.42, 11, 9, 'u', 2); cyl(0.8, 0.74, 7, 7, 0, 8); tree(0.2, 0.86, 12); return 34 end,
  church = function(s) return KIND.church(s) end,
  club = function(s) Iso.flag(0.4, 0.4, 22, 12); hip(0.14, 0.2, 0.78, 0.62, 16, 9); door(0.46, 0.62, 8); walls(0.14, 0.2, 0.78, 0.62, 0, 16, { nl = 6, wh = 5 }); tree(0.88, 0.8, 13); return 34 end,
  cinema = function(s) return KIND.club(s) end,
  theatre = function() return KIND[12]() end,
  library = function() temple(0.3, 0.5, 0.62, 0.74, 13, 6, 3); slab(0.16, 0.18, 0.8, 0.52, 18, 2, 6); tree(0.86, 0.84, 13); tree(0.14, 0.86, 12); return 30 end,
  stadium = function()
    Iso.disc(0.5, 0.5, 34); Iso.disc(0.5, 0.5, 26); Iso.disc(0.5, 0.5, 16)
    line({ 0.5, 0.26, 0, 0.5, 0.74, 0 }); Iso.flag(0.14, 0.14, 0, 16); Iso.flag(0.86, 0.14, 0, 16); return 18
  end,
  park = function(s) return KIND.park(s) end,
  school = function(s) return KIND[1](s) end,
  college = function(s) Iso.smoke(0.8, 0.26, 34, 6); cyl(0.8, 0.26, 3, 2, 0, 34); flat(0.12, 0.2, 0.7, 0.6, 24); door(0.42, 0.6, 8); walls(0.12, 0.2, 0.7, 0.6, 0, 24, { nl = 6, fl = 3, wh = 4 }); tree(0.84, 0.8, 13); return 40 end,
  university = function() return KIND[2]() end,
  clinic = function() return KIND[22]() end,
  hospital = function() return KIND[3]() end,
  pharmacy = function(s) Iso.redcross(0.44, 0.42, 22, 8); hip(0.2, 0.24, 0.68, 0.6, 14, 8); walls(0.2, 0.24, 0.68, 0.6, 0, 14, { nl = 3, w = 3, wh = 5 }); tree(0.86, 0.6, 13); tree(0.3, 0.88, 11); return 32 end,
  townhall = function(s) return KIND.hall(s) end,
  post = function() return KIND[10]() end,
  police = function() return KIND[4]() end,
  fire = function() return KIND[11]() end,
  court = function() Iso.flag(0.5, 0.44, 30, 12); temple(0.16, 0.16, 0.84, 0.72, 22, 12, 7); return 44 end,
  paper = function(s) local a, b = { P(0.2, 0.64, 26) }, { P(0.7, 0.64, 26) }; Iso.path({ a[1], a[2], b[1], b[2], b[1], b[2] - 8, a[1], a[2] - 8, a[1], a[2] }); Iso.mark({ a[1], a[2], b[1], b[2], b[1], b[2] - 8, a[1], a[2] - 8 }); slab(0.16, 0.2, 0.74, 0.64, 24, 3, 6); tree(0.88, 0.76, 12); return 36 end,
  station = function() return KIND[6]() end,
  depot = function() return KIND[5]() end,
  port = function(s)
    for k = 0, 3 do local x, y = P(0.2 + k * 0.2, 0.92, 0); Iso.path({ x - 10, y, x - 5, y - 2, x, y, x + 5, y - 2, x + 10, y }) end
    local x, y = P(0.6, 0.78, 0); Iso.path({ x - 20, y - 3, x + 20, y - 3, x + 14, y + 5, x - 14, y + 5, x - 20, y - 3 }); Iso.path({ x - 6, y - 3, x - 6, y - 11, x + 8, y - 11, x + 8, y - 3 }); Iso.path({ x + 2, y - 11, x + 2, y - 20, x + 6, y - 20, x + 6, y - 11 })
    line({ 0.06, 0.66, 0, 0.94, 0.66, 0 }); for k = 0, 5 do line({ 0.1 + k * 0.16, 0.66, 0, 0.1 + k * 0.16, 0.66, -5 }) end
    cottage(0.12, 0.14, 0.5, 0.3, 12, 8, 'u', 3); return 28
  end,
}

-- An empty plot looks like the land of its hex: a wood, a meadow or a ploughed field
local function empty(t, d, s)
  local c = Wd.raw(t.cells[d])
  if c == 'f' or c == 'H' then if s % 3 > 0 then return wood(s, s % 2 == 0) end
  elseif c == 'a' then if s % 3 == 0 then return field(s) end
  elseif s % 5 == 0 then return wood(s, true) end
  return waste(s)
end
local function drawTile(t, d, n)
  local s = hash(S.st.seed, t.id * 43 + n, 841) % 1000
  local k, p = Town.at(t, n)
  if not k then return empty(t, d, s) end
  local stage = Town.stageOf(p)
  if stage == 1 then return works() end
  if Town.condOf(p) == 0 then return ruin(s) end
  if stage == 2 then closed() end
  local f = DRAW[k.id]
  return f and f(s, S.year(), 1, stage == 2, k.v) or 20
end
-- What lies behind the last street: only grass, trees and water. Nothing here looks like a thing that can be tapped
local function outside(t, d, i, j, wet, woody)
  local s = hash(S.st.seed, t.id * 53 + d * 400 + (i + 9) * 20 + j + 9, 843) % 1000
  if wet and j - i >= 7 then return water(s) end
  if woody and s % 4 == 0 and Iso.lod == 0 then return wood(s, true) end
  if s % 3 == 0 then waste(s) end
end

-- layer: nil for pen lines worked out here, or the canvas of a layer (Iso.play)
local LOW = BOT - TOP
local BACK, FRONT = -8, 18 -- the rows of plots, from the farthest to the nearest
-- tall, from, to: a layer can be painted in parts, some rows at a time
local function build(t, d, layer, tall, from, to)
  if not layer then Iso.begin(0, TOP, 479, BOT, HX, HY, CX, CY) end
  tall = tall or {}
  local cell = t.cells[d]
  local wet, woody = false, false
  for q = 1, 6 do
    local nb = Wd.side(cell, q)
    if nb and (Wd.land(nb) == 'w' or Wd.river(cell, nb)) then wet = true end
    if nb and Wd.land(nb) == 'f' then woody = true end
  end
  local function plot(i, j)
    local x, y = CX + (i - j) * HX, CY + (i + j + 1) * HY
    if x > -HX and x < 480 + HX and y > TOP - HY and y < BOT + HY + 30 then
      Iso.at(i, j)
      if i >= 0 and i < N and j >= 0 and j < N then
        local n = (d - 1) * N * N + j * N + i + 1
        tall[j * N + i + 1] = drawTile(t, d, n) or 10
        -- the kerb of the plot
        line({ 0.04, 0.96, 0, 0.96, 0.96, 0, 0.96, 0.04, 0, 0.04, 0.04, 0, 0.04, 0.96, 0 })
      elseif not (Iso.lod > 1 and (i + j) % 2 == 0) then outside(t, d, i, j, wet, woody) end
      if layer then Iso.play(layer, LOW) end
    end
  end
  -- roads out of town and a few carts or cars, under everything else
  local function roads()
    Iso.at(0, 0)
    for k = 0, 3 do Iso.car(0.6 + (t.id * 7 + k * 31) % 50 / 10, ({ 3, 1, 5, 2 })[k + 1], true) end
    for _, a in ipairs({ 2.96, 3.04 }) do line({ a, 6, 0, a, 11, 0 }); line({ a, 0, 0, a, -6, 0 }); line({ 6, a, 0, 11, a, 0 }); line({ 0, a, 0, -6, a, 0 }) end
    if layer then Iso.play(layer, LOW) end
  end
  if layer then -- from the back to the front: the same picture for a fraction of the work
    if from == BACK then
      layer:rect(0, 0, 480, LOW + 1, { fill = true, color = 0 })
      roads()
    end
    for sum = from, to do for i = min(11, sum + 5), max(-5, sum - 11), -1 do plot(i, sum - i) end end
    return tall
  end
  for sum = FRONT, BACK, -1 do for i = max(-5, sum - 11), min(11, sum + 5) do plot(i, sum - i) end end
  roads()
  return Iso.tidy(), tall
end
local STEPS = 6 -- so many breaks of Iso make one step of the work
-- The picture of a district is worked out when its plots have changed and kept as pen lines
local function stamp(t, d)
  local sum = 0
  for n = (d - 1) * 36 + 1, d * 36 do local p = t.plots[n]; sum = (sum * 31 + (p & 255) + (p ~= 0 and p >> 18 & 15 == 0 and 7 or 0)) % 1000003 end   -- kind and stage, not the people
  return t.id .. ':' .. d .. ':' .. S.st.seed .. ':' .. sum .. ':' .. S.ver
end
function Art.stale(t, d)
  local c = Art.cache
  return not (c and c.key == stamp(t, d) and (not c.img or c.img == S.Map.board()))
end
-- A finished picture is also kept on the card: opening the same district again costs a twentieth of drawing it
local function file(t, d) return 'art' .. t.id .. '_' .. d .. '.txt' end
local function keep(t, d, c)
  if not (ctx and ctx.storage) then return end
  S.room()
  local rows = { c.key, table.concat(c.tall, ',') }
  for k = 1, #c.out do rows[#rows + 1] = table.concat((Iso.unpack(c.out[k])), ',') end
  pcall(function() ctx.storage:write(file(t, d), table.concat(rows, '\n')) end)
end
local function kept(t, d, key)
  if not (ctx and ctx.storage) then return end
  S.room()
  local ok, s = pcall(function() return ctx.storage:read(file(t, d)) end)
  if not ok or type(s) ~= 'string' or s:sub(1, #key + 1) ~= key .. '\n' then return end
  local c, n = { key = key, out = {}, tall = {} }, 0
  for row in s:gmatch('[^\n]+', #key + 2) do
    n = n + 1
    local p = n == 1 and c.tall or {}
    local k = 0
    for v in row:gmatch('-?%d+') do k = k + 1; p[k] = math.tointeger(tonumber(v)) end
    if n > 1 then c.out[n - 1] = Iso.pack(p) end
  end
  if #c.out > 0 then return c end
end
-- On a layer the picture is drawn anew in one go; it stays there while the player is on other screens
local laying -- a plan half way onto the layer: its key, the layer, the heights, the next row
local function laid(t, d, key)
  local M = S.Map
  local img = M and M.board()
  if not img then laying = nil; return end
  if not (laying and laying[1] == key and laying[2] == img) then laying = { key, img, {}, BACK } end
  local tall, from = laying[3], laying[4]
  local to = from == BACK and 1 or min(FRONT, from + 2)
  local ok = M.paint(function(g)
    Iso.lod = 0
    Iso.canvas(HX, HY, CX, CY - TOP)
    Iso.record(true)
    build(t, d, g, tall, from, to)
  end)
  Iso.record()
  if not ok then laying = nil; return end
  laying[4] = to + 1
  if to < FRONT then return false end
  laying = nil
  for n = 1, 36 do tall[n] = (tall[n] or 10) // 1 end
  return { key = key, img = img, tall = tall }
end
local making -- the picture being made in steps: { key, coroutine }
-- One step towards the picture; true when it is ready
function Art.step(t, d)
  local key = stamp(t, d)
  if not Art.stale(t, d) then return true end
  if not (making and making[1] == key) then
    Art.cache, making = nil, nil -- the old plan goes before the new one is built
    local c = laid(t, d, key)
    if c == false then return end -- some rows are on the layer, the rest at the next step
    Art.cache = c or kept(t, d, key)
    if Art.cache then return true end
    making = { key, coroutine.create(function()
      local out, tall
      for lod = 0, 3 do Iso.lod = lod; out, tall = build(t, d); if #out <= 800 then break end end
      Iso.lod = 0
      Iso.out = {}
      for n = 1, 36 do tall[n] = (tall[n] or 10) // 1 end
      return { key = key, out = out, tall = tall }
    end) }
    return
  end
  local co = making[2]
  Iso.co = co
  for _ = 1, STEPS do
    local ok, c = coroutine.resume(co)
    if not ok then making = nil; Iso.lod = 0; error(c, 0) end
    if c then
      making = nil
      keep(t, d, c)
      Art.cache = c
      return true
    end
  end
end
-- can it be made in the call of the tap, with no word on the screen
function Art.quick() return S.Map and S.Map.board() ~= nil end
function Art.ready(t, d)
  while not Art.step(t, d) do end
  return Art.cache
end
-- a picture on the layer takes no memory of ours: only its heights are kept
function Art.forget() making, laying = nil, nil; if Art.cache and not Art.cache.img then Art.cache = nil end end
local signs = {} -- the name plates of this frame
function Art.draw(g, t, d)
  signs = {}
  local c = Art.ready(t, d)
  if c.img then g:image(c.img, 0, TOP, { src = { x = 0, y = 0, w = 480, h = LOW + 1 } }) else Iso.show(g, c.out) end
  return c
end
-- Middle of the plot (1..36) on the screen, and the height of what stands there
function Art.spot(n) local i, j = (n - 1) % N, (n - 1) // N; return CX + (i - j) * HX, CY + (i + j + 1) * HY end
-- Which plot was touched: the nearest building that covers the point
function Art.touch(x, y)
  local tall = Art.cache and Art.cache.tall or {}
  for sum = 2 * N - 2, 0, -1 do
    for i = max(0, sum - N + 1), min(N - 1, sum) do
      local n = (sum - i) * N + i + 1
      local cx, cy = Art.spot(n)
      local dx = math.abs(x - cx)
      if dx <= HX and y <= cy + HY * (1 - dx / HX) and y >= cy - max((tall[n] or 0) * (dx < HX * 0.62 and 1 or 0), HY * (1 - dx / HX)) then return n end
    end
  end
end
-- The chosen plot: a heavy frame on the ground and a pin above the roof
function Art.pick(g, n)
  local x, y = Art.spot(n)
  local h = Art.cache and Art.cache.tall[n] or 20
  g:polyline({ x - HX + 3, y, x, y - HY + 3, x + HX - 3, y })
  for q = 0, 3 do g:polyline({ x - HX + 1 + q, y, x, y + HY - 1 - q, x + HX - 1 - q, y }) end
  local py = max(TOP + 24, y - h - 4)
  local p, flip = {}, false
  for k = 0, 16 do
    local w = k <= 7 and k or fl((7.5 * 7.5 - (k - 9) * (k - 9)) ^ 0.5 + 0.5)
    if k > 7 then w = max(0, w) end
    local a, b = x - w, x + w
    if flip then a, b = b, a end; flip = not flip
    p[#p + 1] = a; p[#p + 1] = py - k; p[#p + 1] = b; p[#p + 1] = py - k
  end
  g:rect(x - 9, py - 18, 19, 13, { fill = true, color = 0 }); g:polyline(p); g:rect(x - 2, py - 12, 5, 5, { fill = true, color = 0 })
end
-- A name plate under a building; own = the hero's own place (a black bar on the left)
function Art.label(g, n, s, own)
  local x, y = Art.spot(n)
  local w = S.U.width(s, 16) + (own and 14 or 10)
  local lx, ly = clamp(x - w // 2, 2, 478 - w), y + HY - 15
  local high = clamp(S.Fit.back(S.U.font(16).line_height or 16) + 2, 19, 22)
  if ly + high >= BOT then ly = BOT - high - 1 end
  local function free(a)
    for _, q in ipairs(signs) do if lx < q[1] + q[3] and q[1] < lx + w and a < q[2] + high and q[2] < a + high then return end end
    return a >= TOP and a + high < BOT
  end
  if not free(ly) then
    local a = free(ly - high - 1) and ly - high - 1 or free(ly + high + 1) and ly + high + 1
    if not a and not own then return end
    ly = a or ly
  end
  signs[#signs + 1] = { lx, ly, w }
  g:rect(lx, ly, w, high, { fill = true, color = 0 }); g:rect(lx, ly, w, high)
  if own then g:rect(lx, ly, 4, high, { fill = true }) end
  g:text(lx + (own and 9 or 5), ly, s, { font = S.U.font(16) })
end
