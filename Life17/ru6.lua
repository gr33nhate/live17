local l=L17
do
local b=l.V
local A,y,p,B,H=l.math.fl,l.math.min,l.math.max,l.math.round,l.math.clamp
local c,Z,af=b.L,b.esc,b.unesc
local o,ag=b.World,b.Civic
local C={{1,'–†—ã–Ω–æ—á–Ω—ã–π –ª–∞—Ä—ë–∫','Market stall',120,1,50,3,6,25,12,5,0,false},
{2,'–ú–∞–≥–∞–∑–∏–Ω','Retail shop',380,2,45,4,8,45,18,8,1,false},{3,'–ú–∞—Å—Ç–µ—Ä—Å–∫–∞—è','Craft workshop',420,3,30,5,9,35,14,9,2,false},{4,'–§–∞–±—Ä–∏–∫–∞','Factory',1600,4,48,6,10,80,28,18,3,false},{5,'–ü—Ä–æ–º—ã—à–ª–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥','Industrial plant',4200,6,70,7,11,160,55,35,5,false},
{6,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ç–æ—Ç–∞–ª–∏–∑–∞—Ç–æ—Ä','Underground bookie',160,2,35,2,7,18,0,6,1,true},{7,'–†–æ—Å—Ç–æ–≤—â–∏—á–µ—Å–∫–∞—è –∫–∞—Å—Å–∞','Shadow loan office',260,2,45,2,8,22,0,8,1,true},{8,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ü–µ—Ö','Bootleg workshop',480,3,50,3,8,35,10,12,2,true},{9,'–£–Ω–∏–≤–µ—Ä–º–∞–≥','Department store',3200,2,45,4,8,130,40,28,6,false},
}local aS={{1,'–ú–µ—Ç–∞–ª–ª–æ–æ–±—Ä–∞–±–æ—Ç–∫–∞','Metalworks','–ß—É–≥—É–Ω, –ø—Ä–æ–∫–∞—Ç –∏ –º–µ–¥—å','Cast iron, steel & copper',{'–ö–∞—Å—Ç—Ä—é–ª–∏ –∏ –ø–æ—Å—É–¥–∞','–û—Ç–æ–ø–∏—Ç–µ–ª—å–Ω—ã–µ –±–∞—Ç–∞—Ä–µ–∏','–ò–Ω—Å—Ç—Ä—É–º–µ–Ω—Ç –∏ —Å—Ç–∞–Ω–∫–∏'},{'Cookware & pots','Heating radiators','Tools & machinery'},3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
{2,'–¢–µ–∫—Å—Ç–∏–ª—å –∏ –∫–æ–∂–∞','Textiles & Leather','–•–ª–æ–ø–æ–∫, —à–µ—Ä—Å—Ç—å –∏ –∫–æ–∂–∞','Cotton, wool & hides',{'–ü–æ—Å—Ç–µ–ª—å–Ω–æ–µ –±–µ–ª—å—ë','–í–µ—Ä—Ö–Ω—è—è –æ–¥–µ–∂–¥–∞','–ö–æ–∂–∞–Ω–∞—è –æ–±—É–≤—å –∏ —Å—É–º–∫–∏'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
{3,'–î–µ—Ä–µ–≤–æ –∏ –º–µ–±–µ–ª—å','Wood & Paper','–ö—Ä—É–≥–ª—ã–π –ª–µ—Å –∏ –¥–æ—Å–∫–∏','Timber & planks',{'–¢–∞—Ä–∞ –∏ –¥–æ—Å–∫–∏','–î–æ–º–∞—à–Ω—è—è –º–µ–±–µ–ª—å','–ë—É–º–∞–≥–∞ –∏ –æ—Ç–¥–µ–ª–∫–∞'},{'Crates & lumber','Home furniture','Paper & joinery'},4,{[13]=true,[23]=true,[24]=true}},{4,'–ü–∏—â–µ–≤–æ–π –∫–æ–º–±–∏–Ω–∞—Ç','Food Processing',
'–ó–µ—Ä–Ω–æ, —Ä—ã–±–∞ –∏ –º—è—Å–æ','Grain, fish & meat',{'–ú—É–∫–∞, —Ö–ª–µ–± –∏ –∫—Ä—É–ø—ã','–ö–æ–Ω—Å–µ—Ä–≤—ã –∏ –∫–æ–ª–±–∞—Å—ã','–ö–æ–Ω–¥–∏—Ç–µ—Ä—Å–∫–∞—è –∏ –Ω–∞–ø–∏—Ç–∫–∏'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},8,{[17]=true,[22]=true,[25]=true}},{5,'–≠–ª–µ–∫—Ç—Ä–æ—Ç–µ—Ö–Ω–∏–∫–∞ –∏ –∞–≤—Ç–æ','Electrics & Auto',
'–°–≤–∏–Ω–µ—Ü, –∫–∞–±–µ–ª—å –∏ —Ä–µ–∑–∏–Ω–∞','Lead, cable & rubber',{'–ê–∫–∫—É–º—É–ª—è—Ç–æ—Ä—ã –∏ –±–∞—Ç–∞—Ä–µ–∏','–ü—Ä–∏–±–æ—Ä—ã –∏ –Ω–∞—Å–æ—Å—ã','–ê–≤—Ç–æ–∑–∞–ø—á–∞—Å—Ç–∏ –∏ –º–æ—Ç–æ—Ä—ã'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}local bO={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}local O={{1,'–ú–ª–∞–¥—à–∏–π —É–ø—Ä–∞–≤–ª—è—é—â–∏–π','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'–ù–∞—á–∞–ª—å–Ω–∏–∫ –ø—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–∞','Operations manager',64,44,0.96,1.08,3,0.50},{3,'–ö–æ–º–º–µ—Ä—á–µ—Å–∫–∏–π –¥–∏—Ä–µ–∫—Ç–æ—Ä','Executive director',92,76,0.85,1.22,5,0.25},}local bR={'–î–µ–º–ø–∏–Ω–≥ (—Å–±—ã—Ç+)','–†—ã–Ω–æ—á–Ω–∞—è —Ü–µ–Ω–∞','–ü—Ä–µ–º–∏—É–º (–º–∞—Ä–∂–∞+)'}
local bQ={}local e={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=C,}function e.retail(a)return a.fmt<=2 or a.fmt==9 end
local function V(a)return b.Plant and b.Plant.has(a)end
function e.branchDef(s)return aS[s or 1]or aS[1]end
function e.branchName(s)local m=e.branchDef(s);return c(m[2],m[3])end
function e.rawName(s)local m=e.branchDef(s);return c(m[4],m[5])end
function e.activeProductsLine(a)
if a.illegal then return c('–¢e]R√E')end
if V(a)then return b.Plant.line(a)end
local m=e.branchDef(a.prof or 1)local D=b.ru and m[6]or m[7]local c6=H(a.level or 1,1,3)local N={}for x=1,c6 do N[#N+1]=D[x]end
return table.concat(N,' + ')
end
function e.nextWorkshopProduct(a)local m=e.branchDef(a.prof or 1)local D=b.ru and m[6]or m[7]local cI=(a.level or 1)+1
return D[cI]or c('–úPUZ¯ JU')end
function e.optimalStaff(a)if V(a)then return b.Plant.stats(a).slots end
local j=C[a.fmt]or C[1]return p(1,j[5]*(a.level or 1))end
function e.workerWeeklyWage(a)local n=o.Cities()[a.cid]return H(B((ag.meanWeeklyWage(n)or 34)*0.58),14,38)end
function e.cityProducesBranch(h,s)local g=o.Cities()[h]
if not g or g.ghost then return false,nil end
local m=e.branchDef(s)if g.now>0 and g.items then
for z=1,y(3,#g.items)do
local at=g.items[z]if m[9][at]then return true,o.goods(at)end
end
end
local ak=g.cells[1]if s==1 and o.oreAt(ak)then return true,c('–úN= ƒ[/O')end
if s==2 and(o.B(ak)==3 or o.farmAt(ak))then return true,c('–úN∆VÿœL X')end
if s==3 and o.B(ak)==1 then return true,c('–úN= zM')end
if s==4 and(o.farmAt(ak)or o.B(ak)==2)then return true,c('–úN∆V—ÑP')end
return false,nil
end
function e.scanSupplyChain(h,s)local cw,cv=e.cityProducesBranch(h,s)local bp,bq,aV=nil,nil,999
local br=o.Cities()[h]if br then
local c8,da=o.xy(br.cells[1])for be,aK in ipairs(o.Cities())do
if be~=h and not aK.ghost then
local w,cp=e.cityProducesBranch(be,s)if w then
local c9,db=o.xy(aK.cells[1])local j=math.abs(c8-c9)+math.abs(da-db)if j<aV then aV,bp,bq=j,be,cp end
end
end
end
end
return{localOk=cw,localGood=cv,neighborCid=bp,neighborGood=bq,neighborDist=aV}
end
function e.effectiveSupplyCosts(a)local r,m,g=e.supplyBase(a)if V(a)then r=p(1,B(r*b.Plant.stats(a).raw))end
return r,m,g
end
function e.supplyBase(a)local j=C[a.fmt]or C[1]if a.illegal then return a.unitCost,a.delivery,c('–¢eÛVM=')end
if(a.supplyMode or 0)==0 then return a.unitCost,a.delivery,c('–ë ')end
local aJ=(a.mgrTier and O[a.mgrTier])and O[a.mgrTier][6]or 1.0
local F=e.scanSupplyChain(a.cid,a.prof or 1)if a.supplyMode==1 then
if F.localOk then
return p(1,B(j[7]*0.75*aJ)),0,c('–ú ¡ (-25%)')else
return p(1,B(j[7]*1.25*aJ)),a.delivery,c('¿—â (+25%)')end
else
if F.neighborCid then
local aK=o.Cities()[F.neighborCid]local cq=b.Transit and#b.Transit.vehicles>0
local b8=cq and p(2,B(F.neighborDist*0.6))or p(5,B(F.neighborDist*1.3))return p(1,B(j[7]*0.72*aJ)),b8,c('ˇ  . ')..o.title(aK)else
return p(1,B(j[7]*1.18*aJ)),a.delivery,c('˛ ')
end
end
end
function e.hasFirmIn(h)for t,a in ipairs(e.firms)do if a.cid==h and a.cond>0 then return true end end
return false
end
function e.raidRiskPct(a)if not a or not a.illegal or a.conserved or a.cond<=0 then return 0 end
local n=o.Cities()[a.cid]local cV=(n and n.d and n.d.safe)or 5
return H(cV*5+8-(a.level or 1)*4,5,48)end
function e.listManagerCandidates(h)local N={}for aQ=1,3 do
local ax=O[aQ]local aa=ag.mayor({originId=h*19+aQ*11})N[aQ]={tier=aQ,name=aa,role=c(ax[2],ax[3]),exp=ax[4],salary=ax[5],maxShops=ax[8],
}end
return N
end
function e.hireManager(a,W)if not a then return false end
return l.tx(function()if not W then
a.hasManager=false;a.mgrTier=0;a.mgrName='';a.mgrPay=0
else
a.hasManager=true;a.mgrTier=W.tier;a.mgrName=W.name;a.mgrPay=W.salary
b.log(c('˝'),c('ˆ ˚'..a.name..'¸  ı—â '..W.name..' ( '..W.exp..', $'..W.salary..'/).'))end
return true
end)end
function e.openNew(h,I,ct,b7,cl,aW)
local f=b.person;local n=o.Cities()[h];local j=C[I]if not f or not n or n.ghost or not j then return false,c('˘')end
local by=ct or 0
local bl=j[4]+by
if f.cash<bl then return false,c('˘ ')..b.dollars(bl)end
local b1=o.Countries()[n.country].rate or 5
local a8=j[13]and not cl
local s=aW or e.chosenBranch or 1
return l.tx(function()f.cash=f.cash-bl
local M=e.nextId;e.nextId=e.nextId+1
local F=e.scanSupplyChain(h,s)
local bZ=aW==nil and 0 or((not F.localOk and F.neighborCid)and 2 or 1)local aa=b7 or((a8 or I==9 or I<=2)and c(j[2],j[3])or(c(j[2],j[3])..' ¬∑ '..e.branchName(s)))local a={id=M,cid=h,fmt=I,prof=s,name=aa,cash=by,stock=0,
unitCost=j[7],sellPrice=j[8],priceMode=2,supplyMode=bZ,rent=j[9],delivery=j[10],upkeep=j[11],taxPct=a8 and 0 or H(B(b1*0.25),3,12),workers=aW==nil and j[12]or p(1,j[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=120,conserved=false,cond=9,level=1,illegal=a8,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}e.firms[#e.firms+1]=a
e.selIdx=#e.firms
if b.log then b.log(c('˛'),c('˙: '..aa..'  . '..o.title(n)..'.'))end
return true,a
end)end
function e.acquireExisting(h,z,ap,bX)local f=b.person;local n=o.Cities()[h]if not f or not n or n.ghost or not n.business or not n.business[z]then return false,c('˙—äDfNe')end
for t,a3 in ipairs(e.firms)do
if a3.cid==h and a3.acqK==z and a3.acqU==ap then return false,c('–£ËÈ=zÀA')end
end
local t,t,t,bt,b4=ag.company(n,z,ap)local I=z==13 and 5 or 2
local j=C[I]local aT=bX or B(j[4]*(b4 and 0.55 or 1.15)*p(2,bt)/8)if f.cash<aT then return false,c('ˇEe= ¯=s')..b.dollars(aT)end
local bv=(z==13 and n.items and bO[n.items[1]])or e.chosenBranch or 1
return l.tx(function()f.cash=f.cash-aT
local M=e.nextId;e.nextId=e.nextId+1
local aa=z==13 and(c('ˇ ˚')..o.product(n,1)..'¬ª')or select(2,ag.shopProfile(n,ap))
local a={id=M,cid=h,fmt=I,prof=bv,name=aa,cash=80,stock=20,unitCost=j[7],sellPrice=j[8],priceMode=2,supplyMode=1,rent=0,delivery=j[10],upkeep=j[11],taxPct=5,workers=j[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=160,
conserved=false,cond=p(3,bt),level=1,illegal=false,acqK=z,acqU=ap,lastSales=0,lastProfit=0,lastEvent='',}e.firms[#e.firms+1]=a
e.selIdx=#e.firms
if b.Town then b.Town.touch();b.Town.settle(h)end
if b.log then b.log(c('tÿMK~'),c('˝ ˚'..aa..'¸ (: '..e.branchName(bv)..').'))end
return true,a
end)end
function e.upgradeCost(a)local j=C[a.fmt]or C[1]return B(j[4]*0.60*(a.level or 1))end
function e.upgradeFirm(a)local f=b.person
if not a or a.cond<=0 then return false,c('¿f+÷VZœH')end
if(a.level or 1)>=5 then return false,c('ˆV¯L JUjË‹œ (–£.5)!')end
local G=e.upgradeCost(a)if f.cash<G then return false,c('˘TAÏ“*V')..b.dollars(G)end
local cG=e.nextWorkshopProduct(a)return l.tx(function()f.cash=f.cash-G
if V(a)then b.Plant.grow(a)else a.level=(a.level or 1)+1 end
a.cond=y(10,(a.cond or 8)+2)a.lastEvent=(a.level<=3 and not a.illegal)and c('˙ –¶ ‚Ññ'..a.level..': '..cG..'!')or c('–† —â (–£.'..a.level..')!')
if b.log then b.log(c('–†'),a.name..' ‚Äî '..a.lastEvent)end
return true
end)end
function e.liquidationValue(a)if not a then return 0 end
local j=C[a.fmt]or C[1]local ci=B(j[4]*(1+((a.level or 1)-1)*0.4)*(p(0,a.cond)/10.0)*0.55)
local cY=B((a.stock or 0)*(a.unitCost or 2)*0.8)return p(0,(a.cash or 0)+cY+ci)end
function e.closeAndSellFirm(aG)local a=e.firms[aG];local f=b.person
if not a or not f then return false end
local T=e.liquidationValue(a)return l.tx(function()
f.cash=f.cash+T
if b.Under and b.Under.bookie and b.Under.bookie.cid==a.cid and a.fmt==6 then
b.Under.bookie=nil
end
if b.log then b.log(c('¿E[K~'),c('ˇ   ˚'..a.name..'¸ ( +$'..T..').'))end
table.remove(e.firms,aG)e.selIdx=H(e.selIdx,1,p(1,#e.firms))return true,T
end)end
function e.transferCash(a,Y)local f=b.person
if not a or not f or Y==0 then return false end
if Y>0 and f.cash<Y then return false,c('˘V@&OKeAÏ“*')end
if Y<0 and a.cash<(-Y)then return false,c('ˆ MK~»eV—çHB')end
return l.tx(function()f.cash=f.cash-Y
a.cash=a.cash+Y
return true
end)end
function e.buyBatch(a,bj)
if not a or a.cond<=0 or bj<=0 then return false end
local aA=(a.supplyMode or 0)==0 and a.unitCost or select(1,e.effectiveSupplyCosts(a))local G=bj*aA
if a.cash<G then return false,c('˘TA MV')..b.dollars(G)end
return l.tx(function()
a.cash=a.cash-G
a.unitCost=aA
a.stock=(a.stock or 0)+bj
return true
end)end
function e.payFrom(a,U)local f=b.person
local r=H(a.cash,0,U);a.cash=a.cash-r;U=U-r
local m=H(f.cash,0,U);f.cash=f.cash-m;U=U-m
a.cash=a.cash-U
end
local aY
local function cA(a,q)if b.jailed and b.jailed()then return false end
if e.pendingEvent or a.illegal or e.retail(a)or a.conserved then return false end
local cC=(a.mgrTier and O[a.mgrTier])and O[a.mgrTier][9]or 1.0
local b3=B(14*cC*(V(a)and b.Plant.stats(a).calm or 1))
if b.rollHero(100)>b3 then return false end
local au=b.rollHero(3)e.pendingEvent=aY(a,au)e.pendingEvent.kind=au
if q then q.stopReason=e.pendingEvent.title end
return true
end
aY=function(a,au)local f=b.person
if au==1 then
return{firmId=a.id,title=c('–ß¿A ¯q –¢I€jB&M!'),desc=c('˘  ˚'..a.name..'¸ ı     ! –¶ ,    :'),
opts={{c('˙~ŒAI„,QBLÏ (-$85)'),function()l.tx(function()e.payFrom(a,85)a.lastEvent=c('˙~‡T z‡UVI√‡SLp—â&B&Y')
b.log(c('–ß¿^p]Õ'),a.name..': '..a.lastEvent)e.pendingEvent=nil
end)end},{c('˜F^AŸBiS”√‡S (-$15W+B[!)'),function()l.tx(function()e.payFrom(a,15);a.cond=p(1,a.cond-1)
a.lastEvent=c('–¶A—â¡‹MQi”⁄T!')if b.rollHero(100)<=50 and b.EduLaw then
b.EduLaw.openCase(a.cid,c('‰ƒ“URI∆ ƒ['),180,14,4)end
b.log(c('˜'),a.name..c('sXAL¯ıQVI HM!'))
e.pendingEvent=nil
end)end},}}elseif au==2 then
return{firmId=a.id,title=c('–ß¿q ˆSIUA ¯!'),desc=c('˘   ˚'..a.name..'¸  ! ˙   :'),
opts={{c('Ó@Fd+ÔLpUF —âH (-$70,BNB~)'),function()l.tx(function()e.payFrom(a,70)a.lastEvent=c('tdNEQeW¯By¡ (-$70)')
b.log(c('¿'),a.name..': '..a.lastEvent)e.pendingEvent=nil
end)end},{c('–¢ŒB· ($0qBS+B¡LQNI[ıB&≈)'),function()l.tx(function()a.stock=0;a.cond=p(1,a.cond-3)
a.lastEvent=c('˜SrB~B,B&≈RSrJ (-3BN.)!')b.log(c('¿'),a.name..': '..a.lastEvent)e.pendingEvent=nil
end)end},}}else
return{firmId=a.id,title=c('˝—ÑJq –£EZB&≈”√ﬁ'),
desc=c('˜ ˚'..a.name..'¸ ı   $40  ¡ ,   :'),opts={{c('ˆ ı  (-$40,  +20%)'),function()
l.tx(function()e.payFrom(a,40);a.boost=1
a.lastEvent=c('¿r· ~‡= ‚Äîd+Ô[CPÛU~C~!')e.pendingEvent=nil
end)end},{c('–ñ¡NY‹MZF (EH ¯^Dfı!)'),function()
l.tx(function()a.idle=1
a.lastEvent=c('–¶›HÀDfıL-ZpyH≈!')b.log(c('˜'),a.name..': '..a.lastEvent)e.pendingEvent=nil
end)end},}}end
end
function e.bankrupt(a,q)a.cond=0;a.stock=0;a.conserved=true
a.lastEvent=c('˛ ˚'..a.name..'¸ .')b.log(c('–ë'),a.lastEvent)if q then q.stopReason=a.lastEvent end
end
function e.setConserved(a,cL)local f=b.person
if cL then return l.tx(function()a.conserved=true;a.rest=0;a.lastEvent=c('˛XpiEËTsI‘’DO.');return true end)end
if a.cond<2 then return false,c('˜=„~ ri:R√ƒ’@UVIH.')end
if f.cash<30 then return false,c('˘T $30^‹œ÷.')end
return l.tx(function()f.cash=f.cash-30;a.conserved=false;a.lastEvent=c('˛XBT@‹œH.');return true end)
end
function e.repairCost(a)return p(8,B((C[a.fmt]or C[1])[4]*0.05))end
function e.repair(a)local f,g=b.person,e.repairCost(a)if a.cond>=10 then return false,c('˙√ƒ’@UAQ.')end
if f.cash+p(0,a.cash)<g then return false,c('˘ ')..b.dollars(g)end
return l.tx(function()e.payFrom(a,g);a.cond=y(10,a.cond+2);return true end)end
function e.stepFirmWeek(a,E,q)if not a or a.cond<=0 then return 0 end
local n=o.Cities()[a.cid]if not n or n.ghost or a.conserved then
a.rest=(a.rest or 0)+1
if a.rest%4==0 or not n or n.ghost then a.cond=p(0,a.cond-1)end
a.lastSales=0;a.lastProfit=0
return 0
end
local cs=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
local cr=o.C(b.hero)~=n.country
if(cs or cr)and not a.hasManager then
local S=a.rent+a.upkeep+(a.workers or 0)*e.workerWeeklyWage(a)a.cash=a.cash-S
a.lastSales=0;a.lastProfit=-S
a.lastEvent=c('˘YANK~sI‘ -$')..S
if q then q.bizProfit=(q.bizProfit or 0)-S end
if a.cash<-55 then e.bankrupt(a,q)end
return a.lastProfit
end
local j=C[a.fmt]or C[1]
local R=e.optimalStaff(a)local bK=j[6]local u=E==nil and V(a)and b.Plant.stats(a)or nil
local bb=u and u.cap or R*bK
local bF=(not a.hasManager and o.S(b.hero)==a.cid and(a.fmt<=3 or a.fmt==9))and 1 or 0
local aE=y(R,(a.workers or 0)-(E==nil and b.Works and b.Works.away(a)or 0)+bF)if E~=nil and aE==0 then aE=R end
local av=u and A(bb*aE/R)or aE*bK
local aI=1.0
if u then
local cE=(a.hasManager and({2,3,12})[a.mgrTier]or 1)+u.order
if u.teams>cE then aI=0.62 end
elseif E==nil and(a.level or 1)>=2 and not a.illegal then
local cz=(a.hasManager and a.mgrTier and O[a.mgrTier])and O[a.mgrTier][8]or 1
if(a.level or 1)>cz then
aI=0.62
end
end
local P,aj=a.unitCost,a.delivery
if E==nil then
P,aj=e.effectiveSupplyCosts(a)if u then aj=A(aj*u.del)end
if b.Town and b.Town.store(a)then aj=A(aj/2)end
if a.illegal then
local cT=e.raidRiskPct(a)if b.rollHero(100)<=cT then
local bJ=p(0,a.cash)a.cash=0;a.stock=0;a.cond=p(0,a.cond-4);a.conserved=true
a.lastSales=0;a.lastProfit=-bJ
a.lastEvent=c('˙–ë–õ–êˆ–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..bJ..'!')
b.log(c('˙'),a.name..': '..a.lastEvent)if b.EduLaw then b.EduLaw.openCase(a.cid,c('˘zÔ*∆›'),90+(a.level or 1)*30,21,3)end
if q then q.stopReason=a.lastEvent end
return a.lastProfit
end
end
if a.hasManager and a.stock<av and a.cash>=P*5 then
local bg=y(av-a.stock,A((a.cash*0.72)/P))if bg>0 then
a.cash=a.cash-bg*P
a.unitCost=P
a.stock=a.stock+bg
end
end
if bF==1 and b.person and a.stock<av*0.5 then
local ab=y(av,A(p(0,a.cash+25)*0.8/p(1,P)))
if ab>0 then a.cash=a.cash-ab*P;a.unitCost=P;a.stock=a.stock+ab end
end
cA(a,q)end
local ch=A(bb*(a.cond/10.0))local cS=(a.fmt>=4 and not a.illegal and not(u and u.power)and((n.power or 70)<40 or b.Works and b.Works.lacks(a.cid,15)))and 0.5 or 1.0
local aH=A(y(a.stock,y(ch,av))*cS*aI)local ai=1.0
if E==nil then
if(a.idle or 0)>0 then a.idle=a.idle-1;aH=0 end
if(a.boost or 0)>0 then a.boost=a.boost-1;ai=1.2 end
if b.Events and b.Events.bizMult then ai=ai*b.Events.bizMult(a)end
if u then aH=A(y(aH*u.work,a.stock))end
if a.deal then ai=ai*a.deal.m;a.deal.w=a.deal.w-1;if a.deal.w<=0 then a.deal=nil end end
a.wear=(a.wear or 0)+(u and u.wear or 1)if a.wear>=13 then a.wear=0;a.cond=p(1,a.cond-1)end
end
local cu=E~=nil and 0 or u and u.val or(((a.level or 1)-1)*2)
local aM=a.priceMode or 2
local cW=E~=nil and a.sellPrice or((aM==1 and p(P+1,j[8]-1)or aM==3 and(j[8]+3)or j[8])+cu)local cQ=aM==1 and 1.28 or aM==3 and 0.74 or 1.0
local cD=(a.hasManager and a.mgrTier and O[a.mgrTier])and O[a.mgrTier][7]or 1.0
local bC=1.0
if E==nil then
local cx=(b.Politics and b.Politics.cityTax and b.Politics.cityTax[a.cid])or 10
local c1=cx>14 and 0.82 or 1.0
local bD=b.rollHero(100)bC=(bD<=20 and 0.50 or bD>=82 and 1.25 or 1.0)*c1
end
local bY=E or A((u and u.dem or bb)*bC*cQ*cD*ai)local ao=y(aH,p(0,bY))local bs=ao*a.unitCost
a.stock=a.stock-ao
local az=ao*cW
local aR=e.workerWeeklyWage(a)
local a9=(a.workers or 0)*aR+(a.hasManager and(a.mgrPay or 30)or 0)local c0=a.illegal and 0 or B(az*(a.taxPct or 5)/100.0)local b9=ao>0 and(E~=nil and a.delivery or aj)or 0
local as=a9+a.rent+b9+a.upkeep+c0+(u and u.keep or 0)
a.lastTax=nil
if E==nil and not a.illegal then
local at=az-bs-as
local al=B(p(0,at-250)*0.25+p(0,at-1000)*0.2)if al>0 then as=as+al;a.lastTax=al end
end
a.cash=a.cash+az-as
a.lastSales=az
a.lastProfit=az-bs-as
if E==nil then
if ao==0 and(a.workers or 0)>0 then
a.lastEvent=c('¿:    ,  ˇ¿  (-$'..a9..') !')elseif(a.workers or 0)>R then
a.lastEvent=c('–õ : '..((a.workers or 0)-R)..' . ( –§˙–¢)!')
elseif(a.level or 1)>=2 and aI<1.0 then
a.lastEvent=c('–¶ '..a.level..',   ı—â ( ˝¿˛)!')else
a.lastEvent=c('¿ '..ao..' . ¬∑ –§˙–¢ -$'..a9)
end
end
local a1=0
if E==nil and a.autoDiv and a.cash>(a.reserve or 120)and b.person then
a1=a.cash-(a.reserve or 120)a.cash=a.reserve or 120
b.person.cash=b.person.cash+a1
end
if q then
q.bizProfit=(q.bizProfit or 0)+a.lastProfit
q.bizDivs=(q.bizDivs or 0)+a1
end
if E==nil and a.cash<-55 then
e.bankrupt(a,q)end
return a.lastProfit
end
function e.equity(a)return(a.cash or 0)+(a.stock or 0)*(a.unitCost or 0)end
function e.getOwnedOverride(h,z,ap)for t,a in ipairs(e.firms)do
if a.cid==h and a.acqK==z and a.acqU==ap and a.cond>0 then
return{annualSales=(a.lastSales or 0)*52,condition=a.cond}end
end
return nil
end
function e.getNewFirmsCityDelta(h,b5)local a4,a5=0,0
for t,a in ipairs(e.firms)do
if a.cid==h and a.acqK==0 and not a.illegal and not a.conserved and a.cond>0 then
local bo=(a.lastSales or 0)*52
a4=a4+bo
a5=a5+A(bo*(b5 or 5)/100)end
end
return a4,a5
end
local function ae(ck)return function()local w,i=ck();b.err=not w and i or nil end end
local function cf()local h=o.S(b.hero);local n=o.city(b.hero);local f=b.person
if h and n and n.ghost then h=nil end
b.header(c('˜¡ '),c('˝¡ ')..b.dollars(f.cash))b.tabs({c('–ú¡'),c('˙'),c('¿')})if b.filter==1 then
if#e.firms==0 then
b.wrap(c('˜]SK~QMDOG‰„F iTB ~Mp $200:RÏÀRTS…XMLDVrO”√ﬁGˆ~M ˚˙œFÌ'),216,444,26)else
e.selIdx=H(e.selIdx,1,#e.firms)local a=e.firms[e.selIdx]local aA,t,c_=e.effectiveSupplyCosts(a)local R=e.optimalStaff(a)
local aR=e.workerWeeklyWage(a)local cN=(a.workers or 0)*aR+(a.hasManager and(a.mgrPay or 0)or 0)local co=o.Cities()[a.cid]b.card(8,206,464,152)b.bold(16,212,a.name,#e.firms>1 and 330 or 444,20)if#e.firms>1 then
b.btn(358,210,106,40,e.selIdx..' / '..#e.firms..' ‚Ä∫',function()e.selIdx=(e.selIdx%#e.firms)+1 end)
end
b.text(16,240,o.title(co)..' ¬∑ '..e.activeProductsLine(a),336,17)b.text(16,264,c('˝ ')..b.dollars(a.cash)..c(' ¬∑  ')..a.stock..c('qpDfı ')..b.dollars(a.lastProfit),444,18)b.text(16,290,c('–† ')..(a.workers or 0)..c('  ')..R..(b.Works.away(a)>0 and c(' (=BEV')..b.Works.away(a)..')'or'')..c('q X@V$')..cN..c('qB&≈ ')..a.cond..'/10',444,18)
b.wrap(a.conserved and a.cond>0 and c('˛XpœHLDVI√&O.')or a.lastEvent~=''and a.lastEvent or c('–òHQhAQf*U.'),316,444,19,2)if a.cond>0 and a.conserved then
b.btn(8,368,464,60,c('˙œFBT@q $30'),ae(function()return e.setConserved(a,false)end))
b.btn(8,436,464,60,c('–† ¬∑ $')..e.repairCost(a),ae(function()return e.repair(a)end))b.btn(8,504,464,60,c('˝yL›['),b.go('biz_cash'))elseif a.cond>0 then
b.btn(8,366,228,54,c('–£]JF”√‡S'),function()
if(a.workers or 0)>0 then l.tx(function()a.workers=a.workers-1 end)end
end)b.btn(244,366,228,54,c('‰Fq $')..aR..c('/'),function()if(a.workers or 0)>=R then b.err=c('–úNd*“DOsJU”√ﬁQ„dKe .');return end
l.tx(function()a.workers=(a.workers or 0)+1 end)end)b.btn(8,428,228,54,c('˜¡, 40 . ¬∑ $')..(40*aA),ae(function()return e.buyBatch(a,40)end))b.btn(244,428,228,54,a.illegal and c_ or(a.supplyMode==1 and c('˜¡: ')or a.supplyMode==2 and c('˜¡:È]T')or c('˜¡: '))..' $'..aA,function()
if not a.illegal then l.tx(function()a.supplyMode=(a.supplyMode==1)and 2 or 1 end)end
end)b.btn(8,490,228,54,(b.ru and bR or bQ)[a.priceMode or 2],function()l.tx(function()a.priceMode=((a.priceMode or 2)%3)+1 end)end)b.btn(244,490,228,54,a.hasManager and a.mgrName or c('‰FjIı—âS'),b.go('biz_mgr'))
b.btn(8,552,228,54,c('–† ¬∑ $')..e.repairCost(a),ae(function()return e.repair(a)end))b.btn(244,552,228,54,c('˝yL›['),b.go('biz_cash'))if V(a)then
b.btn(8,614,464,58,e.retail(a)and c('ˇ[U:‹ÕLÈ~≈')or c('ˇ[Us¯LR√ƒ’@U'),function()b.Plant.open(a)end)
elseif(a.level or 1)<5 then
local c3=e.upgradeCost(a)local bL=((a.level or 1)<3 and not a.illegal and(c('˘ ¯: ')..e.nextWorkshopProduct(a))or c('–†y+F i—âTF'))..' ¬∑ '..b.dollars(c3)b.btn(8,614,464,58,bL,function()
b.confirm(c('–†y+FKX?'),bL..c('Gt=’h”√ﬁLB¡G˜AHES ¯DejIı—â.'),ae(function()return e.upgradeFirm(a)end),c('–†'))
end)end
b.text(16,684,c('–òHDfJBﬁ&OhAQf*UjE.'),448,17)else
b.btn(8,420,464,60,c('¿E[FR◊≈q ')..b.dollars(e.liquidationValue(a)),function()e.closeAndSellFirm(e.selIdx)end)
end
end
elseif not h then
b.wrap(c('˙œFKX iT H*YA Î]QzU.'),216,444,26)elseif b.filter==2 then
local s=e.chosenBranch or 1
local dc=e.branchDef(s)local F=e.scanSupplyChain(h,s)
b.btn(8,206,464,56,c('˙: ')..e.branchName(s)..'  ‚Ä∫',function()e.chosenBranch=(s%#aS)+1 end)local k=b.wrap(c('˜¡: ')..e.rawName(s)..'. '..(F.localOk and(c('–ïFAÃEV(')..F.localGood..c('),^…OPFK“z.'))
or F.neighborCid and(c('ˆŒL G')..o.title(o.Cities()[F.neighborCid])..'.')or c('–¢*YÈ]T,wEË.')),270,444,23,3)+6
for z,x in ipairs({1,2,3,4,9})do
local j=C[x]local G=j[4]+80
b.btn(8,k+(z-1)*60,464,54,c(j[2],j[3])..' ¬∑ '..b.dollars(G)..(b.Power.needs(x)and(b.Power.granted(h,x,s)and c('q”r“T')or c('qB”r“U'))or j[12]>0 and(c('q”√ﬁ ')..j[12])or c('qdÊ”√ﬁ')),function()
if b.Power.needs(x)then b.Power.pick={f=x};b.screen='permit';return end
if f.cash<G then b.err=c('˘V@&O ')..b.dollars(G-f.cash);return end
b.confirm(c('˙: ')..c(j[2],j[3])..'?',e.branchName(s)..', '..o.title(n)..'. '..c('–¶ ')..b.dollars(G)..c(',LD $80 A MK~^B¡.'),function()
local w,i=e.openNew(h,x,80,nil,false,s)if w then b.filter=1 else b.err=i end
end,c('˙'))end)end
k=k+5*60
if n.business and n.business[13]and n.business[13].count>0 and k+54<=686 then
b.btn(8,k,464,54,c('ÓÿŒp]ÃE[s')..o.product(n,1),function()
local bI=b.Town.plan(h);for x=1,bI.n do local ay=bI[x];if ay.t=='obj'and ay.k==13 and ay.u==1 then b.Owner.go(h,x);return end end
b.err=c('ˇ]jË›[.')end)end
else
local k=b.wrap(c('‰XSDO,È*dNIG˘ MıDfıAi=R~@sM›¡WAydBŒ.'),214,444,25)+10
for aG,I in ipairs({6,7,8})do
local j=C[I]b.btn(8,k+(aG-1)*70,464,62,c(j[2],j[3])..' ¬∑ '..b.dollars(j[4]+60),function()b.confirm(c('˙œF«ZYTKX?'),c(j[2],j[3])..'. '..c('–†R~ÛADfıs')..e.raidRiskPct({illegal=true,cond=9,level=1,cid=h})..'%.',function()
local w,i=e.openNew(h,I,60)if w then
if I==6 and b.Under then b.Under.bookie={cid=h,licensed=false,cash=60,reserved=0}end
b.filter=1
else b.err=i end
end,c('˙'))end)end
end
b.bottom(b.go(h and'place'or'hero'))end
local function ce()
local a=e.firms[e.selIdx]if not a then b.screen='business';return end
b.header(c('–£ı—â'),a.name)local k=b.wrap(c('˜pÿOB¡Q…X”√ﬁLAf¡KX,QMAyDOAÃEÕ.'),74,444,24)+8
local cP={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local cO={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for x,g in ipairs(e.listManagerCandidates(a.cid))do
local aq=a.hasManager and a.mgrTier==g.tier
b.card(8,k,464,112)b.bold(16,k+8,g.name,320,20)b.text(16,k+36,g.role..' ¬∑ $'..g.salary..c('/'),320,17)b.wrap((b.ru and cP or cO)[x],k+62,444,20,2)
if aq then b.text(340,k+16,c(''),120,18,true)else b.btn(340,k+8,124,46,c('˘'),function()e.hireManager(a,g);b.screen='business'end)end
k=k+120
end
if a.hasManager then
b.btn(8,k+4,464,58,c('–£]JFjIı—âS'),function()e.hireManager(a,nil);b.screen='business'end)
end
b.bottom(b.go('business'))end
local function cc()local a=e.firms[e.selIdx];local f=b.person
if not a or not f then b.screen='business';return end
b.header(c('˝ '),a.name)b.bold(16,74,c('ˆ  ')..b.dollars(a.cash)..c('     ')..b.dollars(f.cash),448,22)
b.text(16,112,c('ˆXŒAKX'),448,18)b.text(16,206,c('ˇ '),448,18)for x,r in ipairs({50,250,1000})do
local v=8+(x-1)*158
b.btn(v,136,148,56,'+$'..r,ae(function()return e.transferCash(a,r)end))
b.btn(v,230,148,56,'-$'..r,ae(function()return e.transferCash(a,-r)end))end
local bk=p(0,(a.cash or 0)-(a.reserve or 120))b.btn(8,296,464,58,c('ˇIFA¡BPpy $')..(a.reserve or 120)..' ¬∑ $'..bk,function()
if bk>0 then e.transferCash(a,-bk)else b.err=c('˜PpyD‡SDO.')end
end)b.btn(8,362,228,58,c('ˇ: $')..(a.reserve or 120)..'  ‚Ä∫',function()local K=a.reserve or 120
l.tx(function()a.reserve=K<120 and 120 or K<240 and 240 or K<500 and 500 or K<1000 and 1000 or 60 end)
end)b.btn(244,362,228,58,c('Ó] MıDfıs')..(a.autoDiv and c('')or c('')),function()l.tx(function()a.autoDiv=not a.autoDiv end)end)if a.cond>0 and not a.conserved then
b.btn(8,440,464,58,c('ˇiEŒKX (Ê”‘’LÈJ)'),function()e.setConserved(a,true)end)
end
local bB=e.liquidationValue(a)b.btn(8,506,464,62,c('¿E[FKXq ')..b.dollars(bB),function()b.confirm(c('¿E[FKX?'),a.name..'. '..c('ÓQÀV')..b.dollars(bB)..c('ANB MGˆPŸF«*.'),function()
e.closeAndSellFirm(e.selIdx);b.screen='business'end,c('¿'))end)b.bottom(b.go('business'))end
local function cd()local Q=e.pendingEvent
if not Q then b.screen=#e.firms>0 and'business'or'place';return end
b.header(Q.title)
local k=b.wrap(Q.desc,80,444,26)for x,bE in ipairs(Q.opts)do
b.btn(8,p(230,k+22)+(x-1)*84,464,74,bE[1],function()bE[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function e.pack()
local N={}for t,a in ipairs(e.firms)do
N[#N+1]=table.concat({a.id,a.cid,a.fmt,Z(a.name),a.cash,a.stock,a.unitCost,a.sellPrice,a.rent,a.delivery,a.upkeep,a.taxPct,a.workers,a.hasManager and 1 or 0,a.conserved and 1 or 0,a.cond,a.acqK,a.acqU,a.lastSales,a.lastProfit,
a.level or 1,a.illegal and 1 or 0,a.prof or 1,a.priceMode or 2,a.supplyMode or 1,a.mgrTier or 0,Z(a.mgrName or''),a.mgrPay or 0,a.autoDiv and 1 or 0,a.reserve or 120},':')end
return e.nextId..'|'..table.concat(N,';')end
function e.unpack(ac)e.firms,e.nextId,e.pendingEvent={},1,nil
if not ac or ac==''then return end
local cH,cn=ac:match('^(%d+)|(.*)$')e.nextId=tonumber(cH)or 1
for ad in(cn or''):gmatch('[^;]+')do
local f={}for v in(ad..':'):gmatch('([^:]*):')do f[#f+1]=v end
if#f>=20 then
e.firms[#e.firms+1]={id=tonumber(f[1]),cid=tonumber(f[2]),fmt=tonumber(f[3]),name=af(f[4]),
cash=tonumber(f[5]),stock=tonumber(f[6]),unitCost=tonumber(f[7]),sellPrice=tonumber(f[8]),rent=tonumber(f[9]),delivery=tonumber(f[10]),upkeep=tonumber(f[11]),taxPct=tonumber(f[12]),workers=tonumber(f[13]),hasManager=f[14]=='1',conserved=f[15]=='1',
cond=tonumber(f[16]),acqK=tonumber(f[17]),acqU=tonumber(f[18]),lastSales=tonumber(f[19]),lastProfit=tonumber(f[20]),level=tonumber(f[21])or 1,illegal=f[22]=='1',prof=tonumber(f[23])or 1,priceMode=tonumber(f[24])or 2,supplyMode=tonumber(f[25])or 1,
mgrTier=tonumber(f[26])or 0,mgrName=af(f[27]or''),mgrPay=tonumber(f[28])or 0,autoDiv=f[29]=='1',reserve=tonumber(f[30])or 120,lastEvent='',}end
end
end
b.Biz=e
l.reg('business',{hasFirmIn=e.hasFirmIn,stepFirmWeek=e.stepFirmWeek,upgradeFirm=e.upgradeFirm,
scanSupplyChain=e.scanSupplyChain,getOwnedOverride=e.getOwnedOverride,getNewFirmsCityDelta=e.getNewFirmsCityDelta,week_end=function(t,q)for t,a in ipairs(e.firms)do e.stepFirmWeek(a,nil,q)end
end,extra=function()local bw={}for t,a in ipairs(e.firms)do bw[a.id]={b=a.boost,i=a.idle,r=a.rest,w=a.wear,e=a.lastEvent}end
local Q=e.pendingEvent
return{f=bw,ek=Q and Q.kind,ef=Q and Q.firmId,sel=e.selIdx}end,setExtra=function(v)e.selIdx=v.sel or 1
for t,a in ipairs(e.firms)do
local r=v.f and v.f[a.id]if r then a.boost,a.idle,a.rest,a.wear,a.lastEvent=r.b,r.i,r.r,r.w,r.e or''end
if v.ek and a.id==v.ef then e.pendingEvent=aY(a,v.ek);e.pendingEvent.kind=v.ek end
end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(X)if#e.firms>0 then
local a=e.firms[1]X[#X+1]={a.name..': '..c(' ')..b.dollars(a.cash)..' ('..(a.lastProfit>=0 and'+'or'')..b.dollars(a.lastProfit)..c('pDf.)'),
function()b.open('business',1)end}end
end,screens={business=cf,biz_mgr=ce,biz_cash=cc,biz_event=cd,},})
end
do
local b=l.V
local A,y,p,B,H=l.math.fl,l.math.min,l.math.max,l.math.round,l.math.clamp
local c,Z,af,cU=b.L,b.esc,b.unesc,b.roll
local o,ag,ah,bP=b.World,b.Civic,b.Know,b.Hero
local bT={[0]='–ù–µ–∑–∞–≤–∏—Å–∏–º—ã–π','–†—è–¥–æ–≤–æ–π —É—á–∞—Å—Ç–Ω–∏–∫','–ì–ª–∞–≤–∞ –≥—Ä—É–ø–ø—ã','–ì–ª–∞–≤–∞ –≥–æ—Ä–æ–¥–∞','–ì–ª–∞–≤–∞ —Å—Ç—Ä–∞–Ω—ã'}
local bS={}local d={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function d.rankTitle()return(b.ru and bT or bS)[d.rank or 0]end
function d.placeBet(h,aP,cK,cy)local f=b.person
if not f or aP<=0 or f.cash<aP then return false,c('˘V@&OB]√∆Ke')end
if(b.elapsed or 0)<(d.selfBanUntil or 0)then
return false,c('˛NOwE]*∆pO^B&≈')end
if d.bookie and d.bookie.cid==h then
return false,c('ˆ~Õz¯«B&ÀAB]ÏHr')
end
return l.tx(function()f.cash=f.cash-aP
for z=#d.bets,1,-1 do if d.bets[z].status~='open'then table.remove(d.bets,z)end end
d.betSeq=(d.betSeq or 0)+1
local M=d.betSeq
local m={id=M,cid=h,stake=aP,odds10=cK or 24,matchDay=cy or((b.elapsed or 0)+(6-y(5,b.weekday()))),
status='open',}d.bets[#d.bets+1]=m
return true,m
end)end
function d.settleBet(m,cm)local f=b.person
if not m or m.status~='open'or not f then return false end
return l.tx(function()local an=cm
if not an then
local K=b.rollHero(100)
an=K<=6 and'cancel'or K<=42 and'win'or'loss'end
if an=='cancel'then
f.cash=f.cash+m.stake
m.status='cancelled'd.lastBetMsg=c('–ú ¡ -  ‚Äî  $'..m.stake..' —â¡.')elseif an=='win'then
local T=B(m.stake*m.odds10/10.0)f.cash=f.cash+T
d.betNet4w=(d.betNet4w or 0)+(T-m.stake)m.status='won'd.lastBetMsg=c('¿˙–ë–ï˛–ê 2:1! ˆ +$'..T..' ( +$'..(T-m.stake)..')!')
else
d.betNet4w=(d.betNet4w or 0)-m.stake
m.status='lost'd.lastBetMsg=c('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..m.stake..'  .')end
return true,m.status
end)end
function d.openBookie(h,aw,b2)
local f=b.person
local aD=b2 or 60
if b.Biz and b.Biz.openNew then
local w,a=b.Biz.openNew(h,6,aD,aw and c('–ë ')or c('t*∆ H&JZH'),aw)if not w then return false,a end
d.bookie={cid=h,licensed=aw and true or false,cash=aD,reserved=0,firmId=a.id}
return true
end
local a6=(aw and 60 or 15)+aD
if not f or f.cash<a6 then return false,c('˘ ')..b.dollars(a6)end
return l.tx(function()f.cash=f.cash-a6
d.bookie={cid=h,licensed=aw and true or false,cash=aD,reserved=0}return true
end)end
function d.createPrivateLoan(aO,cM,h,am,c7,bH)local f=b.person
if not f or am<=0 then return false end
local aq=0
for t,g in ipairs(d.contracts)do
if g.status=='active'then
aq=aq+1
if aO=='borrower'and g.role=='borrower'then return false,c('˜=„~APUoCrU…N∆w.')end
end
end
if aq>=3 then return false,c('˘V√*V¡wS]EBI.')end
if aO=='lender'and f.cash<am then return false,c('˘V@&OKeK [ﬁp€')end
return l.tx(function()
if aO=='lender'then f.cash=f.cash-am else f.cash=f.cash+am end
local M=d.nextCid;d.nextCid=d.nextCid+1
local g={id=M,role=aO,party=cM,cid=h,principal=am,interestAcc=0,wkFee=c7,dueDay=(b.elapsed or 0)+7,
partyCash=bH~=nil and bH or am,status='active',}d.contracts[#d.contracts+1]=g
return true,g
end)end
function d.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function d.applyContractPayment(g,J)local f=b.person
if not g or g.status~='active'or J<=0 then return false end
if g.role=='lender'then
J=y(J,g.partyCash or J)if J<=0 then return false,c('–£wUMDOKe')end
elseif f.cash<J then
return false,c('˘V@&OKe')end
return l.tx(function()g.late=0
if g.role=='lender'then
g.partyCash=p(0,(g.partyCash or 0)-J)f.cash=f.cash+J
else
f.cash=f.cash-J
end
local bz=y(g.interestAcc or 0,J)
g.interestAcc=(g.interestAcc or 0)-bz
local cR=J-bz
g.principal=p(0,g.principal-cR)if g.principal==0 and g.interestAcc==0 then g.status='closed'end
return true,g.principal
end)end
function d.resolveOverdue(g,aB)local f=b.person;if not g or g.status~='active'then return false end
return l.tx(function()if aB=='forgive'then
g.principal=0;g.interestAcc=0;g.status='closed'ah.addContact(g.party,c(''),g.cid,12)elseif aB=='negotiate'then
g.dueDay=(b.elapsed or 0)+7
local bG=y(g.partyCash or 0,A((g.principal+g.interestAcc)*0.35))
if bG>0 then d.applyContractPayment(g,bG)end
elseif aB=='court'then
if f.cash<10 then b.err=c('˜Õ∆B√ $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local ar=y(g.partyCash or 0,g.principal+g.interestAcc)if ar>0 then d.applyContractPayment(g,ar)end
end
elseif aB=='intimidate'then
local ar=y(g.partyCash or 0,g.principal+g.interestAcc)if ar>0 then d.applyContractPayment(g,ar)end
ah.addContact(g.party,c(''),g.cid,-35)local n=o.Cities()[g.cid]local bV=(b.EduLaw and b.EduLaw.arrestChance(n,15))or 35
if b.rollHero(100)<=bV and b.EduLaw then
b.EduLaw.openCase(g.cid,c('ÓiÔo*N]'),45,14,3)end
end
return true
end)end
function d.orgCitiesInCountry(bu)local D={}for h,g in ipairs(o.Cities())do
if not g.ghost and g.country==bu and g.class>=2 then D[#D+1]=h end
end
if#D==0 then
for h,g in ipairs(o.Cities())do if not g.ghost and g.country==bu then D[#D+1]=h end end
end
return D
end
function d.joinOrganization(h)if d.rank>0 then return false end
return l.tx(function()d.rank=1;d.orgCid=h;d.endorsements=0
return true
end)end
d.NEED={2,5,9}function d.canPromote()local bf=d.NEED[d.rank]if not bf then return false,c('Ó“BUDO.')end
if d.endorsements<bf then return false,c('˘T e∆Qƒ‡Us')..bf..c(',  ')..d.endorsements end
return true
end
function d.promoteRank(bm,c2)local h=d.orgCid>0 and d.orgCid or o.S(b.hero)or 1
local n=o.Cities()[h]local aZ=c2 or#d.orgCitiesInCountry(n and n.country or 1)return l.tx(function()
if d.rank==1 and d.endorsements>=2 then
d.rank=2;d.orgTreasury=120;return true
elseif d.rank==2 then
d.rank=3;d.orgTreasury=d.orgTreasury+250;return true
elseif d.rank==3 then
if aZ<2 then return false,c('ˆBI⁄R=RÔUZ¯ ‚Äî ” –ì~@ÃE[')end
local c4=bm or aZ
if c4*2>aZ then
d.rank=4;d.orgTreasury=d.orgTreasury+600;d.lastVoteWeek=A((b.elapsed or 0)/7)return true
end
return false,c('˘Od*N@ÃXÃE’BI∆')
end
return false
end)end
function d.runUnionVote(bm,c5)if d.rank<4 then return false end
return l.tx(function()if bm>=c5 then
return true,'kept'else
d.orgTreasury=0
d.rank=3
return true,'transferred'end
end)end
function d.removeDeadNpc(bh)
d.deadNpcs[bh]=true;if b.Owner then b.Owner.bury(bh)end
for x=#ah.contacts,1,-1 do
if ah.contacts[x].name==bh then table.remove(ah.contacts,x)end
end
end
function d.startMission(h)if d.mission and d.mission.stage~='done'then return false end
d.lastMissionDay=b.elapsed or 0
local aL=ag.mayor({originId=h*19+3})if d.deadNpcs[aL]then aL=aL..' II'end
return l.tx(function()d.mission={id=(b.txSeq or 0)+1,cid=h,targetNpc=aL,reward=55+d.rank*15,stage='conflict',outcome='',
}return true,d.mission
end)end
function d.resolveMission(L,a0)local i=d.mission;local f=b.person
if not i or i.stage=='done'or not f then return false end
if L=='ask_kill'then
return l.tx(function()i.stage='confirm_kill';return true end)
elseif L=='cancel_kill'then
return l.tx(function()i.stage='conflict';return true end)end
return l.tx(function()local n=o.Cities()[i.cid]local K=a0 or b.rollHero(100)local bn=a0 and 0 or bP.craftLevel(f,24)if L=='abort'then
i.stage='done';i.outcome='aborted'if d.rank>0 then d.endorsements=p(0,d.endorsements-1)end
elseif L=='negotiate'then
if K<=60 then
f.cash=f.cash+A(i.reward*0.5)i.stage='done';i.outcome='negotiated'else
i.outcome='talks_failed'return true,i.outcome
end
elseif L=='nonlethal'then
if K<=15-A(bn/8)then
f.health=0;f.alive=false;f.deathCause='violence'i.stage='done';i.outcome='hero_died'if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,i.outcome
else
f.cash=f.cash+i.reward
f.health=p(5,f.health-12)
d.endorsements=(d.endorsements or 0)+1
i.stage='done';i.outcome='completed_nonlethal'end
elseif L=='confirm_kill'and i.stage=='confirm_kill'then
if K<=18-A(bn/8)then
f.health=0;f.alive=false;f.deathCause='violence'i.stage='done';i.outcome='hero_died'
if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,i.outcome
else
d.removeDeadNpc(i.targetNpc)f.cash=f.cash+i.reward
f.stress=H((f.stress or 0)+25,0,100)d.endorsements=(d.endorsements or 0)+1
i.stage='done';i.outcome='target_killed'
end
else
return false
end
if i.stage=='done'and L~='abort'and f.alive then
local bW=(b.EduLaw and b.EduLaw.arrestChance(n,L=='confirm_kill'and 32 or 16))or 30
local bU=a0 or cU(i.id*37,(b.elapsed or 0)+707,100)if bU<=p(6,bW-A(bn/5))and b.EduLaw then
b.EduLaw.openCase(i.cid,L=='confirm_kill'and c('–¢YCrNzU')or c('˘¡'),120,L=='confirm_kill'and 60 or 21,3)i.outcome=i.outcome..'+arrested'end
end
return true,i.outcome
end)end
local function cX(f,q)
for t,m in ipairs(d.bets)do
if m.status=='open'and(b.elapsed or 0)>=m.matchDay then d.settleBet(m)end
end
d.betNet4w=A((d.betNet4w or 0)*0.75)for t,g in ipairs(d.contracts)do
if g.status=='active'then
d.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+b.rollHero(10)local bi=y(g.partyCash,12,g.principal+g.interestAcc)if bi>0 and b.rollHero(100)<=75 then
d.applyContractPayment(g,bi)if q then q.earned=(q.earned or 0)+bi end
end
elseif(b.elapsed or 0)>=g.dueDay then
local S=y(g.principal+g.interestAcc,p(10,A((g.principal+g.interestAcc)*0.25)))g.dueDay=(b.elapsed or 0)+7
if f.cash>=S then d.applyContractPayment(g,S)else
g.late=(g.late or 0)+1
f.stress=H((f.stress or 0)+10,0,100)local _
if g.late>=3 and b.rollHero(100)<=60 then
f.health=p(5,f.health-18);g.interestAcc=g.interestAcc+6
_=c('˝fHœÈJB·:AyLJLwJ $6Áw.')else
_=c('–ßN∆w›Ee:DT $')..S..c(',KeDO.')
end
b.log(c('˛'),_)if q then q.stopReason=_ end
end
end
end
end
for z=#d.contracts,1,-1 do if d.contracts[z].status~='active'then table.remove(d.contracts,z)end end
if d.rank>=2 and f.alive then
local a7=d.rank==2 and 12 or d.rank==3 and 30 or 70
f.cash=f.cash+a7;d.orgTreasury=d.orgTreasury+a7
if q then q.earned=(q.earned or 0)+a7 end
local bN=A((b.elapsed or 0)/7)if d.rank==4 and bN-(d.lastVoteWeek or 0)>=(l.cfg.mafiaTermWeeks or 13)then
d.lastVoteWeek=bN
local n=o.Cities()[d.orgCid]
local al=p(2,#d.orgCitiesInCountry(n and n.country or 1))local aN=0
for t=1,al do if b.rollHero(100)<=52+y(20,d.endorsements)then aN=aN+1 end end
local t,an=d.runUnionVote(aN,al-aN)local _=an=='kept'and c('˜ıQPÍAy ~]BI∆.')or c('˜ı IKƒSS ~G˝yj~CrUÿ.')
b.log(c('˜ı'),_)if q then q.stopReason=_ end
end
end
end
local function cg()local f=b.person;local h=o.S(b.hero);local n=o.city(b.hero)if h and n and n.ghost then h=nil end
b.header(c('˝LQ*'))b.tabs({c('˜'),c('ˇ'),c('–ì')})
if b.filter==1 then
local aC=b.EduLaw and b.EduLaw.countryLaw(o.C(b.hero))local aU=(b.elapsed or 0)<d.selfBanUntil
b.text(16,210,c('–òHQfUDf*s')..b.dollars(d.betNet4w)..(aU and(c('qpO —â¡ ')..(d.selfBanUntil-b.elapsed)..c(' .'))or''),448,18)
local k=240
if d.lastBetMsg then k=b.wrap(d.lastBetMsg,k,444,24,2)+8 end
if h then
if not aU then
for t,u in ipairs({5,20})do
b.btn(u==5 and 8 or 244,k,228,60,c('˜ $')..u,function()if not b.Week.spend(30)then return end
local w,m=d.placeBet(h,u,24)
if not w then b.err=m else d.settleBet(m)end
end)end
b.text(16,k+66,c('t[C~À 2,4ÁRTWÈPT 36L 100.'),448,16)k=k+94
end
b.btn(8,k,464,58,c('ˆPp MÏHœq $7W3…W9B'),function()
if d.lastEveningDay==b.elapsed then b.err=c('‰BSB=AÏHr‹I√&=.');return end
if f.energy<15 then b.err=c('˘T ‘d 15dEN.');return end
if b.Week.spend(180)then
d.lastEveningDay=b.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
d.lastBetMsg=c('ˆ  : +$7.')end
end)k=k+66
local b_=d.bookie
if not b_ then
b.btn(8,k,464,58,c('˙œFB]ıÏHƒq $220'),function()
b.confirm(c('˙œFdPÿıÏHƒ?'),aC and aC.betRule==0 and c('ˆﬂHBI⁄B&≈”resYHIdO zÔ*T.')or c('ˆﬂHBIV—çH«ZYTsMıDfıAi=R~@.'),function()
local w,i=d.openBookie(h,aC and aC.betRule==0,60)if w then b.open('business',1)else b.err=i end
end,c('˙'))end)else
b.btn(8,k,464,58,c('–£IFB]ÏHE'),function()b.open('business',1)end)end
if not aU then
b.btn(8,k+66,464,54,c('ˇOŒBB&≈^ 28K⁄'),function()l.tx(function()d.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local D={}for t,g in ipairs(d.contracts)do if g.status=='active'then D[#D+1]=g end end
local k=208
if#D==0 then k=b.wrap(c('˛Nı—â”DOG–ßN∆p¡DVrOBI],ÚL›—âFwDH«B&O.'),k+4,444,24)+8 end
for t,g in ipairs(D)do
b.card(8,k,464,102)b.bold(16,k+6,g.party..' ¬∑ '..(g.role=='lender'and c('  $')or c('Ûw∆ $'))..(g.principal+g.interestAcc),444,19)b.text(16,k+30,c(' ı +$')..g.wkFee..(g.role=='borrower'and(c('qBE…PÊ ')..p(0,g.dueDay-(b.elapsed or 0))..c(' .'))or''),444,16)
if g.role=='lender'then
b.btn(14,k+52,110,44,c('˛.'),function()d.resolveOverdue(g,'negotiate')end)b.btn(128,k+52,110,44,c('˜ $10'),function()d.resolveOverdue(g,'court')end)b.btn(242,k+52,110,44,c('¿ENŒ'),function()d.resolveOverdue(g,'forgive')end)
b.btn(356,k+52,110,44,c('–£'),function()d.resolveOverdue(g,'intimidate')end)else
local aF=g.principal+g.interestAcc
b.btn(14,k+52,224,44,c('ˆ $')..y(20,aF),function()local w,i=d.applyContractPayment(g,y(20,aF));b.err=not w and i or nil end)
b.btn(242,k+52,224,44,c('ˇ: $')..aF,function()local w,i=d.applyContractPayment(g,aF);b.err=not w and i or nil end)end
k=k+110
end
if h and#D<3 then
b.btn(8,k,464,58,c('˛FCMı $60Q $3ADfı'),function()
local w,i=d.createPrivateLoan('lender',c('¿'),h,60,3,23);b.err=not w and i or nil
end)b.btn(8,k+66,464,58,c('ˇF $50Q $4ADfı'),function()b.confirm(c('ˆF…N∆p¡?'),c('ÓQÀV$50G˝ıDfıw”N¡^ $4LB@Oh…OPFG–¢+›E≈Q ‚ÄîpKeÔ·È JT.'),function()
local w,i=d.createPrivateLoan('borrower',c('–ß '),h,50,4,200);b.err=not w and i or nil
end,c('ˆ'))end)end
else
b.bold(16,210,d.rankTitle(),448,21)if d.rank>0 then b.text(16,238,c('tƒ‡U ⁄Ts')..d.endorsements..c(' ¬∑ —â  ')..b.dollars(d.orgTreasury),448,17)end
local i=d.mission
if i and i.stage~='done'then
local k=b.wrap(c('tƒ‡Us')..i.targetNpc..c('. ¿ $')..i.reward..c('GˇÕu iTQŸFBiLQyFQB.'),270,444,24)
if i.stage=='confirm_kill'then
k=b.wrap(c('–≠H«I÷is‡XL‡OLÃE[^[.'),k+8,444,24)b.btn(8,k+16,464,64,c('˙MZFh‹jN@'),function()d.resolveMission('cancel_kill')end)
b.btn(8,k+90,464,64,c('tPŒjN]'),function()d.resolveMission('confirm_kill')end)else
local ay={{c('˙MZFh'),'abort'},{c('˛S]+Fh'),'negotiate'},{c('˜Õ~FdÊÁE'),'nonlethal'},{c('–£...'),'ask_kill'}}
for x,ab in ipairs(ay)do
b.btn(8,k+16+(x-1)*68,464,60,ab[1],function()d.resolveMission(ab[2])local bc=d.mission
if bc and ab[2]~='ask_kill'and f.alive then
b.err=({aborted=c('Ó‹MZJu.'),negotiated=c('˛S]+Ju,QX=C~A.'),talks_failed=c('ÙS]« “G–†oBT@.'),completed_nonlethal=c('˜Õ~TG¿~&Q‡=.')})[(bc.outcome or''):gsub('%+arrested','')]or b.err
if(bc.outcome or''):find('arrested',1,true)then b.err=c('ˆypPJ:^=eB.')end
end
end)end
end
elseif h then
local ba=7-((b.elapsed or 0)-d.lastMissionDay)b.btn(8,276,464,62,ba>0 and(c('tƒ‡UDOWZ÷…PÊ ')..ba..c(' .'))or c('ˆFRyTQƒ‡UV¬∑ 4…W20B'),function()
if ba>0 then return end
if f.energy<25 then b.err=c('˘T ‘d 25dEN.');return end
if b.Week.spend(240)then f.energy=f.energy-20;d.startMission(h)end
end)if d.rank==0 then
b.btn(8,346,464,62,c('ˆNŒAÃEÿı ƒ'),function()
b.confirm(c('ˆNŒA ƒ?'),c('ˆ^ŸK@FQƒ‡UWB E◊BU ‚ÄîwıGtJ¯LBfﬂHpO:wPV=YBUÀh.'),function()
d.joinOrganization(h)for t,g in ipairs(ah.contacts)do if g.cid==h then g.trust=p(0,(g.trust or 0)-8)end end
end,c('ˆ'))end)else
local w,bM=d.canPromote()b.btn(8,346,464,62,c('¿EŒBfı—âıBe'),function()
if not w then b.err=bM;return end
local ca,cj=d.promoteRank();b.err=not ca and cj or nil
end)if not w then b.text(16,416,bM,448,17)end
end
end
end
b.bottom(b.go(h and'place'or'deals'))end
function d.pack()local aX,a_,a2={},{},{}for t,m in ipairs(d.bets)do
aX[#aX+1]=table.concat({m.id,m.cid,m.stake,m.odds10,m.matchDay,m.status},':')end
for t,g in ipairs(d.contracts)do
a_[#a_+1]=table.concat({g.id,g.role,Z(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for z in pairs(d.deadNpcs)do a2[#a2+1]=Z(z)end
local i=d.mission
local cF=i and table.concat({i.id,i.cid,Z(i.targetNpc),i.reward,i.stage,Z(i.outcome or'')},':')or''return table.concat({d.nextCid,d.rank,d.orgCid,d.endorsements,d.orgTreasury,d.betNet4w,d.selfBanUntil
},':')..'|'..table.concat(aX,',')..'|'..table.concat(a_,',')..'|'..table.concat(a2,',')..'|'..cF
end
function d.unpack(ac)d.bets,d.contracts,d.deadNpcs,d.mission={},{},{},nil
d.bookie,d.lastVoteWeek,d.lastMissionDay,d.lastEveningDay,d.lastBetMsg,d.betSeq=nil,0,-99,-1,nil,0
d.nextCid,d.rank,d.orgCid,d.endorsements,d.orgTreasury,d.betNet4w,d.selfBanUntil=1,0,0,0,0,0,0
if not ac or ac==''then return end
local bx,b0,b6,cb,bd=ac:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if bx then
local r={}for v in(bx..':'):gmatch('([^:]*):')do r[#r+1]=tonumber(v)or 0 end
d.nextCid,d.rank,d.orgCid,d.endorsements,d.orgTreasury,d.betNet4w,d.selfBanUntil=r[1],r[2],r[3],r[4],r[5],r[6],r[7]end
for ad in(b0 or''):gmatch('[^,]+')do
local M,h,u,cJ,cB,cZ=ad:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if M then d.bets[#d.bets+1]={id=tonumber(M),cid=tonumber(h),stake=tonumber(u),odds10=tonumber(cJ),matchDay=tonumber(cB),status=cZ}end
end
for ad in(b6 or''):gmatch('[^,]+')do
local f={};for v in(ad..':'):gmatch('([^:]*):')do f[#f+1]=v end
if#f>=10 then
d.contracts[#d.contracts+1]={id=tonumber(f[1]),role=f[2],party=af(f[3]),cid=tonumber(f[4]),principal=tonumber(f[5]),interestAcc=tonumber(f[6]),wkFee=tonumber(f[7]),dueDay=tonumber(f[8]),partyCash=tonumber(f[9]),status=f[10],}end
end
for ad in(cb or''):gmatch('[^,]+')do d.deadNpcs[af(ad)]=true end
if bd and bd~=''then
local f={};for v in(bd..':'):gmatch('([^:]*):')do f[#f+1]=v end
if#f>=6 then
d.mission={id=tonumber(f[1]),cid=tonumber(f[2]),targetNpc=af(f[3]),reward=tonumber(f[4]),stage=f[5],outcome=af(f[6])}
end
end
end
b.Under=d
l.reg('underworld',{placeBet=d.placeBet,settleBet=d.settleBet,createPrivateLoan=d.createPrivateLoan,accrueContractWeek=d.accrueContractWeek,applyContractPayment=d.applyContractPayment,promoteRank=d.promoteRank,
runUnionVote=d.runUnionVote,startMission=d.startMission,resolveMission=d.resolveMission,morning=function(f,q)if d.mission and d.mission.stage~='done'and q then
q.stopReason=c('˙yTQƒ‡UVrO JTS r“U!')
end
end,week_end=cX,extra=function()local bA={}for t,g in ipairs(d.contracts)do bA[g.id]=g.late end
return{b=d.bookie,v=d.lastVoteWeek,m=d.lastMissionDay,e=d.lastEveningDay,s=d.betSeq,late=bA}end,setExtra=function(v)
d.bookie,d.lastVoteWeek,d.lastMissionDay=v.b,v.v or 0,v.m or-99
d.lastEveningDay,d.betSeq=v.e or-1,v.s or 0
for t,g in ipairs(d.contracts)do g.late=v.late and v.late[g.id]or 0 end
end,pack=d.pack,unpack=d.unpack,deal_cards=function(X)
for t,g in ipairs(d.contracts)do
if g.status=='active'then
X[#X+1]={c('˛ #')..g.id..': $'..(g.principal+g.interestAcc),function()b.open('underworld',2)end}break
end
end
if d.mission and d.mission.stage~='done'then
X[#X+1]={c('˜–†˙–ß˘˙s˙yTQƒ‡U'),function()b.open('underworld',3)end}
end
end,screens={underworld=cg},})
end
