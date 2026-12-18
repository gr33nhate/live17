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
  return { 'b', label or S.T(a.name), function()
    local ok = A.run(a, i, x)
    if S.st.hero.dead then S.forget(); U.home('dead') elseif ok then
      if a.cat == 'sleep' or a.id == 'ward' or a.id == 'stay' then S.save(); U.home('hero') elseif after then after() end
    end
  end, sub or terms(a, i, x), no }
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

scr.start = function()
  local b = { { 'h', 'Life17 · ' .. L('Симулятор', 'Simulator') .. ' ' .. S.ver },
    { 't', L('Мир, в котором всё настоящее: дома, в которых живут, здания, в которых работают, и дороги между городами. Делать можно только то, для чего в городе что-то стоит.',
      'A world where everything is real: homes people live in, buildings people work in and roads between the towns. You can only do what the town has a building for.') }, { 'gap', 12 } }
  if S.saved() then b[#b + 1] = { 'b', L('Продолжить жизнь', 'Go on with the life'), function() if S.load() then U.home(S.st.hero.dead and 'dead' or 'hero') else S.note(L('Сохранение не читается.', 'The save cannot be read.')) end end } end
  b[#b + 1] = { 'b', L('Новая жизнь', 'A new life'), function() U.go('creator') end }
  b[#b + 1] = { 'b', L('Случайная судьба', 'Random fate'), function()
    local C = S.Create
    S.Face.seed(ctx and ctx.clock and ctx.clock.millis and math.tointeger(ctx.clock:millis() // 1) or 7)
    C.reroll(); C.code = ''; C.origin = 1 + S.Face.dice(#S.Story.ORIGINS) - 1
    U.go('origin')
  end }
  b[#b + 1] = { 'gap', 12 }
  b[#b + 1] = { 'b', S.ru and 'English' or 'Русский', function() S.setLang(not S.ru) end }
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
    if a.cat == cat then
      if not a.tag then
        if a.id ~= 'letter' then b[#b + 1] = button(a) end
      elseif a.id == 'put' or a.id == 'take' then
        if Town.has(t, a.tag) then
          local h = S.st.hero
          local have = a.id == 'put' and h.cash or h.bank
          for _, sum in ipairs{ 100, 500, 2000, have } do
            if sum > 0 and sum <= have and (sum ~= have or (sum ~= 100 and sum ~= 500 and sum ~= 2000)) then b[#b + 1] = button(a, nil, sum, S.T(a.name) .. ': ' .. S.money(sum)) end
          end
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

scr.work = function()
  local st, h, t = S.st, S.st.hero, Hero.town()
  local b = { { 'h', L('Работа', 'Work') } }
  local job = h.job
  if job then
    local jt = st.towns[job.town]
    b[#b + 1] = { 't', S.F(L('{1}, {2}. Плата {3} в неделю, получка в субботу. К получке: {4}. Прогулов на этой неделе: {5} (за три увольняют).',
      '{1}, {2}. Pay {3} a week, paid on Saturday. Due: {4}. Days missed this week: {5} (three and you are out).'),
      S.T(Town.at(jt, job.plot).name), S.T(K.tier[job.tier].name), S.money(Hero.pay(jt, job.tier)), S.money(job.due), job.miss) }
    b[#b + 1] = { 'r', L('Умение', 'Skill'), h.skill .. L(' из 100', ' of 100') }
    b[#b + 1] = button('shift')
    b[#b + 1] = button('raise')
    b[#b + 1] = { 'b', L('Уволиться', 'Leave the job'), function() U.go('sure', 'quit') end }
  else
    b[#b + 1] = { 't', S.F(L('Работы нет. Образование: {1}. Умение: {2} из 100.', 'No job. Schooling: {1}. Skill: {2} of 100.'), S.T(K.edu[h.edu + 1]), h.skill) }
  end
  b[#b + 1] = { 'gap', 6 }
  local vac = Hero.vacancies(t)
  b[#b + 1] = { 't', #vac > 0 and L('Свободные места в городе:', 'Posts open in the town:') or L('Свободных мест в городе на этой неделе нет.', 'No posts are open in the town this week.') }
  for _, v in ipairs(vac) do
    b[#b + 1] = button('apply', nil, v, S.T(Town.at(t, v.plot).name) .. ' — ' .. S.T(K.tier[v.tier].name), S.money(Hero.pay(t, v.tier)) .. L(' в нед.', ' a week'))
  end
  local odd = kindsWith(t, 'odd')
  if #odd > 0 then
    b[#b + 1] = { 'gap', 6 }
    b[#b + 1] = { 't', S.F(L('Подработка на полдня, {1}:', 'Odd work for half a day, {1}:'), S.money(A.ODD)) }
    for _, i in ipairs(Town.find(t, 'odd')) do
      if not A.can(A.by.odd, i) then b[#b + 1] = button('odd', i, nil, S.T(Town.at(t, i).name)) end
    end
    if b[#b][1] == 't' then b[#b + 1] = { 's', L('Сегодня рук везде хватает. Загляните завтра.', 'They have hands enough everywhere today. Look in tomorrow.') } end
  end
  local far = Hero.rumour(t)
  if far then b[#b + 1] = { 's', S.F(L('Говорят, люди нужны в соседнем месте: {1}.', 'They say hands are wanted nearby: {1}.'), Town.name(far)) } end
  if h.paper == st.day // 7 then
    b[#b + 1] = { 't', L('Из газеты — где ещё есть места:', 'From the paper: posts elsewhere:') }
    for id, q in ipairs(st.towns) do
      if id ~= t.id then
        local n = #Hero.vacancies(q)
        if n > 2 then b[#b + 1] = { 's', S.F(L('{1}: мест {2}.', '{1}: {2} posts.'), Town.name(q), n) } end
      end
    end
  end
  return b
end
scr.sure = function(id)
  return { { 'h', S.T(A.by[id].name) .. '?' }, button(id, nil, nil, L('Да', 'Yes'), nil, function() U.back() end), { 'b', L('Нет', 'No'), function() U.back() end } }
end

scr.home = function()
  local st, h, t = S.st, S.st.hero, Hero.town()
  local b = { { 'h', L('Дом и ночлег', 'Home and bed') } }
  local home = h.home
  if home then
    local ht = st.towns[home.town]
    local k = Town.at(ht, home.plot)
    b[#b + 1] = { 't', S.T(k.name) .. ', ' .. Town.name(ht) .. '. ' .. (home.kin and L('Вы живёте у родителей и за жильё не платите.', 'You live with your parents and pay no rent.')
      or home.own and L('Это ваш дом.', 'The house is yours.') or S.F(L('Плата {1} по понедельникам.', '{1} is due every Monday.'), S.money(Town.rent(ht, k)))) }
  else b[#b + 1] = { 't', L('Жилья у вас нет.', 'You have no home.') } end
  -- straight to one's own: the house one lives in, and everything one owns
  if home and home.own and scr.estate then b[#b + 1] = { 'b', L('Мой дом: комнаты и жильцы', 'My house: rooms and tenants'), function() U.go('estate', { t = home.town, i = home.plot }) end } end
  if scr.estates then b[#b + 1] = { 'b', L('Вся моя собственность', 'Everything I own'), function() U.go('estates') end } end
  b[#b + 1] = { 's', L('Ночь заканчивает день. Перед сном вы ужинаете из запаса, если он есть.', 'The night ends the day. You sup from your store before bed, if there is any.') }
  if home and home.town == t.id then b[#b + 1] = button('sleep_home') end
  if Town.has(t, 'bed') then b[#b + 1] = button('sleep_inn', nil, nil, nil, S.T(Town.at(t, Town.find(t, 'bed')[1]).name))
  else b[#b + 1] = { 's', L('Комнат на ночь здесь не сдают: ни постоялого двора, ни трактира.', 'Nobody lets a room for the night here: no inn, no tavern.') } end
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
  local best = {}
  for i = 1, #t.plots do
    if Town.roomAt(t, i) then
      local k = Town.at(t, i)
      if not best[k.id] and not (home and home.town == t.id and home.plot == i) then best[k.id] = i end
    end
  end
  local any
  for kind = 1, 5 do
    local i = best[K.list[kind].id]
    if i then
      if not any then b[#b + 1] = { 't', L('Сдаётся жильё:', 'Rooms to let:') }; any = true end
      b[#b + 1] = button('rent', nil, i, S.T(K.list[kind].name), S.money(Town.rent(t, K.list[kind])) .. L(' в нед.', ' a week'))
    end
  end
  if not any then b[#b + 1] = { 't', L('На этой неделе жильё в городе никто не сдаёт. Спросите через неделю.', 'Nobody in the town has a room to let this week. Ask again in a week.') } end
  if home and (home.rent or home.kin) then b[#b + 1] = button('leave_home', nil, nil, home.town ~= t.id and S.F(L('Отказаться от жилья: {1}', 'Give up the room in {1}'), Town.name(st.towns[home.town])) or nil) end
  if home and home.town == t.id and home.own then b[#b + 1] = button('sell_home', nil, nil, nil, S.money(K.cost((Town.at(t, home.plot))) * 4 // 5)) end
  do
    b[#b + 1] = { 'gap', 8 }
    b[#b + 1] = { 't', (A.ownHome(t) or home and home.own) and L('Ещё один дом: жить или сдавать', 'One more house: to live in or to let') or L('Свой дом:', 'A house of your own:') }
    for _, id in ipairs{ 'hut', 'house' } do
      local k = K.list[K.by[id]]
      b[#b + 1] = button('build_home', nil, id, L('Построить: ', 'Build: ') .. S.T(k.name), S.money(Town.cost(t, k) + Town.land(t)))
      onCredit(b, 'h', Town.cost(t, k) + Town.land(t), 'build_home', id)
    end
  end
  return b
end

scr.people = function()
  local h, t = S.st.hero, Hero.town()
  local b = { { 'h', L('Люди', 'People') } }
  if #h.pp == 0 then b[#b + 1] = { 't', L('Вы пока никого не знаете. Знакомства заводят на работе, в трактире, на танцах, в церкви.', 'You know nobody yet. People are met at work, in the tavern, at dances, in church.') } end
  for _, p in ipairs(h.pp) do
    b[#b + 1] = { 'b', P.name(p), function() U.go('person', p) end, (p.town ~= t.id and Town.name(S.st.towns[p.town]) .. ' · ' or '') .. p.rel }
  end
  b[#b + 1] = { 's', L('Число справа — насколько вы близки, от 0 до 100.', 'The number on the right is how close you are, 0 to 100.') }
  return b
end
scr.person = function(p)
  local b = { { 'h', P.name(p) }, { 't', P.about(p) }, { 'bar', L('Близость', 'Closeness'), p.rel } }
  for _, id in ipairs{ 'talk', 'treat', 'tip', 'stay', 'borrow', 'repay', 'letter' } do
    local a = A.by[id]
    local no, kind = A.can(a, nil, p)
    if not no or kind ~= 'other' or id == 'talk' or id == 'tip' then b[#b + 1] = button(a, nil, p) end
  end
  for _, fn in ipairs(U.personMore) do fn(b, p) end
  return b
end


-- ---------------------------------------------------------------- the five places of the dock
local M, Art = S.Map, S.TownArt
local LAND = { s = {'Море','Sea'}, l = {'Озеро','Lake'}, p = {'Луга','Meadows'}, a = {'Поля','Fields'}, f = {'Лес','Forest'}, h = {'Холмы','Hills'}, H = {'Лесистые холмы','Wooded hills'}, m = {'Горы','Mountains'} }
local function card(g, y, h) U.round(8, y, 464, h, 10); U.round(10, y + 2, 460, h - 4, 8) end
local function push(g, x, y, w, h, label, fn, heavy) U.btn(x, y, w, h, label, fn, heavy) end
-- the road just travelled is marked on the map, and the map looks at where the hero is now
local function arrived(road)
  local tr = {}
  local p = road[5]
  for k = 1, #p - 1 do tr[W.ekey(p[k], p[k + 1])] = true end
  M.trace, M.traceId = tr, (M.traceId or 0) + 1
  local cell = Hero.town().cells[1]
  M.pin, M.center = cell, cell
  if M.sel == cell then M.sel = nil end
  U.home('map')
end

-- The map: the land round the hero, a card about the chosen hex, the way there
-- What the map shows
scr.layers = function()
  local names = { L('Города и деревни', 'Settlements'), L('Дороги', 'Roads'), L('Железные дороги', 'Railways'), L('Рельеф и лес', 'Hills and forest') }
  local b = { { 'h', L('Что показывать на карте', 'What the map shows') } }
  for k = 1, 4 do b[#b + 1] = { 'b', (M.on[k] and '[x]  ' or '[  ]  ') .. names[k], function() M.on[k] = not M.on[k] end } end
  return b
end
-- My places: home, work and what the hero owns; a tap shows the place on the map
scr.spots = function()
  local st, h = S.st, S.st.hero
  local b = { { 'h', L('Мои места', 'My places') } }
  local function row(t, text) b[#b + 1] = { 'b', text, function() M.sel = t.cells[1]; M.center = M.sel; M.big = false; U.home('map') end } end
  row(Hero.town(), L('Вы здесь: ', 'You are here: ') .. Town.name(Hero.town()))
  if h.home then local t = st.towns[h.home.town]; row(t, L('Дом: ', 'Home: ') .. Town.name(t) .. ', ' .. S.T((Town.at(t, h.home.plot)).name)) end
  if h.job then local t = st.towns[h.job.town]; row(t, L('Работа: ', 'Work: ') .. Town.name(t) .. ', ' .. S.T((Town.at(t, h.job.plot)).name)) end
  for _, t in ipairs(st.towns) do
    for i = 1, #t.plots do
      local k, p = Town.at(t, i)
      if k and Town.ownerOf(p) == 2 and not (h.home and h.home.town == t.id and h.home.plot == i) then
        row(t, L('Ваше: ', 'Yours: ') .. Town.name(t) .. ', ' .. S.T(k.name) .. L(', состояние ', ', condition ') .. Town.condOf(p) .. '/10')
      end
    end
  end
  return b
end
scr.map = function()
  local st, h = S.st, S.st.hero
  local here = Hero.town()
  M.pin = here.cells[1]
  M.center = M.center or M.pin
  local function picture(g)
    M.draw(g)
    U.hit(0, 82, 480, 494, function(x, y)
      local i = M.hexAt(x, y)
      if not i then return end
      M.sel = i
      if M.big then M.big = false; M.center = i end
    end)
    -- the buttons at the side, as they always were: my places, layers, closer, farther, to me
    local side = {
      { function(x, y) M.pic(g, 'flag', x, y) end, function() U.go('spots') end },
      { function(x, y) M.pic(g, 'layers', x, y) end, function() U.go('layers') end },
      { function(x, y) g:rect(x - 10, y - 1, 21, 3, { fill = true }); g:rect(x - 1, y - 10, 3, 21, { fill = true }) end, function()
          -- one step closer each time: the whole world, the map, the town itself
          if M.big then M.big = false; M.center = M.sel or M.pin; return end
          local id = W.owner(M.sel or M.pin)
          if id == here.id then U.home('place')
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
    -- the card of the chosen hex
    local sel = M.sel or M.pin
    local id = W.owner(sel)
    U.paper(0, 577, 480, 128)
    card(g, 582, 118)
    if S.said then
      local lines = U.wrap(S.said, 17, 440)
      for k = 1, math.min(#lines, 5) do U.text(20, 588 + (k - 1) * 21, lines[k], 17) end
      U.hit(8, 582, 464, 118, function() end)
      return
    end
    if id then
      local t = st.towns[id]
      local pop = Town.pop(t)
      M.pic(g, pop < 200 and 'hut' or 'place', 42, 640)
      g:rect(76, 592, 1, 98, { fill = true })
      U.bold(88, 590, Town.name(t), 22)
      U.text(88, 620, S.F(L('{1}, жителей {2}', '{1}, {2} people'), Town.class(t), pop), 17)
      if id == here.id then
        U.text(88, 644, L('Вы здесь', 'You are here'), 17)
        push(g, 316, 596, 146, 90, L('В город', 'Into town'), function() U.home('place') end, true)
      else
        local mins = W.reach(here.id)[id]
        U.text(88, 644, mins and S.F(L('Дорога: {1}', 'The way: {1}'), S.span(mins)) or L('Дороги нет', 'No road'), 17)
        if Town.rail(t) then U.text(88, 666, L('Железная дорога', 'On the railway'), 16) end
        push(g, 316, 596, 146, 90, L('В путь', 'Set out'), function() U.go('trip', id) end, true)
      end
    else
      local c = W.raw(sel)
      M.pic(g, (c == 's' or c == 'l') and 'sea' or c == 'm' and 'peak' or 'pine', 42, 640)
      g:rect(76, 592, 1, 98, { fill = true })
      U.bold(88, 590, S.T(LAND[c]), 22)
      U.text(88, 620, L('Здесь никто не живёт.', 'Nobody lives here.'), 17)
      U.text(88, 644, L('Нажмите на город, чтобы узнать дорогу.', 'Tap a town to learn the way.'), 16)
    end
  end
  return { { 'img', 0, picture } }
end

-- The way to a town: every road out of here that leads there, by every way of going
scr.trip = function(to)
  local st, h, t = S.st, S.st.hero, Hero.town()
  local goal = st.towns[to]
  local b = { { 'h', S.F(L('Путь: {1}', 'The way to {1}'), Town.name(goal)) } }
  if to == t.id then b[#b + 1] = { 't', L('Вы уже здесь.', 'You are here already.') }; return b end
  local path = W.route(t.id, to)
  if not path then b[#b + 1] = { 't', L('Туда нет дороги.', 'There is no road there.') }; return b end
  local via, km, at = {}, 0, t.id
  for _, r in ipairs(path.legs) do
    at = r[1] == at and r[2] or r[1]
    km = km + r[3]
    if at ~= to then via[#via + 1] = Town.name(st.towns[at]) end
  end
  b[#b + 1] = { 't', S.F(L('{1}, жителей {2}. Дорога {3} км, самое быстрое {4}.', '{1}, {2} people. {3} km by road, {4} at the quickest.'), S.cap(Town.class(goal)), Town.pop(goal), km, S.span(path.mins))
    .. (#via > 0 and ' ' .. S.F(L('Путь лежит через: {1}.', 'The way lies through: {1}.'), table.concat(via, ', ')) or '') }
  local nextId = path.first
  local road = path.legs[1]
  if #via > 0 then b[#b + 1] = { 't', S.F(L('Сначала до места {1}, {2} км:', 'First to {1}, {2} km:'), Town.name(st.towns[nextId]), road[3]) } end
  for _, mode in ipairs(W.MODES) do
    local mins, fare = W.leg(road, mode)
    if mins then
      b[#b + 1] = button('go', nil, { to = nextId, mode = mode }, S.cap(S.T(mode.name)), S.span(mins) .. (fare > 0 and ' · ' .. S.money(fare) or ''),
        function() M.sel = goal.cells[1]; arrived(road) end)
    end
  end
  b[#b + 1] = { 's', L('Пешком и на подводе можно всегда. Автобус ходит между автостанциями, поезд — между вокзалами.',
    'You can always walk or take a cart. A bus runs between bus stations, a train between railway stations.') }
  return b
end

-- The town from above. A tap on a building tells what it is; the door leads to what can be done there
local sel, ward = nil, 1
local NAMED = { townhall = 1, station = 1, hospital = 1, market = 1, church = 1 }
local COND = { [0] = {'руины','ruins'}, {'всё убито','wrecked'}, {'ветхое','very poor'}, {'ветхое','very poor'}, {'запущено','run down'}, {'запущено','run down'},
  {'сносное','fair'}, {'сносное','fair'}, {'хорошее','good'}, {'хорошее','good'}, {'как новое','as new'} }
local WARD = { {'Центр','Centre'}, {'Посад','Suburb'}, {'Слобода','Quarter'}, {'Выселки','Outskirts'} }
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
  if not k then return L('Пустой участок', 'An empty plot'), S.F(L('Земля свободна. Участок стоит {1}.', 'The land is free. The plot costs {1}.'), S.money(Town.land(t))) end
  local stage, cond = Town.stageOf(p), Town.condOf(p)
  if cond == 0 then return L('Руины: ', 'Ruins: ') .. S.lower(S.T(k.name)), L('Стены без крыши. Их можно только снести и построить на этом месте новое.', 'Walls without a roof. They can only be pulled down to build anew.') end
  local s
  if stage == 1 then s = S.F(L('Строится, осталось недель: {1}.', 'Being built, weeks left: {1}.'), Town.numOf(p))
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
  if ward > nd then ward = 1 end
  if sel and (sel < (ward - 1) * 36 + 1 or sel > ward * 36) then sel = nil end
  local function picture(g)
    -- the districts and the list
    local names = { L('Центр', 'Centre'), L('Посад', 'Suburb'), L('Слобода', 'Quarter'), L('Выселки', 'Outskirts') }
    local n = nd + 1
    local bw = (464 - (n - 1) * 6) // n
    for d = 1, n do
      local x = 8 + (d - 1) * (bw + 6)
      local label = d <= nd and names[d] or L('Списком', 'As a list')
      U.btn(x, 88, bw, 33, label, d <= nd and function() ward = d; sel = nil end or function() U.go('city') end, false, d == ward)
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
      for k = 1, math.min(#lines, 7) do U.text(20, 542 + (k - 1) * 21, lines[k], 17) end
      U.hit(8, 534, 464, 166, function() end)
      return
    end
    if sel then
      local name, line = plotLine(t, sel)
      U.bold(16, 536, name, 22)
      local lines = U.wrap(line, 17, 448)
      for k = 1, math.min(#lines, 3) do U.text(16, 566 + (k - 1) * 21, lines[k], 17) end
      local k, p = Town.at(t, sel)
      local at = sel -- the buttons keep the plot they were drawn for
      local open = k and Town.isOpen(t, sel)
      push(g, 12, 644, 224, 52, open and L('Войти', 'Go in') or L('Подробнее', 'More'), function() U.go('spot', at) end, true)
      if open and k.jobs > 0 then push(g, 244, 644, 224, 52, L('Работа здесь', 'Work here'), function() U.go('work') end)
      elseif open and k.cap > 0 then push(g, 244, 644, 224, 52, L('Жильё', 'Homes'), function() U.go('home') end)
      elseif not k or Town.condOf(p) == 0 then push(g, 244, 644, 224, 52, L('Строить здесь', 'Build here'), function() U.go('spot', at) end) end
    else
      U.bold(16, 536, Town.name(t) .. ', ' .. Town.class(t), 22)
      U.text(16, 566, W.natName(W.natOf(t)) .. (t.cap and L(', столица', ', the capital') or '') .. S.F(L('. Жителей {1}.', '. {1} people.'), Town.pop(t)), 17)
      U.text(16, 590, L('Нажмите на здание или участок.', 'Tap a building or a plot.'), 16)
      push(g, 12, 644, 224, 52, L('Дом и ночлег', 'Home and bed'), function() U.go('home') end, true)
      push(g, 244, 644, 224, 52, L('Работа', 'Work'), function() U.go('work') end)
    end
  end
  return { { 'img', 0, picture } }
end

-- the picture of a district is long work: it is done between two frames, with a word on the screen meanwhile
U.heavy.place = function()
  local t = Hero.town()
  if ward > #t.cells then ward = 1 end
  if Art.stale(t, ward) then return function() Art.ready(t, ward) end, L('Рисую город…', 'Drawing the town…') end
end

-- Inside a building: everything that can be done at this very place
-- What can be done about a building as property: buy, sell, mend, build on the land
local function deeds(b, t, i)
  local h = S.st.hero
  local k, p = Town.at(t, i)
  local back = function() end
  if not k or Town.condOf(p) == 0 then
    if not k or Town.ownerOf(p) ~= 1 then
      for _, id in ipairs{ 'hut', 'house' } do
        local kk = K.list[K.by[id]]
        b[#b + 1] = button('build_home', nil, { id, i }, L('Построить здесь: ', 'Build here: ') .. S.lower(S.T(kk.name)), S.money(Town.cost(t, kk) + Town.land(t)))
        onCredit(b, 'h', Town.cost(t, kk) + Town.land(t), 'build_home', { id, i })
      end
    end
    return
  end
  local own = Town.ownerOf(p)
  local live = h.home and h.home.town == t.id and h.home.plot == i
  if own == 2 then
    b[#b + 1] = { 'r', L('Доход', 'Income'), live and L('вы живёте здесь сами', 'you live here yourself') or S.money(Town.yield(t, i)) .. L(' в нед.', ' a week') }
    if Town.condOf(p) < 10 then b[#b + 1] = { 'b', L('Ремонт', 'Repair'), function() U.go('repair', { t = t.id, i = i }) end } end
    if not live then b[#b + 1] = button('sell', nil, i, nil, S.money(Town.price(t, i) * 4 // 5)) end
    if k.cap > 0 and not live and Town.isOpen(t, i) then b[#b + 1] = button('move_in', nil, i) end
  elseif own == 0 and Town.stageOf(p) ~= 1 then
    b[#b + 1] = { 'r', L('Цена', 'Price'), S.money(Town.price(t, i)) }
    if k.cap > 0 and Town.isOpen(t, i) then
      b[#b + 1] = button('rent', nil, i, L('Снять здесь жильё', 'Rent a room here'), S.money(Town.rent(t, k, i)) .. L(' в нед.', ' a week'))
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
  local b = { { 'h', name }, { 't', WARD[(i - 1) // 36 + 1] and S.T(WARD[(i - 1) // 36 + 1]) .. '. ' .. line or line } }
  local k, p = Town.at(t, i)
  if k and Town.condOf(p) == 0 then b[#b + 1] = { 'note', ruinTale(t, i, k) } end
  local n = #b
  if k and Town.isOpen(t, i) then
    for _, a in ipairs(A.list) do
      if a.tag and A.place(a, i) == i then
        if a.id == 'put' or a.id == 'take' then
          local have = a.id == 'put' and h.cash or h.bank
          for _, sum in ipairs{ 100, 500, 2000, have } do
            if sum > 0 and sum <= have and (sum ~= have or (sum ~= 100 and sum ~= 500 and sum ~= 2000)) then b[#b + 1] = button(a, i, sum, S.T(a.name) .. ': ' .. S.money(sum)) end
          end
        elseif a.id == 'letter' then b[#b + 1] = { 'b', S.T(a.name), function() U.go('people') end }
        elseif a.id == 'build_home' then b[#b + 1] = { 'b', S.T(a.name), function() U.go('home') end }
        else b[#b + 1] = button(a, i) end
      end
    end
    if h.job and h.job.town == t.id and h.job.plot == i then b[#b + 1] = button('shift') end
    for _, v in ipairs(Hero.vacancies(t)) do
      if v.plot == i then b[#b + 1] = button('apply', nil, v, L('Попроситься: ', 'Ask for the post: ') .. S.T(K.tier[v.tier].name), S.money(Hero.pay(t, v.tier)) .. L(' в нед.', ' a week')) end
    end
  end
  deeds(b, t, i)
  for _, fn in ipairs(U.spotMore) do fn(b, t, i) end
  if #b == n then b[#b + 1] = { 's', L('Вам здесь сейчас нечего делать.', 'There is nothing for you to do here now.') } end
  b[#b + 1] = { 'b', L('Показать на плане города', 'Show on the town plan'), function() ward, sel = (i - 1) // 36 + 1, i; U.home('place') end }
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
      local d = (i - 1) // 36 + 1
      if d ~= last then last = d; b[#b + 1] = { 'gap', 6 }; b[#b + 1] = { 's', S.T(WARD[d]) } end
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
scr.hero = function()
  local st, h, t = S.st, S.st.hero, Hero.town()
  -- the name, the trade and the face, then the tabs, as the old page had them
  local b = { { 'img', 74, function(g, x, y)
    U.bold(x, y + 2, Hero.name(h) .. ', ' .. Hero.age(), 24)
    U.text(x, y + 38, S.cap(Hero.post(h) or L('без работы', 'no work')), 18)
    if h.look and S.Face then
      S.Face.draw(g, 404, y - 2, 0.62, h.look, Hero.age())
      U.hit(400, y - 2, 70, 74, function() U.go('face') end)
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
    b[#b + 1] = { 'b', L('Внешность', 'Looks'), function() U.go('face') end }
    return b
  elseif heroTab == 3 and scr.tree then
    local f = scr.tree()
    for k = 2, #f do b[#b + 1] = f[k] end
    b[#b + 1] = { 'b', L('Семья: все дела', 'The family: everything'), function() U.go('family') end }
    return b
  elseif heroTab == 4 then
    local f = scr.fate()
    for k = 3, #f do b[#b + 1] = f[k] end
    if #f < 3 then b[#b + 1] = { 't', L('Жизнь без сюжета.', 'A life without a story.') } end
    return b
  end
  local job = h.job
  b[#b + 1] = { 'b', L('Работа: ', 'Work: ') .. (job and S.T(Town.at(st.towns[job.town], job.plot).name) .. ', ' .. S.T(K.tier[job.tier].name)
    .. (job.town ~= t.id and ' (' .. Town.name(st.towns[job.town]) .. ')' or '') or L('нет', 'none')), function() U.go('work') end,
    job and S.money(Hero.pay(st.towns[job.town], job.tier)) .. L(' в нед.', ' a week') or nil }
  local home = h.home
  b[#b + 1] = { 'b', L('Жильё: ', 'Home: ') .. (home and S.T(Town.at(st.towns[home.town], home.plot).name)
    .. (home.kin and L(', у родителей', ', with your parents') or home.own and L(', свой', ', your own') or '')
    .. (home.town ~= t.id and ' (' .. Town.name(st.towns[home.town]) .. ')' or '') or L('нет', 'none')), function() U.go('home') end }
  b[#b + 1] = { 'gap', 6 }
  b[#b + 1] = { 'bar', L('Здоровье', 'Health'), h.health }
  b[#b + 1] = { 'bar', L('Силы', 'Strength'), h.energy }
  b[#b + 1] = { 'bar', L('Сытость', 'Fed'), h.food }
  b[#b + 1] = { 'bar', L('Настроение', 'Spirits'), h.mood }
  b[#b + 1] = { 'bar', L('Чистота', 'Clean'), h.clean }
  b[#b + 1] = { 'gap', 4 }
  b[#b + 1] = { 'r', L('Деньги', 'Money'), S.money(h.cash) .. (h.bank > 0 and L(', в банке ', ', in the bank ') .. S.money(h.bank) or '') }
  b[#b + 1] = { 'r', L('Еды в запасе', 'Food in store'), S.F(L('на {1} дн.', 'for {1} days'), h.stock // 2) }
  if h.ill then b[#b + 1] = { 't', h.ill.sev == 2 and L('Вы тяжело больны. Нужна больница.', 'You are gravely ill. You need a hospital.') or L('Вы больны. Отлежитесь дома или сходите к врачу.', 'You are ill. Rest at home or see a doctor.') } end
  if h.clean < 30 then b[#b + 1] = { 's', L('Вы грязны: на работу в таком виде берут неохотно.', 'You are dirty: nobody is eager to hire you like this.') } end
  b[#b + 1] = { 'gap', 4 }
  if home and home.town == t.id then b[#b + 1] = button('sleep_home')
  else b[#b + 1] = { 'b', L('Ночлег', 'A bed for the night'), function() U.go('home') end } end
  return b
end

-- Affairs: everything to do, by kind
-- Where a button that a later module adds to Affairs stands (U.dealsMore): by the screen it opens
-- the affairs, sorted into groups under small headings: a page break may fall between them, so a list never runs off
-- the screen. Whatever a module adds (U.dealsMore) goes to the group named here, the town's when not named
local DEAL_GROUP = { shop = 1, bag = 1, gigs = 1, week_plan = 1,
  dares = 2, dream = 2, opus = 2, estates = 2, family = 2, friend = 2, foe = 2, self = 2, body = 2, aims = 2, clan = 2,
  bank = 3, stock = 3, biz = 3, ads = 3, press_man = 3,
  street = 5, under = 5, ring = 5, band = 5, front = 5 }
local DEAL_HEAD = { {'Каждый день', 'Every day'}, {'Дом, семья, люди', 'Home, family, people'}, {'Деньги и своё дело', 'Money and business'},
  {'Город и власть', 'The town and power'}, {'Улица, служба, риск', 'Street, service, risk'} }
scr.deals = function(arg)
  local b = { { 'h', L('Дела', 'Affairs') } }
  local gs = { { 'g', { L('Работа', 'Work'), function() U.go('work') end } },
    { 'g', { L('Дом и ночлег', 'Home and bed'), function() U.go('home') end }, { L('Люди', 'People'), function() U.go('people') end } },
    { 'g' }, { 'g', { L('Город', 'The town'), function() U.go('city') end } }, { 'g' } }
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

scr.journal = function()
  local b = { { 'h', L('Дневник', 'Journal') } }
  for _, n in ipairs(S.st.news) do
    local d = n[1]
    b[#b + 1] = { 's', (d % 28 + 1) .. '.' .. string.format('%02d', d % 336 // 28 + 1) .. '.' .. (S.st.y0 + d // 336) }
    b[#b + 1] = { 't', S.newsText(n) }
  end
  if #S.st.news == 0 then b[#b + 1] = { 't', L('Пока ничего не случилось.', 'Nothing has happened yet.') } end
  return b
end

scr.menu = function()
  local mem = S.memKB() * 1024
  return { { 'h', L('Меню', 'Menu') },
    { 'b', S.ru and 'English' or 'Русский', function() S.setLang(not S.ru) end },
    { 'b', L('Сохранить', 'Save'), function() S.note(S.save() and L('Сохранено.', 'Saved.') or L('Не удалось сохранить.', 'Could not save.')) end },
    { 'b', L('Начать другую жизнь', 'Begin another life'), function() U.go('creator') end },
    { 'gap', 10 }, { 'r', L('Версия', 'Version'), S.ver }, { 'r', L('Память', 'Memory'), string.format('%d', mem // 1024) .. L(' КБ', ' KB') },
    { 'r', L('Тексты', 'Texts'), tostring(S.bankMode or '-') }, { 'r', L('Возраст', 'Age'), tostring(Hero.age()) } }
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
