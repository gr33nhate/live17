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
  local rec = { id = #Know.contacts + 1, name = name, role = role, cid = cid, trust = clamp(50 + (trustDelta or 0), 0, 100) }
  Know.contacts[#Know.contacts + 1] = rec
  V.dirty = true
  return rec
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
