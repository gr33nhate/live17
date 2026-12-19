-- Features a life gives (0.29.0): earned by what the hero has done and been through, never chosen. Each is a rule
-- over the profile (42_self) and a bonus to one kind of deed (the dom of a check, 43_rpg). The good ones stay for
-- life; the bad ones go when the hero changes (the rule stops holding), so a bad patch never locks a life for good.
-- Every feature has a price too: some deeds get easier, others harder.
-- State: h.perks = { [id] = the day it came }.
local S = Sim
local L, Self, Check = S.L, S.Self, S.Check
local Perks = {}
S.Perks = Perks
-- id, name, how it is earned, what it gives, the rule, the bonuses { dom, n, ... }, bad
Perks.LIST = S.data({
  { 'iron', {'Железные нервы','Nerves of steel'}, {'пережить несколько опасных случаев','live through several dangers'}, {'спокойнее в опасности','calmer in danger'}, 'n.danger>=4', { 'danger', 10 } },
  { 'gold', {'Золотые руки','Golden hands'}, {'стать мастером строительства или инженерии','master building or engineering'}, {'ремесло и стройка удаются, но к вам идут за даровой помощью','crafts and building go well, but people come for free help'}, 'sk.build>=55', { 'craft', 12, 'social', -2 } },
  { 'local', {'Свой человек','One of us'}, {'десять лет в одном городе и добрые дела','ten years in one town and good deeds'}, {'в городе вам помогают охотнее','the town helps you more readily'}, 'yrs>=10 trail.kind>=2', { 'social', 8 } },
  { 'deal', {'Деловая хватка','A head for business'}, {'стать специалистом в финансах и разбогатеть','become a finance specialist and grow well-off'}, {'выгоднее сделки; родня чаще просит денег','better deals; relatives ask for money more often'}, 'sk.money>=40 class>=4', { 'money', 12 } },
  { 'star', {'Любимец публики','Crowd favourite'}, {'большая слава и обаяние','great fame and charm'}, {'люди на вашей стороне, но о вас пишут всё','people take your side, but the papers write everything'}, 'fame>=60 s5>=6', { 'social', 10 } },
  { 'street', {'Уличная школа','Street school'}, {'прожить на улице два месяца','live on the street for two months'}, {'выживаете там, где другие пропадут','you survive where others go under'}, 'n.street>=8', { 'survive', 12, 'danger', 4 } },
  { 'mentor', {'Наставник','Mentor'}, {'выучить трёх человек','teach three people'}, {'ученики помнят вас','your pupils remember you'}, 'n.taught>=3', { 'social', 5, 'mind', 3 } },
  { 'kin', {'Семьянин','Family man'}, {'долгие годы в браке и с детьми','long years married with children'}, {'дома быстрее отходите, но тяжелее уезжать','home heals you faster, but leaving is harder'}, 'married parent n.famweeks>=150', { 'family', 12, 'survive', -3 } },
  { 'vet', {'Ветеран','Veteran'}, {'отслужить в армии','serve in the army'}, {'самообладание в опасности','composure in danger'}, 'veteran', { 'danger', 10, 'phys', 3 } },
  { 'word', {'Человек слова','A man of his word'}, {'много честных поступков','many honest deeds'}, {'вам верят; ложь даётся с трудом','people believe you; lying comes hard'}, 'trail.honest>=6', { 'social', 8, 'crime', -10 } },
  { 'self', {'Самоучка','Self-taught'}, {'стать специалистом без образования','become a specialist without schooling'}, {'сами учитесь быстрее','you learn faster on your own'}, 'unschooled skill>=60', { 'mind', 6 } },
  { 'second', {'Второй шанс','A second chance'}, {'подняться после разорения','rise again after ruin'}, {'кризисы переносите легче','crises hit you less'}, 'n.ruin>=1 class>=3', { 'money', 5, 'survive', 6 } },
  { 'bull', {'Богатырь','Strongman'}, {'большая сила и тяжёлая работа','great strength and heavy work'}, {'тяжёлое и опасное по плечу, а тонкая работа хуже','heavy and dangerous things suit you, fine work less'}, 's1>=7 n.ok>=10', { 'phys', 12, 'craft', -3 } },
  { 'healer', {'Лекарь','Healer'}, {'стать специалистом в медицине','become a specialist in medicine'}, {'лечите и спасаете лучше; зовут к больным ночью','you heal and save better; called to the sick at night'}, 'sk.med>=45', { 'med', 15 } },
  { 'sleuth', {'Сыщик','Sleuth'}, {'стать специалистом в расследованиях','become a specialist in investigation'}, {'видите то, что прячут','you see what is hidden'}, 'sk.probe>=45', { 'mind', 10 } },
  { 'orator', {'Оратор','Orator'}, {'стать специалистом в красноречии','become a specialist in eloquence'}, {'убеждаете людей и толпу','you sway people and crowds'}, 'sk.speech>=45', { 'social', 10 } },
  { 'luck', {'Счастливчик','Lucky devil'}, {'три блестящих удачи','three brilliant strokes'}, {'чуть везёт во всём','a little luck in everything'}, 'n.crit>=3', { 'danger', 3, 'social', 3, 'money', 3, 'phys', 3, 'mind', 3 } },
  { 'hero', {'Спаситель','Rescuer'}, {'спасти человека','save a life'}, {'вас уважают; зовут на помощь первым','you are respected; first to be called for help'}, 'n.saved>=1', { 'danger', 5, 'social', 5 } },
  { 'kindly', {'Добросердечный','Kind-hearted'}, {'много добрых поступков','many kind deeds'}, {'вам доверяют; мошенники тоже это знают','people trust you; so do swindlers know it'}, 'trail.kind>=6', { 'social', 8, 'money', -5 } },
  { 'toil', {'Трудоголик','Workaholic'}, {'много трудиться','work hard and long'}, {'быстрее растёте на работе, но устаёте и ссоритесь дома','you rise faster at work, but tire and quarrel at home'}, 'trail.diligent>=6', { 'work', 12, 'family', -8 } },
  { 'cool', {'Хладнокровный','Cool-headed'}, {'смелость и ясный ум','courage and a clear head'}, {'не теряетесь в опасности, но с людьми холодны','you keep your head in danger, but are cold with people'}, 'trail.brave>=3 s4>=6', { 'danger', 10, 'social', -4 } },
  { 'risk', {'Авантюрист','Adventurer'}, {'много рисковать','take many risks'}, {'находите необычные выходы, но и попадаете в беду','you find odd ways out, and trouble'}, 'trail.reckless>=5', { 'danger', 6, 'money', -4 } },
  { 'thrift', {'Бережливый','Thrifty'}, {'беречь деньги','save money'}, {'тратите меньше; родня обижается','you spend less; family takes offence'}, 'te_thrift', { 'money', 8, 'family', -4 } },
  { 'firm', {'Принципиальный','A man of principle'}, {'честность и смелость','honesty and courage'}, {'честные люди за вас, компромиссы не даются','honest people back you, compromise comes hard'}, 'trail.honest>=4 trail.brave>=2', { 'social', 5, 'money', -5 } },
  { 'climb', {'Карьерист','Careerist'}, {'дважды получить повышение','win promotion twice'}, {'быстрее растёте; коллеги завидуют','you rise faster; colleagues envy you'}, 'n.promo>=2', { 'work', 10, 'social', -4 } },
  { 'calm', {'Стойкий','Steadfast'}, {'пережить три тяжёлых времени','come through three hard times'}, {'беды переносите легче','troubles weigh less'}, 'n.crisis>=3', { 'survive', 8, 'family', 4 } },
  { 'book', {'Книжник','Bookworm'}, {'прочесть десять книг','read ten books'}, {'ум и знания, но слабее в драке','wits and learning, weaker in a fight'}, 'n.read>=10', { 'mind', 10, 'phys', -3 } },
  { 'boss', {'Хозяин','Born boss'}, {'долго руководить людьми','manage people for long'}, {'вас слушают; подчинённые побаиваются','people obey; staff fear you a little'}, 'sk.manage>=40', { 'work', 8, 'social', 3 } },
  { 'old', {'Крепкий старик','Hale old age'}, {'дожить до семидесяти бодрым','reach seventy in good shape'}, {'возраст мешает меньше','age hinders less'}, 'age>=70 s2>=5', { 'phys', 5, 'survive', 5 } },
  -- the bad ones: they go when the hero changes
  { 'shady', {'Дурная слава','A bad name'}, {'много обманывать','cheat a lot'}, {'преступный мир свой, честные люди сторонятся','the underworld is yours, honest folk keep away'}, 'trail.crook>=6', { 'crime', 12, 'social', -10 }, 1 },
  { 'brute', {'Грубиян','Brute'}, {'жестокие поступки','cruel deeds'}, {'вас боятся, но не любят','people fear you, but do not like you'}, 'trail.cruel>=4', { 'phys', 6, 'social', -8, 'family', -6 }, 1 },
  { 'craven', {'Трус','Coward'}, {'трусливые поступки','cowardly deeds'}, {'опасное даётся хуже','danger goes worse'}, 'trail.brave<=-4', { 'danger', -12 }, 1 },
  { 'miser', {'Скряга','Miser'}, {'жадность','greed'}, {'деньги копятся, люди отворачиваются','money piles up, people turn away'}, 'trail.generous<=-4', { 'money', 6, 'social', -8 }, 1 },
  { 'idle', {'Лентяй','Idler'}, {'лень на работе','idleness at work'}, {'на работе хуже','work goes worse'}, 'trail.diligent<=-4', { 'work', -12 }, 1 },
  { 'liar', {'Ненадёжный','Unreliable'}, {'предавать знакомых','betray people'}, {'вам не верят','people do not believe you'}, 'trail.loyal<=-3', { 'social', -12 }, 1 },
  { 'worn', {'Надломленный','Worn down'}, {'много неудач подряд','many failures in a row'}, {'всё даётся тяжелее, пока не придёт удача','everything is harder until luck turns'}, 'n.slump>=6', { 'danger', -5, 'social', -5, 'work', -5 }, 1 },
})
function Perks.has(id) local p = S.st and S.st.hero and S.st.hero.perks; return p and p[id] ~= nil end
-- the sum of the features' bonuses to a kind of deed
function Perks.bonus(dom)
  local h = S.st.hero
  if not h.perks then return 0 end
  local n = 0
  for i = 1, Perks.LIST.n do
    local e = Perks.LIST:get(i)
    if h.perks[e[1]] then
      local b = e[6]
      for j = 1, #b, 2 do if b[j] == dom then n = n + b[j + 1] end end
    end
  end
  return n
end
-- once a week: what the life has earned, and the bad features the hero has outgrown
function Perks.week()
  local st = S.st
  local h = st.hero
  if not h or h.dead then return end
  h.perks = h.perks or {}
  -- married life counts in weeks; a run of failures in a row, which a success breaks
  if Self.is('married') then Check.cnt('famweeks') end
  for i = 1, Perks.LIST.n do
    local e = Perks.LIST:get(i)
    local have, holds = h.perks[e[1]], Self.match(e[5])
    if not have and holds then
      h.perks[e[1]] = st.day
      Self.touch()
      if S.Press then S.Press.note('life', e[7] and { 'Появилась дурная черта: «{1}». {2}.', 'A bad feature has appeared: "{1}". {2}.' } or { 'Новая особенность: «{1}». {2}.', 'A new feature: "{1}". {2}.' }, 0, e[2], e[4]) end
    elseif have and e[7] and not holds then
      h.perks[e[1]] = nil
      Self.touch()
      if S.Press then S.Press.note('life', { 'Вы избавились от черты «{1}».', 'You are rid of the feature "{1}".' }, 0, e[2]) end
    end
  end
end
S.on('week', Perks.week)
-- a failure starts a slump and a success ends it
local roll0 = Check.roll
function Check.roll(c, key)
  local res, n, parts = roll0(c, key)
  local h = S.st.hero
  h.cnt = h.cnt or {}
  if res >= 1 then h.cnt.slump = 0 elseif res <= -1 then h.cnt.slump = (h.cnt.slump or 0) + 1 end
  return res, n, parts
end
-- ruin and rising again: a fall from plain folk to destitution is counted, and the hard times that were lived through
local was
S.on('week', function()
  local h = S.st.hero
  if not h or h.dead then return end
  local cl = Self.class(h)
  if was and was >= 3 and cl == 1 then Check.cnt('ruin'); Check.cnt('crisis') end
  if (h.health or 100) < 25 and S.st.day - (h.crisisDay or -999) > 336 then h.crisisDay = S.st.day; Check.cnt('crisis') end
  was = cl
end)
S.on('begin', function() was = nil end); S.on('load', function() was = nil end)
-- work: a month of many shifts is diligence, a month of few shifts on a post is idleness
S.on('week', function()
  local st = S.st
  local h = st.hero
  if not h or h.dead or st.day % 28 >= 7 then return end
  local s0 = h.cnt and h.cnt.sh0
  if s0 and h.job then
    local n = (h.shifts or 0) - s0
    if n >= 22 then Self.mark('diligent') elseif n < 8 then Self.mark('lazy') end
  end
  h.cnt = h.cnt or {}
  h.cnt.sh0 = h.shifts or 0
end)
