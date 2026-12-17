-- v49: rivals. Every page with every answer, every move, the buying out, save and load, and the money: what a firm brings when left alone and when fought for
local disk = {}
_G.__TEST = true
local W8 = dofile('tools/font_widths.lua')
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (W8[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v return true end, remove = function(_, k) disk[k] = nil return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv('LIFE17_BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local V = App.V; local W, Biz, R, S = V.World, V.Biz, V.Rival, V.Scene
local bad, n, cmds, low, broken = 0, 0, 0, 0, nil
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; s = tostring(s); if type(y) == 'number' and y > low then low = y end
  if s:find('Screen error') or s:find('Ошибка экрана') or s:find('nil', 1, true) or s:find('[{}]') then broken = (broken or '') .. s end end }, { __index = function() return function() cmds = cmds + 1 end end })
local function ok(c, s) n = n + 1; if not c then bad = bad + 1; if bad < 30 then print('FAIL ' .. s) end end end
local function draw() cmds, low, broken = 0, 0, nil; on_draw(ctx, g); ok(not broken and cmds <= 980 and low <= 790, 'screen ' .. tostring(V.screen) .. ' ' .. cmds .. ' low ' .. low .. ' ' .. tostring(broken)) end
local p, f
local function week() p.alive, p.health, p.satiety, p.energy = true, 95, 95, 95; V.elapsed = V.elapsed + 7; App.emit('week_end', p, V.Week.newLedger(p)) end
local function life(seed, fmt, year)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 6, year or 1925, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Scene.q, V.Events.pending, V.Story.s, V.Story.pending, V.noEvents = {}, nil, nil, false, true; p = V.person; p.cash = 1e7
  for c, t in ipairs(W.Cities()) do if not t.ghost and (t.class or 1) >= 3 then V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero
    local yes, x = Biz.openNew(c, fmt, Biz.start(fmt), nil, false, 1); assert(yes, x); f = x; f.workers = Biz.optimalStaff(f); return c end end
  error('no town')
end
local function rival(s, sh) R.make(f); local r = R.of(f); r.s, r.sh, r.d = s or 50, sh or 50, -99; return r end
for _, ru in ipairs(V.Scene.defs.ec_doctor.t[2] and { true, false } or { true }) do
  V.setRu(ru)
  local keys = {}; for _, k in ipairs(S.names()) do if k:match('^rv_') then keys[#keys + 1] = k end end; table.sort(keys); ok(#keys == 10, 'pages ' .. #keys)
  for _, k in ipairs(keys) do for i = 1, 3 do for pass = 1, 8 do
    life(pass, pass % 4 + 1); local r = rival(50); r.f = pass % 2 == 0; r.t = pass % 4 + 1; r.owe, r.due = 100, 0
    for q = 1, 6 do p.stats[q] = 1 + pass end
    if pass > 4 then p.cash, f.cash = 0, 0 end
    V.noEvents = false; S.q = {}; ok(S.push(k, { n = r.n, f = r.f, c = f.cid, id = f.id, m = k == 'rv_buy' and '$500' or f.name, sum = 500 }), 'push ' .. k); V.screen = 'scene'
    local e = S.q[1]; draw(); local oo = S.options(e)
    if oo[i] then local done = S.choose(i); ok(not tostring(V.err):find('attempt'), 'crashed: ' .. tostring(V.err)); if done then ok(type(e.r) == 'string' and not e.r:find('[{}<>|]'), k .. i .. ' leftover ' .. tostring(e.r)); draw() else ok(V.err, k .. i .. ' silent refusal') end end
    V.err = nil; S.q = {}; V.screen = 'business'; V.filter = 1; draw(); R.show(); draw()
  end end end
  for i = 1, #R.DO do for pass = 1, 12 do
    life(pass, 2); local r = rival(50); r.t = pass % 4 + 1; r.f = pass % 2 == 0; for q = 1, 6 do p.stats[q] = pass % 10 + 1 end
    R.show(); draw(); p.energy = 100; V.hr = 8; local c = p.cash + f.cash; local did = R.act(f, i); ok(did, 'move ' .. i .. ' ' .. tostring(V.err)); ok(p.cash + f.cash <= c, 'a move that pays'); ok(not (R.say or ''):find('[{}<>|]'), R.say); draw(); ok(not R.act(f, i), 'two moves in a day')
  end end
  life(3, 2); local r = rival(60); R.show(); draw(); V.hr = 8; ok(R.bid(f, 5) and r.m ~= 'gone', 'sold for five dollars'); draw(); r.d = -99; V.hr = 8; ok(R.bid(f, math.ceil(R.ask(f)) + 1) and r.m == 'gone', 'not sold'); draw()
  V.screen = 'place'; f.deal = { m = 1.3, w = 9 }; local id, u = f.id, r.u; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); p = V.person; f = R.firm(id); ok(R.of(f) and R.of(f).u == u and R.of(f).m == 'gone', 'lost in the save'); ok(f.deal and f.deal.w == 9, 'the order is lost in the save'); R.show(); draw()
end
V.setRu(true)
-- money: five years; left alone, with a manager and care, fighting
local function years(seed, fmt, how)
  life(seed, fmt); f.workers = Biz.optimalStaff(f)
  if how ~= 'alone' then Biz.hireManager(f, Biz.listManagerCandidates(f.cid, f)[2]) end
  local sh, got, lose, start = 0, 0, 0, Biz.FORMATS[fmt][4] + Biz.start(fmt)
  for w = 1, 260 do
    S.q = {}; Biz.pendingEvent = nil; p.cash = 1e7; week(); if f.cond <= 0 then return -100, lose, 0 end
    got = got + f.lastProfit; if f.lastProfit < 0 then lose = lose + 1 end; if f.cond < 7 then Biz.repair(f); got = got - Biz.repairCost(f) end
    f.cash = math.max(f.cash, Biz.start(fmt)); if how == 'alone' and f.stock < Biz.weekNeed(f) then Biz.buyBatch(f, Biz.weekNeed(f) - f.stock) end
    local r = R.of(f)
    sh = sh + (r and r.sh or 50) / 260
    if how == 'fight' and r and r.m ~= 'gone' and w % 3 == 0 then V.hr = 8; p.energy = 100; local c = p.cash + f.cash
      if r.s < 42 and w % 2 == 1 then R.bid(f, math.ceil(R.ask(f)) + 1) else R.act(f, r.m == 'war' and 1 or r.s > 55 and 2 or w % 2 == 0 and 1 or 3) end
      got = got - (c - p.cash - f.cash) end
  end
  return got / 5 / start * 100, lose, sh
end
for _, fmt in ipairs({ 1, 2, 3, 4, 5, 9 }) do for _, how in ipairs({ 'off', 'alone', 'care', 'fight' }) do
  local a, l, b, lo, hi = 0, 0, 0, 1e9, -1e9
  local mult = R.mult; if how == 'off' then R.mult = function() return 1, 1 end end
  for seed = 1, 6 do local y, q = years(seed, fmt, how == 'off' and 'alone' or how); a = a + y / 6; l = l + q / 6; lo, hi = math.min(lo, y), math.max(hi, y); if y == -100 then b = b + 1 end end
  R.mult = mult
  print(string.format('%-18s %-6s %6.0f%% a year (%.0f to %.0f), %2.0f losing weeks of 260, failed %d', Biz.FORMATS[fmt][3], how, a, lo, hi, l, b))
end end
print(bad == 0 and 'v49 OK ' .. n or 'v49 FAILED ' .. bad .. ' of ' .. n); if bad > 0 then os.exit(1) end
