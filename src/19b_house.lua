-- 19b_house.lua: a house cut open. Every room is furnished by its purpose and can be tapped, changed or added
local V = App.V
local Iso, Home = V.Iso, V.Home
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Items = V.World, V.Items
local function T(v) return L(v[1], v[2]) end
local House = { f = 1, c = 1, up = nil, pick = false }
V.House = House
local path, mark, tree = Iso.path, Iso.mark, Iso.tree

-- ---------------------------------------------------------------- pen
local function frame(x, y, w, h) path({ x, y, x + w, y, x + w, y + h, x, y + h, x, y }); mark({ x, y, x + w, y, x + w, y + h, x, y + h }) end
local function solid(x, y, w, h)
  local p, flip = {}, false
  if w >= h then for k = 0, h - 1 do local a, b = x, x + w - 1; if flip then a, b = b, a end; flip = not flip; p[#p + 1] = a; p[#p + 1] = y + k; p[#p + 1] = b; p[#p + 1] = y + k end
  else for k = 0, w - 1 do local a, b = y, y + h - 1; if flip then a, b = b, a end; flip = not flip; p[#p + 1] = x + k; p[#p + 1] = a; p[#p + 1] = x + k; p[#p + 1] = b end end
  path(p); mark({ x, y, x + w - 1, y, x + w - 1, y + h - 1, x, y + h - 1 })
end
local function shade(x, y, w, h, step) Iso.hatch(x, y, x + w, y, x + w, y + h, x, y + h, step or 3) end
local function rows(x, y, w, h, step) Iso.hatch(x, y, x, y + h, x + w, y + h, x + w, y, step or 3) end
local function ball(x, y, r)
  local p, flip = {}, false
  for k = -r, r do local q = fl((r * r - k * k) ^ 0.5 + 0.5); local a, b = x - q, x + q; if flip then a, b = b, a end; flip = not flip; p[#p + 1] = a; p[#p + 1] = y + k; p[#p + 1] = b; p[#p + 1] = y + k end
  path(p); mark({ x - r, y - r, x + r, y - r, x + r, y + r, x - r, y + r })
end
local function ring(x, y, r) local p = {}; for k = 0, 10 do local a = k * math.pi / 5; p[#p + 1] = x + r * math.cos(a); p[#p + 1] = y + r * math.sin(a) end; path(p) end
local function person(x, g, sit)
  ball(x, g - (sit and 15 or 20), 2)
  if sit then solid(x - 2, g - 12, 5, 7); path({ x + 2, g - 6, x + 7, g - 6, x + 7, g, x + 8, g, x + 8, g - 7, x + 2, g - 7 })
  else solid(x - 2, g - 17, 5, 9); path({ x - 2, g - 8, x - 2, g, x - 1, g, x - 1, g - 8, x + 2, g - 8, x + 2, g, x + 1, g, x + 1, g - 8 }) end
end
local function picture(x, y, w, h) path({ x + 2, y + h - 3, x + w * 0.4, y + 4, x + w * 0.6, y + h - 5, x + w * 0.75, y + 5, x + w - 2, y + h - 3 }); frame(x, y, w, h) end
local function window(x, y, w, h)
  path({ x + w / 2, y, x + w / 2, y + h, x + w / 2, y + h * 0.4, x, y + h * 0.4, x + w, y + h * 0.4 })
  path({ x + 1, y, x + 4, y + h * 0.5, x + 1, y + h, x + 2, y, x + 1, y + h }); path({ x + w - 1, y, x + w - 4, y + h * 0.5, x + w - 1, y + h, x + w - 2, y, x + w - 1, y + h })
  frame(x, y, w, h); path({ x - 2, y + h + 1, x + w + 2, y + h + 1 })
end
local function lamp(x, y, n) path({ x, y, x, y + n, x - 5, y + n + 5, x + 5, y + n + 5, x, y + n, x - 3, y + n + 4, x + 3, y + n + 4 }) end

-- ---------------------------------------------------------------- rooms: x, w = the free width, t = ceiling, g = floor, s = variant
local DRAW = {}
House.DRAW = DRAW
function DRAW.bed(x, w, t, g, s)
  local b = min(w - 4, 46)
  solid(x + 2, g - 20, 3, 20); frame(x + 5, g - 15, 9, 5); shade(x + 15, g - 14, b - 18, 8, 3); frame(x + 5, g - 14, b - 6, 9); solid(x + b - 2, g - 12, 2, 12); path({ x + 5, g - 4, x + b - 2, g - 4 })
  if w > 58 then frame(x + w - 12, g - 11, 10, 11); path({ x + w - 7, g - 11, x + w - 7, g - 16, x + w - 11, g - 16, x + w - 9, g - 22, x + w - 5, g - 22, x + w - 3, g - 16, x + w - 7, g - 16 }) end
  window(x + fl(w / 2) - 7, t + 6, 15, 17)
end
function DRAW.kitchen(x, w, t, g, s, modern)
  -- a stove with a pot, a shelf, a table
  path({ x + 9, g - 27, x + 7, g - 31, x + 10, g - 34, x + 8, g - 38 })
  solid(x + 6, g - 25, 9, 4); frame(x + 2, g - 20, 17, 20); solid(x + 6, g - 12, 9, 7); path({ x + 4, g - 16, x + 17, g - 16 })
  if modern and w > 50 then frame(x + 21, g - 33, 13, 33); path({ x + 21, g - 22, x + 34, g - 22 }); solid(x + 23, g - 19, 2, 6); x, w = x + 14, w - 14 end
  local q = x + 24
  if w > 44 then path({ q, g, q, g - 13, q - 2, g - 13, x + w - 3, g - 13, x + w - 3, g - 14, q - 2, g - 14, q - 2, g - 13 }); path({ x + w - 6, g - 13, x + w - 6, g }); ring(q + 7, g - 17, 2); frame(q + 13, g - 19, 4, 5) end
  local y = t + 15
  for k = 0, 2 do frame(x + w - 8 - k * 7, y - 6 - k % 2 * 2, 4, 6 + k % 2 * 2) end
  path({ x + w - 26, y, x + w - 2, y, x + w - 2, y + 1, x + w - 26, y + 1 })
end
function DRAW.living(x, w, t, g, s)
  if w > 60 then -- a set on legs: a radio, later a television
    if V.year >= 1955 then frame(x + w - 17, g - 20, 15, 12); frame(x + w - 15, g - 18, 9, 8); path({ x + w - 10, g - 20, x + w - 14, g - 28, x + w - 10, g - 20, x + w - 5, g - 27 }) else frame(x + w - 16, g - 20, 14, 12); rows(x + w - 14, g - 18, 10, 8, 2) end
    path({ x + w - 15, g - 8, x + w - 15, g, x + w - 15, g - 8, x + w - 4, g - 8, x + w - 4, g })
  end
  person(x + 16, g - 2, true)
  local b = min(w - 8, 42)
  frame(x + 2, g - 14, 5, 12); frame(x + b - 2, g - 14, 5, 12); frame(x + 7, g - 9, b - 9, 6); shade(x + 8, g - 19, b - 11, 9, 5); frame(x + 7, g - 20, b - 9, 12)
  path({ x + 4, g - 2, x + 4, g }); path({ x + b, g - 2, x + b, g })
  picture(x + fl(w / 2) - 10, t + 8, 20, 13)
end
function DRAW.books(x, w, t, g, s)
  local b = w > 52 and w - 22 or w - 4
  if w > 52 then person(x + w - 11, g - 1, true); frame(x + w - 17, g - 10, 12, 9); path({ x + w - 18, g - 10, x + w - 18, g - 22, x + w - 15, g - 22, x + w - 15, g - 10 }) end
  local n = max(3, fl((g - t - 10) / 13))
  for k = 0, n - 1 do
    local y = g - 2 - k * 13
    local p, flip, q = {}, false, x + 4
    while q < x + b - 2 do
      local h = 7 + (q * 7 + k * 5 + s) % 4
      if (q + k) % 11 ~= 0 then for j = 0, 1 do local a, e = y, y - h; if flip then a, e = e, a end; flip = not flip; p[#p + 1] = q + j; p[#p + 1] = a; p[#p + 1] = q + j; p[#p + 1] = e end end
      q = q + 3
    end
    path(p); path({ x + 2, y + 1, x + b, y + 1 })
  end
  path({ x + 2, g, x + 2, g - n * 13, x + b, g - n * 13, x + b, g, x + b - 1, g, x + b - 1, g - n * 13 })
end
function DRAW.work(x, w, t, g, s)
  local b = min(w - 4, 48)
  solid(x + 8, g - 22, 10, 5); path({ x + 13, g - 22, x + 13, g - 27, x + 9, g - 27, x + 17, g - 27 }); frame(x + b - 16, g - 23, 11, 6)
  solid(x + 2, g - 17, b, 3); solid(x + 5, g - 14, 3, 14); solid(x + b - 4, g - 14, 3, 14); path({ x + 8, g - 5, x + b - 4, g - 5 })
  -- tools on the wall
  local y = t + 10
  path({ x + 6, y, x + 20, y + 4, x + 20, y + 9, x + 18, y + 7, x + 16, y + 8, x + 14, y + 6, x + 12, y + 7, x + 10, y + 5, x + 8, y + 5, x + 6, y })
  solid(x + 25, y, 8, 4); path({ x + 28, y + 4, x + 28, y + 14, x + 29, y + 14, x + 29, y + 4 }); path({ x + 38, y, x + 38, y + 8, x + 36, y + 13, x + 40, y + 13, x + 39, y + 8, x + 39, y })
end
function DRAW.nursery(x, w, t, g, s)
  local b = min(w - 16, 36)
  for k = 0, 5 do local q = x + 3 + k * b / 5; path({ q, g - 4, q, g - 20 }) end
  path({ x + 2, g - 20, x + 3 + b, g - 20, x + 3 + b, g, x + 3 + b, g - 4, x + 2, g - 4, x + 2, g, x + 2, g - 20 }); solid(x + 5, g - 9, b - 4, 4)
  frame(x + w - 9, g - 7, 7, 7); frame(x + w - 8, g - 14, 6, 6); ball(x + w - 14, g - 3, 3)
  local c = x + fl(b / 2)
  path({ c, t, c, t + 8, c - 12, t + 10, c - 12, t + 15, c - 14, t + 18, c - 10, t + 18, c - 12, t + 15, c - 12, t + 10, c, t + 8, c, t + 17, c - 2, t + 20, c + 2, t + 20, c, t + 17, c, t + 8, c + 12, t + 10, c + 12, t + 15, c + 10, t + 18, c + 14, t + 18, c + 12, t + 15 })
end
function DRAW.gym(x, w, t, g, s)
  local c = x + 13
  path({ c, t, c, t + 12 }); frame(c - 6, t + 12, 12, 26); shade(c, t + 13, 6, 24, 2); person(x + 29, g)
  if w > 46 then local q = x + w - 13; solid(q - 2, g - 6, 3, 6); solid(q + 8, g - 6, 3, 6); path({ q, g - 3, q + 9, g - 3 }) end
  path({ x + w - 12, t + 8, x + w - 12, g - 12, x + w - 4, g - 12, x + w - 4, t + 8, x + w - 4, t + 14, x + w - 12, t + 14, x + w - 12, t + 20, x + w - 4, t + 20, x + w - 4, t + 26, x + w - 12, t + 26 })
end
function DRAW.office(x, w, t, g, s)
  local b = min(w - 6, 44)
  person(x + 12, g - 1, true); frame(x + 23, g - 22, 12, 6); path({ x + 25, g - 22, x + 25, g - 28, x + 33, g - 28, x + 33, g - 22 })
  solid(x + 16, g - 16, b - 14, 3); frame(x + b - 10, g - 13, 11, 12); path({ x + b - 10, g - 7, x + b + 1, g - 7 }); path({ x + 18, g - 13, x + 18, g })
  picture(x + fl(w / 2) - 13, t + 7, 26, 15)
end
function DRAW.rent(x, w, t, g, s)
  local b = min(w - 14, 36)
  solid(x + 2, g - 16, 2, 16); frame(x + 4, g - 13, 7, 4); frame(x + 4, g - 11, b - 4, 6); shade(x + 12, g - 11, b - 13, 5, 4); path({ x + b, g - 5, x + b, g })
  frame(x + w - 11, g - 9, 10, 9); path({ x + w - 8, g - 9, x + w - 8, g - 12, x + w - 4, g - 12, x + w - 4, g - 9 }) -- a suitcase
  if s % 2 == 0 then person(x + w - 6, g - 10) end
  window(x + fl(w / 2) - 8, t + 6, 15, 16)
end
function DRAW.dorm(x, w, t, g, s)
  local n = w > 62 and 2 or 1
  local b = n == 2 and fl((w - 8) / 2) or min(w - 4, 46)
  for k = 0, n - 1 do
    local q = x + 2 + k * (b + 4)
    for j = 0, 1 do
      local y = g - 6 - j * 20
      frame(q + 3, y - 7, 7, 4); frame(q + 2, y - 4, b - 4, 5)
      if (s + k + j) % 3 ~= 0 then ball(q + 8, y - 8, 2); shade(q + 12, y - 9, b - 17, 6, 2); path({ q + 11, y - 4, q + 12, y - 9, q + b - 5, y - 8, q + b - 3, y - 4 }) end
    end
    solid(q, g - 36, 2, 36); solid(q + b - 2, g - 36, 2, 36)
  end
end
function DRAW.shop(x, w, t, g, s)
  local b = min(w - 6, 40)
  person(x + b - 8, g - 10); frame(x + 8, g - 24, 10, 3); path({ x + 13, g - 21, x + 13, g - 17 })
  solid(x + 3, g - 17, b, 2); rows(x + 4, g - 14, b - 2, 14, 5); frame(x + 4, g - 15, b - 2, 15)
  for k = 0, 1 do
    local y = t + 13 + k * 12
    for q = 0, fl((w - 8) / 8) - 1 do local h = 4 + (q * 3 + k + s) % 4; if (q + k) % 3 == 0 then solid(x + 4 + q * 8, y - h, 5, h) else frame(x + 4 + q * 8, y - h, 5, h) end end
    path({ x + 2, y, x + w - 3, y, x + w - 3, y + 1, x + 2, y + 1 })
  end
end
function DRAW.plant(x, w, t, g, s)
  local c = x + 16
  ring(c, g - 22, 10); ring(c, g - 22, 4); for k = 0, 3 do local a = k * math.pi / 4; path({ c - 10 * math.cos(a), g - 22 - 10 * math.sin(a), c + 10 * math.cos(a), g - 22 + 10 * math.sin(a) }) end
  path({ c - 4, g - 32, x + w - 14, t + 9, x + w - 12, t + 13, c + 8, g - 14 }); ring(x + w - 12, t + 10, 4)
  frame(x + 4, g - 12, 24, 12); shade(x + 5, g - 11, 22, 10, 3)
  if w > 42 then person(x + w - 12, g) end
  if w > 60 then frame(x + w - 32, g - 8, 9, 8); frame(x + w - 30, g - 15, 8, 7) end
end
function DRAW.bath(x, w, t, g, s)
  -- a stove with hot stones and steam, two benches of steps, a tub with a bundle of twigs
  path({ x + 9, g - 25, x + 9, t }); path({ x + 11, g - 25, x + 11, t })
  for k = 0, 2 do ball(x + 6 + k * 4, g - 24 - k % 2 * 2, 2) end
  solid(x + 5, g - 11, 9, 6); frame(x + 2, g - 21, 16, 21)
  for k = 0, 2 do local q = x + 22 + k * 7; path({ q, g - 32, q + 3, g - 36, q, g - 40, q + 3, g - 44, q, g - 48 }) end
  local b = min(w - 24, 44)
  local q = x + w - b
  person(q + b - 12, g - 23, true)
  solid(q + fl(b / 2), g - 23, b - fl(b / 2), 3); solid(q, g - 11, b, 3)
  path({ q + b - 2, g - 20, q + b - 2, g }); path({ q + fl(b / 2) + 1, g - 20, q + fl(b / 2) + 1, g - 11 }); path({ q + 2, g - 8, q + 2, g })
  if w > 52 then frame(q + 5, g - 18, 9, 7); path({ q + 5, g - 15, q + 14, g - 15 }); path({ q + 9, g - 18, q + 6, g - 25, q + 9, g - 18, q + 9, g - 27, q + 9, g - 18, q + 13, g - 25 }) end
end
function DRAW.garage(x, w, t, g, s)
  -- the car itself, or the place where it will stand
  local b = min(w - 4, 66)
  local a = x + 2
  ball(a + fl(b * 0.22), g - 5, 5); ball(a + fl(b * 0.78), g - 5, 5)
  path({ a + b * 0.34, g - 17, a + b * 0.4, g - 25, a + b * 0.68, g - 25, a + b * 0.76, g - 17 }); path({ a + b * 0.54, g - 25, a + b * 0.54, g - 8 })
  solid(a + b - 3, g - 14, 3, 3); path({ a + b * 0.46, g - 13, a + b * 0.5, g - 13 })
  path({ a, g - 7, a, g - 15, a + 4, g - 17, a + b * 0.3, g - 18, a + b * 0.38, g - 27, a + b * 0.7, g - 27, a + b * 0.8, g - 18, a + b, g - 16, a + b, g - 7, a, g - 7 })
  mark({ a, g - 7, a, g - 16, a + b * 0.3, g - 18, a + b * 0.38, g - 27, a + b * 0.7, g - 27, a + b * 0.8, g - 18, a + b, g - 16, a + b, g - 7 })
  -- spare wheels and a shelf with cans
  ring(x + 8, t + 11, 6); ring(x + 8, t + 11, 3)
  local y = t + 16
  for k = 0, 2 do frame(x + w - 9 - k * 8, y - 8, 6, 8) end
  path({ x + w - 28, y, x + w - 2, y, x + w - 2, y + 1, x + w - 28, y + 1 })
end
function DRAW.hall(x, w, t, g, s) -- a front door, a coat stand, a mirror
  frame(x + 2, g - 46, 20, 46); frame(x + 6, g - 40, 12, 14); frame(x + 6, g - 20, 12, 14); ball(x + 19, g - 22, 1)
  if w > 44 then
    path({ x + w - 12, g, x + w - 12, g - 44, x + w - 18, g - 48, x + w - 12, g - 40, x + w - 6, g - 48 }); path({ x + w - 17, g, x + w - 7, g })
    shade(x + w - 22, g - 40, 8, 22, 2); path({ x + w - 22, g - 40, x + w - 18, g - 46, x + w - 14, g - 40, x + w - 14, g - 18, x + w - 22, g - 18, x + w - 22, g - 40 })
  end
  if w > 62 then frame(x + 28, g - 44, 11, 22); path({ x + 30, g - 30, x + 37, g - 40 }) end
end
function DRAW.empty(x, w, t, g, s)
  path({ x + w - 14, g, x + w - 9, g - 34, x + w - 8, g - 34, x + w - 3, g, x + w - 8, g - 34, x + w - 6, g - 14, x + w - 12, g - 14, x + w - 10, g - 24, x + w - 7, g - 24, x + w - 5, g - 6, x + w - 13, g - 6 })
  frame(x + 8, g - 8, 9, 8); path({ x + 8, g - 8, x + 12, g - 14, x + 17, g - 8 })
  path({ x, t + 8, x + 8, t, x, t + 4, x + 4, t, x, t + 12, x + 12, t })
end

-- ---------------------------------------------------------------- the house
local BASE, TOP = 404, 88
local cache
local function layout(h)
  local r = Home.rooms(h)
  local wide = 0
  for _, f in ipairs(r) do wide = max(wide, #f) end
  local yard = V.Market.hasYard(h)
  local cw = min(90, fl(330 / wide))
  local rh = min(76, fl((BASE - TOP - (yard and 62 or 52)) / #r))
  local x0 = 240 - fl(wide * cw / 2)
  return r, wide, cw, rh, x0, yard
end
local function roof(x, w, y, h, seed, cond)
  local rise = 34
  local a, b = x - 9, x + w + 9
  local ins = min(fl(w / 2) - 4, 34)
  if cond >= 3 and V.Home.lit then local p = {}; for q = 0, 3 do local cx, cy, r = x + w - 18 + q * 8, y - rise - 14 - q * 5, 2 + q; for k = 0, 5 do p[#p + 1] = cx - r * math.cos(k * 1.05); p[#p + 1] = cy - r * math.sin(k * 1.05) end end; path(p) end
  frame(x + w - 27, y - rise - 10, 12, 4); shade(x + w - 21, y - rise - 6, 5, 22, 2); frame(x + w - 25, y - rise - 6, 8, 24)
  ring(x + fl(w / 2), y - 15, 6); path({ x + fl(w / 2) - 6, y - 15, x + fl(w / 2) + 6, y - 15, x + fl(w / 2), y - 15, x + fl(w / 2), y - 21, x + fl(w / 2), y - 9 }); mark({ x + fl(w / 2) - 7, y - 22, x + fl(w / 2) + 7, y - 22, x + fl(w / 2) + 7, y - 8, x + fl(w / 2) - 7, y - 8 })
  -- tiles: rows of scales
  for k = 0, 4 do
    local yy = y - 3 - k * 7
    local l, rr = a + ins * (y - yy) / rise, b - ins * (y - yy) / rise
    local p, q = { l, yy }, l + (k % 2) * 5
    while q < rr - 4 do p[#p + 1] = q; p[#p + 1] = yy; p[#p + 1] = q; p[#p + 1] = yy - 4; p[#p + 1] = q; p[#p + 1] = yy; q = q + 9 end
    p[#p + 1] = rr; p[#p + 1] = yy
    path(p)
  end
  solid(a - 2, y - 2, b - a + 5, 3)
  path({ a, y, a + ins, y - rise, b - ins, y - rise, b, y }); path({ a + ins, y - rise - 1, b - ins, y - rise - 1 })
  mark({ a, y, a + ins, y - rise, b - ins, y - rise, b, y })
end
-- front(...) draws what stands before everything, back(...) what lies over one room behind its furniture
local function build(h, cid, front, back)
  local r, wide, cw, rh, x0, yard = layout(h)
  local up = h.up or {}
  local modern = V.modernTown(cid) and V.year >= 1950
  Iso.begin(0, 84, 479, 424, 1, 0, 0, BASE)
  Iso.at(0, 0)
  local seed = fl((h.rentRate or 7) * 13 + (h.tp or 0) * 7)
  if front then front(r, cw, rh, x0) end
  for f = #r, 1, -1 do
    local y1 = BASE - (f - 1) * rh
    local y0 = y1 - rh
    for c, k in ipairs(r[f]) do
      local x = x0 + (c - 1) * cw
      local s = seed + f * 5 + c * 3
      if up.power then if k ~= 'nursery' and k ~= 'shop' and k ~= 'books' then lamp(x + fl(cw / 2) + (k == 'living' and 24 or k == 'office' and 22 or 0), y0 + 4, 3) end end
      if h.cond < 5 then local q = x + 8 + s * 7 % (cw - 24); path({ q, y0 + 4, q + 5, y0 + 12, q + 1, y0 + 18, q + 7, y0 + 27, q + 4, y0 + 34 }); path({ q + 5, y0 + 12, q + 11, y0 + 15 }) end
      DRAW[k](x + 5, cw - 9, y0 + 4, y1 - 5, s, modern)
      if up.stove and k ~= 'kitchen' and k ~= 'plant' and V.modernTown(cid) and cw > 70 then shade(x + cw - 17, y1 - 14, 11, 8, 2); path({ x + cw - 17, y1 - 14, x + cw - 6, y1 - 14, x + cw - 6, y1 - 6, x + cw - 17, y1 - 6, x + cw - 17, y1 - 14 }) end
      -- wallpaper low on the wall, floor boards
      local p = {}
      for q = 0, fl((cw - 8) / 7) do local a = x + 4 + q * 7; for _, v in ipairs({ a, y1 - 4, a + 3, y1 - 1, a + 3, y1 - 4 }) do p[#p + 1] = v end end
      path(p)
      if back then back(x, y0, cw, rh, f, c) end
      -- walls: thick outside, thinner between rooms
      solid(x - (c == 1 and 2 or 1), y0, c == 1 and 5 or 3, rh)
      if c == #r[f] then solid(x + cw - 2, y0, 5, rh) end
      solid(x - 2, y1 - 1, cw + 5, 3)
      if f == #r or c > #r[f + 1] then solid(x - 2, y0 - 1, cw + 5, 4) end
      mark({ x, y0, x + cw, y0, x + cw, y1, x, y1 })
    end
    -- a terrace over the rooms that have nothing above
    local over = r[f + 1] and #r[f + 1] or 0
    if f < #r and #r[f] > over then
      local a, b = x0 + over * cw + 4, x0 + #r[f] * cw
      local p = {}
      for q = 0, fl((b - a) / 8) do local v = a + q * 8; for _, w in ipairs({ v, y0 - 2, v, y0 - 13, min(b, v + 8), y0 - 13, v, y0 - 13, v, y0 - 11, min(b, v + 8), y0 - 11, v, y0 - 11, v, y0 - 2 }) do p[#p + 1] = w end end
      path(p)
    end
  end
  local topY = BASE - #r * rh
  if yard then
    Home.lit = true
    roof(x0, #r[#r] * cw, topY, 0, seed, h.cond)
    if up.garden then for k = 0, 11 do local x = 70 + k * 31; path({ x, BASE + 14, x, BASE + 9, x - 4, BASE + 6, x, BASE + 9, x + 4, BASE + 6, x, BASE + 9, x, BASE + 5 }) end; path({ 60, BASE + 15, 420, BASE + 15 }) end
    if up.garden then tree(60, 0, 46) ; tree(24, 0, 58) else tree(30, 0, 60); tree(54, 0, 40, true) end
    tree(452, 0, 64, true); tree(430, 0, 44, true)
    if up.power then path({ 400, BASE, 400, BASE - 150, 402, BASE - 150, 402, BASE, 402, BASE - 142, 390, BASE - 142, 413, BASE - 142 }); path({ 413, BASE - 142, 440, BASE - 132, 479, BASE - 136 }) end
    -- clouds and birds
    path({ 30, 128, 36, 120, 46, 121, 52, 114, 64, 116, 70, 122, 80, 122, 84, 128, 30, 128 }); path({ 396, 108, 401, 104, 406, 108, 411, 104, 416, 108 }); path({ 424, 118, 428, 115, 432, 118, 436, 115, 440, 118 })
  else -- a flat: the rest of the block around it
    local y = BASE - rh
    for fy = 0, 4 do
      local g = BASE - fy * rh
      for k = 0, 9 do
        local x = 8 + k * 47
        if g - rh > 60 then
          if (k * 3 + fy + seed) % 4 == 0 then shade(x + 12, g - rh + 14, 24, rh - 34, 3) end
          path({ x + 24, g - 20, x + 24, g - rh + 14, x + 24, g - rh + 26, x + 12, g - rh + 26, x + 36, g - rh + 26 }); path({ x + 12, g - rh + 14, x + 36, g - rh + 14, x + 36, g - 20, x + 12, g - 20, x + 12, g - rh + 14 }); path({ x + 9, g - 19, x + 39, g - 19 })
        end
      end
      path({ 2, g, 477, g }); path({ 2, g - 3, 477, g - 3 })
    end
    path({ 2, BASE, 2, 84 }); path({ 477, BASE, 477, 84 })
  end
  -- the ground
  path({ 0, BASE + 1, 479, BASE + 1 }); path({ 0, BASE + 2, 479, BASE + 2 })
  Iso.hatch(0, BASE + 4, 479, BASE + 4, 470, BASE + 18, -9, BASE + 18, 9)
  return Iso.tidy(16)
end
local function key(h, cid)
  local t = { cid, h.cond, V.year, h.tp or 0, h.tenant and 1 or 0 }
  for _, f in ipairs(Home.rooms(h)) do t[#t + 1] = table.concat(f, ',') end
  for _, u in ipairs(Home.UP) do t[#t + 1] = h.up and h.up[u[1]] and '1' or '0' end
  return table.concat(t, ';')
end

-- A small front view for lists: as many windows as rooms
function House.facade(x, y, shape, yard)
  local oy = V.oy
  y = y + oy; V.oy = 0
  local wide = 0
  for _, n in ipairs(shape) do wide = max(wide, n) end
  local cw, ch = min(20, fl(80 / wide)), min(18, fl(46 / #shape))
  if not yard then -- part of a block
    V.box(x + 8, y - 62, 68, 62); for r = 0, 3 do for c = 0, 3 do if not (r == 1 and c < #shape + wide - 1) then V.box(x + 15 + c * 15, y - 56 + r * 15, 8, 9) else V.ink(x + 15 + c * 15, y - 56 + r * 15, 8, 9) end end end
    V.oy = oy; return
  end
  local x0 = x + 42 - fl(wide * cw / 2)
  for f, n in ipairs(shape) do
    V.box(x0, y - f * ch, n * cw, ch + 1)
    for c = 1, n do if f == 1 and c == 1 then V.ink(x0 + fl(cw / 2) - 3, y - ch + 5, 6, ch - 5) else V.ink(x0 + (c - 1) * cw + fl(cw / 2) - 3, y - f * ch + 5, 6, max(4, ch - 10)) end end
    local over = shape[f + 1] or 0
    if n > over then
      local a, b, yy = x0 + over * cw - 3, x0 + n * cw + 3, y - f * ch
      local p, flip = {}, false
      for k = 0, over == 0 and 12 or 2 do local l, r = a + k, b - k; if l > r then break end; if flip then l, r = r, l end; flip = not flip; p[#p + 1] = l; p[#p + 1] = yy - k; p[#p + 1] = r; p[#p + 1] = yy - k end
      if V.g.polyline then V.g:polyline(p) end
    end
  end
  V.line(x, y, x + 84, y)
  V.oy = oy
end

-- ---------------------------------------------------------------- the screen
local function plus(x, y, fn)
  V.cut(x, y, 36, 36); V.box(x, y, 36, 36); V.box(x + 1, y + 1, 34, 34); V.ink(x + 9, y + 16, 18, 4); V.ink(x + 16, y + 9, 4, 18)
  V.hit(x, y, 36, 36, fn, '+')
end
function House.screen(h, cid)
  local r, wide, cw, rh, x0, yard = layout(h)
  local p, t = V.person, W.Cities()[cid]
  if House.h ~= h then House.h, House.f, House.c, House.up, House.pick, House.add = h, 1, 1, nil, false, nil end
  House.f = clamp(House.f, 1, #r); House.c = clamp(House.c, 1, #r[House.f])
  V.header(V.Market.homeName(h), W.title(t) .. L(' · состояние ',' · condition ') .. h.cond .. L('/10 · комнат ','/10 · rooms ') .. Home.total(h) .. (yard and L(' из 12',' of 12') or ''))
  local k = key(h, cid)
  if not cache or cache.k ~= k then cache = { k = k, out = build(h, cid) } end
  local oy = V.oy
  V.oy = 0
  Iso.show(cache.out)
  for f, row in ipairs(r) do for c in ipairs(row) do
    local x, y = x0 + (c - 1) * cw, BASE - f * rh
    if not House.up and not House.add and f == House.f and c == House.c then for q = 3, 5 do V.box(x + q, y + q, cw - 2 * q, rh - 2 * q) end end
    V.hit(x, y, cw, rh, function() House.f, House.c, House.up, House.add, House.pick = f, c, nil, nil, false end, 'room ' .. f .. ':' .. c)
  end end
  if yard then for f = 1, #r + 1 do if Home.canAdd(h, f) then
    local n = r[f] and #r[f] or 0
    local x, y = x0 + n * cw + (f == 1 and 8 or fl(cw / 2) - 18), BASE - f * rh + fl(rh / 2) - 18
    if f == #r + 1 then x, y = x0 - 46 > 4 and x0 - 46 or 6, max(88, BASE - #r * rh - 38) elseif f == 1 then x = min(438, x) end
    plus(x, y, function() House.add, House.up, House.pick = f, nil, false end)
  end end end
  V.oy = oy
  if House.pick then -- what the room will be
    local j = 0
    for _, d in ipairs(Home.ROOMS) do if yard or not d[7] then
      j = j + 1
      local x, y = 8 + (j - 1) % 2 * 234, 412 + fl((j - 1) / 2) * 39
      V.btn(x, y, 230, 37, T(d[2]) .. ' · $' .. d[3], function() if Home.setRoom(h, House.f, House.c, d[1]) then House.pick = false end end)
    end end
    V.bottom(V.go('estate')); return
  end
  -- comforts for the whole house
  local n = 0
  for _, u in ipairs(Home.UP) do
    if yard or u[1] ~= 'garden' then
      local x, y = 8 + n % 4 * 117, 412 + fl(n / 4) * 40
      local has = h.up and h.up[u[1]]
      local name = ({ stove = L('Тепло','Heat'), garden = L('Сад','Garden'), furn = L('Мебель','Furniture'), power = L('Свет','Light'), pipes = L('Вода','Water') })[u[1]]
      V.box(x, y, 113, 37); if House.up == u[1] then V.box(x + 1, y + 1, 111, 35); V.box(x + 2, y + 2, 109, 33) end
      V.text(x + 4, y + 8, name .. (has and ' ●' or ' $' .. u[3]), 105, 17, true)
      V.hit(x, y, 113, 37, function() House.up, House.add = u[1], nil end, name)
      n = n + 1
    end
  end
  local y = n > 4 and 498 or 460
  if House.add and Home.canAdd(h, House.add) then
    local c = Home.addCost(cid, House.add)
    V.bold(16, y, House.add == #r + 1 and L('Новый этаж','A new floor') or House.add == 1 and L('Пристройка сбоку','An extension at the side') or L('Комната на этаже ','A room on floor ') .. House.add, 448, 21)
    V.wrap(L('Дом станет на одну комнату больше, до 12. Что в ней будет, решите потом.', 'The house grows by a room, up to 12. You decide later what it will be.'), y + 27, 444, 21, 2)
    V.btn(8, y + 76, 464, 56, L('Построить комнату · ','Build the room · ') .. V.dollars(c), function()
      local f = House.add
      if Home.addRoom(h, cid, f) then House.f, House.c, House.add = f, #h.r[f], nil end
    end)
  elseif House.up then
    local u
    for _, e in ipairs(Home.UP) do if e[1] == House.up then u = e end end
    V.bold(16, y, Home.upName(u, cid), 448, 21)
    V.wrap(V.upper(T(u[4])) .. (u[5] and V.year < u[5] and L('. Появится в ', '. Available from ') .. u[5] .. L(' году', '') or '') .. '.', y + 27, 444, 21, 2)
    if h.up and h.up[u[1]] then V.text(16, y + 90, L('Уже есть.', 'Already there.'), 448, 19) else V.btn(8, y + 76, 464, 56, L('Провести · $','Install · $') .. u[3], function() Home.buildKey(u[1]) end) end
  else
    local kind = r[House.f][House.c]
    local d
    for _, e in ipairs(Home.ROOMS) do if e[1] == kind then d = e end end
    V.bold(16, y, Home.roomName(kind) .. (#r > 1 and L(' · этаж ',' · floor ') .. House.f or ''), 448, 21)
    V.wrap(d and V.upper(T(d[4])) .. '.' or L('Голые стены и ведро с краской. Решите, что здесь будет.', 'Bare walls and a bucket of paint. Decide what it will be.'), y + 27, 444, 21, 2)
    local evening = kind == 'work' and not h.tenant and h == Items.ownedHome[cid]
    V.btn(8, y + 76, evening and 228 or 464, 56, d and L('Сменить назначение','Change purpose') or L('Что здесь будет?','What will it be?'), function() House.pick = true end)
    if evening then V.btn(244, y + 76, 228, 56, L('Вечер за работой · 3 ч','An evening · 3 h'), Home.evening) end
    local inc = Home.roomIncome(h, t)
    V.text(16, y + 142, inc > 0 and L('Комнаты под сдачей приносят $','Rooms let bring in $') .. inc .. L(' в неделю.',' a week.') or yard and L('Знак + на рисунке: пристроить комнату.','The + sign on the picture adds a room.') or L('Квартиру расширить нельзя: за стеной соседи.','A flat cannot grow: there are neighbours.'), 448, 17)
  end
  V.bottom(V.go('estate'))
end
House.pen = { frame = frame, solid = solid, shade = shade, rows = rows, ball = ball, ring = ring, person = person, window = window, plus = plus, DRAW = DRAW }
House.layout, House.build, House.BASE = layout, build, BASE
function House.forget() cache = nil end
App.reg('house', { reset = function() cache = nil; House.h = nil end })
