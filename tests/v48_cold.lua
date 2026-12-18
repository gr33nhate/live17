-- Code read from the card: after thousands of taps, new lives and loads no function in use may remember an old value of its module.
-- Run: lua5.4 tests/v48_cold.lua   (after build.py)
local total, kept = 0, 0
for _, lang in ipairs({ 'ru', 'en' }) do for seed = 1, 4 do
  for k in pairs(package.loaded) do if k:match('^[cp]%d+$') then package.loaded[k] = nil end end
  package.path = './Life17/?.lua;' .. package.path:gsub('^%./Life17/%?%.lua;', '')
  App, L17, on_load = nil, nil, nil
  local disk, timers = { ['lang.txt'] = lang }, {}
  local font = { draw = function() end, measure = function(_, s) return #tostring(s) * 8 end }
  local G = setmetatable({}, { __index = function() return function() end end })
  ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
    fonts = { size = function() return font end, bold = function() return font end, small = font }, layers = { create = function() return { draw = function(_, fn) fn(G) end } end },
    gc = { count = function() return collectgarbage('count') end, collect = function() collectgarbage() end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end, package = dofile('tests/pkg.lua')('Life17'),
    clock = { millis = function() return 0 end }, after = function(_, _, fn) timers[#timers + 1] = fn; return true end }
  _G.__TEST = true
  assert(loadfile('Life17/index.lua'))(); on_load(ctx)
  local function wait() while timers[1] do table.remove(timers, 1)() end end
  wait(); local V = App.V
  local born, cold = {}, App.cold
  App.cold = function(id, ups)
    local f = cold(id, ups); total = total + 1
    if App.F[id] == f then born[id] = { f, ups, table.pack(ups()) } end
    return f
  end
  local function check(where)
    for id, f in pairs(App.F) do
      local b = born[id]
      if b and b[1] == f then
        kept = kept + 1
        local now = table.pack(b[2]())
        for i = 1, math.max(now.n, b[3].n) do assert(now[i] == b[3][i], where .. ': function ' .. id .. ' remembers an old value, number ' .. i) end
      end
    end
  end
  math.randomseed(seed)
  local function life(size)
    V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = size, 3, 5, 1915 + seed * 15, 1; V.Hero.reroll()
    V.run(function() return App.mods.ui_shell.createLife() end, true); wait()
  end
  life(1)
  local names = {}; for n in pairs(App.screens) do names[#names + 1] = n end; table.sort(names)
  for n = 1, 2500 do
    if V.person then V.person.cash = math.max(V.person.cash or 0, 3000) end
    if n % 7 == 0 and V.playing() and not V.task then V.run(function() V.screen = names[math.random(#names)]; return V.ready(true) end, false) end
    local x, y = math.random(5, 475), math.random(45, 795)
    on_input(ctx, { type = 'pointer', phase = 'down', x = x, y = y }); on_input(ctx, { type = 'pointer', phase = 'up', x = x, y = y }); wait()
    on_draw(ctx, G); wait()
    if V.failure then
      assert(V.failure:find('attempt to index a nil') or V.failure:find('nil value'), V.failure); V.home(); wait() -- a screen opened without its subject
    end
    if n % 5 == 0 then check('tap ' .. n) end
    if n % 600 == 0 then V.home(); wait(); life(n % 1200 == 0 and 2 or 1); check('new life')
    elseif n % 350 == 0 and V.playing() and V.person then V.screen = 'place'; if V.Store.saveSlot(2, true) then V.run(function() return V.Store.loadSlot(2) end, true); wait(); check('load') end end
  end
end end
print('v48 OK: read ' .. total .. ' functions, compared ' .. kept)
