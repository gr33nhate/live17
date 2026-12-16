-- tests/v35_wards.lua: districts, lists of buildings, raids by district, bribes with a sum named by the player
_G.__TEST = true
local disk, count, texts = {}, 0, {}
local function f() return { draw = function(_, g, x, y, s) texts[#texts + 1] = tostring(s) end, measure = function(_, s) return #tostring(s) * 6 end, height = function() return 20 end } end
local g = setmetatable({}, { __index = function(_, k) return function(_, p) count = count + 1; if k == "polyline" then assert(#p >= 4 and #p <= 122 and #p % 2 == 0, "polyline " .. #p) end end end })
_G.ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end }, fonts = { size = f, bold = f, small = f() },
  layers = { create = function() return { draw = function(_, fn) fn(g) end } end }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv("LIFE17_BUNDLE") or "build/index-full.lua"); on_load(ctx)
local V = App.V
if App.only ~= "en" then V.setRu(true) end
local function draw() count, texts = 0, {}; on_draw(ctx, g); local all = table.concat(texts, " "); assert(not all:find("Ошибка экрана") and not all:find("Screen error"), all); assert(count < 980, V.screen .. " " .. count); return all end
local function tap(x, y) on_input(ctx, { type = "pointer", phase = "down", x = x, y = y }); on_input(ctx, { type = "pointer", phase = "up", x = x, y = y }); draw() end


local W, Town, D, P, Biz, Items = V.World, V.Town, V.Ward, V.Power, V.Biz, V.Items
local function life(seed, year, size) V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start = size or 1, 3, 5, year or 1932; V.originPick = 1; V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.pending = false; V.Story.s = nil; return V.person end
local function big() local b; for id, t in ipairs(W.Cities()) do if not t.ghost and (not b or t.pop > W.Cities()[b].pop) then b = id end end; return b end
local function town(p) local cid = big(); V.hero = W.cityHex(cid); V.Transit.syncHere(); Items.syncHousing(); p.cash = 50000; return cid, W.Cities()[cid] end
local function save() V.screen = "place"; assert(V.Store.saveSlot(2, true)); assert(V.Store.loadSlot(2)); return V.person end
local function rested() V.hour, V.minute = 8, 0; V.Week.acc = nil; V.person.energy = 100 end

-- 1. districts: one rich and one poor in every town of two or more, the centre is not always the best, names differ
do
  local towns, centre, gap, rr, rp = 0, 0, 0, 0, 0
  local sum = {}
  for seed = 1, 6 do
    life(300 + seed, 1955, 1 + seed % 3)
    for cid, t in ipairs(W.Cities()) do if not t.ghost then
      local n, names, hi, lo, best = D.count(cid), {}, 0, 11, 1
      for d = 1, n do
        local m = D.info(cid, d); assert(m.wealth >= 1 and m.wealth <= 10 and m.cond >= 1 and m.safe >= 1)
        assert(not names[D.name(cid, d)], "same name twice: " .. D.name(cid, d)); names[D.name(cid, d)] = true
        if m.wealth > hi then hi, best = m.wealth, d end; lo = math.min(lo, m.wealth)
        local list = D.list(cid, d); local own = 0; for i = (d - 1) * 36 + 1, d * 36 do local o = Town.plan(cid)[i]; if o.t == "obj" or o.t == "house" then own = own + 1 end end
        assert(#list >= own, "a building is missing from the list")
        local r = D.raid({ cid = cid, level = 1 }, d); assert(r >= 1 and r <= 60)
        if m.wealth >= 7 then rr = rr + 1; sum.r = (sum.r or 0) + r elseif m.wealth <= 4 then rp = rp + 1; sum.p = (sum.p or 0) + r end
      end
      if n > 1 then towns = towns + 1; gap = gap + hi - lo; if best == 1 then centre = centre + 1 end; assert(hi - lo >= 2, "no difference in " .. W.title(t) .. " " .. hi .. " " .. lo) end
    end end
  end
  print(("    towns %d, the centre is the richest in %d%%, gap %.1f; raid a week: rich %.0f%%, poor %.0f%%"):format(towns, 100 * centre // towns, gap / towns, sum.r / rr, sum.p / rp))
  assert(centre > towns * 0.2 and centre < towns * 0.8 and sum.r / rr > sum.p / rp * 2)
end
print("[1] districts OK")

-- 2. every page of every list, the plan from the list, a business in the chosen district, moving it
do
  local p = life(91, 1955, 3); local cid, t = town(p); local n = D.count(cid); assert(n >= 2)
  for id, c in ipairs(W.Cities()) do if not c.ghost then for d = 1, D.count(id) do D.show(id, d); draw(); for pg = 1, V.pageMax or 1 do V.page = pg; draw() end end end end
  D.show(cid, 2); draw(); tap(200, 300); assert(V.screen == "town" and D.of(Town.sel) == 2, V.screen); draw()
  local rich, poor = 1, 1
  for d = 1, n do if D.info(cid, d).wealth > D.info(cid, rich).wealth then rich = d end; if D.info(cid, d).wealth < D.info(cid, poor).wealth then poor = d end end
  V.open("business", 3); draw(); D.choose(8); draw(); tap(200, 100); assert(V.screen == "confirm", V.screen); draw(); V.dialogAnswer(true); draw(); assert(#Biz.firms == 1 and D.firm(Biz.firms[1]) == 1, V.err)
  for _, fmt in ipairs({ 6, 7 }) do assert(D.open(cid, fmt, poor), V.err); local f = Biz.firms[#Biz.firms]; assert(f.illegal and D.firm(f) == poor); V.open("business", 1); draw(); D.risk(f); draw() end
  local f = Biz.firms[1]; local a, b = D.raid(f, rich), D.raid(f, poor); assert(a > b + 5, a .. " " .. b)
  assert(D.trade({ cid = cid, d = rich }) > D.trade({ cid = cid, d = poor }))
  local c = p.cash; assert(D.move(f, rich == 1 and poor or rich), V.err); assert(D.firm(f) ~= 1 and p.cash < c); V.screen = "shady"; draw()
  p = save(); assert(D.firm(Biz.firms[1]) ~= 1); D.risk(Biz.firms[1]); draw()
  print("    one firm: rich " .. a .. "%, poor " .. b .. "%")
end
print("[2] lists and places OK")

-- 3. people who are paid: some refuse, some want a lot; paying makes raids rarer; chiefs change
do
  local took, all, mt, big1, spread = 0, 0, 0, 0, {}
  local seen = {}
  for seed = 1, 8 do
    local p = life(500 + seed, 1955, 1)
    for cid, t in ipairs(W.Cities()) do if not t.ghost then
      all = all + 1
      local c1, m1 = P.chiefTakes(cid), P.takes(cid); if c1 then took = took + 1 end; if m1 then mt = mt + 1 end
      local base = P.price(cid, { k = "chief" }); local x = P.need(cid, { k = "chief" }) / base; if x > 3 then big1 = big1 + 1 end
      for _, k in ipairs({ "chief", "roof" }) do
        local yes = k == "chief" and c1 or k == "roof" and m1
        if not seen[k .. tostring(yes)] then
          seen[k .. tostring(yes)] = true
          V.hero = W.cityHex(cid); V.Transit.syncHere(); p.cash = 50000; rested(); V.EduLaw.legalCase = nil
          P.go({ k = k, back = "street" }); draw(); assert(P.ask(cid, P.deal), V.err); draw(); assert((k == "chief" and P.knownChief(cid) or k == "roof" and P.known(cid)) == yes); rested()
          local before, cash, need = D.raid({ cid = cid, level = 1 }, 1), p.cash, P.need(cid, P.deal)
          if yes then
            assert(P.offer(cid, P.deal, need - 5), V.err); assert(P.deal.say and p.cash == cash and not P.msg); draw()
            assert(P.offer(cid, P.deal, need), V.err); draw(); assert(p.cash == cash - need and P.msg); assert(k == "chief" and P.paid(cid) or k == "roof" and P.roofed(cid) == 180)
            assert(D.raid({ cid = cid, level = 1 }, 1) < before or before <= 1, "no use of the money"); P.msg = nil; V.screen = "bribe"; P.go({ k = k }); draw()
            p = save(); assert(k == "chief" and P.paid(cid) or k == "roof" and P.roofed(cid))
            if k == "chief" then P.trail = {}; V.year = V.year + 4; App.mods.power.week_end(p, {}); assert(not P.paid(cid), "the same chief for ever"); V.year = V.year - 4
              V.Street.get().cop[cid] = P.chiefEra(cid); for _ = 1, 400 do P.trail[1] = P.trail[1] or { c = cid, s = 50, r = 45, w = 12, h = 1 }; App.mods.power.week_end(p, {}); if V.EduLaw.legalCase then break end end; assert(V.EduLaw.legalCase and not P.paid(cid)); V.EduLaw.legalCase = nil
            else V.elapsed = V.elapsed + 181; assert(not P.roofed(cid)) end
          else assert(P.offer(cid, P.deal, 500), V.err); draw(); assert(p.cash == cash and P.msg); P.msg = nil; assert(not P.offer(cid, { k = k }, 500)) end
          -- too little, again and again, ends the talk
          if yes then rested(); P.trail = {}; local q = { k = k }; P.ch[cid], P.no[cid] = nil, nil; for _ = 1, 4 do if P.msg then break end; P.offer(cid, q, 5) end; assert(P.msg); P.msg = nil; assert(not P.offer(cid, q, 9999)) end
        end
      end
    end end
  end
  print(("    of %d towns the chief takes in %d%%, the mayor in %d%%; chiefs who want a great deal %d%%"):format(all, 100 * took // all, 100 * mt // all, 100 * big1 // all))
  for _, k in ipairs({ "chieftrue", "chieffalse", "rooftrue", "rooffalse" }) do assert(seen[k], k) end
end
print("[3] envelopes OK")

-- 4. raids really come more often where the rich live
do
  local p = life(91, 1955, 3); local cid = town(p); local n = D.count(cid); local res = {}
  local hi, lo = 1, 1; for d = 1, n do if D.info(cid, d).wealth > D.info(cid, hi).wealth then hi = d end; if D.info(cid, d).wealth < D.info(cid, lo).wealth then lo = d end end
  for _, d in ipairs({ hi, lo }) do
    local raids, earned = 0, 0
    Biz.firms = {}; Town.own[cid] = {}; Town.touch(); p.cash = 9000; assert(D.open(cid, 7, d), V.err); local f = Biz.firms[1]
    for w = 1, 400 do f.cash, f.stock, f.cond, f.conserved, f.level = 500, 60, 9, false, 1; V.elapsed = V.elapsed + 7; V.EduLaw.legalCase = nil
      Biz.stepFirmWeek(f, nil, {}); if f.conserved then raids = raids + 1 else earned = earned + f.lastSales end end
    res[#res + 1] = { raids, earned / (400 - raids) }
  end
  print(("    400 weeks: rich %d raids, $%.0f a week; poor %d raids, $%.0f a week"):format(res[1][1], res[1][2], res[2][1], res[2][2]))
  assert(res[1][1] > res[2][1] * 1.5 and res[1][2] > res[2][2])
end
print("[4] raids OK")
