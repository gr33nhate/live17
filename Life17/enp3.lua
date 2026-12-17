return{[1]=function(a,dI,ca,C,ez)
return function(bn,ca,em)local Q,i,ax,O,S=a.screen,a.center,a.sel,a.hero,a.hitCount
local H=bn[ca]a.screen,a.center,a.sel,a.hero='map',H,H,H
a.follow={path=em and{}or bn,at=ca,key=(em and'p'or'r')..ca..'.'..bn[#bn]}
local y,aj=pcall(function()dI.prepare();if not a.dry then dI.showmap(false)end end)a.screen,a.center,a.sel,a.hero,a.follow,a.hitCount=Q,i,ax,O,nil,S
if not y then error(aj,0)end
if a.dry then error('ready',0)end
local bh,ao=ez(H)local f6=C(bh*80+ao%2*40,200,a.cols*80-240)
ao=C(ao,3,a.rows-4)return function(u)local p,G=ez(u);return 240+p*80+G%2*40-f6,319+(G-ao)*69 end
end
end,
[2]=function(bK,bg,K,fA,bm,l,E,gI)
return function(R,T,z,A,aE,bc,aa)aa=aa or{}local fO,fP=bK(R,A,aE);local de,df=bK(z,A,aE);local eq,er=bK(z,T,aE)local O=bc-aE
local d=aa.fl or 1
local cZ=O/d
local gG=l(2,E(aa.wh or 5,K(cZ*0.5)))if(aa.nl or 0)>0 then for u=0,d-1 do gI(fO,fP,de,df,u*cZ+cZ*0.32,gG,aa.nl,aa.w or 2)end end
if(aa.dark or 3)>0 then fA(de,df,eq,er,eq,er-O,de,df-O,aa.dark or 3)end
bm({R,A,aE,z,A,aE,z,T,aE,z,T,bc,z,A,bc,z,A,aE,z,A,bc,R,A,bc,R,A,aE})bg({R,A,aE,z,A,aE,z,T,aE,z,T,bc,z,A,bc,R,A,bc})end
end,
[3]=function(bg,bm,l,a8)
return function(R,T,z,A,n,D,eM,ar)
local aj=0.035
R,T,z,A=R-aj,T-aj,z+aj,A+aj
ar=ar or 3
if eM=='v'then
local w=(R+z)/2
a8({z,A,n},{z,T,n},{w,T,n+D},{w,A,n+D},l(2,ar-1))bm({R,A,n,z,A,n,w,A,n+D,R,A,n,w,A,n+D,w,T,n+D,z,T,n,z,A,n})bg({R,A,n,z,A,n,z,T,n,w,T,n+D,w,A,n+D})
else
local w=(T+A)/2
a8({R,A,n},{z,A,n},{z,w,n+D},{R,w,n+D},ar+2)a8({z,A,n},{z,T,n},{z,w,n+D},{z,w,n+D},2)bm({z,T,n,z,A,n,z,w,n+D,z,T,n,z,A,n,R,A,n,R,w,n+D,z,w,n+D})bg({R,A,n,z,A,n,z,T,n,z,w,n+D,R,w,n+D})
end
end
end,
[4]=function(bg,bm,a8)
return function(R,T,z,A,n,D,ar)local aj=0.035
R,T,z,A=R-aj,T-aj,z+aj,A+aj
local bu,bv=z-R,A-T
local p,G,i,k
if bu>=bv then p,G,i,k=R+bv/2,T+bv/2,z-bv/2,T+bv/2 else p,G,i,k=R+bu/2,A-bu/2,R+bu/2,T+bu/2 end
ar=ar or 3
local bz,bA={p,G,n+D},{i,k,n+D}if bu>=bv then
a8({R,A,n},{z,A,n},bA,bz,ar+2);a8({z,A,n},{z,T,n},bA,bA,2)bm({R,A,n,z,A,n,z,T,n,i,k,n+D,z,A,n,i,k,n+D,p,G,n+D,R,A,n})bg({R,A,n,z,A,n,z,T,n,i,k,n+D,p,G,n+D})else
a8({R,A,n},{z,A,n},bz,bz,ar+2);a8({z,A,n},{z,T,n},bA,bz,2)
bm({R,A,n,z,A,n,z,T,n,i,k,n+D,p,G,n+D,z,A,n,p,G,n+D,R,A,n})bg({R,A,n,z,A,n,z,T,n,i,k,n+D,p,G,n+D})end
end
end,
[5]=function(eD,bK,K,dd,l,bn)
return function(bH,r,Q,fn)local F,e=bK(bH,r,0)if fn then
local c,dB={},Q*0.36
for ac=0,3 do
local Y=e-Q+Q*0.27*ac
local p=dB*(0.25+ac*0.25)c[#c+1]=F+p*0.45;c[#c+1]=Y;c[#c+1]=F-p;c[#c+1]=Y+Q*0.2;c[#c+1]=F+p;c[#c+1]=Y+Q*0.2
c[#c+1]=F+1;c[#c+1]=Y+Q*0.05;c[#c+1]=F+p*0.8;c[#c+1]=Y+Q*0.13
end
c[#c+1]=F;c[#c+1]=e-2;c[#c+1]=F;c[#c+1]=e
bn(c);dd({F,e-Q,F-dB,e-2,F+dB,e-2})
else
local D=Q*0.36
local ao=e-Q*0.62
local c,w={F,e,F,ao+D},{}for ac=0,9 do
local p=math.pi/2+ac*math.pi*2/9
local N=D*(0.92+(ac*7+K(F))%3*0.1)c[#c+1]=F+N*math.cos(p);c[#c+1]=ao+N*math.sin(p);w[#w+1]=c[#c-1];w[#w+1]=c[#c]end
local ac=1
while ac<D*1.5 do
local Y=ao+D*0.75-ac
local dZ=l(0,D*D-(Y-ao)*(Y-ao))^0.5
local p,G=F+dZ*0.1,F+dZ*0.9
if K(ac/2)%2==1 then p,G=G,p end
c[#c+1]=p;c[#c+1]=Y;c[#c+1]=G;c[#c+1]=Y
ac=ac+2+eD.lod
end
bn(c);dd(w);dd({F-1,e,F+1,e,F+1,ao,F-1,ao})end
end
end,
[6]=function(_,b,a,h)
return function(g,u)local b8=h.Countries()if u==15 then
if(g.startFall or a.year+1)-1<1885 then return b(false,'Steam boiler house')end
if _.nuclear(g)then return b(false,'Nuclear power station')end
for U,H in ipairs(g.cells)do
for k=1,6 do local N=h.near(H,k);if N and h.stream(H,N)then return b(false,'Hydropower station')end end
end
return(a.year<1950 or b8[g.country].fuel)and b(false,'Coal power plant')or b(false,'Gas power plant')end
if u==16 then return b(false,'Water pumping')end
if u==17 then return b(false,'Sewage treatment')end
if u==18 then return(a.year>=1900 and b8[g.country].high>135 and g.class>2)and b(false,'Waste incinerator')or b(false,'Landfill')end
return _.placeName(u)end
end,
[7]=function(b,t)
return function(g)if not g then return{}end
if g.ghost then
local W=b(false,'Streets stand empty, shutters nailed shut.')return{{b(false,'Cleanliness'),W},{b(false,'Health & care'),b(false,'No one left to treat the sick.')},
{b(false,'Comfort'),b(false,'All public utilities have stopped.')},{b(false,'Safety'),b(false,'No patrols; houses stand abandoned.')},}end
local k=g.d
local e_=k.clean>=8 and b(false,'Streets and yards are tidy; water runs steadily.')
or k.clean>=5 and b(false,'Main streets are clean, though water cuts happen in the evening.')or b(false,'Trash piles up by houses and locals complain about unsafe water.')
local gu=(g.risk or 50)>=58 and b(false,'Many people cough in queues. ')or b(false,'Passers-by look healthy. ')local fa=not g.services[3]and b(false,'There is no hospital in this settlement.')
or g.services[3].open==0 and b(false,'The local hospital is closed.')or k.care>=7 and b(false,'Locals praise the doctors; admissions are open.')or b(false,'Doctors see patients, but the queue stretches outside.')
local dK=t((k.clean+k.care+k.safe)/3)local e1=dK>=7 and b(false,'Overall living feels comfortable. ')or dK>=5 and b(false,'Daily life is modest but manageable. ')or b(false,'Life here is rough and services struggle. ')
local gi=(g.power or 0)>=65 and b(false,'Power runs without outages.')or b(false,'Evening outages are common.')local d2=g.services[4]and g.services[4].open>0
local cB
if k.safe>=8 then
cB=d2 and b(false,'A patrol watches the square; evenings are calm.')
or b(false,'Evenings on the streets are quiet and calm.')elseif k.crimes>0 then
cB=(d2 and b(false,'Patrols are rare; ')or b(false,'There is no police post here; '))..b(false,'at the market people warn to watch your pockets.')
else
cB=b(false,'The mood is cautious, though no thefts are reported.')end
return{{b(false,'Cleanliness'),e_},{b(false,'Health & care'),gu..fa},{b(false,'Comfort'),e1..gi},
{b(false,'Safety'),cB},}end
end,
[8]=function(b,a,h,C,E,t)
return function(g)if not g or g.ghost or not g.d then return{}end
local _,k,dw=a.Civic,g.d,g.services or{}local function a7(u)return dw[u]~=nil and dw[u].open>0 end
local function b7(S,p,G,i,aj)return S>=8 and p or S>=6 and G or S>=4 and i or aj end
local ap=_.econState(g)local b0=a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g)or 8
local aO=t((_.meanWeeklyWage(g)or 25)*(ap.mult or 1))local P={}local function aZ(...)local D={...}if a.Story and a.Story.whyTown then D[5]=D[5]..a.Story.whyTown(g.id or h.S(g.cells[1]),D[1])end
P[#P+1]=D
end
aZ('clean',b(false,'Cleanliness'),C(k.clean,1,10),b7(k.clean,b(false,'tidy streets, clean water'),b(false,'mostly clean'),b(false,'rubbish and water cuts'),b(false,'dirty, better boil the water')),
b(false,'Water ')..t(g.water or 0)..b(false,'%, sewage ')..t(g.sewer or 0)..b(false,'%, rubbish removal ')..t(g.waste or 0)..'%.'..((g.now or 0)>=2 and b(false,' Factories smoke.')or''),k.clean<=3 and b(false,'You fall ill noticeably more often.')or b(false,'No harm to your health.'),
{{b(false,'Housing'),'housing'},{b(false,'Town Hall'),'politics'}})local cP=a7(3)and C(k.care,1,10)or E(3,C(k.care,1,10))aZ('care',b(false,'Medicine'),cP,not dw[3]and b(false,'no hospital here')or not a7(3)and b(false,'the hospital is closed')
or b7(cP,b(false,'good doctors, no queues'),b(false,'open every day'),b(false,'queues from dawn'),b(false,'almost never any room')),a7(3)and(b(false,'Doctors in town: ')..(k.doctors or 0)..'.')or b(false,'People go to other towns for treatment.'),
cP<=3 and b(false,'Illness is dangerous here: keep medicine in your bag.')or b(false,'A visit costs from $6; once a week there is a free queue.'),{{b(false,'Clinic'),'clinic'},{b(false,'Buy medicine'),'shop'}})
aZ('safe',b(false,'Safety'),C(k.safe,1,10),b7(k.safe,b(false,'calm evenings'),b(false,'rare thefts'),b(false,'watch your pockets'),b(false,'stay home after dark')),
(a7(4)and b(false,'Police are at work. ')or b(false,'No police. '))..b(false,'Incidents a year: ')..a.num(k.crimes or 0)..'.',k.safe>=7 and b(false,'The law is strict: offenders are almost surely caught.')or b(false,'Raids are rarer, but so is help.'),
{{b(false,'Law and court'),'law',1},{b(false,'Town Hall'),'politics'}})local bl=ap.id=='boom'and 9 or ap.id=='stable'and 7 or ap.id=='stagnant'and 4 or 2
if aO>=40 then bl=bl+1 elseif aO<22 then bl=bl-1 end
bl=C(bl,1,10)aZ('work',b(false,'Work'),bl,a.lower(ap.tag)..b(false,', about $')..aO..b(false,' a week'),
ap.desc,(g.now or 0)>0 and(b(false,'Main industry: ')..h.product(g,1)..'.')or b(false,'No factories: shops, farms and workshops.'),{{b(false,'Vacancies'),'jobs',1},{b(false,'Own business'),'business',2}})
local cC=aO>0 and(b0+14)/aO or 1
local aq=C(t(11-cC*12),1,10)aZ('price',b(false,'Prices'),aq,b7(aq,b(false,'cheap to live'),b(false,'bearable'),b(false,'dear for a newcomer'),b(false,'hard to afford'))..b(false,', a room $')..b0,
b(false,'A room and plain food take ')..C(t(cC*100),5,200)..b(false,'% of the usual wage.'),b(false,'A dorm bed costs a third less than a room.'),
{{b(false,'Housing'),'housing'},{b(false,'Shops'),'shop'}})local cX=a7(2)and 10 or(g.class or 1)>=2 and 6 or a7(1)and 4 or 1
aZ('edu',b(false,'Education'),cX,a7(2)and b(false,'there is a university')or cX==6 and b(false,'school and college')or cX==4 and b(false,'a school only')or b(false,'nowhere to study'),
b(false,'A diploma opens jobs that pay one and a half to two times more.'),a7(2)and b(false,'You can get a degree here.')or b(false,'You will have to travel for a university.'),
{{b(false,'Study'),'edu_law',1},{b(false,'Newspaper'),'press'}})local ec=not g.roadNet or g.roadNet==h.mainNet
local eu=C(1+(ec and 3 or 0)+(g.station and 3 or 0)+(g.air and 2 or 0)+((k.road or 5)>=7 and 1 or 0),1,10)aZ('way',b(false,'Transport'),eu,(g.air and b(false,'train, coach, plane'))or(g.station and b(false,'there is a station'))or(ec and b(false,'road and coach only'))or b(false,'hardly any roads'),
b(false,'Road quality ')..(k.road or 5)..'/10.',eu<=4 and b(false,'Leaving is harder: try lifts or your own cart.')or b(false,'Neighbouring towns are easy to reach.'),
{{b(false,'Tickets'),'transit',1},{b(false,'Hitchhike'),'transit',3}})local dR=C(t((k.clean+k.care+k.safe)/3*0.7+(g.power or 50)/100*3),1,10)aZ('comf',b(false,'Comfort'),dR,b7(dR,b(false,'pleasant to live in'),b(false,'ordinary life'),b(false,'modest life'),b(false,'life is hard')),
(g.power or 0)>=65 and b(false,'Power runs without outages.')or b(false,'The lights go out in the evenings.'),b(false,'Combines cleanliness, medicine, safety and power.'),
{{b(false,'Go for a walk'),'go_walk'},{b(false,'People'),'place',3}})return P
end
end,
[9]=function(eA,m,am,b,aY,a,C,l,t)
return function(bq)
local al=aY.pendingReq;local c=a.person
if not al or not c then a.screen='place';return end
local i=am.contacts[al.idx]local cT=i and i.trust or 40
local a9=al.tpl or 1
local J=al.amt or 24
local c1=l(4,t(J*0.4))if not bq then a.header(b(false,'A friend asks'),al.name..' · '..aY.friendTier(cT)..' '..cT..'/100')end
local aS,bb,a4,a1,a0,a6,a5
if a9==1 then
aS=b(false,'"Family medical emergency — I urgently need $'..J..' for two weeks. Times are tight, can you lend it?"')
a1=c.cash>=J
a0=c.cash>=c1
bb=b(false,'Lend $'..J..' (+14 trust, delay risk)')a4=b(false,'Give $'..c1..' gift (+4 trust)')a6=function()
c.cash=c.cash-J
local gm=(cT>=72)or(a.rollHero(100)<=75)aY.owedReturns[#aY.owedReturns+1]={name=al.name,amt=gm and J or t(J*0.5),fullAmt=J,dueDay=(a.elapsed or 0)+14}if i then i.trust=C(i.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Lent $'..J..' to '..al.name))
end
a5=function()c.cash=c.cash-c1
if i then i.trust=C(i.trust+4,0,100)end
end
elseif a9==2 then
aS=b(false,'"Landlord threatens eviction — need a $'..J..' guarantee deposit for two weeks!"')
a1=c.cash>=J
a0=c.cash>=10
bb=b(false,'Post $'..J..' deposit (+10 stress, +15 trust)')a4=b(false,'Chip in -$10 only (-2 trust)')a6=function()
c.cash=c.cash-J;c.stress=C((c.stress or 0)+10,0,100)local eO=(a.rollHero(100)<=80)and J or t(J*0.6)aY.owedReturns[#aY.owedReturns+1]={name=al.name,amt=eO,fullAmt=J,dueDay=(a.elapsed or 0)+14}if i then i.trust=C(i.trust+15,0,100)end
a.log(b(false,'Friends'),b(false,'Backed '..al.name..' with $'..J))end
a5=function()c.cash=c.cash-10;if i then i.trust=l(0,i.trust-2)end
end
elseif a9==3 then
aS=b(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..J..' in hardware — exhausting work..."')a1=c.cash>=J and c.energy>=30 and c.health>25
a0=c.cash>=(J+8)bb=b(false,'Haul yourself (-$'..J..', -34 en, +18 stress)')
a4=b(false,'Pay movers (-$'..(J+8)..', save health)')a6=function()c.cash=c.cash-J;c.energy=l(0,c.energy-34)c.stress=C((c.stress or 0)+18,0,100);c.health=l(1,c.health-4)if i then i.trust=C(i.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Heavy repair for '..al.name))end
a5=function()c.cash=c.cash-(J+8);if i then i.trust=C(i.trust+8,0,100)end
end
elseif a9==4 then
aS=b(false,
'"Moving elderly parents across town — need $'..J..' for transport and heavy lifting on stairs."')a1=c.cash>=J and c.energy>=26
a0=c.energy>=18
bb=b(false,'Pay & lift (-$'..J..', -28 en, +14 stress)')
a4=b(false,'Help 1h (-16 en, +6 stress, -3 trust)')a6=function()c.cash=c.cash-J;c.energy=l(0,c.energy-28);c.stress=C((c.stress or 0)+14,0,100)if a.EduLaw and a.EduLaw.course then a.EduLaw.course.missed=(a.EduLaw.course.missed or 0)+1 end
if i then i.trust=C(i.trust+12,0,100)end
a.log(b(false,'Friends'),b(false,'Helped '..al.name..' move house.'))end
a5=function()c.energy=l(0,c.energy-16);c.stress=C((c.stress or 0)+6,0,100)
if i then i.trust=l(0,i.trust-3)end
end
elseif a9==5 then
aS=b(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..J..')?"')
a1=(c.cash>=J or(a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1))and c.energy>=24
a0=true
bb=b(false,'Cover shift (-$'..J..', +15 stress, +15 trust)')a4=b(false,'Plead with foreman (+8 stress, -4 trust)')
a6=function()if a.Jobs and a.Jobs.current and(a.Jobs.current.shiftsDone or 0)>=1 then
a.Jobs.current.shiftsDone=a.Jobs.current.shiftsDone-1
else
c.cash=l(0,c.cash-J)end
c.energy=l(0,c.energy-24);c.stress=C((c.stress or 0)+15,0,100)if i then i.trust=C(i.trust+15,0,100)end
a.log(b(false,'Friends'),b(false,'Covered shift for '..al.name))end
a5=function()c.stress=C((c.stress or 0)+8,0,100);if i then i.trust=l(0,i.trust-4)end
end
else
local c7=a.Politics and a.Politics.mayorCid==al.cid
aS=c7
and b(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or b(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')a1=true
a0=c.cash>=14
bb=c7 and b(false,'Waive fine (-8% approval, +14 trust)')
or b(false,'Spend recommendation (+12 stress, +14 trust)')a4=b(false,'Give $14 toward the fine honestly (+5 trust)')a6=function()if c7 and a.Politics and a.Politics.changeApproval then
a.Politics.changeApproval(al.cid,-8)else
c.hasRec=false;c.stress=C((c.stress or 0)+12,0,100)end
if i then i.trust=C(i.trust+14,0,100)end
a.log(b(false,'Friends'),b(false,'Risked reputation for '..al.name))
end
a5=function()c.cash=c.cash-14;if i then i.trust=C(i.trust+5,0,100)end
end
end
local cf=(a9==6)and 20 or 18
if bq then
if bq~=3 and not(bq==1 and a1 and c.cash>=J*4 or bq==2 and a0 and c.cash>=J*2)then return false end
if bq==1 then a6()elseif bq==2 then a5()elseif i then i.trust=l(0,i.trust-cf)end
aY.pendingReq=nil;return true
end
if a.Talk then aS=a.Talk.request(al,aS)end
a.card(8,68,116,124);a.Face.who(13,74,1.06,{name=al.name,cid=al.cid,role=al.role},2)local e=l(250,a.wrapAt(aS,136,76,332,27)+20)local function c_()aY.pendingReq=nil
if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then
a.screen='week_report'else
a.screen='place'end
end
local function cV(H,c9)if a.Habit and eA[a9]then a.Habit.friend(a9,H,c9)end end
a.btn(8,e,464,70,bb,function()if not a1 then
a.err=b(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
m.tx(function()a6();cV(1,bb);c_()end)end)a.btn(8,e+80,464,70,a4,function()if not a0 then
a.err=b(false,'Cannot afford partial help either — must refuse.')
return
end
m.tx(function()a5();cV(2,a4);c_()end)end)a.btn(8,e+160,464,70,b(false,'Refuse (-'..cf..' trust)'),function()m.tx(function()if i then i.trust=l(0,i.trust-cf)end
a.log(b(false,'Friends'),b(false,'Refused '..al.name..' (-'..cf..' trust).'))
cV(3,b(false,'Refuse'));c_()end)end)end
end,
[10]=function(m,x,a,C,l)
return function(c,fC)local fi=c.stats and c.stats[2]or 5
local fJ=C(x.curWeight(c)/l(1,x.maxWeight(c)),0,1.5)local bX=(1.25-0.05*fi)*(1+0.4*fJ)if x.trait(c,'lame')then bX=bX*(m.mods.items_housing and a.Items.hasItem(15)and 1.2 or 1.5)end
if a.Maim then bX=bX*a.Maim.step(c)end
local cK=math.ceil(fC*bX)if(c.illness or 0)==1 then return math.ceil(cK*1.25)elseif(c.illness or 0)>=2 then return cK*2 end
return cK
end
end,
[11]=function(x,a,C)
return function(fl,gJ)local dk,f2,eS=(fl or''):match('^|([^|]+)|([%d,]+)|(.*)$')local p={}for r in(f2 or''):gmatch('%d+')do p[#p+1]=tonumber(r)end
local c=x.reroll()if dk and#p==10 then
c.name,c.sex,c.age=dk,p[1],p[2]
c.stats={5,C(p[3],1,10),5,5,5,C(p[4],1,10)}c.m,c.day,c.home,c.start,c.travel=p[6],p[7],p[8],p[9],p[10]c.skills={work=10,nav=p[4]*8,drive=p[5]*8,count=20}end
a.person=x.spawn(c)if dk and#p==10 then a.hero=p[9];a.sel=p[9];a.center=p[9]end
a.logbook={}for k in(eS or''):gmatch('[^;]+')do a.logbook[#a.logbook+1]=k end
end
end,
[12]=function(b,h)
return function(c)local cI,b8=h.Cities(),h.Countries()local c5=cI[c.home or 1]or cI[1]local v=cI[c.startCid or 1]or c5
local fg=({b(false,'Basic literacy (left school early)'),
b(false,'Secondary school certificate'),b(false,'Trade school graduate'),b(false,'University degree'),})[c.edu or 1]local fm=({b(false,'The family was poor; day labor began early.'),
b(false,'A modest working family without debts or luxuries.'),b(false,'A well-off family able to fund a solid start.'),})[c.familyTier or 2]local fY=c.startCid~=c.home
and b(false,'Moved before starting out to ')..h.title(v)..'.'or c.outcast and b(false,'The family lives here too, but the door is shut.')or c.noKin and b(false,'No family is left here.')
or b(false,'The family lives here too.')local eZ=(c.chronic or 0)>0
and b(false,'Trait: dust in barns and workshops triggers coughing fits.')or b(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',c.day or 1,c.m or 7,c.birthY or 1910,h.title(c5),h.title(b8[c5.country])),fm,b(false,'Education: ')..fg,fY,eZ,}end
end,
[13]=function(bt,x,b,a,K)
return function()local c=a.candidate or a.person
if not c then a.screen='start';return end
local d=bt.parse(bt.of(c))a.header(b(false,'Appearance'))local b4=280
if a.frameOn then
b4=238
a.box(160,70,160,164);bt.draw(175,84,1.3,c.look,c.age2 or x.age(c))else
a.box(144,66,192,206);bt.draw(160,88,1.6,c.look,c.age2 or c.age)end
a.btn(8,84,128,60,b(false,'Random'),function()c.look=bt.random(c.sex);a.dirty=true end)a.btn(344,84,128,60,c.age2 and b(false,'Now')or b(false,'Grow old'),function()c.age2=not c.age2 and 70 or nil end)for u,k in ipairs(bt.PARTS)do
local F,e=8+(u-1)%2*236,b4+K((u-1)/2)*72
local function ev(S)d[u]=(d[u]-1+S)%k[2]+1;c.look=table.concat(d,'.');a.dirty=true end
a.text(F,e,b(k[1][1],k[1][2]),228,16,true)a.btn(F,e+20,72,46,'‹',function()ev(-1)end)a.bold(F+74,e+33,d[u]..' / '..k[2],80,18,true)a.btn(F+156,e+20,72,46,'›',function()ev(1)end)
end
if not a.frameOn then a.btn(8,724,464,64,b(false,'Done'),function()c.age2=nil;if a.candidate then a.screen='creator'else a.dirty=true;a.screen='hero'end end)end
end
end,
[14]=function(q)
return function()local b9=q.SLOT
for u,B in pairs(q.on)do if(q.bag[B]or 0)<=0 then q.on[u]=nil end end
for B in pairs(q.off)do if(q.bag[B]or 0)<=0 then q.off[B]=nil end end
local bi
for B,ac in pairs(q.bag)do if ac>0 and b9[B]and not q.on[b9[B]]and not q.off[B]then bi=bi or{};bi[#bi+1]=B end end
if bi then table.sort(bi);for U,B in ipairs(bi)do if not q.on[b9[B]]then q.on[b9[B]]=B end end end
end
end,
[15]=function(m,x,q,b,a)
return function(B)local Q,c=q.SLOT[B],a.person
if not Q or(q.bag[B]or 0)<=0 then return false end
local bJ,f4=q.on[Q],q.off[B]return m.tx(function()if bJ==B then q.on[Q]=nil;for u in pairs(q.bag)do if q.SLOT[u]==Q then q.off[u]=1 end end
else q.on[Q]=B;q.off[B]=nil;if bJ then q.off[bJ]=1 end end
if x.curWeight(c)>x.maxWeight(c)or x.curVolume(c)>x.maxVolume(c)then
q.on[Q],q.off[B]=bJ,f4;if bJ then q.off[bJ]=nil end
a.err=b(false,'There is no room in the bag for it.');return false
end
return true
end)end
end,
[16]=function(q)
return function(f,gl)local v=q.initTownState(f)local dT,bz,bA=(gl or''):match('^(%d+)|([^|]*)|(.*)$')if not dT then return v end
v.cash=tonumber(dT)or 100;v.stock={};v.locker={}
for dy in bz:gmatch('[^,]+')do local u,r=dy:match('^(%d+):(%d+)$');if u then v.stock[tonumber(u)]=tonumber(r)end end
for dy in bA:gmatch('[^,]+')do local u,r=dy:match('^(%d+):(%d+)$');if u then v.locker[tonumber(u)]=tonumber(r)end end
return v
end
end,
[17]=function(m,x,aP,q,am,b,aJ,a,h,l)
return function(f,Z,dx)local c=a.person;local k=aP[Z]local g=h.Cities()[f]if not c or not k or not g or g.ghost or a.year<k[7]then return false,b(false,'Unavailable')end
local v=aJ.swapActiveTown(f)if(v.stock[Z]or 0)<=0 then return false,b(false,'Out of stock')end
local aq=q.localPrice(g,k)if c.cash<aq then return false,b(false,'Not enough money')end
if k[9]and k[9]<=(c.bagType or 0)then return false,b(false,'Your bag is already as good.')end
if Z==7 and c.tent and not dx then return false,b(false,'You already have a tent.')end
if not dx and not k[9]and not q.canWear(Z)then
if x.curWeight(c)+k[4]>x.maxWeight(c)then return false,b(false,'Too heavy (send to storage)')end
if x.curVolume(c)+k[5]>x.maxVolume(c)then return false,b(false,'Not enough bag volume')end
end
return m.tx(function()c.cash=c.cash-aq
v.stock[Z]=v.stock[Z]-1
v.cash=v.cash+aq
v.dirty=true
if dx then
v.locker[Z]=(v.locker[Z]or 0)+1
elseif k[9]then
c.bagType=l(c.bagType or 0,k[9])elseif Z==1 then c.rations=(c.rations or 0)+1
elseif Z==2 then c.meds=(c.meds or 0)+1
elseif Z==7 then c.tent=true
else q.bag[Z]=(q.bag[Z]or 0)+1 end
am.record(f,'item_'..Z,'$'..aq,b(false,'shop'),true)return true
end)end
end,
[18]=function(m,aP,q,b,aJ,a,h,K,l)
return function(f,Z)local c=a.person;local k=aP[Z];local g=h.Cities()[f]
if not c or not k or not g or g.ghost or not q.hasItem(Z)then return false end
local v=aJ.swapActiveTown(f)local bo=l(1,K(q.localPrice(g,k)*0.55))if(v.cash or 0)<bo then return false,b(false,'Shop out of cash')end
return m.tx(function()
if Z==1 then c.rations=c.rations-1
elseif Z==2 then c.meds=c.meds-1
elseif Z==7 then c.tent=false
else
q.bag[Z]=q.bag[Z]-1
if q.bag[Z]<=0 then q.bag[Z]=nil end
end
c.cash=c.cash+bo
v.cash=v.cash-bo
v.stock[Z]=(v.stock[Z]or 0)+1
v.dirty=true
return true
end)end
end,
[19]=function(m,q,am,b,a,h,l,t)
return function(f,af)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
local cw=c.rentDebt or 0
if cw>0 and c.cash>=cw then m.tx(function()c.cash=c.cash-cw;c.rentDebt=0;a.lastMsg=b(false,'The old housing debt is paid: ')..a.dollars(cw);a.err=a.lastMsg;return true end)end
if(c.rentDebt or 0)>0 then return false,b(false,'Pay your housing debt first: ')..a.dollars(c.rentDebt)end
local cb=q.weeklyRoomRent(g)if not cb then return false end
local cH=af=='dorm'and l(3,t(cb*0.65))or af=='apt'and t(cb*1.65)or cb
local cd=af=='dorm'and 0 or cH
if c.cash<cd then return false,b(false,'1-week deposit needed: ')..a.dollars(cd)end
return m.tx(function()if q.lease then q.terminateLease()end
c.cash=c.cash-cd
q.lease={cid=f,kind=af or'room',weekly=cH,monthly=cH*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=cd,nightsLived=0}c.housing='rent';c.homeCid=f
am.record(f,'rent','$'..cH..b(false,'/wk'),b(false,'lease'),true)return true
end)end
end,
[20]=function(q,a,l,E,t)
return function()local av=q.lease;local c=a.person
if not av or not c then return 0 end
local aL=t(av.unpaidExact-1e-9)if aL<=0 then return 0 end
av.unpaidExact=l(0.0,av.unpaidExact-aL)local ej=E(c.cash,aL)c.cash=c.cash-ej
local bB=aL-ej
if bB>0 then
local dX=E(av.deposit or 0,bB)av.deposit=(av.deposit or 0)-dX
bB=bB-dX
if bB>0 then c.rentDebt=(c.rentDebt or 0)+bB end
end
return aL
end
end,
[21]=function(m,_,q,b,a,h,l,t)
return function(f)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or q.ownedHome[f]then return false end
local aq=q.homePrice(g)if not aq then return false,b(false,'No houses for sale here.')end
if c.cash<aq then return false,b(false,'The house costs ')..a.dollars(aq)end
return m.tx(function()if q.lease and q.lease.cid==f then q.terminateLease()end
c.cash=c.cash-aq
local b0=_.monthlyRoomRent(g)or 40
q.ownedHome[f]={cond=8,upkeep=l(4,t(b0*0.18)),tenant=false,rentRate=b0}q.syncHousing()
a.log(b(false,'Home'),b(false,'Bought a house in '..h.title(g)..' for '..a.dollars(aq)..'.'))return true
end)end
end,
[22]=function(m,x,aP,q,b,a)
return function(v,B)local c,k=a.person,aP[B]if(B==7 and c.tent)then a.err=b(false,'You already have a tent.');return end
if not q.canWear(B)and(x.curWeight(c)+k[4]>x.maxWeight(c)or x.curVolume(c)+k[5]>x.maxVolume(c))then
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
[23]=function(x,aP,q,b,aJ,a,h,K,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local v=aJ.swapActiveTown(f)a.header(b(false,'Shops'),b(false,'Bag ')..x.curWeight(c)..'/'..x.maxWeight(c)..b(false,' kg, ')..x.curVolume(c)..'/'..x.maxVolume(c)..b(false,' L  ·  shop cash $')..(v.cash or 0))
local bL={}for U,k in ipairs(aP)do
if a.year>=k[7]and((v.stock[k[1]]or 0)>0 or q.hasItem(k[1]))then bL[#bL+1]=k end
end
if#bL==0 then a.wrap(b(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local p,G=a.pager(630,#bL,6)for u=p,G do
local k=bL[u]local e=72+(u-p)*92
local eo=q.localPrice(g,k)local cz=v.stock[k[1]]or 0
local d_=q.hasItem(k[1])a.card(8,e,464,86)a.bold(16,e+5,b(k[2],k[3]),300,19)a.text(318,e+7,k[4]..b(false,' kg · ')..k[5]..b(false,' L'),146,16,true)
a.text(16,e+27,q.note(k[1]),440,16)a.text(16,e+56,cz..b(false,' left')..(d_ and b(false,'  · owned')or''),124,16)if d_ and not k[9]then
a.btn(144,e+44,114,40,b(false,'Sell $')..l(1,K(eo*0.55)),function()local y,W=q.sell(f,k[1]);a.err=not y and(W or b(false,'Not bought here.'))or nil
end)end
if cz>0 then
a.btn(260,e+44,98,40,b(false,'Store it'),function()local y,W=q.buy(f,k[1],true);a.err=y and b(false,'Bought and put in storage (Housing).')or W
end)a.btn(360,e+44,110,40,b(false,'Buy $')..eo,function()
local y,W=q.buy(f,k[1],false);a.err=not y and W or nil
end)end
end
a.bottom(a.go('place'))end
end,
[24]=function(m,aP,q,b,aJ,a,h,l,E,t,gy)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
q.syncHousing()
local aH=q.weeklyRoomRent(g)or 8
local v=aJ.swapActiveTown(f)local U,dt,gr=a.Week.shelterInfo(c)a.header(b(false,'Housing'),b(false,'Now: ')..dt..'  ·  +'..gr..b(false,' a night'))local b_=q.props(f)
a.tabs({b(false,'Where I live'),b(false,'My property')..(#b_>0 and' · '..#b_ or''),b(false,'Storage')})local av=q.lease
local ag=q.ownedHome[f]local e=208
if a.filter==1 then
if(c.rentDebt or 0)>0 then
a.btn(8,e,464,54,b(false,'Pay housing debt: $')..c.rentDebt,function()
if c.cash<=0 then a.err=b(false,'No money.');return end
m.tx(function()local F=E(c.cash,c.rentDebt);c.cash=c.cash-F;c.rentDebt=c.rentDebt-F end)end)e=e+62
end
if av and av.cid==f then
local aX=av.weekly or aH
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
local aU={{'dorm',b(false,'Dorm bed'),l(3,t(aH*0.65)),0,'+60'},
{'room',b(false,'Room'),aH,aH,'+75'},{'apt',b(false,'Apartment'),t(aH*1.65),t(aH*1.65),b(false,'+75, calmer')},}for U,aa in ipairs(aU)do
a.card(8,e,464,62)a.bold(16,e+6,aa[2]..' · $'..aa[3]..b(false,'/wk'),320,19)
a.text(16,e+34,b(false,'energy ')..aa[5]..(aa[4]>0 and b(false,' · deposit $')..aa[4]or b(false,' · no deposit')),320,16)a.btn(350,e+6,116,50,b(false,'Rent'),function()local y,w=q.startLease(f,aa[1]);a.err=not y and w or nil
end)e=e+68
end
end
if q.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b(false,'Buy: flats and houses'),a.go('homes'))end
elseif a.filter==2 then
if#b_==0 then a.wrap(b(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local p,G=a.pager(640,#b_,5)for u=p,G do
local O=b_[u]local Y=208+(u-p)*84
a.card(8,Y,464,78,function()a.estate=O;a.screen='estate'end)a.bold(18,Y+8,a.Market.homeName(O),300,20)a.bold(322,Y+8,b(false,'cond. ')..O.cond..'/10',120,18,true)
a.text(18,Y+42,O.tenant and O.cond>=3 and(((O.mode=='beds'or O.mode=='rooms')and b(false,'let by the room · +$')or b(false,'let to a family · +$'))..q.rentIncome(O,g)..b(false,'/wk'))or O==ag and c.housing=='own'and(b(false,'you live here')..(a.Home.roomIncome(O,g)>0 and b(false,' · lodgers +$')..a.Home.roomIncome(O,g)or''))or a.Home.roomIncome(O,g)>0 and b(false,'rooms let · +$')..a.Home.roomIncome(O,g)or b(false,'empty, costs only'),420,18)
a.bold(446,Y+26,'›',22,26)end
if q.homePrice(g)and m.screens.homes then a.btn(8,700,464,60,b(false,'Buy more'),a.go('homes'))end
else
a.bold(16,e,b(false,'Stored in this town'),448,18)e=e+30
local by={}for B,cz in pairs(v.locker or{})do if cz>0 then by[#by+1]=B end end
table.sort(by)if#by==0 then a.wrap(b(false,'Empty. Send things here from the shop.'),e,448,24)end
local p,G=a.pager(716,#by,8)for u=p,G do
local B=by[u];local k=aP[B]a.btn(8,e+(u-p)*58,464,52,b(false,'Take: ')..b(k[2],k[3])..' x'..v.locker[B],function()gy(v,B)end)
end
end
a.bottom(a.go('place'))end
end,
[25]=function(b,a,aB,t)
return function()local c=a.person
a.header(b(false,'Week plan'))
local N=a.Jobs and a.Jobs.current
local ey=(N and N.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)local aH=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local dC=t(aB.foodCost(aB.foodPlan)*7)
local bP=0
for U,ax in ipairs(a.EduLaw and a.EduLaw.loans or{})do if ax.principal>0 then bP=bP+ax.weeklyPay end end
local ee=ey-aH-dC-bP
a.bold(16,76,b(false,'A week: ')..(ee>=0 and'+'or'')..a.dollars(ee),448,24)a.text(16,110,b(false,'wages ')..a.dollars(ey)..b(false,' · rent ')..a.dollars(aH)..b(false,' · food ')..a.dollars(dC)..(bP>0 and(b(false,' · loan ')..a.dollars(bP))or''),448,17)
local function gp(e,gC,aU,cS,gq)a.bold(16,e,gC,448,18)for H,aa in ipairs(aU)do
local F=8+(H-1)*157
a.btn(F,e+26,150,60,aa[2],function()gq(aa[1])end)if aa[1]==cS then a.box(F+3,e+29,144,54);a.ink(F+6,e+78,138,5)end
end
end
gp(146,b(false,'Work pace'),{{'mentor',b(false,'Learn')},{'normal',b(false,'Normal')},{'hard',b(false,'Overtime')}},aB.tempo,function(r)aB.tempo=r;a.dirty=true end)
a.text(16,236,aB.tempo=='mentor'and b(false,'skill grows faster, pay -10%')or aB.tempo=='hard'and b(false,'pay +15%, much more tiring')or b(false,'usual pay and fatigue'),448,17)
a.bold(16,268,b(false,'The table'),448,18)a.btn(8,294,464,60,a.Feast.name(aB.foodPlan)..' · '..a.dollars(dC)..b(false,' a week  ›'),a.go('table'))local dL,dt,a3,M=aB.balance(c)a.line(14,368,466,368)a.bold(16,378,b(false,'Will your strength last')..': '..(dL>=0 and b(false,'yes')or b(false,'no')),448,20)
local W=b(false,'Bed: ')..dt..b(false,', sleep gives +')..a3..(M>0 and(b(false,', a shift takes ')..M)or'')..'. 'if dL<0 then W=W..(a3<=24 and b(false,'Find a roof first.')or b(false,'Slow down.'))end
a.wrap(W,408,444,25,3)local db=aB.remainingDays
if db>0 then
a.btn(8,490,464,58,b(false,'Live the paused days: ')..db,function()aB.advanceTurn(db)end)end
a.btn(8,556,228,64,b(false,'One week'),function()aB.advanceTurn(7)end)
a.btn(244,556,228,64,b(false,'One month'),function()a.confirm(b(false,'Live 30 days in a row?'),b(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()aB.advanceTurn(30)end,b(false,'Live a month'))
end)a.bottom(a.go('deals'))end
end,
[26]=function(_,L,a,h,K,l,E)
return function(bj,gg)local aG={}local bT,bU=h.xy(a.hero)for f,i in ipairs(h.Cities())do
if f~=bj and not i.ghost then
local ap=_.econState and _.econState(i)or{id='stable',tag=''}if ap.id~='decline'then
local aD=L.listVacancies(f,gg,false)if#aD==0 then aD=L.listVacancies(f,nil,false)end
if#aD>0 then
local ch={}for U,r in ipairs(aD)do
if not a.person or(a.person.edu or 1)>=(r.reqEdu or 1)then ch[#ch+1]=r end
end
local dm=#ch>0 and ch or aD
table.sort(dm,function(p,G)return p.weeklyPay>G.weeklyPay end)local ah=dm[((f-1)%E(3,#dm))+1]local bh,ao=h.xy(i.cells[1])local dV=l(5,(math.abs(bT-bh)+math.abs(bU-ao))*5)local M=h.routeCost(i.cells[1])or(dV*3)local ck=(i.services and i.services[2]and i.services[2].open>0)and true or false
local gB=ap.id=='boom'and 220 or ap.id=='stable'and 120 or 40
aG[#aG+1]={cid=f,city=i,hex=i.cells[1],distKm=dV,econId=ap.id,econTag=ap.tag,count=#aD,sample=ah,hasUni=ck,score=gB+ah.weeklyPay-K(M*0.8),}end
end
end
end
table.sort(aG,function(p,G)return p.score>G.score end)return aG
end
end,
[27]=function(L,a)
return function()local N=L.current;local c=a.person
if not N or not c or(N.weeksWorked or 0)<2 then return nil end
local eI=L.listVacancies(N.cid,nil,true)local ah=nil
for U,r in ipairs(eI)do
if r.craftId==N.craftId and(L.role(r.roleId)[2]=='mil')==(L.role(N.roleId)[2]=='mil')and(r.tier or 1)>(N.tier or 1)and r.weeklyPay>N.weeklyPay then
local y=L.evaluate(c,r)if y and(not ah or r.weeklyPay>ah.weeklyPay)then ah=r end
end
end
return ah
end
end,
[28]=function(m,L,am,b,a)
return function(ad)local c=a.person
local y,U,W=L.evaluate(c,ad)if not y then return false,W end
return m.tx(function()local gt=L.current and L.current.lastShiftDay
if L.current then L.quit(L.current.cid==ad.cid and L.current.employer==ad.employer)end
L.current={lastShiftDay=gt,cid=ad.cid,roleId=ad.roleId,craftId=ad.craftId or 3,
posTitle=ad.title,tier=ad.tier or 1,employer=ad.employer,basePay=ad.basePay or ad.weeklyPay,weeklyPay=ad.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=ad.load,leaveUntil=0,idle=0,raises=0,}c.job=ad.roleId
c.jobTitle=ad.title..' · '..ad.employer
am.record(ad.cid,'jobs',ad.title..' $'..ad.weeklyPay..b(false,'/wk'),ad.employer,true)a.lastMsg=b(false,'Hired as: ')..ad.title..' ($'..ad.weeklyPay..b(false,'/wk)')if a.log then a.log(b(false,'Job'),b(false,'Hired as '..ad.title))end
return true
end),W
end
end,
[29]=function(m,L,b,a,E,t)
return function()local N=L.current;local c=a.person
if not N or not L.leaveCallback then a.screen='map';return end
local fb=t(N.weeklyPay*E(5,N.shiftsDone or 0)/5)a.header(b(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(N.posTitle or b(false,'Employee'))..' ('..N.employer..')',444,19)a.wrap(b(false,
'You are employed in this town ($'..N.weeklyPay..'/wk). Choose how to handle your job before leaving for '..L.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,b(false,'Resign, collect earned pay (+$'..fb..') & depart'),function()
local cR=L.leaveCallback;L.leaveCallback=nil
a.screen='map'm.tx(function()L.quit()end)cR()end)local dP=(N.weeksWorked or 0)>=1 or(N.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,dP and b(false,'Take 7-day unpaid leave & depart')
or b(false,'Leave opens after one full week'),function()if not dP then a.err=b(false,'Work at least 1 week first');return end
local cR=L.leaveCallback;L.leaveCallback=nil
a.screen='map'm.tx(function()N.leaveUntil=(a.elapsed or 0)+7 end)cR()end)a.btn(8,384,464,64,b(false,'Stay in town (cancel trip)'),function()L.leaveCallback=nil;a.screen='place'end)end
end,
[30]=function(m,_,x,L,b,a,h,K,E)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g then a.screen='place';return end
local ap=_.econState and _.econState(g)or{id='stable',tag=b(false,'Stable')}a.header(b(false,'Jobs'),h.title(g)..' · '..ap.tag)a.tabs({b(false,'Trades'),b(false,'Offices'),b(false,'Town Hall'),b(false,'Region')})
local cQ=a.filter or 1
if cQ==4 then
a.bold(16,208,b(false,'From the papers: who is hiring now'),448,18)local aG=L.findRegionalLeads(f,nil)if#aG==0 then
a.wrap(b(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local p,G=a.pager(716,E(#aG,15),5)for H=p,G do
local at=aG[H];local e=236+(H-p)*95
local gD=at.hasUni and b(false,' · Uni')or''a.card(8,e,464,88)a.bold(16,e+7,h.title(at.city)..' ['..at.econTag..'] · ~'..at.distKm..b(false,' km')..gD,322,17)
a.text(16,e+34,at.sample.title..' · $'..at.sample.weeklyPay..b(false,'/wk'),322,16)a.text(16,e+58,at.sample.employer..b(false,' · openings: ')..at.count,322,16)a.btn(338,e+18,124,52,b(false,'Travel >'),function()a.sel=at.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if L.current then
local N=L.current
local e3=x.craftLevel(c,N.craftId or 3)local e2=x.craftWageBonusPct(c,N.craftId or 3)local bZ=L.findPromotion()a.card(8,204,464,108)a.text(16,284,a.Axe.line(),440,15)
a.bold(16,208,(N.posTitle or c.jobTitle or b(false,'Job'))..' · '..L.tierLabel(N.tier or 1),320,16)a.text(16,232,N.employer..' · $'..N.weeklyPay..' (+'..e2..'%)',320,16)local cA,c2=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(N)and a.Hands.take
if cA then a.btn(8,316,c2 and 228 or 464,46,a.Runs.cur and b(false,'Your run')or cA=='call'and b(false,'Calls')or b(false,'Runs'),a.go('run'))end
if c2 then a.btn(cA and 244 or 8,316,cA and 228 or 464,46,a.Hands.ready()and b(false,'A hard task')or b(false,'A hard task: later'),c2)end
a.text(16,256,x.craftName(N.craftId)..': '..e3..'/100 · '..b(false,'Shifts ')..N.shiftsDone..'/5',320,15)if bZ then
a.btn(334,206,130,40,b(false,'Promotion'),function()a.confirm(b(false,'Take the promotion?'),bZ.title..' · $'..bZ.weeklyPay..b(false,'/wk. You earn $')..N.weeklyPay..'.',function()
local y,w=L.apply(bZ);a.err=not y and w or nil
end,b(false,'Accept'))end)end
a.btn(334,bZ and 248 or 226,130,40,b(false,'Resign'),function()a.confirm(b(false,'Resign?'),N.employer..'. '..b(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
m.tx(function()L.quit()end)end,b(false,'Resign'))end)end
local aD=L.listVacancies(f,cQ)local du=L.current and 368 or 204
local gc=K((712-du)/80)local dW,fG=a.pager(716,#aD,gc)local f7=a.pageMax
local fc={'Грамота','Школа','Колледж','ВУЗ'}
local fd={'Basic','School','College','Univ.'}for u=dW,fG do
local r=aD[u]if r then
local e=du+(u-dW)*80
a.card(8,e,464,74)local eN=(r.bonusPct or 0)>0 and(' (+'..r.bonusPct..'%)')or''local ff=(a.ru and fc or fd)[r.reqEdu or 1]
a.bold(16,e+6,r.title..' · $'..r.weeklyPay..b(false,'/wk')..eN,322,17)local fK=r.load==3 and b(false,'heavy')or r.load==2 and b(false,'on your feet')or b(false,'desk')a.text(16,e+29,r.employer..' · '..fK,322,16)a.text(16,e+50,b(false,'needs: ')..ff..' · '..x.craftName(r.craftId),322,16)
a.btn(340,e+12,122,50,b(false,'Apply'),function()local y,W=L.apply(r)a.err=not y and W or nil
end)end
end
if f7>1 then
elseif#aD<=1 then
local az=du+(#aD*80)+8
if#aD==0 then
a.wrap(b(false,
'No local openings in this category ('..ap.tag..'). Regional newspaper job ads nearby:'),az,444,20)az=az+70
else
a.bold(16,az,b(false,'Newspaper ads — booming neighbor towns:'),448,16)az=az+26
end
local aG=L.findRegionalLeads(f,cQ)for H=1,E(2,#aG)do
local at=aG[H]if az+76<=712 then
a.card(8,az,464,72)a.bold(16,az+6,h.title(at.city)..' ['..at.econTag..'] · ~'..at.distKm..b(false,' km'),320,16)a.text(16,az+34,at.sample.title..' · $'..at.sample.weeklyPay..b(false,'/wk'),320,15)
a.btn(336,az+11,126,50,b(false,'Go >'),function()a.sel=at.hex;a.screen='trip'end)az=az+78
end
end
end
a.bottom(a.go('place'))end
end,
[31]=function(am,aJ,I,a,h)
return function(c4,gs,ai,fW)local fs,gx=a.hero,a.elapsed*24+(a.hour or 8)local y,ak=a.Week.travel(c4,gs)if not y then return false end
a.hero,a.sel,a.center=ai,ai,ai
if a.Items then a.Items.onHexEnter(ai)end
I.syncHere()h.updateRoutes()local f=h.S(ai)if f then am.onArrive(f);if aJ then aJ.swapActiveTown(f)end;a.screen='place'else a.screen='map'end
if ak and ak.stopReason then a.err=ak.stopReason end
if a.Trip then a.Trip.met(c4)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(c4)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(fW,fs,ai,gx)end
return true
end
end,
[32]=function(m,b,I,a,h,l)
return function(af,bI)local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false,b(false,'Unavailable')end
if af=='car'then
if not bI and a.year<1930 then return false,b(false,'Auto dealerships open in 1930')end
if bI and a.year<1922 then return false,b(false,'No used cars in this era yet')end
if not bI and g.class<2 then return false,b(false,'Need a larger town')end
end
local aq=af=='cart'and 38 or af=='boat'and 46 or(bI and 145 or 320)if c.cash<aq then return false,b(false,'Need ')..a.dollars(aq)end
return m.tx(function()c.cash=c.cash-aq
local cF=1
for U,r in ipairs(I.vehicles)do cF=l(cF,r.id+1)end
I.vehicles[#I.vehicles+1]={id=cF,kind=af,hex=a.hero,cond=bI and 5 or 9,fuel=af=='car'and(bI and 8 or 20)or 0,}I.activeVid=cF
I.syncHere()return true
end)end
end,
[33]=function(m,b,I,a,E)
return function(r)local c=a.person
if not r or not c then return false end
local bF=I.tank and I.tank(r)or 20
if r.kind=='car'and(r.fuel or 0)<bF then
if c.cash<5 then return false,b(false,'Need $5 for fuel')end
return m.tx(function()c.cash=c.cash-5;r.fuel=bF;I.syncHere();return true end)end
if r.cond<9 then
local d1=a.Items and a.Items.hasItem(9)local M=d1 and 0 or I.fixCost and I.fixCost(r)or 14
if c.cash<M then return false,b(false,'Need parts or $')..M end
return m.tx(function()if d1 then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-M end
r.cond=E(10,r.cond+4)I.syncHere()return true
end)end
return false
end
end,
[34]=function(b,a,h,l,aN,t)
return function(bj,aW)
local aR,bf=h.Cities()[bj],h.Cities()[aW]if not aR or not bf or aR.ghost or bf.ghost or bj==aW then return{}end
local dD,dF=h.xy(aR.cells[1]);local dE,dG=h.xy(bf.cells[1])local aK=l(1,math.abs(dD-dE)+math.abs(dF-dG))local P={}if aR.roadNet and aR.roadNet==bf.roadNet and aK<=45 then
local b2=aN(bj*13+aW,(a.elapsed or 0)+101,6)-1
local bS=l(2,t(aK*(a.year>=1955 and 0.45 or 0.75)))local dl=bS>10
local bR=l(3,t(aK*0.45))+(dl and 4 or 0)P[#P+1]={mode='bus',tag=dl and b(false,'With overnight')or b(false,'Cheaper'),
title=b(false,'Coach line'),fare=bR,hours=bS,overnight=dl,seats=b2,toCid=aW}end
if aR.railNet and aR.railNet==bf.railNet then
local fr=not aR.station or not bf.station
if fr then
P[#P+1]={mode='freight',tag=b(false,'Freight spur'),
title=b(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=aW}else
local b2=aN(bj*19+aW,(a.elapsed or 0)+202,8)local bS=l(1,t(aK*(a.year>=1955 and 0.28 or 0.40)))local bR=l(5,t(aK*0.70))
P[#P+1]={mode='rail',tag=b(false,'Fastest overland'),title=b(false,'Passenger train'),fare=bR,hours=bS,overnight=bS>12,seats=b2,toCid=aW}end
end
if a.year>=1938 and aR.class>=3 and bf.class>=3 and aK>=10 then
local b2=aN(bj*29+aW,(a.elapsed or 0)+303,5)-1
local bR=l(18,t(aK*1.65))P[#P+1]={mode='air',tag=b(false,'Fastest'),title=b(false,'Regional flight'),fare=bR,hours=l(1,t(aK*0.12)),overnight=false,seats=b2,toCid=aW
}end
return P
end
end,
[35]=function(m,b,a,h,l,E,dr,aN)
return function(V)local c=a.person
if not V or V.seats<=0 then return false,b(false,'Sold out for today')end
if c.cash<V.fare then return false,b(false,'Not enough cash for ticket')end
return m.tx(function()
c.cash=c.cash-V.fare
local eV=aN(V.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if V.mode=='air'and eV<=10 then
c.cash=c.cash+V.fare
a.Week.travel(1)return false,b(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local e8=h.Cities()[V.toCid]c.energy=l(0,c.energy-E(16,l(2,V.hours)))dr(V.hours,'ride',e8.cells[1],V.mode)return true
end)end
end,
[36]=function(x,b,I,a,h,C,l,go,aN)
return function()
local ep=go(a.hero)if ep<=0 and not h.city(a.hero)then
return false,b(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,b(false,'Nobody drives at night. Find a place to sleep.')end
local d7=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if I.hitchKey==d7 then
return I.hitchRes.ok,I.hitchRes.msg,I.hitchRes.destHex
end
local c=a.person
local fk=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local gn=ep*10
local eX=((c.stats and c.stats[5]or 5)-5)*4
local eP=x.curVolume(c)>35 and-18 or 0
local bO=C(fk+gn+eX+eP,5,85)local D=aN(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local y=D<=bO
local ai=nil
if y then
local bk,aU=h.city(a.hero),{}for f,i in ipairs(h.Cities())do
if not i.ghost and f~=h.S(a.hero)and(not bk or bk.roadNet==i.roadNet)then
local bs=h.routeSteps(i.cells[1])if bs and bs>=2 and bs<=10 then aU[#aU+1]=i.cells[1]end
end
end
for U,O in ipairs(aU)do if O==a.sel then ai=O end end
ai=ai or aU[aN(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),l(1,#aU))]if not ai then y=false end
end
local W=y and(b(false,'Driver offered a lift to ')..h.shortPlace(ai))
or b(false,'No one stopped this hour (wait 1h to try again).')I.hitchKey=d7
I.hitchRes={ok=y,msg=W,destHex=ai}return y,W,ai
end
end,
[37]=function(m,x,b,I,a,h,dY,l,E,dr)
return function()local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)I.syncHere()a.header(b(false,'Travel'),h.shortPlace(a.hero))
a.tabs({b(false,'Tickets'),b(false,'Vehicles'),b(false,'Hitchhike')})if a.filter==1 then
local ce=h.S(a.sel)if not f then
a.wrap(b(false,'Ticket offices are only in settlements.'),216,444,26)elseif not ce or ce==f then
a.bold(16,210,b(false,'Where you can go from here:'),448,19)local bp={}for B,i in ipairs(h.Cities())do
if B~=f and not i.ghost then
local ah
for U,V in ipairs(I.listTickets(f,B))do if V.seats>=0 and(not ah or V.fare<ah.fare)then ah=V end end
if ah then bp[#bp+1]={i,ah}end
end
end
table.sort(bp,function(F,e)return F[2].fare<e[2].fare end)if#bp==0 then a.wrap(b(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local p,G=a.pager(716,#bp,7)for u=p,G do
local i,V=bp[u][1],bp[u][2]local e=242+(u-p)*67
a.card(8,e,464,62,function()a.sel=i.cells[1];a.page=1 end)a.bold(16,e+7,h.title(i),330,20)a.text(16,e+35,V.title..' · ~'..V.hours..b(false,' h')..' · '..h.title(h.Countries()[i.country]),340,16)
a.bold(366,e+18,b(false,'from $')..V.fare,96,20,true)end
else
a.bold(16,212,b(false,'To ')..h.title(h.Cities()[ce]),290,21)a.btn(320,206,152,42,b(false,'Other towns'),function()a.sel=a.hero end)local co=I.listTickets(f,ce)
if#co==0 then
a.wrap(b(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for H,V in ipairs(co)do
local e=258+(H-1)*96
a.card(8,e,464,88)a.bold(16,e+8,V.title,316,20)if V.seats<0 then
a.text(16,e+42,b(false,'No passenger service'),316,18)else
a.text(16,e+36,'$'..V.fare..' · '..b(false,'takes ')..V.hours..b(false,' h')..(V.overnight and b(false,', overnight')or''),316,18)
a.text(16,e+60,V.seats>0 and(b(false,'seats left: ')..V.seats)or b(false,'sold out today'),316,17)if V.seats>0 then
a.btn(334,e+16,128,56,b(false,'Buy'),function()dY(h.Cities()[V.toCid].cells[1],function()local y,W=I.buyTicket(V)
if not y then a.err=W end
end)end)end
end
end
end
elseif a.filter==2 then
local bk=I.vehiclesAt(a.hero)local e=208
local p,G=a.pager(716,#bk,2)for H=p,G do
local r=bk[H]local bF=I.tank(r)a.card(8,e,464,162)a.bold(16,e+7,I.name(r)..(r.id==I.activeVid and b(false,' · in use')or''),448,20)
a.text(16,e+33,b(false,'condition ')..r.cond..'/10'..(r.kind=='car'and(b(false,' · fuel ')..r.fuel..'/'..bF)or'')..b(false,' · cargo +')..I.spec(r)[11]..b(false,' kg'),448,17)local F,Y=14,e+56
local function aV(c9,fo)a.btn(F,Y,148,46,c9,fo);F=F+152;if F>400 then F,Y=14,Y+52 end end
if r.kind=='car'and r.fuel<bF then aV(b(false,'Fuel $5'),function()I.activeVid=r.id;local y,w=I.refuelOrRepair(r);a.err=not y and w or nil end)end
if r.cond<9 then
if f then aV(b(false,'Garage $')..I.fixCost(r),function()a.Fix.service(r)end)end
if r.kind=='boat'or not f then if a.Items.hasItem(9)and(r.kind~='car'or r.fuel>=bF)then aV(b(false,'From parts'),function()local y,w=I.refuelOrRepair(r);a.err=not y and w or nil end)end end
if r.kind~='boat'then aV(b(false,'Yourself · 2 h'),function()a.Fix.garage(r)end)end
end
if r.id~=I.activeVid then aV(b(false,'Use it'),function()m.tx(function()I.activeVid=r.id;I.syncHere();h.updateRoutes()end)end)end
if f then
aV(b(false,'Sell $')..I.value(r),function()a.confirm(b(false,'Sell: ')..I.name(r)..'?',b(false,'You will get ')..a.dollars(I.value(r))..'.',function()a.Market.sellVehicle(r)end,b(false,'Sell'))
end)end
e=e+170
end
if#bk==0 then e=a.wrap(b(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if f and g and not g.ghost then
a.btn(8,574,464,62,b(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#I.vehicles>#bk then a.btn(8,644,464,62,b(false,'Where the rest is: my places'),a.go('spots'))end
else
local y,W,ai=I.checkHitchhike()local e=a.wrap(W,216,444,26)if y and ai then
a.btn(8,e+16,464,64,b(false,'Take the ride to ')..h.shortPlace(ai),function()
dY(ai,function()m.tx(function()x.gainCraft(c,8,0)dr(E(12,l(2,(h.routeSteps(ai)or 3))),'ride',ai,'lift')end)end)end)e=e+80
end
a.btn(8,e+16,464,64,b(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then c.energy=l(0,c.energy-3)end
end)end
a.bottom(a.go(f and'place'or'map'))end
end,
[38]=function(o,a,h,C,l,t)
return function(f)local g=h.Cities()[f]if not g then return 10,150,55 end
if not o.cityTax[f]then o.cityTax[f]=10 end
local eg=o.old[f]
if eg then
local u=o.base(f)/C(t((g.pop or 2000)/110)+(g.now or 0)*48,120,1260)o.old[f]=nil;o.treasury[f]=t(eg*u)local w=a.Mayor
if w and o.mayorCid==f and w.debt>0 and not w.debtWk then w.debt=t(w.debt*u);w.debtWk=l(1,t(w.debt/28))end
end
if not o.treasury[f]then o.treasury[f]=t(o.base(f)*3)end
if not o.approval[f]then o.approval[f]=C(g.support or 56,35,75)end
return o.cityTax[f],o.treasury[f],o.approval[f]
end
end,
[39]=function(o,a,h,l,t)
return function(f)
local g=h.Cities()[f]if not g or g.ghost then return 0,0,0 end
local bG=o.ensureCityGov(f)local cL=o.base(f)local eH=bG>14 and l(0.55,1.0-(bG-14)*0.06)or(bG<8 and 1.10 or 1.0)local bC=t(cL*(bG/10.0)*eH)
local k=g.d or{care=5,clean=5,safe=5}local br=t(cL*0.74+(k.care+k.clean+k.safe)*(cL*0.012))if a.Mayor then br=a.Mayor.spending(f)end
local ag=a.Town and a.Town.revenue(f)or 0
if ag>0 then bC=bC+ag else br=br-ag end
return bC,br,(bC-br)end
end,
[40]=function(x,am,o,a,h,C,K,l,E,t)
return function(f)
local c=a.person;local g=h.Cities()[f]if not c or not g then return 0,50 end
local ci=o.getFame(f)local fe=((c.edu or 1)-1)*5
local eY=(c.stats and c.stats[5]or 5)*2
local fv=K(x.craftLevel(c,16)*0.28)local f8=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or o.campPts or 0)
local c0=0
for U,i in ipairs(am.contacts)do if i.cid==f and(i.trust or 0)>=50 then c0=c0+1 end end
local d4=C(t(ci*0.4+fe+eY+fv+E(5,c0)*3+f8),5,96)local d5=C(g.support or 52,42,74)
return t(d4*100/l(1,d4+d5)),d5
end
end,
[41]=function(m,x,b,o,a,K,l)
return function(f)local c=a.person
if(a.elapsed or 0)==o.lastSpeechDay then
return false,b(false,'Already spoke today — try tomorrow!')
end
if c.energy<10 then return false,b(false,'Need 10 energy to speak')end
return m.tx(function()if not a.Week.spend(120)then return false,a.err end
o.lastSpeechDay=a.elapsed or 0
c.energy=l(0,c.energy-10)local a3=4+K((c.stats and c.stats[5]or 5)*0.6)
x.gainCraft(c,16,2)local dj=o.addFame(f,a3)o.lastActionMsg=b(false,'Spoke at square! Fame: ')..dj..'/100.'a.log(b(false,'Politics'),o.lastActionMsg)return true
end)end
end,
[42]=function(m,x,b,o,a,h)
return function(f)
local c=a.person;local g=h.Cities()[f]local M=18+(g and g.class or 1)*8
if c.cash<M then return false,b(false,'Campaign costs ')..a.dollars(M)end
if(a.elapsed or 0)-o.lastAdsDay<3 then return false,b(false,'Leaflets are still up — next batch in a couple of days.')end
return m.tx(function()o.lastAdsDay=a.elapsed or 0
c.cash=c.cash-M
local dj=o.addFame(f,12)x.gainCraft(c,16,3)o.lastActionMsg=b(false,'Published campaign ads! Fame: ')..dj..'/100.'
a.log(b(false,'Politics'),o.lastActionMsg)return true
end)end
end,
[43]=function(m,b,o,a,h,C,aN)
return function(f,cG)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost then return false end
if(c.edu or 1)<2 then return false,b(false,'Need school certificate (2/4)')end
if not cG and o.getFame(f)<25 then return false,b(false,'Need 25/100 town fame')end
if o.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if not cG and(a.elapsed or 0)-o.lastRunDay<182 then
return false,b(false,'Next election in ')..(182-(a.elapsed or 0)+o.lastRunDay)..b(false,' days')end
if not cG and c.cash<25 then return false,b(false,'Registration fee $25')end
return m.tx(function()if not cG then c.cash=c.cash-25 end
o.lastRunDay=a.elapsed or 0
local cC=o.pollSupport(f)local gw=aN(f*43,(a.elapsed or 0)+811,11)-6
local cj=C(cC+gw,8,94)if cj>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
o.ensureCityGov(f)
o.mayorCid=f
o.termWeeksLeft=52
o.approval[f]=C(cj+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b(false,'Mayor of ')..h.title(g)o.lastActionMsg=b(false,'ELECTED MAYOR ('..cj..'%)!')
a.log(b(false,'Election'),o.lastActionMsg)return true
else
o.addFame(f,5)o.lastActionMsg=b(false,'Got '..cj..'% (need 51%).')a.log(b(false,'Election'),o.lastActionMsg)
return false,o.lastActionMsg
end
end)end
end,
[44]=function(m,b,o,a,C)
return function(f,cc)if o.mayorCid~=f then return false end
o.ensureCityGov(f)if o.lastDecree.tax==(a.elapsed or 0)then return false,b(false,'Taxes change at most once a day.')end
local eh=o.cityTax[f]local di=C(eh+cc,4,20)if di==eh then return false end
return m.tx(function()o.cityTax[f]=di
o.lastDecree.tax=a.elapsed or 0
local eJ=cc>0 and(-cc*2)or(-cc)o.changeApproval(f,eJ)
o.lastActionMsg=b(false,'Local tax set to '..di..'% (approval '..o.approval[f]..'%).')a.log(b(false,'Mayor'),o.lastActionMsg)return true
end)end
end,
[45]=function(m,_,b,o,a,h,E)
return function(f,aw)local g=h.Cities()[f]if o.mayorCid~=f or not g then return false end
local U,b6=o.ensureCityGov(f)local M=o.big(f,aw=='care'and 220 or aw=='edu'and 250 or 190)if b6<M then
return false,b(false,'City treasury lacks funds (need '..a.dollars(M)..', have '..a.dollars(b6)..')!')end
if(a.elapsed or 0)-(o.lastDecree[aw]or-99)<14 then
return false,b(false,'Work is under way. Next order in two weeks.')end
return m.tx(function()o.treasury[f]=b6-M
o.lastDecree[aw]=a.elapsed or 0
local p=o.acts[f]or{};o.acts[f]=p
local cS=p[aw]and p[aw][1]or 0
p[aw]={E(4,cS+2),26}_.refresh()local k,dp=g.d,aw=='care'and 5 or aw=='clean'and 4 or aw=='safe'and-2 or 6
o.changeApproval(f,dp)local gH=aw=='care'and b(false,'Hospitals: care ')..k.care..'/10'
or aw=='clean'and b(false,'Water and streets: ')..k.clean..'/10'or aw=='safe'and b(false,'Patrols: safety ')..k.safe..'/10'or b(false,'Schools and university funded')o.lastActionMsg=gH..' · -'..a.dollars(M)..b(false,' treasury · approval ')..(dp>0 and'+'or'')..dp..'%'
a.log(b(false,'Mayor'),o.lastActionMsg)return true
end)end
end,
[46]=function(m,_,b,o,a,h,l)
return function()
local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost then a.screen=f and'place'or'map';return end
local c8=(o.mayorCid==f)local cm=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==f and a.Jobs.current.craftId==16)
if c8 and m.screens.mayor_office then a.screen='mayor_office';return end
local ci=o.getFame(f)local en=o.pollSupport(f)a.header(c8 and b(false,'Mayor office')or b(false,'Town Hall'),h.title(g))local e=72
if c8 or cm then
local bG,b6,eK=o.ensureCityGov(f)local bC,br,ef=o.cityBudgetNumbers(f)a.card(8,e,464,134)a.bold(16,e+8,b(false,'Treasury ')..a.dollars(b6)..b(false,' · weekly ')..(ef>=0 and'+'or'')..a.dollars(ef),444,20)
a.text(16,e+38,b(false,'taxes ')..a.dollars(bC)..b(false,' · spending ')..a.dollars(br)..b(false,' · tax rate ')..bG..'%',444,17)a.bar(e+64,b(false,'Approval'),eK,100)a.text(16,e+104,b(false,'Care ')..g.d.care..b(false,' · Clean ')..g.d.clean..b(false,' · Safety ')..g.d.safe,444,17)
e=e+142
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
else
a.card(8,e,464,62)a.bold(16,e+8,b(false,'Mayor: ').._.mayor(g),444,20)a.text(16,e+36,b(false,'Only staff and the mayor see the budget.'),444,16)
e=e+70
if o.lastActionMsg then e=a.wrap(o.lastActionMsg,e+2,444,22,3)+6 end
end
a.bar(e+4,ci<0 and b(false,'A bad name')or b(false,'Your fame'),math.abs(ci),100)a.bar(e+40,b(false,'Votes for you'),en,100)
e=e+84
a.btn(8,e,464,58,b(false,'Speak in the square · 2 h, 10 energy'),function()local y,w=o.giveSpeech(f);a.err=not y and w or nil
end)a.btn(8,e+66,464,58,b(false,'Leaflets and press · $')..(18+g.class*8)..b(false,' · +12 fame'),function()
local y,w=o.runCampaignAds(f);a.err=not y and w or nil
end)local bN=a.Mayor and a.Mayor.camp
if bN and bN.cid==f then
a.bold(16,e+136,b(false,'You are a candidate. Days to the vote: ')..l(0,bN.day-(a.elapsed or 0)),448,20)
a.text(16,e+164,b(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,e+132,464,58,b(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(f)),function()
a.confirm(b(false,'Run for mayor?'),b(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..en..b(false,'%, you need 51%. If you win, you leave your job.'),function()
local y,w=a.Mayor.nominate(f);a.err=not y and w or nil
end,b(false,'Run'))end)end
if not cm then a.btn(8,e+198,228,52,b(false,'Vacancies'),function()a.open('jobs',3)end)end
a.btn(cm and 8 or 244,e+198,cm and 464 or 228,52,b(false,'Give to the town'),function()a.Purse.go('gift')end)
if not(bN and bN.cid==f)then
local Y=e+256
a.bold(16,Y,b(false,'What a candidate needs'),448,18);Y=Y+25
for U,i in ipairs(a.Mayor.checks(f))do if Y<664 then a.text(16,Y,(i[2]and'+ 'or'- ')..i[1],448,17);Y=Y+22 end end
end
a.bottom(a.go('place'))
end
end,
[47]=function(a,h)
return function()local P={}local bT,bU=h.xy(a.hero)for f,i in ipairs(h.Cities())do
if not i.ghost and i.services and i.services[3]and i.services[3].open>0 then
local bh,ao=h.xy(i.cells[1])local aK=math.abs(bT-bh)+math.abs(bU-ao)local bs=h.routeSteps(i.cells[1])local M=h.routeCost(i.cells[1])P[#P+1]={cid=f,city=i,dist=aK,steps=bs,cost=M,hex=i.cells[1]}end
end
table.sort(P,function(p,G)return(p.cost or 9999)<(G.cost or 9999)end)
return P
end
end,
[48]=function(m,s,x,am,b,a)
return function(f)local c=a.person;local v,W=s.localClinicState(f)if v~='open'then return false,W end
local bx=6+(c.illness or 0)*4
if c.cash<bx then return false,b(false,'Visit costs ')..a.dollars(bx)end
if s.visitDay==a.elapsed then return false,b(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()s.visitDay=a.elapsed
c.cash=c.cash-bx
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
x.heal(c,12)s.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=f,}am.record(f,'clinic',b(false,'Visit $')..bx,b(false,'clinic'),true)return true
end)end
end,
[49]=function(m,s,x,b,a)
return function(f)local c=a.person;local v,W=s.localClinicState(f)if v~='open'then return false,W end
if(a.elapsed or 0)-s.charityDay<7 then return false,b(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return m.tx(function()s.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
x.heal(c,5)s.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=f}
return true
end)end
end,
[50]=function(b,a,h)
return function(f,fp)local c=a.person;local g=h.Cities()[f]if not g or g.ghost then return nil end
local aM=fp or((c and c.edu or 1)+1)if aM>4 then return nil end
if aM==2 then
if(g.services and g.services[1]and g.services[1].open>0)or(g.class or 1)>=2 and not a.Works.lacks(f,1)then
return{targetEdu=2,name=b(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif aM==3 then
if(g.class or 1)>=2 then
return{targetEdu=3,name=b(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(g.services and g.services[10]and g.services[10].open>0)then
return{targetEdu=3,name=b(false,'Correspondence college'),classes=14,fee=46}end
elseif aM==4 then
if g.services and g.services[2]and g.services[2].open>0 then
return{targetEdu=4,name=b(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(g.power or 0)>=65 and(g.class or 1)>=2 then
return{targetEdu=4,name=b(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
end,
[51]=function(_,s,a,h,l)
return function(fV)local P={}local bT,bU=h.xy(a.hero)local e4=h.S(a.hero)for f,i in ipairs(h.Cities())do
if f~=e4 and not i.ghost then
local ab=s.availableCourse(f,fV)if ab then
local bh,ao=h.xy(i.cells[1])
local dU=math.abs(bT-bh)+math.abs(bU-ao)local bs=h.routeSteps(i.cells[1])local M=h.routeCost(i.cells[1])local ck=(i.services and i.services[2]and i.services[2].open>0)and true or false
local aH=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(i))or 8
local ap=_ and _.econState and _.econState(i)P[#P+1]={cid=f,city=i,hex=i.cells[1],distKm=l(5,dU*5),steps=bs,sortKey=(M or(dU*12))-(ck and 8 or 0),crs=ab,hasUni=ck,wkRent=aH,econTag=ap and ap.tag or'',}end
end
end
table.sort(P,function(p,G)return p.sortKey<G.sortKey end)return P
end
end,
[52]=function(m,s,b,a,h,l)
return function(ab,b3)local c=a.person
if not ab or s.course then return false end
if b3 then
if not(a.Jobs and a.Jobs.current)then return false,b(false,'Employer required')end
elseif c.cash<ab.fee then
return false,b(false,'Tuition needed: ')..a.dollars(ab.fee)end
return m.tx(function()if not b3 then c.cash=c.cash-ab.fee end
local fF=l(0,(c.stats and c.stats[4]or 5)-5)local f0=l(4,ab.classes-fF)
s.course={targetEdu=ab.targetEdu,cid=h.S(a.hero)or 1,name=ab.name,classesNeed=f0,classesDone=0,missed=0,sponsored=b3 and true or false,bondWeeks=b3 and 8 or 0,fee=ab.fee,}if b3 then s.bond={weeks=8,fee=ab.fee}end
return true
end)end
end,
[53]=function(m,a,l,E,bD)
return function(X,bd)local c=a.person
if X then bd=E(bd,bD((X.principal or 0)+(X.accruedInt or 0)))end
if not X or not c or bd<=0 or c.cash<math.ceil(bd)then return false end
return m.tx(function()local eW=math.ceil(bd)c.cash=c.cash-eW
local ek=E(X.accruedInt or 0,bd)
X.accruedInt=bD((X.accruedInt or 0)-ek)local f9=bD(bd-ek)X.principal=l(0,bD(X.principal-f9))X.stage=0
X.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[54]=function(s,a,K,l)
return function()local bV=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bV=bV+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for U,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal then bV=bV+l(0,d.lastProfit or 0)end end
local an=K(bV*8/10)*10
for U,d in ipairs(a.Biz and a.Biz.firms or{})do if not d.illegal and d.cond>0 then an=an+K(a.Biz.liquidationValue(d)/20)*10 end end
for U,ax in ipairs(s.loans)do if ax.kind=='biz'then an=an-ax.principal end end
an=l(0,K(an/10)*10)if a.person.traits and a.person.traits.record then an=K(an/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then an=l(1000,an)end
return an
end
end,
[55]=function(s,a,h,l)
return function(M,cO)local ag,S,aX=s.finance(M)local c=a.person
if not ag or c.cash<ag then return false,aX end
c.cash=c.cash+S
local y,aj=cO()if not y then c.cash=c.cash-S;return false,aj end
local B=1
for u=#s.loans,1,-1 do if s.loans[u].principal<=0 then table.remove(s.loans,u)end end
for U,ax in ipairs(s.loans)do B=l(B,ax.id+1)end
s.loans[#s.loans+1]={id=B,country=h.C(a.hero),principal=S*1.0,rate=0.08,accruedInt=0.0,weeklyPay=aX,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,aj
end
end,
[56]=function(m,s,b,a,h,K,l,bD)
return function(dn,gk,gF,af,fy)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if not c or not f or not g or g.ghost then return false,b(false,'Need a town bank')end
local d0=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local fx=a.Items and next(a.Items.ownedHome)~=nil
for u=#s.loans,1,-1 do if s.loans[u].principal<=0 then table.remove(s.loans,u)end end
for U,ax in ipairs(s.loans)do
if ax.kind==(af or'general')then return false,b(false,'You already have such a loan. Pay it off first.')end
end
if af=='student'then
if not fy and not d0 then
return false,b(false,'Student loan requires guarantor (trust 60+) or income')
end
elseif not d0 and not fx then
return false,b(false,'Bank requires verified income or owned property')end
if af~='student'and af~='family'and dn>s.creditLimit()then
return false,b(false,'The bank offers at most ')..a.dollars(s.creditLimit())
end
return m.tx(function()local B=1
for U,ax in ipairs(s.loans)do B=l(B,ax.id+1)end
local X={id=B,country=g.country,principal=bD(dn),rate=gk,accruedInt=0.0,weeklyPay=gF,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=af or'general',
}s.loans[#s.loans+1]=X
c.cash=c.cash+K(dn)return true,X
end)end
end,
[57]=function(m,s,am,b,a,h,C,l)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if not f or not g or g.ghost or not c then return false end
if c.energy<20 then return false,b(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()c.energy=c.energy-10
local a3=12+g.class*8
local bO=s.arrestChance(g,20)local D=a.rollHero(100)if D<=bO then
s.openCase(f,b(false,'Theft'),a3*2,14,3)for U,i in ipairs(am.contacts)do if i.cid==f then i.trust=l(0,i.trust-18)end end
return false,b(false,'Detained! Court hearing scheduled in 3 days.')else
c.cash=c.cash+a3
c.stress=C((c.stress or 0)+8,0,100)return true,b(false,'Stolen $')..a3
end
end)end
end,
[58]=function(x,am,b,a,K,l)
return function()local c=a.person
local P={}local c3,ah=0,nil
c3=a.Items and#a.Items.allProps()or 0
for U,i in ipairs(am.contacts)do if not ah or(i.trust or 0)>ah.trust then ah=i end end
P[#P+1]=b(false,'Lived in the game: ')..K((a.elapsed or 0)/365)..b(false,' y ')..((a.elapsed or 0)%365)..b(false,' d. Weeks worked: ')..(c.weeksExp or 0)..b(false,'.')
P[#P+1]=b(false,'Left behind: ')..a.dollars(c.cash)..(c3>0 and(b(false,', houses: ')..c3)or'')..((a.Biz and#a.Biz.firms>0)and(b(false,', firms: ')..#a.Biz.firms)or'')..'.'local b4,cp=0,0
for u,r in pairs(c.crafts or{})do if r>cp then b4,cp=u,r end end
if cp>0 then P[#P+1]=b(false,'Best craft: ')..x.craftName(b4)..' '..cp..'/100.'end
if ah and ah.trust>=30 then P[#P+1]=b(false,'Remembered by: ')..ah.name..'.'end
if a.Past then
local aQ={}for H=2,#a.Past.life do local aj=a.Past.life[H];if aj[4]then aQ[#aQ+1]=aj[2]..': '..aj[3]end end
for H=l(1,#aQ-2),#aQ do P[#P+1]=aQ[H]end
end
if a.Story and a.Story.epitaphLine then local Q=a.Story.epitaphLine();if Q then P[#P+1]=Q end end
return P
end
end,
[59]=function(m,s,x,b,a,h,l)
return function()local c=a.person;local f=h.S(a.hero)a.header(b(false,'Getting treated'),b(false,'Health ')..c.health..'/100 · '..x.illName(c.illness)..(s.recovery and(b(false,' · recovering, ')..s.recovery.daysLeft..b(false,' d'))or''))
local e=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,e,464,56,b(false,'Take your medicine (have ')..c.meds..')',function()m.tx(function()c.meds=c.meds-1;c.illness=l(0,c.illness-1);x.heal(c,6)end)end)e=e+64
end
if f then
local v,W=s.localClinicState(f)a.bold(16,e+4,h.title(h.Cities()[f])..': '..W,448,18)e=e+34
if v=='open'then
local bx=6+(c.illness or 0)*4
a.btn(8,e,228,60,b(false,'See a doctor · 2 h · $')..bx,function()local y,w=s.visitClinic(f);a.err=y and b(false,'The doctor examined you and prescribed treatment.')or w
end)a.btn(244,e,228,60,b(false,'Free queue · 5 h'),function()local y,w=s.charityVisit(f);a.err=y and b(false,'You were seen for free. Recovery will be slower.')or w
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b(false,'Other hospitals nearby'),448,18)e=e+36
local co=s.findNearestClinics()local S=0
for U,O in ipairs(co)do
if O.cid~=f and S<4 and e+76<=684 then
S=S+1
local fh=O.cost and x.stepEnergy(c,O.cost)or 999
local cU=(c.illness or 0)>=2 or c.health<=35 or fh>c.energy
a.card(8,e,464,72)a.bold(16,e+8,h.title(O.city),310,19)a.text(16,e+38,(O.steps and(b(false,'on foot, steps: ')..O.steps)or b(false,'by transport only'))..(cU and b(false,' · walking is risky')or''),316,17)
a.btn(334,e+10,130,52,cU and b(false,'Tickets')or b(false,'Route'),function()a.sel=O.hex
if cU and f then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if S==0 then a.text(16,e,b(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(f and'place'or'hero'))end
end,
[60]=function(m,s,x,am,b,a,h,K,fw,l,E,gb)
return function(cx)local c=a.person;local f=h.S(a.hero);local g=h.city(a.hero)if f and g and g.ghost then f=nil end
a.header(cx==1 and b(false,'Study')or cx==2 and b(false,'Bank')or b(false,'Court and law'),f and h.title(g)or nil)
if cx==1 then
local f_=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,b(false,'Education: ')..f_[c.edu or 1]..' ('..(c.edu or 1)..b(false,' of 4) · intellect ')..(c.stats and c.stats[4]or 5),448,18)
local e=106
if s.course then
local i=s.course
local bM=h.Cities()[i.cid]local es=(f==i.cid)a.bold(16,e,i.name..(bM and(' · '..h.title(bM))or''),448,19)a.bar(e+30,b(false,'Lessons'),i.classesDone,i.classesNeed)e=a.wrap(es and b(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..i.missed..'.'
or b(false,'You left the study town: classes are missed. Missed: ')..i.missed..'.',e+72,444,24)+8
if es then
a.btn(8,e,464,58,b(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if s.lastSelfStudyDay==a.elapsed then a.err=b(false,'You have already studied today.');return end
if c.energy<24 then a.err=b(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
s.lastSelfStudyDay=a.elapsed or 0
c.energy=l(0,c.energy-16)i.classesDone=i.classesDone+1
if i.classesDone>=i.classesNeed then fw(i)end
end)elseif f and s.availableCourse(f,i.targetEdu)then
a.btn(8,e,464,58,b(false,'Transfer here · $12'),function()
if c.cash<12 then a.err=b(false,'You need $12.');return end
m.tx(function()c.cash=c.cash-12;i.cid=f end)end)elseif bM then
a.btn(8,e,464,58,b(false,'Way back: ')..h.title(bM),function()a.sel=bM.cells[1];a.screen='trip'end)
end
a.btn(8,e+66,464,54,b(false,'Drop out'),function()a.confirm(b(false,'Drop out?'),b(false,'Finished lessons and the fee are lost.'),function()m.tx(function()s.course=nil end)end,b(false,'Drop out'))
end)if s.bond then a.wrap(b(false,'Your employer paid: work ')..s.bond.weeks..b(false,' more weeks or return part of the fee.'),e+134,444,24)end
elseif(c.edu or 1)>=4 then
e=a.wrap(b(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),e,444,26)+10
if f and g.services and g.services[2]and g.services[2].open>0 then
a.btn(8,e,464,60,b(false,'University seminar · $35, 3 h, 16 energy'),function()if s.lastSelfStudyDay==a.elapsed then a.err=b(false,'Enough science for today.');return end
if c.cash<35 or c.energy<20 then a.err=b(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
s.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
x.gainCraft(c,13,5);x.gainCraft(c,14,3)end)end
else
local aM=(c.edu or 1)+1
local ab=f and s.availableCourse(f,aM)if ab then
a.bold(16,e,ab.name,448,20)e=a.wrap(b(false,'Lessons: ')..ab.classes..b(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),e+30,444,24)+8
a.btn(8,e,464,60,b(false,'Enroll and pay · $')..ab.fee,function()local y,w=s.enroll(ab,false);a.err=not y and w or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b(false,'Let the employer pay · 8 weeks bond'),function()
local y,w=s.enroll(ab,true);a.err=not y and w or nil
end)e=e+68
end
elseif f then
e=a.wrap((aM==4 and b(false,'A university')or aM==3 and b(false,'A college')or b(false,'A school'))..b(false,' is not available here.'),e,444,26)+4
end
local cv=s.findNearestSchools(ab and 4 or aM)if not(ab and aM==4)and#cv>0 then
a.bold(16,e+6,ab and b(false,'Where the university is:')or b(false,'Nearest towns that teach it:'),448,18)
e=e+34
for H=1,E(4,#cv)do
if e+72<=772 then
local Q=cv[H]a.card(8,e,464,70)a.bold(16,e+8,h.title(Q.city)..' · ~'..Q.distKm..b(false,' km'),320,19)a.text(16,e+38,b(false,'fee $')..Q.crs.fee..b(false,' · room $')..Q.wkRent..b(false,'/wk · ')..Q.econTag,320,17)
a.btn(340,e+9,124,52,b(false,'Route'),function()a.sel=Q.hex;a.screen='trip'end)e=e+78
end
end
elseif not ab and#cv==0 then
a.wrap(b(false,'Nobody teaches it nearby. Try later: schools open and close.'),e+8,444,24)
end
end
elseif cx==2 then
local e=74
local dJ=false
for U,X in ipairs(s.loans)do
if X.principal>0 and e<480 then
dJ=true
local b5=X.principal+X.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(X.kind=='family'and b(false,'Family debt')or X.kind=='student'and b(false,'Student loan')or X.kind=='biz'and b(false,'Business loan')or b(false,'Loan'))..' · '..(b5<10000 and string.format('$%.2f',b5)or a.dollars(math.ceil(b5))),444,20)
local gv=({[0]=b(false,'on time'),b(false,'overdue'),b(false,'second notice'),b(false,'wage garnishment'),b(false,'court order')})[E(4,X.stage or 0)]a.text(16,e+34,gb(X.rate)..b(false,' a year · ')..a.money(X.weeklyPay)..b(false,'/wk · ')..gv,444,17)
a.btn(14,e+60,224,46,b(false,'Pay ')..a.money(l(25,X.weeklyPay*4)),function()if not s.payLoan(X,l(25,X.weeklyPay*4))then a.err=b(false,'Not enough money.')end
end)a.btn(242,e+60,224,46,b(false,'Pay off'),function()
if not s.payLoan(X,b5)then a.err=b(false,'You need ')..a.dollars(math.ceil(b5))end
end)e=e+120
end
end
if not dJ then a.text(16,e+4,b(false,'You have no loans.'),448,18);e=e+32 end
if f then
local an=s.creditLimit()e=a.wrap(an>0 and b(false,'The bank offers up to ')..a.dollars(an)..b(false,' at 10.4% a year.')
or b(false,'Without a job, business or house only a student loan is possible.'),e+4,444,24)+8
local F=8
local function dq(S)local Q=10;while S/Q>=100 do Q=Q*10 end;return K(S/Q)*Q end
for U,J in ipairs(an>4000 and{dq(an/4),dq(an/2),dq(an)}or{100,400,1000})do
if J<=an then
a.btn(F,e,149,60,a.money(J),function()local aX=math.ceil(J*(J>4000 and 0.01 or 0.025))a.confirm(b(false,'Take a loan of ')..a.dollars(J)..'?',b(false,'Payment ')..a.dollars(aX)..b(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local y,w=s.takeLoan(J,0.104,aX,'general',false);a.err=not y and w or nil
end,b(false,'Take it'))end)F=F+157
end
end
if F>8 then e=e+70 end
a.btn(8,e,464,60,b(false,'Student loan $120 · 7.5% · $8 a week'),function()
local a2=false
for U,i in ipairs(am.contacts)do if(i.trust or 0)>=60 then a2=true end end
local y,w=s.takeLoan(120,0.075,8,'student',a2);a.err=not y and w or nil
end)else
a.text(16,e+8,b(false,'Banks are only in towns.'),448,18)end
else
local cn=s.countryLaw(h.C(a.hero))local e=76
a.btn(284,68,188,44,b(false,'The code'),a.go('law_code'))a.bold(16,e,h.title(h.Countries()[h.C(a.hero)]or{})or'',260,20)e=a.wrap((cn.betRule==0 and b(false,'Betting is allowed. ')or cn.betRule==1 and b(false,'Betting needs a licence. ')or b(false,'Betting is banned. '))
..(cn.debtArrest and b(false,'Debtors may be jailed for a week. ')or b(false,'No jail for debts. '))..(cn.courtIndep>=7 and b(false,'Courts are independent and a lawyer often helps.')or b(false,'Courts are not independent; a lawyer helps little.')),e+38,444,24)+10
if s.legalCase then
local fH=s.legalCase
e=a.Code.card(fH,e)end
if f then
a.btn(8,e,464,60,b(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(f and'place'or'deals'))end
end,
[61]=function(s,x,b,a)
return function()local c=a.person
if not c then a.screen='start';return end
a.header(b(false,'A life has ended'))a.bold(16,92,c.name,448,30)a.text(16,134,x.birthYear(c)..'–'..a.year,448,22)local e=a.wrap((s.epitaph()..'.'):gsub('%.%.$','.')..(c.deathNote and' '..c.deathNote or''),172,444,26)+8
a.line(14,e,466,e);e=e+10
for U,Q in ipairs(s.lifeSummary())do e=a.wrap(Q,e,444,26)+8 end
local d9=x.bioLines(c)local d3=a.Family and#a.Family.next()or 0
for H=1,#d9 do if e<(d3>0 and 420 or 500)then e=a.wrap(d9[H],e,444,22,2)+6 end end
if d3>0 then a.btn(8,496,464,64,b(false,'Go on: who is next?'),a.go('heir'))end
a.btn(8,568,464,64,b(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,228,58,b(false,'The evening paper'),a.go('obit'))a.btn(244,640,228,58,b(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)
a.btn(8,706,464,58,b(false,'Main screen'),function()a.inGame=false;a.screen='start'end)end
end,
[62]=function(j,b,h,E)
return function(f,ae)local i=h.Cities()[f]if not i or i.ghost then return false,nil end
local G=j.branchDef(ae)if i.now>0 and i.items then
for u=1,E(3,#i.items)do
local a2=i.items[u]if G[9][a2]then return true,h.goods(a2)end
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
[63]=function(j,h)
return function(f,ae)local fM,fL=j.cityProducesBranch(f,ae)local dM,dN,cM=nil,nil,999
local dO=h.Cities()[f]if dO then
local dD,dF=h.xy(dO.cells[1])for dg,cu in ipairs(h.Cities())do
if dg~=f and not cu.ghost then
local y,fu=j.cityProducesBranch(dg,ae)if y then
local dE,dG=h.xy(cu.cells[1])local k=math.abs(dD-dE)+math.abs(dF-dG)
if k<cM then cM,dM,dN=k,dg,fu end
end
end
end
end
return{localOk=fM,localGood=fL,neighborCid=dM,neighborGood=dN,neighborDist=cM}end
end,
[64]=function(j,aA,b,aI,dH,a,h,l,t)
return function(d)local k=aA[d.fmt]or aA[1]if d.illegal then return d.unitCost,d.delivery,b(false,'Shadow channels')end
if(d.supplyMode or 0)==0 then return d.unitCost,d.delivery,b(false,'Standard wholesale')end
local ct=(d.mgrTier and aI[d.mgrTier])and aI[d.mgrTier][6]or 1.0
local ay=j.scanSupplyChain(d.cid,d.prof or 1)if d.supplyMode==1 then
if ay.localOk then
return l(1,t(k[7]*0.75*ct*10)/10),0,b(false,'Local raw (-25%)')else
return l(1,t(k[7]*1.12*ct*10)/10),d.delivery,b(false,'Middlemen (+12%)')end
else
if ay.neighborCid then
local cu=h.Cities()[ay.neighborCid]
local fz=a.Transit and#a.Transit.vehicles>0
local e6=fz and l(2,t(ay.neighborDist*0.6*dH[d.fmt]))or l(5,t(ay.neighborDist*1.3*dH[d.fmt]))return l(1,t(k[7]*0.72*ct*10)/10),e6,b(false,'From ')..h.title(cu)
else
return l(1,t(k[7]*1.08*ct*10)/10),d.delivery,b(false,'Distant supply')end
end
end
end,
[65]=function(m,j,aA,b,a,h,C,l,t)
return function(f,au,fE,e5,fq,cN)
local c=a.person;local g=h.Cities()[f];local k=aA[au]if not c or not g or g.ghost or not k then return false,b(false,'Unavailable')end
local d6=fE or 0
local dz=k[4]+d6
if c.cash<dz then return false,b(false,'Need ')..a.dollars(dz)end
local eU=h.Countries()[g.country].rate or 5
local c6=k[13]and not fq
local ae=cN or j.chosenBranch or 1
return m.tx(function()c.cash=c.cash-dz
local B=j.nextId;j.nextId=j.nextId+1
local ay=j.scanSupplyChain(f,ae)
local eR=cN==nil and 0 or((not ay.localOk and ay.neighborCid)and 2 or 1)local bY=e5 or((c6 or au==9 or au<=2)and b(k[2],k[3])or(b(k[2],k[3])..' · '..j.branchName(ae)))local d={id=B,cid=f,fmt=au,prof=ae,name=bY,cash=d6,stock=0,
unitCost=k[7],sellPrice=k[8],priceMode=2,supplyMode=eR,rent=k[9],delivery=k[10],upkeep=k[11],taxPct=c6 and 0 or C(t(eU*0.25),3,12),workers=cN==nil and k[12]or l(1,k[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=j.start(au),conserved=false,cond=9,level=1,illegal=c6,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}j.firms[#j.firms+1]=d
j.selIdx=#j.firms
if a.log then a.log(b(false,'Business'),b(false,'Opened '..bY))end
return true,d
end)end
end,
[66]=function(m,j,_,aA,eC,b,a,h,l,t)
return function(f,u,bH,eL)local c=a.person;local g=h.Cities()[f]if not c or not g or g.ghost or not g.business or not g.business[u]then return false,b(false,'Unavailable')end
for U,cY in ipairs(j.firms)do
if cY.cid==f and cY.acqK==u and cY.acqU==bH then return false,b(false,'Already owned')end
end
local U,U,U,dS,e0=_.company(g,u,bH)local au=u==13 and 5 or 2
local k=aA[au]local cJ=eL or t(k[4]*(e0 and 0.55 or 1.15)*l(2,dS)/8)if c.cash<cJ then return false,b(false,'Asking price: ')..a.dollars(cJ)end
local e9=(u==13 and g.items and eC[g.items[1]])or j.chosenBranch or 1
return m.tx(function()c.cash=c.cash-cJ
local B=j.nextId;j.nextId=j.nextId+1
local bY=u==13 and(b(false,'Plant "')..h.product(g,1)..'»')or select(2,_.shopProfile(g,bH))
local d={id=B,cid=f,fmt=au,prof=e9,name=bY,cash=j.start(au),stock=t(k[5]*k[6]*0.3),unitCost=k[7],sellPrice=k[8],priceMode=2,supplyMode=1,rent=0,delivery=k[10],upkeep=k[11],taxPct=5,workers=k[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=j.start(au),conserved=false,cond=l(3,dS),level=1,illegal=false,acqK=u,acqU=bH,lastSales=0,lastProfit=0,lastEvent='',}j.firms[#j.firms+1]=d
j.selIdx=#j.firms
if a.Town then a.Town.touch();a.Town.settle(f)end
if a.log then a.log(b(false,'Acquisition'),b(false,'Bought '..bY))end
return true,d
end)end
end,
[67]=function(m,j,b,a,be,E)
return function(d)local c=a.person
if not d or d.cond<=0 then return false,b(false,'Enterprise closed')end
if(d.level or 1)>=5 then return false,b(false,'Max level 5 reached!')end
local M=j.upgradeCost(d)
if c.cash<M then return false,b(false,'Upgrade costs ')..a.dollars(M)end
local f1=j.nextWorkshopProduct(d)return m.tx(function()c.cash=c.cash-M
if be(d)then a.Plant.grow(d)else d.level=(d.level or 1)+1 end
d.cond=E(10,(d.cond or 8)+2)
d.lastEvent=(d.level<=3 and not d.illegal)and b(false,'Opened Workshop #'..d.level..': '..f1..'!')or b(false,'Expanded capacity (Lv.'..d.level..')!')if a.log then a.log(b(false,'Expansion'),d.name..' — '..d.lastEvent)end
return true
end)end
end,
[68]=function(m,j,b,a,C,l)
return function(cl)local d=j.firms[cl];local c=a.person
if not d or not c then return false end
local bo=j.liquidationValue(d)return m.tx(function()c.cash=c.cash+bo
if a.Under and a.Under.bookie and a.Under.bookie.cid==d.cid and d.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b(false,'Business Sold'),b(false,'Sold '..d.name..' (+$'..bo..').'))end
table.remove(j.firms,cl)j.selIdx=C(j.selIdx,1,l(1,#j.firms))
return true,bo
end)end
end,
[69]=function(j,aI,a,eT,be,t)
return function(d,ak)if a.jailed and a.jailed()then return false end
if j.pendingEvent or d.illegal or j.retail(d)or d.conserved then return false end
local fT=(d.mgrTier and aI[d.mgrTier])and aI[d.mgrTier][9]or 1.0
local bO=t(14*fT*(be(d)and a.Plant.stats(d).calm or 1))if a.rollHero(100)>bO then return false end
local af=a.rollHero(3)j.pendingEvent=eT(d,af)j.pendingEvent.kind=af
if ak then ak.stopReason=j.pendingEvent.title end
return true
end
end,
[70]=function(m,j,b,a,l)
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
[71]=function(m,j,b,a)
return function(d,f5)local c=a.person
if f5 then return m.tx(function()d.conserved=true;d.rest=0;d.lastEvent=b(false,'Mothballed: no costs.');return true end)end
if d.cond<2 then return false,b(false,'Repair first: the equipment is wrecked.')end
local i=j.reopen(d)if c.cash<i then return false,b(false,'You need ')..a.dollars(i)..'.'end
return m.tx(function()c.cash=c.cash-i;d.conserved=false;d.lastEvent=b(false,'Open again.');return true end)
end
end,
[72]=function(j,aA,b,aI,a,h,be,K,l,fS,E,t)
return function(d,as,ak)if not d or d.cond<=0 then return 0 end
local g=h.Cities()[d.cid]if not g or g.ghost or d.conserved then
d.rest=(d.rest or 0)+1
if d.rest%4==0 or not g or g.ghost then d.cond=l(0,d.cond-1)end
d.lastSales=0;d.lastProfit=0
return 0
end
local fD=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local fB=h.C(a.hero)~=g.country
if(fD or fB)and not d.hasManager then
local aL=d.rent+d.upkeep+(d.workers or 0)*j.workerWeeklyWage(d)d.cash=d.cash-aL
d.lastSales=0;d.lastProfit=-aL
d.lastEvent=b(false,'Nobody in charge: costs -$')..aL
if ak then ak.bizProfit=(ak.bizProfit or 0)-aL end
if d.cash<-j.debtLimit(d)then j.bankrupt(d,ak)end
return d.lastProfit
end
local k=aA[d.fmt]or aA[1]
local aC=j.optimalStaff(d)local ew=k[6]local v=as==nil and be(d)and a.Plant.stats(d)or nil
local dc=v and v.cap or aC*ew
local ei=(not d.hasManager and h.S(a.hero)==d.cid and(d.fmt<=3 or d.fmt==9))and 1 or 0
local cg=E(aC,(d.workers or 0)-(as==nil and a.Works and a.Works.away(d)or 0)+ei)if as~=nil and cg==0 then cg=aC end
local bW=v and K(dc*cg/aC)or cg*ew
local cs=1.0
if v then
local fX=(d.hasManager and({2,3,12})[d.mgrTier]or 1)+v.order
if v.teams>fX then cs=0.62 end
elseif as==nil and(d.level or 1)>=2 and not d.illegal then
local fR=(d.hasManager and d.mgrTier and aI[d.mgrTier])and aI[d.mgrTier][8]or 1
if(d.level or 1)>fR then
cs=0.62
end
end
local aT,bw=d.unitCost,d.delivery
if as==nil then
aT,bw=j.effectiveSupplyCosts(d)if v then bw=K(bw*v.del)end
if a.Town and a.Town.store(d)then bw=K(bw/2)end
if d.illegal then
local gj=j.raidRiskPct(d)if a.rollHero(100)<=gj then
local et=l(0,d.cash)d.cash=0;d.stock=0;d.cond=l(0,d.cond-4);d.conserved=true
d.lastSales=0;d.lastProfit=-et
d.lastEvent=b(false,'POLICE RAID! Seized $'..et..'!')
a.log(b(false,'Raid'),d.name..': '..d.lastEvent)if a.EduLaw then a.EduLaw.openCase(d.cid,b(false,'Illegal enterprise'),90+(d.level or 1)*30,21,3)end
if ak then ak.stopReason=d.lastEvent end
return d.lastProfit
end
end
if d.hasManager and d.stock<bW and d.cash>=aT*5 then
local dh=E(bW-d.stock,K((d.cash*0.72)/aT))if dh>0 then
d.cash=d.cash-t(dh*aT)d.unitCost=aT
d.stock=d.stock+dh
end
end
if ei==1 and a.person and d.stock<bW*0.5 then
local ac=E(bW,K(l(0,d.cash+25)*0.8/l(1,aT)))
if ac>0 then d.cash=d.cash-t(ac*aT);d.unitCost=aT;d.stock=d.stock+ac end
end
fS(d,ak)end
local fj=K(dc*(d.cond/10.0))local gh=(d.fmt>=4 and not d.illegal and not(v and v.power)and((g.power or 70)<40 or a.Works and a.Works.lacks(d.cid,15)))and 0.5 or 1.0
local cr=K(E(d.stock,E(fj,bW))*gh*cs)local a_=1.0
if as==nil then
if(d.idle or 0)>0 then d.idle=d.idle-1;cr=0 end
if(d.boost or 0)>0 then d.boost=d.boost-1;a_=1.2 end
if a.Events and a.Events.bizMult then a_=a_*a.Events.bizMult(d)end
if v then cr=K(E(cr*v.work,d.stock))end
if d.illegal or j.retail(d)then a_=a_*a.Ward.trade(d)end
if d.deal then a_=a_*d.deal.m;d.deal.w=d.deal.w-1;if d.deal.w<=0 then d.deal=nil end end
d.wear=(d.wear or 0)+(v and v.wear or 1)if d.wear>=13 then d.wear=0;d.cond=l(1,d.cond-1)end
end
local fI=as~=nil and 0 or v and v.val or(((d.level or 1)-1)*2)local cy=d.priceMode or 2
local ds=as~=nil and d.sellPrice or((cy==1 and l(aT+0.5,k[8]*0.9)or cy==3 and k[8]*1.2 or k[8])+fI)local gf=cy==1 and 1.28 or cy==3 and 0.74 or 1.0
local fU=(d.hasManager and d.mgrTier and aI[d.mgrTier])and aI[d.mgrTier][7]or 1.0
local cq=1.0
if as==nil then
local fN=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[d.cid])or 10
local gA=fN>14 and 0.82 or 1.0
local ed=a.rollHero(100)cq=(ed<=20 and 0.50 or ed>=82 and 1.25 or 1.0)*gA
end
if as==nil and a.Rival and not d.illegal then local p,G=a.Rival.mult(d);cq,ds=cq*p,ds*G end
local eQ=as or K((v and v.dem or dc)*cq*gf*fU*a_)
local bE=E(cr,l(0,eQ))local dQ=t(bE*d.unitCost)d.stock=d.stock-bE
local b1=t(bE*ds)local aO=j.workerWeeklyWage(d)local da=(d.workers or 0)*aO+(d.hasManager and(d.mgrPay or 30)or 0)local gz=d.illegal and 0 or t(b1*(d.taxPct or 5)/100.0)
local e7=bE>0 and(as~=nil and d.delivery or bw)or 0
local bQ=da+d.rent+e7+d.upkeep+gz+(v and v.keep or 0)d.lastTax=nil
if as==nil and not d.illegal then
local a2,n=b1-dQ-bQ,j.size(d)local S=t(l(0,a2-250*n)*0.25+l(0,a2-1000*n)*0.2)
if S>0 then bQ=bQ+S;d.lastTax=S end
end
d.cash=d.cash+b1-bQ
d.lastSales=b1
d.lastProfit=b1-dQ-bQ
if as==nil then
if bE==0 and(d.workers or 0)>0 then
d.lastEvent=b(false,'Idle: 0 raw stock, paid -$ '..da..' wages!')
elseif(d.workers or 0)>aC then
d.lastEvent=b(false,'Overstaffed by '..((d.workers or 0)-aC)..'!')elseif(d.level or 1)>=2 and cs<1.0 then
d.lastEvent=b(false,'Need senior manager for '..d.level..' workshops!')
else
d.lastEvent=b(false,'Sold '..bE..' u · Payroll -$'..da)end
end
local cW=0
if as==nil and d.autoDiv and d.cash>(d.reserve or j.start(d.fmt))and a.person then
cW=d.cash-(d.reserve or j.start(d.fmt))
d.cash=d.reserve or j.start(d.fmt)a.person.cash=a.person.cash+cW
end
if ak then
ak.bizProfit=(ak.bizProfit or 0)+d.lastProfit
ak.bizDivs=(ak.bizDivs or 0)+cW
end
if as==nil and d.cash<-j.debtLimit(d)then
j.bankrupt(d,ak)end
return d.lastProfit
end
end,
[73]=function(m,eB,j,aA,b,eE,eF,a,h,be,C,K,l,E,t,ba)
return function()local f=h.S(a.hero);local g=h.city(a.hero);local c=a.person
if f and g and g.ghost then f=nil end
a.header(b(false,'My business'),b(false,'Wallet ')..a.dollars(c.cash))a.tabs({b(false,'Mine'),b(false,'Open new'),b(false,'Shadow')})if a.filter==1 then
if#j.firms==0 then
a.wrap(b(false,
'You own nothing yet. A market stall for $350 feeds one person and needs no workers. See "Open new".'),216,444,26)else
j.selIdx=C(j.selIdx,1,#j.firms)local d=j.firms[j.selIdx]local dA=j.effectiveSupplyCosts(d)local aC=j.optimalStaff(d)
local aO=j.workerWeeklyWage(d)local ga=(d.workers or 0)*aO+(d.hasManager and(d.mgrPay or 0)or 0)local ft=h.Cities()[d.cid]a.card(8,206,464,152)a.bold(16,212,d.name,#j.firms>1 and 330 or 444,20)if#j.firms>1 then
a.btn(358,210,106,40,j.selIdx..' / '..#j.firms..' ›',function()j.selIdx=(j.selIdx%#j.firms)+1 end)
end
a.text(16,240,h.title(ft)..' · '..j.activeProductsLine(d),336,17)a.text(16,264,b(false,'Cash ')..a.dollars(d.cash)..b(false,' · raw ')..d.stock..b(false,' · last week ')..a.dollars(d.lastProfit),444,18)a.text(16,290,b(false,'Workers ')..(d.workers or 0)..b(false,' of ')..aC..(a.Works.away(d)>0 and b(false,' (on site ')..a.Works.away(d)..')'or'')..b(false,' · wages ')..a.dollars(ga)..b(false,' · gear ')..d.cond..'/10',444,18)
a.wrap(d.conserved and d.cond>0 and b(false,'Closed, not working.')or d.lastEvent~=''and d.lastEvent or b(false,'Results come on Monday.'),316,444,19,2)if d.cond>0 and d.conserved then
a.btn(8,368,464,60,b(false,'Reopen · ')..a.dollars(j.reopen(d)),ba(function()return j.setConserved(d,false)end))
a.btn(8,436,464,60,b(false,'Repair · ')..a.dollars(j.repairCost(d)),ba(function()return j.repair(d)end))a.btn(8,504,464,60,b(false,'Cash and sale'),a.go('biz_cash'))elseif d.cond>0 then
local ar=aC>=100 and 20 or aC>=20 and 5 or 1
a.btn(8,364,228,50,ar>1 and b(false,'Fire: ')..ar or b(false,'Fire a worker'),function()if(d.workers or 0)>0 then m.tx(function()d.workers=l(0,d.workers-ar)end)end
end)a.btn(244,364,228,50,(ar>1 and b(false,'Hire: ')..ar or b(false,'Hire'))..' · '..a.dollars(aO*ar)..b(false,'/wk'),function()
if(d.workers or 0)>=aC then a.err=b(false,'No more places: an extra worker would be paid for nothing.');return end
m.tx(function()d.workers=E(aC,(d.workers or 0)+ar)end)end)local d8=j.weekNeed(d)-(d.stock or 0)
local ac=d8>0 and l(5,E(d8,K(l(0,d.cash-1)/dA)))or 0
a.btn(8,419,228,50,ac>0 and b(false,'Raw: ')..ac..' · '..a.dollars(t(ac*dA))or b(false,'Raw stock for a week'),ba(function()if ac<=0 then return true end;return j.buyBatch(d,ac)end))
a.btn(244,419,228,50,d.illegal and b(false,'Raid risk ')..j.raidRiskPct(d)..'% ›'or(d.supplyMode==1 and b(false,'Raw: local')or d.supplyMode==2 and b(false,'Raw: imported')or b(false,'Raw: wholesale'))..(d.illegal and''or' $'..dA),function()
if d.illegal then a.Ward.risk(d)else m.tx(function()d.supplyMode=(d.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and eF or eE)[d.priceMode or 2],function()m.tx(function()d.priceMode=((d.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,d.hasManager and d.mgrName or b(false,'Hire a manager'),a.go('biz_mgr'))a.btn(8,529,228,50,b(false,'Repair · ')..a.dollars(j.repairCost(d)),ba(function()return j.repair(d)end))a.btn(244,529,228,50,b(false,'Cash and sale'),a.go('biz_cash'))
if be(d)then
a.btn(8,584,464,50,j.retail(d)and b(false,'The building: departments and counters')or b(false,'The building: workshops and equipment'),function()a.Plant.open(d)end)elseif(d.level or 1)<5 then
local gE=j.upgradeCost(d)local ex=((d.level or 1)<3 and not d.illegal and(b(false,'New shop: ')..j.nextWorkshopProduct(d))or b(false,'Expand capacity'))..' · '..a.dollars(gE)a.btn(8,584,464,50,ex,function()a.confirm(b(false,'Expand?'),ex..b(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),ba(function()return j.upgradeFirm(d)end),b(false,'Expand'))
end)end
a.btn(8,639,464,50,d.illegal and b(false,'The week is counted on Monday')or a.Rival and a.Rival.button(d)or'',function()if not d.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,b(false,'Sell what is left · ')..a.dollars(j.liquidationValue(d)),function()j.closeAndSellFirm(j.selIdx)end)
end
end
elseif not f then
a.wrap(b(false,'You need to be in a living settlement.'),216,444,26)elseif a.filter==2 then
local ae=j.chosenBranch or 1
local gK=j.branchDef(ae)local ay=j.scanSupplyChain(f,ae)
a.btn(8,206,464,56,b(false,'Branch: ')..j.branchName(ae)..'  ›',function()j.chosenBranch=(ae%#eB)+1 end)local e=a.wrap(b(false,'Raw: ')..j.rawName(ae)..'. '..(ay.localOk and(b(false,'Found here (')..ay.localGood..b(false,'), a quarter cheaper.'))
or ay.neighborCid and(b(false,'Bring from ')..h.title(h.Cities()[ay.neighborCid])..'.')or b(false,'Imported only, dearer.')),270,444,23,3)+6
for u,H in ipairs({1,2,3,4,9})do
local k=aA[H]local cE=j.start(H)local M=k[4]+cE
local aV=(g.d and g.d.pop or 0)<k[5]*18
a.btn(8,e+(u-1)*60,464,54,b(k[2],k[3])..' · '..a.money(M)..(aV and b(false,' · town too small')or'')..(a.Power.needs(H)and(a.Power.granted(f,H,ae)and b(false,' · permitted')or b(false,' · permit needed'))or k[12]>0 and(b(false,' · workers ')..k[12])or b(false,' · no workers')),function()
if aV then a.err=b(false,'There are not enough workers and buyers here. You need a bigger town.');return end
if a.Power.needs(H)then a.Power.pick={f=H};a.screen='permit';return end
if c.cash<M then j.credit(M,b(k[2],k[3]),function()return j.openNew(f,H,cE,nil,false,ae)end);return end
a.confirm(b(false,'Open: ')..b(k[2],k[3])..'?',j.branchName(ae)..', '..h.title(g)..'. '..b(false,'Price ')..a.dollars(M)..b(false,', of which ')..a.dollars(cE)..b(false,' goes into the till for raw stock and the first wages.'),function()
local y,w=j.openNew(f,H,cE,nil,false,ae)if y then a.filter=1 else a.err=w end
end,b(false,'Open'))end)end
e=e+5*60
if g.business and g.business[13]and g.business[13].count>0 and e+54<=686 then
a.btn(8,e,464,54,b(false,'Buy the town plant: ')..h.product(g,1),function()
local el=a.Town.plan(f);for H=1,el.n do local aa=el[H];if aa.t=='obj'and aa.k==13 and aa.u==1 then a.Owner.go(f,H);return end end
a.err=b(false,'The plant is already sold.')end)end
else
local e=a.wrap(b(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for cl,au in ipairs({6,7,8})do
local k=aA[au]a.btn(8,e+(cl-1)*70,464,62,b(k[2],k[3])..' · '..a.dollars(k[4]+j.start(au)),function()
if au==6 and a.Under and a.Under.bookie then a.err=b(false,'You already have an office.');return end
a.Ward.choose(au)end)end
end
a.bottom(a.go(f and'place'or'hero'))end
end,
[74]=function(m,b,a)
return function(M,fZ,cO)local c=a.person
local ag,eb,aX=a.EduLaw.finance(M)
if M<3000 or not ag or c.cash<ag then
a.err=b(false,'You are short of ')..a.dollars(M-c.cash)..'.'..(M>=3000 and(ag and b(false,' On credit you need ')..a.dollars(ag)..b(false,' of your own.')or' '..eb)or'');return
end
a.confirm(b(false,'Buy on credit?'),fZ..'. '..b(false,'Your own ')..a.money(ag)..b(false,', the bank lends ')..a.money(eb)..b(false,' at 8% a year, payment ')..a.dollars(aX)..b(false,' a week. After four missed payments the bank sells the business.'),function()
m.tx(function()local y,w=a.EduLaw.buyOnCredit(M,cO)if y then a.filter=1;a.navFilter=true;a.screen='business'else a.err=w;return false end
return true
end)end,b(false,'Take it'))end
end,
[75]=function(j,b,a)
return function()local d=j.firms[j.selIdx]
if not d then a.screen='business';return end
a.header(b(false,'Manager'),d.name)local e=a.wrap(b(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local ge={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local gd={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for H,i in ipairs(j.listManagerCandidates(d.cid,d))do
local eG=d.hasManager and d.mgrTier==i.tier
a.card(8,e,464,112)a.bold(16,e+8,i.name,320,20)a.text(16,e+36,i.role..' · $'..i.salary..b(false,'/wk'),320,17)a.wrap((a.ru and ge or gd)[H],e+62,444,20,2)
if eG then a.text(340,e+16,b(false,'hired'),120,18,true)else a.btn(340,e+8,124,46,b(false,'Hire'),function()j.hireManager(d,i);a.screen='business'end)end
e=e+120
end
if d.hasManager then
a.btn(8,e+4,464,58,b(false,'Dismiss the manager'),function()j.hireManager(d,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end,
[76]=function(m,j,b,a,l,t,ba)
return function()local d=j.firms[j.selIdx];local c=a.person
if not d or not c then a.screen='business';return end
a.header(b(false,'Firm cash'),d.name)a.bold(16,74,b(false,'Firm ')..a.dollars(d.cash)..b(false,'   you ')..a.dollars(c.cash),448,22)
a.text(16,112,b(false,'Put into the firm'),448,18)a.text(16,206,b(false,'Take for yourself'),448,18)local aQ=j.size(d)>=40 and 100 or j.size(d)>=10 and 20 or 1
for H,p in ipairs({50*aQ,250*aQ,1000*aQ})do
local F=8+(H-1)*158
a.btn(F,136,148,56,'+'..a.Purse.short(p),ba(function()return j.transferCash(d,p)end))
a.btn(F,230,148,56,'-'..a.Purse.short(p),ba(function()return j.transferCash(d,-p)end))end
local dv=l(0,(d.cash or 0)-(d.reserve or j.start(d.fmt)))a.btn(8,296,464,58,b(false,'Take all above the reserve · ')..a.dollars(dv),function()
if dv>0 then j.transferCash(d,-dv)else a.err=b(false,'Nothing above the reserve.')end
end)a.btn(8,362,228,58,b(false,'Reserve: ')..a.Purse.short(d.reserve or j.start(d.fmt))..'  ›',function()local D=d.reserve or j.start(d.fmt)
local S=j.start(d.fmt)m.tx(function()d.reserve=D<S and S or D<S*2 and S*2 or D<S*4 and S*4 or D<S*8 and S*8 or t(S/2)end)end)a.btn(244,362,228,58,b(false,'Weekly payout: ')..(d.autoDiv and b(false,'on')or b(false,'off')),function()m.tx(function()d.autoDiv=not d.autoDiv end)
end)if d.cond>0 and not d.conserved then
a.btn(8,440,464,58,b(false,'Mothball (no costs, no profit)'),function()j.setConserved(d,true)end)end
local ea=j.liquidationValue(d)a.btn(8,506,464,62,b(false,'Sell the business · ')..a.dollars(ea),function()
a.confirm(b(false,'Sell the business?'),d.name..'. '..b(false,'You will get ')..a.dollars(ea)..b(false,' including the cash. This cannot be undone.'),function()j.closeAndSellFirm(j.selIdx);a.screen='business'
end,b(false,'Sell'))end)a.bottom(a.go('business'))end
end,
[77]=function(m,b,aF,a,E)
return function(f,cD,f3,fQ)local c=a.person
if not c or cD<=0 or c.cash<cD then return false,b(false,'Not enough cash')end
if(a.elapsed or 0)<(aF.selfBanUntil or 0)then
return false,b(false,'Voluntary self-exclusion active')end
if aF.bookie and aF.bookie.cid==f then
return false,b(false,'Bookmaker cannot bet in own shop')
end
return m.tx(function()c.cash=c.cash-cD
for u=#aF.bets,1,-1 do if aF.bets[u].status~='open'then table.remove(aF.bets,u)end end
aF.betSeq=(aF.betSeq or 0)+1
local B=aF.betSeq
local G={id=B,cid=f,stake=cD,odds10=f3 or 24,matchDay=fQ or((a.elapsed or 0)+(6-E(5,a.weekday()))),
status='open',}aF.bets[#aF.bets+1]=G
return true,G
end)end
end}