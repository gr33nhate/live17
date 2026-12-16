local o=L17
do
local a=o.V
local C,z,q,D,R=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,aq,aw,b3=a.L,a.esc,a.unesc,a.roll
local l,ah,Y,Q,cc=a.World,a.Civic,a.Know,a.Hero,a.Store
local function au(t)return C(t*100+0.5)/100 end
local h={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function h.countryLaw(aB)aB=aB or 1
local b4=(a.seed or 1)+aB*97
local c8=(b4%3)
local dn=(b4%4==0)local dj=R(4+(b4%6)+(a.year>=1970 and 1 or 0),2,10)return{country=aB,betRule=c8,debtArrest=dn,courtIndep=dj,}end
function h.localClinicState(j)local k=l.Cities()[j]if not k or k.ghost then return'none',c(false,'No clinic in settlement')end
local dV=Y.visited[j]or Y.get(j,'clinic')if not dV and l.S(a.hero)~=j and not a.debug then
return'unknown',c(false,'Not checked yet (ask locals or call)')end
local cP=k.services and k.services[3]
if not cP then return'none',c(false,'No hospital here')end
if cP.open<=0 then return'closed',c(false,'Local hospital is closed')end
local et=(k.d.care<=2)and(b3(j*13,(a.elapsed or 0)+77,100)<=45)if et then return'full',c(false,'Hospital open, but no beds today')end
return'open',c(false,'Admissions open (doctor on duty)')end
function h.findNearestClinics()local A={}local bO,bP=l.xy(a.hero)for j,g in ipairs(l.Cities())do
if not g.ghost and g.services and g.services[3]and g.services[3].open>0 then
local bB,bC=l.xy(g.cells[1])local ds=math.abs(bO-bB)+math.abs(bP-bC)local b5=l.routeSteps(g.cells[1])local H=l.routeCost(g.cells[1])A[#A+1]={cid=j,city=g,dist=ds,steps=b5,cost=H,hex=g.cells[1]}end
end
table.sort(A,function(E,r)return(E.cost or 9999)<(r.cost or 9999)end)
return A
end
function h.visitClinic(j)local d=a.person;local B,P=h.localClinicState(j)if B~='open'then return false,P end
local ak=6+(d.illness or 0)*4
if d.cash<ak then return false,c(false,'Visit costs ')..a.dollars(ak)end
if h.visitDay==a.elapsed then return false,c(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return o.tx(function()h.visitDay=a.elapsed
d.cash=d.cash-ak
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
Q.heal(d,12)h.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=j,}Y.record(j,'clinic',c(false,'Visit $')..ak,c(false,'clinic'),true)return true
end)end
function h.charityVisit(j)local d=a.person;local B,P=h.localClinicState(j)if B~='open'then return false,P end
if(a.elapsed or 0)-h.charityDay<7 then return false,c(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return o.tx(function()h.charityDay=a.elapsed or 0
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
Q.heal(d,5)h.recovery={daysLeft=6+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=j}
return true
end)end
function h.availableCourse(j,dH)local d=a.person;local k=l.Cities()[j]if not k or k.ghost then return nil end
local al=dH or((d and d.edu or 1)+1)if al>4 then return nil end
if al==2 then
if(k.services and k.services[1]and k.services[1].open>0)or(k.class or 1)>=2 and not a.Works.lacks(j,1)then
return{targetEdu=2,name=c(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif al==3 then
if(k.class or 1)>=2 then
return{targetEdu=3,name=c(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(k.services and k.services[10]and k.services[10].open>0)then
return{targetEdu=3,name=c(false,'Correspondence college'),classes=14,fee=46}end
elseif al==4 then
if k.services and k.services[2]and k.services[2].open>0 then
return{targetEdu=4,name=c(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(k.power or 0)>=65 and(k.class or 1)>=2 then
return{targetEdu=4,name=c(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
function h.findNearestSchools(d6)local A={}local bO,bP=l.xy(a.hero)local dk=l.S(a.hero)for j,g in ipairs(l.Cities())do
if j~=dk and not g.ghost then
local w=h.availableCourse(j,d6)if w then
local bB,bC=l.xy(g.cells[1])
local cm=math.abs(bO-bB)+math.abs(bP-bC)local b5=l.routeSteps(g.cells[1])local H=l.routeCost(g.cells[1])local ct=(g.services and g.services[2]and g.services[2].open>0)and true or false
local eN=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g))or 8
local cn=ah and ah.econState and ah.econState(g)A[#A+1]={cid=j,city=g,hex=g.cells[1],distKm=q(5,cm*5),steps=b5,sortKey=(H or(cm*12))-(ct and 8 or 0),crs=w,hasUni=ct,wkRent=eN,econTag=cn and cn.tag or'',}end
end
end
table.sort(A,function(E,r)return E.sortKey<r.sortKey end)return A
end
function h.enroll(w,a3)local d=a.person
if not w or h.course then return false end
if a3 then
if not(a.Jobs and a.Jobs.current)then return false,c(false,'Employer required')end
elseif d.cash<w.fee then
return false,c(false,'Tuition needed: ')..a.dollars(w.fee)end
return o.tx(function()if not a3 then d.cash=d.cash-w.fee end
local dT=q(0,(d.stats and d.stats[4]or 5)-5)local a_=q(4,w.classes-dT)
h.course={targetEdu=w.targetEdu,cid=l.S(a.hero)or 1,name=w.name,classesNeed=a_,classesDone=0,missed=0,sponsored=a3 and true or false,bondWeeks=a3 and 8 or 0,fee=w.fee,}if a3 then h.bond={weeks=8,fee=w.fee}end
return true
end)end
function h.onJobQuit()local r,d=h.bond,a.person
if not r or not d then return end
local aj=q(1,D(r.fee*r.weeks/8))local cH=z(d.cash,aj)d.cash=d.cash-cH;d.rentDebt=d.rentDebt or 0
h.bond=nil
if h.course then h.course.sponsored=false end
a.log(c(false,'Study'),c(false,'Tuition bond broken: paid back $'..cH..'.'))end
local function cr(w,s)local d=a.person
d.edu=q(d.edu or 1,w.targetEdu)if d.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if w.targetEdu>=4 then a.Odds.grow(6,100)end
end
h.course=nil
local P=c(false,'Graduated: ')..w.name..c(false,'. Intellect ')..d.stats[4]..'/10.'a.log(c(false,'Diploma'),P)if s then s.stopReason=P else a.err=P end
end
function h.accrueLoanDays(n,cl)if not n or n.principal<=0 or cl<=0 then return 0 end
local cd=au(n.principal*n.rate*cl/365.0)n.accruedInt=au((n.accruedInt or 0)+cd)return cd
end
function h.payLoan(n,aA)local d=a.person
if n then aA=z(aA,au((n.principal or 0)+(n.accruedInt or 0)))end
if not n or not d or aA<=0 or d.cash<math.ceil(aA)then return false end
return o.tx(function()local dd=math.ceil(aA)d.cash=d.cash-dd
local cK=z(n.accruedInt or 0,aA)
n.accruedInt=au((n.accruedInt or 0)-cK)local ei=au(aA-cK)n.principal=q(0,au(n.principal-ei))n.stage=0
n.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function h.creditLimit()local as=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
as=as+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for u,b in ipairs(a.Biz and a.Biz.firms or{})do if not b.illegal then as=as+q(0,b.lastProfit or 0)end end
local N=C(as*8/10)*10
for u,b in ipairs(a.Biz and a.Biz.firms or{})do if not b.illegal and b.cond>0 then N=N+C(a.Biz.liquidationValue(b)/20)*10 end end
for u,I in ipairs(h.loans)do if I.kind=='biz'then N=N-I.principal end end
N=q(0,C(N/10)*10)if a.person.traits and a.person.traits.record then N=C(N/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then N=q(1000,N)end
return N
end
function h.finance(H)
local ae=math.ceil(H*0.4);local x=H-ae
for u,I in ipairs(h.loans)do if I.kind=='biz'and I.principal>0 then return nil,c(false,'Pay off the earlier business loan first.')end end
if a.person.traits and a.person.traits.record then return nil,c(false,'With a record the bank gives no business loan.')end
return ae,x,math.ceil(x*0.0075)end
function h.buyOnCredit(H,bx)local ae,x,an=h.finance(H)local d=a.person
if not ae or d.cash<ae then return false,an end
d.cash=d.cash+x
local v,aH=bx()if not v then d.cash=d.cash-x;return false,aH end
local L=1
for F=#h.loans,1,-1 do if h.loans[F].principal<=0 then table.remove(h.loans,F)end end
for u,I in ipairs(h.loans)do L=q(L,I.id+1)end
h.loans[#h.loans+1]={id=L,country=l.C(a.hero),principal=x*1.0,rate=0.08,accruedInt=0.0,weeklyPay=an,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,aH
end
local function eo(n,s)local ab,a5
for x,b in ipairs(a.Biz.firms)do local t=a.Biz.liquidationValue(b);if not b.illegal and t>(a5 or 0)then ab,a5=x,t end end
if not ab then return end
local bY,d=a.Biz.firms[ab].name,a.person
a.Biz.closeAndSellFirm(ab)
h.payLoan(n,z(d.cash,n.principal+n.accruedInt))if s then s.stopReason=c(false,'The bank sold your business for the debt: ')..bY..'.'end
end
function h.garnish(a1)local b7=0
for u,n in ipairs(h.loans)do
if n.principal>0 and(n.stage or 0)>=3 then
local t=z(C(a1/4),math.ceil(n.principal+n.accruedInt))if t>0 then
local y=z(n.accruedInt,t)n.accruedInt=au(n.accruedInt-y)n.principal=q(0,au(n.principal-(t-y)))b7=b7+t
end
break
end
end
return b7
end
function h.takeLoan(am,ev,eL,ad,dO)local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if not d or not j or not k or k.ghost then return false,c(false,'Need a town bank')end
local cs=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local dN=a.Items and next(a.Items.ownedHome)~=nil
for F=#h.loans,1,-1 do if h.loans[F].principal<=0 then table.remove(h.loans,F)end end
for u,I in ipairs(h.loans)do
if I.kind==(ad or'general')then return false,c(false,'You already have such a loan. Pay it off first.')end
end
if ad=='student'then
if not dO and not cs then
return false,c(false,'Student loan requires guarantor (trust 60+) or income')
end
elseif not cs and not dN then
return false,c(false,'Bank requires verified income or owned property')end
if ad~='student'and ad~='family'and am>h.creditLimit()then
return false,c(false,'The bank offers at most ')..a.dollars(h.creditLimit())
end
return o.tx(function()local L=1
for u,I in ipairs(h.loans)do L=q(L,I.id+1)end
local n={id=L,country=k.country,principal=au(am),rate=ev,accruedInt=0.0,weeklyPay=eL,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=ad or'general',
}h.loans[#h.loans+1]=n
d.cash=d.cash+C(am)return true,n
end)end
function h.arrestChance(bz,c6)local ex=bz and bz.d and bz.d.safe or 5
local J=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return R((c6 or 18)+ex*6-J,5,95)end
function h.mercy(aX)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{C(a.Odds.fame(aX.cid)/5),{false,'your name'}},{aX.hasLawyer and 22 or 0,{false,'the lawyer'}},{aX.speech or 0,{false,'your speech'}},{a.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*z(4,a.Prison and a.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function h.commitTheft()local j=l.S(a.hero);local k=l.city(a.hero);local d=a.person
if not j or not k or k.ghost or not d then return false end
if d.energy<20 then return false,c(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return o.tx(function()d.energy=d.energy-10
local bL=12+k.class*8
local by=h.arrestChance(k,20)local U=a.rollHero(100)if U<=by then
h.openCase(j,c(false,'Theft'),bL*2,14,3)for u,g in ipairs(Y.contacts)do if g.cid==j then g.trust=q(0,g.trust-18)end end
return false,c(false,'Detained! Court hearing scheduled in 3 days.')else
d.cash=d.cash+bL
d.stress=R((d.stress or 0)+8,0,100)return true,c(false,'Stolen $')..bL
end
end)end
local cb={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
verdict={false,'Executed by sentence of the court'},work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function h.epitaph()local d=a.person
local g=cb[d.deathCause or'exhaustion']or cb.exhaustion
local bN=c(g[1],g[2])if a.ru and d.sex==2 then bN=bN:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return bN..', '..l.shortPlace(a.hero)..', '..Q.age(d)..c(false,' y')
end
function h.lifeSummary()local d=a.person
local A={}local bM,ab=0,nil
bM=a.Items and#a.Items.allProps()or 0
for u,g in ipairs(Y.contacts)do if not ab or(g.trust or 0)>ab.trust then ab=g end end
A[#A+1]=c(false,'Lived in the game: ')..C((a.elapsed or 0)/365)..c(false,' y ')..((a.elapsed or 0)%365)..c(false,' d. Weeks worked: ')..(d.weeksExp or 0)..c(false,'.')
A[#A+1]=c(false,'Left behind: ')..a.dollars(d.cash)..(bM>0 and(c(false,', houses: ')..bM)or'')..((a.Biz and#a.Biz.firms>0)and(c(false,', firms: ')..#a.Biz.firms)or'')..'.'local cR,bc=0,0
for F,a5 in pairs(d.crafts or{})do if a5>bc then cR,bc=F,a5 end end
if bc>0 then A[#A+1]=c(false,'Best craft: ')..Q.craftName(cR)..' '..bc..'/100.'end
if ab and ab.trust>=30 then A[#A+1]=c(false,'Remembered by: ')..ab.name..'.'end
if a.Past then
local ac={}for y=2,#a.Past.life do local aH=a.Past.life[y];if aH[4]then ac[#ac+1]=aH[2]..': '..aH[3]end end
for y=q(1,#ac-2),#ac do A[#A+1]=ac[y]end
end
if a.Story and a.Story.epitaphLine then local J=a.Story.epitaphLine();if J then A[#A+1]=J end end
return A
end
function h.checkDeathBio()local d=a.person
if d and not d.alive and not h.bioSaved then
h.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;d.job=nil end
local eT=Q.birthYear(d)..'–'..a.year
local co=h.epitaph()local aJ=table.concat(Q.bioLines(d),'\n')..'\n'..table.concat(h.lifeSummary(),'\n')..'\n'..co
if cc then cc.saveCompletedBio(d.name,eT,co,aJ)end
a.dirty=true
a.screen='bio_end'end
end
local function eg(d,s)if h.recovery then
h.recovery.daysLeft=h.recovery.daysLeft-1
Q.heal(d,3)if h.recovery.daysLeft<=0 then
d.illness=0
h.recovery=nil
end
end
local w=h.course
local cU=a.weekday()if w and cU>=2 and cU<=4 and h.prisonDays<=0 then
if(a.hour or 16)<18 and d.energy>=14 and l.S(a.hero)==w.cid then
d.energy=q(0,d.energy-10)w.classesDone=w.classesDone+1
if w.classesDone>=w.classesNeed then cr(w,s)end
else
w.missed=(w.missed or 0)+1
end
end
local dl=l.C(a.hero)for u,n in ipairs(h.loans)do
if n.principal>0 then
h.accrueLoanDays(n,1)if(a.elapsed or 0)>=n.nextDueDay then
n.nextDueDay=(a.elapsed or 0)+7
if d.cash>=n.weeklyPay then
h.payLoan(n,z(n.principal+n.accruedInt,n.weeklyPay))
else
local aK=dl==n.country
n.stage=(n.stage or 0)+1
if n.stage>=4 and n.kind=='biz'then eo(n,s)elseif n.stage==1 and s then
s.stopReason=c(false,'Loan payment overdue: $')..n.weeklyPay..'.'elseif n.stage==3 and s then
s.stopReason=c(false,'The bank will take a quarter of your wages.')elseif n.stage==4 and s then
s.stopReason=c(false,'Court debt judgment issued')elseif n.stage>=5 and aK and n.kind~='family'and h.countryLaw(n.country).debtArrest and h.prisonDays==0 then
h.prisonDays=7;n.stage=2
if a.Prison then a.Prison.enter(7)end
if s then s.stopReason=c(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
if h.prisonDays>0 then a.Code.day(d,s);if not d.alive then return end
else h.hearing(d,s)end
if h.prisonDays>0 then
h.prisonDays=h.prisonDays-1
h.servedDays=(h.servedDays or 0)+1
d.stress=R((d.stress or 0)+2,0,100)if h.prisonDays==0 then
a.log(c(false,'Court'),c(false,'Sentence served, you are free.'))
if s then s.stopReason=c(false,'Sentence served, you are free.')end
end
end
h.checkDeathBio()end
local function dA()local d=a.person;local j=l.S(a.hero)a.header(c(false,'Getting treated'),c(false,'Health ')..d.health..'/100 · '..Q.illName(d.illness)..(h.recovery and(c(false,' · recovering, ')..h.recovery.daysLeft..c(false,' d'))or''))
local i=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,i,464,56,c(false,'Take your medicine (have ')..d.meds..')',function()o.tx(function()d.meds=d.meds-1;d.illness=q(0,d.illness-1);Q.heal(d,6)end)end)i=i+64
end
if j then
local B,P=h.localClinicState(j)a.bold(16,i+4,l.title(l.Cities()[j])..': '..P,448,18)i=i+34
if B=='open'then
local ak=6+(d.illness or 0)*4
a.btn(8,i,228,60,c(false,'See a doctor · 2 h · $')..ak,function()local v,m=h.visitClinic(j);a.err=v and c(false,'The doctor examined you and prescribed treatment.')or m
end)a.btn(244,i,228,60,c(false,'Free queue · 5 h'),function()local v,m=h.charityVisit(j);a.err=v and c(false,'You were seen for free. Recovery will be slower.')or m
end)i=i+70
end
end
a.line(14,i,466,i)a.bold(16,i+8,c(false,'Other hospitals nearby'),448,18)i=i+36
local O=h.findNearestClinics()local x=0
for u,X in ipairs(O)do
if X.cid~=j and x<4 and i+76<=684 then
x=x+1
local dC=X.cost and Q.stepEnergy(d,X.cost)or 999
local bD=(d.illness or 0)>=2 or d.health<=35 or dC>d.energy
a.card(8,i,464,72)a.bold(16,i+8,l.title(X.city),310,19)a.text(16,i+38,(X.steps and(c(false,'on foot, steps: ')..X.steps)or c(false,'by transport only'))..(bD and c(false,' · walking is risky')or''),316,17)
a.btn(334,i+10,130,52,bD and c(false,'Tickets')or c(false,'Route'),function()a.sel=X.hex
if bD and j then a.open('transit',1)else a.screen='trip'end
end)i=i+80
end
end
if x==0 then a.text(16,i,c(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(j and'place'or'hero'))end
local function ek(U)return string.format('%.1f%%',U*100)end
local function bH(bi)local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if j and k and k.ghost then j=nil end
a.header(bi==1 and c(false,'Study')or bi==2 and c(false,'Bank')or c(false,'Court and law'),j and l.title(k)or nil)
if bi==1 then
local d8=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,c(false,'Education: ')..d8[d.edu or 1]..' ('..(d.edu or 1)..c(false,' of 4) · intellect ')..(d.stats and d.stats[4]or 5),448,18)
local i=106
if h.course then
local g=h.course
local aQ=l.Cities()[g.cid]local cM=(j==g.cid)a.bold(16,i,g.name..(aQ and(' · '..l.title(aQ))or''),448,19)a.bar(i+30,c(false,'Lessons'),g.classesDone,g.classesNeed)i=a.wrap(cM and c(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..g.missed..'.'
or c(false,'You left the study town: classes are missed. Missed: ')..g.missed..'.',i+72,444,24)+8
if cM then
a.btn(8,i,464,58,c(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if h.lastSelfStudyDay==a.elapsed then a.err=c(false,'You have already studied today.');return end
if d.energy<24 then a.err=c(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
h.lastSelfStudyDay=a.elapsed or 0
d.energy=q(0,d.energy-16)g.classesDone=g.classesDone+1
if g.classesDone>=g.classesNeed then cr(g)end
end)elseif j and h.availableCourse(j,g.targetEdu)then
a.btn(8,i,464,58,c(false,'Transfer here · $12'),function()
if d.cash<12 then a.err=c(false,'You need $12.');return end
o.tx(function()d.cash=d.cash-12;g.cid=j end)end)elseif aQ then
a.btn(8,i,464,58,c(false,'Way back: ')..l.title(aQ),function()a.sel=aQ.cells[1];a.screen='trip'end)
end
a.btn(8,i+66,464,54,c(false,'Drop out'),function()a.confirm(c(false,'Drop out?'),c(false,'Finished lessons and the fee are lost.'),function()o.tx(function()h.course=nil end)end,c(false,'Drop out'))
end)if h.bond then a.wrap(c(false,'Your employer paid: work ')..h.bond.weeks..c(false,' more weeks or return part of the fee.'),i+134,444,24)end
elseif(d.edu or 1)>=4 then
i=a.wrap(c(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),i,444,26)+10
if j and k.services and k.services[2]and k.services[2].open>0 then
a.btn(8,i,464,60,c(false,'University seminar · $35, 3 h, 16 energy'),function()if h.lastSelfStudyDay==a.elapsed then a.err=c(false,'Enough science for today.');return end
if d.cash<35 or d.energy<20 then a.err=c(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
h.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
Q.gainCraft(d,13,5);Q.gainCraft(d,14,3)end)end
else
local al=(d.edu or 1)+1
local w=j and h.availableCourse(j,al)if w then
a.bold(16,i,w.name,448,20)i=a.wrap(c(false,'Lessons: ')..w.classes..c(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),i+30,444,24)+8
a.btn(8,i,464,60,c(false,'Enroll and pay · $')..w.fee,function()local v,m=h.enroll(w,false);a.err=not v and m or nil
end)i=i+68
if a.Jobs and a.Jobs.current then
a.btn(8,i,464,60,c(false,'Let the employer pay · 8 weeks bond'),function()
local v,m=h.enroll(w,true);a.err=not v and m or nil
end)i=i+68
end
elseif j then
i=a.wrap((al==4 and c(false,'A university')or al==3 and c(false,'A college')or c(false,'A school'))..c(false,' is not available here.'),i,444,26)+4
end
local aK=h.findNearestSchools(w and 4 or al)if not(w and al==4)and#aK>0 then
a.bold(16,i+6,w and c(false,'Where the university is:')or c(false,'Nearest towns that teach it:'),448,18)
i=i+34
for y=1,z(4,#aK)do
if i+72<=772 then
local J=aK[y]a.card(8,i,464,70)a.bold(16,i+8,l.title(J.city)..' · ~'..J.distKm..c(false,' km'),320,19)a.text(16,i+38,c(false,'fee $')..J.crs.fee..c(false,' · room $')..J.wkRent..c(false,'/wk · ')..J.econTag,320,17)
a.btn(340,i+9,124,52,c(false,'Route'),function()a.sel=J.hex;a.screen='trip'end)i=i+78
end
end
elseif not w and#aK==0 then
a.wrap(c(false,'Nobody teaches it nearby. Try later: schools open and close.'),i+8,444,24)
end
end
elseif bi==2 then
local i=74
local cf=false
for u,n in ipairs(h.loans)do
if n.principal>0 and i<480 then
cf=true
local a4=n.principal+n.accruedInt
a.card(8,i,464,112)a.bold(16,i+6,(n.kind=='family'and c(false,'Family debt')or n.kind=='student'and c(false,'Student loan')or n.kind=='biz'and c(false,'Business loan')or c(false,'Loan'))..' · '..(a4<10000 and string.format('$%.2f',a4)or a.dollars(math.ceil(a4))),444,20)
local eA=({[0]=c(false,'on time'),c(false,'overdue'),c(false,'second notice'),c(false,'wage garnishment'),c(false,'court order')})[z(4,n.stage or 0)]a.text(16,i+34,ek(n.rate)..c(false,' a year · ')..a.money(n.weeklyPay)..c(false,'/wk · ')..eA,444,17)
a.btn(14,i+60,224,46,c(false,'Pay ')..a.money(q(25,n.weeklyPay*4)),function()if not h.payLoan(n,q(25,n.weeklyPay*4))then a.err=c(false,'Not enough money.')end
end)a.btn(242,i+60,224,46,c(false,'Pay off'),function()
if not h.payLoan(n,a4)then a.err=c(false,'You need ')..a.dollars(math.ceil(a4))end
end)i=i+120
end
end
if not cf then a.text(16,i+4,c(false,'You have no loans.'),448,18);i=i+32 end
if j then
local N=h.creditLimit()i=a.wrap(N>0 and c(false,'The bank offers up to ')..a.dollars(N)..c(false,' at 10.4% a year.')
or c(false,'Without a job, business or house only a student loan is possible.'),i+4,444,24)+8
local t=8
local function b2(x)local J=10;while x/J>=100 do J=J*10 end;return C(x/J)*J end
for u,V in ipairs(N>4000 and{b2(N/4),b2(N/2),b2(N)}or{100,400,1000})do
if V<=N then
a.btn(t,i,149,60,a.money(V),function()local an=math.ceil(V*(V>4000 and 0.01 or 0.025))a.confirm(c(false,'Take a loan of ')..a.dollars(V)..'?',c(false,'Payment ')..a.dollars(an)..c(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local v,m=h.takeLoan(V,0.104,an,'general',false);a.err=not v and m or nil
end,c(false,'Take it'))end)t=t+157
end
end
if t>8 then i=i+70 end
a.btn(8,i,464,60,c(false,'Student loan $120 · 7.5% · $8 a week'),function()
local az=false
for u,g in ipairs(Y.contacts)do if(g.trust or 0)>=60 then az=true end end
local v,m=h.takeLoan(120,0.075,8,'student',az);a.err=not v and m or nil
end)else
a.text(16,i+8,c(false,'Banks are only in towns.'),448,18)end
else
local bb=h.countryLaw(l.C(a.hero))local i=76
a.btn(284,68,188,44,c(false,'The code'),a.go('law_code'))a.bold(16,i,l.title(l.Countries()[l.C(a.hero)]or{})or'',260,20)i=a.wrap((bb.betRule==0 and c(false,'Betting is allowed. ')or bb.betRule==1 and c(false,'Betting needs a licence. ')or c(false,'Betting is banned. '))
..(bb.debtArrest and c(false,'Debtors may be jailed for a week. ')or c(false,'No jail for debts. '))..(bb.courtIndep>=7 and c(false,'Courts are independent and a lawyer often helps.')or c(false,'Courts are not independent; a lawyer helps little.')),i+38,444,24)+10
if h.legalCase then
local aX=h.legalCase
i=a.Code.card(aX,i)end
if j then
a.btn(8,i,464,60,c(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(j and'place'or'deals'))end
local function dv()local d=a.person
if not d then a.screen='start';return end
a.header(c(false,'A life has ended'))a.bold(16,92,d.name,448,30)a.text(16,134,Q.birthYear(d)..'–'..a.year,448,22)local i=a.wrap((h.epitaph()..'.'):gsub('%.%.$','.')..(d.deathNote and' '..d.deathNote or''),172,444,26)+8
a.line(14,i,466,i);i=i+10
for u,J in ipairs(h.lifeSummary())do i=a.wrap(J,i,444,26)+8 end
local cA=Q.bioLines(d)local cu=a.Family and#a.Family.heirs()or 0
for y=1,#cA do if i<(cu>0 and 420 or 500)then i=a.wrap(cA[y],i,444,22,2)+6 end end
if cu>0 then a.btn(8,496,464,64,c(false,'Go on as your child'),a.go('heir'))end
a.btn(8,568,464,64,c(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,c(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,c(false,'Main screen'),function()a.inGame=false;a.screen='start'end)
end
function h.pack()local g=h.course
local aU=g and table.concat({g.targetEdu,g.cid,aq(g.name),g.classesNeed,g.classesDone,g.missed,g.sponsored and 1 or 0},':')or''local bT={}for u,I in ipairs(h.loans)do
bT[#bT+1]=table.concat({I.id,I.country,string.format('%.2f',I.principal),string.format('%.4f',I.rate),string.format('%.2f',I.accruedInt),I.weeklyPay,I.nextDueDay,I.stage,I.kind},':')
end
return h.prisonDays..'|'..aU..'|'..table.concat(bT,',')end
function h.unpack(ag)h.course,h.loans,h.legalCase,h.recovery,h.prisonDays,h.bioSaved=nil,{},nil,nil,0,false
h.bond,h.charityDay,h.lastSelfStudyDay,h.visitDay,h.servedDays=nil,-99,-1,nil,0
if not ag or ag==''then return end
local el,aT,d_=ag:match('^(%d+)|([^|]*)|(.*)$')h.prisonDays=tonumber(el)or 0
if aT and aT~=''then
local cQ,j,at,dg,de,bX,ez=aT:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if cQ then
h.course={targetEdu=tonumber(cQ),cid=tonumber(j),name=aw(at),classesNeed=tonumber(dg),classesDone=tonumber(de),missed=tonumber(bX),sponsored=ez=='1'}
end
end
for av in(d_ or''):gmatch('[^,]+')do
local L,dh,eq,ew,c0,eO,d9,B,dU=av:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if L then
h.loans[#h.loans+1]={id=tonumber(L),country=tonumber(dh),principal=tonumber(eq),rate=tonumber(ew),
accruedInt=tonumber(c0),weeklyPay=tonumber(eO),nextDueDay=tonumber(d9),stage=tonumber(B),kind=dU}end
end
end
a.EduLaw=h
o.reg('edu_law',{countryLaw=h.countryLaw,arrestChance=h.arrestChance,accrueLoanDays=h.accrueLoanDays,payLoan=h.payLoan,
checkDeathBio=h.checkDeathBio,day_step=eg,week_end=function()local r=h.bond
if r and a.Jobs and a.Jobs.current then
r.weeks=r.weeks-1
if r.weeks<=0 then h.bond=nil end
end
end,extra=function()local g=h.course
return{lc=h.legalCase,rec=h.recovery,bond=h.bond,ch=h.charityDay,st=h.lastSelfStudyDay,
v=h.visitDay,sd=h.servedDays,bio=h.bioSaved,fee=g and g.fee}end,setExtra=function(t)h.legalCase,h.recovery,h.bond=t.lc,t.rec,t.bond
h.charityDay,h.lastSelfStudyDay,h.visitDay,h.servedDays=t.ch or-99,t.st or-1,t.v,t.sd or 0
h.bioSaved=t.bio or false
if h.course then h.course.fee=t.fee or 40 end
end,pack=h.pack,unpack=h.unpack,deal_cards=function(W)for u,I in ipairs(h.loans)do
if I.principal>0 then
W[#W+1]={c(false,'Loan: ')..a.dollars(math.ceil(I.principal+I.accruedInt)),function()a.open('bank',1)end}
break
end
end
if h.course then
W[#W+1]={c(false,'Course: ')..h.course.classesDone..'/'..h.course.classesNeed,function()a.open('edu_law',1)end}end
if h.legalCase then
W[#W+1]={c(false,'Court in ')..q(0,h.legalCase.dueDay-(a.elapsed or 0))..c(false,' d: ')..h.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=dA,edu_law=function()bH(1)end,bank=function()bH(2)end,law=function()bH(3)end,bio_end=dv,},})
end
do
local a=o.V
local C,z,q,D,R=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,aq,aw=a.L,a.esc,a.unesc
local l,ah=a.World,a.Civic
local K={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local a6={1,1,2,10,40,1,1,2,10}local bq={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local cW={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local ao={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local cY={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local cX={'Discount (volume)','Market price','Premium (margin)'}local f={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=K,SIZE=a6,
}function f.size(b)return a6[b.fmt]or 1 end
function f.start(cq)local p=K[cq]local x=p[5]*p[6]*p[7]*(cq==9 and 4 or 1)+p[12]*34+20
local J=x>=10000 and 1000 or x>=1000 and 100 or 10
return D(x/J)*J
end
function f.debtLimit(b)return b.illegal and 55 or q(55,D(f.start(b.fmt)*0.4))end
function f.retail(b)return b.fmt<=2 or b.fmt==9 end
local function ay(b)return a.Plant and a.Plant.has(b)end
function f.branchDef(G)return bq[G or 1]or bq[1]end
function f.branchName(G)local r=f.branchDef(G);return c(r[2],r[3])end
function f.rawName(G)local r=f.branchDef(G);return c(r[4],r[5])end
function f.activeProductsLine(b)if b.illegal then return c(false,'Shadow operations')end
if ay(b)then return a.Plant.line(b)end
local r=f.branchDef(b.prof or 1)local O=a.ru and r[6]or r[7]local eK=R(b.level or 1,1,3)local A={}for y=1,eK do A[#A+1]=O[y]end
return table.concat(A,' + ')end
function f.nextWorkshopProduct(b)local r=f.branchDef(b.prof or 1)local O=a.ru and r[6]or r[7]local ec=(b.level or 1)+1
return O[ec]or c(false,'Line modernization')end
function f.optimalStaff(b)if ay(b)then return a.Plant.stats(b).slots end
local p=K[b.fmt]or K[1]return q(1,p[5]*(b.level or 1))end
function f.weekNeed(b)if ay(b)then return C(a.Plant.stats(b).cap)end
return f.optimalStaff(b)*K[b.fmt][6]end
function f.workerWeeklyWage(b)local k=l.Cities()[b.cid]return R(D((ah.meanWeeklyWage(k)or 34)*0.68),14,60)
end
function f.cityProducesBranch(j,G)local g=l.Cities()[j]if not g or g.ghost then return false,nil end
local r=f.branchDef(G)if g.now>0 and g.items then
for F=1,z(3,#g.items)do
local az=g.items[F]if r[9][az]then return true,l.goods(az)end
end
end
local X=g.cells[1]
if G==1 and l.oreAt(X)then return true,c(false,'Local ore')end
if G==2 and(l.B(X)==3 or l.farmAt(X))then return true,c(false,'Local hides & cotton')end
if G==3 and l.B(X)==1 then return true,c(false,'Local timber')end
if G==4 and(l.farmAt(X)or l.B(X)==2)then return true,c(false,'Local farms')end
return false,nil
end
function f.scanSupplyChain(j,G)local dY,dX=f.cityProducesBranch(j,G)local cg,ch,bt=nil,nil,999
local ci=l.Cities()[j]if ci then
local eP,eR=l.xy(ci.cells[1])for bZ,bg in ipairs(l.Cities())do
if bZ~=j and not bg.ghost then
local v,dM=f.cityProducesBranch(bZ,G)if v then
local eQ,eS=l.xy(bg.cells[1])local p=math.abs(eP-eQ)+math.abs(eR-eS)
if p<bt then bt,cg,ch=p,bZ,dM end
end
end
end
end
return{localOk=dY,localGood=dX,neighborCid=cg,neighborGood=ch,neighborDist=bt}end
function f.effectiveSupplyCosts(b)
local E,r,g=f.supplyBase(b)if ay(b)then E=q(1,D(E*a.Plant.stats(b).raw*10)/10)end
return E,r,g
end
function f.supplyBase(b)local p=K[b.fmt]or K[1]if b.illegal then return b.unitCost,b.delivery,c(false,'Shadow channels')end
if(b.supplyMode or 0)==0 then return b.unitCost,b.delivery,c(false,'Standard wholesale')end
local bf=(b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][6]or 1.0
local _=f.scanSupplyChain(b.cid,b.prof or 1)if b.supplyMode==1 then
if _.localOk then
return q(1,D(p[7]*0.75*bf*10)/10),0,c(false,'Local raw (-25%)')else
return q(1,D(p[7]*1.12*bf*10)/10),b.delivery,c(false,'Middlemen (+12%)')end
else
if _.neighborCid then
local bg=l.Cities()[_.neighborCid]
local dP=a.Transit and#a.Transit.vehicles>0
local dp=dP and q(2,D(_.neighborDist*0.6*a6[b.fmt]))or q(5,D(_.neighborDist*1.3*a6[b.fmt]))return q(1,D(p[7]*0.72*bf*10)/10),dp,c(false,'From ')..l.title(bg)
else
return q(1,D(p[7]*1.08*bf*10)/10),b.delivery,c(false,'Distant supply')end
end
end
function f.hasFirmIn(j)for u,b in ipairs(f.firms)do if b.cid==j and b.cond>0 then return true end end
return false
end
function f.raidRiskPct(b)if not b or not b.illegal or b.conserved or b.cond<=0 then return 0 end
return(a.Ward.raid(b))end
function f.listManagerCandidates(j,b)local ac=(b and f.size(b)or 1)^0.6
local A={}for bn=1,3 do
local aZ=ao[bn]local at=ah.mayor({originId=j*19+bn*11})A[bn]={tier=bn,name=at,role=c(aZ[2],aZ[3]),exp=aZ[4],salary=D(aZ[5]*ac),maxShops=aZ[8],
}end
return A
end
function f.hireManager(b,aR)if not b then return false end
return o.tx(function()if not aR then
b.hasManager=false;b.mgrTier=0;b.mgrName='';b.mgrPay=0
else
b.hasManager=true;b.mgrTier=aR.tier;b.mgrName=aR.name;b.mgrPay=aR.salary
a.log(c(false,'Staff'),c(false,'Hired manager '..aR.name))end
return true
end)end
function f.openNew(j,T,dS,dm,dI,bu)
local d=a.person;local k=l.Cities()[j];local p=K[T]if not d or not k or k.ghost or not p then return false,c(false,'Unavailable')end
local cw=dS or 0
local b8=p[4]+cw
if d.cash<b8 then return false,c(false,'Need ')..a.dollars(b8)end
local db=l.Countries()[k.country].rate or 5
local bQ=p[13]and not dI
local G=bu or f.chosenBranch or 1
return o.tx(function()d.cash=d.cash-b8
local L=f.nextId;f.nextId=f.nextId+1
local _=f.scanSupplyChain(j,G)
local c7=bu==nil and 0 or((not _.localOk and _.neighborCid)and 2 or 1)local at=dm or((bQ or T==9 or T<=2)and c(p[2],p[3])or(c(p[2],p[3])..' · '..f.branchName(G)))local b={id=L,cid=j,fmt=T,prof=G,name=at,cash=cw,stock=0,
unitCost=p[7],sellPrice=p[8],priceMode=2,supplyMode=c7,rent=p[9],delivery=p[10],upkeep=p[11],taxPct=bQ and 0 or R(D(db*0.25),3,12),workers=bu==nil and p[12]or q(1,p[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=f.start(T),conserved=false,cond=9,level=1,illegal=bQ,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.log then a.log(c(false,'Business'),c(false,'Opened '..at))end
return true,b
end)end
function f.acquireExisting(j,F,aN,c4)local d=a.person;local k=l.Cities()[j]if not d or not k or k.ghost or not k.business or not k.business[F]then return false,c(false,'Unavailable')end
for u,bI in ipairs(f.firms)do
if bI.cid==j and bI.acqK==F and bI.acqU==aN then return false,c(false,'Already owned')end
end
local u,u,u,ck,df=ah.company(k,F,aN)local T=F==13 and 5 or 2
local p=K[T]local br=c4 or D(p[4]*(df and 0.55 or 1.15)*q(2,ck)/8)if d.cash<br then return false,c(false,'Asking price: ')..a.dollars(br)end
local dr=(F==13 and k.items and cW[k.items[1]])or f.chosenBranch or 1
return o.tx(function()d.cash=d.cash-br
local L=f.nextId;f.nextId=f.nextId+1
local at=F==13 and(c(false,'Plant "')..l.product(k,1)..'»')or select(2,ah.shopProfile(k,aN))
local b={id=L,cid=j,fmt=T,prof=dr,name=at,cash=f.start(T),stock=D(p[5]*p[6]*0.3),unitCost=p[7],sellPrice=p[8],priceMode=2,supplyMode=1,rent=0,delivery=p[10],upkeep=p[11],taxPct=5,workers=p[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=f.start(T),conserved=false,cond=q(3,ck),level=1,illegal=false,acqK=F,acqU=aN,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.Town then a.Town.touch();a.Town.settle(j)end
if a.log then a.log(c(false,'Acquisition'),c(false,'Bought '..at))end
return true,b
end)end
function f.upgradeCost(b)local p=K[b.fmt]or K[1]return D(p[4]*0.60*(b.level or 1))
end
function f.upgradeFirm(b)local d=a.person
if not b or b.cond<=0 then return false,c(false,'Enterprise closed')end
if(b.level or 1)>=5 then return false,c(false,'Max level 5 reached!')end
local H=f.upgradeCost(b)
if d.cash<H then return false,c(false,'Upgrade costs ')..a.dollars(H)end
local ea=f.nextWorkshopProduct(b)return o.tx(function()d.cash=d.cash-H
if ay(b)then a.Plant.grow(b)else b.level=(b.level or 1)+1 end
b.cond=z(10,(b.cond or 8)+2)
b.lastEvent=(b.level<=3 and not b.illegal)and c(false,'Opened Workshop #'..b.level..': '..ea..'!')or c(false,'Expanded capacity (Lv.'..b.level..')!')if a.log then a.log(c(false,'Expansion'),b.name..' — '..b.lastEvent)end
return true
end)end
function f.liquidationValue(b)if not b then return 0 end
local p=K[b.fmt]or K[1]local dE=D(p[4]*(1+((b.level or 1)-1)*0.4)*(q(0,b.cond)/10.0)*0.55)local eC=D((b.stock or 0)*(b.unitCost or 2)*0.8)return q(0,(b.cash or 0)+eC+dE)
end
function f.closeAndSellFirm(ba)local b=f.firms[ba];local d=a.person
if not b or not d then return false end
local aD=f.liquidationValue(b)return o.tx(function()d.cash=d.cash+aD
if a.Under and a.Under.bookie and a.Under.bookie.cid==b.cid and b.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(c(false,'Business Sold'),c(false,'Sold '..b.name..' (+$'..aD..').'))end
table.remove(f.firms,ba)f.selIdx=R(f.selIdx,1,q(1,#f.firms))
return true,aD
end)end
function f.transferCash(b,aC)local d=a.person
if not b or not d or aC==0 then return false end
if aC>0 and d.cash<aC then return false,c(false,'Not enough personal cash')end
if aC<0 and b.cash<(-aC)then return false,c(false,'Not enough firm cash')end
return o.tx(function()d.cash=d.cash-aC
b.cash=b.cash+aC
return true
end)end
function f.buyBatch(b,b1)
if not b or b.cond<=0 or b1<=0 then return false end
local aO=(b.supplyMode or 0)==0 and b.unitCost or select(1,f.effectiveSupplyCosts(b))local H=D(b1*aO)if b.cash<H then return false,c(false,'Firm cash needed: ')..a.dollars(H)end
return o.tx(function()b.cash=b.cash-H
b.unitCost=aO
b.stock=(b.stock or 0)+b1
return true
end)end
function f.payFrom(b,V)local d=a.person
local E=R(b.cash,0,V);b.cash=b.cash-E;V=V-E
local r=R(d.cash,0,V);d.cash=d.cash-r;V=V-r
b.cash=b.cash-V
end
local bw
local function d2(b,s)if a.jailed and a.jailed()then return false end
if f.pendingEvent or b.illegal or f.retail(b)or b.conserved then return false end
local d4=(b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][9]or 1.0
local by=D(14*d4*(ay(b)and a.Plant.stats(b).calm or 1))if a.rollHero(100)>by then return false end
local ad=a.rollHero(3)f.pendingEvent=bw(b,ad)f.pendingEvent.kind=ad
if s then s.stopReason=f.pendingEvent.title end
return true
end
bw=function(b,ad)local M=f.size(b)local d=a.person
if ad==1 then
return{firmId=b.id,title=c(false,'Factory Emergency · Machine Injury!'),desc=c(false,
'At "'..b.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),opts={{c(false,'Pay clinic, family aid & safety guards (-$'.. 85*M..')'),function()
o.tx(function()f.payFrom(b,85*M)b.lastEvent=c(false,'Paid medical care & safety guards')a.log(c(false,'Emergency'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c(false,'Blame the worker (-$'.. 15*M..', inspection & court risk!)'),function()
o.tx(function()f.payFrom(b,15*M);b.cond=q(1,b.cond-1)b.lastEvent=c(false,'Workers angry over injury handling!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(b.cid,c(false,'Workplace safety violation'),180*M,14,4)
end
a.log(c(false,'Scandal'),b.name..c(false,': a complaint to the inspectors after the injury!'))f.pendingEvent=nil
end)end},}}elseif ad==2 then
return{firmId=b.id,title=c(false,'Emergency · Workshop Fire!'),
desc=c(false,'Wiring caught fire near the raw material bay at "'..b.name..'"!'),opts={{c(false,'Pay fire & electrical crew (-$'.. 70*M..', save stock)'),function()
o.tx(function()f.payFrom(b,70*M)b.lastEvent=c(false,'Fire contained, stock saved (-$'.. 70*M..')')a.log(c(false,'Fire'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c(false,'Fight fire ourselves ($0 · lose stock & -3 cond)'),function()
o.tx(function()b.stock=0;b.cond=q(1,b.cond-3)b.lastEvent=c(false,'Raw stock burned, machines damaged (-3)!')a.log(c(false,'Fire'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}else
return{firmId=b.id,title=c(false,'Labor Dispute · Strike Threat'),desc=c(false,'Workers at "'..b.name..'" demand a $'.. 40*M..' bonus this week or threaten a walkout:'),
opts={{c(false,'Pay crew bonus (-$'.. 40*M..', output +20%)'),function()o.tx(function()f.payFrom(b,40*M);b.boost=1
b.lastEvent=c(false,'Bonus paid — crew boosted output!')
f.pendingEvent=nil
end)end},{c(false,'Refuse demands (1-week strike shutdown!)'),function()o.tx(function()b.idle=1
b.lastEvent=c(false,'The shop will stand idle for a week!')
a.log(c(false,'Strike'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}end
end
function f.bankrupt(b,s)b.cond=0;b.stock=0;b.conserved=true
b.lastEvent=c(false,'"'..b.name..'" went bankrupt.')a.log(c(false,'Bankrupt'),b.lastEvent)
if s then s.stopReason=b.lastEvent end
end
function f.reopen(b)return 30*f.size(b)end
function f.setConserved(b,ef)local d=a.person
if ef then return o.tx(function()b.conserved=true;b.rest=0;b.lastEvent=c(false,'Mothballed: no costs.');return true end)end
if b.cond<2 then return false,c(false,'Repair first: the equipment is wrecked.')end
local g=f.reopen(b)if d.cash<g then return false,c(false,'You need ')..a.dollars(g)..'.'end
return o.tx(function()d.cash=d.cash-g;b.conserved=false;b.lastEvent=c(false,'Open again.');return true end)
end
function f.repairCost(b)return q(8,D((K[b.fmt]or K[1])[4]*0.05))end
function f.repair(b)local d,g=a.person,f.repairCost(b)if b.cond>=10 then return false,c(false,'The equipment is fine.')end
if d.cash+q(0,b.cash)<g then return false,c(false,'You need ')..a.dollars(g)end
return o.tx(function()f.payFrom(b,g);b.cond=z(10,b.cond+2);return true end)end
function f.stepFirmWeek(b,S,s)if not b or b.cond<=0 then return 0 end
local k=l.Cities()[b.cid]if not k or k.ghost or b.conserved then
b.rest=(b.rest or 0)+1
if b.rest%4==0 or not k or k.ghost then b.cond=q(0,b.cond-1)end
b.lastSales=0;b.lastProfit=0
return 0
end
local dR=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local dQ=l.C(a.hero)~=k.country
if(dR or dQ)and not b.hasManager then
local aj=b.rent+b.upkeep+(b.workers or 0)*f.workerWeeklyWage(b)b.cash=b.cash-aj
b.lastSales=0;b.lastProfit=-aj
b.lastEvent=c(false,'Nobody in charge: costs -$')..aj
if s then s.bizProfit=(s.bizProfit or 0)-aj end
if b.cash<-f.debtLimit(b)then f.bankrupt(b,s)end
return b.lastProfit
end
local p=K[b.fmt]or K[1]
local aa=f.optimalStaff(b)local cS=p[6]local B=S==nil and ay(b)and a.Plant.stats(b)or nil
local bU=B and B.cap or aa*cS
local cG=(not b.hasManager and l.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local a9=z(aa,(b.workers or 0)-(S==nil and a.Works and a.Works.away(b)or 0)+cG)if S~=nil and a9==0 then a9=aa end
local aW=B and C(bU*a9/aa)or a9*cS
local be=1.0
if B then
local d7=(b.hasManager and({2,3,12})[b.mgrTier]or 1)+B.order
if B.teams>d7 then be=0.62 end
elseif S==nil and(b.level or 1)>=2 and not b.illegal then
local d1=(b.hasManager and b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][8]or 1
if(b.level or 1)>d1 then
be=0.62
end
end
local ap,aI=b.unitCost,b.delivery
if S==nil then
ap,aI=f.effectiveSupplyCosts(b)if B then aI=C(aI*B.del)end
if a.Town and a.Town.store(b)then aI=C(aI/2)end
if b.illegal then
local eu=f.raidRiskPct(b)if a.rollHero(100)<=eu then
local cN=q(0,b.cash)b.cash=0;b.stock=0;b.cond=q(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-cN
b.lastEvent=c(false,'POLICE RAID! Seized $'..cN..'!')
a.log(c(false,'Raid'),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c(false,'Illegal enterprise'),90+(b.level or 1)*30,21,3)end
if s then s.stopReason=b.lastEvent end
return b.lastProfit
end
end
if b.hasManager and b.stock<aW and b.cash>=ap*5 then
local b_=z(aW-b.stock,C((b.cash*0.72)/ap))if b_>0 then
b.cash=b.cash-D(b_*ap)b.unitCost=ap
b.stock=b.stock+b_
end
end
if cG==1 and a.person and b.stock<aW*0.5 then
local Z=z(aW,C(q(0,b.cash+25)*0.8/q(1,ap)))
if Z>0 then b.cash=b.cash-D(Z*ap);b.unitCost=ap;b.stock=b.stock+Z end
end
d2(b,s)end
local dD=C(bU*(b.cond/10.0))local es=(b.fmt>=4 and not b.illegal and not(B and B.power)and((k.power or 70)<40 or a.Works and a.Works.lacks(b.cid,15)))and 0.5 or 1.0
local bd=C(z(b.stock,z(dD,aW))*es*be)local ax=1.0
if S==nil then
if(b.idle or 0)>0 then b.idle=b.idle-1;bd=0 end
if(b.boost or 0)>0 then b.boost=b.boost-1;ax=1.2 end
if a.Events and a.Events.bizMult then ax=ax*a.Events.bizMult(b)end
if B then bd=C(z(bd*B.work,b.stock))end
if b.illegal or f.retail(b)then ax=ax*a.Ward.trade(b)end
if b.deal then ax=ax*b.deal.m;b.deal.w=b.deal.w-1;if b.deal.w<=0 then b.deal=nil end end
b.wear=(b.wear or 0)+(B and B.wear or 1)if b.wear>=13 then b.wear=0;b.cond=q(1,b.cond-1)end
end
local dW=S~=nil and 0 or B and B.val or(((b.level or 1)-1)*2)local bj=b.priceMode or 2
local ey=S~=nil and b.sellPrice or((bj==1 and q(ap+0.5,p[8]*0.9)or bj==3 and p[8]*1.2 or p[8])+dW)local ep=bj==1 and 1.28 or bj==3 and 0.74 or 1.0
local d5=(b.hasManager and b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][7]or 1.0
local cD=1.0
if S==nil then
local dZ=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local eF=dZ>14 and 0.82 or 1.0
local cE=a.rollHero(100)cD=(cE<=20 and 0.50 or cE>=82 and 1.25 or 1.0)*eF
end
local c5=S or C((B and B.dem or bU)*cD*ep*d5*ax)local aM=z(bd,q(0,c5))local cj=D(aM*b.unitCost)
b.stock=b.stock-aM
local a2=D(aM*ey)local bp=f.workerWeeklyWage(b)local bR=(b.workers or 0)*bp+(b.hasManager and(b.mgrPay or 30)or 0)local eE=b.illegal and 0 or D(a2*(b.taxPct or 5)/100.0)local dq=aM>0 and(S~=nil and b.delivery or aI)or 0
local aV=bR+b.rent+dq+b.upkeep+eE+(B and B.keep or 0)b.lastTax=nil
if S==nil and not b.illegal then
local az,M=a2-cj-aV,f.size(b)local x=D(q(0,az-250*M)*0.25+q(0,az-1000*M)*0.2)if x>0 then aV=aV+x;b.lastTax=x end
end
b.cash=b.cash+a2-aV
b.lastSales=a2
b.lastProfit=a2-cj-aV
if S==nil then
if aM==0 and(b.workers or 0)>0 then
b.lastEvent=c(false,'Idle: 0 raw stock, paid -$ '..bR..' wages!')
elseif(b.workers or 0)>aa then
b.lastEvent=c(false,'Overstaffed by '..((b.workers or 0)-aa)..'!')elseif(b.level or 1)>=2 and be<1.0 then
b.lastEvent=c(false,'Need senior manager for '..b.level..' workshops!')
else
b.lastEvent=c(false,'Sold '..aM..' u · Payroll -$'..bR)end
end
local bF=0
if S==nil and b.autoDiv and b.cash>(b.reserve or f.start(b.fmt))and a.person then
bF=b.cash-(b.reserve or f.start(b.fmt))
b.cash=b.reserve or f.start(b.fmt)a.person.cash=a.person.cash+bF
end
if s then
s.bizProfit=(s.bizProfit or 0)+b.lastProfit
s.bizDivs=(s.bizDivs or 0)+bF
end
if S==nil and b.cash<-f.debtLimit(b)then
f.bankrupt(b,s)end
return b.lastProfit
end
function f.equity(b)return(b.cash or 0)+(b.stock or 0)*(b.unitCost or 0)end
function f.getOwnedOverride(j,F,aN)for u,b in ipairs(f.firms)do
if b.cid==j and b.acqK==F and b.acqU==aN and b.cond>0 then
return{annualSales=(b.lastSales or 0)*312,condition=b.cond}
end
end
return nil
end
function f.getNewFirmsCityDelta(j,di)local bJ,bK=0,0
for u,b in ipairs(f.firms)do
if b.cid==j and b.acqK==0 and not b.illegal and not b.conserved and b.cond>0 then
local ce=(b.lastSales or 0)*312
bJ=bJ+ce
bK=bK+C(ce*(di or 5)/100)end
end
return bJ,bK
end
local function aF(dG)return function()local v,m=dG();a.err=not v and m or nil end end
local function dz()local j=l.S(a.hero);local k=l.city(a.hero);local d=a.person
if j and k and k.ghost then j=nil end
a.header(c(false,'My business'),c(false,'Wallet ')..a.dollars(d.cash))a.tabs({c(false,'Mine'),c(false,'Open new'),c(false,'Shadow')})if a.filter==1 then
if#f.firms==0 then
a.wrap(c(false,
'You own nothing yet. A market stall for $350 feeds one person and needs no workers. See "Open new".'),216,444,26)else
f.selIdx=R(f.selIdx,1,#f.firms)local b=f.firms[f.selIdx]local aO=f.effectiveSupplyCosts(b)local aa=f.optimalStaff(b)
local bp=f.workerWeeklyWage(b)local ej=(b.workers or 0)*bp+(b.hasManager and(b.mgrPay or 0)or 0)local dL=l.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#f.firms>1 and 330 or 444,20)if#f.firms>1 then
a.btn(358,210,106,40,f.selIdx..' / '..#f.firms..' ›',function()f.selIdx=(f.selIdx%#f.firms)+1 end)
end
a.text(16,240,l.title(dL)..' · '..f.activeProductsLine(b),336,17)a.text(16,264,c(false,'Cash ')..a.dollars(b.cash)..c(false,' · raw ')..b.stock..c(false,' · last week ')..a.dollars(b.lastProfit),444,18)a.text(16,290,c(false,'Workers ')..(b.workers or 0)..c(false,' of ')..aa..(a.Works.away(b)>0 and c(false,' (on site ')..a.Works.away(b)..')'or'')..c(false,' · wages ')..a.dollars(ej)..c(false,' · gear ')..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c(false,'Closed, not working.')or b.lastEvent~=''and b.lastEvent or c(false,'Results come on Monday.'),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c(false,'Reopen · ')..a.dollars(f.reopen(b)),aF(function()return f.setConserved(b,false)end))
a.btn(8,436,464,60,c(false,'Repair · ')..a.dollars(f.repairCost(b)),aF(function()return f.repair(b)end))a.btn(8,504,464,60,c(false,'Cash and sale'),a.go('biz_cash'))elseif b.cond>0 then
local aE=aa>=100 and 20 or aa>=20 and 5 or 1
a.btn(8,366,228,54,aE>1 and c(false,'Fire: ')..aE or c(false,'Fire a worker'),function()if(b.workers or 0)>0 then o.tx(function()b.workers=q(0,b.workers-aE)end)end
end)a.btn(244,366,228,54,(aE>1 and c(false,'Hire: ')..aE or c(false,'Hire'))..' · '..a.dollars(bp*aE)..c(false,'/wk'),function()
if(b.workers or 0)>=aa then a.err=c(false,'No more places: an extra worker would be paid for nothing.');return end
o.tx(function()b.workers=z(aa,(b.workers or 0)+aE)end)end)local cy=f.weekNeed(b)-(b.stock or 0)
local Z=cy>0 and q(5,z(cy,C(q(0,b.cash-1)/aO)))or 0
a.btn(8,428,228,54,Z>0 and c(false,'Raw: ')..Z..' · '..a.dollars(D(Z*aO))or c(false,'Raw stock for a week'),aF(function()if Z<=0 then return true end;return f.buyBatch(b,Z)end))
a.btn(244,428,228,54,b.illegal and c(false,'Raid risk ')..f.raidRiskPct(b)..'% ›'or(b.supplyMode==1 and c(false,'Raw: local')or b.supplyMode==2 and c(false,'Raw: imported')or c(false,'Raw: wholesale'))..(b.illegal and''or' $'..aO),function()
if b.illegal then a.Ward.risk(b)else o.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,490,228,54,(a.ru and cY or cX)[b.priceMode or 2],function()o.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)
a.btn(244,490,228,54,b.hasManager and b.mgrName or c(false,'Hire a manager'),a.go('biz_mgr'))a.btn(8,552,228,54,c(false,'Repair · ')..a.dollars(f.repairCost(b)),aF(function()return f.repair(b)end))a.btn(244,552,228,54,c(false,'Cash and sale'),a.go('biz_cash'))
if ay(b)then
a.btn(8,614,464,58,f.retail(b)and c(false,'The building: departments and counters')or c(false,'The building: workshops and equipment'),function()a.Plant.open(b)end)elseif(b.level or 1)<5 then
local eH=f.upgradeCost(b)local cT=((b.level or 1)<3 and not b.illegal and(c(false,'New shop: ')..f.nextWorkshopProduct(b))or c(false,'Expand capacity'))..' · '..a.dollars(eH)a.btn(8,614,464,58,cT,function()a.confirm(c(false,'Expand?'),cT..c(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),aF(function()return f.upgradeFirm(b)end),c(false,'Expand'))
end)end
a.text(16,684,c(false,'Weekly results are counted on Monday morning.'),448,17)else
a.btn(8,420,464,60,c(false,'Sell what is left · ')..a.dollars(f.liquidationValue(b)),function()f.closeAndSellFirm(f.selIdx)end)
end
end
elseif not j then
a.wrap(c(false,'You need to be in a living settlement.'),216,444,26)elseif a.filter==2 then
local G=f.chosenBranch or 1
local eU=f.branchDef(G)local _=f.scanSupplyChain(j,G)
a.btn(8,206,464,56,c(false,'Branch: ')..f.branchName(G)..'  ›',function()f.chosenBranch=(G%#bq)+1 end)local i=a.wrap(c(false,'Raw: ')..f.rawName(G)..'. '..(_.localOk and(c(false,'Found here (').._.localGood..c(false,'), a quarter cheaper.'))
or _.neighborCid and(c(false,'Bring from ')..l.title(l.Cities()[_.neighborCid])..'.')or c(false,'Imported only, dearer.')),270,444,23,3)+6
for F,y in ipairs({1,2,3,4,9})do
local p=K[y]local bo=f.start(y)local H=p[4]+bo
local cO=(k.d and k.d.pop or 0)<p[5]*18
a.btn(8,i+(F-1)*60,464,54,c(p[2],p[3])..' · '..a.money(H)..(cO and c(false,' · town too small')or'')..(a.Power.needs(y)and(a.Power.granted(j,y,G)and c(false,' · permitted')or c(false,' · permit needed'))or p[12]>0 and(c(false,' · workers ')..p[12])or c(false,' · no workers')),function()
if cO then a.err=c(false,'There are not enough workers and buyers here. You need a bigger town.');return end
if a.Power.needs(y)then a.Power.pick={f=y};a.screen='permit';return end
if d.cash<H then f.credit(H,c(p[2],p[3]),function()return f.openNew(j,y,bo,nil,false,G)end);return end
a.confirm(c(false,'Open: ')..c(p[2],p[3])..'?',f.branchName(G)..', '..l.title(k)..'. '..c(false,'Price ')..a.dollars(H)..c(false,', of which ')..a.dollars(bo)..c(false,' goes into the till for raw stock and the first wages.'),function()
local v,m=f.openNew(j,y,bo,nil,false,G)if v then a.filter=1 else a.err=m end
end,c(false,'Open'))end)end
i=i+5*60
if k.business and k.business[13]and k.business[13].count>0 and i+54<=686 then
a.btn(8,i,464,54,c(false,'Buy the town plant: ')..l.product(k,1),function()
local cL=a.Town.plan(j);for y=1,cL.n do local a0=cL[y];if a0.t=='obj'and a0.k==13 and a0.u==1 then a.Owner.go(j,y);return end end
a.err=c(false,'The plant is already sold.')end)end
else
local i=a.wrap(c(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for ba,T in ipairs({6,7,8})do
local p=K[T]a.btn(8,i+(ba-1)*70,464,62,c(p[2],p[3])..' · '..a.dollars(p[4]+f.start(T)),function()
if T==6 and a.Under and a.Under.bookie then a.err=c(false,'You already have an office.');return end
a.Ward.choose(T)end)end
end
a.bottom(a.go(j and'place'or'hero'))end
function f.credit(H,bY,bx)local d=a.person
local ae,cC,an=a.EduLaw.finance(H)
if H<3000 or not ae or d.cash<ae then
a.err=c(false,'You are short of ')..a.dollars(H-d.cash)..'.'..(H>=3000 and(ae and c(false,' On credit you need ')..a.dollars(ae)..c(false,' of your own.')or' '..cC)or'');return
end
a.confirm(c(false,'Buy on credit?'),bY..'. '..c(false,'Your own ')..a.money(ae)..c(false,', the bank lends ')..a.money(cC)..c(false,' at 8% a year, payment ')..a.dollars(an)..c(false,' a week. After four missed payments the bank sells the business.'),function()
o.tx(function()local v,m=a.EduLaw.buyOnCredit(H,bx)if v then a.filter=1;a.navFilter=true;a.screen='business'else a.err=m;return false end
return true
end)end,c(false,'Take it'))end
local function dy()local b=f.firms[f.selIdx]
if not b then a.screen='business';return end
a.header(c(false,'Manager'),b.name)local i=a.wrap(c(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local en={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local em={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for y,g in ipairs(f.listManagerCandidates(b.cid,b))do
local aP=b.hasManager and b.mgrTier==g.tier
a.card(8,i,464,112)a.bold(16,i+8,g.name,320,20)a.text(16,i+36,g.role..' · $'..g.salary..c(false,'/wk'),320,17)a.wrap((a.ru and en or em)[y],i+62,444,20,2)
if aP then a.text(340,i+16,c(false,'hired'),120,18,true)else a.btn(340,i+8,124,46,c(false,'Hire'),function()f.hireManager(b,g);a.screen='business'end)end
i=i+120
end
if b.hasManager then
a.btn(8,i+4,464,58,c(false,'Dismiss the manager'),function()f.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
local function dw()local b=f.firms[f.selIdx];local d=a.person
if not b or not d then a.screen='business';return end
a.header(c(false,'Firm cash'),b.name)a.bold(16,74,c(false,'Firm ')..a.dollars(b.cash)..c(false,'   you ')..a.dollars(d.cash),448,22)
a.text(16,112,c(false,'Put into the firm'),448,18)a.text(16,206,c(false,'Take for yourself'),448,18)local ac=f.size(b)>=40 and 100 or f.size(b)>=10 and 20 or 1
for y,E in ipairs({50*ac,250*ac,1000*ac})do
local t=8+(y-1)*158
a.btn(t,136,148,56,'+'..a.Purse.short(E),aF(function()return f.transferCash(b,E)end))
a.btn(t,230,148,56,'-'..a.Purse.short(E),aF(function()return f.transferCash(b,-E)end))end
local b6=q(0,(b.cash or 0)-(b.reserve or f.start(b.fmt)))a.btn(8,296,464,58,c(false,'Take all above the reserve · ')..a.dollars(b6),function()
if b6>0 then f.transferCash(b,-b6)else a.err=c(false,'Nothing above the reserve.')end
end)a.btn(8,362,228,58,c(false,'Reserve: ')..a.Purse.short(b.reserve or f.start(b.fmt))..'  ›',function()local U=b.reserve or f.start(b.fmt)
local x=f.start(b.fmt)o.tx(function()b.reserve=U<x and x or U<x*2 and x*2 or U<x*4 and x*4 or U<x*8 and x*8 or D(x/2)end)end)a.btn(244,362,228,58,c(false,'Weekly payout: ')..(b.autoDiv and c(false,'on')or c(false,'off')),function()o.tx(function()b.autoDiv=not b.autoDiv end)
end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c(false,'Mothball (no costs, no profit)'),function()f.setConserved(b,true)end)end
local cB=f.liquidationValue(b)a.btn(8,506,464,62,c(false,'Sell the business · ')..a.dollars(cB),function()
a.confirm(c(false,'Sell the business?'),b.name..'. '..c(false,'You will get ')..a.dollars(cB)..c(false,' including the cash. This cannot be undone.'),function()f.closeAndSellFirm(f.selIdx);a.screen='business'
end,c(false,'Sell'))end)a.bottom(a.go('business'))end
local function dx()local ar=f.pendingEvent
if not ar then a.screen=#f.firms>0 and'business'or'place';return end
a.header(ar.title)local i=a.wrap(ar.desc,80,444,26)for y,cF in ipairs(ar.opts)do
a.btn(8,q(230,i+22)+(y-1)*84,464,74,cF[1],function()cF[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
end)end
end
function f.grow(b)local p,M=K[b.fmt]or K[1],f.size(b)
b.unitCost,b.sellPrice,b.delivery,b.upkeep=p[7],p[8],p[10],p[11]if b.rent>0 then b.rent=p[9]end
b.workers,b.stock,b.cash,b.mgrPay=b.workers*M,b.stock*M,b.cash*M,D((b.mgrPay or 0)*M^0.6)b.lastSales,b.lastProfit,b.reserve=b.lastSales*M,b.lastProfit*M,f.start(b.fmt)
end
function f.pack()local A={}for u,b in ipairs(f.firms)do
A[#A+1]=table.concat({b.id,b.cid,b.fmt,aq(b.name),b.cash,b.stock,b.unitCost,b.sellPrice,b.rent,b.delivery,b.upkeep,b.taxPct,b.workers,b.hasManager and 1 or 0,b.conserved and 1 or 0,b.cond,b.acqK,b.acqU,b.lastSales,b.lastProfit,
b.level or 1,b.illegal and 1 or 0,b.prof or 1,b.priceMode or 2,b.supplyMode or 1,b.mgrTier or 0,aq(b.mgrName or''),b.mgrPay or 0,b.autoDiv and 1 or 0,b.reserve or f.start(b.fmt)},':')end
return f.nextId..'|'..table.concat(A,';')end
function f.unpack(ag)f.firms,f.nextId,f.pendingEvent={},1,nil
if not ag or ag==''then return end
local eb,dK=ag:match('^(%d+)|(.*)$')f.nextId=tonumber(eb)or 1
for av in(dK or''):gmatch('[^;]+')do
local d={}for t in(av..':'):gmatch('([^:]*):')do d[#d+1]=t end
if#d>=20 then
f.firms[#f.firms+1]={id=tonumber(d[1]),cid=tonumber(d[2]),fmt=tonumber(d[3]),name=aw(d[4]),
cash=tonumber(d[5]),stock=tonumber(d[6]),unitCost=tonumber(d[7]),sellPrice=tonumber(d[8]),rent=tonumber(d[9]),delivery=tonumber(d[10]),upkeep=tonumber(d[11]),taxPct=tonumber(d[12]),workers=tonumber(d[13]),hasManager=d[14]=='1',conserved=d[15]=='1',
cond=tonumber(d[16]),acqK=tonumber(d[17]),acqU=tonumber(d[18]),lastSales=tonumber(d[19]),lastProfit=tonumber(d[20]),level=tonumber(d[21])or 1,illegal=d[22]=='1',prof=tonumber(d[23])or 1,priceMode=tonumber(d[24])or 2,supplyMode=tonumber(d[25])or 1,
mgrTier=tonumber(d[26])or 0,mgrName=aw(d[27]or''),mgrPay=tonumber(d[28])or 0,autoDiv=d[29]=='1',reserve=tonumber(d[30]),lastEvent='',}end
end
end
a.Biz=f
o.reg('business',{hasFirmIn=f.hasFirmIn,stepFirmWeek=f.stepFirmWeek,upgradeFirm=f.upgradeFirm,
scanSupplyChain=f.scanSupplyChain,getOwnedOverride=f.getOwnedOverride,getNewFirmsCityDelta=f.getNewFirmsCityDelta,week_end=function(u,s)for u,b in ipairs(f.firms)do f.stepFirmWeek(b,nil,s)end
end,extra=function()local cp={}for u,b in ipairs(f.firms)do cp[b.id]={b=b.boost,i=b.idle,r=b.rest,w=b.wear,e=b.lastEvent}end
local ar=f.pendingEvent
return{z=1,f=cp,ek=ar and ar.kind,ef=ar and ar.firmId,sel=f.selIdx}end,setExtra=function(t)f.selIdx=t.sel or 1
for u,b in ipairs(f.firms)do
if not t.z then f.grow(b)end
local E=t.f and t.f[b.id]if E then b.boost,b.idle,b.rest,b.wear,b.lastEvent=E.b,E.i,E.r,E.w,E.e or''end
if t.ek and b.id==t.ef then f.pendingEvent=bw(b,t.ek);f.pendingEvent.kind=t.ek end
end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(W)if#f.firms>0 then
local b=f.firms[1]W[#W+1]={b.name..': '..c(false,'cash ')..a.dollars(b.cash)..' ('..(b.lastProfit>=0 and'+'or'')..a.dollars(b.lastProfit)..c(false,' a week)'),
function()a.open('business',1)end}end
end,screens={business=dz,biz_mgr=dy,biz_cash=dw,biz_event=dx,},})
end
do
local a=o.V
local C,z,q,D,R=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,aq,aw,b3=a.L,a.esc,a.unesc,a.roll
local l,ah,Y,Q=a.World,a.Civic,a.Know,a.Hero
local c_={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local cZ={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local e={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function e.rankTitle()return(a.ru and c_ or cZ)[e.rank or 0]end
function e.placeBet(j,bm,ee,d0)local d=a.person
if not d or bm<=0 or d.cash<bm then return false,c(false,'Not enough cash')end
if(a.elapsed or 0)<(e.selfBanUntil or 0)then
return false,c(false,'Voluntary self-exclusion active')end
if e.bookie and e.bookie.cid==j then
return false,c(false,'Bookmaker cannot bet in own shop')
end
return o.tx(function()d.cash=d.cash-bm
for F=#e.bets,1,-1 do if e.bets[F].status~='open'then table.remove(e.bets,F)end end
e.betSeq=(e.betSeq or 0)+1
local L=e.betSeq
local r={id=L,cid=j,stake=bm,odds10=ee or 24,matchDay=d0 or((a.elapsed or 0)+(6-z(5,a.weekday()))),
status='open',}e.bets[#e.bets+1]=r
return true,r
end)end
function e.settleBet(r,dJ)local d=a.person
if not r or r.status~='open'or not d then return false end
return o.tx(function()local aL=dJ
if not aL then
local U=a.rollHero(100)
aL=U<=6 and'cancel'or U<=42 and'win'or'loss'end
if aL=='cancel'then
d.cash=d.cash+r.stake
r.status='cancelled'e.lastBetMsg=c(false,'Match rained out — $'..r.stake..' stake refunded.')elseif aL=='win'then
local aD=D(r.stake*r.odds10/10.0)d.cash=d.cash+aD
e.betNet4w=(e.betNet4w or 0)+(aD-r.stake)r.status='won'e.lastBetMsg=c(false,'WIN 2:1! Payout +$'..aD..'!')
else
e.betNet4w=(e.betNet4w or 0)-r.stake
r.status='lost'e.lastBetMsg=c(false,'LOSS 0:2! Lost stake -$'..r.stake..'.')end
return true,r.status
end)end
function e.openBookie(j,aY,dc)
local d=a.person
local a8=dc or 60
if a.Biz and a.Biz.openNew then
local v,b=a.Biz.openNew(j,6,a8,aY and c(false,'Licensed Bookie')or c(false,'Shadow Bookie'),aY)if not v then return false,b end
e.bookie={cid=j,licensed=aY and true or false,cash=a8,reserved=0,firmId=b.id}
return true
end
local ak=(aY and 60 or 15)+a8
if not d or d.cash<ak then return false,c(false,'Need ')..a.dollars(ak)end
return o.tx(function()d.cash=d.cash-ak
e.bookie={cid=j,licensed=aY and true or false,cash=a8,reserved=0}return true
end)end
function e.createPrivateLoan(bl,eh,j,am,eM,cJ)local d=a.person
if not d or am<=0 then return false end
local aP=0
for u,g in ipairs(e.contracts)do
if g.status=='active'then
aP=aP+1
if bl=='borrower'and g.role=='borrower'then return false,c(false,'Repay your current private debt first.')end
end
end
if aP>=3 then return false,c(false,'No more than three contracts at once.')end
if bl=='lender'and d.cash<am then return false,c(false,'Not enough cash to lend')end
return o.tx(function()
if bl=='lender'then d.cash=d.cash-am else d.cash=d.cash+am end
local L=e.nextCid;e.nextCid=e.nextCid+1
local g={id=L,role=bl,party=eh,cid=j,principal=am,interestAcc=0,wkFee=eM,dueDay=(a.elapsed or 0)+7,
partyCash=cJ~=nil and cJ or am,status='active',}e.contracts[#e.contracts+1]=g
return true,g
end)end
function e.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function e.applyContractPayment(g,af)local d=a.person
if not g or g.status~='active'or af<=0 then return false end
if g.role=='lender'then
af=z(af,g.partyCash or af)if af<=0 then return false,c(false,'Debtor has $0')end
elseif d.cash<af then
return false,c(false,'Not enough cash')end
return o.tx(function()g.late=0
if g.role=='lender'then
g.partyCash=q(0,(g.partyCash or 0)-af)d.cash=d.cash+af
else
d.cash=d.cash-af
end
local cx=z(g.interestAcc or 0,af)
g.interestAcc=(g.interestAcc or 0)-cx
local er=af-cx
g.principal=q(0,g.principal-er)if g.principal==0 and g.interestAcc==0 then g.status='closed'end
return true,g.principal
end)end
function e.resolveOverdue(g,a7)local d=a.person;if not g or g.status~='active'then return false end
return o.tx(function()if a7=='forgive'then
g.principal=0;g.interestAcc=0;g.status='closed'Y.addContact(g.party,c(false,'debtor'),g.cid,12)elseif a7=='negotiate'then
g.dueDay=(a.elapsed or 0)+7
local cI=z(g.partyCash or 0,C((g.principal+g.interestAcc)*0.35))
if cI>0 then e.applyContractPayment(g,cI)end
elseif a7=='court'then
if d.cash<10 then a.err=c(false,'The court fee is $10.')end
if d.cash>=10 then
d.cash=d.cash-10
local aS=z(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
end
elseif a7=='intimidate'then
local aS=z(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
Y.addContact(g.party,c(false,'debtor'),g.cid,-35)local k=l.Cities()[g.cid]local c2=(a.EduLaw and a.EduLaw.arrestChance(k,15))or 35
if a.rollHero(100)<=c2 and a.EduLaw then
a.EduLaw.openCase(g.cid,c(false,'Extortion'),45,14,3)end
end
return true
end)end
function e.orgCitiesInCountry(aB)local O={}for j,g in ipairs(l.Cities())do
if not g.ghost and g.country==aB and g.class>=2 then O[#O+1]=j end
end
if#O==0 then
for j,g in ipairs(l.Cities())do if not g.ghost and g.country==aB then O[#O+1]=j end end
end
return O
end
function e.joinOrganization(j)if e.rank>0 then return false end
return o.tx(function()e.rank=1;e.orgCid=j;e.endorsements=0
return true
end)end
e.NEED={2,5,9}function e.canPromote()local a_=e.NEED[e.rank]if not a_ then return false,c(false,'No higher rank.')end
if e.endorsements<a_ then return false,c(false,'Missions needed: ')..a_..c(false,', done ')..e.endorsements end
return true
end
function e.promoteRank(b9,eG)local j=e.orgCid>0 and e.orgCid or l.S(a.hero)or 1
local k=l.Cities()[j]local bA=eG or#e.orgCitiesInCountry(k and k.country or 1)return o.tx(function()
if e.rank==1 and e.endorsements>=2 then
e.rank=2;e.orgTreasury=120;return true
elseif e.rank==2 then
e.rank=3;e.orgTreasury=e.orgTreasury+250;return true
elseif e.rank==3 then
if bA<2 then return false,c(false,'Single-city org: max rank is City Boss')end
local eI=b9 or bA
if eI*2>bA then
e.rank=4;e.orgTreasury=e.orgTreasury+600;e.lastVoteWeek=C((a.elapsed or 0)/7)return true
end
return false,c(false,'Need majority of active city organizations')
end
return false
end)end
function e.runUnionVote(b9,eJ)if e.rank<4 then return false end
return o.tx(function()if b9>=eJ then
return true,'kept'else
e.orgTreasury=0
e.rank=3
return true,'transferred'end
end)end
function e.removeDeadNpc(b0)
e.deadNpcs[b0]=true;if a.Owner then a.Owner.bury(b0)end
for y=#Y.contacts,1,-1 do
if Y.contacts[y].name==b0 then table.remove(Y.contacts,y)end
end
end
function e.startMission(j)if e.mission and e.mission.stage~='done'then return false end
e.lastMissionDay=a.elapsed or 0
local bh=ah.mayor({originId=j*19+3})if e.deadNpcs[bh]then bh=bh..' II'end
return o.tx(function()e.mission={id=(a.txSeq or 0)+1,cid=j,targetNpc=bh,reward=55+e.rank*15,stage='conflict',outcome='',
}return true,e.mission
end)end
function e.resolveMission(ai,bE)local m=e.mission;local d=a.person
if not m or m.stage=='done'or not d then return false end
if ai=='ask_kill'then
return o.tx(function()m.stage='confirm_kill';return true end)
elseif ai=='cancel_kill'then
return o.tx(function()m.stage='conflict';return true end)end
return o.tx(function()local k=l.Cities()[m.cid]local U=bE or a.rollHero(100)local ca=bE and 0 or Q.craftLevel(d,24)if ai=='abort'then
m.stage='done';m.outcome='aborted'if e.rank>0 then e.endorsements=q(0,e.endorsements-1)end
elseif ai=='negotiate'then
if U<=60 then
d.cash=d.cash+C(m.reward*0.5)m.stage='done';m.outcome='negotiated'else
m.outcome='talks_failed'return true,m.outcome
end
elseif ai=='nonlethal'then
if U<=15-C(ca/8)then
d.health=0;d.alive=false;d.deathCause='violence'm.stage='done';m.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,m.outcome
else
d.cash=d.cash+m.reward
d.health=q(5,d.health-12)
e.endorsements=(e.endorsements or 0)+1
m.stage='done';m.outcome='completed_nonlethal'end
elseif ai=='confirm_kill'and m.stage=='confirm_kill'then
if U<=18-C(ca/8)then
d.health=0;d.alive=false;d.deathCause='violence'm.stage='done';m.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,m.outcome
else
e.removeDeadNpc(m.targetNpc)d.cash=d.cash+m.reward
d.stress=R((d.stress or 0)+25,0,100)e.endorsements=(e.endorsements or 0)+1
m.stage='done';m.outcome='target_killed'
end
else
return false
end
if m.stage=='done'and ai~='abort'and d.alive then
local c3=(a.EduLaw and a.EduLaw.arrestChance(k,ai=='confirm_kill'and 32 or 16))or 30
local c1=bE or b3(m.id*37,(a.elapsed or 0)+707,100)if c1<=q(6,c3-C(ca/5))and a.EduLaw then
a.EduLaw.openCase(m.cid,ai=='confirm_kill'and c(false,'Violent felony')or c(false,'Assault & raid'),120,ai=='confirm_kill'and 60 or 21,3)m.outcome=m.outcome..'+arrested'end
end
return true,m.outcome
end)end
local function eB(d,s)
for u,r in ipairs(e.bets)do
if r.status=='open'and(a.elapsed or 0)>=r.matchDay then e.settleBet(r)end
end
e.betNet4w=C((e.betNet4w or 0)*0.75)for u,g in ipairs(e.contracts)do
if g.status=='active'then
e.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+a.rollHero(10)local a1=z(g.partyCash,12,g.principal+g.interestAcc)if a1>0 and a.rollHero(100)<=75 then
e.applyContractPayment(g,a1)if s then s.earned=(s.earned or 0)+a1 end
end
elseif(a.elapsed or 0)>=g.dueDay then
local aj=z(g.principal+g.interestAcc,q(10,C((g.principal+g.interestAcc)*0.25)))g.dueDay=(a.elapsed or 0)+7
if d.cash>=aj then e.applyContractPayment(g,aj)else
g.late=(g.late or 0)+1
d.stress=R((d.stress or 0)+10,0,100)local P
if g.late>=3 and a.rollHero(100)<=60 then
d.health=q(5,d.health-18);g.interestAcc=g.interestAcc+6
P=c(false,'The lenders came in person: you were beaten and $6 was added.')else
P=c(false,'Private debt is overdue: $')..aj..c(false,' due, no money.')
end
a.log(c(false,'Debt'),P)if s then s.stopReason=P end
end
end
end
end
for F=#e.contracts,1,-1 do if e.contracts[F].status~='active'then table.remove(e.contracts,F)end end
if e.rank>=2 and d.alive then
local as=e.rank==2 and 12 or e.rank==3 and 30 or 70
d.cash=d.cash+as;e.orgTreasury=e.orgTreasury+as
if s then s.earned=(s.earned or 0)+as end
local an=C((a.elapsed or 0)/7)if e.rank==4 and an-(e.lastVoteWeek or 0)>=(o.cfg.mafiaTermWeeks or 13)then
e.lastVoteWeek=an
local k=l.Cities()[e.orgCid]
local x=q(2,#e.orgCitiesInCountry(k and k.country or 1))local bk=0
for u=1,x do if a.rollHero(100)<=52+z(20,e.endorsements)then bk=bk+1 end end
local u,aL=e.runUnionVote(bk,x-bk)local P=aL=='kept'and c(false,'The union confirmed you as country boss.')or c(false,'The union chose another boss. The treasury went to the successor.')
a.log(c(false,'Union'),P)if s then s.stopReason=P end
end
end
end
local function dB()local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if j and k and k.ghost then j=nil end
a.header(c(false,'Club and underworld'))a.tabs({c(false,'Betting'),c(false,'Loans'),c(false,'Syndicate')})
if a.filter==1 then
local aG=a.EduLaw and a.EduLaw.countryLaw(l.C(a.hero))local bs=(a.elapsed or 0)<e.selfBanUntil
a.text(16,210,c(false,'Recent weeks: ')..a.dollars(e.betNet4w)..(bs and(c(false,' · ban ')..(e.selfBanUntil-a.elapsed)..c(false,' d'))or''),448,18)
local i=240
if e.lastBetMsg then i=a.wrap(e.lastBetMsg,i,444,24,2)+8 end
if j then
if not bs then
for u,B in ipairs({5,20})do
a.btn(B==5 and 8 or 244,i,228,60,c(false,'Bet $')..B,function()if not a.Week.spend(30)then return end
local v,r=e.placeBet(j,B,24)
if not v then a.err=r else e.settleBet(r)end
end)end
a.text(16,i+66,c(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)i=i+94
end
a.btn(8,i,464,58,c(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if e.lastEveningDay==a.elapsed then a.err=c(false,'You already worked there today.');return end
if d.energy<15 then a.err=c(false,'You need at least 15 energy.');return end
if a.Week.spend(180)then
e.lastEveningDay=a.elapsed
d.cash=d.cash+7;d.energy=d.energy-9
e.lastBetMsg=c(false,'Evening at the counter: +$7.')end
end)i=i+66
local c9=e.bookie
if not c9 then
a.btn(8,i,464,58,c(false,'Open your own office · $220'),function()
if not aG or aG.betRule~=0 then a.Ward.choose(6);return end
a.confirm(c(false,'Open a bookmaker office?'),aG and aG.betRule==0 and c(false,'Betting is legal in this country.')or c(false,'This is illegal here: a raid is possible every week.'),function()
local v,m=e.openBookie(j,aG and aG.betRule==0,60)if v then a.open('business',1)else a.err=m end
end,c(false,'Open'))end)else
a.btn(8,i,464,58,c(false,'Manage your office'),function()a.open('business',1)end)end
if not bs then
a.btn(8,i+66,464,54,c(false,'Ban myself from betting for 28 days'),function()o.tx(function()e.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local O={}for u,g in ipairs(e.contracts)do if g.status=='active'then O[#O+1]=g end end
local i=208
if#O==0 then i=a.wrap(c(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),i+4,444,24)+8 end
for u,g in ipairs(O)do
a.card(8,i,464,102)a.bold(16,i+6,g.party..' · '..(g.role=='lender'and c(false,'owes you $')or c(false,'you owe $'))..(g.principal+g.interestAcc),444,19)a.text(16,i+30,c(false,'per week +$')..g.wkFee..(g.role=='borrower'and(c(false,' · due in ')..q(0,g.dueDay-(a.elapsed or 0))..c(false,' d'))or''),444,16)
if g.role=='lender'then
a.btn(14,i+52,110,44,c(false,'Talk'),function()e.resolveOverdue(g,'negotiate')end)a.btn(128,i+52,110,44,c(false,'Court $10'),function()e.resolveOverdue(g,'court')end)a.btn(242,i+52,110,44,c(false,'Forgive'),function()e.resolveOverdue(g,'forgive')end)
a.btn(356,i+52,110,44,c(false,'Threaten'),function()e.resolveOverdue(g,'intimidate')end)else
local aJ=g.principal+g.interestAcc
a.btn(14,i+52,224,44,c(false,'Pay $')..z(20,aJ),function()local v,m=e.applyContractPayment(g,z(20,aJ));a.err=not v and m or nil end)
a.btn(242,i+52,224,44,c(false,'Pay off: $')..aJ,function()local v,m=e.applyContractPayment(g,aJ);a.err=not v and m or nil end)end
i=i+110
end
if j and#O<3 then
a.btn(8,i,464,58,c(false,'Lend the baker $60 for $3 a week'),function()
local v,m=e.createPrivateLoan('lender',c(false,'Baker'),j,60,3,23);a.err=not v and m or nil
end)a.btn(8,i+66,464,58,c(false,'Borrow $50 for $4 a week'),function()a.confirm(c(false,'Take a private loan?'),c(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local v,m=e.createPrivateLoan('borrower',c(false,'Private lender'),j,50,4,200);a.err=not v and m or nil
end,c(false,'Take it'))end)end
else
a.bold(16,210,e.rankTitle(),448,21)if e.rank>0 then a.text(16,238,c(false,'Missions done: ')..e.endorsements..c(false,' · treasury ')..a.dollars(e.orgTreasury),448,17)end
local m=e.mission
if m and m.stage~='done'then
local i=a.wrap(c(false,'Mission: ')..m.targetNpc..c(false,'. Pay $')..m.reward..c(false,'. You may die here yourself or end up in court.'),270,444,24)
if m.stage=='confirm_kill'then
i=a.wrap(c(false,'This cannot be undone: the person is gone for good.'),i+8,444,24)a.btn(8,i+16,464,64,c(false,'Step back'),function()e.resolveMission('cancel_kill')end)
a.btn(8,i+90,464,64,c(false,'Confirm the killing'),function()e.resolveMission('confirm_kill')end)else
local a0={{c(false,'Refuse'),'abort'},{c(false,'Negotiate'),'negotiate'},{c(false,'Do it without blood'),'nonlethal'},{c(false,'Kill...'),'ask_kill'}}
for y,Z in ipairs(a0)do
a.btn(8,i+16+(y-1)*68,464,60,Z[1],function()e.resolveMission(Z[2])local bV=e.mission
if bV and Z[2]~='ask_kill'and d.alive then
a.err=({aborted=c(false,'You refused.'),negotiated=c(false,'Settled: half the pay is yours.'),talks_failed=c(false,'Talks failed. Decide again.'),completed_nonlethal=c(false,'Done. You were paid.')})[(bV.outcome or''):gsub('%+arrested','')]or a.err
if(bV.outcome or''):find('arrested',1,true)then a.err=c(false,'You were detained: a trial is set.')end
end
end)end
end
elseif j then
local bS=7-((a.elapsed or 0)-e.lastMissionDay)a.btn(8,276,464,62,bS>0 and(c(false,'No missions, come back in ')..bS..c(false,' d'))or c(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if bS>0 then return end
if d.energy<25 then a.err=c(false,'You need at least 25 energy.');return end
if a.Week.spend(240)then d.energy=d.energy-20;e.startMission(j)end
end)if e.rank==0 then
a.btn(8,346,464,62,c(false,'Join the city group'),function()
a.confirm(c(false,'Join the group?'),c(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
e.joinOrganization(j)for u,g in ipairs(Y.contacts)do if g.cid==j then g.trust=q(0,(g.trust or 0)-8)end end
end,c(false,'Join'))end)else
local v,cV=e.canPromote()a.btn(8,346,464,62,c(false,'Ask for the next rank'),function()
if not v then a.err=cV;return end
local dt,dF=e.promoteRank();a.err=not dt and dF or nil
end)if not v then a.text(16,416,cV,448,17)end
end
end
end
a.bottom(a.go(j and'place'or'deals'))end
function e.pack()local bv,aU,bG={},{},{}for u,r in ipairs(e.bets)do
bv[#bv+1]=table.concat({r.id,r.cid,r.stake,r.odds10,r.matchDay,r.status},':')end
for u,g in ipairs(e.contracts)do
aU[#aU+1]=table.concat({g.id,g.role,aq(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for F in pairs(e.deadNpcs)do bG[#bG+1]=aq(F)end
local m=e.mission
local bX=m and table.concat({m.id,m.cid,aq(m.targetNpc),m.reward,m.stage,aq(m.outcome or'')},':')or''return table.concat({e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil
},':')..'|'..table.concat(bv,',')..'|'..table.concat(aU,',')..'|'..table.concat(bG,',')..'|'..bX
end
function e.unpack(ag)e.bets,e.contracts,e.deadNpcs,e.mission={},{},{},nil
e.bookie,e.lastVoteWeek,e.lastMissionDay,e.lastEveningDay,e.lastBetMsg,e.betSeq=nil,0,-99,-1,nil,0
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=1,0,0,0,0,0,0
if not ag or ag==''then return end
local cv,da,aT,du,bW=ag:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cv then
local E={}for t in(cv..':'):gmatch('([^:]*):')do E[#E+1]=tonumber(t)or 0 end
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=E[1],E[2],E[3],E[4],E[5],E[6],E[7]end
for av in(da or''):gmatch('[^,]+')do
local L,j,B,ed,d3,eD=av:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if L then e.bets[#e.bets+1]={id=tonumber(L),cid=tonumber(j),stake=tonumber(B),odds10=tonumber(ed),matchDay=tonumber(d3),status=eD}end
end
for av in(aT or''):gmatch('[^,]+')do
local d={};for t in(av..':'):gmatch('([^:]*):')do d[#d+1]=t end
if#d>=10 then
e.contracts[#e.contracts+1]={id=tonumber(d[1]),role=d[2],party=aw(d[3]),cid=tonumber(d[4]),principal=tonumber(d[5]),interestAcc=tonumber(d[6]),wkFee=tonumber(d[7]),dueDay=tonumber(d[8]),partyCash=tonumber(d[9]),status=d[10],}end
end
for av in(du or''):gmatch('[^,]+')do e.deadNpcs[aw(av)]=true end
if bW and bW~=''then
local d={};for t in(bW..':'):gmatch('([^:]*):')do d[#d+1]=t end
if#d>=6 then
e.mission={id=tonumber(d[1]),cid=tonumber(d[2]),targetNpc=aw(d[3]),reward=tonumber(d[4]),stage=d[5],outcome=aw(d[6])}
end
end
end
a.Under=e
o.reg('underworld',{placeBet=e.placeBet,settleBet=e.settleBet,createPrivateLoan=e.createPrivateLoan,accrueContractWeek=e.accrueContractWeek,applyContractPayment=e.applyContractPayment,promoteRank=e.promoteRank,
runUnionVote=e.runUnionVote,startMission=e.startMission,resolveMission=e.resolveMission,morning=function(d,s)if e.mission and e.mission.stage~='done'and s then
s.stopReason=c(false,'Dangerous mission requires your decision!')
end
end,week_end=eB,extra=function()local cz={}for u,g in ipairs(e.contracts)do cz[g.id]=g.late end
return{b=e.bookie,v=e.lastVoteWeek,m=e.lastMissionDay,e=e.lastEveningDay,s=e.betSeq,late=cz}end,setExtra=function(t)
e.bookie,e.lastVoteWeek,e.lastMissionDay=t.b,t.v or 0,t.m or-99
e.lastEveningDay,e.betSeq=t.e or-1,t.s or 0
for u,g in ipairs(e.contracts)do g.late=t.late and t.late[g.id]or 0 end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(W)
for u,g in ipairs(e.contracts)do
if g.status=='active'then
W[#W+1]={c(false,'Contract #')..g.id..': $'..(g.principal+g.interestAcc),function()a.open('underworld',2)end}break
end
end
if e.mission and e.mission.stage~='done'then
W[#W+1]={c(false,'URGENT: Dangerous mission'),function()a.open('underworld',3)end}
end
end,screens={underworld=dB},})
end
