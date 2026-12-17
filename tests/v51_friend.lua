-- v51: a friend for life. Every page with every answer, every move, prison, save and load, the heir, and many friendships from the first day to the last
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
local KINDS = { 'doc', 'law', 'sea', 'stage' }
for _, ru in ipairs(App.only == nil and { true, false } or { V.ru }) do
  V.setRu(ru)
  local keys = {}; for _, k in ipairs(S.names()) do if k:match('^pl_') then keys[#keys + 1] = k end end; ok(#keys == 27, 'pages ' .. #keys)
  for _, k in ipairs(keys) do for i = 1, 3 do for pass = 1, 10 do
    life(pass); V.noEvents = false; local n, f = V.Foe.somebody(nil, pass % 2 == 0)
    if k ~= 'pl_rain' and k ~= 'pl_dog' and k ~= 'pl_tick' then P.make(n, f, 50); P.e.k = KINDS[pass % 4 + 1]; P.e.r = pass % 4 + 1 end
    if pass == 9 then p.cash = 0 elseif pass == 10 then P.e = nil end
    if k == 'pl_foe' then V.Foe.make({ n = 'X Y', f = false }, 'law', 50, 'post') end; for s = 1, 6 do p.stats[s] = pass end
    S.q = {}; ok(S.push(k, { n = n, f = f and true or false, c = W.S(V.hero), v = 50, m = k == 'pl_son' and 'Old Name' or '$50' }), 'push ' .. k); V.screen = 'scene'; V.err = nil
    local e = S.q[1]; draw(); clean(S.say(S.defs[k].x, e.a), k); clean(S.say(S.defs[k].t, e.a), k); local oo = S.options(e); ok(#oo == 3); for _, o in ipairs(oo) do clean(S.say(o[1], e.a), k .. ' label') end
    local done = S.choose(i); ok(not tostring(V.err):find('attempt') and not tostring(V.err):find('%.lua'), k .. i .. ' crashed: ' .. tostring(V.err)); if done then clean(e.r, k .. i); draw() else ok(V.err, k .. i .. ' silent refusal') end
    ok(p.cash >= 0 and p.cash == p.cash // 1, k .. i .. ' cash ' .. tostring(p.cash)); V.err = nil; S.q = {}
    if P.e then ok(P.e.cl >= 0 and P.e.cl <= 100); V.screen = 'friend'; draw() end; V.screen = 'deals'; draw()
  end end end
  for _, k in ipairs(KINDS) do for r = 1, 4 do for i = 1, #P.DO do for _, far in ipairs({ false, true }) do
    life(r); local n, f = V.Foe.somebody(nil, r % 2 == 0); P.make(n, f, 70); local e = P.e; e.k, e.r = k, r; if i == 6 then e.me, e.md = 30, 1e6 end; p.health = 50
    if far then for c, t in ipairs(W.Cities()) do if c ~= e.c and not t.ghost then e.c = c; break end end end
    V.screen = 'friend'; draw(); V.err = nil; local done = P.doit(i); ok(done or V.err, 'silent ' .. i); ok(not tostring(V.err):find('attempt') and not tostring(V.err):find('%.lua'), 'move crashed ' .. tostring(V.err)); draw(); if done then clean(P.say, 'move ' .. i); ok(not P.doit(i), 'twice in a day') end; V.err = nil
  end end end end
  -- a trial gets lighter, once
  life(3); P.make('A B', false, 80); P.e.k, P.e.r = 'law', 4; V.EduLaw.openCase(W.S(V.hero), 'x', 100, 40, 60); local d = V.EduLaw.legalCase.prisonDays; ok(P.doit(5), V.err); ok(V.EduLaw.legalCase.prisonDays < d); P.e.did, P.e.fav = nil, nil; ok(not P.doit(5), 'helped twice')
  -- save, load, heir
  P.e.owe, P.e.od = 77, 12345; V.screen = 'place'; assert(V.Store.saveSlot(2, true)); P.e = nil; assert(V.Store.loadSlot(2)); p = V.person; ok(P.e and P.e.owe == 77 and P.e.n == 'A B', 'lost in the save')
  P.heir('Old Parent'); ok(P.left and not P.e); V.noEvents = false; S.q = {}; V.EduLaw.legalCase = nil; V.EduLaw.prisonDays = 0; App.mods.friend.week_end(p); ok(S.q[1] and S.q[1].k == 'pl_son', 'the parent\'s friend did not come ' .. tostring(S.q[1] and S.q[1].k) .. ' trip ' .. tostring(V.Trip.away()) .. ' army ' .. tostring(V.Army.f) .. ' town ' .. tostring(W.S(V.hero)) .. ' alive ' .. tostring(p.alive) .. ' left ' .. tostring(P.left))
  -- lost and found again
  for i = 1, 3 do life(5); p.cash = 500; P.make('E F', false, 14); V.noEvents = false; local e = P.e; e.did = -9999; V.elapsed = V.elapsed + 400; App.mods.friend.year_end(V.year); ok(e.st == 'lost', 'not parted'); V.screen = 'friend'; draw(); ok(not P.doit(1))
    P.next = 0; S.q = {}; V.EduLaw.prisonDays = 0; App.mods.friend.week_end(p); ok(S.q[1] and S.q[1].k == 'pl_far'); ok(S.choose(i)); ok((e.st == nil) == (i < 3) and (i == 3 or e.cl >= 38), 'postcard ' .. i) end
  -- prison
  life(4); P.make('C D', true, 60); V.noEvents = false; V.EduLaw.prisonDays = 90; local came; for w = 1, 30 do S.q = {}; V.elapsed = V.elapsed + 7; App.mods.friend.week_end(p); if S.q[1] then came = S.q[1].k; V.screen = 'scene'; draw(); ok(S.choose(1), V.err); draw(); break end end; ok(came == 'pl_jail', 'nobody came to prison'); V.EduLaw.prisonDays = 0
end
-- whole friendships: how a life goes for somebody attentive, ordinary and careless
for _, who in ipairs({ { 'attentive', 10, 1 }, { 'ordinary', 26, 0 }, { 'careless', 9999, 3 } }) do
  local age, pages, years, close, dead, lost, with, back, kinds = 0, 0, 0, 0, 0, 0, 0, 0, {}; local N = 60
  for seed = 1, N do
    life(seed % 12 + 1, 1920); V.noEvents = false; P.next = V.elapsed + 60; local t0, b, was = V.elapsed, nil, nil; local W0 = V.year
    for w = 1, 52 * 50 do
      p.alive, p.health, p.energy, p.satiety, p.cash = true, 80, 95, 95, 3000; V.elapsed = V.elapsed + 7; S.q = {}; V.hr = 8; V.hour = 8
      p.birth = p.birth; local y = W0 + (V.elapsed - t0) // 365
      if y > V.year then V.year = y; App.mods.friend.year_end(y) end
      if not S.q[1] then App.mods.friend.week_end(p, {}) end
      if S.q[1] then local k = S.q[1].k; pages = pages + 1; kinds[k] = (kinds[k] or 0) + 1; local i = who[3] == 0 and math.random(3) or who[3]; if not P.e then i = 1 end; if not S.choose(i) then V.err = nil; S.choose(3) end; if not b and P.e then b = V.elapsed end end
      if P.alive() and w % who[2] == 0 then P.doit(W.S(V.hero) == P.e.c and 1 or 2); V.err = nil end
      local st = P.e and P.e.st; if st ~= was then if st == 'lost' then lost = lost + 1 elseif st == 'dead' then dead = dead + 1; years = years + V.year - (W0 + (b - t0) // 365) elseif was == 'lost' then back = back + 1 end; was = st end
    end
    if P.alive() then with = with + 1; close = close + P.e.cl end; age = age + (b and (b - t0) / 365 or 50)
  end
  local l = {}; for k, c in pairs(kinds) do l[#l + 1] = k:sub(4) .. string.format(' %.1f', c / N) end; table.sort(l)
  print(string.format('%-10s met after %.1f y, %.1f pages in 50 y, parted %.2f, came back %.2f, died %.2f, still friends %d of %d at %d', who[1], age / N, pages / N, lost / N, back / N, dead / N, with, N, with > 0 and close // with or 0)); print('   ' .. table.concat(l, ', '))
end
print(bad == 0 and 'v51 OK ' .. n or 'v51 FAILED ' .. bad .. ' of ' .. n); if bad > 0 then os.exit(1) end
