-- The role-playing core of 0.29.0: checks, features, groups, memory of people, situations.
-- Run from Game: SIM_PKG=sim/pkg lua5.4 sim/tests/rpg.lua
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local failures = 0
local function check(ok, label)
  print(ok and 'PASS' or 'FAIL', label)
  if not ok then failures = failures + 1 end
end
local function life(origin, seed)
  local fake = dofile('sim/tests/fake.lua')({ timers = true, seed = seed or 9 })
  ctx = nil
  dofile(pkg .. '/index.lua')
  on_load(fake)
  local S = Sim
  S.Create.reroll()
  S.Create.p.age, S.Create.size = 20, 3
  S.begin(1910, nil, S.Create.p, origin or 1, '777', 1)
  for i = 1, 300 do if fake.turn() == 0 then break end end
  assert(S.Story.choose(1))
  S.U.home('hero')
  return S, fake
end
local S = life(1)
local h, C = S.st.hero, S.Check
-- 1, 2: the qualities decide
local function odds(stat, v, c) local was = h.stats[stat]; h.stats[stat] = v; local n = C.odds(c); h.stats[stat] = was; return n end
local mind = { s = { 4 }, dom = 'mind' }
check(odds(4, 9, mind) >= odds(4, 1, mind) + 50, 'high wits: much better at a mind check')
local phys = { s = { 1, 2 }, dom = 'phys' }
check(odds(1, 9, phys) > odds(1, 1, phys) + 40, 'high strength: better at a physical check')
check(odds(1, 9, mind) == odds(1, 1, mind), 'strength does not help a mind check')
-- 3: a maimed arm hinders what needs arms
do
  local c = { s = { 3 }, body = 'arms' }
  local before = C.odds(c)
  S.BodyParts.set(h, 'arms', 2)
  check(C.odds(c) < before - 10, 'a hurt arm lowers a check of the hands')
  S.BodyParts.set(h, 'arms', 0)
end
-- a roll: no chance of the world is spent; the same key on the same day gives the same result
do
  local rng = S.st.rng
  local a = C.roll({ s = { 4 } }, 'test')
  local b = C.roll({ s = { 4 } }, 'test')
  check(a == b and S.st.rng == rng, 'a check spends no chance of the world and repeats on the same day')
  local n, hit = 0, 0
  for d = 1, 400 do S.st.day = S.st.day + 1; n = n + 1; if C.roll({ s = { 4 }, d = 20 }, 'many') >= 0 then hit = hit + 1 end end
  local want = C.odds({ s = { 4 }, d = 20 })
  check(math.abs(hit * 100 // n - want) <= 8, 'the shown chance is the real chance (' .. want .. ' vs ' .. hit * 100 // n .. ')')
end
-- 9: the language changes nothing
do
  local c = { s = { 5, 11 }, sk = 'speech', dom = 'social' }
  S.setLang(true); local a = C.odds(c); local r1 = C.roll(c, 'lang')
  S.setLang(false); local b = C.odds(c); local r2 = C.roll(c, 'lang')
  S.setLang(true)
  check(a == b and r1 == r2, 'switching language changes neither odds nor result')
end
-- 4, 15: situations come only to the hero they fit; none at all is fine
do
  local seen = {}
  for i = 1, 300 do S.st.rpg = { next = 0, seen = {} }; local k = S.RPG.pick(); if k then seen[k] = true end end
  check(not seen.invest and not seen.bribe and not seen.comrade, 'a poor labourer meets no investor, no bribe, no comrade')
  check(seen.fire and seen.purse, 'common situations come')
  check(S.Self.choose({ 's_blind' }) == nil, 'no candidate fits: nothing is chosen')
end
-- skills: practice has a ceiling, a teacher goes higher, repeating an easy thing stops teaching
do
  h.sk = {}
  for i = 1, 200 do C.learn('med', 3) end
  local prac = C.sk('med')
  for i = 1, 200 do C.learn('med', 3, 'teacher') end
  check(prac < C.sk('med') and prac <= C.cap(), 'practice stops at its cap, a teacher teaches further')
  h.sk.speech = 60
  C.roll({ s = { 5 }, sk = 'speech', d = -20 }, 'easy')
  check(C.sk('speech') == 60, 'an easy deed teaches nothing to one who knows it')
end
-- a fire, played through the page: a child saved and remembered, the deed, the counters, the word on its way
do
  h.stats[1], h.stats[2] = 9, 9
  h.energy, h.mood, h.health = 100, 80, 100
  S.st.scenes = {}
  local pp0 = #h.pp
  local rep0 = #(h.repq or {})
  assert(S.Scene.push('rpg', { k = 'fire' }))
  S.U.home('scene')
  local rng = S.st.rng
  S.U.screens.scene()
  local b2 = S.U.screens.scene()
  check(S.st.rng == rng, 'drawing a situation twice spends no chance')
  local n = 0
  for _, row in ipairs(b2) do
    if row[1] == 'b' then n = n + 1; if n == 4 then check(row[5] ~= nil, 'the fire gear needs a fireman') end end
  end
  for _, row in ipairs(b2) do if row[1] == 'b' then row[3](); break end end
  local out = S.st.scenes[1] and S.st.scenes[1].out or ''
  check(out:find('ШАНСЫ') or out:find('шансы') or out:find('Помогло'), 'the result tells the reasons')
  check(S.Self.trail('brave') >= 1, 'stepping into a fire is a brave deed')
  local p = h.pp[#h.pp]
  local saved = #h.pp > pp0 and p.mem and p.mem[1]
  check(saved and (saved.k == 'saved' or saved.k == 'rescue'), 'the child is a person who remembers the hero')
  check(#(h.repq or {}) > rep0, 'the word of it is on its way to the circles')
  -- 7: the memory survives a save
  assert(S.save() and S.load())
  h = S.st.hero
  local q = h.pp[#h.pp]
  check(q.mem and q.mem[1].k == saved.k and q.rs and q.rs.gr > 0, 'the memory and gratitude survive a load')
end
-- a betrayal: the colleague, sacked, meets the hero again where he works
do
  local t = S.Hero.town()
  local p = S.Memory.meet(t, 30)
  assert(p and p.work > 0)
  S.Memory.remember(p, 'betray')
  check(S.Memory.atPlot(t, p.work) <= -25, 'a betrayed man where the hero applies speaks against him')
  local q = S.Memory.meet(t, 40)
  if q and q.work ~= p.work then S.Memory.remember(q, 'saved'); check(S.Memory.atPlot(t, q.work) >= 15, 'a grateful man speaks for him') end
  -- 6: the dead act no more
  for i = #h.pp, 1, -1 do if h.pp[i] == p then table.remove(h.pp, i) end end
  check(S.Memory.atPlot(t, p.work) > -25 or false, 'a man gone from the world no longer counts')
end
-- features: earned by the life, bad ones go
do
  h.cnt = h.cnt or {}
  h.cnt.danger = 5
  S.Perks.week()
  check(S.Perks.has('iron') and S.Perks.bonus('danger') >= 10, 'nerves of steel after five dangers')
  h.trail.crook = 8
  S.Perks.week()
  check(S.Perks.has('shady'), 'a bad name after much cheating')
  h.trail.honest = (h.trail.honest or 0) + 10
  S.Perks.week()
  check(not S.Perks.has('shady'), 'the bad name goes when the hero changes')
end
-- groups: a deed pleases one, angers another; the word takes three weeks
do
  h.rep, h.repq = {}, {}
  S.Self.mark('crook')
  check(S.Rep.get('police') == 0, 'the police do not know at once')
  -- days pass only when no page waits for an answer
  local function live(n) for i = 1, n do S.st.scenes = {}; S.Day.live(1) end end
  live(28)
  check(S.Rep.get('police') < 0 and S.Rep.get('crime') > 0, 'three weeks later the police and the underworld know')
end
-- 10: a move keeps the people
do
  local n = #h.pp
  local other
  for id in ipairs(S.st.towns) do if id ~= h.town then other = id; break end end
  h.town = other
  for i = 1, 7 do S.st.scenes = {}; S.Day.live(1) end
  check(#S.st.hero.pp >= n - 1, 'moving away does not take the people away')
end
-- 14: an old save without any of the new records loads and plays
do
  local st = S.st
  for _, p in ipairs(st.hero.pp) do p.mem, p.rs = nil, nil end
  st.hero.rep, st.hero.repq, st.hero.perks, st.hero.cnt, st.hero.sk, st.rpg = nil, nil, nil, nil, nil, nil
  assert(S.save() and S.load())
  local d0 = S.st.day
  local ok, err = pcall(function() for i = 1, 120 do S.st.scenes = {}; S.Day.live(1) end end)
  check(S.st.day >= d0 + 100, 'days pass')
  check(ok and not S.st.hero.dead or not ok and print(err), 'a life of an older build goes on')
  for _, k in ipairs({ 'rpg', 'perks', 'skills', 'rep' }) do
    S.U.home(k)
    local ok2, b = pcall(S.U.screens[k])
    check(ok2 and #b > 2, 'the page ' .. k .. ' draws')
  end
end
-- every situation can be answered every way without an error
do
  local bad = 0
  for i = 1, S.RPG.LIST.n do
    local e = S.RPG.LIST:get(i)
    for j = 1, #e[6] do
      S.st.scenes = {}
      S.Scene.push('rpg', { k = e[1] })
      S.U.home('scene')
      local n = 0
      for _, row in ipairs(S.U.screens.scene()) do
        if row[1] == 'b' then n = n + 1; if n == j and not row[5] then local ok, err = pcall(row[3]); if not ok then bad = bad + 1; print(e[1], j, err) end end end
      end
      S.st.hero.health, S.st.hero.dead = 80, nil
    end
  end
  check(bad == 0, 'every way out of every situation works')
end
print('Failed checks', failures)
if failures > 0 then os.exit(1) end
