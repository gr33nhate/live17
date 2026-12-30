-- The screens. None of them decides what can be done: they ask the list of actions and the plots of the town.
local S = Sim
local L, K, W, Town, Hero, A, U, P = S.L, S.K, S.W, S.Town, S.Hero, S.A, S.U, S.People
local scr = U.screens

-- "40 min · $0.18", and the hour it starts when that is not now
local function terms(a, i, x, mins, cost)
  local out = {}
  mins = mins or a.mins
  cost = cost or A.costOf(a, Hero.town(), i or 0)
  if A.start(a) > S.st.min then out[#out + 1] = L('в ', 'at ') .. S.clock(A.start(a)) end
  if mins > 0 then out[#out + 1] = S.span(mins) end
  if cost > 0 then out[#out + 1] = S.money(cost) end
  return #out > 0 and table.concat(out, ' · ') or nil
end
-- A button that does an action. After it the screen stays, or the life ends, or `after` is called
local function button(a, i, x, label, sub, after)
  if type(a) == 'string' then a = A.by[a] end
  local no = A.can(a, i, x)
  local function run()
    local ok = A.run(a, i, x)
    if ok and S.Pulse then S.Pulse.recent(a.id) end
    if S.st.hero.dead then S.forget(); U.home('dead') elseif ok then
      if a.cat == 'sleep' or a.id == 'ward' or a.id == 'stay' then S.save(); U.home('hero') elseif after then after() end
    end
  end
  -- what cannot be taken back is asked once more, on the one page of "sure?"
  local go = a.sure and function() U.ask(S.T(a.name) .. '?', sub or terms(a, i, x) or '', L('Да', 'Yes'), run) end or run
  return { 'b', label or S.T(a.name), go, sub or terms(a, i, x), no }
end
U.action = button
-- putting money in the bank or taking it out: the sum is chosen on the one keypad page (U.sum)
function U.moneyRow(a, i)
  if type(a) == 'string' then a = A.by[a] end
  local h = S.st.hero
  local have = a.id == 'put' and h.cash or h.bank
  return { 'b', S.T(a.name), function()
    U.sum(S.T(a.name), (a.id == 'put' and L('На руках ', 'In hand ') or L('На счёте ', 'On deposit ')) .. S.money(have), have, S.T(a.name), function(n)
      local ok, no = A.run(a, i, n)
      return not ok and no or nil
    end)
  end, S.money(have), have <= 0 and (a.id == 'put' and L('Денег на руках нет.', 'You have no cash.') or L('На счёте пусто.', 'The account is empty.')) or A.can(a, i, 1) }
end
-- the same purchase on credit, right under it (84_money): a home on a mortgage, anything else on a business loan
local function onCredit(b, kind, cost, id, x, key)
  if not S.Money then return end
  -- would it go through with the bank's money in hand? Only then is the row shown
  local h = S.st.hero
  local n = cost - S.Money.own(kind, cost)
  h.cash = h.cash + n
  local no = A.can(A.by[id], nil, x)
  h.cash = h.cash - n
  if not no then b[#b + 1] = S.Money.creditRow(kind, cost, function() return A.run(A.by[id], nil, x) and true or false end, key) end
end
local function kindsWith(t, tag)
  local seen, out = {}, {}
  for _, i in ipairs(Town.find(t, tag)) do
    local kind = Town.kindOf(t.plots[i])
    if not seen[kind] then seen[kind] = true; out[#out + 1] = i end
  end
  return out
end

-- The picture of the start: an isometric tile of land with the old emblem on it (mountains with snow, a road that
-- winds between them, firs, the sun), all in filled shapes the reader draws in one command each (polygon, circle)
local function picture(g, ox, oy, s)
  local function P(list)
    local out = {}
    for k = 1, #list, 2 do out[k] = ox + list[k] * s // 100; out[k + 1] = oy + list[k + 1] * s // 100 end
    return out
  end
  local function poly(list, white) g:polygon(P(list), { fill = true, color = white and 0 or nil }) end
  local function disc(x, y, r, white) g:circle(ox + x * s // 100, oy + y * s // 100, r * s // 100, { fill = true, color = white and 0 or nil }) end
  disc(374, 72, 32)
  -- the tile: a black top, a light left side in layers, a black right side, a white seam between top and sides
  poly({ 240, 150, 440, 250, 240, 350, 40, 250 })
  g:polygon(P({ 40, 257, 240, 357, 240, 388, 40, 288 }), {})
  for k = 1, 2 do local d = k * 10; g:line(ox + 40 * s // 100, oy + (257 + d) * s // 100, ox + 240 * s // 100, oy + (357 + d) * s // 100) end
  poly({ 240, 357, 440, 257, 440, 288, 240, 388 })
  -- the mountains, back to front: a white seam round each, a black body, a snow cap with a jagged foot
  local function mount(px, py, l, lb, r, rb, snow)
    poly({ px, py - 7, r + 8, rb + 3, l - 8, lb + 3 }, true)
    poly({ px, py, r, rb, l, lb })
    local sy = py + snow
    local function on(x0, y0, t) return x0 + (px - x0) * (100 - t) // 100, y0 + (py - y0) * (100 - t) // 100 end
    local ax, ay = on(l, lb, snow * 100 // (lb - py))
    local bx, by = on(r, rb, snow * 100 // (rb - py))
    local w = bx - ax
    poly({ px, py + 6, bx - 5, by, ax + w * 78 // 100, sy + 9, ax + w * 60 // 100, sy - 4, ax + w * 42 // 100, sy + 12, ax + w * 24 // 100, sy - 2, ax + 5, ay }, true)
  end
  mount(210, 56, 96, 228, 326, 222, 56)
  mount(126, 128, 60, 254, 198, 244, 34)
  mount(320, 112, 246, 240, 412, 250, 40)
  -- the road: from the near corner of the tile it winds up between the mountains, narrowing as it goes
  local R = { 236, 346, 24, 140, 300, 18, 300, 268, 13, 236, 244, 9, 276, 226, 5 }
  for k = 1, #R - 5, 3 do
    local x0, y0, w0, x1, y1, w1 = R[k], R[k + 1], R[k + 2], R[k + 3], R[k + 4], R[k + 5]
    local dx, dy = x1 - x0, y1 - y0
    local n = math.max(1, math.floor(math.sqrt(dx * dx + dy * dy)))
    local px, py = -dy * 100 // n, dx * 100 // n
    poly({ x0 + px * w0 // 200, y0 + py * w0 // 200, x1 + px * w1 // 200, y1 + py * w1 // 200, x1 - px * w1 // 200, y1 - py * w1 // 200, x0 - px * w0 // 200, y0 - py * w0 // 200 }, true)
    disc(x1, y1, w1 // 2, true)
  end
  -- firs: three tiers on a trunk, with a white edge so that they stand off the black ground
  local function fir(cx, base, h)
    local function shape(e)
      local t = h // 3
      local pts = { cx, base - h - e }
      local side = {}
      for i = 1, 3 do
        local y = base - h + i * t - t // 5
        local half = h * (4 + i * 5) // 40
        side[#side + 1] = { half + e, y + e }
        if i < 3 then side[#side + 1] = { half * 5 // 10 + e, y - t // 6 + e } end
      end
      for _, q in ipairs(side) do pts[#pts + 1] = cx + q[1]; pts[#pts + 1] = q[2] end
      for i = #side, 1, -1 do pts[#pts + 1] = cx - side[i][1]; pts[#pts + 1] = side[i][2] end
      return pts
    end
    poly(shape(5), true)
    poly({ cx - 7, base - 8, cx + 7, base - 8, cx + 7, base + 12, cx - 7, base + 12 }, true)
    poly(shape(0))
    poly({ cx - 3, base - 8, cx + 3, base - 8, cx + 3, base + 8, cx - 3, base + 8 })
  end
  fir(118, 266, 78); fir(170, 298, 52); fir(362, 264, 70); fir(318, 302, 44)
end
-- The name: seventeen fates with a story each, and the plain life, the eighteenth beginning
local function tagline()
  local n = S.Story and S.Story.lived() or 0
  if n >= 17 then return L('Осталась одна обычная жизнь', 'One ordinary life is left') end
  if n > 0 then return S.F(L('Судеб прожито: {1} из 17', 'Fates lived: {1} of 17'), n) end
  return L('Семнадцать судеб и одна обычная жизнь', 'Seventeen fates and one ordinary life')
end
scr.start = function()
  local b = { { 'img', 424, function(g, x, y, w)
    picture(g, 240 - 240 * 98 // 100, y - 36, 98)
    U.mid(0, 480, y + 348, 'LIFE17', 44, true)
    U.mid(0, 480, y + 393, U.pick(464, 20, tagline()), 20)
    U.text(12, y - 2, S.ver, 14)
  end } }
  local w = S.saveTitle()
  if w then
    if w == '' then w = nil end
    b[#b + 1] = { 'b', w and L('Продолжить: ', 'Go on: ') .. w or L('Продолжить жизнь', 'Go on with the life'), function() if S.load() then U.home(S.st.hero.dead and 'dead' or 'hero') else S.note(S.noRoom or L('Сохранение не читается.', 'The save cannot be read.')) end end }
  end
  b[#b + 1] = { 'g', { L('Новая жизнь', 'A new life'), U.link('creator') }, { L('Случайная судьба', 'Random fate'), function()
    local C = S.Create
    S.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis() // 1) or 7)
    C.reroll(); C.code = ''; C.origin = 1 + S.Face.dice(#S.Story.ORIGINS) - 1
    U.go('origin')
  end } }
  return b
end
scr.gen = function(left)
  return { { 'h', L('Создаю мир', 'Making the world') }, { 't', S.F(L('Строю города. Осталось: {1}.', 'Building the towns. Left: {1}.'), left or '') } }
end

-- One kind of things to do: every action of it, at every kind of building that gives it; and where to go for
-- what the town has not got
scr.cat = function(cat)
  local t = Hero.town()
  local name
  for _, c in ipairs(A.CATS) do if c[1] == cat then name = S.T(c[2]) end end
  local b, none = { { 'h', name } }, {}
  for _, a in ipairs(A.list) do
    if a.cat == cat and A.shown(a) then
      if not a.tag then
        if a.id ~= 'letter' then b[#b + 1] = button(a) end
      elseif a.id == 'put' or a.id == 'take' then
        if Town.has(t, a.tag) then
          local h = S.st.hero
          b[#b + 1] = U.moneyRow(a, nil)
        else none[#none + 1] = a end
      elseif a.id == 'letter' then
        if not Town.has(t, a.tag) then none[#none + 1] = a end
      else
        local at = kindsWith(t, a.tag)
        for _, i in ipairs(at) do b[#b + 1] = button(a, i, nil, S.T(Town.at(t, i).name) .. ': ' .. S.T(a.name)) end
        if #at == 0 then none[#none + 1] = a end
      end
    end
  end
  if #none > 0 then
    b[#b + 1] = { 'gap', 8 }
    b[#b + 1] = { 't', L('Чего в этом городе нет:', 'What this town has not got:') }
    for _, a in ipairs(none) do
      local id, path = W.nearest(t.id, a.tag)
      b[#b + 1] = { 's', S.T(a.name) .. ' — ' .. (id and S.F(L('ближе всего {1}, дорога {2}', 'the nearest is {1}, {2} away'), Town.name(S.st.towns[id]), S.span(path.mins)) or L('нигде в этих краях', 'nowhere in these parts')) .. '.' }
    end
    b[#b + 1] = { 'b', L('Карта', 'The map'), function() U.home('map') end }
  end
  return b
end

scr.ask = function(a)
  if not a then return { { 'h', '' } } end
  return { { 'h', a[1] }, { 't', a[2] or '' }, { 'gap', 8 }, { 'b', a[3], function() U.back(); local s = a[4](a[5]); if type(s) == 'string' then S.note(s) end; if not a[6] then S.save() end end },
    { 'b', L('Нет', 'No'), function() U.back() end } }
end

scr.home = function()
  local st, h, t = S.st, S.st.hero, Hero.town()
  local b = { { 'h', L('Дом и ночлег', 'Home and bed') } }
  local home = h.home
  if home then
    local ht = st.towns[home.town]
    local k = Town.at(ht, home.plot)
    b[#b + 1] = { 't', S.T(k.name) .. ', ' .. Town.name(ht) .. '. ' .. (home.kin and S.People.withSister() and L('Вы живёте у сестры и за жильё не платите.', 'You live with your sister and pay no rent.') or home.kin and L('Вы живёте у родителей и за жильё не платите.', 'You live with your parents and pay no rent.')
      or home.own and L('Это ваш дом.', 'The house is yours.')
      or home.flat and S.F(L('Ваша квартира, комнат: {1}. На содержание дома {2} в неделю.', 'Your flat, {1} rooms. {2} a week for the upkeep of the house.'), home.flat, S.money(A.flatFee(ht, home.plot, home.flat))) or S.F(L('Плата {1} по понедельникам.', '{1} is due every Monday.'), S.money(Town.rentAt(ht,home.plot)))) }
  else b[#b + 1] = { 't', L('Жилья у вас нет.', 'You have no home.') } end
  S.Archive.rows(b)
  S.Bio.rows(b,h)
  -- straight to one's own: the house one lives in, and everything one owns
  if home and home.own then b[#b + 1] = { 'b', L('Мой дом: комнаты и жильцы', 'My house: rooms and tenants'), function() if S.House and S.st.hero.town == home.town then S.House.ensure(st.towns[home.town], home.plot) end; U.go('house', { t = home.town, i = home.plot, own = true }) end } end
  if scr.estates then b[#b + 1] = { 'b', L('Вся моя собственность', 'Everything I own'), U.link('estates') } end
  b[#b + 1] = { 's', L('Ночь заканчивает день. Перед сном вы ужинаете из запаса, если он есть.', 'The night ends the day. You sup from your store before bed, if there is any.') }
  if home and home.town == t.id then b[#b + 1] = button('sleep_home') end
  if Town.has(t, 'bed') then b[#b + 1] = button('sleep_inn', nil, nil, nil, S.T(Town.at(t, Town.find(t, 'bed')[1]).name))
  else b[#b + 1] = { 's', L('Комнат на ночь здесь не сдают: ни [1950:постоялого двора|гостиницы], ни [1950:трактир|бар]а.', 'Nobody lets a room for the night here: no inn, no [1950:tavern|bar].') } end
  for _, p in ipairs(h.pp) do if not A.can(A.by.stay, nil, p) then b[#b + 1] = button('stay', nil, p, S.F(L('Переночевать: {1}', 'Stay the night with {1}'), P.name(p))) end end
  b[#b + 1] = button('sleep_out')
  b[#b + 1] = { 'gap', 8 }
  for i = 1, #t.plots do
    local k, p = Town.at(t, i)
    if k and k.cap > 0 and Town.ownerOf(p) == 2 and Town.isOpen(t, i) and not (home and home.town == t.id and home.plot == i) then
      b[#b + 1] = button('move_in', nil, i, S.F(L('Въехать в свой дом: {1}', 'Move into your house: {1}'), S.lower(S.T(k.name))))
    end
  end
  -- rooms to let: the cheapest house of every kind that has room
  local best=Town.rooms(t,h.home)
  local any
  for kind = 1, 5 do
    local i = best[K.list[kind].id]
    if i then
      if not any then b[#b + 1] = { 't', L('Сдаётся жильё:', 'Rooms to let:') }; any = true end
      b[#b + 1] = button('rent', nil, i, S.T(Town.at(t,i).name), S.money(Town.rentAt(t,i)) .. L(' в нед.', ' a week'))
    end
  end
  -- flats for sale: in every house of many families that has room, by the number of rooms
  for kind = 1, 5 do
    local i = best[K.list[kind].id]
    if i and K.list[kind].cap > 8 then
      if any ~= 2 then b[#b + 1] = { 't', L('Продаются квартиры:', 'Flats for sale:') }; any = 2 end
      local row = { 'g' }
      for n = 2, 4 do row[#row + 1] = { S.F(L('{1}-комн. {2}', '{1} rooms {2}'), n, S.money(A.flatPrice(t, i, n))), function() U.go('flat', { t = t.id, i = i, n = n }) end } end
      b[#b + 1] = { 's', S.T(Town.at(t,i).name) }
      b[#b + 1] = row
    end
  end
  if home and home.flat and home.town == t.id then
    b[#b + 1] = { 'b', L('Продать квартиру', 'Sell the flat'), function() U.ask(L('Продать квартиру?', 'Sell the flat?'), S.money(A.flatPrice(t, home.plot, home.flat) * 4 // 5), L('Продать', 'Sell'), function() return S.F(L('Квартира продана: {1}.', 'The flat is sold: {1}.'), S.money(A.sellFlat(h))) end) end, S.money(A.flatPrice(t, home.plot, home.flat) * 4 // 5) }
  end
  if not any then b[#b + 1] = { 't', L('На этой неделе жильё в городе никто не сдаёт. Спросите через неделю.', 'Nobody in the town has a room to let this week. Ask again in a week.') } end
  if home and (home.rent or home.kin) then b[#b + 1] = button('leave_home', nil, nil, home.town ~= t.id and S.F(L('Отказаться от жилья: {1}', 'Give up the room in {1}'), Town.name(st.towns[home.town])) or nil) end
  if home and home.town == t.id and home.own then b[#b + 1] = button('sell_home', nil, nil, nil, S.money(S.px(K.cost((Town.at(t, home.plot)))) * 4 // 5)) end
  do
    b[#b + 1] = { 'gap', 8 }
    b[#b + 1] = { 't', (A.ownHome(t) or home and home.own) and L('Ещё один дом: жить или сдавать', 'One more house: to live in or to let') or L('Свой дом:', 'A house of your own:') }
    -- the plan, the walls, the crew or one's own hands, and the money: the building pages (99_build)
    local k = K.list[K.by.hut]
    b[#b + 1] = { 'b', L('Построить дом', 'Build a house'), function() U.go('project', { t = t.id, home = true, who = 'hero' }) end,
      L('от ', 'from ') .. S.money(Town.cost(t, k) * 45 // 100 + Town.land(t)), Town.scan(t).free == 0 and L('В городе нет свободной земли.', 'There is no free land in the town.') or nil }
  end
  return b
end



-- ---------------------------------------------------------------- the five places of the dock
local M, Art = S.Map, S.TownArt
local LAND = { s = {'Море','Sea'}, l = {'Озеро','Lake'}, p = {'Луга','Meadows'}, a = {'Поля','Fields'}, f = {'Лес','Forest'}, h = {'Холмы','Hills'}, H = {'Лесистые холмы','Wooded hills'}, m = {'Горы','Mountains'} }
local function card(g, y, h) U.round(8, y, 464, h, 10, 2) end
local function push(g, x, y, w, h, label, fn, heavy) U.btn(x, y, w, h, label, fn, heavy) end
-- the road just travelled is marked on the map, and the map looks at where the hero is now

-- The map: the land round the hero, a card about the chosen hex, the way there
-- What the map shows
scr.layers = function()
  local names = { L('Названия городов', 'Town names'), L('Дороги', 'Roads'), L('Железные дороги', 'Railways'), L('Рельеф и лес', 'Hills and forest') }
  local b = { { 'h', L('Что показывать на карте', 'What the map shows') } }
  b[#b+1] = {'b', L('Сравнить города','Compare towns'), U.link('compare')}
  for k = 1, 4 do b[#b + 1] = { 'b', (M.on[k] and '[x]  ' or '[  ]  ') .. names[k], function() M.toggle(k) end } end
  if ctx and ctx.layers then
    b[#b + 1] = { 'b', (M.plain and '[x]  ' or '[  ]  ') .. L('Рисовать по-старому', 'Draw the old way'), function() M.toggle(5) end }
    b[#b + 1] = { 's', L('Медленнее. Включите, если карта пустая.', 'Slower. Turn it on if the map is blank.') }
  end
  return b
end
-- World hexes, plan tabs and buildings share the order of t.cells.
function U.mapAt(t,plot)
  M.sel=t.cells[plot and Town.wardOf(plot) or 1]
  M.center,M.big=M.sel,false
  U.home('map')
end
-- My places: home, work and what the hero owns; a tap shows the place on the map
scr.spots = function()
  local st, h = S.st, S.st.hero
  local b = { { 'h', L('Мои места', 'My places') } }
  local function row(t,text,plot)
    b[#b+1]={'b',text,function() U.mapAt(t,plot) end}
  end
  b[#b+1] = {'b', L('Сравнить города','Compare towns'), U.link('compare')}
  row(Hero.town(), L('Вы здесь: ', 'You are here: ') .. Town.name(Hero.town()))
  if h.home then local t = st.towns[h.home.town]; row(t, L('Дом: ', 'Home: ') .. Town.name(t) .. ', ' .. S.T((Town.at(t, h.home.plot)).name),h.home.plot) end
  if h.job then local t = st.towns[h.job.town]; row(t, L('Работа: ', 'Work: ') .. Town.name(t) .. ', ' .. S.T((Town.at(t, h.job.plot)).name),h.job.plot) end
  -- what the hero owns is one list (75_house, 'estates'); each row there has its own way to the map
  if scr.estates then b[#b + 1] = { 'b', L('Моя собственность', 'What I own'), U.link('estates') } end
  return b
end
scr.map = function()
  local st, h = S.st, S.st.hero
  local here = Hero.town()
  M.pin = here.cells[1]
  M.center = M.center or M.pin
  -- The card under the map goes to the reader before the land: when the reader's frame is full, it is the land
  -- that is cut short, not the card and its button
  local cardPart
  local function picture(g)
    cardPart(g)
    M.draw(g)
    U.hit(0, 82, 480, 494, function(x, y)
      local i = M.hexAt(x, y)
      if not i then return end
      M.sel = i
      if M.big then M.big = false; M.center = i end
    end)
    -- the buttons at the side, as they always were: my places, layers, closer, farther, to me
    local side = {
      { function(x, y) M.pic(g, 'flag', x, y) end, U.link('spots') },
      { function(x, y) M.pic(g, 'layers', x, y) end, U.link('layers') },
      { function(x, y) g:rect(x - 10, y - 1, 21, 3, { fill = true }); g:rect(x - 1, y - 10, 3, 21, { fill = true }) end, function()
          -- one step closer each time: the whole world, the map, the town itself
          if M.big then M.big = false; M.center = M.sel or M.pin; return end
          local id = W.owner(M.sel or M.pin)
          if id == here.id then U.openWard(Town.wardAt(here,M.sel or M.pin))
          elseif id then S.note(L('Ближе видно только город, в котором вы находитесь. До этого сначала надо доехать.', 'Only the town you are in can be seen closer. You have to get to this one first.'))
          else S.note(L('Ближе видно только города и деревни: сначала нажмите на один из них.', 'Only towns can be seen closer: tap one of them first.')) end
        end },
      { function(x, y) g:rect(x - 10, y - 1, 21, 3, { fill = true }) end, function() M.big = true end },
      { function(x, y) M.pic(g, 'aim', x, y) end, function() M.big = false; M.center = M.pin; M.sel = nil end } }
    for k, b in ipairs(side) do
      local by = 327 + 49 * (k - 1)
      U.paper(422, by, 52, 45); U.round(422, by, 51, 44)
      b[1](448, by + 22)
      U.hit(422, by, 51, 44, b[2])
    end
    U.paper(420,277,56,47)
    U.round(422,278,51,44)
    for i=1,3 do U.fill(427+i*9, 313-i*8, 6, i*8) end
    U.hit(420,277,56,47,U.link('compare'))
  end
  -- the card of the chosen hex
  function cardPart(g)
    local sel = M.sel or M.pin
    local id = W.owner(sel)
    U.paper(0, 577, 480, 128)
    card(g, 582, 118)
    if S.said then
      local lines = U.wrap(S.said, 17, 440)
      for k = 1, math.min(#lines, 5) do U.text(20, 588 + (k - 1) * U.step(21, math.min(#lines, 5), 110), lines[k], 17) end
      U.hit(8, 582, 464, 118, function() end)
      return
    end
    if id then
      local t = st.towns[id]
      local pop = Town.pop(t)
      M.pic(g, pop < 200 and 'hut' or 'place', 42, 640)
      g:rect(76, 592, 1, 98, { fill = true })
      U.bold(88, 590, U.clip(Town.name(t), 22, 222), 22)
      U.text(88, 620, U.pick(222, 17, S.F(L('{1}, жителей {2}', '{1}, {2} people'), Town.class(t), pop), Town.class(t) .. ' · ' .. pop), 17)
      if id == here.id then
        local d=Town.wardAt(t,sel)
        U.text(88,644,L('Вы здесь','You are here'),17)
        U.text(88,666,S.Civic.ward(t,d),16)
        push(g,316,596,146,90,L('В город','Into town'),function() U.openWard(d) end,true)
      else
        local mins = W.reach(here.id)[id]
        U.text(88, 644, U.clip(mins and S.F(L('Дорога: {1}', 'The way: {1}'), S.span(mins)) or L('Дороги нет', 'No road'), 17, 222), 17)
        local label=S.Civic.ward(t,Town.wardAt(t,sel))
        U.text(88,666,U.pick(222,16,label..(Town.rail(t) and L(' · ж/д',' · rail') or ''),label),16)
        push(g, 316, 596, 146, 90, L('В путь', 'Set out'), function() U.go('trip', id) end, true)
      end
    else
      local c = W.raw(sel)
      M.pic(g, (c == 's' or c == 'l') and 'sea' or c == 'm' and 'peak' or 'pine', 42, 640)
      g:rect(76, 592, 1, 98, { fill = true })
      local V = S.Wild
      local spot = V.found(sel)
      U.bold(88, 590, U.clip(spot and V.spotName(spot) or S.T(LAND[c]), 22, c ~= 's' and c ~= 'l' and 220 or 370), 22)
      if c ~= 's' and c ~= 'l' then
        U.text(88, 620, U.pick(222, 16, L('Здесь никто не живёт.', 'Nobody lives here.'), L('Никто не живёт', 'Nobody here')), 16)
        U.text(88, 644, S.F(L('По прямой {1} км', '{1} km as the crow flies'), V.far(sel) * W.KM), 16)
        push(g, 316, 596, 146, 90, L('В поход', 'Set off'), function() V.start(sel) end, true)
        return
      end
      U.text(88, 620, L('Здесь никто не живёт.', 'Nobody lives here.'), 17)
      U.text(88, 644, U.pick(384, 16, L('Нажмите на город, чтобы узнать дорогу.', 'Tap a town to learn the way.'), L('Нажмите на город.', 'Tap a town.')), 16)
    end
  end
  return { { 'img', 0, picture } }
end

-- The way to a town: every road out of here that leads there, by every way of going

-- The town from above. A tap on a building tells what it is; the door leads to what can be done there
local sel,ward,placeId
local function resetPlace() sel,ward,placeId=nil,1,nil end
S.on('begin',resetPlace)
S.on('load',resetPlace)
local function syncPlace(t)
  if placeId~=t.id or not t.cells[ward] then sel,ward,placeId=nil,1,t.id end
end
function U.openWard(d,plot)
  local t=Hero.town()
  if not t.cells[d] then return end
  sel,ward,placeId=plot,d,t.id
  U.home('place')
end
local NAMED = { townhall = 1, station = 1, hospital = 1, market = 1, church = 1 }
local COND = { [0] = {'руины','ruins'}, {'всё убито','wrecked'}, {'ветхое','very poor'}, {'ветхое','very poor'}, {'запущено','run down'}, {'запущено','run down'},
  {'сносное','fair'}, {'сносное','fair'}, {'хорошее','good'}, {'хорошее','good'}, {'как новое','as new'} }
local function condLine(p) local c = Town.condOf(p); return S.F(L('Состояние {1}/10, {2}.', 'Condition {1}/10, {2}.'), c, S.T(COND[c])) end
-- What a ruin was: who built it and when, what befell it, what is left. Told the same way every time from the town
-- and the plot, so nothing is kept in the save. {1} the year it was built, {2} {3} the builder, {4} what it was, {5} the
-- year it fell
local RUIN = S.data({
  home = {
    {'Этот дом в {1} году поставила семья {3}. Строили всей роднёй, по воскресеньям.', 'The {3} family put up this house in {1}. All the relations built it, on Sundays.'},
    {'Дом построил {2} {3} в {1} году для большой семьи: восемь детей и тёща.', '{2} {3} built this house in {1} for a big family: eight children and a mother-in-law.'},
    {'В {1} году {2} {3} привёз сюда молодую жену и поставил дом с резными наличниками. Наличники пережили всех.', 'In {1} {2} {3} brought a young wife here and built a house with carved window frames. The frames outlived everyone.'} },
  prod = {
    {'В {1} году {2} {3} завёл здесь своё дело: {4}. При нём кормилась вся улица.', 'In {1} {2} {3} started his own business here, the {4}. The whole street lived off it.'},
    {'{2} {3} открыл здесь своё дело в {1} году: {4}. Первый год работал сам, второй нанял двоих, третий купил шляпу.', '{2} {3} opened his business here in {1}, the {4}. The first year he worked alone, the second he hired two, the third he bought a hat.'} },
  trade = {
    {'В {1} году {2} {3} открыл здесь своё заведение: {4}. Вывеску писал сам, с ошибкой.', 'In {1} {2} {3} opened his own place here, the {4}. He painted the sign himself, with a spelling mistake.'},
    {'С {1} года здесь торговал {2} {3}: {4}, лучшее на этой улице, по его словам.', 'From {1} {2} {3} traded here: the {4}, the best on the street, in his own words.'} },
  other = {
    {'Здание поставил город в {1} году: {4}. На открытии играл оркестр, а речь мэра забыли к вечеру.', 'The town put this building up in {1}, the {4}. A band played at the opening; the mayor\'s speech was forgotten by evening.'},
    {'Деньги дал купец {2} {3}, и в {1} году здесь построили здание для всех: {4}.', 'The merchant {2} {3} gave the money, and in {1} a building for everyone went up here, the {4}.'} },
  fall = {
    {'В {5} году ночью загорелась крыша. Пожарная бочка была пуста: её взяли на свадьбу.', 'In {5} the roof caught fire one night. The fire barrel was empty: it had been borrowed for a wedding.'},
    {'{2} {3} умер в {5} году. Три наследника судились одиннадцать лет, пока крыша не решила за них.', '{2} {3} died in {5}. Three heirs went to law for eleven years, until the roof settled it for them.'},
    {'В {5} году хозяева уехали в столицу за лучшей жизнью. Ключ оставили соседу, сосед ключ потерял.', 'In {5} the owners left for the capital and a better life. They left the key with a neighbour, and the neighbour lost it.'},
    {'В {5} году {3} продали что смогли и уехали за границу. Письмо пришло одно, без обратного адреса.', 'In {5} the {3}s sold what they could and went abroad. One letter came, with no return address.'},
    {'Снежной зимой {5} года рухнула крыша. Чинить было не на что, а потом и некому.', 'In the snowy winter of {5} the roof fell in. There was no money to mend it, and later nobody to.'},
    {'Летом {5} года в трубу ударила молния. Говорят, дважды.', 'In the summer of {5} lightning struck the chimney. Twice, they say.'},
    {'Холерный {5} год унёс хозяев, а с ними и охоту здесь жить.', 'The cholera year of {5} took the owners, and with them anyone\'s wish to live here.'},
    {'Весной {5} года пришла большая вода. Вода ушла, а стены так и не просохли.', 'In the spring of {5} the great water came. The water went, and the walls never dried.'},
    {'В {5} году его подожгли. Кто, так и не нашли, хотя весь город знает.', 'In {5} somebody set it alight. Who was never found, though the whole town knows.'},
    {'В {5} году город забрал здание за долги, а потом забыл, что забрал.', 'In {5} the town took the building for debts, and then forgot it had.'} },
  biz = {
    {'В {5} году всё прогорело. Банк забрал всё, что можно унести, а стены оставил: их не унесёшь.', 'In {5} it all went bust. The bank took everything that could be carried and left the walls: those cannot.'},
    {'В {5} году {2} {3} проиграл всё в карты. Выигравший приехал посмотреть, плюнул и уехал.', 'In {5} {2} {3} lost it all at cards. The winner came to have a look, spat and left.'} },
  left = {
    {'Теперь сквозь пол растёт берёза, ей уже лет двадцать.', 'Now a birch grows through the floor; it is twenty years old already.'},
    {'Над входом ещё держится кусок вывески: «…{3} и сыновья».', 'Over the door a piece of the sign still holds: "...{3} and Sons".'},
    {'Мальчишки ищут в подвале клад. Пока нашли кошку.', 'Boys look for treasure in the cellar. So far they have found a cat.'},
    {'Соседи потихоньку разбирают кирпич на свои печи.', 'The neighbours quietly take the bricks for their own stoves.'},
    {'Говорят, по ночам здесь кто-то зажигает свечу.', 'They say somebody lights a candle here at night.'},
    {'Летом тут пасётся коза. Хозяина у неё тоже нет.', 'In summer a goat grazes here. It has no owner either.'},
    {'Крапива по пояс, а на крыльце всё ещё стоят чьи-то калоши.', 'Nettles to the waist, and somebody\'s galoshes still stand on the porch.'},
    {'Старики помнят, как здесь было шумно по субботам.', 'The old people remember how loud it was here on Saturdays.'},
    {'На уцелевшей стене углём: «{2} + Глафира». Кто такая Глафира, город спорит до сих пор.', 'On the wall that still stands, in charcoal: "{2} + Glafira". Who Glafira was, the town still argues.'},
    {'Голуби считают это место своим и правы.', 'The pigeons think the place is theirs, and they are right.'} } })
local function ruinTale(t, i, k)
  local h = S.hash(t.id, i, 77, S.st.seed or 0)
  local y0 = S.st.y0
  local built = y0 - 15 - h % 50
  local fell = built + 4 + h // 7 % math.max(1, y0 - built - 5)
  local who = { n = 1 + h // 13 % 12, s = 1 + h // 31 % 16 }
  local n, f = P.pairs(who)
  local args = { built, S.T(n), S.T(f), S.lower(S.T(k.name)), fell }
  local function one(key, salt) local list = RUIN:get(key); return S.F(S.T(list[1 + h // salt % #list]), table.unpack(args)) end
  local cat = (k.cat == 'home' or k.cat == 'prod' or k.cat == 'trade') and k.cat or 'other'
  local s = one(cat, 3) .. ' ' .. one((cat == 'prod' or cat == 'trade') and h % 3 == 0 and 'biz' or 'fall', 5)
  local a = S.Civic and S.Civic.ruin and S.Civic.ruin(t)
  if a and h % 2 == 0 then s = one(cat, 3) .. ' ' .. S.F(L('Здание не пережило беды: {1}.', 'The building did not survive the disaster: {1}.'), a) end
  return s .. ' ' .. one('left', 11)
end
local function plotLine(t, i)
  local h = S.st.hero
  local k, p = Town.at(t, i)
  if not k and p ~= 0 then return L('Ваш участок', 'Your plot'), L('Пустая земля, ваша. На ней можно строить, землю платить не надо.', 'Empty land of yours. Build on it with no land to pay for.') end
  if not k then return L('Пустой участок', 'An empty plot'), S.F(L('Земля свободна. Участок стоит {1}.', 'The land is free. The plot costs {1}.'), S.money(Town.land(t))) end
  local stage, cond = Town.stageOf(p), Town.condOf(p)
  if cond == 0 then return L('Руины: ', 'Ruins: ') .. S.lower(S.T(k.name)), L('Стены без крыши. Их можно только снести и построить на этом месте новое.', 'Walls without a roof. They can only be pulled down to build anew.') end
  local s
  if stage == 1 and S.Hall and S.Hall.selfSite(t, i) then s = L('Строится вашими руками.', 'Being built with your own hands.')
  elseif stage == 1 then s = S.F(L('Строится, осталось недель: {1}.', 'Being built, weeks left: {1}.'), Town.numOf(p))
  elseif stage == 2 then s = L('Заброшено, двери заколочены. ', 'Abandoned, the doors are boarded up. ') .. condLine(p)
  elseif k.cap > 0 then s = S.F(L('Живут {1} из {2}. ', '{1} of {2} live here. '), Town.numOf(p), k.cap) .. condLine(p)
  else s = S.F(L('Работают {1} из {2}. ', '{1} of {2} work here. '), Town.staff(t, i), k.jobs) .. condLine(p) end
  local own = Town.ownerOf(p)
  if own == 2 then s = s .. L(' Ваша собственность.', ' It is yours.') elseif own == 1 then s = s .. L(' Принадлежит городу.', ' It belongs to the town.') end
  if h.home and h.home.town == t.id and h.home.plot == i then s = s .. L(' Вы здесь живёте.', ' You live here.') end
  if h.job and h.job.town == t.id and h.job.plot == i then s = s .. L(' Ваша работа.', ' Your work.') end
  return S.T(k.name), s
end
scr.place = function()
  local st, h, t = S.st, S.st.hero, Hero.town()
  local nd = #t.cells
  syncPlace(t)
  if sel and Town.wardOf(sel)~=ward then sel=nil end
  local function picture(g)
    -- the districts and the list
    local n,x=nd+1,8
    local names,whole,wide={},0,false
    for d=1,n do
      names[d]=d<=nd and S.Civic.ward(t,d) or L('Списком','As a list')
      local w=U.width(names[d],16)
      whole=whole+w
      if w>(nd==4 and (d==1 and 68 or d==n and 78 or 98) or (464-(n-1)*6)//n)-6 then wide=true end
    end
    for d=1,n do
      local bw=(464-(n-1)*6)//n
      -- Leave room for long district names on the five-button strip.
      if nd==4 then bw=d==1 and 68 or d==n and 78 or 98 end
      local label=names[d]
      -- large letters: every button gets its share of the row
      if wide then bw=U.width(label,16)+(464-(n-1)*6-whole)//n end
      U.btn(x,88,bw,33,label,d<=nd and function() ward=d; sel=nil end or U.link('city'),false,d==ward)
      x=x+bw+6
    end
    local c = Art.draw(g, t, ward)
    U.hit(0, 126, 480, 404, function(x, y)
      local q = Art.touch(x, y)
      sel = q and (ward - 1) * 36 + q or nil
    end)
    -- what is worth a name: the hero's home and work, and the landmarks
    local seen = {}
    for q = 1, 36 do
      local i = (ward - 1) * 36 + q
      local k = Town.at(t, i)
      if k and Town.isOpen(t, i) then
        local mine = h.home and h.home.town == t.id and h.home.plot == i and L('Дом', 'Home') or h.job and h.job.town == t.id and h.job.plot == i and L('Работа', 'Work')
        if mine then Art.label(g, q, mine, true)
        elseif NAMED[k.id] and not seen[k.id] and i ~= sel then seen[k.id] = true; Art.label(g, q, S.T(k.name)) end
      end
    end
    if sel then Art.pick(g, sel - (ward - 1) * 36) end
    U.paper(0, 528, 480, 177)
    if S.said then
      card(g, 534, 166)
      local lines = U.wrap(S.said, 17, 440)
      for k = 1, math.min(#lines, 7) do U.text(20, 542 + (k - 1) * U.step(21, math.min(#lines, 7), 156), lines[k], 17) end
      U.hit(8, 534, 464, 166, function() end)
      return
    end
    if sel then
      local name, line = plotLine(t, sel)
      U.bold(16, 536, name, 22)
      local lines = U.wrap(line, 17, 448)
      for k = 1, math.min(#lines, 3) do U.text(16, 566 + (k - 1) * U.step(21, math.min(#lines, 3), 68), lines[k], 17) end
      local k, p = Town.at(t, sel)
      local at = sel -- the buttons keep the plot they were drawn for
      local open = k and Town.isOpen(t, sel)
      push(g, 12, 644, 224, 52, open and L('Войти', 'Go in') or L('Подробнее', 'More'), function() U.go('spot', at) end, true)
      if open and k.jobs > 0 then push(g, 244, 644, 224, 52, L('Работа здесь', 'Work here'), U.link('work'))
      elseif open and k.cap > 0 then push(g, 244, 644, 224, 52, L('Жильё', 'Homes'), U.link('home'))
      elseif not k or Town.condOf(p) == 0 then push(g, 244, 644, 224, 52, L('Строить здесь', 'Build here'), function() U.go('spot', at) end) end
    else
      U.bold(16, 536, Town.name(t) .. ', ' .. Town.class(t), 22)
      U.text(16, 566, W.natName(W.natOf(t)) .. (t.cap and L(', столица', ', the capital') or '') .. S.F(L('. Жителей {1}.', '. {1} people.'), Town.pop(t)), 17)
      U.text(16, 590, L('Нажмите на здание или участок.', 'Tap a building or a plot.'), 16)
      push(g, 12, 644, 224, 52, L('Дом и ночлег', 'Home and bed'), U.link('home'), true)
      push(g, 244, 644, 224, 52, L('Работа', 'Work'), U.link('work'))
    end
  end
  return { { 'img', 0, picture } }
end

-- the map as a picture is long work too: a step at a call, with a word on the screen meanwhile; as lines it is drawn
-- in the frame, as before
-- the word is shown only where nothing can be: with layers the work of a swipe is done before its frame ('now'), and
-- the land round the view behind it ('spare'); a picture is moved at once and made anew behind it
local function behind()
  -- the district the hero is in, for the way into the town
  if M.shot or M.quick or not Art.quick() then return end
  local t = Hero.town()
  local d = t and (placeId == t.id and t.cells[ward] and ward or 1)
  if t and Art.stale(t, d) then return function() Art.step(t, d) end, L('Рисую город…', 'Drawing the town…'), 'spare' end
end
-- What the player goes to next is made ready while the page is read, where the memory allows it: behind the menu the
-- fonts and the code the life begins with, behind the hero's page the map and the district
U.heavy.start = function()
  if S.POOL < S.RICH then return end
  if U.fontAhead() then return function() U.fontAhead(true) end, 'fonts', 'spare' end
  local list = S.Log.ahead
  if list and S.coldAhead(list) then return function() S.coldAhead(list, true) end, 'code', 'spare' end
  if U.warm() then return function() U.warm(true) end, 'signs', 'spare' end
end
U.heavy.hero = function()
  if S.POOL < S.RICH or U.fontAhead() or not S.st.hero or S.st.hero.dead or not M.layered() then return end
  local step = M.next(true)
  if step then return step, L('Рисую карту…', 'Drawing the map…'), 'spare' end
  local fn, word, how = behind()
  if fn then return fn, word, how end
  if U.warm() then return function() U.warm(true) end, 'signs', 'spare' end
end
U.heavy.map = function()
  if not M.able() then return end
  local step, how = M.next()
  if step then return step, L('Рисую карту…', 'Drawing the map…'), how or M.held() end
  return behind()
end

-- the picture of a district is long work: it is done between two frames, with a word on the screen meanwhile
U.heavy.place = function()
  local t = Hero.town()
  syncPlace(t)
  if Art.stale(t, ward) then
    -- on a layer all the parts at once, before the frame; layers that refuse leave the rest to the word and the timer
    return function() while not Art.step(t, ward) and Art.quick() do end end, L('Рисую город…', 'Drawing the town…'), Art.quick() and 'now' or nil
  end
end

-- Inside a building: everything that can be done at this very place
-- What can be done about a building as property: buy, sell, mend, build on the land
local function deeds(b, t, i)
  local h = S.st.hero
  local k, p = Town.at(t, i)
  local back = function() end
  -- an empty plot, a ruin, a building left to rot: anyone may buy the land and build, no permission asked; what is
  -- left standing is pulled down with it (99_build)
  if not k or Town.condOf(p) == 0 or Town.stageOf(p) == 2 and Town.ownerOf(p) ~= 2 then
    do
      local kk = K.list[K.by.hut]
      b[#b + 1] = { 'b', L('Построить здесь дом', 'Build a house here'), function() U.go('project', { t = t.id, at = i, home = true, who = 'hero' }) end,
        L('от ', 'from ') .. S.money(Town.cost(t, kk) * 45 // 100 + (Town.ownerOf(p) == 2 and 0 or Town.land(t)) + (k and S.Hall.razeCost(t, k) or 0)), h.town ~= t.id and L('Вы не в этом городе.', 'You are not in this town.') or nil }
      if k then b[#b + 1] = { 's', S.F(L('В цену входит снос того, что здесь стоит: {1}.', 'The price includes pulling down what stands here: {1}.'), S.money(S.Hall.razeCost(t, k))) } end
    end
    -- one's own empty land: a business can go up on it too, or the land goes back to the town for four fifths
    if not k and Town.ownerOf(p) == 2 then
      local sum = Town.land(t) * 4 // 5
      b[#b + 1] = { 'b', L('Открыть здесь дело', 'Open a business here'), function() U.go('biz_open', { at = i }) end }
      b[#b + 1] = { 'b', L('Продать землю городу', 'Sell the land to the town'), function()
        U.ask(L('Продать землю городу?', 'Sell the land to the town?'), S.money(sum), L('Продать', 'Sell'), function()
          if t.gov < sum then return L('В казне города нет денег на выкуп.', 'The town has no money to buy it.') end
          S.pay({ t.id, 'gov' }, 'hero', sum, 'sale'); t.plots[i] = 0; Town.touch(t); U.back()
          return S.F(L('Земля продана: {1}.', 'The land is sold: {1}.'), S.money(sum))
        end)
      end, S.money(sum), h.town ~= t.id and L('Вы не в этом городе.', 'You are not in this town.') or nil }
    end
    return
  end
  local own = Town.ownerOf(p)
  local live = h.home and h.home.town == t.id and h.home.plot == i
  if own == 2 then
    b[#b + 1] = { 'r', L('Доход', 'Income'), live and L('вы живёте здесь сами', 'you live here yourself') or S.money(Town.yield(t, i)) .. L(' в нед.', ' a week') }
    if not live then b[#b + 1] = button('sell', nil, i, nil, S.money(Town.price(t, i) * 4 // 5)) end
    if k.cap > 0 and not live and Town.isOpen(t, i) then b[#b + 1] = button('move_in', nil, i) end
  elseif own == 0 and Town.stageOf(p) ~= 1 then
    b[#b + 1] = { 'r', L('Цена', 'Price'), S.money(Town.price(t, i)) }
    local why = S.Life and S.Life.why(t, i)
    if why and #why > 0 then b[#b + 1] = { 's', S.F(L('На цену влияет: {1}.', 'What sets the price: {1}.'), table.concat(why, ', ')) } end
    if k.cap > 0 and Town.isOpen(t, i) then
      b[#b + 1] = button('rent', nil, i, L('Снять здесь жильё', 'Rent a room here'), S.money(Town.rentAt(t,i)) .. L(' в нед.', ' a week'))
    end
    if k.cap > 0 and k.cap <= 8 and Town.numOf(p) == 0 and Town.isOpen(t, i) then b[#b + 1] = button('buy_home', nil, i, L('Купить и въехать', 'Buy and move in'), S.money(Town.price(t, i)))
      onCredit(b, 'h', Town.price(t, i), 'buy_home', i, t.id * 1000 + i)
    else b[#b + 1] = button('buy', nil, i, nil, S.money(Town.price(t, i))); onCredit(b, 'b', Town.price(t, i), 'buy', i, t.id * 1000 + i) end
  end
end
-- Inside a building: what it is, and everything that can be done at this very place
scr.spot = function(i)
  local st, h, t = S.st, S.st.hero, Hero.town()
  local name, line = plotLine(t, i)
  local b = { { 'h', name }, { 't', S.Civic.ward(t,Town.wardOf(i)) .. '. ' .. line } }
  local k, p = Town.at(t, i)
  if k and Town.condOf(p) == 0 then b[#b + 1] = { 'note', ruinTale(t, i, k) } end
  local n = #b
  if k and Town.isOpen(t, i) then
    for _, a in ipairs(A.list) do
      if a.tag and A.place(a, i) == i and A.shown(a) then
        if a.id == 'put' or a.id == 'take' then
          b[#b + 1] = U.moneyRow(a, i)
        elseif a.id == 'letter' then b[#b + 1] = { 'b', S.T(a.name), U.link('people') }
        elseif a.id == 'build_home' then b[#b + 1] = { 'b', S.T(a.name), U.link('home') }
        else b[#b + 1] = button(a, i) end
      end
    end
    if h.job and h.job.town == t.id and h.job.plot == i then b[#b + 1] = button('shift') end
    for _, v in ipairs(Hero.vacancies(t)) do
      if v.plot == i then b[#b + 1] = button('apply', nil, v, L('Попроситься: ', 'Ask for the post: ') .. S.Work.title(t,i,v.tier), S.money(S.Work.weekPay(h,{town=t.id,plot=i,tier=v.tier})) .. L(' в нед.', ' a week')) end
    end
  end
  deeds(b, t, i)
  for _, fn in ipairs(U.spotMore) do fn(b, t, i) end
  if #b == n then b[#b + 1] = { 's', L('Вам здесь сейчас нечего делать.', 'There is nothing for you to do here now.') } end
  b[#b + 1] = { 'b', L('Показать на плане города', 'Show on the town plan'), function() U.openWard(Town.wardOf(i),i) end }
  return b
end
local CATS = { { 'home', {'Жильё','Homes'} }, { 'prod', {'Производство','Works'} }, { 'trade', {'Торговля','Trade'} }, { 'fun', {'Досуг','Leisure'} },
  { 'care', {'Учёба и здоровье','School and health'} }, { 'civic', {'Город','The town'} }, { 'idle', {'Заброшенное и руины','Abandoned and ruins'} }, { 'land', {'Пустые участки','Empty plots'} } }
local function catOf(t, i)
  local k, p = Town.at(t, i)
  if not k then return 'land' end
  if Town.stageOf(p) == 2 then return 'idle' end
  return k.cat
end
scr.city = function()
  local st, t = S.st, Hero.town()
  local c = Town.scan(t)
  local w, e, j = Town.labour(t)
  local b = { { 'h', Town.name(t) .. ', ' .. Town.class(t) },
    { 'r', L('Жителей', 'People'), S.F(L('{1}, свободных мест в домах {2}', '{1}, free room in homes {2}'), c.res, c.cap - c.res) },
    { 'r', L('Работа', 'Work'), S.F(L('мест {1}, рабочих рук {2}', '{1} posts, {2} hands'), j, w) },
    { 'r', L('Без работы', 'Out of work'), tostring(w - e) },
    { 'r', L('Страна', 'Country'), W.natName(W.natOf(t)) .. (t.cap and L(', столица', ', the capital') or '') },
    { 'r', L('Казна', 'Treasury'), S.money(t.gov) }, { 'gap', 6 }, { 't', L('Что есть в городе. Нажмите, чтобы увидеть каждое здание:', 'What the town has. Tap to see every building:') } }
  table.insert(b,7,{'b',L('История города','Town history'),function() U.go('local_history',t.id) end})
  local n = {}
  for i = 1, #t.plots do local cat = catOf(t, i); n[cat] = (n[cat] or 0) + 1 end
  for _, cat in ipairs(CATS) do
    if n[cat[1]] then b[#b + 1] = { 'b', S.T(cat[2]), function() U.go('list', cat[1]) end, tostring(n[cat[1]]) } end
  end
  if Town.rail(t) then b[#b + 1] = { 's', L('Через город идёт железная дорога.', 'The railway runs through the town.') } end
  return b
end
-- Every building of one sort, each a button that leads to its own page
scr.list = function(cat)
  local t = Hero.town()
  local title
  for _, c in ipairs(CATS) do if c[1] == cat then title = S.T(c[2]) end end
  local b = { { 'h', title } }
  local last
  for i = 1, #t.plots do
    if catOf(t, i) == cat then
      local k, p = Town.at(t, i)
      -- by district: its name stands once above its buildings
      local d = Town.wardOf(i)
      if d ~= last then last = d; b[#b + 1] = { 'gap', 6 }; b[#b + 1] = { 's', S.Civic.ward(t,d) } end
      local sub
      if not k then sub = S.money(Town.land(t))
      else
        sub = Town.condOf(p) .. '/10'
        if Town.stageOf(p) == 0 then sub = sub .. ' · ' .. (k.cap > 0 and Town.numOf(p) .. '/' .. k.cap or Town.staff(t, i) .. '/' .. k.jobs) end
        local own = Town.ownerOf(p)
        sub = sub .. ' · ' .. (own == 2 and L('ваше', 'yours') or own == 1 and L('городское', 'the town\'s') or S.money(Town.price(t, i)))
      end
      b[#b + 1] = { 'b', k and (Town.condOf(p) == 0 and L('Руины: ', 'Ruins: ') .. S.lower(S.T(k.name)) or S.T(k.name)) or L('Пустой участок', 'An empty plot'), function() U.go('spot', i) end, sub }
    end
  end
  return b
end

-- The hero: the body, the purse, the work and the roof
local heroTab = 1
S.on('begin',function() heroTab=1 end)
S.on('load',function() heroTab=1 end)
scr.hero = function()
  local st, h, t = S.st, S.st.hero, Hero.town()
  -- the name, the trade and the face, then the tabs, as the old page had them
  local b = { { 'img', 74, function(g, x, y)
    U.bold(x, y + 2, Hero.name(h) .. ', ' .. Hero.age(), 24)
    local subtitle = not h.home and L('Нет жилья','No home') or h.home.town~=h.town and L('Дом в другом городе','Away from home')
      or h.home.own and L('Свой дом','Own house') or h.home.kin and (S.People.withSister() and L('У сестры','With my sister') or L('У родителей','With parents'))
      or h.home.flat and L('Своя квартира','Own flat') or L('Снимаю жильё','Renting')
    if h.job then subtitle = subtitle .. ' · ' .. S.money(S.Work.weekPay(h,h.job)) .. L('/нед.', '/wk')
    elseif h.mayor and st.civ and st.civ.of then subtitle=subtitle..' · '..S.money(S.Civic.salary(st.towns[st.civ.of.c]))..L('/нед.', '/wk') end
    U.text(x, y + 38, U.wrap(subtitle,18,380)[1] or '', 18)
    if h.look and S.Face then
      S.Face.draw(g, 404, y - 2, 0.62, h.look, Hero.age())
      U.hit(400, y - 2, 70, 74, U.link('face'))
    end
  end }, { 'img', 50, function(g, x, y)
    local names = { L('Сейчас', 'Now'), L('Умения', 'Skills'), L('Семья', 'Family'), L('Судьба', 'Fate') }
    for k = 1, 4 do
      local bx = 8 + (k - 1) * 117
      U.btn(bx, y, 113, 40, names[k], function() heroTab = k; U.page = 1 end, false, heroTab == k)
    end
  end } }
  if heroTab == 2 then
    b[#b + 1] = { 'r', L('Образование', 'Schooling'), S.cap(S.T(K.edu[h.edu + 1])) }
    b[#b + 1] = { 'bar', L('Умение', 'Skill'), h.skill }
    b[#b + 1] = { 'gap', 8 }
    for i = 1, 6 do
      b[#b + 1] = { 'bar', S.T(Hero.STATS[i][1]), (h.stats and h.stats[i] or 4) * 10, h.stats and h.stats[i] or 4 }
      b[#b + 1] = { 's', S.T(Hero.STATS[i][2]) }
    end
    b[#b + 1] = { 'gap', 8 }
    b[#b + 1] = { 'b', L('Персонаж: черты, навыки, репутация', 'Character: traits, skills, standing'), U.link('rpg') }
    b[#b + 1] = { 'b', L('Внешность', 'Looks'), U.link('face') }
    return b
  elseif heroTab == 3 and scr.family then
    local f = scr.family()
    for k = 2, #f do b[#b + 1] = f[k] end
    return b
  elseif heroTab == 4 then
    local f = scr.fate()
    b[#b+1] = {'b',L('Поступки и характер','Deeds and character'),U.link('deeds')}
    for k = 3, #f do b[#b + 1] = f[k] end
    if #f < 3 then b[#b + 1] = { 't', L('Жизнь без сюжета.', 'A life without a story.') } end
    return b
  end
  S.Dashboard.rows(b,h,t)
  return b
end

-- Affairs: everything to do, by kind
-- Where a button that a later module adds to Affairs stands (U.dealsMore): by the screen it opens
-- the affairs, sorted into groups under small headings: a page break may fall between them, so a list never runs off
-- the screen. Whatever a module adds (U.dealsMore) goes to the group named here, the town's when not named
local DEAL_GROUP = { chapters = 1, duties = 2, testament = 2, leisure = 1, living = 3, compare = 4, legacy = 2, budget = 3, shop = 1, bag = 1, gigs = 1, week_plan = 1,
  dares = 2, dream = 2, opus = 2, estates = 2, family = 2, friend = 2, foe = 2, self = 2, body = 2, aims = 2, clan = 2,
  bank = 3, stock = 3, biz = 3, ads = 3, press_man = 3,
  street = 5, under = 5, ring = 5, band = 5, front = 5 }
local DEAL_HEAD = { {'Каждый день', 'Every day'}, {'Дом, семья, люди', 'Home, family, people'}, {'Деньги и своё дело', 'Money and business'},
  {'Город и власть', 'The town and power'}, {'Улица, служба, риск', 'Street, service, risk'} }
scr.deals = function(arg)
  local b = { { 'h', L('Дела', 'Affairs') } }
  local gs = { { 'g', { L('Работа', 'Work'), U.link('work') } },
    { 'g', { L('Дом и ночлег', 'Home and bed'), U.link('home') }, { L('Люди', 'People'), U.link('people') } },
    { 'g' }, { 'g', { L('Город', 'The town'), U.link('city') } }, { 'g' } }
  for _, c in ipairs(A.CATS) do local g = gs[1]; g[#g + 1] = { S.T(c[2]), function() U.go('cat', c[1]) end } end
  for _, e in ipairs(U.dealsMore) do
    if not e[3] or e[3]() then local g = gs[DEAL_GROUP[e[2]] or 4]; g[#g + 1] = { S.T(e[1]), function() U.go(e[2]) end } end
  end
  -- one group opened, or the groups themselves with what is inside each
  local open = type(arg) == 'number' and gs[arg]
  if open then b[1] = { 'h', S.T(DEAL_HEAD[arg]) }; b[#b + 1] = open
  else
    -- what is done every day stays open; the rest are sections, two to a row
    b[#b + 1] = { 's', S.T(DEAL_HEAD[1]) }; b[#b + 1] = gs[1]
    local row = { 'g' }
    for n = 2, #gs do if #gs[n] > 1 then row[#row + 1] = { S.T(DEAL_HEAD[n]), function() U.go('deals', n) end } end end
    b[#b + 1] = { 's', L('Остальное', 'The rest') }; b[#b + 1] = row
  end
  local h = S.st.hero
  local far = Hero.rumour(Hero.town())
  if not arg and not Hero.post(h) and far then b[#b + 1] = { 's', S.F(L('Говорят, люди нужны в соседнем месте: {1}.', 'They say hands are wanted nearby: {1}.'), Town.name(far)) } end
  return b
end



scr.dead = function()
  local h = S.st.hero
  local d = h.dead
  return { { 'h', L('Жизнь окончена', 'The life is over') },
    { 't', S.F(L('Вы прожили {1} лет. Причина смерти: {2}. Место: {3}.', 'You lived {1} years. Cause of death: {2}. Place: {3}.'), d.age, S.T(Hero.CAUSE[d.cause] or Hero.CAUSE.ill), Town.name(S.st.towns[d.town])) },
    { 'r', L('Образование', 'Schooling'), S.T(K.edu[h.edu + 1]) }, { 'r', L('Смен отработано', 'Shifts worked'), tostring(h.shifts) },
    { 'r', L('Осталось денег', 'Money left'), S.money(h.cash + h.bank) }, { 'gap', 10 },
    { 'b', L('Новая жизнь', 'A new life'), function() U.home('start') end } }
end

-- buying a flat: its price, one's own money or a mortgage (84_money), as for a house
scr.flat = function(a)
  local st, h = S.st, S.st.hero
  local t = a and st.towns[a.t]
  local k = t and Town.at(t, a.i)
  if not k or not Town.roomAt(t, a.i) then return { { 'h', L('Квартира', 'A flat') }, { 't', L('Свободных квартир здесь больше нет.', 'There are no free flats here any more.') } } end
  local sum = A.flatPrice(t, a.i, a.n)
  local function buy()
    if h.cash < sum then S.note(L('Не хватает денег.', 'You are short of money.')); return false end
    A.sellFlat(h)
    S.pay('hero', { t.id, 'biz' }, sum, 'build')
    h.home = { town = t.id, plot = a.i, flat = a.n }
    S.note(L('Квартира ваша. Ключи в кармане.', 'The flat is yours. The keys are in your pocket.'))
    U.back()
    return true
  end
  local b = { { 'h', S.F(L('Квартира, комнат: {1}', 'A flat of {1} rooms'), a.n) },
    { 't', S.T(k.name) .. ', ' .. Town.name(t) .. S.F(L('. Состояние дома {1}/10.', '. The house is in condition {1}/10.'), Town.condOf(t.plots[a.i])) },
    { 'r', L('Цена', 'Price'), S.money(sum) },
    { 'r', L('Содержание дома', 'Upkeep of the house'), S.money(A.flatFee(t, a.i, a.n)) .. L(' в нед.', ' a week') },
    { 's', L('Платы за жильё больше нет. Переедете в другое жильё — квартиру продадут за четыре пятых цены.', 'No more rent. Move to another home and the flat is sold for four fifths of its price.') } }
  local row = { 'g' }
  for n = 2, 4 do row[#row + 1] = { S.F(L('{1} комн.', '{1} rooms'), n), function() a.n = n end, a.n == n } end
  b[#b + 1] = row
  local off = h.town ~= t.id and L('Вы не в этом городе.', 'You are not in this town.') or h.home and h.home.own and L('У вас свой дом.', 'You have a house of your own.') or nil
  b[#b + 1] = { 'b', S.F(L('Купить за свои · {1}', 'Buy with my own money · {1}'), S.money(sum)), buy, nil, off or h.cash < sum and L('Не хватает денег.', 'You are short of money.') or nil }
  if S.Money and not off then b[#b + 1] = S.Money.creditRow('h', sum, buy) end
  return b
end
