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
dofile('sim/tests/strict.lua')
dofile(os.getenv('SIM_PKG') .. '/index.lua'); on_load(fake)
local S = Sim
local cg = _G.__cg or collectgarbage
local fails = 0
local function check(ok, text) if not ok then fails = fails + 1; print('FAIL ' .. text) end end
local function turn() for _ = 1, 200 do if fake.turn() <= 0 then break end end end
turn()
local function start(seed)
  S.st = nil; S.Create.reroll(); S.Create.p.age = 17
  S.begin(1905, tonumber(os.getenv('PLACE')) or 2, S.Create.p, nil, tostring(seed), tonumber(os.getenv('NATIONS')) or 1); turn()
end
-- a plain routine: work if there is work, eat, sleep, answer every page with its first button
local function live(days)
  local st, A = S.st, S.A
  local function try(id, x) local a = A.by[id]; if a then A.run(a, nil, x) end end
  for d = 1, days do
    local h = st.hero
    h.dead = nil; h.health = math.max(h.health, 60); h.jail = nil; h.army = nil
    if not h.job and d % 7 == 0 then
      for _, job in ipairs(S.Hero.vacancies(S.Hero.town())) do if A.run(A.by.apply, nil, job) then break end end
    end
    if h.food < 40 then try('meal') end
    if d % 5 == 0 then try('drink') end
    if h.job then try('shift') end
    local d0 = st.day
    S.Day.one()
    if st.day == d0 then try('sleep_home'); if st.day == d0 then try('sleep_out') end end
    turn()
    for _ = 1, 5 do
      if S.Scene.waiting() == 0 then break end
      S.U.home('scene'); on_draw(fake, canvas)
      local hk = S.U.hits[1]
      if hk then hk[5](hk[1] + 1, hk[2] + 1) end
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
-- a screen as the player sees it: the work the reader does over timers (drawing a town) is finished first, and a
-- screen that fails is told apart (on_draw itself never fails: the shell shows the error instead)
local function show(nm, arg)
  if arg ~= nil then S.U.go(nm, arg) else S.U.home(nm) end
  for _ = 1, 50 do on_draw(fake, canvas); if not S.U.busy then break end; turn() end
  S.err = nil
  on_draw(fake, canvas)
  if arg ~= nil then check(not S.err and not S.U.busy, nm .. ' ' .. tostring(S.err)) end
  return S.err == nil and not S.U.busy, S.err
end
-- every screen is opened first, so that every cache that remembers the world is filled
local function every()
  for nm in pairs(S.U.screens) do
    if not ({ scene = 1, dead = 1, creator = 1, start = 1 })[nm] then show(nm) end
  end
  if S.U.screens.trip and S.st.towns[2] then show('map'); show('trip', S.st.hero.town == 1 and 2 or 1) end
  show('map'); canvas:clear()
end
start(7919); live(336); every()
local old = mark()
start(15838)
kept(old, 'after a new life')
live(60); every(); S.save()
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
local failed = {}
for _, nm in ipairs(names) do
  if not ({ scene = 1, dead = 1, creator = 1, start = 1 })[nm] then
    if show(nm) then
      local k = rest(); res[#res + 1] = { nm, k }
      if k > worst then worst, where = k, nm end
    else failed[#failed + 1] = nm end
    show('map')
  end
end
-- the screens that are about something: every building of this town (from outside and inside), every way of
-- going, the way to every other town
do
  local t = S.Hero.town()
  local args = {}
  for i = 1, #t.plots do
    if S.Town.at(t, i) then args[#args + 1] = { 'spot', i }; args[#args + 1] = { 'house', { t = t.id, i = i } } end
  end
  for _, c in ipairs(S.A.CATS or {}) do args[#args + 1] = { 'cat', c[1] } end
  for id = 1, #S.st.towns do if id ~= t.id then args[#args + 1] = { 'trip', id } end end
  local n = 0
  for _, a in ipairs(args) do
    if show(a[1], a[2]) then
      n = n + 1
      local k = rest()
      if k > worst then worst, where = k, a[1] .. ' ' .. (type(a[2]) == 'table' and a[2].i or tostring(a[2])) end
      if k > (res.argTop or 0) then res.argTop, res.argWhere = k, a[1] end
    else failed[#failed + 1] = a[1] .. ':' .. (type(a[2]) == 'table' and a[2].i or tostring(a[2])) end
    show('map')
  end
  print(n .. ' screens about something; most memory ' .. (res.argTop or 0) .. ' KB (' .. tostring(res.argWhere) .. ')')
end
-- the screens that need what they are about (a building, a person, a deal) are opened from the game itself by crawl.lua
if #failed > 0 then print(#failed .. ' screens need an argument: ' .. table.concat(failed, ' ')) end
table.sort(res, function(a, b) return a[2] > b[2] end)
local top = {}
for i = 1, 5 do if res[i] then top[#top + 1] = res[i][1] .. ' ' .. res[i][2] end end
print(#res .. ' screens; most memory: ' .. table.concat(top, ', '))
if math.maxinteger == 0x7fffffff then check(worst <= MEM_MAX, string.format('memory %d KB on %s, over %d KB', worst, where, MEM_MAX)) end
check(#(S.st.diary or {}) <= 200, 'the diary has ' .. #(S.st.diary or {}) .. ' lines')
print(fails == 0 and 'memory OK' or ('memory: ' .. fails .. ' failures'))
if fails > 0 then os.exit(1) end
