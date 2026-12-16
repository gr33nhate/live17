-- tests/v37_exit.lua: the exit button saves the life and asks the firmware to close the app, whichever way the call is written
_G.__TEST = true
local disk, left = {}, 0
local function f() return { draw = function() end, measure = function(_, s) return #tostring(s) * 6 end } end
local g = setmetatable({}, { __index = function() return function() end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
local function press() -- the last button that leads out
  on_draw(ctx, g); local hit
  for k = 1, V.hitCount do local h = V.hits[k]; if h[6] == "Выход" or h[6] == "Выйти из игры" or h[6] == "Exit" or h[6] == "Leave the game" then hit = h end end
  assert(hit, "no exit button on " .. V.screen)
  local x, y = hit[1] + 5, hit[2] + 5
  on_input(ctx, { type = "pointer", phase = "down", x = x, y = y }); on_input(ctx, { type = "pointer", phase = "up", x = x, y = y })
end
ctx.quit = function(self) assert(self == ctx, "method call"); left = left + 1 end; press(); assert(left == 1, "start screen")
V.draft = "74219"; V.pending, V.nn, V.nd, V.start, V.originPick = 1, 2, 5, 1932, 1; V.Hero.reroll(); App.mods.ui_shell.createLife()
V.Story.pending = false; V.screen = "menu"; V.person.cash = 777; V.dirty = true
ctx.quit = function(...) assert(select("#", ...) == 0, "plain call"); left = left + 1 end; press(); assert(left == 2, "menu")
ctx.quit = nil; ctx.system = { quit = function() left = left + 1 end }; V.screen = "menu"; press(); assert(left == 3, "system")
ctx.system = nil; V.screen = "menu"; press(); assert(V.err and V.screen == "menu", "a firmware without the call: the player is told what to press")
V.person.cash = 1; V.Store.loadSlot(0); assert(V.person.cash == 777, "the life was not saved")
print("[1] exit OK")
