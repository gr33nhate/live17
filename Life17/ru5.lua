local n=L17
do
local a=n.V
local D,w,r,G,O=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,aj,ar,bk=a.L,a.esc,a.unesc,a.roll
local l,ab,T,M,b9=a.World,a.Civic,a.Know,a.Hero,a.Store
local function ap(u)return D(u*100+0.5)/100 end
local h={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function h.countryLaw(az)az=az or 1
local b0=(a.seed or 1)+az*97
local c4=(b0%3)
local di=(b0%4==0)local df=O(4+(b0%6)+(a.year>=1970 and 1 or 0),2,10)return{country=az,betRule=c4,debtArrest=di,courtIndep=df,}end
function h.localClinicState(j)local k=l.Cities()[j]if not k or k.ghost then return'none',c('ˆ LPOB=KyO˘')end
local dP=T.visited[j]or T.get(j,'clinic')if not dP and l.S(a.hero)~=j and not a.debug then
return'unknown',c('–ïˇ¡ j“O (Ã◊∆Ê@BL[O)')end
local cK=k.services and k.services[3]
if not cK then return'none',c('–ëyO˘fÕIU')end
if cK.open<=0 then return'closed',c('–ú≈Y~yO˘Ap›Ÿ')end
local en=(k.d.care<=2)and(bk(j*13,(a.elapsed or 0)+77,100)<=45)if en then return'full',c('–ëyO˘AJiUF◊ÙX~≈ U')end
return'open',c('¿o¡]i›K(J S)')end
function h.findNearestClinics()local z={}local bN,bO=l.xy(a.hero)for j,f in ipairs(l.Cities())do
if not f.ghost and f.services and f.services[3]and f.services[3].open>0 then
local bz,bA=l.xy(f.cells[1])local dl=math.abs(bN-bz)+math.abs(bO-bA)local b1=l.routeSteps(f.cells[1])local N=l.routeCost(f.cells[1])z[#z+1]={cid=j,city=f,dist=dl,steps=b1,cost=N,hex=f.cells[1]}end
end
table.sort(z,function(C,o)return(C.cost or 9999)<(o.cost or 9999)end)
return z
end
function h.visitClinic(j)local d=a.person;local A,L=h.localClinicState(j)if A~='open'then return false,L end
local ae=6+(d.illness or 0)*4
if d.cash<ae then return false,c('¿o¡]ÓK')..a.dollars(ae)end
if h.visitDay==a.elapsed then return false,c('ˆJRrÙX~CiP.')end
if not a.Week.spend(120)then return false,a.err end
return n.tx(function()h.visitDay=a.elapsed
d.cash=d.cash-ae
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
M.heal(d,12)h.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=j,}T.record(j,'clinic',c('˙ $')..ae,c('˘'),true)return true
end)end
function h.charityVisit(j)local d=a.person;local A,L=h.localClinicState(j)if A~='open'then return false,L end
if(a.elapsed or 0)-h.charityDay<7 then return false,c('–ëÕQ…^Ì¡]‚Äî JÈ=Œı.')end
if not a.Week.spend(300)then return false,a.err end
return n.tx(function()h.charityDay=a.elapsed or 0
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
M.heal(d,5)h.recovery={daysLeft=6+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=j}
return true
end)end
function h.availableCourse(j,dB)local d=a.person;local k=l.Cities()[j]if not k or k.ghost then return nil end
local af=dB or((d and d.edu or 1)+1)if af>4 then return nil end
if af==2 then
if(k.services and k.services[1]and k.services[1].open>0)or(k.class or 1)>=2 and not a.Works.lacks(j,1)then
return{targetEdu=2,name=c('ˆN~WA(Q≈Q)'),classes=8,fee=18}end
elseif af==3 then
if(k.class or 1)>=2 then
return{targetEdu=3,name=c('–†ÕhVC@ˇC/ ˝yu'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(k.services and k.services[10]and k.services[10].open>0)then
return{targetEdu=3,name=c('ÿ…^OÂ](EL)'),classes=14,fee=46}end
elseif af==4 then
if k.services and k.services[2]and k.services[2].open>0 then
return{targetEdu=4,name=c('–ì’Dh…^–£OÔS‘(ˆ–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(k.power or 0)>=65 and(k.class or 1)>=2 then
return{targetEdu=4,name=c('˛‰˘…^ˆ–£–ó (–òNU)'),classes=20,fee=85}
end
end
return nil
end
function h.findNearestSchools(d1)local z={}local bN,bO=l.xy(a.hero)local dg=l.S(a.hero)for j,f in ipairs(l.Cities())do
if j~=dg and not f.ghost then
local x=h.availableCourse(j,d1)if x then
local bz,bA=l.xy(f.cells[1])
local ck=math.abs(bN-bz)+math.abs(bO-bA)local b1=l.routeSteps(f.cells[1])local N=l.routeCost(f.cells[1])local cs=(f.services and f.services[2]and f.services[2].open>0)and true or false
local eH=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(f))or 8
local cm=ab and ab.econState and ab.econState(f)z[#z+1]={cid=j,city=f,hex=f.cells[1],distKm=r(5,ck*5),steps=b1,sortKey=(N or(ck*12))-(cs and 8 or 0),crs=x,hasUni=cs,wkRent=eH,econTag=cm and cm.tag or'',}end
end
end
table.sort(z,function(C,o)return C.sortKey<o.sortKey end)return z
end
function h.enroll(x,a0)local d=a.person
if not x or h.course then return false end
if a0 then
if not(a.Jobs and a.Jobs.current)then return false,c('¯h JiXQP')end
elseif d.cash<x.fee then
return false,c('¯◊AÂr')..a.dollars(x.fee)end
return n.tx(function()if not a0 then d.cash=d.cash-x.fee end
local dN=r(0,(d.stats and d.stats[4]or 5)-5)local aW=r(4,x.classes-dN)
h.course={targetEdu=x.targetEdu,cid=l.S(a.hero)or 1,name=x.name,classesNeed=aW,classesDone=0,missed=0,sponsored=a0 and true or false,bondWeeks=a0 and 8 or 0,fee=x.fee,}if a0 then h.bond={weeks=8,fee=x.fee}end
return true
end)end
function h.onJobQuit()local o,d=h.bond,a.person
if not o or not d then return end
local ad=r(1,G(o.fee*o.weeks/8))local bg=w(d.cash,ad)d.cash=d.cash-bg;d.rentDebt=d.rentDebt or 0
h.bond=nil
if h.course then h.course.sponsored=false end
a.log(c('–£¡'),c('–¶  :  $'..bg..'.'))end
local function cq(x,q)local d=a.person
d.edu=r(d.edu or 1,x.targetEdu)if d.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if x.targetEdu>=4 then a.Odds.grow(6,100)end
end
h.course=nil
local L=c('˛»]Lh*')..x.name..c('. –ò ')..d.stats[4]..'/10.'a.log(c('˛'),L)if q then q.stopReason=L else a.err=L end
end
function h.accrueLoanDays(p,a6)if not p or p.principal<=0 or a6<=0 then return 0 end
local ca=ap(p.principal*p.rate*a6/365.0)p.accruedInt=ap((p.accruedInt or 0)+ca)return ca
end
function h.payLoan(p,aw)local d=a.person
if p then aw=w(aw,ap((p.principal or 0)+(p.accruedInt or 0)))end
if not p or not d or aw<=0 or d.cash<math.ceil(aw)then return false end
return n.tx(function()local c9=math.ceil(aw)d.cash=d.cash-c9
local cG=w(p.accruedInt or 0,aw)
p.accruedInt=ap((p.accruedInt or 0)-cG)local ee=ap(aw-cG)p.principal=r(0,ap(p.principal-ee))p.stage=0
p.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function h.creditLimit()local al=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
al=al+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for v,b in ipairs(a.Biz and a.Biz.firms or{})do if not b.illegal then al=al+r(0,b.lastProfit or 0)end end
local am=D(al*8/10)*10
if a.person.traits and a.person.traits.record then am=D(am/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then am=r(1000,am)end
return am
end
function h.garnish(aY)local b3=0
for v,p in ipairs(h.loans)do
if p.principal>0 and(p.stage or 0)>=3 then
local u=w(D(aY/4),math.ceil(p.principal+p.accruedInt))
if u>0 then
local B=w(p.accruedInt,u)p.accruedInt=ap(p.accruedInt-B)p.principal=r(0,ap(p.principal-(u-B)))b3=b3+u
end
break
end
end
return b3
end
function h.takeLoan(ag,ep,eF,Y,dI)local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)
if not d or not j or not k or k.ghost then return false,c('¯h /TAtdË')end
local cr=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local dH=a.Items and next(a.Items.ownedHome)~=nil
for F=#h.loans,1,-1 do if h.loans[F].principal<=0 then table.remove(h.loans,F)end end
for v,K in ipairs(h.loans)do
if K.kind==(Y or'general')then return false,c('–¢W^uKRrC≈H˜YMALSCd.')end
end
if Y=='student'then
if not dI and not cr then
return false,c('˛     (   60+)  ')end
elseif not cr and not dH then
return false,c('–ëw«‘LÔ¡…^+X @B+È÷DhVD')
end
if Y~='student'and Y~='family'and ag>h.creditLimit()then
return false,c('–ëwdZtÀjyC')..a.dollars(h.creditLimit())end
return n.tx(function()local J=1
for v,K in ipairs(h.loans)do J=r(J,K.id+1)end
local p={id=J,country=k.country,principal=ap(ag),rate=ep,accruedInt=0.0,weeklyPay=eF,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=Y or'general',}h.loans[#h.loans+1]=p
d.cash=d.cash+D(ag)return true,p
end)
end
function h.arrestChance(bw,c2)local er=bw and bw.d and bw.d.safe or 5
local V=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return O((c2 or 18)+er*6-V,5,95)end
function h.mercy(t)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{D(a.Odds.fame(t.cid)/5),{' '}},{t.hasLawyer and 22 or 0,{''}},{t.speech or 0,{' '}},{a.Odds.has('law')and 15 or 0,{'YOCpWV'}},{-7*w(4,a.Prison and a.Prison.terms or 0),{'∆CGÍ'}}},2,75)
end
function h.openCase(j,a5,cp,av,a6)if a.Prison then av=w(120,G(av*(1+0.25*w(4,a.Prison.terms))))end
local aZ=a.person;if aZ and(aZ.probation or 0)>(a.elapsed or 0)then av=w(120,av+10);aZ.probation=nil end
if a.Mayor then a.Mayor.onCase(a5,av)end
local k=l.Cities()[j]local ci=k and k.country or 1
local t=h.legalCase
if t and t.country==ci then
if not t.charge:find(a5,1,true)then t.charge=t.charge..', '..a.lower(a5)end
t.fine=t.fine+cp
t.prisonDays=w(120,r(t.prisonDays,av)+D(w(t.prisonDays,av)/2))return t
end
h.legalCase={country=ci,cid=j,charge=a5,dueDay=(a.elapsed or 0)+(a6 or 3),fine=cp,prisonDays=av,hasLawyer=false}return h.legalCase
end
function h.commitTheft()local j=l.S(a.hero);local k=l.city(a.hero);local d=a.person
if not j or not k or k.ghost or not d then return false end
if d.energy<20 then return false,c('¯◊i~f20 XGD.')end
if not a.Week.spend(120)then return false,a.err end
return n.tx(function()d.energy=d.energy-10
local bK=12+k.class*8
local bv=h.arrestChance(k,20)local Q=a.rollHero(100)if Q<=bv then
h.openCase(j,c('˝'),bK*2,14,3)for v,f in ipairs(T.contacts)do if f.cid==j then f.trust=r(0,f.trust-18)end end
return false,c('ÿNO! ¯YhEVCJJPDEN‹ 3 .')else
d.cash=d.cash+bK
d.stress=O((d.stress or 0)+8,0,100)return true,c('–£ $')..bK
end
end)end
local b8={
hunger={'–£N KdX'},illness={'–£N Ky‹O'},exhaustion={'¯C“NME+G'},age={'–£N K‰GD'},violence={'⁄ÈV]Œ'},road={'⁄È+G'},
heart={'–£  ˘'},tb={'–£N KNÂ¡p'},ulcer={'–£  '},tumor={'–£  '},sugar={'–£  '},side={'–£N Kh˘S'},
work={'⁄ &Ji'},crash={'⁄Èeo'},crime={'⁄ KzwJSP'},luck={'⁄ EPL^·VD'},fire={'⁄ B›Cp'},river={'⁄F~«¡T'},
food={'–£NFiJƒIo'},rabies={'–£N KhDe'},fall={'⁄Ftr›'},bone={'–£NFL’ƒIWDı'},}function h.epitaph()local d=a.person
local f=b8[d.deathCause or'exhaustion']or b8.exhaustion
local bM=c(f[1],f[2])if a.ru and d.sex==2 then bM=bM:gsub('^–£–º–µ—Ä([ ,])','–£–º–µ—Ä–ª–∞%1'):gsub('^–ü–æ–≥–∏–± ','–ü–æ–≥–∏–±–ª–∞ ')end
return bM..', '..l.shortPlace(a.hero)..', '..M.age(d)..c(' .')
end
function h.lifeSummary()local d=a.person
local z={}local bL,aD=0,nil
bL=a.Items and#a.Items.allProps()or 0
for v,f in ipairs(T.contacts)do if not aD or(f.trust or 0)>aD.trust then aD=f end end
z[#z+1]=c('¿GSEt«*')..D((a.elapsed or 0)/365)..c(' . ')..((a.elapsed or 0)%365)..c(' H–¢z+[^‰*')..(d.weeksExp or 0)..c(' .')
z[#z+1]=c('˙: ')..a.dollars(d.cash)..(bL>0 and(c('F+œ*')..bL)or'')..((a.Biz and#a.Biz.firms>0)and(c('FuÌﬂ*')..#a.Biz.firms)or'')..'.'local cM,a9=0,0
for F,cP in pairs(d.crafts or{})do if cP>a9 then cM,a9=F,cP end end
if a9>0 then z[#z+1]=c('–õC«Õ»*')..M.craftName(cM)..' '..a9..'/100.'end
if aD and aD.trust>=30 then z[#z+1]=c('⁄OKBÂ·U*')..aD.name..'.'end
if a.Past then
local aN={}for B=2,#a.Past.life do local bG=a.Past.life[B];if bG[4]then aN[#aN+1]=bG[2]..': '..bG[3]end end
for B=r(1,#aN-2),#aN do z[#z+1]=aN[B]end
end
if a.Story and a.Story.epitaphLine then local V=a.Story.epitaphLine();if V then z[#z+1]=V end end
return z
end
function h.checkDeathBio()local d=a.person
if d and not d.alive and not h.bioSaved then
h.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;d.job=nil end
local eN=M.birthYear(d)..'‚Äì'..a.year
local cn=h.epitaph()local aG=table.concat(M.bioLines(d),'\n')..'\n'..table.concat(h.lifeSummary(),'\n')..'\n'..cn
if b9 then b9.saveCompletedBio(d.name,eN,cn,aG)end
a.dirty=true
a.screen='bio_end'end
end
local function ec(d,q)if h.recovery then
h.recovery.daysLeft=h.recovery.daysLeft-1
M.heal(d,3)if h.recovery.daysLeft<=0 then
d.illness=0
h.recovery=nil
end
end
local x=h.course
local cQ=a.weekday()if x and cQ>=2 and cQ<=4 and h.prisonDays<=0 then
if(a.hour or 16)<18 and d.energy>=14 and l.S(a.hero)==x.cid then
d.energy=r(0,d.energy-10)x.classesDone=x.classesDone+1
if x.classesDone>=x.classesNeed then cq(x,q)end
else
x.missed=(x.missed or 0)+1
end
end
local by=l.C(a.hero)for v,p in ipairs(h.loans)do
if p.principal>0 then
h.accrueLoanDays(p,1)if(a.elapsed or 0)>=p.nextDueDay then
p.nextDueDay=(a.elapsed or 0)+7
if d.cash>=p.weeklyPay then
h.payLoan(p,w(p.principal+p.accruedInt,p.weeklyPay))
else
local aI=by==p.country
p.stage=(p.stage or 0)+1
if p.stage==1 and q then
q.stopReason=c('¿GGh Q¡ EuS*$')..p.weeklyPay..'.'elseif p.stage==3 and q then
q.stopReason=c('–ëw‘NÀUÔIMe.')
elseif p.stage==4 and q then
q.stopReason=c('˜VC«OCETOB+')elseif p.stage>=5 and aI and p.kind~='family'and h.countryLaw(p.country).debtArrest and h.prisonDays==0 then
h.prisonDays=7;p.stage=2
if a.Prison then a.Prison.enter(7)end
if q then q.stopReason=c('–ê≈ A=ƒL=OC«O~AE+q(7 .)')end
end
end
end
end
end
local t=h.legalCase
if t and not t.absent and by~=t.country and(a.elapsed or 0)>=t.dueDay+30 then
t.absent=true;t.prisonDays=w(120,t.prisonDays+7);t.fine=D(t.fine*1.5)if q then q.stopReason=c('˜ ∆¡ ‹R:RN¡ÕI‚Äî ƒLKÌd[ DG.')end
end
if t and(a.elapsed or 0)>=t.dueDay and by==t.country and h.prisonDays<=0 then
local aH=h.countryLaw(t.country)if a.Odds.hit((h.mercy(t)))then
h.legalCase=nil;a.Odds.xp(6)a.log(c('˜'),c('˙J’O*')..t.charge..'.')if q then q.stopReason=c('˜RrJMH˜~L∆@ yCjLQÎq& p.')end
elseif not(d.probation)and(a.Prison and a.Prison.terms or 0)==0 and t.prisonDays<=30 and not(d.traits and d.traits.record)and d.cash<t.fine then
h.legalCase=nil;d.probation=(a.elapsed or 0)+180
a.log(c('˜'),c('–£»…^Gw&LX*')..t.charge..'.')
if q then q.stopReason=c('¿N“^J*Gw»…H¿yXACjLQﬁFYC+ﬂ.')end
elseif t.hasLawyer and bk(t.cid,a.elapsed or 1,10)<=aH.courtIndep then
local bg=w(d.cash,D(t.fine*0.5))d.cash=d.cash-bg
h.legalCase=nil
if q then q.stopReason=c('˜ JO@ÎJ—Ñ] X~[Q!')end
elseif d.cash>=t.fine and t.prisonDays<=14 then
d.cash=d.cash-t.fine
h.legalCase=nil
if q then q.stopReason=c('¿ ı   —Ñ $'..t.fine)end
else
h.prisonDays=t.prisonDays;h.servedDays=0
d.traits=d.traits or{};d.traits.record=true
h.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
if a.Prison then a.Prison.enter(h.prisonDays)end
if q then q.stopReason=c('¿ : ı  '..h.prisonDays..' .')end
end
end
if h.prisonDays>0 then
h.prisonDays=h.prisonDays-1
h.servedDays=(h.servedDays or 0)+1
d.stress=O((d.stress or 0)+2,0,100)if h.prisonDays==0 then
a.log(c('˜'),c('˜GwWhFf&[X.'))
if q then q.stopReason=c('˜GwWhFf&[X.')end
end
end
h.checkDeathBio()end
local function du()local d=a.person;local j=l.S(a.hero)a.header(c('–ì '),c('–ó ')..d.health..'/100 ¬∑ '..M.illName(d.illness)..(h.recovery and(c(' s&LJqˇ¡ ')..h.recovery.daysLeft..c(' .'))or''))
local i=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,i,464,56,c('¿oﬂI[¡ TDE(≈I')..d.meds..')',function()n.tx(function()d.meds=d.meds-1;d.illness=r(0,d.illness-1);M.heal(d,6)end)end)i=i+64
end
if j then
local A,L=h.localClinicState(j)a.bold(16,i+4,l.title(l.Cities()[j])..': '..L,448,18)i=i+34
if A=='open'then
local ae=6+(d.illness or 0)*4
a.btn(8,i,228,60,c('˝RJqs2  s$')..ae,function()local y,m=h.visitClinic(j);a.err=y and c('ˆJ iPRrBYY@ ÛO.')or m
end)a.btn(244,i,228,60,c('–ëÕQY~NuIs5 '),function()local y,m=h.charityVisit(j);a.err=y and c('ˆrÌBÕQVH⁄JÏL¡Kuh=.')or m
end)i=i+70
end
end
a.line(14,i,466,i)a.bold(16,i+8,c('˛zCyO˘f+'),448,18)i=i+36
local H=h.findNearestClinics()local Z=0
for v,S in ipairs(H)do
if S.cid~=j and Z<4 and i+76<=684 then
Z=Z+1
local dw=S.cost and M.stepEnergy(d,S.cost)or 999
local bB=(d.illness or 0)>=2 or d.health<=35 or dw>d.energy
a.card(8,i,464,72)a.bold(16,i+8,l.title(S.city),310,19)a.text(16,i+38,(S.steps and(c('WFd*')..S.steps)or c('ZEJLZ'))..(bB and c(' sW]V')or''),316,17)
a.btn(334,i+10,130,52,bB and c('–ë')or c('–ú'),function()a.sel=S.hex
if bB and j then a.open('transit',1)else a.screen='trip'end
end)i=i+80
end
end
if Z==0 then a.text(16,i,c('˛z i› yO˘ j≈V.'),448,18)end
a.bottom(a.go(j and'place'or'hero'))end
local function eg(Q)return string.format('%.1f%%',Q*100)end
local function bF(bf)local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if j and k and k.ghost then j=nil end
a.header(bf==1 and c('–£¡')or bf==2 and c('–ë')or c('˜  '),j and l.title(k)or nil)
if bf==1 then
local d4=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,76,c('˙JeO*')..d4[d.edu or 1]..' ('..(d.edu or 1)..c('  4) ¬∑  ')..(d.stats and d.stats[4]or 5),448,18)
local i=106
if h.course then
local f=h.course
local aO=l.Cities()[f.cid]local cI=(j==f.cid)a.bold(16,i,f.name..(aO and(' ¬∑ '..l.title(aO))or''),448,19)a.bar(i+30,c('–ó'),f.classesDone,f.classesNeed)i=a.wrap(cI and c('¿fKEZOTFu]BUÔRÛGFÕB“ÈdËCB≈I14 XGDH¿GˇV*')..f.missed..'.'
or c('ˆfMB dËA¡*f∆TıﬁH¿GˇV*')..f.missed..'.',i+72,444,24)+8
if cI then
a.btn(8,i,464,58,c('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if h.lastSelfStudyDay==a.elapsed then a.err=c('˜XRfCpOMƒ.');return end
if d.energy<24 then a.err=c('¯◊i~f24 XGD.');return end
if not a.Week.spend(120)then return end
h.lastSelfStudyDay=a.elapsed or 0
d.energy=r(0,d.energy-16)f.classesDone=f.classesDone+1
if f.classesDone>=f.classesNeed then cq(f)end
end)elseif j and h.availableCourse(j,f.targetEdu)then
a.btn(8,i,464,58,c('¿N≈ƒIıAs$12'),function()
if d.cash<12 then a.err=c('¯ $12.');return end
n.tx(function()d.cash=d.cash-12;f.cid=j end)end)elseif aO then
a.btn(8,i,464,58,c('¿I÷JV*')..l.title(aO),function()a.sel=aO.cells[1];a.screen='trip'end)
end
a.btn(8,i+66,464,54,c('–ëGÊ¡'),function()a.confirm(c('–ëGÊ¡?'),c('¿Gh…Cpﬂ~BQAAÂr∆.'),function()n.tx(function()h.course=nil end)end,c('–ë'))
end)if h.bond then a.wrap(c('˝rQ@ JiXQP*iJiÀˇ¡ ')..h.bond.weeks..c(' =.FYCÔÃI·DIQ.'),i+134,444,24)end
elseif(d.edu or 1)>=4 then
i=a.wrap(c('ˆC÷JeOCLÛVHˆ]i›f≈AJÛFıoÓF¡… BÍG.'),i,444,26)+10
if j and k.services and k.services[2]and k.services[2].open>0 then
a.btn(8,i,464,60,c('¿JÂ]BOÔSUCs$35F3 F16 @'),function()if h.lastSelfStudyDay==a.elapsed then a.err=c('¯AÙX~QKYÍ.');return end
if d.cash<35 or d.energy<20 then a.err=c('¯◊$35 B20 XGD.');return end
if not a.Week.spend(180)then return end
h.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
M.gainCraft(d,13,5);M.gainCraft(d,14,3)end)end
else
local af=(d.edu or 1)+1
local x=j and h.availableCourse(j,af)if x then
a.bold(16,i,x.name,448,20)i=a.wrap(c('–ó: ')..x.classes..c(',   ,   . –ú ˇ  . ¿   +1.'),i+30,444,24)+8
a.btn(8,i,464,60,c('ÿƒQÎBQÊs$')..x.fee,function()local y,m=h.enroll(x,false);a.err=not y and m or nil
end)i=i+68
if a.Jobs and a.Jobs.current then
a.btn(8,i,464,60,c('¿DIQKJiXQPIs8 =ŒI‰'),function()
local y,m=h.enroll(x,true);a.err=not y and m or nil
end)i=i+68
end
elseif j then
i=a.wrap((af==4 and c('–£OÔSU')or af==3 and c('–£ˇ')or c('–®'))..c('  .'),i,444,26)+4
end
local aI=h.findNearestSchools(x and 4 or af)if not(x and af==4)and#aI>0 then
a.bold(16,i+6,x and c('–ìC≈IOÔSU:')or c('–ë”CdG’FCQ:'),448,18)
i=i+34
for B=1,w(4,#aI)do
if i+72<=772 then
local V=aI[B]a.card(8,i,464,70)a.bold(16,i+8,l.title(V.city)..' ¬∑ ~'..V.distKm..c(' '),320,19)a.text(16,i+38,c(' $')..V.crs.fee..c(' sWQA$')..V.wkRent..c('/ ¬∑ ')..V.econTag,320,17)
a.btn(340,i+9,124,52,c('–ú'),function()a.sel=V.hex;a.screen='trip'end)i=i+78
end
end
elseif not x and#aI==0 then
a.wrap(c('¯CL”DB—çZqjQHÿOCL*Wfi›eıÎBp›eıﬁ.'),i+8,444,24)
end
end
elseif bf==2 then
local i=74
local cc=false
for v,p in ipairs(h.loans)do
if p.principal>0 and i<480 then
cc=true
local b4=p.principal+p.accruedInt
a.card(8,i,464,112)a.bold(16,i+6,(p.kind=='family'and c('˜ ')or p.kind=='student'and c('–£Û…^p¡')or c('˝'))..' ¬∑ '..string.format('$%.2f',b4),444,20)
local eu=({[0]=c('QBtG'),c('∆GT'),c('ZGCƒET'),c('NOC Me'),c('«OC’')})[w(4,p.stage or 0)]a.text(16,i+34,eg(p.rate)..c('ÈX s$')..p.weeklyPay..c('/ ¬∑ ')..eu,444,17)
a.btn(14,i+60,224,46,c('ˆ $25'),function()if not h.payLoan(p,25)then a.err=c('¯CQ‘=.')end
end)a.btn(242,i+60,224,46,c('ÿ›IÕ'),function()if not h.payLoan(p,b4)then a.err=c('¯ ')..a.dollars(math.ceil(b4))end
end)i=i+120
end
end
if not cc then a.text(16,i+4,c('˝uStRrU.'),448,18);i=i+32 end
if j then
local am=h.creditLimit()i=a.wrap(am>0 and c('–ëwdZtÀE')..a.dollars(am)..c(' L 10,4%ÈX.')
or c('–ë‹ JiFŒA@B+Aw’¡KZEÛ…^p¡.'),i+4,444,24)+8
local u=8
for v,U in ipairs({100,400,1000})do
if U<=am then
a.btn(u,i,149,60,'$'..U,function()local a2=math.ceil(U*0.025)
a.confirm(c('ˆﬂIuK$')..U..'?',c('¿¡ $')..a2..c('È=ŒıF10,4% X“H⁄C¡ ∆GÛwwNe‘UÔIMe.'),function()
local y,m=h.takeLoan(U,0.104,a2,'general',false);a.err=not y and m or nil
end,c('ˆ'))end)u=u+157
end
end
if u>8 then i=i+70 end
a.btn(8,i,464,60,c('–£Û…^p¡]$120 s7,5% s$8È=Œı'),function()
local at=false
for v,f in ipairs(T.contacts)do if(f.trust or 0)>=60 then at=true end end
local y,m=h.takeLoan(120,0.075,8,'student',at);a.err=not y and m or nil
end)else
a.text(16,i+8,c('–ëw≈IZEtdË.'),448,18)end
else
local aH=h.countryLaw(l.C(a.hero))local i=76
a.bold(16,i,l.title(l.Countries()[l.C(a.hero)]or{})or'',448,20)i=a.wrap((aH.betRule==0 and c('˜ŸBJ«hH')or aH.betRule==1 and c('˜ŸBZEE”˘hH')or c('˜ŸBp«ˇhH'))
..(aH.debtArrest and c('–óA+BœKLÊ&=ŒıH')or c('–óA+BjıH'))..(aH.courtIndep>=7 and c('˜ =pƒF[TK·DELœU.')or c('˜ pƒF&[QAYfM.')),i+30,444,24)+10
if h.legalCase then
local t=h.legalCase
a.card(8,i,464,92)a.bold(16,i+8,c('˛: ')..t.charge,444,19)local cl=t.dueDay-(a.elapsed or 0)a.text(16,i+36,c('—Ñ $')..t.fine..c('   ')..t.prisonDays..c(' . ı'),444,17)
a.text(16,i+60,cl>0 and(c('  ')..cl..c(' .'))or c('  ¡'),444,17)i=i+100
if not t.hasLawyer then
a.btn(8,i,464,60,c('¯ﬂI[QAs$35'),function()if d.cash<35 then a.err=c('¯ $35.');return end
n.tx(function()d.cash=d.cash-35;t.hasLawyer=true end)end)else a.text(16,i+6,c('–ê[TKdZSÎwpuOı.'),448,18)end
i=i+66
if a.Hands and h.defend and not t.speech then a.btn(8,i,464,60,c('ÿˇˇÀÙ~œqs2 '),h.defend);i=i+68 end
local dY,d3=h.mercy(t);a.text(16,i,c('˙ı: ')..dY..c('  100 ¬∑ ')..a.Odds.why(d3,2),448,15);i=i+24
end
if j then
a.btn(8,i,464,60,c('–¢¡…CŒ'),a.go('street'))end
end
a.bottom(a.go(j and'place'or'deals'))
end
local function dp()local d=a.person
if not d then a.screen='start';return end
a.header(c('–ñIWÛY'))a.bold(16,92,d.name,448,30)a.text(16,134,M.birthYear(d)..'‚Äì'..a.year,448,22)local i=a.wrap((h.epitaph()..'.'):gsub('%.%.$','.')..(d.deathNote and' '..d.deathNote or''),172,444,26)+8
a.line(14,i,466,i);i=i+10
for v,V in ipairs(h.lifeSummary())do i=a.wrap(V,i,444,26)+8 end
local cy=M.bioLines(d)local ct=a.Family and#a.Family.heirs()or 0
for B=1,#cy do if i<(ct>0 and 420 or 500)then i=a.wrap(cy[B],i,444,22,2)+6 end end
if ct>0 then a.btn(8,496,464,64,c('¿G+ÊA[Á«¡T'),a.go('heir'))end
a.btn(8,568,464,64,c('¯ÀVı '),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,c('–ó —Ñ'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,c('¯A …^—çJ'),function()a.inGame=false;a.screen='start'end)
end
function h.pack()local f=h.course
local aR=f and table.concat({f.targetEdu,f.cid,aj(f.name),f.classesNeed,f.classesDone,f.missed,f.sponsored and 1 or 0},':')or''local bS={}for v,K in ipairs(h.loans)do
bS[#bS+1]=table.concat({K.id,K.country,string.format('%.2f',K.principal),string.format('%.4f',K.rate),string.format('%.2f',K.accruedInt),K.weeklyPay,K.nextDueDay,K.stage,K.kind},':')
end
return h.prisonDays..'|'..aR..'|'..table.concat(bS,',')end
function h.unpack(aa)h.course,h.loans,h.legalCase,h.recovery,h.prisonDays,h.bioSaved=nil,{},nil,nil,0,false
h.bond,h.charityDay,h.lastSelfStudyDay,h.visitDay,h.servedDays=nil,-99,-1,nil,0
if not aa or aa==''then return end
local eh,aQ,dU=aa:match('^(%d+)|([^|]*)|(.*)$')h.prisonDays=tonumber(eh)or 0
if aQ and aQ~=''then
local cL,j,an,dc,da,bW,et=aQ:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if cL then
h.course={targetEdu=tonumber(cL),cid=tonumber(j),name=ar(an),classesNeed=tonumber(dc),classesDone=tonumber(da),missed=tonumber(bW),sponsored=et=='1'}
end
end
for aq in(dU or''):gmatch('[^,]+')do
local J,dd,aZ,eq,cX,eI,d5,A,dO=aq:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if J then
h.loans[#h.loans+1]={id=tonumber(J),country=tonumber(dd),principal=tonumber(aZ),rate=tonumber(eq),
accruedInt=tonumber(cX),weeklyPay=tonumber(eI),nextDueDay=tonumber(d5),stage=tonumber(A),kind=dO}end
end
end
a.EduLaw=h
n.reg('edu_law',{countryLaw=h.countryLaw,arrestChance=h.arrestChance,accrueLoanDays=h.accrueLoanDays,payLoan=h.payLoan,
checkDeathBio=h.checkDeathBio,day_step=ec,week_end=function()local o=h.bond
if o and a.Jobs and a.Jobs.current then
o.weeks=o.weeks-1
if o.weeks<=0 then h.bond=nil end
end
end,extra=function()local f=h.course
return{lc=h.legalCase,rec=h.recovery,bond=h.bond,ch=h.charityDay,st=h.lastSelfStudyDay,
v=h.visitDay,sd=h.servedDays,bio=h.bioSaved,fee=f and f.fee}end,setExtra=function(u)h.legalCase,h.recovery,h.bond=u.lc,u.rec,u.bond
h.charityDay,h.lastSelfStudyDay,h.visitDay,h.servedDays=u.ch or-99,u.st or-1,u.v,u.sd or 0
h.bioSaved=u.bio or false
if h.course then h.course.fee=u.fee or 40 end
end,pack=h.pack,unpack=h.unpack,deal_cards=function(R)for v,K in ipairs(h.loans)do
if K.principal>0 then
R[#R+1]={string.format('%s: $%.2f (+$%.2f)',c('˝'),K.principal,K.accruedInt),function()a.open('bank',1)end}
break
end
end
if h.course then
R[#R+1]={c('–£¡: ')..h.course.classesDone..'/'..h.course.classesNeed,function()a.open('edu_law',1)end}end
if h.legalCase then
R[#R+1]={c('˜  ')..r(0,h.legalCase.dueDay-(a.elapsed or 0))..c(' .: ')..h.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=du,edu_law=function()bF(1)end,bank=function()bF(2)end,law=function()bF(3)end,bio_end=dp,},})
end
do
local a=n.V
local D,w,r,G,O=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,aj,ar=a.L,a.esc,a.unesc
local l,ab=a.World,a.Civic
local I={{1,'–†—ã–Ω–æ—á–Ω—ã–π –ª–∞—Ä—ë–∫','Market stall',120,1,50,3,6,25,12,5,0,false},
{2,'–ú–∞–≥–∞–∑–∏–Ω','Retail shop',380,2,45,4,8,45,18,8,1,false},{3,'–ú–∞—Å—Ç–µ—Ä—Å–∫–∞—è','Craft workshop',420,3,30,5,9,35,14,9,2,false},{4,'–§–∞–±—Ä–∏–∫–∞','Factory',1600,4,48,6,10,80,28,18,3,false},{5,'–ü—Ä–æ–º—ã—à–ª–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥','Industrial plant',4200,6,70,7,11,160,55,35,5,false},
{6,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ç–æ—Ç–∞–ª–∏–∑–∞—Ç–æ—Ä','Underground bookie',160,2,35,2,7,18,0,6,1,true},{7,'–†–æ—Å—Ç–æ–≤—â–∏—á–µ—Å–∫–∞—è –∫–∞—Å—Å–∞','Shadow loan office',260,2,45,2,8,22,0,8,1,true},{8,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ü–µ—Ö','Bootleg workshop',480,3,50,3,8,35,10,12,2,true},{9,'–£–Ω–∏–≤–µ—Ä–º–∞–≥','Department store',3200,2,45,4,8,130,40,28,6,false},
}local bo={{1,'–ú–µ—Ç–∞–ª–ª–æ–æ–±—Ä–∞–±–æ—Ç–∫–∞','Metalworks','–ß—É–≥—É–Ω, –ø—Ä–æ–∫–∞—Ç –∏ –º–µ–¥—å','Cast iron, steel & copper',{'–ö–∞—Å—Ç—Ä—é–ª–∏ –∏ –ø–æ—Å—É–¥–∞','–û—Ç–æ–ø–∏—Ç–µ–ª—å–Ω—ã–µ –±–∞—Ç–∞—Ä–µ–∏','–ò–Ω—Å—Ç—Ä—É–º–µ–Ω—Ç –∏ —Å—Ç–∞–Ω–∫–∏'},{'Cookware & pots','Heating radiators','Tools & machinery'},3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
{2,'–¢–µ–∫—Å—Ç–∏–ª—å –∏ –∫–æ–∂–∞','Textiles & Leather','–•–ª–æ–ø–æ–∫, —à–µ—Ä—Å—Ç—å –∏ –∫–æ–∂–∞','Cotton, wool & hides',{'–ü–æ—Å—Ç–µ–ª—å–Ω–æ–µ –±–µ–ª—å—ë','–í–µ—Ä—Ö–Ω—è—è –æ–¥–µ–∂–¥–∞','–ö–æ–∂–∞–Ω–∞—è –æ–±—É–≤—å –∏ —Å—É–º–∫–∏'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
{3,'–î–µ—Ä–µ–≤–æ –∏ –º–µ–±–µ–ª—å','Wood & Paper','–ö—Ä—É–≥–ª—ã–π –ª–µ—Å –∏ –¥–æ—Å–∫–∏','Timber & planks',{'–¢–∞—Ä–∞ –∏ –¥–æ—Å–∫–∏','–î–æ–º–∞—à–Ω—è—è –º–µ–±–µ–ª—å','–ë—É–º–∞–≥–∞ –∏ –æ—Ç–¥–µ–ª–∫–∞'},{'Crates & lumber','Home furniture','Paper & joinery'},4,{[13]=true,[23]=true,[24]=true}},{4,'–ü–∏—â–µ–≤–æ–π –∫–æ–º–±–∏–Ω–∞—Ç','Food Processing',
'–ó–µ—Ä–Ω–æ, —Ä—ã–±–∞ –∏ –º—è—Å–æ','Grain, fish & meat',{'–ú—É–∫–∞, —Ö–ª–µ–± –∏ –∫—Ä—É–ø—ã','–ö–æ–Ω—Å–µ—Ä–≤—ã –∏ –∫–æ–ª–±–∞—Å—ã','–ö–æ–Ω–¥–∏—Ç–µ—Ä—Å–∫–∞—è –∏ –Ω–∞–ø–∏—Ç–∫–∏'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},8,{[17]=true,[22]=true,[25]=true}},{5,'–≠–ª–µ–∫—Ç—Ä–æ—Ç–µ—Ö–Ω–∏–∫–∞ –∏ –∞–≤—Ç–æ','Electrics & Auto',
'–°–≤–∏–Ω–µ—Ü, –∫–∞–±–µ–ª—å –∏ —Ä–µ–∑–∏–Ω–∞','Lead, cable & rubber',{'–ê–∫–∫—É–º—É–ª—è—Ç–æ—Ä—ã –∏ –±–∞—Ç–∞—Ä–µ–∏','–ü—Ä–∏–±–æ—Ä—ã –∏ –Ω–∞—Å–æ—Å—ã','–ê–≤—Ç–æ–∑–∞–ø—á–∞—Å—Ç–∏ –∏ –º–æ—Ç–æ—Ä—ã'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}local cS={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}local ah={{1,'–ú–ª–∞–¥—à–∏–π —É–ø—Ä–∞–≤–ª—è—é—â–∏–π','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'–ù–∞—á–∞–ª—å–Ω–∏–∫ –ø—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–∞','Operations manager',64,44,0.96,1.08,3,0.50},{3,'–ö–æ–º–º–µ—Ä—á–µ—Å–∫–∏–π –¥–∏—Ä–µ–∫—Ç–æ—Ä','Executive director',92,76,0.85,1.22,5,0.25},}local cU={'–î–µ–º–ø–∏–Ω–≥ (—Å–±—ã—Ç+)','–†—ã–Ω–æ—á–Ω–∞—è —Ü–µ–Ω–∞','–ü—Ä–µ–º–∏—É–º (–º–∞—Ä–∂–∞+)'}
local cT={}local g={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=I,}function g.retail(b)return b.fmt<=2 or b.fmt==9 end
local function ax(b)return a.Plant and a.Plant.has(b)end
function g.branchDef(E)return bo[E or 1]or bo[1]end
function g.branchName(E)local o=g.branchDef(E);return c(o[2],o[3])end
function g.rawName(E)local o=g.branchDef(E);return c(o[4],o[5])end
function g.activeProductsLine(b)
if b.illegal then return c('–¢=[^÷G')end
if ax(b)then return a.Plant.line(b)end
local o=g.branchDef(b.prof or 1)local H=a.ru and o[6]or o[7]local eE=O(b.level or 1,1,3)local z={}for B=1,eE do z[#z+1]=H[B]end
return table.concat(z,' + ')
end
function g.nextWorkshopProduct(b)local o=g.branchDef(b.prof or 1)local H=a.ru and o[6]or o[7]local d8=(b.level or 1)+1
return H[d8]or c('–úXNOp˘~”O')end
function g.optimalStaff(b)if ax(b)then return a.Plant.stats(b).slots end
local s=I[b.fmt]or I[1]return r(1,s[5]*(b.level or 1))end
function g.workerWeeklyWage(b)local k=l.Cities()[b.cid]return O(G((ab.meanWeeklyWage(k)or 34)*0.58),14,38)end
function g.cityProducesBranch(j,E)local f=l.Cities()[j]
if not f or f.ghost then return false,nil end
local o=g.branchDef(E)if f.now>0 and f.items then
for F=1,w(3,#f.items)do
local at=f.items[F]if o[9][at]then return true,l.goods(at)end
end
end
local S=f.cells[1]if E==1 and l.oreAt(S)then return true,c('–ú≈Y~z’/UM')end
if E==2 and(l.B(S)==3 or l.farmAt(S))then return true,c('–ú≈…CÂfB»L')end
if E==3 and l.B(S)==1 then return true,c('–ú≈Y~Õ@T')end
if E==4 and(l.farmAt(S)or l.B(S)==2)then return true,c('–ú≈…C—ÑN')end
return false,nil
end
function g.scanSupplyChain(j,E)local dS,dR=g.cityProducesBranch(j,E)local cd,ce,br=nil,nil,999
local cf=l.Cities()[j]if cf then
local eJ,eL=l.xy(cf.cells[1])for bX,bd in ipairs(l.Cities())do
if bX~=j and not bd.ghost then
local y,dG=g.cityProducesBranch(bX,E)if y then
local eK,eM=l.xy(bd.cells[1])local s=math.abs(eJ-eK)+math.abs(eL-eM)if s<br then br,cd,ce=s,bX,dG end
end
end
end
end
return{localOk=dS,localGood=dR,neighborCid=cd,neighborGood=ce,neighborDist=br}
end
function g.effectiveSupplyCosts(b)local C,o,f=g.supplyBase(b)if ax(b)then C=r(1,G(C*a.Plant.stats(b).raw))end
return C,o,f
end
function g.supplyBase(b)local s=I[b.fmt]or I[1]if b.illegal then return b.unitCost,b.delivery,c('–¢=“CTM')end
if(b.supplyMode or 0)==0 then return b.unitCost,b.delivery,c('–ë ')end
local bc=(b.mgrTier and ah[b.mgrTier])and ah[b.mgrTier][6]or 1.0
local W=g.scanSupplyChain(b.cid,b.prof or 1)if b.supplyMode==1 then
if W.localOk then
return r(1,G(s[7]*0.75*bc)),0,c('–ú≈VC¡ (-25%)')else
return r(1,G(s[7]*1.25*bc)),b.delivery,c('¿ˇ (+25%)')end
else
if W.neighborCid then
local bd=l.Cities()[W.neighborCid]local dJ=a.Transit and#a.Transit.vehicles>0
local dj=dJ and r(2,G(W.neighborDist*0.6))or r(5,G(W.neighborDist*1.3))return r(1,G(s[7]*0.72*bc)),dj,c('–ó  . ')..l.title(bd)else
return r(1,G(s[7]*1.18*bc)),b.delivery,c('˛ ')
end
end
end
function g.hasFirmIn(j)for v,b in ipairs(g.firms)do if b.cid==j and b.cond>0 then return true end end
return false
end
function g.raidRiskPct(b)if not b or not b.illegal or b.conserved or b.cond<=0 then return 0 end
return(a.Ward.raid(b))end
function g.listManagerCandidates(j)
local z={}for bm=1,3 do
local aV=ah[bm]local an=ab.mayor({originId=j*19+bm*11})z[bm]={tier=bm,name=an,role=c(aV[2],aV[3]),exp=aV[4],salary=aV[5],maxShops=aV[8],}end
return z
end
function g.hireManager(b,ay)if not b then return false end
return n.tx(function()if not ay then
b.hasManager=false;b.mgrTier=0;b.mgrName='';b.mgrPay=0
else
b.hasManager=true;b.mgrTier=ay.tier;b.mgrName=ay.name;b.mgrPay=ay.salary
a.log(c('˝'),c('ˆ ˚'..b.name..'¸  ıˇ '..ay.name..' ( '..ay.exp..', $'..ay.salary..'/).'))
end
return true
end)end
function g.openNew(j,X,dM,dh,dC,bs)local d=a.person;local k=l.Cities()[j];local s=I[X]if not d or not k or k.ghost or not s then return false,c('¯')end
local cv=dM or 0
local b5=s[4]+cv
if d.cash<b5 then return false,c('¯ ')..a.dollars(b5)end
local c7=l.Countries()[k.country].rate or 5
local bP=s[13]and not dC
local E=bs or g.chosenBranch or 1
return n.tx(function()
d.cash=d.cash-b5
local J=g.nextId;g.nextId=g.nextId+1
local W=g.scanSupplyChain(j,E)local c3=bs==nil and 0 or((not W.localOk and W.neighborCid)and 2 or 1)local an=dh or((bP or X==9 or X<=2)and c(s[2],s[3])or(c(s[2],s[3])..' ¬∑ '..g.branchName(E)))
local b={id=J,cid=j,fmt=X,prof=E,name=an,cash=cv,stock=0,unitCost=s[7],sellPrice=s[8],priceMode=2,supplyMode=c3,rent=s[9],delivery=s[10],upkeep=s[11],taxPct=bP and 0 or O(G(c7*0.25),3,12),workers=bs==nil and s[12]or r(1,s[12]),
hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=120,conserved=false,cond=9,level=1,illegal=bP,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}g.firms[#g.firms+1]=b
g.selIdx=#g.firms
if a.log then a.log(c('˛'),c('˙: '..an..'  . '..l.title(k)..'.'))end
return true,b
end)end
function g.acquireExisting(j,F,aL,c0)local d=a.person;local k=l.Cities()[j]if not d or not k or k.ghost or not k.business or not k.business[F]then return false,c('˙—äK=+Dh')end
for v,bH in ipairs(g.firms)do
if bH.cid==j and bH.acqK==F and bH.acqU==aL then return false,c('–£CÌYKe')end
end
local v,v,v,ch,db=ab.company(k,F,aL)local X=F==13 and 5 or 2
local s=I[X]local bp=c0 or G(s[4]*(db and 0.55 or 1.15)*r(2,ch)/8)if d.cash<bp then return false,c('ÿ∆hY~˘Y*')..a.dollars(bp)end
local cj=(F==13 and k.items and cS[k.items[1]])or g.chosenBranch or 1
return n.tx(function()d.cash=d.cash-bp
local J=g.nextId;g.nextId=g.nextId+1
local an=F==13 and(c('–ó ˚')..l.product(k,1)..'¬ª')or select(2,ab.shopProfile(k,aL))
local b={id=J,cid=j,fmt=X,prof=cj,name=an,cash=80,stock=20,unitCost=s[7],sellPrice=s[8],priceMode=2,supplyMode=1,rent=0,delivery=s[10],upkeep=s[11],taxPct=5,workers=s[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=160,
conserved=false,cond=r(3,ch),level=1,illegal=false,acqK=F,acqU=aL,lastSales=0,lastProfit=0,lastEvent='',}g.firms[#g.firms+1]=b
g.selIdx=#g.firms
if a.Town then a.Town.touch();a.Town.settle(j)end
if a.log then a.log(c('⁄ÂÏŒ'),c('˝ ˚'..an..'¸ (: '..g.branchName(cj)..').'))end
return true,b
end)end
function g.upgradeCost(b)local s=I[b.fmt]or I[1]return G(s[4]*0.60*(b.level or 1))end
function g.upgradeFirm(b)local d=a.person
if not b or b.cond<=0 then return false,c('¿uÌﬂCp›Z')end
if(b.level or 1)>=5 then return false,c('ˆC˘AB”OBCi›f(–£.5)!')end
local N=g.upgradeCost(b)if d.cash<N then return false,c('¯◊tWPC')..a.dollars(N)end
local d6=g.nextWorkshopProduct(b)return n.tx(function()d.cash=d.cash-N
if ax(b)then a.Plant.grow(b)else b.level=(b.level or 1)+1 end
b.cond=w(10,(b.cond or 8)+2)b.lastEvent=(b.level<=3 and not b.illegal)and c('˙ –¶ ‚Ññ'..b.level..': '..d6..'!')or c('–† ˇ (–£.'..b.level..')!')
if a.log then a.log(c('–†'),b.name..' ‚Äî '..b.lastEvent)end
return true
end)end
function g.liquidationValue(b)if not b then return 0 end
local s=I[b.fmt]or I[1]local dy=G(s[4]*(1+((b.level or 1)-1)*0.4)*(r(0,b.cond)/10.0)*0.55)
local ew=G((b.stock or 0)*(b.unitCost or 2)*0.8)return r(0,(b.cash or 0)+ew+dy)end
function g.closeAndSellFirm(a8)local b=g.firms[a8];local d=a.person
if not b or not d then return false end
local au=g.liquidationValue(b)return n.tx(function()
d.cash=d.cash+au
if a.Under and a.Under.bookie and a.Under.bookie.cid==b.cid and b.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(c('¿G’AŒ'),c('–ó   ˚'..b.name..'¸ ( +$'..au..').'))end
table.remove(g.firms,a8)g.selIdx=O(g.selIdx,1,r(1,#g.firms))return true,au
end)end
function g.transferCash(b,aA)local d=a.person
if not b or not d or aA==0 then return false end
if aA>0 and d.cash<aA then return false,c('¯CQ‘=ÈWP')end
if aA<0 and b.cash<(-aA)then return false,c('ˆ TCŒAhC—çZ^')end
return n.tx(function()d.cash=d.cash-aA
b.cash=b.cash+aA
return true
end)end
function g.buyBatch(b,b_)
if not b or b.cond<=0 or b_<=0 then return false end
local a1=(b.supplyMode or 0)==0 and b.unitCost or select(1,g.effectiveSupplyCosts(b))local N=b_*a1
if b.cash<N then return false,c('¯◊tTC')..a.dollars(N)end
return n.tx(function()
b.cash=b.cash-N
b.unitCost=a1
b.stock=(b.stock or 0)+b_
return true
end)end
function g.payFrom(b,U)local d=a.person
local C=O(b.cash,0,U);b.cash=b.cash-C;U=U-C
local o=O(d.cash,0,U);d.cash=d.cash-o;U=U-o
b.cash=b.cash-U
end
local bu
local function dX(b,q)if a.jailed and a.jailed()then return false end
if g.pendingEvent or b.illegal or g.retail(b)or b.conserved then return false end
local d_=(b.mgrTier and ah[b.mgrTier])and ah[b.mgrTier][9]or 1.0
local bv=G(14*d_*(ax(b)and a.Plant.stats(b).calm or 1))
if a.rollHero(100)>bv then return false end
local Y=a.rollHero(3)g.pendingEvent=bu(b,Y)g.pendingEvent.kind=Y
if q then q.stopReason=g.pendingEvent.title end
return true
end
bu=function(b,Y)local d=a.person
if Y==1 then
return{firmId=b.id,title=c('–ß¿È˘qs–¢JAq‰T!'),desc=c('¯  ˚'..b.name..'¸ ı     ! –¶ ,    :'),
opts={{c('˙QÊJ·FL÷CÙCBWB(-$85)'),function()n.tx(function()g.payFrom(b,85)b.lastEvent=c('˙ hEÛOCJÛÁBpˇSA‰W')
a.log(c('–ß¿ &pX'),b.name..': '..b.lastEvent)g.pendingEvent=nil
end)end},{c('˜ƒÀ&qœÁJÛÁ(-$15Fow’!)'),function()n.tx(function()g.payFrom(b,15);b.cond=r(1,b.cond-1)
b.lastEvent=c('–¶Rˇ¡€iT]LœIJ=V!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(b.cid,c('¯zOCJfz’'),180,14,4)end
a.log(c('˜'),b.name..c('*M÷At˘ı LCJfZT!'))
g.pendingEvent=nil
end)end},}}elseif Y==2 then
return{firmId=b.id,title=c('–ß¿ sˆdJOCt˘!'),desc=c('¯   ˚'..b.name..'¸  ! ˙   :'),
opts={{c('ˆÀoqBpOIˇSw(-$70FDB )'),function()n.tx(function()g.payFrom(b,70)b.lastEvent=c('⁄ DELhF˘ ¡€(-$70)')
a.log(c('¿'),b.name..': '..b.lastEvent)g.pendingEvent=nil
end)end},{c('–¢Ê]($0 sdoK¡ BLDJ’ıK‰Í)'),function()n.tx(function()b.stock=0;b.cond=r(1,b.cond-3)
b.lastEvent=c('˜dP   F‰B÷dPB(-3 ÒD.)!')a.log(c('¿'),b.name..': '..b.lastEvent)g.pendingEvent=nil
end)end},}}else
return{firmId=b.id,title=c('˝—Ñ”Ks–£GA‰BJ'),
desc=c('˜ ˚'..b.name..'¸ ı   $40  ¡ ,   :'),opts={{c('ˆ ı  (-$40,  +20%)'),function()
n.tx(function()g.payFrom(b,40);b.boost=1
b.lastEvent=c('¿«R Û&‚Äî oAÚ“LOA !')g.pendingEvent=nil
end)end},{c('–ñ¡DEiTÀ(∆Ó^˘A&=Œı!)'),function()
n.tx(function()b.idle=1
b.lastEvent=c('–¶ ∆ÓK=Œı -ApÓÍ!')a.log(c('˜'),b.name..': '..b.lastEvent)g.pendingEvent=nil
end)end},}}end
end
function g.bankrupt(b,q)b.cond=0;b.stock=0;b.conserved=true
b.lastEvent=c('˛ ˚'..b.name..'¸ .')a.log(c('–ë'),b.lastEvent)if q then q.stopReason=b.lastEvent end
end
function g.setConserved(b,eb)local d=a.person
if eb then return n.tx(function()b.conserved=true;b.rest=0;b.lastEvent=c('˛PEpœGV*JXtU.');return true end)end
if b.cond<2 then return false,c('˜YMA«œ*÷z+eOCJS.')end
if d.cash<30 then return false,c('¯◊$30 &i›.')end
return n.tx(function()d.cash=d.cash-30;b.conserved=false;b.lastEvent=c('˛PEVAi›Z.');return true end)
end
function g.repairCost(b)return r(8,G((I[b.fmt]or I[1])[4]*0.05))end
function g.repair(b)local d,f=a.person,g.repairCost(b)if b.cond>=10 then return false,c('˙z+eOCtL.')end
if d.cash+r(0,b.cash)<f then return false,c('¯ ')..a.dollars(f)end
return n.tx(function()g.payFrom(b,f);b.cond=w(10,b.cond+2);return true end)end
function g.stepFirmWeek(b,P,q)if not b or b.cond<=0 then return 0 end
local k=l.Cities()[b.cid]if not k or k.ghost or b.conserved then
b.rest=(b.rest or 0)+1
if b.rest%4==0 or not k or k.ghost then b.cond=r(0,b.cond-1)end
b.lastSales=0;b.lastProfit=0
return 0
end
local dL=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local dK=l.C(a.hero)~=k.country
if(dL or dK)and not b.hasManager then
local ad=b.rent+b.upkeep+(b.workers or 0)*g.workerWeeklyWage(b)b.cash=b.cash-ad
b.lastSales=0;b.lastProfit=-ad
b.lastEvent=c('¯WR≈BŒ*JXf-$')..ad
if q then q.bizProfit=(q.bizProfit or 0)-ad end
if b.cash<-55 then g.bankrupt(b,q)end
return b.lastProfit
end
local s=I[b.fmt]or I[1]
local ao=g.optimalStaff(b)local cN=s[6]local A=P==nil and ax(b)and a.Plant.stats(b)or nil
local bT=A and A.cap or ao*cN
local cD=(not b.hasManager and l.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local a7=w(ao,(b.workers or 0)-(P==nil and a.Works and a.Works.away(b)or 0)+cD)if P~=nil and a7==0 then a7=ao end
local aT=A and D(bT*a7/ao)or a7*cN
local bb=1.0
if A then
local d2=(b.hasManager and({2,3,12})[b.mgrTier]or 1)+A.order
if A.teams>d2 then bb=0.62 end
elseif P==nil and(b.level or 1)>=2 and not b.illegal then
local dW=(b.hasManager and b.mgrTier and ah[b.mgrTier])and ah[b.mgrTier][8]or 1
if(b.level or 1)>dW then
bb=0.62
end
end
local ai,aF=b.unitCost,b.delivery
if P==nil then
ai,aF=g.effectiveSupplyCosts(b)if A then aF=D(aF*A.del)end
if a.Town and a.Town.store(b)then aF=D(aF/2)end
if b.illegal then
local eo=g.raidRiskPct(b)if a.rollHero(100)<=eo then
local cJ=r(0,b.cash)b.cash=0;b.stock=0;b.cond=r(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-cJ
b.lastEvent=c('˙–ë–õ–êˆ–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..cJ..'!')
a.log(c('˙'),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c('¯PM…^∆P'),90+(b.level or 1)*30,21,3)end
if q then q.stopReason=b.lastEvent end
return b.lastProfit
end
end
if b.hasManager and b.stock<aT and b.cash>=ai*5 then
local bY=w(aT-b.stock,D((b.cash*0.72)/ai))if bY>0 then
b.cash=b.cash-bY*ai
b.unitCost=ai
b.stock=b.stock+bY
end
end
if cD==1 and a.person and b.stock<aT*0.5 then
local aB=w(aT,D(r(0,b.cash+25)*0.8/r(1,ai)))
if aB>0 then b.cash=b.cash-aB*ai;b.unitCost=ai;b.stock=b.stock+aB end
end
dX(b,q)end
local dx=D(bT*(b.cond/10.0))local em=(b.fmt>=4 and not b.illegal and not(A and A.power)and((k.power or 70)<40 or a.Works and a.Works.lacks(b.cid,15)))and 0.5 or 1.0
local ba=D(w(b.stock,w(dx,aT))*em*bb)local as=1.0
if P==nil then
if(b.idle or 0)>0 then b.idle=b.idle-1;ba=0 end
if(b.boost or 0)>0 then b.boost=b.boost-1;as=1.2 end
if a.Events and a.Events.bizMult then as=as*a.Events.bizMult(b)end
if A then ba=D(w(ba*A.work,b.stock))end
if b.illegal or g.retail(b)then as=as*a.Ward.trade(b)end
if b.deal then as=as*b.deal.m;b.deal.w=b.deal.w-1;if b.deal.w<=0 then b.deal=nil end end
b.wear=(b.wear or 0)+(A and A.wear or 1)if b.wear>=13 then b.wear=0;b.cond=r(1,b.cond-1)end
end
local dQ=P~=nil and 0 or A and A.val or(((b.level or 1)-1)*2)local bh=b.priceMode or 2
local es=P~=nil and b.sellPrice or((bh==1 and r(ai+1,s[8]-1)or bh==3 and(s[8]+3)or s[8])+dQ)local ek=bh==1 and 1.28 or bh==3 and 0.74 or 1.0
local d0=(b.hasManager and b.mgrTier and ah[b.mgrTier])and ah[b.mgrTier][7]or 1.0
local cA=1.0
if P==nil then
local dT=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local ez=dT>14 and 0.82 or 1.0
local cB=a.rollHero(100)cA=(cB<=20 and 0.50 or cB>=82 and 1.25 or 1.0)*ez
end
local c1=P or D((A and A.dem or bT)*cA*ek*d0*as)local aK=w(ba,r(0,c1))local cg=aK*b.unitCost
b.stock=b.stock-aK
local a_=aK*es
local bn=g.workerWeeklyWage(b)local bQ=(b.workers or 0)*bn+(b.hasManager and(b.mgrPay or 30)or 0)local ey=b.illegal and 0 or G(a_*(b.taxPct or 5)/100.0)local dk=aK>0 and(P~=nil and b.delivery or aF)or 0
local aS=bQ+b.rent+dk+b.upkeep+ey+(A and A.keep or 0)b.lastTax=nil
if P==nil and not b.illegal then
local at=a_-cg-aS
local Z=G(r(0,at-250)*0.25+r(0,at-1000)*0.2)if Z>0 then aS=aS+Z;b.lastTax=Z end
end
b.cash=b.cash+a_-aS
b.lastSales=a_
b.lastProfit=a_-cg-aS
if P==nil then
if aK==0 and(b.workers or 0)>0 then
b.lastEvent=c('¿:    ,  –ó¿  (-$'..bQ..') !')
elseif(b.workers or 0)>ao then
b.lastEvent=c('–õ : '..((b.workers or 0)-ao)..' . ( –§˙–¢)!')elseif(b.level or 1)>=2 and bb<1.0 then
b.lastEvent=c('–¶ '..b.level..',   ıˇ ( ˝¿˛)!')
else
b.lastEvent=c('¿ '..aK..' . ¬∑ –§˙–¢ -$'..bQ)end
end
local bD=0
if P==nil and b.autoDiv and b.cash>(b.reserve or 120)and a.person then
bD=b.cash-(b.reserve or 120)b.cash=b.reserve or 120
a.person.cash=a.person.cash+bD
end
if q then
q.bizProfit=(q.bizProfit or 0)+b.lastProfit
q.bizDivs=(q.bizDivs or 0)+bD
end
if P==nil and b.cash<-55 then
g.bankrupt(b,q)end
return b.lastProfit
end
function g.equity(b)return(b.cash or 0)+(b.stock or 0)*(b.unitCost or 0)
end
function g.getOwnedOverride(j,F,aL)for v,b in ipairs(g.firms)do
if b.cid==j and b.acqK==F and b.acqU==aL and b.cond>0 then
return{annualSales=(b.lastSales or 0)*52,condition=b.cond}end
end
return nil
end
function g.getNewFirmsCityDelta(j,de)
local bI,bJ=0,0
for v,b in ipairs(g.firms)do
if b.cid==j and b.acqK==0 and not b.illegal and not b.conserved and b.cond>0 then
local cb=(b.lastSales or 0)*52
bI=bI+cb
bJ=bJ+D(cb*(de or 5)/100)end
end
return bI,bJ
end
local function aC(dA)return function()local y,m=dA();a.err=not y and m or nil end end
local function dt()local j=l.S(a.hero);local k=l.city(a.hero);local d=a.person
if j and k and k.ghost then j=nil end
a.header(c('˜¡ '),c('˝¡ ')..a.dollars(d.cash))
a.tabs({c('–ú¡'),c('˙'),c('¿')})if a.filter==1 then
if#g.firms==0 then
a.wrap(c('˜[ÁŒALÏUH¯Àœ◊r ÏA$200*€WKXVÁPÏBj«‘JHˆ Ï˚˙›¸.'),216,444,26)else
g.selIdx=O(g.selIdx,1,#g.firms)local b=g.firms[g.selIdx]local a1=g.effectiveSupplyCosts(b)local ao=g.optimalStaff(b)
local bn=g.workerWeeklyWage(b)local ef=(b.workers or 0)*bn+(b.hasManager and(b.mgrPay or 0)or 0)local dF=l.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#g.firms>1 and 330 or 444,20)if#g.firms>1 then
a.btn(358,210,106,40,g.selIdx..' / '..#g.firms..' ‚Ä∫',function()g.selIdx=(g.selIdx%#g.firms)+1 end)
end
a.text(16,240,l.title(dF)..' ¬∑ '..g.activeProductsLine(b),336,17)a.text(16,264,c('˝ ')..a.dollars(b.cash)..c(' ¬∑  ')..b.stock..c(' sA=Œı ')..a.dollars(b.lastProfit),444,18)a.text(16,290,c('–† ')..(b.workers or 0)..c('  ')..ao..(a.Works.away(b)>0 and c(' (&DGC')..a.Works.away(b)..')'or'')..c(' sMeC$')..ef..c(' s‰B')..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c('˛PEp›√BjJiU.')or b.lastEvent~=''and b.lastEvent or c('–òZBLﬂﬁÈL=ŒO.'),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c('˙›IVAs$30'),aC(function()return g.setConserved(b,false)end))
a.btn(8,436,464,60,c('–† ¬∑ $')..g.repairCost(b),aC(function()return g.repair(b)end))a.btn(8,504,464,60,c('˝AB∆’'),a.go('biz_cash'))elseif b.cond>0 then
a.btn(8,366,228,54,c('–£[ÊJÛd'),function()
if(b.workers or 0)>0 then n.tx(function()b.workers=b.workers-1 end)end
end)a.btn(244,366,228,54,c('¯ ¬∑ $')..bn..c('/'),function()if(b.workers or 0)>=ao then a.err=c('–ú≈ yCU*”O^J^LM fhB.');return end
n.tx(function()b.workers=(b.workers or 0)+1 end)end)a.btn(8,428,228,54,c('˜¡, 40 . ¬∑ $')..(40*a1),aC(function()return g.buyBatch(b,40)end))a.btn(244,428,228,54,b.illegal and c('–†ƒw÷ f')..g.raidRiskPct(b)..'% ‚Ä∫'or(b.supplyMode==1 and c('˜¡*≈V')or b.supplyMode==2 and c('˜¡*Ì[V')or c('˜¡: '))..(b.illegal and''or' $'..a1),function()
if b.illegal then a.Ward.risk(b)else n.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,490,228,54,(a.ru and cU or cT)[b.priceMode or 2],function()n.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)
a.btn(244,490,228,54,b.hasManager and b.mgrName or c('¯ﬂIJıˇd'),a.go('biz_mgr'))a.btn(8,552,228,54,c('–† ¬∑ $')..g.repairCost(b),aC(function()return g.repair(b)end))a.btn(244,552,228,54,c('˝AB∆’'),a.go('biz_cash'))
if ax(b)then
a.btn(8,614,464,58,g.retail(b)and c('–ó’O*iŒfB@Í')or c('–ó’O*˘AB÷z+eO'),function()a.Plant.open(b)end)elseif(b.level or 1)<5 then
local eB=g.upgradeCost(b)local cO=((b.level or 1)<3 and not b.illegal and(c('¯ ˘: ')..g.nextWorkshopProduct(b))or c('„ÊœˇVD'))..' ¬∑ '..a.dollars(eB)a.btn(8,614,464,58,cO,function()a.confirm(c('„ÊŒ?'),cO..c('H⁄Y+ﬂÎJCB¡H˜EZGÁ˘AÃh Jıˇ.'),aC(function()return g.upgradeFirm(b)end),c('–†'))
end)end
a.text(16,684,c('–òZ =ŒBSUﬁÈL=ŒOwG.'),448,17)else
a.btn(8,420,464,60,c('¿ËÀDQBs')..a.dollars(g.liquidationValue(b)),function()g.closeAndSellFirm(g.selIdx)end)
end
end
elseif not j then
a.wrap(c('˙›IŒEœ◊ZEt[]LPO.'),216,444,26)elseif a.filter==2 then
local E=g.chosenBranch or 1
local eO=g.branchDef(E)local W=g.scanSupplyChain(j,E)
a.btn(8,206,464,56,c('˙: ')..g.branchName(E)..'  ‚Ä∫',function()g.chosenBranch=(E%#bo)+1 end)local i=a.wrap(c('˜¡: ')..g.rawName(E)..'. '..(W.localOk and(c('–ïDItdËC(')..W.localGood..c(')F&UÔI.'))
or W.neighborCid and(c('ˆÊ H')..l.title(l.Cities()[W.neighborCid])..'.')or c('–¢yEÌ[VF+G.')),270,444,23,3)+6
for F,B in ipairs({1,2,3,4,9})do
local s=I[B]local N=s[4]+80
a.btn(8,i+(F-1)*60,464,54,c(s[2],s[3])..' ¬∑ '..a.dollars(N)..(a.Power.needs(B)and(a.Power.granted(j,B,E)and c(' sJ«V')or c(' srJ«O'))or s[12]>0 and(c(' ¬∑  ')..s[12])or c(' ¬∑  ')),function()
if a.Power.needs(B)then a.Power.pick={f=B};a.screen='permit';return end
if d.cash<N then a.err=c('¯CQ‘')..a.dollars(N-d.cash);return end
a.confirm(c('˙: ')..c(s[2],s[3])..'?',g.branchName(E)..', '..l.title(k)..'. '..c('–¶ ')..a.dollars(N)..c('F O $80 KtTqŒA&¡.'),function()
local y,m=g.openNew(j,B,80,nil,false,E)if y then a.filter=1 else a.err=m end
end,c('˙'))end)end
i=i+5*60
if k.business and k.business[13]and k.business[13].count>0 and i+54<=686 then
a.btn(8,i,464,54,c('ˆÂÊpX dG’*')..l.product(k,1),function()
local cH=a.Town.plan(j);for B=1,cH.n do local aX=cH[B];if aX.t=='obj'and aX.k==13 and aX.u==1 then a.Owner.go(j,B);return end end
a.err=c('ÿX C∆’.')end)end
else
local i=a.wrap(c('¯MdtUFÌIDJH¯ETı =ŒıRœ&÷ e*TA∆¡FAerKSH–†ƒwpƒKKJ&BKZdFWRfQS.'),214,444,25)+10
for a8,X in ipairs({6,7,8})do
local s=I[X]a.btn(8,i+(a8-1)*70,464,62,c(s[2],s[3])..' ¬∑ '..a.dollars(s[4]+60),function()
if X==6 and a.Under and a.Under.bookie then a.err=c('˝ZARrC≈.');return end
a.Ward.choose(X)end)end
end
a.bottom(a.go(j and'place'or'hero'))end
local function ds()local b=g.firms[g.selIdx]
if not b then a.screen='business';return end
a.header(c('–£ıˇ'),b.name)local i=a.wrap(c('˜]pÂ‘¡ L ƒEJ Bu¡KŒFLÏer=KtdË.'),74,444,24)+8
local ej={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local ei={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for B,f in ipairs(g.listManagerCandidates(b.cid))do
local aM=b.hasManager and b.mgrTier==f.tier
a.card(8,i,464,112)a.bold(16,i+8,f.name,320,20)a.text(16,i+36,f.role..' ¬∑ $'..f.salary..c('/'),320,17)a.wrap((a.ru and ej or ei)[B],i+62,444,20,2)
if aM then a.text(340,i+16,c(''),120,18,true)else a.btn(340,i+8,124,46,c('¯'),function()g.hireManager(b,f);a.screen='business'end)end
i=i+120
end
if b.hasManager then
a.btn(8,i+4,464,58,c('–£[ÊJıˇd'),function()g.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
local function dq()local b=g.firms[g.selIdx];local d=a.person
if not b or not d then a.screen='business';return end
a.header(c('˝ '),b.name)a.bold(16,74,c('ˆ  ')..a.dollars(b.cash)..c('     ')..a.dollars(d.cash),448,22)
a.text(16,112,c('ˆ»ÊtŒ'),448,18)a.text(16,206,c('ÿJIÙ'),448,18)for B,C in ipairs({50,250,1000})do
local u=8+(B-1)*158
a.btn(u,136,148,56,'+$'..C,aC(function()return g.transferCash(b,C)end))
a.btn(u,230,148,56,'-$'..C,aC(function()return g.transferCash(b,-C)end))end
local b2=r(0,(b.cash or 0)-(b.reserve or 120))a.btn(8,296,464,58,c('ÿJI¡ Ô pA$')..(b.reserve or 120)..' ¬∑ $'..b2,function()
if b2>0 then g.transferCash(b,-b2)else a.err=c('˜Ô pAOÛÁU.')end
end)a.btn(8,362,228,58,c('–ó: $')..(b.reserve or 120)..'  ‚Ä∫',function()local Q=b.reserve or 120
n.tx(function()b.reserve=Q<120 and 120 or Q<240 and 240 or Q<500 and 500 or Q<1000 and 1000 or 60 end)
end)a.btn(244,362,228,58,c('ˆX Tı =Œı*')..(b.autoDiv and c('')or c('')),function()n.tx(function()b.autoDiv=not b.autoDiv end)end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c('ÿœGÊŒE(‹ JXtBÌ”)'),function()g.setConserved(b,true)end)
end
local cz=g.liquidationValue(b)a.btn(8,506,464,62,c('¿ËÀŒEs')..a.dollars(cz),function()a.confirm(c('¿ËÀŒ?'),b.name..'. '..c('ˆfLSC')..a.dollars(cz)..c('R≈CrTÒHˆNÃIP.'),function()
g.closeAndSellFirm(g.selIdx);a.screen='business'end,c('¿'))end)a.bottom(a.go('business'))end
local function dr()local ak=g.pendingEvent
if not ak then a.screen=#g.firms>0 and'business'or'place';return end
a.header(ak.title)
local i=a.wrap(ak.desc,80,444,26)for B,cC in ipairs(ak.opts)do
a.btn(8,r(230,i+22)+(B-1)*84,464,74,cC[1],function()cC[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
end)end
end
function g.pack()
local z={}for v,b in ipairs(g.firms)do
z[#z+1]=table.concat({b.id,b.cid,b.fmt,aj(b.name),b.cash,b.stock,b.unitCost,b.sellPrice,b.rent,b.delivery,b.upkeep,b.taxPct,b.workers,b.hasManager and 1 or 0,b.conserved and 1 or 0,b.cond,b.acqK,b.acqU,b.lastSales,b.lastProfit,
b.level or 1,b.illegal and 1 or 0,b.prof or 1,b.priceMode or 2,b.supplyMode or 1,b.mgrTier or 0,aj(b.mgrName or''),b.mgrPay or 0,b.autoDiv and 1 or 0,b.reserve or 120},':')end
return g.nextId..'|'..table.concat(z,';')end
function g.unpack(aa)g.firms,g.nextId,g.pendingEvent={},1,nil
if not aa or aa==''then return end
local d7,dE=aa:match('^(%d+)|(.*)$')g.nextId=tonumber(d7)or 1
for aq in(dE or''):gmatch('[^;]+')do
local d={}for u in(aq..':'):gmatch('([^:]*):')do d[#d+1]=u end
if#d>=20 then
g.firms[#g.firms+1]={id=tonumber(d[1]),cid=tonumber(d[2]),fmt=tonumber(d[3]),name=ar(d[4]),
cash=tonumber(d[5]),stock=tonumber(d[6]),unitCost=tonumber(d[7]),sellPrice=tonumber(d[8]),rent=tonumber(d[9]),delivery=tonumber(d[10]),upkeep=tonumber(d[11]),taxPct=tonumber(d[12]),workers=tonumber(d[13]),hasManager=d[14]=='1',conserved=d[15]=='1',
cond=tonumber(d[16]),acqK=tonumber(d[17]),acqU=tonumber(d[18]),lastSales=tonumber(d[19]),lastProfit=tonumber(d[20]),level=tonumber(d[21])or 1,illegal=d[22]=='1',prof=tonumber(d[23])or 1,priceMode=tonumber(d[24])or 2,supplyMode=tonumber(d[25])or 1,
mgrTier=tonumber(d[26])or 0,mgrName=ar(d[27]or''),mgrPay=tonumber(d[28])or 0,autoDiv=d[29]=='1',reserve=tonumber(d[30])or 120,lastEvent='',}end
end
end
a.Biz=g
n.reg('business',{hasFirmIn=g.hasFirmIn,stepFirmWeek=g.stepFirmWeek,upgradeFirm=g.upgradeFirm,
scanSupplyChain=g.scanSupplyChain,getOwnedOverride=g.getOwnedOverride,getNewFirmsCityDelta=g.getNewFirmsCityDelta,week_end=function(v,q)for v,b in ipairs(g.firms)do g.stepFirmWeek(b,nil,q)end
end,extra=function()local co={}for v,b in ipairs(g.firms)do co[b.id]={b=b.boost,i=b.idle,r=b.rest,w=b.wear,e=b.lastEvent}end
local ak=g.pendingEvent
return{f=co,ek=ak and ak.kind,ef=ak and ak.firmId,sel=g.selIdx}end,setExtra=function(u)g.selIdx=u.sel or 1
for v,b in ipairs(g.firms)do
local C=u.f and u.f[b.id]if C then b.boost,b.idle,b.rest,b.wear,b.lastEvent=C.b,C.i,C.r,C.w,C.e or''end
if u.ek and b.id==u.ef then g.pendingEvent=bu(b,u.ek);g.pendingEvent.kind=u.ek end
end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(R)if#g.firms>0 then
local b=g.firms[1]R[#R+1]={b.name..': '..c(' ')..a.dollars(b.cash)..' ('..(b.lastProfit>=0 and'+'or'')..a.dollars(b.lastProfit)..c('  .)'),
function()a.open('business',1)end}end
end,screens={business=dt,biz_mgr=ds,biz_cash=dq,biz_event=dr,},})
end
do
local a=n.V
local D,w,r,G,O=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,aj,ar,bk=a.L,a.esc,a.unesc,a.roll
local l,ab,T,M=a.World,a.Civic,a.Know,a.Hero
local cW={[0]='–ù–µ–∑–∞–≤–∏—Å–∏–º—ã–π','–†—è–¥–æ–≤–æ–π —É—á–∞—Å—Ç–Ω–∏–∫','–ì–ª–∞–≤–∞ –≥—Ä—É–ø–ø—ã','–ì–ª–∞–≤–∞ –≥–æ—Ä–æ–¥–∞','–ì–ª–∞–≤–∞ —Å—Ç—Ä–∞–Ω—ã'}
local cV={}local e={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function e.rankTitle()return(a.ru and cW or cV)[e.rank or 0]end
function e.placeBet(j,bl,ea,dV)local d=a.person
if not d or bl<=0 or d.cash<bl then return false,c('¯CQ‘[X… =')end
if(a.elapsed or 0)<(e.selfBanUntil or 0)then
return false,c('˛D‘+G[…^p«K&‰Í')end
if e.bookie and e.bookie.cid==j then
return false,c('ˆ Œ˘ j‰Kt[^WZ«')
end
return n.tx(function()d.cash=d.cash-bl
for F=#e.bets,1,-1 do if e.bets[F].status~='open'then table.remove(e.bets,F)end end
e.betSeq=(e.betSeq or 0)+1
local J=e.betSeq
local o={id=J,cid=j,stake=bl,odds10=ea or 24,matchDay=dV or((a.elapsed or 0)+(6-w(5,a.weekday()))),
status='open',}e.bets[#e.bets+1]=o
return true,o
end)end
function e.settleBet(o,dD)local d=a.person
if not o or o.status~='open'or not d then return false end
return n.tx(function()local aJ=dD
if not aJ then
local Q=a.rollHero(100)
aJ=Q<=6 and'cancel'or Q<=42 and'win'or'loss'end
if aJ=='cancel'then
d.cash=d.cash+o.stake
o.status='cancelled'e.lastBetMsg=c('–ú ¡ -  ‚Äî  $'..o.stake..' ˇ¡.')elseif aJ=='win'then
local au=G(o.stake*o.odds10/10.0)d.cash=d.cash+au
e.betNet4w=(e.betNet4w or 0)+(au-o.stake)o.status='won'e.lastBetMsg=c('¿˙–ë–ï˛–ê 2:1! ˆ +$'..au..' ( +$'..(au-o.stake)..')!')
else
e.betNet4w=(e.betNet4w or 0)-o.stake
o.status='lost'e.lastBetMsg=c('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..o.stake..'  .')end
return true,o.status
end)end
function e.openBookie(j,aU,c8)
local d=a.person
local a4=c8 or 60
if a.Biz and a.Biz.openNew then
local y,b=a.Biz.openNew(j,6,a4,aU and c('–ëNT~T')or c('¿XL…^ZMQ'),aU)if not y then return false,b end
e.bookie={cid=j,licensed=aU and true or false,cash=a4,reserved=0,firmId=b.id}
return true
end
local ae=(aU and 60 or 15)+a4
if not d or d.cash<ae then return false,c('¯ ')..a.dollars(ae)end
return n.tx(function()d.cash=d.cash-ae
e.bookie={cid=j,licensed=aU and true or false,cash=a4,reserved=0}return true
end)end
function e.createPrivateLoan(bj,ed,j,ag,eG,cF)local d=a.person
if not d or ag<=0 then return false end
local aM=0
for v,f in ipairs(e.contracts)do
if f.status=='active'then
aM=aM+1
if bj=='borrower'and f.role=='borrower'then return false,c('˜YMAÔOC«O^·D…^+.')end
end
end
if aM>=3 then return false,c('¯CyC¡ +d[GtJ.')end
if bj=='lender'and d.cash<ag then return false,c('¯CQ‘= R’Bp‡')end
return n.tx(function()
if bj=='lender'then d.cash=d.cash-ag else d.cash=d.cash+ag end
local J=e.nextCid;e.nextCid=e.nextCid+1
local f={id=J,role=bj,party=ed,cid=j,principal=ag,interestAcc=0,wkFee=eG,dueDay=(a.elapsed or 0)+7,
partyCash=cF~=nil and cF or ag,status='active',}e.contracts[#e.contracts+1]=f
return true,f
end)end
function e.accrueContractWeek(f)if not f or f.status~='active'or f.principal<=0 then return 0 end
f.interestAcc=(f.interestAcc or 0)+(f.wkFee or 0)
return f.principal+f.interestAcc
end
function e.applyContractPayment(f,_)local d=a.person
if not f or f.status~='active'or _<=0 then return false end
if f.role=='lender'then
_=w(_,f.partyCash or _)if _<=0 then return false,c('–£ +OÏ=K=')end
elseif d.cash<_ then
return false,c('¯CQ‘=')end
return n.tx(function()f.late=0
if f.role=='lender'then
f.partyCash=r(0,(f.partyCash or 0)-_)d.cash=d.cash+_
else
d.cash=d.cash-_
end
local cw=w(f.interestAcc or 0,_)
f.interestAcc=(f.interestAcc or 0)-cw
local el=_-cw
f.principal=r(0,f.principal-el)if f.principal==0 and f.interestAcc==0 then f.status='closed'end
return true,f.principal
end)end
function e.resolveOverdue(f,a3)local d=a.person;if not f or f.status~='active'then return false end
return n.tx(function()if a3=='forgive'then
f.principal=0;f.interestAcc=0;f.status='closed'T.addContact(f.party,c(''),f.cid,12)elseif a3=='negotiate'then
f.dueDay=(a.elapsed or 0)+7
local cE=w(f.partyCash or 0,D((f.principal+f.interestAcc)*0.35))
if cE>0 then e.applyContractPayment(f,cE)end
elseif a3=='court'then
if d.cash<10 then a.err=c('˜  $10.')end
if d.cash>=10 then
d.cash=d.cash-10
local aP=w(f.partyCash or 0,f.principal+f.interestAcc)if aP>0 then e.applyContractPayment(f,aP)end
end
elseif a3=='intimidate'then
local aP=w(f.partyCash or 0,f.principal+f.interestAcc)if aP>0 then e.applyContractPayment(f,aP)end
T.addContact(f.party,c(''),f.cid,-35)local k=l.Cities()[f.cid]local cZ=(a.EduLaw and a.EduLaw.arrestChance(k,15))or 35
if a.rollHero(100)<=cZ and a.EduLaw then
a.EduLaw.openCase(f.cid,c('ˆœQPD['),45,14,3)end
end
return true
end)end
function e.orgCitiesInCountry(az)local H={}for j,f in ipairs(l.Cities())do
if not f.ghost and f.country==az and f.class>=2 then H[#H+1]=j end
end
if#H==0 then
for j,f in ipairs(l.Cities())do if not f.ghost and f.country==az then H[#H+1]=j end end
end
return H
end
function e.joinOrganization(j)if e.rank>0 then return false end
return n.tx(function()e.rank=1;e.orgCid=j;e.endorsements=0
return true
end)end
e.NEED={2,5,9}function e.canPromote()local aW=e.NEED[e.rank]if not aW then return false,c('ˆCDhBU.')end
if e.endorsements<aW then return false,c('¯◊“L=… LzÛO*')..aW..c('F≈I')..e.endorsements end
return true
end
function e.promoteRank(b6,eA)local j=e.orgCid>0 and e.orgCid or l.S(a.hero)or 1
local k=l.Cities()[j]local bx=eA or#e.orgCitiesInCountry(k and k.country or 1)return n.tx(function()
if e.rank==1 and e.endorsements>=2 then
e.rank=2;e.orgTreasury=120;return true
elseif e.rank==2 then
e.rank=3;e.orgTreasury=e.orgTreasury+250;return true
elseif e.rank==3 then
if bx<2 then return false,c('ˆ DJjX&Op˘~‚ÄîR^J –ì AdG’')end
local eC=b6 or bx
if eC*2>bx then
e.rank=4;e.orgTreasury=e.orgTreasury+600;e.lastVoteWeek=D((a.elapsed or 0)/7)return true
end
return false,c('¯‘yDAd»ÒtdG+tDJ…')
end
return false
end)end
function e.runUnionVote(b6,eD)if e.rank<4 then return false end
return n.tx(function()if b6>=eD then
return true,'kept'else
e.orgTreasury=0
e.rank=3
return true,'transferred'end
end)end
function e.removeDeadNpc(bZ)
e.deadNpcs[bZ]=true;if a.Owner then a.Owner.bury(bZ)end
for B=#T.contacts,1,-1 do
if T.contacts[B].name==bZ then table.remove(T.contacts,B)end
end
end
function e.startMission(j)if e.mission and e.mission.stage~='done'then return false end
e.lastMissionDay=a.elapsed or 0
local be=ab.mayor({originId=j*19+3})if e.deadNpcs[be]then be=be..' II'end
return n.tx(function()e.mission={id=(a.txSeq or 0)+1,cid=j,targetNpc=be,reward=55+e.rank*15,stage='conflict',outcome='',
}return true,e.mission
end)end
function e.resolveMission(ac,bC)local m=e.mission;local d=a.person
if not m or m.stage=='done'or not d then return false end
if ac=='ask_kill'then
return n.tx(function()m.stage='confirm_kill';return true end)
elseif ac=='cancel_kill'then
return n.tx(function()m.stage='conflict';return true end)end
return n.tx(function()local k=l.Cities()[m.cid]local Q=bC or a.rollHero(100)local b7=bC and 0 or M.craftLevel(d,24)if ac=='abort'then
m.stage='done';m.outcome='aborted'if e.rank>0 then e.endorsements=r(0,e.endorsements-1)end
elseif ac=='negotiate'then
if Q<=60 then
d.cash=d.cash+D(m.reward*0.5)m.stage='done';m.outcome='negotiated'else
m.outcome='talks_failed'return true,m.outcome
end
elseif ac=='nonlethal'then
if Q<=15-D(b7/8)then
d.health=0;d.alive=false;d.deathCause='violence'm.stage='done';m.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,m.outcome
else
d.cash=d.cash+m.reward
d.health=r(5,d.health-12)
e.endorsements=(e.endorsements or 0)+1
m.stage='done';m.outcome='completed_nonlethal'end
elseif ac=='confirm_kill'and m.stage=='confirm_kill'then
if Q<=18-D(b7/8)then
d.health=0;d.alive=false;d.deathCause='violence'm.stage='done';m.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,m.outcome
else
e.removeDeadNpc(m.targetNpc)d.cash=d.cash+m.reward
d.stress=O((d.stress or 0)+25,0,100)e.endorsements=(e.endorsements or 0)+1
m.stage='done';m.outcome='target_killed'
end
else
return false
end
if m.stage=='done'and ac~='abort'and d.alive then
local c_=(a.EduLaw and a.EduLaw.arrestChance(k,ac=='confirm_kill'and 32 or 16))or 30
local cY=bC or bk(m.id*37,(a.elapsed or 0)+707,100)if cY<=r(6,c_-D(b7/5))and a.EduLaw then
a.EduLaw.openCase(m.cid,ac=='confirm_kill'and c('–¢WC≈O')or c('¯¡'),120,ac=='confirm_kill'and 60 or 21,3)m.outcome=m.outcome..'+arrested'end
end
return true,m.outcome
end)end
local function ev(d,q)
for v,o in ipairs(e.bets)do
if o.status=='open'and(a.elapsed or 0)>=o.matchDay then e.settleBet(o)end
end
e.betNet4w=D((e.betNet4w or 0)*0.75)for v,f in ipairs(e.contracts)do
if f.status=='active'then
e.accrueContractWeek(f)if f.role=='lender'then
f.partyCash=(f.partyCash or 0)+6+a.rollHero(10)local aY=w(f.partyCash,12,f.principal+f.interestAcc)if aY>0 and a.rollHero(100)<=75 then
e.applyContractPayment(f,aY)if q then q.earned=(q.earned or 0)+aY end
end
elseif(a.elapsed or 0)>=f.dueDay then
local ad=w(f.principal+f.interestAcc,r(10,D((f.principal+f.interestAcc)*0.25)))f.dueDay=(a.elapsed or 0)+7
if d.cash>=ad then e.applyContractPayment(f,ad)else
f.late=(f.late or 0)+1
d.stress=O((d.stress or 0)+10,0,100)local L
if f.late>=3 and a.rollHero(100)<=60 then
d.health=r(5,d.health-18);f.interestAcc=f.interestAcc+6
L=c('˝uSfÌB:Rr@BB+@B$6 w+.')else
L=c('–ßD…^+ ∆Gh*Ã◊$')..ad..c(',  .')
end
a.log(c('˛'),L)if q then q.stopReason=L end
end
end
end
end
for F=#e.contracts,1,-1 do if e.contracts[F].status~='active'then table.remove(e.contracts,F)end end
if e.rank>=2 and d.alive then
local al=e.rank==2 and 12 or e.rank==3 and 30 or 70
d.cash=d.cash+al;e.orgTreasury=e.orgTreasury+al
if q then q.earned=(q.earned or 0)+al end
local a2=D((a.elapsed or 0)/7)if e.rank==4 and a2-(e.lastVoteWeek or 0)>=(n.cfg.mafiaTermWeeks or 13)then
e.lastVoteWeek=a2
local k=l.Cities()[e.orgCid]
local Z=r(2,#e.orgCitiesInCountry(k and k.country or 1))local bi=0
for v=1,Z do if a.rollHero(100)<=52+w(20,e.endorsements)then bi=bi+1 end end
local v,aJ=e.runUnionVote(bi,Z-bi)local L=aJ=='kept'and c('˜ı LÔ@Rr [^DJ….')or c('˜ıRJ zdÁ H˝AA«OÂ.')
a.log(c('˜ı'),L)if q then q.stopReason=L end
end
end
end
local function dv()local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if j and k and k.ghost then j=nil end
a.header(c('˝  '))a.tabs({c('˜'),c('–ó'),c('–ì')})
if a.filter==1 then
local aE=a.EduLaw and a.EduLaw.countryLaw(l.C(a.hero))local bq=(a.elapsed or 0)<e.selfBanUntil
a.text(16,210,c('–òZ LuO =Œ*')..a.dollars(e.betNet4w)..(bq and(c(' sp«Kˇ¡ ')..(e.selfBanUntil-a.elapsed)..c(' .'))or''),448,18)
local i=240
if e.lastBetMsg then i=a.wrap(e.lastBetMsg,i,444,24,2)+8 end
if j then
if not bq then
for v,A in ipairs({5,20})do
a.btn(A==5 and 8 or 244,i,228,60,c('˜ $')..A,function()if not a.Week.spend(30)then return end
local y,o=e.placeBet(j,A,24)
if not y then a.err=o else e.settleBet(o)end
end)end
a.text(16,i+66,c('¿÷uAQK2,4 wXVFrÌN◊36  100.'),448,16)i=i+94
end
a.btn(8,i,464,58,c('ˆN ATÒ^WZfs$7F3 F9 @'),function()
if e.lastEveningDay==a.elapsed then a.err=c('¯AÙX~&tWZCiJiY.');return end
if d.energy<15 then a.err=c('¯◊i~f15 XGD.');return end
if a.Week.spend(180)then
e.lastEveningDay=a.elapsed
d.cash=d.cash+7;d.energy=d.energy-9
e.lastBetMsg=c('ˆ  : +$7.')end
end)i=i+66
local c5=e.bookie
if not c5 then
a.btn(8,i,464,58,c('˙›I[ı WZqs$220'),function()
if not aE or aE.betRule~=0 then a.Ward.choose(6);return end
a.confirm(c('˙›INÂı WZz?'),aE and aE.betRule==0 and c('ˆ —çZ^DJj‰BJ«h*WZA‘MV.')or c('ˆ —çZ^DJj—ç√=pWV*Tı =ŒıRœ&÷ e.'),function()
local y,m=e.openBookie(j,aE and aE.betRule==0,60)if y then a.open('business',1)else a.err=m end
end,c('˙'))end)else
a.btn(8,i,464,58,c('–£JﬂI[^WZG'),function()a.open('business',1)end)end
if not bq then
a.btn(8,i+66,464,54,c('ÿUÊÙC‰B&28 ='),function()n.tx(function()e.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local H={}for v,f in ipairs(e.contracts)do if f.status=='active'then H[#H+1]=f end end
local i=208
if#H==0 then i=a.wrap(c('˛Dıˇ JƒwUH–ßD…^p¡]j«‘J[F◊B∆ˇÀ+ O√j‰U.'),i+4,444,24)+8 end
for v,f in ipairs(H)do
a.card(8,i,464,102)a.bold(16,i+6,f.party..' ¬∑ '..(f.role=='lender'and c('+hR]$')or c('  $'))..(f.principal+f.interestAcc),444,19)a.text(16,i+30,c(' ı +$')..f.wkFee..(f.role=='borrower'and(c(' sGwN‹ ')..r(0,f.dueDay-(a.elapsed or 0))..c(' .'))or''),444,16)
if f.role=='lender'then
a.btn(14,i+52,110,44,c('˛.'),function()e.resolveOverdue(f,'negotiate')end)a.btn(128,i+52,110,44,c('˜ $10'),function()e.resolveOverdue(f,'court')end)a.btn(242,i+52,110,44,c('¿'),function()e.resolveOverdue(f,'forgive')end)
a.btn(356,i+52,110,44,c('–£'),function()e.resolveOverdue(f,'intimidate')end)else
local aG=f.principal+f.interestAcc
a.btn(14,i+52,224,44,c('ˆ $')..w(20,aG),function()local y,m=e.applyContractPayment(f,w(20,aG));a.err=not y and m or nil end)
a.btn(242,i+52,224,44,c('–ó: $')..aG,function()local y,m=e.applyContractPayment(f,aG);a.err=not y and m or nil end)end
i=i+110
end
if j and#H<3 then
a.btn(8,i,464,58,c('˛ÀTı $60 L $3È=Œı'),function()
local y,m=e.createPrivateLoan('lender',c('¿'),j,60,3,23);a.err=not y and m or nil
end)a.btn(8,i+66,464,58,c('ÿﬂI$50 L $4È=Œı'),function()a.confirm(c('ˆﬂI·D…^p¡?'),c('ˆfLSC$50H˝ı =Œı + JD¡K&$4 BƒeUÎUÔH–¢B∆GBL ‚Äî AhBÌK”V.'),function()
local y,m=e.createPrivateLoan('borrower',c('–ßDY~T'),j,50,4,200);a.err=not y and m or nil
end,c('ˆ'))end)end
else
a.bold(16,210,e.rankTitle(),448,21)if e.rank>0 then a.text(16,238,c('⁄zÛORL=V*')..e.endorsements..c(' s÷ˇ~TA')..a.dollars(e.orgTreasury),448,17)end
local m=e.mission
if m and m.stage~='done'then
local i=a.wrap(c('⁄zÛO*')..m.targetNpc..c('. ¿ $')..m.reward..c('H–óÕIœ◊LÃIœqBLDIL .'),270,444,24)
if m.stage=='confirm_kill'then
i=a.wrap(c('–≠√=÷Jœ*Pwƒ‹=K dËAYÙ’.'),i+8,444,24)a.btn(8,i+16,464,64,c('˙TQÎKDe'),function()e.resolveMission('cancel_kill')end)
a.btn(8,i+90,464,64,c('¿XÔÊD['),function()e.resolveMission('confirm_kill')end)else
local aX={{c('˙'),'abort'},{c('˛d[Sﬁ'),'negotiate'},{c('˜ŒÀ‹ G'),'nonlethal'},{c('–£...'),'ask_kill'}}
for B,aB in ipairs(aX)do
a.btn(8,i+16+(B-1)*68,464,60,aB[1],function()e.resolveMission(aB[2])local bU=e.mission
if bU and aB[2]~='ask_kill'and d.alive then
a.err=({aborted=c('ˆfiTMƒ.'),negotiated=c('˛d[@ƒFL»&QR.'),talks_failed=c('„d[ j“PH–†CVe.'),completed_nonlethal=c('˜ŒVH¿QALÛY.')})[(bU.outcome or''):gsub('%+arrested','')]or a.err
if(bU.outcome or''):find('arrested',1,true)then a.err=c('ˆrpNM*YYh .')end
end
end)end
end
elseif j then
local bR=7-((a.elapsed or 0)-e.lastMissionDay)a.btn(8,276,464,62,bR>0 and(c('⁄zÛO^UFpBN‹ ')..bR..c(' .'))or c('ˆﬂIVCLzÛOCs4 F20 @'),function()
if bR>0 then return end
if d.energy<25 then a.err=c('¯◊i~f25 XGD.');return end
if a.Week.spend(240)then d.energy=d.energy-20;e.startMission(j)end
end)if e.rank==0 then
a.btn(8,346,464,62,c('ˆDÊtdËÂı z'),function()
a.confirm(c('ˆDÊtz?'),c('ˆ]YÃK’ÀLzÛOFArGDADhB‚Äî +ıH¿y˘~BÒuB—ç√pUﬂ*+ÔCYW OSﬁ.'),function()
e.joinOrganization(j)for v,f in ipairs(T.contacts)do if f.cid==j then f.trust=r(0,(f.trust or 0)-8)end end
end,c('ˆ'))end)else
local y,cR=e.canPromote()a.btn(8,346,464,62,c('¿GÊuıˇı Dh'),function()
if not y then a.err=cR;return end
local dm,dz=e.promoteRank();a.err=not dm and dz or nil
end)if not y then a.text(16,416,cR,448,17)end
end
end
end
a.bottom(a.go(j and'place'or'deals'))end
function e.pack()local bt,aR,bE={},{},{}for v,o in ipairs(e.bets)do
bt[#bt+1]=table.concat({o.id,o.cid,o.stake,o.odds10,o.matchDay,o.status},':')end
for v,f in ipairs(e.contracts)do
aR[#aR+1]=table.concat({f.id,f.role,aj(f.party),f.cid,f.principal,f.interestAcc,f.wkFee,f.dueDay,f.partyCash,f.status},':')end
for F in pairs(e.deadNpcs)do bE[#bE+1]=aj(F)end
local m=e.mission
local bW=m and table.concat({m.id,m.cid,aj(m.targetNpc),m.reward,m.stage,aj(m.outcome or'')},':')or''return table.concat({e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil
},':')..'|'..table.concat(bt,',')..'|'..table.concat(aR,',')..'|'..table.concat(bE,',')..'|'..bW
end
function e.unpack(aa)e.bets,e.contracts,e.deadNpcs,e.mission={},{},{},nil
e.bookie,e.lastVoteWeek,e.lastMissionDay,e.lastEveningDay,e.lastBetMsg,e.betSeq=nil,0,-99,-1,nil,0
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=1,0,0,0,0,0,0
if not aa or aa==''then return end
local cu,c6,aQ,dn,bV=aa:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cu then
local C={}for u in(cu..':'):gmatch('([^:]*):')do C[#C+1]=tonumber(u)or 0 end
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=C[1],C[2],C[3],C[4],C[5],C[6],C[7]end
for aq in(c6 or''):gmatch('[^,]+')do
local J,j,A,d9,dZ,ex=aq:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if J then e.bets[#e.bets+1]={id=tonumber(J),cid=tonumber(j),stake=tonumber(A),odds10=tonumber(d9),matchDay=tonumber(dZ),status=ex}end
end
for aq in(aQ or''):gmatch('[^,]+')do
local d={};for u in(aq..':'):gmatch('([^:]*):')do d[#d+1]=u end
if#d>=10 then
e.contracts[#e.contracts+1]={id=tonumber(d[1]),role=d[2],party=ar(d[3]),cid=tonumber(d[4]),principal=tonumber(d[5]),interestAcc=tonumber(d[6]),wkFee=tonumber(d[7]),dueDay=tonumber(d[8]),partyCash=tonumber(d[9]),status=d[10],}end
end
for aq in(dn or''):gmatch('[^,]+')do e.deadNpcs[ar(aq)]=true end
if bV and bV~=''then
local d={};for u in(bV..':'):gmatch('([^:]*):')do d[#d+1]=u end
if#d>=6 then
e.mission={id=tonumber(d[1]),cid=tonumber(d[2]),targetNpc=ar(d[3]),reward=tonumber(d[4]),stage=d[5],outcome=ar(d[6])}
end
end
end
a.Under=e
n.reg('underworld',{placeBet=e.placeBet,settleBet=e.settleBet,createPrivateLoan=e.createPrivateLoan,accrueContractWeek=e.accrueContractWeek,applyContractPayment=e.applyContractPayment,promoteRank=e.promoteRank,
runUnionVote=e.runUnionVote,startMission=e.startMission,resolveMission=e.resolveMission,morning=function(d,q)if e.mission and e.mission.stage~='done'and q then
q.stopReason=c('˙VCLzÛOC«‘”VÁ«O!')
end
end,week_end=ev,extra=function()local cx={}for v,f in ipairs(e.contracts)do cx[f.id]=f.late end
return{b=e.bookie,v=e.lastVoteWeek,m=e.lastMissionDay,e=e.lastEveningDay,s=e.betSeq,late=cx}end,setExtra=function(u)
e.bookie,e.lastVoteWeek,e.lastMissionDay=u.b,u.v or 0,u.m or-99
e.lastEveningDay,e.betSeq=u.e or-1,u.s or 0
for v,f in ipairs(e.contracts)do f.late=u.late and u.late[f.id]or 0 end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(R)
for v,f in ipairs(e.contracts)do
if f.status=='active'then
R[#R+1]={c('˛ #')..f.id..': $'..(f.principal+f.interestAcc),function()a.open('underworld',2)end}break
end
end
if e.mission and e.mission.stage~='done'then
R[#R+1]={c('˜–†˙–ß¯˙*˙VCLzÛO'),function()a.open('underworld',3)end}
end
end,screens={underworld=dv},})
end
