-- v44: the big dream. Every page with every answer, every dream walked from the first chapter to each ending, save and load, heirs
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
local S, D = V.Scene, V.Dream
local function fit(p) p.alive, p.health, p.energy, p.cash, p.inj = true, 95, 95, 9000, nil; V.EduLaw.prisonDays = 0; V.EduLaw.legalCase = nil end
local function clean(x, tag) ok(type(x) == 'string' and not x:find('[{}<>|]'), tag .. ' leftover: ' .. tostring(x)) end
-- make every condition of the open chapter true in the game itself
local function satisfy()
  local s, p = D.s, V.person; fit(p)
  V.elapsed = math.max(V.elapsed, s.rest)
  s.fund = 5000
  V.Politics.fame[s.home] = 80
  while #V.Know.contacts < 8 do V.Know.addContact('Friend ' .. #V.Know.contacts, 'x', s.home, 60) end
  for _, c in ipairs(V.Know.contacts) do c.trust = 60 end
  p.crafts = p.crafts or {}; p.crafts[24] = 80; p.crafts[1] = 80; V.Ring.get().w = 20
  for c = 1, 14 do if V.World.Cities()[c] then V.Know.places = V.Know.places end end
end
for _, ru in ipairs(langs) do
  V.setRu(ru); life()
  local keys = {}; for k in pairs(S.defs) do if k:match('^dr_') then keys[#keys + 1] = k end end; table.sort(keys)
  ok(#keys == 6 * 7 + 2, 'pages ' .. #keys)
  for _, k in ipairs(keys) do for fem = 0, 1 do for i = 1, 3 do for pass = 1, 6 do
    life(); local p = V.person; fit(p); p.sex = 1 + (pass + fem) % 2; p.stats = { 1 + pass, 1 + pass, 1 + pass, 1 + pass, 1 + pass, 1 + pass }
    local id, ch = k:match('^dr_(%a%a)(%d)$'); local which = 1
    for q, d in ipairs(D.LIST) do if d.id == id then which = q end end
    if k ~= 'dr_ask' then D.start(which); D.s.ch = tonumber(ch) or 1; D.s.f = fem == 1; D.s.fund = 300; D.s.need = 50 end
    S.q = {}; local n1 = D.s and D.s.n or 'Анна'
    ok(S.push(k, { n = n1, f = fem == 1, c = V.World.S(V.hero), m = 'X' }), 'push ' .. k); V.screen = 'scene'; V.err = nil
    local e = S.q[1]; clean(S.say(S.defs[k].t, e.a), k); clean(S.say(S.defs[k].x, e.a), k)
    local oo = S.options(e)
    if oo[i] then
      clean(S.say(oo[i][1], e.a), k .. i); draw(k)
      local done = S.choose(i); ok(done, k .. i .. ' refused ' .. tostring(V.err)); if done then clean(e.r, k .. i .. ' result'); draw(k .. i) end
    end
    V.screen = 'dream'; draw('-')
  end end end end
  -- whole dreams, with the conditions met one by one
  local ends = { 0, 0, 0 }
  for which = 1, #D.LIST do for run = 1, 12 do
    life(); local p = V.person; fit(p); local st = run <= 4 and 9 or run <= 8 and 5 or 2; p.stats = { st, st, st, st, st, st }; p.sex = 1 + run % 2
    V.screen = 'dream'; D.s = nil; draw('-'); D.start(which); draw('-')
    ok(D.s.f == false or which ~= 2, 'a brother is a man')
    local guard = 0
    while not D.s.st and guard < 400 do guard = guard + 1
      S.q = {}; V.screen = 'dream'; V.hour, V.minute = 7, 0; V.err = nil
      if V.elapsed < D.s.rest then local pr = D.s.pr; ok(not D.work(1), 'no work while it rests'); draw('-') end
      satisfy(); D.s.auto = run % 3 == 0 or nil
      if D.s.pr < 100 then D.s.did = -99; local a = D.s.pr; ok(D.work(run % 2 + 1), 'work ' .. tostring(V.err)); ok(not D.work(1), 'once in ten days'); draw('-')
      else
        V.elapsed = V.elapsed + 901; satisfy()
        V.Know.visitedCityIds = function() local o = {}; for q = 1, 14 do o[q] = q end; return o end
        local c, all = D.conds(); local ch = D.s.ch
        for _, q in ipairs(c) do clean(q[1], 'condition') end
        if not all then -- only the place is missing
          V.hero = V.World.cityHex(D.LIST[which].id == 'br' and D.s.c or D.s.home); draw('-'); c, all = D.conds()
        end
        ok(all, D.LIST[which].id .. ch .. ' cannot be met'); if not all then break end
        S.q = {}; ok(D.ripe(), 'ripe'); ok(S.q[1], 'a page'); V.screen = 'scene'; draw('dream')
        local o = S.options(S.q[1]); ok(S.choose(run % #o + 1), 'chosen'); draw('dream')
        ok(D.s.st or D.s.ch == ch + 1, 'the next chapter')
        if D.s.st then ok(S.q[2] and S.q[2].k:match('_%d$'), 'the last page follows') end
      end
    end
    ok(D.s.st, D.LIST[which].id .. ' never ends'); if D.s.st then ends[D.s.st] = ends[D.s.st] + 1 end
    S.q = {}; V.screen = 'dream'; draw('-'); V.screen = 'deals'; draw('-'); clean(V.Story.epitaphLine(), 'epitaph')
  end end
  ok(ends[1] > 0 and ends[2] > 0 and ends[3] > 0, 'all three endings happen'); print('endings: bitter ' .. ends[1] .. ', half ' .. ends[2] .. ', triumph ' .. ends[3])
  -- money: saving, giving up, too old, heirs, save and load
  life(); local p = V.person; fit(p); p.cash = 100; D.start(1); ok(D.save(1000) and p.cash == 0 and D.s.fund == 100, 'saves only what there is'); ok(not D.save(10), 'an empty wallet')
  D.drop(); ok(not D.s and p.cash == 100, 'the money comes back'); V.screen = 'dream'; draw('-'); ok(D.free > V.elapsed, 'a year of rest')
  life(); D.start(3); fit(V.person); V.person.birthYear = nil
  local age = V.Hero.age; V.Hero.age = function() return 43 end; S.q = {}; V.person.cash = 10; D.s.fund = 70; App.mods.dream.week_end(V.person); ok(D.s.st and V.person.cash == 80, 'too old for the belt'); V.Hero.age = age
  life(); D.start(6); D.heir(); ok(D.s and D.s.k == 6, 'a child goes on'); D.start(2); D.heir(); ok(not D.s, 'a brother is personal'); D.start(1); D.s.st = 2; D.heir(); ok(not D.s, 'a new dream for a child')
  life(); D.start(1); D.s.st, D.s.end_ = 3, V.elapsed; ok(not D.another(), 'a year between dreams'); V.elapsed = V.elapsed + 366; V.screen = 'dream'; draw('-'); ok(D.another() and not D.s, 'another dream'); V.screen = 'dream'; draw('-'); clean(V.Story.epitaphLine(), 'epitaph'); D.start(2); ok(#V.Story.epitaphLine() > 40, 'both are remembered')
  life(); D.start(4); D.s.pr, D.s.q = 37, 61; V.Store.saveSlot(0, true); D.s = nil; V.Store.loadSlot(0); ok(D.s and D.s.k == 4 and D.s.pr == 37 and D.s.q == 61, 'saved')
end
print(bad == 0 and 'v44 OK ' .. n or 'v44 FAILED ' .. bad .. ' of ' .. n); if bad > 0 then os.exit(1) end
