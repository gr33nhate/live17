-- Fate: how a life begins and the story that goes through it. The beginnings, the stories and their words are those
-- of the old game (src/13_story.lua), carried over as they were; what they change is turned into the things of
-- this world by the small adapters below. A dollar of the old game is forty cents here: the sums in the texts
-- are counted over when they are shown.
local S = Sim
local L, U, Hero, Town, W, K = S.L, S.U, S.Hero, S.Town, S.W, S.K
local scr = U.screens
local max, min, clamp = math.max, math.min, S.clamp
local Story = {}
S.Story = Story
local RATE = 40
Story.RATE = RATE
local function T(v) return v and L(v[1], v[2]) or '' end
local function hero() return S.st.hero end

-- Story amounts use the original scale. All shared effects pass through the same rules as scenes.
local function effect(fx, cid)
  local parts, why = S.Self.apply(fx, { town = S.st.towns[cid or hero().town], unit = RATE, from = 'world', to = 'world', pay = 'story' })
  if not parts then S.note(why); return false end
  return true
end
local function invest(cid, id, cost, fame)
  return effect({ civicWork = id, price = cost and cost * RATE, fame = fame, mark = 'generous' }, cid)
end
local OWN = { energy = 1, mood = 1, health = 1, traits = 1, stats = 1, hasRec = 1, tent = 1, noKin = 1, outcast = 1 }
local p = setmetatable({}, {
  __index = function(_, k)
    local h = hero()
    if k == 'cash' then return h.cash // RATE
    elseif k == 'debt' then return (h.debt or 0) // RATE
    elseif k == 'stress' then return 100 - h.mood
    elseif k == 'weeksExp' then return h.shifts // 6
    elseif k == 'home' or k == 'startCid' then return h.born or h.town
    elseif k == 'edu' then return h.edu + 1
    elseif k == 'rations' then return h.stock // 2
    elseif OWN[k] then return h[k] end
  end,
  __newindex = function(_, k, v)
    local h = hero()
    if k == 'cash' then
      effect({ cash = v - h.cash // RATE })
    elseif k == 'debt' then h.debt = v > 0 and v * RATE or nil
    elseif k == 'stress' then effect({ mood = 100 - v - h.mood })
    elseif k == 'energy' or k == 'mood' then effect({ [k] = v - h[k] })
    elseif k == 'health' then effect({ health = v - h.health })
    elseif k == 'home' then h.born = v
    elseif k == 'edu' then h.edu = clamp(max(h.edu, v - 1), 0, 3)
    elseif k == 'rations' then effect({ stock = v * 2 - h.stock })
    elseif k == 'hasRec' then effect({ rec = v })
    elseif k == 'tent' and v then effect({ itemId = 7 })
    elseif k == 'bagType' and v > 0 then S.Things.pack(v)
    elseif k == 'meds' then for _ = 1, v do effect({ itemId = 2 }) end
    elseif k == 'housing' then if v == 'none' then Story.homeless(h) end
    elseif k == 'noKin' then h.noKin = v; if v then Story.alone(h) end
    elseif OWN[k] then h[k] = v
    else error('unknown story effect: ' .. k) end
  end })
-- nobody of the family is left in the town, and no home of theirs
function Story.alone(h)
  for i = #h.pp, 1, -1 do if h.pp[i].kin then table.remove(h.pp, i) end end
  if h.home and h.home.kin then h.home = nil end
end
function Story.homeless(h) if h.home and not h.home.own then h.home = nil end end
local function at(cid) return hero().town == cid end
local function pay(_, n)
  local h = hero()
  if h.cash < n * RATE then S.note(S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(n * RATE))); return false end
  effect({ cash = -n })
  return true
end
-- a home of the hero's own in a town: a small house that stands there becomes his, in the given condition
local function giveHome(cid, cond)
  local h, t = hero(), S.st.towns[cid]
  local best
  for i = 1, #t.plots do
    local k, q = Town.at(t, i)
    if k and k.cap > 0 and k.cap <= 8 and Town.isOpen(t, i) and Town.ownerOf(q) == 0 then best = i; break end
  end
  if not best then best = Town.build(t, K.by.house, true, 2) end
  if not best then return end
  local q = t.plots[best]
  S.st.outside = S.st.outside + Town.numOf(q)
  t.plots[best] = Town.setCond((q & ~(255 << 8)) | 2 << 16, cond)
  Town.touch(t)
  h.home = { town = cid, plot = best, own = true }
end
local function owned(cid)
  local h = hero()
  local home = h.home
  if home and home.own and home.town == cid then return { cond = Town.condOf(S.st.towns[cid].plots[home.plot]) } end
end
-- the condition of the house the aunt left. A house that was sold or lost ends the story
local function aunt(s)
  local home = hero().home
  local i = s.plot or home and home.own and home.town == s.home and home.plot
  local q = i and S.st.towns[s.home].plots[i]
  if q and Town.ownerOf(q) == 2 then return Town.condOf(q) end
  s.ended = true -- not lived to its end: it does not count among the seventeen
  S.news({ 'Дом тётки теперь чужой. История на этом кончилась.', 'The aunt\'s house belongs to somebody else now. The story ends here.' }, 0)
  return 0
end
local function shifts(s)
  if s.id == 'rebuild' then return s.localSh or 0 end
  return math.max(0, hero().shifts - (s.wk or 0))
end
local function worked(_, s, weeks) return shifts(s) >= weeks * 6 end
function Story.shift(town)
  local s = S.st.story
  if s and s.id == 'rebuild' and s.ch == 1 and not s.pend and s.home == town then s.localSh = (s.localSh or 0) + 1 end
end
function Story.court()
  local s = S.st.story
  if s and s.id == 'exile' and s.ch == 1 and not s.pend then
    s.wk = hero().shifts
    S.news({ 'Новое дело. Отсчёт двенадцати недель начинается заново.', 'New case. The twelve weeks start over.' }, 0)
  end
end
S.on('night', function()
  local s = S.st.story
  if s and s.ch == 2 and not s.pend and (s.id == 'rebuild' or s.id == 'exile' or s.id == 'air') and at(s.home or s.cid) and not S.st.way then
    s.localDays = (s.localDays or 0) + 1
  end
end)
local function calm(_, n) effect({ mood = n }) end
local function fame(cid, n) effect({ fame = n }, cid) end
local function familyDebt() return ((hero().debt or 0) + RATE - 1) // RATE end
-- A disaster leaves real ruins and displaces residents into the regional population pool.
local function disaster(cid)
  local t, home = S.st.towns[cid], hero().home
  local homes = 0
  for i, p in ipairs(t.plots) do
    if Town.isOpen(t, i) and Town.ownerOf(p) ~= 2 and not (home and home.plot == i) then
      local k = Town.at(t, i)
      if k.cap > 0 then homes = homes + 1 end
      if k.id == 'clinic' or k.id == 'hospital' or k.cap > 0 and homes % 2 == 0 then
        Town.close(t, i, 'disaster')
        t.plots[i] = Town.setCond(t.plots[i], 0)
      end
    end
  end
  t.projects = { untilDay = S.st.day + 5 * 336 }
  Town.touch(t)
end
-- the nth town along the roads from a town
local function nearTown(cid, nth, pred)
  local seen, row, k, found = { [cid] = true }, { cid }, 1, {}
  while row[k] do
    local a = row[k]; k = k + 1
    for _, r in ipairs(W.roadsOf(a)) do
      local b = r[1] == a and r[2] or r[1]
      if not seen[b] then
        seen[b] = true; row[#row + 1] = b
        local t = S.st.towns[b]
        if Town.pop(t) > 0 and (not pred or pred(t)) then found[#found + 1] = b end
      end
    end
  end
  return found[min(nth, #found)] or row[min(nth + 1, #row)] or cid
end
-- The people of the stories: name, what he is to the hero, age (a function when it goes by the hero's own), the kinds of
-- building he works in, a woman. Built when somebody is brought in, so it does not stay in memory
local function cast(k)
  local own = Hero.age()
  local all = {
    akim = { {'Мастер Аким', 'Master Akim'}, {'часовщик, знает жесты','watchmaker, knows signs'}, 64, 'workshop shop market' },
    grisha = { {'Гриша Сиплый', 'Hoarse Gregory'}, {'сидели вместе','former cellmate'}, own + 9 },
    boatswain = { {'Боцман Рябой', 'Pockmarked Boatswain'}, {'с вашего судна','from your ship'}, 52, 'port fishery' },
    yevsey = { {'Евсей', 'Yevsey'}, {'пекарь','baker'}, 66, 'shop market cafe' },
    tikhon = { {'Земляк Тихон', 'Tikhon from home'}, {'приехал следом','followed you'}, own - 1, 'workshop farm market' },
    vera = { {'Вера из артели', 'Vera of the workshop'}, {'староста','elder'}, 44, 'workshop', 1 },
    misha = { {'Ученик Мишка', 'Misha the pupil'}, {'ваш ученик','your pupil'}, 16 },
    rosa = { {'Роза', 'Rosa'}, {'фотограф','photographer'}, 35, 'paper shop market', 1 },
    martha = { {'Соседка Марта', 'Martha next door'}, {'лечила вас травами','cured you with herbs'}, 57, 'market farm', 1 },
    lazar = { {'Лазарь', 'Lazar'}, {'бывший кредитор','former creditor'}, 59, 'bank market' },
    widow = { {'Марфа, вдова Андрея', 'Martha, Andrew\'s widow'}, {'печёт хлеб','bakes bread'}, 33, 'shop market cafe', 1 },
    hans = { {'Пристав Ганс', 'Officer Hans'}, {'играет в шахматы','plays chess'}, 54, 'police townhall' },
    sasha = { {'Сашка с межи', 'Sasha from next door'}, {'ваш ученик','your pupil'}, 13 },
    mrn = { {'Господин Н.', 'Mr N.'}, {'друг вашей тётки',"your aunt's friend"}, 71 },
    maria = { {'Мария с рынка', 'Maria from the market'}, {'землячка','from home'}, 28, 'market', 1 },
    nina = { {'Сестра Нина', 'Sister Nina'}, {'ваша сестра','your sister'}, own + 2, 'shop school market', 1 },
  }
  return all[k]
end
-- somebody the story brings: a person of that town from now on, with a home there and a place of work that suits him
local function befriend(k, cid, trust, role)
  local h, c = hero(), type(k) == 'table' and k or cast(k)
  role = role or c[2]
  for _, q in ipairs(h.pp) do
    -- the same person comes back later in the story: no second one with the same name
    if type(q.name) == 'table' and q.name[1] == c[1][1] then
      if q.town ~= cid then q.town = cid; S.People.settle(q, c[4]) end
      q.role, q.rel = T(role), max(q.rel, trust)
      return q
    end
  end
  local q = { name = c[1], role = T(role), f = c[5] and true or false, sibling = k == 'nina' or nil, n = 1, s = 1, age = c[3], town = cid, rel = trust,
    met = S.st.day, lent = 0, home = 0, work = 0 }
  S.People.settle(q, c[4])
  return S.People.add(q, true)
end
-- somebody of a story is gone for good
local function depart(k)
  local n = cast(k)[1][1]
  for i, q in ipairs(hero().pp) do if type(q.name) == 'table' and q.name[1] == n then table.remove(hero().pp, i); return end end
end
local function kinRoom(cid, q)
  local h, t = hero(), S.st.towns[cid]
  h.noKin = nil; h.born = cid
  q.f, q.kin = true, 3
  for i = 1, #t.plots do
    local k = Town.at(t, i)
    if k and k.cap > 0 and Town.isOpen(t, i) then q.home = i; h.home = { town = cid, plot = i, kin = true }; break end
  end
end
local function say(tag, ru, en) S.news({ ru, en }, 0) end
local function renting()
  local h = hero()
  return h.home and (h.home.rent or h.home.own) and h.home.town == h.town
end
local function train(n) effect({ skill = (n + 1) // 2 }) end
-- where a beginning puts the hero: by the size of the place
local function ranked() local o = {}; for id, t in ipairs(S.st.towns) do o[#o + 1] = { id, Town.pop(t) } end; table.sort(o, function(a, b) return a[2] < b[2] end); return o end
local function village()
  local o = ranked()
  for _, a in ipairs(o) do
    local t = S.st.towns[a[1]]
    if a[2] > 0 and not Town.has(t, 'heal1') and #Hero.vacancies(t) == 0 then return t.id end
  end
  for _, a in ipairs(o) do if a[2] > 0 and not Town.has(S.st.towns[a[1]], 'heal1') then return a[1] end end
  return o[1][1]
end
-- where the doctor sends a hero with weak lungs: the nearest town with no smoke, or the cleanest of all
local function cleanTown(cid)
  local function clean(t) return S.Civic.scales(t).clean end
  local best, top = nil, nil
  local own = clean(S.st.towns[cid])
  local function smoke(t) return Town.count(t, 'factory') + Town.count(t, 'plant') + Town.count(t, 'mine') > 0 end
  local near = nearTown(cid, 1, function(t) return not smoke(t) and clean(t) > own end)
  if near ~= cid and not smoke(S.st.towns[near]) and clean(S.st.towns[near]) > own then return near end
  for id, t in ipairs(S.st.towns) do
    local c = clean(t) - (smoke(t) and 5 or 0)
    if id ~= cid and Town.pop(t) > 0 and (not top or c > top) then best, top = id, c end
  end
  return best or near
end
local function richTown() return 1 end
local function poorTown() local o = ranked(); return o[#o // 3 + S.rnd(max(1, #o // 5))][1] end
local function millTown()
  local best = 1
  for _, t in ipairs(S.st.towns) do if Town.scan(t).prod > Town.scan(S.st.towns[best]).prod then best = t.id end end
  return best
end

-- ============================================================================
local ORIGINS = {
  { id = 'plain', story = 'letter', t = {'Обычная жизнь', 'An ordinary life'},
    d = {'Родной город, немного денег, никаких тайн', 'Home town, a little money, no secrets'} },
  { id = 'village', story = 'road', native = true, pick = village, t = {'Глухая деревня', 'A forgotten village'},
    d = {'Ни врача, ни хорошего места, в кармане $6', 'No doctor, no good post, $6 in your pocket'},
    go = function(p)
      p.cash, p.rations, p.edu = 6, 4, 1
      train(14)
    end },
  { id = 'ruins', story = 'rebuild', native = true, pick = poorTown, t = {'Город в руинах', 'A town in ruins'},
    d = {'Половина домов в руинах. Ваш дом ещё стоит', 'Half the homes lie in ruins. Yours still stands'},
    go = function(p, cid)
      p.cash, p.rations, p.noKin = 16, 3, true
      giveHome(cid, 2)
      disaster(cid)
      train(8)
    end },
  { id = 'lame', story = 'own_way', pick = richTown, t = {'Богатый город, хромая нога', 'Rich town, a lame leg'},
    d = {'Деньги есть, но каждый шаг даётся труднее', 'You have money, but every step is harder'},
    go = function(p) p.cash = 110; effect({ body = { 'legs', 1 }, itemId = 15 }); p.stats[6] = min(10, p.stats[6] + 1) end },
  { id = 'face', story = 'face', pick = richTown, t = {'Богатый город, обожжённое лицо', 'Rich town, a burned face'},
    d = {'На вас оглядываются, в контору не зовут', 'People stare and offices do not call back'},
    go = function(p) p.cash = 95; p.traits.scar = true; p.stats[2] = min(10, p.stats[2] + 1) end },
  { id = 'lungs', story = 'air', pick = millTown, t = {'Слабые лёгкие', 'Weak lungs'},
    d = {'Врач велит уехать из заводского дыма', 'The doctor tells you to leave the factory smoke'},
    go = function(p) p.cash = 58; effect({ body = { 'lungs', 1 } }); p.meds = 2; p.health = 78 end },
  { id = 'deaf', story = 'silence', native = true, t = {'Глухота', 'Deafness'},
    d = {'Руки мастера и тишина вокруг', "A craftsman's hands and silence around"},
    go = function(p, cid)
      p.cash = 40; effect({ body = { 'ears', 2 } }); train(26)
      S.School.tutor(befriend('akim', cid, 48), 7, 1200)
    end },
  { id = 'debt', story = 'debt', native = true, t = {'Семейный долг', 'A family debt'},
    d = {'Отец оставил имя и $180 долга', 'Your father left a name and a $180 debt'},
    go = function(p, cid)
      p.cash = 24
      p.debt = 180
      for k = #hero().pp, 1, -1 do if hero().pp[k].kin == 2 then table.remove(hero().pp, k) end end   -- he left the debt behind
    end },
  { id = 'prison', story = 'second', t = {'После тюрьмы', 'After prison'},
    d = {'Свобода, $11 и запись, которую все видят', 'Freedom, $11 and a record everyone sees'},
    go = function(p, cid)
      p.cash, p.traits.record, p.noKin, p.housing = 11, true, true, 'none'
      p.stats[1] = min(10, p.stats[1] + 1); p.tent = true; p.rations = 3
      befriend('grisha', cid, 40)
    end },
  { id = 'heir', story = 'house', t = {'Наследство', 'The inheritance'},
    d = {'Чужой город и дом, который вот-вот рухнет', 'A strange town and a house about to collapse'},
    go = function(p, cid)
      p.cash, p.noKin = 20, true
      giveHome(cid, 1)
    end },
  { id = 'refugee', story = 'stranger', foreign = true, t = {'Беженец', 'A refugee'},
    d = {'Чужая страна, ни родных, ни знакомых', 'A foreign country, no family, no friends'},
    go = function(p)
      p.cash, p.traits.foreign, p.noKin, p.housing = 9, true, true, 'none'
      p.tent, p.rations = true, 4; p.stats[2] = min(10, p.stats[2] + 1)
    end },
  { id = 'orphan', story = 'sibling', t = {'Сирота ищет сестру', 'An orphan seeks a sister'},
    d = {'Вас разлучили в приюте много лет назад', 'You were parted in an orphanage long ago'},
    go = function(p) p.cash, p.noKin, p.housing = 19, true, 'none' end },
  { id = 'soldier', story = 'comrade', t = {'Солдат после войны', 'A soldier after the war'},
    d = {'Вещмешок, контузия и чужое письмо', 'A kitbag, shell shock and a letter not yours'},
    go = function(p, cid)
      p.cash, p.bagType, p.rations, p.stress, p.health = 22, 3, 5, 38, 80
      p.stats[1], p.stats[2] = min(10, p.stats[1] + 1), min(10, p.stats[2] + 1); p.tent = true; p.traits.shell = true
    end },
  { id = 'sailor', story = 'shore', t = {'Моряк на берегу', 'A sailor ashore'},
    d = {'Судно списали, а ходить по земле вы отвыкли', 'The ship was scrapped and land feels strange'},
    go = function(p, cid)
      p.cash, p.noKin, p.housing, p.bagType = 46, true, 'none', 2
      train(16); train(8)
      befriend('boatswain', cid, 42)
    end },
  { id = 'outcast', story = 'will', native = true, pick = richTown, t = {'Лишённый наследства', 'The disinherited'},
    d = {'Богатая семья, закрытая дверь, один костюм', 'A rich family, a shut door, one good suit'},
    go = function(p) p.cash, p.noKin, p.outcast, p.edu = 14, true, true, max(3, p.edu or 1); p.housing = 'none'; p.stats[5] = min(10, p.stats[5] + 1); effect({ itemId = 4 }) end },
  { id = 'artist', story = 'canvas', t = {'Художник без гроша', 'A penniless artist'},
    d = {'Одна удачная картина, и та у кредитора', 'One good painting, and a creditor has it'},
    go = function(p) p.cash, p.rations = 12, 1; p.stats[6] = min(10, p.stats[6] + 2); p.mood = 60; train(18) end },
  { id = 'exile', story = 'exile', foreign = true, t = {'Ссыльный', 'An exile'},
    d = {'Вас выслали за статью. Отмечаться по пятницам', 'Deported for an article. Report on Fridays'},
    go = function(p)
      p.cash, p.traits.foreign, p.traits.record, p.noKin, p.housing = 30, true, true, true, 'none'
      p.edu = max(3, p.edu or 1); train(20); p.rations = 3
    end },
  { id = 'farmer', story = 'land', native = true, pick = village, t = {'Заложенная земля', 'Mortgaged land'},
    d = {'Свой дом, поле в залоге и $140 банку', 'A house of your own, a mortgaged field and $140 owed'},
    go = function(p, cid)
      p.cash, p.rations, p.noKin = 18, 6, true
      train(24)
      giveHome(cid, 5)
      p.debt = 140
    end },
}
Story.ORIGINS = ORIGINS
local TRAITS = {
  lame = { {'Хромота', 'Limp'}, {'Шаг в полтора раза тяжелее, груз меньше на 4 кг. Помогают трость, транспорт и сидячая работа.', 'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'} },
  scar = { {'Ожоги на лице', 'Facial burns'}, {'В конторы берут неохотно, пока нет полугода стажа. Помогает костюм.', 'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'} },
  lungs = { {'Слабые лёгкие', 'Weak lungs'}, {'Здоровье не выше 90, болезни чаще. Помогают чистый город, тёплое пальто и крыша.', 'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'} },
  deaf = { {'Глухота', 'Deafness'}, {'Разговоры сближают медленнее, в конторы берут реже. Помогает слуховой аппарат (с 1930 г.).', 'Talks bring people closer more slowly. A hearing aid helps (from 1930).'} },
  shell = { {'Контузия', 'Shell shock'}, {'Нервы растут каждый день сами, хуже всего в тишине. Помогают люди, отдых и история, дожитая до конца.', 'Stress grows a little every day. People, rest and a story lived to its end help.'} },
  record = { {'Судимость', 'Criminal record'}, {'Хуже берут на работу, пока не наберёте 26 недель стажа.', 'Hiring is harder until you have 26 weeks of work.'} },
  foreign = { {'Чужак', 'Foreigner'}, {'Доверие растёт медленнее первые 26 недель работы.', 'Trust grows more slowly for the first 26 weeks of work.'} },
}
Story.TRAITS = TRAITS
local NEXT = { { {'Дальше', 'Go on'} } }
local STORIES = {
  letter = function() return { t = {'Старая расписка', 'An old promissory note'},
    { x = {'Разбирая отцовский ящик, вы нашли расписку: некий Евсей из города {c} двадцать лет назад занял денег и не вернул. Бумага пожелтела, но подпись видна.',
           "In your father's drawer you found a note: a man called Yevsey from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},
      o = { { {'Съездить при случае', 'Visit him one day'} } }, aim = {'Доехать до города {c}', 'Travel to {c}'},
      start = function(s, cid) s.cid = nearTown(cid, 2) end, done = function(p, s) return at(s.cid) end },
    { x = {'Евсей оказался стариком в муке по локоть: он держит маленькую пекарню. Прочёл расписку, сел и долго молчал. «Отец ваш нас тогда спас», — сказал он.',
           'Yevsey is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
      o = { { mark = 'greedy', {'Взять $30 — всё, что у него есть', 'Take $30, all he has'}, function(p) p.cash = p.cash + 30 end },
            { mark = 'generous', {'Простить долг', 'Forgive the debt'}, function(p, s) befriend('yevsey', s.cid, 62); p.hasRec = true; calm(p, 10); s.n = 1 end },
            { {'Попросить научить ремеслу', 'Ask to be taught a trade'}, function(p, s) S.School.tutor(befriend('yevsey', s.cid, 45), 20, 800); train(10); train(6); s.n = 2 end } },
      aim = {'Прожить ещё два месяца своей жизнью', 'Live your own life for two more months'}, days = 56, done = function(p, s) if S.st.day - s.day < 56 then return false end; if at(s.cid) then s.n = (s.n or 0) + 10 end return true end },
    { x = {'Пришло письмо из города {c}. Евсей пишет крупными буквами: пекарня расширилась, на вывеске теперь стоит и ваша фамилия. В конверте лежат деньги.',
           'A letter from {c}. Yevsey writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},
      xs = { [0] = {'Пришло письмо из города {c}. Евсей пишет крупными буквами: пекарня долго стояла закрытой, но печь снова тёплая. Зла он не держит. В конверте проценты с долга, до последнего цента.',
             'A letter from {c}. Yevsey writes in large letters: the bakery stood shut for a long while, but the oven is warm again. He bears no grudge. In the envelope is the interest on the debt, to the last cent.'},
           [2] = {'Пришло письмо из города {c}. Евсей пишет крупными буквами: взял нового ученика, но тесто у того не поёт, как у вас. На вывеске теперь и ваша фамилия. В конверте лежат деньги.',
             'A letter from {c}. Yevsey writes in large letters: he has a new pupil, but the dough does not sing for him as it did for you. Your family name is on the sign now. There is money in the envelope.'},
           [10] = {'Евсей живёт через три улицы, но всё равно прислал письмо. Крупными буквами: пекарня долго стояла закрытой, но печь снова тёплая. Зла он не держит. В конверте проценты с долга, до последнего цента.',
             'Yevsey lives three streets away and has sent you a letter all the same. In large letters: the bakery stood shut for a long while, but the oven is warm again. He bears no grudge. In the envelope is the interest on the debt, to the last cent.'},
           [11] = {'Евсей живёт через три улицы, но всё равно прислал письмо. Крупными буквами: пекарня расширилась, на вывеске теперь стоит и ваша фамилия. В конверте лежат деньги.',
             'Yevsey lives three streets away and has sent you a letter all the same. In large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},
           [12] = {'Евсей живёт через три улицы, но всё равно прислал письмо. Крупными буквами: сказать это вслух он постеснялся. На вывеске пекарни теперь и ваша фамилия. В конверте лежат деньги.',
             'Yevsey lives three streets away and has sent you a letter all the same. In large letters: he was too shy to say it aloud. Your family name is on the bakery sign now. There is money in the envelope.'} },
      o = { { {'Сохранить письмо', 'Keep the letter'}, function(p, s) local n = (s.n or 0) % 10; p.cash = p.cash + (n == 1 and 70 or n == 2 and 45 or 12); calm(p, 15) end } } } } end,

  road = function() return { t = {'Дорога из деревни', 'The road out'},
    { x = {'Бабушка говорит: отсюда уезжают один раз. В деревне нет ни врача, ни места, где платят вовремя, а до ближайшего города {c} день пути. На дорогу и первую неделю нужно хотя бы $25.',
           'Your grandmother says people leave this place only once. There is no doctor here and no post that pays on time, and {c} is a day away. You need at least $25 for the road and the first week.'},
      o = NEXT, aim = {'Скопить $25: работа на ферме, ягоды, попутный заработок', 'Save $25: farm work or odd jobs'},
      start = function(s, cid) s.home = cid; s.cid = nearTown(cid, 1, function(t) return Town.pop(t) >= 400 end) end, done = function(p) return p.cash >= 25 end },
    { x = {'Деньги собраны. Вечером к вам пришёл сосед: деревня решила копать колодец, не хватает $20 и рабочих рук. «Уедешь — поймём», — сказал он.',
           'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},
      o = { { {'Отдать $20 на колодец', 'Give $20 for the well'}, function(p, s)
                if not invest(s.home, 'well', 20, 20) then return false end
                p.energy = max(5, p.energy - 20); s.n = 1; calm(p, 10)
                say(L('Колодец','Well'), 'Деревня получила чистую воду.', 'The village has clean water now.')
              end },
            { {'Беречь деньги и ехать', 'Keep the money and go'} } },
      aim = {'Добраться до города {c}', 'Reach {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Город {c}. Трамвайный звон, вывески, никто не здоровается. Здесь не знают, чей вы и откуда. Можно стать кем угодно, но начать придётся с угла под крышей.',
           '{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},
      o = NEXT, aim = {'Снять жильё и отработать четыре недели', 'Rent a place and work four weeks'}, weeks = 4, done = function(p, s) return renting() and worked(p, s, 4) end },
    { x = {'Из деревни пришло письмо. Бабушка просит не присылать денег, а приехать на праздник. Внизу чужой рукой приписано: «Молодые спрашивают, как ты это сделал<|а>».',
           'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
      xs = { {'Из деревни пришло письмо и пузырёк колодезной воды, запечатанный воском. Бабушка просит не присылать денег, а приехать на праздник. Внизу чужой рукой: «Молодые спрашивают, как ты это сделал<|а>».',
             'A letter came from the village with a small bottle of water from the well, sealed with wax. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'} },
      o = { { {'Позвать молодых к себе', 'Invite the young ones'}, function(p, s) befriend('tikhon', s.cid, 58); calm(p, 12) end },
            { {'Послать домой $15', 'Send $15 home'}, function(p, s) if not pay(p, 15) then return false end; fame(s.home, 15); calm(p, 18) end } } } } end,

  rebuild = function() return { t = {'Поднять город', 'Raise the town'},
    { x = {'Половина улиц лежит кирпичом. Колодцы засыпаны, врач уехал, ночью горит один фонарь — у вас. Люди ночуют в подвалах и смотрят на ваш дом: он стоит, значит, стоять можно.',
           'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
      o = { { mark = 'kind', {'Разбирать завалы вместе со всеми', 'Clear rubble with everyone'}, function(p, s) p.energy = max(5, p.energy - 25); fame(s.home, 8) end } },
      start = function(s, cid) s.home = cid; s.cid = cid end,
      aim = {'Отработать здесь 3 недели или починить свой дом до 4/10', 'Work here for 3 weeks or repair your house to 4/10'},
      weeks = 3, done = function(p, s) local h = owned(s.home); return at(s.home) and worked(p, s, 3) or (h and h.cond >= 4) end },
    { x = {'На площади собрались люди. Денег хватит на одно дело, и спорят до крика. Потом все замолчали и повернулись к вам.',
           'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
      o = { { {'Колодцы и вывоз мусора ($15 своих)', 'Wells and rubbish ($15 of yours)'}, function(p, s) if not invest(s.home, 'water', 15, 15) then return false end end },
            { {'Открыть медпункт ($15 своих)', 'Open a medical post ($15 of yours)'}, function(p, s) if not invest(s.home, 'clinic', 15, 15) then return false end end },
            { {'Ночной дозор ($5 своих)', 'A night watch ($5 of yours)'}, function(p, s) if not invest(s.home, 'patrol', 5, 12) then return false end; p.stress = clamp(p.stress + 8, 0, 100) end } },
      aim = {'Прожить здесь полгода', 'Live here for half a year'}, days = 168, here = true, done = function(p, s) return (s.localDays or 0) >= 168 and at(s.home) end },
    { x = {'На углу открылась лавка. Не склад помощи, а лавка с ценником и ворчливым хозяином. Вас зовут в ратушу: «Город надо кому-то вести. Мы подпишемся за вас».',
           'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
      o = { { {'Согласиться и готовиться к выборам', 'Agree and prepare for the election'}, function(p, s) fame(s.home, 35); p.hasRec = true end },
            { {'Отказаться: хватит своего дома', 'Refuse: your own house is enough'}, function(p) calm(p, 20) end } } } } end,

  own_way = function() return { t = {'По-своему', 'Your own way'},
    { x = {'Вы привыкли: сначала видят недуг, потом вас. В газете мелкое объявление: в городе {c} мастера и служащие с увечьями держат общую артель. Им нужны руки и головы.',
           'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
      o = { { {'Запомнить адрес', 'Remember the address'} } }, aim = {'Доехать до города {c}', 'Travel to {c}'},
      start = function(s, cid) s.cid = nearTown(cid, 1, function(t) return Town.count(t, 'workshop') > 0 end) end, done = function(p, s) return at(s.cid) end },
    { x = {'В артели шумно. Никто не жалеет и не отводит глаз. Староста Вера показывает полки: «Чего хочешь? Ремесло, вещь, которая облегчит день, или людей, к которым можно прийти?»',
           'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},
      o = { { {'Ремесло: учиться у мастеров', 'A craft: learn from the masters'}, function(p) S.Body.gain(4, 900); S.note(L('Мастера учат вас столярному делу.', 'The masters teach you carpentry.')); train(14); train(10) end },
            { {'Вещь ($10 за материал)', 'A thing ($10 for materials)'}, function(p)
                if not pay(p, 10) then return false end
                local BP, h = S.BodyParts, hero()
                local id = BP.get(h, 'legs') >= 1 and 15 or BP.get(h, 'ears') >= 1 and 16 or BP.get(h, 'lungs') >= 1 and 17 or 4
                -- what the hero has already is not made twice
                for _, k in ipairs({ id, 5, 17, 4 }) do id = k; if (h.things and h.things[k] or 0) == 0 then break end end
                effect({ itemId = id })
                S.news({ 'Вам сделали: {1}.', 'They made you: {1}.' }, 0, S.Things.name(id))
              end },
            { {'Людей', 'People'}, function(p, s) befriend('vera', s.cid, 64); p.hasRec = true; calm(p, 10) end } },
      aim = {'Отработать 12 недель на любой работе', 'Work 12 weeks at any job'}, weeks = 12, done = function(p, s) return worked(p, s, 12) end },
    { x = {'На улице вас остановил парень лет шестнадцати. У него та же беда, и он смотрит на вас так, будто вы знаете ответ. «Вас взяли. Как?»',
           'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
      o = { { {'Рассказать всё честно и помочь', 'Tell him honestly and help'}, function(p) local c = hero().town; befriend('misha', c, 60); fame(c, 12); calm(p, 20) end },
            { {'Дать адрес артели', 'Give him the address'}, function(p) calm(p, 10) end } } } } end,

  face = function() return { t = {'Лицо', 'The face'},
    { x = {'В зеркало вы смотрите только по делу. На улице вас остановила женщина с фотоаппаратом: «Роза, портреты. Красивых я уже наснимала, они все одинаковые. Посидите для меня?»',
           'You look in the mirror only on business. A woman with a camera stopped you in the street: "Rosa, portraits. I have had enough of the beautiful ones, they are all alike. Will you sit for me?"'},
      o = { { {'Сесть перед камерой', 'Sit for the camera'}, function(p, s) s.n = 1; befriend('rosa', hero().town, 40); fame(hero().town, 6); calm(p, 8) end },
            { {'Попросить научить снимать', 'Ask to be taught to take pictures'}, function(p) S.School.tutor(befriend('rosa', hero().town, 40), 23, 600); train(12) end } },
      aim = {'Отработать шесть недель на любой работе', 'Work six weeks at any job'}, weeks = 6, done = function(p, s) return worked(p, s, 6) end },
    { x = {'Вы сняли всю свою улицу. На карточках люди смотрят прямо: при вас никто не боится выйти плохо. Роза перебирает снимки и молчит. Для неё это похвала.',
           'You have photographed the whole of your street. In the prints people look straight at you: with you nobody is afraid of looking bad. Rosa goes through them and says nothing. From her that is praise.'},
      xs = { {'Портрет висит в витрине. Люди сначала смотрят на шрам, потом возвращаются посмотреть на глаза. Роза считает тех, кто вернулся: «Сорок один. У мэра было двое».',
             'The portrait hangs in a shop window. People look at the scar first, then come back to look at the eyes. Rosa counts those who come back: "Forty-one. The mayor had two."'} },
      o = { { {'Устроить выставку ($15)', 'Hold an exhibition ($15)'}, function(p) if not pay(p, 15) then return false end; fame(hero().town, 22); calm(p, 8) end },
            { {'Попросить рекомендацию', 'Ask for a recommendation'}, function(p) p.hasRec = true; calm(p, 4) end } },
      aim = {'Подружиться с кем-нибудь по-настоящему', 'Make a real friend of somebody'},
      done = function() for _, q in ipairs(hero().pp) do if not q.kin and q.rel >= 60 then return true end end end },
    { x = {'Роза принесла конверт. В нём все ваши снимки, от первого до вчерашнего. «Заметь, — говорит, — шрам один и тот же. Лицо каждый раз разное».',
           'Rosa brought an envelope. In it are all the pictures of you, from the first to yesterday\'s. "Look," she says, "the scar is the same. The face is a different one every time."'},
      o = { { {'Повесить вчерашний на стену', 'Hang yesterday\'s on the wall'}, function(p) calm(p, 25); befriend('rosa', hero().town, 62) end },
            { {'Оставить себе самый первый', 'Keep the very first'}, function(p) calm(p, 15); fame(hero().town, 8) end } } } } end,

  air = function() return { t = {'Чистый воздух', 'Clean air'},
    { x = {'Врач послушал вас, потом заводскую трубу за окном. «Кому-то из вас двоих надо уехать. Труба не поедет». На рецепте одно слово: {c}.',
           'The doctor listened to you, then to the factory chimney outside. "One of you two must leave. The chimney will not." There is one word on the prescription: {c}.'},
      start = function(s, cid) s.cid1 = cid; s.cid = cleanTown(cid) end,
      o = { { {'Спрятать рецепт в карман', 'Put the prescription in your pocket'} },
            { {'Спросить, сколько у вас времени', 'Ask how long you have'}, function(p) S.note(L('«Больше, чем у трубы», ответил врач и выписал ещё и прогулки.', '"Longer than the chimney has," said the doctor, and prescribed walks as well.')); calm(p, 5) end } },
      aim = {'Добраться до города {c}', 'Reach {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'{c}. Воздух пахнет сеном, и больше ничем. Соседка Марта считает ваши вдохи вслух и заваривает что-то горькое. «К осени будешь дышать как корова», — обещает она. Это похвала.',
           '{c}. The air smells of hay and nothing else. Your neighbour Martha counts your breaths aloud and brews something bitter. "By autumn you will breathe like a cow," she promises. It is praise.'},
      o = { { {'Пить горькое каждый день', 'Drink the bitter stuff every day'}, function() effect({ health = 10, mood = -2 }) end },
            { {'Каждое утро ходить на холм', 'Walk up the hill every morning'}, function(p) calm(p, 12) end } },
      aim = {'Прожить здесь двенадцать недель', 'Live here for twelve weeks'}, days = 84, here = true, done = function(p, s) return (s.localDays or 0) >= 84 and at(s.cid) end },
    { x = {'Вы поднялись на холм и только наверху заметили, что ни разу не остановились. Внизу Марта показывает на вас соседям ложкой: «Моя работа».',
           'You climbed the hill and only at the top noticed that you had not stopped once. Below, Martha points at you with a spoon for the neighbours: "My work."'},
      o = { { {'Спуститься и обнять Марту', 'Go down and hug Martha'}, function(p, s) S.BodyParts.set(hero(), 'lungs', 0, true); befriend('martha', s.cid, 62); calm(p, 15) end },
            { {'Крикнуть с холма что-нибудь длинное', 'Shout something long from the hill'}, function(p) S.BodyParts.set(hero(), 'lungs', 0, true); calm(p, 25) end } } } } end,

  silence = function() return { t = {'Тишина', 'Silence'},
    { x = {'Мастер Аким говорит с вами руками. Сегодня он принёс часы, от которых отказались трое: «Стучат, а где, не поймут. Им мешают уши».',
           'Master Akim talks to you with his hands. Today he brought a clock that three others had given up: "It knocks, and they cannot tell where. Their ears are in the way."'},
      o = { { {'Разобрать, слушая пальцами', 'Take it apart, listening with your fingers'}, function() train(10) end },
            { {'Попросить показать ещё раз', 'Ask to be shown once more'}, function(p) train(6); calm(p, 6) end } },
      aim = {'Довести ремесло до 40', 'Bring your craft to 40'}, done = function() return hero().skill >= 40 end },
    { x = {'Часы пошли. О вас заговорили, вы прочли это по губам. Приходят двое: хозяин зовёт на хорошее место, а мать глухой девочки просит научить дочь хоть чему-нибудь.',
           'The clock runs. People talk about you; you read it on their lips. Two came: an owner offers a good post, and the mother of a deaf girl asks you to teach her daughter anything at all.'},
      o = { { mark = 'kind', {'Учить девочку', 'Teach the girl'}, function(p) fame(hero().town, 12); calm(p, 14) end },
            { {'Взять у хозяина рекомендацию', 'Take the owner\'s recommendation'}, function(p) p.hasRec = true; train(8) end } },
      aim = {'Отработать десять недель на любой работе', 'Work ten weeks at any job'}, weeks = 10, done = function(p, s) return worked(p, s, 10) end },
    { x = {'Аким отдал вам свои инструменты и записку: «Тишину не чинят. В ней работают». Сам сидит рядом и ждёт, пока вы дочитаете.',
           'Akim gave you his tools and a note: "Silence is not mended. One works in it." He sits beside you and waits for you to finish reading.'},
      o = { { {'Обнять старика', 'Hug the old man'}, function(p) effect({ itemId = 5 }); calm(p, 25) end },
            { {'Ответить руками: «Тогда за работу»', 'Answer with your hands: "Then to work"'}, function(p) effect({ itemId = 5 }); calm(p, 12); train(8) end } } } } end,

  debt = function() return { t = {'Отцовский долг', "Father's debt"},
    { x = {'Отец оставил фамилию, дырявую шляпу и $180 долга. Кредитор Лазарь не злой человек, он просто считает. «$5 в неделю, — сказал он, — и мы с вами даже подружимся».',
           'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "$5 a week," he said, "and we might even become friends."'},
      o = NEXT, aim = {'Снизить долг до $90 (страница «Судьба»)', 'Bring the debt down to $90 (the Fate page)'},
      start = function(s, cid) s.cid = cid end, done = function() return familyDebt() <= 90 end },
    { x = {'Лазарь пришёл сам. «Половина. Уважаю. Есть способ закрыть остальное за вечер: отвезти чемодан и не спрашивать, что внутри».',
           'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},
      o = { { mark = 'crook', {'Отвезти чемодан (риск суда)', 'Carry the suitcase (risk of court)'}, function(p, s)
                p.debt = 0
                if S.rnd(100) <= 40 then effect({ case = { 'carry', 70, 14, 3 } }, s.cid); S.note(L('На вокзале вас остановил патруль. Назначен суд.', 'A patrol stopped you at the station. A trial is set.'))
                else S.note(L('Долг закрыт. Что было в чемодане, вы не узнали.', 'The debt is closed. You never learned what was inside.')) end
              end },
            { {'Отказаться и платить как платили', 'Refuse and keep paying'}, function(p) calm(p, 5); p.hasRec = true end } },
      aim = {'Закрыть долг полностью', 'Pay the debt off'}, done = function() return familyDebt() <= 0 end },
    { x = {'Лазарь вернул расписку. На обороте почерк отца: «Занял не на карты. На лекарства маленькому. Он<|а> поймёт». Маленьким были вы.',
           "Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},
      o = { { {'Сохранить расписку', 'Keep the paper'}, function(p, s) calm(p, 30); befriend('lazar', s.cid, 60) end } } } } end,

  comrade = function() return { t = {'Письмо товарища', "A comrade's letter"},
    { x = {'В подкладке вещмешка лежит письмо. Андрей отдал его в последнюю ночь: «Если что, отвези сам. Почте не верь». На конверте город {c} и ни улицы, ни дома.',
           'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
      o = { { {'Отвезти', 'Deliver it'} }, { {'Сначала прочесть', 'Read it first'}, function(p, s) s.n = 1; p.stress = clamp(p.stress + 8, 0, 100)
              S.note(L('«Сынок, мосты строить труднее, чем взрывать. Поэтому строй». Дальше вы читать не стали и заклеили конверт.', '"Son, bridges are harder to build than to blow up. So build them." You read no further and sealed the envelope again.')) end } },
      start = function(s, cid) s.cid = nearTown(cid, 2) end, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Адрес подсказал почтальон. Дверь открыла женщина с мукой на руках и сразу всё поняла по вашей шинели. За её юбкой прячется мальчик с глазами Андрея. Писем от него не было два года.',
           'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
      o = { { mark = 'honest', {'Отдать письмо и рассказать правду', 'Give the letter and tell the truth'}, function(p, s) befriend('widow', s.cid, 58); calm(p, 12); s.n = 2 end },
            { {'Сказать, что он погиб героем', 'Say he died a hero'}, function(p, s) befriend('widow', s.cid, 48); p.stress = clamp(p.stress + 6, 0, 100) end },
            { {'Оставить письмо и $15', 'Leave the letter and $15'}, function(p, s) if not pay(p, 15) then return false end; befriend('widow', s.cid, 52); calm(p, 6) end } },
      aim = {'Вернуться к мирной жизни: отработать 8 недель', 'Return to peaceful life: work 8 weeks'}, weeks = 8, done = function(p, s) return worked(p, s, 8) end },
    { x = {'Ночью вы впервые не проснулись от тишины. Утром посылка: каравай и листок в косую линейку. Мальчик пишет, что решил стать тем, кто строит мосты, и спрашивает, были ли вы с папой на мосту.',
           'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
      o = { { {'Написать ему всё, что помните', 'Write all you remember'}, function(p) p.traits.shell = nil; calm(p, 25) end },
            { {'Послать готовальню · $8', 'Send a drawing set · $8'}, function(p) if not pay(p, 8) then return false end; p.traits.shell = nil; calm(p, 22); p.hasRec = true end } } } } end,

  shore = function() return { t = {'Берег', 'The shore'},
    { x = {'Земля не качается, и от этого тошнит. Боцман говорит: «Всё, приплыли. Теперь учись жить там, где дом не двигается». Контора выдала расчёт и адрес ночлежки.',
           'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
      o = NEXT, start = function(s, cid) s.cid = nearTown(cid, 2, function(t) return W.around(t, 'w') > 0 end) end, aim = {'Снять жильё и отработать 4 недели', 'Rent a place and work 4 weeks'}, weeks = 4, done = function(p, s) return renting() and worked(p, s, 4) end },
    { x = {'Боцман принёс новость, пахнущую смолой: в городе {c} стоит ваша «Чайка». Не разобрали! Её поставили на прикол и ищут тех, кто знает машину.',
           'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},
      o = { { {'Поехать посмотреть', 'Go and see'} }, { ends = true, {'Не бередить', 'Let it lie'}, function(p) calm(p, 6)
              S.note(L('Вы остались на берегу. «Чайка» иногда снится, чаще к дождю.', 'You stayed ashore. The "Seagull" comes to you in dreams sometimes, mostly before rain.')) end } }, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'«Чайка» стоит ржавая, чужая и родная. Хозяин предлагает: вернуть её в рейс или поставить навсегда у набережной и открыть в ней столовую. «Вам решать. Вы её слышите».',
           'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
      o = { { {'В рейс: взять долю и отпустить', 'To sea: take a share and let go'}, function(p) p.cash = p.cash + 65; calm(p, 10) end },
            { {'К набережной: столовая «Чайка»', 'To the quay: the Seagull canteen'}, function(p, s) befriend('boatswain', s.cid, 72, {'кок столовой «Чайка»','cook at the Seagull'}); fame(s.cid, 25); p.cash = p.cash + 20; calm(p, 20) end } } } } end,

  will = function() return { t = {'Закрытая дверь', 'The shut door'},
    { x = {'Отец сказал это при гостях, не повышая голоса. Теперь у вас костюм, воспитание и нет ключа. Старый дворецкий сунул вам в карман свёрток с хлебом: «Вы ещё удивите их, молод<ой человек|ая госпожа>».',
           'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},
      o = NEXT, start = function(s, cid) s.cid = cid end, aim = {'Заработать самому: 10 недель стажа', 'Earn your own way: work 10 weeks'}, weeks = 10, done = function(p, s) return worked(p, s, 10) end },
    { x = {'Дворецкий ждёт у вашей проходной. Отец болен и никого не подпускает. «Он не попросит. Но кресло у окна повернул к воротам».',
           'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
      o = { { {'Прийти', 'Come'}, function(p, s) s.n = 1; calm(p, 6) end }, { {'Написать письмо', 'Write a letter'}, function(p, s) s.n = 2 end }, { {'Не приходить', 'Stay away'}, function(p, s) s.n = 3; p.stress = clamp(p.stress + 10, 0, 100) end } },
      aim = {'Прожить ещё два месяца', 'Live two more months'}, days = 56, done = function(p, s) return S.st.day - s.day >= 56 end },
    { x = {'Нотариус снял шляпу и протёр очки. Завещание переписали за день до конца. Дом уходит городу под больницу, а вам конверт: «Я видел тебя у проходной. Ты держал<|а> спину. Прости. Я не умел иначе».',
           'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
      xs = { {'Нотариус снял шляпу и протёр очки. Завещание переписали в тот вечер, когда вы пришли. Дом уходит городу под больницу, а вам конверт: «Ты сидел<|а> у окна и молчал<|а>. Это был лучший наш разговор. Прости. Я не умел иначе».',
             'The notary took off his hat and wiped his glasses. The will was rewritten on the evening you came. The house goes to the town as a hospital, and for you there is an envelope: "You sat by the window and said nothing. It was the best talk we ever had. Forgive me. I did not know how else."'},
           {'Нотариус снял шляпу и протёр очки. Ваше письмо нашли у отца под подушкой, зачитанное до дыр. Дом уходит городу под больницу, а вам конверт: «Отвечаю, как умею. Прости».',
             'The notary took off his hat and wiped his glasses. Your letter was found under your father\'s pillow, worn through with reading. The house goes to the town as a hospital, and for you there is an envelope: "I answer as best I can. Forgive me."'} },
      o = { { {'Взять $150 и помнить', 'Take the $150 and remember'}, function(p) p.cash = p.cash + 150; calm(p, 10) end },
            { {'Отдать деньги на больницу', 'Give the money to the hospital'}, function(p, s) if not invest(s.cid, 'gift', nil, 35) then return false end; p.hasRec = true; calm(p, 22) end } } } } end,

  canvas = function() return { t = {'Картина', 'The painting'},
    { x = {'Вы написали сотню холстов и одну картину. Её забрал кредитор за долг в $12, а теперь говорят, что она висит в городе {c} в гостиной и гости перед ней замолкают.',
           'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
      o = { { {'Увидеть её ещё раз', 'See it once more'} } }, start = function(s, cid) s.cid = nearTown(cid, 2, function(t) return Town.pop(t) >= 400 end) end,
      aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Хозяйка гостиной не знала имени автора. Она предлагает три вещи: заказ на портрет, уроки рисования для её детей или саму картину, но за $30.',
           'The lady of the house did not know the author. She offers three things: a portrait commission, drawing lessons for her children, or the picture itself, but for $30.'},
      o = { { {'Писать портрет', 'Paint the portrait'}, function(p, s) p.cash = p.cash + 28; p.energy = max(5, p.energy - 20); fame(s.cid, 8); s.n = 1 end },
            { {'Учить детей рисовать', 'Teach children to draw'}, function(p, s) p.cash = p.cash + 10; train(15); p.hasRec = true; s.n = 2; calm(p, 8) end },
            { {'Выкупить картину · $30', 'Buy the picture back · $30'}, function(p, s) if not pay(p, 30) then return false end; s.n = 3; calm(p, 18) end } },
      aim = {'Прожить полгода и не бросить кисть', 'Live half a year without giving up the brush'}, days = 168, done = function(p, s) return S.st.day - s.day >= 168 end },
    { x = {'Вторая картина пришла сама, под утро. Вы отошли к двери, посмотрели и поняли, что больше не спрашиваете, хорошо ли это. Столичный музей прислал человека с рулеткой.',
           'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},
      xs = { {'После портрета пошли заказы, а вторая картина пришла сама, под утро, между двумя купцами и одной собакой. Вы отошли к двери и поняли, что больше не спрашиваете, хорошо ли это. Столичный музей прислал человека с рулеткой.',
             'After the portrait came commissions, and the second picture came by itself towards dawn, between two merchants and a dog. You stepped back to the door and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},
           {'Ваш ученик спросил, почему вы учите, а не рисуете. Ночью вы сели рисовать. К утру стояла вторая картина. Столичный музей прислал человека с рулеткой, ученик открыл ему дверь.',
             'Your pupil asked why you teach and do not paint. That night you sat down to paint. By morning the second picture stood there. A museum in the capital sent a man with a tape measure, and your pupil opened the door to him.'},
           {'Первая картина висела у вас над кроватью и полгода молчала. Потом рядом появилась вторая, и они заговорили. Столичный музей прислал человека с рулеткой.',
             'The first picture hung over your bed and said nothing for half a year. Then a second one appeared beside it and they began to talk. A museum in the capital sent a man with a tape measure.'} },
      o = { { {'Продать музею', 'Sell it to the museum'}, function(p) p.cash = p.cash + 120; fame(hero().town, 20); calm(p, 10) end },
            { {'Повесить в местной больнице', 'Hang it in the local hospital'}, function(p) fame(hero().town, 35); calm(p, 28) end } } } } end,

  exile = function() return { t = {'Чужие пятницы', 'Fridays abroad'},
    { x = {'За одну статью вы получили чемодан и чужую границу. По пятницам нужно расписываться у пристава. Он зевает, но книгу держит открытой.',
           'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},
      o = { { {'Расписаться', 'Sign'} }, { {'Расписаться с ошибкой в его имени', 'Sign and misspell his name'}, function(p) calm(p, 6) end } }, start = function(s, cid) s.cid = cid end,
      aim = {'Отработать 12 недель без новых дел в суде', 'Work 12 weeks without a new court case'}, weeks = 12, done = function(p, s) return worked(p, s, 12) and not (S.st.law and S.st.law.cs[1]) end },
    { x = {'Пристав отложил перо. «Нас просят напечатать, что вы раскаялись. Тогда домой. А наша газета просит напечатать, почему нет. Тогда останетесь насовсем».',
           'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},
      o = { { mark = 'honest', {'Писать правду', 'Write the truth'}, function(p, s) s.n = 1; fame(s.cid, 25); p.traits.record = nil; train(8) end },
            { {'Подписать раскаяние', 'Sign the repentance'}, function(p, s) s.n = 2; p.traits.record = nil; p.cash = p.cash + 25; p.mood = max(0, p.mood - 25) end },
            { {'Молчать', 'Keep silent'}, function(p, s) s.n = 3; p.stress = clamp(p.stress + 8, 0, 100) end } },
      aim = {'Прожить здесь ещё полгода', 'Live here for half a year more'}, days = 168, here = true, done = function(p, s) return (s.localDays or 0) >= 168 and at(s.cid) end },
    { x = {'В пятницу вы пришли по привычке. Книга закрыта, на ней стоит чай. «Садитесь, — говорит пристав. — Отмечаться больше не надо. Но вы приходите. Тут без вас скучно».',
           'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
      xs = { {'Статью перевели на три языка, и пристав прочёл её на своём. В пятницу книга закрыта, на ней стоит чай. «Садитесь, — говорит он. — Отмечаться больше не надо. Но вы приходите. Тут без вас скучно».',
             'The article was put into three languages, and the officer read it in his own. On Friday the book is shut and there is tea on top of it. "Sit down," he says. "No more signing. But do come. It is dull here without you."'},
           {'Раскаяние напечатали, слова чужие, фамилия ваша. Бумаги из дома шли полгода и пришли. Пристав положил их на закрытую книгу и поставил рядом чай: «Можно ехать. А можно допить».',
             'The repentance was printed: the words were not yours, the name was. The papers from home took half a year, and here they are. The officer put them on the closed book and set tea beside them: "You may go. Or you may finish your tea."'} },
      o = { { {'Остаться: теперь это дом', 'Stay: this is home now'}, function(p, s) p.traits.foreign, p.traits.record = nil, nil; p.home = s.cid; befriend('hans', s.cid, 60); calm(p, 22) end },
            { {'Взять бумаги: уеду, когда захочу', 'Take the papers: I leave when I like'}, function(p) p.traits.record = nil; p.cash = p.cash + 40; calm(p, 10) end } } } } end,

  land = function() return { t = {'Земля', 'The land'},
    { x = {'Банк прислал бумагу с гербом: $140, иначе поле уйдёт с торгов. Корова смотрит так, будто читала. Дед говорил: «Землю не продают. На ней стоят».',
           'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
      o = NEXT, start = function(s, cid) s.home = cid; s.cid = nearTown(cid, 1, function(t) return Town.pop(t) >= 400 end) end,
      aim = {'Снизить долг до $70 (страница «Судьба»)', 'Bring the debt down to $70 (the Fate page)'}, done = function() return familyDebt() <= 70 end },
    { x = {'Приехал человек в чистых сапогах. Через поле пойдёт дорога, и он заплатит сразу. Соседи стоят у забора и молчат: если уступите вы, уступят все.',
           'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},
      o = { { {'Продать полосу за $60', 'Sell a strip for $60'}, function(p, s) p.cash = p.cash + 60; s.n = 1; fame(s.home, -8) end },
            { {'Собрать соседей и торговаться вместе', 'Bargain together with the neighbours'}, function(p, s) s.n = 2; p.energy = max(5, p.energy - 15); fame(s.home, 20); p.cash = p.cash + 25 end },
            { mark = 'brave', {'Отказать', 'Refuse'}, function(p, s) s.n = 3; calm(p, 6) end } },
      aim = function() return familyDebt() <= 0 and {'Дождаться весны', 'Wait for the spring'} or {'Закрыть долг полностью', 'Pay the debt off'} end,
      done = function() return familyDebt() <= 0 and S.month() >= 4 and S.month() <= 9 end },
    { x = {'Бумагу с гербом вы сожгли. Весной из земли вышел тот же ровный ряд, что и при деде. На меже стоит соседский мальчишка: «А меня научите?»',
           'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
      xs = { {'Бумагу с гербом вы сожгли. По проданной полосе гудит дорога, а рядом из земли вышел ровный ряд, на один короче, чем при деде. На меже стоит соседский мальчишка: «А меня научите?»',
             'You burned the sealed paper in the stove. A road hums along the strip you sold, and beside it an even row has come up, one shorter than in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
           {'Бумагу с гербом сожгли всей улицей, каждый принёс свою. Дорога обошла поля стороной. Весной вышел тот же ровный ряд, что и при деде. На меже стоит соседский мальчишка: «А меня научите?»',
             'The whole street burned their sealed papers together. The road went round the fields. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'} },
      o = { { {'Учить', 'Teach him'}, function(p, s) befriend('sasha', s.home, 60); train(10); calm(p, 22) end },
            { {'Открыть артель с соседями', 'Start a cooperative'}, function(p, s) if not invest(s.home, 'coop', nil, 30) then return false end; p.hasRec = true end } } } } end,

  legacy = function() return { t = {'Имя на двери', 'The name on the door'},
    { x = {'В ящике стола всё осталось как было: очки, расчёска, тетрадь в клетку. На первой странице ваше имя и год рождения, дальше пусто. Похоже, тетрадь ждала, когда вы её продолжите.',
           'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
      o = { { {'Записать первый день', 'Write down the first day'}, function(p) calm(p, 8) end }, { {'Убрать тетрадь обратно', 'Put the notebook back'}, function(p, s) s.n = 1 end } },
      start = function(s, cid) s.cid = cid end, aim = {'Встать на ноги: отработать 10 недель', 'Stand on your own feet: work 10 weeks'}, weeks = 10, done = function(p, s) return worked(p, s, 10) end },
    { x = {'На улице вас остановил старик. «Одно лицо. И походка. Я вашему родителю должен остался, всё собирался отдать». Он роется в кармане и смотрит с надеждой.',
           'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
      o = { { {'Взять долг', 'Take the money'}, function(p) p.cash = p.cash + 22 end }, { {'Попросить рассказать о прошлом', 'Ask for a story instead'}, function(p) calm(p, 16); p.hasRec = true end } },
      aim = {'Прожить полгода своей жизнью', 'Live your own life for half a year'}, days = 168, done = function(p, s) return S.st.day - s.day >= 168 end },
    { x = {'Табличка на двери потускнела. Мастер спрашивает, какое имя вырезать на новой: прежнее, ваше или оба. Места хватит на два.',
           'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
      o = { { {'Оба имени', 'Both names'}, function(p, s) fame(s.cid, 12); calm(p, 25) end }, { {'Только своё', 'Only mine'}, function(p) calm(p, 14); train(6) end }, { {'Оставить старую', 'Keep the old one'}, function(p) calm(p, 18) end } } } } end,

  line = function() return { t = {'Третья полка', 'The third shelf'},
    { x = {'На чердаке три полки. На первой вещи того, с кого всё началось, на второй вещи того, кого вы хорошо помните. Третья пустая, и пыль на ней вытерта.',
           'There are three shelves in the attic. On the first are the things of the one who began it all, on the second the things of the one you remember well. The third is empty, and somebody has dusted it.'},
      o = { { {'Поставить на неё свою чашку', 'Put your own cup on it'}, function(p, s) s.n = 1; calm(p, 8) end }, { {'Закрыть чердак', 'Shut the attic'} } },
      start = function(s, cid) s.cid = cid end, aim = {'Отработать 12 недель под своим именем', 'Work 12 weeks under your own name'}, weeks = 12, done = function(p, s) return worked(p, s, 12) end },
    { x = {'В управе пожилой [1950:писарь|секретарь] поднял глаза от бумаги: «Опять вы?» Потом извинился: он выписывал документы вашей семье трижды и каждый раз думал, что это один и тот же человек.',
           'At the town hall an elderly clerk looked up from his paper: "You again?" Then he apologised: he had written out papers for your family three times and each time took them for one and the same person.'},
      o = { { {'Спросить, каким он был', 'Ask what that person was like'}, function(p) calm(p, 14); p.hasRec = true end }, { {'«Нет, это уже я»', '"No, this time it is me"'}, function(p, s) fame(s.cid, 8); calm(p, 6) end } },
      aim = {'Прожить год своей жизнью', 'Live a year of your own life'}, days = 336, done = function(p, s) return S.st.day - s.day >= 336 end },
    { x = {'На третьей полке набралось: билет, пуговица, рецепт, ключ неизвестно от чего. Внизу кто-то из младших спросил, можно ли сделать четвёртую.',
           'The third shelf has filled up: a ticket, a button, a recipe, a key to nobody knows what. Downstairs one of the young ones asked whether there could be a fourth.'},
      o = { { {'Прибить четвёртую', 'Put up a fourth'}, function(p, s) calm(p, 25); fame(s.cid, 6) end }, { {'«Сначала уберите на третьей»', '"Tidy the third one first"'}, function(p) calm(p, 18) end } } } } end,

  widowed = function() return { t = {'Вторая чашка', 'The second cup'},
    { x = {'Утром вы поставили на стол две чашки. Вторую не убрали. Соседи приходят, садятся с другой стороны стола и говорят о погоде.',
           'In the morning you put two cups on the table. You did not clear away the second. Neighbours come, sit on the other side and talk about the weather.'},
      o = { { {'Рассказать им, как вы познакомились', 'Tell them how you met'}, function(p, s) s.n = 1; calm(p, 10) end }, { {'Молчать вместе', 'Be silent together'}, function(p) calm(p, 6) end } },
      start = function(s, cid) s.cid = cid end, aim = {'Прожить два месяца', 'Live through two months'}, days = 56, done = function(p, s) return S.st.day - s.day >= 56 end },
    { x = {'В кармане старого пальто нашёлся список дел, написанный не вашей рукой. Из девяти пунктов вычеркнуты шесть. Седьмой: «Починить калитку, наконец».',
           'In the pocket of an old coat you found a list in a hand that is not yours. Six of the nine lines are crossed out. The seventh says: "Mend the gate at last."'},
      o = { { {'Починить калитку', 'Mend the gate'}, function(p, s) s.n = 2; p.energy = max(5, p.energy - 12); calm(p, 16) end }, { {'Положить список обратно', 'Put the list back'}, function(p) calm(p, 6) end } },
      aim = {'Прожить полгода дальше', 'Go on living for half a year'}, days = 168, done = function(p, s) return S.st.day - s.day >= 168 end },
    { x = {'Вторая чашка так и стоит на полке. Сегодня зашёл гость, и вы налили ему в неё чаю раньше, чем подумали. Ничего не случилось. Чай был хороший.',
           'The second cup still stands on the shelf. Today a guest came, and you had poured tea into it before you thought. Nothing happened. It was good tea.'},
      xs = { [2] = {'Калитка больше не скрипит, и вы стали слышать, кто идёт. Сегодня пришёл гость, и вы налили ему чаю во вторую чашку раньше, чем подумали. Ничего не случилось. Чай был хороший.',
             'The gate creaks no more, and you can hear who is coming. Today a guest came, and you had poured tea into the second cup before you thought. Nothing happened. It was good tea.'} },
      o = { { {'Налить и себе', 'Pour some for yourself'}, function(p) calm(p, 28) end } } } } end,

  distant = function() return { t = {'Не тот, кого ждали', 'Not the one they expected'},
    { x = {'Нотариус дважды проверил фамилию. Вы родня такая дальняя, что на портрете в прихожей не нашли ни одной знакомой черты. Ключ подошёл с третьего раза.',
           'The notary checked the name twice. You are so distant a relative that you found no familiar feature in the portrait in the hall. The key fitted at the third try.'},
      o = { { {'Поздороваться с портретом', 'Greet the portrait'}, function(p, s) s.n = 1; calm(p, 8) end }, { {'Перевесить его в коридор', 'Move it to the passage'} } },
      start = function(s, cid) s.cid = cid end, aim = {'Отработать здесь 10 недель', 'Work 10 weeks'}, weeks = 10, done = function(p, s) return worked(p, s, 10) end },
    { x = {'Соседка принесла блюдо, которое «всегда сюда носила». Она рассказывает о человеке, которого вы не знали, и поправляет салфетку так, будто она тут дома.',
           'A neighbour brought a dish that she "always brought here". She talks about somebody you never knew, and straightens the napkin as if she were at home.'},
      o = { { {'Расспросить обо всём', 'Ask her about everything'}, function(p, s) s.n = 2; calm(p, 12); p.hasRec = true end }, { {'Вернуть блюдо полным', 'Return the dish full'}, function(p, s) fame(s.cid, 8); calm(p, 8) end } },
      aim = {'Прожить здесь полгода', 'Live here for half a year'}, days = 168, done = function(p, s) return S.st.day - s.day >= 168 end },
    { x = {'На улице вас окликнули фамилией того, с портрета, и вы обернулись. Дома вы долго смотрели на портрет. Нос всё-таки ваш.',
           'In the street somebody called you by the name of the one in the portrait, and you turned round. At home you looked at it for a long time. The nose is yours after all.'},
      o = { { {'Повесить рядом свой', 'Hang your own beside it'}, function(p, s) fame(s.cid, 8); calm(p, 24) end }, { {'Стереть с рамы пыль', 'Dust the frame'}, function(p) calm(p, 20) end } } } } end,

  second = function() return { t = {'Второй раз', 'A second time'},
    { x = {'Ворота закрылись за спиной. В кармане $11 и справка. Надзиратель сказал на прощание: «Первый месяц решает всё». Гриша, с которым вы сидели, уже ждёт через дорогу.',
           'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
      o = { { {'Кивнуть ему и пойти искать работу', 'Nod to him and look for work'} } },
      start = function(s, cid) s.cid = cid end, aim = {'Отработать 4 недели', 'Work 4 weeks'}, weeks = 4, done = function(p, s) return worked(p, s, 4) end },
    { x = {'Гриша пришёл ночью со свёртком. «Полежит неделю, получишь $30. Ты же знаешь, к кому мне ещё идти». Он не смотрит в глаза.',
           'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},
      o = { { mark = 'crook', {'Взять свёрток и $30', 'Take the parcel and $30'}, function(p, s)
                p.cash = p.cash + 30; s.n = 1
                if S.rnd(100) <= 40 then effect({ case = { 'keep', 60, 21, 3 } }, s.cid); S.note(L('Через два дня пришли с обыском. Назначен суд.', 'Two days later the police searched your place. A trial is set.')) end
              end },
            { mark = 'honest', {'Отказать', 'Refuse'}, function(p, s) s.n = 3; p.stress = clamp(p.stress + 10, 0, 100) end },
            { mark = 'kind', {'Позвать его к себе на работу', 'Offer him a job with you'}, function(p, s) befriend('grisha', s.cid, 70, {'работает честно','works honestly'}); p.energy = max(5, p.energy - 15); s.n = 2 end } },
      aim = {'Набрать 26 недель честного стажа', 'Reach 26 weeks of honest work'}, done = function(p, s)
        -- a new sentence starts the count again
        local terms = S.st.law and S.st.law.terms or 0
        if terms ~= (s.terms or 0) then s.terms, s.base = terms, p.weeksExp or 0 end
        return (p.weeksExp or 0) - (s.base or 0) >= 26 and not (S.st.law and S.st.law.cs[1])
      end },
    { x = {'В управе вам выдали новую бумагу. В ней имя, ремесло и стаж. Графы о сроке больше нет. Чиновник даже не поднял головы: для него это обычный вторник.',
           'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},
      o = { { {'Сложить бумагу и выйти на улицу', 'Fold the paper and walk out'}, function(p, s) p.traits.record = nil; calm(p, s.n == 2 and 30 or 20); p.hasRec = true end } } } } end,

  house = function() return { t = {'Дом двоюродной тётки', "A distant aunt's house"},
    { x = {'Тётку вы не видели ни разу. Она оставила вам дом: крыша провисла, в зале растёт берёза, соседи ставят ставки, до какой зимы он достоит.',
           'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
      o = NEXT, start = function(s, cid) s.home = cid; s.cid = cid; s.plot = hero().home and hero().home.plot end, aim = {'Починить дом до 4/10 (Место → Жильё)', 'Repair the house to 4/10 (Place → Housing)'},
      done = function(p, s) return aunt(s) >= 4 end },
    { x = {'Под половицей нашлась жестянка с письмами. Тётка всю жизнь переписывалась с кем-то, подписанным одной буквой. Антиквар даёт за них $35. На конвертах есть обратный адрес.',
           'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},
      o = { { {'Продать письма', 'Sell the letters'}, function(p) p.cash = p.cash + 35 end },
            { {'Написать по адресу', 'Write to the address'}, function(p, s) s.n = 1; calm(p, 8) end } },
      aim = {'Довести дом до 8/10', 'Bring the house to 8/10'}, done = function(p, s) return aunt(s) >= 8 end },
    { x = {'Дом стоит прямо, окна светятся. На крыльце старик в дорожном пальто держит шляпу в руках. Он говорит, что опоздал на сорок лет, и просит посидеть в зале пять минут.',
           'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},
      o = { { {'Поставить чайник', 'Put the kettle on'}, function(p, s) calm(p, 25); if s.n == 1 then befriend('mrn', s.home, 75); p.cash = p.cash + 60 else befriend('mrn', s.home, 45) end end } } } } end,

  stranger = function() return { t = {'Чужой язык', 'A foreign tongue'},
    { x = {'Вы перешли границу с одним узлом. Здесь иначе здороваются и иначе молчат. Хозяйка ночлежки записала ваше имя с ошибкой, и поправлять её не хватило слов.',
           'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
      o = NEXT, start = function(s, cid) s.cid = cid end, aim = {'Снять жильё и найти работу', 'Rent a place and find a job'},
      done = function(p) return renting() and hero().job ~= nil end },
    { x = {'На рынке вы услышали родную речь. Женщина с ребёнком считает мелочь и не может сосчитать: руки дрожат. Вы были ею месяц назад.',
           'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},
      o = { { {'Отдать $10 и показать, где ночлег', 'Give $10 and show her the hostel'}, function(p, s) if not pay(p, 10) then return false end; befriend('maria', s.cid, 66); calm(p, 12) end },
            { {'Показать дорогу', 'Show her the way'}, function(p, s) befriend('maria', s.cid, 35) end },
            { {'Пройти мимо', 'Walk past'}, function(p) p.mood = max(0, p.mood - 10) end } },
      aim = {'Отработать 26 недель', 'Work 26 weeks'}, done = function(p) return (p.weeksExp or 0) >= 26 end },
    { x = {'Чиновник прочёл вашу фамилию вслух, без ошибки, и протянул паспорт. За дверью соседка спросила, который час, не заметив акцента. Вы ответили и только потом поняли, что ответили не думая.',
           'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
      o = { { {'Остаться', 'Stay'}, function(p) p.traits.foreign = nil; calm(p, 25) end } } } } end,

  sibling = function() return { t = {'Сестра', 'The sister'},
    { x = {'Вас развели по разным коридорам, когда вам было семь. От неё осталась половина открытки с мельницей. Приютский архив хранится в городе {c}.',
           'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},
      o = NEXT, start = function(s, cid) s.cid = nearTown(cid, 2); s.cid1 = s.cid; s.cid2 = nearTown(s.cid, 3) end, aim = {'Доехать до архива: {c}', 'Reach the archive: {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Архивариус качает головой: выдавать не положено. На столе у него остывший чай и стопка дел до потолка.',
           'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},
      o = { { {'Дать $10', 'Give him $10'}, function(p, s) if not pay(p, 10) then return false end; s.cid = s.cid2 end },
            { {'Разобрать ему дела за день', 'Sort his files for a day'}, function(p, s) p.energy = max(5, p.energy - 35); train(4); s.cid = s.cid2 end },
            { {'Рассказать про открытку', 'Tell him about the postcard'}, function(p, s)
                s.cid = s.cid2
                if (p.stats[5] or 5) < 6 then p.stress = clamp(p.stress + 12, 0, 100); S.note(L('Он молчал долго. Потом всё же открыл шкаф.', 'He was silent for a long time. Then he opened the cabinet.')) end
              end } },
      aim = {'Адрес есть: город {c}', 'You have the address: {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Дверь открыла женщина с вашими бровями. Вы молча показали открытку. Она ушла в комнату, долго гремела ящиками и вынесла вторую половину мельницы.',
           'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},
      o = { { {'Остаться рядом с ней', 'Stay near her'}, function(p, s)
                local sister = befriend('nina', s.cid, 90); calm(p, 35)
                kinRoom(s.cid, sister)
                S.note(L('У сестры есть комната для вас: жильё в этом городе теперь бесплатное.', 'Your sister has a room for you: housing in this town is free now.'))
              end },
            { {'Писать друг другу', 'Write to each other'}, function(p, s) befriend('nina', s.cid, 85); calm(p, 25); p.cash = p.cash + 25 end } } } } end,
}

-- Seventeen fates and one plain life: the name of the game. A fate counts as lived when its story has come to its end.
-- The list is a file of its own, so it outlives the heroes and the saves
local FATES, lived = 'fates.txt', nil
function Story.lived(id)
  if not lived then
    lived = { n = 0 }
    local ok, s = pcall(function() return ctx.storage:read(FATES) end)
    for w in (ok and type(s) == 'string' and s or ''):gmatch('[%w_]+') do
      for k = 2, #ORIGINS do if ORIGINS[k].story == w and not lived[w] then lived[w] = true; lived.n = lived.n + 1 end end
    end
  end
  if id then return lived[id] end
  return lived.n
end
function Story.close(s)
  s.ended = true
  -- the plain life, an heir's story and those of the later years (95_later) are not among the seventeen
  local own
  for k = 2, #ORIGINS do own = own or ORIGINS[k].story == s.id end
  if not own or Story.lived(s.id) then return end
  lived[s.id] = true; lived.n = lived.n + 1
  local out = {}
  for k = 2, #ORIGINS do if lived[ORIGINS[k].story] then out[#out + 1] = ORIGINS[k].story end end
  S.writeFile(FATES, table.concat(out, ' '))
  S.note(lived.n == #ORIGINS - 1 and L('Все семнадцать судеб прожиты. Осталась обычная жизнь.', 'All seventeen fates are lived. One ordinary life is left.')
    or S.F(L('Судеб прожито: {1} из {2}.', 'Fates lived: {1} of {2}.'), lived.n, #ORIGINS - 1))
end

-- Only the active story needs its chapter tables and choice handlers.
local activeId, activeStory
local function storyFor(id)
  if id ~= activeId then
    activeId, activeStory = id, STORIES[id] and STORIES[id]()
  end
  return activeStory
end

-- What the stories of the later years are made of (95_later)
Story.STORIES = STORIES
Story.kit = { NEXT = NEXT, p = p, at = at, pay = pay, calm = calm, fame = fame, train = train, effect = effect, befriend = befriend, depart = depart, near = nearTown, worked = worked }

-- The engine ------------------------------------------------------------------------------------------------------
-- the sums of the old game counted over into the money of this world
local function sums(s) return (s:gsub('%$(%d+)', function(n) return S.money(tonumber(n) * RATE) end)) end
Story.sums = sums
-- the words of a chapter: its own for what was chosen before (xs by s.n), else the common ones
-- or for how this life began (xo by s.o, the number of the beginning)
local function words(c) local s = S.st.story; return c.xo and c.xo[s and s.o or 0] or c.xs and c.xs[s and s.n or 0] or c.x end
local function fill(v)
  local s = S.st.story or {}
  local t = S.st.towns[s.cid or 0]
  local out = T(v):gsub('{c}', t and Town.name(t) or '?'):gsub('{n}', tostring(s.n or '')):gsub('{h}', S.st.towns[s.home or 0] and Town.name(S.st.towns[s.home]) or '?')
  out = out:gsub('<([^<>|]*)|([^<>|]*)>', hero().sex == 2 and '%2' or '%1')
  -- somebody of the family the story is about: s.nm his name, s.f a woman; {p} the name, {g} {v} its forms, {he|she}
  if s.nm then
    local n = T(s.nm)
    local gen, acc = S.People.cases(n, s.f)
    out = out:gsub('{p}', n):gsub('{g}', gen):gsub('{v}', acc):gsub('{([^{}|]*)|([^{}|]*)}', s.f and '%2' or '%1')
  end
  return sums(out)
end
-- the aim of a chapter may depend on what was chosen: a function of the story, as may the days it takes
local function aimOf(c, s) if type(c.aim) == 'function' then return c.aim(s) end return c.aim end
function Story.def() local s = S.st.story; return s and storyFor(s.id) end
function Story.chapter() local d = Story.def(); return d and d[S.st.story.ch] end
function Story.originTitle() local o = ORIGINS[S.st.hero.origin or 0]; return o and T(o.t) end
function Story.start(id, cid)
  local def = storyFor(id)
  if not def then S.st.story = nil; return end
  local s = { id = id, ch = 1, day = S.st.day, wk = 0, pend = true }
  S.st.story = s
  if def[1].start then def[1].start(s, cid) end
end
-- Has the aim of the chapter been reached? Then the next one opens
function Story.check()
  local s, h = S.st and S.st.story, S.st and S.st.hero
  if not s or not h or h.dead or s.ended or s.off or s.pend then return false end
  if h.jail or h.army then return false end
  local c = Story.chapter()
  if not c or not c.done or not c.done(p, s) then return false end
  s.ch = s.ch + 1; s.pend = true
  return true
end
-- a chapter that waits for a decision is put before the player
function Story.tick()
  local s = S.st and S.st.story
  local h = S.st and S.st.hero
  if not s or not h or h.dead or h.jail or h.army then return end
  Story.check()
  local top = U.stack[#U.stack]
  if s.pend and not s.off and top and not U.bare[top[1]] and top[1] ~= 'story' then U.go('story') end
end
function Story.choose(k)
  local s, c = S.st.story, Story.chapter()
  if not s or not s.pend or not c then return end
  local o = c.o[k]
  if not o then return false end
  -- the words of the answer as they were shown: with the sums and the town of that moment
  local said = T(o[1])
  if said:find('[%$<{]') then said = fill(o[1]); said = { said, said } else said = o[1] end
  if o[2] and o[2](p, s) == false then return false end
  -- the first story has gone beyond its beginning: at fifty it can come back (95_later)
  local first = ORIGINS[hero().origin or 0]
  if s.ch > 1 and first and first.story == s.id then hero().far0 = true end
  S.Self.touch()
  s.pend = false
  s.day, s.wk, s.localSh, s.localDays = S.st.day, hero().shifts, 0, 0
  if o.mark then S.Self.deed(o.mark) end
  S.news({ '{1}: {2}.', '{1}: {2}.' }, 0, Story.def().t, said)
  if not c.done or o.ends then
    Story.close(s)
    S.Bio.mile('story', Story.def().t)
    S.news({ '{1}: история закончена.', '{1}: the story is over.' }, 0, Story.def().t)
  end
  return true
end
function Story.aimText()
  local s, c = S.st.story, Story.chapter()
  if not s or not c then return nil end
  if s.ended then return L('История закончена.', 'The story is over.') end
  if s.pend then return L('Ждёт вашего решения', 'Waits for your decision') end
  local a = c.aim and fill(aimOf(c, s)) or ''
  if c.weeks then a = a .. ' · ' .. shifts(s) .. '/' .. c.weeks * 6 .. L(' смен', ' shifts') end
  if c.days then a = a .. ' · ' .. (c.here and (s.localDays or 0) or S.st.day - s.day) .. '/' .. c.days .. L(' дн.', ' d') end
  return a
end
function Story.traitLines(h)
  local out = {}
  for _, k in ipairs({ 'scar', 'shell', 'record', 'foreign' }) do
    if h.traits and h.traits[k] and TRAITS[k] then out[#out + 1] = { T(TRAITS[k][1]), T(TRAITS[k][2]) } end
  end
  -- the body: every part that is not sound, and what it closes (41_body)
  local BP = S.BodyParts
  if BP and h.body then
    for _, l in ipairs(BP.lines(h)) do if l[3] then out[#out + 1] = { l[1], l[2] } end end
    local shut = BP.closed(h)
    if shut ~= '' then out[#out + 1] = { L('Тело не позволяет', 'The body forbids'), shut } end
  end
  -- how the town meets the hero and what people say of him (42_self)
  local Self = S.Self
  if Self and S.st.hero == h then
    local t = S.Hero.town()
    local parts = {}
    for _, p in ipairs(Self.regardParts(t)) do parts[#parts + 1] = p[2] .. (p[1] > 0 and ' +' or ' ') .. p[1] end
    out[#out + 1] = { S.F(L('Здесь вас встречают {1}', 'Here you are met {1}'), Self.meetWord(Self.regard(t))),
      #parts > 0 and L('Из чего это: ', 'What it is made of: ') .. table.concat(parts, ', ') .. '.' or L('Вы здесь как все.', 'You are like everybody here.') }
    -- all he owns, in one line
    local sum, n = 0, {}
    for _, a in ipairs(Self.assets(h)) do sum = sum + a[2]; n[a[1]] = (n[a[1]] or 0) + 1 end
    local what, i = {}, 0
    for word in L('свой дом|дома|участки|дела|транспорт|бумаги', 'own home|buildings|plots|businesses|vehicles|securities'):gmatch('[^|]+') do
      i = i + 1
      local c = n[({ 'home', 'house', 'plot', 'biz', 'car', 'paper' })[i]]
      if c then what[#what + 1] = c > 1 and word .. ' ' .. c or word end
    end
    out[#out + 1] = { S.F(L('Всё имущество: {1}', 'All you own: {1}'), S.money(sum)), (#what > 0 and S.cap(table.concat(what, ', ')) .. '. ' or '')
      .. L('Вместе с деньгами и вкладом; долги не вычтены.', 'With cash and savings; debts not taken off.') }
    local say = {}
    local tg = Self.tags(h)
    local w, i = L('честный|нечист на руку|добрый|жестокий|смелый|трус|щедрый|скупой', 'honest|not to be trusted|kind|cruel|brave|a coward|generous|mean'), 0
    for word in w:gmatch('[^|]+') do
      i = i + 1
      if tg[({ 'honest', 'crook', 'kind', 'cruel', 'brave', 'coward', 'generous', 'greedy' })[i]] then say[#say + 1] = word end
    end
    if #say > 0 then out[#out + 1] = { L('Что о вас говорят', 'What people say of you'), S.cap(table.concat(say, ', ')) .. '.' } end
  end
  return out
end
-- the town a beginning starts in
function Story.pickTown(i)
  local o = ORIGINS[i] or ORIGINS[1]
  if o.pick then return o.pick() end
  return 1 + S.rnd(#S.st.towns - 1)
end
-- The life begins: the hero is put into the town, the beginning changes what it must, the story opens
function Story.begin(i, who)
  local o = ORIGINS[i] or ORIGINS[1]
  local cid = Story.pickTown(i)
  local h = Hero.new(cid, who)
  h.origin, h.born = i, cid
  if o.foreign then
    -- born in another country when the world has one, else simply far away
    h.born = nearTown(cid, 99)
    local here = W.natOf(S.st.towns[cid])
    for id, t in ipairs(S.st.towns) do if W.natOf(t) ~= here then h.born = id; break end end
  end
  if o.go then
    -- Initial sums are absolute. Later story rewards preserve any loose cents.
    if h.cash % RATE > 0 then S.pay('hero', 'world', h.cash % RATE, 'story') end
    o.go(p, cid)
  end
  S.Self.touch()
  Story.start(o.story, cid)
  S.news({ 'Начало: {1}. {2}.', 'The beginning: {1}. {2}.' }, 0, o.t, Town.pair(S.st.towns[cid]))
  return h
end
-- a part of the family debt paid back
function Story.repay()
  local h = hero()
  local sum = min(h.debt or 0, h.cash, 10 * RATE)
  if sum <= 0 then return S.note(L('Платить нечем.', 'Nothing to pay with.')) end
  S.pay('hero', 'world', sum, 'debt')
  h.debt = h.debt - sum
  if h.debt <= 0 then h.debt = nil; S.news({ 'Семейный долг выплачен.', 'The family debt is paid off.' }, 0) end
end

-- The screens -----------------------------------------------------------------------------------------------------
local C = S.Create
U.bare.origin, U.plain.origin = true, true
scr.origin = function()
  return { { 'img', 10, function(g)
    U.bold(16, 12, L('Судьба', 'Fate'), 24)
    if Story.lived() > 0 then local s = S.F(L('Прожито {1} из {2}', 'Lived: {1} of {2}'), Story.lived(), #ORIGINS - 1); U.text(464 - U.width(s, 17), 18, s, 17) end
    g:line(0, 50, 480, 50); g:line(0, 51, 480, 51)
    U.text(16, 62, L('С чего начнётся эта жизнь? Выберите строку.', 'How does this life begin? Tap a line.'), 18)
    local per = 7
    local pages = (#ORIGINS + per - 1) // per
    C.opage = clamp(C.opage or 1, 1, pages)
    local a = (C.opage - 1) * per + 1
    for k = a, min(#ORIGINS, a + per - 1) do
      local o = ORIGINS[k]
      local y = 92 + (k - a) * 80
      local on = C.origin == k
      U.round(8, y, 464, 74); U.hit(8, y, 464, 74, function() C.origin = k end)
      if on then g:rect(11, y + 3, 458, 68); g:rect(12, y + 4, 456, 66); U.fill(18, y + 14, 10, 10) end
      -- the plain life has no number: the seventeen are the ones with a story
      U.bold(on and 36 or 20, y + 8, U.clip(k > 1 and k - 1 .. '. ' .. T(o.t) or T(o.t), 21, on and 396 or 412), 21)
      if Story.lived(o.story) then for d = 0, 2 do g:polyline({ 440, y + 20 + d, 446, y + 27 + d, 458, y + 12 + d }) end end
      U.text(20, y + 42, U.clip(sums(T(o.d)), 17, 440), 17)
    end
    U.round(8, 662, 150, 46); U.chevron(30, 685, true); U.mid(28, 130, 674, L('Раньше', 'Earlier'), 20)
    U.hit(8, 662, 150, 48, function() C.opage = (C.opage - 2) % pages + 1 end)
    U.mid(0, 480, 674, C.opage .. ' / ' .. pages, 20)
    U.round(322, 662, 150, 46); U.foot(322, 662, 150, 46); U.chevron(450, 685); U.mid(322, 130, 674, L('Дальше', 'More'), 20)
    U.hit(322, 662, 150, 48, function() C.opage = C.opage % pages + 1 end)
    U.btn(8, 722, 146, 63, L('Назад', 'Back'), function() U.back() end)
    U.btn(164, 722, 306, 63, L('Начать жизнь', 'Start this life'), function() S.begin(C.year, nil, C.p, C.origin, C.code, C.nations) end, true)
  end } }
end
-- A chapter with its decision
scr.story = function()
  local s, c = S.st.story, Story.chapter()
  if not s or not s.pend or not c then return { { 'h', L('История', 'The story') }, { 't', Story.aimText() or '' } } end
  local d = Story.def()
  local b = { { 'h', T(d.t) }, { 's', L('глава ', 'chapter ') .. s.ch .. L(' из ', ' of ') .. #d }, { 'gap', 6 }, { 't', fill(words(c)) }, { 'gap', 10 } }
  if s.id == 'rebuild' and s.ch == 2 then
    local d = S.Civic.scales(S.st.towns[s.home])
    b[#b+1] = {'s',S.F(L('Чистота {1}/10 · медицина {2}/10 · порядок {3}/10', 'Clean {1}/10 · care {2}/10 · safety {3}/10'),d.clean,d.care,d.safe)}
  end
  for k, o in ipairs(c.o) do
    local hint
    if s.id == 'rebuild' and s.ch == 2 then
      local left = hero().cash - (k == 3 and 5 or 15) * RATE
      hint = left >= 0 and L('Остаток','Left') .. ' ' .. S.money(left) or L('Не хватает','Short') .. ' ' .. S.money(-left)
      local t = S.st.towns[s.home]
      local key = ({'clean','care','safe'})[k]
      local now, nextValue = S.Civic.scales(t)[key], S.Civic.scales(t,({'water','clinic','patrol'})[k])[key]
      hint = now .. ' → ' .. nextValue .. ' · ' .. hint
    end
    b[#b + 1] = { 'b', fill(o[1]), function()
      if Story.choose(k) then
        S.save(); U.back()
        if s.id == 'rebuild' and s.ch == 2 then U.go('local_history',s.home) end
      end
    end, hint }
  end
  b[#b + 1] = { 'gap', 10 }
  if s.ch == 1 and not (c.done and #c.o > 1) then
    b[#b + 1] = { 'b', L('Жить без сюжета', 'Live without a story'), function() s.off = true; s.pend = false; U.back() end }
  elseif c.done then
    b[#b + 1] = { 'b', L('Отложить историю', 'Put the story aside'), function() s.off = true; U.back() end }
  end
  return b
end
-- Story and what the past has left on the hero
scr.fate = function()
  local h = hero()
  local s, c = S.st.story, Story.chapter()
  local b = { { 'h', L('История и цель', 'Story and goal') }, { 's', Story.originTitle() or '' } }
  if s and c then
    b[#b + 1] = { 'gap', 6 }
    b[#b + 1] = { 't', T(Story.def().t) }
    b[#b + 1] = { 's', fill(words(c)) }
    if not s.pend then b[#b + 1] = { 'note', L('Сейчас: ', 'Now: ') .. Story.aimText() } end
    if s.off then
      b[#b + 1] = { 'b', L('Вернуться к истории', 'Return to the story'), function() s.off = false; if s.ch == 1 and not s.pend and not s.wk then s.pend = true end; Story.tick() end }
    elseif not s.ended then
      if s.pend then b[#b + 1] = { 'b', L('Открыть главу', 'Open the chapter'), U.link('story') } end
      if s.cid and s.cid ~= h.town and c.aim and T(aimOf(c, s)):find('{c}', 1, true) then
        b[#b + 1] = { 'b', L('Показать на карте', 'Show on the map'), function()
          U.mapAt(S.st.towns[s.cid])
        end }
      end
      b[#b + 1] = { 'b', L('Отложить историю', 'Put it aside'), function() s.off = true end }
    end
  end
  -- a story put aside when the next one came: the two change places
  local old = S.st.tale
  if old and STORIES[old.id] and (not s or s.ended or s.off or s.pend) then
    b[#b + 1] = { 'b', S.F(L('Вернуться к прежней: {1}', 'Go back to the earlier one: {1}'), T(STORIES[old.id]().t)), function()
      S.st.tale = s and not s.ended and s or nil
      S.st.story = old; old.off = nil
      Story.tick()
    end }
  end
  if h.debt then
    b[#b + 1] = { 'gap', 6 }
    b[#b + 1] = { 'r', L('Семейный долг', 'Family debt'), S.money(h.debt) }
    b[#b + 1] = { 'b', S.F(L('Внести в счёт долга {1}', 'Pay {1} off the debt'), S.money(min(h.debt, 10 * RATE))), Story.repay, nil, h.cash <= 0 and L('Денег нет.', 'No money.') or nil }
  end
  for _, tr in ipairs(Story.traitLines(h)) do
    b[#b + 1] = { 'gap', 6 }; b[#b + 1] = { 't', tr[1] }; b[#b + 1] = { 's', sums(tr[2]) }
  end
  if h.things then
    for id, n in pairs(h.things) do if n and id <= 17 then b[#b + 1] = { 'r', L('Вещь', 'A thing'), S.cap(S.Things.name(id)) } end end
  end
  return b
end
