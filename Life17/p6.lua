return{[1]=function(e,P,c,ab,a,p,aw,r,l,bq,q,A)
return function(b,v,w)if not b or b.cond<=0 then return 0 end
local m=p.Cities()[b.cid]if not m or m.ghost or b.conserved then
b.rest=(b.rest or 0)+1
if b.rest%4==0 or not m or m.ghost then b.cond=l(0,b.cond-1)end
b.lastSales=0;b.lastProfit=0
return 0
end
local bl=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local bj=p.C(a.hero)~=m.country
if(bl or bj)and not b.hasManager then
local af=b.rent+b.upkeep+(b.workers or 0)*e.workerWeeklyWage(b)b.cash=b.cash-af
b.lastSales=0;b.lastProfit=-af
b.lastEvent=c(-1195)..af
if w then w.bizProfit=(w.bizProfit or 0)-af end
if b.cash<-e.debtLimit(b)then e.bankrupt(b,w)end
return b.lastProfit
end
local t=P[b.fmt]or P[1]
local y=e.optimalStaff(b)local aY=t[6]local o=v==nil and aw(b)and a.Plant.stats(b)or nil
local aE=o and o.cap or y*aY
local aT=(not b.hasManager and p.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local ag=q(y,(b.workers or 0)-(v==nil and a.Works and a.Works.away(b)or 0)+aT)if v~=nil and ag==0 then ag=y end
local T=o and r(aE*ag/y)or ag*aY
local am=1.0
if o then
local bs=(b.hasManager and({2,3,12})[b.mgrTier]or 1)+o.order
if o.teams>bs then am=0.62 end
elseif v==nil and(b.level or 1)>=2 and not b.illegal then
local bp=(b.hasManager and b.mgrTier and ab[b.mgrTier])and ab[b.mgrTier][8]or 1
if(b.level or 1)>bp then
am=0.62
end
end
local G,N=b.unitCost,b.delivery
if v==nil then
G,N=e.effectiveSupplyCosts(b)if o then N=r(N*o.del)end
if a.Town and a.Town.store(b)then N=r(N/2)end
if b.illegal then
local bC=e.raidRiskPct(b)if a.rollHero(100)<=bC then
local aH=l(0,b.cash)b.cash=0;b.stock=0;b.cond=l(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-aH
b.lastEvent=c('0Ii'..aH..'!','0Ij'..aH..'!')
a.log(c(-1198),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c(-1199),90+(b.level or 1)*30,21,3)end
if w then w.stopReason=b.lastEvent end
return b.lastProfit
end
end
if b.hasManager and b.stock<T and b.cash>=G*5 then
local aG=q(T-b.stock,r((b.cash*0.72)/G))if aG>0 then
b.cash=b.cash-A(aG*G)b.unitCost=G
b.stock=b.stock+aG
end
end
if aT==1 and a.person and b.stock<T*0.5 then
local z=q(T,r(l(0,b.cash+25)*0.8/l(1,G)))
if z>0 then b.cash=b.cash-A(z*G);b.unitCost=G;b.stock=b.stock+z end
end
bq(b,w)end
local bf=r(aE*(b.cond/10.0))local bB=(b.fmt>=4 and not b.illegal and not(o and o.power)and((m.power or 70)<40 or a.Works and a.Works.lacks(b.cid,15)))and 0.5 or 1.0
local al=r(q(b.stock,q(bf,T))*bB*am)local H=1.0
if v==nil then
if(b.idle or 0)>0 then b.idle=b.idle-1;al=0 end
if(b.boost or 0)>0 then b.boost=b.boost-1;H=1.2 end
if a.Events and a.Events.bizMult then H=H*a.Events.bizMult(b)end
if o then al=r(q(al*o.work,b.stock))end
if b.illegal or e.retail(b)then H=H*a.Ward.trade(b)end
if b.deal then H=H*b.deal.m;b.deal.w=b.deal.w-1;if b.deal.w<=0 then b.deal=nil end end
b.wear=(b.wear or 0)+(o and o.wear or 1)if b.wear>=13 then b.wear=0;b.cond=l(1,b.cond-1)end
end
local bm=v~=nil and 0 or o and o.val or(((b.level or 1)-1)*2)local an=b.priceMode or 2
local aI=v~=nil and b.sellPrice or((an==1 and l(G+0.5,t[8]*0.9)or an==3 and t[8]*1.2 or t[8])+bm)local bz=an==1 and 1.28 or an==3 and 0.74 or 1.0
local br=(b.hasManager and b.mgrTier and ab[b.mgrTier])and ab[b.mgrTier][7]or 1.0
local ak=1.0
if v==nil then
local bn=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local bF=bn>14 and 0.82 or 1.0
local aS=a.rollHero(100)ak=(aS<=20 and 0.50 or aS>=82 and 1.25 or 1.0)*bF
end
if v==nil and a.Rival and not b.illegal then local L,n=a.Rival.mult(b);ak,aI=ak*L,aI*n end
local a9=v or r((o and o.dem or aE)*ak*bz*br*H)
local J=q(al,l(0,a9))local aM=A(J*b.unitCost)b.stock=b.stock-J
local _=A(J*aI)local at=e.workerWeeklyWage(b)local U=(b.workers or 0)*at+(b.hasManager and(b.mgrPay or 30)or 0)local bE=b.illegal and 0 or A(_*(b.taxPct or 5)/100.0)
local bd=J>0 and(v~=nil and b.delivery or N)or 0
local S=U+b.rent+bd+b.upkeep+bE+(o and o.keep or 0)b.lastTax=nil
if v==nil and not b.illegal then
local aN,a1=_-aM-S,e.size(b)local x=A(l(0,aN-250*a1)*0.25+l(0,aN-1000*a1)*0.2)
if x>0 then S=S+x;b.lastTax=x end
end
b.cash=b.cash+_-S
b.lastSales=_
b.lastProfit=_-aM-S
if v==nil then
if J==0 and(b.workers or 0)>0 then
b.lastEvent=c('0Im'..U..'0In','0Io'..U..' wages!')
elseif(b.workers or 0)>y then
b.lastEvent=c('0Ip'..((b.workers or 0)-y)..'0Iq','0Ir'..((b.workers or 0)-y)..'!')elseif(b.level or 1)>=2 and am<1.0 then
b.lastEvent=c('0Is'..b.level..'0It','0Iu'..b.level..'0Iv')
else
b.lastEvent=c('0Iw'..J..'0Ix'..U,'Sold '..J..'0Iy'..U)end
end
local aA=0
if v==nil and b.autoDiv and b.cash>(b.reserve or e.start(b.fmt))and a.person then
aA=b.cash-(b.reserve or e.start(b.fmt))
b.cash=b.reserve or e.start(b.fmt)a.person.cash=a.person.cash+aA
end
if w then
w.bizProfit=(w.bizProfit or 0)+b.lastProfit
w.bizDivs=(w.bizDivs or 0)+aA
end
if v==nil and b.cash<-e.debtLimit(b)then
e.bankrupt(b,w)end
return b.lastProfit
end
end,
[2]=function(k,a2,e,P,c,a4,a5,a,p,aw,ax,r,l,q,A,I)
return function()local j=p.S(a.hero);local m=p.city(a.hero);local g=a.person
if j and m and m.ghost then j=nil end
a.header(c(-1213),c(-1214)..a.dollars(g.cash))a.tabs({c(-1215),c(-1216),c(-1217)})if a.filter==1 then
if#e.firms==0 then
a.wrap(c(-1218),216,444,26)else
e.selIdx=ax(e.selIdx,1,#e.firms)local b=e.firms[e.selIdx]local aK=e.effectiveSupplyCosts(b)local y=e.optimalStaff(b)
local at=e.workerWeeklyWage(b)local bw=(b.workers or 0)*at+(b.hasManager and(b.mgrPay or 0)or 0)local bi=p.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#e.firms>1 and 330 or 444,20)if#e.firms>1 then
a.btn(358,210,106,40,e.selIdx..' / '..#e.firms..' ›',function()e.selIdx=(e.selIdx%#e.firms)+1 end)
end
a.text(16,240,p.title(bi)..' · '..e.activeProductsLine(b),336,17)a.text(16,264,c(-1219)..a.dollars(b.cash)..c(-1220)..b.stock..c(-1221)..a.dollars(b.lastProfit),444,18)a.text(16,290,c(-1222)..(b.workers or 0)..c(-466)..y..(a.Works.away(b)>0 and c(-1223)..a.Works.away(b)..')'or'')..c(-1224)..a.dollars(bw)..c(-1225)..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c(-1226)or b.lastEvent~=''and b.lastEvent or c(-1227),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c(-1228)..a.dollars(e.reopen(b)),I(function()return e.setConserved(b,false)end))
a.btn(8,436,464,60,c(-1229)..a.dollars(e.repairCost(b)),I(function()return e.repair(b)end))a.btn(8,504,464,60,c(-1230),a.go('biz_cash'))elseif b.cond>0 then
local K=y>=100 and 20 or y>=20 and 5 or 1
a.btn(8,364,228,50,K>1 and c(-1231)..K or c(-1232),function()if(b.workers or 0)>0 then k.tx(function()b.workers=l(0,b.workers-K)end)end
end)a.btn(244,364,228,50,(K>1 and c(-1233)..K or c(-1234))..' · '..a.dollars(at*K)..c(-369),function()
if(b.workers or 0)>=y then a.err=c(-1235);return end
k.tx(function()b.workers=q(y,(b.workers or 0)+K)end)end)local aP=e.weekNeed(b)-(b.stock or 0)
local z=aP>0 and l(5,q(aP,r(l(0,b.cash-1)/aK)))or 0
a.btn(8,419,228,50,z>0 and c(-1236)..z..' · '..a.dollars(A(z*aK))or c(-1237),I(function()if z<=0 then return true end;return e.buyBatch(b,z)end))
a.btn(244,419,228,50,b.illegal and c(-1238)..e.raidRiskPct(b)..'% ›'or(b.supplyMode==1 and c(-1239)or b.supplyMode==2 and c(-1240)or c(-1241))..(b.illegal and''or' $'..aK),function()
if b.illegal then a.Ward.risk(b)else k.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,474,228,50,(a.ru and a5 or a4)[b.priceMode or 2],function()k.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)
a.btn(244,474,228,50,b.hasManager and b.mgrName or c(-1242),a.go('biz_mgr'))a.btn(8,529,228,50,c(-1229)..a.dollars(e.repairCost(b)),I(function()return e.repair(b)end))a.btn(244,529,228,50,c(-1230),a.go('biz_cash'))
if aw(b)then
a.btn(8,584,464,50,e.retail(b)and c(-1243)or c(-1244),function()a.Plant.open(b)end)elseif(b.level or 1)<5 then
local bH=e.upgradeCost(b)local aZ=((b.level or 1)<3 and not b.illegal and(c(-1245)..e.nextWorkshopProduct(b))or c(-1246))..' · '..a.dollars(bH)a.btn(8,584,464,50,aZ,function()a.confirm(c(-1247),aZ..c(-1248),I(function()return e.upgradeFirm(b)end),c(-1249))
end)end
a.btn(8,639,464,50,b.illegal and c(-1250)or a.Rival and a.Rival.button(b)or'',function()if not b.illegal and a.Rival then a.Rival.show()end end)else
a.btn(8,420,464,60,c(-1251)..a.dollars(e.liquidationValue(b)),function()e.closeAndSellFirm(e.selIdx)end)
end
end
elseif not j then
a.wrap(c(-1252),216,444,26)elseif a.filter==2 then
local F=e.chosenBranch or 1
local bM=e.branchDef(F)local aq=e.scanSupplyChain(j,F)
a.btn(8,206,464,56,c(-1253)..e.branchName(F)..'  ›',function()e.chosenBranch=(F%#a2)+1 end)local i=a.wrap(c(-1236)..e.rawName(F)..'. '..(aq.localOk and(c(-1254)..aq.localGood..c(-1255))
or aq.neighborCid and(c(-1256)..p.title(p.Cities()[aq.neighborCid])..'.')or c(-1257)),270,444,23,3)+6
for aj,u in ipairs({1,2,3,4,9})do
local t=P[u]local as=e.start(u)local E=t[4]+as
local aX=(m.d and m.d.pop or 0)<t[5]*18
a.btn(8,i+(aj-1)*60,464,54,c(t[2],t[3])..' · '..a.money(E)..(aX and c(-1258)or'')..(a.Power.needs(u)and(a.Power.granted(j,u,F)and c(-1259)or c(-1260))or t[12]>0 and(c(-1261)..t[12])or c(-1262)),function()
if aX then a.err=c(-1263);return end
if a.Power.needs(u)then a.Power.pick={f=u};a.screen='permit';return end
if g.cash<E then e.credit(E,c(t[2],t[3]),function()return e.openNew(j,u,as,nil,false,F)end);return end
a.confirm(c(-1264)..c(t[2],t[3])..'?',e.branchName(F)..', '..p.title(m)..'. '..c(-1265)..a.dollars(E)..c(-1266)..a.dollars(as)..c(-1267),function()
local s,h=e.openNew(j,u,as,nil,false,F)if s then a.filter=1 else a.err=h end
end,c(-1268))end)end
i=i+5*60
if m.business and m.business[13]and m.business[13].count>0 and i+54<=686 then
a.btn(8,i,464,54,c(-1269)..p.product(m,1),function()
local aW=a.Town.plan(j);for u=1,aW.n do local X=aW[u];if X.t=='obj'and X.k==13 and X.u==1 then a.Owner.go(j,u);return end end
a.err=c(-1270)end)end
else
local i=a.wrap(c(-1271),214,444,25)+10
for bk,ah in ipairs({6,7,8})do
local t=P[ah]a.btn(8,i+(bk-1)*70,464,62,c(t[2],t[3])..' · '..a.dollars(t[4]+e.start(ah)),function()
if ah==6 and a.Under and a.Under.bookie then a.err=c(-1272);return end
a.Ward.choose(ah)end)end
end
a.bottom(a.go(j and'place'or'hero'))end
end,
[3]=function(k,c,a)
return function(E,bt,bb)local g=a.person
local Y,aR,bK=a.EduLaw.finance(E)
if E<3000 or not Y or g.cash<Y then
a.err=c(-1273)..a.dollars(E-g.cash)..'.'..(E>=3000 and(Y and c(-1274)..a.dollars(Y)..c(-1275)or' '..aR)or'');return
end
a.confirm(c(-1276),bt..'. '..c(-1277)..a.money(Y)..c(-1278)..a.money(aR)..c(-1279)..a.dollars(bK)..c(-1280),function()
k.tx(function()local s,h=a.EduLaw.buyOnCredit(E,bb)if s then a.filter=1;a.navFilter=true;a.screen='business'else a.err=h;return false end
return true
end)end,c(-1081))end
end,
[4]=function(e,c,a)
return function()local b=e.firms[e.selIdx]
if not b then a.screen='business';return end
a.header(c(-1281),b.name)local i=a.wrap(c(-1282),74,444,24)+8
local by={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local bx={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for u,f in ipairs(e.listManagerCandidates(b.cid,b))do
local Q=b.hasManager and b.mgrTier==f.tier
a.card(8,i,464,112)a.bold(16,i+8,f.name,320,20)a.text(16,i+36,f.role..' · $'..f.salary..c(-369),320,17)a.wrap((a.ru and by or bx)[u],i+62,444,20,2)
if Q then a.text(340,i+16,c(-1283),120,18,true)else a.btn(340,i+8,124,46,c(-1234),function()e.hireManager(b,f);a.screen='business'end)end
i=i+120
end
if b.hasManager then
a.btn(8,i+4,464,58,c(-1284),function()e.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end,
[5]=function(k,e,c,a,l,A,I)
return function()local b=e.firms[e.selIdx];local g=a.person
if not b or not g then a.screen='business';return end
a.header(c(-1285),b.name)a.bold(16,74,c(-1286)..a.dollars(b.cash)..c(-1287)..a.dollars(g.cash),448,22)
a.text(16,112,c(-1288),448,18)a.text(16,206,c(-1289),448,18)local av=e.size(b)>=40 and 100 or e.size(b)>=10 and 20 or 1
for u,L in ipairs({50*av,250*av,1000*av})do
local a0=8+(u-1)*158
a.btn(a0,136,148,56,'+'..a.Purse.short(L),I(function()return e.transferCash(b,L)end))
a.btn(a0,230,148,56,'-'..a.Purse.short(L),I(function()return e.transferCash(b,-L)end))end
local aJ=l(0,(b.cash or 0)-(b.reserve or e.start(b.fmt)))a.btn(8,296,464,58,c(-1290)..a.dollars(aJ),function()
if aJ>0 then e.transferCash(b,-aJ)else a.err=c(-1291)end
end)a.btn(8,362,228,58,c(-1292)..a.Purse.short(b.reserve or e.start(b.fmt))..'  ›',function()local C=b.reserve or e.start(b.fmt)
local x=e.start(b.fmt)k.tx(function()b.reserve=C<x and x or C<x*2 and x*2 or C<x*4 and x*4 or C<x*8 and x*8 or A(x/2)end)end)a.btn(244,362,228,58,c(-1293)..(b.autoDiv and c(-1294)or c(-1295)),function()k.tx(function()b.autoDiv=not b.autoDiv end)
end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c(-1296),function()e.setConserved(b,true)end)end
local aQ=e.liquidationValue(b)a.btn(8,506,464,62,c(-1297)..a.dollars(aQ),function()
a.confirm(c(-1298),b.name..'. '..c(-848)..a.dollars(aQ)..c(-1299),function()e.closeAndSellFirm(e.selIdx);a.screen='business'
end,c(-849))end)a.bottom(a.go('business'))end
end,
[6]=function(k,c,d,a,q)
return function(j,ar,bu,bo)local g=a.person
if not g or ar<=0 or g.cash<ar then return false,c(-1302)end
if(a.elapsed or 0)<(d.selfBanUntil or 0)then
return false,c(-1303)end
if d.bookie and d.bookie.cid==j then
return false,c(-1304)
end
return k.tx(function()g.cash=g.cash-ar
for aj=#d.bets,1,-1 do if d.bets[aj].status~='open'then table.remove(d.bets,aj)end end
d.betSeq=(d.betSeq or 0)+1
local aC=d.betSeq
local n={id=aC,cid=j,stake=ar,odds10=bu or 24,matchDay=bo or((a.elapsed or 0)+(6-q(5,a.weekday()))),
status='open',}d.bets[#d.bets+1]=n
return true,n
end)end
end,
[7]=function(k,c,d,a,A)
return function(n,bh)local g=a.person
if not n or n.status~='open'or not g then return false end
return k.tx(function()local ao=bh
if not ao then
local C=a.rollHero(100)
ao=C<=6 and'cancel'or C<=42 and'win'or'loss'end
if ao=='cancel'then
g.cash=g.cash+n.stake
n.status='cancelled'd.lastBetMsg=c('0KP'..n.stake..'0KQ','0KR'..n.stake..'0KS')elseif ao=='win'then
local Z=A(n.stake*n.odds10/10.0)g.cash=g.cash+Z
d.betNet4w=(d.betNet4w or 0)+(Z-n.stake)n.status='won'd.lastBetMsg=c('0KT'..Z..'0KU'..(Z-n.stake)..')!','0KV'..Z..'!')
else
d.betNet4w=(d.betNet4w or 0)-n.stake
n.status='lost'd.lastBetMsg=c('0KW'..n.stake..'0KX','0KY'..n.stake..'.')end
return true,n.status
end)end
end,
[8]=function(k,c,d,a)
return function(j,V,bc)
local g=a.person
local ae=bc or 60
if a.Biz and a.Biz.openNew then
local s,b=a.Biz.openNew(j,6,ae,V and c(-1315)or c(-1316),V)if not s then return false,b end
d.bookie={cid=j,licensed=V and true or false,cash=ae,reserved=0,firmId=b.id}
return true
end
local aB=(V and 60 or 15)+ae
if not g or g.cash<aB then return false,c(-803)..a.dollars(aB)end
return k.tx(function()g.cash=g.cash-aB
d.bookie={cid=j,licensed=V and true or false,cash=ae,reserved=0}return true
end)end
end,
[9]=function(k,c,d,a)
return function(ap,bv,j,O,bL,aV)local g=a.person
if not g or O<=0 then return false end
local Q=0
for ac,f in ipairs(d.contracts)do
if f.status=='active'then
Q=Q+1
if ap=='borrower'and f.role=='borrower'then return false,c(-1317)end
end
end
if Q>=3 then return false,c(-1318)end
if ap=='lender'and g.cash<O then return false,c(-1319)end
return k.tx(function()
if ap=='lender'then g.cash=g.cash-O else g.cash=g.cash+O end
local aC=d.nextCid;d.nextCid=d.nextCid+1
local f={id=aC,role=ap,party=bv,cid=j,principal=O,interestAcc=0,wkFee=bL,dueDay=(a.elapsed or 0)+7,
partyCash=aV~=nil and aV or O,status='active',}d.contracts[#d.contracts+1]=f
return true,f
end)end
end,
[10]=function(k,c,a,l,q)
return function(f,B)local g=a.person
if not f or f.status~='active'or B<=0 then return false end
if f.role=='lender'then
B=q(B,f.partyCash or B)if B<=0 then return false,c(-1320)end
elseif g.cash<B then
return false,c(-1321)end
return k.tx(function()f.late=0
if f.role=='lender'then
f.partyCash=l(0,(f.partyCash or 0)-B)g.cash=g.cash+B
else
g.cash=g.cash-B
end
local aO=q(f.interestAcc or 0,B)
f.interestAcc=(f.interestAcc or 0)-aO
local bA=B-aO
f.principal=l(0,f.principal-bA)if f.principal==0 and f.interestAcc==0 then f.status='closed'end
return true,f.principal
end)end
end,
[11]=function(k,aa,c,d,a,p,r,q)
return function(f,ad)local g=a.person;if not f or f.status~='active'then return false end
return k.tx(function()if ad=='forgive'then
f.principal=0;f.interestAcc=0;f.status='closed'aa.addContact(f.party,c(-1322),f.cid,12)elseif ad=='negotiate'then
f.dueDay=(a.elapsed or 0)+7
local aU=q(f.partyCash or 0,r((f.principal+f.interestAcc)*0.35))
if aU>0 then d.applyContractPayment(f,aU)end
elseif ad=='court'then
if g.cash<10 then a.err=c(-1323)end
if g.cash>=10 then
g.cash=g.cash-10
local R=q(f.partyCash or 0,f.principal+f.interestAcc)if R>0 then d.applyContractPayment(f,R)end
end
elseif ad=='intimidate'then
local R=q(f.partyCash or 0,f.principal+f.interestAcc)if R>0 then d.applyContractPayment(f,R)end
aa.addContact(f.party,c(-1322),f.cid,-35)local m=p.Cities()[f.cid]local a7=(a.EduLaw and a.EduLaw.arrestChance(m,15))or 35
if a.rollHero(100)<=a7 and a.EduLaw then
a.EduLaw.openCase(f.cid,c(-1324),45,14,3)end
end
return true
end)end
end,
[12]=function(k,c,d,a,p,r)
return function(bJ,bG)local j=d.orgCid>0 and d.orgCid or p.S(a.hero)or 1
local m=p.Cities()[j]local ay=bG or#d.orgCitiesInCountry(m and m.country or 1)return k.tx(function()
if d.rank==1 and d.endorsements>=2 then
d.rank=2;d.orgTreasury=120;return true
elseif d.rank==2 then
d.rank=3;d.orgTreasury=d.orgTreasury+250;return true
elseif d.rank==3 then
if ay<2 then return false,c(-1328)end
local bI=bJ or ay
if bI*2>ay then
d.rank=4;d.orgTreasury=d.orgTreasury+600;d.lastVoteWeek=r((a.elapsed or 0)/7)return true
end
return false,c(-1329)
end
return false
end)end
end,
[13]=function(k,a3,c,d,a,p,ax,r,l,bD)
return function(D,az)local h=d.mission;local g=a.person
if not h or h.stage=='done'or not g then return false end
if D=='ask_kill'then
return k.tx(function()h.stage='confirm_kill';return true end)
elseif D=='cancel_kill'then
return k.tx(function()h.stage='conflict';return true end)end
return k.tx(function()local m=p.Cities()[h.cid]local C=az or a.rollHero(100)local aL=az and 0 or a3.craftLevel(g,24)if D=='abort'then
h.stage='done';h.outcome='aborted'if d.rank>0 then d.endorsements=l(0,d.endorsements-1)end
elseif D=='negotiate'then
if C<=60 then
g.cash=g.cash+r(h.reward*0.5)h.stage='done';h.outcome='negotiated'else
h.outcome='talks_failed'return true,h.outcome
end
elseif D=='nonlethal'then
if C<=15-r(aL/8)then
g.health=0;g.alive=false;g.deathCause='violence'h.stage='done';h.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,h.outcome
else
g.cash=g.cash+h.reward
g.health=l(5,g.health-12)
d.endorsements=(d.endorsements or 0)+1
h.stage='done';h.outcome='completed_nonlethal'end
elseif D=='confirm_kill'and h.stage=='confirm_kill'then
if C<=18-r(aL/8)then
g.health=0;g.alive=false;g.deathCause='violence'h.stage='done';h.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,h.outcome
else
d.removeDeadNpc(h.targetNpc)g.cash=g.cash+h.reward
g.stress=ax((g.stress or 0)+25,0,100)d.endorsements=(d.endorsements or 0)+1
h.stage='done';h.outcome='target_killed'
end
else
return false
end
if h.stage=='done'and D~='abort'and g.alive then
local a8=(a.EduLaw and a.EduLaw.arrestChance(m,D=='confirm_kill'and 32 or 16))or 30
local a6=az or bD(h.id*37,(a.elapsed or 0)+707,100)if a6<=l(6,a8-r(aL/5))and a.EduLaw then
a.EduLaw.openCase(h.cid,D=='confirm_kill'and c(-1330)or c(-1331),120,D=='confirm_kill'and 60 or 21,3)h.outcome=h.outcome..'+arrested'end
end
return true,h.outcome
end)end
end,
[14]=function(k,aa,c,d,a,p,l,q)
return function()local g=a.person;local j=p.S(a.hero);local m=p.city(a.hero)if j and m and m.ghost then j=nil end
a.header(c(-1339))a.tabs({c(-1340),c(-1341),c(-1342)})
if a.filter==1 then
local M=a.EduLaw and a.EduLaw.countryLaw(p.C(a.hero))local au=(a.elapsed or 0)<d.selfBanUntil
a.text(16,210,c(-1343)..a.dollars(d.betNet4w)..(au and(c(-1344)..(d.selfBanUntil-a.elapsed)..c(-537))or''),448,18)
local i=240
if d.lastBetMsg then i=a.wrap(d.lastBetMsg,i,444,24,2)+8 end
if j then
if not au then
for ac,o in ipairs({5,20})do
a.btn(o==5 and 8 or 244,i,228,60,c(-1345)..o,function()if not a.Week.spend(30)then return end
local s,n=d.placeBet(j,o,24)
if not s then a.err=n else d.settleBet(n)end
end)end
a.text(16,i+66,c(-1346),448,16)i=i+94
end
a.btn(8,i,464,58,c(-1347),function()
if d.lastEveningDay==a.elapsed then a.err=c(-1348);return end
if g.energy<15 then a.err=c(-1349);return end
if a.Week.spend(180)then
d.lastEveningDay=a.elapsed
g.cash=g.cash+7;g.energy=g.energy-9
d.lastBetMsg=c(-1350)end
end)i=i+66
local ba=d.bookie
if not ba then
a.btn(8,i,464,58,c(-1351),function()
if not M or M.betRule~=0 then a.Ward.choose(6);return end
a.confirm(c(-1352),M and M.betRule==0 and c(-1353)or c(-1354),function()
local s,h=d.openBookie(j,M and M.betRule==0,60)if s then a.open('business',1)else a.err=h end
end,c(-1268))end)else
a.btn(8,i,464,58,c(-1355),function()a.open('business',1)end)end
if not au then
a.btn(8,i+66,464,54,c(-1356),function()k.tx(function()d.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local W={}for ac,f in ipairs(d.contracts)do if f.status=='active'then W[#W+1]=f end end
local i=208
if#W==0 then i=a.wrap(c(-1357),i+4,444,24)+8 end
for ac,f in ipairs(W)do
a.card(8,i,464,102)a.bold(16,i+6,f.party..' · '..(f.role=='lender'and c(-1358)or c(-1359))..(f.principal+f.interestAcc),444,19)a.text(16,i+30,c(-1360)..f.wkFee..(f.role=='borrower'and(c(-1361)..l(0,f.dueDay-(a.elapsed or 0))..c(-537))or''),444,16)
if f.role=='lender'then
a.btn(14,i+52,110,44,c(-1362),function()d.resolveOverdue(f,'negotiate')end)a.btn(128,i+52,110,44,c(-1363),function()d.resolveOverdue(f,'court')end)a.btn(242,i+52,110,44,c(-1364),function()d.resolveOverdue(f,'forgive')end)
a.btn(356,i+52,110,44,c(-1365),function()d.resolveOverdue(f,'intimidate')end)else
local ai=f.principal+f.interestAcc
a.btn(14,i+52,224,44,c(-1366)..q(20,ai),function()local s,h=d.applyContractPayment(f,q(20,ai));a.err=not s and h or nil end)
a.btn(242,i+52,224,44,c(-1367)..ai,function()local s,h=d.applyContractPayment(f,ai);a.err=not s and h or nil end)end
i=i+110
end
if j and#W<3 then
a.btn(8,i,464,58,c(-1368),function()
local s,h=d.createPrivateLoan('lender',c(-1369),j,60,3,23);a.err=not s and h or nil
end)a.btn(8,i+66,464,58,c(-1370),function()a.confirm(c(-1371),c(-1372),function()
local s,h=d.createPrivateLoan('borrower',c(-1373),j,50,4,200);a.err=not s and h or nil
end,c(-1081))end)end
else
a.bold(16,210,d.rankTitle(),448,21)if d.rank>0 then a.text(16,238,c(-1374)..d.endorsements..c(-1375)..a.dollars(d.orgTreasury),448,17)end
local h=d.mission
if h and h.stage~='done'then
local i=a.wrap(c(-1376)..h.targetNpc..c(-1377)..h.reward..c(-1378),270,444,24)
if h.stage=='confirm_kill'then
i=a.wrap(c(-1379),i+8,444,24)a.btn(8,i+16,464,64,c(-1380),function()d.resolveMission('cancel_kill')end)
a.btn(8,i+90,464,64,c(-1381),function()d.resolveMission('confirm_kill')end)else
local X={{c(-1382),'abort'},{c(-1383),'negotiate'},{c(-1384),'nonlethal'},{c(-1385),'ask_kill'}}
for u,z in ipairs(X)do
a.btn(8,i+16+(u-1)*68,464,60,z[1],function()d.resolveMission(z[2])local aF=d.mission
if aF and z[2]~='ask_kill'and g.alive then
a.err=({aborted=c(-1386),negotiated=c(-1387),talks_failed=c(-1388),completed_nonlethal=c(-1389)})[(aF.outcome or''):gsub('%+arrested','')]or a.err
if(aF.outcome or''):find('arrested',1,true)then a.err=c(-1390)end
end
end)end
end
elseif j then
local aD=7-((a.elapsed or 0)-d.lastMissionDay)a.btn(8,276,464,62,aD>0 and(c(-1391)..aD..c(-537))or c(-1392),function()
if aD>0 then return end
if g.energy<25 then a.err=c(-1393);return end
if a.Week.spend(240)then g.energy=g.energy-20;d.startMission(j)end
end)if d.rank==0 then
a.btn(8,346,464,62,c(-1394),function()
a.confirm(c(-1395),c(-1396),function()
d.joinOrganization(j)for ac,f in ipairs(aa.contacts)do if f.cid==j then f.trust=l(0,(f.trust or 0)-8)end end
end,c(-1397))end)else
local s,a_=d.canPromote()a.btn(8,346,464,62,c(-1398),function()
if not s then a.err=a_;return end
local be,bg=d.promoteRank();a.err=not be and bg or nil
end)if not s then a.text(16,416,a_,448,17)end
end
end
end
a.bottom(a.go(j and'place'or'deals'))end
end}