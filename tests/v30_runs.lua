-- tests/v30_runs.lua: runs over the map for every moving trade, every answer, save in the middle of the way
_G.__TEST = true
local disk, texts, count = {}, {}, 0
local function f() return { draw = function(_, g, x, y, s) texts[#texts + 1] = tostring(s) end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function(_, k) return function(_, p) count = count + 1; if k == "polyline" then assert(#p <= 122 and #p >= 4 and #p % 2 == 0, "polyline " .. #p) end end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V; local W, R, Jobs = V.World, V.Runs, V.Jobs
local top = 0
local function draw() texts = {}; count = 0; on_draw(ctx, g); assert(not table.concat(texts, " "):find("Ошибка экрана"), V.screen .. ": " .. table.concat(texts, " | ")); assert(count < 980, V.screen .. " " .. count); top = math.max(top, count)
  for i = 1, V.hitCount do local h = V.hits[i]; assert(h[2] + h[4] <= 800, V.screen .. " below the edge") ; for k = i + 1, V.hitCount do local b = V.hits[k]
    assert(math.min(h[1] + h[3], b[1] + b[3]) - math.max(h[1], b[1]) <= 6 or math.min(h[2] + h[4], b[2] + b[4]) - math.max(h[2], b[2]) <= 6, "overlap " .. tostring(h[6]) .. " / " .. tostring(b[6])) end end end
local stat = {}
for _, role in ipairs({ 32, 33, 35, 36, 60, 14 }) do for life = 1, 6 do for _, year in ipairs({ 1938, 1964 }) do
  V.draft = tostring(life * 37); V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 7, year, 1; V.Hero.reroll(); V.candidate.age = 30; App.mods.ui_shell.createLife()
  V.Story.pending = false; V.Story.s = nil; V.noEvents = true
  local p = V.person
  local best; R.day = nil
  for cid, t in ipairs(W.Cities()) do if not t.ghost then
    Jobs.current = { cid = cid, roleId = role, craftId = role == 14 and 12 or 19, posTitle = "x", tier = 2, employer = "y", basePay = 40, weeklyPay = 40, hireDay = -40, shiftsDone = 0, weeksWorked = 9, load = 2, lastShiftDay = -1 }
    if #R.ways(cid, R.mode()) > 0 then best = cid; break end
  end end
  stat[role] = stat[role] or { 0, 0, 0, 0 }
  if best then
    V.hero = W.cityHex(best); V.Transit.syncHere(); p.cash = 300; assert(V.Items.startLease(best, "room")); V.Items.syncHousing()
    local lease = V.Items.lease; assert(lease)
    for n = 1, 4 do
      p.energy, p.health, p.illness, p.inj, p.satiety = 100, 95, 0, nil, 90; V.hour = 8; Jobs.current.lastShiftDay = -1; p.alive = true; R.rest = 0; V.Hands.last = -99
      V.screen = "run"; draw(); local o = R.offers(); assert(#o > 0); local cash = p.cash
      assert(R.start(o[(n + life) % #o + 1]), V.err); draw()
      local guard = 0
      while R.cur and p.alive and guard < 80 do
        guard = guard + 1; local c = R.cur
        V.screen = "hero"; if R.locked() then draw(); assert(V.screen == "run", "left the cab") end; V.screen = "run"; draw()
        if c.at then
          assert(W.S(V.hero) == c.to and p.housing == "hotel" and V.Items.lease == lease, "room lost"); V.open("place", 1); draw()
          if n == 2 then assert(V.Store.saveSlot(1, true)); assert(V.Store.loadSlot(1)); p = V.person; lease = V.Items.lease; V.noEvents = true; assert(R.cur and R.cur.at and lease) end
          if n == 3 then V.Week.advanceTurn(1); V.Week.remainingDays = 0; assert(R.cur and Jobs.current, "lost the job"); V.err = nil end
          if c.todo then V.screen = 'run'; draw(); V.Hands.cur = nil; assert(V.Hands.start()); draw(); V.Hands.cur.seenHow = 1; draw(); c.todo, c.stars = nil, 2; V.Hands.cur = nil end
          p.energy = 90; V.hour = 8; assert(R.home(), V.err)
        elseif c.ev then assert(R.answer((n + guard) % 2 + 1))
        elseif c.fin then if c.m == "train" then R.brake(guard % 3 + 1) else R.land(n == 4 and guard % 5 + 1 or c.fin.w) end
        else
          if c.m == "train" and c.st < 50 and year < 1956 then V.hits = V.hits; c.st = c.st + 26 end
          if c.broken then if guard % 3 == 0 then assert(V.Fix.self(c, 'run')); assert(V.screen == 'hands'); V.Hands.finish(guard % 4, 'x'); V.Gigs.leave(V.Hands.cur.gig); if V.Hands.cur and V.Hands.cur.stars then V.Hands.cur = nil end; V.screen = 'run'; draw() end; if c.broken then assert((guard % 2 == 0 and V.Fix.wait or V.Fix.hire)(c, 'run'), V.err) end
          else assert(R.go(n == 1 and 1 or n == 2 and 2 or guard % 3 + 1)) end end
      end
      assert(guard < 80, "endless run")
      if not p.alive then stat[role][4] = stat[role][4] + 1; break end
      assert(W.S(V.hero) == best and Jobs.current, "not home"); V.screen = "run"; draw()
      stat[role][1] = stat[role][1] + 1; stat[role][2] = stat[role][2] + p.cash - cash; if p.inj then stat[role][3] = stat[role][3] + 1 end
    end
  end
end end end
for r, s in pairs(stat) do print(string.format("    role %d: runs %d, cash per run %.1f, injuries %d, deaths %d", r, s[1], s[2] / math.max(1, s[1]), s[3], s[4])) end
for _, e in pairs(R.EV) do for _, q in ipairs(e) do for k = 2, 3 do assert(q[k][3][1]) end end end
assert(stat[32][1] > 10 and stat[35][1] > 5 and stat[60][1] > 5, "no runs")
print("v30 runs PASSED, worst screen " .. top)
