-- v50: big stakes. Every page with every answer, every screen and button, the run on the bank, building a railway, save and load, and the money over years
local disk = {}
_G.__TEST = true
local W8 = dofile('tools/font_widths.lua')
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (W8[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v return true end, remove = function(_, k) disk[k] = nil return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv('LIFE17_BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local V = App.V; local W, M, S = V.World, V.Mogul, V.Scene
local bad, n, cmds, low, broken = 0, 0, 0, 0, nil
local g = setmetatable({ text = function(_, x, y, s) cmds = cmds + 1; s = tostring(s); if type(y) == 'number' and y > low then low = y end
  if s:find('Screen error') or s:find('Ошибка экрана') or s:find('nil', 1, true) or s:find('[{}]') then broken = (broken or '') .. s end end }, { __index = function() return function() cmds = cmds + 1 end end })
local function ok(c, s) n = n + 1; if not c then bad = bad + 1; if bad < 30 then print('FAIL ' .. s) end end end
local function draw() cmds, low, broken = 0, 0, nil; on_draw(ctx, g); ok(not broken and cmds <= 980 and low <= 790, 'screen ' .. tostring(V.screen) .. ' ' .. cmds .. ' low ' .. low .. ' ' .. tostring(broken)) end
local p
local function week() p.alive, p.health, p.satiety, p.energy = true, 95, 95, 95; V.elapsed = V.elapsed + 7; local led = V.Week.newLedger(p); App.emit('week_end', p, led); return led end
local function life(seed, year, cash)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 6, year or 1925, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Scene.q, V.Events.pending, V.Story.s, V.Story.pending, V.noEvents = {}, nil, nil, false, true; p = V.person; p.cash = cash or 1e7
  for c, t in ipairs(W.Cities()) do if not t.ghost and (t.class or 1) >= 3 then V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero; return c end end
  error('no town')
end
local function route(new) M.cache = nil; local l = M.routes(); for _, q in ipairs(l) do if not new or not q.old then return q end end end
for _, ru in ipairs(V.Scene.names and App.only == nil and { true, false } or { V.ru }) do
  V.setRu(ru)
  local keys = {}; for _, k in ipairs(S.names()) do if k:match('^mg_') then keys[#keys + 1] = k end end; ok(#keys == 14, 'pages ' .. #keys)
  for _, k in ipairs(keys) do for i = 1, 3 do for pass = 1, 8 do
    life(pass); ok(M.openBank(), V.err); ok(M.openPaper(), V.err); local q = route(); ok(q and M.lay(q), 'no route ' .. tostring(V.err)); local r = M.s.r[1]
    if k == 'mg_hill' or k == 'mg_gran' then r.p = 40 end
    M.s.b.dep = 150000; for s = 1, 6 do p.stats[s] = 1 + pass end
    if pass == 7 then p.cash = 0 elseif pass == 8 then M.s = { r = {}, n = 1 } end
    V.noEvents = false; S.q = {}; local n, f = V.Foe.somebody(nil, pass % 2 == 0)
    ok(S.push(k, { n = n, f = f and true or false, c = W.S(V.hero), id = r.id, sum = 60000, m = '$60 000' }), 'push ' .. k); V.screen = 'scene'; V.err = nil
    local e = S.q[1]; draw(); local oo = S.options(e); ok(#oo == 3, k .. ' options')
    local done = S.choose(i); ok(not tostring(V.err):find('attempt') and not tostring(V.err):find('%.lua'), k .. i .. ' crashed: ' .. tostring(V.err)); if done then ok(type(e.r) == 'string' and not e.r:find('[{}<>|]'), k .. i .. ' leftover ' .. tostring(e.r)); draw() else ok(V.err, k .. i .. ' silent refusal') end
    ok(p.cash >= 0 and p.cash == p.cash // 1, k .. i .. ' cash ' .. tostring(p.cash)); V.err = nil; S.q = {}
    for _, sc in ipairs({ 'mogul', 'mg_bank', 'mg_rails', 'mg_line', 'mg_paper', 'deals' }) do M.id = r.id; V.screen = sc; draw() end
  end end end
  for seed = 1, 6 do life(seed); for _, sc in ipairs({ 'mogul', 'mg_bank', 'mg_rails', 'mg_paper' }) do V.screen = sc; draw() end
    ok(M.openBank() and M.openPaper()); for i = 1, #M.DO do M.s.p.d = -99; V.hr = 8; p.energy = 100; local ok1 = M.act(i); ok(ok1 or V.err, 'silent act ' .. i); V.screen = 'mg_paper'; draw(); V.err = nil end
    local b = M.s.b; b.dep = 200000; ok(not M.move(-b.cap), 'all the capital is out'); ok(M.move(10000)); ok(M.borrow(10000)); ok(b.own == 10000); ok(M.borrow(-50000)); ok(b.own == 0, 'own ' .. b.own)
  end
  -- a new railway from the first rail to the first train, through a save
  local laid
  for seed = 1, 14 do life(seed)
    for c, t in ipairs(W.Cities()) do if not laid and not t.ghost then V.hero = W.cityHex(c); local q = route(true); if q then
      laid = true; local cash = p.cash; ok(M.lay(q), V.err); local r = M.s.r[1]; ok(r.p == 0 and r.paid < r.cost * 0.3)
      for w = 1, 200 do if r.p >= 100 then break end; week(); r = M.s.r[1]; if w == 5 then V.screen = 'place'; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); p = V.person; r = M.s.r[1]; ok(r.p > 0 and #r.path == #q.path, 'the line is lost') end end
      ok(r.p == 100 and math.abs(r.paid - r.cost) < r.cost * 0.05, 'paid ' .. r.paid .. ' of ' .. r.cost); local a, b = W.Cities()[r.a], W.Cities()[r.b]; ok(a.station and b.station and a.railNet and a.railNet == b.railNet, 'no trains')
      V.screen = 'place'; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); p = V.person; ok(W.Cities()[r.a].railNet == W.Cities()[r.b].railNet and W.Cities()[r.b].station, 'the rails are gone after loading'); V.screen = 'map'; draw()
      ok(M.sell('r', r.id)); assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); p = V.person; ok(W.Cities()[r.b].station, 'the rails left with the owner')
    end end end
  end
  ok(laid, 'no new line anywhere')
end
-- money: ten years each
local function tell(name, cost, runs) local a, lo, hi, dead = 0, 1e9, -1e9, 0; for _, y in ipairs(runs) do local v = y == false and -10 or y; if y == false then dead = dead + 1 end; a = a + v / #runs; lo, hi = math.min(lo, v), math.max(hi, v) end
  print(string.format('%-34s %5.1f%% a year (%.0f to %.0f), ruined %d of %d', name, a, lo, hi, dead, #runs)) end
for lv = 1, 4 do local runs = {}
  for seed = 1, 24 do life(seed, 1910 + seed); M.openBank(); local b = M.s.b; b.lv = math.min(lv, 3); local alive = true
    for w = 1, 520 do if lv == 4 then local e = V.Civic.econState(W.Cities()[b.c]).id; b.lv = (e == 'boom' or e == 'stable') and b.tr > 45 and 3 or 1 end; S.q = {}; week(); if not M.s.b then alive = false; break end; if S.q[1] and S.q[1].k == 'mg_run' then p.cash = 120000; V.screen = 'scene'; S.choose(1); if not M.s.b then alive = false; break end end end
    runs[#runs + 1] = alive and (M.bankValue(M.s.b) / M.BANK) ^ 0.1 * 100 - 100 or false end
  tell('bank, lending ' .. ({ 'with care', 'as usual', 'greedily', 'by the times' })[lv], M.BANK, runs) end
for tone = 1, 3 do local runs = {}
  for seed = 1, 12 do life(seed, 1910 + seed); M.openPaper(); M.s.p.tone = tone; local got = 0; for w = 1, 520 do S.q = {}; week(); got = got + M.s.p.w; if S.q[1] and S.q[1].k == 'mg_suit' then got = got - S.q[1].a.sum * (tone == 1 and 0.4 or 0.6) end end; runs[#runs + 1] = got / 10 / M.PAPER * 100 end
  tell('newspaper, ' .. ({ 'honest', 'loud', 'as told' })[tone], M.PAPER, runs) end
for _, care in ipairs({ true, false }) do local runs, cost = {}, {}
  for seed = 1, 16 do life(seed, 1910 + seed); for _, q in ipairs(M.routes()) do if #runs < 40 then M.s.r = {}; M.cache = nil; p.cash = 1e7; if M.lay(q) then local r = M.s.r[1]; r.p = 100; local got = 0; cost[#cost + 1] = r.cost
    for w = 1, 260 do S.q = {}; p.cash = 1e7; week(); got = got + r.w; if care and r.q < 8 then got = got - M.railFix(r); r.q = 10 end; if S.q[1] and S.q[1].k == 'mg_crash' then got = got - r.cost * 0.15 end end; runs[#runs + 1] = got / 5 / r.cost * 100 end end end end
  table.sort(cost); print('railways cost', cost[1], cost[#cost // 2], cost[#cost]); tell(care and 'railway, cared for' or 'railway, left to rust', 0, runs) end
print(bad == 0 and 'v50 OK ' .. n or 'v50 FAILED ' .. bad .. ' of ' .. n); if bad > 0 then os.exit(1) end
