local p=L17
do
local a=p.V
local X,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bu,bE=a.L,a.esc,a.unesc
local m,Z,aj,u,ak=a.World,a.Civic,a.Know,a.Hero,a.Store
local ai={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local dc={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local d={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}function d.catalog()return ai end
function d.def(x)return ai[x]end
function d.note(x)local R=dc[x];return R and c(R[1],R[2])or''end
function d.shiftRelief(f)return f and(f.load or 1)>=2 and d.hasItem(3)and 4 or 0 end
function d.bagWeight()
local bm=0
for x,aD in pairs(d.bag)do
local q=ai[x]if q and not q[9]and x~=1 and x~=2 and x~=7 then bm=bm+q[4]*aD end
end
return bm
end
function d.bagVolume()local j=0
for x,aD in pairs(d.bag)do
local q=ai[x]if q and not q[9]and x~=1 and x~=2 and x~=7 then j=j+q[5]*aD end
end
return j
end
function d.hasItem(x)local b=a.person
if x==1 then return(b and b.rations or 0)>0 end
if x==2 then return(b and b.meds or 0)>0 end
if x==7 then return b and b.tent==true end
return(d.bag[x]or 0)>0
end
function d.initTownState(g)local e=m.Cities()[g]
local v={cid=g,dirty=false,stock={},locker={},cash=e and(80+e.class*90)or 100}for J,q in ipairs(ai)do
if a.year>=q[7]then
local aF=(e and e.ghost)and 0 or(e and e.class==1 and q[8]>4 and q[8]~=7)and 0 or(3+(g+q[1])%6)v.stock[q[1]]=aF
end
end
return v
end
function d.packTownState(v)local b0,b1={},{}for w,j in pairs(v.stock or{})do b0[#b0+1]=w..':'..j end
for w,j in pairs(v.locker or{})do if j>0 then b1[#b1+1]=w..':'..j end end
return(v.cash or 100)..'|'..table.concat(b0,',')..'|'..table.concat(b1,',')end
function d.unpackTownState(g,T)
local v=d.initTownState(g)local cm,el,em=(T or''):match('^(%d+)|([^|]*)|(.*)$')if not cm then return v end
v.cash=tonumber(cm)or 100;v.stock={};v.locker={}for ax in el:gmatch('[^,]+')do local w,j=ax:match('^(%d+):(%d+)$');if w then v.stock[tonumber(w)]=tonumber(j)end end
for ax in em:gmatch('[^,]+')do local w,j=ax:match('^(%d+):(%d+)$');if w then v.locker[tonumber(w)]=tonumber(j)end end
return v
end
function d.localPrice(e,be)local aZ=1.0
if e and e.now>0 then
for J,bM in ipairs(e.items)do
if(bM==9 and be[8]==3)or(bM==10 and be[1]==2)or(bM==26 and be[1]==5)then
aZ=0.8
end
end
end
if a.Events and a.Events.priceMult then aZ=aZ*a.Events.priceMult(e,be[1])end
return s(1,y(be[6]*aZ))end
function d.buy(g,L,ca)local b=a.person;local q=ai[L]local e=m.Cities()[g]if not b or not q or not e or e.ghost or a.year<q[7]then return false,c(false,'Unavailable')end
local v=ak.swapActiveTown(g)if(v.stock[L]or 0)<=0 then return false,c(false,'Out of stock')end
local ac=d.localPrice(e,q)if b.cash<ac then return false,c(false,'Not enough money')end
if q[9]and q[9]<=(b.bagType or 0)then return false,c(false,'Your bag is already as good.')end
if L==7 and b.tent and not ca then return false,c(false,'You already have a tent.')end
if not ca and not q[9]then
if u.curWeight(b)+q[4]>u.maxWeight(b)then return false,c(false,'Too heavy (send to storage)')end
if u.curVolume(b)+q[5]>u.maxVolume(b)then return false,c(false,'Not enough bag volume')end
end
return p.tx(function()b.cash=b.cash-ac
v.stock[L]=v.stock[L]-1
v.cash=v.cash+ac
v.dirty=true
if ca then
v.locker[L]=(v.locker[L]or 0)+1
elseif q[9]then
b.bagType=s(b.bagType or 0,q[9])elseif L==1 then b.rations=(b.rations or 0)+1
elseif L==2 then b.meds=(b.meds or 0)+1
elseif L==7 then b.tent=true
else d.bag[L]=(d.bag[L]or 0)+1 end
aj.record(g,'item_'..L,'$'..ac,c(false,'shop'),true)return true
end)end
function d.sell(g,L)local b=a.person;local q=ai[L];local e=m.Cities()[g]if not b or not q or not e or e.ghost or not d.hasItem(L)then return false end
local v=ak.swapActiveTown(g)local bX=s(1,X(d.localPrice(e,q)*0.55))if(v.cash or 0)<bX then return false,c(false,'Shop out of cash')end
return p.tx(function()if L==1 then b.rations=b.rations-1
elseif L==2 then b.meds=b.meds-1
elseif L==7 then b.tent=false
else
d.bag[L]=d.bag[L]-1
if d.bag[L]<=0 then d.bag[L]=nil end
end
b.cash=b.cash+bX
v.cash=v.cash-bX
v.stock[L]=(v.stock[L]or 0)+1
v.dirty=true
return true
end)end
function d.weeklyRoomRent(e)
local cF=Z.monthlyRoomRent(e)if not cF then return nil end
return s(4,y(cF*7/30))end
function d.startLease(g,am)local b=a.person;local e=m.Cities()[g]if not b or not e or e.ghost then return false end
local aC=b.rentDebt or 0
if aC>0 and b.cash>=aC then p.tx(function()b.cash=b.cash-aC;b.rentDebt=0;a.lastMsg=c(false,'The old housing debt is paid: ')..a.dollars(aC);a.err=a.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,c(false,'Pay your housing debt first: ')..a.dollars(b.rentDebt)end
local bo=d.weeklyRoomRent(e)if not bo then return false end
local bG=am=='dorm'and s(3,y(bo*0.65))
or am=='apt'and y(bo*1.65)or bo
local aV=am=='dorm'and 0 or bG
if b.cash<aV then return false,c(false,'1-week deposit needed: ')..a.dollars(aV)end
return p.tx(function()if d.lease then d.terminateLease()end
b.cash=b.cash-aV
d.lease={cid=g,kind=am or'room',weekly=bG,monthly=bG*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=aV,nightsLived=0}b.housing='rent';b.homeCid=g
aj.record(g,'rent','$'..bG..c(false,'/wk'),c(false,'lease'),true)
return true
end)end
function d.accrueRentNight()local z=d.lease
if not z then return 0 end
local ay=z.weekly or s(4,y((z.monthly or 28)/4))z.weekly=ay
z.unpaidExact=(z.unpaidExact or 0.0)+(ay/7.0)z.nightsLived=(z.nightsLived or 0)+1
if z.nightsLived%7==0 then
return d.settleAccruedRent()end
return 0
end
function d.settleAccruedRent()local z=d.lease;local b=a.person
if not z or not b then return 0 end
local ba=y(z.unpaidExact-1e-9)if ba<=0 then return 0 end
z.unpaidExact=s(0.0,z.unpaidExact-ba)local cJ=I(b.cash,ba)
b.cash=b.cash-cJ
local a1=ba-cJ
if a1>0 then
local ct=I(z.deposit or 0,a1)z.deposit=(z.deposit or 0)-ct
a1=a1-ct
if a1>0 then b.rentDebt=(b.rentDebt or 0)+a1 end
end
return ba
end
function d.terminateLease()local z=d.lease;local b=a.person
if not z or not b then return 0 end
local cr=math.ceil((z.unpaidExact or 0)-1e-6)local at=(z.deposit or 0)-cr
if at>=0 then
b.cash=b.cash+at
else
local aC=-at
local S=I(b.cash,aC)b.cash=b.cash-S
if aC>S then b.rentDebt=(b.rentDebt or 0)+(aC-S)end
end
d.lease=nil
d.syncHousing()a.dirty=true
return cr
end
function d.onHexEnter(ef)local ee=m.S(ef)if d.lease and ee~=d.lease.cid and not(a.Trip and a.Trip.cur)and not(a.Runs and a.Runs.cur)then
local dl=d.terminateLease()
if ak then
ak.pushPagedEntry(a.logbook,'logPages','lg',a.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..dl)end
end
d.syncHousing()end
function d.syncHousing()local b=a.person
if not b then return end
local g=m.S(a.hero)local af=g and d.ownedHome[g]if a.Trip and a.Trip.hotel(g)then b.housing,b.homeCid='hotel',0
elseif d.lease and d.lease.cid==g then b.housing,b.homeCid='rent',g
elseif af and not af.tenant then b.housing,b.homeCid='own',g
elseif g and g==b.home and not b.noKin then b.housing,b.homeCid='relatives',g
else b.housing,b.homeCid='none',0 end
end
function d.homePrice(e)local ay=d.weeklyRoomRent(e)if not ay then return nil end
local W=Z.econState(e)return y(ay*144*(W.id=='boom'and 1.2 or W.id=='decline'and 0.7 or 1))
end
function d.buyHome(g)local b=a.person;local e=m.Cities()[g]if not b or not e or e.ghost or d.ownedHome[g]then return false end
local ac=d.homePrice(e)if not ac then return false,c(false,'No houses for sale here.')end
if b.cash<ac then return false,c(false,'The house costs ')..a.dollars(ac)end
return p.tx(function()if d.lease and d.lease.cid==g then d.terminateLease()end
b.cash=b.cash-ac
local cR=Z.monthlyRoomRent(e)or 40
d.ownedHome[g]={cond=8,upkeep=s(4,y(cR*0.18)),tenant=false,rentRate=cR}d.syncHousing()
a.log(c(false,'Home'),c(false,'Bought a house in '..m.title(e)..' for '..a.dollars(ac)..'.'))return true
end)end
function d.homeValue(g,o)o=o or d.ownedHome[g]local e=m.Cities()[g]
return o and X((d.homePrice(e)or 200)*(o.f or 1)*(0.3+0.05*o.cond))or 0
end
function d.repairCost(g,o)o=o or d.ownedHome[g];return s(4,X((d.homePrice(m.Cities()[g])or 300)*0.025*(o and o.f or 1)))end
d.flats={}function d.props(g)
local D={}if d.ownedHome[g]then D[1]=d.ownedHome[g]end
for J,o in ipairs(d.flats)do if o.cid==g then D[#D+1]=o end end
return D
end
function d.allProps()local D={}for g,o in pairs(d.ownedHome)do D[#D+1]={g,o}end
for J,o in ipairs(d.flats)do D[#D+1]={o.cid,o}end
return D
end
function d.addProp(g,o)if d.ownedHome[g]then o.cid=g;d.flats[#d.flats+1]=o else o.cid=nil;d.ownedHome[g]=o end
d.syncHousing()return o
end
function d.removeProp(g,o)if d.ownedHome[g]==o then
d.ownedHome[g]=nil
for w,aa in ipairs(d.flats)do if aa.cid==g then table.remove(d.flats,w);aa.cid=nil;d.ownedHome[g]=aa;break end end
else for w,aa in ipairs(d.flats)do if aa==o then table.remove(d.flats,w);break end end end
d.syncHousing()end
function d.moveInto(g,o)
local aq=d.ownedHome[g]if aq~=o then
for w,aa in ipairs(d.flats)do if aa==o then table.remove(d.flats,w);break end end
o.cid=nil;d.ownedHome[g]=o
if aq then aq.cid=g;d.flats[#d.flats+1]=aq end
end
o.tenant,o.mode=false,nil
if d.lease and d.lease.cid==g then d.terminateLease()end
d.syncHousing()end
function d.rentIncome(o,e,aY)aY=aY or o.mode
if aY=='rooms'or aY=='beds'then return a.Home.roomIncome(o,e)end
local bF=o.up or{}local w=(o.f or 1)*(0.5+0.06*o.cond)*(1+(bF.furn and 0.2 or 0)+(bF.pipes and 0.12 or 0)+(bF.power and 0.08 or 0)+(bF.stove and 0.05 or 0))
return s(1,X((d.weeklyRoomRent(e)or 6)*w+0.5))end
function d.week(b,l)for J,aB in ipairs(d.allProps())do
local g,o=aB[1],aB[2]local e=m.Cities()[g]b.cash=s(0,b.cash-s(1,y(o.upkeep/4)))if o.tenant and e and not e.ghost and o.cond>=3 then
local cz=d.rentIncome(o,e)b.cash=b.cash+cz
if l then l.earned=l.earned+cz end
end
o.wear=(o.wear or 0)+(not o.tenant and 1 or(o.mode=='beds'or o.mode=='rooms')and(a.Home.count(o,'dorm')>0 and 4 or 3)or 2)if o.wear>=14 then
o.wear=0;o.cond=s(1,o.cond-1)
if o.cond==4 then a.log(c(false,'Home'),c(false,'Needs repair: ')..(a.Market and a.Market.homeName(o)or c(false,'house'))..', '..m.title(e)..'.')end
if o.cond==2 and o.tenant then a.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local z=d.lease
if z and(b.rentDebt or 0)>0 then
if b.cash>0 then
local S=I(b.cash,b.rentDebt);b.cash=b.cash-S;b.rentDebt=b.rentDebt-S
end
if b.rentDebt>=2*(z.weekly or 8)then
d.terminateLease()a.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if l then l.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif l and b.rentDebt>0 then
l.stopReason=c(false,'The landlord demands unpaid rent: ')..a.dollars(b.rentDebt)
end
end
end
local function eE(v,x)local b,q=a.person,ai[x]if(x==7 and b.tent)then a.err=c(false,'You already have a tent.');return end
if u.curWeight(b)+q[4]>u.maxWeight(b)or u.curVolume(b)+q[5]>u.maxVolume(b)then
a.err=c(false,'Does not fit in your bag.');return
end
p.tx(function()v.locker[x]=(v.locker[x]or 1)-1;v.dirty=true
if v.locker[x]<=0 then v.locker[x]=nil end
if x==1 then b.rations=(b.rations or 0)+1
elseif x==2 then b.meds=(b.meds or 0)+1
elseif x==7 then b.tent=true
else d.bag[x]=(d.bag[x]or 0)+1 end
end)end
local function dI()local g=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not g or not e then a.screen='place';return end
local v=ak.swapActiveTown(g)a.header(c(false,'Shops'),c(false,'Bag ')..u.curWeight(b)..'/'..u.maxWeight(b)..c(false,' kg, ')..u.curVolume(b)..'/'..u.maxVolume(b)..c(false,' L  ·  shop cash $')..(v.cash or 0))
local aF={}for J,q in ipairs(ai)do
if a.year>=q[7]and((v.stock[q[1]]or 0)>0 or d.hasItem(q[1]))then aF[#aF+1]=q end
end
if#aF==0 then a.wrap(c(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local O,P=a.pager(630,#aF,6)for w=O,P do
local q=aF[w]local i=72+(w-O)*92
local cL=d.localPrice(e,q)local aD=v.stock[q[1]]or 0
local cv=d.hasItem(q[1])a.card(8,i,464,86)a.bold(16,i+5,c(q[2],q[3]),300,19)a.text(318,i+7,q[4]..c(false,' kg · ')..q[5]..c(false,' L'),146,16,true)
a.text(16,i+27,d.note(q[1]),440,16)a.text(16,i+56,aD..c(false,' left')..(cv and c(false,'  · owned')or''),124,16)if cv and not q[9]then
a.btn(144,i+44,114,40,c(false,'Sell $')..s(1,X(cL*0.55)),function()local C,N=d.sell(g,q[1]);a.err=not C and(N or c(false,'Not bought here.'))or nil
end)end
if aD>0 then
a.btn(260,i+44,98,40,c(false,'Store it'),function()local C,N=d.buy(g,q[1],true);a.err=C and c(false,'Bought and put in storage (Housing).')or N
end)a.btn(360,i+44,110,40,c(false,'Buy $')..cL,function()
local C,N=d.buy(g,q[1],false);a.err=not C and N or nil
end)end
end
a.bottom(a.go('place'))end
local function dE()local g=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not g or not e then a.screen='place';return end
d.syncHousing()
local az=d.weeklyRoomRent(e)or 8
local v=ak.swapActiveTown(g)local J,bk,a2=a.Week.shelterInfo(b)a.header(c(false,'Housing'),c(false,'Now: ')..bk..'  ·  +'..a2..c(false,' a night'))local bi=d.props(g)
a.tabs({c(false,'Where I live'),c(false,'My property')..(#bi>0 and' · '..#bi or''),c(false,'Storage')})local z=d.lease
local af=d.ownedHome[g]local i=208
if a.filter==1 then
if(b.rentDebt or 0)>0 then
a.btn(8,i,464,54,c(false,'Pay housing debt: $')..b.rentDebt,function()
if b.cash<=0 then a.err=c(false,'No money.');return end
p.tx(function()local G=I(b.cash,b.rentDebt);b.cash=b.cash-G;b.rentDebt=b.rentDebt-G end)end)i=i+62
end
if z and z.cid==g then
local ay=z.weekly or az
a.card(8,i,464,62)a.bold(16,i+6,(z.kind=='dorm'and c(false,'Dorm bed')or z.kind=='apt'and c(false,'Rented flat')or c(false,'Room'))..' · $'..ay..c(false,'/wk'),444,19)
a.text(16,i+34,c(false,'Due so far $')..math.ceil(z.unpaidExact-1e-6)..c(false,'  ·  deposit $')..(z.deposit or 0),444,17)i=i+70
a.btn(8,i,464,54,c(false,'Move out (settled by days)'),function()a.confirm(c(false,'Move out?'),c(false,'The lease ends and the deposit covers what is due.')..((af or g==b.home and not b.noKin)and''or c(false,' You will have no bed here.')),function()p.tx(d.terminateLease)end,c(false,'Move out'))
end)i=i+66
if af then a.wrap(c(false,'Meanwhile your own property can be let: see My property.'),i,444,23)end
else
if af and not af.tenant then
a.card(8,i,464,62,function()a.estate=af;a.screen='estate'end)
a.bold(16,i+6,c(false,'At home: ')..a.Market.homeName(af),420,19)a.text(16,i+34,c(false,'condition ')..af.cond..c(false,'/10 · tap to manage'),420,17)a.bold(446,i+18,'›',22,26)i=i+70
elseif b.housing=='relatives'then i=a.wrap(c(false,'You live with relatives, free. You may also rent.'),i,444,23)+8
elseif af then i=a.wrap(c(false,'Your own place is let. Rent something simpler or move back in from My property.'),i,444,23)+8 end
local au={{'dorm',c(false,'Dorm bed'),s(3,y(az*0.65)),0,'+60'},
{'room',c(false,'Room'),az,az,'+75'},{'apt',c(false,'Apartment'),y(az*1.65),y(az*1.65),c(false,'+75, calmer')},}for J,ao in ipairs(au)do
a.card(8,i,464,62)a.bold(16,i+6,ao[2]..' · $'..ao[3]..c(false,'/wk'),320,19)
a.text(16,i+34,c(false,'energy ')..ao[5]..(ao[4]>0 and c(false,' · deposit $')..ao[4]or c(false,' · no deposit')),320,16)a.btn(350,i+6,116,50,c(false,'Rent'),function()local C,an=d.startLease(g,ao[1]);a.err=not C and an or nil
end)i=i+68
end
end
if d.homePrice(e)and p.screens.homes then a.btn(8,700,464,60,c(false,'Buy: flats and houses'),a.go('homes'))end
elseif a.filter==2 then
if#bi==0 then a.wrap(c(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local O,P=a.pager(640,#bi,5)for w=O,P do
local o=bi[w]local bn=208+(w-O)*84
a.card(8,bn,464,78,function()a.estate=o;a.screen='estate'end)a.bold(18,bn+8,a.Market.homeName(o),300,20)a.bold(322,bn+8,c(false,'cond. ')..o.cond..'/10',120,18,true)
a.text(18,bn+42,o.tenant and o.cond>=3 and(((o.mode=='beds'or o.mode=='rooms')and c(false,'let by the room · +$')or c(false,'let to a family · +$'))..d.rentIncome(o,e)..c(false,'/wk'))or o==af and b.housing=='own'and(c(false,'you live here')..(a.Home.roomIncome(o,e)>0 and c(false,' · lodgers +$')..a.Home.roomIncome(o,e)or''))or a.Home.roomIncome(o,e)>0 and c(false,'rooms let · +$')..a.Home.roomIncome(o,e)or c(false,'empty, costs only'),420,18)
a.bold(446,bn+26,'›',22,26)end
if d.homePrice(e)and p.screens.homes then a.btn(8,700,464,60,c(false,'Buy more'),a.go('homes'))end
else
a.bold(16,i,c(false,'Stored in this town'),448,18)i=i+30
local aX={}for x,aD in pairs(v.locker or{})do if aD>0 then aX[#aX+1]=x end end
table.sort(aX)if#aX==0 then a.wrap(c(false,'Empty. Send things here from the shop.'),i,448,24)end
local O,P=a.pager(716,#aX,8)for w=O,P do
local x=aX[w];local q=ai[x]a.btn(8,i+(w-O)*58,464,52,c(false,'Take: ')..c(q[2],q[3])..' x'..v.locker[x],function()eE(v,x)end)
end
end
a.bottom(a.go('place'))end
function d.pack()local P={}for w,j in pairs(d.bag)do if j>0 then P[#P+1]=w..':'..j end end
local z=d.lease
local d9=z and table.concat({z.cid,z.kind,z.weekly or 8,z.startDay,string.format('%.4f',z.unpaidExact or 0),z.deposit or 0},':')or''
local bV={}for g,o in pairs(d.ownedHome)do
bV[#bV+1]=table.concat({g,o.cond,o.upkeep,o.tenant and 1 or 0,o.rentRate},':')end
return table.concat(P,',')..'|'..d9..'|'..table.concat(bV,',')end
function d.unpack(T)d.bag,d.lease,d.ownedHome,d.flats={},nil,{},{}
if not T or T==''then return end
local dm,bU,ek=T:match('^([^|]*)|([^|]*)|(.*)$')for ax in(dm or''):gmatch('[^,]+')do local w,j=ax:match('^(%d+):(%d+)$');if w then d.bag[tonumber(w)]=tonumber(j)end end
if bU and bU~=''then
local g,bQ,ay,ew,eM,aV=bU:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')
if g then
local c7=tonumber(ay)d.lease={cid=tonumber(g),kind=bQ,weekly=c7,monthly=c7*4,startDay=tonumber(ew),unpaidExact=tonumber(eM),deposit=tonumber(aV)}end
end
for ax in(ek or''):gmatch('[^,]+')do
local g,bJ,eN,eF,eu=ax:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
if g then d.ownedHome[tonumber(g)]={cond=tonumber(bJ),upkeep=tonumber(eN),tenant=eF=='1',rentRate=tonumber(eu)}end
end
end
a.Items=d
p.reg('items_housing',{bagWeight=d.bagWeight,bagVolume=d.bagVolume,weeklyRoomRent=d.weeklyRoomRent,
initTownState=d.initTownState,packTownState=d.packTownState,unpackTownState=d.unpackTownState,accrueRentNight=d.accrueRentNight,settleAccruedRent=d.settleAccruedRent,terminateLease=d.terminateLease,onHexEnter=d.onHexEnter,
pack=d.pack,unpack=d.unpack,week_end=d.week,extra=function()local c3={}for g,o in pairs(d.ownedHome)do c3[g]=o.wear or 0 end
return{fl=d.flats,wear=c3,nights=d.lease and d.lease.nightsLived or nil}end,setExtra=function(G)
d.flats=G.fl or{}for g,bm in pairs(G.wear or{})do if d.ownedHome[g]then d.ownedHome[g].wear=bm end end
if d.lease then d.lease.nightsLived=G.nights or 0 end
end,deal_cards=function(al)if d.lease then
local e=m.Cities()[d.lease.cid]
al[#al+1]={c(false,'Lease (')..(e and m.title(e)or'?')..'): $'..(d.lease.weekly or 8)..c(false,'/wk · due $')..y(d.lease.unpaidExact),a.go('housing')}end
end,screens={shop=dI,housing=dE},
})
end
do
local a=p.V
local X,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c=a.L
local m,u,ak=a.World,a.Hero,a.Store
local k={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function k.shelterInfo(b)local g=m.S(a.hero)local d=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),p.cfg.sleepDorm
end
if d and d.syncHousing then d.syncHousing()end
if b.housing=='hotel'then return'home',c(false,'Hotel'),p.cfg.sleepHome end
if g and(b.housing=='relatives'or b.housing=='rent'or b.housing=='own')then
if b.housing=='rent'and d and d.lease and d.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),p.cfg.sleepDorm
end
local bg=b.housing=='own'and c(false,'Own home')
or b.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bg,p.cfg.sleepHome
elseif b.tent then
return'tent',c(false,'Tent'),p.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),p.cfg.sleepOpen
end
function k.shiftEnergyCost()local f=a.Jobs and a.Jobs.current
if not f then return 0 end
local bb=(f.load==1 and 3 or f.load==2 and 5 or 7)+(k.tempo=='hard'and 2 or 0)return bb*8+(u.trait(a.person,'lame')and f.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(f)or 0)
end
local function aI(b)local f=a.Jobs and a.Jobs.current
local g=f and f.craftId or nil
return{startCash=b.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=b.health,startEnergy=b.energy,startSatiety=b.satiety,startStress=b.stress or 0,craftId=g,startCraft=g and u.craftLevel(b,g)or 0,}end
function k.dayLimit()local aS=a.Jobs and a.Jobs.current
local bp=aS and a.weekday()<=5 and aS.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(aS.leaveUntil or 0)
return bp and 15*60 or 23*60,bp
end
function k.minutesLeft()return k.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function k.spend(cE)if k.minutesLeft()<cE then
local J,bp=k.dayLimit()a.err=bp and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local an=(a.hour or 8)*60+(a.minute or 0)+cE
a.hour,a.minute=X(an/60),an%60
a.dirty=true
return true
end
local da={[2]=31,[4]=42,[7]=56}
function k.dailyBurn(l)local bT=l and l.loadToday or 1
return(bT==3 and 34 or bT==2 and 31 or 28)+(bT>0 and k.tempo=='hard'and l and l.loadToday and 2 or 0)end
local function dC(b,l)local dn=k.dailyBurn(l)l.loadToday=nil
local Q=0
local aE=a.Jobs and a.Jobs.current
local cM=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if cM then Q=29
elseif m.S(a.hero)and b.cash>=2 then
local a0=k.foodPlan
local c1=(8-a.weekday())%7+1
if a0>2 and b.cash<a0*c1 then a0=b.cash>=4*c1 and 4 or 2 end
local dA=a.Events and a.Events.foodExtra()or 0
local _=I(b.cash,a0+dA)b.cash=b.cash-_
l.foodSpent=l.foodSpent+_
Q=da[a0]or 31
if a0>=7 then b.mood=H((b.mood or 60)+4,0,100);b.stress=s(0,(b.stress or 0)-2)end
elseif(b.rations or 0)>0 then
b.rations=b.rations-1;Q=40
elseif aE and m.S(a.hero)and(aE.owed or 0)+2<=aE.weeklyPay*(aE.shiftsDone or 0)/5 then
aE.owed=(aE.owed or 0)+2;Q=31
l.note=c(false,'Meals on account: they come off your pay.')
elseif m.S(a.hero)and b.satiety<45 then
Q=26;b.mood=H((b.mood or 60)-4,0,100);b.stress=I(100,(b.stress or 0)+2)l.note=(m.city(a.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not aE and not cM and m.S(a.hero)and b.cash<20 and(a.elapsed or 0)>=(b.poorDay or 0)then
b.poorDay=(a.elapsed or 0)+14
l.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
b.satiety=H(b.satiety-dn+Q,0,100)if Q==0 and b.satiety<30 then
l.stopCode='hunger'l.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function k.passNight(l,aQ)local b=a.person
if not b or not b.alive then return'dead'end
l=l or k.acc or aI(b)local d,h=a.Items,a.Jobs
p.emit('day_step',b,l)if b.cash<4 and a.Biz then for J,aa in ipairs(a.Biz.firms)do if aa.cash>=15 then aa.cash=aa.cash-10;b.cash=b.cash+10;break end end end
dC(b,l)if d and d.lease then
local eg=(d.lease.weekly or 8)/7.0
d.accrueRentNight()l.rentAccrued=l.rentAccrued+eg
end
local bH=aQ or(k.shelterInfo(b))local cc=bH=='open'and m.city(a.hero)if cc and not cc.ghost and b.cash>=2 then
local cq=cc.class>=3 and b.cash>=3 and 3 or 2
b.cash=b.cash-cq;l.rentAccrued=l.rentAccrued+cq;bH='dorm'l.note=l.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local aq=b.health
u.sleepNight(b,bH)if b.alive and b.health<35 and aq>b.health and not l.stopReason and(a.elapsed or 0)>=(b.weakDay or 0)then
b.weakDay=(a.elapsed or 0)+7
l.stopCode='ill';l.stopReason=c(false,'Health is running out: ')..y(b.health)..c(false,'. You need a doctor, food and a roof.')
end
local ec,bg,eh=a.future(1)local ej=a.year
a.day=ec;a.date(bg);a.year=eh;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
l.daysLived=l.daysLived+1
if b.alive and a.current()==(b.m or 7)and a.day==(b.day or 1)then u.birthday(b)end
if a.year>ej then p.emit('year_end',a.year)end
if b.alive and a.weekday()==1 then
if h and h.current then l.earned=l.earned+h.closePayWeek(l)end
p.emit('week_end',b,l)end
if not b.alive then k.die(l);return'dead'end
if l.stopReason then return'paused'end
return'ok'end
k.finishDayEvening=k.passNight
function k.die(l)l=l or{}l.stopReason=c(false,'The hero passed away.')k.remainingDays,k.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if p.screens.bio_end then a.screen='bio_end'end
end
function k.travel(ab,aQ,l)local b=a.person
l=l or aI(b)ab=s(1,y(ab))local cG=aQ=='ride'and 24 or 22
while(a.hour or 8)+ab>=cG do
ab=ab-(cG-(a.hour or 8))if k.passNight(l,aQ)=='dead'then return false,l end
if aQ=='ride'then ab=ab-8 end
if ab<=0 then ab=0;break end
end
a.hour=I(22,(a.hour or 8)+s(0,ab))return b.alive,l
end
function k.restDay()local b=a.person
local l=aI(b)b.stress=s(0,(b.stress or 0)-12)b.mood=H((b.mood or 50)+6,0,100)
local aS=a.Jobs and a.Jobs.current
if aS and a.weekday()<=5 then aS.lastShiftDay=a.elapsed end
return k.passNight(l)end
function k.stepOneDay(l)local b=a.person
if not b or not b.alive then return'dead'end
l=l or aI(b)p.emit('morning',b,l)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return k.passNight(l,'dorm')end
if(b.illness or 0)>=2 then
l.stopCode='ill'l.sickDays=(l.sickDays or 0)+1
local v=k.passNight(l)if v~='dead'and(b.illness or 0)>=2 then
l.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return v
end
local c2=a.weekday()local h=a.Jobs
if h and h.current and c2<=5 and h.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local e=m.Cities()[h.current.cid]if e and#e.cells>2 and b.cash>=1 and m.S(a.hero)==h.current.cid then
b.cash=b.cash-1;l.transitSpent=l.transitSpent+1
end
l.loadToday=h.current.load
local c8,b4=h.workShift(k.tempo)l.daysWorked=l.daysWorked+(c8 or 0)if(c8 or 0)==0 then l.loadToday=nil end
if b4=='event'and h.pendingEvent then
return'event'elseif type(b4)=='string'then
l.stopCode=(b.illness or 0)>0 and'ill'or'exhausted'l.stopReason=b4
b.stress=s(0,(b.stress or 0)-8)return k.passNight(l)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif c2>=6 then
b.stress=s(0,(b.stress or 0)-12)b.mood=H((b.mood or 50)+6,0,100)end
return k.passNight(l)end
local function aT(l,eB)k.lastReport=l;k.acc=nil;a.busySub=nil
local b=a.person
if not b.alive then a.screen=p.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif eB then a.screen='week_report'else
local function q(aM,aq)local G=y(aM-(aq or aM));return(G>=0 and'+'or'')..G end
a.err=l.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..c(false,'cash ')..q(b.cash,l.startCash)
..c(false,' · energy ')..q(b.energy,l.startEnergy)..c(false,' · food ')..q(b.satiety,l.startSatiety)..(l.daysWorked>0 and c(false,' · shift done')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=m.S(a.hero)and'place'or'map'end
end
end
k.afterTurn,k.newLedger=aT,aI
function k.resolveShiftChoice(ck)p.tx(function()if ck then ck()end
local l=k.acc or aI(a.person)k.acc=l
local aO=k.passNight(l)if aO=='paused'or aO=='dead'then aT(l,true);return end
if k.remainingDays>0 then k.advanceTurn()else aT(l,l.daysLived>1)end
end)end
function k.advanceTurn(dV)local b=a.person
if not b then return end
if not b.alive then k.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
p.tx(function()local d0=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local aR=dV or(k.remainingDays>0 and k.remainingDays)or(d0 and 7 or 1)local l=k.acc or aI(b)k.acc=l
a.weekTempo=k.tempo
a.cancel=nil
for q=1,aR do
a.busySub=c(false,'day ')..q..c(false,' of ')..aR
a.pause(6)local aO=k.stepOneDay(l)if aO=='event'then
if aR>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()aO=k.passNight(l)else
k.remainingDays=aR-q
a.screen='shift_event'return
end
end
local ep=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if aO=='paused'or aO=='dead'or ep then
k.remainingDays=b.alive and s(0,aR-q)or 0
aT(l,true)return
end
if a.cancel then
a.cancel=nil
k.remainingDays=0
if q<aR then l.note=c(false,'Stopped by you.')end
aT(l,true)return
end
end
k.remainingDays=0
aT(l,aR>1 or l.daysLived>1)end)end
function k.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function dH()local bv=a.Jobs and a.Jobs.pendingEvent
if not bv then a.screen='place';return end
a.header(bv.title)local i=a.wrap(bv.desc,82,442,26)for ae,cI in ipairs(bv.opts)do
a.btn(8,s(250,i+20)+(ae-1)*76,464,68,cI[1],function()k.resolveShiftChoice(cI[2])
end)end
end
function k.diagnose(b,r)local ey,bk,a2=k.shelterInfo(b)local bl=k.shiftEnergyCost()local g=m.S(a.hero)if(b.illness or 0)>=1 or(r and r.stopCode=='ill')then
local cx=(b.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..u.illName(b.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=cx and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if cx then
p.tx(function()b.meds=b.meds-1;b.illness=s(0,(b.illness or 1)-1);u.heal(b,8)end)else
a.screen='clinic'end
end}end
if ey=='open'and(bl>a2 or b.energy<50 or(r and r.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..s(32,bl)..' needed per shift. Rent a room or dorm!'),
btn=g and c(false,'Find a room')or c(false,'Open the map'),act=a.go(g and'housing'or'map'),}end
if(r and r.stopCode=='exhausted')or b.energy<40 or(bl>0 and bl>a2)then
local bP=(k.tempo=='hard')return{title=bP and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=bP
and c(false,'Overtime burns '..bl..' energy/day while sleep restores +'..a2..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..b.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=bP and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()p.tx(function()k.tempo='normal';a.weekTempo='normal'k.restDay()end)end}end
if b.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..b.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(g and b.cash>=2)and c(false,'Eat at the canteen · $2, 45 min')or c(false,'Change the food plan'),
act=function()if g and b.cash>=2 then
if k.spend(45)then p.tx(function()b.cash=b.cash-2;b.satiety=H(b.satiety+42,0,100);b.mood=H((b.mood or 60)+5,0,100)end)end
else
k.foodPlan=s(4,k.foodPlan);a.screen='week_plan'end
end}end
if(b.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(b.stress or 0)..'/100)'),body=c(false,'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
btn=c(false,'How to calm down'),act=a.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),body=c(false,
'Sleep ('..bk..', +'..a2..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),btn=nil,act=nil,}end
function k.balance(b)local J,eb,Q=k.shelterInfo(b)local _=k.shiftEnergyCost()
if b.satiety<25 then Q=X(Q*0.65)end
return Q-_,eb,Q,_
end
local function dK()local b=a.person
a.header(c(false,'Week plan'))local f=a.Jobs and a.Jobs.current
local c5=(f and f.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local az=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bw=a.Events and a.Events.foodExtra()or 0
local c6=(k.foodPlan+bw)*7
local a8=0
for J,cB in ipairs(a.EduLaw and a.EduLaw.loans or{})do if cB.principal>0 then a8=a8+cB.weeklyPay end end
local at=c5-az-c6-a8
a.bold(16,76,c(false,'A week: ')..(at>=0 and'+'or'')..a.dollars(at),448,24)a.text(16,110,c(false,'wages ')..a.dollars(c5)..c(false,' · rent ')..a.dollars(az)..c(false,' · food ')..a.dollars(c6)..(a8>0 and(c(false,' · loan ')..a.dollars(a8))or''),448,17)
local function cW(i,eI,au,bs,ex)a.bold(16,i,eI,448,18)for ae,ao in ipairs(au)do
local G=8+(ae-1)*157
a.btn(G,i+26,150,60,ao[2],function()ex(ao[1])end)if ao[1]==bs then a.box(G+3,i+29,144,54);a.ink(G+6,i+78,138,5)end
end
end
cW(146,c(false,'Work pace'),{{'mentor',c(false,'Learn')},{'normal',c(false,'Normal')},{'hard',c(false,'Overtime')}},k.tempo,function(j)k.tempo=j;a.dirty=true end)
a.text(16,236,k.tempo=='mentor'and c(false,'skill grows faster, pay -10%')or k.tempo=='hard'and c(false,'pay +15%, much more tiring')or c(false,'usual pay and fatigue'),448,17)
cW(268,c(false,'Food (per day)'),{{2,c(false,'Frugal $')..(2+bw)},{4,c(false,'Normal $')..(4+bw)},{7,c(false,'Hearty $')..(7+bw)}},k.foodPlan,function(j)k.foodPlan=j;a.dirty=true end)local cf,bk,Q,_=k.balance(b)
a.line(14,368,466,368)a.bold(16,378,c(false,'Will your strength last')..': '..(cf>=0 and c(false,'yes')or c(false,'no')),448,20)local N=c(false,'Bed: ')..bk..c(false,', sleep gives +')..Q..(_>0 and(c(false,', a shift takes ').._)or'')..'. '
if cf<0 then N=N..(Q<=24 and c(false,'Find a roof first.')or c(false,'Slow down.'))end
a.wrap(N,408,444,25,3)local bS=k.remainingDays
if bS>0 then
a.btn(8,490,464,58,c(false,'Live the paused days: ')..bS,function()k.advanceTurn(bS)end)
end
a.btn(8,556,228,64,c(false,'One week'),function()k.advanceTurn(7)end)a.btn(244,556,228,64,c(false,'One month'),function()a.confirm(c(false,'Live 30 days in a row?'),c(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()k.advanceTurn(30)end,c(false,'Live a month'))
end)a.bottom(a.go('deals'))end
local function dL()local r=k.lastReport;local b=a.person
if not r then a.screen='deals';return end
r.seen=true
a.header(c(false,'Result: ')..r.daysLived..c(false,' d'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local i=78
if r.stopReason then i=a.wrap(r.stopReason,i,444,28,4)+6;a.line(14,i,466,i);i=i+8
elseif r.note then i=a.wrap(r.note,i,444,26,2)+6 end
local at=b.cash-(r.startCash or b.cash)a.bold(16,i,a.dollars(b.cash)..'  ('..(at>=0 and'+'or'')..a.dollars(at)..')',448,26)
i=i+38
local V={}if r.daysWorked>0 then V[#V+1]=c(false,'shifts: ')..r.daysWorked end
if r.earned>0 then V[#V+1]=c(false,'earned ')..a.dollars(r.earned)end
if(r.bizProfit or 0)~=0 then V[#V+1]=c(false,'business ')..a.dollars(r.bizProfit)end
if r.foodSpent+r.transitSpent>0 then V[#V+1]=c(false,'food and fares ')..a.dollars(r.foodSpent+r.transitSpent)end
if r.rentAccrued>=1 then V[#V+1]=c(false,'rent ')..a.dollars(y(r.rentAccrued))end
if(r.family or 0)~=0 then V[#V+1]=c(false,'family ')..(r.family>0 and'+'or'')..a.dollars(r.family)end
if(r.tax or 0)>0 then V[#V+1]=c(false,'taxes ')..a.dollars(r.tax)end
if#V>0 then i=a.wrap(table.concat(V,' · '),i,444,25,3)+6 end
if r.craftId then
local q=u.craftLevel(b,r.craftId)-(r.startCraft or 0)if q>0 then a.text(16,i,u.craftName(r.craftId)..' +'..q..' ('..u.craftLevel(b,r.craftId)..'/100)',448,19);i=i+30 end
end
local function M(bR,aM,aq,di)a.text(16,i,bR,130,20)a.box(150,i+4,180,16)local aa=H(y(176*aM/100),0,176)if aa>0 then a.ink(152,i+6,aa,12)end
local q=y(aM-(aq or aM))a.bold(340,i,y(aM)..(q~=0 and('  '..(q>0 and'+'or'')..q)or'')..(di and'  !'or''),126,19)
i=i+32
end
i=i+4
M(c(false,'Health'),b.health,r.startHealth,b.health<35)M(c(false,'Energy'),b.energy,r.startEnergy,b.energy<25)M(c(false,'Food'),b.satiety,r.startSatiety,b.satiety<35)M(c(false,'Stress'),b.stress or 0,r.startStress,(b.stress or 0)>=60)
if r.diary and i<420 then i=a.wrap(c(false,'From the diary: ')..r.diary,i+6,444,23,4)end
local a9=k.diagnose(b,r)if a9.btn and a9.act and b.alive then
i=a.wrap(a9.body,i+8,444,23,4)+8
a.btn(8,I(i,560),464,60,a9.btn,a9.act)elseif a.Facts and i<510 then a.line(14,i+14,466,i+14);a.wrap(a.Owner.news()or a.Alive.news()or c(false,'Did you know? ')..a.Facts.line(),i+24,444,24,4)end
if k.remainingDays>0 and b.alive then
a.btn(8,640,464,58,c(false,'Carry on, days left: ')..k.remainingDays,function()k.advanceTurn(k.remainingDays)end)end
a.bottom(function()a.UI.resume()end,c(false,'Close'))
end
function k.pack()return table.concat({k.tempo,k.foodPlan,k.remainingDays},':')end
function k.reset()k.tempo,k.foodPlan,k.remainingDays,k.acc,k.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function k.unpack(T)
k.reset()if not T or T==''then return end
local b9,dW,es=T:match('^([^:]+):(%d+):(%d+)$')if b9 then k.tempo=b9;k.foodPlan=tonumber(dW)or 4;k.remainingDays=tonumber(es)or 0;a.weekTempo=b9 end
end
a.Week=k
p.reg('time_week',{advanceTurn=k.advanceTurn,
stepOneDay=k.stepOneDay,pack=k.pack,unpack=k.unpack,deal_cards=function(al)al[#al+1]={c(false,'Week plan: pace and food'),a.go('week_plan')}if k.lastReport then al[#al+1]={c(false,'Last result'),a.go('week_report')}end
end,screens={shift_event=dH,week_plan=dK,week_report=dL,},})
end
do
local a=p.V
local X,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bu,bE,ap=a.L,a.esc,a.unesc,a.roll
local m,Z,aj,u=a.World,a.Civic,a.Know,a.Hero
local a6={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{112,'trd',1,'Оператор на телефоне','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'Разработчик приложений','App developer',2.20,3,1,60,22},}local dd={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
{76,0,2100,1,{false,'Shipping company'},1,'water'},{77,0,2100,2,{false,'Shipping company'},1,'water'},{78,1830,2100,1,{false,'Survey party'},1,'ore'},{79,1830,2100,1,{false,'Survey party'},2,'ore'},
{80,1860,2100,3,{false,'Tour bureau'},2},{81,1840,2100,1,{false,'Railway'},1,'station'},{82,1850,2100,1,{false,'Vet station'},2,'farm'},{83,1880,2100,1,{false,'Trial farm'},2,'farm'},{84,0,2100,2,{false,'The Shelter Hotel'},1},{85,1907,2100,2,{false,'Taxi depot'},1},{86,1900,2100,2,{false,'Sports club'},1},{87,0,2100,3,{false,'Translation bureau'},2},
{88,0,2100,1,{false,'Cobbler\'s booth'},1},{89,0,2100,2,{false,'Tailor shop'},1},{90,0,1985,2,{false,'Printing house'},1},{91,1924,2100,2,{false,'Radio station'},2},{92,0,1990,1,{false,'Lighthouse'},1,'water'},{93,0,2100,2,{false,'Furniture workshop'},1},{94,0,2100,1,{false,'Pottery yard'},1},{95,1870,2100,2,{false,'Museum of antiquities'},2,'ore'},
{96,1860,2100,3,{false,'Brokerage'},2},{97,1925,2100,3,{false,'Brokerage'},2},{98,1840,2100,2,{false,'Bank'},2},{99,1870,2100,2,{false,'Insurance society'},2},{100,1890,2100,2,{false,'Estate bureau'},2},{101,1905,2100,3,{false,'Advertising bureau'},2},{102,1920,2100,3,{false,'Design studio'},2},{103,1930,2100,2,{false,'Business centre'},2},
{104,1900,2100,3,{false,'Audit chamber'},2},{105,1900,2100,3,{false,'Joint-stock company'},2},{106,0,2100,2,{false,'Central Restaurant'},1},{107,1985,2100,2,{false,'Coffee house'},1},{108,0,2100,2,{false,'Confectionery'},1},{109,1880,2100,3,{false,'Central Restaurant'},1},{110,1890,2100,2,{false,'Delivery service'},1},{111,1950,2100,2,{false,'Freight office'},2},
{112,1988,2100,2,{false,'Call centre'},2},{113,2008,2100,3,{false,'App studio'},2},{69,0,2100,1,{false,'Town plant'},2,'plant'},{70,0,2100,1,{false,'Town plant'},2,'plant'},{71,0,2100,2,{false,'Town plant'},2,'plant'},
{25,1892,2100,2,{false,'Town electric grid'},1},{26,1892,2100,1,{false,'Town electric grid'},1},{27,1905,2100,2,{false,'Power station'},2},{28,1880,2100,2,{false,'Waterworks'},1},{29,1880,2100,1,{false,'Waterworks'},1},{30,1890,2100,2,{false,'Waterworks'},1},
{31,0,1938,1,{false,'Livery yard'},1},{32,1912,2100,1,{false,'Haulage depot'},1},{33,1914,2100,2,{false,'Bus depot'},1},{34,1912,2100,1,{false,'Garage'},1},{35,1840,1975,1,{false,'Railway'},1,'station'},{36,1840,2100,1,{false,'Railway'},1,'station'},
{37,0,2100,1,{false,'Bakery'},1},{38,0,2100,1,{false,'Canteen'},1},{39,0,2100,3,{false,'Central Restaurant'},1},{40,0,2100,1,{false,'Building crew'},1},{41,0,2100,1,{false,'Building crew'},1},{42,0,2100,2,{false,'Building trust'},2},{43,1950,2100,3,{false,'Building trust'},1},{64,0,2100,3,{false,'Design office'},2},
{44,1920,2100,2,{false,'Workshops'},1},{45,1895,1985,2,{false,'Telephone exchange'},2},{46,1926,1990,1,{false,'Radio workshop'},2},{47,1956,2100,2,{false,'TV workshop'},2},{48,1908,2100,2,{false,'Cinema'},1},{49,1865,2100,2,{false,'Photo studio'},2},{50,0,2100,1,{false,'Barbershop'},1},{51,1800,2100,1,{false,'Post office'},1,10},
{52,1850,2100,2,{false,'Fire station'},1,11},{53,1850,2100,1,{false,'Police station'},2,4},{54,0,2100,1,{false,'Hospital'},1,3},{55,1860,2100,1,{false,'Hospital'},2,3},{56,0,2100,2,{false,'Pharmacy'},2},{57,1890,2100,2,{false,'Office'},2},{58,1965,2100,3,{false,'Computing centre'},2},{59,1992,2100,2,{false,'Network office'},2},{60,1925,2100,2,{false,'Airfield'},2,'air'},
{61,0,2100,1,{false,'Mine'},1,'ore'},{62,0,2100,1,{false,'Fishing crew'},1,'water'},{63,0,2100,1,{false,'Timber company'},1,'wood'},{65,0,2100,2,{false,'Library'},2},{66,0,2100,1,{false,'Warehouses'},1},{67,1870,2100,2,{false,'Police department'},2,4},{68,1900,2100,2,{false,'Military school'},2},
}local function eK(e,M)if not M then return true end
if M=='plant'then return(e.now or 0)>0 end
if type(M)=='number'then return e.services and e.services[M]and e.services[M].open>0 end
if M=='station'then return e.station end
if M=='air'then return e.air end
for J,B in ipairs(e.cells)do
if M=='ore'and m.oreAt(B)or M=='wood'and m.B(B)==1 or M=='farm'and(m.farmAt(B)or e.class==1)then return true end
for q=1,6 do
local R=m.near(B,q)if R and(M=='farm'and m.farmAt(R)or M=='ore'and m.oreAt(R)or M=='water'and m.W(R)~=nil or M=='wood'and m.B(R)==1 and m.W(R)==nil)then return true end
end
end
return false
end
local db={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local h={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function h.role(x)return a6[x]or a6[1]end
function h.craftForCityPlant(e)return db[e and e.items and e.items[1]or 1]or 3 end
function h.grade(w)return(w<=1 and w or 1+(w-1)*0.5)*0.85 end
function h.effectivePay(b,dk,br)local ch=u.craftWageBonusPct(b,br)return y(dk*(1.0+ch/100.0)),ch
end
function h.tierLabel(b7)if b7>=4 then return c(false,'Executive (4/4)')
elseif b7==3 then return c(false,'Senior (3/4)')elseif b7==2 then return c(false,'Specialist (2/4)')else return c(false,'Entry (1/4)')end
end
function h.listVacancies(g,cj,cO)local e=m.Cities()[g]
if not e or e.ghost then return{}end
local cg=Z.meanWeeklyWage(e)if not cg then return{}end
local b=a.person
local W=Z.econState and Z.econState(e)or{id='stable',mult=1.0,ratio=0.85}local eA=((e.d and e.d.jobs>e.d.work)and 1.08 or 1.0)*(W.mult or 1.0)
local c4=X((a.elapsed or 0)/7)local aH={}local dD=a.Items and s(3,y((a.Items.weeklyRoomRent(e)or 6)*0.65))or 5
local dT=math.ceil((14+dD+(#e.cells>2 and 5 or 0))*1.1)local function K(cV,dR,dw,dx,aU)
if cj and cj~=aU then return end
local r=a6[cV]if r[3]>1 and a.Days and a.Days.shut(g)then return end
local br=dw or r[10]local cP=s(dT+(r[3]-1)*4,y(cg*h.grade(r[6])*eA))local eP,dg=h.effectivePay(b,cP,br)
aH[#aH+1]={cid=g,roleId=cV,craftId=br,tier=r[3],cat=aU,title=dx or c(r[4],r[5]),employer=dR,basePay=cP,weeklyPay=eP,bonusPct=dg,reqEdu=r[7],load=r[8],thresh=r[9]}end
if e.class==1 or m.farmAt(e.cells[1])then K(1,c(false,'Local farm'),8,nil,1)end
if m.B(e.cells[1])==3 or e.class>=2 then
K(3,c(false,'Tannery & leather shop'),1,c(false,'Tanner & leatherworker'),1)end
if e.services and e.services[18]and e.services[18].open>0 then K(2,c(false,'Public works'),10,nil,1)end
if e.business and e.business[19]and e.business[19].open>0 then
local J,c_=Z.shopProfile(e,1)K(4,c_,9,nil,1)if e.class>=2 then K(6,c_,9,nil,1)end
end
if e.now>0 then
local a7=h.craftForCityPlant(e)local aN=m.product(e,1)..' №1'K(3,aN,a7,u.craftName(a7)..c(false,' (apprentice)'),1)
K(5,aN,a7,u.craftName(a7),1)if e.now>=2 then K(7,aN,a7,nil,1)end
end
if e.class>=2 or e.now>0 then
K(10,c(false,'Trade office'),11,nil,2)K(20,c(false,'Town Gazette'),15,nil,2)end
if e.now>0 then
local aN=m.product(e,1)..' №1'
K(11,aN,11,nil,2)if e.now>=2 then K(8,aN,6,nil,2);K(9,aN,6,nil,2)end
if e.class>=3 then K(12,c(false,'City Bank'),11,nil,2)end
end
if e.services and e.services[3]and e.services[3].open>0 then
K(13,c(false,'City Hospital'),12,nil,2)
K(14,c(false,'City Hospital'),12,nil,2)if e.class>=3 then K(15,c(false,'City Hospital'),12,nil,2)end
end
if e.services and e.services[1]and e.services[1].open>0 then
K(16,c(false,'Town School'),13,nil,2)
end
if e.services and e.services[2]and e.services[2].open>0 then
K(17,c(false,'University'),13,nil,2)end
if e.class>=2 then
K(18,c(false,'Court chamber'),14,nil,2)if e.class>=3 then K(19,c(false,'Prosecutor office'),14,nil,2)end
end
K(21,c(false,'Town Hall'),16,nil,3)if e.class>=2 then
K(22,c(false,'Municipal office'),16,nil,3)K(23,c(false,'Mayor office'),16,nil,3)end
if e.class>=3 then
K(24,c(false,'City Magistrate'),16,nil,3)
end
local ea=X((a.elapsed or 0)/28)for w,av in ipairs(dd)do
if a.year>=av[2]and a.year<=av[3]and e.class>=av[4]and eK(e,av[7])and(cO or ap(g*29+av[1],ea+61,100)<=(e.class>=3 and 50 or 42))then
K(av[1],c(av[5][1],av[5][2]),nil,nil,av[6])end
end
if cO or W.id=='boom'then return aH end
local D={}local eo=y((W.ratio or 0.8)*100)for d4,j in ipairs(aH)do
local o=ap(g*43+j.roleId*7+d4,c4+301,100)if o<=eo then D[#D+1]=j end
end
if#D==0 and#aH>0 and(e.now or 0)>0 then
D[1]=aH[(c4%#aH)+1]
end
return D
end
function h.findRegionalLeads(aJ,er)local ah={}local bO,d3=m.xy(a.hero)for g,B in ipairs(m.Cities())do
if g~=aJ and not B.ghost then
local W=Z.econState and Z.econState(B)or{id='stable',tag=''}if W.id~='decline'then
local ag=h.listVacancies(g,er,false)if#ag==0 then ag=h.listVacancies(g,nil,false)end
if#ag>0 then
local bt={}for J,j in ipairs(ag)do
if not a.person or(a.person.edu or 1)>=(j.reqEdu or 1)then bt[#bt+1]=j end
end
local bY=#bt>0 and bt or ag
table.sort(bY,function(O,P)return O.weeklyPay>P.weeklyPay end)local A=bY[((g-1)%I(3,#bY))+1]local dy,dz=m.xy(B.cells[1])local cn=s(5,(math.abs(bO-dy)+math.abs(d3-dz))*5)local _=m.routeCost(B.cells[1])or(cn*3)local d1=(B.services and B.services[2]and B.services[2].open>0)and true or false
local eH=W.id=='boom'and 220 or W.id=='stable'and 120 or 40
ah[#ah+1]={cid=g,city=B,hex=B.cells[1],distKm=cn,econId=W.id,econTag=W.tag,count=#ag,sample=A,hasUni=d1,score=eH+A.weeklyPay-X(_*0.8),}end
end
end
end
table.sort(ah,function(O,P)return O.score>P.score end)return ah
end
function h.findPromotion()local f=h.current;local b=a.person
if not f or not b or(f.weeksWorked or 0)<2 then return nil end
local de=h.listVacancies(f.cid,nil,true)local A=nil
for J,j in ipairs(de)do
if j.craftId==f.craftId and(j.tier or 1)>(f.tier or 1)and j.weeklyPay>f.weeklyPay then
local C=h.evaluate(b,j)if C and(not A or j.weeklyPay>A.weeklyPay)then A=j end
end
end
return A
end
function h.evaluate(b,t)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,c(false,'A mayor cannot hold another job.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,c(false,'You are in custody.')end
if(b.health or 90)<p.cfg.healthHeavyLock and t.load==3 then
return false,0,c(false,'Refused: health < 30 for heavy labor')end
if(b.edu or 1)<t.reqEdu then
local ed=t.reqEdu==4 and c(false,'university degree (4/4) required')or t.reqEdu==3 and c(false,'college diploma (3/4) required')
or c(false,'school certificate (2/4) required')return false,0,c(false,'Refused: ')..ed
end
local M=t.tier==4 and 208 or t.tier==3 and t.reqEdu>=3 and 78 or t.tier==3 and 40 or 0
local cZ=(b.weeksExp or 0)+s(0,u.age(b)-22)*26
if cZ<M then
return false,0,c(false,'Refused: more weeks of work needed: ')..(M-cZ)end
local dv=u.craftLevel(b,t.craftId or 3)local d5=u.brainy(t.craftId)and((b.stats and b.stats[4]or 5)*2)or(t.load or 1)>=3 and(b.stats and b.stats[1]or 5)or(b.stats and b.stats[3]or 5)
local eC=I(35,y(s(b.skills and b.skills.work or 5,dv)*0.5)+d5)local cp=I(25,(b.weeksExp or 0)*3)local dN=I(15,((b.edu or 1)-1)*5)local bA=(b.hasRec and 15 or 0)if b.vet and b.vet.w==1 and(t.craftId==24 or t.craftId==16)then bA=bA+8 end
local dq=H((b.stats and b.stats[5]or 5)*2-4,0,16)+H(X(a.Odds.fame(t.cid)/10),-8,6)
local eG=ap(t.cid*31+t.roleId,(a.elapsed or 0)+500,8)-4
if u.trait(b,'record')and(t.craftId==14 or t.craftId==16 or t.craftId==24 and t.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,c(false,'Refused: no one with a record for three years.')
end
local bZ=t.craftId==9 or u.brainy(t.craftId)local c0=(bZ and a.Items and a.Items.hasItem(4))and 6 or 0
local ar=a.Goods and I(4,a.Goods.bonus('job'))or 0
if bZ and(b.weeksExp or 0)<26 then
if u.trait(b,'scar')then ar=ar-5 end
if u.trait(b,'deaf')and not(a.Items and a.Items.hasItem(16))then ar=ar-6 end
if u.trait(b,'record')then ar=ar-8 end
elseif u.trait(b,'record')and(b.weeksExp or 0)<26 then ar=ar-4 end
local bC=eC+cp+dN+bA+dq+eG+c0+ar
if t.thresh>0 and bC<t.thresh then
local b8=bA==0 and c(false,'A recommendation helps')or cp<12 and c(false,'Get more tenure')or c(false,'Get more skill')
if bZ and c0==0 then b8=b8..c(false,' or a formal suit')end
return false,bC,c(false,'Refused: ')..bC..c(false,' points of ')..t.thresh..'. '..b8..'.'end
return true,bC,c(false,'Hired!')
end
function h.begin(b,g,ei)if a.noJob or h.current or a.rollHero(100)>ei then return false end
local A,cb
for J,t in ipairs(h.listVacancies(g,nil,true))do
if t.tier<=3 and h.evaluate(b,t)then
local R=u.craftLevel(b,t.craftId or 3)*2+(b.lastCraft==t.craftId and 30 or 0)+t.tier*4+a.rollHero(22)-(b.familyTier==3 and(b.edu or 1)>=2 and(t.load or 1)>=2 and 45 or 0)
if not cb or R>cb then A,cb=t,R end
end
end
if not A then return false end
local R=4+a.rollHero(H((u.age(b)-17)*12,6,180))h.current={cid=A.cid,roleId=A.roleId,craftId=A.craftId or 3,posTitle=A.title,tier=A.tier or 1,employer=A.employer,basePay=A.basePay or A.weeklyPay,
weeklyPay=A.weeklyPay,hireDay=(a.elapsed or 0)-R*7,shiftsDone=0,weeksWorked=R,load=A.load,leaveUntil=0,idle=0,raises=0}b.job,b.jobTitle=A.roleId,A.title..' · '..A.employer
if R>=26 then b.hasRec=true end
aj.record(g,'jobs',A.title..' $'..A.weeklyPay..c(false,'/wk'),A.employer,true)
a.log(c(false,'Job'),c(false,'Your post: ')..A.title..' ('..A.employer..', $'..A.weeklyPay..c(false,'/wk).'))return true
end
function h.apply(t)local b=a.person
local C,J,N=h.evaluate(b,t)if not C then return false,N end
return p.tx(function()local ez=h.current and h.current.lastShiftDay
if h.current then h.quit(h.current.cid==t.cid and h.current.employer==t.employer)end
h.current={lastShiftDay=ez,cid=t.cid,roleId=t.roleId,craftId=t.craftId or 3,
posTitle=t.title,tier=t.tier or 1,employer=t.employer,basePay=t.basePay or t.weeklyPay,weeklyPay=t.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=t.load,leaveUntil=0,idle=0,raises=0,}b.job=t.roleId
b.jobTitle=t.title..' · '..t.employer
aj.record(t.cid,'jobs',t.title..' $'..t.weeklyPay..c(false,'/wk'),t.employer,true)a.lastMsg=c(false,'Hired as: ')..t.title..' ($'..t.weeklyPay..c(false,'/wk)')if a.log then a.log(c(false,'Job'),c(false,'Hired as '..t.title))end
return true
end),N
end
function h.quit(ev)local f=h.current;local b=a.person
if not f or not b then return 0 end
if not ev and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local co=y(f.weeklyPay*I(5,f.shiftsDone or 0)/5)b.cash=b.cash+co
h.current=nil
b.job=nil;b.jobTitle=nil
h.pendingEvent=nil
a.dirty=true
return co
end
function h.guardLeaveTown(F,cN)local f=h.current
local aW=F and m.S(F)or nil
if not f or aW==f.cid or(a.elapsed or 0)<(f.leaveUntil or 0)then
return cN()end
h.leaveCallback=cN
h.leaveDestName=m.shortPlace(F)a.err=nil
a.screen='job_leave'return false
end
local function dF()local f=h.current;local b=a.person
if not f or not h.leaveCallback then a.screen='map';return end
local dM=y(f.weeklyPay*I(5,f.shiftsDone or 0)/5)a.header(c(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(f.posTitle or c(false,'Employee'))..' ('..f.employer..')',444,19)a.wrap(c(false,
'You are employed in this town ($'..f.weeklyPay..'/wk). Choose how to handle your job before leaving for '..h.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,c(false,'Resign, collect earned pay (+$'..dM..') & depart'),function()
local bI=h.leaveCallback;h.leaveCallback=nil
a.screen='map'p.tx(function()h.quit()end)bI()end)local ci=(f.weeksWorked or 0)>=1 or(f.tier or 1)>=2 or b.hasRec
a.btn(8,304,464,68,ci and c(false,'Take 7-day unpaid leave & depart')
or c(false,'Leave opens after one full week'),function()if not ci then a.err=c(false,'Work at least 1 week first');return end
local bI=h.leaveCallback;h.leaveCallback=nil
a.screen='map'p.tx(function()f.leaveUntil=(a.elapsed or 0)+7 end)bI()end)a.btn(8,384,464,64,c(false,'Stay in town (cancel trip)'),function()h.leaveCallback=nil;a.screen='place'end)end
function h.workShift(b6)
local f=h.current;local b=a.person
if not f or not b then return 0,false end
if f.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(f.leaveUntil or 0)and m.S(a.hero)~=f.cid then
return 0,nil
end
local e=m.Cities()[f.cid]if not e or e.ghost or m.S(a.hero)~=f.cid then
h.quit()return 0,c(false,'Dismissed for absence (left employer town)')end
f.lastShiftDay=a.elapsed
if((b.chronic or 0)>0 or u.trait(b,'lungs'))and f.load==3 and a.rollHero(100)<=10 then
b.illness=s(b.illness or 0,1)return 0,c(false,'Dust triggered a coughing fit — shift interrupted!')end
local bb=(f.load==1 and 3 or f.load==2 and 5 or 7)+(b6=='hard'and 2 or 0)local bD=bb*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(f)or 0)
if u.trait(b,'lame')and f.load>=2 then bD=bD+6 end
if b.energy-bD<p.cfg.energyStop then
return 0,c(false,'Exhausted — shift stopped for rest!')end
b.energy=s(0,b.energy-bD)b.stress=H((b.stress or 0)+(b6=='hard'and 12 or 6)+((f.tier or 1)>=3 and 2 or 0),0,100)
local dZ=(b.stress or 0)>=p.cfg.burnoutStress and 0.5 or(b6=='mentor'and 1.5 or 1.0)local bq=f.craftId or 3
local eJ=a.Items and((bq<=7 and a.Items.hasItem(5))or(bq==6 and a.Items.hasItem(6)))and 1 or 0
local cD=u.craftLevel(b,bq)local Q=s(1,y(2*dZ))+eJ
if cD>=40 and a.rollHero(100)>(cD>=70 and 30 or 55)then Q=0 end
u.gainCraft(b,bq,Q)f.weeklyPay=h.effectivePay(b,f.basePay or f.weeklyPay,f.craftId or 3)f.shiftsDone=(f.shiftsDone or 0)+1
if(f.craftId==15 or f.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(f.cid,f.roleId==23 and 2 or 1)end
a.hour=I(22,(a.hour or 8)+8)local cH=a.elapsed or 0
if a.weekday()==3 and not h.pendingEvent and(cH-(h.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
h.lastEventDay=cH
local bx=s(5,y(f.weeklyPay*0.16))
local bz=s(2,y(bx*0.5))local a_=(((h.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
h.lastEventIdx=a_
if a_==1 then
h.pendingEvent={title=c(false,'Urgent Order on Shift'),desc=c(false,
'A rush order arrived. Boss offers +$'..bx..' for evening overtime, which conflicts with evening study.'),opts={{c(false,'Work late (+$'..bx..', +7 stress)'),function()
p.tx(function()b.cash=b.cash+bx;b.energy=s(0,b.energy-bb*2);a.hour=20
b.stress=H((b.stress or 0)+7,0,100);b.hasRec=true;h.pendingEvent=nil
end)end},{c(false,'Help 1h (+$'..bz..', keep evening)'),function()
p.tx(function()b.cash=b.cash+bz;b.energy=s(0,b.energy-bb)b.stress=H((b.stress or 0)+3,0,100);h.pendingEvent=nil
end)end},{c(false,'Decline & leave on time'),function()p.tx(function()h.pendingEvent=nil end)
end},}}elseif a_==2 then
h.pendingEvent={title=c(false,'Mentoring a Newcomer'),desc=c(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{c(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()p.tx(function()u.gainCraft(b,f.craftId or 3,4);b.hasRec=true
b.stress=H((b.stress or 0)+5,0,100);h.pendingEvent=nil
end)
end},{c(false,'Show basics (+2 skill)'),function()p.tx(function()u.gainCraft(b,f.craftId or 3,2);h.pendingEvent=nil end)end},{c(false,'Focus on own quota'),function()p.tx(function()h.pendingEvent=nil end)
end},}}elseif a_==3 then
local bL=s(4,y(f.weeklyPay*0.12))h.pendingEvent={title=c(false,'Batch Defect / Audit Glitch'),desc=c(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..bL..' shift fine.'),opts={{c(false,'Fix it yourself (-14 en, +3 skill, +$'..bz..')'),function()
p.tx(function()b.energy=s(0,b.energy-14);b.cash=b.cash+bz
u.gainCraft(b,f.craftId or 3,3);h.pendingEvent=nil
end)end},{c(false,'Report formally (+4 stress)'),function()p.tx(function()b.stress=H((b.stress or 0)+4,0,100);h.pendingEvent=nil end)
end},{c(false,'Hope nobody notices (risk -$'..bL..')'),function()p.tx(function()if a.rollHero(100)<=55 then b.cash=s(0,b.cash-bL)end
h.pendingEvent=nil
end)end},}}elseif a_>=5 then
local function Y(e)
return function()p.tx(function()b.cash=s(0,b.cash+(e.cash or 0));b.energy=H(b.energy+(e.en or 0),0,100)b.stress=H((b.stress or 0)+(e.st or 0),0,100);b.mood=H((b.mood or 60)+(e.mood or 0),0,100)b.health=H(b.health+(e.hp or 0),1,100)if e.skill then u.gainCraft(b,f.craftId or 3,e.skill)end
if e.rec then b.hasRec=true end
if e.fame and a.Politics then a.Politics.addFame(f.cid,e.fame)end
if e.trust then for J,B in ipairs(aj.contacts)do if B.cid==f.cid then B.trust=H((B.trust or 20)+e.trust,0,100)end end end
h.pendingEvent=nil
end)end
end
local d2=f.load>=2
local c9={[5]={c(false,'Late wages'),c(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{c(false,'Go with them (+6 stress, +6 trust)'),Y{st=6,trust=6,cash=3}},
{c(false,'Settle your own quietly (+$4)'),Y{cash=4,trust=-3}},{c(false,'Wait in silence (+3 stress)'),Y{st=3}}},[6]={d2 and c(false,'A coworker is hurt')or c(false,'A colleague is ill'),c(false,'The person next to you cannot work, but the shift must be finished.'),
{c(false,'Work for two (-16 en, recommendation)'),Y{en=-16,rec=true,trust=5}},{c(false,'Help and call a medic (-6 en, +4 trust)'),Y{en=-6,trust=4}},{c(false,'Do only your part (-4 trust)'),Y{trust=-4}}},
[7]={c(false,'Town inspection'),c(false,'An inspector asks how things are run here. The boss is watching you.'),{c(false,'Tell the truth (+6 fame, +8 stress)'),Y{fame=6,st=8}},
{c(false,'Stay vague (+2 stress)'),Y{st=2}},{c(false,'Praise the boss (+$5, -3 trust)'),Y{cash=5,trust=-3}}},[8]={c(false,'A staff party'),c(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{c(false,'Stay to the end (-$3, -10 en, -12 stress)'),Y{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c(false,'Drop in for an hour (-$3, -5 stress)'),Y{cash=-3,st=-5,trust=2}},
{c(false,'Go home to sleep (+6 en)'),Y{en=6,trust=-1}}},[9]={c(false,'New equipment'),c(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{c(false,'Figure it out (-12 en, +5 skill)'),Y{en=-12,skill=5}},{c(false,'Learn together (-5 en, +2 skill)'),Y{en=-5,skill=2,trust=2}},{c(false,'Keep to the old way'),Y{}}},
}local aB=c9[a_]h.pendingEvent={title=aB[1],desc=aB[2],opts={aB[3],aB[4],aB[5]}}else
h.pendingEvent={title=c(false,'Efficiency Idea at Work'),desc=c(false,
'You spotted a way to streamline work at '..f.employer..'. Drafting it raises your base pay!'),opts={{c(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()p.tx(function()b.energy=s(0,b.energy-12)
if(f.raises or 0)<3 then f.basePay=(f.basePay or f.weeklyPay)+3;f.raises=(f.raises or 0)+1 end
f.weeklyPay=h.effectivePay(b,f.basePay,f.craftId or 3)a.log(c(false,'Career'),c(false,'Pay raised to $'..f.weeklyPay..'/wk!'))
h.pendingEvent=nil
end)end},{c(false,'Share with coworkers (+trust)'),function()p.tx(function()b.mood=H((b.mood or 60)+8,0,100)for J,B in ipairs(aj.contacts)do if B.cid==f.cid then B.trust=H((B.trust or 20)+6,0,100)end end
h.pendingEvent=nil
end)end},{c(false,'Keep quiet (save energy)'),function()p.tx(function()h.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function h.closePayWeek(l)local f=h.current;local b=a.person
if not f or not b then return 0 end
local aZ=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bK=f.shiftsDone or 0
local S=y(f.weeklyPay*I(6,bK)/5*aZ)if S>0 and a.EduLaw and a.EduLaw.garnish then S=S-a.EduLaw.garnish(S)end
S=s(0,S-(f.owed or 0));f.owed=nil
b.cash=b.cash+S
f.shiftsDone=0
if bK==0 then
if(a.elapsed or 0)-(f.hireDay or 0)>=6 and(a.elapsed or 0)>(f.leaveUntil or 0)then
f.idle=(f.idle or 0)+1
if f.idle>=2 then
a.log(c(false,'Job'),c(false,'Dismissed for absence: '..f.employer..'.'))
if l then l.stopReason=c(false,'Dismissed: two weeks without a single shift.')end
h.quit()end
end
return S
end
f.idle=0
if bK<3 then return S end
f.weeksWorked=(f.weeksWorked or 0)+1
b.weeksExp=(b.weeksExp or 0)+1
if f.weeksWorked%4==0 then b.hasRec=true end
if b.stats then
local w=f.load==3 and 1 or f.load==2 and 2 or((f.craftId or 0)==16 or(f.craftId or 0)==15)and 5 or u.brainy(f.craftId)and 4 or 3
local bs=b.stats[w]or 5
a.Odds.xp(3);a.Odds.grow(w,bs<5 and 16 or bs<7 and 8 or 4)end
if f.weeksWorked==4 then
aj.addContact(c(false,'Supervisor ')..Z.mayor({originId=f.cid+3}),f.employer,f.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(f,l)end
return S
end
local function dG()local g=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not g or not e then a.screen='place';return end
local W=Z.econState and Z.econState(e)or{id='stable',tag=c(false,'Stable')}a.header(c(false,'Jobs'),m.title(e)..' · '..W.tag)a.tabs({c(false,'Trades'),c(false,'Offices'),c(false,'Town Hall'),c(false,'Region')})
local aU=a.filter or 1
if aU==4 then
a.bold(16,208,c(false,'From the papers: who is hiring now'),448,18)local ah=h.findRegionalLeads(g,nil)if#ah==0 then
a.wrap(c(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local O,P=a.pager(716,I(#ah,15),5)for ae=O,P do
local U=ah[ae];local i=236+(ae-O)*95
local eL=U.hasUni and c(false,' · Uni')or''a.card(8,i,464,88)a.bold(16,i+7,m.title(U.city)..' ['..U.econTag..'] · ~'..U.distKm..c(false,' km')..eL,322,17)
a.text(16,i+34,U.sample.title..' · $'..U.sample.weeklyPay..c(false,'/wk'),322,16)a.text(16,i+58,U.sample.employer..c(false,' · openings: ')..U.count,322,16)a.btn(338,i+18,124,52,c(false,'Travel >'),function()a.sel=U.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if h.current then
local f=h.current
local du=u.craftLevel(b,f.craftId or 3)local dt=u.craftWageBonusPct(b,f.craftId or 3)local bh=h.findPromotion()a.card(8,204,464,88)a.bold(16,208,(f.posTitle or b.jobTitle or c(false,'Job'))..' · '..h.tierLabel(f.tier or 1),320,16)
a.text(16,232,f.employer..' · $'..f.weeklyPay..' (+'..dt..'%)',320,16)local bB,bN=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(f)and a.Hands.take
if bB then a.btn(8,296,bN and 228 or 464,46,a.Runs.cur and c(false,'Your run')or bB=='call'and c(false,'Calls')or c(false,'Runs'),a.go('run'))end
if bN then a.btn(bB and 244 or 8,296,bB and 228 or 464,46,a.Hands.ready()and c(false,'A hard task')or c(false,'A hard task: later'),bN)end
a.text(16,256,u.craftName(f.craftId)..': '..du..'/100 · '..c(false,'Shifts ')..f.shiftsDone..'/5',320,15)
if bh then
a.btn(334,206,130,40,c(false,'Promotion'),function()a.confirm(c(false,'Take the promotion?'),bh.title..' · $'..bh.weeklyPay..c(false,'/wk. You earn $')..f.weeklyPay..'.',function()local C,an=h.apply(bh);a.err=not C and an or nil
end,c(false,'Accept'))end)end
a.btn(334,bh and 248 or 226,130,40,c(false,'Resign'),function()a.confirm(c(false,'Resign?'),f.employer..'. '..c(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
p.tx(function()h.quit()end)end,c(false,'Resign'))end)end
local ag=h.listVacancies(g,aU)local b3=h.current and 350 or 204
local eq=X((712-b3)/80)local cs,d7=a.pager(716,#ag,eq)local en=a.pageMax
local dO={'Грамота','Школа','Колледж','ВУЗ'}
local dP={'Basic','School','College','Univ.'}for w=cs,d7 do
local j=ag[w]if j then
local i=b3+(w-cs)*80
a.card(8,i,464,74)local dh=(j.bonusPct or 0)>0 and(' (+'..j.bonusPct..'%)')or''local dQ=(a.ru and dO or dP)[j.reqEdu or 1]
a.bold(16,i+6,j.title..' · $'..j.weeklyPay..c(false,'/wk')..dh,322,17)local d8=j.load==3 and c(false,'heavy')or j.load==2 and c(false,'on your feet')or c(false,'desk')a.text(16,i+29,j.employer..' · '..d8,322,16)a.text(16,i+50,c(false,'needs: ')..dQ..' · '..u.craftName(j.craftId),322,16)
a.btn(340,i+12,122,50,c(false,'Apply'),function()local C,N=h.apply(j)a.err=not C and N or nil
end)end
end
if en>1 then
elseif#ag<=1 then
local ad=b3+(#ag*80)+8
if#ag==0 then
a.wrap(c(false,
'No local openings in this category ('..W.tag..'). Regional newspaper job ads nearby:'),ad,444,20)ad=ad+70
else
a.bold(16,ad,c(false,'Newspaper ads — booming neighbor towns:'),448,16)ad=ad+26
end
local ah=h.findRegionalLeads(g,aU)for ae=1,I(2,#ah)do
local U=ah[ae]if ad+76<=712 then
a.card(8,ad,464,72)a.bold(16,ad+6,m.title(U.city)..' ['..U.econTag..'] · ~'..U.distKm..c(false,' km'),320,16)a.text(16,ad+34,U.sample.title..' · $'..U.sample.weeklyPay..c(false,'/wk'),320,15)
a.btn(336,ad+11,126,50,c(false,'Go >'),function()a.sel=U.hex;a.screen='trip'end)ad=ad+78
end
end
end
a.bottom(a.go('place'))end
function h.pack()local f=h.current
if not f then return''end
return table.concat({f.cid,f.roleId,bu(f.employer),f.weeklyPay,f.hireDay,f.shiftsDone,
f.weeksWorked,f.load,f.craftId or 3,f.basePay or f.weeklyPay,bu(f.posTitle or''),f.tier or 1,f.leaveUntil or 0},':')end
function h.unpack(T)h.current=nil;h.pendingEvent=nil;h.leaveCallback=nil
if not T or T==''then return end
local b={}for G in(T..':'):gmatch('([^:]*):')do b[#b+1]=G end
if#b>=8 and b[1]~=''then
local cS=tonumber(b[2])or 1
local r=a6[cS]or a6[1]local cK=(b[11]and b[11]~='')and bE(b[11])or c(r[4],r[5])h.current={cid=tonumber(b[1]),roleId=cS,employer=bE(b[3]),weeklyPay=tonumber(b[4]),hireDay=tonumber(b[5]),shiftsDone=tonumber(b[6]),
weeksWorked=tonumber(b[7]),load=tonumber(b[8]),craftId=tonumber(b[9])or r[10]or 3,basePay=tonumber(b[10])or tonumber(b[4]),posTitle=cK,tier=tonumber(b[12])or r[3]or 1,leaveUntil=tonumber(b[13])or 0,}if a.person then
a.person.job=h.current.roleId
a.person.jobTitle=cK..' · '..h.current.employer
end
end
end
a.Jobs=h
p.reg('jobs_career',{workShift=h.workShift,closePayWeek=h.closePayWeek,quit=h.quit,guardLeaveTown=h.guardLeaveTown,pack=h.pack,extra=function()local f=h.current or{}
return{ed=h.lastEventDay,ei=h.lastEventIdx,sd=f.lastShiftDay,idle=f.idle,raises=f.raises,ow=f.owed}end,setExtra=function(G)h.lastEventDay,h.lastEventIdx=G.ed or-30,G.ei or 0
if h.current then h.current.lastShiftDay,h.current.idle,h.current.raises=G.sd,G.idle or 0,G.raises or 0;h.current.owed=G.ow end
end,unpack=h.unpack,deal_cards=function(al)if h.current then
al[#al+1]={(h.current.posTitle or c(false,'Job'))..': $'..h.current.weeklyPay..c(false,'/wk (')..h.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dG,job_leave=dF},
})
end
do
local a=p.V
local X,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bu,bE,ap=a.L,a.esc,a.unesc,a.roll
local m,Z,aj,u,ak=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function cT(aL)local A=0
for q=1,6 do
local bf=m.near(aL,q)local r=bf and m.road(aL,bf)if r then
local cQ=type(r)=='number'and m.Roads()[r]or type(r)=='table'and r or nil
local cl=cQ and(tonumber(cQ[3])or 1)or 1
if cl>A then A=cl end
end
end
return A
end
local function b_(ab,aQ,F,aY)local dY,eD=a.hero,a.elapsed*24+(a.hour or 8)local C,l=a.Week.travel(ab,aQ)if not C then return false end
a.hero,a.sel,a.center=F,F,F
if a.Items then a.Items.onHexEnter(F)end
n.syncHere()m.updateRoutes()local g=m.S(F)if g then aj.onArrive(g);if ak then ak.swapActiveTown(g)end;a.screen='place'else a.screen='map'end
if l and l.stopReason then a.err=l.stopReason end
if a.Trip then a.Trip.met(ab)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(ab)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(aY,dY,F,eD)end
return true
end
n.ride=b_
local function d6(aL)if m.W(aL)~=nil then return true end
for q=1,6 do
local bf=m.near(aL,q)if bf and m.W(bf)~=nil then return true end
end
return false
end
function n.syncHere()local d_=a.Items and a.Items.hasItem(8)or false
local cw=false
local ce=false
if n.activeVid>0 then
local j=n.getVehicle(n.activeVid)
if not j or j.hex~=a.hero then n.activeVid=0 end
end
for J,j in ipairs(n.vehicles)do
if j.hex==a.hero then
if n.activeVid==0 and j.cond>0 then n.activeVid=j.id end
if j.kind=='boat'and j.cond>0 then cw=true end
if j.id==n.activeVid and j.cond>0 then
if j.kind=='car'and(j.fuel or 0)>0 then ce=true end
end
end
end
a.boat=d_ or cw
a.car=ce
end
function n.getVehicle(a5)for J,j in ipairs(n.vehicles)do if j.id==a5 then return j end end
return nil
end
function n.vehiclesAt(aL)
local D={}for J,j in ipairs(n.vehicles)do if j.hex==aL then D[#D+1]=j end end
return D
end
function n.cargoBonus()local j=n.getVehicle(n.activeVid)if not j or j.hex~=a.hero or j.cond<=0 then return 0,0 end
if n.spec and j.m then local cY=n.spec(j);return cY[11],cY[12]end
if j.kind=='car'then return 120,180 end
if j.kind=='cart'then return 60,90 end
if j.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(am,a4)local g=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not g or not e or e.ghost or not b then return false,c(false,'Unavailable')end
if am=='car'then
if not a4 and a.year<1930 then return false,c(false,'Auto dealerships open in 1930')end
if a4 and a.year<1922 then return false,c(false,'No used cars in this era yet')end
if not a4 and e.class<2 then return false,c(false,'Need a larger town')end
end
local ac=am=='cart'and 38 or am=='boat'and 46 or(a4 and 145 or 320)if b.cash<ac then return false,c(false,'Need ')..a.dollars(ac)end
return p.tx(function()b.cash=b.cash-ac
local a5=1
for J,j in ipairs(n.vehicles)do a5=s(a5,j.id+1)end
n.vehicles[#n.vehicles+1]={id=a5,kind=am,hex=a.hero,cond=a4 and 5 or 9,fuel=am=='car'and(a4 and 8 or 20)or 0,}n.activeVid=a5
n.syncHere()return true
end)end
function n.refuelOrRepair(j)local b=a.person
if not j or not b then return false end
local a3=n.tank and n.tank(j)or 20
if j.kind=='car'and(j.fuel or 0)<a3 then
if b.cash<5 then return false,c(false,'Need $5 for fuel')end
return p.tx(function()b.cash=b.cash-5;j.fuel=a3;n.syncHere();return true end)end
if j.cond<9 then
local cy=a.Items and a.Items.hasItem(9)local _=cy and 0 or n.fixCost and n.fixCost(j)or 14
if b.cash<_ then return false,c(false,'Need parts or $').._ end
return p.tx(function()if cy then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else b.cash=b.cash-_ end
j.cond=I(10,j.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(F)return a.Way.start('ride',F)end
n.roadClass,n.shore=cT,d6
function n.listTickets(aJ,aw)
local as,aG=m.Cities()[aJ],m.Cities()[aw]if not as or not aG or as.ghost or aG.ghost or aJ==aw then return{}end
local eQ,eS=m.xy(as.cells[1]);local eR,eT=m.xy(aG.cells[1])local aA=s(1,math.abs(eQ-eR)+math.abs(eS-eT))local D={}if as.roadNet and as.roadNet==aG.roadNet and aA<=45 then
local bj=ap(aJ*13+aw,(a.elapsed or 0)+101,6)-1
local bd=s(2,y(aA*(a.year>=1955 and 0.45 or 0.75)))local bW=bd>10
local bc=s(3,y(aA*0.45))+(bW and 4 or 0)D[#D+1]={mode='bus',tag=bW and c(false,'With overnight')or c(false,'Cheaper'),
title=c(false,'Coach line'),fare=bc,hours=bd,overnight=bW,seats=bj,toCid=aw}end
if as.railNet and as.railNet==aG.railNet then
local dX=not as.station or not aG.station
if dX then
D[#D+1]={mode='freight',tag=c(false,'Freight spur'),
title=c(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=aw}else
local bj=ap(aJ*19+aw,(a.elapsed or 0)+202,8)local bd=s(1,y(aA*(a.year>=1955 and 0.28 or 0.40)))local bc=s(5,y(aA*0.70))
D[#D+1]={mode='rail',tag=c(false,'Fastest overland'),title=c(false,'Passenger train'),fare=bc,hours=bd,overnight=bd>12,seats=bj,toCid=aw}end
end
if a.year>=1938 and as.class>=3 and aG.class>=3 and aA>=10 then
local bj=ap(aJ*29+aw,(a.elapsed or 0)+303,5)-1
local bc=s(18,y(aA*1.65))D[#D+1]={mode='air',tag=c(false,'Fastest'),title=c(false,'Regional flight'),fare=bc,hours=s(1,y(aA*0.12)),overnight=false,seats=bj,toCid=aw
}end
return D
end
function n.buyTicket(E)local b=a.person
if not E or E.seats<=0 then return false,c(false,'Sold out for today')end
if b.cash<E.fare then return false,c(false,'Not enough cash for ticket')end
return p.tx(function()
b.cash=b.cash-E.fare
local dp=ap(E.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if E.mode=='air'and dp<=10 then
b.cash=b.cash+E.fare
a.Week.travel(1)return false,c(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local dB=m.Cities()[E.toCid]b.energy=s(0,b.energy-I(16,s(2,E.hours)))b_(E.hours,'ride',dB.cells[1],E.mode)return true
end)end
function n.checkHitchhike()
local cU=cT(a.hero)if cU<=0 and not m.city(a.hero)then
return false,c(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,c(false,'Nobody drives at night. Find a place to sleep.')end
local cA=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cA then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local b=a.person
local dS=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local et=cU*10
local dr=((b.stats and b.stats[5]or 5)-5)*4
local dj=u.curVolume(b)>35 and-18 or 0
local ds=H(dS+et+dr+dj,5,85)local r=ap(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local C=r<=ds
local F=nil
if C then
local aK,au=m.city(a.hero),{}for g,B in ipairs(m.Cities())do
if not B.ghost and g~=m.S(a.hero)and(not aK or aK.roadNet==B.roadNet)then
local b5=m.routeSteps(B.cells[1])if b5 and b5>=2 and b5<=10 then au[#au+1]=B.cells[1]end
end
end
for J,o in ipairs(au)do if o==a.sel then F=o end end
F=F or au[ap(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),s(1,#au))]if not F then C=false end
end
local N=C and(c(false,'Driver offered a lift to ')..m.shortPlace(F))
or c(false,'No one stopped this hour (wait 1h to try again).')n.hitchKey=cA
n.hitchRes={ok=C,msg=N,destHex=F}return C,N,F
end
local function cu(F,by)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(F,by)else by()end
end
local function dJ()local b=a.person;local g=m.S(a.hero);local e=m.city(a.hero)n.syncHere()a.header(c(false,'Travel'),m.shortPlace(a.hero))
a.tabs({c(false,'Tickets'),c(false,'Vehicles'),c(false,'Hitchhike')})if a.filter==1 then
local aW=m.S(a.sel)if not g then
a.wrap(c(false,'Ticket offices are only in settlements.'),216,444,26)elseif not aW or aW==g then
a.bold(16,210,c(false,'Where you can go from here:'),448,19)local aP={}for x,B in ipairs(m.Cities())do
if x~=g and not B.ghost then
local A
for J,E in ipairs(n.listTickets(g,x))do if E.seats>=0 and(not A or E.fare<A.fare)then A=E end end
if A then aP[#aP+1]={B,A}end
end
end
table.sort(aP,function(G,i)return G[2].fare<i[2].fare end)if#aP==0 then a.wrap(c(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local O,P=a.pager(716,#aP,7)for w=O,P do
local B,E=aP[w][1],aP[w][2]local i=242+(w-O)*67
a.card(8,i,464,62,function()a.sel=B.cells[1];a.page=1 end)a.bold(16,i+7,m.title(B),330,20)a.text(16,i+35,E.title..' · ~'..E.hours..c(false,' h')..' · '..m.title(m.Countries()[B.country]),340,16)
a.bold(366,i+18,c(false,'from $')..E.fare,96,20,true)end
else
a.bold(16,212,c(false,'To ')..m.title(m.Cities()[aW]),290,21)a.btn(320,206,152,42,c(false,'Other towns'),function()a.sel=a.hero end)local cC=n.listTickets(g,aW)
if#cC==0 then
a.wrap(c(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for ae,E in ipairs(cC)do
local i=258+(ae-1)*96
a.card(8,i,464,88)a.bold(16,i+8,E.title,316,20)if E.seats<0 then
a.text(16,i+42,c(false,'No passenger service'),316,18)else
a.text(16,i+36,'$'..E.fare..' · '..c(false,'takes ')..E.hours..c(false,' h')..(E.overnight and c(false,', overnight')or''),316,18)
a.text(16,i+60,E.seats>0 and(c(false,'seats left: ')..E.seats)or c(false,'sold out today'),316,17)if E.seats>0 then
a.btn(334,i+16,128,56,c(false,'Buy'),function()cu(m.Cities()[E.toCid].cells[1],function()local C,N=n.buyTicket(E)
if not C then a.err=N end
end)end)end
end
end
end
elseif a.filter==2 then
local aK=n.vehiclesAt(a.hero)local i=208
local O,P=a.pager(716,#aK,3)for ae=O,P do
local j=aK[ae]local a3=n.tank(j)a.card(8,i,464,108)a.bold(16,i+7,n.name(j)..(j.id==n.activeVid and c(false,' · in use')or''),448,20)
a.text(16,i+33,c(false,'condition ')..j.cond..'/10'..(j.kind=='car'and(c(false,' · fuel ')..j.fuel..'/'..a3)or'')..c(false,' · cargo +')..n.spec(j)[11]..c(false,' kg'),448,17)local G=12
local function b2(bR,by)a.btn(G,i+56,150,46,bR,by);G=G+152 end
if j.kind=='car'and j.fuel<a3 or j.cond<9 then
b2(j.kind=='car'and j.fuel<a3 and c(false,'Fuel $5')or a.Items and a.Items.hasItem(9)and c(false,'Repair: parts')or c(false,'Repair $')..n.fixCost(j),function()n.activeVid=j.id;local C,an=n.refuelOrRepair(j);a.err=not C and an or nil
end)end
if j.id~=n.activeVid then b2(c(false,'Use it'),function()p.tx(function()n.activeVid=j.id;n.syncHere();m.updateRoutes()end)end)end
if g then
b2(c(false,'Sell $')..n.value(j),function()a.confirm(c(false,'Sell: ')..n.name(j)..'?',c(false,'You will get ')..a.dollars(n.value(j))..'.',function()a.Market.sellVehicle(j)end,c(false,'Sell'))
end)end
i=i+114
end
if#aK==0 then i=a.wrap(c(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if g and e and not e.ghost then
a.btn(8,574,464,62,c(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#n.vehicles>#aK then a.btn(8,644,464,62,c(false,'Where the rest is: my places'),a.go('spots'))end
else
local C,N,F=n.checkHitchhike()local i=a.wrap(N,216,444,26)if C and F then
a.btn(8,i+16,464,64,c(false,'Take the ride to ')..m.shortPlace(F),function()
cu(F,function()p.tx(function()u.gainCraft(b,8,0)b_(I(12,s(2,(m.routeSteps(F)or 3))),'ride',F,'lift')end)end)end)i=i+80
end
a.btn(8,i+16,464,64,c(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then b.energy=s(0,b.energy-3)end
end)end
a.bottom(a.go(g and'place'or'map'))end
function n.tripOptions(eU)n.syncHere()local j=n.getVehicle(n.activeVid)if j and j.hex==a.hero and j.cond>0 then
local bg=c(false,'Go by: ')..n.name(j)
a.btn(8,I(600,eU+8),464,62,bg,function()local cX=function()local C,an=n.driveTo(a.sel)if not C then a.err=an end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,cX)else cX()end
end)return true
end
end
function n.pack()
local cd={}for J,j in ipairs(n.vehicles)do
cd[#cd+1]=table.concat({j.id,j.kind,j.hex,j.cond,j.fuel or 0},':')end
return n.activeVid..'|'..table.concat(cd,',')..'|'end
function n.unpack(T)n.vehicles,n.activeVid={},0
if not T or T==''then return end
local df,eO=T:match('^(%d+)|([^|]*)|(.*)$')n.activeVid=tonumber(df)or 0
for ax in(eO or''):gmatch('[^,]+')do
local x,bQ,bO,bJ,dU=ax:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if x then
n.vehicles[#n.vehicles+1]={id=tonumber(x),kind=bQ,hex=tonumber(bO),cond=tonumber(bJ),fuel=tonumber(dU)}
end
end
n.syncHere()end
a.Transit=n
p.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dJ,},})
end
