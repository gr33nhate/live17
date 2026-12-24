-- Code read from the card at the call (tools/overlay.py, sim/build.py). An app is promised 2 MB of memory and the
-- whole code takes 2.5 MB, so the functions that a common day does not need lie in files of their own.
-- S.cold(id) is what stays in their place: id = file * 256 + number in the file.
local S = Sim
local read = ...            -- index.lua: runs a file of the package; a cold file fails on purpose, so it can be read again
S.coldEnv = {}              -- the locals of its module that a cold file asks for
local have, again = {}, nil -- the files in memory; can this host read a file twice?
local count, evicting = 0, false
-- A computer's pointers are twice as long:
-- the same game takes 1.45 times as much there
local ok, bytes = pcall(string.packsize, 'T')
S.WIDE = ok and bytes == 8 and 145 or 100
-- The bars for a heap of so many KB. Lua does not count what the blocks themselves take, some 300 KB of 2048,
-- and a bigger heap has more blocks: the bars grow with it.
function S.pool(kb)
  local function at(n) return n * kb // 2048 * S.WIDE // 100 end
  S.POOL = kb
  S.COLD, S.HARD = at(1280), at(1420)               -- cold files go back; only the last one stays
  S.FULL, S.GAP = at(1420), 150 * S.WIDE // 100     -- S.room: a big buffer may not fit
  S.LAST, S.SLACK = at(1520), 80 * S.WIDE // 100    -- no bar goes above LAST; garbage allowed before the next look
  S.ONE = 60 * S.WIDE // 100                        -- a cold file in memory
  if S.U then S.U.TIGHT = at(1470) end
end
S.pool(2048)
-- The studio gives an app 2 MB, the reader gives more, and there the code can stay once it is read. Nobody tells how
-- much, so strings are piled up until one fails or there is as much as the game can use
function S.measure()
  local MOST, PIECE, pile = 4600 * S.WIDE // 100, 48, {}
  S.collect()
  local kb = S.memKB()
  -- the pieces are counted here: ctx.gc:count of the reader leaves long strings out
  while kb < MOST and pcall(function() pile[#pile + 1] = string.rep(' ', PIECE * 1024) end) do kb = kb + PIECE end
  pile = nil
  S.collect()
  S.pool(S.clamp(kb * 100 // S.WIDE, 2048, 4600))
end
S.coldReads = 0
S.hits = {}                 -- calls by function, only in a build with SIM_PROFILE=1

-- The files called longest ago go first; the last few stay, or two files that call each other would be read in turns
local function drop(keep, kb)
  while count > keep and kb > 0 do
    local old
    for k, t in pairs(have) do if not old or t.at < have[old].at then old = k end end
    have[old] = nil
    count, kb = count - 1, kb - S.ONE
  end
end
-- fresh: the garbage has just been collected
local rest = 0 -- in use after the last look: the bar stays above it, or every read would ask for a collection
function S.coldTrim(limit, fresh)
  limit = limit or S.COLD
  local bar = limit
  if not fresh and limit > 0 then bar = S.clamp(rest + S.SLACK, limit, S.LAST) end
  if not again or count == 0 or evicting or S.memKB() <= bar then return end
  evicting = true
  if not fresh then S.collect() end
  local kb = S.memKB()
  if kb > limit then drop(limit == 0 and 0 or kb > S.HARD and 1 or fresh and 2 or 4, kb - limit); S.collect() end
  rest = S.memKB()
  evicting = false
end
local function fetch(file)
  S.ov = nil
  local _, err = read(file)
  local t = S.ov
  S.ov = nil
  return t, err
end
local function load(file)
  if again == nil then again = fetch(0) ~= nil and fetch(0) ~= nil end
  S.coldTrim()
  local b = ctx and ctx.budget
  if b and b.extend then pcall(b.extend, b, 4000) end
  local t, err = fetch(file)
  if not t and again then drop(0, 1 << 20); S.collect(); t, err = fetch(file) end
  if not t then error('cannot read c' .. file .. ': ' .. tostring(err), 0) end
  S.coldReads = S.coldReads + 1
  have[file], t.at = t, 0
  count = count + 1
  return t
end
function S.cold(id)
  return function(...)
    local t = have[id >> 8] or load(id >> 8)
    t.at = S.coldReads
    return t[id & 255](...)
  end
end
