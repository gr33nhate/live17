-- Buildings that are not homes, from the inside: every kind has a plan of floors and rooms, as houses do (75_house),
-- drawn cut open with the marks of its wear. The hero-mayor looks after the town's own buildings from their card:
-- an urgent repair up to the condition the mayor picks (the treasury pays a step every week, the condition rises a
-- step every two weeks), or pulling the building down. Without money for upkeep in the budget the town's buildings
-- wear faster (30_town Town.year, 86_civic C.keep).
-- t.rp = { [plot] = { target condition, weeks done on the current step } }
local S = Sim
local L, T, Town, U, K = S.L, S.T, S.Town, S.U, S.K
local clamp, max, min, hash = S.clamp, math.max, math.min, S.hash
local Hall = {}
S.Hall = Hall

-- rooms by letter
local ROOM = S.data({
  A = {'Зал','Hall'}, B = {'Кабинет','Office'}, C = {'Архив','Archive'}, D = {'Приёмная','Front room'}, E = {'Кухня','Kitchen'},
  F = {'Склад','Store'}, G = {'Цех','Shop floor'}, H = {'Палата','Ward'}, I = {'Операционная','Surgery'}, J = {'Класс','Classroom'},
  K = {'Камера','Cell'}, L = {'Дежурная','Duty room'}, M = {'Гараж','Garage'}, N = {'Касса','Cash desk'}, O = {'Хранилище','Vault'},
  P = {'Торговый зал','Sales floor'}, Q = {'Номера','Rooms'}, R = {'Парилка','Steam room'}, S = {'Раздевалка','Changing room'},
  T = {'Алтарь','Altar'}, U = {'Колокольня','Bell tower'}, V = {'Сцена','Stage'}, W = {'Гримёрные','Dressing rooms'},
  X = {'Читальня','Reading room'}, Y = {'Книги','Stacks'}, Z = {'Лаборатория','Laboratory'}, a = {'Аудитория','Lecture hall'},
  b = {'Сортировка','Sorting'}, c = {'Зал суда','Courtroom'}, d = {'Типография','Press room'}, e = {'Редакция','Newsroom'},
  f = {'Перрон','Platform'}, g = {'Зал ожидания','Waiting hall'}, h = {'Контора','Counting house'}, i = {'Котельная','Boiler room'},
  j = {'Амбар','Barn'}, k = {'Хлев','Byre'}, l = {'Сарай','Shed'}, m = {'Пилорама','Saw shed'}, n = {'Забой','Coal face'},
  o = {'Подъёмник','Pit head'}, p = {'Причал','Jetty'}, q = {'Аптека','Dispensary'}, r = {'Буфет','Buffet'}, s = {'Трибуны','Stands'},
  t = {'Поле','Pitch'}, u = {'Беседка','Pavilion'}, v = {'Аллея','Walk'}, w = {'Каланча','Watch tower'}, y = {'Кинозал','Auditorium'},
  z = {'Будка механика','Projection room'},
})
-- floors from the ground up
local PLAN = {
  farm = { 'jkl' }, fishery = { 'pFl' }, sawmill = { 'mFh' }, mine = { 'onF', 'h' }, workshop = { 'GF', 'B' },
  factory = { 'GGF', 'Bhi' }, plant = { 'GGGF', 'GGi', 'BhC' }, market = { 'PPN' }, shop = { 'PF' }, store = { 'PPN', 'PPF', 'Bh' },
  tavern = { 'AEF', 'Q' }, cafe = { 'AE' }, restaurant = { 'AAE', 'B' }, inn = { 'AEN', 'QQ' }, bank = { 'DNO', 'BC' }, bath = { 'SRi' },
  church = { 'AT', 'U' }, club = { 'AVr' }, cinema = { 'yyN', 'z' }, theatre = { 'yyV', 'WWB' }, library = { 'XY', 'YB' },
  stadium = { 'tts', 'SB' }, park = { 'vuv' }, school = { 'JJE', 'JB' }, college = { 'JJZ', 'aaB' }, university = { 'aaZ', 'XYC', 'BBD' },
  clinic = { 'DHq' }, hospital = { 'DHHI', 'HHHq', 'BC' }, pharmacy = { 'qF', 'Z' }, townhall = { 'DNC', 'ABB' }, post = { 'NbF', 'B' },
  police = { 'LKK', 'BC' }, fire = { 'MMi', 'Aw' }, court = { 'DcC', 'BB' }, paper = { 'ded', 'eB' }, station = { 'fgN', 'gr', 'B' },
  depot = { 'MgN' }, port = { 'pFN', 'B' },
}
function Hall.has(k) return PLAN[k.id] ~= nil end

-- ---------------------------------------------------------------- the picture
local function cut(g, x, y, w, k, i, cond, tall)
  local floors = PLAN[k.id]
  local n = #floors
  local fh = min(70, (tall - 46) // n)
  local base = y + tall - 8
  local wide = 0
  for f = 1, n do wide = max(wide, #floors[f]) end
  local cw = min(150, (w - 20) // wide)
  local x0 = x + (w - wide * cw) // 2
  for f = 1, n do
    local row = floors[f]
    local yy = base - f * fh
    local xf = x0 + (wide - #row) * cw // 2
    for c = 1, #row do
      local rx = xf + (c - 1) * cw
      g:rect(rx, yy, cw + 1, fh + 1)
      local name = T(ROOM:get(row:sub(c, c)))
      local sz = U.width(name, 15) <= cw - 8 and 15 or 12
      U.text(rx + (cw - U.width(name, sz)) // 2, yy + fh // 2 - sz // 2 - 2, name, sz)
    end
    if f == 1 then U.fill(xf + cw // 2 - 6, base - 22, 12, 22) end
  end
  -- the roof over the top floor
  local top = floors[n]
  local xt = x0 + (wide - #top) * cw // 2
  local yt = base - n * fh
  g:polyline({ xt - 8, yt, xt + #top * cw // 2, yt - 30, xt + #top * cw + 8, yt })
  g:line(x + 4, base, x + w - 4, base)
  -- the wear: a crack for every step below new, always in the same places
  local seed = hash(S.st.seed, i, k.id == 'church' and 1 or 2, 9801)
  for q = 1, 10 - cond do
    local f = (seed + q * 7) % n + 1
    local row = floors[f]
    local c = (seed // 3 + q * 5) % #row + 1
    local rx = x0 + (wide - #row) * cw // 2 + (c - 1) * cw
    -- near a wall or a corner, clear of the room's name in the middle
    local cx = (seed + q) % 2 == 0 and rx + 4 + (seed + q * 13) % 10 or rx + cw - 16 - (seed + q * 13) % 10
    local cy = base - f * fh + 3 + (seed + q * 11) % 2 * max(0, fh - 24)
    g:polyline({ cx, cy, cx + 5, cy + 6, cx + 2, cy + 11, cx + 8, cy + 18 })
  end
end

-- ---------------------------------------------------------------- repair and pulling down
local function mayorHere(t)
  local of = S.st.civ and S.st.civ.of
  return of and of.c == t.id and S.st.hero.town == t.id and of
end
local function stepCost(k) return max(300, K.cost(k) // 15) end
local function townOwns(p) return Town.ownerOf(p) == 1 end
-- what the mayor may mend at the town's cost: its own buildings, and the church, which the whole town goes to
local function mends(k, p) return townOwns(p) or k.id == 'church' and Town.ownerOf(p) ~= 2 end
S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  for _, t in ipairs(st.towns) do
    if t.rp then
      for i, r in pairs(t.rp) do
        local k, p = Town.at(t, i)
        local cond = p and Town.condOf(p) or 0
        if not k or cond == 0 or cond >= r[1] or Town.stageOf(p) ~= 0 then t.rp[i] = nil
        else
          -- the builders are paid by the week; two paid weeks make a step of the condition
          local pay = stepCost(k) // 2
          if t.gov >= pay then
            S.pay({ t.id, 'gov' }, { t.id, 'folk' }, pay, 'repair')
            r[2] = r[2] + 1
            if r[2] >= 2 then
              r[2] = 0
              t.plots[i] = Town.setCond(t.plots[i], cond + 1)
              Town.touch(t)
              if cond + 1 >= r[1] then
                t.rp[i] = nil
                S.news({ 'Ремонт закончен: {1}, состояние {2}/10.', 'The repair is done: {1}, condition {2}/10.' }, t.id, k.name, cond + 1)
              end
            end
          end
        end
      end
      if not next(t.rp) then t.rp = nil end
    end
  end
end)
local function raze(t, i, k)
  local of = mayorHere(t)
  local cost = max(500, K.cost(k) // 10)
  if t.gov < cost then S.note(L('В казне не хватает денег на снос.', 'The treasury lacks the money to pull it down.')); return end
  if Town.condOf(t.plots[i]) > 0 then Town.close(t, i, 'razed') end
  S.pay({ t.id, 'gov' }, 'world', cost, 'build')
  t.plots[i] = 0
  if t.rp then t.rp[i] = nil end
  Town.touch(t)
  -- people miss a school, a hospital or a church; a ruin or an idle hall nobody misses
  local dear = k.cat == 'care' or k.id == 'church' or k.id == 'park'
  if of then of.appr = clamp(of.appr - (dear and 6 or 1), 0, 100) end
  S.news({ '{1}: по решению мэра снесли здание — {2}.', '{1}: by the mayor\'s decision a building was pulled down — {2}.' }, t.id, Town.pair(t), k.name)
  S.note(S.F(L('Здание снесено. Участок свободен. Одобрение {1}%.', 'The building is down. The plot is free. Approval {1}%.'), of and of.appr or 0))
  local top = U.stack[#U.stack]
  if top and top[1] == 'hall' then U.back() end
end

-- ---------------------------------------------------------------- the screen of a building from inside
local function gone() return { { 'h', L('Здания больше нет', 'The building is gone') } } end
U.screens.hall = function(a)
  local st = S.st
  if not (a and a.t and st.towns[a.t]) then return gone() end
  local t = st.towns[a.t]
  local i = a.i
  local k, p = Town.at(t, i)
  if not k or not PLAN[k.id] or Town.condOf(p) == 0 then return { { 'h', L('Здания больше нет', 'The building is gone') } } end
  local cond = Town.condOf(p)
  local b = { { 'h', T(k.name) } }
  b[#b + 1] = { 's', Town.name(t) .. ' · ' .. (Town.ownerOf(p) == 1 and L('здание города', 'the town\'s building') or Town.ownerOf(p) == 2 and L('ваше', 'yours') or L('частное', 'private'))
    .. L(' · состояние ', ' · condition ') .. cond .. '/10' }
  local tall = #PLAN[k.id] * 70 + 50
  b[#b + 1] = { 'img', tall, function(g, x, y, w) cut(g, x, y, w, k, i, cond, tall) end }
  local keep, line
  if k.pub and S.Civic and S.Civic.keep then keep, line = S.Civic.keep(t, k) end
  if keep then
    b[#b + 1] = { 's', S.F(L('Содержание — из статьи «{1}», {2}% от обычного. ', 'Upkeep comes from the line "{1}", {2}% of the usual. '), line, keep)
      .. (keep < 100 and L('Денег мало: здание ветшает быстрее, и само его не чинят.', 'Money is short: the building wears faster and nobody mends it.')
        or keep > 100 and L('Денег вдоволь: здание ветшает медленнее.', 'Money is plenty: the building wears more slowly.') or L('Здание ветшает как обычно и понемногу чинится.', 'The building wears as usual and is mended now and then.')) }
  elseif k.pub then b[#b + 1] = { 's', L('Содержит город: когда в казне есть деньги, понемногу чинят.', 'The town keeps it: when the treasury has money, it is mended now and then.') } end
  b[#b + 1] = { 's', cond >= 8 and L('Крепкое, недавно чинили.', 'Sound, mended not long ago.') or cond >= 5 and L('Видно, что старое, но держится.', 'Old, you can see, but holding up.')
    or cond >= 3 and L('Трещины в стенах, течёт крыша.', 'Cracks in the walls, the roof leaks.') or L('Еле стоит: ещё немного, и закроют.', 'Barely standing: a little more and it will be shut.') }
  local r = t.rp and t.rp[i]
  if r then b[#b + 1] = { 'note', S.F(L('Идёт ремонт до {1}/10: ступень в две недели, {2} в неделю из казны.', 'Repair under way to {1}/10: a step every two weeks, {2} a week from the treasury.'), r[1], S.money(stepCost(k) // 2)) } end
  local of = mayorHere(t)
  if of and mends(k, p) and Town.stageOf(p) == 0 then
    b[#b + 1] = { 'h', L('Распоряжения мэра', 'The mayor\'s orders') }
    if cond < 10 then
      b[#b + 1] = { 's', S.F(L('Срочный ремонт: выберите, до какого состояния чинить. Каждая ступень — {1} и две недели работы; казна платит понедельно.', 'Urgent repair: pick the condition to mend it up to. Each step costs {1} and two weeks of work; the treasury pays by the week.'), S.money(stepCost(k))) }
      local row = { 'g' }
      for v = cond + 1, 10 do
        row[#row + 1] = { S.F(L('до {1} · {2}', 'to {1} · {2}'), v, S.money(stepCost(k) * (v - cond))), function()
          t.rp = t.rp or {}
          t.rp[i] = { v, 0 }
          S.note(S.F(L('Ремонт заказан: до {1}/10, около {2} нед.', 'Repair ordered: up to {1}/10, about {2} weeks.'), v, (v - cond) * 2))
        end, r and r[1] == v }
      end
      b[#b + 1] = row
      if r then b[#b + 1] = { 'b', L('Остановить ремонт', 'Stop the repair'), function() t.rp[i] = nil; if not next(t.rp) then t.rp = nil end end } end
    end
    if townOwns(p) then b[#b + 1] = { 'b', S.F(L('Снести здание · {1}', 'Pull it down · {1}'), S.money(max(500, K.cost(k) // 10))), function() U.go('hall_raze', a) end }
    else b[#b + 1] = { 's', L('Здание не городское: чинить за счёт казны можно, сносить нельзя.', 'Not the town\'s building: the treasury may mend it but not pull it down.') } end
  end
  return b
end
U.screens.hall_raze = function(a)
  if not (a and a.t and S.st.towns[a.t]) then return gone() end
  local t = S.st.towns[a.t]
  local k = Town.at(t, a.i)
  if not k then return { { 'h', L('Здания больше нет', 'The building is gone') } } end
  local dear = k.cat == 'care' or k.id == 'church' or k.id == 'park'
  return { { 'h', S.F(L('Снести: {1}?', 'Pull down: {1}?'), T(k.name)) },
    { 't', L('Здание разберут, участок станет пустым: на нём можно будет построить другое. Кто здесь работал, останется без места.', 'The building will be taken down and the plot left empty: something else can be built there. Those who worked here lose their place.')
      .. (dear and L(' Люди будут недовольны: это здание им нужно.', ' People will be unhappy: they need this building.') or '') },
    { 'b', L('Да, снести', 'Yes, pull it down'), function() U.back(); raze(t, a.i, k) end },
    { 'b', L('Нет', 'No'), function() U.back() end } }
end
U.spotMore[#U.spotMore + 1] = function(b, t, i)
  local k, p = Town.at(t, i)
  if not k then return end
  if Town.condOf(p) == 0 then
    -- a ruin of the town's can be cleared by the mayor
    if mayorHere(t) and Town.ownerOf(p) ~= 2 then
      b[#b + 1] = { 'b', S.F(L('Расчистить развалины · {1}', 'Clear the ruin · {1}'), S.money(max(500, K.cost(k) // 10))), function() U.go('hall_raze', { t = t.id, i = i }) end }
    end
    return
  end
  if PLAN[k.id] and Town.stageOf(p) ~= 1 then
    b[#b + 1] = { 'b', mayorHere(t) and mends(k, p) and L('Здание изнутри: ремонт и снос', 'Inside: repair and pulling down') or L('Здание изнутри', 'The building inside'), function() U.go('hall', { t = t.id, i = i }) end }
  end
end
