-- A town is a grid of plots, 36 to a district, up to four districts. Everything else is counted from the plots:
-- residents are the people in its homes, jobs are the posts in its open buildings.
-- A plot is one number: kind (6 bits) | stage (2) | count (8) | owner (2) | condition (4).
--   condition: 10 new, 1 worn out, 0 a ruin that can only be pulled down (a ruin is always closed)
--   stage: 0 open, 1 being built (count is the weeks left), 2 closed (count is the weeks it has stood closed)
--   count of an open home is its residents; owner: 0 private, 1 the town, 2 the hero
local S = Sim
local L, hash, K, W = S.L, S.hash, S.K, S.W
local Town = { cache = {} }
S.Town = Town
local OPEN, BUILD, SHUT = 0, 1, 2
local function kindOf(p) return p & 63 end
local function stageOf(p) return p >> 6 & 3 end
local function numOf(p) return p >> 8 & 255 end
local function condOf(p) return p >> 18 & 15 end
local function setCond(p, c) return p & ~(15 << 18) | c << 18 end
local function plot(kind, stage, num, owner, cond) return kind | stage << 6 | num << 8 | (owner or 0) << 16 | (cond or 10) << 18 end
Town.kindOf, Town.stageOf, Town.numOf, Town.condOf, Town.setCond = kindOf, stageOf, numOf, condOf, setCond
function Town.ownerOf(p) return p >> 16 & 3 end

function Town.wardOf(i) return (i-1)//36+1 end
function Town.wardAt(t,cell)
  for d,c in ipairs(t.cells) do if cell==c then return d end end
end
function Town.name(t) return S.T(W.NAMES[t.n]) end
function Town.pair(t) return W.NAMES[t.n] end
function Town.touch(t) Town.cache[t.id] = nil end
-- Everything counted from the plots in one pass
function Town.scan(t)
  local c = Town.cache[t.id]
  if c then return c end
  c = { cap = 0, res = 0, jobs = 0, pub = 0, prod = 0, trade = 0, free = 0, shops = 0, halls = 0, shut = 0, ruins = 0, n = {}, up = {} }
  -- up: those still being built; the open ones and those being built are n + up (24 towns keep this)
  local list, n, up = K.list, c.n, c.up
  for i = 1, #t.plots do
    local p = t.plots[i]
    local kind = p & 63
    if kind == 0 then c.free = c.free + 1
    else
      local stage = p >> 6 & 3
      if stage == BUILD then up[kind] = (up[kind] or 0) + 1
      elseif stage == SHUT then if p >> 18 & 15 == 0 then c.ruins = c.ruins + 1 else c.shut = c.shut + 1 end end
      if stage == OPEN then
        local k = list[kind]
        n[kind] = (n[kind] or 0) + 1
        if k.cap > 0 then c.cap = c.cap + k.cap; c.res = c.res + (p >> 8 & 255)
        else
          c.jobs = c.jobs + k.jobs
          if k.pub then c.pub = c.pub + k.jobs; c.halls = c.halls + 1 else c.shops = c.shops + 1 end
          if k.cat == 'prod' then c.prod = c.prod + k.jobs elseif k.cat == 'trade' or k.cat == 'fun' then c.trade = c.trade + k.jobs end
        end
      end
    end
  end
  Town.cache[t.id] = c
  return c
end
function Town.pop(t) return Town.scan(t).res end
function Town.count(t, id) return Town.scan(t).n[K.by[id]] or 0 end
-- can this be done in the town: does an open building with the tag stand there
function Town.has(t, tag)
  local n = Town.scan(t).n
  for _, kind in ipairs(K.tag[tag] or {}) do if n[kind] then return true end end
  return false
end
-- the open buildings with a tag: their plots
function Town.find(t, tag)
  local out, want = {}, {}
  for _, kind in ipairs(K.tag[tag] or {}) do want[kind] = true end
  for i = 1, #t.plots do
    local p = t.plots[i]
    if want[p & 63] and p >> 6 & 3 == OPEN then out[#out + 1] = i end
  end
  return out
end
-- the kind of what stands on a plot (for a home, in the look this plot has) and the plot's number
function Town.at(t, i)
  local p = t.plots[i] or 0
  local k = K.list[p & 63]
  if k and k.var then k = k.var[S.hash(S.st.seed, t.id * 43 + i, 841) % 1000 % #k.var + 1] end
  return k, p
end
function Town.isOpen(t, i) local p = t.plots[i]; return p and p & 63 > 0 and p >> 6 & 3 == OPEN end
function Town.rail(t)
  for _, r in ipairs(W.roadsOf(t.id)) do if r[4] == 1 then return true end end
  return false
end
function Town.class(t)
  local p = Town.pop(t)
  if t.id == 1 then return L('столица', 'capital') end
  return p < 150 and L('деревня', 'village') or p < 1500 and L('городок', 'small town') or L('город', 'town')
end
-- people who work, and people who have work
function Town.labour(t)
  local c = Town.scan(t)
  local w = c.res * 2 // 5
  return w, w < c.jobs and w or c.jobs, c.jobs
end
-- how many people work in a building now
function Town.staff(t, i)
  local k = Town.at(t, i)
  local _, e, j = Town.labour(t)
  return j > 0 and k.jobs * e // j or 0
end
-- Is there a room to let in a home this week. Even a full house lets a room now and then: somebody moves out,
-- and the more people live in it the oftener. The hero takes the place of the one who left
function Town.roomAt(t, i)
  if not Town.isOpen(t, i) then return false end
  local k, p = Town.at(t, i)
  if k.cap == 0 or Town.ownerOf(p) == 2 then return false end
  if numOf(p) < k.cap then return true end
  return hash(S.st.seed, S.st.day // 7, t.id * 1000 + i, 41) % 100 < k.cap
end
-- pay and rent follow the town: hands are dear where they are few, rooms are dear where they are few
function Town.wage(t, base)
  local w, _, j = Town.labour(t)
  return base * (j > w and 110 or w - j > w // 10 and 90 or 100) // 100
end
function Town.rent(t, k, i)
  local c = Town.scan(t)
  local room = c.cap - c.res
  local cond = i and condOf(t.plots[i]) or 8
  return S.px(k.rent * (room < c.cap // 20 and 130 or room > c.cap // 4 and 85 or 100) // 100 * (60 + cond * 5) // 100)
end
-- Always quote the variant that actually occupies this plot.
function Town.rentAt(t,i) return Town.rent(t,Town.at(t,i),i) end
function Town.rooms(t,home)
  local best,lowest={}
  for i=1,#t.plots do
    if Town.roomAt(t,i) and not (home and home.town==t.id and home.plot==i) then
      local id=Town.at(t,i).id
      local price=Town.rentAt(t,i)
      if not best[id] or price<Town.rentAt(t,best[id]) then best[id]=i end
      if not lowest or price<lowest then lowest=price end
    end
  end
  return best,lowest
end
-- What things cost here. Land is dearer in a big town; a building is worth what it would cost to put up, less its wear
function Town.land(t) return S.px(4000 + Town.scan(t).res * 2) end
function Town.spot(t, i) return 100 end -- 98_life: the place of the plot, per cent
function Town.price(t, i)
  local k, p = Town.at(t, i)
  if not k then return Town.land(t) end
  local cond = condOf(p)
  if cond == 0 then return Town.land(t) * 4 // 5 end -- a ruin: the land, less the cost of clearing it
  local v = K.cost(k) * (30 + cond * 7) // 100
  if stageOf(p) == SHUT then v = v * 3 // 5 end
  return v + Town.land(t)
end
function Town.fix(t, i) return K.cost((Town.at(t, i))) // 25 end -- one step of repair (75_house counts it by the rooms)
function Town.cost(t, k) return K.cost(k) end -- 75_house adds the place
-- what a building of the hero's brings in a week: a tenth of its worth a year when it is full and sound
function Town.yield(t, i)
  local k, p = Town.at(t, i)
  if not k or stageOf(p) ~= OPEN or condOf(p) < 3 then return 0 end
  local full = S.px(K.cost(k)) // 500
  if k.cap > 0 then return full * numOf(p) // k.cap end
  local _, e, j = Town.labour(t)
  return j > 0 and full * e // j or 0
end

-- A free plot for a building: offices, shops and schools want the middle, works want the edge, homes lie between.
-- When no plot is free the town takes one more hex of land, four at most.
local function grow(t)
  if #t.cells >= 4 then return false end
  local best, bh
  for _, c in ipairs(t.cells) do
    for _, i in ipairs(W.near(c)) do
      if W.free(i) and not W.owner(i) then
        local free = true
        for _, j in ipairs(W.near(i)) do local o = W.owner(j); if o and o ~= t.id then free = false end end
        local h = hash(S.st.seed, t.id, i) % 1000
        if free and (not bh or h < bh) then best, bh = i, h end
      end
    end
  end
  if not best then return false end
  -- Preserve the original rich/poor assignment when an established town expands.
  if not t.rank and #t.cells>=2 and not t.wardBase then t.wardBase=#t.cells end
  t.cells[#t.cells + 1] = best
  for _ = 1, 36 do t.plots[#t.plots + 1] = 0 end
  W.own = nil; Town.touch(t)
  return true
end
local function pick(t, k)
  local want = (k.cat == 'prod') and 2 or (k.cat == 'home') and 1 or 0
  for _ = 1, 2 do
    local best, bs
    for i = 1, #t.plots do
      local p = t.plots[i]
      local ruin = p ~= 0 and condOf(p) == 0 and Town.ownerOf(p) ~= 2
      if p == 0 or ruin then
        local j = (i - 1) % 36
        local d = math.abs(2 * (j // 6) - 5) + math.abs(2 * (j % 6) - 5) + (i - 1) // 36 * 6
        local s = (want == 0 and d or want == 2 and -d or math.abs(d - 7)) * 4 + hash(t.id, i, 5) % 7 + (ruin and 60 or 0)
        if not bs or s < bs then best, bs = i, s end
      end
    end
    if best then return best end
    if not grow(t) then return end
  end
end
-- No land at all, and the town needs a shop, a school or a works: the smallest home gives up its plot. Its people
-- go away; they come back when denser homes are built
local function makeRoom(t)
  local h = S.st.hero
  local best
  for i = #t.plots, 1, -1 do
    local p = t.plots[i]
    local k = K.list[p & 63]
    if k and k.cap > 0 and stageOf(p) == OPEN and Town.ownerOf(p) == 0 and not (h and h.home and h.home.town == t.id and h.home.plot == i)
      and (not best or p & 63 < t.plots[best] & 63) then best = i end
  end
  if not best then return end
  S.st.outside = S.st.outside + numOf(t.plots[best])
  t.plots[best] = 0
  Town.touch(t)
  if S.People and h then S.People.closed(t, best) end
  return best
end
-- Put up a building. now: it stands at once (when the world is made); otherwise it takes weeks
function Town.build(t, kind, now, owner, at)
  local k = K.list[kind]
  local i = at or pick(t, k) or k.cat ~= 'home' and owner ~= 2 and makeRoom(t)
  if not i then return end
  -- what stood when the world was made has its years behind it
  t.plots[i] = now and plot(kind, OPEN, 0, owner or (k.pub and 1 or 0), 4 + hash(S.st.seed, t.id, i, 61) % 7) or plot(kind, BUILD, K.weeks(k), owner or (k.pub and 1 or 0))
  Town.touch(t)
  return i
end
function Town.close(t, i, why)
  local k, p = Town.at(t, i)
  if k.cap > 0 and numOf(p) > 0 then S.st.outside = S.st.outside + numOf(p) end
  t.plots[i] = plot(p & 63, SHUT, 0, Town.ownerOf(p), condOf(p))
  Town.touch(t)
  if S.Hero and S.st.hero then S.Hero.closed(t, i, why) end
end

-- People come into the homes that have room and leave the fullest end of the list first
function Town.settle(t, n)
  local left = n
  for i = 1, #t.plots do
    if left == 0 then break end
    local p = t.plots[i]
    local k = K.list[p & 63]
    if k and k.cap > 0 and stageOf(p) == OPEN and (Town.ownerOf(p) ~= 2 or k.cap > 8) then
      local add = k.cap - numOf(p)
      if add > left then add = left end
      if add > 0 then t.plots[i] = p + (add << 8); left = left - add end
    end
  end
  S.st.outside = S.st.outside - (n - left)
  Town.touch(t)
  return n - left
end
function Town.leave(t, n)
  local left = n
  for i = #t.plots, 1, -1 do
    if left == 0 then break end
    local p = t.plots[i]
    local k = K.list[p & 63]
    if k and k.cap > 0 and stageOf(p) == OPEN then
      local out = numOf(p)
      if out > left then out = left end
      if out > 0 then t.plots[i] = p - (out << 8); left = left - out end
    end
  end
  S.st.outside = S.st.outside + (n - left)
  Town.touch(t)
end

-- How many buildings of a kind a town of this size keeps
local function wanted(t, k, pop)
  if k.id == 'clinic' and t.projects and (t.projects.clinic or t.projects.gift) then pop = math.max(pop, k.pop) end
  if k.cat == 'home' or k.cat == 'prod' then return nil end
  if k.from > S.year() or pop < k.pop then return 0 end
  if k.need == 'rail' and not Town.rail(t) then return 0 end
  if k.need == 'water' and W.around(t, 'w') == 0 then return 0 end
  local n = 1 + (k.per > 0 and (pop - k.pop) // k.per or 0)
  return n > k.max and k.max or n
end
-- The biggest home a town of this size builds, and the one it builds this time: a town is never of one kind of house
local function homeKind(t, pop)
  local top = pop < 150 and 1 or pop < 600 and 2 or pop < 2000 and 3 or 4
  if pop >= 2500 and S.year() >= K.list[K.by.block].from then top = 5 end
  local r = hash(S.st.seed, t.id, Town.scan(t).cap, 33) % 10
  local kind = r < 5 and top or r < 8 and top - 1 or top - 2
  return kind < 1 and 1 or kind, top
end
-- No land left: the smallest home that is smaller than the town now builds gives way to a bigger one on its plot
local function rebuild(t, kind)
  for low = 1, kind - 1 do
    for i = #t.plots, 1, -1 do
      local p = t.plots[i]
      if p & 63 == low and stageOf(p) == OPEN and Town.ownerOf(p) == 0 then
        t.plots[i] = setCond(p - low + kind, S.st.hero and 10 or 4 + hash(S.st.seed, t.id, i, 61) % 7) -- before the life begins the town is old already
        Town.touch(t)
        return true
      end
    end
  end
end
-- one empty building of a kind that the hero neither owns, works in nor lives in
local function spare(t, kind, home)
  local h = S.st.hero
  for i = #t.plots, 1, -1 do
    local p = t.plots[i]
    if p & 63 == kind and stageOf(p) == OPEN and Town.ownerOf(p) ~= 2 and (not home or numOf(p) == 0)
      and not (h and h.town == t.id and h.home and h.home.plot == i) then return i end
  end
end

-- The money of a town for a week: what its works sell outside comes in, pay goes to the residents, the residents
-- spend it in the town's own shops as far as those reach, and the rest leaves the town
local function money(t, c, e)
  local id, pay = t.id, S.pay
  local folk, biz, gov = { id, 'folk' }, { id, 'biz' }, { id, 'gov' }
  if c.jobs == 0 then return end
  local TL = S.Towns
  local pubE, prodE, tradeE = c.pub * e // c.jobs, c.prod * e // c.jobs, c.trade * e // c.jobs
  local budget = e * 500
  if budget > t.folk then budget = t.folk > 0 and t.folk or 0 end
  -- the town eats its own bread first: what its farms and fishermen bring, as far as the people need it
  local farmJobs = (c.n[K.by.farm] or 0) * K.list[K.by.farm].jobs + (c.n[K.by.fishery] or 0) * K.list[K.by.fishery].jobs
  local food = farmJobs * e // c.jobs * 1500
  local eat = c.res * 80
  if eat > budget * 2 // 5 then eat = budget * 2 // 5 end
  if food > eat then food = eat end
  pay(folk, biz, food, 'food')
  -- the rest goes to market: the road takes its share
  local reach = TL and TL.market(t) or 100
  pay('world', biz, (prodE * 1500 - food) * reach // 100, 'export')
  pay(biz, folk, (e - pubE) * 620, 'wages')
  pay(gov, folk, pubE * 620, 'wages')
  -- the town's tax on the pay and on what the works sell, at the mayor's rate; the country's on the pay, at the
  -- country's rate, into the country's treasury (97_state)
  local ct = TL and TL.tax(t) or 10
  pay(folk, gov, e * 620 * ct // 100, 'tax')
  pay(biz, gov, (prodE * 400 + tradeE * 200) * ct // 100, 'tax')
  local sa = TL and TL.stateAcc and TL.stateAcc(t)
  if sa then pay(folk, sa, e * 620 * TL.ntax(t) // 100, 'state') end
  budget = budget - food
  local here = budget * 13 // 20
  if here > tradeE * 2000 then here = tradeE * 2000 end
  here = here * (TL and TL.trade and TL.trade(t) or 100) // 100
  pay(folk, biz, here, 'trade')
  pay(folk, 'world', budget - here, 'import')
  pay(gov, 'world', c.halls * 200, 'upkeep')
  pay(biz, 'world', c.shops * 150, 'upkeep')
  -- an empty treasury is helped by the country, which may borrow for it; by the outside world only when the
  -- country is too deep in debt itself
  if t.gov < 0 then
    if sa and TL.canLend(t, -t.gov) then pay(sa, gov, -t.gov, 'subsidy') else pay('world', gov, -t.gov, 'subsidy') end
  end
  if t.biz < 0 then pay('world', biz, -t.biz, 'credit'); t.red = (t.red or 0) + 1 end
  -- a town keeps enough for its own great works; what is beyond goes to the country
  local top = c.res * 2500 + 100000
  if t.gov > top then pay(gov, sa or 'world', t.gov - top, 'remit') end
  top = c.jobs * 3000 + 50000
  if t.biz > top then pay(biz, 'world', t.biz - top, 'dividend') end
  top = c.res * 1500 + 10000
  if t.folk > top then pay(folk, 'world', t.folk - top, 'savings') end
end

-- A boarded-up building of the kind is opened again before a new one is built
local function reopen(t, kind)
  for i = 1, #t.plots do
    local p = t.plots[i]
    if p & 63 == kind and stageOf(p) == SHUT and condOf(p) >= 2 and Town.ownerOf(p) ~= 2 then
      t.plots[i] = plot(kind, OPEN, 0, Town.ownerOf(p), condOf(p) + 1)
      Town.touch(t)
      return i
    end
  end
end
-- One more home: an empty one opened again, a new one on free land, or a small home rebuilt into a bigger one.
-- Answers the room it adds at once (a home that is still being built adds none yet), or nil when nothing could be done
local function addHome(t, c, gen, room)
  local kind, top = homeKind(t, c.res + room)
  if not gen then
    for low = top, 1, -1 do if reopen(t, low) then return K.list[low].cap end end
    if (c.up[kind] or 0) > 0 then return end -- one is going up already
  end
  local cost = Town.cost(t, K.list[kind]) * 3 // 5
  if not gen and t.folk < cost then return end
  local old, add = c.cap, 0
  -- a town does not build over its last free land while a small house can still give way to a big one
  local tight = c.free <= #t.plots // 10 and #t.cells >= (t.id == 1 and 4 or 2)
  if tight and rebuild(t, top) then add = Town.scan(t).cap - old
  elseif not Town.build(t, kind, gen) then
    if not rebuild(t, top) then return end
    add = Town.scan(t).cap - old
  elseif gen then add = K.list[kind].cap end
  if not gen then S.pay({ t.id, 'folk' }, 'world', cost, 'build') end
  return add
end

-- One week of a town. gen: the world is being made: buildings stand at once, people come at once, no money moves.
-- Answers whether anything changed.
function Town.week(t, gen)
  local changed = false
  -- ruins are cleared only while the town lives: an abandoned one keeps them (88_towns)
  local lived = Town.scan(t).res > 0 and not (S.Towns and S.Towns.gone(t))
  -- building sites and closed doors
  for i = 1, #t.plots do
    local p = t.plots[i]
    local stage = p >> 6 & 3
    local own = S.st.self
    if stage == BUILD and not (own and own.t == t.id and own.i == i and Town.ownerOf(p) == 2) then
      local left = numOf(p) - 1
      if left <= 0 then
        t.plots[i] = plot(p & 63, OPEN, 0, Town.ownerOf(p), 10); changed = true
        if Town.ownerOf(p) == 2 then S.news(K.list[p & 63].cap > 0 and { 'Ваш дом достроен. Можно въезжать.', 'Your house is finished. You can move in.' } or { 'Ваше здание достроено.', 'Your building is finished.' }, t.id)
        elseif not gen then S.news({ '{1}: открылось новое здание — {2}.', '{1}: a new building has opened: {2}.' }, t.id, Town.pair(t), K.list[p & 63].name) end
      else t.plots[i] = p - 256 end
      Town.touch(t)
    elseif stage == SHUT and p & 63 > 0 then
      -- a closed building falls apart: a step every twelve weeks, down to a ruin; a ruin lies for years and is cleared
      local n, cond, own = numOf(p) + 1, condOf(p), Town.ownerOf(p)
      if cond > 0 and n >= 12 then
        t.plots[i] = plot(p & 63, SHUT, 0, own, cond - 1); Town.touch(t)
      elseif cond == 0 and n >= 250 then
        if own ~= 2 and lived then t.plots[i] = 0; Town.touch(t) end -- nobody clears ruins in a town nobody lives in
      else t.plots[i] = p + 256 end
    end
  end
  local c = Town.scan(t)
  local w, e, j = Town.labour(t)
  t.emp = e
  if not gen then money(t, c, e) end
  -- people follow work
  if w > j then
    local extra = w - j - (gen and 0 or w // 20)
    if extra > 0 then Town.leave(t, gen and extra * 5 // 2 or extra * 5 // 8 + 1); changed = true end
  elseif j > w then
    local need = (j - w) * 5 // 2 + 1
    local room = c.cap - c.res - (c.cap // 12 + 2) -- some rooms always stand free
    local tries = 0
    while room < need and tries < (gen and 40 or 1) do
      tries = tries + 1
      local add = addHome(t, c, gen, room)
      if not add then break end
      room = room + add
      c = Town.scan(t)
      changed = true
    end
    local come = need < room and need or room
    if come < 0 then come = 0 end
    come = come * (Town.pull and Town.pull(t) or 100) // 100
    if not gen and come > c.res // 40 + 3 then come = c.res // 40 + 3 end
    if come > 0 and Town.settle(t, come) > 0 then changed = true end
  end
  -- a town keeps a few rooms free: a newcomer must find a bed, and so must the hero
  c = Town.scan(t)
  if c.cap - c.res < c.cap // 12 + 2 and addHome(t, c, gen, c.cap - c.res) then changed = true end
  c = Town.scan(t)
  -- a quarter of the homes stand empty: one of them is boarded up
  if not gen and c.cap - c.res > c.cap // 4 and (S.st.day // 7 + t.id) % 4 == 0 then
    for kind = 1, 5 do
      local i = (c.n[kind] or 0) > 0 and spare(t, kind, true)
      if i and c.cap - c.res - K.list[kind].cap > c.cap // 5 then Town.close(t, i, 'empty'); changed = true; break end
    end
  end
  -- nobody lives where there is nothing to eat: a place with no food at all starts a farm of its own
  if not gen and c.res > 0 and not Town.has(t, 'food') and (c.n[K.by.farm] or 0) + (c.up[K.by.farm] or 0) == 0 then
    if reopen(t, K.by.farm) or Town.build(t, K.by.farm) then changed = true end
  end
  -- shops, schools and offices follow the people: one kind is looked at a week
  local from, to = 1, #K.list
  if not gen then t.turn = t.turn % #K.list + 1; from, to = t.turn, t.turn end
  for kind = from, to do
    local k = K.list[kind]
    local want = wanted(t, k, c.res)
    if want then
      local open = c.n[kind] or 0
      local all = open + (c.up[kind] or 0)
      if want > all then
        local cost = Town.cost(t, k)
        local who = k.pub and 'gov' or 'biz'
        if gen then
          if Town.build(t, kind, true) then changed = true end
        elseif reopen(t, kind) then
          S.pay({ t.id, who }, 'world', t[who] > cost // 4 and cost // 4 or 0, 'repair'); changed = true
        elseif k.pub and t.gov >= cost // 2 then
          if Town.build(t, kind) then
            S.pay('world', { t.id, 'gov' }, cost // 2, 'grant'); S.pay({ t.id, 'gov' }, 'world', cost, 'build'); changed = true
          end
        elseif not k.pub and t[who] >= cost then
          if Town.build(t, kind) then S.pay({ t.id, who }, 'world', cost, 'build'); changed = true end
        end
      elseif open > 0 and wanted(t, k, c.res * 5 // 4) < open then
        local i = spare(t, kind)
        if i then
          Town.close(t, i, 'few')
          if not gen then S.news({ '{1}: закрылось здание — {2}. Мало народу.', '{1}: a building has closed: {2}. Too few people.' }, t.id, Town.pair(t), k.name) end
          changed = true
        end
      end
      c = Town.scan(t)
    end
  end
  return changed
end

-- Once a year the works of a town change: a new one opens, or one shuts and its people go looking for bread
function Town.year(t)
  local st = S.st
  -- wear: in a year about every third building loses a step; the owner mends it when there is money for it
  local h = st.hero
  for i = 1, #t.plots do
    local p = t.plots[i]
    local k = K.list[p & 63]
    if k and stageOf(p) == OPEN then
      local cond, own = condOf(p), Town.ownerOf(p)
      local r = hash(st.seed, S.year(), t.id * 1000 + i, 31) % 100
      local mine = own == 2 or h and (h.home and h.home.town == t.id and h.home.plot == i or h.job and h.job.town == t.id and h.job.plot == i)
      -- the town's buildings wear as fast as the money for their upkeep allows: none, twice as fast; half as much
      -- again, half as fast (86_civic for the hero-mayor's town)
      local keep = k.pub and S.Civic and S.Civic.keep and S.Civic.keep(t, k)
      local wear = keep and S.clamp(60 - keep * 30 // 100, 15, 60) or 30
      -- wood wears faster than brick, stone slower still (75_house walls)
      if Town.wear then wear = wear * Town.wear(t, i) // 100 end
      if r < wear and cond > 1 then cond = cond - 1
      elseif r < 6 and cond == 1 and not mine and (Town.scan(t).n[p & 63] or 0) > 1 then Town.close(t, i, 'worn'); cond = nil end -- never the last of its kind
      if cond and own ~= 2 and cond <= 6 and not (keep and keep < 100) then
        local who = k.pub and 'gov' or k.cap > 0 and 'folk' or 'biz'
        local step = Town.fix(t, i)
        if t[who] >= step * 6 then S.pay({ t.id, who }, 'world', step * 2, 'repair'); cond = cond + 2 end
      end
      if cond and cond ~= condOf(t.plots[i]) then t.plots[i] = setCond(t.plots[i], cond); Town.touch(t) end
    end
  end
  local r = hash(st.seed, S.year(), t.id, 11) % 100
  local c = Town.scan(t)
  local pop = c.res
  if r < 12 then
    local id = (pop >= 3000 and S.year() >= 1925) and 'plant' or (pop >= 900 or pop >= 400 and Town.rail(t)) and 'factory' or pop >= 100 and 'workshop' or 'farm'
    if id == 'farm' and W.around(t, 'p') == 0 then return end
    local built = Town.build(t, K.by[id])
    if not built and id ~= 'farm' and id ~= 'workshop' then
      -- no land: a smaller works is rebuilt into a bigger one where it stands
      local low = K.by[id == 'plant' and 'factory' or 'workshop']
      for i = #t.plots, 1, -1 do
        local p = t.plots[i]
        if not built and p & 63 == low and stageOf(p) == OPEN and Town.ownerOf(p) == 0 and not (S.st.hero and S.st.hero.job and S.st.hero.job.town == t.id and S.st.hero.job.plot == i) then
          t.plots[i] = setCond(p - low + K.by[id], 10); Town.touch(t); built = true
        end
      end
    end
    if built then
      S.pay({ t.id, 'biz' }, 'world', Town.cost(t, K.list[K.by[id]]), 'build')
      S.news({ '{1}: начали строить — {2}. Будет работа.', '{1}: building has begun: {2}. There will be work.' }, t.id, Town.pair(t), K.list[K.by[id]].name)
    end
  elseif r < 18 then
    local list = {}
    for i = 1, #t.plots do
      local p = t.plots[i]
      local k = K.list[p & 63]
      -- the last place that feeds the town does not go under
      local feeds = (k and k.tags or ''):find('food', 1, true) and #Town.find(t, 'food') < 2
      if k and k.cat == 'prod' and stageOf(p) == OPEN and Town.ownerOf(p) ~= 2 and not feeds then list[#list + 1] = i end
    end
    if #list > 1 then
      local i = list[hash(st.seed, S.year(), t.id, 12) % #list + 1]
      local k = Town.at(t, i)
      S.news({ '{1}: закрылось — {2}. Люди остались без работы.', '{1}: closed down: {2}. People are out of work.' }, t.id, Town.pair(t), k.name)
      Town.close(t, i, 'bust')
    end
  end
end

-- A town is founded with the works its land and standing give it; the rest grows by the rules it will live by
function Town.found(t)
  local seed = S.st.seed
  local function h(n) return hash(seed, t.id, n, 21) end
  local plain, wood, hill, water = W.around(t, 'p'), W.around(t, 'f'), W.around(t, 'h'), W.around(t, 'w')
  local function put(id, n) for _ = 1, n do Town.build(t, K.by[id], true) end end
  local r = t.rank
  -- a city is founded on several hexes at once: the works then stand in the outer districts, not in the middle
  if r == 4 then for _ = 1, 3 do grow(t) end elseif r == 3 then grow(t) end
  if r == 1 then
    put('farm', plain > 0 and 1 + h(1) % 5 or 1)
    if water > 0 and h(2) % 2 == 0 then put('fishery', 1 + h(4) % 2) end
    if wood > 0 and h(3) % 2 == 0 then put('sawmill', 1) end
    if h(5) % 4 == 0 then put('workshop', 1) end
  elseif r == 2 then
    put('farm', 1 + h(3) % 3); put('workshop', 2 + h(1) % 4)
    if wood > 0 then put('sawmill', 1) end
    if water > 0 then put('fishery', 1) end
    if hill > 0 and h(2) % 2 == 0 then put('mine', 1) end
    if Town.rail(t) then put('factory', 1 + h(4) % 2) end
  elseif r == 3 then
    put('farm', h(3) % 3); put('workshop', 3 + h(4) % 4); put('factory', 3 + h(1) % 4)
    if hill > 0 and h(2) % 2 == 0 then put('mine', 1) end
  else
    put('workshop', 6); put('factory', 15 + h(1) % 4)
  end
  for _ = 1, 200 do if not Town.week(t, true) then break end end
  -- every town has its past: here and there a boarded-up house, a ruin, a works that did not last
  for i = 1, #t.plots do
    if t.plots[i] == 0 then
      local r = hash(seed, t.id, i, 62) % 100
      if r < (#t.plots > 72 and 30 or 9) then
        local kind = r % 3 == 0 and K.by.workshop or 1 + hash(seed, t.id, i, 63) % 2
        t.plots[i] = plot(kind, SHUT, hash(seed, t.id, i, 64) % 11, 0, r < 4 and 0 or 1 + r % 4)
      end
    end
  end
  Town.touch(t)
  -- a town built up to the last plot still has its gaps: a burnt-out house, a yard nobody claims, a house shut up
  if Town.scan(t).free < #t.plots // 12 then
    for i = 1, #t.plots do
      local p = t.plots[i]
      local k = K.list[p & 63]
      local r = hash(seed, t.id, i, 65) % 100
      if k and k.cap > 0 and r < 14 then
        S.st.outside = S.st.outside + numOf(p)
        t.plots[i] = r < 5 and 0 or plot(p & 63, SHUT, 0, 0, r < 10 and 0 or 1 + r % 4)
      end
    end
    Town.touch(t)
  end
  local c = Town.scan(t)
  t.folk, t.biz, t.gov = c.res * 300, c.jobs * 500, c.res * 100
  S.st.world = 0; S.st.worldBig = -1
  t.rank = nil
end
