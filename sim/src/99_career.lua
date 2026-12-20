-- The trade belongs to the hero. The team belongs to one job, and contains IDs only.
local S=Sim
local U,L,T,A,C,P=S.U,S.L,S.Town,S.A,S.Check,S.People
local R={}
S.Career=R
local branch={clinic=1,hospital=1,pharmacy=1,police=2,court=2,school=3,college=3,university=3,library=3,
  plant=4,workshop=4,factory=4,mine=4,sawmill=4,fire=4,paper=5,station=6,depot=6,port=6,bank=7,offices=7,
  townhall=8,post=8,market=9,shop=9,store=9,tavern=10,restaurant=10,cafe=10,inn=10,farm=11,fishery=11}
local fields=S.data({
  {{{'Хирургия','Surgery'},'med'},{{'Психиатрия','Psychiatry'},'mind'},{{'Санитария','Public health'},'surv'},{{'Диагностика','Diagnosis'},'probe'},{{'Главврач','Medical management'},'manage'}},
  {{{'Сыск','Detective work'},'probe'},{{'Патруль','Patrol'},'fight'},{{'Криминалистика','Forensics'},'law'}},
  {{{'Наставничество','Tutoring'},'teach'},{{'Лекторство','Lecturing'},'speech'},{{'Психология','Psychology'},'mind'}},
  {{{'Механика','Mechanics'},'eng'},{{'Строительство','Construction'},'build'},{{'Бригадир','Foreman'},'lead'}},
  {{{'Расследования','Investigations'},'probe'},{{'Редактура','Editing'},'speech'}},
  {{{'Перевозки','Haulage'},'drive'},{{'Диспетчер','Dispatch'},'manage'}},
  {{{'Кредитование','Lending'},'money'},{{'Аудит','Auditing'},'probe'}},
  {{{'Муниципальное право','Local law'},'law'},{{'Дипломатия','Diplomacy'},'talk'}},
  {{{'Закупки','Purchasing'},'trade'},{{'Продажи','Sales'},'talk'}},
  {{{'Кухня','Kitchen'},'cook'},{{'Обслуживание','Service'},'talk'}},
  {{{'Полевые работы','Fieldwork'},'surv'},{{'Механизация','Machinery'},'eng'}},
  {{{'Руководство','Leadership'},'lead'},{{'Работа с людьми','People skills'},'talk'}}})
local function field(j)
  if not j then return end
  local t=S.st.towns[j.town]
  local k=t and T.at(t,j.plot)
  if k then return branch[k.id] or 12 end
end
R.field=field
function R.spec(h,j)
  local f=h.trades and field(j or h.job)
  local r=f and h.trades[f]
  return r and fields:get(f)[r.pick]
end
function R.bonus(h,sk)
  local e=R.spec(h)
  return e and e[2]==sk and 8 or 0
end
function R.member(h,i)
  local j=h.job
  local id=j and j.team and j.team[i]
  if id then
    for _,p in ipairs(h.pp) do
      if p.uid==id and p.work==j.plot and p.town==j.town then return p end
    end
  end
end
function R.support(h)
  local points=(h.burnout or 0)>=60 and -10 or 0
  for i=1,3 do
    local p=R.member(h,i)
    if p then
      local f=p.rs
      points=points+S.clamp((p.rel+(f and f.tr-f.rs or 0)-20)//12,-6,6)*(i==1 and 2 or 1)
    end
  end
  return points+S.School.support(h)
end
function R.shift(h,t,day)
  day=day or S.st.day
  local j=h.job
  local f=field(j)
  if not f or j.town~=t.id or j.trained==day then return end
  j.trained=day
  if not h.firstShift then h.firstShift=day; S.Archive.keep(1) end
  h.trades=h.trades or {}
  local r=h.trades[f] or {days=0}
  h.trades[f]=r; r.days=r.days+1
  local e=fields:get(f)[r.pick]
  if e and r.days%6==0 then C.learn(e[2],2,'teacher') end
  -- Introductions are part of the first shifts. Never evict someone for a colleague.
  if h.town~=t.id then return end
  j.team=j.team or {}
  if j.intro and j.intro>S.st.day then return end
  local used={}
  for i=1,3 do local p=R.member(h,i); if p then used[p]=true end end
  for i=1,3 do
    if not R.member(h,i) then
      local person
      for _,p in ipairs(h.pp) do
        if p.work==j.plot and p.town==t.id and p.age>=16 and not used[p] and not p.kin and not p.mate then person=p; break end
      end
      if not person and #h.pp<P.MAX() then person=P.chance(t,j.plot,100) end
      if person and person.work==j.plot then
        j.team[i]=S.Memory.id(person)
        if i==3 then local feelings=S.Memory.feel(person); feelings.rs=math.min(100,feelings.rs+15) end
      end
      j.intro=S.st.day+2
      return
    end
  end
  j.intro=S.st.day+28
end
local function need(h,t,i,n)
  local j=h.job
  local f=field(j)
  if not f or t.id~=j.town or not fields:get(f)[n] then return L('Нужно быть на месте работы.','Return to your workplace.') end
  local r=h.trades and h.trades[f]
  if not r or r.days<12 then return L('Нужно 12 смен по профилю.','Work 12 shifts in the field.') end
  if r.pick==n then return L('Уже выбрано.','Already chosen.') end
  if r.next and r.next>S.st.day then return S.F(L('Сменить через {1} дн.','Change in {1} days.'),r.next-S.st.day) end
end
A.register('specialize','career',{'Выбрать профиль','Specialize'},{mins=120,tire=8,test=need,run=function(h,t,i,n)
  local f=field(h.job)
  local r=h.trades[f]
  r.pick,r.next=n,S.st.day+84
  return S.T(fields:get(f)[n][1])..L(' · доплата 5%',' · 5% premium')
end})
local roles={{'Руководитель','Supervisor'},{'Напарник','Colleague'},{'Соперник','Rival'}}
local acts={{'Попросить совета','Seek advice'},{'Подменить коллегу','Cover for a colleague'},{'Помириться','Make peace'},{'Свалить вину','Shift the blame'}}
A.register('teamwork','career',{'Коллектив','Team'},{mins=60,tire=8,test=function(h,t,i,n)
  if not n or not R.member(h,math.min(3,n)) or h.job.town~=t.id then return L('Коллеги нет рядом.','Colleague unavailable.') end
  if (h.teamNext or 0)>S.st.day then return L('Раз в неделю.','Once a week.') end
end,run=function(h,t,i,n)
  local p=R.member(h,math.min(3,n))
  h.teamNext=S.st.day+7
  local m=S.Memory
  if n==4 then
    m.remember(p,'betray'); p.rel=math.max(0,p.rel-20)
    S.Secret.add('betray',t.id,p); S.Self.mark('faithless')
    S.Mind.change(h,-8); h.hasRec=true
    return L('Вы получили рекомендацию. Соперник запомнил оговор.','You got a reference. Your rival remembers the lie.')
  end
  if n==2 then
    m.remember(p,'stood'); p.rel=math.min(100,p.rel+10); S.Self.mark('loyal'); S.Mind.change(h,4)
    return L('Напарник в долгу. Стресс +4.','Your colleague owes you. Stress +4.')
  end
  local r,odds,parts=C.roll({s={5,10},sk=n==1 and 'teach' or 'talk',p=p,dom='work',d=m.feel(p).rs//3},'team'..n)
  if r>=0 then
    p.rel=math.min(100,p.rel+8); local feel=m.feel(p); feel.tr=math.min(100,feel.tr+8)
    if n==1 then local e=R.spec(h); C.learn(e and e[2] or 'lead',4,'teacher')
    else feel.rs=math.max(0,feel.rs-25) end
  else S.Mind.change(h,4) end
  return (r<0 and L('Разговор не сложился.','The talk went badly.') or n==1 and L('Вы усвоили урок.','You learnt a lesson.') or L('Обиды утихли.','Tensions eased.'))..'\n'..C.say(r,odds,parts)
end})
U.screens.career=function()
  local h=S.st.hero
  local b={{'h',L('Специализация','Specialization')}}
  local f=field(h.job)
  if not f then return b end
  local r=h.trades and h.trades[f]
  b[#b+1]={'r',L('Смен по профилю','Shifts in field'),tostring(r and r.days or 0)}
  b[#b+1]={'t',L('После 12 смен выберите профиль. Оклад +5%, преимущество в проверках навыка, практика каждые 6 смен. Смена профиля раз в 84 дня.','Choose after 12 shifts. Gain 5% pay, an advantage in skill checks and practice every 6 shifts. Switch every 84 days.')}
  for i,e in ipairs(fields:get(f)) do
    b[#b+1]=U.action('specialize',nil,i,S.T(e[1]),S.T(C.SK[C.SKBY[e[2]]][2]))
  end
  return b
end
U.screens.team=function()
  local h=S.st.hero
  local b={{'h',L('Коллектив','Team')},{'s',L('Отношения и выгорание влияют на повышение. Одно дело в неделю.','Relationships and burnout affect promotion. One action per week.')}}
  b[#b+1]={'b',L('Наставники и ученики','Mentors and pupils'),U.link('schoolmates')}
  for i,role in ipairs(roles) do
    local p=R.member(h,i)
    b[#b+1]={'r',S.T(role),p and P.name(p) or L('пока незнакомы','not met yet')}
    if p then
      b[#b+1]={'bar',L('Отношения','Relationship'),p.rel,p.rel}
      b[#b+1]=U.action('teamwork',nil,i,S.T(acts[i]))
      if i==3 then b[#b+1]=U.action('teamwork',nil,4,S.T(acts[4])) end
    end
  end
  return b
end
