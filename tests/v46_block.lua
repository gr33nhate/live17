-- A building of one's own: the price, the floors put up by contractors, tenants, rent, wear, the sale.
-- Run: lua5.4 tests/v46_block.lua
_G.__TEST = true
local W8 = dofile('tools/font_widths.lua')
local function font(n, b) return { measure = function(_, s) local w = 0; for _, c in utf8.codes(tostring(s)) do w = w + (W8[b][c] or 600) end; return math.ceil(w * n / 1000) end } end
local texts, disk = {}, {}
local G = setmetatable({}, { __index = function(_, k) return function(_, x, y, s) if k == 'text' then s = tostring(s); texts[#texts + 1] = s; assert(not s:find('nil', 1, true) and not s:find('[{}]'), s) end end end })
ctx = { storage = { read = function(_, k) return disk[k] end, write = function(_, k, v) disk[k] = v; return true end, remove = function(_, k) disk[k] = nil; return true end },
  fonts = { size = function(_, n) return font(n, 1) end, bold = function(_, n) return font(n, 2) end, small = font(20, 1) }, device = { battery = function() return { percent = 90 } end }, invalidate = function() end }
dofile(os.getenv('LIFE17_BUNDLE') or 'build/index-full.lua'); on_load(ctx)
local V = App.V; local W, Town, Works, Block = V.World, V.Town, V.Works, V.Block
local n = 0
local function ok(x, m) n = n + 1; assert(x, m) end
local function draw() texts = {}; on_draw(ctx, G); return table.concat(texts, '\n') end
local function press(s) draw(); for h = 1, V.hitCount do local b = V.hits[h]; if tostring(b[6]):find(s, 1, true) then b[5](); return true end end; error(V.screen .. ': no button ' .. s .. '\n' .. draw()) end
local p
local function week() p.alive = true; p.health, p.satiety = 100, 90; V.elapsed = V.elapsed + 7; App.emit('week_end', p, V.Week.newLedger(p)) end
local function life(seed, year)
  V.draft = tostring(seed); V.pending, V.nn, V.nd, V.start, V.originPick = 2, 2, 7, year, 1
  V.Hero.reroll(); App.mods.ui_shell.createLife(); V.Story.s, V.Story.pending, V.noEvents, V.Scene.q = nil, false, true, {}
  p = V.person; p.cash = 1e7
  for c, t in ipairs(W.Cities()) do if not t.ghost and t.class >= 3 then
    for i = 1, 36 do if Town.plan(c)[i].t == 'free' then V.hero = W.cityHex(c); V.sel, V.center = V.hero, V.hero; return c, i end end
  end end
end
local function built(cid, i, key)
  ok(Town.buyLand(cid, i)); local c0 = p.cash
  ok(Town.build(cid, i, key, Works.offers(Works.plan(cid, i, 'build', key, 'me'))[3]), V.err)
  for _ = 1, 250 do if not Town.own[cid][i].w then break end; local a = p.cash; local s = 0
    week() end
  return Town.own[cid][i]
end
local sum = {}
for seed = 1, 12 do
  local cid, i = life(seed, 1930 + seed * 4)
  if cid then
    for _, key in ipairs({ 'g:office', 'rent', 'g:shop', 'g:hotel' }) do
      local at; for j = 1, Town.plan(cid).n do if Town.plan(cid)[j].t == 'free' then at = j; break end end
      if at then
        local o = built(cid, at, key)
        ok(not o.w and o.g, key .. ' is not finished')
        ok(o.oc <= 40, 'a new building is full at once')
        local worth = V.Items.homePrice(W.Cities()[cid])
        ok(o.c >= worth * 7, key .. ' costs only ' .. o.c .. ' with homes at ' .. worth)
        -- the sale right away gives back most of the money, never a tenth of it
        local v = Block.value(cid, at); ok(v >= o.c * 0.6 and v <= o.c * 1.1, key .. ' ' .. o.c .. ' sells for ' .. v)
        local got = 0
        if Block.needsMan(o) then Block.hire(cid, at, 2) end; for _ = 1, 260 do got = got + Block.income(cid, o); if (o.q or 8) < 7 then got = got - Block.fixCost(cid, o); Block.fix(cid, at) end; week() end
        local y = got / 5 / o.c * 100; local s = sum[key] or { 0, 0, 999, 0 }; sum[key] = { s[1] + y, s[2] + 1, math.min(s[3], y), math.max(s[4], y) }
        if os.getenv("Y") then print(key, o.c, W.Cities()[cid].class, math.floor(y*10)/10, o.oc, V.Items.homePrice(W.Cities()[cid])) else ok(y > 2 and y < 22, key .. ' brings ' .. y .. '% a year') end
        V.screen = 'town'; Town.show(cid, at); draw()
        Block.open(cid, at); draw(); press(V.ru and 'Доход и жильцы' or 'Income'); draw(); ok(V.screen == 'lets')
        -- rent up: fewer tenants; walls gone: fewer still
        local u = math.abs(o.g[2][1]); o.pr = nil; local w0 = Block.fill(cid, o, u); press('цена обычная'); o.pr = { [u] = 1 }; ok(Block.fill(cid, o, u) < w0); o.pr = nil
        Block.hire(cid, at, nil); if Block.needsMan(o) then ok(Block.fill(cid, o, u) < w0, 'nobody is needed') end; press('управляющ'); draw(); press('Нанять'); ok(o.mg and o.mg.t == 1 and V.screen == 'lets'); Block.hire(cid, at, 3); for _ = 1, 8 do week() end; ok(o.pr, 'the director sets no prices'); o.pr = nil; w0 = Block.fill(cid, o, u); draw()
        o.q = 3; ok(Block.fill(cid, o, u) < w0, 'a wreck is as good as new'); draw(); local v1 = Block.value(cid, at); press('ремонт'); ok(o.q == 10 and Block.value(cid, at) > v1)
        -- one more floor: contractors, weeks and money
        if #o.g < Block.maxFloors(cid) then
          local f, cash, c = #o.g, p.cash, o.c
          Block.open(cid, at); press('Этаж · около'); ok(V.screen == 'tender' and #o.g == f, 'the floor is there at once'); draw()
          ok(not Works.start(Works.plan(cid, at, 'floor', nil, 'me'), { crew = 1 }))
          ok(Works.start(Works.plan(cid, at, 'floor', nil, 'me'), Works.offers(Works.plan(cid, at, 'floor', nil, 'me'))[3]), V.err)
          ok(o.add and #o.g == f and p.cash < cash); ok(not Block.addFloor(cid, at)); V.err = nil; ok(not Town.sellLot(cid, at), 'sold with builders on the roof')
          V.screen = 'block'; draw(); Town.show(cid, at); draw()
          V.screen = 'place'; ok(V.Store.saveSlot(2, true)); ok(V.Store.loadSlot(2)); p = V.person; o = Town.own[cid][at]; ok(o.add and o.add.w, 'the floor is lost in the save')
          local weeks = 0
          if seed % 3 == 0 then o.add.ct.s, o.add.ct.g = 100, nil; week(); ok(o.add.st and not o.add.ct); Block.open(cid, at); press('найти людей'); ok(Works.start(Works.plan(cid, at, 'floor', nil, 'me'), Works.offers(Works.plan(cid, at, 'floor', nil, 'me'))[3])) end
          for _ = 1, 120 do if not o.add then break end; weeks = weeks + 1; week() end
          ok(#o.g == f + 1 and weeks >= 4, 'floors ' .. #o.g .. ' weeks ' .. weeks); ok(o.c > c + V.Items.homePrice(W.Cities()[cid]) * 2, 'a floor for nothing')
        end
        Block.open(cid, at); V.screen = 'lets'; press('Продать'); ok(V.screen == 'confirm' or V.modal ~= nil or V.dialogAnswer, V.screen); draw(); local c1 = p.cash; V.dialogAnswer(true); ok(p.cash > c1 + o.c * 0.55, 'sold for ' .. p.cash - c1)
      end
    end
    -- a building from an older save: no tenants, no condition, the sum lost
    local at = Town.site(cid); Town.own[cid][at] = { k = 'block', g = { { 5, 5, 5 }, { 5, 5, 5 }, { 5, 5, 5 } }, c = 300 }; Town.touch()
    ok(Block.value(cid, at) > V.Items.homePrice(W.Cities()[cid]), 'an old office sells for ' .. Block.value(cid, at)); Block.open(cid, at); draw(); V.screen = 'lets'; draw(); week()
  end
end
for k, s in pairs(sum) do print(string.format('%-9s %5.1f%% a year (%.1f to %.1f), %d buildings', k, s[1] / s[2], s[3], s[4], s[2])) end
print('v46 OK ' .. n)
