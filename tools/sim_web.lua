-- tools/sim_web.lua: LifeSim (sim/pkg) in the browser page (web/app.js), run by Lua 5.4 in WebAssembly.
-- The page mounts the files at the same paths as in the repository and the saves in /sd; it calls L17handle with one
-- command (CLICK x y, DRAG x1 y1 x2 y2, KEY up|down, BACK, DRAW, LEAVE, CHEAT cash|energy) and gets the screen as JSON.
local WEB = rawget(_G, 'L17WEB')
local fake, canvas = dofile('sim/tests/fake.lua')({ dir = rawget(_G, 'L17SD') or '/sd', timers = false, images = false })
local t0 = os.time()
fake.clock.millis = function() return math.floor(os.clock() * 1000) + 1000 * ((os.time() - t0) % 100000) end
-- every save also goes to the browser's storage, with the bytes outside ASCII written as %XX
local write, remove = fake.storage.write, fake.storage.remove
fake.storage.write = function(self, k, v)
  if WEB and not WEB.saved(k, (tostring(v or ''):gsub('[%%\128-\255]', function(c) return string.format('%%%02X', c:byte()) end))) then return false end
  return write(self, k, v)
end
fake.storage.remove = function(self, k) local ok = remove(self, k); if WEB then WEB.removed(k) end; return ok end
local left = false
fake.quit = function() left = true end
ctx = fake
dofile('sim/pkg/index.lua')
on_load(fake)

local function esc(s) return (tostring(s):gsub('[\\"%c]', function(c) return c == '\\' and '\\\\' or c == '"' and '\\"' or string.format('\\u%04x', c:byte()) end)) end
local function screen()
  on_draw(fake, canvas)
  local out = {}
  for _, op in ipairs(canvas.ops()) do
    local t = {}
    for k, v in ipairs(op) do t[k] = type(v) == 'number' and string.format('%d', v // 1) or '"' .. esc(v) .. '"' end
    out[#out + 1] = '[' .. table.concat(t, ',') .. ']'
  end
  return string.format('{"left":%s,"film":false,"ops":[%s]}', tostring(left), table.concat(out, ','))
end

local function handle(line)
  local cmd, a, b, c, d = line:match('^(%S+)%s*(%S*)%s*(%S*)%s*(%S*)%s*(%S*)')
  left = false
  if cmd == 'CLICK' then
    -- as in the debug emulator (sim/host.lua): a tap is the finger coming up
    on_input(fake, { type = 'pointer', phase = 'up', x = tonumber(a) or 0, y = tonumber(b) or 0 })
  elseif cmd == 'DRAG' then
    on_input(fake, { type = 'pointer', phase = 'down', x = tonumber(a) or 0, y = tonumber(b) or 0 })
    on_input(fake, { type = 'pointer', phase = 'up', x = tonumber(c) or 0, y = tonumber(d) or 0 })
  elseif cmd == 'KEY' or cmd == 'BACK' then
    on_input(fake, { type = 'key', key = cmd == 'BACK' and 'back' or a, phase = 'down' })
  elseif cmd == 'LEAVE' then
    if on_leave then on_leave(fake) end
    return ''
  elseif cmd == 'CHEAT' then
    -- the page's test buttons: money comes through the till, so the accounts of the world still add up
    local S = Sim
    local h = S.st and S.st.hero
    if h and not h.dead then
      if a == 'cash' then S.pay('world', 'hero', 25000, 'gift')
      elseif a == 'energy' then h.energy, h.food = 100, math.max(h.food, 80) end
      S.save()
    end
  end
  return screen()
end
_G.L17handle = handle
