-- tests/v30_monkey.lua: a player who taps anything at random: no error, no overload, every save opens
_G.__TEST = true
local disk, texts, count = {}, {}, 0
local low, lowText, hidden = 0, '', {} -- the lowest line of text on the screen; what is covered by the bottom panel or cut by the edge
local function mark(y, s) if type(y) == 'number' and y > low and tostring(s) ~= '' then low, lowText = y, tostring(s) end end
local function f() return { draw = function(_, g, x, y, s) mark(y, s); texts[#texts + 1] = tostring(s) end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local badPoly
local g = setmetatable({}, { __index = function(_, k) if k == "text" then return function(_, x, y, s) mark(y, s); count = count + 1; texts[#texts + 1] = tostring(s) end end; return function(_, p) count = count + 1; if k == "polyline" and (#p > 122 or #p < 4 or #p % 2 == 1) then badPoly = #p end end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
if os.getenv("LANG17") == "en" then disk["lang.txt"] = "en" end
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
local function below(edge)
  for i = 1, V.hitCount do local h = V.hits[i]; if h[2] + h[4] > edge then hidden[V.screen .. ' button ' .. tostring(h[6]) .. ' ends at ' .. math.floor(h[2] + h[4])] = true end end
  if low > edge - 14 then hidden[V.screen .. ' text at ' .. math.floor(low) .. ': ' .. lowText] = true end
end
local dock = App.mods.ui_shell.dock
App.mods.ui_shell.dock = function(...) below(704); low = 0; return dock(...) end
local seed = tonumber(os.getenv("SEED") or 1); math.randomseed(seed)
local lives, steps = tonumber(os.getenv("LIVES") or 12), tonumber(os.getenv("STEPS") or 1500)
local EN = os.getenv('LANG17') == 'en'; V.setRu(not EN)
local rus = {}
local trail, seen, top, where, errs = {}, {}, 0, "", 0
local function fail(m) print(table.concat(trail, " > ", math.max(1, #trail - 12))); error(m, 0) end
local ROLES = { { 32, 19 }, { 33, 19 }, { 36, 19 }, { 60, 19 }, { 14, 12 }, { 55, 12 }, { 1, 3 }, { 1, 9 }, { 1, 11 }, { 50, 20 }, { 1, 17 }, { 1, 15 }, { 1, 24 }, { 1, 8 } }
for life = 1, lives do
  V.draft = tostring(seed * 100 + life); V.pending, V.nn, V.nd, V.start, V.originPick = 1 + life % 2, 2, 7, ({ 1912, 1934, 1961, 1988 })[life % 4 + 1], 1 + life % 5
  V.Hero.reroll(); App.mods.ui_shell.createLife()
  V.person.cash = ({ 60, 900, 20000 })[life % 3 + 1]
  local r = ROLES[(life + seed) % #ROLES + 1]
  V.Jobs.current = { cid = V.World.S(V.hero), roleId = r[1], craftId = r[2], posTitle = "x", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = -40, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 }
  for n = 1, steps do
    texts, count, badPoly, low = {}, 0, nil, 0
    local ok, e = pcall(on_draw, ctx, g)
    below(800)
    local all = table.concat(texts, " ")
    if not ok or V.failure or all:find("Ошибка экрана") or all:find("Screen error") then fail("life " .. life .. " step " .. n .. " screen " .. V.screen .. ": " .. tostring(e or V.failure) .. " " .. all:sub(1, 400)) end
    if EN then for _, t in ipairs(texts) do if t:find('[\208\209][\128-\191]') then local k = V.screen .. ' | ' .. t; rus[k] = (rus[k] or 0) + 1 end end end
    if badPoly then fail("polyline " .. badPoly .. " on " .. V.screen) end
    if count > top then top, where = count, V.screen end
    if all:find("%{[%a|]+%}") or all:find("nil") and not all:find("[%a]nil") then fail("raw text on " .. V.screen .. ": " .. (all:match(".......%{[%a|]+%}.*") or all:match(".?.?.?.?.?.?.?.?nil.*")):sub(1, 200)) end
    if not seen[V.screen] then seen[V.screen] = true; errs = errs + 1 end
    if not V.person or not V.playing() or not V.person.alive then break end
    if V.hitCount == 0 then fail("dead end " .. V.screen) end
    local h
    for _ = 1, 6 do h = V.hits[math.random(V.hitCount)]; local s = tostring(h[6]); if not (s:find("Новая жизнь") or s:find("English") or s:find("Русский") or s:find("Язык:") or s:find("New life") or s:find("Open") or s:find("Delete") or s:find("начало") or s:find("Открыть") or s:find("Удалить") or s:find("Карта") and math.random(3) > 1) then break end; h = nil end
    if not h and V.hitCount == 1 then h = V.hits[1] end
    if h then
      trail[#trail + 1] = V.screen .. ":" .. tostring(h[6]); if #trail > 40 then table.remove(trail, 1) end
      local before = V.screen
      local x, y = math.floor(h[1] + h[3] / 2), math.floor(h[2] + h[4] / 2)
      local ok2, e2 = pcall(function() on_input(ctx, { type = "pointer", phase = "down", x = x, y = y }); on_input(ctx, { type = "pointer", phase = "up", x = x, y = y }); local g = 0; while V.task and g < 900 do g = g + 1; V.step() end; assert(not V.task, "task does not end") end)
      if not ok2 then fail("tap on " .. before .. ": " .. tostring(e2)) end
    end
    if n % 11 == 0 then local k = ({ 'up', 'down', 'back', 'left', 'right', 'ok' })[math.random(6)]; trail[#trail + 1] = V.screen .. ':key ' .. k; local o, e3 = pcall(function() on_input(ctx, { type = 'key', key = k, phase = 'down' }); on_input(ctx, { type = 'key', key = k, phase = 'up' }); local q = 0; while V.task and q < 900 do q = q + 1; V.step() end end); if not o then fail('key ' .. k .. ': ' .. tostring(e3)) end end
    V.setRu(not EN); V.debug = false
    if V.err and (tostring(V.err):find('attempt') or tostring(V.err):find('lua:')) then fail('error in ' .. trail[#trail] .. ': ' .. V.err) end
    if n % 10 == 0 then V.person.energy = math.max(V.person.energy, 70); V.person.health = math.max(V.person.health, 70); V.person.cash = math.max(V.person.cash, 30) end
    if n % 37 == 0 then V.Hands.last = -99; V.Runs.rest = 0; if not V.Runs.cur and V.Jobs.current then V.Jobs.current.lastShiftDay = -1; V.hour = 8 end end
    if n % 200 == 0 and V.person.alive then assert(V.Store.saveSlot(1, true)); local s, d = V.screen, V.elapsed; assert(V.Store.loadSlot(1), "save does not open"); assert(V.elapsed == d, "lost days") end
  end
end
local list = {}; for k in pairs(seen) do list[#list + 1] = k end; table.sort(list)
print("v30 monkey PASSED seed " .. seed .. ", screens " .. #list .. ", worst " .. top .. " on " .. where)
if os.getenv("SHOWSCREENS") then print(table.concat(list, " ")) end
assert(top < 1000, "too many commands on " .. where)

if EN then local r = {}; for k, n in pairs(rus) do r[#r + 1] = k .. '  x' .. n end; table.sort(r); print('Russian text on English screens: ' .. #r); for _, k in ipairs(r) do print('RU ' .. k) end end
local h = {}; for k in pairs(hidden) do h[#h + 1] = k end; table.sort(h)
assert(#h == 0, 'covered or cut off:\n' .. table.concat(h, '\n'))
