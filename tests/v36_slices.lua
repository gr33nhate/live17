-- tests/v36_slices.lua: the reader closes an app that works too long without a break. Counts VM instructions between two breaks
_G.__TEST = true
local disk, timers, ms = {}, {}, 0
local function f() return { draw = function() end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function() return function() end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end,
  clock = { millis = function() return ms // 1 end }, after = function(_, _, fn) timers[#timers + 1] = fn; return true end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
local resume, worst, where, total = coroutine.resume, 0, "", 0
local function slices(fn, loading)
  worst, where, total = 0, "", 0
  local n, last = 0, ""
  coroutine.resume = function(co, ...)
    n = 0
    debug.sethook(co, function() n = n + 1; ms = ms + 0.4; if n > worst and n % 20 == 0 then last = debug.traceback(co, "", 2):gsub("%s+", " "):sub(1, 420) end end, "", 1000)
    local phase = V.task and V.task.phase
    local a, b = resume(co, ...)
    debug.sethook(co)
    total = total + n
    if n > worst then worst, where = n, "stage " .. tostring(phase) .. " " .. last end
    return a, b
  end
  V.run(fn, loading)
  for _ = 1, 200000 do if #timers == 0 then break end; table.remove(timers, 1)() end
  coroutine.resume = resume
  assert(not V.task and not V.failure, V.failure)
  return worst
end
local LIMIT = tonumber(os.getenv("SLICE") or 450) -- thousands of instructions
for size = 1, 4 do
  V.draft = "74219"; V.pending, V.nn, V.nd, V.start, V.originPick = size, 6, 9, 1955, 1; V.Hero.reroll()
  local a = slices(function() return App.mods.ui_shell.createLife() end, true); local wa = where
  V.Story.pending = false; V.Story.s = nil; V.person.cash = 9000; V.noEvents = true
  -- a town with things to restore: a firm, a pulled-down building, years lived
  local cid = V.World.S(V.hero) or 1; V.Town.own[cid] = { [30] = { k = "lot", c = 9 } }; for c = 1, 9 do V.Works.gone[c] = { ["park:1"] = 5 } end
  V.Politics.acts[cid] = V.Politics.acts[cid] or {}; V.Past.ruin = { cid = cid, k = 1, n = 100, y = 1950 }
  V.screen = "place"; assert(V.Store.saveSlot(2, true))
  local b = slices(function() return V.Store.loadSlot(2) end, true)
  print(("size %d, towns %d: create %d, load %d thousand between breaks (all %d)"):format(size, #V.World.Cities(), a, b, total))
  if os.getenv("TRACE") then print("  create: " .. wa); print("  load: " .. where) end
  V.World.prepare(); local c = slices(function() V.screen = "map"; V.layerKey = nil; V.World.prepare() end, false); print("  map " .. c)
  assert(a <= LIMIT and b <= LIMIT, "too long without a break: " .. (b > a and where or wa))
end
print("[1] breaks OK")
