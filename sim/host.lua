-- The simulator in the debug emulator: one command a line on the input, the screen as JSON on the output.
--   lua5.4 sim/host.lua [folder for saves] [src]     src: run the sources instead of the built package
local dir, src = arg[1] or '.sim_sd', arg[2] == 'src'
local read, write, hook, clock = io.read, io.write, debug.sethook, os.clock
local fake, canvas = dofile('sim/tests/fake.lua')({ dir = dir, timers = false, images = false })
fake.clock.millis = function() return math.floor(clock() * 100000) end
local function boot()
  Sim = nil
  if src then
    local list = {}
    for f in io.popen('ls sim/src/*.lua'):lines() do list[#list + 1] = f end
    table.sort(list)
    for _, f in ipairs(list) do dofile(f) end
    ctx = fake
  else dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua') end
  on_load(fake)
end
boot()
local function esc(s) return (tostring(s):gsub('[\\"%c]', function(c) return c == '\\' and '\\\\' or c == '"' and '\\"' or string.format('\\u%04x', c:byte()) end)) end
local function screen(work)
  local steps = 0
  hook(function() steps = steps + 1000 end, '', 1000)
  on_draw(fake, canvas)
  hook()
  local out = {}
  for _, op in ipairs(canvas.ops()) do
    local t = {}
    for k, v in ipairs(op) do t[k] = type(v) == 'number' and string.format('%d', v // 1) or '"' .. esc(v) .. '"' end
    out[#out + 1] = '[' .. table.concat(t, ',') .. ']'
  end
  local S = Sim
  local h = S.st and S.st.hero
  local top = S.U.stack[#S.U.stack]
  local who = ''
  if h then
    local ok, age = pcall(S.Hero.age)
    local t = S.st.towns[h.town]
    who = string.format('%s лет, %s; здоровье %d, силы %d, сытость %d, настроение %d; умение %d, образование %d; %s; %s',
      ok and age or '?', S.Town and t and esc(S.Town.name(t)) or '?', h.health or 0, h.energy or 0, h.food or 0, h.mood or 0,
      h.skill or 0, h.edu or 0, h.job and 'есть работа' or 'без работы', h.home and 'есть жильё' or 'без жилья')
    if h.dead then who = 'умер' end
  end
  return string.format('{"screen":"%s","gc":%d,"draws":%d,"work":%d,"paint":%d,"day":%d,"year":%d,"cash":%d,"bank":%d,"who":"%s","err":"%s","saveFailed":%s,"ops":[%s]}', top and top[1] or '', collectgarbage('count') // 1,
    canvas.issued(), work, steps, S.st and S.st.day or 0, S.st and (S.st.y0 or 0) + S.st.day // 336 or 0, h and h.cash or 0, h and h.bank or 0, who, esc(S.err or ''), tostring(S.saveError == true), table.concat(out, ','))
end
while true do
  local line = read('l')
  if not line or line == 'QUIT' then break end
  local cmd, a, b, c, d = line:match('^(%S+)%s*(%S*)%s*(%S*)%s*(%S*)%s*(%S*)')
  local steps = 0
  hook(function() steps = steps + 1000 end, '', 1000)
  if cmd == 'CLICK' then
    -- the finger goes down where the drag began and comes up where it ended
    if tonumber(c) then on_input(fake, { type = 'pointer', phase = 'down', x = tonumber(c), y = tonumber(d) }) end
    on_input(fake, { type = 'pointer', phase = 'up', x = tonumber(a), y = tonumber(b) })
  elseif cmd == 'KEY' then on_input(fake, { type = 'key', key = a, phase = 'down' }); on_input(fake, { type = 'key', key = a, phase = 'up' })
  elseif cmd == 'RELOAD' then if on_leave() then boot() end
  elseif cmd == 'EVAL' then local f, e = load(line:sub(6)); if f then local ok, er = pcall(f); if not ok then Sim.err = er end else Sim.err = e end
  elseif Sim.st and Sim.st.hero and not Sim.st.hero.dead then
    local S, h = Sim, Sim.st.hero
    -- the test buttons: money moves through the till, so the sum of all accounts stays as it was
    if cmd == 'CASH' then
      local c = (tonumber(a) or 100) * 100
      if c >= 0 then S.pay('world', 'hero', c, 'gift') else S.pay('hero', 'world', math.min(-c, h.cash), 'gift') end
    elseif cmd == 'LIVE' then
      -- ordinary days, as the "Day" button lives them (work, food, a bed); "safe": fed and healthy every morning
      -- pages that wait for a choice would stop the days: they are passed over and counted
      local safe, skipped, d0, stopped = b == 'safe', 0, S.st.day, nil
      for _ = 1, tonumber(a) or 7 do
        if h.dead then break end
        local q = S.st.scenes
        if q and q[1] then skipped = skipped + #q; S.st.scenes = {} end
        if S.Body then S.Body.stop = nil end
        if safe then h.food = math.max(h.food, 70); h.health = S.Hero.top(); h.ill = nil; h.ail = nil; h.inj = nil; h.mood = math.max(h.mood, 50) end
        local day = S.st.day
        S.Day.one()
        if S.st.day == day and not h.dead then S.A.run(S.A.by.sleep_out) end -- the day must end, whatever held it
        -- without the safety net the days stop at news the player has to act on, as the Week button does
        local why = S.Body and S.Body.stop
        if not safe and why and why ~= '' and not h.dead then stopped = why; break end
      end
      if h.dead then S.forget(); S.U.home('dead')
      else
        -- the screens under the top one stay, with what they were opened for (a plot, a person)
        S.save()
        local top = (S.U.stack[#S.U.stack] or { 'hero' })[1]
        if top == 'scene' or top == 'dead' or top == 'start' or #S.U.stack == 0 then S.U.home('hero') else S.U.page = 1 end
        S.note(string.format('Проверка: прожито дней %d, пропущено сцен %d.', S.st.day - d0, skipped) .. (stopped and ' Остановка: ' .. stopped or ''))
      end
    elseif cmd == 'HEAL' then h.health, h.energy, h.food, h.mood, h.clean, h.ill = S.Hero.top(), 100, 100, 100, 100, nil
    elseif cmd == 'SKILL' then h.skill = math.min(100, h.skill + (tonumber(a) or 10))
    elseif cmd == 'EDU' then h.edu = math.min(3, h.edu + 1)
    elseif cmd == 'FAME' then h.fame = h.fame or {}; h.fame[h.town] = (h.fame[h.town] or 0) + (tonumber(a) or 10)
    elseif cmd == 'GO' and S.U.screens[a] then S.U.home(a)
    elseif cmd == 'SAVE' then S.save()
    elseif cmd == 'CHEAT' then
      -- read anew each time, so the buttons can be changed without a restart
      local r = dofile('sim/cheats.lua').run(a, b)
      if S.st and S.st.hero and not S.st.hero.dead then S.save() end
      S.note('Проверка: ' .. r); io.stderr:write('CHEAT ', a, ': ', r, '\n')
    end
  end
  hook()
  write(screen(steps), '\n'); io.flush()
end
