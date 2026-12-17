-- 18b_townart.lua: the town seen from above: streets, every kind of building, yards, river, woods and fields around
local V = App.V
local Iso = V.Iso
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local roll = V.roll
local W = V.World
local walls, flat, gable, hip, cyl, tree, line, cover, P = Iso.walls, Iso.flat, Iso.gable, Iso.hip, Iso.round, Iso.tree, Iso.line, Iso.cover, Iso.P

local N = 6
local HX, HY, CX, TOP, BOT, CY = 40, 30, 240, 130, 526, 165
local Art = { tall = {}, cache = nil }
V.TownArt = Art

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

-- ---------------------------------------------------------------- dwelling houses: from a shack to a tower block
local function dwelling(s, c, class, year)
  if class >= 3 and year >= 1958 and s % 5 == 0 then slab(0.2, 0.24, 0.8, 0.56, 54, 8, 7); tree(0.84, 0.8, 12); tree(0.5, 0.86, 13); return 56
  elseif class >= 3 and s % 5 <= 1 or class == 2 and s % 6 == 0 then
    slab(0.14, 0.2, 0.84, 0.5, 32, 4, 8); tree(0.3, 0.76, 13); tree(0.62, 0.8, 14); Iso.car(0.5, 0.95, true); return 36
  elseif class >= 2 and s % 5 == 2 then -- terraced houses
    for k = 2, 0, -1 do cottage(0.12 + k * 0.25, 0.22, 0.23, 0.4, 16, 10, 'v', 2) end
    tree(0.36, 0.84, 10); tree(0.74, 0.86, 11); return 30
  elseif s % 5 == 3 then
    tree(0.84, 0.72, 15); cottage(0.16, 0.2, 0.5, 0.42, 13, 11, s % 2 == 0 and 'u' or 'v', 3); beds(0.14, 0.72, 0.56, 0.9, 7); return 30
  elseif s % 5 == 4 then
    cottage(0.52, 0.5, 0.34, 0.32, 9, 9, 'u', 2); cottage(0.14, 0.16, 0.34, 0.34, 10, 9, 'v', 1); tree(0.8, 0.26, 14); tree(0.24, 0.78, 12); return 28
  end
  tree(0.18, 0.8, 13); cottage(0.28, 0.24, 0.5, 0.4, 12, 11, 'u', 3); fence(0.1, 0.12, 0.92, 0.92); return 28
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
-- the hero's own house has as many floors and rooms as he has built
local function myHome(h)
  local sh = h and V.Home and V.Home.shape and V.Home.shape(h) or { 2 }
  local f, w = #sh, 0
  for _, n in ipairs(sh) do w = max(w, n) end
  local d = 0.16 + w * 0.11
  local hh = 4 + f * 9
  local u0 = 0.5 - d / 2
  if h and V.Market and not V.Market.hasYard(h) then slab(0.18, 0.2, 0.8, 0.56, 36, 4, 7); tree(0.4, 0.8, 12)
    return 40 end
  tree(0.88, 0.78, 14); hip(u0, 0.24, u0 + d, 0.62, hh, 10); walls(u0, 0.24, u0 + d, 0.62, 0, hh, { nl = min(8, w + 1), fl = f, wh = 5 }); beds(0.16, 0.74, 0.6, 0.9, 7)
  return hh + 14
end
Art.KIND = KIND

-- ---------------------------------------------------------------- the whole district
local function drawTile(cid, t, i, o)
  local s = roll(cid * 43 + i, 841, 1000)
  local class = t.class or 1
  if o.t == 'obj' then local f = KIND[o.k]; local h = 20; if not o.open then closed() end; if f then h = f(s, V.year, class, not o.open) end; return h end
  if o.t == 'own' then
    local q = o.o
    if q.w and q.k == 'raze' then line({ 0.8, 0.26, 0, 0.8, 0.26, 50, 0.3, 0.26, 50, 0.3, 0.26, 47, 0.83, 0.26, 47, 0.83, 0.26, 0 }); line({ 0.4, 0.26, 47, 0.4, 0.26, 26 }); return max(52, ruin(s)) end
    if q.w then return works() end
    if q.k == 'm' then local k = tonumber(q.s) or q.s; if k == 'homes' or k == 'social' then slab(0.12, 0.5, 0.86, 0.74, 26, 3, 8); slab(0.12, 0.12, 0.86, 0.34, 34, 4, 8); return 40 end; return (KIND[k] or KIND[20])(s, V.year, class) end
    if q.k == 'firm' then
      for _, f in ipairs(V.Biz.firms) do if f.id == q.f then local k = not V.Biz.retail(f) and 13 or f.fmt == 1 and 21 or 19; return KIND[k](s, V.year, class, f.cond <= 0 or f.conserved) end end
      return waste(s)
    elseif q.k == 'shop' then Iso.smoke(0.8, 0.3, 40, 7); cyl(0.8, 0.3, 3, 2, 0, 40); gable(0.1, 0.16, 0.4, 0.84, 13, 9, 'v'); walls(0.1, 0.16, 0.4, 0.84, 0, 13, { nl = 2 }); gable(0.42, 0.4, 0.72, 0.84, 13, 9, 'v'); walls(0.42, 0.4, 0.72, 0.84, 0, 13, { nl = 2 }); return 44
    elseif q.k == 'store' then gable(0.1, 0.16, 0.88, 0.7, 15, 10, 'u', 4); line({ 0.4, 0.7, 0, 0.4, 0.7, 11, 0.6, 0.7, 11, 0.6, 0.7, 0, 0.4, 0.7, 11 }); walls(0.1, 0.16, 0.88, 0.7, 0, 15, {}); Iso.car(0.5, 0.88, true); return 30
    elseif q.k == 'block' then local n = #q.g; slab(0.14, 0.2, 0.84, 0.6, n * 10 + 4, n, 7, 3); if math.abs(q.g[1][1]) >= 2 and math.abs(q.g[1][1]) <= 4 then awning(0.2, 0.78, 0.6, 9) end; Iso.car(0.5, 0.92, true); return n * 10 + 8
    elseif q.k == 'rent' then slab(0.14, 0.2, 0.84, 0.6, 38, 4, 8, 3); tree(0.4, 0.86, 12); return 42
    elseif q.k == 'home' then
      return myHome(V.Works.homeAt(cid, i))
    end
    -- a bought plot: a fence and a board
    local x, y = P(0.5, 0.78, 0); Iso.path({ x, y, x, y - 12, x - 9, y - 12, x - 9, y - 20, x + 9, y - 20, x + 9, y - 12, x, y - 12 }); Iso.mark({ x - 9, y - 20, x + 9, y - 20, x + 9, y - 12, x - 9, y - 12 })
    fence(0.08, 0.08, 0.93, 0.93)
    if q.b == 'house' then return dwelling(s, 4, class, V.year) elseif q.b == 'wood' then return wood(s) elseif q.b == 'ruin' then return ruin(s) elseif q.b == 'field' then return field(s)
    elseif q.b == 'bld' and KIND[q.bk] then closed(); return KIND[q.bk](s, V.year, class, true) or 20 end
    return 20
  end
  if KIND[o.t] then return KIND[o.t](s, V.year, class) end
  if o.t == 'wood' then return wood(s) elseif o.t == 'field' then return field(s) elseif o.t == 'ruin' then return ruin(s) elseif o.t == 'house' then return dwelling(s, o.c or 5, class, V.year) end
  return waste(s)
end
-- What lies behind the last street: only grass and water. Nothing here looks like a thing that can be tapped
local function outside(cid, t, d, i, j)
  local s = roll(cid * 53 + d * 400 + (i + 9) * 20 + j + 9, 843, 1000)
  if d == 3 and j - i >= 6 or d ~= 3 and (t.class or 1) <= 2 and t.river and j - i >= 8 then return water(s) end
  if s % 3 == 0 then waste(s) end
end

local LABEL = { [3] = 1, [6] = 1, hall = 1 }
local function build(cid, t, d, plan)
  Iso.begin(0, TOP, 479, BOT, HX, HY, CX, CY)
  local tall = {}
  for sum = 18, -8, -1 do
    for i = max(-5, sum - 11), min(11, sum + 5) do
      local j = sum - i
      local x, y = CX + (i - j) * HX, CY + (i + j + 1) * HY
      if x > -HX and x < 480 + HX and y > TOP - HY and y < BOT + HY + 30 then
        Iso.at(i, j)
        if i >= 0 and i < N and j >= 0 and j < N then
          local n = (d - 1) * N * N + j * N + i + 1
          tall[j * N + i + 1] = drawTile(cid, t, n, plan[n]) or 10
          -- the kerb of the plot
          line({ 0.04, 0.96, 0, 0.96, 0.96, 0, 0.96, 0.04, 0, 0.04, 0.04, 0, 0.04, 0.96, 0 })
        elseif not (Iso.lod > 1 and (i + j) % 2 == 0) then outside(cid, t, d, i, j) end
      end
    end
  end
  Iso.at(0, 0)
  if not t.ghost then -- roads out of town and a few cars, under everything else
    for k = 0, 3 do Iso.car(0.6 + (cid * 7 + k * 31) % 50 / 10, ({ 3, 1, 5, 2 })[k + 1], true) end
    for _, a in ipairs({ 2.96, 3.04 }) do line({ a, 6, 0, a, 11, 0 }); line({ a, 0, 0, a, -6, 0 }); line({ 6, a, 0, 11, a, 0 }); line({ 0, a, 0, -6, a, 0 }) end
  end
  return Iso.tidy(), tall
end
function Art.draw(cid, d, plan)
  local c = Art.cache
  if not c or c.plan ~= plan or c.d ~= d or c.cid ~= cid then
    local t = W.Cities()[cid]
    local out, tall
    Art.cache = nil -- the old plan goes before the new one is built: two plans do not fit on the reader
    for lod = 0, 3 do Iso.lod = lod; out, tall = build(cid, t, d, plan); if #out <= 800 then break end; out = nil; Iso.out = {}; V.tidy(true) end
    Iso.lod = 0
    c = { plan = plan, d = d, cid = cid, out = out, tall = tall }
    Art.cache = c
  end
  Iso.show(c.out)
  return c
end
-- Middle of the plot (1..36) on the screen, and the height of what stands there
function Art.spot(n) local i, j = (n - 1) % N, fl((n - 1) / N); return CX + (i - j) * HX, CY + (i + j + 1) * HY end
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
function Art.pick(n)
  local x, y = Art.spot(n)
  local h = Art.cache and Art.cache.tall[n] or 20
  V.g:polyline({ x - HX + 3, y, x, y - HY + 3, x + HX - 3, y })
  for q = 0, 3 do V.g:polyline({ x - HX + 1 + q, y, x, y + HY - 1 - q, x + HX - 1 - q, y }) end
  local py = max(TOP + 24, y - h - 4)
  local p, flip = {}, false
  for k = 0, 16 do
    local w = k <= 7 and k or fl((7.5 * 7.5 - (k - 9) * (k - 9)) ^ 0.5 + 0.5)
    if k > 7 then w = max(0, w) end
    local a, b = x - w, x + w
    if flip then a, b = b, a end; flip = not flip
    p[#p + 1] = a; p[#p + 1] = py - k; p[#p + 1] = b; p[#p + 1] = py - k
  end
  V.cut(x - 9, py - 18, 19, 13); V.g:polyline(p); V.cut(x - 2, py - 12, 5, 5)
end
function Art.label(n, s, own)
  local x, y = Art.spot(n)
  local w = 15 + fl(utf8.len(s) * 9.6)
  local lx, ly = clamp(x - fl(w / 2), 2, 478 - w), y + HY - 15
  if ly + 20 > BOT then ly = BOT - 20 end
  V.cut(lx, ly, w, 19); V.box(lx, ly, w, 19)
  if own then V.ink(lx, ly, 4, 19) end
  V.text(lx + (own and 5 or 2), ly, s, w - (own and 6 or 4), 16, true)
end
function Art.named(o, first) return LABEL[o.t == 'obj' and o.k or o.t] and first end
App.reg('townart', { reset = function() Art.cache = nil end })
