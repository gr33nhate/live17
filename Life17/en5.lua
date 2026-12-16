local q=L17
do
local b=q.V
local I,D,s,O,H=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aC,aK=b.L,b.esc,b.unesc
local o,S=b.World,b.Civic
local T={{1,'Рыночный ларёк','Market stall',120,1,50,3,6,25,12,5,0,false},
{2,'Магазин','Retail shop',380,2,45,4,8,45,18,8,1,false},{3,'Мастерская','Craft workshop',420,3,30,5,9,35,14,9,2,false},{4,'Фабрика','Factory',1600,4,48,6,10,80,28,18,3,false},{5,'Промышленный завод','Industrial plant',4200,6,70,7,11,160,55,35,5,false},
{6,'Подпольный тотализатор','Underground bookie',160,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',260,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',480,3,50,3,8,35,10,12,2,true},{9,'Универмаг','Department store',3200,2,45,4,8,130,40,28,6,false},
}local bs={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing',
'Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto',
'Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}local cN={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}local an={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},}local cP={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}
local cO={'Discount (volume)','Market price','Premium (margin)'}local i={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=T,}function i.retail(c)return c.fmt<=2 or c.fmt==9 end
local function aA(c)return b.Plant and b.Plant.has(c)end
function i.branchDef(G)return bs[G or 1]or bs[1]end
function i.branchName(G)local p=i.branchDef(G);return d(p[2],p[3])end
function i.rawName(G)local p=i.branchDef(G);return d(p[4],p[5])end
function i.activeProductsLine(c)
if c.illegal then return d(false,'Shadow operations')end
if aA(c)then return b.Plant.line(c)end
local p=i.branchDef(c.prof or 1)local V=b.ru and p[6]or p[7]local el=H(c.level or 1,1,3)local B={}for A=1,el do B[#B+1]=V[A]end
return table.concat(B,' + ')
end
function i.nextWorkshopProduct(c)local p=i.branchDef(c.prof or 1)local V=b.ru and p[6]or p[7]local dU=(c.level or 1)+1
return V[dU]or d(false,'Line modernization')end
function i.optimalStaff(c)if aA(c)then return b.Plant.stats(c).slots end
local t=T[c.fmt]or T[1]return s(1,t[5]*(c.level or 1))end
function i.workerWeeklyWage(c)local l=o.Cities()[c.cid]return H(O((S.meanWeeklyWage(l)or 34)*0.58),14,38)end
function i.cityProducesBranch(h,G)local g=o.Cities()[h]
if not g or g.ghost then return false,nil end
local p=i.branchDef(G)if g.now>0 and g.items then
for r=1,D(3,#g.items)do
local ab=g.items[r]if p[9][ab]then return true,o.goods(ab)end
end
end
local Y=g.cells[1]if G==1 and o.oreAt(Y)then return true,d(false,'Local ore')end
if G==2 and(o.B(Y)==3 or o.farmAt(Y))then return true,d(false,'Local hides & cotton')end
if G==3 and o.B(Y)==1 then return true,d(false,'Local timber')end
if G==4 and(o.farmAt(Y)or o.B(Y)==2)then return true,d(false,'Local farms')end
return false,nil
end
function i.scanSupplyChain(h,G)local dF,dE=i.cityProducesBranch(h,G)local ce,cf,bx=nil,nil,999
local ch=o.Cities()[h]if ch then
local b6,b8=o.xy(ch.cells[1])for bT,bj in ipairs(o.Cities())do
if bT~=h and not bj.ghost then
local N,dx=i.cityProducesBranch(bT,G)if N then
local b7,b9=o.xy(bj.cells[1])local t=math.abs(b6-b7)+math.abs(b8-b9)if t<bx then bx,ce,cf=t,bT,dx end
end
end
end
end
return{localOk=dF,localGood=dE,neighborCid=ce,neighborGood=cf,neighborDist=bx}
end
function i.effectiveSupplyCosts(c)local w,p,g=i.supplyBase(c)if aA(c)then w=s(1,O(w*b.Plant.stats(c).raw))end
return w,p,g
end
function i.supplyBase(c)local t=T[c.fmt]or T[1]if c.illegal then return c.unitCost,c.delivery,d(false,'Shadow channels')end
if(c.supplyMode or 0)==0 then return c.unitCost,c.delivery,d(false,'Standard wholesale')end
local bi=(c.mgrTier and an[c.mgrTier])and an[c.mgrTier][6]or 1.0
local ae=i.scanSupplyChain(c.cid,c.prof or 1)if c.supplyMode==1 then
if ae.localOk then
return s(1,O(t[7]*0.75*bi)),0,d(false,'Local raw (-25%)')else
return s(1,O(t[7]*1.25*bi)),c.delivery,d(false,'Middlemen (+25%)')end
else
if ae.neighborCid then
local bj=o.Cities()[ae.neighborCid]local dy=b.Transit and#b.Transit.vehicles>0
local c9=dy and s(2,O(ae.neighborDist*0.6))or s(5,O(ae.neighborDist*1.3))return s(1,O(t[7]*0.72*bi)),c9,d(false,'From ')..o.title(bj)else
return s(1,O(t[7]*1.18*bi)),c.delivery,d(false,'Distant supply')
end
end
end
function i.hasFirmIn(h)for x,c in ipairs(i.firms)do if c.cid==h and c.cond>0 then return true end end
return false
end
function i.raidRiskPct(c)if not c or not c.illegal or c.conserved or c.cond<=0 then return 0 end
return(b.Ward.raid(c))end
function i.listManagerCandidates(h)
local B={}for bq=1,3 do
local a1=an[bq]local aE=S.mayor({originId=h*19+bq*11})B[bq]={tier=bq,name=aE,role=d(a1[2],a1[3]),exp=a1[4],salary=a1[5],maxShops=a1[8],}end
return B
end
function i.hireManager(c,aX)if not c then return false end
return q.tx(function()if not aX then
c.hasManager=false;c.mgrTier=0;c.mgrName='';c.mgrPay=0
else
c.hasManager=true;c.mgrTier=aX.tier;c.mgrName=aX.name;c.mgrPay=aX.salary
b.log(d(false,'Staff'),d(false,'Hired manager '..aX.name))
end
return true
end)end
function i.openNew(h,ah,dB,c8,ds,by)local a=b.person;local l=o.Cities()[h];local t=T[ah]if not a or not l or l.ghost or not t then return false,d(false,'Unavailable')end
local co=dB or 0
local b2=t[4]+co
if a.cash<b2 then return false,d(false,'Need ')..b.dollars(b2)end
local c0=o.Countries()[l.country].rate or 5
local bN=t[13]and not ds
local G=by or i.chosenBranch or 1
return q.tx(function()
a.cash=a.cash-b2
local F=i.nextId;i.nextId=i.nextId+1
local ae=i.scanSupplyChain(h,G)local cY=by==nil and 0 or((not ae.localOk and ae.neighborCid)and 2 or 1)local aE=c8 or((bN or ah==9 or ah<=2)and d(t[2],t[3])or(d(t[2],t[3])..' · '..i.branchName(G)))
local c={id=F,cid=h,fmt=ah,prof=G,name=aE,cash=co,stock=0,unitCost=t[7],sellPrice=t[8],priceMode=2,supplyMode=cY,rent=t[9],delivery=t[10],upkeep=t[11],taxPct=bN and 0 or H(O(c0*0.25),3,12),workers=by==nil and t[12]or s(1,t[12]),
hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=120,conserved=false,cond=9,level=1,illegal=bN,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}i.firms[#i.firms+1]=c
i.selIdx=#i.firms
if b.log then b.log(d(false,'Business'),d(false,'Opened '..aE))end
return true,c
end)end
function i.acquireExisting(h,r,aU,cV)local a=b.person;local l=o.Cities()[h]if not a or not l or l.ghost or not l.business or not l.business[r]then return false,d(false,'Unavailable')end
for x,bG in ipairs(i.firms)do
if bG.cid==h and bG.acqK==r and bG.acqU==aU then return false,d(false,'Already owned')end
end
local x,x,x,cj,c5=S.company(l,r,aU)local ah=r==13 and 5 or 2
local t=T[ah]local bu=cV or O(t[4]*(c5 and 0.55 or 1.15)*s(2,cj)/8)if a.cash<bu then return false,d(false,'Asking price: ')..b.dollars(bu)end
local db=(r==13 and l.items and cN[l.items[1]])or i.chosenBranch or 1
return q.tx(function()a.cash=a.cash-bu
local F=i.nextId;i.nextId=i.nextId+1
local aE=r==13 and(d(false,'Plant "')..o.product(l,1)..'»')or select(2,S.shopProfile(l,aU))
local c={id=F,cid=h,fmt=ah,prof=db,name=aE,cash=80,stock=20,unitCost=t[7],sellPrice=t[8],priceMode=2,supplyMode=1,rent=0,delivery=t[10],upkeep=t[11],taxPct=5,workers=t[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=160,
conserved=false,cond=s(3,cj),level=1,illegal=false,acqK=r,acqU=aU,lastSales=0,lastProfit=0,lastEvent='',}i.firms[#i.firms+1]=c
i.selIdx=#i.firms
if b.Town then b.Town.touch();b.Town.settle(h)end
if b.log then b.log(d(false,'Acquisition'),d(false,'Bought '..aE))end
return true,c
end)end
function i.upgradeCost(c)local t=T[c.fmt]or T[1]return O(t[4]*0.60*(c.level or 1))end
function i.upgradeFirm(c)local a=b.person
if not c or c.cond<=0 then return false,d(false,'Enterprise closed')end
if(c.level or 1)>=5 then return false,d(false,'Max level 5 reached!')end
local af=i.upgradeCost(c)if a.cash<af then return false,d(false,'Upgrade costs ')..b.dollars(af)end
local dR=i.nextWorkshopProduct(c)return q.tx(function()a.cash=a.cash-af
if aA(c)then b.Plant.grow(c)else c.level=(c.level or 1)+1 end
c.cond=D(10,(c.cond or 8)+2)c.lastEvent=(c.level<=3 and not c.illegal)and d(false,'Opened Workshop #'..c.level..': '..dR..'!')or d(false,'Expanded capacity (Lv.'..c.level..')!')
if b.log then b.log(d(false,'Expansion'),c.name..' — '..c.lastEvent)end
return true
end)end
function i.liquidationValue(c)if not c then return 0 end
local t=T[c.fmt]or T[1]local dp=O(t[4]*(1+((c.level or 1)-1)*0.4)*(s(0,c.cond)/10.0)*0.55)
local eb=O((c.stock or 0)*(c.unitCost or 2)*0.8)return s(0,(c.cash or 0)+eb+dp)end
function i.closeAndSellFirm(bf)local c=i.firms[bf];local a=b.person
if not c or not a then return false end
local aF=i.liquidationValue(c)return q.tx(function()
a.cash=a.cash+aF
if b.Under and b.Under.bookie and b.Under.bookie.cid==c.cid and c.fmt==6 then
b.Under.bookie=nil
end
if b.log then b.log(d(false,'Business Sold'),d(false,'Sold '..c.name..' (+$'..aF..').'))end
table.remove(i.firms,bf)i.selIdx=H(i.selIdx,1,s(1,#i.firms))return true,aF
end)end
function i.transferCash(c,aB)local a=b.person
if not c or not a or aB==0 then return false end
if aB>0 and a.cash<aB then return false,d(false,'Not enough personal cash')end
if aB<0 and c.cash<(-aB)then return false,d(false,'Not enough firm cash')end
return q.tx(function()a.cash=a.cash-aB
c.cash=c.cash+aB
return true
end)end
function i.buyBatch(c,bY)
if not c or c.cond<=0 or bY<=0 then return false end
local a3=(c.supplyMode or 0)==0 and c.unitCost or select(1,i.effectiveSupplyCosts(c))local af=bY*a3
if c.cash<af then return false,d(false,'Firm cash needed: ')..b.dollars(af)end
return q.tx(function()
c.cash=c.cash-af
c.unitCost=a3
c.stock=(c.stock or 0)+bY
return true
end)end
function i.payFrom(c,ay)local a=b.person
local w=H(c.cash,0,ay);c.cash=c.cash-w;ay=ay-w
local p=H(a.cash,0,ay);a.cash=a.cash-p;ay=ay-p
c.cash=c.cash-ay
end
local bz
local function dJ(c,z)if b.jailed and b.jailed()then return false end
if i.pendingEvent or c.illegal or i.retail(c)or c.conserved then return false end
local dL=(c.mgrTier and an[c.mgrTier])and an[c.mgrTier][9]or 1.0
local c2=O(14*dL*(aA(c)and b.Plant.stats(c).calm or 1))
if b.rollHero(100)>c2 then return false end
local _=b.rollHero(3)i.pendingEvent=bz(c,_)i.pendingEvent.kind=_
if z then z.stopReason=i.pendingEvent.title end
return true
end
bz=function(c,_)local a=b.person
if _==1 then
return{firmId=c.id,title=d(false,'Factory Emergency · Machine Injury!'),desc=d(false,'At "'..c.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),
opts={{d(false,'Pay clinic, family aid & safety guards (-$85)'),function()q.tx(function()i.payFrom(c,85)c.lastEvent=d(false,'Paid medical care & safety guards')
b.log(d(false,'Emergency'),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},{d(false,'Blame the worker (-$15, inspection & court risk!)'),function()q.tx(function()i.payFrom(c,15);c.cond=s(1,c.cond-1)
c.lastEvent=d(false,'Workers angry over injury handling!')if b.rollHero(100)<=50 and b.EduLaw then
b.EduLaw.openCase(c.cid,d(false,'Workplace safety violation'),180,14,4)end
b.log(d(false,'Scandal'),c.name..d(false,': a complaint to the inspectors after the injury!'))
i.pendingEvent=nil
end)end},}}elseif _==2 then
return{firmId=c.id,title=d(false,'Emergency · Workshop Fire!'),desc=d(false,'Wiring caught fire near the raw material bay at "'..c.name..'"!'),
opts={{d(false,'Pay fire & electrical crew (-$70, save stock)'),function()q.tx(function()i.payFrom(c,70)c.lastEvent=d(false,'Fire contained, stock saved (-$70)')
b.log(d(false,'Fire'),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},{d(false,'Fight fire ourselves ($0 · lose stock & -3 cond)'),function()q.tx(function()c.stock=0;c.cond=s(1,c.cond-3)
c.lastEvent=d(false,'Raw stock burned, machines damaged (-3)!')b.log(d(false,'Fire'),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},}}else
return{firmId=c.id,title=d(false,'Labor Dispute · Strike Threat'),
desc=d(false,'Workers at "'..c.name..'" demand a $40 bonus this week or threaten a walkout:'),opts={{d(false,'Pay crew bonus (-$40, output +20%)'),function()
q.tx(function()i.payFrom(c,40);c.boost=1
c.lastEvent=d(false,'Bonus paid — crew boosted output!')i.pendingEvent=nil
end)end},{d(false,'Refuse demands (1-week strike shutdown!)'),function()
q.tx(function()c.idle=1
c.lastEvent=d(false,'The shop will stand idle for a week!')b.log(d(false,'Strike'),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},}}end
end
function i.bankrupt(c,z)c.cond=0;c.stock=0;c.conserved=true
c.lastEvent=d(false,'"'..c.name..'" went bankrupt.')b.log(d(false,'Bankrupt'),c.lastEvent)if z then z.stopReason=c.lastEvent end
end
function i.setConserved(c,bl)local a=b.person
if bl then return q.tx(function()c.conserved=true;c.rest=0;c.lastEvent=d(false,'Mothballed: no costs.');return true end)end
if c.cond<2 then return false,d(false,'Repair first: the equipment is wrecked.')end
if a.cash<30 then return false,d(false,'You need $30 to reopen.')end
return q.tx(function()a.cash=a.cash-30;c.conserved=false;c.lastEvent=d(false,'Open again.');return true end)
end
function i.repairCost(c)return s(8,O((T[c.fmt]or T[1])[4]*0.05))end
function i.repair(c)local a,g=b.person,i.repairCost(c)if c.cond>=10 then return false,d(false,'The equipment is fine.')end
if a.cash+s(0,c.cash)<g then return false,d(false,'You need ')..b.dollars(g)end
return q.tx(function()i.payFrom(c,g);c.cond=D(10,c.cond+2);return true end)end
function i.stepFirmWeek(c,X,z)if not c or c.cond<=0 then return 0 end
local l=o.Cities()[c.cid]if not l or l.ghost or c.conserved then
c.rest=(c.rest or 0)+1
if c.rest%4==0 or not l or l.ghost then c.cond=s(0,c.cond-1)end
c.lastSales=0;c.lastProfit=0
return 0
end
local dA=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
local dz=o.C(b.hero)~=l.country
if(dA or dz)and not c.hasManager then
local av=c.rent+c.upkeep+(c.workers or 0)*i.workerWeeklyWage(c)c.cash=c.cash-av
c.lastSales=0;c.lastProfit=-av
c.lastEvent=d(false,'Nobody in charge: costs -$')..av
if z then z.bizProfit=(z.bizProfit or 0)-av end
if c.cash<-55 then i.bankrupt(c,z)end
return c.lastProfit
end
local t=T[c.fmt]or T[1]
local ar=i.optimalStaff(c)local cH=t[6]local J=X==nil and aA(c)and b.Plant.stats(c)or nil
local bQ=J and J.cap or ar*cH
local cx=(not c.hasManager and o.S(b.hero)==c.cid and(c.fmt<=3 or c.fmt==9))and 1 or 0
local bc=D(ar,(c.workers or 0)-(X==nil and b.Works and b.Works.away(c)or 0)+cx)if X~=nil and bc==0 then bc=ar end
local a_=J and I(bQ*bc/ar)or bc*cH
local bh=1.0
if J then
local dO=(c.hasManager and({2,3,12})[c.mgrTier]or 1)+J.order
if J.teams>dO then bh=0.62 end
elseif X==nil and(c.level or 1)>=2 and not c.illegal then
local dI=(c.hasManager and c.mgrTier and an[c.mgrTier])and an[c.mgrTier][8]or 1
if(c.level or 1)>dI then
bh=0.62
end
end
local ap,aN=c.unitCost,c.delivery
if X==nil then
ap,aN=i.effectiveSupplyCosts(c)if J then aN=I(aN*J.del)end
if b.Town and b.Town.store(c)then aN=I(aN/2)end
if c.illegal then
local d4=i.raidRiskPct(c)if b.rollHero(100)<=d4 then
local cE=s(0,c.cash)c.cash=0;c.stock=0;c.cond=s(0,c.cond-4);c.conserved=true
c.lastSales=0;c.lastProfit=-cE
c.lastEvent=d(false,'POLICE RAID! Seized $'..cE..'!')
b.log(d(false,'Raid'),c.name..': '..c.lastEvent)if b.EduLaw then b.EduLaw.openCase(c.cid,d(false,'Illegal enterprise'),90+(c.level or 1)*30,21,3)end
if z then z.stopReason=c.lastEvent end
return c.lastProfit
end
end
if c.hasManager and c.stock<a_ and c.cash>=ap*5 then
local bV=D(a_-c.stock,I((c.cash*0.72)/ap))if bV>0 then
c.cash=c.cash-bV*ap
c.unitCost=ap
c.stock=c.stock+bV
end
end
if cx==1 and b.person and c.stock<a_*0.5 then
local aG=D(a_,I(s(0,c.cash+25)*0.8/s(1,ap)))
if aG>0 then c.cash=c.cash-aG*ap;c.unitCost=ap;c.stock=c.stock+aG end
end
dJ(c,z)end
local dn=I(bQ*(c.cond/10.0))local d3=(c.fmt>=4 and not c.illegal and not(J and J.power)and((l.power or 70)<40 or b.Works and b.Works.lacks(c.cid,15)))and 0.5 or 1.0
local bg=I(D(c.stock,D(dn,a_))*d3*bh)local au=1.0
if X==nil then
if(c.idle or 0)>0 then c.idle=c.idle-1;bg=0 end
if(c.boost or 0)>0 then c.boost=c.boost-1;au=1.2 end
if b.Events and b.Events.bizMult then au=au*b.Events.bizMult(c)end
if J then bg=I(D(bg*J.work,c.stock))end
if c.illegal or i.retail(c)then au=au*b.Ward.trade(c)end
if c.deal then au=au*c.deal.m;c.deal.w=c.deal.w-1;if c.deal.w<=0 then c.deal=nil end end
c.wear=(c.wear or 0)+(J and J.wear or 1)if c.wear>=13 then c.wear=0;c.cond=s(1,c.cond-1)end
end
local dD=X~=nil and 0 or J and J.val or(((c.level or 1)-1)*2)local bn=c.priceMode or 2
local d8=X~=nil and c.sellPrice or((bn==1 and s(ap+1,t[8]-1)or bn==3 and(t[8]+3)or t[8])+dD)local d0=bn==1 and 1.28 or bn==3 and 0.74 or 1.0
local dM=(c.hasManager and c.mgrTier and an[c.mgrTier])and an[c.mgrTier][7]or 1.0
local ct=1.0
if X==nil then
local dG=(b.Politics and b.Politics.cityTax and b.Politics.cityTax[c.cid])or 10
local ef=dG>14 and 0.82 or 1.0
local cu=b.rollHero(100)ct=(cu<=20 and 0.50 or cu>=82 and 1.25 or 1.0)*ef
end
local cX=X or I((J and J.dem or bQ)*ct*d0*dM*au)local aS=D(bg,s(0,cX))local ci=aS*c.unitCost
c.stock=c.stock-aS
local a2=aS*d8
local br=i.workerWeeklyWage(c)local bO=(c.workers or 0)*br+(c.hasManager and(c.mgrPay or 30)or 0)local ee=c.illegal and 0 or O(a2*(c.taxPct or 5)/100.0)local da=aS>0 and(X~=nil and c.delivery or aN)or 0
local aZ=bO+c.rent+da+c.upkeep+ee+(J and J.keep or 0)c.lastTax=nil
if X==nil and not c.illegal then
local ab=a2-ci-aZ
local L=O(s(0,ab-250)*0.25+s(0,ab-1000)*0.2)if L>0 then aZ=aZ+L;c.lastTax=L end
end
c.cash=c.cash+a2-aZ
c.lastSales=a2
c.lastProfit=a2-ci-aZ
if X==nil then
if aS==0 and(c.workers or 0)>0 then
c.lastEvent=d(false,'Idle: 0 raw stock, paid -$ '..bO..' wages!')
elseif(c.workers or 0)>ar then
c.lastEvent=d(false,'Overstaffed by '..((c.workers or 0)-ar)..'!')elseif(c.level or 1)>=2 and bh<1.0 then
c.lastEvent=d(false,'Need senior manager for '..c.level..' workshops!')
else
c.lastEvent=d(false,'Sold '..aS..' u · Payroll -$'..bO)end
end
local bD=0
if X==nil and c.autoDiv and c.cash>(c.reserve or 120)and b.person then
bD=c.cash-(c.reserve or 120)c.cash=c.reserve or 120
b.person.cash=b.person.cash+bD
end
if z then
z.bizProfit=(z.bizProfit or 0)+c.lastProfit
z.bizDivs=(z.bizDivs or 0)+bD
end
if X==nil and c.cash<-55 then
i.bankrupt(c,z)end
return c.lastProfit
end
function i.equity(c)return(c.cash or 0)+(c.stock or 0)*(c.unitCost or 0)
end
function i.getOwnedOverride(h,r,aU)for x,c in ipairs(i.firms)do
if c.cid==h and c.acqK==r and c.acqU==aU and c.cond>0 then
return{annualSales=(c.lastSales or 0)*52,condition=c.cond}end
end
return nil
end
function i.getNewFirmsCityDelta(h,c6)
local bI,bJ=0,0
for x,c in ipairs(i.firms)do
if c.cid==h and c.acqK==0 and not c.illegal and not c.conserved and c.cond>0 then
local cc=(c.lastSales or 0)*52
bI=bI+cc
bJ=bJ+I(cc*(c6 or 5)/100)end
end
return bI,bJ
end
local function aJ(dr)return function()local N,m=dr();b.err=not N and m or nil end end
local function dg()local h=o.S(b.hero);local l=o.city(b.hero);local a=b.person
if h and l and l.ghost then h=nil end
b.header(d(false,'My business'),d(false,'Wallet ')..b.dollars(a.cash))
b.tabs({d(false,'Mine'),d(false,'Open new'),d(false,'Shadow')})if b.filter==1 then
if#i.firms==0 then
b.wrap(d(false,
'You own nothing yet. A market stall for $200 feeds one person and needs no workers. See "Open new".'),216,444,26)else
i.selIdx=H(i.selIdx,1,#i.firms)local c=i.firms[i.selIdx]local a3=i.effectiveSupplyCosts(c)local ar=i.optimalStaff(c)
local br=i.workerWeeklyWage(c)local dY=(c.workers or 0)*br+(c.hasManager and(c.mgrPay or 0)or 0)local dw=o.Cities()[c.cid]b.card(8,206,464,152)b.bold(16,212,c.name,#i.firms>1 and 330 or 444,20)if#i.firms>1 then
b.btn(358,210,106,40,i.selIdx..' / '..#i.firms..' ›',function()i.selIdx=(i.selIdx%#i.firms)+1 end)
end
b.text(16,240,o.title(dw)..' · '..i.activeProductsLine(c),336,17)b.text(16,264,d(false,'Cash ')..b.dollars(c.cash)..d(false,' · raw ')..c.stock..d(false,' · last week ')..b.dollars(c.lastProfit),444,18)b.text(16,290,d(false,'Workers ')..(c.workers or 0)..d(false,' of ')..ar..(b.Works.away(c)>0 and d(false,' (on site ')..b.Works.away(c)..')'or'')..d(false,' · wages $')..dY..d(false,' · gear ')..c.cond..'/10',444,18)
b.wrap(c.conserved and c.cond>0 and d(false,'Closed, not working.')or c.lastEvent~=''and c.lastEvent or d(false,'Results come on Monday.'),316,444,19,2)if c.cond>0 and c.conserved then
b.btn(8,368,464,60,d(false,'Reopen · $30'),aJ(function()return i.setConserved(c,false)end))
b.btn(8,436,464,60,d(false,'Repair · $')..i.repairCost(c),aJ(function()return i.repair(c)end))b.btn(8,504,464,60,d(false,'Cash and sale'),b.go('biz_cash'))elseif c.cond>0 then
b.btn(8,366,228,54,d(false,'Fire a worker'),function()
if(c.workers or 0)>0 then q.tx(function()c.workers=c.workers-1 end)end
end)b.btn(244,366,228,54,d(false,'Hire · $')..br..d(false,'/wk'),function()if(c.workers or 0)>=ar then b.err=d(false,'No more places: an extra worker would be paid for nothing.');return end
q.tx(function()c.workers=(c.workers or 0)+1 end)end)b.btn(8,428,228,54,d(false,'Raw, 40 pcs · $')..(40*a3),aJ(function()return i.buyBatch(c,40)end))b.btn(244,428,228,54,c.illegal and d(false,'Raid risk ')..i.raidRiskPct(c)..'% ›'or(c.supplyMode==1 and d(false,'Raw: local')or c.supplyMode==2 and d(false,'Raw: imported')or d(false,'Raw: wholesale'))..(c.illegal and''or' $'..a3),function()
if c.illegal then b.Ward.risk(c)else q.tx(function()c.supplyMode=(c.supplyMode==1)and 2 or 1 end)end
end)b.btn(8,490,228,54,(b.ru and cP or cO)[c.priceMode or 2],function()q.tx(function()c.priceMode=((c.priceMode or 2)%3)+1 end)end)
b.btn(244,490,228,54,c.hasManager and c.mgrName or d(false,'Hire a manager'),b.go('biz_mgr'))b.btn(8,552,228,54,d(false,'Repair · $')..i.repairCost(c),aJ(function()return i.repair(c)end))b.btn(244,552,228,54,d(false,'Cash and sale'),b.go('biz_cash'))
if aA(c)then
b.btn(8,614,464,58,i.retail(c)and d(false,'The building: departments and counters')or d(false,'The building: workshops and equipment'),function()b.Plant.open(c)end)elseif(c.level or 1)<5 then
local ei=i.upgradeCost(c)local cI=((c.level or 1)<3 and not c.illegal and(d(false,'New shop: ')..i.nextWorkshopProduct(c))or d(false,'Expand capacity'))..' · '..b.dollars(ei)b.btn(8,614,464,58,cI,function()b.confirm(d(false,'Expand?'),cI..d(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),aJ(function()return i.upgradeFirm(c)end),d(false,'Expand'))
end)end
b.text(16,684,d(false,'Weekly results are counted on Monday morning.'),448,17)else
b.btn(8,420,464,60,d(false,'Sell what is left · ')..b.dollars(i.liquidationValue(c)),function()i.closeAndSellFirm(i.selIdx)end)
end
end
elseif not h then
b.wrap(d(false,'You need to be in a living settlement.'),216,444,26)elseif b.filter==2 then
local G=i.chosenBranch or 1
local ep=i.branchDef(G)local ae=i.scanSupplyChain(h,G)
b.btn(8,206,464,56,d(false,'Branch: ')..i.branchName(G)..'  ›',function()i.chosenBranch=(G%#bs)+1 end)local k=b.wrap(d(false,'Raw: ')..i.rawName(G)..'. '..(ae.localOk and(d(false,'Found here (')..ae.localGood..d(false,'), a quarter cheaper.'))
or ae.neighborCid and(d(false,'Bring from ')..o.title(o.Cities()[ae.neighborCid])..'.')or d(false,'Imported only, dearer.')),270,444,23,3)+6
for r,A in ipairs({1,2,3,4,9})do
local t=T[A]local af=t[4]+80
b.btn(8,k+(r-1)*60,464,54,d(t[2],t[3])..' · '..b.dollars(af)..(b.Power.needs(A)and(b.Power.granted(h,A,G)and d(false,' · permitted')or d(false,' · permit needed'))or t[12]>0 and(d(false,' · workers ')..t[12])or d(false,' · no workers')),function()
if b.Power.needs(A)then b.Power.pick={f=A};b.screen='permit';return end
if a.cash<af then b.err=d(false,'You are short of ')..b.dollars(af-a.cash);return end
b.confirm(d(false,'Open: ')..d(t[2],t[3])..'?',i.branchName(G)..', '..o.title(l)..'. '..d(false,'Price ')..b.dollars(af)..d(false,', of which $80 goes to the firm for raw stock.'),function()
local N,m=i.openNew(h,A,80,nil,false,G)if N then b.filter=1 else b.err=m end
end,d(false,'Open'))end)end
k=k+5*60
if l.business and l.business[13]and l.business[13].count>0 and k+54<=686 then
b.btn(8,k,464,54,d(false,'Buy the town plant: ')..o.product(l,1),function()
local cA=b.Town.plan(h);for A=1,cA.n do local C=cA[A];if C.t=='obj'and C.k==13 and C.u==1 then b.Owner.go(h,A);return end end
b.err=d(false,'The plant is already sold.')end)end
else
local k=b.wrap(d(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for bf,ah in ipairs({6,7,8})do
local t=T[ah]b.btn(8,k+(bf-1)*70,464,62,d(t[2],t[3])..' · '..b.dollars(t[4]+60),function()
if ah==6 and b.Under and b.Under.bookie then b.err=d(false,'You already have an office.');return end
b.Ward.choose(ah)end)end
end
b.bottom(b.go(h and'place'or'hero'))end
local function df()local c=i.firms[i.selIdx]
if not c then b.screen='business';return end
b.header(d(false,'Manager'),c.name)local k=b.wrap(d(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local d_={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local dZ={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for A,g in ipairs(i.listManagerCandidates(c.cid))do
local aW=c.hasManager and c.mgrTier==g.tier
b.card(8,k,464,112)b.bold(16,k+8,g.name,320,20)b.text(16,k+36,g.role..' · $'..g.salary..d(false,'/wk'),320,17)b.wrap((b.ru and d_ or dZ)[A],k+62,444,20,2)
if aW then b.text(340,k+16,d(false,'hired'),120,18,true)else b.btn(340,k+8,124,46,d(false,'Hire'),function()i.hireManager(c,g);b.screen='business'end)end
k=k+120
end
if c.hasManager then
b.btn(8,k+4,464,58,d(false,'Dismiss the manager'),function()i.hireManager(c,nil);b.screen='business'end)
end
b.bottom(b.go('business'))end
local function dd()local c=i.firms[i.selIdx];local a=b.person
if not c or not a then b.screen='business';return end
b.header(d(false,'Firm cash'),c.name)b.bold(16,74,d(false,'Firm ')..b.dollars(c.cash)..d(false,'   you ')..b.dollars(a.cash),448,22)
b.text(16,112,d(false,'Put into the firm'),448,18)b.text(16,206,d(false,'Take for yourself'),448,18)for A,w in ipairs({50,250,1000})do
local v=8+(A-1)*158
b.btn(v,136,148,56,'+$'..w,aJ(function()return i.transferCash(c,w)end))
b.btn(v,230,148,56,'-$'..w,aJ(function()return i.transferCash(c,-w)end))end
local b1=s(0,(c.cash or 0)-(c.reserve or 120))b.btn(8,296,464,58,d(false,'Take all above the reserve $')..(c.reserve or 120)..' · $'..b1,function()
if b1>0 then i.transferCash(c,-b1)else b.err=d(false,'Nothing above the reserve.')end
end)b.btn(8,362,228,58,d(false,'Reserve: $')..(c.reserve or 120)..'  ›',function()local ad=c.reserve or 120
q.tx(function()c.reserve=ad<120 and 120 or ad<240 and 240 or ad<500 and 500 or ad<1000 and 1000 or 60 end)
end)b.btn(244,362,228,58,d(false,'Weekly payout: ')..(c.autoDiv and d(false,'on')or d(false,'off')),function()q.tx(function()c.autoDiv=not c.autoDiv end)end)if c.cond>0 and not c.conserved then
b.btn(8,440,464,58,d(false,'Mothball (no costs, no profit)'),function()i.setConserved(c,true)end)
end
local cs=i.liquidationValue(c)b.btn(8,506,464,62,d(false,'Sell the business · ')..b.dollars(cs),function()b.confirm(d(false,'Sell the business?'),c.name..'. '..d(false,'You will get ')..b.dollars(cs)..d(false,' including the cash. This cannot be undone.'),function()
i.closeAndSellFirm(i.selIdx);b.screen='business'end,d(false,'Sell'))end)b.bottom(b.go('business'))end
local function de()local n=i.pendingEvent
if not n then b.screen=#i.firms>0 and'business'or'place';return end
b.header(n.title)
local k=b.wrap(n.desc,80,444,26)for A,cw in ipairs(n.opts)do
b.btn(8,s(230,k+22)+(A-1)*84,464,74,cw[1],function()cw[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function i.pack()
local B={}for x,c in ipairs(i.firms)do
B[#B+1]=table.concat({c.id,c.cid,c.fmt,aC(c.name),c.cash,c.stock,c.unitCost,c.sellPrice,c.rent,c.delivery,c.upkeep,c.taxPct,c.workers,c.hasManager and 1 or 0,c.conserved and 1 or 0,c.cond,c.acqK,c.acqU,c.lastSales,c.lastProfit,
c.level or 1,c.illegal and 1 or 0,c.prof or 1,c.priceMode or 2,c.supplyMode or 1,c.mgrTier or 0,aC(c.mgrName or''),c.mgrPay or 0,c.autoDiv and 1 or 0,c.reserve or 120},':')end
return i.nextId..'|'..table.concat(B,';')end
function i.unpack(aH)i.firms,i.nextId,i.pendingEvent={},1,nil
if not aH or aH==''then return end
local dS,du=aH:match('^(%d+)|(.*)$')i.nextId=tonumber(dS)or 1
for aI in(du or''):gmatch('[^;]+')do
local a={}for v in(aI..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=20 then
i.firms[#i.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=aK(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=aK(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30])or 120,lastEvent='',}end
end
end
b.Biz=i
q.reg('business',{hasFirmIn=i.hasFirmIn,stepFirmWeek=i.stepFirmWeek,upgradeFirm=i.upgradeFirm,
scanSupplyChain=i.scanSupplyChain,getOwnedOverride=i.getOwnedOverride,getNewFirmsCityDelta=i.getNewFirmsCityDelta,week_end=function(x,z)for x,c in ipairs(i.firms)do i.stepFirmWeek(c,nil,z)end
end,extra=function()local cl={}for x,c in ipairs(i.firms)do cl[c.id]={b=c.boost,i=c.idle,r=c.rest,w=c.wear,e=c.lastEvent}end
local n=i.pendingEvent
return{f=cl,ek=n and n.kind,ef=n and n.firmId,sel=i.selIdx}end,setExtra=function(v)i.selIdx=v.sel or 1
for x,c in ipairs(i.firms)do
local w=v.f and v.f[c.id]if w then c.boost,c.idle,c.rest,c.wear,c.lastEvent=w.b,w.i,w.r,w.w,w.e or''end
if v.ek and c.id==v.ef then i.pendingEvent=bz(c,v.ek);i.pendingEvent.kind=v.ek end
end
end,pack=i.pack,unpack=i.unpack,deal_cards=function(U)if#i.firms>0 then
local c=i.firms[1]U[#U+1]={c.name..': '..d(false,'cash ')..b.dollars(c.cash)..' ('..(c.lastProfit>=0 and'+'or'')..b.dollars(c.lastProfit)..d(false,' a week)'),
function()b.open('business',1)end}end
end,screens={business=dg,biz_mgr=df,biz_cash=dd,biz_event=de,},})
end
do
local b=q.V
local I,D,s,O,H=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aC,aK,d5=b.L,b.esc,b.unesc,b.roll
local o,S,ag,K=b.World,b.Civic,b.Know,b.Hero
local cR={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local cQ={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local f={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function f.rankTitle()return(b.ru and cR or cQ)[f.rank or 0]end
function f.placeBet(h,bp,dW,dH)local a=b.person
if not a or bp<=0 or a.cash<bp then return false,d(false,'Not enough cash')end
if(b.elapsed or 0)<(f.selfBanUntil or 0)then
return false,d(false,'Voluntary self-exclusion active')end
if f.bookie and f.bookie.cid==h then
return false,d(false,'Bookmaker cannot bet in own shop')
end
return q.tx(function()a.cash=a.cash-bp
for r=#f.bets,1,-1 do if f.bets[r].status~='open'then table.remove(f.bets,r)end end
f.betSeq=(f.betSeq or 0)+1
local F=f.betSeq
local p={id=F,cid=h,stake=bp,odds10=dW or 24,matchDay=dH or((b.elapsed or 0)+(6-D(5,b.weekday()))),
status='open',}f.bets[#f.bets+1]=p
return true,p
end)end
function f.settleBet(p,dt)local a=b.person
if not p or p.status~='open'or not a then return false end
return q.tx(function()local aQ=dt
if not aQ then
local ad=b.rollHero(100)
aQ=ad<=6 and'cancel'or ad<=42 and'win'or'loss'end
if aQ=='cancel'then
a.cash=a.cash+p.stake
p.status='cancelled'f.lastBetMsg=d(false,'Match rained out — $'..p.stake..' stake refunded.')elseif aQ=='win'then
local aF=O(p.stake*p.odds10/10.0)a.cash=a.cash+aF
f.betNet4w=(f.betNet4w or 0)+(aF-p.stake)p.status='won'f.lastBetMsg=d(false,'WIN 2:1! Payout +$'..aF..'!')
else
f.betNet4w=(f.betNet4w or 0)-p.stake
p.status='lost'f.lastBetMsg=d(false,'LOSS 0:2! Lost stake -$'..p.stake..'.')end
return true,p.status
end)end
function f.openBookie(h,a0,c1)
local a=b.person
local a8=c1 or 60
if b.Biz and b.Biz.openNew then
local N,c=b.Biz.openNew(h,6,a8,a0 and d(false,'Licensed Bookie')or d(false,'Shadow Bookie'),a0)if not N then return false,c end
f.bookie={cid=h,licensed=a0 and true or false,cash=a8,reserved=0,firmId=c.id}
return true
end
local bK=(a0 and 60 or 15)+a8
if not a or a.cash<bK then return false,d(false,'Need ')..b.dollars(bK)end
return q.tx(function()a.cash=a.cash-bK
f.bookie={cid=h,licensed=a0 and true or false,cash=a8,reserved=0}return true
end)end
function f.createPrivateLoan(aR,dX,h,aP,eo,cz)local a=b.person
if not a or aP<=0 then return false end
local aW=0
for x,g in ipairs(f.contracts)do
if g.status=='active'then
aW=aW+1
if aR=='borrower'and g.role=='borrower'then return false,d(false,'Repay your current private debt first.')end
end
end
if aW>=3 then return false,d(false,'No more than three contracts at once.')end
if aR=='lender'and a.cash<aP then return false,d(false,'Not enough cash to lend')end
return q.tx(function()
if aR=='lender'then a.cash=a.cash-aP else a.cash=a.cash+aP end
local F=f.nextCid;f.nextCid=f.nextCid+1
local g={id=F,role=aR,party=dX,cid=h,principal=aP,interestAcc=0,wkFee=eo,dueDay=(b.elapsed or 0)+7,
partyCash=cz~=nil and cz or aP,status='active',}f.contracts[#f.contracts+1]=g
return true,g
end)end
function f.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function f.applyContractPayment(g,ai)local a=b.person
if not g or g.status~='active'or ai<=0 then return false end
if g.role=='lender'then
ai=D(ai,g.partyCash or ai)if ai<=0 then return false,d(false,'Debtor has $0')end
elseif a.cash<ai then
return false,d(false,'Not enough cash')end
return q.tx(function()g.late=0
if g.role=='lender'then
g.partyCash=s(0,(g.partyCash or 0)-ai)a.cash=a.cash+ai
else
a.cash=a.cash-ai
end
local cp=D(g.interestAcc or 0,ai)
g.interestAcc=(g.interestAcc or 0)-cp
local d2=ai-cp
g.principal=s(0,g.principal-d2)if g.principal==0 and g.interestAcc==0 then g.status='closed'end
return true,g.principal
end)end
function f.resolveOverdue(g,a7)local a=b.person;if not g or g.status~='active'then return false end
return q.tx(function()if a7=='forgive'then
g.principal=0;g.interestAcc=0;g.status='closed'ag.addContact(g.party,d(false,'debtor'),g.cid,12)elseif a7=='negotiate'then
g.dueDay=(b.elapsed or 0)+7
local cy=D(g.partyCash or 0,I((g.principal+g.interestAcc)*0.35))
if cy>0 then f.applyContractPayment(g,cy)end
elseif a7=='court'then
if a.cash<10 then b.err=d(false,'The court fee is $10.')end
if a.cash>=10 then
a.cash=a.cash-10
local aY=D(g.partyCash or 0,g.principal+g.interestAcc)if aY>0 then f.applyContractPayment(g,aY)end
end
elseif a7=='intimidate'then
local aY=D(g.partyCash or 0,g.principal+g.interestAcc)if aY>0 then f.applyContractPayment(g,aY)end
ag.addContact(g.party,d(false,'debtor'),g.cid,-35)local l=o.Cities()[g.cid]local cT=(b.EduLaw and b.EduLaw.arrestChance(l,15))or 35
if b.rollHero(100)<=cT and b.EduLaw then
b.EduLaw.openCase(g.cid,d(false,'Extortion'),45,14,3)end
end
return true
end)end
function f.orgCitiesInCountry(ck)local V={}for h,g in ipairs(o.Cities())do
if not g.ghost and g.country==ck and g.class>=2 then V[#V+1]=h end
end
if#V==0 then
for h,g in ipairs(o.Cities())do if not g.ghost and g.country==ck then V[#V+1]=h end end
end
return V
end
function f.joinOrganization(h)if f.rank>0 then return false end
return q.tx(function()f.rank=1;f.orgCid=h;f.endorsements=0
return true
end)end
f.NEED={2,5,9}function f.canPromote()local bU=f.NEED[f.rank]if not bU then return false,d(false,'No higher rank.')end
if f.endorsements<bU then return false,d(false,'Missions needed: ')..bU..d(false,', done ')..f.endorsements end
return true
end
function f.promoteRank(b3,eg)local h=f.orgCid>0 and f.orgCid or o.S(b.hero)or 1
local l=o.Cities()[h]local bA=eg or#f.orgCitiesInCountry(l and l.country or 1)return q.tx(function()
if f.rank==1 and f.endorsements>=2 then
f.rank=2;f.orgTreasury=120;return true
elseif f.rank==2 then
f.rank=3;f.orgTreasury=f.orgTreasury+250;return true
elseif f.rank==3 then
if bA<2 then return false,d(false,'Single-city org: max rank is City Boss')end
local ej=b3 or bA
if ej*2>bA then
f.rank=4;f.orgTreasury=f.orgTreasury+600;f.lastVoteWeek=I((b.elapsed or 0)/7)return true
end
return false,d(false,'Need majority of active city organizations')
end
return false
end)end
function f.runUnionVote(b3,ek)if f.rank<4 then return false end
return q.tx(function()if b3>=ek then
return true,'kept'else
f.orgTreasury=0
f.rank=3
return true,'transferred'end
end)end
function f.removeDeadNpc(bW)
f.deadNpcs[bW]=true;if b.Owner then b.Owner.bury(bW)end
for A=#ag.contacts,1,-1 do
if ag.contacts[A].name==bW then table.remove(ag.contacts,A)end
end
end
function f.startMission(h)if f.mission and f.mission.stage~='done'then return false end
f.lastMissionDay=b.elapsed or 0
local bk=S.mayor({originId=h*19+3})if f.deadNpcs[bk]then bk=bk..' II'end
return q.tx(function()f.mission={id=(b.txSeq or 0)+1,cid=h,targetNpc=bk,reward=55+f.rank*15,stage='conflict',outcome='',
}return true,f.mission
end)end
function f.resolveMission(ak,bC)local m=f.mission;local a=b.person
if not m or m.stage=='done'or not a then return false end
if ak=='ask_kill'then
return q.tx(function()m.stage='confirm_kill';return true end)
elseif ak=='cancel_kill'then
return q.tx(function()m.stage='conflict';return true end)end
return q.tx(function()local l=o.Cities()[m.cid]local ad=bC or b.rollHero(100)local b4=bC and 0 or K.craftLevel(a,24)if ak=='abort'then
m.stage='done';m.outcome='aborted'if f.rank>0 then f.endorsements=s(0,f.endorsements-1)end
elseif ak=='negotiate'then
if ad<=60 then
a.cash=a.cash+I(m.reward*0.5)m.stage='done';m.outcome='negotiated'else
m.outcome='talks_failed'return true,m.outcome
end
elseif ak=='nonlethal'then
if ad<=15-I(b4/8)then
a.health=0;a.alive=false;a.deathCause='violence'm.stage='done';m.outcome='hero_died'if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,m.outcome
else
a.cash=a.cash+m.reward
a.health=s(5,a.health-12)
f.endorsements=(f.endorsements or 0)+1
m.stage='done';m.outcome='completed_nonlethal'end
elseif ak=='confirm_kill'and m.stage=='confirm_kill'then
if ad<=18-I(b4/8)then
a.health=0;a.alive=false;a.deathCause='violence'm.stage='done';m.outcome='hero_died'
if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,m.outcome
else
f.removeDeadNpc(m.targetNpc)a.cash=a.cash+m.reward
a.stress=H((a.stress or 0)+25,0,100)f.endorsements=(f.endorsements or 0)+1
m.stage='done';m.outcome='target_killed'
end
else
return false
end
if m.stage=='done'and ak~='abort'and a.alive then
local cU=(b.EduLaw and b.EduLaw.arrestChance(l,ak=='confirm_kill'and 32 or 16))or 30
local cS=bC or d5(m.id*37,(b.elapsed or 0)+707,100)if cS<=s(6,cU-I(b4/5))and b.EduLaw then
b.EduLaw.openCase(m.cid,ak=='confirm_kill'and d(false,'Violent felony')or d(false,'Assault & raid'),120,ak=='confirm_kill'and 60 or 21,3)m.outcome=m.outcome..'+arrested'end
end
return true,m.outcome
end)end
local function ea(a,z)
for x,p in ipairs(f.bets)do
if p.status=='open'and(b.elapsed or 0)>=p.matchDay then f.settleBet(p)end
end
f.betNet4w=I((f.betNet4w or 0)*0.75)for x,g in ipairs(f.contracts)do
if g.status=='active'then
f.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+b.rollHero(10)local R=D(g.partyCash,12,g.principal+g.interestAcc)if R>0 and b.rollHero(100)<=75 then
f.applyContractPayment(g,R)if z then z.earned=(z.earned or 0)+R end
end
elseif(b.elapsed or 0)>=g.dueDay then
local av=D(g.principal+g.interestAcc,s(10,I((g.principal+g.interestAcc)*0.25)))g.dueDay=(b.elapsed or 0)+7
if a.cash>=av then f.applyContractPayment(g,av)else
g.late=(g.late or 0)+1
a.stress=H((a.stress or 0)+10,0,100)local al
if g.late>=3 and b.rollHero(100)<=60 then
a.health=s(5,a.health-18);g.interestAcc=g.interestAcc+6
al=d(false,'The lenders came in person: you were beaten and $6 was added.')else
al=d(false,'Private debt is overdue: $')..av..d(false,' due, no money.')
end
b.log(d(false,'Debt'),al)if z then z.stopReason=al end
end
end
end
end
for r=#f.contracts,1,-1 do if f.contracts[r].status~='active'then table.remove(f.contracts,r)end end
if f.rank>=2 and a.alive then
local bM=f.rank==2 and 12 or f.rank==3 and 30 or 70
a.cash=a.cash+bM;f.orgTreasury=f.orgTreasury+bM
if z then z.earned=(z.earned or 0)+bM end
local cM=I((b.elapsed or 0)/7)if f.rank==4 and cM-(f.lastVoteWeek or 0)>=(q.cfg.mafiaTermWeeks or 13)then
f.lastVoteWeek=cM
local l=o.Cities()[f.orgCid]
local L=s(2,#f.orgCitiesInCountry(l and l.country or 1))local bo=0
for x=1,L do if b.rollHero(100)<=52+D(20,f.endorsements)then bo=bo+1 end end
local x,aQ=f.runUnionVote(bo,L-bo)local al=aQ=='kept'and d(false,'The union confirmed you as country boss.')or d(false,'The union chose another boss. The treasury went to the successor.')
b.log(d(false,'Union'),al)if z then z.stopReason=al end
end
end
end
local function dl()local a=b.person;local h=o.S(b.hero);local l=o.city(b.hero)if h and l and l.ghost then h=nil end
b.header(d(false,'Club and underworld'))b.tabs({d(false,'Betting'),d(false,'Loans'),d(false,'Syndicate')})
if b.filter==1 then
local aL=b.EduLaw and b.EduLaw.countryLaw(o.C(b.hero))local bw=(b.elapsed or 0)<f.selfBanUntil
b.text(16,210,d(false,'Recent weeks: ')..b.dollars(f.betNet4w)..(bw and(d(false,' · ban ')..(f.selfBanUntil-b.elapsed)..d(false,' d'))or''),448,18)
local k=240
if f.lastBetMsg then k=b.wrap(f.lastBetMsg,k,444,24,2)+8 end
if h then
if not bw then
for x,J in ipairs({5,20})do
b.btn(J==5 and 8 or 244,k,228,60,d(false,'Bet $')..J,function()if not b.Week.spend(30)then return end
local N,p=f.placeBet(h,J,24)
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
local cZ=f.bookie
if not cZ then
b.btn(8,k,464,58,d(false,'Open your own office · $220'),function()
if not aL or aL.betRule~=0 then b.Ward.choose(6);return end
b.confirm(d(false,'Open a bookmaker office?'),aL and aL.betRule==0 and d(false,'Betting is legal in this country.')or d(false,'This is illegal here: a raid is possible every week.'),function()
local N,m=f.openBookie(h,aL and aL.betRule==0,60)if N then b.open('business',1)else b.err=m end
end,d(false,'Open'))end)else
b.btn(8,k,464,58,d(false,'Manage your office'),function()b.open('business',1)end)end
if not bw then
b.btn(8,k+66,464,54,d(false,'Ban myself from betting for 28 days'),function()q.tx(function()f.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local V={}for x,g in ipairs(f.contracts)do if g.status=='active'then V[#V+1]=g end end
local k=208
if#V==0 then k=b.wrap(d(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),k+4,444,24)+8 end
for x,g in ipairs(V)do
b.card(8,k,464,102)b.bold(16,k+6,g.party..' · '..(g.role=='lender'and d(false,'owes you $')or d(false,'you owe $'))..(g.principal+g.interestAcc),444,19)b.text(16,k+30,d(false,'per week +$')..g.wkFee..(g.role=='borrower'and(d(false,' · due in ')..s(0,g.dueDay-(b.elapsed or 0))..d(false,' d'))or''),444,16)
if g.role=='lender'then
b.btn(14,k+52,110,44,d(false,'Talk'),function()f.resolveOverdue(g,'negotiate')end)b.btn(128,k+52,110,44,d(false,'Court $10'),function()f.resolveOverdue(g,'court')end)b.btn(242,k+52,110,44,d(false,'Forgive'),function()f.resolveOverdue(g,'forgive')end)
b.btn(356,k+52,110,44,d(false,'Threaten'),function()f.resolveOverdue(g,'intimidate')end)else
local be=g.principal+g.interestAcc
b.btn(14,k+52,224,44,d(false,'Pay $')..D(20,be),function()local N,m=f.applyContractPayment(g,D(20,be));b.err=not N and m or nil end)
b.btn(242,k+52,224,44,d(false,'Pay off: $')..be,function()local N,m=f.applyContractPayment(g,be);b.err=not N and m or nil end)end
k=k+110
end
if h and#V<3 then
b.btn(8,k,464,58,d(false,'Lend the baker $60 for $3 a week'),function()
local N,m=f.createPrivateLoan('lender',d(false,'Baker'),h,60,3,23);b.err=not N and m or nil
end)b.btn(8,k+66,464,58,d(false,'Borrow $50 for $4 a week'),function()b.confirm(d(false,'Take a private loan?'),d(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local N,m=f.createPrivateLoan('borrower',d(false,'Private lender'),h,50,4,200);b.err=not N and m or nil
end,d(false,'Take it'))end)end
else
b.bold(16,210,f.rankTitle(),448,21)if f.rank>0 then b.text(16,238,d(false,'Missions done: ')..f.endorsements..d(false,' · treasury ')..b.dollars(f.orgTreasury),448,17)end
local m=f.mission
if m and m.stage~='done'then
local k=b.wrap(d(false,'Mission: ')..m.targetNpc..d(false,'. Pay $')..m.reward..d(false,'. You may die here yourself or end up in court.'),270,444,24)
if m.stage=='confirm_kill'then
k=b.wrap(d(false,'This cannot be undone: the person is gone for good.'),k+8,444,24)b.btn(8,k+16,464,64,d(false,'Step back'),function()f.resolveMission('cancel_kill')end)
b.btn(8,k+90,464,64,d(false,'Confirm the killing'),function()f.resolveMission('confirm_kill')end)else
local C={{d(false,'Refuse'),'abort'},{d(false,'Negotiate'),'negotiate'},{d(false,'Do it without blood'),'nonlethal'},{d(false,'Kill...'),'ask_kill'}}
for A,aG in ipairs(C)do
b.btn(8,k+16+(A-1)*68,464,60,aG[1],function()f.resolveMission(aG[2])local bR=f.mission
if bR and aG[2]~='ask_kill'and a.alive then
b.err=({aborted=d(false,'You refused.'),negotiated=d(false,'Settled: half the pay is yours.'),talks_failed=d(false,'Talks failed. Decide again.'),completed_nonlethal=d(false,'Done. You were paid.')})[(bR.outcome or''):gsub('%+arrested','')]or b.err
if(bR.outcome or''):find('arrested',1,true)then b.err=d(false,'You were detained: a trial is set.')end
end
end)end
end
elseif h then
local bP=7-((b.elapsed or 0)-f.lastMissionDay)b.btn(8,276,464,62,bP>0 and(d(false,'No missions, come back in ')..bP..d(false,' d'))or d(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if bP>0 then return end
if a.energy<25 then b.err=d(false,'You need at least 25 energy.');return end
if b.Week.spend(240)then a.energy=a.energy-20;f.startMission(h)end
end)if f.rank==0 then
b.btn(8,346,464,62,d(false,'Join the city group'),function()
b.confirm(d(false,'Join the group?'),d(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
f.joinOrganization(h)for x,g in ipairs(ag.contacts)do if g.cid==h then g.trust=s(0,(g.trust or 0)-8)end end
end,d(false,'Join'))end)else
local N,a4=f.canPromote()b.btn(8,346,464,62,d(false,'Ask for the next rank'),function()
if not N then b.err=a4;return end
local bF,dq=f.promoteRank();b.err=not bF and dq or nil
end)if not N then b.text(16,416,a4,448,17)end
end
end
end
b.bottom(b.go(h and'place'or'deals'))end
function f.pack()local az,bB,bE={},{},{}for x,p in ipairs(f.bets)do
az[#az+1]=table.concat({p.id,p.cid,p.stake,p.odds10,p.matchDay,p.status},':')end
for x,g in ipairs(f.contracts)do
bB[#bB+1]=table.concat({g.id,g.role,aC(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for r in pairs(f.deadNpcs)do bE[#bE+1]=aC(r)end
local m=f.mission
local dP=m and table.concat({m.id,m.cid,aC(m.targetNpc),m.reward,m.stage,aC(m.outcome or'')},':')or''return table.concat({f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil
},':')..'|'..table.concat(az,',')..'|'..table.concat(bB,',')..'|'..table.concat(bE,',')..'|'..dP
end
function f.unpack(aH)f.bets,f.contracts,f.deadNpcs,f.mission={},{},{},nil
f.bookie,f.lastVoteWeek,f.lastMissionDay,f.lastEveningDay,f.lastBetMsg,f.betSeq=nil,0,-99,-1,nil,0
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=1,0,0,0,0,0,0
if not aH or aH==''then return end
local cn,c_,c7,dc,bS=aH:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cn then
local w={}for v in(cn..':'):gmatch('([^:]*):')do w[#w+1]=tonumber(v)or 0 end
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=w[1],w[2],w[3],w[4],w[5],w[6],w[7]end
for aI in(c_ or''):gmatch('[^,]+')do
local F,h,J,dV,dK,ec=aI:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if F then f.bets[#f.bets+1]={id=tonumber(F),cid=tonumber(h),stake=tonumber(J),odds10=tonumber(dV),matchDay=tonumber(dK),status=ec}end
end
for aI in(c7 or''):gmatch('[^,]+')do
local a={};for v in(aI..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=10 then
f.contracts[#f.contracts+1]={id=tonumber(a[1]),role=a[2],party=aK(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aI in(dc or''):gmatch('[^,]+')do f.deadNpcs[aK(aI)]=true end
if bS and bS~=''then
local a={};for v in(bS..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=6 then
f.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=aK(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=aK(a[6])}
end
end
end
b.Under=f
q.reg('underworld',{placeBet=f.placeBet,settleBet=f.settleBet,createPrivateLoan=f.createPrivateLoan,accrueContractWeek=f.accrueContractWeek,applyContractPayment=f.applyContractPayment,promoteRank=f.promoteRank,
runUnionVote=f.runUnionVote,startMission=f.startMission,resolveMission=f.resolveMission,morning=function(a,z)if f.mission and f.mission.stage~='done'and z then
z.stopReason=d(false,'Dangerous mission requires your decision!')
end
end,week_end=ea,extra=function()local cr={}for x,g in ipairs(f.contracts)do cr[g.id]=g.late end
return{b=f.bookie,v=f.lastVoteWeek,m=f.lastMissionDay,e=f.lastEveningDay,s=f.betSeq,late=cr}end,setExtra=function(v)
f.bookie,f.lastVoteWeek,f.lastMissionDay=v.b,v.v or 0,v.m or-99
f.lastEveningDay,f.betSeq=v.e or-1,v.s or 0
for x,g in ipairs(f.contracts)do g.late=v.late and v.late[g.id]or 0 end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(U)
for x,g in ipairs(f.contracts)do
if g.status=='active'then
U[#U+1]={d(false,'Contract #')..g.id..': $'..(g.principal+g.interestAcc),function()b.open('underworld',2)end}break
end
end
if f.mission and f.mission.stage~='done'then
U[#U+1]={d(false,'URGENT: Dangerous mission'),function()b.open('underworld',3)end}
end
end,screens={underworld=dl},})
end
do
local b=q.V
local I,cb,D,s,O,H=q.math.fl,q.math.abs,q.math.min,q.math.max,q.math.round,q.math.clamp
local d=b.L
local o,S,ag,K,W=b.World,b.Civic,b.Know,b.Hero,b.Items
local j={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local u={list={},pending=nil,next=25,news=nil}b.Story,b.Events=j,u
local Q
local function E(am)return am and d(am[1],am[2])or''end
local function b5(l)return(l.d and(l.d.care+l.d.clean+l.d.safe)or 10)+(l.class or 1)*6+(l.now or 0)*2 end
local function bm(aa,d7)local cd,az
for x,F in ipairs(aa)do
local e=d7(o.Cities()[F],F)if e and(not az or e>az)then cd,az=F,e end
end
return cd
end
local function cJ(aa)return bm(aa,function(l)return l.class==1 and 100-b5(l)-(l.now or 0)*10 or nil end)end
local function bZ(aa)return bm(aa,function(l)return b5(l)end)end
local function d1(aa)return bm(aa,function(l)return l.class>=2 and 100-b5(l)or nil end)end
local function dN(aa)return bm(aa,function(l)return(l.now or 0)*10-(l.d and l.d.clean or 5)end)end
local function aq(h,dT,cB)local g=o.Cities()[h]local b6,b8=o.xy(g.cells[1])local B={}for F,l in ipairs(o.Cities())do
if F~=h and not l.ghost and(not l.roadNet or l.roadNet==g.roadNet)and(not cB or cB(l))then
local b7,b9=o.xy(l.cells[1])B[#B+1]={F,cb(b6-b7)+cb(b8-b9)}
end
end
table.sort(B,function(w,p)if w[2]==p[2]then return w[1]<p[1]end;return w[2]<p[2]end)local bb=B[D(dT or 1,#B)]return bb and bb[1]or h
end
local function aw(h,m)m.cid=h;j.mods[#j.mods+1]=m;return m end
local function M(b_,bH,aR,h,eh)local g=ag.addContact(d(b_,bH),aR,h,0);g.trust=eh;return g end
local function cD(ed,b_,bH)b.log(ed,d(b_,bH))end
local at={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=cJ,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
K.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=d1,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,h)a.cash,a.rations,a.noKin=16,3,true
aw(h,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(h);S.economy()end
W.ownedHome[h]={cond=2,upkeep=4,tenant=false,rentRate=20}K.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bZ,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;W.bag[15]=1;a.stats[6]=D(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bZ,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=D(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=dN,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,h)a.cash=40;a.traits.deaf=true;K.gainCraft(a,7,26)
M('Мастер Аким','Master Akim',d(false,'watchmaker, knows signs'),h,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,h)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=o.Cities()[h].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,h)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=D(10,a.stats[1]+1);a.tent=true;a.rations=3
M('Гриша Сиплый','Hoarse Gregory',d(false,'former cellmate'),h,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,h)a.cash,a.noKin=20,true
W.ownedHome[h]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=D(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,h)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=D(10,a.stats[1]+1),D(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,h)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
K.gainCraft(a,6,16);K.gainCraft(a,4,8)M('Боцман Рябой','Pockmarked Boatswain',d(false,'from your ship'),h,42)end},{id='outcast',story='will',native=true,pick=bZ,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,s(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=D(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=D(10,a.stats[6]+2);a.mood=60;K.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=s(3,a.edu or 1);K.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cJ,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,h)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
K.gainCraft(a,8,24)W.ownedHome[h]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=o.Cities()[h].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}j.ORIGINS=at
function j.originTitle(A)return E(at[A or j.origin].t)end
local a6={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}j.TRAITS=a6
function j.traitLines(a)local B={}for x,r in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[r]and a6[r]then B[#B+1]={E(a6[r][1]),E(a6[r][2])}end
end
return B
end
function j.trustGain(a,L)if a.traits and((a.traits.deaf and not W.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return s(1,I(L*0.6))end
return L
end
local function aj(h)return o.S(b.hero)==h end
local function R(a,L)
if a.cash<L then b.err=d(false,'Not enough money: ')..b.dollars(L);return false end
a.cash=a.cash-L;return true
end
local function bX(h)return W.ownedHome[h]end
local function as(a,e,en)return(a.weeksExp or 0)-(e.wk or 0)>=en end
local function y(a,L)a.stress=H((a.stress or 0)-L,0,100);a.mood=H((a.mood or 60)+L,0,100)end
local function P(h,L)if b.Politics then b.Politics.addFame(h,L)end end
local function bd()local b0=0
for x,aD in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aD.kind=='family'then b0=b0+aD.principal+aD.accruedInt end end
return b0
end
local ao={{{false,'Go on'}}}local aV={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(e,h)e.cid=aq(h,2)end,done=function(a,e)return aj(e.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,e)M('Савва','Savva',d(false,'baker'),e.cid,62);a.hasRec=true;y(a,10);e.n=1 end},{{false,'Ask to be taught a trade'},function(a,e)M('Савва','Savva',d(false,'baker'),e.cid,45);K.gainCraft(a,9,10);K.gainCraft(a,8,6);e.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,e)return b.elapsed-e.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,e)a.cash=a.cash+(e.n==1 and 70 or e.n==2 and 45 or 12);y(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=ao,aim={false,'Save $25: farm work or odd jobs'},start=function(e,h)e.home=h;e.cid=aq(h,1,function(l)return l.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,e)if not R(a,20)then return false end
aw(e.home,{clean=3,care=1,left=1,total=0});S.refresh();P(e.home,20);a.energy=s(5,a.energy-20);e.n=1;y(a,10)cD(d(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,e)return aj(e.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=ao,aim={false,'Rent a place and work four weeks'},done=function(a,e)return W.lease~=nil and as(a,e,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,e)M('Земляк Тихон','Tikhon from home',d(false,'followed you'),e.cid,58);y(a,12)end},{{false,'Send $15 home'},function(a,e)if not R(a,15)then return false end;P(e.home,15);y(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,e)a.energy=s(5,a.energy-25);P(e.home,8)end}},start=function(e,h)e.home=h;e.cid=h end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,e)local Y=bX(e.home);return as(a,e,3)or(Y and Y.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,e)if not R(a,15)then return false end;aw(e.home,{clean=4,econ=6,left=1,total=0});S.refresh();P(e.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,e)if not R(a,15)then return false end;aw(e.home,{care=4,econ=6,left=1,total=0});S.refresh();P(e.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,e)if not R(a,5)then return false end;aw(e.home,{safe=4,econ=6,left=1,total=0});S.refresh();P(e.home,12);a.stress=H(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,e)return b.elapsed-e.day>=150 and aj(e.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,e)P(e.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)y(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(e,h)e.cid=aq(h,1,function(l)return l.class>=2 or(l.now or 0)>0 end)end,done=function(a,e)return aj(e.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)K.gainCraft(a,7,14);K.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not R(a,10)then return false end
local F=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
W.bag[F]=1
cD(d(false,'Workshop'),'Вам сделали: '..W.def(F)[2]..'.','They made you: '..W.def(F)[3]..'.')
end},{{false,'People'},function(a,e)M('Вера из артели','Vera of the workshop',d(false,'elder'),e.cid,64);a.hasRec=true;y(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,e)return as(a,e,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local g=o.S(b.hero)or a.startCid;M('Ученик Мишка','Misha the pupil',d(false,'your pupil'),g,60);P(g,12);y(a,20)end},{{false,'Give him the address'},function(a)y(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=ao,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(e,h)e.cid=h end,done=function()return bd()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,e)for x,aD in ipairs(b.EduLaw.loans)do if aD.kind=='family'then aD.principal,aD.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d(false,'Carrying stolen goods'),70,14,3);b.err=d(false,'A patrol stopped you at the station. A trial is set.')else b.err=d(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)y(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return bd()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,e)y(a,30);M('Лазарь','Lazar',d(false,'former creditor'),e.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,e)e.n=1;a.stress=H(a.stress+8,0,100)end}},start=function(e,h)e.cid=aq(h,2)end,aim={false,'Travel to {c}'},done=function(a,e)return aj(e.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,e)M('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,58);y(a,12);e.n=2 end},{{false,'Say he died a hero'},function(a,e)M('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,48);a.stress=H(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,e)if not R(a,15)then return false end;M('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,52);y(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,e)return as(a,e,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;y(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not R(a,8)then return false end;a.traits.shell=nil;y(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=ao,start=function(e,h)e.cid=aq(h,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,e)return W.lease~=nil and as(a,e,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=H(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,e)return aj(e.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;y(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,e)M('Боцман Рябой','Pockmarked Boatswain',d(false,'cook at the Seagull'),e.cid,72);P(e.cid,25);a.cash=a.cash+20;y(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=ao,start=function(e,h)e.cid=h end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,e)return as(a,e,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,e)e.n=1;y(a,6)end},{{false,'Write a letter'},function(a,e)e.n=2 end},{{false,'Stay away'},function(a,e)e.n=3;a.stress=H(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,e)return b.elapsed-e.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;y(a,10)end},{{false,'Give the money to the hospital'},function(a,e)aw(e.cid,{care=3,left=1,total=0});S.refresh();P(e.cid,35);a.hasRec=true;y(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(e,h)e.cid=aq(h,2,function(l)return l.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,e)return aj(e.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,e)a.cash=a.cash+28;a.energy=s(5,a.energy-20);P(e.cid,8);e.n=1 end},
{{false,'Teach children to draw'},function(a,e)K.gainCraft(a,13,15);a.hasRec=true;e.n=2;y(a,8)end},{{false,'Buy the picture back · $30'},function(a,e)if not R(a,30)then return false end;e.n=3;y(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,e)return b.elapsed-e.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;P(o.S(b.hero)or a.startCid,20);y(a,10)end},
{{false,'Hang it in the local hospital'},function(a)P(o.S(b.hero)or a.startCid,35);y(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)y(a,6)end}},start=function(e,h)e.cid=h end,
aim={false,'Work 12 weeks'},done=function(a,e)return as(a,e,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,e)e.n=1;P(e.cid,25);a.traits.record=nil;K.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,e)e.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=s(0,a.mood-25)end},{{false,'Keep silent'},function(a,e)e.n=3;a.stress=H(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,e)a.traits.foreign,a.traits.record=nil,nil;a.home=e.cid;M('Пристав Ганс','Officer Hans',d(false,'plays chess'),e.cid,60);y(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;y(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=ao,start=function(e,h)e.home=h;e.cid=aq(h,1,function(l)return l.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return bd()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,e)a.cash=a.cash+60;e.n=1;P(e.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,e)e.n=2;a.energy=s(5,a.energy-15);P(e.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,e)e.n=3;y(a,6)end}},aim={false,'Pay the debt off'},done=function()return bd()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,e)M('Сашка с межи','Sasha from next door',d(false,'your pupil'),e.home,60);K.gainCraft(a,8,10);y(a,22)end},{{false,'Start a cooperative'},function(a,e)aw(e.home,{econ=8,care=1,left=1,total=0});S.refresh();P(e.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)y(a,8)end},{{false,'Put the notebook back'},function(a,e)e.n=1 end}},start=function(e,h)e.cid=h end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,e)return as(a,e,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)y(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,e)P(e.cid,12);y(a,25)end},{{false,'Only mine'},function(a)y(a,14);K.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)y(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(e,h)e.cid=h end,aim={false,'Work 4 weeks'},done=function(a,e)return as(a,e,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,e)a.cash=a.cash+30;e.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d(false,'Keeping stolen goods'),60,21,3);b.err=d(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=H(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,e)local g=M('Гриша Сиплый','Hoarse Gregory',d(false,'works honestly'),e.cid,70);g.role=d(false,'works honestly');a.energy=s(5,a.energy-15);e.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,e)a.traits.record=nil;y(a,e.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=ao,start=function(e,h)e.home=h;e.cid=h end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,e)local Y=bX(e.home);return not Y or Y.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,e)e.n=1;y(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,e)local Y=bX(e.home);return not Y or Y.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,e)y(a,25);if e.n==1 then M('Господин Н.','Mr N.',d(false,"your aunt's friend"),e.home,75);a.cash=a.cash+60 else M('Господин Н.','Mr N.',d(false,"your aunt's friend"),e.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=ao,start=function(e,h)e.cid=h end,aim={false,'Rent a place and find a job'},done=function(a)return W.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,e)if not R(a,10)then return false end;M('Мария с рынка','Maria from the market',d(false,'from home'),e.cid,66);y(a,12)end},
{{false,'Show her the way'},function(a,e)M('Мария с рынка','Maria from the market',d(false,'from home'),e.cid,35)end},{{false,'Walk past'},function(a)a.mood=s(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;y(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=ao,start=function(e,h)e.cid=aq(h,2);e.cid2=aq(e.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,e)return aj(e.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,e)if not R(a,10)then return false end;e.cid=e.cid2 end},
{{false,'Sort his files for a day'},function(a,e)a.energy=s(5,a.energy-35);K.gainCraft(a,11,4);e.cid=e.cid2 end},{{false,'Tell him about the postcard'},function(a,e)e.cid=e.cid2
if(a.stats[5]or 5)<6 then a.stress=H(a.stress+12,0,100);b.err=d(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,e)return aj(e.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,e)M('Сестра Нина','Sister Nina',d(false,'your sister'),e.cid,90);y(a,35)
a.noKin=nil;a.home=e.cid;W.syncHousing()b.err=d(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,e)M('Сестра Нина','Sister Nina',d(false,'your sister'),e.cid,85);y(a,25);a.cash=a.cash+25 end}}}},
}local function bL(am)local e=j.s or{}local l=o.Cities()[e.cid or 0]return(E(am):gsub('{c}',l and o.title(l)or'?'):gsub('{n}',tostring(e.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function j.def()return j.s and aV[j.s.id]end
function j.chapter()local t=j.def();return t and t[j.s.ch]end
function j.whyTown(h,aO)local B=''for x,m in ipairs(j.mods)do
if m.cid==h and(m[aO]or 0)~=0 then
B=B..(m[aO]<0 and d(false,' The town has not recovered from the disaster yet.')or d(false,' What you did helped too.'))
end
end
for x,n in ipairs(u.here(h))do
if(Q[n.k][aO]or 0)~=0 then B=B..' '..E(Q[n.k].t)..'.'end
end
return B
end
function j.start(F,h)if not aV[F]then j.s=nil;return end
j.s={id=F,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if aV[F][1].start then aV[F][1].start(j.s,h)end
j.pending=true
end
function j.check()local e,a=j.s,b.person
if b.jailed and b.jailed()then return false end
if not e or e.ended or e.off or e.pend or not a or not a.alive then return false end
local g=j.chapter()
if not g or not g.done or not g.done(a,e)then return false end
e.ch=e.ch+1;e.pend=true;j.pending=true
b.dirty=true
return true
end
function j.choose(r)local e,a,g=j.s,b.person,j.chapter()if not e or not e.pend or not g then j.pending=false;return end
local C=g.o[r]
return q.tx(function()if C[2]and C[2](a,e)==false then return false end
e.pend=false;j.pending=false
e.day,e.wk=b.elapsed or 0,a.weeksExp or 0
b.log(E(j.def().t),E(C[1])..'.')if not g.done then
e.ended=true
b.log(E(j.def().t),d(false,'The story is over.'))
end
return true
end)end
function j.aimText()local e,g=j.s,j.chapter()if not e or not g then return nil end
if e.ended then return d(false,'The story is over.')end
if e.pend then return d(false,'Waits for your decision')end
return bL(g.aim)
end
local function dv()local L=0;for x,g in ipairs(ag.contacts)do if(g.trust or 0)>=55 then L=L+1 end end;return L end
local a5={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local p=0;for x,bb in ipairs(W.allProps())do p=s(p,bb[2].cond)end;return p,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return s(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local p=0;for x,am in pairs(a.crafts or{})do p=s(p,am)end;return p,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return dv(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#ag.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local p=0;for x,c in ipairs(b.Biz and b.Biz.firms or{})do if not c.illegal then p=s(p,c.level or 1)end end;return p,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}j.GOALS=a5
function j.goalTitle()local ab=a5[j.goal];return ab and E(ab[1])or nil end
function j.goalProgress(A)local ab=a5[A or j.goal];if not ab then return 0,1 end;return ab[3](b.person)end
local function c3(a,z)if j.goal==0 or j.goalDone then return end
local w,p=j.goalProgress()if w>=p then
j.goalDone=true
y(a,25)local al=d(false,'Life goal reached: ')..j.goalTitle()..'!'b.log(d(false,'Goal'),al)if z then z.stopReason=al end
end
end
function j.epitaphLine()
local B={}if j.goal>0 then B[#B+1]=d(false,'Goal "')..j.goalTitle()..(j.goalDone and d(false,'" reached')or d(false,'" remained a dream'))end
if j.s and j.s.ended then B[#B+1]=d(false,'story "')..E(j.def().t)..d(false,'" lived to the end')end
return#B>0 and(table.concat(B,', ')..'.')or nil
end
local function cq(h)local Z=b.Jobs and b.Jobs.current;return Z and Z.cid==h and Z or nil end
local function aT(h,L)for x,g in ipairs(ag.contacts)do if g.cid==h then g.trust=H((g.trust or 20)+L,0,100)end end end
local ca={{false,'I see'}}Q={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not R(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,n)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;K.gainCraft(a,12,6);aT(n.cid,8);P(n.cid,10);if b.rollHero(100)<=30 then a.illness=s(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not R(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,n)local Z=cq(n.cid);aT(n.cid,10)if Z then Z.shiftsDone=0;if b.rollHero(100)<=60 and(Z.raises or 0)<3 then Z.basePay=(Z.basePay or Z.weeklyPay)+3;Z.raises=(Z.raises or 0)+1;Z.weeklyPay=b.Jobs.effectivePay(a,Z.basePay,Z.craftId);b.err=d(false,'The boss gave in: +$3 a week.')else b.err=d(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,n)a.cash=a.cash+8;a.energy=s(0,a.energy-15);aT(n.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=H((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;K.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,n)if not R(a,4)then return false end;y(a,18);aT(n.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;K.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,n)if a.energy<26 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-22;aT(n.cid,8);P(n.cid,12);n.left=s(1,n.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={ca}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={ca}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if K.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if K.age(a)>50 then b.err=d(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,n)if not R(a,5)then return false end;aT(n.cid,6);P(n.cid,6)end}}},
}u.KINDS=Q
local function ax(n,h)if n.cid==h then return true end
local l=o.Cities()[h or 0]return n.co~=nil and l~=nil and l.country==n.co
end
local function cF(h,aO,cW)local v=cW or 0
for x,n in ipairs(u.list)do
local r=Q[n.k]
if r and r[aO]and ax(n,h)then v=v+r[aO]end
end
return v
end
function u.illnessRisk(h)return h and cF(h,'ill')or 0 end
function u.foodExtra()local h=o.S(b.hero);return h and D(2,cF(h,'food'))or 0 end
function u.priceMult(l,dC)
local m=1
for x,n in ipairs(u.list)do
if ax(n,l.id or 0)then
local r=Q[n.k]if r.price then m=m*r.price end
if r.food and dC==1 then m=m*1.5 end
end
end
return m
end
function u.bizMult(c)local m=1
for x,n in ipairs(u.list)do if Q[n.k].biz and ax(n,c.cid)then m=m*Q[n.k].biz end end
return m
end
function u.here(h)local B={}for x,n in ipairs(u.list)do if ax(n,h)then B[#B+1]=n end end
return B
end
function u.title(n)return E(Q[n.k].t)end
function u.effect(n)return E(Q[n.k].e)end
local function c4(l,t)
local h,aM=l.id or 0,0
local w={care=0,clean=0,safe=0}for x,m in ipairs(j.mods)do
if m.cid==h then
local r=(m.total or 0)==0 and 1 or s(0,m.left)/m.total
for v in pairs(w)do w[v]=w[v]+(m[v]or 0)*r end
aM=aM+(m.econ or 0)*r
end
end
for x,n in ipairs(u.list)do
if ax(n,h)then
local r=Q[n.k]for v in pairs(w)do w[v]=w[v]+(r[v]or 0)end
aM=aM+(r.econ or 0)end
end
for v,am in pairs(w)do if am~=0 then t[v]=H(O((t[v]or 5)+am),1,10)end end
l.econMod=aM~=0 and O(aM)or nil
end
function u.spawn(_,h)
local r=Q[_]local l=o.Cities()[h]local n={k=_,cid=not r.land and h or nil,co=r.land and l.country or nil,left=r.weeks}u.list[#u.list+1]=n
if _=='war'and b.Past then b.Past.warStart(n)end
local dQ=not(b.jailed and b.jailed())and(o.S(b.hero)==h or(r.land and o.C(b.hero)==l.country))
local cL=r.land and o.title(o.Countries()[l.country])or o.title(l)b.log(d(false,'Event'),E(r.t)..' · '..cL..'.')u.news=E(r.t)..': '..cL
if dQ then u.pending=n;n.seen=h end
S.refresh()return n
end
local function d6()
local h=o.S(b.hero)local ba=o.Cities()if not h or ba[h].ghost or b.rollHero(100)<=30 then
for x=1,12 do local v=b.rollHero(#ba);if not ba[v].ghost then h=v;break end end
end
if not h then return end
local l=ba[h]local ac={'epidemic','building','fair','fair','harvest'}
if cq(h)and l.class>=2 then ac[#ac+1]='strike';ac[#ac+1]='strike'end
local cK=false
for t=1,6 do local cv=o.near(l.cells[1],t);if cv and o.W(cv)~=nil then cK=true end end
if cK then ac[#ac+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(l.country,12)then ac={'war'}end
if#ac>1 and b.rollHero(4)==1 then ac[#ac+1]='crisis';ac[#ac+1]='boom'end
for x=1,4 do
local _=ac[b.rollHero(#ac)]local cg=_==u.last
for x,n in ipairs(u.list)do if ax(n,h)and(n.k==_ or(Q[_].land and Q[n.k].land))then cg=true end end
if not cg then u.last=_;u.spawn(_,h);return end
end
end
local function em(a,z)local a9=false
for A=#u.list,1,-1 do
local n=u.list[A]n.left=n.left-1
if n.left<=0 then
table.remove(u.list,A);a9=true
if n.k=='war'and b.Past then b.Past.warEnd(n)end
if ax(n,o.S(b.hero))then b.log(d(false,'Event'),E(Q[n.k].t)..d(false,': it is over.'))end
end
end
for A=#j.mods,1,-1 do
local m=j.mods[A]if(m.total or 0)>0 then
m.left=m.left-1
if m.left%8==0 then a9=true end
if m.left<=0 then table.remove(j.mods,A);a9=true end
end
end
if a9 then S.refresh()end
if a.alive and(b.elapsed or 0)>=u.next and not u.pending and not b.noEvents then
u.next=(b.elapsed or 0)+18+b.rollHero(24)d6()if u.pending and z then z.stopReason=E(Q[u.pending.k].t)..'.'end
end
c3(a,z)end
function j.pickTown(aa)local C=at[b.originPick or 1]if not C then return nil end
if C.native and not C.pick then return aa[b.rollHero(#aa)],true end
if C.foreign then
local cm=b.person and b.person.home
for x=1,20 do
local g=aa[b.rollHero(#aa)]
if not cm or o.Cities()[g].country~=(o.Cities()[cm]or{}).country then return g,false end
end
end
return C.pick and C.pick(aa)or nil,C.native
end
function j.begin(a,h)local C=at[b.originPick or 1]or at[1]j.origin=b.originPick or 1
if C.foreign and a.home==h then
for F,l in ipairs(o.Cities())do if not l.ghost and l.country~=o.Cities()[h].country then a.home=F;break end end
end
if b.Past then b.Past.compose(a,h,C.id)end
if C.go then C.go(a,h)end
if b.Past and b.Past.noDad(C.id)then a.noDad=true end
W.syncHousing()if#j.mods>0 then S.refresh()end
local bt=K.age(a)local d9=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[C.id]and a.startCid==a.home
if d9 then b.Jobs.begin(a,h,(bt<20 and 45 or bt<25 and 70 or bt<62 and 90 or 45)-(C.id~='plain'and 25 or 0))end
if not b.noStory then j.start(C.story,h)end
end
local function dj()b.header(d(false,'Fate'))b.text(16,66,d(false,'How does this life begin? Tap a line.'),448,18)local w,p=b.pager(662,#at,7)for r=w,p do
local C=at[r]local k=96+(r-w)*80
local bl=(b.originPick or 1)==r
b.card(8,k,464,74,function()b.originPick=r end)if bl then b.box(11,k+3,458,68);b.box(12,k+4,456,66)end
b.bold(20,k+10,(bl and'● 'or'')..E(C.t),440,21)b.text(20,k+42,E(C.d),440,17)end
b.btn(8,722,148,66,d(false,'Back'),b.back)
b.btn(164,722,308,66,d(false,'Start this life'),function()q.mods.ui_shell.startLife()end)end
local function dk()local e,g=j.s,j.chapter()if not e or not e.pend or not g then j.pending=false;b.screen=o.S(b.hero)and'place'or'map';return end
b.header(E(j.def().t),d(false,'chapter ')..e.ch..d(false,' of ')..#j.def())local k=92
if e.ch==1 and b.Past then
local x,a4=b.Past.ruinText(e.home or e.cid)if a4 then k=b.wrap(a4,k,444,28)+14 end
end
k=b.wrap(bL(g.x),k,444,30)+24
for r,C in ipairs(g.o)do
b.btn(8,k,464,68,E(C[1]),function()if j.choose(r)then b.screen=o.S(b.hero)and'place'or'map'end
end)k=k+78
end
if not(e.ch==1 and#g.o==1)and g.done then
b.btn(8,k+10,464,54,d(false,'Put the story aside'),function()e.off=true;j.pending=false;b.screen=o.S(b.hero)and'place'or'map'end)
elseif e.ch==1 then
b.btn(8,k+10,464,54,d(false,'Live without a story'),function()e.off=true;j.pending=false;e.pend=false;b.screen=o.S(b.hero)and'place'or'map'end)end
end
local function dh()local a=b.person
local e,g=j.s,j.chapter()
b.header(d(false,'Story and goal'),j.originTitle())local k=76
if e and g then
b.bold(16,k,E(j.def().t),448,22)k=b.wrap(bL(g.x),k+32,444,23,7)+6
if not e.pend then
b.line(14,k,466,k)k=b.wrap(d(false,'Now: ')..j.aimText(),k+8,444,26)+8
end
if e.off then
b.btn(8,k,464,56,d(false,'Return to the story'),function()e.off=false;if e.pend then j.pending=true;b.screen='story'end end)k=k+64
elseif not e.ended then
local bv=e.cid and not aj(e.cid)and g.aim and E(g.aim):find('{c}',1,true)
if bv then
b.btn(8,k,228,56,d(false,'Show on the map'),function()b.sel=o.cityHex(e.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bv and 244 or 8,k,bv and 228 or 464,56,d(false,'Put it aside'),function()e.off=true end)
k=k+64
end
end
for x,cG in ipairs(j.traitLines(a))do
if k<520 then
b.bold(16,k+4,cG[1],448,19)k=b.wrap(cG[2],k+30,444,22)+6
end
end
if j.goal>0 then
local w,p=j.goalProgress()b.bold(16,k+8,d(false,'Life goal: ')..j.goalTitle()..(j.goalDone and d(false,' · reached')or''),448,20)
b.box(16,k+40,330,18)b.ink(18,k+42,I(326*H(w/p,0,1)),14)b.text(354,k+38,b.num(I(w))..' / '..b.num(p),110,18)k=k+68
end
b.btn(8,D(620,k+6),464,56,j.goal>0 and d(false,'Change the goal')or d(false,'Choose a life goal'),b.go('goals'))
b.bottom(b.go('deals'))end
local function di()b.header(d(false,'Life goal'),d(false,'It is remembered at the end'))for A,ab in ipairs(a5)do
local k=70+(A-1)*61
local w,p=j.goalProgress(A)b.card(8,k,464,57,function()j.goal,j.goalDone=A,false;b.dirty=true;b.screen='fate'end)
if j.goal==A then b.box(11,k+3,458,51)end
b.bold(20,k+7,E(ab[1]),320,20)b.text(20,k+32,E(ab[2]),320,17)b.text(346,k+18,b.num(I(w))..' / '..b.num(p),118,18,true)end
b.bottom(b.go('fate'))end
local function dm()local n=u.pending
if not n then b.screen=o.S(b.hero)and'place'or'map';return end
local r=Q[n.k]local h=n.cid or n.seen or o.S(b.hero)or 1
local l=o.Cities()[h]b.header(E(r.t),n.co and o.title(o.Countries()[n.co])or o.title(l))local k=b.wrap((E(r.x):gsub('{c}',o.title(l))),92,444,30)+14
b.line(14,k,466,k)k=b.wrap(E(r.e),k+12,444,26)+20
for x,C in ipairs(r.o)do
b.btn(8,k,464,68,E(C[1]),function()local bF=q.tx(function()if C[2]and C[2](b.person,{cid=h,left=n.left})==false then return false end
u.pending=nil
return true
end)if bF then
local ad=b.Week and b.Week.lastReport
b.screen=ad and not ad.seen and'week_report'or(o.S(b.hero)and'place'or'map')
end
end)k=k+78
end
end
local function cC()j.s,j.pending,j.goal,j.goalDone,j.mods,j.origin=nil,false,0,false,{},1
u.list,u.pending,u.next,u.news,u.last={},nil,25,nil,nil
end
q.reg('story',{pickTown=j.pickTown,
begin=j.begin,city_mod=c4,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=H((a.stress or 0)+2,0,100)end
j.check()end,week_end=em,reset=cC,extra=function()return{o=j.origin,s=j.s,g=j.goal,gd=j.goalDone,m=j.mods,e=u.list,n=u.next,w=u.news,l=u.last,p=u.pending and u.pending.k,ps=u.pending and u.pending.seen}
end,setExtra=function(v)cC()j.origin,j.s,j.goal,j.goalDone=v.o or 1,v.s,v.g or 0,v.gd or false
j.mods,u.list,u.next,u.news,u.last=v.m or{},v.e or{},v.n or(b.elapsed or 0)+25,v.w,v.l
if not at[j.origin]then j.origin=1 end
if j.s and not aV[j.s.id]then j.s=nil end
for A=#u.list,1,-1 do if not Q[u.list[A].k]then table.remove(u.list,A)end end
for x,n in ipairs(u.list)do if n.k==v.p then u.pending=n;n.seen=v.ps end end
j.pending=(j.s and j.s.pend and not j.s.off)or false
end,deal_cards=function(U)local e=j.s
if e and not e.ended and not e.off then
U[#U+1]={E(j.def().t)..': '..j.aimText(),function()b.screen=e.pend and'story'or'fate'end}end
if j.goal>0 then
local w,p=j.goalProgress()U[#U+1]={d(false,'Goal: ')..j.goalTitle()..' · '..(j.goalDone and d(false,'reached')or(b.num(I(w))..' / '..b.num(p))),b.go('fate')}
else
U[#U+1]={d(false,'No life goal chosen'),b.go('goals')}end
for x,n in ipairs(u.here(o.S(b.hero)or 0))do
U[#U+1]={E(Q[n.k].t)..d(false,': ')..n.left..d(false,' wk left'),function()b.err=E(Q[n.k].e)end}
end
end,screens={origin=dj,story=dk,fate=dh,goals=di,world_event=dm},})
end
