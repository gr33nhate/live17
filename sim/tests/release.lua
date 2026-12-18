-- Run from Game with lua5.4 sim/tests/release.lua. All storage is in memory.
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local failures = 0
local function check(ok, label)
  print(ok and 'PASS' or 'FAIL', label)
  if not ok then failures = failures + 1 end
end
local function life(origin, whole)
  local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9 })
  if whole then fake.package.open_text = nil end
  ctx = nil
  dofile(pkg .. '/index.lua')
  on_load(fake)
  local S = Sim
  S.Create.reroll()
  S.Create.p.age, S.Create.size = 17, 3
  S.begin(1910, nil, S.Create.p, origin, '777', 1)
  for i = 1, 300 do if fake.turn() == 0 then break end end
  assert(S.Story.choose(1))
  S.U.home('hero')
  assert(S.save() and S.load())
  return S, fake, canvas
end
-- Start in the capital. Search an actual closed building, preserving the hero's town.
do
  local S, fake = life(4)
  local A = S.A
  local plot
  for i = 1, #S.Hero.town().plots do
    if not A.can(A.by.ruin_look, nil, i) then plot = i; break end
  end
  assert(plot, 'The seed no longer gives a searchable ruin')
  print('town / plot', S.st.hero.town, plot)
  assert(A.run(A.by.ruin_look, nil, plot))
  local expected = S.dump(S.st.hero.did)
  for i = 1, 2 do
    assert(S.save())
    check(S.load() and S.dump(S.st.hero.did) == expected, 'load after ruin search, write ' .. i)
  end
  local old = S.saved()
  local legacy = 'S1' .. S.dump(S.st)
  assert(old:match('ruin%d+:%d+=%d+'))
  check(S.restore(legacy) and S.restore(legacy .. '\n#123') and S.load(), 'old saves with and without numbers')
  local active = S.saved()
  check(not S.restore('S1{?}\n#400') and S.saved() == active, 'reject invalid slot before replacing autosave')
  S.U.screens.slots()[4][2][2]()
  check(fake.files['sim1.txt'] and S.restore(fake.files['sim1.txt']), 'manual slot round trip')
  local function slot(action)
    S.U.home('slots')
    S.U.screens.slots()[4][action][2]()
    local ask = S.U.stack[#S.U.stack]
    assert(ask[1] == 'ask')
    S.U.screens.ask(ask[2])[4][3]()
  end
  local cash = S.st.hero.cash
  S.pay('world', 'hero', 100, 'test')
  local write = fake.storage.write
  fake.storage.write = function(self, k, v)
    return write(self, k, k == 'sim1.txtb' and v:sub(1, -8) or v)
  end
  slot(3)
  fake.storage.write = write
  slot(2)
  check(S.st.hero.cash == cash, 'interrupted slot overwrite keeps previous life')
  S.pay('world', 'hero', 150, 'test')
  slot(3)
  S.pay('world', 'hero', 5, 'test')
  slot(2)
  check(S.st.hero.cash == cash + 150, 'successful slot overwrite opens the latest life')
end
-- Damage the payload of the latest save only, preserving its header and sequence.
do
  local S, fake = life(1)
  local before = S.st.hero.cash
  S.pay('world','hero',125,'gift')
  assert(S.save())
  local last = S.saved()
  local file = fake.files['sim.txt'] == last and 'sim.txt' or 'simb.txt'
  fake.files[file] = last:gsub('cash=%d+', 'cash=999999', 1)
  check(S.load() and S.st.hero.cash == before and S.recovered, 'use older valid autosave')
  check(S.save() and S.load() and not S.recovered, 'repair the damaged copy on next save')
end
-- Simulate a rejected write. Test both result conventions, independently of the device.
for _, kind in ipairs({'false','nil + error','partial'}) do
  local S, fake = life(1)
  local write, head = fake.storage.write, fake.files['simhead.txt']
  S.st.hero.name = 'Changed'
  fake.storage.write = function(self, k, v)
    if k == 'sim.txt' or k == 'simb.txt' then
      if kind == 'false' then return false end
      if kind == 'partial' then return write(self, k, v:sub(1, -5)) end
      return nil, 'write failed'
    end
    return write(self, k, v)
  end
  check(not S.save(), 'detect write failure (' .. kind .. ')')
  local left = false
  fake.quit = function() left = true end
  S.U.screens.menu()[9][3]()
  check(not left and S.saveError, 'keep playing after failed exit')
  check(fake.files['simhead.txt'] == head, 'keep previous name on failure (' .. kind .. ')')
  fake.storage.write = write
  check(S.load() and not S.saveError and S.st.hero.name ~= 'Changed', 'old copy is intact')
end
-- 'Patent it' has no follow-up. The second choice does. Older builds scheduled an invalid ec_-.
do
  local S = life(1)
  S.pay('world','hero',5000,'test')
  local function invent(choice)
    S.st.scenes = {}
    assert(S.Scene.push('day', { id = 'd_invent' }))
    S.U.home('scene')
    for _, row in ipairs(S.U.screens.scene()) do
      if row[1] == 'b' then
        choice = choice - 1
        if choice == 0 then assert(not row[5]); row[3](); return end
      end
    end
    error('missing invention choice')
  end
  invent(1)
  local due = S.st.ech.due
  check(#due == 0, 'patent does not schedule a missing event')
  invent(2)
  check(#due == 1 and due[1].k == 'ec_method', 'giving away the method schedules its return')
  due[#due + 1] = { k = 'ec_-', d = S.st.day }
  S.st.scenes = { { id = 'echo', a = { k = 'ec_-' } }, { id = 'day', a = { id = 'd_invent' } } }
  local broken, count = S.dump(S.st):gsub('sown={', 'sown={ec_-=1,', 1)
  assert(count == 1 and S.restore('S1' .. broken) and S.save() and S.load())
  check(#S.st.ech.due == 1 and S.st.ech.due[1].k == 'ec_method'
    and #S.st.scenes == 1 and S.st.scenes[1].id == 'day', 'recover old queues and preserve valid events')
end
-- Simulate 18 completed shifts to unlock chapter 2 without making any change to the town.
do
  local S = life(3)
  local h, t = S.st.hero, S.Hero.town()
  for _ = 1, 18 do h.shifts = h.shifts + 1; S.Story.shift(h.town) end
  assert(S.Story.check())
  local care, clinic, cash = S.Civic.scales(t).care, S.Town.has(t,'heal1'), h.cash
  S.pay('hero', 'world', cash, 'test')
  check(not S.Story.choose(2) and not t.projects.clinic and S.st.story.pend, 'refused project has no side effects')
  S.pay('world', 'hero', cash, 'test')
  local treasury = t.gov
  assert(S.Story.choose(2))
  check(cash - h.cash == 600 and t.gov - treasury == 600, 'clinic funded once')
  check(S.Civic.scales(t).care > care or (not clinic and S.Town.has(t,'heal1')), 'medical post improves care or unlocks treatment')
  check(S.save() and S.load() and S.Hero.town().projects.clinic and S.Town.has(S.Hero.town(), 'heal1'), 'medical post survives reload')
end
do
  local S, fake, canvas = life(1, true)
  on_draw(fake, canvas)
  local bytes, read = 0, fake.package.read
  fake.package.read = function(self, k)
    local v = read(self, k)
    bytes = bytes + #(v or '')
    return v
  end
  assert(S.save())
  on_draw(fake, canvas)
  check(bytes == 0, 'no language bank read on save and redraw')
  local readSD, reads = fake.storage.read, 0
  fake.storage.read = function(self, k)
    if k == 'sim.txt' or k == 'simb.txt' then reads = reads + 1 end
    return readSD(self, k)
  end
  for _, ru in ipairs({false, true}) do
    S.setLang(ru)
    assert(S.saveTitle():find(S.Hero.name(S.st.hero), 1, true))
    S.U.home('start')
    on_draw(fake, canvas)
  end
  check(reads == 0 and not S.err, 'title follows language without reading world')
end
print('Failed checks', failures)
os.exit(failures > 0 and 1 or 0)
