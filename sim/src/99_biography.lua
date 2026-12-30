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
S.on('begin',function() init(S.st); M.post(S.st.hero) end)
function M.event(kind)
  local h=S.st.hero
  h.periods=h.periods or {}
  h.periods[kind]=(h.periods[kind] or 0)+1
end
-- The turning points of a life: { day, kind, name }. The paper of the last day and the hall of fame begin with them.
local MILE=S.data({
  story={1,{'История «{1}» дошла до конца.','"{1}" came to its end.'}},
  home={3,{'Появился свой дом: {1}.','A home of your own: {1}.'}},
  wed={4,{'Свадьба: {1}.','The wedding: {1}.'}},
  kid={3,{'Родился ребёнок: {1}.','A child was born: {1}.'}},
  grand={3,{'Появился внук или внучка: {1}.','A grandchild was born: {1}.'}},
  mayor={5,{'Город выбрал вас мэром: {1}.','The town elected you mayor: {1}.'}},
  opus={5,{'Дело жизни закончено: {1}.','The work of your life was finished: {1}.'}},
})
-- a text written out: { рус, eng, z = 中文 } and the language of the screen under the key of S.how[4]. Another language is read only when the bank goes by line, otherwise the text of the screen stands for both
local function plain(p)
  if type(p)~='table' then return {p or '',p or ''} end
  local here,out=S.T(p),{}
  for i,l in ipairs{'ru','en','zh'} do
    local s=here
    if l~=S.lang and S.bankMode=='line' then s=S.within(l,S.T,p) or here end
    if i<3 then out[i]=s else out.z=s end
  end
  local own=S.how[4]
  if own then out[own]=here end
  return out
end
function M.mile(kind,name)
  local h=S.st.hero
  local l=h.miles or {}
  h.miles=l
  local n=0
  for _,e in ipairs(l) do if e[2]==kind then n=n+1 end end
  if n<(kind=='kid' and 3 or 2) then l[#l+1]={S.st.day,kind,plain(name)} end
end
-- the weightiest ones in the order of the years: { year, рус, eng }
function M.miles(top)
  local h=S.st.hero
  local pick,out={}, {}
  for i,e in ipairs(h.miles or {}) do pick[i]={i,MILE:get(e[2])[1]} end
  table.sort(pick,function(a,b) if a[2]~=b[2] then return a[2]>b[2] end return a[1]<b[1] end)
  for i=#pick,top+1,-1 do pick[i]=nil end
  table.sort(pick,function(a,b) return a[1]<b[1] end)
  for i,q in ipairs(pick) do
    local e=h.miles[q[1]]
    local x=plain(MILE:get(e[2])[2])
    out[i]={S.st.y0+e[1]//336,S.F(x[1],e[3][1]),S.F(x[2],e[3][2]),z=S.F(x.z,e[3].z or e[3][2])}
    local own=S.how[4]
    if own then out[i][own]=S.F(x[own],e[3][own] or e[3][2]) end
  end
  return out
end
local function row(b,name,v) b[#b+1]={'r',name,tostring(v)} end
U.screens.biography=function()
  local st,h=S.st,S.st.hero
  local b={{'h',H.name()},{'s',S.Secret.title(h)}}
  row(b,L('Возраст','Age'),H.age())
  row(b,L('Происхождение','Origin'),S.Story.originTitle() or T.name(st.towns[h.born or h.startTown or h.town]))
  row(b,L('Образование','Education'),h.edu..'/3')
  row(b,L('Смен за жизнь','Shifts worked'),h.shifts)
  row(b,L('Построено','Buildings built'),h.built or 0)
  for _,j in ipairs(h.posts or {}) do
    local t=st.towns[j.town]
    b[#b+1]={'s',(st.y0+j.day//336)..' · '..T.name(t)..' · '..S.Work.postName(j.k,j.plot,j.tier,st.y0+j.day//336)}
  end
  b[#b+1]={'s',S.F(L('Движение денег с {1} года без переводов между своими счетами.','Cash flow since {1}, excluding transfers between your accounts.'),st.y0+(h.sinceBio or st.day)//336)}
  row(b,L('Получено','Received'),money(h.earnedLife))
  row(b,L('Потрачено','Spent'),money(h.spentLife))
  row(b,L('Деньги и вклад','Cash and savings'),S.money(h.cash+h.bank))
  row(b,L('Дети','Children'),#(st.fam and st.fam.kids or {}))
  if st.fam and st.fam.gk and st.fam.gk[1] then row(b,L('Внуки','Grandchildren'),#st.fam.gk) end
  row(b,L('Знакомые','Contacts'),#h.pp)
  local best
  for _,p in ipairs(h.pp) do if not best or p.rel>best.rel then best=p end end
  if best then
    row(b,L('Самый близкий','Closest contact'),S.People.name(best))
    if h.dead and best.rel>=60 then b[#b+1]={'s',S.F(L('{1} бережёт память о вас.','{1} cherishes your memory.'),S.People.name(best))} end
  end
  row(b,L('Спасено жизней','Lives saved'),S.Check.n('saved'))
  row(b,L('Выпущено учеников','Pupils taught'),S.Check.n('taught'))
  row(b,L('Сдержано обещаний','Promises kept'),S.Check.n('kept'))
  row(b,L('Судебные дела','Legal cases'),h.cases or 0)
  for _,id in ipairs(S.Press.history) do
    local n=h.periods and h.periods[id]
    if n then b[#b+1]={'r',S.T(S.Press.KINDS:get(id).t),tostring(n)} end
  end
  if h.dead then row(b,L('Причина смерти','Cause of death'),S.T(H.CAUSE[h.dead.cause] or H.CAUSE.ill)) end
  b[#b+1]={'g',{L('Поступки','Deeds'),U.link('deeds')},{L('Истории','Stories'),U.link('chapters')},
    {L('Особенности','Traits'),U.link('perks')},{L('Репутация','Standing'),U.link('rep')}}
  return b
end
-- A move of residence starts adjustment. A visit, a train change and daily commuting do not.
local function district(h)
  if h.home and h.home.town==h.town then return S.Civic.wardInfo(H.town(),T.wardOf(h.home.plot)) end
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
