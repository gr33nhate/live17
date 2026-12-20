-- A line reader on the device keeps the file outside the Lua heap. In Lua 5.5
-- read('a') may already use an external string. Probe the actual VM before
-- discounting any bytes for the emulated package in tests/pkg.lua.
local gc = collectgarbage or _G.__cg
local f = assert(io.tmpfile())
assert(f:write(string.rep('x',65536)))
assert(f:seek('set'))
gc('collect')
local before = gc('count')
local data = f:read('a')
gc('collect')
local counted = gc('count') - before > 32
assert(#data == 65536)
f:close()
print('Lua heap',_VERSION,'pointer bytes',string.packsize('T'),'integer bytes',string.packsize('j'),
  counted and 'file buffers counted' or 'file buffers external')
local sizes = {}
local function heap(S,fake)
  local name = S.ru and 'ru.txt' or 'en.txt'
  local bytes = 0
  if counted and S.bankMode then
    sizes[name] = sizes[name] or fake.package:size(name)
    sizes.decks = sizes.decks or fake.package:size('decks.txt') or 0
    bytes = sizes[name] + (S.decksOpen and sizes.decks or 0)
  end
  gc('collect')
  return math.floor(gc('count')-bytes/1024)
end

-- Device budget on 32-bit pointers. A 64-bit Mac built with LUA_32BITS still
-- has eight-byte pointers. On that host guard against regression from 0.33.0
-- measured with these same scripts. MEM_MAX always overrides both checks.
local function limit(test)
  local fixed = tonumber(os.getenv('MEM_MAX'))
  if fixed then return fixed end
  if string.packsize('T') == 4 then return 3800 end
  if math.maxinteger == 0x7fffffff then
    return test == 'ui' and 4156 or 4092
  end
end
return heap, limit
