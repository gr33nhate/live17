-- The rules of the world, checked: run with  lua5.4 sim/tests/logic.lua  (and with the reader's Lua 5.5)
local T = dofile('sim/tests/lib.lua')
local S = Sim
local K, W, Town, Hero, A = S.K, S.W, S.Town, S.Hero, S.A
local fails = 0
local function check(ok, text) if not ok then fails = fails + 1; print('FAIL ' .. text) end end

-- 1. Worlds: every town is made of what stands in it
local tagsSeen = {}
for seed = 1, 6 do
  for _, year in ipairs{ 1900, 1930, 1960 } do
    local st = T.world(seed * 7919, year)
    check(#st.towns == W.TOWNS, 'as many towns as the world is meant to have')
    -- the land: towns stand on dry land that can be built on, never two on one hex
    local stand = {}
    for _, t in ipairs(st.towns) do
      for _, c in ipairs(t.cells) do
        check(W.free(c), 'seed ' .. seed .. ' town ' .. t.id .. ': stands on water or rock')
        check(not stand[c], 'seed ' .. seed .. ': two towns on one hex'); stand[c] = true
      end
    end
    -- every road is a chain of neighbouring hexes of land from one town to the other, and a cart does it in a day
    for n, r in ipairs(st.roads) do
      local p = r[5]
      local name = 'seed ' .. seed .. ' road ' .. n
      check(p[1] == st.towns[r[1]].cells[1] and p[#p] == st.towns[r[2]].cells[1], name .. ': does not join its towns')
      check(r[3] == (#p - 1) * W.KM, name .. ': its length is not the length of its way')
      for k = 1, #p - 1 do
        check(W.dist(p[k], p[k + 1]) == 1, name .. ': a gap in the way')
        check(W.land(p[k]) ~= 'w', name .. ': runs over water')
      end
      local mins = W.leg(r, W.MODES[2])
      check(mins and mins <= S.DAY - 60, name .. ': too long for a day by cart, ' .. r[3] .. ' km')
    end
    -- a river separates two hexes of land that lie side by side
    for _, key in ipairs(st.riv) do
      local a, b = key // 1024, key % 1024
      check(W.dist(a, b) == 1 and W.land(a) ~= 'w' and W.land(b) ~= 'w', 'seed ' .. seed .. ': a river out of its bed')
    end
    for _, t in ipairs(st.towns) do
      local c = Town.scan(t)
      local name = 'seed ' .. seed .. ' ' .. year .. ' town ' .. t.id
      check(#t.cells >= 1 and #t.cells <= 4 and #t.plots == #t.cells * 36, name .. ': one to four districts of 36 plots')
      check(c.res > 0 and c.res <= c.cap, name .. ': people live in homes')
      local w, e, j = Town.labour(t)
      check(j > 0 and w <= j + w // 20 + 1, name .. ': work for the people, ' .. w .. ' hands and ' .. j .. ' posts')
      check(Town.has(t, 'food'), name .. ': food can be bought')
      check(Town.has(t, 'odd') or j > 0, name .. ': work of some kind')
      check(#W.roadsOf(t.id) > 0, name .. ': a road')
      for i = 1, #t.plots do
        local k, p = Town.at(t, i)
        if k then
          check(k.from <= year, name .. ': ' .. k.id .. ' before its time')
          if k.need == 'rail' then check(Town.rail(t), name .. ': a station without rails') end
          if k.need == 'water' and k.cat ~= 'prod' then check(W.around(t, 'w') > 0, name .. ': a port without water') end
          for tag in (k.tags or ''):gmatch('%S+') do tagsSeen[tag] = true end
        end
      end
      for id = 1, #st.towns do if id ~= t.id then check(W.route(t.id, id), name .. ': no way to town ' .. id) end end
    end
  end
end
-- every action that needs a building can be done somewhere in some world
for _, a in ipairs(A.list) do if a.tag then check(tagsSeen[a.tag], 'no building anywhere gives: ' .. a.id .. ' (' .. a.tag .. ')') end end
-- every tag of the catalogue is used by an action, or it is dead weight
for tag in pairs(K.tag) do
  local used = tag == 'train' or tag == 'bus'
  for _, a in ipairs(A.list) do if a.tag == tag then used = true end end
  check(used, 'the catalogue tag "' .. tag .. '" gives nothing to do')
end

-- 2. A refusal changes nothing; a deed takes exactly what it said
do
  T.world(4242, 1930)
  local h = Hero.new(3)
  local st = S.st
  local refused, done = 0, 0
  for n = 1, 6000 do
    local a = A.list[S.hash(n, 1) % #A.list + 1]
    local t = Hero.town()
    local x
    if a.id == 'apply' then local v = Hero.vacancies(t); x = v[S.hash(n, 2) % (#v + 1) + 1] or { plot = 1, tier = 1 }
    elseif a.id == 'rent' or a.id == 'buy_home' then x = S.hash(n, 3) % #t.plots + 1
    elseif a.id == 'build_home' then x = S.hash(n, 8) % 2 == 0 and 'hut' or 'house'
    elseif a.id == 'go' then local r = W.roadsOf(t.id); r = r[S.hash(n, 4) % #r + 1]; x = { to = r[1] == t.id and r[2] or r[1], mode = W.MODES[S.hash(n, 5) % 4 + 1] }
    elseif a.id == 'put' or a.id == 'take' then x = S.hash(n, 6) % 400
    elseif a.cat == 'people' then x = h.pp[S.hash(n, 7) % (#h.pp + 1) + 1] or { town = 0 } end
    if h.dead then break end
    local before = S.dump(st)
    local money, big = T.money()
    local min0, cash0, day0 = A.start(a), h.cash, st.day
    local no = A.can(a, nil, x)
    check(S.dump(st) == before, a.id .. ': asking whether it can be done changed the world')
    local ok, text = A.run(a, nil, x)
    check(ok == (no == nil), a.id .. ': can() and run() disagree')
    check(type(text) == 'string' and #text > 0, a.id .. ': no words about what happened')
    if ok then
      done = done + 1
      if st.day == day0 then check(st.min == min0 + a.mins or a.id == 'go', a.id .. ': took other time than it said') end
      check(st.min <= S.DAY, a.id .. ': the day ran past its end')
    else
      refused = refused + 1
      check(S.dump(st) == before, a.id .. ': refused, yet the world changed')
    end
    local m2, b2 = T.money()
    check(m2 == money and b2 == big, a.id .. ': money appeared or vanished')
    check(h.cash >= 0 and h.bank >= 0, a.id .. ': the purse went below zero')
    if st.min > 900 or n % 9 == 0 then A.run(A.by[h.home and h.home.town == h.town and 'sleep_home' or 'sleep_out']) end
    if h.cash < 50 then S.pay('world', 'hero', n % 7 == 0 and 9000 or 500, 'gift') end
    h.health = 100
  end
  print(string.format('deeds: %d done, %d refused', done, refused))
  check(done > 1000 and refused > 1000, 'the walk through the actions was too thin')
  -- 3. the save comes back the same
  local s = S.dump(st)
  check(S.dump(S.parse(s)) == s, 'the save does not read back the same')
  print('save: ' .. #s .. ' bytes')
end

-- 4. Forty years without a hero's meddling: money and people are kept, towns do not explode or empty
do
  local st = T.world(99, 1900)
  Hero.new(2)
  local money0, big0 = T.money()
  local people0 = T.people()
  local pop0 = {}
  for id, t in ipairs(st.towns) do pop0[id] = Town.pop(t) end
  local h = st.hero
  for day = 1, 336 * 40 do
    h.health, h.food, h.stock = 100, 100, 5
    h.dead = nil
    Hero.night('inn')
  end
  local m, big = T.money()
  check(m == money0 and big == big0, 'forty years: money changed: ' .. (m - money0) .. ' and ' .. (big - big0))
  check(T.people() == people0, 'forty years: people changed')
  local grown, shrunk = 0, 0
  for id, t in ipairs(st.towns) do
    local p = Town.pop(t)
    if p > pop0[id] * 3 // 2 then grown = grown + 1 elseif p < pop0[id] * 2 // 3 then shrunk = shrunk + 1 end
    check(p > 0, 'town ' .. id .. ' died out')
    check(math.abs(t.folk) < 2000000000 and math.abs(t.biz) < 2000000000 and math.abs(t.gov) < 2000000000, 'town ' .. id .. ': an account near overflow')
    local c = Town.scan(t)
    check(c.res <= c.cap, 'town ' .. id .. ': more people than room')
  end
  print(string.format('forty years: %d towns grew by half, %d shrank by a third; capital %d -> %d', grown, shrunk, pop0[1], Town.pop(st.towns[1])))
  local book = {}
  for k, v in pairs(st.book) do if k:sub(-2) ~= '_c' then book[#book + 1] = k .. ' ' .. v end end
  table.sort(book); print('book ($): ' .. table.concat(book, ', '))
end
print(fails == 0 and 'logic OK' or 'logic FAILED: ' .. fails)
os.exit(fails == 0 and 0 or 1)
