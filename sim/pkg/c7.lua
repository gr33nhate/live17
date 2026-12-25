return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,W,aZ,U=a.U,a.L,a.A,a.Hero,a.Check
local I={}a.Mind=I
function I.change(b,l,e)local i,H=b.stress or 0,b.burnout or 0
b.stress,b.burnout=a.clamp(i+l,0,100),a.clamp(H+(e or 0),0,100)if i<80 and b.stress>=80 or H<60 and b.burnout>=60 then b.strain=true end
if b.stress<80 and b.burnout<60 then b.strain=nil end
end
function I.night(ca)local q,b=a.st,a.st.hero
if not b or b.dead or b.mindDay==q.day then return end
b.mindDay=q.day
local eD=b.workDay==q.day-1
local of=q.wk and q.wk.tempo or 2
local v=eD and(of==3 and 7 or of==1 and-2 or 1)or-8
if b.ill then v=v+3 end
if b.food<25 then v=v+3 end
if ca=='street'then v=v+4 end
if b.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local kd=(b.stress or 0)>=65
I.change(b,v,not eD and-5 or kd and 3 or-1)if b.burnout>=60 then b.energy=math.max(0,b.energy-8)end
if b.stress>=80 then aZ.fx({mood=-2})end
end
a.on('night',I.night)W.register('quiet','leisure',{'3EV','3EV'},{mins=120,once=true,run=zCc(7989)})local O={{{'0gJ','0gJ'},'surv',2,9,9},{{'3EX','3EX'},'shoot',9,6,3},{{'3EY','3EY'},'mind',0,6,4},{{'3EZ','3EZ'},'fight',0,7,2},{{'1Ih','1Ih'},'speech',4,10,5},{{'3Ea','3Ea'},'probe',6,10,9},{{'3Eb','3Eb'},'probe',8,8,3},{{'3Ec','3Ec'},'trade',10,7,6},
{{'3Ed','3Ed'},'surv',3,9,2},{{'3Ee','3Ee'},'speech',1,8,4},{{'3Ef','3Ef'},'drive',0,10,9}}I.list=O
local function an(u)return a.px(u[3])end
local ax=zCc(4612);
W.register('hobby','leisure',{'3En','3En'},{mins=60,tire=5,once=true,test=ax,run=zCc(7990)})I.rows=zCc(4671);
s.screens.leisure=zCc(4371)
s.screens.pastime=zCc(4613)
s.dealsMore[#s.dealsMore+1]={{'3C8','3C8'},'leisure'}

Sim.coldEnv[4417]=function()return I,O,U,a,d,s end
Sim.coldEnv[4673]=function()return O,U,a,an,d,s end
Sim.coldEnv[8001]=function()return I,O,U,a,aZ,an,d end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,W,E,y=a.U,a.L,a.A,a.Hero,a.Town
local ab={}a.Plan=ab
local z5={{{'1Qv','1Qv'},{'3Ey','3Ey'}},{{'3Ez','3Ez'},{'3E+','3E+'}},
{{'3BQ','3BQ'},{'3E-','3E-'}},{{'0FQ','0FQ'},{'3F0','3F0'}},
{{'079','079'},{'3F1','3F1'}},{{'07A','07A'},{'3F2','3F2'}},{{'3F3','3F3'},{'3F4','3F4'}},
{{'3F5','3F5'},{'3F6','3F6'}},{{'3C8','3C8'},{'3F7','3F7'}},}function ab.get()
local b=a.st.hero
b.plan=b.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return b.plan
end
local function bZ(f)return f.mode==8 and(f.days[a.weekday()]or 1)or f.mode
end
ab.market=zCc(3120);
local uA=zCc(7991);
function ab.evening(b,c)if not b.plan or b.jail or b.army or a.st.way or a.Scene.waiting()>0 then return end
local f,_=b.plan,a.st.day
if f.done==_ then return end
local A=bZ(f)if A==1 then return end
local Y
if A==2 then
if b.job and b.job.town==c.id and uA(b,60)then
local g=y.at(c,b.job.plot)a.Body.gain(a.Body.jobCraft(g),45)if _%4==0 then b.skill=math.min(100,b.skill+1)end
Y=true
else Y=W.run(W.by.read)end
elseif A==3 then
if a.weekday()==6 then
local N=(b.cash-math.max(500,f.floor))//2
if N>0 then Y=W.run(W.by.put,nil,N)end
end
elseif A==4 then
local x,e5=a.st.fam
for B,g in ipairs(x and x.kids or{})do
if not g.away and(not e5 or g.bond<e5.bond)then e5=g end
end
if e5 and b.home and b.home.town==b.town and uA(b,75)then
e5.bond=math.min(100,e5.bond+3)E.fx({mood=4});Y=true
else
for B,p in ipairs(b.pp)do
if(p.kin or p.mate)and W.run(W.by.talk,nil,p)then Y=true;break end
end
end
elseif A==5 then
Y=W.run(W.by.walk)or W.run(W.by.stroll)if Y and b.food>=40 and b.home and b.home.town==b.town then E.fx({health=1})end
elseif A==6 then
Y=b.course and W.run(W.by['study'..b.course.lv])or W.run(W.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for j=1,#c.plots do
local vU=x and x[c.id*1000+j]if vU and y.isOpen(c,j)and y.ownerOf(c.plots[j])==2 and(vU.inspected or-1)<=_ and uA(b,90)then
vU.inspected=_+7;Y=true;break
end
end
end
if A==9 then
local u=a.Mind.list[b.favorite]if u and b.cash-a.px(u[3])>=f.floor then Y=W.run(W.by.hobby,nil,b.favorite)end
if not Y then Y=W.run(W.by.quiet)end
elseif Y and(A==4 or A==5)then a.Mind.change(b,-6,-1)end
if Y then f.done,f.count=_,(f.count or 0)+1 end
end
ab.stop=zCc(5158);
local Bh=zCc(7992);
ab.target=zCc(7993);
local function aa(j)return a.T(z5[j][1])end
local rZ=zCc(7994);
local qg=zCc(5410);
s.screens.stops=zCc(5411)
local ch={{'3FW','3FW'},{'3FX','3FX'},{'3FY','3FY'},{'3FZ','3FZ'},{'3Fa','3Fa'},{'3Fb','3Fb'},{'0xn','0xn'}}s.screens.schedule=zCc(5149)
ab.rows=zCc(5640);

Sim.coldEnv[3138]=function()return W,a,bZ,y end
Sim.coldEnv[5186]=function()return E,a,aa,ab,bZ,ch,d,s,z5 end
Sim.coldEnv[5442]=function()return Bh,a,ab,d,qg,rZ,s end
Sim.coldEnv[5698]=function()return aa,ab,d,s end
Sim.coldEnv[8002]=function()return Bh,a,ab,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bp,aj=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local at=s.screens
local kG={}a.RPG=kG
kG.LIST=a.data(1929,18,18,nil)local h2 zZz.h20=h2;
local bb=zCc(5128);
local FU=zCc(7995);
local FA=zCc(5129);
local G0=zCc(5130);
aj.def('rpg',setmetatable({t=zCc(5131),
x=zCc(5132),},{__index=zCc(5133)}))kG.pick=zCc(5159);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or b.health<25 or aj.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-b.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local g=kG.pick()if g and aj.push('rpg',{k=g})then q.rpg.seen[g]=q.day end
end)local CZ={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function AM(w)return(w+4)*10 end
at.rpg=zCc(4672)
at.perks=zCc(4624)
at.skills=zCc(5177)
at.rep=zCc(4657)

Sim.coldEnv[4675]=function()return AM,CZ,E,a,aV,bp,d,s end
Sim.coldEnv[5187]=function()return E,FA,FU,G0,a,aV,bb,bp,d,kG,zZz end
Sim.coldEnv[8003]=function()return a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,W,ab,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local I={}a.School=I
local Gd=zCc(7996);
local fm=zCc(7997);
I.lesson=zCc(7998);
local hY=zCc(7999);
local v_=zCc(5150);
local l3=zCc(8000);
W.register('trainPupil','people',{'3IT','3IT'},{mins=90,tire=10,
test=function(b,c,j,f)return l3(b,f)end,run=zCc(8001)})local uH=zCc(8002);
local vT=zCc(8003);
a.Scene.def('graduate',{t={'3IZ','3IZ'},who=uH,
x=zCc(8004),o={{{'3Id','3Id'},function(i)return vT(i,1)end},{{'3Ie','3Ie'},function(i)return vT(i,2)end},
{{'3If','3If'},function(i)return vT(i,3)end}}})function I.tick()local q,b=a.st,a.st.hero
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
local G4={{'3Ig','3Ig'},{'3Ih','3Ih'},{'3Ii','3Ii'}}I.rows=zCc(5151);
s.screens.schoolmates=zCc(5152)
s.personMore[#s.personMore+1]=zCc(8006)

Sim.coldEnv[5188]=function()return G4,I,a,ab,d,s,v_ end
Sim.coldEnv[8004]=function()return G,Gd,U,a,ab,d,fm,hY,s,uH,v_ end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bp,aj,ab,y=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local at,V,P,M=s.screens,a.clamp,math.max,math.min
local R=40
local kH={}a.Secret=kH
local m_=zCc(5134);
local ec=zCc(4621);
kH.find=ec
local aK={deal={{'3Ip','3Ip'},nil,'police'},theft={{'3Iq','3Iq'},'theft','police'},bribe={{'3Ir','3Ir'},'bribe','police'},
betray={{'3Is','3Is'},nil,'workers'},illegal={{'3It','3It'},'illegal','police'}}kH.add=zCc(5135);
local uX=zCc(8007);
local t9=zCc(8008);
aj.def('secret',{t={'3Iv','3Iv'},who=zCc(8009),x=zCc(8010),o={{{'2mt','2mt'},zCc(8011),can=zCc(8012)},{{'3Iz','3Iz'},zCc(8013)},{{'3J1','3J1'},zCc(8014)},{{'3J4','3J4'},zCc(8015),mark='brave'},}})kH.promise=zCc(8016);
local mG=zCc(8017);
local Er=zCc(8018);
local jy=zCc(8019);
aj.def('remind',{t={'3J7','3J7'},who=zCc(8020),x=zCc(8021)})a.A.register('repay_promise','people',{'3JB','3JB'},{mins=20,test=zCc(8022),run=zCc(8023)})s.personMore[#s.personMore+1]=zCc(8024)
local function vA(IU)local q=a.st
local b=q.hero
if not b or b.dead then return end
local a0=b.prom or{}for j=#a0,1,-1 do
local D=a0[j]local f=ec(D.w)if not f then table.remove(a0,j)elseif q.day>D.due then Er(j,D,f)elseif D.k=='visit'and not(q.way or b.jail or b.army)and b.town==f.town then mG(j,f);a.Press.note('life',{'3JD','3JD'},0,ab.full(f),f.f and'а'or'')
elseif not IU and not D.told and D.due-q.day<=7 then
if not D.uid then b.promiseId=(b.promiseId or 0)+1;D.uid=b.promiseId end
D.told=aj.push('remind',{uid=D.uid})or nil
end
end
end
kH.arrival=function()vA(true)end
a.on('night',function()vA()end)
kH.week=zCc(2595);
a.on('week',kH.week)at.duties=zCc(3624)
s.dealsMore[#s.dealsMore+1]={{'3JE','3JE'},'duties'}local xR=a.Legacy and a.Legacy.bequeath
if xR then
a.Legacy.bequeath=zCc(8025)
end
kH.title=zCc(3342);
local pb=at.dead
at.dead=zCc(8026)

Sim.coldEnv[2629]=function()return a,aj,ec,uX,vA end
Sim.coldEnv[3397]=function()return a,aV,bp,d end
Sim.coldEnv[3653]=function()return P,R,a,ab,d,ec,y end
Sim.coldEnv[4677]=function()return a end
Sim.coldEnv[5189]=function()return a,m_ end
Sim.coldEnv[8005]=function()return M,P,R,a,aK,aV,ab,bp,d,ec,jy,kH,mG,m_,pb,s,t9,uX,xR,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,W,G,aZ=a.U,a.L,a.A,a.Town,a.Hero
local I={}a.Trade=I
local mF={{{'3Ja','3Ja'},{'3Jb','3Jb'}},
{{'3Jc','3Jc'},{'3Jd','3Jd'}},{{'3Je','3Je'},{'3Jf','3Jf'}},
{{'3Jg','3Jg'},{'3Jh','3Jh'}},{{'3Ji','3Ji'},{'3Jj','3Jj'}},
{{'3Jk','3Jk'},{'3Jl','3Jl'}},{{'3Jm','3Jm'},{'3Jn','3Jn'}},
{{'3Jo','3Jo'},{'3Jp','3Jp'}}}local lc=zCc(5442);
I.pass=zCc(5666);
local hX=zCc(8027);
local Iv=W.register('trade_task','trade',{'3Jq','3Jq'},{job=true,mins=120,tire=12,test=zCc(8028),run=zCc(8029)})a.on('night',function()local b=a.st.hero
if b.pupils and b.pupils<=a.st.day then
b.hasRec,b.pupils=true,nil
a.Press.note('life',{'3Jy','3Jy'},0)end
end)s.screens.trade_skill=zCc(5443)

Sim.coldEnv[5446]=function()return G,I,Iv,a,aZ,d,lc,mF,s end
Sim.coldEnv[5702]=function()return a,lc end
Sim.coldEnv[8006]=function()return G,a,aZ,d,hX,lc,mF end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,aj=a.L,a.Family,a.Scene
local j7=zCc(8030);
local p4=zCc(8031);
local hb=zCc(8032);
local function f9(k,aX)local function ax(i)local b=a.st.hero
if k==4 then return end
if not j7(i)then return d(-13569)end
if b.cash<i.cost then return d(-226)end
if k==3 and a.Check.sk('med')<15 and not(b.reading and(b.reading[51]or 0)>=3)then
return d(-13570)
end
end
return{aX,function(i)local f,g=j7(i)local b=a.st.hero
if not f or ax(i)then return d(-13571)end
if k==4 then
for B,p in ipairs(b.pp)do
if p~=f and p.town==b.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;hb(f)return d(-13572)
end
end
a.Mind.change(b,8)return d(-13573)end
a.pay('hero',{k==1 and f.town or b.town,'biz'},i.cost,k==1 and'doctor'or'study')if k==1 then
hb(f);g.bond=math.max(0,g.bond-3)return d(-13574)
end
p4(g)if k==2 then
a.Mind.change(b,6)return d(-13575)end
local n,a9,a4=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(b,10)
if n>=0 then hb(f)end
return(n>=0 and d(-13576)or d(-13577))..'\n'..a.Check.say(n,a9,a4)end,can=ax}end
aj.def('twoBills',{t={'3KA','3KA'},who=function(i)return j7(i)end,
x=zCc(8033),o={f9(1,{'3KD','3KD'}),f9(2,{'3KE','3KE'}),f9(3,{'3KF','3KF'}),f9(4,{'3KG','3KG'})}})a.Household.bills=zCc(2596);
a.on('week',function()a.Household.bills()end)

Sim.coldEnv[2631]=function()return a,ah,aj end
Sim.coldEnv[8007]=function()return a,ah,d,j7 end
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
local F3={{'3sL','3sL'},{'3sM','3sM'},{'0FQ','0FQ'},{'3sN','3sN'},{'3sO','3sO'},{'3sP','3sP'},{'3sQ','3sQ'},{'3sR','3sR'}}
local uj={60,140,190,240,270,295,325,350}function I.category(z)for j,c9 in ipairs(uj)do if z<=c9 then return j end end
end
local bD=zCc(5136);
local e5=zCc(5137);
local ae=zCc(2597);
local fH=zCc(5138);
local CV={[31]=1,[33]=1,[101]=1,[188]=1,[249]=1,[252]=1,[261]=1,[317]=1}
local Db={[147]=1,[164]=1,[173]=1}local s8={[184]=1,[190]=1}local DW={[141]=11,[157]=9}local function gx(z,b,i)if CV[z]and a.year()>=1955 or Db[z]and not b.job then return end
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
if not g.away and a.Family.age(g)>=7 and a.Family.age(g)<=(DW[z]or 17)and(not i or e5(i)==g)then return j end
end
return
end
if z<=220 then
for B,f in ipairs(b.pp)do
if(f.town==b.town)~=(s8[z]~=nil)and(not i or i.uid and i.uid==f.uid)then
if z<=175 and f.mate or z>=176 and z<=190 and f.kin or
z>=191 and not f.kin and not f.mate and f.rel>=20 and f.age>=18 then return f end
end
end
return
end
if z<=255 then return true end
if z<=270 then return a.Self.is('record')or a.Self.trail('crook')>0 or a.Rep.get('crime')>=8 or a.Self.class(b)<=2 end
if z<=290 then return aZ.age()>=18 end
if z<=295 then return b.mayor==b.town end
if z<=325 then return a.Self.class(b)>=4 and b.cash>=fH(z)end
if z<=340 then return a.Self.class(b)<=2 end
return not b.home and a.Self.class(b)<=2
end
I.fits=gx
local function dE(b)if not b.inc then b.inc={seen={},wait={},last={}}end
return b.inc
end
local Id={56,42,35,56,112,84,84,35}local function Ew(t,b,w,_)
local ml=_-(w.rep or 0)>=168
local fe=(uj[t-1]or 0)+1
local bU=uj[t]-fe+1
local mS=a.hash(a.st.seed,_,t,33)%bU
for k=0,bU-1 do
local z=fe+(mS+17*k)%bU
if k==0 and t==6 and b.mayor==b.town and mS%2==0 then
local jx=291+mS%5
if not w.seen[jx]or ml and _-w.seen[jx]>=6720 then return jx end
end
local c9=w.seen[z]if(not c9 or ml and _-c9>=6720)and gx(z,b)and(#w.wait<8 or not I.deck:get(z)[5])then return z end
end
end
I.pick=zCc(2598);
I.offer=zCc(2599);
local Ih={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}local t6={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}
local o7=zCc(5139);
local B6=zCc(5140);
local vH=zCc(5141);
local cG=zCc(5142);
local aI=zCc(5143);
local iM=zCc(8034);
local k5=zCc(5144);
a.Scene.def('incident',{t=function(i)return a.T(F3[I.category(i.id)])end,
who=bD,x=zCc(5145),o={{zCc(5146),aI,can=B6},{function(i)return a.T(I.out:get(i.id)[3])end,k5,can=zCc(5147)},{{'0t5','0t5'},function()end}}})function I.resolve()
local b,_=a.st.hero,a.st.day
if not b.inc or b.dead then return end
local ef=b.inc.wait
for j=#ef,1,-1 do
local i=ef[j]if _>=i.due then
table.remove(ef,j)if(not i.uid or bD(i))and(not i.kid or e5(i))then
local u=I.deck:get(i.id)local EB=cG(i,u[7],true)
a.Press.tell('life',0,{u[3],u[6]},EB)U.cnt('followed')end
end
end
end
local of={{'3se','3se'},{'1Qv','1Qv'},{'3sf','3sf'}}function I.tick()local q,b=a.st,a.st.hero
if not b or b.dead then return end
I.resolve()if b.army or b.jail or q.way or b.health<25 or b.ill and b.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-b.day0<10 then return end
local w=dE(b)if q.day<(w.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=I.pick(b,q.day)if I.offer(z)then
w.day=q.day
w.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else w.next=q.day+14 end
end
a.on('night',I.tick)local Gy=s.screens.menu
s.screens.menu=zCc(4396)

Sim.coldEnv[2634]=function()return Ew,I,Id,a,aZ,dE,gx end
Sim.coldEnv[4426]=function()return Gy,a,d,of,s end
Sim.coldEnv[5194]=function()return B6,I,Ih,U,a,aZ,bD,cG,d,dE,e5,fH,gx,iM,o7,t6,vH end
Sim.coldEnv[8010]=function()return I,U,a,cG,d,vH end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aZ,ab,W,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local eS={}a.Pulse=eS
eS.trait=zCc(5148);
local Ee={5,2,3,6,4,1,4,5}function eS.edge(t)return eS.trait(Ee[t])end
local c7=zCc(8035);
local Av=zCc(8036);
a.Scene.def('newchief',{t={'3si','3si'},who=a.Secret.find,
x=function(i)return d(-15789)
end,o={{{'3sk','3sk'},zCc(8037)},{{'3sm','3sm'},zCc(8038)},{{'3so','3so'},zCc(8039),can=Av}}})local o_=zCc(4622);
eS.advance=o_
a.on('week',function()local q=a.st
local b=q.hero
if q.day%28~=0 or not b or b.dead then return end
for B,c in ipairs(q.towns)do
local Cv,B,mF=G.labour(c)c.scarcity=mF>Cv and math.min(10,(mF-Cv)*20//mF)or nil
end
for B,f in ipairs(b.pp)do o_(f,b,q.day//28)end
end)eS.about=zCc(8040);
a.Scene.def('division',{t={'3t3','3t3'},who=a.Secret.find,x={'3t4','3t4'},
o={{{'3t5','3t5'},zCc(8041),can=zCc(8042)},
{{'3t8','3t8'},zCc(8043)},{{'3tA','3tA'},zCc(8044),can=zCc(8045)}}})eS.inherit=zCc(8046);
local tP={{'0+v','0+v'},{'0+w','0+w'},{'0+x','0+x'},{'3tC','3tC'}}
eS.tree=zCc(3643);
local dq=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function jz(O,z)for j,g in ipairs(O or{})do if g==z then return j end end
end
eS.recent=zCc(4115);
s.screens.shortcuts=zCc(5175)
s.screens.overview=zCc(4407)
s.screens.performance=zCc(4623)

Sim.coldEnv[3659]=function()return a,ab,d,s,tP end
Sim.coldEnv[4171]=function()return a,dq,jz end
Sim.coldEnv[4427]=function()return a,aZ,d,s end
Sim.coldEnv[4683]=function()return a,ab,d,eS,s end
Sim.coldEnv[5195]=function()return W,a,d,dq,jz,s end
Sim.coldEnv[8011]=function()return Av,a,c7,d,eS end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,ab,y,E,aV,aj,I=a.L,a.U,a.People,a.Town,a.Hero,a.Self,a.Scene,a.Memory
local V,M,P=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aT={}a.Visits=aT
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local ak=a.data(2647,93,93,nil)local DN,xs,w7='gr gr gr gr gr rs rs rs rs fe fe rp rp rp rp tr tr tr tr any any any any any any any any any any any any near near near near nojob nojob old old old old young young young away away away away away same same same','brave brave brave generous generous kind kind kind honest honest honest cruel cruel coward coward mean mean crime crime crime work work work mayor mayor mayor biz biz ret ret ret ret long long long hg hg hg hg hb hb',52
local CH=a.data(2740,0,15,"|help:01|loan:02|study:03|taught:04|stood:05|saved:06|rescue:07|kept:08|assisted:09|doctor:0A|refuse:0B|betray:0C|threat:0D|wronged:0E|broke:0F")local CT=' help loan study taught stood saved rescue kept assisted doctor 'local CA=' refuse betray threat wronged broke 'local aK=a.data(2755,0,11,"|brave:01|generous:02|kind:03|honest:04|cruel:05|coward:06|mean:07|crime:08|work:09|mayor:0A|biz:0B")local w0={brave='brave',generous='generous',kind='kind',honest='honest',cruel='cruel',coward='coward',faithless='mean',greedy='mean'}local bD=zCc(8047);
local yu=zCc(8048);
local Cq=zCc(8049);
local aJ=zCc(8050);
local dt=zCc(8051);
aT.plot=zCc(8052);
aj.def('visit',setmetatable({who=bD,t=function(i)return a.cap(aJ(ak:get(i.i).t,i))end,x=function(i)return aJ(ak:get(i.i).x,i)end},
{__index=zCc(8053)}))aT.note=zCc(8054);
local ES,Hj=a.Legacy.deed,a.Legacy.project
a.Legacy.deed=zCc(8055);
a.Legacy.project=zCc(8056);
aT.sum=zCc(8057);
local Hc=aV.regardParts
aV.regardParts=zCc(8058);
aT.come=zCc(8059);
a.on('week',zCc(2600))a.on('begin',zCc(8060))
s.screens.tmem=zCc(8061)
local kR=s.screens.city
s.screens.city=zCc(8062)

Sim.coldEnv[2636]=function()return E,a,aT,aj,y end
Sim.coldEnv[8012]=function()return CA,CH,CT,Cq,DN,E,ES,G,Hc,Hj,I,P,R,S,V,a,aJ,aK,aT,aV,ab,aj,ak,bD,d,dt,kR,s,w0,w7,xs,y,yu end
end

end}
