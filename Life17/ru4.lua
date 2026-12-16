local o=L17
do
local a=o.V
local _,G,r,x,v=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b=a.L
local m,s,bw=a.World,a.Hero,a.Store
local j={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function j.shelterInfo(c)local e=m.S(a.hero)local ac=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',b('ı'),o.cfg.sleepDorm
end
if ac and ac.syncHousing then ac.syncHousing()end
if c.housing=='hotel'then return'home',b('Ğ“ù'),o.cfg.sleepHome end
if e and(c.housing=='relatives'or c.housing=='rent'or c.housing=='own')then
if c.housing=='rent'and ac and ac.lease and ac.lease.kind=='dorm'then
return'dorm',b('úÿ'),o.cfg.sleepDorm
end
local a7=c.housing=='own'and b('÷ ')
or c.housing=='relatives'and b('Ğ£ ')or b('÷ÑŠÁY~WQ')return'home',a7,o.cfg.sleepHome
elseif c.tent then
return'tent',b('À'),o.cfg.sleepTent
end
return'open',b('ÓùFİBU'),o.cfg.sleepOpen
end
function j.shiftEnergyCost()local g=a.Jobs and a.Jobs.current
if not g then return 0 end
local aM=(g.load==1 and 3 or g.load==2 and 5 or 7)+(j.tempo=='hard'and 2 or 0)return aM*8+(s.trait(a.person,'lame')and g.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(g)or 0)
end
local function au(c)local g=a.Jobs and a.Jobs.current
local e=g and g.craftId or nil
return{startCash=c.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=c.health,startEnergy=c.energy,startSatiety=c.satiety,startStress=c.stress or 0,craftId=e,startCraft=e and s.craftLevel(c,e)or 0,}end
function j.dayLimit()local aH=a.Jobs and a.Jobs.current
local bd=aH and a.weekday()<=5 and aH.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(aH.leaveUntil or 0)
return bd and 15*60 or 23*60,bd
end
function j.minutesLeft()return j.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function j.spend(cA)if j.minutesLeft()<cA then
local E,bd=j.dayLimit()a.err=bd and b('÷X~ÿÁ Y*[XVCÇ~W@HøSCûşhüRï.')
or b('şhIpW@ëâ€” LAQHøSCûşhüRï.')return false
end
local Q=(a.hour or 8)*60+(a.minute or 0)+cA
a.hour,a.minute=_(Q/60),Q%60
a.dirty=true
return true
end
local c5={[2]=31,[4]=42,[7]=56}
function j.dailyBurn(k)local bM=k and k.loadToday or 1
return(bM==3 and 34 or bM==2 and 31 or 28)+(bM>0 and j.tempo=='hard'and k and k.loadToday and 2 or 0)end
local function dy(c,k)local dg=j.dailyBurn(k)k.loadToday=nil
local K=0
local aq=a.Jobs and a.Jobs.current
local cH=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if cH then K=29
elseif m.S(a.hero)and c.cash>=2 then
local aP=j.foodPlan
local cY=(8-a.weekday())%7+1
if aP>2 and c.cash<aP*cY then aP=c.cash>=4*cY and 4 or 2 end
local dw=a.Events and a.Events.foodExtra()or 0
local H=G(c.cash,aP+dw)c.cash=c.cash-H
k.foodSpent=k.foodSpent+H
K=c5[aP]or 31
if aP>=7 then c.mood=v((c.mood or 60)+4,0,100);c.stress=r(0,(c.stress or 0)-2)end
elseif(c.rations or 0)>0 then
c.rations=c.rations-1;K=40
elseif aq and m.S(a.hero)and(aq.owed or 0)+2<=aq.weeklyPay*(aq.shiftsDone or 0)/5 then
aq.owed=(aq.owed or 0)+2;K=31
k.note=b('úuMBt+:RK Lê.')
elseif m.S(a.hero)and c.satiety<45 then
K=26;c.mood=v((c.mood or 60)-4,0,100);c.stress=G(100,(c.stress or 0)+2)k.note=(m.city(a.hero)or{}).class==1 and b('øW@Bñu*GFñÔBÿÁ XÛñU.')or b('Ğ•BtÊd[SPV^Dy[* êFQEryS[.')
end
if not aq and not cH and m.S(a.hero)and c.cash<20 and(a.elapsed or 0)>=(c.poorDay or 0)then
c.poorDay=(a.elapsed or 0)+14
k.stopReason=b('şhB&ÄXFAJifUHØO*ûĞœÅüFûãiüHÀGä~YÁŞRôÕFA&ÈÿBÅIÜY.')
end
c.satiety=v(c.satiety-dg+K,0,100)if K==0 and c.satiety<30 then
k.stopCode='hunger'k.stopReason=b('Ğ•DI=ód*=KB=FBíñ.')end
end
function j.passNight(k,aE)local c=a.person
if not c or not c.alive then return'dead'end
k=k or j.acc or au(c)local ac,h=a.Items,a.Jobs
o.emit('day_step',c,k)if c.cash<4 and a.Biz then for E,aN in ipairs(a.Biz.firms)do if aN.cash>=15 then aN.cash=aN.cash-10;c.cash=c.cash+10;break end end end
dy(c,k)if ac and ac.lease then
local ed=(ac.lease.weekly or 8)/7.0
ac.accrueRentNight()k.rentAccrued=k.rentAccrued+ed
end
local bz=aE or(j.shelterInfo(c))local b6=bz=='open'and m.city(a.hero)if b6 and not b6.ghost and c.cash>=2 then
local cn=b6.class>=3 and c.cash>=3 and 3 or 2
c.cash=c.cash-cn;k.rentAccrued=k.rentAccrued+cn;bz='dorm'k.note=k.note or b('øóMBtVH÷OSC@Á*ûĞœÅüFûĞ–@Áü.')end
local bb=c.health
s.sleepNight(c,bz)if c.alive and c.health<35 and bb>c.health and not k.stopReason and(a.elapsed or 0)>=(c.weakDay or 0)then
c.weakDay=(a.elapsed or 0)+7
k.stopCode='ill';k.stopReason=b('Ğ—+GC&ÄX*')..x(c.health)..b('HøğÉRJFuABİ.')
end
local eb,a7,ee=a.future(1)local eg=a.year
a.day=eb;a.date(a7);a.year=ee;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
k.daysLived=k.daysLived+1
if c.alive and a.current()==(c.m or 7)and a.day==(c.day or 1)then s.birthday(c)end
if a.year>eg then o.emit('year_end',a.year)end
if c.alive and a.weekday()==1 then
if h and h.current then k.earned=k.earned+h.closePayWeek(k)end
o.emit('week_end',c,k)end
if not c.alive then j.die(k);return'dead'end
if k.stopReason then return'paused'end
return'ok'end
j.finishDayEvening=j.passNight
function j.die(k)k=k or{}k.stopReason=b('Ğ–IG~ÖM.')j.remainingDays,j.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if o.screens.bio_end then a.screen='bio_end'end
end
function j.travel(U,aE,k)local c=a.person
k=k or au(c)U=r(1,x(U))local cB=aE=='ride'and 24 or 22
while(a.hour or 8)+U>=cB do
U=U-(cB-(a.hour or 8))if j.passNight(k,aE)=='dead'then return false,k end
if aE=='ride'then U=U-8 end
if U<=0 then U=0;break end
end
a.hour=G(22,(a.hour or 8)+r(0,U))return c.alive,k
end
function j.restDay()local c=a.person
local k=au(c)c.stress=r(0,(c.stress or 0)-12)c.mood=v((c.mood or 50)+6,0,100)
local aH=a.Jobs and a.Jobs.current
if aH and a.weekday()<=5 then aH.lastShiftDay=a.elapsed end
return j.passNight(k)end
function j.stepOneDay(k)local c=a.person
if not c or not c.alive then return'dead'end
k=k or au(c)o.emit('morning',c,k)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return j.passNight(k,'dorm')end
if(c.illness or 0)>=2 then
k.stopCode='ill'k.sickDays=(k.sickDays or 0)+1
local cW=j.passNight(k)if cW~='dead'and(c.illness or 0)>=2 then
k.stopReason=b('öfPEyfBSHøğhRJ @BTD[.')
return'paused'end
return cW
end
local cZ=a.weekday()local h=a.Jobs
if h and h.current and cZ<=5 and h.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local f=m.Cities()[h.current.cid]if f and#f.cells>2 and c.cash>=1 and m.S(a.hero)==h.current.cid then
c.cash=c.cash-1;k.transitSpent=k.transitSpent+1
end
k.loadToday=h.current.load
local c3,bZ=h.workShift(j.tempo)k.daysWorked=k.daysWorked+(c3 or 0)if(c3 or 0)==0 then k.loadToday=nil end
if bZ=='event'and h.pendingEvent then
return'event'elseif type(bZ)=='string'then
k.stopCode=(c.illness or 0)>0 and'ill'or'exhausted'k.stopReason=bZ
c.stress=r(0,(c.stress or 0)-8)return j.passNight(k)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif cZ>=6 then
c.stress=r(0,(c.stress or 0)-12)c.mood=v((c.mood or 50)+6,0,100)end
return j.passNight(k)end
local function aI(k,ev)j.lastReport=k;j.acc=nil;a.busySub=nil
local c=a.person
if not c.alive then a.screen=o.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif ev then a.screen='week_report'else
local function y(az,bb)local A=x(az-(bb or az));return(A>=0 and'+'or'')..A end
a.err=k.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..b(' ')..y(c.cash,k.startCash)
..b(' sXGDI')..y(c.energy,k.startEnergy)..b(' sZDI')..y(c.satiety,k.startSatiety)..(k.daysWorked>0 and b(' s&iJiY')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=m.S(a.hero)and'place'or'map'end
end
end
j.afterTurn,j.newLedger=aI,au
function j.resolveShiftChoice(ch)o.tx(function()if ch then ch()end
local k=j.acc or au(a.person)j.acc=k
local aC=j.passNight(k)if aC=='paused'or aC=='dead'then aI(k,true);return end
if j.remainingDays>0 then j.advanceTurn()else aI(k,k.daysLived>1)end
end)end
function j.advanceTurn(dR)local c=a.person
if not c then return end
if not c.alive then j.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
o.tx(function()local dY=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local aG=dR or(j.remainingDays>0 and j.remainingDays)or(dY and 7 or 1)local k=j.acc or au(c)j.acc=k
a.weekTempo=j.tempo
a.cancel=nil
for y=1,aG do
a.busySub=b(' ')..y..b('  ')..aG
a.pause(6)local aC=j.stepOneDay(k)if aC=='event'then
if aG>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()aC=j.passNight(k)else
j.remainingDays=aG-y
a.screen='shift_event'return
end
end
local ek=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if aC=='paused'or aC=='dead'or ek then
j.remainingDays=c.alive and r(0,aG-y)or 0
aI(k,true)return
end
if a.cancel then
a.cancel=nil
j.remainingDays=0
if y<aG then k.note=b('úäVhEe.')end
aI(k,true)return
end
end
j.remainingDays=0
aI(k,aG>1 or k.daysLived>1)end)end
function j.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function dC()local at=a.Jobs and a.Jobs.pendingEvent
if not at then a.screen='place';return end
a.header(at.title)local l=a.wrap(at.desc,82,442,26)for V,cE in ipairs(at.opts)do
a.btn(8,r(250,l+20)+(V-1)*76,464,68,cE[1],function()j.resolveShiftChoice(cE[2])
end)end
end
function j.diagnose(c,p)local er,bX,bt=j.shelterInfo(c)local ba=j.shiftEnergyCost()local e=m.S(a.hero)if(c.illness or 0)>=1 or(p and p.stopCode=='ill')then
local cr=(c.meds or 0)>0
return{title=b('øĞ£Ğ–øú Ğ›Ğ•Ğ§Ğ•øĞ˜Ğ•: ')..s.illName(c.illness),
body=b('Ğ‘yÜIiOàÔ+GCB@H÷A&ÆXKÈ*ÌhRJ @BTD[.'),btn=cr and b('ÀoßITD[')
or b('ı '),act=function()if cr then
o.tx(function()c.meds=c.meds-1;c.illness=r(0,(c.illness or 1)-1);s.heal(c,8)end)else
a.screen='clinic'end
end}end
if er=='open'and(ba>bt or c.energy<50 or(p and p.stopCode=='exhausted'))then
return{title=b('ÀĞ Ğ˜Ğ§Ğ˜øĞ Ğ˜÷Ğ¢úĞ©Ğ•øĞ˜Ğ¯: øĞ•Ğ¢ Ğ–Ğ˜Ğ›Ğ¬Ğ¯!'),body=b('ö   ù:   ÿ  24 ,    '..r(32,ba)..'. ø .'),
btn=e and b('ø Á')or b('ú '),act=a.go(e and'housing'or'map'),}end
if(p and p.stopCode=='exhausted')or c.energy<40 or(ba>0 and ba>bt)then
local bI=(j.tempo=='hard')return{title=bI and b('Ğ˜÷Ğ¢úĞ©Ğ•øĞ˜Ğ•: ÷Ğ›Ğ˜Ğ¨ıúĞœ Ğ¢Ğ¯Ğ–ĞĞ›Ğ«Ğ™ Ğ¢Ğ•ĞœÀ!')
or b('Ğ¤Ğ˜Ğ—Ğ˜Ğ§Ğ•÷ıĞĞ¯ Ğ£÷Ğ¢ĞĞ›ú÷Ğ¢Ğ¬ (ĞœĞĞ›ú Ğ‘úşĞ ú÷Ğ¢Ğ˜)'),body=bI
and b('÷   '..ba..' ,   ÿ '..bt..'. Ğ¢   .')
or b('Ğ‘  : '..c.energy..'  100. À  ,     .'),btn=bI and b('÷æ BÒQŞ')
or b('ş '),act=function()o.tx(function()j.tempo='normal';a.weekTempo='normal'j.restDay()end)end}end
if c.satiety<38 then
return{title=b('øĞ•şúĞ•şĞøĞ˜Ğ• Ğ Ğ•Ğ–Ğ•Ğ¢ ÷Ğ˜Ğ›Ğ« Ğ˜ Ğ—şúĞ úöĞ¬Ğ•!'),body=b('÷ '..c.satiety..'  100. Ğ“     .'),btn=(e and c.cash>=2)and b('ÚÖuËtDy[^s$2F45 ')or b('Ğ˜OIÊÛu'),
act=function()if e and c.cash>=2 then
if j.spend(45)then o.tx(function()c.cash=c.cash-2;c.satiety=v(c.satiety+42,0,100);c.mood=v((c.mood or 60)+5,0,100)end)end
else
j.foodPlan=r(4,j.foodPlan);a.screen='week_plan'end
end}end
if(c.stress or 0)>=58 then
return{title=b('öĞ«÷úıúĞ• øĞÀĞ Ğ¯Ğ–Ğ•øĞ˜Ğ• / öĞ«Ğ“úĞ ĞøĞ˜Ğ• ('..(c.stress or 0)..'/100)'),body=b('øNf&uP*LC70 YÒBJDK[Cuh=HÚÏKF @BÒXÉ.'),
btn=b('ıwLWæNÒ'),act=a.go('nerves'),}end
return{title=b('÷ĞĞœúĞ§Ğ£ö÷Ğ¢öĞ˜Ğ• ö øúĞ ĞœĞ• â€” ĞœúĞ–øú şĞ•Ğ™÷Ğ¢öúöĞĞ¢Ğ¬'),body=b('ø ('..bX..', +'..bt..' )   õ . À: Ğ‘ =    Â· ÷ =  Â· ÷ = / Â· Ğ‘ = .'),btn=nil,act=nil,}end
function j.balance(c)local E,ea,K=j.shelterInfo(c)local H=j.shiftEnergyCost()
if c.satiety<25 then K=_(K*0.65)end
return K-H,ea,K,H
end
local function dE()local c=a.person
a.header(b('ÀÊÛ=Î'))local g=a.Jobs and a.Jobs.current
local c0=(g and g.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local c2=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bh=a.Events and a.Events.foodExtra()or 0
local c1=(j.foodPlan+bh)*7
local a_=0
for E,cx in ipairs(a.EduLaw and a.EduLaw.loans or{})do if cx.principal>0 then a_=a_+cx.weeklyPay end end
local a6=c0-c2-c1-a_
a.bold(16,76,b('Ğ—A=Îõ*')..(a6>=0 and'+'or'')..a.dollars(a6),448,24)a.text(16,110,b(' ')..a.dollars(c0)..b(' Â· Á ')..a.dollars(c2)..b(' Â·  ')..a.dollars(c1)..(a_>0 and(b(' Â·  ')..a.dollars(a_))or''),448,17)
local function cR(l,eE,aA,aK,eq)a.bold(16,l,eE,448,18)for V,bP in ipairs(aA)do
local A=8+(V-1)*157
a.btn(A,l+26,150,60,bP[2],function()eq(bP[1])end)if bP[1]==aK then a.box(A+3,l+29,144,54);a.ink(A+6,l+78,138,5)end
end
end
cR(146,b('ıwJiQ'),{{'mentor',b('Ğ£')},{'normal',b('ú')},{'hard',b('÷ïGV')}},j.tempo,function(i)j.tempo=i;a.dirty=true end)
a.text(16,236,j.tempo=='mentor'and b('YÒwJDÁKDÇFMeC-10%')or j.tempo=='hard'and b(' +15%, Á ')or b('ÖVCMeCBDMD'),448,17)
cR(268,b('ıwSQë(th)'),{{2,b('÷ $')..(2+bh)},{4,b('÷ $')..(4+bh)},{7,b('ú $')..(7+bh)}},j.foodPlan,function(i)j.foodPlan=i;a.dirty=true end)local cc,bX,K,H=j.balance(c)
a.line(14,368,466,368)a.bold(16,378,b('Ğ¥QKB@')..': '..(cc>=0 and b('')or b('')),448,20)local L=b('ø: ')..bX..b(',  Á +')..K..(H>0 and(b('F&pJÔ')..H)or'')..'. '
if cc<0 then L=L..(K<=24 and b('÷YMAYSCİqY dÈ[.')or b('÷ .'))end
a.wrap(L,408,444,25,3)local bL=j.remainingDays
if bL>0 then
a.btn(8,490,464,58,b('şæNeÉCO*')..bL,function()j.advanceTurn(bL)end)
end
a.btn(8,556,228,64,b('ø'),function()j.advanceTurn(7)end)a.btn(244,556,228,64,b('Ğœù'),function()a.confirm(b('ÀGæ30 =^L?'),b('öfUCæEÑZqÊÌHöÇ~äVSëÏFÍBSŞRV*yÜF+FÄÏFÇOC&Ji.'),function()j.advanceTurn(30)end,b('ÀGæÍù'))
end)a.bottom(a.go('deals'))end
local function dF()local p=j.lastReport;local c=a.person
if not p then a.screen='deals';return end
p.seen=true
a.header(b('Ğ˜: ')..p.daysLived..b(' .'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local l=78
if p.stopReason then l=a.wrap(p.stopReason,l,444,28,4)+6;a.line(14,l,466,l);l=l+8
elseif p.note then l=a.wrap(p.note,l,444,26,2)+6 end
local a6=c.cash-(p.startCash or c.cash)a.bold(16,l,a.dollars(c.cash)..'  ('..(a6>=0 and'+'or'')..a.dollars(a6)..')',448,26)
l=l+38
local R={}if p.daysWorked>0 then R[#R+1]=b(': ')..p.daysWorked end
if p.earned>0 then R[#R+1]=b(' ')..a.dollars(p.earned)end
if(p.bizProfit or 0)~=0 then R[#R+1]=b('[Á ÎE')..a.dollars(p.bizProfit)end
if p.foodSpent+p.transitSpent>0 then R[#R+1]=b('uAB+GA')..a.dollars(p.foodSpent+p.transitSpent)end
if p.rentAccrued>=1 then R[#R+1]=b('Á ')..a.dollars(x(p.rentAccrued))end
if(p.family or 0)~=0 then R[#R+1]=b(' ')..(p.family>0 and'+'or'')..a.dollars(p.family)end
if(p.tax or 0)>0 then R[#R+1]=b(' ')..a.dollars(p.tax)end
if#R>0 then l=a.wrap(table.concat(R,' Â· '),l,444,25,3)+6 end
if p.craftId then
local y=s.craftLevel(c,p.craftId)-(p.startCraft or 0)if y>0 then a.text(16,l,s.craftName(p.craftId)..' +'..y..' ('..s.craftLevel(c,p.craftId)..'/100)',448,19);l=l+30 end
end
local function I(bK,az,bb,bc)a.text(16,l,bK,130,20)a.box(150,l+4,180,16)local aN=v(x(176*az/100),0,176)if aN>0 then a.ink(152,l+6,aN,12)end
local y=x(az-(bb or az))a.bold(340,l,x(az)..(y~=0 and('  '..(y>0 and'+'or'')..y)or'')..(bc and'  !'or''),126,19)
l=l+32
end
l=l+4
I(b('Ğ—'),c.health,p.startHealth,c.health<35)I(b('Ğ‘'),c.energy,p.startEnergy,c.energy<25)I(b('÷'),c.satiety,p.startSatiety,c.satiety<35)I(b('ø'),c.stress or 0,p.startStress,(c.stress or 0)>=60)
if p.diary and l<420 then l=a.wrap(b('Ğ˜ =OT*')..p.diary,l+6,444,23,4)end
local a0=j.diagnose(c,p)if a0.btn and a0.act and c.alive then
l=a.wrap(a0.body,l+8,444,23,4)+8
a.btn(8,G(l,560),464,60,a0.btn,a0.act)elseif a.Facts and l<510 then a.line(14,l+14,466,l+14);a.wrap(a.Owner.news()or a.Alive.news()or b('Ğ YUCBÒ? ')..a.Facts.line(),l+24,444,24,4)end
if j.remainingDays>0 and c.alive then
a.btn(8,640,464,58,b('Ğ–æMFDMI=*')..j.remainingDays,function()j.advanceTurn(j.remainingDays)end)end
a.bottom(function()a.UI.resume()end,b('Ğ—'))
end
function j.pack()return table.concat({j.tempo,j.foodPlan,j.remainingDays},':')end
function j.reset()j.tempo,j.foodPlan,j.remainingDays,j.acc,j.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function j.unpack(T)
j.reset()if not T or T==''then return end
local b3,dS,en=T:match('^([^:]+):(%d+):(%d+)$')if b3 then j.tempo=b3;j.foodPlan=tonumber(dS)or 4;j.remainingDays=tonumber(en)or 0;a.weekTempo=b3 end
end
a.Week=j
o.reg('time_week',{advanceTurn=j.advanceTurn,
stepOneDay=j.stepOneDay,pack=j.pack,unpack=j.unpack,deal_cards=function(ag)ag[#ag+1]={b('ÀÊÛ=Î* Bu'),a.go('week_plan')}if j.lastReport then ag[#ag+1]={b('ÚuO^S'),a.go('week_report')}end
end,screens={shift_event=dC,week_plan=dE,week_report=dF,},})
end
do
local a=o.V
local _,G,r,x,v=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,bC,b9,aa=a.L,a.esc,a.unesc,a.roll
local m,N,aj,s=a.World,a.Civic,a.Know,a.Hero
local aW={{1,'farm',1,'ĞŸĞ¾Ğ´Ñ‘Ğ½Ñ‰Ğ¸Ğº Ğ½Ğ° Ñ„ĞµÑ€Ğ¼Ğµ','Farm day-laborer',0.55,1,3,0,8},
{2,'work',1,'Ğ”Ğ²Ğ¾Ñ€Ğ½Ğ¸Ğº ÑĞ»ÑƒĞ¶Ğ±Ñ‹','Municipal janitor',0.60,1,2,0,10},{3,'work',1,'Ğ£Ñ‡ĞµĞ½Ğ¸Ğº Ğ¼Ğ°ÑÑ‚ĞµÑ€ÑĞºĞ¾Ğ¹','Workshop apprentice',0.58,1,2,0,3},{4,'trade',1,'ĞŸĞ¾Ğ´ÑĞ¾Ğ±Ğ½Ğ¸Ğº Ğ»Ğ°Ğ²ĞºĞ¸','Shop helper',0.65,1,2,15,9},{5,'work',2,'ĞœĞ°ÑÑ‚ĞµÑ€ ÑƒÑ‡Ğ°ÑÑ‚ĞºĞ°','Workshop artisan',0.98,1,3,25,3},
{6,'trade',2,'Ğ¡Ñ‚Ğ°Ñ€ÑˆĞ¸Ğ¹ Ğ¿Ñ€Ğ¾Ğ´Ğ°Ğ²ĞµÑ†','Senior shop clerk',0.92,2,1,25,9},{7,'work',3,'Ğ‘Ñ€Ğ¸Ğ³Ğ°Ğ´Ğ¸Ñ€ ÑĞ¼ĞµĞ½Ñ‹','Shift foreman',1.22,2,2,48,3},{8,'eng',2,'Ğ¢ĞµÑ…Ğ½Ğ¸Ğº Ğ¿Ñ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ°','Plant technician',1.35,3,2,45,6},{9,'eng',3,'Ğ“Ğ»Ğ°Ğ²Ğ½Ñ‹Ğ¹ Ğ¸Ğ½Ğ¶ĞµĞ½ĞµÑ€ Ñ†ĞµÑ…Ğ°','Chief engineer',1.95,4,1,70,6},
{10,'fin',2,'Ğ¡Ñ‡ĞµÑ‚Ğ¾Ğ²Ğ¾Ğ´ ĞºĞ¾Ğ½Ñ‚Ğ¾Ñ€Ñ‹','Junior bookkeeper',1.20,2,1,28,11},{11,'fin',3,'Ğ‘ÑƒÑ…Ğ³Ğ°Ğ»Ñ‚ĞµÑ€ Ğ¿Ñ€ĞµĞ´Ğ¿Ñ€Ğ¸ÑÑ‚Ğ¸Ñ','Senior accountant',1.75,3,1,52,11},{12,'fin',4,'Ğ“Ğ»Ğ°Ğ²Ğ½Ñ‹Ğ¹ ÑĞºĞ¾Ğ½Ğ¾Ğ¼Ğ¸ÑÑ‚','Chief economist',2.55,4,1,76,11},{13,'med',2,'Ğ¤ĞµĞ»ÑŒĞ´ÑˆĞµÑ€ Ğ¿Ñ€Ğ¸Ñ‘Ğ¼Ğ½Ğ¾Ğ³Ğ¾','Clinic paramedic',1.45,3,2,42,12},
{14,'med',3,'Ğ›ĞµÑ‡Ğ°Ñ‰Ğ¸Ğ¹ Ğ²Ñ€Ğ°Ñ‡','Attending doctor',2.35,4,1,68,12},{15,'med',4,'Ğ“Ğ»Ğ°Ğ²Ğ²Ñ€Ğ°Ñ‡ Ğ±Ğ¾Ğ»ÑŒĞ½Ğ¸Ñ†Ñ‹','Chief physician',3.10,4,1,86,12},{16,'edu',2,'Ğ¨ĞºĞ¾Ğ»ÑŒĞ½Ñ‹Ğ¹ ÑƒÑ‡Ğ¸Ñ‚ĞµĞ»ÑŒ','School teacher',1.38,3,1,40,13},{17,'edu',4,'ĞŸÑ€Ğ¾Ñ„ĞµÑÑĞ¾Ñ€ ĞºĞ°Ñ„ĞµĞ´Ñ€Ñ‹','University professor',2.60,4,1,78,13},
{18,'law',3,'ĞŸĞ¾Ğ¼Ğ¾Ñ‰Ğ½Ğ¸Ğº Ğ°Ğ´Ğ²Ğ¾ĞºĞ°Ñ‚Ğ°','Legal counsel',1.65,3,1,50,14},{19,'law',4,'Ğ“Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ Ğ¿Ñ€Ğ¾ĞºÑƒÑ€Ğ¾Ñ€','City prosecutor',2.75,4,1,80,14},{20,'press',2,'Ğ ĞµĞ¿Ğ¾Ñ€Ñ‚Ñ‘Ñ€ Ğ³Ğ°Ğ·ĞµÑ‚Ñ‹','Newspaper reporter',1.25,2,1,30,15},{21,'gov',1,'Ğ¡Ğ»ÑƒĞ¶Ğ°Ñ‰Ğ¸Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´ÑĞºĞ¾Ğ¹ ÑƒĞ¿Ñ€Ğ°Ğ²Ñ‹','Town hall clerk',1.12,2,1,22,16},
{22,'gov',2,'ĞŸĞ¾Ğ¼Ğ¾Ñ‰Ğ½Ğ¸Ğº Ñ‡Ğ¸Ğ½Ğ¾Ğ²Ğ½Ğ¸ĞºĞ°','Official aide',1.50,3,1,44,16},{23,'gov',3,'ĞŸĞ¾Ğ¼Ğ¾Ñ‰Ğ½Ğ¸Ğº Ğ¼ÑÑ€Ğ° Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°','Deputy mayor aide',2.05,3,1,62,16},{24,'gov',4,'Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ğ¾Ñ€. Ğ´ĞµĞ¿Ğ°Ñ€Ñ‚Ğ°Ğ¼ĞµĞ½Ñ‚Ğ°','Department head',2.65,4,1,80,16},{25,'trd',1,'Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ÑĞ»ĞµĞºÑ‚Ñ€Ğ¸ĞºĞ°',"Electrician's helper",0.68,1,2,5,17},
{26,'trd',2,'Ğ­Ğ»ĞµĞºÑ‚Ñ€Ğ¸Ğº','Electrician',1.14,2,2,28,17},{27,'trd',3,'Ğ˜Ğ½Ğ¶ĞµĞ½ĞµÑ€-ÑĞ½ĞµÑ€Ğ³ĞµÑ‚Ğ¸Ğº','Power engineer',1.85,4,1,66,17},{28,'trd',1,'ĞŸĞ¾Ğ´Ñ€ÑƒÑ‡Ğ½Ñ‹Ğ¹ ÑĞ°Ğ½Ñ‚ĞµÑ…Ğ½Ğ¸ĞºĞ°',"Plumber's mate",0.65,1,3,0,18},{29,'trd',2,'Ğ¡Ğ°Ğ½Ñ‚ĞµÑ…Ğ½Ğ¸Ğº','Plumber',1.10,1,2,26,18},{30,'trd',3,'ĞœĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ¾Ğ´Ğ¾ĞºĞ°Ğ½Ğ°Ğ»Ğ°','Waterworks foreman',1.50,2,2,52,18},
{31,'trd',1,'Ğ˜Ğ·Ğ²Ğ¾Ğ·Ñ‡Ğ¸Ğº','Cab driver',0.72,1,2,8,19},{32,'trd',2,'Ğ’Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ÑŒ Ğ³Ñ€ÑƒĞ·Ğ¾Ğ²Ğ¸ĞºĞ°','Lorry driver',1.08,1,2,26,19},{33,'trd',2,'Ğ’Ğ¾Ğ´Ğ¸Ñ‚ĞµĞ»ÑŒ Ğ°Ğ²Ñ‚Ğ¾Ğ±ÑƒÑĞ°','Bus driver',1.02,2,1,28,19},{34,'trd',2,'ĞĞ²Ñ‚Ğ¾Ğ¼ĞµÑ…Ğ°Ğ½Ğ¸Ğº','Car mechanic',1.15,2,2,30,6},{35,'trd',2,'ĞŸĞ¾Ğ¼Ğ¾Ñ‰Ğ½Ğ¸Ğº Ğ¼Ğ°ÑˆĞ¸Ğ½Ğ¸ÑÑ‚Ğ°','Fireman on a locomotive',1.12,2,3,28,6},
{36,'trd',3,'ĞœĞ°ÑˆĞ¸Ğ½Ğ¸ÑÑ‚ Ğ¿Ğ¾ĞµĞ·Ğ´Ğ°','Engine driver',1.60,2,2,55,6},{37,'trd',1,'ĞŸĞµĞºĞ°Ñ€ÑŒ','Baker',0.68,1,2,5,20},{38,'trd',2,'ĞŸĞ¾Ğ²Ğ°Ñ€','Cook',1.00,1,2,26,20},{39,'trd',3,'Ğ¨ĞµÑ„-Ğ¿Ğ¾Ğ²Ğ°Ñ€','Head cook',1.48,2,2,56,20},{40,'trd',1,'Ğ Ğ°Ğ±Ğ¾Ñ‡Ğ¸Ğ¹ Ğ½Ğ° ÑÑ‚Ñ€Ğ¾Ğ¹ĞºĞµ','Building labourer',0.70,1,3,0,21},
{41,'trd',2,'ĞšĞ°Ğ¼ĞµĞ½Ñ‰Ğ¸Ğº','Bricklayer',1.08,1,3,26,21},{42,'trd',3,'ĞŸÑ€Ğ¾Ñ€Ğ°Ğ±','Site manager',1.52,3,1,52,21},{43,'trd',2,'ĞšÑ€Ğ°Ğ½Ğ¾Ğ²Ñ‰Ğ¸Ğº','Crane operator',1.28,2,1,36,21},{44,'trd',2,'Ğ¡Ğ²Ğ°Ñ€Ñ‰Ğ¸Ğº','Welder',1.26,2,3,34,3},{45,'trd',1,'Ğ¢ĞµĞ»ĞµÑ„Ğ¾Ğ½Ğ¸ÑÑ‚ Ğ½Ğ° ÑÑ‚Ğ°Ğ½Ñ†Ğ¸Ğ¸','Telephone operator',0.76,2,1,12,17},
{46,'trd',2,'Ğ Ğ°Ğ´Ğ¸Ğ¾Ğ¼Ğ°ÑÑ‚ĞµÑ€','Radio repairer',1.16,3,1,34,17},{47,'trd',2,'Ğ¢ĞµĞ»ĞµĞ¼Ğ°ÑÑ‚ĞµÑ€','TV repairer',1.22,3,1,36,17},{48,'trd',2,'ĞšĞ¸Ğ½Ğ¾Ğ¼ĞµÑ…Ğ°Ğ½Ğ¸Ğº','Projectionist',0.96,2,1,24,23},{49,'trd',2,'Ğ¤Ğ¾Ñ‚Ğ¾Ğ³Ñ€Ğ°Ñ„','Photographer',1.02,2,1,28,23},{50,'trd',1,'ĞŸĞ°Ñ€Ğ¸ĞºĞ¼Ğ°Ñ…ĞµÑ€','Barber',0.74,1,2,8,10},
{51,'trd',1,'ĞŸĞ¾Ñ‡Ñ‚Ğ°Ğ»ÑŒĞ¾Ğ½','Postman',0.70,2,2,5,10},{52,'trd',2,'ĞŸĞ¾Ğ¶Ğ°Ñ€Ğ½Ñ‹Ğ¹','Firefighter',1.04,1,3,25,10},{53,'trd',2,'ĞŸĞ¾ÑÑ‚Ğ¾Ğ²Ğ¾Ğ¹','Constable',1.10,1,2,24,24},{54,'trd',1,'Ğ¡Ğ°Ğ½Ğ¸Ñ‚Ğ°Ñ€','Orderly',0.66,1,2,0,12},{55,'trd',2,'ĞœĞµĞ´Ğ¸Ñ†Ğ¸Ğ½ÑĞºĞ°Ñ ÑĞµÑÑ‚Ñ€Ğ°, Ğ¼ĞµĞ´Ğ±Ñ€Ğ°Ñ‚','Nurse',1.06,3,2,26,12},
{56,'trd',2,'ĞĞ¿Ñ‚ĞµĞºĞ°Ñ€ÑŒ','Pharmacist',1.32,3,1,40,12},{57,'trd',1,'Ğ¡ĞµĞºÑ€ĞµÑ‚Ğ°Ñ€ÑŒ-Ğ¼Ğ°ÑˆĞ¸Ğ½Ğ¸ÑÑ‚','Typist',0.82,2,1,14,11},{58,'trd',2,'ĞŸÑ€Ğ¾Ğ³Ñ€Ğ°Ğ¼Ğ¼Ğ¸ÑÑ‚','Programmer',1.72,3,1,44,22},{59,'trd',2,'Ğ¡Ğ¸ÑÑ‚ĞµĞ¼Ğ½Ñ‹Ğ¹ Ğ°Ğ´Ğ¼Ğ¸Ğ½Ğ¸ÑÑ‚Ñ€Ğ°Ñ‚Ğ¾Ñ€','System administrator',1.46,3,1,38,22},
{60,'trd',3,'ĞŸĞ¸Ğ»Ğ¾Ñ‚','Pilot',2.30,3,1,64,6},{61,'trd',2,'Ğ¨Ğ°Ñ…Ñ‚Ñ‘Ñ€','Miner',1.22,1,3,22,21},{62,'trd',1,'Ğ Ñ‹Ğ±Ğ°Ğº Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Fisherman',0.72,1,3,0,8},{63,'trd',1,'Ğ›ĞµÑĞ¾Ñ€ÑƒĞ±','Lumberjack',0.72,1,3,0,4},{64,'trd',3,'ĞÑ€Ñ…Ğ¸Ñ‚ĞµĞºÑ‚Ğ¾Ñ€','Architect',2.00,4,1,66,21},
{65,'trd',1,'Ğ‘Ğ¸Ğ±Ğ»Ğ¸Ğ¾Ñ‚ĞµĞºĞ°Ñ€ÑŒ','Librarian',0.80,2,1,12,13},{66,'trd',1,'ĞÑ…Ñ€Ğ°Ğ½Ğ½Ğ¸Ğº','Security guard',0.82,1,2,8,24},{67,'trd',3,'Ğ¡Ğ»ĞµĞ´Ğ¾Ğ²Ğ°Ñ‚ĞµĞ»ÑŒ','Detective',1.72,3,1,54,24},{68,'trd',2,'Ğ˜Ğ½ÑÑ‚Ñ€ÑƒĞºÑ‚Ğ¾Ñ€ Ğ¿Ğ¾ ÑÑ‚Ñ€ĞµĞ»ÑŒĞ±Ğµ','Shooting instructor',1.24,1,1,36,24},{69,'trade',2,'Ğ¡Ğ½Ğ°Ğ±Ğ¶ĞµĞ½ĞµÑ†','Buyer for the plant',1.20,2,1,24,9},
{70,'mgr',3,'ĞĞ°Ñ‡Ğ°Ğ»ÑŒĞ½Ğ¸Ğº Ñ†ĞµÑ…Ğ°','Workshop manager',1.78,3,1,54,6},{71,'mgr',4,'Ğ£Ğ¿Ñ€Ğ°Ğ²Ğ»ÑÑÑ‰Ğ¸Ğ¹ Ğ¿Ñ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾Ğ¼','Production manager',2.55,4,1,78,6},{72,'trd',2,'ĞœÑƒĞ·Ñ‹ĞºĞ°Ğ½Ñ‚ Ğ¾Ñ€ĞºĞµÑÑ‚Ñ€Ğ°','Orchestra musician',1.05,1,1,26,25},{73,'trd',1,'Ğ¢Ğ°Ğ¿Ñ‘Ñ€ Ğ² ĞºĞ¸Ğ½Ğ¾Ñ‚ĞµĞ°Ñ‚Ñ€Ğµ','Cinema pianist',0.82,1,1,6,25},
{74,'trd',2,'ĞÑ€Ñ‚Ğ¸ÑÑ‚ Ñ‚ĞµĞ°Ñ‚Ñ€Ğ°','Actor',1.10,2,1,34,25},{75,'trd',3,'Ğ”Ğ¸Ñ€Ğ¸Ğ¶Ñ‘Ñ€','Conductor',1.90,4,1,64,25},{76,'trd',1,'ĞœĞ°Ñ‚Ñ€Ğ¾Ñ','Sailor',0.84,1,3,0,26},{77,'trd',3,'Ğ¨Ñ‚ÑƒÑ€Ğ¼Ğ°Ğ½','Navigator',1.75,3,1,56,26},{78,'trd',1,'Ğ Ğ°Ğ±Ğ¾Ñ‡Ğ¸Ğ¹ Ñƒ Ğ³ĞµĞ¾Ğ»Ğ¾Ğ³Ğ¾Ğ²','Survey labourer',0.88,1,3,0,26},
{79,'trd',3,'Ğ“ĞµĞ¾Ğ»Ğ¾Ğ³','Geologist',1.78,3,2,54,26},{80,'trd',1,'Ğ­ĞºÑĞºÑƒÑ€ÑĞ¾Ğ²Ğ¾Ğ´','Tour guide',0.86,2,1,14,13},{81,'trd',1,'ĞŸÑ€Ğ¾Ğ²Ğ¾Ğ´Ğ½Ğ¸Ğº Ğ¿Ğ¾ĞµĞ·Ğ´Ğ°','Train attendant',0.86,1,2,6,10},{82,'trd',2,'Ğ’ĞµÑ‚ĞµÑ€Ğ¸Ğ½Ğ°Ñ€','Vet',1.30,3,2,36,12},{83,'trd',3,'ĞĞ³Ñ€Ğ¾Ğ½Ğ¾Ğ¼','Agronomist',1.50,3,1,48,8},
{84,'trd',1,'ĞŸĞ¾Ñ€Ñ‚ÑŒĞµ Ğ³Ğ¾ÑÑ‚Ğ¸Ğ½Ğ¸Ñ†Ñ‹','Hotel porter',0.80,1,1,8,9},{85,'trd',2,'Ğ¢Ğ°ĞºÑĞ¸ÑÑ‚','Taxi driver',1.00,1,1,22,19},{86,'trd',2,'Ğ¢Ñ€ĞµĞ½ĞµÑ€','Sports coach',1.10,2,2,30,24},{87,'trd',2,'ĞŸĞµÑ€ĞµĞ²Ğ¾Ğ´Ñ‡Ğ¸Ğº','Translator',1.38,3,1,44,13},{88,'trd',1,'Ğ¡Ğ°Ğ¿Ğ¾Ğ¶Ğ½Ğ¸Ğº','Cobbler',0.74,1,2,4,1},
{89,'trd',2,'ĞŸĞ¾Ñ€Ñ‚Ğ½Ğ¾Ğ¹ Ğ½Ğ° Ğ·Ğ°ĞºĞ°Ğ·','Tailor',1.08,1,1,28,2},{90,'trd',1,'ĞĞ°Ğ±Ğ¾Ñ€Ñ‰Ğ¸Ğº Ñ‚Ğ¸Ğ¿Ğ¾Ğ³Ñ€Ğ°Ñ„Ğ¸Ğ¸','Typesetter',0.90,2,2,12,15},{91,'trd',2,'Ğ”Ğ¸ĞºÑ‚Ğ¾Ñ€ Ñ€Ğ°Ğ´Ğ¸Ğ¾','Radio announcer',1.42,2,1,46,25},{92,'trd',1,'Ğ¡Ğ¼Ğ¾Ñ‚Ñ€Ğ¸Ñ‚ĞµĞ»ÑŒ Ğ¼Ğ°ÑĞºĞ°','Lighthouse keeper',0.90,1,1,10,26},
{93,'trd',2,'ĞšÑ€Ğ°ÑĞ½Ğ¾Ğ´ĞµÑ€ĞµĞ²Ñ‰Ğ¸Ğº','Cabinetmaker',1.12,1,2,28,4},{94,'trd',1,'Ğ“Ğ¾Ğ½Ñ‡Ğ°Ñ€','Potter',0.72,1,2,2,5},{95,'trd',3,'ĞÑ€Ñ…ĞµĞ¾Ğ»Ğ¾Ğ³','Archaeologist',1.55,4,2,58,26},{96,'trd',2,'Ğ‘Ğ¸Ñ€Ğ¶ĞµĞ²Ğ¾Ğ¹ Ğ¼Ğ°ĞºĞ»ĞµÑ€','Stockbroker',1.60,3,1,46,11},{97,'trd',3,'ĞĞ½Ğ°Ğ»Ğ¸Ñ‚Ğ¸Ğº Ñ€Ñ‹Ğ½ĞºĞ°','Market analyst',2.05,4,1,62,11},
{98,'trd',1,'ĞšĞ°ÑÑĞ¸Ñ€ Ğ±Ğ°Ğ½ĞºĞ°','Bank teller',0.88,2,1,14,11},{99,'trd',2,'Ğ¡Ñ‚Ñ€Ğ°Ñ…Ğ¾Ğ²Ğ¾Ğ¹ Ğ°Ğ³ĞµĞ½Ñ‚','Insurance agent',1.12,2,1,26,9},{100,'trd',2,'ĞĞ³ĞµĞ½Ñ‚ Ğ¿Ğ¾ Ğ½ĞµĞ´Ğ²Ğ¸Ğ¶Ğ¸Ğ¼Ğ¾ÑÑ‚Ğ¸','Estate agent',1.25,2,1,30,9},{101,'trd',2,'Ğ ĞµĞºĞ»Ğ°Ğ¼Ğ½Ñ‹Ğ¹ Ğ°Ğ³ĞµĞ½Ñ‚','Advertising agent',1.30,2,1,34,15},
{102,'trd',2,'Ğ¥ÑƒĞ´Ğ¾Ğ¶Ğ½Ğ¸Ğº-Ğ¾Ñ„Ğ¾Ñ€Ğ¼Ğ¸Ñ‚ĞµĞ»ÑŒ','Designer',1.28,2,1,34,23},{103,'trd',2,'ĞšĞ°Ğ´Ñ€Ğ¾Ğ²Ğ¸Ğº','Personnel officer',1.18,3,1,32,11},{104,'trd',3,'ĞÑƒĞ´Ğ¸Ñ‚Ğ¾Ñ€','Auditor',1.95,4,1,60,11},{105,'trd',4,'Ğ”Ğ¸Ñ€ĞµĞºÑ‚Ğ¾Ñ€ ĞºĞ¾Ğ¼Ğ¿Ğ°Ğ½Ğ¸Ğ¸','Company director',3.10,4,1,80,11},{106,'trd',1,'ĞÑ„Ğ¸Ñ†Ğ¸Ğ°Ğ½Ñ‚','Waiter',0.74,1,2,4,9},
{107,'trd',1,'Ğ‘Ğ°Ñ€Ğ¸ÑÑ‚Ğ°','Barista',0.84,1,1,10,20},{108,'trd',2,'ĞšĞ¾Ğ½Ğ´Ğ¸Ñ‚ĞµÑ€','Confectioner',1.10,1,1,28,20},{109,'trd',3,'Ğ¨ĞµÑ„-Ğ¿Ğ¾Ğ²Ğ°Ñ€','Head chef',1.85,2,2,60,20},{110,'trd',1,'ĞšÑƒÑ€ÑŒĞµÑ€','Courier',0.80,1,2,0,19},{111,'trd',2,'Ğ›Ğ¾Ğ³Ğ¸ÑÑ‚','Dispatcher',1.34,3,1,36,19},
{112,'trd',1,'ĞĞ¿ĞµÑ€Ğ°Ñ‚Ğ¾Ñ€ Ğ½Ğ° Ñ‚ĞµĞ»ĞµÑ„Ğ¾Ğ½Ğµ','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'Ğ Ğ°Ğ·Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñ‡Ğ¸Ğº Ğ¿Ñ€Ğ¸Ğ»Ğ¾Ğ¶ĞµĞ½Ğ¸Ğ¹','App developer',2.20,3,1,60,22},{114,'law',3,'ĞĞ´Ğ²Ğ¾ĞºĞ°Ñ‚','Barrister',2.15,4,1,60,14},{115,'law',4,'Ğ¡ÑƒĞ´ÑŒÑ','Judge',2.95,4,1,82,14},{116,'mil',1,'Ğ ÑĞ´Ğ¾Ğ²Ğ¾Ğ¹','Private',0.78,1,3,0,24},
{117,'mil',2,'Ğ¡ĞµÑ€Ğ¶Ğ°Ğ½Ñ‚','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Ğ›ĞµĞ¹Ñ‚ĞµĞ½Ğ°Ğ½Ñ‚','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'ĞŸĞ¾Ğ»ĞºĞ¾Ğ²Ğ½Ğ¸Ğº','Colonel',2.25,3,1,60,24},{120,'mil',4,'Ğ“ĞµĞ½ĞµÑ€Ğ°Ğ»','General',3.30,3,1,78,24},}local c7={{72,0,2100,2,{'Ğ“èW^Å'},2},{73,1908,1931,2,{'ı'},2},{74,0,2100,3,{'Ğ“èW^Q'},2},{75,0,2100,3,{'Ğ“èW^Q'},2},
{76,0,2100,1,{'ÀGXD['},1,'water'},{77,0,2100,2,{'ÀGXD['},1,'water'},{78,1830,2100,1,{'Ğ“yÍT~'},1,'ore'},{79,1830,2100,1,{'Ğ“yÍT~'},2,'ore'},
{80,1860,2100,3,{'Ğ­åVCõG'},2},{81,1840,2100,1,{'Ğ–PÜY~+G'},1,'station'},{82,1850,2100,1,{'öUNYÉ^'},2,'farm'},{83,1880,2100,1,{'ú '},2,'farm'},{84,0,2100,2,{'Ğ“DOùAûÀoõü'},1},{85,1907,2100,2,{'Ğ¢ñÏZÉ^'},1},{86,1900,2100,2,{'÷ '},1},{87,0,2100,3,{'Ğ‘õEòX'},2},
{88,0,2100,1,{'÷LY~T'},1},{89,0,2100,2,{'Ğ'},1},{90,0,1985,2,{'Ğ¢Ñ„'},1},{91,1924,2100,2,{'Ğ ù'},2},{92,0,1990,1,{'Ğœ'},1,'water'},{93,0,2100,2,{'ĞœPY~àDNT'},1},{94,0,2100,1,{'Ğ“áÉ^['},1},{95,1870,2100,2,{'Ğœ^ÇVD'},2,'ore'},
{96,1860,2100,3,{'Ğ‘e~WZJ'},2},{97,1925,2100,3,{'Ğ‘e~WZJ'},2},{98,1840,2100,2,{'Ğ‘'},2},{99,1870,2100,2,{'÷J[CÖÿÅ['},2},{100,1890,2100,2,{'Ğ‘õE=ÏD'},2},{101,1905,2100,3,{'Ğ ÊVCõG'},2},{102,1920,2100,3,{'÷ Ñ„'},2},{103,1930,2100,2,{'Ğ‘-ù'},2},
{104,1900,2100,3,{'ĞST~MQ'},2},{105,1900,2100,3,{'ĞùNVCÖÿÅ['},2},{106,0,2100,2,{'Ğ ÅJÛûĞ¦hJÉü'},1},{107,1985,2100,2,{'ıÑ„'},1},{108,0,2100,2,{'ı'},1},{109,1880,2100,3,{'Ğ ÅJÛûĞ¦hJÉü'},1},{110,1890,2100,2,{'÷ğA+äê'},1},{111,1950,2100,2,{'Ğ¢JLY~WZJ'},2},
{112,1988,2100,2,{'Ğ¢PÑ„É^ùh'},2},{113,2008,2100,3,{'÷ '},2},{114,0,2100,2,{'ıy~[Q'},2},{115,0,2100,2,{'Ğ“èW^'},2},{116,0,2100,1,{'Ğ“'},1},{117,0,2100,1,{'Ğ“'},1},{118,0,2100,2,{'Ğ“'},2},{119,0,2100,2,{'Ğ¨ '},2},{120,0,2100,3,{'Ğ¨ '},2},
{69,0,2100,1,{'ØX dGÕ'},2,'plant'},{70,0,2100,1,{'ØX dGÕ'},2,'plant'},{71,0,2100,2,{'ØX dGÕ'},2,'plant'},{25,1892,2100,2,{'Ğ“èêCÑGU'},1},{26,1892,2100,1,{'Ğ“èêCÑGU'},1},{27,1905,2100,2,{'Ğ­ù'},2},
{28,1880,2100,2,{'ö'},1},{29,1880,2100,1,{'ö'},1},{30,1890,2100,2,{'ö'},1},{31,0,1938,1,{'Ğ˜[É^['},1},{32,1912,2100,1,{'Ğ'},1},{33,1914,2100,2,{'Ğ '},1},{34,1912,2100,1,{'Ğ“J BàDNT'},1},
{35,1840,1975,1,{'Ğ–PÜY~+G'},1,'station'},{36,1840,2100,1,{'Ğ–PÜY~+G'},1,'station'},{37,0,2100,1,{'Ğ‘'},1},{38,0,2100,1,{'÷'},1},{39,0,2100,3,{'Ğ ÅJÛûĞ¦hJÉü'},1},
{40,0,2100,1,{'÷GSPY~P'},1},{41,0,2100,1,{'÷GSPY~P'},1},{42,0,2100,2,{'÷GSPÉ^Å'},2},{43,1950,2100,3,{'÷GSPÉ^Å'},1},{64,0,2100,3,{'ÀGVCõG'},2},
{44,1920,2100,2,{'Ğœ'},1},{45,1895,1985,2,{'Ğ¢PÑ„Y~äù'},2},{46,1926,1990,1,{'ãàDNT'},2},{47,1956,2100,2,{'Ğ¢'},2},{48,1908,2100,2,{'ı'},1},{49,1865,2100,2,{'Ğ¤'},2},{50,0,2100,1,{'ÀoàNT'},1},{51,1800,2100,1,{'À'},1,10},
{52,1850,2100,2,{'ÚY~áD'},1,11},{53,1850,2100,1,{'Ğ£áîwLÓù'},2,4},{54,0,2100,1,{'Ğ‘ù'},1,3},{55,1860,2100,1,{'Ğ‘ù'},2,3},{56,0,2100,2,{'Ğ'},2},{57,1890,2100,2,{'ı'},2},{58,1965,2100,3,{'öÄSPÉ^ùh'},2},{59,1992,2100,2,{'Ğ£ '},2},{60,1925,2100,2,{'ĞÑ'},2,'air'},
{61,0,2100,1,{'Ğ¨'},1,'ore'},{62,0,2100,1,{'Ğ ù '},1,'water'},{63,0,2100,1,{'Ğ›'},1,'wood'},{65,0,2100,2,{'Ğ‘'},2},{66,0,2100,1,{'÷'},1},{67,1870,2100,2,{'Ğ£JOCLÓù'},2,4},{68,1900,2100,2,{'öhVC@ÿ'},2},
}local function eG(f,I)if not I then return true end
if I=='plant'then return(f.now or 0)>0 end
if type(I)=='number'then return f.services and f.services[I]and f.services[I].open>0 end
if I=='station'then return f.station end
if I=='air'then return f.air end
for E,t in ipairs(f.cells)do
if I=='ore'and m.oreAt(t)or I=='wood'and m.B(t)==1 or I=='farm'and(m.farmAt(t)or f.class==1)then return true end
for y=1,6 do
local X=m.near(t,y)if X and(I=='farm'and m.farmAt(X)or I=='ore'and m.oreAt(X)or I=='water'and m.W(X)~=nil or I=='wood'and m.B(X)==1 and m.W(X)==nil)then return true end
end
end
return false
end
local c6={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local h={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function h.role(ay)return aW[ay]or aW[1]end
function h.craftForCityPlant(f)return c6[f and f.items and f.items[1]or 1]or 3 end
function h.grade(F)return(F<=1 and F or 1+(F-1)*0.5)*0.85 end
function h.effectivePay(c,df,bf)local ce=s.craftWageBonusPct(c,bf)return x(df*(1.0+ce/100.0)),ce
end
function h.tierLabel(b1)if b1>=4 then return b('Ğ WXSPI(4/4)')
elseif b1==3 then return b('÷Ù^ùMD (3/4)')elseif b1==2 then return b('÷ù (2/4)')else return b('ø (1/4)')end
end
function h.listVacancies(e,cg,cJ)local f=m.Cities()[e]
if not f or f.ghost then return{}end
local cd=N.meanWeeklyWage(f)if not cd then return{}end
local c=a.person
local Z=N.econState and N.econState(f)or{id='stable',mult=1.0,ratio=0.85}local eu=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(Z.mult or 1.0)
local c_=_((a.elapsed or 0)/7)local as={}local dz=a.Items and r(3,x((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local dP=math.ceil((14+dz+(#f.cells>2 and 5 or 0))*1.1)local function D(cQ,dN,ds,dt,aJ)
if cg and cg~=aJ then return end
local p=aW[cQ]if p[3]>1 and a.Days and a.Days.shut(e)then return end
local bf=ds or p[10]local cK=r(dP+(p[3]-1)*4,x(cd*h.grade(p[6])*eu))local eK,dc=h.effectivePay(c,cK,bf)
as[#as+1]={cid=e,roleId=cQ,craftId=bf,tier=p[3],cat=aJ,title=dt or b(p[4],p[5]),employer=dN,basePay=cK,weeklyPay=eK,bonusPct=dc,reqEdu=p[7],load=p[8],thresh=p[9]}end
if f.class==1 or m.farmAt(f.cells[1])then D(1,b('ĞœÅVCD['),8,nil,1)end
if m.B(f.cells[1])==3 or f.class>=2 then
D(3,b('ıhY~àDNT'),1,b('ı-'),1)end
if f.services and f.services[18]and f.services[18].open>0 then D(2,b('Ğ“èT~ğ'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local E,cV=N.shopProfile(f,1)D(4,cV,9,nil,1)if f.class>=2 then D(6,cV,9,nil,1)end
end
if f.now>0 then
local aZ=h.craftForCityPlant(f)local aB=m.product(f,1)..' â„–1'D(3,aB,aZ,s.craftName(aZ)..b(' ()'),1)
D(5,aB,aZ,s.craftName(aZ),1)if f.now>=2 then D(7,aB,aZ,nil,1)end
end
if f.class>=2 or f.now>0 then
D(10,b('Ğ¢de~WZJ'),11,nil,2)D(20,b('Ğ uùRÅOT'),15,nil,2)end
if f.now>0 then
local aB=m.product(f,1)..' â„–1'
D(11,aB,11,nil,2)if f.now>=2 then D(8,aB,6,nil,2);D(9,aB,6,nil,2)end
if f.class>=3 then D(12,b('Ğ“èW^'),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
D(13,b('Ğ“èT~yOù'),12,nil,2)
D(14,b('Ğ“èT~yOù'),12,nil,2)if f.class>=3 then D(15,b('Ğ“èT~yOù'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
D(16,b('Ğ“èT~WÊ'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
D(17,b('Ğ£OïSU'),13,nil,2)end
if f.class>=2 then
D(18,b('÷Y~MQ'),14,nil,2)if f.class>=3 then D(19,b('ÀGåJAdGÕ'),14,nil,2)end
end
D(21,b('Ğ QABJe'),16,nil,3)if f.class>=2 then
D(22,b('ĞJKJÒ'),16,nil,3)D(23,b('ÀoÁY~ÑJ'),16,nil,3)end
if f.class>=3 then
D(24,b('ĞœDJKdGÕ'),16,nil,3)
end
local d8=_((a.elapsed or 0)/28)for F,an in ipairs(c7)do
if a.year>=an[2]and a.year<=an[3]and f.class>=an[4]and eG(f,an[7])and(cJ or aa(e*29+an[1],d8+61,100)<=(f.class>=3 and 50 or 42))then
D(an[1],b(an[5][1],an[5][2]),nil,nil,an[6])end
end
if cJ or Z.id=='boom'then return as end
local M={}local ej=x((Z.ratio or 0.8)*100)for d1,i in ipairs(as)do
local bm=aa(e*43+i.roleId*7+d1,c_+301,100)if bm<=ej then M[#M+1]=i end
end
if#M==0 and#as>0 and(f.now or 0)>0 then
M[1]=as[(c_%#as)+1]
end
return M
end
function h.findRegionalLeads(av,em)local ae={}local bH,d0=m.xy(a.hero)for e,t in ipairs(m.Cities())do
if e~=av and not t.ghost then
local Z=N.econState and N.econState(t)or{id='stable',tag=''}if Z.id~='decline'then
local ab=h.listVacancies(e,em,false)if#ab==0 then ab=h.listVacancies(e,nil,false)end
if#ab>0 then
local bg={}for E,i in ipairs(ab)do
if not a.person or(a.person.edu or 1)>=(i.reqEdu or 1)then bg[#bg+1]=i end
end
local bS=#bg>0 and bg or ab
table.sort(bS,function(w,ak)return w.weeklyPay>ak.weeklyPay end)local u=bS[((e-1)%G(3,#bS))+1]local du,dv=m.xy(t.cells[1])local cj=r(5,(math.abs(bH-du)+math.abs(d0-dv))*5)local H=m.routeCost(t.cells[1])or(cj*3)local dZ=(t.services and t.services[2]and t.services[2].open>0)and true or false
local eD=Z.id=='boom'and 220 or Z.id=='stable'and 120 or 40
ae[#ae+1]={cid=e,city=t,hex=t.cells[1],distKm=cj,econId=Z.id,econTag=Z.tag,count=#ab,sample=u,hasUni=dZ,score=eD+u.weeklyPay-_(H*0.8),}end
end
end
end
table.sort(ae,function(w,ak)return w.score>ak.score end)return ae
end
function h.findPromotion()local g=h.current;local c=a.person
if not g or not c or(g.weeksWorked or 0)<2 then return nil end
local c9=h.listVacancies(g.cid,nil,true)local u=nil
for E,i in ipairs(c9)do
if i.craftId==g.craftId and(h.role(i.roleId)[2]=='mil')==(h.role(g.roleId)[2]=='mil')and(i.tier or 1)>(g.tier or 1)and i.weeklyPay>g.weeklyPay then
local z=h.evaluate(c,i)if z and(not u or i.weeklyPay>u.weeklyPay)then u=i end
end
end
return u
end
function h.evaluate(c,q)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,b('ĞœÑ jÏÔJiËEY.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,b('öfL DJ.')end
if(c.health or 90)<o.cfg.healthHeavyLock and q.load==3 then
return false,0,b('úT*+GCOC30 ~ÁÈçzÕ')end
if a.Maim then local bc=a.Maim.unfit(c,q.roleId,q.craftId,q.load);if bc then return false,0,b('ú: ')..bc..'.'end end
if(c.mil or 0)>=q.roleId and q.roleId>=116 then return true,99,b('÷RJÿOéDG!')end
if(c.edu or 1)<q.reqEdu then
local ec=q.reqEdu==4 and b('Ìh È]OïSUA(4/4)')
or q.reqEdu==3 and b('Ìh Wu/@ÿC(3/4)')or b('Ìh WÉ^QÅK(2/4)')return false,0,b('ú: ')..ec
end
local I=q.tier==4 and 208 or q.tier==3 and q.reqEdu>=3 and 78 or q.tier==3 and 40 or 0
local cU=(c.weeksExp or 0)+r(0,s.age(c)-22)*26
if cU<I then
return false,0,b('úT*Ìh äFÿÁ =Î*')..(I-cU)end
local dr=s.craftLevel(c,q.craftId or 3)local d2=s.brainy(q.craftId)and((c.stats and c.stats[4]or 5)*2)or(q.load or 1)>=3 and(c.stats and c.stats[1]or 5)or(c.stats and c.stats[3]or 5)
local ew=G(35,x(r(c.skills and c.skills.work or 5,dr)*0.5)+d2)local cm=G(25,(c.weeksExp or 0)*3)local dI=G(15,((c.edu or 1)-1)*5)local bq=(c.hasRec and 15 or 0)if c.vet and c.vet.w==1 and(q.craftId==24 or q.craftId==16)then bq=bq+8 end
local di=v((c.stats and c.stats[5]or 5)*2-4,0,16)+v(_(a.Odds.fame(q.cid)/10),-8,6)
local eC=aa(q.cid*31+q.roleId,(a.elapsed or 0)+500,8)-4
if s.trait(c,'record')and(q.craftId==14 or q.craftId==16 or q.craftId==24 and q.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,b('úT*rÏDõ õAjNKBX.')
end
local bV=q.craftId==9 or s.brainy(q.craftId)local cX=(bV and a.Items and a.Items.hasItem(4))and 6 or 0
local al=a.Goods and G(4,a.Goods.bonus('job'))or 0
if bV and(c.weeksExp or 0)<26 then
if s.trait(c,'scar')then al=al-5 end
if s.trait(c,'deaf')and not(a.Items and a.Items.hasItem(16))then al=al-6 end
if s.trait(c,'record')then al=al-8 end
elseif s.trait(c,'record')and(c.weeksExp or 0)<26 then al=al-4 end
local bs=ew+cm+dI+bq+di+eC+cX+al
if q.thresh>0 and bs<q.thresh then
local b2=bq==0 and b('ÚÏÔÇWhÕù')or cm<12 and b('øğh ä')or b('øğh YÒ')
if bV and cX==0 then b2=b2..b(' @BÎ[^WDõ')end
return false,bs,b('ø : ')..bs..b('   ')..q.thresh..'. '..b2..'.'end
return true,bs,b('ÀoK&+VD!')
end
function h.begin(c,e,ef)if a.noJob or h.current or a.rollHero(100)>ef then return false end
local u,b5
for E,q in ipairs(h.listVacancies(e,nil,true))do
if q.tier<=3 and h.evaluate(c,q)then
local X=s.craftLevel(c,q.craftId or 3)*2+(c.lastCraft==q.craftId and 30 or 0)+q.tier*4+a.rollHero(22)-(c.familyTier==3 and(c.edu or 1)>=2 and(q.load or 1)>=2 and 45 or 0)
if not b5 or X>b5 then u,b5=q,X end
end
end
if not u then return false end
local X=4+a.rollHero(v((s.age(c)-17)*12,6,180))h.current={cid=u.cid,roleId=u.roleId,craftId=u.craftId or 3,posTitle=u.title,tier=u.tier or 1,employer=u.employer,basePay=u.basePay or u.weeklyPay,
weeklyPay=u.weeklyPay,hireDay=(a.elapsed or 0)-X*7,shiftsDone=0,weeksWorked=X,load=u.load,leaveUntil=0,idle=0,raises=0}c.job,c.jobTitle=u.roleId,u.title..' Â· '..u.employer
if X>=26 then c.hasRec=true end
aj.record(e,'jobs',u.title..' $'..u.weeklyPay..b('/'),u.employer,true)
a.log(b('Ğ '),b('öCÅ*')..u.title..' ('..u.employer..', $'..u.weeklyPay..b('/).'))return true
end
function h.apply(q)local c=a.person
local z,E,L=h.evaluate(c,q)if not z then return false,L end
return o.tx(function()local et=h.current and h.current.lastShiftDay
if h.current then h.quit(h.current.cid==q.cid and h.current.employer==q.employer)end
h.current={lastShiftDay=et,cid=q.cid,roleId=q.roleId,craftId=q.craftId or 3,
posTitle=q.title,tier=q.tier or 1,employer=q.employer,basePay=q.basePay or q.weeklyPay,weeklyPay=q.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=q.load,leaveUntil=0,idle=0,raises=0,}c.job=q.roleId
c.jobTitle=q.title..' Â· '..q.employer
aj.record(q.cid,'jobs',q.title..' $'..q.weeklyPay..b('/'),q.employer,true)a.lastMsg=b('öfíß*')..q.title..' ($'..q.weeklyPay..b('/)')if a.log then a.log(b('Ğ '),b('Ğ£  : '..q.title..' ('..q.employer..', $'..q.weeklyPay..'/).'))end
return true
end),L
end
function h.quit(ep)local g=h.current;local c=a.person
if not g or not c then return 0 end
if not ep and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local cl=x(g.weeklyPay*G(5,g.shiftsDone or 0)/5)c.cash=c.cash+cl
h.current=nil
c.job=nil;c.jobTitle=nil
h.pendingEvent=nil
a.dirty=true
return cl
end
function h.guardLeaveTown(C,cI)local g=h.current
local aL=C and m.S(C)or nil
if not g or aL==g.cid or(a.elapsed or 0)<(g.leaveUntil or 0)then
return cI()end
h.leaveCallback=cI
h.leaveDestName=m.shortPlace(C)a.err=nil
a.screen='job_leave'return false
end
local function dA()local g=h.current;local c=a.person
if not g or not h.leaveCallback then a.screen='map';return end
local dH=x(g.weeklyPay*G(5,g.shiftsDone or 0)/5)a.header(b('ãiANKtdè!'))a.card(8,72,464,128)a.bold(16,82,(g.posTitle or b('÷'))..' ('..g.employer..')',444,19)a.wrap(b('ö     Ñ  ($'..g.weeklyPay..'/). ø       '..h.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,b('Ğ£,  Á (+$'..dH..')  '),function()
local bA=h.leaveCallback;h.leaveCallback=nil
a.screen='map'o.tx(function()h.quit()end)bA()end)local cf=(g.weeksWorked or 0)>=1 or(g.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,cf and b('ößIiwÜ Qf&7 =^BQ')
or b('úwâ€” LCò[^LV^=Î'),function()if not cf then a.err=b('úJiCi~f1 =Îõ ~iT');return end
local bA=h.leaveCallback;h.leaveCallback=nil
a.screen='map'o.tx(function()g.leaveUntil=(a.elapsed or 0)+7 end)bA()end)a.btn(8,384,464,64,b('úDQŞédèC(iOILÜå)'),function()h.leaveCallback=nil;a.screen='place'end)end
function h.workShift(b0)
local g=h.current;local c=a.person
if not g or not c then return 0,false end
if g.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(g.leaveUntil or 0)and m.S(a.hero)~=g.cid then
return 0,nil
end
local f=m.Cities()[g.cid]if not f or f.ghost or m.S(a.hero)~=g.cid then
h.quit()return 0,b('Ğ£[h A=q(fjïÌÄItdè Ji)')end
g.lastShiftDay=a.elapsed
if((c.chronic or 0)>0 or s.trait(c,'lungs'))and g.load==3 and a.rollHero(100)<=10 then
c.illness=r(c.illness or 0,1)return 0,b('ÀoD T~KBtùCâ€” &NeY!')end
local aM=(g.load==1 and 3 or g.load==2 and 5 or 7)+(b0=='hard'and 2 or 0)local bu=aM*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(g)or 0)
if s.trait(c,'lame')and g.load>=2 then bu=bu+6 end
if c.energy-bu<o.cfg.energyStop then
return 0,b('÷@VCîÿOCâ€” &äV&~i!')end
c.energy=r(0,c.energy-bu)c.stress=v((c.stress or 0)+(b0=='hard'and 12 or 6)+((g.tier or 1)>=3 and 2 or 0),0,100)
local dV=(c.stress or 0)>=o.cfg.burnoutStress and 0.5 or(b0=='mentor'and 1.5 or 1.0)local be=g.craftId or 3
local eF=a.Items and((be<=7 and a.Items.hasItem(5))or(be==6 and a.Items.hasItem(6)))and 1 or 0
local cz=s.craftLevel(c,be)local K=r(1,x(2*dV))+eF
if cz>=40 and a.rollHero(100)>(cz>=70 and 30 or 55)then K=0 end
s.gainCraft(c,be,K)g.weeklyPay=h.effectivePay(c,g.basePay or g.weeklyPay,g.craftId or 3)g.shiftsDone=(g.shiftsDone or 0)+1
if(g.craftId==15 or g.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(g.cid,g.roleId==23 and 2 or 1)end
a.hour=G(22,(a.hour or 8)+8)local cC=a.elapsed or 0
if a.weekday()==3 and not h.pendingEvent and(cC-(h.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
h.lastEventDay=cC
local bi=r(5,x(g.weeklyPay*0.16))
local bn=r(2,x(bi*0.5))local aO=(((h.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
h.lastEventIdx=aO
if aO==1 then
h.pendingEvent={title=b('÷GÉ^pT &áD'),desc=b('À ÿ  ('..g.employer..'). ø  õ    (+$'..bi..'),    Á  .'),opts={{b('ö  (+$'..bi..', -'..(aM*2)..' , +7 .)'),function()
o.tx(function()c.cash=c.cash+bi;c.energy=r(0,c.energy-aM*2);a.hour=20
c.stress=v((c.stress or 0)+7,0,100);c.hasRec=true;h.pendingEvent=nil
end)end},{b('À 1  (+$'..bn..',   Á)'),function()
o.tx(function()c.cash=c.cash+bn;c.energy=r(0,c.energy-aM)c.stress=v((c.stress or 0)+3,0,100);h.pendingEvent=nil
end)end},{b('úTQëBB[Ç'),function()o.tx(function()h.pendingEvent=nil end)
end},}}elseif aO==2 then
h.pendingEvent={title=b('úóOCäÁJ'),desc=b('ö '..g.employer..'   . Ğ•    â€”  ,      .'),
opts={{b('ö Ñ„ (+4  , ù, +5 .)'),function()o.tx(function()s.gainCraft(c,g.craftId or 3,4);c.hasRec=true
c.stress=v((c.stress or 0)+5,0,100);h.pendingEvent=nil
end)
end},{b('À   (+2  )'),function()o.tx(function()s.gainCraft(c,g.craftId or 3,2);h.pendingEvent=nil end)end},{b('ØOQëZE[^VÏ'),function()o.tx(function()h.pendingEvent=nil end)
end},}}elseif aO==3 then
local bD=r(4,x(g.weeklyPay*0.12))h.pendingEvent={title=b('Ğ‘JéB/ úìtiÁ'),desc=b('À    . Ğ•  â€”  Ñ„ õ   $'..bD..';    â€”  .'),opts={{b('Ğ˜  (-14 , +3  ,  +$'..bn..')'),function()
o.tx(function()c.energy=r(0,c.energy-14);c.cash=c.cash+bn
s.gainCraft(c,g.craftId or 3,3);h.pendingEvent=nil
end)end},{b('ş   ù (+4 .)'),function()o.tx(function()c.stress=v((c.stress or 0)+4,0,100);h.pendingEvent=nil end)
end},{b('Ğ Á (  -$'..bD..')'),function()o.tx(function()if a.rollHero(100)<=55 then c.cash=r(0,c.cash-bD)end
h.pendingEvent=nil
end)end},}}elseif aO>=5 then
local function S(f)
return function()o.tx(function()c.cash=r(0,c.cash+(f.cash or 0));c.energy=v(c.energy+(f.en or 0),0,100)c.stress=v((c.stress or 0)+(f.st or 0),0,100);c.mood=v((c.mood or 60)+(f.mood or 0),0,100)c.health=v(c.health+(f.hp or 0),1,100)if f.skill then s.gainCraft(c,g.craftId or 3,f.skill)end
if f.rec then c.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(g.cid,f.fame)end
if f.trust then for E,t in ipairs(aj.contacts)do if t.cid==g.cid then t.trust=v((t.trust or 20)+f.trust,0,100)end end end
h.pendingEvent=nil
end)end
end
local d_=g.load>=2
local c4={[5]={b('ØNìMe'),b('ıAäFàDN ÆKô LNUHĞ›õBÖJõëBwÌ.'),{b('Ğ˜   (+6 , +6 )'),S{st=6,trust=6,cash=3}},
{b('ş  Á  (+$4)'),S{cash=4,trust=-3}},{b('À  (+3 )'),S{st=3}}},[6]={d_ and b('øOwLJOŞ')or b('ı Á'),b('Ğ§Pw+]jÏÔJiQH÷hRÁ J×YEpİ.'),
{b('÷ÎËA[ (-16 @FÇWhÕù)'),S{en=-16,rec=true,trust=5}},{b('À    (-6 , +4 )'),S{en=-6,trust=4}},{b('şPËZE[Á (-4 +ï)'),S{trust=-4}}},
[7]={b('ÀGïì JÒ'),b('Ğ˜Z JeÔELT &ÅHøMOwioK&e.'),{b('÷  (+6 , +8 )'),S{fame=6,st=8}},
{b('ú  (+2 )'),S{st=2}},{b('À  (+$5, -3 )'),S{cash=5,trust=-3}}},[8]={b('ÀJOéW'),b('÷X~iáõKõ@H÷êeõëE$3FpAJ×äQ.'),
{b('úDQëEWùA(-$3F-10 @F-12 NÒ)'),S{cash=-3,en=-10,st=-12,mood=8,trust=5}},{b('ØÌI&ár(-$3F-5 NÒ)'),S{cash=-3,st=-5,trust=2}},
{b('À   (+6 )'),S{en=6,trust=-1}}},[9]={b('øÒ^äVFVÒCJ@'),b('ÀoÜBVåFBOÃjYUFTwr=^JiQHĞ˜Dzù~Zä.'),
{b('Ğ   (-12 , +5 )'),S{en=-12,skill=5}},{b('Ğ£  (-5 , +2 )'),S{en=-5,skill=2,trust=2}},{b('ãiËL-äG'),S{}}},
}local a1=c4[aO]h.pendingEvent={title=a1[1],desc=a1[2],opts={a1[3],a1[4],a1[5]}}else
h.pendingEvent={title=b('ãùuÈOC&Ji'),desc=b('ö ,   ù  û'..g.employer..'ü. úÑ„ Á ,     ùõ!'),opts={{b('ö õ (-12 ,   +$3/!)'),function()o.tx(function()c.energy=r(0,c.energy-12)
if(g.raises or 0)<3 then g.basePay=(g.basePay or g.weeklyPay)+3;g.raises=(g.raises or 0)+1 end
g.weeklyPay=h.effectivePay(c,g.basePay,g.craftId or 3)a.log(b('ı'),b('Ğ ù ! ø : $'..g.weeklyPay..'/.'))
h.pendingEvent=nil
end)end},{b('À   (+  )'),function()o.tx(function()c.mood=v((c.mood or 60)+8,0,100)for E,t in ipairs(aj.contacts)do if t.cid==g.cid then t.trust=v((t.trust or 20)+6,0,100)end end
h.pendingEvent=nil
end)end},{b('øCÒñÒQë(NI@)'),function()o.tx(function()h.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function h.closePayWeek(k)local g=h.current;local c=a.person
if not g or not c then return 0 end
local d9=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bB=g.shiftsDone or 0
local ah=x(g.weeklyPay*G(6,bB)/5*d9)if ah>0 and a.EduLaw and a.EduLaw.garnish then ah=ah-a.EduLaw.garnish(ah)end
ah=r(0,ah-(g.owed or 0));g.owed=nil
c.cash=c.cash+ah
g.shiftsDone=0
if bB==0 then
if(a.elapsed or 0)-(g.hireDay or 0)>=6 and(a.elapsed or 0)>(g.leaveUntil or 0)then
g.idle=(g.idle or 0)+1
if g.idle>=2 then
a.log(b('Ğ '),b('Ğ£  : '..g.employer..'.'))
if k then k.stopReason=b('ör[@*C=ÎBÜ uV^h.')end
h.quit()end
end
return ah
end
g.idle=0
if bB<3 then return ah end
g.weeksWorked=(g.weeksWorked or 0)+1
c.weeksExp=(c.weeksExp or 0)+1
if g.weeksWorked%4==0 then c.hasRec=true end
if c.stats then
local F=g.load==3 and 1 or g.load==2 and 2 or((g.craftId or 0)==16 or(g.craftId or 0)==15)and 5 or s.brainy(g.craftId)and 4 or 3
local aK=c.stats[F]or 5
a.Odds.xp(3);a.Odds.grow(F,aK<5 and 16 or aK<7 and 8 or 4)end
if g.weeksWorked==4 then
aj.addContact(b('øäOw')..N.mayor({originId=g.cid+3}),g.employer,g.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(g,k)end
return ah
end
local function dB()local e=m.S(a.hero);local f=m.city(a.hero);local c=a.person
if not e or not f then a.screen='place';return end
local Z=N.econState and N.econState(f)or{id='stable',tag=b('÷')}a.header(b('Ğ '),m.title(f)..' Â· '..Z.tag)a.tabs({b('Ğ Á'),b('ı'),b('Ğ '),b('Ğ“')})
local aJ=a.filter or 1
if aJ==4 then
a.bold(16,208,b('Ğ˜  U*CôárÿKõ'),448,18)local ae=h.findRegionalLeads(e,nil)if#ae==0 then
a.wrap(b('ö Ó dGÕ ôárEâ€” VÒ zÉ YGéÇCjióV.'),238,444,20)
else
local w,ak=a.pager(716,G(#ae,15),5)for V=w,ak do
local P=ae[V];local l=236+(V-w)*95
local eH=P.hasUni and b(' Â· öĞ£Ğ—')or''a.card(8,l,464,88)a.bold(16,l+7,m.title(P.city)..' ['..P.econTag..'] Â· ~'..P.distKm..b(' ')..eH,322,17)
a.text(16,l+34,P.sample.title..' Â· $'..P.sample.weeklyPay..b('/'),322,16)a.text(16,l+58,P.sample.employer..b(' Â· : ')..P.count,322,16)a.btn(338,l+18,124,52,b('ö  >'),function()a.sel=P.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if h.current then
local g=h.current
local dq=s.craftLevel(c,g.craftId or 3)local dp=s.craftWageBonusPct(c,g.craftId or 3)local a8=h.findPromotion()a.card(8,204,464,88)a.bold(16,208,(g.posTitle or c.jobTitle or b('Ğ '))..' Â· '..h.tierLabel(g.tier or 1),320,16)
a.text(16,232,g.employer..' Â· $'..g.weeklyPay..' (+'..dp..'%)',320,16)local br,bG=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(g)and a.Hands.take
if br then a.btn(8,296,bG and 228 or 464,46,a.Runs.cur and b('ö ')or br=='call'and b('ö')or b('Ğ '),a.go('run'))end
if bG then a.btn(br and 244 or 8,296,br and 228 or 464,46,a.Hands.ready()and b('Ğ¢zVCÎ')or b('Ğ¢zVCÎ*L'),bG)end
a.text(16,256,s.craftName(g.craftId)..': '..dq..'/100 Â· '..b('÷ ')..g.shiftsDone..'/5',320,15)
if a8 then
a.btn(334,206,130,40,b('À'),function()a.confirm(b('ÀoßILÒO?'),a8.title..' Â· $'..a8.weeklyPay..b('/=H÷árRr$')..g.weeklyPay..'.',function()local z,Q=h.apply(a8);a.err=not z and Q or nil
end,b('À'))end)end
a.btn(334,a8 and 248 or 226,130,40,b('Ğ£'),function()a.confirm(b('Ğ£?'),g.employer..'. '..b('öfLSCJÁKAiJiÉChfBäUÍIÜ Me.'),function()
o.tx(function()h.quit()end)end,b('Ğ£'))end)end
local ab=h.listVacancies(e,aJ)local bY=h.current and 350 or 204
local el=_((712-bY)/80)local co,d5=a.pager(716,#ab,el)local eh=a.pageMax
local dJ={'Ğ“Ñ€Ğ°Ğ¼Ğ¾Ñ‚Ğ°','Ğ¨ĞºĞ¾Ğ»Ğ°','ĞšĞ¾Ğ»Ğ»ĞµĞ´Ğ¶','Ğ’Ğ£Ğ—'}
local dK={'Basic','School','College','Univ.'}for F=co,d5 do
local i=ab[F]if i then
local l=bY+(F-co)*80
a.card(8,l,464,74)local dd=(i.bonusPct or 0)>0 and(' (+'..i.bonusPct..'%)')or''local dM=(a.ru and dJ or dK)[i.reqEdu or 1]
a.bold(16,l+6,i.title..' Â· $'..i.weeklyPay..b('/')..dd,322,17)local d6=i.load==3 and b('Á')or i.load==2 and b(' ')or b('')a.text(16,l+29,i.employer..' Â· '..d6,322,16)a.text(16,l+50,b(': ')..dM..' Â· '..s.craftName(i.craftId),322,16)
a.btn(340,l+12,122,50,b('Ğ£DGSŞ'),function()local z,L=h.apply(i)a.err=not z and L or nil
end)end
end
if eh>1 then
elseif#ab<=1 then
local Y=bY+(#ab*80)+8
if#ab==0 then
a.wrap(b('ö Ñ       Ñ„õ ('..Z.tag..'). úÑŠ      :'),Y,444,20)Y=Y+70
else
a.bold(16,Y,b('ö UCKâ€” yCeT^qñu:'),448,16)Y=Y+26
end
local ae=h.findRegionalLeads(e,aJ)for V=1,G(2,#ae)do
local P=ae[V]if Y+76<=712 then
a.card(8,Y,464,72)a.bold(16,Y+6,m.title(P.city)..' ['..P.econTag..'] Â· ~'..P.distKm..b(' '),320,16)a.text(16,Y+34,P.sample.title..' Â· $'..P.sample.weeklyPay..b('/'),320,15)
a.btn(336,Y+11,126,50,b('Ğ• >'),function()a.sel=P.hex;a.screen='trip'end)Y=Y+78
end
end
end
a.bottom(a.go('place'))end
function h.pack()local g=h.current
if not g then return''end
return table.concat({g.cid,g.roleId,bC(g.employer),g.weeklyPay,g.hireDay,g.shiftsDone,
g.weeksWorked,g.load,g.craftId or 3,g.basePay or g.weeklyPay,bC(g.posTitle or''),g.tier or 1,g.leaveUntil or 0},':')end
function h.unpack(T)h.current=nil;h.pendingEvent=nil;h.leaveCallback=nil
if not T or T==''then return end
local c={}for A in(T..':'):gmatch('([^:]*):')do c[#c+1]=A end
if#c>=8 and c[1]~=''then
local cN=tonumber(c[2])or 1
local p=aW[cN]or aW[1]local cG=(c[11]and c[11]~='')and b9(c[11])or b(p[4],p[5])h.current={cid=tonumber(c[1]),roleId=cN,employer=b9(c[3]),weeklyPay=tonumber(c[4]),hireDay=tonumber(c[5]),shiftsDone=tonumber(c[6]),
weeksWorked=tonumber(c[7]),load=tonumber(c[8]),craftId=tonumber(c[9])or p[10]or 3,basePay=tonumber(c[10])or tonumber(c[4]),posTitle=cG,tier=tonumber(c[12])or p[3]or 1,leaveUntil=tonumber(c[13])or 0,}if a.person then
a.person.job=h.current.roleId
a.person.jobTitle=cG..' Â· '..h.current.employer
end
end
end
a.Jobs=h
o.reg('jobs_career',{workShift=h.workShift,closePayWeek=h.closePayWeek,quit=h.quit,guardLeaveTown=h.guardLeaveTown,pack=h.pack,extra=function()local g=h.current or{}
return{ed=h.lastEventDay,ei=h.lastEventIdx,sd=g.lastShiftDay,idle=g.idle,raises=g.raises,ow=g.owed}end,setExtra=function(A)h.lastEventDay,h.lastEventIdx=A.ed or-30,A.ei or 0
if h.current then h.current.lastShiftDay,h.current.idle,h.current.raises=A.sd,A.idle or 0,A.raises or 0;h.current.owed=A.ow end
end,unpack=h.unpack,deal_cards=function(ag)if h.current then
ag[#ag+1]={(h.current.posTitle or b('Ğ '))..': $'..h.current.weeklyPay..b('/ (')..h.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dB,job_leave=dA},
})
end
do
local a=o.V
local _,G,r,x,v=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,bC,b9,aa=a.L,a.esc,a.unesc,a.roll
local m,N,aj,s,bw=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function cO(ax)local u=0
for y=1,6 do
local a5=m.near(ax,y)local p=a5 and m.road(ax,a5)if p then
local cL=type(p)=='number'and m.Roads()[p]or type(p)=='table'and p or nil
local ci=cL and(tonumber(cL[3])or 1)or 1
if ci>u then u=ci end
end
end
return u
end
local function bW(U,aE,C,d7)local dU,eA=a.hero,a.elapsed*24+(a.hour or 8)local z,k=a.Week.travel(U,aE)if not z then return false end
a.hero,a.sel,a.center=C,C,C
if a.Items then a.Items.onHexEnter(C)end
n.syncHere()m.updateRoutes()local e=m.S(C)if e then aj.onArrive(e);if bw then bw.swapActiveTown(e)end;a.screen='place'else a.screen='map'end
if k and k.stopReason then a.err=k.stopReason end
if a.Trip then a.Trip.met(U)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(U)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(d7,dU,C,eA)end
return true
end
n.ride=bW
local function d3(ax)if m.W(ax)~=nil then return true end
for y=1,6 do
local a5=m.near(ax,y)if a5 and m.W(a5)~=nil then return true end
end
return false
end
function n.syncHere()local dX=a.Items and a.Items.hasItem(8)or false
local cq=false
local cb=false
if n.activeVid>0 then
local i=n.getVehicle(n.activeVid)
if not i or i.hex~=a.hero then n.activeVid=0 end
end
for E,i in ipairs(n.vehicles)do
if i.hex==a.hero then
if n.activeVid==0 and i.cond>0 then n.activeVid=i.id end
if i.kind=='boat'and i.cond>0 then cq=true end
if i.id==n.activeVid and i.cond>0 then
if i.kind=='car'and(i.fuel or 0)>0 then cb=true end
end
end
end
a.boat=dX or cq
a.car=cb
end
function n.getVehicle(aV)for E,i in ipairs(n.vehicles)do if i.id==aV then return i end end
return nil
end
function n.vehiclesAt(ax)
local M={}for E,i in ipairs(n.vehicles)do if i.hex==ax then M[#M+1]=i end end
return M
end
function n.cargoBonus()local i=n.getVehicle(n.activeVid)if not i or i.hex~=a.hero or i.cond<=0 then return 0,0 end
if n.spec and i.m then local aR=n.spec(i);return aR[11],aR[12]end
if i.kind=='car'then return 120,180 end
if i.kind=='cart'then return 60,90 end
if i.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(a4,aU)local e=m.S(a.hero);local f=m.city(a.hero);local c=a.person
if not e or not f or f.ghost or not c then return false,b('ø')end
if a4=='car'then
if not aU and a.year<1930 then return false,b('ĞZMfiİeõër1930 .')end
if aU and a.year<1922 then return false,b('ÀXNÉ àÛÿÁ U')end
if not aU and f.class<2 then return false,b('øğh dè z=')end
end
local bT=a4=='cart'and 38 or a4=='boat'and 46 or(aU and 145 or 320)if c.cash<bT then return false,b('ø ')..a.dollars(bT)end
return o.tx(function()c.cash=c.cash-bT
local aV=1
for E,i in ipairs(n.vehicles)do aV=r(aV,i.id+1)end
n.vehicles[#n.vehicles+1]={id=aV,kind=a4,hex=a.hero,cond=aU and 5 or 9,fuel=a4=='car'and(aU and 8 or 20)or 0,}n.activeVid=aV
n.syncHere()return true
end)end
function n.refuelOrRepair(i)local c=a.person
if not i or not c then return false end
local aT=n.tank and n.tank(i)or 20
if i.kind=='car'and(i.fuel or 0)<aT then
if c.cash<5 then return false,b('øğ×$5 &ZÓ[')end
return o.tx(function()c.cash=c.cash-5;i.fuel=aT;n.syncHere();return true end)end
if i.cond<9 then
local cs=a.Items and a.Items.hasItem(9)local H=cs and 0 or n.fixCost and n.fixCost(i)or 14
if c.cash<H then return false,b('øğfpáDB@B$')..H end
return o.tx(function()if cs then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-H end
i.cond=G(10,i.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(C)return a.Way.start('ride',C)end
n.roadClass,n.shore=cO,d3
function n.listTickets(av,ao)
local am,ar=m.Cities()[av],m.Cities()[ao]if not am or not ar or am.ghost or ar.ghost or av==ao then return{}end
local eL,eN=m.xy(am.cells[1]);local eM,eO=m.xy(ar.cells[1])local ap=r(1,math.abs(eL-eM)+math.abs(eN-eO))local M={}if am.roadNet and am.roadNet==ar.roadNet and ap<=45 then
local a9=aa(av*13+ao,(a.elapsed or 0)+101,6)-1
local a3=r(2,x(ap*(a.year>=1955 and 0.45 or 0.75)))local bQ=a3>10
local a2=r(3,x(ap*0.45))+(bQ and 4 or 0)M[#M+1]={mode='bus',tag=bQ and b('÷ ')or b('ş'),
title=b('ĞœdèO^Ç'),fare=a2,hours=a3,overnight=bQ,seats=a9,toCid=ao}end
if am.railNet and am.railNet==ar.railNet then
local dT=not am.station or not ar.station
if dT then
M[#M+1]={mode='freight',tag=b('Ğ“zeRUT'),
title=b('Ğ–/RUì(ZEZeÉCñäÒ)'),fare=0,hours=0,seats=-1,toCid=ao}else
local a9=aa(av*19+ao,(a.elapsed or 0)+202,8)local a3=r(1,x(ap*(a.year>=1955 and 0.28 or 0.40)))local a2=r(5,x(ap*0.70))
M[#M+1]={mode='rail',tag=b('Ğ‘DÇCE'),title=b('Àê^LÜ'),fare=a2,hours=a3,overnight=a3>12,seats=a9,toCid=ao}end
end
if a.year>=1938 and am.class>=3 and ar.class>=3 and ap>=10 then
local a9=aa(av*29+ao,(a.elapsed or 0)+303,5)-1
local a2=r(18,x(ap*1.65))M[#M+1]={mode='air',tag=b('Ğ‘DÇCôd'),title=b('Ğ'),fare=a2,hours=r(1,x(ap*0.12)),overnight=false,seats=a9,toCid=ao
}end
return M
end
function n.buyTicket(B)local c=a.person
if not B or B.seats<=0 then return false,b('ĞœÅ &ôX~U')end
if c.cash<B.fare then return false,b('øCQÔ= &@U')end
return o.tx(function()
c.cash=c.cash-B.fare
local dh=aa(B.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if B.mode=='air'and dh<=10 then
c.cash=c.cash+B.fare
a.Week.travel(1)return false,b('Ğ rihÁÛ-ALXfâ€” hBA@Ô[JÿhfLVDõ!')end
local dx=m.Cities()[B.toCid]c.energy=r(0,c.energy-G(16,r(2,B.hours)))bW(B.hours,'ride',dx.cells[1],B.mode)return true
end)end
function n.checkHitchhike()
local cP=cO(a.hero)if cP<=0 and not m.city(a.hero)then
return false,b('Ğ—ÍI=KÆÜ^+GB~LZ.')end
if(a.hour or 8)>=21 then return false,b('øõ &JCOWdHĞ›CYBV.')end
local cw=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cw then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local c=a.person
local dO=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local eo=cP*10
local dj=((c.stats and c.stats[5]or 5)-5)*4
local de=s.curVolume(c)>35 and-18 or 0
local dl=v(dO+eo+dj+de,5,85)local p=aa(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local z=p<=dl
local C=nil
if z then
local aw,aA=m.city(a.hero),{}for e,t in ipairs(m.Cities())do
if not t.ghost and e~=m.S(a.hero)and(not aw or aw.roadNet==t.roadNet)then
local b_=m.routeSteps(t.cells[1])if b_ and b_>=2 and b_<=10 then aA[#aA+1]=t.cells[1]end
end
end
for E,bm in ipairs(aA)do if bm==a.sel then C=bm end end
C=C or aA[aa(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),r(1,#aA))]if not C then z=false end
end
local L=z and(b('úäV@ŞRXSPIE')..m.shortPlace(C))
or b('Ğ—AÑZKárOÃjäV@ë(Ï×L+Ëuõÿ^á).')n.hitchKey=cw
n.hitchRes={ok=z,msg=L,destHex=C}return z,L,C
end
local function cp(C,bl)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(C,bl)else bl()end
end
local function dD()local c=a.person;local e=m.S(a.hero);local f=m.city(a.hero)n.syncHere()a.header(b('ş'),m.shortPlace(a.hero))
a.tabs({b('ı'),b('Ğ¢'),b('Ğ')})if a.filter==1 then
local aL=m.S(a.sel)if not e then
a.wrap(b('ıfÅIZEtLPO.'),216,444,26)elseif not aL or aL==e then
a.bold(16,210,b('ıAÏ×ËiõÕ:'),448,19)local aD={}for ay,t in ipairs(m.Cities())do
if ay~=e and not t.ghost then
local u
for E,B in ipairs(n.listTickets(e,ay))do if B.seats>=0 and(not u or B.fare<u.fare)then u=B end end
if u then aD[#aD+1]={t,u}end
end
end
table.sort(aD,function(A,l)return A[2].fare<l[2].fare end)if#aD==0 then a.wrap(b('úõAOóçjXSHúäõëLêF[^JLKB+GAW.'),248,444,26)end
local w,ak=a.pager(716,#aD,7)for F=w,ak do
local t,B=aD[F][1],aD[F][2]local l=242+(F-w)*67
a.card(8,l,464,62,function()a.sel=t.cells[1];a.page=1 end)a.bold(16,l+7,m.title(t),330,20)a.text(16,l+35,B.title..' Â· ~'..B.hours..b(' ')..' Â· '..m.title(m.Countries()[t.country]),340,16)
a.bold(366,l+18,b(' $')..B.fare,96,20,true)end
else
a.bold(16,212,b('ş . ')..m.title(m.Cities()[aL]),290,21)a.btn(320,206,152,42,b('şzCdGÕ'),function()a.sel=a.hero end)local cy=n.listTickets(e,aL)
if#cy==0 then
a.wrap(b('ÀÏçñÖÿO~U*ÑBÅAjpf+Gd^@BPHĞœ×òÍÅItzd]dè.'),262,444,26)end
for V,B in ipairs(cy)do
local l=258+(V-1)*96
a.card(8,l,464,88)a.bold(16,l+8,B.title,316,20)if B.seats<0 then
a.text(16,l+42,b('Àê @UtU'),316,18)else
a.text(16,l+36,'$'..B.fare..' Â· '..b('  ')..B.hours..b(' ')..(B.overnight and b('FrVd')or''),316,18)
a.text(16,l+60,B.seats>0 and(b('[XÉ Å*')..B.seats)or b('&ôX~Å U'),316,17)if B.seats>0 then
a.btn(334,l+16,128,56,b('ı'),function()cp(m.Cities()[B.toCid].cells[1],function()local z,L=n.buyTicket(B)
if not z then a.err=L end
end)end)end
end
end
end
elseif a.filter==2 then
local aw=n.vehiclesAt(a.hero)local l=208
local w,ak=a.pager(716,#aw,2)for V=w,ak do
local i=aw[V]local aT=n.tank(i)a.card(8,l,464,162)a.bold(16,l+7,n.name(i)..(i.id==n.activeVid and b(' suUC&=')or''),448,20)
a.text(16,l+33,b('ñîOC')..i.cond..'/10'..(i.kind=='car'and(b(' sZÓE')..i.fuel..'/'..aT)or'')..b(' Â·  +')..n.spec(i)[11]..b(' '),448,17)local A,af=14,l+56
local function aS(bK,bl)a.btn(A,af,148,46,bK,bl);A=A+152;if A>400 then A,af=14,af+52 end end
if i.kind=='car'and i.fuel<aT then aS(b('Ğ‘ $5'),function()n.activeVid=i.id;local z,Q=n.refuelOrRepair(i);a.err=not z and Q or nil end)end
if i.cond<9 then
if e then aS(b('÷ $')..n.fixCost(i),function()a.Fix.service(i)end)end
if i.kind=='boat'or not e then if a.Items.hasItem(9)and(i.kind~='car'or i.fuel>=aT)then aS(b('Ğ˜ '),function()local z,Q=n.refuelOrRepair(i);a.err=not z and Q or nil end)end end
if i.kind~='boat'then aS(b('÷ Â· 2 '),function()a.Fix.garage(i)end)end
end
if i.id~=n.activeVid then aS(b('Ğ•Ë&='),function()o.tx(function()n.activeVid=i.id;n.syncHere();m.updateRoutes()end)end)end
if e then
aS(b('ÀèË$')..n.value(i),function()a.confirm(b('ÀèQ*')..n.name(i)..'?',b('öfLSC')..a.dollars(n.value(i))..'.',function()a.Market.sellVehicle(i)end,b('À'))
end)end
l=l+170
end
if#aw==0 then l=a.wrap(b('Ğ—ÍIeçJLAUHĞœ&ÁKÙFCfÁ ä@.'),212,444,24)+8 end
if e and f and not f.ghost then
a.btn(8,574,464,62,b('Ğ V*àÉFL[êFXê'),a.go('cars'))
end
if#n.vehicles>#aw then a.btn(8,644,464,62,b('Ğ“CDMV*ÏBÅ'),a.go('spots'))end
else
local z,L,C=n.checkHitchhike()local l=a.wrap(L,216,444,26)if z and C then
a.btn(8,l+16,464,64,b('÷ÅItLqE')..m.shortPlace(C),function()
cp(C,function()o.tx(function()s.gainCraft(c,8,0)bW(G(12,r(2,(m.routeSteps(C)or 3))),'ride',C,'lift')end)end)end)l=l+80
end
a.btn(8,l+16,464,64,b('Ğ–Ë&ÖjÿÁ á'),function()
if a.Week.spend(60)then c.energy=r(0,c.energy-3)end
end)end
a.bottom(a.go(e and'place'or'map'))end
function n.tripOptions(eP)n.syncHere()local i=n.getVehicle(n.activeVid)if i and i.hex==a.hero and i.cond>0 then
local a7=b('Ğ•: ')..n.name(i)
a.btn(8,G(600,eP+8),464,62,a7,function()local cS=function()local z,Q=n.driveTo(a.sel)if not z then a.err=Q end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,cS)else cS()end
end)return true
end
end
function n.pack()
local ca={}for E,i in ipairs(n.vehicles)do
ca[#ca+1]=table.concat({i.id,i.kind,i.hex,i.cond,i.fuel or 0},':')end
return n.activeVid..'|'..table.concat(ca,',')..'|'end
function n.unpack(T)n.vehicles,n.activeVid={},0
if not T or T==''then return end
local db,eI=T:match('^(%d+)|([^|]*)|(.*)$')n.activeVid=tonumber(db)or 0
for b4 in(eI or''):gmatch('[^,]+')do
local ay,d4,bH,dn,dQ=b4:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if ay then
n.vehicles[#n.vehicles+1]={id=tonumber(ay),kind=d4,hex=tonumber(bH),cond=tonumber(dn),fuel=tonumber(dQ)}
end
end
n.syncHere()end
a.Transit=n
o.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dD,},})
end
do
local a=o.V
local _,G,r,x,v=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,aa=a.L,a.roll
local m,N,aj,s=a.World,a.Civic,a.Know,a.Hero
local d={fame={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function d.getFame(e)return(e and d.fame[e])or 0 end
function d.addFame(e,ad)if not e then return 0 end
if(ad or 1)>1 and a.Odds and a.Odds.has('name')then ad=x(ad*1.5)end
d.fame[e]=v((d.fame[e]or 0)+(ad or 1),-100,100)return d.fame[e]end
function d.ensureCityGov(e)local f=m.Cities()[e]if not f then return 10,150,55 end
if not d.cityTax[e]then d.cityTax[e]=10 end
if not d.treasury[e]then d.treasury[e]=360+f.class*240 end
if not d.approval[e]then d.approval[e]=v(f.support or 56,35,75)end
return d.cityTax[e],d.treasury[e],d.approval[e]end
function d.changeApproval(e,ad)d.ensureCityGov(e)d.approval[e]=v((d.approval[e]or 55)+ad,0,100)
return d.approval[e]end
function d.potential(e)local f=m.Cities()[e]return v(x((f.pop or 2000)/110)+(f.now or 0)*48,120,1260)end
function d.cityBudgetNumbers(e)local f=m.Cities()[e]if not f or f.ghost then return 0,0,0 end
local ai=d.ensureCityGov(e)local by=d.potential(e)local c8=ai>14 and r(0.55,1.0-(ai-14)*0.06)or(ai<8 and 1.10 or 1.0)local aQ=x(by*(ai/10.0)*c8)local y=f.d or{care=5,clean=5,safe=5}
local aF=x(by*0.74+(y.care+y.clean+y.safe)*(by*0.012))if a.Mayor then aF=a.Mayor.spending(e)end
local bR=a.Town and a.Town.revenue(e)or 0
if bR>0 then aQ=aQ+bR else aF=aF-bR end
return aQ,aF,(aQ-aF)
end
function d.mayorSalary()if d.mayorCid<=0 then return 0 end
local f=m.Cities()[d.mayorCid]if not f or f.ghost then return 0 end
return r(40,x((N.meanWeeklyWage(f)or 25)*2.0))end
function d.pollSupport(e)local c=a.person;local f=m.Cities()[e]
if not c or not f then return 0,50 end
local bj=d.getFame(e)local dL=((c.edu or 1)-1)*5
local dk=(c.stats and c.stats[5]or 5)*2
local dW=_(s.craftLevel(c,16)*0.28)local ei=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or d.campPts or 0)
local bF=0
for E,t in ipairs(aj.contacts)do if t.cid==e and(t.trust or 0)>=50 then bF=bF+1 end end
local ct=v(x(bj*0.4+dL+dk+dW+G(5,bF)*3+ei),5,96)local cu=v(f.support or 52,42,74)
return x(ct*100/r(1,ct+cu)),cu
end
function d.giveSpeech(e)local c=a.person
if(a.elapsed or 0)==d.lastSpeechDay then
return false,b('öfğCÒDMBôX~â€” íXSCpJ!')
end
if c.energy<10 then return false,b('øğ×10 XGDBRDO')end
return o.tx(function()if not a.Week.spend(120)then return false,a.err end
d.lastSpeechDay=a.elapsed or 0
c.energy=r(0,c.energy-10)local K=4+_((c.stats and c.stats[5]or 5)*0.6)
s.gainCraft(c,16,2)local bO=d.addFame(e,K)d.lastActionMsg=b('öD@B&Èÿ! Ğ˜ÅVD*')..bO..'/100.'a.log(b('À'),d.lastActionMsg)return true
end)end
function d.runCampaignAds(e)
local c=a.person;local f=m.Cities()[e]local H=18+(f and f.class or 1)*8
if c.cash<H then return false,b('ø ')..a.dollars(H)end
if(a.elapsed or 0)-d.lastAdsDay<3 then return false,b('Ğ›îBÿÁRÄKâ€” uõÿ~~NÜ q=.')end
return o.tx(function()d.lastAdsDay=a.elapsed or 0
c.cash=c.cash-H
local bO=d.addFame(e,12)s.gainCraft(c,16,3)d.lastActionMsg=b('ÀuÒÉCDQBtU! Ğ˜ÅVD*')..bO..'/100.'
a.log(b('À'),d.lastActionMsg)return true
end)end
function d.runForMayor(e,bv)local c=a.person;local f=m.Cities()[e]if not c or not f or f.ghost then return false end
if(c.edu or 1)<2 then return false,b('øğh i~fWÉ^QÅK(2/4)')end
if not bv and d.getFame(e)<25 then return false,b('øğ&ÅVDItdèCK25/100')end
if d.mayorCid>0 then return false,b('ö  Ñ.')end
if not bv and(a.elapsed or 0)-d.lastRunDay<182 then
return false,b('÷uõÿCÒfNÜ ')..(182-(a.elapsed or 0)+d.lastRunDay)..b(' .')end
if not bv and c.cash<25 then return false,b('Ğ˜JPÉRVr$25')end
return o.tx(function()if not bv then c.cash=c.cash-25 end
d.lastRunDay=a.elapsed or 0
local es=d.pollSupport(e)local ez=aa(e*43,(a.elapsed or 0)+811,11)-6
local bk=v(es+ez,8,94)if bk>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
d.ensureCityGov(e)
d.mayorCid=e
d.termWeeksLeft=52
d.approval[e]=v(bk+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('ĞœÑ . ')..m.title(f)d.lastActionMsg=b('ÀúĞ‘Ğ•şĞ ('..bk..'%)! ö  ĞœÑ . '..m.title(f)..'!')
a.log(b('ö'),d.lastActionMsg)return true
else
d.addFame(e,5)d.lastActionMsg=b('ø '..bk..'% ( 51%). Ğ£ !')a.log(b('ö'),d.lastActionMsg)
return false,d.lastActionMsg
end
end)end
function d.adjustTax(e,ad)if d.mayorCid~=e then return false end
d.ensureCityGov(e)if d.lastDecree.tax==(a.elapsed or 0)then return false,b('øM hõKjáÿCJAth.')end
local cD=d.cityTax[e]local bN=v(cD+ad,4,20)if bN==cD then return false end
return o.tx(function()d.cityTax[e]=bN
d.lastDecree.tax=a.elapsed or 0
local da=ad>0 and(-ad*2)or(-ad)d.changeApproval(e,da)
d.lastActionMsg=b('Ğ“  Á: '..bN..'% ( '..d.approval[e]..'%).')a.log(b('ĞœÑ'),d.lastActionMsg)return true
end)end
function d.mayorDecree(e,W)local f=m.Cities()[e]if d.mayorCid~=e or not f then return false end
local E,O=d.ensureCityGov(e)local H=W=='care'and 220 or W=='edu'and 250 or 190
if O<H then
return false,b('ö      ( $'..H..',  $'..O..')!')end
if(a.elapsed or 0)-(d.lastDecree[W]or-99)<14 then
return false,b('ãifğCHø[CJLOCâ€” NÜ C=Î.')
end
return o.tx(function()d.treasury[e]=O-H
d.lastDecree[W]=a.elapsed or 0
local w=d.acts[e]or{};d.acts[e]=w
local aK=w[W]and w[W][1]or 0
w[W]={G(4,aK+2),26}N.refresh()local y,bU=f.d,W=='care'and 5 or W=='clean'and 4 or W=='safe'and-2 or 6
d.changeApproval(e,bU)local eJ=W=='care'and b('Ğ‘yOù*uù&')..y.care..'/10'or W=='clean'and b('öXABT*DiA')..y.clean..'/10'or W=='safe'and b('ÀQzÓ*ÜVDI')..y.safe..'/10'
or b('Ğ¨WfBOïSÔL@Bh')d.lastActionMsg=eJ..' Â· -$'..H..b(' TfsXÖÇOC')..(bU>0 and'+'or'')..bU..'%'a.log(b('ĞœÑ'),d.lastActionMsg)
return true
end)end
local function dm(f,y)local e=f.id or 0
if e==0 then for V,t in ipairs(m.Cities())do if t==f then e=V;break end end end
local w=d.acts[e]if not w then return end
for E,F in ipairs({'care','clean','safe'})do
if w[F]then y[F]=v((y[F]or 5)+w[F][1],0,10)end
end
if w.care and f.services[3]then f.services[3].open=r(1,f.services[3].open)end
if w.safe and f.services[4]then f.services[4].open=r(1,f.services[4].open)end
if w.edu then for aR=1,2 do if f.services[aR]then f.services[aR].open=r(1,f.services[aR].open)end end end
end
local function cM(c,k,L,eB)d.mayorCid=0;c.jobTitle=nil
d.lastActionMsg=L
a.log(eB,L)if k then k.stopReason=L end
end
local function ex(c,k)local aY=false
for e,w in pairs(d.acts)do
for F,i in pairs(w)do
i[2]=i[2]-1
if i[2]<=0 then w[F]=nil;aY=true end
end
if not next(w)then d.acts[e]=nil end
end
local e=d.mayorCid
local f=e>0 and m.Cities()[e]if e>0 and(not f or f.ghost)then d.mayorCid=0;e=0 end
if e<=0 then if aY then N.refresh()end;return end
local ai,O,J=d.ensureCityGov(e)local E,E,bp=d.cityBudgetNumbers(e)O=O+bp
if ai>=16 then J=J-5
elseif ai>=13 then J=J-2
elseif ai<=6 then J=J+2 end
if a.Mayor then
d.approval[e]=J
J=J+a.Mayor.week(c,e,k)if d.mayorCid~=e then return end
end
if O<0 then
J=J-6
local w=d.acts[e]or{};d.acts[e]=w
w.clean={r(-4,(w.clean and w.clean[1]or 0)-1),12};aY=true
d.lastActionMsg=b('ı  ($'..O..'):   ,    õ.')
a.log(b('ĞœÑ'),d.lastActionMsg)else
local at=a.rollHero(100)if at<=8 then
local w=d.acts[e]or{};d.acts[e]=w
w.clean={r(-4,(w.clean and w.clean[1]or 0)-2),8};aY=true;J=J-4
d.lastActionMsg=b('ÀGMEWZ*ÓùéFXÖÇOC-4%.')
a.log(b('ĞœÑ'),d.lastActionMsg)elseif at>=92 then
O=O+130;J=J+3
d.lastActionMsg=b('Ğ¯   $130,  +3%.')end
end
if aY then N.refresh()end
d.treasury[e],d.approval[e]=O,v(x(J),0,100)if d.approval[e]<22 or O<-300 then
d.treasury[e]=r(0,O)cM(c,k,b('÷ÔÒJ@ =+ï:RfyCjÑ.'),b('ú'))
return
end
local cT=d.mayorSalary()c.cash=c.cash+cT
if k then k.earned=(k.earned or 0)+cT end
c.weeksExp=(c.weeksExp or 0)+1
d.termWeeksLeft=r(0,d.termWeeksLeft-1)if d.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(c,e)
elseif d.termWeeksLeft==0 then
d.lastRunDay=-999
cM(c,k,b('÷GwÑAWhHĞœ×MiGQëVe.'),b('ĞœÑ'))end
end
local function ck()
local e=m.S(a.hero);local f=m.city(a.hero);local c=a.person
if not e or not f or f.ghost then a.screen=e and'place'or'map';return end
local bJ=(d.mayorCid==e)local cv=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16)
if bJ and o.screens.mayor_office then a.screen='mayor_office';return end
local bj=d.getFame(e)local cF=d.pollSupport(e)a.header(bJ and b('ı Ñ')or b('Ğ '),m.title(f))local l=72
if bJ or cv then
local ai,O,J=d.ensureCityGov(e)local aQ,aF,bp=d.cityBudgetNumbers(e)a.card(8,l,464,134)a.bold(16,l+8,b('ı ')..a.dollars(O)..b(' sA=Îõ ')..(bp>=0 and'+'or'')..a.dollars(bp),444,20)
a.text(16,l+38,b(' ')..a.dollars(aQ)..b(' sJXf')..a.dollars(aF)..b(' Â·  ')..ai..'%',444,17)a.bar(l+64,b('ú'),J,100)a.text(16,l+104,b('Ğœù ')..f.d.care..b(' sĞ§DiA')..f.d.clean..b(' sĞ‘ÜVDI')..f.d.safe,444,17)
l=l+142
if d.lastActionMsg then l=a.wrap(d.lastActionMsg,l+2,444,22,3)+6 end
else
a.card(8,l,464,62)a.bold(16,l+8,b('ĞœÑ: ')..N.mayor(f),444,20)a.text(16,l+36,b('Ğ‘õÔKZEizOBJBBÑ.'),444,16)
l=l+70
if d.lastActionMsg then l=a.wrap(d.lastActionMsg,l+2,444,22,3)+6 end
end
a.bar(l+4,bj<0 and b('şY~Êe')or b('ö õ'),math.abs(bj),100)a.bar(l+40,b('Ğ“yAAe'),cF,100)
l=l+84
a.btn(8,l,464,58,b('öDæ&ÈÿBs2 F10 @'),function()local z,Q=d.giveSpeech(e);a.err=not z and Q or nil
end)a.btn(8,l+66,464,58,b('Ğ›îBBUAs$')..(18+f.class*8)..b(' Â· +12 '),function()
local z,Q=d.runCampaignAds(e);a.err=not z and Q or nil
end)local aX=a.Mayor and a.Mayor.camp
if aX and aX.cid==e then
a.bold(16,l+136,b('öfTQHşEdÈñeO~=*')..r(0,aX.day-(a.elapsed or 0)),448,20)
a.text(16,l+164,b('öDFQCÓîêFSCQ.'),448,17)else
a.btn(8,l+132,464,58,b('öÌŞéÑfsM ')..a.dollars(a.Mayor.deposit(e)),function()
a.confirm(b('öÌŞéÑİ?'),b('ıO~ÁK4 =ÎFthIÒGtYEItdèH÷árAerWE')..cF..b('%FÌh 51%HÀBLuCfäSCÉ=õõ Ji.'),function()
local z,Q=a.Mayor.nominate(e);a.err=not z and Q or nil
end,b('ö'))end)end
if not cv then
a.btn(8,l+198,464,52,b('öTBtJ'),function()a.open('jobs',3)end)end
if not(aX and aX.cid==e)then
local af=l+256
a.bold(16,af,b('Ğ§ÃÌ×TQ'),448,18);af=af+25
for E,t in ipairs(a.Mayor.checks(e))do if af<664 then a.text(16,af,(t[2]and'+ 'or'- ')..t[1],448,17);af=af+22 end end
end
a.bottom(a.go('place'))end
function d.pack()
local bE,b8,b7,bx={},{},{},{}for e,i in pairs(d.fame)do if i~=0 then bE[#bE+1]=e..':'..i end end
for e,i in pairs(d.cityTax)do b8[#b8+1]=e..':'..i end
for e,i in pairs(d.treasury)do b7[#b7+1]=e..':'..i end
for e,i in pairs(d.approval)do bx[#bx+1]=e..':'..i end
return table.concat({d.mayorCid,d.termWeeksLeft,table.concat(bE,','),table.concat(b8,','),table.concat(b7,','),table.concat(bx,',')},'|')end
function d.unpack(T)d.fame,d.cityTax,d.treasury,d.approval={},{},{},{}
d.mayorCid,d.termWeeksLeft,d.lastActionMsg=0,0,nil
d.acts,d.lastDecree={},{}d.lastSpeechDay,d.lastAdsDay,d.lastRunDay=-9,-9,-999
if not T or T==''then return end
local c={}for A in(T..'|'):gmatch('([^|]*)|')do c[#c+1]=A end
d.mayorCid=tonumber(c[1])or 0
d.termWeeksLeft=tonumber(c[2])or 0
local function bo(ey,dG)for b4 in(ey or''):gmatch('[^,]+')do
local F,i=b4:match('^(%d+):([%-%d]+)$')if F then dG[tonumber(F)]=tonumber(i)end
end
end
bo(c[3],d.fame);bo(c[4],d.cityTax)
bo(c[5],d.treasury);bo(c[6],d.approval)end
a.Politics=d
o.reg('politics',{getFame=d.getFame,addFame=d.addFame,changeApproval=d.changeApproval,mayorSalary=d.mayorSalary,runForMayor=d.runForMayor,
week_end=ex,city_mod=dm,extra=function()return{sp=d.lastSpeechDay,ad=d.lastAdsDay,run=d.lastRunDay,acts=d.acts,dec=d.lastDecree}end,setExtra=function(A)d.lastSpeechDay,d.lastAdsDay,d.lastRunDay=A.sp or-9,A.ad or-9,A.run or-999
d.acts,d.lastDecree=A.acts or{},A.dec or{}if next(d.acts)and#m.Cities()>0 then N.refresh()end
end,pack=d.pack,unpack=d.unpack,deal_cards=function(ag)if d.mayorCid>0 then
local e=d.mayorCid
local f=m.Cities()[e]
local E,O,J=d.ensureCityGov(e)ag[#ag+1]={b('ĞœÑ . ')..(f and m.title(f)or'?')..': '..b(' ')..a.dollars(O)..' Â· '..J..'%',a.go('politics')}end
end,screens={mayor=ck,politics=ck},
})
end
