return{[1]=function(a,g)
return function()local I={}local ax,ay=g.xy(a.hero)for h,j in ipairs(g.Cities())do
if not j.ghost and j.services and j.services[3]and j.services[3].open>0 then
local as,at=g.xy(j.cells[1])local a8=math.abs(ax-as)+math.abs(ay-at)local aD=g.routeSteps(j.cells[1])local G=g.routeCost(j.cells[1])I[#I+1]={cid=h,city=j,dist=a8,steps=aD,cost=G,hex=j.cells[1]}end
end
table.sort(I,function(am,V)return(am.cost or 9999)<(V.cost or 9999)end)
return I
end
end,
[2]=function(m,f,D,T,b,a)
return function(h)local d=a.person;local ab,_=f.localClinicState(h)if ab~='open'then return false,_ end
local R=6+(d.illness or 0)*4
if d.cash<R then return false,b(-937)..a.dollars(R)end
if f.visitDay==a.elapsed then return false,b(-938)end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()f.visitDay=a.elapsed
d.cash=d.cash-R
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
D.heal(d,12)f.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=h,}T.record(h,'clinic',b(-939)..R,b(-940),true)return true
end)end
end,
[3]=function(m,f,D,b,a)
return function(h)local d=a.person;local ab,_=f.localClinicState(h)if ab~='open'then return false,_ end
if(a.elapsed or 0)-f.charityDay<7 then return false,b(-941)end
if not a.Week.spend(300)then return false,a.err end
return m.tx(function()f.charityDay=a.elapsed or 0
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
D.heal(d,5)f.recovery={daysLeft=6+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=h}
return true
end)end
end,
[4]=function(b,a,g)
return function(h,ba)local d=a.person;local k=g.Cities()[h]if not k or k.ghost then return nil end
local F=ba or((d and d.edu or 1)+1)if F>4 then return nil end
if F==2 then
if(k.services and k.services[1]and k.services[1].open>0)or(k.class or 1)>=2 and not a.Works.lacks(h,1)then
return{targetEdu=2,name=b(-942),classes=8,fee=18}end
elseif F==3 then
if(k.class or 1)>=2 then
return{targetEdu=3,name=b(-943),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(k.services and k.services[10]and k.services[10].open>0)then
return{targetEdu=3,name=b(-944),classes=14,fee=46}end
elseif F==4 then
if k.services and k.services[2]and k.services[2].open>0 then
return{targetEdu=4,name=b(-945),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(k.power or 0)>=65 and(k.class or 1)>=2 then
return{targetEdu=4,name=b(-946),classes=20,fee=85}
end
end
return nil
end
end,
[5]=function(O,f,a,g,l)
return function(bp)local I={}local ax,ay=g.xy(a.hero)local a5=g.S(a.hero)for h,j in ipairs(g.Cities())do
if h~=a5 and not j.ghost then
local p=f.availableCourse(h,bp)if p then
local as,at=g.xy(j.cells[1])
local aM=math.abs(ax-as)+math.abs(ay-at)local aD=g.routeSteps(j.cells[1])local G=g.routeCost(j.cells[1])local aQ=(j.services and j.services[2]and j.services[2].open>0)and true or false
local by=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(j))or 8
local aO=O and O.econState and O.econState(j)I[#I+1]={cid=h,city=j,hex=j.cells[1],distKm=l(5,aM*5),steps=aD,sortKey=(G or(aM*12))-(aQ and 8 or 0),crs=p,hasUni=aQ,wkRent=by,econTag=aO and aO.tag or'',}end
end
end
table.sort(I,function(am,V)return am.sortKey<V.sortKey end)return I
end
end,
[6]=function(m,f,b,a,g,l)
return function(p,aa)local d=a.person
if not p or f.course then return false end
if aa then
if not(a.Jobs and a.Jobs.current)then return false,b(-947)end
elseif d.cash<p.fee then
return false,b(-948)..a.dollars(p.fee)end
return m.tx(function()if not aa then d.cash=d.cash-p.fee end
local bj=l(0,(d.stats and d.stats[4]or 5)-5)local br=l(4,p.classes-bj)
f.course={targetEdu=p.targetEdu,cid=g.S(a.hero)or 1,name=p.name,classesNeed=br,classesDone=0,missed=0,sponsored=aa and true or false,bondWeeks=aa and 8 or 0,fee=p.fee,}if aa then f.bond={weeks=8,fee=p.fee}end
return true
end)end
end,
[7]=function(m,a,l,H,S)
return function(o,M)local d=a.person
if o then M=H(M,S((o.principal or 0)+(o.accruedInt or 0)))end
if not o or not d or M<=0 or d.cash<math.ceil(M)then return false end
return m.tx(function()local a3=math.ceil(M)d.cash=d.cash-a3
local aW=H(o.accruedInt or 0,M)
o.accruedInt=S((o.accruedInt or 0)-aW)local bs=S(M-aW)o.principal=l(0,S(o.principal-bs))o.stage=0
o.nextDueDay=(a.elapsed or 0)+7
return true
end)end
end,
[8]=function(f,a,J,l)
return function()local Z=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
Z=Z+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for u,c in ipairs(a.Biz and a.Biz.firms or{})do if not c.illegal then Z=Z+l(0,c.lastProfit or 0)end end
local q=J(Z*8/10)*10
for u,c in ipairs(a.Biz and a.Biz.firms or{})do if not c.illegal and c.cond>0 then q=q+J(a.Biz.liquidationValue(c)/20)*10 end end
for u,K in ipairs(f.loans)do if K.kind=='biz'then q=q-K.principal end end
q=l(0,J(q/10)*10)if a.person.traits and a.person.traits.record then q=J(q/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then q=l(1000,q)end
return q
end
end,
[9]=function(f,a,g,l)
return function(G,a1)local aV,C,ad=f.finance(G)local d=a.person
if not aV or d.cash<aV then return false,ad end
d.cash=d.cash+C
local t,aN=a1()if not t then d.cash=d.cash-C;return false,aN end
local z=1
for s=#f.loans,1,-1 do if f.loans[s].principal<=0 then table.remove(f.loans,s)end end
for u,K in ipairs(f.loans)do z=l(z,K.id+1)end
f.loans[#f.loans+1]={id=z,country=g.C(a.hero),principal=C*1.0,rate=0.08,accruedInt=0.0,weeklyPay=ad,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,aN
end
end,
[10]=function(m,f,b,a,g,J,l,S)
return function(aB,bv,bx,A,bf)local d=a.person;local h=g.S(a.hero);local k=g.city(a.hero)if not d or not h or not k or k.ghost then return false,b(-957)end
local aP=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local be=a.Items and next(a.Items.ownedHome)~=nil
for s=#f.loans,1,-1 do if f.loans[s].principal<=0 then table.remove(f.loans,s)end end
for u,K in ipairs(f.loans)do
if K.kind==(A or'general')then return false,b(-958)end
end
if A=='student'then
if not bf and not aP then
return false,b(-959)
end
elseif not aP and not be then
return false,b(-960)end
if A~='student'and A~='family'and aB>f.creditLimit()then
return false,b(-961)..a.dollars(f.creditLimit())
end
return m.tx(function()local z=1
for u,K in ipairs(f.loans)do z=l(z,K.id+1)end
local o={id=z,country=k.country,principal=S(aB),rate=bv,accruedInt=0.0,weeklyPay=bx,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=A or'general',
}f.loans[#f.loans+1]=o
d.cash=d.cash+J(aB)return true,o
end)end
end,
[11]=function(m,f,T,b,a,g,X,l)
return function()local h=g.S(a.hero);local k=g.city(a.hero);local d=a.person
if not h or not k or k.ghost or not d then return false end
if d.energy<20 then return false,b(-967)end
if not a.Week.spend(120)then return false,a.err end
return m.tx(function()d.energy=d.energy-10
local aw=12+k.class*8
local ar=f.arrestChance(k,20)local bu=a.rollHero(100)if bu<=ar then
f.openCase(h,b(-968),aw*2,14,3)for u,j in ipairs(T.contacts)do if j.cid==h then j.trust=l(0,j.trust-18)end end
return false,b(-969)else
d.cash=d.cash+aw
d.stress=X((d.stress or 0)+8,0,100)return true,b(-970)..aw
end
end)end
end,
[12]=function(m,f,D,b,a,g,l)
return function()local d=a.person;local h=g.S(a.hero)a.header(b(-1010),b(-1011)..d.health..'/100 · '..D.illName(d.illness)..(f.recovery and(b(-1012)..f.recovery.daysLeft..b(-537))or''))
local e=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,e,464,56,b(-1013)..d.meds..')',function()m.tx(function()d.meds=d.meds-1;d.illness=l(0,d.illness-1);D.heal(d,6)end)end)e=e+64
end
if h then
local ab,_=f.localClinicState(h)a.bold(16,e+4,g.title(g.Cities()[h])..': '.._,448,18)e=e+34
if ab=='open'then
local R=6+(d.illness or 0)*4
a.btn(8,e,228,60,b(-1014)..R,function()local t,B=f.visitClinic(h);a.err=t and b(-1015)or B
end)a.btn(244,e,228,60,b(-1016),function()local t,B=f.charityVisit(h);a.err=t and b(-1017)or B
end)e=e+70
end
end
a.line(14,e,466,e)a.bold(16,e+8,b(-1018),448,18)e=e+36
local bl=f.findNearestClinics()local C=0
for u,v in ipairs(bl)do
if v.cid~=h and C<4 and e+76<=684 then
C=C+1
local a9=v.cost and D.stepEnergy(d,v.cost)or 999
local au=(d.illness or 0)>=2 or d.health<=35 or a9>d.energy
a.card(8,e,464,72)a.bold(16,e+8,g.title(v.city),310,19)a.text(16,e+38,(v.steps and(b(-1019)..v.steps)or b(-1020))..(au and b(-1021)or''),316,17)
a.btn(334,e+10,130,52,au and b(-1022)or b(-1023),function()a.sel=v.hex
if au and h then a.open('transit',1)else a.screen='trip'end
end)e=e+80
end
end
if C==0 then a.text(16,e,b(-1024),448,18)end
a.bottom(a.go(h and'place'or'hero'))end
end,
[13]=function(m,f,D,T,b,a,g,J,bd,l,H,bt)
return function(ai)local d=a.person;local h=g.S(a.hero);local k=g.city(a.hero)if h and k and k.ghost then h=nil end
a.header(ai==1 and b(-174)or ai==2 and b(-574)or b(-1025),h and g.title(k)or nil)
if ai==1 then
local bq=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,b(-320)..bq[d.edu or 1]..' ('..(d.edu or 1)..b(-1026)..(d.stats and d.stats[4]or 5),448,18)
local e=106
if f.course then
local j=f.course
local W=g.Cities()[j.cid]local aX=(h==j.cid)a.bold(16,e,j.name..(W and(' · '..g.title(W))or''),448,19)a.bar(e+30,b(-1027),j.classesDone,j.classesNeed)e=a.wrap(aX and b(-1028)..j.missed..'.'
or b(-1029)..j.missed..'.',e+72,444,24)+8
if aX then
a.btn(8,e,464,58,b(-1030),function()
if f.lastSelfStudyDay==a.elapsed then a.err=b(-1031);return end
if d.energy<24 then a.err=b(-1032);return end
if not a.Week.spend(120)then return end
f.lastSelfStudyDay=a.elapsed or 0
d.energy=l(0,d.energy-16)j.classesDone=j.classesDone+1
if j.classesDone>=j.classesNeed then bd(j)end
end)elseif h and f.availableCourse(h,j.targetEdu)then
a.btn(8,e,464,58,b(-1033),function()
if d.cash<12 then a.err=b(-1034);return end
m.tx(function()d.cash=d.cash-12;j.cid=h end)end)elseif W then
a.btn(8,e,464,58,b(-1035)..g.title(W),function()a.sel=W.cells[1];a.screen='trip'end)
end
a.btn(8,e+66,464,54,b(-1036),function()a.confirm(b(-1037),b(-1038),function()m.tx(function()f.course=nil end)end,b(-1039))
end)if f.bond then a.wrap(b(-1040)..f.bond.weeks..b(-1041),e+134,444,24)end
elseif(d.edu or 1)>=4 then
e=a.wrap(b(-1042),e,444,26)+10
if h and k.services and k.services[2]and k.services[2].open>0 then
a.btn(8,e,464,60,b(-1043),function()if f.lastSelfStudyDay==a.elapsed then a.err=b(-1044);return end
if d.cash<35 or d.energy<20 then a.err=b(-1045);return end
if not a.Week.spend(180)then return end
f.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
D.gainCraft(d,13,5);D.gainCraft(d,14,3)end)end
else
local F=(d.edu or 1)+1
local p=h and f.availableCourse(h,F)if p then
a.bold(16,e,p.name,448,20)e=a.wrap(b(-1046)..p.classes..b(-1047),e+30,444,24)+8
a.btn(8,e,464,60,b(-1048)..p.fee,function()local t,B=f.enroll(p,false);a.err=not t and B or nil
end)e=e+68
if a.Jobs and a.Jobs.current then
a.btn(8,e,464,60,b(-1049),function()
local t,B=f.enroll(p,true);a.err=not t and B or nil
end)e=e+68
end
elseif h then
e=a.wrap((F==4 and b(-1050)or F==3 and b(-1051)or b(-1052))..b(-1053),e,444,26)+4
end
local ah=f.findNearestSchools(p and 4 or F)if not(p and F==4)and#ah>0 then
a.bold(16,e+6,p and b(-1054)or b(-1055),448,18)
e=e+34
for bh=1,H(4,#ah)do
if e+72<=772 then
local y=ah[bh]a.card(8,e,464,70)a.bold(16,e+8,g.title(y.city)..' · ~'..y.distKm..b(-772),320,19)a.text(16,e+38,b(-1056)..y.crs.fee..b(-1057)..y.wkRent..b(-1058)..y.econTag,320,17)
a.btn(340,e+9,124,52,b(-1023),function()a.sel=y.hex;a.screen='trip'end)e=e+78
end
end
elseif not p and#ah==0 then
a.wrap(b(-1059),e+8,444,24)
end
end
elseif ai==2 then
local e=74
local aG=false
for u,o in ipairs(f.loans)do
if o.principal>0 and e<480 then
aG=true
local ac=o.principal+o.accruedInt
a.card(8,e,464,112)a.bold(16,e+6,(o.kind=='family'and b(-1060)or o.kind=='student'and b(-1061)or o.kind=='biz'and b(-1062)or b(-1063))..' · '..(ac<10000 and string.format('$%.2f',ac)or a.dollars(math.ceil(ac))),444,20)
local bw=({[0]=b(-1064),b(-1065),b(-1066),b(-1067),b(-1068)})[H(4,o.stage or 0)]a.text(16,e+34,bt(o.rate)..b(-1069)..a.money(o.weeklyPay)..b(-1058)..bw,444,17)
a.btn(14,e+60,224,46,b(-1070)..a.money(l(25,o.weeklyPay*4)),function()if not f.payLoan(o,l(25,o.weeklyPay*4))then a.err=b(-1071)end
end)a.btn(242,e+60,224,46,b(-1072),function()
if not f.payLoan(o,ac)then a.err=b(-1073)..a.dollars(math.ceil(ac))end
end)e=e+120
end
end
if not aG then a.text(16,e+4,b(-1074),448,18);e=e+32 end
if h then
local q=f.creditLimit()e=a.wrap(q>0 and b(-1075)..a.dollars(q)..b(-1076)
or b(-1077),e+4,444,24)+8
local al=8
local function aC(C)local y=10;while C/y>=100 do y=y*10 end;return J(C/y)*y end
for u,Q in ipairs(q>4000 and{aC(q/4),aC(q/2),aC(q)}or{100,400,1000})do
if Q<=q then
a.btn(al,e,149,60,a.money(Q),function()local ad=math.ceil(Q*(Q>4000 and 0.01 or 0.025))a.confirm(b(-1078)..a.dollars(Q)..'?',b(-1079)..a.dollars(ad)..b(-1080),function()
local t,B=f.takeLoan(Q,0.104,ad,'general',false);a.err=not t and B or nil
end,b(-1081))end)al=al+157
end
end
if al>8 then e=e+70 end
a.btn(8,e,464,60,b(-1082),function()
local Y=false
for u,j in ipairs(T.contacts)do if(j.trust or 0)>=60 then Y=true end end
local t,B=f.takeLoan(120,0.075,8,'student',Y);a.err=not t and B or nil
end)else
a.text(16,e+8,b(-1083),448,18)end
else
local ae=f.countryLaw(g.C(a.hero))local e=76
a.btn(284,68,188,44,b(-1084),a.go('law_code'))a.bold(16,e,g.title(g.Countries()[g.C(a.hero)]or{})or'',260,20)e=a.wrap((ae.betRule==0 and b(-1085)or ae.betRule==1 and b(-1086)or b(-1087))
..(ae.debtArrest and b(-1088)or b(-1089))..(ae.courtIndep>=7 and b(-1090)or b(-1091)),e+38,444,24)+10
if f.legalCase then
local bk=f.legalCase
e=a.Code.card(bk,e)end
if h then
a.btn(8,e,464,60,b(-1092),a.go('street'))end
end
a.bottom(a.go(h and'place'or'deals'))end
end,
[14]=function(i,b,g,H)
return function(h,x)local j=g.Cities()[h]if not j or j.ghost then return false,nil end
local V=i.branchDef(x)if j.now>0 and j.items then
for s=1,H(3,#j.items)do
local Y=j.items[s]if V[9][Y]then return true,g.goods(Y)end
end
end
local v=j.cells[1]
if x==1 and g.oreAt(v)then return true,b(-1105)end
if x==2 and(g.B(v)==3 or g.farmAt(v))then return true,b(-1106)end
if x==3 and g.B(v)==1 then return true,b(-1107)end
if x==4 and(g.farmAt(v)or g.B(v)==2)then return true,b(-1108)end
return false,nil
end
end,
[15]=function(i,g)
return function(h,x)local bn,bm=i.cityProducesBranch(h,x)local aH,aI,ao=nil,nil,999
local aJ=g.Cities()[h]if aJ then
local bz,bB=g.xy(aJ.cells[1])for aA,ag in ipairs(g.Cities())do
if aA~=h and not ag.ghost then
local t,bc=i.cityProducesBranch(aA,x)if t then
local bA,bC=g.xy(ag.cells[1])local n=math.abs(bz-bA)+math.abs(bB-bC)
if n<ao then ao,aH,aI=n,aA,bc end
end
end
end
end
return{localOk=bn,localGood=bm,neighborCid=aH,neighborGood=aI,neighborDist=ao}end
end,
[16]=function(i,P,b,U,aF,a,g,l,w)
return function(c)local n=P[c.fmt]or P[1]if c.illegal then return c.unitCost,c.delivery,b(-1109)end
if(c.supplyMode or 0)==0 then return c.unitCost,c.delivery,b(-1110)end
local af=(c.mgrTier and U[c.mgrTier])and U[c.mgrTier][6]or 1.0
local L=i.scanSupplyChain(c.cid,c.prof or 1)if c.supplyMode==1 then
if L.localOk then
return l(1,w(n[7]*0.75*af*10)/10),0,b(-1111)else
return l(1,w(n[7]*1.12*af*10)/10),c.delivery,b(-1112)end
else
if L.neighborCid then
local ag=g.Cities()[L.neighborCid]
local bg=a.Transit and#a.Transit.vehicles>0
local a7=bg and l(2,w(L.neighborDist*0.6*aF[c.fmt]))or l(5,w(L.neighborDist*1.3*aF[c.fmt]))return l(1,w(n[7]*0.72*af*10)/10),a7,b(-1113)..g.title(ag)
else
return l(1,w(n[7]*1.08*af*10)/10),c.delivery,b(-1114)end
end
end
end,
[17]=function(m,i,P,b,a,g,X,l,w)
return function(h,E,bi,a6,bb,ap)
local d=a.person;local k=g.Cities()[h];local n=P[E]if not d or not k or k.ghost or not n then return false,b(-357)end
local aS=bi or 0
local aE=n[4]+aS
if d.cash<aE then return false,b(-803)..a.dollars(aE)end
local a2=g.Countries()[k.country].rate or 5
local az=n[13]and not bb
local x=ap or i.chosenBranch or 1
return m.tx(function()d.cash=d.cash-aE
local z=i.nextId;i.nextId=i.nextId+1
local L=i.scanSupplyChain(h,x)
local a_=ap==nil and 0 or((not L.localOk and L.neighborCid)and 2 or 1)local N=a6 or((az or E==9 or E<=2)and b(n[2],n[3])or(b(n[2],n[3])..' · '..i.branchName(x)))local c={id=z,cid=h,fmt=E,prof=x,name=N,cash=aS,stock=0,
unitCost=n[7],sellPrice=n[8],priceMode=2,supplyMode=a_,rent=n[9],delivery=n[10],upkeep=n[11],taxPct=az and 0 or X(w(a2*0.25),3,12),workers=ap==nil and n[12]or l(1,n[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=i.start(E),conserved=false,cond=9,level=1,illegal=az,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}i.firms[#i.firms+1]=c
i.selIdx=#i.firms
if a.log then a.log(b(-1119),b('0HW'..N..'0HX'..g.title(k)..'.','Opened '..N))end
return true,c
end)end
end,
[18]=function(m,i,O,P,aY,b,a,g,l,w)
return function(h,s,ak,aZ)local d=a.person;local k=g.Cities()[h]if not d or not k or k.ghost or not k.business or not k.business[s]then return false,b(-1122)end
for u,av in ipairs(i.firms)do
if av.cid==h and av.acqK==s and av.acqU==ak then return false,b(-1123)end
end
local u,u,u,aK,a4=O.company(k,s,ak)local E=s==13 and 5 or 2
local n=P[E]local an=aZ or w(n[4]*(a4 and 0.55 or 1.15)*l(2,aK)/8)if d.cash<an then return false,b(-1124)..a.dollars(an)end
local aL=(s==13 and k.items and aY[k.items[1]])or i.chosenBranch or 1
return m.tx(function()d.cash=d.cash-an
local z=i.nextId;i.nextId=i.nextId+1
local N=s==13 and(b(-1125)..g.product(k,1)..'»')or select(2,O.shopProfile(k,ak))
local c={id=z,cid=h,fmt=E,prof=aL,name=N,cash=i.start(E),stock=w(n[5]*n[6]*0.3),unitCost=n[7],sellPrice=n[8],priceMode=2,supplyMode=1,rent=0,delivery=n[10],upkeep=n[11],taxPct=5,workers=n[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=i.start(E),conserved=false,cond=l(3,aK),level=1,illegal=false,acqK=s,acqU=ak,lastSales=0,lastProfit=0,lastEvent='',}i.firms[#i.firms+1]=c
i.selIdx=#i.firms
if a.Town then a.Town.touch();a.Town.settle(h)end
if a.log then a.log(b(-1126),b('0Hd'..N..'0He'..i.branchName(aL)..').','Bought '..N))end
return true,c
end)end
end,
[19]=function(m,i,b,a,aq,H)
return function(c)local d=a.person
if not c or c.cond<=0 then return false,b(-1129)end
if(c.level or 1)>=5 then return false,b(-1130)end
local G=i.upgradeCost(c)
if d.cash<G then return false,b(-1131)..a.dollars(G)end
local aU=i.nextWorkshopProduct(c)return m.tx(function()d.cash=d.cash-G
if aq(c)then a.Plant.grow(c)else c.level=(c.level or 1)+1 end
c.cond=H(10,(c.cond or 8)+2)
c.lastEvent=(c.level<=3 and not c.illegal)and b('0Hi'..c.level..': '..aU..'!','0Hj'..c.level..': '..aU..'!')or b('0Hk'..c.level..')!','0Hl'..c.level..')!')if a.log then a.log(b(-1136),c.name..' — '..c.lastEvent)end
return true
end)end
end,
[20]=function(m,i,b,a,X,l)
return function(aR)local c=i.firms[aR];local d=a.person
if not c or not d then return false end
local aj=i.liquidationValue(c)return m.tx(function()d.cash=d.cash+aj
if a.Under and a.Under.bookie and a.Under.bookie.cid==c.cid and c.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(b(-1137),b('0Ho'..c.name..'0Hp'..aj..').','Sold '..c.name..' (+$'..aj..').'))end
table.remove(i.firms,aR)i.selIdx=X(i.selIdx,1,l(1,#i.firms))
return true,aj
end)end
end,
[21]=function(i,U,a,a0,aq,w)
return function(c,aT)if a.jailed and a.jailed()then return false end
if i.pendingEvent or c.illegal or i.retail(c)or c.conserved then return false end
local bo=(c.mgrTier and U[c.mgrTier])and U[c.mgrTier][9]or 1.0
local ar=w(14*bo*(aq(c)and a.Plant.stats(c).calm or 1))if a.rollHero(100)>ar then return false end
local A=a.rollHero(3)i.pendingEvent=a0(c,A)i.pendingEvent.kind=A
if aT then aT.stopReason=i.pendingEvent.title end
return true
end
end,
[22]=function(m,i,b,a,l)
return function(c,A)local r=i.size(c)local d=a.person
if A==1 then
return{firmId=c.id,title=b(-1143),desc=b('0Hu'..c.name..'0Hv',
'At "'..c.name..'0Hw'),opts={{b('0Hx'.. 85*r..')','0Hy'.. 85*r..')'),function()
m.tx(function()i.payFrom(c,85*r)c.lastEvent=b(-1149)a.log(b(-1150),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},{b('0H-'.. 15*r..'0I0','0I1'.. 15*r..'0I2'),function()
m.tx(function()i.payFrom(c,15*r);c.cond=l(1,c.cond-1)c.lastEvent=b(-1155)if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(c.cid,b(-1156),180*r,14,4)
end
a.log(b(-1157),c.name..b(-1158))i.pendingEvent=nil
end)end},}}elseif A==2 then
return{firmId=c.id,title=b(-1159),
desc=b('0I8'..c.name..'0I9','0IA'..c.name..'"!'),opts={{b('0IB'.. 70*r..'0IC','0ID'.. 70*r..'0IE'),function()
m.tx(function()i.payFrom(c,70*r)c.lastEvent=b('0IF'.. 70*r..')','0IG'.. 70*r..')')a.log(b(-1169),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},{b(-1170),function()
m.tx(function()c.stock=0;c.cond=l(1,c.cond-3)c.lastEvent=b(-1171)a.log(b(-1169),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},}}else
return{firmId=c.id,title=b(-1172),desc=b('0IL'..c.name..'0IM'.. 40*r..'0IN','0IO'..c.name..'0IP'.. 40*r..'0IQ'),
opts={{b('0IR'.. 40*r..'0IS','0IT'.. 40*r..'0IU'),function()m.tx(function()i.payFrom(c,40*r);c.boost=1
c.lastEvent=b(-1183)
i.pendingEvent=nil
end)end},{b(-1184),function()m.tx(function()c.idle=1
c.lastEvent=b(-1185)
a.log(b(-1186),c.name..': '..c.lastEvent)i.pendingEvent=nil
end)end},}}end
end
end}