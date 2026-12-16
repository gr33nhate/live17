-- v43: an enemy for life, deeds that come back years later, habits. Every new page is opened in both languages,
-- for both sexes, with every answer
local disk = {}
_G.__TEST = true
local function m() return { measure = function(_, s) return #s * 8 end } end
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v return true end, remove = function(_, k) disk[k] = nil return true end },
  fonts = { size = m, bold = m, small = m() }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv('BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local V = App.V
local bad, n = 0, 0
local cmds, low, broken
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; s = tostring(s); if type(y) == 'number' and y > low then low = y end; if s:find('Screen error') or s:find('Ошибка экрана') then broken = true elseif broken == true then broken = s end end },
  { __index = function() return function() cmds = cmds + 1 end end })
local function draw(tag) cmds, low, broken = 0, 0, nil; on_draw(ctx, g); n = n + 1
  if broken or cmds > 980 or low > 790 then bad = bad + 1; print('FAIL screen ' .. tag .. ' ' .. tostring(V.screen) .. ' cmds ' .. cmds .. ' low ' .. low .. ' ' .. tostring(broken)) end end
local function ok(c, s) n = n + 1; if not c then bad = bad + 1; print('FAIL ' .. s) end end
local function life()
  V.draft = '5'; V.pending, V.nn, V.nd, V.start, V.originPick = 1, 2, 5, 1950, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Scene.q = {}; V.Events.pending = nil
end
local langs = V.Scene.defs.ec_doctor.t[2] and { true, false } or { true }
local S, F, E, H = V.Scene, V.Foe, V.Echo, V.Habit
for _, ru in ipairs(langs) do
  V.setRu(ru); life()
  local keys = {}
  for k in pairs(S.defs) do if k:match('^fo_') or k:match('^ec_') or k:match('^sd_') then keys[#keys + 1] = k end end
  table.sort(keys); ok(#keys > 45, 'pages ' .. #keys)
  for _, k in ipairs(keys) do for fem = 0, 1 do for i = 1, 3 do for pass = 1, 4 do
    local p = V.person
    if not p.alive or (V.EduLaw.prisonDays or 0) > 0 then life(); p = V.person end
    p.cash, p.health, p.energy, p.sex, p.inj = pass == 1 and 3 or 5000, 90, 90, 1 + (pass + fem) % 2, nil; V.EduLaw.legalCase = nil; V.EduLaw.prisonDays = 0
    local nm, f = F.somebody(nil, fem == 1)
    F.e = nil; if k:match('^fo_') and not ({ fo_post = 1, fo_till = 1, fo_cards = 1, fo_court = 1, fo_shop = 1, fo_love = 1 })[k] then F.make({ n = nm, f = f }, ({ 'law', 'trade', 'power', 'street' })[pass], 60, 'post', nil, pass); F.e.d = pass * 20 end
    S.q = {}; E.due, E.sown = {}, {}
    local s = S.push(k, { n = nm, f = f, c = V.World.S(V.hero), m = '1951', v = 12, s = 'Анна', k = 1 }); ok(s, 'push ' .. k)
    V.screen = 'scene'; V.err = nil
    local e = S.q[1]
    local d = S.defs[k]
    for _, t in ipairs({ d.t, d.x }) do local x = S.say(t, e.a); ok(not x:find('[{}<>|]'), k .. ' leftover: ' .. x) end
    local oo = S.options(e)
    if oo[i] then
      local x = S.say(oo[i][1], e.a); ok(not x:find('[{}<>|]'), k .. i .. ' leftover: ' .. x)
      draw(k); local done = S.choose(i)
      if pass > 1 and not done then ok(false, k .. i .. ' refused: ' .. tostring(V.err)) end
      if done then ok(type(e.r) == 'string' and not e.r:find('[{}<>|]'), k .. i .. ' result: ' .. tostring(e.r)); draw(k .. i)
      elseif V.err and V.err:find('lua:') then ok(false, k .. i .. ' error: ' .. V.err) end
      if F.e then V.screen = 'foe'; draw('-'); V.screen = 'deals'; draw('-') end
    end
  end end end end
  -- the hero's own moves
  for i = 1, #F.DO do for r = 1, 4 do
    life(); V.person.cash = 5000; F.make({ n = 'Test Foe', f = r % 2 == 0 }, 'law', 50, 'post', nil, r); F.e.d, F.e.did = 100, -99; V.hour = 8
    V.screen = 'foe'; draw('-'); V.err = nil; local x = F.doit(i); ok(x, 'move ' .. i .. ' ' .. tostring(V.err)); draw('-'); ok(not F.doit(i), 'one move in four weeks')
  end end
  for _, st in ipairs({ 'dead', 'kin', 'peace', 'shot' }) do F.e.st = st; V.screen = 'foe'; draw('-'); ok(V.screen == 'foe', st) end
  -- a deed comes back
  life(); E.remember('b_river1'); ok(#E.due == 1 and E.due[1].d - V.elapsed > 12 * 365, 'the doctor is years away')
  E.remember('b_river2'); ok(#E.due == 1, 'one story once')
  -- habits: kin_parcel three times, then it settles itself
  life()
  for k = 1, 3 do S.q = {}; S.push('kin_parcel', { n = 'Анна', f = true }); ok(#S.q == 1, 'asks ' .. k); S.choose(1) end
  ok(H.on.kin_parcel, 'a habit'); draw('-'); S.q = {}
  S.push('kin_parcel', { n = 'Анна', f = true }); ok(#S.q == 0, 'settled by itself'); local l = H.line(); ok(l and #l > 20, 'a line in the report: ' .. tostring(l))
  H.on.kin_help = { 1, 'x', 'y' }; V.person.cash = 5; S.push('kin_help', { n = 'Анна', f = true }); ok(#S.q == 1, 'too dear: asks')
  S.q = {}; V.screen = 'habits'; draw('-')
  H.on['world:fair'] = { 3, 'x', 'y' }; V.Events.spawn('fair', V.World.S(V.hero)); ok(not V.Events.pending, 'a fair passed by')
  -- save and load
  F.make({ n = 'Keeper', f = false }, 'trade', 44, 'shop'); local t = V.packT(App.mods.foe.extra()); local u = V.packT(App.mods.echo.extra()); local w = V.packT(App.mods.habit.extra())
  V.Store.saveSlot(0, true); F.e, H.on, E.sown = nil, {}, {}; V.Store.loadSlot(0)
  ok(F.e and F.e.n == 'Keeper' and F.e.h == 44, 'the enemy is saved'); ok(H.on.kin_parcel, 'habits are saved'); ok(V.packT(App.mods.habit.extra()) == w, 'same habits')
end
print(bad == 0 and 'v43 OK ' .. n or 'v43 FAILED ' .. bad .. ' of ' .. n); if bad > 0 then os.exit(1) end
