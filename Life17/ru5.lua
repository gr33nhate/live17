local p=L17
do
local a=p.V
local O,z,o,H,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local b,bR,ck,X=a.L,a.esc,a.unesc,a.roll
local j,S,Y,A,aC=a.World,a.Civic,a.Know,a.Hero,a.Store
local k={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function cc(ao)local L=0
for P=1,6 do
local aO=j.near(ao,P)local V=aO and j.road(ao,aO)if V then
local ca=type(V)=='number'and j.Roads()[V]or type(V)=='table'and V or nil
local au=ca and(tonumber(ca[3])or 1)or 1
if au>L then L=au end
end
end
return L
end
local function a8(ae,dq,y)local v,q=a.Week.travel(ae,dq)if not v then return false end
a.hero,a.sel,a.center=y,y,y
if a.Items then a.Items.onHexEnter(y)end
k.syncHere()
j.updateRoutes()local d=j.S(y)if d then Y.onArrive(d);if aC then aC.swapActiveTown(d)end;a.screen='place'else a.screen='map'end
if q and q.stopReason then a.err=q.stopReason end
if a.Trip then a.Trip.met(ae)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(ae)end
return true
end
k.ride=a8
local function c0(ao)if j.W(ao)~=nil then return true end
for P=1,6 do
local aO=j.near(ao,P)if aO and j.W(aO)~=nil then return true end
end
return false
end
function k.syncHere()local cX=a.Items and a.Items.hasItem(8)or false
local bY=false
local bI=false
if k.activeVid>0 then
local h=k.getVehicle(k.activeVid)if not h or h.hex~=a.hero then k.activeVid=0 end
end
for x,h in ipairs(k.vehicles)do
if h.hex==a.hero then
if k.activeVid==0 and h.cond>0 then k.activeVid=h.id end
if h.kind=='boat'and h.cond>0 then bY=true end
if h.id==k.activeVid and h.cond>0 then
if h.kind=='car'and(h.fuel or 0)>0 then bI=true end
end
end
end
a.boat=cX or bY
a.car=bI
end
function k.getVehicle(aB)for x,h in ipairs(k.vehicles)do if h.id==aB then return h end end
return nil
end
function k.vehiclesAt(ao)local s={}for x,h in ipairs(k.vehicles)do if h.hex==ao then s[#s+1]=h end end
return s
end
function k.cargoBonus()local h=k.getVehicle(k.activeVid)if not h or h.hex~=a.hero or h.cond<=0 then return 0,0 end
if k.spec and h.m then local E=k.spec(h);return E[11],E[12]end
if h.kind=='car'then return 120,180 end
if h.kind=='cart'then return 60,90 end
if h.kind=='boat'then return 50,80 end
return 0,0
end
function k.buyVehicle(U,aA)local d=j.S(a.hero);local i=j.city(a.hero);local c=a.person
if not d or not i or i.ghost or not c then return false,b('˘')end
if U=='car'then
if not aA and a.year<1930 then return false,b('–êHX∆‹œ@ıhB 1930 .')end
if aA and a.year<1922 then return false,b('tP∆» —â¡DO')end
if not aA and i.class<2 then return false,b('˘eÃEÁƒ⁄')end
end
local bx=U=='cart'and 38 or U=='boat'and 46 or(aA and 145 or 320)if c.cash<bx then return false,b('˘ ')..a.dollars(bx)end
return p.tx(function()
c.cash=c.cash-bx
local aB=1
for x,h in ipairs(k.vehicles)do aB=o(aB,h.id+1)end
k.vehicles[#k.vehicles+1]={id=aB,kind=U,hex=a.hero,cond=aA and 5 or 9,fuel=U=='car'and(aA and 8 or 20)or 0,}k.activeVid=aB
k.syncHere()
return true
end)end
function k.refuelOrRepair(h)local c=a.person
if not h or not c then return false end
local az=k.tank and k.tank(h)or 20
if h.kind=='car'and(h.fuel or 0)<az then
if c.cash<5 then return false,b('˘T $5^ HJ]')end
return p.tx(function()c.cash=c.cash-5;h.fuel=az;k.syncHere();return true end)end
if h.cond<9 then
local b_=a.Items and a.Items.hasItem(9)local M=b_ and 0 or k.fixCost and k.fixCost(h)or 14
if c.cash<M then return false,b('˘∆p„NLJ $')..M end
return p.tx(function()if b_ then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-M end
h.cond=z(10,h.cond+4)k.syncHere()return true
end)end
return false
end
function k.driveTo(y)
local c=a.person;local h=k.getVehicle(k.activeVid)if not c or not h or h.hex~=a.hero or h.cond<=0 then return false,b('˘OLITS I& ’')end
local ah=j.routeSteps(y)if not ah or y==a.hero then return false,b('–úƒDfNe')end
return p.tx(function()local a7,am={},y
while am and am~=a.hero do a7[#a7+1]=am;am=j.routeParent(am)end
local ae,aU,as=0,a.hero,nil
for cZ=#a7,1,-1 do
local bu=a7[cZ]local au=cc(bu)if h.kind=='car'then
if(h.fuel or 0)<=0 then as=b('ˇYﬁXu HJ]AC÷!');break end
h.fuel=h.fuel-1
if au==0 and a.rollHero(100)<=(k.spec and k.spec(h)[9]or 18)then
h.cond=o(0,h.cond-2)if h.cond==0 then as=b('–ú=BX€~u^dÊ’E!');break end
end
elseif h.kind=='boat'and not c0(bu)then
as=b('˛*VH*YCYsXMR◊¡hjA.');break
end
c.energy=o(0,c.energy-o(1,O(A.stepEnergy(c,4)*(h.kind=='car'and 0.35 or 0.6))))ae=ae+(k.hexHours and k.hexHours(h,au>=2)or h.kind=='car'and(au>=2 and 0.6 or 1)or 2)
aU=bu
if c.energy<p.cfg.energyStop then as=b('˜ÏﬁJu,ÈXuR◊TŒh.');break end
end
if aU==a.hero then return false,as or b('˜ŸFhDV[Xu.')end
h.hex=aU
ae=o(1,math.ceil(ae))if not a8(ae,h.kind=='car'and'ride'or'tent',aU)then return true end
if as then a.err=as end
return true
end)end
function k.listTickets(aJ,ai)local ac,al=j.Cities()[aJ],j.Cities()[ai]if not ac or not al or ac.ghost or al.ghost or aJ==ai then return{}end
local dC,dE=j.xy(ac.cells[1]);local dD,dF=j.xy(al.cells[1])
local Z=o(1,math.abs(dC-dD)+math.abs(dE-dF))local s={}if ac.roadNet and ac.roadNet==al.roadNet and Z<=45 then
local aR=X(aJ*13+ai,(a.elapsed or 0)+101,6)-1
local aL=o(2,H(Z*(a.year>=1955 and 0.45 or 0.75)))local bv=aL>10
local aI=o(3,H(Z*0.45))+(bv and 4 or 0)s[#s+1]={mode='bus',tag=bv and b('˜ÚzS')or b('˛'),title=b('–úSEU r'),fare=aI,hours=aL,overnight=bv,seats=aR,toCid=ai
}end
if ac.railNet and ac.railNet==al.railNet then
local cT=not ac.station or not al.station
if cT then
s[#s+1]={mode='freight',tag=b('–ìƒ@AOM'),title=b('–ñ/AOM (H*Y H@∆B◊Û)'),
fare=0,hours=0,seats=-1,toCid=ai}else
local aR=X(aJ*19+ai,(a.elapsed or 0)+202,8)local aL=o(1,H(Z*(a.year>=1955 and 0.28 or 0.40)))local aI=o(5,H(Z*0.70))s[#s+1]={mode='rail',tag=b('–ëNrQB“'),
title=b('¿yÎ≈QÊ'),fare=aI,hours=aL,overnight=aL>12,seats=aR,toCid=ai}end
end
if a.year>=1938 and ac.class>=3 and al.class>=3 and Z>=10 then
local aR=X(aJ*29+ai,(a.elapsed or 0)+303,5)-1
local aI=o(18,H(Z*1.65))
s[#s+1]={mode='air',tag=b('–ëNrAS'),title=b('–ê'),fare=aI,hours=o(1,H(Z*0.12)),overnight=false,seats=aR,toCid=ai}end
return s
end
function k.buyTicket(w)local c=a.person
if not w or w.seats<=0 then return false,b('–úN^BSDO')end
if c.cash<w.fare then return false,b('˘V@&OKe^dO')end
return p.tx(function()c.cash=c.cash-w.fare
local cu=X(w.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if w.mode=='air'and cu<=10 then
c.cash=c.cash+w.fare
a.Week.travel(1)return false,b('–†‹e¡L-ZQS ‚ÄîKepdOAI—âeQTFı!')end
local cH=j.Cities()[w.toCid]c.energy=o(0,c.energy-z(16,o(2,w.hours)))
a8(w.hours,'ride',cH.cells[1])return true
end)end
function k.checkHitchhike()local cd=cc(a.hero)if cd<=0 and not j.city(a.hero)then
return false,b('ˇÕuDO›ÊËwEKQH.')
end
if(a.hour or 8)>=21 then return false,b('˘ı^ IDYSG–õ“^÷Úz.')end
local b5=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if k.hitchKey==b5 then
return k.hitchRes.ok,k.hitchRes.msg,k.hitchRes.destHex
end
local c=a.person
local cQ=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local dl=cd*10
local cx=((c.stats and c.stats[5]or 5)-5)*4
local cr=A.curVolume(c)>35 and-18 or 0
local bc=F(cQ+dl+cx+cr,5,85)
local V=X(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local v=V<=bc
local y=nil
if v then
local an,aP=j.city(a.hero),{}for d,l in ipairs(j.Cities())do
if not l.ghost and d~=j.S(a.hero)and(not an or an.roadNet==l.roadNet)then
local ah=j.routeSteps(l.cells[1])
if ah and ah>=2 and ah<=10 then aP[#aP+1]=l.cells[1]end
end
end
for x,_ in ipairs(aP)do if _==a.sel then y=_ end end
y=y or aP[X(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),o(1,#aP))]if not y then v=false end
end
local D=v and(b('˙◊ThAÍo*w ')..j.shortPlace(y))
or b('ˇﬂH…yDH«R◊Th (iTQ’[FBfı—â…y).')k.hitchKey=b5
k.hitchRes={ok=v,msg=D,destHex=y}return v,D,y
end
local function bX(y,a0)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(y,a0)else a0()end
end
local function cL()local c=a.person;local d=j.S(a.hero);local i=j.city(a.hero)k.syncHere()a.header(b('˛'),j.shortPlace(a.hero))
a.tabs({b('˝'),b('–¢'),b('–ê')})if a.filter==1 then
local aY=j.S(a.sel)if not d then
a.wrap(b('˝y ÂF H*YAQzU.'),216,444,26)elseif not aY or aY==d then
a.bold(16,210,b('˝[ iTjF‹ı[:'),448,19)local ap={}for R,l in ipairs(j.Cities())do
if R~=d and not l.ghost then
local L
for x,w in ipairs(k.listTickets(d,R))do if w.seats>=0 and(not L or w.fare<L.fare)then L=w end end
if L then ap[#ap+1]={l,L}end
end
end
table.sort(ap,function(t,g)return t[2].fare<g[2].fare end)if#ap==0 then a.wrap(b('˙ı[D‡SDV‘ÀG˙◊ıhQ≈,B] ILwEÔCY.'),248,444,26)end
local u,K=a.pager(716,#ap,7)for G=u,K do
local l,w=ap[G][1],ap[G][2]local g=242+(G-u)*67
a.card(8,g,464,62,function()a.sel=l.cells[1];a.page=1 end)a.bold(16,g+7,j.title(l),330,20)a.text(16,g+35,w.title..' ¬∑ ~'..w.hours..b(' ')..' ¬∑ '..j.title(j.Countries()[l.country]),340,16)
a.bold(366,g+18,b(' $')..w.fare,96,20,true)end
else
a.bold(16,212,b('˛ . ')..j.title(j.Cities()[aY]),290,21)a.btn(320,206,152,42,b('˛ƒVSE['),function()a.sel=a.hero end)local a1=k.listTickets(d,aY)
if#a1==0 then
a.wrap(b('¿iSB—âUDOs—ç÷»◊«BZ∆wESLJ r*·G–úTCPÂÂFAKƒSÃEÕ.'),262,444,26)end
for N,w in ipairs(a1)do
local g=258+(N-1)*96
a.card(8,g,464,88)a.bold(16,g+8,w.title,316,20)if w.seats<0 then
a.text(16,g+42,b('¿yÎ≈dzHDO'),316,18)else
a.text(16,g+36,'$'..w.fare..' ¬∑ '..b('  ')..w.hours..b(' ')..(w.overnight and b(',BÚzS')or''),316,18)
a.text(16,g+60,w.seats>0 and(b(']√∆»Ns')..w.seats)or b('=BS»NDO'),316,17)if w.seats>0 then
a.btn(334,g+16,128,56,b('˝'),function()bX(j.Cities()[w.toCid].cells[1],function()local v,D=k.buyTicket(w)
if not v then a.err=D end
end)end)end
end
end
end
elseif a.filter==2 then
local an=k.vehiclesAt(a.hero)local g=208
local u,K=a.pager(716,#an,3)for N=u,K do
local h=an[N]local az=k.tank(h)a.card(8,g,464,108)a.bold(16,g+7,k.name(h)..(h.id==k.activeVid and b('q fO^«')or''),448,20)
a.text(16,g+33,b(' ')..h.cond..'/10'..(h.kind=='car'and(b('q HJ] ')..h.fuel..'/'..az)or'')..b(' ¬∑  +')..k.spec(h)[11]..b(' '),448,17)local t=12
local function bB(c4,a0)a.btn(t,g+56,150,46,c4,a0);t=t+152 end
if h.kind=='car'and h.fuel<az or h.cond<9 then
bB(h.kind=='car'and h.fuel<az and b('–ë $5')or a.Items and a.Items.hasItem(9)and b('–ßUF:KOJ')or b('–† $')..k.fixCost(h),function()k.activeVid=h.id;local v,B=k.refuelOrRepair(h);a.err=not v and B or nil
end)end
if h.id~=k.activeVid then bB(b('–ïF^«'),function()p.tx(function()k.activeVid=h.id;k.syncHere();j.updateRoutes()end)end)end
if d then
bB(b('¿ $')..k.value(h),function()a.confirm(b('¿E[Fs')..k.name(h)..'?',b('ÓQÀV')..a.dollars(k.value(h))..'.',function()a.Market.sellVehicle(h)end,b('¿'))
end)end
g=g+114
end
if#an==0 then g=a.wrap(b('ˇÕuA“S I&DOG–ú= ¡ &WÕ  ¡R◊J.'),212,444,24)+8 end
if d and i and not i.ghost then
a.btn(8,574,464,62,b('–†Ts€∆,Q]≈WX≈'),a.go('cars'))
end
if#k.vehicles>#an then a.btn(8,644,464,62,b('–ìÕR◊*Tsi»◊'),a.go('spots'))end
else
local v,D,y=k.checkHitchhike()local g=a.wrap(D,216,444,26)if v and y then
a.btn(8,g+16,464,64,b('˜ÂFAQÿw ')..j.shortPlace(y),function()
bX(y,function()p.tx(function()A.gainCraft(c,8,0)a8(z(12,o(2,(j.routeSteps(y)or 3))),'ride',y)end)end)end)g=g+80
end
a.btn(8,g+16,464,64,b('–ñ[F^R√ﬁV—â¡…y'),function()if a.Week.spend(60)then c.energy=o(0,c.energy-3)end
end)end
a.bottom(a.go(d and'place'or'map'))end
function k.tripOptions(dG)k.syncHere()local h=k.getVehicle(k.activeVid)if h and h.hex==a.hero and h.cond>0 then
local bt=b('–ï: ')..k.name(h)a.btn(8,z(600,dG+8),464,62,bt,function()
local ce=function()local v,B=k.driveTo(a.sel)if not v then a.err=B end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,ce)else ce()end
end)return true
end
end
function k.pack()local bG={}for x,h in ipairs(k.vehicles)do
bG[#bG+1]=table.concat({h.id,h.kind,h.hex,h.cond,h.fuel or 0},':')end
return k.activeVid..'|'..table.concat(bG,',')..'|'end
function k.unpack(W)k.vehicles,k.activeVid={},0
if not W or W==''then return end
local cq,dx=W:match('^(%d+)|([^|]*)|(.*)$')
k.activeVid=tonumber(cq)or 0
for aT in(dx or''):gmatch('[^,]+')do
local R,c2,aM,cB,cR=aT:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if R then
k.vehicles[#k.vehicles+1]={id=tonumber(R),kind=c2,hex=tonumber(aM),cond=tonumber(cB),fuel=tonumber(cR)}
end
end
k.syncHere()end
a.Transit=k
p.reg('transit',{syncHere=k.syncHere,cargoBonus=k.cargoBonus,tripOptions=k.tripOptions,pack=k.pack,unpack=k.unpack,screens={transit=cL,},})
end
do
local a=p.V
local O,z,o,H,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local b,X=a.L,a.roll
local j,S,Y,A=a.World,a.Civic,a.Know,a.Hero
local f={fame={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function f.getFame(d)return(d and f.fame[d])or 0 end
function f.addFame(d,T)if not d then return 0 end
if(T or 1)>1 and a.Odds and a.Odds.has('name')then T=H(T*1.5)end
f.fame[d]=F((f.fame[d]or 0)+(T or 1),-100,100)return f.fame[d]end
function f.ensureCityGov(d)local i=j.Cities()[d]if not i then return 10,150,55 end
if not f.cityTax[d]then f.cityTax[d]=10 end
if not f.treasury[d]then f.treasury[d]=360+i.class*240 end
if not f.approval[d]then f.approval[d]=F(i.support or 56,35,75)end
return f.cityTax[d],f.treasury[d],f.approval[d]end
function f.changeApproval(d,T)f.ensureCityGov(d)f.approval[d]=F((f.approval[d]or 55)+T,0,100)
return f.approval[d]end
function f.potential(d)local i=j.Cities()[d]return F(H((i.pop or 2000)/110)+(i.now or 0)*48,120,1260)end
function f.cityBudgetNumbers(d)local i=j.Cities()[d]if not i or i.ghost then return 0,0,0 end
local ab=f.ensureCityGov(d)local bb=f.potential(d)local cn=ab>14 and o(0.55,1.0-(ab-14)*0.06)or(ab<8 and 1.10 or 1.0)local ay=H(bb*(ab/10.0)*cn)local P=i.d or{care=5,clean=5,safe=5}
local aq=H(bb*0.74+(P.care+P.clean+P.safe)*(bb*0.012))if a.Mayor then aq=a.Mayor.spending(d)end
local bw=a.Town and a.Town.revenue(d)or 0
if bw>0 then ay=ay+bw else aq=aq-bw end
return ay,aq,(ay-aq)
end
function f.mayorSalary()if f.mayorCid<=0 then return 0 end
local i=j.Cities()[f.mayorCid]if not i or i.ghost then return 0 end
return o(40,H((S.meanWeeklyWage(i)or 25)*2.0))end
function f.pollSupport(d)local c=a.person;local i=j.Cities()[d]
if not c or not i then return 0,50 end
local aZ=f.getFame(d)local cO=((c.edu or 1)-1)*5
local cy=(c.stats and c.stats[5]or 5)*2
local cV=O(A.craftLevel(c,16)*0.28)local de=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or f.campPts or 0)
local bl=0
for x,l in ipairs(Y.contacts)do if l.cid==d and(l.trust or 0)>=50 then bl=bl+1 end end
local b2=F(H(aZ*0.4+cO+cy+cV+z(5,bl)*3+de),5,96)local b3=F(i.support or 52,42,74)
return H(b2*100/o(1,b2+b3)),b3
end
function f.giveSpeech(d)local c=a.person
if(a.elapsed or 0)==f.lastSpeechDay then
return false,b('ÓjË NJBS ‚ÄîÈ‘ÀVZI!')
end
if c.energy<10 then return false,b('˘T 10dENK NzU')end
return p.tx(function()if not a.Week.spend(120)then return false,a.err end
f.lastSpeechDay=a.elapsed or 0
c.energy=o(0,c.energy-10)local aK=4+O((c.stats and c.stats[5]or 5)*0.6)
A.gainCraft(c,16,2)local bs=f.addFame(d,aK)f.lastActionMsg=b('ÓNJ^CX—âÍ! –òNTFs')..bs..'/100.'a.log(b('tJ÷M'),f.lastActionMsg)return true
end)end
function f.runCampaignAds(d)
local c=a.person;local i=j.Cities()[d]local M=18+(i and i.class or 1)*8
if c.cash<M then return false,b('˘ ')..a.dollars(M)end
if(a.elapsed or 0)-f.lastAdsDay<3 then return false,b('–õH≈ —â¡Ah ‚ÄîBfı—âC÷…PÊCƒK⁄.')end
return p.tx(function()f.lastAdsDay=a.elapsed or 0
c.cash=c.cash-M
local bs=f.addFame(d,12)A.gainCraft(c,16,3)f.lastActionMsg=b('¿fÛ√∆B&FA ÔO! –òNTFs')..bs..'/100.'
a.log(b('tJ÷M'),f.lastActionMsg)return true
end)end
function f.runForMayor(d,a9)local c=a.person;local i=j.Cities()[d]if not c or not i or i.ghost then return false end
if(c.edu or 1)<2 then return false,b('˘e ‘d Y*∆ o◊ (2/4)')end
if not a9 and f.getFame(d)<25 then return false,b('˘=LNTFAÃEÕ‹ 25/100')end
if f.mayorCid>0 then return false,b('ˆ  —ç.')end
if not a9 and(a.elapsed or 0)-f.lastRunDay<182 then
return false,b('˜fı—â √œ…PÊ ')..(182-(a.elapsed or 0)+f.lastRunDay)..b(' .')end
if not a9 and c.cash<25 then return false,b('–òIo*∆AT $25')end
return p.tx(function()if not a9 then c.cash=c.cash-25 end
f.lastRunDay=a.elapsed or 0
local dp=f.pollSupport(d)local dv=X(d*43,(a.elapsed or 0)+811,11)-6
local a_=F(dp+dv,8,94)if a_>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
f.ensureCityGov(d)
f.mayorCid=d
f.termWeeksLeft=52
f.approval[d]=F(a_+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('–ú—ç . ')..j.title(i)f.lastActionMsg=b('¿˙–ë–ï˛–ê ('..a_..'%)! ˆ  –ú—ç . '..j.title(i)..'!')
a.log(b('ˆ'),f.lastActionMsg)return true
else
f.addFame(d,5)f.lastActionMsg=b('˘ '..a_..'% ( 51%). –£ !')a.log(b('ˆ'),f.lastActionMsg)
return false,f.lastActionMsg
end
end)end
function f.adjustTax(d,T)if f.mayorCid~=d then return false end
f.ensureCityGov(d)if f.lastDecree.tax==(a.elapsed or 0)then return false,b('‰X»eıDV„—âVIZAKe.')end
local b7=f.cityTax[d]local br=F(b7+T,4,20)if br==b7 then return false end
return p.tx(function()f.cityTax[d]=br
f.lastDecree.tax=a.elapsed or 0
local cp=T>0 and(-T*2)or(-T)f.changeApproval(d,cp)
f.lastActionMsg=b('–ì  ¡: '..br..'% ( '..f.approval[d]..'%).')a.log(b('–ú—ç'),f.lastActionMsg)return true
end)end
function f.mayorDecree(d,Q)local i=j.Cities()[d]if f.mayorCid~=d or not i then return false end
local x,J=f.ensureCityGov(d)local M=Q=='care'and 220 or Q=='edu'and 250 or 190
if J<M then
return false,b('ˆ      ( $'..M..',  $'..J..')!')end
if(a.elapsed or 0)-(f.lastDecree[Q]or-99)<14 then
return false,b('Ù√jËLG˘]VIËUV‚Äî…PÊKDfJ.')
end
return p.tx(function()f.treasury[d]=J-M
f.lastDecree[Q]=a.elapsed or 0
local u=f.acts[d]or{};f.acts[d]=u
local am=u[Q]and u[Q][1]or 0
u[Q]={z(4,am+2),26}S.refresh()local P,bz=i.d,Q=='care'and 5 or Q=='clean'and 4 or Q=='safe'and-2 or 6
f.changeApproval(d,bz)local dz=Q=='care'and b('–ë*U¯sf¯= ')..P.care..'/10'or Q=='clean'and b('ˆ[Lj√MsﬁH& ')..P.clean..'/10'or Q=='safe'and b('¿ƒJ:dÊyTF ')..P.safe..'/10'
or b('–®YLjUPÀOQﬁJKe')f.lastActionMsg=dz..' ¬∑ -$'..M..b(' M∆qR’rUV')..(bz>0 and'+'or'')..bz..'%'a.log(b('–ú—ç'),f.lastActionMsg)
return true
end)end
local function cz(i,P)local d=i.id or 0
if d==0 then for N,l in ipairs(j.Cities())do if l==i then d=N;break end end end
local u=f.acts[d]if not u then return end
for x,G in ipairs({'care','clean','safe'})do
if u[G]then P[G]=F((P[G]or 5)+u[G][1],0,10)end
end
if u.care and i.services[3]then i.services[3].open=o(1,i.services[3].open)end
if u.safe and i.services[4]then i.services[4].open=o(1,i.services[4].open)end
if u.edu then for E=1,2 do if i.services[E]then i.services[E].open=o(1,i.services[E].open)end end end
end
local function cb(c,q,D,dw)f.mayorCid=0;c.jobTitle=nil
f.lastActionMsg=D
a.log(dw,D)if q then q.stopReason=D end
end
local function dt(c,q)local aH=false
for d,u in pairs(f.acts)do
for G,h in pairs(u)do
h[2]=h[2]-1
if h[2]<=0 then u[G]=nil;aH=true end
end
if not next(u)then f.acts[d]=nil end
end
local d=f.mayorCid
local i=d>0 and j.Cities()[d]if d>0 and(not i or i.ghost)then f.mayorCid=0;d=0 end
if d<=0 then if aH then S.refresh()end;return end
local ab,J,C=f.ensureCityGov(d)local x,x,a5=f.cityBudgetNumbers(d)J=J+a5
if ab>=16 then C=C-5
elseif ab>=13 then C=C-2
elseif ab<=6 then C=C+2 end
if a.Mayor then
f.approval[d]=C
C=C+a.Mayor.week(c,d,q)if f.mayorCid~=d then return end
end
if J<0 then
C=C-6
local u=f.acts[d]or{};f.acts[d]=u
u.clean={o(-4,(u.clean and u.clean[1]or 0)-1),12};aH=true
f.lastActionMsg=b('˝  ($'..J..'):   ,    ı.')
a.log(b('–ú—ç'),f.lastActionMsg)else
local bS=a.rollHero(100)if bS<=8 then
local u=f.acts[d]or{};f.acts[d]=u
u.clean={o(-4,(u.clean and u.clean[1]or 0)-2),8};aH=true;C=C-4
f.lastActionMsg=b('¿E@XÏzH:jJ¯A ,R’rUV-4%.')
a.log(b('–ú—ç'),f.lastActionMsg)elseif bS>=92 then
J=J+130;C=C+3
f.lastActionMsg=b('–Ø   $130,  +3%.')end
end
if aH then S.refresh()end
f.treasury[d],f.approval[d]=J,F(H(C),0,100)if f.approval[d]<22 or J<-300 then
f.treasury[d]=o(0,J)cb(c,q,b('˜O IDfP: d*“DV—ç.'),b('˙'))
return
end
local cf=f.mayorSalary()c.cash=c.cash+cf
if q then q.earned=(q.earned or 0)+cf end
c.weeksExp=(c.weeksExp or 0)+1
f.termWeeksLeft=o(0,f.termWeeksLeft-1)if f.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(c,d)
elseif f.termWeeksLeft==0 then
f.lastRunDay=-999
cb(c,q,b('˜E»—çIRYeG–úTdX÷E@FhBT@.'),b('–ú—ç'))end
end
local function bO()
local d=j.S(a.hero);local i=j.city(a.hero);local c=a.person
if not d or not i or i.ghost then a.screen=d and'place'or'map';return end
local bp=(f.mayorCid==d)local b4=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16)
if bp and p.screens.mayor_office then a.screen='mayor_office';return end
local aZ=f.getFame(d)local b9=f.pollSupport(d)a.header(bp and b('˝ —ç')or b('–†'),j.title(i))local g=72
if bp or b4 then
local ab,J,C=f.ensureCityGov(d)local ay,aq,a5=f.cityBudgetNumbers(d)a.card(8,g,464,134)a.bold(16,g+8,b('˝ ')..a.dollars(J)..b('qpDfı ')..(a5>=0 and'+'or'')..a.dollars(a5),444,20)
a.text(16,g+38,b(' ')..a.dollars(ay)..b('q”‘ ')..a.dollars(aq)..b('q^X ')..ab..'%',444,17)a.bar(g+64,b('˙'),C,100)a.text(16,g+104,b('–ú¯ ')..i.d.care..b(' ¬∑ –ß ')..i.d.clean..b('q –ëÊyTF ')..i.d.safe,444,17)
g=g+142
if f.lastActionMsg then g=a.wrap(f.lastActionMsg,g+2,444,22,3)+6 end
else
a.card(8,g,464,62)a.bold(16,g+8,b('–ú—ç: ')..S.mayor(i),444,20)a.text(16,g+36,b('–ëıOA H*YBƒU≈”L»—ç.'),444,16)
g=g+70
if f.lastActionMsg then g=a.wrap(f.lastActionMsg,g+2,444,22,3)+6 end
end
a.bar(g+4,aZ<0 and b('˛=B~@')or b('ˆ ı'),math.abs(aZ),100)a.bar(g+40,b('ÒXpAy'),b9,100)
g=g+84
a.btn(8,g,464,58,b('ÓNŒ^CX—âÍq 2…W10B'),function()local v,B=f.giveSpeech(d);a.err=not v and B or nil
end)a.btn(8,g+66,464,58,b('–õH≈L ÔOq $')..(18+i.class*8)..b(' ¬∑ +12 '),function()
local v,B=f.runCampaignAds(d);a.err=not v and B or nil
end)local aG=a.Mayor and a.Mayor.camp
if aG and aG.cid==d then
a.bold(16,g+136,b('Ó MÍ[G˛ÃX@UK⁄s')..o(0,aG.day-(a.elapsed or 0)),448,20)
a.text(16,g+164,b('ÓNo,C„&VJH≈WÍoKH.'),448,17)else
a.btn(8,g+132,464,58,b('ÓŸFhA»—çœqpX ')..a.dollars(a.Mayor.deposit(d)),function()
a.confirm(b('ÓŸFhA»—çœ?'),b('˝UL¡ 4DfJ,AKe √E^’dFAÃEÕG˜ypAyRYX ')..b9..b('%,De 51%G¿+Qf R◊oD⁄ıı”√.'),function()
local v,B=a.Mayor.nominate(d);a.err=not v and B or nil
end,b('ÓŸFh'))end)end
if not b4 then
a.btn(8,g+198,464,52,b('ˆMA”“'),function()a.open('jobs',3)end)end
if not(aG and aG.cid==d)then
local at=g+256
a.bold(16,at,b('–ßHDT MÍ['),448,18);at=at+25
for x,l in ipairs(a.Mayor.checks(d))do if at<664 then a.text(16,at,(l[2]and'+ 'or'- ')..l[1],448,17);at=at+22 end end
end
a.bottom(a.go('place'))end
function f.pack()
local bk,bF,bE,ba={},{},{},{}for d,h in pairs(f.fame)do if h~=0 then bk[#bk+1]=d..':'..h end end
for d,h in pairs(f.cityTax)do bF[#bF+1]=d..':'..h end
for d,h in pairs(f.treasury)do bE[#bE+1]=d..':'..h end
for d,h in pairs(f.approval)do ba[#ba+1]=d..':'..h end
return table.concat({f.mayorCid,f.termWeeksLeft,table.concat(bk,','),table.concat(bF,','),table.concat(bE,','),table.concat(ba,',')},'|')end
function f.unpack(W)f.fame,f.cityTax,f.treasury,f.approval={},{},{},{}
f.mayorCid,f.termWeeksLeft,f.lastActionMsg=0,0,nil
f.acts,f.lastDecree={},{}f.lastSpeechDay,f.lastAdsDay,f.lastRunDay=-9,-9,-999
if not W or W==''then return end
local c={}for t in(W..'|'):gmatch('([^|]*)|')do c[#c+1]=t end
f.mayorCid=tonumber(c[1])or 0
f.termWeeksLeft=tonumber(c[2])or 0
local function a2(du,cM)for aT in(du or''):gmatch('[^,]+')do
local G,h=aT:match('^(%d+):([%-%d]+)$')if G then cM[tonumber(G)]=tonumber(h)end
end
end
a2(c[3],f.fame);a2(c[4],f.cityTax)
a2(c[5],f.treasury);a2(c[6],f.approval)end
a.Politics=f
p.reg('politics',{getFame=f.getFame,addFame=f.addFame,changeApproval=f.changeApproval,mayorSalary=f.mayorSalary,runForMayor=f.runForMayor,
week_end=dt,city_mod=cz,extra=function()return{sp=f.lastSpeechDay,ad=f.lastAdsDay,run=f.lastRunDay,acts=f.acts,dec=f.lastDecree}end,setExtra=function(t)f.lastSpeechDay,f.lastAdsDay,f.lastRunDay=t.sp or-9,t.ad or-9,t.run or-999
f.acts,f.lastDecree=t.acts or{},t.dec or{}if next(f.acts)and#j.Cities()>0 then S.refresh()end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(ad)if f.mayorCid>0 then
local d=f.mayorCid
local i=j.Cities()[d]
local x,J,C=f.ensureCityGov(d)ad[#ad+1]={b('–ú—ç . ')..(i and j.title(i)or'?')..': '..b(' ')..a.dollars(J)..' ¬∑ '..C..'%',a.go('politics')}end
end,screens={mayor=bO,politics=bO},
})
end
do
local a=p.V
local O,z,o,H,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local b,bR,ck,X=a.L,a.esc,a.unesc,a.roll
local j,S,Y,A,aC=a.World,a.Civic,a.Know,a.Hero,a.Store
local function ag(t)return O(t*100+0.5)/100 end
local e={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function e.countryLaw(aW)aW=aW or 1
local bA=(a.seed or 1)+aW*97
local ct=(bA%3)
local cG=(bA%4==0)local cD=F(4+(bA%6)+(a.year>=1970 and 1 or 0),2,10)return{country=aW,betRule=ct,debtArrest=cG,courtIndep=cD,}end
function e.localClinicState(d)local i=j.Cities()[d]if not i or i.ghost then return'none',b('ˆQzUDOd*U¯')end
local c3=Y.visited[d]or Y.get(d,'clinic')if not c3 and j.S(a.hero)~=d and not a.debug then
return'unknown',b('–ï—â¡« U (ŸTBEŒLJQ]UF)')end
local ch=i.services and i.services[3]
if not ch then return'none',b('–ë*U¯ ÕuDO')end
if ch.open<=0 then return'closed',b('–úN=d*U¯pœ&')end
local dj=(i.d.care<=2)and(X(d*13,(a.elapsed or 0)+77,100)<=45)if dj then return'full',b('–ë*U¯”√&O,ÚBS»NDO')end
return'open',b('¿+¡‹œ (IK+)')end
function e.findNearestClinics()local s={}local aM,bo=j.xy(a.hero)for d,l in ipairs(j.Cities())do
if not l.ghost and l.services and l.services[3]and l.services[3].open>0 then
local bg,bh=j.xy(l.cells[1])local Z=math.abs(aM-bg)+math.abs(bo-bh)local ah=j.routeSteps(l.cells[1])local M=j.routeCost(l.cells[1])s[#s+1]={cid=d,city=l,dist=Z,steps=ah,cost=M,hex=l.cells[1]}end
end
table.sort(s,function(u,K)return(u.cost or 9999)<(K.cost or 9999)end)
return s
end
function e.visitClinic(d)local c=a.person;local ar,D=e.localClinicState(d)if ar~='open'then return false,D end
local av=6+(c.illness or 0)*4
if c.cash<av then return false,b('¿+¡BHÀ ')..a.dollars(av)end
if e.visitDay==a.elapsed then return false,b('ˆIAyBSjËBir.')end
if not a.Week.spend(120)then return false,a.err end
return p.tx(function()e.visitDay=a.elapsed
c.cash=c.cash-av
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
A.heal(c,12)e.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=d,}Y.record(d,'clinic',b('˙ $')..av,b('¯'),true)return true
end)end
function e.charityVisit(d)local c=a.person;local ar,D=e.localClinicState(d)if ar~='open'then return false,D end
if(a.elapsed or 0)-e.charityDay<7 then return false,b('–ëÂ~∆È¡ ‚Äî”ADfı.')end
if not a.Week.spend(300)then return false,a.err end
return p.tx(function()e.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
A.heal(c,5)e.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=d}
return true
end)end
function e.availableCourse(d,cS)local c=a.person;local i=j.Cities()[d]if not i or i.ghost then return nil end
local aa=cS or((c and c.edu or 1)+1)if aa>4 then return nil end
if aa==2 then
if(i.services and i.services[1]and i.services[1].open>0)or(i.class or 1)>=2 and not a.Works.lacks(d,1)then
return{targetEdu=2,name=b('ˆP Y~ (o◊)'),classes=8,fee=18}end
elseif aa==3 then
if(i.class or 1)>=2 then
return{targetEdu=3,name=b('–†ÂeTVﬁJ—âV/ ˝f'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(i.services and i.services[10]and i.services[10].open>0)then
return{targetEdu=3,name=b('ˇ∆ oUÿ (Qo)'),classes=14,fee=46}end
elseif aa==4 then
if i.services and i.services[2]and i.services[2].open>0 then
return{targetEdu=4,name=b('Ò[Ne∆ –£UPÀO (ˆ–£ˇ)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(i.power or 0)>=65 and(i.class or 1)>=2 then
return{targetEdu=4,name=b('˛◊¯∆ ˆ–£ˇ (–òPO)'),classes=20,fee=85}
end
end
return nil
end
function e.findNearestSchools(c7)local s={}local aM,bo=j.xy(a.hero)local cF=j.S(a.hero)for d,l in ipairs(j.Cities())do
if d~=cF and not l.ghost then
local r=e.availableCourse(d,c7)if r then
local bg,bh=j.xy(l.cells[1])
local bM=math.abs(aM-bg)+math.abs(bo-bh)local ah=j.routeSteps(l.cells[1])local M=j.routeCost(l.cells[1])local b0=(l.services and l.services[2]and l.services[2].open>0)and true or false
local dA=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(l))or 8
local bP=S and S.econState and S.econState(l)s[#s+1]={cid=d,city=l,hex=l.cells[1],distKm=o(5,bM*5),steps=ah,sortKey=(M or(bM*12))-(b0 and 8 or 0),crs=r,hasUni=b0,wkRent=dA,econTag=bP and bP.tag or'',}end
end
end
table.sort(s,function(u,K)return u.sortKey<K.sortKey end)return s
end
function e.enroll(r,aS)local c=a.person
if not r or e.course then return false end
if aS then
if not(a.Jobs and a.Jobs.current)then return false,b('˘e”√H[o*')end
elseif c.cash<r.fee then
return false,b('˘Tp ÿ ')..a.dollars(r.fee)end
return p.tx(function()if not aS then c.cash=c.cash-r.fee end
local c_=o(0,(c.stats and c.stats[4]or 5)-5)local dc=o(4,r.classes-c_)
e.course={targetEdu=r.targetEdu,cid=j.S(a.hero)or 1,name=r.name,classesNeed=dc,classesDone=0,missed=0,sponsored=aS and true or false,bondWeeks=aS and 8 or 0,fee=r.fee,}if aS then e.bond={weeks=8,fee=r.fee}end
return true
end)end
function e.onJobQuit()local K,c=e.bond,a.person
if not K or not c then return end
local cN=o(1,H(K.fee*K.weeks/8))local a6=z(c.cash,cN)c.cash=c.cash-a6;c.rentDebt=c.rentDebt or 0
e.bond=nil
if e.course then e.course.sponsored=false end
a.log(b('–£¡'),b('–¶  :  $'..a6..'.'))end
local function bW(r,q)local c=a.person
c.edu=o(c.edu or 1,r.targetEdu)if c.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if r.targetEdu>=4 then a.Odds.grow(6,100)end
end
e.course=nil
local D=b('˛XQes')..r.name..b('. –ò ')..c.stats[4]..'/10.'a.log(b('˛'),D)if q then q.stopReason=D else a.err=D end
end
function e.accrueLoanDays(m,aX)if not m or m.principal<=0 or aX<=0 then return 0 end
local bJ=ag(m.principal*m.rate*aX/365.0)m.accruedInt=ag((m.accruedInt or 0)+bJ)return bJ
end
function e.payLoan(m,ak)local c=a.person
if m then ak=z(ak,ag((m.principal or 0)+(m.accruedInt or 0)))end
if not m or not c or ak<=0 or c.cash<math.ceil(ak)then return false end
return p.tx(function()local cv=math.ceil(ak)c.cash=c.cash-cv
local b8=z(m.accruedInt or 0,ak)
m.accruedInt=ag((m.accruedInt or 0)-b8)local dg=ag(ak-b8)m.principal=o(0,ag(m.principal-dg))m.stage=0
m.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function e.creditLimit()local aN=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
aN=aN+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for x,bT in ipairs(a.Biz and a.Biz.firms or{})do if not bT.illegal then aN=aN+o(0,bT.lastProfit or 0)end end
local af=O(aN*8/10)*10
if a.person.traits and a.person.traits.record then af=O(af/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then af=o(1000,af)end
return af
end
function e.garnish(df)local bC=0
for x,m in ipairs(e.loans)do
if m.principal>0 and(m.stage or 0)>=3 then
local t=z(O(df/4),math.ceil(m.principal+m.accruedInt))
if t>0 then
local N=z(m.accruedInt,t)m.accruedInt=ag(m.accruedInt-N)m.principal=o(0,ag(m.principal-(t-N)))bC=bC+t
end
break
end
end
return bC
end
function e.takeLoan(by,dk,dy,U,cY)local c=a.person;local d=j.S(a.hero);local i=j.city(a.hero)
if not c or not d or not i or i.ghost then return false,b('˘ed/MAÃEÕ')end
local bZ=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local cW=a.Items and next(a.Items.ownedHome)~=nil
for G=#e.loans,1,-1 do if e.loans[G].principal<=0 then table.remove(e.loans,G)end end
for x,I in ipairs(e.loans)do
if I.kind==(U or'general')then return false,b('–¢YÁfÀjAyjVÂFG˜=„~QyÀVS.')end
end
if U=='student'then
if not cY and not bZ then
return false,b('˛     (   60+)  ')end
elseif not bZ and not cW then
return false,b('–ë rOQP¡∆w‘LJwABNeTN')
end
if U~='student'and U~='family'and by>e.creditLimit()then
return false,b('–ëÃHKFDV√*V')..a.dollars(e.creditLimit())end
return p.tx(function()local R=1
for x,I in ipairs(e.loans)do R=o(R,I.id+1)end
local m={id=R,country=i.country,principal=ag(by),rate=dk,accruedInt=0.0,weeklyPay=dy,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=U or'general',}e.loans[#e.loans+1]=m
c.cash=c.cash+O(by)return true,m
end)
end
function e.arrestChance(bd,cs)local dn=bd and bd.d and bd.d.safe or 5
local E=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return F((cs or 18)+dn*6-E,5,95)end
function e.mercy(n)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{O(a.Odds.fame(n.cid)/5),{' '}},{n.hasLawyer and 22 or 0,{''}},{a.Odds.has('law')and 15 or 0,{'=UVZYT'}},{-7*z(4,a.Prison and a.Prison.terms or 0),{'EBE≈'}}},2,75)
end
function e.openCase(d,aV,bU,aj,aX)if a.Prison then aj=z(120,H(aj*(1+0.25*z(4,a.Prison.terms))))end
local aQ=a.person;if aQ and(aQ.probation or 0)>(a.elapsed or 0)then aj=z(120,aj+10);aQ.probation=nil end
if a.Mayor then a.Mayor.onCase(aV,aj)end
local i=j.Cities()[d]local bL=i and i.country or 1
local n=e.legalCase
if n and n.country==bL then
if not n.charge:find(aV,1,true)then n.charge=n.charge..', '..a.lower(aV)end
n.fine=n.fine+bU
n.prisonDays=z(120,o(n.prisonDays,aj)+O(z(n.prisonDays,aj)/2))return n
end
e.legalCase={country=bL,cid=d,charge=aV,dueDay=(a.elapsed or 0)+(aX or 3),fine=bU,prisonDays=aj,hasLawyer=false}return e.legalCase
end
function e.commitTheft()local d=j.S(a.hero);local i=j.city(a.hero);local c=a.person
if not d or not i or i.ghost or not c then return false end
if c.energy<20 then return false,b('˘T ‘d 20dEN.')end
if not a.Week.spend(120)then return false,a.err end
return p.tx(function()c.energy=c.energy-10
local aK=12+i.class*8
local bc=e.arrestChance(i,20)local V=a.rollHero(100)if V<=bc then
e.openCase(d,b('˝'),aK*2,14,3)for x,l in ipairs(Y.contacts)do if l.cid==d then l.trust=o(0,l.trust-18)end end
return false,b('ˇPU! ‰=‡TBÕTVIIo*N]…PÊ 3K.')else
c.cash=c.cash+aK
c.stress=F((c.stress or 0)+8,0,100)return true,b('–£ $')..aK
end
end)end
local bH={
hunger={'–£P‹ÃX['},illness={'–£P‹dzU'},exhaustion={'˘ PX ’E'},age={'–£P‹B&EN'},violence={'tARyTKz'},road={'tAwE'},
heart={'–£P‹BP¯'},tb={'–£P‹ Pÿ¡Z'},ulcer={'–£P‹ Û'},tumor={'–£P‹R‘J'},sugar={'–£P‹KO'},side={'–£P‹ eÍ¯&'},
work={'t^”√o'},crash={'tA @+'},crime={'t‹ ƒ Ioz'},luck={'tQ«zB„TN'},fire={'tÈAœVÔZ'},river={'t,By r¡M'},
food={'–£P,‹Iu +·'},rabies={'–£P‹deN@'},fall={'tWBÁœ'},bone={'–£P,Q[uÏFı'},}function e.epitaph()local c=a.person
local l=bH[c.deathCause or'exhaustion']or bH.exhaustion
local bn=b(l[1],l[2])if a.ru and c.sex==2 then bn=bn:gsub('^–£–º–µ—Ä([ ,])','–£–º–µ—Ä–ª–∞%1'):gsub('^–ü–æ–≥–∏–± ','–ü–æ–≥–∏–±–ª–∞ ')end
return bn..', '..j.shortPlace(a.hero)..', '..A.age(c)..b(' .')
end
function e.lifeSummary()local c=a.person
local s={}local bm,L=0,nil
bm=a.Items and#a.Items.allProps()or 0
for x,l in ipairs(Y.contacts)do if not L or(l.trust or 0)>L.trust then L=l end end
s[#s+1]=b('¿EÎHALrs')..O((a.elapsed or 0)/365)..b(' . ')..((a.elapsed or 0)%365)..b('KG–¢ƒ’]B&s')..(c.weeksExp or 0)..b(' .')
s[#s+1]=b('˙◊Xus')..a.dollars(c.cash)..(bm>0 and(b(',wis')..bm)or'')..((a.Biz and#a.Biz.firms>0)and(b(',Cf+÷s')..#a.Biz.firms)or'')..'.'local cj,a3=0,0
for G,h in pairs(c.crafts or{})do if h>a3 then cj,a3=G,h end end
if a3>0 then s[#s+1]=b('–õ“VrÂXs')..A.craftName(cj)..' '..a3..'/100.'end
if L and L.trust>=30 then s[#s+1]=b('tULBÿ„Os')..L.name..'.'end
if a.Past then
local aE={}for N=2,#a.Past.life do local bj=a.Past.life[N];if bj[4]then aE[#aE+1]=bj[2]..': '..bj[3]end end
for N=o(1,#aE-2),#aE do s[#s+1]=aE[N]end
end
if a.Story and a.Story.epitaphLine then local E=a.Story.epitaphLine();if E then s[#s+1]=E end end
return s
end
function e.checkDeathBio()local c=a.person
if c and not c.alive and not e.bioSaved then
e.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;c.job=nil end
local dH=A.birthYear(c)..'‚Äì'..a.year
local bQ=e.epitaph()local cU=table.concat(A.bioLines(c),'\n')..'\n'..table.concat(e.lifeSummary(),'\n')..'\n'..bQ
if aC then aC.saveCompletedBio(c.name,dH,bQ,cU)end
a.dirty=true
a.screen='bio_end'end
end
local function dd(c,q)if e.recovery then
e.recovery.daysLeft=e.recovery.daysLeft-1
A.heal(c,3)if e.recovery.daysLeft<=0 then
c.illness=0
e.recovery=nil
end
end
local r=e.course
local cl=a.weekday()if r and cl>=2 and cl<=4 and e.prisonDays<=0 then
if(a.hour or 16)<18 and c.energy>=14 and j.S(a.hero)==r.cid then
c.energy=o(0,c.energy-10)r.classesDone=r.classesDone+1
if r.classesDone>=r.classesNeed then bW(r,q)end
else
r.missed=(r.missed or 0)+1
end
end
local bf=j.C(a.hero)for x,m in ipairs(e.loans)do
if m.principal>0 then
e.accrueLoanDays(m,1)if(a.elapsed or 0)>=m.nextDueDay then
m.nextDueDay=(a.elapsed or 0)+7
if c.cash>=m.weeklyPay then
e.payLoan(m,z(m.principal+m.accruedInt,m.weeklyPay))
else
local ax=bf==m.country
m.stage=(m.stage or 0)+1
if m.stage==1 and q then
q.stopReason=b('¿EEeC~¡QÁfÀs$')..m.weeklyPay..'.'elseif m.stage==3 and q then
q.stopReason=b('–ëdOjPÎ@F…OPF X@.')
elseif m.stage==4 and q then
q.stopReason=b('˜ÕTVr“URAMUwÔ')elseif m.stage>=5 and ax and m.kind~='family'and e.countryLaw(m.country).debtArrest and e.prisonDays==0 then
e.prisonDays=7;m.stage=2
if a.Prison then a.Prison.enter(7)end
if q then q.stopReason=b('–êrNp«⁄UVr“UB[Qw (7K.)')end
end
end
end
end
end
local n=e.legalCase
if n and not n.absent and bf~=n.country and(a.elapsed or 0)>=n.dueDay+30 then
n.absent=true;n.prisonDays=z(120,n.prisonDays+7);n.fine=O(n.fine*1.5)if q then q.stopReason=b('˜›¡dÊAy:AP¡ou ‚ÄîLÈS]BEË.')end
end
if n and(a.elapsed or 0)>=n.dueDay and bf==n.country and e.prisonDays<=0 then
local aw=e.countryLaw(n.country)if a.Odds.hit((e.mercy(n)))then
e.legalCase=nil;a.Odds.xp(6)a.log(b('˜'),b('˙I[Us')..n.charge..'.')if q then q.stopReason=b('˜AyRI[G˜QEd*“«Q[Fh ^ ~Z.')end
elseif not(c.probation)and(a.Prison and a.Prison.terms or 0)==0 and n.prisonDays<=30 and not(c.traits and c.traits.record)and c.cash<n.fine then
e.legalCase=nil;c.probation=(a.elapsed or 0)+180
a.log(b('˜'),b('–£X∆BE^QS[s')..n.charge..'.')
if q then q.stopReason=b('¿PÛ”:BEjX∆GtS[ “«Q[Fh,L=‡w.')end
elseif n.hasLawyer and X(n.cid,a.elapsed or 1,10)<=aw.courtIndep then
local a6=z(c.cash,O(n.fine*0.5))c.cash=c.cash-a6
e.legalCase=nil
if q then q.stopReason=b('˜RIUﬁh I—Ñd~S[ ]M!')end
elseif c.cash>=n.fine and n.prisonDays<=14 then
c.cash=c.cash-n.fine
e.legalCase=nil
if q then q.stopReason=b('¿ ı   —Ñ $'..n.fine)end
else
e.prisonDays=n.prisonDays;e.servedDays=0
c.traits=c.traits or{};c.traits.record=true
e.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
if a.Prison then a.Prison.enter(e.prisonDays)end
if q then q.stopReason=b('¿ : ı  '..e.prisonDays..' .')end
end
end
if e.prisonDays>0 then
e.prisonDays=e.prisonDays-1
e.servedDays=(e.servedDays or 0)+1
c.stress=F((c.stress or 0)+2,0,100)if e.prisonDays==0 then
a.log(b('˜'),b('˜ERYe, ^B]√Õ.'))
if q then q.stopReason=b('˜ERYe, ^B]√Õ.')end
end
end
e.checkDeathBio()end
local function cJ()local c=a.person;local d=j.S(a.hero)a.header(b('–ìVzŒh'),b('ˇ ')..c.health..'/100 ¬∑ '..A.illName(c.illness)..(e.recovery and(b('q^QIÿ —â¡ ')..e.recovery.daysLeft..b(' .'))or''))
local g=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,g,464,56,b('¿+FB]¡ zMN] (ÂF ')..c.meds..')',function()p.tx(function()c.meds=c.meds-1;c.illness=o(0,c.illness-1);A.heal(c,6)end)end)g=g+64
end
if d then
local ar,D=e.localClinicState(d)a.bold(16,g+4,j.title(j.Cities()[d])..': '..D,448,18)g=g+34
if ar=='open'then
local av=6+(c.illness or 0)*4
a.btn(8,g,228,60,b('˝AIq 2…q $')..av,function()local v,B=e.visitClinic(d);a.err=v and b('ˆIRirAyL^=ﬁ z‡U.')or B
end)a.btn(244,g,228,60,b('–ëÂ~=RPfq 5…'),function()local v,B=e.charityVisit(d);a.err=v and b('ˆyÈJdÂ~TGtIMQ¡»fe⁄.')or B
end)g=g+70
end
end
a.line(14,g,466,g)a.bold(16,g+8,b('˛ƒV√*U¯ ’'),448,18)g=g+36
local a1=e.findNearestClinics()local a4=0
for x,_ in ipairs(a1)do
if _.cid~=d and a4<4 and g+76<=684 then
a4=a4+1
local cP=_.cost and A.stepEnergy(c,_.cost)or 999
local bi=(c.illness or 0)>=2 or c.health<=35 or cP>c.energy
a.card(8,g,464,72)a.bold(16,g+8,j.title(_.city),310,19)a.text(16,g+38,(_.steps and(b('YWSs').._.steps)or b('H*Y IH'))..(bi and b('qCYRyT')or''),316,17)
a.btn(334,g+10,130,52,bi and b('–ë')or b('–ú'),function()a.sel=_.hex
if bi and d then a.open('transit',1)else a.screen='trip'end
end)g=g+80
end
end
if a4==0 then a.text(16,g,b('˛ƒ‹œd*U¯«LNT.'),448,18)end
a.bottom(a.go(d and'place'or'hero'))end
local function dh(V)return string.format('%.1f%%',V*100)end
local function cK()local c=a.person;local d=j.S(a.hero);local i=j.city(a.hero)if d and i and i.ghost then d=nil end
a.header(b('–£¡WLpY'))
a.tabs({b('–£¡'),b('–ë'),b('ˇ')})if a.filter==1 then
local da=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,210,b('˙I@Us')..da[c.edu or 1]..' ('..(c.edu or 1)..b('L 4)qLoz ')..(c.stats and c.stats[4]or 5),448,18)
local g=240
if e.course then
local l=e.course
local aF=j.Cities()[l.cid]local cg=(d==l.cid)a.bold(16,g,l.name..(aF and(' ¬∑ '..j.title(aF))or''),448,19)a.bar(g+30,b('ˇ'),l.classesDone,l.classesNeed)g=a.wrap(cg and b('¿œLQAHUM,Br[L…OPÔA‡EWÂJ AÃEÕL ÂF 14dENG¿E—âTs')..l.missed..'.'
or b('ÓjJLÃE[j¡:Cœ›MıhG¿E—âTs')..l.missed..'.',g+72,444,24)+8
if cg then
a.btn(8,g,464,58,b('ˇ  ¬∑ 2 , 16  ¬∑ +1 '),function()
if e.lastSelfStudyDay==a.elapsed then a.err=b('˜S jVZU€Ju.');return end
if c.energy<24 then a.err=b('˘T ‘d 24dEN.');return end
if not a.Week.spend(120)then return end
e.lastSelfStudyDay=a.elapsed or 0
c.energy=o(0,c.energy-16)l.classesDone=l.classesDone+1
if l.classesDone>=l.classesNeed then bW(l)end
end)elseif d and e.availableCourse(d,l.targetEdu)then
a.btn(8,g,464,58,b('¿PNuBı[q $12'),function()
if c.cash<12 then a.err=b('˘ $12.');return end
p.tx(function()c.cash=c.cash-12;l.cid=d end)end)elseif aF then
a.btn(8,g,464,58,b('¿FRITs')..j.title(aF),function()a.sel=aF.cells[1];a.screen='trip'end)
end
a.btn(8,g+66,464,54,b('–ëEŒj¡'),function()a.confirm(b('–ëEŒj¡?'),b('¿Ee∆VZ÷LC~&p ÿ›.'),function()p.tx(function()e.course=nil end)end,b('–ë'))
end)if e.bond then a.wrap(b('˝R~÷”√H[o*:‹I√&F —â¡ ')..e.bond.weeks..b('Df.,L=‡APŸF…yFC~.'),g+134,444,24)end
elseif(c.edu or 1)>=4 then
g=a.wrap(b('Ó“RI@UQ‡TGˆ‹œ»◊AI‡Wı+HW¡∆Ld≈E.'),g,444,26)+10
if d and i.services and i.services[2]and i.services[2].open>0 then
a.btn(8,g,464,60,b('¿I÷ÿÈjUPÀOV¬∑ $35W3…W16B'),function()if e.lastSelfStudyDay==a.elapsed then a.err=b('‰BS @À^≈.');return end
if c.cash<35 or c.energy<20 then a.err=b('˘T $35L 20dEN.');return end
if not a.Week.spend(180)then return end
e.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
A.gainCraft(c,13,5);A.gainCraft(c,14,3)end)end
else
local aa=(c.edu or 1)+1
local r=d and e.availableCourse(d,aa)if r then
a.bold(16,g,r.name,448,20)g=a.wrap(b('ˇ: ')..r.classes..b(',   ,   . –ú —â  . ¿   +1.'),g+30,444,24)+8
a.btn(8,g,464,60,b('ˇFhLR~Œq $')..r.fee,function()local v,B=e.enroll(r,false);a.err=not v and B or nil
end)g=g+68
if a.Jobs and a.Jobs.current then
a.btn(8,g,464,60,b('¿FC~À”√H[o*q 8Df*B&'),function()
local v,B=e.enroll(r,true);a.err=not v and B or nil
end)g=g+68
end
elseif d then
g=a.wrap((aa==4 and b('–£UPÀO')or aa==3 and b('–£—â')or b('–®'))..b(' ÕuDO.'),g,444,26)+4
end
local ax=e.findNearestSchools(r and 4 or aa)if not(r and aa==4)and#ax>0 then
a.bold(16,g+6,r and b('–ìVÂFjUPÀO:')or b('–ëJVSE[WV„:'),448,18)
g=g+34
for N=1,z(4,#ax)do
if g+72<=772 then
local E=ax[N]a.card(8,g,464,70)a.bold(16,g+8,j.title(E.city)..' ¬∑ ~'..E.distKm..b(' '),320,19)a.text(16,g+38,b(' $')..E.crs.fee..b('qÏ=& $')..E.wkRent..b('/ ¬∑ ')..E.econTag,320,17)
a.btn(340,g+9,124,52,b('–ú'),function()a.sel=E.hex;a.screen='trip'end)g=g+78
end
end
elseif not r and#ax==0 then
a.wrap(b('˘ÕQJNﬂHDV„GˇUoQËsY‹œ@ıhLpœ@ıh.'),g+8,444,24)
end
end
elseif a.filter==2 then
local g=208
local bK=false
for x,m in ipairs(e.loans)do
if m.principal>0 and g<480 then
bK=true
local bD=m.principal+m.accruedInt
a.card(8,g,464,112)a.bold(16,g+6,(m.kind=='family'and b('˜ ')or m.kind=='student'and b('–£‡∆p¡')or b('˝'))..' ¬∑ '..string.format('$%.2f',bD),444,20)
local ds=({[0]=b('~oÎABE'),b(''),b('HECuidM'),b('PUL X@'),b('r“UB[')})[z(4,m.stage or 0)]a.text(16,g+34,dh(m.rate)..b('AÃq $')..m.weeklyPay..b('/ ¬∑ ')..ds,444,17)
a.btn(14,g+60,224,46,b('ˆ $25'),function()if not e.payLoan(m,25)then a.err=b('˘V@&OKe.')end
end)a.btn(242,g+60,224,46,b('ˇœFAu'),function()if not e.payLoan(m,bD)then a.err=b('˘ ')..a.dollars(math.ceil(bD))end
end)g=g+120
end
end
if not bK then a.text(16,g+4,b('˝fHjAyDO.'),448,18);g=g+32 end
if d then
local af=e.creditLimit()g=a.wrap(af>0 and b('–ëÃHKFw ')..a.dollars(af)..b('Q 10,4%AÃ.')
or b('–ëÊ”√,K~LJw€dK¡ H*Yj‡∆p¡.'),g+4,444,24)+8
local t=8
for x,aD in ipairs({100,400,1000})do
if aD<=af then
a.btn(t,g,149,60,'$'..aD,function()local cm=math.ceil(aD*0.025)
a.confirm(b('ˆFÁfÀ $')..aD..'?',b('¿¡ $')..cm..b('ADfıW10,4%Ã’ÛGtV¡›E‡djPÎ@O…OPF X@.'),function()
local v,B=e.takeLoan(aD,0.104,cm,'general',false);a.err=not v and B or nil
end,b('ˆ'))end)t=t+157
end
end
if t>8 then g=g+70 end
a.btn(8,g,464,60,b('–£‡∆p¡ $120q 7,5%q $8ADfı'),function()
local bV=false
for x,l in ipairs(Y.contacts)do if(l.trust or 0)>=60 then bV=true end end
local v,B=e.takeLoan(120,0.075,8,'student',bV);a.err=not v and B or nil
end)else
a.text(16,g+8,b('–ë ÂF H*YAÃEÕ.'),448,18)end
else
local aw=e.countryLaw(j.C(a.hero))local g=210
a.bold(16,g,j.title(j.Countries()[j.C(a.hero)]or{})or'',448,20)g=a.wrap((aw.betRule==0 and b('˜&≈”reG')or aw.betRule==1 and b('˜&≈ H*YQ J¯eG')or b('˜&≈pr—âeG'))
..(aw.debtArrest and b('ˇw iQŒ^DfıG')or b('ˇw«BıG'))..(aw.courtIndep>=7 and b('˜«ZW]M…yHQiÔO.')or b('˜p,^ ]M&^Õ»X.')),g+30,444,24)+10
if e.legalCase then
local n=e.legalCase
a.card(8,g,464,92)a.bold(16,g+8,b('˛: ')..n.charge,444,19)local bN=n.dueDay-(a.elapsed or 0)a.text(16,g+36,b('—Ñ $')..n.fine..b('LJw ')..n.prisonDays..b(' . ı'),444,17)
a.text(16,g+60,bN>0 and(b('  ')..bN..b(' .'))or b('  ¡'),444,17)g=g+100
if not n.hasLawyer then
a.btn(8,g,464,60,b('‰F ]M&q $35'),function()if c.cash<35 then a.err=b('˘ $35.');return end
p.tx(function()c.cash=c.cash-35;n.hasLawyer=true end)end)else a.text(16,g+6,b('–ê]MÃHÀhÁp[Uı.'),448,18)end
g=g+66
local c6,c9=e.mercy(n);a.text(16,g,b('˙ı: ')..c6..b('  100 ¬∑ ')..a.Odds.why(c9,2),448,15);g=g+24
end
if d then
a.btn(8,g,464,60,b('–¢¡ '),a.go('street'))end
end
a.bottom(a.go(d and'place'or'deals'))end
local function cI()local c=a.person
if not c then a.screen='start';return end
a.header(b('–ñRY‡='))
a.bold(16,92,c.name,448,30)a.text(16,134,A.birthYear(c)..'‚Äì'..a.year,448,22)local g=a.wrap((e.epitaph()..'.'):gsub('%.%.$','.')..(c.deathNote and' '..c.deathNote or''),172,444,26)+8
a.line(14,g,466,g);g=g+10
for x,E in ipairs(e.lifeSummary())do g=a.wrap(E,g,444,26)+8 end
local b6=A.bioLines(c)local b1=a.Family and#a.Family.heirs()or 0
for N=1,#b6 do if g<(b1>0 and 420 or 500)then g=a.wrap(b6[N],g,444,22,2)+6 end end
if b1>0 then a.btn(8,496,464,64,b('¿E’ŒpB]S r¡M'),a.go('heir'))end
a.btn(8,568,464,64,b('‰„FÚı Î'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,b('ˇ —Ñ'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,b('‰ ~∆ﬂI'),function()a.inGame=false;a.screen='start'end)
end
function e.pack()local l=e.course
local cE=l and table.concat({l.targetEdu,l.cid,bR(l.name),l.classesNeed,l.classesDone,l.missed,l.sponsored and 1 or 0},':')or''local bq={}for x,I in ipairs(e.loans)do
bq[#bq+1]=table.concat({I.id,I.country,string.format('%.2f',I.principal),string.format('%.4f',I.rate),string.format('%.2f',I.accruedInt),I.weeklyPay,I.nextDueDay,I.stage,I.kind},':')
end
return e.prisonDays..'|'..cE..'|'..table.concat(bq,',')end
function e.unpack(W)e.course,e.loans,e.legalCase,e.recovery,e.prisonDays,e.bioSaved=nil,{},nil,nil,0,false
e.bond,e.charityDay,e.lastSelfStudyDay,e.visitDay,e.servedDays=nil,-99,-1,nil,0
if not W or W==''then return end
local di,be,c5=W:match('^(%d+)|([^|]*)|(.*)$')e.prisonDays=tonumber(di)or 0
if be and be~=''then
local ci,d,bt,cA,cw,c8,dr=be:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if ci then
e.course={targetEdu=tonumber(ci),cid=tonumber(d),name=ck(bt),classesNeed=tonumber(cA),classesDone=tonumber(cw),missed=tonumber(c8),sponsored=dr=='1'}
end
end
for aT in(c5 or''):gmatch('[^,]+')do
local R,cC,aQ,dm,co,dB,db,ar,c1=aT:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if R then
e.loans[#e.loans+1]={id=tonumber(R),country=tonumber(cC),principal=tonumber(aQ),rate=tonumber(dm),
accruedInt=tonumber(co),weeklyPay=tonumber(dB),nextDueDay=tonumber(db),stage=tonumber(ar),kind=c1}end
end
end
a.EduLaw=e
p.reg('edu_law',{countryLaw=e.countryLaw,arrestChance=e.arrestChance,accrueLoanDays=e.accrueLoanDays,payLoan=e.payLoan,
checkDeathBio=e.checkDeathBio,day_step=dd,week_end=function()local K=e.bond
if K and a.Jobs and a.Jobs.current then
K.weeks=K.weeks-1
if K.weeks<=0 then e.bond=nil end
end
end,extra=function()local l=e.course
return{lc=e.legalCase,rec=e.recovery,bond=e.bond,ch=e.charityDay,st=e.lastSelfStudyDay,
v=e.visitDay,sd=e.servedDays,bio=e.bioSaved,fee=l and l.fee}end,setExtra=function(t)e.legalCase,e.recovery,e.bond=t.lc,t.rec,t.bond
e.charityDay,e.lastSelfStudyDay,e.visitDay,e.servedDays=t.ch or-99,t.st or-1,t.v,t.sd or 0
e.bioSaved=t.bio or false
if e.course then e.course.fee=t.fee or 40 end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(ad)for x,I in ipairs(e.loans)do
if I.principal>0 then
ad[#ad+1]={string.format('%s: $%.2f (+$%.2f)',b('˝'),I.principal,I.accruedInt),function()a.open('edu_law',2)end}
break
end
end
if e.course then
ad[#ad+1]={b('–£¡: ')..e.course.classesDone..'/'..e.course.classesNeed,function()a.open('edu_law',1)end}end
if e.legalCase then
ad[#ad+1]={b('˜  ')..o(0,e.legalCase.dueDay-(a.elapsed or 0))..b(' .: ')..e.legalCase.charge,function()a.open('edu_law',3)end}
end
end,screens={clinic=cJ,edu_law=cK,bio_end=cI,},})
end
