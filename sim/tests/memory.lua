-- Memory over a long life and between lives, on the built package (SIM_PKG=sim/pkg).
--   1. A new life lets the old world go: nothing reachable (weak tables skipped, as the collector does) leads to the
--      old state, hero or towns.
--   2. After N lived years every screen is opened; what stays after drawing and a collection must be under MEM_MAX.
--      The figure is the reader's only under its Lua (32-bit integers): tri/lua55 sim/tests/memory.lua [years]
--   lua5.4 sim/tests/memory.lua [years]   (years 10 by default)
--   LOADSAVE=file: instead of living, read a life written by bots.lua SAVEOUT=prefix (rich, long lives weigh most)
local YEARS = tonumber(arg and arg[1]) or 10
_G.__cg, collectgarbage = collectgarbage, nil -- the reader has no collectgarbage: the game must do without it, as in ui.lua
local MEM_MAX = tonumber(os.getenv('MEM_MAX')) or 3800
local files = {}
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, files = files, seed = 9 })
files['simlang.txt'] = os.getenv('LANGX') or 'ru'
dofile(os.getenv('SIM_PKG') .. '/index.lua'); on_load(fake)
local S = Sim
local cg = _G.__cg or collectgarbage
local fails = 0
local function check(ok, text) if not ok then fails = fails + 1; print('FAIL ' .. text) end end
local function turn() for _ = 1, 200 do if fake.turn() <= 0 then break end end end
turn()
local function start(seed)
  S.st = nil; S.Create.reroll(); S.Create.p.age = 17
  S.begin(1905, 2, S.Create.p, nil, tostring(seed), 1); turn()
end
-- a plain routine: work if there is work, eat, sleep, answer every page with its first button
local function live(days)
  local st, A = S.st, S.A
  local function try(id, x) local a = A.by[id]; if a then pcall(A.run, a, nil, x) end end
  for d = 1, days do
    local h = st.hero
    h.dead = nil; h.health = math.max(h.health, 60); h.jail = nil; h.army = nil
    if not h.job and d % 7 == 0 then for i = 1, #S.Hero.town().plots do if pcall(A.run, A.by.apply, i) then break end end end
    if h.food < 40 then try('meal') end
    if d % 5 == 0 then try('drink') end
    if h.job then try('shift') end
    local d0 = st.day
    S.Day.one()
    if st.day == d0 then try('sleep_home'); if st.day == d0 then try('sleep_out') end end
    turn()
    for _ = 1, 5 do
      if S.Scene.waiting() == 0 then break end
      S.U.home('scene'); pcall(on_draw, fake, canvas)
      local hk = S.U.hits[1]
      if hk then pcall(hk[5], hk[1] + 1, hk[2] + 1) end
      turn()
      if S.Scene.waiting() > 0 and S.U.stack[#S.U.stack][1] == 'scene' then table.remove(st.scenes, 1) end
    end
  end
end
local function rest()
  canvas:clear()
  local file = S.bankMode == 'whole' and (S.bankBytes or 0) or (fake.package:size((S.ru and 'ru' or 'en') .. '.txt') or 0)
  cg('collect'); return cg('count') // 1 - file // 1024
end

-- 1. the old world after a new life, and after a saved life is read over the one in play
local function mark()
  local old = setmetatable({}, { __mode = 'k' })
  old[S.st] = 'st'; old[S.st.hero] = 'hero'
  for i, t in ipairs(S.st.towns) do old[t] = 'town ' .. i end
  return old
end
local function kept(old, what)
  local seen, q, qi = {}, {}, 1
  local function add(x, p) local tx = type(x); if (tx == 'table' or tx == 'function' or tx == 'thread') and not seen[x] then seen[x] = p; q[#q + 1] = x end end
  add(S, 'S'); add(_G, 'G'); add(debug.getregistry(), 'REG')
  local n = 0
  while q[qi] do
    local v = q[qi]; qi = qi + 1
    local p = seen[v]
    if old[v] then n = n + 1; if n <= 5 then check(false, 'the old ' .. old[v] .. ' is kept by ' .. p .. ' (' .. what .. ')') end end
    if type(v) == 'table' then
      local mt = getmetatable(v)
      local mode = mt and rawget(mt, '__mode') or ''
      for k, x in next, v do
        if not mode:find('k') then add(k, p .. '[k]') end
        if not mode:find('v') then add(x, p .. '.' .. tostring(k)) end
      end
      if mt then add(mt, p .. '<mt>') end
    elseif type(v) == 'function' then
      local i = 1
      while true do local name, x = debug.getupvalue(v, i); if not name then break end; add(x, p .. '^' .. name); i = i + 1 end
    end
  end
  print('old world ' .. what .. ': ' .. n .. ' objects kept')
end
start(7919); live(336)
local old = mark()
start(15838)
kept(old, 'after a new life')
live(60); S.save()
old = mark()
check(S.load(), 'the save is read back'); turn()
kept(old, 'after a load')
old = nil

-- 2. a long life, then every screen
local k0 = rest()
if os.getenv('LOADSAVE') then
  -- a life written by bots.lua SAVEOUT: the game reads it as it would its own file
  local f = assert(io.open(os.getenv('LOADSAVE'))); local s = f:read('a'); f:close()
  files['sim.txt'], files['simb.txt'] = s .. '\n#999999', nil
  check(S.load(), 'the save is read'); turn()
  S.st.hero.dead = nil
else
  live(YEARS * 336)
end
local h = S.st.hero
local k1 = rest()
print(string.format('%s: age %d, people %d, diary %d lines, save %d KB; memory %d KB at the start, %d KB after',
  os.getenv('LOADSAVE') and 'saved life' or YEARS .. ' years', S.Hero.age(), #h.pp, #(S.st.diary or {}), #S.dump(S.st) // 1024, k0, k1))
local names, res, worst, where = {}, {}, 0, ''
for nm in pairs(S.U.screens) do names[#names + 1] = nm end
table.sort(names)
for _, nm in ipairs(names) do
  if not ({ scene = 1, dead = 1, creator = 1, start = 1 })[nm] then
    S.U.home(nm)
    local ok, e = pcall(on_draw, fake, canvas)
    if ok then
      local k = rest(); res[#res + 1] = { nm, k }
      if k > worst then worst, where = k, nm end
    end
    S.U.home('map'); pcall(on_draw, fake, canvas)
  end
end
table.sort(res, function(a, b) return a[2] > b[2] end)
local top = {}
for i = 1, 5 do if res[i] then top[#top + 1] = res[i][1] .. ' ' .. res[i][2] end end
print(#res .. ' screens; most memory: ' .. table.concat(top, ', '))
if math.maxinteger == 0x7fffffff then check(worst <= MEM_MAX, string.format('memory %d KB on %s, over %d KB', worst, where, MEM_MAX)) end
check(#(S.st.diary or {}) <= 200, 'the diary has ' .. #(S.st.diary or {}) .. ' lines')
print(fails == 0 and 'memory OK' or ('memory: ' .. fails .. ' failures'))
if fails > 0 then os.exit(1) end
