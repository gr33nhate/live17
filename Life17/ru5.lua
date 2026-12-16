local s=L17
do
local b=s.V
local I,D,r,F,K=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local d,aG,aN=b.L,b.esc,b.unesc
local o,V=b.World,b.Civic
local P={{1,'Ğ Ñ‹Ğ½Ğ¾Ñ‡Ğ½Ñ‹Ğ¹ Ğ»Ğ°Ñ€Ñ‘Ğº','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'ĞœĞ°Ğ³Ğ°Ğ·Ğ¸Ğ½','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'ĞœĞ°ÑÑ‚ĞµÑ€ÑĞºĞ°Ñ','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Ğ¤Ğ°Ğ±Ñ€Ğ¸ĞºĞ°','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'ĞŸÑ€Ğ¾Ğ¼Ñ‹ÑˆĞ»ĞµĞ½Ğ½Ñ‹Ğ¹ Ğ·Ğ°Ğ²Ğ¾Ğ´','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'ĞŸĞ¾Ğ´Ğ¿Ğ¾Ğ»ÑŒĞ½Ñ‹Ğ¹ Ñ‚Ğ¾Ñ‚Ğ°Ğ»Ğ¸Ğ·Ğ°Ñ‚Ğ¾Ñ€','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ğ Ğ¾ÑÑ‚Ğ¾Ğ²Ñ‰Ğ¸Ñ‡ĞµÑĞºĞ°Ñ ĞºĞ°ÑÑĞ°','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'ĞŸĞ¾Ğ´Ğ¿Ğ¾Ğ»ÑŒĞ½Ñ‹Ğ¹ Ñ†ĞµÑ…','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Ğ£Ğ½Ğ¸Ğ²ĞµÑ€Ğ¼Ğ°Ğ³','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local ba={1,1,2,10,40,1,1,2,10}local bz={{1,'ĞœĞµÑ‚Ğ°Ğ»Ğ»Ğ¾Ğ¾Ğ±Ñ€Ğ°Ğ±Ğ¾Ñ‚ĞºĞ°','Metalworks','Ğ§ÑƒĞ³ÑƒĞ½, Ğ¿Ñ€Ğ¾ĞºĞ°Ñ‚ Ğ¸ Ğ¼ĞµĞ´ÑŒ','Cast iron, steel & copper',{'ĞšĞ°ÑÑ‚Ñ€ÑĞ»Ğ¸ Ğ¸ Ğ¿Ğ¾ÑÑƒĞ´Ğ°','ĞÑ‚Ğ¾Ğ¿Ğ¸Ñ‚ĞµĞ»ÑŒĞ½Ñ‹Ğµ Ğ±Ğ°Ñ‚Ğ°Ñ€ĞµĞ¸','Ğ˜Ğ½ÑÑ‚Ñ€ÑƒĞ¼ĞµĞ½Ñ‚ Ğ¸ ÑÑ‚Ğ°Ğ½ĞºĞ¸'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Ğ¢ĞµĞºÑÑ‚Ğ¸Ğ»ÑŒ Ğ¸ ĞºĞ¾Ğ¶Ğ°','Textiles & Leather','Ğ¥Ğ»Ğ¾Ğ¿Ğ¾Ğº, ÑˆĞµÑ€ÑÑ‚ÑŒ Ğ¸ ĞºĞ¾Ğ¶Ğ°','Cotton, wool & hides',{'ĞŸĞ¾ÑÑ‚ĞµĞ»ÑŒĞ½Ğ¾Ğµ Ğ±ĞµĞ»ÑŒÑ‘','Ğ’ĞµÑ€Ñ…Ğ½ÑÑ Ğ¾Ğ´ĞµĞ¶Ğ´Ğ°','ĞšĞ¾Ğ¶Ğ°Ğ½Ğ°Ñ Ğ¾Ğ±ÑƒĞ²ÑŒ Ğ¸ ÑÑƒĞ¼ĞºĞ¸'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Ğ”ĞµÑ€ĞµĞ²Ğ¾ Ğ¸ Ğ¼ĞµĞ±ĞµĞ»ÑŒ','Wood & Paper','ĞšÑ€ÑƒĞ³Ğ»Ñ‹Ğ¹ Ğ»ĞµÑ Ğ¸ Ğ´Ğ¾ÑĞºĞ¸','Timber & planks',{'Ğ¢Ğ°Ñ€Ğ° Ğ¸ Ğ´Ğ¾ÑĞºĞ¸','Ğ”Ğ¾Ğ¼Ğ°ÑˆĞ½ÑÑ Ğ¼ĞµĞ±ĞµĞ»ÑŒ','Ğ‘ÑƒĞ¼Ğ°Ğ³Ğ° Ğ¸ Ğ¾Ñ‚Ğ´ĞµĞ»ĞºĞ°'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'ĞŸĞ¸Ñ‰ĞµĞ²Ğ¾Ğ¹ ĞºĞ¾Ğ¼Ğ±Ğ¸Ğ½Ğ°Ñ‚','Food Processing','Ğ—ĞµÑ€Ğ½Ğ¾, Ñ€Ñ‹Ğ±Ğ° Ğ¸ Ğ¼ÑÑĞ¾','Grain, fish & meat',{'ĞœÑƒĞºĞ°, Ñ…Ğ»ĞµĞ± Ğ¸ ĞºÑ€ÑƒĞ¿Ñ‹','ĞšĞ¾Ğ½ÑĞµÑ€Ğ²Ñ‹ Ğ¸ ĞºĞ¾Ğ»Ğ±Ğ°ÑÑ‹','ĞšĞ¾Ğ½Ğ´Ğ¸Ñ‚ĞµÑ€ÑĞºĞ°Ñ Ğ¸ Ğ½Ğ°Ğ¿Ğ¸Ñ‚ĞºĞ¸'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Ğ­Ğ»ĞµĞºÑ‚Ñ€Ğ¾Ñ‚ĞµÑ…Ğ½Ğ¸ĞºĞ° Ğ¸ Ğ°Ğ²Ñ‚Ğ¾','Electrics & Auto','Ğ¡Ğ²Ğ¸Ğ½ĞµÑ†, ĞºĞ°Ğ±ĞµĞ»ÑŒ Ğ¸ Ñ€ĞµĞ·Ğ¸Ğ½Ğ°','Lead, cable & rubber',{'ĞĞºĞºÑƒĞ¼ÑƒĞ»ÑÑ‚Ğ¾Ñ€Ñ‹ Ğ¸ Ğ±Ğ°Ñ‚Ğ°Ñ€ĞµĞ¸','ĞŸÑ€Ğ¸Ğ±Ğ¾Ñ€Ñ‹ Ğ¸ Ğ½Ğ°ÑĞ¾ÑÑ‹','ĞĞ²Ñ‚Ğ¾Ğ·Ğ°Ğ¿Ñ‡Ğ°ÑÑ‚Ğ¸ Ğ¸ Ğ¼Ğ¾Ñ‚Ğ¾Ñ€Ñ‹'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local cY={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local aq={{1,'ĞœĞ»Ğ°Ğ´ÑˆĞ¸Ğ¹ ÑƒĞ¿Ñ€Ğ°Ğ²Ğ»ÑÑÑ‰Ğ¸Ğ¹','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'ĞĞ°Ñ‡Ğ°Ğ»ÑŒĞ½Ğ¸Ğº Ğ¿Ñ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ°','Operations manager',64,44,0.96,1.08,3,0.50},{3,'ĞšĞ¾Ğ¼Ğ¼ĞµÑ€Ñ‡ĞµÑĞºĞ¸Ğ¹ Ğ´Ğ¸Ñ€ĞµĞºÑ‚Ğ¾Ñ€','Executive director',92,76,0.85,1.22,5,0.25},
}local c_={'Ğ”ĞµĞ¼Ğ¿Ğ¸Ğ½Ğ³ (ÑĞ±Ñ‹Ñ‚+)','Ğ Ñ‹Ğ½Ğ¾Ñ‡Ğ½Ğ°Ñ Ñ†ĞµĞ½Ğ°','ĞŸÑ€ĞµĞ¼Ğ¸ÑƒĞ¼ (Ğ¼Ğ°Ñ€Ğ¶Ğ°+)'}local cZ={}local g={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=P,SIZE=ba,
}function g.size(c)return ba[c.fmt]or 1 end
function g.start(cu)local q=P[cu]local B=q[5]*q[6]*q[7]*(cu==9 and 4 or 1)+q[12]*34+20
local e=B>=10000 and 1000 or B>=1000 and 100 or 10
return F(B/e)*e
end
function g.debtLimit(c)return c.illegal and 55 or r(55,F(g.start(c.fmt)*0.4))end
function g.retail(c)return c.fmt<=2 or c.fmt==9 end
local function ax(c)return b.Plant and b.Plant.has(c)end
function g.branchDef(H)return bz[H or 1]or bz[1]end
function g.branchName(H)local p=g.branchDef(H);return d(p[2],p[3])end
function g.rawName(H)local p=g.branchDef(H);return d(p[4],p[5])end
function g.activeProductsLine(c)if c.illegal then return d('Ğ¢f]PÌE')end
if ax(c)then return b.Plant.line(c)end
local p=g.branchDef(c.prof or 1)local X=b.ru and p[6]or p[7]local ex=K(c.level or 1,1,3)local C={}for y=1,ex do C[#C+1]=X[y]end
return table.concat(C,' + ')end
function g.nextWorkshopProduct(c)local p=g.branchDef(c.prof or 1)local X=b.ru and p[6]or p[7]local d5=(c.level or 1)+1
return X[d5]or d('ĞœNUXù JU')end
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
if H==1 and o.oreAt(aa)then return true,d('ĞœR+ Ç[/Q')end
if H==2 and(o.B(aa)==3 or o.farmAt(aa))then return true,d('ĞœRËZÕÖL W')end
if H==3 and o.B(aa)==1 then return true,d('ĞœR+ yM')end
if H==4 and(o.farmAt(aa)or o.B(aa)==2)then return true,d('ĞœRËZÑ„N')end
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
function g.supplyBase(c)local q=P[c.fmt]or P[1]if c.illegal then return c.unitCost,c.delivery,d('Ğ¢fZM+')end
if(c.supplyMode or 0)==0 then return c.unitCost,c.delivery,d('Ğ‘ ')end
local bn=(c.mgrTier and aq[c.mgrTier])and aq[c.mgrTier][6]or 1.0
local ah=g.scanSupplyChain(c.cid,c.prof or 1)if c.supplyMode==1 then
if ah.localOk then
return r(1,F(q[7]*0.75*bn*10)/10),0,d('Ğœ Á (-25%)')else
return r(1,F(q[7]*1.12*bn*10)/10),c.delivery,d('Àÿ (+12%)')end
else
if ah.neighborCid then
local bo=o.Cities()[ah.neighborCid]
local dJ=b.Transit and#b.Transit.vehicles>0
local dl=dJ and r(2,F(ah.neighborDist*0.6*ba[c.fmt]))or r(5,F(ah.neighborDist*1.3*ba[c.fmt]))return r(1,F(q[7]*0.72*bn*10)/10),dl,d('Ã]L F')..o.title(bo)
else
return r(1,F(q[7]*1.08*bn*10)/10),c.delivery,d('ş ')end
end
end
function g.hasFirmIn(i)for x,c in ipairs(g.firms)do if c.cid==i and c.cond>0 then return true end end
return false
end
function g.raidRiskPct(c)if not c or not c.illegal or c.conserved or c.cond<=0 then return 0 end
return(b.Ward.raid(c))end
function g.listManagerCandidates(i,c)local a0=(c and g.size(c)or 1)^0.6
local C={}for bv=1,3 do
local a5=aq[bv]local aI=V.mayor({originId=i*19+bv*11})C[bv]={tier=bv,name=aI,role=d(a5[2],a5[3]),exp=a5[4],salary=F(a5[5]*a0),maxShops=a5[8],
}end
return C
end
function g.hireManager(c,aE)if not c then return false end
return s.tx(function()if not aE then
c.hasManager=false;c.mgrTier=0;c.mgrName='';c.mgrPay=0
else
c.hasManager=true;c.mgrTier=aE.tier;c.mgrName=aE.name;c.mgrPay=aE.salary
b.log(d('ı'),d('õ û'..c.name..'ü  öÿ '..aE.name..' ( '..aE.exp..', $'..aE.salary..'/).'))end
return true
end)end
function g.openNew(i,_,dM,dk,dD,bF)
local a=b.person;local l=o.Cities()[i];local q=P[_]if not a or not l or l.ghost or not q then return false,d('ø')end
local cx=dM or 0
local b9=q[4]+cx
if a.cash<b9 then return false,d('ø ')..b.dollars(b9)end
local dc=o.Countries()[l.country].rate or 5
local bU=q[13]and not dD
local H=bF or g.chosenBranch or 1
return s.tx(function()a.cash=a.cash-b9
local J=g.nextId;g.nextId=g.nextId+1
local ah=g.scanSupplyChain(i,H)
local c8=bF==nil and 0 or((not ah.localOk and ah.neighborCid)and 2 or 1)local aI=dk or((bU or _==9 or _<=2)and d(q[2],q[3])or(d(q[2],q[3])..' Â· '..g.branchName(H)))local c={id=J,cid=i,fmt=_,prof=H,name=aI,cash=cx,stock=0,
unitCost=q[7],sellPrice=q[8],priceMode=2,supplyMode=c8,rent=q[9],delivery=q[10],upkeep=q[11],taxPct=bU and 0 or K(F(dc*0.25),3,12),workers=bF==nil and q[12]or r(1,q[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=g.start(_),conserved=false,cond=9,level=1,illegal=bU,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}g.firms[#g.firms+1]=c
g.selIdx=#g.firms
if b.log then b.log(d('ş'),d('ú: '..aI..'  . '..o.title(l)..'.'))end
return true,c
end)end
function g.acquireExisting(i,t,aX,c5)local a=b.person;local l=o.Cities()[i]if not a or not l or l.ghost or not l.business or not l.business[t]then return false,d('úÑŠDhRf')end
for x,bN in ipairs(g.firms)do
if bN.cid==i and bN.acqK==t and bN.acqU==aX then return false,d('Ğ£äè+yoA')end
end
local x,x,x,cq,dh=V.company(l,t,aX)local _=t==13 and 5 or 2
local q=P[_]local bB=c5 or F(q[4]*(dh and 0.55 or 1.15)*r(2,cq)/8)if a.cash<bB then return false,d('ÃEf+ ù+w')..b.dollars(bB)end
local cs=(t==13 and l.items and cY[l.items[1]])or g.chosenBranch or 1
return s.tx(function()a.cash=a.cash-bB
local J=g.nextId;g.nextId=g.nextId+1
local aI=t==13 and(d('Ğ— û')..o.product(l,1)..'Â»')or select(2,V.shopProfile(l,aX))
local c={id=J,cid=i,fmt=_,prof=cs,name=aI,cash=g.start(_),stock=F(q[5]*q[6]*0.3),unitCost=q[7],sellPrice=q[8],priceMode=2,supplyMode=1,rent=0,delivery=q[10],upkeep=q[11],taxPct=5,workers=q[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=g.start(_),conserved=false,cond=r(3,cq),level=1,illegal=false,acqK=t,acqU=aX,lastSales=0,lastProfit=0,lastEvent='',}g.firms[#g.firms+1]=c
g.selIdx=#g.firms
if b.Town then b.Town.touch();b.Town.settle(i)end
if b.log then b.log(d('sÕMKY'),d('ı û'..aI..'ü (: '..g.branchName(cs)..').'))end
return true,c
end)end
function g.upgradeCost(c)local q=P[c.fmt]or P[1]return F(q[4]*0.60*(c.level or 1))
end
function g.upgradeFirm(c)local a=b.person
if not c or c.cond<=0 then return false,d('Àh&ÏZXÖG')end
if(c.level or 1)>=5 then return false,d('õZùL JUiäŞÖ (Ğ£.5)!')end
local U=g.upgradeCost(c)
if a.cash<U then return false,d('øTAêÍ=Z')..b.dollars(U)end
local d2=g.nextWorkshopProduct(c)return s.tx(function()a.cash=a.cash-U
if ax(c)then b.Plant.grow(c)else c.level=(c.level or 1)+1 end
c.cond=D(10,(c.cond or 8)+2)
c.lastEvent=(c.level<=3 and not c.illegal)and d('ú Ğ¦ â„–'..c.level..': '..d2..'!')or d('Ğ  ÿ (Ğ£.'..c.level..')!')if b.log then b.log(d('Ğ '),c.name..' â€” '..c.lastEvent)end
return true
end)end
function g.liquidationValue(c)if not c then return 0 end
local q=P[c.fmt]or P[1]local dA=F(q[4]*(1+((c.level or 1)-1)*0.4)*(r(0,c.cond)/10.0)*0.55)local en=F((c.stock or 0)*(c.unitCost or 2)*0.8)return r(0,(c.cash or 0)+en+dA)
end
function g.closeAndSellFirm(bk)local c=g.firms[bk];local a=b.person
if not c or not a then return false end
local az=g.liquidationValue(c)return s.tx(function()a.cash=a.cash+az
if b.Under and b.Under.bookie and b.Under.bookie.cid==c.cid and c.fmt==6 then
b.Under.bookie=nil
end
if b.log then b.log(d('ÀE[óKY'),d('Ğ—   û'..c.name..'ü ( +$'..az..').'))end
table.remove(g.firms,bk)g.selIdx=K(g.selIdx,1,r(1,#g.firms))
return true,az
end)end
function g.transferCash(c,aF)local a=b.person
if not c or not a or aF==0 then return false end
if aF>0 and a.cash<aF then return false,d('øZ@*QKfAêÍ=')end
if aF<0 and c.cash<(-aF)then return false,d('õòKYjfZÑGC')end
return s.tx(function()a.cash=a.cash-aF
c.cash=c.cash+aF
return true
end)end
function g.buyBatch(c,b4)
if not c or c.cond<=0 or b4<=0 then return false end
local aY=(c.supplyMode or 0)==0 and c.unitCost or select(1,g.effectiveSupplyCosts(c))local U=F(b4*aY)if c.cash<U then return false,d('øTAòZ')..b.dollars(U)end
return s.tx(function()c.cash=c.cash-U
c.unitCost=aY
c.stock=(c.stock or 0)+b4
return true
end)end
function g.payFrom(c,aC)local a=b.person
local w=K(c.cash,0,aC);c.cash=c.cash-w;aC=aC-w
local p=K(a.cash,0,aC);a.cash=a.cash-p;aC=aC-p
c.cash=c.cash-aC
end
local bG
local function dU(c,A)if b.jailed and b.jailed()then return false end
if g.pendingEvent or c.illegal or g.retail(c)or c.conserved then return false end
local dW=(c.mgrTier and aq[c.mgrTier])and aq[c.mgrTier][9]or 1.0
local de=F(14*dW*(ax(c)and b.Plant.stats(c).calm or 1))if b.rollHero(100)>de then return false end
local ac=b.rollHero(3)g.pendingEvent=bG(c,ac)g.pendingEvent.kind=ac
if A then A.stopReason=g.pendingEvent.title end
return true
end
bG=function(c,ac)local R=g.size(c)local a=b.person
if ac==1 then
return{firmId=c.id,title=d('Ğ§ÀA ùz Ğ¢IÛiC*M!'),desc=d('ø  û'..c.name..'ü ö     ! Ğ¦ ,    :'),opts={{d('ú ,     (-$'.. 85*R..')'),function()
s.tx(function()g.payFrom(c,85*R)c.lastEvent=d('úYãT yãUZIÌãSLpÿ*C*~')b.log(d('Ğ§À^p]Ò'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},{d('÷     (-$'.. 15*R..',  !)'),function()
s.tx(function()g.payFrom(c,15*R);c.cond=r(1,c.cond-1)c.lastEvent=d('Ğ¦AÿÁŞMOÅ×ÜT!')if b.rollHero(100)<=50 and b.EduLaw then
b.EduLaw.openCase(c.cid,d('ßÇÍUPIË Ç['),180*R,14,4)
end
b.log(d('÷'),c.name..d('wóWALùöOZI GM!'))g.pendingEvent=nil
end)end},}}elseif ac==2 then
return{firmId=c.id,title=d('Ğ§Àz õSIUA ù!'),
desc=d('ø   û'..c.name..'ü  ! ú   :'),opts={{d('õ    ÿ (-$'.. 70*R..',  )'),function()
s.tx(function()g.payFrom(c,70*R)c.lastEvent=d('À  , ù Á (-$'.. 70*R..')')b.log(d('À'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},{d('Ğ¢ÙCé ($0zCS&CÁLORI[öC*È)'),function()
s.tx(function()c.stock=0;c.cond=r(1,c.cond-3)c.lastEvent=d('÷SqCYC,C*ÈPSqJ (-3ñR.)!')b.log(d('À'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},}}else
return{firmId=c.id,title=d('ıÑ„Jz Ğ£EXC*È×Ìà'),desc=d('÷ û'..c.name..'ü ö   $'.. 40*R..'  Á ,   :'),
opts={{d('õ ö  (-$'.. 40*R..',  +20%)'),function()s.tx(function()g.payFrom(c,40*R);c.boost=1
c.lastEvent=d('ÀqéÉYã+ â€”d&í[BëUYBY!')
g.pendingEvent=nil
end)end},{d('Ğ–ÁR~ŞMXH (EG ù^Dhö!)'),function()s.tx(function()c.idle=1
c.lastEvent=d('Ğ¦İGoDhöL-XpuGÈ!')
b.log(d('÷'),c.name..': '..c.lastEvent)g.pendingEvent=nil
end)end},}}end
end
function g.bankrupt(c,A)c.cond=0;c.stock=0;c.conserved=true
c.lastEvent=d('ş û'..c.name..'ü .')b.log(d('Ğ‘'),c.lastEvent)
if A then A.stopReason=c.lastEvent end
end
function g.reopen(c)return 30*g.size(c)end
function g.setConserved(c,bq)local a=b.person
if bq then return s.tx(function()c.conserved=true;c.rest=0;c.lastEvent=d('şWpÅEäTwIÓÚDQ.');return true end)end
if c.cond<2 then return false,d('÷+åY qÅ:PÌÇÚ@UZIG.')end
local h=g.reopen(c)if a.cash<h then return false,d('ø ')..b.dollars(h)..'.'end
return s.tx(function()a.cash=a.cash-h;c.conserved=false;c.lastEvent=d('şWCT@ŞÖG.');return true end)
end
function g.repairCost(c)return r(8,F((P[c.fmt]or P[1])[4]*0.05))end
function g.repair(c)local a,h=b.person,g.repairCost(c)if c.cond>=10 then return false,d('úÌÇÚ@UAO.')end
if a.cash+r(0,c.cash)<h then return false,d('ø ')..b.dollars(h)end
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
c.lastEvent=d('ø~ARKYwIÓ -$')..ay
if A then A.bizProfit=(A.bizProfit or 0)-ay end
if c.cash<-g.debtLimit(c)then g.bankrupt(c,A)end
return c.lastProfit
end
local q=P[c.fmt]or P[1]
local ai=g.optimalStaff(c)local cT=q[6]local L=Z==nil and ax(c)and b.Plant.stats(c)or nil
local bX=L and L.cap or ai*cT
local cI=(not c.hasManager and o.S(b.hero)==c.cid and(c.fmt<=3 or c.fmt==9))and 1 or 0
local bh=D(ai,(c.workers or 0)-(Z==nil and b.Works and b.Works.away(c)or 0)+cI)if Z~=nil and bh==0 then bh=ai end
local a3=L and I(bX*bh/ai)or bh*cT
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
local as,aQ=c.unitCost,c.delivery
if Z==nil then
as,aQ=g.effectiveSupplyCosts(c)if L then aQ=I(aQ*L.del)end
if b.Town and b.Town.store(c)then aQ=I(aQ/2)end
if c.illegal then
local eg=g.raidRiskPct(c)if b.rollHero(100)<=eg then
local cP=r(0,c.cash)c.cash=0;c.stock=0;c.cond=r(0,c.cond-4);c.conserved=true
c.lastSales=0;c.lastProfit=-cP
c.lastEvent=d('úĞ‘Ğ›ĞõĞ ÀúĞ›Ğ˜Ğ¦Ğ˜Ğ˜! Ğ˜ÑŠ $'..cP..'!')
b.log(d('ú'),c.name..': '..c.lastEvent)if b.EduLaw then b.EduLaw.openCase(c.cid,d('øyí=Ëİ'),90+(c.level or 1)*30,21,3)end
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
if cI==1 and b.person and c.stock<a3*0.5 then
local ag=D(a3,I(r(0,c.cash+25)*0.8/r(1,as)))
if ag>0 then c.cash=c.cash-F(ag*as);c.unitCost=as;c.stock=c.stock+ag end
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
local cE=1.0
if Z==nil then
local dR=(b.Politics and b.Politics.cityTax and b.Politics.cityTax[c.cid])or 10
local er=dR>14 and 0.82 or 1.0
local cF=b.rollHero(100)cE=(cF<=20 and 0.50 or cF>=82 and 1.25 or 1.0)*er
end
local c7=Z or I((L and L.dem or bX)*cE*ec*dX*aw)local aV=D(bl,r(0,c7))local cp=F(aV*c.unitCost)
c.stock=c.stock-aV
local a7=F(aV*ek)local bx=g.workerWeeklyWage(c)local bV=(c.workers or 0)*bx+(c.hasManager and(c.mgrPay or 30)or 0)local eq=c.illegal and 0 or F(a7*(c.taxPct or 5)/100.0)local dm=aV>0 and(Z~=nil and c.delivery or aQ)or 0
local a2=bV+c.rent+dm+c.upkeep+eq+(L and L.keep or 0)c.lastTax=nil
if Z==nil and not c.illegal then
local ae,R=a7-cp-a2,g.size(c)local B=F(r(0,ae-250*R)*0.25+r(0,ae-1000*R)*0.2)if B>0 then a2=a2+B;c.lastTax=B end
end
c.cash=c.cash+a7-a2
c.lastSales=a7
c.lastProfit=a7-cp-a2
if Z==nil then
if aV==0 and(c.workers or 0)>0 then
c.lastEvent=d('À:    ,  Ğ—À  (-$'..bV..') !')
elseif(c.workers or 0)>ai then
c.lastEvent=d('Ğ› : '..((c.workers or 0)-ai)..' . ( Ğ¤úĞ¢)!')elseif(c.level or 1)>=2 and bm<1.0 then
c.lastEvent=d('Ğ¦ '..c.level..',   öÿ ( ıÀş)!')
else
c.lastEvent=d('À '..aV..' . Â· Ğ¤úĞ¢ -$'..bV)end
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
function g.getOwnedOverride(i,t,aX)for x,c in ipairs(g.firms)do
if c.cid==i and c.acqK==t and c.acqU==aX and c.cond>0 then
return{annualSales=(c.lastSales or 0)*312,condition=c.cond}
end
end
return nil
end
function g.getNewFirmsCityDelta(i,di)local bP,bQ=0,0
for x,c in ipairs(g.firms)do
if c.cid==i and c.acqK==0 and not c.illegal and not c.conserved and c.cond>0 then
local cj=(c.lastSales or 0)*312
bP=bP+cj
bQ=bQ+I(cj*(di or 5)/100)end
end
return bP,bQ
end
local function aM(dC)return function()local N,m=dC();b.err=not N and m or nil end end
local function ds()local i=o.S(b.hero);local l=o.city(b.hero);local a=b.person
if i and l and l.ghost then i=nil end
b.header(d('÷Á '),d('ıÁ ')..b.dollars(a.cash))b.tabs({d('ĞœÁ'),d('ú'),d('À')})if b.filter==1 then
if#g.firms==0 then
b.wrap(d('÷]SKYOMDQFßåHjTC YMp $350:PêoPTSÄWçMLDZqQ×ÌàFõYM ûúÖHü.'),216,444,26)else
g.selIdx=K(g.selIdx,1,#g.firms)local c=g.firms[g.selIdx]local aY=g.effectiveSupplyCosts(c)local ai=g.optimalStaff(c)
local bx=g.workerWeeklyWage(c)local d9=(c.workers or 0)*bx+(c.hasManager and(c.mgrPay or 0)or 0)local dH=o.Cities()[c.cid]b.card(8,206,464,152)b.bold(16,212,c.name,#g.firms>1 and 330 or 444,20)if#g.firms>1 then
b.btn(358,210,106,40,g.selIdx..' / '..#g.firms..' â€º',function()g.selIdx=(g.selIdx%#g.firms)+1 end)
end
b.text(16,240,o.title(dH)..' Â· '..g.activeProductsLine(c),336,17)b.text(16,264,d('ı ')..b.dollars(c.cash)..d(' Â·  ')..c.stock..d('zpDhö ')..b.dollars(c.lastProfit),444,18)b.text(16,290,d('Ğ  ')..(c.workers or 0)..d('  ')..ai..(b.Works.away(c)>0 and d(' (+CEZ')..b.Works.away(c)..')'or'')..d('z óW@Z')..b.dollars(d9)..d('zC*È ')..c.cond..'/10',444,18)
b.wrap(c.conserved and c.cond>0 and d('şWpÖGLDZIÌ*Q.')or c.lastEvent~=''and c.lastEvent or d('Ğ˜GOeAOh=U.'),316,444,19,2)if c.cond>0 and c.conserved then
b.btn(8,368,464,60,d('úÖHCT@z ')..b.dollars(g.reopen(c)),aM(function()return g.setConserved(c,false)end))
b.btn(8,436,464,60,d('Ğ  Â· ')..b.dollars(g.repairCost(c)),aM(function()return g.repair(c)end))b.btn(8,504,464,60,d('ıuLİ[ó'),b.go('biz_cash'))elseif c.cond>0 then
local aK=ai>=100 and 20 or ai>=20 and 5 or 1
b.btn(8,366,228,54,aK>1 and d('Ğ£]JHw')..aK or d('Ğ£]JH×ÌãS'),function()if(c.workers or 0)>0 then s.tx(function()c.workers=r(0,c.workers-aK)end)end
end)b.btn(244,366,228,54,(aK>1 and d('ø: ')..aK or d('ø'))..' Â· '..b.dollars(bx*aK)..d('/'),function()
if(c.workers or 0)>=ai then b.err=d('ĞœRd=ÍDQwJU×ÌàOådKf .');return end
s.tx(function()c.workers=D(ai,(c.workers or 0)+aK)end)end)local cA=g.weekNeed(c)-(c.stock or 0)
local ag=cA>0 and r(5,D(cA,I(r(0,c.cash-1)/aY)))or 0
b.btn(8,428,228,54,ag>0 and d('÷Á: ')..ag..' Â· '..b.dollars(F(ag*aY))or d('÷ @o^Dhö'),aM(function()if ag<=0 then return true end;return g.buyBatch(c,ag)end))
b.btn(244,428,228,54,c.illegal and d('Ğ   ')..g.raidRiskPct(c)..'% â€º'or(c.supplyMode==1 and d('÷Á: ')or c.supplyMode==2 and d('÷Á:è]T')or d('÷Á: '))..(c.illegal and''or' $'..aY),function()
if c.illegal then b.Ward.risk(c)else s.tx(function()c.supplyMode=(c.supplyMode==1)and 2 or 1 end)end
end)b.btn(8,490,228,54,(b.ru and c_ or cZ)[c.priceMode or 2],function()s.tx(function()c.priceMode=((c.priceMode or 2)%3)+1 end)end)
b.btn(244,490,228,54,c.hasManager and c.mgrName or d('ßHiIöÿS'),b.go('biz_mgr'))b.btn(8,552,228,54,d('Ğ  Â· ')..b.dollars(g.repairCost(c)),aM(function()return g.repair(c)end))b.btn(244,552,228,54,d('ıuLİ[ó'),b.go('biz_cash'))
if ax(c)then
b.btn(8,614,464,58,g.retail(c)and d('Ğ—[U:ŞÒLèYÈ')or d('Ğ—[UwùLPÌÇÚ@U'),function()b.Plant.open(c)end)elseif(c.level or 1)<5 then
local eu=g.upgradeCost(c)local cU=((c.level or 1)<3 and not c.illegal and(d('ø ù: ')..g.nextWorkshopProduct(c))or d('Ğ u&HjÿTH'))..' Â· '..b.dollars(eu)b.btn(8,614,464,58,cU,function()b.confirm(d('Ğ u&HKW?'),cU..d('Fs+Úe×ÌàLCÁF÷AGES ùDfiIöÿ.'),aM(function()return g.upgradeFirm(c)end),d('Ğ '))
end)end
b.text(16,684,d('Ğ˜GDhJCà*QeAOh=UiE.'),448,17)else
b.btn(8,420,464,60,d('ÀE[HPØÈz ')..b.dollars(g.liquidationValue(c)),function()g.closeAndSellFirm(g.selIdx)end)
end
end
elseif not i then
b.wrap(d('úÖHKWjT G=~A ]OyU.'),216,444,26)elseif b.filter==2 then
local H=g.chosenBranch or 1
local eB=g.branchDef(H)local ah=g.scanSupplyChain(i,H)
b.btn(8,206,464,56,d('ú: ')..g.branchName(H)..'  â€º',function()g.chosenBranch=(H%#bz)+1 end)local k=b.wrap(d('÷Á: ')..g.rawName(H)..'. '..(ah.localOk and(d('Ğ•HAÔEZ(')..ah.localGood..d('),^ÄQNHKÍy.'))
or ah.neighborCid and(d('õÙL F')..o.title(o.Cities()[ah.neighborCid])..'.')or d('Ğ¢=~è]T,tEä.')),270,444,23,3)+6
for t,y in ipairs({1,2,3,4,9})do
local q=P[y]local bw=g.start(y)local U=q[4]+bw
local cQ=(l.d and l.d.pop or 0)<q[5]*18
b.btn(8,k+(t-1)*60,464,54,d(q[2],q[3])..' Â· '..b.money(U)..(cQ and d('zÔEj')or'')..(b.Power.needs(y)and(b.Power.granted(i,y,H)and d('z×qÍT')or d('zC×qÍU'))or q[12]>0 and(d('z×Ìà ')..q[12])or d('zd×Ìà')),function()
if cQ then b.err=d('Ğ—ÒrÆ^NÁeCG=~×ÌàLOÕÊyFøfÔEOÇÜ.');return end
if b.Power.needs(y)then b.Power.pick={f=y};b.screen='permit';return end
if a.cash<U then g.credit(U,d(q[2],q[3]),function()return g.openNew(i,y,bw,nil,false,H)end);return end
b.confirm(d('ú: ')..d(q[2],q[3])..'?',g.branchName(H)..', '..o.title(l)..'. '..d('Ğ¦ ')..b.dollars(U)..d(',   ')..b.dollars(bw)..d(' Aò:^CÁLBNöOÕ.'),function()
local N,m=g.openNew(i,y,bw,nil,false,H)if N then b.filter=1 else b.err=m end
end,d('ú'))end)end
k=k+5*60
if l.business and l.business[13]and l.business[13].count>0 and k+54<=686 then
b.btn(8,k,464,54,d('ìÕÙp]ÔE[w')..o.product(l,1),function()
local cL=b.Town.plan(i);for y=1,cL.n do local E=cL[y];if E.t=='obj'and E.k==13 and E.u==1 then b.Owner.go(i,y);return end end
b.err=d('Ã]iäİ[.')end)end
else
local k=b.wrap(d('ßWSDQ,è=dRIFøòöDhöAÅ+PY@wMİÁVAudCÙFĞ pôoŞ×+LŞ GSV~ÉBYo.'),214,444,25)+10
for bk,_ in ipairs({6,7,8})do
local q=P[_]b.btn(8,k+(bk-1)*70,464,62,d(q[2],q[3])..' Â· '..b.dollars(q[4]+g.start(_)),function()
if _==6 and b.Under and b.Under.bookie then b.err=d('ıGIiAuiZH.');return end
b.Ward.choose(_)end)end
end
b.bottom(b.go(i and'place'or'hero'))end
function g.credit(U,d0,db)local a=b.person
local a6,cD,by=b.EduLaw.finance(U)
if U<3000 or not a6 or a.cash<a6 then
b.err=d('øZ@*Q ')..b.dollars(U-a.cash)..'.'..(U>=3000 and(a6 and d(' õæhoDTC] ')..b.dollars(a6)..d('.')or' '..cD)or'');return
end
b.confirm(d('ıÙAæho?'),d0..'. '..d('÷ ')..b.money(a6)..d(',   ')..b.money(cD)..d('O 8%AÔ,BYÁ ')..b.dollars(by)..d('ADhöFsZQÁİEãdİ[RKW.'),function()
s.tx(function()local N,m=b.EduLaw.buyOnCredit(U,db)if N then b.filter=1;b.navFilter=true;b.screen='business'else b.err=m;return false end
return true
end)end,d('õ'))end
local function dr()local c=g.firms[g.selIdx]
if not c then b.screen='business';return end
b.header(d('Ğ£öÿ'),c.name)local k=b.wrap(d('÷pÕQCÁOÄW×ÌàLAhÁKW,OMAuDQAÔEÒ.'),74,444,24)+8
local eb={'ÑÑ‹Ñ€ÑŒÑ‘ Ğ½Ğ° 8% Ğ´Ğ¾Ñ€Ğ¾Ğ¶Ğµ, Ğ´Ğ¾ 2 Ñ†ĞµÑ…Ğ¾Ğ²','ÑÑ‹Ñ€ÑŒÑ‘ Ğ½Ğ° 4% Ğ´ĞµÑˆĞµĞ²Ğ»Ğµ, Ğ´Ğ¾ 3 Ñ†ĞµÑ…Ğ¾Ğ² Ğ¸Ğ»Ğ¸ 9 Ğ¾Ñ‚Ğ´ĞµĞ»Ğ¾Ğ², Ğ°Ğ²Ğ°Ñ€Ğ¸Ğ¹ Ğ²Ğ´Ğ²Ğ¾Ğµ Ğ¼ĞµĞ½ÑŒÑˆĞµ','ÑÑ‹Ñ€ÑŒÑ‘ Ğ½Ğ° 15% Ğ´ĞµÑˆĞµĞ²Ğ»Ğµ, Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ¶Ğ¸ +22%, Ğ°Ğ²Ğ°Ñ€Ğ¸Ğ¹ Ğ²Ñ‡ĞµÑ‚Ğ²ĞµÑ€Ğ¾ Ğ¼ĞµĞ½ÑŒÑˆĞµ'}local ea={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for y,h in ipairs(g.listManagerCandidates(c.cid,c))do
local a_=c.hasManager and c.mgrTier==h.tier
b.card(8,k,464,112)b.bold(16,k+8,h.name,320,20)b.text(16,k+36,h.role..' Â· $'..h.salary..d('/'),320,17)b.wrap((b.ru and eb or ea)[y],k+62,444,20,2)
if a_ then b.text(340,k+16,d(''),120,18,true)else b.btn(340,k+8,124,46,d('ø'),function()g.hireManager(c,h);b.screen='business'end)end
k=k+120
end
if c.hasManager then
b.btn(8,k+4,464,58,d('Ğ£]JHiIöÿS'),function()g.hireManager(c,nil);b.screen='business'end)
end
b.bottom(b.go('business'))end
local function dp()local c=g.firms[g.selIdx];local a=b.person
if not c or not a then b.screen='business';return end
b.header(d('ı '),c.name)b.bold(16,74,d('õ  ')..b.dollars(c.cash)..d('     ')..b.dollars(a.cash),448,22)
b.text(16,112,d('õWÙAKW'),448,18)b.text(16,206,d('ÃIHC'),448,18)local a0=g.size(c)>=40 and 100 or g.size(c)>=10 and 20 or 1
for y,w in ipairs({50*a0,250*a0,1000*a0})do
local v=8+(y-1)*158
b.btn(v,136,148,56,'+'..b.Purse.short(w),aM(function()return g.transferCash(c,w)end))
b.btn(v,230,148,56,'-'..b.Purse.short(w),aM(function()return g.transferCash(c,-w)end))end
local b8=r(0,(c.cash or 0)-(c.reserve or g.start(c.fmt)))b.btn(8,296,464,58,d('ÃIHğÁCNpuz ')..b.dollars(b8),function()
if b8>0 then g.transferCash(c,-b8)else b.err=d('÷NpuDãSDQ.')end
end)b.btn(8,362,228,58,d('Ğ—: ')..b.Purse.short(c.reserve or g.start(c.fmt))..'  â€º',function()local af=c.reserve or g.start(c.fmt)
local B=g.start(c.fmt)s.tx(function()c.reserve=af<B and B or af<B*2 and B*2 or af<B*4 and B*4 or af<B*8 and B*8 or F(B/2)end)end)b.btn(244,362,228,58,d('ì]òöDhöw')..(c.autoDiv and d('')or d('')),function()s.tx(function()c.autoDiv=not c.autoDiv end)
end)if c.cond>0 and not c.conserved then
b.btn(8,440,464,58,d('ÃÅEÙKW (×ÓÚLèJ)'),function()g.setConserved(c,true)end)end
local cC=g.liquidationValue(c)b.btn(8,506,464,62,d('ÀE[HKWz ')..b.dollars(cC),function()
b.confirm(d('ÀE[HKW?'),c.name..'. '..d('ìOoZ')..b.dollars(cC)..d('AïRCòFõNÎHÆ=.'),function()g.closeAndSellFirm(g.selIdx);b.screen='business'
end,d('À'))end)b.bottom(b.go('business'))end
local function dq()local n=g.pendingEvent
if not n then b.screen=#g.firms>0 and'business'or'place';return end
b.header(n.title)local k=b.wrap(n.desc,80,444,26)for y,cH in ipairs(n.opts)do
b.btn(8,r(230,k+22)+(y-1)*84,464,74,cH[1],function()cH[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function g.grow(c)local q,R=P[c.fmt]or P[1],g.size(c)
c.unitCost,c.sellPrice,c.delivery,c.upkeep=q[7],q[8],q[10],q[11]if c.rent>0 then c.rent=q[9]end
c.workers,c.stock,c.cash,c.mgrPay=c.workers*R,c.stock*R,c.cash*R,F((c.mgrPay or 0)*R^0.6)c.lastSales,c.lastProfit,c.reserve=c.lastSales*R,c.lastProfit*R,g.start(c.fmt)
end
function g.pack()local C={}for x,c in ipairs(g.firms)do
C[#C+1]=table.concat({c.id,c.cid,c.fmt,aG(c.name),c.cash,c.stock,c.unitCost,c.sellPrice,c.rent,c.delivery,c.upkeep,c.taxPct,c.workers,c.hasManager and 1 or 0,c.conserved and 1 or 0,c.cond,c.acqK,c.acqU,c.lastSales,c.lastProfit,
c.level or 1,c.illegal and 1 or 0,c.prof or 1,c.priceMode or 2,c.supplyMode or 1,c.mgrTier or 0,aG(c.mgrName or''),c.mgrPay or 0,c.autoDiv and 1 or 0,c.reserve or g.start(c.fmt)},':')end
return g.nextId..'|'..table.concat(C,';')end
function g.unpack(aJ)g.firms,g.nextId,g.pendingEvent={},1,nil
if not aJ or aJ==''then return end
local d3,dF=aJ:match('^(%d+)|(.*)$')g.nextId=tonumber(d3)or 1
for aL in(dF or''):gmatch('[^;]+')do
local a={}for v in(aL..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=20 then
g.firms[#g.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=aN(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=aN(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=g
s.reg('business',{hasFirmIn=g.hasFirmIn,stepFirmWeek=g.stepFirmWeek,upgradeFirm=g.upgradeFirm,
scanSupplyChain=g.scanSupplyChain,getOwnedOverride=g.getOwnedOverride,getNewFirmsCityDelta=g.getNewFirmsCityDelta,week_end=function(x,A)for x,c in ipairs(g.firms)do g.stepFirmWeek(c,nil,A)end
end,extra=function()local ct={}for x,c in ipairs(g.firms)do ct[c.id]={b=c.boost,i=c.idle,r=c.rest,w=c.wear,e=c.lastEvent}end
local n=g.pendingEvent
return{z=1,f=ct,ek=n and n.kind,ef=n and n.firmId,sel=g.selIdx}end,setExtra=function(v)g.selIdx=v.sel or 1
for x,c in ipairs(g.firms)do
if not v.z then g.grow(c)end
local w=v.f and v.f[c.id]if w then c.boost,c.idle,c.rest,c.wear,c.lastEvent=w.b,w.i,w.r,w.w,w.e or''end
if v.ek and c.id==v.ef then g.pendingEvent=bG(c,v.ek);g.pendingEvent.kind=v.ek end
end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(W)if#g.firms>0 then
local c=g.firms[1]W[#W+1]={c.name..': '..d(' ')..b.dollars(c.cash)..' ('..(c.lastProfit>=0 and'+'or'')..b.dollars(c.lastProfit)..d('pDh.)'),
function()b.open('business',1)end}end
end,screens={business=ds,biz_mgr=dr,biz_cash=dp,biz_event=dq,},})
end
do
local b=s.V
local I,D,r,F,K=s.math.fl,s.math.min,s.math.max,s.math.round,s.math.clamp
local d,aG,aN,eh=b.L,b.esc,b.unesc,b.roll
local o,V,ak,M=b.World,b.Civic,b.Know,b.Hero
local c1={[0]='ĞĞµĞ·Ğ°Ğ²Ğ¸ÑĞ¸Ğ¼Ñ‹Ğ¹','Ğ ÑĞ´Ğ¾Ğ²Ğ¾Ğ¹ ÑƒÑ‡Ğ°ÑÑ‚Ğ½Ğ¸Ğº','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ñ€ÑƒĞ¿Ğ¿Ñ‹','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°','Ğ“Ğ»Ğ°Ğ²Ğ° ÑÑ‚Ñ€Ğ°Ğ½Ñ‹'}
local c0={}local f={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function f.rankTitle()return(b.ru and c1 or c0)[f.rank or 0]end
function f.placeBet(i,bu,d7,dS)local a=b.person
if not a or bu<=0 or a.cash<bu then return false,d('øZ@*QC]ÌËKf')end
if(b.elapsed or 0)<(f.selfBanUntil or 0)then
return false,d('şRQtE]=ËpQ^C*È')end
if f.bookie and f.bookie.cid==i then
return false,d('õYÒyùÆC*oAC]êGq')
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
return s.tx(function()local aT=dE
if not aT then
local af=b.rollHero(100)
aT=af<=6 and'cancel'or af<=42 and'win'or'loss'end
if aT=='cancel'then
a.cash=a.cash+p.stake
p.status='cancelled'f.lastBetMsg=d('Ğœ Á -  â€”  $'..p.stake..' ÿÁ.')elseif aT=='win'then
local az=F(p.stake*p.odds10/10.0)a.cash=a.cash+az
f.betNet4w=(f.betNet4w or 0)+(az-p.stake)p.status='won'f.lastBetMsg=d('ÀúĞ‘Ğ•şĞ 2:1! õ +$'..az..' ( +$'..(az-p.stake)..')!')
else
f.betNet4w=(f.betNet4w or 0)-p.stake
p.status='lost'f.lastBetMsg=d('ÀĞ úĞ˜Ğ“Ğ Ğ«Ğ¨ 0:2! ÷ -$'..p.stake..'  .')end
return true,p.status
end)end
function f.openBookie(i,a4,dd)
local a=b.person
local bd=dd or 60
if b.Biz and b.Biz.openNew then
local N,c=b.Biz.openNew(i,6,bd,a4 and d('Ğ‘ïNMò')or d('s=Ë G*JXG'),a4)if not N then return false,c end
f.bookie={cid=i,licensed=a4 and true or false,cash=bd,reserved=0,firmId=c.id}
return true
end
local bR=(a4 and 60 or 15)+bd
if not a or a.cash<bR then return false,d('ø ')..b.dollars(bR)end
return s.tx(function()a.cash=a.cash-bR
f.bookie={cid=i,licensed=a4 and true or false,cash=bd,reserved=0}return true
end)end
function f.createPrivateLoan(aU,d8,i,aS,eA,cK)local a=b.person
if not a or aS<=0 then return false end
local a_=0
for x,h in ipairs(f.contracts)do
if h.status=='active'then
a_=a_+1
if aU=='borrower'and h.role=='borrower'then return false,d('÷+åYANUÊBqUÄRËt.')end
end
end
if a_>=3 then return false,d('øZÌ=ZÁtS]ECI.')end
if aU=='lender'and a.cash<aS then return false,d('øZ@*QKfKÉ[àpÛ')end
return s.tx(function()
if aU=='lender'then a.cash=a.cash-aS else a.cash=a.cash+aS end
local J=f.nextCid;f.nextCid=f.nextCid+1
local h={id=J,role=aU,party=d8,cid=i,principal=aS,interestAcc=0,wkFee=eA,dueDay=(b.elapsed or 0)+7,
partyCash=cK~=nil and cK or aS,status='active',}f.contracts[#f.contracts+1]=h
return true,h
end)end
function f.accrueContractWeek(h)if not h or h.status~='active'or h.principal<=0 then return 0 end
h.interestAcc=(h.interestAcc or 0)+(h.wkFee or 0)
return h.principal+h.interestAcc
end
function f.applyContractPayment(h,al)local a=b.person
if not h or h.status~='active'or al<=0 then return false end
if h.role=='lender'then
al=D(al,h.partyCash or al)if al<=0 then return false,d('Ğ£tUMDQKf')end
elseif a.cash<al then
return false,d('øZ@*QKf')end
return s.tx(function()h.late=0
if h.role=='lender'then
h.partyCash=r(0,(h.partyCash or 0)-al)a.cash=a.cash+al
else
a.cash=a.cash-al
end
local cy=D(h.interestAcc or 0,al)
h.interestAcc=(h.interestAcc or 0)-cy
local ee=al-cy
h.principal=r(0,h.principal-ee)if h.principal==0 and h.interestAcc==0 then h.status='closed'end
return true,h.principal
end)end
function f.resolveOverdue(h,bc)local a=b.person;if not h or h.status~='active'then return false end
return s.tx(function()if bc=='forgive'then
h.principal=0;h.interestAcc=0;h.status='closed'ak.addContact(h.party,d(''),h.cid,12)elseif bc=='negotiate'then
h.dueDay=(b.elapsed or 0)+7
local cJ=D(h.partyCash or 0,I((h.principal+h.interestAcc)*0.35))
if cJ>0 then f.applyContractPayment(h,cJ)end
elseif bc=='court'then
if a.cash<10 then b.err=d('÷ÒËCÌ $10.')end
if a.cash>=10 then
a.cash=a.cash-10
local a1=D(h.partyCash or 0,h.principal+h.interestAcc)if a1>0 then f.applyContractPayment(h,a1)end
end
elseif bc=='intimidate'then
local a1=D(h.partyCash or 0,h.principal+h.interestAcc)if a1>0 then f.applyContractPayment(h,a1)end
ak.addContact(h.party,d(''),h.cid,-35)local l=o.Cities()[h.cid]local c3=(b.EduLaw and b.EduLaw.arrestChance(l,15))or 35
if b.rollHero(100)<=c3 and b.EduLaw then
b.EduLaw.openCase(h.cid,d('ìÅíÊ=R]'),45,14,3)end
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
f.NEED={2,5,9}function f.canPromote()local b0=f.NEED[f.rank]if not b0 then return false,d('ìÍCUDQ.')end
if f.endorsements<b0 then return false,d('øTÉfËOÇãUw')..b0..d(',  ')..f.endorsements end
return true
end
function f.promoteRank(ca,es)local i=f.orgCid>0 and f.orgCid or o.S(b.hero)or 1
local l=o.Cities()[i]local bH=es or#f.orgCitiesInCountry(l and l.country or 1)return s.tx(function()
if f.rank==1 and f.endorsements>=2 then
f.rank=2;f.orgTreasury=120;return true
elseif f.rank==2 then
f.rank=3;f.orgTreasury=f.orgTreasury+250;return true
elseif f.rank==3 then
if bH<2 then return false,d('õCIÜP+PíUXù â€”É× Ğ“Y@ÔE[')end
local ev=ca or bH
if ev*2>bH then
f.rank=4;f.orgTreasury=f.orgTreasury+600;f.lastVoteWeek=I((b.elapsed or 0)/7)return true
end
return false,d('øQd=R@ÔWÔEÚCIË')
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
for y=#ak.contacts,1,-1 do
if ak.contacts[y].name==b2 then table.remove(ak.contacts,y)end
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
return s.tx(function()local l=o.Cities()[m.cid]local af=bJ or b.rollHero(100)local cb=bJ and 0 or M.craftLevel(a,24)if an=='abort'then
m.stage='done';m.outcome='aborted'if f.rank>0 then f.endorsements=r(0,f.endorsements-1)end
elseif an=='negotiate'then
if af<=60 then
a.cash=a.cash+I(m.reward*0.5)m.stage='done';m.outcome='negotiated'else
m.outcome='talks_failed'return true,m.outcome
end
elseif an=='nonlethal'then
if af<=15-I(cb/8)then
a.health=0;a.alive=false;a.deathCause='violence'm.stage='done';m.outcome='hero_died'if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,m.outcome
else
a.cash=a.cash+m.reward
a.health=r(5,a.health-12)
f.endorsements=(f.endorsements or 0)+1
m.stage='done';m.outcome='completed_nonlethal'end
elseif an=='confirm_kill'and m.stage=='confirm_kill'then
if af<=18-I(cb/8)then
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
local c4=(b.EduLaw and b.EduLaw.arrestChance(l,an=='confirm_kill'and 32 or 16))or 30
local c2=bJ or eh(m.id*37,(b.elapsed or 0)+707,100)if c2<=r(6,c4-I(cb/5))and b.EduLaw then
b.EduLaw.openCase(m.cid,an=='confirm_kill'and d('Ğ¢~BqRyU')or d('øÁ'),120,an=='confirm_kill'and 60 or 21,3)m.outcome=m.outcome..'+arrested'end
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
ao=d('ıhGÖèJCé:AuLJLtôJ $6æt.')else
ao=d('Ğ§RËtİEf:DT $')..ay..d(',KfDQ.')
end
b.log(d('ş'),ao)if A then A.stopReason=ao end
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
local x,aT=f.runUnionVote(bt,B-bt)local ao=aT=='kept'and d('÷öONAu Y]CIË.')or d('÷öÉIKÇSS YFıuiYBqUÕ.')
b.log(d('÷ö'),ao)if A then A.stopReason=ao end
end
end
end
local function dx()local a=b.person;local i=o.S(b.hero);local l=o.city(b.hero)if i and l and l.ghost then i=nil end
b.header(d('ıLO='))b.tabs({d('÷'),d('Ğ—'),d('Ğ“')})
if b.filter==1 then
local aO=b.EduLaw and b.EduLaw.countryLaw(o.C(b.hero))local bD=(b.elapsed or 0)<f.selfBanUntil
b.text(16,210,d('Ğ˜GOhUDh=w')..b.dollars(f.betNet4w)..(bD and(d('zpQ ÿÁ ')..(f.selfBanUntil-b.elapsed)..d(' .'))or''),448,18)
local k=240
if f.lastBetMsg then k=b.wrap(f.lastBetMsg,k,444,24,2)+8 end
if i then
if not bD then
for x,L in ipairs({5,20})do
b.btn(L==5 and 8 or 244,k,228,60,d('÷ $')..L,function()if not b.Week.spend(30)then return end
local N,p=f.placeBet(i,L,24)
if not N then b.err=p else f.settleBet(p)end
end)end
b.text(16,k+66,d('s[BYo 2,4æPTVèNT 36L 100.'),448,16)k=k+94
end
b.btn(8,k,464,58,d('õNpòêGÖz $7V3ÄV9C'),function()
if f.lastEveningDay==b.elapsed then b.err=d('ßCSCï+AêGqŞIÌ*+.');return end
if a.energy<15 then b.err=d('øT Ód 15dER.');return end
if b.Week.spend(180)then
f.lastEveningDay=b.elapsed
a.cash=a.cash+7;a.energy=a.energy-9
f.lastBetMsg=d('õ  : +$7.')end
end)k=k+66
local c9=f.bookie
if not c9 then
b.btn(8,k,464,58,d('úÖHC]öêGÇz $220'),function()
if not aO or aO.betRule~=0 then b.Ward.choose(6);return end
b.confirm(d('úÖHdïNÕöêGÇ?'),aO and aO.betRule==0 and d('õáGCIÜC*È×qfw~GIdQ yí=T.')or d('õáGCIZÑGÆX~TwMöDhöAÅ+PY@.'),function()
local N,m=f.openBookie(i,aO and aO.betRule==0,60)if N then b.open('business',1)else b.err=m end
end,d('ú'))end)else
b.btn(8,k,464,58,d('Ğ£IHC]êGE'),function()b.open('business',1)end)end
if not bD then
b.btn(8,k+66,464,54,d('ÃQÙCC*È^ 28KÜ'),function()s.tx(function()f.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local X={}for x,h in ipairs(f.contracts)do if h.status=='active'then X[#X+1]=h end end
local k=208
if#X==0 then k=b.wrap(d('şRöÿ×DQFĞ§RËpÁDZqQCI],îLİÿHtDGÆC*Q.'),k+4,444,24)+8 end
for x,h in ipairs(X)do
b.card(8,k,464,102)b.bold(16,k+6,h.party..' Â· '..(h.role=='lender'and d('  $')or d('  $'))..(h.principal+h.interestAcc),444,19)b.text(16,k+30,d(' ö +$')..h.wkFee..(h.role=='borrower'and(d('zCEÄë ')..r(0,h.dueDay-(b.elapsed or 0))..d(' .'))or''),444,16)
if h.role=='lender'then
b.btn(14,k+52,110,44,d('ş.'),function()f.resolveOverdue(h,'negotiate')end)b.btn(128,k+52,110,44,d('÷ $10'),function()f.resolveOverdue(h,'court')end)b.btn(242,k+52,110,44,d('ÀERÙ'),function()f.resolveOverdue(h,'forgive')end)
b.btn(356,k+52,110,44,d('Ğ£'),function()f.resolveOverdue(h,'intimidate')end)else
local bj=h.principal+h.interestAcc
b.btn(14,k+52,224,44,d('õ $')..D(20,bj),function()local N,m=f.applyContractPayment(h,D(20,bj));b.err=not N and m or nil end)
b.btn(242,k+52,224,44,d('ÃÖHw$')..bj,function()local N,m=f.applyContractPayment(h,bj);b.err=not N and m or nil end)end
k=k+110
end
if i and#X<3 then
b.btn(8,k,464,58,d('şHBMö $60O $3ADhö'),function()
local N,m=f.createPrivateLoan('lender',d('À'),i,60,3,23);b.err=not N and m or nil
end)b.btn(8,k+66,464,58,d('ÃH $50O $4ADhö'),function()b.confirm(d('õHÄRËpÁ?'),d('ìOoZ$50FıöDhöt×RÁ^ $4LC@QeÄQNHFĞ¢&İEÈO â€”pKfíéè JT.'),function()
local N,m=f.createPrivateLoan('borrower',d('Ğ§R+ò'),i,50,4,200);b.err=not N and m or nil
end,d('õ'))end)end
else
b.bold(16,210,f.rankTitle(),448,21)if f.rank>0 then b.text(16,238,d('sÇãUÉÜTw')..f.endorsements..d('zPÿò ')..b.dollars(f.orgTreasury),448,17)end
local m=f.mission
if m and m.stage~='done'then
local k=b.wrap(d('sÇãUw')..m.targetNpc..d('. À $')..m.reward..d('FĞ—ÒrjTOÎHCÅLOuHOC.'),270,444,24)
if m.stage=='confirm_kill'then
k=b.wrap(d('Ğ­GÆIÏÅwãWçLãQLÔE[^[.'),k+8,444,24)b.btn(8,k+16,464,64,d('úMXHeŞiR@'),function()f.resolveMission('cancel_kill')end)
b.btn(8,k+90,464,64,d('sNÙiR]'),function()f.resolveMission('confirm_kill')end)else
local E={{d('úMXHe'),'abort'},{d('şS]&He'),'negotiate'},{d('÷ÒYHdæEô'),'nonlethal'},{d('Ğ£...'),'ask_kill'}}
for y,ag in ipairs(E)do
b.btn(8,k+16+(y-1)*68,464,60,ag[1],function()f.resolveMission(ag[2])local bY=f.mission
if bY and ag[2]~='ask_kill'and a.alive then
b.err=({aborted=d('ìŞMXJr.'),negotiated=d('şS]&Jr,OWô+BYA.'),talks_failed=d('Ğ S]ÆÉÍFĞ ÊCT@.'),completed_nonlethal=d('÷ÒYTFÀY*Oã+.')})[(bY.outcome or''):gsub('%+arrested','')]or b.err
if(bY.outcome or''):find('arrested',1,true)then b.err=d('õupNóJ:^+fC.')end
end
end)end
end
elseif i then
local bW=7-((b.elapsed or 0)-f.lastMissionDay)b.btn(8,276,464,62,bW>0 and(d('sÇãUDQVXÏÄë ')..bW..d(' .'))or d('õHPuTOÇãUZÂ· 4ÄV20C'),function()
if bW>0 then return end
if a.energy<25 then b.err=d('øT Ód 25dER.');return end
if b.Week.spend(240)then a.energy=a.energy-20;f.startMission(i)end
end)if f.rank==0 then
b.btn(8,346,464,62,d('õRÙAÔEÕö Ç'),function()
b.confirm(d('õRÙA Ç?'),d('õ^ÎK@HOÇãUVC EØCU â€”töFsJùLñháGpQ:tNZ+~CUoe.'),function()
f.joinOrganization(i)for x,h in ipairs(ak.contacts)do if h.cid==i then h.trust=r(0,(h.trust or 0)-8)end end
end,d('õ'))end)else
local N,a8=f.canPromote()b.btn(8,346,464,62,d('ÀEÙChöÿöCf'),function()
if not N then b.err=a8;return end
local bM,dB=f.promoteRank();b.err=not bM and dB or nil
end)if not N then b.text(16,416,a8,448,17)end
end
end
end
b.bottom(b.go(i and'place'or'deals'))end
function f.pack()local aD,bI,bL={},{},{}for x,p in ipairs(f.bets)do
aD[#aD+1]=table.concat({p.id,p.cid,p.stake,p.odds10,p.matchDay,p.status},':')end
for x,h in ipairs(f.contracts)do
bI[#bI+1]=table.concat({h.id,h.role,aG(h.party),h.cid,h.principal,h.interestAcc,h.wkFee,h.dueDay,h.partyCash,h.status},':')end
for t in pairs(f.deadNpcs)do bL[#bL+1]=aG(t)end
local m=f.mission
local d_=m and table.concat({m.id,m.cid,aG(m.targetNpc),m.reward,m.stage,aG(m.outcome or'')},':')or''return table.concat({f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil
},':')..'|'..table.concat(aD,',')..'|'..table.concat(bI,',')..'|'..table.concat(bL,',')..'|'..d_
end
function f.unpack(aJ)f.bets,f.contracts,f.deadNpcs,f.mission={},{},{},nil
f.bookie,f.lastVoteWeek,f.lastMissionDay,f.lastEveningDay,f.lastBetMsg,f.betSeq=nil,0,-99,-1,nil,0
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=1,0,0,0,0,0,0
if not aJ or aJ==''then return end
local cw,da,dj,dn,bZ=aJ:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cw then
local w={}for v in(cw..':'):gmatch('([^:]*):')do w[#w+1]=tonumber(v)or 0 end
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=w[1],w[2],w[3],w[4],w[5],w[6],w[7]end
for aL in(da or''):gmatch('[^,]+')do
local J,i,L,d6,dV,eo=aL:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if J then f.bets[#f.bets+1]={id=tonumber(J),cid=tonumber(i),stake=tonumber(L),odds10=tonumber(d6),matchDay=tonumber(dV),status=eo}end
end
for aL in(dj or''):gmatch('[^,]+')do
local a={};for v in(aL..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=10 then
f.contracts[#f.contracts+1]={id=tonumber(a[1]),role=a[2],party=aN(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aL in(dn or''):gmatch('[^,]+')do f.deadNpcs[aN(aL)]=true end
if bZ and bZ~=''then
local a={};for v in(bZ..':'):gmatch('([^:]*):')do a[#a+1]=v end
if#a>=6 then
f.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=aN(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=aN(a[6])}
end
end
end
b.Under=f
s.reg('underworld',{placeBet=f.placeBet,settleBet=f.settleBet,createPrivateLoan=f.createPrivateLoan,accrueContractWeek=f.accrueContractWeek,applyContractPayment=f.applyContractPayment,promoteRank=f.promoteRank,
runUnionVote=f.runUnionVote,startMission=f.startMission,resolveMission=f.resolveMission,morning=function(a,A)if f.mission and f.mission.stage~='done'and A then
A.stopReason=d('úuTOÇãUZqQ JTS qÍU!')
end
end,week_end=em,extra=function()local cB={}for x,h in ipairs(f.contracts)do cB[h.id]=h.late end
return{b=f.bookie,v=f.lastVoteWeek,m=f.lastMissionDay,e=f.lastEveningDay,s=f.betSeq,late=cB}end,setExtra=function(v)
f.bookie,f.lastVoteWeek,f.lastMissionDay=v.b,v.v or 0,v.m or-99
f.lastEveningDay,f.betSeq=v.e or-1,v.s or 0
for x,h in ipairs(f.contracts)do h.late=v.late and v.late[h.id]or 0 end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(W)
for x,h in ipairs(f.contracts)do
if h.status=='active'then
W[#W+1]={d('ş #')..h.id..': $'..(h.principal+h.interestAcc),function()b.open('underworld',2)end}break
end
end
if f.mission and f.mission.stage~='done'then
W[#W+1]={d('÷Ğ úĞ§øúwúuTOÇãU'),function()b.open('underworld',3)end}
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
local function br(ad,ej)local ck,aD
for x,J in ipairs(ad)do
local e=ej(o.Cities()[J],J)if e and(not aD or e>aD)then ck,aD=J,e end
end
return ck
end
local function cV(ad)return br(ad,function(l)return l.class==1 and 100-cc(l)-(l.now or 0)*10 or nil end)end
local function b5(ad)return br(ad,function(l)return cc(l)end)end
local function ed(ad)return br(ad,function(l)return l.class>=2 and 100-cc(l)or nil end)end
local function dY(ad)return br(ad,function(l)return(l.now or 0)*10-(l.d and l.d.clean or 5)end)end
local function at(i,d4,cM)local h=o.Cities()[i]local cd,cf=o.xy(h.cells[1])local C={}for J,l in ipairs(o.Cities())do
if J~=i and not l.ghost and(not l.roadNet or l.roadNet==h.roadNet)and(not cM or cM(l))then
local ce,cg=o.xy(l.cells[1])C[#C+1]={J,ci(cd-ce)+ci(cf-cg)}
end
end
table.sort(C,function(w,p)if w[2]==p[2]then return w[1]<p[1]end;return w[2]<p[2]end)local bg=C[D(d4 or 1,#C)]return bg and bg[1]or i
end
local function aA(i,m)m.cid=i;j.mods[#j.mods+1]=m;return m end
local function O(b6,bO,aU,i,et)local h=ak.addContact(d(b6,bO),aU,i,0);h.trust=et;return h end
local function cO(ep,b6,bO)b.log(ep,d(b6,bO))end
local av={{id='plain',story='letter',t={'ú '},d={'Ğ TÔE,ÆTSKf,DMÈ *'}},{id='village',story='road',native=true,pick=cV,t={'Ğ“ '},
d={'ød=Uù,D×Ì,AòÛZ$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
M.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=ed,t={'Ğ“EA Ç+'},
d={'sZhiùyPtFĞ­GAt'},go=function(a,i)a.cash,a.rations,a.noKin=16,3,true
aA(i,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(i);V.economy()end
Y.ownedHome[i]={cond=2,upkeep=4,tenant=false,rentRate=20}M.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=b5,t={'Ğ‘íÔEVEÛîí'},d={'şf H,îò KÁe ÇÜ'},
go=function(a)a.cash=110;a.traits.lame=true;Y.bag[15]=1;a.stats[6]=D(10,a.stats[6]+1)end},{id='face',story='own_way',pick=b5,t={'Ğ‘íÔE,PÌÁTZJù'},d={'ßAuP@öe,AêGÇDZ'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=D(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=dY,t={'÷ Á'},d={'õIAJiHLp]~SKÛ'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ÈjRIL Ï+AÇ'},go=function(a,i)a.cash=40;a.traits.deaf=true;M.gainCraft(a,7,26)
O('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('uÿV+Q äR'),i,48)end},{id='debt',story='debt',native=true,t={'÷ïËt'},d={'úÊùPØôt,LL $180tí'},
go=function(a,i)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=o.Cities()[i].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À ö'},
d={'÷]Ì[V$11LprV~GÇöğA'},go=function(a,i)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=D(10,a.stats[1]+1);a.tent=true;a.rations=3
O('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('ÒJAïR'),i,40)
end},{id='heir',story='house',t={'øuhR]'},d={'Ğ§ÔELtV~GÖA-] ÇQ'},go=function(a,i)a.cash,a.noKin=20,true
Y.ownedHome[i]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ù'},d={'Ğ§óCI+,D EË,D +~'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=D(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷E*LÿQCRÇ'},d={'õu×àJAèöZTS Q^X'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷[OyAË'},d={'õÿïV~LÄBrÅ'},go=function(a,i)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=D(10,a.stats[1]+1),D(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'Ğœ^dë'},d={'÷TCJV ÓÙO yÉŞJ'},
go=function(a,i)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
M.gainCraft(a,6,16);M.gainCraft(a,4,8)O('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('AÍSC+'),i,42)end},{id='outcast',story='will',native=true,pick=b5,t={'Ğ›ÁË^hR@'},
d={'Ğ‘í*CVXÖ*KN,PêRö'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,r(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=D(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥ÚUd E'},d={'ú+i[+òÏ+,L *iæhGI'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=D(10,a.stats[6]+2);a.mood=60;M.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'õuÉYJpC*HöFúïåHeOBUù'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=r(3,a.edu or 1);M.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cV,t={'ÃWf+ '},d={'ş,OyV~E@L $140dÕ'},go=function(a,i)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
M.gainCraft(a,8,24)Y.ownedHome[i]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=o.Cities()[i].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}j.ORIGINS=av
function j.originTitle(y)return G(av[y or j.origin].t)end
local bb={lame={{'Ğ¥'},{'Ğ¨AOGI×X äyVÇjfÍ^ 4æFsÅíö EHVILCå×Ì*.'}},
scar={{'ú  ù'},{'õêGÖdNÆÓT,OMDQOS[C*óFsÅíQêRö.'}},lungs={{'÷ Á'},{'Ğ—ÚEÆÉZ90VÌyUÄÿFsÅíöÄRÔEVÁWB=GLæÖ.'}},
deaf={{'Ğ“'},{'Ğ S]ÖCJóöjhfÜ,AêGÖdN qäFsÅíQCÓ] I ( 1930 .).'}},shell={{'ı'},{'øN×RòKfCéVäğSA ÏÜFsÅíö ö,ŞLLG&,t*têù.'}},
record={{'÷'},{'Ğ¥ZN^×Ì,OMÆ^NÁZ26Dh=C*ó.'}},foreign={{'Ğ§'},{'şNZIRÁjhfÜBNZ26Dh=×Ì.'}},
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
if a.cash<B then b.err=d('øZ@*QKf:DT ')..b.dollars(B);return false end
a.cash=a.cash-B;return true
end
local function b3(i)return Y.ownedHome[i]end
local function au(a,e,ez)return(a.weeksExp or 0)-(e.wk or 0)>=ez end
local function z(a,B)a.stress=K((a.stress or 0)-B,0,100);a.mood=K((a.mood or 60)+B,0,100)end
local function Q(i,B)if b.Politics then b.Politics.addFame(i,B)end end
local function bi()local b7=0
for x,aH in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aH.kind=='family'then b7=b7+aH.principal+aH.accruedInt end end
return b7
end
local ar={{{'ş'}}}local aZ={letter={t={'÷*I×M'},{x={'Ğ IŞùÈ ÿ,É^J×Õ:ÆÈ ÷@LÔE[ {c}K@ùH Q^XpKfLÆANÎFĞ‘ÛíOäÊY,îOrA+.'},o={{{'÷ÑŠÙèCå'}}},aim={'şHtÔE[ {c}'},
start=function(e,i)e.cid=at(i,2)end,done=function(a,e)return am(e.cid)end},{x={'÷@PMXeC*&~AjO W~H:PKNojfÕöBMöFÀEÁ×Õ,CLtSjåFûúÊùA^ G[CuüVâ€”CMXP.'},
o={{{'õH $30 â€”ğÁVGiÆS H'},function(a)a.cash=a.cash+30 end},{{'ÀERÙt'},function(a,e)O('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),e.cid,62);a.hasRec=true;z(a,10);e.n=1 end},{{'sEÙ^Ù qï'},function(a,e)O('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),e.cid,45);M.gainCraft(a,9,10);M.gainCraft(a,8,6);e.n=2 end}},
aim={'ÀEÙ ÿÁK@jeùC] ö'},done=function(a,e)return b.elapsed-e.day>=60 end},{x={'À&WBrÅLÔE[ {c}F÷@BQæÇËéd@é:BM×&Yr,^ÉçZÊNCGoLA Ñ„éJFõêNZyóKf.'},o={{{'÷IUHBrÅ'},function(a,e)a.cash=a.cash+(e.n==1 and 70 or e.n==2 and 45 or 12);z(a,15)end}}}},
road={t={'şEíLKëU'},{x={'Ğ‘MÔ]&:Şö[ióöP×FõKëÜDQDAIå,D YÈC yÌVtdJóÍSÔE[ {c}KfBÏFßtELBNöDhöDT Ód $25.'},
o=ar,aim={'÷~Ù $25wIÌ*^ Ñ„NïVS,OËpIÌG'},start=function(e,i)e.home=i;e.cid=at(i,1,function(l)return l.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'şfñIËFõãEæAèÁñh:Kë qYêHêWÒù,DZ@*Q $20L×Ìà ÇFûĞ£h â€”OÁüVâ€”CMXP.'},o={{{'ú[H $20^êWÒù'},function(a,e)if not T(a,20)then return false end
aA(e.home,{clean=3,care=1,left=1,total=0});V.refresh();Q(e.home,20);a.energy=r(5,a.energy-20);e.n=1;z(a,10)cO(d('ıù'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘ëKfL H'}}},
aim={'şIHetÔE[ {c}'},done=function(a,e)return am(e.cid)end},{x={'Ğ“E {c}FĞ¢I@Ë ],ÉçÈ,DGDZÚE@QeFĞ—ÒrDZ+öVãÉLŞÕ[FĞœTC*HæiST,î^åHèÁeCiYOæÖÍ.'},o=ar,aim={'÷H =ÁLŞIÌ*HÄQqDhJ'},done=function(a,e)return Y.lease~=nil and au(a,e,4)end},
{x={'Ğ˜KëUèWBrÅFĞ‘MİoÆèYHKfVèH^BIUFõUÄ Ç~èTwûĞœWCI@öVM áGCÒY()ü.'},
o={{{'s@HjWæC'},function(a,e)O('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d(' '),e.cid,58);z(a,12)end},{{'sYHtÅ $15'},function(a,e)if not T(a,15)then return false end;Q(e.home,15);z(a,18)end}}}},
rebuild={t={'sHÔE'},{x={'sWô+iJù yo ÈFıWùpË,AIi,îöÔ&P Ñ„+ â€”iAuFĞ›öîöAO@YLCÅ^At:PCGoV+o,CGHjT.'},
o={{{'Ğ IHp@AïRñğé'},function(a,e)a.energy=r(5,a.energy-25);Q(e.home,8)end}},start=function(e,i)e.home=i;e.cid=i end,aim={'úIÌ*H Òr 3DhJLJOàUHC]tt 4/10'},
done=function(a,e)local aa=b3(e.home);return au(a,e,3)or(aa and aa.cond>=4)end},{x={'ßBWÿñIJr öFşf @o^PTKW,LCtæ&MFsGğZXÅåJLONÎJræA.'},
o={{{'ıWùLÉ]jI ($15C])'},function(a,e)if not T(a,15)then return false end;aA(e.home,{clean=4,econ=6,left=1,total=0});V.refresh();Q(e.home,15)end},{{'Ğ‘=UùA ~Z($15C])'},function(a,e)if not T(a,15)then return false end;aA(e.home,{care=4,econ=6,left=1,total=0});V.refresh();Q(e.home,15)end},
{{'øTt ($5C])'},function(a,e)if not T(a,5)then return false end;aA(e.home,{safe=4,econ=6,left=1,total=0});V.refresh();Q(e.home,12);a.stress=K(a.stress+8,0,100)end}},aim={'ÀEÙ ÒrOS['},done=function(a,e)return b.elapsed-e.day>=150 and am(e.home)end},
{x={'ßiŞÖYr YMFøCYOÅÿV YMC ùfU~LAJ ÓTFõu A×wûĞ“E^Úê-GARFĞœOÍepAuü.'},
o={{{'÷YÙeLÔGÙeæÉÌI'},function(a,e)Q(e.home,35);a.hasRec=true end},{{'úMXHew@oC]StÛ'},function(a)z(a,20)end}}}},own_way={t={'À-'},
{x={'ìèJ:C+åYADh,OGAuFõ íQZï~PÑŠyU:AÔEZ{c}jRILCóÿCiçéKNóPÿö Ê=FĞ˜DË ÇÈLÔW.'},
o={{{'ÃUH q'}}},aim={'şHtÔE[ {c}'},start=function(e,i)e.cid=at(i,1,function(l)return l.class>=2 or(l.now or 0)>0 end)end,done=function(a,e)return am(e.cid)end},{x={'õ ÊJ TFøGDZóyQLÆŞ]o YF÷*EØ õIOM@QOÈwûĞ§S Óã? Ğ ïW,AÿV~GIPyoKf,LJ öÒVêGÖjTèÏ?ü'},o={{{'Ğ ïW:iÙeijRE'},function(a)M.gainCraft(a,7,14);M.gainCraft(a,11,10)end},
{{'õÿ ($10pjN)'},function(a)if not T(a,10)then return false end
local J=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
Y.bag[J]=1
cO(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..Y.def(J)[2]..'.','They made you: '..Y.def(J)[3]..'.')
end},{{'Ğ›ö'},function(a,e)O('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d('ØEØ'),e.cid,64);a.hasRec=true;z(a,10)end}},aim={'úIÌ*H 12Dh=^ öÌ×ÌÊ'},done=function(a,e)return au(a,e,12)end},
{x={'ßiJùAuPØTôBf Q ÍR+ùÏFĞ£ÆS * Z[,LPCÅ&^Au *VGÉ +QŞQFûõuAJFı?ü'},
o={{{'Ğ uMXHğÁÄRTLOÅ'},function(a)local h=o.S(b.hero)or a.startCid;O('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d('@iãU'),h,60);Q(h,12);z(a,20)end},{{'şH q ÊJ'},function(a)z(a,10)end}}}},
debt={t={'úù '},{x={'úÊùPØô Ñ„éJö,Kö L $180tíFıhG Ğ›XDZWÄWç,PİGCà*QFûÀHtYEADhöVâ€”CMXPVâ€”LjCAéKäOÇeü.'},
o=ar,aim={'÷UÙtt $90 (YM ûĞ‘ü)'},start=function(e,i)e.cid=i end,done=function()return bi()<=90 end},{x={'Ğ›XèÁCFûsWô+FĞ£@óöFĞ•HCpÖHPØ=TZXAN:ŞçÏÄÅ[LÆCI@HVGAÎ&ü.'},o={{{'úçÏÄÅ[ (&C[)'},function(a,e)for x,aH in ipairs(b.EduLaw.loans)do if aH.kind=='family'then aH.principal,aH.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d('ÀE]æIÒTS'),70,14,3);b.err=d('ßAXyAuPØTôBÇ=Fß+fC.')else b.err=d('şpÖFĞ§GdWAÄÅ[Ü,ÉDZ+J.')end
end},{{'úMXHeLBYÏHòBYÏJ'},function(a)z(a,5);a.hasRec=true end}},aim={'ÃÖHtOTHö'},done=function()return bi()<=0 end},{x={'Ğ›XANÎ×ÕFßPÌEÊONŞùwûÃÆ^òFß yMR@jf~Fú()OÁüFĞœfÈdJÉ.'},o={{{'÷IUH×Õ'},function(a,e)z(a,30);O('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d(' '),e.cid,60)end}}}},
comrade={t={'ÀrÅ G@&ÿ'},{x={'õOYAÿïM yoBrÅFĞqŞ[ SAOhööîwûĞ•JÄG,ŞçCFsÊÆANüFßêNZSE {c}LDiJù,DtÛ.'},
o={{{'ú'}},{{'÷+åYİãH'},function(a,e)e.n=1;a.stress=K(a.stress+8,0,100)end}},start=function(e,i)e.cid=at(i,2)end,aim={'şHtÔE[ {c}'},done=function(a,e)return am(e.cid)end},
{x={'ĞqOMXO*=FşNŞÖY fÿ+Cj~^ ÇMLCIğÁOYOAÍ ÜJFÃ Á ö~BQej=àC YXé ĞqFÀŞÆSDZWK@Ô[.'},
o={{{'ú[HBrÅL×MXHBI'},function(a,e)O('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),e.cid,58);z(a,12);e.n=2 end},{{'÷MXHVGPO E'},function(a,e)O('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),e.cid,48);a.stress=K(a.stress+6,0,100)end},
{{'úØÙBrÅL $15'},function(a,e)if not T(a,15)then return false end;O('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),e.cid,52);z(a,6)end}},aim={'õNÎHeæjT U:ŞIÌ*H 8Dh='},done=function(a,e)return au(a,e,8)end},
{x={'øöÉANÆİÎJrŞ ÏËFĞ£EOMwMI@L JGAêö JÜÕFĞœ=àBQVG qC*H ÊVGCEojR,LCI@QVJ JÉCB^jR.'},
o={{{'ßH ğÁVGOUÊ'},function(a)a.traits.shell=nil;a.chronic=0;z(a,25)end},{{'sYHÔG@=öz $8'},function(a)if not T(a,8)then return false end;a.traits.shell=nil;z(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—DZMåQe,LŞáGS GUFĞ‘ùÛÔ]&wûõÁ,èJFĞ¢Niàr Ù *VÒtÆKôíQeüFıGIÉ[Y×ÁL qîyÈ.'},
o=ar,start=function(e,i)e.cid=at(i,2)end,aim={'÷H =ÁLŞIÌ*H 4DhJ'},done=function(a,e)return Y.lease~=nil and au(a,e,4)end},{x={'Ğ‘ùÛèÁî]H,BÎÿöCÅW:AÔEZ{c}CGoA ûĞ§MüFøZIIJ! Ğ•ÁOØôJ^è~LLÿ ÊVG +QjÎ.'},o={{{'sHOÅqH'}},{{'øZNhÙ'},function(a)a.stress=K(a.stress+5,0,100)end}},aim={'şHtÔE[ {c}'},done=function(a,e)return am(e.cid)end},
{x={'ûĞ§MüCGo ó@VóL E+FĞ¥BhYíQ:ANÎH ÁA qLJOØÙ^[i^ëTLŞÖHAÆCGWöFûõ qHFì ÁCoü.'},
o={{{'õ q:AHtöLŞRÙ'},function(a)a.cash=a.cash+65;z(a,10)end},{{'ı^ëT:CGW@ ûĞ§Mü'},function(a,e)O('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('~CGW] ûĞ§Mü'),e.cid,72);Q(e.cid,25);a.cash=a.cash+20;z(a,20)end}}}},
will={t={'ÃÖ*KN'},{x={'úÊùCMXáGèÔR,ÆOÔWFĞ¢NiAuêRö,A*ULDQæöåF÷*ÖK]qùÈCÎAAòÛCÁGC yÌwûì ÿÁioLVÅW<ÄWç|Ôó>ü.'},o=ar,start=function(e,i)e.cid=i end,aim={'ÃIÌ*HCÅw10Dh=C*ó'},done=function(a,e)return au(a,e,10)end},
{x={'ş]qùÈ ÁiAÍİÓTFúÊùdfLD~SÆOMQFûúÆOEoFøæqWiP+ONÎæAE*ü.'},
o={{{'À'},function(a,e)e.n=1;z(a,6)end},{{'ßHBrÅ'},function(a,e)e.n=2 end},{{'øèÓÙ'},function(a,e)e.n=3;a.stress=K(a.stress+10,0,100)end}},aim={'ÀEÙ ÿÁK@jeù'},done=function(a,e)return b.elapsed-e.day>=60 end},
{x={'ø*&C LİÁPÈFÃçÿUBëJpKftêùFşiÓoÔEOd=UùVAêNwûĞ¯AÒ ÊiİÓTFĞ¢KNó<|>CÎFÀERFĞ¯DZïL+ãü.'},
o={{{'õH $150LOUH'},function(a)a.cash=a.cash+150;z(a,10)end},{{'ú[HKf^d=Uù'},function(a,e)aA(e.cid,{care=3,left=1,total=0});V.refresh();Q(e.cid,35);a.hasRec=true;z(a,22)end}}}},
canvas={t={'ı'},{x={'ì^Jñö ÓGLPÎòÏÎFĞ•ÁpIæhGptA $12V ÊNÔ]VGP+AoAÔEZ{c}AÔRTLÔRBNhÆpÅMö.'},
o={{{'Ğ£ôÒH Á ÿÁ×'}}},start=function(e,i)e.cid=at(i,2,function(l)return l.class>=2 end)end,aim={'şHtÔE[ {c}'},done=function(a,e)return am(e.cid)end},{x={'Ğ¥MÔRTDZ+YLïU GIFú+BhYíQ &Aÿ:pM^OQVïGio &@ULJCòÏÎ,îp $30.'},o={{{'ÀHOQ'},function(a,e)a.cash=a.cash+28;a.energy=r(5,a.energy-20);Q(e.cid,8);e.n=1 end},
{{'Ğ£ÙKQ &@H'},function(a,e)M.gainCraft(a,13,15);a.hasRec=true;e.n=2;z(a,8)end},{{'ìÕÙòÏÎz $30'},function(a,e)if not T(a,30)then return false end;e.n=3;z(a,18)end}},
aim={'ÀEÙOS[LDZEÙ ÈH'},done=function(a,e)return b.elapsed-e.day>=150 end},{x={'õGIòÏ+èYCÛ,OiEFìPGJæKN,OÅqJLOJVGd=ÍÆCI@QVÓE JáGF÷GJËjèYÄWçMC ÇQ~.'},o={{{'ÀE[Hjö'},function(a)a.cash=a.cash+120;Q(o.S(b.hero)or a.startCid,20);z(a,10)end},
{{'sçÙAjRTd=Uù'},function(a)Q(o.S(b.hero)or a.startCid,35);z(a,28)end}}}},exile={t={'Ğ§ ù'},{x={'ÃPÎC*HöÉOàJÄÅ[LÄö IUùFsBUùDT×@HeièØ@Fú @Q,îæUKNoŞÖG.'},o={{{'Ğ '}},{{'Ğ uHeCP~A SLïU'},function(a)z(a,6)end}},start=function(e,i)e.cid=i end,
aim={'úIÌ*H 12Dh=dîKACÒ'},done=function(a,e)return au(a,e,12)end},{x={'À&ØŞWBEFûøuİe^å*HVGÉ×MJrFĞ¢[tÅFĞ^ íQİo^å*H,OãDQFĞ¢[PØQr^ü.'},o={{{'À '},function(a,e)e.n=1;Q(e.cid,25);a.traits.record=nil;M.gainCraft(a,15,8)end},
{{'sH×MU'},function(a,e)e.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=r(0,a.mood-25)end},{{'Ğœ'},function(a,e)e.n=3;a.stress=K(a.stress+8,0,100)end}},aim={'ÀEÙ Òr ÿÁOS['},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={'õBUùÉèJOèFıUípÖ*,^ÆCGoÄFû÷orVâ€”Ô]&èØFâ€” úïåHed=ÍÆ^ÚFøÉèÓoFĞ¢dAuCÕTü.'},
o={{{'úØHewÊNáGt'},function(a,e)a.traits.foreign,a.traits.record=nil,nil;a.home=e.cid;O('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('IQA Û'),e.cid,60);z(a,22)end},{{'ÀEÙAtÅ'},function(a)a.traits.record=nil;a.cash=a.cash+40;z(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘èYdÛC NÌw$140,L+ãOZÁC GSFıE@CÅ& *VGÄ*YFşhÔ]&wûĞ—öÆİ[öFßÆCGü.'},
o=ar,start=function(e,i)e.home=i;e.cid=at(i,1,function(l)return l.class>=2 end)end,aim={'÷UÙtt $70 (YM ûĞ‘ü)'},done=function()return bi()<=70 end},{x={'À&ÄWçAÄRCíFĞ§ëOyOÁtEí,LPpYoCIF÷hCGipÌILjåwJiRoÉVRğ.'},o={{{'ÀE[HOWp $60'},function(a,e)a.cash=a.cash+60;e.n=1;Q(e.home,-8)end},
{{'÷IHñhL GS@HeAïR'},function(a,e)e.n=2;a.energy=r(5,a.energy-15);Q(e.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,e)e.n=3;z(a,6)end}},aim={'ÃÖHtOTHö'},done=function()return bi()<=0 end},
{x={'Ğ‘ÛC NÌÉñJFõTL JÉÍ G ZEË VGLèKhFßjäCGoñhÈj=àMwûĞjf^o?ü'},
o={{{'Ğ£'},function(a,e)O('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d('@iãU'),e.home,60);M.gainCraft(a,8,10);z(a,22)end},{{'úÖH Ê=Cñhé'},function(a,e)aA(e.home,{econ=8,care=1,left=1,total=0});V.refresh();Q(e.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜^KN'},{x={'õ ÿCGYğÁPØWròdW:PÈVIÁMVQIAæQÕFßBN]CIUùAÍLLÔ EÒU,K=ÍBGFsÓäVQI [YV~[É ÁİÚo.'},
o={{{'ÃHBNKf'},function(a)z(a,8)end},{{'Ğ£IH QIPIT'},function(a,e)e.n=1 end}},start=function(e,i)e.cid=i end,aim={'õØH^î:ŞIÌ*H 10Dh='},done=function(a,e)return au(a,e,10)end},
{x={'ßiJùAuPØTôC*&FûúT JùFĞ˜OÓMFĞ¯AÍ EoötfPØe,ğÁñIeŞ[HüFú EQeAòÛÜLCÅ&C^ÒÚ.'},
o={{{'õ '},function(a)a.cash=a.cash+22 end},{{'sEÙ×MXHPİW'},function(a)z(a,16);a.hasRec=true end}},aim={'ÀEÙOS[C] ö'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={'Ğ¢JM^KNOÜYFĞœRNCI@QVM~LÉqXH^î]:BqÜ,AÍLJPFĞœØ @o^K@.'},
o={{{'ú '},function(a,e)Q(e.cid,12);z(a,25)end},{{'Ğ¢=~C]Á'},function(a)z(a,14);M.gainCraft(a,16,6)end},{{'úØÙC*Çö'},function(a)z(a,18)end}}}},second={t={'õGE×'},
{x={'õE*pÖJrpCTFõòÛZ$11LCIMFßIÊ=CMX^İÿUwûÀNjeù qQğÁüFĞ“&,CêGÖÉCÒJVZÁÄëtE.'},
o={{{'ıÎH LOÏLMH×Ì'}}},start=function(e,i)e.cid=i end,aim={'úIÌ*H 4DhJ'},done=function(a,e)return au(a,e,4)end},{x={'Ğ“&èÁîöñCÁ~FûsyoDhö,Oà $30FĞ¢ Z+VêjZÿÁLÏüFúÆCÅ&A YX.'},o={{{'õHCÁGL $30'},function(a,e)a.cash=a.cash+30;e.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d('Ğ¥IÜUZIÒTS'),60,21,3);b.err=d('Ğ§ëK@KèJCP~Fß+fC.')end
end},{{'ú'},function(a)a.stress=K(a.stress+10,0,100)end},{{'s@H SæC^×Ì'},function(a,e)local h=O('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('IÌ*QÄRT'),e.cid,70);h.role=d('IÌ*QÄRT');a.energy=r(5,a.energy-15);e.n=2 end}},
aim={'ßIH 26Dh=ÄRTSC*ó'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'õiIçAÉ[JîödÛFõÆLVqïWLC*FĞ“IÑ„PCEZÌ=ÍDQFĞ§TUKäÆOÔW:KÆSáGPËAGU.'},o={{{'÷WÙdÛLÉÏ^iJù'},function(a,e)a.traits.record=nil;z(a,e.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'şK]öET ÁÈ'},{x={'Ğ¢ÁÕÉÆAÒJD×Fú+PØôYAtwÖİôY,ApZIRÁdNÁX,ñhC*C*È,tò~ PtGo.'},
o=ar,start=function(e,i)e.home=i;e.cid=i end,aim={'sàUHtt 4/10 (ĞœG â†’ Ğ–=Á)'},done=function(a,e)local aa=b3(e.home);return not aa or aa.cond>=4 end},{x={'sOWôù^Yr äRMCBrÛéFĞ¢ÁMğö Bë@YrCæ-G,OËPTd]FĞÏ@KÁpD $35FßêN* HPIË q.'},o={{{'ÀE[HBrÛ'},function(a)a.cash=a.cash+35 end},
{{'ßHO q'},function(a,e)e.n=1;z(a,8)end}},aim={'şçRtt 8/10'},done=function(a,e)local aa=b3(e.home);return not aa or aa.cond>=8 end},{x={'şCGoBÅ,P+CQeFßæÖ=ùC*&AtETB=GKNo A ÇMFúÔ]&VGP[^ñE Q,LİoOÒHApyBHjÎ.'},o={{{'sØÙÄU'},function(a,e)z(a,25);if e.n==1 then O('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÇAÍ ÁÈ'),e.home,75);a.cash=a.cash+60 else O('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÇAÍ ÁÈ'),e.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'ìBëJ IUùCPUiWFĞ—ÒrL+ZÚE@öeLL+ZÅåFĞ¥MîyÈpYAÍLCP~,LOIH ÁDZ@ÏWCW.'},
o=ar,start=function(e,i)e.cid=i end,aim={'÷H =ÁL^Ï×Ì'},done=function(a)return Y.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'ß ÖÉiJ EÎö qFĞ–fÿ+C qÁ~Cà*QjWLDZÅQñà*HwÇÈKEóFìdJ öjeù^X.'},o={{{'ú[H $10LOMXHVÒîy'},function(a,e)if not T(a,10)then return false end;O('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),e.cid,66);z(a,12)end},
{{'sMXHtE'},function(a,e)O('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),e.cid,35)end},{{'ÀEÏjÅ'},function(a)a.mood=r(0,a.mood-10)end}},aim={'úIÌ*H 26Dh='},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§TUİÁA Ñ„éJöğVPÈ,LİÎBuFÃKNöñhMCEYV~GÖÄu,DZXQ ùf*FìŞQJL G=~OGOJVGŞQJÆKÛ.'},
o={{{'úØHe'},function(a)a.traits.foreign=nil;z(a,25)end}}}},sibling={t={'÷'},{x={'õu×çJO×Ëê&ÚIV~[AdWCFúÆÁPØYrOWô+ŞÖÈCj=UùFÀ&öÈ  IUeAÔEZ{c}.'},o=ar,start=function(e,i)e.cid=at(i,2);e.cid2=at(e.cid,3)end,aim={'şHt @w{c}'},done=function(a,e)return am(e.cid)end},
{x={'Ğ@&òåQÔW]:É[@HÆOWäTFßCGZÆSPRÄLCGMKtOGM.'},o={{{'ş $10'},function(a,e)if not T(a,10)then return false end;e.cid=e.cid2 end},
{{'Ğ IH KYpKf'},function(a,e)a.energy=r(5,a.energy-35);M.gainCraft(a,11,4);e.cid=e.cid2 end},{{'Ğ uMXHİŞÖÕ'},function(a,e)e.cid=e.cid2
if(a.stats[5]or 5)<6 then a.stress=K(a.stress+12,0,100);b.err=d('újåtSFsGğÁ äŞÖ MÑ„.')end
end}},aim={'Ğq HwSE {c}'},done=function(a,e)return am(e.cid)end},{x={'şNŞÖY fÿ+CAédEéFìjåOMXJŞÖÕFú+iYAê+,tS qïY ÿMéLÉÜYAGÇöOWôÎj=Uù.'},o={{{'úØHe ÚCÆ'},function(a,e)O('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('@CRI'),e.cid,90);z(a,35)
a.noKin=nil;a.home=e.cid;Y.syncHousing()b.err=d('Ğ£CRÖ Hê+*KAuw=ÁAáGÔEZÊNdYT.')end},{{'ÀHKÇKÇ'},function(a,e)O('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('@CRI'),e.cid,85);z(a,25);a.cash=a.cash+25 end}}}},
}local function bS(ap)local e=j.s or{}local l=o.Cities()[e.cid or 0]return(G(ap):gsub('{c}',l and o.title(l)or'?'):gsub('{n}',tostring(e.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function j.def()return j.s and aZ[j.s.id]end
function j.chapter()local q=j.def();return q and q[j.s.ch]end
function j.whyTown(i,aR)local C=''for x,m in ipairs(j.mods)do
if m.cid==i and(m[aR]or 0)~=0 then
C=C..(m[aR]<0 and d(' Ğ“E ÿÁÆPIôeŞdh.')or d(' sÅWL GVGCÒYJÉ.'))
end
end
for x,n in ipairs(u.here(i))do
if(S[n.k][aR]or 0)~=0 then C=C..' '..G(S[n.k].t)..'.'end
end
return C
end
function j.start(J,i)if not aZ[J]then j.s=nil;return end
j.s={id=J,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if aZ[J][1].start then aZ[J][1].start(j.s,i)end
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
b.log(G(j.def().t),d('Ğ˜G&p~ã+.'))
end
return true
end)end
function j.aimText()local e,h=j.s,j.chapter()if not e or not h then return nil end
if e.ended then return d('Ğ˜G&p~ã+.')end
if e.pend then return d('Ğ–ÁAÍS qÍU')end
return bS(h.aim)
end
local function dG()local B=0;for x,h in ipairs(ak.contacts)do if(h.trust or 0)>=55 then B=B+1 end end;return B end
local a9={{{'÷ '},{' ÓEÍñGUV8/10'},function()local p=0;for x,bg in ipairs(Y.allProps())do p=r(p,bg[2].cond)end;return p,8 end},
{{'$2000  '},{'+JËé'},function(a)return r(0,a.cash),2000 end},{{'şWiUNoQ'},{'I@UZ4L 4'},function(a)return a.edu or 1,4 end},{{'ĞœRNC]SKY'},{'öÌZqïW 75/100'},function(a)local p=0;for x,ap in pairs(a.crafts or{})do p=r(p,ap)end;return p,75 end},
{{'ĞœÑÔE['},{'hÙ^ÉÌI'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀÊEKÇ'},{'ÚNŞ 55'},function()return dG(),5 end},
{{'Ğ£ôÒHj'},{'@HA 12OyU'},function()return#ak.visitedCityIds(),12 end},{{'Ğ—'},{']ÁKWC q ùé'},function()local p=0;for x,c in ipairs(b.Biz and b.Biz.firms or{})do if not c.illegal then p=r(p,c.level or 1)end end;return p,3 end},
{{'Ğ—WZÇÈ'},{'10 ÇËK^ & ç'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢eåtE'},{'5000æA qLÉ['},function()return b.Runs and b.Runs.km or 0,5000 end},
}j.GOALS=a9
function j.goalTitle()local ae=a9[j.goal];return ae and G(ae[1])or nil end
function j.goalProgress(y)local ae=a9[y or j.goal];if not ae then return 0,1 end;return ae[3](b.person)end
local function df(a,A)if j.goal==0 or j.goalDone then return end
local w,p=j.goalProgress()if w>=p then
j.goalDone=true
z(a,25)local ao=d('Ğ¦= UtRÎ*w')..j.goalTitle()..'!'b.log(d('Ğ¦'),ao)if A then A.stopReason=ao end
end
end
function j.epitaphLine()
local C={}if j.goal>0 then C[#C+1]=d('Ğ¦ û')..j.goalTitle()..(j.goalDone and d('ütRÎ*')or d('üPØYrjG'))end
if j.s and j.s.ended then C[#C+1]=d(' û')..G(j.def().t)..d('üt*têù')end
return#C>0 and(table.concat(C,', ')..'.')or nil
end
local function cz(i)local ab=b.Jobs and b.Jobs.current;return ab and ab.cid==i and ab or nil end
local function aW(i,B)for x,h in ipairs(ak.contacts)do if h.cid==i then h.trust=K((h.trust or 20)+B,0,100)end end end
local ch={{'À'}}S={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'õÔEZ{c}dyö ùétÛéFĞ‘=UùBëÜ+,^KN Y]AepÈFĞ“]VÑG^jeù.'},
e={'Ğ pÌyH^TSÉÍFsÅíöCGH,ñOæÖÍLÄRÔE.'},o={{{'Ğ‘ëe:pRr yMR] ($6)'},function(a)if not T(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'sÅíHAd=UùZ(25C)'},function(a,n)if a.energy<30 then b.err=d('øZ@*QC.');return false end;a.energy=a.energy-25;M.gainCraft(a,12,6);aW(n.cid,8);Q(n.cid,10);if b.rollHero(100)<=30 then a.illness=r(a.illness or 0,1)end end},
{{'Ğ–Ùò J'}}}},harvest={weeks=8,land=true,food=1,t={'ø'},x={'õCIÜÆEóFĞ¥ytEóQCòdXËKÁ,AKë qC~.'},
e={'Ğ•[^ $1AKftEä,İôA YMAOGI×XtEä.'},o={{{'ÃRrw3BMp $6'},function(a)if not T(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀNQNH'}}}},
strike={weeks=2,econ=-8,job=true,t={'ÃuGM'},x={'Ğ ÌàZSE[ {c}ÉJ^BWÿFĞ¢qöèÈFõñùCGiAELCÅVÕ[OÁÊÉ.'},
e={'ìÌpLñh,L Ó.'},o={{{'Ğ‘uG@HAïRZ(hdKf)'},function(a,n)local ab=cz(n.cid);aW(n.cid,10)if ab then ab.shiftsDone=0;if b.rollHero(100)<=60 and(ab.raises or 0)<3 then ab.basePay=(ab.basePay or ab.weeklyPay)+3;ab.raises=(ab.raises or 0)+1;ab.weeklyPay=b.Jobs.effectivePay(a,ab.basePay,ab.craftId);b.err=d('Ğ¥ : +$3  ö.')else b.err=d('Ğ¥  .')end end
end},{{'Ğ    (+$8)'},function(a,n)a.cash=a.cash+8;a.energy=r(0,a.energy-15);aW(n.cid,-12)end},{{'÷MXHed=Ë'},function(a)a.stress=K((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘=CEM'},
x={'õÔEZ{c}^åJCEÙwÎ q=,A È,ANÌÿp@QğO.'},e={'õMd=Í,BY Í.'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('øZ@*QC.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;M.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'õÔE {c}èY ÛMFıÇ=VhpVGSùæ&å^ëÌ.'},
e={'øhö G@ÖKÍyVC]ÁKWİ[Ád=Í.'},o={{{'sHŞK ($4)'},function(a,n)if not T(a,4)then return false end;z(a,18);aW(n.cid,3)end},
{{'õ    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('øZ@*QC.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;M.gainCraft(a,9,3)end},{{'ÀEÏjÅ'}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'õ[OYrpîFõDUæ@*YÔE[ {c}BY@ö YÈLpÌÖ.'},e={'õ[ +VÌyHdÄÿ.'},
o={{{'øÙjÈCB~ (22C)'},function(a,n)if a.energy<26 then b.err=d('øZ@*QC.');return false end;a.energy=a.energy-22;aW(n.cid,8);Q(n.cid,12);n.left=r(1,n.left-3)end},{{'÷uHC]Aÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ı'},x={'Ğ‘ÈpÖJKN^Kf,OG^DhöFĞ“QBdE,îid Ç[CGPNh.'},
e={'sğCIZfÍAMLDZóW@,èNT^BHjeù.'},o={ch}},boom={weeks=16,land=true,econ=10,t={'Ğ¥EAqï+'},x={'Ã]OàJpM^ÔANÁFşäAËè+ö:C*W yã.'},
e={'sCIZÌ=ZIÌLÉZóW@.'},o={ch}},war={weeks=44,land=true,econ=-8,food=1,t={'õ'},x={'Ğ£EL qEGE^BWÿÔE[ {c}AïGjÈpS]& EËÔWFĞ“IUùBëJ^×QFúNhpñ=öÉREJr×ÍVãPtS]&.'},
e={'Ğ•[tEäVIÌjfÍFĞœàL fÿè@öFıGOho,C*Q TÄëjTSjeù.'},o={{{'Ğ–[HOçRÈ'},function(a)if M.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£ÏtE]=ù'},function(a)if M.age(a)>50 then b.err=d('õCMXJwû÷uÌ,PÊùFĞ‘Auü.')else b.Scene.push('draft',{})end end},{{'÷IHOÈ^ Ñ„E ($5)'},function(a,n)if not T(a,5)then return false end;aW(n.cid,6);Q(n.cid,6)end}}},
}u.KINDS=S
local function aB(n,i)if n.cid==i then return true end
local l=o.Cities()[i or 0]return n.co~=nil and l~=nil and l.country==n.co
end
local function cR(i,aR,c6)local v=c6 or 0
for x,n in ipairs(u.list)do
local t=S[n.k]
if t and t[aR]and aB(n,i)then v=v+t[aR]end
end
return v
end
function u.illnessRisk(i)return i and cR(i,'ill')or 0 end
function u.foodExtra()local i=o.S(b.hero);return i and D(2,cR(i,'food'))or 0 end
function u.priceMult(l,dN)
local m=1
for x,n in ipairs(u.list)do
if aB(n,l.id or 0)then
local t=S[n.k]if t.price then m=m*t.price end
if t.food and dN==1 then m=m*1.5 end
end
end
return m
end
function u.bizMult(c)local m=1
for x,n in ipairs(u.list)do if S[n.k].biz and aB(n,c.cid)then m=m*S[n.k].biz end end
return m
end
function u.here(i)local C={}for x,n in ipairs(u.list)do if aB(n,i)then C[#C+1]=n end end
return C
end
function u.title(n)return G(S[n.k].t)end
function u.effect(n)return G(S[n.k].e)end
local function dg(l,q)
local i,aP=l.id or 0,0
local w={care=0,clean=0,safe=0}for x,m in ipairs(j.mods)do
if m.cid==i then
local t=(m.total or 0)==0 and 1 or r(0,m.left)/m.total
for v in pairs(w)do w[v]=w[v]+(m[v]or 0)*t end
aP=aP+(m.econ or 0)*t
end
end
for x,n in ipairs(u.list)do
if aB(n,i)then
local t=S[n.k]for v in pairs(w)do w[v]=w[v]+(t[v]or 0)end
aP=aP+(t.econ or 0)end
end
for v,ap in pairs(w)do if ap~=0 then q[v]=K(F((q[v]or 5)+ap),1,10)end end
l.econMod=aP~=0 and F(aP)or nil
end
function u.spawn(ac,i)
local t=S[ac]local l=o.Cities()[i]local n={k=ac,cid=not t.land and i or nil,co=t.land and l.country or nil,left=t.weeks}u.list[#u.list+1]=n
if ac=='war'and b.Past then b.Past.warStart(n)end
local d1=not(b.jailed and b.jailed())and(o.S(b.hero)==i or(t.land and o.C(b.hero)==l.country))
local cX=t.land and o.title(o.Countries()[l.country])or o.title(l)b.log(d('÷'),G(t.t)..' Â· '..cX..'.')u.news=G(t.t)..': '..cX
if d1 then u.pending=n;n.seen=i end
V.refresh()return n
end
local function ei()
local i=o.S(b.hero)local bf=o.Cities()if not i or bf[i].ghost or b.rollHero(100)<=30 then
for x=1,12 do local v=b.rollHero(#bf);if not bf[v].ghost then i=v;break end end
end
if not i then return end
local l=bf[i]local aj={'epidemic','building','fair','fair','harvest'}
if cz(i)and l.class>=2 then aj[#aj+1]='strike'end
local cW=false
for q=1,6 do local cG=o.near(l.cells[1],q);if cG and o.W(cG)~=nil then cW=true end end
if cW then aj[#aj+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(l.country,12)then aj={'war'}end
if#aj>1 and b.rollHero(4)==1 then aj[#aj+1]='crisis';aj[#aj+1]='boom'end
for x=1,4 do
local ac=aj[b.rollHero(#aj)]local cn=ac==u.last
for x,n in ipairs(u.list)do if aB(n,i)and(n.k==ac or(S[ac].land and S[n.k].land))then cn=true end end
if not cn then u.last=ac;u.spawn(ac,i);return end
end
end
local function ey(a,A)local be=false
for y=#u.list,1,-1 do
local n=u.list[y]n.left=n.left-1
if n.left<=0 then
table.remove(u.list,y);be=true
if n.k=='war'and b.Past then b.Past.warEnd(n)end
if aB(n,o.S(b.hero))then b.log(d('÷'),G(S[n.k].t)..d(':ğÁOX.'))end
end
end
for y=#j.mods,1,-1 do
local m=j.mods[y]if(m.total or 0)>0 then
m.left=m.left-1
if m.left%8==0 then be=true end
if m.left<=0 then table.remove(j.mods,y);be=true end
end
end
if be then V.refresh()end
if a.alive and(b.elapsed or 0)>=u.next and not u.pending and not b.noEvents then
u.next=(b.elapsed or 0)+18+b.rollHero(24)ei()if u.pending and A then A.stopReason=G(S[u.pending.k].t)..'.'end
end
df(a,A)end
function j.pickTown(ad)local E=av[b.originPick or 1]if not E then return nil end
if E.native and not E.pick then return ad[b.rollHero(#ad)],true end
if E.foreign then
local cv=b.person and b.person.home
for x=1,20 do
local h=ad[b.rollHero(#ad)]
if not cv or o.Cities()[h].country~=(o.Cities()[cv]or{}).country then return h,false end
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
local function dv()b.header(d('÷'))b.text(16,66,d('÷ÄS^Áeá* ? ìNoCEÕ.'),448,18)local w,p=b.pager(662,#av,7)for t=w,p do
local E=av[t]local k=96+(t-w)*80
local bq=(b.originPick or 1)==t
b.card(8,k,464,74,function()b.originPick=t end)if bq then b.box(11,k+3,458,68);b.box(12,k+4,456,66)end
b.bold(20,k+10,(bq and'â— 'or'')..G(E.t),440,21)b.text(20,k+42,G(E.d),440,17)end
b.btn(8,722,148,66,d('ø'),b.back)
b.btn(164,722,308,66,d('ø '),function()s.mods.ui_shell.startLife()end)end
local function dw()local e,h=j.s,j.chapter()if not e or not e.pend or not h then j.pending=false;b.screen=o.S(b.hero)and'place'or'map';return end
b.header(G(j.def().t),d(' ')..e.ch..d('  ')..#j.def())local k=92
if e.ch==1 and b.Past then
local x,a8=b.Past.ruinText(e.home or e.cid)if a8 then k=b.wrap(a8,k,444,28)+14 end
end
k=b.wrap(bS(h.x),k,444,30)+24
for t,E in ipairs(h.o)do
b.btn(8,k,464,68,G(E[1]),function()if j.choose(t)then b.screen=o.S(b.hero)and'place'or'map'end
end)k=k+78
end
if not(e.ch==1 and#h.o==1)and h.done then
b.btn(8,k+10,464,54,d('úWÙLG&ö'),function()e.off=true;j.pending=false;b.screen=o.S(b.hero)and'place'or'map'end)
elseif e.ch==1 then
b.btn(8,k+10,464,54,d('Ğ–ÙdCöQ'),function()e.off=true;j.pending=false;e.pend=false;b.screen=o.S(b.hero)and'place'or'map'end)end
end
local function dt()local a=b.person
local e,h=j.s,j.chapter()
b.header(d('Ğ˜G&L ù='),j.originTitle())local k=76
if e and h then
b.bold(16,k,G(j.def().t),448,22)k=b.wrap(bS(h.x),k+32,444,23,7)+6
if not e.pend then
b.line(14,k,466,k)k=b.wrap(d('÷: ')..j.aimText(),k+8,444,26)+8
end
if e.off then
b.btn(8,k,464,56,d('õNÎHeæLG&'),function()e.off=false;if e.pend then j.pending=true;b.screen='story'end end)k=k+64
elseif not e.ended then
local bC=e.cid and not am(e.cid)and h.aim and G(h.aim):find('{c}',1,true)
if bC then
b.btn(8,k,228,56,d('sMXH^òÊ'),function()b.sel=o.cityHex(e.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bC and 244 or 8,k,bC and 228 or 464,56,d('úWÙLG&ö'),function()e.off=true end)
k=k+64
end
end
for x,cS in ipairs(j.traitLines(a))do
if k<520 then
b.bold(16,k+4,cS[1],448,19)k=b.wrap(cS[2],k+30,444,22)+6
end
end
if j.goal>0 then
local w,p=j.goalProgress()b.bold(16,k+8,d('Ğ¦ : ')..j.goalTitle()..(j.goalDone and d('ztRÎ*')or''),448,20)
b.box(16,k+40,330,18)b.ink(18,k+42,I(326*K(w/p,0,1)),14)b.text(354,k+38,b.num(I(w))..' / '..b.num(p),110,18)k=k+68
end
b.btn(8,D(620,k+6),464,56,j.goal>0 and d('÷ïUH ù=')or d('ìIH ù= U'),b.go('goals'))
b.bottom(b.go('deals'))end
local function du()b.header(d('Ğ¦ '),d('Ğ•Áğ^OhÜCIUù'))for y,ae in ipairs(a9)do
local k=70+(y-1)*61
local w,p=j.goalProgress(y)b.card(8,k,464,57,function()j.goal,j.goalDone=y,false;b.dirty=true;b.screen='fate'end)
if j.goal==y then b.box(11,k+3,458,51)end
b.bold(20,k+7,G(ae[1]),320,20)b.text(20,k+32,G(ae[2]),320,17)b.text(346,k+18,b.num(I(w))..' / '..b.num(p),118,18,true)end
b.bottom(b.go('fate'))end
local function dy()local n=u.pending
if not n then b.screen=o.S(b.hero)and'place'or'map';return end
local t=S[n.k]local i=n.cid or n.seen or o.S(b.hero)or 1
local l=o.Cities()[i]b.header(G(t.t),n.co and o.title(o.Countries()[n.co])or o.title(l))local k=b.wrap((G(t.x):gsub('{c}',o.title(l))),92,444,30)+14
b.line(14,k,466,k)k=b.wrap(G(t.e),k+12,444,26)+20
for y,E in ipairs(t.o)do
b.btn(8,k,464,68,G(E[1]),function()local bM=s.tx(function()if E[2]and E[2](b.person,{cid=i,left=n.left})==false then return false end
u.pending=nil
if b.Habit then b.Habit.world(n.k,y)end
return true
end)if bM then
local af=b.Week and b.Week.lastReport
b.screen=af and not af.seen and'week_report'or(o.S(b.hero)and'place'or'map')end
end)k=k+78
end
end
local function cN()j.s,j.pending,j.goal,j.goalDone,j.mods,j.origin=nil,false,0,false,{},1
u.list,u.pending,u.next,u.news,u.last={},nil,25,nil,nil
end
s.reg('story',{pickTown=j.pickTown,begin=j.begin,city_mod=dg,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=K((a.stress or 0)+2,0,100)end
j.check()end,week_end=ey,reset=cN,extra=function()return{o=j.origin,s=j.s,g=j.goal,gd=j.goalDone,m=j.mods,e=u.list,n=u.next,w=u.news,l=u.last,p=u.pending and u.pending.k,ps=u.pending and u.pending.seen}
end,setExtra=function(v)cN()j.origin,j.s,j.goal,j.goalDone=v.o or 1,v.s,v.g or 0,v.gd or false
j.mods,u.list,u.next,u.news,u.last=v.m or{},v.e or{},v.n or(b.elapsed or 0)+25,v.w,v.l
if not av[j.origin]then j.origin=1 end
if j.s and not aZ[j.s.id]then j.s=nil end
for y=#u.list,1,-1 do if not S[u.list[y].k]then table.remove(u.list,y)end end
for x,n in ipairs(u.list)do if n.k==v.p then u.pending=n;n.seen=v.ps end end
j.pending=(j.s and j.s.pend and not j.s.off)or false
end,deal_cards=function(W)local e=j.s
if e and not e.ended and not e.off then
W[#W+1]={G(j.def().t)..': '..j.aimText(),function()b.screen=e.pend and'story'or'fate'end}end
if j.goal>0 then
local w,p=j.goalProgress()W[#W+1]={d('Ğ¦: ')..j.goalTitle()..' Â· '..(j.goalDone and d('ÚRÎ*')or(b.num(I(w))..' / '..b.num(p))),b.go('fate')}
else
W[#W+1]={d('Ğ¦= UÆÉI+'),b.go('goals')}end
for x,n in ipairs(u.here(o.S(b.hero)or 0))do
W[#W+1]={G(S[n.k].t)..d(': ÿÁ ')..n.left..d(' .'),function()b.err=G(S[n.k].e)end}
end
end,screens={origin=dv,story=dw,fate=dt,goals=du,world_event=dy},})
end
