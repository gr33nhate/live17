-- The game's code may make no global of its own and may not read one that does not exist: a forgotten `local`
-- keeps whatever it holds (a hero, a world) for the whole session, and a misspelt name reads nil without a word.
-- Only the code of the package is watched (the tests make globals of their own). A fault stops the test at once.
--   dofile('sim/tests/strict.lua')   before the package is loaded
local MAY_SET = { Sim = true, ctx = true }
local MAY_MISS = { ctx = true, collectgarbage = true }   -- the reader has no collectgarbage; ctx comes with on_load
local function game(level)
  local info = debug.getinfo(level, 'S')
  return info and (info.source:find('index%.lua$') or info.source:find('/c%d+%.lua$') or info.source:find('sim/src/', 1, true))
end
local function stop(what, name)
  io.stderr:write('STRICT: the game ' .. what .. ' the global "' .. tostring(name) .. '"\n' .. debug.traceback('', 3) .. '\n')
  os.exit(3)
end
setmetatable(_G, {
  __newindex = function(t, k, v)
    if game(3) and not MAY_SET[k] and not (type(k) == 'string' and k:find('^on_')) then stop('makes', k) end
    rawset(t, k, v)
  end,
  __index = function(_, k)
    if game(3) and not MAY_MISS[k] then stop('reads the missing', k) end
  end,
})
