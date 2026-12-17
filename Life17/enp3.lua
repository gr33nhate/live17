return{[1]=function(a,dJ,cb,C,eB)
return function(br,cb,en)
local R,h,ay,O,Q=a.screen,a.center,a.sel,a.hero,a.hitCount
local M=br[cb]a.screen,a.center,a.sel,a.hero='map',M,M,M
a.follow={path=en and{}or br,at=cb,key=(en and'p'or'r')..cb..'.'..br[#br]}local x,as=pcall(function()dJ.prepare();if not a.dry then dJ.showmap(false)end end)
a.screen,a.center,a.sel,a.hero,a.follow,a.hitCount=R,h,ay,O,nil,Q
if not x then error(as,0)end
if a.dry then error('ready',0)end
local bl,am=eB(M)local f5=C(bl*80+am%2*40,200,a.cols*80-240)am=C(am,3,a.rows-4)return function(u)local q,B=eB(u);return 240+q*80+B%2*40-f5,319+(B-am)*69 end
end
end,
[2]=function(bL,bk,K,fA,bq,l,F,gJ)
return function(P,S,z,A,aF,bg,aa)aa=aa or{}local fO,fP=bL(P,A,aF);local df,dg=bL(z,A,aF);local er,es=bL(z,S,aF)local O=bg-aF
local d=aa.fl or 1
local c1=O/d
local gH=l(2,F(aa.wh or 5,K(c1*0.5)))if(aa.nl or 0)>0 then for u=0,d-1 do gJ(fO,fP,df,dg,u*c1+c1*0.32,gH,aa.nl,aa.w or 2)end end
if(aa.dark or 3)>0 then fA(df,dg,er,es,er,es-O,df,dg-O,aa.dark or 3)end
bq({P,A,aF,z,A,aF,z,S,aF,z,S,bg,z,A,bg,z,A,aF,z,A,bg,P,A,bg,P,A,aF})
bk({P,A,aF,z,A,aF,z,S,aF,z,S,bg,z,A,bg,P,A,bg})end
end,
[3]=function(bk,bq,l,bb)
return function(P,S,z,A,n,E,eN,aq)local as=0.035
P,S,z,A=P-as,S-as,z+as,A+as
aq=aq or 3
if eN=='v'then
local w=(P+z)/2
bb({z,A,n},{z,S,n},{w,S,n+E},{w,A,n+E},l(2,aq-1))
bq({P,A,n,z,A,n,w,A,n+E,P,A,n,w,A,n+E,w,S,n+E,z,S,n,z,A,n})bk({P,A,n,z,A,n,z,S,n,w,S,n+E,w,A,n+E})else
local w=(S+A)/2
bb({P,A,n},{z,A,n},{z,w,n+E},{P,w,n+E},aq+2)bb({z,A,n},{z,S,n},{z,w,n+E},{z,w,n+E},2)
bq({z,S,n,z,A,n,z,w,n+E,z,S,n,z,A,n,P,A,n,P,w,n+E,z,w,n+E})bk({P,A,n,z,A,n,z,S,n,z,w,n+E,P,w,n+E})end
end
end,
[4]=function(bk,bq,bb)
return function(P,S,z,A,n,E,aq)local as=0.035
P,S,z,A=P-as,S-as,z+as,A+as
local bx,by=z-P,A-S
local q,B,h,k
if bx>=by then q,B,h,k=P+by/2,S+by/2,z-by/2,S+by/2 else q,B,h,k=P+bx/2,A-bx/2,P+bx/2,S+bx/2 end
aq=aq or 3
local bB,bC={q,B,n+E},{h,k,n+E}if bx>=by then
bb({P,A,n},{z,A,n},bC,bB,aq+2);bb({z,A,n},{z,S,n},bC,bC,2)bq({P,A,n,z,A,n,z,S,n,h,k,n+E,z,A,n,h,k,n+E,q,B,n+E,P,A,n})
bk({P,A,n,z,A,n,z,S,n,h,k,n+E,q,B,n+E})else
bb({P,A,n},{z,A,n},bB,bB,aq+2);bb({z,A,n},{z,S,n},bC,bB,2)bq({P,A,n,z,A,n,z,S,n,h,k,n+E,q,B,n+E,z,A,n,q,B,n+E,P,A,n})bk({P,A,n,z,A,n,z,S,n,h,k,n+E,q,B,n+E})
end
end
end,
[5]=function(eF,bL,K,de,l,br)
return function(bI,s,R,fm)local G,e=bL(bI,s,0)if fm then
local c,dB={},R*0.36
for ad=0,3 do
local Y=e-R+R*0.27*ad
local q=dB*(0.25+ad*0.25)c[#c+1]=G+q*0.45;c[#c+1]=Y;c[#c+1]=G-q;c[#c+1]=Y+R*0.2;c[#c+1]=G+q;c[#c+1]=Y+R*0.2
c[#c+1]=G+1;c[#c+1]=Y+R*0.05;c[#c+1]=G+q*0.8;c[#c+1]=Y+R*0.13
end
c[#c+1]=G;c[#c+1]=e-2;c[#c+1]=G;c[#c+1]=e
br(c);de({G,e-R,G-dB,e-2,G+dB,e-2})
else
local E=R*0.36
local am=e-R*0.62
local c,w={G,e,G,am+E},{}for ad=0,9 do
local q=math.pi/2+ad*math.pi*2/9
local N=E*(0.92+(ad*7+K(G))%3*0.1)c[#c+1]=G+N*math.cos(q);c[#c+1]=am+N*math.sin(q);w[#w+1]=c[#c-1];w[#w+1]=c[#c]end
local ad=1
while ad<E*1.5 do
local Y=am+E*0.75-ad
local d_=l(0,E*E-(Y-am)*(Y-am))^0.5
local q,B=G+d_*0.1,G+d_*0.9
if K(ad/2)%2==1 then q,B=B,q end
c[#c+1]=q;c[#c+1]=Y;c[#c+1]=B;c[#c+1]=Y
ad=ad+2+eF.lod
end
br(c);de(w);de({G-1,e,G+1,e,G+1,am,G-1,am})end
end
end,
[6]=function(_,b,a,i)
return function(g,u)local dH=i.Countries()if u==15 then
if(g.startFall or a.year+1)-1<1885 then return b(false,'Steam boiler house')end
if _.nuclear(g)then return b(false,'Nuclear power station')end
for T,M in ipairs(g.cells)do
for k=1,6 do local N=i.near(M,k);if N and i.stream(M,N)then return b(false,'Hydropower station')end end
end
return(a.year<1950 or dH[g.country].fuel)and b(false,'Coal power plant')or b(false,'Gas power plant')end
if u==16 then return b(false,'Water pumping')end
if u==17 then return b(false,'Sewage treatment')end
if u==18 then return(a.year>=1900 and dH[g.country].high>135 and g.class>2)and b(false,'Waste incinerator')or b(false,'Landfill')end
return _.placeName(u)end
end,
[7]=function(b,r)
return function(g)if not g then return{}end
if g.ghost then
local W=b(false,'Streets stand empty, shutters nailed shut.')return{{b(false,'Cleanliness'),W},{b(false,'Health & care'),b(false,'No one left to treat the sick.')},
{b(false,'Comfort'),b(false,'All public utilities have stopped.')},{b(false,'Safety'),b(false,'No patrols; houses stand abandoned.')},}end
local k=g.d
local e0=k.clean>=8 and b(false,'Streets and yards are tidy; water runs steadily.')
or k.clean>=5 and b(false,'Main streets are clean, though water cuts happen in the evening.')or b(false,'Trash piles up by houses and locals complain about unsafe water.')
local gv=(g.risk or 50)>=58 and b(false,'Many people cough in queues. ')or b(false,'Passers-by look healthy. ')local fb=not g.services[3]and b(false,'There is no hospital in this settlement.')
or g.services[3].open==0 and b(false,'The local hospital is closed.')or k.care>=7 and b(false,'Locals praise the doctors; admissions are open.')or b(false,'Doctors see patients, but the queue stretches outside.')
local dL=r((k.clean+k.care+k.safe)/3)local e2=dL>=7 and b(false,'Overall living feels comfortable. ')or dL>=5 and b(false,'Daily life is modest but manageable. ')or b(false,'Life here is rough and services struggle. ')
local gj=(g.power or 0)>=65 and b(false,'Power runs without outages.')or b(false,'Evening outages are common.')local d3=g.services[4]and g.services[4].open>0
local cE
if k.safe>=8 then
cE=d3 and b(false,'A patrol watches the square; evenings are calm.')
or b(false,'Evenings on the streets are quiet and calm.')elseif k.crimes>0 then
cE=(d3 and b(false,'Patrols are rare; ')or b(false,'There is no police post here; '))..b(false,'at the market people warn to watch your pockets.')
else
cE=b(false,'The mood is cautious, though no thefts are reported.')end
return{{b(false,'Cleanliness'),e0},{b(false,'Health & care'),gv..fb},{b(false,'Comfort'),e2..gj},
{b(false,'Safety'),cE},}end
end,
[8]=function(b,a,i,C,F,r)
return function(g)if not g or g.ghost or not g.d then return{}end
local _,k,dw=a.Civic,g.d,g.services or{}local function ba(u)return dw[u]~=nil and dw[u].open>0 end
local function b9(Q,q,B,h,as)return Q>=8 and q or Q>=6 and B or Q>=4 and h or as end
local an=_.econState(g)local b3=a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g)or 8
local aS=r((_.meanWeeklyWage(g)or 25)*(an.mult or 1))local ac={}local function a1(...)local E={...}if a.Story and a.Story.whyTown then E[5]=E[5]..a.Story.whyTown(g.id or i.S(g.cells[1]),E[1])end
ac[#ac+1]=E
end
a1('clean',b(false,'Cleanliness'),C(k.clean,1,10),b9(k.clean,b(false,'tidy streets, clean water'),b(false,'mostly clean'),b(false,'rubbish and water cuts'),b(false,'dirty, better boil the water')),
b(false,'Water ')..r(g.water or 0)..b(false,'%, sewage ')..r(g.sewer or 0)..b(false,'%, rubbish removal ')..r(g.waste or 0)..'%.'..((g.now or 0)>=2 and b(false,' Factories smoke.')or''),k.clean<=3 and b(false,'You fall ill noticeably more often.')or b(false,'No harm to your health.'),
{{b(false,'Housing'),'housing'},{b(false,'Town Hall'),'politics'}})local cS=ba(3)and C(k.care,1,10)or F(3,C(k.care,1,10))a1('care',b(false,'Medicine'),cS,not dw[3]and b(false,'no hospital here')or not ba(3)and b(false,'the hospital is closed')
or b9(cS,b(false,'good doctors, no queues'),b(false,'open every day'),b(false,'queues from dawn'),b(false,'almost never any room')),ba(3)and(b(false,'Doctors in town: ')..(k.doctors or 0)..'.')or b(false,'People go to other towns for treatment.'),
cS<=3 and b(false,'Illness is dangerous here: keep medicine in your bag.')or b(false,'A visit costs from $6; once a week there is a free queue.'),{{b(false,'Clinic'),'clinic'},{b(false,'Buy medicine'),'shop'}})
a1('safe',b(false,'Safety'),C(k.safe,1,10),b9(k.safe,b(false,'calm evenings'),b(false,'rare thefts'),b(false,'watch your pockets'),b(false,'stay home after dark')),
(ba(4)and b(false,'Police are at work. ')or b(false,'No police. '))..b(false,'Incidents a year: ')..a.num(k.crimes or 0)..'.',k.safe>=7 and b(false,'The law is strict: offenders are almost surely caught.')or b(false,'Raids are rarer, but so is help.'),
{{b(false,'Law and court'),'law',1},{b(false,'Town Hall'),'politics'}})local bp=an.id=='boom'and 9 or an.id=='stable'and 7 or an.id=='stagnant'and 4 or 2
if aS>=40 then bp=bp+1 elseif aS<22 then bp=bp-1 end
bp=C(bp,1,10)a1('work',b(false,'Work'),bp,a.lower(an.tag)..b(false,', about $')..aS..b(false,' a week'),
an.desc,(g.now or 0)>0 and(b(false,'Main industry: ')..i.product(g,1)..'.')or b(false,'No factories: shops, farms and workshops.'),{{b(false,'Vacancies'),'jobs',1},{b(false,'Own business'),'business',2}})
local cF=aS>0 and(b3+14)/aS or 1
local ap=C(r(11-cF*12),1,10)a1('price',b(false,'Prices'),ap,b9(ap,b(false,'cheap to live'),b(false,'bearable'),b(false,'dear for a newcomer'),b(false,'hard to afford'))..b(false,', a room $')..b3,
b(false,'A room and plain food take ')..C(r(cF*100),5,200)..b(false,'% of the usual wage.'),b(false,'A dorm bed costs a third less than a room.'),
{{b(false,'Housing'),'housing'},{b(false,'Shops'),'shop'}})local c_=ba(2)and 10 or(g.class or 1)>=2 and 6 or ba(1)and 4 or 1
a1('edu',b(false,'Education'),c_,ba(2)and b(false,'there is a university')or c_==6 and b(false,'school and college')or c_==4 and b(false,'a school only')or b(false,'nowhere to study'),
b(false,'A diploma opens jobs that pay one and a half to two times more.'),ba(2)and b(false,'You can get a degree here.')or b(false,'You will have to travel for a university.'),
{{b(false,'Study'),'edu_law',1},{b(false,'Newspaper'),'press'}})local ec=not g.roadNet or g.roadNet==i.mainNet
local ew=C(1+(ec and 3 or 0)+(g.station and 3 or 0)+(g.air and 2 or 0)+((k.road or 5)>=7 and 1 or 0),1,10)a1('way',b(false,'Transport'),ew,(g.air and b(false,'train, coach, plane'))or(g.station and b(false,'there is a station'))or(ec and b(false,'road and coach only'))or b(false,'hardly any roads'),
b(false,'Road quality ')..(k.road or 5)..'/10.',ew<=4 and b(false,'Leaving is harder: try lifts or your own cart.')or b(false,'Neighbouring towns are easy to reach.'),
{{b(false,'Tickets'),'transit',1},{b(false,'Hitchhike'),'transit',3}})local dS=C(r((k.clean+k.care+k.safe)/3*0.7+(g.power or 50)/100*3),1,10)a1('comf',b(false,'Comfort'),dS,b9(dS,b(false,'pleasant to live in'),b(false,'ordinary life'),b(false,'modest life'),b(false,'life is hard')),
(g.power or 0)>=65 and b(false,'Power runs without outages.')or b(false,'The lights go out in the evenings.'),b(false,'Combines cleanliness, medicine, safety and power.'),
{{b(false,'Go for a walk'),'go_walk'},{b(false,'People'),'place',3}})return ac
end
end,
[9]=function(eC,m,ao,b,a0,a,C,l,r)
return function(bt)
local ak=a0.pendingReq;local c=a.person
if not ak or not c then a.screen='place';return end
local h=ao.contacts[ak.idx]local cW=h and h.trust or 40
local bd=ak.tpl or 1
local I=ak.amt or 24
local c4=l(4,r(I*0.4))if not bt then a.header(b(false,'A friend asks'),ak.name..' · '..a0.friendTier(cW)..' '..cW..'/100')end
local aV,bf,a7,a4,a3,a9,a8
if bd==1 then
aV=b(false,'"Family medical emergency — I urgently need $'..I..' for two weeks. Times are tight, can you lend it?"')
a4=c.cash>=I
a3=c.cash>=c4
bf=b(false,'Lend $'..I..' (+14 trust, delay risk)')a7=b(false,'Give $'..c4..' gift (+4 trust)')a9=function()
c.cash=c.cash-I
local gn=(cW>=72)or(a.rollHero(100)<=75)a0.owedReturns[#a0.owedReturns+1]={name=ak.name,amt=gn and I or r(I*0.5),fullAmt=I,dueDay=(a.elapsed or 0)+14}if h then h.trust=C(h.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Lent $'..I..' to '..ak.name))
end
a8=function()c.cash=c.cash-c4
if h then h.trust=C(h.trust+4,0,100)end
end
elseif bd==2 then
aV=b(false,'"Landlord threatens eviction — need a $'..I..' guarantee deposit for two weeks!"')
a4=c.cash>=I
a3=c.cash>=10
bf=b(false,'Post $'..I..' deposit (+10 stress, +15 trust)')a7=b(false,'Chip in -$10 only (-2 trust)')a9=function()
c.cash=c.cash-I;c.stress=C((c.stress or 0)+10,0,100)local eP=(a.rollHero(100)<=80)and I or r(I*0.6)a0.owedReturns[#a0.owedReturns+1]={name=ak.name,amt=eP,fullAmt=I,dueDay=(a.elapsed or 0)+14}if h then h.trust=C(h.trust+15,0,100)end
a.log(b(false,'Friends'),b(false,'Backed '..ak.name..' with $'..I))end
a8=function()c.cash=c.cash-10;if h then h.trust=l(0,h.trust-2)end
end
elseif bd==3 then
aV=b(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..I..' in hardware — exhausting work..."')a4=c.cash>=I and c.energy>=30 and c.health>25
a3=c.cash>=(I+8)bf=b(false,'Haul yourself (-$'..I..', -34 en, +18 stress)')
a7=b(false,'Pay movers (-$'..(I+8)..', save health)')a9=function()c.cash=c.cash-I;c.energy=l(0,c.energy-34)c.stress=C((c.stress or 0)+18,0,100);c.health=l(1,c.health-4)if h then h.trust=C(h.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Heavy repair for '..ak.name))end
a8=function()c.cash=c.cash-(I+8);if h then h.trust=C(h.trust+8,0,100)end
end
elseif bd==4 then
aV=b(false,
'"Moving elderly parents across town — need $'..I..' for transport and heavy lifting on stairs."')a4=c.cash>=I and c.energy>=26
a3=c.energy>=18
bf=b(false,'Pay & lift (-$'..I..', -28 en, +14 stress)')
a7=b(false,'Help 1h (-16 en, +6 stress, -3 trust)')a9=function()c.cash=c.cash-I;c.energy=l(0,c.energy-28);c.stress=C((c.stress or 0)+14,0,100)if a.EduLaw and a.EduLaw.course then a.EduLaw.course.missed=(a.EduLaw.course.missed or 0)+1 end
if h then h.trust=C(h.trust+12,0,100)end
a.log(b(false,'Friends'),b(false,'Helped '..ak.name..' move house.'))end
a8=function()c.energy=l(0,c.energy-16);c.stress=C((c.stress or 0)+6,0,100)
if h then h.trust=l(0,h.trust-3)end
end
elseif bd==5 then
aV=b(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..I..')?"')
a4=(c.cash>=I or(a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1))and c.energy>=24
a3=true
bf=b(false,'Cover shift (-$'..I..', +15 stress, +15 trust)')a7=b(false,'Plead with foreman (+8 stress, -4 trust)')
a9=function()if a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1 then
a.Jobs.current.shiftsDone=a.Jobs.current.shiftsDone-1
else
c.cash=l(0,c.cash-I)end
c.energy=l(0,c.energy-24);c.stress=C((c.stress or 0)+15,0,100)if h then h.trust=C(h.trust+15,0,100)end
a.log(b(false,'Friends'),b(false,'Covered shift for '..ak.name))end
a8=function()c.stress=C((c.stress or 0)+8,0,100);if h then h.trust=l(0,h.trust-4)end
end
else
local c8=a.Politics and a.Politics.mayorCid==ak.cid
aV=c8
and b(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or b(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')a4=true
a3=c.cash>=14
bf=c8 and b(false,'Waive fine (-8% approval, +14 trust)')
or b(false,'Spend recommendation (+12 stress, +14 trust)')a7=b(false,'Give $14 toward the fine honestly (+5 trust)')a9=function()if c8 and a.Politics and a.Politics.changeApproval then
a.Politics.changeApproval(ak.cid,-8)else
c.hasRec=false;c.stress=C((c.stress or 0)+12,0,100)end
if h then h.trust=C(h.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Risked reputation for '..ak.name))
end
a8=function()c.cash=c.cash-14;if h then h.trust=C(h.trust+5,0,100)end
end
end
local ch=(bd==6)and 20 or 18
if bt then
if bt~=3 and not(bt==1 and a4 and c.cash>=I*4 or bt==2 and a3 and c.cash>=I*2)then return false end
if bt==1 then a9()elseif bt==2 then a8()elseif h then h.trust=l(0,h.trust-ch)end
a0.pendingReq=nil;return true
end
if a.Talk then aV=a.Talk.request(ak,aV)end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=ak.name,cid=ak.cid,role=ak.role},2)local e=l(250,a.wrapAt(aV,136,76,332,27)+20)local function c2()a0.pendingReq=nil
if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then
a.screen='week_report'else
a.screen='place'end
end
local function cY(M,da)if a.Habit and eC[bd]then a.Habit.friend(bd,M,da)end end
a.btn(8,e,464,70,bf,function()if not a4 then
a.err=b(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
m.tx(function()a9();cY(1,bf);c2()end)end)a.btn(8,e+80,464,70,a7,function()if not a3 then
a.err=b(false,'Cannot afford partial help either — must refuse.')
return
end
m.tx(function()a8();cY(2,a7);c2()end)end)a.btn(8,e+160,464,70,b(false,'Refuse (-'..ch..' trust)'),function()m.tx(function()if h then h.trust=l(0,h.trust-ch)end
a.log(b(false,'Friends'),b(false,'Refused '..ak.name..' (-'..ch..' trust).'))
cY(3,b(false,'Refuse'));c2()end)end)end
end,
[10]=function(m,D,a,C,l)
return function(c,fC)local fi=c.stats and c.stats[2]or 5
local fJ=C(D.curWeight(c)/l(1,D.maxWeight(c)),0,1.5)local b_=(1.25-0.05*fi)*(1+0.4*fJ)if D.trait(c,'lame')then b_=b_*(m.mods.items_housing and a.Items.hasItem(15)and 1.2 or 1.5)end
if a.Maim then b_=b_*a.Maim.step(c)end
local cM=math.ceil(fC*b_)if(c.illness or 0)==1 then return math.ceil(cM*1.25)elseif(c.illness or 0)>=2 then return cM*2 end
return cM
end
end,
[11]=function(D,a,C)
return function(fl,gL)local dl,f1,eT=(fl or''):match('^|([^|]+)|([%d,]+)|(.*)$')local q={}for s in(f1 or''):gmatch('%d+')do q[#q+1]=tonumber(s)end
local c=D.reroll()if dl and#q==10 then
c.name,c.sex,c.age=dl,q[1],q[2]
c.stats={5,C(q[3],1,10),5,5,5,C(q[4],1,10)}c.m,c.day,c.home,c.start,c.travel=q[6],q[7],q[8],q[9],q[10]c.skills={work=10,nav=q[4]*8,drive=q[5]*8,count=20}end
a.person=D.spawn(c)if dl and#q==10 then a.hero=q[9];a.sel=q[9];a.center=q[9]end
a.logbook={}for k in(eT or''):gmatch('[^;]+')do a.logbook[#a.logbook+1]=k end
end
end,
[12]=function(bw,D,b,a,K)
return function()local c=a.candidate or a.person
if not c then a.screen='start';return end
local d=bw.parse(bw.of(c))a.header(b(false,'Appearance'))local ev=280
if a.frameOn then
ev=238
a.box(160,70,160,164);bw.draw(175,84,1.3,c.look,c.age2 or D.age(c))else
a.box(144,66,192,206);bw.draw(160,88,1.6,c.look,c.age2 or c.age)
end
a.btn(8,84,128,60,b(false,'Random'),function()c.look=bw.random(c.sex);a.dirty=true end)a.btn(344,84,128,60,c.age2 and b(false,'Now')or b(false,'Grow old'),function()c.age2=not c.age2 and 70 or nil end)for u,k in ipairs(bw.PARTS)do
local G,e=8+(u-1)%2*236,ev+K((u-1)/2)*72
local function ex(Q)d[u]=(d[u]-1+Q)%k[2]+1;c.look=table.concat(d,'.');a.dirty=true end
a.text(G,e,b(k[1][1],k[1][2]),228,16,true)a.btn(G,e+20,72,46,'‹',function()ex(-1)end)a.bold(G+74,e+33,d[u]..' / '..k[2],80,18,true)a.btn(G+156,e+20,72,46,'›',function()ex(1)end)
end
if not a.frameOn then a.btn(8,724,464,64,b(false,'Done'),function()c.age2=nil;if a.candidate then a.screen='creator'else a.dirty=true;a.screen='hero'end end)end
end
end,
[13]=function(p)
return function()local ca=p.SLOT
for u,y in pairs(p.on)do if(p.bag[y]or 0)<=0 then p.on[u]=nil end end
for y in pairs(p.off)do if(p.bag[y]or 0)<=0 then p.off[y]=nil end end
local bm
for y,ad in pairs(p.bag)do if ad>0 and ca[y]and not p.on[ca[y]]and not p.off[y]then bm=bm or{};bm[#bm+1]=y end end
if bm then table.sort(bm);for T,y in ipairs(bm)do if not p.on[ca[y]]then p.on[ca[y]]=y end end end
end
end,
[14]=function(m,D,p,b,a)
return function(y)local R,c=p.SLOT[y],a.person
if not R or(p.bag[y]or 0)<=0 then return false end
local bK,f3=p.on[R],p.off[y]return m.tx(function()if bK==y then p.on[R]=nil;for u in pairs(p.bag)do if p.SLOT[u]==R then p.off[u]=1 end end
else p.on[R]=y;p.off[y]=nil;if bK then p.off[bK]=1 end end
if D.curWeight(c)>D.maxWeight(c)or D.curVolume(c)>D.maxVolume(c)then
p.on[R],p.off[y]=bK,f3;if bK then p.off[bK]=nil end
a.err=b(false,'There is no room in the bag for it.');return false
end
return true
end)end
end,
[15]=function(p)
return function(f,gm)local v=p.initTownState(f)local dU,bB,bC=(gm or''):match('^(%d+)|([^|]*)|(.*)$')if not dU then return v end
v.cash=tonumber(dU)or 100;v.stock={};v.locker={}for dy in bB:gmatch('[^,]+')do local u,s=dy:match('^(%d+):(%d+)$');if u then v.stock[tonumber(u)]=tonumber(s)end end
for dy in bC:gmatch('[^,]+')do local u,s=dy:match('^(%d+):(%d+)$');if u then v.locker[tonumber(u)]=tonumber(s)end end
return v
end
end,
[16]=function(m,D,aT,p,ao,b,aL,a,i,l,bc)
return function(f,Z,dx)local c=a.person;local k=aT[Z]local g=i.Cities()[f]if not c or not k or not g or g.ghost or a.year<k[7]then return false,b(false,'Unavailable')end
local v=aL.swapActiveTown(f)if(v.stock[Z]or 0)<=0 or not bc(g,Z)then return false,b(false,'Not sold here')end
local ap=p.localPrice(g,k)if c.cash<ap then return false,b(false,'Not enough money')end
if k[9]and k[9]<=(c.bagType or 0)then return false,b(false,'Your bag is already as good.')end
if Z==7 and c.tent and not dx then return false,b(false,'You already have a tent.')end
if not dx and not k[9]and not p.canWear(Z)then
if D.curWeight(c)+k[4]>D.maxWeight(c)then return false,b(false,'Too heavy (send to storage)')end
if D.curVolume(c)+k[5]>D.maxVolume(c)then return false,b(false,'Not enough bag volume')end
end
return m.tx(function()c.cash=c.cash-ap
v.stock[Z]=v.stock[Z]-1
v.cash=v.cash+ap
v.dirty=true
if dx then
v.locker[Z]=(v.locker[Z]or 0)+1
elseif k[9]then
c.bagType=l(c.bagType or 0,k[9])elseif Z==1 then c.rations=(c.rations or 0)+1
elseif Z==2 then c.meds=(c.meds or 0)+1
elseif Z==7 then c.tent=true
else p.bag[Z]=(p.bag[Z]or 0)+1 end
ao.record(f,'item_'..Z,'$'..ap,b(false,'shop'),true)return true
end)end
end,
[17]=function(m,aT,p,b,aL,a,i,K,l)
return function(f,Z)local c=a.person;local k=aT[Z];local g=i.Cities()[f]
if not c or not k or not g or g.ghost or not p.hasItem(Z)then return false end
local v=aL.swapActiveTown(f)local aI=l(1,K(p.localPrice(g,k)*0.55))if(v.cash or 0)<aI then return false,b(false,'Shop out of cash')end
return m.tx(function()
if Z==1 then c.rations=c.rations-1
elseif Z==2 then c.meds=c.meds-1
elseif Z==7 then c.tent=false
else
p.bag[Z]=p.bag[Z]-1
if p.bag[Z]<=0 then p.bag[Z]=nil end
end
c.cash=c.cash+aI
v.cash=v.cash-aI
v.stock[Z]=(v.stock[Z]or 0)+1
v.dirty=true
return true
end)end
end,
[18]=function(m,p,ao,b,a,i,l,r)
return function(f,ag)local c=a.person;local g=i.Cities()[f]if not c or not g or g.ghost then return false end
local cx=c.rentDebt or 0
if cx>0 and c.cash>=cx then m.tx(function()c.cash=c.cash-cx;c.rentDebt=0;a.lastMsg=b(false,'The old housing debt is paid: ')..a.dollars(cx);a.err=a.lastMsg;return true end)end
if(c.rentDebt or 0)>0 then return false,b(false,'Pay your housing debt first: ')..a.dollars(c.rentDebt)end
local cc=p.weeklyRoomRent(g)if not cc then return false end
local cK=ag=='dorm'and l(3,r(cc*0.65))or ag=='apt'and r(cc*1.65)or cc
local cf=ag=='dorm'and 0 or cK
if c.cash<cf then return false,b(false,'1-week deposit needed: ')..a.dollars(cf)end
return m.tx(function()if p.lease then p.terminateLease()end
c.cash=c.cash-cf
p.lease={cid=f,kind=ag or'room',weekly=cK,monthly=cK*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=cf,nightsLived=0}c.housing='rent';c.homeCid=f
ao.record(f,'rent','$'..cK..b(false,'/wk'),b(false,'lease'),true)return true
end)end
end,
[19]=function(p,a,l,F,r)
return function()local av=p.lease;local c=a.person
if not av or not c then return 0 end
local aN=r(av.unpaidExact-1e-9)if aN<=0 then return 0 end
av.unpaidExact=l(0.0,av.unpaidExact-aN)local ej=F(c.cash,aN)c.cash=c.cash-ej
local bD=aN-ej
if bD>0 then
local dY=F(av.deposit or 0,bD)av.deposit=(av.deposit or 0)-dY
bD=bD-dY
if bD>0 then c.rentDebt=(c.rentDebt or 0)+bD end
end
return aN
end
end,
[20]=function(m,_,p,b,a,i,l,r)
return function(f)local c=a.person;local g=i.Cities()[f]if not c or not g or g.ghost or p.ownedHome[f]then return false end
local ap=p.homePrice(g)if not ap then return false,b(false,'No houses for sale here.')end
if c.cash<ap then return false,b(false,'The house costs ')..a.dollars(ap)end
return m.tx(function()if p.lease and p.lease.cid==f then p.terminateLease()end
c.cash=c.cash-ap
local b3=_.monthlyRoomRent(g)or 40
p.ownedHome[f]={cond=8,upkeep=l(4,r(b3*0.18)),tenant=false,rentRate=b3}p.syncHousing()
a.log(b(false,'Home'),b(false,'Bought a house in '..i.title(g)..' for '..a.dollars(ap)..'.'))return true
end)end
end,
[21]=function(m,D,aT,p,b,a)
return function(v,y)local c,k=a.person,aT[y]if(y==7 and c.tent)then a.err=b(false,'You already have a tent.');return end
if not p.canWear(y)and(D.curWeight(c)+k[4]>D.maxWeight(c)or D.curVolume(c)+k[5]>D.maxVolume(c))then
a.err=b(false,'Does not fit in your bag.');return
end
m.tx(function()v.locker[y]=(v.locker[y]or 1)-1;v.dirty=true
if v.locker[y]<=0 then v.locker[y]=nil end
if y==1 then c.rations=(c.rations or 0)+1
elseif y==2 then c.meds=(c.meds or 0)+1
elseif y==7 then c.tent=true
else p.bag[y]=(p.bag[y]or 0)+1 end
end)end
end,
[22]=function(D,aT,p,b,aL,a,i,K,l)
return function()local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local v=aL.swapActiveTown(f)a.header(b(false,'Shops'),b(false,'Bag ')..D.curWeight(c)..'/'..D.maxWeight(c)..b(false,' kg, ')..D.curVolume(c)..'/'..D.maxVolume(c)..b(false,' L  ·  shop cash $')..(v.cash or 0))
local bN={}for T,k in ipairs(aT)do
if a.year>=k[7]and((v.stock[k[1]]or 0)>0 and p.sold(g,k[1])or p.hasItem(k[1]))then bN[#bN+1]=k end
end
if#bN==0 then a.wrap(b(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local q,B=a.pager(630,#bN,6)for u=q,B do
local k=bN[u]local e=72+(u-q)*92
local ep=p.localPrice(g,k)local cA=v.stock[k[1]]or 0
local d0=p.hasItem(k[1])a.card(8,e,464,86)a.bold(16,e+5,b(k[2],k[3]),300,19)a.text(318,e+7,k[4]..b(false,' kg · ')..k[5]..b(false,' L'),146,16,true)
a.text(16,e+27,p.note(k[1]),440,16)a.text(16,e+56,cA..b(false,' left')..(d0 and b(false,'  · owned')or''),124,16)if d0 and not k[9]then
a.btn(144,e+44,114,40,b(false,'Sell $')..l(1,K(ep*0.55)),function()local x,W=p.sell(f,k[1]);a.err=not x and(W or b(false,'Not bought here.'))or nil
end)end
if cA>0 then
a.btn(260,e+44,98,40,b(false,'Store it'),function()local x,W=p.buy(f,k[1],true);a.err=x and b(false,'Bought and put in storage (Housing).')or W
end)a.btn(360,e+44,110,40,b(false,'Buy $')..ep,function()
local x,W=p.buy(f,k[1],false);a.err=not x and W or nil
end)end
end
a.bottom(a.go('place'))end
end,
[23]=function(m,aT,p,b,aL,a,i,l,F,r,gz)
return function()local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
p.syncHousing()
local aJ=p.weeklyRoomRent(g)or 8
local v=aL.swapActiveTown(f)local T,dt,gs=a.Week.shelterInfo(c)a.header(b(false,'Housing'),b(false,'Now: ')..dt..'  ·  +'..gs..b(false,' a night'))local b2=p.props(f)
a.tabs({b(false,'Where I live'),b(false,'My property')..(#b2>0 and' · '..#b2 or''),b(false,'Storage')})local av=p.lease
local ah=p.ownedHome[f]local e=208
if a.filter==1 then
if(c.rentDebt or 0)>0 then
a.btn(8,e,464,54,b(false,'Pay housing debt: $')..c.rentDebt,function()
if c.cash<=0 then a.err=b(false,'No money.');return end
m.tx(function()local G=F(c.cash,c.rentDebt);c.cash=c.cash-G;c.rentDebt=c.rentDebt-G end)end)e=e+62
end
if av and av.cid==f then
local a_=av.weekly or aJ
a.card(8,e,464,62)a.bold(16,e+6,(av.kind=='dorm'and b(false,'Dorm bed')or av.kind=='apt'and b(false,'Rented flat')or b(false,'Room'))..' · $'..a_..b(false,'/wk'),444,19)
a.text(16,e+34,b(false,'Due so far $')..math.ceil(av.unpaidExact-1e-6)..b(false,'  ·  deposit $')..(av.deposit or 0),444,17)e=e+70
a.btn(8,e,464,54,b(false,'Move out (settled by days)'),function()a.confirm(b(false,'Move out?'),b(false,'The lease ends and the deposit covers what is due.')..((ah or f==c.home and not c.noKin)and''or b(false,' You will have no bed here.')),function()m.tx(p.terminateLease)end,b(false,'Move out'))
end)e=e+66
if ah then a.wrap(b(false,'Meanwhile your own property can be let: see My property.'),e,444,23)end
else
if ah and not ah.tenant then
a.card(8,e,464,62,function()a.estate=ah;a.screen='estate'end)
a.bold(16,e+6,b(false,'At home: ')..a.Market.homeName(ah),420,19)a.text(16,e+34,b(false,'condition ')..ah.cond..b(false,'/10 · tap to manage'),420,17)a.bold(446,e+18,'›',22,26)e=e+70
elseif c.housing=='relatives'then e=a.wrap(b(false,'You live with relatives, free. You may also rent.'),e,444,23)+8
elseif ah then e=a.wrap(b(false,'Your own place is let. Rent something simpler or move back in from My property.'),e,444,23)+8 end
local aX={{'dorm',b(false,'Dorm bed'),l(3,r(aJ*0.65)),0,'+60'},
{'room',b(false,'Room'),aJ,aJ,'+75'},{'apt',b(false,'Apartment'),r(aJ*1.65),r(aJ*1.65),b(false,'+75, calmer')},}for T,aa in ipairs(aX)do
a.card(8,e,464,62)a.bold(16,e+6,aa[2]..' · $'..aa[3]..b(false,'/wk'),320,19)
a.text(16,e+34,b(false,'energy ')..aa[5]..(aa[4]>0 and b(false,' · deposit $')..aa[4]or b(false,' · no deposit')),320,16)a.btn(350,e+6,116,50,b(false,'Rent'),function()local x,w=p.startLease(f,aa[1]);a.err=not x and w or nil
end)e=e+68
end
end
if p.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b(false,'Buy: flats and houses'),a.go('homes'))end
elseif a.filter==2 then
if#b2==0 then a.wrap(b(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local q,B=a.pager(640,#b2,5)for u=q,B do
local O=b2[u]local Y=208+(u-q)*84
a.card(8,Y,464,78,function()a.estate=O;a.screen='estate'end)a.bold(18,Y+8,a.Market.homeName(O),300,20)a.bold(322,Y+8,b(false,'cond. ')..O.cond..'/10',120,18,true)
a.text(18,Y+42,O.tenant and O.cond>=3 and(((O.mode=='beds'or O.mode=='rooms')and b(false,'let by the room · +$')or b(false,'let to a family · +$'))..p.rentIncome(O,g)..b(false,'/wk'))or O==ah and c.housing=='own'and(b(false,'you live here')..(a.Home.roomIncome(O,g)>0 and b(false,' · lodgers +$')..a.Home.roomIncome(O,g)or''))or a.Home.roomIncome(O,g)>0 and b(false,'rooms let · +$')..a.Home.roomIncome(O,g)or b(false,'empty, costs only'),420,18)
a.bold(446,Y+26,'›',22,26)end
if p.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b(false,'Buy more'),a.go('homes'))end
else
a.bold(16,e,b(false,'Stored in this town'),448,18)e=e+30
local bA={}for y,cA in pairs(v.locker or{})do if cA>0 then bA[#bA+1]=y end end
table.sort(bA)if#bA==0 then a.wrap(b(false,'Empty. Send things here from the shop.'),e,448,24)end
local q,B=a.pager(716,#bA,8)for u=q,B do
local y=bA[u];local k=aT[y]a.btn(8,e+(u-q)*58,464,52,b(false,'Take: ')..b(k[2],k[3])..' x'..v.locker[y],function()gz(v,y)end)
end
end
a.bottom(a.go('place'))end
end,
[24]=function(b,a,aC,r)
return function()local c=a.person
a.header(b(false,'Week plan'))
local N=a.Jobs and a.Jobs.current
local eA=(N and N.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)local aJ=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local dC=r(aC.foodCost(aC.foodPlan)*7)
local bR=0
for T,ay in ipairs(a.EduLaw and a.EduLaw.loans or{})do if ay.principal>0 then bR=bR+ay.weeklyPay end end
local ee=eA-aJ-dC-bR
a.bold(16,76,b(false,'A week: ')..(ee>=0 and'+'or'')..a.dollars(ee),448,24)a.text(16,110,b(false,'wages ')..a.dollars(eA)..b(false,' · rent ')..a.dollars(aJ)..b(false,' · food ')..a.dollars(dC)..(bR>0 and(b(false,' · loan ')..a.dollars(bR))or''),448,17)
local function gq(e,gD,aX,cV,gr)a.bold(16,e,gD,448,18)for M,aa in ipairs(aX)do
local G=8+(M-1)*157
a.btn(G,e+26,150,60,aa[2],function()gr(aa[1])end)if aa[1]==cV then a.box(G+3,e+29,144,54);a.ink(G+6,e+78,138,5)end
end
end
gq(146,b(false,'Work pace'),{{'mentor',b(false,'Learn')},{'normal',b(false,'Normal')},{'hard',b(false,'Overtime')}},aC.tempo,function(s)aC.tempo=s;a.dirty=true end)
a.text(16,236,aC.tempo=='mentor'and b(false,'skill grows faster, pay -10%')or aC.tempo=='hard'and b(false,'pay +15%, much more tiring')or b(false,'usual pay and fatigue'),448,17)
a.bold(16,268,b(false,'The table'),448,18)a.btn(8,294,464,60,a.Feast.name(aC.foodPlan)..' · '..a.dollars(dC)..b(false,' a week  ›'),a.go('table'))local dM,dt,a6,L=aC.balance(c)a.line(14,368,466,368)a.bold(16,378,b(false,'Will your strength last')..': '..(dM>=0 and b(false,'yes')or b(false,'no')),448,20)
local W=b(false,'Bed: ')..dt..b(false,', sleep gives +')..a6..(L>0 and(b(false,', a shift takes ')..L)or'')..'. 'if dM<0 then W=W..(a6<=24 and b(false,'Find a roof first.')or b(false,'Slow down.'))end
a.wrap(W,408,444,25,3)local dc=aC.remainingDays
if dc>0 then
a.btn(8,490,464,58,b(false,'Live the paused days: ')..dc,function()aC.advanceTurn(dc)end)end
a.btn(8,556,228,64,b(false,'One week'),function()aC.advanceTurn(7)end)
a.btn(244,556,228,64,b(false,'One month'),function()a.confirm(b(false,'Live 30 days in a row?'),b(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()aC.advanceTurn(30)end,b(false,'Live a month'))
end)a.bottom(a.go('deals'))end
end,
[25]=function(_,J,a,i,K,l,F)
return function(bn,gg)local aG={}local bV,bW=i.xy(a.hero)for f,h in ipairs(i.Cities())do
if f~=bn and not h.ghost then
local an=_.econState and _.econState(h)or{id='stable',tag=''}if an.id~='decline'then
local aE=J.listVacancies(f,gg,false)if#aE==0 then aE=J.listVacancies(f,nil,false)end
if#aE>0 then
local cj={}for T,s in ipairs(aE)do
if not a.person or(a.person.edu or 1)>=(s.reqEdu or 1)then cj[#cj+1]=s end
end
local dn=#cj>0 and cj or aE
table.sort(dn,function(q,B)return q.weeklyPay>B.weeklyPay end)local ax=dn[((f-1)%F(3,#dn))+1]local bl,am=i.xy(h.cells[1])local dW=l(5,(math.abs(bV-bl)+math.abs(bW-am))*5)local L=i.routeCost(h.cells[1])or(dW*3)local cm=(h.services and h.services[2]and h.services[2].open>0)and true or false
local gC=an.id=='boom'and 220 or an.id=='stable'and 120 or 40
aG[#aG+1]={cid=f,city=h,hex=h.cells[1],distKm=dW,econId=an.id,econTag=an.tag,count=#aE,sample=ax,hasUni=cm,score=gC+ax.weeklyPay-K(L*0.8),}end
end
end
end
table.sort(aG,function(q,B)return q.score>B.score end)return aG
end
end,
[26]=function(J,a)
return function()local N=J.current;local c=a.person
if not N or not c or(N.weeksWorked or 0)<2 then return nil end
local eJ=J.listVacancies(N.cid,nil,true)local ax=nil
for T,s in ipairs(eJ)do
if s.craftId==N.craftId and(J.role(s.roleId)[2]=='mil')==(J.role(N.roleId)[2]=='mil')and(s.tier or 1)>(N.tier or 1)and s.weeklyPay>N.weeklyPay then
local x=J.evaluate(c,s)if x and(not ax or s.weeklyPay>ax.weeklyPay)then ax=s end
end
end
return ax
end
end,
[27]=function(m,J,ao,b,a)
return function(ae)local c=a.person
local x,T,W=J.evaluate(c,ae)if not x then return false,W end
return m.tx(function()local gu=J.current and J.current.lastShiftDay
if J.current then J.quit(J.current.cid==ae.cid and J.current.employer==ae.employer)end
J.current={lastShiftDay=gu,cid=ae.cid,roleId=ae.roleId,craftId=ae.craftId or 3,
posTitle=ae.title,tier=ae.tier or 1,employer=ae.employer,basePay=ae.basePay or ae.weeklyPay,weeklyPay=ae.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=ae.load,leaveUntil=0,idle=0,raises=0,}c.job=ae.roleId
c.jobTitle=ae.title..' · '..ae.employer
ao.record(ae.cid,'jobs',ae.title..' $'..ae.weeklyPay..b(false,'/wk'),ae.employer,true)a.lastMsg=b(false,'Hired as: ')..ae.title..' ($'..ae.weeklyPay..b(false,'/wk)')if a.log then a.log(b(false,'Job'),b(false,'Hired as '..ae.title))end
return true
end),W
end
end,
[28]=function(m,J,b,a,F,r)
return function()local N=J.current;local c=a.person
if not N or not J.leaveCallback then a.screen='map';return end
local fc=r(N.weeklyPay*F(5,N.shiftsDone or 0)/5)a.header(b(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(N.posTitle or b(false,'Employee'))..' ('..N.employer..')',444,19)a.wrap(b(false,
'You are employed in this town ($'..N.weeklyPay..'/wk). Choose how to handle your job before leaving for '..J.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,b(false,'Resign, collect earned pay (+$'..fc..') & depart'),function()
local cU=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()J.quit()end)cU()end)local dQ=(N.weeksWorked or 0)>=1 or(N.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,dQ and b(false,'Take 7-day unpaid leave & depart')
or b(false,'Leave opens after one full week'),function()if not dQ then a.err=b(false,'Work at least 1 week first');return end
local cU=J.leaveCallback;J.leaveCallback=nil
a.screen='map'm.tx(function()N.leaveUntil=(a.elapsed or 0)+7 end)cU()end)a.btn(8,384,464,64,b(false,'Stay in town (cancel trip)'),function()J.leaveCallback=nil;a.screen='place'end)end
end,
[29]=function(m,_,D,J,b,a,i,K,F)
return function()local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local an=_.econState and _.econState(g)or{id='stable',tag=b(false,'Stable')}a.header(b(false,'Jobs'),i.title(g)..' · '..an.tag)a.tabs({b(false,'Trades'),b(false,'Offices'),b(false,'Town Hall'),b(false,'Region')})
local cT=a.filter or 1
if cT==4 then
a.bold(16,208,b(false,'From the papers: who is hiring now'),448,18)local aG=J.findRegionalLeads(f,nil)if#aG==0 then
a.wrap(b(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local q,B=a.pager(716,F(#aG,15),5)for M=q,B do
local at=aG[M];local e=236+(M-q)*95
local gE=at.hasUni and b(false,' · Uni')or''a.card(8,e,464,88)a.bold(16,e+7,i.title(at.city)..' ['..at.econTag..'] · ~'..at.distKm..b(false,' km')..gE,322,17)
a.text(16,e+34,at.sample.title..' · $'..at.sample.weeklyPay..b(false,'/wk'),322,16)a.text(16,e+58,at.sample.employer..b(false,' · openings: ')..at.count,322,16)a.btn(338,e+18,124,52,b(false,'Travel >'),function()a.sel=at.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if J.current then
local N=J.current
local e4=D.craftLevel(c,N.craftId or 3)local e3=D.craftWageBonusPct(c,N.craftId or 3)local b1=J.findPromotion()a.card(8,204,464,108)a.text(16,284,a.Axe.line(),440,15)
a.bold(16,208,(N.posTitle or c.jobTitle or b(false,'Job'))..' · '..J.tierLabel(N.tier or 1),320,16)a.text(16,232,N.employer..' · $'..N.weeklyPay..' (+'..e3..'%)',320,16)local cD,c5=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(N)and a.Hands.take
if cD then a.btn(8,316,c5 and 228 or 464,46,a.Runs.cur and b(false,'Your run')or cD=='call'and b(false,'Calls')or b(false,'Runs'),a.go('run'))end
if c5 then a.btn(cD and 244 or 8,316,cD and 228 or 464,46,a.Hands.ready()and b(false,'A hard task')or b(false,'A hard task: later'),c5)end
a.text(16,256,D.craftName(N.craftId)..': '..e4..'/100 · '..b(false,'Shifts ')..N.shiftsDone..'/5',320,15)if b1 then
a.btn(334,206,130,40,b(false,'Promotion'),function()a.confirm(b(false,'Take the promotion?'),b1.title..' · $'..b1.weeklyPay..b(false,'/wk. You earn $')..N.weeklyPay..'.',function()
local x,w=J.apply(b1);a.err=not x and w or nil
end,b(false,'Accept'))end)end
a.btn(334,b1 and 248 or 226,130,40,b(false,'Resign'),function()a.confirm(b(false,'Resign?'),N.employer..'. '..b(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
m.tx(function()J.quit()end)end,b(false,'Resign'))end)end
local aE=J.listVacancies(f,cT)local du=J.current and 368 or 204
local gc=K((712-du)/80)local dX,fG=a.pager(716,#aE,gc)local f6=a.pageMax
local fd={'Грамота','Школа','Колледж','ВУЗ'}
local fe={'Basic','School','College','Univ.'}for u=dX,fG do
local s=aE[u]if s then
local e=du+(u-dX)*80
a.card(8,e,464,74)local eO=(s.bonusPct or 0)>0 and(' (+'..s.bonusPct..'%)')or''local fg=(a.ru and fd or fe)[s.reqEdu or 1]
a.bold(16,e+6,s.title..' · $'..s.weeklyPay..b(false,'/wk')..eO,322,17)local fK=s.load==3 and b(false,'heavy')or s.load==2 and b(false,'on your feet')or b(false,'desk')a.text(16,e+29,s.employer..' · '..fK,322,16)a.text(16,e+50,b(false,'needs: ')..fg..' · '..D.craftName(s.craftId),322,16)
a.btn(340,e+12,122,50,b(false,'Apply'),function()local x,W=J.apply(s)a.err=not x and W or nil
end)end
end
if f6>1 then
elseif#aE<=1 then
local aA=du+(#aE*80)+8
if#aE==0 then
a.wrap(b(false,
'No local openings in this category ('..an.tag..'). Regional newspaper job ads nearby:'),aA,444,20)aA=aA+70
else
a.bold(16,aA,b(false,'Newspaper ads — booming neighbor towns:'),448,16)aA=aA+26
end
local aG=J.findRegionalLeads(f,cT)for M=1,F(2,#aG)do
local at=aG[M]if aA+76<=712 then
a.card(8,aA,464,72)a.bold(16,aA+6,i.title(at.city)..' ['..at.econTag..'] · ~'..at.distKm..b(false,' km'),320,16)a.text(16,aA+34,at.sample.title..' · $'..at.sample.weeklyPay..b(false,'/wk'),320,15)
a.btn(336,aA+11,126,50,b(false,'Go >'),function()a.sel=at.hex;a.screen='trip'end)aA=aA+78
end
end
end
a.bottom(a.go('place'))end
end,
[30]=function(ao,aL,H,a,i)
return function(c6,gt,ai,fW)local fs,gy=a.hero,a.elapsed*24+(a.hour or 8)local x,aj=a.Week.travel(c6,gt)if not x then return false end
a.hero,a.sel,a.center=ai,ai,ai
if a.Items then a.Items.onHexEnter(ai)end
H.syncHere()i.updateRoutes()local f=i.S(ai)if f then ao.onArrive(f);if aL then aL.swapActiveTown(f)end;a.screen='place'else a.screen='map'end
if aj and aj.stopReason then a.err=aj.stopReason end
if a.Trip then a.Trip.met(c6)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(c6)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(fW,fs,ai,gy)end
return true
end
end,
[31]=function(m,b,H,a,i,l)
return function(ag,bJ)local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false,b(false,'Unavailable')end
if ag=='car'then
if not bJ and a.year<1930 then return false,b(false,'Auto dealerships open in 1930')end
if bJ and a.year<1922 then return false,b(false,'No used cars in this era yet')end
if not bJ and g.class<2 then return false,b(false,'Need a larger town')end
end
local ap=ag=='cart'and 38 or ag=='boat'and 46 or(bJ and 145 or 320)if c.cash<ap then return false,b(false,'Need ')..a.dollars(ap)end
return m.tx(function()c.cash=c.cash-ap
local cI=1
for T,s in ipairs(H.vehicles)do cI=l(cI,s.id+1)end
H.vehicles[#H.vehicles+1]={id=cI,kind=ag,hex=a.hero,cond=bJ and 5 or 9,fuel=ag=='car'and(bJ and 8 or 20)or 0,}H.activeVid=cI
H.syncHere()return true
end)end
end,
[32]=function(m,b,H,a,F)
return function(s)local c=a.person
if not s or not c then return false end
local bG=H.tank and H.tank(s)or 20
if s.kind=='car'and(s.fuel or 0)<bG then
if c.cash<5 then return false,b(false,'Need $5 for fuel')end
return m.tx(function()c.cash=c.cash-5;s.fuel=bG;H.syncHere();return true end)end
if s.cond<9 then
local d2=a.Items and a.Items.hasItem(9)local L=d2 and 0 or H.fixCost and H.fixCost(s)or 14
if c.cash<L then return false,b(false,'Need parts or $')..L end
return m.tx(function()if d2 then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-L end
s.cond=F(10,s.cond+4)H.syncHere()return true
end)end
return false
end
end,
[33]=function(b,a,i,l,aR,r)
return function(bn,aZ)
local aU,bj=i.Cities()[bn],i.Cities()[aZ]if not aU or not bj or aU.ghost or bj.ghost or bn==aZ then return{}end
local dD,dF=i.xy(aU.cells[1]);local dE,dG=i.xy(bj.cells[1])local aM=l(1,math.abs(dD-dE)+math.abs(dF-dG))local ac={}if aU.roadNet and aU.roadNet==bj.roadNet and aM<=45 then
local b5=aR(bn*13+aZ,(a.elapsed or 0)+101,6)-1
local bU=l(2,r(aM*(a.year>=1955 and 0.45 or 0.75)))local dm=bU>10
local bT=l(3,r(aM*0.45))+(dm and 4 or 0)ac[#ac+1]={mode='bus',tag=dm and b(false,'With overnight')or b(false,'Cheaper'),
title=b(false,'Coach line'),fare=bT,hours=bU,overnight=dm,seats=b5,toCid=aZ}end
if aU.railNet and aU.railNet==bj.railNet then
local fr=not aU.station or not bj.station
if fr then
ac[#ac+1]={mode='freight',tag=b(false,'Freight spur'),
title=b(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=aZ}else
local b5=aR(bn*19+aZ,(a.elapsed or 0)+202,8)local bU=l(1,r(aM*(a.year>=1955 and 0.28 or 0.40)))local bT=l(5,r(aM*0.70))
ac[#ac+1]={mode='rail',tag=b(false,'Fastest overland'),title=b(false,'Passenger train'),fare=bT,hours=bU,overnight=bU>12,seats=b5,toCid=aZ}end
end
if a.year>=1938 and aU.class>=3 and bj.class>=3 and aM>=10 then
local b5=aR(bn*29+aZ,(a.elapsed or 0)+303,5)-1
local bT=l(18,r(aM*1.65))ac[#ac+1]={mode='air',tag=b(false,'Fastest'),title=b(false,'Regional flight'),fare=bT,hours=l(1,r(aM*0.12)),overnight=false,seats=b5,toCid=aZ
}end
return ac
end
end,
[34]=function(m,b,a,i,l,F,dr,aR)
return function(U)local c=a.person
if not U or U.seats<=0 then return false,b(false,'Sold out for today')end
if c.cash<U.fare then return false,b(false,'Not enough cash for ticket')end
return m.tx(function()
c.cash=c.cash-U.fare
local eW=aR(U.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if U.mode=='air'and eW<=10 then
c.cash=c.cash+U.fare
a.Week.travel(1)return false,b(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local e9=i.Cities()[U.toCid]c.energy=l(0,c.energy-F(16,l(2,U.hours)))dr(U.hours,'ride',e9.cells[1],U.mode)return true
end)end
end,
[35]=function(D,b,H,a,i,C,l,gp,aR)
return function()
local eq=gp(a.hero)if eq<=0 and not i.city(a.hero)then
return false,b(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,b(false,'Nobody drives at night. Find a place to sleep.')end
local d8=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if H.hitchKey==d8 then
return H.hitchRes.ok,H.hitchRes.msg,H.hitchRes.destHex
end
local c=a.person
local fk=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local go=eq*10
local eZ=((c.stats and c.stats[5]or 5)-5)*4
local eQ=D.curVolume(c)>35 and-18 or 0
local bQ=C(fk+go+eZ+eQ,5,85)local E=aR(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local x=E<=bQ
local ai=nil
if x then
local bo,aX=i.city(a.hero),{}for f,h in ipairs(i.Cities())do
if not h.ghost and f~=i.S(a.hero)and(not bo or bo.roadNet==h.roadNet)then
local bv=i.routeSteps(h.cells[1])if bv and bv>=2 and bv<=10 then aX[#aX+1]=h.cells[1]end
end
end
for T,O in ipairs(aX)do if O==a.sel then ai=O end end
ai=ai or aX[aR(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),l(1,#aX))]if not ai then x=false end
end
local W=x and(b(false,'Driver offered a lift to ')..i.shortPlace(ai))
or b(false,'No one stopped this hour (wait 1h to try again).')H.hitchKey=d8
H.hitchRes={ok=x,msg=W,destHex=ai}return x,W,ai
end
end,
[36]=function(m,D,b,H,a,i,dZ,l,F,dr)
return function()local c=a.person;local f=i.S(a.hero);local g=i.city(a.hero)H.syncHere()a.header(b(false,'Travel'),i.shortPlace(a.hero))
a.tabs({b(false,'Tickets'),b(false,'Vehicles'),b(false,'Hitchhike')})if a.filter==1 then
local cg=i.S(a.sel)if not f then
a.wrap(b(false,'Ticket offices are only in settlements.'),216,444,26)elseif not cg or cg==f then
a.bold(16,210,b(false,'Where you can go from here:'),448,19)local bs={}for y,h in ipairs(i.Cities())do
if y~=f and not h.ghost then
local ax
for T,U in ipairs(H.listTickets(f,y))do if U.seats>=0 and(not ax or U.fare<ax.fare)then ax=U end end
if ax then bs[#bs+1]={h,ax}end
end
end
table.sort(bs,function(G,e)return G[2].fare<e[2].fare end)if#bs==0 then a.wrap(b(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local q,B=a.pager(716,#bs,7)for u=q,B do
local h,U=bs[u][1],bs[u][2]local e=242+(u-q)*67
a.card(8,e,464,62,function()a.sel=h.cells[1];a.page=1 end)a.bold(16,e+7,i.title(h),330,20)a.text(16,e+35,U.title..' · ~'..U.hours..b(false,' h')..' · '..i.title(i.Countries()[h.country]),340,16)
a.bold(366,e+18,b(false,'from $')..U.fare,96,20,true)end
else
a.bold(16,212,b(false,'To ')..i.title(i.Cities()[cg]),290,21)a.btn(320,206,152,42,b(false,'Other towns'),function()a.sel=a.hero end)local cq=H.listTickets(f,cg)
if#cq==0 then
a.wrap(b(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for M,U in ipairs(cq)do
local e=258+(M-1)*96
a.card(8,e,464,88)a.bold(16,e+8,U.title,316,20)if U.seats<0 then
a.text(16,e+42,b(false,'No passenger service'),316,18)else
a.text(16,e+36,'$'..U.fare..' · '..b(false,'takes ')..U.hours..b(false,' h')..(U.overnight and b(false,', overnight')or''),316,18)
a.text(16,e+60,U.seats>0 and(b(false,'seats left: ')..U.seats)or b(false,'sold out today'),316,17)if U.seats>0 then
a.btn(334,e+16,128,56,b(false,'Buy'),function()dZ(i.Cities()[U.toCid].cells[1],function()local x,W=H.buyTicket(U)
if not x then a.err=W end
end)end)end
end
end
end
elseif a.filter==2 then
local bo=H.vehiclesAt(a.hero)local e=208
local q,B=a.pager(716,#bo,2)for M=q,B do
local s=bo[M]local bG=H.tank(s)a.card(8,e,464,162)a.bold(16,e+7,H.name(s)..(s.id==H.activeVid and b(false,' · in use')or''),448,20)
a.text(16,e+33,b(false,'condition ')..s.cond..'/10'..(s.kind=='car'and(b(false,' · fuel ')..s.fuel..'/'..bG)or'')..b(false,' · cargo +')..H.spec(s)[11]..b(false,' kg'),448,17)local G,Y=14,e+56
local function aY(da,fn)a.btn(G,Y,148,46,da,fn);G=G+152;if G>400 then G,Y=14,Y+52 end end
if s.kind=='car'and s.fuel<bG then aY(b(false,'Fuel $5'),function()H.activeVid=s.id;local x,w=H.refuelOrRepair(s);a.err=not x and w or nil end)end
if s.cond<9 then
if f then aY(b(false,'Garage $')..H.fixCost(s),function()a.Fix.service(s)end)end
if s.kind=='boat'or not f then if a.Items.hasItem(9)and(s.kind~='car'or s.fuel>=bG)then aY(b(false,'From parts'),function()local x,w=H.refuelOrRepair(s);a.err=not x and w or nil end)end end
if s.kind~='boat'then aY(b(false,'Yourself · 2 h'),function()a.Fix.garage(s)end)end
end
if s.id~=H.activeVid then aY(b(false,'Use it'),function()m.tx(function()H.activeVid=s.id;H.syncHere();i.updateRoutes()end)end)end
if f then
aY(b(false,'Sell $')..H.value(s),function()a.confirm(b(false,'Sell: ')..H.name(s)..'?',b(false,'You will get ')..a.dollars(H.value(s))..'.',function()a.Market.sellVehicle(s)end,b(false,'Sell'))
end)end
e=e+170
end
if#bo==0 then e=a.wrap(b(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if f and g and not g.ghost then
a.btn(8,574,464,62,b(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#H.vehicles>#bo then a.btn(8,644,464,62,b(false,'Where the rest is: my places'),a.go('spots'))end
else
local x,W,ai=H.checkHitchhike()local e=a.wrap(W,216,444,26)if x and ai then
a.btn(8,e+16,464,64,b(false,'Take the ride to ')..i.shortPlace(ai),function()
dZ(ai,function()m.tx(function()D.gainCraft(c,8,0)dr(F(12,l(2,(i.routeSteps(ai)or 3))),'ride',ai,'lift')end)end)end)e=e+80
end
a.btn(8,e+16,464,64,b(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then c.energy=l(0,c.energy-3)end
end)end
a.bottom(a.go(f and'place'or'map'))end
end,
[37]=function(o,a,i,C,l,r)
return function(f)local g=i.Cities()[f]if not g then return 10,150,55 end
if not o.cityTax[f]then o.cityTax[f]=10 end
local eg=o.old[f]
if eg then
local u=o.base(f)/C(r((g.pop or 2000)/110)+(g.now or 0)*48,120,1260)o.old[f]=nil;o.treasury[f]=r(eg*u)local w=a.Mayor
if w and o.mayorCid==f and w.debt>0 and not w.debtWk then w.debt=r(w.debt*u);w.debtWk=l(1,r(w.debt/28))end
end
if not o.treasury[f]then o.treasury[f]=r(o.base(f)*3)end
if not o.approval[f]then o.approval[f]=C(g.support or 56,35,75)end
return o.cityTax[f],o.treasury[f],o.approval[f]
end
end,
[38]=function(o,a,i,l,r)
return function(f)
local g=i.Cities()[f]if not g or g.ghost then return 0,0,0 end
local bH=o.ensureCityGov(f)local cN=o.base(f)local eI=bH>14 and l(0.55,1.0-(bH-14)*0.06)or(bH<8 and 1.10 or 1.0)local bE=r(cN*(bH/10.0)*eI)
local k=g.d or{care=5,clean=5,safe=5}local bu=r(cN*0.74+(k.care+k.clean+k.safe)*(cN*0.012))if a.Mayor then bu=a.Mayor.spending(f)end
local ah=a.Town and a.Town.revenue(f)or 0
if ah>0 then bE=bE+ah else bu=bu-ah end
return bE,bu,(bE-bu)end
end,
[39]=function(D,ao,o,a,i,C,K,l,F,r)
return function(f)
local c=a.person;local g=i.Cities()[f]if not c or not g then return 0,50 end
local ck=o.getFame(f)local ff=((c.edu or 1)-1)*5
local e_=(c.stats and c.stats[5]or 5)*2
local fv=K(D.craftLevel(c,16)*0.28)local f8=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or o.campPts or 0)
local c3=0
for T,h in ipairs(ao.contacts)do if h.cid==f and(h.trust or 0)>=50 then c3=c3+1 end end
local d4=C(r(ck*0.4+ff+e_+fv+F(5,c3)*3+f8),5,96)local d5=C(g.support or 52,42,74)
return r(d4*100/l(1,d4+d5)),d5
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
c.energy=l(0,c.energy-10)local a6=4+K((c.stats and c.stats[5]or 5)*0.6)
D.gainCraft(c,16,2)local dk=o.addFame(f,a6)o.lastActionMsg=b(false,'Spoke at square! Fame: ')..dk..'/100.'a.log(b(false,'Politics'),o.lastActionMsg)return true
end)end
end,
[41]=function(m,D,b,o,a,i)
return function(f)
local c=a.person;local g=i.Cities()[f]local L=18+(g and g.class or 1)*8
if c.cash<L then return false,b(false,'Campaign costs ')..a.dollars(L)end
if(a.elapsed or 0)-o.lastAdsDay<3 then return false,b(false,'Leaflets are still up — next batch in a couple of days.')end
return m.tx(function()o.lastAdsDay=a.elapsed or 0
c.cash=c.cash-L
local dk=o.addFame(f,12)D.gainCraft(c,16,3)o.lastActionMsg=b(false,'Published campaign ads! Fame: ')..dk..'/100.'
a.log(b(false,'Politics'),o.lastActionMsg)return true
end)end
end,
[42]=function(m,b,o,a,i,C,aR)
return function(f,cJ)local c=a.person;local g=i.Cities()[f]if not c or not g or g.ghost then return false end
if(c.edu or 1)<2 then return false,b(false,'Need school certificate (2/4)')end
if not cJ and o.getFame(f)<25 then return false,b(false,'Need 25/100 town fame')end
if o.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if not cJ and(a.elapsed or 0)-o.lastRunDay<182 then
return false,b(false,'Next election in ')..(182-(a.elapsed or 0)+o.lastRunDay)..b(false,' days')end
if not cJ and c.cash<25 then return false,b(false,'Registration fee $25')end
return m.tx(function()if not cJ then c.cash=c.cash-25 end
o.lastRunDay=a.elapsed or 0
local cF=o.pollSupport(f)local gx=aR(f*43,(a.elapsed or 0)+811,11)-6
local cl=C(cF+gx,8,94)if cl>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.ensureCityGov(f)
o.mayorCid=f
o.termWeeksLeft=52
o.approval[f]=C(cl+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b(false,'Mayor of ')..i.title(g)o.lastActionMsg=b(false,'ELECTED MAYOR ('..cl..'%)!')
a.log(b(false,'Election'),o.lastActionMsg)return true
else
o.addFame(f,5)o.lastActionMsg=b(false,'Got '..cl..'% (need 51%).')a.log(b(false,'Election'),o.lastActionMsg)
return false,o.lastActionMsg
end
end)end
end,
[43]=function(m,b,o,a,C)
return function(f,ce)if o.mayorCid~=f then return false end
o.ensureCityGov(f)if o.lastDecree.tax==(a.elapsed or 0)then return false,b(false,'Taxes change at most once a day.')end
local eh=o.cityTax[f]local dj=C(eh+ce,4,20)if dj==eh then return false end
return m.tx(function()o.cityTax[f]=dj
o.lastDecree.tax=a.elapsed or 0
local eK=ce>0 and(-ce*2)or(-ce)o.changeApproval(f,eK)
o.lastActionMsg=b(false,'Local tax set to '..dj..'% (approval '..o.approval[f]..'%).')a.log(b(false,'Mayor'),o.lastActionMsg)return true
end)end
end,
[44]=function(m,_,b,o,a,i,F)
return function(f,aw)local g=i.Cities()[f]if o.mayorCid~=f or not g then return false end
local T,b8=o.ensureCityGov(f)local L=o.big(f,aw=='care'and 220 or aw=='edu'and 250 or 190)if b8<L then
return false,b(false,'City treasury lacks funds (need '..a.dollars(L)..', have '..a.dollars(b8)..')!')end
if(a.elapsed or 0)-(o.lastDecree[aw]or-99)<14 then
return false,b(false,'Work is under way. Next order in two weeks.')end
return m.tx(function()o.treasury[f]=b8-L
o.lastDecree[aw]=a.elapsed or 0
local q=o.acts[f]or{};o.acts[f]=q
local cV=q[aw]and q[aw][1]or 0
q[aw]={F(4,cV+2),26}_.refresh()local k,dp=g.d,aw=='care'and 5 or aw=='clean'and 4 or aw=='safe'and-2 or 6
o.changeApproval(f,dp)local gI=aw=='care'and b(false,'Hospitals: care ')..k.care..'/10'
or aw=='clean'and b(false,'Water and streets: ')..k.clean..'/10'or aw=='safe'and b(false,'Patrols: safety ')..k.safe..'/10'or b(false,'Schools and university funded')o.lastActionMsg=gI..' · -'..a.dollars(L)..b(false,' treasury · approval ')..(dp>0 and'+'or'')..dp..'%'
a.log(b(false,'Mayor'),o.lastActionMsg)return true
end)end
end,
[45]=function(m,_,b,o,a,i,l)
return function()
local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if not f or not g or g.ghost then a.screen=f and'place'or'map';return end
local c9=(o.mayorCid==f)local co=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==f and a.Jobs.current.craftId==16)
if c9 and m.screens.mayor_office then a.screen='mayor_office';return end
local ck=o.getFame(f)local eo=o.pollSupport(f)a.header(c9 and b(false,'Mayor office')or b(false,'Town Hall'),i.title(g))local e=72
if c9 or co then
local bH,b8,eL=o.ensureCityGov(f)local bE,bu,ef=o.cityBudgetNumbers(f)a.card(8,e,464,134)a.bold(16,e+8,b(false,'Treasury ')..a.dollars(b8)..b(false,' · weekly ')..(ef>=0 and'+'or'')..a.dollars(ef),444,20)
a.text(16,e+38,b(false,'taxes ')..a.dollars(bE)..b(false,' · spending ')..a.dollars(bu)..b(false,' · tax rate ')..bH..'%',444,17)a.bar(e+64,b(false,'Approval'),eL,100)a.text(16,e+104,b(false,'Care ')..g.d.care..b(false,' · Clean ')..g.d.clean..b(false,' · Safety ')..g.d.safe,444,17)
e=e+142
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
else
a.card(8,e,464,62)a.bold(16,e+8,b(false,'Mayor: ').._.mayor(g),444,20)a.text(16,e+36,b(false,'Only staff and the mayor see the budget.'),444,16)
e=e+70
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
end
a.bar(e+4,ck<0 and b(false,'A bad name')or b(false,'Your fame'),math.abs(ck),100)a.bar(e+40,b(false,'Votes for you'),eo,100)
e=e+84
a.btn(8,e,464,58,b(false,'Speak in the square · 2 h, 10 energy'),function()local x,w=o.giveSpeech(f);a.err=not x and w or nil
end)a.btn(8,e+66,464,58,b(false,'Leaflets and press · $')..(18+g.class*8)..b(false,' · +12 fame'),function()
local x,w=o.runCampaignAds(f);a.err=not x and w or nil
end)local bP=a.Mayor and a.Mayor.camp
if bP and bP.cid==f then
a.bold(16,e+136,b(false,'You are a candidate. Days to the vote: ')..l(0,bP.day-(a.elapsed or 0)),448,20)
a.text(16,e+164,b(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,e+132,464,58,b(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(f)),function()
a.confirm(b(false,'Run for mayor?'),b(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..eo..b(false,'%, you need 51%. If you win, you leave your job.'),function()
local x,w=a.Mayor.nominate(f);a.err=not x and w or nil
end,b(false,'Run'))end)end
if not co then a.btn(8,e+198,228,52,b(false,'Vacancies'),function()a.open('jobs',3)end)end
a.btn(co and 8 or 244,e+198,co and 464 or 228,52,b(false,'Give to the town'),function()a.Purse.go('gift')end)
if not(bP and bP.cid==f)then
local Y=e+256
a.bold(16,Y,b(false,'What a candidate needs'),448,18);Y=Y+25
for T,h in ipairs(a.Mayor.checks(f))do if Y<664 then a.text(16,Y,(h[2]and'+ 'or'- ')..h[1],448,17);Y=Y+22 end end
end
a.bottom(a.go('place'))
end
end,
[46]=function(a,i)
return function()local ac={}local bV,bW=i.xy(a.hero)for f,h in ipairs(i.Cities())do
if not h.ghost and h.services and h.services[3]and h.services[3].open>0 then
local bl,am=i.xy(h.cells[1])local aM=math.abs(bV-bl)+math.abs(bW-am)local bv=i.routeSteps(h.cells[1])local L=i.routeCost(h.cells[1])ac[#ac+1]={cid=f,city=h,dist=aM,steps=bv,cost=L,hex=h.cells[1]}end
end
table.sort(ac,function(q,B)return(q.cost or 9999)<(B.cost or 9999)end)
return ac
end
end,
[47]=function(m,t,D,ao,b,a)
return function(f)local c=a.person;local v,W=t.localClinicState(f)if v~='open'then return false,W end
local aO=6+(c.illness or 0)*4
if c.cash<aO then return false,b(false,'Visit costs ')..a.dollars(aO)end
if t.visitDay==a.elapsed then return false,b(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()t.visitDay=a.elapsed
c.cash=c.cash-aO
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
D.heal(c,12)t.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=f,}ao.record(f,'clinic',b(false,'Visit $')..aO,b(false,'clinic'),true)return true
end)end
end,
[48]=function(m,t,D,b,a)
return function(f)local c=a.person;local v,W=t.localClinicState(f)if v~='open'then return false,W end
if(a.elapsed or 0)-t.charityDay<7 then return false,b(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return m.tx(function()t.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
D.heal(c,5)t.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=f}
return true
end)end
end,
[49]=function(b,a,i)
return function(f,fo)local c=a.person;local g=i.Cities()[f]if not g or g.ghost then return nil end
local aP=fo or((c and c.edu or 1)+1)if aP>4 then return nil end
if aP==2 then
if(g.services and g.services[1]and g.services[1].open>0)or(g.class or 1)>=2 and not a.Works.lacks(f,1)then
return{targetEdu=2,name=b(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif aP==3 then
if(g.class or 1)>=2 then
return{targetEdu=3,name=b(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(g.services and g.services[10]and g.services[10].open>0)then
return{targetEdu=3,name=b(false,'Correspondence college'),classes=14,fee=46}end
elseif aP==4 then
if g.services and g.services[2]and g.services[2].open>0 then
return{targetEdu=4,name=b(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(g.power or 0)>=65 and(g.class or 1)>=2 then
return{targetEdu=4,name=b(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
end,
[50]=function(_,t,a,i,l)
return function(fV)local ac={}local bV,bW=i.xy(a.hero)local e5=i.S(a.hero)for f,h in ipairs(i.Cities())do
if f~=e5 and not h.ghost then
local ab=t.availableCourse(f,fV)if ab then
local bl,am=i.xy(h.cells[1])
local dV=math.abs(bV-bl)+math.abs(bW-am)local bv=i.routeSteps(h.cells[1])local L=i.routeCost(h.cells[1])local cm=(h.services and h.services[2]and h.services[2].open>0)and true or false
local aJ=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(h))or 8
local an=_ and _.econState and _.econState(h)ac[#ac+1]={cid=f,city=h,hex=h.cells[1],distKm=l(5,dV*5),steps=bv,sortKey=(L or(dV*12))-(cm and 8 or 0),crs=ab,hasUni=cm,wkRent=aJ,econTag=an and an.tag or'',}end
end
end
table.sort(ac,function(q,B)return q.sortKey<B.sortKey end)return ac
end
end,
[51]=function(m,t,b,a,i,l)
return function(ab,b6)local c=a.person
if not ab or t.course then return false end
if b6 then
if not(a.Jobs and a.Jobs.current)then return false,b(false,'Employer required')end
elseif c.cash<ab.fee then
return false,b(false,'Tuition needed: ')..a.dollars(ab.fee)end
return m.tx(function()if not b6 then c.cash=c.cash-ab.fee end
local fF=l(0,(c.stats and c.stats[4]or 5)-5)local f_=l(4,ab.classes-fF)
t.course={targetEdu=ab.targetEdu,cid=i.S(a.hero)or 1,name=ab.name,classesNeed=f_,classesDone=0,missed=0,sponsored=b6 and true or false,bondWeeks=b6 and 8 or 0,fee=ab.fee,}if b6 then t.bond={weeks=8,fee=ab.fee}end
return true
end)end
end,
[52]=function(m,a,l,F,bF)
return function(X,bh)local c=a.person
if X then bh=F(bh,bF((X.principal or 0)+(X.accruedInt or 0)))end
if not X or not c or bh<=0 or c.cash<math.ceil(bh)then return false end
return m.tx(function()local eY=math.ceil(bh)c.cash=c.cash-eY
local el=F(X.accruedInt or 0,bh)
X.accruedInt=bF((X.accruedInt or 0)-el)local f9=bF(bh-el)X.principal=l(0,bF(X.principal-f9))X.stage=0
X.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[53]=function(t,a,K,l)
return function()local bX=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bX=bX+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal then bX=bX+l(0,d.lastProfit or 0)end end
local al=K(bX*8/10)*10
for T,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal and d.cond>0 then al=al+K(a.Biz.liquidationValue(d)/20)*10 end end
for T,ay in ipairs(t.loans)do if ay.kind=='biz'then al=al-ay.principal end end
al=l(0,K(al/10)*10)if a.person.traits and a.person.traits.record then al=K(al/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then al=l(1000,al)end
return al
end
end,
[54]=function(t,a,i,l)
return function(L,cR)local ah,Q,a_=t.finance(L)local c=a.person
if not ah or c.cash<ah then return false,a_ end
c.cash=c.cash+Q
local x,as=cR()if not x then c.cash=c.cash-Q;return false,as end
local y=1
for u=#t.loans,1,-1 do if t.loans[u].principal<=0 then table.remove(t.loans,u)end end
for T,ay in ipairs(t.loans)do y=l(y,ay.id+1)end
t.loans[#t.loans+1]={id=y,country=i.C(a.hero),principal=Q*1.0,rate=0.08,accruedInt=0.0,weeklyPay=a_,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,as
end
end,
[55]=function(m,t,b,a,i,K,l,bF)
return function(aQ,gl,gG,ag,fy)local c=a.person;local f=i.S(a.hero);local g=i.city(a.hero)if not c or not f or not g or g.ghost then return false,b(false,'Need a town bank')end
local d1=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local fx=a.Items and next(a.Items.ownedHome)~=nil
for u=#t.loans,1,-1 do if t.loans[u].principal<=0 then table.remove(t.loans,u)end end
for T,ay in ipairs(t.loans)do
if ay.kind==(ag or'general')then return false,b(false,'You already have such a loan. Pay it off first.')end
end
if ag=='student'then
if not fy and not d1 then
return false,b(false,'Student loan requires guarantor (trust 60+) or income')
end
elseif not d1 and not fx then
return false,b(false,'Bank requires verified income or owned property')end
if ag~='student'and ag~='family'and aQ>t.creditLimit()then
return false,b(false,'The bank offers at most ')..a.dollars(t.creditLimit())
end
return m.tx(function()local y=1
for T,ay in ipairs(t.loans)do y=l(y,ay.id+1)end
local X={id=y,country=g.country,principal=bF(aQ),rate=gl,accruedInt=0.0,weeklyPay=gG,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=ag or'general',
}t.loans[#t.loans+1]=X
c.cash=c.cash+K(aQ)return true,X
end)end
end,
[56]=function(m,t,ao,b,a,i,C,l)
return function()local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false end
if c.energy<20 then return false,b(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()c.energy=c.energy-10
local a6=12+g.class*8
local bQ=t.arrestChance(g,20)local E=a.rollHero(100)if E<=bQ then
t.openCase(f,b(false,'Theft'),a6*2,14,3)for T,h in ipairs(ao.contacts)do if h.cid==f then h.trust=l(0,h.trust-18)end end
return false,b(false,'Detained! Court hearing scheduled in 3 days.')else
c.cash=c.cash+a6
c.stress=C((c.stress or 0)+8,0,100)return true,b(false,'Stolen $')..a6
end
end)end
end,
[57]=function(m,t,D,b,a,i,l)
return function()local c=a.person;local f=i.S(a.hero)a.header(b(false,'Getting treated'),b(false,'Health ')..c.health..'/100 · '..D.illName(c.illness)..(t.recovery and(b(false,' · recovering, ')..t.recovery.daysLeft..b(false,' d'))or''))
local e=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,e,464,56,b(false,'Take your medicine (have ')..c.meds..')',function()m.tx(function()c.meds=c.meds-1;c.illness=l(0,c.illness-1);D.heal(c,6)end)end)e=e+64
end
if f then
local v,W=t.localClinicState(f)a.bold(16,e+4,i.title(i.Cities()[f])..': '..W,448,18)e=e+34
if v=='open'then
local aO=6+(c.illness or 0)*4
a.btn(8,e,228,60,b(false,'See a doctor · 2 h · $')..aO,function()local x,w=t.visitClinic(f);a.err=x and b(false,'The doctor examined you and prescribed treatment.')or w
end)a.btn(244,e,228,60,b(false,'Free queue · 5 h'),function()local x,w=t.charityVisit(f);a.err=x and b(false,'You were seen for free. Recovery will be slower.')or w
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b(false,'Other hospitals nearby'),448,18)e=e+36
local cq=t.findNearestClinics()local Q=0
for T,O in ipairs(cq)do
if O.cid~=f and Q<4 and e+76<=684 then
Q=Q+1
local fh=O.cost and D.stepEnergy(c,O.cost)or 999
local cX=(c.illness or 0)>=2 or c.health<=35 or fh>c.energy
a.card(8,e,464,72)a.bold(16,e+8,i.title(O.city),310,19)a.text(16,e+38,(O.steps and(b(false,'on foot, steps: ')..O.steps)or b(false,'by transport only'))..(cX and b(false,' · walking is risky')or''),316,17)
a.btn(334,e+10,130,52,cX and b(false,'Tickets')or b(false,'Route'),function()a.sel=O.hex
if cX and f then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if Q==0 then a.text(16,e,b(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(f and'place'or'hero'))end
end,
[58]=function(m,t,D,ao,b,a,i,K,fw,l,F,gb)
return function(cy)local c=a.person;local f=i.S(a.hero);local g=i.city(a.hero)if f and g and g.ghost then f=nil end
a.header(cy==1 and b(false,'Study')or cy==2 and b(false,'Bank')or b(false,'Court and law'),f and i.title(g)or nil)
if cy==1 then
local fZ=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,b(false,'Education: ')..fZ[c.edu or 1]..' ('..(c.edu or 1)..b(false,' of 4) · intellect ')..(c.stats and c.stats[4]or 5),448,18)
local e=106
if t.course then
local h=t.course
local bO=i.Cities()[h.cid]local et=(f==h.cid)a.bold(16,e,h.name..(bO and(' · '..i.title(bO))or''),448,19)a.bar(e+30,b(false,'Lessons'),h.classesDone,h.classesNeed)e=a.wrap(et and b(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..h.missed..'.'
or b(false,'You left the study town: classes are missed. Missed: ')..h.missed..'.',e+72,444,24)+8
if et then
a.btn(8,e,464,58,b(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if t.lastSelfStudyDay==a.elapsed then a.err=b(false,'You have already studied today.');return end
if c.energy<24 then a.err=b(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
t.lastSelfStudyDay=a.elapsed or 0
c.energy=l(0,c.energy-16)h.classesDone=h.classesDone+1
if h.classesDone>=h.classesNeed then fw(h)end
end)elseif f and t.availableCourse(f,h.targetEdu)then
a.btn(8,e,464,58,b(false,'Transfer here · $12'),function()
if c.cash<12 then a.err=b(false,'You need $12.');return end
m.tx(function()c.cash=c.cash-12;h.cid=f end)end)elseif bO then
a.btn(8,e,464,58,b(false,'Way back: ')..i.title(bO),function()a.sel=bO.cells[1];a.screen='trip'end)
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
local aP=(c.edu or 1)+1
local ab=f and t.availableCourse(f,aP)if ab then
a.bold(16,e,ab.name,448,20)e=a.wrap(b(false,'Lessons: ')..ab.classes..b(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),e+30,444,24)+8
a.btn(8,e,464,60,b(false,'Enroll and pay · $')..ab.fee,function()local x,w=t.enroll(ab,false);a.err=not x and w or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b(false,'Let the employer pay · 8 weeks bond'),function()
local x,w=t.enroll(ab,true);a.err=not x and w or nil
end)e=e+68
end
elseif f then
e=a.wrap((aP==4 and b(false,'A university')or aP==3 and b(false,'A college')or b(false,'A school'))..b(false,' is not available here.'),e,444,26)+4
end
local cw=t.findNearestSchools(ab and 4 or aP)if not(ab and aP==4)and#cw>0 then
a.bold(16,e+6,ab and b(false,'Where the university is:')or b(false,'Nearest towns that teach it:'),448,18)
e=e+34
for M=1,F(4,#cw)do
if e+72<=772 then
local R=cw[M]a.card(8,e,464,70)a.bold(16,e+8,i.title(R.city)..' · ~'..R.distKm..b(false,' km'),320,19)a.text(16,e+38,b(false,'fee $')..R.crs.fee..b(false,' · room $')..R.wkRent..b(false,'/wk · ')..R.econTag,320,17)
a.btn(340,e+9,124,52,b(false,'Route'),function()a.sel=R.hex;a.screen='trip'end)e=e+78
end
end
elseif not ab and#cw==0 then
a.wrap(b(false,'Nobody teaches it nearby. Try later: schools open and close.'),e+8,444,24)
end
end
elseif cy==2 then
local e=74
local dK=false
for T,X in ipairs(t.loans)do
if X.principal>0 and e<480 then
dK=true
local b7=X.principal+X.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(X.kind=='family'and b(false,'Family debt')or X.kind=='student'and b(false,'Student loan')or X.kind=='biz'and b(false,'Business loan')or b(false,'Loan'))..' · '..(b7<10000 and string.format('$%.2f',b7)or a.dollars(math.ceil(b7))),444,20)
local gw=({[0]=b(false,'on time'),b(false,'overdue'),b(false,'second notice'),b(false,'wage garnishment'),b(false,'court order')})[F(4,X.stage or 0)]a.text(16,e+34,gb(X.rate)..b(false,' a year · ')..a.money(X.weeklyPay)..b(false,'/wk · ')..gw,444,17)
a.btn(14,e+60,224,46,b(false,'Pay ')..a.money(l(25,X.weeklyPay*4)),function()if not t.payLoan(X,l(25,X.weeklyPay*4))then a.err=b(false,'Not enough money.')end
end)a.btn(242,e+60,224,46,b(false,'Pay off'),function()
if not t.payLoan(X,b7)then a.err=b(false,'You need ')..a.dollars(math.ceil(b7))end
end)e=e+120
end
end
if not dK then a.text(16,e+4,b(false,'You have no loans.'),448,18);e=e+32 end
if f then
local al=t.creditLimit()e=a.wrap(al>0 and b(false,'The bank offers up to ')..a.dollars(al)..b(false,' at 10.4% a year.')
or b(false,'Without a job, business or house only a student loan is possible.'),e+4,444,24)+8
local G=8
local function dq(Q)local R=10;while Q/R>=100 do R=R*10 end;return K(Q/R)*R end
for T,I in ipairs(al>4000 and{dq(al/4),dq(al/2),dq(al)}or{100,400,1000})do
if I<=al then
a.btn(G,e,149,60,a.money(I),function()local a_=math.ceil(I*(I>4000 and 0.01 or 0.025))a.confirm(b(false,'Take a loan of ')..a.dollars(I)..'?',b(false,'Payment ')..a.dollars(a_)..b(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local x,w=t.takeLoan(I,0.104,a_,'general',false);a.err=not x and w or nil
end,b(false,'Take it'))end)G=G+157
end
end
if G>8 then e=e+70 end
a.btn(8,e,464,60,b(false,'Student loan $120 · 7.5% · $8 a week'),function()
local a5=false
for T,h in ipairs(ao.contacts)do if(h.trust or 0)>=60 then a5=true end end
local x,w=t.takeLoan(120,0.075,8,'student',a5);a.err=not x and w or nil
end)else
a.text(16,e+8,b(false,'Banks are only in towns.'),448,18)end
else
local cp=t.countryLaw(i.C(a.hero))local e=76
a.btn(284,68,188,44,b(false,'The code'),a.go('law_code'))a.bold(16,e,i.title(i.Countries()[i.C(a.hero)]or{})or'',260,20)e=a.wrap((cp.betRule==0 and b(false,'Betting is allowed. ')or cp.betRule==1 and b(false,'Betting needs a licence. ')or b(false,'Betting is banned. '))
..(cp.debtArrest and b(false,'Debtors may be jailed for a week. ')or b(false,'No jail for debts. '))..(cp.courtIndep>=7 and b(false,'Courts are independent and a lawyer often helps.')or b(false,'Courts are not independent; a lawyer helps little.')),e+38,444,24)+10
if t.legalCase then
local fH=t.legalCase
e=a.Code.card(fH,e)end
if f then
a.btn(8,e,464,60,b(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(f and'place'or'deals'))end
end,
[59]=function(j,b,i,F)
return function(f,af)local h=i.Cities()[f]if not h or h.ghost then return false,nil end
local B=j.branchDef(af)if h.now>0 and h.items then
for u=1,F(3,#h.items)do
local a5=h.items[u]if B[9][a5]then return true,i.goods(a5)end
end
end
local O=h.cells[1]
if af==1 and i.oreAt(O)then return true,b(false,'Local ore')end
if af==2 and(i.B(O)==3 or i.farmAt(O))then return true,b(false,'Local hides & cotton')end
if af==3 and i.B(O)==1 then return true,b(false,'Local timber')end
if af==4 and(i.farmAt(O)or i.B(O)==2)then return true,b(false,'Local farms')end
return false,nil
end
end,
[60]=function(j,i)
return function(f,af)local fM,fL=j.cityProducesBranch(f,af)local dN,dO,cO=nil,nil,999
local dP=i.Cities()[f]if dP then
local dD,dF=i.xy(dP.cells[1])for dh,cv in ipairs(i.Cities())do
if dh~=f and not cv.ghost then
local x,fu=j.cityProducesBranch(dh,af)if x then
local dE,dG=i.xy(cv.cells[1])local k=math.abs(dD-dE)+math.abs(dF-dG)
if k<cO then cO,dN,dO=k,dh,fu end
end
end
end
end
return{localOk=fM,localGood=fL,neighborCid=dN,neighborGood=dO,neighborDist=cO}end
end,
[61]=function(j,aB,b,aK,dI,a,i,l,r)
return function(d)local k=aB[d.fmt]or aB[1]if d.illegal then return d.unitCost,d.delivery,b(false,'Shadow channels')end
if(d.supplyMode or 0)==0 then return d.unitCost,d.delivery,b(false,'Standard wholesale')end
local cu=(d.mgrTier and aK[d.mgrTier])and aK[d.mgrTier][6]or 1.0
local az=j.scanSupplyChain(d.cid,d.prof or 1)if d.supplyMode==1 then
if az.localOk then
return l(1,r(k[7]*0.75*cu*10)/10),0,b(false,'Local raw (-25%)')else
return l(1,r(k[7]*1.12*cu*10)/10),d.delivery,b(false,'Middlemen (+12%)')end
else
if az.neighborCid then
local cv=i.Cities()[az.neighborCid]
local fz=a.Transit and#a.Transit.vehicles>0
local e7=fz and l(2,r(az.neighborDist*0.6*dI[d.fmt]))or l(5,r(az.neighborDist*1.3*dI[d.fmt]))return l(1,r(k[7]*0.72*cu*10)/10),e7,b(false,'From ')..i.title(cv)
else
return l(1,r(k[7]*1.08*cu*10)/10),d.delivery,b(false,'Distant supply')end
end
end
end,
[62]=function(m,j,aB,b,a,i,C,l,r)
return function(f,au,fE,e6,fp,cQ)
local c=a.person;local g=i.Cities()[f];local k=aB[au]if not c or not g or g.ghost or not k then return false,b(false,'Unavailable')end
local d6=fE or 0
local dz=k[4]+d6
if c.cash<dz then return false,b(false,'Need ')..a.dollars(dz)end
local eV=i.Countries()[g.country].rate or 5
local c7=k[13]and not fp
local af=cQ or j.chosenBranch or 1
return m.tx(function()c.cash=c.cash-dz
local y=j.nextId;j.nextId=j.nextId+1
local az=j.scanSupplyChain(f,af)
local eS=cQ==nil and 0 or((not az.localOk and az.neighborCid)and 2 or 1)local b0=e6 or((c7 or au==9 or au<=2)and b(k[2],k[3])or(b(k[2],k[3])..' · '..j.branchName(af)))local d={id=y,cid=f,fmt=au,prof=af,name=b0,cash=d6,stock=0,
unitCost=k[7],sellPrice=k[8],priceMode=2,supplyMode=eS,rent=k[9],delivery=k[10],upkeep=k[11],taxPct=c7 and 0 or C(r(eV*0.25),3,12),workers=cQ==nil and k[12]or l(1,k[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=j.start(au),conserved=false,cond=9,level=1,illegal=c7,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}j.firms[#j.firms+1]=d
j.selIdx=#j.firms
if a.log then a.log(b(false,'Business'),b(false,'Opened '..b0))end
return true,d
end)end
end,
[63]=function(m,j,_,aB,eE,b,a,i,l,r)
return function(f,u,bI,eM)local c=a.person;local g=i.Cities()[f]if not c or not g or g.ghost or not g.business or not g.business[u]then return false,b(false,'Unavailable')end
for T,c0 in ipairs(j.firms)do
if c0.cid==f and c0.acqK==u and c0.acqU==bI then return false,b(false,'Already owned')end
end
local T,T,T,dT,e1=_.company(g,u,bI)local au=u==13 and 5 or 2
local k=aB[au]local cL=eM or r(k[4]*(e1 and 0.55 or 1.15)*l(2,dT)/8)if c.cash<cL then return false,b(false,'Asking price: ')..a.dollars(cL)end
local fa=(u==13 and g.items and eE[g.items[1]])or j.chosenBranch or 1
return m.tx(function()c.cash=c.cash-cL
local y=j.nextId;j.nextId=j.nextId+1
local b0=u==13 and(b(false,'Plant "')..i.product(g,1)..'»')or select(2,_.shopProfile(g,bI))
local d={id=y,cid=f,fmt=au,prof=fa,name=b0,cash=j.start(au),stock=r(k[5]*k[6]*0.3),unitCost=k[7],sellPrice=k[8],priceMode=2,supplyMode=1,rent=0,delivery=k[10],upkeep=k[11],taxPct=5,workers=k[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=j.start(au),conserved=false,cond=l(3,dT),level=1,illegal=false,acqK=u,acqU=bI,lastSales=0,lastProfit=0,lastEvent='',}j.firms[#j.firms+1]=d
j.selIdx=#j.firms
if a.Town then a.Town.touch();a.Town.settle(f)end
if a.log then a.log(b(false,'Acquisition'),b(false,'Bought '..b0))end
return true,d
end)end
end,
[64]=function(m,j,b,a,bi,F)
return function(d)local c=a.person
if not d or d.cond<=0 then return false,b(false,'Enterprise closed')end
if(d.level or 1)>=5 then return false,b(false,'Max level 5 reached!')end
local L=j.upgradeCost(d)
if c.cash<L then return false,b(false,'Upgrade costs ')..a.dollars(L)end
local f0=j.nextWorkshopProduct(d)return m.tx(function()c.cash=c.cash-L
if bi(d)then a.Plant.grow(d)else d.level=(d.level or 1)+1 end
d.cond=F(10,(d.cond or 8)+2)
d.lastEvent=(d.level<=3 and not d.illegal)and b(false,'Opened Workshop #'..d.level..': '..f0..'!')or b(false,'Expanded capacity (Lv.'..d.level..')!')if a.log then a.log(b(false,'Expansion'),d.name..' — '..d.lastEvent)end
return true
end)end
end,
[65]=function(m,j,b,a,C,l)
return function(cn)local d=j.firms[cn];local c=a.person
if not d or not c then return false end
local aI=j.liquidationValue(d)return m.tx(function()c.cash=c.cash+aI
if a.Under and a.Under.bookie and a.Under.bookie.cid==d.cid and d.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b(false,'Business Sold'),b(false,'Sold '..d.name..' (+$'..aI..').'))end
table.remove(j.firms,cn)j.selIdx=C(j.selIdx,1,l(1,#j.firms))
return true,aI
end)end
end,
[66]=function(j,aK,a,eU,bi,r)
return function(d,aj)if a.jailed and a.jailed()then return false end
if j.pendingEvent or d.illegal or j.retail(d)or d.conserved then return false end
local fT=(d.mgrTier and aK[d.mgrTier])and aK[d.mgrTier][9]or 1.0
local bQ=r(14*fT*(bi(d)and a.Plant.stats(d).calm or 1))if a.rollHero(100)>bQ then return false end
local ag=a.rollHero(3)j.pendingEvent=eU(d,ag)j.pendingEvent.kind=ag
if aj then aj.stopReason=j.pendingEvent.title end
return true
end
end,
[67]=function(m,j,b,a,l)
return function(d,ag)local n=j.size(d)local c=a.person
if ag==1 then
return{firmId=d.id,title=b(false,'Factory Emergency · Machine Injury!'),desc=b(false,
'At "'..d.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),opts={{b(false,'Pay clinic, family aid & safety guards (-$'.. 85*n..')'),function()
m.tx(function()j.payFrom(d,85*n)d.lastEvent=b(false,'Paid medical care & safety guards')a.log(b(false,'Emergency'),d.name..': '..d.lastEvent)j.pendingEvent=nil
end)end},{b(false,'Blame the worker (-$'.. 15*n..', inspection & court risk!)'),function()
m.tx(function()j.payFrom(d,15*n);d.cond=l(1,d.cond-1)d.lastEvent=b(false,'Workers angry over injury handling!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(d.cid,b(false,'Workplace safety violation'),180*n,14,4)
end
a.log(b(false,'Scandal'),d.name..b(false,': a complaint to the inspectors after the injury!'))j.pendingEvent=nil
end)end},}}elseif ag==2 then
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
return function(d,f4)local c=a.person
if f4 then return m.tx(function()d.conserved=true;d.rest=0;d.lastEvent=b(false,'Mothballed: no costs.');return true end)end
if d.cond<2 then return false,b(false,'Repair first: the equipment is wrecked.')end
local h=j.reopen(d)if c.cash<h then return false,b(false,'You need ')..a.dollars(h)..'.'end
return m.tx(function()c.cash=c.cash-h;d.conserved=false;d.lastEvent=b(false,'Open again.');return true end)
end
end,
[69]=function(j,aB,b,aK,a,i,bi,K,l,fS,F,r)
return function(d,ar,aj)if not d or d.cond<=0 then return 0 end
local g=i.Cities()[d.cid]if not g or g.ghost or d.conserved then
d.rest=(d.rest or 0)+1
if d.rest%4==0 or not g or g.ghost then d.cond=l(0,d.cond-1)end
d.lastSales=0;d.lastProfit=0
return 0
end
local fD=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local fB=i.C(a.hero)~=g.country
if(fD or fB)and not d.hasManager then
local aN=d.rent+d.upkeep+(d.workers or 0)*j.workerWeeklyWage(d)d.cash=d.cash-aN
d.lastSales=0;d.lastProfit=-aN
d.lastEvent=b(false,'Nobody in charge: costs -$')..aN
if aj then aj.bizProfit=(aj.bizProfit or 0)-aN end
if d.cash<-j.debtLimit(d)then j.bankrupt(d,aj)end
return d.lastProfit
end
local k=aB[d.fmt]or aB[1]
local aD=j.optimalStaff(d)local ey=k[6]local v=ar==nil and bi(d)and a.Plant.stats(d)or nil
local dd=v and v.cap or aD*ey
local ei=(not d.hasManager and i.S(a.hero)==d.cid and(d.fmt<=3 or d.fmt==9))and 1 or 0
local ci=F(aD,(d.workers or 0)-(ar==nil and a.Works and a.Works.away(d)or 0)+ei)if ar~=nil and ci==0 then ci=aD end
local bY=v and K(dd*ci/aD)or ci*ey
local ct=1.0
if v then
local fX=(d.hasManager and({2,3,12})[d.mgrTier]or 1)+v.order
if v.teams>fX then ct=0.62 end
elseif ar==nil and(d.level or 1)>=2 and not d.illegal then
local fR=(d.hasManager and d.mgrTier and aK[d.mgrTier])and aK[d.mgrTier][8]or 1
if(d.level or 1)>fR then
ct=0.62
end
end
local aW,bz=d.unitCost,d.delivery
if ar==nil then
aW,bz=j.effectiveSupplyCosts(d)if v then bz=K(bz*v.del)end
if a.Town and a.Town.store(d)then bz=K(bz/2)end
if d.illegal then
local gk=j.raidRiskPct(d)if a.rollHero(100)<=gk then
local eu=l(0,d.cash)d.cash=0;d.stock=0;d.cond=l(0,d.cond-4);d.conserved=true
d.lastSales=0;d.lastProfit=-eu
d.lastEvent=b(false,'POLICE RAID! Seized $'..eu..'!')
a.log(b(false,'Raid'),d.name..': '..d.lastEvent)if a.EduLaw then a.EduLaw.openCase(d.cid,b(false,'Illegal enterprise'),90+(d.level or 1)*30,21,3)end
if aj then aj.stopReason=d.lastEvent end
return d.lastProfit
end
end
if d.hasManager and d.stock<bY and d.cash>=aW*5 then
local di=F(bY-d.stock,K((d.cash*0.72)/aW))if di>0 then
d.cash=d.cash-r(di*aW)d.unitCost=aW
d.stock=d.stock+di
end
end
if ei==1 and a.person and d.stock<bY*0.5 then
local ad=F(bY,K(l(0,d.cash+25)*0.8/l(1,aW)))
if ad>0 then d.cash=d.cash-r(ad*aW);d.unitCost=aW;d.stock=d.stock+ad end
end
fS(d,aj)end
local fj=K(dd*(d.cond/10.0))local gi=(d.fmt>=4 and not d.illegal and not(v and v.power)and((g.power or 70)<40 or a.Works and a.Works.lacks(d.cid,15)))and 0.5 or 1.0
local cs=K(F(d.stock,F(fj,bY))*gi*ct)local a2=1.0
if ar==nil then
if(d.idle or 0)>0 then d.idle=d.idle-1;cs=0 end
if(d.boost or 0)>0 then d.boost=d.boost-1;a2=1.2 end
if a.Events and a.Events.bizMult then a2=a2*a.Events.bizMult(d)end
if v then cs=K(F(cs*v.work,d.stock))end
if d.illegal or j.retail(d)then a2=a2*a.Ward.trade(d)end
if d.deal then a2=a2*d.deal.m;d.deal.w=d.deal.w-1;if d.deal.w<=0 then d.deal=nil end end
d.wear=(d.wear or 0)+(v and v.wear or 1)if d.wear>=13 then d.wear=0;d.cond=l(1,d.cond-1)end
end
local fI=ar~=nil and 0 or v and v.val or(((d.level or 1)-1)*2)local cz=d.priceMode or 2
local ds=ar~=nil and d.sellPrice or((cz==1 and l(aW+0.5,k[8]*0.9)or cz==3 and k[8]*1.2 or k[8])+fI)local gf=cz==1 and 1.28 or cz==3 and 0.74 or 1.0
local fU=(d.hasManager and d.mgrTier and aK[d.mgrTier])and aK[d.mgrTier][7]or 1.0
local cr=1.0
if ar==nil then
local fN=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[d.cid])or 10
local gB=fN>14 and 0.82 or 1.0
local ed=a.rollHero(100)cr=(ed<=20 and 0.50 or ed>=82 and 1.25 or 1.0)*gB
end
if ar==nil and a.Rival and not d.illegal then local q,B=a.Rival.mult(d);cr,ds=cr*q,ds*B end
local eR=ar or K((v and v.dem or dd)*cr*gf*fU*a2)
local bc=F(cs,l(0,eR))local dR=r(bc*d.unitCost)d.stock=d.stock-bc
local b4=r(bc*ds)local aS=j.workerWeeklyWage(d)local db=(d.workers or 0)*aS+(d.hasManager and(d.mgrPay or 30)or 0)local gA=d.illegal and 0 or r(b4*(d.taxPct or 5)/100.0)
local e8=bc>0 and(ar~=nil and d.delivery or bz)or 0
local bS=db+d.rent+e8+d.upkeep+gA+(v and v.keep or 0)d.lastTax=nil
if ar==nil and not d.illegal then
local a5,n=b4-dR-bS,j.size(d)local Q=r(l(0,a5-250*n)*0.25+l(0,a5-1000*n)*0.2)
if Q>0 then bS=bS+Q;d.lastTax=Q end
end
d.cash=d.cash+b4-bS
d.lastSales=b4
d.lastProfit=b4-dR-bS
if ar==nil then
if bc==0 and(d.workers or 0)>0 then
d.lastEvent=b(false,'Idle: 0 raw stock, paid -$ '..db..' wages!')
elseif(d.workers or 0)>aD then
d.lastEvent=b(false,'Overstaffed by '..((d.workers or 0)-aD)..'!')elseif(d.level or 1)>=2 and ct<1.0 then
d.lastEvent=b(false,'Need senior manager for '..d.level..' workshops!')
else
d.lastEvent=b(false,'Sold '..bc..' u · Payroll -$'..db)end
end
local cZ=0
if ar==nil and d.autoDiv and d.cash>(d.reserve or j.start(d.fmt))and a.person then
cZ=d.cash-(d.reserve or j.start(d.fmt))
d.cash=d.reserve or j.start(d.fmt)a.person.cash=a.person.cash+cZ
end
if aj then
aj.bizProfit=(aj.bizProfit or 0)+d.lastProfit
aj.bizDivs=(aj.bizDivs or 0)+cZ
end
if ar==nil and d.cash<-j.debtLimit(d)then
j.bankrupt(d,aj)end
return d.lastProfit
end
end,
[70]=function(m,eD,j,aB,b,eG,eH,a,i,bi,C,K,l,F,r,be)
return function()local f=i.S(a.hero);local g=i.city(a.hero);local c=a.person
if f and g and g.ghost then f=nil end
a.header(b(false,'My business'),b(false,'Wallet ')..a.dollars(c.cash))a.tabs({b(false,'Mine'),b(false,'Open new'),b(false,'Shadow')})if a.filter==1 then
if#j.firms==0 then
a.wrap(b(false,
'You own nothing yet. A market stall for $350 feeds one person and needs no workers. See "Open new".'),216,444,26)else
j.selIdx=C(j.selIdx,1,#j.firms)local d=j.firms[j.selIdx]local dA=j.effectiveSupplyCosts(d)local aD=j.optimalStaff(d)
local aS=j.workerWeeklyWage(d)local ga=(d.workers or 0)*aS+(d.hasManager and(d.mgrPay or 0)or 0)local ft=i.Cities()[d.cid]a.card(8,206,464,152)a.bold(16,212,d.name,#j.firms>1 and 330 or 444,20)if#j.firms>1 then
a.btn(358,210,106,40,j.selIdx..' / '..#j.firms..' ›',function()j.selIdx=(j.selIdx%#j.firms)+1 end)
end
a.text(16,240,i.title(ft)..' · '..j.activeProductsLine(d),336,17)a.text(16,264,b(false,'Cash ')..a.dollars(d.cash)..b(false,' · raw ')..d.stock..b(false,' · last week ')..a.dollars(d.lastProfit),444,18)a.text(16,290,b(false,'Workers ')..(d.workers or 0)..b(false,' of ')..aD..(a.Works.away(d)>0 and b(false,' (on site ')..a.Works.away(d)..')'or'')..b(false,' · wages ')..a.dollars(ga)..b(false,' · gear ')..d.cond..'/10',444,18)
a.wrap(d.conserved and d.cond>0 and b(false,'Closed, not working.')or d.lastEvent~=''and d.lastEvent or b(false,'Results come on Monday.'),316,444,19,2)if d.cond>0 and d.conserved then
a.btn(8,368,464,60,b(false,'Reopen · ')..a.dollars(j.reopen(d)),be(function()return j.setConserved(d,false)end))
a.btn(8,436,464,60,b(false,'Repair · ')..a.dollars(j.repairCost(d)),be(function()return j.repair(d)end))a.btn(8,504,464,60,b(false,'Cash and sale'),a.go('biz_cash'))elseif d.cond>0 then
local aq=aD>=100 and 20 or aD>=20 and 5 or 1
a.btn(8,364,228,50,aq>1 and b(false,'Fire: ')..aq or b(false,'Fire a worker'),function()if(d.workers or 0)>0 then m.tx(function()d.workers=l(0,d.workers-aq)end)end
end)a.btn(244,364,228,50,(aq>1 and b(false,'Hire: ')..aq or b(false,'Hire'))..' · '..a.dollars(aS*aq)..b(false,'/wk'),function()
if(d.workers or 0)>=aD then a.err=b(false,'No more places: an extra worker would be paid for nothing.');return end
m.tx(function()d.workers=F(aD,(d.workers or 0)+aq)end)end)local d9=j.weekNeed(d)-(d.stock or 0)
local ad=d9>0 and l(5,F(d9,K(l(0,d.cash-1)/dA)))or 0
a.btn(8,419,228,50,ad>0 and b(false,'Raw: ')..ad..' · '..a.dollars(r(ad*dA))or b(false,'Raw stock for a week'),be(function()if ad<=0 then return true end;return j.buyBatch(d,ad)end))
a.btn(244,419,228,50,d.illegal and b(false,'Raid risk ')..j.raidRiskPct(d)..'% ›'or(d.supplyMode==1 and b(false,'Raw: local')or d.supplyMode==2 and b(false,'Raw: imported')or b(false,'Raw: wholesale'))..(d.illegal and''or' $'..dA),function()
if d.illegal then a.Ward.risk(d)else m.tx(function()d.supplyMode=(d.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and eH or eG)[d.priceMode or 2],function()m.tx(function()d.priceMode=((d.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,d.hasManager and d.mgrName or b(false,'Hire a manager'),a.go('biz_mgr'))a.btn(8,529,228,50,b(false,'Repair · ')..a.dollars(j.repairCost(d)),be(function()return j.repair(d)end))a.btn(244,529,228,50,b(false,'Cash and sale'),a.go('biz_cash'))
if bi(d)then
a.btn(8,584,464,50,j.retail(d)and b(false,'The building: departments and counters')or b(false,'The building: workshops and equipment'),function()a.Plant.open(d)end)elseif(d.level or 1)<5 then
local gF=j.upgradeCost(d)local ez=((d.level or 1)<3 and not d.illegal and(b(false,'New shop: ')..j.nextWorkshopProduct(d))or b(false,'Expand capacity'))..' · '..a.dollars(gF)a.btn(8,584,464,50,ez,function()a.confirm(b(false,'Expand?'),ez..b(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),be(function()return j.upgradeFirm(d)end),b(false,'Expand'))
end)end
a.btn(8,639,464,50,d.illegal and b(false,'The week is counted on Monday')or a.Rival and a.Rival.button(d)or'',function()if not d.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,b(false,'Sell what is left · ')..a.dollars(j.liquidationValue(d)),function()j.closeAndSellFirm(j.selIdx)end)
end
end
elseif not f then
a.wrap(b(false,'You need to be in a living settlement.'),216,444,26)elseif a.filter==2 then
local af=j.chosenBranch or 1
local gM=j.branchDef(af)local az=j.scanSupplyChain(f,af)
a.btn(8,206,464,56,b(false,'Branch: ')..j.branchName(af)..'  ›',function()j.chosenBranch=(af%#eD)+1 end)local e=a.wrap(b(false,'Raw: ')..j.rawName(af)..'. '..(az.localOk and(b(false,'Found here (')..az.localGood..b(false,'), a quarter cheaper.'))
or az.neighborCid and(b(false,'Bring from ')..i.title(i.Cities()[az.neighborCid])..'.')or b(false,'Imported only, dearer.')),270,444,23,3)+6
for u,M in ipairs({1,2,3,4,9})do
local k=aB[M]local cH=j.start(M)local L=k[4]+cH
local aY=(g.d and g.d.pop or 0)<k[5]*18
a.btn(8,e+(u-1)*60,464,54,b(k[2],k[3])..' · '..a.money(L)..(aY and b(false,' · town too small')or'')..(a.Power.needs(M)and(a.Power.granted(f,M,af)and b(false,' · permitted')or b(false,' · permit needed'))or k[12]>0 and(b(false,' · workers ')..k[12])or b(false,' · no workers')),function()
if aY then a.err=b(false,'There are not enough workers and buyers here. You need a bigger town.');return end
if a.Power.needs(M)then a.Power.pick={f=M};a.screen='permit';return end
if c.cash<L then j.credit(L,b(k[2],k[3]),function()return j.openNew(f,M,cH,nil,false,af)end);return end
a.confirm(b(false,'Open: ')..b(k[2],k[3])..'?',j.branchName(af)..', '..i.title(g)..'. '..b(false,'Price ')..a.dollars(L)..b(false,', of which ')..a.dollars(cH)..b(false,' goes into the till for raw stock and the first wages.'),function()
local x,w=j.openNew(f,M,cH,nil,false,af)if x then a.filter=1 else a.err=w end
end,b(false,'Open'))end)end
e=e+5*60
if g.business and g.business[13]and g.business[13].count>0 and e+54<=686 then
a.btn(8,e,464,54,b(false,'Buy the town plant: ')..i.product(g,1),function()
local em=a.Town.plan(f);for M=1,em.n do local aa=em[M];if aa.t=='obj'and aa.k==13 and aa.u==1 then a.Owner.go(f,M);return end end
a.err=b(false,'The plant is already sold.')end)end
else
local e=a.wrap(b(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for cn,au in ipairs({6,7,8})do
local k=aB[au]a.btn(8,e+(cn-1)*70,464,62,b(k[2],k[3])..' · '..a.dollars(k[4]+j.start(au)),function()
if au==6 and a.Under and a.Under.bookie then a.err=b(false,'You already have an office.');return end
a.Ward.choose(au)end)end
end
a.bottom(a.go(f and'place'or'hero'))end
end,
[71]=function(m,b,a)
return function(L,fY,cR)local c=a.person
local ah,eb,a_=a.EduLaw.finance(L)
if L<3000 or not ah or c.cash<ah then
a.err=b(false,'You are short of ')..a.dollars(L-c.cash)..'.'..(L>=3000 and(ah and b(false,' On credit you need ')..a.dollars(ah)..b(false,' of your own.')or' '..eb)or'');return
end
a.confirm(b(false,'Buy on credit?'),fY..'. '..b(false,'Your own ')..a.money(ah)..b(false,', the bank lends ')..a.money(eb)..b(false,' at 8% a year, payment ')..a.dollars(a_)..b(false,' a week. After four missed payments the bank sells the business.'),function()
m.tx(function()local x,w=a.EduLaw.buyOnCredit(L,cR)if x then a.filter=1;a.navFilter=true;a.screen='business'else a.err=w;return false end
return true
end)end,b(false,'Take it'))end
end,
[72]=function(j,b,a)
return function()local d=j.firms[j.selIdx]
if not d then a.screen='business';return end
a.header(b(false,'Manager'),d.name)local e=a.wrap(b(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local ge={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local gd={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for M,h in ipairs(j.listManagerCandidates(d.cid,d))do
local bM=d.hasManager and d.mgrTier==h.tier
a.card(8,e,464,112)a.bold(16,e+8,h.name,320,20)a.text(16,e+36,h.role..' · $'..h.salary..b(false,'/wk'),320,17)a.wrap((a.ru and ge or gd)[M],e+62,444,20,2)
if bM then a.text(340,e+16,b(false,'hired'),120,18,true)else a.btn(340,e+8,124,46,b(false,'Hire'),function()j.hireManager(d,h);a.screen='business'end)end
e=e+120
end
if d.hasManager then
a.btn(8,e+4,464,58,b(false,'Dismiss the manager'),function()j.hireManager(d,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end,
[73]=function(m,j,b,a,l,r,be)
return function()local d=j.firms[j.selIdx];local c=a.person
if not d or not c then a.screen='business';return end
a.header(b(false,'Firm cash'),d.name)a.bold(16,74,b(false,'Firm ')..a.dollars(d.cash)..b(false,'   you ')..a.dollars(c.cash),448,22)
a.text(16,112,b(false,'Put into the firm'),448,18)a.text(16,206,b(false,'Take for yourself'),448,18)local cP=j.size(d)>=40 and 100 or j.size(d)>=10 and 20 or 1
for M,q in ipairs({50*cP,250*cP,1000*cP})do
local G=8+(M-1)*158
a.btn(G,136,148,56,'+'..a.Purse.short(q),be(function()return j.transferCash(d,q)end))
a.btn(G,230,148,56,'-'..a.Purse.short(q),be(function()return j.transferCash(d,-q)end))end
local dv=l(0,(d.cash or 0)-(d.reserve or j.start(d.fmt)))a.btn(8,296,464,58,b(false,'Take all above the reserve · ')..a.dollars(dv),function()
if dv>0 then j.transferCash(d,-dv)else a.err=b(false,'Nothing above the reserve.')end
end)a.btn(8,362,228,58,b(false,'Reserve: ')..a.Purse.short(d.reserve or j.start(d.fmt))..'  ›',function()local E=d.reserve or j.start(d.fmt)
local Q=j.start(d.fmt)m.tx(function()d.reserve=E<Q and Q or E<Q*2 and Q*2 or E<Q*4 and Q*4 or E<Q*8 and Q*8 or r(Q/2)end)end)a.btn(244,362,228,58,b(false,'Weekly payout: ')..(d.autoDiv and b(false,'on')or b(false,'off')),function()m.tx(function()d.autoDiv=not d.autoDiv end)
end)if d.cond>0 and not d.conserved then
a.btn(8,440,464,58,b(false,'Mothball (no costs, no profit)'),function()j.setConserved(d,true)end)end
local ea=j.liquidationValue(d)a.btn(8,506,464,62,b(false,'Sell the business · ')..a.dollars(ea),function()
a.confirm(b(false,'Sell the business?'),d.name..'. '..b(false,'You will get ')..a.dollars(ea)..b(false,' including the cash. This cannot be undone.'),function()j.closeAndSellFirm(j.selIdx);a.screen='business'
end,b(false,'Sell'))end)a.bottom(a.go('business'))end
end,
[74]=function(m,b,V,a,F)
return function(f,cG,f2,fQ)local c=a.person
if not c or cG<=0 or c.cash<cG then return false,b(false,'Not enough cash')end
if(a.elapsed or 0)<(V.selfBanUntil or 0)then
return false,b(false,'Voluntary self-exclusion active')end
if V.bookie and V.bookie.cid==f then
return false,b(false,'Bookmaker cannot bet in own shop')
end
return m.tx(function()c.cash=c.cash-cG
for u=#V.bets,1,-1 do if V.bets[u].status~='open'then table.remove(V.bets,u)end end
V.betSeq=(V.betSeq or 0)+1
local y=V.betSeq
local B={id=y,cid=f,stake=cG,odds10=f2 or 24,matchDay=fQ or((a.elapsed or 0)+(6-F(5,a.weekday()))),
status='open',}V.bets[#V.bets+1]=B
return true,B
end)end
end,
[75]=function(m,b,V,a,r)
return function(B,fq)local c=a.person
if not B or B.status~='open'or not c then return false end
return m.tx(function()local cB=fq
if not cB then
local E=a.rollHero(100)
cB=E<=6 and'cancel'or E<=42 and'win'or'loss'end
if cB=='cancel'then
c.cash=c.cash+B.stake
B.status='cancelled'V.lastBetMsg=b(false,'Match rained out — $'..B.stake..' stake refunded.')elseif cB=='win'then
local aI=r(B.stake*B.odds10/10.0)c.cash=c.cash+aI
V.betNet4w=(V.betNet4w or 0)+(aI-B.stake)B.status='won'V.lastBetMsg=b(false,'WIN 2:1! Payout +$'..aI..'!')
else
V.betNet4w=(V.betNet4w or 0)-B.stake
B.status='lost'V.lastBetMsg=b(false,'LOSS 0:2! Lost stake -$'..B.stake..'.')end
return true,B.status
end)end
end,
[76]=function(m,b,V,a)
return function(f,bZ,eX)
local c=a.person
local cd=eX or 60
if a.Biz and a.Biz.openNew then
local x,d=a.Biz.openNew(f,6,cd,bZ and b(false,'Licensed Bookie')or b(false,'Shadow Bookie'),bZ)if not x then return false,d end
V.bookie={cid=f,licensed=bZ and true or false,cash=cd,reserved=0,firmId=d.id}
return true
end
local aO=(bZ and 60 or 15)+cd
if not c or c.cash<aO then return false,b(false,'Need ')..a.dollars(aO)end
return m.tx(function()c.cash=c.cash-aO
V.bookie={cid=f,licensed=bZ and true or false,cash=cd,reserved=0}return true
end)end
end,
[77]=function(m,b,V,a)
return function(cC,f7,f,aQ,gK,ek)local c=a.person
if not c or aQ<=0 then return false end
local bM=0
for T,h in ipairs(V.contracts)do
if h.status=='active'then
bM=bM+1
if cC=='borrower'and h.role=='borrower'then return false,b(false,'Repay your current private debt first.')end
end
end
if bM>=3 then return false,b(false,'No more than three contracts at once.')end
if cC=='lender'and c.cash<aQ then return false,b(false,'Not enough cash to lend')end
return m.tx(function()
if cC=='lender'then c.cash=c.cash-aQ else c.cash=c.cash+aQ end
local y=V.nextCid;V.nextCid=V.nextCid+1
local h={id=y,role=cC,party=f7,cid=f,principal=aQ,interestAcc=0,wkFee=gK,dueDay=(a.elapsed or 0)+7,
partyCash=ek~=nil and ek or aQ,status='active',}V.contracts[#V.contracts+1]=h
return true,h
end)end
end,
[78]=function(m,b,a,l,F)
return function(h,aH)local c=a.person
if not h or h.status~='active'or aH<=0 then return false end
if h.role=='lender'then
aH=F(aH,h.partyCash or aH)if aH<=0 then return false,b(false,'Debtor has $0')end
elseif c.cash<aH then
return false,b(false,'Not enough cash')end
return m.tx(function()h.late=0
if h.role=='lender'then
h.partyCash=l(0,(h.partyCash or 0)-aH)c.cash=c.cash+aH
else
c.cash=c.cash-aH
end
local d7=F(h.interestAcc or 0,aH)
h.interestAcc=(h.interestAcc or 0)-d7
local gh=aH-d7
h.principal=l(0,h.principal-gh)if h.principal==0 and h.interestAcc==0 then h.status='closed'end
return true,h.principal
end)end
end}