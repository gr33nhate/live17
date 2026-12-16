-- 20_past.lua: wars, epidemics and crises of this world by country, the hero's years before the game, and the line of fate
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L, roll = V.L, V.roll
local W, Civic, Know, Hero, Items, Scene, Story = V.World, V.Civic, V.Know, V.Hero, V.Items, V.Scene, V.Story
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end

-- own = wars the hero lived through in the game, before = { year, text } of the backstory, life = { day, year, text, big }
local Past = { own = {}, before = {}, life = {}, seen = {}, ruin = nil }
V.Past = Past
local cache, ckey
local function now() return V.elapsed or 0 end
local function land(n) local c = W.Countries()[n]; return c and W.title(c) or '?' end
local function he(p, m, f) return p.sex == 2 and f or m end

-- ---------------------------------------------------------------- the world before the game
local WHY = { {'за спорную границу','over a disputed border'}, {'за рудники','over the mines'}, {'за пролив и пошлины','over a strait and its duties'}, {'из-за выстрела на параде','after a shot at a parade'}, {'за хлебные земли','over the grain lands'} }
local FLU = { {'Серая лихорадка','Grey fever'}, {'Портовый грипп','Port influenza'}, {'Красная сыпь','Red rash'}, {'Зимний мор','Winter plague'} }
function Past.world()
  local key = V.seed .. ':' .. V.base .. ':' .. V.nations .. ':' .. (V.totalHex or 0)
  if cache and ckey == key then return cache end
  local out, C = {}, W.Countries()
  local n = #C
  for k = 1, 4 do
    local y = V.base - 84 + (k - 1) * 20 + roll(k, 901, 13)
    if roll(k, 902, 100) <= (k == 4 and 85 or 72) and n > 0 then
      local a, b = roll(k, 903, n), nil
      for j = 0, n - 1 do local x = (a + j + roll(k, 904, n)) % n + 1; if x ~= a and (not b or C[a].adj and C[a].adj[x]) then b = x; if C[a].adj and C[a].adj[x] then break end end end
      local e = min(V.base - 1, y + 1 + roll(k, 905, 5))
      if y < V.base - 1 then out[#out + 1] = { k = 'war', y = y, e = e, a = a, b = b, w = b and (roll(k, 906, 2) == 1 and a or b) or a, why = roll(k, 907, #WHY) } end
    end
  end
  for k = 1, 3 do
    if roll(k, 911, 100) <= 80 then local y = V.base - 76 + (k - 1) * 25 + roll(k, 912, 18); if y < V.base then out[#out + 1] = { k = 'flu', y = y, e = min(V.base - 1, y + roll(k, 913, 2) - 1), nm = roll(k, 914, #FLU) } end end
    if roll(k, 915, 100) <= 70 then local y = V.base - 70 + (k - 1) * 24 + roll(k, 916, 16); if y < V.base then out[#out + 1] = { k = 'slump', y = y, e = min(V.base - 1, y + 1 + roll(k, 917, 3)) } end end
  end
  for c = 1, n do
    for k = 1, 2 do if roll(c * 10 + k, 921, 100) <= 45 then local y = V.base - 66 + (k - 1) * 32 + roll(c * 10 + k, 922, 26); if y < V.base then out[#out + 1] = { k = 'hunger', y = y, e = y, a = c } end end end
  end
  table.sort(out, function(x, y) if x.y == y.y then return x.k < y.k end; return x.y < y.y end)
  cache, ckey = out, key
  return out
end
local function span(e) return e.y == e.e and tostring(e.y) or e.y .. '-' .. e.e end
function Past.eventText(e)
  if e.k == 'war' then
    if not e.b then return L('Гражданская война, ', 'Civil war, ') .. land(e.a) end
    return L('Война: ', 'War: ') .. land(e.a) .. L(' против ', ' against ') .. land(e.b) .. ', ' .. T(WHY[e.why or 1]) .. L('. Победа: ', '. Winner: ') .. land(e.w)
  elseif e.k == 'flu' then return T(FLU[e.nm]) .. L(', эпидемия во всех странах', ', an epidemic in every country')
  elseif e.k == 'slump' then return L('Мировой кризис, заводы стоят', 'World crisis, the factories stand idle')
  end
  return L('Неурожай и голод, ', 'Crop failure and hunger, ') .. land(e.a)
end
local function at(e, c) return e.k == 'war' and (e.a == c or e.b == c) or e.k == 'hunger' and e.a == c or e.k == 'flu' or e.k == 'slump' end
-- What a country went through lately: used by the town pages
function Past.recentWar(c, years)
  local best
  for _, list in ipairs({ Past.world(), Past.own }) do for _, e in ipairs(list) do if e.k == 'war' and at(e, c) and V.year - e.e <= years then best = e end end end
  return best
end

-- ---------------------------------------------------------------- why the town lies in ruins
local CAUSE = {
  war = {'Фронт прошёл через город дважды. Целых крыш почти не осталось, половина жителей не вернулась.','The front crossed the town twice. Hardly a roof is whole, and half of the people never came back.'},
  quake = {'Землетрясение длилось сорок секунд. Устояли ратуша, несколько стен и те, кто был в поле.','The earthquake lasted forty seconds. The town hall stood, some walls, and those who were out in the fields.'},
  fire = {'Пожар шёл от склада к складу трое суток, пока не упёрся в реку. Сгорело две трети домов.','The fire went from warehouse to warehouse for three days. Two thirds of the houses burned.'},
  flood = {'Плотину прорвало ночью. Вода ушла за неделю и унесла нижние улицы вместе с мостами.','The dam broke at night. The water left in a week and took the lower streets and bridges with it.'},
}
local CNAME = { war = {'война','war'}, quake = {'землетрясение','earthquake'}, fire = {'большой пожар','the great fire'}, flood = {'прорыв плотины','a dam burst'} }
function Past.makeRuin(cid)
  local t = W.Cities()[cid]
  local war = Past.recentWar(t.country, 9)
  local k = war and 'war' or ({ 'quake', 'fire', 'flood' })[roll(cid, 931, 3)]
  -- the hero lived through it: the reason stands in the biography
  Past.ruin = { cid = cid, k = k, y = war and war.e or V.base - 1, n = t.pop }
  local at = #Past.before + 1; while at > 1 and Past.before[at - 1][1] > Past.ruin.y do at = at - 1 end
  table.insert(Past.before, at, { Past.ruin.y, W.title(t) .. ': ' .. T(CAUSE[k]) })
  t.basePop = t.basePop or t.pop
  t.live = max(60, fl(t.pop * 0.42)); t.children, t.seniors = nil, nil
end
function Past.ruinText(cid)
  local r = Past.ruin
  if not r or r.cid ~= cid or Past.ruinLevel(cid) <= 0 then return nil end
  return T(CNAME[r.k]) .. ', ' .. r.y, T(CAUSE[r.k]) .. L(' До беды здесь жили ', ' Before that ') .. V.num(r.n) .. L(' чел.', ' people lived here.')
end
-- 0..100: how much of the town still lies in ruins
function Past.ruinLevel(cid)
  for _, m in ipairs(Story.mods) do if m.cid == cid and m.ruin and m.left > 0 then return fl(100 * m.left / m.total) end end
  return 0
end
local function ruinMod(t, d)
  local lvl = Past.ruinLevel(t.id or 0)
  if lvl <= 0 or t.ghost then return end
  for k, g in pairs(t.services) do
    local keep = k == 1 and lvl < 85 or k == 10 or k == 4 and lvl < 70 or k == 3 and lvl < 55 or k == 16 or lvl < 25
    Civic.setOpen(t, k, keep and max(1, g.open - fl(g.open * lvl / 130)) or 0)
  end
end

-- ---------------------------------------------------------------- the years before the game
-- full = the plain origin: the past may take parents, schooling and health. Other origins keep their own facts.
-- craft, what was done, least schooling, since when, 1 = only men in the old days
local TRADE = {
  { 1, {'кожевником','as a tanner'}, 1 }, { 2, {'в швейной мастерской','in a tailor\'s shop'}, 1 }, { 3, {'слесарем в мастерской','as a fitter in a workshop'}, 1 }, { 4, {'столяром','as a joiner'}, 1 },
  { 5, {'у гончара','at a potter\'s'}, 1 }, { 5, {'стекольщиком','as a glazier'}, 1 }, { 6, {'механиком при машинах','as a mechanic'}, 1, 1905 }, { 7, {'у ювелира','at a jeweller\'s'}, 1 }, { 7, {'у часовщика','at a watchmaker\'s'}, 1 },
  { 8, {'в поле и на скотном дворе','in the fields and the cattle yard'}, 1 }, { 9, {'за прилавком','behind a counter'}, 1 }, { 9, {'разносчиком с лотком','as a pedlar'}, 1 }, { 10, {'дворником и фонарщиком','as a yard keeper and lamplighter'}, 1 },
  { 11, {'счетоводом в конторе','as a bookkeeper'}, 2 }, { 12, {'санитаром в больнице','as a hospital orderly'}, 1 }, { 12, {'фельдшером','as a paramedic'}, 3 }, { 13, {'учителем в деревне','as a village teacher'}, 2 }, { 14, {'писарем у нотариуса','as a notary\'s clerk'}, 2 },
  { 15, {'в городской газете','at a town paper'}, 2 }, { 16, {'в управе, бумаги и печати','in the town council, papers and stamps'}, 2 }, { 17, {'монтёром на линии','as a lineman'}, 1, 1910, 1 }, { 18, {'водопроводчиком','as a plumber'}, 1, 1900, 1 },
  { 19, {'шофёром','as a driver'}, 1, 1925, 1 }, { 20, {'на кухне столовой','in a canteen kitchen'}, 1 }, { 20, {'в пекарне, смена с трёх ночи','in a bakery, from three in the morning'}, 1 }, { 21, {'на стройке','on a building site'}, 1 }, { 23, {'у фотографа','at a photographer\'s'}, 1, 1895 },
  { 25, {'тапёром и на свадьбах','as a pianist at weddings'}, 1 }, { 26, {'на рыбацкой лодке','on a fishing boat'}, 1, 1800, 1 }, { 22, {'на вычислительном центре','at a computing centre'}, 3, 1965 },
}
-- What each beginning fixes before the past is told: fam = 1 poor .. 3 rich, edu = least schooling, who = parents,
-- jobs = the only trades of that life, stop = years without work before the game, unfit = not taken by the army,
-- noDad = the father is dead, orphan = an orphanage from the age of seven, last = { years ago, text }; {a} = the female ending
local BACK = {
  village = { fam = 1, only = 1, who = {'крестьян','farmers'}, jobs = { { 8, {'в поле и на скотном дворе','in the fields and the cattle yard'} }, { 4, {'плотником по соседям','as a carpenter for the neighbours'} } } },
  lame = { fam = 3, unfit = 1, child = { 9, {'Упал{a} с лошади. Нога срослась, но по-своему.','Fell off a horse. The leg healed in its own way.'} } },
  face = { fam = 3, last = { 2, {'Пожар в доме. Вынесли последн{им}, лицо спасти не успели.','A fire in the house. Carried out last, too late for the face.'} } },
  lungs = { fam = 2, unfit = 1, jobs = { { 3, {'на заводе, у печей','at the mill, by the furnaces'} }, { 6, {'при машинах в цеху','with the machines in the workshop'} } }, last = { 1, {'Кашель от заводского дыма. Врач написал «сменить воздух» и подчеркнул дважды.','A cough from the mill smoke. The doctor wrote "change of air" and underlined it twice.'} } },
  deaf = { unfit = 1, jobs = { { 7, {'у часовщика','at a watchmaker\'s'} } }, child = { 6, {'После горячки пропал слух. Мир стал тише, пальцы стали умнее.','A fever took the hearing. The world grew quiet and the fingers grew clever.'} } },
  debt = { fam = 1, noDad = 1, last = { 0, {'Умер отец. Остались фамилия, дырявая шляпа и $180 долга.','Father died. He left a name, a hat with a hole and a $180 debt.'} } },
  prison = { stop = 3, last = { 2, {'Суд. Два года за решёткой, считал{a} кирпичи: их там 4112.','The trial. Two years behind bars counting bricks: there are 4112.'} } },
  heir = { last = { 0, {'Письмо от нотариуса: двоюродная тётка оставила дом. О тётке раньше не слышал{a}.','A letter from a notary: a distant aunt has left a house. Never heard of the aunt before.'} } },
  refugee = { last = { 0, {'Граница ночью, один узел на двоих с соседом. Сосед повернул назад.','The border at night, one bundle shared with a neighbour. The neighbour turned back.'} } },
  orphan = { fam = 1, orphan = 1 },
  soldier = { stop = 3, last = { 0, {'Списали из части. Шинель оставили, сапоги забрали.','Discharged. They let you keep the coat and took the boots.'} } },
  sailor = { fam = 2, jobs = { { 26, {'матросом на «Чайке»','as a deckhand on the Seagull'} }, { 6, {'в машинном отделении «Чайки»','in the engine room of the Seagull'} } }, last = { 0, {'«Чайку» списали на берег. Вместе с командой.','The Seagull was laid up. So was the crew.'} } },
  outcast = { fam = 3, edu = 3, who = {'фабриканта','a factory owner'}, jobs = { { 16, {'почётным секретарём благотворительного общества','as honorary secretary of a charity'} }, { 11, {'в конторе отца: подписи, визиты, обеды','in father\'s office: signatures, visits, dinners'} } }, last = { 0, {'Ссора с отцом при гостях. Завещание переписали до десерта.','A quarrel with father before guests. The will was changed by dessert.'} } },
  artist = { fam = 1, jobs = { { 5, {'Писал{a} вывески и декорации','Painted signs and stage sets'}, 0, 1 }, { 5, {'Расписывал{a} чашки по две копейки','Painted cups at a penny a piece'}, 0, 1 } }, last = { 1, {'Кредитор забрал лучшую картину за долг в $12.','A creditor took the best picture for a $12 debt.'} } },
  exile = { fam = 2, edu = 3, jobs = { { 13, {'учителем словесности','as a teacher of literature'} }, { 15, {'в газете, колонка о нравах','at a newspaper, a column on manners'} } }, last = { 0, {'Одна статья, один суд, один чемодан. Выслали за границу.','One article, one hearing, one suitcase. Deported.'} } },
  farmer = { fam = 1, who = {'крестьян','farmers'}, jobs = { { 8, {'на своей земле вместе с дедом','on the family land with grandfather'} } }, last = { 1, {'Умер дед. Остались поле, корова и закладная в банке.','Grandfather died. He left a field, a cow and a mortgage.'} } },
}
-- Trades of people who need the money: the children of the rich do not go through them
local HARD = { [1] = 1, [2] = 1, [3] = 1, [4] = 1, [5] = 1, [6] = 1, [8] = 1, [10] = 1, [17] = 1, [18] = 1, [19] = 1, [20] = 1, [21] = 1, [26] = 1 }
function Past.noDad(id) return BACK[id] and BACK[id].noDad ~= nil end
function Past.compose(p, cid, id)
  local full, soldier, B = id == 'plain', id == 'soldier', BACK[id] or {}
  if B.fam then p.familyTier = B.fam end
  if B.only then p.edu = B.only elseif B.edu or p.familyTier == 3 then p.edu = max(B.edu or 2, p.edu or 1) end
  Past.before, p.vet, p.noDad = {}, nil, nil
  local out = Past.before
  local home = W.Cities()[p.home]
  local C = home.country
  local by = p.birthY
  local seed = by * 13 + (p.day or 1) * 31 + (p.m or 7) * 7 + p.stats[1] * 3 + p.stats[4] + (V.hr or 1) % 997
  local k = 0
  local function r(n) k = k + 1; return roll(seed + k * 17, 940 + k % 37, n) end
  local function say(y, ru, en) out[#out + 1] = { y, L(ru, en) } end
  local w = he(p, '', 'а')
  local function g(m, f) return he(p, m, f) end
  local fam = p.familyTier or 2
  local who = fam == 1 and ({ {'батрака','a farm hand'}, {'грузчика и прачки','a docker and a laundress'}, {'шахтёра','a miner'} })[r(3)] or fam == 2 and ({ {'слесаря','a fitter'}, {'учительницы','a schoolteacher'}, {'почтальона','a postman'}, {'машиниста','an engine driver'} })[r(4)] or ({ {'врача','a doctor'}, {'владельца магазина','a shop owner'}, {'инженера','an engineer'} })[r(3)]
  who = B.who or who
  say(by, 'Родил' .. g('ся', 'ась') .. ' в г. ' .. W.title(home) .. ', в семье ' .. T(who) .. '.', 'Born in ' .. W.title(home) .. ', the child of ' .. tostring(who[2]) .. '.')
  local orphan, front, f0, f1 = B.orphan ~= nil, false, nil, nil -- f0..f1 = the years at the front
  local slumps = 0
  local function own(v) local s = T(v); if V.ru then s = s:gsub('{a}', w):gsub('{им}', g('им', 'ей')) end; return s end
  if B.child then out[#out + 1] = { by + B.child[1], own(B.child[2]) } end
  if orphan then say(by + 7, 'Родителей не стало. С сестрой развели по разным приютам.', 'The parents were gone. The sister was sent to another orphanage.') end
  local list = {}
  for _, e in ipairs(Past.world()) do if at(e, C) and e.e >= by and e.y < V.year then list[#list + 1] = e end end
  local function lost(e) return e.k == 'war' and e.b ~= nil and e.w ~= C end
  local schoolDone = false
  local function school(y)
    if schoolDone then return end
    schoolDone = true
    if (p.edu or 1) >= 2 then say(min(y, by + 16), 'Окончил' .. w .. ' школу.', 'Finished school.') else say(min(y, by + 12), 'Школу приш' .. 'лось бросить: надо было работать.', 'Had to leave school and work.') end
  end
  local function toFront(e, age)
    front = true
    local s, f = max(e.y, by + 18), e.e
    f0, f1 = s, f
    local branch = r(5)
    if p.sex == 2 and branch <= 2 then branch = 3 end
    local job = ({ {'в пехоте','in the infantry'}, {'разведчиком','as a scout'}, {'санитаром','as a medic'}, {'при машинах и моторах','with lorries and engines'}, {'связистом','in the signals'} })[branch]
    if p.sex == 2 and branch == 3 then job = {'медсестрой','as a nurse'} end
    if (p.edu or 1) >= 3 and not B.edu and s <= by + 22 and r(100) <= 70 then
      p.edu = 2
      say(s, 'Учил' .. g('ся', 'ась') .. ' в колледже, но война не дала закончить: фронт, ' .. T(job) .. '.', 'Was at college, but the war cut it short: the front, ' .. tostring(job[2]) .. '.')
    else say(s, 'Война: ' .. land(e.a) .. (e.b and ' и ' .. land(e.b) or '') .. '. Уш' .. g('ёл', 'ла') .. ' на фронт, ' .. T(job) .. '.', 'War: ' .. land(e.a) .. (e.b and ' and ' .. land(e.b) or '') .. '. Went to the front, ' .. tostring(job[2]) .. '.') end
    local yrs = max(1, f - s + 1)
    Hero.gainCraft(p, 24, min(46, 16 + yrs * 6 + (branch == 2 and 8 or 0)))
    if branch == 3 then Hero.gainCraft(p, 12, 14) elseif branch == 4 then Hero.gainCraft(p, 6, 12); Hero.gainCraft(p, 19, 12) elseif branch == 5 then Hero.gainCraft(p, 17, 14) end
    p.stats[2] = min(10, p.stats[2] + 1)
    local fate = soldier and 60 or r(100)
    if fate <= 28 then
      say(min(f, s + 1), 'Ранение. Четыре месяца в госпитале, потом снова строй.', 'Wounded. Four months in hospital, then back to the ranks.'); if full then p.health = 84 end
    elseif fate <= 38 and full then
      say(min(f, s + 1), 'Контузия под обстрелом. С тех пор плохо спит' .. g('ся', 'ся') .. '.', 'Shell shock under fire. Sleep has been poor since.'); p.traits.shell = true; p.stress = 26
    elseif fate <= 44 and full then
      say(min(f, s + 1), 'Осколок в колене. Комиссовали, хромота осталась.', 'A splinter in the knee. Discharged with a limp.'); p.traits.lame = true
    end
    local won = not lost(e)
    local medal = r(100) <= 24 + (branch == 2 and 14 or 0)
    p.vet = { y = f, w = won and 1 or 0, m = medal and 1 or 0 }
    if won then say(f, 'Победа. Вернул' .. g('ся', 'ась') .. (medal and ' с медалью: в городе здороваются первыми.' or ' домой: ветеранов здесь уважают.'), 'Victory. Came home' .. (medal and ' with a medal: people greet you first.' or ': veterans are respected here.'))
    else say(f, 'Война проиграна. Вернул' .. g('ся', 'ась') .. ' тихо: о фронте здесь не спрашивают. Но стрелять и молчать науч' .. g('ился', 'илась') .. '.', 'The war was lost. Came back quietly: nobody asks about the front. But the skills stayed.') end
  end
  for _, e in ipairs(list) do
    local age = e.y - by
    local ageE = e.e - by
    if e.k == 'war' then
      local rich = p.familyTier == 3
      if ageE < 16 then
        local q = r(100)
        if rich and (q > 40 or not full) then say(max(by + 1, e.y), 'Война. Рояль заколотили досками и год жили на даче.', 'War. The piano was boarded up and the family spent a year in the country.')
        elseif full and q <= 12 and not orphan then
          orphan = true; say(max(by, e.y), 'В войну погибли родители. Дальше детский дом.', 'Both parents were killed in the war. Then came the orphanage.')
        elseif full and q <= 40 then say(max(by, e.y), 'Отец ушёл на войну и не вернулся. Мать работала в две смены.', 'Father went to war and never returned. Mother worked two shifts.'); p.noDad = true; p.familyTier = max(1, p.familyTier - 1)
        elseif q <= 70 then say(max(by + 1, e.y), 'Война. Эвакуация, чужой двор, хлеб по карточкам.', 'War. Evacuation, a strange yard, bread on coupons.'); p.stats[2] = min(10, p.stats[2] + 1)
        else say(max(by + 1, e.y), 'Война прошла стороной, но игрушки были из гильз.', 'The war passed at a distance, but the toys were shell cases.') end
      elseif not front and ageE >= 18 and age <= 42 and p.age > e.e - by - 1 then
        school(e.y)
        local q = soldier and (e.e >= V.year - 3 and 1 or 75) or r(100) -- a soldier's war is a recent one
        if B.unfit then say(max(e.y, by + 18), 'Война. Комиссия посмотрела, вздохнула и на фронт не взяла.', 'War. The medical board looked, sighed and did not send you to the front.')
        elseif q <= (p.sex == 2 and 38 or 62) then toFront(e, age)
        elseif rich and q <= 88 then say(max(e.y, by + 16), 'Войну прове' .. g('л', 'ла') .. ' в отделе снабжения: бумаги, печати и чужие сапоги.', 'Spent the war in the supply office: papers, stamps and other people\'s boots.'); Hero.gainCraft(p, 11, 14)
        elseif rich then say(max(e.y, by + 18), 'На фронт не попал' .. w .. ': семейный врач нашёл плоскостопие сразу трёх степеней.', 'Was spared the front: the family doctor found flat feet of three degrees at once.')
        elseif q <= 88 and B.jobs then say(max(e.y, by + 16), 'Война. Работы прибавилось, людей убавилось.', 'War. More work and fewer people to do it.')
        elseif q <= 88 then say(max(e.y, by + 16), 'Войну проработал' .. w .. ' на заводе: двенадцать часов у станка.', 'Spent the war in a factory: twelve hours a day at the machine.'); Hero.gainCraft(p, 3, 16); p.stress = 18
        else say(max(e.y, by + 18), 'От призыва скрыл' .. g('ся', 'ась') .. ' у лесорубов. Об этом не рассказывает.', 'Hid from the draft with lumberjacks. Does not talk about it.'); Hero.gainCraft(p, 4, 14) end
      elseif not front and age > 17 then say(e.y, 'Война. Дежурства на крышах, письма и очереди.', 'War. Night watches on the roofs, letters and queues.')
      elseif not front and rich then say(max(e.y, by + 14), 'Война. Уроки перенесли в подвал, диктанты писали под сирену.', 'War. Lessons moved to the cellar, dictation went on under the siren.')
      elseif not front then say(max(e.y, by + 14), 'Военный завод, норма взрослого и паёк подростка.', 'A war plant: an adult quota and a teenager\'s ration.'); Hero.gainCraft(p, 3, 8) end
    elseif e.k == 'flu' then
      local q = r(100)
      if age <= 15 and full and q <= 26 and not orphan then orphan = true; say(max(by + 1, e.y), T(FLU[e.nm]) .. ' унесла родителей. Детский дом, койка у окна.', T(FLU[e.nm]) .. ' took both parents. An orphanage, a bed by the window.')
      elseif q <= 50 and full and q > 42 then say(max(by + 1, e.y), T(FLU[e.nm]) .. ': болел' .. w .. ' тяжело, лёгкие остались слабыми.', T(FLU[e.nm]) .. ': a hard illness that left weak lungs.'); p.traits.lungs = true
      elseif q <= 75 and age > 17 then say(max(by + 1, e.y), T(FLU[e.nm]) .. '. Повязки, пустые улицы, работа через день.', T(FLU[e.nm]) .. '. Masks, empty streets, work every other day.')
      elseif q <= 75 then say(max(by + 1, e.y), T(FLU[e.nm]) .. '. Полгода без школы и гостей.', T(FLU[e.nm]) .. '. Half a year without school or visitors.')
      elseif age >= 16 then say(e.y, T(FLU[e.nm]) .. ': помогал' .. w .. ' в больнице, носил' .. w .. ' вёдра и письма.', T(FLU[e.nm]) .. ': helped in the hospital, carrying buckets and letters.'); Hero.gainCraft(p, 12, 10) end
    elseif e.k == 'slump' then
      if age <= 16 and full and r(100) <= 55 then say(max(by + 1, e.y), 'Кризис: отец потерял место, мебель продали.', 'The crisis: father lost his job and the furniture was sold.'); p.familyTier = max(1, p.familyTier - 1)
      elseif age > 16 and slumps >= 1 then slumps = slumps + 1; if slumps == 2 then say(e.y, 'Опять кризис. Сбережения сгорели за месяц, руки остались.', 'Another crisis. The savings were gone in a month, the hands remained.') end
      elseif age > 16 and p.familyTier == 3 then slumps = 1; say(e.y, 'Кризис. Отец продал ' .. (e.y < 1920 and 'второй экипаж' or 'вторую машину') .. ' и неделю ни с кем не разговаривал.', 'The crisis. Father sold the second ' .. (e.y < 1920 and 'carriage' or 'car') .. ' and spoke to nobody for a week.')
      elseif age > 16 then slumps = 1; say(e.y, 'Кризис. Брал' .. g('ся', 'ась') .. ' за любую работу: разгрузка, газеты, двор.', 'The crisis. Took any work: unloading, newspapers, yards.'); Hero.gainCraft(p, 10, 8) end
    elseif e.k == 'hunger' and r(100) <= 70 then
      if p.familyTier == 3 then say(max(by + 1, e.y), 'Неурожай. К обеду подавали серый хлеб и делали вид, что так модно.', 'The crops failed. Grey bread was served at dinner, as if it were the fashion.')
      elseif p.familyTier == 2 then say(max(by + 1, e.y), 'Голодный год. Хлеб резали ниткой, чтобы не было крошек.', 'A hungry year. Bread was cut with a thread to save the crumbs.')
      else say(max(by + 1, e.y), 'Голодный год. Варили лебеду и берегли соль.', 'A hungry year. Goosefoot soup, and salt was precious.') end
      if age <= 14 and p.familyTier < 3 then p.stats[1] = max(2, p.stats[1] - 1); p.stats[2] = min(10, p.stats[2] + 1) end
    end
  end
  if by + 16 < V.year then school(by + 16) end
  if soldier and not front then
    f0, f1 = V.year - 2, V.year - 1
    say(V.year - 2, 'Пограничная война. В газетах о ней три строки, вам хватило на всю жизнь.', 'A border war. Three lines in the papers, enough for a lifetime.'); Hero.gainCraft(p, 24, 24)
  elseif p.age >= 20 and not front and not B.unfit and not orphan and p.sex ~= 2 and r(100) <= 45 then say(by + 19, 'Отслужил срочную: караулы, картошка, стрельбы.', 'Served his term: guard duty, potatoes, target practice.'); Hero.gainCraft(p, 24, 10) end
  local learned = by + ((p.edu or 1) >= 4 and 22 or 19)
  if f0 and f0 <= learned and f1 >= by + 17 then learned = min(V.year - 1, max(learned, f1 + 2)) end -- the war comes first, the diploma after it
  if (p.edu or 1) >= 4 then say(learned, 'Диплом университета.', 'A university degree.') elseif p.edu == 3 then say(learned, 'Окончил' .. w .. ' колледж.', 'Finished college.') end
  if orphan then
    p.noKin, p.familyTier = true, 1
    p.edu = min(p.edu or 1, 2)
    p.stats[2] = min(10, p.stats[2] + 1)
    if r(100) <= 45 then say(by + 15, 'Уличная компания: научили открывать чужие замки и держать язык за зубами.', 'A street gang taught how to open locks and keep quiet.'); Hero.gainCraft(p, 24, 6); Hero.gainCraft(p, 3, 6) end
    p.cash = 12 + r(14)
    if p.housing == 'relatives' then p.housing, p.homeCid = 'none', 0 end
  elseif full and p.familyTier == 1 and p.cash > 24 then p.cash = 14 + r(10) end
  -- the trades of the years before: the older, the more of them. The workshop may be long gone, the hands remember
  local y = p.edu >= 3 and learned + 1 or by + 16
  local shops, last = {}, V.year - (B.stop or 0)
  for _, q in ipairs(B.jobs or {}) do shops[#shops + 1] = q end
  if not B.jobs then for _, q in ipairs(TRADE) do if not (p.familyTier == 3 and HARD[q[1]]) and (p.edu or 1) >= q[3] and (q[4] or 0) <= V.year - 4 and not (q[5] == 1 and p.sex == 2 and by < 1935) then shops[#shops + 1] = q end end end
  if p.edu >= 3 and not B.jobs then for k2 = #shops, 1, -1 do if shops[k2][3] < 2 and r(3) ~= 1 then table.remove(shops, k2) end end end
  local from = y
  while y < last - 1 and #shops > 0 and #out < 15 do
    if f0 and y >= f0 and y <= f1 then y = f1 + 1; if y >= last - 1 then break end end
    local pick = B.jobs and 1 or r(#shops); for _ = 1, 6 do if not B.jobs and (shops[pick][4] or 0) > y then pick = pick % #shops + 1 end end
    local q = table.remove(shops, pick); if not B.jobs and (q[4] or 0) > y then break end
    local n = min(last - y, (y == from and 1 or 2) + r(p.edu >= 3 and 11 or 8))
    if B.jobs and #shops == 0 then n = last - y end -- a life in one trade has no gaps
    local called = f0 and y < f0 and y + n > f0
    if called then n = f0 - y; if B.jobs and #shops == 0 then shops[1] = q end end
    local lvl = clamp(round(n * 4 + r(7) - max(0, V.year - y - n) * 0.5), 4, 62)
    Hero.gainCraft(p, q[1], lvl)
    local left = not B.jobs and not called and y + n < V.year - 1
    local why = left and ({ {'Заведение закрыли.','The place was closed.'}, {'Хозяин разорился.','The owner went bankrupt.'}, {'Надоело, уш' .. g('ёл', 'ла') .. '.','Grew tired of it and left.'}, {'Сократили.','Was laid off.'}, HARD[q[1]] and {'Инструмент хранит до сих пор.','The tools are still kept at home.'} or {'Вспоминает редко и без обиды.','Remembers it seldom and without a grudge.'} })[r(5)] or nil
    local yrs = n == 1 and L('год', 'a year') or V.years(n)
    if B.jobs and q[4] then out[#out + 1] = { y, own(q[2]) .. ', ' .. yrs .. '.' }
    else say(y, 'Работал' .. w .. ' ' .. own(q[2]) .. ', ' .. yrs .. '.' .. (why and ' ' .. T(why) or ''), 'Worked ' .. tostring(q[2][2]) .. ', ' .. yrs .. '.' .. (why and ' ' .. tostring(why[2]) or '')) end
    p.lastCraft = not left and q[1] or p.lastCraft
    y = y + n + (r(3) == 1 and 1 or 0)
  end
  p.weeksExp = max(p.weeksExp or 0, min(10, max(0, p.age - 18)))
  if B.last then out[#out + 1] = { max(by + 17, V.year - B.last[1]), own(B.last[2]) } end
  if p.startCid ~= p.home and id ~= 'refugee' and id ~= 'exile' then say(V.year, 'Переезд в г. ' .. W.title(W.Cities()[cid]) .. '.', 'Moved to ' .. W.title(W.Cities()[cid]) .. '.') end
  local at0 = {}; for i, e in ipairs(out) do at0[e] = i end -- within a year things stand in the order they happened
  table.sort(out, function(a, b) if a[1] == b[1] then return at0[a] < at0[b] end; return a[1] < b[1] end)
  for i = 2, #out do if out[i][1] == by and out[i][2]:find(L('Родил', 'Born'), 1, true) then table.insert(out, 1, table.remove(out, i)) end end
  Past.add(L('Начало самостоятельной жизни: ', 'Independent life begins: ') .. W.title(W.Cities()[cid]) .. '.', true)
end

-- Standing of a veteran: the winners' medals open doors, the losers' war is better not mentioned
function Past.hero(p) local v = p and p.vet; return v and v.w == 1 and (v.m == 1 and 14 or 8) or 0 end
function Past.vetText(p)
  local v = p and p.vet
  if not v then return nil end
  return v.w == 1 and (v.m == 1 and L('Герой войны, медаль','War hero, a medal') or L('Ветеран, победитель','Veteran of the winning side')) or L('Ветеран проигранной войны','Veteran of a lost war')
end

-- ---------------------------------------------------------------- the line of fate: only what really changed the life
function Past.add(text, big)
  Past.life[#Past.life + 1] = { now(), V.year, text, big and 1 or nil }
  if #Past.life > 60 then for i = 2, #Past.life do if not Past.life[i][4] then table.remove(Past.life, i); return end end; table.remove(Past.life, 2) end
  V.dirty = true
end
function Past.standing(short)
  local p = V.person
  local E, P, B, J = V.EduLaw, V.Politics, V.Biz, V.Jobs
  if E and (E.prisonDays or 0) > 0 then return L('Заключённый','Prisoner') end
  if P and P.mayorCid > 0 then return L('Мэр г. ','Mayor of ') .. W.title(W.Cities()[P.mayorCid]) end
  local big, n, dark
  for _, f in ipairs(B and B.firms or {}) do if f.illegal then dark = true else n = (n or 0) + 1; if not big or f.fmt * 10 + (f.level or 1) > big.fmt * 10 + (big.level or 1) then big = f end end end
  if big then
    local what = big.fmt == 9 and L('Хозяин универмага','Department store owner') or big.fmt >= 5 and ((big.level or 1) >= 3 and L('Заводчик','Plant owner') or L('Владелец фабрики','Factory owner')) or big.fmt >= 3 and L('Хозяин мастерской','Workshop owner') or L('Предприниматель','Business owner')
    return what .. (n > 1 and L(', дел: ', ', firms: ') .. n or '')
  end
  if dark then return L('Теневой делец','Shadow dealer') end
  if J and J.current then return J.current.posTitle or p.jobTitle or '' end
  if p.traits and p.traits.record and Past.freed then return L('Бывший заключённый','Former prisoner') end
  return Past.vetText(p) or Story.originTitle()
end

-- Compares life with yesterday and writes down the turns
local function snapshot()
  local p = V.person
  local firms, lvl = 0, 0
  for _, f in ipairs(V.Biz and V.Biz.firms or {}) do if not f.illegal then firms = firms + 1; lvl = max(lvl, not V.Biz.retail(f) and (f.level or 1) or 0) end end
  local Fam = V.Family
  local master = 0
  for c, v in pairs(p.crafts or {}) do if v >= 75 then master = c end end
  return { m = V.Politics and V.Politics.mayorCid or 0, f = firms, l = lvl, h = #Items.allProps(), e = p.edu or 1, j = (V.EduLaw and (V.EduLaw.prisonDays or 0) > 0) and 1 or 0,
    s = Fam and Fam.p and Fam.p.st or 0, k = Fam and #Fam.kids or 0, n = Fam and #Fam.kin or 0, r = p.cash >= 2000 and 1 or 0, w = master, v = V.Jobs and V.Jobs.current and V.Jobs.current.tier >= 3 and 1 or 0, u = V.Under and V.Under.rank or 0 }
end
local function watch(p)
  local s, o = snapshot(), Past.seen
  local F = V.Family
  if o.m then
    if s.m ~= o.m then
      if s.m > 0 then Past.add(L('Избран' .. he(p, '', 'а') .. ' мэром г. ', 'Elected mayor of ') .. W.title(W.Cities()[s.m]) .. '.', true); Scene.push('fate_mayor', { c = s.m })
      else Past.add(L('Больше не мэр г. ', 'No longer mayor of ') .. W.title(W.Cities()[o.m]) .. '.', true) end
    end
    if s.f > o.f and not o.f1 then s.f1 = 1; Past.add(L('Своё дело: стал', 'A business of my own: became') .. (V.ru and he(p, '', 'а') or '') .. L(' предпринимателем.', ' an entrepreneur.'), true); Scene.push('fate_firm', { c = W.S(V.hero) })
    elseif s.f > o.f then Past.add(L('Ещё одно дело, всего: ', 'One more business, total: ') .. s.f .. '.') end
    if s.f == 0 and o.f > 0 then Past.add(L('Последнее дело закрыто.', 'The last business is closed.'), true) end
    if s.l >= 3 and (o.l or 0) < 3 and not o.l3 then s.l3 = 1; Past.add(L('Завод вырос до трёх цехов.', 'The plant grew to three workshops.'), true); Scene.push('fate_plant', { c = W.S(V.hero) }) end
    if s.h > o.h then Past.add(s.h == 1 and L('Куплено своё жильё.', 'Bought a home.') or L('Недвижимости стало больше: ', 'More property: ') .. s.h .. '.', s.h == 1) end
    if s.e > o.e then Past.add(s.e == 4 and L('Получен диплом университета.', 'A university degree.') or s.e == 3 and L('Окончен колледж.', 'Finished college.') or L('Получен школьный аттестат.', 'A school certificate.'), true) end
    if s.j > o.j then Past.add(L('Приговор и тюрьма: ', 'Sentenced to prison: ') .. (V.Prison.kind == 'death' and L('смертная казнь', 'death') or V.Code.span(V.EduLaw.prisonDays)) .. '.', true)
    elseif s.j < o.j then Past.freed = now(); Past.add(L('Снова на свободе.', 'Free again.'), true); if not V.Prison or V.Prison.terms <= 1 or V.Prison.terms % 4 == 0 then Scene.push('fate_free', { c = W.S(V.hero) }) end end
    if s.s > o.s and F.p then Past.add(s.s == 3 and L('Свадьба: ', 'Wedding: ') .. F.p.n .. '.' or s.s == 2 and L('Живёте вместе: ', 'Living together: ') .. F.p.n .. '.' or L('Роман: ', 'In love: ') .. F.p.n .. '.', s.s == 3) elseif s.s < o.s then Past.add(L('Вы снова один человек в доме.', 'On your own again.'), true) end
    if s.k > o.k then Past.add(L('Родился ребёнок: ', 'A child was born: ') .. F.kids[s.k].n .. '.', true) end
    if s.n < o.n then Past.add(L('Не стало близкого человека.', 'Someone close has died.'), true) end
    if s.r > o.r and not o.r1 then s.r1 = 1; Past.add(L('Первые $2000 на руках.', 'The first $2000 in hand.'), true); Scene.push('fate_rich', { c = W.S(V.hero) }) end
    if s.w > 0 and o.w == 0 then Past.add(L('Мастер своего дела: ', 'Master of the trade: ') .. Hero.craftName(s.w) .. '.', true) end
    if s.v > o.v and not o.v1 then s.v1 = 1; Past.add(L('Высокая должность: ', 'A senior post: ') .. (V.Jobs.current.posTitle or '') .. '.', true) end
    if s.u > o.u then Past.add(L('Повышение в тени: ', 'Promoted in the shadows: ') .. V.Under.rankTitle() .. '.', true) end
  end
  for _, k in ipairs({ 'f1', 'l3', 'r1', 'v1' }) do s[k] = s[k] or o[k] end
  Past.seen = s
end

Scene.add({
  fate_mayor = { t = {'Ключи от города', 'The keys to the town'}, x = {'Вам вручили ключ размером с локоть. Он ничего не открывает. Зато у кабинета уже очередь, а на столе папка «Срочно», под ней ещё одна, тоже «Срочно». С чего начнёте?', 'You were handed a key as long as your forearm. It opens nothing. But there is already a queue at the office and a folder marked "Urgent" lying on another one, also "Urgent". How do you begin?'},
    o = { { {'Обойти город пешком', 'Walk round the town'}, { mood = 8, energy = -12, fame = 8 }, {'К вечеру вы знали каждую яму по имени.', 'By evening you knew every pothole by name.'} }, { {'Вызвать всех начальников', 'Call in all the chiefs'}, { craft = {16, 5}, stress = 5 }, {'Все заверили, что у них порядок. Одинаковыми словами.', 'Everyone assured you all was well. In the same words.'} }, { {'Открыть шампанское', 'Open champagne'}, { mood = 16, stress = -10, cash = -5 }, {'Пробка попала в портрет предыдущего мэра.', 'The cork hit the portrait of the former mayor.'} } } },
  fate_firm = { t = {'Своя вывеска', 'A sign of your own'}, x = {'Маляр закончил вывеску. На ней ваша фамилия, без ошибок, и от этого немного страшно: теперь всё, что случится за этой дверью, ваше.', 'The painter has finished the sign. Your surname, no mistakes, and that is slightly scary: whatever happens behind this door is now yours.'},
    o = { { {'Первый день работать самому', 'Work the first day yourself'}, { craft = {9, 5}, energy = -14, mood = 8 }, {'Первый покупатель попросил сдачу с такой купюры, что пришлось бежать к соседям.', 'The first customer paid with such a note that you had to run to the neighbours for change.'} }, { {'Позвать весь квартал', 'Invite the whole block'}, { cash = -6, fame = 8, mood = 10 }, {'Съели всё, купили мало. Но теперь вас знают.', 'They ate everything and bought little. But now they know you.'} }, { {'Оставить первую монету себе', 'Keep the first coin'}, { mood = 12, stress = -6 }, {'Она лежит под стеклом. Иногда вы с ней советуетесь.', 'It lies under glass. Sometimes you ask its advice.'} } } },
  fate_plant = { t = {'Третья труба', 'The third chimney'}, x = {'Теперь город просыпается по вашему гудку. Рабочие снимают шапки, дамы закрывают форточки. Делегация просит: сделайте что-нибудь и для нас.', 'The town now wakes to your whistle. Workers tip their caps and ladies shut their windows. A delegation asks: do something for us too.'},
    o = { { {'Построить столовую · $40', 'Build a canteen · $40'}, { cash = -40, fame = 14, mood = 8 }, {'Суп оказался лучше, чем в ресторане напротив. Ресторан обиделся.', 'The soup was better than in the restaurant opposite. The restaurant took offence.'} }, { {'Поднять всем жалованье разово · $25', 'A one-off bonus · $25'}, { cash = -25, fame = 8, stress = -5 }, {'Неделю никто не опаздывал.', 'For a week nobody was late.'} }, { {'Вежливо отказать', 'Politely refuse'}, { stress = 6, fame = 1 }, {'Делегация ушла. На заборе появилась карикатура, довольно похожая.', 'The delegation left. A caricature appeared on the fence, quite a good likeness.'} } } },
  fate_free = { t = {'За воротами', 'Outside the gate'}, x = {'Ворота закрылись за спиной. В кармане справка, на улице обычный день: кто-то ругается с дворником, пахнет хлебом. Никто не смотрит. Куда теперь?', 'The gate shut behind you. There is a certificate in your pocket and it is an ordinary day: someone argues with a sweeper, there is a smell of bread. Nobody looks. Where now?'},
    o = { { {'Начать честно', 'Go straight'}, { mood = 10, stress = -12 }, {'Первый отказ был через час. Второй через два. Третий дал чаю.', 'The first refusal came in an hour, the second in two. The third gave you tea.'} }, { {'Найти знакомых из камеры', 'Look up cellmates'}, { cash = 10, stress = 6, craft = {24, 3} }, {'Помогли деньгами. Счёт, сказали, пришлют потом.', 'They helped with money. The bill, they said, would come later.'} }, { {'Просто идти и смотреть', 'Just walk and look'}, { mood = 18, stress = -18, energy = -8 }, {'Оказалось, что деревья за это время выросли.', 'It turned out that the trees had grown meanwhile.'} } } },
  fate_rich = { t = {'Две тысячи', 'Two thousand'}, x = {'Вы пересчитали дважды. Раньше такие суммы бывали только в чужих разговорах. Деньги лежат на столе и молчат, но как-то многозначительно.', 'You counted it twice. Such sums used to exist only in other people\'s talk. The money lies on the table, silent, but meaningfully so.'},
    o = { { {'Отложить и молчать', 'Put it away and say nothing'}, { stress = -6, mood = 6 }, {'Молчать оказалось труднее, чем копить.', 'Keeping quiet proved harder than saving.'} }, { {'Костюм, ужин, такси · $45', 'A suit, dinner, a taxi · $45'}, { cash = -45, mood = 26, stress = -16 }, {'Официант принял вас за кого-то важного. Вы не спорили.', 'The waiter took you for someone important. You did not argue.'} }, { {'Помочь приюту · $60', 'Help the orphanage · $60'}, { cash = -60, fame = 18, mood = 14 }, {'Дети нарисовали вас. С короной и почему-то с хвостом.', 'The children drew you. With a crown and, for some reason, a tail.'} } } },
  draft = { t = {'Повестка', 'Call-up papers'}, x = {'Война. На столе лист с печатью: явиться завтра в восемь, иметь при себе ложку и смену белья. За окном кто-то уже поёт.', 'War. On the table lies a stamped sheet: report tomorrow at eight with a spoon and a change of linen. Somebody is already singing outside.'},
    o = { { {'Идти на фронт (два месяца)', 'Go to the front (two months)'}, function(p) if V.Army then return V.Army.start(p) end; return Past.serve(p, 60) end },
      { {'Откупиться · $80', 'Buy your way out · $80'}, { cash = -80, stress = 8, mood = -8 }, {'Врач нашёл у вас болезнь, названия которой не знал сам.', 'The doctor found you had a disease whose name he did not know himself.'} },
      { {'На военный завод', 'A war plant instead'}, { craft = {3, 6}, energy = -20, stress = 10, cash = 8 }, {'Двенадцать часов в день вы точите одно и то же. Куда оно летит, лучше не думать.', 'Twelve hours a day you turn the same part. Better not to think where it flies.'} } } },
})

-- Two months at the front: the calendar runs, rent and firms live on, and one may not come back
function Past.serve(p, days)
  if (V.Politics and V.Politics.mayorCid or 0) > 0 then V.err = L('Мэра не призывают.', 'A mayor is not called up.'); return false end
  local post, purse, debt = V.Jobs and V.Jobs.current, p.cash, p.rentDebt
  if post then V.Jobs.quit(); post.shiftsDone, post.owed, purse = 0, 0, p.cash end
  local ev = V.noEvents; V.noEvents = true
  local led = V.Week.newLedger(p)
  for _ = 1, days do
    p.satiety = max(p.satiety, 60); p.energy = max(p.energy, 60); p.illness = 0; p.health = max(p.health, 45)
    led.stopReason = nil; p.cash, p.rentDebt = max(p.cash, purse), debt -- the army feeds and the landlord waits
    if V.Week.passNight(led, 'dorm') == 'dead' then break end
  end
  V.noEvents = ev
  if not p.alive then return '' end
  Hero.gainCraft(p, 24, 18); p.cash = max(p.cash, purse) + 45; p.rentDebt = debt
  p.stress = clamp((p.stress or 0) + 28, 0, 100)
  local out, q = '', dice(100)
  local medal = dice(100) <= 25 + Hero.craftLevel(p, 24) / 4
  if q <= 5 then p.alive = false; p.health = 0; p.deathCause = 'violence'; V.EduLaw.checkDeathBio(); return L('Вы не вернулись.', 'You did not come back.')
  elseif q <= 30 then p.health = max(20, p.health - 30); out = L('Ранение: месяц в госпитале. ', 'Wounded: a month in hospital. ') end
  if post and W.S(V.hero) == post.cid then V.Jobs.current = post; p.job, p.jobTitle = post.roleId, post.posTitle .. ' · ' .. (post.employer or ''); out = out .. L('Место на работе сохранили. ', 'Your post was kept for you. ') end
  p.vet = { y = V.year, w = 1, m = medal and 1 or 0, live = 1 }
  Past.add(L('Фронт. ', 'The front. ') .. out, true)
  return L('Два месяца грязи, махорки и тишины, от которой звенит в ушах. ', 'Two months of mud, tobacco and a silence that rings in the ears. ') .. out .. (medal and L('На груди медаль. ', 'A medal on your chest. ') or '') .. L('Чем кончится война, решат без вас.', 'How the war ends will be decided without you.')
end
function Past.warStart(ev)
  local c = ev.co
  local n = #W.Countries()
  ev.foe = n > 1 and (c + dice(n - 1) - 1) % n + 1 or nil
  ev.y0 = V.year
end
function Past.warEnd(ev)
  local win = dice(100) <= 55 + (ev.tilt or 0)
  local e = { k = 'war', y = ev.y0 or V.year, e = V.year, a = ev.co, b = ev.foe, w = (win or not ev.foe) and ev.co or ev.foe, why = 1 + (ev.y0 or 0) % #WHY }
  Past.own[#Past.own + 1] = e
  local p = V.person
  if p and p.vet and p.vet.live then
    p.vet.live = nil; p.vet.w = win and 1 or 0
    Past.add(win and L('Война выиграна: в городе вас встречают как героя.', 'The war is won: the town greets you as a hero.') or L('Война проиграна. О ней стараются не говорить.', 'The war is lost. People avoid the subject.'), true)
    if win and W.S(V.hero) then V.Politics.addFame(W.S(V.hero), p.vet.m == 1 and 25 or 14) end
  end
  V.log(L('Мир','Peace'), Past.eventText(e) .. '.')
end

-- ---------------------------------------------------------------- screen
local function drawLife()
  local p = V.person
  V.header(L('Судьба', 'Fate'), Past.standing())
  V.tabs({ L('Моя жизнь','My life'), L('До начала','Before'), L('История мира','The world') })
  local rows = {}
  if V.filter == 1 then for i = #Past.life, 1, -1 do local e = Past.life[i]; rows[#rows + 1] = { e[2], e[3], e[4] } end
  elseif V.filter == 2 then for _, e in ipairs(Past.before) do rows[#rows + 1] = { e[1], e[2] } end
  else
    for _, l in ipairs({ Past.world(), Past.own }) do for _, e in ipairs(l) do rows[#rows + 1] = { span(e), Past.eventText(e) .. '.', at(e, W.C(V.hero)) and e.k ~= 'slump' and e.k ~= 'flu' and 1 or nil } end end
    table.sort(rows, function(a, b) return tostring(a[1]) > tostring(b[1]) end)
  end
  if #rows == 0 then V.wrap(V.filter == 2 and L('Об этом герое старые бумаги не сохранились.', 'No old papers have survived about this hero.') or L('Пока пусто.', 'Empty so far.'), 216, 444, 26) end
  local opening = now() == 0 and Story.pending
  local a, b = V.pager(opening and 640 or 716, #rows, opening and 6 or 7)
  if opening then V.btn(8, 700, 464, 64, L('Дальше: первый день','Go on: the first day'), V.go('story')) end
  for k = a, b do
    local y, e = 208 + (k - a) * 71, rows[k]
    local wide = #tostring(e[1]) > 4
    V.bold(16, y + 2, tostring(e[1]), wide and 96 or 56, wide and 17 or 20)
    V.ink(wide and 116 or 78, y + 2, e[3] and 6 or 2, 60)
    local x = wide and 130 or 94
    V.wrapAt(e[2], x, y, 470 - x, 21, 3)
  end
  V.bottom(V.go('hero'))
end

local function reset() Past.own, Past.before, Past.life, Past.seen, Past.ruin, Past.freed = {}, {}, {}, {}, nil, nil end
App.reg('past', {
  reset = reset,
  city_mod = ruinMod,
  day_step = function(p) if p.alive then watch(p) end end,
  extra = function() return { w = Past.own, b = Past.before, l = Past.life, s = Past.seen, r = Past.ruin, f = Past.freed, v = V.person and V.person.vet } end,
  setExtra = function(x)
    reset()
    Past.own, Past.before, Past.life, Past.seen, Past.ruin, Past.freed = x.w or {}, x.b or {}, x.l or {}, x.s or {}, x.r, x.f
    if V.person then V.person.vet = x.v end
    if Past.ruin and #W.Cities() > 0 then Civic.refresh() end
  end,
  screens = { life = drawLife },
})
