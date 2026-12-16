local s=L17
do
local b=s.V
local I,D,r,F,K=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local d,aE,aM=b.L,b.esc,b.unesc
local o,V=b.World,b.Civic
local P={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local ba={1,1,2,10,40,1,1,2,10}local bz={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local cX={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local aq={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local cZ={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local cY={'Discount (volume)','Market price','Premium (margin)'}local g={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=P,SIZE=ba,
}function g.size(c)return ba[c.fmt]or 1 end
function g.start(ct)local q=P[ct]local B=q[5]*q[6]*q[7]*(ct==9 and 4 or 1)+q[12]*34+20
local e=B>=10000 and 1000 or B>=1000 and 100 or 10
return F(B/e)*e
end
function g.debtLimit(c)return c.illegal and 55 or r(55,F(g.start(c.fmt)*0.4))end
function g.retail(c)return c.fmt<=2 or c.fmt==9 end
local function ax(c)return b.Plant and b.Plant.has(c)end
function g.branchDef(H)return bz[H or 1]or bz[1]end
function g.branchName(H)local p=g.branchDef(H);return d(p[2],p[3])end
function g.rawName(H)local p=g.branchDef(H);return d(p[4],p[5])end
function g.activeProductsLine(c)if c.illegal then return d(false,'Shadow operations')end
if ax(c)then return b.Plant.line(c)end
local p=g.branchDef(c.prof or 1)local X=b.ru and p[6]or p[7]local ex=K(c.level or 1,1,3)local C={}for z=1,ex do C[#C+1]=X[z]end
return table.concat(C,' + ')end
function g.nextWorkshopProduct(c)local p=g.branchDef(c.prof or 1)local X=b.ru and p[6]or p[7]local d5=(c.level or 1)+1
return X[d5]or d(false,'Line modernization')end
function g.optimalStaff(c)if ax(c)then return b.Plant.stats(c).slots end
local q=P[c.fmt]or P[1]return r(1,q[5]*(c.level or 1))end
function g.weekNeed(c)if ax(c)then return I(b.Plant.stats(c).cap)end
return g.optimalStaff(c)*P[c.fmt][6]end
function g.workerWeeklyWage(c)local l=o.Cities()[c.cid]return K(F((V.meanWeeklyWage(l)or 34)*0.68),14,60)
end
function g.cityProducesBranch(i,H)local h=o.Cities()[i]if not h or h.ghost then return false,nil end
local p=g.branchDef(H)if h.now>0 and h.items then
for t=1,D(3,#h.items)do
local ae=h.items[t]if p[9][ae]then return true,o.goods(ae)end
end
end
local aa=h.cells[1]
if H==1 and o.oreAt(aa)then return true,d(false,'Local ore')end
if H==2 and(o.B(aa)==3 or o.farmAt(aa))then return true,d(false,'Local hides & cotton')end
if H==3 and o.B(aa)==1 then return true,d(false,'Local timber')end
if H==4 and(o.farmAt(aa)or o.B(aa)==2)then return true,d(false,'Local farms')end
return false,nil
end
function g.scanSupplyChain(i,H)local dQ,dP=g.cityProducesBranch(i,H)local cl,cm,bE=nil,nil,999
local co=o.Cities()[i]if co then
local cd,cf=o.xy(co.cells[1])for b_,bo in ipairs(o.Cities())do
if b_~=i and not bo.ghost then
local N,dI=g.cityProducesBranch(b_,H)if N then
local ce,cg=o.xy(bo.cells[1])local q=math.abs(cd-ce)+math.abs(cf-cg)
if q<bE then bE,cl,cm=q,b_,dI end
end
end
end
end
return{localOk=dQ,localGood=dP,neighborCid=cl,neighborGood=cm,neighborDist=bE}end
function g.effectiveSupplyCosts(c)
local w,p,h=g.supplyBase(c)if ax(c)then w=r(1,F(w*b.Plant.stats(c).raw*10)/10)end
return w,p,h
end
function g.supplyBase(c)local q=P[c.fmt]or P[1]if c.illegal then return c.unitCost,c.delivery,d(false,'Shadow channels')end
if(c.supplyMode or 0)==0 then return c.unitCost,c.delivery,d(false,'Standard wholesale')end
local bn=(c.mgrTier and aq[c.mgrTier])and aq[c.mgrTier][6]or 1.0
local ai=g.scanSupplyChain(c.cid,c.prof or 1)if c.supplyMode==1 then
if ai.localOk then
return r(1,F(q[7]*0.75*bn*10)/10),0,d(false,'Local raw (-25%)')else
return r(1,F(q[7]*1.12*bn*10)/10),c.delivery,d(false,'Middlemen (+12%)')end
else
if ai.neighborCid then
local bo=o.Cities()[ai.neighborCid]
local dJ=b.Transit and#b.Transit.vehicles>0
local dk=dJ and r(2,F(ai.neighborDist*0.6*ba[c.fmt]))or r(5,F(ai.neighborDist*1.3*ba[c.fmt]))return r(1,F(q[7]*0.72*bn*10)/10),dk,d(false,'From ')..o.title(bo)
else
return r(1,F(q[7]*1.08*bn*10)/10),c.delivery,d(false,'Distant supply')end
end
end
function g.hasFirmIn(i)for x,c in ipairs(g.firms)do if c.cid==i and c.cond>0 then return true end end
return false
end
function g.raidRiskPct(c)if not c or not c.illegal or c.conserved or c.cond<=0 then return 0 end
return(b.Ward.raid(c))end
function g.listManagerCandidates(i,c)local a_=(c and g.size(c)or 1)^0.6
local C={}for bv=1,3 do
local a5=aq[bv]local aG=V.mayor({originId=i*19+bv*11})C[bv]={tier=bv,name=aG,role=d(a5[2],a5[3]),exp=a5[4],salary=F(a5[5]*a_),maxShops=a5[8],
}end
return C
end
function g.hireManager(c,a0)if not c then return false end
return s.tx(function()if not a0 then
c.hasManager=false;c.mgrTier=0;c.mgrName='';c.mgrPay=0
else
c.hasManager=true;c.mgrTier=a0.tier;c.mgrName=a0.name;c.mgrPay=a0.salary
b.log(d(false,'Staff'),d(false,'Hired manager '..a0.name))end
return true
end)end
function g.openNew(i,_,dM,dj,dD,bF)
local a=b.person;local l=o.Cities()[i];local q=P[_]if not a or not l or l.ghost or not q then return false,d(false,'Unavailable')end
local cw=dM or 0
local b9=q[4]+cw
if a.cash<b9 then return false,d(false,'Need ')..b.dollars(b9)end
local db=o.Countries()[l.country].rate or 5
local bU=q[13]and not dD
local H=bF or g.chosenBranch or 1
return s.tx(function()a.cash=a.cash-b9
local J=g.nextId;g.nextId=g.nextId+1
local ai=g.scanSupplyChain(i,H)
local c7=bF==nil and 0 or((not ai.localOk and ai.neighborCid)and 2 or 1)local aG=dj or((bU or _==9 or _<=2)and d(q[2],q[3])or(d(q[2],q[3])..' · '..g.branchName(H)))local c={id=J,cid=i,fmt=_,prof=H,name=aG,cash=cw,stock=0,
unitCost=q[7],sellPrice=q[8],priceMode=2,supplyMode=c7,rent=q[9],delivery=q[10],upkeep=q[11],taxPct=bU and 0 or K(F(db*0.25),3,12),workers=bF==nil and q[12]or r(1,q[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=g.start(_),conserved=false,cond=9,level=1,illegal=bU,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}g.firms[#g.firms+1]=c
g.selIdx=#g.firms
if b.log then b.log(d(false,'Business'),d(false,'Opened '..aG))end
return true,c
end)end
function g.acquireExisting(i,t,aW,c4)local a=b.person;local l=o.Cities()[i]if not a or not l or l.ghost or not l.business or not l.business[t]then return false,d(false,'Unavailable')end
for x,bN in ipairs(g.firms)do
if bN.cid==i and bN.acqK==t and bN.acqU==aW then return false,d(false,'Already owned')end
end
local x,x,x,cq,dg=V.company(l,t,aW)local _=t==13 and 5 or 2
local q=P[_]local bB=c4 or F(q[4]*(dg and 0.55 or 1.15)*r(2,cq)/8)if a.cash<bB then return false,d(false,'Asking price: ')..b.dollars(bB)end
local dm=(t==13 and l.items and cX[l.items[1]])or g.chosenBranch or 1
return s.tx(function()a.cash=a.cash-bB
local J=g.nextId;g.nextId=g.nextId+1
local aG=t==13 and(d(false,'Plant "')..o.product(l,1)..'»')or select(2,V.shopProfile(l,aW))
local c={id=J,cid=i,fmt=_,prof=dm,name=aG,cash=g.start(_),stock=F(q[5]*q[6]*0.3),unitCost=q[7],sellPrice=q[8],priceMode=2,supplyMode=1,rent=0,delivery=q[10],upkeep=q[11],taxPct=5,workers=q[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=g.start(_),conserved=false,cond=r(3,cq),level=1,illegal=false,acqK=t,acqU=aW,lastSales=0,lastProfit=0,lastEvent='',}g.firms[#g.firms+1]=c
g.selIdx=#g.firms
if b.Town then b.Town.touch();b.Town.settle(i)end
if b.log then b.log(d(false,'Acquisition'),d(false,'Bought '..aG))end
return true,c
end)end
function g.upgradeCost(c)local q=P[c.fmt]or P[1]return F(q[4]*0.60*(c.level or 1))
end
function g.upgradeFirm(c)local a=b.person
if not c or c.cond<=0 then return false,d(false,'Enterprise closed')end
if(c.level or 1)>=5 then return false,d(false,'Max level 5 reached!')end
local U=g.upgradeCost(c)
if a.cash<U then return false,d(false,'Upgrade costs ')..b.dollars(U)end
local d2=g.nextWorkshopProduct(c)return s.tx(function()a.cash=a.cash-U
if ax(c)then b.Plant.grow(c)else c.level=(c.level or 1)+1 end
c.cond=D(10,(c.cond or 8)+2)
c.lastEvent=(c.level<=3 and not c.illegal)and d(false,'Opened Workshop #'..c.level..': '..d2..'!')or d(false,'Expanded capacity (Lv.'..c.level..')!')if b.log then b.log(d(false,'Expansion'),c.name..' — '..c.lastEvent)end
return true
end)end
function g.liquidationValue(c)if not c then return 0 end
local q=P[c.fmt]or P[1]local dA=F(q[4]*(1+((c.level or 1)-1)*0.4)*(r(0,c.cond)/10.0)*0.55)local en=F((c.stock or 0)*(c.unitCost or 2)*0.8)return r(0,(c.cash or 0)+en+dA)
end
function g.closeAndSellFirm(bk)local c=g.firms[bk];local a=b.person
if not c or not a then return false end
local aH=g.liquidationValue(c)return s.tx(function()a.cash=a.cash+aH
if b.Under and b.Under.bookie and b.Under.bookie.cid==c.cid and c.fmt==6 then
b.Under.bookie=nil
end
if b.log then b.log(d(false,'Business Sold'),d(false,'Sold '..c.name..' (+$'..aH..').'))end
table.remove(g.firms,bk)g.selIdx=K(g.selIdx,1,r(1,#g.firms))
return true,aH
end)end
function g.transferCash(c,aD)local a=b.person
if not c or not a or aD==0 then return false end
if aD>0 and a.cash<aD then return false,d(false,'Not enough personal cash')end
if aD<0 and c.cash<(-aD)then return false,d(false,'Not enough firm cash')end
return s.tx(function()a.cash=a.cash-aD
c.cash=c.cash+aD
return true
end)end
function g.buyBatch(c,b4)
if not c or c.cond<=0 or b4<=0 then return false end
local aX=(c.supplyMode or 0)==0 and c.unitCost or select(1,g.effectiveSupplyCosts(c))local U=F(b4*aX)if c.cash<U then return false,d(false,'Firm cash needed: ')..b.dollars(U)end
return s.tx(function()c.cash=c.cash-U
c.unitCost=aX
c.stock=(c.stock or 0)+b4
return true
end)end
function g.payFrom(c,aB)local a=b.person
local w=K(c.cash,0,aB);c.cash=c.cash-w;aB=aB-w
local p=K(a.cash,0,aB);a.cash=a.cash-p;aB=aB-p
c.cash=c.cash-aB
end
local bG
local function dU(c,A)if b.jailed and b.jailed()then return false end
if g.pendingEvent or c.illegal or g.retail(c)or c.conserved then return false end
local dW=(c.mgrTier and aq[c.mgrTier])and aq[c.mgrTier][9]or 1.0
local dd=F(14*dW*(ax(c)and b.Plant.stats(c).calm or 1))if b.rollHero(100)>dd then return false end
local ac=b.rollHero(3)g.pendingEvent=bG(c,ac)g.pendingEvent.kind=ac
if A then A.stopReason=g.pendingEvent.title end
return true
end
bG=function(c,ac)local R=g.size(c)local a=b.person
if ac==1 then
return{firmId=c.id,title=d(false,'Factory Emergency · Machine Injury!'),desc=d(false,
'At "'..c.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),opts={{d(false,'Pay clinic, family aid & safety guards (-$'.. 85*R..')'),function()
s.tx(function()g.payFrom(c,85*R)c.lastEvent=d(false,'Paid medical care & safety guards')b.log(d(false,'Emergency'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},{d(false,'Blame the worker (-$'.. 15*R..', inspection & court risk!)'),function()
s.tx(function()g.payFrom(c,15*R);c.cond=r(1,c.cond-1)c.lastEvent=d(false,'Workers angry over injury handling!')if b.rollHero(100)<=50 and b.EduLaw then
b.EduLaw.openCase(c.cid,d(false,'Workplace safety violation'),180*R,14,4)
end
b.log(d(false,'Scandal'),c.name..d(false,': a complaint to the inspectors after the injury!'))g.pendingEvent=nil
end)end},}}elseif ac==2 then
return{firmId=c.id,title=d(false,'Emergency · Workshop Fire!'),
desc=d(false,'Wiring caught fire near the raw material bay at "'..c.name..'"!'),opts={{d(false,'Pay fire & electrical crew (-$'.. 70*R..', save stock)'),function()
s.tx(function()g.payFrom(c,70*R)c.lastEvent=d(false,'Fire contained, stock saved (-$'.. 70*R..')')b.log(d(false,'Fire'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},{d(false,'Fight fire ourselves ($0 · lose stock & -3 cond)'),function()
s.tx(function()c.stock=0;c.cond=r(1,c.cond-3)c.lastEvent=d(false,'Raw stock burned, machines damaged (-3)!')b.log(d(false,'Fire'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},}}else
return{firmId=c.id,title=d(false,'Labor Dispute · Strike Threat'),desc=d(false,'Workers at "'..c.name..'" demand a $'.. 40*R..' bonus this week or threaten a walkout:'),
opts={{d(false,'Pay crew bonus (-$'.. 40*R..', output +20%)'),function()s.tx(function()g.payFrom(c,40*R);c.boost=1
c.lastEvent=d(false,'Bonus paid — crew boosted output!')
g.pendingEvent=nil
end)end},{d(false,'Refuse demands (1-week strike shutdown!)'),function()s.tx(function()c.idle=1
c.lastEvent=d(false,'The shop will stand idle for a week!')
b.log(d(false,'Strike'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},}}end
end
function g.bankrupt(c,A)c.cond=0;c.stock=0;c.conserved=true
c.lastEvent=d(false,'"'..c.name..'" went bankrupt.')b.log(d(false,'Bankrupt'),c.lastEvent)
if A then A.stopReason=c.lastEvent end
end
function g.reopen(c)return 30*g.size(c)end
function g.setConserved(c,bq)local a=b.person
if bq then return s.tx(function()c.conserved=true;c.rest=0;c.lastEvent=d(false,'Mothballed: no costs.');return true end)end
if c.cond<2 then return false,d(false,'Repair first: the equipment is wrecked.')end
local h=g.reopen(c)if a.cash<h then return false,d(false,'You need ')..b.dollars(h)..'.'end
return s.tx(function()a.cash=a.cash-h;c.conserved=false;c.lastEvent=d(false,'Open again.');return true end)
end
function g.repairCost(c)return r(8,F((P[c.fmt]or P[1])[4]*0.05))end
function g.repair(c)local a,h=b.person,g.repairCost(c)if c.cond>=10 then return false,d(false,'The equipment is fine.')end
if a.cash+r(0,c.cash)<h then return false,d(false,'You need ')..b.dollars(h)end
return s.tx(function()g.payFrom(c,h);c.cond=D(10,c.cond+2);return true end)end
function g.stepFirmWeek(c,Z,A)if not c or c.cond<=0 then return 0 end
local l=o.Cities()[c.cid]if not l or l.ghost or c.conserved then
c.rest=(c.rest or 0)+1
if c.rest%4==0 or not l or l.ghost then c.cond=r(0,c.cond-1)end
c.lastSales=0;c.lastProfit=0
return 0
end
local dL=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
local dK=o.C(b.hero)~=l.country
if(dL or dK)and not c.hasManager then
local ay=c.rent+c.upkeep+(c.workers or 0)*g.workerWeeklyWage(c)c.cash=c.cash-ay
c.lastSales=0;c.lastProfit=-ay
c.lastEvent=d(false,'Nobody in charge: costs -$')..ay
if A then A.bizProfit=(A.bizProfit or 0)-ay end
if c.cash<-g.debtLimit(c)then g.bankrupt(c,A)end
return c.lastProfit
end
local q=P[c.fmt]or P[1]
local aj=g.optimalStaff(c)local cS=q[6]local L=Z==nil and ax(c)and b.Plant.stats(c)or nil
local bX=L and L.cap or aj*cS
local cH=(not c.hasManager and o.S(b.hero)==c.cid and(c.fmt<=3 or c.fmt==9))and 1 or 0
local bh=D(aj,(c.workers or 0)-(Z==nil and b.Works and b.Works.away(c)or 0)+cH)if Z~=nil and bh==0 then bh=aj end
local a3=L and I(bX*bh/aj)or bh*cS
local bm=1.0
if L then
local dZ=(c.hasManager and({2,3,12})[c.mgrTier]or 1)+L.order
if L.teams>dZ then bm=0.62 end
elseif Z==nil and(c.level or 1)>=2 and not c.illegal then
local dT=(c.hasManager and c.mgrTier and aq[c.mgrTier])and aq[c.mgrTier][8]or 1
if(c.level or 1)>dT then
bm=0.62
end
end
local as,aP=c.unitCost,c.delivery
if Z==nil then
as,aP=g.effectiveSupplyCosts(c)if L then aP=I(aP*L.del)end
if b.Town and b.Town.store(c)then aP=I(aP/2)end
if c.illegal then
local eg=g.raidRiskPct(c)if b.rollHero(100)<=eg then
local cO=r(0,c.cash)c.cash=0;c.stock=0;c.cond=r(0,c.cond-4);c.conserved=true
c.lastSales=0;c.lastProfit=-cO
c.lastEvent=d(false,'POLICE RAID! Seized $'..cO..'!')
b.log(d(false,'Raid'),c.name..': '..c.lastEvent)if b.EduLaw then b.EduLaw.openCase(c.cid,d(false,'Illegal enterprise'),90+(c.level or 1)*30,21,3)end
if A then A.stopReason=c.lastEvent end
return c.lastProfit
end
end
if c.hasManager and c.stock<a3 and c.cash>=as*5 then
local b1=D(a3-c.stock,I((c.cash*0.72)/as))if b1>0 then
c.cash=c.cash-F(b1*as)c.unitCost=as
c.stock=c.stock+b1
end
end
if cH==1 and b.person and c.stock<a3*0.5 then
local ah=D(a3,I(r(0,c.cash+25)*0.8/r(1,as)))
if ah>0 then c.cash=c.cash-F(ah*as);c.unitCost=as;c.stock=c.stock+ah end
end
dU(c,A)end
local dz=I(bX*(c.cond/10.0))local ef=(c.fmt>=4 and not c.illegal and not(L and L.power)and((l.power or 70)<40 or b.Works and b.Works.lacks(c.cid,15)))and 0.5 or 1.0
local bl=I(D(c.stock,D(dz,a3))*ef*bm)local aw=1.0
if Z==nil then
if(c.idle or 0)>0 then c.idle=c.idle-1;bl=0 end
if(c.boost or 0)>0 then c.boost=c.boost-1;aw=1.2 end
if b.Events and b.Events.bizMult then aw=aw*b.Events.bizMult(c)end
if L then bl=I(D(bl*L.work,c.stock))end
if c.illegal or g.retail(c)then aw=aw*b.Ward.trade(c)end
if c.deal then aw=aw*c.deal.m;c.deal.w=c.deal.w-1;if c.deal.w<=0 then c.deal=nil end end
c.wear=(c.wear or 0)+(L and L.wear or 1)if c.wear>=13 then c.wear=0;c.cond=r(1,c.cond-1)end
end
local dO=Z~=nil and 0 or L and L.val or(((c.level or 1)-1)*2)local bs=c.priceMode or 2
local ek=Z~=nil and c.sellPrice or((bs==1 and r(as+0.5,q[8]*0.9)or bs==3 and q[8]*1.2 or q[8])+dO)local ec=bs==1 and 1.28 or bs==3 and 0.74 or 1.0
local dX=(c.hasManager and c.mgrTier and aq[c.mgrTier])and aq[c.mgrTier][7]or 1.0
local cD=1.0
if Z==nil then
local dR=(b.Politics and b.Politics.cityTax and b.Politics.cityTax[c.cid])or 10
local er=dR>14 and 0.82 or 1.0
local cE=b.rollHero(100)cD=(cE<=20 and 0.50 or cE>=82 and 1.25 or 1.0)*er
end
local c6=Z or I((L and L.dem or bX)*cD*ec*dX*aw)local aU=D(bl,r(0,c6))local cp=F(aU*c.unitCost)
c.stock=c.stock-aU
local a7=F(aU*ek)local bx=g.workerWeeklyWage(c)local bV=(c.workers or 0)*bx+(c.hasManager and(c.mgrPay or 30)or 0)local eq=c.illegal and 0 or F(a7*(c.taxPct or 5)/100.0)local dl=aU>0 and(Z~=nil and c.delivery or aP)or 0
local a2=bV+c.rent+dl+c.upkeep+eq+(L and L.keep or 0)c.lastTax=nil
if Z==nil and not c.illegal then
local ae,R=a7-cp-a2,g.size(c)local B=F(r(0,ae-250*R)*0.25+r(0,ae-1000*R)*0.2)if B>0 then a2=a2+B;c.lastTax=B end
end
c.cash=c.cash+a7-a2
c.lastSales=a7
c.lastProfit=a7-cp-a2
if Z==nil then
if aU==0 and(c.workers or 0)>0 then
c.lastEvent=d(false,'Idle: 0 raw stock, paid -$ '..bV..' wages!')
elseif(c.workers or 0)>aj then
c.lastEvent=d(false,'Overstaffed by '..((c.workers or 0)-aj)..'!')elseif(c.level or 1)>=2 and bm<1.0 then
c.lastEvent=d(false,'Need senior manager for '..c.level..' workshops!')
else
c.lastEvent=d(false,'Sold '..aU..' u · Payroll -$'..bV)end
end
local bK=0
if Z==nil and c.autoDiv and c.cash>(c.reserve or g.start(c.fmt))and b.person then
bK=c.cash-(c.reserve or g.start(c.fmt))
c.cash=c.reserve or g.start(c.fmt)b.person.cash=b.person.cash+bK
end
if A then
A.bizProfit=(A.bizProfit or 0)+c.lastProfit
A.bizDivs=(A.bizDivs or 0)+bK
end
if Z==nil and c.cash<-g.debtLimit(c)then
g.bankrupt(c,A)end
return c.lastProfit
end
function g.equity(c)return(c.cash or 0)+(c.stock or 0)*(c.unitCost or 0)end
function g.getOwnedOverride(i,t,aW)for x,c in ipairs(g.firms)do
if c.cid==i and c.acqK==t and c.acqU==aW and c.cond>0 then
return{annualSales=(c.lastSales or 0)*312,condition=c.cond}
end
end
return nil
end
function g.getNewFirmsCityDelta(i,dh)local bP,bQ=0,0
for x,c in ipairs(g.firms)do
if c.cid==i and c.acqK==0 and not c.illegal and not c.conserved and c.cond>0 then
local cj=(c.lastSales or 0)*312
bP=bP+cj
bQ=bQ+I(cj*(dh or 5)/100)end
end
return bP,bQ
end
local function aL(dC)return function()local N,m=dC();b.err=not N and m or nil end end
local function ds()local i=o.S(b.hero);local l=o.city(b.hero);local a=b.person
if i and l and l.ghost then i=nil end
b.header(d(false,'My business'),d(false,'Wallet ')..b.dollars(a.cash))b.tabs({d(false,'Mine'),d(false,'Open new'),d(false,'Shadow')})if b.filter==1 then
if#g.firms==0 then
b.wrap(d(false,
'You own nothing yet. A market stall for $350 feeds one person and needs no workers. See "Open new".'),216,444,26)else
g.selIdx=K(g.selIdx,1,#g.firms)local c=g.firms[g.selIdx]local aX=g.effectiveSupplyCosts(c)local aj=g.optimalStaff(c)
local bx=g.workerWeeklyWage(c)local d9=(c.workers or 0)*bx+(c.hasManager and(c.mgrPay or 0)or 0)local dH=o.Cities()[c.cid]b.card(8,206,464,152)b.bold(16,212,c.name,#g.firms>1 and 330 or 444,20)if#g.firms>1 then
b.btn(358,210,106,40,g.selIdx..' / '..#g.firms..' ›',function()g.selIdx=(g.selIdx%#g.firms)+1 end)
end
b.text(16,240,o.title(dH)..' · '..g.activeProductsLine(c),336,17)b.text(16,264,d(false,'Cash ')..b.dollars(c.cash)..d(false,' · raw ')..c.stock..d(false,' · last week ')..b.dollars(c.lastProfit),444,18)b.text(16,290,d(false,'Workers ')..(c.workers or 0)..d(false,' of ')..aj..(b.Works.away(c)>0 and d(false,' (on site ')..b.Works.away(c)..')'or'')..d(false,' · wages ')..b.dollars(d9)..d(false,' · gear ')..c.cond..'/10',444,18)
b.wrap(c.conserved and c.cond>0 and d(false,'Closed, not working.')or c.lastEvent~=''and c.lastEvent or d(false,'Results come on Monday.'),316,444,19,2)if c.cond>0 and c.conserved then
b.btn(8,368,464,60,d(false,'Reopen · ')..b.dollars(g.reopen(c)),aL(function()return g.setConserved(c,false)end))
b.btn(8,436,464,60,d(false,'Repair · ')..b.dollars(g.repairCost(c)),aL(function()return g.repair(c)end))b.btn(8,504,464,60,d(false,'Cash and sale'),b.go('biz_cash'))elseif c.cond>0 then
local aJ=aj>=100 and 20 or aj>=20 and 5 or 1
b.btn(8,366,228,54,aJ>1 and d(false,'Fire: ')..aJ or d(false,'Fire a worker'),function()if(c.workers or 0)>0 then s.tx(function()c.workers=r(0,c.workers-aJ)end)end
end)b.btn(244,366,228,54,(aJ>1 and d(false,'Hire: ')..aJ or d(false,'Hire'))..' · '..b.dollars(bx*aJ)..d(false,'/wk'),function()
if(c.workers or 0)>=aj then b.err=d(false,'No more places: an extra worker would be paid for nothing.');return end
s.tx(function()c.workers=D(aj,(c.workers or 0)+aJ)end)end)local cz=g.weekNeed(c)-(c.stock or 0)
local ah=cz>0 and r(5,D(cz,I(r(0,c.cash-1)/aX)))or 0
b.btn(8,428,228,54,ah>0 and d(false,'Raw: ')..ah..' · '..b.dollars(F(ah*aX))or d(false,'Raw stock for a week'),aL(function()if ah<=0 then return true end;return g.buyBatch(c,ah)end))
b.btn(244,428,228,54,c.illegal and d(false,'Raid risk ')..g.raidRiskPct(c)..'% ›'or(c.supplyMode==1 and d(false,'Raw: local')or c.supplyMode==2 and d(false,'Raw: imported')or d(false,'Raw: wholesale'))..(c.illegal and''or' $'..aX),function()
if c.illegal then b.Ward.risk(c)else s.tx(function()c.supplyMode=(c.supplyMode==1)and 2 or 1 end)end
end)b.btn(8,490,228,54,(b.ru and cZ or cY)[c.priceMode or 2],function()s.tx(function()c.priceMode=((c.priceMode or 2)%3)+1 end)end)
b.btn(244,490,228,54,c.hasManager and c.mgrName or d(false,'Hire a manager'),b.go('biz_mgr'))b.btn(8,552,228,54,d(false,'Repair · ')..b.dollars(g.repairCost(c)),aL(function()return g.repair(c)end))b.btn(244,552,228,54,d(false,'Cash and sale'),b.go('biz_cash'))
if ax(c)then
b.btn(8,614,464,58,g.retail(c)and d(false,'The building: departments and counters')or d(false,'The building: workshops and equipment'),function()b.Plant.open(c)end)elseif(c.level or 1)<5 then
local eu=g.upgradeCost(c)local cT=((c.level or 1)<3 and not c.illegal and(d(false,'New shop: ')..g.nextWorkshopProduct(c))or d(false,'Expand capacity'))..' · '..b.dollars(eu)b.btn(8,614,464,58,cT,function()b.confirm(d(false,'Expand?'),cT..d(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),aL(function()return g.upgradeFirm(c)end),d(false,'Expand'))
end)end
b.text(16,684,d(false,'Weekly results are counted on Monday morning.'),448,17)else
b.btn(8,420,464,60,d(false,'Sell what is left · ')..b.dollars(g.liquidationValue(c)),function()g.closeAndSellFirm(g.selIdx)end)
end
end
elseif not i then
b.wrap(d(false,'You need to be in a living settlement.'),216,444,26)elseif b.filter==2 then
local H=g.chosenBranch or 1
local eB=g.branchDef(H)local ai=g.scanSupplyChain(i,H)
b.btn(8,206,464,56,d(false,'Branch: ')..g.branchName(H)..'  ›',function()g.chosenBranch=(H%#bz)+1 end)local k=b.wrap(d(false,'Raw: ')..g.rawName(H)..'. '..(ai.localOk and(d(false,'Found here (')..ai.localGood..d(false,'), a quarter cheaper.'))
or ai.neighborCid and(d(false,'Bring from ')..o.title(o.Cities()[ai.neighborCid])..'.')or d(false,'Imported only, dearer.')),270,444,23,3)+6
for t,z in ipairs({1,2,3,4,9})do
local q=P[z]local bw=g.start(z)local U=q[4]+bw
local cP=(l.d and l.d.pop or 0)<q[5]*18
b.btn(8,k+(t-1)*60,464,54,d(q[2],q[3])..' · '..b.money(U)..(cP and d(false,' · town too small')or'')..(b.Power.needs(z)and(b.Power.granted(i,z,H)and d(false,' · permitted')or d(false,' · permit needed'))or q[12]>0 and(d(false,' · workers ')..q[12])or d(false,' · no workers')),function()
if cP then b.err=d(false,'There are not enough workers and buyers here. You need a bigger town.');return end
if b.Power.needs(z)then b.Power.pick={f=z};b.screen='permit';return end
if a.cash<U then g.credit(U,d(q[2],q[3]),function()return g.openNew(i,z,bw,nil,false,H)end);return end
b.confirm(d(false,'Open: ')..d(q[2],q[3])..'?',g.branchName(H)..', '..o.title(l)..'. '..d(false,'Price ')..b.dollars(U)..d(false,', of which ')..b.dollars(bw)..d(false,' goes into the till for raw stock and the first wages.'),function()
local N,m=g.openNew(i,z,bw,nil,false,H)if N then b.filter=1 else b.err=m end
end,d(false,'Open'))end)end
k=k+5*60
if l.business and l.business[13]and l.business[13].count>0 and k+54<=686 then
b.btn(8,k,464,54,d(false,'Buy the town plant: ')..o.product(l,1),function()
local cK=b.Town.plan(i);for z=1,cK.n do local E=cK[z];if E.t=='obj'and E.k==13 and E.u==1 then b.Owner.go(i,z);return end end
b.err=d(false,'The plant is already sold.')end)end
else
local k=b.wrap(d(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for bk,_ in ipairs({6,7,8})do
local q=P[_]b.btn(8,k+(bk-1)*70,464,62,d(q[2],q[3])..' · '..b.dollars(q[4]+g.start(_)),function()
if _==6 and b.Under and b.Under.bookie then b.err=d(false,'You already have an office.');return end
b.Ward.choose(_)end)end
end
b.bottom(b.go(i and'place'or'hero'))end
function g.credit(U,d0,da)local a=b.person
local a6,cC,by=b.EduLaw.finance(U)
if U<3000 or not a6 or a.cash<a6 then
b.err=d(false,'You are short of ')..b.dollars(U-a.cash)..'.'..(U>=3000 and(a6 and d(false,' On credit you need ')..b.dollars(a6)..d(false,' of your own.')or' '..cC)or'');return
end
b.confirm(d(false,'Buy on credit?'),d0..'. '..d(false,'Your own ')..b.money(a6)..d(false,', the bank lends ')..b.money(cC)..d(false,' at 8% a year, payment ')..b.dollars(by)..d(false,' a week. After four missed payments the bank sells the business.'),function()
s.tx(function()local N,m=b.EduLaw.buyOnCredit(U,da)if N then b.filter=1;b.navFilter=true;b.screen='business'else b.err=m;return false end
return true
end)end,d(false,'Take it'))end
local function dr()local c=g.firms[g.selIdx]
if not c then b.screen='business';return end
b.header(d(false,'Manager'),c.name)local k=b.wrap(d(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local eb={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local ea={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for z,h in ipairs(g.listManagerCandidates(c.cid,c))do
local aZ=c.hasManager and c.mgrTier==h.tier
b.card(8,k,464,112)b.bold(16,k+8,h.name,320,20)b.text(16,k+36,h.role..' · $'..h.salary..d(false,'/wk'),320,17)b.wrap((b.ru and eb or ea)[z],k+62,444,20,2)
if aZ then b.text(340,k+16,d(false,'hired'),120,18,true)else b.btn(340,k+8,124,46,d(false,'Hire'),function()g.hireManager(c,h);b.screen='business'end)end
k=k+120
end
if c.hasManager then
b.btn(8,k+4,464,58,d(false,'Dismiss the manager'),function()g.hireManager(c,nil);b.screen='business'end)
end
b.bottom(b.go('business'))end
local function dp()local c=g.firms[g.selIdx];local a=b.person
if not c or not a then b.screen='business';return end
b.header(d(false,'Firm cash'),c.name)b.bold(16,74,d(false,'Firm ')..b.dollars(c.cash)..d(false,'   you ')..b.dollars(a.cash),448,22)
b.text(16,112,d(false,'Put into the firm'),448,18)b.text(16,206,d(false,'Take for yourself'),448,18)local a_=g.size(c)>=40 and 100 or g.size(c)>=10 and 20 or 1
for z,w in ipairs({50*a_,250*a_,1000*a_})do
local v=8+(z-1)*158
b.btn(v,136,148,56,'+'..b.Purse.short(w),aL(function()return g.transferCash(c,w)end))
b.btn(v,230,148,56,'-'..b.Purse.short(w),aL(function()return g.transferCash(c,-w)end))end
local b8=r(0,(c.cash or 0)-(c.reserve or g.start(c.fmt)))b.btn(8,296,464,58,d(false,'Take all above the reserve · ')..b.dollars(b8),function()
if b8>0 then g.transferCash(c,-b8)else b.err=d(false,'Nothing above the reserve.')end
end)b.btn(8,362,228,58,d(false,'Reserve: ')..b.Purse.short(c.reserve or g.start(c.fmt))..'  ›',function()local ag=c.reserve or g.start(c.fmt)
local B=g.start(c.fmt)s.tx(function()c.reserve=ag<B and B or ag<B*2 and B*2 or ag<B*4 and B*4 or ag<B*8 and B*8 or F(B/2)end)end)b.btn(244,362,228,58,d(false,'Weekly payout: ')..(c.autoDiv and d(false,'on')or d(false,'off')),function()s.tx(function()c.autoDiv=not c.autoDiv end)
end)if c.cond>0 and not c.conserved then
b.btn(8,440,464,58,d(false,'Mothball (no costs, no profit)'),function()g.setConserved(c,true)end)end
local cB=g.liquidationValue(c)b.btn(8,506,464,62,d(false,'Sell the business · ')..b.dollars(cB),function()
b.confirm(d(false,'Sell the business?'),c.name..'. '..d(false,'You will get ')..b.dollars(cB)..d(false,' including the cash. This cannot be undone.'),function()g.closeAndSellFirm(g.selIdx);b.screen='business'
end,d(false,'Sell'))end)b.bottom(b.go('business'))end
local function dq()local n=g.pendingEvent
if not n then b.screen=#g.firms>0 and'business'or'place';return end
b.header(n.title)local k=b.wrap(n.desc,80,444,26)for z,cG in ipairs(n.opts)do
b.btn(8,r(230,k+22)+(z-1)*84,464,74,cG[1],function()cG[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function g.grow(c)local q,R=P[c.fmt]or P[1],g.size(c)
c.unitCost,c.sellPrice,c.delivery,c.upkeep=q[7],q[8],q[10],q[11]if c.rent>0 then c.rent=q[9]end
c.workers,c.stock,c.cash,c.mgrPay=c.workers*R,c.stock*R,c.cash*R,F((c.mgrPay or 0)*R^0.6)c.lastSales,c.lastProfit,c.reserve=c.lastSales*R,c.lastProfit*R,g.start(c.fmt)
end
function g.pack()local C={}for x,c in ipairs(g.firms)do
C[#C+1]=table.concat({c.id,c.cid,c.fmt,aE(c.name),c.cash,c.stock,c.unitCost,c.sellPrice,c.rent,c.delivery,c.upkeep,c.taxPct,c.workers,c.hasManager and 1 or 0,c.conserved and 1 or 0,c.cond,c.acqK,c.acqU,c.lastSales,c.lastProfit,
c.level or 1,c.illegal and 1 or 0,c.prof or 1,c.priceMode or 2,c.supplyMode or 1,c.mgrTier or 0,aE(c.mgrName or''),c.mgrPay or 0,c.autoDiv and 1 or 0,c.reserve or g.start(c.fmt)},':')end
return g.nextId..'|'..table.concat(C,';')end
function g.unpack(aI)g.firms,g.nextId,g.pendingEvent={},1,nil
if not aI or aI==''then return end
local d3,dF=aI:match('^(%d+)|(.*)$')g.nextId=tonumber(d3)or 1
for aK in(dF or''):gmatch('[^;]+')do
local a={}for v in(aK..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=20 then
g.firms[#g.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=aM(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=aM(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=g
s.reg('business',{hasFirmIn=g.hasFirmIn,stepFirmWeek=g.stepFirmWeek,upgradeFirm=g.upgradeFirm,
scanSupplyChain=g.scanSupplyChain,getOwnedOverride=g.getOwnedOverride,getNewFirmsCityDelta=g.getNewFirmsCityDelta,week_end=function(x,A)for x,c in ipairs(g.firms)do g.stepFirmWeek(c,nil,A)end
end,extra=function()local cs={}for x,c in ipairs(g.firms)do cs[c.id]={b=c.boost,i=c.idle,r=c.rest,w=c.wear,e=c.lastEvent}end
local n=g.pendingEvent
return{z=1,f=cs,ek=n and n.kind,ef=n and n.firmId,sel=g.selIdx}end,setExtra=function(v)g.selIdx=v.sel or 1
for x,c in ipairs(g.firms)do
if not v.z then g.grow(c)end
local w=v.f and v.f[c.id]if w then c.boost,c.idle,c.rest,c.wear,c.lastEvent=w.b,w.i,w.r,w.w,w.e or''end
if v.ek and c.id==v.ef then g.pendingEvent=bG(c,v.ek);g.pendingEvent.kind=v.ek end
end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(W)if#g.firms>0 then
local c=g.firms[1]W[#W+1]={c.name..': '..d(false,'cash ')..b.dollars(c.cash)..' ('..(c.lastProfit>=0 and'+'or'')..b.dollars(c.lastProfit)..d(false,' a week)'),
function()b.open('business',1)end}end
end,screens={business=ds,biz_mgr=dr,biz_cash=dp,biz_event=dq,},})
end
do
local b=s.V
local I,D,r,F,K=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local d,aE,aM,eh=b.L,b.esc,b.unesc,b.roll
local o,V,ak,M=b.World,b.Civic,b.Know,b.Hero
local c0={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local c_={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local f={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function f.rankTitle()return(b.ru and c0 or c_)[f.rank or 0]end
function f.placeBet(i,bu,d7,dS)local a=b.person
if not a or bu<=0 or a.cash<bu then return false,d(false,'Not enough cash')end
if(b.elapsed or 0)<(f.selfBanUntil or 0)then
return false,d(false,'Voluntary self-exclusion active')end
if f.bookie and f.bookie.cid==i then
return false,d(false,'Bookmaker cannot bet in own shop')
end
return s.tx(function()a.cash=a.cash-bu
for t=#f.bets,1,-1 do if f.bets[t].status~='open'then table.remove(f.bets,t)end end
f.betSeq=(f.betSeq or 0)+1
local J=f.betSeq
local p={id=J,cid=i,stake=bu,odds10=d7 or 24,matchDay=dS or((b.elapsed or 0)+(6-D(5,b.weekday()))),
status='open',}f.bets[#f.bets+1]=p
return true,p
end)end
function f.settleBet(p,dE)local a=b.person
if not p or p.status~='open'or not a then return false end
return s.tx(function()local aS=dE
if not aS then
local ag=b.rollHero(100)
aS=ag<=6 and'cancel'or ag<=42 and'win'or'loss'end
if aS=='cancel'then
a.cash=a.cash+p.stake
p.status='cancelled'f.lastBetMsg=d(false,'Match rained out — $'..p.stake..' stake refunded.')elseif aS=='win'then
local aH=F(p.stake*p.odds10/10.0)a.cash=a.cash+aH
f.betNet4w=(f.betNet4w or 0)+(aH-p.stake)p.status='won'f.lastBetMsg=d(false,'WIN 2:1! Payout +$'..aH..'!')
else
f.betNet4w=(f.betNet4w or 0)-p.stake
p.status='lost'f.lastBetMsg=d(false,'LOSS 0:2! Lost stake -$'..p.stake..'.')end
return true,p.status
end)end
function f.openBookie(i,a4,dc)
local a=b.person
local bd=dc or 60
if b.Biz and b.Biz.openNew then
local N,c=b.Biz.openNew(i,6,bd,a4 and d(false,'Licensed Bookie')or d(false,'Shadow Bookie'),a4)if not N then return false,c end
f.bookie={cid=i,licensed=a4 and true or false,cash=bd,reserved=0,firmId=c.id}
return true
end
local bR=(a4 and 60 or 15)+bd
if not a or a.cash<bR then return false,d(false,'Need ')..b.dollars(bR)end
return s.tx(function()a.cash=a.cash-bR
f.bookie={cid=i,licensed=a4 and true or false,cash=bd,reserved=0}return true
end)end
function f.createPrivateLoan(aT,d8,i,aR,eA,cJ)local a=b.person
if not a or aR<=0 then return false end
local aZ=0
for x,h in ipairs(f.contracts)do
if h.status=='active'then
aZ=aZ+1
if aT=='borrower'and h.role=='borrower'then return false,d(false,'Repay your current private debt first.')end
end
end
if aZ>=3 then return false,d(false,'No more than three contracts at once.')end
if aT=='lender'and a.cash<aR then return false,d(false,'Not enough cash to lend')end
return s.tx(function()
if aT=='lender'then a.cash=a.cash-aR else a.cash=a.cash+aR end
local J=f.nextCid;f.nextCid=f.nextCid+1
local h={id=J,role=aT,party=d8,cid=i,principal=aR,interestAcc=0,wkFee=eA,dueDay=(b.elapsed or 0)+7,
partyCash=cJ~=nil and cJ or aR,status='active',}f.contracts[#f.contracts+1]=h
return true,h
end)end
function f.accrueContractWeek(h)if not h or h.status~='active'or h.principal<=0 then return 0 end
h.interestAcc=(h.interestAcc or 0)+(h.wkFee or 0)
return h.principal+h.interestAcc
end
function f.applyContractPayment(h,al)local a=b.person
if not h or h.status~='active'or al<=0 then return false end
if h.role=='lender'then
al=D(al,h.partyCash or al)if al<=0 then return false,d(false,'Debtor has $0')end
elseif a.cash<al then
return false,d(false,'Not enough cash')end
return s.tx(function()h.late=0
if h.role=='lender'then
h.partyCash=r(0,(h.partyCash or 0)-al)a.cash=a.cash+al
else
a.cash=a.cash-al
end
local cx=D(h.interestAcc or 0,al)
h.interestAcc=(h.interestAcc or 0)-cx
local ee=al-cx
h.principal=r(0,h.principal-ee)if h.principal==0 and h.interestAcc==0 then h.status='closed'end
return true,h.principal
end)end
function f.resolveOverdue(h,bc)local a=b.person;if not h or h.status~='active'then return false end
return s.tx(function()if bc=='forgive'then
h.principal=0;h.interestAcc=0;h.status='closed'ak.addContact(h.party,d(false,'debtor'),h.cid,12)elseif bc=='negotiate'then
h.dueDay=(b.elapsed or 0)+7
local cI=D(h.partyCash or 0,I((h.principal+h.interestAcc)*0.35))
if cI>0 then f.applyContractPayment(h,cI)end
elseif bc=='court'then
if a.cash<10 then b.err=d(false,'The court fee is $10.')end
if a.cash>=10 then
a.cash=a.cash-10
local a1=D(h.partyCash or 0,h.principal+h.interestAcc)if a1>0 then f.applyContractPayment(h,a1)end
end
elseif bc=='intimidate'then
local a1=D(h.partyCash or 0,h.principal+h.interestAcc)if a1>0 then f.applyContractPayment(h,a1)end
ak.addContact(h.party,d(false,'debtor'),h.cid,-35)local l=o.Cities()[h.cid]local c2=(b.EduLaw and b.EduLaw.arrestChance(l,15))or 35
if b.rollHero(100)<=c2 and b.EduLaw then
b.EduLaw.openCase(h.cid,d(false,'Extortion'),45,14,3)end
end
return true
end)end
function f.orgCitiesInCountry(cr)local X={}for i,h in ipairs(o.Cities())do
if not h.ghost and h.country==cr and h.class>=2 then X[#X+1]=i end
end
if#X==0 then
for i,h in ipairs(o.Cities())do if not h.ghost and h.country==cr then X[#X+1]=i end end
end
return X
end
function f.joinOrganization(i)if f.rank>0 then return false end
return s.tx(function()f.rank=1;f.orgCid=i;f.endorsements=0
return true
end)end
f.NEED={2,5,9}function f.canPromote()local b0=f.NEED[f.rank]if not b0 then return false,d(false,'No higher rank.')end
if f.endorsements<b0 then return false,d(false,'Missions needed: ')..b0..d(false,', done ')..f.endorsements end
return true
end
function f.promoteRank(ca,es)local i=f.orgCid>0 and f.orgCid or o.S(b.hero)or 1
local l=o.Cities()[i]local bH=es or#f.orgCitiesInCountry(l and l.country or 1)return s.tx(function()
if f.rank==1 and f.endorsements>=2 then
f.rank=2;f.orgTreasury=120;return true
elseif f.rank==2 then
f.rank=3;f.orgTreasury=f.orgTreasury+250;return true
elseif f.rank==3 then
if bH<2 then return false,d(false,'Single-city org: max rank is City Boss')end
local ev=ca or bH
if ev*2>bH then
f.rank=4;f.orgTreasury=f.orgTreasury+600;f.lastVoteWeek=I((b.elapsed or 0)/7)return true
end
return false,d(false,'Need majority of active city organizations')
end
return false
end)end
function f.runUnionVote(ca,ew)if f.rank<4 then return false end
return s.tx(function()if ca>=ew then
return true,'kept'else
f.orgTreasury=0
f.rank=3
return true,'transferred'end
end)end
function f.removeDeadNpc(b2)
f.deadNpcs[b2]=true;if b.Owner then b.Owner.bury(b2)end
for z=#ak.contacts,1,-1 do
if ak.contacts[z].name==b2 then table.remove(ak.contacts,z)end
end
end
function f.startMission(i)if f.mission and f.mission.stage~='done'then return false end
f.lastMissionDay=b.elapsed or 0
local bp=V.mayor({originId=i*19+3})if f.deadNpcs[bp]then bp=bp..' II'end
return s.tx(function()f.mission={id=(b.txSeq or 0)+1,cid=i,targetNpc=bp,reward=55+f.rank*15,stage='conflict',outcome='',
}return true,f.mission
end)end
function f.resolveMission(an,bJ)local m=f.mission;local a=b.person
if not m or m.stage=='done'or not a then return false end
if an=='ask_kill'then
return s.tx(function()m.stage='confirm_kill';return true end)
elseif an=='cancel_kill'then
return s.tx(function()m.stage='conflict';return true end)end
return s.tx(function()local l=o.Cities()[m.cid]local ag=bJ or b.rollHero(100)local cb=bJ and 0 or M.craftLevel(a,24)if an=='abort'then
m.stage='done';m.outcome='aborted'if f.rank>0 then f.endorsements=r(0,f.endorsements-1)end
elseif an=='negotiate'then
if ag<=60 then
a.cash=a.cash+I(m.reward*0.5)m.stage='done';m.outcome='negotiated'else
m.outcome='talks_failed'return true,m.outcome
end
elseif an=='nonlethal'then
if ag<=15-I(cb/8)then
a.health=0;a.alive=false;a.deathCause='violence'm.stage='done';m.outcome='hero_died'if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,m.outcome
else
a.cash=a.cash+m.reward
a.health=r(5,a.health-12)
f.endorsements=(f.endorsements or 0)+1
m.stage='done';m.outcome='completed_nonlethal'end
elseif an=='confirm_kill'and m.stage=='confirm_kill'then
if ag<=18-I(cb/8)then
a.health=0;a.alive=false;a.deathCause='violence'm.stage='done';m.outcome='hero_died'
if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,m.outcome
else
f.removeDeadNpc(m.targetNpc)a.cash=a.cash+m.reward
a.stress=K((a.stress or 0)+25,0,100)f.endorsements=(f.endorsements or 0)+1
m.stage='done';m.outcome='target_killed'
end
else
return false
end
if m.stage=='done'and an~='abort'and a.alive then
local c3=(b.EduLaw and b.EduLaw.arrestChance(l,an=='confirm_kill'and 32 or 16))or 30
local c1=bJ or eh(m.id*37,(b.elapsed or 0)+707,100)if c1<=r(6,c3-I(cb/5))and b.EduLaw then
b.EduLaw.openCase(m.cid,an=='confirm_kill'and d(false,'Violent felony')or d(false,'Assault & raid'),120,an=='confirm_kill'and 60 or 21,3)m.outcome=m.outcome..'+arrested'end
end
return true,m.outcome
end)end
local function em(a,A)
for x,p in ipairs(f.bets)do
if p.status=='open'and(b.elapsed or 0)>=p.matchDay then f.settleBet(p)end
end
f.betNet4w=I((f.betNet4w or 0)*0.75)for x,h in ipairs(f.contracts)do
if h.status=='active'then
f.accrueContractWeek(h)if h.role=='lender'then
h.partyCash=(h.partyCash or 0)+6+b.rollHero(10)local T=D(h.partyCash,12,h.principal+h.interestAcc)if T>0 and b.rollHero(100)<=75 then
f.applyContractPayment(h,T)if A then A.earned=(A.earned or 0)+T end
end
elseif(b.elapsed or 0)>=h.dueDay then
local ay=D(h.principal+h.interestAcc,r(10,I((h.principal+h.interestAcc)*0.25)))h.dueDay=(b.elapsed or 0)+7
if a.cash>=ay then f.applyContractPayment(h,ay)else
h.late=(h.late or 0)+1
a.stress=K((a.stress or 0)+10,0,100)local ao
if h.late>=3 and b.rollHero(100)<=60 then
a.health=r(5,a.health-18);h.interestAcc=h.interestAcc+6
ao=d(false,'The lenders came in person: you were beaten and $6 was added.')else
ao=d(false,'Private debt is overdue: $')..ay..d(false,' due, no money.')
end
b.log(d(false,'Debt'),ao)if A then A.stopReason=ao end
end
end
end
end
for t=#f.contracts,1,-1 do if f.contracts[t].status~='active'then table.remove(f.contracts,t)end end
if f.rank>=2 and a.alive then
local bT=f.rank==2 and 12 or f.rank==3 and 30 or 70
a.cash=a.cash+bT;f.orgTreasury=f.orgTreasury+bT
if A then A.earned=(A.earned or 0)+bT end
local by=I((b.elapsed or 0)/7)if f.rank==4 and by-(f.lastVoteWeek or 0)>=(s.cfg.mafiaTermWeeks or 13)then
f.lastVoteWeek=by
local l=o.Cities()[f.orgCid]
local B=r(2,#f.orgCitiesInCountry(l and l.country or 1))local bt=0
for x=1,B do if b.rollHero(100)<=52+D(20,f.endorsements)then bt=bt+1 end end
local x,aS=f.runUnionVote(bt,B-bt)local ao=aS=='kept'and d(false,'The union confirmed you as country boss.')or d(false,'The union chose another boss. The treasury went to the successor.')
b.log(d(false,'Union'),ao)if A then A.stopReason=ao end
end
end
end
local function dx()local a=b.person;local i=o.S(b.hero);local l=o.city(b.hero)if i and l and l.ghost then i=nil end
b.header(d(false,'Club and underworld'))b.tabs({d(false,'Betting'),d(false,'Loans'),d(false,'Syndicate')})
if b.filter==1 then
local aN=b.EduLaw and b.EduLaw.countryLaw(o.C(b.hero))local bD=(b.elapsed or 0)<f.selfBanUntil
b.text(16,210,d(false,'Recent weeks: ')..b.dollars(f.betNet4w)..(bD and(d(false,' · ban ')..(f.selfBanUntil-b.elapsed)..d(false,' d'))or''),448,18)
local k=240
if f.lastBetMsg then k=b.wrap(f.lastBetMsg,k,444,24,2)+8 end
if i then
if not bD then
for x,L in ipairs({5,20})do
b.btn(L==5 and 8 or 244,k,228,60,d(false,'Bet $')..L,function()if not b.Week.spend(30)then return end
local N,p=f.placeBet(i,L,24)
if not N then b.err=p else f.settleBet(p)end
end)end
b.text(16,k+66,d(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)k=k+94
end
b.btn(8,k,464,58,d(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if f.lastEveningDay==b.elapsed then b.err=d(false,'You already worked there today.');return end
if a.energy<15 then b.err=d(false,'You need at least 15 energy.');return end
if b.Week.spend(180)then
f.lastEveningDay=b.elapsed
a.cash=a.cash+7;a.energy=a.energy-9
f.lastBetMsg=d(false,'Evening at the counter: +$7.')end
end)k=k+66
local c8=f.bookie
if not c8 then
b.btn(8,k,464,58,d(false,'Open your own office · $220'),function()
if not aN or aN.betRule~=0 then b.Ward.choose(6);return end
b.confirm(d(false,'Open a bookmaker office?'),aN and aN.betRule==0 and d(false,'Betting is legal in this country.')or d(false,'This is illegal here: a raid is possible every week.'),function()
local N,m=f.openBookie(i,aN and aN.betRule==0,60)if N then b.open('business',1)else b.err=m end
end,d(false,'Open'))end)else
b.btn(8,k,464,58,d(false,'Manage your office'),function()b.open('business',1)end)end
if not bD then
b.btn(8,k+66,464,54,d(false,'Ban myself from betting for 28 days'),function()s.tx(function()f.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local X={}for x,h in ipairs(f.contracts)do if h.status=='active'then X[#X+1]=h end end
local k=208
if#X==0 then k=b.wrap(d(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),k+4,444,24)+8 end
for x,h in ipairs(X)do
b.card(8,k,464,102)b.bold(16,k+6,h.party..' · '..(h.role=='lender'and d(false,'owes you $')or d(false,'you owe $'))..(h.principal+h.interestAcc),444,19)b.text(16,k+30,d(false,'per week +$')..h.wkFee..(h.role=='borrower'and(d(false,' · due in ')..r(0,h.dueDay-(b.elapsed or 0))..d(false,' d'))or''),444,16)
if h.role=='lender'then
b.btn(14,k+52,110,44,d(false,'Talk'),function()f.resolveOverdue(h,'negotiate')end)b.btn(128,k+52,110,44,d(false,'Court $10'),function()f.resolveOverdue(h,'court')end)b.btn(242,k+52,110,44,d(false,'Forgive'),function()f.resolveOverdue(h,'forgive')end)
b.btn(356,k+52,110,44,d(false,'Threaten'),function()f.resolveOverdue(h,'intimidate')end)else
local bj=h.principal+h.interestAcc
b.btn(14,k+52,224,44,d(false,'Pay $')..D(20,bj),function()local N,m=f.applyContractPayment(h,D(20,bj));b.err=not N and m or nil end)
b.btn(242,k+52,224,44,d(false,'Pay off: $')..bj,function()local N,m=f.applyContractPayment(h,bj);b.err=not N and m or nil end)end
k=k+110
end
if i and#X<3 then
b.btn(8,k,464,58,d(false,'Lend the baker $60 for $3 a week'),function()
local N,m=f.createPrivateLoan('lender',d(false,'Baker'),i,60,3,23);b.err=not N and m or nil
end)b.btn(8,k+66,464,58,d(false,'Borrow $50 for $4 a week'),function()b.confirm(d(false,'Take a private loan?'),d(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local N,m=f.createPrivateLoan('borrower',d(false,'Private lender'),i,50,4,200);b.err=not N and m or nil
end,d(false,'Take it'))end)end
else
b.bold(16,210,f.rankTitle(),448,21)if f.rank>0 then b.text(16,238,d(false,'Missions done: ')..f.endorsements..d(false,' · treasury ')..b.dollars(f.orgTreasury),448,17)end
local m=f.mission
if m and m.stage~='done'then
local k=b.wrap(d(false,'Mission: ')..m.targetNpc..d(false,'. Pay $')..m.reward..d(false,'. You may die here yourself or end up in court.'),270,444,24)
if m.stage=='confirm_kill'then
k=b.wrap(d(false,'This cannot be undone: the person is gone for good.'),k+8,444,24)b.btn(8,k+16,464,64,d(false,'Step back'),function()f.resolveMission('cancel_kill')end)
b.btn(8,k+90,464,64,d(false,'Confirm the killing'),function()f.resolveMission('confirm_kill')end)else
local E={{d(false,'Refuse'),'abort'},{d(false,'Negotiate'),'negotiate'},{d(false,'Do it without blood'),'nonlethal'},{d(false,'Kill...'),'ask_kill'}}
for z,ah in ipairs(E)do
b.btn(8,k+16+(z-1)*68,464,60,ah[1],function()f.resolveMission(ah[2])local bY=f.mission
if bY and ah[2]~='ask_kill'and a.alive then
b.err=({aborted=d(false,'You refused.'),negotiated=d(false,'Settled: half the pay is yours.'),talks_failed=d(false,'Talks failed. Decide again.'),completed_nonlethal=d(false,'Done. You were paid.')})[(bY.outcome or''):gsub('%+arrested','')]or b.err
if(bY.outcome or''):find('arrested',1,true)then b.err=d(false,'You were detained: a trial is set.')end
end
end)end
end
elseif i then
local bW=7-((b.elapsed or 0)-f.lastMissionDay)b.btn(8,276,464,62,bW>0 and(d(false,'No missions, come back in ')..bW..d(false,' d'))or d(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if bW>0 then return end
if a.energy<25 then b.err=d(false,'You need at least 25 energy.');return end
if b.Week.spend(240)then a.energy=a.energy-20;f.startMission(i)end
end)if f.rank==0 then
b.btn(8,346,464,62,d(false,'Join the city group'),function()
b.confirm(d(false,'Join the group?'),d(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
f.joinOrganization(i)for x,h in ipairs(ak.contacts)do if h.cid==i then h.trust=r(0,(h.trust or 0)-8)end end
end,d(false,'Join'))end)else
local N,a8=f.canPromote()b.btn(8,346,464,62,d(false,'Ask for the next rank'),function()
if not N then b.err=a8;return end
local bM,dB=f.promoteRank();b.err=not bM and dB or nil
end)if not N then b.text(16,416,a8,448,17)end
end
end
end
b.bottom(b.go(i and'place'or'deals'))end
function f.pack()local aC,bI,bL={},{},{}for x,p in ipairs(f.bets)do
aC[#aC+1]=table.concat({p.id,p.cid,p.stake,p.odds10,p.matchDay,p.status},':')end
for x,h in ipairs(f.contracts)do
bI[#bI+1]=table.concat({h.id,h.role,aE(h.party),h.cid,h.principal,h.interestAcc,h.wkFee,h.dueDay,h.partyCash,h.status},':')end
for t in pairs(f.deadNpcs)do bL[#bL+1]=aE(t)end
local m=f.mission
local d_=m and table.concat({m.id,m.cid,aE(m.targetNpc),m.reward,m.stage,aE(m.outcome or'')},':')or''return table.concat({f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil
},':')..'|'..table.concat(aC,',')..'|'..table.concat(bI,',')..'|'..table.concat(bL,',')..'|'..d_
end
function f.unpack(aI)f.bets,f.contracts,f.deadNpcs,f.mission={},{},{},nil
f.bookie,f.lastVoteWeek,f.lastMissionDay,f.lastEveningDay,f.lastBetMsg,f.betSeq=nil,0,-99,-1,nil,0
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=1,0,0,0,0,0,0
if not aI or aI==''then return end
local cv,c9,di,dn,bZ=aI:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cv then
local w={}for v in(cv..':'):gmatch('([^:]*):')do w[#w+1]=tonumber(v)or 0 end
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=w[1],w[2],w[3],w[4],w[5],w[6],w[7]end
for aK in(c9 or''):gmatch('[^,]+')do
local J,i,L,d6,dV,eo=aK:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if J then f.bets[#f.bets+1]={id=tonumber(J),cid=tonumber(i),stake=tonumber(L),odds10=tonumber(d6),matchDay=tonumber(dV),status=eo}end
end
for aK in(di or''):gmatch('[^,]+')do
local a={};for v in(aK..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=10 then
f.contracts[#f.contracts+1]={id=tonumber(a[1]),role=a[2],party=aM(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aK in(dn or''):gmatch('[^,]+')do f.deadNpcs[aM(aK)]=true end
if bZ and bZ~=''then
local a={};for v in(bZ..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=6 then
f.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=aM(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=aM(a[6])}
end
end
end
b.Under=f
s.reg('underworld',{placeBet=f.placeBet,settleBet=f.settleBet,createPrivateLoan=f.createPrivateLoan,accrueContractWeek=f.accrueContractWeek,applyContractPayment=f.applyContractPayment,promoteRank=f.promoteRank,
runUnionVote=f.runUnionVote,startMission=f.startMission,resolveMission=f.resolveMission,morning=function(a,A)if f.mission and f.mission.stage~='done'and A then
A.stopReason=d(false,'Dangerous mission requires your decision!')
end
end,week_end=em,extra=function()local cA={}for x,h in ipairs(f.contracts)do cA[h.id]=h.late end
return{b=f.bookie,v=f.lastVoteWeek,m=f.lastMissionDay,e=f.lastEveningDay,s=f.betSeq,late=cA}end,setExtra=function(v)
f.bookie,f.lastVoteWeek,f.lastMissionDay=v.b,v.v or 0,v.m or-99
f.lastEveningDay,f.betSeq=v.e or-1,v.s or 0
for x,h in ipairs(f.contracts)do h.late=v.late and v.late[h.id]or 0 end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(W)
for x,h in ipairs(f.contracts)do
if h.status=='active'then
W[#W+1]={d(false,'Contract #')..h.id..': $'..(h.principal+h.interestAcc),function()b.open('underworld',2)end}break
end
end
if f.mission and f.mission.stage~='done'then
W[#W+1]={d(false,'URGENT: Dangerous mission'),function()b.open('underworld',3)end}
end
end,screens={underworld=dx},})
end
do
local b=s.V
local I,ci,D,r,F,K=s.math.fl,s.math.abs,s.math.min,s.math.max,s.math.round,s.math.clamp
local d=b.L
local o,V,ak,M,Y=b.World,b.Civic,b.Know,b.Hero,b.Items
local j={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local u={list={},pending=nil,next=25,news=nil}b.Story,b.Events=j,u
local S
local function G(ap)return ap and d(ap[1],ap[2])or''end
local function cc(l)return(l.d and(l.d.care+l.d.clean+l.d.safe)or 10)+(l.class or 1)*6+(l.now or 0)*2 end
local function br(ad,ej)local ck,aC
for x,J in ipairs(ad)do
local e=ej(o.Cities()[J],J)if e and(not aC or e>aC)then ck,aC=J,e end
end
return ck
end
local function cU(ad)return br(ad,function(l)return l.class==1 and 100-cc(l)-(l.now or 0)*10 or nil end)end
local function b5(ad)return br(ad,function(l)return cc(l)end)end
local function ed(ad)return br(ad,function(l)return l.class>=2 and 100-cc(l)or nil end)end
local function dY(ad)return br(ad,function(l)return(l.now or 0)*10-(l.d and l.d.clean or 5)end)end
local function at(i,d4,cL)local h=o.Cities()[i]local cd,cf=o.xy(h.cells[1])local C={}for J,l in ipairs(o.Cities())do
if J~=i and not l.ghost and(not l.roadNet or l.roadNet==h.roadNet)and(not cL or cL(l))then
local ce,cg=o.xy(l.cells[1])C[#C+1]={J,ci(cd-ce)+ci(cf-cg)}
end
end
table.sort(C,function(w,p)if w[2]==p[2]then return w[1]<p[1]end;return w[2]<p[2]end)local bg=C[D(d4 or 1,#C)]return bg and bg[1]or i
end
local function az(i,m)m.cid=i;j.mods[#j.mods+1]=m;return m end
local function O(b6,bO,aT,i,et)local h=ak.addContact(d(b6,bO),aT,i,0);h.trust=et;return h end
local function cN(ep,b6,bO)b.log(ep,d(b6,bO))end
local av={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=cU,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
M.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=ed,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,i)a.cash,a.rations,a.noKin=16,3,true
az(i,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(i);V.economy()end
Y.ownedHome[i]={cond=2,upkeep=4,tenant=false,rentRate=20}M.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=b5,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;Y.bag[15]=1;a.stats[6]=D(10,a.stats[6]+1)end},{id='face',story='own_way',pick=b5,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=D(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=dY,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,i)a.cash=40;a.traits.deaf=true;M.gainCraft(a,7,26)
O('Мастер Аким','Master Akim',d(false,'watchmaker, knows signs'),i,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,i)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=o.Cities()[i].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,i)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=D(10,a.stats[1]+1);a.tent=true;a.rations=3
O('Гриша Сиплый','Hoarse Gregory',d(false,'former cellmate'),i,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,i)a.cash,a.noKin=20,true
Y.ownedHome[i]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=D(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,i)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=D(10,a.stats[1]+1),D(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,i)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
M.gainCraft(a,6,16);M.gainCraft(a,4,8)O('Боцман Рябой','Pockmarked Boatswain',d(false,'from your ship'),i,42)end},{id='outcast',story='will',native=true,pick=b5,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,r(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=D(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=D(10,a.stats[6]+2);a.mood=60;M.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=r(3,a.edu or 1);M.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cU,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,i)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
M.gainCraft(a,8,24)Y.ownedHome[i]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=o.Cities()[i].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}j.ORIGINS=av
function j.originTitle(z)return G(av[z or j.origin].t)end
local bb={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}j.TRAITS=bb
function j.traitLines(a)local C={}for x,t in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[t]and bb[t]then C[#C+1]={G(bb[t][1]),G(bb[t][2])}end
end
return C
end
function j.trustGain(a,B)if a.traits and((a.traits.deaf and not Y.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return r(1,I(B*0.6))end
return B
end
local function am(i)return o.S(b.hero)==i end
local function T(a,B)
if a.cash<B then b.err=d(false,'Not enough money: ')..b.dollars(B);return false end
a.cash=a.cash-B;return true
end
local function b3(i)return Y.ownedHome[i]end
local function au(a,e,ez)return(a.weeksExp or 0)-(e.wk or 0)>=ez end
local function y(a,B)a.stress=K((a.stress or 0)-B,0,100);a.mood=K((a.mood or 60)+B,0,100)end
local function Q(i,B)if b.Politics then b.Politics.addFame(i,B)end end
local function bi()local b7=0
for x,aF in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aF.kind=='family'then b7=b7+aF.principal+aF.accruedInt end end
return b7
end
local ar={{{false,'Go on'}}}local aY={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(e,i)e.cid=at(i,2)end,done=function(a,e)return am(e.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,e)O('Савва','Savva',d(false,'baker'),e.cid,62);a.hasRec=true;y(a,10);e.n=1 end},{{false,'Ask to be taught a trade'},function(a,e)O('Савва','Savva',d(false,'baker'),e.cid,45);M.gainCraft(a,9,10);M.gainCraft(a,8,6);e.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,e)return b.elapsed-e.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,e)a.cash=a.cash+(e.n==1 and 70 or e.n==2 and 45 or 12);y(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=ar,aim={false,'Save $25: farm work or odd jobs'},start=function(e,i)e.home=i;e.cid=at(i,1,function(l)return l.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,e)if not T(a,20)then return false end
az(e.home,{clean=3,care=1,left=1,total=0});V.refresh();Q(e.home,20);a.energy=r(5,a.energy-20);e.n=1;y(a,10)cN(d(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,e)return am(e.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=ar,aim={false,'Rent a place and work four weeks'},done=function(a,e)return Y.lease~=nil and au(a,e,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,e)O('Земляк Тихон','Tikhon from home',d(false,'followed you'),e.cid,58);y(a,12)end},{{false,'Send $15 home'},function(a,e)if not T(a,15)then return false end;Q(e.home,15);y(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,e)a.energy=r(5,a.energy-25);Q(e.home,8)end}},start=function(e,i)e.home=i;e.cid=i end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,e)local aa=b3(e.home);return au(a,e,3)or(aa and aa.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,e)if not T(a,15)then return false end;az(e.home,{clean=4,econ=6,left=1,total=0});V.refresh();Q(e.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,e)if not T(a,15)then return false end;az(e.home,{care=4,econ=6,left=1,total=0});V.refresh();Q(e.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,e)if not T(a,5)then return false end;az(e.home,{safe=4,econ=6,left=1,total=0});V.refresh();Q(e.home,12);a.stress=K(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,e)return b.elapsed-e.day>=150 and am(e.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,e)Q(e.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)y(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(e,i)e.cid=at(i,1,function(l)return l.class>=2 or(l.now or 0)>0 end)end,done=function(a,e)return am(e.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)M.gainCraft(a,7,14);M.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not T(a,10)then return false end
local J=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
Y.bag[J]=1
cN(d(false,'Workshop'),'Вам сделали: '..Y.def(J)[2]..'.','They made you: '..Y.def(J)[3]..'.')
end},{{false,'People'},function(a,e)O('Вера из артели','Vera of the workshop',d(false,'elder'),e.cid,64);a.hasRec=true;y(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,e)return au(a,e,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local h=o.S(b.hero)or a.startCid;O('Ученик Мишка','Misha the pupil',d(false,'your pupil'),h,60);Q(h,12);y(a,20)end},{{false,'Give him the address'},function(a)y(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=ar,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(e,i)e.cid=i end,done=function()return bi()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,e)for x,aF in ipairs(b.EduLaw.loans)do if aF.kind=='family'then aF.principal,aF.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d(false,'Carrying stolen goods'),70,14,3);b.err=d(false,'A patrol stopped you at the station. A trial is set.')else b.err=d(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)y(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return bi()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,e)y(a,30);O('Лазарь','Lazar',d(false,'former creditor'),e.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,e)e.n=1;a.stress=K(a.stress+8,0,100)end}},start=function(e,i)e.cid=at(i,2)end,aim={false,'Travel to {c}'},done=function(a,e)return am(e.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,e)O('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,58);y(a,12);e.n=2 end},{{false,'Say he died a hero'},function(a,e)O('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,48);a.stress=K(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,e)if not T(a,15)then return false end;O('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,52);y(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,e)return au(a,e,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;y(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not T(a,8)then return false end;a.traits.shell=nil;y(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=ar,start=function(e,i)e.cid=at(i,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,e)return Y.lease~=nil and au(a,e,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=K(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,e)return am(e.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;y(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,e)O('Боцман Рябой','Pockmarked Boatswain',d(false,'cook at the Seagull'),e.cid,72);Q(e.cid,25);a.cash=a.cash+20;y(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=ar,start=function(e,i)e.cid=i end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,e)return au(a,e,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,e)e.n=1;y(a,6)end},{{false,'Write a letter'},function(a,e)e.n=2 end},{{false,'Stay away'},function(a,e)e.n=3;a.stress=K(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,e)return b.elapsed-e.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;y(a,10)end},{{false,'Give the money to the hospital'},function(a,e)az(e.cid,{care=3,left=1,total=0});V.refresh();Q(e.cid,35);a.hasRec=true;y(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(e,i)e.cid=at(i,2,function(l)return l.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,e)return am(e.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,e)a.cash=a.cash+28;a.energy=r(5,a.energy-20);Q(e.cid,8);e.n=1 end},
{{false,'Teach children to draw'},function(a,e)M.gainCraft(a,13,15);a.hasRec=true;e.n=2;y(a,8)end},{{false,'Buy the picture back · $30'},function(a,e)if not T(a,30)then return false end;e.n=3;y(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,e)return b.elapsed-e.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;Q(o.S(b.hero)or a.startCid,20);y(a,10)end},
{{false,'Hang it in the local hospital'},function(a)Q(o.S(b.hero)or a.startCid,35);y(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)y(a,6)end}},start=function(e,i)e.cid=i end,
aim={false,'Work 12 weeks'},done=function(a,e)return au(a,e,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,e)e.n=1;Q(e.cid,25);a.traits.record=nil;M.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,e)e.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=r(0,a.mood-25)end},{{false,'Keep silent'},function(a,e)e.n=3;a.stress=K(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,e)a.traits.foreign,a.traits.record=nil,nil;a.home=e.cid;O('Пристав Ганс','Officer Hans',d(false,'plays chess'),e.cid,60);y(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;y(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=ar,start=function(e,i)e.home=i;e.cid=at(i,1,function(l)return l.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return bi()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,e)a.cash=a.cash+60;e.n=1;Q(e.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,e)e.n=2;a.energy=r(5,a.energy-15);Q(e.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,e)e.n=3;y(a,6)end}},aim={false,'Pay the debt off'},done=function()return bi()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,e)O('Сашка с межи','Sasha from next door',d(false,'your pupil'),e.home,60);M.gainCraft(a,8,10);y(a,22)end},{{false,'Start a cooperative'},function(a,e)az(e.home,{econ=8,care=1,left=1,total=0});V.refresh();Q(e.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)y(a,8)end},{{false,'Put the notebook back'},function(a,e)e.n=1 end}},start=function(e,i)e.cid=i end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,e)return au(a,e,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)y(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,e)Q(e.cid,12);y(a,25)end},{{false,'Only mine'},function(a)y(a,14);M.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)y(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(e,i)e.cid=i end,aim={false,'Work 4 weeks'},done=function(a,e)return au(a,e,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,e)a.cash=a.cash+30;e.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d(false,'Keeping stolen goods'),60,21,3);b.err=d(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=K(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,e)local h=O('Гриша Сиплый','Hoarse Gregory',d(false,'works honestly'),e.cid,70);h.role=d(false,'works honestly');a.energy=r(5,a.energy-15);e.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,e)a.traits.record=nil;y(a,e.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=ar,start=function(e,i)e.home=i;e.cid=i end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,e)local aa=b3(e.home);return not aa or aa.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,e)e.n=1;y(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,e)local aa=b3(e.home);return not aa or aa.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,e)y(a,25);if e.n==1 then O('Господин Н.','Mr N.',d(false,"your aunt's friend"),e.home,75);a.cash=a.cash+60 else O('Господин Н.','Mr N.',d(false,"your aunt's friend"),e.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=ar,start=function(e,i)e.cid=i end,aim={false,'Rent a place and find a job'},done=function(a)return Y.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,e)if not T(a,10)then return false end;O('Мария с рынка','Maria from the market',d(false,'from home'),e.cid,66);y(a,12)end},
{{false,'Show her the way'},function(a,e)O('Мария с рынка','Maria from the market',d(false,'from home'),e.cid,35)end},{{false,'Walk past'},function(a)a.mood=r(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;y(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=ar,start=function(e,i)e.cid=at(i,2);e.cid2=at(e.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,e)return am(e.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,e)if not T(a,10)then return false end;e.cid=e.cid2 end},
{{false,'Sort his files for a day'},function(a,e)a.energy=r(5,a.energy-35);M.gainCraft(a,11,4);e.cid=e.cid2 end},{{false,'Tell him about the postcard'},function(a,e)e.cid=e.cid2
if(a.stats[5]or 5)<6 then a.stress=K(a.stress+12,0,100);b.err=d(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,e)return am(e.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,e)O('Сестра Нина','Sister Nina',d(false,'your sister'),e.cid,90);y(a,35)
a.noKin=nil;a.home=e.cid;Y.syncHousing()b.err=d(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,e)O('Сестра Нина','Sister Nina',d(false,'your sister'),e.cid,85);y(a,25);a.cash=a.cash+25 end}}}},
}local function bS(ap)local e=j.s or{}local l=o.Cities()[e.cid or 0]return(G(ap):gsub('{c}',l and o.title(l)or'?'):gsub('{n}',tostring(e.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function j.def()return j.s and aY[j.s.id]end
function j.chapter()local q=j.def();return q and q[j.s.ch]end
function j.whyTown(i,aQ)local C=''for x,m in ipairs(j.mods)do
if m.cid==i and(m[aQ]or 0)~=0 then
C=C..(m[aQ]<0 and d(false,' The town has not recovered from the disaster yet.')or d(false,' What you did helped too.'))
end
end
for x,n in ipairs(u.here(i))do
if(S[n.k][aQ]or 0)~=0 then C=C..' '..G(S[n.k].t)..'.'end
end
return C
end
function j.start(J,i)if not aY[J]then j.s=nil;return end
j.s={id=J,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if aY[J][1].start then aY[J][1].start(j.s,i)end
j.pending=true
end
function j.check()local e,a=j.s,b.person
if b.jailed and b.jailed()then return false end
if not e or e.ended or e.off or e.pend or not a or not a.alive then return false end
local h=j.chapter()
if not h or not h.done or not h.done(a,e)then return false end
e.ch=e.ch+1;e.pend=true;j.pending=true
b.dirty=true
return true
end
function j.choose(t)local e,a,h=j.s,b.person,j.chapter()if not e or not e.pend or not h then j.pending=false;return end
local E=h.o[t]
return s.tx(function()if E[2]and E[2](a,e)==false then return false end
e.pend=false;j.pending=false
e.day,e.wk=b.elapsed or 0,a.weeksExp or 0
b.log(G(j.def().t),G(E[1])..'.')if not h.done then
e.ended=true
b.log(G(j.def().t),d(false,'The story is over.'))
end
return true
end)end
function j.aimText()local e,h=j.s,j.chapter()if not e or not h then return nil end
if e.ended then return d(false,'The story is over.')end
if e.pend then return d(false,'Waits for your decision')end
return bS(h.aim)
end
local function dG()local B=0;for x,h in ipairs(ak.contacts)do if(h.trust or 0)>=55 then B=B+1 end end;return B end
local a9={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local p=0;for x,bg in ipairs(Y.allProps())do p=r(p,bg[2].cond)end;return p,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return r(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local p=0;for x,ap in pairs(a.crafts or{})do p=r(p,ap)end;return p,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return dG(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#ak.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local p=0;for x,c in ipairs(b.Biz and b.Biz.firms or{})do if not c.illegal then p=r(p,c.level or 1)end end;return p,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}j.GOALS=a9
function j.goalTitle()local ae=a9[j.goal];return ae and G(ae[1])or nil end
function j.goalProgress(z)local ae=a9[z or j.goal];if not ae then return 0,1 end;return ae[3](b.person)end
local function de(a,A)if j.goal==0 or j.goalDone then return end
local w,p=j.goalProgress()if w>=p then
j.goalDone=true
y(a,25)local ao=d(false,'Life goal reached: ')..j.goalTitle()..'!'b.log(d(false,'Goal'),ao)if A then A.stopReason=ao end
end
end
function j.epitaphLine()
local C={}if j.goal>0 then C[#C+1]=d(false,'Goal "')..j.goalTitle()..(j.goalDone and d(false,'" reached')or d(false,'" remained a dream'))end
if j.s and j.s.ended then C[#C+1]=d(false,'story "')..G(j.def().t)..d(false,'" lived to the end')end
return#C>0 and(table.concat(C,', ')..'.')or nil
end
local function cy(i)local ab=b.Jobs and b.Jobs.current;return ab and ab.cid==i and ab or nil end
local function aV(i,B)for x,h in ipairs(ak.contacts)do if h.cid==i then h.trust=K((h.trust or 20)+B,0,100)end end end
local ch={{false,'I see'}}S={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not T(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,n)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;M.gainCraft(a,12,6);aV(n.cid,8);Q(n.cid,10);if b.rollHero(100)<=30 then a.illness=r(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not T(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,n)local ab=cy(n.cid);aV(n.cid,10)if ab then ab.shiftsDone=0;if b.rollHero(100)<=60 and(ab.raises or 0)<3 then ab.basePay=(ab.basePay or ab.weeklyPay)+3;ab.raises=(ab.raises or 0)+1;ab.weeklyPay=b.Jobs.effectivePay(a,ab.basePay,ab.craftId);b.err=d(false,'The boss gave in: +$3 a week.')else b.err=d(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,n)a.cash=a.cash+8;a.energy=r(0,a.energy-15);aV(n.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=K((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;M.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,n)if not T(a,4)then return false end;y(a,18);aV(n.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;M.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,n)if a.energy<26 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-22;aV(n.cid,8);Q(n.cid,12);n.left=r(1,n.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={ch}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={ch}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if M.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if M.age(a)>50 then b.err=d(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,n)if not T(a,5)then return false end;aV(n.cid,6);Q(n.cid,6)end}}},
}u.KINDS=S
local function aA(n,i)if n.cid==i then return true end
local l=o.Cities()[i or 0]return n.co~=nil and l~=nil and l.country==n.co
end
local function cQ(i,aQ,c5)local v=c5 or 0
for x,n in ipairs(u.list)do
local t=S[n.k]
if t and t[aQ]and aA(n,i)then v=v+t[aQ]end
end
return v
end
function u.illnessRisk(i)return i and cQ(i,'ill')or 0 end
function u.foodExtra()local i=o.S(b.hero);return i and D(2,cQ(i,'food'))or 0 end
function u.priceMult(l,dN)
local m=1
for x,n in ipairs(u.list)do
if aA(n,l.id or 0)then
local t=S[n.k]if t.price then m=m*t.price end
if t.food and dN==1 then m=m*1.5 end
end
end
return m
end
function u.bizMult(c)local m=1
for x,n in ipairs(u.list)do if S[n.k].biz and aA(n,c.cid)then m=m*S[n.k].biz end end
return m
end
function u.here(i)local C={}for x,n in ipairs(u.list)do if aA(n,i)then C[#C+1]=n end end
return C
end
function u.title(n)return G(S[n.k].t)end
function u.effect(n)return G(S[n.k].e)end
local function df(l,q)
local i,aO=l.id or 0,0
local w={care=0,clean=0,safe=0}for x,m in ipairs(j.mods)do
if m.cid==i then
local t=(m.total or 0)==0 and 1 or r(0,m.left)/m.total
for v in pairs(w)do w[v]=w[v]+(m[v]or 0)*t end
aO=aO+(m.econ or 0)*t
end
end
for x,n in ipairs(u.list)do
if aA(n,i)then
local t=S[n.k]for v in pairs(w)do w[v]=w[v]+(t[v]or 0)end
aO=aO+(t.econ or 0)end
end
for v,ap in pairs(w)do if ap~=0 then q[v]=K(F((q[v]or 5)+ap),1,10)end end
l.econMod=aO~=0 and F(aO)or nil
end
function u.spawn(ac,i)
local t=S[ac]local l=o.Cities()[i]local n={k=ac,cid=not t.land and i or nil,co=t.land and l.country or nil,left=t.weeks}u.list[#u.list+1]=n
if ac=='war'and b.Past then b.Past.warStart(n)end
local d1=not(b.jailed and b.jailed())and(o.S(b.hero)==i or(t.land and o.C(b.hero)==l.country))
local cW=t.land and o.title(o.Countries()[l.country])or o.title(l)b.log(d(false,'Event'),G(t.t)..' · '..cW..'.')u.news=G(t.t)..': '..cW
if d1 then u.pending=n;n.seen=i end
V.refresh()return n
end
local function ei()
local i=o.S(b.hero)local bf=o.Cities()if not i or bf[i].ghost or b.rollHero(100)<=30 then
for x=1,12 do local v=b.rollHero(#bf);if not bf[v].ghost then i=v;break end end
end
if not i then return end
local l=bf[i]local af={'epidemic','building','fair','fair','harvest'}
if cy(i)and l.class>=2 then af[#af+1]='strike';af[#af+1]='strike'end
local cV=false
for q=1,6 do local cF=o.near(l.cells[1],q);if cF and o.W(cF)~=nil then cV=true end end
if cV then af[#af+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(l.country,12)then af={'war'}end
if#af>1 and b.rollHero(4)==1 then af[#af+1]='crisis';af[#af+1]='boom'end
for x=1,4 do
local ac=af[b.rollHero(#af)]local cn=ac==u.last
for x,n in ipairs(u.list)do if aA(n,i)and(n.k==ac or(S[ac].land and S[n.k].land))then cn=true end end
if not cn then u.last=ac;u.spawn(ac,i);return end
end
end
local function ey(a,A)local be=false
for z=#u.list,1,-1 do
local n=u.list[z]n.left=n.left-1
if n.left<=0 then
table.remove(u.list,z);be=true
if n.k=='war'and b.Past then b.Past.warEnd(n)end
if aA(n,o.S(b.hero))then b.log(d(false,'Event'),G(S[n.k].t)..d(false,': it is over.'))end
end
end
for z=#j.mods,1,-1 do
local m=j.mods[z]if(m.total or 0)>0 then
m.left=m.left-1
if m.left%8==0 then be=true end
if m.left<=0 then table.remove(j.mods,z);be=true end
end
end
if be then V.refresh()end
if a.alive and(b.elapsed or 0)>=u.next and not u.pending and not b.noEvents then
u.next=(b.elapsed or 0)+18+b.rollHero(24)ei()if u.pending and A then A.stopReason=G(S[u.pending.k].t)..'.'end
end
de(a,A)end
function j.pickTown(ad)local E=av[b.originPick or 1]if not E then return nil end
if E.native and not E.pick then return ad[b.rollHero(#ad)],true end
if E.foreign then
local cu=b.person and b.person.home
for x=1,20 do
local h=ad[b.rollHero(#ad)]
if not cu or o.Cities()[h].country~=(o.Cities()[cu]or{}).country then return h,false end
end
end
return E.pick and E.pick(ad)or nil,E.native
end
function j.begin(a,i)local E=av[b.originPick or 1]or av[1]j.origin=b.originPick or 1
if E.foreign and a.home==i then
for J,l in ipairs(o.Cities())do if not l.ghost and l.country~=o.Cities()[i].country then a.home=J;break end end
end
if b.Past then b.Past.compose(a,i,E.id)end
if E.go then E.go(a,i)end
if b.Past and b.Past.noDad(E.id)then a.noDad=true end
Y.syncHousing()if#j.mods>0 then V.refresh()end
local bA=M.age(a)local el=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[E.id]and a.startCid==a.home
if el then b.Jobs.begin(a,i,(bA<20 and 45 or bA<25 and 70 or bA<62 and 90 or 45)-(E.id~='plain'and 25 or 0))end
if not b.noStory then j.start(E.story,i)end
end
local function dv()b.header(d(false,'Fate'))b.text(16,66,d(false,'How does this life begin? Tap a line.'),448,18)local w,p=b.pager(662,#av,7)for t=w,p do
local E=av[t]local k=96+(t-w)*80
local bq=(b.originPick or 1)==t
b.card(8,k,464,74,function()b.originPick=t end)if bq then b.box(11,k+3,458,68);b.box(12,k+4,456,66)end
b.bold(20,k+10,(bq and'● 'or'')..G(E.t),440,21)b.text(20,k+42,G(E.d),440,17)end
b.btn(8,722,148,66,d(false,'Back'),b.back)
b.btn(164,722,308,66,d(false,'Start this life'),function()s.mods.ui_shell.startLife()end)end
local function dw()local e,h=j.s,j.chapter()if not e or not e.pend or not h then j.pending=false;b.screen=o.S(b.hero)and'place'or'map';return end
b.header(G(j.def().t),d(false,'chapter ')..e.ch..d(false,' of ')..#j.def())local k=92
if e.ch==1 and b.Past then
local x,a8=b.Past.ruinText(e.home or e.cid)if a8 then k=b.wrap(a8,k,444,28)+14 end
end
k=b.wrap(bS(h.x),k,444,30)+24
for t,E in ipairs(h.o)do
b.btn(8,k,464,68,G(E[1]),function()if j.choose(t)then b.screen=o.S(b.hero)and'place'or'map'end
end)k=k+78
end
if not(e.ch==1 and#h.o==1)and h.done then
b.btn(8,k+10,464,54,d(false,'Put the story aside'),function()e.off=true;j.pending=false;b.screen=o.S(b.hero)and'place'or'map'end)
elseif e.ch==1 then
b.btn(8,k+10,464,54,d(false,'Live without a story'),function()e.off=true;j.pending=false;e.pend=false;b.screen=o.S(b.hero)and'place'or'map'end)end
end
local function dt()local a=b.person
local e,h=j.s,j.chapter()
b.header(d(false,'Story and goal'),j.originTitle())local k=76
if e and h then
b.bold(16,k,G(j.def().t),448,22)k=b.wrap(bS(h.x),k+32,444,23,7)+6
if not e.pend then
b.line(14,k,466,k)k=b.wrap(d(false,'Now: ')..j.aimText(),k+8,444,26)+8
end
if e.off then
b.btn(8,k,464,56,d(false,'Return to the story'),function()e.off=false;if e.pend then j.pending=true;b.screen='story'end end)k=k+64
elseif not e.ended then
local bC=e.cid and not am(e.cid)and h.aim and G(h.aim):find('{c}',1,true)
if bC then
b.btn(8,k,228,56,d(false,'Show on the map'),function()b.sel=o.cityHex(e.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bC and 244 or 8,k,bC and 228 or 464,56,d(false,'Put it aside'),function()e.off=true end)
k=k+64
end
end
for x,cR in ipairs(j.traitLines(a))do
if k<520 then
b.bold(16,k+4,cR[1],448,19)k=b.wrap(cR[2],k+30,444,22)+6
end
end
if j.goal>0 then
local w,p=j.goalProgress()b.bold(16,k+8,d(false,'Life goal: ')..j.goalTitle()..(j.goalDone and d(false,' · reached')or''),448,20)
b.box(16,k+40,330,18)b.ink(18,k+42,I(326*K(w/p,0,1)),14)b.text(354,k+38,b.num(I(w))..' / '..b.num(p),110,18)k=k+68
end
b.btn(8,D(620,k+6),464,56,j.goal>0 and d(false,'Change the goal')or d(false,'Choose a life goal'),b.go('goals'))
b.bottom(b.go('deals'))end
local function du()b.header(d(false,'Life goal'),d(false,'It is remembered at the end'))for z,ae in ipairs(a9)do
local k=70+(z-1)*61
local w,p=j.goalProgress(z)b.card(8,k,464,57,function()j.goal,j.goalDone=z,false;b.dirty=true;b.screen='fate'end)
if j.goal==z then b.box(11,k+3,458,51)end
b.bold(20,k+7,G(ae[1]),320,20)b.text(20,k+32,G(ae[2]),320,17)b.text(346,k+18,b.num(I(w))..' / '..b.num(p),118,18,true)end
b.bottom(b.go('fate'))end
local function dy()local n=u.pending
if not n then b.screen=o.S(b.hero)and'place'or'map';return end
local t=S[n.k]local i=n.cid or n.seen or o.S(b.hero)or 1
local l=o.Cities()[i]b.header(G(t.t),n.co and o.title(o.Countries()[n.co])or o.title(l))local k=b.wrap((G(t.x):gsub('{c}',o.title(l))),92,444,30)+14
b.line(14,k,466,k)k=b.wrap(G(t.e),k+12,444,26)+20
for x,E in ipairs(t.o)do
b.btn(8,k,464,68,G(E[1]),function()local bM=s.tx(function()if E[2]and E[2](b.person,{cid=i,left=n.left})==false then return false end
u.pending=nil
return true
end)if bM then
local ag=b.Week and b.Week.lastReport
b.screen=ag and not ag.seen and'week_report'or(o.S(b.hero)and'place'or'map')
end
end)k=k+78
end
end
local function cM()j.s,j.pending,j.goal,j.goalDone,j.mods,j.origin=nil,false,0,false,{},1
u.list,u.pending,u.next,u.news,u.last={},nil,25,nil,nil
end
s.reg('story',{pickTown=j.pickTown,
begin=j.begin,city_mod=df,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=K((a.stress or 0)+2,0,100)end
j.check()end,week_end=ey,reset=cM,extra=function()return{o=j.origin,s=j.s,g=j.goal,gd=j.goalDone,m=j.mods,e=u.list,n=u.next,w=u.news,l=u.last,p=u.pending and u.pending.k,ps=u.pending and u.pending.seen}
end,setExtra=function(v)cM()j.origin,j.s,j.goal,j.goalDone=v.o or 1,v.s,v.g or 0,v.gd or false
j.mods,u.list,u.next,u.news,u.last=v.m or{},v.e or{},v.n or(b.elapsed or 0)+25,v.w,v.l
if not av[j.origin]then j.origin=1 end
if j.s and not aY[j.s.id]then j.s=nil end
for z=#u.list,1,-1 do if not S[u.list[z].k]then table.remove(u.list,z)end end
for x,n in ipairs(u.list)do if n.k==v.p then u.pending=n;n.seen=v.ps end end
j.pending=(j.s and j.s.pend and not j.s.off)or false
end,deal_cards=function(W)local e=j.s
if e and not e.ended and not e.off then
W[#W+1]={G(j.def().t)..': '..j.aimText(),function()b.screen=e.pend and'story'or'fate'end}end
if j.goal>0 then
local w,p=j.goalProgress()W[#W+1]={d(false,'Goal: ')..j.goalTitle()..' · '..(j.goalDone and d(false,'reached')or(b.num(I(w))..' / '..b.num(p))),b.go('fate')}
else
W[#W+1]={d(false,'No life goal chosen'),b.go('goals')}end
for x,n in ipairs(u.here(o.S(b.hero)or 0))do
W[#W+1]={G(S[n.k].t)..d(false,': ')..n.left..d(false,' wk left'),function()b.err=G(S[n.k].e)end}
end
end,screens={origin=dv,story=dw,fate=dt,goals=du,world_event=dy},})
end
