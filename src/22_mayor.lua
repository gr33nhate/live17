-- 22_mayor.lua: a hard election, a budget by service, works for the town, dilemmas, bribes and their price
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero, Scene, Pol = V.World, V.Civic, V.Know, V.Hero, V.Scene, V.Politics
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

local M = { budget = {}, camp = nil, susp = 0, took = 0, terms = 0, next = 0, meet = -99, grant = -99, debt = 0, away = 0 }
V.Mayor = M
-- key, name, share of spending, services, what voters feel per 100% a week, effect
local LINES = {
  { 'care', {'Больницы','Hospitals'}, 0.24, {3, 22}, 3, 'care' },
  { 'edu', {'Школы и вузы','Schools'}, 0.20, {1, 2}, 2, nil },
  { 'safe', {'Полиция, пожарные','Police and fire'}, 0.18, {4, 11}, 2, 'safe' },
  { 'clean', {'Вода и уборка','Water and streets'}, 0.16, {16, 17, 18}, 2, 'clean' },
  { 'road', {'Дороги','Roads'}, 0.10, nil, 1, 'road' },
  { 'social', {'Пособия и приюты','Benefits and shelters'}, 0.12, {23}, 3, nil },
}
M.LINES = LINES
function M.level(cid, key) local b = M.budget[cid]; return b and b[key] or 100 end
-- Is there anything to pay for? Roads and benefits always exist
local function exists(t, ln)
  if not ln[4] or ln[1] == 'social' then return true end
  for _, k in ipairs(ln[4]) do local g = t.services[k]; if g and g.count > 0 then return true end end
  return false
end
function M.cost(cid, ln, lvl)
  local t = W.Cities()[cid]
  if not exists(t, ln) then return 0 end
  -- a closed building costs nothing
  local share, n = 0, 0
  for _, k in ipairs(ln[4] or {}) do if t.services[k] then n = n + 1; share = share + V.Works.loss(cid, k) end end
  return round(Pol.base(cid) * 0.92 * ln[3] * (lvl or M.level(cid, ln[1])) / 100 * (n > 0 and 1 - 0.8 * share / n or 1))
end
function M.spending(cid) local n = 0; for _, ln in ipairs(LINES) do n = n + M.cost(cid, ln) end; return n + (M.debt > 0 and Pol.mayorCid == cid and M.debtWk or 0) end
function M.change(cid, key, d)
  if Pol.mayorCid ~= cid then return false end
  local was = M.level(cid, key)
  local lvl = clamp(was + d, 0, 150)
  if lvl == was then return false end
  return App.tx(function()
    M.budget[cid] = M.budget[cid] or {}
    M.budget[cid][key] = lvl ~= 100 and lvl or nil
    if d < 0 then Pol.changeApproval(cid, -2) end
    Civic.refresh(); V.Town.touch()
    if lvl == 0 then V.log(L('Мэрия','Mayor'), L('Финансирование остановлено: ', 'Funding stopped: ') .. key .. '.') end
    return true
  end)
end
-- What voters think of the budget, per week
function M.mood(cid)
  local n, t = 0, W.Cities()[cid]
  for _, ln in ipairs(LINES) do
    if exists(t, ln) then n = n + ln[5] * (M.level(cid, ln[1]) - 100) / 100
    elseif ln[1] == 'care' or ln[1] == 'edu' then n = n - 0.5 end
  end
  return n + V.Works.mood(cid)
end
local function cityMod(t, d)
  local b = M.budget[t.id or 0]
  if not b or t.ghost then return end
  for _, ln in ipairs(LINES) do
    local lvl = b[ln[1]]
    if lvl then
      local f = ln[6]
      if f then d[f] = clamp((d[f] or 5) + round((lvl - 100) / 25 * (f == 'care' and 0.9 or 0.7)), 0, 10) end
      if lvl < 50 and ln[4] then for _, k in ipairs(ln[4]) do local g = t.services[k]; if g then Civic.setOpen(t, k, lvl == 0 and 0 or math.ceil(g.open / 2)) end end end
    end
  end
end

-- ---------------------------------------------------------------- elections
function M.deposit(cid) return 50 + (W.Cities()[cid].class or 1) * 35 end
function M.checks(cid)
  local p = V.person
  local hero = V.Past and V.Past.hero(p) or 0
  local need = hero > 0 and 35 or 45
  local clear = not (p.traits and p.traits.record) or now() - (V.Past and V.Past.freed or 0) >= 1095
  return {
    { L('аттестат школы','school certificate'), (p.edu or 1) >= 2 },
    { L('известность ','fame ') .. Pol.getFame(cid) .. L(' из ',' of ') .. need, Pol.getFame(cid) >= need },
    { L('полгода стажа','half a year of work') .. (hero > 0 and L(' (герою войны не нужно)',' (not for a war hero)') or ''), hero > 0 or (p.weeksExp or 0) >= 26 or V.Biz and #V.Biz.firms > 0 },
    { L('живёте в этом городе','you live in this town'), p.housing ~= 'none' and p.homeCid == cid },
    { L('нет судимости за последние 3 года','no record in the last 3 years'), clear },
    { L('нет дела в суде','no pending case'), not (V.EduLaw and V.EduLaw.legalCase) },
    { L('залог ','deposit ') .. V.dollars(M.deposit(cid)), p.cash >= M.deposit(cid) },
  }
end
function M.nominate(cid)
  for _, c in ipairs(M.checks(cid)) do if not c[2] then return false, L('Не выполнено условие: ', 'Condition not met: ') .. c[1] .. '.' end end
  if Pol.mayorCid > 0 then return false, L('Вы уже мэр.', 'You are already a mayor.') end
  if now() - Pol.lastRunDay < 182 then return false, L('Следующие выборы через ', 'Next election in ') .. (182 - now() + Pol.lastRunDay) .. L(' дн.', ' days') end
  return App.tx(function()
    local p = V.person
    p.cash = p.cash - M.deposit(cid)
    Pol.lastRunDay = now()
    M.camp = { cid = cid, day = now() + 28, pts = 0, deb = now() + 12 }
    V.log(L('Выборы','Election'), L('Вы кандидат в мэры. Голосование через 4 недели, соперник ', 'You are a candidate for mayor. The vote is in 4 weeks, your rival is ') .. Civic.mayor(W.Cities()[cid]) .. '.')
    return true
  end)
end

Scene.ext.appr = function(_, v) local c = Pol.mayorCid; if c > 0 then Pol.changeApproval(c, v); return L('Одобрение ','Approval ') .. (v > 0 and '+' or '') .. v .. '%.' end end
Scene.ext.treas = function(_, v) local c = Pol.mayorCid; if c > 0 then Pol.ensureCityGov(c); v = Pol.big(c, v); Pol.treasury[c] = Pol.treasury[c] + v; return L('Казна ','Treasury ') .. (v > 0 and '+' or '') .. V.dollars(v) .. '.' end end
Scene.ext.kick = function(p, v) local n = Pol.big(max(1, Pol.mayorCid), v); p.cash = p.cash + n; M.took = M.took + n; return L('Вам ','You get ') .. V.dollars(n) .. '.' end
Scene.ext.susp = function(_, v) M.susp = clamp(M.susp + v, 0, 100); return v > 0 and L('Об этом могут узнать.', 'People may find out.') or nil end
Scene.ext.votes = function(_, v) if M.camp then M.camp.pts = M.camp.pts + v; return L('Голоса ','Votes ') .. (v > 0 and '+' or '') .. v .. '.' end end

Scene.add({
  debate = { t = {'Дебаты', 'The debate'}, x = {'Зал полон, в первом ряду вязальщицы. Соперник улыбается и говорит: «А что вы, собственно, сделали для города?» Зал поворачивается к вам.', 'The hall is full, knitters in the front row. Your rival smiles: "And what exactly have you done for the town?" The hall turns to you.'},
    o = { { {'Назвать цифры', 'Quote the figures'}, function(p, a) local ok = dice(12) <= p.stats[4]; return Scene.fx(p, { votes = ok and 8 or -3, stress = 5 }, a) .. (ok and L(' Вязальщицы отложили спицы.', ' The knitters put down their needles.') or L(' На третьей цифре кто-то зевнул.', ' At the third figure somebody yawned.')) end },
      { {'Пошутить', 'Make a joke'}, function(p, a) local ok = dice(12) <= p.stats[5]; return Scene.fx(p, { votes = ok and 9 or -4 }, a) .. (ok and L(' Смеялся даже соперник. Потом пожалел.', ' Even your rival laughed. Then regretted it.') or L(' Шутку поняли буквально.', ' The joke was taken literally.')) end },
      { {'Припомнить ему старое', 'Dig up his past'}, { votes = 4, fame = -3, stress = 8 }, {'Он припомнил вам в ответ. Зал остался доволен обоими.', 'He dug up yours in reply. The hall was pleased with both.'} },
      { {'Рассказать о войне', 'Speak of the war'}, function(p, a) local h = V.Past and V.Past.hero(p) or 0; return Scene.fx(p, { votes = h > 0 and 11 or p.vet and -5 or -6 }, a) .. (h > 0 and L(' Зал встал.', ' The hall stood up.') or p.vet and L(' О проигранной войне слушать не хотят.', ' Nobody wants to hear about a lost war.') or L(' Спросили, где вы служили. Вышло неловко.', ' They asked where you served. It was awkward.')) end } } },
  m_bribe = { t = {'Конверт', 'An envelope'}, x = {'Подрядчик хвалит вид из окна и забывает на столе конверт. В нём {$15} и смета на мост, в которой мост стоит как два.', 'A contractor praises the view and forgets an envelope on the desk. Inside are {$15} and an estimate for a bridge priced as two.'},
    o = { { {'Взять', 'Take it'}, { kick = 15, susp = 28, treas = -70 }, {'Мост построят. Один. Наверное.', 'The bridge will be built. One. Probably.'} }, { {'Вернуть при свидетелях', 'Return it before witnesses'}, { appr = 7, stress = 4 }, {'Подрядчик сказал, что это были фотографии. Свидетели записали.', 'The contractor said it was photographs. The witnesses wrote that down.'} }, { {'Отдать в казну', 'Hand it to the treasury'}, { treas = 15, appr = 3, susp = 4 }, {'Бухгалтер долго искал, как это назвать. Назвал «прочее».', 'The accountant searched for a name for it. He chose "other".'} } } },
  m_nurse = { t = {'Белые халаты', 'White coats'}, x = {'Медсёстры пришли под окна без крика, с термосами. Это хуже, чем крик. Просят прибавку и новый автоклав.', 'The nurses came to your windows without shouting, with thermos flasks. That is worse than shouting. They want a raise and a new steriliser.'},
    o = { { {'Дать {$60} из казны', 'Give {$60} from the treasury'}, { treas = -60, appr = 8 }, {'Вам оставили термос. Чай был отличный.', 'They left you a flask. The tea was excellent.'} }, { {'Пообещать к весне', 'Promise by spring'}, { appr = -3, stress = 4 }, {'Они записали ваше обещание. С датой.', 'They wrote your promise down. With the date.'} }, { {'Уволить зачинщиц', 'Dismiss the leaders'}, { appr = -12, treas = 15 }, {'Через неделю в больнице некому было делать уколы.', 'A week later there was nobody to give injections.'} } } },
  m_smoke = { t = {'Чёрный снег', 'Black snow'}, x = {'Бельё у Заречья сохнет серым. Завод даёт треть налогов и половину дыма. Директор уже сидит в приёмной и смотрит на часы.', 'Laundry dries grey in the riverside quarter. The plant gives a third of the taxes and half of the smoke. Its director is already in the waiting room, looking at his watch.'},
    o = { { {'Заставить ставить фильтры', 'Make them fit filters'}, { appr = 9, treas = -30 }, {'Снег побелел. Директор тоже.', 'The snow turned white. So did the director.'} }, { {'Взять с завода {$80} в казну', 'Take {$80} for the treasury'}, { treas = 80, appr = -5 }, {'Теперь это называется «экологический сбор».', 'It is now called an "ecology fee".'} }, { {'Купить всем мыло', 'Buy everyone soap'}, { treas = -12, appr = -1, mood = 4 }, {'Мыло кончилось быстрее, чем дым.', 'The soap ran out sooner than the smoke.'} } } },
  m_dogs = { t = {'Собачий вопрос', 'The dog question'}, x = {'Стая заняла рынок. Половина города требует её убрать, другая половина кормит и дала всем имена.', 'A pack has taken over the market. Half the town demands its removal, the other half feeds it and has named every dog.'},
    o = { { {'Построить приют · {$40} казны', 'Build a shelter · {$40}'}, { treas = -40, appr = 6 }, {'Директором назначили женщину, которая помнит всех по именам.', 'The woman who knows them all by name was made director.'} }, { {'Раздать по дворам', 'Give them to households'}, { appr = 4, energy = -8 }, {'Одну вы взяли себе. Временно. Она так не считает.', 'You took one yourself. Temporarily. She disagrees.'} }, { {'Ничего не делать', 'Do nothing'}, { appr = -4 }, {'Вожак стаи теперь встречает вас у мэрии как равного.', 'The leader of the pack now greets you at the hall as an equal.'} } } },
  m_press = { t = {'Журналист', 'The journalist'}, x = {'Молодой репортёр спрашивает, сколько стоил новый фонтан и почему он похож на вашего тестя. Карандаш наготове.', 'A young reporter asks how much the new fountain cost and why it looks like your father-in-law. The pencil is ready.'},
    o = { { {'Показать все счета', 'Show him all the bills'}, function(p, a) return Scene.fx(p, M.susp > 20 and { appr = -10, susp = 12 } or { appr = 8 }, a) .. (M.susp > 20 and L(' Он нашёл в них лишнее.', ' He found something extra in them.') or L(' Статья вышла скучной и честной. Вам поверили.', ' The article was dull and honest. People believed you.')) end }, { {'Выгнать', 'Throw him out'}, { appr = -6, stress = 4 }, {'Назавтра фонтан был на первой полосе.', 'The next day the fountain was on the front page.'} }, { {'Предложить ему должность', 'Offer him a post'}, { susp = 8, treas = -15 }, {'Он согласился. И стал писать заметно хуже.', 'He accepted. And began to write noticeably worse.'} } } },
  m_evict = { t = {'Дом на снос', 'A house to be pulled down'}, x = {'Под новую улицу надо снести дом, где живёт старуха с геранью. Проект подписан, трактор уже греется.', 'A house where an old woman lives with her geraniums must go for a new street. The plan is signed, the tractor is warming up.'},
    o = { { {'Провести улицу в обход', 'Bend the street around it'}, { treas = -35, appr = 8 }, {'Улица вышла кривая и самая красивая в городе.', 'The street came out crooked and the prettiest in town.'} }, { {'Переселить её лучше, чем было', 'Move her somewhere better'}, { treas = -20, appr = 4 }, {'Герань ехала на переднем сиденье.', 'The geraniums rode in the front seat.'} }, { {'Сносить', 'Pull it down'}, { appr = -10, treas = 20 }, {'Улица прямая. По ней почему-то ходят быстро.', 'The street is straight. For some reason people walk it fast.'} } } },
  m_party = { t = {'Столичный гость', 'A guest from the capital'}, x = {'Министр заедет на час. Говорят, он решает, кому дать денег. Ещё говорят, он любит рыбалку и не любит речи.', 'A minister is dropping in for an hour. They say he decides who gets money. They also say he loves fishing and hates speeches.'},
    o = { { {'Повезти на реку', 'Take him fishing'}, { treas = 90, energy = -10, mood = 8 }, {'Он поймал ботинок и был счастлив. Деньги пришли в пятницу.', 'He caught a boot and was happy. The money came on Friday.'} }, { {'Показать больницу и ямы', 'Show him the hospital and the potholes'}, { treas = 50, appr = 6 }, {'Он честно упал в яму. Это помогло.', 'He honestly fell into a pothole. It helped.'} }, { {'Парад и речи', 'A parade and speeches'}, { treas = -20, appr = 2 }, {'Он спал с открытыми глазами. Видно, что опыт.', 'He slept with his eyes open. A man of experience.'} } } },
})
local PAGES = { 'm_bribe', 'm_nurse', 'm_smoke', 'm_dogs', 'm_press', 'm_evict', 'm_party' }

-- Losing the office in disgrace
function M.fall(msg)
  M.camp = nil
  if Pol.mayorCid <= 0 then return end
  Pol.mayorCid = 0; Pol.lastRunDay = now()
  V.person.jobTitle = nil
  Pol.lastActionMsg = msg
  M.susp, M.took, M.terms, M.debt, M.debtWk = 0, 0, 0, 0, nil
  V.log(L('Отставка','Dismissed'), msg)
end
-- A criminal case against the mayor or a candidate is front-page news
function M.onCase(charge, days)
  if M.camp then
    M.camp = nil
    V.log(L('Выборы','Election'), L('Вас сняли с выборов из-за уголовного дела.', 'You were struck off the ballot because of the criminal case.'))
  end
  local cid = Pol.mayorCid
  if cid <= 0 then return end
  Pol.changeApproval(cid, -25)
  V.log(L('Скандал','Scandal'), L('Газеты: на мэра завели дело, ', 'The papers: a case against the mayor, ') .. V.lower(charge) .. L('. Одобрение -25%.', '. Approval -25%.'))
  if days >= 21 or Pol.approval[cid] < 35 then M.fall(L('Совет снял вас с должности до суда: ', 'The council dismissed you pending trial: ') .. V.lower(charge) .. '.') end
end

function M.reelect(p, cid)
  local _, _, appr = Pol.ensureCityGov(cid)
  local share = clamp(round(appr * 0.82 + 8 - M.susp / 4) + dice(9) - 5, 5, 92)
  M.terms = M.terms + 1
  if M.terms >= 3 then M.fall(L('Три срока позади: по закону больше нельзя. Город благодарит вас.', 'Three terms are the legal limit. The town thanks you.')); return end
  if share >= 51 then
    Pol.termWeeksLeft = 52
    V.log(L('Выборы','Election'), L('Вас переизбрали: ', 'Re-elected with ') .. share .. '%.')
    if V.Past then V.Past.add(L('Переизбрание мэром: ', 'Re-elected mayor: ') .. share .. '%.') end
  else M.fall(L('Срок окончен, выборы проиграны: ', 'The term is over and the election lost: ') .. share .. '%.') end
end

local function day(p, led)
  local c = M.camp
  if not c then return end
  if now() >= c.deb and not c.done and W.S(V.hero) == c.cid then c.done = 1; Scene.push('debate', { c = c.cid }) end
  if now() >= c.day then
    M.camp = nil
    Pol.campPts = c.pts
    if W.S(V.hero) ~= c.cid then Pol.lastActionMsg = L('Вас не было в городе в день выборов: вас не избрали.', 'You were not in town on election day and lost.'); V.log(L('Выборы','Election'), Pol.lastActionMsg)
    else Pol.runForMayor(c.cid, true) end
    Pol.campPts = nil
    if led then led.stopReason = Pol.lastActionMsg end
  end
end
-- Called from the weekly accounts of the town, returns the change of approval
function M.week(p, cid, led)
  local n = M.mood(cid)
  if Pol.approval[cid] > 65 then n = n - 1 end -- people get used to good things
  if W.S(V.hero) ~= cid then M.away = M.away + 1; if M.away >= 2 then n = n - 4 end else M.away = 0 end
  if M.debt > 0 then M.debt = max(0, M.debt - (M.debtWk or 1)); if M.debt == 0 then M.debtWk = nil end end
  M.susp = max(0, M.susp - 1)
  if M.susp > 8 and dice(100) <= M.susp / 3 + min(10, M.took / Pol.base(cid) * 20) then
    local took = M.took
    V.Purse.owe(cid, took)
    local lc = V.EduLaw.openCase(cid, took > 0 and L('Казнокрадство','Embezzlement') or L('Взятки','Corruption'), 120 + fl(min(took, 4000000) / 4), V.Purse.term(cid, took), 7); if V.Code.grand(cid, took) then lc.grand = 1 end
    if led then led.stopReason = L('Ревизия нашла следы взяток. Назначен суд.', 'Auditors found traces of bribes. A trial is set.') end
    M.susp = 0
    return 0
  end
  if now() >= M.next and W.S(V.hero) == cid and Pol.mayorCid == cid then
    local k = PAGES[dice(#PAGES)]
    if k ~= M.last and Scene.push(k, { c = cid }) then M.last = k; M.next = now() + 12 + dice(12) end
  end
  return n
end

-- ---------------------------------------------------------------- the office
local function drawOffice()
  local cid = Pol.mayorCid
  local p = V.person
  if cid <= 0 or W.S(V.hero) ~= cid then V.screen = 'politics'; return end
  local t = W.Cities()[cid]
  local tax, treas, appr = Pol.ensureCityGov(cid)
  local rev, spend, net = Pol.cityBudgetNumbers(cid)
  local function try(fn) return function() local ok, m = fn(); if not ok then V.err = m or L('Сейчас нельзя.', 'Not now.') end end end
  V.header(L('Мэрия: ','Town Hall: ') .. W.title(t), L('казна ','treasury ') .. V.Purse.short(treas) .. L(' · одобрение ',' · approval ') .. appr .. '%')
  V.tabs({ L('Бюджет','Budget'), L('Стройка','Works'), L('Дела','Affairs'), L('Город','The town') })
  if V.filter == 1 then
    local y = 206
    for _, ln in ipairs(LINES) do
      local lvl, ex = M.level(cid, ln[1]), exists(t, ln)
      V.bold(14, y + 4, T(ln[2]), 226, 19)
      if ex then
        for k = 1, 6 do local x = 14 + (k - 1) * 26; if lvl >= k * 25 then V.ink(x, y + 33, 22, 12) else V.box(x, y + 33, 22, 12) end end
        V.text(176, y + 29, lvl .. '%', 50, 18)
        V.bold(222, y + 28, V.Purse.short(M.cost(cid, ln)), 92, 18, true)
        V.hit(8, y, 306, 56, function() V.Purse.go('line', ln[1]) end, T(ln[2]))
        V.btn(318, y + 4, 74, 48, '-', try(function() return M.change(cid, ln[1], -25) end))
        V.btn(398, y + 4, 74, 48, '+', try(function() return M.change(cid, ln[1], 25) end))
      else
        V.text(14, y + 30, L('в городе нет, люди ездят к соседям','none in town, people travel'), 296, 16)
        V.btn(318, y + 4, 154, 48, L('Построить','Build'), function() V.filter = 2 end)
      end
      V.line(14, y + 57, 466, y + 57)
      y = y + 61
    end
    V.bold(14, y + 12, L('Налог ','Tax ') .. tax .. '%', 226, 20)
    V.btn(244, y + 4, 110, 48, '-2%', try(function() return Pol.adjustTax(cid, -2) end))
    V.btn(362, y + 4, 110, 48, '+2%', try(function() return Pol.adjustTax(cid, 2) end))
    y = y + 60
    V.text(14, y, L('сборы ','taxes ') .. V.Purse.short(rev) .. L(' · расходы ',' · spending ') .. V.Purse.short(spend) .. L(' · итог ',' · result ') .. (net >= 0 and '+' or '') .. V.Purse.short(net) .. L('/нед','/wk'), 452, 18)
    local md = M.mood(cid)
    V.wrap(L('Настроение от бюджета: ', 'Mood from the budget: ') .. (md == 0 and '0' or (md > 0 and '+' or '') .. string.format('%.1f', md)) .. L('% в неделю. Ниже 50% половина учреждений закрывается, при 0% закрываются все.', '% a week. Below 50% half of the institutions close, at 0% all of them.'), y + 26, 444, 22, 3)
  elseif V.filter == 2 then
    local y = 206
    local list, a, b = V.Town.menu(cid, 0, 7, 606)
    local site = V.Town.site(cid)
    for q = a, b do
      local m = list[q]
      local s = m[1]
      local g = type(s) == 'number' and (t.services[s] or t.business[s])
      local built, wk = 0, nil
      for _, o in pairs(V.Town.own[cid] or {}) do if o.k == 'm' and o.s == tostring(s) then if o.w then wk = min(wk or 99, o.w) else built = built + 1 end end end
      local have = s == 'park' and built + ((t.class or 1) >= 2 and not (V.Works.gone[cid] or {})['park:1'] and 1 or 0) or max(g and g.open or 0, built)
      V.bold(14, y + 3, T(m[2]), 300, 19)
      V.text(14, y + 28, (wk and (L('строится, недель: ','building, weeks: ') .. wk) or (have > 0 and L('есть: ','have: ') .. have or L('нет','none'))) .. ' · ' .. V.Town.effect(cid, m), 316, 16)
      local job = site and V.Works.plan(cid, site, 'build', tostring(s), 'city')
      V.btn(336, y + 2, 136, 48, job and V.Purse.short(V.Works.usual(cid, job)) or L('нет земли','no land'), function()
        if job then V.Works.tender(job) else V.err = L('Свободной земли в городе не осталось: что-то надо снести.', 'There is no free land left: something must go.') end
      end)
      V.line(14, y + 53, 466, y + 53)
      y = y + 56
    end
    V.btn(8, 664, 228, 56, L('План: снос, ремонт','Plan: raze, repair'), function() V.Town.show(cid) end)
    V.btn(244, 664, 228, 56, L('Все здания','All buildings'), function() V.Town.cid = cid; V.open('town_sum', 2) end)
  elseif V.filter == 3 then
    V.bar(212, L('Одобрение','Approval'), appr, 100)
    V.text(16, 246, L('До выборов недель: ','Weeks to the election: ') .. Pol.termWeeksLeft .. L(' · жалованье $',' · salary $') .. Pol.mayorSalary() .. L('/нед · срок ','/wk · term ') .. (M.terms + 1) .. L(' из 3',' of 3'), 448, 17)
    local y = 276
    local function b(label, fn) V.btn(8, y, 464, 54, label, fn); y = y + 60 end
    b(L('Принять горожан · 3 ч · одобрение +4','Receive citizens · 3 h · approval +4'), try(function()
      if now() - M.meet < 7 then return false, L('Приёмный день раз в неделю.', 'Reception is once a week.') end
      if not V.Week.spend(180) then return false, V.err end
      return App.tx(function() M.meet = now(); Pol.changeApproval(cid, 4); Hero.gainCraft(p, 16, 2); p.stress = min(100, (p.stress or 0) + 5); V.err = L('Сорок человек, тридцать восемь просьб и одна благодарность.', 'Forty people, thirty-eight requests and one thank-you.'); return true end)
    end))
    b(L('Просить денег у столицы · 2 ч','Ask the capital for money · 2 h'), try(function()
      if now() - M.grant < 90 then return false, L('Просить можно раз в три месяца. Ещё ', 'Once in three months. Wait ') .. (90 - now() + M.grant) .. L(' дн.', ' days.') end
      if not V.Week.spend(120) then return false, V.err end
      return App.tx(function()
        M.grant = now()
        local ok = dice(100) <= 35 + fl(Hero.craftLevel(p, 16) / 2) + p.stats[5] * 2
        local n = Pol.big(cid, 120 + (t.class or 1) * 110)
        if ok then Pol.treasury[cid] = treas + n; V.err = L('Столица дала ', 'The capital gave ') .. V.dollars(n) .. '.' else V.err = L('Столица ответила: «Держитесь».', 'The capital replied: "Hold on."') end
        return true
      end)
    end))
    b(M.debt > 0 and L('Городской заём: осталось ','Town loan: left ') .. V.dollars(M.debt) or L('Взять городской заём ','Take a town loan of ') .. V.dollars(Pol.big(cid, 600)), try(function()
      if M.debt > 0 then return false, L('Гасится по ', 'Repaid at ') .. V.dollars(M.debtWk or 1) .. L(' в неделю.', ' a week.') end
      return App.tx(function() M.debt, M.debtWk = Pol.big(cid, 690), Pol.big(cid, 24); Pol.treasury[cid] = treas + Pol.big(cid, 600); V.err = L('Казна пополнена. Возврат по ', 'The treasury is refilled. Repay ') .. V.dollars(M.debtWk) .. L(' в неделю, с процентами.', ' a week, with interest.'); return true end)
    end))
    V.btn(8, y, 228, 54, L('Взять из казны себе','Take from the treasury'), function() V.Purse.go('steal') end)
    V.btn(244, y, 228, 54, L('Бежать за границу','Flee abroad'), function() V.Purse.go('flee') end); y = y + 60
    V.btn(8, y, 228, 54, L('Пожертвовать городу','Give to the town'), function() V.Purse.go('gift') end)
    V.btn(244, y, 228, 54, L('Уйти в отставку','Resign'), function()
      V.confirm(L('Уйти с поста мэра?', 'Resign as mayor?'), L('Следующие выборы не раньше чем через полгода.', 'No election for half a year.'), function() App.tx(function() M.fall(L('Вы ушли в отставку.', 'You resigned.')); V.screen = 'politics'; return true end) end, L('Уйти','Resign'))
    end); y = y + 60
    if Pol.lastActionMsg then y = V.wrap(Pol.lastActionMsg, y + 6, 444, 22, 3) end
    V.wrap(L('Одобрение ниже 22% или казна ниже недельного сбора в минус: совет снимет вас. Две недели вне города тоже стоят голосов.', 'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'), max(y + 6, 660), 444, 21, 3)
  else
    local d = t.d
    local y = 212
    local function scale(n, v) V.bold(16, y, n, 170, 19); for k = 1, 10 do local x = 190 + (k - 1) * 22; if k <= v then V.ink(x, y + 4, 18, 14) else V.box(x, y + 4, 18, 14) end end; V.bold(416, y, tostring(v), 50, 20, true); y = y + 36 end
    scale(L('Медицина','Health care'), d.care); scale(L('Чистота','Cleanliness'), d.clean); scale(L('Порядок','Safety'), d.safe); scale(L('Дороги','Roads'), d.road)
    y = y + 6
    local function row(a, b) V.text(16, y, a, 270, 18); V.bold(280, y, tostring(b), 186, 19, true); y = y + 30 end
    row(L('Жителей','People'), V.num(d.pop)); row(L('Ищут работу','Looking for work'), V.num(d.seek)); row(L('Бедных','Poor'), V.num(d.poor)); row(L('Предприятий','Firms'), V.num(t.firms))
    row(L('Родилось и умерло за год','Born and died a year'), V.num(d.births) .. ' / ' .. V.num(d.deaths))
    local r, why = V.Past.ruinText(cid)
    if r then y = V.wrap(L('Город восстанавливается: ', 'The town is recovering: ') .. r .. '.', y + 4, 444, 22, 2) end
    V.btn(8, 648, 228, 60, L('План города','Town plan'), function() V.Town.show(cid) end)
    V.btn(244, 648, 228, 60, L('Полная сводка','All figures'), function() V.Town.cid = cid; V.open('town_sum', 1) end)
  end
  V.bottom(V.go('place'))
end

local function reset() M.budget, M.camp, M.susp, M.took, M.terms, M.next, M.meet, M.grant, M.debt, M.away, M.last, M.debtWk = {}, nil, 0, 0, 0, 0, -99, -99, 0, 0, nil, nil end
App.reg('mayor', {
  reset = reset, day_step = day, city_mod = cityMod,
  extra = function() return { b = M.budget, c = M.camp, s = M.susp, t = M.took, n = M.terms, x = M.next, m = M.meet, g = M.grant, d = M.debt, a = M.away, l = M.last, p = M.debtWk } end,
  setExtra = function(x)
    reset()
    M.budget, M.camp, M.susp, M.took, M.terms, M.next, M.meet, M.grant, M.debt, M.away, M.last = x.b or {}, x.c, x.s or 0, x.t or 0, x.n or 0, x.x or 0, x.m or -99, x.g or -99, x.d or 0, x.a or 0, x.l
    M.debtWk = x.p
    if next(M.budget) and #W.Cities() > 0 then Civic.refresh() end
  end,
  deal_cards = function(cards)
    if M.camp then cards[#cards + 1] = { L('Выборы мэра через ','Mayoral election in ') .. max(0, M.camp.day - now()) .. L(' дн. · за вас ',' days · for you ') .. Pol.pollSupport(M.camp.cid) .. '%', V.go('politics') } end
  end,
  screens = { mayor_office = drawOffice },
})
