-- The film of a journey: one map for the whole way, only the plate moves; afterwards the map looks at the town of arrival.
-- The map as a picture (the reader) and as lines (no pictures).
for _, pictures in ipairs{ true, false } do
  local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9, images = pictures })
  local held = 0
  fake.defer_full_refresh = function(_, ms) assert(ms >= 1 and ms <= 60000); held = held + 1 end
  dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
  on_load(fake)
  local S = Sim
  local U, W, M = S.U, S.W, S.Map
  S.Create.reroll(); S.Create.size = 3
  S.begin(1930, 2, S.Create.p, nil, '777', 3)
  for _ = 1, 400 do if fake.turn() == 0 then break end end
  local function shown() on_draw(fake, canvas); assert(not S.err, S.err); assert(canvas.issued() <= 1024, canvas.issued()) end
  local function top() return U.stack[#U.stack][1] end
  local seen = {}
  for id = 1, #S.st.towns do
    if id ~= S.st.hero.town then
      S.st.min, S.st.hero.energy, S.st.hero.food = 480, 100, 100
      U.home('hero'); shown()
      for _ = 1, 9 do if fake.turn() == 0 then break end end
      local before, drawn = fake.decoded or 0, nil
      S.Road.travel(id, 60, 0, id % 3 == 0 and 'plane' or 'bus')
      shown()
      local frames = 0
      while top() == 'way' and frames < 40 do
        frames = frames + 1
        assert(M.shot == nil, 'the film left its view behind')
        fake.turn(); shown()
        -- the map under the film is drawn once, and then only the plate moves
        if fake.painted and top() == 'way' then if frames >= 3 then assert(drawn == fake.painted, 'the map was drawn again in the film') end; drawn = fake.painted end
      end
      assert(top() ~= 'way', 'the film does not end')
      local made = (fake.decoded or 0) - before
      if frames > 1 then
        seen[#seen + 1] = frames
        -- the place opened after the film makes a picture of its own
        local here = S.Hero.town().cells[1]
        assert(M.big == false and M.center == here and M.sel == nil and M.pin == here, 'the map does not look at the town of arrival')
        if fake.layers then assert(made == 0) elseif pictures then assert(made >= 1 and made <= 2, 'the map was made ' .. made .. ' times in one film') else assert(made == 0) end
      end
    end
  end
  assert(#seen >= 5, 'too few films: ' .. #seen)
  assert(held > #seen, 'the full refresh was not put off')
  print('film ' .. (pictures and 'picture' or 'lines') .. ' OK', #seen .. ' journeys', 'longest ' .. math.max(table.unpack(seen)) .. ' calls')
  Sim = nil
end
-- What waits in the town of arrival comes after the road: a chapter of a story, then a page. By a timer and by a tap
for _, timers in ipairs{ true, false } do
  local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9, images = false })
  dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
  on_load(fake)
  local S = Sim
  local U, W = S.U, S.W
  local letter
  for k, o in ipairs(S.Story.ORIGINS) do if o.story == 'letter' then letter = k end end
  S.Create.reroll(); S.Create.size = 3; S.Create.p.age = 17
  S.begin(1930, 2, S.Create.p, letter, '777', 3)
  for _ = 1, 400 do if fake.turn() == 0 then break end end
  local function top() return U.stack[#U.stack][1] end
  local function shown() on_draw(fake, canvas); assert(not S.err, S.err) end
  local st = S.st
  assert(st.story.id == 'letter' and S.Story.choose(1) and not st.story.pend)
  local to = st.story.cid
  assert(to ~= st.hero.town)
  st.scenes = {}
  assert(S.Scene.push('day', { id = 'd_cat' }))
  if not timers then fake.after = nil end
  U.home('place'); st.min, st.hero.energy, st.hero.food = 480, 100, 100
  -- a tap: the journey is made inside of it, and the game looks for waiting pages at its end
  U.tap = function() assert(S.Road.travel(to, 60, 0, 'lorry')) end
  on_input(fake, { type = 'touch', x = 1, y = 1 })
  assert(st.hero.town == to and top() == 'way', 'the road is not shown first: ' .. top())
  shown()
  local pages = 0
  while top() == 'way' and pages < 40 do
    pages = pages + 1
    assert(not st.story.pend, 'the chapter opened on the way')
    if timers then fake.turn() else U.tap = S.Road.tick; on_input(fake, { type = 'touch', x = 1, y = 1 }) end
    shown()
  end
  assert(pages > 1 and top() == 'story' and st.story.pend, 'no chapter after the road: ' .. top())
  assert(S.Story.choose(1)); U.back(); S.Scene.tick()
  assert(top() == 'scene', 'no page after the chapter: ' .. top())
  print('the road, then the meeting' .. (timers and '' or ', by taps') .. ' OK')
  Sim = nil
end
