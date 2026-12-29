return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aa,V,G=a.U,a.L,a.People,a.A,a.Town
local X,M,N=a.clamp,math.min,math.max
local I={}a.Memory=I
local aL={assisted={{'3Dl','3Dl'},38,{gr=4,tr=3}},studyGroup={{'3Dm','3Dm'},40,{tr=6,rp=6}},
guide={{'3Dn','3Dn'},65,{tr=8,rp=5}},partners={{'3Do','3Do'},80,{tr=15,rp=10}},help={{'3Dp','3Dp'},60,{gr=20,tr=5}},loan={{'3Dq','3Dq'},50,{gr=10}},paid={{'3Dr','3Dr'},40,{tr=15}},refuse={{'3Ds','3Ds'},50,{rs=15,tr=-5}},
doctor={{'19C','19C'},70,{gr=15,rp=5}},saved={{'3Dt','3Dt'},95,{gr=40,rp=20,tr=10}},betray={{'3Ct','3Ct'},90,{rs=40,tr=-30}},threat={{'3Du','3Du'},70,{fe=30,rs=15}},study={{'3Dv','3Dv'},90,{gr=35,rp=10,tr=10}},taught={{'3Dw','3Dw'},80,{gr=20,rp=20}},
witness={{'3Dx','3Dx'},90,{rp=-20,fe=10}},wronged={{'3Dy','3Dy'},70,{rs=25}},stood={{'3Dz','3Dz'},75,{gr=20,rp=15,tr=10}},rescue={{'3D+','3D+'},70,{gr=20,rp=10}},
kept={{'3D-','3D-'},60,{tr=15,gr=5}},broke={{'3E0','3E0'},70,{tr=-25,rs=20}},}I.KIND=aL
local aY=zCc(7978);
function I.last(f)return f.mem and f.mem[#f.mem]end
I.feel=zCc(5126);
I.remember=zCc(5127);
local jA=zCc(7979);
V.register('help_friend','people',{'3E1','3E1'},{
mins=30,test=zCc(7980),run=zCc(7981)})V.register('pay_school','people',{'3E6','3E6'},{mins=30,test=zCc(7982),run=zCc(7983)})I.atPlot=zCc(5674);
local bw=zCc(2603);
local G1=zCc(7984);
I.week=zCc(2593);
a.on('week',I.week)local oX={'hospital','clinic','school','university','offices','paper','court'}a.on('year',zCc(7985))local ET=aa.chance
aa.chance=zCc(4114);
I.meet=zCc(7986);
local CZ={{'tr',{'1fo','1fo'}},{'rp',{'1zi','1zi'}},{'gr',{'3EH','3EH'}},{'fe',{'3EI','3EI'}},{'rs',{'3EJ','3EJ'}}}
local GW=zCc(7987);
s.personMore[#s.personMore+1]=zCc(7988)
I.id=zCc(2594);
I.protected=zCc(7989);

Sim.coldEnv[2625]=function()return G,G1,I,M,a,aL,aY,aa,bw end
Sim.coldEnv[4161]=function()return ET,X,a end
Sim.coldEnv[5185]=function()return I,X,a,aL end
Sim.coldEnv[5697]=function()return I,a end
Sim.coldEnv[8001]=function()return CZ,G,GW,I,M,N,a,aL,aY,aa,bw,d,jA,oX,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,aX,U=a.U,a.L,a.A,a.Hero,a.Check
local I={}a.Mind=I
function I.change(b,l,e)local i,H=b.stress or 0,b.burnout or 0
b.stress,b.burnout=a.clamp(i+l,0,100),a.clamp(H+(e or 0),0,100)if i<80 and b.stress>=80 or H<60 and b.burnout>=60 then b.strain=true end
if b.stress<80 and b.burnout<60 then b.strain=nil end
end
function I.night(b9)local q,b=a.st,a.st.hero
if not b or b.dead or b.mindDay==q.day then return end
b.mindDay=q.day
local eI=b.workDay==q.day-1
local ol=q.wk and q.wk.tempo or 2
local v=eI and(ol==3 and 7 or ol==1 and-2 or 1)or-8
if b.ill then v=v+3 end
if b.food<25 then v=v+3 end
if b9=='street'then v=v+4 end
if b.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local gA=(b.stress or 0)>=65
I.change(b,v,not eI and-5 or gA and 3 or-1)if b.burnout>=60 then b.energy=math.max(0,b.energy-8)end
if b.stress>=80 then aX.fx({mood=-2})end
end
a.on('night',I.night)V.register('quiet','leisure',{'3EV','3EV'},{mins=120,once=true,run=zCc(7990)})local P={{{'0gJ','0gJ'},'surv',2,9,9},{{'3EX','3EX'},'shoot',9,6,3},{{'3EY','3EY'},'mind',0,6,4},{{'3EZ','3EZ'},'fight',0,7,2},{{'1Ih','1Ih'},'speech',4,10,5},{{'3Ea','3Ea'},'probe',6,10,9},{{'3Eb','3Eb'},'probe',8,8,3},{{'3Ec','3Ec'},'trade',10,7,6},
{{'3Ed','3Ed'},'surv',3,9,2},{{'3Ee','3Ee'},'speech',1,8,4},{{'3Ef','3Ef'},'drive',0,10,9}}I.list=P
local function ap(u)return a.px(u[3])end
local ax=zCc(4612);
V.register('hobby','leisure',{'3En','3En'},{mins=60,tire=5,once=true,test=ax,run=zCc(7991)})I.rows=zCc(4671);
s.screens.leisure=zCc(4371)
s.screens.pastime=zCc(4613)
s.dealsMore[#s.dealsMore+1]={{'3C8','3C8'},'leisure'}

Sim.coldEnv[4418]=function()return I,P,U,a,d,s end
Sim.coldEnv[4674]=function()return P,U,a,ap,d,s end
Sim.coldEnv[8002]=function()return I,P,U,a,aX,ap,d end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,E,y=a.U,a.L,a.A,a.Hero,a.Town
local aa={}a.Plan=aa
local Ak={{{'1Qv','1Qv'},{'3Ey','3Ey'}},{{'3Ez','3Ez'},{'3E+','3E+'}},
{{'3BQ','3BQ'},{'3E-','3E-'}},{{'0FQ','0FQ'},{'3F0','3F0'}},
{{'079','079'},{'3F1','3F1'}},{{'07A','07A'},{'3F2','3F2'}},{{'3F3','3F3'},{'3F4','3F4'}},
{{'3F5','3F5'},{'3F6','3F6'}},{{'3C8','3C8'},{'3F7','3F7'}},}function aa.get()
local b=a.st.hero
b.plan=b.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return b.plan
end
local function b1(f)return f.mode==8 and(f.days[a.weekday()]or 1)or f.mode
end
aa.market=zCc(3120);
local uF=zCc(7992);
function aa.evening(b,c)if not b.plan or b.jail or b.army or a.st.way or a.Scene.waiting()>0 then return end
local f,_=b.plan,a.st.day
if f.done==_ then return end
local A=b1(f)if A==1 then return end
local W
if A==2 then
if b.job and b.job.town==c.id and uF(b,60)then
local g=y.at(c,b.job.plot)a.Body.gain(a.Body.jobCraft(g),45)if _%4==0 then b.skill=math.min(100,b.skill+1)end
W=true
else W=V.run(V.by.read)end
elseif A==3 then
if a.weekday()==6 then
local O=(b.cash-math.max(500,f.floor))//2
if O>0 then W=V.run(V.by.put,nil,O)end
end
elseif A==4 then
local x,fb=a.st.fam
for B,g in ipairs(x and x.kids or{})do
if not g.away and(not fb or g.bond<fb.bond)then fb=g end
end
if fb and b.home and b.home.town==b.town and uF(b,75)then
fb.bond=math.min(100,fb.bond+3)E.fx({mood=4});W=true
else
for B,p in ipairs(b.pp)do
if(p.kin or p.mate)and V.run(V.by.talk,nil,p)then W=true;break end
end
end
elseif A==5 then
W=V.run(V.by.walk)or V.run(V.by.stroll)if W and b.food>=40 and b.home and b.home.town==b.town then E.fx({health=1})end
elseif A==6 then
W=b.course and V.run(V.by['study'..b.course.lv])or V.run(V.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for j=1,#c.plots do
local vZ=x and x[c.id*1000+j]if vZ and y.isOpen(c,j)and y.ownerOf(c.plots[j])==2 and(vZ.inspected or-1)<=_ and uF(b,90)then
vZ.inspected=_+7;W=true;break
end
end
end
if A==9 then
local u=a.Mind.list[b.favorite]if u and b.cash-a.px(u[3])>=f.floor then W=V.run(V.by.hobby,nil,b.favorite)end
if not W then W=V.run(V.by.quiet)end
elseif W and(A==4 or A==5)then a.Mind.change(b,-6,-1)end
if W then f.done,f.count=_,(f.count or 0)+1 end
end
aa.stop=zCc(5158);
local Bx=zCc(7993);
aa.target=zCc(7994);
local function ab(j)return a.T(Ak[j][1])end
local r3=zCc(7995);
local qq=zCc(5410);
s.screens.stops=zCc(5411)
local cj={{'3FW','3FW'},{'3FX','3FX'},{'3FY','3FY'},{'3FZ','3FZ'},{'3Fa','3Fa'},{'3Fb','3Fb'},{'0xn','0xn'}}s.screens.schedule=zCc(5149)
aa.rows=zCc(5639);

Sim.coldEnv[3139]=function()return V,a,b1,y end
Sim.coldEnv[5187]=function()return Ak,E,a,aa,ab,b1,cj,d,s end
Sim.coldEnv[5443]=function()return Bx,a,aa,d,qq,r3,s end
Sim.coldEnv[5699]=function()return aa,ab,d,s end
Sim.coldEnv[8003]=function()return Bx,a,aa,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bs,aj=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local au=s.screens
local kN={}a.RPG=kN
kN.LIST=a.data(1929,18,18,nil)local h5 zZz.h50=h5;
local bc=zCc(5128);
local Gd=zCc(7996);
local FU=zCc(5129);
local Hl=zCc(5130);
aj.def('rpg',setmetatable({t=zCc(5131),
x=zCc(5132),},{__index=zCc(5133)}))kN.pick=zCc(5159);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or b.health<25 or aj.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-b.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local g=kN.pick()if g and aj.push('rpg',{k=g})then q.rpg.seen[g]=q.day end
end)local Df={{'honest','Честность','Honesty','Лживость','Dishonesty'},{'kind','Доброта','Kindness','Жестокость','Cruelty'},{'brave','Смелость','Courage','Трусость','Cowardice'},{'generous','Щедрость','Generosity','Жадность','Greed'},
{'diligent','Трудолюбие','Diligence','Лень','Idleness'},{'careful','Осторожность','Caution','Безрассудство','Recklessness'},{'loyal','Верность','Loyalty','Ненадёжность','Unreliability'},{'modest','Скромность','Modesty','Тщеславие','Vanity'}}
local function A0(w)return(w+4)*10 end
au.rpg=zCc(4672)
au.perks=zCc(4624)
au.skills=zCc(5177)
au.rep=zCc(4657)

Sim.coldEnv[4676]=function()return A0,Df,E,a,aV,bs,d,s end
Sim.coldEnv[5188]=function()return E,FU,Gd,Hl,a,aV,bc,bs,d,kN,zZz end
Sim.coldEnv[8004]=function()return a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,aa,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local I={}a.School=I
local Gx=zCc(7997);
local DS={[7]='eng',[20]='cook'}local fp=zCc(7998);
I.tutor=zCc(7999);
I.lesson=zCc(8000);
local h0=zCc(8001);
local v4=zCc(5150);
local l9=zCc(8002);
V.register('trainPupil','people',{'3IT','3IT'},{mins=90,tire=10,
test=function(b,c,j,f)return l9(b,f)end,run=zCc(8003)})local uM=zCc(8004);
local vY=zCc(8005);
a.Scene.def('graduate',{t={'3IZ','3IZ'},who=uM,
x=zCc(8006),o={{{'3Id','3Id'},function(i)return vY(i,1)end},{{'3Ie','3Ie'},function(i)return vY(i,2)end},
{{'3If','3If'},function(i)return vY(i,3)end}}})function I.tick()local q,b=a.st,a.st.hero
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
a.on('week',I.tick)I.support=zCc(8007);
I.what=zCc(8008);
local Hp={{'3Ig','3Ig'},{'3Ih','3Ih'},{'3Ii','3Ii'}}I.rows=zCc(5151);
s.screens.schoolmates=zCc(5152)
s.personMore[#s.personMore+1]=zCc(8009)

Sim.coldEnv[5189]=function()return Hp,I,a,aa,d,s,v4 end
Sim.coldEnv[8005]=function()return DS,G,Gx,I,U,a,aa,d,fp,h0,s,uM,v4 end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bs,aj,aa,y=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local au,X,N,M=s.screens,a.clamp,math.max,math.min
local R=40
local kO={}a.Secret=kO
local m4=zCc(5134);
local ek=zCc(4621);
kO.find=ek
local aL={deal={{'3Ip','3Ip'},nil,'police'},theft={{'3Iq','3Iq'},'theft','police'},bribe={{'3Ir','3Ir'},'bribe','police'},
betray={{'3Is','3Is'},nil,'workers'},illegal={{'3It','3It'},'illegal','police'}}kO.add=zCc(5135);
local u1=zCc(8010);
local ud=zCc(8011);
aj.def('secret',{t={'3Iv','3Iv'},who=zCc(8012),x=zCc(8013),o={{{'2mt','2mt'},zCc(8014),can=zCc(8015)},{{'3Iz','3Iz'},zCc(8016)},{{'3J1','3J1'},zCc(8017)},{{'3J4','3J4'},zCc(8018),mark='brave'},}})kO.promise=zCc(8019);
local mL=zCc(8020);
local EK=zCc(8021);
local jF=zCc(8022);
aj.def('remind',{t={'3J7','3J7'},who=zCc(8023),x=zCc(8024)})a.A.register('repay_promise','people',{'3JB','3JB'},{mins=20,test=zCc(8025),run=zCc(8026)})s.personMore[#s.personMore+1]=zCc(8027)
local function vE(Je)local q=a.st
local b=q.hero
if not b or b.dead then return end
local a1=b.prom or{}for j=#a1,1,-1 do
local D=a1[j]local f=ek(D.w)if not f then table.remove(a1,j)elseif q.day>=D.due and(b.jail or b.army)then D.due=q.day+14
elseif q.day>D.due then EK(j,D,f)elseif D.k=='visit'and not(q.way or b.jail or b.army)and b.town==f.town then mL(j,f);a.Press.note('life',{'3JD','3JD'},0,aa.full(f),f.f and'а'or'')
elseif not Je and not D.told and D.due-q.day<=7 then
if not D.uid then b.promiseId=(b.promiseId or 0)+1;D.uid=b.promiseId end
D.told=aj.push('remind',{uid=D.uid})or nil
end
end
end
kO.arrival=function()vE(true)end
a.on('night',function()vE()end)
kO.week=zCc(2595);
a.on('week',kO.week)au.duties=zCc(3624)
s.dealsMore[#s.dealsMore+1]={{'3JE','3JE'},'duties'}local xW=a.Legacy and a.Legacy.bequeath
if xW then
a.Legacy.bequeath=zCc(8028)
end
kO.title=zCc(3342);
local pj=au.dead
au.dead=zCc(8029)

Sim.coldEnv[2630]=function()return a,aj,ek,u1,vE end
Sim.coldEnv[3398]=function()return a,aV,bs,d end
Sim.coldEnv[3654]=function()return N,R,a,aa,d,ek,y end
Sim.coldEnv[4678]=function()return a end
Sim.coldEnv[5190]=function()return a,m4 end
Sim.coldEnv[8006]=function()return M,N,R,a,aL,aV,aa,bs,d,ek,jF,kO,m4,mL,pj,s,u1,ud,xW,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,V,G,aX=a.U,a.L,a.A,a.Town,a.Hero
local I={}a.Trade=I
local mK={{{'3Ja','3Ja'},{'3Jb','3Jb'}},
{{'3Jc','3Jc'},{'3Jd','3Jd'}},{{'3Je','3Je'},{'3Jf','3Jf'}},
{{'3Jg','3Jg'},{'3Jh','3Jh'}},{{'3Ji','3Ji'},{'3Jj','3Jj'}},
{{'3Jk','3Jk'},{'3Jl','3Jl'}},{{'3Jm','3Jm'},{'3Jn','3Jn'}},
{{'3Jo','3Jo'},{'3Jp','3Jp'}}}local jI=zCc(5442);
I.pass=zCc(5665);
local h_=zCc(8030);
local IQ=V.register('trade_task','trade',{'3Jq','3Jq'},{job=true,mins=120,tire=12,test=zCc(8031),run=zCc(8032)})a.on('night',function()local b=a.st.hero
if b.pupils and b.pupils<=a.st.day then
b.hasRec,b.pupils=true,nil
a.Press.note('life',{'3Jy','3Jy'},0)end
end)s.screens.trade_skill=zCc(5443)

Sim.coldEnv[5447]=function()return G,I,IQ,a,aX,d,jI,mK,s end
Sim.coldEnv[5703]=function()return a,jI end
Sim.coldEnv[8007]=function()return G,a,aX,d,h_,jI,mK end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,aj=a.L,a.Family,a.Scene
local ke=zCc(8033);
local qe=zCc(8034);
local hd=zCc(8035);
local function f0(k,aY)local function ax(i)local b=a.st.hero
if k==4 then return end
if not ke(i)then return d(-13569)end
if b.cash<i.cost then return d(-226)end
if k==3 and a.Check.sk('med')<15 and not(b.reading and(b.reading[51]or 0)>=3)then
return d(-13570)
end
end
return{aY,function(i)local f,g=ke(i)local b=a.st.hero
if not f or ax(i)then return d(-13571)end
if k==4 then
for B,p in ipairs(b.pp)do
if p~=f and p.town==b.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;hd(f)return d(-13572)
end
end
a.Mind.change(b,8)return d(-13573)end
a.pay('hero',{k==1 and f.town or b.town,'biz'},i.cost,k==1 and'doctor'or'study')if k==1 then
hd(f);g.bond=math.max(0,g.bond-3)return d(-13574)
end
qe(g)if k==2 then
a.Mind.change(b,6)return d(-13575)end
local n,ba,a4=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(b,10)
if n>=0 then hd(f)end
return(n>=0 and d(-13576)or d(-13577))..'\n'..a.Check.say(n,ba,a4)end,can=ax}end
aj.def('twoBills',{t={'3KA','3KA'},who=function(i)return ke(i)end,
x=zCc(8036),o={f0(1,{'3KD','3KD'}),f0(2,{'3KE','3KE'}),f0(3,{'3KF','3KF'}),f0(4,{'3KG','3KG'})}})a.Household.bills=zCc(2596);
a.on('week',function()a.Household.bills()end)

Sim.coldEnv[2632]=function()return a,ah,aj end
Sim.coldEnv[8008]=function()return a,ah,d,ke end
end
do
local a=Sim
a.Incidents={deck=a.data(1947,350,350,nil)}end
do
local a=Sim
a.Incidents.out=a.data(2297,350,350,nil)end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local I,U,aX,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local Gn={{'3sL','3sL'},{'3sM','3sM'},{'0FQ','0FQ'},{'3sN','3sN'},{'3sO','3sO'},{'3sP','3sP'},{'3sQ','3sQ'},{'3sR','3sR'}}
local uo={60,140,190,240,270,295,325,350}function I.category(z)for j,db in ipairs(uo)do if z<=db then return j end end
end
local bE=zCc(5136);
local fb=zCc(5137);
local ae=zCc(2597);
local eZ=zCc(5138);
local Db={[31]=1,[33]=1,[101]=1,[188]=1,[249]=1,[252]=1,[261]=1,[317]=1}
local oZ={[162]=1,[164]=1,[167]=1,[171]=1,[174]=1}local Ds={[147]=1,[164]=1,[173]=1}local td={[184]=1,[190]=1}local Ee={[141]=11,[157]=9}local function gz(z,b,i)if Db[z]and a.year()>=1955 or Ds[z]and not b.job then return end
if(z==30 or z==106)and not a.winter()then return end
if(z==24 or z==43 or z==329)and(a.month()<7 or a.month()>10)then return end
if z==44 and a.winter()then return end
if z<=30 then return ae(b)end
if z<=60 then return true end
if z<=140 then
local C=b.job
if not C or C.town~=b.town or not a.Town.isOpen(aX.town(),C.plot)then return end
local fp=z>=137 and 11 or 1+(z-61)//8
if a.Career.field(C)~=fp then return end
if fp==1 then return C.tier>=3 and b.edu>=2 end
if fp==3 then return C.tier>=2 and b.edu>=2 end
return true
end
if z<=160 then
for j,g in ipairs(a.st.fam and a.st.fam.kids or{})do
if not g.away and a.Family.age(g)>=7 and a.Family.age(g)<=(Ee[z]or 17)and(not i or fb(i)==g)then return j end
end
return
end
if z<=220 then
for B,f in ipairs(b.pp)do
if(f.town==b.town)~=(td[z]~=nil)and(not i or i.uid and i.uid==f.uid)then
if z<=175 and f.mate and(f.mate>=2 or not oZ[z])or z>=176 and z<=190 and f.kin or
z>=191 and not f.kin and not f.mate and f.rel>=20 and f.age>=18 then return f end
end
end
return
end
if z<=255 then return true end
if z<=270 then return a.Self.is('record')or a.Self.trail('crook')>0 or a.Rep.get('crime')>=8 or a.Self.class(b)<=2 end
if z<=290 then return aX.age()>=18 end
if z<=295 then return b.mayor==b.town end
if z<=325 then return a.Self.class(b)>=4 and b.cash>=eZ(z)end
if z<=340 then return a.Self.class(b)<=2 end
return not b.home and a.Self.class(b)<=2
end
I.fits=gz
local function dI(b)if not b.inc then b.inc={seen={},wait={},last={}}end
return b.inc
end
local Iy={56,42,35,56,112,84,84,35}local function EP(t,b,w,_)
local mr=_-(w.rep or 0)>=168
local fi=(uo[t-1]or 0)+1
local bW=uo[t]-fi+1
local mX=a.hash(a.st.seed,_,t,33)%bW
for k=0,bW-1 do
local z=fi+(mX+17*k)%bW
if k==0 and t==6 and b.mayor==b.town and mX%2==0 then
local jE=291+mX%5
if not w.seen[jE]or mr and _-w.seen[jE]>=6720 then return jE end
end
local db=w.seen[z]if(not db or mr and _-db>=6720)and gz(z,b)and(#w.wait<8 or not I.deck:get(z)[5])then return z end
end
end
I.pick=zCc(2598);
I.offer=zCc(2599);
local IC={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}local ua={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}
local pf=zCc(5139);
local Cm=zCc(5140);
local vL=zCc(5141);
local cy=zCc(5142);
local aI=zCc(5143);
local iP=zCc(8037);
local lc=zCc(5144);
a.Scene.def('incident',{t=function(i)return a.T(Gn[I.category(i.id)])end,
who=bE,x=zCc(5145),o={{zCc(5146),aI,can=Cm},{function(i)return a.T(I.out:get(i.id)[3])end,lc,can=zCc(5147)},{{'0t5','0t5'},function()end}}})function I.resolve()
local b,_=a.st.hero,a.st.day
if not b.inc or b.dead then return end
local en=b.inc.wait
for j=#en,1,-1 do
local i=en[j]if _>=i.due then
table.remove(en,j)if(not i.uid or bE(i))and(not i.kid or fb(i))then
local u=I.deck:get(i.id)local EU=cy(i,u[7],true)
a.Press.tell('life',0,{u[3],u[6]},EU)U.cnt('followed')end
end
end
end
local ol={{'3se','3se'},{'1Qv','1Qv'},{'3sf','3sf'}}function I.tick()local q,b=a.st,a.st.hero
if not b or b.dead then return end
I.resolve()if b.army or b.jail or q.way or b.health<25 or b.ill and b.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-b.day0<10 then return end
local w=dI(b)if q.day<(w.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=I.pick(b,q.day)if I.offer(z)then
w.day=q.day
w.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else w.next=q.day+14 end
end
a.on('night',I.tick)local GT=s.screens.menu
s.screens.menu=zCc(4396)

Sim.coldEnv[2635]=function()return EP,I,Iy,a,aX,dI,gz end
Sim.coldEnv[4427]=function()return GT,a,d,ol,s end
Sim.coldEnv[5195]=function()return Cm,I,IC,U,a,aX,bE,cy,d,dI,eZ,fb,gz,iP,pf,ua,vL end
Sim.coldEnv[8011]=function()return I,U,a,cy,d,vL end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aX,aa,V,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local dW={}a.Pulse=dW
dW.trait=zCc(5148);
local Ex={5,2,3,6,4,1,4,5}function dW.edge(t)return dW.trait(Ex[t])end
local c9=zCc(8038);
local AK=zCc(8039);
a.Scene.def('newchief',{t={'3si','3si'},who=a.Secret.find,
x=function(i)return d(-15789)
end,o={{{'3sk','3sk'},zCc(8040)},{{'3sm','3sm'},zCc(8041)},{{'3so','3so'},zCc(8042),can=AK}}})local o7=zCc(4622);
dW.advance=o7
a.on('week',function()local q=a.st
local b=q.hero
if q.day%28~=0 or not b or b.dead then return end
for B,c in ipairs(q.towns)do
local CL,B,mK=G.labour(c)c.scarcity=mK>CL and math.min(10,(mK-CL)*20//mK)or nil
end
for B,f in ipairs(b.pp)do o7(f,b,q.day//28)end
end)dW.about=zCc(8043);
a.Scene.def('division',{t={'3t3','3t3'},who=a.Secret.find,x={'3t4','3t4'},
o={{{'3t5','3t5'},zCc(8044),can=zCc(8045)},
{{'3t8','3t8'},zCc(8046)},{{'3tA','3tA'},zCc(8047),can=zCc(8048)}}})dW.inherit=zCc(8049);
local tT={{'0+v','0+v'},{'0+w','0+w'},{'0+x','0+x'},{'3tC','3tC'}}
dW.tree=zCc(3643);
local du=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function jG(P,z)for j,g in ipairs(P or{})do if g==z then return j end end
end
dW.recent=zCc(4115);
s.screens.shortcuts=zCc(5175)
s.screens.overview=zCc(4407)
s.screens.performance=zCc(4623)

Sim.coldEnv[3660]=function()return a,aa,d,s,tT end
Sim.coldEnv[4172]=function()return a,du,jG end
Sim.coldEnv[4428]=function()return a,aX,d,s end
Sim.coldEnv[4684]=function()return a,aa,d,dW,s end
Sim.coldEnv[5196]=function()return V,a,d,du,jG,s end
Sim.coldEnv[8012]=function()return AK,a,c9,d,dW end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,aa,y,E,aV,aj,I=a.L,a.U,a.People,a.Town,a.Hero,a.Self,a.Scene,a.Memory
local X,M,N=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aU={}a.Visits=aU
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local ak=a.data(2647,93,93,nil)local D5,xx,xc='gr gr gr gr gr rs rs rs rs fe fe rp rp rp rp tr tr tr tr any any any any any any any any any any any any near near near near nojob nojob old old old old young young young away away away away away same same same','brave brave brave generous generous kind kind kind honest honest honest cruel cruel coward coward mean mean crime crime crime work work work mayor mayor mayor biz biz ret ret ret ret long long long hg hg hg hg hb hb',52
local CY=a.data(2740,0,15,"|help:01|loan:02|study:03|taught:04|stood:05|saved:06|rescue:07|kept:08|assisted:09|doctor:0A|refuse:0B|betray:0C|threat:0D|wronged:0E|broke:0F")local C9=' help loan study taught stood saved rescue kept assisted doctor 'local CR=' refuse betray threat wronged broke 'local aL=a.data(2755,0,11,"|brave:01|generous:02|kind:03|honest:04|cruel:05|coward:06|mean:07|crime:08|work:09|mayor:0A|biz:0B")local w5={brave='brave',generous='generous',kind='kind',honest='honest',cruel='cruel',coward='coward',faithless='mean',greedy='mean'}local bE=zCc(8050);
local yB=zCc(8051);
local CG=zCc(8052);
local aJ=zCc(8053);
local dy=zCc(8054);
aU.plot=zCc(8055);
aj.def('visit',setmetatable({who=bE,t=function(i)return a.cap(aJ(ak:get(i.i).t,i))end,x=function(i)return aJ(ak:get(i.i).x,i)end},
{__index=zCc(8056)}))aU.note=zCc(8057);
local Fc,HE=a.Legacy.deed,a.Legacy.project
a.Legacy.deed=zCc(8058);
a.Legacy.project=zCc(8059);
aU.sum=zCc(8060);
local Hx=aV.regardParts
aV.regardParts=zCc(8061);
aU.come=zCc(8062);
a.on('week',zCc(2600))a.on('begin',zCc(8063))
s.screens.tmem=zCc(8064)
local kY=s.screens.city
s.screens.city=zCc(8065)

Sim.coldEnv[2637]=function()return E,a,aU,aj,y end
Sim.coldEnv[8013]=function()return C9,CG,CR,CY,D5,E,Fc,G,HE,Hx,I,N,R,S,X,a,aJ,aL,aU,aV,aa,aj,ak,bE,d,dy,kY,s,w5,xc,xx,y,yB end
end

end}
