-- tests/v27_draw.lua: the reader drops everything after ~1024 drawing commands, so no screen may come close
_G.__TEST = true
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local disk, count, bad = {}, 0, nil
local function canvas()
  local function one() count = count + 1 end
  return { clear = function() end, rect = one, line = one, text = one, image = one,
    polyline = function(_, p) one(); if #p > 122 or #p % 2 == 1 then bad = #p end
      for k = 1, #p do if p[k] ~= p[k] or p[k] < -60 or p[k] > 800 then bad = p[k] end end end }
end
local g = canvas()
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  layers = { create = function() local c = canvas(); return { draw = function(_, fn) fn(c) end } end },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local W = V.World
local function cost() count = 0; V.layerKey = nil; on_draw(ctx, g); assert(not V.err, tostring(V.err)); assert(not bad, "bad polyline " .. tostring(bad)); return count end
local LIMIT = 980
local top, where, sum, n = 0, "", 0, 0
for _, size in ipairs({ 1, 2, 3, 4 }) do
  for _, seed in ipairs({ 5, 4242, 77001 }) do
    V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start = size, 2 + seed % 5, 5, 1975; V.Hero.reroll(); App.mods.ui_shell.createLife()
    assert(not V.err, V.err); V.Story.pending = false; V.Story.s = nil
    for _, layers in ipairs({ {}, { [4] = true }, { [6] = true, [7] = true }, { [4] = true, [6] = true, [7] = true } }) do
      for k = 1, 7 do V.on[k] = k ~= 4 and k ~= 6 and k ~= 7 or layers[k] or false end
      V.screen = "world"; local c = cost(); if c > top then top, where = c, "world " .. size .. "/" .. seed end
      for i = 1, V.totalHex, math.max(1, math.floor(V.totalHex / 40)) do
        V.screen = "map"; V.center, V.sel = i, i; c = cost(); sum = sum + c; n = n + 1
        assert(V.screen == "map")
        if c > top then top, where = c, "map " .. size .. "/" .. seed .. " hex " .. i .. " layers " .. (layers[4] and 4 or 0) .. (layers[6] and 6 or 0) end
      end
    end
  end
end
print(string.format("[1] map: worst %d commands (%s), average %d over %d views", top, where, sum // n, n))
assert(top <= LIMIT, "too many commands")
top = 0
for name in pairs(App.screens) do
  for tab = 1, 5 do
    V.screen, V.filter, V.page = name, tab, 1
    local ok, c = pcall(cost); V.err = nil; bad = nil
    if ok and c > top then top, where = c, name end
  end
end
print("[2] other screens: worst " .. top .. " (" .. where .. ")"); assert(top <= LIMIT)
print("=== V2.7 DRAW CHECKS PASSED ===")
