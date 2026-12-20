-- Count the full Lua heap including any buffered text and data blocks.
-- No subtraction for the emulated SD card or the package reader.
local gc = collectgarbage or _G.__cg
print('Lua heap',_VERSION,'pointer bytes',string.packsize('T'),'integer bytes',string.packsize('j'))
local function heap()
  gc('collect')
  return math.floor(gc('count'))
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
