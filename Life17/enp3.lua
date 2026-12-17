return{[1]=function(a,dE,b8,C,ew)
return function(bn,b8,eg)local R,i,ay,O,Q=a.screen,a.center,a.sel,a.hero,a.hitCount
local M=bn[b8]a.screen,a.center,a.sel,a.hero='map',M,M,M
a.follow={path=eg and{}or bn,at=b8,key=(eg and'p'or'r')..b8..'.'..bn[#bn]}
local x,as=pcall(function()dE.prepare();if not a.dry then dE.showmap(false)end end)a.screen,a.center,a.sel,a.hero,a.follow,a.hitCount=R,i,ay,O,nil,Q
if not x then error(as,0)end
if a.dry then error('ready',0)end
local bh,am=ew(M)local f_=C(bh*80+am%2*40,200,a.cols*80-240)
am=C(am,3,a.rows-4)return function(u)local p,A=ew(u);return 240+p*80+A%2*40-f_,319+(A-am)*69 end
end
end,
[2]=function(bK,bg,K,fu,bm,l,F,gA)
return function(P,S,y,z,aF,bc,_)_=_ or{}local fI,fJ=bK(P,z,aF);local da,db=bK(y,z,aF);local el,em=bK(y,S,aF)local O=bc-aF
local d=_.fl or 1
local cX=O/d
local gy=l(2,F(_.wh or 5,K(cX*0.5)))if(_.nl or 0)>0 then for u=0,d-1 do gA(fI,fJ,da,db,u*cX+cX*0.32,gy,_.nl,_.w or 2)end end
if(_.dark or 3)>0 then fu(da,db,el,em,el,em-O,da,db-O,_.dark or 3)end
bm({P,z,aF,y,z,aF,y,S,aF,y,S,bc,y,z,bc,y,z,aF,y,z,bc,P,z,bc,P,z,aF})bg({P,z,aF,y,z,aF,y,S,aF,y,S,bc,y,z,bc,P,z,bc})end
end,
[3]=function(bg,bm,l,a8)
return function(P,S,y,z,n,E,eJ,aq)
local as=0.035
P,S,y,z=P-as,S-as,y+as,z+as
aq=aq or 3
if eJ=='v'then
local w=(P+y)/2
a8({y,z,n},{y,S,n},{w,S,n+E},{w,z,n+E},l(2,aq-1))bm({P,z,n,y,z,n,w,z,n+E,P,z,n,w,z,n+E,w,S,n+E,y,S,n,y,z,n})bg({P,z,n,y,z,n,y,S,n,w,S,n+E,w,z,n+E})
else
local w=(S+z)/2
a8({P,z,n},{y,z,n},{y,w,n+E},{P,w,n+E},aq+2)a8({y,z,n},{y,S,n},{y,w,n+E},{y,w,n+E},2)bm({y,S,n,y,z,n,y,w,n+E,y,S,n,y,z,n,P,z,n,P,w,n+E,y,w,n+E})bg({P,z,n,y,z,n,y,S,n,y,w,n+E,P,w,n+E})
end
end
end,
[4]=function(bg,bm,a8)
return function(P,S,y,z,n,E,aq)local as=0.035
P,S,y,z=P-as,S-as,y+as,z+as
local bt,bu=y-P,z-S
local p,A,i,k
if bt>=bu then p,A,i,k=P+bu/2,S+bu/2,y-bu/2,S+bu/2 else p,A,i,k=P+bt/2,z-bt/2,P+bt/2,S+bt/2 end
aq=aq or 3
local bz,bA={p,A,n+E},{i,k,n+E}if bt>=bu then
a8({P,z,n},{y,z,n},bA,bz,aq+2);a8({y,z,n},{y,S,n},bA,bA,2)bm({P,z,n,y,z,n,y,S,n,i,k,n+E,y,z,n,i,k,n+E,p,A,n+E,P,z,n})bg({P,z,n,y,z,n,y,S,n,i,k,n+E,p,A,n+E})else
a8({P,z,n},{y,z,n},bz,bz,aq+2);a8({y,z,n},{y,S,n},bA,bz,2)
bm({P,z,n,y,z,n,y,S,n,i,k,n+E,p,A,n+E,y,z,n,p,A,n+E,P,z,n})bg({P,z,n,y,z,n,y,S,n,i,k,n+E,p,A,n+E})end
end
end,
[5]=function(eA,bK,K,c9,l,bn)
return function(bH,r,R,fg)local G,e=bK(bH,r,0)if fg then
local c,dx={},R*0.36
for ac=0,3 do
local X=e-R+R*0.27*ac
local p=dx*(0.25+ac*0.25)c[#c+1]=G+p*0.45;c[#c+1]=X;c[#c+1]=G-p;c[#c+1]=X+R*0.2;c[#c+1]=G+p;c[#c+1]=X+R*0.2
c[#c+1]=G+1;c[#c+1]=X+R*0.05;c[#c+1]=G+p*0.8;c[#c+1]=X+R*0.13
end
c[#c+1]=G;c[#c+1]=e-2;c[#c+1]=G;c[#c+1]=e
bn(c);c9({G,e-R,G-dx,e-2,G+dx,e-2})
else
local E=R*0.36
local am=e-R*0.62
local c,w={G,e,G,am+E},{}for ac=0,9 do
local p=math.pi/2+ac*math.pi*2/9
local N=E*(0.92+(ac*7+K(G))%3*0.1)c[#c+1]=G+N*math.cos(p);c[#c+1]=am+N*math.sin(p);w[#w+1]=c[#c-1];w[#w+1]=c[#c]end
local ac=1
while ac<E*1.5 do
local X=am+E*0.75-ac
local dV=l(0,E*E-(X-am)*(X-am))^0.5
local p,A=G+dV*0.1,G+dV*0.9
if K(ac/2)%2==1 then p,A=A,p end
c[#c+1]=p;c[#c+1]=X;c[#c+1]=A;c[#c+1]=X
ac=ac+2+eA.lod
end
bn(c);c9(w);c9({G-1,e,G+1,e,G+1,am,G-1,am})end
end
end,
[6]=function(Z,b,a,h)
return function(g,u)local dC=h.Countries()if u==15 then
if(g.startFall or a.year+1)-1<1885 then return b(false,'Steam boiler house')end
if Z.nuclear(g)then return b(false,'Nuclear power station')end
for U,M in ipairs(g.cells)do
for k=1,6 do local N=h.near(M,k);if N and h.stream(M,N)then return b(false,'Hydropower station')end end
end
return(a.year<1950 or dC[g.country].fuel)and b(false,'Coal power plant')or b(false,'Gas power plant')end
if u==16 then return b(false,'Water pumping')end
if u==17 then return b(false,'Sewage treatment')end
if u==18 then return(a.year>=1900 and dC[g.country].high>135 and g.class>2)and b(false,'Waste incinerator')or b(false,'Landfill')end
return Z.placeName(u)end
end,
[7]=function(b,s)
return function(g)if not g then return{}end
if g.ghost then
local V=b(false,'Streets stand empty, shutters nailed shut.')return{{b(false,'Cleanliness'),V},{b(false,'Health & care'),b(false,'No one left to treat the sick.')},
{b(false,'Comfort'),b(false,'All public utilities have stopped.')},{b(false,'Safety'),b(false,'No patrols; houses stand abandoned.')},}end
local k=g.d
local eW=k.clean>=8 and b(false,'Streets and yards are tidy; water runs steadily.')
or k.clean>=5 and b(false,'Main streets are clean, though water cuts happen in the evening.')or b(false,'Trash piles up by houses and locals complain about unsafe water.')
local gm=(g.risk or 50)>=58 and b(false,'Many people cough in queues. ')or b(false,'Passers-by look healthy. ')local e6=not g.services[3]and b(false,'There is no hospital in this settlement.')
or g.services[3].open==0 and b(false,'The local hospital is closed.')or k.care>=7 and b(false,'Locals praise the doctors; admissions are open.')or b(false,'Doctors see patients, but the queue stretches outside.')
local dG=s((k.clean+k.care+k.safe)/3)local eY=dG>=7 and b(false,'Overall living feels comfortable. ')or dG>=5 and b(false,'Daily life is modest but manageable. ')or b(false,'Life here is rough and services struggle. ')
local gb=(g.power or 0)>=65 and b(false,'Power runs without outages.')or b(false,'Evening outages are common.')local dZ=g.services[4]and g.services[4].open>0
local cz
if k.safe>=8 then
cz=dZ and b(false,'A patrol watches the square; evenings are calm.')
or b(false,'Evenings on the streets are quiet and calm.')elseif k.crimes>0 then
cz=(dZ and b(false,'Patrols are rare; ')or b(false,'There is no police post here; '))..b(false,'at the market people warn to watch your pockets.')
else
cz=b(false,'The mood is cautious, though no thefts are reported.')end
return{{b(false,'Cleanliness'),eW},{b(false,'Health & care'),gm..e6},{b(false,'Comfort'),eY..gb},
{b(false,'Safety'),cz},}end
end,
[8]=function(b,a,h,C,F,s)
return function(g)if not g or g.ghost or not g.d then return{}end
local Z,k,ds=a.Civic,g.d,g.services or{}local function a7(u)return ds[u]~=nil and ds[u].open>0 end
local function b6(Q,p,A,i,as)return Q>=8 and p or Q>=6 and A or Q>=4 and i or as end
local an=Z.econState(g)local b0=a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g)or 8
local aP=s((Z.meanWeeklyWage(g)or 25)*(an.mult or 1))local ab={}local function aZ(...)local E={...}if a.Story and a.Story.whyTown then E[5]=E[5]..a.Story.whyTown(g.id or h.S(g.cells[1]),E[1])end
ab[#ab+1]=E
end
aZ('clean',b(false,'Cleanliness'),C(k.clean,1,10),b6(k.clean,b(false,'tidy streets, clean water'),b(false,'mostly clean'),b(false,'rubbish and water cuts'),b(false,'dirty, better boil the water')),
b(false,'Water ')..s(g.water or 0)..b(false,'%, sewage ')..s(g.sewer or 0)..b(false,'%, rubbish removal ')..s(g.waste or 0)..'%.'..((g.now or 0)>=2 and b(false,' Factories smoke.')or''),k.clean<=3 and b(false,'You fall ill noticeably more often.')or b(false,'No harm to your health.'),
{{b(false,'Housing'),'housing'},{b(false,'Town Hall'),'politics'}})local cN=a7(3)and C(k.care,1,10)or F(3,C(k.care,1,10))aZ('care',b(false,'Medicine'),cN,not ds[3]and b(false,'no hospital here')or not a7(3)and b(false,'the hospital is closed')
or b6(cN,b(false,'good doctors, no queues'),b(false,'open every day'),b(false,'queues from dawn'),b(false,'almost never any room')),a7(3)and(b(false,'Doctors in town: ')..(k.doctors or 0)..'.')or b(false,'People go to other towns for treatment.'),
cN<=3 and b(false,'Illness is dangerous here: keep medicine in your bag.')or b(false,'A visit costs from $6; once a week there is a free queue.'),{{b(false,'Clinic'),'clinic'},{b(false,'Buy medicine'),'shop'}})
aZ('safe',b(false,'Safety'),C(k.safe,1,10),b6(k.safe,b(false,'calm evenings'),b(false,'rare thefts'),b(false,'watch your pockets'),b(false,'stay home after dark')),
(a7(4)and b(false,'Police are at work. ')or b(false,'No police. '))..b(false,'Incidents a year: ')..a.num(k.crimes or 0)..'.',k.safe>=7 and b(false,'The law is strict: offenders are almost surely caught.')or b(false,'Raids are rarer, but so is help.'),
{{b(false,'Law and court'),'law',1},{b(false,'Town Hall'),'politics'}})local bl=an.id=='boom'and 9 or an.id=='stable'and 7 or an.id=='stagnant'and 4 or 2
if aP>=40 then bl=bl+1 elseif aP<22 then bl=bl-1 end
bl=C(bl,1,10)aZ('work',b(false,'Work'),bl,a.lower(an.tag)..b(false,', about $')..aP..b(false,' a week'),
an.desc,(g.now or 0)>0 and(b(false,'Main industry: ')..h.product(g,1)..'.')or b(false,'No factories: shops, farms and workshops.'),{{b(false,'Vacancies'),'jobs',1},{b(false,'Own business'),'business',2}})
local cA=aP>0 and(b0+14)/aP or 1
local ap=C(s(11-cA*12),1,10)aZ('price',b(false,'Prices'),ap,b6(ap,b(false,'cheap to live'),b(false,'bearable'),b(false,'dear for a newcomer'),b(false,'hard to afford'))..b(false,', a room $')..b0,
b(false,'A room and plain food take ')..C(s(cA*100),5,200)..b(false,'% of the usual wage.'),b(false,'A dorm bed costs a third less than a room.'),
{{b(false,'Housing'),'housing'},{b(false,'Shops'),'shop'}})local cV=a7(2)and 10 or(g.class or 1)>=2 and 6 or a7(1)and 4 or 1
aZ('edu',b(false,'Education'),cV,a7(2)and b(false,'there is a university')or cV==6 and b(false,'school and college')or cV==4 and b(false,'a school only')or b(false,'nowhere to study'),
b(false,'A diploma opens jobs that pay one and a half to two times more.'),a7(2)and b(false,'You can get a degree here.')or b(false,'You will have to travel for a university.'),
{{b(false,'Study'),'edu_law',1},{b(false,'Newspaper'),'press'}})local d6=not g.roadNet or g.roadNet==h.mainNet
local eq=C(1+(d6 and 3 or 0)+(g.station and 3 or 0)+(g.air and 2 or 0)+((k.road or 5)>=7 and 1 or 0),1,10)aZ('way',b(false,'Transport'),eq,(g.air and b(false,'train, coach, plane'))or(g.station and b(false,'there is a station'))or(d6 and b(false,'road and coach only'))or b(false,'hardly any roads'),
b(false,'Road quality ')..(k.road or 5)..'/10.',eq<=4 and b(false,'Leaving is harder: try lifts or your own cart.')or b(false,'Neighbouring towns are easy to reach.'),
{{b(false,'Tickets'),'transit',1},{b(false,'Hitchhike'),'transit',3}})local dN=C(s((k.clean+k.care+k.safe)/3*0.7+(g.power or 50)/100*3),1,10)aZ('comf',b(false,'Comfort'),dN,b6(dN,b(false,'pleasant to live in'),b(false,'ordinary life'),b(false,'modest life'),b(false,'life is hard')),
(g.power or 0)>=65 and b(false,'Power runs without outages.')or b(false,'The lights go out in the evenings.'),b(false,'Combines cleanliness, medicine, safety and power.'),
{{b(false,'Go for a walk'),'go_walk'},{b(false,'People'),'place',3}})return ab
end
end,
[9]=function(ex,m,ao,b,aY,a,C,l,s)
return function(bp)
local aj=aY.pendingReq;local c=a.person
if not aj or not c then a.screen='place';return end
local i=ao.contacts[aj.idx]local cR=i and i.trust or 40
local a9=aj.tpl or 1
local I=aj.amt or 24
local c_=l(4,s(I*0.4))if not bp then a.header(b(false,'A friend asks'),aj.name..' · '..aY.friendTier(cR)..' '..cR..'/100')end
local aS,bb,a4,a1,a0,a6,a5
if a9==1 then
aS=b(false,'"Family medical emergency — I urgently need $'..I..' for two weeks. Times are tight, can you lend it?"')
a1=c.cash>=I
a0=c.cash>=c_
bb=b(false,'Lend $'..I..' (+14 trust, delay risk)')a4=b(false,'Give $'..c_..' gift (+4 trust)')a6=function()
c.cash=c.cash-I
local gf=(cR>=72)or(a.rollHero(100)<=75)aY.owedReturns[#aY.owedReturns+1]={name=aj.name,amt=gf and I or s(I*0.5),fullAmt=I,dueDay=(a.elapsed or 0)+14}if i then i.trust=C(i.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Lent $'..I..' to '..aj.name))
end
a5=function()c.cash=c.cash-c_
if i then i.trust=C(i.trust+4,0,100)end
end
elseif a9==2 then
aS=b(false,'"Landlord threatens eviction — need a $'..I..' guarantee deposit for two weeks!"')
a1=c.cash>=I
a0=c.cash>=10
bb=b(false,'Post $'..I..' deposit (+10 stress, +15 trust)')a4=b(false,'Chip in -$10 only (-2 trust)')a6=function()
c.cash=c.cash-I;c.stress=C((c.stress or 0)+10,0,100)local eL=(a.rollHero(100)<=80)and I or s(I*0.6)aY.owedReturns[#aY.owedReturns+1]={name=aj.name,amt=eL,fullAmt=I,dueDay=(a.elapsed or 0)+14}if i then i.trust=C(i.trust+15,0,100)end
a.log(b(false,'Friends'),b(false,'Backed '..aj.name..' with $'..I))end
a5=function()c.cash=c.cash-10;if i then i.trust=l(0,i.trust-2)end
end
elseif a9==3 then
aS=b(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..I..' in hardware — exhausting work..."')a1=c.cash>=I and c.energy>=30 and c.health>25
a0=c.cash>=(I+8)bb=b(false,'Haul yourself (-$'..I..', -34 en, +18 stress)')
a4=b(false,'Pay movers (-$'..(I+8)..', save health)')a6=function()c.cash=c.cash-I;c.energy=l(0,c.energy-34)c.stress=C((c.stress or 0)+18,0,100);c.health=l(1,c.health-4)if i then i.trust=C(i.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Heavy repair for '..aj.name))end
a5=function()c.cash=c.cash-(I+8);if i then i.trust=C(i.trust+8,0,100)end
end
elseif a9==4 then
aS=b(false,
'"Moving elderly parents across town — need $'..I..' for transport and heavy lifting on stairs."')a1=c.cash>=I and c.energy>=26
a0=c.energy>=18
bb=b(false,'Pay & lift (-$'..I..', -28 en, +14 stress)')
a4=b(false,'Help 1h (-16 en, +6 stress, -3 trust)')a6=function()c.cash=c.cash-I;c.energy=l(0,c.energy-28);c.stress=C((c.stress or 0)+14,0,100)if a.EduLaw and a.EduLaw.course then a.EduLaw.course.missed=(a.EduLaw.course.missed or 0)+1 end
if i then i.trust=C(i.trust+12,0,100)end
a.log(b(false,'Friends'),b(false,'Helped '..aj.name..' move house.'))end
a5=function()c.energy=l(0,c.energy-16);c.stress=C((c.stress or 0)+6,0,100)
if i then i.trust=l(0,i.trust-3)end
end
elseif a9==5 then
aS=b(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..I..')?"')
a1=(c.cash>=I or(a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1))and c.energy>=24
a0=true
bb=b(false,'Cover shift (-$'..I..', +15 stress, +15 trust)')a4=b(false,'Plead with foreman (+8 stress, -4 trust)')
a6=function()if a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1 then
a.Jobs.current.shiftsDone=a.Jobs.current.shiftsDone-1
else
c.cash=l(0,c.cash-I)end
c.energy=l(0,c.energy-24);c.stress=C((c.stress or 0)+15,0,100)if i then i.trust=C(i.trust+15,0,100)end
a.log(b(false,'Friends'),b(false,'Covered shift for '..aj.name))end
a5=function()c.stress=C((c.stress or 0)+8,0,100);if i then i.trust=l(0,i.trust-4)end
end
else
local c3=a.Politics and a.Politics.mayorCid==aj.cid
aS=c3
and b(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or b(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')a1=true
a0=c.cash>=14
bb=c3 and b(false,'Waive fine (-8% approval, +14 trust)')
or b(false,'Spend recommendation (+12 stress, +14 trust)')a4=b(false,'Give $14 toward the fine honestly (+5 trust)')a6=function()if c3 and a.Politics and a.Politics.changeApproval then
a.Politics.changeApproval(aj.cid,-8)else
c.hasRec=false;c.stress=C((c.stress or 0)+12,0,100)end
if i then i.trust=C(i.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Risked reputation for '..aj.name))
end
a5=function()c.cash=c.cash-14;if i then i.trust=C(i.trust+5,0,100)end
end
end
local cd=(a9==6)and 20 or 18
if bp then
if bp~=3 and not(bp==1 and a1 and c.cash>=I*4 or bp==2 and a0 and c.cash>=I*2)then return false end
if bp==1 then a6()elseif bp==2 then a5()elseif i then i.trust=l(0,i.trust-cd)end
aY.pendingReq=nil;return true
end
if a.Talk then aS=a.Talk.request(aj,aS)end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=aj.name,cid=aj.cid,role=aj.role},2)local e=l(250,a.wrapAt(aS,136,76,332,27)+20)local function cY()aY.pendingReq=nil
if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then
a.screen='week_report'else
a.screen='place'end
end
local function cT(M,c5)if a.Habit and ex[a9]then a.Habit.friend(a9,M,c5)end end
a.btn(8,e,464,70,bb,function()if not a1 then
a.err=b(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
m.tx(function()a6();cT(1,bb);cY()end)end)a.btn(8,e+80,464,70,a4,function()if not a0 then
a.err=b(false,'Cannot afford partial help either — must refuse.')
return
end
m.tx(function()a5();cT(2,a4);cY()end)end)a.btn(8,e+160,464,70,b(false,'Refuse (-'..cd..' trust)'),function()m.tx(function()if i then i.trust=l(0,i.trust-cd)end
a.log(b(false,'Friends'),b(false,'Refused '..aj.name..' (-'..cd..' trust).'))
cT(3,b(false,'Refuse'));cY()end)end)end
end,
[10]=function(m,D,a,C,l)
return function(c,fw)local fd=c.stats and c.stats[2]or 5
local fD=C(D.curWeight(c)/l(1,D.maxWeight(c)),0,1.5)local bX=(1.25-0.05*fd)*(1+0.4*fD)if D.trait(c,'lame')then bX=bX*(m.mods.items_housing and a.Items.hasItem(15)and 1.2 or 1.5)end
if a.Maim then bX=bX*a.Maim.step(c)end
local cH=math.ceil(fw*bX)if(c.illness or 0)==1 then return math.ceil(cH*1.25)elseif(c.illness or 0)>=2 then return cH*2 end
return cH
end
end,
[11]=function(D,a,C)
return function(bw,gB)local dg,fW,eP=(bw or''):match('^|([^|]+)|([%d,]+)|(.*)$')local p={}for r in(fW or''):gmatch('%d+')do p[#p+1]=tonumber(r)end
local c=D.reroll()if dg and#p==10 then
c.name,c.sex,c.age=dg,p[1],p[2]
c.stats={5,C(p[3],1,10),5,5,5,C(p[4],1,10)}c.m,c.day,c.home,c.start,c.travel=p[6],p[7],p[8],p[9],p[10]c.skills={work=10,nav=p[4]*8,drive=p[5]*8,count=20}end
a.person=D.spawn(c)if dg and#p==10 then a.hero=p[9];a.sel=p[9];a.center=p[9]end
a.logbook={}for k in(eP or''):gmatch('[^;]+')do a.logbook[#a.logbook+1]=k end
end
end,
[12]=function(bs,D,b,a,K)
return function()local c=a.candidate or a.person
if not c then a.screen='start';return end
local d=bs.parse(bs.of(c))a.header(b(false,'Appearance'))local ep=280
if a.frameOn then
ep=238
a.box(160,70,160,164);bs.draw(175,84,1.3,c.look,c.age2 or D.age(c))else
a.box(144,66,192,206);bs.draw(160,88,1.6,c.look,c.age2 or c.age)end
a.btn(8,84,128,60,b(false,'Random'),function()c.look=bs.random(c.sex);a.dirty=true end)a.btn(344,84,128,60,c.age2 and b(false,'Now')or b(false,'Grow old'),function()c.age2=not c.age2 and 70 or nil end)for u,k in ipairs(bs.PARTS)do
local G,e=8+(u-1)%2*236,ep+K((u-1)/2)*72
local function er(Q)d[u]=(d[u]-1+Q)%k[2]+1;c.look=table.concat(d,'.');a.dirty=true end
a.text(G,e,b(k[1][1],k[1][2]),228,16,true)a.btn(G,e+20,72,46,'‹',function()er(-1)end)a.bold(G+74,e+33,d[u]..' / '..k[2],80,18,true)a.btn(G+156,e+20,72,46,'›',function()er(1)end)
end
if not a.frameOn then a.btn(8,724,464,64,b(false,'Done'),function()c.age2=nil;if a.candidate then a.screen='creator'else a.dirty=true;a.screen='hero'end end)end
end
end,
[13]=function(q)
return function()local b7=q.SLOT
for u,B in pairs(q.on)do if(q.bag[B]or 0)<=0 then q.on[u]=nil end end
for B in pairs(q.off)do if(q.bag[B]or 0)<=0 then q.off[B]=nil end end
local bi
for B,ac in pairs(q.bag)do if ac>0 and b7[B]and not q.on[b7[B]]and not q.off[B]then bi=bi or{};bi[#bi+1]=B end end
if bi then table.sort(bi);for U,B in ipairs(bi)do if not q.on[b7[B]]then q.on[b7[B]]=B end end end
end
end,
[14]=function(m,D,q,b,a)
return function(B)local R,c=q.SLOT[B],a.person
if not R or(q.bag[B]or 0)<=0 then return false end
local bJ,fY=q.on[R],q.off[B]return m.tx(function()if bJ==B then q.on[R]=nil;for u in pairs(q.bag)do if q.SLOT[u]==R then q.off[u]=1 end end
else q.on[R]=B;q.off[B]=nil;if bJ then q.off[bJ]=1 end end
if D.curWeight(c)>D.maxWeight(c)or D.curVolume(c)>D.maxVolume(c)then
q.on[R],q.off[B]=bJ,fY;if bJ then q.off[bJ]=nil end
a.err=b(false,'There is no room in the bag for it.');return false
end
return true
end)end
end,
[15]=function(q)
return function(f,ge)local v=q.initTownState(f)local dP,bz,bA=(ge or''):match('^(%d+)|([^|]*)|(.*)$')if not dP then return v end
v.cash=tonumber(dP)or 100;v.stock={};v.locker={}
for du in bz:gmatch('[^,]+')do local u,r=du:match('^(%d+):(%d+)$');if u then v.stock[tonumber(u)]=tonumber(r)end end
for du in bA:gmatch('[^,]+')do local u,r=du:match('^(%d+):(%d+)$');if u then v.locker[tonumber(u)]=tonumber(r)end end
return v
end
end,
[16]=function(m,D,aQ,q,ao,b,aK,a,h,l)
return function(f,Y,dt)local c=a.person;local k=aQ[Y]local g=h.Cities()[f]if not c or not k or not g or g.ghost or a.year<k[7]then return false,b(false,'Unavailable')end
local v=aK.swapActiveTown(f)if(v.stock[Y]or 0)<=0 then return false,b(false,'Out of stock')end
local ap=q.localPrice(g,k)if c.cash<ap then return false,b(false,'Not enough money')end
if k[9]and k[9]<=(c.bagType or 0)then return false,b(false,'Your bag is already as good.')end
if Y==7 and c.tent and not dt then return false,b(false,'You already have a tent.')end
if not dt and not k[9]and not q.canWear(Y)then
if D.curWeight(c)+k[4]>D.maxWeight(c)then return false,b(false,'Too heavy (send to storage)')end
if D.curVolume(c)+k[5]>D.maxVolume(c)then return false,b(false,'Not enough bag volume')end
end
return m.tx(function()c.cash=c.cash-ap
v.stock[Y]=v.stock[Y]-1
v.cash=v.cash+ap
v.dirty=true
if dt then
v.locker[Y]=(v.locker[Y]or 0)+1
elseif k[9]then
c.bagType=l(c.bagType or 0,k[9])elseif Y==1 then c.rations=(c.rations or 0)+1
elseif Y==2 then c.meds=(c.meds or 0)+1
elseif Y==7 then c.tent=true
else q.bag[Y]=(q.bag[Y]or 0)+1 end
ao.record(f,'item_'..Y,'$'..ap,b(false,'shop'),true)return true
end)end
end,
[17]=function(m,aQ,q,b,aK,a,h,K,l)
return function(f,Y)local c=a.person;local k=aQ[Y];local g=h.Cities()[f]
if not c or not k or not g or g.ghost or not q.hasItem(Y)then return false end
local v=aK.swapActiveTown(f)local aH=l(1,K(q.localPrice(g,k)*0.55))if(v.cash or 0)<aH then return false,b(false,'Shop out of cash')end
return m.tx(function()
if Y==1 then c.rations=c.rations-1
elseif Y==2 then c.meds=c.meds-1
elseif Y==7 then c.tent=false
else
q.bag[Y]=q.bag[Y]-1
if q.bag[Y]<=0 then q.bag[Y]=nil end
end
c.cash=c.cash+aH
v.cash=v.cash-aH
v.stock[Y]=(v.stock[Y]or 0)+1
v.dirty=true
return true
end)end
end,
[18]=function(m,q,ao,b,a,h,l,s)
return function(f,af)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
local ct=c.rentDebt or 0
if ct>0 and c.cash>=ct then m.tx(function()c.cash=c.cash-ct;c.rentDebt=0;a.lastMsg=b(false,'The old housing debt is paid: ')..a.dollars(ct);a.err=a.lastMsg;return true end)end
if(c.rentDebt or 0)>0 then return false,b(false,'Pay your housing debt first: ')..a.dollars(c.rentDebt)end
local b9=q.weeklyRoomRent(g)if not b9 then return false end
local cF=af=='dorm'and l(3,s(b9*0.65))or af=='apt'and s(b9*1.65)or b9
local cb=af=='dorm'and 0 or cF
if c.cash<cb then return false,b(false,'1-week deposit needed: ')..a.dollars(cb)end
return m.tx(function()if q.lease then q.terminateLease()end
c.cash=c.cash-cb
q.lease={cid=f,kind=af or'room',weekly=cF,monthly=cF*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=cb,nightsLived=0}c.housing='rent';c.homeCid=f
ao.record(f,'rent','$'..cF..b(false,'/wk'),b(false,'lease'),true)return true
end)end
end,
[19]=function(q,a,l,F,s)
return function()local av=q.lease;local c=a.person
if not av or not c then return 0 end
local aM=s(av.unpaidExact-1e-9)if aM<=0 then return 0 end
av.unpaidExact=l(0.0,av.unpaidExact-aM)local ed=F(c.cash,aM)c.cash=c.cash-ed
local bB=aM-ed
if bB>0 then
local dT=F(av.deposit or 0,bB)av.deposit=(av.deposit or 0)-dT
bB=bB-dT
if bB>0 then c.rentDebt=(c.rentDebt or 0)+bB end
end
return aM
end
end,
[20]=function(m,Z,q,b,a,h,l,s)
return function(f)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or q.ownedHome[f]then return false end
local ap=q.homePrice(g)if not ap then return false,b(false,'No houses for sale here.')end
if c.cash<ap then return false,b(false,'The house costs ')..a.dollars(ap)end
return m.tx(function()if q.lease and q.lease.cid==f then q.terminateLease()end
c.cash=c.cash-ap
local b0=Z.monthlyRoomRent(g)or 40
q.ownedHome[f]={cond=8,upkeep=l(4,s(b0*0.18)),tenant=false,rentRate=b0}q.syncHousing()
a.log(b(false,'Home'),b(false,'Bought a house in '..h.title(g)..' for '..a.dollars(ap)..'.'))return true
end)end
end,
[21]=function(m,D,aQ,q,b,a)
return function(v,B)local c,k=a.person,aQ[B]if(B==7 and c.tent)then a.err=b(false,'You already have a tent.');return end
if not q.canWear(B)and(D.curWeight(c)+k[4]>D.maxWeight(c)or D.curVolume(c)+k[5]>D.maxVolume(c))then
a.err=b(false,'Does not fit in your bag.');return
end
m.tx(function()v.locker[B]=(v.locker[B]or 1)-1;v.dirty=true
if v.locker[B]<=0 then v.locker[B]=nil end
if B==1 then c.rations=(c.rations or 0)+1
elseif B==2 then c.meds=(c.meds or 0)+1
elseif B==7 then c.tent=true
else q.bag[B]=(q.bag[B]or 0)+1 end
end)end
end,
[22]=function(D,aQ,q,b,aK,a,h,K,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local v=aK.swapActiveTown(f)a.header(b(false,'Shops'),b(false,'Bag ')..D.curWeight(c)..'/'..D.maxWeight(c)..b(false,' kg, ')..D.curVolume(c)..'/'..D.maxVolume(c)..b(false,' L  ·  shop cash $')..(v.cash or 0))
local bL={}for U,k in ipairs(aQ)do
if a.year>=k[7]and((v.stock[k[1]]or 0)>0 or q.hasItem(k[1]))then bL[#bL+1]=k end
end
if#bL==0 then a.wrap(b(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local p,A=a.pager(630,#bL,6)for u=p,A do
local k=bL[u]local e=72+(u-p)*92
local ei=q.localPrice(g,k)local cw=v.stock[k[1]]or 0
local dW=q.hasItem(k[1])a.card(8,e,464,86)a.bold(16,e+5,b(k[2],k[3]),300,19)a.text(318,e+7,k[4]..b(false,' kg · ')..k[5]..b(false,' L'),146,16,true)
a.text(16,e+27,q.note(k[1]),440,16)a.text(16,e+56,cw..b(false,' left')..(dW and b(false,'  · owned')or''),124,16)if dW and not k[9]then
a.btn(144,e+44,114,40,b(false,'Sell $')..l(1,K(ei*0.55)),function()local x,V=q.sell(f,k[1]);a.err=not x and(V or b(false,'Not bought here.'))or nil
end)end
if cw>0 then
a.btn(260,e+44,98,40,b(false,'Store it'),function()local x,V=q.buy(f,k[1],true);a.err=x and b(false,'Bought and put in storage (Housing).')or V
end)a.btn(360,e+44,110,40,b(false,'Buy $')..ei,function()
local x,V=q.buy(f,k[1],false);a.err=not x and V or nil
end)end
end
a.bottom(a.go('place'))end
end,
[23]=function(m,aQ,q,b,aK,a,h,l,F,s,gq)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
q.syncHousing()
local aI=q.weeklyRoomRent(g)or 8
local v=aK.swapActiveTown(f)local U,dp,gj=a.Week.shelterInfo(c)a.header(b(false,'Housing'),b(false,'Now: ')..dp..'  ·  +'..gj..b(false,' a night'))local b_=q.props(f)
a.tabs({b(false,'Where I live'),b(false,'My property')..(#b_>0 and' · '..#b_ or''),b(false,'Storage')})local av=q.lease
local ag=q.ownedHome[f]local e=208
if a.filter==1 then
if(c.rentDebt or 0)>0 then
a.btn(8,e,464,54,b(false,'Pay housing debt: $')..c.rentDebt,function()
if c.cash<=0 then a.err=b(false,'No money.');return end
m.tx(function()local G=F(c.cash,c.rentDebt);c.cash=c.cash-G;c.rentDebt=c.rentDebt-G end)end)e=e+62
end
if av and av.cid==f then
local aX=av.weekly or aI
a.card(8,e,464,62)a.bold(16,e+6,(av.kind=='dorm'and b(false,'Dorm bed')or av.kind=='apt'and b(false,'Rented flat')or b(false,'Room'))..' · $'..aX..b(false,'/wk'),444,19)
a.text(16,e+34,b(false,'Due so far $')..math.ceil(av.unpaidExact-1e-6)..b(false,'  ·  deposit $')..(av.deposit or 0),444,17)e=e+70
a.btn(8,e,464,54,b(false,'Move out (settled by days)'),function()a.confirm(b(false,'Move out?'),b(false,'The lease ends and the deposit covers what is due.')..((ag or f==c.home and not c.noKin)and''or b(false,' You will have no bed here.')),function()m.tx(q.terminateLease)end,b(false,'Move out'))
end)e=e+66
if ag then a.wrap(b(false,'Meanwhile your own property can be let: see My property.'),e,444,23)end
else
if ag and not ag.tenant then
a.card(8,e,464,62,function()a.estate=ag;a.screen='estate'end)
a.bold(16,e+6,b(false,'At home: ')..a.Market.homeName(ag),420,19)a.text(16,e+34,b(false,'condition ')..ag.cond..b(false,'/10 · tap to manage'),420,17)a.bold(446,e+18,'›',22,26)e=e+70
elseif c.housing=='relatives'then e=a.wrap(b(false,'You live with relatives, free. You may also rent.'),e,444,23)+8
elseif ag then e=a.wrap(b(false,'Your own place is let. Rent something simpler or move back in from My property.'),e,444,23)+8 end
local aU={{'dorm',b(false,'Dorm bed'),l(3,s(aI*0.65)),0,'+60'},
{'room',b(false,'Room'),aI,aI,'+75'},{'apt',b(false,'Apartment'),s(aI*1.65),s(aI*1.65),b(false,'+75, calmer')},}for U,_ in ipairs(aU)do
a.card(8,e,464,62)a.bold(16,e+6,_[2]..' · $'.._[3]..b(false,'/wk'),320,19)
a.text(16,e+34,b(false,'energy ').._[5]..(_[4]>0 and b(false,' · deposit $').._[4]or b(false,' · no deposit')),320,16)a.btn(350,e+6,116,50,b(false,'Rent'),function()local x,w=q.startLease(f,_[1]);a.err=not x and w or nil
end)e=e+68
end
end
if q.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b(false,'Buy: flats and houses'),a.go('homes'))end
elseif a.filter==2 then
if#b_==0 then a.wrap(b(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local p,A=a.pager(640,#b_,5)for u=p,A do
local O=b_[u]local X=208+(u-p)*84
a.card(8,X,464,78,function()a.estate=O;a.screen='estate'end)a.bold(18,X+8,a.Market.homeName(O),300,20)a.bold(322,X+8,b(false,'cond. ')..O.cond..'/10',120,18,true)
a.text(18,X+42,O.tenant and O.cond>=3 and(((O.mode=='beds'or O.mode=='rooms')and b(false,'let by the room · +$')or b(false,'let to a family · +$'))..q.rentIncome(O,g)..b(false,'/wk'))or O==ag and c.housing=='own'and(b(false,'you live here')..(a.Home.roomIncome(O,g)>0 and b(false,' · lodgers +$')..a.Home.roomIncome(O,g)or''))or a.Home.roomIncome(O,g)>0 and b(false,'rooms let · +$')..a.Home.roomIncome(O,g)or b(false,'empty, costs only'),420,18)
a.bold(446,X+26,'›',22,26)end
if q.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b(false,'Buy more'),a.go('homes'))end
else
a.bold(16,e,b(false,'Stored in this town'),448,18)e=e+30
local by={}for B,cw in pairs(v.locker or{})do if cw>0 then by[#by+1]=B end end
table.sort(by)if#by==0 then a.wrap(b(false,'Empty. Send things here from the shop.'),e,448,24)end
local p,A=a.pager(716,#by,8)for u=p,A do
local B=by[u];local k=aQ[B]a.btn(8,e+(u-p)*58,464,52,b(false,'Take: ')..b(k[2],k[3])..' x'..v.locker[B],function()gq(v,B)end)
end
end
a.bottom(a.go('place'))end
end,
[24]=function(b,a,aC)
return function()local c=a.person
a.header(b(false,'Week plan'))local N=a.Jobs and a.Jobs.current
local eu=(N and N.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local aI=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bw=a.Events and a.Events.foodExtra()or 0
local ev=(aC.foodPlan+bw)*7
local bP=0
for U,ay in ipairs(a.EduLaw and a.EduLaw.loans or{})do if ay.principal>0 then bP=bP+ay.weeklyPay end end
local d8=eu-aI-ev-bP
a.bold(16,76,b(false,'A week: ')..(d8>=0 and'+'or'')..a.dollars(d8),448,24)a.text(16,110,b(false,'wages ')..a.dollars(eu)..b(false,' · rent ')..a.dollars(aI)..b(false,' · food ')..a.dollars(ev)..(bP>0 and(b(false,' · loan ')..a.dollars(bP))or''),448,17)
local function ek(e,gu,aU,cQ,gi)a.bold(16,e,gu,448,18)for M,_ in ipairs(aU)do
local G=8+(M-1)*157
a.btn(G,e+26,150,60,_[2],function()gi(_[1])end)if _[1]==cQ then a.box(G+3,e+29,144,54);a.ink(G+6,e+78,138,5)end
end
end
ek(146,b(false,'Work pace'),{{'mentor',b(false,'Learn')},{'normal',b(false,'Normal')},{'hard',b(false,'Overtime')}},aC.tempo,function(r)aC.tempo=r;a.dirty=true end)
a.text(16,236,aC.tempo=='mentor'and b(false,'skill grows faster, pay -10%')or aC.tempo=='hard'and b(false,'pay +15%, much more tiring')or b(false,'usual pay and fatigue'),448,17)
ek(268,b(false,'Food (per day)'),{{2,b(false,'Frugal $')..(2+bw)},{4,b(false,'Normal $')..(4+bw)},{7,b(false,'Hearty $')..(7+bw)}},aC.foodPlan,function(r)aC.foodPlan=r;a.dirty=true end)local dH,dp,a3,L=aC.balance(c)
a.line(14,368,466,368)a.bold(16,378,b(false,'Will your strength last')..': '..(dH>=0 and b(false,'yes')or b(false,'no')),448,20)local V=b(false,'Bed: ')..dp..b(false,', sleep gives +')..a3..(L>0 and(b(false,', a shift takes ')..L)or'')..'. '
if dH<0 then V=V..(a3<=24 and b(false,'Find a roof first.')or b(false,'Slow down.'))end
a.wrap(V,408,444,25,3)local c7=aC.remainingDays
if c7>0 then
a.btn(8,490,464,58,b(false,'Live the paused days: ')..c7,function()aC.advanceTurn(c7)end)
end
a.btn(8,556,228,64,b(false,'One week'),function()aC.advanceTurn(7)end)a.btn(244,556,228,64,b(false,'One month'),function()a.confirm(b(false,'Live 30 days in a row?'),b(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()aC.advanceTurn(30)end,b(false,'Live a month'))
end)a.bottom(a.go('deals'))end
end,
[25]=function(Z,J,a,h,K,l,F)
return function(bj,f9)local aG={}local bT,bU=h.xy(a.hero)for f,i in ipairs(h.Cities())do
if f~=bj and not i.ghost then
local an=Z.econState and Z.econState(i)or{id='stable',tag=''}if an.id~='decline'then
local aE=J.listVacancies(f,f9,false)if#aE==0 then aE=J.listVacancies(f,nil,false)end
if#aE>0 then
local cf={}for U,r in ipairs(aE)do
if not a.person or(a.person.edu or 1)>=(r.reqEdu or 1)then cf[#cf+1]=r end
end
local di=#cf>0 and cf or aE
table.sort(di,function(p,A)return p.weeklyPay>A.weeklyPay end)local ax=di[((f-1)%F(3,#di))+1]local bh,am=h.xy(i.cells[1])local dR=l(5,(math.abs(bT-bh)+math.abs(bU-am))*5)local L=h.routeCost(i.cells[1])or(dR*3)local ci=(i.services and i.services[2]and i.services[2].open>0)and true or false
local gt=an.id=='boom'and 220 or an.id=='stable'and 120 or 40
aG[#aG+1]={cid=f,city=i,hex=i.cells[1],distKm=dR,econId=an.id,econTag=an.tag,count=#aE,sample=ax,hasUni=ci,score=gt+ax.weeklyPay-K(L*0.8),}end
end
end
end
table.sort(aG,function(p,A)return p.score>A.score end)return aG
end
end,
[26]=function(J,a)
return function()local N=J.current;local c=a.person
if not N or not c or(N.weeksWorked or 0)<2 then return nil end
local eF=J.listVacancies(N.cid,nil,true)local ax=nil
for U,r in ipairs(eF)do
if r.craftId==N.craftId and(J.role(r.roleId)[2]=='mil')==(J.role(N.roleId)[2]=='mil')and(r.tier or 1)>(N.tier or 1)and r.weeklyPay>N.weeklyPay then
local x=J.evaluate(c,r)if x and(not ax or r.weeklyPay>ax.weeklyPay)then ax=r end
end
end
return ax
end
end,
[27]=function(m,J,ao,b,a)
return function(ad)local c=a.person
local x,U,V=J.evaluate(c,ad)if not x then return false,V end
return m.tx(function()local gl=J.current and J.current.lastShiftDay
if J.current then J.quit(J.current.cid==ad.cid and J.current.employer==ad.employer)end
J.current={lastShiftDay=gl,cid=ad.cid,roleId=ad.roleId,craftId=ad.craftId or 3,
posTitle=ad.title,tier=ad.tier or 1,employer=ad.employer,basePay=ad.basePay or ad.weeklyPay,weeklyPay=ad.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=ad.load,leaveUntil=0,idle=0,raises=0,}c.job=ad.roleId
c.jobTitle=ad.title..' · '..ad.employer
ao.record(ad.cid,'jobs',ad.title..' $'..ad.weeklyPay..b(false,'/wk'),ad.employer,true)a.lastMsg=b(false,'Hired as: ')..ad.title..' ($'..ad.weeklyPay..b(false,'/wk)')if a.log then a.log(b(false,'Job'),b(false,'Hired as '..ad.title))end
return true
end),V
end
end,
[28]=function(m,J,b,a,F,s)
return function()local N=J.current;local c=a.person
if not N or not J.leaveCallback then a.screen='map';return end
local e7=s(N.weeklyPay*F(5,N.shiftsDone or 0)/5)a.header(b(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(N.posTitle or b(false,'Employee'))..' ('..N.employer..')',444,19)a.wrap(b(false,
'You are employed in this town ($'..N.weeklyPay..'/wk). Choose how to handle your job before leaving for '..J.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,b(false,'Resign, collect earned pay (+$'..e7..') & depart'),function()
local cP=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()J.quit()end)cP()end)local dL=(N.weeksWorked or 0)>=1 or(N.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,dL and b(false,'Take 7-day unpaid leave & depart')
or b(false,'Leave opens after one full week'),function()if not dL then a.err=b(false,'Work at least 1 week first');return end
local cP=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()N.leaveUntil=(a.elapsed or 0)+7 end)cP()end)a.btn(8,384,464,64,b(false,'Stay in town (cancel trip)'),function()J.leaveCallback=nil;a.screen='place'end)end
end,
[29]=function(m,Z,D,J,b,a,h,K,F)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local an=Z.econState and Z.econState(g)or{id='stable',tag=b(false,'Stable')}a.header(b(false,'Jobs'),h.title(g)..' · '..an.tag)a.tabs({b(false,'Trades'),b(false,'Offices'),b(false,'Town Hall'),b(false,'Region')})
local cO=a.filter or 1
if cO==4 then
a.bold(16,208,b(false,'From the papers: who is hiring now'),448,18)local aG=J.findRegionalLeads(f,nil)if#aG==0 then
a.wrap(b(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local p,A=a.pager(716,F(#aG,15),5)for M=p,A do
local at=aG[M];local e=236+(M-p)*95
local gv=at.hasUni and b(false,' · Uni')or''a.card(8,e,464,88)a.bold(16,e+7,h.title(at.city)..' ['..at.econTag..'] · ~'..at.distKm..b(false,' km')..gv,322,17)
a.text(16,e+34,at.sample.title..' · $'..at.sample.weeklyPay..b(false,'/wk'),322,16)a.text(16,e+58,at.sample.employer..b(false,' · openings: ')..at.count,322,16)a.btn(338,e+18,124,52,b(false,'Travel >'),function()a.sel=at.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if J.current then
local N=J.current
local e_=D.craftLevel(c,N.craftId or 3)local eZ=D.craftWageBonusPct(c,N.craftId or 3)local bZ=J.findPromotion()a.card(8,204,464,88)a.bold(16,208,(N.posTitle or c.jobTitle or b(false,'Job'))..' · '..J.tierLabel(N.tier or 1),320,16)
a.text(16,232,N.employer..' · $'..N.weeklyPay..' (+'..eZ..'%)',320,16)local cy,c0=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(N)and a.Hands.take
if cy then a.btn(8,296,c0 and 228 or 464,46,a.Runs.cur and b(false,'Your run')or cy=='call'and b(false,'Calls')or b(false,'Runs'),a.go('run'))end
if c0 then a.btn(cy and 244 or 8,296,cy and 228 or 464,46,a.Hands.ready()and b(false,'A hard task')or b(false,'A hard task: later'),c0)end
a.text(16,256,D.craftName(N.craftId)..': '..e_..'/100 · '..b(false,'Shifts ')..N.shiftsDone..'/5',320,15)
if bZ then
a.btn(334,206,130,40,b(false,'Promotion'),function()a.confirm(b(false,'Take the promotion?'),bZ.title..' · $'..bZ.weeklyPay..b(false,'/wk. You earn $')..N.weeklyPay..'.',function()local x,w=J.apply(bZ);a.err=not x and w or nil
end,b(false,'Accept'))end)end
a.btn(334,bZ and 248 or 226,130,40,b(false,'Resign'),function()a.confirm(b(false,'Resign?'),N.employer..'. '..b(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
m.tx(function()J.quit()end)end,b(false,'Resign'))end)end
local aE=J.listVacancies(f,cO)local dq=J.current and 350 or 204
local f5=K((712-dq)/80)local dS,fA=a.pager(716,#aE,f5)local f0=a.pageMax
local e8={'Грамота','Школа','Колледж','ВУЗ'}
local e9={'Basic','School','College','Univ.'}for u=dS,fA do
local r=aE[u]if r then
local e=dq+(u-dS)*80
a.card(8,e,464,74)local eK=(r.bonusPct or 0)>0 and(' (+'..r.bonusPct..'%)')or''local fb=(a.ru and e8 or e9)[r.reqEdu or 1]
a.bold(16,e+6,r.title..' · $'..r.weeklyPay..b(false,'/wk')..eK,322,17)local fE=r.load==3 and b(false,'heavy')or r.load==2 and b(false,'on your feet')or b(false,'desk')a.text(16,e+29,r.employer..' · '..fE,322,16)a.text(16,e+50,b(false,'needs: ')..fb..' · '..D.craftName(r.craftId),322,16)
a.btn(340,e+12,122,50,b(false,'Apply'),function()local x,V=J.apply(r)a.err=not x and V or nil
end)end
end
if f0>1 then
elseif#aE<=1 then
local aA=dq+(#aE*80)+8
if#aE==0 then
a.wrap(b(false,
'No local openings in this category ('..an.tag..'). Regional newspaper job ads nearby:'),aA,444,20)aA=aA+70
else
a.bold(16,aA,b(false,'Newspaper ads — booming neighbor towns:'),448,16)aA=aA+26
end
local aG=J.findRegionalLeads(f,cO)for M=1,F(2,#aG)do
local at=aG[M]if aA+76<=712 then
a.card(8,aA,464,72)a.bold(16,aA+6,h.title(at.city)..' ['..at.econTag..'] · ~'..at.distKm..b(false,' km'),320,16)a.text(16,aA+34,at.sample.title..' · $'..at.sample.weeklyPay..b(false,'/wk'),320,15)
a.btn(336,aA+11,126,50,b(false,'Go >'),function()a.sel=at.hex;a.screen='trip'end)aA=aA+78
end
end
end
a.bottom(a.go('place'))end
end,
[30]=function(ao,aK,H,a,h)
return function(c1,gk,ah,fQ)local fm,gp=a.hero,a.elapsed*24+(a.hour or 8)local x,ai=a.Week.travel(c1,gk)if not x then return false end
a.hero,a.sel,a.center=ah,ah,ah
if a.Items then a.Items.onHexEnter(ah)end
H.syncHere()h.updateRoutes()local f=h.S(ah)if f then ao.onArrive(f);if aK then aK.swapActiveTown(f)end;a.screen='place'else a.screen='map'end
if ai and ai.stopReason then a.err=ai.stopReason end
if a.Trip then a.Trip.met(c1)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(c1)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(fQ,fm,ah,gp)end
return true
end
end,
[31]=function(m,b,H,a,h,l)
return function(af,bI)local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false,b(false,'Unavailable')end
if af=='car'then
if not bI and a.year<1930 then return false,b(false,'Auto dealerships open in 1930')end
if bI and a.year<1922 then return false,b(false,'No used cars in this era yet')end
if not bI and g.class<2 then return false,b(false,'Need a larger town')end
end
local ap=af=='cart'and 38 or af=='boat'and 46 or(bI and 145 or 320)if c.cash<ap then return false,b(false,'Need ')..a.dollars(ap)end
return m.tx(function()c.cash=c.cash-ap
local cD=1
for U,r in ipairs(H.vehicles)do cD=l(cD,r.id+1)end
H.vehicles[#H.vehicles+1]={id=cD,kind=af,hex=a.hero,cond=bI and 5 or 9,fuel=af=='car'and(bI and 8 or 20)or 0,}H.activeVid=cD
H.syncHere()return true
end)end
end,
[32]=function(m,b,H,a,F)
return function(r)local c=a.person
if not r or not c then return false end
local bF=H.tank and H.tank(r)or 20
if r.kind=='car'and(r.fuel or 0)<bF then
if c.cash<5 then return false,b(false,'Need $5 for fuel')end
return m.tx(function()c.cash=c.cash-5;r.fuel=bF;H.syncHere();return true end)end
if r.cond<9 then
local dY=a.Items and a.Items.hasItem(9)local L=dY and 0 or H.fixCost and H.fixCost(r)or 14
if c.cash<L then return false,b(false,'Need parts or $')..L end
return m.tx(function()if dY then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-L end
r.cond=F(10,r.cond+4)H.syncHere()return true
end)end
return false
end
end,
[33]=function(b,a,h,l,aO,s)
return function(bj,aW)
local aR,bf=h.Cities()[bj],h.Cities()[aW]if not aR or not bf or aR.ghost or bf.ghost or bj==aW then return{}end
local dy,dA=h.xy(aR.cells[1]);local dz,dB=h.xy(bf.cells[1])local aL=l(1,math.abs(dy-dz)+math.abs(dA-dB))local ab={}if aR.roadNet and aR.roadNet==bf.roadNet and aL<=45 then
local b2=aO(bj*13+aW,(a.elapsed or 0)+101,6)-1
local bS=l(2,s(aL*(a.year>=1955 and 0.45 or 0.75)))local dh=bS>10
local bR=l(3,s(aL*0.45))+(dh and 4 or 0)ab[#ab+1]={mode='bus',tag=dh and b(false,'With overnight')or b(false,'Cheaper'),
title=b(false,'Coach line'),fare=bR,hours=bS,overnight=dh,seats=b2,toCid=aW}end
if aR.railNet and aR.railNet==bf.railNet then
local fl=not aR.station or not bf.station
if fl then
ab[#ab+1]={mode='freight',tag=b(false,'Freight spur'),
title=b(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=aW}else
local b2=aO(bj*19+aW,(a.elapsed or 0)+202,8)local bS=l(1,s(aL*(a.year>=1955 and 0.28 or 0.40)))local bR=l(5,s(aL*0.70))
ab[#ab+1]={mode='rail',tag=b(false,'Fastest overland'),title=b(false,'Passenger train'),fare=bR,hours=bS,overnight=bS>12,seats=b2,toCid=aW}end
end
if a.year>=1938 and aR.class>=3 and bf.class>=3 and aL>=10 then
local b2=aO(bj*29+aW,(a.elapsed or 0)+303,5)-1
local bR=l(18,s(aL*1.65))ab[#ab+1]={mode='air',tag=b(false,'Fastest'),title=b(false,'Regional flight'),fare=bR,hours=l(1,s(aL*0.12)),overnight=false,seats=b2,toCid=aW
}end
return ab
end
end,
[34]=function(m,b,a,h,l,F,dm,aO)
return function(T)local c=a.person
if not T or T.seats<=0 then return false,b(false,'Sold out for today')end
if c.cash<T.fare then return false,b(false,'Not enough cash for ticket')end
return m.tx(function()
c.cash=c.cash-T.fare
local eS=aO(T.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if T.mode=='air'and eS<=10 then
c.cash=c.cash+T.fare
a.Week.travel(1)return false,b(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local e4=h.Cities()[T.toCid]c.energy=l(0,c.energy-F(16,l(2,T.hours)))dm(T.hours,'ride',e4.cells[1],T.mode)return true
end)end
end,
[35]=function(D,b,H,a,h,C,l,gh,aO)
return function()
local ej=gh(a.hero)if ej<=0 and not h.city(a.hero)then
return false,b(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,b(false,'Nobody drives at night. Find a place to sleep.')end
local d2=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if H.hitchKey==d2 then
return H.hitchRes.ok,H.hitchRes.msg,H.hitchRes.destHex
end
local c=a.person
local ff=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local gg=ej*10
local eU=((c.stats and c.stats[5]or 5)-5)*4
local eM=D.curVolume(c)>35 and-18 or 0
local bO=C(ff+gg+eU+eM,5,85)local E=aO(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local x=E<=bO
local ah=nil
if x then
local bk,aU=h.city(a.hero),{}for f,i in ipairs(h.Cities())do
if not i.ghost and f~=h.S(a.hero)and(not bk or bk.roadNet==i.roadNet)then
local br=h.routeSteps(i.cells[1])if br and br>=2 and br<=10 then aU[#aU+1]=i.cells[1]end
end
end
for U,O in ipairs(aU)do if O==a.sel then ah=O end end
ah=ah or aU[aO(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),l(1,#aU))]if not ah then x=false end
end
local V=x and(b(false,'Driver offered a lift to ')..h.shortPlace(ah))
or b(false,'No one stopped this hour (wait 1h to try again).')H.hitchKey=d2
H.hitchRes={ok=x,msg=V,destHex=ah}return x,V,ah
end
end,
[36]=function(m,D,b,H,a,h,dU,l,F,dm)
return function()local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)H.syncHere()a.header(b(false,'Travel'),h.shortPlace(a.hero))
a.tabs({b(false,'Tickets'),b(false,'Vehicles'),b(false,'Hitchhike')})if a.filter==1 then
local cc=h.S(a.sel)if not f then
a.wrap(b(false,'Ticket offices are only in settlements.'),216,444,26)elseif not cc or cc==f then
a.bold(16,210,b(false,'Where you can go from here:'),448,19)local bo={}for B,i in ipairs(h.Cities())do
if B~=f and not i.ghost then
local ax
for U,T in ipairs(H.listTickets(f,B))do if T.seats>=0 and(not ax or T.fare<ax.fare)then ax=T end end
if ax then bo[#bo+1]={i,ax}end
end
end
table.sort(bo,function(G,e)return G[2].fare<e[2].fare end)if#bo==0 then a.wrap(b(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local p,A=a.pager(716,#bo,7)for u=p,A do
local i,T=bo[u][1],bo[u][2]local e=242+(u-p)*67
a.card(8,e,464,62,function()a.sel=i.cells[1];a.page=1 end)a.bold(16,e+7,h.title(i),330,20)a.text(16,e+35,T.title..' · ~'..T.hours..b(false,' h')..' · '..h.title(h.Countries()[i.country]),340,16)
a.bold(366,e+18,b(false,'from $')..T.fare,96,20,true)end
else
a.bold(16,212,b(false,'To ')..h.title(h.Cities()[cc]),290,21)a.btn(320,206,152,42,b(false,'Other towns'),function()a.sel=a.hero end)local cm=H.listTickets(f,cc)
if#cm==0 then
a.wrap(b(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for M,T in ipairs(cm)do
local e=258+(M-1)*96
a.card(8,e,464,88)a.bold(16,e+8,T.title,316,20)if T.seats<0 then
a.text(16,e+42,b(false,'No passenger service'),316,18)else
a.text(16,e+36,'$'..T.fare..' · '..b(false,'takes ')..T.hours..b(false,' h')..(T.overnight and b(false,', overnight')or''),316,18)
a.text(16,e+60,T.seats>0 and(b(false,'seats left: ')..T.seats)or b(false,'sold out today'),316,17)if T.seats>0 then
a.btn(334,e+16,128,56,b(false,'Buy'),function()dU(h.Cities()[T.toCid].cells[1],function()local x,V=H.buyTicket(T)
if not x then a.err=V end
end)end)end
end
end
end
elseif a.filter==2 then
local bk=H.vehiclesAt(a.hero)local e=208
local p,A=a.pager(716,#bk,2)for M=p,A do
local r=bk[M]local bF=H.tank(r)a.card(8,e,464,162)a.bold(16,e+7,H.name(r)..(r.id==H.activeVid and b(false,' · in use')or''),448,20)
a.text(16,e+33,b(false,'condition ')..r.cond..'/10'..(r.kind=='car'and(b(false,' · fuel ')..r.fuel..'/'..bF)or'')..b(false,' · cargo +')..H.spec(r)[11]..b(false,' kg'),448,17)local G,X=14,e+56
local function aV(c5,fh)a.btn(G,X,148,46,c5,fh);G=G+152;if G>400 then G,X=14,X+52 end end
if r.kind=='car'and r.fuel<bF then aV(b(false,'Fuel $5'),function()H.activeVid=r.id;local x,w=H.refuelOrRepair(r);a.err=not x and w or nil end)end
if r.cond<9 then
if f then aV(b(false,'Garage $')..H.fixCost(r),function()a.Fix.service(r)end)end
if r.kind=='boat'or not f then if a.Items.hasItem(9)and(r.kind~='car'or r.fuel>=bF)then aV(b(false,'From parts'),function()local x,w=H.refuelOrRepair(r);a.err=not x and w or nil end)end end
if r.kind~='boat'then aV(b(false,'Yourself · 2 h'),function()a.Fix.garage(r)end)end
end
if r.id~=H.activeVid then aV(b(false,'Use it'),function()m.tx(function()H.activeVid=r.id;H.syncHere();h.updateRoutes()end)end)end
if f then
aV(b(false,'Sell $')..H.value(r),function()a.confirm(b(false,'Sell: ')..H.name(r)..'?',b(false,'You will get ')..a.dollars(H.value(r))..'.',function()a.Market.sellVehicle(r)end,b(false,'Sell'))
end)end
e=e+170
end
if#bk==0 then e=a.wrap(b(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if f and g and not g.ghost then
a.btn(8,574,464,62,b(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#H.vehicles>#bk then a.btn(8,644,464,62,b(false,'Where the rest is: my places'),a.go('spots'))end
else
local x,V,ah=H.checkHitchhike()local e=a.wrap(V,216,444,26)if x and ah then
a.btn(8,e+16,464,64,b(false,'Take the ride to ')..h.shortPlace(ah),function()
dU(ah,function()m.tx(function()D.gainCraft(c,8,0)dm(F(12,l(2,(h.routeSteps(ah)or 3))),'ride',ah,'lift')end)end)end)e=e+80
end
a.btn(8,e+16,464,64,b(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then c.energy=l(0,c.energy-3)end
end)end
a.bottom(a.go(f and'place'or'map'))end
end,
[37]=function(o,a,h,C,l,s)
return function(f)local g=h.Cities()[f]if not g then return 10,150,55 end
if not o.cityTax[f]then o.cityTax[f]=10 end
local ea=o.old[f]
if ea then
local u=o.base(f)/C(s((g.pop or 2000)/110)+(g.now or 0)*48,120,1260)o.old[f]=nil;o.treasury[f]=s(ea*u)local w=a.Mayor
if w and o.mayorCid==f and w.debt>0 and not w.debtWk then w.debt=s(w.debt*u);w.debtWk=l(1,s(w.debt/28))end
end
if not o.treasury[f]then o.treasury[f]=s(o.base(f)*3)end
if not o.approval[f]then o.approval[f]=C(g.support or 56,35,75)end
return o.cityTax[f],o.treasury[f],o.approval[f]
end
end,
[38]=function(o,a,h,l,s)
return function(f)
local g=h.Cities()[f]if not g or g.ghost then return 0,0,0 end
local bG=o.ensureCityGov(f)local cI=o.base(f)local eE=bG>14 and l(0.55,1.0-(bG-14)*0.06)or(bG<8 and 1.10 or 1.0)local bC=s(cI*(bG/10.0)*eE)
local k=g.d or{care=5,clean=5,safe=5}local bq=s(cI*0.74+(k.care+k.clean+k.safe)*(cI*0.012))if a.Mayor then bq=a.Mayor.spending(f)end
local ag=a.Town and a.Town.revenue(f)or 0
if ag>0 then bC=bC+ag else bq=bq-ag end
return bC,bq,(bC-bq)end
end,
[39]=function(D,ao,o,a,h,C,K,l,F,s)
return function(f)
local c=a.person;local g=h.Cities()[f]if not c or not g then return 0,50 end
local cg=o.getFame(f)local fa=((c.edu or 1)-1)*5
local eV=(c.stats and c.stats[5]or 5)*2
local fp=K(D.craftLevel(c,16)*0.28)local f1=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or o.campPts or 0)
local cZ=0
for U,i in ipairs(ao.contacts)do if i.cid==f and(i.trust or 0)>=50 then cZ=cZ+1 end end
local d_=C(s(cg*0.4+fa+eV+fp+F(5,cZ)*3+f1),5,96)local d0=C(g.support or 52,42,74)
return s(d_*100/l(1,d_+d0)),d0
end
end,
[40]=function(m,D,b,o,a,K,l)
return function(f)local c=a.person
if(a.elapsed or 0)==o.lastSpeechDay then
return false,b(false,'Already spoke today — try tomorrow!')
end
if c.energy<10 then return false,b(false,'Need 10 energy to speak')end
return m.tx(function()if not a.Week.spend(120)then return false,a.err end
o.lastSpeechDay=a.elapsed or 0
c.energy=l(0,c.energy-10)local a3=4+K((c.stats and c.stats[5]or 5)*0.6)
D.gainCraft(c,16,2)local df=o.addFame(f,a3)o.lastActionMsg=b(false,'Spoke at square! Fame: ')..df..'/100.'a.log(b(false,'Politics'),o.lastActionMsg)return true
end)end
end,
[41]=function(m,D,b,o,a,h)
return function(f)
local c=a.person;local g=h.Cities()[f]local L=18+(g and g.class or 1)*8
if c.cash<L then return false,b(false,'Campaign costs ')..a.dollars(L)end
if(a.elapsed or 0)-o.lastAdsDay<3 then return false,b(false,'Leaflets are still up — next batch in a couple of days.')end
return m.tx(function()o.lastAdsDay=a.elapsed or 0
c.cash=c.cash-L
local df=o.addFame(f,12)D.gainCraft(c,16,3)o.lastActionMsg=b(false,'Published campaign ads! Fame: ')..df..'/100.'
a.log(b(false,'Politics'),o.lastActionMsg)return true
end)end
end,
[42]=function(m,b,o,a,h,C,aO)
return function(f,cE)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
if(c.edu or 1)<2 then return false,b(false,'Need school certificate (2/4)')end
if not cE and o.getFame(f)<25 then return false,b(false,'Need 25/100 town fame')end
if o.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if not cE and(a.elapsed or 0)-o.lastRunDay<182 then
return false,b(false,'Next election in ')..(182-(a.elapsed or 0)+o.lastRunDay)..b(false,' days')end
if not cE and c.cash<25 then return false,b(false,'Registration fee $25')end
return m.tx(function()if not cE then c.cash=c.cash-25 end
o.lastRunDay=a.elapsed or 0
local cA=o.pollSupport(f)local go=aO(f*43,(a.elapsed or 0)+811,11)-6
local ch=C(cA+go,8,94)if ch>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.ensureCityGov(f)
o.mayorCid=f
o.termWeeksLeft=52
o.approval[f]=C(ch+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b(false,'Mayor of ')..h.title(g)o.lastActionMsg=b(false,'ELECTED MAYOR ('..ch..'%)!')
a.log(b(false,'Election'),o.lastActionMsg)return true
else
o.addFame(f,5)o.lastActionMsg=b(false,'Got '..ch..'% (need 51%).')a.log(b(false,'Election'),o.lastActionMsg)
return false,o.lastActionMsg
end
end)end
end,
[43]=function(m,b,o,a,C)
return function(f,ca)if o.mayorCid~=f then return false end
o.ensureCityGov(f)if o.lastDecree.tax==(a.elapsed or 0)then return false,b(false,'Taxes change at most once a day.')end
local eb=o.cityTax[f]local de=C(eb+ca,4,20)if de==eb then return false end
return m.tx(function()o.cityTax[f]=de
o.lastDecree.tax=a.elapsed or 0
local eG=ca>0 and(-ca*2)or(-ca)o.changeApproval(f,eG)
o.lastActionMsg=b(false,'Local tax set to '..de..'% (approval '..o.approval[f]..'%).')a.log(b(false,'Mayor'),o.lastActionMsg)return true
end)end
end,
[44]=function(m,Z,b,o,a,h,F)
return function(f,aw)local g=h.Cities()[f]if o.mayorCid~=f or not g then return false end
local U,b5=o.ensureCityGov(f)local L=o.big(f,aw=='care'and 220 or aw=='edu'and 250 or 190)if b5<L then
return false,b(false,'City treasury lacks funds (need '..a.dollars(L)..', have '..a.dollars(b5)..')!')end
if(a.elapsed or 0)-(o.lastDecree[aw]or-99)<14 then
return false,b(false,'Work is under way. Next order in two weeks.')end
return m.tx(function()o.treasury[f]=b5-L
o.lastDecree[aw]=a.elapsed or 0
local p=o.acts[f]or{};o.acts[f]=p
local cQ=p[aw]and p[aw][1]or 0
p[aw]={F(4,cQ+2),26}Z.refresh()local k,dk=g.d,aw=='care'and 5 or aw=='clean'and 4 or aw=='safe'and-2 or 6
o.changeApproval(f,dk)local gz=aw=='care'and b(false,'Hospitals: care ')..k.care..'/10'
or aw=='clean'and b(false,'Water and streets: ')..k.clean..'/10'or aw=='safe'and b(false,'Patrols: safety ')..k.safe..'/10'or b(false,'Schools and university funded')o.lastActionMsg=gz..' · -'..a.dollars(L)..b(false,' treasury · approval ')..(dk>0 and'+'or'')..dk..'%'
a.log(b(false,'Mayor'),o.lastActionMsg)return true
end)end
end,
[45]=function(m,Z,b,o,a,h,l)
return function()
local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost then a.screen=f and'place'or'map';return end
local c4=(o.mayorCid==f)local ck=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==f and a.Jobs.current.craftId==16)
if c4 and m.screens.mayor_office then a.screen='mayor_office';return end
local cg=o.getFame(f)local eh=o.pollSupport(f)a.header(c4 and b(false,'Mayor office')or b(false,'Town Hall'),h.title(g))local e=72
if c4 or ck then
local bG,b5,eH=o.ensureCityGov(f)local bC,bq,d9=o.cityBudgetNumbers(f)a.card(8,e,464,134)a.bold(16,e+8,b(false,'Treasury ')..a.dollars(b5)..b(false,' · weekly ')..(d9>=0 and'+'or'')..a.dollars(d9),444,20)
a.text(16,e+38,b(false,'taxes ')..a.dollars(bC)..b(false,' · spending ')..a.dollars(bq)..b(false,' · tax rate ')..bG..'%',444,17)a.bar(e+64,b(false,'Approval'),eH,100)a.text(16,e+104,b(false,'Care ')..g.d.care..b(false,' · Clean ')..g.d.clean..b(false,' · Safety ')..g.d.safe,444,17)
e=e+142
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
else
a.card(8,e,464,62)a.bold(16,e+8,b(false,'Mayor: ')..Z.mayor(g),444,20)a.text(16,e+36,b(false,'Only staff and the mayor see the budget.'),444,16)
e=e+70
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
end
a.bar(e+4,cg<0 and b(false,'A bad name')or b(false,'Your fame'),math.abs(cg),100)a.bar(e+40,b(false,'Votes for you'),eh,100)
e=e+84
a.btn(8,e,464,58,b(false,'Speak in the square · 2 h, 10 energy'),function()local x,w=o.giveSpeech(f);a.err=not x and w or nil
end)a.btn(8,e+66,464,58,b(false,'Leaflets and press · $')..(18+g.class*8)..b(false,' · +12 fame'),function()
local x,w=o.runCampaignAds(f);a.err=not x and w or nil
end)local bN=a.Mayor and a.Mayor.camp
if bN and bN.cid==f then
a.bold(16,e+136,b(false,'You are a candidate. Days to the vote: ')..l(0,bN.day-(a.elapsed or 0)),448,20)
a.text(16,e+164,b(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,e+132,464,58,b(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(f)),function()
a.confirm(b(false,'Run for mayor?'),b(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..eh..b(false,'%, you need 51%. If you win, you leave your job.'),function()
local x,w=a.Mayor.nominate(f);a.err=not x and w or nil
end,b(false,'Run'))end)end
if not ck then a.btn(8,e+198,228,52,b(false,'Vacancies'),function()a.open('jobs',3)end)end
a.btn(ck and 8 or 244,e+198,ck and 464 or 228,52,b(false,'Give to the town'),function()a.Purse.go('gift')end)
if not(bN and bN.cid==f)then
local X=e+256
a.bold(16,X,b(false,'What a candidate needs'),448,18);X=X+25
for U,i in ipairs(a.Mayor.checks(f))do if X<664 then a.text(16,X,(i[2]and'+ 'or'- ')..i[1],448,17);X=X+22 end end
end
a.bottom(a.go('place'))
end
end,
[46]=function(a,h)
return function()local ab={}local bT,bU=h.xy(a.hero)for f,i in ipairs(h.Cities())do
if not i.ghost and i.services and i.services[3]and i.services[3].open>0 then
local bh,am=h.xy(i.cells[1])local aL=math.abs(bT-bh)+math.abs(bU-am)local br=h.routeSteps(i.cells[1])local L=h.routeCost(i.cells[1])ab[#ab+1]={cid=f,city=i,dist=aL,steps=br,cost=L,hex=i.cells[1]}end
end
table.sort(ab,function(p,A)return(p.cost or 9999)<(A.cost or 9999)end)
return ab
end
end,
[47]=function(m,t,D,ao,b,a)
return function(f)local c=a.person;local v,V=t.localClinicState(f)if v~='open'then return false,V end
local bx=6+(c.illness or 0)*4
if c.cash<bx then return false,b(false,'Visit costs ')..a.dollars(bx)end
if t.visitDay==a.elapsed then return false,b(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()t.visitDay=a.elapsed
c.cash=c.cash-bx
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
D.heal(c,12)t.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=f,}ao.record(f,'clinic',b(false,'Visit $')..bx,b(false,'clinic'),true)return true
end)end
end,
[48]=function(m,t,D,b,a)
return function(f)local c=a.person;local v,V=t.localClinicState(f)if v~='open'then return false,V end
if(a.elapsed or 0)-t.charityDay<7 then return false,b(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return m.tx(function()t.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
D.heal(c,5)t.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=f}
return true
end)end
end,
[49]=function(b,a,h)
return function(f,fi)local c=a.person;local g=h.Cities()[f]if not g or g.ghost then return nil end
local aN=fi or((c and c.edu or 1)+1)if aN>4 then return nil end
if aN==2 then
if(g.services and g.services[1]and g.services[1].open>0)or(g.class or 1)>=2 and not a.Works.lacks(f,1)then
return{targetEdu=2,name=b(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif aN==3 then
if(g.class or 1)>=2 then
return{targetEdu=3,name=b(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(g.services and g.services[10]and g.services[10].open>0)then
return{targetEdu=3,name=b(false,'Correspondence college'),classes=14,fee=46}end
elseif aN==4 then
if g.services and g.services[2]and g.services[2].open>0 then
return{targetEdu=4,name=b(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(g.power or 0)>=65 and(g.class or 1)>=2 then
return{targetEdu=4,name=b(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
end,
[50]=function(Z,t,a,h,l)
return function(fP)local ab={}local bT,bU=h.xy(a.hero)local e0=h.S(a.hero)for f,i in ipairs(h.Cities())do
if f~=e0 and not i.ghost then
local aa=t.availableCourse(f,fP)if aa then
local bh,am=h.xy(i.cells[1])
local dQ=math.abs(bT-bh)+math.abs(bU-am)local br=h.routeSteps(i.cells[1])local L=h.routeCost(i.cells[1])local ci=(i.services and i.services[2]and i.services[2].open>0)and true or false
local aI=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(i))or 8
local an=Z and Z.econState and Z.econState(i)ab[#ab+1]={cid=f,city=i,hex=i.cells[1],distKm=l(5,dQ*5),steps=br,sortKey=(L or(dQ*12))-(ci and 8 or 0),crs=aa,hasUni=ci,wkRent=aI,econTag=an and an.tag or'',}end
end
end
table.sort(ab,function(p,A)return p.sortKey<A.sortKey end)return ab
end
end,
[51]=function(m,t,b,a,h,l)
return function(aa,b3)local c=a.person
if not aa or t.course then return false end
if b3 then
if not(a.Jobs and a.Jobs.current)then return false,b(false,'Employer required')end
elseif c.cash<aa.fee then
return false,b(false,'Tuition needed: ')..a.dollars(aa.fee)end
return m.tx(function()if not b3 then c.cash=c.cash-aa.fee end
local fz=l(0,(c.stats and c.stats[4]or 5)-5)local fU=l(4,aa.classes-fz)
t.course={targetEdu=aa.targetEdu,cid=h.S(a.hero)or 1,name=aa.name,classesNeed=fU,classesDone=0,missed=0,sponsored=b3 and true or false,bondWeeks=b3 and 8 or 0,fee=aa.fee,}if b3 then t.bond={weeks=8,fee=aa.fee}end
return true
end)end
end,
[52]=function(m,a,l,F,bD)
return function(W,bd)local c=a.person
if W then bd=F(bd,bD((W.principal or 0)+(W.accruedInt or 0)))end
if not W or not c or bd<=0 or c.cash<math.ceil(bd)then return false end
return m.tx(function()local eT=math.ceil(bd)c.cash=c.cash-eT
local ee=F(W.accruedInt or 0,bd)
W.accruedInt=bD((W.accruedInt or 0)-ee)local f2=bD(bd-ee)W.principal=l(0,bD(W.principal-f2))W.stage=0
W.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[53]=function(t,a,K,l)
return function()local bV=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bV=bV+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for U,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal then bV=bV+l(0,d.lastProfit or 0)end end
local al=K(bV*8/10)*10
for U,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal and d.cond>0 then al=al+K(a.Biz.liquidationValue(d)/20)*10 end end
for U,ay in ipairs(t.loans)do if ay.kind=='biz'then al=al-ay.principal end end
al=l(0,K(al/10)*10)if a.person.traits and a.person.traits.record then al=K(al/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then al=l(1000,al)end
return al
end
end,
[54]=function(t,a,h,l)
return function(L,cM)local ag,Q,aX=t.finance(L)local c=a.person
if not ag or c.cash<ag then return false,aX end
c.cash=c.cash+Q
local x,as=cM()if not x then c.cash=c.cash-Q;return false,as end
local B=1
for u=#t.loans,1,-1 do if t.loans[u].principal<=0 then table.remove(t.loans,u)end end
for U,ay in ipairs(t.loans)do B=l(B,ay.id+1)end
t.loans[#t.loans+1]={id=B,country=h.C(a.hero),principal=Q*1.0,rate=0.08,accruedInt=0.0,weeklyPay=aX,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,as
end
end,
[55]=function(m,t,b,a,h,K,l,bD)
return function(dj,gd,gx,af,fs)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if not c or not f or not g or g.ghost then return false,b(false,'Need a town bank')end
local dX=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local fr=a.Items and next(a.Items.ownedHome)~=nil
for u=#t.loans,1,-1 do if t.loans[u].principal<=0 then table.remove(t.loans,u)end end
for U,ay in ipairs(t.loans)do
if ay.kind==(af or'general')then return false,b(false,'You already have such a loan. Pay it off first.')end
end
if af=='student'then
if not fs and not dX then
return false,b(false,'Student loan requires guarantor (trust 60+) or income')
end
elseif not dX and not fr then
return false,b(false,'Bank requires verified income or owned property')end
if af~='student'and af~='family'and dj>t.creditLimit()then
return false,b(false,'The bank offers at most ')..a.dollars(t.creditLimit())
end
return m.tx(function()local B=1
for U,ay in ipairs(t.loans)do B=l(B,ay.id+1)end
local W={id=B,country=g.country,principal=bD(dj),rate=gd,accruedInt=0.0,weeklyPay=gx,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=af or'general',
}t.loans[#t.loans+1]=W
c.cash=c.cash+K(dj)return true,W
end)end
end,
[56]=function(m,t,ao,b,a,h,C,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false end
if c.energy<20 then return false,b(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()c.energy=c.energy-10
local a3=12+g.class*8
local bO=t.arrestChance(g,20)local E=a.rollHero(100)if E<=bO then
t.openCase(f,b(false,'Theft'),a3*2,14,3)for U,i in ipairs(ao.contacts)do if i.cid==f then i.trust=l(0,i.trust-18)end end
return false,b(false,'Detained! Court hearing scheduled in 3 days.')else
c.cash=c.cash+a3
c.stress=C((c.stress or 0)+8,0,100)return true,b(false,'Stolen $')..a3
end
end)end
end,
[57]=function(m,t,D,b,a,h,l)
return function()local c=a.person;local f=h.S(a.hero)a.header(b(false,'Getting treated'),b(false,'Health ')..c.health..'/100 · '..D.illName(c.illness)..(t.recovery and(b(false,' · recovering, ')..t.recovery.daysLeft..b(false,' d'))or''))
local e=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,e,464,56,b(false,'Take your medicine (have ')..c.meds..')',function()m.tx(function()c.meds=c.meds-1;c.illness=l(0,c.illness-1);D.heal(c,6)end)end)e=e+64
end
if f then
local v,V=t.localClinicState(f)a.bold(16,e+4,h.title(h.Cities()[f])..': '..V,448,18)e=e+34
if v=='open'then
local bx=6+(c.illness or 0)*4
a.btn(8,e,228,60,b(false,'See a doctor · 2 h · $')..bx,function()local x,w=t.visitClinic(f);a.err=x and b(false,'The doctor examined you and prescribed treatment.')or w
end)a.btn(244,e,228,60,b(false,'Free queue · 5 h'),function()local x,w=t.charityVisit(f);a.err=x and b(false,'You were seen for free. Recovery will be slower.')or w
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b(false,'Other hospitals nearby'),448,18)e=e+36
local cm=t.findNearestClinics()local Q=0
for U,O in ipairs(cm)do
if O.cid~=f and Q<4 and e+76<=684 then
Q=Q+1
local fc=O.cost and D.stepEnergy(c,O.cost)or 999
local cS=(c.illness or 0)>=2 or c.health<=35 or fc>c.energy
a.card(8,e,464,72)a.bold(16,e+8,h.title(O.city),310,19)a.text(16,e+38,(O.steps and(b(false,'on foot, steps: ')..O.steps)or b(false,'by transport only'))..(cS and b(false,' · walking is risky')or''),316,17)
a.btn(334,e+10,130,52,cS and b(false,'Tickets')or b(false,'Route'),function()a.sel=O.hex
if cS and f then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if Q==0 then a.text(16,e,b(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(f and'place'or'hero'))end
end,
[58]=function(m,t,D,ao,b,a,h,K,fq,l,F,f4)
return function(cu)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if f and g and g.ghost then f=nil end
a.header(cu==1 and b(false,'Study')or cu==2 and b(false,'Bank')or b(false,'Court and law'),f and h.title(g)or nil)
if cu==1 then
local fT=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,b(false,'Education: ')..fT[c.edu or 1]..' ('..(c.edu or 1)..b(false,' of 4) · intellect ')..(c.stats and c.stats[4]or 5),448,18)
local e=106
if t.course then
local i=t.course
local bM=h.Cities()[i.cid]local en=(f==i.cid)a.bold(16,e,i.name..(bM and(' · '..h.title(bM))or''),448,19)a.bar(e+30,b(false,'Lessons'),i.classesDone,i.classesNeed)e=a.wrap(en and b(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..i.missed..'.'
or b(false,'You left the study town: classes are missed. Missed: ')..i.missed..'.',e+72,444,24)+8
if en then
a.btn(8,e,464,58,b(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if t.lastSelfStudyDay==a.elapsed then a.err=b(false,'You have already studied today.');return end
if c.energy<24 then a.err=b(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
t.lastSelfStudyDay=a.elapsed or 0
c.energy=l(0,c.energy-16)i.classesDone=i.classesDone+1
if i.classesDone>=i.classesNeed then fq(i)end
end)elseif f and t.availableCourse(f,i.targetEdu)then
a.btn(8,e,464,58,b(false,'Transfer here · $12'),function()
if c.cash<12 then a.err=b(false,'You need $12.');return end
m.tx(function()c.cash=c.cash-12;i.cid=f end)end)elseif bM then
a.btn(8,e,464,58,b(false,'Way back: ')..h.title(bM),function()a.sel=bM.cells[1];a.screen='trip'end)
end
a.btn(8,e+66,464,54,b(false,'Drop out'),function()a.confirm(b(false,'Drop out?'),b(false,'Finished lessons and the fee are lost.'),function()m.tx(function()t.course=nil end)end,b(false,'Drop out'))
end)if t.bond then a.wrap(b(false,'Your employer paid: work ')..t.bond.weeks..b(false,' more weeks or return part of the fee.'),e+134,444,24)end
elseif(c.edu or 1)>=4 then
e=a.wrap(b(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),e,444,26)+10
if f and g.services and g.services[2]and g.services[2].open>0 then
a.btn(8,e,464,60,b(false,'University seminar · $35, 3 h, 16 energy'),function()if t.lastSelfStudyDay==a.elapsed then a.err=b(false,'Enough science for today.');return end
if c.cash<35 or c.energy<20 then a.err=b(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
t.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
D.gainCraft(c,13,5);D.gainCraft(c,14,3)end)end
else
local aN=(c.edu or 1)+1
local aa=f and t.availableCourse(f,aN)if aa then
a.bold(16,e,aa.name,448,20)e=a.wrap(b(false,'Lessons: ')..aa.classes..b(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),e+30,444,24)+8
a.btn(8,e,464,60,b(false,'Enroll and pay · $')..aa.fee,function()local x,w=t.enroll(aa,false);a.err=not x and w or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b(false,'Let the employer pay · 8 weeks bond'),function()
local x,w=t.enroll(aa,true);a.err=not x and w or nil
end)e=e+68
end
elseif f then
e=a.wrap((aN==4 and b(false,'A university')or aN==3 and b(false,'A college')or b(false,'A school'))..b(false,' is not available here.'),e,444,26)+4
end
local cs=t.findNearestSchools(aa and 4 or aN)if not(aa and aN==4)and#cs>0 then
a.bold(16,e+6,aa and b(false,'Where the university is:')or b(false,'Nearest towns that teach it:'),448,18)
e=e+34
for M=1,F(4,#cs)do
if e+72<=772 then
local R=cs[M]a.card(8,e,464,70)a.bold(16,e+8,h.title(R.city)..' · ~'..R.distKm..b(false,' km'),320,19)a.text(16,e+38,b(false,'fee $')..R.crs.fee..b(false,' · room $')..R.wkRent..b(false,'/wk · ')..R.econTag,320,17)
a.btn(340,e+9,124,52,b(false,'Route'),function()a.sel=R.hex;a.screen='trip'end)e=e+78
end
end
elseif not aa and#cs==0 then
a.wrap(b(false,'Nobody teaches it nearby. Try later: schools open and close.'),e+8,444,24)
end
end
elseif cu==2 then
local e=74
local dF=false
for U,W in ipairs(t.loans)do
if W.principal>0 and e<480 then
dF=true
local b4=W.principal+W.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(W.kind=='family'and b(false,'Family debt')or W.kind=='student'and b(false,'Student loan')or W.kind=='biz'and b(false,'Business loan')or b(false,'Loan'))..' · '..(b4<10000 and string.format('$%.2f',b4)or a.dollars(math.ceil(b4))),444,20)
local gn=({[0]=b(false,'on time'),b(false,'overdue'),b(false,'second notice'),b(false,'wage garnishment'),b(false,'court order')})[F(4,W.stage or 0)]a.text(16,e+34,f4(W.rate)..b(false,' a year · ')..a.money(W.weeklyPay)..b(false,'/wk · ')..gn,444,17)
a.btn(14,e+60,224,46,b(false,'Pay ')..a.money(l(25,W.weeklyPay*4)),function()if not t.payLoan(W,l(25,W.weeklyPay*4))then a.err=b(false,'Not enough money.')end
end)a.btn(242,e+60,224,46,b(false,'Pay off'),function()
if not t.payLoan(W,b4)then a.err=b(false,'You need ')..a.dollars(math.ceil(b4))end
end)e=e+120
end
end
if not dF then a.text(16,e+4,b(false,'You have no loans.'),448,18);e=e+32 end
if f then
local al=t.creditLimit()e=a.wrap(al>0 and b(false,'The bank offers up to ')..a.dollars(al)..b(false,' at 10.4% a year.')
or b(false,'Without a job, business or house only a student loan is possible.'),e+4,444,24)+8
local G=8
local function dl(Q)local R=10;while Q/R>=100 do R=R*10 end;return K(Q/R)*R end
for U,I in ipairs(al>4000 and{dl(al/4),dl(al/2),dl(al)}or{100,400,1000})do
if I<=al then
a.btn(G,e,149,60,a.money(I),function()local aX=math.ceil(I*(I>4000 and 0.01 or 0.025))a.confirm(b(false,'Take a loan of ')..a.dollars(I)..'?',b(false,'Payment ')..a.dollars(aX)..b(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local x,w=t.takeLoan(I,0.104,aX,'general',false);a.err=not x and w or nil
end,b(false,'Take it'))end)G=G+157
end
end
if G>8 then e=e+70 end
a.btn(8,e,464,60,b(false,'Student loan $120 · 7.5% · $8 a week'),function()
local a2=false
for U,i in ipairs(ao.contacts)do if(i.trust or 0)>=60 then a2=true end end
local x,w=t.takeLoan(120,0.075,8,'student',a2);a.err=not x and w or nil
end)else
a.text(16,e+8,b(false,'Banks are only in towns.'),448,18)end
else
local cl=t.countryLaw(h.C(a.hero))local e=76
a.btn(284,68,188,44,b(false,'The code'),a.go('law_code'))a.bold(16,e,h.title(h.Countries()[h.C(a.hero)]or{})or'',260,20)e=a.wrap((cl.betRule==0 and b(false,'Betting is allowed. ')or cl.betRule==1 and b(false,'Betting needs a licence. ')or b(false,'Betting is banned. '))
..(cl.debtArrest and b(false,'Debtors may be jailed for a week. ')or b(false,'No jail for debts. '))..(cl.courtIndep>=7 and b(false,'Courts are independent and a lawyer often helps.')or b(false,'Courts are not independent; a lawyer helps little.')),e+38,444,24)+10
if t.legalCase then
local fB=t.legalCase
e=a.Code.card(fB,e)end
if f then
a.btn(8,e,464,60,b(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(f and'place'or'deals'))end
end,
[59]=function(j,b,h,F)
return function(f,ae)local i=h.Cities()[f]if not i or i.ghost then return false,nil end
local A=j.branchDef(ae)if i.now>0 and i.items then
for u=1,F(3,#i.items)do
local a2=i.items[u]if A[9][a2]then return true,h.goods(a2)end
end
end
local O=i.cells[1]
if ae==1 and h.oreAt(O)then return true,b(false,'Local ore')end
if ae==2 and(h.B(O)==3 or h.farmAt(O))then return true,b(false,'Local hides & cotton')end
if ae==3 and h.B(O)==1 then return true,b(false,'Local timber')end
if ae==4 and(h.farmAt(O)or h.B(O)==2)then return true,b(false,'Local farms')end
return false,nil
end
end,
[60]=function(j,h)
return function(f,ae)local fG,fF=j.cityProducesBranch(f,ae)local dI,dJ,cJ=nil,nil,999
local dK=h.Cities()[f]if dK then
local dy,dA=h.xy(dK.cells[1])for dc,cr in ipairs(h.Cities())do
if dc~=f and not cr.ghost then
local x,fo=j.cityProducesBranch(dc,ae)if x then
local dz,dB=h.xy(cr.cells[1])local k=math.abs(dy-dz)+math.abs(dA-dB)
if k<cJ then cJ,dI,dJ=k,dc,fo end
end
end
end
end
return{localOk=fG,localGood=fF,neighborCid=dI,neighborGood=dJ,neighborDist=cJ}end
end,
[61]=function(j,aB,b,aJ,dD,a,h,l,s)
return function(d)local k=aB[d.fmt]or aB[1]if d.illegal then return d.unitCost,d.delivery,b(false,'Shadow channels')end
if(d.supplyMode or 0)==0 then return d.unitCost,d.delivery,b(false,'Standard wholesale')end
local cq=(d.mgrTier and aJ[d.mgrTier])and aJ[d.mgrTier][6]or 1.0
local az=j.scanSupplyChain(d.cid,d.prof or 1)if d.supplyMode==1 then
if az.localOk then
return l(1,s(k[7]*0.75*cq*10)/10),0,b(false,'Local raw (-25%)')else
return l(1,s(k[7]*1.12*cq*10)/10),d.delivery,b(false,'Middlemen (+12%)')end
else
if az.neighborCid then
local cr=h.Cities()[az.neighborCid]
local ft=a.Transit and#a.Transit.vehicles>0
local e2=ft and l(2,s(az.neighborDist*0.6*dD[d.fmt]))or l(5,s(az.neighborDist*1.3*dD[d.fmt]))return l(1,s(k[7]*0.72*cq*10)/10),e2,b(false,'From ')..h.title(cr)
else
return l(1,s(k[7]*1.08*cq*10)/10),d.delivery,b(false,'Distant supply')end
end
end
end,
[62]=function(m,j,aB,b,a,h,C,l,s)
return function(f,au,fy,e1,fj,cL)
local c=a.person;local g=h.Cities()[f];local k=aB[au]if not c or not g or g.ghost or not k then return false,b(false,'Unavailable')end
local d1=fy or 0
local dv=k[4]+d1
if c.cash<dv then return false,b(false,'Need ')..a.dollars(dv)end
local eR=h.Countries()[g.country].rate or 5
local c2=k[13]and not fj
local ae=cL or j.chosenBranch or 1
return m.tx(function()c.cash=c.cash-dv
local B=j.nextId;j.nextId=j.nextId+1
local az=j.scanSupplyChain(f,ae)
local eO=cL==nil and 0 or((not az.localOk and az.neighborCid)and 2 or 1)local bY=e1 or((c2 or au==9 or au<=2)and b(k[2],k[3])or(b(k[2],k[3])..' · '..j.branchName(ae)))local d={id=B,cid=f,fmt=au,prof=ae,name=bY,cash=d1,stock=0,
unitCost=k[7],sellPrice=k[8],priceMode=2,supplyMode=eO,rent=k[9],delivery=k[10],upkeep=k[11],taxPct=c2 and 0 or C(s(eR*0.25),3,12),workers=cL==nil and k[12]or l(1,k[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=j.start(au),conserved=false,cond=9,level=1,illegal=c2,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}j.firms[#j.firms+1]=d
j.selIdx=#j.firms
if a.log then a.log(b(false,'Business'),b(false,'Opened '..bY))end
return true,d
end)end
end,
[63]=function(m,j,Z,aB,ez,b,a,h,l,s)
return function(f,u,bH,eI)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or not g.business or not g.business[u]then return false,b(false,'Unavailable')end
for U,cW in ipairs(j.firms)do
if cW.cid==f and cW.acqK==u and cW.acqU==bH then return false,b(false,'Already owned')end
end
local U,U,U,dO,eX=Z.company(g,u,bH)local au=u==13 and 5 or 2
local k=aB[au]local cG=eI or s(k[4]*(eX and 0.55 or 1.15)*l(2,dO)/8)if c.cash<cG then return false,b(false,'Asking price: ')..a.dollars(cG)end
local e5=(u==13 and g.items and ez[g.items[1]])or j.chosenBranch or 1
return m.tx(function()c.cash=c.cash-cG
local B=j.nextId;j.nextId=j.nextId+1
local bY=u==13 and(b(false,'Plant "')..h.product(g,1)..'»')or select(2,Z.shopProfile(g,bH))
local d={id=B,cid=f,fmt=au,prof=e5,name=bY,cash=j.start(au),stock=s(k[5]*k[6]*0.3),unitCost=k[7],sellPrice=k[8],priceMode=2,supplyMode=1,rent=0,delivery=k[10],upkeep=k[11],taxPct=5,workers=k[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=j.start(au),conserved=false,cond=l(3,dO),level=1,illegal=false,acqK=u,acqU=bH,lastSales=0,lastProfit=0,lastEvent='',}j.firms[#j.firms+1]=d
j.selIdx=#j.firms
if a.Town then a.Town.touch();a.Town.settle(f)end
if a.log then a.log(b(false,'Acquisition'),b(false,'Bought '..bY))end
return true,d
end)end
end,
[64]=function(m,j,b,a,be,F)
return function(d)local c=a.person
if not d or d.cond<=0 then return false,b(false,'Enterprise closed')end
if(d.level or 1)>=5 then return false,b(false,'Max level 5 reached!')end
local L=j.upgradeCost(d)
if c.cash<L then return false,b(false,'Upgrade costs ')..a.dollars(L)end
local fV=j.nextWorkshopProduct(d)return m.tx(function()c.cash=c.cash-L
if be(d)then a.Plant.grow(d)else d.level=(d.level or 1)+1 end
d.cond=F(10,(d.cond or 8)+2)
d.lastEvent=(d.level<=3 and not d.illegal)and b(false,'Opened Workshop #'..d.level..': '..fV..'!')or b(false,'Expanded capacity (Lv.'..d.level..')!')if a.log then a.log(b(false,'Expansion'),d.name..' — '..d.lastEvent)end
return true
end)end
end,
[65]=function(m,j,b,a,C,l)
return function(cj)local d=j.firms[cj];local c=a.person
if not d or not c then return false end
local aH=j.liquidationValue(d)return m.tx(function()c.cash=c.cash+aH
if a.Under and a.Under.bookie and a.Under.bookie.cid==d.cid and d.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b(false,'Business Sold'),b(false,'Sold '..d.name..' (+$'..aH..').'))end
table.remove(j.firms,cj)j.selIdx=C(j.selIdx,1,l(1,#j.firms))
return true,aH
end)end
end,
[66]=function(j,aJ,a,eQ,be,s)
return function(d,ai)if a.jailed and a.jailed()then return false end
if j.pendingEvent or d.illegal or j.retail(d)or d.conserved then return false end
local fN=(d.mgrTier and aJ[d.mgrTier])and aJ[d.mgrTier][9]or 1.0
local bO=s(14*fN*(be(d)and a.Plant.stats(d).calm or 1))if a.rollHero(100)>bO then return false end
local af=a.rollHero(3)j.pendingEvent=eQ(d,af)j.pendingEvent.kind=af
if ai then ai.stopReason=j.pendingEvent.title end
return true
end
end,
[67]=function(m,j,b,a,l)
return function(d,af)local n=j.size(d)local c=a.person
if af==1 then
return{firmId=d.id,title=b(false,'Factory Emergency · Machine Injury!'),desc=b(false,
'At "'..d.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),opts={{b(false,'Pay clinic, family aid & safety guards (-$'.. 85*n..')'),function()
m.tx(function()j.payFrom(d,85*n)d.lastEvent=b(false,'Paid medical care & safety guards')a.log(b(false,'Emergency'),d.name..': '..d.lastEvent)j.pendingEvent=nil
end)end},{b(false,'Blame the worker (-$'.. 15*n..', inspection & court risk!)'),function()
m.tx(function()j.payFrom(d,15*n);d.cond=l(1,d.cond-1)d.lastEvent=b(false,'Workers angry over injury handling!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(d.cid,b(false,'Workplace safety violation'),180*n,14,4)
end
a.log(b(false,'Scandal'),d.name..b(false,': a complaint to the inspectors after the injury!'))j.pendingEvent=nil
end)end},}}elseif af==2 then
return{firmId=d.id,title=b(false,'Emergency · Workshop Fire!'),
desc=b(false,'Wiring caught fire near the raw material bay at "'..d.name..'"!'),opts={{b(false,'Pay fire & electrical crew (-$'.. 70*n..', save stock)'),function()
m.tx(function()j.payFrom(d,70*n)d.lastEvent=b(false,'Fire contained, stock saved (-$'.. 70*n..')')a.log(b(false,'Fire'),d.name..': '..d.lastEvent)j.pendingEvent=nil
end)end},{b(false,'Fight fire ourselves ($0 · lose stock & -3 cond)'),function()
m.tx(function()d.stock=0;d.cond=l(1,d.cond-3)d.lastEvent=b(false,'Raw stock burned, machines damaged (-3)!')a.log(b(false,'Fire'),d.name..': '..d.lastEvent)j.pendingEvent=nil
end)end},}}else
return{firmId=d.id,title=b(false,'Labor Dispute · Strike Threat'),desc=b(false,'Workers at "'..d.name..'" demand a $'.. 40*n..' bonus this week or threaten a walkout:'),
opts={{b(false,'Pay crew bonus (-$'.. 40*n..', output +20%)'),function()m.tx(function()j.payFrom(d,40*n);d.boost=1
d.lastEvent=b(false,'Bonus paid — crew boosted output!')
j.pendingEvent=nil
end)end},{b(false,'Refuse demands (1-week strike shutdown!)'),function()m.tx(function()d.idle=1
d.lastEvent=b(false,'The shop will stand idle for a week!')
a.log(b(false,'Strike'),d.name..': '..d.lastEvent)j.pendingEvent=nil
end)end},}}end
end
end,
[68]=function(m,j,b,a)
return function(d,fZ)local c=a.person
if fZ then return m.tx(function()d.conserved=true;d.rest=0;d.lastEvent=b(false,'Mothballed: no costs.');return true end)end
if d.cond<2 then return false,b(false,'Repair first: the equipment is wrecked.')end
local i=j.reopen(d)if c.cash<i then return false,b(false,'You need ')..a.dollars(i)..'.'end
return m.tx(function()c.cash=c.cash-i;d.conserved=false;d.lastEvent=b(false,'Open again.');return true end)
end
end,
[69]=function(j,aB,b,aJ,a,h,be,K,l,fM,F,s)
return function(d,ar,ai)if not d or d.cond<=0 then return 0 end
local g=h.Cities()[d.cid]if not g or g.ghost or d.conserved then
d.rest=(d.rest or 0)+1
if d.rest%4==0 or not g or g.ghost then d.cond=l(0,d.cond-1)end
d.lastSales=0;d.lastProfit=0
return 0
end
local fx=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local fv=h.C(a.hero)~=g.country
if(fx or fv)and not d.hasManager then
local aM=d.rent+d.upkeep+(d.workers or 0)*j.workerWeeklyWage(d)d.cash=d.cash-aM
d.lastSales=0;d.lastProfit=-aM
d.lastEvent=b(false,'Nobody in charge: costs -$')..aM
if ai then ai.bizProfit=(ai.bizProfit or 0)-aM end
if d.cash<-j.debtLimit(d)then j.bankrupt(d,ai)end
return d.lastProfit
end
local k=aB[d.fmt]or aB[1]
local aD=j.optimalStaff(d)local es=k[6]local v=ar==nil and be(d)and a.Plant.stats(d)or nil
local c8=v and v.cap or aD*es
local ec=(not d.hasManager and h.S(a.hero)==d.cid and(d.fmt<=3 or d.fmt==9))and 1 or 0
local ce=F(aD,(d.workers or 0)-(ar==nil and a.Works and a.Works.away(d)or 0)+ec)if ar~=nil and ce==0 then ce=aD end
local bW=v and K(c8*ce/aD)or ce*es
local cp=1.0
if v then
local fR=(d.hasManager and({2,3,12})[d.mgrTier]or 1)+v.order
if v.teams>fR then cp=0.62 end
elseif ar==nil and(d.level or 1)>=2 and not d.illegal then
local fL=(d.hasManager and d.mgrTier and aJ[d.mgrTier])and aJ[d.mgrTier][8]or 1
if(d.level or 1)>fL then
cp=0.62
end
end
local aT,bv=d.unitCost,d.delivery
if ar==nil then
aT,bv=j.effectiveSupplyCosts(d)if v then bv=K(bv*v.del)end
if a.Town and a.Town.store(d)then bv=K(bv/2)end
if d.illegal then
local gc=j.raidRiskPct(d)if a.rollHero(100)<=gc then
local eo=l(0,d.cash)d.cash=0;d.stock=0;d.cond=l(0,d.cond-4);d.conserved=true
d.lastSales=0;d.lastProfit=-eo
d.lastEvent=b(false,'POLICE RAID! Seized $'..eo..'!')
a.log(b(false,'Raid'),d.name..': '..d.lastEvent)if a.EduLaw then a.EduLaw.openCase(d.cid,b(false,'Illegal enterprise'),90+(d.level or 1)*30,21,3)end
if ai then ai.stopReason=d.lastEvent end
return d.lastProfit
end
end
if d.hasManager and d.stock<bW and d.cash>=aT*5 then
local dd=F(bW-d.stock,K((d.cash*0.72)/aT))if dd>0 then
d.cash=d.cash-s(dd*aT)d.unitCost=aT
d.stock=d.stock+dd
end
end
if ec==1 and a.person and d.stock<bW*0.5 then
local ac=F(bW,K(l(0,d.cash+25)*0.8/l(1,aT)))
if ac>0 then d.cash=d.cash-s(ac*aT);d.unitCost=aT;d.stock=d.stock+ac end
end
fM(d,ai)end
local fe=K(c8*(d.cond/10.0))local ga=(d.fmt>=4 and not d.illegal and not(v and v.power)and((g.power or 70)<40 or a.Works and a.Works.lacks(d.cid,15)))and 0.5 or 1.0
local co=K(F(d.stock,F(fe,bW))*ga*cp)local a_=1.0
if ar==nil then
if(d.idle or 0)>0 then d.idle=d.idle-1;co=0 end
if(d.boost or 0)>0 then d.boost=d.boost-1;a_=1.2 end
if a.Events and a.Events.bizMult then a_=a_*a.Events.bizMult(d)end
if v then co=K(F(co*v.work,d.stock))end
if d.illegal or j.retail(d)then a_=a_*a.Ward.trade(d)end
if d.deal then a_=a_*d.deal.m;d.deal.w=d.deal.w-1;if d.deal.w<=0 then d.deal=nil end end
d.wear=(d.wear or 0)+(v and v.wear or 1)if d.wear>=13 then d.wear=0;d.cond=l(1,d.cond-1)end
end
local fC=ar~=nil and 0 or v and v.val or(((d.level or 1)-1)*2)local cv=d.priceMode or 2
local dn=ar~=nil and d.sellPrice or((cv==1 and l(aT+0.5,k[8]*0.9)or cv==3 and k[8]*1.2 or k[8])+fC)local f8=cv==1 and 1.28 or cv==3 and 0.74 or 1.0
local fO=(d.hasManager and d.mgrTier and aJ[d.mgrTier])and aJ[d.mgrTier][7]or 1.0
local cn=1.0
if ar==nil then
local fH=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[d.cid])or 10
local gs=fH>14 and 0.82 or 1.0
local d7=a.rollHero(100)cn=(d7<=20 and 0.50 or d7>=82 and 1.25 or 1.0)*gs
end
if ar==nil and a.Rival and not d.illegal then local p,A=a.Rival.mult(d);cn,dn=cn*p,dn*A end
local eN=ar or K((v and v.dem or c8)*cn*f8*fO*a_)
local bE=F(co,l(0,eN))local dM=s(bE*d.unitCost)d.stock=d.stock-bE
local b1=s(bE*dn)local aP=j.workerWeeklyWage(d)local c6=(d.workers or 0)*aP+(d.hasManager and(d.mgrPay or 30)or 0)local gr=d.illegal and 0 or s(b1*(d.taxPct or 5)/100.0)
local e3=bE>0 and(ar~=nil and d.delivery or bv)or 0
local bQ=c6+d.rent+e3+d.upkeep+gr+(v and v.keep or 0)d.lastTax=nil
if ar==nil and not d.illegal then
local a2,n=b1-dM-bQ,j.size(d)local Q=s(l(0,a2-250*n)*0.25+l(0,a2-1000*n)*0.2)
if Q>0 then bQ=bQ+Q;d.lastTax=Q end
end
d.cash=d.cash+b1-bQ
d.lastSales=b1
d.lastProfit=b1-dM-bQ
if ar==nil then
if bE==0 and(d.workers or 0)>0 then
d.lastEvent=b(false,'Idle: 0 raw stock, paid -$ '..c6..' wages!')
elseif(d.workers or 0)>aD then
d.lastEvent=b(false,'Overstaffed by '..((d.workers or 0)-aD)..'!')elseif(d.level or 1)>=2 and cp<1.0 then
d.lastEvent=b(false,'Need senior manager for '..d.level..' workshops!')
else
d.lastEvent=b(false,'Sold '..bE..' u · Payroll -$'..c6)end
end
local cU=0
if ar==nil and d.autoDiv and d.cash>(d.reserve or j.start(d.fmt))and a.person then
cU=d.cash-(d.reserve or j.start(d.fmt))
d.cash=d.reserve or j.start(d.fmt)a.person.cash=a.person.cash+cU
end
if ai then
ai.bizProfit=(ai.bizProfit or 0)+d.lastProfit
ai.bizDivs=(ai.bizDivs or 0)+cU
end
if ar==nil and d.cash<-j.debtLimit(d)then
j.bankrupt(d,ai)end
return d.lastProfit
end
end,
[70]=function(m,ey,j,aB,b,eB,eC,a,h,be,C,K,l,F,s,ba)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if f and g and g.ghost then f=nil end
a.header(b(false,'My business'),b(false,'Wallet ')..a.dollars(c.cash))a.tabs({b(false,'Mine'),b(false,'Open new'),b(false,'Shadow')})if a.filter==1 then
if#j.firms==0 then
a.wrap(b(false,
'You own nothing yet. A market stall for $350 feeds one person and needs no workers. See "Open new".'),216,444,26)else
j.selIdx=C(j.selIdx,1,#j.firms)local d=j.firms[j.selIdx]local dw=j.effectiveSupplyCosts(d)local aD=j.optimalStaff(d)
local aP=j.workerWeeklyWage(d)local f3=(d.workers or 0)*aP+(d.hasManager and(d.mgrPay or 0)or 0)local fn=h.Cities()[d.cid]a.card(8,206,464,152)a.bold(16,212,d.name,#j.firms>1 and 330 or 444,20)if#j.firms>1 then
a.btn(358,210,106,40,j.selIdx..' / '..#j.firms..' ›',function()j.selIdx=(j.selIdx%#j.firms)+1 end)
end
a.text(16,240,h.title(fn)..' · '..j.activeProductsLine(d),336,17)a.text(16,264,b(false,'Cash ')..a.dollars(d.cash)..b(false,' · raw ')..d.stock..b(false,' · last week ')..a.dollars(d.lastProfit),444,18)a.text(16,290,b(false,'Workers ')..(d.workers or 0)..b(false,' of ')..aD..(a.Works.away(d)>0 and b(false,' (on site ')..a.Works.away(d)..')'or'')..b(false,' · wages ')..a.dollars(f3)..b(false,' · gear ')..d.cond..'/10',444,18)
a.wrap(d.conserved and d.cond>0 and b(false,'Closed, not working.')or d.lastEvent~=''and d.lastEvent or b(false,'Results come on Monday.'),316,444,19,2)if d.cond>0 and d.conserved then
a.btn(8,368,464,60,b(false,'Reopen · ')..a.dollars(j.reopen(d)),ba(function()return j.setConserved(d,false)end))
a.btn(8,436,464,60,b(false,'Repair · ')..a.dollars(j.repairCost(d)),ba(function()return j.repair(d)end))a.btn(8,504,464,60,b(false,'Cash and sale'),a.go('biz_cash'))elseif d.cond>0 then
local aq=aD>=100 and 20 or aD>=20 and 5 or 1
a.btn(8,364,228,50,aq>1 and b(false,'Fire: ')..aq or b(false,'Fire a worker'),function()if(d.workers or 0)>0 then m.tx(function()d.workers=l(0,d.workers-aq)end)end
end)a.btn(244,364,228,50,(aq>1 and b(false,'Hire: ')..aq or b(false,'Hire'))..' · '..a.dollars(aP*aq)..b(false,'/wk'),function()
if(d.workers or 0)>=aD then a.err=b(false,'No more places: an extra worker would be paid for nothing.');return end
m.tx(function()d.workers=F(aD,(d.workers or 0)+aq)end)end)local d3=j.weekNeed(d)-(d.stock or 0)
local ac=d3>0 and l(5,F(d3,K(l(0,d.cash-1)/dw)))or 0
a.btn(8,419,228,50,ac>0 and b(false,'Raw: ')..ac..' · '..a.dollars(s(ac*dw))or b(false,'Raw stock for a week'),ba(function()if ac<=0 then return true end;return j.buyBatch(d,ac)end))
a.btn(244,419,228,50,d.illegal and b(false,'Raid risk ')..j.raidRiskPct(d)..'% ›'or(d.supplyMode==1 and b(false,'Raw: local')or d.supplyMode==2 and b(false,'Raw: imported')or b(false,'Raw: wholesale'))..(d.illegal and''or' $'..dw),function()
if d.illegal then a.Ward.risk(d)else m.tx(function()d.supplyMode=(d.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and eC or eB)[d.priceMode or 2],function()m.tx(function()d.priceMode=((d.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,d.hasManager and d.mgrName or b(false,'Hire a manager'),a.go('biz_mgr'))a.btn(8,529,228,50,b(false,'Repair · ')..a.dollars(j.repairCost(d)),ba(function()return j.repair(d)end))a.btn(244,529,228,50,b(false,'Cash and sale'),a.go('biz_cash'))
if be(d)then
a.btn(8,584,464,50,j.retail(d)and b(false,'The building: departments and counters')or b(false,'The building: workshops and equipment'),function()a.Plant.open(d)end)elseif(d.level or 1)<5 then
local gw=j.upgradeCost(d)local et=((d.level or 1)<3 and not d.illegal and(b(false,'New shop: ')..j.nextWorkshopProduct(d))or b(false,'Expand capacity'))..' · '..a.dollars(gw)a.btn(8,584,464,50,et,function()a.confirm(b(false,'Expand?'),et..b(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),ba(function()return j.upgradeFirm(d)end),b(false,'Expand'))
end)end
a.btn(8,639,464,50,d.illegal and b(false,'The week is counted on Monday')or a.Rival and a.Rival.button(d)or'',function()if not d.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,b(false,'Sell what is left · ')..a.dollars(j.liquidationValue(d)),function()j.closeAndSellFirm(j.selIdx)end)
end
end
elseif not f then
a.wrap(b(false,'You need to be in a living settlement.'),216,444,26)elseif a.filter==2 then
local ae=j.chosenBranch or 1
local gC=j.branchDef(ae)local az=j.scanSupplyChain(f,ae)
a.btn(8,206,464,56,b(false,'Branch: ')..j.branchName(ae)..'  ›',function()j.chosenBranch=(ae%#ey)+1 end)local e=a.wrap(b(false,'Raw: ')..j.rawName(ae)..'. '..(az.localOk and(b(false,'Found here (')..az.localGood..b(false,'), a quarter cheaper.'))
or az.neighborCid and(b(false,'Bring from ')..h.title(h.Cities()[az.neighborCid])..'.')or b(false,'Imported only, dearer.')),270,444,23,3)+6
for u,M in ipairs({1,2,3,4,9})do
local k=aB[M]local cC=j.start(M)local L=k[4]+cC
local aV=(g.d and g.d.pop or 0)<k[5]*18
a.btn(8,e+(u-1)*60,464,54,b(k[2],k[3])..' · '..a.money(L)..(aV and b(false,' · town too small')or'')..(a.Power.needs(M)and(a.Power.granted(f,M,ae)and b(false,' · permitted')or b(false,' · permit needed'))or k[12]>0 and(b(false,' · workers ')..k[12])or b(false,' · no workers')),function()
if aV then a.err=b(false,'There are not enough workers and buyers here. You need a bigger town.');return end
if a.Power.needs(M)then a.Power.pick={f=M};a.screen='permit';return end
if c.cash<L then j.credit(L,b(k[2],k[3]),function()return j.openNew(f,M,cC,nil,false,ae)end);return end
a.confirm(b(false,'Open: ')..b(k[2],k[3])..'?',j.branchName(ae)..', '..h.title(g)..'. '..b(false,'Price ')..a.dollars(L)..b(false,', of which ')..a.dollars(cC)..b(false,' goes into the till for raw stock and the first wages.'),function()
local x,w=j.openNew(f,M,cC,nil,false,ae)if x then a.filter=1 else a.err=w end
end,b(false,'Open'))end)end
e=e+5*60
if g.business and g.business[13]and g.business[13].count>0 and e+54<=686 then
a.btn(8,e,464,54,b(false,'Buy the town plant: ')..h.product(g,1),function()
local ef=a.Town.plan(f);for M=1,ef.n do local _=ef[M];if _.t=='obj'and _.k==13 and _.u==1 then a.Owner.go(f,M);return end end
a.err=b(false,'The plant is already sold.')end)end
else
local e=a.wrap(b(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for cj,au in ipairs({6,7,8})do
local k=aB[au]a.btn(8,e+(cj-1)*70,464,62,b(k[2],k[3])..' · '..a.dollars(k[4]+j.start(au)),function()
if au==6 and a.Under and a.Under.bookie then a.err=b(false,'You already have an office.');return end
a.Ward.choose(au)end)end
end
a.bottom(a.go(f and'place'or'hero'))end
end,
[71]=function(m,b,a)
return function(L,fS,cM)local c=a.person
local ag,d5,aX=a.EduLaw.finance(L)
if L<3000 or not ag or c.cash<ag then
a.err=b(false,'You are short of ')..a.dollars(L-c.cash)..'.'..(L>=3000 and(ag and b(false,' On credit you need ')..a.dollars(ag)..b(false,' of your own.')or' '..d5)or'');return
end
a.confirm(b(false,'Buy on credit?'),fS..'. '..b(false,'Your own ')..a.money(ag)..b(false,', the bank lends ')..a.money(d5)..b(false,' at 8% a year, payment ')..a.dollars(aX)..b(false,' a week. After four missed payments the bank sells the business.'),function()
m.tx(function()local x,w=a.EduLaw.buyOnCredit(L,cM)if x then a.filter=1;a.navFilter=true;a.screen='business'else a.err=w;return false end
return true
end)end,b(false,'Take it'))end
end,
[72]=function(j,b,a)
return function()local d=j.firms[j.selIdx]
if not d then a.screen='business';return end
a.header(b(false,'Manager'),d.name)local e=a.wrap(b(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local f7={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local f6={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for M,i in ipairs(j.listManagerCandidates(d.cid,d))do
local eD=d.hasManager and d.mgrTier==i.tier
a.card(8,e,464,112)a.bold(16,e+8,i.name,320,20)a.text(16,e+36,i.role..' · $'..i.salary..b(false,'/wk'),320,17)a.wrap((a.ru and f7 or f6)[M],e+62,444,20,2)
if eD then a.text(340,e+16,b(false,'hired'),120,18,true)else a.btn(340,e+8,124,46,b(false,'Hire'),function()j.hireManager(d,i);a.screen='business'end)end
e=e+120
end
if d.hasManager then
a.btn(8,e+4,464,58,b(false,'Dismiss the manager'),function()j.hireManager(d,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end,
[73]=function(m,j,b,a,l,s,ba)
return function()local d=j.firms[j.selIdx];local c=a.person
if not d or not c then a.screen='business';return end
a.header(b(false,'Firm cash'),d.name)a.bold(16,74,b(false,'Firm ')..a.dollars(d.cash)..b(false,'   you ')..a.dollars(c.cash),448,22)
a.text(16,112,b(false,'Put into the firm'),448,18)a.text(16,206,b(false,'Take for yourself'),448,18)local cK=j.size(d)>=40 and 100 or j.size(d)>=10 and 20 or 1
for M,p in ipairs({50*cK,250*cK,1000*cK})do
local G=8+(M-1)*158
a.btn(G,136,148,56,'+'..a.Purse.short(p),ba(function()return j.transferCash(d,p)end))
a.btn(G,230,148,56,'-'..a.Purse.short(p),ba(function()return j.transferCash(d,-p)end))end
local dr=l(0,(d.cash or 0)-(d.reserve or j.start(d.fmt)))a.btn(8,296,464,58,b(false,'Take all above the reserve · ')..a.dollars(dr),function()
if dr>0 then j.transferCash(d,-dr)else a.err=b(false,'Nothing above the reserve.')end
end)a.btn(8,362,228,58,b(false,'Reserve: ')..a.Purse.short(d.reserve or j.start(d.fmt))..'  ›',function()local E=d.reserve or j.start(d.fmt)
local Q=j.start(d.fmt)m.tx(function()d.reserve=E<Q and Q or E<Q*2 and Q*2 or E<Q*4 and Q*4 or E<Q*8 and Q*8 or s(Q/2)end)end)a.btn(244,362,228,58,b(false,'Weekly payout: ')..(d.autoDiv and b(false,'on')or b(false,'off')),function()m.tx(function()d.autoDiv=not d.autoDiv end)
end)if d.cond>0 and not d.conserved then
a.btn(8,440,464,58,b(false,'Mothball (no costs, no profit)'),function()j.setConserved(d,true)end)end
local d4=j.liquidationValue(d)a.btn(8,506,464,62,b(false,'Sell the business · ')..a.dollars(d4),function()
a.confirm(b(false,'Sell the business?'),d.name..'. '..b(false,'You will get ')..a.dollars(d4)..b(false,' including the cash. This cannot be undone.'),function()j.closeAndSellFirm(j.selIdx);a.screen='business'
end,b(false,'Sell'))end)a.bottom(a.go('business'))end
end,
[74]=function(m,b,ak,a,F)
return function(f,cB,fX,fK)local c=a.person
if not c or cB<=0 or c.cash<cB then return false,b(false,'Not enough cash')end
if(a.elapsed or 0)<(ak.selfBanUntil or 0)then
return false,b(false,'Voluntary self-exclusion active')end
if ak.bookie and ak.bookie.cid==f then
return false,b(false,'Bookmaker cannot bet in own shop')
end
return m.tx(function()c.cash=c.cash-cB
for u=#ak.bets,1,-1 do if ak.bets[u].status~='open'then table.remove(ak.bets,u)end end
ak.betSeq=(ak.betSeq or 0)+1
local B=ak.betSeq
local A={id=B,cid=f,stake=cB,odds10=fX or 24,matchDay=fK or((a.elapsed or 0)+(6-F(5,a.weekday()))),
status='open',}ak.bets[#ak.bets+1]=A
return true,A
end)end
end,
[75]=function(m,b,ak,a,s)
return function(A,fk)local c=a.person
if not A or A.status~='open'or not c then return false end
return m.tx(function()local cx=fk
if not cx then
local E=a.rollHero(100)
cx=E<=6 and'cancel'or E<=42 and'win'or'loss'end
if cx=='cancel'then
c.cash=c.cash+A.stake
A.status='cancelled'ak.lastBetMsg=b(false,'Match rained out — $'..A.stake..' stake refunded.')elseif cx=='win'then
local aH=s(A.stake*A.odds10/10.0)c.cash=c.cash+aH
ak.betNet4w=(ak.betNet4w or 0)+(aH-A.stake)A.status='won'ak.lastBetMsg=b(false,'WIN 2:1! Payout +$'..aH..'!')
else
ak.betNet4w=(ak.betNet4w or 0)-A.stake
A.status='lost'ak.lastBetMsg=b(false,'LOSS 0:2! Lost stake -$'..A.stake..'.')end
return true,A.status
end)end
end}