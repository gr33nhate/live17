return{[1]=function(b,a,E,s)
return function()local e=a.person
a.header(b(-508))
local l=a.Jobs and a.Jobs.current
local bg=(l and l.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)local bh=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local aV=s(E.foodCost(E.foodPlan)*7)
local al=0
for N,a8 in ipairs(a.EduLaw and a.EduLaw.loans or{})do if a8.principal>0 then al=al+a8.weeklyPay end end
local ba=bg-bh-aV-al
a.bold(16,76,b(-509)..(ba>=0 and'+'or'')..a.dollars(ba),448,24)a.text(16,110,b(-510)..a.dollars(bg)..b(-511)..a.dollars(bh)..b(-512)..a.dollars(aV)..(al>0 and(b(-513)..a.dollars(al))or''),448,17)
local function bU(f,b2,_,aE,bV)a.bold(16,f,b2,448,18)for K,aM in ipairs(_)do
local I=8+(K-1)*157
a.btn(I,f+26,150,60,aM[2],function()bV(aM[1])end)if aM[1]==aE then a.box(I+3,f+29,144,54);a.ink(I+6,f+78,138,5)end
end
end
bU(146,b(-514),{{'mentor',b(-515)},{'normal',b(-58)},{'hard',b(-516)}},E.tempo,function(h)E.tempo=h;a.dirty=true end)
a.text(16,236,E.tempo=='mentor'and b(-517)or E.tempo=='hard'and b(-518)or b(-519),448,17)
a.bold(16,268,b(-520),448,18)a.btn(8,294,464,60,a.Feast.name(E.foodPlan)..' · '..a.dollars(aV)..b(-521),a.go('table'))local aX,bW,av,v=E.balance(e)a.line(14,368,466,368)a.bold(16,378,b(-522)..': '..(aX>=0 and b(-523)or b(-524)),448,20)
local z=b(-525)..bW..b(-526)..av..(v>0 and(b(-527)..v)or'')..'. 'if aX<0 then z=z..(av<=24 and b(-528)or b(-529))end
a.wrap(z,408,444,25,3)local aK=E.remainingDays
if aK>0 then
a.btn(8,490,464,58,b(-530)..aK,function()E.advanceTurn(aK)end)end
a.btn(8,556,228,64,b(-531),function()E.advanceTurn(7)end)
a.btn(244,556,228,64,b(-532),function()a.confirm(b(-533),b(-534),function()E.advanceTurn(30)end,b(-535))
end)a.bottom(a.go('deals'))end
end,
[2]=function(M,k,a,g,X,n,y)
return function(Y,bQ)local H={}local bH,bI=g.xy(a.hero)for c,q in ipairs(g.Cities())do
if c~=Y and not q.ghost then
local Q=M.econState and M.econState(q)or{id='stable',tag=''}if Q.id~='decline'then
local G=k.listVacancies(c,bQ,false)if#G==0 then G=k.listVacancies(c,nil,false)end
if#G>0 then
local at={}for N,h in ipairs(G)do
if not a.person or(a.person.edu or 1)>=(h.reqEdu or 1)then at[#at+1]=h end
end
local aP=#at>0 and at or G
table.sort(aP,function(w,O)return w.weeklyPay>O.weeklyPay end)local C=aP[((c-1)%y(3,#aP))+1]local bu,bv=g.xy(q.cells[1])local aZ=n(5,(math.abs(bH-bu)+math.abs(bI-bv))*5)local v=g.routeCost(q.cells[1])or(aZ*3)local bG=(q.services and q.services[2]and q.services[2].open>0)and true or false
local b1=Q.id=='boom'and 220 or Q.id=='stable'and 120 or 40
H[#H+1]={cid=c,city=q,hex=q.cells[1],distKm=aZ,econId=Q.id,econTag=Q.tag,count=#G,sample=C,hasUni=bG,score=b1+C.weeklyPay-X(v*0.8),}end
end
end
end
table.sort(H,function(w,O)return w.score>O.score end)return H
end
end,
[3]=function(k,a)
return function()local l=k.current;local e=a.person
if not l or not e or(l.weeksWorked or 0)<2 then return nil end
local bj=k.listVacancies(l.cid,nil,true)local C=nil
for N,h in ipairs(bj)do
if h.craftId==l.craftId and(k.role(h.roleId)[2]=='mil')==(k.role(l.roleId)[2]=='mil')and(h.tier or 1)>(l.tier or 1)and h.weeklyPay>l.weeklyPay then
local o=k.evaluate(e,h)if o and(not C or h.weeklyPay>C.weeklyPay)then C=h end
end
end
return C
end
end,
[4]=function(p,k,aj,b,a)
return function(r)local e=a.person
local o,N,z=k.evaluate(e,r)if not o then return false,z end
return p.tx(function()local bZ=k.current and k.current.lastShiftDay
if k.current then k.quit(k.current.cid==r.cid and k.current.employer==r.employer)end
k.current={lastShiftDay=bZ,cid=r.cid,roleId=r.roleId,craftId=r.craftId or 3,
posTitle=r.title,tier=r.tier or 1,employer=r.employer,basePay=r.basePay or r.weeklyPay,weeklyPay=r.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=r.load,leaveUntil=0,idle=0,raises=0,}e.job=r.roleId
e.jobTitle=r.title..' · '..r.employer
aj.record(r.cid,'jobs',r.title..' $'..r.weeklyPay..b(-369),r.employer,true)a.lastMsg=b(-669)..r.title..' ($'..r.weeklyPay..b(-670)if a.log then a.log(b(-666),b('0AV'..r.title..' ('..r.employer..', $'..r.weeklyPay..'0AW','0AX'..r.title))end
return true
end),z
end
end,
[5]=function(p,k,b,a,y,s)
return function()local l=k.current;local e=a.person
if not l or not k.leaveCallback then a.screen='map';return end
local a_=s(l.weeklyPay*y(5,l.shiftsDone or 0)/5)a.header(b(-674))a.card(8,72,464,128)a.bold(16,82,(l.posTitle or b(-675))..' ('..l.employer..')',444,19)a.wrap(b('0Aa'..l.weeklyPay..'0Ab'..k.leaveDestName..'0Ac',
'0Ad'..l.weeklyPay..'0Ae'..k.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,b('0Af'..a_..'0Ag','0Ah'..a_..'0Ai'),function()
local aD=k.leaveCallback;k.leaveCallback=nil
a.screen='map'p.tx(function()k.quit()end)aD()end)local aY=(l.weeksWorked or 0)>=1 or(l.tier or 1)>=2 or e.hasRec
a.btn(8,304,464,68,aY and b(-685)
or b(-686),function()if not aY then a.err=b(-687);return end
local aD=k.leaveCallback;k.leaveCallback=nil
a.screen='map'p.tx(function()l.leaveUntil=(a.elapsed or 0)+7 end)aD()end)a.btn(8,384,464,64,b(-688),function()k.leaveCallback=nil;a.screen='place'end)end
end,
[6]=function(p,M,A,k,b,a,g,X,y)
return function()local c=g.S(a.hero);local j=g.city(a.hero);local e=a.person
if not c or not j then a.screen='place';return end
local Q=M.econState and M.econState(j)or{id='stable',tag=b(-44)}a.header(b(-765),g.title(j)..' · '..Q.tag)a.tabs({b(-766),b(-767),b(-125),b(-768)})
local aC=a.filter or 1
if aC==4 then
a.bold(16,208,b(-769),448,18)local H=k.findRegionalLeads(c,nil)if#H==0 then
a.wrap(b(-770),238,444,20)
else
local w,O=a.pager(716,y(#H,15),5)for K=w,O do
local x=H[K];local f=236+(K-w)*95
local b3=x.hasUni and b(-771)or''a.card(8,f,464,88)a.bold(16,f+7,g.title(x.city)..' ['..x.econTag..'] · ~'..x.distKm..b(-772)..b3,322,17)
a.text(16,f+34,x.sample.title..' · $'..x.sample.weeklyPay..b(-369),322,16)a.text(16,f+58,x.sample.employer..b(-773)..x.count,322,16)a.btn(338,f+18,124,52,b(-774),function()a.sel=x.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if k.current then
local l=k.current
local bt=A.craftLevel(e,l.craftId or 3)local bs=A.craftWageBonusPct(e,l.craftId or 3)local ap=k.findPromotion()a.card(8,204,464,108)a.text(16,284,a.Axe.line(),440,15)
a.bold(16,208,(l.posTitle or e.jobTitle or b(-666))..' · '..k.tierLabel(l.tier or 1),320,16)a.text(16,232,l.employer..' · $'..l.weeklyPay..' (+'..bs..'%)',320,16)local ay,aG=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(l)and a.Hands.take
if ay then a.btn(8,316,aG and 228 or 464,46,a.Runs.cur and b(-775)or ay=='call'and b(-776)or b(-777),a.go('run'))end
if aG then a.btn(ay and 244 or 8,316,ay and 228 or 464,46,a.Hands.ready()and b(-778)or b(-779),aG)end
a.text(16,256,A.craftName(l.craftId)..': '..bt..'/100 · '..b(-780)..l.shiftsDone..'/5',320,15)if ap then
a.btn(334,206,130,40,b(-781),function()a.confirm(b(-782),ap.title..' · $'..ap.weeklyPay..b(-783)..l.weeklyPay..'.',function()
local o,u=k.apply(ap);a.err=not o and u or nil
end,b(-784))end)end
a.btn(334,ap and 248 or 226,130,40,b(-785),function()a.confirm(b(-786),l.employer..'. '..b(-787),function()
p.tx(function()k.quit()end)end,b(-785))end)end
local G=k.listVacancies(c,aC)local aT=k.current and 368 or 204
local bP=X((712-aT)/80)local a0,bK=a.pager(716,#G,bP)local bN=a.pageMax
local bx={'Грамота','Школа','Колледж','ВУЗ'}
local by={'Basic','School','College','Univ.'}for R=a0,bK do
local h=G[R]if h then
local f=aT+(R-a0)*80
a.card(8,f,464,74)local bm=(h.bonusPct or 0)>0 and(' (+'..h.bonusPct..'%)')or''local bA=(a.ru and bx or by)[h.reqEdu or 1]
a.bold(16,f+6,h.title..' · $'..h.weeklyPay..b(-369)..bm,322,17)local bL=h.load==3 and b(-788)or h.load==2 and b(-789)or b(-790)a.text(16,f+29,h.employer..' · '..bL,322,16)a.text(16,f+50,b(-791)..bA..' · '..A.craftName(h.craftId),322,16)
a.btn(340,f+12,122,50,b(-792),function()local o,z=k.apply(h)a.err=not o and z or nil
end)end
end
if bN>1 then
elseif#G<=1 then
local D=aT+(#G*80)+8
if#G==0 then
a.wrap(b('0CP'..Q.tag..'0CQ',
'0CR'..Q.tag..'0CS'),D,444,20)D=D+70
else
a.bold(16,D,b(-797),448,16)D=D+26
end
local H=k.findRegionalLeads(c,aC)for K=1,y(2,#H)do
local x=H[K]if D+76<=712 then
a.card(8,D,464,72)a.bold(16,D+6,g.title(x.city)..' ['..x.econTag..'] · ~'..x.distKm..b(-772),320,16)a.text(16,D+34,x.sample.title..' · $'..x.sample.weeklyPay..b(-369),320,15)
a.btn(336,D+11,126,50,b(-798),function()a.sel=x.hex;a.screen='trip'end)D=D+78
end
end
end
a.bottom(a.go('place'))end
end,
[7]=function(aj,aW,i,a,g)
return function(aH,bY,t,bM)local bE,b0=a.hero,a.elapsed*24+(a.hour or 8)local o,aJ=a.Week.travel(aH,bY)if not o then return false end
a.hero,a.sel,a.center=t,t,t
if a.Items then a.Items.onHexEnter(t)end
i.syncHere()g.updateRoutes()local c=g.S(t)if c then aj.onArrive(c);if aW then aW.swapActiveTown(c)end;a.screen='place'else a.screen='map'end
if aJ and aJ.stopReason then a.err=aJ.stopReason end
if a.Trip then a.Trip.met(aH)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(aH)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(bM,bE,t,b0)end
return true
end
end,
[8]=function(p,b,i,a,g,n)
return function(ao,ai)local c=g.S(a.hero);local j=g.city(a.hero);local e=a.person
if not c or not j or j.ghost or not e then return false,b(-357)end
if ao=='car'then
if not ai and a.year<1930 then return false,b(-800)end
if ai and a.year<1922 then return false,b(-801)end
if not ai and j.class<2 then return false,b(-802)end
end
local aQ=ao=='cart'and 38 or ao=='boat'and 46 or(ai and 145 or 320)if e.cash<aQ then return false,b(-803)..a.dollars(aQ)end
return p.tx(function()e.cash=e.cash-aQ
local az=1
for N,h in ipairs(i.vehicles)do az=n(az,h.id+1)end
i.vehicles[#i.vehicles+1]={id=az,kind=ao,hex=a.hero,cond=ai and 5 or 9,fuel=ao=='car'and(ai and 8 or 20)or 0,}i.activeVid=az
i.syncHere()return true
end)end
end,
[9]=function(p,b,i,a,y)
return function(h)local e=a.person
if not h or not e then return false end
local af=i.tank and i.tank(h)or 20
if h.kind=='car'and(h.fuel or 0)<af then
if e.cash<5 then return false,b(-804)end
return p.tx(function()e.cash=e.cash-5;h.fuel=af;i.syncHere();return true end)end
if h.cond<9 then
local a3=a.Items and a.Items.hasItem(9)local v=a3 and 0 or i.fixCost and i.fixCost(h)or 14
if e.cash<v then return false,b(-805)..v end
return p.tx(function()if a3 then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else e.cash=e.cash-v end
h.cond=y(10,h.cond+4)i.syncHere()return true
end)end
return false
end
end,
[10]=function(b,a,g,n,L,s)
return function(Y,T)
local P,V=g.Cities()[Y],g.Cities()[T]if not P or not V or P.ghost or V.ghost or Y==T then return{}end
local b5,b7=g.xy(P.cells[1]);local b6,b8=g.xy(V.cells[1])local U=n(1,math.abs(b5-b6)+math.abs(b7-b8))local S={}if P.roadNet and P.roadNet==V.roadNet and U<=45 then
local aq=L(Y*13+T,(a.elapsed or 0)+101,6)-1
local an=n(2,s(U*(a.year>=1955 and 0.45 or 0.75)))local aN=an>10
local am=n(3,s(U*0.45))+(aN and 4 or 0)S[#S+1]={mode='bus',tag=aN and b(-806)or b(-807),
title=b(-808),fare=am,hours=an,overnight=aN,seats=aq,toCid=T}end
if P.railNet and P.railNet==V.railNet then
local bD=not P.station or not V.station
if bD then
S[#S+1]={mode='freight',tag=b(-809),
title=b(-810),fare=0,hours=0,seats=-1,toCid=T}else
local aq=L(Y*19+T,(a.elapsed or 0)+202,8)local an=n(1,s(U*(a.year>=1955 and 0.28 or 0.40)))local am=n(5,s(U*0.70))
S[#S+1]={mode='rail',tag=b(-811),title=b(-812),fare=am,hours=an,overnight=an>12,seats=aq,toCid=T}end
end
if a.year>=1938 and P.class>=3 and V.class>=3 and U>=10 then
local aq=L(Y*29+T,(a.elapsed or 0)+303,5)-1
local am=n(18,s(U*1.65))S[#S+1]={mode='air',tag=b(-813),title=b(-814),fare=am,hours=n(1,s(U*0.12)),overnight=false,seats=aq,toCid=T
}end
return S
end
end,
[11]=function(p,b,a,g,n,y,aS,L)
return function(m)local e=a.person
if not m or m.seats<=0 then return false,b(-815)end
if e.cash<m.fare then return false,b(-816)end
return p.tx(function()
e.cash=e.cash-m.fare
local bo=L(m.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if m.mode=='air'and bo<=10 then
e.cash=e.cash+m.fare
a.Week.travel(1)return false,b(-817)end
local bw=g.Cities()[m.toCid]e.energy=n(0,e.energy-y(16,n(2,m.hours)))aS(m.hours,'ride',bw.cells[1],m.mode)return true
end)end
end,
[12]=function(A,b,i,a,g,F,n,bT,L)
return function()
local bf=bT(a.hero)if bf<=0 and not g.city(a.hero)then
return false,b(-818)end
if(a.hour or 8)>=21 then return false,b(-819)end
local a7=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if i.hitchKey==a7 then
return i.hitchRes.ok,i.hitchRes.msg,i.hitchRes.destHex
end
local e=a.person
local bB=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local bS=bf*10
local bp=((e.stats and e.stats[5]or 5)-5)*4
local bn=A.curVolume(e)>35 and-18 or 0
local br=F(bB+bS+bp+bn,5,85)local bR=L(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local o=bR<=br
local t=nil
if o then
local Z,_=g.city(a.hero),{}for c,q in ipairs(g.Cities())do
if not q.ghost and c~=g.S(a.hero)and(not Z or Z.roadNet==q.roadNet)then
local aU=g.routeSteps(q.cells[1])if aU and aU>=2 and aU<=10 then _[#_+1]=q.cells[1]end
end
end
for N,a2 in ipairs(_)do if a2==a.sel then t=a2 end end
t=t or _[L(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),n(1,#_))]if not t then o=false end
end
local z=o and(b(-820)..g.shortPlace(t))
or b(-821)i.hitchKey=a7
i.hitchRes={ok=o,msg=z,destHex=t}return o,z,t
end
end,
[13]=function(p,A,b,i,a,g,a1,n,y,aS)
return function()local e=a.person;local c=g.S(a.hero);local j=g.city(a.hero)i.syncHere()a.header(b(-822),g.shortPlace(a.hero))
a.tabs({b(-184),b(-823),b(-185)})if a.filter==1 then
local as=g.S(a.sel)if not c then
a.wrap(b(-824),216,444,26)elseif not as or as==c then
a.bold(16,210,b(-825),448,19)local aa={}for a5,q in ipairs(g.Cities())do
if a5~=c and not q.ghost then
local C
for N,m in ipairs(i.listTickets(c,a5))do if m.seats>=0 and(not C or m.fare<C.fare)then C=m end end
if C then aa[#aa+1]={q,C}end
end
end
table.sort(aa,function(I,f)return I[2].fare<f[2].fare end)if#aa==0 then a.wrap(b(-826),248,444,26)end
local w,O=a.pager(716,#aa,7)for R=w,O do
local q,m=aa[R][1],aa[R][2]local f=242+(R-w)*67
a.card(8,f,464,62,function()a.sel=q.cells[1];a.page=1 end)a.bold(16,f+7,g.title(q),330,20)a.text(16,f+35,m.title..' · ~'..m.hours..b(-827)..' · '..g.title(g.Countries()[q.country]),340,16)
a.bold(366,f+18,b(-828)..m.fare,96,20,true)end
else
a.bold(16,212,b(-829)..g.title(g.Cities()[as]),290,21)a.btn(320,206,152,42,b(-830),function()a.sel=a.hero end)local a9=i.listTickets(c,as)
if#a9==0 then
a.wrap(b(-831),262,444,26)end
for K,m in ipairs(a9)do
local f=258+(K-1)*96
a.card(8,f,464,88)a.bold(16,f+8,m.title,316,20)if m.seats<0 then
a.text(16,f+42,b(-832),316,18)else
a.text(16,f+36,'$'..m.fare..' · '..b(-833)..m.hours..b(-827)..(m.overnight and b(-834)or''),316,18)
a.text(16,f+60,m.seats>0 and(b(-835)..m.seats)or b(-836),316,17)if m.seats>0 then
a.btn(334,f+16,128,56,b(-837),function()a1(g.Cities()[m.toCid].cells[1],function()local o,z=i.buyTicket(m)
if not o then a.err=z end
end)end)end
end
end
end
elseif a.filter==2 then
local Z=i.vehiclesAt(a.hero)local f=208
local w,O=a.pager(716,#Z,2)for K=w,O do
local h=Z[K]local af=i.tank(h)a.card(8,f,464,162)a.bold(16,f+7,i.name(h)..(h.id==i.activeVid and b(-838)or''),448,20)
a.text(16,f+33,b(-416)..h.cond..'/10'..(h.kind=='car'and(b(-839)..h.fuel..'/'..af)or'')..b(-840)..i.spec(h)[11]..b(-841),448,17)local I,J=14,f+56
local function ae(bJ,bC)a.btn(I,J,148,46,bJ,bC);I=I+152;if I>400 then I,J=14,J+52 end end
if h.kind=='car'and h.fuel<af then ae(b(-842),function()i.activeVid=h.id;local o,u=i.refuelOrRepair(h);a.err=not o and u or nil end)end
if h.cond<9 then
if c then ae(b(-843)..i.fixCost(h),function()a.Fix.service(h)end)end
if h.kind=='boat'or not c then if a.Items.hasItem(9)and(h.kind~='car'or h.fuel>=af)then ae(b(-844),function()local o,u=i.refuelOrRepair(h);a.err=not o and u or nil end)end end
if h.kind~='boat'then ae(b(-845),function()a.Fix.garage(h)end)end
end
if h.id~=i.activeVid then ae(b(-846),function()p.tx(function()i.activeVid=h.id;i.syncHere();g.updateRoutes()end)end)end
if c then
ae(b(-392)..i.value(h),function()a.confirm(b(-847)..i.name(h)..'?',b(-848)..a.dollars(i.value(h))..'.',function()a.Market.sellVehicle(h)end,b(-849))
end)end
f=f+170
end
if#Z==0 then f=a.wrap(b(-850),212,444,24)+8 end
if c and j and not j.ghost then
a.btn(8,574,464,62,b(-851),a.go('cars'))
end
if#i.vehicles>#Z then a.btn(8,644,464,62,b(-852),a.go('spots'))end
else
local o,z,t=i.checkHitchhike()local f=a.wrap(z,216,444,26)if o and t then
a.btn(8,f+16,464,64,b(-853)..g.shortPlace(t),function()
a1(t,function()p.tx(function()A.gainCraft(e,8,0)aS(y(12,n(2,(g.routeSteps(t)or 3))),'ride',t,'lift')end)end)end)f=f+80
end
a.btn(8,f+16,464,64,b(-854),function()
if a.Week.spend(60)then e.energy=n(0,e.energy-3)end
end)end
a.bottom(a.go(c and'place'or'map'))end
end,
[14]=function(d,a,g,F,n,s)
return function(c)local j=g.Cities()[c]if not j then return 10,150,55 end
if not d.cityTax[c]then d.cityTax[c]=10 end
local bc=d.old[c]
if bc then
local R=d.base(c)/F(s((j.pop or 2000)/110)+(j.now or 0)*48,120,1260)d.old[c]=nil;d.treasury[c]=s(bc*R)local u=a.Mayor
if u and d.mayorCid==c and u.debt>0 and not u.debtWk then u.debt=s(u.debt*R);u.debtWk=n(1,s(u.debt/28))end
end
if not d.treasury[c]then d.treasury[c]=s(d.base(c)*3)end
if not d.approval[c]then d.approval[c]=F(j.support or 56,35,75)end
return d.cityTax[c],d.treasury[c],d.approval[c]
end
end,
[15]=function(d,a,g,n,s)
return function(c)
local j=g.Cities()[c]if not j or j.ghost then return 0,0,0 end
local ag=d.ensureCityGov(c)local aB=d.base(c)local bi=ag>14 and n(0.55,1.0-(ag-14)*0.06)or(ag<8 and 1.10 or 1.0)local ad=s(aB*(ag/10.0)*bi)
local W=j.d or{care=5,clean=5,safe=5}local ab=s(aB*0.74+(W.care+W.clean+W.safe)*(aB*0.012))if a.Mayor then ab=a.Mayor.spending(c)end
local aO=a.Town and a.Town.revenue(c)or 0
if aO>0 then ad=ad+aO else ab=ab-aO end
return ad,ab,(ad-ab)end
end,
[16]=function(A,aj,d,a,g,F,X,n,y,s)
return function(c)
local e=a.person;local j=g.Cities()[c]if not e or not j then return 0,50 end
local au=d.getFame(c)local bz=((e.edu or 1)-1)*5
local bq=(e.stats and e.stats[5]or 5)*2
local bF=X(A.craftLevel(e,16)*0.28)local bO=(a.Past and a.Past.hero(e)or 0)-((e.traits and e.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or d.campPts or 0)
local aF=0
for N,q in ipairs(aj.contacts)do if q.cid==c and(q.trust or 0)>=50 then aF=aF+1 end end
local a4=F(s(au*0.4+bz+bq+bF+y(5,aF)*3+bO),5,96)local a6=F(j.support or 52,42,74)
return s(a4*100/n(1,a4+a6)),a6
end
end,
[17]=function(p,A,b,d,a,X,n)
return function(c)local e=a.person
if(a.elapsed or 0)==d.lastSpeechDay then
return false,b(-856)
end
if e.energy<10 then return false,b(-857)end
return p.tx(function()if not a.Week.spend(120)then return false,a.err end
d.lastSpeechDay=a.elapsed or 0
e.energy=n(0,e.energy-10)local av=4+X((e.stats and e.stats[5]or 5)*0.6)
A.gainCraft(e,16,2)local aL=d.addFame(c,av)d.lastActionMsg=b(-858)..aL..'/100.'a.log(b(-859),d.lastActionMsg)return true
end)end
end,
[18]=function(p,A,b,d,a,g)
return function(c)
local e=a.person;local j=g.Cities()[c]local v=18+(j and j.class or 1)*8
if e.cash<v then return false,b(-860)..a.dollars(v)end
if(a.elapsed or 0)-d.lastAdsDay<3 then return false,b(-861)end
return p.tx(function()d.lastAdsDay=a.elapsed or 0
e.cash=e.cash-v
local aL=d.addFame(c,12)A.gainCraft(e,16,3)d.lastActionMsg=b(-862)..aL..'/100.'
a.log(b(-859),d.lastActionMsg)return true
end)end
end,
[19]=function(p,b,d,a,g,F,L)
return function(c,aA)local e=a.person;local j=g.Cities()[c]if not e or not j or j.ghost then return false end
if(e.edu or 1)<2 then return false,b(-863)end
if not aA and d.getFame(c)<25 then return false,b(-864)end
if d.mayorCid>0 then return false,b(-865)end
if not aA and(a.elapsed or 0)-d.lastRunDay<182 then
return false,b(-866)..(182-(a.elapsed or 0)+d.lastRunDay)..b(-867)end
if not aA and e.cash<25 then return false,b(-868)end
return p.tx(function()if not aA then e.cash=e.cash-25 end
d.lastRunDay=a.elapsed or 0
local bX=d.pollSupport(c)local b_=L(c*43,(a.elapsed or 0)+811,11)-6
local ac=F(bX+b_,8,94)if ac>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
d.ensureCityGov(c)
d.mayorCid=c
d.termWeeksLeft=52
d.approval[c]=F(ac+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
e.jobTitle=b(-869)..g.title(j)d.lastActionMsg=b('0Dc'..ac..'0Dd'..g.title(j)..'!','0De'..ac..'%)!')
a.log(b(-873),d.lastActionMsg)return true
else
d.addFame(c,5)d.lastActionMsg=b('0Dg'..ac..'0Dh','Got '..ac..'0Di')a.log(b(-873),d.lastActionMsg)
return false,d.lastActionMsg
end
end)end
end,
[20]=function(p,b,d,a,F)
return function(c,ar)if d.mayorCid~=c then return false end
d.ensureCityGov(c)if d.lastDecree.tax==(a.elapsed or 0)then return false,b(-877)end
local bd=d.cityTax[c]local ax=F(bd+ar,4,20)if ax==bd then return false end
return p.tx(function()d.cityTax[c]=ax
d.lastDecree.tax=a.elapsed or 0
local bk=ar>0 and(-ar*2)or(-ar)d.changeApproval(c,bk)
d.lastActionMsg=b('0Dk'..ax..'0Dl'..d.approval[c]..'%).','0Dm'..ax..'0Dn'..d.approval[c]..'%).')a.log(b(-882),d.lastActionMsg)return true
end)end
end,
[21]=function(p,M,b,d,a,g,y)
return function(c,B)local j=g.Cities()[c]if d.mayorCid~=c or not j then return false end
local N,ah=d.ensureCityGov(c)local v=d.big(c,B=='care'and 220 or B=='edu'and 250 or 190)if ah<v then
return false,b('0Dp'..a.dollars(v)..'0Dq'..a.dollars(ah)..')!','0Dr'..a.dollars(v)..', have '..a.dollars(ah)..')!')end
if(a.elapsed or 0)-(d.lastDecree[B]or-99)<14 then
return false,b(-886)end
return p.tx(function()d.treasury[c]=ah-v
d.lastDecree[B]=a.elapsed or 0
local w=d.acts[c]or{};d.acts[c]=w
local aE=w[B]and w[B][1]or 0
w[B]={y(4,aE+2),26}M.refresh()local W,aR=j.d,B=='care'and 5 or B=='clean'and 4 or B=='safe'and-2 or 6
d.changeApproval(c,aR)local b4=B=='care'and b(-887)..W.care..'/10'
or B=='clean'and b(-888)..W.clean..'/10'or B=='safe'and b(-889)..W.safe..'/10'or b(-890)d.lastActionMsg=b4..' · -'..a.dollars(v)..b(-891)..(aR>0 and'+'or'')..aR..'%'
a.log(b(-882),d.lastActionMsg)return true
end)end
end,
[22]=function(p,M,b,d,a,g,n)
return function()
local c=g.S(a.hero);local j=g.city(a.hero);local e=a.person
if not c or not j or j.ghost then a.screen=c and'place'or'map';return end
local aI=(d.mayorCid==c)local aw=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==c and a.Jobs.current.craftId==16)
if aI and p.screens.mayor_office then a.screen='mayor_office';return end
local au=d.getFame(c)local be=d.pollSupport(c)a.header(aI and b(-902)or b(-125),g.title(j))local f=72
if aI or aw then
local ag,ah,bl=d.ensureCityGov(c)local ad,ab,bb=d.cityBudgetNumbers(c)a.card(8,f,464,134)a.bold(16,f+8,b(-903)..a.dollars(ah)..b(-904)..(bb>=0 and'+'or'')..a.dollars(bb),444,20)
a.text(16,f+38,b(-905)..a.dollars(ad)..b(-906)..a.dollars(ab)..b(-907)..ag..'%',444,17)a.bar(f+64,b(-908),bl,100)a.text(16,f+104,b(-909)..j.d.care..b(-910)..j.d.clean..b(-911)..j.d.safe,444,17)
f=f+142
if d.lastActionMsg then f=a.wrap(d.lastActionMsg,f+2,444,22,3)+6 end
else
a.card(8,f,464,62)a.bold(16,f+8,b(-912)..M.mayor(j),444,20)a.text(16,f+36,b(-913),444,16)
f=f+70
if d.lastActionMsg then f=a.wrap(d.lastActionMsg,f+2,444,22,3)+6 end
end
a.bar(f+4,au<0 and b(-914)or b(-915),math.abs(au),100)a.bar(f+40,b(-916),be,100)
f=f+84
a.btn(8,f,464,58,b(-917),function()local o,u=d.giveSpeech(c);a.err=not o and u or nil
end)a.btn(8,f+66,464,58,b(-918)..(18+j.class*8)..b(-919),function()
local o,u=d.runCampaignAds(c);a.err=not o and u or nil
end)local ak=a.Mayor and a.Mayor.camp
if ak and ak.cid==c then
a.bold(16,f+136,b(-920)..n(0,ak.day-(a.elapsed or 0)),448,20)
a.text(16,f+164,b(-921),448,17)else
a.btn(8,f+132,464,58,b(-922)..a.dollars(a.Mayor.deposit(c)),function()
a.confirm(b(-923),b(-924)..be..b(-925),function()
local o,u=a.Mayor.nominate(c);a.err=not o and u or nil
end,b(-926))end)end
if not aw then a.btn(8,f+198,228,52,b(-154),function()a.open('jobs',3)end)end
a.btn(aw and 8 or 244,f+198,aw and 464 or 228,52,b(-927),function()a.Purse.go('gift')end)
if not(ak and ak.cid==c)then
local J=f+256
a.bold(16,J,b(-928),448,18);J=J+25
for N,q in ipairs(a.Mayor.checks(c))do if J<664 then a.text(16,J,(q[2]and'+ 'or'- ')..q[1],448,17);J=J+22 end end
end
a.bottom(a.go('place'))
end
end}