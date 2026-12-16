local n=L17
do
local a=n.V
local U,E,t,y,B=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,bm,bM=a.L,a.esc,a.unesc
local p,W,an,r,at=a.World,a.Civic,a.Know,a.Hero,a.Store
local ab={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local cz={[1]={'У�]C*A� ='},[2]={'�O�YqDeIW�O'},
[3]={'�[[U&-4 DL�'},[4]={'��    : +6 '},[5]={'Р �   +1  '},[6]={'М �  +1  '},
[7]={'���G�IAWY'},[8]={'��h�Y�C�'},[9]={'РwK�~��]'},[10]={'З�U��O�qLT'},
[15]={'ХF@& �'},[16]={'Г@&JZpd� Jф'},[17]={'З~�C�D�V�'},}local d={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}function d.catalog()return ab end
function d.def(x)return ab[x]end
function d.note(x)local J=cz[x];return J and c(J[1],J[2])or''end
function d.shiftRelief(e)return e and(e.load or 1)>=2 and d.hasItem(3)and 4 or 0 end
function d.bagWeight()
local aZ=0
for x,ar in pairs(d.bag)do
local m=ab[x]if m and not m[9]and x~=1 and x~=2 and x~=7 then aZ=aZ+m[4]*ar end
end
return aZ
end
function d.bagVolume()local u=0
for x,ar in pairs(d.bag)do
local m=ab[x]if m and not m[9]and x~=1 and x~=2 and x~=7 then u=u+m[5]*ar end
end
return u
end
function d.hasItem(x)local b=a.person
if x==1 then return(b and b.rations or 0)>0 end
if x==2 then return(b and b.meds or 0)>0 end
if x==7 then return b and b.tent==true end
return(d.bag[x]or 0)>0
end
function d.initTownState(h)local f=p.Cities()[h]
local s={cid=h,dirty=false,stock={},locker={},cash=f and(80+f.class*90)or 100}for H,m in ipairs(ab)do
if a.year>=m[7]then
local au=(f and f.ghost)and 0 or(f and f.class==1 and m[8]>4 and m[8]~=7)and 0 or(3+(h+m[1])%6)s.stock[m[1]]=au
end
end
return s
end
function d.packTownState(s)local bB,bC={},{}for v,u in pairs(s.stock or{})do bB[#bB+1]=v..':'..u end
for v,u in pairs(s.locker or{})do if u>0 then bC[#bC+1]=v..':'..u end end
return(s.cash or 100)..'|'..table.concat(bB,',')..'|'..table.concat(bC,',')end
function d.unpackTownState(h,X)
local s=d.initTownState(h)local bT,dB,dC=(X or''):match('^(%d+)|([^|]*)|(.*)$')if not bT then return s end
s.cash=tonumber(bT)or 100;s.stock={};s.locker={}for aB in dB:gmatch('[^,]+')do local v,u=aB:match('^(%d+):(%d+)$');if v then s.stock[tonumber(v)]=tonumber(u)end end
for aB in dC:gmatch('[^,]+')do local v,u=aB:match('^(%d+):(%d+)$');if v then s.locker[tonumber(v)]=tonumber(u)end end
return s
end
function d.localPrice(f,aT)local aJ=1.0
if f and f.now>0 then
for H,bo in ipairs(f.items)do
if(bo==9 and aT[8]==3)or(bo==10 and aT[1]==2)or(bo==26 and aT[1]==5)then
aJ=0.8
end
end
end
if a.Events and a.Events.priceMult then aJ=aJ*a.Events.priceMult(f,aT[1])end
return t(1,y(aT[6]*aJ))end
function d.buy(h,C,bJ)local b=a.person;local m=ab[C]local f=p.Cities()[h]if not b or not m or not f or f.ghost or a.year<m[7]then return false,c('�s�U')end
local s=at.swapActiveTown(h)if(s.stock[C]or 0)<=0 then return false,c('ТZ oy*�')end
local ag=d.localPrice(f,m)if b.cash<ag then return false,c('�CP�=')end
if m[9]and m[9]<=(b.bagType or 0)then return false,c('�B�f�Cэ�.')end
if C==7 and b.tent and not bJ then return false,c('�LP�Rr�Cz.')end
if not bJ and not m[9]then
if r.curWeight(b)+m[4]>r.maxWeight(b)then return false,c('�N�� E�q(�[�T/�)')end
if r.curVolume(b)+m[5]>r.maxVolume(b)then return false,c('�CP�zB�')end
end
return n.tx(function()b.cash=b.cash-ag
s.stock[C]=s.stock[C]-1
s.cash=s.cash+ag
s.dirty=true
if bJ then
s.locker[C]=(s.locker[C]or 0)+1
elseif m[9]then
b.bagType=t(b.bagType or 0,m[9])elseif C==1 then b.rations=(b.rations or 0)+1
elseif C==2 then b.meds=(b.meds or 0)+1
elseif C==7 then b.tent=true
else d.bag[C]=(d.bag[C]or 0)+1 end
an.record(h,'item_'..C,'$'..ag,c(''),true)return true
end)end
function d.sell(h,C)local b=a.person;local m=ab[C];local f=p.Cities()[h]if not b or not m or not f or f.ghost or not d.hasItem(C)then return false end
local s=at.swapActiveTown(h)local bx=t(1,U(d.localPrice(f,m)*0.55))if(s.cash or 0)<bx then return false,c('� TC�A=K=')end
return n.tx(function()if C==1 then b.rations=b.rations-1
elseif C==2 then b.meds=b.meds-1
elseif C==7 then b.tent=false
else
d.bag[C]=d.bag[C]-1
if d.bag[C]<=0 then d.bag[C]=nil end
end
b.cash=b.cash+bx
s.cash=s.cash-bx
s.stock[C]=(s.stock[C]or 0)+1
s.dirty=true
return true
end)end
function d.weeklyRoomRent(f)
local b6=W.monthlyRoomRent(f)if not b6 then return nil end
return t(4,y(b6*7/30))end
function d.startLease(h,ba)local b=a.person;local f=p.Cities()[h]if not b or not f or f.ghost then return false end
local aq=b.rentDebt or 0
if aq>0 and b.cash>=aq then n.tx(function()b.cash=b.cash-aq;b.rentDebt=0;a.lastMsg=c('���~W B*� �e&')..a.dollars(aq);a.err=a.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,c('�XLBMSCW B*�&')..a.dollars(b.rentDebt)end
local a0=d.weeklyRoomRent(f)if not a0 then return false end
local bh=ba=='dorm'and t(3,y(a0*0.65))
or ba=='apt'and y(a0*1.65)or a0
local aF=ba=='dorm'and 0 or bh
if b.cash<aF then return false,c('��e L B1 =.&')..a.dollars(aF)end
return n.tx(function()if d.lease then d.terminateLease()end
b.cash=b.cash-aF
d.lease={cid=h,kind=ba or'room',weekly=bh,monthly=bh*4,startDay=a.elapsed or 0,unpaidExact=0.0,deposit=aF,nightsLived=0}b.housing='rent';b.homeCid=h
an.record(h,'rent','$'..bh..c('/'),c(' '),true)
return true
end)end
function d.accrueRentNight()local w=d.lease
if not w then return 0 end
local al=w.weekly or t(4,y((w.monthly or 28)/4))w.weekly=al
w.unpaidExact=(w.unpaidExact or 0.0)+(al/7.0)w.nightsLived=(w.nightsLived or 0)+1
if w.nightsLived%7==0 then
return d.settleAccruedRent()end
return 0
end
function d.settleAccruedRent()local w=d.lease;local b=a.person
if not w or not b then return 0 end
local aS=y(w.unpaidExact-1e-9)if aS<=0 then return 0 end
w.unpaidExact=t(0.0,w.unpaidExact-aS)local ca=E(b.cash,aS)
b.cash=b.cash-ca
local aM=aS-ca
if aM>0 then
local b_=E(w.deposit or 0,aM)w.deposit=(w.deposit or 0)-b_
aM=aM-b_
if aM>0 then b.rentDebt=(b.rentDebt or 0)+aM end
end
return aS
end
function d.terminateLease()local w=d.lease;local b=a.person
if not w or not b then return 0 end
local bY=math.ceil((w.unpaidExact or 0)-1e-6)local aj=(w.deposit or 0)-bY
if aj>=0 then
b.cash=b.cash+aj
else
local aq=-aj
local K=E(b.cash,aq)b.cash=b.cash-K
if aq>K then b.rentDebt=(b.rentDebt or 0)+(aq-K)end
end
d.lease=nil
d.syncHousing()a.dirty=true
return bY
end
function d.onHexEnter(dv)local du=p.S(dv)if d.lease and du~=d.lease.cid and not(a.Trip and a.Trip.cur)and not(a.Runs and a.Runs.cur)then
local cG=d.terminateLease()
if at then
at.pushPagedEntry(a.logbook,'logPages','lg',a.stamp(0)..' · '..c('��  ]�&eBo��GJ�K$')..cG)end
end
d.syncHousing()end
function d.syncHousing()local b=a.person
if not b then return end
local h=p.S(a.hero)local Z=h and d.ownedHome[h]if a.Trip and a.Trip.hotel(h)then b.housing,b.homeCid='hotel',0
elseif d.lease and d.lease.cid==h then b.housing,b.homeCid='rent',h
elseif Z and not Z.tenant then b.housing,b.homeCid='own',h
elseif h and h==b.home and not b.noKin then b.housing,b.homeCid='relatives',h
else b.housing,b.homeCid='none',0 end
end
function d.homePrice(f)local al=d.weeklyRoomRent(f)if not al then return nil end
local Q=W.econState(f)return y(al*144*(Q.id=='boom'and 1.2 or Q.id=='decline'and 0.7 or 1))
end
function d.buyHome(h)local b=a.person;local f=p.Cities()[h]if not b or not f or f.ghost or d.ownedHome[h]then return false end
local ag=d.homePrice(f)if not ag then return false,c('З�I+Bf���.')end
if b.cash<ag then return false,c('�  ')..a.dollars(ag)end
return n.tx(function()if d.lease and d.lease.cid==h then d.terminateLease()end
b.cash=b.cash-ag
local ch=W.monthlyRoomRent(f)or 40
d.ownedHome[h]={cond=8,upkeep=t(4,y(ch*0.18)),tenant=false,rentRate=ch}d.syncHousing()
a.log(c('�'),c('�    . '..p.title(f)..'  '..a.dollars(ag)..'.'))return true
end)end
function d.homeValue(h,l)l=l or d.ownedHome[h]local f=p.Cities()[h]
return l and U((d.homePrice(f)or 200)*(l.f or 1)*(0.3+0.05*l.cond))or 0
end
function d.repairCost(h,l)l=l or d.ownedHome[h];return t(4,U((d.homePrice(p.Cities()[h])or 300)*0.025*(l and l.f or 1)))end
d.flats={}function d.props(h)
local M={}if d.ownedHome[h]then M[1]=d.ownedHome[h]end
for H,l in ipairs(d.flats)do if l.cid==h then M[#M+1]=l end end
return M
end
function d.allProps()local M={}for h,l in pairs(d.ownedHome)do M[#M+1]={h,l}end
for H,l in ipairs(d.flats)do M[#M+1]={l.cid,l}end
return M
end
function d.addProp(h,l)if d.ownedHome[h]then l.cid=h;d.flats[#d.flats+1]=l else l.cid=nil;d.ownedHome[h]=l end
d.syncHousing()return l
end
function d.removeProp(h,l)if d.ownedHome[h]==l then
d.ownedHome[h]=nil
for v,T in ipairs(d.flats)do if T.cid==h then table.remove(d.flats,v);T.cid=nil;d.ownedHome[h]=T;break end end
else for v,T in ipairs(d.flats)do if T==l then table.remove(d.flats,v);break end end end
d.syncHousing()end
function d.moveInto(h,l)
local ah=d.ownedHome[h]if ah~=l then
for v,T in ipairs(d.flats)do if T==l then table.remove(d.flats,v);break end end
l.cid=nil;d.ownedHome[h]=l
if ah then ah.cid=h;d.flats[#d.flats+1]=ah end
end
l.tenant,l.mode=false,nil
if d.lease and d.lease.cid==h then d.terminateLease()end
d.syncHousing()end
function d.rentIncome(l,f,bb)bb=bb or l.mode
if bb=='rooms'or bb=='beds'then return a.Home.roomIncome(l,f)end
local bg=l.up or{}local v=(l.f or 1)*(0.5+0.06*l.cond)*(1+(bg.furn and 0.2 or 0)+(bg.pipes and 0.12 or 0)+(bg.power and 0.08 or 0)+(bg.stove and 0.05 or 0))
return t(1,U((d.weeklyRoomRent(f)or 6)*v+0.5))end
function d.week(b,j)for H,ao in ipairs(d.allProps())do
local h,l=ao[1],ao[2]local f=p.Cities()[h]b.cash=t(0,b.cash-t(1,y(l.upkeep/4)))if l.tenant and f and not f.ghost and l.cond>=3 then
local b2=d.rentIncome(l,f)b.cash=b.cash+b2
if j then j.earned=j.earned+b2 end
end
l.wear=(l.wear or 0)+(not l.tenant and 1 or(l.mode=='beds'or l.mode=='rooms')and(a.Home.count(l,'dorm')>0 and 4 or 3)or 2)if l.wear>=14 then
l.wear=0;l.cond=t(1,l.cond-1)
if l.cond==4 then a.log(c('�'),c('Ж*� �Kw�&')..(a.Market and a.Market.homeName(l)or c(''))..', '..p.title(f)..'.')end
if l.cond==2 and l.tenant then a.log(c('�'),c('Ж*�dъL&�� �CQ.'))end
end
end
local w=d.lease
if w and(b.rentDebt or 0)>0 then
if b.cash>0 then
local K=E(b.cash,b.rentDebt);b.cash=b.cash-K;b.rentDebt=b.rentDebt-K
end
if b.rentDebt>=2*(w.weekly or 8)then
d.terminateLease()a.log(c('Ж�'),c('�RQ*ABW.'))
if j then j.stopReason=c('�RQ*&W B*� �C =�.')end
elseif j and b.rentDebt>0 then
j.stopReason=c('Х���W B*�&')..a.dollars(b.rentDebt)
end
end
end
local function dS(s,x)local b,m=a.person,ab[x]if(x==7 and b.tent)then a.err=c('�LP�Rr�Cz.');return end
if r.curWeight(b)+m[4]>r.maxWeight(b)or r.curVolume(b)+m[5]>r.maxVolume(b)then
a.err=c('�CM�V��.');return
end
n.tx(function()s.locker[x]=(s.locker[x]or 1)-1;s.dirty=true
if s.locker[x]<=0 then s.locker[x]=nil end
if x==1 then b.rations=(b.rations or 0)+1
elseif x==2 then b.meds=(b.meds or 0)+1
elseif x==7 then b.tent=true
else d.bag[x]=(d.bag[x]or 0)+1 end
end)end
local function c_()local h=p.S(a.hero);local f=p.city(a.hero);local b=a.person
if not h or not f then a.screen='place';return end
local s=at.swapActiveTown(h)a.header(c('М'),c('Б ')..r.curWeight(b)..'/'..r.maxWeight(b)..c(' , ')..r.curVolume(b)..'/'..r.maxVolume(b)..c('   j TB�A$')..(s.cash or 0))
local au={}for H,m in ipairs(ab)do
if a.year>=m[7]and((s.stock[m[1]]or 0)>0 or d.hasItem(m[1]))then au[#au+1]=m end
end
if#au==0 then a.wrap(c('�WAD&Z��BfZ�.'),120,444,26)end
local O,P=a.pager(630,#au,6)for v=O,P do
local m=au[v]local k=72+(v-O)*92
local cc=d.localPrice(f,m)local ar=s.stock[m[1]]or 0
local b0=d.hasItem(m[1])a.card(8,k,464,86)a.bold(16,k+5,c(m[2],m[3]),300,19)a.text(318,k+7,m[4]..c('  · ')..m[5]..c(' '),146,16,true)
a.text(16,k+27,d.note(m[1]),440,16)a.text(16,k+56,ar..c(' .')..(b0 and c(' · ')or''),124,16)if b0 and not m[9]then
a.btn(144,k+44,114,40,c('�F�$')..t(1,U(cc*0.55)),function()local S,V=d.sell(h,m[1]);a.err=not S and(V or c('� .'))or nil
end)end
if ar>0 then
a.btn(260,k+44,98,40,c('� '),function()local S,V=d.buy(h,m[1],true);a.err=S and c('�eEA@JeE[J=OC(�Ж*��).')or V
end)a.btn(360,k+44,110,40,c('� $')..cc,function()
local S,V=d.buy(h,m[1],false);a.err=not S and V or nil
end)end
end
a.bottom(a.go('place'))end
local function cW()local h=p.S(a.hero);local f=p.city(a.hero);local b=a.person
if not h or not f then a.screen='place';return end
d.syncHousing()
local am=d.weeklyRoomRent(f)or 8
local s=at.swapActiveTown(h)local H,aW,aN=a.Week.shelterInfo(b)a.header(c('Ж�'),c('�: ')..aW..'  ·  +'..aN..c('  '))local aV=d.props(h)
a.tabs({c('Г '),c('М� �')..(#aV>0 and' · '..#aV or''),c('Х')})local w=d.lease
local Z=d.ownedHome[h]local k=208
if a.filter==1 then
if(b.rentDebt or 0)>0 then
a.btn(8,k,464,54,c('��W B*�&$')..b.rentDebt,function()
if b.cash<=0 then a.err=c('� .');return end
n.tx(function()local G=E(b.cash,b.rentDebt);b.cash=b.cash-G;b.rentDebt=b.rentDebt-G end)end)k=k+62
end
if w and w.cid==h then
local al=w.weekly or am
a.card(8,k,464,62)a.bold(16,k+6,(w.kind=='dorm'and c('���u�S')or w.kind=='apt'and c('�ъ�X^hJ')or c('�'))..' · $'..al..c('/'),444,19)
a.text(16,k+34,c('�yeEtPC$')..math.ceil(w.unpaidExact-1e-6)..c('  ·   $')..(w.deposit or 0),444,17)k=k+70
a.btn(8,k,464,54,c('�ъ�(J�KE)'),function()a.confirm(c('�ъ?'),c('�Zp oFV�GL o��R��KW.')..((Z or h==b.home and not b.noKin)and''or c(' ���I�=.')),function()n.tx(d.terminateLease)end,c('�ъ'))
end)k=k+66
if Z then a.wrap(c('��� *��э�w^��P:R���М� *��'),k,444,23)end
else
if Z and not Z.tenant then
a.card(8,k,464,62,function()a.estate=Z;a.screen='estate'end)
a.bold(16,k+6,c('Ж  : ')..a.Market.homeName(Z),420,19)a.text(16,k+34,c('�OC')..Z.cond..c('/10 jXSGudJ�'),420,17)a.bold(446,k+18,'›',22,26)k=k+70
elseif b.housing=='relatives'then k=a.wrap(c('Ж�CqF�G�PUHМ��IW A@�U.'),k,444,23)+8
elseif Z then k=a.wrap(c('��� *���UH�OSCW M��C*A�O�ItCN� �М� *��'),k,444,23)+8 end
local bw={{'dorm',c('���u�S'),t(3,y(am*0.65)),0,'+60'},
{'room',c('�'),am,am,'+75'},{'apt',c('�'),y(am*1.65),y(am*1.65),c('+75, ')},}for H,af in ipairs(bw)do
a.card(8,k,464,62)a.bold(16,k+6,af[2]..' · $'..af[3]..c('/'),320,19)
a.text(16,k+34,c('YFDI')..af[5]..(af[4]>0 and c(' ·  $')..af[4]or c(' ·  ')),320,16)a.btn(350,k+6,116,50,c('�'),function()local S,aI=d.startLease(h,af[1]);a.err=not S and aI or nil
end)k=k+68
end
end
if d.homePrice(f)and n.screens.homes then a.btn(8,700,464,60,c('�S&hdA+'),a.go('homes'))end
elseif a.filter==2 then
if#aV==0 then a.wrap(c('� э+ �CRrO�EVH�SC*�:�� ��*A���EwGB�AEyT.'),212,444,26)end
local O,P=a.pager(640,#aV,5)for v=O,P do
local l=aV[v]local a_=208+(v-O)*84
a.card(8,a_,464,78,function()a.estate=l;a.screen='estate'end)a.bold(18,a_+8,a.Market.homeName(l),300,20)a.bold(322,a_+8,c('. ')..l.cond..'/10',120,18,true)
a.text(18,a_+42,l.tenant and l.cond>=3 and(((l.mode=='beds'or l.mode=='rooms')and c('   · +$')or c('  · +$'))..d.rentIncome(l,f)..c('/'))or l==Z and b.housing=='own'and(c('  �')..(a.Home.roomIncome(l,f)>0 and c(' · � +$')..a.Home.roomIncome(l,f)or''))or a.Home.roomIncome(l,f)>0 and c('  · +$')..a.Home.roomIncome(l,f)or c('DVG�EJY'),420,18)
a.bold(446,a_+26,'›',22,26)end
if d.homePrice(f)and n.screens.homes then a.btn(8,700,464,60,c('� ��'),a.go('homes'))end
else
a.bold(16,k,c('�BJ=OA�э+ �'),448,18)k=k+30
local aH={}for x,ar in pairs(s.locker or{})do if ar>0 then aH[#aH+1]=x end end
table.sort(aH)if#aH==0 then a.wrap(c('�DH�J��I�B��=.'),k,448,24)end
local O,P=a.pager(716,#aH,8)for v=O,P do
local x=aH[v];local m=ab[x]a.btn(8,k+(v-O)*58,464,52,c('З: ')..c(m[2],m[3])..' x'..s.locker[x],function()dS(s,x)end)
end
end
a.bottom(a.go('place'))end
function d.pack()local P={}for v,u in pairs(d.bag)do if u>0 then P[#P+1]=v..':'..u end end
local w=d.lease
local dp=w and table.concat({w.cid,w.kind,w.weekly or 8,w.startDay,string.format('%.4f',w.unpaidExact or 0),w.deposit or 0},':')or''
local bv={}for h,l in pairs(d.ownedHome)do
bv[#bv+1]=table.concat({h,l.cond,l.upkeep,l.tenant and 1 or 0,l.rentRate},':')end
return table.concat(P,',')..'|'..dp..'|'..table.concat(bv,',')end
function d.unpack(X)d.bag,d.lease,d.ownedHome,d.flats={},nil,{},{}
if not X or X==''then return end
local cH,bt,dA=X:match('^([^|]*)|([^|]*)|(.*)$')for aB in(cH or''):gmatch('[^,]+')do local v,u=aB:match('^(%d+):(%d+)$');if v then d.bag[tonumber(v)]=tonumber(u)end end
if bt and bt~=''then
local h,dk,al,dL,d_,aF=bt:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')
if h then
local cu=tonumber(al)d.lease={cid=tonumber(h),kind=dk,weekly=cu,monthly=cu*4,startDay=tonumber(dL),unpaidExact=tonumber(d_),deposit=tonumber(aF)}end
end
for aB in(dA or''):gmatch('[^,]+')do
local h,cK,d0,dT,dJ=aB:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
if h then d.ownedHome[tonumber(h)]={cond=tonumber(cK),upkeep=tonumber(d0),tenant=dT=='1',rentRate=tonumber(dJ)}end
end
end
a.Items=d
n.reg('items_housing',{bagWeight=d.bagWeight,bagVolume=d.bagVolume,weeklyRoomRent=d.weeklyRoomRent,
initTownState=d.initTownState,packTownState=d.packTownState,unpackTownState=d.unpackTownState,accrueRentNight=d.accrueRentNight,settleAccruedRent=d.settleAccruedRent,terminateLease=d.terminateLease,onHexEnter=d.onHexEnter,
pack=d.pack,unpack=d.unpack,week_end=d.week,extra=function()local cq={}for h,l in pairs(d.ownedHome)do cq[h]=l.wear or 0 end
return{fl=d.flats,wear=cq,nights=d.lease and d.lease.nightsLived or nil}end,setExtra=function(G)
d.flats=G.fl or{}for h,aZ in pairs(G.wear or{})do if d.ownedHome[h]then d.ownedHome[h].wear=aZ end end
if d.lease then d.lease.nightsLived=G.nights or 0 end
end,deal_cards=function(ac)if d.lease then
local f=p.Cities()[d.lease.cid]
ac[#ac+1]={c('А (')..(f and p.title(f)or'?')..'): $'..(d.lease.weekly or 8)..c('/= jX�eE$')..y(d.lease.unpaidExact),a.go('housing')}end
end,screens={shop=c_,housing=cW},
})
end
do
local a=n.V
local U,E,t,y,B=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c=a.L
local p,r,at=a.World,a.Hero,a.Store
local i={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function i.shelterInfo(b)local h=p.S(a.hero)local d=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',c('�'),n.cfg.sleepDorm
end
if d and d.syncHousing then d.syncHousing()end
if b.housing=='hotel'then return'home',c('Г�'),n.cfg.sleepHome end
if h and(b.housing=='relatives'or b.housing=='rent'or b.housing=='own')then
if b.housing=='rent'and d and d.lease and d.lease.kind=='dorm'then
return'dorm',c('��'),n.cfg.sleepDorm
end
local bu=b.housing=='own'and c('� ')
or b.housing=='relatives'and c('У ')or c('�ъ�X^+P')return'home',bu,n.cfg.sleepHome
elseif b.tent then
return'tent',c('�'),n.cfg.sleepTent
end
return'open',c('��G�AV'),n.cfg.sleepOpen
end
function i.shiftEnergyCost()local e=a.Jobs and a.Jobs.current
if not e then return 0 end
local aG=(e.load==1 and 3 or e.load==2 and 5 or 7)+(i.tempo=='hard'and 2 or 0)return aG*8+(r.trait(a.person,'lame')and e.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(e)or 0)
end
local function aw(b)local e=a.Jobs and a.Jobs.current
local h=e and e.craftId or nil
return{startCash=b.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=b.health,startEnergy=b.energy,startSatiety=b.satiety,startStress=b.stress or 0,craftId=h,startCraft=h and r.craftLevel(b,h)or 0,}end
function i.dayLimit()local aC=a.Jobs and a.Jobs.current
local a1=aC and a.weekday()<=5 and aC.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(aC.leaveUntil or 0)
return a1 and 15*60 or 23*60,a1
end
function i.minutesLeft()return i.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function i.spend(b5)if i.minutesLeft()<b5 then
local H,a1=i.dayLimit()a.err=a1 and c('��Y^���X&uYUCw^y*�H�SC��e�R�.')
or c('�eIoy*�— MBPH�SC��e�R�.')return false
end
local aI=(a.hour or 8)*60+(a.minute or 0)+b5
a.hour,a.minute=U(aI/60),aI%60
a.dirty=true
return true
end
local cx={[2]=31,[4]=42,[7]=56}
function i.dailyBurn(j)local bs=j and j.loadToday or 1
return(bs==3 and 34 or bs==2 and 31 or 28)+(bs>0 and i.tempo=='hard'and j and j.loadToday and 2 or 0)end
local function cU(b,j)local cI=i.dailyBurn(j)j.loadToday=nil
local I=0
local as=a.Jobs and a.Jobs.current
local cd=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if cd then I=29
elseif p.S(a.hero)and b.cash>=2 then
local aL=i.foodPlan
local co=(8-a.weekday())%7+1
if aL>2 and b.cash<aL*co then aL=b.cash>=4*co and 4 or 2 end
local cS=a.Events and a.Events.foodExtra()or 0
local ad=E(b.cash,aL+cS)b.cash=b.cash-ad
j.foodSpent=j.foodSpent+ad
I=cx[aL]or 31
if aL>=7 then b.mood=B((b.mood or 60)+4,0,100);b.stress=t(0,(b.stress or 0)-2)end
elseif(b.rations or 0)>0 then
b.rations=b.rations-1;I=40
elseif as and p.S(a.hero)and(as.owed or 0)+2<=as.weeklyPay*(as.shiftsDone or 0)/5 then
as.owed=(as.owed or 0)+2;I=31
j.note=c('�sLA�W:RK M�.')
elseif p.S(a.hero)and b.satiety<45 then
I=26;b.mood=B((b.mood or 60)-4,0,100);b.stress=E(100,(b.stress or 0)+2)j.note=(p.city(a.hero)or{}).class==1 and c('�p*A�s&FGZ�A�� Y�ZV.')or c('Е���@pSQU~DWZ& �GPErWS�.')
end
if not as and not cd and p.S(a.hero)and b.cash<20 and(a.elapsed or 0)>=(b.poorDay or 0)then
b.poorDay=(a.elapsed or 0)+14
j.stopReason=c('�eA[�YGBJ@dVH�O&�Мz�G��@�H�FD^X��R��GB[�AzI�X.')
end
b.satiety=B(b.satiety-cI+I,0,100)if I==0 and b.satiety<30 then
j.stopCode='hunger'j.stopReason=c('ЕDI=�&=KA=GA�Z.')end
end
function i.passNight(j,aX)local b=a.person
if not b or not b.alive then return'dead'end
j=j or i.acc or aw(b)local d,g=a.Items,a.Jobs
n.emit('day_step',b,j)if b.cash<4 and a.Biz then for H,T in ipairs(a.Biz.firms)do if T.cash>=15 then T.cash=T.cash-10;b.cash=b.cash+10;break end end end
cU(b,j)if d and d.lease then
local dw=(d.lease.weekly or 8)/7.0
d.accrueRentNight()j.rentAccrued=j.rentAccrued+dw
end
local bi=aX or(i.shelterInfo(b))local bL=bi=='open'and p.city(a.hero)if bL and not bL.ghost and b.cash>=2 then
local bX=bL.class>=3 and b.cash>=3 and 3 or 2
b.cash=b.cash-bX;j.rentAccrued=j.rentAccrued+bX;bi='dorm'j.note=j.note or c('�LA�UH�OSC*�&�Мz�G�Ж*��')end
local ah=b.health
r.sleepNight(b,bi)if b.alive and b.health<35 and ah>b.health and not j.stopReason and(a.elapsed or 0)>=(b.weakDay or 0)then
b.weakDay=(a.elapsed or 0)+7
j.stopCode='ill';j.stopReason=c('З]C[�Y&')..y(b.health)..c('H���RJGsBA�.')
end
local ds,bu,dx=a.future(1)local dz=a.year
a.day=ds;a.date(bu);a.year=dx;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
j.daysLived=j.daysLived+1
if b.alive and a.current()==(b.m or 7)and a.day==(b.day or 1)then r.birthday(b)end
if a.year>dz then n.emit('year_end',a.year)end
if b.alive and a.weekday()==1 then
if g and g.current then j.earned=j.earned+g.closePayWeek(j)end
n.emit('week_end',b,j)end
if not b.alive then i.die(j);return'dead'end
if j.stopReason then return'paused'end
return'ok'end
i.finishDayEvening=i.passNight
function i.die(j)j=j or{}j.stopReason=c('ЖIF^upL.')i.remainingDays,i.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if n.screens.bio_end then a.screen='bio_end'end
end
function i.travel(ae,aX,j)local b=a.person
j=j or aw(b)ae=t(1,y(ae))local b7=aX=='ride'and 24 or 22
while(a.hour or 8)+ae>=b7 do
ae=ae-(b7-(a.hour or 8))if i.passNight(j,aX)=='dead'then return false,j end
if aX=='ride'then ae=ae-8 end
if ae<=0 then ae=0;break end
end
a.hour=E(22,(a.hour or 8)+t(0,ae))return b.alive,j
end
function i.restDay()local b=a.person
local j=aw(b)b.stress=t(0,(b.stress or 0)-12)b.mood=B((b.mood or 50)+6,0,100)
local aC=a.Jobs and a.Jobs.current
if aC and a.weekday()<=5 then aC.lastShiftDay=a.elapsed end
return i.passNight(j)end
function i.stepOneDay(j)local b=a.person
if not b or not b.alive then return'dead'end
j=j or aw(b)n.emit('morning',b,j)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return i.passNight(j,'dorm')end
if(b.illness or 0)>=2 then
j.stopCode='ill'j.sickDays=(j.sickDays or 0)+1
local s=i.passNight(j)if s~='dead'and(b.illness or 0)>=2 then
j.stopReason=c('�dQE�dASH��eRJ *ATD�.')
return'paused'end
return s
end
local cp=a.weekday()local g=a.Jobs
if g and g.current and cp<=5 and g.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local f=p.Cities()[g.current.cid]if f and#f.cells>2 and b.cash>=1 and p.S(a.hero)==g.current.cid then
b.cash=b.cash-1;j.transitSpent=j.transitSpent+1
end
j.loadToday=g.current.load
local cv,bE=g.workShift(i.tempo)j.daysWorked=j.daysWorked+(cv or 0)if(cv or 0)==0 then j.loadToday=nil end
if bE=='event'and g.pendingEvent then
return'event'elseif type(bE)=='string'then
j.stopCode=(b.illness or 0)>0 and'ill'or'exhausted'j.stopReason=bE
b.stress=t(0,(b.stress or 0)-8)return i.passNight(j)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif cp>=6 then
b.stress=t(0,(b.stress or 0)-12)b.mood=B((b.mood or 50)+6,0,100)end
return i.passNight(j)end
local function aD(j,dQ)i.lastReport=j;i.acc=nil;a.busySub=nil
local b=a.person
if not b.alive then a.screen=n.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif dQ then a.screen='week_report'else
local function m(ax,ah)local G=y(ax-(ah or ax));return(G>=0 and'+'or'')..G end
a.err=j.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..c(' ')..m(b.cash,j.startCash)
..c(' jYFDI')..m(b.energy,j.startEnergy)..c(' j�I')..m(b.satiety,j.startSatiety)..(j.daysWorked>0 and c(' j[@J@X')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=p.S(a.hero)and'place'or'map'end
end
end
i.afterTurn,i.newLedger=aD,aw
function i.resolveShiftChoice(bS)n.tx(function()if bS then bS()end
local j=i.acc or aw(a.person)i.acc=j
local az=i.passNight(j)if az=='paused'or az=='dead'then aD(j,true);return end
if i.remainingDays>0 then i.advanceTurn()else aD(j,j.daysLived>1)end
end)end
function i.advanceTurn(c9)local b=a.person
if not b then return end
if not b.alive then i.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
n.tx(function()local dd=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local aA=c9 or(i.remainingDays>0 and i.remainingDays)or(dd and 7 or 1)local j=i.acc or aw(b)i.acc=j
a.weekTempo=i.tempo
a.cancel=nil
for m=1,aA do
a.busySub=c(' ')..m..c('  ')..aA
a.pause(6)local az=i.stepOneDay(j)if az=='event'then
if aA>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()az=i.passNight(j)else
i.remainingDays=aA-m
a.screen='shift_event'return
end
end
local dF=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if az=='paused'or az=='dead'or dF then
i.remainingDays=b.alive and t(0,aA-m)or 0
aD(j,true)return
end
if a.cancel then
a.cancel=nil
i.remainingDays=0
if m<aA then j.note=c('�DUeEh.')end
aD(j,true)return
end
end
i.remainingDays=0
aD(j,aA>1 or j.daysLived>1)end)end
function i.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function cZ()local a6=a.Jobs and a.Jobs.pendingEvent
if not a6 then a.screen='place';return end
a.header(a6.title)local k=a.wrap(a6.desc,82,442,26)for ap,b9 in ipairs(a6.opts)do
a.btn(8,t(250,k+20)+(ap-1)*76,464,68,b9[1],function()i.resolveShiftChoice(b9[2])
end)end
end
function i.diagnose(b,o)local dN,aW,aN=i.shelterInfo(b)local aY=i.shiftEnergyCost()local h=p.S(a.hero)if(b.illness or 0)>=1 or(o and o.stopCode=='ill')then
local b1=(b.meds or 0)>0
return{title=c('�УЖ�� ЛЕЧЕ�ИЕ: ')..r.illName(b.illness),
body=c('БW�I@O�]CA*H��B[�YK&�eRJ *ATD�.'),btn=b1 and c('�i�ITD�')
or c('� '),act=function()if b1 then
n.tx(function()b.meds=b.meds-1;b.illness=t(0,(b.illness or 1)-1);r.heal(b,8)end)else
a.screen='clinic'end
end}end
if dN=='open'and(aY>aN or b.energy<50 or(o and o.stopCode=='exhausted'))then
return{title=c('�РИЧИ�А И�Т�ЩЕ�ИЯ: �ЕТ ЖИЛЬЯ!'),body=c('�   �:   �  24 ,    '..t(32,aY)..'. � .'),
btn=h and c('� �')or c('� '),act=a.go(h and'housing'or'map'),}end
if(o and o.stopCode=='exhausted')or b.energy<40 or(aY>0 and aY>aN)then
local bq=(i.tempo=='hard')return{title=bq and c('И�Т�ЩЕ�ИЕ: �ЛИШ��М ТЯЖЁЛЫЙ ТЕМ�!')
or c('ФИЗИЧЕ��АЯ У�ТАЛ��ТЬ (МАЛ� Б��Р��ТИ)'),body=bq
and c('�   '..aY..' ,   � '..aN..'. Т   .')
or c('Б  : '..b.energy..'  100. �  ,     .'),btn=bq and c('��w A�P�')
or c('� '),act=function()n.tx(function()i.tempo='normal';a.weekTempo='normal'i.restDay()end)end}end
if b.satiety<38 then
return{title=c('�Е��Е�А�ИЕ РЕЖЕТ �ИЛЫ И З��Р��ЬЕ!'),body=c('� '..b.satiety..'  100. Г     .'),btn=(h and b.cash>=2)and c('�us��DWZ~j$2G45 ')or c('ИOI��s'),
act=function()if h and b.cash>=2 then
if i.spend(45)then n.tx(function()b.cash=b.cash-2;b.satiety=B(b.satiety+42,0,100);b.mood=B((b.mood or 60)+5,0,100)end)end
else
i.foodPlan=t(4,i.foodPlan);a.screen='week_plan'end
end}end
if(b.stress or 0)>=58 then
return{title=c('�Ы����Е �А�РЯЖЕ�ИЕ / �ЫГ�РА�ИЕ ('..(b.stress or 0)..'/100)'),body=c('�Nd[sQ&MC70 X�AJDK�Cse=H�+KG *A�Y�.'),
btn=c('�tMy�N�'),act=a.go('nerves'),}end
return{title=c('�АМ�ЧУ��Т�ИЕ � ��РМЕ — М�Ж�� �ЕЙ�Т���АТЬ'),body=c('� ('..aW..', +'..aN..' )   � . �: Б =    · � =  · � = / · Б = .'),btn=nil,act=nil,}end
function i.balance(b)local H,dr,I=i.shelterInfo(b)local ad=i.shiftEnergyCost()
if b.satiety<25 then I=U(I*0.65)end
return I-ad,dr,I,ad
end
local function c0()local b=a.person
a.header(c('���=�'))local e=a.Jobs and a.Jobs.current
local cs=(e and e.weeklyPay or 0)+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)
local am=(a.Items and a.Items.lease and a.Items.lease.weekly)or 0
local a7=a.Events and a.Events.foodExtra()or 0
local ct=(i.foodPlan+a7)*7
local aQ=0
for H,b3 in ipairs(a.EduLaw and a.EduLaw.loans or{})do if b3.principal>0 then aQ=aQ+b3.weeklyPay end end
local aj=cs-am-ct-aQ
a.bold(16,76,c('ЗB=��&')..(aj>=0 and'+'or'')..a.dollars(aj),448,24)a.text(16,110,c(' ')..a.dollars(cs)..c(' · � ')..a.dollars(am)..c(' ·  ')..a.dollars(ct)..(aQ>0 and(c(' ·  ')..a.dollars(aQ))or''),448,17)
local function ck(k,dW,bw,a4,dM)a.bold(16,k,dW,448,18)for ap,af in ipairs(bw)do
local G=8+(ap-1)*157
a.btn(G,k+26,150,60,af[2],function()dM(af[1])end)if af[1]==a4 then a.box(G+3,k+29,144,54);a.ink(G+6,k+78,138,5)end
end
end
ck(146,c('�tJ@P'),{{'mentor',c('У')},{'normal',c('�')},{'hard',c('��FU')}},i.tempo,function(u)i.tempo=u;a.dirty=true end)
a.text(16,236,i.tempo=='mentor'and c('X�tJD�KD�GLZC-10%')or i.tempo=='hard'and c(' +15%, � ')or c('uUCLZCADL�'),448,17)
ck(268,c('�tSP�(�e)'),{{2,c('� $')..(2+a7)},{4,c('� $')..(4+a7)},{7,c('� $')..(7+a7)}},i.foodPlan,function(u)i.foodPlan=u;a.dirty=true end)local bN,aW,I,ad=i.balance(b)
a.line(14,368,466,368)a.bold(16,378,c('ХPK�*')..': '..(bN>=0 and c('')or c('')),448,20)local V=c('�: ')..aW..c(',  � +')..I..(ad>0 and(c('G[oJ�')..ad)or'')..'. '
if bN<0 then V=V..(I<=24 and c('�XLBXSC�qX WZ.')or c('� .'))end
a.wrap(V,408,444,25,3)local br=i.remainingDays
if br>0 then
a.btn(8,490,464,58,c('��Nh�CO&')..br,function()i.advanceTurn(br)end)
end
a.btn(8,556,228,64,c('�'),function()i.advanceTurn(7)end)a.btn(244,556,228,64,c('М�'),function()a.confirm(c('�F�30 =~M?'),c('�dVC�Eэ+q��H�w^�US��G��S�RU&W�GWG�G�OC[J@.'),function()i.advanceTurn(30)end,c('�F���'))
end)a.bottom(a.go('deals'))end
local function c1()local o=i.lastReport;local b=a.person
if not o then a.screen='deals';return end
o.seen=true
a.header(c('И: ')..o.daysLived..c(' .'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local k=78
if o.stopReason then k=a.wrap(o.stopReason,k,444,28,4)+6;a.line(14,k,466,k);k=k+8
elseif o.note then k=a.wrap(o.note,k,444,26,2)+6 end
local aj=b.cash-(o.startCash or b.cash)a.bold(16,k,a.dollars(b.cash)..'  ('..(aj>=0 and'+'or'')..a.dollars(aj)..')',448,26)
k=k+38
local N={}if o.daysWorked>0 then N[#N+1]=c(': ')..o.daysWorked end
if o.earned>0 then N[#N+1]=c(' ')..a.dollars(o.earned)end
if(o.bizProfit or 0)~=0 then N[#N+1]=c('�� �E')..a.dollars(o.bizProfit)end
if o.foodSpent+o.transitSpent>0 then N[#N+1]=c('sBA]B')..a.dollars(o.foodSpent+o.transitSpent)end
if o.rentAccrued>=1 then N[#N+1]=c('� ')..a.dollars(y(o.rentAccrued))end
if(o.family or 0)~=0 then N[#N+1]=c(' ')..(o.family>0 and'+'or'')..a.dollars(o.family)end
if(o.tax or 0)>0 then N[#N+1]=c(' ')..a.dollars(o.tax)end
if#N>0 then k=a.wrap(table.concat(N,' · '),k,444,25,3)+6 end
if o.craftId then
local m=r.craftLevel(b,o.craftId)-(o.startCraft or 0)if m>0 then a.text(16,k,r.craftName(o.craftId)..' +'..m..' ('..r.craftLevel(b,o.craftId)..'/100)',448,19);k=k+30 end
end
local function F(dl,ax,ah,cE)a.text(16,k,dl,130,20)a.box(150,k+4,180,16)local T=B(y(176*ax/100),0,176)if T>0 then a.ink(152,k+6,T,12)end
local m=y(ax-(ah or ax))a.bold(340,k,y(ax)..(m~=0 and('  '..(m>0 and'+'or'')..m)or'')..(cE and'  !'or''),126,19)
k=k+32
end
k=k+4
F(c('З'),b.health,o.startHealth,b.health<35)F(c('Б'),b.energy,o.startEnergy,b.energy<25)F(c('�'),b.satiety,o.startSatiety,b.satiety<35)F(c('�'),b.stress or 0,o.startStress,(b.stress or 0)>=60)
if o.diary and k<420 then k=a.wrap(c('И =OT&')..o.diary,k+6,444,23,4)end
local aR=i.diagnose(b,o)if aR.btn and aR.act and b.alive then
k=a.wrap(aR.body,k+8,444,23,4)+8
a.btn(8,E(k,560),464,60,aR.btn,aR.act)elseif a.Facts and k<510 then a.line(14,k+14,466,k+14);a.wrap(a.Owner.news()or a.Alive.news()or c('А XVC��? ')..a.Facts.line(),k+24,444,24,4)end
if i.remainingDays>0 and b.alive then
a.btn(8,640,464,58,c('Ж�LG�L�I=&')..i.remainingDays,function()i.advanceTurn(i.remainingDays)end)end
a.bottom(function()a.UI.resume()end,c('З'))
end
function i.pack()return table.concat({i.tempo,i.foodPlan,i.remainingDays},':')end
function i.reset()i.tempo,i.foodPlan,i.remainingDays,i.acc,i.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function i.unpack(X)
i.reset()if not X or X==''then return end
local bI,da,dI=X:match('^([^:]+):(%d+):(%d+)$')if bI then i.tempo=bI;i.foodPlan=tonumber(da)or 4;i.remainingDays=tonumber(dI)or 0;a.weekTempo=bI end
end
a.Week=i
n.reg('time_week',{advanceTurn=i.advanceTurn,
stepOneDay=i.stepOneDay,pack=i.pack,unpack=i.unpack,deal_cards=function(ac)ac[#ac+1]={c('���=�&w As'),a.go('week_plan')}if i.lastReport then ac[#ac+1]={c('��sO~S'),a.go('week_report')}end
end,screens={shift_event=cZ,week_plan=c0,week_report=c1,},})
end
do
local a=n.V
local U,E,t,y,B=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,bm,bM,bA=a.L,a.esc,a.unesc,a.roll
local p,W,an,r=a.World,a.Civic,a.Know,a.Hero
local aO={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{112,'trd',1,'Оператор на телефоне','Call centre operator',0.86,2,1,8,9},{113,'trd',3,'Разработчик приложений','App developer',2.20,3,1,60,22},}local cA={{72,0,2100,2,{'Г�y~pz'},2},{73,1908,1931,2,{'�'},2},{74,0,2100,3,{'Г�y~P'},2},{75,0,2100,3,{'Г�y~P'},2},
{76,0,2100,1,{'�FYD�'},1,'water'},{77,0,2100,2,{'�FYD�'},1,'water'},{78,1830,2100,1,{'ГW�T^'},1,'ore'},{79,1830,2100,1,{'ГW�T^'},2,'ore'},
{80,1860,2100,3,{'Э�UC�F'},2},{81,1840,2100,1,{'ЖQ�X^]'},1,'station'},{82,1850,2100,1,{'�VNX�~'},2,'farm'},{83,1880,2100,1,{'� '},2,'farm'},{84,0,2100,2,{'Г�O�B��i��'},1},{85,1907,2100,2,{'Т+@p�~'},1},{86,1900,2100,2,{'� '},1},{87,0,2100,3,{'Б�E�YZ'},2},
{88,0,2100,1,{'�MX^T'},1},{89,0,2100,2,{'А'},1},{90,0,1985,2,{'Тф'},1},{91,1924,2100,2,{'Р�'},2},{92,0,1990,1,{'М'},1,'water'},{93,0,2100,2,{'МQX^DNT'},1},{94,0,2100,1,{'Г��~p'},1},{95,1870,2100,2,{'М~�UD'},2,'ore'},
{96,1860,2100,3,{'Бh^y�J'},2},{97,1925,2100,3,{'Бh^y�J'},2},{98,1840,2100,2,{'Б'},2},{99,1870,2100,2,{'�JZCu�z�'},2},{100,1890,2100,2,{'Б�E=�'},2},{101,1905,2100,3,{'Р�UC�F'},2},{102,1920,2100,3,{'� ф'},2},{103,1930,2100,2,{'Б-�'},2},
{104,1900,2100,3,{'АSpT^LP'},2},{105,1900,2100,3,{'А�NUCu�z�'},2},{106,0,2100,2,{'РzJ��ЦeJ��'},1},{107,1985,2100,2,{'�ф'},1},{108,0,2100,2,{'�'},1},{109,1880,2100,3,{'РzJ��ЦeJ��'},1},{110,1890,2100,2,{'��B��'},1},{111,1950,2100,2,{'ТJMX^y�J'},2},
{112,1988,2100,2,{'ТQф�~�e'},2},{113,2008,2100,3,{'� '},2},{69,0,2100,1,{'�Y ]�'},2,'plant'},{70,0,2100,1,{'�Y ]�'},2,'plant'},{71,0,2100,2,{'�Y ]�'},2,'plant'},
{25,1892,2100,2,{'Г��CэFV'},1},{26,1892,2100,1,{'Г��CэFV'},1},{27,1905,2100,2,{'Э�'},2},{28,1880,2100,2,{'�'},1},{29,1880,2100,1,{'�'},1},{30,1890,2100,2,{'�'},1},
{31,0,1938,1,{'И��~p'},1},{32,1912,2100,1,{'А'},1},{33,1914,2100,2,{'А '},1},{34,1912,2100,1,{'ГJ ADNT'},1},{35,1840,1975,1,{'ЖQ�X^]'},1,'station'},{36,1840,2100,1,{'ЖQ�X^]'},1,'station'},
{37,0,2100,1,{'Б'},1},{38,0,2100,1,{'�'},1},{39,0,2100,3,{'РzJ��ЦeJ��'},1},{40,0,2100,1,{'�FSQX^Q'},1},{41,0,2100,1,{'�FSQX^Q'},1},{42,0,2100,2,{'�FSQ�~z'},2},{43,1950,2100,3,{'�FSQ�~z'},1},{64,0,2100,3,{'�FUC�F'},2},
{44,1920,2100,2,{'М'},1},{45,1895,1985,2,{'ТQфX^D�'},2},{46,1926,1990,1,{'�+DNT'},2},{47,1956,2100,2,{'Т'},2},{48,1908,2100,2,{'�'},1},{49,1865,2100,2,{'Ф'},2},{50,0,2100,1,{'�'},1},{51,1800,2100,1,{'�'},1,10},
{52,1850,2100,2,{'�X^�D'},1,11},{53,1850,2100,1,{'У�DtM��'},2,4},{54,0,2100,1,{'Б�'},1,3},{55,1860,2100,1,{'Б�'},2,3},{56,0,2100,2,{'А'},2},{57,1890,2100,2,{'�'},2},{58,1965,2100,3,{'��SQ�~�e'},2},{59,1992,2100,2,{'У '},2},{60,1925,2100,2,{'Аэ'},2,'air'},
{61,0,2100,1,{'Ш'},1,'ore'},{62,0,2100,1,{'Р� '},1,'water'},{63,0,2100,1,{'Л'},1,'wood'},{65,0,2100,2,{'Б'},2},{66,0,2100,1,{'�'},1},{67,1870,2100,2,{'УJOCM��'},2,4},{68,1900,2100,2,{'�eUC*�'},2},
}local function dY(f,F)if not F then return true end
if F=='plant'then return(f.now or 0)>0 end
if type(F)=='number'then return f.services and f.services[F]and f.services[F].open>0 end
if F=='station'then return f.station end
if F=='air'then return f.air end
for H,D in ipairs(f.cells)do
if F=='ore'and p.oreAt(D)or F=='wood'and p.B(D)==1 or F=='farm'and(p.farmAt(D)or f.class==1)then return true end
for m=1,6 do
local J=p.near(D,m)if J and(F=='farm'and p.farmAt(J)or F=='ore'and p.oreAt(J)or F=='water'and p.W(J)~=nil or F=='wood'and p.B(J)==1 and p.W(J)==nil)then return true end
end
end
return false
end
local cy={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local g={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function g.role(x)return aO[x]or aO[1]end
function g.craftForCityPlant(f)return cy[f and f.items and f.items[1]or 1]or 3 end
function g.grade(v)return(v<=1 and v or 1+(v-1)*0.5)*0.85 end
function g.effectivePay(b,cF,a3)local bP=r.craftWageBonusPct(b,a3)return y(cF*(1.0+bP/100.0)),bP
end
function g.tierLabel(bG)if bG>=4 then return c('РZYSQI(4/4)')
elseif bG==3 then return c('��~�LD (3/4)')elseif bG==2 then return c('�� (2/4)')else return c('� (1/4)')end
end
function g.listVacancies(h,bR,cf)local f=p.Cities()[h]
if not f or f.ghost then return{}end
local bO=W.meanWeeklyWage(f)if not bO then return{}end
local b=a.person
local Q=W.econState and W.econState(f)or{id='stable',mult=1.0,ratio=0.85}local dP=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(Q.mult or 1.0)
local cr=U((a.elapsed or 0)/7)local av={}local cV=a.Items and t(3,y((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local c8=math.ceil((14+cV+(#f.cells>2 and 5 or 0))*1.1)local function A(cj,c7,cO,cP,aE)
if bR and bR~=aE then return end
local o=aO[cj]if o[3]>1 and a.Days and a.Days.shut(h)then return end
local a3=cO or o[10]local cg=t(c8+(o[3]-1)*4,y(bO*g.grade(o[6])*dP))local d1,cC=g.effectivePay(b,cg,a3)
av[#av+1]={cid=h,roleId=cj,craftId=a3,tier=o[3],cat=aE,title=cP or c(o[4],o[5]),employer=c7,basePay=cg,weeklyPay=d1,bonusPct=cC,reqEdu=o[7],load=o[8],thresh=o[9]}end
if f.class==1 or p.farmAt(f.cells[1])then A(1,c('МzUCD�'),8,nil,1)end
if p.B(f.cells[1])==3 or f.class>=2 then
A(3,c('�eX^DNT'),1,c('�-'),1)end
if f.services and f.services[18]and f.services[18].open>0 then A(2,c('Г�T^�'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local H,cm=W.shopProfile(f,1)A(4,cm,9,nil,1)if f.class>=2 then A(6,cm,9,nil,1)end
end
if f.now>0 then
local aP=g.craftForCityPlant(f)local ay=p.product(f,1)..' №1'A(3,ay,aP,r.craftName(aP)..c(' ()'),1)
A(5,ay,aP,r.craftName(aP),1)if f.now>=2 then A(7,ay,aP,nil,1)end
end
if f.class>=2 or f.now>0 then
A(10,c('ТpZ^y�J'),11,nil,2)A(20,c('Рs�RzOT'),15,nil,2)end
if f.now>0 then
local ay=p.product(f,1)..' №1'
A(11,ay,11,nil,2)if f.now>=2 then A(8,ay,6,nil,2);A(9,ay,6,nil,2)end
if f.class>=3 then A(12,c('Г�y~'),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
A(13,c('Г�T^�O�'),12,nil,2)
A(14,c('Г�T^�O�'),12,nil,2)if f.class>=3 then A(15,c('Г�T^�O�'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
A(16,c('Г�T^W'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
A(17,c('УO�SV'),13,nil,2)end
if f.class>=2 then
A(18,c('�X^LP'),14,nil,2)if f.class>=3 then A(19,c('�F�JB]�'),14,nil,2)end
end
A(21,c('РPBAJh'),16,nil,3)if f.class>=2 then
A(22,c('АJKJ�'),16,nil,3)A(23,c('�i�X^эJ'),16,nil,3)end
if f.class>=3 then
A(24,c('МDJK]�'),16,nil,3)
end
local dq=U((a.elapsed or 0)/28)for v,ak in ipairs(cA)do
if a.year>=ak[2]and a.year<=ak[3]and f.class>=ak[4]and dY(f,ak[7])and(cf or bA(h*29+ak[1],dq+61,100)<=(f.class>=3 and 50 or 42))then
A(ak[1],c(ak[5][1],ak[5][2]),nil,nil,ak[6])end
end
if cf or Q.id=='boom'then return av end
local M={}local dE=y((Q.ratio or 0.8)*100)for di,u in ipairs(av)do
local l=bA(h*43+u.roleId*7+di,cr+301,100)if l<=dE then M[#M+1]=u end
end
if#M==0 and#av>0 and(f.now or 0)>0 then
M[1]=av[(cr%#av)+1]
end
return M
end
function g.findRegionalLeads(db,dH)local aa={}local dg,dh=p.xy(a.hero)for h,D in ipairs(p.Cities())do
if h~=db and not D.ghost then
local Q=W.econState and W.econState(D)or{id='stable',tag=''}if Q.id~='decline'then
local _=g.listVacancies(h,dH,false)if#_==0 then _=g.listVacancies(h,nil,false)end
if#_>0 then
local a5={}for H,u in ipairs(_)do
if not a.person or(a.person.edu or 1)>=(u.reqEdu or 1)then a5[#a5+1]=u end
end
local by=#a5>0 and a5 or _
table.sort(by,function(O,P)return O.weeklyPay>P.weeklyPay end)local z=by[((h-1)%E(3,#by))+1]local cQ,cR=p.xy(D.cells[1])local bU=t(5,(math.abs(dg-cQ)+math.abs(dh-cR))*5)local ad=p.routeCost(D.cells[1])or(bU*3)local de=(D.services and D.services[2]and D.services[2].open>0)and true or false
local dV=Q.id=='boom'and 220 or Q.id=='stable'and 120 or 40
aa[#aa+1]={cid=h,city=D,hex=D.cells[1],distKm=bU,econId=Q.id,econTag=Q.tag,count=#_,sample=z,hasUni=de,score=dV+z.weeklyPay-U(ad*0.8),}end
end
end
end
table.sort(aa,function(O,P)return O.score>P.score end)return aa
end
function g.findPromotion()local e=g.current;local b=a.person
if not e or not b or(e.weeksWorked or 0)<2 then return nil end
local cB=g.listVacancies(e.cid,nil,true)local z=nil
for H,u in ipairs(cB)do
if u.craftId==e.craftId and(u.tier or 1)>(e.tier or 1)and u.weeklyPay>e.weeklyPay then
local S=g.evaluate(b,u)if S and(not z or u.weeklyPay>z.weeklyPay)then z=u end
end
end
return z
end
function g.evaluate(b,q)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,c('Мэ f�J@�EX.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,c('�dM DJ.')end
if(b.health or 90)<n.cfg.healthHeavyLock and q.load==3 then
return false,0,c('�T&]COC30 ^�E��')end
if(b.edu or 1)<q.reqEdu then
local dt=q.reqEdu==4 and c('�e + O�SVB(4/4)')or q.reqEdu==3 and c('�e Ws/*�C(3/4)')
or c('�e ��~PzK(2/4)')return false,0,c('�: ')..dt
end
local F=q.tier==4 and 208 or q.tier==3 and q.reqEdu>=3 and 78 or q.tier==3 and 40 or 0
local cl=(b.weeksExp or 0)+t(0,r.age(b)-22)*26
if cl<F then
return false,0,c('�T&�e DG�� =�&')..(F-cl)end
local cN=r.craftLevel(b,q.craftId or 3)local dj=r.brainy(q.craftId)and((b.stats and b.stats[4]or 5)*2)or(q.load or 1)>=3 and(b.stats and b.stats[1]or 5)or(b.stats and b.stats[3]or 5)
local dR=E(35,y(t(b.skills and b.skills.work or 5,cN)*0.5)+dj)local bW=E(25,(b.weeksExp or 0)*3)local c3=E(15,((b.edu or 1)-1)*5)local bc=(b.hasRec and 15 or 0)if b.vet and b.vet.w==1 and(q.craftId==24 or q.craftId==16)then bc=bc+8 end
local cJ=B((b.stats and b.stats[5]or 5)*2-4,0,16)+B(U(a.Odds.fame(q.cid)/10),-8,6)
local dU=bA(q.cid*31+q.roleId,(a.elapsed or 0)+500,8)-4
if r.trait(b,'record')and(q.craftId==14 or q.craftId==16 or q.craftId==24 and q.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,c('�T&r����BfNKAY.')
end
local bz=q.craftId==9 or r.brainy(q.craftId)local cn=(bz and a.Items and a.Items.hasItem(4))and 6 or 0
local ai=a.Goods and E(4,a.Goods.bonus('job'))or 0
if bz and(b.weeksExp or 0)<26 then
if r.trait(b,'scar')then ai=ai-5 end
if r.trait(b,'deaf')and not(a.Items and a.Items.hasItem(16))then ai=ai-6 end
if r.trait(b,'record')then ai=ai-8 end
elseif r.trait(b,'record')and(b.weeksExp or 0)<26 then ai=ai-4 end
local be=dR+bW+c3+bc+cJ+dU+cn+ai
if q.thresh>0 and be<q.thresh then
local bH=bc==0 and c('�+��+e��')or bW<12 and c('� ')or c('��e X�')
if bz and cn==0 then bH=bH..c(' *A�Z~yD�')end
return false,be,c('� : ')..be..c('   ')..q.thresh..'. '..bH..'.'end
return true,be,c('�iK[WUD!')
end
function g.begin(b,h,dy)if a.noJob or g.current or a.rollHero(100)>dy then return false end
local z,bK
for H,q in ipairs(g.listVacancies(h,nil,true))do
if q.tier<=3 and g.evaluate(b,q)then
local J=r.craftLevel(b,q.craftId or 3)*2+(b.lastCraft==q.craftId and 30 or 0)+q.tier*4+a.rollHero(22)-(b.familyTier==3 and(b.edu or 1)>=2 and(q.load or 1)>=2 and 45 or 0)
if not bK or J>bK then z,bK=q,J end
end
end
if not z then return false end
local J=4+a.rollHero(B((r.age(b)-17)*12,6,180))g.current={cid=z.cid,roleId=z.roleId,craftId=z.craftId or 3,posTitle=z.title,tier=z.tier or 1,employer=z.employer,basePay=z.basePay or z.weeklyPay,
weeklyPay=z.weeklyPay,hireDay=(a.elapsed or 0)-J*7,shiftsDone=0,weeksWorked=J,load=z.load,leaveUntil=0,idle=0,raises=0}b.job,b.jobTitle=z.roleId,z.title..' · '..z.employer
if J>=26 then b.hasRec=true end
an.record(h,'jobs',z.title..' $'..z.weeklyPay..c('/'),z.employer,true)
a.log(c('Р'),c('�Cz&')..z.title..' ('..z.employer..', $'..z.weeklyPay..c('/).'))return true
end
function g.apply(q)local b=a.person
local S,H,V=g.evaluate(b,q)if not S then return false,V end
return n.tx(function()local dO=g.current and g.current.lastShiftDay
if g.current then g.quit(g.current.cid==q.cid and g.current.employer==q.employer)end
g.current={lastShiftDay=dO,cid=q.cid,roleId=q.roleId,craftId=q.craftId or 3,
posTitle=q.title,tier=q.tier or 1,employer=q.employer,basePay=q.basePay or q.weeklyPay,weeklyPay=q.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=q.load,leaveUntil=0,idle=0,raises=0,}b.job=q.roleId
b.jobTitle=q.title..' · '..q.employer
an.record(q.cid,'jobs',q.title..' $'..q.weeklyPay..c('/'),q.employer,true)a.lastMsg=c('�d��&')..q.title..' ($'..q.weeklyPay..c('/)')if a.log then a.log(c('Р'),c('У  : '..q.title..' ('..q.employer..', $'..q.weeklyPay..'/).'))end
return true
end),V
end
function g.quit(dK)local e=g.current;local b=a.person
if not e or not b then return 0 end
if not dK and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local bV=y(e.weeklyPay*E(5,e.shiftsDone or 0)/5)b.cash=b.cash+bV
g.current=nil
b.job=nil;b.jobTitle=nil
g.pendingEvent=nil
a.dirty=true
return bV
end
function g.guardLeaveTown(bk,ce)local e=g.current
local cT=bk and p.S(bk)or nil
if not e or cT==e.cid or(a.elapsed or 0)<(e.leaveUntil or 0)then
return ce()end
g.leaveCallback=ce
g.leaveDestName=p.shortPlace(bk)a.err=nil
a.screen='job_leave'return false
end
local function cX()local e=g.current;local b=a.person
if not e or not g.leaveCallback then a.screen='map';return end
local c2=y(e.weeklyPay*E(5,e.shiftsDone or 0)/5)a.header(c('�@BNK��!'))a.card(8,72,464,128)a.bold(16,82,(e.posTitle or c('�'))..' ('..e.employer..')',444,19)a.wrap(c('�     э  ($'..e.weeklyPay..'/). �       '..g.leaveDestName..'  :'),114,444,21)a.btn(8,224,464,68,c('У,  � (+$'..c2..')  '),function()
local bj=g.leaveCallback;g.leaveCallback=nil
a.screen='map'n.tx(function()g.quit()end)bj()end)local bQ=(e.weeksWorked or 0)>=1 or(e.tier or 1)>=2 or b.hasRec
a.btn(8,304,464,68,bQ and c('��I@t� Pd[7 =~AP')
or c('�t— MC��~MU~=�'),function()if not bQ then a.err=c('�J@C@^d1 =�� ^@T');return end
local bj=g.leaveCallback;g.leaveCallback=nil
a.screen='map'n.tx(function()e.leaveUntil=(a.elapsed or 0)+7 end)bj()end)a.btn(8,384,464,64,c('�DP���C(@OIM��)'),function()g.leaveCallback=nil;a.screen='place'end)end
function g.workShift(bF)
local e=g.current;local b=a.person
if not e or not b then return 0,false end
if e.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(e.leaveUntil or 0)and p.S(a.hero)~=e.cid then
return 0,nil
end
local f=p.Cities()[e.cid]if not f or f.ghost or p.S(a.hero)~=e.cid then
g.quit()return 0,c('УWe B=q(df���I�� J@)')end
e.lastShiftDay=a.elapsed
if((b.chronic or 0)>0 or r.trait(b,'lungs'))and e.load==3 and a.rollHero(100)<=10 then
b.illness=t(b.illness or 0,1)return 0,c('�iD T^K���C—�[NhX!')end
local aG=(e.load==1 and 3 or e.load==2 and 5 or 7)+(bF=='hard'and 2 or 0)local bf=aG*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(e)or 0)
if r.trait(b,'lame')and e.load>=2 then bf=bf+6 end
if b.energy-bf<n.cfg.energyStop then
return 0,c('�*UCD�OC—�[�U[^@!')end
b.energy=t(0,b.energy-bf)b.stress=B((b.stress or 0)+(bF=='hard'and 12 or 6)+((e.tier or 1)>=3 and 2 or 0),0,100)
local dc=(b.stress or 0)>=n.cfg.burnoutStress and 0.5 or(bF=='mentor'and 1.5 or 1.0)local a2=e.craftId or 3
local dX=a.Items and((a2<=7 and a.Items.hasItem(5))or(a2==6 and a.Items.hasItem(6)))and 1 or 0
local b4=r.craftLevel(b,a2)local I=t(1,y(2*dc))+dX
if b4>=40 and a.rollHero(100)>(b4>=70 and 30 or 55)then I=0 end
r.gainCraft(b,a2,I)e.weeklyPay=g.effectivePay(b,e.basePay or e.weeklyPay,e.craftId or 3)e.shiftsDone=(e.shiftsDone or 0)+1
if(e.craftId==15 or e.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(e.cid,e.roleId==23 and 2 or 1)end
a.hour=E(22,(a.hour or 8)+8)local b8=a.elapsed or 0
if a.weekday()==3 and not g.pendingEvent and(b8-(g.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
g.lastEventDay=b8
local a8=t(5,y(e.weeklyPay*0.16))
local a9=t(2,y(a8*0.5))local aK=(((g.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
g.lastEventIdx=aK
if aK==1 then
g.pendingEvent={title=c('�F�~oT [�D'),desc=c('� �  ('..e.employer..'). �  �    (+$'..a8..'),    �  .'),opts={{c('�  (+$'..a8..', -'..(aG*2)..' , +7 .)'),function()
n.tx(function()b.cash=b.cash+a8;b.energy=t(0,b.energy-aG*2);a.hour=20
b.stress=B((b.stress or 0)+7,0,100);b.hasRec=true;g.pendingEvent=nil
end)end},{c('� 1  (+$'..a9..',   �)'),function()
n.tx(function()b.cash=b.cash+a9;b.energy=t(0,b.energy-aG)b.stress=B((b.stress or 0)+3,0,100);g.pendingEvent=nil
end)end},{c('�TP�AAZw'),function()n.tx(function()g.pendingEvent=nil end)
end},}}elseif aK==2 then
g.pendingEvent={title=c('�OCD�J'),desc=c('� '..e.employer..'   . Е    —  ,      .'),
opts={{c('� ф (+4  , �, +5 .)'),function()n.tx(function()r.gainCraft(b,e.craftId or 3,4);b.hasRec=true
b.stress=B((b.stress or 0)+5,0,100);g.pendingEvent=nil
end)
end},{c('�   (+2  )'),function()n.tx(function()r.gainCraft(b,e.craftId or 3,2);g.pendingEvent=nil end)end},{c('�OP��E�~U'),function()n.tx(function()g.pendingEvent=nil end)
end},}}elseif aK==3 then
local bn=t(4,y(e.weeklyPay*0.12))g.pendingEvent={title=c('БJ�A/ ���@�'),desc=c('�    . Е  —  ф �   $'..bn..';    —  .'),opts={{c('И  (-14 , +3  ,  +$'..a9..')'),function()
n.tx(function()b.energy=t(0,b.energy-14);b.cash=b.cash+a9
r.gainCraft(b,e.craftId or 3,3);g.pendingEvent=nil
end)end},{c('�   � (+4 .)'),function()n.tx(function()b.stress=B((b.stress or 0)+4,0,100);g.pendingEvent=nil end)
end},{c('А � (  -$'..bn..')'),function()n.tx(function()if a.rollHero(100)<=55 then b.cash=t(0,b.cash-bn)end
g.pendingEvent=nil
end)end},}}elseif aK>=5 then
local function R(f)
return function()n.tx(function()b.cash=t(0,b.cash+(f.cash or 0));b.energy=B(b.energy+(f.en or 0),0,100)b.stress=B((b.stress or 0)+(f.st or 0),0,100);b.mood=B((b.mood or 60)+(f.mood or 0),0,100)b.health=B(b.health+(f.hp or 0),1,100)if f.skill then r.gainCraft(b,e.craftId or 3,f.skill)end
if f.rec then b.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(e.cid,f.fame)end
if f.trust then for H,D in ipairs(an.contacts)do if D.cid==e.cid then D.trust=B((D.trust or 20)+f.trust,0,100)end end end
g.pendingEvent=nil
end)end
end
local df=e.load>=2
local cw={[5]={c('�N�LZ'),c('�BDGDN �K MNVHЛ�AuJ��At�.'),{c('И   (+6 , +6 )'),R{st=6,trust=6,cash=3}},
{c('�  �  (+$4)'),R{cash=4,trust=-3}},{c('�  (+3 )'),R{st=3}}},[6]={df and c('�OtMJO�')or c('� �'),c('ЧQZt+ f�J@PH�eR� J�XEo�.'),
{c('���B� (-16�*G�+e��)'),R{en=-16,rec=true,trust=5}},{c('�    (-6 , +4 )'),R{en=-6,trust=4}},{c('�Q��E�� (-4 ZN)'),R{trust=-4}}},
[7]={c('�F�� J�'),c('Иp�Jh�EMT [zH�LOt@iK[h.'),{c('�  (+6 , +8 )'),R{fame=6,st=8}},
{c('�  (+2 )'),R{st=2}},{c('�  (+$5, -3 )'),R{cash=5,trust=-3}}},[8]={c('�JO�W'),c('��Y^@��K�*H��h��E$3GoBJ�DP.'),
{c('�DP�Ey�B(-$3G-10�*G-12 N�)'),R{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c('��I[�r(-$3G-5 N�)'),R{cash=-3,st=-5,trust=2}},
{c('�   (+6 )'),R{en=6,trust=-1}}},[9]={c('�Z~DUGU�CJ*'),c('�i��U�GAO�fXVGTtr=~J@PHИD��^WD.'),
{c('Р  (-12 , +5 )'),R{en=-12,skill=5}},{c('У  (-5 , +2 )'),R{en=-5,skill=2,trust=2}},{c('�@�M-DF'),R{}}},
}local ao=cw[aK]g.pendingEvent={title=ao[1],desc=ao[2],opts={ao[3],ao[4],ao[5]}}else
g.pendingEvent={title=c('��sOC[J@'),desc=c('� ,   �  �'..e.employer..'�. �ф � ,     ��!'),opts={{c('� � (-12 ,   +$3/!)'),function()n.tx(function()b.energy=t(0,b.energy-12)
if(e.raises or 0)<3 then e.basePay=(e.basePay or e.weeklyPay)+3;e.raises=(e.raises or 0)+1 end
e.weeklyPay=g.effectivePay(b,e.basePay,e.craftId or 3)a.log(c('�'),c('Р� ! � : $'..e.weeklyPay..'/.'))
g.pendingEvent=nil
end)end},{c('�   (+  )'),function()n.tx(function()b.mood=B((b.mood or 60)+8,0,100)for H,D in ipairs(an.contacts)do if D.cid==e.cid then D.trust=B((D.trust or 20)+6,0,100)end end
g.pendingEvent=nil
end)end},{c('�C�ZP�(NI*)'),function()n.tx(function()g.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function g.closePayWeek(j)local e=g.current;local b=a.person
if not e or not b then return 0 end
local aJ=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bl=e.shiftsDone or 0
local K=y(e.weeklyPay*E(6,bl)/5*aJ)if K>0 and a.EduLaw and a.EduLaw.garnish then K=K-a.EduLaw.garnish(K)end
K=t(0,K-(e.owed or 0));e.owed=nil
b.cash=b.cash+K
e.shiftsDone=0
if bl==0 then
if(a.elapsed or 0)-(e.hireDay or 0)>=6 and(a.elapsed or 0)>(e.leaveUntil or 0)then
e.idle=(e.idle or 0)+1
if e.idle>=2 then
a.log(c('Р'),c('У  : '..e.employer..'.'))
if j then j.stopReason=c('�rW*&C=�A� sU~e.')end
g.quit()end
end
return K
end
e.idle=0
if bl<3 then return K end
e.weeksWorked=(e.weeksWorked or 0)+1
b.weeksExp=(b.weeksExp or 0)+1
if e.weeksWorked%4==0 then b.hasRec=true end
if b.stats then
local v=e.load==3 and 1 or e.load==2 and 2 or((e.craftId or 0)==16 or(e.craftId or 0)==15)and 5 or r.brainy(e.craftId)and 4 or 3
local a4=b.stats[v]or 5
a.Odds.xp(3);a.Odds.grow(v,a4<5 and 16 or a4<7 and 8 or 4)end
if e.weeksWorked==4 then
an.addContact(c('� ')..W.mayor({originId=e.cid+3}),e.employer,e.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(e,j)end
return K
end
local function cY()local h=p.S(a.hero);local f=p.city(a.hero);local b=a.person
if not h or not f then a.screen='place';return end
local Q=W.econState and W.econState(f)or{id='stable',tag=c('�')}a.header(c('Р'),p.title(f)..' · '..Q.tag)a.tabs({c('Р�'),c('�'),c('Р'),c('Г')})
local aE=a.filter or 1
if aE==4 then
a.bold(16,208,c('И� V&C�r�K�'),448,18)local aa=g.findRegionalLeads(h,nil)if#aa==0 then
a.wrap(c('� � ]���rE— U� �� X]��Cf@U.'),238,444,20)
else
local O,P=a.pager(716,E(#aa,15),5)for ap=O,P do
local L=aa[ap];local k=236+(ap-O)*95
local dZ=L.hasUni and c(' · �УЗ')or''a.card(8,k,464,88)a.bold(16,k+7,p.title(L.city)..' ['..L.econTag..'] · ~'..L.distKm..c(' ')..dZ,322,17)
a.text(16,k+34,L.sample.title..' · $'..L.sample.weeklyPay..c('/'),322,16)a.text(16,k+58,L.sample.employer..c(' · : ')..L.count,322,16)a.btn(338,k+18,124,52,c('�  >'),function()a.sel=L.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if g.current then
local e=g.current
local cM=r.craftLevel(b,e.craftId or 3)local cL=r.craftWageBonusPct(b,e.craftId or 3)local aU=g.findPromotion()a.card(8,204,464,88)a.bold(16,208,(e.posTitle or b.jobTitle or c('Р'))..' · '..g.tierLabel(e.tier or 1),320,16)
a.text(16,232,e.employer..' · $'..e.weeklyPay..' (+'..cL..'%)',320,16)local bd,bp=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(e)and a.Hands.take
if bd then a.btn(8,296,bp and 228 or 464,46,a.Runs.cur and c('� ')or bd=='call'and c('�')or c('Р'),a.go('run'))end
if bp then a.btn(bd and 244 or 8,296,bd and 228 or 464,46,a.Hands.ready()and c('Т�UC�')or c('Т�UC�&M'),bp)end
a.text(16,256,r.craftName(e.craftId)..': '..cM..'/100 · '..c('� ')..e.shiftsDone..'/5',320,15)
if aU then
a.btn(334,206,130,40,c('�'),function()a.confirm(c('�i�IM�O?'),aU.title..' · $'..aU.weeklyPay..c('/=H��rRr$')..e.weeklyPay..'.',function()local S,aI=g.apply(aU);a.err=not S and aI or nil
end,c('�'))end)end
a.btn(334,aU and 248 or 226,130,40,c('У'),function()a.confirm(c('У?'),e.employer..'. '..c('�dMSCJ�KB@J@�CedA�V�I� LZ.'),function()
n.tx(function()g.quit()end)end,c('У'))end)end
local _=g.listVacancies(h,aE)local bD=g.current and 350 or 204
local dG=U((712-bD)/80)local bZ,dm=a.pager(716,#_,dG)local dD=a.pageMax
local c4={'Грамота','Школа','Колледж','ВУЗ'}
local c5={'Basic','School','College','Univ.'}for v=bZ,dm do
local u=_[v]if u then
local k=bD+(v-bZ)*80
a.card(8,k,464,74)local cD=(u.bonusPct or 0)>0 and(' (+'..u.bonusPct..'%)')or''local c6=(a.ru and c4 or c5)[u.reqEdu or 1]
a.bold(16,k+6,u.title..' · $'..u.weeklyPay..c('/')..cD,322,17)local dn=u.load==3 and c('�')or u.load==2 and c(' ')or c('')a.text(16,k+29,u.employer..' · '..dn,322,16)a.text(16,k+50,c(': ')..c6..' · '..r.craftName(u.craftId),322,16)
a.btn(340,k+12,122,50,c('УDFS�'),function()local S,V=g.apply(u)a.err=not S and V or nil
end)end
end
if dD>1 then
elseif#_<=1 then
local Y=bD+(#_*80)+8
if#_==0 then
a.wrap(c('� э       ф� ('..Q.tag..'). �ъ      :'),Y,444,20)Y=Y+70
else
a.bold(16,Y,c('� VCK— �ChT~q�s:'),448,16)Y=Y+26
end
local aa=g.findRegionalLeads(h,aE)for ap=1,E(2,#aa)do
local L=aa[ap]if Y+76<=712 then
a.card(8,Y,464,72)a.bold(16,Y+6,p.title(L.city)..' ['..L.econTag..'] · ~'..L.distKm..c(' '),320,16)a.text(16,Y+34,L.sample.title..' · $'..L.sample.weeklyPay..c('/'),320,15)
a.btn(336,Y+11,126,50,c('Е >'),function()a.sel=L.hex;a.screen='trip'end)Y=Y+78
end
end
end
a.bottom(a.go('place'))end
function g.pack()local e=g.current
if not e then return''end
return table.concat({e.cid,e.roleId,bm(e.employer),e.weeklyPay,e.hireDay,e.shiftsDone,
e.weeksWorked,e.load,e.craftId or 3,e.basePay or e.weeklyPay,bm(e.posTitle or''),e.tier or 1,e.leaveUntil or 0},':')end
function g.unpack(X)g.current=nil;g.pendingEvent=nil;g.leaveCallback=nil
if not X or X==''then return end
local b={}for G in(X..':'):gmatch('([^:]*):')do b[#b+1]=G end
if#b>=8 and b[1]~=''then
local ci=tonumber(b[2])or 1
local o=aO[ci]or aO[1]local cb=(b[11]and b[11]~='')and bM(b[11])or c(o[4],o[5])g.current={cid=tonumber(b[1]),roleId=ci,employer=bM(b[3]),weeklyPay=tonumber(b[4]),hireDay=tonumber(b[5]),shiftsDone=tonumber(b[6]),
weeksWorked=tonumber(b[7]),load=tonumber(b[8]),craftId=tonumber(b[9])or o[10]or 3,basePay=tonumber(b[10])or tonumber(b[4]),posTitle=cb,tier=tonumber(b[12])or o[3]or 1,leaveUntil=tonumber(b[13])or 0,}if a.person then
a.person.job=g.current.roleId
a.person.jobTitle=cb..' · '..g.current.employer
end
end
end
a.Jobs=g
n.reg('jobs_career',{workShift=g.workShift,closePayWeek=g.closePayWeek,quit=g.quit,guardLeaveTown=g.guardLeaveTown,pack=g.pack,extra=function()local e=g.current or{}
return{ed=g.lastEventDay,ei=g.lastEventIdx,sd=e.lastShiftDay,idle=e.idle,raises=e.raises,ow=e.owed}end,setExtra=function(G)g.lastEventDay,g.lastEventIdx=G.ed or-30,G.ei or 0
if g.current then g.current.lastShiftDay,g.current.idle,g.current.raises=G.sd,G.idle or 0,G.raises or 0;g.current.owed=G.ow end
end,unpack=g.unpack,deal_cards=function(ac)if g.current then
ac[#ac+1]={(g.current.posTitle or c('Р'))..': $'..g.current.weeklyPay..c('/ (')..g.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=cY,job_leave=cX},
})
end
