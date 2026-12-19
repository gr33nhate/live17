-- Shared by the tests of the simulator: loads the sources and gives a bot that lives a life the way a person would
local MODS = { '00_base', '10_catalog', '20_world', '30_town', '40_hero', '41_body', '42_self', '43_rpg', '44_perks', '47_rep', '50_acts', '55_people', '57_routine', '80_save' }
dofile('sim/tests/strict.lua')
for _, f in ipairs(MODS) do dofile((os.getenv('SIM_SRC') or 'sim/src') .. '/' .. f .. '.lua') end
local S = Sim
local T = {}
function T.world(seed, year)
  local step = S.W.make(seed, year or 1900)
  while step() > 0 do end
  return S.st
end
-- all the money there is: it must never change. The world's account is kept in two numbers, so the sum is too
function T.money()
  local st = S.st
  local sum = st.world + (st.hero and st.hero.cash + st.hero.bank or 0)
  for _, t in ipairs(st.towns) do sum = sum + t.folk + t.biz + t.gov + (t.state or 0) end
  return sum % 1000000000, st.worldBig + sum // 1000000000
end
function T.people()
  local n = S.st.outside
  for _, t in ipairs(S.st.towns) do n = n + S.Town.pop(t) end
  return n
end
local A, Hero, Town, W = S.A, S.Hero, S.Town, S.W
local function try(id, i, x) return (A.run(A.by[id], i, x)) end
T.try = try
-- the cheapest home with room
local function room(t)
  local best, br
  for i = 1, #t.plots do
    if Town.roomAt(t, i) then
      local r = Town.rent(t, (Town.at(t, i)))
      if not br or r < br then best, br = i, r end
    end
  end
  return best, br
end
T.room = room
-- One day of a careful life. Answers what kept the bot from the basics: a table of flags
function T.day(bot)
  local st, h = S.st, S.st.hero
  local t = Hero.town()
  local flag = {}
  bot.jobless = h.job and 0 or (bot.jobless or 0) + 1
  -- health first
  if h.ill then
    if h.ill.sev == 2 or h.health < 40 then
      if not try('ward') then
        if not try('doctor') then flag.nocure = true end
      end
    elseif not try('doctor') then try('medicine') end
  end
  if h.dead then return flag end
  t = Hero.town()
  -- wants to study and there is no school for it here: go to the nearest town that has one
  if h.job and bot.study and h.edu < bot.study and h.cash + h.bank > 1500 and not Town.has(t, 'study' .. (h.edu + 1)) and not bot.going then
    local id, path = W.nearest(t.id, 'study' .. (h.edu + 1))
    if id then bot.going = id end
  end
  if bot.going then
    if bot.going == t.id then bot.going = nil
    else
      local path = W.route(t.id, bot.going)
      local mode
      for n = #W.MODES, 1, -1 do
        if not mode and not A.can(A.by.go, nil, { to = path.first, mode = W.MODES[n] }) then mode = W.MODES[n] end
      end
      if mode then try('go', nil, { to = path.first, mode = mode }); bot.moves = (bot.moves or 0) + 1; t = Hero.town() end
    end
  end
  -- no work for three weeks: go where work is said to be
  if bot.jobless > 21 and h.cash > 60 then
    local best, mode = Hero.rumour(t)
    best = best and best.id
    if not best then
      local bp
      for _, r in ipairs(W.roadsOf(t.id)) do
        local nb = r[1] == t.id and r[2] or r[1]
        local p = Town.pop(st.towns[nb])
        if (not bp or p > bp) and not (bot.from == nb) then best, bp = nb, p end
      end
    end
    if best then
      for n = #W.MODES, 1, -1 do
        if not mode and not A.can(A.by.go, nil, { to = best, mode = W.MODES[n] }) then mode = W.MODES[n] end
      end
      if mode then bot.from = t.id; try('go', nil, { to = best, mode = mode }); bot.jobless = 0; bot.moves = (bot.moves or 0) + 1; t = Hero.town() end
    end
  end
  -- a roof: a room here, and no rent paid for a room left behind
  if not (h.home and h.home.town == t.id) then
    local i = room(t)
    if i and try('rent', nil, i) then elseif h.home and h.home.rent then try('leave_home') end
    if not (h.home and h.home.town == t.id) then flag.noroom = true end
  end
  -- work
  if h.job and h.job.town == t.id then
    if not h.ill and S.weekday() <= 6 then if not try('shift') then flag.noshift = true end end
    if st.day % 28 == 3 then try('raise') end
  end
  if not h.job then
    for _, v in ipairs(Hero.vacancies(t)) do
      if not h.job and not Hero.unfit(v.tier) then try('apply', nil, v) end
    end
    if not h.job then
      for _, i in ipairs(Town.find(t, 'odd')) do try('odd', i) end
    end
  elseif bot.climb then
    for _, v in ipairs(Hero.vacancies(t)) do
      if v.tier > h.job.tier and not Hero.unfit(v.tier) then try('apply', nil, v) end
    end
  end
  -- bread
  if h.stock < 5 then if not try('buy_food') and h.stock == 0 and h.food < 50 then if not try('meal') then flag.nofood = true end end end
  if h.food < 40 and h.stock == 0 then try('meal') end
  -- school in the evenings, then a little joy
  if bot.study and h.edu < bot.study and h.cash > 200 then try('study' .. (h.edu + 1)) end
  if h.clean < 40 then try('wash') end
  if h.mood < 55 then
    for _, id in ipairs{ 'drink', 'movie', 'dance', 'walk', 'pray', 'stroll' } do if h.mood < 55 and h.cash > 100 then try(id) end end
    if h.mood < 55 then try('stroll') end
  end
  if h.cash > 1500 and Town.has(t, 'bank') then try('put', nil, h.cash - 800) end
  if h.cash < 100 and h.bank > 0 then try('take', nil, h.bank < 500 and h.bank or 500) end
  -- the night
  if not h.dead then
    if not try('sleep_home') then
      local done = try('sleep_inn')
      if not done then
        for _, p in ipairs(h.pp) do if not done and try('stay', nil, p) then done = true end end
      end
      if not done then try('sleep_out'); flag.street = true end
    end
  end
  return flag
end
return T
