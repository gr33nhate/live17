-- The hero as the world sees him: one profile that rules and pages read, as in a role-playing game.
--  * Self.tags(h): what the hero is now: rich, poor, worker, clerk, boss, mayor, owner, tenant, homeless, educated,
--    famous, notorious, record, foreign, veteran, lame, blind, deaf, maimed, sick, old, young, woman, married, parent,
--    and the qualities strong, sharp, charming, lucky (and their opposites weak, slow, plain, unlucky). Hidden ones too:
--    the trail of deeds (below) and the character's traits of 82_body (te_*).
--  * Self.regard(t): how people of a town meet the hero, -3..3: money and post, schooling, fame, a record, being a
--    stranger, looks and cleanliness, charm, a body the times look down on. The rich are met politely, the labourer
--    coldly; everything a person grants (hiring, friendship, fame, the bank, the court) leans on it.
--  * The trail: Self.mark('honest' | 'crook' | 'kind' | 'cruel' | 'brave' | 'coward' | 'generous' | 'greedy', n).
--    What the hero chose stays; events and people read it.
--  * Self.match(rule) and Self.weight(rule): a short rule over the profile, as data: 'poor !home age>=40 trail.crook>=2'.
--  * Self.choose(list, kind): the one way to pick an event: each candidate weighed by its rule in AFF (below), so the
--    same deck falls differently on a beggar and a banker.
-- State: h.trail = { [mark] = n }.
local S = Sim
local L, F, Hero, Town = S.L, S.F, S.Hero, S.Town
local clamp, min, max = S.clamp, math.min, math.max
local Self = {}
S.Self = Self

-- ------------------------------------------------------------------ the trail of deeds
local OPP = { honest = 'crook', crook = 'honest', kind = 'cruel', cruel = 'kind', brave = 'coward', coward = 'brave', generous = 'greedy', greedy = 'generous' }
function Self.mark(k, n)
  local h = S.st and S.st.hero
  if not h or not OPP[k] then return end
  h.trail = h.trail or {}
  h.trail[k] = (h.trail[k] or 0) + (n or 1)
  -- a bad deed is remembered where it was done: far from there nobody has heard of it (regardParts)
  if (k == 'crook' or k == 'cruel') and (n or 1) > 0 then h.shame = h.town end
end
-- the good deeds, the kind and the generous, less their opposites
function Self.good() return Self.trail('kind') + Self.trail('generous') end
-- a town far from the one where the hero's name was spoiled: another country, or ten hexes (50 km) and more away
local FAR = 10
function Self.far(town)
  local h = S.st.hero
  local o = h.shame and S.st.towns[h.shame]
  if not (o and town) then return h.shame ~= nil end
  if S.W.natOf(o) ~= S.W.natOf(town) then return true end
  return S.W.dist(o.cells[1], town.cells[1]) >= FAR
end
-- how long the hero has lived in his town: the day he came is kept each night
S.on('night', function()
  local h = S.st and S.st.hero
  if h and not h.dead and not (h.arr and h.arr[1] == h.town) then h.arr = { h.town, S.st.day } end
end)
-- the leaning of a pair, the deed minus its opposite
function Self.trail(k) local t = S.st.hero.trail or {}; return (t[k] or 0) - (t[OPP[k]] or 0) end

-- ------------------------------------------------------------------ the class: money and post
-- Everything the hero owns, as one list: { kind, value in cents, town, plot }. Kinds: 'home' (lives there),
-- 'house' (another building), 'plot' (bare land), 'biz' (a business of his), 'car', 'paper' (securities), 'bank',
-- 'cash'. Debts stand apart (84_money)
function Self.assets(h)
  h = h or S.st.hero
  local out = { { 'cash', h.cash }, { 'bank', h.bank } }
  for _, t in pairs(S.st.towns) do
    if t.plots then
      for i = 1, #t.plots do
        if t.plots[i] >> 16 & 3 == 2 then
          local k = Town.at(t, i)
          local kind = h.home and h.home.own and h.home.town == t.id and h.home.plot == i and 'home'
            or S.Biz and S.Biz.of and S.Biz.of(t, i) and 'biz' or k and 'house' or 'plot'
          out[#out + 1] = { kind, Town.price(t, i), t.id, i }
        end
      end
    end
  end
  if S.Things and S.Things.worth then local v, n = S.Things.worth(); if n > 0 then out[#out + 1] = { 'car', v } end end
  if S.Money and S.Money.papers then local v = S.Money.papers(); if v > 0 then out[#out + 1] = { 'paper', v } end end
  return out
end
-- wealth in dollars of the first day: all the hero owns
local function wealth(h)
  local w = 0
  for _, a in ipairs(Self.assets(h)) do w = w + a[2] end
  local px = S.st.px or 10000
  return w // 100 * 10000 // px
end
Self.wealth = wealth
-- 1 destitute, 2 poor, 3 plain folk, 4 well-off, 5 rich
local wc = {}
function Self.class(h)
  h = h or S.st.hero
  -- the list of what he owns walks every plot of the land: once a day, or when the purse changes
  if wc.day ~= S.st.day or wc.cash ~= h.cash or wc.bank ~= h.bank or wc.h ~= h then wc.day, wc.cash, wc.bank, wc.h, wc.w = S.st.day, h.cash, h.bank, h, wealth(h) end
  local w = wc.w
  return w < 20 and 1 or w < 150 and 2 or w < 2000 and 3 or w < 10000 and 4 or 5
end

-- ------------------------------------------------------------------ the tags
local cache = { day = -1 }
function Self.tags(h)
  h = h or S.st.hero
  local st = S.st
  if cache.day == st.day and cache.h == h and cache.cash == h.cash then return cache.t end
  local t, BP = {}, S.BodyParts
  local cl = Self.class(h)
  t.destitute, t.poor, t.rich, t.wealthy = cl == 1, cl <= 2, cl == 5, cl >= 4
  local job = h.job
  t.jobless = not Hero.works(h)
  t.worker = job and job.tier == 1 or false
  t.clerk = job and job.tier == 2 or false
  t.boss = job and job.tier >= 3 or false
  t.mayor = st.civ and st.civ.of ~= nil or false
  t.owner = h.home and h.home.own or false
  t.tenant = h.home and not h.home.own and not h.home.kin or false
  t.homeless = not h.home
  t.educated = (h.edu or 0) >= 2
  t.unschooled = (h.edu or 0) == 0
  local fm = h.fame and h.fame[h.town] or 0
  t.famous, t.unknown, t.notorious = fm >= 50, fm < 10 and fm > -10, fm <= -30
  local tr = h.traits or {}
  t.record, t.foreign, t.veteran, t.scarred, t.shell = tr.record and true or false, tr.foreign and true or false, (st.mil and st.mil.vet) and true or false, tr.scar and true or false, tr.shell and true or false
  if BP then
    t.lame = BP.works(h, 'legs') >= 1
    t.blind = BP.get(h, 'eyes') >= 3
    t.deaf = BP.works(h, 'ears') >= 2
    t.maimed = BP.marked(h)
  end
  t.sick = h.ill ~= nil or h.inj ~= nil
  t.indebted = S.Money and S.Money.owed and S.Money.owed() > 0 or false
  local a = Hero.age()
  t.young, t.old = a < 25, a >= 60
  t.woman = h.sex == 2
  local married, kids = false, false
  for _, p in ipairs(h.pp or {}) do if p.mate then married = true end end
  kids = st.fam and st.fam.kids and #st.fam.kids > 0 or false
  t.married, t.parent = married, kids
  local q = Hero.q
  t.strong, t.weak = q(1) >= 2, q(1) <= -2
  t.sharp, t.slow = q(4) >= 2, q(4) <= -2
  t.charming, t.plain = q(5) >= 2, q(5) <= -2
  t.lucky, t.unlucky = q(6) >= 2, q(6) <= -2
  t.dirty = (h.clean or 50) < 30
  t.dressed = (h.dress or 0) > 50
  -- the leaning of the trail, as tags: honest or crook, kind or cruel, brave or coward, generous or greedy
  for _, k in ipairs({ 'honest', 'kind', 'brave', 'generous' }) do
    local v = Self.trail(k)
    t[k], t[OPP[k]] = v >= 2, v <= -2
  end
  -- the character of 82_body: te_thrift, te_brave...
  local tm = h.tm and h.tm.have
  if tm then for k in pairs(tm) do t['te_' .. k] = true end end
  cache.day, cache.h, cache.cash, cache.t = st.day, h, h.cash, t
  return t
end
function Self.is(tag) return Self.tags()[tag] and true or false end
function Self.touch() cache.day = -1; wc.day = -1 end
-- a new or loaded life drops the old hero from the caches at once
local function forget() cache.day, cache.h, cache.t = -1, nil, nil; wc.day, wc.h = -1, nil end
S.on('begin', forget); S.on('load', forget)

-- ------------------------------------------------------------------ how people meet the hero

-- the parts of the regard, for the page that explains it: { points, why }
function Self.regardParts(town)
  local h = S.st.hero
  local t = Self.tags(h)
  local out = {}
  local function add(n, w) if n ~= 0 then out[#out + 1] = { n, w } end end
  local cl = Self.class(h)
  -- the young are forgiven an empty purse and the want of a post; past 25 they count in full
  local young = Hero.age() < 25
  add(cl == 1 and (young and -1 or -2) or cl == 2 and (young and 0 or -1) or cl == 4 and 1 or cl == 5 and 2 or 0, L('деньги', 'money'))
  add(t.mayor and 2 or t.boss and 1 or t.worker and -1 or (t.jobless and not young and cl <= 2) and -1 or 0, L('положение', 'position'))
  add((h.edu or 0) >= 3 and 1 or 0, L('образование', 'schooling'))
  local fm = town and h.fame and h.fame[town.id] or 0
  add(fm >= 80 and 2 or fm >= 50 and 1 or fm <= -30 and -2 or fm <= -10 and -1 or 0, L('слава в городе', 'name in town'))
  -- a record weighs less far from the court, or long after it with good deeds since: then only the papers tell it
  local far, good = Self.far(town), Self.good()
  local old = (h.traits or {}).recDay and S.st.day - h.traits.recDay >= 5 * 336 and good >= 3
  add(t.record and ((far or old) and -1 or -2) or 0, (far or old) and L('судимость, давняя или далёкая', 'a record, old or far away') or L('судимость', 'a record'))
  add(t.foreign and -1 or 0, L('чужак', 'a stranger'))
  add((t.dirty and -1 or 0) + (t.dressed and 1 or 0) + (t.scarred and -1 or 0), L('вид', 'looks'))
  add(t.charming and 1 or t.plain and -1 or 0, L('обаяние', 'charm'))
  add((t.blind or t.maimed) and cl <= 3 and -1 or 0, L('увечье', 'a maimed body'))
  add(t.honest and 1 or t.crook and not far and -1 or 0, L('молва о честности', 'word of honesty'))
  -- the slow ways of plain people: ten years in one town, and many good deeds
  add(town and h.arr and h.arr[1] == town.id and S.st.day - h.arr[2] >= 10 * 336 and 1 or 0, L('свой человек: десять лет в городе', 'one of us: ten years in town'))
  add(good >= 6 and 1 or 0, L('добрые дела', 'good deeds'))
  return out
end
function Self.regard(town)
  local n = 0
  for _, p in ipairs(Self.regardParts(town or Hero.town())) do n = n + p[1] end
  return clamp(n, -3, 3)
end
function Self.meetWord(r)
  local i = clamp(r, -3, 3) + 4
  return (L('с презрением|холодно|сдержанно|ровно|приветливо|учтиво|с почтением', 'with contempt|coldly|reservedly|evenly|kindly|politely|with deference')):match(('[^|]*|'):rep(i - 1) .. '([^|]*)')
end
-- a share that leans on the regard: per cent of a gain, 100 at zero (from 55 at -3 to 145 at +3)
function Self.lean(town) return 100 + Self.regard(town) * 15 end

-- ------------------------------------------------------------------ fame: one way, for every module
-- a good name grows as the town lets it: the labourer is noticed less than the gentleman; a bad name spreads alike
function Self.fame(id, n)
  local h = S.st.hero
  h.fame = h.fame or {}
  local t = S.st.towns[id]
  if n > 0 and t then n = max(1, n * Self.lean(t) // 100) end
  h.fame[id] = clamp((h.fame[id] or 0) + n, -100, 100)
  Self.touch()
  return h.fame[id]
end

-- ------------------------------------------------------------------ rules over the profile
-- a term: tag, !tag, or key op number (age, regard, class, fame, edu, tier, cash in dollars of the first day,
-- trail.honest..., s1..s6 the qualities); terms are joined by spaces, all must hold
local function value(k, h)
  if k == 'age' then return Hero.age() elseif k == 'regard' then return Self.regard()
  elseif k == 'class' then return Self.class(h) elseif k == 'fame' then return h.fame and h.fame[h.town] or 0
  elseif k == 'edu' then return h.edu or 0 elseif k == 'tier' then return h.job and h.job.tier or 0
  elseif k == 'cash' then Self.class(h); return wc.w
  elseif k:sub(1, 6) == 'trail.' then return Self.trail(k:sub(7))
  elseif k:match('^s%d$') then return h.stats[tonumber(k:sub(2))] or 0 end
  return 0
end
local function term(s, h, t)
  local k, op, n = s:match('^([%w%.]+)([<>=]+)(%-?%d+)$')
  if k then
    local v, m = value(k, h), tonumber(n)
    if op == '>=' then return v >= m elseif op == '<=' then return v <= m elseif op == '>' then return v > m elseif op == '<' then return v < m end
    return v == m
  end
  if s:sub(1, 1) == '!' then return not t[s:sub(2)] end
  return t[s] and true or false
end
function Self.match(rule)
  if not rule or rule == '' then return true end
  local h = S.st.hero
  local t = Self.tags(h)
  for s in rule:gmatch('%S+') do if not term(s, h, t) then return false end end
  return true
end
-- a weight: 'poor:300 rich:30 !home:200' multiplies the base 100 by each part whose rule holds (rule before the
-- colon may join terms with '&')
function Self.weight(rule)
  if not rule or rule == '' then return 100 end
  local w = 100
  for part in rule:gmatch('%S+') do
    local cond, pct = part:match('^(.-):(%d+)$')
    if cond and Self.match((cond:gsub('&', ' '))) then w = w * tonumber(pct) // 100 end
  end
  return w
end

-- ------------------------------------------------------------------ the one way to pick an event
-- AFF[kind_id] or AFF[id]: the weight rule of a candidate. Written for the hero who would meet it more often
-- (kept in the data bank, not in code: the reader's memory is for code that runs)
local AFF = S.data({
  -- the dangers of the body (82_body)
  b_dog = 'homeless:300 poor:150 lame:150 rich:50', b_gas = 'tenant:150 old:150 owner:80', b_river = 'brave:250 young:150 coward:40 lame:40',
  b_mush = 'poor:200 rich:40', b_roof = 'owner:200 worker:150 homeless:40', b_bone = 'old:300 weak:150 young:50',
  -- a house of one's own (75_house)
  house_mice = 'poor:200 wealthy:60', house_wall = 'poor:150', house_leak = 'poor:150', house_guests = 'rich:200 famous:200 kind:150 greedy:50',
  house_lodger = 'wealthy:150', house_orchard = '',
  h_mice = 'poor:200 wealthy:60', h_wall = 'poor:150', h_leak = 'poor:150', h_guests = 'rich:200 famous:200 kind:150 greedy:50',
  -- what an acquaintance asks of the hero (77_talk, templates 1..6): money of the rich, a word of the boss, help of the kind
  req_1 = 'rich:250 generous:200 poor:40 greedy:50', req_2 = 'wealthy:200 kind:150', req_3 = 'kind:200 educated:150',
  req_4 = 'worker:150 strong:200', req_5 = 'boss:300 clerk:150', req_6 = 'record:200 crook:250 honest:40',
  -- a friend's offer (77_talk)
  pal_fish = 'worker:150 poor:150', pal_drink = 'worker:200 te_merry:200 rich:60', pal_blood = 'cruel:250 crook:200 kind:40 honest:40',
  pal_alibi = 'crook:300 honest:30', pal_money = 'rich:250 generous:200 greedy:60', pal_wed = 'charming:200 famous:150',
  pal_bet = 'te_risk:250 wealthy:150 te_thrift:40', pal_word = 'boss:200 famous:200 mayor:300', pal_home = 'owner:200',
  -- at work (83_work wk3 e1..e9): urgent order, a trainee, someone else's defect, an idea, late wages, a hurt mate,
  -- an inspection, a party, a new machine; and the posts above (j1..j4): in charge, a newcomer, a drawing, a jubilee
  wk_1 = 'strong:150 worker:150', wk_2 = 'kind:200 sharp:150', wk_3 = 'honest:200 crook:150', wk_4 = 'sharp:300 educated:150 slow:40',
  wk_5 = 'worker:250 poor:150 boss:30', wk_6 = 'worker:200 kind:150', wk_7 = 'boss:200 crook:200 honest:150', wk_8 = 'charming:200 te_merry:200 te_lone:50', wk_9 = 'sharp:200 young:150 old:60',
  wj_1 = 'boss:200 honest:150', wj_2 = 'kind:150', wj_3 = 'educated:200 sharp:150', wj_4 = 'famous:200 charming:150',
  -- a first clash (92_ties 3..8): put in charge over a rival at work, a till robbed before your eyes, the last bet
  -- of a night of cards, the rich man's nephew at the wheel, a shop across the road, a letter for your partner
  clash_3 = 'boss:150 sharp:150 educated:150', clash_4 = 'honest:250 brave:150 coward:60', clash_5 = 'te_risk:300 crook:200 wealthy:150 te_thrift:30',
  clash_6 = 'poor:150 honest:200 brave:150', clash_7 = 'wealthy:150', clash_8 = 'charming:200',
  -- what an enemy does (92_ties 10..21): talk, an anonymous letter, a search, the fine print, a cheaper rival, the best
  -- hand poached, a new owner, a paper missing, the elections, an auditor, an alley, a fire
  en_10 = 'famous:200 notorious:250', en_11 = 'worker:150 clerk:150', en_12 = 'record:300 crook:250 honest:50', en_13 = 'foreign:200 record:150 poor:150',
  en_14 = 'wealthy:150', en_15 = 'rich:150', en_16 = 'clerk:200', en_17 = 'foreign:250 unschooled:150 rich:60', en_18 = 'famous:150',
  en_19 = 'crook:300 honest:40', en_20 = 'cruel:200 weak:200 lame:150 strong:60', en_21 = 'owner:150 rich:150 notorious:150',
  -- the street (78_days): the pages of a state come only in that state
  s_blind = '!blind:0', s_lame = '!lame:0', s_deaf = '!deaf:0', s_rich = '!wealthy:0 rich:200', s_ball = '!rich:0 famous:200',
  s_bread = '!poor:0', s_shoes = '!poor:0 homeless:200', s_papers = '!foreign:0', s_record = '!record:0', s_trusted = '!honest:0',
  s_fence = '!crook:0 poor:150', s_seat = '!old:0',
  s_vet = '!veteran:0', s_scar = '!scarred:0', s_famous = '!famous:0', s_notor = '!notorious:0', s_letters = '!unschooled:0',
  s_lecture = '!educated:0', s_woman = '!woman:0', s_young = '!young:0', s_kids = '!parent:0', s_spouse = '!married:0',
  s_owed = '!indebted:0', s_night = '!homeless:0',
  d_wallet = 'poor:200 honest:150', d_old = 'kind:200 old:150', d_class = 'parent:250 educated:150', q_debtor = 'wealthy:250 poor:30',
  -- the swindles that come once (95_echo): a fire collection, a petition, a miracle cure, a lottery card, the door
  fk_fire = 'owner:200 kind:150', fk_sign = 'unschooled:250 educated:40', fk_med = 'sick:400 old:200 educated:50', fk_card = 'old:200 rich:150 sharp:30', fk_door = 'old:250 woman:150 sharp:40',
})
Self.AFF = AFF
function Self.choose(list, kind)
  if not list or #list == 0 then return nil end
  local sum, ws = 0, {}
  for i, id in ipairs(list) do
    local w = Self.weight(AFF:get(kind and kind .. '_' .. id or tostring(id)))
    ws[i] = w; sum = sum + w
  end
  if sum <= 0 then return list[S.rnd(#list)] end
  local r = S.rnd(sum)
  for i, w in ipairs(ws) do r = r - w; if r <= 0 then return list[i] end end
  return list[#list]
end

-- ------------------------------------------------------------------ what an act asks: one check
-- need = { body = 'drive' | 'heavy' | ..., edu = n, regard = least regard, rule = 'profile rule', why = pair }
-- An act (50_acts) that has a need is checked here before its own test
function Self.need(need)
  if not need then return end
  local h = S.st.hero
  if need.body and S.BodyParts then local no = S.BodyParts.able(h, need.body); if no then return no end end
  if need.edu and (h.edu or 0) < need.edu then return F(L('Нужно образование: {1}.', 'Schooling needed: {1}.'), S.T(S.K.edu[need.edu + 1])) end
  if need.regard and Self.regard() < need.regard then return need.why and S.T(need.why) or L('Здесь с вами разговаривать не станут.', 'They will not talk to you here.') end
  if need.rule and not Self.match(need.rule) then return need.why and S.T(need.why) or L('Вам это не подходит.', 'This is not for you.') end
end

-- ------------------------------------------------------------------ the trail from an answer
-- Every page answer is read here once it is pressed (73_scene): its words say what kind of deed it was. Lower-case
-- word starts, Russian and English; the first that fits wins
-- (each word is looked for at the start of a word of the answer; a trailing space asks for the whole word)
local READ = S.data({
  { 'honest', 'признаться|правду|вернуть|отказаться от конверта|честно', 'confess|the truth|give it back|return it|refuse the envelope|honestly' },
  { 'crook', 'риск суда|взятк|принять конверт|украсть|стащить|обмануть|подделать|купить тишину|угостить секретаря|присвоить', 'court risk|bribe|take the envelope|steal |cheat|forge|pocket it' },
  { 'cruel', 'стрелять|ударить|избить|ответить тем же|отомстить|выгнать', 'shoot|hit him|hit first|beat him|beat them|pay them back|revenge|throw out' },
  { 'generous', 'одолжить|пожертвовать|дать денег|поделиться|угостить всех|подарить', 'lend|donate|give money|share|buy everyone|give a present' },
  { 'greedy', 'отказать |не давать|оставить себе|ни копейки', 'refuse |not a penny|keep it' },
  { 'kind', 'помочь|помогать|утешить|навестить|выходить|заступиться|обучать', 'help|comfort|visit|stand up for|teach' },
  { 'brave', 'вмешаться|спасти|защитить|добровол|броситься', 'step in|rescue|defend|volunteer|dive in' },
  { 'coward', 'пройти мимо|промолчать|спрятаться|убежать|сделать вид', 'walk past|keep quiet|hide|run away|pretend' },
})
function Self.read(label)
  if type(label) ~= 'string' then return end
  local s = ' ' .. (S.lower and S.lower(label) or label:lower()) .. ' '
  for i = 1, READ.n do
    local r = READ:get(i)
    for w in (S.ru and r[2] or r[3]):gmatch('[^|]+') do if s:find(' ' .. w, 1, true) then Self.mark(r[1]); Self.touch(); return r[1] end end
  end
end

-- ------------------------------------------------------------------ what a page gives: one applier
-- Every module's page passes what it gives here; the module keeps only what is its own (a business, a friend of
-- the street, a prison). Keys (after o.as renames the module's own names):
--   health energy food mood clean stress (stress takes from mood): points; health and food stop above o.floor (15)
--   cash: in units of o.unit cents (old dollars); a gain comes from x.from or o.from (an account of the town:
--     'folk' by default, 'world' for the country), or from the country when the town has not got it; a loss goes
--     to x.to or o.to and never more than the purse
--   fame, skill (to o.top), stock, rations (two days each), rec, trust (o.who or the closest in town),
--   meds (a light illness shorter by o.meds days), cond (the hero's own home), stats { i, n, ... },
--   raise (per cent of the pay, for good), case { kind, fine in old dollars, days, due }, quit, mark, ail, body
-- Returns the parts said: strings and { pair, ' +n' }, as the diary wants them (Self.words makes a line of them),
-- and what each point really moved by: { health = n, ... }
local NAME = { health = {'здоровье','health'}, energy = {'бодрость','energy'}, food = {'сытость','food'}, mood = {'настроение','mood'},
  fame = {'известность','fame'}, skill = {'умение','skill'}, stock = {'запас еды','food in store'}, trust = {'близость','closeness'},
  cond = {'дом','house'}, clean = {'чистота','cleanliness'}, rec = {'есть рекомендация','a recommendation'} }
local function signed(n) return (n > 0 and ' +' or ' ') .. n end
function Self.apply(fx, o)
  o = o or {}
  local x = fx
  if o.as then x = {}; for k, v in pairs(fx) do x[o.as[k] or k] = v end end
  local st, h = S.st, S.st.hero
  local t = o.town or Hero.town()
  local parts = o.parts or {}
  local got = {}
  local function add(k, n) got[k] = n; if n ~= 0 then parts[#parts + 1] = { NAME[k], signed(n) } end end
  -- Paid choices are all-or-nothing. Validate before changing a plot, the purse or the trail.
  if x.price and h.cash < x.price then
    return nil, S.F(L('Не хватает денег: нужно {1}.', 'Not enough money: {1} needed.'), S.money(x.price))
  end
  if x.civicWork then
    local no = S.Civic.project(t, x.civicWork)
    if no then return nil, no end
  end
  if x.price then
    S.pay('hero', { t.id, 'gov' }, x.price, 'project')
    got.cash = -x.price
    parts[#parts + 1] = '-' .. S.money(x.price)
  end
  if x.itemId then S.Things.give(x.itemId) end
  local c = x.cash
  if c and c ~= 0 then
    local n = c * (o.unit or (S.Story and S.Story.RATE or 40))
    if n > 0 then
      local src = x.from or o.from or 'folk'
      local acc = src ~= 'world' and (t[src] or 0) >= n and { t.id, src } or 'world'
      S.pay(acc, 'hero', n, x.why or o.pay or 'scene')
    else
      n = -min(-n, h.cash)
      local dst = x.to or o.to or 'folk'
      if n < 0 then S.pay('hero', dst == 'world' and 'world' or { t.id, dst }, -n, x.why or o.pay or 'scene') end
    end
    got.cash = (got.cash or 0) + n
    if n ~= 0 then parts[#parts + 1] = (n > 0 and '+' or '-') .. S.money(math.abs(n)) end
  end
  -- the body: a page never kills, health and food stop above the line of danger
  local mood = (x.mood or 0) - (x.stress or 0)
  for _, k in ipairs({ 'health', 'energy', 'food', 'mood', 'clean' }) do
    local d = k == 'mood' and mood or x[k]
    if d and d ~= 0 then
      local was = h[k]
      if d < 0 and (k == 'health' or k == 'food') then d = -min(-d, max(0, was - (o.floor or 15))) end
      if d ~= 0 then Hero.fx({ [k] = d }, o.why) end
      add(k, h[k] - was)
    end
  end
  if x.skill and x.skill ~= 0 then
    local n = clamp(h.skill + x.skill, 0, max(h.skill, o.top or 100)) - h.skill
    h.skill = h.skill + n; add('skill', n)
  end
  local r = (x.stock or 0) + (x.rations or 0) * 2
  if r ~= 0 then local n = max(0, h.stock + r) - h.stock; h.stock = h.stock + n; add('stock', n) end
  if x.fame and x.fame ~= 0 then local was = h.fame and h.fame[t.id] or 0; add('fame', Self.fame(t.id, x.fame) - was) end
  if x.rec then h.hasRec = true; parts[#parts + 1] = { NAME.rec, '' } end
  if x.trust and x.trust ~= 0 then
    local who = o.who
    if not who then for _, p in ipairs(h.pp) do if p.town == t.id and not p.kin and (not who or p.rel > who.rel) then who = p end end end
    if who then local was = who.rel; who.rel = clamp(was + x.trust, 0, 100); who.last = st.day; add('trust', who.rel - was) end
  end
  if x.meds and h.ill and h.ill.sev == 1 then h.ill.len = h.ill.len - (o.meds or 3) end
  local hm = x.cond and x.cond ~= 0 and h.home
  if hm and hm.own then
    local ht = st.towns[hm.town]
    local p = ht.plots[hm.plot]
    local v = clamp(Town.condOf(p) + x.cond, 1, 10)
    if v ~= Town.condOf(p) then ht.plots[hm.plot] = Town.setCond(p, v); Town.touch(ht); add('cond', v - Town.condOf(p)) end
  end
  local q = x.stats
  if q then h.stats = h.stats or { 4, 4, 4, 4, 4, 4 }; for i = 1, #q, 2 do h.stats[q[i]] = clamp(h.stats[q[i]] + q[i + 1], 1, 9) end end
  if x.raise and h.job then
    local n = Hero.pay(st.towns[h.job.town], h.job.tier) * x.raise // 100
    h.job.plus = (h.job.plus or 0) + n
  end
  if x.case and S.Law then S.Law.open(t.id, x.case[1], x.case[2] * (S.Story and S.Story.RATE or 40), x.case[3], x.case[4]) end
  if x.quit and h.job then Hero.lose(type(x.quit) == 'table' and x.quit or { 'Вы ушли с работы.', 'You left your job.' }) end
  if x.mark then if type(x.mark) == 'table' then Self.mark(x.mark[1], x.mark[2]) else Self.mark(x.mark) end end
  if x.body and S.BodyParts then S.BodyParts.set(h, x.body[1], x.body[2]) end
  if x.ail and S.Body and S.Body.catch then S.Body.catch(x.ail, true) end
  Self.touch()
  return parts, got
end
-- the parts as words in this language: '(+$5, mood +3)'
function Self.words(parts)
  if not parts or #parts == 0 then return '' end
  local o = {}
  for i, p in ipairs(parts) do o[i] = type(p) == 'table' and S.T(p[1]) .. p[2] or p end
  return '(' .. table.concat(o, ', ') .. ')'
end
