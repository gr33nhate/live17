-- The plan of a district (0.40.0): drawn on a layer from the back to the front it is the same picture as the pen lines
-- worked out in Lua; no call works long; the way from the map waits for nothing; hosts whose layers refuse.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/town.lua
local pkg = (os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'
local function start(opt)
  opt.seed, opt.timers = 9, true
  local c, g = dofile('sim/tests/fake.lua')(opt)
  if opt.prepare then opt.prepare(c) end
  dofile(pkg); on_load(c)
  local S = Sim
  S.Create.reroll(); S.Create.size = 3; S.begin(1928, 2, S.Create.p, nil, '23', 3)
  for _ = 1, 400 do if c.turn() == 0 then break end end
  S.Story.tick = function() end; if S.Scene then S.Scene.tick = function() end end
  return c, g, S
end
-- the longest of the calls made by fn, in thousands of steps; the work inside coroutines counts too
local n = 0
local function count() n = n + 100 end
local function steps(fn, ...)
  n = 0
  local make = coroutine.create
  coroutine.create = function(f) local co = make(f); debug.sethook(co, count, '', 100); return co end
  debug.sethook(count, '', 100)
  local r = table.pack(pcall(fn, ...)); debug.sethook(); coroutine.create = make; assert(r[1], r[2])
  return n // 1000, r[2]
end
local function blank(c) -- the drawing itself is the reader's work: not counted
  local made, none = c.layers.create, function() end
  c.layers.create = function(o, w, h)
    local l = made(o, w, h)
    if l then l.draw = function(_, f) f({ rect = none, polyline = none, polygon = none, image = none }) end end
    return l
  end
end

-- the points: on the layer against the pen lines
do
  local c, _, S = start({ pixels = true })
  local A, most, ink = S.TownArt, 0, 1e9
  local pens = c.layers:create(1, 1); if pens then pens:release() end
  local seen = {}
  for _, at in ipairs{ { 3, 2 }, { 1, 1 }, { 6, 1 }, { 13, 1 } } do
    local t = S.st.towns[at[1]]
    local r = A.ready(t, at[2]); assert(r.img, 'not on a layer')
    local bits = {}; for y = 0, 396 do bits[y] = {}; for x = 0, 479 do bits[y][x] = r.img.bits[y][x] end end
    seen[#seen + 1] = { t, at[2], r, bits }
  end
  -- the stamps of the map lie lower on the same layer: the plan must not touch them
  S.U.home('map'); S.U.prepare(); for _ = 1, 40 do if c.turn() == 0 then break end end
  local img, under = S.Map.board(), {}
  for y = 397, img.height - 1 do under[y] = {}; for x = 0, 479 do under[y][x] = img.bits[y][x] or 0 end end
  A.ready(S.st.towns[3], 1)
  for y = 397, img.height - 1 do for x = 0, 479 do assert(under[y][x] == (img.bits[y][x] or 0), 'the plan runs over the stamps at ' .. x .. ',' .. y) end end
  S.Map.drop(); S.Map.plain = true
  local l = c.layers:create(480, 527)
  for _, q in ipairs(seen) do
    A.cache = nil
    local p = A.ready(q[1], q[2]); assert(p.out, 'pen lines were asked for')
    l:draw(function(k) k:rect(0, 0, 480, 527, { fill = true, color = 0 }) end)
    for _, s in ipairs(p.out) do local pts = S.Iso.unpack(s); if #pts >= 4 then l:draw(function(k) k:polyline(pts) end) end end
    local d, b = 0, 0
    for y = 0, 396 do for x = 0, 479 do
      local was, now = l.bits[y + 130][x] == 1, q[4][y][x]
      assert(now, 'an empty point ' .. x .. ',' .. y)
      if was then b = b + 1 end; if was ~= (now == 1) then d = d + 1 end
    end end
    for k = 1, 36 do assert(p.tall[k] == q[3].tall[k], 'another height') end
    most, ink = math.max(most, d * 100 // b), math.min(ink, b)
  end
  assert(ink > 5000 and most <= 9, 'not the same picture: ' .. most .. '% of the points differ')
  print('town: on the layer and as pen lines ' .. most .. '% of the black points differ at most')
end

-- the work of a call, and the quiet preparation behind the map
do
  local c, g, S = start({ prepare = blank })
  local A, U, most = S.TownArt, S.U, 0
  for _, t in ipairs(S.st.towns) do for d = 1, #t.cells do A.cache = nil; for k = 1, 9 do most = math.max(most, (steps(A.step, t, d))); if not A.stale(t, d) then break end; assert(k < 9, 'the plan never ends') end end end
  A.cache = nil
  U.home('map'); U.prepare(); on_draw(c, g)
  local spare = 0
  for _ = 1, 80 do local s, left = steps(c.turn); spare = math.max(spare, s); if left == 0 then break end end
  assert(not A.stale(S.Hero.town(), 1), 'the town is not ready behind the map')
  local open = steps(function() U.home('place'); U.prepare() end); on_draw(c, g)
  assert(open <= 60 and not U.busy and not S.err, S.err or 'the way into the town waits: ' .. open)
  U.home('hero'); on_draw(c, g); U.home('place'); assert(steps(U.prepare) <= 60, 'the plan is lost on another screen')
  local frame = steps(on_draw, c, g)
  print('town: thousands of steps: a district ' .. most .. ', behind the map ' .. spare .. ', the way in ' .. open .. ', a frame ' .. frame)
  assert(most <= 800 and spare <= 800 and frame <= 300, 'too much work in one call')
end

-- without layers: pen lines, in steps; and layers that refuse
local function slow(name, prepare, images)
  local c, g, S = start({ prepare = prepare })
  local A, U = S.TownArt, S.U
  local most, calls = 0, 0
  most = steps(function() U.home('place'); U.prepare(); U.redraw() end); on_draw(c, g)
  for _ = 1, 200 do if not U.busy then break end; local s = steps(c.turn); most = math.max(most, s); calls = calls + 1 end
  on_draw(c, g)
  assert(not U.busy and not S.err and A.cache.out and #A.cache.out > 100, S.err or name .. ': no plan')
  assert(most <= 1000, name .. ': a call works ' .. most)
  -- another screen in the middle of the work, then back
  A.cache = nil; for k in pairs(c.files) do if k:find('^art') then c.files[k] = nil end end
  U.home('place'); U.prepare(); c.turn(); A.forget(); U.busy, U.busyGo = nil, nil; U.home('hero'); on_draw(c, g); U.home('place'); U.prepare()
  for _ = 1, 200 do if not U.busy then break end; c.turn() end
  on_draw(c, g); assert(not S.err and A.cache and A.cache.out, S.err or name .. ': no plan the second time')
  print('town: ' .. name .. ': ' .. calls .. ' calls, the longest ' .. most .. ' thousand steps')
end
slow('no layers', function(c) c.layers = nil end)
slow('layers refuse', function(c) local make = c.layers.create; c.layers.create = function(...) local l = make(...); if l then l.draw = function() return nil, 'limit_exceeded' end end return l end end)
print('town OK')
