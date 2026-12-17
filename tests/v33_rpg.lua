-- 3.1.1: odds from the hero and the town, levels, training, the mayor's land, a past with trades, small games, the ring, the court
_G.__TEST = true
local BUNDLE = os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"
local texts, cmds = {}, 0
local WIDTHS = dofile("tools/font_widths.lua")
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (WIDTHS[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local G = setmetatable({}, { __index = function(_, k) return function(_, x, y, s)
  cmds = cmds + 1
  if k == "text" then
    s = tostring(s); texts[#texts + 1] = s
    assert(not s:find("[\1-\8\14-\31\127{}]") and not s:find("nil", 1, true) and not s:find("…", 1, true), "raw text: " .. s)
  elseif k == "polyline" then assert(type(x) == "table" and #x % 2 == 0 and #x <= 122, "bad line") end
end end })
local disk = {}
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) },
  device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(BUNDLE); on_load(ctx)
local V = App.V; local W, Scene = V.World, V.Scene
local function draw(max) texts, cmds = {}, 0; on_draw(ctx, G); assert(cmds <= (max or 980), V.screen .. " costs " .. cmds); return table.concat(texts, "\n") end
local function life(seed, year, size)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = size or 2, 2, 7, year or 1934, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.s, V.Story.pending = nil, false; V.noEvents = true; Scene.q = {}; V.Events.pending = nil
  local p = V.person; p.cash, p.energy, p.health = 5000, 100, 100; return p
end
local function fresh() local p = V.person; p.energy, p.health, p.satiety, p.alive = 100, 100, 90, true; V.hour, V.minute = 8, 0; V.elapsed = V.elapsed + 1; V.err = nil; p.cash = math.max(p.cash, 500) end
local function save() V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2), "the save does not load"); end
local function go(c) V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero; V.Items.onHexEnter(V.hero); V.Transit.syncHere(); W.updateRoutes() end

local Town, Own, Stock, Block = V.Town, V.Owner, V.Stock, V.Block
local towns = {}
local function where() towns = {}; for c, t in ipairs(W.Cities()) do if not t.ghost and t.class >= 2 then towns[#towns + 1] = c end end; go(towns[#towns]); return towns[#towns] end


local O, H, G, R = V.Odds, V.Hands, V.Gigs, V.Ring
local function stats(p, n) for k = 1, 6 do p.stats[k] = n end end

-- 1. the same deed is safer for a clever hero in a careless town
do
  local p = life(1, 1950); local cid = where(); local t = W.Cities()[cid]
  stats(p, 2); t.d.safe = 90; local bad = O.caught(cid, 20); stats(p, 9); t.d.safe = 20; local good = O.caught(cid, 20); assert(good + 10 < bad, good .. " " .. bad)
  stats(p, 2); local a, b, c = O.talk(cid, 40, 10), O.fight(40), O.run(40); local prey = O.prey(); stats(p, 9); assert(O.talk(cid, 40, 10) > a and O.fight(40) > b and O.run(40) > c and O.prey() < prey)
  V.Politics.addFame(cid, -60); local dread = O.scare(cid, 30); V.Politics.addFame(cid, 120); assert(O.scare(cid, 30) < dread, "a bad name must frighten")
  print("[1] odds OK: caught " .. good .. "-" .. bad .. ", attacked " .. O.prey() .. "-" .. prey)
end

-- 2. training has a ceiling, age takes back, levels give skills
do
  local p = life(2, 1950); where(); stats(p, 3); App.emit("reset"); O.birthday(p)
  for _ = 1, 4000 do fresh(); O.grow(1, 10) end
  assert(p.stats[1] >= 4 and p.stats[1] <= 8, "from 3 to " .. p.stats[1]); local top = p.stats[1]
  local lv = O.level(); O.xp(5000); assert(O.level() > lv); local _, _, _, pts = O.level(); assert(pts > 0)
  for k = 1, #O.PERK do O.learn(O.PERK[k]) end
  p.born = (p.born or 1930) - 50; for _ = 1, 25 do O.birthday(p) end; print("[2] training OK: 3 to " .. top .. ", in old age " .. p.stats[1]); save()
end

-- 3. most settled people begin with a job, the old know more trades than the young
do
  local n, work, young, old, yn, on = 0, 0, 0, 0, 0, 0
  for seed = 1, 120 do
    local p = life(seed * 7, 1960); local k = 0; for _, v in pairs(p.crafts) do if v > 0 then k = k + 1 end end
    if V.Hero.age(p) < 25 then young, yn = young + k, yn + 1 elseif V.Hero.age(p) > 35 then old, on = old + k, on + 1 end
    if p.startCid == p.home then n = n + 1; if V.Jobs.current then work = work + 1; V.open("jobs", 1); draw() end end
  end
  assert(work > n * 0.5 and work < n, work .. "/" .. n); assert(on == 0 or yn == 0 or old / on > young / yn); print("[3] starts OK: " .. work .. " of " .. n .. " have a job")
end

-- 4. land of the town is the mayor's business
do
  local sold, dead = 0, 0
  for seed = 1, 12 do
    local p = life(seed, 1950); local cid = where(); p.cash = 900000
    for i = 1, Town.plan(cid).n do local q = Own.of(cid, i)
      if q and q.town and not q.never and not Own.sells(q) then
        fresh(); Own.go(cid, i); local t = draw(); assert(not t:find("Согласится за", 1, true))
        local gold = V.Politics.treasury[cid] or 0
        assert(Own.bid(q, Own.worth(q) * 4), V.err); draw(); q = Own.of(cid, i); assert(Own.sells(q)); assert(Own.buy(q), V.err); assert((V.Politics.treasury[cid] or 0) > gold, "the town got nothing"); sold = sold + 1; break
      end end
    local m = Own.mayor(cid); if m then local k0 = V.Street.get().kills; fresh(); Own.kill(m); if V.Street.get().kills > k0 then dead = dead + 1; assert(Own.vacant(cid) > 0); V.elapsed = V.elapsed + 8; assert(Own.vacant(cid) == 0 and Own.mayor(cid).name ~= m.name, "the same mayor") end end
    save()
  end
  assert(sold > 3 and dead > 3, sold .. " " .. dead); print("[4] the mayor OK: sold " .. sold .. ", successors " .. dead)
end

-- 5. every small game can be finished by tapping at random, and every result is said aloud
local marks = {}
for _, k in ipairs({ "purse", "lock", "safe", "tune", "quiz", "cut", "shelf", "load", "till", "order", "ledger", "seek", "field", "truth", "pipes" }) do
  for seed = 1, 25 do
    local p = life(40 + seed % 3, 1950); where(); math.randomseed(seed); fresh(); H.cur = nil
    H.gig(k, { id = k == "purse" and "purse" or k == "shelf" and "shelf" or "cart", c = W.S(V.hero), lv = seed % 3 + 1, dark = k == "purse" and 1 or nil, back = "gigs" })
    local c = H.cur; draw(1000); c.seenHow = 1
    for n = 1, 400 do if c.stars then break end; draw(1000); if n == 30 then V.screen = "hands"; save(); V.screen = "hands"; c = assert(H.cur, "the game is lost in the save"); draw() end; local b = V.hits[math.random(V.hitCount)]; if b[2] > 70 and b[2] < 700 then b[5]() end; V.screen = "hands"; p.energy = 90 end
    if c.stars then marks[k] = marks[k] or { [0] = 0, 0, 0, 0 }; marks[k][c.stars] = marks[k][c.stars] + 1; V.screen = "hands"; assert(#draw() > 40); assert(type(c.gain) == "string") end
  end
  local m = marks[k]; assert(m or k == "pipes", k .. " has no end"); if m then print(("    %s: 0 x%d, 1 x%d, 2 x%d, 3 x%d"):format(k, m[0], m[1], m[2], m[3])) end
end
do -- a careful player can win each dark game
  local won = { 0, 0, 0 }
  for seed = 1, 40 do
    local p = life(41, 1950); where(); math.randomseed(seed); stats(p, 5); local n
    local function tap(want) V.screen = "hands"; draw(1000); for h = 1, V.hitCount do local b = V.hits[h]; if b[6] == want then b[5](); return true end end; error("no button " .. want) end
    local function play(k) fresh(); H.cur = nil; H.gig(k, { id = "cart", c = 1, lv = seed % 3 + 1, back = "gigs" }); H.cur.seenHow = 1; return H.cur end
    local c = play("purse"); local PG = H.G.purse; local STEP = { "Расстегнуть пальто", "Два пальца в карман", "Вытянуть кошелёк", "Спрятать в рукав" }
    while not c.stars do -- move the hand when the car shakes, wait on the straight while there is time
      local nz, left = PG.noise(c), c.stop - c.pos
      if nz <= 10 or left <= 5 - c.st or (c.al + nz < 45 and c.tr[c.pos] >= 2) then tap(STEP[c.st + 1] .. " · " .. c.st + 1 .. "/4") else tap("Ждать") end end
    if c.stars > 0 then won[1] = won[1] + 1 end
    c = play("lock"); while not c.stars do local w = H.G.lock.word(c, c.on); tap(w == "туго" and "Чуть · 1" or "Сильно · 3") end
    if c.stars > 0 then won[2] = won[2] + 1 end
    c = play("shelf"); local G = H.G.shelf
    local function where_next(o, d, nx) if nx == 1 then return (o + d - 1) % 18 + 1, d elseif nx == 3 then return o, -d end; return o, d end
    for _ = 1, 120 do if c.stars then break end
      -- plan as if he walked on for ever after the step he has announced; think again every move
      local q, seen, goal = { { c.x, c.y, c.o, c.d, {}, c.sum, nil, 0, c.nx } }, {}, nil
      for i = 1, 20000 do local s = q[i]; if not s or goal then break end
        local o, dd = where_next(s[3], s[4], s[9])
        local v, kx, ky = G.sees({ m = c.m, o = o, d = dd, blind = 0, seen = 1 }); local _, ox, oy = G.sees({ m = c.m, o = s[3], d = s[4], blind = 1, seen = 0 })
        for d = 0, 4 do local a, b = s[1] + ({ [0] = 0, 1, -1, 0, 0 })[d], s[2] + ({ [0] = 0, 0, 0, 1, -1 })[d]
          if not G.wall(c, a, b) and not (d > 0 and ox == a and oy == b) then
            local key, sum, got = a * 10 + b, s[6], s[5]; local k = c.g[key]
            if k and not got[key] then local t = {}; for x in pairs(got) do t[x] = true end; t[key] = true; got = t; sum = sum + G.THING[k][2] end
            if b == 6 and d > 0 and sum >= 5 then goal = { a, b, o, dd, got, sum, s, d }; break end
            if b == 6 or not v[key] and not (kx == a and ky == b) then local z = key .. ":" .. o .. ":" .. dd .. ":" .. sum; if not seen[z] then seen[z] = true; q[#q + 1] = { a, b, o, dd, got, sum, s, d, 1 } end end
          end end end
      local s = goal; while s and s[7] and s[7][7] do s = s[7] end
      tap((not s or s[8] == 0) and "Ждать" or s[1] .. ":" .. s[2])
    end
    if (c.stars or 0) >= 2 then won[3] = won[3] + 1 end; H.cur = nil
  end
  print("    careful hands of 40: purse " .. won[1] .. ", lock " .. won[2] .. ", shop " .. won[3]); assert(won[1] >= 24 and won[2] >= 26 and won[3] >= 24)
end
do -- the board
  local p = life(9, 1950); local cid = where(); local seen = {}
  for _ = 1, 60 do fresh(); H.cur = nil; V.screen = "gigs"; draw(); local l = G.offers(cid); assert(#l >= 3, "an empty board"); for _, j in ipairs(l) do seen[j[1]] = true end; assert(G.take(l[1][1]), V.err); assert(H.cur); draw(); V.Hands.finish(3, "ok"); assert(p.cash > 0); draw(); H.cur = nil end
  local n = 0; for _ in pairs(seen) do n = n + 1 end; assert(n >= 10); V.screen = "season_work"; draw(); print("[5] small games OK, kinds of odd jobs: " .. n)
end

-- 6. the ring: the strong win, the weak lose, the same hands play
local function bout(p, smart)
  local f = R.get().f
  for _ = 1, 40 do if f.over then break end; draw(1000); R.act(smart and ({ 4, 4, 1, 1 })[f.tl] or math.random(4)) end
  assert(f.over); draw(1000); local w = f.win; R.get().f = nil; return w
end
do
  local win = {}
  for _, n in ipairs({ 3, 6, 9 }) do for _, smart in ipairs({ false, true }) do
    local w, t = 0, 0
    for seed = 1, 4 do local p = life(seed, 1950); where(); math.randomseed(seed); stats(p, n); R.get().r = { 3, 3, 3 }
      for k = 1, 30 do fresh(); V.elapsed = V.elapsed + 6; p.inj = nil; V.EduLaw.legalCase, V.EduLaw.prisonDays = nil, 0; R.get().r[k % 3 + 1] = 3; assert(R.start(k % 3 + 1, k % 4 == 0 and 5 or 0), V.err); t = t + 1; if bout(p, smart) then w = w + 1 end end end
    win[#win + 1] = math.floor(100 * w / t) end end
  print("[6] the ring OK: wins at stats 3/6/9, at random and with thought: " .. table.concat(win, " ")); assert(win[1] < win[3] and win[3] < win[5] and win[2] > win[1])
  local p = life(3, 1950); where(); R.get().w = 4; V.screen = "ring"; draw(); Scene.push("ring_fix", { n = "$30", m = 30 }); for k = 1, 3 do V.screen = "scene"; draw(); Scene.choose(k); draw(); Scene.push("ring_fix", { n = "$30", m = 30 }) end; Scene.q = {}; save()
end

-- 7. the court: a clever man with a lawyer goes free more often; the first sentence is suspended; stories in prison do not repeat
do
  local p = life(4, 1950); local cid = where(); stats(p, 2); local lc = V.EduLaw.openCase(cid, "Кража", 500, 14, 1); local a = V.EduLaw.mercy(lc); stats(p, 9); lc.hasLawyer = true; assert(V.EduLaw.mercy(lc) > a + 25); V.screen = "edu_law"; V.filter = 3; draw()
  p.cash = 10; local hit = O.hit; O.hit = function() return false end; for _ = 1, 3 do fresh(); p.cash = 10; V.Week.passNight(V.Week.newLedger(p)) end; O.hit = hit
  assert(not V.jailed() and (p.probation or 0) > V.elapsed, "no suspended sentence")
  V.Prison.enter(100); V.EduLaw.prisonDays = 110; V.noEvents = false; local told, n = {}, 0
  for _ = 1, 100 do p.health = 90; if V.EduLaw.prisonDays < 20 then V.EduLaw.prisonDays = 40 end; V.elapsed = V.elapsed + 1; App.mods.prison.day_step(p); if Scene.q[1] then local k = Scene.q[1].k; assert(not told[k], k .. " again"); told[k] = true; n = n + 1; V.screen = "scene"; draw(); Scene.choose(1 + n % 2); draw(); Scene.q = {} end end
  assert(n >= 7); print("[7] the court and prison OK: " .. n .. " stories, none twice")
end
print("=== v33 OK ===")
