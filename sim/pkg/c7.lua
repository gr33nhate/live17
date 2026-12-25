return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aa,V,G=a.U,a.L,a.People,a.A,a.Town
local W,M,P=a.clamp,math.min,math.max
local I={}a.Memory=I
local aK={assisted={{'3Dl','3Dl'},38,{gr=4,tr=3}},studyGroup={{'3Dm','3Dm'},40,{tr=6,rp=6}},
guide={{'3Dn','3Dn'},65,{tr=8,rp=5}},partners={{'3Do','3Do'},80,{tr=15,rp=10}},help={{'3Dp','3Dp'},60,{gr=20,tr=5}},loan={{'3Dq','3Dq'},50,{gr=10}},paid={{'3Dr','3Dr'},40,{tr=15}},refuse={{'3Ds','3Ds'},50,{rs=15,tr=-5}},
doctor={{'19C','19C'},70,{gr=15,rp=5}},saved={{'3Dt','3Dt'},95,{gr=40,rp=20,tr=10}},betray={{'3Ct','3Ct'},90,{rs=40,tr=-30}},threat={{'3Du','3Du'},70,{fe=30,rs=15}},study={{'3Dv','3Dv'},90,{gr=35,rp=10,tr=10}},taught={{'3Dw','3Dw'},80,{gr=20,rp=20}},
witness={{'3Dx','3Dx'},90,{rp=-20,fe=10}},wronged={{'3Dy','3Dy'},70,{rs=25}},stood={{'3Dz','3Dz'},75,{gr=20,rp=15,tr=10}},rescue={{'3D+','3D+'},70,{gr=20,rp=10}},
kept={{'3D-','3D-'},60,{tr=15,gr=5}},broke={{'3E0','3E0'},70,{tr=-25,rs=20}},}I.KIND=aK
local aX=zCc(7976);
function I.last(f)return f.mem and f.mem[#f.mem]end
I.feel=zCc(5126);
I.remember=zCc(5127);
local jw=zCc(7977);
V.register('help_friend','people',{'3E1','3E1'},{
mins=30,test=zCc(7978),run=zCc(7979)})V.register('pay_school','people',{'3E6','3E6'},{mins=30,test=zCc(7980),run=zCc(7981)})I.atPlot=zCc(5674);
local bt=zCc(2603);
local GY=zCc(7982);
I.week=zCc(2593);
a.on('week',I.week)local oU={'hospital','clinic','school','university','offices','paper','court'}a.on('year',zCc(7983))local EQ=aa.chance
aa.chance=zCc(4114);
I.meet=zCc(7984);
local CW={{'tr',{'1fo','1fo'}},{'rp',{'1zi','1zi'}},{'gr',{'3EH','3EH'}},{'fe',{'3EI','3EI'}},{'rs',{'3EJ','3EJ'}}}
local GS=zCc(7985);
s.personMore[#s.personMore+1]=zCc(7986)
I.id=zCc(2594);
I.protected=zCc(7987);

Sim.coldEnv[2624]=function()return G,GY,I,M,a,aK,aX,aa,bt end
Sim.coldEnv[4160]=function()return EQ,W,a end
Sim.coldEnv[5184]=function()return I,W,a,aK end
Sim.coldEnv[5696]=function()return I,a end
Sim.coldEnv[8000]=function()return CW,G,GS,I,M,P,a,aK,aX,aa,bt,d,jw,oU,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,aZ,U=a.U,a.L,a.A,a.Hero,a.Check
local I={}a.Mind=I
function I.change(b,l,e)local i,H=b.stress or 0,b.burnout or 0
b.stress,b.burnout=a.clamp(i+l,0,100),a.clamp(H+(e or 0),0,100)if i<80 and b.stress>=80 or H<60 and b.burnout>=60 then b.strain=true end
if b.stress<80 and b.burnout<60 then b.strain=nil end
end
function I.night(b8)local q,b=a.st,a.st.hero
if not b or b.dead or b.mindDay==q.day then return end
b.mindDay=q.day
local eD=b.workDay==q.day-1
local oi=q.wk and q.wk.tempo or 2
local v=eD and(oi==3 and 7 or oi==1 and-2 or 1)or-8
if b.ill then v=v+3 end
if b.food<25 then v=v+3 end
if b8=='street'then v=v+4 end
if b.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local kg=(b.stress or 0)>=65
I.change(b,v,not eD and-5 or kg and 3 or-1)if b.burnout>=60 then b.energy=math.max(0,b.energy-8)end
if b.stress>=80 then aZ.fx({mood=-2})end
end
a.on('night',I.night)V.register('quiet','leisure',{'3EV','3EV'},{mins=120,once=true,run=zCc(7988)})local O={{{'0gJ','0gJ'},'surv',2,9,9},{{'3EX','3EX'},'shoot',9,6,3},{{'3EY','3EY'},'mind',0,6,4},{{'3EZ','3EZ'},'fight',0,7,2},{{'1Ih','1Ih'},'speech',4,10,5},{{'3Ea','3Ea'},'probe',6,10,9},{{'3Eb','3Eb'},'probe',8,8,3},{{'3Ec','3Ec'},'trade',10,7,6},
{{'3Ed','3Ed'},'surv',3,9,2},{{'3Ee','3Ee'},'speech',1,8,4},{{'3Ef','3Ef'},'drive',0,10,9}}I.list=O
local function ap(u)return a.px(u[3])end
local ax=zCc(4612);
V.register('hobby','leisure',{'3En','3En'},{mins=60,tire=5,once=true,test=ax,run=zCc(7989)})I.rows=zCc(4671);
s.screens.leisure=zCc(4371)
s.screens.pastime=zCc(4613)
s.dealsMore[#s.dealsMore+1]={{'3C8','3C8'},'leisure'}

Sim.coldEnv[4417]=function()return I,O,U,a,d,s end
Sim.coldEnv[4673]=function()return O,U,a,ap,d,s end
Sim.coldEnv[8001]=function()return I,O,U,a,aZ,ap,d end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,E,y=a.U,a.L,a.A,a.Hero,a.Town
local aa={}a.Plan=aa
local Ah={{{'1Qv','1Qv'},{'3Ey','3Ey'}},{{'3Ez','3Ez'},{'3E+','3E+'}},
{{'3BQ','3BQ'},{'3E-','3E-'}},{{'0FQ','0FQ'},{'3F0','3F0'}},
{{'079','079'},{'3F1','3F1'}},{{'07A','07A'},{'3F2','3F2'}},{{'3F3','3F3'},{'3F4','3F4'}},
{{'3F5','3F5'},{'3F6','3F6'}},{{'3C8','3C8'},{'3F7','3F7'}},}function aa.get()
local b=a.st.hero
b.plan=b.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return b.plan
end
local function b0(f)return f.mode==8 and(f.days[a.weekday()]or 1)or f.mode
end
aa.market=zCc(3120);
local uD=zCc(7990);
function aa.evening(b,c)if not b.plan or b.jail or b.army or a.st.way or a.Scene.waiting()>0 then return end
local f,_=b.plan,a.st.day
if f.done==_ then return end
local A=b0(f)if A==1 then return end
local Y
if A==2 then
if b.job and b.job.town==c.id and uD(b,60)then
local g=y.at(c,b.job.plot)a.Body.gain(a.Body.jobCraft(g),45)if _%4==0 then b.skill=math.min(100,b.skill+1)end
Y=true
else Y=V.run(V.by.read)end
elseif A==3 then
if a.weekday()==6 then
local N=(b.cash-math.max(500,f.floor))//2
if N>0 then Y=V.run(V.by.put,nil,N)end
end
elseif A==4 then
local x,e8=a.st.fam
for B,g in ipairs(x and x.kids or{})do
if not g.away and(not e8 or g.bond<e8.bond)then e8=g end
end
if e8 and b.home and b.home.town==b.town and uD(b,75)then
e8.bond=math.min(100,e8.bond+3)E.fx({mood=4});Y=true
else
for B,p in ipairs(b.pp)do
if(p.kin or p.mate)and V.run(V.by.talk,nil,p)then Y=true;break end
end
end
elseif A==5 then
Y=V.run(V.by.walk)or V.run(V.by.stroll)if Y and b.food>=40 and b.home and b.home.town==b.town then E.fx({health=1})end
elseif A==6 then
Y=b.course and V.run(V.by['study'..b.course.lv])or V.run(V.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for j=1,#c.plots do
local vY=x and x[c.id*1000+j]if vY and y.isOpen(c,j)and y.ownerOf(c.plots[j])==2 and(vY.inspected or-1)<=_ and uD(b,90)then
vY.inspected=_+7;Y=true;break
end
end
end
if A==9 then
local u=a.Mind.list[b.favorite]if u and b.cash-a.px(u[3])>=f.floor then Y=V.run(V.by.hobby,nil,b.favorite)end
if not Y then Y=V.run(V.by.quiet)end
elseif Y and(A==4 or A==5)then a.Mind.change(b,-6,-1)end
if Y then f.done,f.count=_,(f.count or 0)+1 end
end
aa.stop=zCc(5158);
local Bu=zCc(7991);
aa.target=zCc(7992);
local function ab(j)return a.T(Ah[j][1])end
local r1=zCc(7993);
local qm=zCc(5410);
s.screens.stops=zCc(5411)
local ci={{'3FW','3FW'},{'3FX','3FX'},{'3FY','3FY'},{'3FZ','3FZ'},{'3Fa','3Fa'},{'3Fb','3Fb'},{'0xn','0xn'}}s.screens.schedule=zCc(5149)
aa.rows=zCc(5639);

Sim.coldEnv[3138]=function()return V,a,b0,y end
Sim.coldEnv[5186]=function()return Ah,E,a,aa,ab,b0,ci,d,s end
Sim.coldEnv[5442]=function()return Bu,a,aa,d,qm,r1,s end
Sim.coldEnv[5698]=function()return aa,ab,d,s end
Sim.coldEnv[8002]=function()return Bu,a,aa,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bp,aj=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local au=s.screens
local kI={}a.RPG=kI
kI.LIST=a.data(1929,18,18,nil)local h2 zZz.h20=h2;
local bb=zCc(5128);
local F9=zCc(7994);
local FQ=zCc(5129);
local Hh=zCc(5130);
aj.def('rpg',setmetatable({t=zCc(5131),
x=zCc(5132),},{__index=zCc(5133)}))kI.pick=zCc(5159);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or b.health<25 or aj.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-b.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local g=kI.pick()if g and aj.push('rpg',{k=g})then q.rpg.seen[g]=q.day end
end)local Dc={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function AY(w)return(w+4)*10 end
au.rpg=zCc(4672)
au.perks=zCc(4624)
au.skills=zCc(5177)
au.rep=zCc(4657)

Sim.coldEnv[4675]=function()return AY,Dc,E,a,aV,bp,d,s end
Sim.coldEnv[5187]=function()return E,F9,FQ,Hh,a,aV,bb,bp,d,kI,zZz end
Sim.coldEnv[8003]=function()return a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,aa,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local I={}a.School=I
local Gt=zCc(7995);
local DP={[7]='eng',[20]='cook'}local fm=zCc(7996);
I.tutor=zCc(7997);
I.lesson=zCc(7998);
local hY=zCc(7999);
local v3=zCc(5150);
local l5=zCc(8000);
V.register('trainPupil','people',{'3IT','3IT'},{mins=90,tire=10,
test=function(b,c,j,f)return l5(b,f)end,run=zCc(8001)})local uK=zCc(8002);
local vX=zCc(8003);
a.Scene.def('graduate',{t={'3IZ','3IZ'},who=uK,
x=zCc(8004),o={{{'3Id','3Id'},function(i)return vX(i,1)end},{{'3Ie','3Ie'},function(i)return vX(i,2)end},
{{'3If','3If'},function(i)return vX(i,3)end}}})function I.tick()local q,b=a.st,a.st.hero
if b.dead or b.army or b.jail or q.way or a.Scene.waiting()>0 then return end
for B,f in ipairs(b.pp)do
local t=f.grad
if t and not t.result and f.town==b.town and q.day>=t.due then
if not t.exam then
t.level=math.min(100,t.level+5+a.hash(q.seed,t.due,f.uid)%24+U.sk('teach')//6)t.exam=true
end
a.Scene.push('graduate',{uid=f.uid});return
end
end
end
a.on('week',I.tick)I.support=zCc(8005);
I.what=zCc(8006);
local Hl={{'3Ig','3Ig'},{'3Ih','3Ih'},{'3Ii','3Ii'}}I.rows=zCc(5151);
s.screens.schoolmates=zCc(5152)
s.personMore[#s.personMore+1]=zCc(8007)

Sim.coldEnv[5188]=function()return Hl,I,a,aa,d,s,v3 end
Sim.coldEnv[8004]=function()return DP,G,Gt,I,U,a,aa,d,fm,hY,s,uK,v3 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bp,aj,aa,y=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local au,W,P,M=s.screens,a.clamp,math.max,math.min
local R=40
local kJ={}a.Secret=kJ
local m2=zCc(5134);
local ed=zCc(4621);
kJ.find=ed
local aK={deal={{'3Ip','3Ip'},nil,'police'},theft={{'3Iq','3Iq'},'theft','police'},bribe={{'3Ir','3Ir'},'bribe','police'},
betray={{'3Is','3Is'},nil,'workers'},illegal={{'3It','3It'},'illegal','police'}}kJ.add=zCc(5135);
local u_=zCc(8008);
local ub=zCc(8009);
aj.def('secret',{t={'3Iv','3Iv'},who=zCc(8010),x=zCc(8011),o={{{'2mt','2mt'},zCc(8012),can=zCc(8013)},{{'3Iz','3Iz'},zCc(8014)},{{'3J1','3J1'},zCc(8015)},{{'3J4','3J4'},zCc(8016),mark='brave'},}})kJ.promise=zCc(8017);
local mI=zCc(8018);
local EH=zCc(8019);
local jB=zCc(8020);
aj.def('remind',{t={'3J7','3J7'},who=zCc(8021),x=zCc(8022)})a.A.register('repay_promise','people',{'3JB','3JB'},{mins=20,test=zCc(8023),run=zCc(8024)})s.personMore[#s.personMore+1]=zCc(8025)
local function vD(Ja)local q=a.st
local b=q.hero
if not b or b.dead then return end
local a1=b.prom or{}for j=#a1,1,-1 do
local D=a1[j]local f=ed(D.w)if not f then table.remove(a1,j)elseif q.day>=D.due and(b.jail or b.army)then D.due=q.day+14
elseif q.day>D.due then EH(j,D,f)elseif D.k=='visit'and not(q.way or b.jail or b.army)and b.town==f.town then mI(j,f);a.Press.note('life',{'3JD','3JD'},0,aa.full(f),f.f and'а'or'')
elseif not Ja and not D.told and D.due-q.day<=7 then
if not D.uid then b.promiseId=(b.promiseId or 0)+1;D.uid=b.promiseId end
D.told=aj.push('remind',{uid=D.uid})or nil
end
end
end
kJ.arrival=function()vD(true)end
a.on('night',function()vD()end)
kJ.week=zCc(2595);
a.on('week',kJ.week)au.duties=zCc(3624)
s.dealsMore[#s.dealsMore+1]={{'3JE','3JE'},'duties'}local xV=a.Legacy and a.Legacy.bequeath
if xV then
a.Legacy.bequeath=zCc(8026)
end
kJ.title=zCc(3342);
local pg=au.dead
au.dead=zCc(8027)

Sim.coldEnv[2629]=function()return a,aj,ed,u_,vD end
Sim.coldEnv[3397]=function()return a,aV,bp,d end
Sim.coldEnv[3653]=function()return P,R,a,aa,d,ed,y end
Sim.coldEnv[4677]=function()return a end
Sim.coldEnv[5189]=function()return a,m2 end
Sim.coldEnv[8005]=function()return M,P,R,a,aK,aV,aa,bp,d,ed,jB,kJ,m2,mI,pg,s,u_,ub,xV,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,G,aZ=a.U,a.L,a.A,a.Town,a.Hero
local I={}a.Trade=I
local mH={{{'3Ja','3Ja'},{'3Jb','3Jb'}},
{{'3Jc','3Jc'},{'3Jd','3Jd'}},{{'3Je','3Je'},{'3Jf','3Jf'}},
{{'3Jg','3Jg'},{'3Jh','3Jh'}},{{'3Ji','3Ji'},{'3Jj','3Jj'}},
{{'3Jk','3Jk'},{'3Jl','3Jl'}},{{'3Jm','3Jm'},{'3Jn','3Jn'}},
{{'3Jo','3Jo'},{'3Jp','3Jp'}}}local jE=zCc(5442);
I.pass=zCc(5665);
local hX=zCc(8028);
local IM=V.register('trade_task','trade',{'3Jq','3Jq'},{job=true,mins=120,tire=12,test=zCc(8029),run=zCc(8030)})a.on('night',function()local b=a.st.hero
if b.pupils and b.pupils<=a.st.day then
b.hasRec,b.pupils=true,nil
a.Press.note('life',{'3Jy','3Jy'},0)end
end)s.screens.trade_skill=zCc(5443)

Sim.coldEnv[5446]=function()return G,I,IM,a,aZ,d,jE,mH,s end
Sim.coldEnv[5702]=function()return a,jE end
Sim.coldEnv[8006]=function()return G,a,aZ,d,hX,jE,mH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,aj=a.L,a.Family,a.Scene
local ka=zCc(8031);
local qa=zCc(8032);
local ha=zCc(8033);
local function fZ(k,aX)local function ax(i)local b=a.st.hero
if k==4 then return end
if not ka(i)then return d(-13569)end
if b.cash<i.cost then return d(-226)end
if k==3 and a.Check.sk('med')<15 and not(b.reading and(b.reading[51]or 0)>=3)then
return d(-13570)
end
end
return{aX,function(i)local f,g=ka(i)local b=a.st.hero
if not f or ax(i)then return d(-13571)end
if k==4 then
for B,p in ipairs(b.pp)do
if p~=f and p.town==b.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;ha(f)return d(-13572)
end
end
a.Mind.change(b,8)return d(-13573)end
a.pay('hero',{k==1 and f.town or b.town,'biz'},i.cost,k==1 and'doctor'or'study')if k==1 then
ha(f);g.bond=math.max(0,g.bond-3)return d(-13574)
end
qa(g)if k==2 then
a.Mind.change(b,6)return d(-13575)end
local n,a9,a4=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(b,10)
if n>=0 then ha(f)end
return(n>=0 and d(-13576)or d(-13577))..'\n'..a.Check.say(n,a9,a4)end,can=ax}end
aj.def('twoBills',{t={'3KA','3KA'},who=function(i)return ka(i)end,
x=zCc(8034),o={fZ(1,{'3KD','3KD'}),fZ(2,{'3KE','3KE'}),fZ(3,{'3KF','3KF'}),fZ(4,{'3KG','3KG'})}})a.Household.bills=zCc(2596);
a.on('week',function()a.Household.bills()end)

Sim.coldEnv[2631]=function()return a,ah,aj end
Sim.coldEnv[8007]=function()return a,ah,d,ka end
end
do
local a=Sim
a.Incidents={deck=a.data(1947,350,350,nil)}end
do
local a=Sim
a.Incidents.out=a.data(2297,350,350,nil)end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local I,U,aZ,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local Gj={{'3sL','3sL'},{'3sM','3sM'},{'0FQ','0FQ'},{'3sN','3sN'},{'3sO','3sO'},{'3sP','3sP'},{'3sQ','3sQ'},{'3sR','3sR'}}
local um={60,140,190,240,270,295,325,350}function I.category(z)for j,da in ipairs(um)do if z<=da then return j end end
end
local bD=zCc(5136);
local e8=zCc(5137);
local ae=zCc(2597);
local eW=zCc(5138);
local C8={[31]=1,[33]=1,[101]=1,[188]=1,[249]=1,[252]=1,[261]=1,[317]=1}
local oW={[162]=1,[164]=1,[167]=1,[171]=1,[174]=1}local Dp={[147]=1,[164]=1,[173]=1}local tb={[184]=1,[190]=1}local Eb={[141]=11,[157]=9}local function gy(z,b,i)if C8[z]and a.year()>=1955 or Dp[z]and not b.job then return end
if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ae(b)end
if z<=60 then return true end
if z<=140 then
local C=b.job
if not C or C.town~=b.town or not a.Town.isOpen(aZ.town(),C.plot)then return end
local fm=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(C)~=fm then return end
if fm==1 then return C.tier>=3 and b.edu>=2 end
if fm==3 then return C.tier>=2 and b.edu>=2 end
return true
end
if z<=160 then
for j,g in ipairs(a.st.fam and a.st.fam.kids or{})do
if not g.away and a.Family.age(g)>=7 and a.Family.age(g)<=(Eb[z]or 17)and(not i or e8(i)==g)then return j end
end
return
end
if z<=220 then
for B,f in ipairs(b.pp)do
if(f.town==b.town)~=(tb[z]~=nil)and(not i or i.uid and i.uid==f.uid)then
if z<=175 and f.mate and(f.mate>=2 or not oW[z])or z>=176 and z<=190 and f.kin or
z>=191 and not f.kin and not f.mate and f.rel>=20 and f.age>=18 then return f end
end
end
return
end
if z<=255 then return true end
if z<=270 then return a.Self.is('record')or a.Self.trail('crook')>0 or a.Rep.get('crime')>=8 or a.Self.class(b)<=2 end
if z<=290 then return aZ.age()>=18 end
if z<=295 then return b.mayor==b.town end
if z<=325 then return a.Self.class(b)>=4 and b.cash>=eW(z)end
if z<=340 then return a.Self.class(b)<=2 end
return not b.home and a.Self.class(b)<=2
end
I.fits=gy
local function dE(b)if not b.inc then b.inc={seen={},wait={},last={}}end
return b.inc
end
local Iu={56,42,35,56,112,84,84,35}local function EM(t,b,w,_)
local mn=_-(w.rep or 0)>=168
local ff=(um[t-1]or 0)+1
local bV=um[t]-ff+1
local mV=a.hash(a.st.seed,_,t,33)%bV
for k=0,bV-1 do
local z=ff+(mV+17*k)%bV
if k==0 and t==6 and b.mayor==b.town and mV%2==0 then
local jA=291+mV%5
if not w.seen[jA]or mn and _-w.seen[jA]>=6720 then return jA end
end
local da=w.seen[z]if(not da or mn and _-da>=6720)and gy(z,b)and(#w.wait<8 or not I.deck:get(z)[5])then return z end
end
end
I.pick=zCc(2598);
I.offer=zCc(2599);
local Iy={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}local t8={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}
local pc=zCc(5139);
local Cj=zCc(5140);
local vK=zCc(5141);
local cy=zCc(5142);
local aI=zCc(5143);
local iM=zCc(8035);
local k7=zCc(5144);
a.Scene.def('incident',{t=function(i)return a.T(Gj[I.category(i.id)])end,
who=bD,x=zCc(5145),o={{zCc(5146),aI,can=Cj},{function(i)return a.T(I.out:get(i.id)[3])end,k7,can=zCc(5147)},{{'0t5','0t5'},function()end}}})function I.resolve()
local b,_=a.st.hero,a.st.day
if not b.inc or b.dead then return end
local eg=b.inc.wait
for j=#eg,1,-1 do
local i=eg[j]if _>=i.due then
table.remove(eg,j)if(not i.uid or bD(i))and(not i.kid or e8(i))then
local u=I.deck:get(i.id)local ER=cy(i,u[7],true)
a.Press.tell('life',0,{u[3],u[6]},ER)U.cnt('followed')end
end
end
end
local oi={{'3se','3se'},{'1Qv','1Qv'},{'3sf','3sf'}}function I.tick()local q,b=a.st,a.st.hero
if not b or b.dead then return end
I.resolve()if b.army or b.jail or q.way or b.health<25 or b.ill and b.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-b.day0<10 then return end
local w=dE(b)if q.day<(w.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=I.pick(b,q.day)if I.offer(z)then
w.day=q.day
w.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else w.next=q.day+14 end
end
a.on('night',I.tick)local GP=s.screens.menu
s.screens.menu=zCc(4396)

Sim.coldEnv[2634]=function()return EM,I,Iu,a,aZ,dE,gy end
Sim.coldEnv[4426]=function()return GP,a,d,oi,s end
Sim.coldEnv[5194]=function()return Cj,I,Iy,U,a,aZ,bD,cy,d,dE,e8,eW,gy,iM,pc,t8,vK end
Sim.coldEnv[8010]=function()return I,U,a,cy,d,vK end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,aa,V,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local eS={}a.Pulse=eS
eS.trait=zCc(5148);
local Eu={5,2,3,6,4,1,4,5}function eS.edge(t)return eS.trait(Eu[t])end
local c8=zCc(8036);
local AH=zCc(8037);
a.Scene.def('newchief',{t={'3si','3si'},who=a.Secret.find,
x=function(i)return d(-15789)
end,o={{{'3sk','3sk'},zCc(8038)},{{'3sm','3sm'},zCc(8039)},{{'3so','3so'},zCc(8040),can=AH}}})local o4=zCc(4622);
eS.advance=o4
a.on('week',function()local q=a.st
local b=q.hero
if q.day%28~=0 or not b or b.dead then return end
for B,c in ipairs(q.towns)do
local CI,B,mH=G.labour(c)c.scarcity=mH>CI and math.min(10,(mH-CI)*20//mH)or nil
end
for B,f in ipairs(b.pp)do o4(f,b,q.day//28)end
end)eS.about=zCc(8041);
a.Scene.def('division',{t={'3t3','3t3'},who=a.Secret.find,x={'3t4','3t4'},
o={{{'3t5','3t5'},zCc(8042),can=zCc(8043)},
{{'3t8','3t8'},zCc(8044)},{{'3tA','3tA'},zCc(8045),can=zCc(8046)}}})eS.inherit=zCc(8047);
local tR={{'0+v','0+v'},{'0+w','0+w'},{'0+x','0+x'},{'3tC','3tC'}}
eS.tree=zCc(3643);
local dr=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function jC(O,z)for j,g in ipairs(O or{})do if g==z then return j end end
end
eS.recent=zCc(4115);
s.screens.shortcuts=zCc(5175)
s.screens.overview=zCc(4407)
s.screens.performance=zCc(4623)

Sim.coldEnv[3659]=function()return a,aa,d,s,tR end
Sim.coldEnv[4171]=function()return a,dr,jC end
Sim.coldEnv[4427]=function()return a,aZ,d,s end
Sim.coldEnv[4683]=function()return a,aa,d,eS,s end
Sim.coldEnv[5195]=function()return V,a,d,dr,jC,s end
Sim.coldEnv[8011]=function()return AH,a,c8,d,eS end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aa,y,E,aV,aj,I=a.L,a.U,a.People,a.Town,a.Hero,a.Self,a.Scene,a.Memory
local W,M,P=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aU={}a.Visits=aU
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local ak=a.data(2647,93,93,nil)local D2,xw,xb='gr gr gr gr gr rs rs rs rs fe fe rp rp rp rp tr tr tr tr any any any any any any any any any any any any near near near near nojob nojob old old old old young young young away away away away away same same same','brave brave brave generous generous kind kind kind honest honest honest cruel cruel coward coward mean mean crime crime crime work work work mayor mayor mayor biz biz ret ret ret ret long long long hg hg hg hg hb hb',52
local CV=a.data(2740,0,15,"|help:01|loan:02|study:03|taught:04|stood:05|saved:06|rescue:07|kept:08|assisted:09|doctor:0A|refuse:0B|betray:0C|threat:0D|wronged:0E|broke:0F")local C6=' help loan study taught stood saved rescue kept assisted doctor 'local CO=' refuse betray threat wronged broke 'local aK=a.data(2755,0,11,"|brave:01|generous:02|kind:03|honest:04|cruel:05|coward:06|mean:07|crime:08|work:09|mayor:0A|biz:0B")local w4={brave='brave',generous='generous',kind='kind',honest='honest',cruel='cruel',coward='coward',faithless='mean',greedy='mean'}local bD=zCc(8048);
local yA=zCc(8049);
local CD=zCc(8050);
local aJ=zCc(8051);
local du=zCc(8052);
aU.plot=zCc(8053);
aj.def('visit',setmetatable({who=bD,t=function(i)return a.cap(aJ(ak:get(i.i).t,i))end,x=function(i)return aJ(ak:get(i.i).x,i)end},
{__index=zCc(8054)}))aU.note=zCc(8055);
local E8,HA=a.Legacy.deed,a.Legacy.project
a.Legacy.deed=zCc(8056);
a.Legacy.project=zCc(8057);
aU.sum=zCc(8058);
local Ht=aV.regardParts
aV.regardParts=zCc(8059);
aU.come=zCc(8060);
a.on('week',zCc(2600))a.on('begin',zCc(8061))
s.screens.tmem=zCc(8062)
local kT=s.screens.city
s.screens.city=zCc(8063)

Sim.coldEnv[2636]=function()return E,a,aU,aj,y end
Sim.coldEnv[8012]=function()return C6,CD,CO,CV,D2,E,E8,G,HA,Ht,I,P,R,S,W,a,aJ,aK,aU,aV,aa,aj,ak,bD,d,du,kT,s,w4,xb,xw,y,yA end
end

end}
