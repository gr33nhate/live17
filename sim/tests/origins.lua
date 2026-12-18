-- Exercise all beginnings in three worlds. Isolate the branches by loading the initial save and
-- advancing the chapter counter explicitly. Natural chapter gates are tested in release.lua.
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9 })
dofile('sim/tests/strict.lua')
dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
on_load(fake)
local S = Sim
local function idle()
  for _ = 1, 300 do if fake.turn() == 0 then return end end
  error('generation stalled')
end
local function balance()
  local st = S.st
  local sum = st.world + (st.worldBig or 0) * 1000000000 + st.hero.cash + st.hero.bank
  for _, t in ipairs(st.towns) do sum = sum + t.folk + t.biz + t.gov + (t.state or 0) end
  return sum
end
idle()
local starts, choices, trials, full = 0, 0, 0, 0
for size, seed in ipairs({ '7919', '15017', '777' }) do
  S.setLang(size ~= 2)
  for i, o in ipairs(S.Story.ORIGINS) do
    S.Create.reroll()
    S.Create.p.age, S.Create.size = 17, size
    S.begin(1910, nil, S.Create.p, i, seed, ({ 2, 6, 1 })[size])
    idle()
    assert(S.st.hero.origin == i and S.st.story.id == o.story and S.st.sz == size, o.id)
    assert(S.save() and S.load(), o.id)
    S.U.home('fate')
    on_draw(fake, canvas)
    assert(not S.err and canvas.issued() <= 1024, S.err or o.id)
    starts = starts + 1
    for ch, c in ipairs(S.Story.def()) do
      for k in ipairs(c.o) do
        assert(S.load())
        local st = S.st
        st.story.ch, st.story.pend = ch, true
        S.pay('world', 'hero', 10001, 'test')
        S.U.home('story')
        on_draw(fake, canvas)
        assert(not S.err and canvas.issued() <= 1024, S.err or o.id)
        local before, cash = balance(), st.hero.cash
        st.rng = 1 -- trigger the two patrol encounters
        local result = S.Story.choose(k)
        local tag = table.concat({seed,o.id,ch,k}, '/')
        if not result then
          assert((o.id == 'farmer' or o.id == 'outcast') and k == 2 and ch == #S.Story.def()
            and st.story.pend and cash == st.hero.cash, tag .. ' refused')
          full = full + 1
        else
          assert(not st.story.pend and not S.Story.choose(k), tag)
          choices = choices + 1
        end
        if (o.id == 'debt' or o.id == 'prison') and ch == 2 and k == 1 then
          local case = st.law.cs[1]
          assert(case.ch[1] == (o.id == 'debt' and 'carry' or 'keep') and case.due == st.day + 3, tag)
          assert(st.hero.cash == cash + (o.id == 'debt' and 0 or 30 * S.Story.RATE), tag)
          trials = trials + 1
        end
        assert(before == balance(), tag .. ' money')
        local data = S.dump(st)
        assert(S.dump(S.parse(data)) == data, tag .. ' round trip')
      end
    end
  end
end
assert(starts == 54 and trials == 6)
print('origins OK', starts, 'worlds', choices, 'choices', trials, 'trials', full, 'no land')
