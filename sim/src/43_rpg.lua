-- The role-playing core (0.29.0): one check for every risky choice, the qualities that grow out of a life, and the
-- general skills learnt by practice, books and a teacher.
--  * Check.odds(c) -> per cent of reaching the goal and the reasons { { pair, n } }. c = {
--      s = { primary, secondary } stats: 1..6 the qualities of birth, 7..13 the grown ones (Check.SEC);
--      sk = a general skill (SK) or 'job' (the skill of the trade); d = difficulty, 0 is fair; dom = what kind of
--      deed it is, for the features (44_perks); g = a group whose regard helps (47_rep); p = a person who helps;
--      body = the part it needs ('arms', 'legs', 'eyes') }
--  * Check.roll(c, key) -> 2 brilliant, 1 success, 0 success at a price, -1 failure, -2 a disaster; and the odds.
--    One draw decides both the result and its degree, so the shown chance is exactly the chance of reaching the goal.
--    The draw is a hash of the world, the day and the key: it spends no chance of the world, and opening the same
--    page again after a load gives the same result.
--  * Check.word(n): the chance in words. The player is never shown a number (the owner's rule).
-- State: h.sk = { [skill] = 0..100 }, h.cnt = { [counter] = n } (what a life has been through, for the features).
local S = Sim
local L, Hero, Self = S.L, S.Hero, S.Self
local clamp, min, max = S.clamp, math.min, math.max
local Check = {}
S.Check = Check

-- ------------------------------------------------------------------ counters of a life
function Check.cnt(k, n)
  local h = S.st.hero
  h.cnt = h.cnt or {}
  h.cnt[k] = (h.cnt[k] or 0) + (n or 1)
  return h.cnt[k]
end
function Check.n(k) local c = S.st.hero.cnt; return c and c[k] or 0 end

-- ------------------------------------------------------------------ general skills
-- id, name, the kinds of buildings where the work itself teaches it
Check.SK = {
  { 'talk', {'Переговоры','Negotiation'}, 'market shop store bank offices townhall' },
  { 'trade', {'Торговля','Trade'}, 'market shop store inn' },
  { 'lead', {'Лидерство','Leadership'}, '' },
  { 'med', {'Медицина','Medicine'}, 'clinic hospital pharmacy' },
  { 'surv', {'Выживание','Survival'}, 'farm fishery sawmill' },
  { 'fight', {'Самооборона','Self-defence'}, 'police' },
  { 'shoot', {'Стрельба','Shooting'}, 'police' },
  { 'sneak', {'Скрытность','Stealth'}, '' },
  { 'probe', {'Расследование','Investigation'}, 'police court paper' },
  { 'speech', {'Красноречие','Eloquence'}, 'theatre club paper court school' },
  { 'money', {'Финансы','Finance'}, 'bank offices' },
  { 'manage', {'Управление людьми','Managing people'}, '' },
  { 'build', {'Строительство','Building'}, 'workshop sawmill' },
  { 'cook', {'Кулинария','Cooking'}, 'tavern cafe restaurant inn' },
  { 'drive', {'Вождение','Driving'}, 'depot station port' },
  { 'teach', {'Педагогика','Teaching'}, 'school college university library' },
  { 'mind', {'Психология','Psychology'}, 'hospital church' },
  { 'law', {'Право','Law'}, 'court townhall police' },
  { 'eng', {'Инженерия','Engineering'}, 'factory plant mine workshop fire' },
}
Check.SKBY = {}
for i, s in ipairs(Check.SK) do Check.SKBY[s[1]] = i end
function Check.sk(id) local t = S.st.hero.sk; return t and t[id] or 0 end
-- what practice alone can reach; a schooling and a teacher go higher (Check.learn)
function Check.cap(how)
  local h = S.st.hero
  local base = how == 'teacher' and 80 or how == 'book' and 65 or 45
  return min(100, base + (h.edu or 0) * 5 + Hero.q(4) * 2)
end
-- a skill grows by n, up to the cap of the way it is learnt; the higher it is the slower it grows
function Check.learn(id, n, how)
  local h = S.st.hero
  if not Check.SKBY[id] then return 0 end
  h.sk = h.sk or {}
  local v, cap = h.sk[id] or 0, Check.cap(how)
  if v >= cap then return 0 end
  n = max(1, n * (120 - v) // 120)
  h.sk[id] = min(cap, v + n)
  if S.Self then S.Self.touch() end
  return h.sk[id] - v
end
local LVL = { {'новичок','novice'}, {'ученик','apprentice'}, {'специалист','specialist'}, {'мастер','master'}, {'эксперт','expert'}, {'выдающийся мастер','virtuoso'} }
function Check.level(v) return S.T(LVL[v >= 95 and 6 or v >= 80 and 5 or v >= 60 and 4 or v >= 40 and 3 or v >= 20 and 2 or 1]) end
-- the work of a month teaches what the building does; a chief learns to lead and to manage
S.on('week', function()
  local st = S.st
  local h = st.hero
  if not h or h.dead or st.day % 28 >= 7 then return end
  local j = h.job
  local t = j and st.towns[j.town]
  local k = t and S.Town.at(t, j.plot)
  if k then
    for _, s in ipairs(Check.SK) do if (' ' .. s[3] .. ' '):find(' ' .. k.id .. ' ', 1, true) then Check.learn(s[1], 2) end end
    if j.tier >= 3 then Check.learn('lead', 2); Check.learn('manage', 2) end
  end
  if not h.home then Check.learn('surv', 2); Check.cnt('street') end
  if h.car or h.cars then Check.learn('drive', 1) end
end)

-- ------------------------------------------------------------------ the grown qualities
-- the same scale as Hero.q: -3..5, and 0 is an ordinary person
Check.SEC = {
  {'Сила воли','Willpower'}, {'Самообладание','Composure'}, {'Наблюдательность','Observation'}, {'Дисциплина','Discipline'},
  {'Авторитет','Authority'}, {'Жизненный опыт','Experience'}, {'Стойкость','Resilience'},
}
function Check.q(i)
  if i <= 6 then return Hero.q(i) end
  local h, q, tr = S.st.hero, Hero.q, Self.trail
  local age = Hero.age()
  local pk = S.Perks and S.Perks.has or function() return false end
  local v
  if i == 7 then v = (q(4) + q(2)) // 2 + tr('brave') // 3 + tr('diligent') // 4
  elseif i == 8 then v = (q(2) + q(5)) // 2 + (age >= 35 and 1 or 0) + (Self.is('veteran') and 1 or 0) + (pk('iron') and 2 or 0) - ((h.mood or 50) < 25 and 1 or 0)
  elseif i == 9 then v = (q(4) + q(6)) // 2 + ((h.edu or 0) >= 2 and 1 or 0) + Check.sk('probe') // 30
  elseif i == 10 then v = tr('diligent') // 3 + (Self.is('veteran') and 1 or 0) + ((h.shifts or 0) >= 600 and 1 or 0) - (tr('reckless') > 2 and 1 or 0)
  elseif i == 11 then
    local fm = h.fame and h.fame[h.town] or 0
    v = (h.job and h.job.tier >= 3 and 1 or 0) + (Self.is('mayor') and 2 or 0) + fm // 40 + (age >= 40 and 1 or 0) + q(5) // 2 + Check.sk('lead') // 40
  elseif i == 12 then v = clamp((age - 20) // 10, 0, 4) + Check.n('crisis') // 3
  else v = q(2) // 2 + Check.n('crisis') // 2 + (pk('second') and 1 or 0) + (pk('iron') and 1 or 0) end
  return clamp(v, -3, 5)
end
function Check.qName(i) return i <= 6 and Hero.STATS[i][1] or Check.SEC[i - 6] end

-- ------------------------------------------------------------------ the check
local PART = { tired = {'усталость','tiredness'}, hurt = {'травма','an injury'}, ill = {'болезнь','illness'}, low = {'тяжело на душе','a heavy heart'},
  skill = {'умение','skill'}, trade = {'опыт по ремеслу','experience of the trade'}, years = {'жизненный опыт','life experience'},
  hard = {'трудное дело','a hard task'}, easy = {'дело несложное','an easy task'}, body = {'тело подводит','the body fails'},
  feat = {'особенности','features'}, them = {'отношение людей','what people think of you'}, friend = {'помощь знакомого','a friend helps'} }
Check.PART = PART
function Check.odds(c)
  local h = S.st.hero
  local parts = {}
  local function add(label, n) if n ~= 0 then parts[#parts + 1] = { label, n } end end
  local s = c.s or {}
  if s[1] then add(Check.qName(s[1]), Check.q(s[1]) * 8) end
  if s[2] then add(Check.qName(s[2]), Check.q(s[2]) * 4) end
  if c.sk == 'job' then add(PART.trade, (h.skill or 0) // 5)
  elseif c.sk then add(Check.SK[Check.SKBY[c.sk]][2], Check.sk(c.sk) // 4) end
  if c.history then add({'Прошлые поступки','Past deeds'},clamp(Self.trail(c.history),-6,6)) end
  if c.dom and S.Perks then add(PART.feat, S.Perks.bonus(c.dom)) end
  if c.g and S.Rep then add(PART.them, S.Rep.get(c.g) // 10) end
  if c.p then add(PART.friend, (c.p.rel or 0) // 12) end
  add(PART.years, Check.q(12) * 2)
  local d = c.d or 0
  if d > 0 then add(PART.hard, -d) elseif d < 0 then add(PART.easy, -d) end
  local en = h.energy or 100
  if en < 35 then add(PART.tired, -min(12, (35 - en) // 3)) end
  if h.inj then add(PART.hurt, -8) end
  if h.ill then add(PART.ill, -5) end
  if (h.mood or 50) < 30 then add(PART.low, -min(8, (30 - h.mood) // 4)) end
  if c.body and S.BodyParts then add(PART.body, -S.BodyParts.works(h, c.body) * 10) end
  if (h.stress or 0)>=50 then add({'Стресс','Stress'},-(h.stress//10)) end
  if c.dom=='work' and (h.burnout or 0)>=60 then add({'Выгорание','Burnout'},-10) end
  if c.sk and S.Career then add({'Профиль','Specialty'},S.Career.bonus(h,c.sk)) end
  local n = 50
  for _, p in ipairs(parts) do n = n + p[2] end
  return clamp(n, 5, 95), parts
end
function Check.word(n)
  return n >= 85 and L('почти наверняка', 'almost surely') or n >= 65 and L('скорее всего', 'likely') or n >= 45 and L('как повезёт', 'a toss-up')
    or n >= 25 and L('вряд ли', 'unlikely') or L('почти без шансов', 'a long shot')
end
local function keyNum(key)
  local n = 0
  for i = 1, #key do n = (n * 31 + key:byte(i)) & 0xffffff end
  return n
end
function Check.roll(c, key)
  local st = S.st
  local n, parts = Check.odds(c)
  local r = S.hash(st.seed or 1, st.day, keyNum(key or '?')) % 100 + 1
  local res
  if r <= n then res = r <= max(1, n // 10) and 2 or r > n - n // 5 and 0 or 1
  else res = r > 100 - max(1, (100 - n) // 6) and -2 or -1 end
  -- what this life has been through: the features read it (44_perks)
  if res >= 1 then Check.cnt('ok') else Check.cnt('fail') end
  if res == 2 then Check.cnt('crit') end
  if c.dom == 'danger' then Check.cnt('danger') end
  if n < 35 then Self.mark('reckless') end
  if c.sk and c.sk ~= 'job' and res >= 0 and (c.d or 0) + 40 >= Check.sk(c.sk) then Check.learn(c.sk, res == 2 and 3 or 1) end
  return res, n, parts
end
-- the result in words, with the reasons that helped and hindered
local RES = { [2] = {'Блестяще','Brilliant'}, [1] = {'Удалось','Success'}, [0] = {'Удалось, но дорогой ценой','Success, at a price'}, [-1] = {'Не вышло','Failure'}, [-2] = {'Хуже некуда','A disaster'} }
function Check.say(res, n, parts)
  local up, down = {}, {}
  table.sort(parts, function(a, b) return math.abs(a[2]) > math.abs(b[2]) end)
  for _, p in ipairs(parts) do
    local l = S.T(p[1])
    if p[2] > 0 and #up < 3 then up[#up + 1] = l .. (p[2] >= 12 and ' ++' or ' +') elseif p[2] < 0 and #down < 3 then down[#down + 1] = l .. (p[2] <= -12 and ' --' or ' -') end
  end
  local s = S.T(RES[res]):upper() .. ' · ' .. L('шансы были: ', 'the odds were: ') .. Check.word(n)
  if #up > 0 then s = s .. '\n' .. L('Помогло: ', 'Helped: ') .. table.concat(up, ', ') end
  if #down > 0 then s = s .. '\n' .. L('Мешало: ', 'Hindered: ') .. table.concat(down, ', ') end
  return s
end
