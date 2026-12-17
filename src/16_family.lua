-- 16_family.lua: love, marriage, children, parents growing old, and the heir who carries the life on
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Civic, Know, Hero, Items, Scene = V.World, V.Civic, V.Know, V.Hero, V.Items, V.Scene
if not Scene then return end
local dice, say = Scene.dice, Scene.say

-- p = { n, f, cid, by, role, craft, love, st = 1 dating / 2 living together / 3 married, seen, gift }
-- kids = { { n, f, b = elapsed day of birth, by, m, d, bond, done = age of the last page, edu, craft, away } }
-- kin = { { n, f, by, sick } }: parents who are alive
local Fam = { p = nil, kids = {}, kin = {}, want = false, due = nil, gap = 20, gen = 1, sel = 1, debt = 0 }
V.Family = Fam

local MALE = { {'Илья','Arthur'}, {'Пётр','Peter'}, {'Егор','Evan'}, {'Яков','Jacob'}, {'Лев','Leo'}, {'Тимофей','Timothy'}, {'Матвей','Matthew'}, {'Глеб','Glen'} }
local FEM = { {'Вера','Vera'}, {'Нина','Nina'}, {'Софья','Sophia'}, {'Клара','Clara'}, {'Зоя','Zoe'}, {'Агата','Agatha'}, {'Варя','Barbara'}, {'Лида','Lydia'} }
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
function Fam.kidAge(k) return fl((now() - k.b) / 365) end
local function ageOf(x) return V.year - x.by end
local function surname(name, fem)
  local s = name:match('%S+$') or ''
  if V.ru then
    local base = s:gsub('а$', '')
    if base:match('ов$') or base:match('ев$') or base:match('ёв$') or base:match('ин$') then s = fem and base .. 'а' or base end
    local adj = s:match('^(.*)ский$') or s:match('^(.*)ская$')
    if adj then s = adj .. (fem and 'ская' or 'ский') end
  end
  return s
end
Fam.surname = surname
local function home() local p = V.person; return p.housing ~= 'none' and p.homeCid == W.S(V.hero) and W.S(V.hero) or nil end
function Fam.together() return Fam.p and Fam.p.st >= 2 and Fam.p.cid == W.S(V.hero) end
local function small() local out = {}; for _, k in ipairs(Fam.kids) do if not k.away then out[#out + 1] = k end end; return out end
Fam.atHome = small

Scene.ext.love = function(_, v) if Fam.p then Fam.p.love = clamp(Fam.p.love + v, 0, 100); return L('Близость ','Closeness ') .. (v > 0 and '+' or '') .. v .. '.' end end
Scene.ext.bond = function(_, v, a) local k = Fam.kids[a.k or 0]; if k then k.bond = clamp(k.bond + v, 0, 100); return k.n .. L(': близость ',': closeness ') .. (v > 0 and '+' or '') .. v .. '.' end end
Scene.ext.kidcraft = function(_, v, a) local k = Fam.kids[a.k or 0]; if k then k.craft = v end end
Scene.ext.kidedu = function(_, v, a) local k = Fam.kids[a.k or 0]; if k then k.edu = max(k.edu or 1, v) end end
Scene.ext.away = function(_, _, a) local k = Fam.kids[a.k or 0]; if k then k.away = true end end

-- ============================================================================
-- LOVE
-- ============================================================================
function Fam.canCourt(npc)
  local p = V.person
  return not Fam.p and npc.trust >= 45 and Hero.age(p) >= 18 and math.abs(npc.age - Hero.age(p)) <= 20
end
function Fam.court(npc)
  local p = V.person
  if not Fam.canCourt(npc) then return false end
  if p.cash < 4 then V.err = L('На вечер вдвоём нужно $4.', 'An evening for two costs $4.'); return false end
  if not V.Week.spend(120) then return false end
  return App.tx(function()
    p.cash = p.cash - 4
    local ok = dice(100) <= 20 + npc.trust / 2 + (p.stats[5] or 5) * 4 - (Hero.trait(p, 'scar') and 8 or 0)
    if not ok then
      Scene.ext.tr(p, -4, { n = npc.name })
      V.Social.lastLine = say({'{n} улыбается: «Мне с вами хорошо. Пусть так и останется». Дружба цела, вечер тоже.', '{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'}, { n = npc.name })
      p.mood = clamp((p.mood or 60) - 6, 0, 100)
      return true
    end
    Fam.p = { n = npc.name, f = npc.fem, cid = npc.cid, by = V.year - npc.age, role = npc.role, craft = npc.craftId, love = 35, st = 1, seen = now() }
    V.log(L('Семья','Family'), npc.name .. L(': первое свидание.', ': first date.'))
    Scene.push('love_first', { n = npc.name:match('^%S+') or npc.name, f = npc.fem, c = npc.cid })
    V.screen = 'scene'
    return true
  end)
end

local function leave(reason)
  local q = Fam.p
  if not q then return end
  local n = q.n
  Fam.p, Fam.due, Fam.want = nil, nil, false
  for _, c in ipairs(Know.contacts) do if c.name == n then c.trust = min(c.trust or 14, 25) end end
  V.log(L('Семья','Family'), n .. ': ' .. reason)
end

-- A child of the family; years = age already lived
local function addKid(fem, years, name)
  local d, m = V.day, V.current()
  local k = { n = name, f = fem, b = now() - years * 365, by = V.year - years, m = m, d = min(d, 28), bond = years > 0 and 35 or 60, done = years, edu = 1 }
  Fam.kids[#Fam.kids + 1] = k
  Fam.due, Fam.want = nil, false
  V.log(L('Семья','Family'), L('В семье теперь есть ', 'The family now has ') .. name .. '.')
  return #Fam.kids
end
local function nameOf(fem, i) return T((fem and FEM or MALE)[(i - 1) % 8 + 1]) end
local function freeName(fem, from)
  for i = 0, 7 do
    local n, used = nameOf(fem, from + i), false
    for _, k in ipairs(Fam.kids) do used = used or k.n == n end
    if not used then return n end
  end
  return nameOf(fem, from)
end

local function weddingOptions()
  return {
    { {'Гулять всей улицей · $40', 'A feast for the whole street · $40'}, function(p, a)
        if p.cash < 40 then V.err = L('Нужно $40.', 'You need $40.'); return false end
        Fam.p.st = 3
        for _, c in ipairs(Know.contacts) do if c.cid == W.S(V.hero) then c.trust = clamp((c.trust or 14) + 6, 0, 100) end end
        return Scene.fx(p, { cash = -40, mood = 25, stress = -20, fame = 10, love = 18 }, a)
      end, {'Гармонист уснул в тарелке, тёща и тётка помирились, утром нашли чужой тромбон.', 'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'} },
    { {'Расписаться вдвоём · $5', 'Just the two of you · $5'}, function(p, a)
        if p.cash < 5 then V.err = L('Нужно $5.', 'You need $5.'); return false end
        Fam.p.st = 3
        return Scene.fx(p, { cash = -5, mood = 18, stress = -12, love = 14 }, a)
      end, {'Чиновник дважды спросил, не передумали ли вы. Потом пожал обоим руки.', 'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'} },
    { {'Ещё подождать', 'Wait a little longer'}, { love = -8 }, {'«Хорошо, — говорит {n}. — Я {умел|умела} ждать и раньше».', '"All right," says {n}. "I have always been able to wait."'} },
  }
end

Scene.add({
  love_first = { must = true, t = {'Вечер вдвоём', 'An evening for two'}, x = {'Вы вышли на час, а вернулись, когда гасили фонари. {n} рассказывает про город {c}, про детство на крыше сарая и про то, чего боится. На углу никто не спешит прощаться.', 'You went out for an hour and came back as the lamps were going out. {n} talks about {c}, about a childhood on a barn roof and about fears. At the corner nobody hurries to say goodbye.'},
    o = { { {'Проводить до двери', 'Walk to the door'}, { love = 8, mood = 14, stress = -10 }, {'«До завтра», — сказали вы оба. Завтра было уже сегодня.', '"See you tomorrow," you both said. It was tomorrow already.'} },
      { {'Рассказать о себе всё, как есть', 'Tell everything about yourself'}, { love = 12, stress = -6 }, {'{n} слушает и не отводит глаз. Самое трудное оказалось самым лёгким.', '{n} listens without looking away. The hardest part turned out to be the easiest.'} },
      { {'Рассмешить', 'Make {him|her} laugh'}, { love = 10, mood = 16 }, {'Сторож погрозил вам палкой. Вы побежали, как дети.', 'The watchman shook his stick at you. You ran like children.'} } } },
  wedding = { must = true, t = {'Свадьба', 'The wedding'}, x = {'{n} стоит у окна и говорит, не оборачиваясь: «Мы живём как семья. Давай так и напишем, в бумаге».', '{n} stands by the window and says without turning: "We live as a family. Let us write it down that way, on paper."'}, o = weddingOptions },
  quarrel_money = { t = {'Разговор о деньгах', 'A talk about money'}, x = {'На столе счета. {n} {считал|считала} два раза: «У нас опять не сходится. Ты хоть знаешь, сколько стоит хлеб?»', 'The bills are on the table. {n} counted them twice: "It does not add up again. Do you even know what bread costs?"'},
    o = { { {'Сесть и посчитать вместе', 'Sit down and count together'}, { love = 7, stress = 4, craft = {11, 1} }, {'Нашли ошибку и четыре доллара в старом пальто.', 'You found a mistake and four dollars in an old coat.'} },
      { {'Отдать $10 на хозяйство', 'Give $10 for the house'}, { cash = -10, love = 10 }, {'{n} молча достаёт масло, которое {прятал|прятала} до лучших времён.', '{n} silently takes out the butter hidden for better times.'} },
      { {'Хлопнуть дверью', 'Slam the door'}, { love = -14, stress = -4, mood = -8 }, {'Дверь отвалилась. Чинить пришлось вдвоём, но молча.', 'The door came off. You both had to mend it, in silence.'} } } },
  quarrel_time = { t = {'Тебя не бывает дома', 'You are never home'}, x = {'Ужин остыл второй раз. {n} накрывает его тарелкой. «Я не про еду. Я про то, что разговариваю с твоим пальто».', 'Dinner is cold for the second time. {n} covers it with a plate. "It is not about the food. It is that I talk to your coat."'},
    o = { { {'Остаться завтра дома', 'Stay home tomorrow'}, { love = 14, stress = -10, energy = 10 }, {'Целый день ничего не случилось. Это и было счастьем.', 'Nothing happened all day. That was what happiness looked like.'} },
      { {'Объяснить, ради чего работаешь', 'Explain what the work is for'}, { love = 2, stress = 3 }, {'{n} кивает. Но пальто всё же повесили на крючок подальше.', '{n} nods. But the coat was moved to a farther hook.'} },
      { {'«Не начинай»', '"Do not start"'}, { love = -12, mood = -5 }, {'И правда, не начали. Сидели молча до ночи.', 'So nobody started. You sat in silence until night.'} } } },
  partner_ill = { t = {'Жар', 'Fever'}, x = {'{n} {заболел|заболела}: лоб горячий, шутит невпопад. «Само пройдёт», — говорит {он|она} и роняет чашку.', '{n} is ill, with a hot forehead and odd jokes. "It will pass," {he|she} says and drops a cup.'},
    o = { { {'Позвать врача · $9', 'Call a doctor · $9'}, { cash = -9, love = 12 }, {'Врач прописал порошки, тишину и вас рядом.', 'The doctor prescribed powders, quiet and your company.'} },
      { {'Сидеть ночами самому', 'Sit up nights yourself'}, { energy = -28, stress = 8, love = 15, craft = {12, 1} }, {'На третью ночь жар спал. Вы тоже уснули, сидя.', 'On the third night the fever broke. You fell asleep too, sitting up.'} },
      { {'Понадеяться, что пройдёт', 'Hope it passes'}, { love = -15, mood = -6 }, {'Прошло. Но {n} {запомнил|запомнила}, кто приносил воду. Соседка.', 'It did. But {n} remembers who brought the water. The neighbour.'} } } },
  partner_offer = { t = {'Хорошее место', 'A good position'}, x = {'{n} держит письмо: зовут старшим в мастерскую, деньги хорошие, но первый месяц на другом конце страны. «Я не поеду, если скажешь».', '{n} holds a letter: a senior post in a workshop, good money, but the first month is at the other end of the country. "I will not go if you say so."'},
    o = { { {'«Поезжай, я справлюсь»', '"Go, I will manage"'}, { cash = 26, love = 4, stress = 8 }, {'Месяц вы жили на каше и письмах. Письма были лучше.', 'For a month you lived on porridge and letters. The letters were better.'} },
      { {'«Останься»', '"Stay"'}, { love = 8, mood = 6 }, {'Письмо порвано на мелкие части. {n} {смотрел|смотрела} на них чуть дольше, чем надо.', 'The letter was torn to pieces. {n} looked at them a little longer than needed.'} },
      { {'«Решай {сам|сама}»', '"It is up to you"'}, { love = -7, cash = 14 }, {'{n} {решил|решила}. Но вопрос был не про работу.', '{n} decided. But the question had not been about the job.'} } } },
  partner_day = { t = {'Забытая дата', 'A forgotten date'}, x = {'На столе скатерть и две свечи. {n} {нарядился|нарядилась} и смотрит с интересом: помните ли вы, какой сегодня день?', 'There is a tablecloth and two candles. {n} is dressed up and looks at you with interest: do you remember what day it is?'},
    o = { { {'Достать подарок · $7', 'Produce a present · $7'}, { cash = -7, love = 14, mood = 10 }, {'Угадали. Почти: это был день, когда вы впервые поссорились.', 'You guessed right. Almost: it was the day of your first quarrel.'} },
      { {'Честно признаться, что забыли', 'Admit that you forgot'}, { love = 5, mood = 4 }, {'«Я тоже {забыл|забыла}, — смеётся {n}. — Просто захотелось свечей».', '"So did I," laughs {n}. "I just wanted candles."'} },
      { {'«День получки?»', '"Payday?"'}, { love = -6, mood = 3 }, {'Свечи задули. Одну потом всё-таки зажгли снова.', 'The candles were blown out. One was lit again later.'} } } },
  leaving = { must = true, t = {'Пустая вешалка', 'An empty hook'}, quiet = true, x = {'Чемодан стоит у двери. «Я не злюсь, — говорит {n}. — Просто здесь давно никого нет. Даже когда ты дома».', 'There is a suitcase by the door. "I am not angry," says {n}. "There has just been nobody here for a long time. Even when you are home."'},
    o = { { {'Просить остаться', 'Ask {him|her} to stay'}, function(p, a)
          if Fam.p and dice(100) <= 40 + (p.stats[5] or 5) * 4 then Fam.p.love = 32; Fam.p.seen = now(); return L('Чемодан вернулся на шкаф. Это последний раз, и вы оба это знаете.', 'The suitcase went back on the wardrobe. It is the last time, and you both know it.') end
          leave(L('вы больше не вместе.', 'you are no longer together.')); p.mood = max(0, (p.mood or 50) - 25); p.stress = clamp((p.stress or 0) + 18, 0, 100)
          return L('Дверь закрылась тихо. Так закрывают, когда решено.', 'The door closed quietly. That is how it closes when the matter is settled.') end },
      { {'Помочь донести чемодан', 'Help to carry the suitcase'}, function(p, a)
          leave(L('расстались по-доброму.', 'you parted kindly.')); p.mood = max(0, (p.mood or 50) - 15)
          return L('На станции вы говорили о погоде. Поезд был вовремя.', 'At the station you talked about the weather. The train was on time.') end } } },
  expecting = { must = true, t = {'Нас будет больше', 'There will be more of us'}, x = {'{n} берёт вашу руку и говорит не сразу. К осени или к весне, врач ещё считает, но в доме точно станет шумно.', '{n} takes your hand and does not speak at once. The doctor is still counting the months, but the house will certainly get noisy.'},
    o = { { {'Обнять и танцевать на кухне', 'Hug and dance in the kitchen'}, { love = 14, mood = 22, stress = -8 }, {'Соседи снизу постучали. Вы постучали в ответ.', 'The neighbours below knocked. You knocked back.'} },
      { {'Сразу мастерить колыбель', 'Start building a cradle'}, { love = 10, energy = -12, craft = {4, 4} }, {'Колыбель качается чуть вбок. Зато крепкая.', 'The cradle rocks slightly sideways. But it is solid.'} },
      { {'Признаться, что страшно', 'Admit that you are scared'}, { love = 12, stress = -6 }, {'«Мне тоже», — говорит {n}. Вдвоём бояться легче.', '"Me too," says {n}. Being afraid is easier together.'} } } },
  born = { must = true, t = {'Имя', 'A name'}, x = {'Ночь, белый коридор, чужие шаги за дверью. Потом крик, такой сердитый, будто {его|её} разбудили не вовремя. Осталось придумать имя.', 'A night, a white corridor, footsteps behind the door. Then a cry, so angry as if somebody had been woken at a bad time. What is left is the name.'},
    o = function(_, a)
      local out = {}
      for i = 0, 1 do
        local n = freeName(a.f, (a.i or 1) + i * 3)
        out[#out + 1] = { { n, n }, function(p) addKid(a.f, 0, n); p.mood = clamp((p.mood or 60) + 25, 0, 100); if Fam.p then Fam.p.love = clamp(Fam.p.love + 10, 0, 100) end; return L('Теперь в доме есть ', 'Now there is ') .. n .. L('. Спать в ближайший год никто не будет.', ' in the house. Nobody will sleep for a year.') end }
      end
      return out
    end },
  adopt = { must = true, t = {'Приют', 'The orphanage'}, quiet = true, x = {'Длинный коридор, железные кровати, двадцать пар глаз. {n}, {m} лет, не смотрит на вас нарочно: {он|она} чинит игрушечный паровоз и сердито сопит.', 'A long corridor, iron beds, twenty pairs of eyes. {n}, aged {m}, refuses to look at you on purpose: {he|she} is mending a toy engine and breathing angrily.'},
    o = { { {'Подать инструмент и ждать', 'Hand over a tool and wait'}, function(p, a)
          if p.cash < 25 then V.err = L('На бумаги и одежду нужно $25.', 'You need $25 for papers and clothes.'); return false end
          p.cash = p.cash - 25
          local i = addKid(a.f, a.m, a.n); Fam.kids[i].craft = 6
          p.mood = clamp((p.mood or 60) + 18, 0, 100)
          return say({'Через час паровоз поехал. Через два {n} {спросил|спросила}: «А у вас дома есть рельсы?» Бумаги и одежда обошлись в $25.', 'In an hour the engine ran. In two, {n} asked: "Do you have rails at home?" Papers and clothes cost $25.'}, a) end },
      { {'Уйти: вы ещё не готовы', 'Leave: you are not ready'}, { stress = 5 }, {'Паровоз за спиной стукнул по полу. Вы не обернулись.', 'The engine hit the floor behind you. You did not look back.'} } } },
  -- growing up: one page at each of these ages
  k1 = { t = {'Первый шаг', 'The first step'}, x = {'{n} стоит, держась за вашу штанину, смотрит на окно и вдруг отпускает руку.', '{n} stands holding your trouser leg, looks at the window and suddenly lets go.'},
    o = { { {'Ловить', 'Catch {him|her}'}, { bond = 8, mood = 12 }, {'Четыре шага и ваши руки. Потом ещё раз двадцать.', 'Four steps and your hands. Then twenty more times.'} }, { {'Дать дойти {самому|самой}', 'Let {him|her} get there alone'}, { bond = 5, mood = 12 }, {'{n} {дошёл|дошла} до окна и {ударил|ударила} по нему ладонью: моё.', '{n} reached the window and slapped it: mine.'} } } },
  k3 = { t = {'Ночной кашель', 'A cough at night'}, x = {'{n} горит и зовёт вас не по имени, а просто криком. До утра далеко, до врача ещё дальше.', '{n} is burning up and calls for you with no name, just a cry. Morning is far off and the doctor is farther.'},
    o = { { {'Бежать за врачом · $10', 'Run for the doctor · $10'}, { cash = -10, bond = 8, energy = -14 }, {'Врач приехал в пальто поверх пижамы. Успели.', 'The doctor came in a coat over pyjamas. In time.'} }, { {'Дать лекарство из сумки', 'Give medicine from the bag'}, function(p, a) if (p.meds or 0) < 1 then V.err = L('Лекарства нет.', 'You have no medicine.'); return false end; p.meds = p.meds - 1; return Scene.fx(p, { bond = 8, stress = 6 }, a) end, {'К рассвету {n} {спросил|спросила} про завтрак. Лучший вопрос на свете.', 'By dawn {n} asked about breakfast. The best question in the world.'} }, { {'Отпаивать чаем и не спать', 'Give tea and stay awake'}, { energy = -30, stress = 14, bond = 10 }, {'Три ночи. На четвёртую {n} {уснул|уснула} у вас на плече, и вы не шевелились до полудня.', 'Three nights. On the fourth {n} slept on your shoulder, and you did not move until noon.'} } } },
  k5 = { t = {'Почему', 'Why'}, x = {'«Почему солнце не падает? Почему дядя хромает? Почему у нас мало денег?» {n} задаёт сорок вопросов за обед и на каждый ждёт ответа.', '"Why does the sun not fall? Why does that man limp? Why do we have little money?" {n} asks forty questions over lunch and wants an answer to each.'},
    o = { { {'Отвечать на все', 'Answer them all'}, { bond = 10, energy = -8, kidedu = 1 }, {'На тридцать восьмом вы сами задумались.', 'The thirty-eighth made you think too.'} }, { {'Придумывать смешные ответы', 'Invent funny answers'}, { bond = 9, mood = 8 }, {'Теперь вся улица знает, что солнце приколочено.', 'Now the whole street knows that the sun is nailed on.'} }, { {'«Вырастешь, узнаешь»', '"You will learn when you grow up"'}, { bond = -5 }, {'{n} {ушёл|ушла} спрашивать у соседей. Они отвечали охотно.', '{n} went to ask the neighbours. They answered gladly.'} } } },
  k7 = { t = {'Школа', 'School'}, x = {'{n} {вырос|выросла} из всех рубашек. Учитель сказал: грифельная доска, ботинки и книги обойдутся в $8. Или пусть помогает дома, многие так делают.', '{n} has outgrown every shirt. The teacher says a slate, boots and books will cost $8. Or let the child help at home, as many do.'},
    o = { { {'Собрать в школу · $8', 'Get ready for school · $8'}, { cash = -8, bond = 6, kidedu = 2 }, {'В первый день {n} {пришёл|пришла} без ботинок: {отдал|отдала} тому, у кого не было.', 'On the first day {n} came back without boots: {he|she} gave them to someone who had none.'} }, { {'Учить дома по вечерам', 'Teach at home in the evenings'}, { energy = -16, bond = 12, kidedu = 2 }, {'Буквы учили по газете. Первое слово было «убыток».', 'You learned letters from the newspaper. The first word was "loss".'} }, { {'Пусть помогает по хозяйству', 'Let {him|her} help at home'}, { bond = -4, cash = 4 }, {'{n} таскает воду и смотрит вслед тем, кто идёт с книжками.', '{n} carries water and watches the ones who walk by with books.'} } } },
  k9 = { t = {'Рыжая дворняга', 'A ginger mongrel'}, x = {'За пазухой у {g} что-то скулит. «Он сам за мной пошёл. Он почти не ест. Он будет сторожить». Пёс в это время ест ваш ботинок.', 'Something is whining inside {n}\'s coat. "He followed me. He hardly eats. He will be a watchdog." Meanwhile the dog is eating your boot.'},
    o = { { {'Оставить', 'Keep him'}, { bond = 14, mood = 10, cash = -3 }, {'Пса назвали Генералом. Он боится кур.', 'They named the dog General. He is afraid of chickens.'} }, { {'Найти псу хороший двор', 'Find the dog a good yard'}, { bond = 2, energy = -5 }, {'{n} ходит к нему каждый день. Генерал вырос и делает вид, что помнит.', '{n} visits him daily. The General grew up and pretends to remember.'} }, { {'Выгнать', 'Turn him out'}, { bond = -14, stress = 3 }, {'Три дня тишины. Вам не хватало даже «почему».', 'Three days of silence. You even missed the "why".'} } } },
  k11 = { t = {'Чужие яблоки', 'Someone else\'s apples'}, x = {'Садовник привёл {v} за ухо. Полная рубашка яблок, колено разбито, а {он|она} смотрит не виновато, а с вызовом.', 'The gardener brought {n} in by the ear. A shirt full of apples, a grazed knee, and the look is not guilty but defiant.'},
    o = { { {'Вместе отработать у садовника', 'Work it off together'}, { bond = 12, energy = -14, trust = 4 }, {'К вечеру садовник {сам|сам} насыпал вам ведро.', 'By evening the gardener filled a bucket for you himself.'} }, { {'Заплатить $4 и поговорить', 'Pay $4 and talk'}, { cash = -4, bond = 6 }, {'Выяснилось: яблоки были для соседской девочки, которая болеет.', 'It turned out the apples were for a sick girl next door.'} }, { {'Наказать', 'Punish'}, { bond = -10, stress = 4 }, {'{n} больше не {попался|попалась}. Это не одно и то же, что «не {брал|брала}».', '{n} was never caught again. That is not the same as never doing it again.'} } } },
  k13 = { t = {'«Вы ничего не понимаете»', '"You understand nothing"'}, x = {'Дверь закрыта, за ней тихо. На двери бумажка: «Не входить». {n} {вырос|выросла} за одно лето и теперь стесняется вашей шляпы.', 'The door is shut and there is silence behind it. A note says "Keep out". {n} grew up in one summer and is now ashamed of your hat.'},
    o = { { {'Подсунуть под дверь смешную записку', 'Slip a funny note under the door'}, { bond = 10, mood = 8 }, {'Через час записка вернулась с исправленными ошибками и рисунком.', 'An hour later it came back with the spelling corrected and a drawing.'} }, { {'Оставить в покое', 'Leave {him|her} alone'}, { bond = 4 }, {'К ужину {n} {вышел|вышла} {сам|сама} и {сказал|сказала}: «Шляпа ничего».', 'By dinner {n} came out and said: "The hat is all right."'} }, { {'Снять дверь с петель', 'Take the door off'}, { bond = -12, craft = {4, 1} }, {'Теперь нет двери и нет разговора.', 'Now there is no door and no conversation.'} } } },
  k15 = { t = {'Кем быть', 'What to become'}, x = {'{n} стоит с вами одного роста. «Мне пора решать. Учитель хвалит, мастер зовёт, а я не знаю. Ты как {выбирал|выбирал}?»', '{n} is as tall as you are. "It is time to decide. The teacher praises me, the craftsman wants me, and I do not know. How did you choose?"'},
    o = { { {'Учиться дальше · $45', 'Study further · $45'}, { cash = -45, bond = 10, kidedu = 3 }, {'Письма из училища приходят по средам. В каждом просьба о варенье.', 'Letters from college come on Wednesdays. Each asks for jam.'} },
      { {'Взять в своё ремесло', 'Teach your own craft'}, function(p, a)
          local top, lv = 8, 0
          for c, v in pairs(p.crafts or {}) do if v > lv then top, lv = c, v end end
          local k = Fam.kids[a.k or 0]; if k then k.craft, k.lv = top, max(12, fl(lv * 0.5)) end
          return Scene.fx(p, { bond = 12, energy = -8 }, a) end, {'Первая работа вышла кривой. Вы поставили её на видное место.', 'The first piece came out crooked. You put it where everyone can see it.'} },
      { {'«Слушай себя»', '"Listen to yourself"'}, { bond = 8, kidcraft = 15 }, {'{n} неделю {ходил|ходила} молча, а потом {сказал|сказала}: «Буду писать в газету».', '{n} was silent for a week and then said: "I will write for a newspaper."'} } } },
  k18 = { t = {'Чемодан у двери', 'A suitcase by the door'}, x = {'{n} {уложил|уложила} вещи. Мало, но книгу и тот самый паровозик {взял|взяла}. «Я буду писать. Правда».', '{n} has packed. Not much, but the book and that old toy are there. "I will write. I really will."'},
    o = { { {'Дать $30 на дорогу', 'Give $30 for the road'}, { cash = -30, bond = 14, away = 1, mood = -4 }, {'Поезд ушёл. Вы ещё долго махали, уже просто семафору.', 'The train left. You kept waving for a long time, by then only at the signal.'} }, { {'Обнять и отпустить', 'Hug and let go'}, { bond = 8, away = 1, mood = -6 }, {'Дома стало слышно часы.', 'At home you can hear the clock now.'} }, { {'Попросить остаться рядом', 'Ask {him|her} to stay near'}, { bond = -2, mood = 4 }, {'{n} {остался|осталась}. Чемодан стоит под кроватью, собранный.', '{n} stayed. The suitcase is under the bed, still packed.'} } } },
  k_letter = { t = {'Письмо от {g}', 'A letter from {n}'}, x = {'Почерк стал взрослым. {n} пишет о работе, о комнате с видом на депо и между строк спрашивает, здоровы ли вы.', 'The handwriting is grown-up now. {n} writes about work, about a room with a view of the depot and, between the lines, asks if you are well.'},
    o = { { {'Ответить длинным письмом', 'Write a long answer'}, { bond = 8, stress = -8 }, {'Вы хотели написать три строки. Вышло шесть страниц.', 'You meant to write three lines. It came to six pages.'} }, { {'Послать $10', 'Send $10'}, { cash = -10, bond = 7 }, {'Через месяц деньги вернулись: «Купи себе пальто».', 'A month later the money came back: "Buy yourself a coat."'} }, { {'Позвать в гости', 'Invite {him|her}'}, { bond = 10, mood = 14, energy = -5 }, {'{n} {приехал|приехала} на два дня и {починил|починила} всё, что скрипело.', '{n} came for two days and mended everything that creaked.'} } } },
  k_help = { t = {'Помощь от детей', 'Help from the children'}, x = {'{n} кладёт на стол конверт. «Ты {кормил|кормил} меня восемнадцать лет. Не спорь».', '{n} puts an envelope on the table. "You fed me for eighteen years. Do not argue."'},
    o = { { {'Принять', 'Accept'}, { cash = 24, bond = 4, mood = 8 }, {'Принимать оказалось труднее, чем давать.', 'Accepting turned out harder than giving.'} }, { {'Взять только на чай', 'Take just enough for tea'}, { cash = 4, bond = 9, mood = 10 }, {'Чай пили до полуночи.', 'You drank tea until midnight.'} } } },
  -- parents
  kin_ill = { t = {'Телеграмма из дома', 'A telegram from home'}, x = {'«{n} болеет. Спрашивает о тебе». Врач в городе {c} берёт деньги вперёд.', '"{n} is ill and asks about you." The doctor near {c} wants to be paid in advance.'},
    o = { { {'Послать $20 на врача', 'Send $20 for a doctor'}, function(p, a) if p.cash < 20 then V.err = L('Нужно $20.', 'You need $20.'); return false end; p.cash = p.cash - 20; Fam.cure(a.n, 92); p.mood = clamp((p.mood or 60) + 4, 0, 100) end, {'Через неделю пришла открытка: {n} уже {ругается|ругается} с врачом. Значит, жить будет.', 'A week later a postcard came: {n} is already arguing with the doctor. A good sign.'} },
      { {'Послать лекарство', 'Send medicine'}, function(p, a) if (p.meds or 0) < 1 then V.err = L('Лекарства нет.', 'You have no medicine.'); return false end; p.meds = p.meds - 1; Fam.cure(a.n, 80) end, {'Посылка шла четыре дня. Вы считали каждый.', 'The parcel took four days. You counted each one.'} },
      { {'Написать, что приедете потом', 'Write that you will come later'}, function(p, a) Fam.cure(a.n, 55); p.stress = clamp((p.stress or 0) + 10, 0, 100) end, {'«Потом» хорошее слово. Только длинное.', '"Later" is a good word. Only a long one.'} } } },
  kin_parcel = { t = {'Посылка из дома', 'A parcel from home'}, x = {'Ящик, обшитый тканью. {n} {положил|положила} варенье, вязаные носки и записку: «Носи, не экономь. Мы не бедные».', 'A box sewn into cloth. {n} packed jam, knitted socks and a note: "Wear them, do not save them. We are not poor."'},
    o = { { {'Надеть носки сразу', 'Put the socks on at once'}, { rations = 2, mood = 14, stress = -8 }, {'Один длиннее другого. Теплее не бывает.', 'One is longer than the other. Nothing is warmer.'} }, { {'Отправить в ответ $8 и письмо', 'Send back $8 and a letter'}, { rations = 2, cash = -8, mood = 16, stress = -10 }, {'Деньги {n} {спрятал|спрятала}, а письмо {читал|читала} соседям.', '{n} hid the money and read the letter to the neighbours.'} } } },
  kin_help = { t = {'Дома прохудилась крыша', 'The roof at home leaks'}, x = {'{n} пишет бодро, и это настораживает. В конце приписка: «Таз стоит ровно посередине, так что всё хорошо».', '{n} writes cheerfully, which is worrying. At the end: "The basin stands exactly in the middle, so all is well."'},
    o = { { {'Послать $12 на кровлю', 'Send $12 for the roof'}, { cash = -12, mood = 10 }, {'Таз теперь {у него|у неё} под цветами.', 'The basin now holds flowers.'} }, { {'Попросить соседей помочь', 'Ask the neighbours to help'}, { energy = -5, stress = 3 }, {'Починили за вечер и ужин. Ужин вам потом припомнят.', 'They mended it for one evening and one dinner. You will hear about that dinner.'} } } },
  kin_dead = { must = true, t = {'Чёрная рамка', 'A black border'}, x = {'{n}. Письмо пришло с опозданием, как всё важное. В конверте лежит пуговица от старого пальто: вы играли ею, когда были маленькими.', '{n}. The letter came late, as important things do. There is a button from an old coat in the envelope: you used to play with it as a child.'},
    o = { { {'Поехать проститься · $10', 'Go to say goodbye · $10'}, { cash = -10, stress = 6, mood = -14, energy = -10 }, {'У могилы стояло больше людей, чем вы думали. Каждый рассказал что-то своё.', 'More people stood at the grave than you expected. Each told a story.'} }, { {'Зажечь свечу здесь', 'Light a candle here'}, { mood = -16, stress = 4 }, {'Свеча горела ровно, до конца.', 'The candle burned steadily to the end.'} } } },
  kin_house = { must = true, t = {'Ключ от дома', 'The key to the house'}, quiet = true, x = {'Родителей больше нет. Нотариус в городе {c} передал ключ: дом теперь ваш. Внутри пахнет так же, только никто не выходит навстречу.', 'Your parents are gone. A notary in {c} handed over a key: the house is yours now. It smells the same inside, but nobody comes to meet you.'},
    o = { { {'Оставить дом себе', 'Keep the house'}, function(p, a) Items.addProp(a.c, { cond = 4, upkeep = 5, tenant = false, rentRate = 20 }) end, {'На косяке отметки вашего роста. Последняя в двенадцать лет.', 'There are marks of your height on the door frame. The last is from age twelve.'} }, { {'Продать и взять деньги', 'Sell it'}, function(p) p.cash = p.cash + 120; p.mood = max(0, (p.mood or 60) - 8); return '+$120' end, {'Покупатель обещал не рубить яблоню.', 'The buyer promised not to cut down the apple tree.'} } } },
})

function Fam.cure(n, chance)
  for _, k in ipairs(Fam.kin) do if k.n == n then k.sick = dice(100) > chance and now() + 20 + dice(30) or nil end end
end

-- ============================================================================
-- WEEKS OF A FAMILY
-- ============================================================================
function Fam.weekCost()
  local c = 0
  for _, k in ipairs(small()) do local a = Fam.kidAge(k); c = c + (a < 7 and 2 or a < 16 and 3 or 1) end
  return c
end
function Fam.weekIncome()
  local q = Fam.p
  if not q or q.st < 2 then return 0 end
  local baby = false
  for _, k in ipairs(small()) do if Fam.kidAge(k) < 3 then baby = true end end
  local wage = Civic.meanWeeklyWage(W.Cities()[q.cid]) or 20
  return baby and 0 or max(1, round(wage * 0.2))
end

local PAGES = { 1, 3, 5, 7, 9, 11, 13, 15, 18 }
local PART = { 'quarrel_money', 'quarrel_time', 'partner_ill', 'partner_offer', 'partner_day' }

local function week(p, led)
  if not p.alive then return end
  local q = Fam.p
  local cost, inc = Fam.weekCost(), Fam.weekIncome()
  p.cash = p.cash + inc
  local paid = min(p.cash, cost); p.cash = p.cash - paid
  if led then led.family = (led.family or 0) + inc - paid end
  if paid < cost then
    for _, k in ipairs(small()) do k.bond = max(0, k.bond - 3) end
    if q then q.love = max(0, q.love - 3) end
    p.stress = clamp((p.stress or 0) + 6, 0, 100)
    if led then led.note = L('Детям не хватило на еду и обувь.', 'There was not enough for the children\'s food and shoes.') end
  end
  if q then
    -- closeness needs attention: an evening a week keeps it, distance and silence wear it down
    local idle = now() - (q.seen or 0)
    local away = q.cid ~= W.S(V.hero)
    if idle > 21 or (away and idle > 10) then q.love = max(0, q.love - (away and 3 or 2)) elseif q.st >= 2 and q.love < 90 then q.love = q.love + 1 end
    if q.love <= 12 and Scene.push('leaving', { n = q.n:match('^%S+') or q.n, f = q.f, c = q.cid }) then return end
    if q.st == 2 and q.love >= 75 and not q.asked and Fam.together() and Scene.push('wedding', { n = q.n:match('^%S+') or q.n, f = q.f }) then q.asked = now(); return end
    if q.asked and now() - q.asked > 120 then q.asked = nil end
  end
  if Fam.due and now() >= Fam.due and (not q or Fam.together()) then
    Fam.due = nil
    if Scene.push('born', { f = dice(2) == 1, i = dice(8) }) then return end
    Fam.due = now()
  end
  for i, k in ipairs(Fam.kids) do
    local a = Fam.kidAge(k)
    for _, at in ipairs(PAGES) do
      if a >= at and k.done < at and not k.away then
        k.done = at
        if a <= at + 1 and Scene.push('k' .. at, { n = k.n, f = k.f, k = i }) then return end
      end
    end
  end
  if now() < Fam.gap then return end
  local can = {}
  if Fam.together() then for _, s in ipairs(PART) do can[#can + 1] = { s, { n = q.n:match('^%S+') or q.n, f = q.f } } end end
  for i, k in ipairs(Fam.kids) do
    if k.away and Fam.kidAge(k) >= 18 then can[#can + 1] = { (k.bond >= 60 and p.cash < 40) and 'k_help' or 'k_letter', { n = k.n, f = k.f, k = i } } end
  end
  for _, k in ipairs(Fam.kin) do
    if not k.sick then
      local old = ageOf(k) >= 62
      can[#can + 1] = { old and dice(2) == 1 and 'kin_ill' or dice(2) == 1 and 'kin_parcel' or 'kin_help', { n = k.n, f = k.f, c = p.home } }
    end
  end
  if #can > 0 and dice(3) == 1 then
    local e = can[dice(#can)]
    if e[1] ~= Fam.last and Scene.push(e[1], e[2]) then Fam.last = e[1]; Fam.gap = now() + 26 + dice(24) end
  end
end

local function month(p)
  local q = Fam.p
  if q and Fam.want and not Fam.due and Fam.together() and q.love >= 50 and (q.f and true or false) ~= (p.sex == 2) then
    if max(q.f and ageOf(q) or 0, p.sex == 2 and Hero.age(p) or 0) < 45 and dice(4) == 1 then
      Fam.due = now() + 250 + dice(25); Fam.want = false
      Scene.push('expecting', { n = q.n:match('^%S+') or q.n, f = q.f })
    end
  end
  for i = #Fam.kin, 1, -1 do
    local k = Fam.kin[i]
    local a = ageOf(k)
    if (k.sick and now() >= k.sick) or (a >= 70 and dice(1000) <= (a - 66) * 2) then
      if not Scene.push('kin_dead', { n = k.n, f = k.f, c = p.home }) then break end
      table.remove(Fam.kin, i)
      if #Fam.kin == 0 then
        p.noKin = true
        Scene.push('kin_house', { c = p.home })
        Items.syncHousing()
      end
      break
    end
  end
end

-- ============================================================================
-- THE HEIR
-- ============================================================================
function Fam.heirs()
  local out = {}
  for i, k in ipairs(Fam.kids) do if Fam.kidAge(k) >= 1 then out[#out + 1] = i end end
  table.sort(out, function(a, b) return Fam.kids[a].b < Fam.kids[b].b end)
  return out
end

function Fam.continueAs(i)
  local old, k = V.person, Fam.kids[i]
  if not old or old.alive or not k then return false end
  return App.tx(function()
    local skip = max(0, 16 * 365 + 4 - (now() - k.b))
    local years = fl(skip / 365)
    if skip > 0 then
      local y0 = V.year
      local d, m, y = V.future(skip)
      V.day = d; V.date(m); V.year = y; V.elapsed = now() + skip
      for yy = y0 + 1, y do App.emit('year_end', yy) end
    end
    local age = Fam.kidAge(k)
    local s = {}
    for j = 1, 6 do s[j] = clamp(fl(((old.stats or {})[j] or 5) / 2 + 2.5) + dice(3) - 2, 2, 9) end
    local crafts = {}
    if k.craft then crafts[k.craft] = k.lv or 14 end
    local p = {
      name = k.n .. ' ' .. surname(old.name, k.f), sex = k.f and 2 or 1, age = age, m = k.m or 7, day = k.d or 1, birthY = k.by,
      stats = s, home = old.homeCid and old.homeCid > 0 and old.homeCid or old.home, startCid = W.S(V.hero) or old.home, familyTier = old.cash >= 400 and 3 or old.cash >= 80 and 2 or 1,
      edu = k.edu or 1, cash = max(6, fl(old.cash * 0.8)), chronic = 0, housing = 'none', homeCid = 0, health = 94, energy = 85, satiety = 75,
      mood = 50, stress = 20, happy = 60, illness = 0, sleepDebt = 0, rations = 2, meds = 0, bagType = max(1, old.bagType or 1), tent = old.tent,
      skills = { work = 10, nav = 10, drive = 0, count = s[4] * 4 }, crafts = crafts, travel = 0, alive = true,
      weeksExp = 0, hasRec = k.bond >= 60, rentDebt = 0, traits = {}, noKin = true, look = V.Face.kid(k),
    }
    -- The estate stays: houses, firms, things. Debts, the job, court cases and office die with the parent
    local homes, flats, bag, dead = Items.ownedHome, Items.flats, Items.bag, V.Under and V.Under.deadNpcs
    for _, n in ipairs({ 'edu_law', 'politics', 'underworld', 'jobs_career', 'items_housing', 'time_week' }) do
      local m = App.mods[n]
      if m then
        if m.reset then m.reset() elseif m.unpack then m.unpack(nil) end
        if m.setExtra then m.setExtra({}) end
        V.Scene.shut(); App.coldDrop()
      end
    end
    Items.ownedHome, Items.flats, Items.bag = homes, flats, bag
    if dead then V.Under.deadNpcs = dead end
    for _, c in ipairs(Know.contacts) do c.trust = max(12, fl((c.trust or 14) * 0.5)) end
    local kin, q = {}, Fam.p
    if q and V.year - q.by < 80 then kin[1] = { n = q.n, f = q.f, by = q.by }; p.noKin = false; p.home = q.cid end
    for j, o in ipairs(Fam.kids) do
      if j ~= i then local c = Know.addContact(o.n .. ' ' .. surname(old.name, o.f), o.f and L('сестра','sister') or L('брат','brother'), p.home, 0); c.trust = clamp(40 + fl(o.bond / 3), 40, 80) end
    end
    local gen = Fam.gen + 1
    Fam.p, Fam.kids, Fam.kin, Fam.due, Fam.want, Fam.gap, Fam.gen = nil, {}, kin, nil, false, now() + 30, gen
    Scene.q = {}
    V.person = p
    -- life goes on where the family lived
    local at = p.home
    if W.Cities()[at] and not W.Cities()[at].ghost then V.hero = W.cityHex(at) end
    p.start = V.hero; p.startCid = W.S(V.hero) or at
    V.sel, V.center = V.hero, V.hero
    V.hour, V.minute, V.layerKey = 8, 0, nil
    W.updateRoutes()
    Items.syncHousing()
    if V.Past then
      V.Past.before = { { k.by, L('Родитель: ', 'Parent: ') .. old.name .. L('. Детство прошло в этом же доме.', '. Childhood was spent in this very house.') }, { V.year, L('Наследство: ', 'Inheritance: ') .. V.dollars(p.cash) .. L(', жильё и дела семьи.', ', the homes and businesses of the family.') } }
      V.Past.life, V.Past.seen, V.Past.freed = {}, {}, nil
      V.Past.add(L('Начало самостоятельной жизни после родителя: ', 'Independent life begins after a parent: ') .. old.name .. '.', true)
    end
    if V.Politics and V.Politics.addFame then V.Politics.addFame(p.startCid, 6) end
    V.log(L('Новое поколение','A new generation'), p.name .. L(', ', ', ') .. age .. L(' л. Жизнь продолжается.', ' y. Life goes on.') .. (years > 0 and L(' Прошло лет: ', ' Years passed: ') .. years .. '.' or ''))
    if V.Dream then V.Dream.heir() end
    if V.Mogul then V.Mogul.heir() end
    if V.Pal then V.Pal.heir(old.name) end
    if V.Clan then V.Clan.heir(old) end
    for _, k in ipairs({ 'Temper', 'Secret', 'Fork', 'Opus', 'Dare', 'Heist' }) do if V[k] then V[k].heir(old) end end
    if V.Story then V.Story.goal, V.Story.goalDone = 0, false; if not V.noStory then V.Story.start('legacy', p.startCid) end end
    V.nav, V.err = {}, nil
    V.screen = V.Story and V.Story.pending and 'story' or 'place'
    return true
  end)
end

-- ============================================================================
-- SCREENS
-- ============================================================================
local ST = { {'встречаетесь','dating'}, {'живёте вместе','living together'}, {'в браке','married'} }
local function partnerActions(p, q)
  local here = W.S(V.hero) == q.cid
  local rows = {}
  local function add(t, fn) rows[#rows + 1] = { t, fn } end
  add(L('Вечер вдвоём · 2 ч, $3','Evening together · 2 h, $3'), function()
    if not here then V.err = q.n .. L(' живёт в городе ', ' lives in ') .. W.title(W.Cities()[q.cid]) .. '.'; return end
    if q.day == now() then V.err = L('Сегодня вы уже провели вечер вместе.','You have already spent this evening together.'); return end
    if p.cash < 3 then V.err = L('Нужно $3.','You need $3.'); return end
    if not V.Week.spend(120) then return end
    App.tx(function() p.cash = p.cash - 3; q.day, q.seen = now(), now(); q.love = clamp(q.love + 5, 0, 100); p.mood = clamp((p.mood or 60) + 8, 0, 100); p.stress = max(0, (p.stress or 0) - 10) end)
    V.err = L('Хороший вечер. Близость +5.','A good evening. Closeness +5.')
  end)
  add(here and L('Подарок · $8, раз в неделю','A present · $8, once a week') or L('Письмо с подарком · $8','A letter and a present · $8'), function()
    if (q.gift or -9) > now() - 7 then V.err = L('Подарок уже был на этой неделе.','There was a present this week already.'); return end
    if p.cash < 8 then V.err = L('Нужно $8.','You need $8.'); return end
    App.tx(function() p.cash = p.cash - 8; q.gift, q.seen = now(), now(); q.love = clamp(q.love + 8, 0, 100) end)
    V.err = L('Близость +8.','Closeness +8.')
  end)
  if q.st == 1 then
    add(L('Жить вместе','Live together'), function()
      if not here or not home() then V.err = L('Нужно жильё в одном городе.','You need a home in the same town.'); return end
      if p.housing == 'rent' and Items.lease and Items.lease.kind == 'dorm' then V.err = L('В общежитии вдвоём не поселят.','A dormitory does not take couples.'); return end
      if q.love < 60 then V.err = L('Рано: нужна близость 60.','Too early: closeness 60 is needed.'); return end
      App.tx(function() q.st = 2; q.love = clamp(q.love + 6, 0, 100); V.log(L('Семья','Family'), q.n .. L(': теперь живём вместе.', ': we live together now.')) end)
    end)
  else
    if not here and home() then
      add(L('Позвать переехать сюда','Ask to move here'), function()
        if q.love < 50 then V.err = L('Нужна близость 50.','Closeness 50 is needed.'); return end
        if p.cash < 15 then V.err = L('Переезд стоит $15.','Moving costs $15.'); return end
        App.tx(function() p.cash = p.cash - 15; q.cid = W.S(V.hero); q.love = q.love - 5; q.seen = now(); V.log(L('Семья','Family'), L('Семья переехала в город ','The family moved to ') .. W.title(W.Cities()[q.cid]) .. '.') end)
      end)
    end
    if (q.f and true or false) ~= (p.sex == 2) then
      add(Fam.due and L('Ждём ребёнка','Expecting a child') or Fam.want and L('Хотим ребёнка: да','Want a child: yes') or L('Хотим ребёнка: нет','Want a child: no'), function()
        if Fam.due then V.err = L('Осталось недель: ','Weeks left: ') .. max(1, fl((Fam.due - now()) / 7)); return end
        App.tx(function() Fam.want = not Fam.want end)
      end)
    end
  end
  add(L('Расстаться','Part'), function()
    V.confirm(L('Расстаться?','Part?'), L('Вернуть это будет нельзя. Дети останутся с вами.','This cannot be undone. The children stay with you.'), function() App.tx(function() leave(L('расстались.','you parted.')) end); V.screen = 'family' end, L('Расстаться','Part'))
  end)
  return rows
end

local function drawFamily()
  local p = V.person
  V.header(L('Семья', 'Family'), Fam.gen > 1 and L('поколение ','generation ') .. Fam.gen or nil)
  local y, q = 72, Fam.p
  if q then
    V.card(8, y, 88, 94); V.Face.who(11, y + 5, 0.8, { name = q.n, fem = q.f or false, age = ageOf(q), cid = q.cid }, q.love >= 70 and 1 or q.love < 30 and 2 or nil)
    V.bold(106, y + 4, q.n .. ', ' .. ageOf(q), 360, 22)
    V.text(106, y + 34, T(ST[q.st]), 360, 17)
    V.text(106, y + 60, L('Близость ','Closeness ') .. q.love, 130, 17); V.box(240, y + 64, 226, 12); V.ink(242, y + 66, fl(222 * clamp(q.love, 0, 100) / 100), 8)
    y = y + 102
    for _, r in ipairs(partnerActions(p, q)) do V.btn(8, y, 464, 48, r[1], r[2]); y = y + 54 end
  else
    y = V.wrap(L('Пары пока нет. Когда доверие достигнет 45, в разговоре с человеком появится «Позвать на свидание».', 'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'), y, 444, 24) + 8
  end
  V.line(14, y + 2, 466, y + 2); y = y + 10
  local n = #Fam.kids
  local per = max(1, fl((570 - y) / 56))
  local a, b = V.pager(650, n, min(per, 5))
  for i = a, b do
    local k = Fam.kids[i]
    V.card(8, y, 464, 50, function() Fam.sel = i; V.screen = 'kid' end)
    V.Face.draw(12, y + 2, 0.41, V.Face.kid(k), Fam.kidAge(k))
    V.bold(62, y + 13, k.n .. ', ' .. Fam.kidAge(k), 146, 20)
    V.text(210, y + 15, k.away and L('живёт отдельно','lives apart') or L('дома','at home'), 130, 16)
    V.box(346, y + 18, 90, 12); V.ink(348, y + 20, fl(86 * k.bond / 100), 8)
    V.bold(446, y + 8, '›', 22, 28)
    y = y + 56
  end
  local kin = {}
  for _, k in ipairs(Fam.kin) do kin[#kin + 1] = k.n .. ' (' .. ageOf(k) .. ')' end
  if n == 0 then y = V.wrap(#kin > 0 and L('Родители: ','Parents: ') .. table.concat(kin, ', ') .. '.' or L('Родителей уже нет.','Your parents are gone.'), y, 444, 22) + 4 end
  local t = W.city(V.hero)
  if t and (t.class or 1) >= 2 and n < 5 and (home() and (p.housing == 'own' or (q and q.st >= 2))) then
    V.btn(8, min(y, 592), 464, 50, L('Взять ребёнка из приюта','Adopt a child'), function()
      if Fam.adoptDay and now() - Fam.adoptDay < 30 then V.err = L('В приют зовут не чаще раза в месяц.','The orphanage sees you once a month.'); return end
      local f = dice(2) == 1
      App.tx(function() Fam.adoptDay = now(); Scene.push('adopt', { n = freeName(f, dice(8)), f = f, m = 3 + dice(6) }) end)
      if Scene.q[1] then V.screen = 'scene' end
    end)
  end
  V.bottom(V.go('deals'))
end

local EDU = { {'учится дома','taught at home'}, {'ходит в школу','goes to school'}, {'училище','college'}, {'университет','university'} }
local function drawKid()
  local p, k = V.person, Fam.kids[Fam.sel]
  if not k then V.screen = 'family'; return end
  local a = Fam.kidAge(k)
  V.header(k.n .. ', ' .. a, (k.f and L('родилась ','born ') or L('родился ','born ')) .. string.format('%02d.%02d.%d', k.d or 1, k.m or 1, k.by))
  V.card(8, 68, 116, 128); V.Face.draw(12, 74, 1.08, V.Face.kid(k), a, k.bond >= 60 and 1 or k.bond < 25 and 2 or nil)
  V.text(136, 74, L('Близость ','Closeness ') .. k.bond .. '/100', 330, 18); V.box(136, 100, 330, 12); V.ink(138, 102, fl(326 * clamp(k.bond, 0, 100) / 100), 8)
  local y = V.wrapAt((a < 7 and L('Пока всё учение: ложка, лестница, слова.','For now the lessons are a spoon, stairs and words.') or L('Учёба: ','Education: ') .. T(EDU[k.edu or 1]) .. '.')
    .. (k.craft and ' ' .. L('Тянет к делу: ','Drawn to a trade: ') .. Hero.craftName(k.craft) .. '.' or '')
    .. L(' Если ваша жизнь закончится, можно продолжить игру за этого человека.',' If your life ends, you can go on playing as this person.'), 136, 124, 330, 24) + 16
  y = max(y, 212)
  if k.away then
    V.btn(8, y, 464, 62, L('Написать письмо · 30 мин','Write a letter · 30 min'), function()
      if (k.day or -9) > now() - 7 then V.err = L('Письмо уже в пути.','A letter is already on its way.'); return end
      if not V.Week.spend(30) then return end
      App.tx(function() k.day = now(); k.bond = clamp(k.bond + 4, 0, 100) end)
      V.err = L('Близость +4.','Closeness +4.')
    end)
  else
    local function with(mins, en, fn)
      return function()
        if not home() then V.err = L('Дети дома, а вы в дороге.','The children are at home and you are away.'); return end
        if k.day == now() then V.err = L('На сегодня хватит: спать пора.','Enough for today: bedtime.'); return end
        if p.energy < en + 5 then V.err = L('Не хватает бодрости.','Not enough energy.'); return end
        if not V.Week.spend(mins) then return end
        App.tx(function() k.day = now(); p.energy = p.energy - en; fn() end)
      end
    end
    V.btn(8, y, 464, 62, a < 10 and L('Играть · 1 ч','Play · 1 h') or L('Погулять и поговорить · 1 ч','Walk and talk · 1 h'), with(60, 4, function() k.bond = clamp(k.bond + 4, 0, 100); p.stress = max(0, (p.stress or 0) - 8); p.mood = clamp((p.mood or 60) + 6, 0, 100); V.err = L('Близость +4, нервы -8.','Closeness +4, stress -8.') end))
    if a >= 8 then
      V.btn(8, y + 70, 464, 62, L('Учить своему ремеслу · 2 ч','Teach your craft · 2 h'), with(120, 10, function()
        local top, lv = 8, 0
        for c, v in pairs(p.crafts or {}) do if v > lv then top, lv = c, v end end
        if k.craft ~= top then k.craft, k.lv = top, 0 end
        k.lv = min(max(5, fl(lv * 0.7)), (k.lv or 0) + 1); k.bond = clamp(k.bond + 2, 0, 100)
        V.err = Hero.craftName(top) .. ': ' .. k.lv .. '/100'
      end))
    end
  end
  V.bottom(V.go('family'))
end

local function drawHeir()
  local p = V.person
  if not p or p.alive then V.screen = 'place'; return end
  V.header(L('Кто продолжит', 'Who goes on'))
  local y = V.wrap(L('Дом, дело и вещи останутся семье, деньги за вычетом похорон тоже. Долги, должность и место на работе уйдут вместе с прошлой жизнью. Если ребёнок мал, пройдут годы, пока ему не исполнится 16.',
    'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'), 92, 444, 26) + 14
  for n, i in ipairs(Fam.heirs()) do
    if n <= 5 then
      local k = Fam.kids[i]
      V.card(8, y, 464, 70, function() Fam.continueAs(i) end)
      V.bold(20, y + 9, k.n .. ', ' .. Fam.kidAge(k), 400, 22)
      V.text(20, y + 40, T(EDU[k.edu or 1]) .. (k.craft and ' · ' .. Hero.craftName(k.craft) or '') .. L(' · близость ',' · closeness ') .. k.bond, 410, 17)
      V.bold(446, y + 18, '›', 22, 28)
      y = y + 78
    end
  end
  V.btn(8, 706, 464, 58, L('Назад','Back'), V.go('bio_end'))
end

local function reset()
  Fam.p, Fam.kids, Fam.kin, Fam.want, Fam.due, Fam.gap, Fam.gen, Fam.sel, Fam.last, Fam.adoptDay, Fam.mon = nil, {}, {}, false, nil, 20, 1, 1, nil, nil, nil
end
-- Parents of a new hero: alive if the years allow it
function Fam.begin(p)
  reset()
  Scene.rng = 1 + (V.seed * 7 + 11) % 99991
  if p.noKin then return end
  local age = Hero.age(p)
  for i, f in ipairs({ true, false }) do
    local a = age + 19 + dice(14)
    if a < 78 and not (p.noDad and not f) then Fam.kin[#Fam.kin + 1] = { n = f and L('Мама','Mother') or L('Отец','Father'), f = f, by = V.year - a } end
  end
end

App.reg('family', {
  reset = reset,
  week_end = week,
  day_step = function(p)
    local m = V.current()
    if Fam.mon ~= m then if Fam.mon then month(p) end; Fam.mon = m end
  end,
  extra = function() return { p = Fam.p, k = Fam.kids, o = Fam.kin, w = Fam.want, d = Fam.due, g = Fam.gap, n = Fam.gen, l = Fam.last, a = Fam.adoptDay, m = Fam.mon } end,
  setExtra = function(x)
    reset()
    Fam.p, Fam.kids, Fam.kin, Fam.want, Fam.due = x.p, x.k or {}, x.o or {}, x.w or false, x.d
    Fam.gap, Fam.gen, Fam.last, Fam.adoptDay, Fam.mon = x.g or (V.elapsed or 0) + 20, x.n or 1, x.l, x.a, x.m
    if not x.o and V.person and (V.elapsed or 0) > 0 then Fam.begin(V.person) end -- a life saved before 2.7
  end,
  deal_cards = function(cards)
    local q, n = Fam.p, #small()
    cards[#cards + 1] = { L('Семья: ','Family: ') .. (q and q.n .. (n > 0 and L(', детей дома: ',', children at home: ') .. n or '') or n > 0 and L('детей дома: ','children at home: ') .. n or #Fam.kin > 0 and L('родители','parents') or L('пока никого','nobody yet')), V.go('family') }
  end,
  screens = { family = drawFamily, kid = drawKid, heir = drawHeir },
})
