-- 3.1: the living town, floors of a building, the exchange, owners and notices, the journalist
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

-- 1. the living town: every kind of change, many weeks, land left for the hero
for seed = 1, 4 do
  life(seed, 1950); local cid = where()
  for _, w in ipairs({ "fix", "new", "mon", "open", "green", "void", "shut", "worn", "lose" }) do V.Alive.change(cid, w); Town.show(cid); draw(1200) end
  for _ = 1, 400 do fresh(); App.emit("week_end", V.person, V.Week.newLedger(V.person)) end
  local n = 0; for _ in pairs(Town.own[cid] or {}) do n = n + 1 end; assert(n <= 24, "too many changes " .. n)
  Town.show(cid); draw(1200); save()
end
print("[1] living town OK")

-- 2. notices and the plan show the same; every private house and business has an owner
local bought, owners = 0, 0
for seed = 5, 9 do
  local p = life(seed, 1950); local cid = where(); p.cash = 90000
  local used, biz = Own.notice(cid); local homes = V.Market.homes(cid)
  for _, h in ipairs(homes) do assert(h.at and used[h.at].key == h.key, "a notice without a plot") end
  local s = (function() V.screen = "ads"; return draw() end)()
  for i in pairs(used) do assert(Own.of(cid, i), "no owner"); assert(Own.sells(Own.of(cid, i))) end
  for i = 1, Town.plan(cid).n do
    local q = Own.of(cid, i)
    if q then owners = owners + 1; assert(#q.name > 5 and q.age > 20); assert(q.name == Own.of(cid, i).name)
      Town.show(cid, i); local t = draw(1200); if used[i] and used[i] ~= true then assert(t:find("Продаётся") or t:find("For sale"), t) end
      Own.go(cid, i); draw() end
  end
  local h = homes[1]; local at = h.at; assert(V.Market.buyHome(cid, h), V.err)
  assert(Town.plan(cid)[at].t == "own" and V.Works.homeAt(cid, at) == V.estate, "bought another house"); bought = bought + 1
  local have = #V.Items.props(cid); save(); assert(#V.Items.props(cid) == have); assert(V.Works.homeAt(cid, at), "the house lost its plot")
end
print("[2] notices and owners OK: " .. owners .. " owners, " .. bought .. " homes")

-- 3. ways to an owner: words, money, threats, the gang, murder
local stat = {}
for seed = 1, 40 do
  local p = life(seed, 1950); local cid = where(); p.cash = 5000000
  local st = V.Street.get()
  for i = 1, Town.plan(cid).n do
    local q = Own.of(cid, i)
    if q and not q.never and not Own.sells(q) and (q.s.no or 0) <= V.elapsed then
      local how = ({ "coax", "low", "flood", "press", "kill" })[seed % 5 + 1]
      fresh(); V.EduLaw.legalCase = nil; Own.go(cid, i)
      local ok
      if how == "coax" then ok = Own.coax(q); Own.bid(Own.of(cid, i), Own.worth(q) * 2) elseif how == "low" then ok = Own.bid(q, math.floor(Own.worth(q) * 0.5)); assert(not Own.sells(Own.of(cid, i)), "sold for half") elseif how == "flood" then ok = Own.bid(q, Own.worth(q) * 4) elseif how == "press" then st.rep = 40; ok = Own.press(q, 1); Own.bid(Own.of(cid, i), Own.worth(q)) else ok = Own.kill(q) end
      assert(ok ~= false, how .. ": " .. tostring(V.err)); draw()
      local r = stat[how] or { 0, 0, 0 }; stat[how] = r; r[1] = r[1] + 1; if Own.sells(Own.of(cid, i)) then r[2] = r[2] + 1 end; if V.EduLaw.legalCase then r[3] = r[3] + 1 end
      if how == "kill" and st.kills > 0 then local o = Own.of(cid, i); if p.health >= 80 then assert(o.gone == 7, "no week of mourning"); V.elapsed = V.elapsed + 7; assert(Own.of(cid, i).gone == 0 and Own.of(cid, i).name ~= q.name, "the dead own a house") end end
      if how ~= "kill" and Own.sells(Own.of(cid, i)) and r[2] % 3 == 1 then
        q = Own.of(cid, i); local run = q.o.t == "obj" and (q.o.k == 13 or q.o.k == 19) and q.o.open
        assert(Own.buy(q, run), tostring(V.err)); assert(Town.plan(cid)[i].t == "own" or run, "not bought"); draw(1200)
        break
      end
      if r[1] % 4 == 0 then break end
    end
  end
  save()
end
for k, r in pairs(stat) do print(("    %s: %d tried, %d agreed, %d trials"):format(k, r[1], r[2], r[3])) end
print("[3] owners OK")

-- 4. the journalist
local honest, dirty = 0, 0
for seed = 1, 14 do
  local p = life(seed, 1950); local cid = where(); p.cash = 900
  local q = assert(Own.reporter(cid)); V.screen = "press_man"; draw(); if q.honest then honest = honest + 1 else dirty = dirty + 1 end
  for k = 1, 6 do
    fresh(); V.screen = "press_man"; draw()
    for _, b in ipairs(V.hits) do if b[2] == 420 + math.floor((k - 1) / 2) * 62 and (b[1] < 200) == (k % 2 == 1) then b[5]() end end
    draw(); V.modal = nil
  end
  fresh(); local r0 = V.Street.get().kills; local done = Own.kill(Own.reporter(cid), "j"); if V.Street.get().kills > r0 then V.elapsed = V.elapsed + 7; assert(Own.reporter(cid).name ~= q.name, q.name .. " lives on, kills " .. r0) end
  for _ = 1, 60 do App.emit("week_end", p, V.Week.newLedger(p)) end; save(); V.screen = "press_man"; draw()
end
assert(honest > 0 and dirty > 0); print("[4] journalists OK: " .. honest .. " honest, " .. dirty .. " not")

-- 5. a building by floors
do
  local p = life(3, 1950); local cid = where(); p.cash = 5000000
  V.screen = "town"; local i = assert(Town.site(cid)); Town.own[cid] = Town.own[cid] or {}; Town.own[cid][i] = { k = "lot", c = 20 }; Town.touch()
  V.screen = "town"; Town.show(cid, i); local t = draw(1200); assert(t:find("Построить") or t:find("Build"), t)
  for _, use in ipairs({ 1, 2, 3, 4, 5, 6, 7 }) do
    Town.own[cid][i] = { k = "block", g = { { 8, 8, 8 }, { 8, 8, 8 }, { 8, 8, 8 } }, c = 20 }; Town.touch(); local o = Town.own[cid][i]
    if Block.has then for f = 1, 3 do for c = 1, 3 do fresh(); if use ~= 6 or f == 1 then Block.set(cid, i, f, c, use) end end end end
    Block.at = { cid, i }; Town.show(cid, i); draw(1200)
    for _ = 1, 3 do App.emit("week_end", p, V.Week.newLedger(p)) end
    local n = Block.income and Block.income(cid, o); io.write("    use ", use, ": ", tostring(n), ";")
  end
  print()
  -- everything on the list is built from a bare plot, by the buttons only
  for k, key in ipairs({ "home", "rent", "g:shop", "g:rest", "g:cafe", "g:office", "g:work", "g:hotel" }) do
    fresh(); p.cash = 500000; i = assert(Town.site(cid)); Town.own[cid][i] = { k = "lot", c = 20 }; Town.touch(); Town.settle(cid)
    Block.raise(cid, i); draw()
    local n = 0; for h = 1, V.hitCount do local b = V.hits[h]; if tostring(b[6]):find("· около", 1, true) or tostring(b[6]):find("· about", 1, true) then n = n + 1; if n == k then b[5](); break end end end
    assert(V.screen == "tender", key .. ": " .. V.screen .. " " .. tostring(V.err)); draw()
    for h = 1, V.hitCount do if V.screen == "tender" and V.hits[h][2] > 80 and V.hits[h][2] < 690 then V.hits[h][5](); if V.screen == "confirm" then V.dialogAnswer(true) end end end
    assert(V.screen == "town", key .. " not ordered: " .. V.screen .. " " .. tostring(V.err)); assert(Town.own[cid][i].w, key .. " is not being built")
    for _ = 1, 250 do p.alive = true; p.cash = 500000; V.elapsed = V.elapsed + 7; local o = Town.own[cid][i]; if o.w and o.mw and not o.ct and not o.cw then o.ct = { n = "next crew", p = 9, r = 0, q = 0, d = 0, s = 0, e = 0, t = 1, g = 1 } end -- the first crew ran off with the advance
      App.emit("week_end", p, V.Week.newLedger(p)); if not Town.own[cid][i].w then break end end
    assert(not Town.own[cid][i].w, key .. " never ends"); Town.show(cid, i); draw(1200); Block.open(cid, i); draw(); assert(V.screen == "block", key .. " has no floors")
  end
  save(); print("[5] floors OK, eight buildings built")
end

-- 6. the exchange over thirty years: no share runs away, buying everything is not a money machine
do
  local sum, n = 0, 0
  for seed = 1, 6 do
    local p = life(seed, 1950); where(); p.cash = 1000; V.screen = "stock"; draw()
    for i = 2, #Stock.get().a do fresh(); Stock.buy(i, 90) end
    local spent = 1000 - p.cash; p.cash = 0
    for _ = 1, 52 * 10 do p.alive = true; p.cash = 0; V.elapsed = V.elapsed + 7; App.emit("week_end", p, V.Week.newLedger(p)) end
    local worth = 0; for k, o in pairs(Stock.get().own) do worth = worth + o.n * Stock.get().a[k].p / 100 end
    sum, n = sum + worth / math.max(1, spent), n + 1; V.screen = "stock"; V.filter = 2; draw(); save()
  end
  print(("[6] exchange OK: after ten years a basket is worth %.2f of its price"):format(sum / n)); assert(sum / n < 4 and sum / n > 0.4)
end
