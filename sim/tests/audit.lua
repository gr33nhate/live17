-- 0.49. What the audit before the release found, one check for each: the people of the stories, prison, the army and the
-- road, the hospital, the heir, pledges and the words that belong to them.   SIM_PKG=sim/pkg lua5.4 sim/tests/audit.lua
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 11 })
fake.files['simlang.txt'] = 'ru'
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local U, A, Y, Town, Hero = S.U, S.A, S.Story, S.Town, S.Hero
local bad, n = 0, 0
local function check(ok, ...) n = n + 1; if not ok then bad = bad + 1; print('BAD', ...) end end
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
idle()
local function id(o) for i, x in ipairs(Y.ORIGINS) do if x.id == o then return i end end end
local function life(o, age, seed, y)
  S.Create.reroll(); S.Create.p.age, S.Create.size = age or 17, 2
  S.begin(y or 1930, 2, S.Create.p, id(o or 'plain'), tostring(seed or 777), 1); idle()
  local h = S.st.hero
  S.st.scenes = {}; h.cash, h.energy = 500000, 100
  return h, Hero.town(), S.st
end
local function who(h, ru) for _, q in ipairs(h.pp) do if q.name and S.T(q.name):find(ru, 1, true) then return q end end end
local function texts(name, arg) -- the words of a page
  local out = {}
  for _, b in ipairs(U.screens[name](arg)) do for _, v in ipairs(b) do if type(v) == 'string' then out[#out + 1] = v end end end
  return table.concat(out, ' ')
end
local told = {}
do local k = S.news; S.news = function(p, t, ...) local a = { ... }; for i, v in ipairs(a) do if type(v) == 'table' then a[i] = S.T(v) end end told[#told + 1] = S.F(S.T(p), table.unpack(a)); return k(p, t, ...) end end
local function said(w) for _, s in ipairs(told) do if s:find(w, 1, true) then return true end end end

-- 1. the people of the stories have the age the words give them, a home and a trade that suits them
for o, e in pairs { deaf = { 'Аким', 60, 70 }, prison = { 'Гриша', 18, 40 }, sailor = { 'Боцман', 45, 60 } } do
  local h = life(o); local q = who(h, e[1])
  check(q and q.age >= e[2] and q.age <= e[3] and q.home > 0, 'age and home', o, q and q.age, q and q.home)
end
for seed = 1, 6 do
  local h, t = life('plain', 17, seed)
  local s = S.st.story; s.ch, s.pend = 2, true
  h.town = s.cid; Y.choose(3)
  local q = who(h, 'Евсей')
  check(q and q.age >= 60 and q.home > 0, 'Yevsey is an old man', q and q.age)
  local w = q and q.work > 0 and Town.at(S.st.towns[q.town], q.work).id or 'shop'
  check(w == 'shop' or w == 'market' or w == 'cafe', 'a baker', w)
  -- the letter of somebody who lives in the same town does not come from another one
  s.day = s.day - 60; check(Y.check() and s.n == 12, 'the letter is brought by hand', s.n)
end
do -- the one who sat for the camera knows Rosa; the sister is near in years, and is not a parent
  local h = life('face'); Y.choose(1); check(who(h, 'Роза'), 'Rosa is an acquaintance')
  h = life('orphan'); local s = S.st.story; s.ch, s.pend = 3, true; h.town = s.cid; Y.choose(1)
  local q = who(h, 'Нина'); check(q and math.abs(q.age - 17) <= 4, 'the sister', q and q.age)
  check(S.People.withSister() and not texts('home'):find('родител'), 'a room at the sister\'s')
end
do -- a second cane is not made
  local h = life('lame'); local s = S.st.story; s.ch, s.pend = 2, true; h.town = s.cid
  check(Y.choose(2) and h.things[15] == 1, 'one cane', h.things[15])
end
do -- the journal gives the sum that was asked
  local h = life('village'); local s = S.st.story; s.ch, s.pend = 2, true; told = {}
  check(Y.choose(1) and said('$8') and not said('$20'), 'the sum in the journal')
end
for seed = 1, 10 do -- clean air
  life('lungs', 17, seed); local t = S.st.towns[S.st.story.cid]; local from = Hero.town()
  local function smoke(x) return Town.count(x, 'factory') + Town.count(x, 'plant') + Town.count(x, 'mine') end
  check(S.Civic.scales(t).clean > S.Civic.scales(from).clean or smoke(t) == 0, 'the doctor sends to clean air', seed)
  check(smoke(t) == 0, 'no chimney there', seed)
end
do -- prison and the front hold a story back
  local h = life('refugee'); local s = S.st.story; s.ch, s.pend, s.n = 2, false, 1; h.shifts = 400
  h.jail = { left = 50, total = 50, served = 0, act = 1, day = S.st.day, next = 1e6, resp = 15, guard = 50, dig = 0, asked = -99 }
  check(not Y.check() and s.ch == 2, 'not in prison'); h.jail = nil; h.army = true
  check(not Y.check(), 'not at the front'); h.army = nil; check(Y.check(), 'and then it goes on')
end
do -- a house that is sold is not a fate lived
  local h = life('heir'); local n0 = Y.lived(); local s = S.st.story; s.pend = false
  local t = Hero.town(); t.plots[h.home.plot] = t.plots[h.home.plot] & ~(3 << 16); Y.check()
  check(s.ended and Y.lived() == n0, 'a sold house does not count')
end
do -- those the letter calls gone are gone
  local h = life('debt', 50); local q = { name = nil }
  local s = S.st.story; s.ch, s.pend = 3, true; Y.choose(1); check(who(h, 'Лазарь'), 'Lazar')
  h.day0 = h.day0 - 400; check(Y.later() and S.st.story.id == 'past' and not who(h, 'Лазарь'), 'Lazar has died')
  -- a story put aside at its beginning does not come back
  h = life('debt', 50); h.day0 = h.day0 - 400; S.st.story.off = true
  check(Y.later() and S.st.story.id ~= 'past', 'nothing to come back', S.st.story.id)
end

-- 2. prison, the front, the hospital
local function lock(h) h.jail = { left = 500, total = 500, served = 0, act = 1, day = S.st.day, next = 1e6, resp = 15, guard = 50, dig = 0, asked = -99, ch = { 'debt' } } end
do
  local h, t = life(); lock(h)
  local to; for i = 1, #S.st.towns do if i ~= t.id then to = i; break end end
  for _, m in ipairs { 'foot', 'ride' } do S.Road.start(m, to) end
  for k = 1, 4 do S.Road.buy(k, to) end
  for m = 480, 840, 60 do S.st.min = m; S.Road.lift(to) end
  check(h.town == t.id and not S.st.way, 'nobody drives away from prison')
  check(#U.screens.trip(to) == 2, 'the page says why')
  h.prom = { { w = { uid = 1 }, k = 'visit', due = S.st.day - 1 } }
end
do -- five days in hospital are not truancy
  local h, t = life()
  local i; for k = 1, #t.plots do if Town.isOpen(t, k) and Town.at(t, k).id == 'market' then i = k end end
  Hero.hire(t, i, 1); h.ill = { sev = 2, days = 0, len = 9, k = 1 }; h.job.miss = 0
  A.by.ward.run(h, t); check(h.job and h.job.miss == 0, 'the job is kept', h.job and h.job.miss)
end
do -- a court waits for a soldier, a mayor in prison is no mayor
  local h, t = life()
  S.Law.open(t.id, 'robbery', 1000, 90, 1); h.army = true
  S.st.day = S.st.day + 10; S.fire('night', 'home'); check(not h.jail and #S.st.law.cs == 1, 'the court waits')
  h.army = nil
  h, t = life(); h.mayor = t.id; S.Civic.scales(t)
  S.st.civ = { t = {}, hits = {}, gw = {}, trail = {}, next = S.st.day + 90, st = 2, dirt = 0, honor = 0,
    of = { c = t.id, left = 48, appr = 60, susp = 0, took = 0, terms = 0, next = S.st.day + 10, tax = 10, b = {}, away = 0, acc = 0, debt = 0 } }
  S.Law.jail('robbery', 90); check(not h.mayor and not S.st.civ.of, 'the office is lost')
end

-- 3. the heir
do
  local h, t = life('plain', 40)
  local q = { f = h.sex == 1, n = 3, s = 4, age = 30, town = t.id, rel = 80, met = S.st.day, lent = 200, home = h.home and h.home.plot or 0, work = 0, mate = 3, love = 80, seen = S.st.day }
  h.pp[#h.pp + 1] = q
  local m = { f = false, n = 5, s = 6, age = 45, town = t.id, rel = 80, met = S.st.day, lent = 300, home = 1, work = 0 }
  h.pp[#h.pp + 1] = m; S.School.tutor(m, 7, 100)
  S.Law.open(t.id, 'robbery', 1000, 90, 1); S.st.sw = { r = 50, ht = {}, g = {}, tf = {}, dd = {}, k = 2, rk = 0, en = 0, nb = 0 }
  S.Money.medical(4000)
  S.Family.kid(true, 3, 2); S.st.fam.due = S.st.day + 50
  h.dead = { cause = 'age', age = 40, day = S.st.day, town = t.id }
  check(S.Family.continueAs('sp'), 'goes on'); idle()
  local g = S.st.hero
  check(not (S.st.law and S.st.law.cs[1]), 'not tried for another'); check(not (S.st.sw and S.st.sw.k == 2), 'no gang')
  check(S.Money.owed() == 0, 'personal loans are gone', S.Money.owed())
  for _, p in ipairs(g.pp) do check(not p.trade and (p.lent or 0) == 0, 'no teacher and no debts of the late one') end
  check((g.sex == 2) == (S.st.fam.due ~= nil), 'the child she carries')
end

-- 4. a pledge is paid off when it is sold
do
  local h, t = life(); h.cash = 5000000
  local i; for k = 1, #t.plots do if Town.isOpen(t, k) and Town.at(t, k).id == 'shop' and Town.ownerOf(t.plots[k]) == 0 then i = k end end
  if i then
    t.plots[i] = t.plots[i] | 2 << 16
    local ln = S.st.mon and S.st.mon.ln; if not ln then S.Money.owed(); ln = S.st.mon.ln end
    ln[1] = { k = 'g', p = 9000, r = 100, w = 200, s = 0, t = t.id, at = t.id * 1000 + i }
    A.by.sell.run(h, t, nil, i); check(#ln == 0, 'the loan is paid', #ln)
  end
end
-- 5. whoever is dear is not "someone you knew"
do
  local h = life('plain', 40); told = {}
  for _, p in ipairs(h.pp) do p.age = 250 end
  if #h.pp > 0 then S.People.year(); check(said('мать') or said('отец'), 'the parents by name'); check(not said('знакомый'), 'not an acquaintance') end
end
-- 6. the pages of events: sums, purses, the people of a page
local Scene = S.Scene
local function money(s) return s:find('%$%d[%d,]*%.%d+%.%d') or s:find('[{}]') end
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  local h, t = life('plain', 30)
  local function page(id, a)
    S.st.scenes = {}; if not Scene.push(id, a) then return end
    U.home('scene')
    for _, b in ipairs(U.screens.scene()) do for _, v in ipairs(b) do if type(v) == 'string' then check(not money(v), id, a.k or a.id, v) end end end
    return U.screens.scene()
  end
  local function open(l) local k = 0; for _, b in ipairs(l) do if b[1] == 'b' and not b[5] then k = k + 1 end end return k end
  for i = 1, S.RPG.LIST.n do page('rpg', { k = S.RPG.LIST:get(i)[1] }) end
  h.cash = 0
  for _, id in ipairs { 'comrade', 'check' } do local l = page('rpg', { k = id }); check(l and open(l) == 1, id, 'an empty purse pays for nothing', l and open(l)) end
  for k = 1, 12 do for _, n in ipairs { 2, 3, 5 } do
    if pcall(Scene.push, 'sw' .. n, { k = k, w = 1, m = 400 }) then S.st.scenes = {} end
  end end
  -- each heist by its price
  h.cash = 9000000
  page('he_pick', {})
  -- the words of a page say who it was
  for _ = 1, 12 do
    for id, e in pairs { wedding = { 1, false }, loan = { 1, false } } do
      h.pp, h.prom = {}, {}; S.st.scenes = {}; Scene.push('rpg', { k = id })
      local n = e[1]
      for _, b in ipairs((function() U.home('scene'); return U.screens.scene() end)()) do if b[1] == 'b' then n = n - 1; if n == 0 then b[3](); break end end end
      local q = h.pp[#h.pp]; check(q and q.f == e[2], id, 'a man')
    end
  end
end
S.setLang(true)
-- 7. a wife is not a chance friend; a boy has no son at sea; work pages come at work
do
  local h, t = life('plain', 30)
  local q = { f = h.sex == 1, n = 3, s = 4, age = 30, town = t.id, rel = 80, met = 1, lent = 0, home = 1, work = 0, mate = 3, love = 80, seen = S.st.day }
  h.pp = { q }
  for _ = 1, 400 do S.st.day = S.st.day + 1; S.st.scenes = {}; q.seen = S.st.day; S.fire('night', 'home') end
  check(not q.vi, 'no friend story for a wife')
  for _, age in ipairs { 8, 20, 70 } do
    for n = 1, 12 do
      local p = { f = false, n = n, s = 2, age = age, town = t.id, rel = 50, met = 1, lent = 0, home = 1, work = 0 }
      h.pp = { p }; S.st.scenes = {}
      for _ = 1, 60 do S.st.day = S.st.day + 1; S.st.scenes = {}; p.age, p.rel = age, 50; S.fire('night', 'home'); if p.vi then break end end
      check(age > 8 and true or not p.vi, 'no story of a child', age, p.vi)
      if age == 20 and p.vi then check(p.vi == 5 or p.vi == 7 or p.vi == 8, 'a story of his years', p.vi) end
    end
  end
end
-- 1.0.0: the finds of thirty lives
do
  check(S.F('Term: {1}. Next', '3 mo.') == 'Term: 3 mo. Next', 'no double point', S.F('Term: {1}. Next', '3 mo.'))
  check(S.F('Term: {1}. Next', '3') == 'Term: 3. Next', 'the point stays')
  check(S.F('{1}...', 'So.') == 'So...', 'three points', S.F('{1}...', 'So.'))
  for k = 1, 6 do
    local h = life('plain', 18 + k)
    for _, p in ipairs(h.pp) do if p.kin then check(p.s == h.s, 'parents have the surname of the hero', p.s, h.s) end end
  end
  local h, t = life('plain', 30)
  local free = { come = 1, omen = 1, gwo = 1, green = 1, secret = 1, tl_warn = 1, tl_sick = 1, tl_tax = 1, tl_empty = 1, bz = 1 }
  S.Law.jail(nil, 2000)
  local seen = {}
  for _ = 1, 500 do
    if not h.jail or h.dead then break end
    S.st.day = S.st.day + 1; S.st.scenes = {}; h.health, h.energy, h.food = 80, 80, 80
    S.fire('night', 'home'); if S.st.day % 7 == 0 then S.fire('week') end
    for _, e in ipairs(S.st.scenes) do seen[e.id] = 1 end
  end
  for k in pairs(free) do check(not seen[k], 'a page of free people in prison', k) end
end
check(not S.err, S.err)
print('checks', n, 'bad', bad)
if bad > 0 then os.exit(1) end
print('audit OK')
