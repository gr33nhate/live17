-- The simulator in the debug emulator: one command a line on the input, the screen as JSON on the output.
--   lua5.4 sim/host.lua [folder for saves] [src]     src: run the sources instead of the built package
local dir, src = arg[1] or '.sim_sd', arg[2] == 'src'
local read, write, hook, clock = io.read, io.write, debug.sethook, os.clock
local fake, canvas = dofile('sim/tests/fake.lua')({ dir = dir, timers = false })
fake.clock.millis = function() return math.floor(clock() * 100000) end
local function boot()
  Sim = nil
  if src then
    local list = {}
    for f in io.popen('ls sim/src/*.lua'):lines() do list[#list + 1] = f end
    table.sort(list)
    for _, f in ipairs(list) do dofile(f) end
    ctx = fake
  else dofile('sim/pkg/index.lua') end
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
  return string.format('{"screen":"%s","gc":%d,"draws":%d,"work":%d,"paint":%d,"day":%d,"cash":%d,"err":"%s","ops":[%s]}', top and top[1] or '', collectgarbage('count') // 1,
    canvas.issued(), work, steps, S.st and S.st.day or 0, h and h.cash or 0, esc(S.err or ''), table.concat(out, ','))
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
  elseif cmd == 'KEY' then on_input(fake, { type = 'key', key = a, phase = 'down' })
  elseif cmd == 'RELOAD' then pcall(on_leave); boot()
  elseif cmd == 'EVAL' then local f, e = load(line:sub(6)); if f then local ok, er = pcall(f); if not ok then Sim.err = er end else Sim.err = e end
  elseif cmd == 'CASH' and Sim.st and Sim.st.hero then Sim.pay('world', 'hero', (tonumber(a) or 100) * 100, 'gift')
  elseif cmd == 'DAYS' and Sim.st and Sim.st.hero then
    for _ = 1, tonumber(a) or 7 do if not Sim.st.hero.dead then Sim.Hero.fx({ food = 100 }); Sim.Hero.night('home') end end
  end
  hook()
  write(screen(steps), '\n'); io.flush()
end
