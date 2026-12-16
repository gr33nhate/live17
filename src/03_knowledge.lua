-- 03_knowledge.lua: Strict "Мир / Блокнот / Отладка" knowledge layer, verbal "О городе", rumors & contacts
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, esc, unesc = V.L, V.esc, V.unesc
local W = V.World

local Know = {
  visited = {},    -- cityId -> firstDayVisited
  seenDay = {},    -- cityId -> lastObservedDay (V.elapsed)
  facts = {},      -- activeCityId -> { key = { val, obsDay, gotDay, src, conf, oldVal, oldDay } }
  contacts = {},   -- list of { id, name, role, cid, trust, promise, dueDay }
  activeCid = nil,
}

local function serializeFacts(tbl)
  if not tbl then return '' end
  local out = {}
  for k, f in pairs(tbl) do
    out[#out + 1] = table.concat({
      esc(k), esc(tostring(f.val or '')), f.obsDay or 0, f.gotDay or 0,
      esc(f.src or ''), f.conf or 1, esc(tostring(f.oldVal or '')), f.oldDay or 0
    }, '~')
  end
  return table.concat(out, '\n')
end

local function deserializeFacts(raw)
  local out = {}
  if not raw or raw == '' then return out end
  for line in raw:gmatch('[^\n]+') do
    local p = {}
    for tok in (line .. '~'):gmatch('([^~]*)~') do p[#p + 1] = tok end
    if p[1] and p[1] ~= '' then
      out[unesc(p[1])] = {
        val = unesc(p[2] or ''),
        obsDay = tonumber(p[3]) or 0,
        gotDay = tonumber(p[4]) or 0,
        src = unesc(p[5] or ''),
        conf = tonumber(p[6]) or 1,
        oldVal = p[7] ~= '' and unesc(p[7]) or nil,
        oldDay = tonumber(p[8]) or 0,
      }
    end
  end
  return out
end

-- Swap detailed city notes to/from SD card so distant cities take 0 RAM!
function Know.ensureCity(cid)
  if not cid or cid <= 0 then return nil end
  if Know.activeCid == cid and Know.facts[cid] then return Know.facts[cid] end
  if Know.activeCid and Know.facts[Know.activeCid] and V.Store then
    V.Store.writeCityNotes(Know.activeCid, serializeFacts(Know.facts[Know.activeCid]))
    Know.facts[Know.activeCid] = nil
  end
  Know.activeCid = cid
  local raw = V.Store and V.Store.readCityNotes(cid) or nil
  Know.facts[cid] = deserializeFacts(raw)
  return Know.facts[cid]
end

-- Record a fact with source, observation date, and conflict preservation (hearsay never overwrites confirmed!)
function Know.record(cid, topicKey, val, src, confirmed, obsDay)
  local box = Know.ensureCity(cid)
  if not box then return end
  local cur = box[topicKey]
  local conf = confirmed and 2 or 1
  local nowDay = V.elapsed or 0
  obsDay = obsDay or nowDay
  if cur then
    if cur.conf == 2 and conf < 2 and obsDay <= cur.obsDay then
      -- Keep rumor only as secondary note, never overwrite confirmed fact
      cur.oldVal = tostring(val); cur.oldDay = obsDay
      return
    end
    if tostring(cur.val) ~= tostring(val) then
      cur.oldVal = cur.val; cur.oldDay = cur.obsDay
    end
  end
  box[topicKey] = {
    val = tostring(val), obsDay = obsDay, gotDay = nowDay,
    src = src or L('лично', 'in person'), conf = conf,
    oldVal = cur and cur.oldVal or nil, oldDay = cur and cur.oldDay or 0,
  }
  V.dirty = true
end

function Know.get(cid, topicKey)
  local box = Know.ensureCity(cid)
  return box and box[topicKey] or nil
end

function Know.isStale(fact, kind)
  if not fact then return true end
  local age = (V.elapsed or 0) - (fact.obsDay or 0)
  local limit = kind == 'vacancy' and App.cfg.vacancyFreshDays or kind == 'price' and App.cfg.priceFreshDays or 30
  return age > limit
end

-- Arrival hook: free verbal impression ("Первое впечатление о городе" — 4 themes, NO numbers/bars!)
function Know.onArrive(cid)
  if not cid or cid <= 0 then return end
  if not Know.visited[cid] then Know.visited[cid] = V.elapsed or 0 end
  Know.seenDay[cid] = V.elapsed or 0
  Know.ensureCity(cid)
end

-- Era- and Geography-Aware Public Baseline Knowledge Level:
-- 2 = Visited in person OR Modern era (>=1990 directories/telecom)
-- 1 = Common public knowledge (same country, within ~18 hexes, major city >=18k/capital, or >=1920 press/radio)
-- 0 = Remote small foreign settlement in early era (only rough size & rumors known)
function Know.level(cid)
  local t = cid and W.Cities()[cid]
  if not t then return 0 end
  if Know.visited[cid] or W.S(V.hero) == cid or (V.year or 1932) >= 1990 then return 2 end
  if Know.seenDay[cid] or (V.year or 1932) >= 1920 then return 1 end
  if t.country == W.C(V.hero) or (t.pop or 0) >= 18000 or (t.class or 1) >= 3 then return 1 end
  local Countries = W.Countries()
  if Countries[t.country] and Countries[t.country].cap == cid then return 1 end
  if V.hero and t.cells and t.cells[1] then
    local hx, hy = W.xy(V.hero); local cx, cy = W.xy(t.cells[1])
    if (math.abs(hx - cx) + math.abs(hy - cy)) <= 20 then return 1 end
  end
  return 0
end

function Know.approxPop(t, lvl)
  if not t or t.ghost then return L('безлюдно','deserted') end
  local p = t.pop or 0
  if (lvl or 1) >= 2 or V.debug then
    if p >= 1000000 then return string.format('%.1f', p / 1000000) .. L(' млн','M') end
    if p >= 1000 then
      local k = round(p / 100) / 10
      local s = (k == fl(k)) and tostring(fl(k)) or string.format('%.1f', k)
      return s .. L(' тыс.','k')
    end
    return p .. L(' жит.',' pop.')
  elseif lvl == 1 then
    if p >= 1000000 then return '~' .. round(p / 1000000) .. L(' млн','M')
    elseif p >= 90000 then return '~' .. (round(p / 10000) * 10) .. L(' тыс.','k')
    elseif p >= 10000 then return '~' .. (round(p / 5000) * 5) .. L(' тыс.','k')
    elseif p >= 1500 then return '~' .. max(2, round(p / 1000)) .. L(' тыс.','k')
    else return L('<1.5 тыс.','<1.5k') end
  end
  return p >= 15000 and L('крупный','large') or L('небольшое','small')
end

-- Baseline public summary of ANY settlement (known from neighbors, press, road signs & directories!)
function Know.publicSummary(cid)
  local t = cid and W.Cities()[cid]
  if not t then return nil end
  local Civic = V.Civic
  local lvl = Know.level(cid)
  local popStr = Know.approxPop(t, lvl)
  local ec = Civic and Civic.econState and Civic.econState(t) or { id = 'stable', tag = L('Обычно','Normal'), desc = '' }
  local kindWord = t.ghost and L('Руины','Ruins') or t.class == 1 and L('Село','Village') or L('Город','City')
  local fullKind = t.ghost and L('Руины','Ruins') or t.class == 1 and L('Село','Village') or t.class >= 3 and L('Крупный город','Major city') or L('Город','Town')

  if t.ghost then
    return {
      lvl = lvl, popStr = popStr, econTag = ec.tag,
      mapSub = kindWord .. ' · ' .. popStr,
      lines = {
        L('Когда-то здесь жили люди, но теперь дома заброшены и работы нет.', 'Once inhabited, the settlement now stands deserted.'),
        L('Больницы, лавки и школы закрыты.', 'Clinics, shops and schools are closed.'),
      }
    }
  end

  local hasDoc = t.services and t.services[3] and t.services[3].open > 0
  local hasUni = t.services and t.services[2] and t.services[2].open > 0
  local hasCol = (t.class or 1) >= 2
  local hasSch = t.services and t.services[1] and t.services[1].open > 0

  local tags = {}
  if hasDoc then tags[#tags + 1] = L('Врач','Clinic') end
  if hasUni then tags[#tags + 1] = L('ВУЗ','Uni') elseif hasCol then tags[#tags + 1] = L('Училище','College') end
  if t.station then tags[#tags + 1] = L('Ж/Д','Rail') end

  local wage = Civic and Civic.meanWeeklyWage and Civic.meanWeeklyWage(t) or 28
  local adjWage = round(wage * (ec.mult or 1.0))

  local line1 = fullKind .. ' (' .. popStr .. L(' жит.). ',' pop.). ') .. (ec.desc or '')
    .. (lvl >= 1 and (L(' Средний оклад: ~$',' Avg pay: ~$') .. adjWage .. L('/нед.','/wk.')) or '')

  local docLine = hasDoc and L('Медицина: работает больница, есть врачи.', 'Healthcare: hospital is open with doctors on duty.')
    or (t.services and t.services[3]) and L('Медицина: местная больница сейчас закрыта.', 'Healthcare: local hospital is currently closed.')
    or L('Медицина: своей больницы нет — ездят лечиться к соседям.', 'Healthcare: no hospital here — locals travel to nearby towns.')

  local eduLine = hasUni and L('Образование: есть школа, училище и Университет!', 'Education: has school, college, and a University!')
    or hasCol and L('Образование: есть школа и ремесленное училище (ВУЗа нет).', 'Education: school and trade college open (no University).')
    or hasSch and L('Образование: работает только школа.', 'Education: local school only.')
    or L('Образование: учебных заведений нет.', 'Education: no schools or colleges here.')

  local indPart = (t.now or 0) > 0 and (L('Производство: ','Industry: ') .. W.product(t, 1) .. ((t.now or 0) > 1 and (', ' .. W.product(t, 2)) or ''))
    or L('Хозяйство: мелкие лавки и окрестные фермы', 'Economy: small shops and local farms')
  local trPart = t.air and L(' · Вокзал и аэропорт',' · Rail & airport')
    or t.station and L(' · Есть ж/д вокзал',' · Rail station')
    or L(' · Автобусы / дороги',' · Road access')
  if V.Prison and V.Prison.has(cid) then trPart = trPart .. L(' · Тюрьма',' · Prison') end

  return {
    lvl = lvl, popStr = popStr, econTag = ec.tag,
    badge = table.concat(tags, ' · '),
    mapSub = kindWord .. ' · ' .. popStr .. ' · ' .. ec.tag,
    lines = { line1, docLine, eduLine, indPart .. trPart },
  }
end

-- Generates the 4 verbal themes strictly from world conditions without leaking raw numbers:
function Know.verbalThemes(t)
  if not t then return {} end
  if t.ghost then
    local msg = L('Улицы пусты, ставни заколочены.', 'Streets stand empty, shutters nailed shut.')
    return {
      { L('Чистота', 'Cleanliness'), msg },
      { L('Здоровье и помощь', 'Health & care'), L('Принимать больных некому.', 'No one left to treat the sick.') },
      { L('Комфорт', 'Comfort'), L('Коммунальные службы остановлены.', 'All public utilities have stopped.') },
      { L('Безопасность', 'Safety'), L('Патрулей нет, дома заброшены.', 'No patrols; houses stand abandoned.') },
    }
  end
  local d = t.d
  -- 1. Cleanliness (water, sewer, waste)
  local cleanTxt = d.clean >= 8 and L('У вокзала и во дворах ухожено, вода идёт исправно.', 'Streets and yards are tidy; water runs steadily.')
    or d.clean >= 5 and L('На главных улицах чисто, но к вечеру бывают перебои с водой.', 'Main streets are clean, though water cuts happen in the evening.')
    or L('У домов копится мусор, на качество воды жалуются.', 'Trash piles up by houses and locals complain about unsafe water.')

  -- 2. Health & care (illness risk separately from doctor availability — both can be high!)
  local sickPart = (t.risk or 50) >= 58 and L('В очередях многие кашляют. ', 'Many people cough in queues. ')
    or L('На вид прохожие бодры. ', 'Passers-by look healthy. ')
  local docPart = not t.services[3] and L('Своей больницы в поселении нет.', 'There is no hospital in this settlement.')
    or t.services[3].open == 0 and L('Местная больница закрыта.', 'The local hospital is closed.')
    or d.care >= 7 and L('Местные хвалят врачей, приём открыт.', 'Locals praise the doctors; admissions are open.')
    or L('Врач принимает, но очередь тянется до улицы.', 'Doctors see patients, but the queue stretches outside.')

  -- 3. Comfort (rounded mean of clean, care, safe + power/housing flavor)
  local avg = round((d.clean + d.care + d.safe) / 3)
  local comfBase = avg >= 7 and L('В целом жить удобно. ', 'Overall living feels comfortable. ')
    or avg >= 5 and L('Быт скромный, но терпимый. ', 'Daily life is modest but manageable. ')
    or L('Жить здесь непросто, быт расстроен. ', 'Life here is rough and services struggle. ')
  local pwrPart = (t.power or 0) >= 65 and L('Свет дают без перебоев.', 'Power runs without outages.')
    or L('Вечерами случаются отключения.', 'Evening outages are common.')

  -- 4. Safety (police presence & crime — never invent patrols if no police station, never invent pickpockets if crime==0!)
  local hasPol = t.services[4] and t.services[4].open > 0
  local safeTxt
  if d.safe >= 8 then
    safeTxt = hasPol and L('На площади дежурит патруль, вечерами спокойно.', 'A patrol watches the square; evenings are calm.')
      or L('Вечерами на улицах тихо и спокойно.', 'Evenings on the streets are quiet and calm.')
  elseif d.crimes > 0 then
    safeTxt = (hasPol and L('Патрули встречаются редко; ', 'Patrols are rare; ') or L('Полиции здесь нет; ', 'There is no police post here; '))
      .. L('на рынке советуют присматривать за карманами.', 'at the market people warn to watch your pockets.')
  else
    safeTxt = L('Обстановка сдержанная, о кражах не слышно.', 'The mood is cautious, though no thefts are reported.')
  end

  return {
    { L('Чистота', 'Cleanliness'), cleanTxt },
    { L('Здоровье и помощь', 'Health & care'), sickPart .. docPart },
    { L('Комфорт', 'Comfort'), comfBase .. pwrPart },
    { L('Безопасность', 'Safety'), safeTxt },
  }
end

function Know.addContact(name, role, cid, trustDelta)
  for _, c in ipairs(Know.contacts) do
    if c.name == name and c.cid == cid then
      c.trust = clamp((c.trust or 50) + (trustDelta or 0), 0, 100)
      V.dirty = true
      return c
    end
  end
  local rec = { id = #Know.contacts + 1, name = name, role = role, cid = cid, trust = clamp(14 + (trustDelta or 0), 0, 100) }
  Know.contacts[#Know.contacts + 1] = rec
  V.dirty = true
  return rec
end

-- ============================================================================
-- "О ГОРОДЕ": eight plain scales from 1 to 10. Higher is always better for the hero.
-- Each row: key, title, score, one-line comment, why it is so, what it does to you, actions {label, screen, tab}
-- ============================================================================
function Know.cityScale(t)
  if not t or t.ghost or not t.d then return {} end
  local Civic, d, svc = V.Civic, t.d, t.services or {}
  local function open(k) return svc[k] ~= nil and svc[k].open > 0 end
  local function word(n, a, b, c, e) return n >= 8 and a or n >= 6 and b or n >= 4 and c or e end
  local ec = Civic.econState(t)
  local rent = V.Items and V.Items.weeklyRoomRent and V.Items.weeklyRoomRent(t) or 8
  local wage = round((Civic.meanWeeklyWage(t) or 25) * (ec.mult or 1))
  local out = {}
  local function add(...)
    local r = { ... }
    if V.Story and V.Story.whyTown then r[5] = r[5] .. V.Story.whyTown(t.id or W.S(t.cells[1]), r[1]) end
    out[#out + 1] = r
  end

  add('clean', L('Чистота','Cleanliness'), clamp(d.clean, 1, 10),
    word(d.clean, L('улицы ухожены, вода чистая','tidy streets, clean water'), L('в целом чисто','mostly clean'), L('мусор и перебои с водой','rubbish and water cuts'), L('грязно, воду лучше кипятить','dirty, better boil the water')),
    L('Вода ','Water ') .. round(t.water or 0) .. L('%, стоки ','%, sewage ') .. round(t.sewer or 0) .. L('%, вывоз мусора ','%, rubbish removal ') .. round(t.waste or 0) .. '%.' .. ((t.now or 0) >= 2 and L(' Дымят заводы.',' Factories smoke.') or ''),
    d.clean <= 3 and L('Вы болеете заметно чаще.','You fall ill noticeably more often.') or L('На здоровье не давит.','No harm to your health.'),
    { { L('Жильё','Housing'), 'housing' }, { L('Ратуша','Town Hall'), 'politics' } })

  local care = open(3) and clamp(d.care, 1, 10) or min(3, clamp(d.care, 1, 10))
  add('care', L('Медицина','Medicine'), care,
    not svc[3] and L('своей больницы нет','no hospital here') or not open(3) and L('больница закрыта','the hospital is closed')
      or word(care, L('врачи хорошие, очередей нет','good doctors, no queues'), L('принимают каждый день','open every day'), L('очередь с рассвета','queues from dawn'), L('мест почти не бывает','almost never any room')),
    open(3) and (L('Врачей в городе: ','Doctors in town: ') .. (d.doctors or 0) .. '.') or L('Лечиться ездят к соседям.','People go to other towns for treatment.'),
    care <= 3 and L('Болезнь здесь опасна: держите лекарство в сумке.','Illness is dangerous here: keep medicine in your bag.') or L('Приём от $6, раз в неделю есть бесплатная очередь.','A visit costs from $6; once a week there is a free queue.'),
    { { L('Больница','Clinic'), 'clinic' }, { L('Купить лекарство','Buy medicine'), 'shop' } })

  add('safe', L('Безопасность','Safety'), clamp(d.safe, 1, 10),
    word(d.safe, L('вечерами спокойно','calm evenings'), L('редкие кражи','rare thefts'), L('на рынке берегите карманы','watch your pockets'), L('после темна лучше дома','stay home after dark')),
    (open(4) and L('Полиция работает. ','Police are at work. ') or L('Полиции нет. ','No police. ')) .. L('Происшествий за год: ','Incidents a year: ') .. V.num(d.crimes or 0) .. '.',
    d.safe >= 7 and L('Закон здесь строг: за проступок почти наверняка поймают.','The law is strict: offenders are almost surely caught.') or L('Своё дело реже страдает от облав, но помощи ждать неоткуда.','Raids are rarer, but so is help.'),
    { { L('Закон и суд','Law and court'), 'edu_law', 3 }, { L('Ратуша','Town Hall'), 'politics' } })

  local job = ec.id == 'boom' and 9 or ec.id == 'stable' and 7 or ec.id == 'stagnant' and 4 or 2
  if wage >= 40 then job = job + 1 elseif wage < 22 then job = job - 1 end
  job = clamp(job, 1, 10)
  add('work', L('Работа','Work'), job, V.lower(ec.tag) .. L(', около $',', about $') .. wage .. L(' в неделю',' a week'),
    ec.desc, (t.now or 0) > 0 and (L('Главное дело города: ','Main industry: ') .. W.product(t, 1) .. '.') or L('Заводов нет: лавки, фермы и мастерские.','No factories: shops, farms and workshops.'),
    { { L('Вакансии','Vacancies'), 'jobs', 1 }, { L('Своё дело','Own business'), 'business', 2 } })

  local share = wage > 0 and (rent + 14) / wage or 1
  local price = clamp(round(11 - share * 12), 1, 10)
  add('price', L('Цены','Prices'), price,
    word(price, L('жить дёшево','cheap to live'), L('терпимо','bearable'), L('дорого для новичка','dear for a newcomer'), L('не по карману','hard to afford')) .. L(', комната $',', a room $') .. rent,
    L('Комната и простая еда съедают ','A room and plain food take ') .. clamp(round(share * 100), 5, 200) .. L('% обычного жалованья.','% of the usual wage.'),
    L('Койка в общежитии стоит на треть меньше комнаты.','A dorm bed costs a third less than a room.'),
    { { L('Жильё','Housing'), 'housing' }, { L('Магазины','Shops'), 'shop' } })

  local edu = open(2) and 10 or (t.class or 1) >= 2 and 6 or open(1) and 4 or 1
  add('edu', L('Учёба','Education'), edu, open(2) and L('есть университет','there is a university') or edu == 6 and L('школа и училище','school and college') or edu == 4 and L('только школа','a school only') or L('учиться негде','nowhere to study'),
    L('Диплом открывает места с жалованьем в полтора-два раза выше.','A diploma opens jobs that pay one and a half to two times more.'),
    open(2) and L('Можно получить высшее образование.','You can get a degree here.') or L('За университетом придётся ехать.','You will have to travel for a university.'),
    { { L('Учёба','Study'), 'edu_law', 1 }, { L('Газета','Newspaper'), 'press' } })

  local main = not t.roadNet or t.roadNet == W.mainNet
  local tr = clamp(1 + (main and 3 or 0) + (t.station and 3 or 0) + (t.air and 2 or 0) + ((d.road or 5) >= 7 and 1 or 0), 1, 10)
  add('way', L('Транспорт','Transport'), tr, (t.air and L('поезд, автобус, самолёт','train, coach, plane')) or (t.station and L('есть вокзал','there is a station')) or (main and L('только дорога и автобус','road and coach only')) or L('дорог почти нет','hardly any roads'),
    L('Качество дорог ','Road quality ') .. (d.road or 5) .. '/10.', tr <= 4 and L('Уехать отсюда сложнее: выручат попутки и своя повозка.','Leaving is harder: try lifts or your own cart.') or L('Отсюда легко добраться до соседей.','Neighbouring towns are easy to reach.'),
    { { L('Касса','Tickets'), 'transit', 1 }, { L('Автостоп','Hitchhike'), 'transit', 3 } })

  local comf = clamp(round((d.clean + d.care + d.safe) / 3 * 0.7 + (t.power or 50) / 100 * 3), 1, 10)
  add('comf', L('Уют','Comfort'), comf, word(comf, L('жить приятно','pleasant to live in'), L('обычный быт','ordinary life'), L('быт скромный','modest life'), L('живут трудно','life is hard')),
    (t.power or 0) >= 65 and L('Свет дают без перебоев.','Power runs without outages.') or L('Вечерами отключают свет.','The lights go out in the evenings.'),
    L('Складывается из чистоты, медицины, безопасности и света.','Combines cleanliness, medicine, safety and power.'),
    { { L('Погулять','Go for a walk'), 'go_walk' }, { L('Люди','People'), 'place', 3 } })
  return out
end

function Know.visitedCityIds()
  local out = {}
  for cid in pairs(Know.visited) do out[#out + 1] = cid end
  return out
end

function Know.pack()
  if Know.activeCid and Know.facts[Know.activeCid] and V.Store then
    V.Store.writeCityNotes(Know.activeCid, serializeFacts(Know.facts[Know.activeCid]))
  end
  local vis = {}
  for cid, d in pairs(Know.visited) do
    vis[#vis + 1] = cid .. ':' .. d .. ':' .. (Know.seenDay[cid] or d)
  end
  local cts = {}
  for _, c in ipairs(Know.contacts) do
    cts[#cts + 1] = table.concat({esc(c.name), esc(c.role), c.cid, c.trust}, ':')
  end
  return table.concat(vis, ',') .. '|' .. table.concat(cts, ';')
end

function Know.unpack(raw)
  Know.visited, Know.seenDay, Know.facts, Know.contacts, Know.activeCid = {}, {}, {}, {}, nil
  if not raw or raw == '' then return end
  local vpart, cpart = raw:match('^([^|]*)|(.*)$')
  for item in (vpart or ''):gmatch('[^,]+') do
    local cid, fd, sd = item:match('^(%d+):(%d+):(%d+)$')
    if cid then cid = tonumber(cid); Know.visited[cid] = tonumber(fd); Know.seenDay[cid] = tonumber(sd) end
  end
  for item in (cpart or ''):gmatch('[^;]+') do
    local nm, rl, cid, tr = item:match('^([^:]*):([^:]*):(%d+):(%d+)$')
    if nm then
      Know.contacts[#Know.contacts + 1] = { id = #Know.contacts + 1, name = unesc(nm), role = unesc(rl), cid = tonumber(cid), trust = tonumber(tr) }
    end
  end
end

V.Know = Know
App.reg('knowledge', Know)
