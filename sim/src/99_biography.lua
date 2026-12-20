-- Lifetime records travel with one character. Keep old games honest about when accounting began.
local S=Sim
local L,U,H,T,A=S.L,S.U,S.Hero,S.Town,S.A
local M={}
S.Bio=M
function M.record(h,debit,sum)
  local w=S.st.wk
  local r=w and (w.pending or (w.rem or 0)>0 and w.report)
  if r and h==S.st.hero then
    local key=debit and 'outflow' or 'inflow'
    if not w.pending then key='pause'..key end
    r[key]=(r[key] or 0)+sum
  end
  local k=debit and 'spentLife' or 'earnedLife'
  local v=h[k] or {0,0}
  local low=v[2]+sum%100000000
  v[1],v[2]=v[1]+sum//100000000+low//100000000,low%100000000
  h[k]=v
end
local function money(v)
  if v and v[1]>0 then return '$'..v[1]..string.format('%06d.%02d',v[2]//100,v[2]%100) end
  return S.money(v and v[2] or 0)
end
function M.post(h)
  local j=h.job
  if not j then return end
  h.posts=h.posts or {}
  local l=h.posts
  local prev=l[#l]
  local k=T.at(S.st.towns[j.town],j.plot)
  if not k or prev and prev.k==k.id and prev.tier==j.tier and prev.town==j.town and prev.plot==j.plot then return end
  if #l==10 then table.remove(l,1) end
  l[#l+1]={town=j.town,k=k.id,plot=j.plot,tier=j.tier,day=S.st.day}
end
local function init(st)
  local h=st.hero
  if not h then return end
  h.sinceBio=h.sinceBio or st.day
  h.startTown=h.startTown or h.town
  h.settled=h.settled or (h.home and h.home.town or h.town)
end
M.init=init
S.on('load',init)
S.on('begin',function() init(S.st); M.post(S.st.hero) end)
function M.event(kind)
  local h=S.st.hero
  h.periods=h.periods or {}
  h.periods[kind]=(h.periods[kind] or 0)+1
end
local function row(b,ru,en,v) b[#b+1]={'r',L(ru,en),tostring(v)} end
U.screens.biography=function()
  local st,h=S.st,S.st.hero
  local b={{'h',H.name()},{'s',S.Secret.title(h)}}
  row(b,'Возраст','Age',H.age())
  row(b,'Происхождение','Origin',S.Story.originTitle() or T.name(st.towns[h.born or h.startTown or h.town]))
  row(b,'Образование','Education',h.edu..'/3')
  row(b,'Смен за жизнь','Shifts worked',h.shifts)
  row(b,'Построено','Buildings built',h.built or 0)
  for _,j in ipairs(h.posts or {}) do
    local t=st.towns[j.town]
    b[#b+1]={'s',(st.y0+j.day//336)..' · '..T.name(t)..' · '..S.Work.postName(j.k,j.plot,j.tier,st.y0+j.day//336)}
  end
  b[#b+1]={'s',S.F(L('Движение денег с {1} года без переводов между своими счетами.','Cash flow since {1}, excluding transfers between your accounts.'),st.y0+(h.sinceBio or st.day)//336)}
  row(b,'Получено','Received',money(h.earnedLife))
  row(b,'Потрачено','Spent',money(h.spentLife))
  row(b,'Деньги и вклад','Cash and savings',S.money(h.cash+h.bank))
  row(b,'Дети','Children',#(st.fam and st.fam.kids or {}))
  row(b,'Знакомые','Contacts',#h.pp)
  local best
  for _,p in ipairs(h.pp) do if not best or p.rel>best.rel then best=p end end
  if best then
    row(b,'Самый близкий','Closest contact',S.People.name(best))
    if h.dead and best.rel>=60 then b[#b+1]={'s',S.F(L('{1} бережёт память о вас.','{1} cherishes your memory.'),S.People.name(best))} end
  end
  row(b,'Спасено жизней','Lives saved',S.Check.n('saved'))
  row(b,'Выпущено учеников','Pupils taught',S.Check.n('taught'))
  row(b,'Сдержано обещаний','Promises kept',S.Check.n('kept'))
  row(b,'Судебные дела','Legal cases',h.cases or 0)
  for _,id in ipairs(S.Press.history) do
    local n=h.periods and h.periods[id]
    if n then b[#b+1]={'r',S.T(S.Press.KINDS:get(id).t),tostring(n)} end
  end
  if h.dead then row(b,'Причина смерти','Cause of death',S.T(H.CAUSE[h.dead.cause] or H.CAUSE.ill)) end
  b[#b+1]={'g',{L('Поступки','Deeds'),U.link('deeds')},{L('Истории','Stories'),U.link('chapters')},
    {L('Особенности','Traits'),U.link('perks')},{L('Репутация','Standing'),U.link('rep')}}
  return b
end
-- A move of residence starts adjustment. A visit, a train change and daily commuting do not.
local function district(h)
  if h.home and h.home.town==h.town then return S.Civic.wardInfo(H.town(),1+(h.home.plot-1)//36) end
end
function M.speed(h)
  local n,family=0,false
  for _,p in ipairs(h.pp) do
    if p.town==h.town then n=n+1; family=family or p.kin or p.mate end
  end
  return 1+math.min(2,n)+(family and 2 or 0)+(h.job and h.job.town==h.town and 1 or 0)
    +((h.fame and h.fame[h.town] or 0)>=20 and 1 or 0)+(h.cash+h.bank>=1000 and 1 or 0)
end
function M.adjust()
  local h,st=S.st.hero,S.st
  if not h or h.dead or h.jail or h.army or st.way then return end
  if not h.home or h.home.town~=h.town or h.homeDay==st.day then return end
  h.homeDay=st.day
  if h.settled~=h.town then
    h.settled,h.adjust=h.town,56
    S.news({'Переезд в город {1}. Пора знакомиться с соседями.','You moved to {1}. Time to meet neighbours.'},0,T.pair(H.town()))
  end
  if (h.adjust or 0)>0 then
    h.adjust=math.max(0,h.adjust-M.speed(h))
    if h.adjust==0 then
      S.Mind.change(h,-10); S.Self.fame(h.town,2)
      S.news({'Теперь вы свой человек в городе {1}.','You feel at home in {1}.'},0,T.pair(H.town()))
    elseif st.day%7==0 then S.Mind.change(h,5) end
  end
  if st.day%28~=0 then return end
  local q=district(h)
  if q.clean<=3 then H.fx({clean=-6}) elseif q.clean>=8 then H.fx({clean=5}) end
  if q.safe<=3 then S.Mind.change(h,4) end
  if q.prestige>=7 and #h.pp<S.People.MAX() then S.People.chance(H.town(),h.home.plot,35) end
end
S.on('night',M.adjust)
function M.penalty(h,t)
  return h.settled==t.id and (h.adjust or 0)>0 and ((h.adjust+9)//10) or 0
end
A.register('neighbours','relocate',{'Знакомиться с соседями','Meet the neighbours'},{home=true,once=true,mins=60,tire=6,
  run=function(h,t)
    local q=district(h)
    if h.settled==h.town and (h.adjust or 0)>0 then h.adjust=math.max(1,h.adjust-5) end
    local p=S.People.chance(t,h.home.plot,math.min(90,35+q.services*4+q.prestige*2))
    if p then p.rel=math.min(100,p.rel+6); return S.People.name(p) end
    S.Mind.change(h,-2)
    return L('Вы освоились на соседних улицах.','The streets feel more familiar.')
  end})
function M.rows(b,h)
  if h.settled==h.town and (h.adjust or 0)>0 then
    b[#b+1]={'bar',L('Адаптация','Adjustment'),(56-h.adjust)*100//56}
    b[#b+1]={'s',S.F(L('На новом месте труднее устроиться. Осталось около {1} дн. дома.','It is harder to get hired here. About {1} days at home left.'),(h.adjust+M.speed(h)-1)//M.speed(h))}
  end
  b[#b+1]={'b',L('Районы города','Districts'),U.link('wards')}
  if h.home and h.home.town==h.town then b[#b+1]=U.action('neighbours') end
end
