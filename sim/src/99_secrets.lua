-- Secrets, witnesses and promises (0.29.0).
--  * A secret: a deed the hero hid (a purse kept, a bribe, a colleague blamed, night work). h.sec = { { k = kind,
--    d = day, t = town, w = the witness as a reference or nil, pub = known to all } }. Once a month a witness who
--    bears a grudge or does not trust the hero comes to blackmail him; with no witness the word may still leak,
--    sooner where people resent him. A leak costs the name in that town and the regard of the police. A dead witness
--    tells nothing; an old secret with nobody to tell it is forgotten in ten years.
--  * A promise: h.prom = { { k = 'visit' | 'money', w = reference, due = day, sum } }. Kept: trust, the counter of the
--    man of his word (44_perks). Broken: resentment, a deed of betrayal, for money a suit in court. A week before
--    the day a reminder page stops the run of days (73_scene stops the week while a page waits).
--  * The page of duties: promises and debts with their days. The title of a life on its last page. The heir takes
--    half the family's standing in the circles (47_rep).
local S = Sim
local L, U, Hero, Self, Check, Scene, P, Town = S.L, S.U, S.Hero, S.Self, S.Check, S.Scene, S.People, S.Town
local scr, clamp, max, min = U.screens, S.clamp, math.max, math.min
local RATE = 40
local Sec = {}
S.Secret = Sec
-- a person kept as a reference, never as the table itself: the save must not hold one table twice
local function ref(p) return p and { uid = S.Memory.id(p), f = p.f and true or false, n = p.n or 1, s = p.s or 1 } end
local function find(r)
  if not r then return end
  for _, q in ipairs(S.st.hero.pp) do if r.uid and r.uid == q.uid or not r.uid and (q.f and true or false) == r.f and (q.n or 1) == r.n and (q.s or 1) == r.s then return q end end
end
Sec.find = find
local KIND = { deal={{'нечестная сделка','a crooked deal'},nil,'police'}, theft = { {'присвоенный кошелёк','a purse kept'}, 'theft', 'police' }, bribe = { {'взятка','a bribe'}, 'bribe', 'police' },
  betray = { {'оговор коллеги','a colleague blamed'}, nil, 'workers' }, illegal = { {'ночная разгрузка','the night unloading'}, 'illegal', 'police' } }
function Sec.add(k, town, witness, pub)
  local h = S.st.hero
  h.sec = h.sec or {}
  if #h.sec >= 8 then table.remove(h.sec, 1) end
  table.insert(h.sec, { k = k, d = S.st.day, t = town, w = ref(witness), pub = pub or nil })
end
-- what a known secret costs
local function leak(s, why)
  s.pub = true
  local e = KIND[s.k] or KIND.theft
  Self.fame(s.t, -6)
  S.Rep.add(e[3], -8, true)
  S.Press.note('life', { 'По городу {1} ходит слух: {2}. {3}', 'Word is going round {1}: {2}. {3}' }, 0, Town.pair(S.st.towns[s.t]), e[1], why or '')
end
-- ---------------------------------------------------------------- blackmail: a page with four ways out
local function demand(s) return max(10, min(60, S.st.hero.cash // RATE // 5)) end
Scene.def('secret', {
  t = {'Шантаж','Blackmail'},
  who = function(a) local s = S.st.hero.sec and S.st.hero.sec[a.i]; return s and find(s.w) end,
  x = function(a)
    local s = S.st.hero.sec and S.st.hero.sec[a.i]
    local p = s and find(s.w)
    if not p then return L('Человек, который знал вашу тайну, больше ничего не скажет.', 'The one who knew your secret will say nothing more.') end
    return S.F(L('{1} отводит вас в сторону: «Я помню, что тогда было: {2}. Молчание стоит {3}».', '{1} takes you aside: "I remember what happened: {2}. Silence costs {3}."'),
      P.name(p), S.T((KIND[s.k] or KIND.theft)[1]), S.money(demand(s) * RATE))
  end,
  o = {
    { {'Заплатить','Pay'}, function(a)
      local s = S.st.hero.sec[a.i]
      local n = min(S.st.hero.cash, demand(s) * RATE)
      if n > 0 then S.pay('hero', { s.t, 'folk' }, n, 'gift') end
      s.paid = (s.paid or 0) + 1
      return L('Деньги взяты. Надолго ли хватит молчания?', 'The money is taken. How long will the silence last?')
    end, can = function(a)
      local s = S.st.hero.sec[a.i]
      if S.st.hero.cash < demand(s) * RATE then return L('Не хватает денег.', 'Not enough cash.') end
    end },
    { {'Убедить молчать','Talk them into silence'}, function(a)
      local s = S.st.hero.sec[a.i]
      local p = find(s.w)
      local res, n, parts = Check.roll({ s = { 5, 8 }, sk = 'talk', dom = 'social', p = p, d = 10 }, 'sec' .. a.i)
      if res >= 0 and p then S.Memory.feel(p).tr = min(100, S.Memory.feel(p).tr + 20); s.w = nil; return L('Вы договорились. Это останется между вами.', 'You came to terms. It stays between you.') .. '\n' .. Check.say(res, n, parts) end
      leak(s, L('Свидетель рассказал.', 'The witness told.'))
      return L('Не убедили. Наутро знал весь город.', 'You failed. By morning the whole town knew.') .. '\n' .. Check.say(res, n, parts)
    end },
    { {'Пригрозить','Threaten'}, function(a)
      local s = S.st.hero.sec[a.i]
      local p = find(s.w)
      local res, n, parts = Check.roll({ s = { 1, 11 }, sk = 'fight', dom = 'phys', d = 15 }, 'secT' .. a.i)
      Self.mark('cruel')
      if res >= 0 and p then S.Memory.remember(p, 'threat'); s.w = nil; return L('Свидетель побледнел и замолчал. Навсегда ли?', 'The witness went pale and fell silent. For good?') .. '\n' .. Check.say(res, n, parts) end
      leak(s, L('Свидетель пошёл в полицию.', 'The witness went to the police.'))
      local e = KIND[s.k]
      if e and e[2] and S.Law then S.Law.open(s.t, e[2], 20 * RATE, 0) end
      return L('Свидетель пошёл в полицию.', 'The witness went to the police.') .. '\n' .. Check.say(res, n, parts)
    end },
    { {'Признаться самому','Confess'}, function(a)
      local s = S.st.hero.sec[a.i]
      Self.mark('honest', 2)
      s.pub, s.w = true, nil
      Self.fame(s.t, -3)
      S.Rep.add('police', 4, true); S.Rep.add('church', 3, true)
      return L('Вы рассказали всё сами. Осудили, но меньше, чем ждали. Стало легче.', 'You told it all yourself. They judged you, but less than you feared. It is easier now.')
    end, mark = 'brave' },
  } })
-- ---------------------------------------------------------------- promises
function Sec.promise(p, k, days, sum)
  local h = S.st.hero
  h.prom = h.prom or {}
  if #h.prom >= 6 then return end
  h.promiseId = (h.promiseId or 0) + 1
  table.insert(h.prom, { uid = h.promiseId, k = k, w = ref(p), due = S.st.day + days, sum = sum })
end
local function kept(i, p)
  local h = S.st.hero
  table.remove(h.prom, i)
  Check.cnt('kept')
  Self.mark('loyal')
  if p then S.Memory.remember(p, 'kept'); p.rel = min(100, p.rel + 10) end
end
local function broke(i, o, p)
  local h = S.st.hero
  table.remove(h.prom, i)
  Self.mark('faithless')
  if p then S.Memory.remember(p, 'broke'); p.rel = max(0, p.rel - 15) end
  if o.k == 'money' and p and S.Law then S.Law.open(p.town, 'debt', o.sum * RATE, 0) end
  S.Press.note('life', { 'Вы не сдержали слово: {1}.', 'You did not keep your word: {1}.' }, 0, p and P.full(p) or '?')
end
local function pending(a)
  local list = S.st.hero.prom or {}
  if not a.uid then return list[a.i] end
  for _,o in ipairs(list) do if o.uid == a.uid then return o end end
end
Scene.def('remind', {
  t = {'Вы обещали','You promised'},
  who = function(a) local o = pending(a); return o and find(o.w) end,
  x = function(a)
    local o = pending(a)
    local p = o and find(o.w)
    if not p then return L('Обещание больше некому исполнять.', 'There is nobody left to keep the promise to.') end
    local t = S.st.towns[p.town]
    return o.k == 'money' and S.F(L('Скоро срок долга: {1}, {2}. Вернуть можно на странице человека.', 'Soon you must repay {1}: {2}. Repay on the person’s page.'), P.name(p), S.money(o.sum * RATE))
      or S.F(L('Скоро вас ждут в гости: {1}, город {2}. Нужно быть там до срока.', 'Soon you are expected: {1}, in {2}. Be there before the day.'), P.name(p), Town.name(t))
  end })
S.A.register('repay_promise', 'people', {'Вернуть долг','Repay the debt'}, {
  mins = 20, test = function(h, t, i, p)
    local o
    for _, q in ipairs(h.prom or {}) do if q.k == 'money' and find(q.w) == p then o = q; break end end
    if not o then return L('Вы ничего не должны.', 'You owe nothing.') end
    if h.cash < o.sum * RATE then return S.F(L('Нужно {1}.', 'You need {1}.'), S.money(o.sum * RATE)) end
  end,
  run = function(h, t, i, p)
    for n, q in ipairs(h.prom or {}) do
      if q.k == 'money' and find(q.w) == p then
        S.pay('hero', { p.town, 'folk' }, q.sum * RATE, 'loan')
        kept(n, p)
        return P.name(p) .. L(': «Слово держите. Запомню».', ': "You keep your word. I will remember it."')
      end
    end
  end })
U.personMore[#U.personMore + 1] = function(b, p)
  for _, q in ipairs(S.st.hero.prom or {}) do
    if q.k == 'money' and find(q.w) == p then b[#b + 1] = U.action('repay_promise', nil, p, nil, S.money(q.sum * RATE)); break end
  end
end
-- ---------------------------------------------------------------- once a week
local function promises(visitsOnly)
  local st = S.st
  local h = st.hero
  if not h or h.dead then return end
  -- promises: kept by being there, reminded a week before, broken after the day
  local pr = h.prom or {}
  for i = #pr, 1, -1 do
    local o = pr[i]
    local p = find(o.w)
    if not p then table.remove(pr, i)
    elseif st.day >= o.due and (h.jail or h.army) then o.due = st.day + 14 -- those who hold him do not let him go: the word waits
    elseif st.day > o.due then broke(i, o, p)
    elseif o.k == 'visit' and not (st.way or h.jail or h.army) and h.town == p.town then kept(i, p); S.Press.note('life', { 'Вы приехали, как обещали: {1} рад{2}.', 'You came as promised: {1} is glad.' }, 0, P.full(p), p.f and 'а' or '')
    elseif not visitsOnly and not o.told and o.due - st.day <= 7 then
      if not o.uid then h.promiseId = (h.promiseId or 0) + 1; o.uid = h.promiseId end
      o.told = Scene.push('remind', { uid = o.uid }) or nil
    end
  end
end
Sec.arrival=function() promises(true) end
S.on('night',function() promises() end)
function Sec.week()
  promises()
  local st, h = S.st, S.st.hero
  if not h or h.dead then return end
  if st.day % 28 >= 7 then return end
  -- secrets: once a month
  local sec = h.sec or {}
  for i = #sec, 1, -1 do
    local s = sec[i]
    if not s.pub then
      local p = find(s.w)
      if s.w and not p then s.w = nil end
      if p then
        local f = S.Memory.feel(p)
        if (f.rs >= 30 or f.tr < 20) and f.fe < 40 and not h.jail and not h.army and S.rnd(6) == 1 and Scene.waiting() == 0 then Scene.push('secret', { i = i }); break end
      else
        local odds = 80
        for _, q in ipairs(h.pp) do if q.town == s.t and q.rs and q.rs.rs >= 40 then odds = 40 end end
        if S.rnd(odds) == 1 then leak(s)
        elseif st.day - s.d > 3360 then table.remove(sec, i) end
      end
    end
  end
end
S.on('week', Sec.week)
-- ---------------------------------------------------------------- the page of duties
scr.duties = function()
  local st, h = S.st, S.st.hero
  local b = { { 'h', L('Обязательства', 'Duties') } }
  local list = {}
  for _, o in ipairs(h.prom or {}) do
    local p = find(o.w)
    if p then list[#list + 1] = { o.due, (o.k == 'money' and L('Вернуть ', 'Repay ') .. S.money(o.sum * RATE) or L('Навестить: ', 'Visit: ') .. Town.name(st.towns[p.town])) .. ' · ' .. P.name(p) } end
  end
  for _, o in ipairs(st.talk and st.talk.owed or {}) do
    if o.due then list[#list + 1] = { o.due, L('Вам должны вернуть ', 'You are owed ') .. S.money(o.full or o.amt or 0) } end
  end
  table.sort(list, function(a, c) return a[1] < c[1] end)
  if #list == 0 then b[#b + 1] = { 't', L('Вы никому ничего не обещали.', 'You have promised nobody anything.') } end
  for _, e in ipairs(list) do b[#b + 1] = { 'r', e[2], S.F(L('через {1} дн.', 'in {1} d.'), max(0, e[1] - st.day)) } end
  if h.inc and #h.inc.wait>0 then
    b[#b+1]={'h',L('Последствия решений','Decisions pending')}
    local pending={}
    for i,a in ipairs(h.inc.wait) do pending[i]=a end
    table.sort(pending,function(a,c) return a.due<c.due end)
    for _,a in ipairs(pending) do
      b[#b+1]={'t',S.F(L('Через {1} дн. · {2}','In {1} days · {2}'),max(0,a.due-st.day),S.T(S.Incidents.deck:get(a.id)[3]))}
    end
  end
  local n = 0
  for _, s in ipairs(h.sec or {}) do if not s.pub then n = n + 1 end end
  if n > 0 then b[#b + 1] = { 's', S.F(L('Тайн, о которых знаете только вы и, может быть, кто-то ещё: {1}.', 'Secrets only you, and perhaps someone else, know: {1}.'), n) } end
  return b
end
U.dealsMore[#U.dealsMore + 1] = { {'Обязательства','Duties'}, 'duties' }
-- ---------------------------------------------------------------- the heir and the last page
local bequeath0 = S.Legacy and S.Legacy.bequeath
if bequeath0 then
  S.Legacy.bequeath = function(old, h, years)
    bequeath0(old, h, years)
    -- the family name: half of what the circles thought of the parent
    h.rep = {}
    for g, v in pairs(old.rep or {}) do if v // 2 ~= 0 then h.rep[g] = v // 2 end end
  end
end
-- the title of a life, by what was done in it
function Sec.title(h)
  local t, n, rep = Self.tags(h), Check.n, S.Rep.get
  return n('saved') >= 2 and L('Спасший чужие жизни', 'The one who saved lives')
    or rep('crime') >= 60 and Self.trail('honest') <= -6 and L('Хозяин преступного мира', 'Master of the underworld')
    or t.mayor and L('Человек, поднявший город', 'The one who raised a town')
    or Self.class(h) == 5 and L('Магнат своего времени', 'A magnate of the time')
    or Check.sk('med') >= 60 and L('Народный врач', 'The people’s doctor')
    or (n('taught') >= 3 or Check.sk('teach') >= 60) and L('Учитель поколений', 'A teacher of generations')
    or rep('workers') >= 60 and L('Заступник рабочих', 'The workers’ champion')
    or (S.st.fam and S.st.fam.kids and #S.st.fam.kids >= 4) and L('Основатель рода', 'Founder of a line')
    or n('ruin') >= 1 and Self.class(h) == 1 and L('Человек, потерявший всё', 'The one who lost everything')
    or (h.fame and h.fame[h.town] or 0) >= 80 and L('Знаменитость', 'A celebrity')
    or Self.trail('honest') >= 6 and L('Честный человек', 'An honest person')
    or Self.trail('kind') >= 6 and L('Добрая душа', 'A kind soul')
    or Self.trail('crook') >= 6 and L('Ловкач', 'A sharp operator')
    or L('Простой человек своего века', 'An ordinary person of the century')
end
local dead0 = scr.dead
scr.dead = function()
  local b = dead0()
  local h = S.st and S.st.hero
  if h and h.dead then
    table.insert(b,3,{'b',L('Биография','Biography'),U.link('biography')})
    local ok, t = pcall(Sec.title, h)
    if ok then table.insert(b, 3, { 's', '«' .. t .. '»' }) end
  end
  return b
end
