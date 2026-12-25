-- Walks over the wild land: every kind of land, every act, every page with both answers in both languages, the night,
-- the border, the sea, saving in the middle, the way home and into another town.
dofile('sim/tests/strict.lua')
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9 })
dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
on_load(fake)
local S = Sim
local U, W, V, Town = S.U, S.W, S.Wild, S.Town
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
local most = 0
local function look()
  on_draw(fake, canvas); assert(not S.err, S.err); idle()
  most = math.max(most, canvas.issued()); assert(canvas.issued() <= 1024, canvas.issued())
  canvas:clear()
end
local function fit()
  local h, st = S.st.hero, S.st
  h.health, h.energy, h.food, h.mood, h.ill, h.jail, h.army, h.dead = 100, 100, 90, 60, nil, nil, nil, nil
  st.min, st.scenes, S.said = 0, {}, nil
end
local function life(year, seed)
  S.Create.reroll(); S.Create.size = 3
  S.begin(year, 3, S.Create.p, nil, tostring(seed), 3); idle()
  local h = S.st.hero
  h.things = h.things or {}; h.things[7] = 1; h.stock = 12
  U.home('hero')
end
local acts, pages, places, trips, towns, reached = {}, {}, {}, 0, 0, 0
for seed = 1, 3 do
  life(1890 + seed * 30, 700 + seed)
  local st = S.st
  for k = 1, 60 do
    st.day = st.day + 23 -- all the seasons
    S.setLang(k % 2 == 0)
    fit(); st.way = nil
    local i = S.rnd(W.w * W.h)
    local c = W.raw(i)
    U.home('map'); S.Map.sel, S.Map.center = i, i; look()
    if (c == 's' or c == 'l') then
      assert(not V.start(i) and not st.way, 'a walk into the sea')
    elseif not W.owner(i) then
      local from = S.st.hero.town
      if V.start(i) then
        trips = trips + 1; look()
        assert(U.stack[#U.stack][1] == 'way')
        U.home('deals'); assert(U.stack[#U.stack][1] == 'way', 'the wild lets the hero into town matters')
        for step = 1, 60 do
          local w = st.way
          if not w then break end
          local h, at, min = S.st.hero, w.at, st.min
          if w.ev then
            pages[w.ev * 2 + step % 2] = true
            V.answer(1 + step % 2); look()
            if w.ev then w.ev = nil end
          elseif w.at == w.to and not W.owner(w.at) then
            reached = reached + 1
            for _, q in ipairs(V.acts(w)) do
              local energy, day = h.energy, st.day
              h.food = 90
              V.act(q); acts[q] = true; look()
              assert(st.day == day and st.min <= S.DAY, 'an act runs past the day')
            end
            assert(S.save() and S.load()); st = S.st; look(); w = st.way
            assert(w and w.at == at, 'the camp was lost with the save')
            local day = st.day
            S.Day.live(1); look()
            assert(st.day == day + 1, 'a night in the camp is one day')
            fit()
            if st.way and not w.ev then V.back(); look() end
          else
            V.walk(); look()
            if st.way and st.way.at == at and not w.ev then V.night(); look(); fit() end
          end
          if st.way then assert(W.nat(st.way.at) == W.nat(i) or W.nat(i) == 0 or W.nat(st.way.at) == 0, 'over the border by the woods') end
        end
        assert(not st.way, 'the walk does not come home')
        if st.hero.town ~= from then towns = towns + 1 end
        assert(U.stack[#U.stack][1] == 'place')
      end
    end
  end
  for at in pairs(st.wild.found) do places[V.spot(at)] = true end
  U.home('hero'); U.go('wild'); look()
end
local function count(t) local n = 0; for _ in pairs(t) do n = n + 1 end return n end
print('trips', trips, 'camps', reached, 'other towns', towns, 'acts', count(acts), 'pages', count(pages), 'places', count(places), 'most', most)
assert(trips > 40 and count(acts) >= 10 and count(places) >= 8 and count(pages) >= 24)
-- every page by hand: both answers, both outcomes, both languages; nothing leaves the paper
fit(); S.st.way = nil
local goal
for i = 1, W.w * W.h do if not W.owner(i) and S.Hero.town() and V.far(i) == 2 and not V.spot(i) and V.path(S.Hero.town().cells[1], i) then goal = i end end
assert(V.start(goal))
local w = S.st.way
w.at = goal
for _, ru in ipairs{ true, false } do
  S.setLang(ru)
  for ev = 1, 20 do
    for k = 1, 2 do
      for _ = 1, 6 do
        fit(); w.ev = ev; look()
        S.st.hero.cash, S.st.hero.stock = 5000, 5
        V.answer(k); assert(not w.ev and S.said and #S.said > 10, ev); look()
      end
    end
  end
end
-- without a tent the night costs health, with one it does not; a found roof helps too
local function night(tent) fit(); S.st.hero.things[7] = tent; w.ev = nil; S.st.hero.stock = 5; V.night(); w.ev = nil; return S.st.hero.health end
local bare, tent = night(nil), night(1)
assert(bare < 100 and tent > bare, bare .. ' ' .. tent)
-- one act a day for each kind; gravely ill stay at home
fit(); w.ev = nil
local q = V.acts(w)[1]
assert(V.act(q)); fit(); assert(not V.act(q), 'the same act twice a day')
S.st.way = nil; S.st.hero.ill = { sev = 2, days = 1, len = 20 }
assert(not V.start(goal))
print('wild OK')
