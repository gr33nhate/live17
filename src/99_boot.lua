-- 99_boot.lua: XTOS Licorice 2.0 lifecycle callbacks & cooperative task runner
local V = App.V
local fl, abs, max, round, clamp = App.math.fl, App.math.abs, App.math.max, App.math.round, App.math.clamp
local L = V.L

function V.stop()
  local j = V.task
  V.task = nil
  if j and j.building then
    V.report = { peak = j.peak, slow = j.slow, auto = j.auto, taps = j.taps, code = V.seed }
  end
  if j and j.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick, ctx, 0) end
end

-- E-ink: partial refresh for small changes, full refresh on a new screen every few repaints
function V.repaint(changed)
  if not ctx or not ctx.invalidate then return end
  V.paints = (V.paints or 0) + (changed and 3 or 1)
  if V.paints >= 12 or (changed and (V.screen == 'map' or V.screen == 'start')) then
    V.paints = 0
    if pcall(ctx.invalidate, ctx, 'full') then return end
  end
  ctx:invalidate()
end

-- SD writes are slow: save when the day or the screen changes, or after several actions in place
function V.autosave(changed)
  if not V.dirty or not V.Store or V.inGame == false then return end
  V.saveTaps = (V.saveTaps or 0) + 1
  if changed or V.elapsed ~= V.savedDay or V.saveTaps >= 6 then
    V.savedDay, V.saveTaps = V.elapsed, 0
    V.tidy(true)
    local ok, done = pcall(V.Store.saveSlot, 0, false)
    if not ok or not done then V.clean(); pcall(V.Store.saveSlot, 0, false) end -- a life must not be lost for want of memory
  end
end

function V.schedule(j)
  if j.pending or j.ticking then return end
  if ctx and ctx.after and not j.tryTick then
    j.pending = true
    local ok, res, e = pcall(function()
      return ctx:after(j.hush and 1 or 25, function()
        if V.task == j and j.pending then j.pending = false; j.auto = j.auto + 1; V.step() end
      end)
    end)
    if ok and res ~= false and not e then return end
    j.pending = false
  end
  if ctx and ctx.set_tick then
    local ok, res, e = pcall(ctx.set_tick, ctx, 50)
    j.ticking = ok and res ~= false and not e
  end
end

-- Garbage is cleared between actions long before the memory is full. Lua does it by itself at the last moment, but not while
-- it joins long texts or while the firmware asks for memory: there the game simply stopped with "not enough memory"
function V.tidy(now)
  local m = V.mem()
  if not m or m < (V.gcBase or 0) * (now and 1.04 or 1.15) then return end
  if pcall(function() ctx.gc:collect() end) then V.gcBase = V.mem() or m else V.gcBase = 1e9 end
end

-- The memory is full: everything that can be worked out again is let go
function V.clean()
  if App.mods.townart then App.mods.townart.reset() end
  if V.House then V.House.forget() end
  if V.Plant then V.Plant.forget() end
  if V.Pen then V.Pen.forget() end
  if V.Scene then V.Scene.shut() end
  App.coldShut(); App.coldDrop()
  V.bigNow, V.gcBase = nil, 0
  V.tidy()
end
function V.full(e) return tostring(e):find('memory', 1, true) ~= nil end

-- Leaving the app: the life is saved, the message stays for firmware that has no such call or does not obey it
function V.quit()
  if V.playing() and V.inGame and V.Store then V.Store.saveSlot(0, true) end
  V.err = L('Всё записано. Если игра не закрылась, нажмите клавишу под экраном.', 'All saved. If the game is still open, press the pad under the screen.')
  V.leaving = true
end
local function bye()
  if not V.leaving or V.task then return end
  V.leaving = nil
  local function try(t) return t and (pcall(function() t:quit() end) or pcall(function() t.quit() end)) end
  local _ = try(ctx) or try(ctx and ctx.system)
end

function V.step(manual)
  local j = V.task
  if not j then return end
  j.started = V.now(); j.left = manual and 220 or 110
  local ok, result = coroutine.resume(j.co)
  local now = V.now()
  j.slow = max(j.slow, now - j.started)
  local mem = V.mem()
  if mem then j.peak = max(mem, j.peak or 0); V.tidy() end
  if not ok or coroutine.status(j.co) == 'dead' then
    V.stop(); App.coldShut()
    if not ok then
      V.failure = tostring(result); V.resetHits()
    elseif not j.loading then
      V.autosave(j.from ~= V.screen)
    end
    V.repaint(j.from ~= V.screen)
    bye()
    return result
  end
  V.schedule(j)
  -- a picture being worked out keeps the old screen in view: no flicker unless it takes really long
  if manual and not j.hush or (not j.pending and not j.ticking) or (now - j.paint >= (j.hush and 1500 or 350)) then
    j.paint = now
    V.repaint()
  end
  return true
end

function V.run(fn, loading)
  if not ctx or (not ctx.set_tick and not ctx.after and not ctx.clock) then
    local from = V.screen
    local r = fn()
    if not loading then V.autosave(from ~= V.screen) end
    V.repaint(from ~= V.screen)
    bye()
    return r
  end
  V.quiet = nil
  V.task = { from = V.screen, paint = V.now(), co = coroutine.create(fn), phase = 1, loading = loading, auto = 0, taps = 0, slow = 0 }
  return V.step()
end

function V.busy(gg)
  V.g = gg; gg:clear(0)
  V.oy, V.frameOn, V.err = 0, nil, nil
  local j = V.task
  if V.failure then
    V.header(L('Ошибка выполнения', 'Runtime error'))
    V.wrap(tostring(V.failure), 110)
    V.text(16, 620, L('Коснитесь экрана для выхода в меню', 'Tap screen to return to start'), 448, 20, true)
    return
  end
  local STAGES_RU = {'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
  local STAGES_EN = {'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}
  if not j.building and not j.hush and V.person then
    local p = V.person
    V.bold(16, 150, V.cancel and L('Останавливаю…', 'Stopping…') or L('Идёт время', 'Time passes'), 448, 30, true)
    V.text(16, 205, V.stamp(0) .. (V.busySub and ('  ·  ' .. V.busySub) or ''), 448, 21, true)
    V.line(40, 246, 440, 246)
    V.text(40, 262, L('Деньги','Money'), 150, 21); V.bold(198, 262, V.dollars(p.cash or 0), 240, 22)
    V.bar(304, L('Здоровье','Health'), p.health or 0, 100)
    V.bar(346, L('Бодрость','Energy'), p.energy or 0, 100)
    V.bar(388, L('Сытость','Food'), p.satiety or 0, 100)
    V.bar(430, L('Покой','Peace'), 100 - (p.stress or 0), 100)
    V.btn(40, 560, 400, 76, L('Остановить','Stop'))
    V.text(16, 650, L('или любая боковая кнопка','or any side button'), 448, 17, true)
    return
  end
  V.header('Life17  ' .. App.ver)
  if j.hush then V.text(10, 340, L('Рисую…', 'Drawing…'), 460, 30, true); return end
  V.text(10, 200, j.building and L('Создание мира', 'Building world') or L('Расчёт хода', 'Calculating'), 460, 30, true)
  V.text(12, 285, (V.ru and STAGES_RU or STAGES_EN)[j.phase] or '...', 456, 23, true)
  for k = 1, 10 do
    local x = 35 + 41 * (k - 1)
    if k <= (j.phase or 1) then V.ink(x, 350, 36, 18) else V.box(x, 350, 36, 18) end
  end
  V.box(8, 706, 464, 75)
  V.text(12, 729, L('Отмена', 'Cancel'), 456, 23, true)
end

function V.home()
  V.stop(); V.failure = nil; V.layerKey = nil; V.resetHits(); App.coldHold(0)
  V.inGame, V.cancel, V.dlg, V.nav, V.err = false, nil, nil, {}, nil
  if V.Store then V.Store.index = nil; V.Store.loadIndex() end
  V.screen = 'start'
  if ctx and ctx.invalidate then ctx:invalidate() end
end

-- Screens that own the whole display; everything else in a running life gets the common frame
local OWN = { start = 1, import11 = 1, new = 1, code = 1, creator = 1, pick = 1, letter = 1, origin = 1, bio_end = 1, obit = 1, heir = 1,
  map = 1, world = 1, place = 1, hero = 1, deals = 1, journal = 1 }
-- Must be answered with their own buttons: Back does nothing, the dock is hidden
local MODAL = { shift_event = 1, week_report = 1, friend_req = 1, job_leave = 1, biz_event = 1,
  confirm = 1, bio_end = 1, obit = 1, prison = 1, escape = 1, mug = 1, burgle = 1, way = 1, front = 1, story = 1, world_event = 1, scene = 1, heir = 1 }
local ROOT = { map = 1, world = 1, place = 1, hero = 1, deals = 1, journal = 1, start = 1 }
local TABBED = { press = 1, jobs = 1, transit = 1, care = 1, business = 1, underworld = 1, roster = 1, spots = 1, town_sum = 1, wards = 1, housing = 1, life = 1, mayor_office = 1 }

function V.playing()
  if V.inGame == nil then return V.person ~= nil and V.World ~= nil and #(V.World.Cities() or {}) > 0 end
  return V.inGame and V.person ~= nil
end

App.screens.confirm = function()
  local d = V.dlg
  if not d then V.screen = V.playing() and 'place' or 'start'; return end
  V.header(d.title)
  local y = V.wrap(d.text, 120, 444, 28)
  y = max(y + 30, 320)
  V.btn(8, y, 464, 76, d.yes or L('Да','Yes'), function() V.dialogAnswer(true) end)
  V.btn(8, y + 92, 464, 76, L('Отмена','Cancel'), function() V.dialogAnswer(false) end)
  V.text(16, y + 186, L('Боковые кнопки: ▼ да, ▲ отмена', 'Side buttons: ▼ yes, ▲ cancel'), 448, 17, true)
end

-- Places a prisoner or a finished life may still open
local FREE = { obit = 1, prison = 1, plea = 1, escape = 1, bio_end = 1, menu = 1, slots = 1, roster = 1, bio = 1, start = 1, new = 1, code = 1, creator = 1, pick = 1, face = 1, keys = 1, letter = 1, origin = 1, import11 = 1,
  diagnostics = 1, confirm = 1, week_report = 1, friend_req = 1, biz_event = 1, story = 1, world_event = 1, scene = 1, heir = 1, help = 1 }
local function forcedScreen(s)
  if V.inGame and V.person and V.person.alive and V.Way and V.Way.film then local f = V.Way.force(s); if f then return f end end
  if FREE[s] or not V.inGame or not V.person then return nil end
  if not V.person.alive then return App.screens.bio_end and 'bio_end' end
  if V.EduLaw and (V.EduLaw.prisonDays or 0) > 0 then return 'prison' end
  if V.Army and V.Army.locked() then return s ~= 'hands' and 'front' or nil end
  if V.Runs and V.Runs.locked() then return not (s == 'hands' and V.Runs.cur.broken) and 'run' or nil end
  if V.Way then return V.Way.force(s) end
end

local function drawOnce()
  V.resetHits()
  V.g:clear(0)
  V.oy, V.toastShown, V.backFn = 0, false, nil
  V.pageMax, V.tabCount, V.tabActions = 1, 0, nil
  V.screen = forcedScreen(V.screen) or V.screen
  local s = V.screen
  V.frameOn = (not OWN[s] and V.playing()) or nil
  V.frameModal = MODAL[s] ~= nil or s == 'run' and V.Runs.locked()
  V.frameTabs = TABBED[s] ~= nil
  local fn = App.screens[s]
  if fn then
    fn()
  elseif App.mods.ui_shell and App.mods.ui_shell.drawFallback then
    App.mods.ui_shell.drawFallback()
  else
    V.header('Life17  ' .. App.ver)
    V.info(2, L('Экран не загружен: ', 'Screen not loaded: ') .. tostring(s))
    V.bottom(V.go('start'))
  end
  if V.screen ~= s then return false end -- the screen redirected while drawing: draw the target
  V.oy = 0
  if V.frameOn and not V.frameModal and App.mods.ui_shell then App.mods.ui_shell.dock() end
  if V.err and not V.toastShown then
    local y = ROOT[s] and s ~= 'start' and 79 or 4
    V.cut(6, y, 468, 46); V.toast(y, 46)
  end
  V.frameOn = nil
  return true
end
-- A new screen lets the pictures of the old one go: a town plan, a game board or a house kept in memory
-- after you left them took the room the next screen needed on the reader
local function leaveScreen(s)
  if s == V.lastScreen then return end
  local old = V.lastScreen; V.lastScreen = s
  if not old then return end
  if s ~= 'town' and App.mods.townart then App.mods.townart.reset() end
  if V.Iso then V.Iso.out = {} end
  if V.Pen then V.Pen.forget() end
  if s ~= 'home_up' and V.House then V.House.forget() end
  if s ~= 'plant' and V.Plant then V.Plant.forget() end
  V.tidy(true)
end
local function drawDispatch()
  leaveScreen(V.screen)
  for _ = 1, 4 do if drawOnce() then return end end
end
V.redraw = drawDispatch

-- Go one level up. The stack itself is trimmed by syncNav after the action.
function V.back()
  local e = V.nav[#V.nav]
  if e then V.screen = e[1]
  elseif V.playing() then V.screen = V.World and V.World.S(V.hero) and 'place' or 'map'
  else V.screen = 'start' end
end

-- Keep the Back stack and the per-screen tab/page in step with whatever the handler did
local function syncNav(before, bf, bp)
  local s = V.screen
  local want = V.navFilter
  V.navFilter = nil
  if s == before or s == 'confirm' then return end
  for k = #V.nav, 1, -1 do
    local e = V.nav[k]
    if e[1] == s then
      for j = #V.nav, k, -1 do V.nav[j] = nil end
      if not want and V.filter == bf then V.filter, V.page = e[2], e[3] end
      if ROOT[s] then V.nav = {} end
      return
    end
  end
  if ROOT[s] then V.nav = {}
  elseif not MODAL[before] then V.nav[#V.nav + 1] = { before, bf, bp } end
  if not want and V.filter == bf then V.filter = 1 end
  if V.page == bp then V.page = 1 end
end

local function act(fn)
  local before, bf, bp = V.screen, V.filter, V.page
  if before == 'confirm' and V.dlg then before, bf, bp = V.dlg.from, V.dlg.filter, V.dlg.page end
  V.navFilter = nil
  local r = fn()
  syncNav(before, bf, bp)
  return r
end
V.act = act

-- Side buttons: one rule everywhere - turn what is longer than the screen, else switch tabs
local function handleKey(k)
  local dir = (k == 'up' or k == 'left') and -1 or (k == 'down' or k == 'right') and 1 or 0
  V.err = nil
  if k == 'back' then
    if V.screen == 'confirm' then V.dialogAnswer(false); return true end
    if MODAL[V.screen] then return true end
    if V.screen == 'world' then V.screen = 'map'; V.layerKey = nil; return true end
    if ROOT[V.screen] then return false end -- let the firmware offer to leave the app
    V.back()
    return true
  end
  if dir == 0 then
    if k == 'ok' and V.screen == 'confirm' then V.dialogAnswer(true); return true end
    return false
  end
  if V.sideOff then return false end
  if V.screen == 'confirm' then V.dialogAnswer(dir == 1); return true end
  if not MODAL[V.screen] and not (V.Runs and V.Runs.locked()) and V.Guide and V.Guide.press(dir == 1 and 'down' or 'up') then return true end
  if (V.pageMax or 1) > 1 then
    V.page = clamp((V.page or 1) + dir, 1, V.pageMax)
    return true
  end
  if (V.tabCount or 0) > 1 then
    local n = (V.filter - 1 + dir) % V.tabCount + 1
    if V.tabActions and V.tabActions[n] then V.tabActions[n]() else V.filter = n; V.page = 1 end
    return true
  end
  if (V.screen == 'map' or V.screen == 'world') and V.World then
    local cs = V.World.Cities()
    local cur = V.World.S(V.sel) or (dir == 1 and 0 or #cs + 1)
    for _ = 1, #cs do
      cur = (cur - 1 + dir) % #cs + 1
      local i = cs[cur] and V.World.cityHex and V.World.cityHex(cur)
      if i then V.sel, V.center, V.layerKey = i, i, nil; return true end
    end
    return true
  end
  return false
end

local dx, dy
local function handlePointer(e)
  local x, y = e.x or 0, e.y or 0
  if e.phase == 'down' then dx, dy = x, y; return true end
  if e.phase ~= 'up' then return true end
  -- Clear any previous message on the next tap so it never sticks across menus
  V.err = nil
  local u, v = x - (dx or e.down_x or x), y - (dy or e.down_y or y)
  dx, dy = nil, nil
  -- Map swipe
  if abs(u) + abs(v) > 30 and V.screen == 'map' and V.World then
    local a, b = V.World.xy(V.center)
    if abs(u) >= abs(v) and abs(u) < 40 then u = u < 0 and -80 or 80 end
    V.center = 1 + clamp(clamp(a, 2, V.cols - 3) - round(u / 80), 2, V.cols - 3)
                 + V.cols * clamp(clamp(b, 3, V.rows - 4) - round(v / 69), 3, V.rows - 4)
    V.layerKey = nil
    return true
  end
  -- A vertical or horizontal swipe turns pages of a long list
  if abs(u) + abs(v) > 90 and (V.pageMax or 1) > 1 then
    local d = (abs(u) > abs(v) and u or v) < 0 and 1 or -1
    V.page = clamp((V.page or 1) + d, 1, V.pageMax)
    return true
  end
  -- Button hitboxes
  for i = 1, V.hitCount do
    local h = V.hits[i]
    if x >= h[1] and y >= h[2] and x < h[1] + h[3] and y < h[2] + h[4] then
      h[5](x, y)
      return true
    end
  end
  -- Map hex tap
  if (V.screen == 'map' or V.screen == 'world') and V.tileCount > 0 then
    for k = 1, V.tileCount do
      local pt = V.tiles[k]
      local tx, ty, ti = pt & 0x1FF, (pt >> 9) & 0x3FF, (pt >> 19) & 0xFFF
      local ax, ay = abs(x - tx), abs(y - ty)
      if (V.screen == 'world' and ax <= 230 / V.cols and ay <= 226 / V.rows)
         or (V.screen == 'map' and ax <= 40 and ay <= 46 - ax * 23 / 40) then
        V.sel = ti
        if V.screen == 'world' or tx < 36 or tx > 444 then V.center = V.sel; V.screen = 'map' end
        V.layerKey = nil
        break
      end
    end
  end
  return true
end

-- The firmware may send several events per press and may report "down" only, or "up" only.
-- React once: to "down" (or no phase); to "up" only if this key has never reported "down".
local sawDown, lastKey, lastKeyAt = {}, nil, -1000
local function keyFires(e)
  local ph = e.phase or e.state
  if ph == nil or ph == 'down' or ph == 'press' then sawDown[e.key or ''] = true
  elseif ph ~= 'up' or sawDown[e.key or ''] then return false end
  local now = V.now()
  if now > 0 and e.key == lastKey and now - lastKeyAt < 250 and now >= lastKeyAt then return false end
  lastKey, lastKeyAt = e.key, now
  return true
end

function on_load(c) ctx = c or ctx; V.canFilm = ctx and ctx.after ~= nil; V.home() end
function on_tick(c) ctx = c or ctx; local j = V.task; if j and j.ticking then j.auto = j.auto + 1; V.step() end end
function on_resume(c) ctx = c or ctx; if V.task then V.step() end end
function on_draw(c, gg)
  ctx = c or ctx
  if V.task or V.failure then V.busy(gg); return end
  if V.mapGo then V.mapGo = nil; if V.World.drawMore(gg) then return end end
  V.g = gg
  local ok, e = pcall(drawDispatch)
  if not ok and V.full(e) then V.clean(); ok, e = pcall(drawDispatch) end
  V.oy, V.frameOn = 0, nil
  App.coldShut()
  V.mem()
  if not ok then
    -- Never leave the player on a dead screen: say what happened and offer the way out
    V.resetHits(); gg:clear(0)
    V.text(14, 12, L('Ошибка экрана: ','Screen error: ') .. tostring(V.screen), 450, 22)
    V.wrap(tostring(e), 80, 440, 24)
    V.btn(8, 500, 464, 70, L('На карту','To the map'), function() V.nav = {}; V.screen = V.playing() and 'map' or 'start' end)
  end
end

-- Heavy pictures (plan of a town, a house in section, the road of a driver) are worked out here, where breaks are
-- possible: the screen is drawn onto nothing up to the picture itself. The real drawing then finds it ready
local NOTHING = setmetatable({}, { __index = function() return function() end end })
local HEAVY = { houses = 1, front = 1, town = 1, home_up = 1, plant = 1, run = 1, fight = 1, hands = 1, burgle = 1, mug = 1, gig = 1, escape = 1, way = 1 }
local function warm()
  local j = V.task
  if not j then return end
  local f = forcedScreen(V.screen); if f then V.screen = f end -- a journey or a cell takes the screen
  local known = App.seenScreens or {}; App.seenScreens = known
  if not HEAVY[V.screen] and (not App.shelf or known[V.screen]) then return end -- a screen new to the memory is read from the card here
  known[V.screen] = true
  local s, g = V.screen, V.g
  j.hush, V.dry, V.g = true, true, NOTHING
  local ok, e = pcall(drawDispatch)
  if not ok and V.full(e) then V.clean(); V.screen = s; pcall(drawDispatch) end
  V.g, V.dry, j.hush = g, nil, nil
  V.oy, V.frameOn = 0, nil
  V.screen = s
end

-- One big picture at a time: the last one is let go before the next is built
local BIG = { map = 1, world = 1, town = 1, home_up = 1, plant = 1, burgle = 1, hands = 1, fight = 1, front = 1, run = 1, way = 1, escape = 1 }
local function shed()
  local s = V.screen
  if not BIG[s] or V.bigNow == s then return end
  V.bigNow = s
  if s ~= 'town' and App.mods.townart then App.mods.townart.reset() end
  if s ~= 'home_up' and V.House then V.House.forget() end
  if s ~= 'plant' and V.Plant then V.Plant.forget() end
  if V.Pen then V.Pen.forget() end
  App.coldDrop(40)
  V.gcBase = 0 -- the next step clears it away
end

local function finish(r)
  if V.swapTo then local to = V.swapTo; V.swapTo = nil; V.task = nil; _G.L17swap(to); return r end
  if r and V.World and V.playing() then
    shed()
    local j = V.task; if j then j.hush = true end
    V.rest()
    V.World.prepare()
    if j then j.hush = nil end
    if V.inGame then warm() end
  end
  return r
end

V.ready = finish

function on_input(c, e)
  ctx = c or ctx
  V.mapGo, V.mapMore = nil, nil
  local key = e.type == 'key'
  if key and not keyFires(e) then return true end
  if V.failure then
    if key or e.phase == 'up' then V.home() end
    return true
  end
  if V.task then
    if key or (e.type == 'pointer' and e.phase == 'up') then
      local j = V.task
      local y = e.y or 0
      if j.hush then V.step(true); return true end
      if key or (j.building and y >= 706) or (not j.building and y >= 545 and y < 700) then
        if j.building then V.home() else V.cancel = true; V.step(true) end -- stops after the current day
      else
        j.taps = j.taps + 1; V.step(true)
      end
    end
    return true
  end
  if key then
    local root = ROOT[V.screen] and V.screen ~= 'world'
    if e.key == 'back' and root then V.err = nil; return false end
    return V.run(function() return finish(act(function() return handleKey(e.key) end)) end, false)
  end
  if e.type ~= 'pointer' then return false end
  if e.phase ~= 'up' then return handlePointer(e) end
  return V.run(function() return finish(act(function() return handlePointer(e) end)) end, false)
end
function on_leave()
  if not V.task and not V.failure and V.Store and V.playing() and V.inGame and V.dirty then
    V.Store.saveSlot(0, true)
  end
end
if _G.__TEST then _G.App = App; App.handlePointer = handlePointer; App.handleKey = handleKey end
