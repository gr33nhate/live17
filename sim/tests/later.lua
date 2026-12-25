-- 0.44. The second half of a life: every story of the turns with every answer, the beginning that comes back, the
-- pages of an age, the grandchildren and the one who goes on.   SIM_PKG=sim/pkg lua5.4 sim/tests/later.lua
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 11 })
fake.files['simlang.txt'] = 'ru'
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local bad, seen = 0, 0
local function check(ok, ...) if not ok then bad = bad + 1; if bad < 40 then print('BAD', ...) end end end
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
idle()
local function life(age, origin, y)
  S.Create.reroll(); S.Create.p.age, S.Create.size = age, 1
  S.begin(y or 1930, 2, S.Create.p, origin or 1, '777', 1); idle()
  local h = S.st.hero
  S.st.scenes = {}; h.cash = 5000000; h.day0 = h.day0 - 400
  return h
end
-- the words of the page on top: nothing unfilled is left in them
local layout
local function read(where)
  on_draw(fake, canvas)
  layout = layout or dofile('sim/tests/layout.lua')(canvas, S.U, function(at, what) check(false, at, what) end)
  layout(where)
  for _, o in ipairs(canvas:ops()) do if o[1] == 'T' then check(o[3] >= 0 and o[3] + o[4] <= 800, where, 'below the screen', o[6]) end end
  for _, o in ipairs(canvas:ops()) do
    if o[1] == 'T' then
      seen = seen + 1
      local s = tostring(o[6])
      check(not s:find('[{}|]') and not s:find('<', 1, true) and not s:find('?? ', 1, true) and not s:find('nil', 1, true), where, s)
    end
  end
end
local Y = S.Story
local NEW = { 'other', 'grown', 'bench', 'roof', 'loan', 'past', 'pupil', 'chair', 'oppo', 'pulse', 'voyage', 'memo', 'apple', 'share', 'summer' }
local function kid(f, years, n) return S.Family.kid(f, years, n) end
-- 1. every story to its end by each answer, in both languages, for a man and a woman
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  local h = life(40)
  kid(true, 12, 3); kid(false, 30, 5)
  S.st.fam.gk = { { n = 4, f = true, b = S.st.day - 8 * 336, p = 2, bond = 50 }, { n = 6, b = S.st.day - 7 * 336, p = 2, bond = 50 } }
  for run = 1, 4 do
    h.sex = run % 2 + 1
    for _, id in ipairs(NEW) do
      Y.start(id, h.town)
      local s = S.st.story
      check(s and s.id == id and not s.ended, 'start', id)
      if id == 'grown' or id == 'summer' then check(s.nm and #S.T(s.nm) > 2, id, 'has a name') end
      if id == 'past' then s.o = run end
      for step = 1, 5 do
        check(s.pend, id, step, 'waits')
        S.U.home('hero'); S.U.go('story'); idle(); read(id .. ' ' .. step)
        local c = Y.chapter()
        check(#c.o >= 2, id, step, 'choices')
        local k = (run + step - 2) % #c.o + 1
        h.energy = 100
        check(Y.choose(k) ~= false, id, step, 'answer', k)
        check(h.skill <= 100 and h.mood >= 0 and h.health > 0, id, step)
        if s.ended then break end
        check(#Y.aimText() > 5 and not Y.aimText():find('[{}|]'), id, 'aim', Y.aimText())
        S.U.home('hero'); S.U.go('fate'); idle(); read(id .. ' fate')
        if s.cid then check(S.st.towns[s.cid], id, 'town') end
        -- the aim is reached: the days pass, the work is done, the town is entered
        local days, town = S.st.day, h.town
        if not Y.check() then
          s.day, s.wk = s.day - 400, s.wk - 200
          if id == 'roof' then h.home = { town = h.town, plot = 1, own = true } end
          if s.cid and not Y.check() then h.town = s.cid end
          -- an aim that waits for its season
          for _ = 1, 12 do if s.pend or Y.check() then break end S.st.day = S.st.day + 28; s.day = s.day - 28 end
          if not s.pend and not Y.check() and s.home then h.town = s.home; check(Y.check(), id, step, 'home') end
          if not s.pend then check(Y.check(), id, step, 'the aim is never reached') end
        end
        h.town = town
      end
      check(s.ended, id, 'has an end')
    end
  end
end
S.setLang(true)
check(Y.lived() == 0, 'the later stories are not among the seventeen', Y.lived())
-- 2. the beginning comes back at fifty, a page for each of the eighteen
local words = {}
for o = 1, #Y.ORIGINS do
  local h = life(50, o); h.sex = o % 2 + 1
  S.st.story.ended = true
  check(Y.later(), 'a story at fifty', o)
  local s = S.st.story
  check(s.id == 'past' and s.o == o, 'the beginning', o, s.id)
  for step = 1, 2 do
    S.U.home('hero'); S.U.go('story'); idle(); read('past ' .. o)
    local c = Y.chapter()
    check(type(c.xo[o]) == 'table', 'words of', o); local w = S.T(c.xo[o]); check(not words[w], 'twice', o); words[w] = 1
    Y.choose(1); h.town = s.cid; Y.check()
  end
  check(s.ended, 'past ends', o)
end
-- 3. the turns: one story at each, none twice, a story under way waits and can be gone back to
for try = 1, 12 do
  local h = life(35, 1 + try)
  local first, ids = S.st.story, {}
  check(not Y.later() and S.st.story == first, 'the first story is let finish')
  first.pend, first.ch = false, 2 -- begun, so that at fifty it has something to come back to
  for n, age in ipairs { 38, 44, 51, 59, 66, 74 } do
    h.age0 = h.age0 + age - S.Hero.age()
    check(Y.later(), 'turn', n)
    check(not Y.later(), 'one story at a turn', n)
    local id = S.st.story.id
    check(not ids[id], 'told twice', id); ids[id] = 1
    if n == 1 then check(S.st.tale == first, 'the first one is put aside') end
    S.st.story.ended = true
  end
  check(#h.tales == 6, 'six stories')
  S.U.home('hero'); S.U.go('fate'); idle(); read('fate back')
end
-- 4. the pages of an age and the wider decks, each answer; nothing is left unfilled
local E = S.Echo
local h = life(66)
local keys = {}
for i = 1, 30 do keys[#keys + 1] = 'ag_' .. i end
for w in ('lx_menu lx_bow lx_fish lx_forks lx_cake lx_cooks lx_purr lx_best bg_1b bg_1c bg_2b bg_2c bg_3b bg_3c'):gmatch('%S+') do keys[#keys + 1] = w end
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  for _, k in ipairs(keys) do
    local d = E.get(k)
    check(d and #d.o >= 2, k)
    for i = 1, #d.o do
      for _ = 1, 3 do
        S.st.scenes = {}; h.cash, h.energy, h.health, h.jail, h.dead = 5000000, 100, 100, nil, nil
        while #h.pp > 4 do table.remove(h.pp) end
        S.Scene.push('echo', { k = k, m = 66 })
        S.U.home('hero'); S.U.go('scene'); idle(); read(k)
        local out = S.Scene.defs.echo.o[i][2](S.st.scenes[1].a)
        check(type(out) == 'string' and #out > 10 and not out:find('[{}|<]'), k, i, out)
        if S.st.law then S.st.law.cs = {} end
      end
    end
  end
end
S.setLang(true)
-- all ten of an age come before none is left, and the restaurant does not repeat itself
h.agn, h.turn, h.ag = 0, 6, nil
S.st.story.ended = true; S.st.story.pend = false
-- another page of the same week goes first, so not every week has one
for _ = 1, 500 do S.st.day = S.st.day + 7; S.st.scenes = {}; h.agn = 0; S.fire('week'); h.jail, h.army, h.dead, h.ail, h.ill, h.health, h.age0 = nil, nil, nil, nil, nil, 100, 66 - (S.st.day - h.day0) // 336 end
local n = 0; for i in pairs(h.ag or {}) do n = n + 1; check(i > 20 and i <= 30, 'page of another age', i) end
check(n == 10, 'ten pages of old age', n)
local lx, got = {}, 0
for _ = 1, 12 do
  S.st.scenes = {}; E.luxury()
  local e = S.st.scenes[1]
  if e then check(not lx[e.a.k], 'the same case at the table', e.a.k); lx[e.a.k] = 1; got = got + 1 end
end
check(got == 12, 'twelve cases', got)
-- 5. a grown child marries, children come, each age has its page, and the family goes on
local h = life(50)
local F = S.Family
kid(false, 25, 2); kid(true, 9, 7)
local f = S.st.fam
local pages = {}
for w = 1, 52 * 40 do
  S.st.day = S.st.day + 7; S.st.scenes = {}
  h.age0, h.health, h.mood, h.dead, h.cash, h.food, h.jail, h.army = 50 - (S.st.day - h.day0) // 336, 100, 80, nil, 5000000, 90, nil, nil
  h.ail, h.ill = nil, nil
  S.fire('week')
  for _, e in ipairs(S.st.scenes) do
    if e.id == 'f_k_wed' or e.id:find('^f_gk_') then
      pages[e.id] = (pages[e.id] or 0) + 1
      S.st.scenes = { e }
      S.U.home('hero'); S.U.go('scene'); idle(); read(e.id)
      local o = S.Scene.defs[e.id].o
      local i = w % #o + 1
      local out = o[i][2](e.a)
      check(out ~= false and not tostring(out):find('[{}|<]'), e.id, i, out)
      break
    end
  end
end
for _, id in ipairs { 'f_k_wed', 'f_gk_born', 'f_gk_first', 'f_gk_why', 'f_gk_summer', 'f_gk_glass', 'f_gk_ask', 'f_gk_grown', 'f_gk_tea' } do check(pages[id], 'never came', id) end
check(f.gk and #f.gk >= 2, 'grandchildren', f.gk and #f.gk)
for _, s in ipairs { 'family', 'tree', 'biography' } do S.U.home('hero'); S.U.go(s); idle(); read(s) end
S.U.home('hero'); S.U.go('kid', 1); idle(); read('kid')
local mine = 0; for _, g in ipairs(f.gk) do if g.p == 1 then mine = mine + 1 end end
check(mine > 0, 'the son has children')
h.ag = { [3] = 1, [14] = 1 }
S.save()
S.st.hero.dead = { cause = 'age', age = 90, day = S.st.day, town = h.town }
check(F.continueAs(1), 'goes on')
idle()
check(#S.st.fam.kids == mine, 'the grandchildren are the children now', #S.st.fam.kids, mine)
local q; for _, p in ipairs(S.st.hero.pp) do if p.mate == 3 then q = p end end
check(q and q.f, 'the wife is beside him')
for _, s in ipairs { 'family', 'tree' } do S.U.home('hero'); S.U.go(s); idle(); read(s) end
for _ = 1, 60 do S.st.scenes = {}; S.st.day = S.st.day + 7; S.fire('week'); S.st.hero.health = 100 end
print('texts read', seen, 'errors', bad)
if bad > 0 then os.exit(1) end
print('later OK')
