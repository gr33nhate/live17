return{function(...)
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,_,X,G=a.U,a.L,a.People,a.A,a.Town
local Y,M,N=a.clamp,math.min,math.max
local I={}a.Memory=I
local aL={assisted={{'3Dl','3Dl'},38,{gr=4,tr=3}},studyGroup={{'3Dm','3Dm'},40,{tr=6,rp=6}},
guide={{'3Dn','3Dn'},65,{tr=8,rp=5}},partners={{'3Do','3Do'},80,{tr=15,rp=10}},help={{'3Dp','3Dp'},60,{gr=20,tr=5}},loan={{'3Dq','3Dq'},50,{gr=10}},paid={{'3Dr','3Dr'},40,{tr=15}},refuse={{'3Ds','3Ds'},50,{rs=15,tr=-5}},
doctor={{'19C','19C'},70,{gr=15,rp=5}},saved={{'3Dt','3Dt'},95,{gr=40,rp=20,tr=10}},betray={{'3Ct','3Ct'},90,{rs=40,tr=-30}},threat={{'3Du','3Du'},70,{fe=30,rs=15}},study={{'3Dv','3Dv'},90,{gr=35,rp=10,tr=10}},taught={{'3Dw','3Dw'},80,{gr=20,rp=20}},
witness={{'3Dx','3Dx'},90,{rp=-20,fe=10}},wronged={{'3Dy','3Dy'},70,{rs=25}},stood={{'3Dz','3Dz'},75,{gr=20,rp=15,tr=10}},rescue={{'3D+','3D+'},70,{gr=20,rp=10}},
kept={{'3D-','3D-'},60,{tr=15,gr=5}},broke={{'3E0','3E0'},70,{tr=-25,rs=20}},}I.KIND=aL
local aY=zCc(7978);
function I.last(f)return f.mem and f.mem[#f.mem]end
I.feel=zCc(4951);
I.remember=zCc(4952);
local jB=zCc(7979);
X.register('help_friend','people',{'3E1','3E1'},{
mins=30,test=zCc(7980),run=zCc(7981)})X.register('pay_school','people',{'3E6','3E6'},{mins=30,test=zCc(7982),run=zCc(7983)})I.atPlot=zCc(5669);
local bw=zCc(2603);
local He=zCc(7984);
I.week=zCc(2593);
a.on('week',I.week)local o1={'hospital','clinic','school','university','offices','paper','court'}a.on('year',zCc(7985))local E5=_.chance
_.chance=zCc(4114);
I.meet=zCc(7986);
local Db={{'tr',{'1fo','1fo'}},{'rp',{'1zi','1zi'}},{'gr',{'3EH','3EH'}},{'fe',{'3EI','3EI'}},{'rs',{'3EJ','3EJ'}}}
local G8=zCc(7987);
s.personMore[#s.personMore+1]=zCc(7988)
I.id=zCc(2594);
I.protected=zCc(7989);

Sim.coldEnv[2625]=function()return G,He,I,M,_,a,aL,aY,bw end
Sim.coldEnv[4161]=function()return E5,Y,a end
Sim.coldEnv[4929]=function()return I,Y,a,aL end
Sim.coldEnv[5697]=function()return I,a end
Sim.coldEnv[8001]=function()return Db,G,G8,I,M,N,_,a,aL,aY,bw,d,jB,o1,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,aX,U=a.U,a.L,a.A,a.Hero,a.Check
local I={}a.Mind=I
function I.change(b,l,e)local i,H=b.stress or 0,b.burnout or 0
b.stress,b.burnout=a.clamp(i+l,0,100),a.clamp(H+(e or 0),0,100)if i<80 and b.stress>=80 or H<60 and b.burnout>=60 then b.strain=true end
if b.stress<80 and b.burnout<60 then b.strain=nil end
end
function I.night(b8)local q,b=a.st,a.st.hero
if not b or b.dead or b.mindDay==q.day then return end
b.mindDay=q.day
local eI=b.workDay==q.day-1
local ot=q.wk and q.wk.tempo or 2
local v=eI and(ot==3 and 7 or ot==1 and-2 or 1)or-8
if b.ill then v=v+3 end
if b.food<25 then v=v+3 end
if b8=='street'then v=v+4 end
if b.jail then v=v+6 end
if v>1 then v=math.max(1,v-a.clamp(U.q(13),-2,2))end
local gz=(b.stress or 0)>=65
I.change(b,v,not eI and-5 or gz and 3 or-1)if b.burnout>=60 then b.energy=math.max(0,b.energy-8)end
if b.stress>=80 then aX.fx({mood=-2})end
end
a.on('night',I.night)X.register('quiet','leisure',{'3EV','3EV'},{mins=120,once=true,run=zCc(7990)})local P={{{'0gJ','0gJ'},'surv',2,9,9},{{'3EX','3EX'},'shoot',9,6,3},{{'3EY','3EY'},'mind',0,6,4},{{'3EZ','3EZ'},'fight',0,7,2},{{'1Ih','1Ih'},'speech',4,10,5},{{'3Ea','3Ea'},'probe',6,10,9},{{'3Eb','3Eb'},'probe',8,8,3},{{'3Ec','3Ec'},'trade',10,7,6},
{{'3Ed','3Ed'},'surv',3,9,2},{{'3Ee','3Ee'},'speech',1,8,4},{{'3Ef','3Ef'},'drive',0,10,9}}I.list=P
local function ap(u)return a.px(u[3])end
local ax=zCc(4612);
X.register('hobby','leisure',{'3En','3En'},{mins=60,tire=5,once=true,test=ax,run=zCc(7991)})I.rows=zCc(4671);
s.screens.leisure=zCc(4371)
s.screens.pastime=zCc(4613)
s.dealsMore[#s.dealsMore+1]={{'3C8','3C8'},'leisure'}

Sim.coldEnv[4418]=function()return I,P,U,a,d,s end
Sim.coldEnv[4674]=function()return P,U,a,ap,d,s end
Sim.coldEnv[8002]=function()return I,P,U,a,aX,ap,d end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,E,y=a.U,a.L,a.A,a.Hero,a.Town
local _={}a.Plan=_
local Au={{{'1Qv','1Qv'},{'3Ey','3Ey'}},{{'3Ez','3Ez'},{'3E+','3E+'}},
{{'3BQ','3BQ'},{'3E-','3E-'}},{{'0FQ','0FQ'},{'3F0','3F0'}},
{{'079','079'},{'3F1','3F1'}},{{'07A','07A'},{'3F2','3F2'}},{{'3F3','3F3'},{'3F4','3F4'}},
{{'3F5','3F5'},{'3F6','3F6'}},{{'3C8','3C8'},{'3F7','3F7'}},}function _.get()
local b=a.st.hero
b.plan=b.plan or{mode=1,days={},floor=0,health=40,target=0,family=true}return b.plan
end
local function b1(f)return f.mode==8 and(f.days[a.weekday()]or 1)or f.mode
end
_.market=zCc(3120);
local uL=zCc(7992);
function _.evening(b,c)if not b.plan or b.jail or b.army or a.st.way or a.Scene.waiting()>0 then return end
local f,aa=b.plan,a.st.day
if f.done==aa then return end
local A=b1(f)if A==1 then return end
local W
if A==2 then
if b.job and b.job.town==c.id and uL(b,60)then
local g=y.at(c,b.job.plot)a.Body.gain(a.Body.jobCraft(g),45)if aa%4==0 then b.skill=math.min(100,b.skill+1)end
W=true
else W=X.run(X.by.read)end
elseif A==3 then
if a.weekday()==6 then
local O=(b.cash-math.max(500,f.floor))//2
if O>0 then W=X.run(X.by.put,nil,O)end
end
elseif A==4 then
local x,fb=a.st.fam
for B,g in ipairs(x and x.kids or{})do
if not g.away and(not fb or g.bond<fb.bond)then fb=g end
end
if fb and b.home and b.home.town==b.town and uL(b,75)then
fb.bond=math.min(100,fb.bond+3)E.fx({mood=4});W=true
else
for B,p in ipairs(b.pp)do
if(p.kin or p.mate)and X.run(X.by.talk,nil,p)then W=true;break end
end
end
elseif A==5 then
W=X.run(X.by.walk)or X.run(X.by.stroll)if W and b.food>=40 and b.home and b.home.town==b.town then E.fx({health=1})end
elseif A==6 then
W=b.course and X.run(X.by['study'..b.course.lv])or X.run(X.by.read)
elseif A==7 then
local x=a.st.biz and a.st.biz.f
for k=1,#c.plots do
local v4=x and x[c.id*1000+k]if v4 and y.isOpen(c,k)and y.ownerOf(c.plots[k])==2 and(v4.inspected or-1)<=aa and uL(b,90)then
v4.inspected=aa+7;W=true;break
end
end
end
if A==9 then
local u=a.Mind.list[b.favorite]if u and b.cash-a.px(u[3])>=f.floor then W=X.run(X.by.hobby,nil,b.favorite)end
if not W then W=X.run(X.by.quiet)end
elseif W and(A==4 or A==5)then a.Mind.change(b,-6,-1)end
if W then f.done,f.count=aa,(f.count or 0)+1 end
end
_.stop=zCc(5151);
local BI=zCc(7993);
_.target=zCc(7994);
local function ab(k)return a.T(Au[k][1])end
local r9=zCc(7995);
local qw=zCc(5395);
s.screens.stops=zCc(5396)
local cj={{'3FW','3FW'},{'3FX','3FX'},{'3FY','3FY'},{'3FZ','3FZ'},{'3Fa','3Fa'},{'3Fb','3Fb'},{'0xn','0xn'}}s.screens.schedule=zCc(5142)
_.rows=zCc(5634);

Sim.coldEnv[3139]=function()return X,a,b1,y end
Sim.coldEnv[5187]=function()return Au,E,_,a,ab,b1,cj,d,s end
Sim.coldEnv[5443]=function()return BI,_,a,d,qw,r9,s end
Sim.coldEnv[5699]=function()return _,ab,d,s end
Sim.coldEnv[8003]=function()return BI,_,a,d,s end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bs,aj=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene
local at=s.screens
local kR={}a.RPG=kR
kR.LIST=a.data(1930,18,18,nil)local h7 zZz.h70=h7;
local be=zCc(5121);
local Gq=zCc(7996);
local F6=zCc(5122);
local Hz=zCc(5123);
aj.def('rpg',setmetatable({t=zCc(5124),
x=zCc(5125),},{__index=zCc(5126)}))kR.pick=zCc(5152);
a.on('night',function()local q=a.st
local b=q and q.hero
if not b or b.dead or b.jail or b.army or b.health<25 or aj.waiting()>0 then return end
q.rpg=q.rpg or{next=q.day+20,seen={}}if q.day<q.rpg.next or q.day-b.day0<20 then return end
q.rpg.next=q.day+50+a.rnd(50)
local g=kR.pick()if g and aj.push('rpg',{k=g})then q.rpg.seen[g]=q.day end
end)local Dr={{'honest',{'3Cg','3Cg'},{'43D','43D'}},{'kind',{'3Ci','3Ci'},{'3Cj','3Cj'}},{'brave',{'3Ck','3Ck'},{'3Cl','3Cl'}},{'generous',{'3Cm','3Cm'},{'3Cn','3Cn'}},
{'diligent',{'3Co','3Co'},{'43E','43E'}},{'careful',{'3Cq','3Cq'},{'3Cr','3Cr'}},{'loyal',{'3Cs','3Cs'},{'43F','43F'}},{'modest',{'3Cu','3Cu'},{'3Cv','3Cv'}}}
local function Bb(w)return(w+4)*10 end
at.rpg=zCc(4672)
at.perks=zCc(4624)
at.skills=zCc(5170)
at.rep=zCc(4657)

Sim.coldEnv[4676]=function()return Bb,Dr,E,a,aV,bs,d,s end
Sim.coldEnv[5188]=function()return E,F6,Gq,Hz,a,aV,be,bs,d,kR,zZz end
Sim.coldEnv[8004]=function()return a end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,_,U,G=a.U,a.L,a.A,a.People,a.Check,a.Town
local I={}a.School=I
local GK=zCc(7997);
local D3={[7]='eng',[20]='cook'}local fp=zCc(7998);
I.tutor=zCc(7999);
I.lesson=zCc(8000);
local h2=zCc(8001);
local wb=zCc(5143);
local md=zCc(8002);
X.register('trainPupil','people',{'3IT','3IT'},{mins=90,tire=10,
test=function(b,c,k,f)return md(b,f)end,run=zCc(8003)})local uS=zCc(8004);
local v3=zCc(8005);
a.Scene.def('graduate',{t={'3IZ','3IZ'},who=uS,
x=zCc(8006),o={{{'3Id','3Id'},function(i)return v3(i,1)end},{{'3Ie','3Ie'},function(i)return v3(i,2)end},
{{'3If','3If'},function(i)return v3(i,3)end}}})function I.tick()local q,b=a.st,a.st.hero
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
local HD={{'3Ig','3Ig'},{'3Ih','3Ih'},{'3Ii','3Ii'}}I.rows=zCc(5144);
s.screens.schoolmates=zCc(5145)
s.personMore[#s.personMore+1]=zCc(8009)

Sim.coldEnv[5189]=function()return HD,I,_,a,d,s,wb end
Sim.coldEnv[8005]=function()return D3,G,GK,I,U,_,a,d,fp,h2,s,uS,wb end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,E,aV,bs,aj,_,y=a.L,a.U,a.Hero,a.Self,a.Check,a.Scene,a.People,a.Town
local at,Y,N,M=s.screens,a.clamp,math.max,math.min
local R=40
local kS={}a.Secret=kS
local m7=zCc(5127);
local em=zCc(4621);
kS.find=em
local aL={deal={{'3Ip','3Ip'},nil,'police'},theft={{'3Iq','3Iq'},'theft','police'},bribe={{'3Ir','3Ir'},'bribe','police'},
betray={{'3Is','3Is'},nil,'workers'},illegal={{'3It','3It'},'illegal','police'}}kS.add=zCc(5128);
local u7=zCc(8010);
local uk=zCc(8011);
aj.def('secret',{t={'3Iv','3Iv'},who=zCc(8012),x=zCc(8013),o={{{'2mt','2mt'},zCc(8014),can=zCc(8015)},{{'3Iz','3Iz'},zCc(8016)},{{'3J1','3J1'},zCc(8017)},{{'3J4','3J4'},zCc(8018),mark='brave'},}})kS.promise=zCc(8019);
local mO=zCc(8020);
local EX=zCc(8021);
local jG=zCc(8022);
aj.def('remind',{t={'3J7','3J7'},who=zCc(8023),x=zCc(8024)})a.A.register('repay_promise','people',{'3JB','3JB'},{mins=20,test=zCc(8025),run=zCc(8026)})s.personMore[#s.personMore+1]=zCc(8027)
local function vK(Ju)local q=a.st
local b=q.hero
if not b or b.dead then return end
local a1=b.prom or{}for k=#a1,1,-1 do
local D=a1[k]local f=em(D.w)if not f then table.remove(a1,k)elseif q.day>=D.due and(b.jail or b.army)then D.due=q.day+14
elseif q.day>D.due then EX(k,D,f)elseif D.k=='visit'and not(q.way or b.jail or b.army)and b.town==f.town then mO(k,f);a.Press.note('life',{'3JD','3JD'},0,_.full(f),f.f and'а'or'')
elseif not Ju and not D.told and D.due-q.day<=7 then
if not D.uid then b.promiseId=(b.promiseId or 0)+1;D.uid=b.promiseId end
D.told=aj.push('remind',{uid=D.uid})or nil
end
end
end
kS.arrival=function()vK(true)end
a.on('night',function()vK()end)
kS.week=zCc(2595);
a.on('week',kS.week)at.duties=zCc(3624)
s.dealsMore[#s.dealsMore+1]={{'3JE','3JE'},'duties'}local x5=a.Legacy and a.Legacy.bequeath
if x5 then
a.Legacy.bequeath=zCc(8028)
end
kS.title=zCc(3342);
local pn=at.dead
at.dead=zCc(8029)

Sim.coldEnv[2630]=function()return a,aj,em,u7,vK end
Sim.coldEnv[3398]=function()return a,aV,bs,d end
Sim.coldEnv[3654]=function()return N,R,_,a,d,em,y end
Sim.coldEnv[4678]=function()return a end
Sim.coldEnv[5190]=function()return a,m7 end
Sim.coldEnv[8006]=function()return M,N,R,_,a,aL,aV,bs,d,em,jG,kS,m7,mO,pn,s,u7,uk,x5,y end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,X,G,aX=a.U,a.L,a.A,a.Town,a.Hero
local I={}a.Trade=I
local mN={{{'3Ja','3Ja'},{'3Jb','3Jb'}},
{{'3Jc','3Jc'},{'3Jd','3Jd'}},{{'3Je','3Je'},{'3Jf','3Jf'}},
{{'3Jg','3Jg'},{'3Jh','3Jh'}},{{'3Ji','3Ji'},{'3Jj','3Jj'}},
{{'3Jk','3Jk'},{'3Jl','3Jl'}},{{'3Jm','3Jm'},{'3Jn','3Jn'}},
{{'3Jo','3Jo'},{'3Jp','3Jp'}}}local jJ=zCc(5427);
I.pass=zCc(5660);
local h1=zCc(8030);
local I4=X.register('trade_task','trade',{'3Jq','3Jq'},{job=true,mins=120,tire=12,test=zCc(8031),run=zCc(8032)})a.on('night',function()local b=a.st.hero
if b.pupils and b.pupils<=a.st.day then
b.hasRec,b.pupils=true,nil
a.Press.note('life',{'3Jy','3Jy'},0)end
end)s.screens.trade_skill=zCc(5428)

Sim.coldEnv[5447]=function()return G,I,I4,a,aX,d,jJ,mN,s end
Sim.coldEnv[5703]=function()return a,jJ end
Sim.coldEnv[8007]=function()return G,a,aX,d,h1,jJ,mN end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,ah,aj=a.L,a.Family,a.Scene
local kh=zCc(8033);
local qk=zCc(8034);
local hg=zCc(8035);
local function f0(j,aY)local function ax(i)local b=a.st.hero
if j==4 then return end
if not kh(i)then return d(-13569)end
if b.cash<i.cost then return d(-226)end
if j==3 and a.Check.sk('med')<15 and not(b.reading and(b.reading[51]or 0)>=3)then
return d(-13570)
end
end
return{aY,function(i)local f,g=kh(i)local b=a.st.hero
if not f or ax(i)then return d(-13571)end
if j==4 then
for B,p in ipairs(b.pp)do
if p~=f and p.town==b.town and p.rs and p.rs.gr>=35 then
p.rs.gr=p.rs.gr-35;hg(f)return d(-13572)
end
end
a.Mind.change(b,8)return d(-13573)end
a.pay('hero',{j==1 and f.town or b.town,'biz'},i.cost,j==1 and'doctor'or'study')if j==1 then
hg(f);g.bond=math.max(0,g.bond-3)return d(-13574)
end
qk(g)if j==2 then
a.Mind.change(b,6)return d(-13575)end
local n,bc,a5=a.Check.roll({s={4,8},sk='med',dom='med',d=18},'familyCare')a.Mind.change(b,10)
if n>=0 then hg(f)end
return(n>=0 and d(-13576)or d(-13577))..'\n'..a.Check.say(n,bc,a5)end,can=ax}end
aj.def('twoBills',{t={'3KA','3KA'},who=function(i)return kh(i)end,
x=zCc(8036),o={f0(1,{'3KD','3KD'}),f0(2,{'3KE','3KE'}),f0(3,{'3KF','3KF'}),f0(4,{'3KG','3KG'})}})a.Household.bills=zCc(2596);
a.on('week',function()a.Household.bills()end)

Sim.coldEnv[2632]=function()return a,ah,aj end
Sim.coldEnv[8008]=function()return a,ah,d,kh end
end
do
local a=Sim
a.Incidents={deck=a.data(1948,350,350,nil)}end
do
local a=Sim
a.Incidents.out=a.data(2298,350,350,nil)end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local I,U,aX,s,d=a.Incidents,a.Check,a.Hero,a.U,a.L
local GA={{'3sL','3sL'},{'3sM','3sM'},{'0FQ','0FQ'},{'3sN','3sN'},{'3sO','3sO'},{'3sP','3sP'},{'3sQ','3sQ'},{'3sR','3sR'}}
local uv={60,140,190,240,270,295,325,350}function I.category(z)for k,db in ipairs(uv)do if z<=db then return k end end
end
local bE=zCc(5129);
local fb=zCc(5130);
local ae=zCc(2597);
local eZ=zCc(5131);
local Dn={[31]=1,[33]=1,[101]=1,[188]=1,[249]=1,[252]=1,[261]=1,[317]=1}
local o3={[162]=1,[164]=1,[167]=1,[171]=1,[174]=1}local DE={[147]=1,[164]=1,[173]=1}local ti={[184]=1,[190]=1}local Eq={[141]=11,[157]=9}local function gy(z,b,i)if Dn[z]and a.year()>=1955 or DE[z]and not b.job then return end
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
for k,g in ipairs(a.st.fam and a.st.fam.kids or{})do
if not g.away and a.Family.age(g)>=7 and a.Family.age(g)<=(Eq[z]or 17)and(not i or fb(i)==g)then return k end
end
return
end
if z<=220 then
for B,f in ipairs(b.pp)do
if(f.town==b.town)~=(ti[z]~=nil)and(not i or i.uid and i.uid==f.uid)then
if z<=175 and f.mate and(f.mate>=2 or not o3[z])or z>=176 and z<=190 and f.kin or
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
I.fits=gy
local function dI(b)if not b.inc then b.inc={seen={},wait={},last={}}end
return b.inc
end
local IN={56,42,35,56,112,84,84,35}local function E1(t,b,w,aa)
local mv=aa-(w.rep or 0)>=168
local fi=(uv[t-1]or 0)+1
local bX=uv[t]-fi+1
local m_=a.hash(a.st.seed,aa,t,33)%bX
for j=0,bX-1 do
local z=fi+(m_+17*j)%bX
if j==0 and t==6 and b.mayor==b.town and m_%2==0 then
local jF=291+m_%5
if not w.seen[jF]or mv and aa-w.seen[jF]>=6720 then return jF end
end
local db=w.seen[z]if(not db or mv and aa-db>=6720)and gy(z,b)and(#w.wait<8 or not I.deck:get(z)[5])then return z end
end
end
I.pick=zCc(2598);
I.offer=zCc(2599);
local IR={build=1,eng=4,cook=3,talk=5,probe=9,surv=2,lead=11,money=4,teach=5,trade=5,mind=8,law=4,manage=10,drive=3,med=4,speech=5,fight=1,sneak=3}local uh={'careful','diligent','loyal','kind','honest','brave','generous','diligent'}
local pj=zCc(5132);
local Cy=zCc(5133);
local vR=zCc(5134);
local cy=zCc(5135);
local aJ=zCc(5136);
local iS=zCc(8037);
local lh=zCc(5137);
a.Scene.def('incident',{t=function(i)return a.T(GA[I.category(i.id)])end,
who=bE,x=zCc(5138),o={{zCc(5139),aJ,can=Cy},{function(i)return a.T(I.out:get(i.id)[3])end,lh,can=zCc(5140)},{{'0t5','0t5'},function()end}}})function I.resolve()
local b,aa=a.st.hero,a.st.day
if not b.inc or b.dead then return end
local ep=b.inc.wait
for k=#ep,1,-1 do
local i=ep[k]if aa>=i.due then
table.remove(ep,k)if(not i.uid or bE(i))and(not i.kid or fb(i))then
local u=I.deck:get(i.id)local E6=cy(i,u[7],true)
a.Press.tell('life',0,{u[3],u[6]},E6)U.cnt('followed')end
end
end
end
local ot={{'3se','3se'},{'1Qv','1Qv'},{'3sf','3sf'}}function I.tick()local q,b=a.st,a.st.hero
if not b or b.dead then return end
I.resolve()if b.army or b.jail or q.way or b.health<25 or b.ill and b.ill.sev==2 or a.Scene.waiting()>0
or q.story and q.story.pend and not q.story.off or q.day-b.day0<10 then return end
local w=dI(b)if q.day<(w.next or 0)or q.days and q.day-(q.days.last or-10)<3 then return end
local z=I.pick(b,q.day)if I.offer(z)then
w.day=q.day
w.next=q.day+({36,19,8})[q.detail or 2]+a.hash(q.seed,q.day,z)%5
else w.next=q.day+14 end
end
a.on('night',I.tick)local G5=s.screens.menu
s.screens.menu=zCc(4396)

Sim.coldEnv[2635]=function()return E1,I,IN,a,aX,dI,gy end
Sim.coldEnv[4427]=function()return G5,a,d,ot,s end
Sim.coldEnv[5195]=function()return Cy,I,IR,U,a,aX,bE,cy,d,dI,eZ,fb,gy,iS,pj,uh,vR end
Sim.coldEnv[8011]=function()return I,U,a,cy,d,vR end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local s,d,aX,_,X,G=a.U,a.L,a.Hero,a.People,a.A,a.Town
local dW={}a.Pulse=dW
dW.trait=zCc(5141);
local EK={5,2,3,6,4,1,4,5}function dW.edge(t)return dW.trait(EK[t])end
local c9=zCc(8038);
local AU=zCc(8039);
a.Scene.def('newchief',{t={'3si','3si'},who=a.Secret.find,
x=function(i)return d(-15789)
end,o={{{'3sk','3sk'},zCc(8040)},{{'3sm','3sm'},zCc(8041)},{{'3so','3so'},zCc(8042),can=AU}}})local pc=zCc(4622);
dW.advance=pc
a.on('week',function()local q=a.st
local b=q.hero
if q.day%28~=0 or not b or b.dead then return end
for B,c in ipairs(q.towns)do
local CX,B,mN=G.labour(c)c.scarcity=mN>CX and math.min(10,(mN-CX)*20//mN)or nil
end
for B,f in ipairs(b.pp)do pc(f,b,q.day//28)end
end)dW.about=zCc(8043);
a.Scene.def('division',{t={'3t3','3t3'},who=a.Secret.find,x={'3t4','3t4'},
o={{{'3t5','3t5'},zCc(8044),can=zCc(8045)},
{{'3t8','3t8'},zCc(8046)},{{'3tA','3tA'},zCc(8047),can=zCc(8048)}}})dW.inherit=zCc(8049);
local t_={{'0+v','0+v'},{'0+w','0+w'},{'0+x','0+x'},{'3tC','3tC'}}
dW.tree=zCc(3643);
local du=' shift read walk stroll wash buy_food meal pray sport doctor medicine sleep_home '
local function jH(P,z)for k,g in ipairs(P or{})do if g==z then return k end end
end
dW.recent=zCc(4115);
s.screens.shortcuts=zCc(5168)
s.screens.overview=zCc(4407)
s.screens.performance=zCc(4623)

Sim.coldEnv[3660]=function()return _,a,d,s,t_ end
Sim.coldEnv[4172]=function()return a,du,jH end
Sim.coldEnv[4428]=function()return a,aX,d,s end
Sim.coldEnv[4684]=function()return _,a,d,dW,s end
Sim.coldEnv[5196]=function()return X,a,d,du,jH,s end
Sim.coldEnv[8012]=function()return AU,a,c9,d,dW end
end
do local zCc,zZz=Sim.cold,{}

local a=Sim
local d,s,_,y,E,aV,aj,I=a.L,a.U,a.People,a.Town,a.Hero,a.Self,a.Scene,a.Memory
local Y,M,N=a.clamp,math.min,math.max
local R=a.Story and a.Story.RATE or 40
local aU={}a.Visits=aU
local function G(w)return d(w[1],w[2])end
local function S()return a.st.hero end
local ak=a.data(2648,93,93,nil)local Eh,xI,xn='gr gr gr gr gr rs rs rs rs fe fe rp rp rp rp tr tr tr tr any any any any any any any any any any any any near near near near nojob nojob old old old old young young young away away away away away same same same','brave brave brave generous generous kind kind kind honest honest honest cruel cruel coward coward mean mean crime crime crime work work work mayor mayor mayor biz biz ret ret ret ret long long long hg hg hg hg hb hb',52
local Da=a.data(2741,0,15,"|help:01|loan:02|study:03|taught:04|stood:05|saved:06|rescue:07|kept:08|assisted:09|doctor:0A|refuse:0B|betray:0C|threat:0D|wronged:0E|broke:0F")local Dm=' help loan study taught stood saved rescue kept assisted doctor 'local C3=' refuse betray threat wronged broke 'local aL=a.data(2756,0,11,"|brave:01|generous:02|kind:03|honest:04|cruel:05|coward:06|mean:07|crime:08|work:09|mayor:0A|biz:0B")local xd={brave='brave',generous='generous',kind='kind',honest='honest',cruel='cruel',coward='coward',faithless='mean',greedy='mean'}local bE=zCc(8050);
local yL=zCc(8051);
local CS=zCc(8052);
local aK=zCc(8053);
local dy=zCc(8054);
aU.plot=zCc(8055);
aj.def('visit',setmetatable({who=bE,t=function(i)return a.cap(aK(ak:get(i.i).t,i))end,x=function(i)return aK(ak:get(i.i).x,i)end},
{__index=zCc(8056)}))aU.note=zCc(8057);
local Fp,HS=a.Legacy.deed,a.Legacy.project
a.Legacy.deed=zCc(8058);
a.Legacy.project=zCc(8059);
aU.sum=zCc(8060);
local HL=aV.regardParts
aV.regardParts=zCc(8061);
aU.come=zCc(8062);
a.on('week',zCc(2600))a.on('begin',zCc(8063))
s.screens.tmem=zCc(8064)
local k2=s.screens.city
s.screens.city=zCc(8065)

Sim.coldEnv[2637]=function()return E,a,aU,aj,y end
Sim.coldEnv[8013]=function()return C3,CS,Da,Dm,E,Eh,Fp,G,HL,HS,I,N,R,S,Y,_,a,aK,aL,aU,aV,aj,ak,bE,d,dy,k2,s,xI,xd,xn,y,yL end
end

end}
