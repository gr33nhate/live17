-- The hero: a body with needs, a purse, a home and a job. Everything that changes him goes through Hero.fx,
-- so that the cause of every loss of health is known.
local S = Sim
local L, K, W, Town = S.L, S.K, S.W, S.Town
local Hero = {}
S.Hero = Hero
local clamp = S.clamp

Hero.CAUSE = {
  hunger = {'голод','hunger'}, cold = {'холод: ночи на улице','cold: nights in the street'}, ill = {'болезнь','illness'},
  age = {'старость','old age'}, work = {'несчастный случай на работе','an accident at work'},
  gloom = {'тоска','despair'}, tired = {'истощение','exhaustion'},
}
function Hero.age() local h = S.st.hero; return h.age0 + (S.st.day - h.day0) // 336 end
-- the most health a body of this age can have
function Hero.top()
  local a = Hero.age()
  local top = a <= 50 and 100 or clamp(100 - (a - 50) * 3 // 2, 30, 100)
  if S.BodyParts and S.BodyParts.get(S.st.hero, 'lungs') >= 1 and top > 90 then top = 90 end
  return top
end
function Hero.town() return S.st.towns[S.st.hero.town] end

-- Change the hero: fx is a table of additions to health, energy, food, mood, clean. why names the cause of a loss
function Hero.fx(fx, why)
  local h = S.st.hero
  for k, d in pairs(fx) do
    local top = k == 'health' and Hero.top() or 100
    if k == 'health' and d < 0 and S.st.level == 1 and d > -100 then d = -math.max(1, -d * 3 // 4) end
    local v = clamp(h[k] + d, 0, top)
    if k == 'health' and v < h.health then
      -- what takes the health is added up by cause; old losses fade (see Hero.night)
      why = why or 'ill'
      h.hurt[why] = (h.hurt[why] or 0) + h.health - v
      if S.Legacy then S.Legacy.loss(h, why, h.health - v) end
    end
    h[k] = v
  end
end

-- Six qualities, 1 to 7 at birth, 24 points in all; 4 is the common measure, and every point off it counts:
-- (the name, what it does in this world)
Hero.POINTS, Hero.TOP = 24, 7
Hero.STATS = {
  { {'Сила','Strength'}, {'тяжёлая работа, дорога','heavy work, the road'} },
  { {'Выносливость','Stamina'}, {'меньше устаёте от дел','things tire you less'} },
  { {'Ловкость','Dexterity'}, {'быстрее растёт умение','the craft grows faster'} },
  { {'Ум','Wits'}, {'учёба идёт быстрее','study goes quicker'} },
  { {'Обаяние','Charm'}, {'люди, наём, знакомства','people, hiring, friendships'} },
  { {'Удача','Luck'}, {'болезни, случай, встречи','illness, chance, meetings'} },
}
-- what the past has left on the hero makes hiring harder for the first half a year of work
function Hero.marked()
  local h = S.st.hero
  local tr = h.traits
  if not tr or h.shifts >= 156 then return 0 end
  return ((tr.scar and (h.dress or 0) <= 50) and 15 or 0) + (tr.record and 15 or 0) + ((S.BodyParts and S.BodyParts.works(h, 'ears') >= 2 and not (h.things and h.things[16])) and 10 or 0)
end
-- how far a quality is from the common measure: -3..3 (more for what life has added)
function Hero.q(i) local h = S.st.hero; return (h.stats and h.stats[i] or 4) - 4 end
-- strength spent on something: stamina makes it less or more, a tenth for every point
function Hero.tire(n, heavy)
  if n <= 0 then return n end
  local d = Hero.q(2) + (heavy and Hero.q(1) or 0)
  local h = S.st.hero
  -- a lame leg makes every heavy thing half as hard again; a cane takes that away
  if heavy and S.BodyParts.works(h, 'legs') >= 1 and not (h.things and h.things[15]) then n = n * 3 // 2 end
  return math.max(1, n * (10 - d) // 10)
end
function Hero.name(h)
  h = h or S.st.hero
  if h.name then return h.name end
  if not h.n then return L('Вы', 'You') end
  return S.People.name({ f = h.sex == 2, n = h.n, s = h.s })
end
-- A life begins in the home of the hero's parents: they are people of the town like any others, with a home and
-- work that stand on the plan. who: what the player chose (sex, age, name, look, stats); nil for a plain youth
function Hero.new(town, who)
  local st = S.st
  st.day = 84
  who = who or {}
  local h = { town = town, age0 = who.age or 17, day0 = st.day, cash = 300, bank = 0, health = 100, energy = 100, food = 80,
    mood = 60, clean = 70, stock = 6, edu = 1, learnt = 0, skill = 5, did = {}, tried = {}, pp = {}, seen = { [town] = true },
    shifts = 0, hurt = {}, sex = who.sex or 1, n = who.n, s = who.s, name = who.name, look = who.look,
    stats = who.stats or { 4, 4, 4, 4, 4, 4 }, traits = {} }
  st.hero = h
  if h.health > Hero.top() then h.health = Hero.top() end
  if S.People then S.People.family(h, st.towns[town]) end
  return h
end
-- Where work is said to be: the neighbouring town with the most posts nobody has taken. nil when there is none
function Hero.rumour(t)
  local best, room
  for _, r in ipairs(W.roadsOf(t.id)) do
    local q = S.st.towns[r[1] == t.id and r[2] or r[1]]
    local w, _, j = Town.labour(q)
    local n = j - w + #Hero.vacancies(q)
    if n > (room or 0) then best, room = q, n end
  end
  return best
end

-- Work ----------------------------------------------------------------------------------------------------------
local TSHARE = { 60, 25, 10, 5 }   -- of every hundred posts: labourers, skilled hands, specialists, chiefs
-- the posts of a kind in a building
local function posts(k, tier)
  local sum = 0
  for c in k.tiers:gmatch('%d') do sum = sum + TSHARE[tonumber(c)] end
  local n = k.jobs * TSHARE[tier] // sum
  return n > 0 and n or 1
end
-- the pay of a post: the tier, the labour market of the town, and with a plot the trade and the post itself (83_work)
function Hero.pay(t, tier, plot)
  local n = Town.wage(t, K.tier[tier].pay)
  if plot and S.Work and S.Work.payPct then n = n * S.Work.payPct(t, plot, tier) // 100 end
  return n
end
-- what the hero is by trade, for the top line and the hero's page: a post at work, or the mayor's chair, which is a
-- post too (86_civic pays its salary); nil when out of work
function Hero.post(h)
  local of = S.st.civ and S.st.civ.of
  if of and S.st.towns[of.c] then return S.F(L('Мэр, {1}', 'Mayor, {1}'), Town.name(S.st.towns[of.c])) end
  local j=h.job
  if j then return S.Work.title(S.st.towns[j.town],j.plot,j.tier) end
end
-- the hero is at work: a post, or the mayor's office, which is a full post of its own (only a business goes with it)
function Hero.works(h) return h.job ~= nil or (S.st.civ and S.st.civ.of) ~= nil end
-- Where work is to be had beyond this town: every town within reach with open posts, the busiest first, and the best
-- post there that the hero is fit for. The work page and the newspaper read the same list.
function Hero.leads(t, most)
  local st, reach, list = S.st, W.reach(t.id), {}
  for id, q in ipairs(st.towns) do
    if id ~= t.id and reach[id] then
      local vac = Hero.vacancies(q)
      if #vac > 0 then list[#list + 1] = { id = id, n = #vac, mins = reach[id], vac = vac } end
    end
  end
  table.sort(list, function(a, c) if a.n ~= c.n then return a.n > c.n end return a.id < c.id end)
  for n = #list, most + 1, -1 do list[n] = nil end
  for _, e in ipairs(list) do
    for _, v in ipairs(e.vac) do if not Hero.unfit(v.tier, st.towns[e.id], v.plot) and (not e.best or v.tier > e.best.tier) then e.best = v end end
    e.best, e.vac = e.best or e.vac[1], nil
  end
  return list
end
-- A refusal belongs to a particular building in a particular town, until Monday.
function Hero.vacancyKey(t,v) return t.id*10000+v.plot*10+v.tier end
function Hero.nextTier(k,tier)
  for c in k.tiers:gmatch('%d') do if tonumber(c)>tier then return tonumber(c) end end
end
-- The posts open in a town this week. They come from the buildings that stand: a post falls vacant now and then,
-- and oftener where the building is big and where hands are short
function Hero.vacancies(t)
  local st, out = S.st, {}
  local c = Town.scan(t)
  if c.vacWeek == st.day // 7 then return c.vac end
  c.vac, c.vacWeek = out, st.day // 7
  local w, _, j = Town.labour(t)
  local week = st.day // 7
  for i = 1, #t.plots do
    if Town.isOpen(t, i) then
      local k = Town.at(t, i)
      if k.jobs > 0 then
        for c in k.tiers:gmatch('%d') do
          local tier = tonumber(c)
          local chance = tier == 4 and 2 + posts(k, tier) // 2 or 4 + posts(k, tier) * (j > w and 6 or 2)
          if chance > 90 then chance = 90 end
          if S.hash(st.seed, week, t.id * 1000 + i, tier) % 100 < chance then out[#out + 1] = { plot = i, tier = tier } end
        end
      end
    end
  end
  return out
end
-- nil when the hero can be taken to a post of this kind, otherwise why not
-- (t, plot: the hero's own place, asked for a promotion: there long service stands for one step of schooling)
local SERVE, SERVE_SKILL = 8 * 336, 50
function Hero.unfit(tier, t, plot)
  local h, q = S.st.hero, K.tier[tier]
  if h.edu < q.edu then
    local job = h.job
    local own = t and job and job.town == t.id and job.plot == plot
    if not (own and q.edu == h.edu + 1 and S.st.day - job.since >= SERVE and h.skill >= SERVE_SKILL) then
      return S.F(own and q.edu == h.edu + 1 and L('Нужно образование: {1}, или восемь лет на этом месте и умение 50.', 'Schooling needed: {1}, or eight years at this place and skill 50.')
        or L('Нужно образование: {1}.', 'Schooling needed: {1}.'), S.T(K.edu[q.edu + 1]))
    end
  end
  if h.skill < q.skill then return S.F(L('Нужно умение {1}, у вас {2}.', 'Skill {1} needed, you have {2}.'), q.skill, h.skill) end
end
function Hero.hire(t, i, tier)
  local h = S.st.hero
  h.job = { town = t.id, plot = i, tier = tier, since = S.st.day, due = 0, miss = 0, asked = 0 }
  if S.Bio then S.Bio.post(h) end
end
-- official pay: the employer pays it whole, the town's and the country's taxes are taken from it at once
function Hero.tax(t, due)
  local TL = S.Towns
  if not (TL and TL.ntax) then return 0, 0 end
  local sa = TL.stateAcc(t)
  return due * TL.tax(t) // 100, sa and due * TL.ntax(t) // 100 or 0, sa
end
local function payer(t,k) return {t.id,k and k.pub and 'gov' or 'biz'} end
function Hero.employer(h)
  local j=h.job
  if not j then return end
  local t=S.st.towns[j.town]
  local k=Town.at(t,j.plot)
  return payer(t,k),k,t
end
function Hero.boss()
  local h=S.st.hero
  local acct,k,t=Hero.employer(h)
  if acct then return acct,Hero.pay(t,h.job.tier,h.job.plot),t,k end
end
function Hero.wage(t, plot, due)
  S.pay(payer(t,Town.at(t,plot)), 'hero', due, 'wages')
  local c, n, sa = Hero.tax(t, due)
  S.pay('hero', { t.id, 'gov' }, c, 'tax')
  if sa then S.pay('hero', sa, n, 'state') end
  return due - c - n, c + n
end
function Hero.settle(job)
  if not job or job.due<=0 then return end
  local net,tax=Hero.wage(S.st.towns[job.town],job.plot,job.due)
  job.due=0
  return net,tax
end
-- why the hero can do nothing in the town now: prison, the front, the road. Nil when he is free
function Hero.held(h)
  h = h or S.st.hero
  if h.jail then return L('Вы в тюрьме.', 'You are in prison.') end
  if h.army then return L('Вы в армии.', 'You are in the army.') end
  if S.st.way then return L('Вы уже в пути.', 'You are on your way already.') end
end
function Hero.lose(pair)
  local h = S.st.hero
  Hero.settle(h.job)
  h.job = nil
  S.news(pair, h.town)
  S.note(S.T(pair))
end
-- a building closed: the hero may have worked there, people he knows may have
function Hero.closed(t, i, why)
  local h = S.st.hero
  if h.job and h.job.town == t.id and h.job.plot == i then
    Hero.lose({ 'Ваше место работы закрылось. Вы без работы.', 'Your workplace has closed. You are out of work.' })
    if S.Echo then S.Echo.push('tl_shut', {}) end
  end
  if h.home and h.home.town == t.id and h.home.plot == i then h.home = nil end
  if S.People then S.People.closed(t, i) end
end

Hero.illNews={ 'Вы заболели. Лежите дома или сходите к врачу.', 'You have fallen ill. Stay in bed or see a doctor.' }
-- A mild illness can end on the next night at the earliest.
function Hero.medicate(h,days)
  local ill=h.ill
  if not ill or ill.sev~=1 or ill.len<=ill.days+1 then return false end
  ill.len=math.max(ill.days+1,ill.len-days)
  return true
end

-- The night ends the day ----------------------------------------------------------------------------------------
local function weekEnd(h)
  local job = h.job
  if job then
    local net,tax=Hero.settle(job)
    if net then
      S.news({ 'Получка: {1} на руки, налоги {2}.', 'Pay day: {1} in hand, taxes {2}.' }, h.town, S.money(net), S.money(tax))
    end
    if job.miss >= 3 then Hero.lose({ 'Вас уволили за прогулы.', 'You have been dismissed for missing work.' }) else job.miss = 0 end
  end
end
local function weekStart(h)
  local st = S.st
  local home = h.home
  -- what the hero's own buildings have brought in: tenants pay for rooms, a business pays out of its till
  local sum = 0
  for _, t in ipairs(st.towns) do
    for i = 1, #t.plots do
      local p = t.plots[i]
      if p >> 16 & 3 == 2 and p & 63 > 0 and not (home and home.town == t.id and home.plot == i) then
        local y = Town.yield(t, i)
        local who = K.list[p & 63].cap > 0 and 'folk' or 'biz'
        if y > 0 and t[who] >= y then S.pay({ t.id, who }, 'hero', y, 'profit'); sum = sum + y end
      end
    end
  end
  if sum > 0 then S.news({ 'Ваши здания принесли за неделю {1}.', 'Your buildings have brought in {1} this week.' }, h.town, S.money(sum)) end
  if home and home.flat then
    -- the owner of a flat pays his share of the upkeep of the house
    local t = st.towns[home.town]
    if Town.at(t, home.plot) then S.pay('hero', { t.id, 'biz' }, math.min(h.cash, S.A.flatFee(t, home.plot, home.flat)), 'rent') else h.home = nil end
  end
  if home and home.rent then
    local t = st.towns[home.town]
    local rent = Town.rentAt(t,home.plot)
    if h.cash >= rent then
      S.pay('hero', { t.id, 'biz' }, rent, 'rent'); home.owe = 0
      if home.town ~= h.town then S.news({ 'Вы платите за жильё в другом городе: {1}, {2}. Съехать можно в разделе «Дом и ночлег».', 'You are paying for a room in another town: {1}, {2}. You can give it up under "Home and bed".' }, 0, Town.pair(t), S.money(rent)) end
    else
      home.owe = (home.owe or 0) + 1
      if home.owe >= 2 then
        h.home = nil
        S.news({ 'Вас выселили за неуплату.', 'You have been evicted for not paying the rent.' }, h.town)
      else
        S.news({ 'Нечем платить за жильё. Ещё неделя долга — и выселят.', 'No money for the rent. One more week of debt and you will be put out.' }, h.town)
      end
    end
  end
  h.tried = {}
  -- soap, lamp oil, mending; firewood in winter. Who cannot pay goes dirty and cold
  home = h.home
  if home and home.town == h.town then
    local t = st.towns[home.town]
    local sum = S.winter() and 70 or 40
    if h.cash >= sum then S.pay('hero', { t.id, 'biz' }, sum, 'keep')
    else
      Hero.fx({ clean = -20, mood = -8 })
      S.news(S.winter() and { 'Не на что купить дров. В доме холодно.', 'No money for firewood. The house is cold.' } or { 'Не на что купить мыла и керосина.', 'No money for soap and lamp oil.' }, h.town)
    end
  end
  if (h.dress or 0) > 0 then h.dress = h.dress - 1 end
end

-- where: 'home', 'inn', 'friend', 'street', 'ward' (a hospital bed)
function Hero.night(where)
  local st, h = S.st, S.st.hero
  if h.prom and S.Secret then S.Secret.arrival() end
  local indoors = where ~= 'street'
  local health0 = h.health
  -- a working day missed
  local wd = S.weekday()
  if h.job and wd <= 6 and h.did.shift ~= st.day and not h.ill and where ~= 'ward' then h.job.miss = h.job.miss + 1 end
  -- supper and breakfast from the larder
  local meals = 0
  while meals < 2 and h.stock > 0 and h.food <= 75 do h.stock = h.stock - 1; h.food = clamp(h.food + 35, 0, 100); meals = meals + 1 end
  Hero.fx({ food = -40, mood = -2, clean = -10 })
  if where == 'home' and h.clean < 60 then h.clean = 60 end
  h.energy = where == 'street' and (S.winter() and 40 or 60) or where == 'friend' and 90 or 100
  if h.food <= 0 then
    Hero.fx({ health = -5, mood = -5 }, 'hunger')
    S.news({ 'Вы голодаете. Здоровье уходит.', 'You are starving. Your health is failing.' }, h.town)
  elseif h.food < 30 then
    S.news({ 'Еды почти нет. Купите еды или поешьте в [1950:трактир|бар]е.', 'Almost no food. Buy food or eat at a [1950:tavern|bar].' }, h.town)
  end
  if where == 'street' then
    Hero.fx({ health = S.winter() and -6 or -2, mood = -6 }, 'cold')
    S.news(S.winter() and { 'Ночь на улице зимой. Так долго не протянуть.', 'A winter night in the street. You will not last long like this.' }
      or { 'Ночь под открытым небом.', 'A night in the open.' }, h.town)
  end
  if h.traits and h.traits.shell then Hero.fx({ mood = -1 }) end   -- shell shock wears the nerves every day
  if h.mood < 15 then Hero.fx({ health = -1 }, 'gloom') end
  -- illness
  local ill = h.ill
  if ill then
    ill.days = ill.days + 1
    if ill.sev == 1 then
      Hero.fx({ health = -2 }, 'ill')
      if indoors and h.food > 0 and ill.days >= ill.len then
        h.ill = nil
        S.news({ 'Вы поправились.', 'You are well again.' }, h.town)
      elseif ill.days > ill.len + 3 and S.rnd(100) <= 15 then
        ill.sev = 2
        S.news({ 'Болезнь перешла в тяжёлую. Нужна больница.', 'The illness has turned grave. You need a hospital.' }, h.town)
      end
    else
      Hero.fx({ health = -4 }, 'ill')
      -- the body fights too: warm, fed and in bed, a grave illness sometimes turns back to a mild one
      -- A well-fed patient has a better fallback where the town has no hospital.
      local recover=3
      if st.level~=3 and not Town.has(Hero.town(),'heal2') then
        recover=recover+(st.level==1 and 3 or 1)+math.max(0,Hero.q(2))//2
      end
      if indoors and h.food >= 40 and S.rnd(100) <= recover then
        ill.sev, ill.len = 1, ill.days + 5
        S.news({ 'Жар спал. Болезнь отступила, но ещё не ушла.', 'The fever broke. The illness has eased, but is not gone.' }, h.town)
      end
    end
    if h.energy > 60 then h.energy = 60 end
  else
    local odds = 4                                          -- of a thousand nights
    if h.food < 30 then odds = odds * 2 end
    if where == 'street' and S.winter() then odds = odds * 4 end
    if h.clean < 20 then odds = odds * 2 end
    if Hero.age() > 60 then odds = odds * 2 end
    odds = odds * (8 - Hero.q(6)) // 8
    if S.BodyParts.get(h, 'lungs') >= 1 then odds = odds * (S.BodyParts.get(h, 'lungs') + 1) end
    if S.rnd(1000) <= S.risk(odds) then
      h.ill = { sev = 1, days = 0, len = 4 + S.rnd(4) }
      S.news(Hero.illNews, h.town)
    elseif indoors and h.food >= 40 then Hero.fx({ health = 2 }) end
  end
  if h.health > Hero.top() then h.health = Hero.top() end
  -- the day turns
  st.day, st.min = st.day + 1, 0
  h.lostDay = health0 - h.health
  if h.health > Hero.top() then h.health = Hero.top() end -- a birthday may have lowered it
  local day = st.day
  if day % 7 == 6 then weekEnd(h) end      -- the night after Saturday
  if day % 7 == 0 then weekStart(h) end    -- Monday morning
  for id, t in ipairs(st.towns) do if id % 7 == day % 7 then Town.week(t) end end
  if day % 336 == 0 then Hero.newYear() end
  if S.People then S.People.day() end
  if day % 7 == 0 then S.fire('week') end
  S.fire('night', where)
  for k, v in pairs(h.hurt) do h.hurt[k] = v - (v + 9) // 10 end
  if h.health <= 0 then Hero.die() end
end
function Hero.newYear()
  local st, h = S.st, S.st.hero
  for _, t in ipairs(st.towns) do Town.year(t) end
  if h.bank > 0 then
    S.pay('world', 'bank', h.bank // 50, 'interest')
  end
  local a = Hero.age()
  if a >= 60 then
    local odds = (a - 58) * (a - 58) // 4                     -- of a thousand: 1 at 60, 36 at 70, 121 at 80, 256 at 90
    if S.rnd(1000) <= S.risk(odds) then h.health = 0; h.hurt = { age = 100 } end
  end
  if S.People then S.People.year() end
  S.fire('year')
  S.news({ 'Новый год: {1}. Вам {2}.', 'New year: {1}. You are {2}.' }, 0, S.year(), a)
end
-- The cause of death is what took the most health of late, not the last straw
function Hero.die()
  local h = S.st.hero
  if h.dead then return end
  local cause, most = 'ill', 0
  for k, v in pairs(h.hurt) do if v > most or v==most and v>0 and k<cause then cause, most = k, v end end
  h.dead = { cause = cause, age = Hero.age(), day = S.st.day, town = h.town }
end
