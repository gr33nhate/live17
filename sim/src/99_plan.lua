-- Plan preferences belong to the current hero. An evening is optional, ordinary work and meals stay automatic.
local S = Sim
local U, L, A, Hero, Town = S.U, S.L, S.A, S.Hero, S.Town
local P = {}
S.Plan = P
local modes = {
  {{'Обычно','Normal'}, {'Смена, еда, мытьё и ночлег.','Work, food, washing and sleep.'}},
  {{'Карьера','Career'}, {'Практика по профессии или библиотека. Поиск подходящего места.','Practise your trade or read. Look for a suitable job.'}},
  {{'Накопления','Savings'}, {'Дешёвые продукты. По субботам на счёт уходит половина денег сверх резерва, если открыт банк.',
    'Cheap groceries. On Saturdays deposit half the cash above your reserve if the bank is open.'}},
  {{'Семья','Family'}, {'Вечер с детьми, супругом или родными.','Spend the evening with children, a partner or relatives.'}},
  {{'Здоровье','Health'}, {'Прогулка и отдых. Лечение по настройкам.','Walk and rest. Care follows your settings.'}},
  {{'Учёба','Study'}, {'Занятие на текущем курсе или библиотека.','Study on your course or visit the library.'}},
  {{'Бизнес','Business'}, {'Проверка своего предприятия даёт +8% к работе на семь дней.','Inspect your business for a 7-day 8% efficiency boost.'}},
  {{'Свой план','Custom'}, {'Выберите занятие для каждого дня.','Choose an activity for each day.'}},
  {{'Увлечения','Hobbies'},{'Любимое занятие. Если не получится, тихий вечер.','Your favourite hobby, or a quiet evening if unavailable.'}},
}
function P.get()
  local h = S.st.hero
  h.plan = h.plan or { mode=1, days={}, floor=0, health=40, target=0, family=true }
  return h.plan
end
local function mode(p)
  return p.mode == 8 and (p.days[S.weekday()] or 1) or p.mode
end
function P.market(t)
  local list = Town.find(t, 'food')
  local first = list[1]
  local p = S.st.hero.plan
  if not p or mode(p) ~= 3 then return first end
  for _, i in ipairs(list) do
    if A.costOf(A.by.buy_food, t, i) < A.costOf(A.by.buy_food, t, first) then first = i end
  end
  return first
end
local function freeTime(h, mins)
  if h.energy < 15 or S.st.min + mins > S.DAY then return false end
  h.energy, S.st.min = h.energy - 6, S.st.min + mins
  return true
end
function P.evening(h,t)
  if not h.plan or h.jail or h.army or S.st.way or S.Scene.waiting() > 0 then return end
  local p, day = h.plan, S.st.day
  if p.done == day then return end
  local m = mode(p)
  if m == 1 then return end
  local ok
  if m == 2 then
    if h.job and h.job.town == t.id and freeTime(h,60) then
      local k = Town.at(t,h.job.plot)
      S.Body.gain(S.Body.jobCraft(k), 45)
      if day % 4 == 0 then h.skill = math.min(100,h.skill + 1) end
      ok = true
    else ok = A.run(A.by.read) end
  elseif m == 3 then
    if S.weekday() == 6 then
      local sum = (h.cash - math.max(500,p.floor)) // 2
      if sum > 0 then ok = A.run(A.by.put,nil,sum) end
    end
  elseif m == 4 then
    local f, child = S.st.fam
    for _, k in ipairs(f and f.kids or {}) do
      if not k.away and (not child or k.bond < child.bond) then child = k end
    end
    if child and h.home and h.home.town == h.town and freeTime(h,75) then
      child.bond = math.min(100,child.bond + 3)
      Hero.fx({mood=4}); ok=true
    else
      for _, q in ipairs(h.pp) do
        if (q.kin or q.mate) and A.run(A.by.talk,nil,q) then ok=true; break end
      end
    end
  elseif m == 5 then
    ok = A.run(A.by.walk) or A.run(A.by.stroll)
    if ok and h.food >= 40 and h.home and h.home.town == h.town then Hero.fx({health=1}) end
  elseif m == 6 then
    ok = h.course and A.run(A.by['study' .. h.course.lv]) or A.run(A.by.read)
  elseif m == 7 then
    local f = S.st.biz and S.st.biz.f
    for i = 1, #t.plots do
      local shop = f and f[t.id*1000+i]
      if shop and Town.isOpen(t,i) and Town.ownerOf(t.plots[i]) == 2 and (shop.inspected or -1) <= day and freeTime(h,90) then
        shop.inspected = day + 7; ok = true; break
      end
    end
  end
  if m == 9 then
    local e=S.Mind.list[h.favorite]
    if e and h.cash-S.px(e[3])>=p.floor then ok=A.run(A.by.hobby,nil,h.favorite) end
    if not ok then ok=A.run(A.by.quiet) end
  elseif ok and (m==4 or m==5) then S.Mind.change(h,-6,-1) end
  if ok then p.done, p.count = day, (p.count or 0) + 1 end
end
function P.stop(h)
  local p = P.get()
  if h.defaulted then h.defaulted=nil; return L('Банкротство. Проверьте новый график выплат.','Bankruptcy. Check the new payment schedule.') end
  if h.strain then h.strain=nil; return L('Перегрузка. Запланируйте отдых.', 'Overworked. Plan some rest.') end
  if h.unpaidLiving then h.unpaidLiving=nil; return L('Пропущены расходы. Проверьте бюджет.', 'Skipped expenses. Check your budget.') end
  if p.health > 0 and h.health < p.health then return L('Здоровье ниже порога.', 'Health below limit.') end
  if h.cash < p.floor then return L('Деньги на руках ниже резерва.', 'Cash below reserve.') end
  if p.food and h.stock <= 2 then return L('Осталось не больше двух порций.', 'Two portions or less left.') end
  if p.target > 0 and h.cash + h.bank >= p.target and not p.met then
    p.met = true
    return L('Сумма накоплена.', 'Savings target reached.')
  end
  if p.family then
    for _, q in ipairs(h.pp) do
      if (q.kin or q.mate) and q.sick and not q.told then
        q.told = true
        return S.People.name(q) .. L(' болеет.', ' is ill.')
      elseif not q.sick then q.told = nil end
    end
  end
  if (p.job or p.mode == 2 or mode(p) == 2) and (p.search or -1) <= S.st.day then
    local t = Hero.town()
    for _, v in ipairs(Hero.vacancies(t)) do
      if (not h.job or v.tier > h.job.tier) and not Hero.unfit(v.tier, t, v.plot) and not h.tried[Hero.vacancyKey(t,v)] then
        p.search = S.st.day + 7
        return L('Подходит вакансия в городе.', 'A suitable job is available.')
      end
    end
  end
  if S.Story.check() then return L('Открыта новая глава.', 'New chapter available.') end
end
local function setTarget(n)
  local p = P.get()
  p.target, p.met = n, nil
end
function P.target()
  U.sum(L('Цель накоплений','Savings target'), L('На руках и в банке, в целых долларах.', 'Cash and bank balance, in whole dollars.'), 100000000, L('Накопить','Save up'), setTarget)
end
local function name(i) return S.T(modes[i][1]) end
local function nextValue(k,list)
  local p = P.get()
  for i,n in ipairs(list) do if n == p[k] then p[k] = list[i%#list+1]; break end end
end
local function toggle(k,label)
  local p = P.get()
  return { 'b', label, function() p[k] = not p[k] end, p[k] and L('да','yes') or L('нет','no') }
end
U.screens.stops = function()
  local p = P.get()
  local b = { {'h',L('Остановить время','Pause time')},
    {'s',L('Тяжёлая болезнь, потеря дома, увольнение и события с выбором всегда прерывают план. Нажмите строку, чтобы сменить порог.',
      'Severe illness, eviction, dismissal and decisions always pause the plan. Tap a row to change a limit.')},
    {'b',L('Здоровье ниже','Health below'),function() nextValue('health',{40,50,65,80,0}) end,tostring(p.health)},
    {'b',L('На руках меньше','Cash below'),function() nextValue('floor',{0,100,500,1000,2500,5000}) end,S.money(p.floor)},
    toggle('food',L('Еды на один день','One day of food')), toggle('job',L('Подходящая вакансия','Suitable job')),
    toggle('auto',L('Лёгкая болезнь → врач','Mild illness → doctor')),
    toggle('quiet',L('Пропускать мелкие поручения','Skip minor errands')),
    {'s',L('Врач только за наличные сверх резерва. Поручения без продолжения можно пропустить без награды.', 'Doctor uses spare cash above your reserve. Skip minor errands without follow-ups or rewards.')},
    toggle('family',L('Болезнь родного человека','Family illness')),
    {'b',L('Накоплена сумма','Savings reach'),P.target,S.money(p.target)} }
  if p.target > 0 then b[#b+1] = {'b',L('Снять цель','Clear target'),function() setTarget(0) end} end
  b[#b+1] = {'b',L('Готово','Done'),function() S.save(); U.back() end}
  return b
end
local days = { {'Понедельник','Monday'}, {'Вторник','Tuesday'}, {'Среда','Wednesday'}, {'Четверг','Thursday'},
  {'Пятница','Friday'}, {'Суббота','Saturday'}, {'Воскресенье','Sunday'} }
U.screens.schedule = function()
  local p = P.get()
  local b = { {'h',L('Распорядок','Routine')} }
  for i=1,8,2 do
    local g = {'g'}
    for j=i,i+1 do
      g[#g+1] = { name(j),function() p.mode=j; U.page=1 end,p.mode==j }
    end
    b[#b+1] = g
  end
  b[#b+1]={'g',{name(9),function() p.mode=9 end,p.mode==9},{L('Выбрать хобби','Pick a hobby'),U.link('leisure')}}
  b[#b+1] = {'note', S.T(modes[p.mode][2])}
  if p.mode == 8 then
    for i=1,7 do
      b[#b+1] = {'b',S.T(days[i]),function() local v=p.days[i] or 1; p.days[i]=v==7 and 9 or v==9 and 1 or v+1 end,name(p.days[i] or 1)}
    end
  end
  b[#b+1] = {'b',L('Готово','Done'),function() S.save(); U.back() end}
  return b
end
function P.rows(b)
  b[#b+1] = {'g', { L('План','Plan') .. ' · ' .. name(P.get().mode),U.link('schedule') },
    {L('Остановки','Pause rules'),U.link('stops')}}
end
