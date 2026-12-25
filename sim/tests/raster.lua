-- The map's picture canvas (66_raster) against a plain point-by-point reference: lines inside the canvas give the
-- same points; lines that leave it stay inside and close to the true line; fills cross the 32-point numbers right;
-- the BMP has the size and layout the reader expects.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/raster.lua
local fake = dofile('sim/tests/fake.lua')({ seed = 9 })
ctx = fake
dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
on_load(fake)
local R = Sim.Raster
local H, Y0 = 60, 100
local function get(c, x, y)
  local v = c.bits[y * 15 + (x >> 5) + 1]
  return (v >> (31 - (x & 31))) & 1 == 1
end
local function count(c) local n = 0; for y = 0, H - 1 do for x = 0, 479 do if get(c, x, y) then n = n + 1 end end end; return n end
-- the reference: the same midpoint rule, one point at a time, from the left (or the top) end
local function ref(x0, y0, x1, y1)
  local pts = {}
  local adx, ady = math.abs(x1 - x0), math.abs(y1 - y0)
  if adx >= ady then
    if x0 > x1 then x0, y0, x1, y1 = x1, y1, x0, y0 end
    local sy, err = y1 > y0 and 1 or -1, 2 * ady - adx
    for _ = 0, adx do pts[#pts + 1] = { x0, y0 }; if err > 0 then y0 = y0 + sy; err = err - 2 * adx end; err = err + 2 * ady; x0 = x0 + 1 end
  else
    if y0 > y1 then x0, y0, x1, y1 = x1, y1, x0, y0 end
    local sx, err = x1 > x0 and 1 or -1, 2 * adx - ady
    for _ = 0, ady do pts[#pts + 1] = { x0, y0 }; if err > 0 then x0 = x0 + sx; err = err - 2 * ady end; err = err + 2 * adx; y0 = y0 + 1 end
  end
  return pts
end
local seed = 5
local function rnd(a, b) seed = (seed * 1103515245 + 12345) % 2147483648; return a + (seed >> 8) % (b - a + 1) end
-- lines inside: exactly the reference points
for t = 1, 400 do
  local c = R.new(H, Y0)
  local x0, y0, x1, y1 = rnd(0, 479), rnd(0, H - 1), rnd(0, 479), rnd(0, H - 1)
  if t % 7 == 0 then y1 = y0 end
  if t % 11 == 0 then x1 = x0 end
  c:polyline({ x0, y0 + Y0, x1, y1 + Y0 })
  local want = ref(x0, y0, x1, y1)
  for _, p in ipairs(want) do assert(get(c, p[1], p[2]), ('missing point %d,%d of %d,%d-%d,%d'):format(p[1], p[2], x0, y0, x1, y1)) end
  assert(count(c) == #want, ('extra points on %d,%d-%d,%d'):format(x0, y0, x1, y1))
end
-- lines that leave the canvas: inside, near the true line, and none lost where it crosses
for _ = 1, 300 do
  local c = R.new(H, Y0)
  local x0, y0, x1, y1 = rnd(-300, 780), rnd(-80, H + 80), rnd(-300, 780), rnd(-80, H + 80)
  c:polyline({ x0, y0 + Y0, x1, y1 + Y0 })
  local len = math.sqrt((x1 - x0) ^ 2 + (y1 - y0) ^ 2)
  for y = 0, H - 1 do for x = 0, 479 do
    if get(c, x, y) then
      local d = len > 0 and math.abs((x1 - x0) * (y0 - y) - (x0 - x) * (y1 - y0)) / len or 0
      assert(d <= 1.5, ('point %d,%d far from %d,%d-%d,%d'):format(x, y, x0, y0, x1, y1))
    end
  end end
end
-- fills across the numbers, black then white inside
local c = R.new(H, Y0)
c:rect(5, Y0 + 2, 100, 10, { fill = true })
for x = 0, 479 do for y = 2, 11 do assert(get(c, x, y) == (x >= 5 and x <= 104), 'black fill ' .. x) end end
c:rect(30, Y0 + 4, 40, 3, { fill = true, color = 0 })
for x = 0, 479 do assert(get(c, x, 5) == (x >= 5 and x <= 104 and not (x >= 30 and x <= 69)), 'white fill ' .. x) end
c:rect(470, Y0 + 20, 30, 5, { fill = true }) -- past the right edge
for x = 460, 479 do assert(get(c, x, 22) == (x >= 470), 'edge fill ' .. x) end
c:rect(100, Y0 + 30, 50, 20)                   -- an outline
assert(get(c, 100, 30) and get(c, 149, 30) and get(c, 100, 49) and get(c, 149, 49) and get(c, 100, 40) and not get(c, 120, 40), 'outline')
c:rect(0, Y0 - 5, 10, 3, { fill = true })      -- wholly above
-- the BMP: header, size, bottom-up rows, bit 1 black
local b = R.bmp(c)
assert(b:sub(1, 2) == 'BM' and #b == 62 + 60 * H, 'bmp size')
assert(string.unpack('<i4', b, 19) == 480 and string.unpack('<i4', b, 23) == H and string.unpack('<I2', b, 29) == 1, 'bmp header')
local row2 = 62 + (H - 1 - 2) * 60          -- screen row 2 is stored third from the bottom
assert(b:byte(row2 + 1) == 0x07 and b:byte(row2 + 14) == 0x80 and b:byte(row2 + 13) == 0xFF, 'bmp row bits')
print('raster: lines, clipping, fills, bmp OK')

-- The heaviest world (six nations, the largest land): every step of the picture, in every town and the overview,
-- stays well inside one call of the reader. 0.36.0 made the picture in one on_draw (up to 2.5 million steps) and the
-- reader closed the app; extend does not help there
do
  local fk, cv = dofile('sim/tests/fake.lua')({ scratch = true, seed = 5, timers = true })
  ctx = fk
  fk.layers = nil -- the way of a reader without layers
  dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
  on_load(fk)
  local S = Sim
  local function turn() for _ = 1, 400 do if fk.turn() <= 0 then break end end end
  S.Create.reroll(); S.Create.p.age = 20; S.Create.size = 3
  S.begin(1905, 1, S.Create.p, nil, '5', 6); turn()
  S.U.home('map'); S.U.prepare(); turn()
  local M, most, frame = S.Map, 0, 0
  local function timed(fn)
    local n = 0; debug.sethook(function() n = n + 1000 end, '', 1000)
    local ok, err = pcall(fn); debug.sethook(); assert(ok, err); return n
  end
  for t = 0, #S.st.towns do
    M.big = t == 0; M.sel = nil; M.center = S.st.towns[math.max(t, 1)].cells[1]
    for _ = 1, 6 do local f = M.next(); if not f then break end; most = math.max(most, timed(f)) end
    assert(not M.next(), 'the picture is not ready after its steps')
    frame = math.max(frame, timed(function() on_draw(fk, cv) end))
    local img = false
    for _, op in ipairs(cv:ops()) do if op[1] == 'I' then img = true end end
    assert(img and not S.err, 'no picture in town ' .. t)
  end
  assert(most <= 1400000, 'a step of the picture worked ' .. most .. ' steps')
  assert(frame <= 400000, 'a frame with a ready picture worked ' .. frame .. ' steps')
  print('raster: the largest world, longest step', most, 'longest frame', frame)
end
