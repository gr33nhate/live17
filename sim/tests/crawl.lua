-- The crawler: every screen and every kind of building, every button on it pressed, and every screen a button opens
-- crawled the same way. After each tap: no swallowed error (S.err), at most 1024 drawing commands, no call longer
-- than the reader allows, no text out of its frame or on other text, and not a cent appeared or vanished.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/crawl.lua [ru|en|zh|es|pl] [most taps]   (CRAWL_TIMERS=1: run the timers on every screen)
local LANG, MOST = arg and arg[1] or 'ru', tonumber(arg and arg[2]) or 16000
local files = {}
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, files = files, seed = 9 })
files['simlang.txt'] = LANG
dofile('sim/tests/strict.lua')
dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
on_load(fake)
local S = Sim
local U = S.U
local function idle() for _ = 1, 300 do if fake.turn() <= 0 then break end end end
idle()
S.Create.reroll(); S.begin(1910, 2, S.Create.p, nil, '777', 1); idle()
assert(S.save())
local base0 = assert(S.saved())
local base = base0
local writes, write = {}, fake.storage.write
fake.storage.write = function(self, k, v)
  if v:sub(1, 3) == 'S2{' then writes[k] = v end
  return write(self, k, v)
end
local bad, taps, seenErr = 0, 0, {}
local function fail(where, what)
  local key = where .. ': ' .. tostring(what):gsub('[%w_]+%.lua:%d+', 'idx'):sub(1, 160)
  if not seenErr[key] then seenErr[key] = true; bad = bad + 1; print('FAIL ' .. key) end
end
local function total()
  local st = S.st
  if not (st and st.towns and st.world) then return end
  local h = st.hero
  local s = st.world + (st.worldBig or 0) * 1000000000 + (h and (h.cash or 0) + (h.bank or 0) or 0)
  for _, t in ipairs(st.towns) do s = s + t.folk + t.biz + t.gov + (t.state or 0) end
  return s
end
-- a call is measured in instructions, as the reader counts them
local steps
local function timed(fn, ...)
  steps, fake.extended = 0, 0
  local function count() steps = steps + 1000 end
  local make = coroutine.create
  coroutine.create = function(f) local co = make(f); debug.sethook(co, count, '', 1000); return co end -- a hook is for one coroutine
  debug.sethook(count, '', 1000)
  local ok, err = pcall(fn, ...)
  debug.sethook()
  coroutine.create = make
  -- 11 seconds from extend(): the reader let 8 million pass, half of it is kept free. Not in on_draw: 0.36.0 closed there with 2.5 million
  return ok, err, steps <= (fake.extended > 0 and fn ~= on_draw and 4000000 or 1500000)
end
local function where() local top = U.stack[#U.stack]; return top and top[1] or '?' end
local layout = dofile('sim/tests/layout.lua')(canvas, U, fail)
local function look(tag, quiet)
  local ok, err, fast = timed(on_draw, fake, canvas)
  -- long work in steps (the map as a picture): the reader shows a word, runs the steps, then draws again.
  -- CRAWL_TIMERS=1 waits on every screen: the film of a journey and the days of work move on, and screens open
  -- that a plain crawl never reaches
  if ok and fast and U.busy and (where() == 'map' or where() == 'way' or os.getenv('CRAWL_TIMERS') == '1') then
    for _ = 1, 20 do
      if not U.busy then break end
      local list_ok, list_err, list_fast = timed(function() return fake.turn() end)
      if not list_ok then fail(tag .. ' step ' .. where(), list_err) end
      if not list_fast then fail(tag .. ' step ' .. where(), 'longer than the reader allows: ' .. steps) end
    end
    ok, err, fast = timed(on_draw, fake, canvas)
  end
  if quiet and (not ok or S.err) then S.err = nil; return false end
  if not ok then fail(tag .. ' draw ' .. where(), err) end
  if not fast then fail(tag .. ' draw ' .. where(), 'longer than the reader allows: ' .. steps) end
  if S.err then fail(tag .. ' ' .. where(), S.err); S.err = nil end
  if canvas.issued() > 1024 then fail(tag .. ' ' .. where(), 'drawing commands ' .. canvas.issued()) end
  if ok then layout(tag .. ' ' .. where()) end
  return ok
end
-- back to the saved life when this one cannot go on (death, prison, the front, a new life)
local function fresh()
  files['sim.txt'], files['simb.txt'] = base, nil
  S.st = nil
  assert(S.load())
  idle()
end
local function topUp()
  local h = S.st and S.st.hero
  if not h or h.dead or h.jail or h.army then fresh(); h = S.st.hero end
  h.health, h.energy, h.food, h.mood = 100, 100, 80, 70
  if h.cash < 200000 then S.pay('world', 'hero', 200000 - h.cash, 'test') end
  S.st.min = 9 * 60
  if S.st.scenes then for k = #S.st.scenes, 1, -1 do S.st.scenes[k] = nil end end
end
local function copy(stack) local c = {}; for k, e in ipairs(stack) do c[k] = { e[1], e[2] } end; return c end
local function open(stack, town)
  if S.lang ~= LANG then S.setLang(LANG) end -- a button has changed it
  topUp()
  if town then S.st.hero.town = town end
  U.stack = copy(stack); U.page = 1
  -- a screen the game only opens with an argument is not reached without one: it is skipped, not failed
  return look('open', #stack == 1 and stack[1][2] == nil)
end

-- the hero in three states, each crawled anew: as born; the mayor of the biggest town; the owner of a house and a shop
local st0 = S.st
local towns = {}
for _, t in ipairs(st0.towns) do towns[#towns + 1] = t.id end
table.sort(towns, function(a, b) return S.Town.pop(st0.towns[a]) > S.Town.pop(st0.towns[b]) end)
local PHASES = {
  { 'plain' },
  { 'mayor', function(st, h)
    local t = st.towns[towns[1]]
    h.town = t.id
    S.Civic.civ()
    h.mayor = t.id
    st.civ.of = { c = t.id, left = 48, appr = 60, susp = 0, took = 0, terms = 0, next = st.day + 10, tax = 10, b = {}, away = 0, acc = 0, debt = 0 }
    S.pay('world', { t.id, 'gov' }, 5000000, 'test')
  end },
  { 'owner', function(st, h)
    local t = st.towns[towns[1]]
    h.town = t.id
    S.pay('world', 'hero', 10000000, 'test')
    st.min = 9 * 60
    local at = assert(S.Town.build(t, S.K.by.house, true, 0), 'no plot for a house')
    assert(S.A.run(S.A.by.buy_home, nil, at))
    S.Biz.build(t, S.K.by.shop)
    for _ = 1, 120 do S.Day.one() end
    print('owner: home', h.home and h.home.own, 'businesses', S.st.biz and next(S.st.biz.f) ~= nil)
    assert(h.home and h.home.own and st.biz and next(st.biz.f), 'owner fixture failed')
  end },
  -- a camp in the wild land (91_wild) and a page met there: only their own screens
  { 'camp', function(st, h)
    local V, W = S.Wild, S.W
    for i = 1, W.w * W.h do
      if not st.way and not W.owner(i) and V.far(i) == 3 and #V.acts({ at = i, did = {} }) == 3 and V.start(i) then st.way.at = i end
    end
    assert(st.way, 'no place for a camp')
  end, { 'way', 'wild' } },
  { 'meeting', function(st, h)
    local V, W = S.Wild, S.W
    for i = 1, W.w * W.h do if not st.way and not W.owner(i) and V.far(i) == 2 and V.start(i) then st.way.at, st.way.ev = i, 3 end end
    assert(st.way, 'no place for a meeting')
  end, { 'way' } },
}
local ONLY = os.getenv('PHASE') -- one state alone: the five of them can run side by side
for _, ph in ipairs(PHASES) do if not ONLY or ONLY == ph[1] then
  base = base0; fresh()
  if ph[2] then ph[2](S.st, S.st.hero); idle() end
  assert(S.save()); base = assert(S.saved())
  local queue, known = {}, {}
  local function add(stack, town)
    local top = stack[#stack]
    -- a screen is crawled once for each simple argument it is opened with (up to eight), once for any table argument
    local a = type(top[2]) ~= 'table' and top[2] ~= nil and tostring(top[2]) or ''
    local key = top[1] .. (top[1] == 'spot' and ('/' .. tostring(town) .. '/' .. a) or '/' .. a)
    if known[key] then return end
    known[top[1]] = (known[top[1]] or 0) + 1
    if known[top[1]] > 8 and top[1] ~= 'spot' then return end
    known[key] = true
    queue[#queue + 1] = { stack = copy(stack), town = town }
  end
  -- every screen that opens without an argument
  local names = {}
  for name in pairs(U.screens) do names[#names + 1] = name end
  if ph[3] then names = ph[3] end
  table.sort(names)
  local SKIP = { gen = true, creator = true, start = true, dead = true, heir = true }
  for _, name in ipairs(names) do if not SKIP[name] then add({ { name } }) end end
  -- one building of every kind, in three towns of different size
  local st = S.st
  for _, id in ipairs(ph[3] and {} or { towns[1], towns[#towns // 2], towns[#towns] }) do
    local t, kinds = st.towns[id], {}
    for i = 1, #t.plots do
      local k = S.Town.at(t, i)
      local kid = k and k.id or 'empty'
      if not kinds[kid] then kinds[kid] = true; add({ { 'place' }, { 'spot', i } }, t.id) end
    end
  end
  local taps0, bad0 = taps, bad
  local q = 1
  while q <= #queue and taps < MOST do
    local item = queue[q]; q = q + 1
    local n = open(item.stack, item.town) and #U.hits or 0
    if ph[3] and n == 0 and item.stack[1][1] == 'way' then fail(ph[1], 'nothing to tap: ' .. item.stack[1][1] .. ' ' .. tostring(S.err)) end
    for k = 1, n do
      if taps >= MOST then break end
      open(item.stack, item.town)
      local hk = U.hits[k]
      if not hk then break end
      local before = total()
      local fx, fy = fake.finger(hk[1] + hk[3] // 2, hk[2] + hk[4] // 2)
      local ok, err, fast = timed(on_input, fake, { type = 'touch', x = fx, y = fy })
      taps = taps + 1
      local tag = ph[1] .. ' ' .. item.stack[#item.stack][1] .. '#' .. k
      if not ok then fail(tag, err) end
      if not fast then fail(tag, 'tap longer than the reader allows: ' .. steps) end
      if S.err then fail(tag .. ' -> ' .. where(), S.err); S.err = nil end
      idle()
      if S.saveError then fail(tag, 'save failed') end
      for name, data in pairs(writes) do
        local body = data:match('^S2(.*)\n!%d+\n#%d+$') or data:match('^S2(.*)\n#%d+$') -- the shelf has no checksum
        if not body or not pcall(S.parse, body) then fail(tag, 'unreadable ' .. name) end
        writes[name] = nil
      end
      local after = total()
      if before and after and S.st and before ~= after then fail(tag .. ' -> ' .. where(), 'money moved ' .. (after - before)) end
      look(tag)
      if S.st and S.st.hero and not S.st.hero.dead and U.stack[1] then add(U.stack, S.st.hero.town) end
    end
  end
  print(string.format('%s %s: taps %d, screens %d, failures %d', LANG, ph[1], taps - taps0, q - 1, bad - bad0))
end end
print(string.format('%s: taps %d, failures %d', LANG, taps, bad))
print(bad == 0 and 'crawl OK' or 'crawl FAIL')
if bad > 0 then os.exit(1) end
