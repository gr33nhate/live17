return{function()
local g=L17
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aN,aU,aR=b.L,b.esc,b.unesc,b.roll
local n,ai,ah,B,bP=b.World,b.Civic,b.Know,b.Hero,b.Store
local function bn(o)return R(o*100+0.5)/100 end
local m={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function m.countryLaw(ba)ba=ba or 1
local cQ=(b.seed or 1)+ba*97
local d9=(cQ%3)
local en=(cQ%4==0)local ej=Q(4+(cQ%6)+(b.year>=1970 and 1 or 0),2,10)return{country=ba,betRule=d9,debtArrest=en,courtIndep=ej,}end
function m.localClinicState(h)local v=n.Cities()[h]if not v or v.ghost then return'none',d(-931)end
local eX=ah.visited[h]or ah.get(h,'clinic')if not eX and n.S(b.hero)~=h and not b.debug then
return'unknown',d(-932)end
local dC=v.services and v.services[3]
if not dC then return'none',d(-933)end
if dC.open<=0 then return'closed',d(-934)end
local fm=(v.d.care<=2)and(aR(h*13,(b.elapsed or 0)+77,100)<=45)if fm then return'full',d(-935)end
return'open',d(-936)end
function m.findNearestClinics(...)return(g.F[5001]or g.cold(5001,function()return b,n end))(...)end
function m.visitClinic(...)return(g.F[5002]or g.cold(5002,function()return g,m,B,ah,d,b end))(...)end
function m.charityVisit(...)return(g.F[5003]or g.cold(5003,function()return g,m,B,d,b end))(...)end
function m.availableCourse(...)return(g.F[5004]or g.cold(5004,function()return d,b,n end))(...)end
function m.findNearestSchools(...)return(g.F[5005]or g.cold(5005,function()return ai,m,b,n,t end))(...)end
function m.enroll(...)return(g.F[5006]or g.cold(5006,function()return g,m,d,b,n,t end))(...)end
function m.onJobQuit()local H,a=m.bond,b.person
if not H or not a then return end
local bz=t(1,S(H.fee*H.weeks/8))local bg=N(a.cash,bz)a.cash=a.cash-bg;a.rentDebt=a.rentDebt or 0
m.bond=nil
if m.course then m.course.sponsored=false end
b.log(d(-174),d('0Er'..bg..'.','0Es'..bg..'.'))end
local function dg(aB,J)local a=b.person
a.edu=t(a.edu or 1,aB.targetEdu)if a.stats then
b.Odds.grow(4,100);b.Odds.read(15);b.Odds.xp(50)
if aB.targetEdu>=4 then b.Odds.grow(6,100)end
end
m.course=nil
local az=d(-951)..aB.name..d(-952)..a.stats[4]..'/10.'b.log(d(-953),az)if J then J.stopReason=az else b.err=az end
end
function m.accrueLoanDays(T,bY)if not T or T.principal<=0 or bY<=0 then return 0 end
local aL=bn(T.principal*T.rate*bY/365.0)T.accruedInt=bn((T.accruedInt or 0)+aL)return aL
end
function m.payLoan(...)return(g.F[5007]or g.cold(5007,function()return g,b,t,N,bn end))(...)end
function m.creditLimit(...)return(g.F[5008]or g.cold(5008,function()return m,b,R,t end))(...)end
function m.finance(aM)
local dy=math.ceil(aM*0.4);local i=aM-dy
for w,_ in ipairs(m.loans)do if _.kind=='biz'and _.principal>0 then return nil,d(-954)end end
if b.person.traits and b.person.traits.record then return nil,d(-955)end
return dy,i,math.ceil(i*0.0075)end
function m.buyOnCredit(...)return(g.F[5009]or g.cold(5009,function()return m,b,n,t end))(...)end
local function fj(T,J)local ao,z
for i,e in ipairs(b.Biz.firms)do local o=b.Biz.liquidationValue(e);if not e.illegal and o>(z or 0)then ao,z=i,o end end
if not ao then return end
local aD,a=b.Biz.firms[ao].name,b.person
b.Biz.closeAndSellFirm(ao)
m.payLoan(T,N(a.cash,T.principal+T.accruedInt))if J then J.stopReason=d(-956)..aD..'.'end
end
function m.garnish(aj)local cT=0
for w,T in ipairs(m.loans)do
if T.principal>0 and(T.stage or 0)>=3 then
local o=N(R(aj/4),math.ceil(T.principal+T.accruedInt))if o>0 then
local y=N(T.accruedInt,o)T.accruedInt=bn(T.accruedInt-y)T.principal=t(0,bn(T.principal-(o-y)))cT=cT+o
end
break
end
end
return cT
end
function m.takeLoan(...)return(g.F[5010]or g.cold(5010,function()return g,m,d,b,n,R,t,bn end))(...)end
function m.arrestChance(cm,d8)local ft=cm and cm.d and cm.d.safe or 5
local c=b.Odds and b.person and b.person.stats and(b.Odds.s(4)-5)*3+(b.Odds.s(6)-5)*2+(b.Odds.s(3)-5)*2 or 0
return Q((d8 or 18)+ft*6-c,5,95)end
function m.mercy(cA)return b.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{R(b.Odds.fame(cA.cid)/5),{'0F2','0F2'}},{cA.hasLawyer and 22 or 0,{'0F3','0F3'}},{cA.speech or 0,{'0F4','0F4'}},{b.Odds.has('law')and 15 or 0,{'0F5','0F5'}},{-7*N(4,b.Prison and b.Prison.terms or 0),{'0F6','0F6'}}},2,75)
end
function m.commitTheft(...)return(g.F[5011]or g.cold(5011,function()return g,m,ah,d,b,n,Q,t end))(...)end
local c0={
hunger={'0FB','0FB'},illness={'0FC','0FC'},exhaustion={'0FD','0FD'},age={'0FE','0FE'},violence={'0FF','0FF'},road={'0FG','0FG'},
heart={'0FH','0FH'},tb={'0FI','0FI'},ulcer={'0FJ','0FJ'},tumor={'0FK','0FK'},sugar={'0FL','0FL'},side={'0FM','0FM'},
verdict={'0FN','0FN'},work={'0FO','0FO'},crash={'0FP','0FP'},crime={'0FQ','0FQ'},luck={'0FR','0FR'},fire={'0FS','0FS'},river={'0FT','0FT'},
food={'0FU','0FU'},rabies={'0FV','0FV'},fall={'0FW','0FW'},bone={'0FX','0FX'},}function m.epitaph()local a=b.person
local j=c0[a.deathCause or'exhaustion']or c0.exhaustion
local cy=d(j[1],j[2])if b.ru and a.sex==2 then cy=cy:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return cy..', '..n.shortPlace(b.hero)..', '..B.age(a)..d(-994)
end
function m.lifeSummary()local a=b.person
local A={}local cx,ao=0,nil
cx=b.Items and#b.Items.allProps()or 0
for w,j in ipairs(ah.contacts)do if not ao or(j.trust or 0)>ao.trust then ao=j end end
A[#A+1]=d(-995)..R((b.elapsed or 0)/365)..d(-996)..((b.elapsed or 0)%365)..d(-997)..(a.weeksExp or 0)..d(-998)
A[#A+1]=d(-999)..b.dollars(a.cash)..(cx>0 and(d(-1000)..cx)or'')..((b.Biz and#b.Biz.firms>0)and(d(-1001)..#b.Biz.firms)or'')..'.'local aG,b0=0,0
for f,z in pairs(a.crafts or{})do if z>b0 then aG,b0=f,z end end
if b0>0 then A[#A+1]=d(-1002)..B.craftName(aG)..' '..b0..'/100.'end
if ao and ao.trust>=30 then A[#A+1]=d(-1003)..ao.name..'.'end
if b.Past then
local a7={}for y=2,#b.Past.life do local C=b.Past.life[y];if C[4]then a7[#a7+1]=C[2]..': '..C[3]end end
for y=t(1,#a7-2),#a7 do A[#A+1]=a7[y]end
end
if b.Story and b.Story.epitaphLine then local c=b.Story.epitaphLine();if c then A[#A+1]=c end end
return A
end
function m.checkDeathBio()local a=b.person
if a and not a.alive and not m.bioSaved then
m.bioSaved=true
if b.Jobs and b.Jobs.current then b.Jobs.current=nil;a.job=nil end
local fR=B.birthYear(a)..'–'..b.year
local db=m.epitaph()local eQ=table.concat(B.bioLines(a),'\n')..'\n'..table.concat(m.lifeSummary(),'\n')..'\n'..db
if bP then bP.saveCompletedBio(a.name,fR,db,eQ)end
b.dirty=true
b.screen='bio_end'end
end
local function fd(a,J)if m.recovery then
m.recovery.daysLeft=m.recovery.daysLeft-1
B.heal(a,3)if m.recovery.daysLeft<=0 then
a.illness=0
m.recovery=nil
end
end
local aB=m.course
local dI=b.weekday()if aB and dI>=2 and dI<=4 and m.prisonDays<=0 then
if(b.hour or 16)<18 and a.energy>=14 and n.S(b.hero)==aB.cid then
a.energy=t(0,a.energy-10)aB.classesDone=aB.classesDone+1
if aB.classesDone>=aB.classesNeed then dg(aB,J)end
else
aB.missed=(aB.missed or 0)+1
end
end
local ek=n.C(b.hero)for w,T in ipairs(m.loans)do
if T.principal>0 then
m.accrueLoanDays(T,1)if(b.elapsed or 0)>=T.nextDueDay then
T.nextDueDay=(b.elapsed or 0)+7
if a.cash>=T.weeklyPay then
m.payLoan(T,N(T.principal+T.accruedInt,T.weeklyPay))
else
local cG=ek==T.country
T.stage=(T.stage or 0)+1
if T.stage>=4 and T.kind=='biz'then fj(T,J)elseif T.stage==1 and J then
J.stopReason=d(-1004)..T.weeklyPay..'.'elseif T.stage==3 and J then
J.stopReason=d(-1005)elseif T.stage==4 and J then
J.stopReason=d(-1006)elseif T.stage>=5 and cG and T.kind~='family'and m.countryLaw(T.country).debtArrest and m.prisonDays==0 then
m.prisonDays=7;T.stage=2
if b.Prison then b.Prison.enter(7)end
if J then J.stopReason=d(-1007)end
end
end
end
end
end
if m.prisonDays>0 then b.Code.day(a,J);if not a.alive then return end
else m.hearing(a,J)end
if m.prisonDays>0 then
m.prisonDays=m.prisonDays-1
m.servedDays=(m.servedDays or 0)+1
a.stress=Q((a.stress or 0)+2,0,100)if m.prisonDays==0 then
b.log(d(-1008),d(-1009))
if J then J.stopReason=d(-1009)end
end
end
m.checkDeathBio()end
local function ex(...)return(g.F[5012]or g.cold(5012,function()return g,m,B,d,b,n,t end))(...)end
local function fg(Y)return string.format('%.1f%%',Y*100)end
local function co(...)return(g.F[5013]or g.cold(5013,function()return g,m,B,ah,d,b,n,R,dg,t,N,fg end))(...)end
local function es()local a=b.person
if not a then b.screen='start';return end
b.header(d(-1093))b.bold(16,92,a.name,448,30)b.text(16,134,B.birthYear(a)..'–'..b.year,448,22)local I=b.wrap((m.epitaph()..'.'):gsub('%.%.$','.')..(a.deathNote and' '..a.deathNote or''),172,444,26)+8
b.line(14,I,466,I);I=I+10
for w,c in ipairs(m.lifeSummary())do I=b.wrap(c,I,444,26)+8 end
local dq=B.bioLines(a)local dh=b.Family and#b.Family.next()or 0
for y=1,#dq do if I<(dh>0 and 420 or 500)then I=b.wrap(dq[y],I,444,22,2)+6 end end
if dh>0 then b.btn(8,496,464,64,d(-1094),b.go('heir'))end
b.btn(8,568,464,64,d(-1095),function()b.inGame=false;b.Guide.newGame()end)b.btn(8,640,228,58,d(-1096),b.go('obit'))b.btn(244,640,228,58,d(-1097),function()b.inGame=false;b.open('roster',3)end)
b.btn(8,706,464,58,d(-1098),function()b.inGame=false;b.screen='start'end)end
function m.pack()local j=m.course
local aZ=j and table.concat({j.targetEdu,j.cid,aN(j.name),j.classesNeed,j.classesDone,j.missed,j.sponsored and 1 or 0},':')or''
local cC={}for w,_ in ipairs(m.loans)do
cC[#cC+1]=table.concat({_.id,_.country,string.format('%.2f',_.principal),string.format('%.4f',_.rate),string.format('%.2f',_.accruedInt),_.weeklyPay,_.nextDueDay,_.stage,_.kind},':')end
return m.prisonDays..'|'..aZ..'|'..table.concat(cC,',')
end
function m.unpack(as)m.course,m.loans,m.legalCase,m.recovery,m.prisonDays,m.bioSaved=nil,{},nil,nil,0,false
m.bond,m.charityDay,m.lastSelfStudyDay,m.visitDay,m.servedDays=nil,-99,-1,nil,0
if not as or as==''then return end
local fh,by,e0=as:match('^(%d+)|([^|]*)|(.*)$')m.prisonDays=tonumber(fh)or 0
if by and by~=''then
local dD,h,cH,ef,eb,cE,fx=by:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if dD then
m.course={targetEdu=tonumber(dD),cid=tonumber(h),name=aU(cH),classesNeed=tonumber(ef),classesDone=tonumber(eb),missed=tonumber(cE),sponsored=fx=='1'}
end
end
for aT in(e0 or''):gmatch('[^,]+')do
local Z,eg,fl,fs,d7,fM,e7,aF,eV=aT:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if Z then
m.loans[#m.loans+1]={id=tonumber(Z),country=tonumber(eg),principal=tonumber(fl),rate=tonumber(fs),
accruedInt=tonumber(d7),weeklyPay=tonumber(fM),nextDueDay=tonumber(e7),stage=tonumber(aF),kind=eV}end
end
end
b.EduLaw=m
g.reg('edu_law',{countryLaw=m.countryLaw,arrestChance=m.arrestChance,accrueLoanDays=m.accrueLoanDays,payLoan=m.payLoan,
checkDeathBio=m.checkDeathBio,day_step=fd,week_end=function()local H=m.bond
if H and b.Jobs and b.Jobs.current then
H.weeks=H.weeks-1
if H.weeks<=0 then m.bond=nil end
end
end,extra=function()local j=m.course
return{lc=m.legalCase,rec=m.recovery,bond=m.bond,ch=m.charityDay,st=m.lastSelfStudyDay,
v=m.visitDay,sd=m.servedDays,bio=m.bioSaved,fee=j and j.fee}end,setExtra=function(o)m.legalCase,m.recovery,m.bond=o.lc,o.rec,o.bond
m.charityDay,m.lastSelfStudyDay,m.visitDay,m.servedDays=o.ch or-99,o.st or-1,o.v,o.sd or 0
m.bioSaved=o.bio or false
if m.course then m.course.fee=o.fee or 40 end
end,pack=m.pack,unpack=m.unpack,deal_cards=function(ac)for w,_ in ipairs(m.loans)do
if _.principal>0 then
ac[#ac+1]={d(-1099)..b.dollars(math.ceil(_.principal+_.accruedInt)),function()b.open('bank',1)end}
break
end
end
if m.course then
ac[#ac+1]={d(-1100)..m.course.classesDone..'/'..m.course.classesNeed,function()b.open('edu_law',1)end}end
if m.legalCase then
ac[#ac+1]={d(-1101)..t(0,m.legalCase.dueDay-(b.elapsed or 0))..d(-1102)..m.legalCase.charge,function()b.open('law',1)end}
end
end,screens={clinic=ex,edu_law=function()co(1)end,bank=function()co(2)end,law=function()co(3)end,bio_end=es,},})
end
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aN,aU=b.L,b.esc,b.unesc
local n,ai=b.World,b.Civic
local ar={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local cf={1,1,2,10,40,1,1,2,10}local b8={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local dM={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local bO={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local dX={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local dW={'Discount (volume)','Market price','Premium (margin)'}local r={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=ar,SIZE=cf,
}function r.size(e)return cf[e.fmt]or 1 end
function r.start(df)local L=ar[df]local i=L[5]*L[6]*L[7]*(df==9 and 4 or 1)+L[12]*34+20
local c=i>=10000 and 1000 or i>=1000 and 100 or 10
return S(i/c)*c
end
function r.debtLimit(e)return e.illegal and 55 or t(55,S(r.start(e.fmt)*0.4))end
function r.retail(e)return e.fmt<=2 or e.fmt==9 end
local function aX(e)return b.Plant and b.Plant.has(e)end
function r.branchDef(bx)return b8[bx or 1]or b8[1]end
function r.branchName(bx)local H=r.branchDef(bx);return d(H[2],H[3])end
function r.rawName(bx)local H=r.branchDef(bx);return d(H[4],H[5])end
function r.activeProductsLine(e)if e.illegal then return d(-1103)end
if aX(e)then return b.Plant.line(e)end
local H=r.branchDef(e.prof or 1)local aI=b.ru and H[6]or H[7]local X=Q(e.level or 1,1,3)local A={}for y=1,X do A[#A+1]=aI[y]end
return table.concat(A,' + ')end
function r.nextWorkshopProduct(e)local H=r.branchDef(e.prof or 1)local aI=b.ru and H[6]or H[7]local fb=(e.level or 1)+1
return aI[fb]or d(-1104)end
function r.optimalStaff(e)if aX(e)then return b.Plant.stats(e).slots end
local L=ar[e.fmt]or ar[1]return t(1,L[5]*(e.level or 1))end
function r.weekNeed(e)if aX(e)then return R(b.Plant.stats(e).cap)end
return r.optimalStaff(e)*ar[e.fmt][6]end
function r.workerWeeklyWage(e)local v=n.Cities()[e.cid]return Q(S((ai.meanWeeklyWage(v)or 34)*0.68),14,60)
end
function r.cityProducesBranch(...)return(g.F[5014]or g.cold(5014,function()return r,d,n,N end))(...)end
function r.scanSupplyChain(...)return(g.F[5015]or g.cold(5015,function()return r,n end))(...)end
function r.effectiveSupplyCosts(e)
local u,H,j=r.supplyBase(e)if aX(e)then u=t(1,S(u*b.Plant.stats(e).raw*10)/10)end
return u,H,j
end
function r.supplyBase(...)return(g.F[5016]or g.cold(5016,function()return r,ar,d,bO,cf,b,n,t,S end))(...)end
function r.hasFirmIn(h)for w,e in ipairs(r.firms)do if e.cid==h and e.cond>0 then return true end end
return false
end
function r.raidRiskPct(e)if not e or not e.illegal or e.conserved or e.cond<=0 then return 0 end
return(b.Ward.raid(e))end
function r.listManagerCandidates(h,e)local a7=(e and r.size(e)or 1)^0.6
local A={}for b5=1,3 do
local bE=bO[b5]local cH=ai.mayor({originId=h*19+b5*11})A[b5]={tier=b5,name=cH,role=d(bE[2],bE[3]),exp=bE[4],salary=S(bE[5]*a7),maxShops=bE[8],
}end
return A
end
function r.hireManager(e,aY)if not e then return false end
return g.tx(function()if not aY then
e.hasManager=false;e.mgrTier=0;e.mgrName='';e.mgrPay=0
else
e.hasManager=true;e.mgrTier=aY.tier;e.mgrName=aY.name;e.mgrPay=aY.salary
b.log(d(-1115),d('В «'..e.name..'0HS'..aY.name..'0HT'..aY.exp..', $'..aY.salary..'0AW','0HU'..aY.name))end
return true
end)end
function r.openNew(...)return(g.F[5017]or g.cold(5017,function()return g,r,ar,d,b,n,Q,t,S end))(...)end
function r.acquireExisting(...)return(g.F[5018]or g.cold(5018,function()return g,r,ai,ar,dM,d,b,n,t,S end))(...)end
function r.upgradeCost(e)local L=ar[e.fmt]or ar[1]return S(L[4]*0.60*(e.level or 1))
end
function r.upgradeFirm(...)return(g.F[5019]or g.cold(5019,function()return g,r,d,b,aX,N end))(...)end
function r.liquidationValue(e)if not e then return 0 end
local L=ar[e.fmt]or ar[1]local eL=S(L[4]*(1+((e.level or 1)-1)*0.4)*(t(0,e.cond)/10.0)*0.55)local fz=S((e.stock or 0)*(e.unitCost or 2)*0.8)return t(0,(e.cash or 0)+fz+eL)
end
function r.closeAndSellFirm(...)return(g.F[5020]or g.cold(5020,function()return g,r,d,b,Q,t end))(...)end
function r.transferCash(e,bb)local a=b.person
if not e or not a or bb==0 then return false end
if bb>0 and a.cash<bb then return false,d(-1140)end
if bb<0 and e.cash<(-bb)then return false,d(-1141)end
return g.tx(function()a.cash=a.cash-bb
e.cash=e.cash+bb
return true
end)end
function r.buyBatch(e,cL)
if not e or e.cond<=0 or cL<=0 then return false end
local dG=(e.supplyMode or 0)==0 and e.unitCost or select(1,r.effectiveSupplyCosts(e))local aM=S(cL*dG)if e.cash<aM then return false,d(-1142)..b.dollars(aM)end
return g.tx(function()e.cash=e.cash-aM
e.unitCost=dG
e.stock=(e.stock or 0)+cL
return true
end)end
function r.payFrom(e,a6)local a=b.person
local u=Q(e.cash,0,a6);e.cash=e.cash-u;a6=a6-u
local H=Q(a.cash,0,a6);a.cash=a.cash-H;a6=a6-H
e.cash=e.cash-a6
end
local cl
local function e1(...)return(g.F[5021]or g.cold(5021,function()return r,bO,b,cl,aX,S end))(...)end
cl=function(...)return(g.F[5022]or g.cold(5022,function()return g,r,d,b,t end))(...)end
function r.bankrupt(e,J)e.cond=0;e.stock=0;e.conserved=true
e.lastEvent=d('0IZ'..e.name..'0Ia','"'..e.name..'0Ib')b.log(d(-1190),e.lastEvent)
if J then J.stopReason=e.lastEvent end
end
function r.reopen(e)return 30*r.size(e)end
function r.setConserved(e,bF)local a=b.person
if bF then return g.tx(function()e.conserved=true;e.rest=0;e.lastEvent=d(-1191);return true end)end
if e.cond<2 then return false,d(-1192)end
local j=r.reopen(e)if a.cash<j then return false,d(-1073)..b.dollars(j)..'.'end
return g.tx(function()a.cash=a.cash-j;e.conserved=false;e.lastEvent=d(-1193);return true end)
end
function r.repairCost(e)return t(8,S((ar[e.fmt]or ar[1])[4]*0.05))end
function r.repair(e)local a,j=b.person,r.repairCost(e)if e.cond>=10 then return false,d(-1194)end
if a.cash+t(0,e.cash)<j then return false,d(-1073)..b.dollars(j)end
return g.tx(function()r.payFrom(e,j);e.cond=N(10,e.cond+2);return true end)end
function r.stepFirmWeek(...)return(g.F[6001]or g.cold(6001,function()return r,ar,d,bO,b,n,aX,R,t,e1,N,S end))(...)end
function r.equity(e)return(e.cash or 0)+(e.stock or 0)*(e.unitCost or 0)end
function r.getOwnedOverride(h,f,a1)for w,e in ipairs(r.firms)do
if e.cid==h and e.acqK==f and e.acqU==a1 and e.cond>0 then
return{annualSales=(e.lastSales or 0)*312,condition=e.cond}
end
end
return nil
end
function r.getNewFirmsCityDelta(h,ei)local cr,cs=0,0
for w,e in ipairs(r.firms)do
if e.cid==h and e.acqK==0 and not e.illegal and not e.conserved and e.cond>0 then
local c7=(e.lastSales or 0)*312
cr=cr+c7
cs=cs+R(c7*(ei or 5)/100)end
end
return cr,cs
end
local function dF(bl)return function()local au,D=bl();b.err=not au and D or nil end end
local function ew(...)return(g.F[6002]or g.cold(6002,function()return g,b8,r,ar,d,dW,dX,b,n,aX,Q,R,t,N,S,dF end))(...)end
function r.credit(...)return(g.F[6003]or g.cold(6003,function()return g,d,b end))(...)end
local function ev(...)return(g.F[6004]or g.cold(6004,function()return r,d,b end))(...)end
local function et(...)return(g.F[6005]or g.cold(6005,function()return g,r,d,b,t,S,dF end))(...)end
local function eu()local x=r.pendingEvent
if not x then b.screen=#r.firms>0 and'business'or'place';return end
b.header(x.title)local I=b.wrap(x.desc,80,444,26)for y,dx in ipairs(x.opts)do
b.btn(8,t(230,I+22)+(y-1)*84,464,74,dx[1],function()dx[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function r.grow(e)local L,bq=ar[e.fmt]or ar[1],r.size(e)
e.unitCost,e.sellPrice,e.delivery,e.upkeep=L[7],L[8],L[10],L[11]if e.rent>0 then e.rent=L[9]end
e.workers,e.stock,e.cash,e.mgrPay=e.workers*bq,e.stock*bq,e.cash*bq,S((e.mgrPay or 0)*bq^0.6)e.lastSales,e.lastProfit,e.reserve=e.lastSales*bq,e.lastProfit*bq,r.start(e.fmt)
end
function r.pack()local A={}for w,e in ipairs(r.firms)do
A[#A+1]=table.concat({e.id,e.cid,e.fmt,aN(e.name),e.cash,e.stock,e.unitCost,e.sellPrice,e.rent,e.delivery,e.upkeep,e.taxPct,e.workers,e.hasManager and 1 or 0,e.conserved and 1 or 0,e.cond,e.acqK,e.acqU,e.lastSales,e.lastProfit,
e.level or 1,e.illegal and 1 or 0,e.prof or 1,e.priceMode or 2,e.supplyMode or 1,e.mgrTier or 0,aN(e.mgrName or''),e.mgrPay or 0,e.autoDiv and 1 or 0,e.reserve or r.start(e.fmt)},':')end
return r.nextId..'|'..table.concat(A,';')end
function r.unpack(as)r.firms,r.nextId,r.pendingEvent={},1,nil
if not as or as==''then return end
local e8,eO=as:match('^(%d+)|(.*)$')r.nextId=tonumber(e8)or 1
for aT in(eO or''):gmatch('[^;]+')do
local a={}for o in(aT..':'):gmatch('([^:]*):')do a[#a+1]=o end
if#a>=20 then
r.firms[#r.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=aU(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=aU(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=r
g.reg('business',{hasFirmIn=r.hasFirmIn,stepFirmWeek=r.stepFirmWeek,upgradeFirm=r.upgradeFirm,
scanSupplyChain=r.scanSupplyChain,getOwnedOverride=r.getOwnedOverride,getNewFirmsCityDelta=r.getNewFirmsCityDelta,week_end=function(w,J)for w,e in ipairs(r.firms)do r.stepFirmWeek(e,nil,J)end
end,extra=function()local dc={}for w,e in ipairs(r.firms)do dc[e.id]={b=e.boost,i=e.idle,r=e.rest,w=e.wear,e=e.lastEvent,d=e.deal,a=e.age}end
local x=r.pendingEvent
return{z=1,f=dc,ek=x and x.kind,ef=x and x.firmId,sel=r.selIdx}end,setExtra=function(o)r.selIdx=o.sel or 1
for w,e in ipairs(r.firms)do
if not o.z then r.grow(e)end
local u=o.f and o.f[e.id]if u then e.boost,e.idle,e.rest,e.wear,e.lastEvent,e.deal,e.age=u.b,u.i,u.r,u.w,u.e or'',u.d,u.a end
if o.ek and e.id==o.ef then r.pendingEvent=cl(e,o.ek);r.pendingEvent.kind=o.ek end
end
end,pack=r.pack,unpack=r.unpack,deal_cards=function(ac)if#r.firms>0 then
local e=r.firms[1]ac[#ac+1]={e.name..': '..d(-1300)..b.dollars(e.cash)..' ('..(e.lastProfit>=0 and'+'or'')..b.dollars(e.lastProfit)..d(-1301),
function()b.open('business',1)end}end
end,screens={business=ew,biz_mgr=ev,biz_cash=et,biz_event=eu,},})
end
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aN,aU,aR=b.L,b.esc,b.unesc,b.roll
local n,ai,ah,B=b.World,b.Civic,b.Know,b.Hero
local d_={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local dZ={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local l={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function l.rankTitle()return(b.ru and d_ or dZ)[l.rank or 0]end
function l.placeBet(...)return(g.F[6006]or g.cold(6006,function()return g,d,l,b,N end))(...)end
function l.settleBet(...)return(g.F[6007]or g.cold(6007,function()return g,d,l,b,S end))(...)end
function l.openBookie(...)return(g.F[6008]or g.cold(6008,function()return g,d,l,b end))(...)end
function l.createPrivateLoan(...)return(g.F[6009]or g.cold(6009,function()return g,d,l,b end))(...)end
function l.accrueContractWeek(j)if not j or j.status~='active'or j.principal<=0 then return 0 end
j.interestAcc=(j.interestAcc or 0)+(j.wkFee or 0)
return j.principal+j.interestAcc
end
function l.applyContractPayment(...)return(g.F[6010]or g.cold(6010,function()return g,d,b,t,N end))(...)end
function l.resolveOverdue(...)return(g.F[6011]or g.cold(6011,function()return g,ah,d,l,b,n,R,N end))(...)end
function l.orgCitiesInCountry(ba)local aI={}for h,j in ipairs(n.Cities())do
if not j.ghost and j.country==ba and j.class>=2 then aI[#aI+1]=h end
end
if#aI==0 then
for h,j in ipairs(n.Cities())do if not j.ghost and j.country==ba then aI[#aI+1]=h end end
end
return aI
end
function l.joinOrganization(h)if l.rank>0 then return false end
return g.tx(function()l.rank=1;l.orgCid=h;l.endorsements=0
return true
end)end
l.NEED={2,5,9}function l.canPromote()local be=l.NEED[l.rank]if not be then return false,d(-1325)end
if l.endorsements<be then return false,d(-1326)..be..d(-1327)..l.endorsements end
return true
end
function l.promoteRank(...)return(g.F[6012]or g.cold(6012,function()return g,d,l,b,n,R end))(...)end
function l.runUnionVote(fI,fH)if l.rank<4 then return false end
return g.tx(function()if fI>=fH then
return true,'kept'else
l.orgTreasury=0
l.rank=3
return true,'transferred'end
end)end
function l.removeDeadNpc(cI)
l.deadNpcs[cI]=true;if b.Owner then b.Owner.bury(cI)end
for y=#ah.contacts,1,-1 do
if ah.contacts[y].name==cI then table.remove(ah.contacts,y)end
end
end
function l.startMission(h)if l.mission and l.mission.stage~='done'then return false end
l.lastMissionDay=b.elapsed or 0
local aq=ai.mayor({originId=h*19+3})if l.deadNpcs[aq]then aq=aq..' II'end
return g.tx(function()l.mission={id=(b.txSeq or 0)+1,cid=h,targetNpc=aq,reward=55+l.rank*15,stage='conflict',outcome='',
}return true,l.mission
end)end
function l.resolveMission(...)return(g.F[6013]or g.cold(6013,function()return g,B,d,l,b,n,Q,R,t,aR end))(...)end
local function fy(a,J)
for w,H in ipairs(l.bets)do
if H.status=='open'and(b.elapsed or 0)>=H.matchDay then l.settleBet(H)end
end
l.betNet4w=R((l.betNet4w or 0)*0.75)for w,j in ipairs(l.contracts)do
if j.status=='active'then
l.accrueContractWeek(j)if j.role=='lender'then
j.partyCash=(j.partyCash or 0)+6+b.rollHero(10)local aj=N(j.partyCash,12,j.principal+j.interestAcc)if aj>0 and b.rollHero(100)<=75 then
l.applyContractPayment(j,aj)if J then J.earned=(J.earned or 0)+aj end
end
elseif(b.elapsed or 0)>=j.dueDay then
local bz=N(j.principal+j.interestAcc,t(10,R((j.principal+j.interestAcc)*0.25)))j.dueDay=(b.elapsed or 0)+7
if a.cash>=bz then l.applyContractPayment(j,bz)else
j.late=(j.late or 0)+1
a.stress=Q((a.stress or 0)+10,0,100)local az
if j.late>=3 and b.rollHero(100)<=60 then
a.health=t(5,a.health-18);j.interestAcc=j.interestAcc+6
az=d(-1332)else
az=d(-1333)..bz..d(-1334)
end
b.log(d(-1335),az)if J then J.stopReason=az end
end
end
end
end
for f=#l.contracts,1,-1 do if l.contracts[f].status~='active'then table.remove(l.contracts,f)end end
if l.rank>=2 and a.alive then
local bm=l.rank==2 and 12 or l.rank==3 and 30 or 70
a.cash=a.cash+bm;l.orgTreasury=l.orgTreasury+bm
if J then J.earned=(J.earned or 0)+bm end
local dK=R((b.elapsed or 0)/7)if l.rank==4 and dK-(l.lastVoteWeek or 0)>=(g.cfg.mafiaTermWeeks or 13)then
l.lastVoteWeek=dK
local v=n.Cities()[l.orgCid]
local i=t(2,#l.orgCitiesInCountry(v and v.country or 1))local b2=0
for w=1,i do if b.rollHero(100)<=52+N(20,l.endorsements)then b2=b2+1 end end
local w,fo=l.runUnionVote(b2,i-b2)local az=fo=='kept'and d(-1336)or d(-1337)
b.log(d(-1338),az)if J then J.stopReason=az end
end
end
end
local function eI(...)return(g.F[6014]or g.cold(6014,function()return g,ah,d,l,b,n,t,N end))(...)end
function l.pack()local a8,aZ,cn={},{},{}for w,H in ipairs(l.bets)do
a8[#a8+1]=table.concat({H.id,H.cid,H.stake,H.odds10,H.matchDay,H.status},':')end
for w,j in ipairs(l.contracts)do
aZ[#aZ+1]=table.concat({j.id,j.role,aN(j.party),j.cid,j.principal,j.interestAcc,j.wkFee,j.dueDay,j.partyCash,j.status},':')end
for f in pairs(l.deadNpcs)do cn[#cn+1]=aN(f)end
local D=l.mission
local cE=D and table.concat({D.id,D.cid,aN(D.targetNpc),D.reward,D.stage,aN(D.outcome or'')},':')or''return table.concat({l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil
},':')..'|'..table.concat(a8,',')..'|'..table.concat(aZ,',')..'|'..table.concat(cn,',')..'|'..cE
end
function l.unpack(as)l.bets,l.contracts,l.deadNpcs,l.mission={},{},{},nil
l.bookie,l.lastVoteWeek,l.lastMissionDay,l.lastEveningDay,l.lastBetMsg,l.betSeq=nil,0,-99,-1,nil,0
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=1,0,0,0,0,0,0
if not as or as==''then return end
local dj,ea,by,eq,cD=as:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if dj then
local u={}for o in(dj..':'):gmatch('([^:]*):')do u[#u+1]=tonumber(o)or 0 end
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=u[1],u[2],u[3],u[4],u[5],u[6],u[7]end
for aT in(ea or''):gmatch('[^,]+')do
local Z,h,aF,fc,e2,fA=aT:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if Z then l.bets[#l.bets+1]={id=tonumber(Z),cid=tonumber(h),stake=tonumber(aF),odds10=tonumber(fc),matchDay=tonumber(e2),status=fA}end
end
for aT in(by or''):gmatch('[^,]+')do
local a={};for o in(aT..':'):gmatch('([^:]*):')do a[#a+1]=o end
if#a>=10 then
l.contracts[#l.contracts+1]={id=tonumber(a[1]),role=a[2],party=aU(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aT in(eq or''):gmatch('[^,]+')do l.deadNpcs[aU(aT)]=true end
if cD and cD~=''then
local a={};for o in(cD..':'):gmatch('([^:]*):')do a[#a+1]=o end
if#a>=6 then
l.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=aU(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=aU(a[6])}
end
end
end
b.Under=l
g.reg('underworld',{placeBet=l.placeBet,settleBet=l.settleBet,createPrivateLoan=l.createPrivateLoan,accrueContractWeek=l.accrueContractWeek,applyContractPayment=l.applyContractPayment,promoteRank=l.promoteRank,
runUnionVote=l.runUnionVote,startMission=l.startMission,resolveMission=l.resolveMission,morning=function(a,J)if l.mission and l.mission.stage~='done'and J then
J.stopReason=d(-1399)
end
end,week_end=fy,extra=function()local dn={}for w,j in ipairs(l.contracts)do if(j.late or 0)~=0 then dn[j.id]=j.late end end
return{b=l.bookie,v=l.lastVoteWeek,m=l.lastMissionDay,e=l.lastEveningDay,s=l.betSeq,late=dn}
end,setExtra=function(o)l.bookie,l.lastVoteWeek,l.lastMissionDay=o.b,o.v or 0,o.m or-99
l.lastEveningDay,l.betSeq=o.e or-1,o.s or 0
for w,j in ipairs(l.contracts)do j.late=o.late and o.late[j.id]or 0 end
end,pack=l.pack,unpack=l.unpack,
deal_cards=function(ac)for w,j in ipairs(l.contracts)do
if j.status=='active'then
ac[#ac+1]={d(-1400)..j.id..': $'..(j.principal+j.interestAcc),function()b.open('underworld',2)end}break
end
end
if l.mission and l.mission.stage~='done'then
ac[#ac+1]={d(-1401),function()b.open('underworld',3)end}end
end,screens={underworld=eI},})
end
do
local b=g.V
local R,aW,N,t,S,Q=g.math.fl,g.math.abs,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local n,ai,ah,B,ab=b.World,b.Civic,b.Know,b.Hero,b.Items
local s={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local O={list={},pending=nil,next=25,news=nil}b.Story,b.Events=s,O
local am
local function P(z)return z and d(z[1],z[2])or''end
local function cZ(v)return(v.d and(v.d.care+v.d.clean+v.d.safe)or 10)+(v.class or 1)*6+(v.now or 0)*2 end
local function b1(aw,fu)local ao,a8
for w,Z in ipairs(aw)do
local c=fu(n.Cities()[Z],Z)if c and(not a8 or c>a8)then ao,a8=Z,c end
end
return ao
end
local function dH(aw)return b1(aw,function(v)return v.class==1 and 100-cZ(v)-(v.now or 0)*10 or nil end)end
local function cN(aw)return b1(aw,function(v)return cZ(v)end)end
local function fk(aw)return b1(aw,function(v)return v.class>=2 and 100-cZ(v)or nil end)end
local function e3(aw)return b1(aw,function(v)return(v.now or 0)*10-(v.d and v.d.clean or 5)end)end
local function aO(h,fa,dz)local j=n.Cities()[h]local fN,fP=n.xy(j.cells[1])local A={}for Z,v in ipairs(n.Cities())do
if Z~=h and not v.ghost and(not v.roadNet or v.roadNet==j.roadNet)and(not dz or dz(v))then
local fO,fQ=n.xy(v.cells[1])A[#A+1]={Z,aW(fN-fO)+aW(fP-fQ)}
end
end
table.sort(A,function(u,H)if u[2]==H[2]then return u[1]<H[1]end;return u[2]<H[2]end)local C=A[N(fa or 1,#A)]return C and C[1]or h
end
local function a4(h,D)D.cid=h;s.mods[#s.mods+1]=D;return D end
local function ak(cO,cp,fp,h,cW)local j=ah.addContact(d(cO,cp),fp,h,0);j.trust=cW;return j end
local function bH(fC,cO,cp)b.log(fC,d(cO,cp))end
local a3={{id='plain',story='letter',t={'0Lw','0Lw'},d={'0Lx','0Lx'}},{id='village',story='road',native=true,pick=dH,t={'0Ly','0Ly'},
d={'0Lz','0Lz'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
B.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=fk,t={'0L+','0L+'},
d={'0L-','0L-'},go=function(a,h)a.cash,a.rations,a.noKin=16,3,true
a4(h,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(h);ai.economy()end
ab.ownedHome[h]={cond=2,upkeep=4,tenant=false,rentRate=20}B.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=cN,t={'0M0','0M0'},d={'0M1','0M1'},
go=function(a)a.cash=110;a.traits.lame=true;ab.bag[15]=1;a.stats[6]=N(10,a.stats[6]+1)end},{id='face',story='own_way',pick=cN,t={'0M2','0M2'},d={'0M3','0M3'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=N(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=e3,t={'0M4','0M4'},d={'0M5','0M5'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'0M6','0M6'},d={'0M7','0M7'},go=function(a,h)a.cash=40;a.traits.deaf=true;B.gainCraft(a,7,26)
ak('Мастер Аким','Master Akim',d(-1416),h,48)end},{id='debt',story='debt',native=true,t={'0M9','0M9'},d={'0MA','0MA'},
go=function(a,h)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=n.Cities()[h].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'0MB','0MB'},
d={'0MC','0MC'},go=function(a,h)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=N(10,a.stats[1]+1);a.tent=true;a.rations=3
ak('Гриша Сиплый','Hoarse Gregory',d(-1421),h,40)
end},{id='heir',story='house',t={'0ME','0ME'},d={'0MF','0MF'},go=function(a,h)a.cash,a.noKin=20,true
ab.ownedHome[h]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'0MG','0MG'},d={'0MH','0MH'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=N(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'0MI','0MI'},d={'0MJ','0MJ'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'0MK','0MK'},d={'0ML','0ML'},go=function(a,h)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=N(10,a.stats[1]+1),N(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'0MM','0MM'},d={'0MN','0MN'},
go=function(a,h)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
B.gainCraft(a,6,16);B.gainCraft(a,4,8)ak('Боцман Рябой','Pockmarked Boatswain',d(-1432),h,42)end},{id='outcast',story='will',native=true,pick=cN,t={'0MP','0MP'},
d={'0MQ','0MQ'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,t(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=N(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'0MR','0MR'},d={'0MS','0MS'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=N(10,a.stats[6]+2);a.mood=60;B.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'0MT','0MT'},d={'0MU','0MU'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=t(3,a.edu or 1);B.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=dH,t={'0MV','0MV'},d={'0MW','0MW'},go=function(a,h)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
B.gainCraft(a,8,24)ab.ownedHome[h]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=n.Cities()[h].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}s.ORIGINS=a3
function s.originTitle(y)return P(a3[y or s.origin].t)end
local bQ={lame={{'0MX','0MX'},{'0MY','0MY'}},
scar={{'0MZ','0MZ'},{'0Ma','0Ma'}},lungs={{'0M4','0M4'},{'0Mb','0Mb'}},
deaf={{'0M6','0M6'},{'0Mc','0Mc'}},shell={{'0Md','0Md'},{'0Me','0Me'}},
record={{'0Mf','0Mf'},{'0Mg','0Mg'}},foreign={{'0Mh','0Mh'},{'0Mi','0Mi'}},
}s.TRAITS=bQ
function s.traitLines(a)local A={}for w,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and bQ[f]then A[#A+1]={P(bQ[f][1]),P(bQ[f][2])}end
end
return A
end
function s.trustGain(a,i)if a.traits and((a.traits.deaf and not ab.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return t(1,R(i*0.6))end
return i
end
local function at(h)return n.S(b.hero)==h end
local function aj(a,i)
if a.cash<i then b.err=d(-1453)..b.dollars(i);return false end
a.cash=a.cash-i;return true
end
local function cJ(h)return ab.ownedHome[h]end
local function aV(a,c,fL)return(a.weeksExp or 0)-(c.wk or 0)>=fL end
local function U(a,i)a.stress=Q((a.stress or 0)-i,0,100);a.mood=Q((a.mood or 60)+i,0,100)end
local function ad(h,i)if b.Politics then b.Politics.addFame(h,i)end end
local function bZ()local cS=0
for w,_ in ipairs(b.EduLaw and b.EduLaw.loans or{})do if _.kind=='family'then cS=cS+_.principal+_.accruedInt end end
return cS
end
local aK={{{'0Mk','0Mk'}}}local bv={letter={t={'0Ml','0Ml'},{x={'0Mm',
'0Mm'},o={{{'0Mn','0Mn'}}},aim={'0Mo','0Mo'},
start=function(c,h)c.cid=aO(h,2)end,done=function(a,c)return at(c.cid)end},{x={'0Mp','0Mp'},
o={{{'0Mq','0Mq'},function(a)a.cash=a.cash+30 end},{{'0Mr','0Mr'},function(a,c)ak('Савва','Savva',d(-1462),c.cid,62);a.hasRec=true;U(a,10);c.n=1 end},{{'0Mt','0Mt'},function(a,c)ak('Савва','Savva',d(-1462),c.cid,45);B.gainCraft(a,9,10);B.gainCraft(a,8,6);c.n=2 end}},
aim={'0Mu','0Mu'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'0Mv',
'0Mv'},o={{{'0Mw','0Mw'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);U(a,15)end}}}},
road={t={'0Mx','0Mx'},{x={'0My','0My'},
o=aK,aim={'0Mz','0Mz'},start=function(c,h)c.home=h;c.cid=aO(h,1,function(v)return v.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'0M+',
'0M+'},o={{{'0M-','0M-'},function(a,c)if not aj(a,20)then return false end
a4(c.home,{clean=3,care=1,left=1,total=0});ai.refresh();ad(c.home,20);a.energy=t(5,a.energy-20);c.n=1;U(a,10)bH(d(-1472),'Деревня получила чистую воду.','The village has clean water now.')end},{{'0N1','0N1'}}},
aim={'0N2','0N2'},done=function(a,c)return at(c.cid)end},{x={'0N3',
'0N3'},o=aK,aim={'0N4','0N4'},done=function(a,c)return ab.lease~=nil and aV(a,c,4)end},
{x={'0N5','0N5'},
o={{{'0N6','0N6'},function(a,c)ak('Земляк Тихон','Tikhon from home',d(-1479),c.cid,58);U(a,12)end},{{'0N8','0N8'},function(a,c)if not aj(a,15)then return false end;ad(c.home,15);U(a,18)end}}}},
rebuild={t={'0N9','0N9'},{x={'0NA','0NA'},
o={{{'0NB','0NB'},function(a,c)a.energy=t(5,a.energy-25);ad(c.home,8)end}},start=function(c,h)c.home=h;c.cid=h end,aim={'0NC','0NC'},
done=function(a,c)local q=cJ(c.home);return aV(a,c,3)or(q and q.cond>=4)end},{x={'0ND','0ND'},
o={{{'0NE','0NE'},function(a,c)if not aj(a,15)then return false end;a4(c.home,{clean=4,econ=6,left=1,total=0});ai.refresh();ad(c.home,15)end},{{'0NF','0NF'},function(a,c)if not aj(a,15)then return false end;a4(c.home,{care=4,econ=6,left=1,total=0});ai.refresh();ad(c.home,15)end},
{{'0NG','0NG'},function(a,c)if not aj(a,5)then return false end;a4(c.home,{safe=4,econ=6,left=1,total=0});ai.refresh();ad(c.home,12);a.stress=Q(a.stress+8,0,100)end}},aim={'0NH','0NH'},done=function(a,c)return b.elapsed-c.day>=150 and at(c.home)end},
{x={'0NI','0NI'},
o={{{'0NJ','0NJ'},function(a,c)ad(c.home,35);a.hasRec=true end},{{'0NK','0NK'},function(a)U(a,20)end}}}},own_way={t={'0NL','0NL'},
{x={'0NM','0NM'},
o={{{'0NN','0NN'}}},aim={'0Mo','0Mo'},start=function(c,h)c.cid=aO(h,1,function(v)return v.class>=2 or(v.now or 0)>0 end)end,done=function(a,c)return at(c.cid)end},{x={'0NO',
'0NO'},o={{{'0NP','0NP'},function(a)B.gainCraft(a,7,14);B.gainCraft(a,11,10)end},
{{'0NQ','0NQ'},function(a)if not aj(a,10)then return false end
local Z=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
ab.bag[Z]=1
bH(d(-1499),'Вам сделали: '..ab.def(Z)[2]..'.','They made you: '..ab.def(Z)[3]..'.')
end},{{'0NS','0NS'},function(a,c)ak('Вера из артели','Vera of the workshop',d(-1501),c.cid,64);a.hasRec=true;U(a,10)end}},aim={'0NU','0NU'},done=function(a,c)return aV(a,c,12)end},
{x={'0NV','0NV'},
o={{{'0NW','0NW'},function(a)local j=n.S(b.hero)or a.startCid;ak('Ученик Мишка','Misha the pupil',d(-1505),j,60);ad(j,12);U(a,20)end},{{'0NY','0NY'},function(a)U(a,10)end}}}},
debt={t={'0NZ','0NZ'},{x={'0Na','0Na'},
o=aK,aim={'0Nb','0Nb'},start=function(c,h)c.cid=h end,done=function()return bZ()<=90 end},{x={'0Nc',
'0Nc'},o={{{'0Nd','0Nd'},function(a,c)for w,_ in ipairs(b.EduLaw.loans)do if _.kind=='family'then _.principal,_.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(-1512),70,14,3);b.err=d(-1513)else b.err=d(-1514)end
end},{{'0Nh','0Nh'},function(a)U(a,5);a.hasRec=true end}},aim={'0Ni','0Ni'},done=function()return bZ()<=0 end},{x={'0Nj',
'0Nj'},o={{{'0Nk','0Nk'},function(a,c)U(a,30);ak('Лазарь','Lazar',d(-1519),c.cid,60)end}}}},
comrade={t={'0Nm','0Nm'},{x={'0Nn','0Nn'},
o={{{'0No','0No'}},{{'0Np','0Np'},function(a,c)c.n=1;a.stress=Q(a.stress+8,0,100)end}},start=function(c,h)c.cid=aO(h,2)end,aim={'0Mo','0Mo'},done=function(a,c)return at(c.cid)end},
{x={'0Nq','0Nq'},
o={{{'0Nr','0Nr'},function(a,c)ak('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1526),c.cid,58);U(a,12);c.n=2 end},{{'0Nt','0Nt'},function(a,c)ak('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1526),c.cid,48);a.stress=Q(a.stress+6,0,100)end},
{{'0Nu','0Nu'},function(a,c)if not aj(a,15)then return false end;ak('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(-1526),c.cid,52);U(a,6)end}},aim={'0Nv','0Nv'},done=function(a,c)return aV(a,c,8)end},
{x={'0Nw','0Nw'},
o={{{'0Nx','0Nx'},function(a)a.traits.shell=nil;a.chronic=0;U(a,25)end},{{'0Ny','0Ny'},function(a)if not aj(a,8)then return false end;a.traits.shell=nil;U(a,22);a.hasRec=true end}}}},
shore={t={'0Nz','0Nz'},{x={'0N+','0N+'},
o=aK,start=function(c,h)c.cid=aO(h,2)end,aim={'0N-','0N-'},done=function(a,c)return ab.lease~=nil and aV(a,c,4)end},{x={'0O0',
'0O0'},o={{{'0O1','0O1'}},{{'0O2','0O2'},function(a)a.stress=Q(a.stress+5,0,100)end}},aim={'0Mo','0Mo'},done=function(a,c)return at(c.cid)end},
{x={'0O3','0O3'},
o={{{'0O4','0O4'},function(a)a.cash=a.cash+65;U(a,10)end},{{'0O5','0O5'},function(a,c)ak('Боцман Рябой','Pockmarked Boatswain',d(-1542),c.cid,72);ad(c.cid,25);a.cash=a.cash+20;U(a,20)end}}}},
will={t={'0O7','0O7'},{x={'0O8',
'0O8'},o=aK,start=function(c,h)c.cid=h end,aim={'0O9','0O9'},done=function(a,c)return aV(a,c,10)end},
{x={'0OA','0OA'},
o={{{'0OB','0OB'},function(a,c)c.n=1;U(a,6)end},{{'0OC','0OC'},function(a,c)c.n=2 end},{{'0OD','0OD'},function(a,c)c.n=3;a.stress=Q(a.stress+10,0,100)end}},aim={'0OE','0OE'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'0OF','0OF'},
o={{{'0OG','0OG'},function(a)a.cash=a.cash+150;U(a,10)end},{{'0OH','0OH'},function(a,c)a4(c.cid,{care=3,left=1,total=0});ai.refresh();ad(c.cid,35);a.hasRec=true;U(a,22)end}}}},
canvas={t={'0OI','0OI'},{x={'0OJ','0OJ'},
o={{{'0OK','0OK'}}},start=function(c,h)c.cid=aO(h,2,function(v)return v.class>=2 end)end,aim={'0Mo','0Mo'},done=function(a,c)return at(c.cid)end},{x={'0OL',
'0OL'},o={{{'0OM','0OM'},function(a,c)a.cash=a.cash+28;a.energy=t(5,a.energy-20);ad(c.cid,8);c.n=1 end},
{{'0ON','0ON'},function(a,c)B.gainCraft(a,13,15);a.hasRec=true;c.n=2;U(a,8)end},{{'0OO','0OO'},function(a,c)if not aj(a,30)then return false end;c.n=3;U(a,18)end}},
aim={'0OP','0OP'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'0OQ',
'0OQ'},o={{{'0OR','0OR'},function(a)a.cash=a.cash+120;ad(n.S(b.hero)or a.startCid,20);U(a,10)end},
{{'0OS','0OS'},function(a)ad(n.S(b.hero)or a.startCid,35);U(a,28)end}}}},exile={t={'0OT','0OT'},{x={'0OU',
'0OU'},o={{{'0OV','0OV'}},{{'0OW','0OW'},function(a)U(a,6)end}},start=function(c,h)c.cid=h end,
aim={'0OX','0OX'},done=function(a,c)return aV(a,c,12)end},{x={'0OY',
'0OY'},o={{{'0OZ','0OZ'},function(a,c)c.n=1;ad(c.cid,25);a.traits.record=nil;B.gainCraft(a,15,8)end},
{{'0Oa','0Oa'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=t(0,a.mood-25)end},{{'0Ob','0Ob'},function(a,c)c.n=3;a.stress=Q(a.stress+8,0,100)end}},aim={'0Oc','0Oc'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'0Od','0Od'},
o={{{'0Oe','0Oe'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;ak('Пристав Ганс','Officer Hans',d(-1577),c.cid,60);U(a,22)end},{{'0Og','0Og'},function(a)a.traits.record=nil;a.cash=a.cash+40;U(a,10)end}}}},
land={t={'0Oh','0Oh'},{x={'0Oi','0Oi'},
o=aK,start=function(c,h)c.home=h;c.cid=aO(h,1,function(v)return v.class>=2 end)end,aim={'0Oj','0Oj'},done=function()return bZ()<=70 end},{x={'0Ok',
'0Ok'},o={{{'0Ol','0Ol'},function(a,c)a.cash=a.cash+60;c.n=1;ad(c.home,-8)end},
{{'0Om','0Om'},function(a,c)c.n=2;a.energy=t(5,a.energy-15);ad(c.home,20);a.cash=a.cash+25 end},{{'04f','04f'},function(a,c)c.n=3;U(a,6)end}},aim={'0Ni','0Ni'},done=function()return bZ()<=0 end},
{x={'0On','0On'},
o={{{'0Oo','0Oo'},function(a,c)ak('Сашка с межи','Sasha from next door',d(-1505),c.home,60);B.gainCraft(a,8,10);U(a,22)end},{{'0Op','0Op'},function(a,c)a4(c.home,{econ=8,care=1,left=1,total=0});ai.refresh();ad(c.home,30);a.hasRec=true end}}}},
legacy={t={'0Oq','0Oq'},{x={'0Or','0Or'},
o={{{'0Os','0Os'},function(a)U(a,8)end},{{'0Ot','0Ot'},function(a,c)c.n=1 end}},start=function(c,h)c.cid=h end,aim={'0Ou','0Ou'},done=function(a,c)return aV(a,c,10)end},
{x={'0Ov','0Ov'},
o={{{'0Ow','0Ow'},function(a)a.cash=a.cash+22 end},{{'0Ox','0Ox'},function(a)U(a,16);a.hasRec=true end}},aim={'0Oy','0Oy'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'0Oz','0Oz'},
o={{{'0O+','0O+'},function(a,c)ad(c.cid,12);U(a,25)end},{{'0O-','0O-'},function(a)U(a,14);B.gainCraft(a,16,6)end},{{'0P0','0P0'},function(a)U(a,18)end}}}},second={t={'0P1','0P1'},
{x={'0P2','0P2'},
o={{{'0P3','0P3'}}},start=function(c,h)c.cid=h end,aim={'0P4','0P4'},done=function(a,c)return aV(a,c,4)end},{x={'0P5',
'0P5'},o={{{'0P6','0P6'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(-1607),60,21,3);b.err=d(-1608)end
end},{{'04f','04f'},function(a)a.stress=Q(a.stress+10,0,100)end},{{'0P9','0P9'},function(a,c)local j=ak('Гриша Сиплый','Hoarse Gregory',d(-1610),c.cid,70);j.role=d(-1610);a.energy=t(5,a.energy-15);c.n=2 end}},
aim={'0PB','0PB'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'0PC',
'0PC'},o={{{'0PD','0PD'},function(a,c)a.traits.record=nil;U(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'0PE','0PE'},{x={'0PF','0PF'},
o=aK,start=function(c,h)c.home=h;c.cid=h end,aim={'0PG','0PG'},done=function(a,c)local q=cJ(c.home);return not q or q.cond>=4 end},{x={'0PH',
'0PH'},o={{{'0PI','0PI'},function(a)a.cash=a.cash+35 end},
{{'0PJ','0PJ'},function(a,c)c.n=1;U(a,8)end}},aim={'0PK','0PK'},done=function(a,c)local q=cJ(c.home);return not q or q.cond>=8 end},{x={'0PL',
'0PL'},o={{{'0PM','0PM'},function(a,c)U(a,25);if c.n==1 then ak('Господин Н.','Mr N.',d(-1623),c.home,75);a.cash=a.cash+60 else ak('Господин Н.','Mr N.',d(-1623),c.home,45)end end}}}},
stranger={t={'0PO','0PO'},{x={'0PP','0PP'},
o=aK,start=function(c,h)c.cid=h end,aim={'0PQ','0PQ'},done=function(a)return ab.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'0PR',
'0PR'},o={{{'0PS','0PS'},function(a,c)if not aj(a,10)then return false end;ak('Мария с рынка','Maria from the market',d(-1629),c.cid,66);U(a,12)end},
{{'0PU','0PU'},function(a,c)ak('Мария с рынка','Maria from the market',d(-1629),c.cid,35)end},{{'0PV','0PV'},function(a)a.mood=t(0,a.mood-10)end}},aim={'0PW','0PW'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'0PX','0PX'},
o={{{'0PY','0PY'},function(a)a.traits.foreign=nil;U(a,25)end}}}},sibling={t={'0PZ','0PZ'},{x={'0Pa',
'0Pa'},o=aK,start=function(c,h)c.cid=aO(h,2);c.cid2=aO(c.cid,3)end,aim={'0Pb','0Pb'},done=function(a,c)return at(c.cid)end},
{x={'0Pc','0Pc'},o={{{'0Pd','0Pd'},function(a,c)if not aj(a,10)then return false end;c.cid=c.cid2 end},
{{'0Pe','0Pe'},function(a,c)a.energy=t(5,a.energy-35);B.gainCraft(a,11,4);c.cid=c.cid2 end},{{'0Pf','0Pf'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=Q(a.stress+12,0,100);b.err=d(-1642)end
end}},aim={'0Ph','0Ph'},done=function(a,c)return at(c.cid)end},{x={'0Pi',
'0Pi'},o={{{'0Pj','0Pj'},function(a,c)ak('Сестра Нина','Sister Nina',d(-1646),c.cid,90);U(a,35)
a.noKin=nil;a.home=c.cid;ab.syncHousing()b.err=d(-1647)end},{{'0Pm','0Pm'},function(a,c)ak('Сестра Нина','Sister Nina',d(-1646),c.cid,85);U(a,25);a.cash=a.cash+25 end}}}},
}local function ct(z)local c=s.s or{}local v=n.Cities()[c.cid or 0]return(P(z):gsub('{c}',v and n.title(v)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function s.def()return s.s and bv[s.s.id]end
function s.chapter()local L=s.def();return L and L[s.s.ch]end
function s.whyTown(h,aH)local A=''for w,D in ipairs(s.mods)do
if D.cid==h and(D[aH]or 0)~=0 then
A=A..(D[aH]<0 and d(-1649)or d(-1650))
end
end
for w,x in ipairs(O.here(h))do
if(am[x.k][aH]or 0)~=0 then A=A..' '..P(am[x.k].t)..'.'end
end
return A
end
function s.start(Z,h)if not bv[Z]then s.s=nil;return end
s.s={id=Z,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if bv[Z][1].start then bv[Z][1].start(s.s,h)end
s.pending=true
end
function s.check()local c,a=s.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local j=s.chapter()
if not j or not j.done or not j.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;s.pending=true
b.dirty=true
return true
end
function s.choose(f)local c,a,j=s.s,b.person,s.chapter()if not c or not c.pend or not j then s.pending=false;return end
local aa=j.o[f]
return g.tx(function()if aa[2]and aa[2](a,c)==false then return false end
c.pend=false;s.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(P(s.def().t),P(aa[1])..'.')if not j.done then
c.ended=true
b.log(P(s.def().t),d(-1651))
end
return true
end)end
function s.aimText()local c,j=s.s,s.chapter()if not c or not j then return nil end
if c.ended then return d(-1651)end
if c.pend then return d(-1652)end
return ct(j.aim)
end
local function eP()local i=0;for w,j in ipairs(ah.contacts)do if(j.trust or 0)>=55 then i=i+1 end end;return i end
local bN={{{'0Pr','0Pr'},{'0Ps','0Ps'},function()local H=0;for w,C in ipairs(ab.allProps())do H=t(H,C[2].cond)end;return H,8 end},
{{'0Pt','0Pt'},{'0Pu','0Pu'},function(a)return t(0,a.cash),2000 end},{{'0Pv','0Pv'},{'0Pw','0Pw'},function(a)return a.edu or 1,4 end},{{'0Px','0Px'},{'0Py','0Py'},function(a)local H=0;for w,z in pairs(a.crafts or{})do H=t(H,z)end;return H,75 end},
{{'0Pz','0Pz'},{'0P+','0P+'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'0P-','0P-'},{'0Q0','0Q0'},function()return eP(),5 end},
{{'0Q1','0Q1'},{'0Q2','0Q2'},function()return#ah.visitedCityIds(),12 end},{{'0Q3','0Q3'},{'0Q4','0Q4'},function()local H=0;for w,e in ipairs(b.Biz and b.Biz.firms or{})do if not e.illegal then H=t(H,e.level or 1)end end;return H,3 end},
{{'0Q5','0Q5'},{'0Q6','0Q6'},function()return b.Hands and b.Hands.three or 0,10 end},{{'0Q7','0Q7'},{'0Q8','0Q8'},function()return b.Runs and b.Runs.km or 0,5000 end},
}s.GOALS=bN
function s.goalTitle()local aC=bN[s.goal];return aC and P(aC[1])or nil end
function s.goalProgress(y)local aC=bN[y or s.goal];if not aC then return 0,1 end;return aC[3](b.person)end
local function ed(a,J)if s.goal==0 or s.goalDone then return end
local u,H=s.goalProgress()if u>=H then
s.goalDone=true
U(a,25)local az=d(-1673)..s.goalTitle()..'!'b.log(d(-1674),az)if J then J.stopReason=az end
end
end
function s.epitaphLine()
local A={}if s.goal>0 then A[#A+1]=d(-1675)..s.goalTitle()..(s.goalDone and d(-1676)or d(-1677))end
for w,aC in ipairs(b.Goal and b.Goal.gifts()or{})do A[#A+1]=d(-1678)..P(aC.t)..d(-1676)end
if s.s and s.s.ended then A[#A+1]=d(-1679)..P(s.def().t)..d(-1680)end
return#A>0 and(table.concat(A,', ')..'.')or nil
end
local function dl(h)local ag=b.Jobs and b.Jobs.current;return ag and ag.cid==h and ag or nil end
local function bp(h,i)for w,j in ipairs(ah.contacts)do if j.cid==h then j.trust=Q((j.trust or 20)+i,0,100)end end end
local c2={{'0QH','0QH'}}am={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'0QI','0QI'},x={'0QJ','0QJ'},
e={'0QK','0QK'},o={{{'0QL','0QL'},function(a)if not aj(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'0QM','0QM'},function(a,x)if a.energy<30 then b.err=d(-1687);return false end;a.energy=a.energy-25;B.gainCraft(a,12,6);bp(x.cid,8);ad(x.cid,10);if b.rollHero(100)<=30 then a.illness=t(a.illness or 0,1)end end},
{{'0QO','0QO'}}}},harvest={weeks=8,land=true,food=1,t={'0QP','0QP'},x={'0QQ','0QQ'},
e={'0QR','0QR'},o={{{'0QS','0QS'},function(a)if not aj(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'0QT','0QT'}}}},
strike={weeks=2,econ=-8,job=true,t={'0QU','0QU'},x={'0QV','0QV'},
e={'0QW','0QW'},o={{{'0QX','0QX'},function(a,x)local ag=dl(x.cid);bp(x.cid,10)if ag then ag.shiftsDone=0;if b.rollHero(100)<=60 and(ag.raises or 0)<3 then ag.basePay=(ag.basePay or ag.weeklyPay)+3;ag.raises=(ag.raises or 0)+1;ag.weeklyPay=b.Jobs.effectivePay(a,ag.basePay,ag.craftId);b.err=d(-1698)else b.err=d(-1699)end end
end},{{'0Qa','0Qa'},function(a,x)a.cash=a.cash+8;a.energy=t(0,a.energy-15);bp(x.cid,-12)end},{{'0Qb','0Qb'},function(a)a.stress=Q((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'0Qc','0Qc'},
x={'0Qd','0Qd'},e={'0Qe','0Qe'},
o={{{'0Qf','0Qf'},function(a)if a.energy<30 then b.err=d(-1687);return false end;a.energy=a.energy-25;a.cash=a.cash+9;B.gainCraft(a,4,3)end},{{'0Qg','0Qg'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'0Qh','0Qh'},x={'0Qi','0Qi'},
e={'0Qj','0Qj'},o={{{'0Qk','0Qk'},function(a,x)if not aj(a,4)then return false end;U(a,18);bp(x.cid,3)end},
{{'0Ql','0Ql'},function(a)if a.energy<22 then b.err=d(-1687);return false end;a.energy=a.energy-18;a.cash=a.cash+7;B.gainCraft(a,9,3)end},{{'0PV','0PV'}}}},
flood={weeks=6,clean=-3,econ=-6,t={'0Qm','0Qm'},x={'0Qn','0Qn'},e={'0Qo','0Qo'},
o={{{'0Qp','0Qp'},function(a,x)if a.energy<26 then b.err=d(-1687);return false end;a.energy=a.energy-22;bp(x.cid,8);ad(x.cid,12);x.left=t(1,x.left-3)end},{{'0Qq','0Qq'}}}},
crisis={weeks=20,land=true,econ=-14,t={'0Qr','0Qr'},x={'0Qs','0Qs'},
e={'0Qt','0Qt'},o={c2}},boom={weeks=16,land=true,econ=10,t={'0Qu','0Qu'},x={'0Qv','0Qv'},
e={'0Qw','0Qw'},o={c2}},war={weeks=44,land=true,econ=-8,food=1,t={'0Qx','0Qx'},x={'0Qy','0Qy'},
e={'0Qz','0Qz'},o={{{'0Q+','0Q+'},function(a)if B.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'0Q-','0Q-'},function(a)if B.age(a)>50 then b.err=d(-1728)else b.Scene.push('draft',{})end end},{{'0R1','0R1'},function(a,x)if not aj(a,5)then return false end;bp(x.cid,6);ad(x.cid,6)end}}},
}O.KINDS=am
local function a5(x,h)if x.cid==h then return true end
local v=n.Cities()[h or 0]return x.co~=nil and v~=nil and v.country==x.co
end
local function dB(h,aH,an)local o=an or 0
for w,x in ipairs(O.list)do
local f=am[x.k]
if f and f[aH]and a5(x,h)then o=o+f[aH]end
end
return o
end
function O.illnessRisk(h)return h and dB(h,'ill')or 0 end
function O.foodExtra()local h=n.S(b.hero);return h and N(2,dB(h,'food'))or 0 end
function O.priceMult(v,eU)
local D=1
for w,x in ipairs(O.list)do
if a5(x,v.id or 0)then
local f=am[x.k]if f.price then D=D*f.price end
if f.food and eU==1 then D=D*1.5 end
end
end
return D
end
function O.bizMult(e)local D=1
for w,x in ipairs(O.list)do if am[x.k].biz and a5(x,e.cid)then D=D*am[x.k].biz end end
return D
end
function O.here(h)local A={}for w,x in ipairs(O.list)do if a5(x,h)then A[#A+1]=x end end
return A
end
function O.title(x)return P(am[x.k].t)end
function O.effect(x)return P(am[x.k].e)end
local function ee(v,L)
local h,bk=v.id or 0,0
local u={care=0,clean=0,safe=0}for w,D in ipairs(s.mods)do
if D.cid==h then
local f=(D.total or 0)==0 and 1 or t(0,D.left)/D.total
for o in pairs(u)do u[o]=u[o]+(D[o]or 0)*f end
bk=bk+(D.econ or 0)*f
end
end
for w,x in ipairs(O.list)do
if a5(x,h)then
local f=am[x.k]for o in pairs(u)do u[o]=u[o]+(f[o]or 0)end
bk=bk+(f.econ or 0)end
end
for o,z in pairs(u)do if z~=0 then L[o]=Q(S((L[o]or 5)+z),1,10)end end
v.econMod=bk~=0 and S(bk)or nil
end
function O.spawn(ay,h)
local f=am[ay]local v=n.Cities()[h]local x={k=ay,cid=not f.land and h or nil,co=f.land and v.country or nil,left=f.weeks}O.list[#O.list+1]=x
if ay=='war'and b.Past then b.Past.warStart(x)end
local cG=not(b.jailed and b.jailed())and(n.S(b.hero)==h or(f.land and n.C(b.hero)==v.country))
local bi=f.land and n.title(n.Countries()[v.country])or n.title(v)b.log(d(-1730),P(f.t)..' · '..bi..'.')O.news=P(f.t)..': '..bi
if cG then O.pending=x;x.seen=h end
ai.refresh()return x
end
local function fq()
local h=n.S(b.hero)local bW=n.Cities()if not h or bW[h].ghost or b.rollHero(100)<=30 then
for w=1,12 do local o=b.rollHero(#bW);if not bW[o].ghost then h=o;break end end
end
if not h then return end
local v=bW[h]local aA={'epidemic','building','fair','fair','harvest'}
if dl(h)and v.class>=2 then aA[#aA+1]='strike'end
local dJ=false
for L=1,6 do local dw=n.near(v.cells[1],L);if dw and n.W(dw)~=nil then dJ=true end end
if dJ then aA[#aA+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(v.country,12)then aA={'war'}end
if#aA>1 and b.rollHero(4)==1 then aA[#aA+1]='crisis';aA[#aA+1]='boom'end
for w=1,4 do
local ay=aA[b.rollHero(#aA)]local c9=ay==O.last
for w,x in ipairs(O.list)do if a5(x,h)and(x.k==ay or(am[ay].land and am[x.k].land))then c9=true end end
if not c9 then O.last=ay;O.spawn(ay,h);return end
end
end
local function c_(a,J)local bV=false
for y=#O.list,1,-1 do
local x=O.list[y]x.left=x.left-1
if x.left<=0 then
table.remove(O.list,y);bV=true
if x.k=='war'and b.Past then b.Past.warEnd(x)end
if a5(x,n.S(b.hero))then b.log(d(-1730),P(am[x.k].t)..d(-1731))end
end
end
for y=#s.mods,1,-1 do
local D=s.mods[y]if(D.total or 0)>0 then
D.left=D.left-1
if D.left%8==0 then bV=true end
if D.left<=0 then table.remove(s.mods,y);bV=true end
end
end
if bV then ai.refresh()end
if a.alive and(b.elapsed or 0)>=O.next and not O.pending and not b.noEvents then
O.next=(b.elapsed or 0)+18+b.rollHero(24)fq()if O.pending and J then J.stopReason=P(am[O.pending.k].t)..'.'end
end
ed(a,J)end
function s.pickTown(aw)local aa=a3[b.originPick or 1]if not aa then return nil end
if aa.native and not aa.pick then return aw[b.rollHero(#aw)],true end
if aa.foreign then
local bA=b.person and b.person.home
for w=1,20 do
local j=aw[b.rollHero(#aw)]
if not bA or n.Cities()[j].country~=(n.Cities()[bA]or{}).country then return j,false end
end
end
return aa.pick and aa.pick(aw)or nil,aa.native
end
function s.begin(a,h)local aa=a3[b.originPick or 1]or a3[1]s.origin=b.originPick or 1
if aa.foreign and a.home==h then
for Z,v in ipairs(n.Cities())do if not v.ghost and v.country~=n.Cities()[h].country then a.home=Z;break end end
end
if b.Past then b.Past.compose(a,h,aa.id)end
if aa.go then aa.go(a,h)end
if b.Past and b.Past.noDad(aa.id)then a.noDad=true end
ab.syncHousing()if#s.mods>0 then ai.refresh()end
local av=B.age(a)local fv=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[aa.id]and a.startCid==a.home
if fv then b.Jobs.begin(a,h,(av<20 and 45 or av<25 and 70 or av<62 and 90 or 45)-(aa.id~='plain'and 25 or 0))end
if not b.noStory then s.start(aa.story,h)end
end
local function eC(...)return(g.F[7001]or g.cold(7001,function()return g,d,a3,P,b end))(...)end
local function eG(...)return(g.F[7002]or g.cold(7002,function()return d,s,P,b,n,ct end))(...)end
local function ez(...)return(g.F[7003]or g.cold(7003,function()return d,s,P,b,n,at,Q,ct,R,N end))(...)end
local function eA()b.header(d(-1746),d(-1747))for y,aC in ipairs(bN)do
local I=70+(y-1)*61
local u,H=s.goalProgress(y)b.card(8,I,464,57,function()s.goal,s.goalDone=y,false;b.dirty=true;b.screen='fate'end)
if s.goal==y then b.box(11,I+3,458,51)end
b.bold(20,I+7,P(aC[1]),320,20)b.text(20,I+32,P(aC[2]),320,17)b.text(346,I+18,b.num(R(u))..' / '..b.num(H),118,18,true)end
b.bottom(b.go('fate'))end
local function eK()local x=O.pending
if not x then b.screen=n.S(b.hero)and'place'or'map';return end
local f=am[x.k]local h=x.cid or x.seen or n.S(b.hero)or 1
local v=n.Cities()[h]b.header(P(f.t),x.co and n.title(n.Countries()[x.co])or n.title(v))local I=b.wrap((P(f.x):gsub('{c}',n.title(v))),92,444,30)+14
b.line(14,I,466,I)I=b.wrap(P(f.e),I+12,444,26)+20
for y,aa in ipairs(f.o)do
b.btn(8,I,464,68,P(aa[1]),function()local ep=g.tx(function()if aa[2]and aa[2](b.person,{cid=h,left=x.left})==false then return false end
O.pending=nil
if b.Habit then b.Habit.world(x.k,y)end
return true
end)if ep then
local Y=b.Week and b.Week.lastReport
b.screen=Y and not Y.seen and'week_report'or(n.S(b.hero)and'place'or'map')end
end)I=I+78
end
end
local function ax()s.s,s.pending,s.goal,s.goalDone,s.mods,s.origin=nil,false,0,false,{},1
O.list,O.pending,O.next,O.news,O.last={},nil,25,nil,nil
end
g.reg('story',{pickTown=s.pickTown,begin=s.begin,city_mod=ee,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=Q((a.stress or 0)+2,0,100)end
s.check()end,week_end=c_,reset=ax,extra=function()return{o=s.origin,s=s.s,g=s.goal,gd=s.goalDone,m=s.mods,e=O.list,n=O.next,w=O.news,l=O.last,p=O.pending and O.pending.k,ps=O.pending and O.pending.seen}
end,setExtra=function(o)ax()s.origin,s.s,s.goal,s.goalDone=o.o or 1,o.s,o.g or 0,o.gd or false
s.mods,O.list,O.next,O.news,O.last=o.m or{},o.e or{},o.n or(b.elapsed or 0)+25,o.w,o.l
if not a3[s.origin]then s.origin=1 end
if s.s and not bv[s.s.id]then s.s=nil end
for y=#O.list,1,-1 do if not am[O.list[y].k]then table.remove(O.list,y)end end
for w,x in ipairs(O.list)do if x.k==o.p then O.pending=x;x.seen=o.ps end end
s.pending=(s.s and s.s.pend and not s.s.off)or false
end,deal_cards=function(ac)local c=s.s
if c and not c.ended and not c.off then
ac[#ac+1]={P(s.def().t)..': '..s.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if s.goal>0 and not s.goalDone then
local u,H=s.goalProgress()
ac[#ac+1]={d(-1748)..s.goalTitle()..' · '..b.num(R(u))..' / '..b.num(H),b.go('fate')}end
for w,x in ipairs(O.here(n.S(b.hero)or 0))do
ac[#ac+1]={P(am[x.k].t)..d(-1749)..x.left..d(-1750),function()b.err=P(am[x.k].e)end}
end
end,screens={origin=eC,story=eG,fate=ez,goals=eA,world_event=eK},})
end
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aR=b.L,b.roll
local n,ai,ah,B=b.World,b.Civic,b.Know,b.Hero
local M={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local dO=6
local function W(i)M.rng=(M.rng*16807+11)%100003
return 1+R(M.rng/7)%i
end
local function P(z)return z and d(z[1],z[2])or''end
local function dt(bY)local w,D,I=b.future(bY or 0);return I*12+D end
local dR={{'0RN','0RN'},{'0RO','0RO'},{'0RP','0RP'},{'0RQ','0RQ'},{'0RR','0RR'},{'0RS','0RS'},{'0RT','0RT'},{'0RU','0RU'},{'0RV','0RV'},{'0RW','0RW'},{'0RX','0RX'},{'0RY','0RY'}}
local function ds(i)return P(dR[(i-1)%12+1])..' '..R((i-1)/12)end
local c3={{'0RZ','0RZ'},{'0Ra','0Ra'},{'0Rb','0Rb'},{'0Rc','0Rc'},{'0Rd','0Rd'},{'0Re','0Re'}}
local function fe()return P(c3[aR((n.C(b.hero)or 1)*13,5,#c3)])end
local d3={{{'0Rf','0Rf'},{'0Rg','0Rg'}},
{{'0Rh','0Rh'},{'0Ri','0Ri'}},
{{'0Rj','0Rj'},{'0Rk','0Rk'}},{{'0Rl','0Rl'},{'0Rm','0Rm'}},
{{'0Rn','0Rn'},{'0Ro','0Ro'}},{{'0Rp','0Rp'},{'0Rq','0Rq'},1910,1960},
{{'0Rr','0Rr'},{'0Rs','0Rs'},1922,1950},
{{'0Rt','0Rt'},{'0Ru','0Ru'},1950,1970},{{'0Rv','0Rv'},{'0Rw','0Rw'},1957,1985},
{{'0Rx','0Rx'},{'0Ry','0Ry'},1965,1999},
{{'0Rz','0Rz'},{'0R+','0R+'},1995,2100},
{{'0R-','0R-'},{'0S0','0S0'}},{{'0S1','0S1'},{'0S2','0S2'}},
{{'0S3','0S3'},{'0S4','0S4'}},{{'0S5','0S5'},{'0S6','0S6'}},
{{'0S7','0S7'},{'0S8','0S8'}},{{'0S9','0S9'},{'0SA','0SA'}},
{{'0SB','0SB'},{'0SC','0SC'},1900,1975},}local d1={{{'0SD','0SD'},{'0SE','0SE'}},
{{'0SF','0SF'},{'0SG','0SG'}},{{'0SH','0SH'},{'0SI','0SI'}},
{{'0SJ','0SJ'},{'0SK','0SK'}},{{'0SL','0SL'},{'0SM','0SM'}},
{{'0SN','0SN'},{'0SO','0SO'}},{{'0SP','0SP'},{'0SQ','0SQ'}},
{{'0SR','0SR'},{'0SS','0SS'},1900,1965},
{{'0ST','0ST'},{'0SU','0SU'}},{{'0SV','0SV'},{'0SW','0SW'}},
{{'0SX','0SX'},{'0SY','0SY'}},{{'0SZ','0SZ'},{'0Sa','0Sa'}},
{{'0Sb','0Sb'},{'0Sc','0Sc'}},{{'0Sd','0Sd'},{'0Se','0Se'}},
}local bs={{{'0Sf','0Sf'},{'0Sg','0Sg'}},{{'0Sh','0Sh'},{'0Si','0Si'}},
{{'0Sj','0Sj'},{'0Sk','0Sk'}},{{'0Sl','0Sl'},{'0Sm','0Sm'}},
{{'0Sn','0Sn'},{'0So','0So'}},{{'0Sp','0Sp'},{'0Sq','0Sq'}},
{{'0Sr','0Sr'},{'0Ss','0Ss'}},{{'0St','0St'},{'0Su','0Su'}},
{{'0Sv','0Sv'},{'0Sw','0Sw'}},{{'0Sx','0Sx'},{'0Sy','0Sy'}},
{{'0Sz','0Sz'},{'0S+','0S+'}},{{'0S-','0S-'},{'0T0','0T0'}},
{{'0T1','0T1'},{'0T2','0T2'}},{{'0T3','0T3'},{'0T4','0T4'}},
{{'0T5','0T5'},{'0T6','0T6'}},{{'0T7','0T7'},{'0T8','0T8'}},
{{'0T9','0T9'},{'0TA','0TA'}},{{'0TB','0TB'},{'0TC','0TC'},1955,2100},
{{'0TD','0TD'},{'0TE','0TE'}},{{'0TF','0TF'},{'0TG','0TG'}},
}local ce={d3,{},d1,bs}local bL={{{'0TH','0TH'},{'0TI','0TI'},120,14,{cash=5}},{{'0TJ','0TJ'},{'0TK','0TK'},180,10,{cash=4,stress=-4},{'0TL','0TL'},{'0TM','0TM'}},
{{'0TN','0TN'},{'0TO','0TO'},120,6,{craft={6,4},satiety=4}},{{'0TP','0TP'},{'0TQ','0TQ'},120,12,{satiety=25,trust=2}},
{{'0TR','0TR'},{'0TS','0TS'},180,8,{stress=-14,trust=3}},{{'0TT','0TT'},{'0TU','0TU'},180,8,{cash=4,craft={15,3}}},
{{'0TV','0TV'},{'0TW','0TW'},30,0,{cash=-2,health=4},{'0TX','0TX'},{'0TY','0TY'}},
{{'0TZ','0TZ'},{'0Ta','0Ta'},120,3,{stress=-10,trust=2}},}local function cw(h)local ao
for w,j in ipairs(ah.contacts)do if(not h or j.cid==h)and(not ao or(j.trust or 0)>(ao.trust or 0))then ao=j end end
return ao
end
local cc={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function ci(a,V,h)local A={}local function aL(c)A[#A+1]=c end
if not V then return''end
if V.cash then
local L=t(-(a.cash or 0),V.cash);a.cash=a.cash+L
if L~=0 then aL((L>0 and'+$'or'-$')..math.abs(L))end
end
for w,i in ipairs(cc)do
local f=i[1]if V[f]then
local al=a[f]or 0
local aG=f=='health'and B.healthCap(a)or 100
a[f]=V[f]>0 and t(al,N(aG,al+V[f]))or N(al,t((f=='health'or f=='satiety')and 15 or 0,al+V[f]))
local L=S(a[f]-al)if L~=0 then aL(d(i[2],i[3])..(L>0 and' +'or' ')..L)end
end
end
if V.rations then a.rations=(a.rations or 0)+V.rations;aL(d(-1893)..V.rations)end
if V.meds then a.meds=(a.meds or 0)+V.meds;aL(d(-1894)..V.meds)end
if V.craft then B.gainCraft(a,V.craft[1],V.craft[2]);aL(B.craftName(V.craft[1])..' +'..V.craft[2])end
if V.trust then
local j=cw(h)if j then j.trust=Q((j.trust or 0)+V.trust,0,100);aL(j.name..d(-1895)..(V.trust>0 and'+'or'')..V.trust)end
end
return#A>0 and' ('..table.concat(A,', ')..')'or''end
local function bX()local v=n.city(b.hero)return dt(v and(v.class>=3 and 0 or v.class==2 and-1 or-4)or-4)end
local function cz(i)for w,a_ in ipairs(M.issues)do if a_.n==i then return a_ end end end
local function cB(cP,i,e9)local aZ=n.Cities()for y=0,30 do
local o=aR(cP+y*7,i,#aZ)if not aZ[o].ghost and o~=e9 then return o end
end
return n.S(b.hero)or 1
end
local function fi(bo,i,eh,A)local aA,au=ce[bo],{}local I=R((i-1)/12)for y,u in ipairs(aA)do if I>=(u[3]or 0)and I<=(u[4]or 9999)then au[#au+1]=y end end
for ag=1,eh do
local y=au[(aR(bo*91,17,#au)+i*3+ag*1)%#au+1]local u=cB(i*11+bo*5+ag,3)A[#A+1]={bo,'T',y,u,cB(i*13+bo*7+ag,9,u),1+aR(i*5+ag,bo,8)}end
end
local function da(...)return(g.F[7004]or g.cold(7004,function()return M,b,n,fi,S end))(...)end
local function d5(...)return(g.F[7005]or g.cold(7005,function()return ai,ah,d,b,n,N end))(...)end
function M.buy(...)return(g.F[7006]or g.cold(7006,function()return bL,g,dO,d,M,b,n,d5,da,bX,cz,aR end))(...)end
local function cj(...)return(g.F[7007]or g.cold(7007,function()return ai,d,ce,P,b,n,Q,S end))(...)end
local b9={{'town',{'0U1','0U1'},{cash=1}},{'town',{'0U2','0U2'},{cash=-2}},
{'town',{'0U3','0U3'},{satiety=14,stress=-3}},{'town',{'0U4','0U4'},{energy=-8}},
{'town',{'0U5','0U5'},{stress=-8}},{'town',{'0U6','0U6'},{stress=-5}},
{'town',{'0U7','0U7'},{stress=7}},{'town',{'0U8','0U8'},{cash=3,energy=-7}},
{'town',{'0U9','0U9'},{stress=-6}},{'town',{'0UA','0UA'},{satiety=8}},
{'town',{'0UB','0UB'},{cash=-1,stress=-10}},{'town',{'0UC','0UC'},{health=-4,satiety=-12}},
{'town',{'0UD','0UD'},{cash=-1,stress=-3}},{'city',{'0UE','0UE'},{cash=-4,stress=6}},
{'city',{'0UF','0UF'},{stress=-9,energy=-4}},{'city',{'0UG','0UG'},{satiety=10}},
{'small',{'0UH','0UH'},{stress=-4}},{'small',{'0UI','0UI'},{energy=-9,rations=1}},
{'small',{'0UJ','0UJ'},{stress=-9,energy=-5}},{'job',{'0UK','0UK'},{stress=-8}},
{'job',{'0UL','0UL'},{satiety=-10,stress=3}},{'job',{'0UM','0UM'},{satiety=9,energy=-3}},
{'job',{'0UN','0UN'},{cash=-2}},{'job',{'0UO','0UO'},{stress=-7}},
{'street',{'0UP','0UP'},{health=2,energy=10}},{'street',{'0UQ','0UQ'},{rations=1}},
{'street',{'0UR','0UR'},{health=-4,stress=5}},{'home',{'0US','0US'},{cash=4}},
{'home',{'0UT','0UT'},{cash=-2,stress=-2}},{'home',{'0UU','0UU'},{energy=9}},
{'friend',{'0UV','0UV'},{stress=-9,trust=3}},{'friend',{'0UW','0UW'},{stress=5,trust=-3}},
{'friend',{'0UX','0UX'},{satiety=8,trust=2}},{'friend ill',{'0UY','0UY'},{meds=1}},
{'firm',{'0UZ','0UZ'},{cash=3,stress=-4}},{'firm',{'0Ua','0Ua'},{stress=4}},
{'mayor',{'0Ub','0Ub'},{energy=-5,stress=2}},{'poor',{'0Uc','0Uc'},{satiety=15}},
{'rich',{'0Ud','0Ud'},{cash=-6,stress=3}},{'rich',{'0Ue','0Ue'},{stress=-5}},
{'winter old',{'0Uf','0Uf'},{stress=-5}},{'winter town',{'0Ug','0Ug'},{health=-3}},
{'spring town',{'0Uh','0Uh'},{stress=-8}},{'summer',{'0Ui','0Ui'},{stress=-10,energy=-4}},
{'autumn',{'0Uj','0Uj'},{satiety=12}},{'road',{'0Uk','0Uk'},{satiety=12,stress=-4}},
{'road',{'0Ul','0Ul'},{health=-2,energy=-6}},{'road',{'0Um','0Um'},{stress=-6}},
{'prison',{'0Un','0Un'},{stress=-6}},{'prison',{'0Uo','0Uo'},{stress=-4}},
{'prison',{'0Up','0Up'},{satiety=-5,stress=-2}},{'prison',{'0Uq','0Uq'},{health=-2}},
{'prison',{'0Ur','0Ur'},{energy=-8}},{'prison',{'0Us','0Us'},{stress=4}},
{'prison',{'0Ut','0Ut'},{stress=-5}},{'prison',{'0Uu','0Uu'},{stress=-7}},
{'modern home',{'0Uv','0Uv'},{stress=4}},{'modern home',{'0Uw','0Uw'},{stress=-2,energy=-4}},
{'modern home',{'0Ux','0Ux'},{energy=-5}},{'modern home',{'0Uy','0Uy'},{stress=6}},
{'modern home winter',{'0Uz','0Uz'},{stress=-4}},{'modern town',{'0U+','0U+'},{stress=-2}},
{'modern city',{'0U-','0U-'},{stress=-9}},{'modern city',{'0V0','0V0'},{stress=-3}},
{'tv home',{'0V1','0V1'},{stress=-8,energy=-3}},{'tv home',{'0V2','0V2'},{cash=-2,stress=-6}},
{'net town',{'0V3','0V3'},{stress=-5}},{'net home',{'0V4','0V4'},{stress=-3}},
{'old home',{'0V5','0V5'},{stress=3}},{'old town',{'0V6','0V6'},{stress=-5}},
{'prison',{'0V7','0V7'},{stress=-9}},{'prison',{'0V8','0V8'},{energy=-4,stress=-4}},
}local function eZ(a)local h,v=n.S(b.hero),n.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},h end
c[({'winter','spring','summer','autumn'})[R(b.current()%12/3)+1]]=true
if not v or v.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(h)then c.modern=true elseif v.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[v.class>=3 and'city'or'small']=true
local ag=b.Jobs and b.Jobs.current
if ag and ag.cid==h and b.weekday()<=5 then c.job=true end
local br=b.Items
if br and(br.lease and(br.lease.cid==nil or br.lease.cid==h)or br.ownedHome[h])then c.home=true elseif not a.tent then c.street=true end
local e=cw(h)if e and(e.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(h)then c.firm=true end
if b.Politics and b.Politics.mayorCid==h then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,h
end
function M.happen(a,J,eN)
local fD,h=eZ(a)local y=eN
if not y then
local bc={}for f,q in ipairs(b9)do
local au=not(q[3].cash and q[3].cash<0 and a.cash<-q[3].cash)if(a.illness or 0)>=2 and(q[3].energy or 0)<0 then au=false end
for X in q[1]:gmatch('%a+')do if not fD[X]then au=false end end
for w,Y in ipairs(M.recent)do if Y==f then au=false end end
if au then
bc[#bc+1]=f
if q[1]~='town'then bc[#bc+1]=f end
end
end
if#bc==0 then return end
y=bc[W(#bc)]end
local q=b9[y]M.recent[#M.recent+1]=y
if#M.recent>16 then table.remove(M.recent,1)end
local e=cw(h)local ag=b.Jobs and b.Jobs.current
local v=n.Cities()[h or 0]local a0=P(q[2]):gsub('{(%a)}',{f=e and e.name or'?',c=v and n.title(v)or'?',w=ag and ag.employer or d(-149)})a0=a0..ci(a,q[3],h)b.log(d(-1993),a0)
if J then J.diary=a0 end
return a0
end
local function em(a,J)if not a.alive then return end
local i=dt(0)if i~=M.mon then
if M.mon==0 then M.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
M.mon=i
if not M.plan and not b.noEvents and W(2)==1 then
local dm={'fair','building','fair','flood','epidemic'}local j=W(3)>1 and n.S(b.hero)or cB(i,21)if n.Cities()[j]and not n.Cities()[j].ghost then M.plan={k=dm[W(#dm)],cid=j,day=(b.elapsed or 0)+12+W(14)}end
end
end
M.gap=M.gap-1
if M.gap<=0 and W(4)==1 then M.gap=3;M.happen(a,J)end
end
local function c_(a,J)local bh,a2=M.plan,b.Events
if not bh or not a2 or not a.alive or(b.elapsed or 0)<bh.day or a2.pending then return end
M.plan=nil
if b.noEvents or n.Cities()[bh.cid].ghost then return end
for w,x in ipairs(a2.list)do if x.k==bh.k and x.cid==bh.cid then return end end
a2.spawn(bh.k,bh.cid)if a2.pending and J then J.stopReason=a2.title(a2.pending)..'.'end
end
local function eE(...)return(g.F[7008]or g.cold(7008,function()return bL,g,d,M,P,b,n,ci,cj,da,bX,W,cz,ds,fe end))(...)end
function M.fresh()return n.S(b.hero)~=nil and not cz(bX())end
M.monthName,M.headline=ds,function(a_)return(cj(a_.a[1]))end
M.DAILY,M.POOLS,M.ADS,M.article,M.current=b9,ce,bL,cj,bX
b.Press=M
local function ax()M.issues,M.view,M.mon,M.plan,M.gap,M.recent={},nil,0,nil,3,{}end
M.fx=ci
g.reg('press',{reset=ax,day_step=em,week_end=c_,extra=function()return{i=M.issues,m=M.mon,p=M.plan,g=M.gap,r=M.recent,s=M.rng}end,
setExtra=function(o)ax()M.issues,M.mon,M.plan,M.gap,M.recent=o.i or{},o.m or 0,o.p,o.g or 3,o.r or{}M.rng=o.s or M.rng
for y=#M.issues,1,-1 do local a_=M.issues[y];if type(a_)~='table'or not a_.a or not bL[a_.ad or 0]then table.remove(M.issues,y)end end
end,screens={press=eE},})
end
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local n,ah,B=b.World,b.Know,b.Hero
local k={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=k
function k.dice(i)k.rng=(k.rng*16807+13)%100019
return 1+R(k.rng/7)%i
end
local W=k.dice
local function P(z)return z and d(z[1],z[2])or''end
local bs={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function k.cases(aD,aE)
local i=aD:match('^%S+')or aD
if not b.ru or bs[i]then return bs[i]or i,bs[i]or i end
local c=i:match('^(.*)а$')if c then
local eS=not(c:match('г$')or c:match('к$')or c:match('х$')or c:match('ж$')or c:match('ш$')or c:match('ч$')or c:match('щ$'))return c..(eS and'ы'or'и'),c..'у'
end
c=i:match('^(.*)я$')if c then return c..'и',c..'ю'end
if aE then return i,i end
c=i:match('^(.*)й$')or i:match('^(.*)ь$')if c then return c..'я',c..'я'end
return i..'а',i..'а'end
function k.say(z,u)u=u or{}local v=n.Cities()[u.c or n.S(b.hero)or 0]local eR,d4=k.cases(tostring(u.n or''),u.f)
local function as(o)o=tostring(o or''):gsub('%%','%%%%');return o end
local c=P(z):gsub('{n}',as(u.n)):gsub('{g}',as(eR)):gsub('{v}',as(d4)):gsub('{c}',v and as(n.title(v))or'?'):gsub('{m}',as(u.m)):gsub('{s}',as(u.s2)):gsub('{%$(%d+)}',function(i)return b.dollars(b.Politics.big(u.c or n.S(b.hero)or 1,tonumber(i)))end)
for w,f in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do c=c:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(H)return H..b.lower(f)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',u.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
local bi,di,dr,bT,bU,bB={},{},{},nil,nil,nil
function k.add(eo)local fE=bB or k.defs;for f,L in pairs(eo)do fE[f]=L end end
function k.later(eW,Z,fF)di[Z]=fF;for f,D in eW:gmatch('([^%s:]+)(%S*)')do bi[f]=Z;if D~=''then dr[f]=D end end end
function k.mark(f)local D=bi[f]and(dr[f]or'')if not D or D==':?'then return k.defs[f]end
local v={}for i,z in D:gmatch(':(%w+)=?([%d%-]*)')do v[i]=z==''or tonumber(z)end
return v
end
function k.shut()bT,bU=nil,nil end
setmetatable(k.defs,{__index=function(w,f)
local Z=bi[f]if not Z or not g.shelf then return end
if bU~=Z then
bT,bU=nil,nil
if b.tidy then b.tidy(true)end
local au,cR=g.shelf(R(Z/100))g.reads=(g.reads or 0)+1
if not au or type(cR)~='table'then b.lost=tostring(cR);return end
local aP=bB
bB={}local de,C=pcall(cR[Z%100],di[Z]())if de then bT,bU=bB,Z else b.lost=tostring(C)end
bB=aP
if not de then return end
end
return bT[f]end})function k.names()local _={};for f in pairs(k.defs)do _[#_+1]=f end;for f in pairs(bi)do _[#_+1]=f end;table.sort(_);return _ end
function k.push(f,u)local L=k.mark(f)if not L or(b.noEvents and not L.must)then return false end
if b.jailed and b.jailed()and not L.jail and not L.must then return false end
for w,C in ipairs(k.q)do if C.k==f then return false end end
k.q[#k.q+1]={k=f,a=u or{}}
b.dirty=true
return true
end
function k.fx(a,V,u)local A=b.Press and b.Press.fx(a,V,n.S(b.hero))or''for f,bl in pairs(k.ext)do
if V[f]then local c=bl(a,V[f],u);if c then A=A..' '..c end end
end
return A
end
k.ext.tr=function(w,z,u)for w,j in ipairs(ah.contacts)do
if j.name==u.n then
j.trust=Q((j.trust or 14)+z,0,100)return j.name..d(-1895)..(z>0 and'+'or'')..z..'.'end
end
end
k.ext.fame=function(w,z)local j=n.S(b.hero);if j and b.Politics then b.Politics.addFame(j,z);return d(-2008)..(z>0 and'+'or'')..z..'.'end end
k.ext.rec=function(a)a.hasRec=true;return d(-2009)end
function k.options(C)local L=k.defs[C.k]return type(L.o)=='function'and L.o(b.person,C.a)or L.o
end
function k.choose(y)local C,a=k.q[1],b.person
if not C or C.r then return false end
local aa=k.options(C)[y]if not aa then return false end
local V=aa[2]if type(V)=='table'and(V.cash or 0)<0 and a.cash<-V.cash then
b.err=d(-1453)..b.dollars(-V.cash);return false
end
return g.tx(function()local b4=''if type(V)=='function'then
local Y=V(a,C.a)if Y==false then return false end
b4=type(Y)=='string'and Y or''elseif V then b4=k.fx(a,V,C.a)end
local L=k.defs[C.k]local b3=aa[3]and k.say(aa[3],C.a)or''if b.Odds then b.Odds.xp(1)end
C.r=b3..(b3~=''and b4~=''and'\n'or'')..b4
if C.r==''then C.r=d(-2010)end
if not L.quiet then b.log(k.say(L.t,C.a),k.say(aa[1],C.a)..(b3~=''and'. '..b3 or'.'))end
return true
end)end
function k.close()g.tx(function()table.remove(k.q,1)end)
if k.q[1]then b.screen='scene';return end
local Y=b.Week and b.Week.lastReport
b.screen=Y and not Y.seen and'week_report'or(n.S(b.hero)and'place'or'map')local bl=k.after;k.after=nil;if bl then bl()end
end
local function eF()local C=k.q[1]if not C or not k.defs[C.k]then k.q={};b.screen=n.S(b.hero)and'place'or'map';return end
local L=k.defs[C.k]b.header(k.say(L.t,C.a))local bK=C.a.n and C.a.n~=''and not L.thing and type(C.a.n)=='string'and C.a.f~=nil
local b_=bK and C.a.k and b.Family and b.Family.kids[C.a.k]local function dd(du)b.card(8,68,116,124)if type(b_)=='table'and b_.n==C.a.n then b.Face.draw(13,74,1.06,b.Face.kid(b_),b.Family.kidAge(b_),du)else b.Face.who(13,74,1.06,{name=C.a.n,cid=C.a.c,fem=C.a.f and true or false},du)end
end
if C.r then
local I=bK and t(204,b.wrapAt(C.r,136,76,332,27))+24 or b.wrap(C.r,100,444,30)+24
if bK then dd(1)end
b.btn(8,t(I,300),464,70,d(-1454),k.close)if b.Habit then b.Habit.button(C,t(I,300)+84)end
return
end
local I=bK and t(200,b.wrapAt(k.say(L.x,C.a),136,76,332,27))or b.wrap(k.say(L.x,C.a),92,444,29)
if bK then dd()end
if L.more then local D=L.more[(b.year+#C.k)%#L.more+1];I=b.wrap(k.say(D,C.a),I+8,444,27)end
I=I+20
for y,aa in ipairs(k.options(C))do
b.btn(8,I,464,66,k.say(aa[1],C.a),function()k.choose(y)end)I=I+75
end
end
local ca={{1,1,'newyear',{'0VR','0VR'}},{3,1,'thaw',{'0VS','0VS'}},{5,1,'labour',{'0VT','0VT'}},
{6,24,'fires',{'0VU','0VU'}},{9,28,'fair',{'0VV','0VV'}},{11,8,'memory',{'0VW','0VW'}}}k.later('newyear thaw labour fires fair memory',101,function()return d,k,b,W,R,t end)function k.nextHoliday()local D,L=b.current(),b.day
for w,q in ipairs(ca)do if q[1]>D or(q[1]==D and q[2]>L)then return P(q[4])..', '..string.format('%02d.%02d',q[2],q[1])end end
return P(ca[1][4])..', 01.01'end
local bw={{3,5,{'0WS','0WS'},5,26,{cash=4,satiety=10,craft={8,2}},{'0WT','0WT'}},
{4,4,{'0WU','0WU'},6,34,{cash=9,stress=5},{'0WV','0WV'},12},
{3,4,{'0WW','0WW'},3,12,{cash=2,satiety=12,mood=4},{'0WX','0WX'}},{5,8,{'0WY','0WY'},4,8,'fish'},
{6,7,{'0WZ','0WZ'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'0Wa','0Wa'}},{6,8,{'0Wb','0Wb'},4,14,{rations=2,mood=5,satiety=10},{'0Wc','0Wc'}},
{6,9,{'0Wd','0Wd'},5,28,{cash=7,craft={4,2}},{'0We','0We'},8},{8,10,{'0Wf','0Wf'},5,28,{cash=3,rations=3},{'0Wg','0Wg'}},
{8,10,{'0Wh','0Wh'},3,10,{rations=1,mood=6,stress=-8},{'0Wi','0Wi'}},{9,11,{'0Wj','0Wj'},5,24,{cash=5,satiety=8,craft={9,2}},{'0Wk','0Wk'}},
{12,2,{'0Wl','0Wl'},5,32,{cash=8,health=-1},{'0Wm','0Wm'},8},
{11,2,{'0Wn','0Wn'},4,26,{cash=5,trust=2},{'0Wo','0Wo'}},{12,3,{'0Wp','0Wp'},4,14,'fish'},
{11,3,{'0Wq','0Wq'},3,10,{cash=3,craft={2,2}},{'0Wr','0Wr'}},
{12,2,{'0Ws','0Ws'},3,18,{cash=3,fame=1},{'0Wt','0Wt'}},}k.WORK=bw
function k.workNow(D)local A={}
D=D or b.current()local h=b.World.S(b.hero)local e4=h and b.modernTown(h)for y,X in ipairs(bw)do
if e4 and(X[3][2]=='Cutting river ice'or X[3][2]=='Wood and coal round the yards')then
elseif(X[1]<=X[2]and D>=X[1]and D<=X[2])or(X[1]>X[2]and(D>=X[1]or D<=X[2]))then A[#A+1]=y end
end
return A
end
local dV={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function k.playWork(y)local X,a,f=bw[y],b.person,dV[y]if not f or not b.Gigs then return k.doWork(y)end
if k.workDay==b.elapsed or a.energy<X[5]+5 then return k.doWork(y)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(X[4]*60)then return false end
return g.tx(function()k.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=X[3],function(j,aS,aC)k.doWork(aC.w,aS);return k.workMsg end
return b.Hands.gig(f,{id='season',w=y,lv=1+y%2,back='season_work'})end)end
function k.doWork(y,aS)local X,a=bw[y],b.person
if not aS and k.workDay==b.elapsed then b.err=d(-2104);return false end
if not aS and a.energy<X[5]+5 then b.err=d(-2105);return false end
if not aS and not b.Week.spend(X[4]*60)then return false end
return g.tx(function()k.workDay=b.elapsed
a.energy=t(0,a.energy-X[5])
local V,a0=X[6],X[7]if V=='fish'then
local i=aS or W(4)-1
V={rations=i>0 and i or nil,stress=-10,mood=i>0 and 5 or 2}a0=({[0]={'0Ww','0Ww'},{'0Wx','0Wx'},
{'0Wy','0Wy'},{'0Wz','0Wz'}})[i]end
if aS and aS~=1 and V.cash then local E={};for u,H in pairs(V)do E[u]=H end;E.cash=t(1,S(V.cash*({0.5,1,1.3,1.7})[aS+1]));V=E end
local c=P(a0)..' '..k.fx(a,V,{})if X[8]and W(100)<=X[8]then c=c..d(-2110)..k.fx(a,{health=-7},{})end
a.satiety=t(0,a.satiety-X[4]*2)k.workMsg=c
return true
end)end
local c5={{'0W-','0W-'},{'0X0','0X0'},{'0X1','0X1'},{'0X2','0X2'}}
local function eJ()if not n.S(b.hero)then b.screen='map';return end
local eY=b.Week.minutesLeft()b.header(d(-2115),P(c5[b.season]or c5[1])..d(-2116)..t(0,R(eY/60))..d(-827))local I=b.wrap(k.workMsg or d(-2117),78,444,25,6)+12
for w,y in ipairs(k.workNow())do
local X=bw[y]b.card(8,I,464,62,function()k.playWork(y)end)b.bold(18,I+7,P(X[3]),440,20)local aj=type(X[6])=='table'and((X[6].cash and' · $'..X[6].cash or'')..(X[6].rations and d(-2118)..X[6].rations or''))or d(-2119)
b.text(18,I+34,X[4]..d(-2120)..X[5]..aj..(X[8]and d(-2121)or''),440,17)I=I+69
end
b.text(16,I+6,d(-2122)..k.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local ch={{{'0XB','0XB'},{'0XC','0XC'},
{{{'0XD','0XD'},{energy=-14,craft={7,4},tr=12},{'0XE','0XE'}},{{'0XF','0XF'},{cash=-5,tr=9},{'0XG','0XG'}}},
{'0XH','0XH'},
{{{'0XI','0XI'},{tr=15,mood=15,stress=-10},{'0XJ','0XJ'}},{{'0XK','0XK'},{tr=8,rations=2},{'0XL','0XL'}}}},
{{'0XM','0XM'},{'0XN','0XN'},
{{{'0XO','0XO'},{cash=-10,tr=14,mood=6},{'0XP','0XP'}},{{'0XQ','0XQ'},{tr=9,stress=-6},{'0XR','0XR'}}},
{'0XS','0XS'},
{{{'0XT','0XT'},{tr=12,mood=12,stress=-12},{'0XU','0XU'}},{{'0XV','0XV'},{tr=10,fame=8,cash=6},{'0XW','0XW'}}}},
{{'0XX','0XX'},{'0XY','0XY'},
{{{'0XZ','0XZ'},{tr=8,stress=4},{'0Xa','0Xa'}},{{'0Xb','0Xb'},{cash=-4,energy=-10,tr=12},{'0Xc','0Xc'}}},
{'0Xd','0Xd'},
{{{'0Xe','0Xe'},{tr=15,mood=14},{'0Xf','0Xf'}},{{'0Xg','0Xg'},{cash=-3,tr=12,stress=-6},{'0Xh','0Xh'}}}},
{{'0Xi','0Xi'},{'0Xj','0Xj'},
{{{'0Xk','0Xk'},{tr=15,stress=-4},{'0Xl','0Xl'}},{{'0Xm','0Xm'},{tr=9,mood=8},{'0Xn','0Xn'}}},
{'0Xo','0Xo'},
{{{'0Xp','0Xp'},{tr=18,fame=14,energy=-25,health=-3},{'0Xq','0Xq'}},{{'0Xr','0Xr'},{tr=13,fame=8,energy=-12},{'0Xs','0Xs'}}}},
{{'0Xt','0Xt'},{'0Xu','0Xu'},
{{{'0Xv','0Xv'},{tr=12,mood=8},{'0Xw','0Xw'}},{{'0Xx','0Xx'},{cash=-6,tr=14},{'0Xy','0Xy'}}},
{'0Xz','0Xz'},{{{'0X+','0X+'},{tr=14,fame=12,mood=12},{'0X-','0X-'}},{{'0Y0','0Y0'},{tr=18,stress=-6},{'0Y1','0Y1'}}}},
{{'0Y2','0Y2'},{'0Y3','0Y3'},
{{{'0Y4','0Y4'},{tr=10,energy=-10,rations=2,trust=4},{'0Y5','0Y5'}},{{'0Y6','0Y6'},{tr=8,craft={11,2}},{'0Y7','0Y7'}}},
{'0Y8','0Y8'},
{{{'0Y9','0Y9'},{tr=16,mood=10,stress=-6},{'0YA','0YA'}},{{'0YB','0YB'},{tr=11,energy=-6},{'0YC','0YC'}}}},
{{'0YD','0YD'},{'0YE','0YE'},
{{{'0YF','0YF'},{tr=15,energy=-10,craft={11,1}},{'0YG','0YG'}},{{'0YH','0YH'},{cash=-4,tr=10},{'0YI','0YI'}}},
{'0YJ','0YJ'},
{{{'0YK','0YK'},{tr=14,satiety=40,mood=14},{'0YL','0YL'}},{{'0YM','0YM'},{tr=16,mood=10},{'0YN','0YN'}}}},
{{'0YO','0YO'},{'0YP','0YP'},
{{{'0YQ','0YQ'},{cash=-20,tr=18},{'0YR','0YR'}},{{'0YS','0YS'},{tr=12,stress=8,health=-4},{'0YT','0YT'}},{{'0YU','0YU'},{tr=-8},{'0YV','0YV'}}},
{'0YW','0YW'},
{{{'0YX','0YX'},{cash=28,tr=10},{'0YY','0YY'}},{{'0YZ','0YZ'},{tr=18,mood=12,rec=1},{'0Ya','0Ya'}}}},
{{'0Yb','0Yb'},{'0Yc','0Yc'},
{{{'0Yd','0Yd'},{energy=-14,tr=12,craft={4,3}},{'0Ye','0Ye'}},{{'0Yf','0Yf'},{tr=14,stress=-4},{'0Yg','0Yg'}}},
{'0Yh','0Yh'},
{{{'0Yi','0Yi'},{tr=16,mood=16,stress=-10},{'0Yj','0Yj'}},{{'0Yk','0Yk'},{cash=-2,tr=12,mood=14},{'0Yl','0Yl'}}}},
{{'0Ym','0Ym'},{'0Yn','0Yn'},
{{{'0Yo','0Yo'},{cash=-14,tr=18,mood=6},{'0Yp','0Yp'}},{{'0Yq','0Yq'},{energy=-14,tr=13,trust=3,fame=4},{'0Yr','0Yr'}}},
{'0Ys','0Ys'},{{{'0Yt','0Yt'},{tr=15,mood=18,stress=-14,fame=6},{'0Yu','0Yu'}},{{'0Yv','0Yv'},{tr=10,cash=12,fame=4},{'0Yw','0Yw'}}}},
}k.VIL=ch
local function cY(aq)return(b.seed%97+aq.cid*5+aq.slot)%#ch+1 end
k.vilOf=cY
for y,z in ipairs(ch)do
k.defs['v'..y..'a']={t=z[1],x=z[2],o=z[3]}k.defs['v'..y..'b']={t=z[1],x=z[4],o=z[5]}end
k.later('quarrel peace',102,function()return d,k,W,R end)function k.cold(u)local c=u.key and k.vil[u.key];if c then c.q=b.elapsed or 0 end end
local function fG()local h,ae=n.S(b.hero),b.elapsed or 0
if not h or not b.Social or ae<k.vnext or b.noEvents then return end
local bG=b.Social.townPeople(h)
if#bG==0 then return end
local bd=W(#bG)for y=1,#bG do
local aq=bG[(bd+y)%#bG+1]local aH=h..':'..aq.slot
local c=k.vil[aH]or{s=0}local u={n=aq.name,f=aq.fem,c=h,key=aH}local bf
if c.q then bf=ae-c.q>=21 and'peace'or nil;if bf then c.q=nil end
elseif c.s==0 and aq.trust>=30 then bf='v'..cY(aq)..'a';c.s=1
elseif c.s==1 and aq.trust>=60 then bf='v'..cY(aq)..'b';c.s=2
elseif c.s>=1 and aq.trust>=45 and W(60)==1 then bf='quarrel'end
if bf and k.push(bf,u)then k.vil[aH]=c;k.vnext=ae+14+W(14);return end
end
end
local function ax()k.q,k.done,k.vil,k.vnext,k.workDay,k.workMsg={},{},{},20,-1,nil
k.rng=1+(b.seed or 1)%99991
end
g.reg('scenes',{reset=ax,day_step=function(a)k.workMsg=nil
if not n.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local L,D=b.future(1)for w,q in ipairs(ca)do if q[1]==D and q[2]==L then k.push(q[3],{c=n.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then fG()end end,extra=function()return{q=k.q,v=k.vil,n=k.vnext,w=k.workDay,r=k.rng}end,
setExtra=function(o)ax()k.q,k.vil,k.vnext,k.workDay,k.rng=o.q or{},o.v or{},o.n or(b.elapsed or 0)+7,o.w or-1,o.r or k.rng
for y=#k.q,1,-1 do local C=k.q[y];if type(C)~='table'or not k.mark(C.k or'')then table.remove(k.q,y)elseif not C.a then C.a={}end end
end,screens={scene=eF,season_work=eJ},})
end
do
local b=g.V
local R,N,t,S,Q,aW=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp,g.math.abs
local d=b.L
local n,B,k=b.World,b.Hero,b.Scene
local W=k.dice
local function P(z)return d(z[1],z[2])end
local function ae()return b.elapsed or 0 end
local G={}b.Odds=G
local K
local function bS()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
K=bS()function G.get()return K end
local function bj()local a=b.person;if a and a.name then local X=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if K.w and K.w~=X then K=bS()end;K.w=X end;if not K.b and a and a.stats then K.b={};for f=1,6 do K.b[f]=a.stats[f]or 5 end end;return K.b or{5,5,5,5,5,5}end
function G.s(f)local a=b.person
local i=a and a.stats and a.stats[f]or 5
if not a then return i end
if f~=5 and(a.energy or 50)<20 then i=i-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then i=i-2 elseif(a.illness or 0)==1 and f<=2 then i=i-1 end
if f<=2 and(a.satiety or 50)<15 then i=i-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then i=i-1 end
return Q(i,1,10)end
local cd={{'fist',1,5,{'0ZD','0ZD'},{'0ZE','0ZE'}},{'pack',1,6,{'0ZF','0ZF'},{'0ZG','0ZG'}},
{'glare',1,7,{'0ZH','0ZH'},{'0ZI','0ZI'}},{'wind',2,5,{'0ZJ','0ZJ'},{'0ZK','0ZK'}},{'hard',2,6,{'0ZL','0ZL'},{'0ZM','0ZM'}},
{'nine',2,7,{'0ZN','0ZN'},{'0ZO','0ZO'}},{'soft',3,5,{'0ZP','0ZP'},{'0ZQ','0ZQ'}},
{'pick',3,6,{'0ZR','0ZR'},{'0ZS','0ZS'}},{'duck',3,7,{'0ZT','0ZT'},{'0ZU','0ZU'}},{'trace',4,5,{'0ZV','0ZV'},{'0ZW','0ZW'}},
{'learn',4,6,{'0ZX','0ZX'},{'0ZY','0ZY'}},{'law',4,7,{'0ZZ','0ZZ'},{'0Za','0Za'}},
{'charm',5,5,{'0Zb','0Zb'},{'0Zc','0Zc'}},{'trade',5,6,{'0Zd','0Zd'},{'0Ze','0Ze'}},{'name',5,7,{'0Zf','0Zf'},{'0Zg','0Zg'}},
{'eye',6,5,{'0Zh','0Zh'},{'0Zi','0Zi'}},{'sense',6,6,{'0Zj','0Zj'},{'0Zk','0Zk'}},{'deft',6,7,{'0Zl','0Zl'},{'0Zm','0Zm'}},
}G.PERK=cd
function G.has(Z)return K.k[Z]==true end
function G.level()bj();return K.l,K.x,40+K.l*30,K.f end
function G.xp(i)if not b.person or not b.person.alive then return end
bj();K.x=K.x+t(0,S(i))while K.l<18 and K.x>=40+K.l*30 do
K.x=K.x-(40+K.l*30);K.l=K.l+1;K.f=K.f+1
local c=d(-2289)..K.l..d(-2290)b.log(d(-2291),c);G.said=c;K.up=1
end
end
function G.canLearn(E)if K.k[E[1]]then return false,d(-2292)end
if(b.person.stats[E[2]]or 0)<E[3]then return false,d(-2293)..b.lower(B.statNames()[E[2]])..' '..E[3]..'.'end
if K.f<1 then return false,d(-2294)end
return true
end
function G.learn(E)local au,D=G.canLearn(E);if not au then b.err=D;return false end
return g.tx(function()K.k[E[1]]=true;K.f=K.f-1;K.up=nil;b.log(d(-2291),d(-2295)..P(E[4])..'.');return true end)end
local dS={{'0Zu','0Zu'},{'0Zv','0Zv'},{'0Zw','0Zw'},{'0Zx','0Zx'},{'0Zy','0Zy'},{'0Zz','0Zz'}}
function G.nick()local a,aG=b.person,1
for f=2,6 do if a.stats[f]>a.stats[aG]then aG=f end end
local aF=b.Street and b.Street.get()or{};local dY=b.Ring and b.Ring.get()or{}if(dY.w or 0)>=8 then return d(-2302)elseif(aF.rep or 0)>=50 then return d(-2303)elseif(aF.jobs or 0)>=12 then return d(-2304)end
return P(dS[aG])end
local cc={{'0a1','0a1'},{'0a2','0a2'},{'0a3','0a3'},{'0a4','0a4'},{'0a5','0a5'},{'0a6','0a6'}}local function a9(an,fr,e_,eT)local i,aJ=an,{}for w,Y in ipairs(fr)do
local z,aD=Y[1],Y[2]if Y.k then z,aD=(G.s(Y.k)-5)*Y.w,cc[Y.k]end
z=S(z);i=i+z
if z~=0 then aJ[#aJ+1]={z,aD,#aJ}end
end
table.sort(aJ,function(u,H)if aW(u[1])==aW(H[1])then return u[3]<H[3]end;return aW(u[1])>aW(H[1])end)return S(Q(i,e_ or 3,eT or 92)),aJ
end
G.calc=a9
function G.why(aJ,i)local v={}for f=1,N(i or 3,#aJ)do v[#v+1]=P(aJ[f][2])..(aJ[f][1]>0 and' +'or' -')..aW(aJ[f][1])end
return table.concat(v,', ')end
local function ad(h)return b.Politics and b.Politics.getFame(h)or 0 end
G.fame=ad
function G.fameWord(h)local i=ad(h)return i>=50 and d(-2311)or i>=15 and d(-2312)or i>-15 and d(-2313)or i>-50 and d(-2314)or d(-2315)
end
function G.caught(...)return(g.F[7009]or g.cold(7009,function()return B,G,b,n,a9,ad end))(...)end
function G.talk(h,an,cW)local a=b.person;local e=ad(h)
return a9(an,{{k=5,w=5},{k=4,w=1},{e/4,e<0 and{'0aF','0aF'}or{'0aG','0aG'}},{G.has('charm')and 10 or 0,{'0aL','0aL'}},{(cW or 0)/3,{'0aM','0aM'}},{b.Items and b.Items.hasItem(4)and 4 or 0,{'0aN','0aN'}},
{B.trait(a,'scar')and-4 or 0,{'0aO','0aO'}},{B.trait(a,'record')and-4 or 0,{'0aP','0aP'}},},3,95)end
function G.scare(h,an)local a=b.person;local e=ad(h)return a9(an,{{k=1,w=4},{k=5,w=2},{-e/3,e<0 and{'0aF','0aF'}or{'0aQ','0aQ'}},
{(b.Street and b.Street.get().rep or 0)/3,{'0aR','0aR'}},{B.craftLevel(a,24)/8,{'0aH','0aH'}},{B.trait(a,'scar')and 6 or 0,{'0aO','0aO'}},{G.has('glare')and 12 or 0,{'0aS','0aS'}},},3,95)end
function G.fight(an,e6)
local a=b.person
return a9(an,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{B.craftLevel(a,24)/4,{'0aH','0aH'}},{a.inj and-15 or 0,{'0aT','0aT'}},e6},4,94)end
function G.run(an)return a9(an,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{'0aU','0aU'}},{B.trait(b.person,'lame')and-20 or 0,{'0aV','0aV'}}},5,95)end
function G.sneak(an)return a9(an,{{k=3,w=5},{k=6,w=3},{G.has('soft')and 12 or 0,{'0aW','0aW'}},{B.trait(b.person,'lame')and-8 or 0,{'0aV','0aV'}}},5,95)end
function G.prey()local a=b.person
return S(Q(100-(G.s(5)-5)*9-(G.s(1)-5)*6-(G.s(6)-5)*4-B.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(B.age(a)>=60 and 20 or 0),20,190)*(G.has('sense')and 0.6 or 1))
end
function G.hit(i)return W(100)<=i end
local dN=3
function G.cap(f)local av=B.age(b.person)local i=N(10,bj()[f]+dN)if f<=3 then i=i-t(0,R((av-42)/8))elseif f==6 then i=i-t(0,R((av-55)/10))end
return t(2,i)end
local function cV(f,al,i)b.log(i>al and d(-2337)or d(-2338),B.statNames()[f]..': '..al..' → '..i..'.')end
function G.grow(f,cK)local a=b.person
if not a or not a.stats then return false end
local al=a.stats[f];K.d[f]=ae()if al>=G.cap(f)then K.p[f]=N(K.p[f],60);return false end
K.p[f]=K.p[f]+t(1,S(cK))if K.p[f]>=100 then K.p[f]=0;a.stats[f]=al+1;cV(f,al,al+1);return true end
return false
end
function G.sink(f,cK)local a=b.person
local al=a.stats[f]K.p[f]=K.p[f]-cK
if K.p[f]<0 then
if al>2 then K.p[f]=70;a.stats[f]=al-1;cV(f,al,al-1);return true end
K.p[f]=0
end
return false
end
function G.step(f)local a=b.person
local av=B.age(a)
local i=(12-a.stats[f])*0.9
if f<=3 then i=i*(av<30 and 1.2 or av<45 and 1 or av<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then i=i*0.4 end
return t(1,S(i))end
local bM={{{'0aZ','0aZ'},{'0aa','0aa'},16},
{{'0ab','0ab'},{'0ac','0ac'},18},{{'0ad','0ad'},{'0ae','0ae'},14},
{{'0af','0af'},{'0ag','0ag'},8},{{'0ah','0ah'},{'0ai','0ai'},8},
{{'0aj','0aj'},{'0ak','0ak'},8},}function G.train(f)local a=b.person
if K.t==ae()then b.err=d(-2351);return false end
if a.inj and f<=3 then b.err=d(-2352);return false end
if a.energy<bM[f][3]+10 then b.err=d(-2353);return false end
if a.stats[f]>=G.cap(f)then b.err=d(-2354);K.d[f]=ae()end
if not b.Week.spend(60)then return false end
return g.tx(function()K.t=ae();a.energy=a.energy-bM[f][3]local i=G.step(f)if f==4 then K.bk=K.bk+1 end
if f<=2 then a.satiety=t(0,a.satiety-5)end
G.xp(3);G.said=P(bM[f][2])..(G.grow(f,i)and' '..B.statNames()[f]..d(-2355)or'')
return true
end)end
function G.read(i)K.bk=K.bk+(i or 1)end
function G.knows()local a=b.person
local i=t(G.s(4)*10+(G.has('trade')and 15 or 0),G.s(4)*6+N(40,K.bk*2),B.craftLevel(a,9)*2+30,B.craftLevel(a,11)*2+30)return i>=70 and t(5,45-S((i-70)*0.8))or nil
end
function G.guess(i,cP)local C=G.knows()if not C then return nil end
local bD=i*(100+(b.roll(cP or 1,977,2*C+1)-C-1)/2)/100
local Y=bD>=400 and 50 or bD>=80 and 10 or bD>=20 and 5 or 1
return t(1,S(bD*(100-C/2)/100/Y)*Y),t(2,S(bD*(100+C/2)/100/Y)*Y)
end
function G.birthday(a)local av=a.age or B.age(a);bj()local function aP(f,bd,eM)if av>=bd and(av-bd)%eM==0 then
if ae()-(K.d[f]or 0)<60 and W(2)==1 then b.log(d(-2338),B.statNames()[f]..d(-2356));return end
if a.stats[f]>2 then local al=a.stats[f];a.stats[f]=al-1;cV(f,al,al-1)end
end
end
aP(1,46,4);aP(2,48,4);aP(3,50,5);aP(6,58,6);aP(4,74,6)end
local function bJ(a)if not a.alive or not a.stats then return end
bj()if(a.illness or 0)>=2 then G.sink(1,12);G.sink(2,18)end
for w,C in ipairs(a.ail or{})do if(C.s or 1)>=2 then G.sink(2,6);G.sink(1,4);break end end
if a.satiety<12 then G.sink(1,8)end
for f=1,6 do if a.stats[f]>bj()[f]and ae()-(K.d[f]or 0)>(f<=3 and 70 or 180)then G.sink(f,f<=3 and 5 or 2)end end
end
local d2={{'0ar','0ar'},{'0as','0as'},{'0at','0at'},
{'0au','0au'},{'0av','0av'},{'0aw','0aw'}}local function eH(I)local a=b.person
local cF=B.statNames()for f=1,6 do
b.card(8,I,464,70)b.bold(18,I+5,cF[f]..' '..a.stats[f],190,19)b.text(206,I+7,a.stats[f]>=G.cap(f)and d(-2363)or d(-2364)..G.cap(f),90,16)b.text(300,I+7,P(bM[f][1]),166,15,true)
b.box(18,I+32,270,12);b.ink(20,I+34,R(266*Q(K.p[f],0,100)/100),8)b.text(18,I+48,P(d2[f]),272,14)b.btn(300,I+28,166,39,a.stats[f]>=G.cap(f)and d(-2365)or'+'..G.step(f)..'%',function()G.train(f)end)I=I+72
end
b.wrap(G.said or d(-2366),I+2,444,20,2)
end
local function eD(I)local a,cF=b.person,B.statNames()local u,H=b.pager(610,#cd,6)for f=u,H do
local E=cd[f];local bF=K.k[E[1]]b.card(8,I,464,62,function()G.learn(E)end)if bF then b.box(11,I+3,458,56);b.box(12,I+4,456,54)end
b.bold(20,I+7,(bF and'● 'or'○ ')..P(E[4]),270,20)
b.text(296,I+9,bF and d(-2367)or cF[E[2]]..' '..a.stats[E[2]]..'/'..E[3],168,16)b.text(20,I+35,P(E[5]),440,16)I=I+66
end
end
local function er()local a=b.person;local _,o,be,cu=G.level()b.header(d(-2368),G.nick()..d(-2369).._..d(-2370)..o..d(-466)..be)
b.box(16,72,448,14);b.ink(18,74,R(444*N(o,be)/be),10)b.wrap(d(-2371)..cu..'.',94,444,21,2)
b.tabs({d(-2372),cu>0 and d(-2373)..'+'..cu or d(-2374)})if b.filter==1 then eH(208)else eD(208)end
b.bottom(b.back)end
g.reg('odds',{reset=function()K=bS();G.said=nil end,week_end=bJ,
extra=function()return K end,setExtra=function(o)K=bS();for f,z in pairs(o or{})do K[f]=z end end,deal_cards=function(ac)ac[#ac+1]={d(-2375)..G.level()..(K.f>0 and d(-2376)or''),function()G.said=nil;b.open('train',K.f>0 and 2 or 1)end}end,
screens={train=er},})
end
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local n,ai,ah,B,ab,k=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene
if not k then return end
local W,bH=k.dice,k.say
local p={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}b.Family=p
local dP={{'0b9','0b9'},{'0bA','0bA'},{'0bB','0bB'},{'0bC','0bC'},{'0bD','0bD'},{'0bE','0bE'},{'0bF','0bF'},{'0bG','0bG'}}local dL={{'0bH','0bH'},{'0bI','0bI'},{'0bJ','0bJ'},{'0bK','0bK'},{'0bL','0bL'},{'0bM','0bM'},{'0bN','0bN'},{'0bO','0bO'}}
local function P(z)return d(z[1],z[2])end
local function ae()return b.elapsed or 0 end
function p.kidAge(f)return R((ae()-f.b)/365)end
local function bR(o)return b.year-o.by end
local function fB(aD,aE)local c=aD:match('%S+$')or''if b.ru then
local an=c:gsub('а$','')
if an:match('ов$')or an:match('ев$')or an:match('ёв$')or an:match('ин$')then c=aE and an..'а'or an end
local c6=c:match('^(.*)ский$')or c:match('^(.*)ская$')if c6 then c=c6..(aE and'ская'or'ский')end
end
return c
end
p.surname=fB
local function bA()local a=b.person;return a.housing~='none'and a.homeCid==n.S(b.hero)and n.S(b.hero)or nil end
function p.together()return p.p and p.p.st>=2 and p.p.cid==n.S(b.hero)end
local function bI()local A={};for w,f in ipairs(p.kids)do if not f.away then A[#A+1]=f end end;return A end
p.atHome=bI
k.ext.love=function(w,z)if p.p then p.p.love=Q(p.p.love+z,0,100);return d(-2393)..(z>0 and'+'or'')..z..'.'end end
k.ext.bond=function(w,z,u)local f=p.kids[u.k or 0];if f then f.bond=Q(f.bond+z,0,100);return f.n..d(-2394)..(z>0 and'+'or'')..z..'.'end end
k.ext.kidcraft=function(w,z,u)local f=p.kids[u.k or 0];if f then f.craft=z end end
k.ext.kidedu=function(w,z,u)local f=p.kids[u.k or 0];if f then f.edu=t(f.edu or 1,z)end end
k.ext.away=function(w,w,u)local f=p.kids[u.k or 0];if f then f.away=true end end
function p.canCourt(aq)local a=b.person
return not p.p and aq.trust>=45 and B.age(a)>=18 and math.abs(aq.age-B.age(a))<=20
end
function p.court(...)return(g.F[7010]or g.cold(7010,function()return g,p,B,d,k,b,Q,W,ae,bH end))(...)end
local function dp(fn)local E=p.p
if not E then return end
local i=E.n
p.p,p.due,p.want=nil,nil,false
for w,j in ipairs(ah.contacts)do if j.name==i then j.trust=N(j.trust or 14,25)end end
b.log(d(-2397),i..': '..fn)
end
local function d6(aE,b7,aD)local L,D=b.day,b.current()local f={n=aD,f=aE,b=ae()-b7*365,by=b.year-b7,m=D,d=N(L,28),bond=b7>0 and 35 or 60,done=b7,edu=1}p.kids[#p.kids+1]=f
p.due,p.want=nil,false
b.log(d(-2397),d(-2399)..aD..'.')
return#p.kids
end
local function dv(aE,y)return P((aE and dL or dP)[(y-1)%8+1])end
local function cv(aE,bd)for y=0,7 do
local i,cX=dv(aE,bd+y),false
for w,f in ipairs(p.kids)do cX=cX or f.n==i end
if not cX then return i end
end
return dv(aE,bd)
end
p.freeName=cv
local function fK(...)return(g.F[7011]or g.cold(7011,function()return p,ah,d,k,b,n,Q end))(...)end
k.later('love_first:must wedding:must quarrel_money quarrel_time partner_ill partner_offer partner_day leaving:must:quiet expecting:must born:must adopt:must:quiet k1 k3 k5 k7 k9 k11 k13 k15 k18 k_letter k_help kin_ill kin_parcel kin_help kin_dead:must kin_house:must:quiet',103,function()return p,ab,d,k,b,d6,Q,W,R,cv,dp,t,ae,bH,fK end)function p.cure(i,ec)for w,f in ipairs(p.kin)do if f.n==i then f.sick=W(100)>ec and ae()+20+W(30)or nil end end
end
function p.weekCost()local j=0
for w,f in ipairs(bI())do local u=p.kidAge(f);j=j+(u<7 and 2 or u<16 and 3 or 1)end
return j
end
function p.weekIncome()
local E=p.p
if not E or E.st<2 then return 0 end
local ck=false
for w,f in ipairs(bI())do if p.kidAge(f)<3 then ck=true end end
local fJ=ai.meanWeeklyWage(n.Cities()[E.cid])or 20
if b.Kin.s.nan then ck=false end
return ck and 0 or t(1,S(fJ*0.2))end
local dT={1,3,5,7,9,11,13,15,18}
local dU={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bJ(a,J)if not a.alive then return end
local E=p.p
local aM,bm=p.weekCost(),p.weekIncome()a.cash=a.cash+bm
local bg=N(a.cash,aM);a.cash=a.cash-bg
if J then J.family=(J.family or 0)+bm-bg end
if bg<aM then
for w,f in ipairs(bI())do f.bond=t(0,f.bond-3)end
if E then E.love=t(0,E.love-3)end
a.stress=Q((a.stress or 0)+6,0,100)if J then J.note=d(-2602)end
end
if E then
local dk=ae()-(E.seen or 0)local c8=E.cid~=n.S(b.hero)if dk>21 or(c8 and dk>10)then E.love=t(0,E.love-(c8 and 3 or 2))elseif E.st>=2 and E.love<90 then E.love=E.love+1 end
if E.love<=12 and k.push('leaving',{n=E.n:match('^%S+')or E.n,f=E.f,c=E.cid})then return end
if E.st==2 and E.love>=75 and not E.asked and p.together()and k.push('wedding',{n=E.n:match('^%S+')or E.n,f=E.f})then E.asked=ae();return end
if E.asked and ae()-E.asked>120 then E.asked=nil end
end
if p.due and ae()>=p.due and(not E or p.together())then
p.due=nil
if k.push('born',{f=W(2)==1,i=W(8)})then return end
p.due=ae()end
for y,f in ipairs(p.kids)do
local u=p.kidAge(f)for w,at in ipairs(dT)do
if u>=at and f.done<at and not f.away then
f.done=at
if u<=at+1 and k.push('k'..at,{n=f.n,f=f.f,k=y})then return end
end
end
end
if ae()<p.gap then return end
local af={}if p.together()then for w,c in ipairs(dU)do af[#af+1]={c,{n=E.n:match('^%S+')or E.n,f=E.f}}end end
for y,f in ipairs(p.kids)do
if f.away and p.kidAge(f)>=18 then af[#af+1]={(f.bond>=60 and a.cash<40)and'k_help'or'k_letter',{n=f.n,f=f.f,k=y}}end
end
for w,f in ipairs(p.kin)do
if not f.sick then
local aP=bR(f)>=62
af[#af+1]={aP and W(2)==1 and'kin_ill'or W(2)==1 and'kin_parcel'or'kin_help',{n=f.n,f=f.f,c=a.home}}end
end
if#af>0 and W(3)==1 then
local C=af[W(#af)]if C[1]~=p.last and k.push(C[1],C[2])then p.last=C[1];p.gap=ae()+26+W(24)end
end
end
local function e5(a)local E=p.p
if E and p.want and not p.due and p.together()and E.love>=50 and(E.f and true or false)~=(a.sex==2)then
if t(E.f and bR(E)or 0,a.sex==2 and B.age(a)or 0)<45 and W(4)==1 then
p.due=ae()+250+W(25);p.want=false
k.push('expecting',{n=E.n:match('^%S+')or E.n,f=E.f})end
end
for y=#p.kin,1,-1 do
local f=p.kin[y]local u=bR(f)if(f.sick and ae()>=f.sick)or(u>=70 and W(1000)<=(u-66)*2)then
if not k.push('kin_dead',{n=f.n,f=f.f,c=a.home})then break end
table.remove(p.kin,y)
if#p.kin==0 then
a.noKin=true
k.push('kin_house',{c=a.home})ab.syncHousing()end
break
end
end
end
function p.heirs()local A={}for y,f in ipairs(p.kids)do if p.kidAge(f)>=1 then A[#A+1]=y end end
table.sort(A,function(u,H)return p.kids[u].b<p.kids[H].b end)
return A
end
local d0={{'0eh','0eh'},{'0ei','0ei'},{'0ej','0ej'}}local function ff(...)return(g.F[7012]or g.cold(7012,function()return g,p,ab,d,b,n,Q,R,bA,dp,t,ae end))(...)end
local function ey(...)return(g.F[7013]or g.cold(7013,function()return g,p,d,d0,k,P,b,n,bR,Q,W,R,cv,bA,t,N,ae,ff end))(...)end
local function ax()p.p,p.kids,p.kin,p.want,p.due,p.gap,p.gen,p.sel,p.last,p.adoptDay,p.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function p.begin(a)
ax()k.rng=1+(b.seed*7+11)%99991
if a.noKin then return end
local av=B.age(a)for y,e in ipairs({true,false})do
local u=av+19+W(14)if u<78 and not(a.noDad and not e)then p.kin[#p.kin+1]={n=e and d(-2641)or d(-2642),f=e,by=b.year-u}end
end
end
g.reg('family',{reset=ax,week_end=bJ,day_step=function(a)local D=b.current()if p.mon~=D then if p.mon then e5(a)end;p.mon=D end
end,extra=function()return{p=p.p,k=p.kids,o=p.kin,w=p.want,d=p.due,g=p.gap,n=p.gen,l=p.last,a=p.adoptDay,m=p.mon}end,
setExtra=function(o)ax()p.p,p.kids,p.kin,p.want,p.due=o.p,o.k or{},o.o or{},o.w or false,o.d
p.gap,p.gen,p.last,p.adoptDay,p.mon=o.g or(b.elapsed or 0)+20,o.n or 1,o.l,o.a,o.m
if not o.o and b.person and(b.elapsed or 0)>0 then p.begin(b.person)end
end,deal_cards=function(ac)local E,i=p.p,#bI()ac[#ac+1]={d(-2643)..(E and E.n..(i>0 and d(-2644)..i or'')or i>0 and d(-2645)..i or#p.kin>0 and d(-2646)or d(-2647)),b.go('family')}
end,screens={family=ey},})
end
do
local b=g.V
local R,N,t,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local n,B,ab,bP,k=b.World,b.Hero,b.Items,b.Store,b.Scene
if not k then return end
local W=k.dice
local function P(z)return d(z[1],z[2])end
local F={gap=30,mon=nil,workDay=-1,free=300}b.Home=F
local cg={{'stove',{'0fO','0fO'},24,{'0fP','0fP'}},{'garden',{'0fQ','0fQ'},16,{'0fR','0fR'}},
{'furn',{'0fS','0fS'},22,{'0fT','0fT'}},{'power',{'0fU','0fU'},40,{'0fV','0fV'},1900},{'pipes',{'0fW','0fW'},46,{'0fX','0fX'},1885},
}F.UP=cg
local cb,c1,dQ=12,6,4
F.MAX_ROOMS=cb
local c4={{'bed',{'0fY','0fY'},14,{'0fZ','0fZ'}},{'kitchen',{'0fa','0fa'},20,{'0fb','0fb'}},
{'living',{'0fc','0fc'},18,{'0fd','0fd'}},{'books',{'09m','09m'},28,{'0fe','0fe'}},
{'work',{'03D','03D'},48,{'0ff','0ff'}},{'nursery',{'0fg','0fg'},30,{'0fh','0fh'}},{'gym',{'0fi','0fi'},30,{'0fj','0fj'}},
{'office',{'0fk','0fk'},36,{'0fl','0fl'}},{'rent',{'0fm','0fm'},26,{'0fn','0fn'}},
{'dorm',{'0fo','0fo'},34,{'0fp','0fp'}},{'shop',{'0fq','0fq'},70,{'0fr','0fr'},true},
{'plant',{'0fs','0fs'},95,{'0ft','0ft'},true},{'bath',{'0fu','0fu'},36,{'0fv','0fv'},true,nil,true},
{'garage',{'0fw','0fw'},55,{'0fx','0fx'},true,1905,true},}F.ROOMS=c4
local bu={}for w,Y in ipairs(c4)do bu[Y[1]]=Y end
function F.roomName(f)return f=='empty'and d(-2684)or P(bu[f][2])end
function F.total(q)local i=0;for w,e in ipairs(F.rooms(q))do i=i+#e end;return i end
function F.count(q,ay)local i=0;for w,e in ipairs(F.rooms(q))do for w,f in ipairs(e)do if f==ay then i=i+1 end end end;return i end
function F.shape(q)local v={};for f,e in ipairs(F.rooms(q))do v[f]=#e end;return v end
local function fw(...)return(g.F[7014]or g.cold(7014,function()return cb,c1 end))(...)end
function F.rooms(...)return(g.F[7015]or g.cold(7015,function()return b,fw end))(...)end
local bt={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function F.ownRooms(q)local i=0;for w,e in ipairs(F.rooms(q))do for w,f in ipairs(e)do if not bt[f]then i=i+1 end end end;return i end
function F.roomIncome(...)return(g.F[7016]or g.cold(7016,function()return F,ab,bt,t,S end))(...)end
local function cM(q,aQ)
local a=b.person
if q.cond<4 then b.err=d(-2685);return false end
if a.cash<aQ then b.err=d(-1273)..b.dollars(aQ-a.cash)..'.';return false end
return true
end
function F.setRoom(...)return(g.F[7017]or g.cold(7017,function()return g,F,d,bt,bu,b,Q,cM end))(...)end
function F.allLet(q,ay)local i=0
for w,e in ipairs(F.rooms(q))do for w,f in ipairs(e)do if not bt[f]then i=i+1 end end end
local aQ=i*bu[ay][3]return i,aQ,function()
if not cM(q,aQ)then return false end
return g.tx(function()b.person.cash=b.person.cash-aQ
for w,e in ipairs(q.r)do for j,f in ipairs(e)do if not bt[f]then e[j]=ay end end end
return true
end)end
end
function F.canAdd(q,e)local Y=F.rooms(q)if not b.Market.hasYard(q)or F.total(q)>=cb then return false end
if e==#Y+1 then return e<=dQ end
return Y[e]~=nil and#Y[e]<(e==1 and c1 or#Y[e-1])end
function F.addCost(h,e)return t(16,S((ab.homePrice(n.Cities()[h])or 300)*(e>1 and 0.19 or 0.22)))end
function F.addRoom(q,h,e)local aQ=F.addCost(h,e)
if not F.canAdd(q,e)or not cM(q,aQ)then return false end
return g.tx(function()b.person.cash=b.person.cash-aQ
local Y=F.rooms(q)Y[e]=Y[e]or{}Y[e][#Y[e]+1]='empty'q.f=(q.f or 1)+0.18
q.upkeep=(q.upkeep or 4)+1
b.log(d(-374),(e>1 and d(-2691)or d(-2692))..F.total(q)..'.')
if b.Town then b.Town.touch()end
return true
end)end
function F.upName(a1,h)if a1[1]=='stove'then return b.modernTown(h)and d(-2693)or d(-2694)end
if a1[1]=='garden'and b.modernTown(h)then return d(-2695)end
if a1[1]=='power'and b.year>=1945 then return d(-2696)end
return P(a1[2])end
function F.target()local h=n.S(b.hero)if not h then return nil end
for w,q in ipairs(ab.props(h))do if q==b.estate then return q,h end end
return F.here()
end
function F.here()local a,h=b.person,n.S(b.hero)local q=h and ab.ownedHome[h]if q and not q.tenant and a.housing=='own'then return q,h end
end
function F.has(q,f)return q~=nil and F.count(q,f)>0 end
local function ap(q,f)return q and(q.up and q.up[f]or bu[f]and F.count(q,f)>0)end
local function dE(a)local aG,bC=4,0
for j,z in pairs(a.crafts or{})do if z>bC then aG,bC=j,z end end
return aG,bC
end
function F.buildKey(f)for y,a1 in ipairs(cg)do if a1[1]==f then return F.build(y)end end end
function F.build(...)return(g.F[7018]or g.cold(7018,function()return g,F,d,cg,b,Q,ap end))(...)end
function F.evening(...)return(g.F[7019]or g.cold(7019,function()return g,B,F,d,b,W,R,ap,dE end))(...)end
k.ext.cond=function(w,z)local q=F.here();if q then q.cond=Q(q.cond+z,1,10);return d(-2701)..(z>0 and'+'or'')..z..'.'end end
k.later('leak mice wall lodger orchard guests',104,function()return d,k,b,W end)local function bJ(a,J)for w,C in ipairs(ab.allProps())do
local h,q=C[1],C[2]local v=n.Cities()[h]if not q.tenant and q.cond>=3 then
local i=F.roomIncome(q,v)if i>0 then
a.cash=a.cash+i;q.wear=(q.wear or 0)+1
if J then J.earned=J.earned+i end
end
end
if ap(q,'garden')and b.current()>=5 and b.current()<=10 and h==n.S(b.hero)then
local aF=bP.swapActiveTown(h)if(aF.locker[1]or 0)<12 then aF.locker[1]=(aF.locker[1]or 0)+2;aF.dirty=true end
end
end
local q=F.here()if q then
local dA=F.count(q,'books')
if dA>0 then local j,bC=dE(a);if bC>0 then B.gainCraft(a,j,N(2,dA))end end
if ap(q,'gym')then B.heal(a,1)end
if ap(q,'office')then B.gainCraft(a,16,1)end
if ap(q,'stove')and(b.current()>=11 or b.current()<=3)then B.heal(a,1)end
if ap(q,'pipes')then B.heal(a,2)end
if ap(q,'nursery')and b.Family then for w,f in ipairs(b.Family.atHome())do f.bond=N(100,f.bond+1)end end
end
if(b.elapsed or 0)<F.gap then return end
local af={}if q then
af={'mice','wall'}if q.cond<=7 then af[#af+1]='leak';af[#af+1]='leak'end
if ap(q,'rent')then af[#af+1]='lodger'end
if ap(q,'garden')and(b.current()==9 or b.current()==8)then af[#af+1]='orchard';af[#af+1]='orchard'end
end
if a.cash>=600 and n.S(b.hero)then af[#af+1]='guests'end
if#af>0 and W(3)==1 then
local f=af[W(#af)]
if f~=F.last and k.push(f,{})then F.last=f;F.gap=(b.elapsed or 0)+35+W(30)end
end
end
function F.monthTax(a)local cq=-1
cq=cq+#ab.allProps()return t(0,S((a.cash-F.free)*0.015))+t(0,cq)*4
end
local function el(a,J)
local q=F.here()if q then
if ap(q,'stove')and(b.current()>=11 or b.current()<=3)then a.energy=N(100,a.energy+5)end
if ap(q,'bed')then a.energy=N(100,a.energy+4)end
if ap(q,'kitchen')then a.satiety=N(100,a.satiety+5)end
if ap(q,'living')then a.mood=N(100,(a.mood or 60)+2)end
if ap(q,'gym')then a.stress=t(0,(a.stress or 0)-1)end
if ap(q,'plant')then a.mood=t(0,(a.mood or 60)-2)end
if ap(q,'power')then a.mood=N(100,(a.mood or 60)+2)end
if ap(q,'pipes')then a.stress=t(0,(a.stress or 0)-1)end
if ap(q,'bath')then a.stress=t(0,(a.stress or 0)-3)end
end
local D=b.current()if F.mon~=D then
if F.mon then
local cU=N(a.cash,F.monthTax(a))if cU>0 then a.cash=a.cash-cU;if J then J.tax=(J.tax or 0)+cU end end
end
F.mon=D
end
end
local function eB()local q,h=F.target()if not q then b.screen=n.S(b.hero)and'housing'or'map';return end
b.House.screen(q,h)end
local function ax()F.gap,F.mon,F.workDay,F.last=30,nil,-1,nil end
g.reg('home',{reset=ax,day_step=el,week_end=bJ,extra=function()local b6={}for h,q in pairs(ab.ownedHome)do if q.up then b6[h]=q.up end end
return{u=b6,g=F.gap,m=F.mon,w=F.workDay,l=F.last}end,setExtra=function(o)ax()for h,b6 in pairs(o.u or{})do if ab.ownedHome[h]then ab.ownedHome[h].up=b6 end end
F.gap,F.mon,F.workDay,F.last=o.g or(b.elapsed or 0)+30,o.m,o.w or-1,o.l
end,screens={home_up=eB},})
end

end}