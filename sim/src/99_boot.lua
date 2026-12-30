-- What the firmware calls
local S = Sim
local U, W, Hero, Town, L = S.U, S.W, S.Hero, S.Town, S.L
local LANG = 'simlang.txt'
-- a code of S.TONGUES; the tests say true for Russian and false for English
function S.setLang(lang)
  S.tongue(lang == true and 'ru' or lang or 'en')
  U.retongue()
  if S.Map then S.Map.forget() end -- the names over the kept picture are in the other language
  if ctx and ctx.storage then pcall(function() ctx.storage:write(LANG, S.lang) end) end
  U.page, S.said = 1, nil -- what was said was said in the other language
end
-- eleven seconds more from this moment, thirty at most for one call (docs, section 2); it takes no number
local function alive() local b = ctx and ctx.budget; if b and b.extend then pcall(b.extend, b) end end

local function later(fn, ms)
  if not (ctx and ctx.after) then return false end
  local ok, r, e = pcall(function() return ctx:after(ms or 30, fn) end)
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
local function needed()
  local top = U.stack[#U.stack]
  local need = top and U.heavy[top[1]]
  if need then return need() end
end
-- Quiet work: the screen already shows something fit to look at and answers taps; the better picture is made step by
-- step behind it, and one redraw at the end shows it. Every step asks anew what is needed: the player may have moved on
local calm = false
local drawing = false -- inside on_draw
local function quietly()
  if calm then return end
  local function go()
    calm = false
    if U.busy then return end
    local work, word, quiet = needed()
    if not work then return end
    if not quiet or quiet == 'now' then U.prepare(); U.redraw(); return end
    alive()
    S.room() -- the pieces leave much garbage, and nobody waits now
    local ok, err = S.Log.call('timer ' .. tostring(word), work)
    if ok and quiet == 'spare' then
      -- nothing on the screen has changed: the next piece, and no new frame
      if needed() then quietly() end
      return
    end
    if not ok then
      if S.short(err) then S.relief(); U.prepare() else S.err = err; S.note(tostring(err)) end
      U.redraw()
    elseif needed() then quietly()
    else U.redraw() end
  end
  calm = true
  -- the first wait lets the frame of the swipe go out before the work begins
  if not later(go, 60) then go() end
end
function U.prepare()
  if U.busy then return end
  local work, word, quiet = needed()
  -- what the next frame shows is made before it, in the call of the tap; a layer cannot be drawn on in on_draw, so
  -- there it waits for a timer like any long work
  if quiet == 'now' and not drawing then
    local ok, err = S.again('make ' .. tostring(U.stack[#U.stack][1]), work)
    if not ok then S.err = err; S.note(tostring(err)); return end
    work, word, quiet = needed()
  end
  if not work then return end
  if quiet and quiet ~= 'now' then return quietly() end
  local function go()
    alive()
    if not U.busy then return end
    local ok, err = S.Log.call('timer ' .. tostring(word), work)
    U.busy, U.busyGo = nil, nil
    -- the steps of a picture hang together: when the memory is short it is begun anew, once
    if not ok and S.short(err) and not anew then anew = true; S.relief(); U.prepare(); U.redraw(); return end
    if ok then anew = nil end
    if not ok then S.err = err; S.note(tostring(err))
    else
      -- work in steps (a picture without layers): the next step goes straight after this one, the word stands as it is
      U.prepare()
      if U.busy == word then return end
    end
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
      local age = Hero.age()
      if age == 17 then S.news({ 'Вам семнадцать. Вы живёте с родителями: {1}.', 'You are seventeen. You live with your parents: {1}.' }, id, Town.pair(st.towns[id]))
      else S.news({ 'Жизнь начинается с этого дня: {1}.', 'The story begins on this day: {1}.' }, id, Town.pair(st.towns[id])) end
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
      alive()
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
  local t0 = S.Log.clock()
  S.measure()     -- while the memory is empty
  S.Fit.start()
  local ok, s = pcall(function() return ctx.storage:read(LANG) end)
  s = ok and type(s) == 'string' and s:match('^%a%a')
  if not s then -- the player has not chosen: the language of the reader if the game has it, else English
    local there, l = pcall(function() return ctx.i18n.locale end)
    s = there and type(l) == 'string' and l:match('^%a%a')
  end
  S.tongue(s or 'en')
  S.Log.start()   -- before the first screen: the file of the last session is read before anything is written
  U.home('start')
  S.Log.took('open', t0)
end
function on_draw(a, b)
  local glass = b or a
  local g = S.Fit.on(glass)
  local t0, at = S.Log.clock(), U.stack[#U.stack]
  S.Log.counted()
  alive()
  local function prepare() if not U.busy then U.prepare() end end
  drawing = true
  local ok, err = S.again('prepare', prepare)
  if ok then ok, err = S.again('draw', function() prepare(); U.draw(g) end) end
  drawing = false
  if not ok then g:clear(0); pcall(function() g:text(8, 8, 'ERR', { font = U.font(20) }); g:text_box(8, 40, 464, 700, tostring(err), { font = U.font(16) }) end); S.err = err end
  S.Fit.close(glass)
  S.Log.frame(at and at[1] or '-', t0)
end
local downX, downY
function on_input(c, e)
  if not e then e = c else ctx = c or ctx end
  S.Log.counted()
  alive()
  local done = true
  local ok, err = S.Log.call('input', function()
    if e.type == 'key' then
      -- Back answers when it is let go: only then the reader looks at the answer, and "no" on the outermost screen
      -- closes the game (on_leave keeps the life). The other keys work when pressed
      if e.phase and e.phase ~= (e.key == 'back' and 'up' or 'down') then return end
      done = U.key(e.key)
      if done == false and e.key == 'back' then return end
    elseif e.type == 'pointer' and e.phase == 'down' then downX, downY = S.Fit.touch(e.x or 0, e.y or 0); return
    elseif e.type == 'pointer' and e.phase == 'up' or e.type == 'touch' then
      local x, y = S.Fit.touch(e.x or 0, e.y or 0)
      if not downX and e.down_x then downX, downY = S.Fit.touch(e.down_x, e.down_y or e.y or 0) end
      local u, v = x - (downX or x), y - (downY or y)
      downX, downY = nil, nil
      if S.genTap then S.genTap() elseif U.busy then U.busyGo()
      elseif not U.swipe(u, v) then U.tap(x, y) end
    else
      if e.phase == 'cancel' then downX, downY = nil, nil end -- the system took the touch: no "up" comes
      return
    end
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
  S.Log.counted()
  local ok = not (S.st and S.st.hero) or S.st.hero.dead or S.save()
  S.Log.leave()
  return ok
end
