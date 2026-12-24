-- What the firmware calls
local S = Sim
local U, W, Hero, Town, L = S.U, S.W, S.Hero, S.Town, S.L
local LANG = 'simlang.txt'
function S.setLang(ru)
  S.ru = ru
  if ctx and ctx.storage then pcall(function() ctx.storage:write(LANG, ru and 'ru' or 'en') end) end
  U.page = 1
end
local function alive(ms) local b = ctx and ctx.budget; if b and b.extend then pcall(b.extend, b, ms or 4000) end end

local function later(fn)
  if not (ctx and ctx.after) then return false end
  local ok, r, e = pcall(function() return ctx:after(30, fn) end)
  return ok and r ~= false and not e
end
-- A screen with a long picture: the work is done after the frame that says so, or at once where there are no timers
-- Everything that can be read or drawn again goes: the last resort when the memory is short
function S.relief()
  if S.Map then S.Map.forget() end
  if S.TownArt then S.TownArt.forget() end
  if S.House then S.House.forget() end
  S.coldTrim(0)
  S.collect()
end
-- Work that changes nothing in the life (a picture, a page) is simply done again
function S.short(err) return err and tostring(err):find('not enough memory', 1, true) end
function S.again(where, fn)
  local ok, err = S.Log.call(where, fn)
  if ok or not S.short(err) then return ok, err end
  S.relief()
  return S.Log.call(where, fn)
end
local anew
function U.prepare()
  local top = U.stack[#U.stack]
  local need = top and U.heavy[top[1]]
  if not need or U.busy then return end
  local work, word = need()
  if not work then return end
  local function go()
    alive(30000)
    if not U.busy then return end
    local ok, err = S.Log.call('timer ' .. tostring(word), work)
    U.busy, U.busyGo = nil, nil
    -- the steps of a picture hang together: when the memory is short it is begun anew, once
    if not ok and S.short(err) and not anew then anew = true; S.relief(); U.prepare(); U.redraw(); return end
    if ok then anew = nil end
    if not ok then S.err = err; S.note(tostring(err))
    else U.prepare() end -- work in steps (the map as a picture): the next step goes straight after this one
    U.redraw()
  end
  U.busy, U.busyGo = word, go
  if not later(go) then go() end
end

-- A new life: the world is made a town at a step, so that the reader's watchdog sees the app is alive
-- who: the hero the player made; origin: the number of the beginning; code: the world's code, empty for a chance one
function S.begin(year, place, who, origin, code, nations)
  local seed = (ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis() // 1) or 1) % 1000000 + year
  if code and code ~= '' then seed = tonumber(code) + year * 1000000 end
  W.size(S.Create and S.Create.size)
  S.prepareSave()
  local step = W.make(seed, year, nations)
  U.home('gen', 20)
  local function finish()
    local st = S.st
    st.level = S.Create.level or 2
    -- the village is the smallest place with a road, the small town a middling one, the capital is town 1
    local order = {}
    for id, t in ipairs(st.towns) do order[#order + 1] = { id, Town.pop(t) } end
    table.sort(order, function(a, b) return a[2] < b[2] end)
    local id = place == 3 and 1 or place == 2 and order[#order * 3 // 4][1] or order[#order // 4][1]
    if origin and S.Story then S.Story.begin(origin, who); S.Create.p = nil
    else
      Hero.new(id, who)
      S.news({ 'Вам семнадцать. Вы живёте с родителями: {1}.', 'You are seventeen. You live with your parents: {1}.' }, id, Town.pair(st.towns[id]))
    end
    S.TownArt.forget(); S.Map.forget(); S.Map.center, S.Map.sel, S.Map.trace, S.Map.pin = nil, nil, nil, nil
    S.fire('begin')
    S.save()
    U.home('hero')
    if S.Story then S.Story.tick() end
  end
  -- a step comes from a timer; a tap on the waiting screen moves the work on as well, should a timer be lost
  local waiting, floorKB = false, S.memKB()
  local go
  local function tick()
    if not waiting or S.genTap ~= tick then return end
    waiting = false
    local ok, err = S.Log.call('generation', go)
    if not ok then
      -- Never autosave a half-built world on exit. The previous save stays available.
      waiting, step, S.genTap, S.st = false, nil, nil, nil
      S.err = err
      U.home('start')
      S.note(tostring(err))
      U.redraw()
    end
  end
  go = function()
    while step do
      alive(20000)
      local left = step()
      if left == 0 then
        step, S.genTap = nil, nil
        S.collect()
        finish()
        break
      end
      if S.memKB() > floorKB + 96 then
        S.collect()
        floorKB = S.memKB()
      end
      U.stack[1][2] = left
      waiting = later(tick)
      if waiting then break end
    end
    U.redraw()
  end
  S.genTap, waiting = tick, true
  if not later(tick) then tick() end
end

function on_load(c)
  ctx = c or ctx
  S.measure()     -- while the memory is empty
  local ok, s = pcall(function() return ctx.storage:read(LANG) end)
  S.ru = not (ok and type(s) == 'string' and s:match('^en'))
  S.Log.start()   -- before the first screen: the file of the last session is read before anything is written
  U.home('start')
end
function on_draw(a, b)
  local g = b or a
  alive()
  local function prepare() if not U.busy then U.prepare() end end
  local ok, err = S.again('prepare', prepare)
  if ok then ok, err = S.again('draw', function() prepare(); U.draw(g) end) end
  if not ok then g:clear(0); pcall(function() g:text(8, 8, 'ERR', { font = U.font(20) }); g:text_box(8, 40, 464, 700, tostring(err), { font = U.font(16) }) end); S.err = err end
end
local downX, downY
function on_input(c, e)
  if not e then e = c else ctx = c or ctx end
  alive()
  local done = true
  local ok, err = S.Log.call('input', function()
    if e.type == 'key' then
      if e.phase and e.phase ~= 'down' then return end
      done = U.key(e.key)
    elseif e.type == 'pointer' and e.phase == 'down' then downX, downY = e.x or 0, e.y or 0; return
    elseif e.type == 'pointer' and e.phase == 'up' or e.type == 'touch' then
      local x, y = e.x or 0, e.y or 0
      local u, v = x - (downX or e.down_x or x), y - (downY or e.down_y or y)
      downX, downY = nil, nil
      if S.genTap then S.genTap() elseif U.busy then U.busyGo()
      elseif not U.swipe(u, v) then U.tap(x, y) end
    else return end
    if S.Story and S.st and S.st.hero then S.Story.tick(); if S.Scene then S.Scene.tick() end end
    U.prepare()
    U.redraw()
  end)
  if not ok then S.err = err; S.note(tostring(err)); U.redraw() end
  return done
end
function on_tick() end
function on_resume() U.redraw() end
function on_leave()
  local ok = not (S.st and S.st.hero) or S.st.hero.dead or S.save()
  S.Log.leave()
  return ok
end
