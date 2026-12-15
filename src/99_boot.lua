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

function V.schedule(j)
  if j.pending or j.ticking then return end
  if ctx and ctx.after and not j.tryTick then
    j.pending = true
    local ok, res, e = pcall(function()
      return ctx:after(25, function()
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

function V.step(manual)
  local j = V.task
  if not j then return end
  j.started = V.now(); j.left = manual and 220 or 110
  local ok, result = coroutine.resume(j.co)
  local now = V.now()
  j.slow = max(j.slow, now - j.started)
  local mem = V.mem()
  if mem then j.peak = max(mem, j.peak or 0) end
  if not ok or coroutine.status(j.co) == 'dead' then
    V.stop()
    if not ok then
      V.failure = tostring(result); V.resetHits()
    elseif V.dirty and V.Store and not j.loading then
      pcall(V.Store.saveSlot, 0, false) -- Autosave ONLY when state mutated (`V.dirty == true`)!
    end
    if ctx and ctx.invalidate then ctx:invalidate() end
    return result
  end
  V.schedule(j)
  if manual or (not j.pending and not j.ticking) or (now - j.paint >= 350) then
    j.paint = now
    if ctx and ctx.invalidate then ctx:invalidate() end
  end
  return true
end

function V.run(fn, loading)
  if not ctx or (not ctx.set_tick and not ctx.after and not ctx.clock) then
    local r = fn()
    if V.dirty and V.Store and not loading then pcall(V.Store.saveSlot, 0, false) end
    if ctx and ctx.invalidate then ctx:invalidate() end
    return r
  end
  V.task = { paint = V.now(), co = coroutine.create(fn), phase = 1, loading = loading, auto = 0, taps = 0, slow = 0 }
  return V.step()
end

function V.busy(gg)
  V.g = gg; gg:clear(0)
  local j = V.task
  if V.failure then
    V.header(L('Ошибка выполнения', 'Runtime error'))
    V.wrap(tostring(V.failure), 110)
    V.text(16, 620, L('Коснитесь экрана для выхода в меню', 'Tap screen to return to start'), 448, 20, true)
    return
  end
  local STAGES_RU = {'Подготовка','Ландшафт','Границы','Поселения','Дороги','Производство','Бюджеты','Население','Маршруты','Карта'}
  local STAGES_EN = {'Preparing','Terrain','Borders','Settlements','Roads','Industry','Budgets','Population','Routes','Map'}
  if not j.building and App.mods.ui_shell then
    -- Keep top bar & bottom dock intact during multi-week/month simulation + show LIVE vitals!
    pcall(drawDispatch)
    V.cut(24, 236, 432, 214); V.box(24, 236, 432, 214); V.box(26, 238, 428, 210)
    local sub = V.busySub and (' · ' .. V.busySub) or ''
    V.bold(36, 256, L('Идёт время', 'Advancing time') .. sub, 408, 22, true)
    V.text(36, 292, V.stamp(0), 408, 19, true)
    local p = V.person
    if p then
      local vit = string.format('$%d · %s %d · %s %d · %s %d · %s %d',
        p.cash or 0, L('Зд','HP'), p.health or 0, L('Бодр','En'), p.energy or 0,
        L('Сыт','Fd'), p.satiety or 0, L('Напр','Str'), p.stress or 0)
      V.bold(34, 330, vit, 412, 16, true)
    end
    V.box(76, 382, 328, 46)
    V.text(80, 393, L('Остановить (касание внизу)', 'Tap bottom to pause'), 320, 17, true)
    return
  end
  V.header('Life17   /   ' .. V.seed)
  V.text(10, 200, j.building and L('Создание мира', 'Building world') or L('Расчёт хода', 'Calculating'), 460, 30, true)
  V.text(12, 285, (V.ru and STAGES_RU or STAGES_EN)[j.phase] or '...', 456, 23, true)
  for k = 1, 10 do
    local x = 35 + 41 * (k - 1)
    if k <= (j.phase or 1) then V.ink(x, 350, 36, 18) else V.box(x, 350, 36, 18) end
  end
  V.text(8, 545, 'GC ' .. tostring(j.peak or '—') .. '  |  ' .. j.slow .. ' ms', 464, 18, true)
  V.box(8, 706, 464, 75)
  V.text(12, 729, L('Отмена', 'Cancel'), 456, 23, true)
end

function V.home()
  V.stop(); V.failure = nil; V.layerKey = nil; V.resetHits()
  if V.Store then V.Store.index = nil; V.Store.loadIndex() end
  V.screen = 'start'
  if ctx and ctx.invalidate then ctx:invalidate() end
end

local function drawDispatch()
  V.resetHits()
  V.g:clear(0)
  local fn = App.screens[V.screen]
  if fn then
    fn()
  elseif App.mods.ui_shell and App.mods.ui_shell.drawFallback then
    App.mods.ui_shell.drawFallback()
  else
    V.header('Life17  ' .. App.ver)
    V.info(2, L('Модуль экрана не загружен: ', 'Screen not loaded: ') .. tostring(V.screen))
    V.bottom(V.go('start'))
  end
  if V.err then
    V.cut(8, 654, 464, 44); V.box(8, 654, 464, 44)
    V.bold(16, 665, V.err, 448, 17, true)
  end
end

local dx, dy
local function handleInput(e)
  if e.type == 'key' and e.key == 'back' and e.phase == 'up' then
    V.err = nil
    if V.screen == 'map' or V.screen == 'start' then return false end
    V.screen = V.World and V.World.Cities() and #V.World.Cities() > 0 and 'map' or 'start'
    return true
  end
  if e.type ~= 'pointer' then return false end
  local x, y = e.x or 0, e.y or 0
  if e.phase == 'down' then dx, dy = x, y; return true end
  if e.phase ~= 'up' then return true end
  -- Auto-clear any previous toast/error on the next tap so messages never stick across menus!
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
  -- Button hitboxes
  for i = 1, V.hitCount do
    local h = V.hits[i]
    if x >= h[1] and y >= h[2] and x < h[1] + h[3] and y < h[2] + h[4] then
      h[5]()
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

function on_load(c) ctx = c or ctx; V.home() end
function on_tick(c) ctx = c or ctx; local j = V.task; if j and j.ticking then j.auto = j.auto + 1; V.step() end end
function on_resume(c) ctx = c or ctx; if V.task then V.step() end end
function on_draw(c, gg)
  ctx = c or ctx
  if V.task or V.failure then V.busy(gg); return end
  V.g = gg
  local ok, e = pcall(drawDispatch)
  V.mem()
  if not ok then gg:text(5, 12, tostring(e)) end
end
function on_input(c, e)
  ctx = c or ctx
  if V.failure or V.task then
    if e.phase == 'up' then
      if V.failure or (e.type == 'pointer' and (e.y or 0) >= 706) then V.home()
      elseif e.type == 'pointer' then V.task.taps = V.task.taps + 1; V.step(true) end
    end
    return true
  end
  if e.phase ~= 'up' then return handleInput(e) end
  return V.run(function()
    local r = handleInput(e)
    if r and V.World then V.World.prepare() end
    return r
  end, false)
end
function on_leave()
  if not V.task and not V.failure and V.Store and V.World and #V.World.Cities() > 0 then
    V.Store.saveSlot(0, true)
  end
end
if _G.__TEST then _G.App = App end
