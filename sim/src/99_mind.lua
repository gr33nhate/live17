-- Pressure changes daily. Exhaustion accumulates only under sustained strain.
local S=Sim
local U,L,A,H,C=S.U,S.L,S.A,S.Hero,S.Check
local M={}
S.Mind=M
function M.change(h,s,b)
  local a,z=h.stress or 0,h.burnout or 0
  h.stress,h.burnout=S.clamp(a+s,0,100),S.clamp(z+(b or 0),0,100)
  if a<80 and h.stress>=80 or z<60 and h.burnout>=60 then h.strain=true end
  if h.stress<80 and h.burnout<60 then h.strain=nil end
end
function M.night(where)
  local st,h=S.st,S.st.hero
  if not h or h.dead or h.mindDay==st.day then return end
  h.mindDay=st.day
  local worked=h.workDay==st.day-1
  local pace=st.wk and st.wk.tempo or 2
  local d=worked and (pace==3 and 7 or pace==1 and -2 or 1) or -8
  if h.ill then d=d+3 end
  if h.food<25 then d=d+3 end
  if where=='street' then d=d+4 end
  if h.jail then d=d+6 end
  if d>1 then d=math.max(1,d-S.clamp(C.q(13),-2,2)) end
  local high=(h.stress or 0)>=65
  M.change(h,d,not worked and -5 or high and 3 or -1)
  if h.burnout>=60 then h.energy=math.max(0,h.energy-8) end
  if h.stress>=80 then H.fx({mood=-2}) end
end
S.on('night',M.night)
A.register('quiet','leisure',{'Тихий вечер','Quiet evening'},{mins=120,once=true,run=function(h)
  M.change(h,-16,-5); H.fx({mood=5,energy=10})
  return L('Вы отдохнули. Стресс -16, выгорание -5.','You rested. Stress -16, burnout -5.')
end})
-- label, skill, material cost, relief, aptitude. Every fifth outing has an extra effect.
local list={
  {{'Рыбалка','Fishing'},'surv',2,9,9},{{'Охота','Hunting'},'shoot',9,6,3},
  {{'Шахматы','Chess'},'mind',0,6,4},{{'Спорт','Sports'},'fight',0,7,2},
  {{'Музыка','Music'},'speech',4,10,5},{{'Живопись','Painting'},'probe',6,10,9},
  {{'Фотография','Photography'},'probe',8,8,3},{{'Коллекции','Collecting'},'trade',10,7,6},
  {{'Садоводство','Gardening'},'surv',3,9,2},{{'Писательство','Writing'},'speech',1,8,4},
  {{'Путешествия','Travel'},'drive',0,10,9}}
M.list=list
local function cost(e) return S.px(e[3]) end
local function can(h,t,i,n)
  local e=list[n]
  if not e then return L('Выберите увлечение.','Choose a hobby.') end
  if n==11 and (h.town==(h.startTown or h.born) or h.visited and h.visited[h.town]) then
    return L('Исследуйте другой город. Один раз в каждом.','Explore another town. Once per town.')
  end
  if n==1 and S.W.around(t,'w')==0 then return L('Нужен водоём.','Requires water nearby.') end
  if n==2 and S.W.around(t,'f')==0 then return L('Рядом нет леса.','No forest nearby.') end
  if n==7 and S.year()<1888 then return L('Доступно с 1888 года.','Available from 1888.') end
  if n==9 and not (h.home and h.home.town==t.id) then return L('Нужен дом в городе.','Needs a local home.') end
  if h.cash<cost(e) then return L('Не хватает денег.','Not enough cash.') end
end
A.register('hobby','leisure',{'Посвятить час','Spend an hour'},{mins=60,tire=5,once=true,test=can,run=function(h,t,i,n)
  local e=list[n]
  if cost(e)>0 then S.pay('hero',{t.id,'biz'},cost(e),'hobby') end
  h.hobbies=h.hobbies or {}
  local count=(h.hobbies[n] or 0)+1
  h.hobbies[n]=count
  if n==11 then
    h.visited=h.visited or {}; h.visited[t.id]=true
    S.Archive.keep(6)
    local p=S.Memory.meet(t,20+S.rnd(35))
    if p then p.rel=math.max(20,p.rel) end
  end
  M.change(h,-e[4],-1)
  H.fx({mood=4})
  local gain=C.learn(e[2],2)
  local msg=S.T(e[1])..' · '..S.T(C.SK[C.SKBY[e[2]]][2])..' +'..gain
  if count%5==0 then
    local r,odds,parts=C.roll({s={e[5],6},sk=e[2],d=5},'hobby'..n)
    if r>=0 then
      if n==1 or n==2 or n==9 then
        h.stock=h.stock+3; msg=msg..L(' · +3 порции',' · +3 meals')
      elseif n==4 then H.fx({health=3}); msg=msg..L(' · здоровье +3',' · health +3')
      elseif n==3 or n==8 then
        local p=S.Memory.meet(t,18+S.rnd(40))
        if p then p.rel=25; msg=msg..' · '..S.People.name(p) end
      else
        S.Self.fame(t.id,2); S.Rep.add(n==7 and 'press' or 'intel',2,true)
        msg=msg..L(' · известность +2',' · fame +2')
      end
    end
    msg=msg..'\n'..C.say(r,odds,parts)
  end
  return msg
end})
function M.rows(b,h)
  b[#b+1]={'bar',L('Стресс','Stress'),h.stress or 0,h.stress or 0}
  b[#b+1]={'bar',L('Выгорание','Burnout'),h.burnout or 0,h.burnout or 0}
end
U.screens.leisure=function()
  local h=S.st.hero
  local b={{'h',L('Отдых и увлечения','Rest and hobbies')}}
  M.rows(b,h)
  b[#b+1]={'s',L('От 50 стресс мешает проверкам. При стрессе от 65 смены ведут к выгоранию. С 60 выгорания падают силы и шансы на работе. Отдыхайте или снижайте темп.','At 50+ stress, checks get harder. Shifts at 65+ stress cause burnout. At 60+ burnout you lose energy and work suffers. Rest or slow down.')}
  b[#b+1]=U.action('quiet')
  for i,e in ipairs(list) do
    b[#b+1]={'b',S.T(e[1])..(h.favorite==i and ' *' or ''),function() U.go('pastime',i) end,
      S.T(C.SK[C.SKBY[e[2]]][2])..' · '..(h.hobbies and h.hobbies[i] or 0)}
  end
  return b
end
U.screens.pastime=function(n)
  n=list[n] and n or 1
  local h,e=S.st.hero,list[n]
  local b={{'h',S.T(e[1])},{'r',L('Материалы','Materials'),S.money(cost(e))},{'r',L('Стресс','Stress'),'-'..e[4]},
    {'r',S.T(C.SK[C.SKBY[e[2]]][2]),tostring(C.sk(e[2]))},
    {'t',L('Каждое пятое занятие даёт шанс на награду. Любимое занятие можно включить в распорядок.','Every fifth session offers a reward. Add your favourite to your routine.')},
    U.action('hobby',nil,n),{'b',h.favorite==n and L('Выбрано для плана','Selected for routine') or L('Сделать любимым','Set as favourite'),function() h.favorite=n; S.save() end},
    {'b',L('Распорядок','Routine'),U.link('schedule')}}
  return b
end
U.dealsMore[#U.dealsMore+1]={{'Увлечения','Hobbies'},'leisure'}
