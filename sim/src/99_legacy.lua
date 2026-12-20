-- Bounded records stay with the world, measurements of health with each individual.
local S = Sim
local U,L,H,T = S.U,S.L,S.Hero,S.Town
local M = {}
S.Legacy=M
local function append(st,key,item,limit)
  local list=st[key] or {}
  st[key]=list
  if #list >= limit then table.remove(list,1) end
  list[#list+1]=item
end
local marks={honest={'Честность','Honesty'},crook={'Обман','Dishonesty'},kind={'Доброта','Kindness'},cruel={'Жестокость','Cruelty'},
  brave={'Смелость','Courage'},coward={'Трусость','Cowardice'},generous={'Щедрость','Generosity'},greedy={'Жадность','Greed'},
  diligent={'Трудолюбие','Diligence'},lazy={'Лень','Laziness'},careful={'Осторожность','Caution'},reckless={'Безрассудство','Recklessness'},
  loyal={'Верность','Loyalty'},faithless={'Предательство','Betrayal'},modest={'Скромность','Modesty'},vain={'Тщеславие','Vanity'}}
function M.deed(h,k,n)
  append(h,'acts',{day=S.st.day,town=h.town,k=k,n=n},12)
end
U.screens.deeds=function()
  local h=S.st.hero
  local b={{'h',L('Поступки','Deeds')},{'s',L('Противоположные поступки уравновешивают друг друга. Перевес в два очка влияет на встречи и события.',
    'Opposing deeds offset each other. A lead of two points affects encounters and events.')}}
  for _,k in ipairs({'honest','crook','kind','cruel','brave','coward','generous','greedy','diligent','lazy','careful','reckless','loyal','faithless','modest','vain'}) do
    local n=S.Self.trail(k)
    if n>0 then b[#b+1]={'r',S.T(marks[k]),'+'..n} end
  end
  local acts=h.acts or {}
  for i=#acts,1,-1 do
    local a=acts[i]
    b[#b+1]={'s',(S.st.y0+a.day//336)..' · '..T.name(S.st.towns[a.town])..' · '..S.T(marks[a.k])..' '..((a.n>0 and '+' or '')..a.n)}
  end
  return b
end
local function cause(k) return S.T(H.CAUSE[k] or H.CAUSE.ill) end
function M.loss(h,k,n)
  h.damage=h.damage or {}
  h.damage[k]=(h.damage[k] or 0)+n
end
local function count(h,k)
  h.exposure=h.exposure or {}
  h.exposure[k]=(h.exposure[k] or 0)+1
end
S.on('night',function(where)
  local h=S.st.hero
  if where=='street' then count(h,'street') end
  if h.food==0 then count(h,'hungry') end
  if h.ill then count(h,'ill') end
  if h.mood<15 then count(h,'low') end
end)
local levels={{'История','Story'},{'Симуляция','Simulation'},{'Реализм','Realism'}}
U.bare.mortality=true
U.screens.mortality=function()
  local h=S.st.hero
  local d,e=h.dead,h.exposure or {}
  local b={{'h',H.name(h)}, {'r',L('Сложность','Difficulty'),S.T(levels[S.st.level or 2])},
    {'r',L('Возраст','Age'),tostring(d and d.age or H.age())},
    {'r',L('Смен','Shifts'),tostring(h.shifts)}}
  if d then
    b[#b+1]={'t',L('Причина смерти —','Cause of death —') .. ' '..cause(d.cause)}
    if d.note then b[#b+1]={'s',S.T(d.note)} end
    for k,a in pairs(h.ail or {}) do
      b[#b+1]={'r',S.cap(cause(k)),L('Стадия','Stage') .. ' '..a.s}
    end
  end
  b[#b+1]={'s',L('Наблюдения с начала учёта. Суммарная потеря здоровья может превышать 100 за счёт восстановления.',
    'Since records began. Total losses can exceed 100 as health recovers.')}
  for i,k in ipairs({'ill','street','hungry','low'}) do
    b[#b+1]={'r',S.T(({{'Болезнь, дн.','Sick days'},{'Ночи на улице','Nights outside'},{'Голод, дн.','Hungry days'},{'Тоска, дн.','Low mood days'}})[i]),tostring(e[k] or 0)}
  end
  local list={}
  for k,n in pairs(h.damage or {}) do list[#list+1]={k,n} end
  table.sort(list,function(a,b) return a[2]>b[2] end)
  for _,r in ipairs(list) do b[#b+1]={'r',S.cap(cause(r[1])),'-'..r[2]} end
  b[#b+1]={'b',L('Назад','Back'),U.back}
  return b
end
local function snapshot(d) return {d.clean,d.care,d.safe} end
local function record(t)
  return {day=S.st.day,who=H.name(),town=t.id}
end
function M.project(t,id,before,cost)
  local r=record(t)
  r.id,r.cost,r.base,r.after,r.pop=id,cost,snapshot(before),snapshot(S.Civic.scales(t)),T.pop(t)
  append(t,'chron',r,8)
  -- Separate tables keep the save tree acyclic.
  append(S.st,'sites',{town=t.id,who=r.who,day=r.day,id=id},32)
end
function M.site(t,i,k)
  local h=S.st.hero; h.built=(h.built or 0)+1
  local r=record(t)
  r.kind,r.plot=k.id,i
  append(S.st,'sites',r,32)
end
-- Each paper carries the figures as they were at publication, including when read again years later.
function M.dispatch(r)
  append(S.st,'reports',r,12)
end
function M.article(r)
  local town=T.name(S.st.towns[r.town])
  if r.id then
    return town..' · '..S.Civic.projectName(r.id),
      S.F(L('Проект поддержал наш читатель {1}. Население за {2} дн. изменилось с {3} до {4}. Чистота, медицина, порядок при открытии — {5}. Теперь — {6}.',
        'Our reader {1} helped fund the work. In {2} days the population went from {3} to {4}. Cleanliness, care and safety at opening — {5}. Today — {6}.'),
        r.who,r.elapsed,r.pop,r.people,table.concat(r.after,' / '),table.concat(r.follow,' / ')),r.town
  end
  return town..L(' · Городские счета',' · Town accounts'),S.F(L('В казне {1}. Без работы {2} из {3}. Автор — {4}.',
    'Treasury {1}. Unemployed {2} of {3}. By {4}.'),S.money(r.cash),r.w-r.e,r.w,r.who),r.town
end
function M.anniversary()
  local st=S.st
  for _,t in ipairs(st.towns) do
    if t.chron then
      for _,r in ipairs(t.chron) do
        if not r.follow and st.day-r.day>=336 then
          r.follow,r.people,r.elapsed=snapshot(S.Civic.scales(t)),T.pop(t),st.day-r.day
          M.dispatch({day=st.day,town=t.id,id=r.id,who=r.who,elapsed=r.elapsed,pop=r.pop,people=r.people,after=r.after,follow=r.follow})
          S.Press.note('life',{'{1}. После проекта «{2}» ({3}) прошло дней {4}. Жителей было {5}, стало {6}. Чистота, медицина, порядок сейчас {7}.',
            '{1}. Days since “{2}” ({3}) — {4}. Population then {5}, now {6}. Cleanliness, care and safety now {7}.'},
            0,T.pair(t),S.Civic.projectName(r.id),r.who,r.elapsed,r.pop,r.people,table.concat(r.follow,' / '))
        end
      end
    end
  end
end
S.on('week',M.anniversary)
local function year(r) return S.st.y0+r.day//336 end
U.screens.local_history=function(id)
  local t=S.st.towns[id] or H.town()
  local b={{'h',T.name(t)}, {'s',L('Чистота · медицина · безопасность (из 10)','Cleanliness · care · safety (out of 10)')},
    {'r',L('Сегодня','Today'),table.concat(snapshot(S.Civic.scales(t)),' / ')},
    {'r',L('Жителей','Residents'),tostring(T.pop(t))}}
  local list=t.chron or {}
  for i=#list,1,-1 do
    local r=list[i]
    b[#b+1]={'t',year(r)..' · '..S.Civic.projectName(r.id)..' · '..r.who}
    if r.cost then b[#b+1]={'r',L('В казну','Contribution'),S.money(r.cost)} end
    b[#b+1]={'r',L('Было','Before'),table.concat(r.base,' / ')}
    b[#b+1]={'r',L('Стало','After'),table.concat(r.after,' / ')}
    if r.follow then
      b[#b+1]={'r',r.elapsed..L(' дн. спустя',' days later'),table.concat(r.follow,' / ')}
      b[#b+1]={'r',L('Жителей','Residents'),r.pop..' → '..r.people}
    end
  end
  for _,r in ipairs(S.st.sites or {}) do
    if r.town==t.id and r.kind then b[#b+1]={'t',year(r)..' · '..r.who..' · '..S.T(S.K.list[S.K.by[r.kind]].name)..' №'..r.plot} end
  end
  if #b==4 then b[#b+1]={'s',L('Пока нет записей о проектах семьи.','No recorded family projects yet.')} end
  b[#b+1]={'b',L('Сравнить города','Compare towns'),U.link('compare')}
  return b
end
function M.bequeath(old,h,years)
  local d=old.dead
  append(S.st,'heritage',{who=H.name(old),person=not old.name and old.n and {n=old.n,s=old.s,f=old.sex==2} or nil,day=d.day,age=d.age,town=d.town,cause=d.cause,
    cash=old.cash+old.bank,shifts=old.shifts,rank=S.Self.class(old),debt=old.debt},16)
  h.debt=old.debt
  local n=0
  for _,p in ipairs(old.pp) do
    local m=S.Memory.last(p)
    if m and not p.kin and not p.mate and p.age+years<80 and n<3 and #h.pp<S.People.MAX() then
      local known=false
      for _,q in ipairs(h.pp) do if q==p then known=true end end
      if not known then
        p.age,p.rel,p.last=p.age+years,m.k=='refuse' and 8 or 40,S.st.day
        m.family=true
        h.pp[#h.pp+1]=p
        n=n+1
      end
    end
  end
end
local ranks={{'Нищета','Destitute'},{'Бедность','Poor'},{'Достаток','Comfortable'},{'Зажиточность','Well-off'},{'Богатство','Rich'}}
U.screens.legacy=function()
  local st,h,t=S.st,S.st.hero,H.town()
  local b={{'h',L('Наследие семьи','Family legacy')},{'r',H.name(),S.T(ranks[S.Self.class(h)])},
    {'g',{L('Род','Lineage'),U.link('clan')},{L('Имущество','Property'),U.link('estates')}},
    {'g',{L('Построить дом','Build a house'),function() U.go('project',{t=t.id,home=true,who='hero'}) end},
      {L('Накопить','Save up'),S.Plan.target}}}
  b[#b+1]={'b',L('Поступки и характер','Deeds and character'),U.link('deeds')}
  if (h.debt or 0)>0 then b[#b+1]={'b',L('Долг семьи','Family debt'),U.link('fate'),S.money(h.debt)} end
  local hist=st.heritage or {}
  for i=#hist,1,-1 do
    local r=hist[i]
    b[#b+1]={'t',(r.person and S.People.name(r.person) or r.who)..' · '..year(r)..' · '..S.years(r.age)..' · '..cause(r.cause)}
    b[#b+1]={'r',S.T(ranks[r.rank]),S.money(r.cash)..' · '..r.shifts..L(' смен',' shifts')}
  end
  b[#b+1]={'b',L('История города','Town history'),function() U.go('local_history',t.id) end,T.name(t)}
  local sites=st.sites or {}
  for i=#sites,1,-1 do
    local r=sites[i]
    local item=r.id and S.Civic.projectName(r.id) or S.T(S.K.list[S.K.by[r.kind]].name)..' №'..r.plot
    b[#b+1]={'b',year(r)..' · '..item,function() U.go('local_history',r.town) end,T.name(st.towns[r.town])}
  end
  return b
end
U.dealsMore[#U.dealsMore+1]={{'Наследие семьи','Family legacy'},'legacy'}
