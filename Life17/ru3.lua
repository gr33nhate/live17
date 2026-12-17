return function()
local g=L17
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aN,aU,aR=b.L,b.esc,b.unesc,b.roll
local m,ai,af,A,bO=b.World,b.Civic,b.Know,b.Hero,b.Store
local function bn(p)return R(p*100+0.5)/100 end
local n={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function n.countryLaw(ba)ba=ba or 1
local cN=(b.seed or 1)+ba*97
local ea=(cN%3)
local eo=(cN%4==0)local ek=Q(4+(cN%6)+(b.year>=1970 and 1 or 0),2,10)return{country=ba,betRule=ea,debtArrest=eo,courtIndep=ek,}end
function n.localClinicState(h)local v=m.Cities()[h]if not v or v.ghost then return'none',d('õÔROAÊãOù')end
local e_=af.visited[h]or af.get(h,'clinic')if not e_ and m.S(b.hero)~=h and not b.debug then
return'unknown',d('Ğ•ÿÁWCÖO (ÄØÓß~AKÏO)')end
local dD=v.services and v.services[3]
if not dD then return'none',d('Ğ‘ãOùiyIV')end
if dD.open<=0 then return'closed',d('ĞœÆ+[ãOùBqæá')end
local fp=(v.d.care<=2)and(aR(h*13,(b.elapsed or 0)+77,100)<=45)if fp then return'full',d('Ğ‘ãOùBN&VFØÎX[ÆWV')end
return'open',d('ÀhÁ &æM(NzT)')end
function n.findNearestClinics(...)return(g.F[3046]or g.cold(3046,function()return b,m end))(...)end
function n.visitClinic(...)return(g.F[3047]or g.cold(3047,function()return g,n,A,af,d,b end))(...)end
function n.charityVisit(...)return(g.F[3048]or g.cold(3048,function()return g,n,A,d,b end))(...)end
function n.availableCourse(...)return(g.F[3049]or g.cold(3049,function()return d,b,m end))(...)end
function n.findNearestSchools(...)return(g.F[3050]or g.cold(3050,function()return ai,n,b,m,r end))(...)end
function n.enroll(...)return(g.F[3051]or g.cold(3051,function()return g,n,d,b,m,r end))(...)end
function n.onJobQuit()local G,a=n.bond,b.person
if not G or not a then return end
local bz=r(1,S(G.fee*G.weeks/8))local bm=M(a.cash,bz)a.cash=a.cash-bm;a.rentDebt=a.rentDebt or 0
n.bond=nil
if n.course then n.course.sponsored=false end
b.log(d('Ğ£Á'),d('Ğ¦  :  $'..bm..'.'))end
local function dg(aB,J)local a=b.person
a.edu=r(a.edu or 1,aB.targetEdu)if a.stats then
b.Odds.grow(4,100);b.Odds.read(15);b.Odds.xp(50)
if aB.targetEdu>=4 then b.Odds.grow(6,100)end
end
n.course=nil
local az=d('ıZÔ@]')..aB.name..d('. Ğ˜ ')..a.stats[4]..'/10.'b.log(d('ı'),az)if J then J.stopReason=az else b.err=az end
end
function n.accrueLoanDays(T,bX)if not T or T.principal<=0 or bX<=0 then return 0 end
local aL=bn(T.principal*T.rate*bX/365.0)T.accruedInt=bn((T.accruedInt or 0)+aL)return aL
end
function n.payLoan(...)return(g.F[3052]or g.cold(3052,function()return g,b,r,M,bn end))(...)end
function n.creditLimit(...)return(g.F[3053]or g.cold(3053,function()return n,b,R,r end))(...)end
function n.finance(aM)
local dy=math.ceil(aM*0.4);local i=aM-dy
for w,aa in ipairs(n.loans)do if aa.kind=='biz'and aa.principal>0 then return nil,d('÷+JBKfTCO*=MoR.')end end
if b.person.traits and b.person.traits.record then return nil,d('÷^àö ñí=MoREÅŞÁ.')end
return dy,i,math.ceil(i*0.0075)end
function n.buyOnCredit(...)return(g.F[3054]or g.cold(3054,function()return n,b,m,r end))(...)end
local function fm(T,J)local ao,z
for i,e in ipairs(b.Biz.firms)do local p=b.Biz.liquidationValue(e);if not e.illegal and p>(z or 0)then ao,z=i,p end end
if not ao then return end
local aC,a=b.Biz.firms[ao].name,b.person
b.Biz.closeAndSellFirm(ao)
n.payLoan(T,M(a.cash,T.principal+T.accruedInt))if J then J.stopReason=d('Ğ‘ñuHJ BYAÉCR]')..aC..'.'end
end
function n.garnish(aj)local cQ=0
for w,T in ipairs(n.loans)do
if T.principal>0 and(T.stage or 0)>=3 then
local p=M(R(aj/4),math.ceil(T.principal+T.accruedInt))if p>0 then
local y=M(T.accruedInt,p)T.accruedInt=bn(T.accruedInt-y)T.principal=r(0,bn(T.principal-(p-y)))cQ=cQ+p
end
break
end
end
return cQ
end
function n.takeLoan(...)return(g.F[3055]or g.cold(3055,function()return g,n,d,b,m,R,r,bn end))(...)end
function n.arrestChance(ck,d9)local fw=ck and ck.d and ck.d.safe or 5
local c=b.Odds and b.person and b.person.stats and(b.Odds.s(4)-5)*3+(b.Odds.s(6)-5)*2+(b.Odds.s(3)-5)*2 or 0
return Q((d9 or 18)+fw*6-c,5,95)end
function n.mercy(cw)return b.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{R(b.Odds.fame(cw.cid)/5),{' '}},{cw.hasLawyer and 22 or 0,{''}},{cw.speech or 0,{' '}},{b.Odds.has('law')and 15 or 0,{'+OCqÃU'}},{-7*M(4,b.Prison and b.Prison.terms or 0),{'ÓCHç'}}},2,75)
end
function n.commitTheft(...)return(g.F[3056]or g.cold(3056,function()return g,n,af,d,b,m,Q,r end))(...)end
local cY={
hunger={'Ğ£L MYX'},illness={'Ğ£L MYÕO'},exhaustion={'øCÖLJEe'},age={'Ğ£L MDHD'},violence={'ÀP fZzR'},road={'ÀPze'},
heart={'Ğ£  ù'},tb={'Ğ£L MLËÁq'},ulcer={'Ğ£  '},tumor={'Ğ£  '},sugar={'Ğ£  '},side={'Ğ£L M@ùT'},
verdict={'şÁuEhUp^Ş'},work={'ÀWBN&'},crash={'À  '},crime={'À MÇíNTR'},luck={'ÀuERK^dD'},fire={'ÀuAæCq'},river={'ÀFf[ÁS'},
food={'Ğ£LF&NrIhj'},rabies={'Ğ£L M@DÉ'},fall={'À,   '},bone={'Ğ£LFKŞrIÃDö'},}function n.epitaph()local a=b.person
local j=cY[a.deathCause or'exhaustion']or cY.exhaustion
local cu=d(j[1],j[2])if b.ru and a.sex==2 then cu=cu:gsub('^Ğ£Ğ¼ĞµÑ€([ ,])','Ğ£Ğ¼ĞµÑ€Ğ»Ğ°%1'):gsub('^ĞŸĞ¾Ğ³Ğ¸Ğ± ','ĞŸĞ¾Ğ³Ğ¸Ğ±Ğ»Ğ° '):gsub('^ĞšĞ°Ğ·Ğ½Ñ‘Ğ½','ĞšĞ°Ğ·Ğ½ĞµĞ½Ğ°')end
return cu..', '..m.shortPlace(b.hero)..', '..A.age(a)..d(' .')
end
function n.lifeSummary()local a=b.person
local B={}local ct,ao=0,nil
ct=b.Items and#b.Items.allProps()or 0
for w,j in ipairs(af.contacts)do if not ao or(j.trust or 0)>ao.trust then ao=j end end
B[#B+1]=d('ÀHTEå]')..R((b.elapsed or 0)/365)..d(' . ')..((b.elapsed or 0)%365)..d('zGĞ¢ÇU*D]')..(a.weeksExp or 0)..d(' .')
B[#B+1]=d('úDJÙ]')..b.dollars(a.cash)..(ct>0 and(d('FZU]')..ct)or'')..((b.Biz and#b.Biz.firms>0)and(d('F=hÚ]')..#b.Biz.firms)or'')..'.'local aF,b_=0,0
for f,z in pairs(a.crafts or{})do if z>b_ then aF,b_=f,z end end
if b_>0 then B[#B+1]=d('Ğ›Csy]')..A.craftName(aF)..' '..b_..'/100.'end
if ao and ao.trust>=30 then B[#B+1]=d('ÀZOMAËV]')..ao.name..'.'end
if b.Past then
local a6={}for y=2,#b.Past.life do local C=b.Past.life[y];if C[4]then a6[#a6+1]=C[2]..': '..C[3]end end
for y=r(1,#a6-2),#a6 do B[#B+1]=a6[y]end
end
if b.Story and b.Story.epitaphLine then local c=b.Story.epitaphLine();if c then B[#B+1]=c end end
return B
end
function n.checkDeathBio()local a=b.person
if a and not a.alive and not n.bioSaved then
n.bioSaved=true
if b.Jobs and b.Jobs.current then b.Jobs.current=nil;a.job=nil end
local fT=A.birthYear(a)..'â€“'..b.year
local da=n.epitaph()local eT=table.concat(A.bioLines(a),'\n')..'\n'..table.concat(n.lifeSummary(),'\n')..'\n'..da
if bO then bO.saveCompletedBio(a.name,fT,da,eT)end
b.dirty=true
b.screen='bio_end'end
end
local function fg(a,J)if n.recovery then
n.recovery.daysLeft=n.recovery.daysLeft-1
A.heal(a,3)if n.recovery.daysLeft<=0 then
a.illness=0
n.recovery=nil
end
end
local aB=n.course
local dJ=b.weekday()if aB and dJ>=2 and dJ<=4 and n.prisonDays<=0 then
if(b.hour or 16)<18 and a.energy>=14 and m.S(b.hero)==aB.cid then
a.energy=r(0,a.energy-10)aB.classesDone=aB.classesDone+1
if aB.classesDone>=aB.classesNeed then dg(aB,J)end
else
aB.missed=(aB.missed or 0)+1
end
end
local el=m.C(b.hero)for w,T in ipairs(n.loans)do
if T.principal>0 then
n.accrueLoanDays(T,1)if(b.elapsed or 0)>=T.nextDueDay then
T.nextDueDay=(b.elapsed or 0)+7
if a.cash>=T.weeklyPay then
n.payLoan(T,M(T.principal+T.accruedInt,T.weeklyPay))
else
local cC=el==T.country
T.stage=(T.stage or 0)+1
if T.stage>=4 and T.kind=='biz'then fm(T,J)elseif T.stage==1 and J then
J.stopReason=d('ÀHH@uQÁuE=T]$')..T.weeklyPay..'.'elseif T.stage==3 and J then
J.stopReason=d('Ğ‘ñíÊLÈVêIJUñ.')elseif T.stage==4 and J then
J.stopReason=d('÷dCOCESOAY')elseif T.stage>=5 and cC and T.kind~='family'and n.countryLaw(T.country).debtArrest and n.prisonDays==0 then
n.prisonDays=7;T.stage=2
if b.Prison then b.Prison.enter(7)end
if J then J.stopReason=d('ĞÆ BrKOCO^BEY (7z.)')end
end
end
end
end
end
if n.prisonDays>0 then b.Code.day(a,J);if not a.alive then return end
else n.hearing(a,J)end
if n.prisonDays>0 then
n.prisonDays=n.prisonDays-1
n.servedDays=(n.servedDays or 0)+1
a.stress=Q((a.stress or 0)+2,0,100)if n.prisonDays==0 then
b.log(d('÷'),d('÷HíÃ@FÖWBwXô'))
if J then J.stopReason=d('÷HíÃ@FÖWBwXô')end
end
end
n.checkDeathBio()end
local function ey(...)return(g.F[3057]or g.cold(3057,function()return g,n,A,d,b,m,r end))(...)end
local function fj(Y)return string.format('%.1f%%',Y*100)end
local function cm(...)return(g.F[3058]or g.cold(3058,function()return g,n,A,af,d,b,m,R,dg,r,M,fj end))(...)end
local function et()local a=b.person
if not a then b.screen='start';return end
b.header(d('Ğ– '))b.bold(16,92,a.name,448,30)b.text(16,134,A.birthYear(a)..'â€“'..b.year,448,22)local I=b.wrap((n.epitaph()..'.'):gsub('%.%.$','.')..(a.deathNote and' '..a.deathNote or''),172,444,26)+8
b.line(14,I,466,I);I=I+10
for w,c in ipairs(n.lifeSummary())do I=b.wrap(c,I,444,26)+8 end
local dq=A.bioLines(a)local dh=b.Family and#b.Family.heirs()or 0
for y=1,#dq do if I<(dh>0 and 420 or 500)then I=b.wrap(dq[y],I,444,22,2)+6 end end
if dh>0 then b.btn(8,496,464,64,d('ÀHYßBÏÎEÁS'),b.go('heir'))end
b.btn(8,568,464,64,d('øÈUö '),function()b.inGame=false;b.Guide.newGame()end)b.btn(8,640,228,58,d('õ '),b.go('obit'))b.btn(244,640,228,58,d('Ğ— Ñ„'),function()b.inGame=false;b.open('roster',3)end)
b.btn(8,706,464,58,d('øB×Í*ÑN'),function()b.inGame=false;b.screen='start'end)end
function n.pack()local j=n.course
local aY=j and table.concat({j.targetEdu,j.cid,aN(j.name),j.classesNeed,j.classesDone,j.missed,j.sponsored and 1 or 0},':')or''
local cy={}for w,aa in ipairs(n.loans)do
cy[#cy+1]=table.concat({aa.id,aa.country,string.format('%.2f',aa.principal),string.format('%.4f',aa.rate),string.format('%.2f',aa.accruedInt),aa.weeklyPay,aa.nextDueDay,aa.stage,aa.kind},':')end
return n.prisonDays..'|'..aY..'|'..table.concat(cy,',')
end
function n.unpack(as)n.course,n.loans,n.legalCase,n.recovery,n.prisonDays,n.bioSaved=nil,{},nil,nil,0,false
n.bond,n.charityDay,n.lastSelfStudyDay,n.visitDay,n.servedDays=nil,-99,-1,nil,0
if not as or as==''then return end
local fk,by,e3=as:match('^(%d+)|([^|]*)|(.*)$')n.prisonDays=tonumber(fk)or 0
if by and by~=''then
local dE,h,cE,eg,ec,cA,fA=by:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if dE then
n.course={targetEdu=tonumber(dE),cid=tonumber(h),name=aU(cE),classesNeed=tonumber(eg),classesDone=tonumber(ec),missed=tonumber(cA),sponsored=fA=='1'}
end
end
for aT in(e3 or''):gmatch('[^,]+')do
local Z,eh,fo,fv,d8,fO,fa,aE,eY=aT:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if Z then
n.loans[#n.loans+1]={id=tonumber(Z),country=tonumber(eh),principal=tonumber(fo),rate=tonumber(fv),
accruedInt=tonumber(d8),weeklyPay=tonumber(fO),nextDueDay=tonumber(fa),stage=tonumber(aE),kind=eY}end
end
end
b.EduLaw=n
g.reg('edu_law',{countryLaw=n.countryLaw,arrestChance=n.arrestChance,accrueLoanDays=n.accrueLoanDays,payLoan=n.payLoan,
checkDeathBio=n.checkDeathBio,day_step=fg,week_end=function()local G=n.bond
if G and b.Jobs and b.Jobs.current then
G.weeks=G.weeks-1
if G.weeks<=0 then n.bond=nil end
end
end,extra=function()local j=n.course
return{lc=n.legalCase,rec=n.recovery,bond=n.bond,ch=n.charityDay,st=n.lastSelfStudyDay,
v=n.visitDay,sd=n.servedDays,bio=n.bioSaved,fee=j and j.fee}end,setExtra=function(p)n.legalCase,n.recovery,n.bond=p.lc,p.rec,p.bond
n.charityDay,n.lastSelfStudyDay,n.visitDay,n.servedDays=p.ch or-99,p.st or-1,p.v,p.sd or 0
n.bioSaved=p.bio or false
if n.course then n.course.fee=p.fee or 40 end
end,pack=n.pack,unpack=n.unpack,deal_cards=function(ac)for w,aa in ipairs(n.loans)do
if aa.principal>0 then
ac[#ac+1]={d('ş: ')..b.dollars(math.ceil(aa.principal+aa.accruedInt)),function()b.open('bank',1)end}
break
end
end
if n.course then
ac[#ac+1]={d('Ğ£Á: ')..n.course.classesDone..'/'..n.course.classesNeed,function()b.open('edu_law',1)end}end
if n.legalCase then
ac[#ac+1]={d('÷  ')..r(0,n.legalCase.dueDay-(b.elapsed or 0))..d(' .: ')..n.legalCase.charge,function()b.open('law',1)end}
end
end,screens={clinic=ey,edu_law=function()cm(1)end,bank=function()cm(2)end,law=function()cm(3)end,bio_end=et,},})
end
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aN,aU=b.L,b.esc,b.unesc
local m,ai=b.World,b.Civic
local ar={{1,'Ğ Ñ‹Ğ½Ğ¾Ñ‡Ğ½Ñ‹Ğ¹ Ğ»Ğ°Ñ€Ñ‘Ğº','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'ĞœĞ°Ğ³Ğ°Ğ·Ğ¸Ğ½','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'ĞœĞ°ÑÑ‚ĞµÑ€ÑĞºĞ°Ñ','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Ğ¤Ğ°Ğ±Ñ€Ğ¸ĞºĞ°','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'ĞŸÑ€Ğ¾Ğ¼Ñ‹ÑˆĞ»ĞµĞ½Ğ½Ñ‹Ğ¹ Ğ·Ğ°Ğ²Ğ¾Ğ´','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'ĞŸĞ¾Ğ´Ğ¿Ğ¾Ğ»ÑŒĞ½Ñ‹Ğ¹ Ñ‚Ğ¾Ñ‚Ğ°Ğ»Ğ¸Ğ·Ğ°Ñ‚Ğ¾Ñ€','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ğ Ğ¾ÑÑ‚Ğ¾Ğ²Ñ‰Ğ¸Ñ‡ĞµÑĞºĞ°Ñ ĞºĞ°ÑÑĞ°','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'ĞŸĞ¾Ğ´Ğ¿Ğ¾Ğ»ÑŒĞ½Ñ‹Ğ¹ Ñ†ĞµÑ…','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Ğ£Ğ½Ğ¸Ğ²ĞµÑ€Ğ¼Ğ°Ğ³','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local ce={1,1,2,10,40,1,1,2,10}local b7={{1,'ĞœĞµÑ‚Ğ°Ğ»Ğ»Ğ¾Ğ¾Ğ±Ñ€Ğ°Ğ±Ğ¾Ñ‚ĞºĞ°','Metalworks','Ğ§ÑƒĞ³ÑƒĞ½, Ğ¿Ñ€Ğ¾ĞºĞ°Ñ‚ Ğ¸ Ğ¼ĞµĞ´ÑŒ','Cast iron, steel & copper',{'ĞšĞ°ÑÑ‚Ñ€ÑĞ»Ğ¸ Ğ¸ Ğ¿Ğ¾ÑÑƒĞ´Ğ°','ĞÑ‚Ğ¾Ğ¿Ğ¸Ñ‚ĞµĞ»ÑŒĞ½Ñ‹Ğµ Ğ±Ğ°Ñ‚Ğ°Ñ€ĞµĞ¸','Ğ˜Ğ½ÑÑ‚Ñ€ÑƒĞ¼ĞµĞ½Ñ‚ Ğ¸ ÑÑ‚Ğ°Ğ½ĞºĞ¸'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Ğ¢ĞµĞºÑÑ‚Ğ¸Ğ»ÑŒ Ğ¸ ĞºĞ¾Ğ¶Ğ°','Textiles & Leather','Ğ¥Ğ»Ğ¾Ğ¿Ğ¾Ğº, ÑˆĞµÑ€ÑÑ‚ÑŒ Ğ¸ ĞºĞ¾Ğ¶Ğ°','Cotton, wool & hides',{'ĞŸĞ¾ÑÑ‚ĞµĞ»ÑŒĞ½Ğ¾Ğµ Ğ±ĞµĞ»ÑŒÑ‘','Ğ’ĞµÑ€Ñ…Ğ½ÑÑ Ğ¾Ğ´ĞµĞ¶Ğ´Ğ°','ĞšĞ¾Ğ¶Ğ°Ğ½Ğ°Ñ Ğ¾Ğ±ÑƒĞ²ÑŒ Ğ¸ ÑÑƒĞ¼ĞºĞ¸'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Ğ”ĞµÑ€ĞµĞ²Ğ¾ Ğ¸ Ğ¼ĞµĞ±ĞµĞ»ÑŒ','Wood & Paper','ĞšÑ€ÑƒĞ³Ğ»Ñ‹Ğ¹ Ğ»ĞµÑ Ğ¸ Ğ´Ğ¾ÑĞºĞ¸','Timber & planks',{'Ğ¢Ğ°Ñ€Ğ° Ğ¸ Ğ´Ğ¾ÑĞºĞ¸','Ğ”Ğ¾Ğ¼Ğ°ÑˆĞ½ÑÑ Ğ¼ĞµĞ±ĞµĞ»ÑŒ','Ğ‘ÑƒĞ¼Ğ°Ğ³Ğ° Ğ¸ Ğ¾Ñ‚Ğ´ĞµĞ»ĞºĞ°'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'ĞŸĞ¸Ñ‰ĞµĞ²Ğ¾Ğ¹ ĞºĞ¾Ğ¼Ğ±Ğ¸Ğ½Ğ°Ñ‚','Food Processing','Ğ—ĞµÑ€Ğ½Ğ¾, Ñ€Ñ‹Ğ±Ğ° Ğ¸ Ğ¼ÑÑĞ¾','Grain, fish & meat',{'ĞœÑƒĞºĞ°, Ñ…Ğ»ĞµĞ± Ğ¸ ĞºÑ€ÑƒĞ¿Ñ‹','ĞšĞ¾Ğ½ÑĞµÑ€Ğ²Ñ‹ Ğ¸ ĞºĞ¾Ğ»Ğ±Ğ°ÑÑ‹','ĞšĞ¾Ğ½Ğ´Ğ¸Ñ‚ĞµÑ€ÑĞºĞ°Ñ Ğ¸ Ğ½Ğ°Ğ¿Ğ¸Ñ‚ĞºĞ¸'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Ğ­Ğ»ĞµĞºÑ‚Ñ€Ğ¾Ñ‚ĞµÑ…Ğ½Ğ¸ĞºĞ° Ğ¸ Ğ°Ğ²Ñ‚Ğ¾','Electrics & Auto','Ğ¡Ğ²Ğ¸Ğ½ĞµÑ†, ĞºĞ°Ğ±ĞµĞ»ÑŒ Ğ¸ Ñ€ĞµĞ·Ğ¸Ğ½Ğ°','Lead, cable & rubber',{'ĞĞºĞºÑƒĞ¼ÑƒĞ»ÑÑ‚Ğ¾Ñ€Ñ‹ Ğ¸ Ğ±Ğ°Ñ‚Ğ°Ñ€ĞµĞ¸','ĞŸÑ€Ğ¸Ğ±Ğ¾Ñ€Ñ‹ Ğ¸ Ğ½Ğ°ÑĞ¾ÑÑ‹','ĞĞ²Ñ‚Ğ¾Ğ·Ğ°Ğ¿Ñ‡Ğ°ÑÑ‚Ğ¸ Ğ¸ Ğ¼Ğ¾Ñ‚Ğ¾Ñ€Ñ‹'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local dN={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local bN={{1,'ĞœĞ»Ğ°Ğ´ÑˆĞ¸Ğ¹ ÑƒĞ¿Ñ€Ğ°Ğ²Ğ»ÑÑÑ‰Ğ¸Ğ¹','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'ĞĞ°Ñ‡Ğ°Ğ»ÑŒĞ½Ğ¸Ğº Ğ¿Ñ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ°','Operations manager',64,44,0.96,1.08,3,0.50},{3,'ĞšĞ¾Ğ¼Ğ¼ĞµÑ€Ñ‡ĞµÑĞºĞ¸Ğ¹ Ğ´Ğ¸Ñ€ĞµĞºÑ‚Ğ¾Ñ€','Executive director',92,76,0.85,1.22,5,0.25},
}local dY={'Ğ”ĞµĞ¼Ğ¿Ğ¸Ğ½Ğ³ (ÑĞ±Ñ‹Ñ‚+)','Ğ Ñ‹Ğ½Ğ¾Ñ‡Ğ½Ğ°Ñ Ñ†ĞµĞ½Ğ°','ĞŸÑ€ĞµĞ¼Ğ¸ÑƒĞ¼ (Ğ¼Ğ°Ñ€Ğ¶Ğ°+)'}local dX={}local s={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=ar,SIZE=ce,
}function s.size(e)return ce[e.fmt]or 1 end
function s.start(de)local L=ar[de]local i=L[5]*L[6]*L[7]*(de==9 and 4 or 1)+L[12]*34+20
local c=i>=10000 and 1000 or i>=1000 and 100 or 10
return S(i/c)*c
end
function s.debtLimit(e)return e.illegal and 55 or r(55,S(s.start(e.fmt)*0.4))end
function s.retail(e)return e.fmt<=2 or e.fmt==9 end
local function aX(e)return b.Plant and b.Plant.has(e)end
function s.branchDef(bx)return b7[bx or 1]or b7[1]end
function s.branchName(bx)local G=s.branchDef(bx);return d(G[2],G[3])end
function s.rawName(bx)local G=s.branchDef(bx);return d(G[4],G[5])end
function s.activeProductsLine(e)if e.illegal then return d('Ğ¢@Ï*we')end
if aX(e)then return b.Plant.line(e)end
local G=s.branchDef(e.prof or 1)local aI=b.ru and G[6]or G[7]local X=Q(e.level or 1,1,3)local B={}for y=1,X do B[#B+1]=aI[y]end
return table.concat(B,' + ')end
function s.nextWorkshopProduct(e)local G=s.branchDef(e.prof or 1)local aI=b.ru and G[6]or G[7]local fe=(e.level or 1)+1
return aI[fe]or d('ĞœXLOqù[ÒO')end
function s.optimalStaff(e)if aX(e)then return b.Plant.stats(e).slots end
local L=ar[e.fmt]or ar[1]return r(1,L[5]*(e.level or 1))end
function s.weekNeed(e)if aX(e)then return R(b.Plant.stats(e).cap)end
return s.optimalStaff(e)*ar[e.fmt][6]end
function s.workerWeeklyWage(e)local v=m.Cities()[e.cid]return Q(S((ai.meanWeeklyWage(v)or 34)*0.68),14,60)
end
function s.cityProducesBranch(...)return(g.F[3059]or g.cold(3059,function()return s,d,m,M end))(...)end
function s.scanSupplyChain(...)return(g.F[3060]or g.cold(3060,function()return s,m end))(...)end
function s.effectiveSupplyCosts(e)
local u,G,j=s.supplyBase(e)if aX(e)then u=r(1,S(u*b.Plant.stats(e).raw*10)/10)end
return u,G,j
end
function s.supplyBase(...)return(g.F[3061]or g.cold(3061,function()return s,ar,d,bN,ce,b,m,r,S end))(...)end
function s.hasFirmIn(h)for w,e in ipairs(s.firms)do if e.cid==h and e.cond>0 then return true end end
return false
end
function s.raidRiskPct(e)if not e or not e.illegal or e.conserved or e.cond<=0 then return 0 end
return(b.Ward.raid(e))end
function s.listManagerCandidates(h,e)local a6=(e and s.size(e)or 1)^0.6
local B={}for b4=1,3 do
local bD=bN[b4]local cE=ai.mayor({originId=h*19+b4*11})B[b4]={tier=b4,name=cE,role=d(bD[2],bD[3]),exp=bD[4],salary=S(bD[5]*a6),maxShops=bD[8],
}end
return B
end
function s.hireManager(e,a9)if not e then return false end
return g.tx(function()if not a9 then
e.hasManager=false;e.mgrTier=0;e.mgrName='';e.mgrPay=0
else
e.hasManager=true;e.mgrTier=a9.tier;e.mgrName=a9.name;e.mgrPay=a9.salary
b.log(d('ş'),d('õ û'..e.name..'ü  öÿ '..a9.name..' ( '..a9.exp..', $'..a9.salary..'/).'))end
return true
end)end
function s.openNew(...)return(g.F[3062]or g.cold(3062,function()return g,s,ar,d,b,m,Q,r,S end))(...)end
function s.acquireExisting(...)return(g.F[3063]or g.cold(3063,function()return g,s,ai,ar,dN,d,b,m,r,S end))(...)end
function s.upgradeCost(e)local L=ar[e.fmt]or ar[1]return S(L[4]*0.60*(e.level or 1))
end
function s.upgradeFirm(...)return(g.F[3064]or g.cold(3064,function()return g,s,d,b,aX,M end))(...)end
function s.liquidationValue(e)if not e then return 0 end
local L=ar[e.fmt]or ar[1]local eO=S(L[4]*(1+((e.level or 1)-1)*0.4)*(r(0,e.cond)/10.0)*0.55)local fC=S((e.stock or 0)*(e.unitCost or 2)*0.8)return r(0,(e.cash or 0)+fC+eO)
end
function s.closeAndSellFirm(...)return(g.F[3065]or g.cold(3065,function()return g,s,d,b,Q,r end))(...)end
function s.transferCash(e,bb)local a=b.person
if not e or not a or bb==0 then return false end
if bb>0 and a.cash<bb then return false,d('øCQÊ@ÎP ÃR')end
if bb<0 and e.cash<(-bb)then return false,d('õ SCRB@CÑÛ^')end
return g.tx(function()a.cash=a.cash-bb
e.cash=e.cash+bb
return true
end)end
function s.buyBatch(e,cI)
if not e or e.cond<=0 or cI<=0 then return false end
local dH=(e.supplyMode or 0)==0 and e.unitCost or select(1,s.effectiveSupplyCosts(e))local aM=S(cI*dH)if e.cash<aM then return false,d('øìØåSC')..b.dollars(aM)end
return g.tx(function()e.cash=e.cash-aM
e.unitCost=dH
e.stock=(e.stock or 0)+cI
return true
end)end
function s.payFrom(e,a5)local a=b.person
local u=Q(e.cash,0,a5);e.cash=e.cash-u;a5=a5-u
local G=Q(a.cash,0,a5);a.cash=a.cash-G;a5=a5-G
e.cash=e.cash-a5
end
local cj
local function e4(...)return(g.F[3066]or g.cold(3066,function()return s,bN,b,cj,aX,S end))(...)end
cj=function(...)return(g.F[3067]or g.cold(3067,function()return g,s,d,b,r end))(...)end
function s.bankrupt(e,J)e.cond=0;e.stock=0;e.conserved=true
e.lastEvent=d('ı û'..e.name..'ü .')b.log(d('Ğ‘ñHDÏ'),e.lastEvent)
if J then J.stopReason=e.lastEvent end
end
function s.reopen(e)return 30*s.size(e)end
function s.setConserved(e,bE)local a=b.person
if bE then return g.tx(function()e.conserved=true;e.rest=0;e.lastEvent=d('ıREje@]NXUWV.');return true end)end
if e.cond<2 then return false,d('÷+JBsé]wpUOCNT.')end
local j=s.reopen(e)if a.cash<j then return false,d('ø ')..b.dollars(j)..'.'end
return g.tx(function()a.cash=a.cash-j;e.conserved=false;e.lastEvent=d('ıREUB&æÛ.');return true end)
end
function s.repairCost(e)return r(8,S((ar[e.fmt]or ar[1])[4]*0.05))end
function s.repair(e)local a,j=b.person,s.repairCost(e)if e.cond>=10 then return false,d('úpUOCÔô')end
if a.cash+r(0,e.cash)<j then return false,d('ø ')..b.dollars(j)end
return g.tx(function()s.payFrom(e,j);e.cond=M(10,e.cond+2);return true end)end
function s.stepFirmWeek(...)return(g.F[3068]or g.cold(3068,function()return s,ar,d,bN,b,m,aX,R,r,e4,M,S end))(...)end
function s.equity(e)return(e.cash or 0)+(e.stock or 0)*(e.unitCost or 0)end
function s.getOwnedOverride(h,f,a0)for w,e in ipairs(s.firms)do
if e.cid==h and e.acqK==f and e.acqU==a0 and e.cond>0 then
return{annualSales=(e.lastSales or 0)*312,condition=e.cond}
end
end
return nil
end
function s.getNewFirmsCityDelta(h,ej)local cp,cq=0,0
for w,e in ipairs(s.firms)do
if e.cid==h and e.acqK==0 and not e.illegal and not e.conserved and e.cond>0 then
local c5=(e.lastSales or 0)*312
cp=cp+c5
cq=cq+R(c5*(ej or 5)/100)end
end
return cp,cq
end
local function dG(bj)return function()local au,D=bj();b.err=not au and D or nil end end
local function ex(...)return(g.F[3069]or g.cold(3069,function()return g,b7,s,ar,d,dX,dY,b,m,aX,Q,R,r,M,S,dG end))(...)end
function s.credit(...)return(g.F[3070]or g.cold(3070,function()return g,d,b end))(...)end
local function ew(...)return(g.F[4001]or g.cold(4001,function()return s,d,b end))(...)end
local function eu(...)return(g.F[4002]or g.cold(4002,function()return g,s,d,b,r,S,dG end))(...)end
local function ev()local x=s.pendingEvent
if not x then b.screen=#s.firms>0 and'business'or'place';return end
b.header(x.title)local I=b.wrap(x.desc,80,444,26)for y,dx in ipairs(x.opts)do
b.btn(8,r(230,I+22)+(y-1)*84,464,74,dx[1],function()dx[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function s.grow(e)local L,bq=ar[e.fmt]or ar[1],s.size(e)
e.unitCost,e.sellPrice,e.delivery,e.upkeep=L[7],L[8],L[10],L[11]if e.rent>0 then e.rent=L[9]end
e.workers,e.stock,e.cash,e.mgrPay=e.workers*bq,e.stock*bq,e.cash*bq,S((e.mgrPay or 0)*bq^0.6)e.lastSales,e.lastProfit,e.reserve=e.lastSales*bq,e.lastProfit*bq,s.start(e.fmt)
end
function s.pack()local B={}for w,e in ipairs(s.firms)do
B[#B+1]=table.concat({e.id,e.cid,e.fmt,aN(e.name),e.cash,e.stock,e.unitCost,e.sellPrice,e.rent,e.delivery,e.upkeep,e.taxPct,e.workers,e.hasManager and 1 or 0,e.conserved and 1 or 0,e.cond,e.acqK,e.acqU,e.lastSales,e.lastProfit,
e.level or 1,e.illegal and 1 or 0,e.prof or 1,e.priceMode or 2,e.supplyMode or 1,e.mgrTier or 0,aN(e.mgrName or''),e.mgrPay or 0,e.autoDiv and 1 or 0,e.reserve or s.start(e.fmt)},':')end
return s.nextId..'|'..table.concat(B,';')end
function s.unpack(as)s.firms,s.nextId,s.pendingEvent={},1,nil
if not as or as==''then return end
local fb,eR=as:match('^(%d+)|(.*)$')s.nextId=tonumber(fb)or 1
for aT in(eR or''):gmatch('[^;]+')do
local a={}for p in(aT..':'):gmatch('([^:]*):')do a[#a+1]=p end
if#a>=20 then
s.firms[#s.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=aU(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=aU(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=s
g.reg('business',{hasFirmIn=s.hasFirmIn,stepFirmWeek=s.stepFirmWeek,upgradeFirm=s.upgradeFirm,
scanSupplyChain=s.scanSupplyChain,getOwnedOverride=s.getOwnedOverride,getNewFirmsCityDelta=s.getNewFirmsCityDelta,week_end=function(w,J)for w,e in ipairs(s.firms)do s.stepFirmWeek(e,nil,J)end
end,extra=function()local db={}for w,e in ipairs(s.firms)do db[e.id]={b=e.boost,i=e.idle,r=e.rest,w=e.wear,e=e.lastEvent,d=e.deal,a=e.age}end
local x=s.pendingEvent
return{z=1,f=db,ek=x and x.kind,ef=x and x.firmId,sel=s.selIdx}end,setExtra=function(p)s.selIdx=p.sel or 1
for w,e in ipairs(s.firms)do
if not p.z then s.grow(e)end
local u=p.f and p.f[e.id]if u then e.boost,e.idle,e.rest,e.wear,e.lastEvent,e.deal,e.age=u.b,u.i,u.r,u.w,u.e or'',u.d,u.a end
if p.ek and e.id==p.ef then s.pendingEvent=cj(e,p.ek);s.pendingEvent.kind=p.ek end
end
end,pack=s.pack,unpack=s.unpack,deal_cards=function(ac)if#s.firms>0 then
local e=s.firms[1]ac[#ac+1]={e.name..': '..d(' ')..b.dollars(e.cash)..' ('..(e.lastProfit>=0 and'+'or'')..b.dollars(e.lastProfit)..d('  .)'),
function()b.open('business',1)end}end
end,screens={business=ex,biz_mgr=ew,biz_cash=eu,biz_event=ev,},})
end
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aN,aU,aR=b.L,b.esc,b.unesc,b.roll
local m,ai,af,A=b.World,b.Civic,b.Know,b.Hero
local d0={[0]='ĞĞµĞ·Ğ°Ğ²Ğ¸ÑĞ¸Ğ¼Ñ‹Ğ¹','Ğ ÑĞ´Ğ¾Ğ²Ğ¾Ğ¹ ÑƒÑ‡Ğ°ÑÑ‚Ğ½Ğ¸Ğº','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ñ€ÑƒĞ¿Ğ¿Ñ‹','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°','Ğ“Ğ»Ğ°Ğ²Ğ° ÑÑ‚Ñ€Ğ°Ğ½Ñ‹'}
local d_={}local l={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function l.rankTitle()return(b.ru and d0 or d_)[l.rank or 0]end
function l.placeBet(...)return(g.F[4003]or g.cold(4003,function()return g,d,l,b,M end))(...)end
function l.settleBet(...)return(g.F[4004]or g.cold(4004,function()return g,d,l,b,S end))(...)end
function l.openBookie(...)return(g.F[4005]or g.cold(4005,function()return g,d,l,b end))(...)end
function l.createPrivateLoan(...)return(g.F[4006]or g.cold(4006,function()return g,d,l,b end))(...)end
function l.accrueContractWeek(j)if not j or j.status~='active'or j.principal<=0 then return 0 end
j.interestAcc=(j.interestAcc or 0)+(j.wkFee or 0)
return j.principal+j.interestAcc
end
function l.applyContractPayment(...)return(g.F[4007]or g.cold(4007,function()return g,d,b,r,M end))(...)end
function l.resolveOverdue(...)return(g.F[4008]or g.cold(4008,function()return g,af,d,l,b,m,R,M end))(...)end
function l.orgCitiesInCountry(ba)local aI={}for h,j in ipairs(m.Cities())do
if not j.ghost and j.country==ba and j.class>=2 then aI[#aI+1]=h end
end
if#aI==0 then
for h,j in ipairs(m.Cities())do if not j.ghost and j.country==ba then aI[#aI+1]=h end end
end
return aI
end
function l.joinOrganization(h)if l.rank>0 then return false end
return g.tx(function()l.rank=1;l.orgCid=h;l.endorsements=0
return true
end)end
l.NEED={2,5,9}function l.canPromote()local cD=l.NEED[l.rank]if not cD then return false,d('õCD@AV.')end
if l.endorsements<cD then return false,d('øìØÖK@ÍÔÇO]')..cD..d('FÆI')..l.endorsements end
return true
end
function l.promoteRank(...)return(g.F[4009]or g.cold(4009,function()return g,d,l,b,m,R end))(...)end
function l.runUnionVote(fK,fJ)if l.rank<4 then return false end
return g.tx(function()if fK>=fJ then
return true,'kept'else
l.orgTreasury=0
l.rank=3
return true,'transferred'end
end)end
function l.removeDeadNpc(cF)
l.deadNpcs[cF]=true;if b.Owner then b.Owner.bury(cF)end
for y=#af.contacts,1,-1 do
if af.contacts[y].name==cF then table.remove(af.contacts,y)end
end
end
function l.startMission(h)if l.mission and l.mission.stage~='done'then return false end
l.lastMissionDay=b.elapsed or 0
local aq=ai.mayor({originId=h*19+3})if l.deadNpcs[aq]then aq=aq..' II'end
return g.tx(function()l.mission={id=(b.txSeq or 0)+1,cid=h,targetNpc=aq,reward=55+l.rank*15,stage='conflict',outcome='',
}return true,l.mission
end)end
function l.resolveMission(...)return(g.F[4010]or g.cold(4010,function()return g,A,d,l,b,m,Q,R,r,aR end))(...)end
local function fB(a,J)
for w,G in ipairs(l.bets)do
if G.status=='open'and(b.elapsed or 0)>=G.matchDay then l.settleBet(G)end
end
l.betNet4w=R((l.betNet4w or 0)*0.75)for w,j in ipairs(l.contracts)do
if j.status=='active'then
l.accrueContractWeek(j)if j.role=='lender'then
j.partyCash=(j.partyCash or 0)+6+b.rollHero(10)local aj=M(j.partyCash,12,j.principal+j.interestAcc)if aj>0 and b.rollHero(100)<=75 then
l.applyContractPayment(j,aj)if J then J.earned=(J.earned or 0)+aj end
end
elseif(b.elapsed or 0)>=j.dueDay then
local bz=M(j.principal+j.interestAcc,r(10,R((j.principal+j.interestAcc)*0.25)))j.dueDay=(b.elapsed or 0)+7
if a.cash>=bz then l.applyContractPayment(j,bz)else
j.late=(j.late or 0)+1
a.stress=Q((a.stress or 0)+10,0,100)local az
if j.late>=3 and b.rollHero(100)<=60 then
a.health=r(5,a.health-18);j.interestAcc=j.interestAcc+6
az=d('ş=Tpihòj:Pf ~AAw~A$6 zY.')else
az=d('Ğ§DÍ*YuHH@:WìØ$')..bz..d('F@ÎWV.')
end
b.log(d('ı'),az)if J then J.stopReason=az end
end
end
end
end
for f=#l.contracts,1,-1 do if l.contracts[f].status~='active'then table.remove(l.contracts,f)end end
if l.rank>=2 and a.alive then
local bl=l.rank==2 and 12 or l.rank==3 and 30 or 70
a.cash=a.cash+bl;l.orgTreasury=l.orgTreasury+bl
if J then J.earned=(J.earned or 0)+bl end
local dL=R((b.elapsed or 0)/7)if l.rank==4 and dL-(l.lastVoteWeek or 0)>=(g.cfg.mafiaTermWeeks or 13)then
l.lastVoteWeek=dL
local v=m.Cities()[l.orgCid]
local i=r(2,#l.orgCitiesInCountry(v and v.country or 1))local b1=0
for w=1,i do if b.rollHero(100)<=52+M(20,l.endorsements)then b1=b1+1 end end
local w,fr=l.runUnionVote(b1,i-b1)local az=fr=='kept'and d('÷öÔê~Pf ×Ï*DNÍ.')or d('÷öPJzÇE×GşfBBsOË.')
b.log(d('÷ö'),az)if J then J.stopReason=az end
end
end
end
local function eL(...)return(g.F[4011]or g.cold(4011,function()return g,af,d,l,b,m,r,M end))(...)end
function l.pack()local a7,aY,cl={},{},{}for w,G in ipairs(l.bets)do
a7[#a7+1]=table.concat({G.id,G.cid,G.stake,G.odds10,G.matchDay,G.status},':')end
for w,j in ipairs(l.contracts)do
aY[#aY+1]=table.concat({j.id,j.role,aN(j.party),j.cid,j.principal,j.interestAcc,j.wkFee,j.dueDay,j.partyCash,j.status},':')end
for f in pairs(l.deadNpcs)do cl[#cl+1]=aN(f)end
local D=l.mission
local cA=D and table.concat({D.id,D.cid,aN(D.targetNpc),D.reward,D.stage,aN(D.outcome or'')},':')or''return table.concat({l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil
},':')..'|'..table.concat(a7,',')..'|'..table.concat(aY,',')..'|'..table.concat(cl,',')..'|'..cA
end
function l.unpack(as)l.bets,l.contracts,l.deadNpcs,l.mission={},{},{},nil
l.bookie,l.lastVoteWeek,l.lastMissionDay,l.lastEveningDay,l.lastBetMsg,l.betSeq=nil,0,-99,-1,nil,0
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=1,0,0,0,0,0,0
if not as or as==''then return end
local dj,eb,by,er,cz=as:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if dj then
local u={}for p in(dj..':'):gmatch('([^:]*):')do u[#u+1]=tonumber(p)or 0 end
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=u[1],u[2],u[3],u[4],u[5],u[6],u[7]end
for aT in(eb or''):gmatch('[^,]+')do
local Z,h,aE,ff,e5,fD=aT:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if Z then l.bets[#l.bets+1]={id=tonumber(Z),cid=tonumber(h),stake=tonumber(aE),odds10=tonumber(ff),matchDay=tonumber(e5),status=fD}end
end
for aT in(by or''):gmatch('[^,]+')do
local a={};for p in(aT..':'):gmatch('([^:]*):')do a[#a+1]=p end
if#a>=10 then
l.contracts[#l.contracts+1]={id=tonumber(a[1]),role=a[2],party=aU(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aT in(er or''):gmatch('[^,]+')do l.deadNpcs[aU(aT)]=true end
if cz and cz~=''then
local a={};for p in(cz..':'):gmatch('([^:]*):')do a[#a+1]=p end
if#a>=6 then
l.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=aU(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=aU(a[6])}
end
end
end
b.Under=l
g.reg('underworld',{placeBet=l.placeBet,settleBet=l.settleBet,createPrivateLoan=l.createPrivateLoan,accrueContractWeek=l.accrueContractWeek,applyContractPayment=l.applyContractPayment,promoteRank=l.promoteRank,
runUnionVote=l.runUnionVote,startMission=l.startMission,resolveMission=l.resolveMission,morning=function(a,J)if l.mission and l.mission.stage~='done'and J then
J.stopReason=d('úfdCKÇOCÊÒdEO!')
end
end,week_end=fB,extra=function()local dn={}for w,j in ipairs(l.contracts)do dn[j.id]=j.late end
return{b=l.bookie,v=l.lastVoteWeek,m=l.lastMissionDay,e=l.lastEveningDay,s=l.betSeq,late=dn}end,setExtra=function(p)
l.bookie,l.lastVoteWeek,l.lastMissionDay=p.b,p.v or 0,p.m or-99
l.lastEveningDay,l.betSeq=p.e or-1,p.s or 0
for w,j in ipairs(l.contracts)do j.late=p.late and p.late[j.id]or 0 end
end,pack=l.pack,unpack=l.unpack,deal_cards=function(ac)
for w,j in ipairs(l.contracts)do
if j.status=='active'then
ac[#ac+1]={d('ı #')..j.id..': $'..(j.principal+j.interestAcc),function()b.open('underworld',2)end}break
end
end
if l.mission and l.mission.stage~='done'then
ac[#ac+1]={d('÷Ğ úĞ§øú]úfdCKÇO'),function()b.open('underworld',3)end}
end
end,screens={underworld=eL},})
end
do
local b=g.V
local R,aW,M,r,S,Q=g.math.fl,g.math.abs,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local m,ai,af,A,ab=b.World,b.Civic,b.Know,b.Hero,b.Items
local t={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local P={list={},pending=nil,next=25,news=nil}b.Story,b.Events=t,P
local am
local function O(z)return z and d(z[1],z[2])or''end
local function cW(v)return(v.d and(v.d.care+v.d.clean+v.d.safe)or 10)+(v.class or 1)*6+(v.now or 0)*2 end
local function b0(aw,fx)local ao,a7
for w,Z in ipairs(aw)do
local c=fx(m.Cities()[Z],Z)if c and(not a7 or c>a7)then ao,a7=Z,c end
end
return ao
end
local function dI(aw)return b0(aw,function(v)return v.class==1 and 100-cW(v)-(v.now or 0)*10 or nil end)end
local function cK(aw)return b0(aw,function(v)return cW(v)end)end
local function fn(aw)return b0(aw,function(v)return v.class>=2 and 100-cW(v)or nil end)end
local function e6(aw)return b0(aw,function(v)return(v.now or 0)*10-(v.d and v.d.clean or 5)end)end
local function aO(h,fd,dz)local j=m.Cities()[h]local fP,fR=m.xy(j.cells[1])local B={}for Z,v in ipairs(m.Cities())do
if Z~=h and not v.ghost and(not v.roadNet or v.roadNet==j.roadNet)and(not dz or dz(v))then
local fQ,fS=m.xy(v.cells[1])B[#B+1]={Z,aW(fP-fQ)+aW(fR-fS)}
end
end
table.sort(B,function(u,G)if u[2]==G[2]then return u[1]<G[1]end;return u[2]<G[2]end)local C=B[M(fd or 1,#B)]return C and C[1]or h
end
local function a3(h,D)D.cid=h;t.mods[#t.mods+1]=D;return D end
local function ak(cL,cn,fs,h,cT)local j=af.addContact(d(cL,cn),fs,h,0);j.trust=cT;return j end
local function bG(fE,cL,cn)b.log(fE,d(cL,cn))end
local a2={{id='plain',story='letter',t={'ú '},d={'Ğ Xd*eFsdE@ÎFOSç á'}},{id='village',story='road',native=true,pick=dI,t={'Ğ“ '},
d={'øAãOùFAN&FåSÅ$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
A.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=fn,t={'Ğ“eP Ç+'},
d={'ÀÙC=iùRR XğzZGĞ­tÉzZ'},go=function(a,h)a.cash,a.rations,a.noKin=16,3,true
a3(h,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(h);ai.economy()end
ab.ownedHome[h]={cond=2,upkeep=4,tenant=false,rentRate=20}A.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=cK,t={'Ğ‘Q*eFHW'},d={'ı@AÆFØS*zÁ[Ç'},
go=function(a)a.cash=110;a.traits.lame=true;ab.bag[15]=1;a.stats[6]=M(10,a.stats[6]+1)end},{id='face',story='own_way',pick=cK,t={'Ğ‘Q*eFwÁdCÒù'},d={'øBf ÉöÌFåÃpWCU'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=M(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=e6,t={'÷×îCÁç'},d={'õNPRMÈ qXÃE'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ADLBAoÏÇ'},go=function(a,h)a.cash=40;a.traits.deaf=true;A.gainCraft(a,7,26)
ak('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('fUÿF+ÊÆ'),h,48)end},{id='debt',story='debt',native=true,t={'÷sÍ*Y'},d={'úù à~zZF[A$180zY'},
go=function(a,h)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=m.Cities()[h].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À ö'},
d={'÷wXF$11ÜqrF&pöPCÚ'},go=function(a,h)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=M(10,a.stats[1]+1);a.tent=true;a.rations=3
ak('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('RAÆ'),h,40)
end},{id='heir',story='house',t={'øf=DÏ'},d={'Ğ§ì*eÜZF&pP&-ÏMÇV'},go=function(a,h)a.cash,a.noKin=20,true
ab.ownedHome[h]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ù'},d={'Ğ§ì[DN+FAHÍFA+Z'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=M(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷HBÿÊÆÇ'},d={'õf N~AuhöCdEÊ+q'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷YŞMKCÏÍ'},d={'õÿFÃ[AìCr'},go=function(a,h)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=M(10,a.stats[1]+1),M(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'ĞœpWBLÎ'},d={'÷ØrJFBXßEsCi&ÖÒ'},
go=function(a,h)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
A.gainCraft(a,6,16);A.gainCraft(a,4,8)ak('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('PÎE+'),h,42)end},{id='outcast',story='will',native=true,pick=cK,t={'Ğ›ÁÍWf=DÉ'},
d={'Ğ‘Q^sFqæá[êFXğ ÃDö'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,r(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=M(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥OíÕ H'},d={'úoŞ+[S+FAB =TN'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=M(10,a.stats[6]+2);a.mood=60;A.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'õfPóBDQöGúQ[EÚOùj'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=r(3,a.edu or 1);A.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=dI,t={'Ğ—J@+[s'},d={'ıZFKFeBA$140 ñË'},go=function(a,h)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
A.gainCraft(a,8,24)ab.ownedHome[h]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=m.Cities()[h].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}t.ORIGINS=a2
function t.originTitle(y)return O(a2[y or t.origin].t)end
local bP={lame={{'Ğ¥'},{'Ğ¨PÔpBNBRFÇ @Co4 GÀZöMHDFNKMA[N&.'}},
scar={{'úAoÒù'},{'õ ÃpiLM&dFKèÊKXBDGÀZÊÃDö.'}},lungs={{'÷×îCÁç'},{'Ğ—eCÅÖC90FYÕAÿGÀZöMD*eFÁCJtAæ.'}},
deaf={{'Ğ“'},{'Ğ Up^ÒöM=@FåÃpiLMGÀZÊU*NM( 1930 .).'}},shell={{'ş'},{'øLiNDMS*@IjFìCÎEåğGÀZöMöF&ÜDhFT[EÃù.'}},
record={{'÷'},{'Ğ¥ìCLMoN&FKèÅ+LÁC26W=RID.'}},foreign={{'Ğ§'},{'ıULCNDÁM=@CLÖC26W=RIN&.'}},
}t.TRAITS=bP
function t.traitLines(a)local B={}for w,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and bP[f]then B[#B+1]={O(bP[f][1]),O(bP[f][2])}end
end
return B
end
function t.trustGain(a,i)if a.traits and((a.traits.deaf and not ab.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return r(1,R(i*0.6))end
return i
end
local function at(h)return m.S(b.hero)==h end
local function aj(a,i)
if a.cash<i then b.err=d('øCQÊ@Î:WìØ')..b.dollars(i);return false end
a.cash=a.cash-i;return true
end
local function cG(h)return ab.ownedHome[h]end
local function aV(a,c,fN)return(a.weeksExp or 0)-(c.wk or 0)>=fN end
local function U(a,i)a.stress=Q((a.stress or 0)-i,0,100);a.mood=Q((a.mood or 60)+i,0,100)end
local function ae(h,i)if b.Politics then b.Politics.addFame(h,i)end end
local function bY()local cP=0
for w,aa in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aa.kind=='family'then cP=cP+aa.principal+aa.accruedInt end end
return cP
end
local aK={{{'ı'}}}local bv={letter={t={'÷áN[NrS'},{x={'Ğ N[&ùUç*ÿFÖWòNrË:Wç*÷B eB{c}zÉùÈÊ+q qz@ÎÜÅêÄGĞ‘BKRRFØKrI+.'},o={{{'÷ÑŠÕßA'}}},aim={'ıÈEeB{c}'},
start=function(c,h)c.cid=aO(h,2)end,done=function(a,c)return at(c.cid)end},{x={'÷BëJ[DhZP CE&]ézLMJ@ËöuSöGÀHÁ NrËFRÜYEYJGûúùPWf ÛBfüFâ€”^ëJ é.'},
o={{{'õÚI$30 â€”PÁFtWÎEÆ'},function(a)a.cash=a.cash+30 end},{{'ÀHDßY'},function(a,c)ak('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;U(a,10);c.n=1 end},{{'ÀÓß+ßsy'},function(a,c)ak('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);A.gainCraft(a,9,10);A.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀHßÿÁzByùBÏ*ö'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'ÀhErE eB{c}G÷BÊÇÍAj]S[N~fFoÖyCLIDMAÉBÑ„j~ï ÃêCM@.'},o={{{'÷NOIr'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);U(a,15)end}}}},
road={t={'ıeBzLO'},{x={'Ğ‘èUpT]&öBÕöMXğ NïzLÅÊANFA×A ZFBEÒÎEeB{c}z@IGøBeÜLöW=RöWìØ&[i$25.'},
o=aK,aim={'÷Ãß$25]N&BoÑ„LFXFKÍ*qN&'},start=function(c,h)c.home=h;c.cid=aO(h,1,function(v)return v.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'ı@AwNÍïH PjuhÁ^Ù=]L[~BÃÈYXùFÅQÊ$20ÜN ÇGûĞ£=Iâ€”ÔÁüFâ€”^ëJ é.'},o={{{'úÈ$20WBYXù'},function(a,c)if not aj(a,20)then return false end
a3(c.home,{clean=3,care=1,left=1,total=0});ai.refresh();ae(c.home,20);a.energy=r(5,a.energy-20);c.n=1;U(a,10)bG(d('şù'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘LI@AAQ'}}},
aim={'ıwN[EeB{c}'},done=function(a,c)return at(c.cid)end},{x={'Ğ“e {c}GĞ¢NÉÍ*ÏFÖyçFOtÅeÉVÌGĞ—yIÅ+öFPiA&ËŞGĞœØDÈs XdFØ+ÈhÁÌ^ BK æ.'},o=aK,aim={'÷ÚI~ÁÜ&N&ÈVC=R'},done=function(a,c)return ab.lease~=nil and aV(a,c,4)end},
{x={'Ğ˜zLAhErGĞ‘èÓMÅhÈ@ÎFBhÈoNOïO ì*ÇÃ*hrd]ûĞœYXCNÉöFSíiÑtRJ()ü.'},
o={{{'ÀÈYX ^'},function(a,c)ak('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d('hJ^=Z'),c.cid,58);U(a,12)end},{{'ÀÙÈZ*$15'},function(a,c)if not aj(a,15)then return false end;ae(c.home,15);U(a,18)end}}}},
rebuild={t={'ÀXÚIe'},{x={'ÀYUoÒù MçZGşYXùifÍFN JFdö hMXğ Ñ„+Iâ€” PfGĞ›öAdöMÔJÜ&MoÉzZ]é DTF+TFDÚId.'},
o={{{'Ğ NIqJPÆCEs'},function(a,c)a.energy=r(5,a.energy-25);ae(c.home,8)end}},start=function(c,h)c.home=h;c.cid=h end,aim={'úN&ÈyI3W=RA~AKOIÏ*ZzE4/10'},
done=function(a,c)local q=cG(c.home);return aV(a,c,3)or(q and q.cond>=4)end},{x={'øBÿAwJrIöGı@Î QMoXØRFAKMEhSGÀ&ZPCjYóAKêÄrIPj.'},
o={{{'şYXùiAÖÏ pB($15^Ï)'},function(a,c)if not aj(a,15)then return false end;a3(c.home,{clean=4,econ=6,left=1,total=0});ai.refresh();ae(c.home,15)end},{{'Ğ‘ãOùBåYC($15^Ï)'},function(a,c)if not aj(a,15)then return false end;a3(c.home,{care=4,econ=6,left=1,total=0});ai.refresh();ae(c.home,15)end},
{{'ød*p ($5^Ï)'},function(a,c)if not aj(a,5)then return false end;a3(c.home,{safe=4,econ=6,left=1,total=0});ai.refresh();ae(c.home,12);a.stress=Q(a.stress+8,0,100)end}},aim={'ÀHßyIKX'},done=function(a,c)return b.elapsed-c.day>=150 and at(c.home)end},
{x={'øB &æfI×SGøC×ÔÿFB×è ù@OZÜpÒÖ ğZïf UMåN]ûĞ“eWEZ-tÆGĞœiKs[Bfü.'},
o={{{'÷fT[A&UT[PN'},function(a,c)ae(c.home,35);a.hasRec=true end},{{'úëQÌ]QMÏÎEZ'},function(a)U(a,20)end}}}},own_way={t={'À-'},
{x={'õihÖÒ:^+JBM=FKZPfï VCRÃCwÑŠO:P eC{c} DLBAìÿC ALMwÿö RGĞ˜WìiÇAAYU.'},
o={{{'äKOIy'}}},aim={'ıÈEeB{c}'},start=function(c,h)c.cid=aO(h,1,function(v)return v.class>=2 or(v.now or 0)>0 end)end,done=function(a,c)return at(c.cid)end},{x={'õ RAdGøtÅJÊAÅ&XM×G÷áHDBõLBKëÉÊKç]ûĞ§ÎE? Ğ syFÿF&N[wÎM@F~AöFí&p Øh?ü'},o={{{'Ğ sy]T[ DH'},function(a)A.gainCraft(a,7,14);A.gainCraft(a,11,10)end},
{{'õÿI($10 BQLJ)'},function(a)if not aj(a,10)then return false end
local Z=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
ab.bag[Z]=1
bG(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..ab.def(Z)[2]..'.','They made you: '..ab.def(Z)[3]..'.')
end},{{'Ğ›ö'},function(a,c)ak('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d(''),c.cid,64);a.hasRec=true;U(a,10)end}},aim={'úN&È12W=RIoö*N&'},done=function(a,c)return aV(a,c,12)end},
{x={'øBÒùCf àñU~u@IÊÆ+ùQGĞ£WÎEBC=FAé^&hMof áFti+VC&VGûõfPÒGş?ü'},
o={{{'Ğ fëÈÁ ÆØAK'},function(a)local j=m.S(b.hero)or a.startCid;ak('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d(' '),j,60);ae(j,12);U(a,20)end},{{'ıÈy R'},function(a)U(a,10)end}}}},
debt={t={'úùUç*Y'},{x={'úù à~ Ñ„j~öFö Ü$180zYGş=Tp Ğ›qIÅ*RUFéuHDETVGûÀÚIY×HPW=RöFâ€”^ëJ éFâ€”Ü^PjAŞCKÇÌü.'},
o=aK,aim={'÷OßYzE$90 (×èûĞ‘ñü)'},start=function(c,h)c.cid=h end,done=function()return bY()<=90 end},{x={'Ğ›qIhÁ^jGûÀYU+GĞ£ÉöGĞ•DIKw qæIàJdCBL]&ÕAsXñÜÅNQFtÄhü.'},o={{{'úÕAsXñ (h^Ş)'},function(a,c)for w,aa in ipairs(b.EduLaw.loans)do if aa.kind=='family'then aa.principal,aa.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀHÏ N@'),70,14,3);b.err=d('øBÏJCf àñU~uQÇGø+@^.')else b.err=d('ıY qæGĞ§tîEåsXñFÖWCJ.')end
end},{{'úëQ[AQßSuQ~'},function(a)U(a,5);a.hasRec=true end}},aim={'äæIYÔdDö'},done=function()return bY()<=0 end},{x={'Ğ›qIêÄ NrËGøBweCKLí&ù]ûäWCoSGøBSDBJ@ZGú()ÔÁüGĞœJ@ç îòÖ.'},o={{{'÷NOINrË'},function(a,c)U(a,30);ak('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d('î*=Tp'),c.cid,60)end}}}},
comrade={t={'ÀrEUhÿ'},{x={'õÔ×CÿèMrGĞ*&J ÎEÔ=ööW]ûĞ•òÛF&ÕAjGÀCÅêüGøBÃêCe {c}ÜAÒùFAZ.'},
o={{{'ú'}},{{'÷+JBÓÆ'},function(a,c)c.n=1;a.stress=Q(a.stress+8,0,100)end}},start=function(c,h)c.cid=aO(h,2)end,aim={'ıÈEeB{c}'},done=function(a,c)return at(c.cid)end},
{x={'ĞyÔëJÔJéGıêI&æB@ÿo ÃWBÇSÜNPÁÔBEÉ*ğRGĞ—BÁ öÃ*V[J^ ×jAĞGÀrs MÎEÅîEBX.'},
o={{{'úÈrEANëÈN'},function(a,c)ak('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);U(a,12);c.n=2 end},{{'÷ëQFtéÔ Hs'},function(a,c)ak('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=Q(a.stress+6,0,100)end},
{{'úDßrEA$15'},function(a,c)if not aj(a,15)then return false end;ak('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);U(a,6)end}},aim={'õLÄ[íd*O]&N&È8W=R'},done=function(a,c)return aV(a,c,8)end},
{x={'øöPPLÖCÅÓÄrIMÍGĞ£HÔS]SNÉ*AÒDP Ãö ÒËGĞœJuVFt~ DÈsFtDHMàFANÉVFîòòÖ^uKWBà.'},
o={{{'ørÈsPÁFtKO'},function(a)a.traits.shell=nil;a.chronic=0;U(a,25)end},{{'ÀÙÈ&UJö İ$8'},function(a)if not aj(a,8)then return false end;a.traits.shell=nil;U(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—sWCSVÌFAMÑÛEÛOGĞ‘ùñ UpT]ûõÁFhÒGĞ¢LIrIßjFCZWCVÌüGşépBÖJBNÁMAyWç.'},
o=aK,start=function(c,h)c.cid=aO(h,2)end,aim={'÷ÚI~ÁÜ&N&È4W=R'},done=function(a,c)return ab.lease~=nil and aV(a,c,4)end},{x={'Ğ‘ùñuhÁWUàFÄÿö^Y:P eC{c} DMÉBûĞ§SüGøCNwJ! Ğ•ÁÔD~AohYÜÿMFt+ÊÄ.'},o={{{'ÀÈK&V'}},{{'øCL=T'},function(a)a.stress=Q(a.stress+5,0,100)end}},aim={'ıÈEeB{c}'},done=function(a,c)return at(c.cid)end},
{x={'ûĞ§Sü DMÉFì[AH+GĞ¥ğu=×V:PLÄIÁP  ~AKDß+ÎBWLd*A&æIW*DYUöGûõj QïiÁ^Tü.'},
o={{{'õ :PÚIYöÜ&DT'},function(a)a.cash=a.cash+65;U(a,10)end},{{'şWLd]DYU[ûĞ§Sü'},function(a,c)ak('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('ÃíDYU*ûĞ§Sü'),c.cid,72);ae(c.cid,25);a.cash=a.cash+20;U(a,20)end}}}},
will={t={'äæá[ê'},{x={'úù^ëJ ÑtAàFÅKÖ[YÙGĞ¢LIPf ÃDöFÏTOCAÊöG÷áæ*pùç^ÄPjP Sñ^ÁÛ^ Z]ûõiÿÁ TCFYX<*RU|[ÙK>ü.'},o=aK,start=function(c,h)c.cid=h end,aim={'äN&ÈjZ]10W=RID'},done=function(a,c)return aV(a,c,10)end},
{x={'ıpùç*ÁMP*ÓXdGúù Y@ÜOÃEÅKSVGûúWCKÓTGøEyE oKêÄ Pejü.'},
o={{{'À'},function(a,c)c.n=1;U(a,6)end},{{'ørÈr'},function(a,c)c.n=2 end},{{'øChXT'},function(a,c)c.n=3;a.stress=Q(a.stress+10,0,100)end}},aim={'ÀHßÿÁzByù'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'ø&h^ ÜÓÁ çGäÿOCLróB@IEÃùGıZ XMeÔ ãOùFBj Ãê]ûĞ¯PR [uHXdGĞ¢iLJ<|>^ÄGÀHDGĞ¯WCR +ü.'},
o={{{'õÚI$150ÜKO'},function(a)a.cash=a.cash+150;U(a,10)end},{{'úÈ@AoãOù'},function(a,c)a3(c.cid,{care=3,left=1,total=0});ai.refresh();ae(c.cid,35);a.hasRec=true;U(a,22)end}}}},
canvas={t={'ş'},{x={'õWró&ö YDUÜXÄ SÄGĞ•Á qJ =Tp BYP $12FBLIUpÚFtorMåeC{c}P àd*AàAL=W*jYSö.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(c,h)c.cid=aO(h,2,function(v)return v.class>=2 end)end,aim={'ıÈEeB{c}'},done=function(a,c)return at(c.cid)end},{x={'Ğ¥èàdWCJB@AÛNGúo=×ÊAÿ]qëWBKVFÆETR[hUO[~Aj SÄFØB$30.'},o={{{'ÀrÈKV'},function(a,c)a.cash=a.cash+28;a.energy=r(5,a.energy-20);ae(c.cid,8);c.n=1 end},
{{'Ğ£ßV*hUQ'},function(a,c)A.gainCraft(a,13,15);a.hasRec=true;c.n=2;U(a,8)end},{{'õËßSÄ İ$30'},function(a,c)if not aj(a,30)then return false end;c.n=3;U(a,18)end}},
aim={'ÀHßKXBAÅHßçD'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'õÛN[SohBjFK Hïi&òzêFK&RAAKÒFtãCÅNÉVFeEòÑÛG÷YÍ**hJ RUè ÇVÃ.'},o={{{'ÀHÈö'},function(a)a.cash=a.cash+120;ae(m.S(b.hero)or a.startCid,20);U(a,10)end},
{{'ÀUyßåÆd*ãOù'},function(a)ae(m.S(b.hero)or a.startCid,35);U(a,28)end}}}},exile={t={'Ğ§ìCÚOù'},{x={'Ğ—BXÄ DQöPiK~AsXñÜìö NOùGÀEÚOùjWìØNrQ[uhDÉGú ÉVFØOzLM&æÛ.'},o={{{'Ğ frQÌ'}},{{'Ğ frQÌ^ ÃP ÎEO'},function(a)U(a,6)end}},start=function(c,h)c.cid=h end,
aim={'úN&È12W=RIÕWUzRP^'},done=function(a,c)return aV(a,c,12)end},{x={'ÀhDå&~uHGûøfuHÌM+QQFtiNSrGĞ¢BZGĞWBVBÓM+QQFKsWVGĞ¢BàñVyI+Usü.'},o={{{'ÀrÈN'},function(a,c)c.n=1;ae(c.cid,25);a.traits.record=nil;A.gainCraft(a,15,8)end},
{{'ÀXrÈNSO'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=r(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=Q(a.stress+8,0,100)end}},aim={'ÀHßyIÿÁÔX'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'õuÚOùPihòEhÖGşOBqæáFo*DMGû÷TyFâ€” UhMhDGâ€” úQ[ãCÅ+GøEihXTGĞ¢MÕPf^Ëdü.'},
o={{{'úDQÌ]LIÑtZ'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;ak('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('NÊåQ'),c.cid,60);U(a,22)end},{{'ÀHßzZ'},function(a)a.traits.record=nil;a.cash=a.cash+40;U(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘ñuhJ ^ LZ]$140F+CKCÁM pUGşeB&hMáFtTJGı= Up~]ûĞ—söWCÓŞöGøB*DÚü.'},
o=aK,start=function(c,h)c.home=h;c.cid=aO(h,1,function(v)return v.class>=2 end)end,aim={'÷OßYzE$70 (×èûĞ‘ñü)'},done=function()return bY()<=70 end},{x={'ÀhJ RUP D^KGĞ§LÕÔCKÁMeFAé qQMNG÷Ù=ADM qpBAYQ]yòDTCÖFDMô'},o={{{'ÀHÈKÙ B$60'},function(a,c)a.cash=a.cash+60;c.n=1;ae(c.home,-8)end},
{{'÷wNIÙ=*ApUQÌPÆ'},function(a,c)c.n=2;a.energy=r(5,a.energy-15);ae(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;U(a,6)end}},aim={'äæIYÔdDö'},done=function()return bY()<=0 end},
{x={'Ğ‘^ LZP^Òïyd* sòÖR ÛMCHÍ*FtAA=GøBCDMÙ=ç*JS]ûĞ @WT?ü'},
o={{{'Ğ£'},function(a,c)ak('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d(' '),c.home,60);A.gainCraft(a,8,10);U(a,22)end},{{'úæIRI^Ù='},function(a,c)a3(c.home,{econ=8,care=1,left=1,total=0});ai.refresh();ae(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜WBê'},{x={'õ ÿCDYBÁ àJÙISíî]çFNÁSFVNIåVËGøBLÏ*DNOùCÉC[AX HOFJCDGÀFVNIJFÃBiÁuHYTô'},
o={{{'ärÈLÖ*@'},function(a)U(a,8)end},{{'Ğ£NIVNIwNd'},function(a,c)c.n=1 end}},start=function(c,h)c.cid=h end,aim={'õDÈod]&N&È10W=R'},done=function(a,c)return aV(a,c,10)end},
{x={'øBÒùCf àñU~ DhGûúØÒùGĞ˜ÔXSGĞ¯Ps HTRözY@ àJÌFÁ^wJ[&QüGú HVÌP SÅA&hMW.'},
o={{{'õ '},function(a)a.cash=a.cash+22 end},{{'ÀÓßNëÈEÓZ'},function(a)U(a,16);a.hasRec=true end}},aim={'ÀHßKXBÏ*ö'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢ÒèoêAKRGĞœDL^NÉVFSÃCPÕÈoU]FÉC~AwGĞœÆBQMoÉ.'},
o={{{'ú '},function(a,c)ae(c.cid,12);U(a,25)end},{{'Ğ¢ãEÏÁ'},function(a)U(a,14);A.gainCraft(a,16,6)end},{{'úDßDÇö'},function(a)U(a,18)end}}}},second={t={'õe*N'},
{x={'õeBqærIBdï SÅ$11ÜNSGøNRIëJWBÓÿO]ûÀLÖ*yù ÊÁüGĞ“hF &pP^RFìCÁMLÕze.'},
o={{{'şÄIsÜKArÈN&'}}},start=function(c,h)c.cid=h end,aim={'úN&È4W=R'},done=function(a,c)return aV(a,c,4)end},{x={'Ğ“hBhÁWö^EÁZGûÀYM=RöFKI$30GĞ¢iC+FíZ ÅÿÁ üGúWC&hMå×q.'},o={{{'õÚIÁÛÜ$30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥NOCN@'),60,21,3);b.err=d('Ğ§LÕzB[hò wZGø+@^.')end
end},{{'ú'},function(a)a.stress=Q(a.stress+10,0,100)end},{{'ÀÈÎE^CoN&'},function(a,c)local j=ak('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('N&ÊÆd'),c.cid,70);j.role=d('N&ÊÆd');a.energy=r(5,a.energy-15);c.n=2 end}},
aim={'øNI26W=RIÆdED'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'õ NCjPóUö ïW*FsyEADGĞ“NÑ„iEHCãCVGĞ§ğUOzCÅK YU]WÎEÑtwÍPpO.'},o={{{'÷ßÜÖAoÒù'},function(a,c)a.traits.record=nil;U(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'ıZzÏöHd*Áç'},{x={'Ğ¢ÁËPWCRAANGúoà~BjzZ]æBÓr×FåJCNDÁMLÁqFÙ=ADMDçFESÃ*iézàT.'},
o=aK,start=function(c,h)c.home=h;c.cid=h end,aim={'ÀOIZzE4/10 (ĞœÆEâ†’ Ğ–~Á)'},done=function(a,c)local q=cG(c.home);return not q or q.cond>=4 end},{x={'ÀXÔUùWfIÆèurjGĞ¢Áèö ILrJfI s-ÛFKrñÍ Xd*ÏGĞÉzÁMBO $35GøBÃêá ÆIwNÍ*y.'},o={{{'ÀHÈr'},function(a)a.cash=a.cash+35 end},
{{'ørÈEy'},function(a,c)c.n=1;U(a,8)end}},aim={'ıUÆAZzE8/10'},done=function(a,c)local q=cG(c.home);return not q or q.cond>=8 end},{x={'ıZ DMFoVÚÌGøBæùCDhPzeZuJtLMP ÇSGú UpTFtKJWBeíVFAÓMKVIåJCÚIÄ.'},o={{{'ÀàßO'},function(a,c)U(a,25);if c.n==1 then ak('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÇP*Áç'),c.home,75);a.cash=a.cash+60 else ak('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÇP*Áç'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'õiLòNOù^ XO ZGĞ—yI+CeÉö[A+CYQGĞ¥èdAqrJBÉC^ ÃFAKNÚIÁWCQ~EU.'},
o=aK,start=function(c,h)c.cid=h end,aim={'÷ÚI~ÁÜ+AN&'},done=function(a)return ab.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'øBæCióHÄö GĞ–@ÿo ÁZ^TÊRIAÅÊÙTQ]ÇAHQïiîòö yùWq.'},o={{{'úÈ$10ÜKëQFCdÎ'},function(a,c)if not aj(a,10)then return false end;ak('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);U(a,12)end},
{{'ÀëÈe'},function(a,c)ak('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'À '},function(a)a.mood=r(0,a.mood-10)end}},aim={'úN&È26W=R'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§ğUOuHÁP Ñ„j~öPFÕ çFAÓÄufKGĞ—Bêö^Ù=èÓ~F&p*fFÅjVåù@áïi&V~AAãEKZÔÒFt&V~AÅ.'},
o={{{'ú'},function(a)a.traits.foreign=nil;U(a,25)end}}}},sibling={t={'÷'},{x={'õf NRAENÍ ÃhNFÃBj îEsGúMÁ àJfIKUo&æA ROùGÀhöç*åNOÌP eC{c}.'},o=aK,start=function(c,h)c.cid=aO(h,2);c.cid2=aO(c.cid,3)end,aim={'ıÈEÉ]{c}'},done=function(a,c)return at(c.cid)end},
{x={'ĞÉh SÊYU:PŞÈÅK@GøBDYCWÎEà**ADèRzEKYS.'},o={{{'ı $10'},function(a,c)if not aj(a,10)then return false end;c.cid=c.cid2 end},
{{'Ğ wNIszRBB@'},function(a,c)a.energy=r(5,a.energy-35);A.gainCraft(a,11,4);c.cid=c.cid2 end},{{'Ğ fëÈE&æË'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=Q(a.stress+12,0,100);b.err=d('ú YJzYGÀ&ZPÁ C&æ SÑ„.')end
end}},aim={'Ğy Æ]e {c}'},done=function(a,c)return at(c.cid)end},{x={'ıêI&æB@ÿoPAHïiYBKëó&æËGúoBåZQFYEsRBÿSAAÖyBpöÔUÄ ROù.'},o={{{'úDQ[Z^W'},function(a,c)ak('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('ÉBÆN'),c.cid,90);U(a,35)
a.noKin=nil;a.home=c.cid;ab.syncHousing()b.err=d('Ğ£^ÆiÆIZQBPf]~ÁP ÑZ eCLIyQdô')end},{{'ÀrÈÇzÇ'},function(a,c)ak('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('ÉBÆN'),c.cid,85);U(a,25);a.cash=a.cash+25 end}}}},
}local function cr(z)local c=t.s or{}local v=m.Cities()[c.cid or 0]return(O(z):gsub('{c}',v and m.title(v)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function t.def()return t.s and bv[t.s.id]end
function t.chapter()local L=t.def();return L and L[t.s.ch]end
function t.whyTown(h,aH)local B=''for w,D in ipairs(t.mods)do
if D.cid==h and(D[aH]or 0)~=0 then
B=B..(D[aH]<0 and d(' Ğ“e ÿÁWCN~[M=.')or d(' ÀZEAÛFtRóÖ.'))
end
end
for w,x in ipairs(P.here(h))do
if(am[x.k][aH]or 0)~=0 then B=B..' '..O(am[x.k].t)..'.'end
end
return B
end
function t.start(Z,h)if not bv[Z]then t.s=nil;return end
t.s={id=Z,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if bv[Z][1].start then bv[Z][1].start(t.s,h)end
t.pending=true
end
function t.check()local c,a=t.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local j=t.chapter()
if not j or not j.done or not j.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;t.pending=true
b.dirty=true
return true
end
function t.choose(f)local c,a,j=t.s,b.person,t.chapter()if not c or not c.pend or not j then t.pending=false;return end
local _=j.o[f]
return g.tx(function()if _[2]and _[2](a,c)==false then return false end
c.pend=false;t.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(O(t.def().t),O(_[1])..'.')if not j.done then
c.ended=true
b.log(O(t.def().t),d('Ğ˜Dh[qÃ@.'))
end
return true
end)end
function t.aimText()local c,j=t.s,t.chapter()if not c or not j then return nil end
if c.ended then return d('Ğ˜Dh[qÃ@.')end
if c.pend then return d('Ğ–ÁMÉÎEO')end
return cr(j.aim)
end
local function eS()local i=0;for w,j in ipairs(af.contacts)do if(j.trust or 0)>=55 then i=i+1 end end;return i end
local bM={{{'÷ '},{'åes^àOF8/10'},function()local G=0;for w,C in ipairs(ab.allProps())do G=r(G,C[2].cond)end;return G,8 end},
{{'$2000  '},{''},function(a)return r(0,a.cash),2000 end},{{'ıZ OêTV'},{'wNUOC4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDL^ÏÎER'},{'öCsyE75/100'},function(a)local G=0;for w,z in pairs(a.crafts or{})do G=r(G,z)end;return G,75 end},
{{'ĞœÑ '},{'K=ßoÖN'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀÚLEÇ'},{'ULCM55'},function()return eS(),5 end},
{{'Ğ£ '},{'KîÈå12ÔRO'},function()return#af.visitedCityIds(),12 end},{{'Ğ—'},{'ÏÁzRE s[ùj'},function()local G=0;for w,e in ipairs(b.Biz and b.Biz.firms or{})do if not e.illegal then G=r(G,e.level or 1)end end;return G,3 end},
{{'Ğ—Y&CÇç'},{'10 ÇÍzRWBAÕ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢ÌBe'},{'5000 P ÜÖÕŞ'},function()return b.Runs and b.Runs.km or 0,5000 end},
}t.GOALS=bM
function t.goalTitle()local aG=bM[t.goal];return aG and O(aG[1])or nil end
function t.goalProgress(y)local aG=bM[y or t.goal];if not aG then return 0,1 end;return aG[3](b.person)end
local function ee(a,J)if t.goal==0 or t.goalDone then return end
local u,G=t.goalProgress()if u>=G then
t.goalDone=true
U(a,25)local az=d('Ğ¦RIAàÄá]')..t.goalTitle()..'!'b.log(d('Ğ¦'),az)if J then J.stopReason=az end
end
end
function t.epitaphLine()
local B={}if t.goal>0 then B[#B+1]=d('Ğ¦ û')..t.goalTitle()..(t.goalDone and d('üzàÄá')or d('ü àJfIÛ'))end
if t.s and t.s.ended then B[#B+1]=d(' û')..O(t.def().t)..d('üzTBEÃù')end
return#B>0 and(table.concat(B,', ')..'.')or nil
end
local function dl(h)local ah=b.Jobs and b.Jobs.current;return ah and ah.cid==h and ah or nil end
local function bp(h,i)for w,j in ipairs(af.contacts)do if j.cid==h then j.trust=Q((j.trust or 20)+i,0,100)end end end
local c0={{'À'}}am={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'õ eC{c} YöMùRAZjGĞ‘ãOùBLK@Foê ×ÏPrMjçGĞ“UpÚFÑtoyù.'},
e={'Ğ ríqYVI+dEÖGÀZöMÛDFéÔ æ*AD*e.'},o={{{'Ğ‘LÌ]qDrISDZ ($6)'},function(a)if not aj(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'ÀZÈåãOùC(25^~)'},function(a,x)if a.energy<30 then b.err=d('øCQÊ~.');return false end;a.energy=a.energy-25;A.gainCraft(a,12,6);bp(x.cid,8);ae(x.cid,10);if b.rollHero(100)<=30 then a.illness=r(a.illness or 0,1)end end},
{{'Ğ–ßSí~'}}}},harvest={weeks=8,land=true,food=1,t={'ø'},x={'õ DNÅHGĞ¥zeÊ S qÍzÁFzL M&.'},
e={'Ğ•Bo$1Pz@IeFÓP ×SPÔpBNBeô'},o={{{'äDr]3uèB$6'},function(a)if not aj(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀLVLV'}}}},
strike={weeks=2,econ=-8,job=true,t={'äDUS'},x={'Ğ CeB{c}PòoÿGĞ¢öMhçïAÙìùiDMPeMA&ÚFËBKÁCÖ.'},
e={'õp qKMAÙ=FAğ.'},o={{{'Ğ‘DUÈÆC(=R[Õz@Î)'},function(a,x)local ah=dl(x.cid);bp(x.cid,10)if ah then ah.shiftsDone=0;if b.rollHero(100)<=60 and(ah.raises or 0)<3 then ah.basePay=(ah.basePay or ah.weeklyPay)+3;ah.raises=(ah.raises or 0)+1;ah.weeklyPay=b.Jobs.effectivePay(a,ah.basePay,ah.craftId);b.err=d('Ğ¥ : +$3  ö.')else b.err=d('Ğ¥ğWCD~.')end end
end},{{'Ğ    (+$8)'},function(a,x)a.cash=a.cash+8;a.energy=r(0,a.energy-15);bp(x.cid,-12)end},{{'÷ëQ[ãÍ'},function(a)a.stress=Q((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘ã[DHS'},
x={'õ eC{c}WóDHT]ÄMRFÕMçFêUÿíqrÉÊÔ.'},e={'õS*ãFQMô'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('øCQÊ~.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;A.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'õ e {c}uhJBSGşÇRF=U*qFpUùihM+L.'},
e={'ø=Rö UiFBÏÁzREÓŞÁMãô'},o={{{'ÀÚIMA($4)'},function(a,x)if not aj(a,4)then return false end;U(a,18);bp(x.cid,3)end},
{{'õ    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('øCQÊ~.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;A.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'õXBKfIBdï OO ÉJ eB{c}u×ÉöM×AAqp.'},e={'õXB+FYVIMÿô'},
o={{{'øÙßAuyZ (22^~)'},function(a,x)if a.energy<26 then b.err=d('øCQÊ~.');return false end;a.energy=a.energy-22;bp(x.cid,8);ae(x.cid,12);x.left=r(1,x.left-3)end},{{'÷fÈÏAÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ş'},x={'Ğ‘ñAqæòêAo@FKZWB=RöGĞ“ViMXHFØ  ÇBDML=.'},
e={'ÀE*DNÅ@CÉS*AOCJUñFhLØoÚIyù.'},o={c0}},boom={weeks=16,land=true,econ=10,t={'Ğ¥eCs@'},x={'äXiK~AqëWBXPLÁGıCpih+ö]DJEÎô'},
e={'ÀEDNÅãCN&iAÖCJUñô'},o={c0}},war={weeks=44,land=true,econ=-8,food=1,t={'õ'},x={'Ğ£H  ÓeWBÿAeB{c}PÆEAqUp~ HÍ*YÙGĞ“NOùuLòoNVGúL=ABãöPDH~rINFs ézUp~.'},
e={'Ğ•BeFN&i@GĞœìğÜ@ÿğuhÉöGştK=TFDñÊØLÕ dEyù.'},o={{{'Ğ–ÈKÆç'},function(a)if A.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£AwHãùs'},function(a)if A.age(a)>50 then b.err=d('õj^ëJ]û÷fF&ùGĞ‘ÕPfü.')else b.Scene.push('draft',{})end end},{{'÷wNIKAoÑ„HM($5)'},function(a,x)if not aj(a,5)then return false end;bp(x.cid,6);ae(x.cid,6)end}}},
}P.KINDS=am
local function a4(x,h)if x.cid==h then return true end
local v=m.Cities()[h or 0]return x.co~=nil and v~=nil and v.country==x.co
end
local function dB(h,aH,an)local p=an or 0
for w,x in ipairs(P.list)do
local f=am[x.k]
if f and f[aH]and a4(x,h)then p=p+f[aH]end
end
return p
end
function P.illnessRisk(h)return h and dB(h,'ill')or 0 end
function P.foodExtra()local h=m.S(b.hero);return h and M(2,dB(h,'food'))or 0 end
function P.priceMult(v,eX)
local D=1
for w,x in ipairs(P.list)do
if a4(x,v.id or 0)then
local f=am[x.k]if f.price then D=D*f.price end
if f.food and eX==1 then D=D*1.5 end
end
end
return D
end
function P.bizMult(e)local D=1
for w,x in ipairs(P.list)do if am[x.k].biz and a4(x,e.cid)then D=D*am[x.k].biz end end
return D
end
function P.here(h)local B={}for w,x in ipairs(P.list)do if a4(x,h)then B[#B+1]=x end end
return B
end
function P.title(x)return O(am[x.k].t)end
function P.effect(x)return O(am[x.k].e)end
local function ef(v,L)
local h,bi=v.id or 0,0
local u={care=0,clean=0,safe=0}for w,D in ipairs(t.mods)do
if D.cid==h then
local f=(D.total or 0)==0 and 1 or r(0,D.left)/D.total
for p in pairs(u)do u[p]=u[p]+(D[p]or 0)*f end
bi=bi+(D.econ or 0)*f
end
end
for w,x in ipairs(P.list)do
if a4(x,h)then
local f=am[x.k]for p in pairs(u)do u[p]=u[p]+(f[p]or 0)end
bi=bi+(f.econ or 0)end
end
for p,z in pairs(u)do if z~=0 then L[p]=Q(S((L[p]or 5)+z),1,10)end end
v.econMod=bi~=0 and S(bi)or nil
end
function P.spawn(ay,h)
local f=am[ay]local v=m.Cities()[h]local x={k=ay,cid=not f.land and h or nil,co=f.land and v.country or nil,left=f.weeks}P.list[#P.list+1]=x
if ay=='war'and b.Past then b.Past.warStart(x)end
local cC=not(b.jailed and b.jailed())and(m.S(b.hero)==h or(f.land and m.C(b.hero)==v.country))
local bg=f.land and m.title(m.Countries()[v.country])or m.title(v)b.log(d('÷'),O(f.t)..' Â· '..bg..'.')P.news=O(f.t)..': '..bg
if cC then P.pending=x;x.seen=h end
ai.refresh()return x
end
local function ft()
local h=m.S(b.hero)local bV=m.Cities()if not h or bV[h].ghost or b.rollHero(100)<=30 then
for w=1,12 do local p=b.rollHero(#bV);if not bV[p].ghost then h=p;break end end
end
if not h then return end
local v=bV[h]local aA={'epidemic','building','fair','fair','harvest'}
if dl(h)and v.class>=2 then aA[#aA+1]='strike'end
local dK=false
for L=1,6 do local dw=m.near(v.cells[1],L);if dw and m.W(dw)~=nil then dK=true end end
if dK then aA[#aA+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(v.country,12)then aA={'war'}end
if#aA>1 and b.rollHero(4)==1 then aA[#aA+1]='crisis';aA[#aA+1]='boom'end
for w=1,4 do
local ay=aA[b.rollHero(#aA)]local c8=ay==P.last
for w,x in ipairs(P.list)do if a4(x,h)and(x.k==ay or(am[ay].land and am[x.k].land))then c8=true end end
if not c8 then P.last=ay;P.spawn(ay,h);return end
end
end
local function cX(a,J)local bU=false
for y=#P.list,1,-1 do
local x=P.list[y]x.left=x.left-1
if x.left<=0 then
table.remove(P.list,y);bU=true
if x.k=='war'and b.Past then b.Past.warEnd(x)end
if a4(x,m.S(b.hero))then b.log(d('÷'),O(am[x.k].t)..d(':PÁÔq.'))end
end
end
for y=#t.mods,1,-1 do
local D=t.mods[y]if(D.total or 0)>0 then
D.left=D.left-1
if D.left%8==0 then bU=true end
if D.left<=0 then table.remove(t.mods,y);bU=true end
end
end
if bU then ai.refresh()end
if a.alive and(b.elapsed or 0)>=P.next and not P.pending and not b.noEvents then
P.next=(b.elapsed or 0)+18+b.rollHero(24)ft()if P.pending and J then J.stopReason=O(am[P.pending.k].t)..'.'end
end
ee(a,J)end
function t.pickTown(aw)local _=a2[b.originPick or 1]if not _ then return nil end
if _.native and not _.pick then return aw[b.rollHero(#aw)],true end
if _.foreign then
local bk=b.person and b.person.home
for w=1,20 do
local j=aw[b.rollHero(#aw)]
if not bk or m.Cities()[j].country~=(m.Cities()[bk]or{}).country then return j,false end
end
end
return _.pick and _.pick(aw)or nil,_.native
end
function t.begin(a,h)local _=a2[b.originPick or 1]or a2[1]t.origin=b.originPick or 1
if _.foreign and a.home==h then
for Z,v in ipairs(m.Cities())do if not v.ghost and v.country~=m.Cities()[h].country then a.home=Z;break end end
end
if b.Past then b.Past.compose(a,h,_.id)end
if _.go then _.go(a,h)end
if b.Past and b.Past.noDad(_.id)then a.noDad=true end
ab.syncHousing()if#t.mods>0 then ai.refresh()end
local av=A.age(a)local fy=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[_.id]and a.startCid==a.home
if fy then b.Jobs.begin(a,h,(av<20 and 45 or av<25 and 70 or av<62 and 90 or 45)-(_.id~='plain'and 25 or 0))end
if not b.noStory then t.start(_.story,h)end
end
local function eF(...)return(g.F[4012]or g.cold(4012,function()return g,d,a2,O,b end))(...)end
local function eJ(...)return(g.F[4013]or g.cold(4013,function()return d,t,O,b,m,cr end))(...)end
local function eA(...)return(g.F[4014]or g.cold(4014,function()return d,t,O,b,m,at,Q,cr,R,M end))(...)end
local function eB()b.header(d('Ğ¦ '),d('Ğ•ÁPKMoK=*DNOù'))for y,aG in ipairs(bM)do
local I=70+(y-1)*61
local u,G=t.goalProgress(y)b.card(8,I,464,57,function()t.goal,t.goalDone=y,false;b.dirty=true;b.screen='fate'end)
if t.goal==y then b.box(11,I+3,458,51)end
b.bold(20,I+7,O(aG[1]),320,20)b.text(20,I+32,O(aG[2]),320,17)b.text(346,I+18,b.num(R(u))..' / '..b.num(G),118,18,true)end
b.bottom(b.go('fate'))end
local function eN()local x=P.pending
if not x then b.screen=m.S(b.hero)and'place'or'map';return end
local f=am[x.k]local h=x.cid or x.seen or m.S(b.hero)or 1
local v=m.Cities()[h]b.header(O(f.t),x.co and m.title(m.Countries()[x.co])or m.title(v))local I=b.wrap((O(f.x):gsub('{c}',m.title(v))),92,444,30)+14
b.line(14,I,466,I)I=b.wrap(O(f.e),I+12,444,26)+20
for y,_ in ipairs(f.o)do
b.btn(8,I,464,68,O(_[1]),function()local eq=g.tx(function()if _[2]and _[2](b.person,{cid=h,left=x.left})==false then return false end
P.pending=nil
if b.Habit then b.Habit.world(x.k,y)end
return true
end)if eq then
local Y=b.Week and b.Week.lastReport
b.screen=Y and not Y.seen and'week_report'or(m.S(b.hero)and'place'or'map')end
end)I=I+78
end
end
local function ax()t.s,t.pending,t.goal,t.goalDone,t.mods,t.origin=nil,false,0,false,{},1
P.list,P.pending,P.next,P.news,P.last={},nil,25,nil,nil
end
g.reg('story',{pickTown=t.pickTown,begin=t.begin,city_mod=ef,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=Q((a.stress or 0)+2,0,100)end
t.check()end,week_end=cX,reset=ax,extra=function()return{o=t.origin,s=t.s,g=t.goal,gd=t.goalDone,m=t.mods,e=P.list,n=P.next,w=P.news,l=P.last,p=P.pending and P.pending.k,ps=P.pending and P.pending.seen}
end,setExtra=function(p)ax()t.origin,t.s,t.goal,t.goalDone=p.o or 1,p.s,p.g or 0,p.gd or false
t.mods,P.list,P.next,P.news,P.last=p.m or{},p.e or{},p.n or(b.elapsed or 0)+25,p.w,p.l
if not a2[t.origin]then t.origin=1 end
if t.s and not bv[t.s.id]then t.s=nil end
for y=#P.list,1,-1 do if not am[P.list[y].k]then table.remove(P.list,y)end end
for w,x in ipairs(P.list)do if x.k==p.p then P.pending=x;x.seen=p.ps end end
t.pending=(t.s and t.s.pend and not t.s.off)or false
end,deal_cards=function(ac)local c=t.s
if c and not c.ended and not c.off then
ac[#ac+1]={O(t.def().t)..': '..t.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if t.goal>0 then
local u,G=t.goalProgress()ac[#ac+1]={d('Ğ¦: ')..t.goalTitle()..' Â· '..(t.goalDone and d('àÄá')or(b.num(R(u))..' / '..b.num(G))),b.go('fate')}
else
ac[#ac+1]={d('Ğ¦RIAÅÖN+'),b.go('goals')}end
for w,x in ipairs(P.here(m.S(b.hero)or 0))do
ac[#ac+1]={O(am[x.k].t)..d(': ÿÁ ')..x.left..d(' .'),function()b.err=O(am[x.k].e)end}
end
end,screens={origin=eF,story=eJ,fate=eA,goals=eB,world_event=eN},})
end
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d,aR=b.L,b.roll
local m,ai,af,A=b.World,b.Civic,b.Know,b.Hero
local N={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local dP=6
local function W(i)N.rng=(N.rng*16807+11)%100003
return 1+R(N.rng/7)%i
end
local function O(z)return z and d(z[1],z[2])or''end
local function dt(bX)local w,D,I=b.future(bX or 0);return I*12+D end
local dS={{''},{'Ñ„'},{''},{''},{''},{'ö'},{'ö'},{''},{''},{''},{''},{''}}
local function ds(i)return O(dS[(i-1)%12+1])..' '..R((i-1)/12)end
local c1={{'Ğ£@OPÆO'},{'Ğ“ '},{'÷wXdCU'},{'ø '},{'ıeÍ*ÒD'},{'ÀNÖ^Ù='}}
local function fh()return O(c1[aR((m.C(b.hero)or 1)*13,5,#c1)])end
local d4={{{'{l}Ü{k}^KMENOù'},{'şZr[{n}z*LÊÇ*jGĞ£ S*DeÍ^Ï*Ç*AÏA.'}},
{{'ÀXrñzUp EpU'},{'{l}Ü{k}^O~AKÒÍWBLØAÏGĞœODiKóÇAALóKÑ„R.'}},
{{'Ğœà  eB{a} &æ'},{'÷H~A{n} VF@ ÕóÉ:PuLÖ*NWOùiëJrI.'}},{{'øXOCoö'},{'{k}:PXB×FØ{n}zL@IàJrIÕ ROùG÷wNöMXÜK.'}},
{{'Ğ­=ùPLÄf'},{'Ğ£ÁÍC eB{a} róO*NFB+ò{n} YXùÜXdE&ROS.'}},{{'ÀLRÁMLÕ p'},{'Ğ›ÁùBKfIåeC{a}ÜRBåeC{b}GĞ“UpTFêPÁÔÿVÌP ×é.'},1910,1960},
{{'Ğ EEENğ'},{'{l}]LIKX +öMNFBÅLÕW=RöG÷áhAÅêMAZWAÇZ.'},1922,1950},
{{'Ğ¢RpP SZ '},{'{l}:WBLÖ*KëP eC{a}uhòEÏADFKSAAS.'},1950,1970},{{'÷OW YU'},{'Ğ¯Ëö ÛËPRA+ ejA{a}Ü{b}GĞDHZuHMãCÅÏOIsWö.'},1957,1985},
{{'ĞœÍ^TöMîDCö'},{'õ ÃpCeB{a}ÔD~AZöLGĞ‘JL wJ ÎFØãEEw=.'},1965,1999},
{{'ĞœP Xd^V'},{'{l}ÔöÊYiíğLVGÀLÖurZ OAKÓ~A&OIHç.'},1995,2100},
{{'Ğ£H*Õ pU'},{'{k}^wNÊGĞ“UpMûdJdüFBMÆ ÑtÖ[KJ.'}},{{'ø@EDHCd'},{'Ğ£ LÎBKòXËF&e*{n}PUGøBÅJ jíÕ ö.'}},
{{'Ğ‘@ùiMLÕ {a}'},{'{k}:WBêCyKÃdGĞ–TRA&æòYÔWÎÜÉMuEL=.'}},{{'Ğ›SDEÓê@'},{'õNAeB{a} MSRIÏCîDGĞSAÓÌMÅËÈÁ^N.'}},
{{'ÀWB×Ş'},{'Ğ“e {b}:^pRE{n} jH^ LDöGĞ›öPRFDePy &BAS.'}},{{'Ğ—'},{'{l}:WB{n} ÄiDJEsdGÀVAeB{a}uHRAÉiAwRr.'}},
{{'øU[RÕ+[e'},{'Ğ˜@LiÄMÒOöP DeÄ eB{b}GúÿöMB{n} VFNCöÌ.'},1900,1975},}local d2={{{'ĞœOD ÁP &DË'},{'{l}]hdWóeGĞ—eÖ*Çù ODBRB[ÿ.'}},
{{'Àj@MK~zEN'},{'úìóJWB+GÀhò{n}ÔNÏFBj qÃÔLÒ.'}},{{'ĞœÑ eB{a} wÿÊÑ„éá'},{'{m} wÿÊÎE{n}-*XÔGĞ¢ÇiìChÕÒFXiKèV.'}},
{{'ÀHêèåN'},{'Ğ“e {a}:P ëÅÅQÊ@ÎÜ{n} DG{m} UpTFtDWÌ.'}},{{'Ğ¨YiKM@'},{'{l}:WBOAÖR~AHCãGĞ£TR[ÓÌMÿÁÜR.'}},
{{'÷K EÍ ù@'},{'úA&MÁö ù@FÇCwXÄöGÀSAeB{a} &MÖQÌ.'}},{{'õpiÕWŞdD'},{'Ğ“e {b}]K=~ &FtOzeG÷LOíwÿJ OIÁzãô'}},
{{'Ğ–@ÿÍP^UV'},{'Ğ“e {a}:PLÖC{n}^UVOùGøBLZ Cf=OA+òÓ*öÊO.'},1900,1965},
{{'øU[Ñ„pBKÒù'},{'{l}]UùPÏCãGĞ–ÒAeB{b}zUãÍ]DJEØJS.'}},{{'÷NÿöMğUOU'},{'ı[ÑÛEŞ ZTÊ {n} &RUGúRiìCÓÌMKÿOU.'}},
{{'äÃ Eğ'},{'Ğ“e {a}]KCyÚALBR[VGĞ¥p VÇÊÁKZ.'}},{{'÷Ù=Aw@rIKj'},{'{l}Ü{k}^UBNUhÉöGÀÙiìCó{n}uP çFÁMOÍ.'}},
{{'Ğ‘ - '},{'Ğ“e {b}]ù@ÔòÏGøHuhÁ ÌP NFù@PLÄÒ.'}},{{'ÀjÚOíÕ O'},{'Ğ“e {a}ÔD~ HUEOSGĞ§*éFMZr[LÕ {n} yù.'}},
}local bs={{{'şÁ N DHD'},{'ıL[K eZ {a}]ÃÁWJ ãCYÙUFs wBLOSGĞ–JwÔèV.'}},{{'Ğ§fWBÅM+q'},{'Ğ“e {a}ÔYXRWB{n} fUGĞœDL ÊQ BS.'}},
{{'Ğ B ãùZ'},{'Ğ WÁP ÿCwÇJdCãùGĞ–@BJBÏÁFæËu=DMNUp.'}},{{'ÀhNíëJ[Des'},{'Ğ“e {b}]R[Ñ„BJBÓ {n}W=RG÷e ÁÜX~PuHDô'}},
{{'Ğ¢BãCRÎ'},{'õÕòoËP e {a}FÅUÕÒ:PW*KR~rI.'}},{{'ıZuL=Äòdö'},{'Ğ“e {b}]ğ ÄWBXd*ÒùFÓÄÌWBÇG÷Ù=AYMAöÌ.'}},
{{'À*JÔSqO'},{'÷ eB{a}PJuùGúo+JBÏNFöÜ{n}W~Í^U.'}},{{'÷j[Ò+^É'},{'Ğ“ò{n}zGĞ–O  eB{b}ÔOMãELÖ.'}},
{{'úA+Ôs'},{'ÀDPR {n} F&pCDòoÆGĞ¢NBjuhÚFUùiqÖ.'}},{{'ÀrEEeíV'},{'Ğ“e {a}]KJéPÇ~uh+OCåöGĞyMÓML=È&V]ûıü.'}},
{{'Ğ£óæù'},{'Ğ“e {b}]ğPR H BV*AJGĞ˜ÿMæùEEÁ D@.'}},{{'şMKÊJUñ'},{'ĞœROùBeB{a} qrJB&BåQGĞ—Byù {n}zöğ *AAXdEKŞO.'}},
{{'÷K EjZ DH TR'},{'ıÏCDhU eB{b}uhöMCEXPW=RöG÷f w BDEÉùQ.'}},{{'ı  '},{'Ğ¨Á {n} ÄGÀHÑ„yp wÑŠOPÁPVHFSIwJ P ñË.'}},
{{'÷ÑŠR^KWBK'},{'Ğ–TRIeB{a}^N~[B{n} fUïe^K &ŞÁMŞH.'}},{{'Ğ“Upÿ*YXù'},{'şYXù &JWBÏÓi{n}zFKèWÎEÅÖÄòJèP=H.'}},
{{'õpPLÄ ÃRÁ'},{'õ qrCSqd]û÷ØDJFj XAYüGĞ¥ğ HÄ.'}},{{'Ğ¥YX~OWBJÃ'},{'Ğ“e {b}]YA+~rIÎE&æQGÀHJE{n} &V.'},1955,2100},
{{'Ğ“eÃ]yùuLs@'},{'Ğ—Á^UVöMÅKßWJDZFÅNIzYÜÆI.'}},{{'Ğ“eÃ]TCà'},{'õoeFÏi@GĞ•òÅhÁMAtAÇFTyINô'}},
}local cd={d4,{},d2,bs}local bK={{{'øìiÇANÇßÑ„é^ ÃGÀQBN.'},{'ÀZ]2 F14^~F$5'},120,14,{cash=5}},{{'ÀHJBæ^wSGúÉVÌWBYfGø=sWNŞ.'},{'Ğ˜Q]3 F10^~'},180,10,{cash=4,stress=-4},{'÷wèjBfW×GĞ¥è×JBAUJB@.'},{'÷wËWC+ÒFQEwòyIe.'}},
{{'Ğ£TRIo@AÿVFZ NëÈEOËGıHF s.'},{'ÀÙQ]2 F6^~'},120,6,{craft={6,4},satiety=4}},{{'új Áö = BRç*séG÷áÇSFLÖ*Ñá.'},{'øÇT]2 F12^~'},120,12,{satiety=25,trust=2}},
{{'Ğ›öTRç*Q ÿÊLÏGĞ YIÕ^U.'},{'÷NILÏ]3 F8^~'},180,8,{stress=-14,trust=3}},{{'Ğ =ùAÄ@ RUuLrÈrí~ùUGÀLP@.'},{'ÀLrQ]3 F8^~F$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀHŞö -X M YÕGÀAÅ+.'},{'şßB$2'},30,0,{cash=-2,health=4},{'õË Sí ^ ÏÁFØDJEÎô'},{'úî+PXGÀHŞùBìCV.'}},
{{'Ğ˜ÿuÁBåçGÀ=ÿ^JÌ.'},{'÷N]2 F3^~'},120,3,{stress=-10,trust=2}},}local function cs(h)local ao
for w,j in ipairs(af.contacts)do if(not h or j.cid==h)and(not ao or(j.trust or 0)>(ao.trust or 0))then ao=j end end
return ao
end
local cb={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function ch(a,V,h)local B={}local function aL(c)B[#B+1]=c end
if not V then return''end
if V.cash then
local L=r(-(a.cash or 0),V.cash);a.cash=a.cash+L
if L~=0 then aL((L>0 and'+$'or'-$')..math.abs(L))end
end
for w,i in ipairs(cb)do
local f=i[1]if V[f]then
local al=a[f]or 0
local aF=f=='health'and A.healthCap(a)or 100
a[f]=V[f]>0 and r(al,M(aF,al+V[f]))or M(al,r((f=='health'or f=='satiety')and 15 or 0,al+V[f]))
local L=S(a[f]-al)if L~=0 then aL(d(i[2],i[3])..(L>0 and' +'or' ')..L)end
end
end
if V.rations then a.rations=(a.rations or 0)+V.rations;aL(d('Á +')..V.rations)end
if V.meds then a.meds=(a.meds or 0)+V.meds;aL(d(' +')..V.meds)end
if V.craft then A.gainCraft(a,V.craft[1],V.craft[2]);aL(A.craftName(V.craft[1])..' +'..V.craft[2])end
if V.trust then
local j=cs(h)if j then j.trust=Q((j.trust or 0)+V.trust,0,100);aL(j.name..d(']ULC')..(V.trust>0 and'+'or'')..V.trust)end
end
return#B>0 and' ('..table.concat(B,', ')..')'or''end
local function bW()local v=m.city(b.hero)return dt(v and(v.class>=3 and 0 or v.class==2 and-1 or-4)or-4)end
local function cv(i)for w,aZ in ipairs(N.issues)do if aZ.n==i then return aZ end end end
local function cx(cM,i,fc)local aY=m.Cities()for y=0,30 do
local p=aR(cM+y*7,i,#aY)if not aY[p].ghost and p~=fc then return p end
end
return m.S(b.hero)or 1
end
local function fl(bo,i,ei,B)local aA,au=cd[bo],{}local I=R((i-1)/12)for y,u in ipairs(aA)do if I>=(u[3]or 0)and I<=(u[4]or 9999)then au[#au+1]=y end end
for ah=1,ei do
local y=au[(aR(bo*91,17,#au)+i*3+ah*1)%#au+1]local u=cx(i*11+bo*5+ah,3)B[#B+1]={bo,'T',y,u,cx(i*13+bo*7+ah,9,u),1+aR(i*5+ah,bo,8)}end
end
local function c9(...)return(g.F[4015]or g.cold(4015,function()return N,b,m,fl,S end))(...)end
local function d6(...)return(g.F[4016]or g.cold(4016,function()return ai,af,d,b,m,M end))(...)end
function N.buy(...)return(g.F[4017]or g.cold(4017,function()return bK,g,dP,d,N,b,m,d6,c9,bW,cv,aR end))(...)end
local function ci(...)return(g.F[4018]or g.cold(4018,function()return ai,d,cd,O,b,m,Q,S end))(...)end
local b8={{'town',{'øBàU*yÄBéVGøtÅwLÄÌ.'},{cash=1}},{'town',{'ÀpJ[SñFRIàJfI-toÒùô'},{cash=-2}},
{'town',{'÷Ù=èÖyBáRËuHU]rBÒOô'},{satiety=14,stress=-3}},{'town',{'õöWIEpCÖò&GĞ£H P X+UCÒù.'},{energy=-8}},
{'town',{'÷áhWB×Cf NëJFSu×J öGøC&RÙIXT.'},{stress=-8}},{'town',{'ÀhòBÇEAEwÒGĞ‘ERUEAhÚd.'},{stress=-5}},
{'town',{'õ L=AwÇóABÛïyI@IhJ[&V.'},{stress=7}},{'town',{'ÀXêÄfIN&Bof]L@ÆAì*SÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘H*ÁuHX~zEê*AÁFtÖKO qŞOô'},{stress=-6}},{'town',{'øBæCKÓUóFKZ ÿÁ^GşßqîÒ.'},{satiety=8}},
{'town',{'Ğ£ÒÍ*SMJ ^jöuyöGÀhÙIÈéV.'},{cash=-1,stress=-10}},{'town',{'øy[&VGÀXHdD*OWCÖLT.'},{health=-4,satiety=-12}},
{'town',{'Ğ“JèwÿJBeÜ@Gı@ABN.'},{cash=-1,stress=-3}},{'city',{'õ YCÖáÿ~AOGĞ¥eFtKD.'},{cash=-4,stress=6}},
{'city',{'ä~rIuLSÜ+òHÍ^^ Ñ„éáZ.'},{stress=-9,energy=-4}},{'city',{'Ğ ŞóÓÍWZL JBAGĞ–J á^ô'},{satiety=10}},
{'small',{'Ğ“e {c}]eBqBeGıOCDJEEL.'},{stress=-4}},{'small',{'ÀóÃÈSÛËGäQ~ASÛÃ.'},{energy=-9,rations=1}},
{'small',{'Ğ—ÁW æjADãÃFtqîòIUs.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ød*DeuD~ÔV[AJ~ ö.'},{health=2,energy=10}},{'street',{'ÀH*YBà~ Z^ÁÛ^ Z.'},{rations=1}},
{'street',{'ÀX EÓÁ Ò@G÷PÿWCàJÙ.'},{health=-4,stress=5}},{'home',{'ÀXÔUùWfIÆè éVjAA-tZ.'},{cash=4}},
{'home',{'ÀHBæGşJEÛØåSDööFAÑtKSJ.'},{cash=-2,stress=-2}},{'home',{'ÀLÆñUS]HÈLI +G÷T[ô'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ş   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûı ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀLÖ*KËQRIBEË~WC[AÁF+DÉ.'},{cash=3,stress=-4}},{'firm',{'şÛ-t+rJWBÖyCÿÁ XÄ G÷^~ØOÌ.'},{stress=4}},
{'mayor',{'ÀHTRAqòæùE NVGúğuhÁuHDEKeQÌ.'},{energy=-5,stress=2}},{'poor',{'Ğ‘OÔ&RWBD*ÃRÁÜqêÄPLO*.'},{satiety=15}},
{'rich',{'úÑŠ~[JO*HD@OGú@IJO*A@IzY.'},{cash=-6,stress=3}},{'rich',{'Àpd*JP ÒùEA&æzêILÖGÀhÚ+[R.'},{stress=-5}},
{'winter old',{'ĞœeWhUJWBDCùR*yGĞ–JEîEÛT.'},{stress=-5}},{'winter town',{'ÀÙãÄrIoGÀHCùOòoÏsIzyÚ.'},{health=-3}},
{'spring town',{'Ğ›ÁÔÁFyIe DWBLÎÜYJ.'},{stress=-8}},{'summer',{'şJrIEs&Gú yBÃqFKZPLÄ×.'},{stress=-10,energy=-4}},
{'autumn',{'øóhUïCÑŠ=wÍFÓê@.'},{satiety=12}},{'road',{'ÀzR~ ÜYJGĞ›^wy=OíBX.'},{satiety=12,stress=-4}},
{'road',{'÷ÁòdzEHGıJCòK-ğZ.'},{health=-2,energy=-6}},{'road',{'Ğ£zeADz^PqÍA@jGıw~AÏÁ.'},{stress=-6}},
{'prison',{'÷Ù=uESLCÖ~  BQGÀHóÑ„L[j.'},{stress=-6}},{'prison',{'øBÓCWCÓVR^jYÁGĞ•EwìóE&.'},{stress=-4}},
{'prison',{'õ SC+fIUùï×RùBrós Z.'},{satiety=-5,stress=-2}},{'prison',{'úö~AXGĞœrIÁFEL=F +.'},{health=-2}},
{'prison',{'÷Ù= NR áFtsÔŞ~AYÔJô'},{energy=-8}},{'prison',{'øBD@C+rIqÇAÎE~ùGú^~Ì^EÁBoeU.'},{stress=4}},
{'prison',{'ÀUuLyY~^ÜOÌGĞ¢ÃEyIÅKÚ.'},{stress=-5}},{'prison',{'õe*JVRP ùÜ&N&JÔ@.'},{stress=-7}},
{'modern home',{'õzZC&ö~ApöPXGĞ§OíN&J^êHd.'},{stress=4}},{'modern home',{'Ğ›Ñ„MqD  VÜVÁGÀ+Z~rICÚH.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥YX~OPöWIR Û-tKCo.'},{energy=-5}},{'modern home',{'÷Ù=Aê Ë~AOdGĞ“jWJrI^s.'},{stress=6}},
{'modern home winter',{'Ğ‘QARAáFtØLó&æP e.'},{stress=-4}},{'modern town',{'Ğw Á -KWÙG÷=öÿ*hÁuDÜÁ.'},{stress=-2}},
{'modern city',{'õ çØKJfIÁSGşéù Ñ„~BJzÙOP.'},{stress=-9}},{'modern city',{'÷VÑ„p J ÁPyI@ïXTRALÖCeJr.'},{stress=-3}},
{'tv home',{'õyIKÑŠÕ^&R Q  XdERNGşhóÇd.'},{stress=-8,energy=-3}},{'tv home',{'ĞœDL O RpÜqLJÌWBBÑ„~.'},{cash=-2,stress=-6}},
{'net town',{'şZöLP ÃpCqrGÀYfBCNUhJ.'},{stress=-5}},{'net home',{'ÀhErEMhùBuH*ELXGúÈÅDJ.'},{stress=-3}},
{'old home',{'ÀI~FKèÅÓóY[ Çî.'},{stress=3}},{'old town',{'Ğ›IYOèjBJBCyGĞœYO^J.'},{stress=-5}},
{'prison',{'ÀhErEÕÔr]ûıLrü.'},{stress=-9}},{'prison',{'Ğ—BD@PöWIRGúNoKJ.'},{energy=-4,stress=-4}},
}local function e1(a)local h,v=m.S(b.hero),m.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},h end
c[({'winter','spring','summer','autumn'})[R(b.current()%12/3)+1]]=true
if not v or v.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(h)then c.modern=true elseif v.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[v.class>=3 and'city'or'small']=true
local ah=b.Jobs and b.Jobs.current
if ah and ah.cid==h and b.weekday()<=5 then c.job=true end
local br=b.Items
if br and(br.lease and(br.lease.cid==nil or br.lease.cid==h)or br.ownedHome[h])then c.home=true elseif not a.tent then c.street=true end
local e=cs(h)if e and(e.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(h)then c.firm=true end
if b.Politics and b.Politics.mayorCid==h then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,h
end
function N.happen(a,J,eQ)
local fF,h=e1(a)local y=eQ
if not y then
local bc={}for f,q in ipairs(b8)do
local au=not(q[3].cash and q[3].cash<0 and a.cash<-q[3].cash)if(a.illness or 0)>=2 and(q[3].energy or 0)<0 then au=false end
for X in q[1]:gmatch('%a+')do if not fF[X]then au=false end end
for w,Y in ipairs(N.recent)do if Y==f then au=false end end
if au then
bc[#bc+1]=f
if q[1]~='town'then bc[#bc+1]=f end
end
end
if#bc==0 then return end
y=bc[W(#bc)]end
local q=b8[y]N.recent[#N.recent+1]=y
if#N.recent>16 then table.remove(N.recent,1)end
local e=cs(h)local ah=b.Jobs and b.Jobs.current
local v=m.Cities()[h or 0]local a_=O(q[2]):gsub('{(%a)}',{f=e and e.name or'?',c=v and m.title(v)or'?',w=ah and ah.employer or d('Ğ ')})a_=a_..ch(a,q[3],h)b.log(d('÷'),a_)
if J then J.diary=a_ end
return a_
end
local function en(a,J)if not a.alive then return end
local i=dt(0)if i~=N.mon then
if N.mon==0 then N.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
N.mon=i
if not N.plan and not b.noEvents and W(2)==1 then
local dm={'fair','building','fair','flood','epidemic'}local j=W(3)>1 and m.S(b.hero)or cx(i,21)if m.Cities()[j]and not m.Cities()[j].ghost then N.plan={k=dm[W(#dm)],cid=j,day=(b.elapsed or 0)+12+W(14)}end
end
end
N.gap=N.gap-1
if N.gap<=0 and W(4)==1 then N.gap=3;N.happen(a,J)end
end
local function cX(a,J)local bf,a1=N.plan,b.Events
if not bf or not a1 or not a.alive or(b.elapsed or 0)<bf.day or a1.pending then return end
N.plan=nil
if b.noEvents or m.Cities()[bf.cid].ghost then return end
for w,x in ipairs(a1.list)do if x.k==bf.k and x.cid==bf.cid then return end end
a1.spawn(bf.k,bf.cid)if a1.pending and J then J.stopReason=a1.title(a1.pending)..'.'end
end
local function eH(...)return(g.F[4019]or g.cold(4019,function()return bK,g,d,N,O,b,m,ch,ci,c9,bW,W,cv,ds,fh end))(...)end
function N.fresh()return m.S(b.hero)~=nil and not cv(bW())end
N.monthName,N.headline=ds,function(aZ)return(ci(aZ.a[1]))end
N.DAILY,N.POOLS,N.ADS,N.article,N.current=b8,cd,bK,ci,bW
b.Press=N
local function ax()N.issues,N.view,N.mon,N.plan,N.gap,N.recent={},nil,0,nil,3,{}end
N.fx=ch
g.reg('press',{reset=ax,day_step=en,week_end=cX,extra=function()return{i=N.issues,m=N.mon,p=N.plan,g=N.gap,r=N.recent,s=N.rng}end,
setExtra=function(p)ax()N.issues,N.mon,N.plan,N.gap,N.recent=p.i or{},p.m or 0,p.p,p.g or 3,p.r or{}N.rng=p.s or N.rng
for y=#N.issues,1,-1 do local aZ=N.issues[y];if type(aZ)~='table'or not aZ.a or not bK[aZ.ad or 0]then table.remove(N.issues,y)end end
end,screens={press=eH},})
end
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local m,af,A=b.World,b.Know,b.Hero
local k={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=k
function k.dice(i)k.rng=(k.rng*16807+13)%100019
return 1+R(k.rng/7)%i
end
local W=k.dice
local function O(z)return z and d(z[1],z[2])or''end
local bs={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function k.cases(aC,aD)
local i=aC:match('^%S+')or aC
if not b.ru or bs[i]then return bs[i]or i,bs[i]or i end
local c=i:match('^(.*)Ğ°$')if c then
local eV=not(c:match('Ğ³$')or c:match('Ğº$')or c:match('Ñ…$')or c:match('Ğ¶$')or c:match('Ñˆ$')or c:match('Ñ‡$')or c:match('Ñ‰$'))return c..(eV and'Ñ‹'or'Ğ¸'),c..'Ñƒ'
end
c=i:match('^(.*)Ñ$')if c then return c..'Ğ¸',c..'Ñ'end
if aD then return i,i end
c=i:match('^(.*)Ğ¹$')or i:match('^(.*)ÑŒ$')if c then return c..'Ñ',c..'Ñ'end
return i..'Ğ°',i..'Ğ°'end
function k.say(z,u)u=u or{}local v=m.Cities()[u.c or m.S(b.hero)or 0]local eU,d5=k.cases(tostring(u.n or''),u.f)
local function as(p)p=tostring(p or''):gsub('%%','%%%%');return p end
local c=O(z):gsub('{n}',as(u.n)):gsub('{g}',as(eU)):gsub('{v}',as(d5)):gsub('{c}',v and as(m.title(v))or'?'):gsub('{m}',as(u.m)):gsub('{s}',as(u.s2)):gsub('{%$(%d+)}',function(i)return b.dollars(b.Politics.big(u.c or m.S(b.hero)or 1,tonumber(i)))end)
for w,f in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do c=c:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(G)return G..b.lower(f)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',u.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
local bg,di,dr,bS,bT,bA={},{},{},nil,nil,nil
function k.add(ep)local fG=bA or k.defs;for f,L in pairs(ep)do fG[f]=L end end
function k.later(eZ,Z,fH)di[Z]=fH;for f,D in eZ:gmatch('([^%s:]+)(%S*)')do bg[f]=Z;if D~=''then dr[f]=D end end end
function k.mark(f)local D=bg[f]and(dr[f]or'')if not D or D==':?'then return k.defs[f]end
local v={}for i,z in D:gmatch(':(%w+)=?([%d%-]*)')do v[i]=z==''or tonumber(z)end
return v
end
function k.shut()bS,bT=nil,nil end
setmetatable(k.defs,{__index=function(w,f)
local Z=bg[f]if not Z or not g.shelf then return end
if bT~=Z then
bS,bT=nil,nil
if b.tidy then b.tidy(true)end
local au,cO=g.shelf(R(Z/100))g.reads=(g.reads or 0)+1
if not au or type(cO)~='table'then b.lost=tostring(cO);return end
local aP=bA
bA={}local dd,C=pcall(cO[Z%100],di[Z]())if dd then bS,bT=bA,Z else b.lost=tostring(C)end
bA=aP
if not dd then return end
end
return bS[f]end})function k.names()local aa={};for f in pairs(k.defs)do aa[#aa+1]=f end;for f in pairs(bg)do aa[#aa+1]=f end;table.sort(aa);return aa end
function k.push(f,u)local L=k.mark(f)if not L or(b.noEvents and not L.must)then return false end
if b.jailed and b.jailed()and not L.jail and not L.must then return false end
for w,C in ipairs(k.q)do if C.k==f then return false end end
k.q[#k.q+1]={k=f,a=u or{}}
b.dirty=true
return true
end
function k.fx(a,V,u)local B=b.Press and b.Press.fx(a,V,m.S(b.hero))or''for f,bj in pairs(k.ext)do
if V[f]then local c=bj(a,V[f],u);if c then B=B..' '..c end end
end
return B
end
k.ext.tr=function(w,z,u)for w,j in ipairs(af.contacts)do
if j.name==u.n then
j.trust=Q((j.trust or 14)+z,0,100)return j.name..d(']ULC')..(z>0 and'+'or'')..z..'.'end
end
end
k.ext.fame=function(w,z)local j=m.S(b.hero);if j and b.Politics then b.Politics.addFame(j,z);return d('Ğ˜ÆdDI')..(z>0 and'+'or'')..z..'.'end end
k.ext.rec=function(a)a.hasRec=true;return d('Ğ•DIZ@Şù.')end
function k.options(C)local L=k.defs[C.k]return type(L.o)=='function'and L.o(b.person,C.a)or L.o
end
function k.choose(y)local C,a=k.q[1],b.person
if not C or C.r then return false end
local _=k.options(C)[y]if not _ then return false end
local V=_[2]if type(V)=='table'and(V.cash or 0)<0 and a.cash<-V.cash then
b.err=d('øCQÊ@Î:WìØ')..b.dollars(-V.cash);return false
end
return g.tx(function()local b3=''if type(V)=='function'then
local Y=V(a,C.a)if Y==false then return false end
b3=type(Y)=='string'and Y or''elseif V then b3=k.fx(a,V,C.a)end
local L=k.defs[C.k]local b2=_[3]and k.say(_[3],C.a)or''if b.Odds then b.Odds.xp(1)end
C.r=b2..(b2~=''and b3~=''and'\n'or'')..b3
if C.r==''then C.r=d('Ğ¢ÜRJ.')end
if not L.quiet then b.log(k.say(L.t,C.a),k.say(_[1],C.a)..(b2~=''and'. '..b2 or'.'))end
return true
end)end
function k.close()g.tx(function()table.remove(k.q,1)end)
if k.q[1]then b.screen='scene';return end
local Y=b.Week and b.Week.lastReport
b.screen=Y and not Y.seen and'week_report'or(m.S(b.hero)and'place'or'map')local bj=k.after;k.after=nil;if bj then bj()end
end
local function eI()local C=k.q[1]if not C or not k.defs[C.k]then k.q={};b.screen=m.S(b.hero)and'place'or'map';return end
local L=k.defs[C.k]b.header(k.say(L.t,C.a))local bJ=C.a.n and C.a.n~=''and not L.thing and type(C.a.n)=='string'and C.a.f~=nil
local bZ=bJ and C.a.k and b.Family and b.Family.kids[C.a.k]local function dc(du)b.card(8,68,116,124)if type(bZ)=='table'and bZ.n==C.a.n then b.Face.draw(13,74,1.06,b.Face.kid(bZ),b.Family.kidAge(bZ),du)else b.Face.who(13,74,1.06,{name=C.a.n,cid=C.a.c,fem=C.a.f and true or false},du)end
end
if C.r then
local I=bJ and r(204,b.wrapAt(C.r,136,76,332,27))+24 or b.wrap(C.r,100,444,30)+24
if bJ then dc(1)end
b.btn(8,r(I,300),464,70,d('ı'),k.close)if b.Habit then b.Habit.button(C,r(I,300)+84)end
return
end
local I=bJ and r(200,b.wrapAt(k.say(L.x,C.a),136,76,332,27))or b.wrap(k.say(L.x,C.a),92,444,29)
if bJ then dc()end
if L.more then local D=L.more[(b.year+#C.k)%#L.more+1];I=b.wrap(k.say(D,C.a),I+8,444,27)end
I=I+20
for y,_ in ipairs(k.options(C))do
b.btn(8,I,464,66,k.say(_[1],C.a),function()k.choose(y)end)I=I+75
end
end
local b9={{1,1,'newyear',{'ø '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ı@IÇŞ'}},
{6,24,'fires',{'øIÃDH'}},{9,28,'fair',{'Ğ¯ '}},{11,8,'memory',{'ı@IjÚ'}}}k.later('newyear thaw labour fires fair memory',101,function()return d,k,b,W,R,r end)function k.nextHoliday()local D,L=b.current(),b.day
for w,q in ipairs(b9)do if q[1]>D or(q[1]==D and q[2]>L)then return O(q[4])..', '..string.format('%02d.%02d',q[2],q[1])end end
return O(b9[1][4])..', 01.01'end
local bw={{3,5,{'õy@O^'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—s[YX+[AÊRÕZGşPL^o+ÊSö e.'}},
{4,4,{'÷×åyBEÖÃPX'},6,34,{cash=9,stress=5},{'Ğ‘ÁoMD@ïiLJrIBpÜByö hN.'},12},
{3,4,{'Ğ‘LÁU^ÜêîWBÓŞ'},3,12,{cash=2,satiety=12,mood=4},{'÷^×çFKËQRAéÍFYùCìCV.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'õDóEHGú=óK DZFYE æAEÇ.'}},{6,8,{'Ğ¯XPzJs y'},4,14,{rations=2,mood=5,satiety=10},{'ÀYÍ*yÜO*HGĞœ==Ià~PjÔUÄÔÍ.'}},
{6,9,{'Ğ§OIæAE'},5,28,{cash=7,craft={4,2}},{'÷ê e J@ç*A@IKÚÍ.'},8},{8,10,{'Ğ£pèSÛç'},5,28,{cash=3,rations=3},{'ÀQMDö HGĞ§Æ+PJöá]Á ØÑŠÆ.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢+FFp+GúdEhBÖWCóAà~AÎEy.'}},{9,11,{'ÀXDLCoROù'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœROí*MLUUÜ&ÛEhMwæCU.'}},
{12,2,{'ä&UèBo'},5,32,{cash=8,health=-1},{'Ğ“iÓNÍFÄAØNğËGĞ›VZWBO MLIf.'},8},
{11,2,{'ıHBAYIEÏN'},4,26,{cash=5,trust=2},{'õ SZzpCJÉöMöGøBÚZzpCÖPY~r.'}},{12,3,{'ÀXÁÍ*U'},4,14,'fish'},
{11,3,{'Ğ¨ßAOIAj'},3,10,{cash=3,craft={2,2}},{'Ğ—BZ VRFBXMjGĞ¥èTÊ Hñ^ Ãù.'}},
{12,2,{'Ğ§DßÎ  N'},3,18,{cash=3,fame=1},{'ş ÃùuLÏ*eAÁWJEUBqdT.'}},}k.WORK=bw
function k.workNow(D)local B={}
D=D or b.current()local h=b.World.S(b.hero)local e7=h and b.modernTown(h)for y,X in ipairs(bw)do
if e7 and(X[3][2]=='Cutting river ice'or X[3][2]=='Wood and coal round the yards')then
elseif(X[1]<=X[2]and D>=X[1]and D<=X[2])or(X[1]>X[2]and(D>=X[1]or D<=X[2]))then B[#B+1]=y end
end
return B
end
local dW={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function k.playWork(y)local X,a,f=bw[y],b.person,dW[y]if not f or not b.Gigs then return k.doWork(y)end
if k.workDay==b.elapsed or a.energy<X[5]+5 then return k.doWork(y)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(X[4]*60)then return false end
return g.tx(function()k.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=X[3],function(j,aS,aG)k.doWork(aG.w,aS);return k.workMsg end
return b.Hands.gig(f,{id='season',w=y,lv=1+y%2,back='season_work'})end)end
function k.doWork(y,aS)local X,a=bw[y],b.person
if not aS and k.workDay==b.elapsed then b.err=d('øBÎX^Õéd*N&iQT.');return false end
if not aS and a.energy<X[5]+5 then b.err=d('øCQÊXHDïTy.');return false end
if not aS and not b.Week.spend(X[4]*60)then return false end
return g.tx(function()k.workDay=b.elapsed
a.energy=r(0,a.energy-X[5])
local V,a_=X[6],X[7]if V=='fish'then
local i=aS or W(4)-1
V={rations=i>0 and i or nil,stress=-10,mood=i>0 and 5 or 2}a_=({[0]={'şJEPFHCfGĞ—QEKóEO.'},{'úğ ËFØ NH.'},
{'Ğ¥QMoÜoKÉDQÌ.'},{'÷VIÖÄòÏÁ^EDhZFADhuLÆJPf T.'}})[i]end
if aS and aS~=1 and V.cash then local E={};for u,G in pairs(V)do E[u]=G end;E.cash=r(1,S(V.cash*({0.5,1,1.3,1.7})[aS+1]));V=E end
local c=O(a_)..' '..k.fx(a,V,{})if X[8]and W(100)<=X[8]then c=c..d(' øCwÙIÕ ]')..k.fx(a,{health=-7},{})end
a.satiety=r(0,a.satiety-X[4]*2)k.workMsg=c
return true
end)end
local c3={{'õ'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function eM()if not m.S(b.hero)then b.screen='map';return end
local e0=b.Week.minutesLeft()b.header(d('÷Õé+[N&'),O(c3[b.season]or c3[1])..d(' Â·^wXØ')..r(0,R(e0/60))..d(' '))local I=b.wrap(k.workMsg or d('Ğ Pz@IØ+ÚÌWBÛFtîÉÊãEf.'),78,444,25,6)+12
for w,y in ipairs(k.workNow())do
local X=bw[y]b.card(8,I,464,62,function()k.playWork(y)end)b.bold(18,I+7,O(X[3]),440,20)local aj=type(X[6])=='table'and((X[6].cash and' Â· $'..X[6].cash or'')..(X[6].rations and d(' Â· Á +')..X[6].rations or''))or d(' Â· ')
b.text(18,I+34,X[4]..d('  İXHDI-')..X[5]..aj..(X[8]and d(' Â· ')or''),440,17)I=I+69
end
b.text(16,I+6,d('Ğ‘Ò*NO]')..k.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local cg={{{'Ğ§fiÕ DR'},{'{n} NNÊoDYCìCfGû÷^wJGĞ£ÁPu×ÉOFBfWCqÃ~GĞœÅiXÄ ÆLöü.'},
{{{'õÛßÆLöPÆ'},{energy=-14,craft={7,4},tr=12},{'şÔdAf^ëóûüGıEûáü ÿÁzJÃ.'}},{{'şß&Uö İ$5'},{cash=-5,tr=9},{'ÀXB VÎEŞN.'}}},
{'Ğ˜u×ÉO[hEr:^ Ü=ÊZG{n} DMK=AZQiAÅ+VFËBKDßfFwi^N îEd.'},
{{{'ÀZIDVT'},{tr=15,mood=15,stress=-10},{'úPÁFJ XÜNÔFAÑtÇç.'}},{{'øCÈs'},{tr=8,rations=2},{'øEP*êADBp+.'}}}},
{{'Ğ‘~ÊEp'},{'ûĞ¯WANWC{R|R} pFâ€” UhM{n}Gâ€” şöWB~ÊXğ+ùÈVGş*XWXT[æF&N[Áü.'},
{{{'ıwß$10WB~V'},{cash=-10,tr=14,mood=6},{'{n}uLyTÉÊ@AÉiANÊP^Où.'}},{{'Ğ fëQFSçPiÎE=DV'},{tr=9,stress=-6},{'ÀHUp~AEs&GĞœpCÖE SAAKs-t é.'}}},
{'{n} {êÄÌ|êÄf}GäFNËèåSÅADN+[+GûúØãFâ€” UhM{é|+}Gâ€” ĞÔUpßjWC sü.'},
{{{'õÚINËËWBjÚ'},{tr=12,mood=12,stress=-12},{'Ğ•ò~ßíFdFSí{n} NëÉV.'}},{{'ärÈNëz[V'},{tr=10,fame=8,cash=6},{'øQóoe*DNOùF hZ.'}}}},
{{'À '},{'{n} SöW=Rö &NÊNurEAÅKÊ&VGÀJéuhJÌPj]yBŞØVFZ^yÒ.'},
{{{'÷ëÈN'},{tr=8,stress=4},{'{n}zYE{YJ|YJ}GûĞ¯ {J|J}GøErQ-t+ü.'}},{{'ÀrÈNBLÕ Ãp'},{cash=-4,energy=-10,tr=12},{'Ğ¢AqÓFCQFXo+Ş.'}}},
{'ÀhÁ &VGøCMNá]MÎELGúoVFt&ù NOPCrBAD~[&VTFBLIo=ÊK+ZTÌ.'},
{{{'ÀHXß{v}WBDñùö'},{tr=15,mood=14},{'úAóÇzÇBEX+UWÙj.'}},{{'ÀXßÜLOBİ$3'},{cash=-3,tr=12,stress=-6},{'Ğ¢LIrÈÆIZGĞ­t@ÊKL.'}}}},
{{'Ğ“'},{'Ğ£Ş~ HFA{n} ëÉV[K DYZGûĞ˜OGĞ­tPÍGĞ¯ÜHAË ãEåÄöÔXü.'},
{{{'÷ÆIZÔ DY'},{tr=15,stress=-4},{'ÀX DYZ ëJÙIEAŞCödGĞ“Up~AEKXFØEe.'}},{{'äÆAHËö Ë'},{tr=9,mood=8},{'Ğ“HuHJPJuES.'}}},
{'øö HqFSÃWCîEÊyÚG÷Pzê]{n}F{æ|N}zEOçGûĞ¢j àÔGĞ¯ {ÓÁ|Ó×}PyIeGÀZTCöPÆü.'},
{{{'Ğ‘Èíà'},{tr=18,fame=14,energy=-25,health=-3},{'õRAsLÜÃGĞ“sRFB{n}zCÅ{wLÄÌ|wLÄf}.'}},{{'Ğ“VIXÜhOÈö'},{tr=13,fame=8,energy=-12},{'ş ÇPzZCóÚIRUFAs Q~EX.'}}}},
{{'ş  '},{'õiróOFB+òYD:PyIe {c}FZ BZZFAoSZ ÖCÒùGûøZWCUpTFâ€”uHM{n}Gâ€” Ğ—föü.'},
{{{'ÀHYÈAKÓßÏ*KV'},{tr=12,mood=8},{'øBKVCiYCAtÛ-t~.'}},{{'ÀhÆAe Níİ$6'},{cash=-6,tr=14},{'{n}WöÊöFSí.'}}},
{'Ğ“e {c}uNÄÊÇözQFBKëÈÎïi+VFAYDiMå×ô'},{{{'Ğ£UpßoÖDË'},{tr=14,fame=12,mood=12},{'Ğ›öA+X~AoS+^[A×JG÷[ãE{n}FMD.'}},{{'Ğ£ÉÈwÿO'},{tr=18,stress=-6},{'úoSoLIrMPfGøBwe]ûĞ¢ZFtÊYQü.'}}}},
{{'Ğ“ÇBo'},{'{n}WCNUhÉÊ^Ù=ZzÚIVGĞœzÏNANDÁMÇFAOtÅKOFtÁÔ~GĞ“ÇAOö.'},
{{{'÷wNIÇAANRßKHÄ'},{tr=10,energy=-10,rations=2,trust=4},{'úBò=EYGøEÒ.'}},{{'ÀrÈqrIå'},{tr=8,craft={11,2}},{'Ğ“ÇÔ~AwB=FÆFKCKN.'}}},
{'÷Ù=BÕòåãOùG{n}^&hMoÁdCdGûıÚIÊ[{J|J}FKèéuLÖ*hÁGĞ yòÅhÁ?ü'},
{{{'ÀAåãOùPÆ'},{tr=16,mood=10,stress=-6},{'Ğ“Up~AEÇGıUp~rIoÉ@ô'}},{{'úÆAM{g} ñËP@'},{tr=11,energy=-6},{'Ğ‘ñèêÄfIDFÖÛ*A qrÃ]ûĞœJü.'}}}},
{{'Ğ‘'},{'{n}uHMÓÆIÖyË]ûúA{qî|qî×}üGúUPiOÃB {Î|Á}WCRGûĞ›dFâ€” EUhM{n}Gâ€” øCö G÷dü.'},
{{{'Ğ£ßELj'},{tr=15,energy=-10,craft={11,1}},{'ÀLÏCUEÖEûüïeCÖE~dô'}},{{'ärÈPLöö Y İ$4'},{cash=-4,tr=10},{'Ğ—BÛ*{n}^MzPÄS.'}}},
{'ÀXzêö MqrèÇÍAQÍAj]û÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£şõĞ«GÀĞ Ğ˜Ğ¥ĞıĞ˜ øĞ ÀĞ˜Ğ úşG{n}üGĞ¢AAAAXd*.'},
{{{'ÀhAoH'},{tr=14,satiety=40,mood=14},{'Ğœ@ö ÛCîE+rØMÇç]ûÀHü.'}},{{'úVßrZ'},{tr=16,mood=10},{'ÀrETóP*ÒùGĞ¢LIjuMô'}}}},
{{'şNÍCAÁÍ'},{'{n} {Y@|Y+} $20 BSjAAÁMàGûĞ¯ &NöFÆdCUGĞœÅiE&ü.'},
{{{'äQß$20ÜqNIYX'},{cash=-20,tr=18},{'şYXBpRBOuj@s:PFîBNÁ+.'}},{{'÷VIZFÃBh'},{tr=12,stress=8,health=-4},{'õÏÁPfWCrJrFØAÅHÄòLÁGıóyù.'}},{{'ø '},{tr=-8},{'õPÙy@C {g}uHófiAS.'}}},
{'{n}uhdMÃêGûõÙsIyùWC{J|J}GĞ—yIYÜêGĞ˜ ÿÁ][LI=^VBåRGĞœÅUL~ASF=DV?ü'},
{{{'õÚI@]ÑtÉd'},{cash=28,tr=10},{'{n} {Á|×}^u^d.'}},{{'õLÄIÃê'},{tr=18,mood=12,rec=1},{'ûĞ¢B[BfÔÇGĞ£ @[LIÆIü.'}}}},
{{'ÀÁWBDñù'},{'ş*@IuÚIæ*ÁuhXMÔÕGĞ¥ğ JÜÅêÄÌG{n} pMÎEALTÌ]ûıNGşíü.'},
{{{'ÀàHß Ë'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘ËuÁÔöJÜÁ ZïÄAKR~fIÃS.'}},{{'÷ÓTFÃEÁM{n}'},{tr=14,stress=-4},{'Ğ˜DhWBAAGşéùBWÁÔèV.'}}},
{'õuÚIfU^ÔÕBÁ RU^uJÃGĞ *ÁWCJFBqhJGĞ—Bd* {g}PPTFSzHM.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—+TFîÉVüFâ€”^ëJ{|}GĞ˜ Ë~{|} ~Vï  DeÄF&ËBJ.'}},{{'şß Yfiİ$2'},{cash=-2,tr=12,mood=14},{'÷ÑŠRFÅ&X[M+GøBKÕBãCÅ&T.'}}}},
{{'ÀÙ=OPJ'},{'{n} ÃŞ-t{J|J}P pÆG÷hèåZFHPXMuÚOùGûıBAJùiìCÅüFâ€”PÁM{é|+}.'},
{{{'õËßhË İ$14'},{cash=-14,tr=18,mood=6},{'ÀLÖC&^hRGÀ&ZPyIp &æ +.'}},{{'÷wNI@AEÙ='},{energy=-14,tr=13,trust=3,fame=4},{'ıóGĞ‘ãCzJ &FtJUJÌWB.'}}},
{'{n}^wNÊpÆ:^hSFéF~BAçGøCQÊXdERUSG{ú|ú+}^&hMof.'},{{{'õ '},{tr=15,mood=18,stress=-14,fame=6},{'õJÔ~ÌWBVCÔUd*VêGĞ¢ñùóô'}},{{'ÀHŞÈ~V'},{tr=10,cash=12,fame=4},{'Ğ—JÔéFDWCQ~FÖÇËÔR~AÆd.'}}}},
}k.VIL=cg
local function cV(aq)return(b.seed%97+aq.cid*5+aq.slot)%#cg+1 end
k.vilOf=cV
for y,z in ipairs(cg)do
k.defs['v'..y..'a']={t=z[1],x=z[2],o=z[3]}k.defs['v'..y..'b']={t=z[1],x=z[4],o=z[5]}end
k.later('quarrel peace',102,function()return d,k,W,R end)function k.cold(u)local c=u.key and k.vil[u.key];if c then c.q=b.elapsed or 0 end end
local function fI()local h,ad=m.S(b.hero),b.elapsed or 0
if not h or not b.Social or ad<k.vnext or b.noEvents then return end
local bF=b.Social.townPeople(h)
if#bF==0 then return end
local bd=W(#bF)for y=1,#bF do
local aq=bF[(bd+y)%#bF+1]local aH=h..':'..aq.slot
local c=k.vil[aH]or{s=0}local u={n=aq.name,f=aq.fem,c=h,key=aH}local be
if c.q then be=ad-c.q>=21 and'peace'or nil;if be then c.q=nil end
elseif c.s==0 and aq.trust>=30 then be='v'..cV(aq)..'a';c.s=1
elseif c.s==1 and aq.trust>=60 then be='v'..cV(aq)..'b';c.s=2
elseif c.s>=1 and aq.trust>=45 and W(60)==1 then be='quarrel'end
if be and k.push(be,u)then k.vil[aH]=c;k.vnext=ad+14+W(14);return end
end
end
local function ax()k.q,k.done,k.vil,k.vnext,k.workDay,k.workMsg={},{},{},20,-1,nil
k.rng=1+(b.seed or 1)%99991
end
g.reg('scenes',{reset=ax,day_step=function(a)k.workMsg=nil
if not m.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local L,D=b.future(1)for w,q in ipairs(b9)do if q[1]==D and q[2]==L then k.push(q[3],{c=m.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then fI()end end,extra=function()return{q=k.q,v=k.vil,n=k.vnext,w=k.workDay,r=k.rng}end,
setExtra=function(p)ax()k.q,k.vil,k.vnext,k.workDay,k.rng=p.q or{},p.v or{},p.n or(b.elapsed or 0)+7,p.w or-1,p.r or k.rng
for y=#k.q,1,-1 do local C=k.q[y];if type(C)~='table'or not k.mark(C.k or'')then table.remove(k.q,y)elseif not C.a then C.a={}end end
end,screens={scene=eI,season_work=eM},})
end
do
local b=g.V
local R,M,r,S,Q,aW=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp,g.math.abs
local d=b.L
local m,A,k=b.World,b.Hero,b.Scene
local W=k.dice
local function O(z)return d(z[1],z[2])end
local function ad()return b.elapsed or 0 end
local H={}b.Odds=H
local K
local function bR()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
K=bR()function H.get()return K end
local function bh()local a=b.person;if a and a.name then local X=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if K.w and K.w~=X then K=bR()end;K.w=X end;if not K.b and a and a.stats then K.b={};for f=1,6 do K.b[f]=a.stats[f]or 5 end end;return K.b or{5,5,5,5,5,5}end
function H.s(f)local a=b.person
local i=a and a.stats and a.stats[f]or 5
if not a then return i end
if f~=5 and(a.energy or 50)<20 then i=i-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then i=i-2 elseif(a.illness or 0)==1 and f<=2 then i=i-1 end
if f<=2 and(a.satiety or 50)<15 then i=i-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then i=i-1 end
return Q(i,1,10)end
local cc={{'fist',1,5,{'Ğ¢Á×[ÇS'},{'ŞæP ^~CoVê'}},{'pack',1,6,{'õö'},{'ØÆAÿÁ 10 FKÇèÎ'}},
{'glare',1,7,{'Ğ¢Á '},{' ö ÿ: +12'}},{'wind',2,5,{'õeCO'},{'dIÏNÿÊo8 XHDAã'}},{'hard',2,6,{'Ğ—'},{'YVCÏC'}},
{'nine',2,7,{'ı '},{'eCNDÁMîDFNiÎ'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'ÒOCCKA jZÜSñZ'}},{'duck',3,7,{'Ğ£Á'},{'éP ö ŞÁ[ÿ'}},{'trace',4,5,{'Ğ‘Õ^=U'},{'ñÔD[@Co10'}},
{'learn',4,6,{'Ğ‘ '},{'sÁBNDMÔpBNBîD'}},{'law',4,7,{'Ğ—QíqÃ+'},{' ÿCNÉÊAŞÁM@'}},
{'charm',5,5,{'ı '},{' ö ÿ: +10'}},{'trade',5,6,{'Ğ¢pU[~S'},{'BDöMÿÁzyÚö D'}},{'name',5,7,{'Ğ“ '},{'ÆdDINDÁMÔpBNBîD'}},
{'eye',6,5,{'Ğ“-'},{'KëèåNÜ Û'}},{'sense',6,6,{'Ğ¨ÆCDÏ'},{'ofWŞöMKAÏC'}},{'deft',6,7,{'ø'},{'KN&AQMoVêIã'}},
}H.PERK=cc
function H.has(Z)return K.k[Z]==true end
function H.level()bh();return K.l,K.x,40+K.l*30,K.f end
function H.xp(i)if not b.person or not b.person.alive then return end
bh();K.x=K.x+r(0,S(i))while K.l<18 and K.x>=40+K.l*30 do
K.x=K.x-(40+K.l*30);K.l=K.l+1;K.f=K.f+1
local c=d('Ğ£ ')..K.l..d('! ĞœØÖßUCO]ûıRüFûĞ Tü.')b.log(d('ú'),c);H.said=c;K.up=1
end
end
function H.canLearn(E)if K.k[E[1]]then return false,d('Ğ£ .')end
if(b.person.stats[E[2]]or 0)<E[3]then return false,d('ø: ')..b.lower(A.statNames()[E[2]])..' '..E[3]..'.'end
if K.f<1 then return false,d('øÊU OGĞ˜zÁMU*H@.')end
return true
end
function H.learn(E)local au,D=H.canLearn(E);if not au then b.err=D;return false end
return g.tx(function()K.k[E[1]]=true;K.f=K.f-1;K.up=nil;b.log(d('ú'),d('øUCO]')..O(E[4])..'.');return true end)end
local dT={{'÷'},{'ı'},{'Ğ›'},{'Ğ“'},{'ıBwÿÆÉ'},{'Ğ—'}}
function H.nick()local a,aF=b.person,1
for f=2,6 do if a.stats[f]>a.stats[aF]then aF=f end end
local aE=b.Street and b.Street.get()or{};local dZ=b.Ring and b.Ring.get()or{}if(dZ.w or 0)>=8 then return d('Ğ‘ù')elseif(aE.rep or 0)>=50 then return d('Ğ“ ù')elseif(aE.jobs or 0)>=12 then return d('Ğ¢')end
return O(dT[aF])end
local cb={{''},{'ÖdÒÏD'},{''},{''},{''},{''}}local function a8(an,fu,e2,eW)local i,aJ=an,{}for w,Y in ipairs(fu)do
local z,aC=Y[1],Y[2]if Y.k then z,aC=(H.s(Y.k)-5)*Y.w,cb[Y.k]end
z=S(z);i=i+z
if z~=0 then aJ[#aJ+1]={z,aC,#aJ}end
end
table.sort(aJ,function(u,G)if aW(u[1])==aW(G[1])then return u[3]<G[3]end;return aW(u[1])>aW(G[1])end)return S(Q(i,e2 or 3,eW or 92)),aJ
end
H.calc=a8
function H.why(aJ,i)local v={}for f=1,M(i or 3,#aJ)do v[#v+1]=O(aJ[f][2])..(aJ[f][1]>0 and' +'or' -')..aW(aJ[f][1])end
return table.concat(v,', ')end
local function ae(h)return b.Politics and b.Politics.getFame(h)or 0 end
H.fame=ae
function H.fameWord(h)local i=ae(h)return i>=50 and d('f yIöÚ')or i>=15 and d('Ef UpMe')or i>-15 and d('fÔAÅ+ö')or i>-50 and d('Ef UpMd')or d('f yIÚÌ')
end
function H.caught(...)return(g.F[4020]or g.cold(4020,function()return A,H,b,m,a8,ae end))(...)end
function H.talk(h,an,cT)local a=b.person;local e=ae(h)
return a8(an,{{k=5,w=5},{k=4,w=1},{e/4,e<0 and{'+^×É'}or{'wN^×É'}},{H.has('charm')and 10 or 0,{' '}},{(cT or 0)/3,{''}},{b.Items and b.Items.hasItem(4)and 4 or 0,{'ö'}},
{A.trait(a,'scar')and-4 or 0,{''}},{A.trait(a,'record')and-4 or 0,{''}},},3,95)end
function H.scare(h,an)local a=b.person;local e=ae(h)return a8(an,{{k=1,w=4},{k=5,w=2},{-e/3,e<0 and{'+^×É'}or{'f^TöMwæ'}},
{(b.Street and b.Street.get().rep or 0)/3,{'  ù'}},{A.craftLevel(a,24)/8,{''}},{A.trait(a,'scar')and 6 or 0,{''}},{H.has('glare')and 12 or 0,{'Á '}},},3,95)end
function H.fight(an,e9)
local a=b.person
return a8(an,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{A.craftLevel(a,24)/4,{''}},{a.inj and-15 or 0,{''}},e9},4,94)end
function H.run(an)return a8(an,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{''}},{A.trait(b.person,'lame')and-20 or 0,{''}}},5,95)end
function H.sneak(an)return a8(an,{{k=3,w=5},{k=6,w=3},{H.has('soft')and 12 or 0,{' '}},{A.trait(b.person,'lame')and-8 or 0,{''}}},5,95)end
function H.prey()local a=b.person
return S(Q(100-(H.s(5)-5)*9-(H.s(1)-5)*6-(H.s(6)-5)*4-A.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(A.age(a)>=60 and 20 or 0),20,190)*(H.has('sense')and 0.6 or 1))
end
function H.hit(i)return W(100)<=i end
local dO=3
function H.cap(f)local av=A.age(b.person)local i=M(10,bh()[f]+dO)if f<=3 then i=i-r(0,R((av-42)/8))elseif f==6 then i=i-r(0,R((av-55)/10))end
return r(2,i)end
local function cS(f,al,i)b.log(i>al and d('Ğ ')or d('Ğ“'),A.statNames()[f]..': '..al..' â†’ '..i..'.')end
function H.grow(f,cH)local a=b.person
if not a or not a.stats then return false end
local al=a.stats[f];K.d[f]=ad()if al>=H.cap(f)then K.p[f]=M(K.p[f],60);return false end
K.p[f]=K.p[f]+r(1,S(cH))if K.p[f]>=100 then K.p[f]=0;a.stats[f]=al+1;cS(f,al,al+1);return true end
return false
end
function H.sink(f,cH)local a=b.person
local al=a.stats[f]K.p[f]=K.p[f]-cH
if K.p[f]<0 then
if al>2 then K.p[f]=70;a.stats[f]=al-1;cS(f,al,al-1);return true end
K.p[f]=0
end
return false
end
function H.step(f)local a=b.person
local av=A.age(a)
local i=(12-a.stats[f])*0.9
if f<=3 then i=i*(av<30 and 1.2 or av<45 and 1 or av<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then i=i*0.4 end
return r(1,S(i))end
local bL={{{'Ğ“  '},{'Ğ“^JfILÏGäBo&ZDMÆOù.'},16},
{{'Ğ‘ÎPÇ eŞ'},{'÷wAóZzEàFJC ÉO.'},18},{{'Ğ¢OÜç'},{'Ğ¢AèPFVÁ* Ãç.'},14},
{{'şOAAqŞ'},{'Ğ˜uBĞPRÔÕGĞ¢LIi+VFqs.'},8},{{'Ğ¢QJÍ*Ç'},{'õ^óêG÷hÄòáFtJ wLÄÌ.'},8},
{{'øöÈBùj'},{'÷eíÄMÖ^=~ABHZGıHPÁ Ñts^=~ Bj.'},8},}function H.train(f)local a=b.person
if K.t==ad()then b.err=d('øBÎX[QT]NDMEô');return false end
if a.inj and f<=3 then b.err=d('÷+JBÖTCN.');return false end
if a.energy<bL[f][3]+10 then b.err=d('øÊ~ïTy.');return false end
if a.stats[f]>=H.cap(f)then b.err=d('Ğ­tÉu=RGıJCãEKLQ.');K.d[f]=ad()end
if not b.Week.spend(60)then return false end
return g.tx(function()K.t=ad();a.energy=a.energy-bL[f][3]local i=H.step(f)if f==4 then K.bk=K.bk+1 end
if f<=2 then a.satiety=r(0,a.satiety-5)end
H.xp(3);H.said=O(bL[f][2])..(H.grow(f,i)and' '..A.statNames()[f]..d(' Á!')or'')
return true
end)end
function H.read(i)K.bk=K.bk+(i or 1)end
function H.knows()local a=b.person
local i=r(H.s(4)*10+(H.has('trade')and 15 or 0),H.s(4)*6+M(40,K.bk*2),A.craftLevel(a,9)*2+30,A.craftLevel(a,11)*2+30)return i>=70 and r(5,45-S((i-70)*0.8))or nil
end
function H.guess(i,cM)local C=H.knows()if not C then return nil end
local bC=i*(100+(b.roll(cM or 1,977,2*C+1)-C-1)/2)/100
local Y=bC>=400 and 50 or bC>=80 and 10 or bC>=20 and 5 or 1
return r(1,S(bC*(100-C/2)/100/Y)*Y),r(2,S(bC*(100+C/2)/100/Y)*Y)
end
function H.birthday(a)local av=a.age or A.age(a);bh()local function aP(f,bd,eP)if av>=bd and(av-bd)%eP==0 then
if ad()-(K.d[f]or 0)<60 and W(2)==1 then b.log(d('Ğ“'),A.statNames()[f]..d(']Xi&D~AL= NO.'));return end
if a.stats[f]>2 then local al=a.stats[f];a.stats[f]=al-1;cS(f,al,al-1)end
end
end
aP(1,46,4);aP(2,48,4);aP(3,50,5);aP(6,58,6);aP(4,74,6)end
local function bI(a)if not a.alive or not a.stats then return end
bh()if(a.illness or 0)>=2 then H.sink(1,12);H.sink(2,18)end
for w,C in ipairs(a.ail or{})do if(C.s or 1)>=2 then H.sink(2,6);H.sink(1,4);break end end
if a.satiety<12 then H.sink(1,8)end
for f=1,6 do if a.stats[f]>bh()[f]and ad()-(K.d[f]or 0)>(f<=3 and 70 or 180)then H.sink(f,f<=3 and 5 or 2)end end
end
local d3={{'ÇFŞFHFf föÌ'},{'XHDFÎDÏFYC'},{'jçFSÍFFyÍ*'},
{'CUÚF+VCù@FÁ'},{'j C&ëÉöMAC+Şö'},{'KëAåNF@CÒ'}}local function eK(I)local a=b.person
local cB=A.statNames()for f=1,6 do
b.card(8,I,464,70)b.bold(18,I+5,cB[f]..' '..a.stats[f],190,19)b.text(206,I+7,a.stats[f]>=H.cap(f)and d('')or d(' ')..H.cap(f),90,16)b.text(300,I+7,O(bL[f][1]),166,15,true)
b.box(18,I+32,270,12);b.ink(20,I+34,R(266*Q(K.p[f],0,100)/100),8)b.text(18,I+48,O(d3[f]),272,14)b.btn(300,I+28,166,39,a.stats[f]>=H.cap(f)and d('À')or'+'..H.step(f)..'%',function()H.train(f)end)I=I+72
end
b.wrap(H.said or d('Ğ Pz@F1 fGĞ¢RE×ÊMVFYÕ*AYX.'),I+2,444,20,2)
end
local function eG(I)local a,cB=b.person,A.statNames()local u,G=b.pager(610,#cc,6)for f=u,G do
local E=cc[f];local bE=K.k[E[1]]b.card(8,I,464,62,function()H.learn(E)end)if bE then b.box(11,I+3,458,56);b.box(12,I+4,456,54)end
b.bold(20,I+7,(bE and'â— 'or'â—‹ ')..O(E[4]),270,20)
b.text(296,I+9,bE and d('')or cB[E[2]]..' '..a.stats[E[2]]..'/'..E[3],168,16)b.text(20,I+35,O(E[5]),440,16)I=I+66
end
end
local function es(...)return(g.F[4021]or g.cold(4021,function()return d,H,b,eG,eK,R,M end))(...)end
g.reg('odds',{reset=function()K=bR();H.said=nil end,week_end=bI,
extra=function()return K end,setExtra=function(p)K=bR();for f,z in pairs(p or{})do K[f]=z end end,deal_cards=function(ac)ac[#ac+1]={d('Ğ T]H@I')..H.level()..(K.f>0 and d(' Â·WUCO!')or''),function()H.said=nil;b.open('train',K.f>0 and 2 or 1)end}end,
screens={train=es},})
end
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local m,ai,af,A,ab,k=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene
if not k then return end
local W,bG=k.dice,k.say
local o={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}b.Family=o
local dQ={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local dM={{'õ'},{'ø'},{'÷Ñ„'},{'ş'},{'Ğ—'},{'Ğ'},{'õ'},{'Ğ›'}}
local function O(z)return d(z[1],z[2])end
local function ad()return b.elapsed or 0 end
function o.kidAge(f)return R((ad()-f.b)/365)end
local function bQ(p)return b.year-p.by end
local function dC(aC,aD)local c=aC:match('%S+$')or''if b.ru then
local an=c:gsub('Ğ°$','')
if an:match('Ğ¾Ğ²$')or an:match('ĞµĞ²$')or an:match('Ñ‘Ğ²$')or an:match('Ğ¸Ğ½$')then c=aD and an..'Ğ°'or an end
local c4=c:match('^(.*)ÑĞºĞ¸Ğ¹$')or c:match('^(.*)ÑĞºĞ°Ñ$')if c4 then c=c4..(aD and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return c
end
o.surname=dC
local function bk()local a=b.person;return a.housing~='none'and a.homeCid==m.S(b.hero)and m.S(b.hero)or nil end
function o.together()return o.p and o.p.st>=2 and o.p.cid==m.S(b.hero)end
local function bH()local B={};for w,f in ipairs(o.kids)do if not f.away then B[#B+1]=f end end;return B end
o.atHome=bH
k.ext.love=function(w,z)if o.p then o.p.love=Q(o.p.love+z,0,100);return d('Ğ‘ÒàI')..(z>0 and'+'or'')..z..'.'end end
k.ext.bond=function(w,z,u)local f=o.kids[u.k or 0];if f then f.bond=Q(f.bond+z,0,100);return f.n..d(']ÒàI')..(z>0 and'+'or'')..z..'.'end end
k.ext.kidcraft=function(w,z,u)local f=o.kids[u.k or 0];if f then f.craft=z end end
k.ext.kidedu=function(w,z,u)local f=o.kids[u.k or 0];if f then f.edu=r(f.edu or 1,z)end end
k.ext.away=function(w,w,u)local f=o.kids[u.k or 0];if f then f.away=true end end
function o.canCourt(aq)local a=b.person
return not o.p and aq.trust>=45 and A.age(a)>=18 and math.abs(aq.age-A.age(a))<=20
end
function o.court(...)return(g.F[4022]or g.cold(4022,function()return g,o,A,d,k,b,Q,W,ad,bG end))(...)end
local function dp(fq)local E=o.p
if not E then return end
local i=E.n
o.p,o.due,o.want=nil,nil,false
for w,j in ipairs(af.contacts)do if j.name==i then j.trust=M(j.trust or 14,25)end end
b.log(d('÷'),i..': '..fq)
end
local function d7(aD,b6,aC)local L,D=b.day,b.current()local f={n=aC,f=aD,b=ad()-b6*365,by=b.year-b6,m=D,d=M(L,28),bond=b6>0 and 35 or 60,done=b6,edu=1}o.kids[#o.kids+1]=f
o.due,o.want=nil,false
b.log(d('÷'),d('õ^sCLIÆI')..aC..'.')
return#o.kids
end
local function dv(aD,y)return O((aD and dM or dQ)[(y-1)%8+1])end
local function df(aD,bd)for y=0,7 do
local i,cU=dv(aD,bd+y),false
for w,f in ipairs(o.kids)do cU=cU or f.n==i end
if not cU then return i end
end
return dv(aD,bd)
end
local function fM(...)return(g.F[4023]or g.cold(4023,function()return o,af,d,k,b,m,Q end))(...)end
k.later('love_first:must wedding:must quarrel_money quarrel_time partner_ill partner_offer partner_day leaving:must:quiet expecting:must born:must adopt:must:quiet k1 k3 k5 k7 k9 k11 k13 k15 k18 k_letter k_help kin_ill kin_parcel kin_help kin_dead:must kin_house:must:quiet',103,function()return o,ab,d,k,b,d7,Q,W,R,df,dp,r,ad,bG,fM end)function o.cure(i,ed)for w,f in ipairs(o.kin)do if f.n==i then f.sick=W(100)>ed and ad()+20+W(30)or nil end end
end
function o.weekCost()local j=0
for w,f in ipairs(bH())do local u=o.kidAge(f);j=j+(u<7 and 2 or u<16 and 3 or 1)end
return j
end
function o.weekIncome()
local E=o.p
if not E or E.st<2 then return 0 end
local c7=false
for w,f in ipairs(bH())do if o.kidAge(f)<3 then c7=true end end
local fL=ai.meanWeeklyWage(m.Cities()[E.cid])or 20
return c7 and 0 or r(1,S(fL*0.2))end
local dU={1,3,5,7,9,11,13,15,18}
local dV={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bI(a,J)if not a.alive then return end
local E=o.p
local aM,bl=o.weekCost(),o.weekIncome()a.cash=a.cash+bl
local bm=M(a.cash,aM);a.cash=a.cash-bm
if J then J.family=(J.family or 0)+bl-bm end
if bm<aM then
for w,f in ipairs(bH())do f.bond=r(0,f.bond-3)end
if E then E.love=r(0,E.love-3)end
a.stress=Q((a.stress or 0)+6,0,100)if J then J.note=d('ıVWCQ~Eo=Üw.')end
end
if E then
local dk=ad()-(E.seen or 0)local c6=E.cid~=m.S(b.hero)if dk>21 or(c6 and dk>10)then E.love=r(0,E.love-(c6 and 3 or 2))elseif E.st>=2 and E.love<90 then E.love=E.love+1 end
if E.love<=12 and k.push('leaving',{n=E.n:match('^%S+')or E.n,f=E.f,c=E.cid})then return end
if E.st==2 and E.love>=75 and not E.asked and o.together()and k.push('wedding',{n=E.n:match('^%S+')or E.n,f=E.f})then E.asked=ad();return end
if E.asked and ad()-E.asked>120 then E.asked=nil end
end
if o.due and ad()>=o.due and(not E or o.together())then
o.due=nil
if k.push('born',{f=W(2)==1,i=W(8)})then return end
o.due=ad()end
for y,f in ipairs(o.kids)do
local u=o.kidAge(f)for w,at in ipairs(dU)do
if u>=at and f.done<at and not f.away then
f.done=at
if u<=at+1 and k.push('k'..at,{n=f.n,f=f.f,k=y})then return end
end
end
end
if ad()<o.gap then return end
local ag={}if o.together()then for w,c in ipairs(dV)do ag[#ag+1]={c,{n=E.n:match('^%S+')or E.n,f=E.f}}end end
for y,f in ipairs(o.kids)do
if f.away and o.kidAge(f)>=18 then ag[#ag+1]={(f.bond>=60 and a.cash<40)and'k_help'or'k_letter',{n=f.n,f=f.f,k=y}}end
end
for w,f in ipairs(o.kin)do
if not f.sick then
local aP=bQ(f)>=62
ag[#ag+1]={aP and W(2)==1 and'kin_ill'or W(2)==1 and'kin_parcel'or'kin_help',{n=f.n,f=f.f,c=a.home}}end
end
if#ag>0 and W(3)==1 then
local C=ag[W(#ag)]if C[1]~=o.last and k.push(C[1],C[2])then o.last=C[1];o.gap=ad()+26+W(24)end
end
end
local function e8(a)local E=o.p
if E and o.want and not o.due and o.together()and E.love>=50 and(E.f and true or false)~=(a.sex==2)then
if r(E.f and bQ(E)or 0,a.sex==2 and A.age(a)or 0)<45 and W(4)==1 then
o.due=ad()+250+W(25);o.want=false
k.push('expecting',{n=E.n:match('^%S+')or E.n,f=E.f})end
end
for y=#o.kin,1,-1 do
local f=o.kin[y]local u=bQ(f)if(f.sick and ad()>=f.sick)or(u>=70 and W(1000)<=(u-66)*2)then
if not k.push('kin_dead',{n=f.n,f=f.f,c=a.home})then break end
table.remove(o.kin,y)
if#o.kin==0 then
a.noKin=true
k.push('kin_house',{c=a.home})ab.syncHousing()end
break
end
end
end
function o.heirs()local B={}for y,f in ipairs(o.kids)do if o.kidAge(f)>=1 then B[#B+1]=y end end
table.sort(B,function(u,G)return o.kids[u].b<o.kids[G].b end)
return B
end
function o.continueAs(...)return(g.F[4024]or g.cold(4024,function()return g,o,ab,af,d,k,b,m,Q,W,R,r,ad,dC end))(...)end
local d1={{''},{'Á '},{' '}}local function fi(...)return(g.F[4025]or g.cold(4025,function()return g,o,ab,d,b,m,Q,R,bk,dp,r,ad end))(...)end
local function ez(...)return(g.F[4026]or g.cold(4026,function()return g,o,d,d1,k,O,b,m,bQ,Q,W,R,df,bk,r,M,ad,fi end))(...)end
local cZ={{' '},{'XMåY'},{'ÿ'},{'OêTV'}}local function eE(...)return(g.F[4027]or g.cold(4027,function()return g,cZ,o,A,d,O,b,Q,R,bk,r,M,ad end))(...)end
local function eC(...)return(g.F[4028]or g.cold(4028,function()return cZ,o,A,d,O,b end))(...)end
local function ax()o.p,o.kids,o.kin,o.want,o.due,o.gap,o.gen,o.sel,o.last,o.adoptDay,o.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function o.begin(a)ax()k.rng=1+(b.seed*7+11)%99991
if a.noKin then return end
local av=A.age(a)for y,e in ipairs({true,false})do
local u=av+19+W(14)if u<78 and not(a.noDad and not e)then o.kin[#o.kin+1]={n=e and d('Ğœ')or d('úù'),f=e,by=b.year-u}end
end
end
g.reg('family',{reset=ax,week_end=bI,day_step=function(a)local D=b.current()if o.mon~=D then if o.mon then e8(a)end;o.mon=D end
end,extra=function()return{p=o.p,k=o.kids,o=o.kin,w=o.want,d=o.due,g=o.gap,n=o.gen,l=o.last,a=o.adoptDay,m=o.mon}end,
setExtra=function(p)ax()o.p,o.kids,o.kin,o.want,o.due=p.p,p.k or{},p.o or{},p.w or false,p.d
o.gap,o.gen,o.last,o.adoptDay,o.mon=p.g or(b.elapsed or 0)+20,p.n or 1,p.l,p.a,p.m
if not p.o and b.person and(b.elapsed or 0)>0 then o.begin(b.person)end
end,deal_cards=function(ac)local E,i=o.p,#bH()ac[#ac+1]={d('÷: ')..(E and E.n..(i>0 and d('FV*Z]')..i or'')or i>0 and d('V*Z]')..i or#o.kin>0 and d('')or d('KèOÃ')),b.go('family')}
end,screens={family=ez,kid=eE,heir=eC},})
end
do
local b=g.V
local R,M,r,S,Q=g.math.fl,g.math.min,g.math.max,g.math.round,g.math.clamp
local d=b.L
local m,A,ab,bO,k=b.World,b.Hero,b.Items,b.Store,b.Scene
if not k then return end
local W=k.dice
local function O(z)return d(z[1],z[2])end
local F={gap=30,mon=nil,workDay=-1,free=300}b.Home=F
local cf={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úeÜ'},16,{' [EI2uèW=RöP ×Uö'}},
{'furn',{'ĞœRI[~ùU'},22,{' ù +20%'}},{'power',{'Ğ­hÆÏ'},40,{'  :  +2  '},1900},{'pipes',{'õXÓXÜÉ+'},46,{' +2  ö,  -1  '},1885},
}F.UP=cf
local ca,c_,dR=12,6,4
F.MAX_ROOMS=ca
local c2={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ş'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  ö  ö,  '}},
{'work',{'Ğœ'},48,{'LO*qN&uEÉs sy'}},{'nursery',{'ı'},30,{'   +1  ö'}},{'gym',{'÷'},30,{' +1  ö,  -1  '}},
{'office',{'ş'},36,{' +1  ö,  Ñ   '}},{'rent',{'şZQB~ù'},26,{'~ùuQMSöW=RöFEAKÃd'}},
{'dorm',{'ş'},34,{'VCÃç]XPÔpBNBãFd îD'}},{'shop',{'Ğœ'},70,{'@BK ğFãELÖ*Ñá;P ãZ eCQMã'},true},
{'plant',{'Ğ¦'},95,{'@BKuHXDÏFãELÖ*Ñá; :WDHOC-2'},true},{'bath',{'Ğ‘'},36,{'Li-3 SPL; ãELÖ*Ñá'},true,nil,true},
{'garage',{'Ğ“'},55,{'ÍWCöFséMÏC; ãELÖ*Ñá'},true,1905,true},}F.ROOMS=c2
local bu={}for w,Y in ipairs(c2)do bu[Y[1]]=Y end
function F.roomName(f)return f=='empty'and d('ÀD[ZQ')or O(bu[f][2])end
function F.total(q)local i=0;for w,e in ipairs(F.rooms(q))do i=i+#e end;return i end
function F.count(q,ay)local i=0;for w,e in ipairs(F.rooms(q))do for w,f in ipairs(e)do if f==ay then i=i+1 end end end;return i end
function F.shape(q)local v={};for f,e in ipairs(F.rooms(q))do v[f]=#e end;return v end
local function fz(...)return(g.F[4029]or g.cold(4029,function()return ca,c_ end))(...)end
function F.rooms(...)return(g.F[4030]or g.cold(4030,function()return b,fz end))(...)end
local bt={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function F.ownRooms(q)local i=0;for w,e in ipairs(F.rooms(q))do for w,f in ipairs(e)do if not bt[f]then i=i+1 end end end;return i end
function F.roomIncome(...)return(g.F[4031]or g.cold(4031,function()return F,ab,bt,r,S end))(...)end
local function cJ(q,aQ)
local a=b.person
if q.cond<4 then b.err=d('÷+JBsé:^àOCZBOC4.');return false end
if a.cash<aQ then b.err=d('øCQÊ')..b.dollars(aQ-a.cash)..'.';return false end
return true
end
function F.setRoom(...)return(g.F[4032]or g.cold(4032,function()return g,F,d,bt,bu,b,Q,cJ end))(...)end
function F.allLet(q,ay)local i=0
for w,e in ipairs(F.rooms(q))do for w,f in ipairs(e)do if not bt[f]then i=i+1 end end end
local aQ=i*bu[ay][3]return i,aQ,function()
if not cJ(q,aQ)then return false end
return g.tx(function()b.person.cash=b.person.cash-aQ
for w,e in ipairs(q.r)do for j,f in ipairs(e)do if not bt[f]then e[j]=ay end end end
return true
end)end
end
function F.canAdd(q,e)local Y=F.rooms(q)if not b.Market.hasYard(q)or F.total(q)>=ca then return false end
if e==#Y+1 then return e<=dR end
return Y[e]~=nil and#Y[e]<(e==1 and c_ or#Y[e-1])end
function F.addCost(h,e)return r(16,S((ab.homePrice(m.Cities()[h])or 300)*(e>1 and 0.19 or 0.22)))end
function F.addRoom(q,h,e)local aQ=F.addCost(h,e)
if not F.canAdd(q,e)or not cJ(q,aQ)then return false end
return g.tx(function()b.person.cash=b.person.cash-aQ
local Y=F.rooms(q)Y[e]=Y[e]or{}Y[e][#Y[e]+1]='empty'q.f=(q.f or 1)+0.18
q.upkeep=(q.upkeep or 4)+1
b.log(d('ı'),(e>1 and d('øU[ZQB+êFÎE')or d('ÀhDHè&UFZ+M'))..F.total(q)..'.')
if b.Town then b.Town.touch()end
return true
end)end
function F.upName(a0,h)if a0[1]=='stove'then return b.modernTown(h)and d('Ğ‘QA&O')or d('ø ')end
if a0[1]=='garden'and b.modernTown(h)then return d('÷  ù')end
if a0[1]=='power'and b.year>=1945 then return d('øU[ÓXS')end
return O(a0[2])end
function F.target()local h=m.S(b.hero)if not h then return nil end
for w,q in ipairs(ab.props(h))do if q==b.estate then return q,h end end
return F.here()
end
function F.here()local a,h=b.person,m.S(b.hero)local q=h and ab.ownedHome[h]if q and not q.tenant and a.housing=='own'then return q,h end
end
function F.has(q,f)return q~=nil and F.count(q,f)>0 end
local function ap(q,f)return q and(q.up and q.up[f]or bu[f]and F.count(q,f)>0)end
local function dF(a)local aF,bB=4,0
for j,z in pairs(a.crafts or{})do if z>bB then aF,bB=j,z end end
return aF,bB
end
function F.buildKey(f)for y,a0 in ipairs(cf)do if a0[1]==f then return F.build(y)end end end
function F.build(...)return(g.F[4033]or g.cold(4033,function()return g,F,d,cf,b,Q,ap end))(...)end
function F.evening(...)return(g.F[4034]or g.cold(4034,function()return g,A,F,d,b,W,R,ap,dF end))(...)end
k.ext.cond=function(w,z)local q=F.here();if q then q.cond=Q(q.cond+z,1,10);return d('ı ')..(z>0 and'+'or'')..z..'.'end end
k.later('leak mice wall lodger orchard guests',104,function()return d,k,b,W end)local function bI(a,J)for w,C in ipairs(ab.allProps())do
local h,q=C[1],C[2]local v=m.Cities()[h]if not q.tenant and q.cond>=3 then
local i=F.roomIncome(q,v)if i>0 then
a.cash=a.cash+i;q.wear=(q.wear or 0)+1
if J then J.earned=J.earned+i end
end
end
if ap(q,'garden')and b.current()>=5 and b.current()<=10 and h==m.S(b.hero)then
local aE=bO.swapActiveTown(h)if(aE.locker[1]or 0)<12 then aE.locker[1]=(aE.locker[1]or 0)+2;aE.dirty=true end
end
end
local q=F.here()if q then
local dA=F.count(q,'books')
if dA>0 then local j,bB=dF(a);if bB>0 then A.gainCraft(a,j,M(2,dA))end end
if ap(q,'gym')then A.heal(a,1)end
if ap(q,'office')then A.gainCraft(a,16,1)end
if ap(q,'stove')and(b.current()>=11 or b.current()<=3)then A.heal(a,1)end
if ap(q,'pipes')then A.heal(a,2)end
if ap(q,'nursery')and b.Family then for w,f in ipairs(b.Family.atHome())do f.bond=M(100,f.bond+1)end end
end
if(b.elapsed or 0)<F.gap then return end
local ag={}if q then
ag={'mice','wall'}if q.cond<=7 then ag[#ag+1]='leak';ag[#ag+1]='leak'end
if ap(q,'rent')then ag[#ag+1]='lodger'end
if ap(q,'garden')and(b.current()==9 or b.current()==8)then ag[#ag+1]='orchard';ag[#ag+1]='orchard'end
end
if a.cash>=600 and m.S(b.hero)then ag[#ag+1]='guests'end
if#ag>0 and W(3)==1 then
local f=ag[W(#ag)]
if f~=F.last and k.push(f,{})then F.last=f;F.gap=(b.elapsed or 0)+35+W(30)end
end
end
function F.monthTax(a)local co=-1
co=co+#ab.allProps()return r(0,S((a.cash-F.free)*0.015))+r(0,co)*4
end
local function em(a,J)
local q=F.here()if q then
if ap(q,'stove')and(b.current()>=11 or b.current()<=3)then a.energy=M(100,a.energy+5)end
if ap(q,'bed')then a.energy=M(100,a.energy+4)end
if ap(q,'kitchen')then a.satiety=M(100,a.satiety+5)end
if ap(q,'living')then a.mood=M(100,(a.mood or 60)+2)end
if ap(q,'gym')then a.stress=r(0,(a.stress or 0)-1)end
if ap(q,'plant')then a.mood=r(0,(a.mood or 60)-2)end
if ap(q,'power')then a.mood=M(100,(a.mood or 60)+2)end
if ap(q,'pipes')then a.stress=r(0,(a.stress or 0)-1)end
if ap(q,'bath')then a.stress=r(0,(a.stress or 0)-3)end
end
local D=b.current()if F.mon~=D then
if F.mon then
local cR=M(a.cash,F.monthTax(a))if cR>0 then a.cash=a.cash-cR;if J then J.tax=(J.tax or 0)+cR end end
end
F.mon=D
end
end
local function eD()local q,h=F.target()if not q then b.screen=m.S(b.hero)and'housing'or'map';return end
b.House.screen(q,h)end
local function ax()F.gap,F.mon,F.workDay,F.last=30,nil,-1,nil end
g.reg('home',{reset=ax,day_step=em,week_end=bI,extra=function()local b5={}for h,q in pairs(ab.ownedHome)do if q.up then b5[h]=q.up end end
return{u=b5,g=F.gap,m=F.mon,w=F.workDay,l=F.last}end,setExtra=function(p)ax()for h,b5 in pairs(p.u or{})do if ab.ownedHome[h]then ab.ownedHome[h].up=b5 end end
F.gap,F.mon,F.workDay,F.last=p.g or(b.elapsed or 0)+30,p.m,p.w or-1,p.l
end,screens={home_up=eD},})
end

end