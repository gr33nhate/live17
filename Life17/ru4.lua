local o=L17
do
local a=o.V
local aa,G,r,u,w=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b=a.L
local m,s,bx=a.World,a.Hero,a.Store
local k={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function k.shelterInfo(c)local e=m.S(a.hero)local ae=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',b('�'),o.cfg.sleepDorm
end
if ae and ae.syncHousing then ae.syncHousing()end
if c.housing=='hotel'then return'home',b('Г�'),o.cfg.sleepHome end
if e and(c.housing=='relatives'or c.housing=='rent'or c.housing=='own')then
if c.housing=='rent'and ae and ae.lease and ae.lease.kind=='dorm'then
return'dorm',b('��'),o.cfg.sleepDorm
end
local a7=c.housing=='own'and b('� ')
or c.housing=='relatives'and b('У ')or b('�ъ�Y~WQ')return'home',a7,o.cfg.sleepHome
elseif c.tent then
return'tent',b('�'),o.cfg.sleepTent
end
return'open',b('��F�BV'),o.cfg.sleepOpen
end
function k.shiftEnergyCost()local g=a.Jobs and a.Jobs.current
if not g then return 0 end
local aO=(g.load==1 and 3 or g.load==2 and 5 or 7)+(k.tempo=='hard'and 2 or 0)return aO*8+(s.trait(a.person,'lame')and g.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(g)or 0)
end
local function aw(c)local g=a.Jobs and a.Jobs.current
local e=g and g.craftId or nil
return{startCash=c.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=c.health,startEnergy=c.energy,startSatiety=c.satiety,startStress=c.stress or 0,craftId=e,startCraft=e and s.craftLevel(c,e)or 0,}end
function k.dayLimit()local aJ=a.Jobs and a.Jobs.current
local bd=aJ and a.weekday()<=5 and aJ.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(aJ.leaveUntil or 0)
return bd and 15*60 or 23*60,bd
end
function k.minutesLeft()return k.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function k.spend(cB)if k.minutesLeft()<cB then
local F,bd=k.dayLimit()a.err=bd and b('��X~�� Y&wXUC�~W@�H�SC��e�R�.')
or b('�eIpW@�— LAQH�SC��e�R�.')return false
end
local H=(a.hour or 8)*60+(a.minute or 0)+cB
a.hour,a.minute=aa(H/60),H%60
a.dirty=true
return true
end
local da={[2]=31,[4]=42,[7]=56}
function k.dailyBurn(l)local bN=l and l.loadToday or 1
return(bN==3 and 34 or bN==2 and 31 or 28)+(bN>0 and k.tempo=='hard'and l and l.loadToday and 2 or 0)end
local function dD(c,l)local dl=k.dailyBurn(l)l.loadToday=nil
local L=0
local as=a.Jobs and a.Jobs.current
local cJ=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if cJ then L=29
elseif m.S(a.hero)and c.cash>=2 then
local aQ=k.foodPlan
local c0=(8-a.weekday())%7+1
if aQ>2 and c.cash<aQ*c0 then aQ=c.cash>=4*c0 and 4 or 2 end
local dB=a.Events and a.Events.foodExtra()or 0
local I=G(c.cash,aQ+dB)c.cash=c.cash-I
l.foodSpent=l.foodSpent+I
L=da[aQ]or 31
if aQ>=7 then c.mood=w((c.mood or 60)+4,0,100);c.stress=r(0,(c.stress or 0)-2)end
elseif(c.rations or 0)>0 then
c.rations=c.rations-1;L=40
elseif as and m.S(a.hero)and(as.owed or 0)+2<=as.weeklyPay*(as.shiftsDone or 0)/5 then
as.owed=(as.owed or 0)+2;L=31
l.note=b('�sMBy[:RK L�.')
elseif m.S(a.hero)and c.satiety<45 then
L=26;c.mood=w((c.mood or 60)-4,0,100);c.stress=G(100,(c.stress or 0)+2)l.note=(m.city(a.hero)or{}).class==1 and b('�W@B�s&GF=�B�� X�=V.')or b('ЕBy�fwSPU^D[=& �FQEq[Sw.')
end
if not as and not cJ and m.S(a.hero)and c.cash<20 and(a.elapsed or 0)>=(c.poorDay or 0)then
c.poorDay=(a.elapsed or 0)+14
l.stopReason=b('�eB*�XFAJfdVH�O&�М��F��f�H�G�~Y��R��FA*�B�I�Y.')
end
c.satiety=w(c.satiety-dl+L,0,100)if L==0 and c.satiety<30 then
l.stopCode='hunger'l.stopReason=b('ЕDI+�&+KB+FB�=.')end
end
function k.passNight(l,aG)local c=a.person
if not c or not c.alive then return'dead'end
l=l or k.acc or aw(c)local ae,h=a.Items,a.Jobs
o.emit('day_step',c,l)if c.cash<4 and a.Biz then for F,aj in ipairs(a.Biz.firms)do if aj.cash>=15 then aj.cash=aj.cash-10;c.cash=c.cash+10;break end end end
dD(c,l)if ae and ae.lease then
local ei=(ae.lease.weekly or 8)/7.0
ae.accrueRentNight()l.rentAccrued=l.rentAccrued+ei
end
local bA=aG or(k.shelterInfo(c))local b7=bA=='open'and m.city(a.hero)if b7 and not b7.ghost and c.cash>=2 then
local cp=b7.class>=3 and c.cash>=3 and 3 or 2
c.cash=c.cash-cp;l.rentAccrued=l.rentAccrued+cp;bA='dorm'l.note=l.note or b('�MByUH�OSC@�&�М��F�Ж@��.')end
local bb=c.health
s.sleepNight(c,bA)if c.alive and c.health<35 and bb>c.health and not l.stopReason and(a.elapsed or 0)>=(c.weakDay or 0)then
c.weakDay=(a.elapsed or 0)+7
l.stopCode='ill';l.stopReason=b('ЗjC*�X&')..u(c.health)..b('H���RJFsAB�.')
end
local eg,a7,ej=a.future(1)local el=a.year
a.day=eg;a.date(a7);a.year=ej;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
l.daysLived=l.daysLived+1
if c.alive and a.current()==(c.m or 7)and a.day==(c.day or 1)then s.birthday(c)end
if a.year>el then o.emit('year_end',a.year)end
if c.alive and a.weekday()==1 then
if h and h.current then l.earned=l.earned+h.closePayWeek(l)end
o.emit('week_end',c,l)end
if not c.alive then k.die(l);return'dead'end
if l.stopReason then return'paused'end
return'ok'end
k.finishDayEvening=k.passNight
function k.die(l)l=l or{}l.stopReason=b('ЖIG~��M.')k.remainingDays,k.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if o.screens.bio_end then a.screen='bio_end'end
end
function k.travel(W,aG,l)local c=a.person
l=l or aw(c)W=r(1,u(W))local cC=aG=='ride'and 24 or 22
while(a.hour or 8)+W>=cC do
W=W-(cC-(a.hour or 8))if k.passNight(l,aG)=='dead'then return false,l end
if aG=='ride'then W=W-8 end
if W<=0 then W=0;break end
end
a.hour=G(22,(a.hour or 8)+r(0,W))return c.alive,l
end
function k.restDay()local c=a.person
local l=aw(c)c.stress=r(0,(c.stress or 0)-12)c.mood=w((c.mood or 50)+6,0,100)
local aJ=a.Jobs and a.Jobs.current
if aJ and a.weekday()<=5 then aJ.lastShiftDay=a.elapsed end
return k.passNight(l)end
function k.stepOneDay(l)local c=a.person
if not c or not c.alive then return'dead'end
l=l or aw(c)o.emit('morning',c,l)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return k.passNight(l,'dorm')end
if(c.illness or 0)>=2 then
l.stopCode='ill'l.sickDays=(l.sickDays or 0)+1
local cZ=k.passNight(l)if cZ~='dead'and(c.illness or 0)>=2 then
l.stopReason=b('�dPE[dBSH��eRJ @BTDw.')
return'paused'end
return cZ
end
local c2=a.weekday()local h=a.Jobs
if h and h.current and c2<=5 and h.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local f=m.Cities()[h.current.cid]if f and#f.cells>2 and c.cash>=1 and m.S(a.hero)==h.current.cid then
c.cash=c.cash-1;l.transitSpent=l.transitSpent+1
end
l.loadToday=h.current.load
local c8,b_=h.workShift(k.tempo)l.daysWorked=l.daysWorked+(c8 or 0)if(c8 or 0)==0 then l.loadToday=nil end
if b_=='event'and h.pendingEvent then
return'event'elseif type(b_)=='string'then
l.stopCode=(c.illness or 0)>0 and'ill'or'exhausted'l.stopReason=b_
c.stress=r(0,(c.stress or 0)-8)return k.passNight(l)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif c2>=6 then
c.stress=r(0,(c.stress or 0)-12)c.mood=w((c.mood or 50)+6,0,100)end
return k.passNight(l)end
local function aK(l,eA)k.lastReport=l;k.acc=nil;a.busySub=nil
local c=a.person
if not c.alive then a.screen=o.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif eA then a.screen='week_report'else
local function y(aB,bb)local A=u(aB-(bb or aB));return(A>=0 and'+'or'')..A end
a.err=l.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..b(' ')..y(c.cash,l.startCash)
..b(' tXGDI')..y(c.energy,l.startEnergy)..b(' tZDI')..y(c.satiety,l.startSatiety)..(l.daysWorked>0 and b(' t*fJfY')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=m.S(a.hero)and'place'or'map'end
end
end
k.afterTurn,k.newLedger=aK,aw
function k.resolveShiftChoice(ci)o.tx(function()if ci then ci()end
local l=k.acc or aw(a.person)k.acc=l
local aE=k.passNight(l)if aE=='paused'or aE=='dead'then aK(l,true);return end
if k.remainingDays>0 then k.advanceTurn()else aK(l,l.daysLived>1)end
end)end
function k.advanceTurn(dW)local c=a.person
if not c then return end
if not c.alive then k.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
o.tx(function()local d2=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local aI=dW or(k.remainingDays>0 and k.remainingDays)or(d2 and 7 or 1)local l=k.acc or aw(c)k.acc=l
a.weekTempo=k.tempo
a.cancel=nil
for y=1,aI do
a.busySub=b(' ')..y..b('  ')..aI
a.pause(6)local aE=k.stepOneDay(l)if aE=='event'then
if aI>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()aE=k.passNight(l)else
k.remainingDays=aI-y
a.screen='shift_event'return
end
end
local ep=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if aE=='paused'or aE=='dead'or ep then
k.remainingDays=c.alive and r(0,aI-y)or 0
aK(l,true)return
end
if a.cancel then
a.cancel=nil
k.remainingDays=0
if y<aI then l.note=b('��UeEo.')end
aK(l,true)return
end
end
k.remainingDays=0
aK(l,aI>1 or l.daysLived>1)end)end
function k.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function dH()local av=a.Jobs and a.Jobs.pendingEvent
if not av then a.screen='place';return end
a.header(av.title)local j=a.wrap(av.desc,82,442,26)for X,cG in ipairs(av.opts)do
a.btn(8,r(250,j+20)+(X-1)*76,464,68,cG[1],function()k.resolveShiftChoice(cG[2])
end)end
end
function k.diagnose(c,p)local ew,bY,bu=k.shelterInfo(c)local ba=k.shiftEnergyCost()local e=m.S(a.hero)if(c.illness or 0)>=1 or(p and p.stopCode=='ill')then
local ct=(c.meds or 0)>0
return{title=b('�УЖ�� ЛЕЧЕ�ИЕ: ')..s.illName(c.illness),
body=b('Б[�IfO��jCB@H�A*�XK&�eRJ @BTDw.'),btn=ct and b('�i�ITDw')
or b('� '),act=function()if ct then
o.tx(function()c.meds=c.meds-1;c.illness=r(0,(c.illness or 1)-1);s.heal(c,8)end)else
a.screen='clinic'end
end}end
if ew=='open'and(ba>bu or c.energy<50 or(p and p.stopCode=='exhausted'))then
return{title=b('�РИЧИ�А И�Т�ЩЕ�ИЯ: �ЕТ ЖИЛЬЯ!'),body=b('�   �:   �  24 ,    '..r(32,ba)..'. � .'),
btn=e and b('� �')or b('� '),act=a.go(e and'housing'or'map'),}end
if(p and p.stopCode=='exhausted')or c.energy<40 or(ba>0 and ba>bu)then
local bJ=(k.tempo=='hard')return{title=bJ and b('И�Т�ЩЕ�ИЕ: �ЛИШ��М ТЯЖЁЛЫЙ ТЕМ�!')
or b('ФИЗИЧЕ��АЯ У�ТАЛ��ТЬ (МАЛ� Б��Р��ТИ)'),body=bJ
and b('�   '..ba..' ,   � '..bu..'. Т   .')
or b('Б  : '..c.energy..'  100. �  ,     .'),btn=bJ and b('��� B�Q�')
or b('� '),act=function()o.tx(function()k.tempo='normal';a.weekTempo='normal'k.restDay()end)end}end
if c.satiety<38 then
return{title=b('�Е��Е�А�ИЕ РЕЖЕТ �ИЛЫ И З��Р��ЬЕ!'),body=b('� '..c.satiety..'  100. Г     .'),btn=(e and c.cash>=2)and b('��s�yD[=^t$2F45 ')or b('ИOI��s'),
act=function()if e and c.cash>=2 then
if k.spend(45)then o.tx(function()c.cash=c.cash-2;c.satiety=w(c.satiety+42,0,100);c.mood=w((c.mood or 60)+5,0,100)end)end
else
k.foodPlan=r(4,k.foodPlan);a.screen='week_plan'end
end}end
if(c.stress or 0)>=58 then
return{title=b('�Ы����Е �А�РЯЖЕ�ИЕ / �ЫГ�РА�ИЕ ('..(c.stress or 0)..'/100)'),body=b('�Nd*sP&L�C70 Y�BJDKwCse+H��KF @B�X��'),
btn=b('�uLW�N�'),act=a.go('nerves'),}end
return{title=b('�АМ�ЧУ��Т�ИЕ � ��РМЕ — М�Ж�� �ЕЙ�Т���АТЬ'),body=b('� ('..bY..', +'..bu..' )   � . �: Б =    · � =  · � = / · Б = .'),btn=nil,act=nil,}end
function k.balance(c)local F,ef,L=k.shelterInfo(c)local I=k.shiftEnergyCost()
if c.satiety<25 then L=aa(L*0.65)end
return L-I,ef,L,I
end
local function dJ()local c=a.person
a.header(b('���+�'))local g=a.Jobs and a.Jobs.current
local c4=(g and g.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local c6=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local bh=a.Events and a.Events.foodExtra()or 0
local c5=(k.foodPlan+bh)*7
local a_=0
for F,cy in ipairs(a.EduLaw and a.EduLaw.loans or{})do if cy.principal>0 then a_=a_+cy.weeklyPay end end
local a6=c4-c6-c5-a_
a.bold(16,76,b('ЗA+��&')..(a6>=0 and'+'or'')..a.dollars(a6),448,24)a.text(16,110,b(' ')..a.dollars(c4)..b(' · � ')..a.dollars(c6)..b(' ·  ')..a.dollars(c5)..(a_>0 and(b(' ·  ')..a.dollars(a_))or''),448,17)
local function cT(j,eJ,aC,aM,ev)a.bold(16,j,eJ,448,18)for X,bQ in ipairs(aC)do
local A=8+(X-1)*157
a.btn(A,j+26,150,60,bQ[2],function()ev(bQ[1])end)if bQ[1]==aM then a.box(A+3,j+29,144,54);a.ink(A+6,j+78,138,5)end
end
end
cT(146,b('�uJfQ'),{{'mentor',b('У')},{'normal',b('�')},{'hard',b('��GU')}},k.tempo,function(i)k.tempo=i;a.dirty=true end)
a.text(16,236,k.tempo=='mentor'and b('Y�uJD�KD�FM=C-10%')or k.tempo=='hard'and b(' +15%, � ')or b('�UCM=CBDMD'),448,17)
cT(268,b('�uSQ�(ye)'),{{2,b('� $')..(2+bh)},{4,b('� $')..(4+bh)},{7,b('� $')..(7+bh)}},k.foodPlan,function(i)k.foodPlan=i;a.dirty=true end)local cd,bY,L,I=k.balance(c)
a.line(14,368,466,368)a.bold(16,378,b('ХQKB@')..': '..(cd>=0 and b('')or b('')),448,20)local M=b('�: ')..bY..b(',  � +')..L..(I>0 and(b('F*pJ�')..I)or'')..'. '
if cd<0 then M=M..(L<=24 and b('�YMAYSC�rY [=.')or b('� .'))end
a.wrap(M,408,444,25,3)local bM=k.remainingDays
if bM>0 then
a.btn(8,490,464,58,b('��No�CO&')..bM,function()k.advanceTurn(bM)end)
end
a.btn(8,556,228,64,b('�'),function()k.advanceTurn(7)end)a.btn(244,556,228,64,b('М�'),function()a.confirm(b('�G�30 +^L?'),b('�dVC�EэZr��H��~�US��F�B�S�RU&[�F[F��F�OC*Jf�'),function()k.advanceTurn(30)end,b('�G���'))
end)a.bottom(a.go('deals'))end
local function dK()local p=k.lastReport;local c=a.person
if not p then a.screen='deals';return end
p.seen=true
a.header(b('И: ')..p.daysLived..b(' .'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local j=78
if p.stopReason then j=a.wrap(p.stopReason,j,444,28,4)+6;a.line(14,j,466,j);j=j+8
elseif p.note then j=a.wrap(p.note,j,444,26,2)+6 end
local a6=c.cash-(p.startCash or c.cash)a.bold(16,j,a.dollars(c.cash)..'  ('..(a6>=0 and'+'or'')..a.dollars(a6)..')',448,26)
j=j+38
local S={}if p.daysWorked>0 then S[#S+1]=b(': ')..p.daysWorked end
if p.earned>0 then S[#S+1]=b(' ')..a.dollars(p.earned)end
if(p.bizProfit or 0)~=0 then S[#S+1]=b('w� �E')..a.dollars(p.bizProfit)end
if p.foodSpent+p.transitSpent>0 then S[#S+1]=b('sABjA')..a.dollars(p.foodSpent+p.transitSpent)end
if p.rentAccrued>=1 then S[#S+1]=b('� ')..a.dollars(u(p.rentAccrued))end
if(p.family or 0)~=0 then S[#S+1]=b(' ')..(p.family>0 and'+'or'')..a.dollars(p.family)end
if(p.tax or 0)>0 then S[#S+1]=b(' ')..a.dollars(p.tax)end
if#S>0 then j=a.wrap(table.concat(S,' · '),j,444,25,3)+6 end
if p.craftId then
local y=s.craftLevel(c,p.craftId)-(p.startCraft or 0)if y>0 then a.text(16,j,s.craftName(p.craftId)..' +'..y..' ('..s.craftLevel(c,p.craftId)..'/100)',448,19);j=j+30 end
end
local function J(bL,aB,bb,bc)a.text(16,j,bL,130,20)a.box(150,j+4,180,16)local aj=w(u(176*aB/100),0,176)if aj>0 then a.ink(152,j+6,aj,12)end
local y=u(aB-(bb or aB))a.bold(340,j,u(aB)..(y~=0 and('  '..(y>0 and'+'or'')..y)or'')..(bc and'  !'or''),126,19)
j=j+32
end
j=j+4
J(b('З'),c.health,p.startHealth,c.health<35)J(b('Б'),c.energy,p.startEnergy,c.energy<25)J(b('�'),c.satiety,p.startSatiety,c.satiety<35)J(b('�'),c.stress or 0,p.startStress,(c.stress or 0)>=60)
if p.diary and j<420 then j=a.wrap(b('И +OT&')..p.diary,j+6,444,23,4)end
local a0=k.diagnose(c,p)if a0.btn and a0.act and c.alive then
j=a.wrap(a0.body,j+8,444,23,4)+8
a.btn(8,G(j,560),464,60,a0.btn,a0.act)elseif a.Facts and j<510 then a.line(14,j+14,466,j+14);a.wrap(a.Owner.news()or a.Alive.news()or b('А YVCB�? ')..a.Facts.line(),j+24,444,24,4)end
if k.remainingDays>0 and c.alive then
a.btn(8,640,464,58,b('Ж�MFDM�I+&')..k.remainingDays,function()k.advanceTurn(k.remainingDays)end)end
a.bottom(function()a.UI.resume()end,b('З'))
end
function k.pack()return table.concat({k.tempo,k.foodPlan,k.remainingDays},':')end
function k.reset()k.tempo,k.foodPlan,k.remainingDays,k.acc,k.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function k.unpack(V)
k.reset()if not V or V==''then return end
local b4,dX,es=V:match('^([^:]+):(%d+):(%d+)$')if b4 then k.tempo=b4;k.foodPlan=tonumber(dX)or 4;k.remainingDays=tonumber(es)or 0;a.weekTempo=b4 end
end
a.Week=k
o.reg('time_week',{advanceTurn=k.advanceTurn,
stepOneDay=k.stepOneDay,pack=k.pack,unpack=k.unpack,deal_cards=function(ai)ai[#ai+1]={b('���+�&� Bs'),a.go('week_plan')}if k.lastReport then ai[#ai+1]={b('��sO^S'),a.go('week_report')}end
end,screens={shift_event=dH,week_plan=dJ,week_report=dK,},})
end
do
local a=o.V
local aa,G,r,u,w=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,bD,ca,ab=a.L,a.esc,a.unesc,a.roll
local m,O,al,s=a.World,a.Civic,a.Know,a.Hero
local aW={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
{2,'work',1,'Дворник службы','Municipal janitor',0.60,1,2,0,10},{3,'work',1,'Ученик мастерской','Workshop apprentice',0.58,1,2,0,3},{4,'trade',1,'Подсобник лавки','Shop helper',0.65,1,2,15,9},{5,'work',2,'Мастер участка','Workshop artisan',0.98,1,3,25,3},
{6,'trade',2,'Старший продавец','Senior shop clerk',0.92,2,1,25,9},{7,'work',3,'Бригадир смены','Shift foreman',1.22,2,2,48,3},{8,'eng',2,'Техник производства','Plant technician',1.35,3,2,45,6},{9,'eng',3,'Главный инженер цеха','Chief engineer',1.95,4,1,70,6},
{10,'fin',2,'Счетовод конторы','Junior bookkeeper',1.20,2,1,28,11},{11,'fin',3,'Бухгалтер предприятия','Senior accountant',1.75,3,1,52,11},{12,'fin',4,'Главный экономист','Chief economist',2.55,4,1,76,11},{13,'med',2,'Фельдшер приёмного','Clinic paramedic',1.45,3,2,42,12},
{14,'med',3,'Лечащий врач','Attending doctor',2.35,4,1,68,12},{15,'med',4,'Главврач больницы','Chief physician',3.10,4,1,86,12},{16,'edu',2,'Школьный учитель','School teacher',1.38,3,1,40,13},{17,'edu',4,'Профессор кафедры','University professor',2.60,4,1,78,13},
{18,'law',3,'Помощник адвоката','Legal counsel',1.65,3,1,50,14},{19,'law',4,'Городской прокурор','City prosecutor',2.75,4,1,80,14},{20,'press',2,'Репортёр газеты','Newspaper reporter',1.25,2,1,30,15},{21,'gov',1,'Служащий городской управы','Town hall clerk',1.12,2,1,22,16},
{22,'gov',2,'Помощник чиновника','Official aide',1.50,3,1,44,16},{23,'gov',3,'Помощник мэра города','Deputy mayor aide',2.05,3,1,62,16},{24,'gov',4,'Глава гор. департамента','Department head',2.65,4,1,80,16},{25,'trd',1,'Ученик электрика',"Electrician's helper",0.68,1,2,5,17},
{26,'trd',2,'Электрик','Electrician',1.14,2,2,28,17},{27,'trd',3,'Инженер-энергетик','Power engineer',1.85,4,1,66,17},{28,'trd',1,'Подручный сантехника',"Plumber's mate",0.65,1,3,0,18},{29,'trd',2,'Сантехник','Plumber',1.10,1,2,26,18},{30,'trd',3,'Мастер водоканала','Waterworks foreman',1.50,2,2,52,18},
{31,'trd',1,'Извозчик','Cab driver',0.72,1,2,8,19},{32,'trd',2,'Водитель грузовика','Lorry driver',1.08,1,2,26,19},{33,'trd',2,'Водитель автобуса','Bus driver',1.02,2,1,28,19},{34,'trd',2,'Автомеханик','Car mechanic',1.15,2,2,30,6},{35,'trd',2,'Помощник машиниста','Fireman on a locomotive',1.12,2,3,28,6},
{36,'trd',3,'Машинист поезда','Engine driver',1.60,2,2,55,6},{37,'trd',1,'Пекарь','Baker',0.68,1,2,5,20},{38,'trd',2,'Повар','Cook',1.00,1,2,26,20},{39,'trd',3,'Шеф-повар','Head cook',1.48,2,2,56,20},{40,'trd',1,'Рабочий на стройке','Building labourer',0.70,1,3,0,21},
{41,'trd',2,'Каменщик','Bricklayer',1.08,1,3,26,21},{42,'trd',3,'Прораб','Site manager',1.52,3,1,52,21},{43,'trd',2,'Крановщик','Crane operator',1.28,2,1,36,21},{44,'trd',2,'Сварщик','Welder',1.26,2,3,34,3},{45,'trd',1,'Телефонист на станции','Telephone operator',0.76,2,1,12,17},
{46,'trd',2,'Радиомастер','Radio repairer',1.16,3,1,34,17},{47,'trd',2,'Телемастер','TV repairer',1.22,3,1,36,17},{48,'trd',2,'Киномеханик','Projectionist',0.96,2,1,24,23},{49,'trd',2,'Фотограф','Photographer',1.02,2,1,28,23},{50,'trd',1,'Парикмахер','Barber',0.74,1,2,8,10},
{51,'trd',1,'Почтальон','Postman',0.70,2,2,5,10},{52,'trd',2,'Пожарный','Firefighter',1.04,1,3,25,10},{53,'trd',2,'Постовой','Constable',1.10,1,2,24,24},{54,'trd',1,'Санитар','Orderly',0.66,1,2,0,12},{55,'trd',2,'Медицинская сестра, медбрат','Nurse',1.06,3,2,26,12},
{56,'trd',2,'Аптекарь','Pharmacist',1.32,3,1,40,12},{57,'trd',1,'Секретарь-машинист','Typist',0.82,2,1,14,11},{58,'trd',2,'Программист','Programmer',1.72,3,1,44,22},{59,'trd',2,'Системный администратор','System administrator',1.46,3,1,38,22},
{60,'trd',3,'Пилот','Pilot',2.30,3,1,64,6},{61,'trd',2,'Шахтёр','Miner',1.22,1,3,22,21},{62,'trd',1,'Рыбак артели','Fisherman',0.72,1,3,0,8},{63,'trd',1,'Лесоруб','Lumberjack',0.72,1,3,0,4},{64,'trd',3,'Архитектор','Architect',2.00,4,1,66,21},
{65,'trd',1,'Библиотекарь','Librarian',0.80,2,1,12,13},{66,'trd',1,'Охранник','Security guard',0.82,1,2,8,24},{67,'trd',3,'Следователь','Detective',1.72,3,1,54,24},{68,'trd',2,'Инструктор по стрельбе','Shooting instructor',1.24,1,1,36,24},{69,'trade',2,'Снабженец','Buyer for the plant',1.20,2,1,24,9},
{70,'mgr',3,'Начальник цеха','Workshop manager',1.78,3,1,54,6},{71,'mgr',4,'Управляющий производством','Production manager',2.55,4,1,78,6},{72,'trd',2,'Музыкант оркестра','Orchestra musician',1.05,1,1,26,25},{73,'trd',1,'Тапёр в кинотеатре','Cinema pianist',0.82,1,1,6,25},
{74,'trd',2,'Артист театра','Actor',1.10,2,1,34,25},{75,'trd',3,'Дирижёр','Conductor',1.90,4,1,64,25},{76,'trd',1,'Матрос','Sailor',0.84,1,3,0,26},{77,'trd',3,'Штурман','Navigator',1.75,3,1,56,26},{78,'trd',1,'Рабочий у геологов','Survey labourer',0.88,1,3,0,26},
{79,'trd',3,'Геолог','Geologist',1.78,3,2,54,26},{80,'trd',1,'Экскурсовод','Tour guide',0.86,2,1,14,13},{81,'trd',1,'Проводник поезда','Train attendant',0.86,1,2,6,10},{82,'trd',2,'Ветеринар','Vet',1.30,3,2,36,12},{83,'trd',3,'Агроном','Agronomist',1.50,3,1,48,8},
{84,'trd',1,'Портье гостиницы','Hotel porter',0.80,1,1,8,9},{85,'trd',2,'Таксист','Taxi driver',1.00,1,1,22,19},{86,'trd',2,'Тренер','Sports coach',1.10,2,2,30,24},{87,'trd',2,'Переводчик','Translator',1.38,3,1,44,13},{88,'trd',1,'Сапожник','Cobbler',0.74,1,2,4,1},
{89,'trd',2,'Портной на заказ','Tailor',1.08,1,1,28,2},{90,'trd',1,'Наборщик типографии','Typesetter',0.90,2,2,12,15},{91,'trd',2,'Диктор радио','Radio announcer',1.42,2,1,46,25},{92,'trd',1,'Смотритель маяка','Lighthouse keeper',0.90,1,1,10,26},
{93,'trd',2,'Краснодеревщик','Cabinetmaker',1.12,1,2,28,4},{94,'trd',1,'Гончар','Potter',0.72,1,2,2,5},{95,'trd',3,'Археолог','Archaeologist',1.55,4,2,58,26},{96,'trd',2,'Биржевой маклер','Stockbroker',1.60,3,1,46,11},{97,'trd',3,'Аналитик рынка','Market analyst',2.05,4,1,62,11},
{98,'trd',1,'Кассир банка','Bank teller',0.88,2,1,14,11},{99,'trd',2,'Страховой агент','Insurance agent',1.12,2,1,26,9},{100,'trd',2,'Агент по недвижимости','Estate agent',1.25,2,1,30,9},{101,'trd',2,'Рекламный агент','Advertising agent',1.30,2,1,34,15},
{102,'trd',2,'Художник-оформитель','Designer',1.28,2,1,34,23},{103,'trd',2,'Кадровик','Personnel officer',1.18,3,1,32,11},{104,'trd',3,'Аудитор','Auditor',1.95,4,1,60,11},{105,'trd',4,'Директор компании','Company director',3.10,4,1,80,11},{106,'trd',1,'Официант','Waiter',0.74,1,2,4,9},
{107,'trd',1,'Бариста','Barista',0.84,1,1,10,20},{108,'trd',2,'Кондитер','Confectioner',1.10,1,1,28,20},{109,'trd',3,'Шеф-повар','Head chef',1.85,2,2,60,20},{110,'trd',1,'Курьер','Courier',0.80,1,2,0,19},{111,'trd',2,'Логист','Dispatcher',1.34,3,1,36,19},
{112,'trd',1,'Оператор на телефоне','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'Разработчик приложений','App developer',2.20,3,1,60,22},{114,'law',3,'Адвокат','Barrister',2.15,4,1,60,14},{115,'law',4,'Судья','Judge',2.95,4,1,82,14},{116,'mil',1,'Рядовой','Private',0.78,1,3,0,24},
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local dc={{72,0,2100,2,{'ГjW^��'},2},{73,1908,1931,2,{'�'},2},{74,0,2100,3,{'ГjW^Q'},2},{75,0,2100,3,{'ГjW^Q'},2},
{76,0,2100,1,{'�GXDw'},1,'water'},{77,0,2100,2,{'�GXDw'},1,'water'},{78,1830,2100,1,{'Г[�T~'},1,'ore'},{79,1830,2100,1,{'Г[�T~'},2,'ore'},
{80,1860,2100,3,{'Э�UC�G'},2},{81,1840,2100,1,{'ЖP�Y~j'},1,'station'},{82,1850,2100,1,{'�VNY�^'},2,'farm'},{83,1880,2100,1,{'� '},2,'farm'},{84,0,2100,2,{'ГDO�A��i��'},1},{85,1907,2100,2,{'Т�Z�^'},1},{86,1900,2100,2,{'� '},1},{87,0,2100,3,{'Б�E�X='},2},
{88,0,2100,1,{'�LY~T'},1},{89,0,2100,2,{'А'},1},{90,0,1985,2,{'Тф'},1},{91,1924,2100,2,{'Р�'},2},{92,0,1990,1,{'М'},1,'water'},{93,0,2100,2,{'МPY~�DNT'},1},{94,0,2100,1,{'Г��^w'},1},{95,1870,2100,2,{'М^�UD'},2,'ore'},
{96,1860,2100,3,{'Бo~WZJ'},2},{97,1925,2100,3,{'Бo~WZJ'},2},{98,1840,2100,2,{'Б'},2},{99,1870,2100,2,{'�J=C���w'},2},{100,1890,2100,2,{'Б�E+�D'},2},{101,1905,2100,3,{'Р�UC�G'},2},{102,1920,2100,3,{'� ф'},2},{103,1930,2100,2,{'Б-�'},2},
{104,1900,2100,3,{'АS�T~MQ'},2},{105,1900,2100,3,{'А�NUC���w'},2},{106,0,2100,2,{'Р�J��ЦeJ��'},1},{107,1985,2100,2,{'�ф'},1},{108,0,2100,2,{'�'},1},{109,1880,2100,3,{'Р�J��ЦeJ��'},1},{110,1890,2100,2,{'��A���'},1},{111,1950,2100,2,{'ТJLY~WZJ'},2},
{112,1988,2100,2,{'ТPф�^�e'},2},{113,2008,2100,3,{'� '},2},{114,0,2100,2,{'�[�~wQ='},2},{115,0,2100,2,{'ГjW^'},2},{116,0,2100,1,{'Г'},1},{117,0,2100,1,{'Г'},1},{118,0,2100,2,{'Г'},2},{119,0,2100,2,{'Ш '},2},{120,0,2100,3,{'Ш '},2},
{69,0,2100,1,{'�X j�'},2,'plant'},{70,0,2100,1,{'�X j�'},2,'plant'},{71,0,2100,2,{'�X j�'},2,'plant'},{25,1892,2100,2,{'Гj�CэGV'},1},{26,1892,2100,1,{'Гj�CэGV'},1},{27,1905,2100,2,{'Э�'},2},
{28,1880,2100,2,{'�'},1},{29,1880,2100,1,{'�'},1},{30,1890,2100,2,{'�'},1},{31,0,1938,1,{'Иw�^w'},1},{32,1912,2100,1,{'А'},1},{33,1914,2100,2,{'А '},1},{34,1912,2100,1,{'ГJ B�DNT'},1},
{35,1840,1975,1,{'ЖP�Y~j'},1,'station'},{36,1840,2100,1,{'ЖP�Y~j'},1,'station'},{37,0,2100,1,{'Б'},1},{38,0,2100,1,{'�'},1},{39,0,2100,3,{'Р�J��ЦeJ��'},1},
{40,0,2100,1,{'�GSPY~P'},1},{41,0,2100,1,{'�GSPY~P'},1},{42,0,2100,2,{'�GSP�^�D'},2},{43,1950,2100,3,{'�GSP�^�D'},1},{64,0,2100,3,{'�GUC�G'},2},
{44,1920,2100,2,{'М'},1},{45,1895,1985,2,{'ТPфY~��'},2},{46,1926,1990,1,{'��DNT'},2},{47,1956,2100,2,{'Т'},2},{48,1908,2100,2,{'�'},1},{49,1865,2100,2,{'Ф'},2},{50,0,2100,1,{'�i�NT'},1},{51,1800,2100,1,{'�'},1,10},
{52,1850,2100,2,{'�Y~�D'},1,11},{53,1850,2100,1,{'У�DuL��'},2,4},{54,0,2100,1,{'Б�'},1,3},{55,1860,2100,1,{'Б�'},2,3},{56,0,2100,2,{'А'},2},{57,1890,2100,2,{'�'},2},{58,1965,2100,3,{'��SP�^�e'},2},{59,1992,2100,2,{'У '},2},{60,1925,2100,2,{'Аэ'},2,'air'},
{61,0,2100,1,{'Ш'},1,'ore'},{62,0,2100,1,{'Р� '},1,'water'},{63,0,2100,1,{'Л'},1,'wood'},{65,0,2100,2,{'Б'},2},{66,0,2100,1,{'�'},1},{67,1870,2100,2,{'УJOCL��'},2,4},{68,1900,2100,2,{'�eUC@�'},2},
}local function eL(f,J)if not J then return true end
if J=='plant'then return(f.now or 0)>0 end
if type(J)=='number'then return f.services and f.services[J]and f.services[J].open>0 end
if J=='station'then return f.station end
if J=='air'then return f.air end
for F,t in ipairs(f.cells)do
if J=='ore'and m.oreAt(t)or J=='wood'and m.B(t)==1 or J=='farm'and(m.farmAt(t)or f.class==1)then return true end
for y=1,6 do
local P=m.near(t,y)if P and(J=='farm'and m.farmAt(P)or J=='ore'and m.oreAt(P)or J=='water'and m.W(P)~=nil or J=='wood'and m.B(P)==1 and m.W(P)==nil)then return true end
end
end
return false
end
local db={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local h={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function h.role(aA)return aW[aA]or aW[1]end
function h.craftForCityPlant(f)return db[f and f.items and f.items[1]or 1]or 3 end
function h.grade(D)return(D<=1 and D or 1+(D-1)*0.5)*0.85 end
function h.effectivePay(c,dk,bf)local cf=s.craftWageBonusPct(c,bf)return u(dk*(1.0+cf/100.0)),cf
end
function h.tierLabel(b2)if b2>=4 then return b('РWXSPI(4/4)')
elseif b2==3 then return b('��^�MD (3/4)')elseif b2==2 then return b('�� (2/4)')else return b('� (1/4)')end
end
function h.listVacancies(e,ch,cL)local f=m.Cities()[e]
if not f or f.ghost then return{}end
local ce=O.meanWeeklyWage(f)if not ce then return{}end
local c=a.person
local _=O.econState and O.econState(f)or{id='stable',mult=1.0,ratio=0.85}local ez=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(_.mult or 1.0)
local c3=aa((a.elapsed or 0)/7)local au={}local dE=a.Items and r(3,u((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local dU=math.ceil((14+dE+(#f.cells>2 and 5 or 0))*1.1)local function E(cS,dS,dx,dy,aL)
if ch and ch~=aL then return end
local p=aW[cS]if p[3]>1 and a.Days and a.Days.shut(e)then return end
local bf=dx or p[10]local cM=r(dU+(p[3]-1)*4,u(ce*h.grade(p[6])*ez))local eP,dh=h.effectivePay(c,cM,bf)
au[#au+1]={cid=e,roleId=cS,craftId=bf,tier=p[3],cat=aL,title=dy or b(p[4],p[5]),employer=dS,basePay=cM,weeklyPay=eP,bonusPct=dh,reqEdu=p[7],load=p[8],thresh=p[9]}end
if f.class==1 or m.farmAt(f.cells[1])then E(1,b('М�UCDw'),8,nil,1)end
if m.B(f.cells[1])==3 or f.class>=2 then
E(3,b('�eY~�DNT'),1,b('�-'),1)end
if f.services and f.services[18]and f.services[18].open>0 then E(2,b('ГjT~��'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local F,cY=O.shopProfile(f,1)E(4,cY,9,nil,1)if f.class>=2 then E(6,cY,9,nil,1)end
end
if f.now>0 then
local aZ=h.craftForCityPlant(f)local aD=m.product(f,1)..' №1'E(3,aD,aZ,s.craftName(aZ)..b(' ()'),1)
E(5,aD,aZ,s.craftName(aZ),1)if f.now>=2 then E(7,aD,aZ,nil,1)end
end
if f.class>=2 or f.now>0 then
E(10,b('Т�=~WZJ'),11,nil,2)E(20,b('Рs�R�OT'),15,nil,2)end
if f.now>0 then
local aD=m.product(f,1)..' №1'
E(11,aD,11,nil,2)if f.now>=2 then E(8,aD,6,nil,2);E(9,aD,6,nil,2)end
if f.class>=3 then E(12,b('ГjW^'),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
E(13,b('ГjT~[O�'),12,nil,2)
E(14,b('ГjT~[O�'),12,nil,2)if f.class>=3 then E(15,b('ГjT~[O�'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
E(16,b('ГjT~W�'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
E(17,b('УO�SV'),13,nil,2)end
if f.class>=2 then
E(18,b('�Y~MQ'),14,nil,2)if f.class>=3 then E(19,b('�G�JAj�'),14,nil,2)end
end
E(21,b('РQABJo'),16,nil,3)if f.class>=2 then
E(22,b('АJKJ�'),16,nil,3)E(23,b('�i�Y~эJ'),16,nil,3)end
if f.class>=3 then
E(24,b('МDJKj�'),16,nil,3)
end
local ed=aa((a.elapsed or 0)/28)for D,ap in ipairs(dc)do
if a.year>=ap[2]and a.year<=ap[3]and f.class>=ap[4]and eL(f,ap[7])and(cL or ab(e*29+ap[1],ed+61,100)<=(f.class>=3 and 50 or 42))then
E(ap[1],b(ap[5][1],ap[5][2]),nil,nil,ap[6])end
end
if cL or _.id=='boom'then return au end
local N={}local eo=u((_.ratio or 0.8)*100)for d6,i in ipairs(au)do
local bm=ab(e*43+i.roleId*7+d6,c3+301,100)if bm<=eo then N[#N+1]=i end
end
if#N==0 and#au>0 and(f.now or 0)>0 then
N[1]=au[(c3%#au)+1]
end
return N
end
function h.findRegionalLeads(ax,er)local ag={}local bI,d5=m.xy(a.hero)for e,t in ipairs(m.Cities())do
if e~=ax and not t.ghost then
local _=O.econState and O.econState(t)or{id='stable',tag=''}if _.id~='decline'then
local ad=h.listVacancies(e,er,false)if#ad==0 then ad=h.listVacancies(e,nil,false)end
if#ad>0 then
local bg={}for F,i in ipairs(ad)do
if not a.person or(a.person.edu or 1)>=(i.reqEdu or 1)then bg[#bg+1]=i end
end
local bT=#bg>0 and bg or ad
table.sort(bT,function(x,am)return x.weeklyPay>am.weeklyPay end)local v=bT[((e-1)%G(3,#bT))+1]local dz,dA=m.xy(t.cells[1])local ck=r(5,(math.abs(bI-dz)+math.abs(d5-dA))*5)local I=m.routeCost(t.cells[1])or(ck*3)local d3=(t.services and t.services[2]and t.services[2].open>0)and true or false
local eI=_.id=='boom'and 220 or _.id=='stable'and 120 or 40
ag[#ag+1]={cid=e,city=t,hex=t.cells[1],distKm=ck,econId=_.id,econTag=_.tag,count=#ad,sample=v,hasUni=d3,score=eI+v.weeklyPay-aa(I*0.8),}end
end
end
end
table.sort(ag,function(x,am)return x.score>am.score end)return ag
end
function h.findPromotion()local g=h.current;local c=a.person
if not g or not c or(g.weeksWorked or 0)<2 then return nil end
local de=h.listVacancies(g.cid,nil,true)local v=nil
for F,i in ipairs(de)do
if i.craftId==g.craftId and(h.role(i.roleId)[2]=='mil')==(h.role(g.roleId)[2]=='mil')and(i.tier or 1)>(g.tier or 1)and i.weeklyPay>g.weeklyPay then
local z=h.evaluate(c,i)if z and(not v or i.weeklyPay>v.weeklyPay)then v=i end
end
end
return v
end
function h.evaluate(c,q)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,b('Мэ h��Jf�EY.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,b('�dL DJ.')end
if(c.health or 90)<o.cfg.healthHeavyLock and q.load==3 then
return false,0,b('�T&jCOC30 ~�Ez�')end
if a.Maim then local bc=a.Maim.unfit(c,q.roleId,q.craftId,q.load);if bc then return false,0,b('�: ')..bc..'.'end end
if(c.mil or 0)>=q.roleId and q.roleId>=116 then return true,99,b('�RJ�O��DG!')end
if(c.edu or 1)<q.reqEdu then
local eh=q.reqEdu==4 and b('�e ]O�SVA(4/4)')
or q.reqEdu==3 and b('�e Ws/@�C(3/4)')or b('�e W�^Q�K(2/4)')return false,0,b('�: ')..eh
end
local J=q.tier==4 and 208 or q.tier==3 and q.reqEdu>=3 and 78 or q.tier==3 and 40 or 0
local cX=(c.weeksExp or 0)+r(0,s.age(c)-22)*26
if cX<J then
return false,0,b('�T&�e �F�� +�&')..(J-cX)end
local dw=s.craftLevel(c,q.craftId or 3)local d7=s.brainy(q.craftId)and((c.stats and c.stats[4]or 5)*2)or(q.load or 1)>=3 and(c.stats and c.stats[1]or 5)or(c.stats and c.stats[3]or 5)
local eB=G(35,u(r(c.skills and c.skills.work or 5,dw)*0.5)+d7)local cn=G(25,(c.weeksExp or 0)*3)local dN=G(15,((c.edu or 1)-1)*5)local br=(c.hasRec and 15 or 0)if c.vet and c.vet.w==1 and(q.craftId==24 or q.craftId==16)then br=br+8 end
local dn=w((c.stats and c.stats[5]or 5)*2-4,0,16)+w(aa(a.Odds.fame(q.cid)/10),-8,6)
local eH=ab(q.cid*31+q.roleId,(a.elapsed or 0)+500,8)-4
if s.trait(c,'record')and(q.craftId==14 or q.craftId==16 or q.craftId==24 and q.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,b('�T&q�D� �AhNKBX.')
end
local bW=q.craftId==9 or s.brainy(q.craftId)local c_=(bW and a.Items and a.Items.hasItem(4))and 6 or 0
local an=a.Goods and G(4,a.Goods.bonus('job'))or 0
if bW and(c.weeksExp or 0)<26 then
if s.trait(c,'scar')then an=an-5 end
if s.trait(c,'deaf')and not(a.Items and a.Items.hasItem(16))then an=an-6 end
if s.trait(c,'record')then an=an-8 end
elseif s.trait(c,'record')and(c.weeksExp or 0)<26 then an=an-4 end
local bt=eB+cn+dN+br+dn+eH+c_+an
if q.thresh>0 and bt<q.thresh then
local b3=br==0 and b('����We��')or cn<12 and b('��e �')or b('��e Y�')
if bW and c_==0 then b3=b3..b(' @B�=^WD�')end
return false,bt,b('� : ')..bt..b('   ')..q.thresh..'. '..b3..'.'end
return true,bt,b('�iK*[UD!')
end
function h.begin(c,e,ek)if a.noJob or h.current or a.rollHero(100)>ek then return false end
local v,b6
for F,q in ipairs(h.listVacancies(e,nil,true))do
if q.tier<=3 and h.evaluate(c,q)then
local P=s.craftLevel(c,q.craftId or 3)*2+(c.lastCraft==q.craftId and 30 or 0)+q.tier*4+a.rollHero(22)-(c.familyTier==3 and(c.edu or 1)>=2 and(q.load or 1)>=2 and 45 or 0)
if not b6 or P>b6 then v,b6=q,P end
end
end
if not v then return false end
local P=4+a.rollHero(w((s.age(c)-17)*12,6,180))h.current={cid=v.cid,roleId=v.roleId,craftId=v.craftId or 3,posTitle=v.title,tier=v.tier or 1,employer=v.employer,basePay=v.basePay or v.weeklyPay,
weeklyPay=v.weeklyPay,hireDay=(a.elapsed or 0)-P*7,shiftsDone=0,weeksWorked=P,load=v.load,leaveUntil=0,idle=0,raises=0}c.job,c.jobTitle=v.roleId,v.title..' · '..v.employer
if P>=26 then c.hasRec=true end
al.record(e,'jobs',v.title..' $'..v.weeklyPay..b('/'),v.employer,true)
a.log(b('Р'),b('�C�&')..v.title..' ('..v.employer..', $'..v.weeklyPay..b('/).'))return true
end
function h.apply(q)local c=a.person
local z,F,M=h.evaluate(c,q)if not z then return false,M end
return o.tx(function()local ey=h.current and h.current.lastShiftDay
if h.current then h.quit(h.current.cid==q.cid and h.current.employer==q.employer)end
h.current={lastShiftDay=ey,cid=q.cid,roleId=q.roleId,craftId=q.craftId or 3,
posTitle=q.title,tier=q.tier or 1,employer=q.employer,basePay=q.basePay or q.weeklyPay,weeklyPay=q.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=q.load,leaveUntil=0,idle=0,raises=0,}c.job=q.roleId
c.jobTitle=q.title..' · '..q.employer
al.record(q.cid,'jobs',q.title..' $'..q.weeklyPay..b('/'),q.employer,true)a.lastMsg=b('�d��&')..q.title..' ($'..q.weeklyPay..b('/)')if a.log then a.log(b('Р'),b('У  : '..q.title..' ('..q.employer..', $'..q.weeklyPay..'/).'))end
return true
end),M
end
function h.quit(eu)local g=h.current;local c=a.person
if not g or not c then return 0 end
if not eu and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local cm=u(g.weeklyPay*G(5,g.shiftsDone or 0)/5)c.cash=c.cash+cm
h.current=nil
c.job=nil;c.jobTitle=nil
h.pendingEvent=nil
a.dirty=true
return cm
end
function h.guardLeaveTown(C,cK)local g=h.current
local aN=C and m.S(C)or nil
if not g or aN==g.cid or(a.elapsed or 0)<(g.leaveUntil or 0)then
return cK()end
h.leaveCallback=cK
h.leaveDestName=m.shortPlace(C)a.err=nil
a.screen='job_leave'return false
end
local function dF()local g=h.current;local c=a.person
if not g or not h.leaveCallback then a.screen='map';return end
local dM=u(g.weeklyPay*G(5,g.shiftsDone or 0)/5)a.header(b('�fANKyj!'))a.card(8,72,464,128)a.bold(16,82,(g.posTitle or b('�'))..' ('..g.employer..')',444,19)a.wrap(b('�     э  ($'..g.weeklyPay..'/). �       '..h.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,b('У,  � (+$'..dM..')  '),function()
local bB=h.leaveCallback;h.leaveCallback=nil
a.screen='map'o.tx(function()h.quit()end)bB()end)local cg=(g.weeksWorked or 0)>=1 or(g.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,cg and b('��Ifu� Qd*7 +^BQ')
or b('�u— L�C�w^LU^+�'),function()if not cg then a.err=b('�JfCf~d1 +�� ~fT');return end
local bB=h.leaveCallback;h.leaveCallback=nil
a.screen='map'o.tx(function()g.leaveUntil=(a.elapsed or 0)+7 end)bB()end)a.btn(8,384,464,64,b('�DQ��jC(fOIL��)'),function()h.leaveCallback=nil;a.screen='place'end)end
function h.workShift(b1)
local g=h.current;local c=a.person
if not g or not c then return 0,false end
if g.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(g.leaveUntil or 0)and m.S(a.hero)~=g.cid then
return 0,nil
end
local f=m.Cities()[g.cid]if not f or f.ghost or m.S(a.hero)~=g.cid then
h.quit()return 0,b('У[e A+r(dh���Iyj Jf)')end
g.lastShiftDay=a.elapsed
if((c.chronic or 0)>0 or s.trait(c,'lungs'))and g.load==3 and a.rollHero(100)<=10 then
c.illness=r(c.illness or 0,1)return 0,b('�iD T~KBy�C— *NoY!')end
local aO=(g.load==1 and 3 or g.load==2 and 5 or 7)+(b1=='hard'and 2 or 0)local bv=aO*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(g)or 0)
if s.trait(c,'lame')and g.load>=2 then bv=bv+6 end
if c.energy-bv<o.cfg.energyStop then
return 0,b('�@UCD�OC— *�U*~f!')end
c.energy=r(0,c.energy-bv)c.stress=w((c.stress or 0)+(b1=='hard'and 12 or 6)+((g.tier or 1)>=3 and 2 or 0),0,100)
local d_=(c.stress or 0)>=o.cfg.burnoutStress and 0.5 or(b1=='mentor'and 1.5 or 1.0)local be=g.craftId or 3
local eK=a.Items and((be<=7 and a.Items.hasItem(5))or(be==6 and a.Items.hasItem(6)))and 1 or 0
local cA=s.craftLevel(c,be)local L=r(1,u(2*d_))+eK
if cA>=40 and a.rollHero(100)>(cA>=70 and 30 or 55)then L=0 end
s.gainCraft(c,be,L)g.weeklyPay=h.effectivePay(c,g.basePay or g.weeklyPay,g.craftId or 3)g.shiftsDone=(g.shiftsDone or 0)+1
if(g.craftId==15 or g.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(g.cid,g.roleId==23 and 2 or 1)end
a.hour=G(22,(a.hour or 8)+8)local cD=a.elapsed or 0
if a.weekday()==3 and not h.pendingEvent and(cD-(h.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
h.lastEventDay=cD
local bi=r(5,u(g.weeklyPay*0.16))
local bn=r(2,u(bi*0.5))local aP=(((h.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
h.lastEventIdx=aP
if aP==1 then
h.pendingEvent={title=b('�G�^pT *�D'),desc=b('� �  ('..g.employer..'). �  �    (+$'..bi..'),    �  .'),opts={{b('�  (+$'..bi..', -'..(aO*2)..' , +7 .)'),function()
o.tx(function()c.cash=c.cash+bi;c.energy=r(0,c.energy-aO*2);a.hour=20
c.stress=w((c.stress or 0)+7,0,100);c.hasRec=true;h.pendingEvent=nil
end)end},{b('� 1  (+$'..bn..',   �)'),function()
o.tx(function()c.cash=c.cash+bn;c.energy=r(0,c.energy-aO)c.stress=w((c.stress or 0)+3,0,100);h.pendingEvent=nil
end)end},{b('�TQ�BB=�'),function()o.tx(function()h.pendingEvent=nil end)
end},}}elseif aP==2 then
h.pendingEvent={title=b('�OC��J'),desc=b('� '..g.employer..'   . Е    —  ,      .'),
opts={{b('� ф (+4  , �, +5 .)'),function()o.tx(function()s.gainCraft(c,g.craftId or 3,4);c.hasRec=true
c.stress=w((c.stress or 0)+5,0,100);h.pendingEvent=nil
end)
end},{b('�   (+2  )'),function()o.tx(function()s.gainCraft(c,g.craftId or 3,2);h.pendingEvent=nil end)end},{b('�OQ�ZEw^U�'),function()o.tx(function()h.pendingEvent=nil end)
end},}}elseif aP==3 then
local bE=r(4,u(g.weeklyPay*0.12))h.pendingEvent={title=b('БJ�B/ ��yf�'),desc=b('�    . Е  —  ф �   $'..bE..';    —  .'),opts={{b('И  (-14 , +3  ,  +$'..bn..')'),function()
o.tx(function()c.energy=r(0,c.energy-14);c.cash=c.cash+bn
s.gainCraft(c,g.craftId or 3,3);h.pendingEvent=nil
end)end},{b('�   � (+4 .)'),function()o.tx(function()c.stress=w((c.stress or 0)+4,0,100);h.pendingEvent=nil end)
end},{b('А � (  -$'..bE..')'),function()o.tx(function()if a.rollHero(100)<=55 then c.cash=r(0,c.cash-bE)end
h.pendingEvent=nil
end)end},}}elseif aP>=5 then
local function T(f)
return function()o.tx(function()c.cash=r(0,c.cash+(f.cash or 0));c.energy=w(c.energy+(f.en or 0),0,100)c.stress=w((c.stress or 0)+(f.st or 0),0,100);c.mood=w((c.mood or 60)+(f.mood or 0),0,100)c.health=w(c.health+(f.hp or 0),1,100)if f.skill then s.gainCraft(c,g.craftId or 3,f.skill)end
if f.rec then c.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(g.cid,f.fame)end
if f.trust then for F,t in ipairs(al.contacts)do if t.cid==g.cid then t.trust=w((t.trust or 20)+f.trust,0,100)end end end
h.pendingEvent=nil
end)end
end
local d4=g.load>=2
local c9={[5]={b('�N�M='),b('�A�F�DN �K LNVHЛ�B�J��Bu�.'),{b('И   (+6 , +6 )'),T{st=6,trust=6,cash=3}},
{b('�  �  (+$4)'),T{cash=4,trust=-3}},{b('�  (+3 )'),T{st=3}}},[6]={d4 and b('�OuLJO�')or b('�[�A��'),b('ЧP=u�]h��JfQH�eR� J�YEp�.'),
{b('���Aw (-16 @F�We��)'),T{en=-16,rec=true,trust=5}},{b('�    (-6 , +4 )'),T{en=-6,trust=4}},{b('�P�ZEw� (-4 =N)'),T{trust=-4}}},
[7]={b('�G�� J�'),b('ИZ Jo�ELT *�H�MOufiK*o.'),{b('�  (+6 , +8 )'),T{fame=6,st=8}},
{b('�  (+2 )'),T{st=2}},{b('�  (+$5, -3 )'),T{cash=5,trust=-3}}},[8]={b('�JO�W'),b('��X~f��K�@H��o��E$3FpAJ��Q.'),
{b('�DQ�EW�A(-$3F-10 @F-12 N�)'),T{cash=-3,en=-10,st=-12,mood=8,trust=5}},{b('��I*�q(-$3F-5 N�)'),T{cash=-3,st=-5,trust=2}},
{b('�   (+6 )'),T{en=6,trust=-1}}},[9]={b('�=^�UFU�CJ@'),b('�i�BU�FBO�hYVFTuq+^JfQHИDz�~Z�.'),
{b('Р  (-12 , +5 )'),T{en=-12,skill=5}},{b('У  (-5 , +2 )'),T{en=-5,skill=2,trust=2}},{b('�f�L-�G'),T{}}},
}local a1=c9[aP]h.pendingEvent={title=a1[1],desc=a1[2],opts={a1[3],a1[4],a1[5]}}else
h.pendingEvent={title=b('��sOC*Jf'),desc=b('� ,   �  �'..g.employer..'�. �ф � ,     ��!'),opts={{b('� � (-12 ,   +$3/!)'),function()o.tx(function()c.energy=r(0,c.energy-12)
if(g.raises or 0)<3 then g.basePay=(g.basePay or g.weeklyPay)+3;g.raises=(g.raises or 0)+1 end
g.weeklyPay=h.effectivePay(c,g.basePay,g.craftId or 3)a.log(b('�'),b('Р� ! � : $'..g.weeklyPay..'/.'))
h.pendingEvent=nil
end)end},{b('�   (+  )'),function()o.tx(function()c.mood=w((c.mood or 60)+8,0,100)for F,t in ipairs(al.contacts)do if t.cid==g.cid then t.trust=w((t.trust or 20)+6,0,100)end end
h.pendingEvent=nil
end)end},{b('�C�=Q�(NI@)'),function()o.tx(function()h.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function h.closePayWeek(l)local g=h.current;local c=a.person
if not g or not c then return 0 end
local ee=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bC=g.shiftsDone or 0
local U=u(g.weeklyPay*G(6,bC)/5*ee)if U>0 and a.EduLaw and a.EduLaw.garnish then U=U-a.EduLaw.garnish(U)end
U=r(0,U-(g.owed or 0));g.owed=nil
c.cash=c.cash+U
g.shiftsDone=0
if bC==0 then
if(a.elapsed or 0)-(g.hireDay or 0)>=6 and(a.elapsed or 0)>(g.leaveUntil or 0)then
g.idle=(g.idle or 0)+1
if g.idle>=2 then
a.log(b('Р'),b('У  : '..g.employer..'.'))
if l then l.stopReason=b('�q[@&C+�B� sU^e.')end
h.quit()end
end
return U
end
g.idle=0
if bC<3 then return U end
g.weeksWorked=(g.weeksWorked or 0)+1
c.weeksExp=(c.weeksExp or 0)+1
if g.weeksWorked%4==0 then c.hasRec=true end
if c.stats then
local D=g.load==3 and 1 or g.load==2 and 2 or((g.craftId or 0)==16 or(g.craftId or 0)==15)and 5 or s.brainy(g.craftId)and 4 or 3
local aM=c.stats[D]or 5
a.Odds.xp(3);a.Odds.grow(D,aM<5 and 16 or aM<7 and 8 or 4)end
if g.weeksWorked==4 then
al.addContact(b('��Ou')..O.mayor({originId=g.cid+3}),g.employer,g.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(g,l)end
return U
end
local function dG()local e=m.S(a.hero);local f=m.city(a.hero);local c=a.person
if not e or not f then a.screen='place';return end
local _=O.econState and O.econState(f)or{id='stable',tag=b('�')}a.header(b('Р'),m.title(f)..' · '.._.tag)a.tabs({b('Р�'),b('�'),b('Р'),b('Г')})
local aL=a.filter or 1
if aL==4 then
a.bold(16,208,b('И  V&C�q�K�'),448,18)local ag=h.findRegionalLeads(e,nil)if#ag==0 then
a.wrap(b('� � j� �qE— U� z� Yj��ChfU.'),238,444,20)
else
local x,am=a.pager(716,G(#ag,15),5)for X=x,am do
local R=ag[X];local j=236+(X-x)*95
local eM=R.hasUni and b(' · �УЗ')or''a.card(8,j,464,88)a.bold(16,j+7,m.title(R.city)..' ['..R.econTag..'] · ~'..R.distKm..b(' ')..eM,322,17)
a.text(16,j+34,R.sample.title..' · $'..R.sample.weeklyPay..b('/'),322,16)a.text(16,j+58,R.sample.employer..b(' · : ')..R.count,322,16)a.btn(338,j+18,124,52,b('�  >'),function()a.sel=R.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if h.current then
local g=h.current
local dv=s.craftLevel(c,g.craftId or 3)local du=s.craftWageBonusPct(c,g.craftId or 3)local a8=h.findPromotion()a.card(8,204,464,88)a.bold(16,208,(g.posTitle or c.jobTitle or b('Р'))..' · '..h.tierLabel(g.tier or 1),320,16)
a.text(16,232,g.employer..' · $'..g.weeklyPay..' (+'..du..'%)',320,16)local bs,bH=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(g)and a.Hands.take
if bs then a.btn(8,296,bH and 228 or 464,46,a.Runs.cur and b('� ')or bs=='call'and b('�')or b('Р'),a.go('run'))end
if bH then a.btn(bs and 244 or 8,296,bs and 228 or 464,46,a.Hands.ready()and b('ТzUC�')or b('ТzUC�&L'),bH)end
a.text(16,256,s.craftName(g.craftId)..': '..dv..'/100 · '..b('� ')..g.shiftsDone..'/5',320,15)
if a8 then
a.btn(334,206,130,40,b('�'),function()a.confirm(b('�i�IL�O?'),a8.title..' · $'..a8.weeklyPay..b('/+H��qRq$')..g.weeklyPay..'.',function()local z,H=h.apply(a8);a.err=not z and H or nil
end,b('�'))end)end
a.btn(334,a8 and 248 or 226,130,40,b('У'),function()a.confirm(b('У?'),g.employer..'. '..b('�dLSCJ�KAfJf�CedB�V�I� M=.'),function()
o.tx(function()h.quit()end)end,b('У'))end)end
local ad=h.listVacancies(e,aL)local bZ=h.current and 350 or 204
local eq=aa((712-bZ)/80)local cq,ea=a.pager(716,#ad,eq)local em=a.pageMax
local dO={'Грамота','Школа','Колледж','ВУЗ'}
local dP={'Basic','School','College','Univ.'}for D=cq,ea do
local i=ad[D]if i then
local j=bZ+(D-cq)*80
a.card(8,j,464,74)local di=(i.bonusPct or 0)>0 and(' (+'..i.bonusPct..'%)')or''local dR=(a.ru and dO or dP)[i.reqEdu or 1]
a.bold(16,j+6,i.title..' · $'..i.weeklyPay..b('/')..di,322,17)local eb=i.load==3 and b('�')or i.load==2 and b(' ')or b('')a.text(16,j+29,i.employer..' · '..eb,322,16)a.text(16,j+50,b(': ')..dR..' · '..s.craftName(i.craftId),322,16)
a.btn(340,j+12,122,50,b('УDGS�'),function()local z,M=h.apply(i)a.err=not z and M or nil
end)end
end
if em>1 then
elseif#ad<=1 then
local Z=bZ+(#ad*80)+8
if#ad==0 then
a.wrap(b('� э       ф� ('.._.tag..'). �ъ      :'),Z,444,20)Z=Z+70
else
a.bold(16,Z,b('� VCK— [CoT^r�s:'),448,16)Z=Z+26
end
local ag=h.findRegionalLeads(e,aL)for X=1,G(2,#ag)do
local R=ag[X]if Z+76<=712 then
a.card(8,Z,464,72)a.bold(16,Z+6,m.title(R.city)..' ['..R.econTag..'] · ~'..R.distKm..b(' '),320,16)a.text(16,Z+34,R.sample.title..' · $'..R.sample.weeklyPay..b('/'),320,15)
a.btn(336,Z+11,126,50,b('Е >'),function()a.sel=R.hex;a.screen='trip'end)Z=Z+78
end
end
end
a.bottom(a.go('place'))end
function h.pack()local g=h.current
if not g then return''end
return table.concat({g.cid,g.roleId,bD(g.employer),g.weeklyPay,g.hireDay,g.shiftsDone,
g.weeksWorked,g.load,g.craftId or 3,g.basePay or g.weeklyPay,bD(g.posTitle or''),g.tier or 1,g.leaveUntil or 0},':')end
function h.unpack(V)h.current=nil;h.pendingEvent=nil;h.leaveCallback=nil
if not V or V==''then return end
local c={}for A in(V..':'):gmatch('([^:]*):')do c[#c+1]=A end
if#c>=8 and c[1]~=''then
local cP=tonumber(c[2])or 1
local p=aW[cP]or aW[1]local cI=(c[11]and c[11]~='')and ca(c[11])or b(p[4],p[5])h.current={cid=tonumber(c[1]),roleId=cP,employer=ca(c[3]),weeklyPay=tonumber(c[4]),hireDay=tonumber(c[5]),shiftsDone=tonumber(c[6]),
weeksWorked=tonumber(c[7]),load=tonumber(c[8]),craftId=tonumber(c[9])or p[10]or 3,basePay=tonumber(c[10])or tonumber(c[4]),posTitle=cI,tier=tonumber(c[12])or p[3]or 1,leaveUntil=tonumber(c[13])or 0,}if a.person then
a.person.job=h.current.roleId
a.person.jobTitle=cI..' · '..h.current.employer
end
end
end
a.Jobs=h
o.reg('jobs_career',{workShift=h.workShift,closePayWeek=h.closePayWeek,quit=h.quit,guardLeaveTown=h.guardLeaveTown,pack=h.pack,extra=function()local g=h.current or{}
return{ed=h.lastEventDay,ei=h.lastEventIdx,sd=g.lastShiftDay,idle=g.idle,raises=g.raises,ow=g.owed}end,setExtra=function(A)h.lastEventDay,h.lastEventIdx=A.ed or-30,A.ei or 0
if h.current then h.current.lastShiftDay,h.current.idle,h.current.raises=A.sd,A.idle or 0,A.raises or 0;h.current.owed=A.ow end
end,unpack=h.unpack,deal_cards=function(ai)if h.current then
ai[#ai+1]={(h.current.posTitle or b('Р'))..': $'..h.current.weeklyPay..b('/ (')..h.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dG,job_leave=dF},
})
end
do
local a=o.V
local aa,G,r,u,w=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,bD,ca,ab=a.L,a.esc,a.unesc,a.roll
local m,O,al,s,bx=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function cQ(az)local v=0
for y=1,6 do
local a5=m.near(az,y)local p=a5 and m.road(az,a5)if p then
local cN=type(p)=='number'and m.Roads()[p]or type(p)=='table'and p or nil
local cj=cN and(tonumber(cN[3])or 1)or 1
if cj>v then v=cj end
end
end
return v
end
local function bX(W,aG,C,ec)local dZ,eF=a.hero,a.elapsed*24+(a.hour or 8)local z,l=a.Week.travel(W,aG)if not z then return false end
a.hero,a.sel,a.center=C,C,C
if a.Items then a.Items.onHexEnter(C)end
n.syncHere()m.updateRoutes()local e=m.S(C)if e then al.onArrive(e);if bx then bx.swapActiveTown(e)end;a.screen='place'else a.screen='map'end
if l and l.stopReason then a.err=l.stopReason end
if a.Trip then a.Trip.met(W)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(W)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(ec,dZ,C,eF)end
return true
end
n.ride=bX
local function d8(az)if m.W(az)~=nil then return true end
for y=1,6 do
local a5=m.near(az,y)if a5 and m.W(a5)~=nil then return true end
end
return false
end
function n.syncHere()local d1=a.Items and a.Items.hasItem(8)or false
local cs=false
local cc=false
if n.activeVid>0 then
local i=n.getVehicle(n.activeVid)
if not i or i.hex~=a.hero then n.activeVid=0 end
end
for F,i in ipairs(n.vehicles)do
if i.hex==a.hero then
if n.activeVid==0 and i.cond>0 then n.activeVid=i.id end
if i.kind=='boat'and i.cond>0 then cs=true end
if i.id==n.activeVid and i.cond>0 then
if i.kind=='car'and(i.fuel or 0)>0 then cc=true end
end
end
end
a.boat=d1 or cs
a.car=cc
end
function n.getVehicle(aV)for F,i in ipairs(n.vehicles)do if i.id==aV then return i end end
return nil
end
function n.vehiclesAt(az)
local N={}for F,i in ipairs(n.vehicles)do if i.hex==az then N[#N+1]=i end end
return N
end
function n.cargoBonus()local i=n.getVehicle(n.activeVid)if not i or i.hex~=a.hero or i.cond<=0 then return 0,0 end
if n.spec and i.m then local ac=n.spec(i);return ac[11],ac[12]end
if i.kind=='car'then return 120,180 end
if i.kind=='cart'then return 60,90 end
if i.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(a4,aU)local e=m.S(a.hero);local f=m.city(a.hero);local c=a.person
if not e or not f or f.ghost or not c then return false,b('�')end
if a4=='car'then
if not aU and a.year<1930 then return false,b('АZMdf�o��q1930 .')end
if aU and a.year<1922 then return false,b('�XN� ���� V')end
if not aU and f.class<2 then return false,b('��e j z+')end
end
local bU=a4=='cart'and 38 or a4=='boat'and 46 or(aU and 145 or 320)if c.cash<bU then return false,b('� ')..a.dollars(bU)end
return o.tx(function()c.cash=c.cash-bU
local aV=1
for F,i in ipairs(n.vehicles)do aV=r(aV,i.id+1)end
n.vehicles[#n.vehicles+1]={id=aV,kind=a4,hex=a.hero,cond=aU and 5 or 9,fuel=a4=='car'and(aU and 8 or 20)or 0,}n.activeVid=aV
n.syncHere()return true
end)end
function n.refuelOrRepair(i)local c=a.person
if not i or not c then return false end
local aT=n.tank and n.tank(i)or 20
if i.kind=='car'and(i.fuel or 0)<aT then
if c.cash<5 then return false,b('���$5 *Z�w')end
return o.tx(function()c.cash=c.cash-5;i.fuel=aT;n.syncHere();return true end)end
if i.cond<9 then
local cu=a.Items and a.Items.hasItem(9)local I=cu and 0 or n.fixCost and n.fixCost(i)or 14
if c.cash<I then return false,b('��dp�DB@B$')..I end
return o.tx(function()if cu then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-I end
i.cond=G(10,i.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(C)return a.Way.start('ride',C)end
n.roadClass,n.shore=cQ,d8
function n.listTickets(ax,aq)
local ao,at=m.Cities()[ax],m.Cities()[aq]if not ao or not at or ao.ghost or at.ghost or ax==aq then return{}end
local eQ,eS=m.xy(ao.cells[1]);local eR,eT=m.xy(at.cells[1])local ar=r(1,math.abs(eQ-eR)+math.abs(eS-eT))local N={}if ao.roadNet and ao.roadNet==at.roadNet and ar<=45 then
local a9=ab(ax*13+aq,(a.elapsed or 0)+101,6)-1
local a3=r(2,u(ar*(a.year>=1955 and 0.45 or 0.75)))local bR=a3>10
local a2=r(3,u(ar*0.45))+(bR and 4 or 0)N[#N+1]={mode='bus',tag=bR and b('� ')or b('�'),
title=b('МjO^�'),fare=a2,hours=a3,overnight=bR,seats=a9,toCid=aq}end
if ao.railNet and ao.railNet==at.railNet then
local dY=not ao.station or not at.station
if dY then
N[#N+1]={mode='freight',tag=b('Гz=RVT'),
title=b('Ж/RV�(ZEZo�C��)'),fare=0,hours=0,seats=-1,toCid=aq}else
local a9=ab(ax*19+aq,(a.elapsed or 0)+202,8)local a3=r(1,u(ar*(a.year>=1955 and 0.28 or 0.40)))local a2=r(5,u(ar*0.70))
N[#N+1]={mode='rail',tag=b('БD�CE'),title=b('��^L�'),fare=a2,hours=a3,overnight=a3>12,seats=a9,toCid=aq}end
end
if a.year>=1938 and ao.class>=3 and at.class>=3 and ar>=10 then
local a9=ab(ax*29+aq,(a.elapsed or 0)+303,5)-1
local a2=r(18,u(ar*1.65))N[#N+1]={mode='air',tag=b('БD�C�'),title=b('А'),fare=a2,hours=r(1,u(ar*0.12)),overnight=false,seats=a9,toCid=aq
}end
return N
end
function n.buyTicket(B)local c=a.person
if not B or B.seats<=0 then return false,b('М� *�X~V')end
if c.cash<B.fare then return false,b('�CQ�+ *@V')end
return o.tx(function()
c.cash=c.cash-B.fare
local dm=ab(B.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if B.mode=='air'and dm<=10 then
c.cash=c.cash+B.fare
a.Week.travel(1)return false,b('Рqfe��-ALXd— eBA@�wJ�edLUD�!')end
local dC=m.Cities()[B.toCid]c.energy=r(0,c.energy-G(16,r(2,B.hours)))bX(B.hours,'ride',dC.cells[1],B.mode)return true
end)end
function n.checkHitchhike()
local cR=cQ(a.hero)if cR<=0 and not m.city(a.hero)then
return false,b('З�I+K��^jB~LZ.')end
if(a.hour or 8)>=21 then return false,b('�� *JCOWHЛCYBU�.')end
local cx=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cx then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local c=a.person
local dT=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local et=cR*10
local dp=((c.stats and c.stats[5]or 5)-5)*4
local dj=s.curVolume(c)>35 and-18 or 0
local dr=w(dT+et+dp+dj,5,85)local p=ab(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local z=p<=dr
local C=nil
if z then
local ay,aC=m.city(a.hero),{}for e,t in ipairs(m.Cities())do
if not t.ghost and e~=m.S(a.hero)and(not ay or ay.roadNet==t.roadNet)then
local b0=m.routeSteps(t.cells[1])if b0 and b0>=2 and b0<=10 then aC[#aC+1]=t.cells[1]end
end
end
for F,bm in ipairs(aC)do if bm==a.sel then C=bm end end
C=C or aC[ab(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),r(1,#aC))]if not C then z=false end
end
local M=z and(b('��U@�RXSPIE')..m.shortPlace(C))
or b('ЗAэZK�qO�h�U@�(��L���s��^�).')n.hitchKey=cx
n.hitchRes={ok=z,msg=M,destHex=C}return z,M,C
end
local function cr(C,bl)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(C,bl)else bl()end
end
local function dI()local c=a.person;local e=m.S(a.hero);local f=m.city(a.hero)n.syncHere()a.header(b('�'),m.shortPlace(a.hero))
a.tabs({b('�'),b('Т'),b('А')})if a.filter==1 then
local aN=m.S(a.sel)if not e then
a.wrap(b('�d�IZEyLPO.'),216,444,26)elseif not aN or aN==e then
a.bold(16,210,b('�A���f��:'),448,19)local aF={}for aA,t in ipairs(m.Cities())do
if aA~=e and not t.ghost then
local v
for F,B in ipairs(n.listTickets(e,aA))do if B.seats>=0 and(not v or B.fare<v.fare)then v=B end end
if v then aF[#aF+1]={t,v}end
end
end
table.sort(aF,function(A,j)return A[2].fare<j[2].fare end)if#aF==0 then a.wrap(b('��AO�EhXSH����L�Fw^JLKBjAW.'),248,444,26)end
local x,am=a.pager(716,#aF,7)for D=x,am do
local t,B=aF[D][1],aF[D][2]local j=242+(D-x)*67
a.card(8,j,464,62,function()a.sel=t.cells[1];a.page=1 end)a.bold(16,j+7,m.title(t),330,20)a.text(16,j+35,B.title..' · ~'..B.hours..b(' ')..' · '..m.title(m.Countries()[t.country]),340,16)
a.bold(366,j+18,b(' $')..B.fare,96,20,true)end
else
a.bold(16,212,b('� . ')..m.title(m.Cities()[aN]),290,21)a.btn(320,206,152,42,b('�zCj�'),function()a.sel=a.hero end)local cz=n.listTickets(e,aN)
if#cz==0 then
a.wrap(b('��E��O~V&эB�Ahpdj^@BPHМ����Iyz]j�'),262,444,26)end
for X,B in ipairs(cz)do
local j=258+(X-1)*96
a.card(8,j,464,88)a.bold(16,j+8,B.title,316,20)if B.seats<0 then
a.text(16,j+42,b('�� @V= V'),316,18)else
a.text(16,j+36,'$'..B.fare..' · '..b('  ')..B.hours..b(' ')..(B.overnight and b('FqU�')or''),316,18)
a.text(16,j+60,B.seats>0 and(b('wX� �&')..B.seats)or b('*�X~� V'),316,17)if B.seats>0 then
a.btn(334,j+16,128,56,b('�'),function()cr(m.Cities()[B.toCid].cells[1],function()local z,M=n.buyTicket(B)
if not z then a.err=M end
end)end)end
end
end
end
elseif a.filter==2 then
local ay=n.vehiclesAt(a.hero)local j=208
local x,am=a.pager(716,#ay,2)for X=x,am do
local i=ay[X]local aT=n.tank(i)a.card(8,j,464,162)a.bold(16,j+7,n.name(i)..(i.id==n.activeVid and b(' tsVC*+')or''),448,20)
a.text(16,j+33,b(' ')..i.cond..'/10'..(i.kind=='car'and(b(' tZ�E')..i.fuel..'/'..aT)or'')..b(' ·  +')..n.spec(i)[11]..b(' '),448,17)local A,ah=14,j+56
local function aS(bL,bl)a.btn(A,ah,148,46,bL,bl);A=A+152;if A>400 then A,ah=14,ah+52 end end
if i.kind=='car'and i.fuel<aT then aS(b('Б $5'),function()n.activeVid=i.id;local z,H=n.refuelOrRepair(i);a.err=not z and H or nil end)end
if i.cond<9 then
if e then aS(b('� $')..n.fixCost(i),function()a.Fix.service(i)end)end
if i.kind=='boat'or not e then if a.Items.hasItem(9)and(i.kind~='car'or i.fuel>=aT)then aS(b('И '),function()local z,H=n.refuelOrRepair(i);a.err=not z and H or nil end)end end
if i.kind~='boat'then aS(b('� · 2 '),function()a.Fix.garage(i)end)end
end
if i.id~=n.activeVid then aS(b('Е�*+'),function()o.tx(function()n.activeVid=i.id;n.syncHere();m.updateRoutes()end)end)end
if e then
aS(b('�G�$')..n.value(i),function()a.confirm(b('�: ')..n.name(i)..'?',b('�dLSC')..a.dollars(n.value(i))..'.',function()a.Market.sellVehicle(i)end,b('�'))
end)end
j=j+170
end
if#ay==0 then j=a.wrap(b('З�Io�EJLAVHМ*�K�FCd� �@.'),212,444,24)+8 end
if e and f and not f.ghost then
a.btn(8,574,464,62,b('РU&��FLw�FX�'),a.go('cars'))
end
if#n.vehicles>#ay then a.btn(8,644,464,62,b('ГCDMU&�B�'),a.go('spots'))end
else
local z,M,C=n.checkHitchhike()local j=a.wrap(M,216,444,26)if z and C then
a.btn(8,j+16,464,64,b('��IyLrE')..m.shortPlace(C),function()
cr(C,function()o.tx(function()s.gainCraft(c,8,0)bX(G(12,r(2,(m.routeSteps(C)or 3))),'ride',C,'lift')end)end)end)j=j+80
end
a.btn(8,j+16,464,64,b('Ж�*�h�� �'),function()
if a.Week.spend(60)then c.energy=r(0,c.energy-3)end
end)end
a.bottom(a.go(e and'place'or'map'))end
function n.tripOptions(eU)n.syncHere()local i=n.getVehicle(n.activeVid)if i and i.hex==a.hero and i.cond>0 then
local a7=b('Е: ')..n.name(i)
a.btn(8,G(600,eU+8),464,62,a7,function()local cU=function()local z,H=n.driveTo(a.sel)if not z then a.err=H end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,cU)else cU()end
end)return true
end
end
function n.pack()
local cb={}for F,i in ipairs(n.vehicles)do
cb[#cb+1]=table.concat({i.id,i.kind,i.hex,i.cond,i.fuel or 0},':')end
return n.activeVid..'|'..table.concat(cb,',')..'|'end
function n.unpack(V)n.vehicles,n.activeVid={},0
if not V or V==''then return end
local dg,eN=V:match('^(%d+)|([^|]*)|(.*)$')n.activeVid=tonumber(dg)or 0
for b5 in(eN or''):gmatch('[^,]+')do
local aA,d9,bI,dt,dV=b5:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if aA then
n.vehicles[#n.vehicles+1]={id=tonumber(aA),kind=d9,hex=tonumber(bI),cond=tonumber(dt),fuel=tonumber(dV)}
end
end
n.syncHere()end
a.Transit=n
o.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dI,},})
end
do
local a=o.V
local aa,G,r,u,w=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,ab=a.L,a.roll
local m,O,al,s=a.World,a.Civic,a.Know,a.Hero
local d={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function d.getFame(e)return(e and d.fame[e])or 0 end
function d.addFame(e,af)if not e then return 0 end
if(af or 1)>1 and a.Odds and a.Odds.has('name')then af=u(af*1.5)end
d.fame[e]=w((d.fame[e]or 0)+(af or 1),-100,100)return d.fame[e]end
function d.ensureCityGov(e)local f=m.Cities()[e]if not f then return 10,150,55 end
if not d.cityTax[e]then d.cityTax[e]=10 end
local cE=d.old[e]
if cE then
local D=d.base(e)/w(u((f.pop or 2000)/110)+(f.now or 0)*48,120,1260)d.old[e]=nil;d.treasury[e]=u(cE*D)local H=a.Mayor
if H and d.mayorCid==e and H.debt>0 and not H.debtWk then H.debt=u(H.debt*D);H.debtWk=r(1,u(H.debt/28))end
end
if not d.treasury[e]then d.treasury[e]=u(d.base(e)*3)end
if not d.approval[e]then d.approval[e]=w(f.support or 56,35,75)end
return d.cityTax[e],d.treasury[e],d.approval[e]
end
function d.changeApproval(e,af)d.ensureCityGov(e)d.approval[e]=w((d.approval[e]or 55)+af,0,100)return d.approval[e]end
d.YEAR=312
function d.flow(e)local f=m.Cities()[e]local c1=O.meanWeeklyWage(f)or 25
local c7=r(60,f.d and f.d.work or 0)local U=1.0*c7*c1
local cW=1.0*(f.turnover or 0)/d.YEAR
return{wage=c1,work=c7,pay=U,sales=cW,people=U*0.06,firms=G(cW*0.025,U*0.06),land=U*0.01}end
function d.base(e)local aj=d.flow(e);return r(400,u(aj.people+aj.firms+aj.land))end
function d.k(e)return r(6,160*(d.base(e)/80000)^0.85)end
function d.big(e,P)if P==0 then return 0 end
local i,ac=math.abs(P)*d.k(e),1
while i/ac>=100 do ac=ac*10 end
return u(i/ac)*ac*(P<0 and-1 or 1)end
function d.cityBudgetNumbers(e)
local f=m.Cities()[e]if not f or f.ghost then return 0,0,0 end
local ak=d.ensureCityGov(e)local bz=d.base(e)local dd=ak>14 and r(0.55,1.0-(ak-14)*0.06)or(ak<8 and 1.10 or 1.0)local aR=u(bz*(ak/10.0)*dd)
local y=f.d or{care=5,clean=5,safe=5}local aH=u(bz*0.74+(y.care+y.clean+y.safe)*(bz*0.012))if a.Mayor then aH=a.Mayor.spending(e)end
local bS=a.Town and a.Town.revenue(e)or 0
if bS>0 then aR=aR+bS else aH=aH-bS end
return aR,aH,(aR-aH)end
function d.mayorSalary()if d.mayorCid<=0 then return 0 end
local f=m.Cities()[d.mayorCid]if not f or f.ghost then return 0 end
return r(40,u((O.meanWeeklyWage(f)or 25)*2.0))end
function d.pollSupport(e)
local c=a.person;local f=m.Cities()[e]if not c or not f then return 0,50 end
local bj=d.getFame(e)local dQ=((c.edu or 1)-1)*5
local dq=(c.stats and c.stats[5]or 5)*2
local d0=aa(s.craftLevel(c,16)*0.28)local en=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or d.campPts or 0)
local bG=0
for F,t in ipairs(al.contacts)do if t.cid==e and(t.trust or 0)>=50 then bG=bG+1 end end
local cv=w(u(bj*0.4+dQ+dq+d0+G(5,bG)*3+en),5,96)local cw=w(f.support or 52,42,74)
return u(cv*100/r(1,cv+cw)),cw
end
function d.giveSpeech(e)local c=a.person
if(a.elapsed or 0)==d.lastSpeechDay then
return false,b('�d�C�DMB�X~— �XSCpJ!')
end
if c.energy<10 then return false,b('���10 XGDBRDO')end
return o.tx(function()if not a.Week.spend(120)then return false,a.err end
d.lastSpeechDay=a.elapsed or 0
c.energy=r(0,c.energy-10)local L=4+aa((c.stats and c.stats[5]or 5)*0.6)
s.gainCraft(c,16,2)local bP=d.addFame(e,L)d.lastActionMsg=b('�D@B*�! И�UD&')..bP..'/100.'a.log(b('�'),d.lastActionMsg)return true
end)end
function d.runCampaignAds(e)
local c=a.person;local f=m.Cities()[e]local I=18+(f and f.class or 1)*8
if c.cash<I then return false,b('� ')..a.dollars(I)end
if(a.elapsed or 0)-d.lastAdsDay<3 then return false,b('ЛD=B��R�K— �s��~~N� r+.')end
return o.tx(function()d.lastAdsDay=a.elapsed or 0
c.cash=c.cash-I
local bP=d.addFame(e,12)s.gainCraft(c,16,3)d.lastActionMsg=b('�s���CDQByV! И�UD&')..bP..'/100.'
a.log(b('�'),d.lastActionMsg)return true
end)end
function d.runForMayor(e,bw)local c=a.person;local f=m.Cities()[e]if not c or not f or f.ghost then return false end
if(c.edu or 1)<2 then return false,b('��e f~dW�^Q�K(2/4)')end
if not bw and d.getFame(e)<25 then return false,b('��*�UDIyjCK25/100')end
if d.mayorCid>0 then return false,b('�  э.')end
if not bw and(a.elapsed or 0)-d.lastRunDay<182 then
return false,b('�s��C��dN� ')..(182-(a.elapsed or 0)+d.lastRunDay)..b(' .')end
if not bw and c.cash<25 then return false,b('ИJP�RUq$25')end
return o.tx(function()if not bw then c.cash=c.cash-25 end
d.lastRunDay=a.elapsed or 0
local ex=d.pollSupport(e)local eE=ab(e*43,(a.elapsed or 0)+811,11)-6
local bk=w(ex+eE,8,94)if bk>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
d.ensureCityGov(e)
d.mayorCid=e
d.termWeeksLeft=52
d.approval[e]=w(bk+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b('Мэ . ')..m.title(f)d.lastActionMsg=b('��БЕ�А ('..bk..'%)! �  Мэ . '..m.title(f)..'!')
a.log(b('�'),d.lastActionMsg)return true
else
d.addFame(e,5)d.lastActionMsg=b('� '..bk..'% ( 51%). У !')a.log(b('�'),d.lastActionMsg)
return false,d.lastActionMsg
end
end)end
function d.adjustTax(e,af)if d.mayorCid~=e then return false end
d.ensureCityGov(e)if d.lastDecree.tax==(a.elapsed or 0)then return false,b('�M e�Kh��CJAye.')end
local cF=d.cityTax[e]local bO=w(cF+af,4,20)if bO==cF then return false end
return o.tx(function()d.cityTax[e]=bO
d.lastDecree.tax=a.elapsed or 0
local df=af>0 and(-af*2)or(-af)d.changeApproval(e,df)
d.lastActionMsg=b('Г  �: '..bO..'% ( '..d.approval[e]..'%).')a.log(b('Мэ'),d.lastActionMsg)return true
end)end
function d.mayorDecree(e,Y)local f=m.Cities()[e]if d.mayorCid~=e or not f then return false end
local F,Q=d.ensureCityGov(e)local I=d.big(e,Y=='care'and 220 or Y=='edu'and 250 or 190)if Q<I then
return false,b('�      ( '..a.dollars(I)..',  '..a.dollars(Q)..')!')end
if(a.elapsed or 0)-(d.lastDecree[Y]or-99)<14 then
return false,b('�fd�CH�=CJLOC— N� C+�.')end
return o.tx(function()d.treasury[e]=Q-I
d.lastDecree[Y]=a.elapsed or 0
local x=d.acts[e]or{};d.acts[e]=x
local aM=x[Y]and x[Y][1]or 0
x[Y]={G(4,aM+2),26}O.refresh()local y,bV=f.d,Y=='care'and 5 or Y=='clean'and 4 or Y=='safe'and-2 or 6
d.changeApproval(e,bV)local eO=Y=='care'and b('Б[O�&s�*')..y.care..'/10'
or Y=='clean'and b('�XAB�T&DfA')..y.clean..'/10'or Y=='safe'and b('�Qz�&�UDI')..y.safe..'/10'or b('ШWdBO�S�L@Be')d.lastActionMsg=eO..' · -'..a.dollars(I)..b(' TdtX��OC')..(bV>0 and'+'or'')..bV..'%'
a.log(b('Мэ'),d.lastActionMsg)return true
end)end
local function ds(f,y)local e=f.id or 0
if e==0 then for X,t in ipairs(m.Cities())do if t==f then e=X;break end end end
local x=d.acts[e]if not x then return end
for F,D in ipairs({'care','clean','safe'})do
if x[D]then y[D]=w((y[D]or 5)+x[D][1],0,10)end
end
if x.care and f.services[3]then f.services[3].open=r(1,f.services[3].open)end
if x.safe and f.services[4]then f.services[4].open=r(1,f.services[4].open)end
if x.edu then for ac=1,2 do if f.services[ac]then f.services[ac].open=r(1,f.services[ac].open)end end end
end
local function cO(c,l,M,eG)d.mayorCid=0;c.jobTitle=nil
d.lastActionMsg=M
a.log(eG,M)if l then l.stopReason=M end
end
local function eC(c,l)local aY=false
for e,x in pairs(d.acts)do
for D,i in pairs(x)do
i[2]=i[2]-1
if i[2]<=0 then x[D]=nil;aY=true end
end
if not next(x)then d.acts[e]=nil end
end
local e=d.mayorCid
local f=e>0 and m.Cities()[e]if e>0 and(not f or f.ghost)then d.mayorCid=0;e=0 end
if e<=0 then if aY then O.refresh()end;return end
local ak,Q,K=d.ensureCityGov(e)local F,F,bq=d.cityBudgetNumbers(e)Q=Q+bq
if ak>=16 then K=K-5
elseif ak>=13 then K=K-2
elseif ak<=6 then K=K+2 end
if a.Mayor then
d.approval[e]=K
K=K+a.Mayor.week(c,e,l)if d.mayorCid~=e then return end
end
if Q<0 then
K=K-6
local x=d.acts[e]or{};d.acts[e]=x
x.clean={r(-4,(x.clean and x.clean[1]or 0)-1),12};aY=true
d.lastActionMsg=b('�  ('..a.dollars(Q)..'):   ,    �.')
a.log(b('Мэ'),d.lastActionMsg)else
local av=a.rollHero(100)if av<=8 then
local x=d.acts[e]or{};d.acts[e]=x
x.clean={r(-4,(x.clean and x.clean[1]or 0)-2),8};aY=true;K=K-4
d.lastActionMsg=b('�GMEWZ&���FX��OC-4%.')
a.log(b('Мэ'),d.lastActionMsg)elseif av>=92 then
local co=d.big(e,130);Q=Q+co;K=K+3
d.lastActionMsg=b('Я���+�ATh')..a.dollars(co)..b(',  +3%.')
end
end
if aY then O.refresh()end
d.treasury[e],d.approval[e]=Q,w(u(K),0,100)if d.approval[e]<22 or Q<-d.base(e)then
d.treasury[e]=r(0,Q)cO(c,l,b('�=��J@ +=N:Rd[Chэ.'),b('�'))
return
end
local cV=d.mayorSalary()c.cash=c.cash+cV
if l then l.earned=(l.earned or 0)+cV end
c.weeksExp=(c.weeksExp or 0)+1
d.termWeeksLeft=r(0,d.termWeeksLeft-1)if d.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(c,e)
elseif d.termWeeksLeft==0 then
d.lastRunDay=-999
cO(c,l,b('�GuэAWeHМ�MfGQ�Uo.'),b('Мэ'))end
end
local function cl()
local e=m.S(a.hero);local f=m.city(a.hero);local c=a.person
if not e or not f or f.ghost then a.screen=e and'place'or'map';return end
local bK=(d.mayorCid==e)local bo=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16)
if bK and o.screens.mayor_office then a.screen='mayor_office';return end
local bj=d.getFame(e)local cH=d.pollSupport(e)a.header(bK and b('� э')or b('Р'),m.title(f))local j=72
if bK or bo then
local ak,Q,K=d.ensureCityGov(e)local aR,aH,bq=d.cityBudgetNumbers(e)a.card(8,j,464,134)a.bold(16,j+8,b('� ')..a.dollars(Q)..b(' tA+�� ')..(bq>=0 and'+'or'')..a.dollars(bq),444,20)
a.text(16,j+38,b(' ')..a.dollars(aR)..b(' tJXd')..a.dollars(aH)..b(' ·  ')..ak..'%',444,17)a.bar(j+64,b('�'),K,100)a.text(16,j+104,b('М� ')..f.d.care..b(' tЧDfA')..f.d.clean..b(' tБ�UDI')..f.d.safe,444,17)
j=j+142
if d.lastActionMsg then j=a.wrap(d.lastActionMsg,j+2,444,22,3)+6 end
else
a.card(8,j,464,62)a.bold(16,j+8,b('Мэ: ')..O.mayor(f),444,20)a.text(16,j+36,b('Б��KZEfzOBJBBэ.'),444,16)
j=j+70
if d.lastActionMsg then j=a.wrap(d.lastActionMsg,j+2,444,22,3)+6 end
end
a.bar(j+4,bj<0 and b('�Y~�o')or b('� �'),math.abs(bj),100)a.bar(j+40,b('Г[�AAo'),cH,100)
j=j+84
a.btn(8,j,464,58,b('�D�*�Bt2 F10 @'),function()local z,H=d.giveSpeech(e);a.err=not z and H or nil
end)a.btn(8,j+66,464,58,b('ЛD=BBVAt$')..(18+f.class*8)..b(' · +12 '),function()
local z,H=d.runCampaignAds(e);a.err=not z and H or nil
end)local aX=a.Mayor and a.Mayor.camp
if aX and aX.cid==e then
a.bold(16,j+136,b('�dTQH�E[�=O~+&')..r(0,aX.day-(a.elapsed or 0)),448,20)
a.text(16,j+164,b('�DFQC�D=�FSCQ=.'),448,17)else
a.btn(8,j+132,464,58,b('����эdtM ')..a.dollars(a.Mayor.deposit(e)),function()
a.confirm(b('����э�?'),b('�O~�K4 +�FyeI�jyYEIyjH��qAoqWE')..cH..b('%F�e 51%H�BLsCd�SC�+�� Jf.'),function()
local z,H=a.Mayor.nominate(e);a.err=not z and H or nil
end,b('�'))end)end
if not bo then a.btn(8,j+198,228,52,b('�'),function()a.open('jobs',3)end)end
a.btn(bo and 8 or 244,j+198,bo and 464 or 228,52,b('�N=�j'),function()a.Purse.go('gift')end)
if not(aX and aX.cid==e)then
local ah=j+256
a.bold(16,ah,b('Ч���TQ'),448,18);ah=ah+25
for F,t in ipairs(a.Mayor.checks(e))do if ah<664 then a.text(16,ah,(t[2]and'+ 'or'- ')..t[1],448,17);ah=ah+22 end end
end
a.bottom(a.go('place'))
end
function d.pack()for e in pairs(d.old)do if m.Cities()[e]then d.ensureCityGov(e)end end
local bF,b9,b8,by={},{},{},{}for e,i in pairs(d.fame)do if i~=0 then bF[#bF+1]=e..':'..i end end
for e,i in pairs(d.cityTax)do b9[#b9+1]=e..':'..i end
for e,i in pairs(d.treasury)do b8[#b8+1]=e..':'..i end
for e,i in pairs(d.approval)do by[#by+1]=e..':'..i end
return table.concat({d.mayorCid,d.termWeeksLeft,table.concat(bF,','),table.concat(b9,','),table.concat(b8,','),table.concat(by,','),2
},'|')end
function d.unpack(V)d.fame,d.cityTax,d.treasury,d.approval={},{},{},{}d.mayorCid,d.termWeeksLeft,d.lastActionMsg=0,0,nil
d.acts,d.lastDecree,d.old={},{},{}
d.lastSpeechDay,d.lastAdsDay,d.lastRunDay=-9,-9,-999
if not V or V==''then return end
local c={}for A in(V..'|'):gmatch('([^|]*)|')do c[#c+1]=A end
d.mayorCid=tonumber(c[1])or 0
d.termWeeksLeft=tonumber(c[2])or 0
local function bp(eD,dL)
for b5 in(eD or''):gmatch('[^,]+')do
local D,i=b5:match('^(%d+):([%-%d]+)$')if D then dL[tonumber(D)]=tonumber(i)end
end
end
bp(c[3],d.fame);bp(c[4],d.cityTax)bp(c[5],d.treasury);bp(c[6],d.approval)if c[7]~='2'then d.old,d.treasury=d.treasury,{}end
end
a.Politics=d
o.reg('politics',{getFame=d.getFame,addFame=d.addFame,changeApproval=d.changeApproval,mayorSalary=d.mayorSalary,runForMayor=d.runForMayor,week_end=eC,city_mod=ds,extra=function()
return{sp=d.lastSpeechDay,ad=d.lastAdsDay,run=d.lastRunDay,acts=d.acts,dec=d.lastDecree}end,setExtra=function(A)d.lastSpeechDay,d.lastAdsDay,d.lastRunDay=A.sp or-9,A.ad or-9,A.run or-999
d.acts,d.lastDecree=A.acts or{},A.dec or{}
if next(d.acts)and#m.Cities()>0 then O.refresh()end
end,pack=d.pack,unpack=d.unpack,deal_cards=function(ai)if d.mayorCid>0 then
local e=d.mayorCid
local f=m.Cities()[e]local F,Q,K=d.ensureCityGov(e)
ai[#ai+1]={b('Мэ . ')..(f and m.title(f)or'?')..': '..b(' ')..a.dollars(Q)..' · '..K..'%',a.go('politics')}end
end,screens={mayor=cl,politics=cl},})
end
