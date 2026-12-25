-- The catalogue of buildings: everything a town can do comes from what stands in it.
-- cap: residents of a home. jobs: people it employs. pop/per/max: a town of `pop` people keeps one, and one more for
-- every `per` after that, `max` at most. from: the first year it exists. tags: what a visitor can do there.
-- tiers: the kinds of posts, 1 labourer, 2 skilled, 3 specialist, 4 chief. need: the land it must stand next to.
-- pub: paid from the town's treasury.
local S = Sim
local K = { list = {}, by = {}, tag = {} }
S.K = K
local defaults = { __index = { cap = 0, jobs = 0, pop = 0, per = 0, max = 1, from = 0, tiers = '1' } }
local function kind(id, name, cat, t)
  t.id, t.name, t.cat = id, name, cat
  setmetatable(t, defaults)
  local n = #K.list + 1
  if K.by[id] then error('duplicate id '..id) end
  K.list[n], K.by[id] = t, n
  for tag in (t.tags or ''):gmatch('%S+') do
    K.tag[tag] = K.tag[tag] or {}
    table.insert(K.tag[tag], n)
  end
end
-- homes, from the roomiest land use to the densest; rent is for a week, in cents of 1900
kind('hut', {'Деревянный дом','Wooden house'}, 'home', { cap = 5, rent = 60, garden = true })
kind('house', {'Дом','House'}, 'home', { cap = 8, rent = 110 })
kind('rows', {'Дом на несколько семей','Row house'}, 'home', { cap = 30, rent = 95 })
kind('tenement', {'Многоквартирный дом','Apartment house'}, 'home', { cap = 100, rent = 80 })
kind('block', {'Панельный дом','Panel block'}, 'home', { cap = 220, rent = 130, from = 1955 })
-- production: what the town lives on
kind('farm', {'Хозяйство','Farm'}, 'prod', { jobs = 6, tags = 'food odd', season = true })
kind('fishery', {'Рыбная артель','Fishery'}, 'prod', { jobs = 5, need = 'water', tags = 'food odd' })
kind('sawmill', {'Лесопилка','Sawmill'}, 'prod', { jobs = 10, need = 'forest', tiers = '12' })
kind('mine', {'Шахта','Mine'}, 'prod', { jobs = 40, need = 'hills', tiers = '123', risk = 3, pop = 200 })
kind('workshop', {'Мастерская','Workshop'}, 'prod', { jobs = 8, tiers = '12', pop = 100 })
kind('factory', {'Фабрика','Factory'}, 'prod', { jobs = 80, tiers = '1234', risk = 1, pop = 900 })
kind('plant', {'Комбинат','Works'}, 'prod', { jobs = 200, tiers = '1234', risk = 1, pop = 3000, from = 1925 })
-- trade
kind('market', {'Рынок','Market'}, 'trade', { open = true, jobs = 5, pop = 90, per = 2500, max = 3, tags = 'food odd' })
kind('shop', {'Лавка','Shop'}, 'trade', { jobs = 3, pop = 250, per = 500, max = 8, tags = 'food goods', tiers = '12' })
kind('store', {'Универмаг','Department store'}, 'trade', { jobs = 20, pop = 1500, per = 2500, max = 2, from = 1925, tags = 'food goods', tiers = '123' })
kind('tavern', {'[1950:Трактир|Бар]','[1950:Tavern|Bar]'}, 'trade', { jobs = 4, pop = 150, per = 900, max = 6, tags = 'meal drink bed', tiers = '12' })
kind('cafe', {'Кафе','Cafe'}, 'trade', { jobs = 4, pop = 800, per = 1500, max = 4, from = 1920, tags = 'coffee', tiers = '12' })
kind('restaurant', {'Ресторан','Restaurant'}, 'trade', { jobs = 10, pop = 900, per = 1500, max = 3, tags = 'dine', tiers = '123' })
kind('inn', {'[1950:Постоялый двор|Гостиница]','[1950:Inn|Hotel]'}, 'trade', { jobs = 4, pop = 300, per = 2500, max = 3, tags = 'bed', tiers = '12' })
kind('bank', {'Банк','Bank'}, 'trade', { jobs = 8, pop = 600, per = 4000, max = 2, tags = 'bank', tiers = '234' })
kind('bath', {'Баня','Bathhouse'}, 'trade', { jobs = 3, pop = 300, per = 1500, max = 3, tags = 'wash' })
-- leisure
kind('church', {'Церковь','Church'}, 'fun', { jobs = 2, pop = 60, per = 2500, max = 3, tags = 'pray', tiers = '3' })
kind('club', {'Клуб','Club'}, 'fun', { jobs = 3, pop = 350, per = 3000, max = 2, from = 1920, tags = 'dance', tiers = '12', pub = true })
kind('cinema', {'Кинотеатр','Cinema'}, 'fun', { jobs = 5, pop = 700, per = 1500, max = 3, from = 1915, tags = 'movie', tiers = '12' })
kind('theatre', {'Театр','Theatre'}, 'fun', { jobs = 25, pop = 2500, tags = 'show', tiers = '123' })
kind('library', {'Библиотека','Library'}, 'fun', { jobs = 2, pop = 500, per = 3000, max = 2, tags = 'read', tiers = '3', pub = true })
kind('stadium', {'Стадион','Stadium'}, 'fun', { open = true, jobs = 6, pop = 2000, from = 1925, tags = 'sport', tiers = '12', pub = true })
kind('park', {'Парк','Park'}, 'fun', { open = true, jobs = 1, pop = 600, per = 2500, max = 2, tags = 'walk', pub = true })
-- school and medicine
kind('school', {'Школа','School'}, 'care', { jobs = 6, pop = 120, per = 1500, max = 4, tags = 'study1', tiers = '13', pub = true })
kind('college', {'Училище','College'}, 'care', { jobs = 12, pop = 900, per = 3000, max = 2, tags = 'study2', tiers = '134', pub = true })
kind('university', {'Университет','University'}, 'care', { jobs = 60, pop = 2500, tags = 'study3', tiers = '134', pub = true })
kind('clinic', {'Фельдшерский пункт','Medical post'}, 'care', { jobs = 3, pop = 220, per = 2000, max = 3, tags = 'heal1', tiers = '13', pub = true })
kind('hospital', {'Больница','Hospital'}, 'care', { jobs = 40, pop = 1200, per = 4000, max = 2, tags = 'heal1 heal2', tiers = '1234', pub = true })
kind('pharmacy', {'Аптека','Pharmacy'}, 'care', { jobs = 2, pop = 500, per = 2000, max = 3, tags = 'medicine', tiers = '23' })
-- the town itself
kind('townhall', {'Управа','Town hall'}, 'civic', { jobs = 6, pop = 200, tags = 'office', tiers = '234', pub = true })
kind('post', {'Почта','Post office'}, 'civic', { jobs = 3, pop = 180, per = 4000, max = 2, tags = 'mail', tiers = '12', pub = true })
kind('police', {'Участок','Police station'}, 'civic', { jobs = 8, pop = 400, per = 3000, max = 3, tiers = '234', pub = true })
kind('fire', {'Пожарная часть','Fire station'}, 'civic', { jobs = 6, pop = 500, per = 4000, max = 2, tiers = '12', pub = true })
kind('court', {'Суд','Court'}, 'civic', { jobs = 6, pop = 1500, tiers = '34', pub = true })
kind('paper', {'Редакция газеты','Newspaper'}, 'civic', { jobs = 8, pop = 1200, tags = 'ads', tiers = '234' })
kind('station', {'Вокзал','Railway station'}, 'civic', { jobs = 12, need = 'rail', pop = 1, tags = 'train odd', tiers = '12', pub = true })
kind('depot', {'Автостанция','Bus station'}, 'civic', { jobs = 6, pop = 400, from = 1928, tags = 'bus', tiers = '12', pub = true })
kind('port', {'Пристань','Landing stage'}, 'civic', { jobs = 12, need = 'water', pop = 700, tags = 'odd sea', tiers = '12' })
-- (new kinds go last: a plot keeps its kind by number)
-- an office building of the hero's: offices let to clerks and firms; the town itself never puts one up (max 0)
kind('offices', {'Контора','Office building'}, 'trade', { max = 0, from = 1870 })
assert(#K.list < 64, 'a plot keeps the kind in six bits')

-- what a week of work pays by the kind of post, in cents of 1900, and what it asks for
K.tier = {
  { name = {'рабочий','labourer'}, pay = 420, edu = 0, skill = 0, top = 40 },
  { name = {'мастер','skilled hand'}, pay = 700, edu = 1, skill = 25, top = 60 },
  { name = {'специалист','specialist'}, pay = 1100, edu = 2, skill = 0, top = 80 },
  { name = {'начальник','chief'}, pay = 1900, edu = 3, skill = 75, top = 100 },
}
K.edu = { {'без школы','no schooling'}, {'школа','school'}, {'училище','college'}, {'университет','university'} }
-- a home costs years of a labourer's pay; a works costs by its posts
-- what a building of this kind costs to put up in an ordinary town; 75_house counts it from the cells of its plan
-- (K.worth) and replaces this first guess
-- Retail premises already carry both the trade category and the food tag.
function K.retail(k) return k.cat=='trade' and k.tags and k.tags:find('food',1,true)~=nil end
function K.cost(k) return (K.worth and K.worth(k) or k.cap > 0 and 20000 + k.cap * 4000 or 4000 + k.jobs * 1500) * (k.pct or 100) // 100 end
function K.weeks(k) return 6 + (k.jobs + k.cap) // 8 end

-- The looks of a home: houses of one kind are not all alike. A plot's look never changes (Town.at picks it by the
-- plot), it has a name and a drawing of its own, and it costs and lets for more or less: {name, per cent}
local LOOKS = {
  hut = { { {'Деревянный дом','Wooden house'}, 100 }, { {'Дом с огородом','House with a garden'}, 100 }, { {'Дом с сараем','House with a shed'}, 105 },
    { {'Домик','Small house'}, 85 }, { {'Дом с верандой','House with a porch'}, 110 } },
  house = { { {'Дом','House'}, 100 }, { {'Кирпичный дом','Brick house'}, 125 }, { {'Дом с мансардой','House with an attic'}, 110 },
    { {'Дом на две семьи','Two-family house'}, 95 } },
  rows = { { {'Двухэтажный дом','Two-storey house'}, 100 }, { {'Барак','Barrack'}, 80 }, { {'Кирпичный дом в два этажа','Two-storey brick house'}, 120 },
    { {'Дом с лавкой внизу','House over a shop'}, 105 } },
  tenement = { { {'Многоквартирный дом','Apartment house'}, 100 }, { {'Кирпичный многоквартирный дом','Brick apartment house'}, 115 },
    { {'Дом с двором','Courtyard house'}, 105 }, { {'Старый доходный дом','Old tenement'}, 85 } },
  block = { { {'Панельный дом','Panel block'}, 100 }, { {'Высотный дом','Tower block'}, 115 }, { {'Длинный дом','Long block'}, 95 } },
}
for id, list in pairs(LOOKS) do
  local base = K.list[K.by[id]]
  base.var = {}
  for v, l in ipairs(list) do
    base.var[v] = setmetatable({ name = l[1], pct = l[2], rent = base.rent * l[2] // 100, v = v }, { __index = base })
  end
end
