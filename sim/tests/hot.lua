-- Which functions a common day calls: makes sim/hot.txt, the list of what stays in memory (tools/overlay.py).
--   SIM_PROFILE=1 SIM_PKG=<dir> python3 sim/build.py
--   SIM_HOT=none SIM_REPORT=<report> SIM_PKG=<dir2> python3 sim/build.py        the list of functions and their sizes
--   SIM_REPORT=<report> SIM_PKG=<dir> lua5.4 sim/tests/hot.lua 140 > sim/hot.txt        140: KB of code to keep
-- <dir> and <dir2> are two empty folders.
-- A line is  <group> TAB <module> <function>. "stay": in memory. Functions called while the modules load must stay; the
-- rest are ranked by how often a day and the main screens need them for a byte of their code, until the size is
-- reached. The other groups say what lies together in a file: the screen (or the day) that needs a function most.
local KEEP = (tonumber(arg and arg[1]) or 200) * 1000
local pkg = os.getenv('SIM_PKG')
local size = {}
for line in assert(io.open(os.getenv('SIM_REPORT') or pkg .. '/report.tsv')):lines() do
  local m, k, n = line:match('^(.-)\t(.-)\t(%d+)\t')
  size[m .. ' ' .. k] = tonumber(n)
end
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = 9 })
fake.files['simlang.txt'] = 'ru'
dofile(pkg .. '/index.lua')
local events, must, where, total, calls = {}, {}, {}, {}, {}
-- label: what the player was doing; a function lies in the file of what needs it most
local function call(label, fn, ...)
  if Sim then Sim.hits = {} end
  fn(...)
  total[label] = (total[label] or 0) + 1
  for k, n in pairs(Sim.hits) do
    events[k], calls[k] = (events[k] or 0) + 1, (calls[k] or 0) + n
    where[k] = where[k] or {}
    where[k][label] = (where[k][label] or 0) + 1
  end
end
on_load(fake)
for k in pairs(Sim.hits) do must[k] = true end
-- asked at every line and letter; the rest of the module is for other screens and is read once (sim/src/02_fit.lua)
for k in pairs(size) do if k:match('^02_fit%.lua Fit%.') and not k:match('start') and not k:match('name') then must[k] = true end end
local S = Sim
local function top() local t = S.U.stack[#S.U.stack]; return t and t[1] or 'start' end
local function look() call(top(), on_draw, fake, canvas) end
local function turn() for _ = 1, 400 do local n = 0; call(top(), function() n = fake.turn() end); if n == 0 then break end; look() end end
local r = 0
local function rnd(n) r = r + 1; return S.hash(77, r, 9) % n + 1 end
local MAIN = { 'hero', 'map', 'place', 'deals', 'journal' }
for life = 1, 4 do
  look(); S.Create.reroll(); S.begin(1900 + life * 20, life % 3 + 1, S.Create.p, nil, tostring(life * 100), 1); turn()
  for day = 1, 150 do
    local h = S.st.hero
    if h.dead then h.dead = nil; h.health = 100; S.U.home('hero') end
    for _, name in ipairs(MAIN) do
      if name == 'hero' or rnd(3) == 1 then
        call(name, S.U.home, name); look(); turn()
        for _ = 1, 3 do
          local b = S.U.hits[rnd(math.max(1, #S.U.hits))]
          if b and not S.st.hero.dead then call(top(), on_input, fake, { type = 'touch', x = b[1] + 2, y = b[2] + 2 }); look(); turn() end
          if not (S.st and S.st.hero) then break end
        end
      end
      if not (S.st and S.st.hero) or S.st.hero.dead then break end
    end
    if not (S.st and S.st.hero) then break end
    if not S.st.hero.dead then call('day', S.Day.live, 1); turn() end
  end
  -- every screen once, so that the rare ones know their own code
  if S.st and S.st.hero then
    S.st.hero.dead = nil
    local names = {}
    for nm in pairs(S.U.screens) do names[#names + 1] = nm end
    table.sort(names)
    for _, nm in ipairs(names) do
      if not ({ scene = 1, dead = 1, creator = 1, start = 1 })[nm] then S.st.scenes = {}; pcall(call, nm, S.U.home, nm); pcall(look); S.err = nil; S.U.busy = nil end
    end
    local t = S.Hero.town()
    for i = 1, #t.plots do if S.Town.at(t, i) then
      S.U.home('place'); call('spot', S.U.go, 'spot', i); pcall(look); turn()
      S.U.home('place'); call('house', S.U.go, 'house', { t = t.id, i = i }); pcall(look); turn()
    end end
  end
  S.st = nil; S.U.home('start')
end
-- How often it is needed: the share of its own label's calls. A day and the five main screens stay as far as they fit.
local weight = { day = 6, hero = 4, map = 3, place = 3, deals = 2, journal = 2 }
local list, sum = {}, 0
for k in pairs(must) do if size[k] then sum = sum + size[k] end end
local home, share = {}, {}
for k in pairs(events) do
  if size[k] then
    local best, bn, score = nil, 0, 0
    for l, n in pairs(where[k]) do
      local q = n / total[l] * (weight[l] or 1)
      score = score + n / total[l] * (weight[l] or 0.05)
      if q > bn or q == bn and l < best then best, bn = l, q end
    end
    -- a function called in a loop costs a read at every turn of it when its file and another take turns
    score = score * (1 + math.log(calls[k] / events[k], 2))
    home[k], share[k] = best, where[k][best] / total[best]
    if not must[k] then list[#list + 1] = { k, score / (size[k] + 200), score } end
  end
end
table.sort(list, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end return a[1] < b[1] end)
local stay = {}
for k in pairs(must) do stay[k] = true end
for _, e in ipairs(list) do if sum + size[e[1]] <= KEEP then sum = sum + size[e[1]]; stay[e[1]] = true end end
local out = {}
for k in pairs(size) do
  if stay[k] then out[#out + 1] = 'stay\t' .. k
  elseif home[k] then
    -- first what the label needs nearly always, then what it needs now and then
    out[#out + 1] = home[k] .. (share[k] > 0.5 and ' 1' or share[k] > 0.1 and ' 2' or ' 3') .. '\t' .. k
  end
end
table.sort(out)
for _, l in ipairs(out) do print(l) end
local n = 0
for _ in pairs(stay) do n = n + 1 end
io.stderr:write(n .. ' functions stay, ' .. sum .. ' bytes; ' .. #list .. ' were called\n')
