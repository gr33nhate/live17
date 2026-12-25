-- The town's rules: bans and permissions a mayor brings in. Each has its good and its bad side: a ban on smoking
-- makes the town healthier and its hospitals emptier, and people grumble; street lamps make the night safer and
-- cost the treasury. A rule moves the town's scales (86_civic), its shops' takings (30_town money), epidemics and
-- street theft (88_towns), the treasury, and the mayor's approval: a shock when it comes in, a mood while it is new.
-- t.rul = { [rule id] = the day it came in }. Other towns' mayors bring rules in and out now and then; some
-- countries go dry for a while in the 1920s.
local S = Sim
local L, Town, Hero, U, A = S.L, S.Town, S.Hero, S.U, S.A
local clamp, max, hash = S.clamp, math.max, S.hash
local R = {}
S.Rules = R

-- id, from year, last year (0: none), care, clean, safe, shops' takings %, mood a week while new (tenths of a per
-- cent), approval at once, the treasury's cost a week for a hundred residents in cents (less than 0: it brings in),
-- epidemics %, street theft %
local LIST = {
  { 'drink', 1900, 0, 1, 0, 1, -4, -3, -4, 0, 0, -10 },
  { 'smoke', 1920, 0, 1, 1, 0, -1, -2, -3, 0, -10, 0 },
  { 'dry', 1910, 1950, 1, 0, -2, -10, -6, -8, 0, 0, 30 },
  { 'curfew', 1900, 0, 0, 0, 2, -4, -5, -5, 0, 0, -40 },
  { 'sunday', 1900, 0, 0, 0, 0, -3, 1, 2, 0, 0, 0 },
  { 'vacc', 1900, 0, 1, 0, 0, 0, -2, -3, 200, -50, 0 },
  { 'lamps', 1900, 0, 0, 0, 1, 1, 2, 2, 300, 0, -25 },
  { 'meals', 1920, 0, 1, 0, 0, 0, 3, 3, 400, 0, 0 },
  { 'casino', 1900, 0, 0, 0, -1, 5, -1, -2, -150, 0, 20 },
  { 'vendors', 1900, 0, 0, -1, 0, 3, 1, 2, 0, 0, 5 },
  { 'dogs', 1900, 0, 0, 1, 0, 0, 0, -1, 50, -5, 0 },
  { 'quiet', 1900, 0, 0, 0, 0, -2, 1, 1, 0, 0, 0 },
}
local BY = {}
for k, e in ipairs(LIST) do BY[e[1]] = k end
-- the words: name, what it is, the good, the bad, how the paper reports it coming in
local DECK = S.data({
  drink = { {'Запрет выпивки в общественных местах','No drinking in public places'}, {'Пить можно дома и в [1950:трактир|бар]е, но не на улице, не в парке и не на вокзале.','Drink at home or in the [1950:tavern|bar], not in the street, the park or the station.'},
    {'Меньше пьяных драк и травм, на улицах спокойнее.','Fewer drunken fights and injuries; the streets are calmer.'}, {'[1950:Трактир|Бар]ы теряют выручку, а люди ворчат: «уже и пива на лавочке не выпить».','The [1950:tavern|bar]s lose takings and people grumble: "can\'t even have a beer on a bench now".'},
    {'{1}: на улицах запретили распивать. Городовые отбирают бутылки, бутылки обижаются.','{1}: drinking in the street is banned. The constables take the bottles away, and the bottles take offence.'} },
  smoke = { {'Запрет курения в общественных местах','No smoking in public places'}, {'Не курить в трамвае, в конторах, в больнице и в зале кинотеатра.','No smoking on the tram, in offices, in the hospital or in the cinema.'},
    {'Город здоровее: меньше кашля, легче больницам, чище воздух.','A healthier town: less coughing, emptier hospitals, cleaner air.'}, {'Курильщиков в городе много, и все они недовольны. Табачные лавки теряют выручку.','There are many smokers in town and all of them are cross. The tobacconists lose takings.'},
    {'{1}: курить в общественных местах запрещено. У дверей конторы теперь стоит толпа с папиросами.','{1}: smoking in public places is banned. There is now a crowd with cigarettes outside every office door.'} },
  dry = { {'Сухой закон','Prohibition'}, {'Спиртное не продают совсем: ни в лавке, ни в [1950:трактир|бар]е.','No alcohol sold at all: not in the shop, not in the [1950:tavern|bar].'},
    {'Меньше пьянства и болезней от него.','Less drunkenness and less illness from it.'}, {'[1950:Трактир|Бар]ы пустеют, выпивку везут подпольно, бутлегеры богатеют, на улицах опаснее. Очень непопулярно.','The [1950:tavern|bar]s empty, drink is smuggled, bootleggers grow rich, the streets get more dangerous. Very unpopular.'},
    {'{1}: сухой закон. В аптеках небывалый спрос на «микстуру от кашля».','{1}: prohibition. The chemists report an unheard-of demand for "cough mixture".'} },
  curfew = { {'Комендантский час','A curfew'}, {'После полуночи на улицах нельзя быть без дела.','After midnight nobody may be in the streets without a reason.'},
    {'Ночью почти не грабят, хулиганов нет.','Hardly any robberies at night, no hooligans.'}, {'Ночная торговля и развлечения встали. Людям это не нравится.','Night trade and amusements have stopped. People do not like it.'},
    {'{1}: введён комендантский час. Влюблённые прощаются ровно в полночь.','{1}: a curfew is in force. Lovers say goodnight at midnight sharp.'} },
  sunday = { {'Воскресенье без торговли','No trading on Sundays'}, {'По воскресеньям лавки закрыты.','The shops are shut on Sundays.'},
    {'Люди отдыхают с семьёй, церковь довольна.','People rest with their families; the church is pleased.'}, {'Лавки теряют день выручки.','The shops lose a day\'s takings.'},
    {'{1}: по воскресеньям лавки закрыты. Лавочники пьют чай с женами и не знают, о чём говорить.','{1}: the shops close on Sundays. The shopkeepers drink tea with their wives and do not know what to talk about.'} },
  vacc = { {'Обязательные прививки','Compulsory vaccination'}, {'Всех детей и взрослых прививают от оспы и других заразных болезней.','Children and adults are all vaccinated against smallpox and other catching diseases.'},
    {'Эпидемии приходят вдвое реже и уносят меньше людей.','Epidemics come half as often and take fewer people.'}, {'Стоит казне денег, и многие боятся уколов и спорят с врачами.','It costs the treasury, and many fear the needle and argue with the doctors.'},
    {'{1}: обязательные прививки. Очередь к фельдшеру длиннее, чем за хлебом.','{1}: compulsory vaccination. The queue for the doctor is longer than the one for bread.'} },
  lamps = { {'Уличное освещение','Street lighting'}, {'Фонари на всех улицах до утра.','Lamps in every street until morning.'},
    {'Ночью светло и безопаснее, вечером дольше торгуют. Людям нравится.','Light and safer at night, the shops stay open later. People like it.'}, {'Фонарщики и керосин стоят казне денег каждую неделю.','The lamplighters and the oil cost the treasury every week.'},
    {'{1}: на всех улицах зажгли фонари. Звёзд стало не видно, зато видно лужи.','{1}: lamps are lit in every street. You can no longer see the stars, but you can see the puddles.'} },
  meals = { {'Бесплатные обеды в школах','Free school dinners'}, {'Каждого школьника кормят горячим обедом за счёт города.','Every schoolchild gets a hot dinner at the town\'s expense.'},
    {'Дети здоровее, родители благодарны. Очень популярно.','Healthier children and grateful parents. Very popular.'}, {'Дорого: казна платит каждую неделю.','Dear: the treasury pays every week.'},
    {'{1}: в школах бесплатные обеды. Прогулы упали, добавка — нет.','{1}: free school dinners. Truancy is down; second helpings are not.'} },
  casino = { {'Разрешить игорные дома','Allow gambling houses'}, {'Карты, рулетка и тотализатор с лицензией города.','Cards, roulette and betting under a town licence.'},
    {'Казна получает сбор с игорных домов, приезжие тратят деньги в городе.','The treasury gets a levy from the gambling houses; visitors spend money in town.'}, {'Растёт преступность, кто-то проигрывает последнее. Добропорядочные горожане против.','Crime grows and some lose their last coin. The respectable townsfolk are against it.'},
    {'{1}: открылись игорные дома. Вечером на площади светло и шумно, утром — тихо и стыдно.','{1}: gambling houses have opened. In the evening the square is bright and loud, in the morning quiet and ashamed.'} },
  vendors = { {'Разрешить уличную торговлю','Allow street trade'}, {'Лотки и тележки на улицах без лавки и аренды.','Stalls and barrows in the streets, without a shop or rent.'},
    {'Больше торговли, дешевле мелочи, людям нравится.','More trade, cheaper odds and ends; people like it.'}, {'На улицах грязнее, а в толчее больше карманников.','Dirtier streets, and more pickpockets in the crush.'},
    {'{1}: разрешили уличную торговлю. Теперь пирожки догоняют вас сами.','{1}: street trade is allowed. Now the pies come after you on their own.'} },
  dogs = { {'Отлов бродячих собак','Catching stray dogs'}, {'Городская служба ловит бездомных собак.','The town service catches stray dogs.'},
    {'Чище на улицах, меньше укусов и болезней.','Cleaner streets, fewer bites and less illness.'}, {'Стоит денег, и многим жалко собак.','It costs money, and many pity the dogs.'},
    {'{1}: начали ловить бродячих собак. Собаки ответили переходом на ночной образ жизни.','{1}: stray dogs are being caught. The dogs answered by turning nocturnal.'} },
  quiet = { {'Тишина после одиннадцати','Quiet after eleven'}, {'После 23 часов в [1950:трактир|бар]ах и клубах не играет музыка.','No music in [1950:tavern|bar]s and clubs after eleven at night.'},
    {'Жильцы высыпаются и довольны.','The residents sleep and are content.'}, {'[1950:Трактир|Бар]ы и клубы теряют вечернюю выручку.','The [1950:tavern|bar]s and clubs lose their evening takings.'},
    {'{1}: после одиннадцати в городе тишина. Гармонист перешёл на шёпот.','{1}: quiet in town after eleven. The accordion player has gone over to whispering.'} },
})

-- ---------------------------------------------------------------- what the rules do
local function on(t, id) return t.rul and t.rul[id] end
local function fits(e) local y = S.year(); return y >= e[2] and (e[3] == 0 or y <= e[3]) end
function R.on(t, id) return on(t, id) ~= nil end
function R.scales(t, d)
  if not t.rul then return end
  for id in pairs(t.rul) do
    local e = LIST[BY[id]]
    if e then d.care, d.clean, d.safe = d.care + e[4], d.clean + e[5], d.safe + e[6] end
  end
end
-- per cent of the usual: 'sick' epidemics, 'crime' street theft, 'trade' the shops' takings
local COL = { trade = 7, sick = 11, crime = 12 }
function R.pct(t, what)
  local n, col = 100, COL[what]
  if what == 'trade' and t.projects then n = n + S.Civic.localBonus(t, 'econ') end
  if not t.rul then return n end
  for id in pairs(t.rul) do local e = LIST[BY[id]]; if e then n = n + e[col] end end
  return max(10, n)
end
local trade0 = S.Towns.trade
S.Towns.trade = function(t) return R.pct(t, 'trade') * (trade0 and trade0(t) or 100) // 100 end

-- the dry law reaches the tavern
local can0 = A.can
function A.can(a, i, x)
  if a.tag == 'drink' and S.st and S.st.hero and on(Hero.town(), 'dry') then return L('Сухой закон: спиртного в городе не продают.', 'Prohibition: no alcohol is sold in town.'), 'other' end
  return can0(a, i, x)
end

local function bring(t, id, quiet)
  t.rul = t.rul or {}
  t.rul[id] = S.st.day
  Town.touch(t)
  if not quiet then
    local w = DECK:get(id)
    if S.Press and S.Press.note then S.Press.note('town', w[5], t.id, Town.pair(t)) else S.news(w[5], t.id, Town.pair(t)) end
  end
end
local function drop(t, id)
  if t.rul then t.rul[id] = nil; if not next(t.rul) then t.rul = nil end end
  Town.touch(t)
end

-- every week: what the rules cost the treasury, and the mood they make while they are new
S.on('week', function()
  local st = S.st
  if not st or not st.towns then return end
  local of = st.civ and st.civ.of
  for _, t in ipairs(st.towns) do
    if t.rul then
      local cost, mood = 0, 0
      for id, day in pairs(t.rul) do
        local e = LIST[BY[id]]
        if e then
          cost = cost + e[10]
          local weeks = (st.day - day) // 7
          -- people get used to anything: the full mood for three months, half till the year is out
          mood = mood + (weeks < 12 and e[8] or weeks < 52 and e[8] // 2 or 0)
        end
      end
      local sum = Town.pop(t) * (cost < 0 and -cost or cost) // 100
      if sum > 0 then
        if cost > 0 then S.pay({ t.id, 'gov' }, { t.id, 'folk' }, math.min(sum, max(0, t.gov)), 'rules')
        else S.pay({ t.id, 'biz' }, { t.id, 'gov' }, math.min(sum, max(0, t.biz)), 'rules') end
      end
      if of and of.c == t.id and mood ~= 0 then of.acc = (of.acc or 0) + mood end
    end
  end
end)
-- every year: other mayors bring a rule in or drop one; a country may go dry
S.on('year', function()
  local st = S.st
  if not st or not st.towns then return end
  local y = S.year()
  local of = st.civ and st.civ.of
  for _, t in ipairs(st.towns) do
    if not (of and of.c == t.id) and Town.pop(t) >= 60 then
      local dry = y >= 1919 and y <= 1933 and hash(st.seed, t.nat or 1, 9001) % 3 == 0
      if dry and not on(t, 'dry') then bring(t, 'dry', not t.cap) elseif not dry and on(t, 'dry') then drop(t, 'dry') end
      local r = hash(st.seed, t.id, y, 9002) % 100
      local e = LIST[hash(st.seed, t.id, y, 9003) % #LIST + 1]
      if r < 8 and e[1] ~= 'dry' and fits(e) and not on(t, e[1]) then bring(t, e[1], true)
      elseif r >= 95 and t.rul then
        for _,rule in ipairs(LIST) do local id=rule[1]; if t.rul[id] and id ~= 'dry' then drop(t, id); break end end
      end
    end
  end
end)

-- ---------------------------------------------------------------- the screens
local function names(t)
  local out = {}
  for _, e in ipairs(LIST) do if on(t, e[1]) then out[#out + 1] = S.lower(S.T(DECK:get(e[1])[1])) end end
  return out
end
-- the hero-mayor's rules
U.screens.rules = function()
  local st, h = S.st, S.st.hero
  local of = st.civ and st.civ.of
  local t = of and st.towns[of.c]
  local b = { { 'h', L('Городские правила', 'Town rules') } }
  if not t or h.town ~= t.id then b[2] = { 't', L('Правила вводит мэр, в своём городе.', 'Rules are made by the mayor, in their own town.') }; return b end
  b[#b + 1] = { 't', L('Запреты и разрешения. У каждого правила есть своя польза и свой вред: город станет здоровее или спокойнее, но кто-то будет недоволен, а что-то стоит казне денег. К правилу привыкают: недовольство от нового правила стихает за год.',
    'Bans and permissions. Every rule does some good and some harm: the town becomes healthier or calmer, but somebody is unhappy, and some rules cost the treasury. People get used to a rule: the grumbling over a new one fades within a year.') }
  b[#b + 1] = { 's', S.F(L('Одобрение {1}% · казна {2}', 'Approval {1}% · treasury {2}'), of.appr, S.money(t.gov)) }
  for _, e in ipairs(LIST) do
    if fits(e) then
      local id, w = e[1], DECK:get(e[1])
      local day = on(t, id)
      b[#b + 1] = { 'h', S.T(w[1]) }
      b[#b + 1] = { 's', S.T(w[2]) }
      b[#b + 1] = { 's', L('Польза: ', 'Good: ') .. S.T(w[3]) }
      b[#b + 1] = { 's', L('Вред: ', 'Harm: ') .. S.T(w[4]) }
      local cost = Town.pop(t) * e[10] // 100
      if cost ~= 0 then b[#b + 1] = { 'r', cost > 0 and L('Стоит казне', 'Costs the treasury') or L('Приносит казне', 'Brings the treasury'), S.money(cost < 0 and -cost or cost) .. L(' в неделю', ' a week') } end
      local wait = day and st.day - day < 28 and L('Правило только что ввели: отменять рано.', 'The rule has only just come in: too soon to drop it.')
        or of.rday == st.day and L('Сегодня правила уже меняли.', 'The rules were changed today already.') or nil
      b[#b + 1] = { 'b', day and L('Отменить', 'Drop it') or L('Ввести', 'Bring it in'), function()
        of.rday = st.day
        if day then
          drop(t, id)
          -- dropping a liked rule angers people; dropping a disliked one pleases them a little
          of.appr = clamp(of.appr + (e[9] > 0 and -e[9] or -e[9] // 2), 0, 100)
          S.note(S.F(L('Правило отменено. Одобрение {1}%.', 'The rule is dropped. Approval {1}%.'), of.appr))
        else
          bring(t, id)
          of.appr = clamp(of.appr + e[9], 0, 100)
          S.note(S.F(L('Правило введено. Одобрение {1}%.', 'The rule is in force. Approval {1}%.'), of.appr))
        end
      end, day and L('действует', 'in force') or nil, wait }
    end
  end
  return b
end
local office0 = U.screens.office
U.screens.office = function()
  local b = office0()
  local of = S.st.civ and S.st.civ.of
  if of and S.st.hero.town == of.c then table.insert(b, 4, { 'b', L('Городские правила: запреты и разрешения', 'Town rules: bans and permissions'), U.link('rules') }) end
  return b
end
local city0 = U.screens.city
U.screens.city = function()
  local b = city0()
  local t = Hero.town()
  local n = names(t)
  if n[1] then b[#b + 1] = { 's', L('Правила города: ', 'Town rules: ') .. table.concat(n, ', ') .. '.' } end
  return b
end
