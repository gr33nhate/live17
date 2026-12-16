local p=L17
do
local a=p.V
local K,C,o,A,J=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,a9,br,aj=a.L,a.esc,a.unesc,a.roll
local k,W,ak,N,a3=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function dl(aJ)local X=0
for q=1,6 do
local bj=k.near(aJ,q)local Z=bj and k.road(aJ,bj)if Z then
local dj=type(Z)=='number'and k.Roads()[Z]or type(Z)=='table'and Z or nil
local aQ=dj and(tonumber(dj[3])or 1)or 1
if aQ>X then X=aQ end
end
end
return X
end
local function bK(ar,fi,L)local y,s=a.Week.travel(ar,fi)if not y then return false end
a.hero,a.sel,a.center=L,L,L
if a.Items then a.Items.onHexEnter(L)end
n.syncHere()
k.updateRoutes()local e=k.S(L)if e then ak.onArrive(e);if a3 then a3.swapActiveTown(e)end;a.screen='place'else a.screen='map'end
if s and s.stopReason then a.err=s.stopReason end
if a.Trip then a.Trip.met(ar)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(ar)end
return true
end
n.ride=bK
local function eB(aJ)if k.W(aJ)~=nil then return true end
for q=1,6 do
local bj=k.near(aJ,q)if bj and k.W(bj)~=nil then return true end
end
return false
end
function n.syncHere()local eu=a.Items and a.Items.hasItem(8)or false
local c_=false
local cG=false
if n.activeVid>0 then
local l=n.getVehicle(n.activeVid)if not l or l.hex~=a.hero then n.activeVid=0 end
end
for x,l in ipairs(n.vehicles)do
if l.hex==a.hero then
if n.activeVid==0 and l.cond>0 then n.activeVid=l.id end
if l.kind=='boat'and l.cond>0 then c_=true end
if l.id==n.activeVid and l.cond>0 then
if l.kind=='car'and(l.fuel or 0)>0 then cG=true end
end
end
end
a.boat=eu or c_
a.car=cG
end
function n.getVehicle(a2)for x,l in ipairs(n.vehicles)do if l.id==a2 then return l end end
return nil
end
function n.vehiclesAt(aJ)local v={}for x,l in ipairs(n.vehicles)do if l.hex==aJ then v[#v+1]=l end end
return v
end
function n.cargoBonus()local l=n.getVehicle(n.activeVid)if not l or l.hex~=a.hero or l.cond<=0 then return 0,0 end
if n.spec and l.m then local Q=n.spec(l);return Q[11],Q[12]end
if l.kind=='car'then return 120,180 end
if l.kind=='cart'then return 60,90 end
if l.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(T,a1)local e=k.S(a.hero);local j=k.city(a.hero);local d=a.person
if not e or not j or j.ghost or not d then return false,c('˘s›U')end
if T=='car'then
if not a1 and a.year<1930 then return false,c('–êŸLd@‹hıÔr1930 .')end
if a1 and a.year<1922 then return false,c('¿YNƒ Ìˇ¡ V')end
if not a1 and j.class<2 then return false,c('˘Óe Í …=')end
end
local cn=T=='cart'and 38 or T=='boat'and 46 or(a1 and 145 or 320)if d.cash<cn then return false,c('˘ ')..a.dollars(cn)end
return p.tx(function()
d.cash=d.cash-cn
local a2=1
for x,l in ipairs(n.vehicles)do a2=o(a2,l.id+1)end
n.vehicles[#n.vehicles+1]={id=a2,kind=T,hex=a.hero,cond=a1 and 5 or 9,fuel=T=='car'and(a1 and 8 or 20)or 0,}n.activeVid=a2
n.syncHere()
return true
end)end
function n.refuelOrRepair(l)local d=a.person
if not l or not d then return false end
local a_=n.tank and n.tank(l)or 20
if l.kind=='car'and(l.fuel or 0)<a_ then
if d.cash<5 then return false,c('˘Ó“$5 [Â‘œ')end
return p.tx(function()d.cash=d.cash-5;l.fuel=a_;n.syncHere();return true end)end
if l.cond<9 then
local c1=a.Items and a.Items.hasItem(9)local F=c1 and 0 or n.fixCost and n.fixCost(l)or 14
if d.cash<F then return false,c('˘ÓdoËDA*A$')..F end
return p.tx(function()if c1 then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else d.cash=d.cash-F end
l.cond=C(10,l.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(L)
local d=a.person;local l=n.getVehicle(n.activeVid)if not d or not l or l.hex~=a.hero or l.cond<=0 then return false,c('˘Õ∆JUEJMB+')end
local av=k.routeSteps(L)if not av or L==a.hero then return false,c('–ú…K=›e')end
return p.tx(function()local bI,aG={},L
while aG and aG~=a.hero do bI[#bI+1]=aG;aG=k.routeParent(aG)end
local ar,bs,aM=0,a.hero,nil
for aV=#bI,1,-1 do
local bk=bI[aV]local aQ=dl(bk)if l.kind=='car'then
if(l.fuel or 0)<=0 then aM=c('ÿy*ŸIÂ‘E√!');break end
l.fuel=l.fuel-1
if aQ==0 and a.rollHero(100)<=(n.spec and n.spec(l)[9]or 18)then
l.cond=o(0,l.cond-2)if l.cond==0 then aM=c('–ú[+LI[◊]!');break end
end
elseif l.kind=='boat'and not eB(bk)then
aM=c('˛LC€E+&YÒ›¡ÔRY.');break
end
d.energy=o(0,d.energy-o(1,K(N.stepEnergy(d,4)*(l.kind=='car'and 0.35 or 0.6))))ar=ar+(n.hexHours and n.hexHours(l,aQ>=2)or l.kind=='car'and(aQ>=2 and 0.6 or 1)or 2)
bs=bk
if d.energy<p.cfg.energyStop then aM=c('˜*dy*∆GÏŸI›US·.');break end
end
if bs==a.hero then return false,aM or c('˜’ÔfLŸ.')end
l.hex=bs
ar=o(1,math.ceil(ar))if not bK(ar,l.kind=='car'and'ride'or'tent',bs)then return true end
if aM then a.err=aM end
return true
end)end
function n.listTickets(bc,aw)local ap,aE=k.Cities()[bc],k.Cities()[aw]if not ap or not aE or ap.ghost or aE.ghost or bc==aw then return{}end
local cB,cD=k.xy(ap.cells[1]);local cC,cE=k.xy(aE.cells[1])
local al=o(1,math.abs(cB-cC)+math.abs(cD-cE))local v={}if ap.roadNet and ap.roadNet==aE.roadNet and al<=45 then
local bo=aj(bc*13+aw,(a.elapsed or 0)+101,6)-1
local be=o(2,A(al*(a.year>=1955 and 0.45 or 0.75)))local ck=be>10
local bb=o(3,A(al*0.45))+(ck and 4 or 0)v[#v+1]={mode='bus',tag=ck and c('˜ ')or c('˛'),title=c('–úÍO~Ê'),fare=bb,hours=be,overnight=ck,seats=bo,toCid=aw
}end
if ap.railNet and ap.railNet==aE.railNet then
local eo=not ap.station or not aE.station
if eo then
v[#v+1]={mode='freight',tag=c('–ì…ZRVT'),title=c('–ñ/RVÒ(€EZƒC›÷)'),
fare=0,hours=0,seats=-1,toCid=aw}else
local bo=aj(bc*19+aw,(a.elapsed or 0)+202,8)local be=o(1,A(al*(a.year>=1955 and 0.28 or 0.40)))local bb=o(5,A(al*0.70))v[#v+1]={mode='rail',tag=c('–ëDÊCE'),
title=c('¿‰~M◊'),fare=bb,hours=be,overnight=be>12,seats=bo,toCid=aw}end
end
if a.year>=1938 and ap.class>=3 and aE.class>=3 and al>=10 then
local bo=aj(bc*29+aw,(a.elapsed or 0)+303,5)-1
local bb=o(18,A(al*1.65))
v[#v+1]={mode='air',tag=c('–ëDÊC‡'),title=c('–ê'),fare=bb,hours=o(1,A(al*0.12)),overnight=false,seats=bo,toCid=aw}end
return v
end
function n.buyTicket(G)local d=a.person
if not G or G.seats<=0 then return false,c('–úz [‡Y^V')end
if d.cash<G.fare then return false,c('˘CPÕ= [*V')end
return p.tx(function()d.cash=d.cash-G.fare
local dO=aj(G.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if G.mode=='air'and dO<=10 then
d.cash=d.cash+G.fare
a.Week.travel(1)return false,c('–†r@e¡Ì-BMYd‚Äî eAB*ÕœJˇedMUDı!')end
local d5=k.Cities()[G.toCid]d.energy=o(0,d.energy-C(16,o(2,G.hours)))
bK(G.hours,'ride',d5.cells[1])return true
end)end
function n.checkHitchhike()local dm=dl(a.hero)if dm<=0 and not k.city(a.hero)then
return false,c('–ó I=KÀ◊~]A^MÂ.')
end
if(a.hour or 8)>=21 then return false,c('˘ı [JCOyH–õCXAU‡.')end
local c8=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==c8 then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local d=a.person
local ej=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local fd=dm*10
local dR=((d.stats and d.stats[5]or 5)-5)*4
local dI=N.curVolume(d)>35 and-18 or 0
local a7=J(ej+fd+dR+dI,5,85)
local Z=aj(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local y=Z<=a7
local L=nil
if y then
local aI,bl=k.city(a.hero),{}for e,m in ipairs(k.Cities())do
if not m.ghost and e~=k.S(a.hero)and(not aI or aI.roadNet==m.roadNet)then
local av=k.routeSteps(m.cells[1])
if av and av>=2 and av<=10 then bl[#bl+1]=m.cells[1]end
end
end
for x,S in ipairs(bl)do if S==a.sel then L=S end end
L=L or bl[aj(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),o(1,#bl))]if not L then y=false end
end
local P=y and(c('˙DU*·RYSQIE')..k.shortPlace(L))
or c('–óB—çÂKËrO»f›U*Ô(“M«sıˇ~Ë).')n.hitchKey=c8
n.hitchRes={ok=y,msg=P,destHex=L}return y,P,L
end
local function cZ(L,aU)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(L,aU)else aU()end
end
local function ed()local d=a.person;local e=k.S(a.hero);local j=k.city(a.hero)n.syncHere()a.header(c('˛'),k.shortPlace(a.hero))
a.tabs({c('˝'),c('–¢'),c('–ê')})if a.filter==1 then
local bw=k.S(a.sel)if not e then
a.wrap(c('˝dzI€E√MQO.'),216,444,26)elseif not bw or bw==e then
a.bold(16,210,c('˝B“«@ıŒ:'),448,19)local aK={}for Y,m in ipairs(k.Cities())do
if Y~=e and not m.ghost then
local X
for x,G in ipairs(n.listTickets(e,Y))do if G.seats>=0 and(not X or G.fare<X.fare)then X=G end end
if X then aK[#aK+1]={m,X}end
end
end
table.sort(aK,function(w,g)return w[2].fare<g[2].fare end)if#aK==0 then a.wrap(c('˙ıBO‡EfYSH˙DıÔM‰Gœ~JMKA]B+.'),248,444,26)end
local t,B=a.pager(716,#aK,7)for E=t,B do
local m,G=aK[E][1],aK[E][2]local g=242+(E-t)*67
a.card(8,g,464,62,function()a.sel=m.cells[1];a.page=1 end)a.bold(16,g+7,k.title(m),330,20)a.text(16,g+35,G.title..' ¬∑ ~'..G.hours..c(' ')..' ¬∑ '..k.title(k.Countries()[m.country]),340,16)
a.bold(366,g+18,c(' $')..G.fare,96,20,true)end
else
a.bold(16,212,c('˛ . ')..k.title(k.Cities()[bw]),290,21)a.btn(320,206,152,42,c('˛…C]Œ'),function()a.sel=a.hero end)local az=n.listTickets(e,bw)
if#az==0 then
a.wrap(c('¿EuˇO^V&—çAzBfod]~*AQ”H–ú“Ú zI√…+ Í.'),262,444,26)end
for D,G in ipairs(az)do
local g=258+(D-1)*96
a.card(8,g,464,88)a.bold(16,g+8,G.title,316,20)if G.seats<0 then
a.text(16,g+42,c('¿‰ *VZ V'),316,18)else
a.text(16,g+36,'$'..G.fare..' ¬∑ '..c('  ')..G.hours..c(' ')..(G.overnight and c('GrU‡+')or''),316,18)
a.text(16,g+60,G.seats>0 and(c('uYƒ z&')..G.seats)or c('[‡Y^z V'),316,17)if G.seats>0 then
a.btn(334,g+16,128,56,c('˝'),function()cZ(k.Cities()[G.toCid].cells[1],function()local y,P=n.buyTicket(G)
if not y then a.err=P end
end)end)end
end
end
end
elseif a.filter==2 then
local aI=n.vehiclesAt(a.hero)local g=208
local t,B=a.pager(716,#aI,3)for D=t,B do
local l=aI[D]local a_=n.tank(l)a.card(8,g,464,108)a.bold(16,g+7,n.name(l)..(l.id==n.activeVid and c(' jsVC[=')or''),448,20)
a.text(16,g+33,c('›OC')..l.cond..'/10'..(l.kind=='car'and(c(' jÂ‘E')..l.fuel..'/'..a_)or'')..c(' ¬∑  +')..n.spec(l)[11]..c(' '),448,17)local w=12
local function ct(eF,aU)a.btn(w,g+56,150,46,eF,aU);w=w+152 end
if l.kind=='car'and l.fuel<a_ or l.cond<9 then
ct(l.kind=='car'and l.fuel<a_ and c('–ë $5')or a.Items and a.Items.hasItem(9)and c('–ßO&VL')or c('–† $')..n.fixCost(l),function()n.activeVid=l.id;local y,M=n.refuelOrRepair(l);a.err=not y and M or nil
end)end
if l.id~=n.activeVid then ct(c('–ï«[='),function()p.tx(function()n.activeVid=l.id;n.syncHere();k.updateRoutes()end)end)end
if e then
ct(c('¿F«$')..n.value(l),function()a.confirm(c('¿: ')..n.name(l)..'?',c('ˆdMSC')..a.dollars(n.value(l))..'.',function()a.Market.sellVehicle(l)end,c('¿'))
end)end
g=g+114
end
if#aI==0 then g=a.wrap(c('–ó Ih‡EJMBVH–ú[¡K”GCd¡ ›*.'),212,444,24)+8 end
if e and j and not j.ghost then
a.btn(8,574,464,62,c('–†U&ƒGMœ‰GY‰'),a.go('cars'))
end
if#n.vehicles>#aI then a.btn(8,644,464,62,c('–ìC›LU&Az'),a.go('spots'))end
else
local y,P,L=n.checkHitchhike()local g=a.wrap(P,216,444,26)if y and L then
a.btn(8,g+16,464,64,c('˜zI√MqE')..k.shortPlace(L),function()
cZ(L,function()p.tx(function()N.gainCraft(d,8,0)bK(C(12,o(2,(k.routeSteps(L)or 3))),'ride',L)end)end)end)g=g+80
end
a.btn(8,g+16,464,64,c('–ñ«[ufˇ¡ Ë'),function()if a.Week.spend(60)then d.energy=o(0,d.energy-3)end
end)end
a.bottom(a.go(e and'place'or'map'))end
function n.tripOptions(fz)n.syncHere()local l=n.getVehicle(n.activeVid)if l and l.hex==a.hero and l.cond>0 then
local ai=c('–ï: ')..n.name(l)a.btn(8,C(600,fz+8),464,62,ai,function()
local dn=function()local y,M=n.driveTo(a.sel)if not y then a.err=M end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,dn)else dn()end
end)return true
end
end
function n.pack()local cA={}for x,l in ipairs(n.vehicles)do
cA[#cA+1]=table.concat({l.id,l.kind,l.hex,l.cond,l.fuel or 0},':')end
return n.activeVid..'|'..table.concat(cA,',')..'|'end
function n.unpack(aa)n.vehicles,n.activeVid={},0
if not aa or aa==''then return end
local dH,ft=aa:match('^(%d+)|([^|]*)|(.*)$')
n.activeVid=tonumber(dH)or 0
for aN in(ft or''):gmatch('[^,]+')do
local Y,eD,bf,dW,ek=aN:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if Y then
n.vehicles[#n.vehicles+1]={id=tonumber(Y),kind=eD,hex=tonumber(bf),cond=tonumber(dW),fuel=tonumber(ek)}
end
end
n.syncHere()end
a.Transit=n
p.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=ed,},})
end
do
local a=p.V
local K,C,o,A,J=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,aj=a.L,a.roll
local k,W,ak,N=a.World,a.Civic,a.Know,a.Hero
local i={fame={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function i.getFame(e)return(e and i.fame[e])or 0 end
function i.addFame(e,ag)if not e then return 0 end
if(ag or 1)>1 and a.Odds and a.Odds.has('name')then ag=A(ag*1.5)end
i.fame[e]=J((i.fame[e]or 0)+(ag or 1),-100,100)return i.fame[e]end
function i.ensureCityGov(e)local j=k.Cities()[e]if not j then return 10,150,55 end
if not i.cityTax[e]then i.cityTax[e]=10 end
if not i.treasury[e]then i.treasury[e]=360+j.class*240 end
if not i.approval[e]then i.approval[e]=J(j.support or 56,35,75)end
return i.cityTax[e],i.treasury[e],i.approval[e]end
function i.changeApproval(e,ag)i.ensureCityGov(e)i.approval[e]=J((i.approval[e]or 55)+ag,0,100)
return i.approval[e]end
function i.potential(e)local j=k.Cities()[e]return J(A((j.pop or 2000)/110)+(j.now or 0)*48,120,1260)end
function i.cityBudgetNumbers(e)local j=k.Cities()[e]if not j or j.ghost then return 0,0,0 end
local an=i.ensureCityGov(e)local bR=i.potential(e)local dD=an>14 and o(0.55,1.0-(an-14)*0.06)or(an<8 and 1.10 or 1.0)local aY=A(bR*(an/10.0)*dD)local q=j.d or{care=5,clean=5,safe=5}
local aL=A(bR*0.74+(q.care+q.clean+q.safe)*(bR*0.012))if a.Mayor then aL=a.Mayor.spending(e)end
local cl=a.Town and a.Town.revenue(e)or 0
if cl>0 then aY=aY+cl else aL=aL-cl end
return aY,aL,(aY-aL)
end
function i.mayorSalary()if i.mayorCid<=0 then return 0 end
local j=k.Cities()[i.mayorCid]if not j or j.ghost then return 0 end
return o(40,A((W.meanWeeklyWage(j)or 25)*2.0))end
function i.pollSupport(e)local d=a.person;local j=k.Cities()[e]
if not d or not j then return 0,50 end
local by=i.getFame(e)local ef=((d.edu or 1)-1)*5
local dS=(d.stats and d.stats[5]or 5)*2
local es=K(N.craftLevel(d,16)*0.28)local e0=(a.Past and a.Past.hero(d)or 0)-((d.traits and d.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or i.campPts or 0)
local b6=0
for x,m in ipairs(ak.contacts)do if m.cid==e and(m.trust or 0)>=50 then b6=b6+1 end end
local c4=J(A(by*0.4+ef+dS+es+C(5,b6)*3+e0),5,96)local c5=J(j.support or 52,42,74)
return A(c4*100/o(1,c4+c5)),c5
end
function i.giveSpeech(e)local d=a.person
if(a.elapsed or 0)==i.lastSpeechDay then
return false,c('ˆdÓC÷DLA‡Y^‚Äî ÏYSCoJ!')
end
if d.energy<10 then return false,c('˘Ó“10 YFDARDO')end
return p.tx(function()if not a.Week.spend(120)then return false,a.err end
i.lastSpeechDay=a.elapsed or 0
d.energy=o(0,d.energy-10)local bd=4+K((d.stats and d.stats[5]or 5)*0.6)
N.gainCraft(d,16,2)local ci=i.addFame(e,bd)i.lastActionMsg=c('ˆD*A[ˇ! –òzUD&')..ci..'/100.'a.log(c('¿'),i.lastActionMsg)return true
end)end
function i.runCampaignAds(e)
local d=a.person;local j=k.Cities()[e]local F=18+(j and j.class or 1)*8
if d.cash<F then return false,c('˘ ')..a.dollars(F)end
if(a.elapsed or 0)-i.lastAdsDay<3 then return false,c('–õDZAˇ¡R∆K‚Äî„sıˇ^^N◊ q=.')end
return p.tx(function()i.lastAdsDay=a.elapsed or 0
d.cash=d.cash-F
local ci=i.addFame(e,12)N.gainCraft(d,16,3)i.lastActionMsg=c('¿s÷pƒCDPA√V! –òzUD&')..ci..'/100.'
a.log(c('¿'),i.lastActionMsg)return true
end)end
function i.runForMayor(e,bM)local d=a.person;local j=k.Cities()[e]if not d or not j or j.ghost then return false end
if(d.edu or 1)<2 then return false,c('˘Óe @^d€ƒ~PzK(2/4)')end
if not bM and i.getFame(e)<25 then return false,c('˘Ó[zUDI√ÍCK25/100')end
if i.mayorCid>0 then return false,c('ˆ  —ç.')end
if not bM and(a.elapsed or 0)-i.lastRunDay<182 then
return false,c('˜sıˇC÷pdN◊ ')..(182-(a.elapsed or 0)+i.lastRunDay)..c(' .')end
if not bM and d.cash<25 then return false,c('–òJQƒRUr$25')end
return p.tx(function()if not bM then d.cash=d.cash-25 end
i.lastRunDay=a.elapsed or 0
local fh=i.pollSupport(e)local fo=aj(e*43,(a.elapsed or 0)+811,11)-6
local bz=J(fh+fo,8,94)if bz>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
i.ensureCityGov(e)
i.mayorCid=e
i.termWeeksLeft=52
i.approval[e]=J(bz+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
d.jobTitle=c('–ú—ç . ')..k.title(j)i.lastActionMsg=c('¿˙–ë–ï˛–ê ('..bz..'%)! ˆ  –ú—ç . '..k.title(j)..'!')
a.log(c('ˆ'),i.lastActionMsg)return true
else
i.addFame(e,5)i.lastActionMsg=c('˘ '..bz..'% ( 51%). –£ !')a.log(c('ˆ'),i.lastActionMsg)
return false,i.lastActionMsg
end
end)end
function i.adjustTax(e,ag)if i.mayorCid~=e then return false end
i.ensureCityGov(e)if i.lastDecree.tax==(a.elapsed or 0)then return false,c('˘L eıKfËˇCJB√e.')end
local dd=i.cityTax[e]local ch=J(dd+ag,4,20)if ch==dd then return false end
return p.tx(function()i.cityTax[e]=ch
i.lastDecree.tax=a.elapsed or 0
local dF=ag>0 and(-ag*2)or(-ag)i.changeApproval(e,dF)
i.lastActionMsg=c('–ì  ¡: '..ch..'% ( '..i.approval[e]..'%).')a.log(c('–ú—ç'),i.lastActionMsg)return true
end)end
function i.mayorDecree(e,ac)local j=k.Cities()[e]if i.mayorCid~=e or not j then return false end
local x,V=i.ensureCityGov(e)local F=ac=='care'and 220 or ac=='edu'and 250 or 190
if V<F then
return false,c('ˆ      ( $'..F..',  $'..V..')!')end
if(a.elapsed or 0)-(i.lastDecree[ac]or-99)<14 then
return false,c('ﬂ@dÓCH˘ZCJMOC‚Äî N◊ C=≈.')
end
return p.tx(function()i.treasury[e]=V-F
i.lastDecree[ac]=a.elapsed or 0
local t=i.acts[e]or{};i.acts[e]=t
local aG=t[ac]and t[ac][1]or 0
t[ac]={C(4,aG+2),26}W.refresh()local q,cp=j.d,ac=='care'and 5 or ac=='clean'and 4 or ac=='safe'and-2 or 6
i.changeApproval(e,cp)local fw=ac=='care'and c('–ë€O¯&s¯[')..q.care..'/10'or ac=='clean'and c('ˆYBApT&D@B')..q.clean..'/10'or ac=='safe'and c('¿P…‘&◊UDI')..q.safe..'/10'
or c('–®WdAOÛSÕM*Ae')i.lastActionMsg=fw..' ¬∑ -$'..F..c(' TdjYuÊOC')..(cp>0 and'+'or'')..cp..'%'a.log(c('–ú—ç'),i.lastActionMsg)
return true
end)end
local function dT(j,q)local e=j.id or 0
if e==0 then for D,m in ipairs(k.Cities())do if m==j then e=D;break end end end
local t=i.acts[e]if not t then return end
for x,E in ipairs({'care','clean','safe'})do
if t[E]then q[E]=J((q[E]or 5)+t[E][1],0,10)end
end
if t.care and j.services[3]then j.services[3].open=o(1,j.services[3].open)end
if t.safe and j.services[4]then j.services[4].open=o(1,j.services[4].open)end
if t.edu then for Q=1,2 do if j.services[Q]then j.services[Q].open=o(1,j.services[Q].open)end end end
end
local function dk(d,s,P,fp)i.mayorCid=0;d.jobTitle=nil
i.lastActionMsg=P
a.log(fp,P)if s then s.stopReason=P end
end
local function fl(d,s)local a8=false
for e,t in pairs(i.acts)do
for E,l in pairs(t)do
l[2]=l[2]-1
if l[2]<=0 then t[E]=nil;a8=true end
end
if not next(t)then i.acts[e]=nil end
end
local e=i.mayorCid
local j=e>0 and k.Cities()[e]if e>0 and(not j or j.ghost)then i.mayorCid=0;e=0 end
if e<=0 then if a8 then W.refresh()end;return end
local an,V,O=i.ensureCityGov(e)local x,x,bG=i.cityBudgetNumbers(e)V=V+bG
if an>=16 then O=O-5
elseif an>=13 then O=O-2
elseif an<=6 then O=O+2 end
if a.Mayor then
i.approval[e]=O
O=O+a.Mayor.week(d,e,s)if i.mayorCid~=e then return end
end
if V<0 then
O=O-6
local t=i.acts[e]or{};i.acts[e]=t
t.clean={o(-4,(t.clean and t.clean[1]or 0)-1),12};a8=true
i.lastActionMsg=c('˝  ($'..V..'):   ,    ı.')
a.log(c('–ú—ç'),i.lastActionMsg)else
local af=a.rollHero(100)if af<=8 then
local t=i.acts[e]or{};i.acts[e]=t
t.clean={o(-4,(t.clean and t.clean[1]or 0)-2),8};a8=true;O=O-4
i.lastActionMsg=c('¿FLEWp&‘¯ÈGYuÊOC-4%.')
a.log(c('–ú—ç'),i.lastActionMsg)elseif af>=92 then
V=V+130;O=O+3
i.lastActionMsg=c('–Ø   $130,  +3%.')end
end
if a8 then W.refresh()end
i.treasury[e],i.approval[e]=V,J(A(O),0,100)if i.approval[e]<22 or V<-300 then
i.treasury[e]=o(0,V)dk(d,s,c('˜ZÕ÷J* =ZN:Rd€Cf—ç.'),c('˙'))
return
end
local dp=i.mayorSalary()d.cash=d.cash+dp
if s then s.earned=(s.earned or 0)+dp end
d.weeksExp=(d.weeksExp or 0)+1
i.termWeeksLeft=o(0,i.termWeeksLeft-1)if i.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(d,e)
elseif i.termWeeksLeft==0 then
i.lastRunDay=-999
dk(d,s,c('˜Ft—çByeH–ú“L@FPÔUh.'),c('–ú—ç'))end
end
local function cT()
local e=k.S(a.hero);local j=k.city(a.hero);local d=a.person
if not e or not j or j.ghost then a.screen=e and'place'or'map';return end
local cb=(i.mayorCid==e)local c7=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16)
if cb and p.screens.mayor_office then a.screen='mayor_office';return end
local by=i.getFame(e)local di=i.pollSupport(e)a.header(cb and c('˝ —ç')or c('–†'),k.title(j))local g=72
if cb or c7 then
local an,V,O=i.ensureCityGov(e)local aY,aL,bG=i.cityBudgetNumbers(e)a.card(8,g,464,134)a.bold(16,g+8,c('˝ ')..a.dollars(V)..c(' jB=≈ı ')..(bG>=0 and'+'or'')..a.dollars(bG),444,20)
a.text(16,g+38,c(' ')..a.dollars(aY)..c(' jJYd')..a.dollars(aL)..c(' ¬∑  ')..an..'%',444,17)a.bar(g+64,c('˙'),O,100)a.text(16,g+104,c('–ú¯ ')..j.d.care..c(' j–ßD@B')..j.d.clean..c(' j–ë◊UDI')..j.d.safe,444,17)
g=g+142
if i.lastActionMsg then g=a.wrap(i.lastActionMsg,g+2,444,22,3)+6 end
else
a.card(8,g,464,62)a.bold(16,g+8,c('–ú—ç: ')..W.mayor(j),444,20)a.text(16,g+36,c('–ëıÕK€E@…OAJAA—ç.'),444,16)
g=g+70
if i.lastActionMsg then g=a.wrap(i.lastActionMsg,g+2,444,22,3)+6 end
end
a.bar(g+4,by<0 and c('˛X^Ãh')or c('ˆ ı'),math.abs(by),100)a.bar(g+40,c('–ìWŸBBh'),di,100)
g=g+84
a.btn(8,g,464,58,c('ˆDﬁ[ˇAj2 G10„*'),function()local y,M=i.giveSpeech(e);a.err=not y and M or nil
end)a.btn(8,g+66,464,58,c('–õDZAAVBj$')..(18+j.class*8)..c(' ¬∑ +12 '),function()
local y,M=i.runCampaignAds(e);a.err=not y and M or nil
end)local a6=a.Mayor and a.Mayor.camp
if a6 and a6.cid==e then
a.bold(16,g+136,c('ˆdTPH˛EWŸZO^=&')..o(0,a6.day-(a.elapsed or 0)),448,20)
a.text(16,g+164,c('ˆDGPC‘DZ‰GSCPZ.'),448,17)else
a.btn(8,g+132,464,58,c('ˆ’·È—çdjL ')..a.dollars(a.Mayor.deposit(e)),function()
a.confirm(c('ˆ’·È—ç‹?'),c('˝”O^¡K4 =≈G√eI÷]√XEI√ÍH˜ËrBhrWE')..di..c('%G’e 51%H¿AMsCd›SCƒ=ıı J@.'),function()
local y,M=a.Mayor.nominate(e);a.err=not y and M or nil
end,c('ˆ'))end)end
if not c7 then
a.btn(8,g+198,464,52,c('ˆTA√J'),function()a.open('jobs',3)end)end
if not(a6 and a6.cid==e)then
local aP=g+256
a.bold(16,aP,c('–ß»’“TP'),448,18);aP=aP+25
for x,m in ipairs(a.Mayor.checks(e))do if aP<664 then a.text(16,aP,(m[2]and'+ 'or'- ')..m[1],448,17);aP=aP+22 end end
end
a.bottom(a.go('place'))end
function i.pack()
local b5,cz,cy,bP={},{},{},{}for e,l in pairs(i.fame)do if l~=0 then b5[#b5+1]=e..':'..l end end
for e,l in pairs(i.cityTax)do cz[#cz+1]=e..':'..l end
for e,l in pairs(i.treasury)do cy[#cy+1]=e..':'..l end
for e,l in pairs(i.approval)do bP[#bP+1]=e..':'..l end
return table.concat({i.mayorCid,i.termWeeksLeft,table.concat(b5,','),table.concat(cz,','),table.concat(cy,','),table.concat(bP,',')},'|')end
function i.unpack(aa)i.fame,i.cityTax,i.treasury,i.approval={},{},{},{}
i.mayorCid,i.termWeeksLeft,i.lastActionMsg=0,0,nil
i.acts,i.lastDecree={},{}i.lastSpeechDay,i.lastAdsDay,i.lastRunDay=-9,-9,-999
if not aa or aa==''then return end
local d={}for w in(aa..'|'):gmatch('([^|]*)|')do d[#d+1]=w end
i.mayorCid=tonumber(d[1])or 0
i.termWeeksLeft=tonumber(d[2])or 0
local function bA(fn,ee)for aN in(fn or''):gmatch('[^,]+')do
local E,l=aN:match('^(%d+):([%-%d]+)$')if E then ee[tonumber(E)]=tonumber(l)end
end
end
bA(d[3],i.fame);bA(d[4],i.cityTax)
bA(d[5],i.treasury);bA(d[6],i.approval)end
a.Politics=i
p.reg('politics',{getFame=i.getFame,addFame=i.addFame,changeApproval=i.changeApproval,mayorSalary=i.mayorSalary,runForMayor=i.runForMayor,
week_end=fl,city_mod=dT,extra=function()return{sp=i.lastSpeechDay,ad=i.lastAdsDay,run=i.lastRunDay,acts=i.acts,dec=i.lastDecree}end,setExtra=function(w)i.lastSpeechDay,i.lastAdsDay,i.lastRunDay=w.sp or-9,w.ad or-9,w.run or-999
i.acts,i.lastDecree=w.acts or{},w.dec or{}if next(i.acts)and#k.Cities()>0 then W.refresh()end
end,pack=i.pack,unpack=i.unpack,deal_cards=function(ae)if i.mayorCid>0 then
local e=i.mayorCid
local j=k.Cities()[e]
local x,V,O=i.ensureCityGov(e)ae[#ae+1]={c('–ú—ç . ')..(j and k.title(j)or'?')..': '..c(' ')..a.dollars(V)..' ¬∑ '..O..'%',a.go('politics')}end
end,screens={mayor=cT,politics=cT},
})
end
do
local a=p.V
local K,C,o,A,J=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,a9,br,aj=a.L,a.esc,a.unesc,a.roll
local k,W,ak,N,a3=a.World,a.Civic,a.Know,a.Hero,a.Store
local function au(w)return K(w*100+0.5)/100 end
local h={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function h.countryLaw(bu)bu=bu or 1
local cs=(a.seed or 1)+bu*97
local dM=(cs%3)
local d2=(cs%4==0)local dZ=J(4+(cs%6)+(a.year>=1970 and 1 or 0),2,10)return{country=bu,betRule=dM,debtArrest=d2,courtIndep=dZ,}end
function h.localClinicState(e)local j=k.Cities()[e]if not j or j.ghost then return'none',c('ˆ MQOA=K€O¯')end
local eE=ak.visited[e]or ak.get(e,'clinic')if not eE and k.S(a.hero)~=e and not a.debug then
return'unknown',c('–ïˇ¡ f÷O (’“Àﬁ*AMœO)')end
local ds=j.services and j.services[3]
if not ds then return'none',c('–ë€O¯d IV')end
if ds.open<=0 then return'closed',c('–úzX^€O¯Bo‹Î')end
local fa=(j.d.care<=2)and(aj(e*13,(a.elapsed or 0)+77,100)<=45)if fa then return'full',c('–ë€O¯BJ@VG“‡Y^z V')end
return'open',c('¿i¡ @‹K(J S)')end
function h.findNearestClinics()local v={}local bf,b9=k.xy(a.hero)for e,m in ipairs(k.Cities())do
if not m.ghost and m.services and m.services[3]and m.services[3].open>0 then
local bY,bZ=k.xy(m.cells[1])local al=math.abs(bf-bY)+math.abs(b9-bZ)local av=k.routeSteps(m.cells[1])local F=k.routeCost(m.cells[1])v[#v+1]={cid=e,city=m,dist=al,steps=av,cost=F,hex=m.cells[1]}end
end
table.sort(v,function(t,B)return(t.cost or 9999)<(B.cost or 9999)end)
return v
end
function h.visitClinic(e)local d=a.person;local H,P=h.localClinicState(e)if H~='open'then return false,P end
local aT=6+(d.illness or 0)*4
if d.cash<aT then return false,c('¿¡  ')..a.dollars(aT)end
if h.visitDay==a.elapsed then return false,c('ˆJRr‡Y^ÓC@Q.')end
if not a.Week.spend(120)then return false,a.err end
return p.tx(function()h.visitDay=a.elapsed
d.cash=d.cash-aT
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
N.heal(d,12)h.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=e,}ak.record(e,'clinic',c('˙ $')..aT,c('¯'),true)return true
end)end
function h.charityVisit(e)local d=a.person;local H,P=h.localClinicState(e)if H~='open'then return false,P end
if(a.elapsed or 0)-h.charityDay<7 then return false,c('–ë Pƒ~Ï¡ ‚Äî JÈ=≈ı.')end
if not a.Week.spend(300)then return false,a.err end
return p.tx(function()h.charityDay=a.elapsed or 0
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
N.heal(d,5)h.recovery={daysLeft=6+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=e}
return true
end)end
function h.availableCourse(e,el)local d=a.person;local j=k.Cities()[e]if not j or j.ghost then return nil end
local am=el or((d and d.edu or 1)+1)if am>4 then return nil end
if am==2 then
if(j.services and j.services[1]and j.services[1].open>0)or(j.class or 1)>=2 and not a.Works.lacks(e,1)then
return{targetEdu=2,name=c('ˆN^WB(PzP)'),classes=8,fee=18}end
elseif am==3 then
if(j.class or 1)>=2 then
return{targetEdu=3,name=c('–†w eUC*ˇC/ ˝Ws'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(j.services and j.services[10]and j.services[10].open>0)then
return{targetEdu=3,name=c('ÿƒ~OÁ (EM)'),classes=14,fee=46}end
elseif am==4 then
if j.services and j.services[2]and j.services[2].open>0 then
return{targetEdu=4,name=c('–ìŸŒDeƒ~–£OÛSÕ(ˆ–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(j.power or 0)>=65 and(j.class or 1)>=2 then
return{targetEdu=4,name=c('˛D¯ƒ~ˆ–£–ó (–òNV)'),classes=20,fee=85}
end
end
return nil
end
function h.findNearestSchools(eQ)local v={}local bf,b9=k.xy(a.hero)local d0=k.S(a.hero)for e,m in ipairs(k.Cities())do
if e~=d0 and not m.ghost then
local z=h.availableCourse(e,eQ)if z then
local bY,bZ=k.xy(m.cells[1])
local cR=math.abs(bf-bY)+math.abs(b9-bZ)local av=k.routeSteps(m.cells[1])local F=k.routeCost(m.cells[1])local c2=(m.services and m.services[2]and m.services[2].open>0)and true or false
local fx=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(m))or 8
local cU=W and W.econState and W.econState(m)v[#v+1]={cid=e,city=m,hex=m.cells[1],distKm=o(5,cR*5),steps=av,sortKey=(F or(cR*12))-(c2 and 8 or 0),crs=z,hasUni=c2,wkRent=fx,econTag=cU and cU.tag or'',}end
end
end
table.sort(v,function(t,B)return t.sortKey<B.sortKey end)return v
end
function h.enroll(z,bp)local d=a.person
if not z or h.course then return false end
if bp then
if not(a.Jobs and a.Jobs.current)then return false,c('˘Óe J@YPQ')end
elseif d.cash<z.fee then
return false,c('˘Ó“BÁr')..a.dollars(z.fee)end
return p.tx(function()if not bp then d.cash=d.cash-z.fee end
local eA=o(0,(d.stats and d.stats[4]or 5)-5)local eW=o(4,z.classes-eA)
h.course={targetEdu=z.targetEdu,cid=k.S(a.hero)or 1,name=z.name,classesNeed=eW,classesDone=0,missed=0,sponsored=bp and true or false,bondWeeks=bp and 8 or 0,fee=z.fee,}if bp then h.bond={weeks=8,fee=z.fee}end
return true
end)end
function h.onJobQuit()local B,d=h.bond,a.person
if not B or not d then return end
local aR=o(1,A(B.fee*B.weeks/8))local bH=C(d.cash,aR)d.cash=d.cash-bH;d.rentDebt=d.rentDebt or 0
h.bond=nil
if h.course then h.course.sponsored=false end
a.log(c('–£¡'),c('–¶  :  $'..bH..'.'))end
local function cY(z,s)local d=a.person
d.edu=o(d.edu or 1,z.targetEdu)if d.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if z.targetEdu>=4 then a.Odds.grow(6,100)end
end
h.course=nil
local P=c('˛+ Me&')..z.name..c('. –ò ')..d.stats[4]..'/10.'a.log(c('˛'),P)if s then s.stopReason=P else a.err=P end
end
function h.accrueLoanDays(r,bv)if not r or r.principal<=0 or bv<=0 then return 0 end
local cH=au(r.principal*r.rate*bv/365.0)r.accruedInt=au((r.accruedInt or 0)+cH)return cH
end
function h.payLoan(r,aC)local d=a.person
if r then aC=C(aC,au((r.principal or 0)+(r.accruedInt or 0)))end
if not r or not d or aC<=0 or d.cash<math.ceil(aC)then return false end
return p.tx(function()local dP=math.ceil(aC)d.cash=d.cash-dP
local dg=C(r.accruedInt or 0,aC)
r.accruedInt=au((r.accruedInt or 0)-dg)local e2=au(aC-dg)r.principal=o(0,au(r.principal-e2))r.stage=0
r.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function h.creditLimit()local bg=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bg=bg+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for x,b in ipairs(a.Biz and a.Biz.firms or{})do if not b.illegal then bg=bg+o(0,b.lastProfit or 0)end end
local as=K(bg*8/10)*10
if a.person.traits and a.person.traits.record then as=K(as/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then as=o(1000,as)end
return as
end
function h.garnish(e1)local cv=0
for x,r in ipairs(h.loans)do
if r.principal>0 and(r.stage or 0)>=3 then
local w=C(K(e1/4),math.ceil(r.principal+r.accruedInt))
if w>0 then
local D=C(r.accruedInt,w)r.accruedInt=au(r.accruedInt-D)r.principal=o(0,au(r.principal-(w-D)))cv=cv+w
end
break
end
end
return cv
end
function h.takeLoan(co,fc,fv,T,ev)local d=a.person;local e=k.S(a.hero);local j=k.city(a.hero)
if not d or not e or not j or j.ghost then return false,c('˘Óe /TB√Í')end
local c0=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local et=a.Items and next(a.Items.ownedHome)~=nil
for E=#h.loans,1,-1 do if h.loans[E].principal<=0 then table.remove(h.loans,E)end end
for x,U in ipairs(h.loans)do
if U.kind==(T or'general')then return false,c('–¢y~sKRrÓCzH˜XLBMSC‡.')end
end
if T=='student'then
if not ev and not c0 then
return false,c('˛     (   60+)  ')end
elseif not c0 and not et then
return false,c('–ëtÊÕMÛ¡ƒ~Y *A+R„uDeUD')
end
if T~='student'and T~='family'and co>h.creditLimit()then
return false,c('–ët@Z «f€C')..a.dollars(h.creditLimit())end
return p.tx(function()local Y=1
for x,U in ipairs(h.loans)do Y=o(Y,U.id+1)end
local r={id=Y,country=j.country,principal=au(co),rate=fc,accruedInt=0.0,weeklyPay=fv,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=T or'general',}h.loans[#h.loans+1]=r
d.cash=d.cash+K(co)return true,r
end)
end
function h.arrestChance(bV,dK)local ff=bV and bV.d and bV.d.safe or 5
local Q=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return J((dK or 18)+ff*6-Q,5,95)end
function h.mercy(u)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{K(a.Odds.fame(u.cid)/5),{' '}},{u.hasLawyer and 22 or 0,{''}},{a.Odds.has('law')and 15 or 0,{'XOCoyU'}},{-7*C(4,a.Prison and a.Prison.terms or 0),{'ÀCF‰'}}},2,75)
end
function h.openCase(e,bt,cX,aB,bv)if a.Prison then aB=C(120,A(aB*(1+0.25*C(4,a.Prison.terms))))end
local bm=a.person;if bm and(bm.probation or 0)>(a.elapsed or 0)then aB=C(120,aB+10);bm.probation=nil end
if a.Mayor then a.Mayor.onCase(bt,aB)end
local j=k.Cities()[e]local cP=j and j.country or 1
local u=h.legalCase
if u and u.country==cP then
if not u.charge:find(bt,1,true)then u.charge=u.charge..', '..a.lower(bt)end
u.fine=u.fine+cX
u.prisonDays=C(120,o(u.prisonDays,aB)+K(C(u.prisonDays,aB)/2))return u
end
h.legalCase={country=cP,cid=e,charge=bt,dueDay=(a.elapsed or 0)+(bv or 3),fine=cX,prisonDays=aB,hasLawyer=false}return h.legalCase
end
function h.commitTheft()local e=k.S(a.hero);local j=k.city(a.hero);local d=a.person
if not e or not j or j.ghost or not d then return false end
if d.energy<20 then return false,c('˘Ó“@^d20 YFD.')end
if not a.Week.spend(120)then return false,a.err end
return p.tx(function()d.energy=d.energy-10
local bd=12+j.class*8
local a7=h.arrestChance(j,20)local Z=a.rollHero(100)if Z<=a7 then
h.openCase(e,c('˝'),bd*2,14,3)for x,m in ipairs(ak.contacts)do if m.cid==e then m.trust=o(0,m.trust-18)end end
return false,c('ÿNO! ˘XeEUCJJQDEN◊ 3 .')else
d.cash=d.cash+bd
d.stress=J((d.stress or 0)+8,0,100)return true,c('–£ $')..bd
end
end)end
local cF={
hunger={'–£N KWY'},illness={'–£N KW◊O'},exhaustion={'˘C÷NLE]'},age={'–£N KDFD'},violence={'¿ÈU ≈'},road={'¿È]'},
heart={'–£  ¯'},tb={'–£N KNÁ¡o'},ulcer={'–£  '},tumor={'–£  '},sugar={'–£  '},side={'–£N Ke¯S'},
work={'¿ [J@'},crash={'¿Èhi'},crime={'¿ K…tJSQ'},luck={'¿ EQM~ËUD'},fire={'¿ A‹Co'},river={'¿G^Ê¡T'},
food={'–£NG@J∆Ii”'},rabies={'–£N KeDh'},fall={'¿G√r‹'},bone={'–£NGMŒ∆IyDı'},}function h.epitaph()local d=a.person
local m=cF[d.deathCause or'exhaustion']or cF.exhaustion
local b8=c(m[1],m[2])if a.ru and d.sex==2 then b8=b8:gsub('^–£–º–µ—Ä([ ,])','–£–º–µ—Ä–ª–∞%1'):gsub('^–ü–æ–≥–∏–± ','–ü–æ–≥–∏–±–ª–∞ ')end
return b8..', '..k.shortPlace(a.hero)..', '..N.age(d)..c(' .')
end
function h.lifeSummary()local d=a.person
local v={}local b7,X=0,nil
b7=a.Items and#a.Items.allProps()or 0
for x,m in ipairs(ak.contacts)do if not X or(m.trust or 0)>X.trust then X=m end end
v[#v+1]=c('¿FSE√Ê&')..K((a.elapsed or 0)/365)..c(' . ')..((a.elapsed or 0)%365)..c(' H–¢…Z~D&')..(d.weeksExp or 0)..c(' .')
v[#v+1]=c('˙DLŸ&')..a.dollars(d.cash)..(b7>0 and(c('G+Z&')..b7)or'')..((a.Biz and#a.Biz.firms>0)and(c('GsÏ⁄&')..#a.Biz.firms)or'')..'.'local du,bB=0,0
for E,l in pairs(d.crafts or{})do if l>bB then du,bB=E,l end end
if bB>0 then v[#v+1]=c('–õCw &')..N.craftName(du)..' '..bB..'/100.'end
if X and X.trust>=30 then v[#v+1]=c('¿+OKAÁËV&')..X.name..'.'end
if a.Past then
local a4={}for D=2,#a.Past.life do local b1=a.Past.life[D];if b1[4]then a4[#a4+1]=b1[2]..': '..b1[3]end end
for D=o(1,#a4-2),#a4 do v[#v+1]=a4[D]end
end
if a.Story and a.Story.epitaphLine then local Q=a.Story.epitaphLine();if Q then v[#v+1]=Q end end
return v
end
function h.checkDeathBio()local d=a.person
if d and not d.alive and not h.bioSaved then
h.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;d.job=nil end
local fA=N.birthYear(d)..'‚Äì'..a.year
local cV=h.epitaph()local eq=table.concat(N.bioLines(d),'\n')..'\n'..table.concat(h.lifeSummary(),'\n')..'\n'..cV
if a3 then a3.saveCompletedBio(d.name,fA,cV,eq)end
a.dirty=true
a.screen='bio_end'end
end
local function e_(d,s)if h.recovery then
h.recovery.daysLeft=h.recovery.daysLeft-1
N.heal(d,3)if h.recovery.daysLeft<=0 then
d.illness=0
h.recovery=nil
end
end
local z=h.course
local dx=a.weekday()if z and dx>=2 and dx<=4 and h.prisonDays<=0 then
if(a.hour or 16)<18 and d.energy>=14 and k.S(a.hero)==z.cid then
d.energy=o(0,d.energy-10)z.classesDone=z.classesDone+1
if z.classesDone>=z.classesNeed then cY(z,s)end
else
z.missed=(z.missed or 0)+1
end
end
local bX=k.C(a.hero)for x,r in ipairs(h.loans)do
if r.principal>0 then
h.accrueLoanDays(r,1)if(a.elapsed or 0)>=r.nextDueDay then
r.nextDueDay=(a.elapsed or 0)+7
if d.cash>=r.weeklyPay then
h.payLoan(r,C(r.principal+r.accruedInt,r.weeklyPay))
else
local aX=bX==r.country
r.stage=(r.stage or 0)+1
if r.stage==1 and s then
s.stopReason=c('¿FFe P¡ EsS&$')..r.weeklyPay..'.'elseif r.stage==3 and s then
s.stopReason=c('–ëtÕN«VÛILZ.')
elseif r.stage==4 and s then
s.stopReason=c('˜UCÊOCETOAW')elseif r.stage>=5 and aX and r.kind~='family'and h.countryLaw(r.country).debtArrest and h.prisonDays==0 then
h.prisonDays=7;r.stage=2
if a.Prison then a.Prison.enter(7)end
if s then s.stopReason=c('–êz B=∆M=OCÊO^BEWq(7 .)')end
end
end
end
end
end
local u=h.legalCase
if u and not u.absent and bX~=u.country and(a.elapsed or 0)>=u.dueDay+30 then
u.absent=true;u.prisonDays=C(120,u.prisonDays+7);u.fine=K(u.fine*1.5)if s then s.stopReason=c('˜ À¡ ◊R:RN¡ I‚Äî ∆MKÏZp DF.')end
end
if u and(a.elapsed or 0)>=u.dueDay and bX==u.country and h.prisonDays<=0 then
local aW=h.countryLaw(u.country)if a.Odds.hit((h.mercy(u)))then
h.legalCase=nil;a.Odds.xp(6)a.log(c('˜'),c('˙JŒO&')..u.charge..'.')if s then s.stopReason=c('˜RrJLH˜^MÀ* €CfMPÔwq[Ão.')end
elseif not(d.probation)and(a.Prison and a.Prison.terms or 0)==0 and u.prisonDays<=30 and not(d.traits and d.traits.record)and d.cash<u.fine then
h.legalCase=nil;d.probation=(a.elapsed or 0)+180
a.log(c('˜'),c('–£Zƒ~Ft[MY&')..u.charge..'.')
if s then s.stopReason=c('¿N÷~J&FtZƒH¿WYBCfMP·GXCu⁄.')end
elseif u.hasLawyer and aj(u.cid,a.elapsed or 1,10)<=aW.courtIndep then
local bH=C(d.cash,K(u.fine*0.5))d.cash=d.cash-bH
h.legalCase=nil
if s then s.stopReason=c('˜ JO*ÔJ—Ñ+ ÃY^œP!')end
elseif d.cash>=u.fine and u.prisonDays<=14 then
d.cash=d.cash-u.fine
h.legalCase=nil
if s then s.stopReason=c('¿ ı   —Ñ $'..u.fine)end
else
h.prisonDays=u.prisonDays;h.servedDays=0
d.traits=d.traits or{};d.traits.record=true
h.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
if a.Prison then a.Prison.enter(h.prisonDays)end
if s then s.stopReason=c('¿ : ı  '..h.prisonDays..' .')end
end
end
if h.prisonDays>0 then
h.prisonDays=h.prisonDays-1
h.servedDays=(h.servedDays or 0)+1
d.stress=J((d.stress or 0)+2,0,100)if h.prisonDays==0 then
a.log(c('˜'),c('˜FtyeGd[uY.'))
if s then s.stopReason=c('˜FtyeGd[uY.')end
end
end
h.checkDeathBio()end
local function eb()local d=a.person;local e=k.S(a.hero)a.header(c('–ì '),c('–ó ')..d.health..'/100 ¬∑ '..N.illName(d.illness)..(h.recovery and(c(' j[MJqˇ¡ ')..h.recovery.daysLeft..c(' .'))or''))
local g=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,g,464,56,c('¿i⁄Iœ¡ TDE(zI')..d.meds..')',function()p.tx(function()d.meds=d.meds-1;d.illness=o(0,d.illness-1);N.heal(d,6)end)end)g=g+64
end
if e then
local H,P=h.localClinicState(e)a.bold(16,g+4,k.title(k.Cities()[e])..': '..P,448,18)g=g+34
if H=='open'then
local aT=6+(d.illness or 0)*4
a.btn(8,g,228,60,c('˝RJqj2  j$')..aT,function()local y,M=h.visitClinic(e);a.err=y and c('ˆJ Ÿ@QRrAXX* O.')or M
end)a.btn(244,g,228,60,c('–ë PX^NsIj5 '),function()local y,M=h.charityVisit(e);a.err=y and c('ˆrÏÙ PUH¿JÒM¡Kse=.')or M
end)g=g+70
end
end
a.line(14,g,466,g)a.bold(16,g+8,c('˛…C€O¯d+'),448,18)g=g+36
local az=h.findNearestClinics()local aA=0
for x,S in ipairs(az)do
if S.cid~=e and aA<4 and g+76<=684 then
aA=aA+1
local eg=S.cost and N.stepEnergy(d,S.cost)or 999
local b_=(d.illness or 0)>=2 or d.health<=35 or eg>d.energy
a.card(8,g,464,72)a.bold(16,g+8,k.title(S.city),310,19)a.text(16,g+38,(S.steps and(c('+GZ&')..S.steps)or c('€EJM+'))..(b_ and c(' ¬∑  ')or''),316,17)
a.btn(334,g+10,130,52,b_ and c('–ë')or c('–ú'),function()a.sel=S.hex
if b_ and e then a.open('transit',1)else a.screen='trip'end
end)g=g+80
end
end
if aA==0 then a.text(16,g,c('˛… @‹ €O¯ fzU.'),448,18)end
a.bottom(a.go(e and'place'or'hero'))end
local function e4(Z)return string.format('%.1f%%',Z*100)end
local function ec()local d=a.person;local e=k.S(a.hero);local j=k.city(a.hero)if e and j and j.ghost then e=nil end
a.header(c('–£¡GtAoy'))
a.tabs({c('–£¡'),c('–ë'),c('–ó')})if a.filter==1 then
local eU=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,210,c('˙JZO&')..eU[d.edu or 1]..' ('..(d.edu or 1)..c('  4) ¬∑  ')..(d.stats and d.stats[4]or 5),448,18)
local g=240
if h.course then
local m=h.course
local a5=k.Cities()[m.cid]local dq=(e==m.cid)a.bold(16,g,m.name..(a5 and(' ¬∑ '..k.title(a5))or''),448,19)a.bar(g+30,c('–ó'),m.classesDone,m.classesNeed)g=a.wrap(dq and c('¿dKEpOTGs” AVÛ”RFG Ù÷ÈÍCAzI14 YFDH¿FˇU&')..m.missed..'.'
or c('ˆdLA ÍB¡&dÀTı·H¿FˇU&')..m.missed..'.',g+72,444,24)+8
if dq then
a.btn(8,g,464,58,c('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if h.lastSelfStudyDay==a.elapsed then a.err=c('˜‡YRdÓCoOL∆.');return end
if d.energy<24 then a.err=c('˘Ó“@^d24 YFD.');return end
if not a.Week.spend(120)then return end
h.lastSelfStudyDay=a.elapsed or 0
d.energy=o(0,d.energy-16)m.classesDone=m.classesDone+1
if m.classesDone>=m.classesNeed then cY(m)end
end)elseif e and h.availableCourse(e,m.targetEdu)then
a.btn(8,g,464,58,c('¿Nz∆IıBj$12'),function()
if d.cash<12 then a.err=c('˘ $12.');return end
p.tx(function()d.cash=d.cash-12;m.cid=e end)end)elseif a5 then
a.btn(8,g,464,58,c('¿IuJU&')..k.title(a5),function()a.sel=a5.cells[1];a.screen='trip'end)
end
a.btn(8,g+66,464,54,c('–ëFﬁ¡'),function()a.confirm(c('–ëFﬁ¡?'),c('¿FeƒCo⁄^APBBÁrÀ.'),function()p.tx(function()h.course=nil end)end,c('–ë'))
end)if h.bond then a.wrap(c('˝rP* J@YPQ&@J@«ˇ¡ ')..h.bond.weeks..c(' =.GXCÛ’IËDIP.'),g+134,444,24)end
elseif(d.edu or 1)>=4 then
g=a.wrap(c('ˆCuJZOCMUHˆ” @‹dzBJGıiDZG¡ƒ A‰F.'),g,444,26)+10
if e and j.services and j.services[2]and j.services[2].open>0 then
a.btn(8,g,464,60,c('¿JÁ AOÛSVCj$35G3 G16„*'),function()if h.lastSelfStudyDay==a.elapsed then a.err=c('˘B‡Y^PKX‰.');return end
if d.cash<35 or d.energy<20 then a.err=c('˘Ó“$35 A20 YFD.');return end
if not a.Week.spend(180)then return end
h.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
N.gainCraft(d,13,5);N.gainCraft(d,14,3)end)end
else
local am=(d.edu or 1)+1
local z=e and h.availableCourse(e,am)if z then
a.bold(16,g,z.name,448,20)g=a.wrap(c('–ó: ')..z.classes..c(',   ,   . –ú ˇ  . ¿   +1.'),g+30,444,24)+8
a.btn(8,g,464,60,c('ÿ∆PÔAPﬁj$')..z.fee,function()local y,M=h.enroll(z,false);a.err=not y and M or nil
end)g=g+68
if a.Jobs and a.Jobs.current then
a.btn(8,g,464,60,c('¿DIPKJ@YPQIj8 =≈ID'),function()
local y,M=h.enroll(z,true);a.err=not y and M or nil
end)g=g+68
end
elseif e then
g=a.wrap((am==4 and c('–£OÛSV')or am==3 and c('–£ˇ')or c('–®'))..c('  .'),g,444,26)+4
end
local aX=h.findNearestSchools(z and 4 or am)if not(z and am==4)and#aX>0 then
a.bold(16,g+6,z and c('–ìCzIOÛSV:')or c('–ë‘C]ŒGCP:'),448,18)
g=g+34
for D=1,C(4,#aX)do
if g+72<=772 then
local Q=aX[D]a.card(8,g,464,70)a.bold(16,g+8,k.title(Q.city)..' ¬∑ ~'..Q.distKm..c(' '),320,19)a.text(16,g+38,c(' $')..Q.crs.fee..c(' j+PB$')..Q.wkRent..c('/ ¬∑ ')..Q.econTag,320,17)
a.btn(340,g+9,124,52,c('–ú'),function()a.sel=Q.hex;a.screen='trip'end)g=g+78
end
end
elseif not z and#aX==0 then
a.wrap(c('˘CM‘›A—ç+qfPHÿOCM&Wd@‹hıÔAo‹hı·.'),g+8,444,24)
end
end
elseif a.filter==2 then
local g=208
local cJ=false
for x,r in ipairs(h.loans)do
if r.principal>0 and g<480 then
cJ=true
local cw=r.principal+r.accruedInt
a.card(8,g,464,112)a.bold(16,g+6,(r.kind=='family'and c('˜wƒ~W')or r.kind=='student'and c('–£ ¡')or c('˝'))..' ¬∑ '..string.format('$%.2f',cw),444,20)
local fk=({[0]=c('PA√F'),c('ÀFT'),c(']C∆ET'),c('NOC LZ'),c('ÊOCŒ')})[C(4,r.stage or 0)]a.text(16,g+34,e4(r.rate)..c('ÈY j$')..r.weeklyPay..c('/ ¬∑ ')..fk,444,17)
a.btn(14,g+60,224,46,c('ˆ $25'),function()if not h.payLoan(r,25)then a.err=c('˘CPÕ=.')end
end)a.btn(242,g+60,224,46,c('ÿ‹I '),function()if not h.payLoan(r,cw)then a.err=c('˘ ')..a.dollars(math.ceil(cw))end
end)g=g+120
end
end
if not cJ then a.text(16,g+4,c('˝sSZ RrV.'),448,18);g=g+32 end
if e then
local as=h.creditLimit()g=a.wrap(as>0 and c('–ët@Z «E')..a.dollars(as)..c(' M 10,4%ÈY.')
or c('–ë◊ J@G≈B*A+BtŒ¡K€Eƒ~o¡.'),g+4,444,24)+8
local w=8
for x,ab in ipairs({100,400,1000})do
if ab<=as then
a.btn(w,g,149,60,'$'..ab,function()local dy=math.ceil(ab*0.025)
a.confirm(c('ˆ⁄IsK$')..ab..'?',c('¿¡ $')..dy..c('È=≈ıG10,4% YZH¿ŸC¡ ÀFttNhÕVÛILZ.'),function()
local y,M=h.takeLoan(ab,0.104,dy,'general',false);a.err=not y and M or nil
end,c('ˆ'))end)w=w+157
end
end
if w>8 then g=g+70 end
a.btn(8,g,464,60,c('–£ƒ~o¡ $120 j7,5% j$8È=≈ı'),function()
local ay=false
for x,m in ipairs(ak.contacts)do if(m.trust or 0)>=60 then ay=true end end
local y,M=h.takeLoan(120,0.075,8,'student',ay);a.err=not y and M or nil
end)else
a.text(16,g+8,c('–ëtzI€E√Í.'),448,18)end
else
local aW=h.countryLaw(k.C(a.hero))local g=210
a.bold(16,g,k.title(k.Countries()[k.C(a.hero)]or{})or'',448,20)g=a.wrap((aW.betRule==0 and c('˜ÎAJÊeH')or aW.betRule==1 and c('˜ÎA€EE‘¯eH')or c('˜ÎAoÊˇeH'))
..(aW.debtArrest and c('–óBWAKMﬁ[=≈ıH')or c('–óBWAfıH'))..(aW.courtIndep>=7 and c('˜ =o∆GœTKËDEMV.')or c('˜ o∆G[œPBXdL.')),g+30,444,24)+10
if h.legalCase then
local u=h.legalCase
a.card(8,g,464,92)a.bold(16,g+8,c('˛: ')..u.charge,444,19)local cS=u.dueDay-(a.elapsed or 0)a.text(16,g+36,c('—Ñ $')..u.fine..c('   ')..u.prisonDays..c(' . ı'),444,17)
a.text(16,g+60,cS>0 and(c('  ')..cS..c(' .'))or c('  ¡'),444,17)g=g+100
if not u.hasLawyer then
a.btn(8,g,464,60,c('˘⁄IœPBj$35'),function()if d.cash<35 then a.err=c('˘ $35.');return end
p.tx(function()d.cash=d.cash-35;u.hasLawyer=true end)end)else a.text(16,g+6,c('–êœTK@ZSÔtosOı.'),448,18)end
g=g+66
local eN,eT=h.mercy(u);a.text(16,g,c('˙ı: ')..eN..c('  100 ¬∑ ')..a.Odds.why(eT,2),448,15);g=g+24
end
if e then
a.btn(8,g,464,60,c('–¢¡ƒC≈'),a.go('street'))end
end
a.bottom(a.go(e and'place'or'deals'))end
local function d6()local d=a.person
if not d then a.screen='start';return end
a.header(c('–ñ '))
a.bold(16,92,d.name,448,30)a.text(16,134,N.birthYear(d)..'‚Äì'..a.year,448,22)local g=a.wrap((h.epitaph()..'.'):gsub('%.%.$','.')..(d.deathNote and' '..d.deathNote or''),172,444,26)+8
a.line(14,g,466,g);g=g+10
for x,Q in ipairs(h.lifeSummary())do g=a.wrap(Q,g,444,26)+8 end
local c9=N.bioLines(d)local c3=a.Family and#a.Family.heirs()or 0
for D=1,#c9 do if g<(c3>0 and 420 or 500)then g=a.wrap(c9[D],g,444,22,2)+6 end end
if c3>0 then a.btn(8,496,464,64,c('¿FWﬁBœ‡EÊ¡T'),a.go('heir'))end
a.btn(8,568,464,64,c('˘«Uı '),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,c('–ó —Ñ'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,c('˘BÃƒ~—çJ'),function()a.inGame=false;a.screen='start'end)
end
function h.pack()local m=h.course
local d_=m and table.concat({m.targetEdu,m.cid,a9(m.name),m.classesNeed,m.classesDone,m.missed,m.sponsored and 1 or 0},':')or''local cd={}for x,U in ipairs(h.loans)do
cd[#cd+1]=table.concat({U.id,U.country,string.format('%.2f',U.principal),string.format('%.4f',U.rate),string.format('%.2f',U.accruedInt),U.weeklyPay,U.nextDueDay,U.stage,U.kind},':')
end
return h.prisonDays..'|'..d_..'|'..table.concat(cd,',')end
function h.unpack(aa)h.course,h.loans,h.legalCase,h.recovery,h.prisonDays,h.bioSaved=nil,{},nil,nil,0,false
h.bond,h.charityDay,h.lastSelfStudyDay,h.visitDay,h.servedDays=nil,-99,-1,nil,0
if not aa or aa==''then return end
local e5,bW,eK=aa:match('^(%d+)|([^|]*)|(.*)$')h.prisonDays=tonumber(e5)or 0
if bW and bW~=''then
local dt,e,ai,dV,dQ,eS,fj=bW:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if dt then
h.course={targetEdu=tonumber(dt),cid=tonumber(e),name=br(ai),classesNeed=tonumber(dV),classesDone=tonumber(dQ),missed=tonumber(eS),sponsored=fj=='1'}
end
end
for aN in(eK or''):gmatch('[^,]+')do
local Y,dX,bm,fe,dE,fy,eV,H,eC=aN:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if Y then
h.loans[#h.loans+1]={id=tonumber(Y),country=tonumber(dX),principal=tonumber(bm),rate=tonumber(fe),
accruedInt=tonumber(dE),weeklyPay=tonumber(fy),nextDueDay=tonumber(eV),stage=tonumber(H),kind=eC}end
end
end
a.EduLaw=h
p.reg('edu_law',{countryLaw=h.countryLaw,arrestChance=h.arrestChance,accrueLoanDays=h.accrueLoanDays,payLoan=h.payLoan,
checkDeathBio=h.checkDeathBio,day_step=e_,week_end=function()local B=h.bond
if B and a.Jobs and a.Jobs.current then
B.weeks=B.weeks-1
if B.weeks<=0 then h.bond=nil end
end
end,extra=function()local m=h.course
return{lc=h.legalCase,rec=h.recovery,bond=h.bond,ch=h.charityDay,st=h.lastSelfStudyDay,
v=h.visitDay,sd=h.servedDays,bio=h.bioSaved,fee=m and m.fee}end,setExtra=function(w)h.legalCase,h.recovery,h.bond=w.lc,w.rec,w.bond
h.charityDay,h.lastSelfStudyDay,h.visitDay,h.servedDays=w.ch or-99,w.st or-1,w.v,w.sd or 0
h.bioSaved=w.bio or false
if h.course then h.course.fee=w.fee or 40 end
end,pack=h.pack,unpack=h.unpack,deal_cards=function(ae)for x,U in ipairs(h.loans)do
if U.principal>0 then
ae[#ae+1]={string.format('%s: $%.2f (+$%.2f)',c('˝'),U.principal,U.accruedInt),function()a.open('edu_law',2)end}
break
end
end
if h.course then
ae[#ae+1]={c('–£¡: ')..h.course.classesDone..'/'..h.course.classesNeed,function()a.open('edu_law',1)end}end
if h.legalCase then
ae[#ae+1]={c('˜  ')..o(0,h.legalCase.dueDay-(a.elapsed or 0))..c(' .: ')..h.legalCase.charge,function()a.open('edu_law',3)end}
end
end,screens={clinic=eb,edu_law=ec,bio_end=d6,},})
end
do
local a=p.V
local K,C,o,A,J=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,a9,br=a.L,a.esc,a.unesc
local k,W=a.World,a.Civic
local R={{1,'–†—ã–Ω–æ—á–Ω—ã–π –ª–∞—Ä—ë–∫','Market stall',120,1,50,3,6,25,12,5,0,false},
{2,'–ú–∞–≥–∞–∑–∏–Ω','Retail shop',380,2,45,4,8,45,18,8,1,false},{3,'–ú–∞—Å—Ç–µ—Ä—Å–∫–∞—è','Craft workshop',420,3,30,5,9,35,14,9,2,false},{4,'–§–∞–±—Ä–∏–∫–∞','Factory',1600,4,48,6,10,80,28,18,3,false},{5,'–ü—Ä–æ–º—ã—à–ª–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥','Industrial plant',4200,6,70,7,11,160,55,35,5,false},
{6,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ç–æ—Ç–∞–ª–∏–∑–∞—Ç–æ—Ä','Underground bookie',160,2,35,2,7,18,0,6,1,true},{7,'–†–æ—Å—Ç–æ–≤—â–∏—á–µ—Å–∫–∞—è –∫–∞—Å—Å–∞','Shadow loan office',260,2,45,2,8,22,0,8,1,true},{8,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ü–µ—Ö','Bootleg workshop',480,3,50,3,8,35,10,12,2,true},{9,'–£–Ω–∏–≤–µ—Ä–º–∞–≥','Department store',3200,2,45,4,8,130,40,28,6,false},
}local bO={{1,'–ú–µ—Ç–∞–ª–ª–æ–æ–±—Ä–∞–±–æ—Ç–∫–∞','Metalworks','–ß—É–≥—É–Ω, –ø—Ä–æ–∫–∞—Ç –∏ –º–µ–¥—å','Cast iron, steel & copper',{'–ö–∞—Å—Ç—Ä—é–ª–∏ –∏ –ø–æ—Å—É–¥–∞','–û—Ç–æ–ø–∏—Ç–µ–ª—å–Ω—ã–µ –±–∞—Ç–∞—Ä–µ–∏','–ò–Ω—Å—Ç—Ä—É–º–µ–Ω—Ç –∏ —Å—Ç–∞–Ω–∫–∏'},{'Cookware & pots','Heating radiators','Tools & machinery'},3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
{2,'–¢–µ–∫—Å—Ç–∏–ª—å –∏ –∫–æ–∂–∞','Textiles & Leather','–•–ª–æ–ø–æ–∫, —à–µ—Ä—Å—Ç—å –∏ –∫–æ–∂–∞','Cotton, wool & hides',{'–ü–æ—Å—Ç–µ–ª—å–Ω–æ–µ –±–µ–ª—å—ë','–í–µ—Ä—Ö–Ω—è—è –æ–¥–µ–∂–¥–∞','–ö–æ–∂–∞–Ω–∞—è –æ–±—É–≤—å –∏ —Å—É–º–∫–∏'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
{3,'–î–µ—Ä–µ–≤–æ –∏ –º–µ–±–µ–ª—å','Wood & Paper','–ö—Ä—É–≥–ª—ã–π –ª–µ—Å –∏ –¥–æ—Å–∫–∏','Timber & planks',{'–¢–∞—Ä–∞ –∏ –¥–æ—Å–∫–∏','–î–æ–º–∞—à–Ω—è—è –º–µ–±–µ–ª—å','–ë—É–º–∞–≥–∞ –∏ –æ—Ç–¥–µ–ª–∫–∞'},{'Crates & lumber','Home furniture','Paper & joinery'},4,{[13]=true,[23]=true,[24]=true}},{4,'–ü–∏—â–µ–≤–æ–π –∫–æ–º–±–∏–Ω–∞—Ç','Food Processing',
'–ó–µ—Ä–Ω–æ, —Ä—ã–±–∞ –∏ –º—è—Å–æ','Grain, fish & meat',{'–ú—É–∫–∞, —Ö–ª–µ–± –∏ –∫—Ä—É–ø—ã','–ö–æ–Ω—Å–µ—Ä–≤—ã –∏ –∫–æ–ª–±–∞—Å—ã','–ö–æ–Ω–¥–∏—Ç–µ—Ä—Å–∫–∞—è –∏ –Ω–∞–ø–∏—Ç–∫–∏'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},8,{[17]=true,[22]=true,[25]=true}},{5,'–≠–ª–µ–∫—Ç—Ä–æ—Ç–µ—Ö–Ω–∏–∫–∞ –∏ –∞–≤—Ç–æ','Electrics & Auto',
'–°–≤–∏–Ω–µ—Ü, –∫–∞–±–µ–ª—å –∏ —Ä–µ–∑–∏–Ω–∞','Lead, cable & rubber',{'–ê–∫–∫—É–º—É–ª—è—Ç–æ—Ä—ã –∏ –±–∞—Ç–∞—Ä–µ–∏','–ü—Ä–∏–±–æ—Ä—ã –∏ –Ω–∞—Å–æ—Å—ã','–ê–≤—Ç–æ–∑–∞–ø—á–∞—Å—Ç–∏ –∏ –º–æ—Ç–æ—Ä—ã'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}local dz={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}local ao={{1,'–ú–ª–∞–¥—à–∏–π —É–ø—Ä–∞–≤–ª—è—é—â–∏–π','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'–ù–∞—á–∞–ª—å–Ω–∏–∫ –ø—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–∞','Operations manager',64,44,0.96,1.08,3,0.50},{3,'–ö–æ–º–º–µ—Ä—á–µ—Å–∫–∏–π –¥–∏—Ä–µ–∫—Ç–æ—Ä','Executive director',92,76,0.85,1.22,5,0.25},}local dB={'–î–µ–º–ø–∏–Ω–≥ (—Å–±—ã—Ç+)','–†—ã–Ω–æ—á–Ω–∞—è —Ü–µ–Ω–∞','–ü—Ä–µ–º–∏—É–º (–º–∞—Ä–∂–∞+)'}
local dA={}local f={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=R,}function f.retail(b)return b.fmt<=2 or b.fmt==9 end
local function aD(b)return a.Plant and a.Plant.has(b)end
function f.branchDef(I)return bO[I or 1]or bO[1]end
function f.branchName(I)local B=f.branchDef(I);return c(B[2],B[3])end
function f.rawName(I)local B=f.branchDef(I);return c(B[4],B[5])end
function f.activeProductsLine(b)
if b.illegal then return c('–¢=œ~u]')end
if aD(b)then return a.Plant.line(b)end
local B=f.branchDef(b.prof or 1)local az=a.ru and B[6]or B[7]local fu=J(b.level or 1,1,3)local v={}for D=1,fu do v[#v+1]=az[D]end
return table.concat(v,' + ')
end
function f.nextWorkshopProduct(b)local B=f.branchDef(b.prof or 1)local az=a.ru and B[6]or B[7]local bk=(b.level or 1)+1
return az[bk]or c('–úYNOo¯^‘O')end
function f.optimalStaff(b)if aD(b)then return a.Plant.stats(b).slots end
local q=R[b.fmt]or R[1]return o(1,q[5]*(b.level or 1))end
function f.workerWeeklyWage(b)local j=k.Cities()[b.cid]return J(A((W.meanWeeklyWage(j)or 34)*0.58),14,38)end
function f.cityProducesBranch(e,I)local m=k.Cities()[e]
if not m or m.ghost then return false,nil end
local B=f.branchDef(I)if m.now>0 and m.items then
for E=1,C(3,#m.items)do
local ay=m.items[E]if B[9][ay]then return true,k.goods(ay)end
end
end
local S=m.cells[1]if I==1 and k.oreAt(S)then return true,c('–úzX^…Œ/VL')end
if I==2 and(k.B(S)==3 or k.farmAt(S))then return true,c('–úzƒCÁdAM')end
if I==3 and k.B(S)==1 then return true,c('–úzX^ *T')end
if I==4 and(k.farmAt(S)or k.B(S)==2)then return true,c('–úzƒC—ÑN')end
return false,nil
end
function f.scanSupplyChain(e,I)local eI,eH=f.cityProducesBranch(e,I)local cK,cL,bS=nil,nil,999
local cM=k.Cities()[e]if cM then
local cB,cD=k.xy(cM.cells[1])for cf,bF in ipairs(k.Cities())do
if cf~=e and not bF.ghost then
local y,er=f.cityProducesBranch(cf,I)if y then
local cC,cE=k.xy(bF.cells[1])local q=math.abs(cB-cC)+math.abs(cD-cE)if q<bS then bS,cK,cL=q,cf,er end
end
end
end
end
return{localOk=eI,localGood=eH,neighborCid=cK,neighborGood=cL,neighborDist=bS}
end
function f.effectiveSupplyCosts(b)local t,B,m=f.supplyBase(b)if aD(b)then t=o(1,A(t*a.Plant.stats(b).raw))end
return t,B,m
end
function f.supplyBase(b)local q=R[b.fmt]or R[1]if b.illegal then return b.unitCost,b.delivery,c('–¢=÷CTL')end
if(b.supplyMode or 0)==0 then return b.unitCost,b.delivery,c('–ë ')end
local bE=(b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][6]or 1.0
local ad=f.scanSupplyChain(b.cid,b.prof or 1)if b.supplyMode==1 then
if ad.localOk then
return o(1,A(q[7]*0.75*bE)),0,c('–úzUC¡ (-25%)')else
return o(1,A(q[7]*1.25*bE)),b.delivery,c('¿ˇ (+25%)')end
else
if ad.neighborCid then
local bF=k.Cities()[ad.neighborCid]local ew=a.Transit and#a.Transit.vehicles>0
local d3=ew and o(2,A(ad.neighborDist*0.6))or o(5,A(ad.neighborDist*1.3))return o(1,A(q[7]*0.72*bE)),d3,c('–ó  . ')..k.title(bF)else
return o(1,A(q[7]*1.18*bE)),b.delivery,c('˛ ')
end
end
end
function f.hasFirmIn(e)for x,b in ipairs(f.firms)do if b.cid==e and b.cond>0 then return true end end
return false
end
function f.raidRiskPct(b)if not b or not b.illegal or b.conserved or b.cond<=0 then return 0 end
return(a.Ward.raid(b))end
function f.listManagerCandidates(e)
local v={}for bL=1,3 do
local bi=ao[bL]local ai=W.mayor({originId=e*19+bL*11})v[bL]={tier=bL,name=ai,role=c(bi[2],bi[3]),exp=bi[4],salary=bi[5],maxShops=bi[8],}end
return v
end
function f.hireManager(b,aF)if not b then return false end
return p.tx(function()if not aF then
b.hasManager=false;b.mgrTier=0;b.mgrName='';b.mgrPay=0
else
b.hasManager=true;b.mgrTier=aF.tier;b.mgrName=aF.name;b.mgrPay=aF.salary
a.log(c('˝'),c('ˆ ˚'..b.name..'¸  ıˇ '..aF.name..' ( '..aF.exp..', $'..aF.salary..'/).'))
end
return true
end)end
function f.openNew(e,ah,ez,d1,em,bT)local d=a.person;local j=k.Cities()[e];local q=R[ah]if not d or not j or j.ghost or not q then return false,c('˘s›U')end
local c6=ez or 0
local cx=q[4]+c6
if d.cash<cx then return false,c('˘ ')..a.dollars(cx)end
local dN=k.Countries()[j.country].rate or 5
local ca=q[13]and not em
local I=bT or f.chosenBranch or 1
return p.tx(function()
d.cash=d.cash-cx
local Y=f.nextId;f.nextId=f.nextId+1
local ad=f.scanSupplyChain(e,I)local dL=bT==nil and 0 or((not ad.localOk and ad.neighborCid)and 2 or 1)local ai=d1 or((ca or ah==9 or ah<=2)and c(q[2],q[3])or(c(q[2],q[3])..' ¬∑ '..f.branchName(I)))
local b={id=Y,cid=e,fmt=ah,prof=I,name=ai,cash=c6,stock=0,unitCost=q[7],sellPrice=q[8],priceMode=2,supplyMode=dL,rent=q[9],delivery=q[10],upkeep=q[11],taxPct=ca and 0 or J(A(dN*0.25),3,12),workers=bT==nil and q[12]or o(1,q[12]),
hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=120,conserved=false,cond=9,level=1,illegal=ca,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.log then a.log(c('˛'),c('˙: '..ai..'  . '..k.title(j)..'.'))end
return true,b
end)end
function f.acquireExisting(e,E,a0,dG)local d=a.person;local j=k.Cities()[e]if not d or not j or j.ghost or not j.business or not j.business[E]then return false,c('˙—äK=›e')end
for x,b2 in ipairs(f.firms)do
if b2.cid==e and b2.acqK==E and b2.acqU==a0 then return false,c('–£CÏXKh')end
end
local x,x,x,cO,dU=W.company(j,E,a0)local ah=E==13 and 5 or 2
local q=R[ah]local bQ=dG or A(q[4]*(dU and 0.55 or 1.15)*o(2,cO)/8)if d.cash<bQ then return false,c('ÿÀeX^¯X&')..a.dollars(bQ)end
local cQ=(E==13 and j.items and dz[j.items[1]])or f.chosenBranch or 1
return p.tx(function()d.cash=d.cash-bQ
local Y=f.nextId;f.nextId=f.nextId+1
local ai=E==13 and(c('–ó ˚')..k.product(j,1)..'¬ª')or select(2,W.shopProfile(j,a0))
local b={id=Y,cid=e,fmt=ah,prof=cQ,name=ai,cash=80,stock=20,unitCost=q[7],sellPrice=q[8],priceMode=2,supplyMode=1,rent=0,delivery=q[10],upkeep=q[11],taxPct=5,workers=q[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=160,
conserved=false,cond=o(3,cO),level=1,illegal=false,acqK=E,acqU=a0,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.Town then a.Town.touch();a.Town.settle(e)end
if a.log then a.log(c('¿ÁÒ≈'),c('˝ ˚'..ai..'¸ (: '..f.branchName(cQ)..').'))end
return true,b
end)end
function f.upgradeCost(b)local q=R[b.fmt]or R[1]return A(q[4]*0.60*(b.level or 1))end
function f.upgradeFirm(b)local d=a.person
if not b or b.cond<=0 then return false,c('¿sÏ⁄Co‹Â')end
if(b.level or 1)>=5 then return false,c('ˆC¯BA‘OAÓC@‹d(–£.5)!')end
local F=f.upgradeCost(b)if d.cash<F then return false,c('˘Ó“√yQC')..a.dollars(F)end
local eX=f.nextWorkshopProduct(b)return p.tx(function()d.cash=d.cash-F
if aD(b)then a.Plant.grow(b)else b.level=(b.level or 1)+1 end
b.cond=C(10,(b.cond or 8)+2)b.lastEvent=(b.level<=3 and not b.illegal)and c('˙ –¶ ‚Ññ'..b.level..': '..eX..'!')or c('–† ˇ (–£.'..b.level..')!')
if a.log then a.log(c('–†'),b.name..' ‚Äî '..b.lastEvent)end
return true
end)end
function f.liquidationValue(b)if not b then return 0 end
local q=R[b.fmt]or R[1]local ei=A(q[4]*(1+((b.level or 1)-1)*0.4)*(o(0,b.cond)/10.0)*0.55)
local fm=A((b.stock or 0)*(b.unitCost or 2)*0.8)return o(0,(b.cash or 0)+fm+ei)end
function f.closeAndSellFirm(aV)local b=f.firms[aV];local d=a.person
if not b or not d then return false end
local cm=f.liquidationValue(b)return p.tx(function()
d.cash=d.cash+cm
if a.Under and a.Under.bookie and a.Under.bookie.cid==b.cid and b.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(c('¿FŒB≈'),c('–ó   ˚'..b.name..'¸ ( +$'..cm..').'))end
table.remove(f.firms,aV)f.selIdx=J(f.selIdx,1,o(1,#f.firms))return true,cm
end)end
function f.transferCash(b,aH)local d=a.person
if not b or not d or aH==0 then return false end
if aH>0 and d.cash<aH then return false,c('˘CPÕ=ÈyQ')end
if aH<0 and b.cash<(-aH)then return false,c('ˆ TC≈BeC—çÂ~')end
return p.tx(function()d.cash=d.cash-aH
b.cash=b.cash+aH
return true
end)end
function f.buyBatch(b,cr)
if not b or b.cond<=0 or cr<=0 then return false end
local bq=(b.supplyMode or 0)==0 and b.unitCost or select(1,f.effectiveSupplyCosts(b))local F=cr*bq
if b.cash<F then return false,c('˘Ó“√TC')..a.dollars(F)end
return p.tx(function()
b.cash=b.cash-F
b.unitCost=bq
b.stock=(b.stock or 0)+cr
return true
end)end
function f.payFrom(b,ab)local d=a.person
local t=J(b.cash,0,ab);b.cash=b.cash-t;ab=ab-t
local B=J(d.cash,0,ab);d.cash=d.cash-B;ab=ab-B
b.cash=b.cash-ab
end
local bU
local function eM(b,s)if a.jailed and a.jailed()then return false end
if f.pendingEvent or b.illegal or f.retail(b)or b.conserved then return false end
local eO=(b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][9]or 1.0
local a7=A(14*eO*(aD(b)and a.Plant.stats(b).calm or 1))
if a.rollHero(100)>a7 then return false end
local T=a.rollHero(3)f.pendingEvent=bU(b,T)f.pendingEvent.kind=T
if s then s.stopReason=f.pendingEvent.title end
return true
end
bU=function(b,T)local d=a.person
if T==1 then
return{firmId=b.id,title=c('–ß¿È¯qj–¢JBqDT!'),desc=c('˘  ˚'..b.name..'¸ ı     ! –¶ ,    :'),
opts={{c('˙PﬁJËGMuCwCAyA(-$85)'),function()p.tx(function()f.payFrom(b,85)b.lastEvent=c('˙ÃeEOCJ‡EAoˇSBDZ')
a.log(c('–ß¿ [oY'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c('˜∆«[q”EJ‡E(-$15GitŒ!)'),function()p.tx(function()f.payFrom(b,15);b.cond=o(1,b.cond-1)
b.lastEvent=c('–¶Rˇ¡Ì@T+ MIJ=U!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(b.cid,c('˘…OCJd…Œ'),180,14,4)end
a.log(c('˜'),b.name..c('&LuB√¯ı MCJdÂT!'))
f.pendingEvent=nil
end)end},}}elseif T==2 then
return{firmId=b.id,title=c('–ß¿ jˆJOC√¯!'),desc=c('˘   ˚'..b.name..'¸  ! ˙   :'),
opts={{c('ˆ«iqAoOIˇSt(-$70GDAÃ)'),function()p.tx(function()f.payFrom(b,70)b.lastEvent=c('¿ DEMeG¯„¡Ì(-$70)')
a.log(c('¿'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c('–¢ﬁ” ($0 jiK¡ AMDJŒıKD‰)'),function()p.tx(function()b.stock=0;b.cond=o(1,b.cond-3)
b.lastEvent=c('˜pQ„Ã„GDAupQA(-3„›.)!')a.log(c('¿'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}else
return{firmId=b.id,title=c('˝—Ñ‘Kj–£FBDAJ'),
desc=c('˜ ˚'..b.name..'¸ ı   $40  ¡ ,   :'),opts={{c('ˆ ı  (-$40,  +20%)'),function()
p.tx(function()f.payFrom(b,40);b.boost=1
b.lastEvent=c('¿wRÃ[‚Äî iBÚ÷MOBÃ!')f.pendingEvent=nil
end)end},{c('–ñ¡DE@T«(ÀD~¯B[=≈ı!)'),function()
p.tx(function()b.idle=1
b.lastEvent=c('–¶ ÀDK=≈ı -BoDZ‰!')a.log(c('˜'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}end
end
function f.bankrupt(b,s)b.cond=0;b.stock=0;b.conserved=true
b.lastEvent=c('˛ ˚'..b.name..'¸ .')a.log(c('–ë'),b.lastEvent)if s then s.stopReason=b.lastEvent end
end
function f.setConserved(b,eZ)local d=a.person
if eZ then return p.tx(function()b.conserved=true;b.rest=0;b.lastEvent=c('˛QEo]U&JYZ V.');return true end)end
if b.cond<2 then return false,c('˜XLBw&upZOCJS.')end
if d.cash<30 then return false,c('˘Ó“$30 [@‹.')end
return p.tx(function()d.cash=d.cash-30;b.conserved=false;b.lastEvent=c('˛QEUB@‹Â.');return true end)
end
function f.repairCost(b)return o(8,A((R[b.fmt]or R[1])[4]*0.05))end
function f.repair(b)local d,m=a.person,f.repairCost(b)if b.cond>=10 then return false,c('˙pZOC√M.')end
if d.cash+o(0,b.cash)<m then return false,c('˘ ')..a.dollars(m)end
return p.tx(function()f.payFrom(b,m);b.cond=C(10,b.cond+2);return true end)end
function f.stepFirmWeek(b,_,s)if not b or b.cond<=0 then return 0 end
local j=k.Cities()[b.cid]if not j or j.ghost or b.conserved then
b.rest=(b.rest or 0)+1
if b.rest%4==0 or not j or j.ghost then b.cond=o(0,b.cond-1)end
b.lastSales=0;b.lastProfit=0
return 0
end
local ey=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local ex=k.C(a.hero)~=j.country
if(ey or ex)and not b.hasManager then
local aR=b.rent+b.upkeep+(b.workers or 0)*f.workerWeeklyWage(b)b.cash=b.cash-aR
b.lastSales=0;b.lastProfit=-aR
b.lastEvent=c('˘+RzA≈&JYd-$')..aR
if s then s.bizProfit=(s.bizProfit or 0)-aR end
if b.cash<-55 then f.bankrupt(b,s)end
return b.lastProfit
end
local q=R[b.fmt]or R[1]
local at=f.optimalStaff(b)local dv=q[6]local H=_==nil and aD(b)and a.Plant.stats(b)or nil
local ce=H and H.cap or at*dv
local df=(not b.hasManager and k.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local bx=C(at,(b.workers or 0)-(_==nil and a.Works and a.Works.away(b)or 0)+df)if _~=nil and bx==0 then bx=at end
local bh=H and K(ce*bx/at)or bx*dv
local bD=1.0
if H then
local eR=(b.hasManager and({2,3,12})[b.mgrTier]or 1)+H.order
if H.teams>eR then bD=0.62 end
elseif _==nil and(b.level or 1)>=2 and not b.illegal then
local eL=(b.hasManager and b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][8]or 1
if(b.level or 1)>eL then
bD=0.62
end
end
local aq,aS=b.unitCost,b.delivery
if _==nil then
aq,aS=f.effectiveSupplyCosts(b)if H then aS=K(aS*H.del)end
if a.Town and a.Town.store(b)then aS=K(aS/2)end
if b.illegal then
local fb=f.raidRiskPct(b)if a.rollHero(100)<=fb then
local dr=o(0,b.cash)b.cash=0;b.stock=0;b.cond=o(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-dr
b.lastEvent=c('˙–ë–õ–êˆ–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..dr..'!')
a.log(c('˙'),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c('˘Q‡Lƒ~ÀQ'),90+(b.level or 1)*30,21,3)end
if s then s.stopReason=b.lastEvent end
return b.lastProfit
end
end
if b.hasManager and b.stock<bh and b.cash>=aq*5 then
local cg=C(bh-b.stock,K((b.cash*0.72)/aq))if cg>0 then
b.cash=b.cash-cg*aq
b.unitCost=aq
b.stock=b.stock+cg
end
end
if df==1 and a.person and b.stock<bh*0.5 then
local cq=C(bh,K(o(0,b.cash+25)*0.8/o(1,aq)))
if cq>0 then b.cash=b.cash-cq*aq;b.unitCost=aq;b.stock=b.stock+cq end
end
eM(b,s)end
local eh=K(ce*(b.cond/10.0))local e9=(b.fmt>=4 and not b.illegal and not(H and H.power)and((j.power or 70)<40 or a.Works and a.Works.lacks(b.cid,15)))and 0.5 or 1.0
local bC=K(C(b.stock,C(eh,bh))*e9*bD)local ax=1.0
if _==nil then
if(b.idle or 0)>0 then b.idle=b.idle-1;bC=0 end
if(b.boost or 0)>0 then b.boost=b.boost-1;ax=1.2 end
if a.Events and a.Events.bizMult then ax=ax*a.Events.bizMult(b)end
if H then bC=K(C(bC*H.work,b.stock))end
if b.illegal or f.retail(b)then ax=ax*a.Ward.trade(b)end
if b.deal then ax=ax*b.deal.m;b.deal.w=b.deal.w-1;if b.deal.w<=0 then b.deal=nil end end
b.wear=(b.wear or 0)+(H and H.wear or 1)if b.wear>=13 then b.wear=0;b.cond=o(1,b.cond-1)end
end
local eG=_~=nil and 0 or H and H.val or(((b.level or 1)-1)*2)local bJ=b.priceMode or 2
local fg=_~=nil and b.sellPrice or((bJ==1 and o(aq+1,q[8]-1)or bJ==3 and(q[8]+3)or q[8])+eG)local e8=bJ==1 and 1.28 or bJ==3 and 0.74 or 1.0
local eP=(b.hasManager and b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][7]or 1.0
local db=1.0
if _==nil then
local eJ=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local fr=eJ>14 and 0.82 or 1.0
local dc=a.rollHero(100)db=(dc<=20 and 0.50 or dc>=82 and 1.25 or 1.0)*fr
end
local dJ=_ or K((H and H.dem or ce)*db*e8*eP*ax)local aZ=C(bC,o(0,dJ))local cN=aZ*b.unitCost
b.stock=b.stock-aZ
local bn=aZ*fg
local bN=f.workerWeeklyWage(b)local cc=(b.workers or 0)*bN+(b.hasManager and(b.mgrPay or 30)or 0)local fq=b.illegal and 0 or A(bn*(b.taxPct or 5)/100.0)local d4=aZ>0 and(_~=nil and b.delivery or aS)or 0
local ba=cc+b.rent+d4+b.upkeep+fq+(H and H.keep or 0)b.lastTax=nil
if _==nil and not b.illegal then
local ay=bn-cN-ba
local aA=A(o(0,ay-250)*0.25+o(0,ay-1000)*0.2)if aA>0 then ba=ba+aA;b.lastTax=aA end
end
b.cash=b.cash+bn-ba
b.lastSales=bn
b.lastProfit=bn-cN-ba
if _==nil then
if aZ==0 and(b.workers or 0)>0 then
b.lastEvent=c('¿:    ,  –ó¿  (-$'..cc..') !')
elseif(b.workers or 0)>at then
b.lastEvent=c('–õ : '..((b.workers or 0)-at)..' . ( –§˙–¢)!')elseif(b.level or 1)>=2 and bD<1.0 then
b.lastEvent=c('–¶ '..b.level..',   ıˇ ( ˝¿˛)!')
else
b.lastEvent=c('¿ '..aZ..' . ¬∑ –§˙–¢ -$'..cc)end
end
local b0=0
if _==nil and b.autoDiv and b.cash>(b.reserve or 120)and a.person then
b0=b.cash-(b.reserve or 120)b.cash=b.reserve or 120
a.person.cash=a.person.cash+b0
end
if s then
s.bizProfit=(s.bizProfit or 0)+b.lastProfit
s.bizDivs=(s.bizDivs or 0)+b0
end
if _==nil and b.cash<-55 then
f.bankrupt(b,s)end
return b.lastProfit
end
function f.equity(b)return(b.cash or 0)+(b.stock or 0)*(b.unitCost or 0)
end
function f.getOwnedOverride(e,E,a0)for x,b in ipairs(f.firms)do
if b.cid==e and b.acqK==E and b.acqU==a0 and b.cond>0 then
return{annualSales=(b.lastSales or 0)*52,condition=b.cond}end
end
return nil
end
function f.getNewFirmsCityDelta(e,dY)
local b3,b4=0,0
for x,b in ipairs(f.firms)do
if b.cid==e and b.acqK==0 and not b.illegal and not b.conserved and b.cond>0 then
local cI=(b.lastSales or 0)*52
b3=b3+cI
b4=b4+K(cI*(dY or 5)/100)end
end
return b3,b4
end
local function aO(aU)return function()local y,M=aU();a.err=not y and M or nil end end
local function ea()local e=k.S(a.hero);local j=k.city(a.hero);local d=a.person
if e and j and j.ghost then e=nil end
a.header(c('˜¡ '),c('˝¡ ')..a.dollars(d.cash))
a.tabs({c('–ú¡'),c('˙'),c('¿')})if a.filter==1 then
if#f.firms==0 then
a.wrap(c('˜œ‡E≈BMÒVH˘«“rÃÒB$200&ÌpKYUEQZÒAfÊÕJHˆÃÒ˚˙‹'),216,444,26)else
f.selIdx=J(f.selIdx,1,#f.firms)local b=f.firms[f.selIdx]local bq=f.effectiveSupplyCosts(b)local at=f.optimalStaff(b)
local bN=f.workerWeeklyWage(b)local e3=(b.workers or 0)*bN+(b.hasManager and(b.mgrPay or 0)or 0)local ep=k.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#f.firms>1 and 330 or 444,20)if#f.firms>1 then
a.btn(358,210,106,40,f.selIdx..' / '..#f.firms..' ‚Ä∫',function()f.selIdx=(f.selIdx%#f.firms)+1 end)
end
a.text(16,240,k.title(ep)..' ¬∑ '..f.activeProductsLine(b),336,17)a.text(16,264,c('˝ ')..a.dollars(b.cash)..c(' ¬∑  ')..b.stock..c(' jB=≈ı ')..a.dollars(b.lastProfit),444,18)a.text(16,290,c('–† ')..(b.workers or 0)..c('  ')..at..(a.Works.away(b)>0 and c(' ([DFC')..a.Works.away(b)..')'or'')..c(' jLZC$')..e3..c(' ¬∑  ')..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c('˛QEo‹»AfJ@V.')or b.lastEvent~=''and b.lastEvent or c('–òÂAM⁄·ÈM=≈O.'),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c('˙‹IUBj$30'),aO(function()return f.setConserved(b,false)end))
a.btn(8,436,464,60,c('–† ¬∑ $')..f.repairCost(b),aO(function()return f.repair(b)end))a.btn(8,504,464,60,c('˝BAÀŒ'),a.go('biz_cash'))elseif b.cond>0 then
a.btn(8,366,228,54,c('–£WﬁJ‡'),function()
if(b.workers or 0)>0 then p.tx(function()b.workers=b.workers-1 end)end
end)a.btn(244,366,228,54,c('˘ ¬∑ $')..bN..c('/'),function()if(b.workers or 0)>=at then a.err=c('–úz €CV&‘O~J~ML deA.');return end
p.tx(function()b.workers=(b.workers or 0)+1 end)end)a.btn(8,428,228,54,c('˜¡, 40 . ¬∑ $')..(40*bq),aO(function()return f.buyBatch(b,40)end))a.btn(244,428,228,54,b.illegal and c('–†∆tuÃd')..f.raidRiskPct(b)..'% ‚Ä∫'or(b.supplyMode==1 and c('˜¡&zU')or b.supplyMode==2 and c('˜¡&ÏœU')or c('˜¡: '))..(b.illegal and''or' $'..bq),function()
if b.illegal then a.Ward.risk(b)else p.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,490,228,54,(a.ru and dB or dA)[b.priceMode or 2],function()p.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)
a.btn(244,490,228,54,b.hasManager and b.mgrName or c('˘⁄IJıˇ‡'),a.go('biz_mgr'))a.btn(8,552,228,54,c('–† ¬∑ $')..f.repairCost(b),aO(function()return f.repair(b)end))a.btn(244,552,228,54,c('˝BAÀŒ'),a.go('biz_cash'))
if aD(b)then
a.btn(8,614,464,58,f.retail(b)and c('–óŒO&@≈dA*‰')or c('–óŒO&¯BAupZO'),function()a.Plant.open(b)end)elseif(b.level or 1)<5 then
local fs=f.upgradeCost(b)local dw=((b.level or 1)<3 and not b.illegal and(c('˘ ¯: ')..f.nextWorkshopProduct(b))or c('ﬂﬁˇUD'))..' ¬∑ '..a.dollars(fs)a.btn(8,614,464,58,dw,function()a.confirm(c('ﬂﬁ≈?'),dw..c('H¿Xu⁄ÔJCA¡H˜E]E¯B’e Jıˇ.'),aO(function()return f.upgradeFirm(b)end),c('–†'))
end)end
a.text(16,684,c('–òÂ =≈ASV·ÈM=≈OtF.'),448,17)else
a.btn(8,420,464,60,c('¿F«›PAj')..a.dollars(f.liquidationValue(b)),function()f.closeAndSellFirm(f.selIdx)end)
end
end
elseif not e then
a.wrap(c('˙‹I≈E“€E√+ MQO.'),216,444,26)elseif a.filter==2 then
local I=f.chosenBranch or 1
local fB=f.branchDef(I)local ad=f.scanSupplyChain(e,I)
a.btn(8,206,464,56,c('˙: ')..f.branchName(I)..'  ‚Ä∫',function()f.chosenBranch=(I%#bO)+1 end)local g=a.wrap(c('˜¡: ')..f.rawName(I)..'. '..(ad.localOk and(c('–ïDI√ÍC(')..ad.localGood..c(')G[VÛI.'))
or ad.neighborCid and(c('ˆﬁ H')..k.title(k.Cities()[ad.neighborCid])..'.')or c('–¢€EÏœUG].')),270,444,23,3)+6
for E,D in ipairs({1,2,3,4,9})do
local q=R[D]local F=q[4]+80
a.btn(8,g+(E-1)*60,464,54,c(q[2],q[3])..' ¬∑ '..a.dollars(F)..(a.Power.needs(D)and(a.Power.granted(e,D,I)and c(' jJÊU')or c(' jrJÊOw'))or q[12]>0 and(c(' ¬∑  ')..q[12])or c(' ¬∑  ')),function()
if a.Power.needs(D)then a.Power.pick={f=D};a.screen='permit';return end
if d.cash<F then a.err=c('˘CPÕ')..a.dollars(F-d.cash);return end
a.confirm(c('˙: ')..c(q[2],q[3])..'?',f.branchName(I)..', '..k.title(j)..'. '..c('–¶ ')..a.dollars(F)..c('G O $80 K√Tq≈B[¡.'),function()
local y,M=f.openNew(e,D,80,nil,false,I)if y then a.filter=1 else a.err=M end
end,c('˙'))end)end
g=g+5*60
if j.business and j.business[13]and j.business[13].count>0 and g+54<=686 then
a.btn(8,g,464,54,c('ˆÁﬁoY ]Œ&')..k.product(j,1),function()
local dh=a.Town.plan(e);for D=1,dh.n do local cj=dh[D];if cj.t=='obj'and cj.k==13 and cj.u==1 then a.Owner.go(e,D);return end end
a.err=c('ÿY ÓCÀŒ.')end)end
else
local g=a.wrap(c('˘LZ VGÏIDJH˘ETı =≈ıR[uÃh&TBÀ¡GBhrKSH–†∆to∆KKJ[AKÂG+RdPS.'),214,444,25)+10
for aV,ah in ipairs({6,7,8})do
local q=R[ah]a.btn(8,g+(aV-1)*70,464,62,c(q[2],q[3])..' ¬∑ '..a.dollars(q[4]+60),function()
if ah==6 and a.Under and a.Under.bookie then a.err=c('˝pBRrÓCz.');return end
a.Ward.choose(ah)end)end
end
a.bottom(a.go(e and'place'or'hero'))end
local function d9()local b=f.firms[f.selIdx]
if not b then a.screen='business';return end
a.header(c('–£ıˇ'),b.name)local g=a.wrap(c('˜” oÁÕ¡ M ∆EJ As¡K≈GMÒhr=K√Í.'),74,444,24)+8
local e7={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local e6={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for D,m in ipairs(f.listManagerCandidates(b.cid))do
local dC=b.hasManager and b.mgrTier==m.tier
a.card(8,g,464,112)a.bold(16,g+8,m.name,320,20)a.text(16,g+36,m.role..' ¬∑ $'..m.salary..c('/'),320,17)a.wrap((a.ru and e7 or e6)[D],g+62,444,20,2)
if dC then a.text(340,g+16,c(''),120,18,true)else a.btn(340,g+8,124,46,c('˘'),function()f.hireManager(b,m);a.screen='business'end)end
g=g+120
end
if b.hasManager then
a.btn(8,g+4,464,58,c('–£WﬁJıˇ‡'),function()f.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
local function d7()local b=f.firms[f.selIdx];local d=a.person
if not b or not d then a.screen='business';return end
a.header(c('˝ '),b.name)a.bold(16,74,c('ˆ  ')..a.dollars(b.cash)..c('     ')..a.dollars(d.cash),448,22)
a.text(16,112,c('ˆﬁ√≈'),448,18)a.text(16,206,c('–ó '),448,18)for D,t in ipairs({50,250,1000})do
local w=8+(D-1)*158
a.btn(w,136,148,56,'+$'..t,aO(function()return f.transferCash(b,t)end))
a.btn(w,230,148,56,'-$'..t,aO(function()return f.transferCash(b,-t)end))end
local cu=o(0,(b.cash or 0)-(b.reserve or 120))a.btn(8,296,464,58,c('ÿJI¡„Û oB$')..(b.reserve or 120)..' ¬∑ $'..cu,function()
if cu>0 then f.transferCash(b,-cu)else a.err=c('˜Û oBO‡EV.')end
end)a.btn(8,362,228,58,c('–ó: $')..(b.reserve or 120)..'  ‚Ä∫',function()local Z=b.reserve or 120
p.tx(function()b.reserve=Z<120 and 120 or Z<240 and 240 or Z<500 and 500 or Z<1000 and 1000 or 60 end)
end)a.btn(244,362,228,58,c('ˆY Tı =≈ı&')..(b.autoDiv and c('')or c('')),function()p.tx(function()b.autoDiv=not b.autoDiv end)end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c('–ó”]ﬁ≈E(◊ JYZ AÏ‘)'),function()f.setConserved(b,true)end)
end
local da=f.liquidationValue(b)a.btn(8,506,464,62,c('¿F«≈Ej')..a.dollars(da),function()a.confirm(c('¿F«≈?'),b.name..'. '..c('ˆdMSC')..a.dollars(da)..c('RzCrTHˆN’IQ.'),function()
f.closeAndSellFirm(f.selIdx);a.screen='business'end,c('¿'))end)a.bottom(a.go('business'))end
local function d8()local af=f.pendingEvent
if not af then a.screen=#f.firms>0 and'business'or'place';return end
a.header(af.title)
local g=a.wrap(af.desc,80,444,26)for D,de in ipairs(af.opts)do
a.btn(8,o(230,g+22)+(D-1)*84,464,74,de[1],function()de[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
end)end
end
function f.pack()
local v={}for x,b in ipairs(f.firms)do
v[#v+1]=table.concat({b.id,b.cid,b.fmt,a9(b.name),b.cash,b.stock,b.unitCost,b.sellPrice,b.rent,b.delivery,b.upkeep,b.taxPct,b.workers,b.hasManager and 1 or 0,b.conserved and 1 or 0,b.cond,b.acqK,b.acqU,b.lastSales,b.lastProfit,
b.level or 1,b.illegal and 1 or 0,b.prof or 1,b.priceMode or 2,b.supplyMode or 1,b.mgrTier or 0,a9(b.mgrName or''),b.mgrPay or 0,b.autoDiv and 1 or 0,b.reserve or 120},':')end
return f.nextId..'|'..table.concat(v,';')end
function f.unpack(aa)f.firms,f.nextId,f.pendingEvent={},1,nil
if not aa or aa==''then return end
local eY,en=aa:match('^(%d+)|(.*)$')f.nextId=tonumber(eY)or 1
for aN in(en or''):gmatch('[^;]+')do
local d={}for w in(aN..':'):gmatch('([^:]*):')do d[#d+1]=w end
if#d>=20 then
f.firms[#f.firms+1]={id=tonumber(d[1]),cid=tonumber(d[2]),fmt=tonumber(d[3]),name=br(d[4]),
cash=tonumber(d[5]),stock=tonumber(d[6]),unitCost=tonumber(d[7]),sellPrice=tonumber(d[8]),rent=tonumber(d[9]),delivery=tonumber(d[10]),upkeep=tonumber(d[11]),taxPct=tonumber(d[12]),workers=tonumber(d[13]),hasManager=d[14]=='1',conserved=d[15]=='1',
cond=tonumber(d[16]),acqK=tonumber(d[17]),acqU=tonumber(d[18]),lastSales=tonumber(d[19]),lastProfit=tonumber(d[20]),level=tonumber(d[21])or 1,illegal=d[22]=='1',prof=tonumber(d[23])or 1,priceMode=tonumber(d[24])or 2,supplyMode=tonumber(d[25])or 1,
mgrTier=tonumber(d[26])or 0,mgrName=br(d[27]or''),mgrPay=tonumber(d[28])or 0,autoDiv=d[29]=='1',reserve=tonumber(d[30])or 120,lastEvent='',}end
end
end
a.Biz=f
p.reg('business',{hasFirmIn=f.hasFirmIn,stepFirmWeek=f.stepFirmWeek,upgradeFirm=f.upgradeFirm,
scanSupplyChain=f.scanSupplyChain,getOwnedOverride=f.getOwnedOverride,getNewFirmsCityDelta=f.getNewFirmsCityDelta,week_end=function(x,s)for x,b in ipairs(f.firms)do f.stepFirmWeek(b,nil,s)end
end,extra=function()local cW={}for x,b in ipairs(f.firms)do cW[b.id]={b=b.boost,i=b.idle,r=b.rest,w=b.wear,e=b.lastEvent}end
local af=f.pendingEvent
return{f=cW,ek=af and af.kind,ef=af and af.firmId,sel=f.selIdx}end,setExtra=function(w)f.selIdx=w.sel or 1
for x,b in ipairs(f.firms)do
local t=w.f and w.f[b.id]if t then b.boost,b.idle,b.rest,b.wear,b.lastEvent=t.b,t.i,t.r,t.w,t.e or''end
if w.ek and b.id==w.ef then f.pendingEvent=bU(b,w.ek);f.pendingEvent.kind=w.ek end
end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(ae)if#f.firms>0 then
local b=f.firms[1]ae[#ae+1]={b.name..': '..c(' ')..a.dollars(b.cash)..' ('..(b.lastProfit>=0 and'+'or'')..a.dollars(b.lastProfit)..c('  .)'),
function()a.open('business',1)end}end
end,screens={business=ea,biz_mgr=d9,biz_cash=d7,biz_event=d8,},})
end
