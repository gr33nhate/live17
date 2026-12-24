return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,_,T,G=a.U,a.L,a.People,a.A,a.Town
local V,L,N=a.clamp,math.min,math.max
local O={}a.Memory=O
local aH={assisted={{'2pP','2pP'},38,{gr=4,tr=3}},studyGroup={{'2pQ','2pQ'},40,{tr=6,rp=6}},
guide={{'2pR','2pR'},65,{tr=8,rp=5}},partners={{'2pS','2pS'},80,{tr=15,rp=10}},help={{'2pT','2pT'},60,{gr=20,tr=5}},loan={{'2pU','2pU'},50,{gr=10}},paid={{'2pV','2pV'},40,{tr=15}},refuse={{'2pW','2pW'},50,{rs=15,tr=-5}},
doctor={{'14F','14F'},70,{gr=15,rp=5}},saved={{'2pX','2pX'},95,{gr=40,rp=20,tr=10}},betray={{'2oX','2oX'},90,{rs=40,tr=-30}},threat={{'2pY','2pY'},70,{fe=30,rs=15}},study={{'2pZ','2pZ'},90,{gr=35,rp=10,tr=10}},taught={{'2pa','2pa'},80,{gr=20,rp=20}},
witness={{'2pb','2pb'},90,{rp=-20,fe=10}},wronged={{'2pc','2pc'},70,{rs=25}},stood={{'2pd','2pd'},75,{gr=20,rp=15,tr=10}},rescue={{'2pe','2pe'},70,{gr=20,rp=10}},
kept={{'2pf','2pf'},60,{tr=15,gr=5}},broke={{'2pg','2pg'},70,{tr=-25,rs=20}},}O.KIND=aH
local aU=zCc(8002);
function O.last(g)return g.mem and g.mem[#g.mem]end
a.on('load',zCc(8003))O.feel=zCc(5163);
O.remember=zCc(5164);
local jq=zCc(8004);
T.register('help_friend','people',{'2ph','2ph'},{mins=30,test=zCc(8005),run=zCc(8006)})T.register('pay_school','people',{'2pm','2pm'},{mins=30,test=zCc(8007),run=zCc(8008)})O.atPlot=zCc(5910);
local be=zCc(2818);
local ED=zCc(8009);
O.week=zCc(2591);
a.on('week',O.week)local rH={'hospital','clinic','school','university','offices','paper','court'}a.on('year',zCc(8010))local Cy=_.chance
_.chance=zCc(4133);
O.meet=zCc(8011);
local AV={{'tr',{'1UU','1UU'}},{'rp',{'1mz','1mz'}},{'gr',{'2px','2px'}},{'fe',{'2py','2py'}},{'rs',{'2pz','2pz'}}}
local Ex=zCc(8012);
s.personMore[#s.personMore+1]=zCc(8013)
O.id=zCc(2592);
O.protected=zCc(8014);

Sim.coldEnv[2621]=function()return ED,G,L,O,_,a,aH,aU,be end
Sim.coldEnv[2877]=function()return a end
Sim.coldEnv[4157]=function()return Cy,V,a end
Sim.coldEnv[5181]=function()return O,V,a,aH end
Sim.coldEnv[5949]=function()return O,a end
Sim.coldEnv[7997]=function()return AV,Ex,G,L,N,O,_,a,aH,aU,be,d,jq,rH,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,T,aP,U=a.U,a.L,a.A,a.Hero,a.Check
local O={}a.Mind=O
function O.change(c,n,e)local i,H=c.stress or 0,c.burnout or 0
c.stress,c.burnout=a.clamp(i+n,0,100),a.clamp(H+(e or 0),0,100)if i<80 and c.stress>=80 or H<60 and c.burnout>=60 then c.strain=true end
if c.stress<80 and c.burnout<60 then c.strain=nil end
end
function O.night(cM)local q,c=a.st,a.st.hero
if not c or c.dead or c.mindDay==q.day then return end
c.mindDay=q.day
local fI=c.workDay==q.day-1
local m5=q.wk and q.wk.tempo or 2
local v=fI and(m5==3 and 7 or m5==1 and-2 or 1)or-8
if c.ill then v=v+3 end
if c.food<25 then v=v+3 end
if cM=='street'then v=v+4 end
if c.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local DG=(c.stress or 0)>=65
O.change(c,v,not fI and-5 or DG and 3 or-1)if c.burnout>=60 then c.energy=math.max(0,c.energy-8)end
if c.stress>=80 then aP.fx({mood=-2})end
end
a.on('night',O.night)T.register('quiet','leisure',{'2q9','2q9'},{mins=120,once=true,run=zCc(8015)})local R={{{'0cI','0cI'},'surv',2,9,9},{{'2qB','2qB'},'shoot',9,6,3},{{'2qC','2qC'},'mind',0,6,4},{{'2qD','2qD'},'fight',0,7,2},{{'1uZ','1uZ'},'speech',4,10,5},{{'2qE','2qE'},'probe',6,10,9},{{'2qF','2qF'},'probe',8,8,3},{{'2qG','2qG'},'trade',10,7,6},
{{'2qH','2qH'},'surv',3,9,2},{{'2qI','2qI'},'speech',1,8,4},{{'2qJ','2qJ'},'drive',0,10,9}}O.list=R
local function al(u)return a.px(u[3])end
local aF=zCc(4629);
T.register('hobby','leisure',{'2qR','2qR'},{mins=60,tire=5,once=true,test=aF,run=zCc(8016)})O.rows=zCc(4891);
s.screens.leisure=zCc(4417)
s.screens.pastime=zCc(4630)
s.dealsMore[#s.dealsMore+1]={{'2no','2no'},'leisure'}

Sim.coldEnv[4414]=function()return O,R,U,a,d,s end
Sim.coldEnv[4670]=function()return R,U,a,al,d,s end
Sim.coldEnv[4926]=function()return d end
Sim.coldEnv[7998]=function()return O,R,U,a,aP,al,d end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,T,E,w=a.U,a.L,a.A,a.Hero,a.Town
local _={}a.Plan=_
local yn={{{'1Fa','1Fa'},{'2qc','2qc'}},{{'2qd','2qd'},{'2qe','2qe'}},
{{'2n3','2n3'},{'2qf','2qf'}},{{'0FD','0FD'},{'2qg','2qg'}},
{{'079','079'},{'2qh','2qh'}},{{'07A','07A'},{'2qi','2qi'}},{{'2qj','2qj'},{'2qk','2qk'}},
{{'2ql','2ql'},{'2qm','2qm'}},{{'2no','2no'},{'2qn','2qn'}},}function _.get()
local c=a.st.hero
c.plan=c.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return c.plan
end
local function bP(g)return g.mode==8 and(g.days[a.weekday()]or 1)or g.mode
end
function _.market(b)local R=w.find(b,'food')local c5=R[1]local g=a.st.hero.plan
if not g or bP(g)~=3 then return c5 end
for C,j in ipairs(R)do
if T.costOf(T.by.buy_food,b,j)<T.costOf(T.by.buy_food,b,c5)then c5=j end
end
return c5
end
local ta=zCc(8017);
function _.evening(c,b)if not c.plan or c.jail or c.army or a.st.way or a.Scene.waiting()>0 then return end
local g,Y=c.plan,a.st.day
if g.done==Y then return end
local A=bP(g)if A==1 then return end
local aa
if A==2 then
if c.job and c.job.town==b.id and ta(c,60)then
local f=w.at(b,c.job.plot)a.Body.gain(a.Body.jobCraft(f),45)if Y%4==0 then c.skill=math.min(100,c.skill+1)end
aa=true
else aa=T.run(T.by.read)end
elseif A==3 then
if a.weekday()==6 then
local K=(c.cash-math.max(500,g.floor))//2
if K>0 then aa=T.run(T.by.put,nil,K)end
end
elseif A==4 then
local x,fa=a.st.fam
for C,f in ipairs(x and x.kids or{})do
if not f.away and(not fa or f.bond<fa.bond)then fa=f end
end
if fa and c.home and c.home.town==c.town and ta(c,75)then
fa.bond=math.min(100,fa.bond+3)E.fx({mood=4});aa=true
else
for C,p in ipairs(c.pp)do
if(p.kin or p.mate)and T.run(T.by.talk,nil,p)then aa=true;break end
end
end
elseif A==5 then
aa=T.run(T.by.walk)or T.run(T.by.stroll)if aa and c.food>=40 and c.home and c.home.town==c.town then E.fx({health=1})end
elseif A==6 then
aa=c.course and T.run(T.by['study'..c.course.lv])or T.run(T.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for j=1,#b.plots do
local uv=x and x[b.id*1000+j]if uv and w.isOpen(b,j)and w.ownerOf(b.plots[j])==2 and(uv.inspected or-1)<=Y and ta(c,90)then
uv.inspected=Y+7;aa=true;break
end
end
end
if A==9 then
local u=a.Mind.list[c.favorite]if u and c.cash-a.px(u[3])>=g.floor then aa=T.run(T.by.hobby,nil,c.favorite)end
if not aa then aa=T.run(T.by.quiet)end
elseif aa and(A==4 or A==5)then a.Mind.change(c,-6,-1)end
if aa then g.done,g.count=Y,(g.count or 0)+1 end
end
_.stop=zCc(5379);
local zw=zCc(8018);
_.target=zCc(8019);
local function ah(j)return a.T(yn[j][1])end
local qv=zCc(8020);
local oV=zCc(5643);
s.screens.stops=zCc(5644)
local b2={{'2rA','2rA'},{'2rB','2rB'},{'2rC','2rC'},{'2rD','2rD'},{'2rE','2rE'},{'2rF','2rF'},{'11M','11M'}}s.screens.schedule=zCc(5186)
_.rows=zCc(5685);

Sim.coldEnv[5183]=function()return _,a,ah,b2,d,s,yn end
Sim.coldEnv[5439]=function()return E,_,a,bP,d end
Sim.coldEnv[5695]=function()return _,a,ah,d,oV,qv,s,zw end
Sim.coldEnv[7999]=function()return _,a,d,s,zw end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aR,bd,am=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local as=s.screens
local jQ={}a.RPG=jQ
jQ.LIST=a.data(1714,18,18,nil)local hn zZz.hn0=hn;
local a0=zCc(5165);
local DR=zCc(8021);
local Dx=zCc(5166);
local EY=zCc(5167);
am.def('rpg',setmetatable({t=zCc(5168),
x=zCc(5169),},{__index=zCc(5170)}))jQ.pick=zCc(5380);
a.on('night',function()local q=a.st
local c=q and q.hero
if not c or c.dead or c.jail or c.army or c.health<25 or am.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-c.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local f=jQ.pick()if f and am.push('rpg',{k=f})then q.rpg.seen[f]=q.day end
end)local Ba={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function y1(y)return(y+4)*10 end
as.rpg=zCc(4892)
as.perks=zCc(4641)
as.skills=zCc(5398)
as.rep=zCc(4877)

Sim.coldEnv[4672]=function()return a,d end
Sim.coldEnv[4928]=function()return Ba,E,a,aR,bd,d,s,y1 end
Sim.coldEnv[5184]=function()return DR,Dx,E,EY,a,a0,aR,bd,d,jQ,zZz end
Sim.coldEnv[5440]=function()return a,aR,bd,d,jQ end
Sim.coldEnv[8000]=function()return a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,T,_,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local O={}a.School=O
local D9=zCc(8022);
local eU=zCc(8023);
O.lesson=zCc(8024);
local hj=zCc(8025);
local uA=zCc(5187);
local k6=zCc(8026);
T.register('trainPupil','people',{'2u7','2u7'},{mins=90,tire=10,
test=function(c,b,j,g)return k6(c,g)end,run=zCc(8027)})local th=zCc(8028);
local uu=zCc(8029);
a.Scene.def('graduate',{t={'2uD','2uD'},who=th,
x=zCc(8030),o={{{'2uH','2uH'},function(i)return uu(i,1)end},{{'2uI','2uI'},function(i)return uu(i,2)end},
{{'2uJ','2uJ'},function(i)return uu(i,3)end}}})function O.tick()local q,c=a.st,a.st.hero
if c.dead or c.army or c.jail or q.way or a.Scene.waiting()>0 then return end
for C,g in ipairs(c.pp)do
local t=g.grad
if t and not t.result and g.town==c.town and q.day>=t.due then
if not t.exam then
t.level=math.min(100,t.level+5+a.hash(q.seed,t.due,g.uid)%24+U.sk('teach')//6)t.exam=true
end
a.Scene.push('graduate',{uid=g.uid});return
end
end
end
a.on('week',O.tick)O.support=zCc(8031);
local E1={{'2uK','2uK'},{'2uL','2uL'},{'2uM','2uM'}}O.rows=zCc(5188);
s.screens.schoolmates=zCc(5189)
s.personMore[#s.personMore+1]=zCc(8032)

Sim.coldEnv[5185]=function()return E1,O,_,a,d,s,uA end
Sim.coldEnv[8001]=function()return D9,G,U,_,a,d,eU,hj,s,th,uA end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aR,bd,am,_,w=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local as,V,N,L=s.screens,a.clamp,math.max,math.min
local Q=40
local jR={}a.Secret=jR
local l1=zCc(5171);
local eb=zCc(4638);
jR.find=eb
local aH={deal={{'2uT','2uT'},nil,'police'},theft={{'2uU','2uU'},'theft','police'},bribe={{'2uV','2uV'},'bribe','police'},
betray={{'2uW','2uW'},nil,'workers'},illegal={{'2uX','2uX'},'illegal','police'}}jR.add=zCc(5172);
local tC=zCc(8033);
local sL=zCc(8034);
am.def('secret',{t={'2uZ','2uZ'},who=zCc(8035),x=zCc(8036),o={{{'2Wm','2Wm'},zCc(8037),can=zCc(8038)},{{'2ud','2ud'},zCc(8039)},{{'2uh','2uh'},zCc(8040)},{{'2uk','2uk'},zCc(8041),mark='brave'},}})jR.promise=zCc(8042);
local lK=zCc(8043);
local Cp=zCc(8044);
local iQ=zCc(8045);
am.def('remind',{t={'2un','2un'},who=zCc(8046),x=zCc(8047)})a.A.register('repay_promise','people',{'2ur','2ur'},{mins=20,test=zCc(8048),run=zCc(8049)})s.personMore[#s.personMore+1]=zCc(8050)
local function uc(GQ)local q=a.st
local c=q.hero
if not c or c.dead then return end
local aT=c.prom or{}for j=#aT,1,-1 do
local D=aT[j]local g=eb(D.w)if not g then table.remove(aT,j)elseif q.day>D.due then Cp(j,D,g)elseif D.k=='visit'and not(q.way or c.jail or c.army)and c.town==g.town then lK(j,g);a.Press.note('life',{'2ut','2ut'},0,_.full(g),g.f and'а'or'')
elseif not GQ and not D.told and D.due-q.day<=7 then
if not D.uid then c.promiseId=(c.promiseId or 0)+1;D.uid=c.promiseId end
D.told=am.push('remind',{uid=D.uid})or nil
end
end
end
jR.arrival=function()uc(true)end
a.on('night',function()uc()end)
jR.week=zCc(2593);
a.on('week',jR.week)as.duties=zCc(3633)
s.dealsMore[#s.dealsMore+1]={{'2uu','2uu'},'duties'}local wi=a.Legacy and a.Legacy.bequeath
if wi then
a.Legacy.bequeath=zCc(8051)
end
jR.title=zCc(3343);
local n_=as.dead
as.dead=zCc(8052)

Sim.coldEnv[2626]=function()return a,am,eb,tC,uc end
Sim.coldEnv[3394]=function()return a,aR,bd,d end
Sim.coldEnv[3650]=function()return N,Q,_,a,d,eb,w end
Sim.coldEnv[4674]=function()return a end
Sim.coldEnv[5186]=function()return a,l1 end
Sim.coldEnv[8002]=function()return L,N,Q,_,a,aH,aR,bd,d,eb,iQ,jR,l1,lK,n_,s,sL,tC,w,wi end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,T,G,aP=a.U,a.L,a.A,a.Town,a.Hero
local O={}a.Trade=O
local lJ={{{'2vE','2vE'},{'2vF','2vF'}},
{{'2vG','2vG'},{'2vH','2vH'}},{{'2vI','2vI'},{'2vJ','2vJ'}},
{{'2vK','2vK'},{'2vL','2vL'}},{{'2vM','2vM'},{'2vN','2vN'}},
{{'2vO','2vO'},{'2vP','2vP'}},{{'2vQ','2vQ'},{'2vR','2vR'}},
{{'2vS','2vS'},{'2vT','2vT'}}}local k7=zCc(5672);
function O.pass(i,e)local c=a.st and a.st.hero
return c and c.job and c.job.town==c.railTown and(c.railUntil or 0)>a.st.day
and(i==c.railTown or e==c.railTown)and k7(c)==6
end
local hi=zCc(8053);
local Gp=T.register('trade_task','trade',{'2vU','2vU'},{job=true,mins=120,tire=12,test=zCc(8054),run=zCc(8055)})a.on('night',function()local c=a.st.hero
if c.pupils and c.pupils<=a.st.day then
c.hasRec,c.pupils=true,nil
a.Press.note('life',{'2vc','2vc'},0)end
end)s.screens.trade_skill=zCc(5673)

Sim.coldEnv[5699]=function()return G,Gp,O,a,aP,d,k7,lJ,s end
Sim.coldEnv[8003]=function()return G,a,aP,d,hi,k7,lJ end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ag,am=a.L,a.Family,a.Scene
local jg=zCc(8056);
local oJ=zCc(8057);
local gC=zCc(8058);
local function fC(k,aU)local function aF(i)local c=a.st.hero
if k==4 then return end
if not jg(i)then return d(-11883)end
if c.cash<i.cost then return d(-226)end
if k==3 and a.Check.sk('med')<15 and not(c.reading and(c.reading[51]or 0)>=3)then
return d(-11884)
end
end
return{aU,function(i)local g,f=jg(i)local c=a.st.hero
if not g or aF(i)then return d(-11885)end
if k==4 then
for C,p in ipairs(c.pp)do
if p~=g and p.town==c.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;gC(g)return d(-11886)
end
end
a.Mind.change(c,8)return d(-11887)end
a.pay('hero',{k==1 and g.town or c.town,'biz'},i.cost,k==1 and'doctor'or'study')if k==1 then
gC(g);f.bond=math.max(0,f.bond-3)return d(-11888)
end
oJ(f)if k==2 then
a.Mind.change(c,6)return d(-11889)end
local l,aY,a4=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(c,10)
if l>=0 then gC(g)end
return(l>=0 and d(-11890)or d(-11891))..'\n'..a.Check.say(l,aY,a4)end,can=aF}end
am.def('twoBills',{t={'2vq','2vq'},who=function(i)return jg(i)end,
x=zCc(8059),o={fC(1,{'2vt','2vt'}),fC(2,{'2vu','2vu'}),fC(3,{'2vv','2vv'}),fC(4,{'2vw','2vw'})}})a.Household.bills=zCc(2594);
a.on('week',function()a.Household.bills()end)

Sim.coldEnv[2628]=function()return a,ag,am end
Sim.coldEnv[8004]=function()return a,ag,d,jg end
end
do
local a=Sim
a.Incidents={deck=a.data(1732,350,350,nil)}end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local O,U,aP,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local D0={{'367','367'},{'368','368'},{'0FD','0FD'},{'369','369'},{'36A','36A'},{'36B','36B'},{'36C','36C'},{'36D','36D'}}
local sV={60,140,190,240,270,295,325,350}function O.category(z)for j,eI in ipairs(sV)do if z<=eI then return j end end
end
local bz=zCc(5173);
local fa=zCc(5174);
local ac=zCc(2595);
local fb=zCc(5175);
local function gE(z,c,i)if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ac(c)end
if z<=60 then return true end
if z<=140 then
local B=c.job
if not B or B.town~=c.town or not a.Town.isOpen(aP.town(),B.plot)then return end
local eU=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(B)~=eU then return end
if eU==1 then return B.tier>=3 and c.edu>=2 end
if eU==3 then return B.tier>=2 and c.edu>=2 end
return true
end
if z<=160 then
for j,f in ipairs(a.st.fam and a.st.fam.kids or{})do
if not f.away and a.Family.age(f)>=7 and a.Family.age(f)<18 and(not i or fa(i)==f)then return j end
end
return
end
if z<=220 then
for C,g in ipairs(c.pp)do
if g.town==c.town and(not i or i.uid and i.uid==g.uid)then
if z<=175 and g.mate or z>=176 and z<=190 and g.kin or
z>=191 and not g.kin and not g.mate and g.rel>=20 and g.age>=18 then return g end
end
end
return
end
if z<=255 then return true end
if z<=270 then return a.Self.is('record')or a.Self.trail('crook')>0 or a.Rep.get('crime')>=8 or a.Self.class(c)<=2 end
if z<=290 then return aP.age()>=18 end
if z<=295 then return c.mayor==c.town end
if z<=325 then return a.Self.class(c)>=4 and c.cash>=fb(z)end
if z<=340 then return a.Self.class(c)<=2 end
return not c.home and a.Self.class(c)<=2
end
O.fits=gE
local function dn(c)if not c.inc then c.inc={seen={},wait={},last={}}end
return c.inc
end
local F9={56,42,35,56,112,84,84,35}local function Cu(t,c,y,Y)local eL=(sV[t-1]or 0)+1
local bV=sV[t]-eL+1
local lR=a.hash(a.st.seed,Y,t,33)%bV
for k=0,bV-1 do
local z=eL+(lR+17*k)%bV
if k==0 and t==6 and c.mayor==c.town and lR%2==0 then
local iP=291+lR%5
if not y.seen[iP]or Y-y.seen[iP]>=672 then return iP end
end
local eI=y.seen[z]
if(not eI or Y-eI>=672)and gE(z,c)and(#y.wait<8 or not O.deck:get(z)[5])then return z end
end
end
O.pick=zCc(2596);
O.offer=zCc(2597);
local Gd={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}
local sI={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}local nX=zCc(5176);
local Aj=zCc(5177);
local ui=zCc(5178);
local d9=zCc(5179);
local aD=zCc(5180);
local jV={{'36M','36M'},{'36N','36N'},{'36O','36O'},{'36P','36P'},{'36Q','36Q'},{'36R','36R'},
{'36S','36S'},{'36T','36T'}}local jw=zCc(5181);
a.Scene.def('incident',{t=function(i)return a.T(D0[O.category(i.id)])end,who=bz,x=zCc(5182),o={{zCc(5183),aD,can=Aj},{function(i)return a.T(jV[O.category(i.id)])end,jw,can=zCc(5184)},{{'0p5','0p5'},function()end}}})function O.resolve()local c,Y=a.st.hero,a.st.day
if not c.inc or c.dead then return end
local dX=c.inc.wait
for j=#dX,1,-1 do
local i=dX[j]if Y>=i.due then
table.remove(dX,j)if(not i.uid or bz(i))and(not i.kid or fa(i))then
local u=O.deck:get(i.id)local Cz=d9(i,u[7],true)a.Press.tell('life',0,{u[3],u[6]},Cz)U.cnt('followed')end
end
end
end
local m5={{'36X','36X'},{'1Fa','1Fa'},{'36Y','36Y'}}function O.tick()local q,c=a.st,a.st.hero
if not c or c.dead then return end
O.resolve()if c.army or c.jail or q.way or c.health<25 or c.ill and c.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-c.day0<10 then return end
local y=dn(c)if q.day<(y.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=O.pick(c,q.day)if O.offer(z)then
y.day=q.day
y.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else y.next=q.day+5 end
end
a.on('night',O.tick)local Et=s.screens.menu
s.screens.menu=zCc(4613)

Sim.coldEnv[2630]=function()return Cu,F9,O,a,aP,dn,gE end
Sim.coldEnv[4678]=function()return Et,a,d,m5,s end
Sim.coldEnv[5190]=function()return Aj,Gd,O,U,a,aP,bz,d,d9,dn,fa,fb,gE,nX,sI,ui end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aP,_,T,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local es={}a.Pulse=es
es.trait=zCc(5185);
local Ce={5,2,3,6,4,1,4,5}function es.edge(t)return es.trait(Ce[t])end
local fL=zCc(8060);
local yJ=zCc(8061);
a.Scene.def('newchief',{t={'36b','36b'},who=a.Secret.find,
x=function(i)return d(-12710)
end,o={{{'36d','36d'},zCc(8062)},{{'36f','36f'},zCc(8063)},{{'36h','36h'},zCc(8064),can=yJ}}})local nP=zCc(4639);
es.advance=nP
a.on('week',function()local q=a.st
local c=q.hero
if q.day%28~=0 or not c or c.dead then return end
for C,b in ipairs(q.towns)do
local AI,C,lJ=G.labour(b)b.scarcity=lJ>AI and math.min(10,(lJ-AI)*20//lJ)or nil
end
for C,g in ipairs(c.pp)do nP(g,c,q.day//28)end
end)es.about=zCc(8065);
a.Scene.def('division',{t={'36y','36y'},who=a.Secret.find,x={'36z','36z'},
o={{{'36+','36+'},zCc(8066),can=zCc(8067)},
{{'371','371'},zCc(8068)},{{'373','373'},zCc(8069),can=zCc(8070)}}})es.inherit=zCc(8071);
local sn={{'0vx','0vx'},{'0vy','0vy'},{'0vz','0vz'},{'375','375'}}
function es.tree(e,c)for C,g in ipairs(c.pp)do
if g.sibling then e[#e+1]={'b',_.name(g),function()s.go('person',g)end,g.f and d(-12724)or d(-12725)}end
end
if c.pred then e[#e+1]={'s',(c.pred=='heart'and d(-12742)or d(-12743))..
d(-12744)}end
if c.talent then e[#e+1]={'s',d(-12745)}end
for C,l in ipairs(a.st.heritage or{})do
e[#e+1]={'t',(l.person and _.name(l.person)or l.who)..(l.heir and' → '..a.T(sn[l.heir])or'')
..((l.firms or 0)>0 and d(-12746)..' '..l.firms or'')}end
e[#e+1]={'g',{d(-3639),s.link('legacy')},{d(-3640),s.link('testament')}}end
local c8=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function iR(R,z)for j,f in ipairs(R or{})do if f==z then return j end end
end
es.recent=zCc(4134);
s.screens.shortcuts=zCc(5396)
s.screens.overview=zCc(4624)
s.screens.performance=zCc(4640)

Sim.coldEnv[4167]=function()return a,c8,iR end
Sim.coldEnv[4679]=function()return _,a,aP,d,es,s end
Sim.coldEnv[5191]=function()return a end
Sim.coldEnv[5447]=function()return T,a,c8,d,iR,s end
Sim.coldEnv[8007]=function()return a,d,es,fL,yJ end
end

end}
