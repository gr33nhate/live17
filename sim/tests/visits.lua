-- 0.45. People take the first step and the town remembers: every page with every answer in both languages, the reasons
-- people come, what a town writes down, how it comes back, and what is left to the heir.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/visits.lua
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 12 })
fake.files['simlang.txt'] = 'ru'
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local bad, seen = 0, 0
local function check(ok, ...) if not ok then bad = bad + 1; if bad < 40 then print('BAD', ...) end end end
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
idle()
local function life(age, y)
  S.Create.reroll(); S.Create.p.age, S.Create.size = age, 1
  S.begin(y or 1930, 2, S.Create.p, 1, '777', 1); idle()
  local h = S.st.hero
  S.st.scenes = {}; h.cash = 5000000; h.day0 = h.day0 - 400
  return h
end
local layout
local function read(where)
  on_draw(fake, canvas)
  layout = layout or dofile('sim/tests/layout.lua')(canvas, S.U, function(at, what) check(false, at, what) end)
  layout(where)
  check(not S.err, where, S.err); S.err = nil
  for _, o in ipairs(canvas:ops()) do
    if o[1] == 'T' then
      seen = seen + 1
      local s = tostring(o[6])
      check(o[3] >= 0 and o[3] + o[4] <= 800, where, 'below the screen', s)
      check(not s:find('[{}|]') and not s:find('<', 1, true) and not s:find('nil', 1, true) and not s:find('  ', 1, true), where, s)
    end
  end
end
local V, P, M = S.Visits, S.People, S.Memory
local function well(h) h.jail, h.army, h.dead, h.ail, h.ill, h.health, h.mood, h.energy, h.food = nil, nil, nil, nil, nil, 100, 70, 100, 90 end
local function friend(h, f, rel, age, town)
  return P.add({ f = f, n = S.rnd(12), s = S.rnd(16), age = age or 35, town = town or h.town, rel = rel, met = S.st.day - 400, last = S.st.day, lent = 0, home = V.plot(S.Hero.town(), 3, true), work = V.plot(S.Hero.town(), 5, false) }, true)
end
-- 1. every page, every answer, a man and a woman, both languages
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  local h = life(40)
  for f = 0, 1 do
    h.sex = f + 1
    h.pp = {}
    local p = friend(h, f == 1, 60)
    M.remember(p, 'loan'); M.remember(p, 'refuse')
    local other = S.st.towns[h.town % #S.st.towns + 1].id
    V.note('work', h.town, 'well'); V.note('biz', h.town, 'shop')
    for i = 1, 93 do
      for k = 1, 3 do
        for _ = 1, 3 do
          well(h); h.cash = 5000000
          while #h.pp > 4 do table.remove(h.pp) end
          p.town, p.work = i % 2 == 0 and other or h.town, i % 3 == 0 and 0 or p.work
          local a = { i = i, uid = M.id(p), f = p.f and true or false, n = p.n, s = p.s, c = p.town, w = i <= 5 and 'loan' or 'refuse', y = 1932, g = 1, e = 5, x = 'well', dk = 'work' }
          S.st.scenes = {}
          check(S.Scene.push('visit', a), 'push', i)
          local d = S.Scene.defs.visit
          check(#d.o >= 2, i, 'answers')
          if d.o[k] then
            S.U.home('hero'); S.U.go('scene'); idle(); read('page ' .. i)
            check(not d.o[k].can or not d.o[k].can(a), i, 'can')
            local before = S.st.world + h.cash + h.bank; for _, t in ipairs(S.st.towns) do before = before + t.folk + t.biz + t.gov + (t.state or 0) end
            local out = d.o[k][2](a)
            local after = S.st.world + h.cash + h.bank; for _, t in ipairs(S.st.towns) do after = after + t.folk + t.biz + t.gov + (t.state or 0) end
            check(before == after, i, 'money appeared', after - before)
            if ru then
              -- a name after a word that asks for a case, and the endings that are easily spoiled
              local nm = S.T((P.pairs(p))):match('^%S+')
              for _, s in ipairs { d.t(a), d.x(a), d.o[k][1](a), out } do
                for w in ('у У от с к для без семье Рукой Почерк только убедили Предложить'):gmatch('%S+') do check(not (' ' .. s):find('[ «(]' .. w .. ' ' .. nm .. '[ ,.:]'), i, 'the case of the name', s) end
                for w in ('ёсла ёла ённа пришёла ушёла'):gmatch('%S+') do check(not s:find(w, 1, true), i, 'the ending', s) end
              end
            end
            check(type(out) == 'string' and #out > 10 and not out:find('[{}|<]'), i, k, out)
            S.st.scenes[1].out, S.st.scenes[1].ol = out, ru and 1 or 0
            read('outcome ' .. i)
          end
        end
      end
    end
  end
end
S.setLang(true)
-- the poor cannot pay
do
  local h = S.st.hero
  h.cash = 0
  S.st.scenes = { { id = 'visit', a = { i = 4, f = false, n = 1, s = 1, y = 1932, w = 'loan' } } }
  check(S.Scene.defs.visit.o[1].can(S.st.scenes[1].a), 'no money, no spoon')
end
-- 2. people come for what is true of them; each page once
local h = life(45)
h.pp = {}
local a, b, c = friend(h, true, 40), friend(h, false, 30, 70), friend(h, false, 50, 20)
M.remember(a, 'saved'); M.remember(a, 'loan')
local pages, who = {}, {}
for w = 1, 52 * 14 do
  S.st.day = S.st.day + 7; S.st.scenes = {}; well(h); h.cash = 5000000
  h.age0 = 45 - (S.st.day - h.day0) // 336
  for _, p in ipairs { a, b, c } do p.rel = math.max(p.rel, 40) end
  S.fire('week')
  for _, e in ipairs(S.st.scenes) do
    if e.id == 'visit' then
      check(not pages[e.a.i], 'the same page again', e.a.i)
      pages[e.a.i] = 1
      if e.a.uid then
        local last = who[e.a.uid]
        check(not last or S.st.day - last >= 336, 'too soon', e.a.uid); who[e.a.uid] = S.st.day
        if e.a.i <= 5 then check(e.a.w == 'saved' or e.a.w == 'loan', 'the reason', e.a.w) end
      end
    end
  end
end
local n = 0; for _ in pairs(pages) do n = n + 1 end
check(n >= 14, 'visits in fourteen years', n)
-- 3. the town writes down what was done, once in three years, and only what it can know
h = life(30)
local T0 = h.town
S.Self.mark('brave'); S.Self.mark('brave'); S.Self.mark('greedy'); S.Self.mark('careful')
check(#S.st.tm == 2 and S.st.tm[1].k == 'brave' and S.st.tm[2].k == 'mean', 'two deeds', #S.st.tm)
S.st.day = S.st.day + 1100; S.Self.mark('brave')
check(#S.st.tm == 3, 'another time after three years')
h.jail = { left = 5 }; S.Self.mark('kind'); h.jail = nil
check(#S.st.tm == 3, 'the town does not see into the prison')
for _, id in ipairs { 'well', 'patrol', 'water' } do S.Civic.project(S.Hero.town(), id, 100) end
check(#S.st.tm == 6 and V.sum(T0) == 1, 'gifts are remembered', #S.st.tm, V.sum(T0))
local found; for _, r in ipairs(S.Self.regardParts(S.Hero.town())) do if r[2]:find('помнит') then found = r[1] end end
check(found == 1, 'it counts in the regard', found)
h.mayor = T0; S.st.scenes = {}; S.fire('week'); h.mayor = nil; S.st.scenes = {}; well(h); S.fire('week')
local k = {}; for _, e in ipairs(S.st.tm) do k[e.k] = (k[e.k] or 0) + 1 end
check(k.mayor == 1, 'the office', k.mayor)
S.U.home('hero'); S.U.go('tmem'); idle(); read('tmem'); S.U.home('hero'); S.U.go('city'); idle(); read('city')
-- it comes back in that town, two years on
local got, back = {}, 0
h.vs = {}; for i = 1, 52 do h.vs[i] = 1 end
for w = 1, 52 * 12 do
  S.st.day = S.st.day + 7; S.st.scenes = {}; well(h); h.cash = 5000000
  h.town = T0; h.age0 = 30 - (S.st.day - h.day0) // 336
  S.fire('week')
  for _, e in ipairs(S.st.scenes) do if e.id == 'visit' then check(e.a.i > 52, 'the town speaks'); back = back + 1; got[e.a.dk or 'ret'] = 1 end end
end
check(back >= 8 and got.brave and got.work, 'it comes back', back)
-- a return after a year away
local far = T0 % #S.st.towns + 1
h.ws = nil
for w = 1, 60 do S.st.day = S.st.day + 7; S.st.scenes = {}; well(h); h.town = far; S.fire('week') end
h.town = T0; h.vt, h.vn = true, 0
S.st.day = S.st.day + 7; S.st.scenes = {}; well(h); S.fire('week')
check(h.tback == T0 or #S.st.scenes > 0, 'the return is noticed', h.tback)
-- a sentence is remembered; softened, it weighs half
h.traits.record, h.traits.recDay, h.shame = true, S.st.day - 700, T0
S.st.day = S.st.day + 7; S.st.scenes = {}; well(h); S.fire('week')
local cr; for _, e in ipairs(S.st.tm) do if e.k == 'crime' then cr = e end end
check(cr and cr.d == h.traits.recDay, 'the sentence')
-- 4. the heir: the deeds are an ancestor's now
S.save()
local name = S.Hero.name(h)
S.Family.kid(false, 25, 2)
h.dead = { cause = 'age', age = 60, day = S.st.day, town = T0 }
check(S.Family.continueAs(1), 'goes on'); idle()
h = S.st.hero
check(S.st.tmn == 2 and S.st.tmo[1], 'another one lives now', S.st.tmn)
h.town = T0
h.vs = {}; for i = 1, 52 do h.vs[i] = 1 end
local kin = 0
h.day0 = h.day0 - 400
for w = 1, 52 * 14 do
  S.st.day = S.st.day + 7; S.st.scenes = {}; well(h); h.cash = 5000000
  h.town = T0; h.age0 = 30 - (S.st.day - h.day0) // 336
  S.fire('week')
  for _, e in ipairs(S.st.scenes) do
    if e.id == 'visit' and e.a.g == 1 then
      kin = kin + 1; S.st.scenes = { e }; S.U.home('hero'); S.U.go('scene'); idle(); read('heir')
      check(S.Scene.defs.visit.x(e.a):find(name, 1, true), 'the name of the one before')
      break
    end
  end
end
check(kin >= 3, 'the family is remembered', kin)
S.U.home('hero'); S.U.go('tmem'); idle(); read('tmem heir')
-- never more than forty, whatever is done
for i = 1, 60 do V.note('brave', T0, nil, S.st.day + i * 1100) end
check(#S.st.tm <= 40, 'forty at most', #S.st.tm)
S.save(); check(S.saved(), 'saved')
print('texts read', seen, 'errors', bad)
if bad > 0 then os.exit(1) end
print('visits OK')
