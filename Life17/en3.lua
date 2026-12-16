local o=L17
do
local a=o.V
local aa,I,t,y,F=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,bK,bY=a.L,a.esc,a.unesc
local m,S,ar,x,ay=a.World,a.Civic,a.Know,a.Hero,a.Store
local ax={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local dT={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local e={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}e.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}e.on,e.off={},{}function e.tidy()local bD=e.SLOT
for v,s in pairs(e.on)do if(e.bag[s]or 0)<=0 then e.on[v]=nil end end
for s in pairs(e.off)do if(e.bag[s]or 0)<=0 then e.off[s]=nil end end
local aR
for s,ap in pairs(e.bag)do if ap>0 and bD[s]and not e.on[bD[s]]and not e.off[s]then aR=aR or{};aR[#aR+1]=s end end
if aR then table.sort(aR);for H,s in ipairs(aR)do if not e.on[bD[s]]then e.on[bD[s]]=s end end end
end
function e.worn(s)local Q=e.SLOT[s];return Q~=nil and e.on[Q]==s and(e.bag[s]or 0)>0 end
function e.canWear(s)e.tidy();local Q=e.SLOT[s];return Q~=nil and not e.on[Q]and(e.bag[s]or 0)==0 end
local function cN(s,ap)return ap-(e.worn(s)and 1 or 0)end
function e.dress(s)local Q,b=e.SLOT[s],a.person
if not Q or(e.bag[s]or 0)<=0 then return false end
local ac,e4=e.on[Q],e.off[s]return o.tx(function()if ac==s then e.on[Q]=nil;for v in pairs(e.bag)do if e.SLOT[v]==Q then e.off[v]=1 end end
else e.on[Q]=s;e.off[s]=nil;if ac then e.off[ac]=1 end end
if x.curWeight(b)>x.maxWeight(b)or x.curVolume(b)>x.maxVolume(b)then
e.on[Q],e.off[s]=ac,e4;if ac then e.off[ac]=nil end
a.err=c(false,'There is no room in the bag for it.');return false
end
return true
end)end
function e.catalog()return ax end
function e.def(s)return ax[s]end
function e.note(s)local V=dT[s];return V and c(V[1],V[2])or''end
function e.shiftRelief(i)return i and(i.load or 1)>=2 and e.hasItem(3)and 4 or 0 end
function e.bagWeight()local bC=0
e.tidy()for s,aL in pairs(e.bag)do
local r=ax[s]if r and not r[9]and s~=1 and s~=2 and s~=7 then bC=bC+r[4]*cN(s,aL)end
end
return bC
end
function e.bagVolume()local j=0
e.tidy()for s,aL in pairs(e.bag)do
local r=ax[s]if r and not r[9]and s~=1 and s~=2 and s~=7 then j=j+r[5]*cN(s,aL)end
end
return j
end
function e.hasItem(s)local b=a.person
if s==1 then return(b and b.rations or 0)>0 end
if s==2 then return(b and b.meds or 0)>0 end
if s==7 then return b and b.tent==true end
return(e.bag[s]or 0)>0
end
function e.initTownState(d)local f=m.Cities()[d]local z={cid=d,dirty=false,stock={},locker={},cash=f and(80+f.class*90)or 100}for H,r in ipairs(ax)do
if a.year>=r[7]then
local aN=(f and f.ghost)and 0 or(f and f.class==1 and r[8]>4 and r[8]~=7)and 0 or(3+(d+r[1])%6)z.stock[r[1]]=aN
end
end
return z
end
function e.packTownState(z)local ct,cu={},{}for v,j in pairs(z.stock or{})do ct[#ct+1]=v..':'..j end
for v,j in pairs(z.locker or{})do if j>0 then cu[#cu+1]=v..':'..j end end
return(z.cash or 100)..'|'..table.concat(ct,',')..'|'..table.concat(cu,',')end
function e.unpackTownState(d,W)local z=e.initTownState(d)local cR,e7,e8=(W or''):match('^(%d+)|([^|]*)|(.*)$')if not cR then return z end
z.cash=tonumber(cR)or 100;z.stock={};z.locker={}
for aw in e7:gmatch('[^,]+')do local v,j=aw:match('^(%d+):(%d+)$');if v then z.stock[tonumber(v)]=tonumber(j)end end
for aw in e8:gmatch('[^,]+')do local v,j=aw:match('^(%d+):(%d+)$');if v then z.locker[tonumber(v)]=tonumber(j)end end
return z
end
function e.localPrice(f,bu)
local ba=1.0
if f and f.now>0 then
for H,ca in ipairs(f.items)do
if(ca==9 and bu[8]==3)or(ca==10 and bu[1]==2)or(ca==26 and bu[1]==5)then
ba=0.8
end
end
end
if a.Events and a.Events.priceMult then ba=ba*a.Events.priceMult(f,bu[1])end
return t(1,y(bu[6]*ba))
end
function e.buy(d,M,cC)local b=a.person;local r=ax[M]local f=m.Cities()[d]if not b or not r or not f or f.ghost or a.year<r[7]then return false,c(false,'Unavailable')end
local z=ay.swapActiveTown(d)if(z.stock[M]or 0)<=0 then return false,c(false,'Out of stock')end
local am=e.localPrice(f,r)if b.cash<am then return false,c(false,'Not enough money')end
if r[9]and r[9]<=(b.bagType or 0)then return false,c(false,'Your bag is already as good.')end
if M==7 and b.tent and not cC then return false,c(false,'You already have a tent.')end
if not cC and not r[9]and not e.canWear(M)then
if x.curWeight(b)+r[4]>x.maxWeight(b)then return false,c(false,'Too heavy (send to storage)')end
if x.curVolume(b)+r[5]>x.maxVolume(b)then return false,c(false,'Not enough bag volume')end
end
return o.tx(function()b.cash=b.cash-am
z.stock[M]=z.stock[M]-1
z.cash=z.cash+am
z.dirty=true
if cC then
z.locker[M]=(z.locker[M]or 0)+1
elseif r[9]then
b.bagType=t(b.bagType or 0,r[9])elseif M==1 then b.rations=(b.rations or 0)+1
elseif M==2 then b.meds=(b.meds or 0)+1
elseif M==7 then b.tent=true
else e.bag[M]=(e.bag[M]or 0)+1 end
ar.record(d,'item_'..M,'$'..am,c(false,'shop'),true)return true
end)end
function e.sell(d,M)local b=a.person;local r=ax[M];local f=m.Cities()[d]
if not b or not r or not f or f.ghost or not e.hasItem(M)then return false end
local z=ay.swapActiveTown(d)local co=t(1,aa(e.localPrice(f,r)*0.55))if(z.cash or 0)<co then return false,c(false,'Shop out of cash')end
return o.tx(function()
if M==1 then b.rations=b.rations-1
elseif M==2 then b.meds=b.meds-1
elseif M==7 then b.tent=false
else
e.bag[M]=e.bag[M]-1
if e.bag[M]<=0 then e.bag[M]=nil end
end
b.cash=b.cash+co
z.cash=z.cash-co
z.stock[M]=(z.stock[M]or 0)+1
z.dirty=true
return true
end)end
function e.weeklyRoomRent(f)local dd=S.monthlyRoomRent(f)if not dd then return nil end
return t(4,y(dd*7/30))end
function e.startLease(d,az)local b=a.person;local f=m.Cities()[d]if not b or not f or f.ghost then return false end
local aK=b.rentDebt or 0
if aK>0 and b.cash>=aK then o.tx(function()b.cash=b.cash-aK;b.rentDebt=0;a.lastMsg=c(false,'The old housing debt is paid: ')..a.dollars(aK);a.err=a.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,c(false,'Pay your housing debt first: ')..a.dollars(b.rentDebt)end
local bF=e.weeklyRoomRent(f)if not bF then return false end
local b0=az=='dorm'and t(3,y(bF*0.65))or az=='apt'and y(bF*1.65)or bF
local a6=az=='dorm'and 0 or b0
if b.cash<a6 then return false,c(false,'1-week deposit needed: ')..a.dollars(a6)end
return o.tx(function()if e.lease then e.terminateLease()end
b.cash=b.cash-a6
e.lease={cid=d,kind=az or'room',weekly=b0,monthly=b0*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=a6,nightsLived=0}b.housing='rent';b.homeCid=d
ar.record(d,'rent','$'..b0..c(false,'/wk'),c(false,'lease'),true)return true
end)end
function e.accrueRentNight()local C=e.lease
if not C then return 0 end
local aG=C.weekly or t(4,y((C.monthly or 28)/4))C.weekly=aG
C.unpaidExact=(C.unpaidExact or 0.0)+(aG/7.0)
C.nightsLived=(C.nightsLived or 0)+1
if C.nightsLived%7==0 then
return e.settleAccruedRent()end
return 0
end
function e.settleAccruedRent()local C=e.lease;local b=a.person
if not C or not b then return 0 end
local bq=y(C.unpaidExact-1e-9)if bq<=0 then return 0 end
C.unpaidExact=t(0.0,C.unpaidExact-bq)local dj=I(b.cash,bq)b.cash=b.cash-dj
local bd=bq-dj
if bd>0 then
local c_=I(C.deposit or 0,bd)C.deposit=(C.deposit or 0)-c_
bd=bd-c_
if bd>0 then b.rentDebt=(b.rentDebt or 0)+bd end
end
return bq
end
function e.terminateLease()local C=e.lease;local b=a.person
if not C or not b then return 0 end
local cY=math.ceil((C.unpaidExact or 0)-1e-6)local aD=(C.deposit or 0)-cY
if aD>=0 then
b.cash=b.cash+aD
else
local aK=-aD
local U=I(b.cash,aK)
b.cash=b.cash-U
if aK>U then b.rentDebt=(b.rentDebt or 0)+(aK-U)end
end
e.lease=nil
e.syncHousing()a.dirty=true
return cY
end
function e.onHexEnter(e0)local e_=m.S(e0)if e.lease and e_~=e.lease.cid and not(a.Trip and a.Trip.cur)and not(a.Runs and a.Runs.cur)then
local d2=e.terminateLease()if ay then
ay.pushPagedEntry(a.logbook,'logPages','lg',a.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..d2)end
end
e.syncHousing()end
function e.syncHousing()
local b=a.person
if not b then return end
local d=m.S(a.hero)local af=d and e.ownedHome[d]if a.Trip and a.Trip.hotel(d)then b.housing,b.homeCid='hotel',0
elseif e.lease and e.lease.cid==d then b.housing,b.homeCid='rent',d
elseif af and not af.tenant then b.housing,b.homeCid='own',d
elseif d and d==b.home and not b.noKin then b.housing,b.homeCid='relatives',d
else b.housing,b.homeCid='none',0 end
end
function e.homePrice(f)local aG=e.weeklyRoomRent(f)if not aG then return nil end
local ah=S.econState(f)return y(aG*144*(ah.id=='boom'and 1.2 or ah.id=='decline'and 0.7 or 1))
end
function e.buyHome(d)local b=a.person;local f=m.Cities()[d]if not b or not f or f.ghost or e.ownedHome[d]then return false end
local am=e.homePrice(f)if not am then return false,c(false,'No houses for sale here.')end
if b.cash<am then return false,c(false,'The house costs ')..a.dollars(am)end
return o.tx(function()if e.lease and e.lease.cid==d then e.terminateLease()end
b.cash=b.cash-am
local du=S.monthlyRoomRent(f)or 40
e.ownedHome[d]={cond=8,upkeep=t(4,y(du*0.18)),tenant=false,rentRate=du}e.syncHousing()
a.log(c(false,'Home'),c(false,'Bought a house in '..m.title(f)..' for '..a.dollars(am)..'.'))return true
end)end
function e.homeValue(d,q)q=q or e.ownedHome[d]local f=m.Cities()[d]
return q and aa((e.homePrice(f)or 200)*(q.f or 1)*(0.3+0.05*q.cond))or 0
end
function e.repairCost(d,q)q=q or e.ownedHome[d];return t(4,aa((e.homePrice(m.Cities()[d])or 300)*0.025*(q and q.f or 1)))end
e.flats={}function e.props(d)
local J={}if e.ownedHome[d]then J[1]=e.ownedHome[d]end
for H,q in ipairs(e.flats)do if q.cid==d then J[#J+1]=q end end
return J
end
function e.allProps()local J={}for d,q in pairs(e.ownedHome)do J[#J+1]={d,q}end
for H,q in ipairs(e.flats)do J[#J+1]={q.cid,q}end
return J
end
function e.addProp(d,q)if e.ownedHome[d]then q.cid=d;e.flats[#e.flats+1]=q else q.cid=nil;e.ownedHome[d]=q end
e.syncHousing()return q
end
function e.removeProp(d,q)if e.ownedHome[d]==q then
e.ownedHome[d]=nil
for v,_ in ipairs(e.flats)do if _.cid==d then table.remove(e.flats,v);_.cid=nil;e.ownedHome[d]=_;break end end
else for v,_ in ipairs(e.flats)do if _==q then table.remove(e.flats,v);break end end end
e.syncHousing()end
function e.moveInto(d,q)
local ac=e.ownedHome[d]if ac~=q then
for v,_ in ipairs(e.flats)do if _==q then table.remove(e.flats,v);break end end
q.cid=nil;e.ownedHome[d]=q
if ac then ac.cid=d;e.flats[#e.flats+1]=ac end
end
q.tenant,q.mode=false,nil
if e.lease and e.lease.cid==d then e.terminateLease()end
e.syncHousing()end
function e.rentIncome(q,f,a9)a9=a9 or q.mode
if a9=='rooms'or a9=='beds'then return a.Home.roomIncome(q,f)end
local bZ=q.up or{}local v=(q.f or 1)*(0.5+0.06*q.cond)*(1+(bZ.furn and 0.2 or 0)+(bZ.pipes and 0.12 or 0)+(bZ.power and 0.08 or 0)+(bZ.stove and 0.05 or 0))
return t(1,aa((e.weeklyRoomRent(f)or 6)*v+0.5))end
function e.week(b,l)for H,aJ in ipairs(e.allProps())do
local d,q=aJ[1],aJ[2]local f=m.Cities()[d]b.cash=t(0,b.cash-t(1,y(q.upkeep/4)))if q.tenant and f and not f.ghost and q.cond>=3 then
local c6=e.rentIncome(q,f)b.cash=b.cash+c6
if l then l.earned=l.earned+c6 end
end
q.wear=(q.wear or 0)+(not q.tenant and 1 or(q.mode=='beds'or q.mode=='rooms')and(a.Home.count(q,'dorm')>0 and 4 or 3)or 2)if q.wear>=14 then
q.wear=0;q.cond=t(1,q.cond-1)
if q.cond==4 then a.log(c(false,'Home'),c(false,'Needs repair: ')..(a.Market and a.Market.homeName(q)or c(false,'house'))..', '..m.title(f)..'.')end
if q.cond==2 and q.tenant then a.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local C=e.lease
if C and(b.rentDebt or 0)>0 then
if b.cash>0 then
local U=I(b.cash,b.rentDebt);b.cash=b.cash-U;b.rentDebt=b.rentDebt-U
end
if b.rentDebt>=2*(C.weekly or 8)then
e.terminateLease()a.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if l then l.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif l and b.rentDebt>0 then
l.stopReason=c(false,'The landlord demands unpaid rent: ')..a.dollars(b.rentDebt)
end
end
end
local function fw(z,s)local b,r=a.person,ax[s]if(s==7 and b.tent)then a.err=c(false,'You already have a tent.');return end
if not e.canWear(s)and(x.curWeight(b)+r[4]>x.maxWeight(b)or x.curVolume(b)+r[5]>x.maxVolume(b))then
a.err=c(false,'Does not fit in your bag.');return
end
o.tx(function()z.locker[s]=(z.locker[s]or 1)-1;z.dirty=true
if z.locker[s]<=0 then z.locker[s]=nil end
if s==1 then b.rations=(b.rations or 0)+1
elseif s==2 then b.meds=(b.meds or 0)+1
elseif s==7 then b.tent=true
else e.bag[s]=(e.bag[s]or 0)+1 end
end)end
local function eq()local d=m.S(a.hero);local f=m.city(a.hero);local b=a.person
if not d or not f then a.screen='place';return end
local z=ay.swapActiveTown(d)a.header(c(false,'Shops'),c(false,'Bag ')..x.curWeight(b)..'/'..x.maxWeight(b)..c(false,' kg, ')..x.curVolume(b)..'/'..x.maxVolume(b)..c(false,' L  ·  shop cash $')..(z.cash or 0))
local aN={}for H,r in ipairs(ax)do
if a.year>=r[7]and((z.stock[r[1]]or 0)>0 or e.hasItem(r[1]))then aN[#aN+1]=r end
end
if#aN==0 then a.wrap(c(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local A,Z=a.pager(630,#aN,6)for v=A,Z do
local r=aN[v]local h=72+(v-A)*92
local dm=e.localPrice(f,r)local aL=z.stock[r[1]]or 0
local c1=e.hasItem(r[1])a.card(8,h,464,86)a.bold(16,h+5,c(r[2],r[3]),300,19)a.text(318,h+7,r[4]..c(false,' kg · ')..r[5]..c(false,' L'),146,16,true)
a.text(16,h+27,e.note(r[1]),440,16)a.text(16,h+56,aL..c(false,' left')..(c1 and c(false,'  · owned')or''),124,16)if c1 and not r[9]then
a.btn(144,h+44,114,40,c(false,'Sell $')..t(1,aa(dm*0.55)),function()local G,P=e.sell(d,r[1]);a.err=not G and(P or c(false,'Not bought here.'))or nil
end)end
if aL>0 then
a.btn(260,h+44,98,40,c(false,'Store it'),function()local G,P=e.buy(d,r[1],true);a.err=G and c(false,'Bought and put in storage (Housing).')or P
end)a.btn(360,h+44,110,40,c(false,'Buy $')..dm,function()
local G,P=e.buy(d,r[1],false);a.err=not G and P or nil
end)end
end
a.bottom(a.go('place'))end
local function em()local d=m.S(a.hero);local f=m.city(a.hero);local b=a.person
if not d or not f then a.screen='place';return end
e.syncHousing()
local aH=e.weeklyRoomRent(f)or 8
local z=ay.swapActiveTown(d)local H,bA,bf=a.Week.shelterInfo(b)a.header(c(false,'Housing'),c(false,'Now: ')..bA..'  ·  +'..bf..c(false,' a night'))local by=e.props(d)
a.tabs({c(false,'Where I live'),c(false,'My property')..(#by>0 and' · '..#by or''),c(false,'Storage')})local C=e.lease
local af=e.ownedHome[d]local h=208
if a.filter==1 then
if(b.rentDebt or 0)>0 then
a.btn(8,h,464,54,c(false,'Pay housing debt: $')..b.rentDebt,function()
if b.cash<=0 then a.err=c(false,'No money.');return end
o.tx(function()local D=I(b.cash,b.rentDebt);b.cash=b.cash-D;b.rentDebt=b.rentDebt-D end)end)h=h+62
end
if C and C.cid==d then
local aG=C.weekly or aH
a.card(8,h,464,62)a.bold(16,h+6,(C.kind=='dorm'and c(false,'Dorm bed')or C.kind=='apt'and c(false,'Rented flat')or c(false,'Room'))..' · $'..aG..c(false,'/wk'),444,19)
a.text(16,h+34,c(false,'Due so far $')..math.ceil(C.unpaidExact-1e-6)..c(false,'  ·  deposit $')..(C.deposit or 0),444,17)h=h+70
a.btn(8,h,464,54,c(false,'Move out (settled by days)'),function()a.confirm(c(false,'Move out?'),c(false,'The lease ends and the deposit covers what is due.')..((af or d==b.home and not b.noKin)and''or c(false,' You will have no bed here.')),function()o.tx(e.terminateLease)end,c(false,'Move out'))
end)h=h+66
if af then a.wrap(c(false,'Meanwhile your own property can be let: see My property.'),h,444,23)end
else
if af and not af.tenant then
a.card(8,h,464,62,function()a.estate=af;a.screen='estate'end)
a.bold(16,h+6,c(false,'At home: ')..a.Market.homeName(af),420,19)a.text(16,h+34,c(false,'condition ')..af.cond..c(false,'/10 · tap to manage'),420,17)a.bold(446,h+18,'›',22,26)h=h+70
elseif b.housing=='relatives'then h=a.wrap(c(false,'You live with relatives, free. You may also rent.'),h,444,23)+8
elseif af then h=a.wrap(c(false,'Your own place is let. Rent something simpler or move back in from My property.'),h,444,23)+8 end
local aE={{'dorm',c(false,'Dorm bed'),t(3,y(aH*0.65)),0,'+60'},
{'room',c(false,'Room'),aH,aH,'+75'},{'apt',c(false,'Apartment'),y(aH*1.65),y(aH*1.65),c(false,'+75, calmer')},}for H,al in ipairs(aE)do
a.card(8,h,464,62)a.bold(16,h+6,al[2]..' · $'..al[3]..c(false,'/wk'),320,19)
a.text(16,h+34,c(false,'energy ')..al[5]..(al[4]>0 and c(false,' · deposit $')..al[4]or c(false,' · no deposit')),320,16)a.btn(350,h+6,116,50,c(false,'Rent'),function()local G,N=e.startLease(d,al[1]);a.err=not G and N or nil
end)h=h+68
end
end
if e.homePrice(f)and o.screens.homes then a.btn(8,700,464,60,c(false,'Buy: flats and houses'),a.go('homes'))end
elseif a.filter==2 then
if#by==0 then a.wrap(c(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local A,Z=a.pager(640,#by,5)for v=A,Z do
local q=by[v]local ad=208+(v-A)*84
a.card(8,ad,464,78,function()a.estate=q;a.screen='estate'end)a.bold(18,ad+8,a.Market.homeName(q),300,20)a.bold(322,ad+8,c(false,'cond. ')..q.cond..'/10',120,18,true)
a.text(18,ad+42,q.tenant and q.cond>=3 and(((q.mode=='beds'or q.mode=='rooms')and c(false,'let by the room · +$')or c(false,'let to a family · +$'))..e.rentIncome(q,f)..c(false,'/wk'))or q==af and b.housing=='own'and(c(false,'you live here')..(a.Home.roomIncome(q,f)>0 and c(false,' · lodgers +$')..a.Home.roomIncome(q,f)or''))or a.Home.roomIncome(q,f)>0 and c(false,'rooms let · +$')..a.Home.roomIncome(q,f)or c(false,'empty, costs only'),420,18)
a.bold(446,ad+26,'›',22,26)end
if e.homePrice(f)and o.screens.homes then a.btn(8,700,464,60,c(false,'Buy more'),a.go('homes'))end
else
a.bold(16,h,c(false,'Stored in this town'),448,18)h=h+30
local a8={}for s,aL in pairs(z.locker or{})do if aL>0 then a8[#a8+1]=s end end
table.sort(a8)if#a8==0 then a.wrap(c(false,'Empty. Send things here from the shop.'),h,448,24)end
local A,Z=a.pager(716,#a8,8)for v=A,Z do
local s=a8[v];local r=ax[s]a.btn(8,h+(v-A)*58,464,52,c(false,'Take: ')..c(r[2],r[3])..' x'..z.locker[s],function()fw(z,s)end)
end
end
a.bottom(a.go('place'))end
function e.pack()local Z={}for v,j in pairs(e.bag)do if j>0 then Z[#Z+1]=v..':'..j end end
local C=e.lease
local eV=C and table.concat({C.cid,C.kind,C.weekly or 8,C.startDay,string.format('%.4f',C.unpaidExact or 0),C.deposit or 0},':')or''
local cm={}for d,q in pairs(e.ownedHome)do
cm[#cm+1]=table.concat({d,q.cond,q.upkeep,q.tenant and 1 or 0,q.rentRate},':')end
return table.concat(Z,',')..'|'..eV..'|'..table.concat(cm,',')end
function e.unpack(W)e.bag,e.lease,e.ownedHome,e.flats={},nil,{},{}
e.on,e.off={},{}if not W or W==''then return end
local d3,cj,e6=W:match('^([^|]*)|([^|]*)|(.*)$')for aw in(d3 or''):gmatch('[^,]+')do local v,j=aw:match('^(%d+):(%d+)$');if v then e.bag[tonumber(v)]=tonumber(j)end end
if cj and cj~=''then
local d,cf,aG,fj,fE,a6=cj:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if d then
local dN=tonumber(aG)e.lease={cid=tonumber(d),kind=cf,weekly=dN,monthly=dN*4,startDay=tonumber(fj),unpaidExact=tonumber(fE),deposit=tonumber(a6)}
end
end
for aw in(e6 or''):gmatch('[^,]+')do
local d,b5,fF,fx,fh=aw:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if d then e.ownedHome[tonumber(d)]={cond=tonumber(b5),upkeep=tonumber(fF),tenant=fx=='1',rentRate=tonumber(fh)}end
end
end
a.Items=e
o.reg('items_housing',{bagWeight=e.bagWeight,bagVolume=e.bagVolume,weeklyRoomRent=e.weeklyRoomRent,initTownState=e.initTownState,packTownState=e.packTownState,unpackTownState=e.unpackTownState,accrueRentNight=e.accrueRentNight,
settleAccruedRent=e.settleAccruedRent,terminateLease=e.terminateLease,onHexEnter=e.onHexEnter,pack=e.pack,unpack=e.unpack,week_end=e.week,extra=function()local dJ={}for d,q in pairs(e.ownedHome)do dJ[d]=q.wear or 0 end
return{on=e.on,off=next(e.off)and(function()local al={};for s in pairs(e.off)do al[#al+1]=s end;return al end)()or nil,fl=e.flats,wear=dJ,nights=e.lease and e.lease.nightsLived or nil}end,setExtra=function(D)e.flats=D.fl or{}e.on,e.off=D.on or{},{};for H,s in ipairs(D.off or{})do e.off[s]=1 end
for d,bC in pairs(D.wear or{})do if e.ownedHome[d]then e.ownedHome[d].wear=bC end end
if e.lease then e.lease.nightsLived=D.nights or 0 end
end,deal_cards=function(ao)if e.lease then
local f=m.Cities()[e.lease.cid]ao[#ao+1]={
c(false,'Lease (')..(f and m.title(f)or'?')..'): $'..(e.lease.weekly or 8)..c(false,'/wk · due $')..y(e.lease.unpaidExact),a.go('housing')}end
end,screens={shop=eq,housing=em},})
end
do
local a=o.V
local aa,I,t,y,F=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c=a.L
local m,x,ay=a.World,a.Hero,a.Store
local n={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function n.shelterInfo(b)local d=m.S(a.hero)local e=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),o.cfg.sleepDorm
end
if e and e.syncHousing then e.syncHousing()end
if b.housing=='hotel'then return'home',c(false,'Hotel'),o.cfg.sleepHome end
if d and(b.housing=='relatives'or b.housing=='rent'or b.housing=='own')then
if b.housing=='rent'and e and e.lease and e.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),o.cfg.sleepDorm
end
local bw=b.housing=='own'and c(false,'Own home')
or b.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bw,o.cfg.sleepHome
elseif b.tent then
return'tent',c(false,'Tent'),o.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),o.cfg.sleepOpen
end
function n.shiftEnergyCost()local i=a.Jobs and a.Jobs.current
if not i then return 0 end
local br=(i.load==1 and 3 or i.load==2 and 5 or 7)+(n.tempo=='hard'and 2 or 0)return br*8+(x.trait(a.person,'lame')and i.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(i)or 0)
end
local function aS(b)local i=a.Jobs and a.Jobs.current
local d=i and i.craftId or nil
return{startCash=b.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=b.health,startEnergy=b.energy,startSatiety=b.satiety,startStress=b.stress or 0,craftId=d,startCraft=d and x.craftLevel(b,d)or 0,}end
function n.dayLimit()local a2=a.Jobs and a.Jobs.current
local bG=a2 and a.weekday()<=5 and a2.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(a2.leaveUntil or 0)
return bG and 15*60 or 23*60,bG
end
function n.minutesLeft()return n.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function n.spend(dc)if n.minutesLeft()<dc then
local H,bG=n.dayLimit()a.err=bG and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local N=(a.hour or 8)*60+(a.minute or 0)+dc
a.hour,a.minute=aa(N/60),N%60
a.dirty=true
return true
end
local dR={[2]=31,[4]=42,[7]=56}
function n.dailyBurn(l)local ci=l and l.loadToday or 1
return(ci==3 and 34 or ci==2 and 31 or 28)+(ci>0 and n.tempo=='hard'and l and l.loadToday and 2 or 0)end
local function ek(b,l)local d4=n.dailyBurn(l)l.loadToday=nil
local Y=0
local aM=a.Jobs and a.Jobs.current
local dn=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if dn then Y=29
elseif m.S(a.hero)and b.cash>=2 then
local bc=n.foodPlan
local dG=(8-a.weekday())%7+1
if bc>2 and b.cash<bc*dG then bc=b.cash>=4*dG and 4 or 2 end
local ei=a.Events and a.Events.foodExtra()or 0
local R=I(b.cash,bc+ei)b.cash=b.cash-R
l.foodSpent=l.foodSpent+R
Y=dR[bc]or 31
if bc>=7 then b.mood=F((b.mood or 60)+4,0,100);b.stress=t(0,(b.stress or 0)-2)end
elseif(b.rations or 0)>0 then
b.rations=b.rations-1;Y=40
elseif aM and m.S(a.hero)and(aM.owed or 0)+2<=aM.weeklyPay*(aM.shiftsDone or 0)/5 then
aM.owed=(aM.owed or 0)+2;Y=31
l.note=c(false,'Meals on account: they come off your pay.')
elseif m.S(a.hero)and b.satiety<45 then
Y=26;b.mood=F((b.mood or 60)-4,0,100);b.stress=I(100,(b.stress or 0)+2)l.note=(m.city(a.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not aM and not dn and m.S(a.hero)and b.cash<20 and(a.elapsed or 0)>=(b.poorDay or 0)then
b.poorDay=(a.elapsed or 0)+14
l.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
b.satiety=F(b.satiety-d4+Y,0,100)if Y==0 and b.satiety<30 then
l.stopCode='hunger'l.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function n.passNight(l,a_)local b=a.person
if not b or not b.alive then return'dead'end
l=l or n.acc or aS(b)local e,k=a.Items,a.Jobs
o.emit('day_step',b,l)if b.cash<4 and a.Biz then for H,_ in ipairs(a.Biz.firms)do if _.cash>=15 then _.cash=_.cash-10;b.cash=b.cash+10;break end end end
ek(b,l)if e and e.lease then
local e1=(e.lease.weekly or 8)/7.0
e.accrueRentNight()l.rentAccrued=l.rentAccrued+e1
end
local b3=a_ or(n.shelterInfo(b))local cE=b3=='open'and m.city(a.hero)if cE and not cE.ghost and b.cash>=2 then
local cX=cE.class>=3 and b.cash>=3 and 3 or 2
b.cash=b.cash-cX;l.rentAccrued=l.rentAccrued+cX;b3='dorm'l.note=l.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local ac=b.health
x.sleepNight(b,b3)if b.alive and b.health<35 and ac>b.health and not l.stopReason and(a.elapsed or 0)>=(b.weakDay or 0)then
b.weakDay=(a.elapsed or 0)+7
l.stopCode='ill';l.stopReason=c(false,'Health is running out: ')..y(b.health)..c(false,'. You need a doctor, food and a roof.')
end
local eY,bw,e2=a.future(1)local e5=a.year
a.day=eY;a.date(bw);a.year=e2;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
l.daysLived=l.daysLived+1
if b.alive and a.current()==(b.m or 7)and a.day==(b.day or 1)then x.birthday(b)end
if a.year>e5 then o.emit('year_end',a.year)end
if b.alive and a.weekday()==1 then
if k and k.current then l.earned=l.earned+k.closePayWeek(l)end
o.emit('week_end',b,l)end
if not b.alive then n.die(l);return'dead'end
if l.stopReason then return'paused'end
return'ok'end
n.finishDayEvening=n.passNight
function n.die(l)l=l or{}l.stopReason=c(false,'The hero passed away.')n.remainingDays,n.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if o.screens.bio_end then a.screen='bio_end'end
end
function n.travel(aj,a_,l)local b=a.person
l=l or aS(b)aj=t(1,y(aj))local de=a_=='ride'and 24 or 22
while(a.hour or 8)+aj>=de do
aj=aj-(de-(a.hour or 8))if n.passNight(l,a_)=='dead'then return false,l end
if a_=='ride'then aj=aj-8 end
if aj<=0 then aj=0;break end
end
a.hour=I(22,(a.hour or 8)+t(0,aj))return b.alive,l
end
function n.restDay()local b=a.person
local l=aS(b)b.stress=t(0,(b.stress or 0)-12)b.mood=F((b.mood or 50)+6,0,100)
local a2=a.Jobs and a.Jobs.current
if a2 and a.weekday()<=5 then a2.lastShiftDay=a.elapsed end
return n.passNight(l)end
function n.stepOneDay(l)local b=a.person
if not b or not b.alive then return'dead'end
l=l or aS(b)o.emit('morning',b,l)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return n.passNight(l,'dorm')end
if(b.illness or 0)>=2 then
l.stopCode='ill'l.sickDays=(l.sickDays or 0)+1
local z=n.passNight(l)if z~='dead'and(b.illness or 0)>=2 then
l.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return z
end
local dI=a.weekday()local k=a.Jobs
if k and k.current and dI<=5 and k.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local f=m.Cities()[k.current.cid]if f and#f.cells>2 and b.cash>=1 and m.S(a.hero)==k.current.cid then
b.cash=b.cash-1;l.transitSpent=l.transitSpent+1
end
l.loadToday=k.current.load
local dP,cw=k.workShift(n.tempo)l.daysWorked=l.daysWorked+(dP or 0)if(dP or 0)==0 then l.loadToday=nil end
if cw=='event'and k.pendingEvent then
return'event'elseif type(cw)=='string'then
l.stopCode=(b.illness or 0)>0 and'ill'or'exhausted'l.stopReason=cw
b.stress=t(0,(b.stress or 0)-8)return n.passNight(l)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif dI>=6 then
b.stress=t(0,(b.stress or 0)-12)b.mood=F((b.mood or 50)+6,0,100)end
return n.passNight(l)end
local function a3(l,fp)n.lastReport=l;n.acc=nil;a.busySub=nil
local b=a.person
if not b.alive then a.screen=o.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif fp then a.screen='week_report'else
local function r(aW,ac)local D=y(aW-(ac or aW));return(D>=0 and'+'or'')..D end
a.err=l.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..c(false,'cash ')..r(b.cash,l.startCash)
..c(false,' · energy ')..r(b.energy,l.startEnergy)..c(false,' · food ')..r(b.satiety,l.startSatiety)..(l.daysWorked>0 and c(false,' · shift done')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=m.S(a.hero)and'place'or'map'end
end
end
n.afterTurn,n.newLedger=a3,aS
function n.resolveShiftChoice(cP)o.tx(function()if cP then cP()end
local l=n.acc or aS(a.person)n.acc=l
local aY=n.passNight(l)if aY=='paused'or aY=='dead'then a3(l,true);return end
if n.remainingDays>0 then n.advanceTurn()else a3(l,l.daysLived>1)end
end)end
function n.advanceTurn(eF)local b=a.person
if not b then return end
if not b.alive then n.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
o.tx(function()local eM=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local a1=eF or(n.remainingDays>0 and n.remainingDays)or(eM and 7 or 1)local l=n.acc or aS(b)n.acc=l
a.weekTempo=n.tempo
a.cancel=nil
for r=1,a1 do
a.busySub=c(false,'day ')..r..c(false,' of ')..a1
a.pause(6)local aY=n.stepOneDay(l)if aY=='event'then
if a1>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()aY=n.passNight(l)else
n.remainingDays=a1-r
a.screen='shift_event'return
end
end
local fc=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if aY=='paused'or aY=='dead'or fc then
n.remainingDays=b.alive and t(0,a1-r)or 0
a3(l,true)return
end
if a.cancel then
a.cancel=nil
n.remainingDays=0
if r<a1 then l.note=c(false,'Stopped by you.')end
a3(l,true)return
end
end
n.remainingDays=0
a3(l,a1>1 or l.daysLived>1)end)end
function n.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function ep()local aQ=a.Jobs and a.Jobs.pendingEvent
if not aQ then a.screen='place';return end
a.header(aQ.title)local h=a.wrap(aQ.desc,82,442,26)for ak,di in ipairs(aQ.opts)do
a.btn(8,t(250,h+20)+(ak-1)*76,464,68,di[1],function()n.resolveShiftChoice(di[2])
end)end
end
function n.diagnose(b,u)local fl,bA,bf=n.shelterInfo(b)local bB=n.shiftEnergyCost()local d=m.S(a.hero)if(b.illness or 0)>=1 or(u and u.stopCode=='ill')then
local c3=(b.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..x.illName(b.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=c3 and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if c3 then
o.tx(function()b.meds=b.meds-1;b.illness=t(0,(b.illness or 1)-1);x.heal(b,8)end)else
a.screen='clinic'end
end}end
if fl=='open'and(bB>bf or b.energy<50 or(u and u.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..t(32,bB)..' needed per shift. Rent a room or dorm!'),
btn=d and c(false,'Find a room')or c(false,'Open the map'),act=a.go(d and'housing'or'map'),}end
if(u and u.stopCode=='exhausted')or b.energy<40 or(bB>0 and bB>bf)then
local cd=(n.tempo=='hard')return{title=cd and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=cd
and c(false,'Overtime burns '..bB..' energy/day while sleep restores +'..bf..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..b.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=cd and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()o.tx(function()n.tempo='normal';a.weekTempo='normal'n.restDay()end)end}end
if b.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..b.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(d and b.cash>=2)and c(false,'Eat at the canteen · $2, 45 min')or c(false,'Change the food plan'),
act=function()if d and b.cash>=2 then
if n.spend(45)then o.tx(function()b.cash=b.cash-2;b.satiety=F(b.satiety+42,0,100);b.mood=F((b.mood or 60)+5,0,100)end)end
else
n.foodPlan=t(4,n.foodPlan);a.screen='week_plan'end
end}end
if(b.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(b.stress or 0)..'/100)'),body=c(false,'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
btn=c(false,'How to calm down'),act=a.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),body=c(false,
'Sleep ('..bA..', +'..bf..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),btn=nil,act=nil,}end
function n.balance(b)local H,eX,Y=n.shelterInfo(b)local R=n.shiftEnergyCost()
if b.satiety<25 then Y=aa(Y*0.65)end
return Y-R,eX,Y,R
end
local function es()local b=a.person
a.header(c(false,'Week plan'))local i=a.Jobs and a.Jobs.current
local dL=(i and i.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local aH=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bL=a.Events and a.Events.foodExtra()or 0
local dM=(n.foodPlan+bL)*7
local bo=0
for H,c9 in ipairs(a.EduLaw and a.EduLaw.loans or{})do if c9.principal>0 then bo=bo+c9.weeklyPay end end
local aD=dL-aH-dM-bo
a.bold(16,76,c(false,'A week: ')..(aD>=0 and'+'or'')..a.dollars(aD),448,24)a.text(16,110,c(false,'wages ')..a.dollars(dL)..c(false,' · rent ')..a.dollars(aH)..c(false,' · food ')..a.dollars(dM)..(bo>0 and(c(false,' · loan ')..a.dollars(bo))or''),448,17)
local function dz(h,fA,aE,a5,fk)a.bold(16,h,fA,448,18)for ak,al in ipairs(aE)do
local D=8+(ak-1)*157
a.btn(D,h+26,150,60,al[2],function()fk(al[1])end)if al[1]==a5 then a.box(D+3,h+29,144,54);a.ink(D+6,h+78,138,5)end
end
end
dz(146,c(false,'Work pace'),{{'mentor',c(false,'Learn')},{'normal',c(false,'Normal')},{'hard',c(false,'Overtime')}},n.tempo,function(j)n.tempo=j;a.dirty=true end)
a.text(16,236,n.tempo=='mentor'and c(false,'skill grows faster, pay -10%')or n.tempo=='hard'and c(false,'pay +15%, much more tiring')or c(false,'usual pay and fatigue'),448,17)
dz(268,c(false,'Food (per day)'),{{2,c(false,'Frugal $')..(2+bL)},{4,c(false,'Normal $')..(4+bL)},{7,c(false,'Hearty $')..(7+bL)}},n.foodPlan,function(j)n.foodPlan=j;a.dirty=true end)local cJ,bA,Y,R=n.balance(b)
a.line(14,368,466,368)a.bold(16,378,c(false,'Will your strength last')..': '..(cJ>=0 and c(false,'yes')or c(false,'no')),448,20)local P=c(false,'Bed: ')..bA..c(false,', sleep gives +')..Y..(R>0 and(c(false,', a shift takes ')..R)or'')..'. '
if cJ<0 then P=P..(Y<=24 and c(false,'Find a roof first.')or c(false,'Slow down.'))end
a.wrap(P,408,444,25,3)local ch=n.remainingDays
if ch>0 then
a.btn(8,490,464,58,c(false,'Live the paused days: ')..ch,function()n.advanceTurn(ch)end)
end
a.btn(8,556,228,64,c(false,'One week'),function()n.advanceTurn(7)end)a.btn(244,556,228,64,c(false,'One month'),function()a.confirm(c(false,'Live 30 days in a row?'),c(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()n.advanceTurn(30)end,c(false,'Live a month'))
end)a.bottom(a.go('deals'))end
local function et()local u=n.lastReport;local b=a.person
if not u then a.screen='deals';return end
u.seen=true
a.header(c(false,'Result: ')..u.daysLived..c(false,' d'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local h=78
if u.stopReason then h=a.wrap(u.stopReason,h,444,28,4)+6;a.line(14,h,466,h);h=h+8
elseif u.note then h=a.wrap(u.note,h,444,26,2)+6 end
if a.Habit and not u.usual then u.usual=a.Habit.line()or''end
if(u.usual or'')~=''then h=a.wrap(u.usual,h,444,22,4)+6;a.line(14,h,466,h);h=h+8 end
local aD=b.cash-(u.startCash or b.cash)a.bold(16,h,a.dollars(b.cash)..'  ('..(aD>=0 and'+'or'')..a.dollars(aD)..')',448,26)h=h+38
local ag={}if u.daysWorked>0 then ag[#ag+1]=c(false,'shifts: ')..u.daysWorked end
if u.earned>0 then ag[#ag+1]=c(false,'earned ')..a.dollars(u.earned)end
if(u.bizProfit or 0)~=0 then ag[#ag+1]=c(false,'business ')..a.dollars(u.bizProfit)end
if u.foodSpent+u.transitSpent>0 then ag[#ag+1]=c(false,'food and fares ')..a.dollars(u.foodSpent+u.transitSpent)end
if u.rentAccrued>=1 then ag[#ag+1]=c(false,'rent ')..a.dollars(y(u.rentAccrued))end
if(u.family or 0)~=0 then ag[#ag+1]=c(false,'family ')..(u.family>0 and'+'or'')..a.dollars(u.family)end
if(u.tax or 0)>0 then ag[#ag+1]=c(false,'taxes ')..a.dollars(u.tax)end
if#ag>0 then h=a.wrap(table.concat(ag,' · '),h,444,25,3)+6 end
if u.craftId then
local r=x.craftLevel(b,u.craftId)-(u.startCraft or 0)if r>0 then a.text(16,h,x.craftName(u.craftId)..' +'..r..' ('..x.craftLevel(b,u.craftId)..'/100)',448,19);h=h+30 end
end
local function T(cg,aW,ac,bE)a.text(16,h,cg,130,20)
a.box(150,h+4,180,16)local _=F(y(176*aW/100),0,176)if _>0 then a.ink(152,h+6,_,12)end
local r=y(aW-(ac or aW))a.bold(340,h,y(aW)..(r~=0 and('  '..(r>0 and'+'or'')..r)or'')..(bE and'  !'or''),126,19)h=h+32
end
h=h+4
T(c(false,'Health'),b.health,u.startHealth,b.health<35)
T(c(false,'Energy'),b.energy,u.startEnergy,b.energy<25)T(c(false,'Food'),b.satiety,u.startSatiety,b.satiety<35)T(c(false,'Stress'),b.stress or 0,u.startStress,(b.stress or 0)>=60)if u.diary and h<420 then h=a.wrap(c(false,'From the diary: ')..u.diary,h+6,444,23,4)end
local bp=n.diagnose(b,u)if bp.btn and bp.act and b.alive then
h=a.wrap(bp.body,h+8,444,23,4)+8
a.btn(8,I(h,560),464,60,bp.btn,bp.act)elseif a.Facts and h<510 then a.line(14,h+14,466,h+14);a.wrap(a.Owner.news()or a.Alive.news()or c(false,'Did you know? ')..a.Facts.line(),h+24,444,24,4)end
if n.remainingDays>0 and b.alive then
a.btn(8,640,464,58,c(false,'Carry on, days left: ')..n.remainingDays,function()n.advanceTurn(n.remainingDays)end)end
a.bottom(function()a.UI.resume()end,c(false,'Close'))
end
function n.pack()return table.concat({n.tempo,n.foodPlan,n.remainingDays},':')end
function n.reset()n.tempo,n.foodPlan,n.remainingDays,n.acc,n.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function n.unpack(W)
n.reset()if not W or W==''then return end
local cB,eG,ff=W:match('^([^:]+):(%d+):(%d+)$')if cB then n.tempo=cB;n.foodPlan=tonumber(eG)or 4;n.remainingDays=tonumber(ff)or 0;a.weekTempo=cB end
end
a.Week=n
o.reg('time_week',{advanceTurn=n.advanceTurn,
stepOneDay=n.stepOneDay,pack=n.pack,unpack=n.unpack,deal_cards=function(ao)ao[#ao+1]={c(false,'Week plan: pace and food'),a.go('week_plan')}if n.lastReport then ao[#ao+1]={c(false,'Last result'),a.go('week_report')}end
end,screens={shift_event=ep,week_plan=es,week_report=et,},})
end
do
local a=o.V
local aa,I,t,y,F=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,bK,bY,as=a.L,a.esc,a.unesc,a.roll
local m,S,ar,x=a.World,a.Civic,a.Know,a.Hero
local bk={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
{2,'work',1,'Дворник службы','Municipal janitor',0.60,1,2,0,10},{3,'work',1,'Ученик мастерской','Workshop apprentice',0.58,1,2,0,3},{4,'trade',1,'Подсобник лавки','Shop helper',0.65,1,2,15,9},{5,'work',2,'Мастер участка','Workshop artisan',0.98,1,3,25,3},
{6,'trade',2,'Старший продавец','Senior shop clerk',0.92,2,1,25,9},{7,'work',3,'Бригадир смены','Shift foreman',1.22,2,2,48,3},{8,'eng',2,'Техник производства','Plant technician',1.35,3,2,45,6},{9,'eng',3,'Главный инженер цеха','Chief engineer',1.95,4,1,70,6},
{10,'fin',2,'Счетовод конторы','Junior bookkeeper',1.20,2,1,28,11},{11,'fin',3,'Бухгалтер предприятия','Senior accountant',1.75,3,1,52,11},{12,'fin',4,'Главный экономист','Chief economist',2.55,4,1,76,11},{13,'med',2,'Фельдшер приёмного','Clinic paramedic',1.45,3,2,42,12},
{14,'med',3,'Лечащий врач','Attending doctor',2.35,4,1,68,12},{15,'med',4,'Главврач больницы','Chief physician',3.10,4,1,86,12},{16,'edu',2,'Школьный учитель','School teacher',1.38,3,1,40,13},{17,'edu',4,'Профессор кафедры','University professor',2.60,4,1,78,13},
{18,'law',3,'Помощник адвоката','Legal counsel',1.65,3,1,50,14},{19,'law',4,'Городской прокурор','City prosecutor',2.75,4,1,80,14},{20,'press',2,'Репортёр газеты','Newspaper reporter',1.25,2,1,30,15},{21,'gov',1,'Служащий городской управы','Town hall clerk',1.12,2,1,22,16},
{22,'gov',2,'Помощник чиновника','Official aide',1.50,3,1,44,16},{23,'gov',3,'Помощник мэра города','Deputy mayor aide',2.05,3,1,62,16},{24,'gov',4,'Глава гор. департамента','Department head',2.65,4,1,80,16},{25,'trd',1,'Ученик электрика',"Electrician's helper",0.68,1,2,5,17},
{26,'trd',2,'Электрик','Electrician',1.14,2,2,28,17},{27,'trd',3,'Инженер-энергетик','Power engineer',1.85,4,1,66,17},{28,'trd',1,'Подручный сантехника',"Plumber's mate",0.65,1,3,0,18},{29,'trd',2,'Сантехник','Plumber',1.10,1,2,26,18},{30,'trd',3,'Мастер водоканала','Waterworks foreman',1.50,2,2,52,18},
{31,'trd',1,'Извозчик','Cab driver',0.72,1,2,8,19},{32,'trd',2,'Водитель грузовика','Lorry driver',1.08,1,2,26,19},{33,'trd',2,'Водитель автобуса','Bus driver',1.02,2,1,28,19},{34,'trd',2,'Автомеханик','Car mechanic',1.15,2,2,30,6},{35,'trd',2,'Помощник машиниста','Fireman on a locomotive',1.12,2,3,28,6},
{36,'trd',3,'Машинист поезда','Engine driver',1.60,2,2,55,6},{37,'trd',1,'Пекарь','Baker',0.68,1,2,5,20},{38,'trd',2,'Повар','Cook',1.00,1,2,26,20},{39,'trd',3,'Шеф-повар','Head cook',1.48,2,2,56,20},{40,'trd',1,'Рабочий на стройке','Building labourer',0.70,1,3,0,21},
{41,'trd',2,'Каменщик','Bricklayer',1.08,1,3,26,21},{42,'trd',3,'Прораб','Site manager',1.52,3,1,52,21},{43,'trd',2,'Крановщик','Crane operator',1.28,2,1,36,21},{44,'trd',2,'Сварщик','Welder',1.26,2,3,34,3},{45,'trd',1,'Телефонист на станции','Telephone operator',0.76,2,1,12,17},
{46,'trd',2,'Радиомастер','Radio repairer',1.16,3,1,34,17},{47,'trd',2,'Телемастер','TV repairer',1.22,3,1,36,17},{48,'trd',2,'Киномеханик','Projectionist',0.96,2,1,24,23},{49,'trd',2,'Фотограф','Photographer',1.02,2,1,28,23},{50,'trd',1,'Парикмахер','Barber',0.74,1,2,8,10},
{51,'trd',1,'Почтальон','Postman',0.70,2,2,5,10},{52,'trd',2,'Пожарный','Firefighter',1.04,1,3,25,10},{53,'trd',2,'Постовой','Constable',1.10,1,2,24,24},{54,'trd',1,'Санитар','Orderly',0.66,1,2,0,12},{55,'trd',2,'Медицинская сестра, медбрат','Nurse',1.06,3,2,26,12},
{56,'trd',2,'Аптекарь','Pharmacist',1.32,3,1,40,12},{57,'trd',1,'Секретарь-машинист','Typist',0.82,2,1,14,11},{58,'trd',2,'Программист','Programmer',1.72,3,1,44,22},{59,'trd',2,'Системный администратор','System administrator',1.46,3,1,38,22},
{60,'trd',3,'Пилот','Pilot',2.30,3,1,64,6},{61,'trd',2,'Шахтёр','Miner',1.22,1,3,22,21},{62,'trd',1,'Рыбак артели','Fisherman',0.72,1,3,0,8},{63,'trd',1,'Лесоруб','Lumberjack',0.72,1,3,0,4},{64,'trd',3,'Архитектор','Architect',2.00,4,1,66,21},
{65,'trd',1,'Библиотекарь','Librarian',0.80,2,1,12,13},{66,'trd',1,'Охранник','Security guard',0.82,1,2,8,24},{67,'trd',3,'Следователь','Detective',1.72,3,1,54,24},{68,'trd',2,'Инструктор по стрельбе','Shooting instructor',1.24,1,1,36,24},{69,'trade',2,'Снабженец','Buyer for the plant',1.20,2,1,24,9},
{70,'mgr',3,'Начальник цеха','Workshop manager',1.78,3,1,54,6},{71,'mgr',4,'Управляющий производством','Production manager',2.55,4,1,78,6},{72,'trd',2,'Музыкант оркестра','Orchestra musician',1.05,1,1,26,25},{73,'trd',1,'Тапёр в кинотеатре','Cinema pianist',0.82,1,1,6,25},
{74,'trd',2,'Артист театра','Actor',1.10,2,1,34,25},{75,'trd',3,'Дирижёр','Conductor',1.90,4,1,64,25},{76,'trd',1,'Матрос','Sailor',0.84,1,3,0,26},{77,'trd',3,'Штурман','Navigator',1.75,3,1,56,26},{78,'trd',1,'Рабочий у геологов','Survey labourer',0.88,1,3,0,26},
{79,'trd',3,'Геолог','Geologist',1.78,3,2,54,26},{80,'trd',1,'Экскурсовод','Tour guide',0.86,2,1,14,13},{81,'trd',1,'Проводник поезда','Train attendant',0.86,1,2,6,10},{82,'trd',2,'Ветеринар','Vet',1.30,3,2,36,12},{83,'trd',3,'Агроном','Agronomist',1.50,3,1,48,8},
{84,'trd',1,'Портье гостиницы','Hotel porter',0.80,1,1,8,9},{85,'trd',2,'Таксист','Taxi driver',1.00,1,1,22,19},{86,'trd',2,'Тренер','Sports coach',1.10,2,2,30,24},{87,'trd',2,'Переводчик','Translator',1.38,3,1,44,13},{88,'trd',1,'Сапожник','Cobbler',0.74,1,2,4,1},
{89,'trd',2,'Портной на заказ','Tailor',1.08,1,1,28,2},{90,'trd',1,'Наборщик типографии','Typesetter',0.90,2,2,12,15},{91,'trd',2,'Диктор радио','Radio announcer',1.42,2,1,46,25},{92,'trd',1,'Смотритель маяка','Lighthouse keeper',0.90,1,1,10,26},
{93,'trd',2,'Краснодеревщик','Cabinetmaker',1.12,1,2,28,4},{94,'trd',1,'Гончар','Potter',0.72,1,2,2,5},{95,'trd',3,'Археолог','Archaeologist',1.55,4,2,58,26},{96,'trd',2,'Биржевой маклер','Stockbroker',1.60,3,1,46,11},{97,'trd',3,'Аналитик рынка','Market analyst',2.05,4,1,62,11},
{98,'trd',1,'Кассир банка','Bank teller',0.88,2,1,14,11},{99,'trd',2,'Страховой агент','Insurance agent',1.12,2,1,26,9},{100,'trd',2,'Агент по недвижимости','Estate agent',1.25,2,1,30,9},{101,'trd',2,'Рекламный агент','Advertising agent',1.30,2,1,34,15},
{102,'trd',2,'Художник-оформитель','Designer',1.28,2,1,34,23},{103,'trd',2,'Кадровик','Personnel officer',1.18,3,1,32,11},{104,'trd',3,'Аудитор','Auditor',1.95,4,1,60,11},{105,'trd',4,'Директор компании','Company director',3.10,4,1,80,11},{106,'trd',1,'Официант','Waiter',0.74,1,2,4,9},
{107,'trd',1,'Бариста','Barista',0.84,1,1,10,20},{108,'trd',2,'Кондитер','Confectioner',1.10,1,1,28,20},{109,'trd',3,'Шеф-повар','Head chef',1.85,2,2,60,20},{110,'trd',1,'Курьер','Courier',0.80,1,2,0,19},{111,'trd',2,'Логист','Dispatcher',1.34,3,1,36,19},
{112,'trd',1,'Оператор на телефоне','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'Разработчик приложений','App developer',2.20,3,1,60,22},{114,'law',3,'Адвокат','Barrister',2.15,4,1,60,14},{115,'law',4,'Судья','Judge',2.95,4,1,82,14},{116,'mil',1,'Рядовой','Private',0.78,1,3,0,24},
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local dU={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
{76,0,2100,1,{false,'Shipping company'},1,'water'},{77,0,2100,2,{false,'Shipping company'},1,'water'},{78,1830,2100,1,{false,'Survey party'},1,'ore'},{79,1830,2100,1,{false,'Survey party'},2,'ore'},
{80,1860,2100,3,{false,'Tour bureau'},2},{81,1840,2100,1,{false,'Railway'},1,'station'},{82,1850,2100,1,{false,'Vet station'},2,'farm'},{83,1880,2100,1,{false,'Trial farm'},2,'farm'},{84,0,2100,2,{false,'The Shelter Hotel'},1},{85,1907,2100,2,{false,'Taxi depot'},1},{86,1900,2100,2,{false,'Sports club'},1},{87,0,2100,3,{false,'Translation bureau'},2},
{88,0,2100,1,{false,'Cobbler\'s booth'},1},{89,0,2100,2,{false,'Tailor shop'},1},{90,0,1985,2,{false,'Printing house'},1},{91,1924,2100,2,{false,'Radio station'},2},{92,0,1990,1,{false,'Lighthouse'},1,'water'},{93,0,2100,2,{false,'Furniture workshop'},1},{94,0,2100,1,{false,'Pottery yard'},1},{95,1870,2100,2,{false,'Museum of antiquities'},2,'ore'},
{96,1860,2100,3,{false,'Brokerage'},2},{97,1925,2100,3,{false,'Brokerage'},2},{98,1840,2100,2,{false,'Bank'},2},{99,1870,2100,2,{false,'Insurance society'},2},{100,1890,2100,2,{false,'Estate bureau'},2},{101,1905,2100,3,{false,'Advertising bureau'},2},{102,1920,2100,3,{false,'Design studio'},2},{103,1930,2100,2,{false,'Business centre'},2},
{104,1900,2100,3,{false,'Audit chamber'},2},{105,1900,2100,3,{false,'Joint-stock company'},2},{106,0,2100,2,{false,'Central Restaurant'},1},{107,1985,2100,2,{false,'Coffee house'},1},{108,0,2100,2,{false,'Confectionery'},1},{109,1880,2100,3,{false,'Central Restaurant'},1},{110,1890,2100,2,{false,'Delivery service'},1},{111,1950,2100,2,{false,'Freight office'},2},
{112,1988,2100,2,{false,'Call centre'},2},{113,2008,2100,3,{false,'App studio'},2},{114,0,2100,2,{false,'Bar association'},2},{115,0,2100,2,{false,'Town court'},2},{116,0,2100,1,{false,'Garrison'},1},{117,0,2100,1,{false,'Garrison'},1},{118,0,2100,2,{false,'Garrison'},2},{119,0,2100,2,{false,'District staff'},2},{120,0,2100,3,{false,'District staff'},2},
{69,0,2100,1,{false,'Town plant'},2,'plant'},{70,0,2100,1,{false,'Town plant'},2,'plant'},{71,0,2100,2,{false,'Town plant'},2,'plant'},{25,1892,2100,2,{false,'Town electric grid'},1},{26,1892,2100,1,{false,'Town electric grid'},1},{27,1905,2100,2,{false,'Power station'},2},
{28,1880,2100,2,{false,'Waterworks'},1},{29,1880,2100,1,{false,'Waterworks'},1},{30,1890,2100,2,{false,'Waterworks'},1},{31,0,1938,1,{false,'Livery yard'},1},{32,1912,2100,1,{false,'Haulage depot'},1},{33,1914,2100,2,{false,'Bus depot'},1},{34,1912,2100,1,{false,'Garage'},1},
{35,1840,1975,1,{false,'Railway'},1,'station'},{36,1840,2100,1,{false,'Railway'},1,'station'},{37,0,2100,1,{false,'Bakery'},1},{38,0,2100,1,{false,'Canteen'},1},{39,0,2100,3,{false,'Central Restaurant'},1},
{40,0,2100,1,{false,'Building crew'},1},{41,0,2100,1,{false,'Building crew'},1},{42,0,2100,2,{false,'Building trust'},2},{43,1950,2100,3,{false,'Building trust'},1},{64,0,2100,3,{false,'Design office'},2},
{44,1920,2100,2,{false,'Workshops'},1},{45,1895,1985,2,{false,'Telephone exchange'},2},{46,1926,1990,1,{false,'Radio workshop'},2},{47,1956,2100,2,{false,'TV workshop'},2},{48,1908,2100,2,{false,'Cinema'},1},{49,1865,2100,2,{false,'Photo studio'},2},{50,0,2100,1,{false,'Barbershop'},1},{51,1800,2100,1,{false,'Post office'},1,10},
{52,1850,2100,2,{false,'Fire station'},1,11},{53,1850,2100,1,{false,'Police station'},2,4},{54,0,2100,1,{false,'Hospital'},1,3},{55,1860,2100,1,{false,'Hospital'},2,3},{56,0,2100,2,{false,'Pharmacy'},2},{57,1890,2100,2,{false,'Office'},2},{58,1965,2100,3,{false,'Computing centre'},2},{59,1992,2100,2,{false,'Network office'},2},{60,1925,2100,2,{false,'Airfield'},2,'air'},
{61,0,2100,1,{false,'Mine'},1,'ore'},{62,0,2100,1,{false,'Fishing crew'},1,'water'},{63,0,2100,1,{false,'Timber company'},1,'wood'},{65,0,2100,2,{false,'Library'},2},{66,0,2100,1,{false,'Warehouses'},1},{67,1870,2100,2,{false,'Police department'},2,4},{68,1900,2100,2,{false,'Military school'},2},
}local function fC(f,T)if not T then return true end
if T=='plant'then return(f.now or 0)>0 end
if type(T)=='number'then return f.services and f.services[T]and f.services[T].open>0 end
if T=='station'then return f.station end
if T=='air'then return f.air end
for H,B in ipairs(f.cells)do
if T=='ore'and m.oreAt(B)or T=='wood'and m.B(B)==1 or T=='farm'and(m.farmAt(B)or f.class==1)then return true end
for r=1,6 do
local V=m.near(B,r)if V and(T=='farm'and m.farmAt(V)or T=='ore'and m.oreAt(V)or T=='water'and m.W(V)~=nil or T=='wood'and m.B(V)==1 and m.W(V)==nil)then return true end
end
end
return false
end
local dS={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local k={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function k.role(s)return bk[s]or bk[1]end
function k.craftForCityPlant(f)return dS[f and f.items and f.items[1]or 1]or 3 end
function k.grade(v)return(v<=1 and v or 1+(v-1)*0.5)*0.85 end
function k.effectivePay(b,d1,bI)local cL=x.craftWageBonusPct(b,bI)return y(d1*(1.0+cL/100.0)),cL
end
function k.tierLabel(cz)if cz>=4 then return c(false,'Executive (4/4)')
elseif cz==3 then return c(false,'Senior (3/4)')elseif cz==2 then return c(false,'Specialist (2/4)')else return c(false,'Entry (1/4)')end
end
function k.listVacancies(d,cO,dq)local f=m.Cities()[d]
if not f or f.ghost then return{}end
local cK=S.meanWeeklyWage(f)if not cK then return{}end
local b=a.person
local ah=S.econState and S.econState(f)or{id='stable',mult=1.0,ratio=0.85}local fo=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(ah.mult or 1.0)
local dK=aa((a.elapsed or 0)/7)local aP={}local el=a.Items and t(3,y((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local eD=math.ceil((14+el+(#f.cells>2 and 5 or 0))*1.1)local function O(dy,eB,ee,ef,a4)
if cO and cO~=a4 then return end
local u=bk[dy]if u[3]>1 and a.Days and a.Days.shut(d)then return end
local bI=ee or u[10]local dr=t(eD+(u[3]-1)*4,y(cK*k.grade(u[6])*fo))local fI,dZ=k.effectivePay(b,dr,bI)
aP[#aP+1]={cid=d,roleId=dy,craftId=bI,tier=u[3],cat=a4,title=ef or c(u[4],u[5]),employer=eB,basePay=dr,weeklyPay=fI,bonusPct=dZ,reqEdu=u[7],load=u[8],thresh=u[9]}end
if f.class==1 or m.farmAt(f.cells[1])then O(1,c(false,'Local farm'),8,nil,1)end
if m.B(f.cells[1])==3 or f.class>=2 then
O(3,c(false,'Tannery & leather shop'),1,c(false,'Tanner & leatherworker'),1)end
if f.services and f.services[18]and f.services[18].open>0 then O(2,c(false,'Public works'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local H,dE=S.shopProfile(f,1)O(4,dE,9,nil,1)if f.class>=2 then O(6,dE,9,nil,1)end
end
if f.now>0 then
local bn=k.craftForCityPlant(f)local aX=m.product(f,1)..' №1'O(3,aX,bn,x.craftName(bn)..c(false,' (apprentice)'),1)
O(5,aX,bn,x.craftName(bn),1)if f.now>=2 then O(7,aX,bn,nil,1)end
end
if f.class>=2 or f.now>0 then
O(10,c(false,'Trade office'),11,nil,2)O(20,c(false,'Town Gazette'),15,nil,2)end
if f.now>0 then
local aX=m.product(f,1)..' №1'
O(11,aX,11,nil,2)if f.now>=2 then O(8,aX,6,nil,2);O(9,aX,6,nil,2)end
if f.class>=3 then O(12,c(false,'City Bank'),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
O(13,c(false,'City Hospital'),12,nil,2)
O(14,c(false,'City Hospital'),12,nil,2)if f.class>=3 then O(15,c(false,'City Hospital'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
O(16,c(false,'Town School'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
O(17,c(false,'University'),13,nil,2)end
if f.class>=2 then
O(18,c(false,'Court chamber'),14,nil,2)if f.class>=3 then O(19,c(false,'Prosecutor office'),14,nil,2)end
end
O(21,c(false,'Town Hall'),16,nil,3)if f.class>=2 then
O(22,c(false,'Municipal office'),16,nil,3)O(23,c(false,'Mayor office'),16,nil,3)end
if f.class>=3 then
O(24,c(false,'City Magistrate'),16,nil,3)
end
local eW=aa((a.elapsed or 0)/28)for v,ap in ipairs(dU)do
if a.year>=ap[2]and a.year<=ap[3]and f.class>=ap[4]and fC(f,ap[7])and(dq or as(d*29+ap[1],eW+61,100)<=(f.class>=3 and 50 or 42))then
O(ap[1],c(ap[5][1],ap[5][2]),nil,nil,ap[6])end
end
if dq or ah.id=='boom'then return aP end
local J={}local fb=y((ah.ratio or 0.8)*100)for eQ,j in ipairs(aP)do
local q=as(d*43+j.roleId*7+eQ,dK+301,100)if q<=fb then J[#J+1]=j end
end
if#J==0 and#aP>0 and(f.now or 0)>0 then
J[1]=aP[(dK%#aP)+1]
end
return J
end
function k.findRegionalLeads(aT,fe)local av={}local cc,eP=m.xy(a.hero)for d,B in ipairs(m.Cities())do
if d~=aT and not B.ghost then
local ah=S.econState and S.econState(B)or{id='stable',tag=''}if ah.id~='decline'then
local at=k.listVacancies(d,fe,false)if#at==0 then at=k.listVacancies(d,nil,false)end
if#at>0 then
local bJ={}for H,j in ipairs(at)do
if not a.person or(a.person.edu or 1)>=(j.reqEdu or 1)then bJ[#bJ+1]=j end
end
local cp=#bJ>0 and bJ or at
table.sort(cp,function(A,Z)return A.weeklyPay>Z.weeklyPay end)local E=cp[((d-1)%I(3,#cp))+1]local eg,eh=m.xy(B.cells[1])local cS=t(5,(math.abs(cc-eg)+math.abs(eP-eh))*5)local R=m.routeCost(B.cells[1])or(cS*3)local eN=(B.services and B.services[2]and B.services[2].open>0)and true or false
local fz=ah.id=='boom'and 220 or ah.id=='stable'and 120 or 40
av[#av+1]={cid=d,city=B,hex=B.cells[1],distKm=cS,econId=ah.id,econTag=ah.tag,count=#at,sample=E,hasUni=eN,score=fz+E.weeklyPay-aa(R*0.8),}end
end
end
end
table.sort(av,function(A,Z)return A.score>Z.score end)return av
end
function k.findPromotion()local i=k.current;local b=a.person
if not i or not b or(i.weeksWorked or 0)<2 then return nil end
local dW=k.listVacancies(i.cid,nil,true)local E=nil
for H,j in ipairs(dW)do
if j.craftId==i.craftId and(k.role(j.roleId)[2]=='mil')==(k.role(i.roleId)[2]=='mil')and(j.tier or 1)>(i.tier or 1)and j.weeklyPay>i.weeklyPay then
local G=k.evaluate(b,j)if G and(not E or j.weeklyPay>E.weeklyPay)then E=j end
end
end
return E
end
function k.evaluate(b,w)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,c(false,'A mayor cannot hold another job.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,c(false,'You are in custody.')end
if(b.health or 90)<o.cfg.healthHeavyLock and w.load==3 then
return false,0,c(false,'Refused: health < 30 for heavy labor')end
if a.Maim then local bE=a.Maim.unfit(b,w.roleId,w.craftId,w.load);if bE then return false,0,c(false,'Refused: ')..bE..'.'end end
if(b.mil or 0)>=w.roleId and w.roleId>=116 then return true,99,c(false,'Welcome back to the ranks!')end
if(b.edu or 1)<w.reqEdu then
local eZ=w.reqEdu==4 and c(false,'university degree (4/4) required')
or w.reqEdu==3 and c(false,'college diploma (3/4) required')or c(false,'school certificate (2/4) required')return false,0,c(false,'Refused: ')..eZ
end
local T=w.tier==4 and 208 or w.tier==3 and w.reqEdu>=3 and 78 or w.tier==3 and 40 or 0
local dD=(b.weeksExp or 0)+t(0,x.age(b)-22)*26
if dD<T then
return false,0,c(false,'Refused: more weeks of work needed: ')..(T-dD)end
local ed=x.craftLevel(b,w.craftId or 3)local eR=x.brainy(w.craftId)and((b.stats and b.stats[4]or 5)*2)or(w.load or 1)>=3 and(b.stats and b.stats[1]or 5)or(b.stats and b.stats[3]or 5)
local fq=I(35,y(t(b.skills and b.skills.work or 5,ed)*0.5)+eR)local cV=I(25,(b.weeksExp or 0)*3)local ew=I(15,((b.edu or 1)-1)*5)local bU=(b.hasRec and 15 or 0)if b.vet and b.vet.w==1 and(w.craftId==24 or w.craftId==16)then bU=bU+8 end
local d6=F((b.stats and b.stats[5]or 5)*2-4,0,16)+F(aa(a.Odds.fame(w.cid)/10),-8,6)
local fy=as(w.cid*31+w.roleId,(a.elapsed or 0)+500,8)-4
if x.trait(b,'record')and(w.craftId==14 or w.craftId==16 or w.craftId==24 and w.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,c(false,'Refused: no one with a record for three years.')
end
local cr=w.craftId==9 or x.brainy(w.craftId)local dF=(cr and a.Items and a.Items.hasItem(4))and 6 or 0
local aB=a.Goods and I(4,a.Goods.bonus('job'))or 0
if cr and(b.weeksExp or 0)<26 then
if x.trait(b,'scar')then aB=aB-5 end
if x.trait(b,'deaf')and not(a.Items and a.Items.hasItem(16))then aB=aB-6 end
if x.trait(b,'record')then aB=aB-8 end
elseif x.trait(b,'record')and(b.weeksExp or 0)<26 then aB=aB-4 end
local bW=fq+cV+ew+bU+d6+fy+dF+aB
if w.thresh>0 and bW<w.thresh then
local cA=bU==0 and c(false,'A recommendation helps')or cV<12 and c(false,'Get more tenure')or c(false,'Get more skill')
if cr and dF==0 then cA=cA..c(false,' or a formal suit')end
return false,bW,c(false,'Refused: ')..bW..c(false,' points of ')..w.thresh..'. '..cA..'.'end
return true,bW,c(false,'Hired!')
end
function k.begin(b,d,e3)if a.noJob or k.current or a.rollHero(100)>e3 then return false end
local E,cD
for H,w in ipairs(k.listVacancies(d,nil,true))do
if w.tier<=3 and k.evaluate(b,w)then
local V=x.craftLevel(b,w.craftId or 3)*2+(b.lastCraft==w.craftId and 30 or 0)+w.tier*4+a.rollHero(22)-(b.familyTier==3 and(b.edu or 1)>=2 and(w.load or 1)>=2 and 45 or 0)
if not cD or V>cD then E,cD=w,V end
end
end
if not E then return false end
local V=4+a.rollHero(F((x.age(b)-17)*12,6,180))k.current={cid=E.cid,roleId=E.roleId,craftId=E.craftId or 3,posTitle=E.title,tier=E.tier or 1,employer=E.employer,basePay=E.basePay or E.weeklyPay,
weeklyPay=E.weeklyPay,hireDay=(a.elapsed or 0)-V*7,shiftsDone=0,weeksWorked=V,load=E.load,leaveUntil=0,idle=0,raises=0}b.job,b.jobTitle=E.roleId,E.title..' · '..E.employer
if V>=26 then b.hasRec=true end
ar.record(d,'jobs',E.title..' $'..E.weeklyPay..c(false,'/wk'),E.employer,true)
a.log(c(false,'Job'),c(false,'Your post: ')..E.title..' ('..E.employer..', $'..E.weeklyPay..c(false,'/wk).'))return true
end
function k.apply(w)local b=a.person
local G,H,P=k.evaluate(b,w)if not G then return false,P end
return o.tx(function()local fn=k.current and k.current.lastShiftDay
if k.current then k.quit(k.current.cid==w.cid and k.current.employer==w.employer)end
k.current={lastShiftDay=fn,cid=w.cid,roleId=w.roleId,craftId=w.craftId or 3,
posTitle=w.title,tier=w.tier or 1,employer=w.employer,basePay=w.basePay or w.weeklyPay,weeklyPay=w.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=w.load,leaveUntil=0,idle=0,raises=0,}b.job=w.roleId
b.jobTitle=w.title..' · '..w.employer
ar.record(w.cid,'jobs',w.title..' $'..w.weeklyPay..c(false,'/wk'),w.employer,true)a.lastMsg=c(false,'Hired as: ')..w.title..' ($'..w.weeklyPay..c(false,'/wk)')if a.log then a.log(c(false,'Job'),c(false,'Hired as '..w.title))end
return true
end),P
end
function k.quit(fi)local i=k.current;local b=a.person
if not i or not b then return 0 end
if not fi and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local cU=y(i.weeklyPay*I(5,i.shiftsDone or 0)/5)b.cash=b.cash+cU
k.current=nil
b.job=nil;b.jobTitle=nil
k.pendingEvent=nil
a.dirty=true
return cU
end
function k.guardLeaveTown(L,dp)local i=k.current
local a7=L and m.S(L)or nil
if not i or a7==i.cid or(a.elapsed or 0)<(i.leaveUntil or 0)then
return dp()end
k.leaveCallback=dp
k.leaveDestName=m.shortPlace(L)a.err=nil
a.screen='job_leave'return false
end
local function en()local i=k.current;local b=a.person
if not i or not k.leaveCallback then a.screen='map';return end
local ev=y(i.weeklyPay*I(5,i.shiftsDone or 0)/5)a.header(c(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(i.posTitle or c(false,'Employee'))..' ('..i.employer..')',444,19)a.wrap(c(false,
'You are employed in this town ($'..i.weeklyPay..'/wk). Choose how to handle your job before leaving for '..k.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,c(false,'Resign, collect earned pay (+$'..ev..') & depart'),function()
local b4=k.leaveCallback;k.leaveCallback=nil
a.screen='map'o.tx(function()k.quit()end)b4()end)local cM=(i.weeksWorked or 0)>=1 or(i.tier or 1)>=2 or b.hasRec
a.btn(8,304,464,68,cM and c(false,'Take 7-day unpaid leave & depart')
or c(false,'Leave opens after one full week'),function()if not cM then a.err=c(false,'Work at least 1 week first');return end
local b4=k.leaveCallback;k.leaveCallback=nil
a.screen='map'o.tx(function()i.leaveUntil=(a.elapsed or 0)+7 end)b4()end)a.btn(8,384,464,64,c(false,'Stay in town (cancel trip)'),function()k.leaveCallback=nil;a.screen='place'end)end
function k.workShift(cy)
local i=k.current;local b=a.person
if not i or not b then return 0,false end
if i.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(i.leaveUntil or 0)and m.S(a.hero)~=i.cid then
return 0,nil
end
local f=m.Cities()[i.cid]if not f or f.ghost or m.S(a.hero)~=i.cid then
k.quit()return 0,c(false,'Dismissed for absence (left employer town)')end
i.lastShiftDay=a.elapsed
if((b.chronic or 0)>0 or x.trait(b,'lungs'))and i.load==3 and a.rollHero(100)<=10 then
b.illness=t(b.illness or 0,1)return 0,c(false,'Dust triggered a coughing fit — shift interrupted!')end
local br=(i.load==1 and 3 or i.load==2 and 5 or 7)+(cy=='hard'and 2 or 0)local bX=br*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(i)or 0)
if x.trait(b,'lame')and i.load>=2 then bX=bX+6 end
if b.energy-bX<o.cfg.energyStop then
return 0,c(false,'Exhausted — shift stopped for rest!')end
b.energy=t(0,b.energy-bX)b.stress=F((b.stress or 0)+(cy=='hard'and 12 or 6)+((i.tier or 1)>=3 and 2 or 0),0,100)
local eJ=(b.stress or 0)>=o.cfg.burnoutStress and 0.5 or(cy=='mentor'and 1.5 or 1.0)local bH=i.craftId or 3
local fB=a.Items and((bH<=7 and a.Items.hasItem(5))or(bH==6 and a.Items.hasItem(6)))and 1 or 0
local db=x.craftLevel(b,bH)local Y=t(1,y(2*eJ))+fB
if db>=40 and a.rollHero(100)>(db>=70 and 30 or 55)then Y=0 end
x.gainCraft(b,bH,Y)i.weeklyPay=k.effectivePay(b,i.basePay or i.weeklyPay,i.craftId or 3)i.shiftsDone=(i.shiftsDone or 0)+1
if(i.craftId==15 or i.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(i.cid,i.roleId==23 and 2 or 1)end
a.hour=I(22,(a.hour or 8)+8)local df=a.elapsed or 0
if a.weekday()==3 and not k.pendingEvent and(df-(k.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
k.lastEventDay=df
local bM=t(5,y(i.weeklyPay*0.16))
local bQ=t(2,y(bM*0.5))local bb=(((k.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
k.lastEventIdx=bb
if bb==1 then
k.pendingEvent={title=c(false,'Urgent Order on Shift'),desc=c(false,
'A rush order arrived. Boss offers +$'..bM..' for evening overtime, which conflicts with evening study.'),opts={{c(false,'Work late (+$'..bM..', +7 stress)'),function()
o.tx(function()b.cash=b.cash+bM;b.energy=t(0,b.energy-br*2);a.hour=20
b.stress=F((b.stress or 0)+7,0,100);b.hasRec=true;k.pendingEvent=nil
end)end},{c(false,'Help 1h (+$'..bQ..', keep evening)'),function()
o.tx(function()b.cash=b.cash+bQ;b.energy=t(0,b.energy-br)b.stress=F((b.stress or 0)+3,0,100);k.pendingEvent=nil
end)end},{c(false,'Decline & leave on time'),function()o.tx(function()k.pendingEvent=nil end)
end},}}elseif bb==2 then
k.pendingEvent={title=c(false,'Mentoring a Newcomer'),desc=c(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{c(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()o.tx(function()x.gainCraft(b,i.craftId or 3,4);b.hasRec=true
b.stress=F((b.stress or 0)+5,0,100);k.pendingEvent=nil
end)
end},{c(false,'Show basics (+2 skill)'),function()o.tx(function()x.gainCraft(b,i.craftId or 3,2);k.pendingEvent=nil end)end},{c(false,'Focus on own quota'),function()o.tx(function()k.pendingEvent=nil end)
end},}}elseif bb==3 then
local b7=t(4,y(i.weeklyPay*0.12))k.pendingEvent={title=c(false,'Batch Defect / Audit Glitch'),desc=c(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..b7..' shift fine.'),opts={{c(false,'Fix it yourself (-14 en, +3 skill, +$'..bQ..')'),function()
o.tx(function()b.energy=t(0,b.energy-14);b.cash=b.cash+bQ
x.gainCraft(b,i.craftId or 3,3);k.pendingEvent=nil
end)end},{c(false,'Report formally (+4 stress)'),function()o.tx(function()b.stress=F((b.stress or 0)+4,0,100);k.pendingEvent=nil end)
end},{c(false,'Hope nobody notices (risk -$'..b7..')'),function()o.tx(function()if a.rollHero(100)<=55 then b.cash=t(0,b.cash-b7)end
k.pendingEvent=nil
end)end},}}elseif bb>=5 then
local function ai(f)
return function()o.tx(function()b.cash=t(0,b.cash+(f.cash or 0));b.energy=F(b.energy+(f.en or 0),0,100)b.stress=F((b.stress or 0)+(f.st or 0),0,100);b.mood=F((b.mood or 60)+(f.mood or 0),0,100)b.health=F(b.health+(f.hp or 0),1,100)if f.skill then x.gainCraft(b,i.craftId or 3,f.skill)end
if f.rec then b.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(i.cid,f.fame)end
if f.trust then for H,B in ipairs(ar.contacts)do if B.cid==i.cid then B.trust=F((B.trust or 20)+f.trust,0,100)end end end
k.pendingEvent=nil
end)end
end
local eO=i.load>=2
local dQ={[5]={c(false,'Late wages'),c(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{c(false,'Go with them (+6 stress, +6 trust)'),ai{st=6,trust=6,cash=3}},
{c(false,'Settle your own quietly (+$4)'),ai{cash=4,trust=-3}},{c(false,'Wait in silence (+3 stress)'),ai{st=3}}},[6]={eO and c(false,'A coworker is hurt')or c(false,'A colleague is ill'),c(false,'The person next to you cannot work, but the shift must be finished.'),
{c(false,'Work for two (-16 en, recommendation)'),ai{en=-16,rec=true,trust=5}},{c(false,'Help and call a medic (-6 en, +4 trust)'),ai{en=-6,trust=4}},{c(false,'Do only your part (-4 trust)'),ai{trust=-4}}},
[7]={c(false,'Town inspection'),c(false,'An inspector asks how things are run here. The boss is watching you.'),{c(false,'Tell the truth (+6 fame, +8 stress)'),ai{fame=6,st=8}},
{c(false,'Stay vague (+2 stress)'),ai{st=2}},{c(false,'Praise the boss (+$5, -3 trust)'),ai{cash=5,trust=-3}}},[8]={c(false,'A staff party'),c(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{c(false,'Stay to the end (-$3, -10 en, -12 stress)'),ai{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c(false,'Drop in for an hour (-$3, -5 stress)'),ai{cash=-3,st=-5,trust=2}},
{c(false,'Go home to sleep (+6 en)'),ai{en=6,trust=-1}}},[9]={c(false,'New equipment'),c(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{c(false,'Figure it out (-12 en, +5 skill)'),ai{en=-12,skill=5}},{c(false,'Learn together (-5 en, +2 skill)'),ai{en=-5,skill=2,trust=2}},{c(false,'Keep to the old way'),ai{}}},
}local aJ=dQ[bb]k.pendingEvent={title=aJ[1],desc=aJ[2],opts={aJ[3],aJ[4],aJ[5]}}else
k.pendingEvent={title=c(false,'Efficiency Idea at Work'),desc=c(false,
'You spotted a way to streamline work at '..i.employer..'. Drafting it raises your base pay!'),opts={{c(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()o.tx(function()b.energy=t(0,b.energy-12)
if(i.raises or 0)<3 then i.basePay=(i.basePay or i.weeklyPay)+3;i.raises=(i.raises or 0)+1 end
i.weeklyPay=k.effectivePay(b,i.basePay,i.craftId or 3)a.log(c(false,'Career'),c(false,'Pay raised to $'..i.weeklyPay..'/wk!'))
k.pendingEvent=nil
end)end},{c(false,'Share with coworkers (+trust)'),function()o.tx(function()b.mood=F((b.mood or 60)+8,0,100)for H,B in ipairs(ar.contacts)do if B.cid==i.cid then B.trust=F((B.trust or 20)+6,0,100)end end
k.pendingEvent=nil
end)end},{c(false,'Keep quiet (save energy)'),function()o.tx(function()k.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function k.closePayWeek(l)local i=k.current;local b=a.person
if not i or not b then return 0 end
local ba=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local b6=i.shiftsDone or 0
local U=y(i.weeklyPay*I(6,b6)/5*ba)if U>0 and a.EduLaw and a.EduLaw.garnish then U=U-a.EduLaw.garnish(U)end
U=t(0,U-(i.owed or 0));i.owed=nil
b.cash=b.cash+U
i.shiftsDone=0
if b6==0 then
if(a.elapsed or 0)-(i.hireDay or 0)>=6 and(a.elapsed or 0)>(i.leaveUntil or 0)then
i.idle=(i.idle or 0)+1
if i.idle>=2 then
a.log(c(false,'Job'),c(false,'Dismissed for absence: '..i.employer..'.'))
if l then l.stopReason=c(false,'Dismissed: two weeks without a single shift.')end
k.quit()end
end
return U
end
i.idle=0
if b6<3 then return U end
i.weeksWorked=(i.weeksWorked or 0)+1
b.weeksExp=(b.weeksExp or 0)+1
if i.weeksWorked%4==0 then b.hasRec=true end
if b.stats then
local v=i.load==3 and 1 or i.load==2 and 2 or((i.craftId or 0)==16 or(i.craftId or 0)==15)and 5 or x.brainy(i.craftId)and 4 or 3
local a5=b.stats[v]or 5
a.Odds.xp(3);a.Odds.grow(v,a5<5 and 16 or a5<7 and 8 or 4)end
if i.weeksWorked==4 then
ar.addContact(c(false,'Supervisor ')..S.mayor({originId=i.cid+3}),i.employer,i.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(i,l)end
return U
end
local function eo()local d=m.S(a.hero);local f=m.city(a.hero);local b=a.person
if not d or not f then a.screen='place';return end
local ah=S.econState and S.econState(f)or{id='stable',tag=c(false,'Stable')}a.header(c(false,'Jobs'),m.title(f)..' · '..ah.tag)a.tabs({c(false,'Trades'),c(false,'Offices'),c(false,'Town Hall'),c(false,'Region')})
local a4=a.filter or 1
if a4==4 then
a.bold(16,208,c(false,'From the papers: who is hiring now'),448,18)local av=k.findRegionalLeads(d,nil)if#av==0 then
a.wrap(c(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local A,Z=a.pager(716,I(#av,15),5)for ak=A,Z do
local ae=av[ak];local h=236+(ak-A)*95
local fD=ae.hasUni and c(false,' · Uni')or''a.card(8,h,464,88)a.bold(16,h+7,m.title(ae.city)..' ['..ae.econTag..'] · ~'..ae.distKm..c(false,' km')..fD,322,17)
a.text(16,h+34,ae.sample.title..' · $'..ae.sample.weeklyPay..c(false,'/wk'),322,16)a.text(16,h+58,ae.sample.employer..c(false,' · openings: ')..ae.count,322,16)a.btn(338,h+18,124,52,c(false,'Travel >'),function()a.sel=ae.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if k.current then
local i=k.current
local ec=x.craftLevel(b,i.craftId or 3)local eb=x.craftWageBonusPct(b,i.craftId or 3)local bx=k.findPromotion()a.card(8,204,464,88)a.bold(16,208,(i.posTitle or b.jobTitle or c(false,'Job'))..' · '..k.tierLabel(i.tier or 1),320,16)
a.text(16,232,i.employer..' · $'..i.weeklyPay..' (+'..eb..'%)',320,16)local bV,cb=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(i)and a.Hands.take
if bV then a.btn(8,296,cb and 228 or 464,46,a.Runs.cur and c(false,'Your run')or bV=='call'and c(false,'Calls')or c(false,'Runs'),a.go('run'))end
if cb then a.btn(bV and 244 or 8,296,bV and 228 or 464,46,a.Hands.ready()and c(false,'A hard task')or c(false,'A hard task: later'),cb)end
a.text(16,256,x.craftName(i.craftId)..': '..ec..'/100 · '..c(false,'Shifts ')..i.shiftsDone..'/5',320,15)
if bx then
a.btn(334,206,130,40,c(false,'Promotion'),function()a.confirm(c(false,'Take the promotion?'),bx.title..' · $'..bx.weeklyPay..c(false,'/wk. You earn $')..i.weeklyPay..'.',function()local G,N=k.apply(bx);a.err=not G and N or nil
end,c(false,'Accept'))end)end
a.btn(334,bx and 248 or 226,130,40,c(false,'Resign'),function()a.confirm(c(false,'Resign?'),i.employer..'. '..c(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
o.tx(function()k.quit()end)end,c(false,'Resign'))end)end
local at=k.listVacancies(d,a4)local cv=k.current and 350 or 204
local fd=aa((712-cv)/80)local cZ,eT=a.pager(716,#at,fd)local e9=a.pageMax
local ex={'Грамота','Школа','Колледж','ВУЗ'}
local ey={'Basic','School','College','Univ.'}for v=cZ,eT do
local j=at[v]if j then
local h=cv+(v-cZ)*80
a.card(8,h,464,74)local d_=(j.bonusPct or 0)>0 and(' (+'..j.bonusPct..'%)')or''local eA=(a.ru and ex or ey)[j.reqEdu or 1]
a.bold(16,h+6,j.title..' · $'..j.weeklyPay..c(false,'/wk')..d_,322,17)local eU=j.load==3 and c(false,'heavy')or j.load==2 and c(false,'on your feet')or c(false,'desk')a.text(16,h+29,j.employer..' · '..eU,322,16)a.text(16,h+50,c(false,'needs: ')..eA..' · '..x.craftName(j.craftId),322,16)
a.btn(340,h+12,122,50,c(false,'Apply'),function()local G,P=k.apply(j)a.err=not G and P or nil
end)end
end
if e9>1 then
elseif#at<=1 then
local aq=cv+(#at*80)+8
if#at==0 then
a.wrap(c(false,
'No local openings in this category ('..ah.tag..'). Regional newspaper job ads nearby:'),aq,444,20)aq=aq+70
else
a.bold(16,aq,c(false,'Newspaper ads — booming neighbor towns:'),448,16)aq=aq+26
end
local av=k.findRegionalLeads(d,a4)for ak=1,I(2,#av)do
local ae=av[ak]if aq+76<=712 then
a.card(8,aq,464,72)a.bold(16,aq+6,m.title(ae.city)..' ['..ae.econTag..'] · ~'..ae.distKm..c(false,' km'),320,16)a.text(16,aq+34,ae.sample.title..' · $'..ae.sample.weeklyPay..c(false,'/wk'),320,15)
a.btn(336,aq+11,126,50,c(false,'Go >'),function()a.sel=ae.hex;a.screen='trip'end)aq=aq+78
end
end
end
a.bottom(a.go('place'))end
function k.pack()local i=k.current
if not i then return''end
return table.concat({i.cid,i.roleId,bK(i.employer),i.weeklyPay,i.hireDay,i.shiftsDone,
i.weeksWorked,i.load,i.craftId or 3,i.basePay or i.weeklyPay,bK(i.posTitle or''),i.tier or 1,i.leaveUntil or 0},':')end
function k.unpack(W)k.current=nil;k.pendingEvent=nil;k.leaveCallback=nil
if not W or W==''then return end
local b={}for D in(W..':'):gmatch('([^:]*):')do b[#b+1]=D end
if#b>=8 and b[1]~=''then
local dv=tonumber(b[2])or 1
local u=bk[dv]or bk[1]local dl=(b[11]and b[11]~='')and bY(b[11])or c(u[4],u[5])k.current={cid=tonumber(b[1]),roleId=dv,employer=bY(b[3]),weeklyPay=tonumber(b[4]),hireDay=tonumber(b[5]),shiftsDone=tonumber(b[6]),
weeksWorked=tonumber(b[7]),load=tonumber(b[8]),craftId=tonumber(b[9])or u[10]or 3,basePay=tonumber(b[10])or tonumber(b[4]),posTitle=dl,tier=tonumber(b[12])or u[3]or 1,leaveUntil=tonumber(b[13])or 0,}if a.person then
a.person.job=k.current.roleId
a.person.jobTitle=dl..' · '..k.current.employer
end
end
end
a.Jobs=k
o.reg('jobs_career',{workShift=k.workShift,closePayWeek=k.closePayWeek,quit=k.quit,guardLeaveTown=k.guardLeaveTown,pack=k.pack,extra=function()local i=k.current or{}
return{ed=k.lastEventDay,ei=k.lastEventIdx,sd=i.lastShiftDay,idle=i.idle,raises=i.raises,ow=i.owed}end,setExtra=function(D)k.lastEventDay,k.lastEventIdx=D.ed or-30,D.ei or 0
if k.current then k.current.lastShiftDay,k.current.idle,k.current.raises=D.sd,D.idle or 0,D.raises or 0;k.current.owed=D.ow end
end,unpack=k.unpack,deal_cards=function(ao)if k.current then
ao[#ao+1]={(k.current.posTitle or c(false,'Job'))..': $'..k.current.weeklyPay..c(false,'/wk (')..k.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=eo,job_leave=en},
})
end
do
local a=o.V
local aa,I,t,y,F=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,bK,bY,as=a.L,a.esc,a.unesc,a.roll
local m,S,ar,x,ay=a.World,a.Civic,a.Know,a.Hero,a.Store
local p={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function dw(aV)local E=0
for r=1,6 do
local bv=m.near(aV,r)local u=bv and m.road(aV,bv)if u then
local ds=type(u)=='number'and m.Roads()[u]or type(u)=='table'and u or nil
local cQ=ds and(tonumber(ds[3])or 1)or 1
if cQ>E then E=cQ end
end
end
return E
end
local function cs(aj,a_,L,a9)local eI,fu=a.hero,a.elapsed*24+(a.hour or 8)local G,l=a.Week.travel(aj,a_)if not G then return false end
a.hero,a.sel,a.center=L,L,L
if a.Items then a.Items.onHexEnter(L)end
p.syncHere()m.updateRoutes()local d=m.S(L)if d then ar.onArrive(d);if ay then ay.swapActiveTown(d)end;a.screen='place'else a.screen='map'end
if l and l.stopReason then a.err=l.stopReason end
if a.Trip then a.Trip.met(aj)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(aj)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(a9,eI,L,fu)end
return true
end
p.ride=cs
local function eS(aV)if m.W(aV)~=nil then return true end
for r=1,6 do
local bv=m.near(aV,r)if bv and m.W(bv)~=nil then return true end
end
return false
end
function p.syncHere()local eL=a.Items and a.Items.hasItem(8)or false
local c2=false
local cI=false
if p.activeVid>0 then
local j=p.getVehicle(p.activeVid)
if not j or j.hex~=a.hero then p.activeVid=0 end
end
for H,j in ipairs(p.vehicles)do
if j.hex==a.hero then
if p.activeVid==0 and j.cond>0 then p.activeVid=j.id end
if j.kind=='boat'and j.cond>0 then c2=true end
if j.id==p.activeVid and j.cond>0 then
if j.kind=='car'and(j.fuel or 0)>0 then cI=true end
end
end
end
a.boat=eL or c2
a.car=cI
end
function p.getVehicle(bj)for H,j in ipairs(p.vehicles)do if j.id==bj then return j end end
return nil
end
function p.vehiclesAt(aV)
local J={}for H,j in ipairs(p.vehicles)do if j.hex==aV then J[#J+1]=j end end
return J
end
function p.cargoBonus()local j=p.getVehicle(p.activeVid)if not j or j.hex~=a.hero or j.cond<=0 then return 0,0 end
if p.spec and j.m then local Q=p.spec(j);return Q[11],Q[12]end
if j.kind=='car'then return 120,180 end
if j.kind=='cart'then return 60,90 end
if j.kind=='boat'then return 50,80 end
return 0,0
end
function p.buyVehicle(az,bi)local d=m.S(a.hero);local f=m.city(a.hero);local b=a.person
if not d or not f or f.ghost or not b then return false,c(false,'Unavailable')end
if az=='car'then
if not bi and a.year<1930 then return false,c(false,'Auto dealerships open in 1930')end
if bi and a.year<1922 then return false,c(false,'No used cars in this era yet')end
if not bi and f.class<2 then return false,c(false,'Need a larger town')end
end
local am=az=='cart'and 38 or az=='boat'and 46 or(bi and 145 or 320)if b.cash<am then return false,c(false,'Need ')..a.dollars(am)end
return o.tx(function()b.cash=b.cash-am
local bj=1
for H,j in ipairs(p.vehicles)do bj=t(bj,j.id+1)end
p.vehicles[#p.vehicles+1]={id=bj,kind=az,hex=a.hero,cond=bi and 5 or 9,fuel=az=='car'and(bi and 8 or 20)or 0,}p.activeVid=bj
p.syncHere()return true
end)end
function p.refuelOrRepair(j)local b=a.person
if not j or not b then return false end
local bh=p.tank and p.tank(j)or 20
if j.kind=='car'and(j.fuel or 0)<bh then
if b.cash<5 then return false,c(false,'Need $5 for fuel')end
return o.tx(function()b.cash=b.cash-5;j.fuel=bh;p.syncHere();return true end)end
if j.cond<9 then
local c4=a.Items and a.Items.hasItem(9)local R=c4 and 0 or p.fixCost and p.fixCost(j)or 14
if b.cash<R then return false,c(false,'Need parts or $')..R end
return o.tx(function()if c4 then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else b.cash=b.cash-R end
j.cond=I(10,j.cond+4)p.syncHere()return true
end)end
return false
end
function p.driveTo(L)return a.Way.start('ride',L)end
p.roadClass,p.shore=dw,eS
function p.listTickets(aT,aF)
local aC,aO=m.Cities()[aT],m.Cities()[aF]if not aC or not aO or aC.ghost or aO.ghost or aT==aF then return{}end
local fJ,fL=m.xy(aC.cells[1]);local fK,fM=m.xy(aO.cells[1])local aI=t(1,math.abs(fJ-fK)+math.abs(fL-fM))local J={}if aC.roadNet and aC.roadNet==aO.roadNet and aI<=45 then
local bz=as(aT*13+aF,(a.elapsed or 0)+101,6)-1
local bt=t(2,y(aI*(a.year>=1955 and 0.45 or 0.75)))local cn=bt>10
local bs=t(3,y(aI*0.45))+(cn and 4 or 0)J[#J+1]={mode='bus',tag=cn and c(false,'With overnight')or c(false,'Cheaper'),
title=c(false,'Coach line'),fare=bs,hours=bt,overnight=cn,seats=bz,toCid=aF}end
if aC.railNet and aC.railNet==aO.railNet then
local eH=not aC.station or not aO.station
if eH then
J[#J+1]={mode='freight',tag=c(false,'Freight spur'),
title=c(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=aF}else
local bz=as(aT*19+aF,(a.elapsed or 0)+202,8)local bt=t(1,y(aI*(a.year>=1955 and 0.28 or 0.40)))local bs=t(5,y(aI*0.70))
J[#J+1]={mode='rail',tag=c(false,'Fastest overland'),title=c(false,'Passenger train'),fare=bs,hours=bt,overnight=bt>12,seats=bz,toCid=aF}end
end
if a.year>=1938 and aC.class>=3 and aO.class>=3 and aI>=10 then
local bz=as(aT*29+aF,(a.elapsed or 0)+303,5)-1
local bs=t(18,y(aI*1.65))J[#J+1]={mode='air',tag=c(false,'Fastest'),title=c(false,'Regional flight'),fare=bs,hours=t(1,y(aI*0.12)),overnight=false,seats=bz,toCid=aF
}end
return J
end
function p.buyTicket(K)local b=a.person
if not K or K.seats<=0 then return false,c(false,'Sold out for today')end
if b.cash<K.fare then return false,c(false,'Not enough cash for ticket')end
return o.tx(function()
b.cash=b.cash-K.fare
local d5=as(K.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if K.mode=='air'and d5<=10 then
b.cash=b.cash+K.fare
a.Week.travel(1)return false,c(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local ej=m.Cities()[K.toCid]b.energy=t(0,b.energy-I(16,t(2,K.hours)))cs(K.hours,'ride',ej.cells[1],K.mode)return true
end)end
function p.checkHitchhike()
local dx=dw(a.hero)if dx<=0 and not m.city(a.hero)then
return false,c(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,c(false,'Nobody drives at night. Find a place to sleep.')end
local c8=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if p.hitchKey==c8 then
return p.hitchRes.ok,p.hitchRes.msg,p.hitchRes.destHex
end
local b=a.person
local eC=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local fg=dx*10
local d7=((b.stats and b.stats[5]or 5)-5)*4
local d0=x.curVolume(b)>35 and-18 or 0
local d9=F(eC+fg+d7+d0,5,85)local u=as(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local G=u<=d9
local L=nil
if G then
local aU,aE=m.city(a.hero),{}for d,B in ipairs(m.Cities())do
if not B.ghost and d~=m.S(a.hero)and(not aU or aU.roadNet==B.roadNet)then
local cx=m.routeSteps(B.cells[1])if cx and cx>=2 and cx<=10 then aE[#aE+1]=B.cells[1]end
end
end
for H,q in ipairs(aE)do if q==a.sel then L=q end end
L=L or aE[as(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),t(1,#aE))]if not L then G=false end
end
local P=G and(c(false,'Driver offered a lift to ')..m.shortPlace(L))
or c(false,'No one stopped this hour (wait 1h to try again).')p.hitchKey=c8
p.hitchRes={ok=G,msg=P,destHex=L}return G,P,L
end
local function c0(L,bP)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(L,bP)else bP()end
end
local function er()local b=a.person;local d=m.S(a.hero);local f=m.city(a.hero)p.syncHere()a.header(c(false,'Travel'),m.shortPlace(a.hero))
a.tabs({c(false,'Tickets'),c(false,'Vehicles'),c(false,'Hitchhike')})if a.filter==1 then
local a7=m.S(a.sel)if not d then
a.wrap(c(false,'Ticket offices are only in settlements.'),216,444,26)elseif not a7 or a7==d then
a.bold(16,210,c(false,'Where you can go from here:'),448,19)local aZ={}for s,B in ipairs(m.Cities())do
if s~=d and not B.ghost then
local E
for H,K in ipairs(p.listTickets(d,s))do if K.seats>=0 and(not E or K.fare<E.fare)then E=K end end
if E then aZ[#aZ+1]={B,E}end
end
end
table.sort(aZ,function(D,h)return D[2].fare<h[2].fare end)if#aZ==0 then a.wrap(c(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local A,Z=a.pager(716,#aZ,7)for v=A,Z do
local B,K=aZ[v][1],aZ[v][2]local h=242+(v-A)*67
a.card(8,h,464,62,function()a.sel=B.cells[1];a.page=1 end)a.bold(16,h+7,m.title(B),330,20)a.text(16,h+35,K.title..' · ~'..K.hours..c(false,' h')..' · '..m.title(m.Countries()[B.country]),340,16)
a.bold(366,h+18,c(false,'from $')..K.fare,96,20,true)end
else
a.bold(16,212,c(false,'To ')..m.title(m.Cities()[a7]),290,21)a.btn(320,206,152,42,c(false,'Other towns'),function()a.sel=a.hero end)local da=p.listTickets(d,a7)
if#da==0 then
a.wrap(c(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for ak,K in ipairs(da)do
local h=258+(ak-1)*96
a.card(8,h,464,88)a.bold(16,h+8,K.title,316,20)if K.seats<0 then
a.text(16,h+42,c(false,'No passenger service'),316,18)else
a.text(16,h+36,'$'..K.fare..' · '..c(false,'takes ')..K.hours..c(false,' h')..(K.overnight and c(false,', overnight')or''),316,18)
a.text(16,h+60,K.seats>0 and(c(false,'seats left: ')..K.seats)or c(false,'sold out today'),316,17)if K.seats>0 then
a.btn(334,h+16,128,56,c(false,'Buy'),function()c0(m.Cities()[K.toCid].cells[1],function()local G,P=p.buyTicket(K)
if not G then a.err=P end
end)end)end
end
end
end
elseif a.filter==2 then
local aU=p.vehiclesAt(a.hero)local h=208
local A,Z=a.pager(716,#aU,2)for ak=A,Z do
local j=aU[ak]local bh=p.tank(j)a.card(8,h,464,162)a.bold(16,h+7,p.name(j)..(j.id==p.activeVid and c(false,' · in use')or''),448,20)
a.text(16,h+33,c(false,'condition ')..j.cond..'/10'..(j.kind=='car'and(c(false,' · fuel ')..j.fuel..'/'..bh)or'')..c(false,' · cargo +')..p.spec(j)[11]..c(false,' kg'),448,17)local D,ad=14,h+56
local function bg(cg,bP)a.btn(D,ad,148,46,cg,bP);D=D+152;if D>400 then D,ad=14,ad+52 end end
if j.kind=='car'and j.fuel<bh then bg(c(false,'Fuel $5'),function()p.activeVid=j.id;local G,N=p.refuelOrRepair(j);a.err=not G and N or nil end)end
if j.cond<9 then
if d then bg(c(false,'Garage $')..p.fixCost(j),function()a.Fix.service(j)end)end
if j.kind=='boat'or not d then if a.Items.hasItem(9)and(j.kind~='car'or j.fuel>=bh)then bg(c(false,'From parts'),function()local G,N=p.refuelOrRepair(j);a.err=not G and N or nil end)end end
if j.kind~='boat'then bg(c(false,'Yourself · 2 h'),function()a.Fix.garage(j)end)end
end
if j.id~=p.activeVid then bg(c(false,'Use it'),function()o.tx(function()p.activeVid=j.id;p.syncHere();m.updateRoutes()end)end)end
if d then
bg(c(false,'Sell $')..p.value(j),function()a.confirm(c(false,'Sell: ')..p.name(j)..'?',c(false,'You will get ')..a.dollars(p.value(j))..'.',function()a.Market.sellVehicle(j)end,c(false,'Sell'))
end)end
h=h+170
end
if#aU==0 then h=a.wrap(c(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if d and f and not f.ghost then
a.btn(8,574,464,62,c(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#p.vehicles>#aU then a.btn(8,644,464,62,c(false,'Where the rest is: my places'),a.go('spots'))end
else
local G,P,L=p.checkHitchhike()local h=a.wrap(P,216,444,26)if G and L then
a.btn(8,h+16,464,64,c(false,'Take the ride to ')..m.shortPlace(L),function()
c0(L,function()o.tx(function()x.gainCraft(b,8,0)cs(I(12,t(2,(m.routeSteps(L)or 3))),'ride',L,'lift')end)end)end)h=h+80
end
a.btn(8,h+16,464,64,c(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then b.energy=t(0,b.energy-3)end
end)end
a.bottom(a.go(d and'place'or'map'))end
function p.tripOptions(fN)p.syncHere()local j=p.getVehicle(p.activeVid)if j and j.hex==a.hero and j.cond>0 then
local bw=c(false,'Go by: ')..p.name(j)
a.btn(8,I(600,fN+8),464,62,bw,function()local dA=function()local G,N=p.driveTo(a.sel)if not G then a.err=N end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,dA)else dA()end
end)return true
end
end
function p.pack()
local cH={}for H,j in ipairs(p.vehicles)do
cH[#cH+1]=table.concat({j.id,j.kind,j.hex,j.cond,j.fuel or 0},':')end
return p.activeVid..'|'..table.concat(cH,',')..'|'end
function p.unpack(W)p.vehicles,p.activeVid={},0
if not W or W==''then return end
local dY,fG=W:match('^(%d+)|([^|]*)|(.*)$')p.activeVid=tonumber(dY)or 0
for aw in(fG or''):gmatch('[^,]+')do
local s,cf,cc,b5,eE=aw:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if s then
p.vehicles[#p.vehicles+1]={id=tonumber(s),kind=cf,hex=tonumber(cc),cond=tonumber(b5),fuel=tonumber(eE)}
end
end
p.syncHere()end
a.Transit=p
o.reg('transit',{syncHere=p.syncHere,cargoBonus=p.cargoBonus,tripOptions=p.tripOptions,pack=p.pack,unpack=p.unpack,screens={transit=er,},})
end
do
local a=o.V
local aa,I,t,y,F=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,as=a.L,a.roll
local m,S,ar,x=a.World,a.Civic,a.Know,a.Hero
local g={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function g.getFame(d)return(d and g.fame[d])or 0 end
function g.addFame(d,au)if not d then return 0 end
if(au or 1)>1 and a.Odds and a.Odds.has('name')then au=y(au*1.5)end
g.fame[d]=F((g.fame[d]or 0)+(au or 1),-100,100)return g.fame[d]end
function g.ensureCityGov(d)local f=m.Cities()[d]if not f then return 10,150,55 end
if not g.cityTax[d]then g.cityTax[d]=10 end
local dg=g.old[d]
if dg then
local v=g.base(d)/F(y((f.pop or 2000)/110)+(f.now or 0)*48,120,1260)g.old[d]=nil;g.treasury[d]=y(dg*v)local N=a.Mayor
if N and g.mayorCid==d and N.debt>0 and not N.debtWk then N.debt=y(N.debt*v);N.debtWk=t(1,y(N.debt/28))end
end
if not g.treasury[d]then g.treasury[d]=y(g.base(d)*3)end
if not g.approval[d]then g.approval[d]=F(f.support or 56,35,75)end
return g.cityTax[d],g.treasury[d],g.approval[d]
end
function g.changeApproval(d,au)g.ensureCityGov(d)g.approval[d]=F((g.approval[d]or 55)+au,0,100)return g.approval[d]end
g.YEAR=312
function g.flow(d)local f=m.Cities()[d]local dH=S.meanWeeklyWage(f)or 25
local dO=t(60,f.d and f.d.work or 0)local U=1.0*dO*dH
local dC=1.0*(f.turnover or 0)/g.YEAR
return{wage=dH,work=dO,pay=U,sales=dC,people=U*0.06,firms=I(dC*0.025,U*0.06),land=U*0.01}end
function g.base(d)local _=g.flow(d);return t(400,y(_.people+_.firms+_.land))end
function g.k(d)return t(6,160*(g.base(d)/80000)^0.85)end
function g.big(d,V)if V==0 then return 0 end
local j,Q=math.abs(V)*g.k(d),1
while j/Q>=100 do Q=Q*10 end
return y(j/Q)*Q*(V<0 and-1 or 1)end
function g.cityBudgetNumbers(d)
local f=m.Cities()[d]if not f or f.ghost then return 0,0,0 end
local aA=g.ensureCityGov(d)local b2=g.base(d)local dV=aA>14 and t(0.55,1.0-(aA-14)*0.06)or(aA<8 and 1.10 or 1.0)local be=y(b2*(aA/10.0)*dV)
local r=f.d or{care=5,clean=5,safe=5}local a0=y(b2*0.74+(r.care+r.clean+r.safe)*(b2*0.012))if a.Mayor then a0=a.Mayor.spending(d)end
local af=a.Town and a.Town.revenue(d)or 0
if af>0 then be=be+af else a0=a0-af end
return be,a0,(be-a0)end
function g.mayorSalary()if g.mayorCid<=0 then return 0 end
local f=m.Cities()[g.mayorCid]if not f or f.ghost then return 0 end
return t(40,y((S.meanWeeklyWage(f)or 25)*2.0))end
function g.pollSupport(d)
local b=a.person;local f=m.Cities()[d]if not b or not f then return 0,50 end
local bN=g.getFame(d)local ez=((b.edu or 1)-1)*5
local d8=(b.stats and b.stats[5]or 5)*2
local eK=aa(x.craftLevel(b,16)*0.28)local fa=(a.Past and a.Past.hero(b)or 0)-((b.traits and b.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or g.campPts or 0)
local b9=0
for H,B in ipairs(ar.contacts)do if B.cid==d and(B.trust or 0)>=50 then b9=b9+1 end end
local c5=F(y(bN*0.4+ez+d8+eK+I(5,b9)*3+fa),5,96)local c7=F(f.support or 52,42,74)
return y(c5*100/t(1,c5+c7)),c7
end
function g.giveSpeech(d)local b=a.person
if(a.elapsed or 0)==g.lastSpeechDay then
return false,c(false,'Already spoke today — try tomorrow!')
end
if b.energy<10 then return false,c(false,'Need 10 energy to speak')end
return o.tx(function()if not a.Week.spend(120)then return false,a.err end
g.lastSpeechDay=a.elapsed or 0
b.energy=t(0,b.energy-10)local Y=4+aa((b.stats and b.stats[5]or 5)*0.6)
x.gainCraft(b,16,2)local cl=g.addFame(d,Y)g.lastActionMsg=c(false,'Spoke at square! Fame: ')..cl..'/100.'a.log(c(false,'Politics'),g.lastActionMsg)return true
end)end
function g.runCampaignAds(d)
local b=a.person;local f=m.Cities()[d]local R=18+(f and f.class or 1)*8
if b.cash<R then return false,c(false,'Campaign costs ')..a.dollars(R)end
if(a.elapsed or 0)-g.lastAdsDay<3 then return false,c(false,'Leaflets are still up — next batch in a couple of days.')end
return o.tx(function()g.lastAdsDay=a.elapsed or 0
b.cash=b.cash-R
local cl=g.addFame(d,12)x.gainCraft(b,16,3)g.lastActionMsg=c(false,'Published campaign ads! Fame: ')..cl..'/100.'
a.log(c(false,'Politics'),g.lastActionMsg)return true
end)end
function g.runForMayor(d,b_)local b=a.person;local f=m.Cities()[d]if not b or not f or f.ghost then return false end
if(b.edu or 1)<2 then return false,c(false,'Need school certificate (2/4)')end
if not b_ and g.getFame(d)<25 then return false,c(false,'Need 25/100 town fame')end
if g.mayorCid>0 then return false,c(false,'You are already a mayor.')end
if not b_ and(a.elapsed or 0)-g.lastRunDay<182 then
return false,c(false,'Next election in ')..(182-(a.elapsed or 0)+g.lastRunDay)..c(false,' days')end
if not b_ and b.cash<25 then return false,c(false,'Registration fee $25')end
return o.tx(function()if not b_ then b.cash=b.cash-25 end
g.lastRunDay=a.elapsed or 0
local fm=g.pollSupport(d)local ft=as(d*43,(a.elapsed or 0)+811,11)-6
local bO=F(fm+ft,8,94)if bO>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
g.ensureCityGov(d)
g.mayorCid=d
g.termWeeksLeft=52
g.approval[d]=F(bO+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
b.jobTitle=c(false,'Mayor of ')..m.title(f)g.lastActionMsg=c(false,'ELECTED MAYOR ('..bO..'%)!')
a.log(c(false,'Election'),g.lastActionMsg)return true
else
g.addFame(d,5)g.lastActionMsg=c(false,'Got '..bO..'% (need 51%).')a.log(c(false,'Election'),g.lastActionMsg)
return false,g.lastActionMsg
end
end)end
function g.adjustTax(d,au)if g.mayorCid~=d then return false end
g.ensureCityGov(d)if g.lastDecree.tax==(a.elapsed or 0)then return false,c(false,'Taxes change at most once a day.')end
local dh=g.cityTax[d]local ck=F(dh+au,4,20)if ck==dh then return false end
return o.tx(function()g.cityTax[d]=ck
g.lastDecree.tax=a.elapsed or 0
local dX=au>0 and(-au*2)or(-au)g.changeApproval(d,dX)
g.lastActionMsg=c(false,'Local tax set to '..ck..'% (approval '..g.approval[d]..'%).')a.log(c(false,'Mayor'),g.lastActionMsg)return true
end)end
function g.mayorDecree(d,an)local f=m.Cities()[d]if g.mayorCid~=d or not f then return false end
local H,ab=g.ensureCityGov(d)local R=g.big(d,an=='care'and 220 or an=='edu'and 250 or 190)if ab<R then
return false,c(false,'City treasury lacks funds (need '..a.dollars(R)..', have '..a.dollars(ab)..')!')end
if(a.elapsed or 0)-(g.lastDecree[an]or-99)<14 then
return false,c(false,'Work is under way. Next order in two weeks.')end
return o.tx(function()g.treasury[d]=ab-R
g.lastDecree[an]=a.elapsed or 0
local A=g.acts[d]or{};g.acts[d]=A
local a5=A[an]and A[an][1]or 0
A[an]={I(4,a5+2),26}S.refresh()local r,cq=f.d,an=='care'and 5 or an=='clean'and 4 or an=='safe'and-2 or 6
g.changeApproval(d,cq)local fH=an=='care'and c(false,'Hospitals: care ')..r.care..'/10'
or an=='clean'and c(false,'Water and streets: ')..r.clean..'/10'or an=='safe'and c(false,'Patrols: safety ')..r.safe..'/10'or c(false,'Schools and university funded')g.lastActionMsg=fH..' · -'..a.dollars(R)..c(false,' treasury · approval ')..(cq>0 and'+'or'')..cq..'%'
a.log(c(false,'Mayor'),g.lastActionMsg)return true
end)end
local function ea(f,r)local d=f.id or 0
if d==0 then for ak,B in ipairs(m.Cities())do if B==f then d=ak;break end end end
local A=g.acts[d]if not A then return end
for H,v in ipairs({'care','clean','safe'})do
if A[v]then r[v]=F((r[v]or 5)+A[v][1],0,10)end
end
if A.care and f.services[3]then f.services[3].open=t(1,f.services[3].open)end
if A.safe and f.services[4]then f.services[4].open=t(1,f.services[4].open)end
if A.edu then for Q=1,2 do if f.services[Q]then f.services[Q].open=t(1,f.services[Q].open)end end end
end
local function dt(b,l,P,fv)g.mayorCid=0;b.jobTitle=nil
g.lastActionMsg=P
a.log(fv,P)if l then l.stopReason=P end
end
local function fr(b,l)local bm=false
for d,A in pairs(g.acts)do
for v,j in pairs(A)do
j[2]=j[2]-1
if j[2]<=0 then A[v]=nil;bm=true end
end
if not next(A)then g.acts[d]=nil end
end
local d=g.mayorCid
local f=d>0 and m.Cities()[d]if d>0 and(not f or f.ghost)then g.mayorCid=0;d=0 end
if d<=0 then if bm then S.refresh()end;return end
local aA,ab,X=g.ensureCityGov(d)local H,H,bT=g.cityBudgetNumbers(d)ab=ab+bT
if aA>=16 then X=X-5
elseif aA>=13 then X=X-2
elseif aA<=6 then X=X+2 end
if a.Mayor then
g.approval[d]=X
X=X+a.Mayor.week(b,d,l)if g.mayorCid~=d then return end
end
if ab<0 then
X=X-6
local A=g.acts[d]or{};g.acts[d]=A
A.clean={t(-4,(A.clean and A.clean[1]or 0)-1),12};bm=true
g.lastActionMsg=c(false,'Empty treasury ('..a.dollars(ab)..'): services go unpaid, cleanliness and approval drop.')
a.log(c(false,'Mayor'),g.lastActionMsg)else
local aQ=a.rollHero(100)if aQ<=8 then
local A=g.acts[d]or{};g.acts[d]=A
A.clean={t(-4,(A.clean and A.clean[1]or 0)-2),8};bm=true;X=X-4
g.lastActionMsg=c(false,'A sewer main burst: muddy streets, approval -4%.')
a.log(c(false,'Mayor'),g.lastActionMsg)elseif aQ>=92 then
local cW=g.big(d,130);ab=ab+cW;X=X+3
g.lastActionMsg=c(false,'The fair brought the treasury ')..a.dollars(cW)..c(false,', approval +3%.')
end
end
if bm then S.refresh()end
g.treasury[d],g.approval[d]=ab,F(y(X),0,100)if g.approval[d]<22 or ab<-g.base(d)then
g.treasury[d]=t(0,ab)dt(b,l,c(false,'The council voted no confidence: you are no longer mayor.'),c(false,'Impeached'))
return
end
local dB=g.mayorSalary()b.cash=b.cash+dB
if l then l.earned=(l.earned or 0)+dB end
b.weeksExp=(b.weeksExp or 0)+1
g.termWeeksLeft=t(0,g.termWeeksLeft-1)if g.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(b,d)
elseif g.termWeeksLeft==0 then
g.lastRunDay=-999
dt(b,l,c(false,'Your term as mayor is over. You may run again.'),c(false,'Mayor'))end
end
local function cT()
local d=m.S(a.hero);local f=m.city(a.hero);local b=a.person
if not d or not f or f.ghost then a.screen=d and'place'or'map';return end
local ce=(g.mayorCid==d)local bR=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16)
if ce and o.screens.mayor_office then a.screen='mayor_office';return end
local bN=g.getFame(d)local dk=g.pollSupport(d)a.header(ce and c(false,'Mayor office')or c(false,'Town Hall'),m.title(f))local h=72
if ce or bR then
local aA,ab,X=g.ensureCityGov(d)local be,a0,bT=g.cityBudgetNumbers(d)a.card(8,h,464,134)a.bold(16,h+8,c(false,'Treasury ')..a.dollars(ab)..c(false,' · weekly ')..(bT>=0 and'+'or'')..a.dollars(bT),444,20)
a.text(16,h+38,c(false,'taxes ')..a.dollars(be)..c(false,' · spending ')..a.dollars(a0)..c(false,' · tax rate ')..aA..'%',444,17)a.bar(h+64,c(false,'Approval'),X,100)a.text(16,h+104,c(false,'Care ')..f.d.care..c(false,' · Clean ')..f.d.clean..c(false,' · Safety ')..f.d.safe,444,17)
h=h+142
if g.lastActionMsg then h=a.wrap(g.lastActionMsg,h+2,444,22,3)+6 end
else
a.card(8,h,464,62)a.bold(16,h+8,c(false,'Mayor: ')..S.mayor(f),444,20)a.text(16,h+36,c(false,'Only staff and the mayor see the budget.'),444,16)
h=h+70
if g.lastActionMsg then h=a.wrap(g.lastActionMsg,h+2,444,22,3)+6 end
end
a.bar(h+4,bN<0 and c(false,'A bad name')or c(false,'Your fame'),math.abs(bN),100)a.bar(h+40,c(false,'Votes for you'),dk,100)
h=h+84
a.btn(8,h,464,58,c(false,'Speak in the square · 2 h, 10 energy'),function()local G,N=g.giveSpeech(d);a.err=not G and N or nil
end)a.btn(8,h+66,464,58,c(false,'Leaflets and press · $')..(18+f.class*8)..c(false,' · +12 fame'),function()
local G,N=g.runCampaignAds(d);a.err=not G and N or nil
end)local bl=a.Mayor and a.Mayor.camp
if bl and bl.cid==d then
a.bold(16,h+136,c(false,'You are a candidate. Days to the vote: ')..t(0,bl.day-(a.elapsed or 0)),448,20)
a.text(16,h+164,c(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,h+132,464,58,c(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(d)),function()
a.confirm(c(false,'Run for mayor?'),c(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..dk..c(false,'%, you need 51%. If you win, you leave your job.'),function()
local G,N=a.Mayor.nominate(d);a.err=not G and N or nil
end,c(false,'Run'))end)end
if not bR then a.btn(8,h+198,228,52,c(false,'Vacancies'),function()a.open('jobs',3)end)end
a.btn(bR and 8 or 244,h+198,bR and 464 or 228,52,c(false,'Give to the town'),function()a.Purse.go('gift')end)
if not(bl and bl.cid==d)then
local ad=h+256
a.bold(16,ad,c(false,'What a candidate needs'),448,18);ad=ad+25
for H,B in ipairs(a.Mayor.checks(d))do if ad<664 then a.text(16,ad,(B[2]and'+ 'or'- ')..B[1],448,17);ad=ad+22 end end
end
a.bottom(a.go('place'))
end
function g.pack()for d in pairs(g.old)do if m.Cities()[d]then g.ensureCityGov(d)end end
local b8,cG,cF,b1={},{},{},{}for d,j in pairs(g.fame)do if j~=0 then b8[#b8+1]=d..':'..j end end
for d,j in pairs(g.cityTax)do cG[#cG+1]=d..':'..j end
for d,j in pairs(g.treasury)do cF[#cF+1]=d..':'..j end
for d,j in pairs(g.approval)do b1[#b1+1]=d..':'..j end
return table.concat({g.mayorCid,g.termWeeksLeft,table.concat(b8,','),table.concat(cG,','),table.concat(cF,','),table.concat(b1,','),2
},'|')end
function g.unpack(W)g.fame,g.cityTax,g.treasury,g.approval={},{},{},{}g.mayorCid,g.termWeeksLeft,g.lastActionMsg=0,0,nil
g.acts,g.lastDecree,g.old={},{},{}
g.lastSpeechDay,g.lastAdsDay,g.lastRunDay=-9,-9,-999
if not W or W==''then return end
local b={}for D in(W..'|'):gmatch('([^|]*)|')do b[#b+1]=D end
g.mayorCid=tonumber(b[1])or 0
g.termWeeksLeft=tonumber(b[2])or 0
local function bS(fs,eu)
for aw in(fs or''):gmatch('[^,]+')do
local v,j=aw:match('^(%d+):([%-%d]+)$')if v then eu[tonumber(v)]=tonumber(j)end
end
end
bS(b[3],g.fame);bS(b[4],g.cityTax)bS(b[5],g.treasury);bS(b[6],g.approval)if b[7]~='2'then g.old,g.treasury=g.treasury,{}end
end
a.Politics=g
o.reg('politics',{getFame=g.getFame,addFame=g.addFame,changeApproval=g.changeApproval,mayorSalary=g.mayorSalary,runForMayor=g.runForMayor,week_end=fr,city_mod=ea,extra=function()
return{sp=g.lastSpeechDay,ad=g.lastAdsDay,run=g.lastRunDay,acts=g.acts,dec=g.lastDecree}end,setExtra=function(D)g.lastSpeechDay,g.lastAdsDay,g.lastRunDay=D.sp or-9,D.ad or-9,D.run or-999
g.acts,g.lastDecree=D.acts or{},D.dec or{}
if next(g.acts)and#m.Cities()>0 then S.refresh()end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(ao)if g.mayorCid>0 then
local d=g.mayorCid
local f=m.Cities()[d]local H,ab,X=g.ensureCityGov(d)
ao[#ao+1]={c(false,'Mayor ')..(f and m.title(f)or'?')..': '..c(false,'treas ')..a.dollars(ab)..' · '..X..'%',a.go('politics')}end
end,screens={mayor=cT,politics=cT},})
end
