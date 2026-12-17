-- v52: the ten novelties of 4.0.0. Every page with every answer, every screen and move, save and load, the heir, and the rules they change
local disk = {}
_G.__TEST = true
local W8 = dofile('tools/font_widths.lua')
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (W8[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v return true end, remove = function(_, k) disk[k] = nil return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv('LIFE17_BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local V = App.V; local W, P, S = V.World, V.Pal, V.Scene
local bad, n, cmds, low, broken = 0, 0, 0, 0, nil
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; s = tostring(s); if type(y) == 'number' and y > low then low = y end
  if s:find('Screen error') or s:find('Ошибка экрана') or s:find('nil', 1, true) or s:find('[{}]') then broken = (broken or '') .. s end end }, { __index = function() return function() cmds = cmds + 1 end end })
local function ok(c, s) n = n + 1; if not c then bad = bad + 1; if bad < 30 then print('FAIL ' .. s) end end end
local function draw() cmds, low, broken = 0, 0, nil; on_draw(ctx, g); ok(not broken and cmds <= 980 and low <= 790, 'screen ' .. tostring(V.screen) .. ' ' .. cmds .. ' low ' .. low .. ' ' .. tostring(broken)) end
local p
local function life(seed, year)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 6, year or 1925, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Scene.q, V.Events.pending, V.Story.s, V.Story.pending, V.noEvents = {}, nil, nil, false, true; p = V.person; p.cash = 5000
end
local function clean(s, w) ok(type(s) == 'string' and not s:find('[{}<>|]') and not s:find('nil'), w .. ' leftover ' .. tostring(s)) end
local function crash(w) ok(not tostring(V.err):find('attempt') and not tostring(V.err):find('%.lua'), w .. ' crashed: ' .. tostring(V.err)); V.err = nil end
local PRE = { te = 18, wo = 10, dy = 9, sq = 16, fk = 15, le = 3, op = 5, he = 19, rd = 1, er = 11, ea = 9 }
local SCR = { 'temper', 'house_tree', 'secret', 'opus', 'obit', 'dares', 'heist', 'riddle', 'era', 'self', 'deals' }
local function setup(k, pass)
  local t = V.Temper.ORDER; for i = 1, pass % 6 do V.Temper.s.have[t[(i * 3 + pass) % #t + 1]] = V.year end
  V.Clan.s.heads = { { n = 'Old Parent', f = true, b = 1850, d = 1910, k = 'mayor', w = 'X' } }
  local sk = k:match('^sq_(%a+)'); if sk then V.Secret.s = { k = sk, n = tonumber(k:match('%d')) or 3, q = pass * 11, p = 'Ann Lee', f = pass % 2 == 0, next = 1e9 } end
  if k:match('^op_') then V.Opus.s = { k = pass % 6 + 1, st = k == 'op_last' and 5 or 2, pr = 100, q = pass * 10 } end
  if k:match('^he_') then V.Heist.s = { crew = {}, plan = { 1, 2, 3 }, k = pass % 4 + 1, cid = W.S(V.hero), cut = 40, sc = 50, al = pass % 4, won = pass % 4, act = 1, seed = pass }
    for r = 1, pass % 5 do if r < 5 then V.Heist.s.crew[r] = { n = 'C ' .. r, f = r % 2 == 0, s = r * 2, q = r } end end end
end
for _, ru in ipairs(App.only == nil and { true, false } or { V.ru }) do
  V.setRu(ru)
  local keys, cnt = {}, {}; for _, k in ipairs(S.names()) do local a = k:match('^(%a%a)_'); if PRE[a] then keys[#keys + 1] = k; cnt[a] = (cnt[a] or 0) + 1 end end
  for a, c in pairs(PRE) do ok(cnt[a] == c, a .. ' pages ' .. tostring(cnt[a])) end
  for _, k in ipairs(keys) do for i = 1, 4 do for pass = 1, 12 do
    life(pass % 10 + 1); V.noEvents = false; local n, f = V.Foe.somebody(nil, pass % 2 == 0)
    for s = 1, 6 do p.stats[s] = (pass - 1) % 10 + 1 end; if pass == 9 then p.cash = 0 end; setup(k, pass)
    S.q = {}; ok(S.push(k, { n = n, f = f and true or false, c = W.S(V.hero), v = 50, m = '$50', s2 = 'thing', q = V.Temper.ORDER[pass], k = pass % 6 + 1 }), 'push ' .. k); V.screen = 'scene'; V.err = nil
    local e = S.q[1]; local oo = S.options(e); if i > #oo then break end; draw(); clean(S.say(S.defs[k].x, e.a), k); clean(S.say(S.defs[k].t, e.a), k); for _, o in ipairs(oo) do clean(S.say(o[1], e.a), k .. ' label') end
    local done = S.choose(i); if done then crash(k .. i); clean(e.r, k .. i); V.screen = 'scene'; draw() else ok(V.err, k .. i .. ' silent refusal'); crash(k .. i) end
    ok(p.cash >= 0 and p.cash == p.cash // 1, k .. i .. ' cash ' .. tostring(p.cash)); for _, x in ipairs({ 'mood', 'stress', 'energy', 'health' }) do ok(p[x] >= 0 and p[x] <= 100, k .. i .. x .. p[x]) end; S.q = {}
    if pass < 4 then for _, s in ipairs(SCR) do V.screen = s; draw(); crash(s) end end
  end end end
  -- a life's work from the first step to the last
  for k = 1, 6 do for how = 1, 2 do life(k); V.noEvents = false; local d = V.Opus.LIST[k]; V.screen = 'opus'; draw(); ok(not V.Opus.start(k)); V.err = nil; p.crafts[d.c[1]] = 50; draw(); ok(V.Opus.start(k), V.err); local w = 0
    while not V.Opus.s.fin and w < 400 do w = w + 1; V.elapsed = V.elapsed + 7; V.Tale.last = -99; V.hr, V.hour = 8, 8; p.energy, p.cash = 90, 3000; V.Opus.work(how); crash('work'); if w % 5 == 0 then V.screen = 'opus'; draw(); V.elapsed = V.elapsed + 7; V.Opus.work(3); crash('critic'); V.screen = 'opus'; draw() end
      S.q = {}; App.mods.opus.week_end(p); if S.q[1] then ok(S.choose(1), V.err); crash('turn') end end
    ok(V.Opus.s.fin, 'the work never ended'); V.screen = 'opus'; draw(); V.screen = 'obit'; draw(); S.q = {} end end
  -- the heist from the note to the split
  local won, caught = 0, 0
  for seed = 1, 24 do local k = seed % 4 + 1; life(seed); V.noEvents = false; p.cash = 9000; for c, t in ipairs(W.Cities()) do if t.class >= 3 and not t.ghost then V.hero = W.cityHex(c); V.Transit.syncHere(); break end end
    local H = V.Heist; H.s.open = 1; V.screen = 'heist'; draw(); if not H.start(k) then ok(V.err, 'silent start') else
      local w = 0; H.cut(10); while w < 60 and not (H.ready() and H.s.sc >= 80) do w = w + 1; V.elapsed = V.elapsed + 4; V.hr, V.hour = 8, 8; p.energy = 90; for r = 1, 4 do V.hr, V.hour = 8, 8; H.hire(r); V.err = nil end; H.scout(); crash('scout'); for i = 1, 3 do if not H.s.plan[i] or w < 4 then H.way(i) end end; V.screen = 'heist'; draw() end
      ok(H.ready(), 'never ready'); V.hr, V.hour = 8, 8; p.energy = 90; S.q = {}; ok(H.go(), V.err); crash('go'); local g = 0
      while S.q[1] and g < 9 do g = g + 1; if S.q[1].r then table.remove(S.q, 1) else V.screen = 'scene'; draw(); ok(S.choose(S.q[1].k:match('%d$') and H.s.plan[tonumber(S.q[1].k:match('%d$'))] or 1), V.err); crash('night') end end
      ok(not H.s.k, 'the night did not end'); if V.EduLaw.legalCase then caught = caught + 1 else won = won + 1 end; V.screen = 'heist'; draw(); if H.s.due then V.elapsed = H.s.due.d + 1; V.Tale.last = -99; App.mods.heist.week_end(p); ok(V.EduLaw.legalCase or S.q[1], 'no aftermath') end end end
  print('heist: clean ' .. won .. ', caught ' .. caught)
  -- mysteries: the traces point to one person
  local one = 0
  for seed = 1, 120 do if seed % 20 == 1 then life(seed) end; local R = V.Riddle; R.s = { done = {} }; R.open(seed % 6 + 1); local c = 0; for i = 1, 5 do if R.fits(i) then c = c + 1; ok(i == R.s.g, 'wrong one fits') end end; ok(c == 1, 'solutions ' .. c); one = one + 1
    if seed % 6 == 0 then for i = 1, 5 do V.hr, V.hour = 8, 8; p.energy = 90; R.look(i); R.talk(i); V.hr, V.hour = 8, 8; R.talk(i); crash('ask'); for t = 1, 2 do V.filter = t; V.screen = 'riddle'; draw() end end; for i = 1, 5 do ok(R.s.cl[i][3] and R.s.who[i].met == 2, 'not seen') end; ok(R.accuse(seed % 12 == 0 and R.s.g or R.s.g % 5 + 1), V.err); crash('accuse'); V.screen = 'riddle'; draw(); clean(R.s.fin, 'riddle end') end end
  -- eras: every year has one, and the rules bite
  for y = 1905, 2030 do V.year = y; ok(V.Era.now()); V.screen = 'era'; if y % 5 == 0 then draw() end; ok(V.Events.priceMult(W.Cities()[1], 1) > 0.3); ok(V.Events.bizMult({ cid = 1 }) > 0.3) end
  -- save and load, the heir, the last page
  life(3); V.noEvents = false; V.Clan.s.hon = 33; V.Clan.s.relic = 'watch'; V.Temper.s.have.kind = 1930; V.Secret.s = { k = 'pay', n = 1, q = 40, p = 'A B', f = false, next = 9e5 }; V.Opus.s = { k = 2, st = 3, pr = 10, q = 50 }; V.Fork.s.w = { k = 'love', y = 1950, b = 1930, c = 1 }; V.Heist.s = { crew = { [4] = { n = 'D', f = true, s = 4, q = 2 } }, plan = { [2] = 3 }, k = 1, cid = 1, since = 5 }; V.Riddle.open(2, 1); V.Era.s.lend = { v = 5, d = 9e5, e = 'jazz' }; ok(V.Dare.take(1), V.err)
  local g = V.Riddle.s.g; V.screen = 'place'; assert(V.Store.saveSlot(2, true)); for _, m in ipairs({ 'temper', 'clan', 'secret', 'fork', 'opus', 'obit', 'heist', 'riddle', 'era' }) do App.mods[m].reset() end; assert(V.Store.loadSlot(2)); p = V.person
  ok(V.Clan.s.hon == 33 and V.Clan.s.relic == 'watch' and V.Temper.has('kind') and V.Secret.s.p == 'A B' and V.Opus.s.st == 3 and V.Fork.s.w.k == 'love' and V.Heist.s.crew[4].n == 'D' and V.Heist.s.plan[2] == 3 and V.Riddle.s.g == g and V.Riddle.s.who[5].n and V.Era.s.lend.v == 5 and V.Dare.s.k == 1, 'lost in the save')
  for _, s in ipairs(SCR) do V.screen = s; draw() end
  V.Family.kids = { { n = 'Kid ' .. V.Family.surname(p.name, false), f = true, b = V.year - 20, bond = 60, craft = 3, edu = 2 } }; p.health = 0; V.Body.die('heart'); V.EduLaw.checkDeathBio(); crash('death'); ok(V.screen == 'bio_end', V.screen); draw(); V.screen = 'obit'; draw(); ok(#V.Clan.hall() > 0); local hn = #V.Clan.hall(); V.Clan.bury(); ok(#V.Clan.hall() == hn, 'buried twice')
  local old = p.name; V.Family.continueAs(1); crash('heir'); p = V.person; ok(p.alive and p.name ~= old and V.Clan.s.heads[1] and V.Clan.s.heads[1].n == old, 'no head of the house'); V.screen = 'house_tree'; draw(); V.screen = 'deals'; draw(); ok(not V.Secret.s.k and not V.Opus.s.k and not V.Temper.has('kind'))
  V.noEvents = false; V.elapsed = V.elapsed + 10; V.Tale.last = -99; S.q = {}; App.mods.clan.week_end(p); ok(S.q[1] and S.q[1].k == 'dy_will', 'no last wish'); if S.q[1] then S.choose(1) end; crash('will'); ok(V.Clan.s.will); V.screen = 'house_tree'; draw()
  for _, kk in ipairs({ 'mayor', 'rich', 'poor', 'crook', 'star', 'opus', 'plain' }) do V.Clan.l = { { n = p.name, b = 1900, d = 1960, k = kk } }; V.screen = 'obit'; draw() end; V.Clan.l = nil
end
-- challenges: won and lost
for i, d in ipairs(V.Dare.LIST) do life(i); V.noEvents = false; ok(V.Dare.take(i), V.err); V.screen = 'dares'; draw(); V.Dare.check(); V.Dare.s.d = V.Dare.s.d - 9000; V.Dare.check(); crash('dare ' .. d.id) end
life(1); p.cash = 1; V.Dare.take(1); p.cash = 5000; V.Dare.check({}); ok(V.Dare.s.st == 2); V.Dare.st = nil; ok(V.Dare.stars().zero == 1, 'the star is lost'); V.screen = 'dares'; draw(); disk['dares.txt'] = 'rubbish'; V.Dare.st = nil; ok(V.Dare.stars(), 'bad file')
disk['hall.txt'] = 'rubbish'; V.Clan.l = nil; ok(#V.Clan.hall() == 0)
print('v52: checks ' .. n .. ', failures ' .. bad); os.exit(bad == 0 and 0 or 1)
