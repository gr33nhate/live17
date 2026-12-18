-- loader.lua becomes Life17/index.lua: the game itself lies in parts c1..cN next to it, one code for both languages;
-- the texts lie in the data section (tools/text_bank.py). The parts are read one at a time, so the sources never lie
-- in memory together. Every part runs at once, so nothing of it stays but the game.
local COUNT = 7
local NAMES = { 'on_load', 'on_tick', 'on_resume', 'on_draw', 'on_input', 'on_leave' }
local game, pass = {}, {}
local lang, part, bad, waiting, ticking, shown = 'ru', 0, nil, false, false, 0

local function readLang()
  local ok, s = pcall(function() return ctx.storage:read('lang.txt') end)
  return ok and type(s) == 'string' and s:match('^en') and 'en' or 'ru'
end

local function redraw() if ctx and ctx.invalidate then pcall(ctx.invalidate, ctx) end end

local function finish()
  for _, n in ipairs(NAMES) do game[n] = _G[n]; _G[n] = pass[n] end
  _G.L17 = nil
  if ticking then pcall(ctx.set_tick, ctx, 0); ticking = false end
  game.on_load(ctx)
end

-- The firmware closes an app that is silent for too long: ask for more time where it can be asked for
local function alive() local b = ctx and ctx.budget; if b and b.extend then pcall(b.extend, b, 4000) end end

-- A part comes as a function. Its names and line numbers are a tenth of all the memory and nobody reads them on the
-- reader, so the code is written out without them and read back. Where that is not possible the part stays as it is
local lean = true
local function thin(fn)
  if not lean or not string.dump or not load then return fn end
  local ok, code = pcall(string.dump, fn, true)
  local f
  if ok and type(code) == 'string' then ok, f = pcall(load, code, '=game', 'b') end
  if ok and type(f) == 'function' then return f end
  lean = false
  return fn
end

local plan, body
local function fetch(name)
  if package and package.loaded then package.loaded[name] = nil end
  local ok, e = pcall(_G.require, name)
  if package and package.loaded then package.loaded[name] = nil end
  return ok, e
end
-- pages of the story lie in parts of their own (see App.page in 15_scenes.lua); the game asks for them by number
local function shelf(n) alive(); return fetch('p' .. n) end
local function step()
  if bad or game.on_draw or not ctx then return end
  alive()
  local ok, e
  if not body then -- first the part is read and made lean, at the next step it runs
    part = part + 1
    ok, e = fetch('c' .. part)
    -- the reader keeps what require() returned until the app is closed and never reads the file again (measured
    -- in December 2026), so the part comes in a table and is taken out of it: then nothing holds its code
    if ok and type(e) == 'table' then local t = e; e = t[1]; t[1] = nil end
    if ok and type(e) ~= 'function' then ok, e = false, lang == 'en' and 'Close the game and open it again.' or 'Закройте игру и откройте снова.' end
    if not ok then bad = tostring(e); redraw(); return end
    body = thin(e)
    plan()
    return
  end
  local fn = body; body = nil
  ok, e = pcall(fn)
  if not ok then bad = tostring(e); redraw(); return end
  if part == 1 and _G.L17 then _G.L17.shelf = shelf end
  if part == COUNT then
    if _G.L17 then _G.L17.lean = lean end
    ok, e = pcall(finish)
    if not ok then bad = tostring(e); game = {}; redraw() end
    return
  end
  fn, e = nil, nil
  if part % 3 == 0 then pcall(function() ctx.gc:collect() end) end
  if part - shown >= 4 then shown = part; redraw() end
  plan()
end

-- The next part comes from a timer, so that no single call takes long; a tap moves it on as well
plan = function()
  if waiting or ticking then return end
  if ctx.after then
    waiting = true
    local ok, r, e = pcall(function() return ctx:after(15, function() if waiting then waiting = false; step() end end) end)
    if ok and r ~= false and not e then return end
    waiting = false
  end
  if ctx.set_tick then
    local ok, r, e = pcall(ctx.set_tick, ctx, 30)
    ticking = ok and r ~= false and not e
  end
end

local function start(code)
  game, lang, part, bad, waiting, ticking, shown, body = {}, code, 0, nil, false, false, 0, nil
  _G.L17 = nil
  if _G.__TEST then while not game.on_draw and not bad do step() end; if bad then error(bad, 0) end; return end
  redraw(); plan()
end

function pass.on_load(c) ctx = c or ctx; start(readLang()) end
function pass.on_tick(c) ctx = c or ctx; if game.on_tick then return game.on_tick(c) end; if ticking then step() end end
function pass.on_resume(c) ctx = c or ctx; if game.on_resume then return game.on_resume(c) end; if not game.on_draw and not bad then waiting = false; plan() end end
function pass.on_leave(...) if game.on_leave then return game.on_leave(...) end end
function pass.on_input(c, e)
  ctx = c or ctx
  if game.on_input then return game.on_input(c, e) end
  if e.type == 'key' then return false end
  if not bad and e.phase == 'up' then waiting = false; step() end
  return true
end
function pass.on_draw(c, g)
  ctx = c or ctx
  if game.on_draw then return game.on_draw(c, g) end
  g:clear(0)
  local f = ctx.fonts and ctx.fonts.small
  local opt = f and { font = f } or nil
  local function say(y, s) g:text(40, y, s, opt) end
  say(300, 'Life17')
  if bad then
    say(340, lang == 'en' and 'Could not open the game:' or 'Не удалось открыть игру:')
    local y, line = 380, ''
    for w in (bad .. ' '):gmatch('(%S+)%s') do
      if #line + #w > 60 and line ~= '' then say(y, line); y, line = y + 28, '' end
      line = line .. w .. ' '
    end
    say(y, line)
    return
  end
  say(340, lang == 'en' and 'Opening...' or 'Открываю...')
  g:rect(40, 390, 400, 22)
  if part > 0 then g:rect(40, 390, 400 * part // COUNT, 22, { fill = true }) end
end
for _, n in ipairs(NAMES) do _G[n] = pass[n] end
