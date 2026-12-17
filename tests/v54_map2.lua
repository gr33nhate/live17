-- tests/v54_map2.lua: the map in two frames. The first draws the screen, the edges and the roads; the second, a moment later,
-- engraves the middle over it without clearing. Each frame stays under the reader's limit of commands and of work without a break
_G.__TEST = true
local cmds, timers, work = 0, {}, 0
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local cleared
local G = setmetatable({}, { __index = function(_, k) return function(_, x)
  cmds = cmds + 1
  if k == "clear" then cleared = true end
  if k == "polyline" then assert(type(x) == "table" and #x % 2 == 0 and #x >= 4 and #x <= 122, "bad line") end
end end })
local disk = {}
local NOLAYER = os.getenv("NOLAYER")
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end,
  after = function(_, _, fn) timers[#timers + 1] = fn; return true end,
  layers = not NOLAYER and { create = function() return { draw = function(_, fn) local n = 0; local c = setmetatable({}, { __index = function() return function() n = n + 1 end end }); fn(c); assert(n <= 1000, "layer gets " .. n) end } end } or nil }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
local function run() for _ = 1, 100000 do if not V.task then break end; local f = table.remove(timers, 1); if not f then V.step(true) else f() end end end
local function tap(fn) V.run(function() V.act(fn); V.ready(true); return true end, false); run() end
local function frame()
  local n = 0
  cmds, cleared = 0, false
  debug.sethook(function() n = n + 1 end, "", 1000); on_draw(ctx, G); debug.sethook()
  return cmds, n
end
local seen2, worst1, worst2, slow = 0, 0, 0, 0
for seed = 1, 6 do
  V.draft = tostring(seed * 31); V.pending, V.nn, V.nd, V.start, V.originPick = seed % 4 + 1, 2, 7, 1900 + seed * 15, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); run(); V.Story.s, V.Story.pending = nil, false; V.noEvents = true; V.Scene.q = {}
  for _, d in ipairs({ 0, 1, 40, 81 }) do
    tap(function() V.sel = math.min(V.totalHex, V.hero + d); V.center = V.sel; V.layerKey = nil; V.screen = "map" end)
    timers = {}
    local a, n1 = frame()
    assert(cleared, "the first frame clears the page")
    worst1 = math.max(worst1, a); slow = math.max(slow, n1)
    timers = {}
    if V.mapMore then
      -- a touch on the map cancels the second frame; the new picture asks for its own
      on_input(ctx, { type = "pointer", phase = "down", x = 240, y = 330 })
      assert(not V.mapMore and not V.mapGo, "a touch keeps the second frame")
      on_input(ctx, { type = "pointer", phase = "up", x = 240, y = 330, down_x = 240, down_y = 330 }); run()
      assert(V.screen == "map", V.screen); timers = {}; frame()
      for _, f in ipairs(timers) do f() end; timers = {}
      assert(V.mapGo, "the second frame is not asked for")
      local b, n2 = frame()
      if NOLAYER then assert(not cleared, "the second frame clears the first") else assert(cleared, "with a layer the second frame is a whole page") end
      if not NOLAYER then timers = {}; frame(); assert(not V.mapMore, "a later redraw asks for a second frame again") end
      assert(V.screen == "map")
      worst2 = math.max(worst2, b); slow = math.max(slow, n2); seen2 = seen2 + 1
      assert(not V.mapMore and not V.mapGo)
    end
  end
end
print(("first frame up to %d commands, second up to %d, %d maps had a second frame, drawing up to %d thousand"):format(worst1, worst2, seen2, slow))
assert(worst1 <= 980 and worst2 <= 980, "a frame over the reader's limit")
assert(seen2 >= 6, "the second frame is hardly ever used")
assert(slow <= 260, "a frame takes too long to draw: " .. slow)
-- the overview and a journey stay in one frame
tap(function() V.screen = "world"; V.layerKey = nil end); frame(); assert(not V.mapMore, "the world map asked for a second frame")
print("v54: map in two frames OK" .. (NOLAYER and " (no layers)" or ""))
