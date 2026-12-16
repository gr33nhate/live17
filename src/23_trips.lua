-- 23_trips.lua: the employer sends the hero to other towns (another plant, courses, a trade fair, an audit),
-- an owner takes goods to a fair, people are met on the road, and small things happen at work
local V = App.V
local Scene, Jobs, Transit, Week = V.Scene, V.Jobs, V.Transit, V.Week
if not (Scene and Jobs and Transit) then return end
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Hero = V.World, V.Civic, V.Know, V.Hero
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

-- cur = { c = town, h = home town, k = kind, s = first day, e = last day, p = points, n = points needed,
--         d = day of the last thing done, u = things done already, f = own firm, m = money a day }
local Trip = { cur = nil, next = 21, no = 0, road = 0, work = 14, count = 0 }
V.Trip = Trip
function Trip.away() local c = Trip.cur; return c ~= nil and W.S(V.hero) == c.c end
function Trip.hotel(cid) local c = Trip.cur; if V.Runs and V.Runs.cur and V.Runs.cur.at and cid == V.Runs.cur.to then return true end; return c ~= nil and cid ~= nil and cid == c.c and now() <= c.e + 1 end
local function left() local c = Trip.cur; return c and max(0, c.e - now()) or 0 end

-- ---------------------------------------------------------------- what they are sent for
local KIND = {
  work = { {'на другой завод','to another plant'}, {'Там пускают новый цех, и нужен человек, который уже видел такое живым.','They are starting a new shop and need someone who has seen one run.'}, 5 },
  study = { {'на курсы','on a course'}, {'Учат новому делу, кормят в столовой и в конце ставят отметку.','They teach new methods, feed you in a canteen and give a mark at the end.'}, 8 },
  fair = { {'на выставку','to a trade fair'}, {'Павильоны, оркестр и люди с карточками. Надо показать товар и присмотреть чужое.','Pavilions, a band and people with cards. Show the goods and look at what others have.'}, 4 },
  audit = { {'с проверкой','on an inspection'}, {'В тамошних бумагах концы не сходятся с концами. Разберитесь тихо.','The papers there do not add up. Sort it out quietly.'}, 5 },
  aid = { {'на помощь','to help out'}, {'Там не хватает рук: больных много, врачей мало.','They are short of hands: many sick and few doctors.'}, 6 },
}
Trip.KIND = KIND
local TRACK = { eng = { 'work', 'study', 'fair' }, mgr = { 'work', 'fair', 'audit', 'study' }, fin = { 'audit', 'study' }, med = { 'aid', 'study' }, edu = { 'study', 'fair' }, law = { 'audit' },
  press = { 'fair', 'audit' }, gov = { 'audit', 'study' }, trade = { 'fair' }, work = { 'work', 'fair' }, trd = { 'work', 'study' } }

-- what can be done there: name, hours, energy, points, stat (0 = no luck needed), good effect, good text, bad effect, bad text, kinds
local ACT = {
  { {'Разобрать чужой станок по винтику','Take their machine apart'}, 4, 22, 3, 4, { craft = 2 }, {'Одна деталь осталась лишней. Станок пошёл быстрее.','One part was left over. The machine runs faster.'}, { stress = 6 }, {'Лишних деталей осталось семь. Вечером собирали всем цехом.','Seven parts were left over. The whole shop put it back by evening.'}, 'work' },
  { {'Чай с местными мастерами','Tea with the local foremen'}, 2, 6, 2, 5, 'pal', {'К третьему стакану вам рассказали то, чего нет в чертежах.','By the third glass they told you what the drawings leave out.'}, { mood = 4 }, {'Говорили о рыбалке. Тоже полезно.','They talked about fishing. Useful too.'}, 'work' },
  { {'Остаться на ночную смену','Stay for the night shift'}, 6, 34, 3, 0, { stress = 8 }, {'Ночью завод честнее. Вы нашли, где теряется пар.','A plant is more honest at night. You found where the steam escapes.'}, nil, nil, 'work' },
  { {'Спор с главным инженером','Argue with the chief engineer'}, 2, 10, 4, 4, { fame = 2, mood = 6 }, {'Он снял очки, протёр, надел и сказал: «Делайте».','He took off his glasses, wiped them and said: "Do it."'}, { stress = 10, p = -1 }, {'Прав оказался он. Об этом узнали все три смены.','He was right. All three shifts heard about it.'}, 'work' },
  { {'Записать всё, что говорят','Write everything down'}, 5, 14, 2, 0, { craft = 2 }, {'Тетрадь кончилась, дальше писали на манжете.','The notebook ran out, so you went on writing on your cuff.'}, nil, nil, 'study' },
  { {'Вечер в читальном зале','An evening in the reading room'}, 4, 12, 2, 4, { craft = 2 }, {'Нужная книга стояла не там. Зато рядом нашлась лучше.','The right book was in the wrong place. A better one stood next to it.'}, { energy = -4 }, {'Вы уснули на оглавлении. Библиотекарь укрыла вас газетой.','You fell asleep on the contents page. The librarian covered you with a newspaper.'}, 'study' },
  { {'Задать вопрос профессору','Ask the professor a question'}, 1, 6, 3, 4, { fame = 1, mood = 6 }, {'Профессор помолчал и сказал: «Вот это и есть тема».','The professor paused and said: "Now that is the subject."'}, { stress = 6 }, {'Ответ был на странице четыре. Все уже были на девяностой.','The answer was on page four. Everybody else was on page ninety.'}, 'study' },
  { {'Помочь соседу по парте','Help the one at the next desk'}, 3, 8, 2, 5, 'pal', {'Вы объясняли и наконец сами поняли.','You explained it and finally understood it yourself.'}, { mood = 4 }, {'Теперь не понимаете вдвоём.','Now you both do not understand.'}, 'study' },
  { {'Обойти все павильоны','Walk round every pavilion'}, 4, 18, 2, 0, { mood = 8 }, {'Вы видели машину, которая чистит картошку, и картошку, которая от неё убегала.','You saw a machine that peels potatoes, and potatoes running away from it.'}, nil, nil, 'fair' },
  { {'Встать у своего стенда','Stand at your own stall'}, 5, 20, 3, 5, { fame = 2 }, {'К обеду у стенда толпа. Кто-то купил даже образец и стул.','By noon there is a crowd. Somebody even bought the sample and the chair.'}, { stress = 5 }, {'Подошли двое. Спросили, где здесь пиво.','Two people came up. They asked where the beer was.'}, 'fair' },
  { {'Раздать карточки','Hand out cards'}, 2, 8, 2, 5, 'pal', {'Одну карточку вам вернули с адресом на обороте.','One card came back with an address on the other side.'}, { mood = -2 }, {'Карточками играли дети. Счёт был крупный.','Children played a game with your cards. It was a high-scoring one.'}, 'fair' },
  { {'Подсмотреть новинку у соседей','Peek at the neighbours\' novelty'}, 2, 8, 4, 6, { craft = 3 }, {'Чехол сдуло ветром ровно на минуту. Вам хватило.','The wind lifted the cover for exactly a minute. It was enough.'}, { p = -2, stress = 8 }, {'Вас попросили выйти. Очень вежливо, вдвоём.','You were asked to leave. Very politely, by two men.'}, 'fair' },
  { {'Поднять все накладные','Go through every invoice'}, 5, 16, 2, 4, { craft = 2 }, {'Один и тот же мешок купили шесть раз.','The same sack was bought six times.'}, { stress = 6 }, {'Пыль, чихание, ничего. Зато теперь тут порядок.','Dust, sneezing, nothing. At least the shelf is tidy now.'}, 'audit' },
  { {'Пересчитать мешки на складе','Count the sacks in the store'}, 4, 22, 2, 0, { mood = 2 }, {'По бумагам двести, на складе сто сорок и одна удивлённая кошка.','Two hundred on paper, a hundred and forty in the store and one surprised cat.'}, nil, nil, 'audit' },
  { {'Разговорить кладовщика','Get the storekeeper talking'}, 2, 6, 3, 5, 'pal', {'Он ждал этого вопроса четыре года.','He had waited four years for that question.'}, { stress = 4 }, {'Он глухой. Или очень умный.','He is deaf. Or very clever.'}, 'audit' },
  { {'Принять конверт и не заметить','Take the envelope and see nothing'}, 1, 2, -4, 0, 'bribe', {'Конверт лёгкий, на душе тяжело.','The envelope is light, the heart is heavy.'}, nil, nil, 'audit' },
  { {'Принять всю очередь','See the whole queue'}, 6, 28, 3, 0, { fame = 3, craft = 2 }, {'Последним зашёл сторож. Просто поговорить.','The last one in was the watchman. Just to talk.'}, nil, nil, 'aid' },
  { {'Объехать дальние дворы','Visit the far farms'}, 5, 22, 3, 2, { trust = 3, mood = 6 }, {'Заплатили яйцами, мёдом и честным словом.','They paid in eggs, honey and their word.'}, { health = -4 }, {'Дорогу размыло. Обратно вас вели под руки больные.','The road was washed out. The patients helped you back.'}, 'aid' },
  { {'Научить местных сестёр','Teach the local nurses'}, 3, 12, 2, 5, 'pal', {'Через день они поправляли уже вас.','A day later they were correcting you.'}, { mood = 2 }, {'Они и так всё умели. Не хватало бинтов.','They knew it all. What they lacked was bandages.'}, 'aid' },
  { {'Погулять по чужому городу','Wander about the strange town'}, 2, 6, 0, 0, { stress = -12, mood = 8 }, {'Вы заблудились ровно настолько, насколько хотелось.','You got lost exactly as much as you wanted to.'}, nil, nil },
  { {'Открытки и гостинцы домой · $4','Postcards and presents for home · $4'}, 1, 2, 0, 0, 'gift', {'Продавец выбрал за вас. Вкус у него лучше.','The shopkeeper chose for you. His taste is better.'}, nil, nil },
}
Trip.ACT = ACT
local NAMES = { {'инженер','engineer'}, {'мастер цеха','foreman'}, {'счетовод','bookkeeper'}, {'снабженец','buyer'}, {'лаборантка','laboratory assistant'} }

-- ---------------------------------------------------------------- where to and how long
local function dist(a, b)
  local x1, y1 = W.xy(W.Cities()[a].cells[1]); local x2, y2 = W.xy(W.Cities()[b].cells[1])
  return max(1, math.abs(x1 - x2) + math.abs(y1 - y2))
end
local function hours(a, b)
  local best
  for _, tk in ipairs(Transit.listTickets(a, b)) do if tk.hours > 0 and tk.seats >= 0 and (not best or tk.hours < best) then best = tk.hours end end
  return clamp(best or round(dist(a, b) * 0.6), 2, 30)
end
Trip.hours = hours
function Trip.place(from, kind)
  local here = W.Cities()[from]
  local list = {}
  for cid, t in ipairs(W.Cities()) do
    if cid ~= from and not t.ghost and t.country == here.country then
      local ok = kind == 'work' and (t.now or 0) > 0 or kind == 'study' and t.services and t.services[2] and t.services[2].open > 0
        or kind == 'fair' and t.class >= 2 or kind == 'audit' or kind == 'aid'
      if ok then list[#list + 1] = { cid, dist(from, cid) - t.class * (kind == 'fair' and 14 or 3) + dice(16) } end
    end
  end
  if #list == 0 then return nil end
  table.sort(list, function(a, b) return a[2] < b[2] end)
  return list[dice(min(3, #list))][1]
end

local function offer()
  local j, p = Jobs.current, V.person
  if not j or Trip.cur or now() < Trip.next or (j.weeksWorked or 0) < 3 or (p.illness or 0) > 0 or W.S(V.hero) ~= j.cid then return false end
  if (V.Politics and V.Politics.mayorCid > 0) or (j.tier or 1) < 2 and dice(4) > 1 then return false end
  local kinds = TRACK[Jobs.role(j.roleId)[2]]
  if not kinds then return false end
  local k = kinds[dice(#kinds)]
  local cid = Trip.place(j.cid, k)
  if not cid then return false end
  Trip.next = now() + 75 + dice(60)
  return Scene.push('trip_offer', { c = cid, k = k, m = max(2, round(j.weeklyPay * 0.06)), n = KIND[k][3] + dice(3) })
end

-- The way there: the employer pays, the rented room at home waits
local function go(cid, kind, days, daily, firm)
  local from = W.S(V.hero)
  local h = hours(from, cid)
  Trip.cur = { c = cid, h = from, k = kind, s = now(), e = now() + days + fl(h / 20), p = 0, n = 5 + fl(days / 2), d = -1, u = {}, f = firm, m = daily }
  local j = Jobs.current
  if j and not firm then j.leaveUntil = Trip.cur.e + 4 end
  Trip.quiet = true
  local ok = Transit.ride(h, 'ride', W.Cities()[cid].cells[1])
  Trip.quiet = nil
  if not ok then Trip.cur = nil; return false end
  Trip.cur.e = now() + days
  if j and not firm then j.leaveUntil = Trip.cur.e + 4 end
  V.Items.syncHousing()
  V.log(L('Командировка','Business trip'), W.title(W.Cities()[cid]) .. ', ' .. T(KIND[kind][1]) .. L(', дней: ', ', days: ') .. days .. '.')
  return true
end
Trip.go = go

-- An ordinary day there if nothing was chosen. Takes the place of a shift
function Trip.shift()
  local c, j, p = Trip.cur, Jobs.current, V.person
  if not c or now() > c.e then return 0 end
  if j and not c.f then j.lastShiftDay = now(); j.shiftsDone = (j.shiftsDone or 0) + 1 end
  if c.d ~= now() then c.p = c.p + 1; p.energy = max(0, p.energy - 14) end
  p.cash = p.cash + (c.m or 0)
  return 1
end
function Trip.act(i)
  local c, a, p = Trip.cur, ACT[i], V.person
  if not c or not Trip.away() or c.u[i] then return false end
  if now() > c.e then V.err = L('Срок вышел, пора домой.', 'Time is up, go home.'); return false end
  if p.energy < a[3] + 4 then V.err = L('Не хватает бодрости. Переночуйте.', 'Not enough energy. Sleep on it.'); return false end
  if a[6] == 'gift' and p.cash < 4 then V.err = L('Нужно $4.', 'You need $4.'); return false end
  if not Week.spend(a[2] * 60) then return false end
  return App.tx(function()
    c.u[i] = 1
    p.energy = max(0, p.energy - a[3])
    local ok = a[5] == 0 or dice(12) <= (p.stats[a[5]] or 5) + 2
    local fx, text, pts = ok and a[6] or a[8], ok and a[7] or a[9], ok and a[4] or 0
    local s = T(text)
    local craft = Jobs.current and Jobs.current.craftId or 11
    if fx == 'pal' then
      local n = Civic.mayor({ originId = c.c * 31 + i * 7 + now() })
      Know.addContact(n, T(NAMES[dice(#NAMES)]), c.c, 14)
      s = s .. L(' Новый знакомый: ', ' A new acquaintance: ') .. n .. '.'
    elseif fx == 'bribe' then
      local n = 8 + dice(10); p.cash = p.cash + n; p.mood = max(0, (p.mood or 60) - 8); s = s .. ' +$' .. n .. '.'
      if dice(100) <= 25 and V.EduLaw then V.EduLaw.openCase(c.c, L('Взятка при проверке','A bribe at an inspection'), 90, 14, 3); s = s .. L(' Вас видели.', ' You were seen.') end
    elseif fx == 'gift' then p.cash = p.cash - 4; c.g = 1
    elseif fx then
      local e = {}
      for k, v in pairs(fx) do if k == 'p' then pts = v elseif k == 'craft' then e.craft = { craft, v } else e[k] = v end end
      s = s .. ' ' .. Scene.fx(p, e, {})
    end
    if pts ~= 0 then c.p = max(0, c.p + pts); if pts > 0 then c.d = now() end end
    Trip.msg = s .. (pts ~= 0 and L(' Дело: ', ' Task: ') .. (pts > 0 and '+' or '') .. pts .. '.' or '')
    return true
  end)
end
-- 1 failed, 2 so-so, 3 good, 4 brilliant
function Trip.grade() local c = Trip.cur; local q = c.p / c.n; return q < 0.6 and 1 or q < 1 and 2 or q < 1.5 and 3 or 4 end
local function finish()
  local c, j, p = Trip.cur, Jobs.current, V.person
  local g = Trip.grade()
  Trip.cur, Trip.msg = nil, nil
  Trip.count = Trip.count + 1
  local s = ''
  if c.g then
    for _, k in ipairs(Know.contacts) do if k.cid == c.h then k.trust = clamp((k.trust or 20) + 3, 0, 100) end end
    if V.Family and V.Family.p then V.Family.p.love = min(100, (V.Family.p.love or 50) + 6) end
    p.mood = clamp((p.mood or 60) + 4, 0, 100)
    s = L(' Гостинцам обрадовались.', ' The presents were welcome.')
  end
  if c.f then
    for _, f in ipairs(V.Biz.firms) do if f.id == c.f then
      local m = ({ 1, 1.12, 1.25, 1.4 })[g]
      if m > 1 then f.deal = { m = m, w = 8 }; s = s .. L(' Заказы: продажи +', ' Orders: sales +') .. round((m - 1) * 100) .. L('% на восемь недель.', '% for eight weeks.') end
    end end
  elseif j then
    local pay = round(j.weeklyPay * ({ 0, 0.1, 0.25, 0.45 })[g])
    if pay > 0 then p.cash = p.cash + pay; s = s .. L(' Премия $', ' Bonus $') .. pay .. '.' end
    local up = ({ 0, 1, 3, 6 })[g] + (c.k == 'study' and g > 1 and 3 or 0)
    if up > 0 then Hero.gainCraft(p, j.craftId or 3, up); s = s .. ' ' .. Hero.craftName(j.craftId or 3) .. ' +' .. up .. '.' end
    if g == 4 or g == 3 and c.k == 'study' then
      p.hasRec = true
      if (j.raises or 0) < 6 then j.basePay = (j.basePay or j.weeklyPay) + (g == 4 and 3 or 2); j.raises = (j.raises or 0) + 1; j.weeklyPay = Jobs.effectivePay(p, j.basePay, j.craftId or 3); s = s .. L(' Жалованье теперь $', ' Your pay is now $') .. j.weeklyPay .. L(' в неделю.', ' a week.') end
    elseif g == 1 then p.stress = min(100, (p.stress or 0) + 10); Trip.next = now() + 90 end
    j.leaveUntil = 0
  end
  V.log(L('Командировка','Business trip'), ({ L('Вернулись ни с чем.', 'Back with nothing.'), L('Съездили, как все.', 'It went as usual.'), L('Дело сделано.', 'The job is done.'), L('Съездили блестяще.', 'A brilliant trip.') })[g])
  Scene.push('trip_end', { c = c.c, g = g, m = s })
end
function Trip.back()
  local c = Trip.cur
  if not c then return false end
  return App.tx(function()
    local cid = W.S(V.hero)
    Trip.quiet = true
    local ok = cid == c.h or Transit.ride(hours(cid or c.c, c.h), 'ride', W.Cities()[c.h].cells[1])
    Trip.quiet = nil
    if not ok then return true end
    finish(); V.Items.syncHousing()
    V.screen = Scene.q[1] and 'scene' or 'place'
    return true
  end)
end
-- An owner goes at their own expense
function Trip.owner(f)
  local from, p = W.S(V.hero), V.person
  if Trip.cur then V.err = L('Вы уже в поездке.', 'You are on a trip already.'); return false end
  if not from or from ~= f.cid then V.err = L('Образцы лежат на складе дела: поезжайте туда.', 'The samples are in the firm\'s store: go there first.'); return false end
  if f.deal then V.err = L('Заказы с прошлой выставки ещё не выполнены.', 'Orders from the last fair are not done yet.'); return false end
  local cid = Trip.place(from, 'fair')
  if not cid then V.err = L('Выставок поблизости нет: нужен город побольше в вашей стране.', 'No fairs nearby: it takes a bigger town in your country.'); return false end
  local cost = 14 + round(dist(from, cid) * 1.2) + 4 * KIND.fair[3]
  V.confirm(L('Повезти товар на выставку?', 'Take the goods to a trade fair?'), W.title(W.Cities()[cid]) .. L(', дней: ', ', days: ') .. KIND.fair[3] .. L('. Билеты, стенд и гостиница: ', '. Tickets, a stall and a hotel: ') .. V.dollars(cost) .. L('. Чем удачнее съездите, тем больше заказов на восемь недель.', '. The better it goes, the more orders you get for eight weeks.'), function()
    if p.cash + max(0, f.cash) < cost then V.err = L('Нужно ', 'You need ') .. V.dollars(cost) .. '.'; return end
    Jobs.guardLeaveTown(W.Cities()[cid].cells[1], function() App.tx(function() V.Biz.payFrom(f, cost); if go(cid, 'fair', KIND.fair[3], 0, f.id) then V.screen = 'mission' end; return true end) end)
  end, L('Ехать','Go'))
end

-- ---------------------------------------------------------------- pages
Scene.add({
  trip_offer = { must = true, t = {'Командировка', 'A business trip'},
    x = {'Вас вызывают в контору. «Собирайтесь. Город {c}. Билет и гостиница за наш счёт, суточные каждый день, комната дома подождёт».', 'You are called to the office. "Pack your things. The town is {c}. We pay the ticket and the hotel, plus a daily allowance, and your room at home will wait."'},
    o = function(_, a)
      local k = KIND[a.k]
      return {
        { { 'Ехать ' .. T(k[1]) .. ' · дней ' .. a.n .. ', по $' .. a.m, 'Go ' .. (k[1][2] or '') .. ' · ' .. a.n .. ' days, $' .. a.m .. ' each' }, function() Trip.no = 0; if not go(a.c, a.k, a.n, a.m) then return false end; if V.person.alive then V.screen = 'scene' end; return T(k[2]) end, {'Вы на месте. Дела ждут во вкладке «Место».', 'You have arrived. Your tasks are under "Place".'} },
        { {'Просить суточные побольше', 'Ask for a bigger allowance'}, function(p) if dice(12) <= (p.stats[5] or 5) + 1 then a.m = a.m + max(1, round(a.m * 0.6)) else p.stress = min(100, (p.stress or 0) + 4) end
          if not go(a.c, a.k, a.n, a.m) then return false end; if p.alive then V.screen = 'scene' end; return L('Суточные: $', 'The allowance: $') .. a.m .. '. ' .. T(k[2]) end, {'Поторговались и поехали.', 'You bargained and went.'} },
        { {'Отказаться', 'Refuse'}, function(p) Trip.no = Trip.no + 1; Trip.next = now() + 45 * Trip.no; p.stress = min(100, (p.stress or 0) + 3); return Trip.no > 1 and L('Записали в тетрадь. Звать будут реже.', 'They wrote it down. You will be asked less often.') or '' end, {'Поехал племянник директора. Потеряли обоих: его и чемодан.', 'The director\'s nephew went. They lost both him and the suitcase.'} },
      }
    end },
  trip_end = { must = true, quiet = true, t = {'Домой', 'Home again'}, x = {'Город {c} остался за окном вагона. {m}', 'The town of {c} is behind the carriage window. {m}'},
    more = nil, o = function(_, a) return { { ({ {'Промолчать о поездке', 'Say nothing about it'}, {'Рассказать в двух словах', 'Tell it in two words'}, {'Рассказать за ужином', 'Tell it over supper'}, {'Рассказывать неделю', 'Tell it for a week'} })[a.g], { mood = a.g * 3, stress = -4 }, ({ {'Спросили только про погоду. Погода была хорошая.', 'They only asked about the weather. It was good.'}, {'«Нормально», сказали вы. Вас поняли.', '"Fine," you said. They understood.'}, {'Слушали внимательно. Даже чайник.', 'Everyone listened. Even the kettle.'}, {'К пятнице история обросла медведем.', 'By Friday the story had grown a bear.'} })[a.g] } } end },
  -- the road
  road_chess = { t = {'Попутчик с шахматами', 'A fellow traveller with chess'}, x = {'Старик напротив расставил фигуры. Вместо ладьи у него солонка, вместо ферзя напёрсток.', 'The old man opposite sets up his chessmen. A salt cellar stands for a rook and a thimble for the queen.'},
    o = { { {'Сыграть', 'Play'}, function(p, a) local ok = dice(12) <= (p.stats[4] or 5) + 1; return Scene.fx(p, { mood = ok and 10 or 5, stress = -8 }, a) .. (ok and L(' Вы взяли напёрсток. Старик снял шляпу.', ' You took the thimble. The old man raised his hat.') or L(' Мат солонкой.', ' Checkmated by a salt cellar.')) end }, { {'Попросить рассказать о себе', 'Ask about his life'}, { trust = 3, mood = 6 }, {'Он проехал эту дорогу сорок раз и ни разу не смотрел в окно.', 'He has travelled this road forty times and never once looked out of the window.'} }, { {'Спать', 'Sleep'}, { energy = 10 }, {'Вам снилось, что вы конь.', 'You dreamt you were a knight.'} } } },
  road_cards = { t = {'Весёлая компания', 'Merry company'}, x = {'Трое в кепках предлагают сыграть «просто так, по доллару». Колода у них своя, тёплая.', 'Three men in caps offer a game, "just for fun, a dollar a go". They have their own pack, and it is warm.'},
    o = { { {'Сыграть · $6', 'Play · $6'}, function(p, a) if p.cash < 6 then V.err = L('Нужно $6.', 'You need $6.'); return false end; local ok = dice(10) <= 2; return Scene.fx(p, { cash = ok and 14 or -6 }, a) .. (ok and L(' Они не ожидали. Вы вышли на станцию раньше.', ' They did not expect it. You got off early.') or L(' Пять тузов. Вы видели все пять.', ' Five aces. You saw all five.')) end }, { {'Позвать проводника', 'Call the conductor'}, { fame = 2, stress = 3 }, {'Проводник сел четвёртым.', 'The conductor sat down as the fourth.'} }, { {'Отвернуться к окну', 'Turn to the window'}, { mood = 2 }, {'В окне поле, корова и никакого обмана.', 'In the window there are a field, a cow and no tricks.'} } } },
  road_child = { t = {'Чужой ребёнок', 'Somebody\'s child'}, x = {'Мальчик лет пяти сел рядом и сообщил, что его мама «сейчас придёт». Это было две станции назад.', 'A boy of about five sat down and said his mother "will be right back". That was two stops ago.'},
    o = { { {'Искать маму по вагонам', 'Look for the mother'}, { energy = -12, trust = 5, fame = 3, mood = 8 }, {'Нашли в вагоне-ресторане. Она искала его там же.', 'You found her in the dining car. She was looking for him there.'} }, { {'Кормить пирожком и ждать · $1', 'Feed him a pie and wait · $1'}, { cash = -1, mood = 10 }, {'Мама пришла. Мальчик представил вас как старого друга.', 'The mother came. The boy introduced you as an old friend.'} }, { {'Сдать дежурному', 'Hand him to the guard'}, { stress = 3 }, {'Дежурный вздохнул и достал вторую кружку.', 'The guard sighed and took out a second mug.'} } } },
  road_stop = { t = {'Стоим', 'Not moving'}, x = {'Впереди замело дорогу, или упало дерево, или уснул стрелочник. Говорят разное. Стоим уже два часа.', 'Snow on the line ahead, or a fallen tree, or a sleeping signalman. Opinions differ. Two hours already.'},
    o = { { {'Идти расчищать', 'Go and clear the way'}, { energy = -20, fame = 3, mood = 6 }, {'Это был уснувший стрелочник. Расчистили и его.', 'It was the sleeping signalman. You cleared him too.'} }, { {'Развести чай на всех', 'Make tea for everybody'}, { trust = 4, mood = 6, stress = -5 }, {'К отправлению вагон был одной семьёй. Довольно шумной.', 'By the time you left, the carriage was one family. A rather loud one.'} }, { {'Ругаться с начальником поезда', 'Quarrel with the train master'}, { stress = 6 }, {'Он согласился со всем. Поезд стоял дальше.', 'He agreed with everything. The train stayed where it was.'} } } },
  road_case = { t = {'Чемодан не тот', 'The wrong suitcase'}, x = {'Вы открыли чемодан, а там чужое: ноты, фрак и живая черепаха.', 'You open the suitcase and the things are not yours: sheet music, a tailcoat and a live tortoise.'},
    o = { { {'Вернуть на вокзал', 'Take it back to the station'}, { mood = 8, fame = 3, energy = -6 }, {'Скрипач плакал и обнимал черепаху. Вам вручили билеты и ваш чемодан.', 'The violinist wept and hugged the tortoise. You got tickets and your own case.'} }, { {'Продать фрак', 'Sell the tailcoat'}, { cash = 11, mood = -6 }, {'Черепаху вы отпустили. Она ушла, не оглядываясь, к вечеру.', 'You let the tortoise go. It left without looking back, by evening.'} } } },
  road_song = { t = {'Песня до поворота', 'A song to the bend'}, x = {'Попутчик поёт. Громко и одну и ту же песню. До города ещё далеко.', 'Your companion sings. Loudly, and always the same song. The town is still far.'},
    o = { { {'Подпевать', 'Sing along'}, { mood = 10, stress = -10 }, {'К концу дороги у вас было два голоса и одна хрипота.', 'By the end of the road there were two voices and one sore throat.'} }, { {'Предложить другую песню', 'Suggest another song'}, function(p, a) return Scene.fx(p, dice(2) == 1 and { mood = 8, trust = 3 } or { stress = 4 }, a) .. L(' Он знал и эту. Мотив оказался тот же.', ' He knew that one too. The tune was the same.') end }, { {'Терпеть', 'Bear it'}, { stress = 5 }, {'Ночью вы поймали себя на втором куплете.', 'At night you caught yourself on the second verse.'} } } },
  road_buffet = { t = {'Стоянка пять минут', 'A five-minute stop'}, x = {'На перроне торгуют варёной картошкой с укропом. Запах слышен до последнего вагона. Паровоз уже свистнул один раз.', 'Boiled potatoes with dill are sold on the platform. You can smell them from the last carriage. The whistle has gone once.'},
    o = { { {'Бежать за картошкой · $1', 'Run for the potatoes · $1'}, function(p, a) if p.cash < 1 then V.err = L('Нужен $1.', 'You need $1.'); return false end; local ok = dice(12) <= (p.stats[3] or 5) + 3; return Scene.fx(p, ok and { cash = -1, satiety = 35, mood = 8 } or { cash = -1, energy = -16, satiety = 20 }, a) .. (ok and L(' Успели. Весь вагон вам завидует.', ' You made it. The whole carriage envies you.') or L(' Поезд вы догнали на бегу, с картошкой в шапке.', ' You caught the train at a run, potatoes in your cap.')) end }, { {'Купить в окно, что дадут · $2', 'Buy from the window · $2'}, { cash = -2, satiety = 20, rations = 1 }, {'Дали солёный огурец и совет.', 'You got a pickled cucumber and some advice.'} }, { {'Нюхать', 'Just smell it'}, { mood = 2, satiety = -3 }, {'Это тоже немного еда.', 'That is a little like eating.'} } } },
  road_talk = { t = {'Разговор в темноте', 'Talk in the dark'}, x = {'Свет погас. Голос сверху вдруг спросил: «А вы бы поменяли свою жизнь, если бы дали?»', 'The light went out. A voice from above suddenly asked: "Would you change your life if they let you?"'},
    o = { { {'«Поменял<|а> бы»', '"I would"'}, { mood = -3, stress = -8 }, {'«И я», ответили сверху. Стало легче обоим.', '"So would I," came the answer. It helped you both.'} }, { {'«Нет»', '"No"'}, { mood = 10 }, {'Вы сами удивились, как быстро ответили.', 'You were surprised how fast you said it.'} }, { {'Сделать вид, что спите', 'Pretend to be asleep'}, { stress = 2 }, {'Утром все делали вид, что спали.', 'In the morning everybody pretended they had slept.'} } } },
  -- work
  job_boss = { t = {'За старшего', 'In charge'}, x = {'Начальник заболел и оставил вам ключи, печать и записку «Только ничего не трогайте».', 'The boss is ill and left you the keys, the stamp and a note: "Just don\'t touch anything."'},
    o = { { {'Навести порядок', 'Put things in order'}, function(p, a) local ok = dice(12) <= (p.stats[4] or 5) + 2; return Scene.fx(p, ok and { fame = 3, cash = 6, energy = -14 } or { stress = 10 }, a) .. (ok and L(' Начальник вернулся и неделю ничего не мог найти. Потом понял, что всё на месте.', ' The boss came back and could find nothing for a week. Then he saw that everything was in its place.') or L(' Вы тронули.', ' You touched something.')) end }, { {'Ничего не трогать', 'Touch nothing'}, { stress = -4, mood = 3 }, {'Печать пролежала неделю. Мир не рухнул.', 'The stamp lay there for a week. The world did not end.'} }, { {'Отпустить всех пораньше', 'Send everyone home early'}, { trust = 8, stress = -6 }, {'Вас будут вспоминать на каждом юбилее.', 'They will remember you at every anniversary.'} } } },
  job_new = { t = {'Новенький', 'The new one'}, x = {'К вам приставили новичка. Он записывает каждое ваше слово, включая «ой».', 'A newcomer has been put next to you. They write down every word you say, including "oops".'},
    o = { { {'Учить как следует', 'Teach properly'}, function(p, a) local j = Jobs.current; return Scene.fx(p, { energy = -10, trust = 5, craft = { j and j.craftId or 3, 2 } }, a) end, {'Объясняя, вы нашли собственную ошибку десятилетней давности.', 'While explaining you found your own mistake, ten years old.'} }, { {'Отправить за квадратным сверлом', 'Send for a square drill'}, { mood = 10 }, {'Вернулся к вечеру. С квадратным сверлом.', 'Back by evening. With a square drill.'} }, { {'Дать спокойно смотреть', 'Let them just watch'}, { stress = -3 }, {'Через месяц он работал вашими движениями.', 'A month later they worked with your gestures.'} } } },
  job_idea = { t = {'Ошибка в чертеже', 'A mistake in the drawing'}, x = {'По чертежу труба проходит сквозь главного бухгалтера. Подписали уже трое.', 'According to the drawing the pipe goes through the chief accountant. Three people have signed it.'},
    o = { { {'Сказать вслух', 'Say it aloud'}, { fame = 4, stress = 5, mood = 6 }, {'Тишина. Потом бухгалтер пожал<|а> вам руку.', 'Silence. Then the accountant shook your hand.'} }, { {'Поправить тихо', 'Correct it quietly'}, { energy = -8, craft = { 6, 2 } }, {'Трубу провели в обход. Никто не узнал, чем рисковали.', 'The pipe went round. Nobody ever knew the risk.'} }, { {'Подписать четвёртым', 'Sign as the fourth'}, { stress = 8 }, {'Трубу провели. Бухгалтера пересадили.', 'The pipe was laid. The accountant was moved.'} } } },
  job_feast = { t = {'Юбилей конторы', 'The firm\'s anniversary'}, x = {'Накрыли столы, вывесили стенгазету. В ней ваш портрет. Нос явно не ваш.', 'Tables are laid and the wall newspaper is up. It has your portrait. The nose is clearly not yours.'},
    o = { { {'Сказать тост', 'Propose a toast'}, function(p, a) local ok = dice(12) <= (p.stats[5] or 5) + 2; return Scene.fx(p, ok and { trust = 8, fame = 3, satiety = 20 } or { stress = 6, satiety = 20 }, a) .. (ok and L(' Смеялись даже в бухгалтерии.', ' Even the accounts office laughed.') or L(' Тост был длиннее, чем терпение.', ' The toast was longer than the patience.')) end }, { {'Танцевать', 'Dance'}, { mood = 14, energy = -10, stress = -10 }, {'Вы и не знали, что умеете. Теперь знают все.', 'You did not know you could. Now everybody knows.'} }, { {'Есть и наблюдать', 'Eat and watch'}, { satiety = 35, mood = 4 }, {'Салат был лучшим докладчиком вечера.', 'The salad was the best speaker of the night.'} } } },
})
local ROAD = { 'chess', 'cards', 'child', 'stop', 'case', 'song', 'buffet', 'talk' }
function Trip.met(h)
  if Trip.quiet or V.Runs and V.Runs.quiet or h < 3 or now() < Trip.road or dice(100) > 55 or not V.person.alive then return end
  local k = ROAD[dice(#ROAD)]
  if k == Trip.last then k = ROAD[dice(#ROAD)] end
  if Scene.push('road_' .. k, { c = W.S(V.hero) }) then Trip.last = k; Trip.road = now() + 6; V.screen = 'scene' end
end
local WORKP = { 'job_boss', 'job_new', 'job_idea', 'job_feast' }
local function week()
  if offer() then return end
  local j = Jobs.current
  if j and not Trip.cur and now() >= Trip.work and (j.weeksWorked or 0) >= 2 and dice(3) == 1 then
    local k = WORKP[dice(#WORKP)]
    if k ~= Trip.lastw and Scene.push(k, { f = dice(2) == 1 }) then Trip.lastw = k; Trip.work = now() + 40 + dice(30) end
  end
end
local function day(_, led)
  local c = Trip.cur
  if not c then return end
  local at = W.S(V.hero)
  if now() == c.e and at == c.c and led and not led.stopReason then led.stopReason = L('Командировка закончена. Пора домой.', 'The business trip is over. Time to go home.') end
  if now() > c.e + 4 then -- never came back
    Trip.cur = nil
    V.log(L('Командировка','Business trip'), L('Вы не вернулись в срок.', 'You did not come back in time.'))
    if at ~= c.h then V.Items.onHexEnter(V.hero) end
  end
end

-- ---------------------------------------------------------------- the screen
local function screen()
  local c = Trip.cur
  if not c then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  local over = now() >= c.e
  V.header(L('Командировка','Business trip'), W.title(W.Cities()[c.c]) .. L(' · осталось дней ',' · days left ') .. left())
  V.bold(16, 76, L('Сделано','Done'), 100, 19)
  for k = 1, c.n do local w = fl(300 / c.n); local x = 120 + (k - 1) * w; if k <= c.p then V.ink(x, 80, w - 5, 14) else V.box(x, 80, w - 5, 14) end end
  V.bold(424, 76, c.p .. '/' .. c.n, 50, 19)
  local y = V.wrap(Trip.msg or T(KIND[c.k][2]) .. L(' Рабочий день без дел тоже даёт одно очко.', ' A working day without extra tasks still gives one point.'), 106, 444, 22, 5) + 8
  if Trip.away() then
    for i, a in ipairs(ACT) do
      if (not a[10] or a[10] == c.k) and y < 560 then
        local done = c.u[i]
        V.card(8, y, 464, 58, not done and not over and function() Trip.act(i) end or nil)
        V.bold(18, y + 6, T(a[1]), 440, 18)
        V.text(18, y + 31, done and L('уже сделано','done') or a[2] .. L(' ч · бодрость -',' h · energy -') .. a[3] .. (a[4] > 0 and L(' · дело +',' · task +') .. a[4] or a[4] < 0 and L(' · дело ',' · task ') .. a[4] or '') .. (a[5] > 0 and L(' · как повезёт',' · with luck') or ''), 440, 16)
        y = y + 64
      end
    end
  else V.wrap(L('Вы не в городе командировки. Вернуться домой можно отсюда, дорогу оплатят.', 'You are not in the town you were sent to. You can go home from here, the fare is paid.'), y, 444, 24); y = y + 80 end
  local g = Trip.grade()
  V.btn(8, 622, 464, 58, L('Вернуться домой · ','Go home · ') .. ({ L('провал','failed'), L('так себе','so-so'), L('хорошо','good'), L('блестяще','brilliant') })[g], function()
    if over or g >= 3 then Trip.back() else V.confirm(L('Вернуться раньше срока?','Go home early?'), L('Дело ещё не сделано: премии почти не будет.', 'The job is not done: there will be hardly any bonus.'), Trip.back, L('Вернуться','Go home')) end
  end)
  V.bottom(V.go('place'))
end

App.reg('trips', {
  reset = function() Trip.cur, Trip.msg, Trip.next, Trip.no, Trip.road, Trip.work, Trip.count = nil, nil, 21, 0, 0, 14, 0 end,
  week_end = week, day_step = day,
  extra = function() return { c = Trip.cur, n = Trip.next, o = Trip.no, r = Trip.road, w = Trip.work, k = Trip.count } end,
  setExtra = function(x) Trip.msg = nil; Trip.cur, Trip.next, Trip.no, Trip.road, Trip.work, Trip.count = x.c, x.n or now() + 21, x.o or 0, x.r or 0, x.w or now() + 14, x.k or 0; if Trip.cur then V.Items.syncHousing() end end,
  deal_cards = function(cards)
    local c = Trip.cur
    if c then cards[#cards + 1] = { L('Командировка, ','Business trip, ') .. W.title(W.Cities()[c.c]) .. ': ' .. c.p .. '/' .. c.n .. L(', дней ',', days ') .. left(), V.go('mission') } end
  end,
  screens = { mission = screen },
})
