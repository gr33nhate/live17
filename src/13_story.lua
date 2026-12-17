-- 13_story.lua: Origins (starting situations), optional personal stories, life goals and world events
local V = App.V
local fl, abs, min, max, round, clamp = App.math.fl, App.math.abs, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Hero, Items = V.World, V.Civic, V.Know, V.Hero, V.Items

local Story = {
  origin = 1,     -- index in ORIGINS
  s = nil,        -- { id, ch, pend, off, cid, cid2, day, wk, n, ended }
  pending = false,
  goal = 0, goalDone = false,
  mods = {},      -- { cid, clean, care, safe, econ, left, total }: scars of the past and the hero's own gifts to a town
}
local Events = { list = {}, pending = nil, next = 25, news = nil }
V.Story, V.Events = Story, Events
local KINDS

local function T(v) return v and L(v[1], v[2]) or '' end

-- ============================================================================
-- TOWNS FOR A BEGINNING
-- ============================================================================
local function wealth(t) return (t.d and (t.d.care + t.d.clean + t.d.safe) or 10) + (t.class or 1) * 6 + (t.now or 0) * 2 end
local function pickBest(live, score)
  local best, bs
  for _, id in ipairs(live) do
    local s = score(W.Cities()[id], id)
    if s and (not bs or s > bs) then best, bs = id, s end
  end
  return best
end
local function village(live) return pickBest(live, function(t) return t.class == 1 and 100 - wealth(t) - (t.now or 0) * 10 or nil end) end
local function richTown(live) return pickBest(live, function(t) return wealth(t) end) end
local function poorTown(live) return pickBest(live, function(t) return t.class >= 2 and 100 - wealth(t) or nil end) end
local function millTown(live) return pickBest(live, function(t) return (t.now or 0) * 10 - (t.d and t.d.clean or 5) end) end

-- The nth nearest reachable town (optionally filtered)
local function nearTown(cid, nth, pred)
  local c = W.Cities()[cid]
  local x1, y1 = W.xy(c.cells[1])
  local out = {}
  for id, t in ipairs(W.Cities()) do
    if id ~= cid and not t.ghost and (not t.roadNet or t.roadNet == c.roadNet) and (not pred or pred(t)) then
      local x2, y2 = W.xy(t.cells[1])
      out[#out + 1] = { id, abs(x1 - x2) + abs(y1 - y2) }
    end
  end
  table.sort(out, function(a, b) if a[2] == b[2] then return a[1] < b[1] end; return a[2] < b[2] end)
  local e = out[min(nth or 1, #out)]
  return e and e[1] or cid
end

local function addMod(cid, m) m.cid = cid; Story.mods[#Story.mods + 1] = m; return m end
local function befriend(ru, en, role, cid, trust) local c = Know.addContact(L(ru, en), role, cid, 0); c.trust = trust; return c end
local function say(tag, ru, en) V.log(tag, L(ru, en)) end

-- ============================================================================
-- ORIGINS. title, one line for the list, the opening text, the town, the changes, the story
-- ============================================================================
local ORIGINS = {
  { id = 'plain', story = 'letter', t = {'Обычная жизнь', 'An ordinary life'},
    d = {'Родной город, немного денег, никаких тайн', 'Home town, a little money, no secrets'} },
  { id = 'village', story = 'road', native = true, pick = village, t = {'Глухая деревня', 'A forgotten village'},
    d = {'Ни больницы, ни работы, в кармане $6', 'No clinic, no work, $6 in your pocket'},
    go = function(p)
      p.cash, p.bagType, p.rations, p.edu, p.familyTier, p.meds = 6, 0, 4, 1, 1, 0
      Hero.gainCraft(p, 8, 14); p.housing, p.homeCid = 'relatives', p.home
    end },
  { id = 'ruins', story = 'rebuild', native = true, pick = poorTown, t = {'Город в руинах', 'A town in ruins'},
    d = {'После беды уцелел один дом. Это ваш дом', 'One house survived the disaster: yours'},
    go = function(p, cid)
      p.cash, p.rations, p.noKin = 16, 3, true
      addMod(cid, { clean = -7, care = -7, safe = -5, econ = -40, left = 260, total = 260, ruin = 1 })
      if V.Past then V.Past.makeRuin(cid); Civic.economy() end
      Items.ownedHome[cid] = { cond = 2, upkeep = 4, tenant = false, rentRate = 20 }
      Hero.gainCraft(p, 4, 8)
    end },
  { id = 'lame', story = 'own_way', pick = richTown, t = {'Богатый город, хромая нога', 'Rich town, a lame leg'},
    d = {'Деньги есть, но каждый шаг даётся труднее', 'You have money, but every step is harder'},
    go = function(p) p.cash = 110; p.traits.lame = true; Items.bag[15] = 1; p.stats[6] = min(10, p.stats[6] + 1) end },
  { id = 'face', story = 'own_way', pick = richTown, t = {'Богатый город, обожжённое лицо', 'Rich town, a burned face'},
    d = {'На вас оглядываются, в контору не зовут', 'People stare and offices do not call back'},
    go = function(p) p.cash = 95; p.traits.scar = true; p.stats[2] = min(10, p.stats[2] + 1) end },
  { id = 'lungs', story = 'own_way', pick = millTown, t = {'Слабые лёгкие', 'Weak lungs'},
    d = {'Врач велит уехать из заводского дыма', 'The doctor tells you to leave the factory smoke'},
    go = function(p) p.cash = 58; p.traits.lungs = true; p.meds = 2; p.health = 78; p.chronic = 1 end },
  { id = 'deaf', story = 'own_way', native = true, t = {'Глухота', 'Deafness'},
    d = {'Руки мастера и тишина вокруг', "A craftsman's hands and silence around"},
    go = function(p, cid)
      p.cash = 40; p.traits.deaf = true; Hero.gainCraft(p, 7, 26)
      befriend('Мастер Аким', 'Master Akim', L('часовщик, знает жесты','watchmaker, knows signs'), cid, 48)
    end },
  { id = 'debt', story = 'debt', native = true, t = {'Семейный долг', 'A family debt'},
    d = {'Отец оставил дом, имя и $180 долга', 'Your father left a name and a $180 debt'},
    go = function(p, cid)
      p.cash = 24; p.familyTier = 1
      V.EduLaw.loans[1] = { id = 1, country = W.Cities()[cid].country, principal = 180, rate = 0.12, accruedInt = 0, weeklyPay = 5, nextDueDay = 14, stage = 0, kind = 'family' }
    end },
  { id = 'prison', story = 'second', t = {'После тюрьмы', 'After prison'},
    d = {'Свобода, $11 и запись, которую все видят', 'Freedom, $11 and a record everyone sees'},
    go = function(p, cid)
      p.cash, p.traits.record, p.noKin, p.housing, p.homeCid = 11, true, true, 'none', 0
      p.stats[1] = min(10, p.stats[1] + 1); p.tent = true; p.rations = 3
      befriend('Гриша Сиплый', 'Hoarse Gregory', L('сидели вместе','former cellmate'), cid, 40)
    end },
  { id = 'heir', story = 'house', t = {'Наследство', 'The inheritance'},
    d = {'Чужой город и дом, который вот-вот рухнет', 'A strange town and a house about to collapse'},
    go = function(p, cid)
      p.cash, p.noKin = 20, true
      Items.ownedHome[cid] = { cond = 1, upkeep = 6, tenant = false, rentRate = 30 }
    end },
  { id = 'refugee', story = 'stranger', foreign = true, t = {'Беженец', 'A refugee'},
    d = {'Чужая страна, ни родных, ни знакомых', 'A foreign country, no family, no friends'},
    go = function(p)
      p.cash, p.traits.foreign, p.noKin, p.housing, p.homeCid = 9, true, true, 'none', 0
      p.tent, p.rations = true, 4; p.stats[2] = min(10, p.stats[2] + 1)
    end },
  { id = 'orphan', story = 'sibling', t = {'Сирота ищет сестру', 'An orphan seeks a sister'},
    d = {'Вас разлучили в приюте много лет назад', 'You were parted in an orphanage long ago'},
    go = function(p) p.cash, p.noKin, p.familyTier, p.housing, p.homeCid = 19, true, 1, 'none', 0 end },
  { id = 'soldier', story = 'comrade', t = {'Солдат после войны', 'A soldier after the war'},
    d = {'Вещмешок, контузия и чужое письмо', 'A kitbag, shell shock and a letter not yours'},
    go = function(p, cid)
      p.cash, p.bagType, p.rations, p.chronic, p.stress, p.health = 22, 3, 5, 1, 38, 80
      p.stats[1], p.stats[2] = min(10, p.stats[1] + 1), min(10, p.stats[2] + 1); p.tent = true; p.traits.shell = true
    end },
  { id = 'sailor', story = 'shore', t = {'Моряк на берегу', 'A sailor ashore'},
    d = {'Судно списали, а ходить по земле вы отвыкли', 'The ship was scrapped and land feels strange'},
    go = function(p, cid)
      p.cash, p.noKin, p.housing, p.homeCid, p.bagType = 46, true, 'none', 0, 2
      Hero.gainCraft(p, 6, 16); Hero.gainCraft(p, 4, 8)
      befriend('Боцман Рябой', 'Pockmarked Boatswain', L('с вашего судна','from your ship'), cid, 42)
    end },
  { id = 'outcast', story = 'will', native = true, pick = richTown, t = {'Лишённый наследства', 'The disinherited'},
    d = {'Богатая семья, закрытая дверь, один костюм', 'A rich family, a shut door, one good suit'},
    go = function(p) p.cash, p.familyTier, p.noKin, p.outcast, p.edu = 14, 3, true, true, max(3, p.edu or 1); p.housing, p.homeCid = 'none', 0; p.stats[5] = min(10, p.stats[5] + 1) end },
  { id = 'artist', story = 'canvas', t = {'Художник без гроша', 'A penniless artist'},
    d = {'Одна удачная картина, и та у кредитора', 'One good painting, and a creditor has it'},
    go = function(p) p.cash, p.familyTier, p.rations = 12, 1, 1; p.stats[6] = min(10, p.stats[6] + 2); p.mood = 60; Hero.gainCraft(p, 5, 18) end },
  { id = 'exile', story = 'exile', foreign = true, t = {'Ссыльный', 'An exile'},
    d = {'Вас выслали за статью. Отмечаться по пятницам', 'Deported for an article. Report on Fridays'},
    go = function(p)
      p.cash, p.traits.foreign, p.traits.record, p.noKin, p.housing, p.homeCid = 30, true, true, true, 'none', 0
      p.edu = max(3, p.edu or 1); Hero.gainCraft(p, 15, 20); p.rations = 3
    end },
  { id = 'farmer', story = 'land', native = true, pick = village, t = {'Заложенная земля', 'Mortgaged land'},
    d = {'Дом, поле, корова и $140 банку', 'A house, a field, a cow and $140 owed'},
    go = function(p, cid)
      p.cash, p.rations, p.familyTier, p.noKin = 18, 6, 1, true
      Hero.gainCraft(p, 8, 24)
      Items.ownedHome[cid] = { cond = 5, upkeep = 4, tenant = false, rentRate = 15, up = { garden = 1 } }
      V.EduLaw.loans[1] = { id = 1, country = W.Cities()[cid].country, principal = 140, rate = 0.12, accruedInt = 0, weeklyPay = 4, nextDueDay = 21, stage = 0, kind = 'family' }
    end },
}
Story.ORIGINS = ORIGINS
function Story.originTitle(i) return T(ORIGINS[i or Story.origin].t) end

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
function Story.traitLines(p)
  local out = {}
  for _, k in ipairs({'blind', 'arm', 'leg', 'eye', 'lame', 'scar', 'lungs', 'deaf', 'shell', 'record', 'foreign'}) do
    if p.traits and p.traits[k] and TRAITS[k] then out[#out + 1] = { T(TRAITS[k][1]), T(TRAITS[k][2]) } end
  end
  return out
end
-- How much of the usual trust a conversation brings
function Story.trustGain(p, n)
  if p.traits and ((p.traits.deaf and not Items.hasItem(16)) or (p.traits.foreign and (p.weeksExp or 0) < 26)) then return max(1, fl(n * 0.6)) end
  return n
end

-- ============================================================================
-- PERSONAL STORIES. A chapter opens as a page with a decision; its aim stays in Affairs until done.
-- {c} = the target town, {n} = money or number kept in the story
-- ============================================================================
local function at(cid) return W.S(V.hero) == cid end
local function pay(p, n)
  if p.cash < n then V.err = L('Не хватает денег: нужно ', 'Not enough money: ') .. V.dollars(n); return false end
  p.cash = p.cash - n; return true
end
local function owned(cid) return Items.ownedHome[cid] end
local function worked(p, s, weeks) return (p.weeksExp or 0) - (s.wk or 0) >= weeks end
local function calm(p, n) p.stress = clamp((p.stress or 0) - n, 0, 100); p.mood = clamp((p.mood or 60) + n, 0, 100) end
local function fame(cid, n) if V.Politics then V.Politics.addFame(cid, n) end end
local function familyDebt()
  local sum = 0
  for _, l in ipairs(V.EduLaw and V.EduLaw.loans or {}) do if l.kind == 'family' then sum = sum + l.principal + l.accruedInt end end
  return sum
end

local NEXT = { { {'Дальше', 'Go on'} } }
local STORIES = {
  letter = { t = {'Старая расписка', 'An old promissory note'},
    { x = {'Разбирая отцовский ящик, вы нашли расписку: некий Савва из города {c} двадцать лет назад занял денег и не вернул. Бумага пожелтела, но подпись видна.',
           "In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},
      o = { { {'Съездить при случае', 'Visit him one day'} } }, aim = {'Доехать до города {c}', 'Travel to {c}'},
      start = function(s, cid) s.cid = nearTown(cid, 2) end, done = function(p, s) return at(s.cid) end },
    { x = {'Савва оказался стариком в муке по локоть: он держит маленькую пекарню. Прочёл расписку, сел и долго молчал. «Отец ваш нас тогда спас», — сказал он.',
           'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
      o = { { {'Взять $30 — всё, что у него есть', 'Take $30, all he has'}, function(p) p.cash = p.cash + 30 end },
            { {'Простить долг', 'Forgive the debt'}, function(p, s) befriend('Савва', 'Savva', L('пекарь','baker'), s.cid, 62); p.hasRec = true; calm(p, 10); s.n = 1 end },
            { {'Попросить научить ремеслу', 'Ask to be taught a trade'}, function(p, s) befriend('Савва', 'Savva', L('пекарь','baker'), s.cid, 45); Hero.gainCraft(p, 9, 10); Hero.gainCraft(p, 8, 6); s.n = 2 end } },
      aim = {'Прожить ещё два месяца своей жизнью', 'Live your own life for two more months'}, done = function(p, s) return V.elapsed - s.day >= 60 end },
    { x = {'Пришло письмо из города {c}. Савва пишет крупными буквами: пекарня расширилась, на вывеске теперь стоит и ваша фамилия. В конверте лежат деньги.',
           'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},
      o = { { {'Сохранить письмо', 'Keep the letter'}, function(p, s) p.cash = p.cash + (s.n == 1 and 70 or s.n == 2 and 45 or 12); calm(p, 15) end } } } },

  road = { t = {'Дорога из деревни', 'The road out'},
    { x = {'Бабушка говорит: отсюда уезжают один раз. В деревне нет ни врача, ни лавки с хлебом, а до ближайшего города {c} день пути. На дорогу и первую неделю нужно хотя бы $25.',
           'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
      o = NEXT, aim = {'Скопить $25: работа на ферме, ягоды, попутный заработок', 'Save $25: farm work or odd jobs'},
      start = function(s, cid) s.home = cid; s.cid = nearTown(cid, 1, function(t) return t.class >= 2 end) end, done = function(p) return p.cash >= 25 end },
    { x = {'Деньги собраны. Вечером к вам пришёл сосед: деревня решила копать колодец, не хватает $20 и рабочих рук. «Уедешь — поймём», — сказал он.',
           'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},
      o = { { {'Отдать $20 на колодец', 'Give $20 for the well'}, function(p, s)
                if not pay(p, 20) then return false end
                addMod(s.home, { clean = 3, care = 1, left = 1, total = 0 }); Civic.refresh(); fame(s.home, 20); p.energy = max(5, p.energy - 20); s.n = 1; calm(p, 10)
                say(L('Колодец','Well'), 'Деревня получила чистую воду.', 'The village has clean water now.')
              end },
            { {'Беречь деньги и ехать', 'Keep the money and go'} } },
      aim = {'Добраться до города {c}', 'Reach {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Город {c}. Трамвайный звон, вывески, никто не здоровается. Здесь не знают, чей вы и откуда. Можно стать кем угодно, но начать придётся с угла под крышей.',
           '{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},
      o = NEXT, aim = {'Снять жильё и отработать четыре недели', 'Rent a place and work four weeks'}, done = function(p, s) return Items.lease ~= nil and worked(p, s, 4) end },
    { x = {'Из деревни пришло письмо. Бабушка просит не присылать денег, а приехать на праздник. Внизу чужой рукой приписано: «Молодые спрашивают, как ты это сделал(а)».',
           'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
      o = { { {'Позвать молодых к себе', 'Invite the young ones'}, function(p, s) befriend('Земляк Тихон', 'Tikhon from home', L('приехал следом','followed you'), s.cid, 58); calm(p, 12) end },
            { {'Послать домой $15', 'Send $15 home'}, function(p, s) if not pay(p, 15) then return false end; fame(s.home, 15); calm(p, 18) end } } } },

  rebuild = { t = {'Поднять город', 'Raise the town'},
    { x = {'Половина улиц лежит кирпичом. Колодцы засыпаны, врач уехал, ночью горит один фонарь — у вас. Люди ночуют в подвалах и смотрят на ваш дом: он стоит, значит, стоять можно.',
           'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
      o = { { {'Разбирать завалы вместе со всеми', 'Clear rubble with everyone'}, function(p, s) p.energy = max(5, p.energy - 25); fame(s.home, 8) end } },
      start = function(s, cid) s.home = cid; s.cid = cid end,
      aim = {'Отработать здесь 3 недели или починить свой дом до 4/10', 'Work here for 3 weeks or repair your house to 4/10'},
      done = function(p, s) local h = owned(s.home); return worked(p, s, 3) or (h and h.cond >= 4) end },
    { x = {'На площади собрались люди. Денег хватит на одно дело, и спорят до крика. Потом все замолчали и повернулись к вам.',
           'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
      o = { { {'Колодцы и вывоз мусора ($15 своих)', 'Wells and rubbish ($15 of yours)'}, function(p, s) if not pay(p, 15) then return false end; addMod(s.home, { clean = 4, econ = 6, left = 1, total = 0 }); Civic.refresh(); fame(s.home, 15) end },
            { {'Больница в школе ($15 своих)', 'A clinic in the school ($15 of yours)'}, function(p, s) if not pay(p, 15) then return false end; addMod(s.home, { care = 4, econ = 6, left = 1, total = 0 }); Civic.refresh(); fame(s.home, 15) end },
            { {'Ночной дозор ($5 своих)', 'A night watch ($5 of yours)'}, function(p, s) if not pay(p, 5) then return false end; addMod(s.home, { safe = 4, econ = 6, left = 1, total = 0 }); Civic.refresh(); fame(s.home, 12); p.stress = clamp(p.stress + 8, 0, 100) end } },
      aim = {'Прожить здесь полгода', 'Live here for half a year'}, done = function(p, s) return V.elapsed - s.day >= 150 and at(s.home) end },
    { x = {'На углу открылась лавка. Не склад помощи, а лавка с ценником и ворчливым хозяином. Вас зовут в ратушу: «Город надо кому-то вести. Мы подпишемся за вас».',
           'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
      o = { { {'Согласиться и готовиться к выборам', 'Agree and prepare for the election'}, function(p, s) fame(s.home, 35); p.hasRec = true end },
            { {'Отказаться: хватит своего дома', 'Refuse: your own house is enough'}, function(p) calm(p, 20) end } } } },

  own_way = { t = {'По-своему', 'Your own way'},
    { x = {'Вы привыкли: сначала видят недуг, потом вас. В газете мелкое объявление: в городе {c} мастера и служащие с увечьями держат общую артель. Им нужны руки и головы.',
           'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
      o = { { {'Запомнить адрес', 'Remember the address'} } }, aim = {'Доехать до города {c}', 'Travel to {c}'},
      start = function(s, cid) s.cid = nearTown(cid, 1, function(t) return t.class >= 2 or (t.now or 0) > 0 end) end, done = function(p, s) return at(s.cid) end },
    { x = {'В артели шумно. Никто не жалеет и не отводит глаз. Староста Вера показывает полки: «Чего хочешь? Ремесло, вещь, которая облегчит день, или людей, к которым можно прийти?»',
           'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},
      o = { { {'Ремесло: учиться у мастеров', 'A craft: learn from the masters'}, function(p) Hero.gainCraft(p, 7, 14); Hero.gainCraft(p, 11, 10) end },
            { {'Вещь ($10 за материал)', 'A thing ($10 for materials)'}, function(p)
                if not pay(p, 10) then return false end
                local id = p.traits.lame and 15 or p.traits.deaf and 16 or p.traits.lungs and 17 or 4
                Items.bag[id] = 1
                say(L('Артель','Workshop'), 'Вам сделали: ' .. Items.def(id)[2] .. '.', 'They made you: ' .. Items.def(id)[3] .. '.')
              end },
            { {'Людей', 'People'}, function(p, s) befriend('Вера из артели', 'Vera of the workshop', L('староста','elder'), s.cid, 64); p.hasRec = true; calm(p, 10) end } },
      aim = {'Отработать 12 недель на любой работе', 'Work 12 weeks at any job'}, done = function(p, s) return worked(p, s, 12) end },
    { x = {'На улице вас остановил парень лет шестнадцати. У него та же беда, и он смотрит на вас так, будто вы знаете ответ. «Вас взяли. Как?»',
           'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
      o = { { {'Рассказать всё честно и помочь', 'Tell him honestly and help'}, function(p) local c = W.S(V.hero) or p.startCid; befriend('Ученик Мишка', 'Misha the pupil', L('ваш ученик','your pupil'), c, 60); fame(c, 12); calm(p, 20) end },
            { {'Дать адрес артели', 'Give him the address'}, function(p) calm(p, 10) end } } } },

  debt = { t = {'Отцовский долг', "Father's debt"},
    { x = {'Отец оставил фамилию, дырявую шляпу и $180 долга. Кредитор Лазарь не злой человек, он просто считает. «Пять долларов в неделю, — сказал он, — и мы с вами даже подружимся».',
           'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
      o = NEXT, aim = {'Снизить долг до $90 (вкладка «Банк»)', 'Bring the debt down to $90 (Bank tab)'},
      start = function(s, cid) s.cid = cid end, done = function() return familyDebt() <= 90 end },
    { x = {'Лазарь пришёл сам. «Половина. Уважаю. Есть способ закрыть остальное за вечер: отвезти чемодан и не спрашивать, что внутри».',
           'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},
      o = { { {'Отвезти чемодан (риск суда)', 'Carry the suitcase (risk of court)'}, function(p, s)
                for _, l in ipairs(V.EduLaw.loans) do if l.kind == 'family' then l.principal, l.accruedInt = 0, 0 end end
                if V.rollHero(100) <= 40 then V.EduLaw.openCase(s.cid, L('Провоз краденого','Carrying stolen goods'), 70, 14, 3); V.err = L('На вокзале вас остановил патруль. Назначен суд.', 'A patrol stopped you at the station. A trial is set.')
                else V.err = L('Долг закрыт. Что было в чемодане, вы не узнали.', 'The debt is closed. You never learned what was inside.') end
              end },
            { {'Отказаться и платить как платили', 'Refuse and keep paying'}, function(p) calm(p, 5); p.hasRec = true end } },
      aim = {'Закрыть долг полностью', 'Pay the debt off'}, done = function() return familyDebt() <= 0 end },
    { x = {'Лазарь вернул расписку. На обороте почерк отца: «Занял не на карты. На лекарства маленькому. Он(а) поймёт». Маленьким были вы.',
           "Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},
      o = { { {'Сохранить расписку', 'Keep the paper'}, function(p, s) calm(p, 30); befriend('Лазарь', 'Lazar', L('бывший кредитор','former creditor'), s.cid, 60) end } } } },

  comrade = { t = {'Письмо товарища', "A comrade's letter"},
    { x = {'В подкладке вещмешка лежит письмо. Андрей отдал его в последнюю ночь: «Если что, отвези сам. Почте не верь». На конверте город {c} и ни улицы, ни дома.',
           'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
      o = { { {'Отвезти', 'Deliver it'} }, { {'Сначала прочесть', 'Read it first'}, function(p, s) s.n = 1; p.stress = clamp(p.stress + 8, 0, 100) end } },
      start = function(s, cid) s.cid = nearTown(cid, 2) end, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Адрес подсказал почтальон. Дверь открыла женщина с мукой на руках и сразу всё поняла по вашей шинели. За её юбкой прячется мальчик с глазами Андрея. Писем от него не было два года.',
           'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
      o = { { {'Отдать письмо и рассказать правду', 'Give the letter and tell the truth'}, function(p, s) befriend('Марфа, вдова Андрея', 'Martha, Andrew\'s widow', L('печёт хлеб','bakes bread'), s.cid, 58); calm(p, 12); s.n = 2 end },
            { {'Сказать, что он погиб героем', 'Say he died a hero'}, function(p, s) befriend('Марфа, вдова Андрея', 'Martha, Andrew\'s widow', L('печёт хлеб','bakes bread'), s.cid, 48); p.stress = clamp(p.stress + 6, 0, 100) end },
            { {'Оставить письмо и $15', 'Leave the letter and $15'}, function(p, s) if not pay(p, 15) then return false end; befriend('Марфа, вдова Андрея', 'Martha, Andrew\'s widow', L('печёт хлеб','bakes bread'), s.cid, 52); calm(p, 6) end } },
      aim = {'Вернуться к мирной жизни: отработать 8 недель', 'Return to peaceful life: work 8 weeks'}, done = function(p, s) return worked(p, s, 8) end },
    { x = {'Ночью вы впервые не проснулись от тишины. Утром посылка: каравай и листок в косую линейку. Мальчик пишет, что решил стать тем, кто строит мосты, и спрашивает, были ли вы с папой на мосту.',
           'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
      o = { { {'Написать ему всё, что помните', 'Write all you remember'}, function(p) p.traits.shell = nil; p.chronic = 0; calm(p, 25) end },
            { {'Послать готовальню · $8', 'Send a drawing set · $8'}, function(p) if not pay(p, 8) then return false end; p.traits.shell = nil; calm(p, 22); p.hasRec = true end } } } },

  shore = { t = {'Берег', 'The shore'},
    { x = {'Земля не качается, и от этого тошнит. Боцман говорит: «Всё, приплыли. Теперь учись жить там, где дом не двигается». Контора выдала расчёт и адрес ночлежки.',
           'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
      o = NEXT, start = function(s, cid) s.cid = nearTown(cid, 2) end, aim = {'Снять жильё и отработать 4 недели', 'Rent a place and work 4 weeks'}, done = function(p, s) return Items.lease ~= nil and worked(p, s, 4) end },
    { x = {'Боцман принёс новость, пахнущую смолой: в городе {c} стоит ваша «Чайка». Не разобрали! Её поставили на прикол и ищут тех, кто знает машину.',
           'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},
      o = { { {'Поехать посмотреть', 'Go and see'} }, { {'Не бередить', 'Let it lie'}, function(p) p.stress = clamp(p.stress + 5, 0, 100) end } }, aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'«Чайка» стоит ржавая, чужая и родная. Хозяин предлагает: вернуть её в рейс или поставить навсегда у набережной и открыть в ней столовую. «Вам решать. Вы её слышите».',
           'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
      o = { { {'В рейс: взять долю и отпустить', 'To sea: take a share and let go'}, function(p) p.cash = p.cash + 65; calm(p, 10) end },
            { {'К набережной: столовая «Чайка»', 'To the quay: the Seagull canteen'}, function(p, s) befriend('Боцман Рябой', 'Pockmarked Boatswain', L('кок столовой «Чайка»','cook at the Seagull'), s.cid, 72); fame(s.cid, 25); p.cash = p.cash + 20; calm(p, 20) end } } } },

  will = { t = {'Закрытая дверь', 'The shut door'},
    { x = {'Отец сказал это при гостях, не повышая голоса. Теперь у вас костюм, воспитание и нет ключа. Старый дворецкий сунул вам в карман свёрток с хлебом: «Вы ещё удивите их, молод<ой человек|ая госпожа>».',
           'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},
      o = NEXT, start = function(s, cid) s.cid = cid end, aim = {'Заработать самому: 10 недель стажа', 'Earn your own way: work 10 weeks'}, done = function(p, s) return worked(p, s, 10) end },
    { x = {'Дворецкий ждёт у вашей проходной. Отец болен и никого не подпускает. «Он не попросит. Но кресло у окна повернул к воротам».',
           'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
      o = { { {'Прийти', 'Come'}, function(p, s) s.n = 1; calm(p, 6) end }, { {'Написать письмо', 'Write a letter'}, function(p, s) s.n = 2 end }, { {'Не приходить', 'Stay away'}, function(p, s) s.n = 3; p.stress = clamp(p.stress + 10, 0, 100) end } },
      aim = {'Прожить ещё два месяца', 'Live two more months'}, done = function(p, s) return V.elapsed - s.day >= 60 end },
    { x = {'Нотариус снял шляпу и протёр очки. Завещание переписали за день до конца. Дом уходит городу под больницу, а вам конверт: «Я видел тебя у проходной. Ты держал<|а> спину. Прости. Я не умел иначе».',
           'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
      o = { { {'Взять $150 и помнить', 'Take the $150 and remember'}, function(p) p.cash = p.cash + 150; calm(p, 10) end },
            { {'Отдать деньги на больницу', 'Give the money to the hospital'}, function(p, s) addMod(s.cid, { care = 3, left = 1, total = 0 }); Civic.refresh(); fame(s.cid, 35); p.hasRec = true; calm(p, 22) end } } } },

  canvas = { t = {'Картина', 'The painting'},
    { x = {'Вы написали сотню холстов и одну картину. Её забрал кредитор за долг в $12, а теперь говорят, что она висит в городе {c} в гостиной и гости перед ней замолкают.',
           'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
      o = { { {'Увидеть её ещё раз', 'See it once more'} } }, start = function(s, cid) s.cid = nearTown(cid, 2, function(t) return t.class >= 2 end) end,
      aim = {'Доехать до города {c}', 'Travel to {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Хозяйка гостиной не знала имени автора. Она предлагает три вещи: заказ на портрет, место учителя рисования или саму картину, но за $30.',
           'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},
      o = { { {'Писать портрет', 'Paint the portrait'}, function(p, s) p.cash = p.cash + 28; p.energy = max(5, p.energy - 20); fame(s.cid, 8); s.n = 1 end },
            { {'Учить детей рисовать', 'Teach children to draw'}, function(p, s) Hero.gainCraft(p, 13, 15); p.hasRec = true; s.n = 2; calm(p, 8) end },
            { {'Выкупить картину · $30', 'Buy the picture back · $30'}, function(p, s) if not pay(p, 30) then return false end; s.n = 3; calm(p, 18) end } },
      aim = {'Прожить полгода и не бросить кисть', 'Live half a year without giving up the brush'}, done = function(p, s) return V.elapsed - s.day >= 150 end },
    { x = {'Вторая картина пришла сама, под утро. Вы отошли к двери, посмотрели и поняли, что больше не спрашиваете, хорошо ли это. Столичный музей прислал человека с рулеткой.',
           'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},
      o = { { {'Продать музею', 'Sell it to the museum'}, function(p) p.cash = p.cash + 120; fame(W.S(V.hero) or p.startCid, 20); calm(p, 10) end },
            { {'Повесить в местной больнице', 'Hang it in the local hospital'}, function(p) fame(W.S(V.hero) or p.startCid, 35); calm(p, 28) end } } } },

  exile = { t = {'Чужие пятницы', 'Fridays abroad'},
    { x = {'За одну статью вы получили чемодан и чужую границу. По пятницам нужно расписываться у пристава. Он зевает, но книгу держит открытой.',
           'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},
      o = { { {'Расписаться', 'Sign'} }, { {'Расписаться с ошибкой в его имени', 'Sign and misspell his name'}, function(p) calm(p, 6) end } }, start = function(s, cid) s.cid = cid end,
      aim = {'Отработать 12 недель без новых дел в суде', 'Work 12 weeks'}, done = function(p, s) return worked(p, s, 12) end },
    { x = {'Пристав отложил перо. «Нас просят напечатать, что вы раскаялись. Тогда домой. А наша газета просит напечатать, почему нет. Тогда останетесь насовсем».',
           'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},
      o = { { {'Писать правду', 'Write the truth'}, function(p, s) s.n = 1; fame(s.cid, 25); p.traits.record = nil; Hero.gainCraft(p, 15, 8) end },
            { {'Подписать раскаяние', 'Sign the repentance'}, function(p, s) s.n = 2; p.traits.record = nil; p.cash = p.cash + 25; p.mood = max(0, p.mood - 25) end },
            { {'Молчать', 'Keep silent'}, function(p, s) s.n = 3; p.stress = clamp(p.stress + 8, 0, 100) end } },
      aim = {'Прожить здесь ещё полгода', 'Live here for half a year more'}, done = function(p, s) return V.elapsed - s.day >= 150 end },
    { x = {'В пятницу вы пришли по привычке. Книга закрыта, на ней стоит чай. «Садитесь, — говорит пристав. — Отмечаться больше не надо. Но вы приходите. Тут без вас скучно».',
           'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
      o = { { {'Остаться: теперь это дом', 'Stay: this is home now'}, function(p, s) p.traits.foreign, p.traits.record = nil, nil; p.home = s.cid; befriend('Пристав Ганс', 'Officer Hans', L('играет в шахматы','plays chess'), s.cid, 60); calm(p, 22) end },
            { {'Просить визу домой', 'Ask for a visa home'}, function(p) p.traits.record = nil; p.cash = p.cash + 40; calm(p, 10) end } } } },

  land = { t = {'Земля', 'The land'},
    { x = {'Банк прислал бумагу с гербом: $140, иначе поле уйдёт с торгов. Корова смотрит так, будто читала. Дед говорил: «Землю не продают. На ней стоят».',
           'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
      o = NEXT, start = function(s, cid) s.home = cid; s.cid = nearTown(cid, 1, function(t) return t.class >= 2 end) end,
      aim = {'Снизить долг до $70 (вкладка «Банк»)', 'Bring the debt down to $70 (Bank tab)'}, done = function() return familyDebt() <= 70 end },
    { x = {'Приехал человек в чистых сапогах. Через поле пойдёт дорога, и он заплатит сразу. Соседи стоят у забора и молчат: если уступите вы, уступят все.',
           'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},
      o = { { {'Продать полосу за $60', 'Sell a strip for $60'}, function(p, s) p.cash = p.cash + 60; s.n = 1; fame(s.home, -8) end },
            { {'Собрать соседей и торговаться вместе', 'Bargain together with the neighbours'}, function(p, s) s.n = 2; p.energy = max(5, p.energy - 15); fame(s.home, 20); p.cash = p.cash + 25 end },
            { {'Отказать', 'Refuse'}, function(p, s) s.n = 3; calm(p, 6) end } },
      aim = {'Закрыть долг полностью', 'Pay the debt off'}, done = function() return familyDebt() <= 0 end },
    { x = {'Бумагу с гербом вы сожгли. Весной из земли вышел тот же ровный ряд, что и при деде. На меже стоит соседский мальчишка: «А меня научите?»',
           'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
      o = { { {'Учить', 'Teach him'}, function(p, s) befriend('Сашка с межи', 'Sasha from next door', L('ваш ученик','your pupil'), s.home, 60); Hero.gainCraft(p, 8, 10); calm(p, 22) end },
            { {'Открыть артель с соседями', 'Start a cooperative'}, function(p, s) addMod(s.home, { econ = 8, care = 1, left = 1, total = 0 }); Civic.refresh(); fame(s.home, 30); p.hasRec = true end } } } },

  legacy = { t = {'Имя на двери', 'The name on the door'},
    { x = {'В ящике стола всё осталось как было: очки, расчёска, тетрадь в клетку. На первой странице ваше имя и год рождения, дальше пусто. Похоже, тетрадь ждала, когда вы её продолжите.',
           'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
      o = { { {'Записать первый день', 'Write down the first day'}, function(p) calm(p, 8) end }, { {'Убрать тетрадь обратно', 'Put the notebook back'}, function(p, s) s.n = 1 end } },
      start = function(s, cid) s.cid = cid end, aim = {'Встать на ноги: отработать 10 недель', 'Stand on your own feet: work 10 weeks'}, done = function(p, s) return worked(p, s, 10) end },
    { x = {'На улице вас остановил старик. «Одно лицо. И походка. Я вашему родителю должен остался, всё собирался отдать». Он роется в кармане и смотрит с надеждой.',
           'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
      o = { { {'Взять долг', 'Take the money'}, function(p) p.cash = p.cash + 22 end }, { {'Попросить рассказать о прошлом', 'Ask for a story instead'}, function(p) calm(p, 16); p.hasRec = true end } },
      aim = {'Прожить полгода своей жизнью', 'Live your own life for half a year'}, done = function(p, s) return V.elapsed - s.day >= 150 end },
    { x = {'Табличка на двери потускнела. Мастер спрашивает, какое имя вырезать на новой: прежнее, ваше или оба. Места хватит на два.',
           'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
      o = { { {'Оба имени', 'Both names'}, function(p, s) fame(s.cid, 12); calm(p, 25) end }, { {'Только своё', 'Only mine'}, function(p) calm(p, 14); Hero.gainCraft(p, 16, 6) end }, { {'Оставить старую', 'Keep the old one'}, function(p) calm(p, 18) end } } } },

  second = { t = {'Второй раз', 'A second time'},
    { x = {'Ворота закрылись за спиной. В кармане $11 и справка. Надзиратель сказал на прощание: «Первый месяц решает всё». Гриша, с которым вы сидели, уже ждёт через дорогу.',
           'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
      o = { { {'Кивнуть ему и пойти искать работу', 'Nod to him and look for work'} } },
      start = function(s, cid) s.cid = cid end, aim = {'Отработать 4 недели', 'Work 4 weeks'}, done = function(p, s) return worked(p, s, 4) end },
    { x = {'Гриша пришёл ночью со свёртком. «Полежит неделю, получишь $30. Ты же знаешь, к кому мне ещё идти». Он не смотрит в глаза.',
           'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},
      o = { { {'Взять свёрток и $30', 'Take the parcel and $30'}, function(p, s)
                p.cash = p.cash + 30; s.n = 1
                if V.rollHero(100) <= 40 then V.EduLaw.openCase(s.cid, L('Хранение краденого','Keeping stolen goods'), 60, 21, 3); V.err = L('Через два дня пришли с обыском. Назначен суд.', 'Two days later the police searched your place. A trial is set.') end
              end },
            { {'Отказать', 'Refuse'}, function(p) p.stress = clamp(p.stress + 10, 0, 100) end },
            { {'Позвать его к себе на работу', 'Offer him a job with you'}, function(p, s) local c = befriend('Гриша Сиплый', 'Hoarse Gregory', L('работает честно','works honestly'), s.cid, 70); c.role = L('работает честно','works honestly'); p.energy = max(5, p.energy - 15); s.n = 2 end } },
      aim = {'Набрать 26 недель честного стажа', 'Reach 26 weeks of honest work'}, done = function(p) return (p.weeksExp or 0) >= 26 end },
    { x = {'В управе вам выдали новую бумагу. В ней имя, ремесло и стаж. Графы о сроке больше нет. Чиновник даже не поднял головы: для него это обычный вторник.',
           'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},
      o = { { {'Сложить бумагу и выйти на улицу', 'Fold the paper and walk out'}, function(p, s) p.traits.record = nil; calm(p, s.n == 2 and 30 or 20); p.hasRec = true end } } } },

  house = { t = {'Дом двоюродной тётки', "A distant aunt's house"},
    { x = {'Тётку вы не видели ни разу. Она оставила вам дом: крыша провисла, в зале растёт берёза, соседи ставят ставки, до какой зимы он достоит.',
           'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
      o = NEXT, start = function(s, cid) s.home = cid; s.cid = cid end, aim = {'Починить дом до 4/10 (Место → Жильё)', 'Repair the house to 4/10 (Place → Housing)'},
      done = function(p, s) local h = owned(s.home); return not h or h.cond >= 4 end },
    { x = {'Под половицей нашлась жестянка с письмами. Тётка всю жизнь переписывалась с кем-то, подписанным одной буквой. Антиквар даёт за них $35. На конвертах есть обратный адрес.',
           'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},
      o = { { {'Продать письма', 'Sell the letters'}, function(p) p.cash = p.cash + 35 end },
            { {'Написать по адресу', 'Write to the address'}, function(p, s) s.n = 1; calm(p, 8) end } },
      aim = {'Довести дом до 8/10', 'Bring the house to 8/10'}, done = function(p, s) local h = owned(s.home); return not h or h.cond >= 8 end },
    { x = {'Дом стоит прямо, окна светятся. На крыльце старик в дорожном пальто держит шляпу в руках. Он говорит, что опоздал на сорок лет, и просит посидеть в зале пять минут.',
           'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},
      o = { { {'Поставить чайник', 'Put the kettle on'}, function(p, s) calm(p, 25); if s.n == 1 then befriend('Господин Н.', 'Mr N.', L('друг вашей тётки',"your aunt's friend"), s.home, 75); p.cash = p.cash + 60 else befriend('Господин Н.', 'Mr N.', L('друг вашей тётки',"your aunt's friend"), s.home, 45) end end } } } },

  stranger = { t = {'Чужой язык', 'A foreign tongue'},
    { x = {'Вы перешли границу с одним узлом. Здесь иначе здороваются и иначе молчат. Хозяйка ночлежки записала ваше имя с ошибкой, и поправлять её не хватило слов.',
           'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
      o = NEXT, start = function(s, cid) s.cid = cid end, aim = {'Снять жильё и найти работу', 'Rent a place and find a job'},
      done = function(p) return Items.lease ~= nil and V.Jobs and V.Jobs.current ~= nil end },
    { x = {'На рынке вы услышали родную речь. Женщина с ребёнком считает мелочь и не может сосчитать: руки дрожат. Вы были ею месяц назад.',
           'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},
      o = { { {'Отдать $10 и показать, где ночлег', 'Give $10 and show her the hostel'}, function(p, s) if not pay(p, 10) then return false end; befriend('Мария с рынка', 'Maria from the market', L('землячка','from home'), s.cid, 66); calm(p, 12) end },
            { {'Показать дорогу', 'Show her the way'}, function(p, s) befriend('Мария с рынка', 'Maria from the market', L('землячка','from home'), s.cid, 35) end },
            { {'Пройти мимо', 'Walk past'}, function(p) p.mood = max(0, p.mood - 10) end } },
      aim = {'Отработать 26 недель', 'Work 26 weeks'}, done = function(p) return (p.weeksExp or 0) >= 26 end },
    { x = {'Чиновник прочёл вашу фамилию вслух, без ошибки, и протянул паспорт. За дверью соседка спросила, который час, не заметив акцента. Вы ответили и только потом поняли, что ответили не думая.',
           'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
      o = { { {'Остаться', 'Stay'}, function(p) p.traits.foreign = nil; calm(p, 25) end } } } },

  sibling = { t = {'Сестра', 'The sister'},
    { x = {'Вас развели по разным коридорам, когда вам было семь. От неё осталась половина открытки с мельницей. Приютский архив хранится в городе {c}.',
           'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},
      o = NEXT, start = function(s, cid) s.cid = nearTown(cid, 2); s.cid2 = nearTown(s.cid, 3) end, aim = {'Доехать до архива: {c}', 'Reach the archive: {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Архивариус качает головой: выдавать не положено. На столе у него остывший чай и стопка дел до потолка.',
           'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},
      o = { { {'Дать $10', 'Give him $10'}, function(p, s) if not pay(p, 10) then return false end; s.cid = s.cid2 end },
            { {'Разобрать ему дела за день', 'Sort his files for a day'}, function(p, s) p.energy = max(5, p.energy - 35); Hero.gainCraft(p, 11, 4); s.cid = s.cid2 end },
            { {'Рассказать про открытку', 'Tell him about the postcard'}, function(p, s)
                s.cid = s.cid2
                if (p.stats[5] or 5) < 6 then p.stress = clamp(p.stress + 12, 0, 100); V.err = L('Он молчал долго. Потом всё же открыл шкаф.', 'He was silent for a long time. Then he opened the cabinet.') end
              end } },
      aim = {'Адрес есть: город {c}', 'You have the address: {c}'}, done = function(p, s) return at(s.cid) end },
    { x = {'Дверь открыла женщина с вашими бровями. Вы молча показали открытку. Она ушла в комнату, долго гремела ящиками и вынесла вторую половину мельницы.',
           'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},
      o = { { {'Остаться рядом с ней', 'Stay near her'}, function(p, s)
                befriend('Сестра Нина', 'Sister Nina', L('ваша сестра','your sister'), s.cid, 90); calm(p, 35)
                p.noKin = nil; p.home = s.cid; Items.syncHousing()
                V.err = L('У сестры есть комната для вас: жильё в этом городе теперь бесплатное.', 'Your sister has a room for you: housing in this town is free now.')
              end },
            { {'Писать друг другу', 'Write to each other'}, function(p, s) befriend('Сестра Нина', 'Sister Nina', L('ваша сестра','your sister'), s.cid, 85); calm(p, 25); p.cash = p.cash + 25 end } } } },
}

local function fill(v)
  local s = Story.s or {}
  local t = W.Cities()[s.cid or 0]
  return (T(v):gsub('{c}', t and W.title(t) or '?'):gsub('{n}', tostring(s.n or '')):gsub('<([^<>|]*)|([^<>|]*)>', V.person and V.person.sex == 2 and '%2' or '%1'))
end
function Story.def() return Story.s and STORIES[Story.s.id] end
function Story.chapter() local d = Story.def(); return d and d[Story.s.ch] end

-- What the town's past and present add to one of its scales, in words
function Story.whyTown(cid, key)
  local out = ''
  for _, m in ipairs(Story.mods) do
    if m.cid == cid and (m[key] or 0) ~= 0 then
      out = out .. (m[key] < 0 and L(' Город ещё не оправился от беды.', ' The town has not recovered from the disaster yet.') or L(' Помогло и то, что сделали вы.', ' What you did helped too.'))
    end
  end
  for _, ev in ipairs(Events.here(cid)) do
    if (KINDS[ev.k][key] or 0) ~= 0 then out = out .. ' ' .. T(KINDS[ev.k].t) .. '.' end
  end
  return out
end

function Story.start(id, cid)
  if not STORIES[id] then Story.s = nil; return end
  Story.s = { id = id, ch = 1, day = V.elapsed or 0, wk = 0, pend = true }
  if STORIES[id][1].start then STORIES[id][1].start(Story.s, cid) end
  Story.pending = true
end

-- Has the current aim been reached? Then the next chapter opens.
function Story.check()
  local s, p = Story.s, V.person
  if V.jailed and V.jailed() then return false end
  if not s or s.ended or s.off or s.pend or not p or not p.alive then return false end
  local c = Story.chapter()
  if not c or not c.done or not c.done(p, s) then return false end
  s.ch = s.ch + 1; s.pend = true; Story.pending = true
  V.dirty = true
  return true
end

function Story.choose(k)
  local s, p, c = Story.s, V.person, Story.chapter()
  if not s or not s.pend or not c then Story.pending = false; return end
  local o = c.o[k]
  return App.tx(function()
    if o[2] and o[2](p, s) == false then return false end
    s.pend = false; Story.pending = false
    s.day, s.wk = V.elapsed or 0, p.weeksExp or 0
    V.log(T(Story.def().t), T(o[1]) .. '.')
    if not c.done then
      s.ended = true
      V.log(T(Story.def().t), L('История закончена.', 'The story is over.'))
    end
    return true
  end)
end

function Story.aimText()
  local s, c = Story.s, Story.chapter()
  if not s or not c then return nil end
  if s.ended then return L('История закончена.', 'The story is over.') end
  if s.pend then return L('Ждёт вашего решения', 'Waits for your decision') end
  return fill(c.aim)
end

-- ============================================================================
-- LIFE GOALS: one of ten, chosen freely, kept for the final page
-- ============================================================================
local function friends() local n = 0; for _, c in ipairs(Know.contacts) do if (c.trust or 0) >= 55 then n = n + 1 end end; return n end
local GOALS = {
  { {'Свой дом', 'A house of my own'}, {'в хорошем состоянии, 8/10', 'in good repair, 8/10'}, function() local b = 0; for _, e in ipairs(Items.allProps()) do b = max(b, e[2].cond) end; return b, 8 end },
  { {'$2000 за душой', '$2000 to my name'}, {'наличными', 'in cash'}, function(p) return max(0, p.cash), 2000 end },
  { {'Диплом университета', 'A university degree'}, {'образование 4 из 4', 'education 4 of 4'}, function(p) return p.edu or 1, 4 end },
  { {'Мастер своего дела', 'Master of a trade'}, {'любое ремесло 75/100', 'any craft at 75/100'}, function(p) local b = 0; for _, v in pairs(p.crafts or {}) do b = max(b, v) end; return b, 75 end },
  { {'Мэр города', 'Mayor of a town'}, {'победить на выборах', 'win an election'}, function() return V.Politics and V.Politics.mayorCid > 0 and 1 or 0, 1 end },
  { {'Пятеро друзей', 'Five friends'}, {'доверие от 55', 'trust 55 or more'}, function() return friends(), 5 end },
  { {'Увидеть мир', 'See the world'}, {'побывать в 12 поселениях', 'visit 12 settlements'}, function() return #Know.visitedCityIds(), 12 end },
  { {'Завод', 'A factory'}, {'своё дело с тремя цехами', 'a business with three shops'}, function() local b = 0; for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if not f.illegal then b = max(b, f.level or 1) end end; return b, 3 end },
  { {'Золотые руки', 'Golden hands'}, {'10 трудных дел на три звезды', '10 hard tasks with three stars'}, function() return V.Hands and V.Hands.three or 0, 10 end },
  { {'Тысяча дорог', 'A thousand roads'}, {'5000 км в рейсах и выездах', '5000 km on runs and calls'}, function() return V.Runs and V.Runs.km or 0, 5000 end },
}
Story.GOALS = GOALS
function Story.goalTitle() local g = GOALS[Story.goal]; return g and T(g[1]) or nil end
function Story.goalProgress(i) local g = GOALS[i or Story.goal]; if not g then return 0, 1 end; return g[3](V.person) end

local function checkGoal(p, led)
  if Story.goal == 0 or Story.goalDone then return end
  local a, b = Story.goalProgress()
  if a >= b then
    Story.goalDone = true
    calm(p, 25)
    local msg = L('Цель жизни достигнута: ', 'Life goal reached: ') .. Story.goalTitle() .. '!'
    V.log(L('Цель','Goal'), msg)
    if led then led.stopReason = msg end
  end
end

function Story.epitaphLine()
  local out = {}
  if Story.goal > 0 then out[#out + 1] = L('Цель «', 'Goal "') .. Story.goalTitle() .. (Story.goalDone and L('» достигнута', '" reached') or L('» осталась мечтой', '" remained a dream')) end
  for _, g in ipairs(V.Goal and V.Goal.gifts() or {}) do out[#out + 1] = L('цель «', 'goal "') .. T(g.t) .. L('» достигнута', '" reached') end
  if Story.s and Story.s.ended then out[#out + 1] = L('история «', 'story "') .. T(Story.def().t) .. L('» дожита до конца', '" lived to the end') end
  return #out > 0 and (table.concat(out, ', ') .. '.') or nil
end

-- ============================================================================
-- WORLD EVENTS: something happens around the hero every three to six weeks
-- ============================================================================
local function jobHere(cid) local j = V.Jobs and V.Jobs.current; return j and j.cid == cid and j or nil end
local function townTrust(cid, n) for _, c in ipairs(Know.contacts) do if c.cid == cid then c.trust = clamp((c.trust or 20) + n, 0, 100) end end end
local OK_ = { {'Понятно', 'I see'} }
KINDS = {
  epidemic = { weeks = 5, care = -2, econ = -4, ill = 25, t = {'Эпидемия', 'Epidemic'},
    x = {'В городе {c} болеют целыми домами. Больница переполнена, на дверях лавок висят замки. Говорят, это на месяц.', 'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
    e = {'Риск заболеть намного выше. Помогают сытость, сон под крышей и чистый город.', 'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},
    o = { { {'Беречься: запастись лекарством ($6)', 'Take care: buy medicine ($6)'}, function(p) if not pay(p, 6) then return false end; p.meds = (p.meds or 0) + 1 end },
          { {'Помогать в больнице (25 сил)', 'Help at the hospital (25 energy)'}, function(p, ev) if p.energy < 30 then V.err = L('Не хватает сил.', 'Not enough energy.'); return false end; p.energy = p.energy - 25; Hero.gainCraft(p, 12, 6); townTrust(ev.cid, 8); fame(ev.cid, 10); if V.rollHero(100) <= 30 then p.illness = max(p.illness or 0, 1) end end },
          { {'Жить как жили', 'Carry on as usual'} } } },
  harvest = { weeks = 8, land = true, food = 1, t = {'Неурожай', 'Crop failure'},
    x = {'В стране неурожай. Хлеб дорожает с каждым базарным днём, в деревнях режут скот.', 'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
    e = {'Еда на $1 в день дороже, провизия в лавках в полтора раза дороже.', 'Food costs $1 more a day, shop rations cost half as much again.'},
    o = { { {'Запастись: 3 пайка за $6', 'Stock up: 3 rations for $6'}, function(p) if not pay(p, 6) then return false end; p.rations = (p.rations or 0) + 3 end }, { {'Перетерпеть', 'Bear with it'} } } },
  strike = { weeks = 2, econ = -8, job = true, t = {'Забастовка', 'Strike'},
    x = {'Рабочие города {c} вышли на площадь. Требуют прибавки. Ваши сослуживцы стоят у ворот и смотрят, куда пойдёте вы.', 'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
    e = {'Выбор запомнят и соседи, и хозяин.', 'Both neighbours and the boss will remember your choice.'},
    o = { { {'Бастовать вместе (неделя без денег)', 'Join the strike (a week unpaid)'}, function(p, ev)
              local j = jobHere(ev.cid); townTrust(ev.cid, 10)
              if j then j.shiftsDone = 0; if V.rollHero(100) <= 60 and (j.raises or 0) < 3 then j.basePay = (j.basePay or j.weeklyPay) + 3; j.raises = (j.raises or 0) + 1; j.weeklyPay = V.Jobs.effectivePay(p, j.basePay, j.craftId); V.err = L('Хозяин уступил: +$3 в неделю.', 'The boss gave in: +$3 a week.') else V.err = L('Хозяин не уступил.', 'The boss did not give in.') end end
            end },
          { {'Работать за двоих (+$8)', 'Work for two (+$8)'}, function(p, ev) p.cash = p.cash + 8; p.energy = max(0, p.energy - 15); townTrust(ev.cid, -12) end },
          { {'Сказаться больным', 'Call in sick'}, function(p) p.stress = clamp((p.stress or 0) + 6, 0, 100) end } } },
  building = { weeks = 10, econ = 14, t = {'Большая стройка', 'Big construction'},
    x = {'В городе {c} начали строить: тянут рельсы, везут кирпич, вербовщик записывает всех подряд.', 'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},
    e = {'Вакансий больше, платят лучше.', 'More jobs and better pay.'},
    o = { { {'Поработать день на стройке (+$9, 25 сил)', 'Work there for a day (+$9, 25 energy)'}, function(p) if p.energy < 30 then V.err = L('Не хватает сил.', 'Not enough energy.'); return false end; p.energy = p.energy - 25; p.cash = p.cash + 9; Hero.gainCraft(p, 4, 3) end }, { {'Учту', 'Good to know'} } } },
  fair = { weeks = 1, econ = 4, biz = 1.3, price = 0.85, t = {'Ярмарка', 'The fair'},
    x = {'В город {c} приехала ярмарка. Карусель, медовый запах, торговцы кричат наперебой.', 'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
    e = {'Неделю товары дешевле, а своё дело продаёт больше.', 'For a week goods are cheaper and your business sells more.'},
    o = { { {'Погулять от души ($4)', 'Enjoy yourself ($4)'}, function(p, ev) if not pay(p, 4) then return false end; calm(p, 18); townTrust(ev.cid, 3) end },
          { {'Встать за чужой прилавок (+$7, 18 сил)', 'Mind a stall (+$7, 18 energy)'}, function(p) if p.energy < 22 then V.err = L('Не хватает сил.', 'Not enough energy.'); return false end; p.energy = p.energy - 18; p.cash = p.cash + 7; Hero.gainCraft(p, 9, 3) end },
          { {'Пройти мимо', 'Walk past'} } } },
  flood = { weeks = 6, clean = -3, econ = -6, t = {'Паводок', 'Flood'},
    x = {'Вода поднялась за ночь. В нижних кварталах города {c} плавают лавки и заборы.', 'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},
    e = {'Вода грязная, болеть будут чаще.', 'The water is dirty, so illness will spread.'},
    o = { { {'Носить мешки с песком (22 силы)', 'Carry sandbags (22 energy)'}, function(p, ev) if p.energy < 26 then V.err = L('Не хватает сил.', 'Not enough energy.'); return false end; p.energy = p.energy - 22; townTrust(ev.cid, 8); fame(ev.cid, 12); ev.left = max(1, ev.left - 3) end }, { {'Спасать свои вещи', 'Save your own things'} } } },
  crisis = { weeks = 20, land = true, econ = -14, t = {'Кризис', 'Economic crisis'},
    x = {'Банки закрыли двери на день, потом на неделю. Газеты пишут бодро, но у бирж труда стоят очереди.', 'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
    e = {'По всей стране меньше вакансий и ниже жалованье, примерно на пять месяцев.', 'Fewer jobs and lower pay across the country for about five months.'}, o = { OK_ } },
  boom = { weeks = 16, land = true, econ = 10, t = {'Хорошие времена', 'Good times'},
    x = {'Заводы получили заказы на год вперёд. Даже ворчуны признают: стало легче.', 'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
    e = {'По стране больше работы и выше жалованье.', 'More work and better pay across the country.'}, o = { OK_ } },
  war = { weeks = 44, land = true, econ = -8, food = 1, t = {'Война', 'War'},
    x = {'Утром из репродукторов на площади города {c} вместо музыки заговорил ровный голос. Границу перешли на рассвете. Очереди за солью выстроились раньше, чем он договорил.', 'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
    e = {'Еда дороже, работы меньше. Мужчин и женщин призывают. Кто победит, станет ясно через много месяцев.', 'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},
    o = { { {'Ждать повестки', 'Wait for the papers'}, function(p) if Hero.age(p) <= 50 and not (V.Politics and V.Politics.mayorCid > 0) then V.Scene.push('draft', {}) end end },
          { {'Уйти добровольцем', 'Volunteer'}, function(p) if Hero.age(p) > 50 then V.err = L('Вам сказали: «Спасибо, отец. Без вас».', 'They said: "Thank you, but no."') else V.Scene.push('draft', {}) end end },
          { {'Собирать посылки на фронт ($5)', 'Send parcels to the front ($5)'}, function(p, ev) if not pay(p, 5) then return false end; townTrust(ev.cid, 6); fame(ev.cid, 6) end } } },
}
Events.KINDS = KINDS

local function affects(ev, cid)
  if ev.cid == cid then return true end
  local t = W.Cities()[cid or 0]
  return ev.co ~= nil and t ~= nil and t.country == ev.co
end
local function sumHere(cid, key, base)
  local x = base or 0
  for _, ev in ipairs(Events.list) do
    local k = KINDS[ev.k]
    if k and k[key] and affects(ev, cid) then x = x + k[key] end
  end
  return x
end
function Events.illnessRisk(cid) return cid and sumHere(cid, 'ill') or 0 end
function Events.foodExtra() local cid = W.S(V.hero); return cid and min(2, sumHere(cid, 'food')) or 0 end
function Events.priceMult(t, itemId)
  local m = 1
  for _, ev in ipairs(Events.list) do
    if affects(ev, t.id or 0) then
      local k = KINDS[ev.k]
      if k.price then m = m * k.price end
      if k.food and itemId == 1 then m = m * 1.5 end
    end
  end
  return m
end
function Events.bizMult(f)
  local m = 1
  for _, ev in ipairs(Events.list) do if KINDS[ev.k].biz and affects(ev, f.cid) then m = m * KINDS[ev.k].biz end end
  return m
end
function Events.here(cid)
  local out = {}
  for _, ev in ipairs(Events.list) do if affects(ev, cid) then out[#out + 1] = ev end end
  return out
end
function Events.title(ev) return T(KINDS[ev.k].t) end
function Events.effect(ev) return T(KINDS[ev.k].e) end

-- Called at the end of every census: scars, gifts and current events shape the town
local function cityMod(t, d)
  local cid, econ = t.id or 0, 0
  local a = { care = 0, clean = 0, safe = 0 }
  for _, m in ipairs(Story.mods) do
    if m.cid == cid then
      local k = (m.total or 0) == 0 and 1 or max(0, m.left) / m.total
      for x in pairs(a) do a[x] = a[x] + (m[x] or 0) * k end
      econ = econ + (m.econ or 0) * k
    end
  end
  for _, ev in ipairs(Events.list) do
    if affects(ev, cid) then
      local k = KINDS[ev.k]
      for x in pairs(a) do a[x] = a[x] + (k[x] or 0) end
      econ = econ + (k.econ or 0)
    end
  end
  for x, v in pairs(a) do if v ~= 0 then d[x] = clamp(round((d[x] or 5) + v), 1, 10) end end
  t.econMod = econ ~= 0 and round(econ) or nil
end

function Events.spawn(kind, cid)
  local k = KINDS[kind]
  local t = W.Cities()[cid]
  local ev = { k = kind, cid = not k.land and cid or nil, co = k.land and t.country or nil, left = k.weeks }
  Events.list[#Events.list + 1] = ev
  if kind == 'war' and V.Past then V.Past.warStart(ev) end
  local near = not (V.jailed and V.jailed()) and (W.S(V.hero) == cid or (k.land and W.C(V.hero) == t.country))
  local where = k.land and W.title(W.Countries()[t.country]) or W.title(t)
  V.log(L('Событие','Event'), T(k.t) .. ' · ' .. where .. '.')
  Events.news = T(k.t) .. ': ' .. where
  if near then Events.pending = ev; ev.seen = cid end
  Civic.refresh()
  return ev
end

local function rollEvent()
  local cid = W.S(V.hero)
  local cities = W.Cities()
  if not cid or cities[cid].ghost or V.rollHero(100) <= 30 then
    for _ = 1, 12 do local x = V.rollHero(#cities); if not cities[x].ghost then cid = x; break end end
  end
  if not cid then return end
  local t = cities[cid]
  local pool = { 'epidemic', 'building', 'fair', 'fair', 'harvest' }
  if jobHere(cid) and t.class >= 2 then pool[#pool + 1] = 'strike' end
  local wet = false
  for d = 1, 6 do local nb = W.near(t.cells[1], d); if nb and W.W(nb) ~= nil then wet = true end end
  if wet then pool[#pool + 1] = 'flood' end
  if V.Past and V.Scene.dice(9) == 1 and not V.Past.recentWar(t.country, 12) then pool = { 'war' } end
  if #pool > 1 and V.rollHero(4) == 1 then pool[#pool + 1] = 'crisis'; pool[#pool + 1] = 'boom' end
  for _ = 1, 4 do
    local kind = pool[V.rollHero(#pool)]
    local busy = kind == Events.last
    for _, ev in ipairs(Events.list) do if affects(ev, cid) and (ev.k == kind or (KINDS[kind].land and KINDS[ev.k].land)) then busy = true end end
    if not busy then Events.last = kind; Events.spawn(kind, cid); return end
  end
end

local function weekEnd(p, led)
  local changed = false
  for i = #Events.list, 1, -1 do
    local ev = Events.list[i]
    ev.left = ev.left - 1
    if ev.left <= 0 then
      table.remove(Events.list, i); changed = true
      if ev.k == 'war' and V.Past then V.Past.warEnd(ev) end
      if affects(ev, W.S(V.hero)) then V.log(L('Событие','Event'), T(KINDS[ev.k].t) .. L(': всё позади.', ': it is over.')) end
    end
  end
  for i = #Story.mods, 1, -1 do
    local m = Story.mods[i]
    if (m.total or 0) > 0 then
      m.left = m.left - 1
      if m.left % 8 == 0 then changed = true end
      if m.left <= 0 then table.remove(Story.mods, i); changed = true end
    end
  end
  if changed then Civic.refresh() end
  if p.alive and (V.elapsed or 0) >= Events.next and not Events.pending and not V.noEvents then
    Events.next = (V.elapsed or 0) + 18 + V.rollHero(24)
    rollEvent()
    if Events.pending and led then led.stopReason = T(KINDS[Events.pending.k].t) .. '.' end
  end
  checkGoal(p, led)
end

-- ============================================================================
-- NEW LIFE
-- ============================================================================
function Story.pickTown(live)
  local o = ORIGINS[V.originPick or 1]
  if not o then return nil end
  if o.native and not o.pick then return live[V.rollHero(#live)], true end
  if o.foreign then
    local home = V.person and V.person.home
    for _ = 1, 20 do
      local c = live[V.rollHero(#live)]
      if not home or W.Cities()[c].country ~= (W.Cities()[home] or {}).country then return c, false end
    end
  end
  return o.pick and o.pick(live) or nil, o.native
end

function Story.begin(p, cid)
  local o = ORIGINS[V.originPick or 1] or ORIGINS[1]
  Story.origin = V.originPick or 1
  if o.foreign and p.home == cid then
    for id, t in ipairs(W.Cities()) do if not t.ghost and t.country ~= W.Cities()[cid].country then p.home = id; break end end
  end
  -- the years before the game must agree with the chosen beginning: the past is told first, then the beginning has the last word
  if V.Past then V.Past.compose(p, cid, o.id) end
  if o.go then o.go(p, cid) end
  if V.Past and V.Past.noDad(o.id) then p.noDad = true end
  Items.syncHousing()
  if #Story.mods > 0 then Civic.refresh() end
  -- those who have just moved, left prison or the front still have to look for work
  local age = Hero.age(p)
  local settled = ({ plain = 1, lame = 1, face = 1, deaf = 1, lungs = 1, debt = 1 })[o.id] and p.startCid == p.home
  if settled then V.Jobs.begin(p, cid, (age < 20 and 45 or age < 25 and 70 or age < 62 and 90 or 45) - (o.id ~= 'plain' and 25 or 0)) end
  if not V.noStory then Story.start(o.story, cid) end
end

-- ============================================================================
-- SCREENS
-- ============================================================================
local function drawOrigin()
  V.header(L('Судьба', 'Fate'))
  V.text(16, 66, L('С чего начнётся эта жизнь? Выберите строку.', 'How does this life begin? Tap a line.'), 448, 18)
  local a, b = V.pager(662, #ORIGINS, 7)
  for k = a, b do
    local o = ORIGINS[k]
    local y = 96 + (k - a) * 80
    local on = (V.originPick or 1) == k
    V.card(8, y, 464, 74, function() V.originPick = k end)
    if on then V.box(11, y + 3, 458, 68); V.box(12, y + 4, 456, 66) end
    V.bold(20, y + 10, (on and '● ' or '') .. T(o.t), 440, 21)
    V.text(20, y + 42, T(o.d), 440, 17)
  end
  V.btn(8, 722, 148, 66, L('Назад','Back'), V.back)
  V.btn(164, 722, 308, 66, L('Начать жизнь','Start this life'), function() App.mods.ui_shell.startLife() end)
end

local function drawStory()
  local s, c = Story.s, Story.chapter()
  if not s or not s.pend or not c then Story.pending = false; V.screen = W.S(V.hero) and 'place' or 'map'; return end
  V.header(T(Story.def().t), L('глава ','chapter ') .. s.ch .. L(' из ',' of ') .. #Story.def())
  local y = 92
  if s.ch == 1 and V.Past then -- the reason comes before the request
    local _, why = V.Past.ruinText(s.home or s.cid)
    if why then y = V.wrap(why, y, 444, 28) + 14 end
  end
  y = V.wrap(fill(c.x), y, 444, 30) + 24
  for k, o in ipairs(c.o) do
    V.btn(8, y, 464, 68, T(o[1]), function()
      if Story.choose(k) then V.screen = W.S(V.hero) and 'place' or 'map' end
    end)
    y = y + 78
  end
  if not (s.ch == 1 and #c.o == 1) and c.done then
    V.btn(8, y + 10, 464, 54, L('Отложить историю','Put the story aside'), function() s.off = true; Story.pending = false; V.screen = W.S(V.hero) and 'place' or 'map' end)
  elseif s.ch == 1 then
    V.btn(8, y + 10, 464, 54, L('Жить без сюжета','Live without a story'), function() s.off = true; Story.pending = false; s.pend = false; V.screen = W.S(V.hero) and 'place' or 'map' end)
  end
end

local function drawFate()
  local p = V.person
  local s, c = Story.s, Story.chapter()
  V.header(L('История и цель', 'Story and goal'), Story.originTitle())
  local y = 76
  if s and c then
    V.bold(16, y, T(Story.def().t), 448, 22)
    y = V.wrap(fill(c.x), y + 32, 444, 23, 7) + 6
    if not s.pend then
      V.line(14, y, 466, y)
      y = V.wrap(L('Сейчас: ', 'Now: ') .. Story.aimText(), y + 8, 444, 26) + 8
    end
    if s.off then
      V.btn(8, y, 464, 56, L('Вернуться к истории','Return to the story'), function() s.off = false; if s.pend then Story.pending = true; V.screen = 'story' end end)
      y = y + 64
    elseif not s.ended then
      local away = s.cid and not at(s.cid) and c.aim and T(c.aim):find('{c}', 1, true)
      if away then
        V.btn(8, y, 228, 56, L('Показать на карте','Show on the map'), function() V.sel = W.cityHex(s.cid); V.center = V.sel; V.layerKey = nil; V.screen = 'map' end)
      end
      V.btn(away and 244 or 8, y, away and 228 or 464, 56, L('Отложить историю','Put it aside'), function() s.off = true end)
      y = y + 64
    end
  end
  for _, tr in ipairs(Story.traitLines(p)) do
    if y < 520 then
      V.bold(16, y + 4, tr[1], 448, 19)
      y = V.wrap(tr[2], y + 30, 444, 22) + 6
    end
  end
  if Story.goal > 0 then
    local a, b = Story.goalProgress()
    V.bold(16, y + 8, L('Цель жизни: ', 'Life goal: ') .. Story.goalTitle() .. (Story.goalDone and L(' · достигнута', ' · reached') or ''), 448, 20)
    V.box(16, y + 40, 330, 18)
    V.ink(18, y + 42, fl(326 * clamp(a / b, 0, 1)), 14)
    V.text(354, y + 38, V.num(fl(a)) .. ' / ' .. V.num(b), 110, 18)
    y = y + 68
  end
  V.btn(8, min(620, y + 6), 464, 56, L('Цели жизни: ', 'Life goals: ') .. (V.Goal and V.Goal.chosen() or 0) .. L(' из 3', ' of 3'), V.go('aims'))
  V.bottom(V.go('deals'))
end

local function drawGoals()
  V.header(L('Цель жизни', 'Life goal'), L('Её вспомнят на последней странице', 'It is remembered at the end'))
  for i, g in ipairs(GOALS) do
    local y = 70 + (i - 1) * 61
    local a, b = Story.goalProgress(i)
    V.card(8, y, 464, 57, function() Story.goal, Story.goalDone = i, false; V.dirty = true; V.screen = 'fate' end)
    if Story.goal == i then V.box(11, y + 3, 458, 51) end
    V.bold(20, y + 7, T(g[1]), 320, 20)
    V.text(20, y + 32, T(g[2]), 320, 17)
    V.text(346, y + 18, V.num(fl(a)) .. ' / ' .. V.num(b), 118, 18, true)
  end
  V.bottom(V.go('fate'))
end

local function drawWorldEvent()
  local ev = Events.pending
  if not ev then V.screen = W.S(V.hero) and 'place' or 'map'; return end
  local k = KINDS[ev.k]
  local cid = ev.cid or ev.seen or W.S(V.hero) or 1
  local t = W.Cities()[cid]
  V.header(T(k.t), ev.co and W.title(W.Countries()[ev.co]) or W.title(t))
  local y = V.wrap((T(k.x):gsub('{c}', W.title(t))), 92, 444, 30) + 14
  V.line(14, y, 466, y)
  y = V.wrap(T(k.e), y + 12, 444, 26) + 20
  for i, o in ipairs(k.o) do
    V.btn(8, y, 464, 68, T(o[1]), function()
      local done = App.tx(function()
        if o[2] and o[2](V.person, { cid = cid, left = ev.left }) == false then return false end
        Events.pending = nil
        if V.Habit then V.Habit.world(ev.k, i) end
        return true
      end)
      if done then
        local r = V.Week and V.Week.lastReport
        V.screen = r and not r.seen and 'week_report' or (W.S(V.hero) and 'place' or 'map')
      end
    end)
    y = y + 78
  end
end

local function reset()
  Story.s, Story.pending, Story.goal, Story.goalDone, Story.mods, Story.origin = nil, false, 0, false, {}, 1
  Events.list, Events.pending, Events.next, Events.news, Events.last = {}, nil, 25, nil, nil
end

App.reg('story', {
  pickTown = Story.pickTown,
  begin = Story.begin,
  city_mod = cityMod,
  day_step = function(p)
    if p and p.traits and p.traits.shell then p.stress = clamp((p.stress or 0) + 2, 0, 100) end
    Story.check()
  end,
  week_end = weekEnd,
  reset = reset,
  extra = function()
    return { o = Story.origin, s = Story.s, g = Story.goal, gd = Story.goalDone, m = Story.mods, e = Events.list, n = Events.next, w = Events.news, l = Events.last, p = Events.pending and Events.pending.k, ps = Events.pending and Events.pending.seen }
  end,
  setExtra = function(x)
    reset()
    Story.origin, Story.s, Story.goal, Story.goalDone = x.o or 1, x.s, x.g or 0, x.gd or false
    Story.mods, Events.list, Events.next, Events.news, Events.last = x.m or {}, x.e or {}, x.n or (V.elapsed or 0) + 25, x.w, x.l
    if not ORIGINS[Story.origin] then Story.origin = 1 end
    if Story.s and not STORIES[Story.s.id] then Story.s = nil end
    for i = #Events.list, 1, -1 do if not KINDS[Events.list[i].k] then table.remove(Events.list, i) end end
    for _, ev in ipairs(Events.list) do if ev.k == x.p then Events.pending = ev; ev.seen = x.ps end end
    Story.pending = (Story.s and Story.s.pend and not Story.s.off) or false
  end,
  deal_cards = function(cards)
    local s = Story.s
    if s and not s.ended and not s.off then
      cards[#cards + 1] = { T(Story.def().t) .. ': ' .. Story.aimText(), function() V.screen = s.pend and 'story' or 'fate' end }
    end
    -- the single goal of old saves is shown while it lasts; new lives choose three in V.Goal
    if Story.goal > 0 and not Story.goalDone then
      local a, b = Story.goalProgress()
      cards[#cards + 1] = { L('Цель: ','Goal: ') .. Story.goalTitle() .. ' · ' .. V.num(fl(a)) .. ' / ' .. V.num(b), V.go('fate') }
    end
    for _, ev in ipairs(Events.here(W.S(V.hero) or 0)) do
      cards[#cards + 1] = { T(KINDS[ev.k].t) .. L(': ещё ',': ') .. ev.left .. L(' нед.',' wk left'), function() V.err = T(KINDS[ev.k].e) end }
    end
  end,
  screens = { origin = drawOrigin, story = drawStory, fate = drawFate, goals = drawGoals, world_event = drawWorldEvent },
})
