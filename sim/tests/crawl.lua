-- The crawler: every screen and every kind of building, every button on it pressed, and every screen a button opens
-- crawled the same way. After each tap: no swallowed error (S.err), at most 1024 drawing commands, no call longer
-- than the reader allows, no text out of its frame or on other text, and not a cent appeared or vanished.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/crawl.lua [ru|en] [most taps]   (CRAWL_TIMERS=1: run the timers on every screen)
local LANG, MOST = arg and arg[1] or 'ru', tonumber(arg and arg[2]) or 6000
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
  if v:sub(1, 3) == 'S1{' then writes[k] = v end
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
  debug.sethook(function() steps = steps + 1000 end, '', 1000)
  local ok, err = pcall(fn, ...)
  debug.sethook()
  -- extend(20000) lets 8 million pass, but not in on_draw: 0.36.0 closed there with 2.5 million
  return ok, err, steps <= (fake.extended >= 20000 and fn ~= on_draw and 8000000 or 1500000)
end
local function where() local top = U.stack[#U.stack]; return top and top[1] or '?' end
-- Text against the frames and other text on the frame just drawn: a line that runs out of its plate or button,
-- or into another line, or off the screen. A bold line is two texts a pixel apart and counts as one
local function layout(at)
  local texts, boxes = {}, {}
  for _, op in ipairs(canvas.ops()) do
    if op[1] == 'T' then
      local last = texts[#texts]
      if not (last and last.y == op[3] and last.s == op[6] and op[2] == last.x + 1) then
        texts[#texts + 1] = { x = op[2], y = op[3], w = U.width(op[6], op[4]), h = op[4], s = op[6] }
      end
    elseif op[1] == 'R' and op[6] == 0 and op[4] > 14 and op[5] > 14 then
      boxes[#boxes + 1] = { op[2], op[3], op[2] + op[4] - 1, op[3] + op[5] - 1 }
    end
  end
  for _, t in ipairs(texts) do
    -- the glyphs of a line of size h stand in y+2 .. y+h
    local x1, y1, x2, y2 = t.x, t.y + 2, t.x + t.w, t.y + t.h
    if x1 < 0 or x2 > 480 then fail(at, 'text off the screen: ' .. t.s) end
    for _, b in ipairs(boxes) do
      local cross = x1 < b[3] and x2 > b[1] and y1 < b[4] and y2 > b[2]
      local inside = x1 > b[1] and x2 < b[3] and y1 >= b[2] and y2 <= b[4] + 1
      if cross and not inside then fail(at, 'text out of its frame: ' .. t.s) end
    end
  end
  for i = 1, #texts do
    for j = i + 1, #texts do
      local a, b = texts[i], texts[j]
      local ox = math.min(a.x + a.w, b.x + b.w) - math.max(a.x, b.x)
      local oy = math.min(a.y + a.h, b.y + b.h) - math.max(a.y, b.y) - 2
      if ox > 2 and oy > 3 and not (a.s == b.s and a.y == b.y) then fail(at, 'text on text: ' .. a.s .. ' / ' .. b.s) end
    end
  end
end
local function look(tag, quiet)
  local ok, err, fast = timed(on_draw, fake, canvas)
  -- long work in steps (the map as a picture): the reader shows a word, runs the steps, then draws again.
  -- CRAWL_TIMERS=1 waits on every screen: the film of a journey and the days of work move on, and screens open
  -- that a plain crawl never reaches
  if ok and fast and U.busy and (where() == 'map' or os.getenv('CRAWL_TIMERS') == '1') then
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
}
for _, ph in ipairs(PHASES) do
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
  table.sort(names)
  local SKIP = { gen = true, creator = true, start = true, dead = true, heir = true }
  for _, name in ipairs(names) do if not SKIP[name] then add({ { name } }) end end
  -- one building of every kind, in three towns of different size
  local st = S.st
  for _, id in ipairs({ towns[1], towns[#towns // 2], towns[#towns] }) do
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
    for k = 1, n do
      if taps >= MOST then break end
      open(item.stack, item.town)
      local hk = U.hits[k]
      if not hk then break end
      local before = total()
      local ok, err, fast = timed(on_input, fake, { type = 'touch', x = hk[1] + hk[3] // 2, y = hk[2] + hk[4] // 2 })
      taps = taps + 1
      local tag = ph[1] .. ' ' .. item.stack[#item.stack][1] .. '#' .. k
      if not ok then fail(tag, err) end
      if not fast then fail(tag, 'tap longer than the reader allows: ' .. steps) end
      if S.err then fail(tag .. ' -> ' .. where(), S.err); S.err = nil end
      idle()
      if S.saveError then fail(tag, 'save failed') end
      for name, data in pairs(writes) do
        local body = data:match('^S1(.*)\n!%d+\n#%d+$')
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
end
print(string.format('%s: taps %d, failures %d', LANG, taps, bad))
print(bad == 0 and 'crawl OK' or 'crawl FAIL')
if bad > 0 then os.exit(1) end
