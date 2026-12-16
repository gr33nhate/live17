local p=L17
do
local a=p.V
local V,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bx,bK=a.L,a.esc,a.unesc
local m,_,aj,u,ak=a.World,a.Civic,a.Know,a.Hero,a.Store
local ai={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local dh={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local d={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}function d.catalog()return ai end
function d.def(x)return ai[x]end
function d.note(x)local S=dh[x];return S and c(S[1],S[2])or''end
function d.shiftRelief(f)return f and(f.load or 1)>=2 and d.hasItem(3)and 4 or 0 end
function d.bagWeight()
local bp=0
for x,aE in pairs(d.bag)do
local q=ai[x]if q and not q[9]and x~=1 and x~=2 and x~=7 then bp=bp+q[4]*aE end
end
return bp
end
function d.bagVolume()local g=0
for x,aE in pairs(d.bag)do
local q=ai[x]if q and not q[9]and x~=1 and x~=2 and x~=7 then g=g+q[5]*aE end
end
return g
end
function d.hasItem(x)local b=a.person
if x==1 then return(b and b.rations or 0)>0 end
if x==2 then return(b and b.meds or 0)>0 end
if x==7 then return b and b.tent==true end
return(d.bag[x]or 0)>0
end
function d.initTownState(h)local e=m.Cities()[h]
local v={cid=h,dirty=false,stock={},locker={},cash=e and(80+e.class*90)or 100}for J,q in ipairs(ai)do
if a.year>=q[7]then
local aG=(e and e.ghost)and 0 or(e and e.class==1 and q[8]>4 and q[8]~=7)and 0 or(3+(h+q[1])%6)v.stock[q[1]]=aG
end
end
return v
end
function d.packTownState(v)local b7,b8={},{}for w,g in pairs(v.stock or{})do b7[#b7+1]=w..':'..g end
for w,g in pairs(v.locker or{})do if g>0 then b8[#b8+1]=w..':'..g end end
return(v.cash or 100)..'|'..table.concat(b7,',')..'|'..table.concat(b8,',')end
function d.unpackTownState(h,U)
local v=d.initTownState(h)local cr,eo,ep=(U or''):match('^(%d+)|([^|]*)|(.*)$')if not cr then return v end
v.cash=tonumber(cr)or 100;v.stock={};v.locker={}for ay in eo:gmatch('[^,]+')do local w,g=ay:match('^(%d+):(%d+)$');if w then v.stock[tonumber(w)]=tonumber(g)end end
for ay in ep:gmatch('[^,]+')do local w,g=ay:match('^(%d+):(%d+)$');if w then v.locker[tonumber(w)]=tonumber(g)end end
return v
end
function d.localPrice(e,bg)local a0=1.0
if e and e.now>0 then
for J,bS in ipairs(e.items)do
if(bS==9 and bg[8]==3)or(bS==10 and bg[1]==2)or(bS==26 and bg[1]==5)then
a0=0.8
end
end
end
if a.Events and a.Events.priceMult then a0=a0*a.Events.priceMult(e,bg[1])end
return s(1,y(bg[6]*a0))end
function d.buy(h,L,cg)local b=a.person;local q=ai[L]local e=m.Cities()[h]if not b or not q or not e or e.ghost or a.year<q[7]then return false,c(false,'Unavailable')end
local v=ak.swapActiveTown(h)if(v.stock[L]or 0)<=0 then return false,c(false,'Out of stock')end
local ac=d.localPrice(e,q)if b.cash<ac then return false,c(false,'Not enough money')end
if q[9]and q[9]<=(b.bagType or 0)then return false,c(false,'Your bag is already as good.')end
if L==7 and b.tent and not cg then return false,c(false,'You already have a tent.')end
if not cg and not q[9]then
if u.curWeight(b)+q[4]>u.maxWeight(b)then return false,c(false,'Too heavy (send to storage)')end
if u.curVolume(b)+q[5]>u.maxVolume(b)then return false,c(false,'Not enough bag volume')end
end
return p.tx(function()b.cash=b.cash-ac
v.stock[L]=v.stock[L]-1
v.cash=v.cash+ac
v.dirty=true
if cg then
v.locker[L]=(v.locker[L]or 0)+1
elseif q[9]then
b.bagType=s(b.bagType or 0,q[9])elseif L==1 then b.rations=(b.rations or 0)+1
elseif L==2 then b.meds=(b.meds or 0)+1
elseif L==7 then b.tent=true
else d.bag[L]=(d.bag[L]or 0)+1 end
aj.record(h,'item_'..L,'$'..ac,c(false,'shop'),true)return true
end)end
function d.sell(h,L)local b=a.person;local q=ai[L];local e=m.Cities()[h]if not b or not q or not e or e.ghost or not d.hasItem(L)then return false end
local v=ak.swapActiveTown(h)local b4=s(1,V(d.localPrice(e,q)*0.55))if(v.cash or 0)<b4 then return false,c(false,'Shop out of cash')end
return p.tx(function()if L==1 then b.rations=b.rations-1
elseif L==2 then b.meds=b.meds-1
elseif L==7 then b.tent=false
else
d.bag[L]=d.bag[L]-1
if d.bag[L]<=0 then d.bag[L]=nil end
end
b.cash=b.cash+b4
v.cash=v.cash-b4
v.stock[L]=(v.stock[L]or 0)+1
v.dirty=true
return true
end)end
function d.weeklyRoomRent(e)
local cK=_.monthlyRoomRent(e)if not cK then return nil end
return s(4,y(cK*7/30))end
function d.startLease(h,an)local b=a.person;local e=m.Cities()[h]if not b or not e or e.ghost then return false end
local aD=b.rentDebt or 0
if aD>0 and b.cash>=aD then p.tx(function()b.cash=b.cash-aD;b.rentDebt=0;a.lastMsg=c(false,'The old housing debt is paid: ')..a.dollars(aD);a.err=a.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,c(false,'Pay your housing debt first: ')..a.dollars(b.rentDebt)end
local bs=d.weeklyRoomRent(e)if not bs then return false end
local bM=an=='dorm'and s(3,y(bs*0.65))
or an=='apt'and y(bs*1.65)or bs
local aY=an=='dorm'and 0 or bM
if b.cash<aY then return false,c(false,'1-week deposit needed: ')..a.dollars(aY)end
return p.tx(function()if d.lease then d.terminateLease()end
b.cash=b.cash-aY
d.lease={cid=h,kind=an or'room',weekly=bM,monthly=bM*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=aY,nightsLived=0}b.housing='rent';b.homeCid=h
aj.record(h,'rent','$'..bM..c(false,'/wk'),c(false,'lease'),true)
return true
end)end
function d.accrueRentNight()local z=d.lease
if not z then return 0 end
local az=z.weekly or s(4,y((z.monthly or 28)/4))z.weekly=az
z.unpaidExact=(z.unpaidExact or 0.0)+(az/7.0)z.nightsLived=(z.nightsLived or 0)+1
if z.nightsLived%7==0 then
return d.settleAccruedRent()end
return 0
end
function d.settleAccruedRent()local z=d.lease;local b=a.person
if not z or not b then return 0 end
local bc=y(z.unpaidExact-1e-9)if bc<=0 then return 0 end
z.unpaidExact=s(0.0,z.unpaidExact-bc)local cO=I(b.cash,bc)
b.cash=b.cash-cO
local a3=bc-cO
if a3>0 then
local cy=I(z.deposit or 0,a3)z.deposit=(z.deposit or 0)-cy
a3=a3-cy
if a3>0 then b.rentDebt=(b.rentDebt or 0)+a3 end
end
return bc
end
function d.terminateLease()local z=d.lease;local b=a.person
if not z or not b then return 0 end
local cw=math.ceil((z.unpaidExact or 0)-1e-6)local au=(z.deposit or 0)-cw
if au>=0 then
b.cash=b.cash+au
else
local aD=-au
local T=I(b.cash,aD)b.cash=b.cash-T
if aD>T then b.rentDebt=(b.rentDebt or 0)+(aD-T)end
end
d.lease=nil
d.syncHousing()a.dirty=true
return cw
end
function d.onHexEnter(ei)local eh=m.S(ei)if d.lease and eh~=d.lease.cid and not(a.Trip and a.Trip.cur)and not(a.Runs and a.Runs.cur)then
local dr=d.terminateLease()
if ak then
ak.pushPagedEntry(a.logbook,'logPages','lg',a.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..dr)end
end
d.syncHousing()end
function d.syncHousing()local b=a.person
if not b then return end
local h=m.S(a.hero)local af=h and d.ownedHome[h]if a.Trip and a.Trip.hotel(h)then b.housing,b.homeCid='hotel',0
elseif d.lease and d.lease.cid==h then b.housing,b.homeCid='rent',h
elseif af and not af.tenant then b.housing,b.homeCid='own',h
elseif h and h==b.home and not b.noKin then b.housing,b.homeCid='relatives',h
else b.housing,b.homeCid='none',0 end
end
function d.homePrice(e)local az=d.weeklyRoomRent(e)if not az then return nil end
local Y=_.econState(e)return y(az*144*(Y.id=='boom'and 1.2 or Y.id=='decline'and 0.7 or 1))
end
function d.buyHome(h)local b=a.person;local e=m.Cities()[h]if not b or not e or e.ghost or d.ownedHome[h]then return false end
local ac=d.homePrice(e)if not ac then return false,c(false,'No houses for sale here.')end
if b.cash<ac then return false,c(false,'The house costs ')..a.dollars(ac)end
return p.tx(function()if d.lease and d.lease.cid==h then d.terminateLease()end
b.cash=b.cash-ac
local cW=_.monthlyRoomRent(e)or 40
d.ownedHome[h]={cond=8,upkeep=s(4,y(cW*0.18)),tenant=false,rentRate=cW}d.syncHousing()
a.log(c(false,'Home'),c(false,'Bought a house in '..m.title(e)..' for '..a.dollars(ac)..'.'))return true
end)end
function d.homeValue(h,o)o=o or d.ownedHome[h]local e=m.Cities()[h]
return o and V((d.homePrice(e)or 200)*(o.f or 1)*(0.3+0.05*o.cond))or 0
end
function d.repairCost(h,o)o=o or d.ownedHome[h];return s(4,V((d.homePrice(m.Cities()[h])or 300)*0.025*(o and o.f or 1)))end
d.flats={}function d.props(h)
local D={}if d.ownedHome[h]then D[1]=d.ownedHome[h]end
for J,o in ipairs(d.flats)do if o.cid==h then D[#D+1]=o end end
return D
end
function d.allProps()local D={}for h,o in pairs(d.ownedHome)do D[#D+1]={h,o}end
for J,o in ipairs(d.flats)do D[#D+1]={o.cid,o}end
return D
end
function d.addProp(h,o)if d.ownedHome[h]then o.cid=h;d.flats[#d.flats+1]=o else o.cid=nil;d.ownedHome[h]=o end
d.syncHousing()return o
end
function d.removeProp(h,o)if d.ownedHome[h]==o then
d.ownedHome[h]=nil
for w,ab in ipairs(d.flats)do if ab.cid==h then table.remove(d.flats,w);ab.cid=nil;d.ownedHome[h]=ab;break end end
else for w,ab in ipairs(d.flats)do if ab==o then table.remove(d.flats,w);break end end end
d.syncHousing()end
function d.moveInto(h,o)
local ar=d.ownedHome[h]if ar~=o then
for w,ab in ipairs(d.flats)do if ab==o then table.remove(d.flats,w);break end end
o.cid=nil;d.ownedHome[h]=o
if ar then ar.cid=h;d.flats[#d.flats+1]=ar end
end
o.tenant,o.mode=false,nil
if d.lease and d.lease.cid==h then d.terminateLease()end
d.syncHousing()end
function d.rentIncome(o,e,bD)bD=bD or o.mode
if bD=='rooms'or bD=='beds'then return a.Home.roomIncome(o,e)end
local bL=o.up or{}local w=(o.f or 1)*(0.5+0.06*o.cond)*(1+(bL.furn and 0.2 or 0)+(bL.pipes and 0.12 or 0)+(bL.power and 0.08 or 0)+(bL.stove and 0.05 or 0))
return s(1,V((d.weeklyRoomRent(e)or 6)*w+0.5))end
function d.week(b,l)for J,aC in ipairs(d.allProps())do
local h,o=aC[1],aC[2]local e=m.Cities()[h]b.cash=s(0,b.cash-s(1,y(o.upkeep/4)))if o.tenant and e and not e.ghost and o.cond>=3 then
local cE=d.rentIncome(o,e)b.cash=b.cash+cE
if l then l.earned=l.earned+cE end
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
local T=I(b.cash,b.rentDebt);b.cash=b.cash-T;b.rentDebt=b.rentDebt-T
end
if b.rentDebt>=2*(z.weekly or 8)then
d.terminateLease()a.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if l then l.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif l and b.rentDebt>0 then
l.stopReason=c(false,'The landlord demands unpaid rent: ')..a.dollars(b.rentDebt)
end
end
end
local function eG(v,x)local b,q=a.person,ai[x]if(x==7 and b.tent)then a.err=c(false,'You already have a tent.');return end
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
local function dN()local h=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not h or not e then a.screen='place';return end
local v=ak.swapActiveTown(h)a.header(c(false,'Shops'),c(false,'Bag ')..u.curWeight(b)..'/'..u.maxWeight(b)..c(false,' kg, ')..u.curVolume(b)..'/'..u.maxVolume(b)..c(false,' L  ·  shop cash $')..(v.cash or 0))
local aG={}for J,q in ipairs(ai)do
if a.year>=q[7]and((v.stock[q[1]]or 0)>0 or d.hasItem(q[1]))then aG[#aG+1]=q end
end
if#aG==0 then a.wrap(c(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local O,Q=a.pager(630,#aG,6)for w=O,Q do
local q=aG[w]local j=72+(w-O)*92
local cQ=d.localPrice(e,q)local aE=v.stock[q[1]]or 0
local cA=d.hasItem(q[1])a.card(8,j,464,86)a.bold(16,j+5,c(q[2],q[3]),300,19)a.text(318,j+7,q[4]..c(false,' kg · ')..q[5]..c(false,' L'),146,16,true)
a.text(16,j+27,d.note(q[1]),440,16)a.text(16,j+56,aE..c(false,' left')..(cA and c(false,'  · owned')or''),124,16)if cA and not q[9]then
a.btn(144,j+44,114,40,c(false,'Sell $')..s(1,V(cQ*0.55)),function()local C,N=d.sell(h,q[1]);a.err=not C and(N or c(false,'Not bought here.'))or nil
end)end
if aE>0 then
a.btn(260,j+44,98,40,c(false,'Store it'),function()local C,N=d.buy(h,q[1],true);a.err=C and c(false,'Bought and put in storage (Housing).')or N
end)a.btn(360,j+44,110,40,c(false,'Buy $')..cQ,function()
local C,N=d.buy(h,q[1],false);a.err=not C and N or nil
end)end
end
a.bottom(a.go('place'))end
local function dJ()local h=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not h or not e then a.screen='place';return end
d.syncHousing()
local aA=d.weeklyRoomRent(e)or 8
local v=ak.swapActiveTown(h)local J,bm,a4=a.Week.shelterInfo(b)a.header(c(false,'Housing'),c(false,'Now: ')..bm..'  ·  +'..a4..c(false,' a night'))local bk=d.props(h)
a.tabs({c(false,'Where I live'),c(false,'My property')..(#bk>0 and' · '..#bk or''),c(false,'Storage')})local z=d.lease
local af=d.ownedHome[h]local j=208
if a.filter==1 then
if(b.rentDebt or 0)>0 then
a.btn(8,j,464,54,c(false,'Pay housing debt: $')..b.rentDebt,function()
if b.cash<=0 then a.err=c(false,'No money.');return end
p.tx(function()local G=I(b.cash,b.rentDebt);b.cash=b.cash-G;b.rentDebt=b.rentDebt-G end)end)j=j+62
end
if z and z.cid==h then
local az=z.weekly or aA
a.card(8,j,464,62)a.bold(16,j+6,(z.kind=='dorm'and c(false,'Dorm bed')or z.kind=='apt'and c(false,'Rented flat')or c(false,'Room'))..' · $'..az..c(false,'/wk'),444,19)
a.text(16,j+34,c(false,'Due so far $')..math.ceil(z.unpaidExact-1e-6)..c(false,'  ·  deposit $')..(z.deposit or 0),444,17)j=j+70
a.btn(8,j,464,54,c(false,'Move out (settled by days)'),function()a.confirm(c(false,'Move out?'),c(false,'The lease ends and the deposit covers what is due.')..((af or h==b.home and not b.noKin)and''or c(false,' You will have no bed here.')),function()p.tx(d.terminateLease)end,c(false,'Move out'))
end)j=j+66
if af then a.wrap(c(false,'Meanwhile your own property can be let: see My property.'),j,444,23)end
else
if af and not af.tenant then
a.card(8,j,464,62,function()a.estate=af;a.screen='estate'end)
a.bold(16,j+6,c(false,'At home: ')..a.Market.homeName(af),420,19)a.text(16,j+34,c(false,'condition ')..af.cond..c(false,'/10 · tap to manage'),420,17)a.bold(446,j+18,'›',22,26)j=j+70
elseif b.housing=='relatives'then j=a.wrap(c(false,'You live with relatives, free. You may also rent.'),j,444,23)+8
elseif af then j=a.wrap(c(false,'Your own place is let. Rent something simpler or move back in from My property.'),j,444,23)+8 end
local av={{'dorm',c(false,'Dorm bed'),s(3,y(aA*0.65)),0,'+60'},
{'room',c(false,'Room'),aA,aA,'+75'},{'apt',c(false,'Apartment'),y(aA*1.65),y(aA*1.65),c(false,'+75, calmer')},}for J,ap in ipairs(av)do
a.card(8,j,464,62)a.bold(16,j+6,ap[2]..' · $'..ap[3]..c(false,'/wk'),320,19)
a.text(16,j+34,c(false,'energy ')..ap[5]..(ap[4]>0 and c(false,' · deposit $')..ap[4]or c(false,' · no deposit')),320,16)a.btn(350,j+6,116,50,c(false,'Rent'),function()local C,ao=d.startLease(h,ap[1]);a.err=not C and ao or nil
end)j=j+68
end
end
if d.homePrice(e)and p.screens.homes then a.btn(8,700,464,60,c(false,'Buy: flats and houses'),a.go('homes'))end
elseif a.filter==2 then
if#bk==0 then a.wrap(c(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local O,Q=a.pager(640,#bk,5)for w=O,Q do
local o=bk[w]local bq=208+(w-O)*84
a.card(8,bq,464,78,function()a.estate=o;a.screen='estate'end)a.bold(18,bq+8,a.Market.homeName(o),300,20)a.bold(322,bq+8,c(false,'cond. ')..o.cond..'/10',120,18,true)
a.text(18,bq+42,o.tenant and o.cond>=3 and(((o.mode=='beds'or o.mode=='rooms')and c(false,'let by the room · +$')or c(false,'let to a family · +$'))..d.rentIncome(o,e)..c(false,'/wk'))or o==af and b.housing=='own'and(c(false,'you live here')..(a.Home.roomIncome(o,e)>0 and c(false,' · lodgers +$')..a.Home.roomIncome(o,e)or''))or a.Home.roomIncome(o,e)>0 and c(false,'rooms let · +$')..a.Home.roomIncome(o,e)or c(false,'empty, costs only'),420,18)
a.bold(446,bq+26,'›',22,26)end
if d.homePrice(e)and p.screens.homes then a.btn(8,700,464,60,c(false,'Buy more'),a.go('homes'))end
else
a.bold(16,j,c(false,'Stored in this town'),448,18)j=j+30
local a_={}for x,aE in pairs(v.locker or{})do if aE>0 then a_[#a_+1]=x end end
table.sort(a_)if#a_==0 then a.wrap(c(false,'Empty. Send things here from the shop.'),j,448,24)end
local O,Q=a.pager(716,#a_,8)for w=O,Q do
local x=a_[w];local q=ai[x]a.btn(8,j+(w-O)*58,464,52,c(false,'Take: ')..c(q[2],q[3])..' x'..v.locker[x],function()eG(v,x)end)
end
end
a.bottom(a.go('place'))end
function d.pack()local Q={}for w,g in pairs(d.bag)do if g>0 then Q[#Q+1]=w..':'..g end end
local z=d.lease
local ec=z and table.concat({z.cid,z.kind,z.weekly or 8,z.startDay,string.format('%.4f',z.unpaidExact or 0),z.deposit or 0},':')or''
local b2={}for h,o in pairs(d.ownedHome)do
b2[#b2+1]=table.concat({h,o.cond,o.upkeep,o.tenant and 1 or 0,o.rentRate},':')end
return table.concat(Q,',')..'|'..ec..'|'..table.concat(b2,',')end
function d.unpack(U)d.bag,d.lease,d.ownedHome,d.flats={},nil,{},{}
if not U or U==''then return end
local ds,b0,en=U:match('^([^|]*)|([^|]*)|(.*)$')for ay in(ds or''):gmatch('[^,]+')do local w,g=ay:match('^(%d+):(%d+)$');if w then d.bag[tonumber(w)]=tonumber(g)end end
if b0 and b0~=''then
local h,bX,az,ez,eO,aY=b0:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')
if h then
local dc=tonumber(az)d.lease={cid=tonumber(h),kind=bX,weekly=dc,monthly=dc*4,startDay=tonumber(ez),unpaidExact=tonumber(eO),deposit=tonumber(aY)}end
end
for ay in(en or''):gmatch('[^,]+')do
local h,bP,eP,eH,ex=ay:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
if h then d.ownedHome[tonumber(h)]={cond=tonumber(bP),upkeep=tonumber(eP),tenant=eH=='1',rentRate=tonumber(ex)}end
end
end
a.Items=d
p.reg('items_housing',{bagWeight=d.bagWeight,bagVolume=d.bagVolume,weeklyRoomRent=d.weeklyRoomRent,
initTownState=d.initTownState,packTownState=d.packTownState,unpackTownState=d.unpackTownState,accrueRentNight=d.accrueRentNight,settleAccruedRent=d.settleAccruedRent,terminateLease=d.terminateLease,onHexEnter=d.onHexEnter,
pack=d.pack,unpack=d.unpack,week_end=d.week,extra=function()local c8={}for h,o in pairs(d.ownedHome)do c8[h]=o.wear or 0 end
return{fl=d.flats,wear=c8,nights=d.lease and d.lease.nightsLived or nil}end,setExtra=function(G)
d.flats=G.fl or{}for h,bp in pairs(G.wear or{})do if d.ownedHome[h]then d.ownedHome[h].wear=bp end end
if d.lease then d.lease.nightsLived=G.nights or 0 end
end,deal_cards=function(al)if d.lease then
local e=m.Cities()[d.lease.cid]
al[#al+1]={c(false,'Lease (')..(e and m.title(e)or'?')..'): $'..(d.lease.weekly or 8)..c(false,'/wk · due $')..y(d.lease.unpaidExact),a.go('housing')}end
end,screens={shop=dN,housing=dJ},
})
end
do
local a=p.V
local V,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c=a.L
local m,u,ak=a.World,a.Hero,a.Store
local k={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function k.shelterInfo(b)local h=m.S(a.hero)local d=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),p.cfg.sleepDorm
end
if d and d.syncHousing then d.syncHousing()end
if b.housing=='hotel'then return'home',c(false,'Hotel'),p.cfg.sleepHome end
if h and(b.housing=='relatives'or b.housing=='rent'or b.housing=='own')then
if b.housing=='rent'and d and d.lease and d.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),p.cfg.sleepDorm
end
local bi=b.housing=='own'and c(false,'Own home')
or b.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bi,p.cfg.sleepHome
elseif b.tent then
return'tent',c(false,'Tent'),p.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),p.cfg.sleepOpen
end
function k.shiftEnergyCost()local f=a.Jobs and a.Jobs.current
if not f then return 0 end
local bd=(f.load==1 and 3 or f.load==2 and 5 or 7)+(k.tempo=='hard'and 2 or 0)return bd*8+(u.trait(a.person,'lame')and f.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(f)or 0)
end
local function aJ(b)local f=a.Jobs and a.Jobs.current
local h=f and f.craftId or nil
return{startCash=b.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=b.health,startEnergy=b.energy,startSatiety=b.satiety,startStress=b.stress or 0,craftId=h,startCraft=h and u.craftLevel(b,h)or 0,}end
function k.dayLimit()local aU=a.Jobs and a.Jobs.current
local bt=aU and a.weekday()<=5 and aU.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(aU.leaveUntil or 0)
return bt and 15*60 or 23*60,bt
end
function k.minutesLeft()return k.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function k.spend(cJ)if k.minutesLeft()<cJ then
local J,bt=k.dayLimit()a.err=bt and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local ao=(a.hour or 8)*60+(a.minute or 0)+cJ
a.hour,a.minute=V(ao/60),ao%60
a.dirty=true
return true
end
local df={[2]=31,[4]=42,[7]=56}
function k.dailyBurn(l)local b_=l and l.loadToday or 1
return(b_==3 and 34 or b_==2 and 31 or 28)+(b_>0 and k.tempo=='hard'and l and l.loadToday and 2 or 0)end
local function dH(b,l)local dt=k.dailyBurn(l)l.loadToday=nil
local R=0
local aF=a.Jobs and a.Jobs.current
local cR=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if cR then R=29
elseif m.S(a.hero)and b.cash>=2 then
local a2=k.foodPlan
local c6=(8-a.weekday())%7+1
if a2>2 and b.cash<a2*c6 then a2=b.cash>=4*c6 and 4 or 2 end
local dF=a.Events and a.Events.foodExtra()or 0
local aa=I(b.cash,a2+dF)b.cash=b.cash-aa
l.foodSpent=l.foodSpent+aa
R=df[a2]or 31
if a2>=7 then b.mood=H((b.mood or 60)+4,0,100);b.stress=s(0,(b.stress or 0)-2)end
elseif(b.rations or 0)>0 then
b.rations=b.rations-1;R=40
elseif aF and m.S(a.hero)and(aF.owed or 0)+2<=aF.weeklyPay*(aF.shiftsDone or 0)/5 then
aF.owed=(aF.owed or 0)+2;R=31
l.note=c(false,'Meals on account: they come off your pay.')
elseif m.S(a.hero)and b.satiety<45 then
R=26;b.mood=H((b.mood or 60)-4,0,100);b.stress=I(100,(b.stress or 0)+2)l.note=(m.city(a.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not aF and not cR and m.S(a.hero)and b.cash<20 and(a.elapsed or 0)>=(b.poorDay or 0)then
b.poorDay=(a.elapsed or 0)+14
l.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
b.satiety=H(b.satiety-dt+R,0,100)if R==0 and b.satiety<30 then
l.stopCode='hunger'l.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function k.passNight(l,aR)local b=a.person
if not b or not b.alive then return'dead'end
l=l or k.acc or aJ(b)local d,i=a.Items,a.Jobs
p.emit('day_step',b,l)if b.cash<4 and a.Biz then for J,ab in ipairs(a.Biz.firms)do if ab.cash>=15 then ab.cash=ab.cash-10;b.cash=b.cash+10;break end end end
dH(b,l)if d and d.lease then
local ej=(d.lease.weekly or 8)/7.0
d.accrueRentNight()l.rentAccrued=l.rentAccrued+ej
end
local bN=aR or(k.shelterInfo(b))local ci=bN=='open'and m.city(a.hero)if ci and not ci.ghost and b.cash>=2 then
local cv=ci.class>=3 and b.cash>=3 and 3 or 2
b.cash=b.cash-cv;l.rentAccrued=l.rentAccrued+cv;bN='dorm'l.note=l.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local ar=b.health
u.sleepNight(b,bN)if b.alive and b.health<35 and ar>b.health and not l.stopReason and(a.elapsed or 0)>=(b.weakDay or 0)then
b.weakDay=(a.elapsed or 0)+7
l.stopCode='ill';l.stopReason=c(false,'Health is running out: ')..y(b.health)..c(false,'. You need a doctor, food and a roof.')
end
local ef,bi,ek=a.future(1)local em=a.year
a.day=ef;a.date(bi);a.year=ek;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
l.daysLived=l.daysLived+1
if b.alive and a.current()==(b.m or 7)and a.day==(b.day or 1)then u.birthday(b)end
if a.year>em then p.emit('year_end',a.year)end
if b.alive and a.weekday()==1 then
if i and i.current then l.earned=l.earned+i.closePayWeek(l)end
p.emit('week_end',b,l)end
if not b.alive then k.die(l);return'dead'end
if l.stopReason then return'paused'end
return'ok'end
k.finishDayEvening=k.passNight
function k.die(l)l=l or{}l.stopReason=c(false,'The hero passed away.')k.remainingDays,k.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if p.screens.bio_end then a.screen='bio_end'end
end
function k.travel(P,aR,l)local b=a.person
l=l or aJ(b)P=s(1,y(P))local cL=aR=='ride'and 24 or 22
while(a.hour or 8)+P>=cL do
P=P-(cL-(a.hour or 8))if k.passNight(l,aR)=='dead'then return false,l end
if aR=='ride'then P=P-8 end
if P<=0 then P=0;break end
end
a.hour=I(22,(a.hour or 8)+s(0,P))return b.alive,l
end
function k.restDay()local b=a.person
local l=aJ(b)b.stress=s(0,(b.stress or 0)-12)b.mood=H((b.mood or 50)+6,0,100)
local aU=a.Jobs and a.Jobs.current
if aU and a.weekday()<=5 then aU.lastShiftDay=a.elapsed end
return k.passNight(l)end
function k.stepOneDay(l)local b=a.person
if not b or not b.alive then return'dead'end
l=l or aJ(b)p.emit('morning',b,l)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return k.passNight(l,'dorm')end
if(b.illness or 0)>=2 then
l.stopCode='ill'l.sickDays=(l.sickDays or 0)+1
local v=k.passNight(l)if v~='dead'and(b.illness or 0)>=2 then
l.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return v
end
local c7=a.weekday()local i=a.Jobs
if i and i.current and c7<=5 and i.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local e=m.Cities()[i.current.cid]if e and#e.cells>2 and b.cash>=1 and m.S(a.hero)==i.current.cid then
b.cash=b.cash-1;l.transitSpent=l.transitSpent+1
end
l.loadToday=i.current.load
local dd,cb=i.workShift(k.tempo)l.daysWorked=l.daysWorked+(dd or 0)if(dd or 0)==0 then l.loadToday=nil end
if cb=='event'and i.pendingEvent then
return'event'elseif type(cb)=='string'then
l.stopCode=(b.illness or 0)>0 and'ill'or'exhausted'l.stopReason=cb
b.stress=s(0,(b.stress or 0)-8)return k.passNight(l)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif c7>=6 then
b.stress=s(0,(b.stress or 0)-12)b.mood=H((b.mood or 50)+6,0,100)end
return k.passNight(l)end
local function aV(l,eE)k.lastReport=l;k.acc=nil;a.busySub=nil
local b=a.person
if not b.alive then a.screen=p.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif eE then a.screen='week_report'else
local function q(aN,ar)local G=y(aN-(ar or aN));return(G>=0 and'+'or'')..G end
a.err=l.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..c(false,'cash ')..q(b.cash,l.startCash)
..c(false,' · energy ')..q(b.energy,l.startEnergy)..c(false,' · food ')..q(b.satiety,l.startSatiety)..(l.daysWorked>0 and c(false,' · shift done')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=m.S(a.hero)and'place'or'map'end
end
end
k.afterTurn,k.newLedger=aV,aJ
function k.resolveShiftChoice(cq)p.tx(function()if cq then cq()end
local l=k.acc or aJ(a.person)k.acc=l
local aP=k.passNight(l)if aP=='paused'or aP=='dead'then aV(l,true);return end
if k.remainingDays>0 then k.advanceTurn()else aV(l,l.daysLived>1)end
end)end
function k.advanceTurn(d_)local b=a.person
if not b then return end
if not b.alive then k.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
p.tx(function()local d4=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local aT=d_ or(k.remainingDays>0 and k.remainingDays)or(d4 and 7 or 1)local l=k.acc or aJ(b)k.acc=l
a.weekTempo=k.tempo
a.cancel=nil
for q=1,aT do
a.busySub=c(false,'day ')..q..c(false,' of ')..aT
a.pause(6)local aP=k.stepOneDay(l)if aP=='event'then
if aT>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()aP=k.passNight(l)else
k.remainingDays=aT-q
a.screen='shift_event'return
end
end
local es=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if aP=='paused'or aP=='dead'or es then
k.remainingDays=b.alive and s(0,aT-q)or 0
aV(l,true)return
end
if a.cancel then
a.cancel=nil
k.remainingDays=0
if q<aT then l.note=c(false,'Stopped by you.')end
aV(l,true)return
end
end
k.remainingDays=0
aV(l,aT>1 or l.daysLived>1)end)end
function k.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function dM()local by=a.Jobs and a.Jobs.pendingEvent
if not by then a.screen='place';return end
a.header(by.title)local j=a.wrap(by.desc,82,442,26)for ae,cN in ipairs(by.opts)do
a.btn(8,s(250,j+20)+(ae-1)*76,464,68,cN[1],function()k.resolveShiftChoice(cN[2])
end)end
end
function k.diagnose(b,r)local eB,bm,a4=k.shelterInfo(b)local bn=k.shiftEnergyCost()local h=m.S(a.hero)if(b.illness or 0)>=1 or(r and r.stopCode=='ill')then
local cC=(b.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..u.illName(b.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=cC and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if cC then
p.tx(function()b.meds=b.meds-1;b.illness=s(0,(b.illness or 1)-1);u.heal(b,8)end)else
a.screen='clinic'end
end}end
if eB=='open'and(bn>a4 or b.energy<50 or(r and r.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..s(32,bn)..' needed per shift. Rent a room or dorm!'),
btn=h and c(false,'Find a room')or c(false,'Open the map'),act=a.go(h and'housing'or'map'),}end
if(r and r.stopCode=='exhausted')or b.energy<40 or(bn>0 and bn>a4)then
local bW=(k.tempo=='hard')return{title=bW and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=bW
and c(false,'Overtime burns '..bn..' energy/day while sleep restores +'..a4..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..b.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=bW and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()p.tx(function()k.tempo='normal';a.weekTempo='normal'k.restDay()end)end}end
if b.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..b.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(h and b.cash>=2)and c(false,'Eat at the canteen · $2, 45 min')or c(false,'Change the food plan'),
act=function()if h and b.cash>=2 then
if k.spend(45)then p.tx(function()b.cash=b.cash-2;b.satiety=H(b.satiety+42,0,100);b.mood=H((b.mood or 60)+5,0,100)end)end
else
k.foodPlan=s(4,k.foodPlan);a.screen='week_plan'end
end}end
if(b.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(b.stress or 0)..'/100)'),body=c(false,'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
btn=c(false,'How to calm down'),act=a.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),body=c(false,
'Sleep ('..bm..', +'..a4..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),btn=nil,act=nil,}end
function k.balance(b)local J,ee,R=k.shelterInfo(b)local aa=k.shiftEnergyCost()
if b.satiety<25 then R=V(R*0.65)end
return R-aa,ee,R,aa
end
local function dP()local b=a.person
a.header(c(false,'Week plan'))local f=a.Jobs and a.Jobs.current
local da=(f and f.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local aA=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bz=a.Events and a.Events.foodExtra()or 0
local db=(k.foodPlan+bz)*7
local ba=0
for J,cG in ipairs(a.EduLaw and a.EduLaw.loans or{})do if cG.principal>0 then ba=ba+cG.weeklyPay end end
local au=da-aA-db-ba
a.bold(16,76,c(false,'A week: ')..(au>=0 and'+'or'')..a.dollars(au),448,24)a.text(16,110,c(false,'wages ')..a.dollars(da)..c(false,' · rent ')..a.dollars(aA)..c(false,' · food ')..a.dollars(db)..(ba>0 and(c(false,' · loan ')..a.dollars(ba))or''),448,17)
local function c0(j,eK,av,am,eA)a.bold(16,j,eK,448,18)for ae,ap in ipairs(av)do
local G=8+(ae-1)*157
a.btn(G,j+26,150,60,ap[2],function()eA(ap[1])end)if ap[1]==am then a.box(G+3,j+29,144,54);a.ink(G+6,j+78,138,5)end
end
end
c0(146,c(false,'Work pace'),{{'mentor',c(false,'Learn')},{'normal',c(false,'Normal')},{'hard',c(false,'Overtime')}},k.tempo,function(g)k.tempo=g;a.dirty=true end)
a.text(16,236,k.tempo=='mentor'and c(false,'skill grows faster, pay -10%')or k.tempo=='hard'and c(false,'pay +15%, much more tiring')or c(false,'usual pay and fatigue'),448,17)
c0(268,c(false,'Food (per day)'),{{2,c(false,'Frugal $')..(2+bz)},{4,c(false,'Normal $')..(4+bz)},{7,c(false,'Hearty $')..(7+bz)}},k.foodPlan,function(g)k.foodPlan=g;a.dirty=true end)local cl,bm,R,aa=k.balance(b)
a.line(14,368,466,368)a.bold(16,378,c(false,'Will your strength last')..': '..(cl>=0 and c(false,'yes')or c(false,'no')),448,20)local N=c(false,'Bed: ')..bm..c(false,', sleep gives +')..R..(aa>0 and(c(false,', a shift takes ')..aa)or'')..'. '
if cl<0 then N=N..(R<=24 and c(false,'Find a roof first.')or c(false,'Slow down.'))end
a.wrap(N,408,444,25,3)local bZ=k.remainingDays
if bZ>0 then
a.btn(8,490,464,58,c(false,'Live the paused days: ')..bZ,function()k.advanceTurn(bZ)end)
end
a.btn(8,556,228,64,c(false,'One week'),function()k.advanceTurn(7)end)a.btn(244,556,228,64,c(false,'One month'),function()a.confirm(c(false,'Live 30 days in a row?'),c(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()k.advanceTurn(30)end,c(false,'Live a month'))
end)a.bottom(a.go('deals'))end
local function dQ()local r=k.lastReport;local b=a.person
if not r then a.screen='deals';return end
r.seen=true
a.header(c(false,'Result: ')..r.daysLived..c(false,' d'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local j=78
if r.stopReason then j=a.wrap(r.stopReason,j,444,28,4)+6;a.line(14,j,466,j);j=j+8
elseif r.note then j=a.wrap(r.note,j,444,26,2)+6 end
local au=b.cash-(r.startCash or b.cash)a.bold(16,j,a.dollars(b.cash)..'  ('..(au>=0 and'+'or'')..a.dollars(au)..')',448,26)
j=j+38
local X={}if r.daysWorked>0 then X[#X+1]=c(false,'shifts: ')..r.daysWorked end
if r.earned>0 then X[#X+1]=c(false,'earned ')..a.dollars(r.earned)end
if(r.bizProfit or 0)~=0 then X[#X+1]=c(false,'business ')..a.dollars(r.bizProfit)end
if r.foodSpent+r.transitSpent>0 then X[#X+1]=c(false,'food and fares ')..a.dollars(r.foodSpent+r.transitSpent)end
if r.rentAccrued>=1 then X[#X+1]=c(false,'rent ')..a.dollars(y(r.rentAccrued))end
if(r.family or 0)~=0 then X[#X+1]=c(false,'family ')..(r.family>0 and'+'or'')..a.dollars(r.family)end
if(r.tax or 0)>0 then X[#X+1]=c(false,'taxes ')..a.dollars(r.tax)end
if#X>0 then j=a.wrap(table.concat(X,' · '),j,444,25,3)+6 end
if r.craftId then
local q=u.craftLevel(b,r.craftId)-(r.startCraft or 0)if q>0 then a.text(16,j,u.craftName(r.craftId)..' +'..q..' ('..u.craftLevel(b,r.craftId)..'/100)',448,19);j=j+30 end
end
local function M(bY,aN,ar,dn)a.text(16,j,bY,130,20)a.box(150,j+4,180,16)local ab=H(y(176*aN/100),0,176)if ab>0 then a.ink(152,j+6,ab,12)end
local q=y(aN-(ar or aN))a.bold(340,j,y(aN)..(q~=0 and('  '..(q>0 and'+'or'')..q)or'')..(dn and'  !'or''),126,19)
j=j+32
end
j=j+4
M(c(false,'Health'),b.health,r.startHealth,b.health<35)M(c(false,'Energy'),b.energy,r.startEnergy,b.energy<25)M(c(false,'Food'),b.satiety,r.startSatiety,b.satiety<35)M(c(false,'Stress'),b.stress or 0,r.startStress,(b.stress or 0)>=60)
if r.diary and j<420 then j=a.wrap(c(false,'From the diary: ')..r.diary,j+6,444,23,4)end
local bb=k.diagnose(b,r)if bb.btn and bb.act and b.alive then
j=a.wrap(bb.body,j+8,444,23,4)+8
a.btn(8,I(j,560),464,60,bb.btn,bb.act)elseif a.Facts and j<510 then a.line(14,j+14,466,j+14);a.wrap(a.Owner.news()or a.Alive.news()or c(false,'Did you know? ')..a.Facts.line(),j+24,444,24,4)end
if k.remainingDays>0 and b.alive then
a.btn(8,640,464,58,c(false,'Carry on, days left: ')..k.remainingDays,function()k.advanceTurn(k.remainingDays)end)end
a.bottom(function()a.UI.resume()end,c(false,'Close'))
end
function k.pack()return table.concat({k.tempo,k.foodPlan,k.remainingDays},':')end
function k.reset()k.tempo,k.foodPlan,k.remainingDays,k.acc,k.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function k.unpack(U)
k.reset()if not U or U==''then return end
local cf,d0,ev=U:match('^([^:]+):(%d+):(%d+)$')if cf then k.tempo=cf;k.foodPlan=tonumber(d0)or 4;k.remainingDays=tonumber(ev)or 0;a.weekTempo=cf end
end
a.Week=k
p.reg('time_week',{advanceTurn=k.advanceTurn,
stepOneDay=k.stepOneDay,pack=k.pack,unpack=k.unpack,deal_cards=function(al)al[#al+1]={c(false,'Week plan: pace and food'),a.go('week_plan')}if k.lastReport then al[#al+1]={c(false,'Last result'),a.go('week_report')}end
end,screens={shift_event=dM,week_plan=dP,week_report=dQ,},})
end
do
local a=p.V
local V,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bx,bK,aq=a.L,a.esc,a.unesc,a.roll
local m,_,aj,u=a.World,a.Civic,a.Know,a.Hero
local a8={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{112,'trd',1,'Оператор на телефоне','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'Разработчик приложений','App developer',2.20,3,1,60,22},}local di={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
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
}local function eM(e,M)if not M then return true end
if M=='plant'then return(e.now or 0)>0 end
if type(M)=='number'then return e.services and e.services[M]and e.services[M].open>0 end
if M=='station'then return e.station end
if M=='air'then return e.air end
for J,B in ipairs(e.cells)do
if M=='ore'and m.oreAt(B)or M=='wood'and m.B(B)==1 or M=='farm'and(m.farmAt(B)or e.class==1)then return true end
for q=1,6 do
local S=m.near(B,q)if S and(M=='farm'and m.farmAt(S)or M=='ore'and m.oreAt(S)or M=='water'and m.W(S)~=nil or M=='wood'and m.B(S)==1 and m.W(S)==nil)then return true end
end
end
return false
end
local dg={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local i={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function i.role(x)return a8[x]or a8[1]end
function i.craftForCityPlant(e)return dg[e and e.items and e.items[1]or 1]or 3 end
function i.grade(w)return(w<=1 and w or 1+(w-1)*0.5)*0.85 end
function i.effectivePay(b,dq,bv)local cn=u.craftWageBonusPct(b,bv)return y(dq*(1.0+cn/100.0)),cn
end
function i.tierLabel(cd)if cd>=4 then return c(false,'Executive (4/4)')
elseif cd==3 then return c(false,'Senior (3/4)')elseif cd==2 then return c(false,'Specialist (2/4)')else return c(false,'Entry (1/4)')end
end
function i.listVacancies(h,cp,cT)local e=m.Cities()[h]
if not e or e.ghost then return{}end
local cm=_.meanWeeklyWage(e)if not cm then return{}end
local b=a.person
local Y=_.econState and _.econState(e)or{id='stable',mult=1.0,ratio=0.85}local eD=((e.d and e.d.jobs>e.d.work)and 1.08 or 1.0)*(Y.mult or 1.0)
local c9=V((a.elapsed or 0)/7)local aI={}local dI=a.Items and s(3,y((a.Items.weeklyRoomRent(e)or 6)*0.65))or 5
local dY=math.ceil((14+dI+(#e.cells>2 and 5 or 0))*1.1)local function K(c_,dW,dB,dC,aW)
if cp and cp~=aW then return end
local r=a8[c_]if r[3]>1 and a.Days and a.Days.shut(h)then return end
local bv=dB or r[10]local cU=s(dY+(r[3]-1)*4,y(cm*i.grade(r[6])*eD))local eR,dl=i.effectivePay(b,cU,bv)
aI[#aI+1]={cid=h,roleId=c_,craftId=bv,tier=r[3],cat=aW,title=dC or c(r[4],r[5]),employer=dW,basePay=cU,weeklyPay=eR,bonusPct=dl,reqEdu=r[7],load=r[8],thresh=r[9]}end
if e.class==1 or m.farmAt(e.cells[1])then K(1,c(false,'Local farm'),8,nil,1)end
if m.B(e.cells[1])==3 or e.class>=2 then
K(3,c(false,'Tannery & leather shop'),1,c(false,'Tanner & leatherworker'),1)end
if e.services and e.services[18]and e.services[18].open>0 then K(2,c(false,'Public works'),10,nil,1)end
if e.business and e.business[19]and e.business[19].open>0 then
local J,c4=_.shopProfile(e,1)K(4,c4,9,nil,1)if e.class>=2 then K(6,c4,9,nil,1)end
end
if e.now>0 then
local a9=i.craftForCityPlant(e)local aO=m.product(e,1)..' №1'K(3,aO,a9,u.craftName(a9)..c(false,' (apprentice)'),1)
K(5,aO,a9,u.craftName(a9),1)if e.now>=2 then K(7,aO,a9,nil,1)end
end
if e.class>=2 or e.now>0 then
K(10,c(false,'Trade office'),11,nil,2)K(20,c(false,'Town Gazette'),15,nil,2)end
if e.now>0 then
local aO=m.product(e,1)..' №1'
K(11,aO,11,nil,2)if e.now>=2 then K(8,aO,6,nil,2);K(9,aO,6,nil,2)end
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
local ed=V((a.elapsed or 0)/28)for w,aw in ipairs(di)do
if a.year>=aw[2]and a.year<=aw[3]and e.class>=aw[4]and eM(e,aw[7])and(cT or aq(h*29+aw[1],ed+61,100)<=(e.class>=3 and 50 or 42))then
K(aw[1],c(aw[5][1],aw[5][2]),nil,nil,aw[6])end
end
if cT or Y.id=='boom'then return aI end
local D={}local er=y((Y.ratio or 0.8)*100)for bV,g in ipairs(aI)do
local o=aq(h*43+g.roleId*7+bV,c9+301,100)if o<=er then D[#D+1]=g end
end
if#D==0 and#aI>0 and(e.now or 0)>0 then
D[1]=aI[(c9%#aI)+1]
end
return D
end
function i.findRegionalLeads(aK,eu)local ah={}local bU,d7=m.xy(a.hero)for h,B in ipairs(m.Cities())do
if h~=aK and not B.ghost then
local Y=_.econState and _.econState(B)or{id='stable',tag=''}if Y.id~='decline'then
local ag=i.listVacancies(h,eu,false)if#ag==0 then ag=i.listVacancies(h,nil,false)end
if#ag>0 then
local bw={}for J,g in ipairs(ag)do
if not a.person or(a.person.edu or 1)>=(g.reqEdu or 1)then bw[#bw+1]=g end
end
local b5=#bw>0 and bw or ag
table.sort(b5,function(O,Q)return O.weeklyPay>Q.weeklyPay end)local A=b5[((h-1)%I(3,#b5))+1]local dD,dE=m.xy(B.cells[1])local cs=s(5,(math.abs(bU-dD)+math.abs(d7-dE))*5)local aa=m.routeCost(B.cells[1])or(cs*3)local d5=(B.services and B.services[2]and B.services[2].open>0)and true or false
local eJ=Y.id=='boom'and 220 or Y.id=='stable'and 120 or 40
ah[#ah+1]={cid=h,city=B,hex=B.cells[1],distKm=cs,econId=Y.id,econTag=Y.tag,count=#ag,sample=A,hasUni=d5,score=eJ+A.weeklyPay-V(aa*0.8),}end
end
end
end
table.sort(ah,function(O,Q)return O.score>Q.score end)return ah
end
function i.findPromotion()local f=i.current;local b=a.person
if not f or not b or(f.weeksWorked or 0)<2 then return nil end
local dj=i.listVacancies(f.cid,nil,true)local A=nil
for J,g in ipairs(dj)do
if g.craftId==f.craftId and(g.tier or 1)>(f.tier or 1)and g.weeklyPay>f.weeklyPay then
local C=i.evaluate(b,g)if C and(not A or g.weeklyPay>A.weeklyPay)then A=g end
end
end
return A
end
function i.evaluate(b,t)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,c(false,'A mayor cannot hold another job.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,c(false,'You are in custody.')end
if(b.health or 90)<p.cfg.healthHeavyLock and t.load==3 then
return false,0,c(false,'Refused: health < 30 for heavy labor')end
if(b.edu or 1)<t.reqEdu then
local eg=t.reqEdu==4 and c(false,'university degree (4/4) required')or t.reqEdu==3 and c(false,'college diploma (3/4) required')
or c(false,'school certificate (2/4) required')return false,0,c(false,'Refused: ')..eg
end
local M=t.tier==4 and 208 or t.tier==3 and t.reqEdu>=3 and 78 or t.tier==3 and 40 or 0
local c3=(b.weeksExp or 0)+s(0,u.age(b)-22)*26
if c3<M then
return false,0,c(false,'Refused: more weeks of work needed: ')..(M-c3)end
local dA=u.craftLevel(b,t.craftId or 3)local d8=u.brainy(t.craftId)and((b.stats and b.stats[4]or 5)*2)or(t.load or 1)>=3 and(b.stats and b.stats[1]or 5)or(b.stats and b.stats[3]or 5)
local eF=I(35,y(s(b.skills and b.skills.work or 5,dA)*0.5)+d8)local cu=I(25,(b.weeksExp or 0)*3)local dS=I(15,((b.edu or 1)-1)*5)local bF=(b.hasRec and 15 or 0)if b.vet and b.vet.w==1 and(t.craftId==24 or t.craftId==16)then bF=bF+8 end
local dv=H((b.stats and b.stats[5]or 5)*2-4,0,16)+H(V(a.Odds.fame(t.cid)/10),-8,6)
local eI=aq(t.cid*31+t.roleId,(a.elapsed or 0)+500,8)-4
if u.trait(b,'record')and(t.craftId==14 or t.craftId==16 or t.craftId==24 and t.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,c(false,'Refused: no one with a record for three years.')
end
local b6=t.craftId==9 or u.brainy(t.craftId)local c5=(b6 and a.Items and a.Items.hasItem(4))and 6 or 0
local as=a.Goods and I(4,a.Goods.bonus('job'))or 0
if b6 and(b.weeksExp or 0)<26 then
if u.trait(b,'scar')then as=as-5 end
if u.trait(b,'deaf')and not(a.Items and a.Items.hasItem(16))then as=as-6 end
if u.trait(b,'record')then as=as-8 end
elseif u.trait(b,'record')and(b.weeksExp or 0)<26 then as=as-4 end
local bI=eF+cu+dS+bF+dv+eI+c5+as
if t.thresh>0 and bI<t.thresh then
local ce=bF==0 and c(false,'A recommendation helps')or cu<12 and c(false,'Get more tenure')or c(false,'Get more skill')
if b6 and c5==0 then ce=ce..c(false,' or a formal suit')end
return false,bI,c(false,'Refused: ')..bI..c(false,' points of ')..t.thresh..'. '..ce..'.'end
return true,bI,c(false,'Hired!')
end
function i.begin(b,h,el)if a.noJob or i.current or a.rollHero(100)>el then return false end
local A,ch
for J,t in ipairs(i.listVacancies(h,nil,true))do
if t.tier<=3 and i.evaluate(b,t)then
local S=u.craftLevel(b,t.craftId or 3)*2+(b.lastCraft==t.craftId and 30 or 0)+t.tier*4+a.rollHero(22)-(b.familyTier==3 and(b.edu or 1)>=2 and(t.load or 1)>=2 and 45 or 0)
if not ch or S>ch then A,ch=t,S end
end
end
if not A then return false end
local S=4+a.rollHero(H((u.age(b)-17)*12,6,180))i.current={cid=A.cid,roleId=A.roleId,craftId=A.craftId or 3,posTitle=A.title,tier=A.tier or 1,employer=A.employer,basePay=A.basePay or A.weeklyPay,
weeklyPay=A.weeklyPay,hireDay=(a.elapsed or 0)-S*7,shiftsDone=0,weeksWorked=S,load=A.load,leaveUntil=0,idle=0,raises=0}b.job,b.jobTitle=A.roleId,A.title..' · '..A.employer
if S>=26 then b.hasRec=true end
aj.record(h,'jobs',A.title..' $'..A.weeklyPay..c(false,'/wk'),A.employer,true)
a.log(c(false,'Job'),c(false,'Your post: ')..A.title..' ('..A.employer..', $'..A.weeklyPay..c(false,'/wk).'))return true
end
function i.apply(t)local b=a.person
local C,J,N=i.evaluate(b,t)if not C then return false,N end
return p.tx(function()local eC=i.current and i.current.lastShiftDay
if i.current then i.quit(i.current.cid==t.cid and i.current.employer==t.employer)end
i.current={lastShiftDay=eC,cid=t.cid,roleId=t.roleId,craftId=t.craftId or 3,
posTitle=t.title,tier=t.tier or 1,employer=t.employer,basePay=t.basePay or t.weeklyPay,weeklyPay=t.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=t.load,leaveUntil=0,idle=0,raises=0,}b.job=t.roleId
b.jobTitle=t.title..' · '..t.employer
aj.record(t.cid,'jobs',t.title..' $'..t.weeklyPay..c(false,'/wk'),t.employer,true)a.lastMsg=c(false,'Hired as: ')..t.title..' ($'..t.weeklyPay..c(false,'/wk)')if a.log then a.log(c(false,'Job'),c(false,'Hired as '..t.title))end
return true
end),N
end
function i.quit(ey)local f=i.current;local b=a.person
if not f or not b then return 0 end
if not ey and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local ct=y(f.weeklyPay*I(5,f.shiftsDone or 0)/5)b.cash=b.cash+ct
i.current=nil
b.job=nil;b.jobTitle=nil
i.pendingEvent=nil
a.dirty=true
return ct
end
function i.guardLeaveTown(E,cS)local f=i.current
local aZ=E and m.S(E)or nil
if not f or aZ==f.cid or(a.elapsed or 0)<(f.leaveUntil or 0)then
return cS()end
i.leaveCallback=cS
i.leaveDestName=m.shortPlace(E)a.err=nil
a.screen='job_leave'return false
end
local function dK()local f=i.current;local b=a.person
if not f or not i.leaveCallback then a.screen='map';return end
local dR=y(f.weeklyPay*I(5,f.shiftsDone or 0)/5)a.header(c(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(f.posTitle or c(false,'Employee'))..' ('..f.employer..')',444,19)a.wrap(c(false,
'You are employed in this town ($'..f.weeklyPay..'/wk). Choose how to handle your job before leaving for '..i.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,c(false,'Resign, collect earned pay (+$'..dR..') & depart'),function()
local bO=i.leaveCallback;i.leaveCallback=nil
a.screen='map'p.tx(function()i.quit()end)bO()end)local co=(f.weeksWorked or 0)>=1 or(f.tier or 1)>=2 or b.hasRec
a.btn(8,304,464,68,co and c(false,'Take 7-day unpaid leave & depart')
or c(false,'Leave opens after one full week'),function()if not co then a.err=c(false,'Work at least 1 week first');return end
local bO=i.leaveCallback;i.leaveCallback=nil
a.screen='map'p.tx(function()f.leaveUntil=(a.elapsed or 0)+7 end)bO()end)a.btn(8,384,464,64,c(false,'Stay in town (cancel trip)'),function()i.leaveCallback=nil;a.screen='place'end)end
function i.workShift(cc)
local f=i.current;local b=a.person
if not f or not b then return 0,false end
if f.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(f.leaveUntil or 0)and m.S(a.hero)~=f.cid then
return 0,nil
end
local e=m.Cities()[f.cid]if not e or e.ghost or m.S(a.hero)~=f.cid then
i.quit()return 0,c(false,'Dismissed for absence (left employer town)')end
f.lastShiftDay=a.elapsed
if((b.chronic or 0)>0 or u.trait(b,'lungs'))and f.load==3 and a.rollHero(100)<=10 then
b.illness=s(b.illness or 0,1)return 0,c(false,'Dust triggered a coughing fit — shift interrupted!')end
local bd=(f.load==1 and 3 or f.load==2 and 5 or 7)+(cc=='hard'and 2 or 0)local bJ=bd*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(f)or 0)
if u.trait(b,'lame')and f.load>=2 then bJ=bJ+6 end
if b.energy-bJ<p.cfg.energyStop then
return 0,c(false,'Exhausted — shift stopped for rest!')end
b.energy=s(0,b.energy-bJ)b.stress=H((b.stress or 0)+(cc=='hard'and 12 or 6)+((f.tier or 1)>=3 and 2 or 0),0,100)
local d2=(b.stress or 0)>=p.cfg.burnoutStress and 0.5 or(cc=='mentor'and 1.5 or 1.0)local bu=f.craftId or 3
local eL=a.Items and((bu<=7 and a.Items.hasItem(5))or(bu==6 and a.Items.hasItem(6)))and 1 or 0
local cI=u.craftLevel(b,bu)local R=s(1,y(2*d2))+eL
if cI>=40 and a.rollHero(100)>(cI>=70 and 30 or 55)then R=0 end
u.gainCraft(b,bu,R)f.weeklyPay=i.effectivePay(b,f.basePay or f.weeklyPay,f.craftId or 3)f.shiftsDone=(f.shiftsDone or 0)+1
if(f.craftId==15 or f.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(f.cid,f.roleId==23 and 2 or 1)end
a.hour=I(22,(a.hour or 8)+8)local cM=a.elapsed or 0
if a.weekday()==3 and not i.pendingEvent and(cM-(i.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
i.lastEventDay=cM
local bA=s(5,y(f.weeklyPay*0.16))
local bC=s(2,y(bA*0.5))local a1=(((i.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
i.lastEventIdx=a1
if a1==1 then
i.pendingEvent={title=c(false,'Urgent Order on Shift'),desc=c(false,
'A rush order arrived. Boss offers +$'..bA..' for evening overtime, which conflicts with evening study.'),opts={{c(false,'Work late (+$'..bA..', +7 stress)'),function()
p.tx(function()b.cash=b.cash+bA;b.energy=s(0,b.energy-bd*2);a.hour=20
b.stress=H((b.stress or 0)+7,0,100);b.hasRec=true;i.pendingEvent=nil
end)end},{c(false,'Help 1h (+$'..bC..', keep evening)'),function()
p.tx(function()b.cash=b.cash+bC;b.energy=s(0,b.energy-bd)b.stress=H((b.stress or 0)+3,0,100);i.pendingEvent=nil
end)end},{c(false,'Decline & leave on time'),function()p.tx(function()i.pendingEvent=nil end)
end},}}elseif a1==2 then
i.pendingEvent={title=c(false,'Mentoring a Newcomer'),desc=c(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{c(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()p.tx(function()u.gainCraft(b,f.craftId or 3,4);b.hasRec=true
b.stress=H((b.stress or 0)+5,0,100);i.pendingEvent=nil
end)
end},{c(false,'Show basics (+2 skill)'),function()p.tx(function()u.gainCraft(b,f.craftId or 3,2);i.pendingEvent=nil end)end},{c(false,'Focus on own quota'),function()p.tx(function()i.pendingEvent=nil end)
end},}}elseif a1==3 then
local bR=s(4,y(f.weeklyPay*0.12))i.pendingEvent={title=c(false,'Batch Defect / Audit Glitch'),desc=c(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..bR..' shift fine.'),opts={{c(false,'Fix it yourself (-14 en, +3 skill, +$'..bC..')'),function()
p.tx(function()b.energy=s(0,b.energy-14);b.cash=b.cash+bC
u.gainCraft(b,f.craftId or 3,3);i.pendingEvent=nil
end)end},{c(false,'Report formally (+4 stress)'),function()p.tx(function()b.stress=H((b.stress or 0)+4,0,100);i.pendingEvent=nil end)
end},{c(false,'Hope nobody notices (risk -$'..bR..')'),function()p.tx(function()if a.rollHero(100)<=55 then b.cash=s(0,b.cash-bR)end
i.pendingEvent=nil
end)end},}}elseif a1>=5 then
local function Z(e)
return function()p.tx(function()b.cash=s(0,b.cash+(e.cash or 0));b.energy=H(b.energy+(e.en or 0),0,100)b.stress=H((b.stress or 0)+(e.st or 0),0,100);b.mood=H((b.mood or 60)+(e.mood or 0),0,100)b.health=H(b.health+(e.hp or 0),1,100)if e.skill then u.gainCraft(b,f.craftId or 3,e.skill)end
if e.rec then b.hasRec=true end
if e.fame and a.Politics then a.Politics.addFame(f.cid,e.fame)end
if e.trust then for J,B in ipairs(aj.contacts)do if B.cid==f.cid then B.trust=H((B.trust or 20)+e.trust,0,100)end end end
i.pendingEvent=nil
end)end
end
local d6=f.load>=2
local de={[5]={c(false,'Late wages'),c(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{c(false,'Go with them (+6 stress, +6 trust)'),Z{st=6,trust=6,cash=3}},
{c(false,'Settle your own quietly (+$4)'),Z{cash=4,trust=-3}},{c(false,'Wait in silence (+3 stress)'),Z{st=3}}},[6]={d6 and c(false,'A coworker is hurt')or c(false,'A colleague is ill'),c(false,'The person next to you cannot work, but the shift must be finished.'),
{c(false,'Work for two (-16 en, recommendation)'),Z{en=-16,rec=true,trust=5}},{c(false,'Help and call a medic (-6 en, +4 trust)'),Z{en=-6,trust=4}},{c(false,'Do only your part (-4 trust)'),Z{trust=-4}}},
[7]={c(false,'Town inspection'),c(false,'An inspector asks how things are run here. The boss is watching you.'),{c(false,'Tell the truth (+6 fame, +8 stress)'),Z{fame=6,st=8}},
{c(false,'Stay vague (+2 stress)'),Z{st=2}},{c(false,'Praise the boss (+$5, -3 trust)'),Z{cash=5,trust=-3}}},[8]={c(false,'A staff party'),c(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{c(false,'Stay to the end (-$3, -10 en, -12 stress)'),Z{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c(false,'Drop in for an hour (-$3, -5 stress)'),Z{cash=-3,st=-5,trust=2}},
{c(false,'Go home to sleep (+6 en)'),Z{en=6,trust=-1}}},[9]={c(false,'New equipment'),c(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{c(false,'Figure it out (-12 en, +5 skill)'),Z{en=-12,skill=5}},{c(false,'Learn together (-5 en, +2 skill)'),Z{en=-5,skill=2,trust=2}},{c(false,'Keep to the old way'),Z{}}},
}local aC=de[a1]i.pendingEvent={title=aC[1],desc=aC[2],opts={aC[3],aC[4],aC[5]}}else
i.pendingEvent={title=c(false,'Efficiency Idea at Work'),desc=c(false,
'You spotted a way to streamline work at '..f.employer..'. Drafting it raises your base pay!'),opts={{c(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()p.tx(function()b.energy=s(0,b.energy-12)
if(f.raises or 0)<3 then f.basePay=(f.basePay or f.weeklyPay)+3;f.raises=(f.raises or 0)+1 end
f.weeklyPay=i.effectivePay(b,f.basePay,f.craftId or 3)a.log(c(false,'Career'),c(false,'Pay raised to $'..f.weeklyPay..'/wk!'))
i.pendingEvent=nil
end)end},{c(false,'Share with coworkers (+trust)'),function()p.tx(function()b.mood=H((b.mood or 60)+8,0,100)for J,B in ipairs(aj.contacts)do if B.cid==f.cid then B.trust=H((B.trust or 20)+6,0,100)end end
i.pendingEvent=nil
end)end},{c(false,'Keep quiet (save energy)'),function()p.tx(function()i.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function i.closePayWeek(l)local f=i.current;local b=a.person
if not f or not b then return 0 end
local a0=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bQ=f.shiftsDone or 0
local T=y(f.weeklyPay*I(6,bQ)/5*a0)if T>0 and a.EduLaw and a.EduLaw.garnish then T=T-a.EduLaw.garnish(T)end
T=s(0,T-(f.owed or 0));f.owed=nil
b.cash=b.cash+T
f.shiftsDone=0
if bQ==0 then
if(a.elapsed or 0)-(f.hireDay or 0)>=6 and(a.elapsed or 0)>(f.leaveUntil or 0)then
f.idle=(f.idle or 0)+1
if f.idle>=2 then
a.log(c(false,'Job'),c(false,'Dismissed for absence: '..f.employer..'.'))
if l then l.stopReason=c(false,'Dismissed: two weeks without a single shift.')end
i.quit()end
end
return T
end
f.idle=0
if bQ<3 then return T end
f.weeksWorked=(f.weeksWorked or 0)+1
b.weeksExp=(b.weeksExp or 0)+1
if f.weeksWorked%4==0 then b.hasRec=true end
if b.stats then
local w=f.load==3 and 1 or f.load==2 and 2 or((f.craftId or 0)==16 or(f.craftId or 0)==15)and 5 or u.brainy(f.craftId)and 4 or 3
local am=b.stats[w]or 5
a.Odds.xp(3);a.Odds.grow(w,am<5 and 16 or am<7 and 8 or 4)end
if f.weeksWorked==4 then
aj.addContact(c(false,'Supervisor ').._.mayor({originId=f.cid+3}),f.employer,f.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(f,l)end
return T
end
local function dL()local h=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not h or not e then a.screen='place';return end
local Y=_.econState and _.econState(e)or{id='stable',tag=c(false,'Stable')}a.header(c(false,'Jobs'),m.title(e)..' · '..Y.tag)a.tabs({c(false,'Trades'),c(false,'Offices'),c(false,'Town Hall'),c(false,'Region')})
local aW=a.filter or 1
if aW==4 then
a.bold(16,208,c(false,'From the papers: who is hiring now'),448,18)local ah=i.findRegionalLeads(h,nil)if#ah==0 then
a.wrap(c(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local O,Q=a.pager(716,I(#ah,15),5)for ae=O,Q do
local W=ah[ae];local j=236+(ae-O)*95
local eN=W.hasUni and c(false,' · Uni')or''a.card(8,j,464,88)a.bold(16,j+7,m.title(W.city)..' ['..W.econTag..'] · ~'..W.distKm..c(false,' km')..eN,322,17)
a.text(16,j+34,W.sample.title..' · $'..W.sample.weeklyPay..c(false,'/wk'),322,16)a.text(16,j+58,W.sample.employer..c(false,' · openings: ')..W.count,322,16)a.btn(338,j+18,124,52,c(false,'Travel >'),function()a.sel=W.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if i.current then
local f=i.current
local dz=u.craftLevel(b,f.craftId or 3)local dy=u.craftWageBonusPct(b,f.craftId or 3)local bj=i.findPromotion()a.card(8,204,464,88)a.bold(16,208,(f.posTitle or b.jobTitle or c(false,'Job'))..' · '..i.tierLabel(f.tier or 1),320,16)
a.text(16,232,f.employer..' · $'..f.weeklyPay..' (+'..dy..'%)',320,16)local bH,bT=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(f)and a.Hands.take
if bH then a.btn(8,296,bT and 228 or 464,46,a.Runs.cur and c(false,'Your run')or bH=='call'and c(false,'Calls')or c(false,'Runs'),a.go('run'))end
if bT then a.btn(bH and 244 or 8,296,bH and 228 or 464,46,a.Hands.ready()and c(false,'A hard task')or c(false,'A hard task: later'),bT)end
a.text(16,256,u.craftName(f.craftId)..': '..dz..'/100 · '..c(false,'Shifts ')..f.shiftsDone..'/5',320,15)
if bj then
a.btn(334,206,130,40,c(false,'Promotion'),function()a.confirm(c(false,'Take the promotion?'),bj.title..' · $'..bj.weeklyPay..c(false,'/wk. You earn $')..f.weeklyPay..'.',function()local C,ao=i.apply(bj);a.err=not C and ao or nil
end,c(false,'Accept'))end)end
a.btn(334,bj and 248 or 226,130,40,c(false,'Resign'),function()a.confirm(c(false,'Resign?'),f.employer..'. '..c(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
p.tx(function()i.quit()end)end,c(false,'Resign'))end)end
local ag=i.listVacancies(h,aW)local ca=i.current and 350 or 204
local et=V((712-ca)/80)local cx,ea=a.pager(716,#ag,et)local eq=a.pageMax
local dT={'Грамота','Школа','Колледж','ВУЗ'}
local dU={'Basic','School','College','Univ.'}for w=cx,ea do
local g=ag[w]if g then
local j=ca+(w-cx)*80
a.card(8,j,464,74)local dm=(g.bonusPct or 0)>0 and(' (+'..g.bonusPct..'%)')or''local dV=(a.ru and dT or dU)[g.reqEdu or 1]
a.bold(16,j+6,g.title..' · $'..g.weeklyPay..c(false,'/wk')..dm,322,17)local eb=g.load==3 and c(false,'heavy')or g.load==2 and c(false,'on your feet')or c(false,'desk')a.text(16,j+29,g.employer..' · '..eb,322,16)a.text(16,j+50,c(false,'needs: ')..dV..' · '..u.craftName(g.craftId),322,16)
a.btn(340,j+12,122,50,c(false,'Apply'),function()local C,N=i.apply(g)a.err=not C and N or nil
end)end
end
if eq>1 then
elseif#ag<=1 then
local ad=ca+(#ag*80)+8
if#ag==0 then
a.wrap(c(false,
'No local openings in this category ('..Y.tag..'). Regional newspaper job ads nearby:'),ad,444,20)ad=ad+70
else
a.bold(16,ad,c(false,'Newspaper ads — booming neighbor towns:'),448,16)ad=ad+26
end
local ah=i.findRegionalLeads(h,aW)for ae=1,I(2,#ah)do
local W=ah[ae]if ad+76<=712 then
a.card(8,ad,464,72)a.bold(16,ad+6,m.title(W.city)..' ['..W.econTag..'] · ~'..W.distKm..c(false,' km'),320,16)a.text(16,ad+34,W.sample.title..' · $'..W.sample.weeklyPay..c(false,'/wk'),320,15)
a.btn(336,ad+11,126,50,c(false,'Go >'),function()a.sel=W.hex;a.screen='trip'end)ad=ad+78
end
end
end
a.bottom(a.go('place'))end
function i.pack()local f=i.current
if not f then return''end
return table.concat({f.cid,f.roleId,bx(f.employer),f.weeklyPay,f.hireDay,f.shiftsDone,
f.weeksWorked,f.load,f.craftId or 3,f.basePay or f.weeklyPay,bx(f.posTitle or''),f.tier or 1,f.leaveUntil or 0},':')end
function i.unpack(U)i.current=nil;i.pendingEvent=nil;i.leaveCallback=nil
if not U or U==''then return end
local b={}for G in(U..':'):gmatch('([^:]*):')do b[#b+1]=G end
if#b>=8 and b[1]~=''then
local cX=tonumber(b[2])or 1
local r=a8[cX]or a8[1]local cP=(b[11]and b[11]~='')and bK(b[11])or c(r[4],r[5])i.current={cid=tonumber(b[1]),roleId=cX,employer=bK(b[3]),weeklyPay=tonumber(b[4]),hireDay=tonumber(b[5]),shiftsDone=tonumber(b[6]),
weeksWorked=tonumber(b[7]),load=tonumber(b[8]),craftId=tonumber(b[9])or r[10]or 3,basePay=tonumber(b[10])or tonumber(b[4]),posTitle=cP,tier=tonumber(b[12])or r[3]or 1,leaveUntil=tonumber(b[13])or 0,}if a.person then
a.person.job=i.current.roleId
a.person.jobTitle=cP..' · '..i.current.employer
end
end
end
a.Jobs=i
p.reg('jobs_career',{workShift=i.workShift,closePayWeek=i.closePayWeek,quit=i.quit,guardLeaveTown=i.guardLeaveTown,pack=i.pack,extra=function()local f=i.current or{}
return{ed=i.lastEventDay,ei=i.lastEventIdx,sd=f.lastShiftDay,idle=f.idle,raises=f.raises,ow=f.owed}end,setExtra=function(G)i.lastEventDay,i.lastEventIdx=G.ed or-30,G.ei or 0
if i.current then i.current.lastShiftDay,i.current.idle,i.current.raises=G.sd,G.idle or 0,G.raises or 0;i.current.owed=G.ow end
end,unpack=i.unpack,deal_cards=function(al)if i.current then
al[#al+1]={(i.current.posTitle or c(false,'Job'))..': $'..i.current.weeklyPay..c(false,'/wk (')..i.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dL,job_leave=dK},
})
end
do
local a=p.V
local V,I,s,y,H=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bx,bK,aq=a.L,a.esc,a.unesc,a.roll
local m,_,aj,u,ak=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function cY(aM)local A=0
for q=1,6 do
local bh=m.near(aM,q)local r=bh and m.road(aM,bh)if r then
local cV=type(r)=='number'and m.Roads()[r]or type(r)=='table'and r or nil
local aX=cV and(tonumber(cV[3])or 1)or 1
if aX>A then A=aX end
end
end
return A
end
local function bG(P,aR,E)local C,l=a.Week.travel(P,aR)if not C then return false end
a.hero,a.sel,a.center=E,E,E
if a.Items then a.Items.onHexEnter(E)end
n.syncHere()
m.updateRoutes()local h=m.S(E)if h then aj.onArrive(h);if ak then ak.swapActiveTown(h)end;a.screen='place'else a.screen='map'end
if l and l.stopReason then a.err=l.stopReason end
if a.Trip then a.Trip.met(P)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(P)end
return true
end
n.ride=bG
local function d9(aM)if m.W(aM)~=nil then return true end
for q=1,6 do
local bh=m.near(aM,q)if bh and m.W(bh)~=nil then return true end
end
return false
end
function n.syncHere()local d3=a.Items and a.Items.hasItem(8)or false
local cB=false
local ck=false
if n.activeVid>0 then
local g=n.getVehicle(n.activeVid)if not g or g.hex~=a.hero then n.activeVid=0 end
end
for J,g in ipairs(n.vehicles)do
if g.hex==a.hero then
if n.activeVid==0 and g.cond>0 then n.activeVid=g.id end
if g.kind=='boat'and g.cond>0 then cB=true end
if g.id==n.activeVid and g.cond>0 then
if g.kind=='car'and(g.fuel or 0)>0 then ck=true end
end
end
end
a.boat=d3 or cB
a.car=ck
end
function n.getVehicle(a7)for J,g in ipairs(n.vehicles)do if g.id==a7 then return g end end
return nil
end
function n.vehiclesAt(aM)local D={}for J,g in ipairs(n.vehicles)do if g.hex==aM then D[#D+1]=g end end
return D
end
function n.cargoBonus()local g=n.getVehicle(n.activeVid)if not g or g.hex~=a.hero or g.cond<=0 then return 0,0 end
if n.spec and g.m then local c2=n.spec(g);return c2[11],c2[12]end
if g.kind=='car'then return 120,180 end
if g.kind=='cart'then return 60,90 end
if g.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(an,a6)local h=m.S(a.hero);local e=m.city(a.hero);local b=a.person
if not h or not e or e.ghost or not b then return false,c(false,'Unavailable')end
if an=='car'then
if not a6 and a.year<1930 then return false,c(false,'Auto dealerships open in 1930')end
if a6 and a.year<1922 then return false,c(false,'No used cars in this era yet')end
if not a6 and e.class<2 then return false,c(false,'Need a larger town')end
end
local ac=an=='cart'and 38 or an=='boat'and 46 or(a6 and 145 or 320)if b.cash<ac then return false,c(false,'Need ')..a.dollars(ac)end
return p.tx(function()
b.cash=b.cash-ac
local a7=1
for J,g in ipairs(n.vehicles)do a7=s(a7,g.id+1)end
n.vehicles[#n.vehicles+1]={id=a7,kind=an,hex=a.hero,cond=a6 and 5 or 9,fuel=an=='car'and(a6 and 8 or 20)or 0,}n.activeVid=a7
n.syncHere()
return true
end)end
function n.refuelOrRepair(g)local b=a.person
if not g or not b then return false end
local a5=n.tank and n.tank(g)or 20
if g.kind=='car'and(g.fuel or 0)<a5 then
if b.cash<5 then return false,c(false,'Need $5 for fuel')end
return p.tx(function()b.cash=b.cash-5;g.fuel=a5;n.syncHere();return true end)end
if g.cond<9 then
local cD=a.Items and a.Items.hasItem(9)local aa=cD and 0 or n.fixCost and n.fixCost(g)or 14
if b.cash<aa then return false,c(false,'Need parts or $')..aa end
return p.tx(function()if cD then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else b.cash=b.cash-aa end
g.cond=I(10,g.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(E)
local b=a.person;local g=n.getVehicle(n.activeVid)if not b or not g or g.hex~=a.hero or g.cond<=0 then return false,c(false,'No working vehicle here')end
local bo=m.routeSteps(E)if not bo or E==a.hero then return false,c(false,'No route')end
return p.tx(function()local bE,am={},E
while am and am~=a.hero do bE[#bE+1]=am;am=m.routeParent(am)end
local P,br,aS=0,a.hero,nil
for bV=#bE,1,-1 do
local b1=bE[bV]local aX=cY(b1)if g.kind=='car'then
if(g.fuel or 0)<=0 then aS=c(false,'Out of fuel en route!');break end
g.fuel=g.fuel-1
if aX==0 and a.rollHero(100)<=(n.spec and n.spec(g)[9]or 18)then
g.cond=s(0,g.cond-2)if g.cond==0 then aS=c(false,'The car broke down off-road!');break end
end
elseif g.kind=='boat'and not d9(b1)then
aS=c(false,'On foot from here: the boat stays by the water.');break
end
b.energy=s(0,b.energy-s(1,V(u.stepEnergy(b,4)*(g.kind=='car'and 0.35 or 0.6))))P=P+(n.hexHours and n.hexHours(g,aX>=2)or g.kind=='car'and(aX>=2 and 0.6 or 1)or 2)
br=b1
if b.energy<p.cfg.energyStop then aS=c(false,'Too tired to go on.');break end
end
if br==a.hero then return false,aS or c(false,'Could not move.')end
g.hex=br
P=s(1,math.ceil(P))if not bG(P,g.kind=='car'and'ride'or'tent',br)then return true end
if aS then a.err=aS end
return true
end)end
function n.listTickets(aK,ax)local at,aH=m.Cities()[aK],m.Cities()[ax]if not at or not aH or at.ghost or aH.ghost or aK==ax then return{}end
local eS,eU=m.xy(at.cells[1]);local eT,eV=m.xy(aH.cells[1])
local aB=s(1,math.abs(eS-eT)+math.abs(eU-eV))local D={}if at.roadNet and at.roadNet==aH.roadNet and aB<=45 then
local bl=aq(aK*13+ax,(a.elapsed or 0)+101,6)-1
local bf=s(2,y(aB*(a.year>=1955 and 0.45 or 0.75)))local b3=bf>10
local be=s(3,y(aB*0.45))+(b3 and 4 or 0)D[#D+1]={mode='bus',tag=b3 and c(false,'With overnight')or c(false,'Cheaper'),title=c(false,'Coach line'),fare=be,hours=bf,overnight=b3,seats=bl,toCid=ax
}end
if at.railNet and at.railNet==aH.railNet then
local d1=not at.station or not aH.station
if d1 then
D[#D+1]={mode='freight',tag=c(false,'Freight spur'),title=c(false,'Rail spur (freight only, no tickets)'),
fare=0,hours=0,seats=-1,toCid=ax}else
local bl=aq(aK*19+ax,(a.elapsed or 0)+202,8)local bf=s(1,y(aB*(a.year>=1955 and 0.28 or 0.40)))local be=s(5,y(aB*0.70))D[#D+1]={mode='rail',tag=c(false,'Fastest overland'),
title=c(false,'Passenger train'),fare=be,hours=bf,overnight=bf>12,seats=bl,toCid=ax}end
end
if a.year>=1938 and at.class>=3 and aH.class>=3 and aB>=10 then
local bl=aq(aK*29+ax,(a.elapsed or 0)+303,5)-1
local be=s(18,y(aB*1.65))
D[#D+1]={mode='air',tag=c(false,'Fastest'),title=c(false,'Regional flight'),fare=be,hours=s(1,y(aB*0.12)),overnight=false,seats=bl,toCid=ax}end
return D
end
function n.buyTicket(F)local b=a.person
if not F or F.seats<=0 then return false,c(false,'Sold out for today')end
if b.cash<F.fare then return false,c(false,'Not enough cash for ticket')end
return p.tx(function()b.cash=b.cash-F.fare
local du=aq(F.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if F.mode=='air'and du<=10 then
b.cash=b.cash+F.fare
a.Week.travel(1)return false,c(false,'Flight cancelled due to weather — ticket refunded in full!')end
local dG=m.Cities()[F.toCid]b.energy=s(0,b.energy-I(16,s(2,F.hours)))
bG(F.hours,'ride',dG.cells[1])return true
end)end
function n.checkHitchhike()local cZ=cY(a.hero)if cZ<=0 and not m.city(a.hero)then
return false,c(false,'No road traffic here for hitchhiking.')
end
if(a.hour or 8)>=21 then return false,c(false,'Nobody drives at night. Find a place to sleep.')end
local cF=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cF then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local b=a.person
local dX=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local ew=cZ*10
local dw=((b.stats and b.stats[5]or 5)-5)*4
local dp=u.curVolume(b)>35 and-18 or 0
local dx=H(dX+ew+dw+dp,5,85)
local r=aq(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local C=r<=dx
local E=nil
if C then
local aL,av=m.city(a.hero),{}for h,B in ipairs(m.Cities())do
if not B.ghost and h~=m.S(a.hero)and(not aL or aL.roadNet==B.roadNet)then
local bo=m.routeSteps(B.cells[1])
if bo and bo>=2 and bo<=10 then av[#av+1]=B.cells[1]end
end
end
for J,o in ipairs(av)do if o==a.sel then E=o end end
E=E or av[aq(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),s(1,#av))]if not E then C=false end
end
local N=C and(c(false,'Driver offered a lift to ')..m.shortPlace(E))
or c(false,'No one stopped this hour (wait 1h to try again).')n.hitchKey=cF
n.hitchRes={ok=C,msg=N,destHex=E}return C,N,E
end
local function cz(E,bB)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(E,bB)else bB()end
end
local function dO()local b=a.person;local h=m.S(a.hero);local e=m.city(a.hero)n.syncHere()a.header(c(false,'Travel'),m.shortPlace(a.hero))
a.tabs({c(false,'Tickets'),c(false,'Vehicles'),c(false,'Hitchhike')})if a.filter==1 then
local aZ=m.S(a.sel)if not h then
a.wrap(c(false,'Ticket offices are only in settlements.'),216,444,26)elseif not aZ or aZ==h then
a.bold(16,210,c(false,'Where you can go from here:'),448,19)local aQ={}for x,B in ipairs(m.Cities())do
if x~=h and not B.ghost then
local A
for J,F in ipairs(n.listTickets(h,x))do if F.seats>=0 and(not A or F.fare<A.fare)then A=F end end
if A then aQ[#aQ+1]={B,A}end
end
end
table.sort(aQ,function(G,j)return G[2].fare<j[2].fare end)if#aQ==0 then a.wrap(c(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local O,Q=a.pager(716,#aQ,7)for w=O,Q do
local B,F=aQ[w][1],aQ[w][2]local j=242+(w-O)*67
a.card(8,j,464,62,function()a.sel=B.cells[1];a.page=1 end)a.bold(16,j+7,m.title(B),330,20)a.text(16,j+35,F.title..' · ~'..F.hours..c(false,' h')..' · '..m.title(m.Countries()[B.country]),340,16)
a.bold(366,j+18,c(false,'from $')..F.fare,96,20,true)end
else
a.bold(16,212,c(false,'To ')..m.title(m.Cities()[aZ]),290,21)a.btn(320,206,152,42,c(false,'Other towns'),function()a.sel=a.hero end)local cH=n.listTickets(h,aZ)
if#cH==0 then
a.wrap(c(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for ae,F in ipairs(cH)do
local j=258+(ae-1)*96
a.card(8,j,464,88)a.bold(16,j+8,F.title,316,20)if F.seats<0 then
a.text(16,j+42,c(false,'No passenger service'),316,18)else
a.text(16,j+36,'$'..F.fare..' · '..c(false,'takes ')..F.hours..c(false,' h')..(F.overnight and c(false,', overnight')or''),316,18)
a.text(16,j+60,F.seats>0 and(c(false,'seats left: ')..F.seats)or c(false,'sold out today'),316,17)if F.seats>0 then
a.btn(334,j+16,128,56,c(false,'Buy'),function()cz(m.Cities()[F.toCid].cells[1],function()local C,N=n.buyTicket(F)
if not C then a.err=N end
end)end)end
end
end
end
elseif a.filter==2 then
local aL=n.vehiclesAt(a.hero)local j=208
local O,Q=a.pager(716,#aL,3)for ae=O,Q do
local g=aL[ae]local a5=n.tank(g)a.card(8,j,464,108)a.bold(16,j+7,n.name(g)..(g.id==n.activeVid and c(false,' · in use')or''),448,20)
a.text(16,j+33,c(false,'condition ')..g.cond..'/10'..(g.kind=='car'and(c(false,' · fuel ')..g.fuel..'/'..a5)or'')..c(false,' · cargo +')..n.spec(g)[11]..c(false,' kg'),448,17)local G=12
local function b9(bY,bB)a.btn(G,j+56,150,46,bY,bB);G=G+152 end
if g.kind=='car'and g.fuel<a5 or g.cond<9 then
b9(g.kind=='car'and g.fuel<a5 and c(false,'Fuel $5')or a.Items and a.Items.hasItem(9)and c(false,'Repair: parts')or c(false,'Repair $')..n.fixCost(g),function()n.activeVid=g.id;local C,ao=n.refuelOrRepair(g);a.err=not C and ao or nil
end)end
if g.id~=n.activeVid then b9(c(false,'Use it'),function()p.tx(function()n.activeVid=g.id;n.syncHere();m.updateRoutes()end)end)end
if h then
b9(c(false,'Sell $')..n.value(g),function()a.confirm(c(false,'Sell: ')..n.name(g)..'?',c(false,'You will get ')..a.dollars(n.value(g))..'.',function()a.Market.sellVehicle(g)end,c(false,'Sell'))
end)end
j=j+114
end
if#aL==0 then j=a.wrap(c(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if h and e and not e.ghost then
a.btn(8,574,464,62,c(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#n.vehicles>#aL then a.btn(8,644,464,62,c(false,'Where the rest is: my places'),a.go('spots'))end
else
local C,N,E=n.checkHitchhike()local j=a.wrap(N,216,444,26)if C and E then
a.btn(8,j+16,464,64,c(false,'Take the ride to ')..m.shortPlace(E),function()
cz(E,function()p.tx(function()u.gainCraft(b,8,0)bG(I(12,s(2,(m.routeSteps(E)or 3))),'ride',E)end)end)end)j=j+80
end
a.btn(8,j+16,464,64,c(false,'Wait by the road for an hour'),function()if a.Week.spend(60)then b.energy=s(0,b.energy-3)end
end)end
a.bottom(a.go(h and'place'or'map'))end
function n.tripOptions(eW)n.syncHere()local g=n.getVehicle(n.activeVid)if g and g.hex==a.hero and g.cond>0 then
local bi=c(false,'Go by: ')..n.name(g)a.btn(8,I(600,eW+8),464,62,bi,function()
local c1=function()local C,ao=n.driveTo(a.sel)if not C then a.err=ao end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,c1)else c1()end
end)return true
end
end
function n.pack()local cj={}for J,g in ipairs(n.vehicles)do
cj[#cj+1]=table.concat({g.id,g.kind,g.hex,g.cond,g.fuel or 0},':')end
return n.activeVid..'|'..table.concat(cj,',')..'|'end
function n.unpack(U)n.vehicles,n.activeVid={},0
if not U or U==''then return end
local dk,eQ=U:match('^(%d+)|([^|]*)|(.*)$')
n.activeVid=tonumber(dk)or 0
for ay in(eQ or''):gmatch('[^,]+')do
local x,bX,bU,bP,dZ=ay:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if x then
n.vehicles[#n.vehicles+1]={id=tonumber(x),kind=bX,hex=tonumber(bU),cond=tonumber(bP),fuel=tonumber(dZ)}
end
end
n.syncHere()end
a.Transit=n
p.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dO,},})
end
