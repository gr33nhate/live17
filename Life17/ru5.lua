local o=L17
do
local a=o.V
local C,z,q,D,R=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,aq,aw,b3=a.L,a.esc,a.unesc,a.roll
local l,ah,Y,Q,cc=a.World,a.Civic,a.Know,a.Hero,a.Store
local function au(t)return C(t*100+0.5)/100 end
local h={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function h.countryLaw(aD)aD=aD or 1
local b4=(a.seed or 1)+aD*97
local c9=(b4%3)
local dp=(b4%4==0)local dk=R(4+(b4%6)+(a.year>=1970 and 1 or 0),2,10)return{country=aD,betRule=c9,debtArrest=dp,courtIndep=dk,}end
function h.localClinicState(j)local k=l.Cities()[j]if not k or k.ghost then return'none',c('ˆ LPOB+K[O˘')end
local dV=Y.visited[j]or Y.get(j,'clinic')if not dV and l.S(a.hero)~=j and not a.debug then
return'unknown',c('–ïˇ¡ h◊O (Ã‘∆Ï@BLwO)')end
local cQ=k.services and k.services[3]
if not cQ then return'none',c('–ë[O˘dŒIV')end
if cQ.open<=0 then return'closed',c('–ú…Y~[O˘Ap‹Ÿ')end
local et=(k.d.care<=2)and(b3(j*13,(a.elapsed or 0)+77,100)<=45)if et then return'full',c('–ë[O˘AJfVF‘‡X~… V')end
return'open',c('¿i¡]f‹K(J S)')end
function h.findNearestClinics()local A={}local bO,bP=l.xy(a.hero)for j,g in ipairs(l.Cities())do
if not g.ghost and g.services and g.services[3]and g.services[3].open>0 then
local bB,bC=l.xy(g.cells[1])local ds=math.abs(bO-bB)+math.abs(bP-bC)local b5=l.routeSteps(g.cells[1])local H=l.routeCost(g.cells[1])A[#A+1]={cid=j,city=g,dist=ds,steps=b5,cost=H,hex=g.cells[1]}end
end
table.sort(A,function(E,r)return(E.cost or 9999)<(r.cost or 9999)end)
return A
end
function h.visitClinic(j)local d=a.person;local B,P=h.localClinicState(j)if B~='open'then return false,P end
local ak=6+(d.illness or 0)*4
if d.cash<ak then return false,c('¿i¡]DK')..a.dollars(ak)end
if h.visitDay==a.elapsed then return false,c('ˆJRq‡X~ÔCfP.')end
if not a.Week.spend(120)then return false,a.err end
return o.tx(function()h.visitDay=a.elapsed
d.cash=d.cash-ak
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
Q.heal(d,12)h.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=j,}Y.record(j,'clinic',c('˙ $')..ak,c('˘'),true)return true
end)end
function h.charityVisit(j)local d=a.person;local B,P=h.localClinicState(j)if B~='open'then return false,P end
if(a.elapsed or 0)-h.charityDay<7 then return false,c('–ëŒQ«^Î¡]‚Äî JÈ+Õı.')end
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
return{targetEdu=2,name=c('ˆN~WA(Q…Q)'),classes=8,fee=18}end
elseif al==3 then
if(k.class or 1)>=2 then
return{targetEdu=3,name=c('–†ÙŒeUC@ˇC/ ¸[s'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(k.services and k.services[10]and k.services[10].open>0)then
return{targetEdu=3,name=c('ÿ«^OÂ](EL)'),classes=14,fee=46}end
elseif al==4 then
if k.services and k.services[2]and k.services[2].open>0 then
return{targetEdu=4,name=c('–ì›”De«^–£OÚS÷(ˆ–£–ó)'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(k.power or 0)>=65 and(k.class or 1)>=2 then
return{targetEdu=4,name=c('˛Á˘«^ˆ–£–ó (–òNV)'),classes=20,fee=85}
end
end
return nil
end
function h.findNearestSchools(d6)local A={}local bO,bP=l.xy(a.hero)local dl=l.S(a.hero)for j,g in ipairs(l.Cities())do
if j~=dl and not g.ghost then
local w=h.availableCourse(j,d6)if w then
local bB,bC=l.xy(g.cells[1])
local cn=math.abs(bO-bB)+math.abs(bP-bC)local b5=l.routeSteps(g.cells[1])local H=l.routeCost(g.cells[1])local cu=(g.services and g.services[2]and g.services[2].open>0)and true or false
local eN=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g))or 8
local co=ah and ah.econState and ah.econState(g)A[#A+1]={cid=j,city=g,hex=g.cells[1],distKm=q(5,cn*5),steps=b5,sortKey=(H or(cn*12))-(cu and 8 or 0),crs=w,hasUni=cu,wkRent=eN,econTag=co and co.tag or'',}end
end
end
table.sort(A,function(E,r)return E.sortKey<r.sortKey end)return A
end
function h.enroll(w,a3)local d=a.person
if not w or h.course then return false end
if a3 then
if not(a.Jobs and a.Jobs.current)then return false,c('¯Ôe JfXQP')end
elseif d.cash<w.fee then
return false,c('¯Ô‘AÂq')..a.dollars(w.fee)end
return o.tx(function()if not a3 then d.cash=d.cash-w.fee end
local dT=q(0,(d.stats and d.stats[4]or 5)-5)local a_=q(4,w.classes-dT)
h.course={targetEdu=w.targetEdu,cid=l.S(a.hero)or 1,name=w.name,classesNeed=a_,classesDone=0,missed=0,sponsored=a3 and true or false,bondWeeks=a3 and 8 or 0,fee=w.fee,}if a3 then h.bond={weeks=8,fee=w.fee}end
return true
end)end
function h.onJobQuit()local r,d=h.bond,a.person
if not r or not d then return end
local aj=q(1,D(r.fee*r.weeks/8))local cI=z(d.cash,aj)d.cash=d.cash-cI;d.rentDebt=d.rentDebt or 0
h.bond=nil
if h.course then h.course.sponsored=false end
a.log(c('–£¡'),c('–¶  :  $'..cI..'.'))end
local function cs(w,s)local d=a.person
d.edu=q(d.edu or 1,w.targetEdu)if d.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if w.targetEdu>=4 then a.Odds.grow(6,100)end
end
h.course=nil
local P=c('˛]Le&')..w.name..c('. –ò ')..d.stats[4]..'/10.'a.log(c('˛'),P)if s then s.stopReason=P else a.err=P end
end
function h.accrueLoanDays(n,cl)if not n or n.principal<=0 or cl<=0 then return 0 end
local cd=au(n.principal*n.rate*cl/365.0)n.accruedInt=au((n.accruedInt or 0)+cd)return cd
end
function h.payLoan(n,aB)local d=a.person
if n then aB=z(aB,au((n.principal or 0)+(n.accruedInt or 0)))end
if not n or not d or aB<=0 or d.cash<math.ceil(aB)then return false end
return o.tx(function()local de=math.ceil(aB)d.cash=d.cash-de
local cL=z(n.accruedInt or 0,aB)
n.accruedInt=au((n.accruedInt or 0)-cL)local ei=au(aB-cL)n.principal=q(0,au(n.principal-ei))n.stage=0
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
for u,I in ipairs(h.loans)do if I.kind=='biz'and I.principal>0 then return nil,c('˜YMALSC≈O^sK*Õ.')end end
if a.person.traits and a.person.traits.record then return nil,c('˜ “Dı usK*ÕEh”¡.')end
return ae,x,math.ceil(x*0.0075)end
function h.buyOnCredit(H,bx)local ae,x,an=h.finance(H)local d=a.person
if not ae or d.cash<ae then return false,an end
d.cash=d.cash+x
local v,aI=bx()if not v then d.cash=d.cash-x;return false,aI end
local L=1
for F=#h.loans,1,-1 do if h.loans[F].principal<=0 then table.remove(h.loans,F)end end
for u,I in ipairs(h.loans)do L=q(L,I.id+1)end
h.loans[#h.loans+1]={id=L,country=l.C(a.hero),principal=x*1.0,rate=0.08,accruedInt=0.0,weeklyPay=an,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,aI
end
local function eo(n,s)local ab,a5
for x,b in ipairs(a.Biz.firms)do local t=a.Biz.liquidationValue(b);if not b.illegal and t>(a5 or 0)then ab,a5=x,t end end
if not ab then return end
local bY,d=a.Biz.firms[ab].name,a.person
a.Biz.closeAndSellFirm(ab)
h.payLoan(n,z(d.cash,n.principal+n.accruedInt))if s then s.stopReason=c('–ëu∆M A[BoCÕ&')..bY..'.'end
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
function h.takeLoan(am,ev,eL,ad,dO)local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if not d or not j or not k or k.ghost then return false,c('¯Ôe /TAyj')end
local ct=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local dN=a.Items and next(a.Items.ownedHome)~=nil
for F=#h.loans,1,-1 do if h.loans[F].principal<=0 then table.remove(h.loans,F)end end
for u,I in ipairs(h.loans)do
if I.kind==(ad or'general')then return false,c('–¢W^sKRqÔC…H˜YMALSC‡.')end
end
if ad=='student'then
if not dO and not ct then
return false,c('˛     (   60+)  ')
end
elseif not ct and not dN then
return false,c('–ëu≈÷LÚ¡«^’X @B’È»DeUD')end
if ad~='student'and ad~='family'and am>h.creditLimit()then
return false,c('–ëuZy h[C')..a.dollars(h.creditLimit())
end
return o.tx(function()local L=1
for u,I in ipairs(h.loans)do L=q(L,I.id+1)end
local n={id=L,country=k.country,principal=au(am),rate=ev,accruedInt=0.0,weeklyPay=eL,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=ad or'general',
}h.loans[#h.loans+1]=n
d.cash=d.cash+C(am)return true,n
end)end
function h.arrestChance(bz,c7)local ex=bz and bz.d and bz.d.safe or 5
local J=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return R((c7 or 18)+ex*6-J,5,95)end
function h.mercy(aX)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{C(a.Odds.fame(aX.cid)/5),{' '}},{aX.hasLawyer and 22 or 0,{''}},{aX.speech or 0,{' '}},{a.Odds.has('law')and 15 or 0,{'YOCpWU'}},{-7*z(4,a.Prison and a.Prison.terms or 0),{'∆CGÊ'}}},2,75)
end
function h.commitTheft()local j=l.S(a.hero);local k=l.city(a.hero);local d=a.person
if not j or not k or k.ghost or not d then return false end
if d.energy<20 then return false,c('¯Ô‘f~d20 XGD.')end
if not a.Week.spend(120)then return false,a.err end
return o.tx(function()d.energy=d.energy-10
local bL=12+k.class*8
local by=h.arrestChance(k,20)local U=a.rollHero(100)if U<=by then
h.openCase(j,c('¸'),bL*2,14,3)for u,g in ipairs(Y.contacts)do if g.cid==j then g.trust=q(0,g.trust-18)end end
return false,c('ÿNO! ¯YeEUCJJPDEN€ 3 .')else
d.cash=d.cash+bL
d.stress=R((d.stress or 0)+8,0,100)return true,c('–£ $')..bL
end
end)end
local cb={
hunger={'–£N K[X'},illness={'–£N K[€O'},exhaustion={'¯C◊NMEj'},age={'–£N KÁGD'},violence={'ÛÈU]Õ'},road={'ÛÈj'},
heart={'–£  ˘'},tb={'–£N KNÂ¡p'},ulcer={'–£  '},tumor={'–£  '},sugar={'–£  '},side={'–£N Ke˘S'},
verdict={'¸¡⁄EÎ=„r”'},work={'Û *Jf'},crash={'ÛÈoi'},crime={'Û KzuJSP'},luck={'Û EPL^Ó‰UD'},fire={'Û B‹Cp'},river={'ÛF~≈¡T'},
food={'–£NFfJ√Ii'},rabies={'–£N KeDo'},fall={'ÛFyq‹'},bone={'–£NFL”√IWDı'},}function h.epitaph()local d=a.person
local g=cb[d.deathCause or'exhaustion']or cb.exhaustion
local bN=c(g[1],g[2])if a.ru and d.sex==2 then bN=bN:gsub('^–£–º–µ—Ä([ ,])','–£–º–µ—Ä–ª–∞%1'):gsub('^–ü–æ–≥–∏–± ','–ü–æ–≥–∏–±–ª–∞ '):gsub('^–ö–∞–∑–Ω—ë–Ω','–ö–∞–∑–Ω–µ–Ω–∞')end
return bN..', '..l.shortPlace(a.hero)..', '..Q.age(d)..c(' .')
end
function h.lifeSummary()local d=a.person
local A={}local bM,ab=0,nil
bM=a.Items and#a.Items.allProps()or 0
for u,g in ipairs(Y.contacts)do if not ab or(g.trust or 0)>ab.trust then ab=g end end
A[#A+1]=c('¿GSEy≈&')..C((a.elapsed or 0)/365)..c(' . ')..((a.elapsed or 0)%365)..c(' H–¢z=^Á&')..(d.weeksExp or 0)..c(' .')
A[#A+1]=c('˙DM›&')..a.dollars(d.cash)..(bM>0 and(c('F’=&')..bM)or'')..((a.Biz and#a.Biz.firms>0)and(c('FsÎﬁ&')..#a.Biz.firms)or'')..'.'local cS,bc=0,0
for F,a5 in pairs(d.crafts or{})do if a5>bc then cS,bc=F,a5 end end
if bc>0 then A[#A+1]=c('–õC≈Œ&')..Q.craftName(cS)..' '..bc..'/100.'end
if ab and ab.trust>=30 then A[#A+1]=c('ÛOKBÂ‰V&')..ab.name..'.'end
if a.Past then
local ac={}for y=2,#a.Past.life do local aI=a.Past.life[y];if aI[4]then ac[#ac+1]=aI[2]..': '..aI[3]end end
for y=q(1,#ac-2),#ac do A[#A+1]=ac[y]end
end
if a.Story and a.Story.epitaphLine then local J=a.Story.epitaphLine();if J then A[#A+1]=J end end
return A
end
function h.checkDeathBio()local d=a.person
if d and not d.alive and not h.bioSaved then
h.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;d.job=nil end
local eT=Q.birthYear(d)..'‚Äì'..a.year
local cp=h.epitaph()local aK=table.concat(Q.bioLines(d),'\n')..'\n'..table.concat(h.lifeSummary(),'\n')..'\n'..cp
if cc then cc.saveCompletedBio(d.name,eT,cp,aK)end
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
local cV=a.weekday()if w and cV>=2 and cV<=4 and h.prisonDays<=0 then
if(a.hour or 16)<18 and d.energy>=14 and l.S(a.hero)==w.cid then
d.energy=q(0,d.energy-10)w.classesDone=w.classesDone+1
if w.classesDone>=w.classesNeed then cs(w,s)end
else
w.missed=(w.missed or 0)+1
end
end
local dm=l.C(a.hero)for u,n in ipairs(h.loans)do
if n.principal>0 then
h.accrueLoanDays(n,1)if(a.elapsed or 0)>=n.nextDueDay then
n.nextDueDay=(a.elapsed or 0)+7
if d.cash>=n.weeklyPay then
h.payLoan(n,z(n.principal+n.accruedInt,n.weeklyPay))
else
local aL=dm==n.country
n.stage=(n.stage or 0)+1
if n.stage>=4 and n.kind=='biz'then eo(n,s)elseif n.stage==1 and s then
s.stopReason=c('¿GGe Q¡ EsS&$')..n.weeklyPay..'.'elseif n.stage==3 and s then
s.stopReason=c('–ëu÷N VÚIM=.')elseif n.stage==4 and s then
s.stopReason=c('˜UC≈OCETOB[')elseif n.stage>=5 and aL and n.kind~='family'and h.countryLaw(n.country).debtArrest and h.prisonDays==0 then
h.prisonDays=7;n.stage=2
if a.Prison then a.Prison.enter(7)end
if s then s.stopReason=c('–ê≈D A+√L+OC≈O~AE[r(7 .)')end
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
a.log(c('˜'),c('˜GuWeFd*wXÒ'))
if s then s.stopReason=c('˜GuWeFd*wXÒ')end
end
end
h.checkDeathBio()end
local function dA()local d=a.person;local j=l.S(a.hero)a.header(c('–ì '),c('–ó ')..d.health..'/100 ¬∑ '..Q.illName(d.illness)..(h.recovery and(c(' t*LJrˇ¡ ')..h.recovery.daysLeft..c(' .'))or''))
local i=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,i,464,56,c('¿iﬁIw¡ TDE(…I')..d.meds..')',function()o.tx(function()d.meds=d.meds-1;d.illness=q(0,d.illness-1);Q.heal(d,6)end)end)i=i+64
end
if j then
local B,P=h.localClinicState(j)a.bold(16,i+4,l.title(l.Cities()[j])..': '..P,448,18)i=i+34
if B=='open'then
local ak=6+(d.illness or 0)*4
a.btn(8,i,228,60,c('¸RJrt2  t$')..ak,function()local v,m=h.visitClinic(j);a.err=v and c('ˆJ ›fPRqBYY@ OÒ')or m
end)a.btn(244,i,228,60,c('–ëŒQY~NsIt5 '),function()local v,m=h.charityVisit(j);a.err=v and c('ˆqÎBŒQUHÛJÍL¡Kse+Ò')or m
end)i=i+70
end
end
a.line(14,i,466,i)a.bold(16,i+8,c('˛zC[O˘d’'),448,18)i=i+36
local O=h.findNearestClinics()local x=0
for u,X in ipairs(O)do
if X.cid~=j and x<4 and i+76<=684 then
x=x+1
local dC=X.cost and Q.stepEnergy(d,X.cost)or 999
local bD=(d.illness or 0)>=2 or d.health<=35 or dC>d.energy
a.card(8,i,464,72)a.bold(16,i+8,l.title(X.city),310,19)a.text(16,i+38,(X.steps and(c('WF=&')..X.steps)or c('ZEJLZ'))..(bD and c(' tW]U')or''),316,17)
a.btn(334,i+10,130,52,bD and c('–ë')or c('–ú'),function()a.sel=X.hex
if bD and j then a.open('transit',1)else a.screen='trip'end
end)i=i+80
end
end
if x==0 then a.text(16,i,c('˛z f‹ [O˘ h…U.'),448,18)end
a.bottom(a.go(j and'place'or'hero'))end
local function ek(U)return string.format('%.1f%%',U*100)end
local function bH(bi)local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if j and k and k.ghost then j=nil end
a.header(bi==1 and c('–£¡')or bi==2 and c('–ë')or c('˜  '),j and l.title(k)or nil)
if bi==1 then
local d8=a.ru and{'–≥—Ä–∞–º–æ—Ç–Ω–æ—Å—Ç—å','—à–∫–æ–ª–∞','—É—á–∏–ª–∏—â–µ','—É–Ω–∏–≤–µ—Ä—Å–∏—Ç–µ—Ç'}or{'literacy','school','college','university'}a.text(16,76,c('˙J=O&')..d8[d.edu or 1]..' ('..(d.edu or 1)..c('  4) ¬∑  ')..(d.stats and d.stats[4]or 5),448,18)
local i=106
if h.course then
local g=h.course
local aR=l.Cities()[g.cid]local cN=(j==g.cid)a.bold(16,i,g.name..(aR and(' ¬∑ '..l.title(aR))or''),448,19)a.bar(i+30,c('–ó'),g.classesDone,g.classesNeed)i=a.wrap(cN and c('¿dKEZOTFs]BVÚRGFŒB◊ÈjCB…I14 XGDH¿GˇU&')..g.missed..'.'
or c('ˆdMB jA¡&d∆TıﬂH¿GˇU&')..g.missed..'.',i+72,444,24)+8
if cN then
a.btn(8,i,464,58,c('–ó  ¬∑ 2 , 16  ¬∑ +1 '),function()
if h.lastSelfStudyDay==a.elapsed then a.err=c('˜‡XRdÔCpOM√.');return end
if d.energy<24 then a.err=c('¯Ô‘f~d24 XGD.');return end
if not a.Week.spend(120)then return end
h.lastSelfStudyDay=a.elapsed or 0
d.energy=q(0,d.energy-16)g.classesDone=g.classesDone+1
if g.classesDone>=g.classesNeed then cs(g)end
end)elseif j and h.availableCourse(j,g.targetEdu)then
a.btn(8,i,464,58,c('¿N…√IıAt$12'),function()
if d.cash<12 then a.err=c('¯ $12.');return end
o.tx(function()d.cash=d.cash-12;g.cid=j end)end)elseif aR then
a.btn(8,i,464,58,c('¿I»JU&')..l.title(aR),function()a.sel=aR.cells[1];a.screen='trip'end)
end
a.btn(8,i+66,464,54,c('–ëGÏ¡'),function()a.confirm(c('–ëGÏ¡?'),c('¿Ge«Cpﬁ~BQAAÂq∆.'),function()o.tx(function()h.course=nil end)end,c('–ë'))
end)if h.bond then a.wrap(c('¸qQ@ JfXQP&fJf ˇ¡ ')..h.bond.weeks..c(' +.FYCÚÃI‰DIQ.'),i+134,444,24)end
elseif(d.edu or 1)>=4 then
i=a.wrap(c('ˆC»J=OCLUHˆ]f‹d…AJFıiD=F¡« BÊG.'),i,444,26)+10
if j and k.services and k.services[2]and k.services[2].open>0 then
a.btn(8,i,464,60,c('¿JÂ]BOÚSVCt$35F3 F16 @'),function()if h.lastSelfStudyDay==a.elapsed then a.err=c('¯A‡X~QKYÊ.');return end
if d.cash<35 or d.energy<20 then a.err=c('¯Ô‘$35 B20 XGD.');return end
if not a.Week.spend(180)then return end
h.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
Q.gainCraft(d,13,5);Q.gainCraft(d,14,3)end)end
else
local al=(d.edu or 1)+1
local w=j and h.availableCourse(j,al)if w then
a.bold(16,i,w.name,448,20)i=a.wrap(c('–ó: ')..w.classes..c(',   ,   . –ú ˇ  . ¿   +1.'),i+30,444,24)+8
a.btn(8,i,464,60,c('ÿ√QÌBQÏt$')..w.fee,function()local v,m=h.enroll(w,false);a.err=not v and m or nil
end)i=i+68
if a.Jobs and a.Jobs.current then
a.btn(8,i,464,60,c('¿DIQKJfXQPIt8 +ÕIÁ'),function()
local v,m=h.enroll(w,true);a.err=not v and m or nil
end)i=i+68
end
elseif j then
i=a.wrap((al==4 and c('–£OÚSV')or al==3 and c('–£ˇ')or c('–®'))..c('  .'),i,444,26)+4
end
local aL=h.findNearestSchools(w and 4 or al)if not(w and al==4)and#aL>0 then
a.bold(16,i+6,w and c('–ìC…IOÚSV:')or c('–ëœCj”FCQ:'),448,18)
i=i+34
for y=1,z(4,#aL)do
if i+72<=772 then
local J=aL[y]a.card(8,i,464,70)a.bold(16,i+8,l.title(J.city)..' ¬∑ ~'..J.distKm..c(' '),320,19)a.text(16,i+38,c(' $')..J.crs.fee..c(' tWQA$')..J.wkRent..c('/ ¬∑ ')..J.econTag,320,17)
a.btn(340,i+9,124,52,c('–ú'),function()a.sel=J.hex;a.screen='trip'end)i=i+78
end
end
elseif not w and#aL==0 then
a.wrap(c('¯CLœDB—çZrhQHÿOCL&Wdf‹oıÌBp‹oıﬂ.'),i+8,444,24)
end
end
elseif bi==2 then
local i=74
local cf=false
for u,n in ipairs(h.loans)do
if n.principal>0 and i<480 then
cf=true
local a4=n.principal+n.accruedInt
a.card(8,i,464,112)a.bold(16,i+6,(n.kind=='family'and c('˜Ù«^[')or n.kind=='student'and c('–£ ¡')or n.kind=='biz'and c('¸sK*Õ')or c('¸'))..' ¬∑ '..(a4<10000 and string.format('$%.2f',a4)or a.dollars(math.ceil(a4))),444,20)
local eA=({[0]=c('QByG'),c('∆GT'),c('ZGC√ET'),c('NOC M='),c('≈OC”')})[z(4,n.stage or 0)]a.text(16,i+34,ek(n.rate)..c('ÈX t')..a.money(n.weeklyPay)..c('/ ¬∑ ')..eA,444,17)
a.btn(14,i+60,224,46,c('ˆ ')..a.money(q(25,n.weeklyPay*4)),function()if not h.payLoan(n,q(25,n.weeklyPay*4))then a.err=c('¯CQ÷+.')end
end)a.btn(242,i+60,224,46,c('ÿ‹IŒ'),function()
if not h.payLoan(n,a4)then a.err=c('¯ ')..a.dollars(math.ceil(a4))end
end)i=i+120
end
end
if not cf then a.text(16,i+4,c('¸sS= RqV.'),448,18);i=i+32 end
if j then
local N=h.creditLimit()i=a.wrap(N>0 and c('–ëuZy E')..a.dollars(N)..c(' L 10,4%ÈX.')
or c('–ë€ JfFÕA@B’Au”¡KZE«^p¡.'),i+4,444,24)+8
local t=8
local function b2(x)local J=10;while x/J>=100 do J=J*10 end;return C(x/J)*J end
for u,V in ipairs(N>4000 and{b2(N/4),b2(N/2),b2(N)}or{100,400,1000})do
if V<=N then
a.btn(t,i,149,60,a.money(V),function()local an=math.ceil(V*(V>4000 and 0.01 or 0.025))a.confirm(c('ˆﬁIsK')..a.dollars(V)..'?',c('¿¡ ')..a.dollars(an)..c('È+ÕıF10,4% X=H¿›C¡ ∆GuuNo÷VÚIM=.'),function()
local v,m=h.takeLoan(V,0.104,an,'general',false);a.err=not v and m or nil
end,c('ˆ'))end)t=t+157
end
end
if t>8 then i=i+70 end
a.btn(8,i,464,60,c('–£«^p¡]$120 t7,5% t$8È+Õı'),function()
local az=false
for u,g in ipairs(Y.contacts)do if(g.trust or 0)>=60 then az=true end end
local v,m=h.takeLoan(120,0.075,8,'student',az);a.err=not v and m or nil
end)else
a.text(16,i+8,c('–ëu…IZEyjÒ'),448,18)end
else
local bb=h.countryLaw(l.C(a.hero))local i=76
a.btn(284,68,188,44,c('¸XqDJ«'),a.go('law_code'))a.bold(16,i,l.title(l.Countries()[l.C(a.hero)]or{})or'',260,20)i=a.wrap((bb.betRule==0 and c('˜ŸBJ≈eH')or bb.betRule==1 and c('˜ŸBZEEœ˘eH')or c('˜ŸBp≈ˇeH'))
..(bb.debtArrest and c('–óA[B“KLÏ*+ÕıH')or c('–óA[BhıH'))..(bb.courtIndep>=7 and c('˜ +p√FwTK‰DEL“V.')or c('˜ p√F*wQAYdM.')),i+38,444,24)+10
if h.legalCase then
local aX=h.legalCase
i=a.Code.card(aX,i)end
if j then
a.btn(8,i,464,60,c('–¢¡«CÕ'),a.go('street'))end
end
a.bottom(a.go(j and'place'or'deals'))end
local function dv()local d=a.person
if not d then a.screen='start';return end
a.header(c('–ñ '))a.bold(16,92,d.name,448,30)a.text(16,134,Q.birthYear(d)..'‚Äì'..a.year,448,22)local i=a.wrap((h.epitaph()..'.'):gsub('%.%.$','.')..(d.deathNote and' '..d.deathNote or''),172,444,26)+8
a.line(14,i,466,i);i=i+10
for u,J in ipairs(h.lifeSummary())do i=a.wrap(J,i,444,26)+8 end
local cB=Q.bioLines(d)local cv=a.Family and#a.Family.heirs()or 0
for y=1,#cB do if i<(cv>0 and 420 or 500)then i=a.wrap(cB[y],i,444,22,2)+6 end end
if cv>0 then a.btn(8,496,464,64,c('¿G[ÏAw‡E≈¡T'),a.go('heir'))end
a.btn(8,568,464,64,c('¯ Uı '),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,c('–ó —Ñ'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,c('¯AÀ«^—çJ'),function()a.inGame=false;a.screen='start'end)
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
local cR,j,at,dh,df,bX,ez=aT:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if cR then
h.course={targetEdu=tonumber(cR),cid=tonumber(j),name=aw(at),classesNeed=tonumber(dh),classesDone=tonumber(df),missed=tonumber(bX),sponsored=ez=='1'}
end
end
for av in(d_ or''):gmatch('[^,]+')do
local L,di,eq,ew,c1,eO,d9,B,dU=av:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if L then
h.loans[#h.loans+1]={id=tonumber(L),country=tonumber(di),principal=tonumber(eq),rate=tonumber(ew),
accruedInt=tonumber(c1),weeklyPay=tonumber(eO),nextDueDay=tonumber(d9),stage=tonumber(B),kind=dU}end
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
W[#W+1]={c('¸: ')..a.dollars(math.ceil(I.principal+I.accruedInt)),function()a.open('bank',1)end}
break
end
end
if h.course then
W[#W+1]={c('–£¡: ')..h.course.classesDone..'/'..h.course.classesNeed,function()a.open('edu_law',1)end}end
if h.legalCase then
W[#W+1]={c('˜  ')..q(0,h.legalCase.dueDay-(a.elapsed or 0))..c(' .: ')..h.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=dA,edu_law=function()bH(1)end,bank=function()bH(2)end,law=function()bH(3)end,bio_end=dv,},})
end
do
local a=o.V
local C,z,q,D,R=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,aq,aw=a.L,a.esc,a.unesc
local l,ah=a.World,a.Civic
local K={{1,'–†—ã–Ω–æ—á–Ω—ã–π –ª–∞—Ä—ë–∫','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'–ú–∞–≥–∞–∑–∏–Ω','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'–ú–∞—Å—Ç–µ—Ä—Å–∫–∞—è','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'–§–∞–±—Ä–∏–∫–∞','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'–ü—Ä–æ–º—ã—à–ª–µ–Ω–Ω—ã–π –∑–∞–≤–æ–¥','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ç–æ—Ç–∞–ª–∏–∑–∞—Ç–æ—Ä','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'–†–æ—Å—Ç–æ–≤—â–∏—á–µ—Å–∫–∞—è –∫–∞—Å—Å–∞','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'–ü–æ–¥–ø–æ–ª—å–Ω—ã–π —Ü–µ—Ö','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'–£–Ω–∏–≤–µ—Ä–º–∞–≥','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local a6={1,1,2,10,40,1,1,2,10}local bq={{1,'–ú–µ—Ç–∞–ª–ª–æ–æ–±—Ä–∞–±–æ—Ç–∫–∞','Metalworks','–ß—É–≥—É–Ω, –ø—Ä–æ–∫–∞—Ç –∏ –º–µ–¥—å','Cast iron, steel & copper',{'–ö–∞—Å—Ç—Ä—é–ª–∏ –∏ –ø–æ—Å—É–¥–∞','–û—Ç–æ–ø–∏—Ç–µ–ª—å–Ω—ã–µ –±–∞—Ç–∞—Ä–µ–∏','–ò–Ω—Å—Ç—Ä—É–º–µ–Ω—Ç –∏ —Å—Ç–∞–Ω–∫–∏'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'–¢–µ–∫—Å—Ç–∏–ª—å –∏ –∫–æ–∂–∞','Textiles & Leather','–•–ª–æ–ø–æ–∫, —à–µ—Ä—Å—Ç—å –∏ –∫–æ–∂–∞','Cotton, wool & hides',{'–ü–æ—Å—Ç–µ–ª—å–Ω–æ–µ –±–µ–ª—å—ë','–í–µ—Ä—Ö–Ω—è—è –æ–¥–µ–∂–¥–∞','–ö–æ–∂–∞–Ω–∞—è –æ–±—É–≤—å –∏ —Å—É–º–∫–∏'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'–î–µ—Ä–µ–≤–æ –∏ –º–µ–±–µ–ª—å','Wood & Paper','–ö—Ä—É–≥–ª—ã–π –ª–µ—Å –∏ –¥–æ—Å–∫–∏','Timber & planks',{'–¢–∞—Ä–∞ –∏ –¥–æ—Å–∫–∏','–î–æ–º–∞—à–Ω—è—è –º–µ–±–µ–ª—å','–ë—É–º–∞–≥–∞ –∏ –æ—Ç–¥–µ–ª–∫–∞'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'–ü–∏—â–µ–≤–æ–π –∫–æ–º–±–∏–Ω–∞—Ç','Food Processing','–ó–µ—Ä–Ω–æ, —Ä—ã–±–∞ –∏ –º—è—Å–æ','Grain, fish & meat',{'–ú—É–∫–∞, —Ö–ª–µ–± –∏ –∫—Ä—É–ø—ã','–ö–æ–Ω—Å–µ—Ä–≤—ã –∏ –∫–æ–ª–±–∞—Å—ã','–ö–æ–Ω–¥–∏—Ç–µ—Ä—Å–∫–∞—è –∏ –Ω–∞–ø–∏—Ç–∫–∏'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'–≠–ª–µ–∫—Ç—Ä–æ—Ç–µ—Ö–Ω–∏–∫–∞ –∏ –∞–≤—Ç–æ','Electrics & Auto','–°–≤–∏–Ω–µ—Ü, –∫–∞–±–µ–ª—å –∏ —Ä–µ–∑–∏–Ω–∞','Lead, cable & rubber',{'–ê–∫–∫—É–º—É–ª—è—Ç–æ—Ä—ã –∏ –±–∞—Ç–∞—Ä–µ–∏','–ü—Ä–∏–±–æ—Ä—ã –∏ –Ω–∞—Å–æ—Å—ã','–ê–≤—Ç–æ–∑–∞–ø—á–∞—Å—Ç–∏ –∏ –º–æ—Ç–æ—Ä—ã'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local cX={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local ao={{1,'–ú–ª–∞–¥—à–∏–π —É–ø—Ä–∞–≤–ª—è—é—â–∏–π','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'–ù–∞—á–∞–ª—å–Ω–∏–∫ –ø—Ä–æ–∏–∑–≤–æ–¥—Å—Ç–≤–∞','Operations manager',64,44,0.96,1.08,3,0.50},{3,'–ö–æ–º–º–µ—Ä—á–µ—Å–∫–∏–π –¥–∏—Ä–µ–∫—Ç–æ—Ä','Executive director',92,76,0.85,1.22,5,0.25},
}local cZ={'–î–µ–º–ø–∏–Ω–≥ (—Å–±—ã—Ç+)','–†—ã–Ω–æ—á–Ω–∞—è —Ü–µ–Ω–∞','–ü—Ä–µ–º–∏—É–º (–º–∞—Ä–∂–∞+)'}local cY={}local f={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=K,SIZE=a6,
}function f.size(b)return a6[b.fmt]or 1 end
function f.start(cr)local p=K[cr]local x=p[5]*p[6]*p[7]*(cr==9 and 4 or 1)+p[12]*34+20
local J=x>=10000 and 1000 or x>=1000 and 100 or 10
return D(x/J)*J
end
function f.debtLimit(b)return b.illegal and 55 or q(55,D(f.start(b.fmt)*0.4))end
function f.retail(b)return b.fmt<=2 or b.fmt==9 end
local function ay(b)return a.Plant and a.Plant.has(b)end
function f.branchDef(G)return bq[G or 1]or bq[1]end
function f.branchName(G)local r=f.branchDef(G);return c(r[2],r[3])end
function f.rawName(G)local r=f.branchDef(G);return c(r[4],r[5])end
function f.activeProductsLine(b)if b.illegal then return c('–¢+w^»j')end
if ay(b)then return a.Plant.line(b)end
local r=f.branchDef(b.prof or 1)local O=a.ru and r[6]or r[7]local eK=R(b.level or 1,1,3)local A={}for y=1,eK do A[#A+1]=O[y]end
return table.concat(A,' + ')end
function f.nextWorkshopProduct(b)local r=f.branchDef(b.prof or 1)local O=a.ru and r[6]or r[7]local ec=(b.level or 1)+1
return O[ec]or c('–úXNOp˘~œO')end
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
if G==1 and l.oreAt(X)then return true,c('–ú…Y~z”/VM')end
if G==2 and(l.B(X)==3 or l.farmAt(X))then return true,c('–ú…«CÂdBL')end
if G==3 and l.B(X)==1 then return true,c('–ú…Y~Œ@T')end
if G==4 and(l.farmAt(X)or l.B(X)==2)then return true,c('–ú…«C—ÑN')end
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
function f.supplyBase(b)local p=K[b.fmt]or K[1]if b.illegal then return b.unitCost,b.delivery,c('–¢+◊CTM')end
if(b.supplyMode or 0)==0 then return b.unitCost,b.delivery,c('–ë ')end
local bf=(b.mgrTier and ao[b.mgrTier])and ao[b.mgrTier][6]or 1.0
local _=f.scanSupplyChain(b.cid,b.prof or 1)if b.supplyMode==1 then
if _.localOk then
return q(1,D(p[7]*0.75*bf*10)/10),0,c('–ú…UC¡ (-25%)')else
return q(1,D(p[7]*1.12*bf*10)/10),b.delivery,c('¿ˇ (+12%)')end
else
if _.neighborCid then
local bg=l.Cities()[_.neighborCid]
local dP=a.Transit and#a.Transit.vehicles>0
local dq=dP and q(2,D(_.neighborDist*0.6*a6[b.fmt]))or q(5,D(_.neighborDist*1.3*a6[b.fmt]))return q(1,D(p[7]*0.72*bf*10)/10),dq,c('–ó  . ')..l.title(bg)
else
return q(1,D(p[7]*1.08*bf*10)/10),b.delivery,c('˛ ')end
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
function f.hireManager(b,aC)if not b then return false end
return o.tx(function()if not aC then
b.hasManager=false;b.mgrTier=0;b.mgrName='';b.mgrPay=0
else
b.hasManager=true;b.mgrTier=aC.tier;b.mgrName=aC.name;b.mgrPay=aC.salary
a.log(c('¸'),c('ˆ ˚'..b.name..'˝  ıˇ '..aC.name..' ( '..aC.exp..', $'..aC.salary..'/).'))end
return true
end)end
function f.openNew(j,T,dS,dn,dI,bu)
local d=a.person;local k=l.Cities()[j];local p=K[T]if not d or not k or k.ghost or not p then return false,c('¯')end
local cx=dS or 0
local b8=p[4]+cx
if d.cash<b8 then return false,c('¯ ')..a.dollars(b8)end
local dc=l.Countries()[k.country].rate or 5
local bQ=p[13]and not dI
local G=bu or f.chosenBranch or 1
return o.tx(function()d.cash=d.cash-b8
local L=f.nextId;f.nextId=f.nextId+1
local _=f.scanSupplyChain(j,G)
local c8=bu==nil and 0 or((not _.localOk and _.neighborCid)and 2 or 1)local at=dn or((bQ or T==9 or T<=2)and c(p[2],p[3])or(c(p[2],p[3])..' ¬∑ '..f.branchName(G)))local b={id=L,cid=j,fmt=T,prof=G,name=at,cash=cx,stock=0,
unitCost=p[7],sellPrice=p[8],priceMode=2,supplyMode=c8,rent=p[9],delivery=p[10],upkeep=p[11],taxPct=bQ and 0 or R(D(dc*0.25),3,12),workers=bu==nil and p[12]or q(1,p[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=f.start(T),conserved=false,cond=9,level=1,illegal=bQ,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.log then a.log(c('˛'),c('˙: '..at..'  . '..l.title(k)..'.'))end
return true,b
end)end
function f.acquireExisting(j,F,aO,c5)local d=a.person;local k=l.Cities()[j]if not d or not k or k.ghost or not k.business or not k.business[F]then return false,c('˙—äK+’De')end
for u,bI in ipairs(f.firms)do
if bI.cid==j and bI.acqK==F and bI.acqU==aO then return false,c('–£CÎYKo')end
end
local u,u,u,ck,dg=ah.company(k,F,aO)local T=F==13 and 5 or 2
local p=K[T]local br=c5 or D(p[4]*(dg and 0.55 or 1.15)*q(2,ck)/8)if d.cash<br then return false,c('ÿ∆eY~˘Y&')..a.dollars(br)end
local cm=(F==13 and k.items and cX[k.items[1]])or f.chosenBranch or 1
return o.tx(function()d.cash=d.cash-br
local L=f.nextId;f.nextId=f.nextId+1
local at=F==13 and(c('–ó ˚')..l.product(k,1)..'¬ª')or select(2,ah.shopProfile(k,aO))
local b={id=L,cid=j,fmt=T,prof=cm,name=at,cash=f.start(T),stock=D(p[5]*p[6]*0.3),unitCost=p[7],sellPrice=p[8],priceMode=2,supplyMode=1,rent=0,delivery=p[10],upkeep=p[11],taxPct=5,workers=p[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=f.start(T),conserved=false,cond=q(3,ck),level=1,illegal=false,acqK=F,acqU=aO,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.Town then a.Town.touch();a.Town.settle(j)end
if a.log then a.log(c('ÛÂÍÕ'),c('¸ ˚'..at..'˝ (: '..f.branchName(cm)..').'))end
return true,b
end)end
function f.upgradeCost(b)local p=K[b.fmt]or K[1]return D(p[4]*0.60*(b.level or 1))
end
function f.upgradeFirm(b)local d=a.person
if not b or b.cond<=0 then return false,c('¿sÎﬁCp‹Z')end
if(b.level or 1)>=5 then return false,c('ˆC˘ABœOBÔCf‹d(–£.5)!')end
local H=f.upgradeCost(b)
if d.cash<H then return false,c('¯Ô‘yWPC')..a.dollars(H)end
local ea=f.nextWorkshopProduct(b)return o.tx(function()d.cash=d.cash-H
if ay(b)then a.Plant.grow(b)else b.level=(b.level or 1)+1 end
b.cond=z(10,(b.cond or 8)+2)
b.lastEvent=(b.level<=3 and not b.illegal)and c('˙ –¶ ‚Ññ'..b.level..': '..ea..'!')or c('–† ˇ (–£.'..b.level..')!')if a.log then a.log(c('–†'),b.name..' ‚Äî '..b.lastEvent)end
return true
end)end
function f.liquidationValue(b)if not b then return 0 end
local p=K[b.fmt]or K[1]local dE=D(p[4]*(1+((b.level or 1)-1)*0.4)*(q(0,b.cond)/10.0)*0.55)local eC=D((b.stock or 0)*(b.unitCost or 2)*0.8)return q(0,(b.cash or 0)+eC+dE)
end
function f.closeAndSellFirm(ba)local b=f.firms[ba];local d=a.person
if not b or not d then return false end
local aA=f.liquidationValue(b)return o.tx(function()d.cash=d.cash+aA
if a.Under and a.Under.bookie and a.Under.bookie.cid==b.cid and b.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(c('¿G”AÕ'),c('–ó   ˚'..b.name..'˝ ( +$'..aA..').'))end
table.remove(f.firms,ba)f.selIdx=R(f.selIdx,1,q(1,#f.firms))
return true,aA
end)end
function f.transferCash(b,aE)local d=a.person
if not b or not d or aE==0 then return false end
if aE>0 and d.cash<aE then return false,c('¯CQ÷+ÈWP')end
if aE<0 and b.cash<(-aE)then return false,c('ˆ TCÕAeC—çZ^')end
return o.tx(function()d.cash=d.cash-aE
b.cash=b.cash+aE
return true
end)end
function f.buyBatch(b,b1)
if not b or b.cond<=0 or b1<=0 then return false end
local aP=(b.supplyMode or 0)==0 and b.unitCost or select(1,f.effectiveSupplyCosts(b))local H=D(b1*aP)if b.cash<H then return false,c('¯Ô‘yTC')..a.dollars(H)end
return o.tx(function()b.cash=b.cash-H
b.unitCost=aP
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
return{firmId=b.id,title=c('–ß¿È˘rt–¢JArÁT!'),desc=c('¯  ˚'..b.name..'˝ ı     ! –¶ ,    :'),opts={{c('˙ ,     (-$'.. 85*M..')'),function()
o.tx(function()f.payFrom(b,85*M)b.lastEvent=c('˙ÀeEOCJ‡EBpˇSAÁW')a.log(c('–ß¿ *pX'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c('˜     (-$'.. 15*M..',  !)'),function()
o.tx(function()f.payFrom(b,15*M);b.cond=q(1,b.cond-1)b.lastEvent=c('–¶Rˇ¡⁄fT]L“IJ+U!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(b.cid,c('¯zOCJdz”'),180*M,14,4)
end
a.log(c('˜'),b.name..c('&M»Ay˘ı LÓCJdZT!'))f.pendingEvent=nil
end)end},}}elseif ad==2 then
return{firmId=b.id,title=c('–ß¿ tˆJOCy˘!'),
desc=c('¯   ˚'..b.name..'˝  ! ˙   :'),opts={{c('ˆ    ˇ (-$'.. 70*M..',  )'),function()
o.tx(function()f.payFrom(b,70*M)b.lastEvent=c('¿  , ˘ ¡ (-$'.. 70*M..')')a.log(c('¿'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c('–¢Ï]($0 tiK¡ BLDJ”ıKÁÊ)'),function()
o.tx(function()b.stock=0;b.cond=q(1,b.cond-3)b.lastEvent=c('˜„P À FÁB»„PB(-3 D.)!')a.log(c('¿'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}else
return{firmId=b.id,title=c('¸—ÑœKt–£GAÁBJ'),desc=c('˜ ˚'..b.name..'˝ ı   $'.. 40*M..'  ¡ ,   :'),
opts={{c('ˆ ı  (-$'.. 40*M..',  +20%)'),function()o.tx(function()f.payFrom(b,40*M);b.boost=1
b.lastEvent=c('¿≈RÀ*‚Äî iA◊LOAÀ!')
f.pendingEvent=nil
end)end},{c('–ñ¡DEfT (∆D^˘A*+Õı!)'),function()o.tx(function()b.idle=1
b.lastEvent=c('–¶ ∆DK+Õı -ApD=Ê!')
a.log(c('˜'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}end
end
function f.bankrupt(b,s)b.cond=0;b.stock=0;b.conserved=true
b.lastEvent=c('˛ ˚'..b.name..'˝ .')a.log(c('–ë'),b.lastEvent)
if s then s.stopReason=b.lastEvent end
end
function f.reopen(b)return 30*f.size(b)end
function f.setConserved(b,ef)local d=a.person
if ef then return o.tx(function()b.conserved=true;b.rest=0;b.lastEvent=c('˛PEpjU&JX= V.');return true end)end
if b.cond<2 then return false,c('˜YMA≈“&»z=OCJS.')end
local g=f.reopen(b)if d.cash<g then return false,c('¯ ')..a.dollars(g)..'.'end
return o.tx(function()d.cash=d.cash-g;b.conserved=false;b.lastEvent=c('˛PEUAf‹Z.');return true end)
end
function f.repairCost(b)return q(8,D((K[b.fmt]or K[1])[4]*0.05))end
function f.repair(b)local d,g=a.person,f.repairCost(b)if b.cond>=10 then return false,c('˙z=OCyLÒ')end
if d.cash+q(0,b.cash)<g then return false,c('¯ ')..a.dollars(g)end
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
b.lastEvent=c('¯WR…BÕ&JXd-$')..aj
if s then s.bizProfit=(s.bizProfit or 0)-aj end
if b.cash<-f.debtLimit(b)then f.bankrupt(b,s)end
return b.lastProfit
end
local p=K[b.fmt]or K[1]
local aa=f.optimalStaff(b)local cT=p[6]local B=S==nil and ay(b)and a.Plant.stats(b)or nil
local bU=B and B.cap or aa*cT
local cH=(not b.hasManager and l.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local a9=z(aa,(b.workers or 0)-(S==nil and a.Works and a.Works.away(b)or 0)+cH)if S~=nil and a9==0 then a9=aa end
local aW=B and C(bU*a9/aa)or a9*cT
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
local ap,aJ=b.unitCost,b.delivery
if S==nil then
ap,aJ=f.effectiveSupplyCosts(b)if B then aJ=C(aJ*B.del)end
if a.Town and a.Town.store(b)then aJ=C(aJ/2)end
if b.illegal then
local eu=f.raidRiskPct(b)if a.rollHero(100)<=eu then
local cO=q(0,b.cash)b.cash=0;b.stock=0;b.cond=q(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-cO
b.lastEvent=c('˙–ë–õ–êˆ–ê ¿˙–õ–ò–¶–ò–ò! –ò—ä $'..cO..'!')
a.log(c('˙'),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c('¯P‡M«^∆P'),90+(b.level or 1)*30,21,3)end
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
if cH==1 and a.person and b.stock<aW*0.5 then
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
local cE=1.0
if S==nil then
local dZ=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local eF=dZ>14 and 0.82 or 1.0
local cF=a.rollHero(100)cE=(cF<=20 and 0.50 or cF>=82 and 1.25 or 1.0)*eF
end
local c6=S or C((B and B.dem or bU)*cE*ep*d5*ax)local aN=z(bd,q(0,c6))local cj=D(aN*b.unitCost)
b.stock=b.stock-aN
local a2=D(aN*ey)local bp=f.workerWeeklyWage(b)local bR=(b.workers or 0)*bp+(b.hasManager and(b.mgrPay or 30)or 0)local eE=b.illegal and 0 or D(a2*(b.taxPct or 5)/100.0)local dr=aN>0 and(S~=nil and b.delivery or aJ)or 0
local aV=bR+b.rent+dr+b.upkeep+eE+(B and B.keep or 0)b.lastTax=nil
if S==nil and not b.illegal then
local az,M=a2-cj-aV,f.size(b)local x=D(q(0,az-250*M)*0.25+q(0,az-1000*M)*0.2)if x>0 then aV=aV+x;b.lastTax=x end
end
b.cash=b.cash+a2-aV
b.lastSales=a2
b.lastProfit=a2-cj-aV
if S==nil then
if aN==0 and(b.workers or 0)>0 then
b.lastEvent=c('¿:    ,  –ó¿  (-$'..bR..') !')
elseif(b.workers or 0)>aa then
b.lastEvent=c('–õ : '..((b.workers or 0)-aa)..' . ( –§˙–¢)!')elseif(b.level or 1)>=2 and be<1.0 then
b.lastEvent=c('–¶ '..b.level..',   ıˇ ( ¸¿˛)!')
else
b.lastEvent=c('¿ '..aN..' . ¬∑ –§˙–¢ -$'..bR)end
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
function f.getOwnedOverride(j,F,aO)for u,b in ipairs(f.firms)do
if b.cid==j and b.acqK==F and b.acqU==aO and b.cond>0 then
return{annualSales=(b.lastSales or 0)*312,condition=b.cond}
end
end
return nil
end
function f.getNewFirmsCityDelta(j,dj)local bJ,bK=0,0
for u,b in ipairs(f.firms)do
if b.cid==j and b.acqK==0 and not b.illegal and not b.conserved and b.cond>0 then
local ce=(b.lastSales or 0)*312
bJ=bJ+ce
bK=bK+C(ce*(dj or 5)/100)end
end
return bJ,bK
end
local function aG(dG)return function()local v,m=dG();a.err=not v and m or nil end end
local function dz()local j=l.S(a.hero);local k=l.city(a.hero);local d=a.person
if j and k and k.ghost then j=nil end
a.header(c('˜¡ '),c('¸¡ ')..a.dollars(d.cash))a.tabs({c('–ú¡'),c('˙'),c('¿')})if a.filter==1 then
if#f.firms==0 then
a.wrap(c('˜w‡EÕALÍVH¯ “‘qÀÍA$350&⁄WKXUEP=ÍBh≈÷JHˆÀÍ˚˙‹˝.'),216,444,26)else
f.selIdx=R(f.selIdx,1,#f.firms)local b=f.firms[f.selIdx]local aP=f.effectiveSupplyCosts(b)local aa=f.optimalStaff(b)
local bp=f.workerWeeklyWage(b)local ej=(b.workers or 0)*bp+(b.hasManager and(b.mgrPay or 0)or 0)local dL=l.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#f.firms>1 and 330 or 444,20)if#f.firms>1 then
a.btn(358,210,106,40,f.selIdx..' / '..#f.firms..' ‚Ä∫',function()f.selIdx=(f.selIdx%#f.firms)+1 end)
end
a.text(16,240,l.title(dL)..' ¬∑ '..f.activeProductsLine(b),336,17)a.text(16,264,c('¸ ')..a.dollars(b.cash)..c(' ¬∑  ')..b.stock..c(' tA+Õı ')..a.dollars(b.lastProfit),444,18)a.text(16,290,c('–† ')..(b.workers or 0)..c('  ')..aa..(a.Works.away(b)>0 and c(' (*DGC')..a.Works.away(b)..')'or'')..c(' tM=C')..a.dollars(ej)..c(' tÁB')..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c('˛PEp‹ƒBhJfV.')or b.lastEvent~=''and b.lastEvent or c('–òZBLﬁﬂÈL+ÕO.'),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c('˙‹IUAt')..a.dollars(f.reopen(b)),aG(function()return f.setConserved(b,false)end))
a.btn(8,436,464,60,c('–† ¬∑ ')..a.dollars(f.repairCost(b)),aG(function()return f.repair(b)end))a.btn(8,504,464,60,c('¸AB∆”'),a.go('biz_cash'))elseif b.cond>0 then
local aF=aa>=100 and 20 or aa>=20 and 5 or 1
a.btn(8,366,228,54,aF>1 and c('–£: ')..aF or c('–£[ÏJ‡'),function()if(b.workers or 0)>0 then o.tx(function()b.workers=q(0,b.workers-aF)end)end
end)a.btn(244,366,228,54,(aF>1 and c('¯: ')..aF or c('¯'))..' ¬∑ '..a.dollars(bp*aF)..c('/'),function()
if(b.workers or 0)>=aa then a.err=c('–ú… [CV&œO^J^LM deB.');return end
o.tx(function()b.workers=z(aa,(b.workers or 0)+aF)end)end)local cz=f.weekNeed(b)-(b.stock or 0)
local Z=cz>0 and q(5,z(cz,C(q(0,b.cash-1)/aP)))or 0
a.btn(8,428,228,54,Z>0 and c('˜¡: ')..Z..' ¬∑ '..a.dollars(D(Z*aP))or c('˜~QK*+Õı'),aG(function()if Z<=0 then return true end;return f.buyBatch(b,Z)end))
a.btn(244,428,228,54,b.illegal and c('–†√u»Àd')..f.raidRiskPct(b)..'% ‚Ä∫'or(b.supplyMode==1 and c('˜¡&…U')or b.supplyMode==2 and c('˜¡&ÎwU')or c('˜¡: '))..(b.illegal and''or' $'..aP),function()
if b.illegal then a.Ward.risk(b)else o.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,490,228,54,(a.ru and cZ or cY)[b.priceMode or 2],function()o.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)
a.btn(244,490,228,54,b.hasManager and b.mgrName or c('¯ﬁIJıˇ‡'),a.go('biz_mgr'))a.btn(8,552,228,54,c('–† ¬∑ ')..a.dollars(f.repairCost(b)),aG(function()return f.repair(b)end))a.btn(244,552,228,54,c('¸AB∆”'),a.go('biz_cash'))
if ay(b)then
a.btn(8,614,464,58,f.retail(b)and c('–ó”O&fÕdB@Ê')or c('–ó”O&˘AB»z=O'),function()a.Plant.open(b)end)elseif(b.level or 1)<5 then
local eH=f.upgradeCost(b)local cU=((b.level or 1)<3 and not b.illegal and(c('¯ ˘: ')..f.nextWorkshopProduct(b))or c('ËÏ“ˇUD'))..' ¬∑ '..a.dollars(eH)a.btn(8,614,464,58,cU,function()a.confirm(c('ËÏÕ?'),cU..c('HÛY»ﬁÌJCB¡H˜EZGE˘AÃe Jıˇ.'),aG(function()return f.upgradeFirm(b)end),c('–†'))
end)end
a.text(16,684,c('–òZ +ÕBSVﬂÈL+ÕOuG.'),448,17)else
a.btn(8,420,464,60,c('¿G DQBt')..a.dollars(f.liquidationValue(b)),function()f.closeAndSellFirm(f.selIdx)end)
end
end
elseif not j then
a.wrap(c('˙‹IÕE“‘ZEyw]LPO.'),216,444,26)elseif a.filter==2 then
local G=f.chosenBranch or 1
local eU=f.branchDef(G)local _=f.scanSupplyChain(j,G)
a.btn(8,206,464,56,c('˙: ')..f.branchName(G)..'  ‚Ä∫',function()f.chosenBranch=(G%#bq)+1 end)local i=a.wrap(c('˜¡: ')..f.rawName(G)..'. '..(_.localOk and(c('–ïDIyjC(').._.localGood..c(')F*VÚIÒ'))
or _.neighborCid and(c('ˆÏ H')..l.title(l.Cities()[_.neighborCid])..'.')or c('–¢[EÎwUFjÒ')),270,444,23,3)+6
for F,y in ipairs({1,2,3,4,9})do
local p=K[y]local bo=f.start(y)local H=p[4]+bo
local cP=(k.d and k.d.pop or 0)<p[5]*18
a.btn(8,i+(F-1)*60,464,54,c(p[2],p[3])..' ¬∑ '..a.money(H)..(cP and c(' tj M')or'')..(a.Power.needs(y)and(a.Power.granted(j,y,G)and c(' tJ≈U')or c(' tqJ≈OÙ'))or p[12]>0 and(c(' ¬∑  ')..p[12])or c(' ¬∑  ')),function()
if cP then a.err=c('–óŒIhYN¡ÌD[EJ BLÂQPH¯Ôe j Lz+Ò');return end
if a.Power.needs(y)then a.Power.pick={f=y};a.screen='permit';return end
if d.cash<H then f.credit(H,c(p[2],p[3]),function()return f.openNew(j,y,bo,nil,false,G)end);return end
a.confirm(c('˙: ')..c(p[2],p[3])..'?',f.branchName(G)..', '..l.title(k)..'. '..c('–¶ ')..a.dollars(H)..c(',   ')..a.dollars(bo)..c(' KyT&*¡ Bı LÂ.'),function()
local v,m=f.openNew(j,y,bo,nil,false,G)if v then a.filter=1 else a.err=m end
end,c('˙'))end)end
i=i+5*60
if k.business and k.business[13]and k.business[13].count>0 and i+54<=686 then
a.btn(8,i,464,54,c('ˆÂÏpX j”&')..l.product(k,1),function()
local cM=a.Town.plan(j);for y=1,cM.n do local a0=cM[y];if a0.t=='obj'and a0.k==13 and a0.u==1 then a.Owner.go(j,y);return end end
a.err=c('ÿX ÔC∆”.')end)end
else
local i=a.wrap(c('¯M= VFÎIDJH¯ETı +ÕıR“*»Ào&TA∆¡FAoqKSH–†√up√KKJ*BKZFWRdQSÒ'),214,444,25)+10
for ba,T in ipairs({6,7,8})do
local p=K[T]a.btn(8,i+(ba-1)*70,464,62,c(p[2],p[3])..' ¬∑ '..a.dollars(p[4]+f.start(T)),function()
if T==6 and a.Under and a.Under.bookie then a.err=c('¸ZARqÔC….');return end
a.Ward.choose(T)end)end
end
a.bottom(a.go(j and'place'or'hero'))end
function f.credit(H,bY,bx)local d=a.person
local ae,cD,an=a.EduLaw.finance(H)
if H<3000 or not ae or d.cash<ae then
a.err=c('¯CQ÷')..a.dollars(H-d.cash)..'.'..(H>=3000 and(ae and c(' ˆ sKÃ‘w ')..a.dollars(ae)..c('.')or' '..cD)or'');return
end
a.confirm(c('¸ÏysS?'),bY..'. '..c('˜ ')..a.money(ae)..c('Fu”D ')..a.money(cD)..c(' L 8%ÈXFQ¡ ')..a.dollars(an)..c('È+ÕıH¿›CV¡ ∆Guu∆”D Õ.'),function()
o.tx(function()local v,m=a.EduLaw.buyOnCredit(H,bx)if v then a.filter=1;a.navFilter=true;a.screen='business'else a.err=m;return false end
return true
end)end,c('ˆ'))end
local function dy()local b=f.firms[f.selIdx]
if not b then a.screen='business';return end
a.header(c('–£ıˇ'),b.name)local i=a.wrap(c('˜]pÂ÷¡ L √EJ Bs¡KÕFLÍoq+KyjÒ'),74,444,24)+8
local en={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local em={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for y,g in ipairs(f.listManagerCandidates(b.cid,b))do
local aQ=b.hasManager and b.mgrTier==g.tier
a.card(8,i,464,112)a.bold(16,i+8,g.name,320,20)a.text(16,i+36,g.role..' ¬∑ $'..g.salary..c('/'),320,17)a.wrap((a.ru and en or em)[y],i+62,444,20,2)
if aQ then a.text(340,i+16,c(''),120,18,true)else a.btn(340,i+8,124,46,c('¯'),function()f.hireManager(b,g);a.screen='business'end)end
i=i+120
end
if b.hasManager then
a.btn(8,i+4,464,58,c('–£[ÏJıˇ‡'),function()f.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
local function dw()local b=f.firms[f.selIdx];local d=a.person
if not b or not d then a.screen='business';return end
a.header(c('¸ '),b.name)a.bold(16,74,c('ˆ  ')..a.dollars(b.cash)..c('     ')..a.dollars(d.cash),448,22)
a.text(16,112,c('ˆÏyÕ'),448,18)a.text(16,206,c('–ó '),448,18)local ac=f.size(b)>=40 and 100 or f.size(b)>=10 and 20 or 1
for y,E in ipairs({50*ac,250*ac,1000*ac})do
local t=8+(y-1)*158
a.btn(t,136,148,56,'+'..a.Purse.short(E),aG(function()return f.transferCash(b,E)end))
a.btn(t,230,148,56,'-'..a.Purse.short(E),aG(function()return f.transferCash(b,-E)end))end
local b6=q(0,(b.cash or 0)-(b.reserve or f.start(b.fmt)))a.btn(8,296,464,58,c('ÿJI¡ Ú pAt')..a.dollars(b6),function()
if b6>0 then f.transferCash(b,-b6)else a.err=c('˜Ú pAO‡EV.')end
end)a.btn(8,362,228,58,c('–ó: ')..a.Purse.short(b.reserve or f.start(b.fmt))..'  ‚Ä∫',function()local U=b.reserve or f.start(b.fmt)
local x=f.start(b.fmt)o.tx(function()b.reserve=U<x and x or U<x*2 and x*2 or U<x*4 and x*4 or U<x*8 and x*8 or D(x/2)end)end)a.btn(244,362,228,58,c('ˆX Tı +Õı&')..(b.autoDiv and c('')or c('')),function()o.tx(function()b.autoDiv=not b.autoDiv end)
end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c('ÿjÏÕE(€ JX= BÎœ)'),function()f.setConserved(b,true)end)end
local cC=f.liquidationValue(b)a.btn(8,506,464,62,c('¿G ÕEt')..a.dollars(cC),function()
a.confirm(c('¿G Õ?'),b.name..'. '..c('ˆdLSC')..a.dollars(cC)..c('R…CqTHˆNÃIP.'),function()f.closeAndSellFirm(f.selIdx);a.screen='business'
end,c('¿'))end)a.bottom(a.go('business'))end
local function dx()local ar=f.pendingEvent
if not ar then a.screen=#f.firms>0 and'business'or'place';return end
a.header(ar.title)local i=a.wrap(ar.desc,80,444,26)for y,cG in ipairs(ar.opts)do
a.btn(8,q(230,i+22)+(y-1)*84,464,74,cG[1],function()cG[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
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
end,extra=function()local cq={}for u,b in ipairs(f.firms)do cq[b.id]={b=b.boost,i=b.idle,r=b.rest,w=b.wear,e=b.lastEvent}end
local ar=f.pendingEvent
return{z=1,f=cq,ek=ar and ar.kind,ef=ar and ar.firmId,sel=f.selIdx}end,setExtra=function(t)f.selIdx=t.sel or 1
for u,b in ipairs(f.firms)do
if not t.z then f.grow(b)end
local E=t.f and t.f[b.id]if E then b.boost,b.idle,b.rest,b.wear,b.lastEvent=E.b,E.i,E.r,E.w,E.e or''end
if t.ek and b.id==t.ef then f.pendingEvent=bw(b,t.ek);f.pendingEvent.kind=t.ek end
end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(W)if#f.firms>0 then
local b=f.firms[1]W[#W+1]={b.name..': '..c(' ')..a.dollars(b.cash)..' ('..(b.lastProfit>=0 and'+'or'')..a.dollars(b.lastProfit)..c('  .)'),
function()a.open('business',1)end}end
end,screens={business=dz,biz_mgr=dy,biz_cash=dw,biz_event=dx,},})
end
do
local a=o.V
local C,z,q,D,R=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local c,aq,aw,b3=a.L,a.esc,a.unesc,a.roll
local l,ah,Y,Q=a.World,a.Civic,a.Know,a.Hero
local c0={[0]='–ù–µ–∑–∞–≤–∏—Å–∏–º—ã–π','–†—è–¥–æ–≤–æ–π —É—á–∞—Å—Ç–Ω–∏–∫','–ì–ª–∞–≤–∞ –≥—Ä—É–ø–ø—ã','–ì–ª–∞–≤–∞ –≥–æ—Ä–æ–¥–∞','–ì–ª–∞–≤–∞ —Å—Ç—Ä–∞–Ω—ã'}
local c_={}local e={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function e.rankTitle()return(a.ru and c0 or c_)[e.rank or 0]end
function e.placeBet(j,bm,ee,d0)local d=a.person
if not d or bm<=0 or d.cash<bm then return false,c('¯CQ÷wX« +')end
if(a.elapsed or 0)<(e.selfBanUntil or 0)then
return false,c('˛D÷»G[«^p≈K*ÁÊ')end
if e.bookie and e.bookie.cid==j then
return false,c('ˆÀÕ˘ hÁKyw^WZ≈')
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
return o.tx(function()local aM=dJ
if not aM then
local U=a.rollHero(100)
aM=U<=6 and'cancel'or U<=42 and'win'or'loss'end
if aM=='cancel'then
d.cash=d.cash+r.stake
r.status='cancelled'e.lastBetMsg=c('–ú ¡ -  ‚Äî  $'..r.stake..' ˇ¡.')elseif aM=='win'then
local aA=D(r.stake*r.odds10/10.0)d.cash=d.cash+aA
e.betNet4w=(e.betNet4w or 0)+(aA-r.stake)r.status='won'e.lastBetMsg=c('¿˙–ë–ï˛–ê 2:1! ˆ +$'..aA..' ( +$'..(aA-r.stake)..')!')
else
e.betNet4w=(e.betNet4w or 0)-r.stake
r.status='lost'e.lastBetMsg=c('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..r.stake..'  .')end
return true,r.status
end)end
function e.openBookie(j,aY,dd)
local d=a.person
local a8=dd or 60
if a.Biz and a.Biz.openNew then
local v,b=a.Biz.openNew(j,6,a8,aY and c('–ëNT~T')or c('¿XL«^ZMQ„'),aY)if not v then return false,b end
e.bookie={cid=j,licensed=aY and true or false,cash=a8,reserved=0,firmId=b.id}
return true
end
local ak=(aY and 60 or 15)+a8
if not d or d.cash<ak then return false,c('¯ ')..a.dollars(ak)end
return o.tx(function()d.cash=d.cash-ak
e.bookie={cid=j,licensed=aY and true or false,cash=a8,reserved=0}return true
end)end
function e.createPrivateLoan(bl,eh,j,am,eM,cK)local d=a.person
if not d or am<=0 then return false end
local aQ=0
for u,g in ipairs(e.contracts)do
if g.status=='active'then
aQ=aQ+1
if bl=='borrower'and g.role=='borrower'then return false,c('˜YMAÚOC≈O^‰D«^[.')end
end
end
if aQ>=3 then return false,c('¯C[C¡ ’=jyJ.')end
if bl=='lender'and d.cash<am then return false,c('¯CQ÷+ R”Bp·')end
return o.tx(function()
if bl=='lender'then d.cash=d.cash-am else d.cash=d.cash+am end
local L=e.nextCid;e.nextCid=e.nextCid+1
local g={id=L,role=bl,party=eh,cid=j,principal=am,interestAcc=0,wkFee=eM,dueDay=(a.elapsed or 0)+7,
partyCash=cK~=nil and cK or am,status='active',}e.contracts[#e.contracts+1]=g
return true,g
end)end
function e.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function e.applyContractPayment(g,af)local d=a.person
if not g or g.status~='active'or af<=0 then return false end
if g.role=='lender'then
af=z(af,g.partyCash or af)if af<=0 then return false,c('–£ [OÍ+K+')end
elseif d.cash<af then
return false,c('¯CQ÷+')end
return o.tx(function()g.late=0
if g.role=='lender'then
g.partyCash=q(0,(g.partyCash or 0)-af)d.cash=d.cash+af
else
d.cash=d.cash-af
end
local cy=z(g.interestAcc or 0,af)
g.interestAcc=(g.interestAcc or 0)-cy
local er=af-cy
g.principal=q(0,g.principal-er)if g.principal==0 and g.interestAcc==0 then g.status='closed'end
return true,g.principal
end)end
function e.resolveOverdue(g,a7)local d=a.person;if not g or g.status~='active'then return false end
return o.tx(function()if a7=='forgive'then
g.principal=0;g.interestAcc=0;g.status='closed'Y.addContact(g.party,c(''),g.cid,12)elseif a7=='negotiate'then
g.dueDay=(a.elapsed or 0)+7
local cJ=z(g.partyCash or 0,C((g.principal+g.interestAcc)*0.35))
if cJ>0 then e.applyContractPayment(g,cJ)end
elseif a7=='court'then
if d.cash<10 then a.err=c('˜  $10.')end
if d.cash>=10 then
d.cash=d.cash-10
local aS=z(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
end
elseif a7=='intimidate'then
local aS=z(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
Y.addContact(g.party,c(''),g.cid,-35)local k=l.Cities()[g.cid]local c3=(a.EduLaw and a.EduLaw.arrestChance(k,15))or 35
if a.rollHero(100)<=c3 and a.EduLaw then
a.EduLaw.openCase(g.cid,c('ˆ“QPDw'),45,14,3)end
end
return true
end)end
function e.orgCitiesInCountry(aD)local O={}for j,g in ipairs(l.Cities())do
if not g.ghost and g.country==aD and g.class>=2 then O[#O+1]=j end
end
if#O==0 then
for j,g in ipairs(l.Cities())do if not g.ghost and g.country==aD then O[#O+1]=j end end
end
return O
end
function e.joinOrganization(j)if e.rank>0 then return false end
return o.tx(function()e.rank=1;e.orgCid=j;e.endorsements=0
return true
end)end
e.NEED={2,5,9}function e.canPromote()local a_=e.NEED[e.rank]if not a_ then return false,c('ˆCDeBV.')end
if e.endorsements<a_ then return false,c('¯Ô‘◊L+« LzO&')..a_..c('F…I')..e.endorsements end
return true
end
function e.promoteRank(b9,eG)local j=e.orgCid>0 and e.orgCid or l.S(a.hero)or 1
local k=l.Cities()[j]local bA=eG or#e.orgCitiesInCountry(k and k.country or 1)return o.tx(function()
if e.rank==1 and e.endorsements>=2 then
e.rank=2;e.orgTreasury=120;return true
elseif e.rank==2 then
e.rank=3;e.orgTreasury=e.orgTreasury+250;return true
elseif e.rank==3 then
if bA<2 then return false,c('ˆ DJhX*„Op˘~‚ÄîR^J –ìÀAj”')end
local eI=b9 or bA
if eI*2>bA then
e.rank=4;e.orgTreasury=e.orgTreasury+600;e.lastVoteWeek=C((a.elapsed or 0)/7)return true
end
return false,c('¯÷[DA[›= j= DJ«')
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
local c4=(a.EduLaw and a.EduLaw.arrestChance(k,ai=='confirm_kill'and 32 or 16))or 30
local c2=bE or b3(m.id*37,(a.elapsed or 0)+707,100)if c2<=q(6,c4-C(ca/5))and a.EduLaw then
a.EduLaw.openCase(m.cid,ai=='confirm_kill'and c('–¢WC≈DO')or c('¯¡'),120,ai=='confirm_kill'and 60 or 21,3)m.outcome=m.outcome..'+arrested'end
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
P=c('¸sS„dÎB:Rq@BB»@B$6 u[.')else
P=c('–ßD«^[ ∆Ge&Ã‘$')..aj..c(',  .')
end
a.log(c('˛'),P)if s then s.stopReason=P end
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
local u,aM=e.runUnionVote(bk,x-bk)local P=aM=='kept'and c('˜ı LÚ@RqÀw^DJ«.')or c('˜ıRJ zEÀH¸AA≈ÙOÂ.')
a.log(c('˜ı'),P)if s then s.stopReason=P end
end
end
end
local function dB()local d=a.person;local j=l.S(a.hero);local k=l.city(a.hero)if j and k and k.ghost then j=nil end
a.header(c('¸  '))a.tabs({c('˜'),c('–ó'),c('–ì')})
if a.filter==1 then
local aH=a.EduLaw and a.EduLaw.countryLaw(l.C(a.hero))local bs=(a.elapsed or 0)<e.selfBanUntil
a.text(16,210,c('–òZ LÓsO +Õ&')..a.dollars(e.betNet4w)..(bs and(c(' tp≈Kˇ¡ ')..(e.selfBanUntil-a.elapsed)..c(' .'))or''),448,18)
local i=240
if e.lastBetMsg then i=a.wrap(e.lastBetMsg,i,444,24,2)+8 end
if j then
if not bs then
for u,B in ipairs({5,20})do
a.btn(B==5 and 8 or 244,i,228,60,c('˜ $')..B,function()if not a.Week.spend(30)then return end
local v,r=e.placeBet(j,B,24)
if not v then a.err=r else e.settleBet(r)end
end)end
a.text(16,i+66,c('¿»sAQK2,4 uXUFqÎN‘36  100.'),448,16)i=i+94
end
a.btn(8,i,464,58,c('ˆN AT^WZdt$7F3 F9 @'),function()
if e.lastEveningDay==a.elapsed then a.err=c('¯A‡X~*yWZCfJfY.');return end
if d.energy<15 then a.err=c('¯Ô‘f~d15 XGD.');return end
if a.Week.spend(180)then
e.lastEveningDay=a.elapsed
d.cash=d.cash+7;d.energy=d.energy-9
e.lastBetMsg=c('ˆ  : +$7.')end
end)i=i+66
local da=e.bookie
if not da then
a.btn(8,i,464,58,c('˙‹Iwı WZrt$220'),function()
if not aH or aH.betRule~=0 then a.Ward.choose(6);return end
a.confirm(c('˙‹INÂı WZz?'),aH and aH.betRule==0 and c('ˆ —çZ^DJhÁBJ≈e&WZA÷‡MU.')or c('ˆ —çZ^DJh—çƒ+pWU&Tı +ÕıR“*»Ào.'),function()
local v,m=e.openBookie(j,aH and aH.betRule==0,60)if v then a.open('business',1)else a.err=m end
end,c('˙'))end)else
a.btn(8,i,464,58,c('–£JﬁIw^WZG'),function()a.open('business',1)end)end
if not bs then
a.btn(8,i+66,464,54,c('ÿVÏCÁB*28 +'),function()o.tx(function()e.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local O={}for u,g in ipairs(e.contracts)do if g.status=='active'then O[#O+1]=g end end
local i=208
if#O==0 then i=a.wrap(c('˛Dıˇ J√uVH–ßD«^p¡]h≈÷JwF‘B∆ˇ [ OƒhÁV.'),i+4,444,24)+8 end
for u,g in ipairs(O)do
a.card(8,i,464,102)a.bold(16,i+6,g.party..' ¬∑ '..(g.role=='lender'and c('[eR]$')or c('  $'))..(g.principal+g.interestAcc),444,19)a.text(16,i+30,c(' ı +$')..g.wkFee..(g.role=='borrower'and(c(' tGuN€ ')..q(0,g.dueDay-(a.elapsed or 0))..c(' .'))or''),444,16)
if g.role=='lender'then
a.btn(14,i+52,110,44,c('˛.'),function()e.resolveOverdue(g,'negotiate')end)a.btn(128,i+52,110,44,c('˜ $10'),function()e.resolveOverdue(g,'court')end)a.btn(242,i+52,110,44,c('¿'),function()e.resolveOverdue(g,'forgive')end)
a.btn(356,i+52,110,44,c('–£'),function()e.resolveOverdue(g,'intimidate')end)else
local aK=g.principal+g.interestAcc
a.btn(14,i+52,224,44,c('ˆ $')..z(20,aK),function()local v,m=e.applyContractPayment(g,z(20,aK));a.err=not v and m or nil end)
a.btn(242,i+52,224,44,c('–ó: $')..aK,function()local v,m=e.applyContractPayment(g,aK);a.err=not v and m or nil end)end
i=i+110
end
if j and#O<3 then
a.btn(8,i,464,58,c('˛ Tı $60 L $3È+Õı'),function()
local v,m=e.createPrivateLoan('lender',c('¿'),j,60,3,23);a.err=not v and m or nil
end)a.btn(8,i+66,464,58,c('ÿﬁI$50 L $4È+Õı'),function()a.confirm(c('ˆﬁI‰D«^p¡?'),c('ˆdLSC$50H¸ı +Õı [ JD¡K*$4 B√oVÌVÚH–¢B∆GBL ‚Äî AeBÎKœU.'),function()
local v,m=e.createPrivateLoan('borrower',c('–ßDY~T'),j,50,4,200);a.err=not v and m or nil
end,c('ˆ'))end)end
else
a.bold(16,210,e.rankTitle(),448,21)if e.rank>0 then a.text(16,238,c('ÛzORL+U&')..e.endorsements..c(' t»ˇ~TA')..a.dollars(e.orgTreasury),448,17)end
local m=e.mission
if m and m.stage~='done'then
local i=a.wrap(c('ÛzO&')..m.targetNpc..c('. ¿ $')..m.reward..c('H–óŒI“‘LÃI“rBLDIL .'),270,444,24)
if m.stage=='confirm_kill'then
i=a.wrap(c('–≠ƒ+»J“&P=u√€+K jAY‡”.'),i+8,444,24)a.btn(8,i+16,464,64,c('˙TQÌKDo'),function()e.resolveMission('cancel_kill')end)
a.btn(8,i+90,464,64,c('¿XÚÏDw'),function()e.resolveMission('confirm_kill')end)else
local a0={{c('˙'),'abort'},{c('˛=„Sﬂ'),'negotiate'},{c('˜Õ € G'),'nonlethal'},{c('–£...'),'ask_kill'}}
for y,Z in ipairs(a0)do
a.btn(8,i+16+(y-1)*68,464,60,Z[1],function()e.resolveMission(Z[2])local bV=e.mission
if bV and Z[2]~='ask_kill'and d.alive then
a.err=({aborted=c('ˆdfTM√.'),negotiated=c('˛=„@√FL=*QR.'),talks_failed=c('Ë=„ h◊PH–†CUo.'),completed_nonlethal=c('˜ÕUH¿QALY.')})[(bV.outcome or''):gsub('%+arrested','')]or a.err
if(bV.outcome or''):find('arrested',1,true)then a.err=c('ˆqpNM&YYe .')end
end
end)end
end
elseif j then
local bS=7-((a.elapsed or 0)-e.lastMissionDay)a.btn(8,276,464,62,bS>0 and(c('ÛzO^VFpBN€ ')..bS..c(' .'))or c('ˆﬁIUCLzOCt4 F20 @'),function()
if bS>0 then return end
if d.energy<25 then a.err=c('¯Ô‘f~d25 XGD.');return end
if a.Week.spend(240)then d.energy=d.energy-20;e.startMission(j)end
end)if e.rank==0 then
a.btn(8,346,464,62,c('ˆDÏyjÂı z'),function()
a.confirm(c('ˆDÏyz?'),c('ˆ]YÃK” LzOFAqGDADeB‚Äî [ıH¿[˘~B›sB—çƒpVﬁ&=NCYW OSﬂ.'),function()
e.joinOrganization(j)for u,g in ipairs(Y.contacts)do if g.cid==j then g.trust=q(0,(g.trust or 0)-8)end end
end,c('ˆ'))end)else
local v,cW=e.canPromote()a.btn(8,346,464,62,c('¿GÏÓsıˇı De'),function()
if not v then a.err=cW;return end
local dt,dF=e.promoteRank();a.err=not dt and dF or nil
end)if not v then a.text(16,416,cW,448,17)end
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
local cw,db,aT,du,bW=ag:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cw then
local E={}for t in(cw..':'):gmatch('([^:]*):')do E[#E+1]=tonumber(t)or 0 end
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=E[1],E[2],E[3],E[4],E[5],E[6],E[7]end
for av in(db or''):gmatch('[^,]+')do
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
s.stopReason=c('˙UCLzOC≈÷œUE≈O!')
end
end,week_end=eB,extra=function()local cA={}for u,g in ipairs(e.contracts)do cA[g.id]=g.late end
return{b=e.bookie,v=e.lastVoteWeek,m=e.lastMissionDay,e=e.lastEveningDay,s=e.betSeq,late=cA}end,setExtra=function(t)
e.bookie,e.lastVoteWeek,e.lastMissionDay=t.b,t.v or 0,t.m or-99
e.lastEveningDay,e.betSeq=t.e or-1,t.s or 0
for u,g in ipairs(e.contracts)do g.late=t.late and t.late[g.id]or 0 end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(W)
for u,g in ipairs(e.contracts)do
if g.status=='active'then
W[#W+1]={c('˛ #')..g.id..': $'..(g.principal+g.interestAcc),function()a.open('underworld',2)end}break
end
end
if e.mission and e.mission.stage~='done'then
W[#W+1]={c('˜–†˙–ß¯˙&˙UCLzO'),function()a.open('underworld',3)end}
end
end,screens={underworld=dB},})
end
