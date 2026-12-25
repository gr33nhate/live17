-- 0.46. What comes back and when: the rule S.fresh, and the pages written for the decks that ran dry. Every new page of
-- work, prison, burglary and restaurant with every answer in both languages; the work pages by age, post, year and place.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/fresh.lua
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 21 })
fake.files['simlang.txt'] = 'ru'
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local bad, seen, pages = 0, 0, 0
local function check(ok, ...) if not ok then bad = bad + 1; if bad < 40 then print('BAD', ...) end end end
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
idle()
local function life(age, y)
  S.Create.reroll(); S.Create.p.age, S.Create.size = age, 1
  S.begin(y, 2, S.Create.p, 1, '777', 1); idle()
  local h = S.st.hero
  S.st.scenes = {}; h.cash = 5000000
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
      check(S.ru or not s:find('[\208\209][\128-\191]'), where, 'Russian on an English page', s)
    end
  end
end
local function well(h) h.jail, h.army, h.dead, h.ail, h.ill, h.inj, h.health, h.mood, h.energy, h.food = nil, nil, nil, nil, nil, nil, 100, 70, 100, 90 end
-- a job in the first open building of a kind, or in any; answers it
local function hire(kind, tier)
  local h = S.st.hero
  for _, t in ipairs(S.st.towns) do
    for i = 1, #t.plots do
      local k = S.Town.at(t, i)
      if k and k.id == kind and S.Town.isOpen(t, i) then
        h.town = t.id
        h.job = { town = t.id, plot = i, tier = tier or 1, since = S.st.day, due = 0, wks = 120, plus = 0, wn = 0 }
        return true
      end
    end
  end
end
-- one page with every answer, four throws of the dice each
local function page(id, a, tries)
  pages = pages + 1
  local h = S.st.hero
  for k = 1, 3 do
    for try = 1, tries or 4 do
      well(h); h.cash = 5000000
      if id == 'jail' then S.Law.jail('x', 400); if not h.jail then return check(false, 'no cell') end; S.st.scenes = {}; h.jail.served = 400 end
      local b = {}
      for q, v in pairs(a) do b[q] = v end
      b.f = try % 2 == 0
      S.st.scenes, S.said = {}, nil
      check(S.Scene.push(id, b), id, a.id or a.k, 'refused')
      S.U.home('home'); S.U.go('scene')
      local at = (S.ru and 'ru ' or 'en ') .. id .. ' ' .. tostring(a.id or a.k) .. ' ' .. k
      read(at)
      local e = S.st.scenes[1]
      local o = S.Scene.defs[e.id].o[k]
      if not o then break end
      check(not (o.can and o.can(e.a)), at, 'an answer closed to a rich and healthy hero', o.can and o.can(e.a))
      local out = o[2](e.a)
      check(out ~= false, at, 'refused')
      if type(out) == 'string' and out ~= '' then e.out, e.ol = out, S.ru and 1 or 0; S.U.redraw(); read(at .. ' after') end
      h.dead = nil
    end
  end
end
-- 1. every new page
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  life(45, 1930)
  hire('shop', 2)
  for i = 1, 54 do
    if i ~= 21 and i ~= 32 then
      local two = { [3]=1, [10]=1, [14]=1, [20]=1, [25]=1, [26]=1, [29]=1, [30]=1, [31]=1, [37]=1, [40]=1, [42]=1, [43]=1, [45]=1, [46]=1, [47]=1, [48]=1, [49]=1, [50]=1, [51]=1, [52]=1, [53]=1, [54]=1 }
      page(two[i] and 'wk2' or 'wk3', { id = 'n' .. i })
    end
  end
  for k = 25, 34 do page('jail', { k = k }) end
  for vn = 0, 7 do page('wk3', { id = 'tof', c = 2, kd = 'work', n = 3, m = 400, vn = vn }, 1) end
  for k in ('bg_1d bg_1e bg_1f bg_1g bg_2d bg_2e bg_2f bg_3d bg_3e bg_3f lx_ice lx_poet lx_bill lx_waltz'):gmatch('%S+') do page('echo', { k = k }) end
end
-- 2. the rule: read at once, back after so many years, then twice as many
do
  life(30, 1930)
  local st = S.st
  check(S.fresh('x', 8), 'a new page is fresh')
  S.fresh('x', 0, true); check(not S.fresh('x', 8), 'the same day')
  st.day = st.day + 8 * 336; check(S.fresh('x', 8), 'after eight years')
  S.fresh('x', 0, true); st.day = st.day + 15 * 336; check(not S.fresh('x', 8), 'fifteen years after the second time')
  st.day = st.day + 336; check(S.fresh('x', 8), 'sixteen years after the second time')
end
-- 3. work: a page comes where, when and to whom it belongs, and not again for years
local function years(kind, tier, age, y)
  local h = life(age, y)
  if not hire(kind, tier) then return end
  local got, n = {}, 0
  for _ = 1, 90 do
    S.st.scenes = {}
    if S.Work.happen() then
      local a = S.st.scenes[1].a
      check(not got[a.id], kind, a.id, 'came twice in one year'); got[a.id] = true; n = n + 1
    end
  end
  return got, n
end
local function has(got, ...) if got then for _, id in ipairs { ... } do check(got[id], id, 'did not come') end end end
local function no(got, ...) if got then for _, id in ipairs { ... } do check(not got[id], id, 'came to the wrong one') end end end
local a, na = years('shop', 1, 20, 1930); has(a, 'e1', 'j2', 'n2', 'n16', 'n39'); no(a, 'n1', 'n3', 'n4', 'n7', 'n12', 'n17', 'n18', 'n19', 'n33', 'n40', 'n46', 'n53')
local b, nb = years('shop', 3, 64, 1930); has(b, 'n1', 'n3', 'n6', 'n7', 'n12', 'n13', 'n39', 'n46', 'n53'); no(b, 'n2', 'n4', 'n9', 'n20', 'n54')
local c = years('school', 2, 50, 1990); has(c, 'n18', 'n33', 'n43'); no(c, 'n16', 'n19', 'n29')
local d = years('farm', 1, 50, 1900); has(d, 'n41', 'n52', 'n20'); no(d, 'n16', 'n36')
check(a and b, 'no shop in the world')
-- 4. a situation met before: twenty years, and half a year between two of them
do
  local h = life(45, 1930)
  hire('shop', 2)
  S.st.day = S.st.day + 9000
  local day, M = S.st.day, S.Incidents
  local function all(ago, rep)
    h.inc = { seen = {}, wait = {}, last = {}, rep = rep }
    for i = 1, M.deck.n do h.inc.seen[i] = day - ago end
    return M.pick(h, day)
  end
  check(not all(6700), 'a situation is back before twenty years')
  check(all(6800), 'no situation is back after twenty years')
  check(not all(6800, day - 100), 'two old situations within half a year')
  h.inc = { seen = {}, wait = {}, last = {}, rep = day }
  check(M.pick(h, day), 'a new situation has to wait')
end
-- 5. a week cut short by a page does not keep the old life in memory when another is opened
do
  life(30, 1930)
  S.st.story, S.st.hero.cash = nil, 5000000
  local once
  S.on('night', function() if not once then once = true; S.Scene.push('wk3', { id = 'e1' }) end end)
  S.U.home('home'); S.Day.live(7); idle()
  check(S.Scene.left() > 0, 'the week was not cut short')
  local old = setmetatable({ S.st }, { __mode = 'v' })
  S.st, S.W.own, S.W.graph, S.W.riv, S.W.nets, S.Town.cache, S.U.hits = nil, nil, nil, nil, nil, {}, {}
  S.fire('drop'); S.relief(); collectgarbage()
  check(not old[1], 'the old life is still held')
end
print('texts read', seen, 'pages', pages, 'work pages at 20 and 64', na, nb, 'errors', bad)
print(bad == 0 and 'fresh OK' or 'fresh FAILED')
os.exit(bad == 0 and 0 or 1)
