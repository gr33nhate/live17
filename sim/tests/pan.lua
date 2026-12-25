-- The map on layers (0.39.0): a swipe never shows an empty strip, however many come in a row; what is drawn in pieces
-- is the same as drawn at once; no call works too long; the map of the world opens at once; hosts without layers.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/pan.lua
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
  local function rest() for _ = 1, 80 do if c.turn() == 0 then return end end error('the quiet work never ends') end
  local function swipe(u, v)
    on_input(c, { type = 'pointer', phase = 'down', x = 240, y = 330 })
    on_input(c, { type = 'pointer', phase = 'up', x = 240 + u, y = 330 + v })
  end
  local function images() local n = 0; for _, o in ipairs(g:ops()) do if o[1] == 'I' then n = n + o[4] * o[5] end end return n end
  return c, g, S, rest, swipe, images
end
local function steps(fn, ...)
  local n = 0
  local function count() n = n + 100 end
  local make = coroutine.create
  coroutine.create = function(f) local co = make(f); debug.sethook(co, count, '', 100); return co end -- a hook is for one coroutine
  debug.sethook(count, '', 100)
  local r = table.pack(pcall(fn, ...)); debug.sethook(); coroutine.create = make; assert(r[1], r[2])
  return n // 1000, r[2]
end

-- the points: every frame against the same view drawn anew
do
  local c, g, S, rest, swipe = start({ pixels = true })
  local M = S.Map
  local function screen()
    local px = {}
    for y = 0, 493 do px[y] = {} end
    for _, o in ipairs(g:ops()) do if o[1] == 'I' then
      for y = 0, o[5] - 1 do local r, s = px[o[3] - 82 + y], o[6].bits[o[8] + y]; for x = 0, o[4] - 1 do r[o[2] + x] = s[o[7] + x] or 2 end end
    end end
    return px
  end
  S.U.home('map'); S.U.prepare(); on_draw(c, g); assert(not S.err and not S.U.busy, S.err or 'the map waits')
  math.randomseed(4)
  local ink, most = 0, 0
  for n = 1, 24 do
    -- four swipes in a row with no time between them, then sometimes a pause
    for _ = 1, 4 do
      swipe(math.random(-230, 230), math.random(-210, 210)); on_draw(c, g)
      assert(not S.err and not S.U.busy, S.err or 'a swipe shows the word')
      local a = g:ops(); local area = 0
      for _, o in ipairs(a) do if o[1] == 'I' then area = area + o[4] * o[5] end end
      assert(area == 480 * 494, 'the map does not cover its place')
    end
    local a = screen()
    M.redo(); S.U.prepare(); on_draw(c, g)
    local b, d = screen(), 0
    for y = 0, 493 do for x = 0, 479 do
      assert(a[y][x] ~= nil and a[y][x] ~= 2, 'an empty point ' .. x .. ',' .. y)
      if a[y][x] == 1 then ink = ink + 1 end
      if a[y][x] ~= b[y][x] then d = d + 1 end
    end end
    most = math.max(most, d)
    if n % 3 == 0 then for _ = 1, 4 do c.turn() end end
  end
  assert(ink > 24 * 3000, 'the map is nearly empty')
  assert(most <= 700, 'pieces do not fit together: ' .. most .. ' points differ')
  print('pan: 96 swipes, no empty point; pieces differ from the whole in ' .. most .. ' points of 237120 at most')
end

-- the work: what a tap waits for, and what goes on behind it
do
  local c, g, S, rest, swipe, images = start({ prepare = function(c)
    local made = c.layers.create
    c.layers.create = function(o, w, h) -- the drawing itself is the reader's work: not counted
      local l = made(o, w, h)
      if l then l.draw = function(_, f) c.painted = c.painted + 1; f({ rect = function() end, polyline = function() end, polygon = function() end, image = function() end }) end end
      return l
    end
  end })
  local M = S.Map
  local open = steps(function() S.U.home('map'); S.U.prepare() end)
  local spare, frame, dragged = 0, steps(on_draw, c, g), 0
  while true do local n, left = steps(c.turn); if left == 0 then break end; spare = math.max(spare, n) end
  assert(not S.err and not S.U.busy, S.err)
  -- the world is ready before it is asked for
  M.big = true
  local world = steps(S.U.prepare); on_draw(c, g); assert(world <= 60 and images() == 480 * 494 and not S.U.busy, 'the map of the world waits: ' .. world)
  M.big = false; S.U.prepare()
  for n = 1, 40 do
    dragged = math.max(dragged, (steps(swipe, n % 9 < 5 and -280 or 280, n % 7 < 3 and 120 or -120))); frame = math.max(frame, (steps(on_draw, c, g)))
    if n % 4 == 0 then for _ = 1, 3 do local s = steps(c.turn); spare = math.max(spare, s) end end
  end
  rest()
  -- the quiet work ends everywhere, at the edges of the world too
  for _, p in ipairs{ { 0, 0 }, { 29, 0 }, { 0, 19 }, { 29, 19 }, { 15, 19 }, { 15, 10 } } do
    M.center = S.W.idx(p[1], p[2]); for _, d in ipairs{ { 1, 1 }, { -1, -1 }, { 0, 0 } } do M.move(d[1], d[2]); S.U.prepare(); on_draw(c, g); rest() end
  end
  -- a short swipe with the land ready costs nothing but the frame
  local painted = c.painted; local free = steps(swipe, 80, 0); assert(c.painted == painted and free <= 60, 'the ready land is drawn again: ' .. free)
  rest()
  -- a tap on a hex, the way back from another screen, a new day: nothing is drawn again
  painted = c.painted; M.sel = S.st.towns[2].cells[1]; S.U.prepare(); on_draw(c, g); S.U.home('hero'); on_draw(c, g); S.U.home('map'); S.U.prepare(); on_draw(c, g); rest()
  assert(c.painted == painted, 'the map was drawn again')
  local jump = 0
  for _, t in ipairs(S.st.towns) do M.center = t.cells[1]; M.redo(); jump = math.max(jump, (steps(S.U.prepare))) end
  M.redo(); M.big = true; world = steps(S.U.prepare)
  print('pan: thousands of steps: first opening ' .. open .. ', a frame ' .. frame .. ', a swipe ' .. dragged .. ', any other place ' .. jump .. ', the world from nothing ' .. world .. ', a quiet step ' .. spare)
  assert(open <= 900 and frame <= 200 and dragged <= 600 and jump <= 750 and world <= 1000 and spare <= 700, 'too much work in one call')
  assert(not S.err, S.err)
end

-- a host with no layers, with one layer, with no memory for the stamps, and a reader older than API 2.13
local function try(name, prepare, layered)
  local c, g, S, rest, swipe, images = start({ prepare = prepare })
  S.U.home('map'); S.U.prepare(); on_draw(c, g); rest(); on_draw(c, g)
  assert(not S.err and images() == 480 * 494 and (c.painted > 0) == layered, S.err or name .. ': no map')
  for _ = 1, 5 do swipe(-200, 90); on_draw(c, g) end; rest(); on_draw(c, g)
  assert(not S.err and images() == 480 * 494, S.err or name .. ': no map after a swipe')
end
local function only(n) return function(c) local make, k = c.layers.create, 0; c.layers.create = function(...) k = k + 1; if k > n then return nil, 'out_of_memory' end return make(...) end end end
try('no layers', only(0), false)
try('one layer', only(1), false)
try('two layers', only(2), false)
try('no stamps', only(3), true)
try('api 2.12', function(c) c.api.minor = 12; c.painted = 0 end, false)
do -- the player's own way out: the old drawing, kept with the life
  local c, g, S, rest, swipe, images = start({})
  local M = S.Map
  S.U.home('map'); S.U.prepare(); rest(); local painted = c.painted
  M.toggle(5); S.U.home('map'); S.U.prepare(); on_draw(c, g); rest(); on_draw(c, g)
  assert(not S.err and c.painted == painted and (c.decoded or 0) >= 1 and images() == 480 * 494, S.err or 'the old way draws nothing')
  assert(S.save() and S.load() and M.plain, 'the choice is lost with a load')
  M.toggle(5); S.U.home('map'); S.U.prepare(); on_draw(c, g); rest(); on_draw(c, g)
  assert(not S.err and not M.plain and images() == 480 * 494 and M.layered(), S.err or 'no way back to layers')
end
-- the frame on show leaves a layer only 30 commands a call: more calls, the same map
do
  local c, g, S, rest, swipe, images = start({ prepare = function(c) c.crowd = 994 end })
  S.U.home('map'); S.U.prepare(); on_draw(c, g); rest(); swipe(-200, 90); on_draw(c, g)
  assert(not S.err and c.painted > 30 and c.refused > 30 and S.Map.layered() and images() == 480 * 494, S.err or 'layers are given up too soon')
end
-- a reader whose layers refuse the drawing: the other way, no error
try('layers refuse', function(c) local make = c.layers.create; c.layers.create = function(...) local l = make(...); if l then l.draw = function() return nil, 'limit_exceeded' end end return l end end, false)
print('pan: no layers, one layer, no stamps, an old reader OK')
