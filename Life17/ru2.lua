return function()
local f=L17
do
local b=f.V
local I,ei,L,m,x,H=f.math.fl,f.math.abs,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,a4,ao=b.L,b.Ltbl,b.roll
local j=b.World
local f1={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local f0={}
local fW={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local fV={}
local fY={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local fX={}
local f6={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local f5={}
local f2={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local fZ={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local ef={19,20,21,13}local eg={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local fS,fR={2,0,0.3,0.6,1,0,0,0,0,3,0.5,0},{5,1,2,2,1,1,1,1,1,3,2,1}local fP,fQ={3,16,15,4,18},{3000,12000,26000,41000}local eh={__index=function(c,e)local A=eg[e];if A then return rawget(c,A)end end,__newindex=function(c,e,v)rawset(c,eg[e]or e,v)end,
}local ea={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local fH={__index=function(c,e)local A=ea[e];if A then return rawget(c,A)end end,__newindex=function(c,e,v)rawset(c,ea[e]or e,v)end,}local ec={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local da={}for a7,ar in ipairs(ec)do da[ar]=a7 end
local fJ={__index=function(c,e)local A=da[e];if A then return rawget(c,A)end end,__newindex=function(c,e,v)rawset(c,da[e]or e,v)end,}local p={}function p.counts()local l={}
for A=1,#ec do l[A]=0 end
return setmetatable(l,fJ)end
function p.addCounts(cP,dQ)for A=1,32 do cP[A]=cP[A]+dQ[A]end
end
function p.pickLocal(c,O,C)local u=c.cells[1]return ao(u,7000+O*37+(O*u)%853,C)end
b.pickLocal=p.pickLocal
function p.mayor(c,hK)
if not hK and c and c.id and b.Owner and b.Owner.vacant(c.id)>0 then return d('�N�MU')end
if c and c.id and b.Politics and b.Politics.mayorCid==c.id and b.person then
return b.person.name
end
local W=(c.originId or c.id or 1)+(b.Power and c.id and b.Power.epoch(c.id)*37 or 0)
local D=(b.seed+W*5)%16+1
local T=(I((b.seed%256+W*5)/16)+W*3)%16+1
return a4(fW,fV,D)..' '..a4(fY,fX,T)end
b.mayor=p.mayor
function p.placeName(e)if e==5 and b.year<1900 then return d('�U[D��')end
if e==21 and b.year<1955 then return d('Т ')end
return a4(f1,f0,e)or''end
function p.nuclear(c)local aa=j.Countries()return b.year>=1960 and not c.ghost and aa[c.country].developed and c.class>=3 and p.pickLocal(c,773,4)==1
end
function p.utility(...)return(f.F[3006]or f.cold(3006,function()return p,d,b,j end))(...)end
b.utility=p.utility
function p.amount(c,e)local aa=j.Countries()local eE=(c.startFall or b.year+1)-1
if(e==14 and eE<1910)or(e>=6 and e<=8 and eE<1830)then return 0 end
local ay=c.ghost and c.peak or c.basePop or c.pop
local N=aa[c.country].high or aa[c.country].inc or 90
if e==22 or e==23 then
if c.class==1 then return(e==23 and ay>=3000 and N>95 and ao(c.cells[1],412,5)==1)and 1 or 0 end
if ay<(e==22 and 12000 or 8000)and ao(c.cells[1],410+e,4)>1 then return 0 end
return H(1+I(ay*N/(e==22 and 9500000 or 6800000)),1,96)end
if e>=15 and e<=18 then return 1 end
if e==13 then return c.ghost and(c.was or 0)or c.now end
if e==14 then return c.air and 1 or 0 end
if e==6 then return c.station and 1 or 0 end
if e==7 then return(aa[c.country].developed and c.station and(c.class>=4 or aa[c.country].cap==c.id))and 1 or 0 end
if e==8 then return(c.station and c.now>1)and 1 or 0 end
if e==9 then return c.class==1 and(ao(c.cells[1],225,4)==1 and 1 or 0)or L(4,c.class-1)end
if c.class==1 then
if e==2 or e==12 then return 0 end
return(ao(c.cells[1],220+e,1000)<=N*fS[e]and ay>700)and 1 or 0
end
if e==5 then return m(1,I(c.class*N/215))end
if e==2 and(c.class<3 or(c.class==3 and N<85))then return 0 end
local a8=fR[e]or 1
return L(96,I((c.class-1)^2*N*a8/155+ao(c.cells[1],233+e,100)/100))end
function p.yearBuilt(c,e,W)local gO=e==14 and 1910 or e==5 and 1900 or(e>=6 and e<=8)and 1830 or(e==21 and 1955)or 0
local U
if c.ghost then U=m(c.founded or 1750,(c.startFall or 1950)-1-p.pickLocal(c,e*1000+W,62))
elseif e==13 then U=m(c.founded or 1800,b.tech(c.items[W]or 1),(b.base-66)+ao(c.cells[1],13501+W*9,64))elseif e>=19 then U=(b.base-67)+p.pickLocal(c,e*500+W,66)else U=(b.base-88)+p.pickLocal(c,e*1000+W,86)end
return m(gO,L(b.year,U))
end
b.yearBuilt=p.yearBuilt
function p.private(e)return e==13 or(e>=19 and e<=21)end
function p.shopProfile(c,W)if c.class==1 and W==1 then return 1,d('�RS[�S')end
local a7=W==1 and 1 or W==2 and 7 or p.pickLocal(c,W+2500,10)
if a7==6 and b.year<f.cfg.techYears.mobile then
return 4,d('Г')end
if a7==9 and b.year<1920 then
return 4,(b.modernTown(c.id)and d('Аps�MA�Q')or b.year>=1945 and d('Рs�M��R�')or d('Шp+[A�O�'))
end
return a7,a4(f6,f5,a7)..' №'..W
end
function p.staff(B,W)if not B or W>B.open or not B.filled then return 0,0 end
local function c3(v)return I(v/B.open)+(W<=v%B.open and 1 or 0)end
return c3(B.filled),c3(B.slots)end
b.staff=p.staff
function p.company(c,e,W)
local aa=j.Countries()local B=c.business and c.business[e]if not B then return 0,0,0,0,b.base,b.base,0,5 end
local bC=e*501+W
local cw=p.pickLocal(c,bC+660,5)+5
local bt=W>B.open and(c.empty or(b.base+1-p.pickLocal(c,bC+12,26)))or nil
local ii=p.yearBuilt(c,e,W)
local N=aa[c.country].inc or 80
local aD=bt and b.decay(cw,bt)or H(x(cw+N/35+p.pickLocal(c,bC+92,4)-5),1,10)local ba=bt and 0 or I(c.market*B.weight*(67+p.pickLocal(c,bC+10,44)+aD)/100)if f.mods.business and f.mods.business.getOwnedOverride then
local dG=f.mods.business.getOwnedOverride(c.id,e,W)if dG then
ba=dG.annualSales
aD=dG.condition
end
end
local dS=I(1.0*ba*aa[c.country].rate/100)local ib=I(ba*(4.0+p.pickLocal(c,bC+73,6))/100)local fE=bt and 0 or m(1,L(I(c.pop*0.05),I(ba/(30000+p.pickLocal(c,bC+5,30000)))))
if B.filled then fE=p.staff(B,W)end
return ba,dS,ib,aD,bt,ii,fE,cw
end
b.company=p.company
function p.commerce(c)local aa=j.Countries()local h=aa[c.country];local C=c.class
local ay=c.ghost and c.peak or c.pop
c.business={};c.tax=0.0;c.turnover=0.0;c.firms=0;c.privateCost=0
local d6=0
for G,e in ipairs(ef)do
local aM,N
if e==19 then aM=L(96,1+I(ay/1800)+p.pickLocal(c,91,C)-1);N=1
elseif e==20 then aM=C>=2 and L(54,1+I(ay/8500))or 0;N=3
elseif e==21 then aM=(C>=3 and b.year>=1910)and L(15,1+I(ay/110000))or 0;N=18
else aM=c.ghost and(c.was or 0)or m(c.now,c.before or 0);N=14 end
if aM>0 then
local gb=c.ghost and 0 or e==13 and c.now or m(e==19 and 1 or 0,aM-I(aM*m(0,100-h.inc)/260))c.business[e]=setmetatable({aM,gb,N,0.0,0.0,0,0},fH)d6=d6+N*aM
end
end
c.market=c.pop*(2630.0+h.inc*70+c.now*90+p.pickLocal(c,57,850))/m(1,d6)for G,e in ipairs(ef)do
local B=c.business[e]if B then
for W=1,B.open do
if W%16==0 then b.pause(4)end
local ba,dS,bF=p.company(c,e,W)B.tax=B.tax+dS;B.sales=B.sales+ba;c.privateCost=c.privateCost+bF
end
c.firms=c.firms+B.open;c.tax=c.tax+B.tax;c.turnover=c.turnover+B.sales
end
end
if f.mods.business and f.mods.business.getNewFirmsCityDelta then
local gV,gW=f.mods.business.getNewFirmsCityDelta(c.id,h.rate)c.turnover=c.turnover+gV
c.tax=c.tax+gW
end
end
b.commerce=p.commerce
function p.condition(c,e,W)if p.private(e)then
local G,G,G,u,bt,G,G,cw=p.company(c,e,W)return bt and(u==0 and 6 or 5)or u>=9 and 2 or u>=5 and 3 or 4,u,bt,cw
end
local B=c.services and c.services[e]
if not B or W>B.open then
local fl=c.empty or(b.base-10)local fh=b.decay(6,fl)return fh==0 and 6 or 5,fh,fl,6
end
local aD=B.health
if B.count>1 then
local ab=L(1,(b.year+1-p.yearBuilt(c,e,W))/20)aD=H(96+(aD-96)*ab+p.pickLocal(c,e*1000+W,17)-9,4,100)
end
local bJ=H(x(aD/10),1,10)return(bJ==10 and p.yearBuilt(c,e,W)>=b.year-7)and 1 or bJ>=8 and 2 or bJ>=5 and 3 or 4,bJ
end
b.condition=p.condition
function p.resolve(c)local aa=j.Countries()local h=aa[c.country];local e3=c.pop;local ay=c.ghost and c.peak or e3
c.style=p.pickLocal(c,11,5)c.birth=(c.empty or b.base)-32-p.pickLocal(c,12,36)c.support=H(48+I((h.inc-85)/2)+p.pickLocal(c,14,55)-26-(c.origin and 20 or 0),1,99)c.tenure=(c.empty or b.base)-L(p.pickLocal(c,17,15),(c.empty or b.base)-c.birth-27)
local br,dB,cI={},{},{}c.services=br
local U=0
for e=1,23 do
local aM=p.private(e)and 0 or p.amount(c,e)if aM>0 then
local eU=f2[e]*(60+p.pickLocal(c,350+e,80))U=U+eU*aM
local gY=fP[c.style]local a_=(gY==e and 49 or 0)+p.pickLocal(c,520+e,37)-19
dB[e],cI[e]=eU,a_
br[e]=setmetatable({aM,aM,77+p.pickLocal(c,83+e,22),0,0,0,0,0,0,0,0},eh)end
end
local ad=0.0
for e=1,23 do
local B=br[e]if B then
B.unit=m(80,I(ay*(335+2.15*h.high)*dB[e]/m(1,U)+dB[e]*0.08))ad=ad+1.0*B.unit*B.count
end
end
c.need=c.ghost and 0 or ad
c.spend,c.repairs,c.closed,c.waterUse,c.powerUse,c.trash=0.0,0.0,0,0,0,0
if c.ghost then
for G,B in pairs(br)do B.open=0;B.health=0;c.closed=c.closed+B.count end
c.cover,c.med,c.risk,c.doctors=0,0,0,0
return
end
c.cover=L(100,I(c.income*100.0/m(1,ad)))
for e=1,23 do
local B=br[e]if B then
if c.cover<80 and cI[e]<5 and e~=13 and e~=6 and e~=14 then
local ak=H((80-c.cover-cI[e])/100,0,0.7)B.open=B.count-I(B.count*ak)end
c.closed=c.closed+B.count-B.open
local el=1.0*B.open*B.unit
local dt=H(c.cover/100.0*(1+cI[e]/200.0),0.15,1.0)
local b3=I(el*dt)local c9=5.7+p.pickLocal(c,400+e,26)/10
B.health=H(B.health+6*(1.25*dt-c9*(1-dt)),4,100)B.cost=b3;B.repair=m(0,b3-I(el*0.68))B.kw=I(B.unit/35)+2;B.m3=I(B.unit/145)+1;B.kg=I(B.unit/24)+5
c.spend=c.spend+b3;c.repairs=c.repairs+B.repair
c.powerUse=c.powerUse+B.kw*B.open;c.waterUse=c.waterUse+B.m3*B.open;c.trash=c.trash+B.kg*B.open
end
end
local function b8(e)local B=br[e];if not B or B.count==0 then return 0 end
return x(B.health*B.open/B.count)
end
c.power=b8(15)c.water=x(b8(16)*(0.38+0.0062*c.power))c.sewer=x(b8(17)*(0.45+0.0055*c.power))c.waste=b8(18)local h8=br[2]and b8(2)or(c.class==1 and 24 or 40)c.med=x(b8(3)*(0.4+0.006*h8)*(0.6+0.004*c.power))
c.doctors=I(c.med*(br[3]and br[3].count or 0)*0.54)c.risk=H(x(100-(c.water*0.26+c.sewer*0.21+c.waste*0.2+c.med*0.26+c.power*0.07)),1,99)c.cases=I(e3*c.risk/1900)end
b.resolve=p.resolve
function p.setOpen(c,e,C)if c.open0~=c.services then c.open0,c.openN=c.services,{}end
if c.openN[e]==nil then c.openN[e]=c.services[e].open end
c.services[e].open=C
end
function p.newService(c,e)if not c.services[e]then
c.services[e]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},eh)c.services[e].built=1
end
return c.services[e]end
function b.modernTown(g)
local c=j.Cities()[g or 0]if not c or c.ghost then return false end
local cm=(j.Countries()[c.country]or{}).inc or 80
local du=c.class>=3 and 1925 or c.class==2 and 1938 or 1968
return b.year>=du+(cm<50 and 22 or cm<75 and 8 or 0)end
function p.census(c)if c.openN and c.open0==c.services then for e,C in pairs(c.openN)do c.services[e].open=C end;c.openN={}end
local aa=j.Countries()local l=p.counts();c.d=l
if c.ghost then return end
local h=aa[c.country];local a=c.pop
local function bM(D,T)return p.pickLocal(c,3020+D,T)end
local c0=(c.gradeCount or 0)>0 and(c.gradeSum/c.gradeCount)or 6
local cZ=H(0.52*h.inc+0.27*c.cover+1.6*c0+1.2*c.now+bM(2,15)-20,5,100)
l.pop=a;l.towns=1
l.kids=c.children or x(a*(140+bM(3,82)+cZ*0.41)/1000)l.old=c.seniors or x(a*(105+bM(4,85)+(c.class==1 and 45 or 0)+0.23*(100-cZ))/1000)l.adults=m(1,a-l.kids-l.old)l.outside=x(l.adults*(0.10+bM(5,8)/100))local cV=m(1,l.adults-l.outside)
local cO=0
for e=1,23 do
local B=c.services[e]or c.business[e]if B then
if p.private(e)then
B.slots=B.open==0 and 0 or m(B.open,x(B.sales/(e==13 and 21500 or e==19 and 55000 or 31000)))else
B.slots=B.open==0 and 0 or m(B.open,x(B.open*fZ[e]*(0.42+0.58*B.health/100)*L(1,(c.basePop or a)/3500)))
end
cO=cO+B.slots
end
end
local h1=x(cV*(0.62+0.003*cZ))local hc=m(0,h1-cO)l.jobs=cO+hc
if f.mods.business and f.mods.business.getNewFirmsJobs then
l.jobs=l.jobs+f.mods.business.getNewFirmsJobs(c.id)end
l.work=L(l.jobs,cV)
l.seek=m(0,cV-l.work)local dP,dq=0,0
for e=1,23 do
local B=c.services[e]or c.business[e]if B then
dP=dP+B.slots
local fx=x(1.0*dP*l.work/m(1,l.jobs))B.filled=fx-dq;dq=fx
if p.private(e)then l.private=l.private+B.filled else l.public=l.public+B.filled end
end
end
l.own=m(0,l.work-dq)local cy=l.seek/m(1,cV)local b0=H(cZ-35*cy,0,100)l.poor=x(a*H(0.52-0.0045*b0+cy*0.42,0.04,0.82))l.rich=L(a-l.poor,x(a*(0.015+0.00155*b0)))l.middle=m(0,a-l.rich-l.poor)
l.pay=1.0*l.work*x(205+b0*19+bM(10,160))l.road=H(x(c0),1,10)l.clean=H(x(1+9*(0.28*c.water+0.33*c.sewer+0.39*c.waste)/100-L(3,(c.now or 0)*0.9)-(b0<40 and 1.5 or 0)-bM(21,4)*0.8),1,10)local cY=c.services[4]local hI=(cY and cY.open>0)and((cY.health/100)*L(1,cY.filled*400/m(1,a)))or 0
l.safe=H(x(3.4+3*hI+b0*0.032-4.8*cy+bM(11,17)*0.1-0.9),1,10)l.crimes=I(a*(11-l.safe)*0.003)l.doctors=c.doctors
l.care=H(x(1+5.1*c.med/100+1.4*L(1,l.doctors*900/m(1,a))+0.08*c0),1,10)f.emit('city_mod',c,l)l.safeSum,l.careSum,l.cleanSum,l.roadsSum=l.safe*a,l.care*a,l.clean*a,c0*a
l.births=I(l.adults*(8+b0*0.1+l.care*0.4)/1000)l.deaths=L(a-1,I(a*(4+(10-l.care)*0.8+(10-l.clean)*0.4)/1000))end
b.census=p.census
function p.meanWeeklyWage(c)if not c or c.ghost or not c.d or c.d.work<=0 then return nil end
return H(x((c.d.pay/c.d.work)/34),22,68)
end
function p.econState(c)if not c or c.ghost or not c.d then
return{id='ghost',tag=d('З'),mult=0,ratio=0,desc=d('��ROCDRF=h�[q�.')}end
local h5=m(1,(c.d.work or 0)+(c.d.seek or 0))
local cy=(c.d.seek or 0)/h5
local h_=22+(c.cover or 72)*0.22+(1.0-cy)*16+L(10,(c.now or 0)*3)+((c.class or 1)>=3 and 4 or 0)local gx=(((b.seed or 1)+(c.id or 1)*37+I((b.year or 1932)/2)*13)%41)-20
local aD=x(h_+gx+(c.econMod or 0))if aD>=66 then
return{id='boom',tag=d('� ъ�'),mult=1.18,ratio=1.0,desc=d('��  ъ�: �    � � (+18%  ).')}elseif aD>=51 then
return{id='stable',tag=d('�'),mult=1.00,ratio=0.80,
desc=d('�K�+[]N&B�eC�FN�@Aw��')}elseif aD>=39 then
return{id='stagnant',tag=d('З'),mult=0.88,ratio=0.45,desc=d('� э�ZCqD:^wX�PS*JF�^H�C(-12%).')}
else
return{id='decline',tag=d('� '),mult=0.75,ratio=0.22,desc=d('У��N&�]��A�(-25% �Q)FTRA�MN& ^�=.')}
end
end
function p.monthlyRoomRent(c)local N=p.meanWeeklyWage(c)if not N then return nil end
local hr=N*52/12
return m(18,x(hr*f.cfg.rentShareOfWage))end
function p.economy()local at,aa,dL=j.Cities(),j.Countries(),j.Roads()
for G,c in ipairs(at)do
if not c.basePop then c.basePop=c.pop end
c.pop=c.live or c.basePop
end
b.stage(7)for C,h in ipairs(aa)do
h.central=(b.seed+C)%2==0;h.rate=7+ao(C,917,4);h.share=14+ao(C,918,12)h.tax,h.turnover,h.income,h.need,h.spend,h.repairs,h.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local cz=0.0
for G,R in ipairs(h.ids)do
b.pause(2)local c=at[R]c.ruin=c.empty and(b.year>=c.empty+20)or false
p.commerce(c)h.tax=h.tax+c.tax;h.turnover=h.turnover+c.turnover
c.claim=c.ghost and 0 or(c.pop*(135.0-L(40,c.class*6))+12000)cz=cz+c.claim
end
local aS=I(h.tax*(100.0-h.share)/100)local cM,b3=0.0,0.0
for G,R in ipairs(h.ids)do
local c=at[R]c.sent=h.central and c.tax or I(1.0*c.tax*h.share/100)if h.central and cz>0 then
cM=cM+c.claim
local ft=cM==cz and aS or I(aS*(cM/cz))
c.grant=ft-b3;b3=ft
else c.grant=0 end
c.income=c.tax-c.sent+c.grant
h.income=h.income+c.income
end
h.reserve=h.tax-h.income
h.roadNeed,h.roadPaid=0,0
end
for R,D in ipairs(dL)do
local h=j.country(D[1]);local o=b.quality(R)local w,E=j.xy(D[1]);local W,v=j.xy(D[2])
D.annual=o>=5 and 0 or(1+ei(w-W)+ei(E-v))*fQ[D[3]or 2]h.roadNeed=(h.roadNeed or 0)+D.annual
end
for G,D in ipairs(dL)do
local h=j.country(D[1])D.paid=I(D.annual*L(1,I((h.reserve or 0)*0.6)/m(1,h.roadNeed or 1)))h.roadPaid=(h.roadPaid or 0)+D.paid
end
for G,c in ipairs(at)do
b.pause(3);p.resolve(c)local h=aa[c.country]h.need=h.need+c.need;h.spend=h.spend+c.spend;h.repairs=h.repairs+c.repairs;h.closed=h.closed+c.closed
c.gradeCount,c.gradeSum=0,0
end
b.stage(8)for R,D in ipairs(dL)do
local W,v=j.city(D[1]),j.city(D[2])local bJ=b.roadGrade(R)if W then W.gradeCount=W.gradeCount+1;W.gradeSum=W.gradeSum+bJ end
if v and v~=W then v.gradeCount=v.gradeCount+1;v.gradeSum=v.gradeSum+bJ end
end
b.world=p.counts()for G,h in ipairs(aa)do h.d=p.counts()end
for G,c in ipairs(at)do
b.pause(2)p.census(c)p.addCounts(aa[c.country].d,c.d)end
for G,h in ipairs(aa)do h.pop=h.d.pop;p.addCounts(b.world,h.d)end
end
function p.refresh()if b.quiet then return end
local at,aa=j.Cities(),j.Countries()
b.world=p.counts()for G,h in ipairs(aa)do h.d=p.counts()end
for G,c in ipairs(at)do
b.pause(1)p.census(c)p.addCounts(aa[c.country].d,c.d)end
for G,h in ipairs(aa)do h.pop=h.d.pop;p.addCounts(b.world,h.d)end
end
function p.yearEnd()
local at=j.Cities()for G,c in ipairs(at)do
if not c.ghost and c.d then
c.live=m(10,c.d.pop+c.d.births-c.d.deaths)c.pop=c.live
for Y,gm in ipairs(c.cells)do j.setP(gm,I(c.pop/#c.cells)+(Y<=c.pop%#c.cells and 1 or 0))end
if b.year>=j.airYear()and c.futureAir then c.air=true;c.futureAir=nil end
end
end
j.upgradeRoadsYearly()p.economy()end
b.Civic=p
f.reg('civic',{economy=p.economy,year_end=p.yearEnd})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aL=b.L,b.esc,b.unesc
local j=b.World
local F={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function fi(fs)
if not fs then return''end
local M={}for e,K in pairs(fs)do
M[#M+1]=table.concat({aH(e),aH(tostring(K.val or'')),K.obsDay or 0,K.gotDay or 0,aH(K.src or''),K.conf or 1,aH(tostring(K.oldVal or'')),K.oldDay or 0},'~')end
return table.concat(M,'\n')end
local function gB(U)
local M={}if not U or U==''then return M end
for hk in U:gmatch('[^\n]+')do
local a={}for a1 in(hk..'~'):gmatch('([^~]*)~')do a[#a+1]=a1 end
if a[1]and a[1]~=''then
M[aL(a[1])]={val=aL(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=aL(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and aL(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return M
end
function F.ensureCity(g)if not g or g<=0 then return nil end
if F.activeCid==g and F.facts[g]then return F.facts[g]end
if F.activeCid and F.facts[F.activeCid]and b.Store then
b.Store.writeCityNotes(F.activeCid,fi(F.facts[F.activeCid]))F.facts[F.activeCid]=nil
end
F.activeCid=g
local U=b.Store and b.Store.readCityNotes(g)or nil
F.facts[g]=gB(U)return F.facts[g]end
function F.record(g,c5,d3,dQ,gr,cp)local bW=F.ensureCity(g)if not bW then return end
local au=bW[c5]local ev=gr and 2 or 1
local e_=b.elapsed or 0
cp=cp or e_
if au then
if au.conf==2 and ev<2 and cp<=au.obsDay then
au.oldVal=tostring(d3);au.oldDay=cp
return
end
if tostring(au.val)~=tostring(d3)then
au.oldVal=au.val;au.oldDay=au.obsDay
end
end
bW[c5]={val=tostring(d3),obsDay=cp,gotDay=e_,
src=dQ or d(''),conf=ev,oldVal=au and au.oldVal or nil,oldDay=au and au.oldDay or 0,}b.dirty=true
end
function F.get(g,c5)local bW=F.ensureCity(g)return bW and bW[c5]or nil
end
function F.isStale(eF,eS)if not eF then return true end
local ab=(b.elapsed or 0)-(eF.obsDay or 0)local hj=eS=='vacancy'and f.cfg.vacancyFreshDays or eS=='price'and f.cfg.priceFreshDays or 30
return ab>hj
end
function F.onArrive(g)if not g or g<=0 then return end
if not F.visited[g]then F.visited[g]=b.elapsed or 0 end
F.seenDay[g]=b.elapsed or 0
F.ensureCity(g)end
function F.level(g)local c=g and j.Cities()[g]if not c then return 0 end
if F.visited[g]or j.S(b.hero)==g or(b.year or 1932)>=1990 then return 2 end
if F.seenDay[g]or(b.year or 1932)>=1920 then return 1 end
if c.country==j.C(b.hero)or(c.pop or 0)>=18000 or(c.class or 1)>=3 then return 1 end
local aa=j.Countries()if aa[c.country]and aa[c.country].cap==g then return 1 end
if b.hero and c.cells and c.cells[1]then
local dw,ha=j.xy(b.hero);local ch,ci=j.xy(c.cells[1])
if(math.abs(dw-ch)+math.abs(ha-ci))<=20 then return 1 end
end
return 0
end
function F.approxPop(c,az)if not c or c.ghost then return d('�')end
local a=c.pop or 0
if(az or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..d(' ')end
if a>=1000 then
local e=x(a/100)/10
local O=(e==I(e))and tostring(I(e))or string.format('%.1f',e)return O..d(' .')end
return a..d(' .')elseif az==1 then
if a>=1000000 then return'~'..x(a/1000000)..d(' ')elseif a>=90000 then return'~'..(x(a/10000)*10)..d(' .')
elseif a>=10000 then return'~'..(x(a/5000)*5)..d(' .')elseif a>=1500 then return'~'..m(2,x(a/1000))..d(' .')else return d('<1.5 .')end
end
return a>=15000 and d('')or d('')end
function F.publicSummary(g)
local c=g and j.Cities()[g]if not c then return nil end
local p=b.Civic
local az=F.level(g)local cr=F.approxPop(c,az)local aW=p and p.econState and p.econState(c)or{id='stable',tag=d('�'),desc=''}local eT=c.ghost and d('Р')or c.class==1 and d('�')or d('Г')
local g3=c.ghost and d('Р')or c.class==1 and d('�')or c.class>=3 and d('���*e')or d('Г')if c.ghost then
return{lvl=az,popStr=cr,econTag=aW.tag,mapSub=eT..' · '..cr,lines={d('��-tyI~A�F�LIZBqH@iAN&WV.'),
d('Б�O�F�AAYiq�.'),}}end
local eN=c.services and c.services[3]and c.services[3].open>0
local eQ=c.services and c.services[2]and c.services[2].open>0
local eM=(c.class or 1)>=2
local g7=c.services and c.services[1]and c.services[1].open>0
local bs={}if eN then bs[#bs+1]=d('�')end
if eQ then bs[#bs+1]=d('�УЗ')elseif eM then bs[#bs+1]=d('У�')end
if c.station then bs[#bs+1]=d('Ж/�')end
local c7=p and p.meanWeeklyWage and p.meanWeeklyWage(c)or 28
local gc=x(c7*(aW.mult or 1.0))local hl=g3..' ('..cr..d(' .). ')..(aW.desc or'')..(az>=1 and(d(' � : ~$')..gc..d('/.'))or'')local gE=eN and d('М=�+]N&��O�F�IN.')
or(c.services and c.services[3])and d('М=�+]�+[�O�Bf q��.')or d('М=�+:^�*�O�W�— �MT[^�=.')
local gR=eQ and d('�NUO]�IYF~�CAУO�TV!')or eM and d('�NUO]�IYBAsy@dC~�C(�УЗBV).')
or g7 and d('�NUO]N&��EY.')or d('�NUO]� q=OWV.')local hb=(c.now or 0)>0 and(d('�HXD�]')..j.product(c,1)..((c.now or 0)>1 and(', '..j.product(c,2))or''))
or d('ХD�]R�C�AA��CфL')local d0=c.air and d(' ��J�эHK')or c.station and d(' �ЕDI/PJ')or d(' �Аwi/ze')
if b.Prison and b.Prison.has(g)then d0=d0..d(' · Т�')end
return{lvl=az,popStr=cr,econTag=aW.tag,badge=table.concat(bs,' · '),mapSub=eT..' · '..cr..' · '..aW.tag,lines={hl,gE,gR,hb..d0},
}end
function F.verbalThemes(...)return(f.F[3007]or f.cold(3007,function()return d,x end))(...)end
function F.addContact(ar,c1,g,fv)for G,h in ipairs(F.contacts)do
if h.name==ar and h.cid==g then
h.trust=H((h.trust or 50)+(fv or 0),0,100)b.dirty=true
return h
end
end
local aT={id=#F.contacts+1,name=ar,role=c1,cid=g,trust=H(14+(fv or 0),0,100)}
F.contacts[#F.contacts+1]=aT
b.dirty=true
return aT
end
function F.cityScale(...)return(f.F[3008]or f.cold(3008,function()return d,b,j,H,L,x end))(...)end
function F.visitedCityIds()local M={}for g in pairs(F.visited)do M[#M+1]=g end
return M
end
function F.pack()if F.activeCid and F.facts[F.activeCid]and b.Store then
b.Store.writeCityNotes(F.activeCid,fi(F.facts[F.activeCid]))end
local d4={}for g,l in pairs(F.visited)do
d4[#d4+1]=g..':'..l..':'..(F.seenDay[g]or l)end
local dm={}for G,h in ipairs(F.contacts)do
dm[#dm+1]=table.concat({aH(h.name),aH(h.role),h.cid,h.trust},':')
end
return table.concat(d4,',')..'|'..table.concat(dm,';')end
function F.unpack(U)F.visited,F.seenDay,F.facts,F.contacts,F.activeCid={},{},{},{},nil
if not U or U==''then return end
local ie,gs=U:match('^([^|]*)|(.*)$')for dy in(ie or''):gmatch('[^,]+')do
local g,gZ,dO=dy:match('^(%d+):(%d+):(%d+)$')if g then g=tonumber(g);F.visited[g]=tonumber(gZ);F.seenDay[g]=tonumber(dO)end
end
for dy in(gs or''):gmatch('[^;]+')do
local by,hM,g,cx=dy:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if by then
F.contacts[#F.contacts+1]={id=#F.contacts+1,name=aL(by),role=aL(hM),cid=tonumber(g),trust=tonumber(cx)}end
end
end
b.Know=F
f.reg('knowledge',F)
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,a4=b.L,b.Ltbl
local j,p,F=b.World,b.Civic,b.Know
local cE={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cD={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local dc={}local db={}
local de={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local ga={}
local S={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function S.friendTier(bD)bD=bD or 10
if bD>=80 then return d('Б��*�')
elseif bD>=55 then return d('�')elseif bD>=30 then return d('�')elseif bD>=12 then return d('З')else return d('��')end
end
function S.findTrust(g,ar)for G,h in ipairs(F.contacts)do
if h.cid==g and h.name==ar then return h.trust or 15 end
end
return 10
end
function S.bond(b2,C)local h=F.addContact(b2.name,b2.role,b2.cid,0)local b_=b2.cid..':'..b2.name
local eK=S.talkDay[b_]~=(b.elapsed or 0)local e5=h.trust or 14
if eK then
S.talkDay[b_]=b.elapsed or 0
h.trust=H(e5+(b.Story and b.Story.trustGain(b.person,C)or C),0,100)end
if e5<55 and h.trust>=55 then
b.log(d('�'),d('�U*�]')..b2.name..'.')end
return h,eK
end
function S.townPeople(g)
local c=j.Cities()[g]if not c or c.ghost then return{}end
local t,s=b.Hero,b.Jobs
local dn=b.Under and b.Under.deadNpcs or{}local aQ={}for aY=1,5 do
local bB,bj,bv,fy=g*61+aY*17,nil,nil,nil
for G=0,4 do
bv=(bB%2==0)local bw=bv and a4(cD,db,(bB%#cD)+1)
or a4(cE,dc,(bB%#cE)+1)local fp=p.mayor({originId=g*13+aY*7}):match('%S+$')or''bj=bw..' '..fp
if bv then
local e0;for G,h in ipairs(F.contacts)do if h.name==bj then e0=true end end
if not e0 and not dn[bj]then bj=bw..' '..b.Family.surname(fp,true)end
end
if not dn[bj]then break end
if b.Owner and b.Owner.gone(bj)>0 then fy=true;break end
bB=bB+1009
end
if not fy and not dn[bj]then
local ab=20+(bB*3)%42
local b4,b6,aG
if aY<=2 and s and s.current and s.current.cid==g then
aG=s.current.craftId or 3
b4=d('� ')b6=(aY==1 and d('� · ')or d('� · '))..t.craftName(aG)elseif aY==1 then
aG=1
b4=d('М')b6=t.craftName(aG)
elseif aY==2 then
aG=(c.now>0 and s and s.craftForCityPlant and s.craftForCityPlant(c))or 4
b4=d('У �')b6=t.craftName(aG)elseif aY==3 or aY==4 then
aG=aY==3 and 9 or((g+aY)%8+1)b4=d('� ф')
b6=aY==3 and d('� ф')or(d('М��*�')..t.craftName(aG))else
aG=12
b4=d('��=uE��')b6=(c.services and c.services[3]and c.services[3].open>0)and d('ФRL �O�')or d('��H~ N+')
end
local h7=a4(de,ga,(bB%#de)+1)local bD=S.findTrust(g,bj)aQ[#aQ+1]={slot=aY,cid=g,name=bj,age=ab,place=b4,role=b6,craftId=aG,trait=h7,tr=(bB%#de)+1,trust=bD,fem=bv,
}end
end
return aQ
end
function S.tryTriggerFriendRequest(q,cR)if S.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local bL=b.elapsed or 0
if not cR and(bL-(S.lastReqDay or-40))<28 then return false end
local ex=j.S(b.hero)local cf={}for a7,h in ipairs(F.contacts)do
local hi=S.friendReqDay[h.name]or-99
if(h.trust or 0)>=32 and h.cid==ex and(cR or(bL-hi)>=56)then
cf[#cf+1]={idx=a7,c=h}end
end
if#cf==0 then return false end
if not cR and b.rollHero(100)>22 then return false end
local bo=cf[b.rollHero(#cf)]local h=bo.c
local a=b.person
local he=b.Politics and b.Politics.mayorCid==ex
local cT=b.Jobs and b.Jobs.current~=nil
local aS={1,2,3,4}if cT then aS[#aS+1]=5 end
if he or(a and a.hasRec)then aS[#aS+1]=6 end
local bd=aS[b.rollHero(#aS)]if bd==S.lastReqTpl and#aS>1 then
bd=aS[1]==bd and aS[2]or aS[1]end
S.lastReqTpl=bd
S.lastReqDay=bL
S.friendReqDay[h.name]=bL
local gy=(cT and m(6,x(b.Jobs.current.weeklyPay/5)))or 10
local gd=bd==1 and(24+b.rollHero(5)*6)or bd==2 and 30
or bd==3 and 10
or bd==4 and 8
or bd==5 and gy
or 16
S.pendingReq={idx=bo.idx,name=h.name,role=h.role,cid=h.cid,
tpl=bd,amt=gd,}if not cR and b.Habit and b.Habit.settleFriend()then return false end
if q then
q.stopReason=d('��  ('..h.name..') —  !')end
b.screen='friend_req'return true
end
local d8={{'@AoN'},{'  �'},{''},{''},{'KOIo@'}}S.ASKS=d8
local function ez(...)return(f.F[3009]or f.cold(3009,function()return d8,f,F,d,S,b,H,m,x end))(...)end
function S.settle(A)return ez(A)end
b.Social=S
f.reg('social',{townPeople=S.townPeople,tryTriggerFriendRequest=S.tryTriggerFriendRequest,day_step=function(a,q)
for A=#S.owedReturns,1,-1 do
local a9=S.owedReturns[A]if(b.elapsed or 0)>=a9.dueDay then
a.cash=a.cash+a9.amt
if a9.fullAmt and a9.amt<a9.fullAmt then
b.log(d('�'),d(a9.name..'    $'..a9.amt..'  $'..a9.fullAmt..',    .'))
else
b.log(d('�'),d(a9.name..'    +$'..a9.amt..'  �!'))end
table.remove(S.owedReturns,A)end
end
end,week_end=function(a,q)local aN=b.elapsed or 0
for G,h in ipairs(F.contacts)do
local hh=S.talkDay[h.cid..':'..h.name]or-99
if(h.trust or 0)>15 and aN-hh>14 then h.trust=h.trust-1 end
end
for e,l in pairs(S.talkDay)do if aN-l>60 then S.talkDay[e]=nil end end
S.tryTriggerFriendRequest(q)end,extra=function()return{ow=S.owedReturns,pr=S.pendingReq,ld=S.lastReqDay,lt=S.lastReqTpl,fd=S.friendReqDay,hd=S.helpedDay,td=S.talkDay}
end,setExtra=function(w)S.owedReturns,S.pendingReq=w.ow or{},w.pr
S.lastReqDay,S.lastReqTpl=w.ld or-40,w.lt or 0
S.friendReqDay,S.helpedDay,S.talkDay=w.fd or{},w.hd or{},w.td or{}S.selectedNpc,S.lastLine=nil,nil
end,screens={friend_req=ez},})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,a4,aH,aL=b.L,b.Ltbl,b.esc,b.unesc
local j=b.World
local cE={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local dc={}local cD={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local db={}
local fU={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fT={}local f8={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local f7={}local fO={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fN={}
local t={}function t.statNames()return b.ru and f8 or f7 end
function t.illName(ho)return a4(fO,fN,(ho or 0)+1)end
function t.rollName(a)local bw=a.sex==1 and(b.ru and cE or dc)or(b.ru and cD or db)local eV=b.ru and fU or fT
local e=b.rollHero(#eV)a.name=bw[b.rollHero(#bw)]..' '..eV[e]..(b.ru and a.sex==2 and(e==3 or e==4 or e>=7)and'а'or'')end
function t.reroll()b.hr=1+((b.hr or 19)+I(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+L(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}t.rollName(a)for G=1,15 do
local e=b.rollHero(6)while a.stats[e]>=9 do e=e%6+1 end
a.stats[e]=a.stats[e]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function t.freePoints(a)local O=a.stats
return 33-(O[1]+O[2]+O[3]+O[4]+O[5]+O[6])end
function t.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function t.age(a)if not a then return 22 end
local ce=a.birthY or t.birthYear(a)local ey=b.current()return b.year-ce-((ey<(a.m or 7)or(ey==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function t.spawn(bh)local at=j.Cities()local bk={}for R,c in ipairs(at)do
if not c.ghost and c.pop>0 and(not c.roadNet or c.roadNet==j.mainNet)then bk[#bk+1]=R end
end
local a=bh or b.person or t.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=t.birthYear(a)local bx=bk[b.rollHero(#bk)]for G=1,12 do
local fw=bk[b.rollHero(#bk)]if(at[fw].founded or 1500)<=a.birthY then bx=fw;break end
end
a.home=bx
local bq=b.rollHero(3)==1 and bk[b.rollHero(#bk)]or bx
local bU=f.mods.story
if bU and bU.pickTown then
local c8,ht=bU.pickTown(bk)if c8 then bq=c8;if ht then bx=c8;a.home=c8 end end
end
a.startCid=bq
a.start=at[bq].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cl=at[bx]local eH=b.rollHero(100)a.familyTier=eH<=20 and 3 or eH<=68 and 2 or 1
local g8=cl.services and cl.services[1]and cl.services[1].open>0
a.edu=1
if g8 and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cl.services[2]and cl.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))
a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=bq==bx and'relatives'or'none'a.homeCid=bq==bx and bx or 0
a.health=92
a.energy=90
a.satiety=85
a.mood=72
a.stress=10
a.happy=72
a.illness=0
a.sleepDebt=0
a.rations=2
a.meds=a.chronic>0 and 1 or 0
a.bagType=1
a.skills={work=a.edu>=3 and 20 or 5,nav=5,drive=0,count=a.stats[4]*4}a.crafts=a.crafts or{}a.travel=0
a.alive=true
a.weeksExp,a.hasRec,a.rentDebt,a.traits=0,false,0,{}b.person=a
b.logbook={}if b.log then
b.log('',d(a.name..'  �   . '..j.title(at[bq])..'.'))end
if b.Know then b.Know.onArrive(bq)end
if b.Store then b.Store.swapActiveTown(bq)end
if bU and bU.begin then bU.begin(a,bq)end
if b.Family then b.Family.begin(a)end
return a
end
local fF={[0]=0,8,18,40,65}local fG={[0]=0.0,0.4,0.8,1.6,2.6}function t.maxVolume(a)local G,ep=0,0
if f.mods.transit and f.mods.transit.cargoBonus then G,ep=f.mods.transit.cargoBonus()end
return f.cfg.baseBagLiters+(fF[a.bagType or 0]or 0)+(ep or 0)
end
function t.trait(a,ar)return a and a.traits and a.traits[ar]end
function t.maxWeight(a)local dj=(t.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if f.mods.transit and f.mods.transit.cargoBonus then dj=dj+(f.mods.transit.cargoBonus()or 0)end
return f.cfg.baseCarryKg+f.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(dj or 0)end
function t.curWeight(a)local ay=fG[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if f.mods.items_housing and f.mods.items_housing.bagWeight then
ay=ay+f.mods.items_housing.bagWeight()end
return x(ay*10)/10
end
function t.curVolume(a)local ay=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if f.mods.items_housing and f.mods.items_housing.bagVolume then
ay=ay+f.mods.items_housing.bagVolume()
end
return x(ay*10)/10
end
function t.stepEnergy(...)return(f.F[3010]or f.cold(3010,function()return f,t,b,H,m end))(...)end
function t.healthCap(a)local ab=t.age(a)local dk=100-m(0,ab-50)-m(0,ab-70)
if t.trait(a,'lungs')then dk=dk-10 end
return H(dk,25,100)end
function t.heal(a,C)if a.health<t.healthCap(a)then a.health=L(t.healthCap(a),a.health+C)end
end
function t.illnessRisk(a,bb)local r,d7=2,{}local function aE(C,hO,gU)r=r+C;d7[#d7+1]=d(hO,gU)end
local c=j.city(b.hero)local Y=b.current()if Y==12 or Y<=2 then
if b.Items and b.Items.hasItem(17)then r=r+0 else aE(2,'зима без тёплой одежды','winter without a coat')end
end
if c and c.d and c.d.clean<=3 then aE(3,'грязный город','dirty town')end
if a.satiety<30 then aE(6,'недоедание','hunger')end
if a.energy<20 then aE(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aE(3,'нервы','stress')end
if t.age(a)>55 then aE(2,'возраст','age')end
if t.trait(a,'lungs')then aE(4,'слабые лёгкие','weak lungs')end
if bb=='open'then aE(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local V=b.Events.illnessRisk(j.S(b.hero))if V>0 then aE(V,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then r=x(r/2)end
return r,d7
end
function t.sleepNight(a,bb,ij)local aT=bb=='home'and f.cfg.sleepHome
or bb=='dorm'and f.cfg.sleepDorm
or(bb=='tent'or bb=='ride')and f.cfg.sleepTent
or f.cfg.sleepOpen
if b.Odds then aT=aT+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then t.heal(a,1)end end
local b7=bb~='open'
if b.heat(b.hero)<=0 and not b7 then
aT=I(aT*0.5);a.health=m(0,a.health-6)end
if a.satiety<25 then aT=I(aT*0.65);a.health=m(0,a.health-3)end
a.energy=H(a.energy+aT,0,100)a.stress=m(0,x((a.stress or 0)*(bb=='home'and 0.86 or b7 and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=m(0,a.health-5)end
if a.illness==0 then
if b7 and a.satiety>=35 then t.heal(a,1)end
if b.rollHero(1000)<=t.illnessRisk(a,bb)then
a.illness=1
b.log(d('З'),d('�i�D~rIADVC��.'))
end
elseif a.illness==1 then
local gv=bb=='home'and 40 or b7 and 25 or 5
local r=b.rollHero(100)if r<=gv then a.illness=0
elseif r>(b7 and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b7 and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=m(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=H(x((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local Y=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=H(Y>60 and Y-m(1,I((Y-60)*0.1))or Y<50 and Y+1 or Y,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function t.birthday(a)a.age=t.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=L(a.health,t.healthCap(a))
end
function t.migrateFrom11(...)return(f.F[3011]or f.cold(3011,function()return t,b,H end))(...)end
function t.bioLines(a)local at,aa=j.Cities(),j.Countries()local dv=at[a.home or 1]or at[1]local as=at[a.startCid or 1]or dv
local gS=({d('БU[N&dD'),
d('Ш��*Q�Q'),d('Рsy@dC~�'),d('�Z O�TV'),})[a.edu or 1]local gX=({d('�s[~B=dFN�+J[K��*�.'),
d('��+[N^sF�zYU���.'),d('�y@+^s^ELOAoD.'),})[a.familyTier or 2]local hs=a.startCid~=a.home
and d('�L�uL=WJZuA�G')..j.title(as)..'.'or a.outcast and d('�s[�MyIF��Iq��.')or a.noKin and d('РX� ZWC�J�.')
or d('РX�CMyI�')local go=(a.chronic or 0)>0
and d('�w@dD]I���jNP��hDiS.')or d('ХHOy�W=UWCj@.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,j.title(dv),j.title(aa[dv.country])),gX,d('�NUO]')..gS,hs,go,}end
local cB={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fI={}function t.craftName(g)return(b.ru and cB or fI)[g or 3]or cB[3]end
function t.brainy(h)return h~=nil and(h>=11 and h<=16 or h==22)end
function t.craftCount()return#cB end
function t.craftLevel(a,g)return(a and a.crafts and a.crafts[g])or 0 end
function t.craftWageBonusPct(a,g)local az=t.craftLevel(a,g)local a8=t.brainy(g)and 0.40 or 0.25
return I(az*a8)
end
function t.craftRankTitle(az)if az>=90 then return d('�')elseif az>=70 then return d('З')elseif az>=45 then return d('М')elseif az>=20 then return d('�')else return d('У')end
end
function t.gainCraft(a,g,bz)if not a or not g or g<1 or g>#cB then return 0 end
a.crafts=a.crafts or{}local au=a.crafts[g]or 0
bz=bz or 1;if bz>0 and b.Odds and b.Odds.has('learn')then bz=bz+I(bz/2)+(bz%2==1 and(b.elapsed or 0)%2 or 0)end
local dE=H(au+bz,0,100)
a.crafts[g]=dE
a.skills.work=m(a.skills.work or 5,dE)return dE
end
function t.pack()local a=b.person
if not a then return''end
local O=a.stats or{5,5,5,5,5,5}for G,e in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[e]=x(a[e]or 0)end
local a5={}for e,v in pairs(a.crafts or{})do if v>0 then a5[#a5+1]=e..':'..v end end
table.sort(a5)return table.concat({aH(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,O[1],O[2],O[3],O[4],O[5],O[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,aH(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,aH(table.concat(a5,';'))},',')
end
function t.unpack(U)if not U or U==''then t.spawn();return end
local c={}for a1 in(U..','):gmatch('([^,]*),')do c[#c+1]=a1 end
if#c<30 then t.spawn();return end
local ew={}if c[34]and c[34]~=''then
for hF in aL(c[34]):gmatch('[^;]+')do
local e,v=hF:match('^(%d+):(%d+)$')if e then ew[tonumber(e)]=tonumber(v)end
end
end
b.person={name=aL(c[1]),sex=tonumber(c[2])or 1,age=tonumber(c[3])or 22,m=tonumber(c[4])or 7,day=tonumber(c[5])or 1,birthY=tonumber(c[6])or 1910,stats={tonumber(c[7]),tonumber(c[8]),tonumber(c[9]),tonumber(c[10]),tonumber(c[11]),tonumber(c[12])},
home=tonumber(c[13])or 1,startCid=tonumber(c[14])or 1,start=tonumber(c[15])or 1,familyTier=tonumber(c[16])or 2,edu=tonumber(c[17])or 1,cash=tonumber(c[18])or 0,chronic=tonumber(c[19])or 0,housing=aL(c[20]),homeCid=tonumber(c[21])or 0,health=tonumber(c[22])or 90,energy=tonumber(c[23])or 90,satiety=tonumber(c[24])or 80,
mood=tonumber(c[25])or 70,stress=tonumber(c[26])or 0,happy=tonumber(c[27])or 70,illness=tonumber(c[28])or 0,rations=tonumber(c[29])or 0,meds=tonumber(c[30])or 0,bagType=tonumber(c[31])or 1,tent=tonumber(c[32])==1,alive=tonumber(c[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=ew,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local d9={}for e in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do d9[e]=true end
function t.extra()local M={}for e,v in pairs(b.person or{})do if not d9[e]and type(e)=='string'then M[e]=v end end
return M
end
function t.setExtra(c)if not b.person then return end
for e,v in pairs(c)do b.person[e]=v end
b.person.traits=b.person.traits or{}
end
b.Hero=t
f.reg('hero_health',t)
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,ao=b.L,b.roll
local t=b.Hero
local _={}b.Face=_
_.PARTS={{{'Л�'},8},{{'��'},16},{{'Ц�Y�'},3},{{'Г'},6},{{'Б'},6},
{{'�'},6},{{'Р'},6},{{'Бe�F'},9},{{'�'},9},{{'��'},13},{{'��'},7},{{'�'},6},}local aw,aQ=1,nil
local aA=true
local bp,bi=math.sin,math.cos
local function J(a,bn)
local C,M=#a/2,{}local function cG(A)if bn then A=m(1,L(C,A))else A=(A-1)%C+1 end;return a[A*2-1],a[A*2]end
local e=C>18 and 2 or C>12 and 3 or 4
for A=1,bn and C-1 or C do
local dg,dh=cG(A-1);local cd,ce=cG(A);local ch,ci=cG(A+1);local eB,eC=cG(A+2)for o=0,e-1 do
local c=o/e;local fq,fr=c*c,c*c*c
M[#M+1]=0.5*(2*cd+(ch-dg)*c+(2*dg-5*cd+4*ch-eB)*fq+(3*cd-dg-3*ch+eB)*fr)M[#M+1]=0.5*(2*ce+(ci-dh)*c+(2*dh-5*ce+4*ci-eC)*fq+(3*ce-dh-3*ci+eC)*fr)end
end
if bn then M[#M+1],M[#M+2]=a[C*2-1],a[C*2]else M[#M+1],M[#M+2]=M[1],M[2]end
return M
end
local function e8(c)if#c>=4 then aQ[#aQ+1]=c end end
local function Z(o,ah)for e=0,ah or 1 do
local c={}for A=1,L(#o,120),2 do c[A]=x(o[A]*aw)+(e==1 and 1 or e==3 and-1 or 0);c[A+1]=x(o[A+1]*aw)+(e==2 and 1 or 0)end
e8(c)end
end
local function ap(aK,ah)for G,a in ipairs(aK)do Z(a,ah)end end
local function bA(o,ck,cN,b9)local cK,c2=bi(b9 or 0),bp(b9 or 0)local a,bf,bS={},1e9,-1e9
for A=1,#o,2 do local w,E=o[A]*aw,o[A+1]*aw;a[A],a[A+1]=w*cK+E*c2,E*cK-w*c2;bf,bS=L(bf,a[A+1]),m(bS,a[A+1])end
local bn={}local function M(h)if#h.p>(aA and 2 or 4)or#h.p==4 and math.abs(h.p[3]-h.p[1])>2 then e8(h.p)end end
local function aE(h,w,E)if b9 then w,E=x(w*cK-E*c2),x(w*c2+E*cK)end;h.p[#h.p+1]=w;h.p[#h.p+1]=E end
for E=I(bf),I(bS),ck do
local v,aU=E+0.5,{}for A=1,#a-3,2 do local T,l=a[A+1],a[A+3];if(T<=v)~=(l<=v)then aU[#aU+1]=a[A]+(v-T)/(l-T)*(a[A+2]-a[A])end end
table.sort(aU)local cv={}for A=1,#aU-1,2 do
local D,T=x(aU[A]),x(aU[A+1])-1
if cN then
local u={}for G,h in ipairs(cN)do for V=1,#h-3,2 do local Y,C=h[V+1]*aw,h[V+3]*aw;if(Y<=v)~=(C<=v)then u[#u+1]=x((h[V]+(v/aw-h[V+1])/(h[V+3]-h[V+1])*(h[V+2]-h[V]))*aw)end end end
table.sort(u)for G,w in ipairs(u)do if w>D and w<T then cv[#cv+1]={D,w-1};D=w+1 end end
end
if T>=D then cv[#cv+1]={D,T}end
end
local aN={}for G,O in ipairs(cv)do
local h
for e,ac in ipairs(bn)do if ac.a<=O[2]and ac.b>=O[1]then h=table.remove(bn,e);break end end
if h and#h.p>108 then local C=#h.p;local c={p={h.p[C-1],h.p[C]},a=h.a,b=h.b,x=h.x};M(h);h=c end
if not h then h={p={},x=O[1]};aE(h,O[1],E)else
local c=H(h.x,m(h.a,O[1]),L(h.b,O[2]))if ck==1 then if c~=h.x then aE(h,c,E-1)end;aE(h,c,E);h.x=c end
end
local V,K=O[1],O[2];if(h.x-V)>(K-h.x)then V,K=K,V end
if ck>1 or V~=h.x then aE(h,V,E)end;aE(h,K,E)h.a,h.b,h.x=O[1],O[2],K;aN[#aN+1]=h
end
for G,ac in ipairs(bn)do M(ac)end
bn=aN
end
for G,ac in ipairs(bn)do M(ac)end
end
local function ai(o,cN)bA(o,1,cN)end
local function bZ(o,b9,ck)if aA then bA(o,ck or 3,nil,b9 or 0.8)end end
local function aO(o,du)local bf,bS=1e9,-1e9
for A=2,#o,2 do bf,bS=L(bf,o[A]),m(bS,o[A])end
bf=m(bf,du or bf)for E=I(bf*aw),I(bS*aw),3 do
local v,aU=(E+1.5)/aw,{}for A=1,#o-3,2 do local D,T,h,l=o[A],o[A+1],o[A+2],o[A+3];if(T<=v)~=(l<=v)then aU[#aU+1]=D+(v-T)/(l-T)*(h-D)end end
table.sort(aU)for A=1,#aU-1,2 do local D,T=x(aU[A]*aw),x(aU[A+1]*aw);if T>D then aQ[#aQ+1]={D,E,T-D,w=3}end end
end
end
local function ak(w,E,N,u)aQ[#aQ+1]={x(w*aw),x(E*aw),m(1,x(N*aw)),w=m(1,x(u*aw))}end
local function hp(u)local M,C={},#u;for A=1,C,2 do M[#M+1]=50+u[A];M[#M+1]=u[A+1]end;for A=C-1,1,-2 do if u[A]>0 then M[#M+1]=50-u[A];M[#M+1]=u[A+1]end end;return M end
local function eL(a)local ac={};for A=1,#a,2 do ac[A],ac[A+1]=100-a[A],a[A+1]end;return ac end
local function aV(w,E,r,C,hP)local a={};C=C or 12;for e=0,C do local D=e/C*6.2832;a[#a+1]=w+bi(D)*r;a[#a+1]=E+bp(D)*(hP or r)end;return a end
local function bu(w,E,r)ai(aV(w,E,r,8))end
local f4={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cF={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local ee={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cF,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cF,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cF,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cF,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function _.parse(O)local c={}for C in tostring(O or''):gmatch('%d+')do c[#c+1]=tonumber(C)end
for e,a in ipairs(_.PARTS)do c[e]=m(1,L(a[2],c[e]or 1))end
return c
end
local eb={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local dd={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function _.random(hR,O,aF)local function r(e,C)return O and ao(O,990+e,C)or b.rollHero(C)end
local K=hR==2
local function aR(e,c)return c[r(e,#c)]end
local am=K and aR(1,{6,7,8,9,10,14,15,16,7,14})or aR(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local gq=eb[aF]and r(13,4)>1 and eb[aF]or K and aR(10,{1,4,3,6,4})or aR(10,{1,2,3,5,6,2})local h3=dd[aF]and r(14,5)<=(aF==24 and 4 or 2)and not(K and dd[aF]==4)and dd[aF]or r(11,3)==1 and(K and aR(12,{2,9,6,3,9})or aR(12,{2,3,4,5,2,12}))or 1
return table.concat({K and aR(2,{1,2,4,5,7,8})or r(2,8),am,r(3,3),K and aR(4,{1,2,4,4,6,5})or aR(4,{1,2,3,5,6,1}),K and aR(5,{2,5,1,4,2})or r(5,6),K and aR(6,{1,2,5,1,4})or r(6,6),K and aR(7,{1,2,3,3,4,6})or aR(7,{1,2,4,5,1,6}),K and 1 or r(8,2)==1 and 1 or r(9,9),gq,h3,r(15,7),r(16,2)==1 and 1 or r(17,6)},'.')
end
local function cU(O)local C=7;for A=1,#(O or'')do C=(C*31+O:byte(A))%99991 end;return C end
function _.of(a)if not a.look then a.look=_.random(a.sex,cU(a.name))end
local c=a.traits
if c and(c.eye or c.blind)then local o=_.parse(a.look);o[10]=c.blind and 13 or 8;return table.concat(o,'.')end
return a.look
end
local ed={}for C in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do ed[C]=true end
function _.full(ar,g)
if ar:find(' ')then return ar end
local cC=b.Family
if cC and cC.p and cC.p.n:match('^%S+')==ar then return cC.p.n end
if b.Social and g then for G,o in ipairs(b.Social.townPeople(g))do if o.name:match('^%S+')==ar then return o.name,o end end end
for G,h in ipairs(b.Know.contacts)do if h.name:match('^%S+')==ar then return h.name,h end end
return ar
end
function _.who(w,E,bP,ac,bl)local ar,o=_.full(ac.name,ac.cid)local bv,aF,ab=ac.fem,ac.craftId or o and o.craftId,ac.age or o and o.age
if bv==nil then bv=ed[ar:match('^%S+')or'']or false end
local c1=ac.role or o and o.role
if not aF and c1 then for e=1,b.Hero.craftCount()do if c1:find(b.Hero.craftName(e),1,true)then aF=e;break end end end
local u=cU(ar)_.draw(w,E,bP,ac.look or _.random(bv and 2 or 1,u,aF),ab or 24+u%38,bl)end
function _.kid(e)if not e.look then
local u,D=cU(e.n)+(e.b or 0),_.parse(_.of(b.person))local o=b.Family and b.Family.p
local T=o and _.parse(_.random(o.f and 2 or 1,cU(o.n)))or _.parse(_.random(e.f and 2 or 1,u+5))
local h=_.parse(_.random(e.f and 2 or 1,u))for G,n in ipairs({1,3,4,5,6,7,11})do h[n]=ao(u,60+n,2)==1 and D[n]or T[n]end
h[8],h[10]=1,1
e.look=table.concat(h,'.')end
return e.look
end
local f3={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function gk(K,ab,bl)local ah=aA and 1 or 0
local fk=(ab>=58 and K[3]==1)and 3 or ab>=66 and 3 or K[3]local cs=f3[K[11]]if ab<15 then cs={12.6,55,1,1};K[8],K[9],K[10],K[1]=1,K[9]%2==1 and 3 or 1,1,K[1]%2==1 and 2 or 3;if K[4]==3 then K[4]=2 end;if K[5]==3 then K[5]=5 end end
local aB,Q,hA,z=cs[1],cs[2],64+cs[3],75+cs[4]local al=f4[K[1]]local N=al[7]local av,T=K[10],K[8]local am=ee[K[2]]or nil
if am and am[2]and(av==4 or av==5 or av==10 or av==11)and not am[1]and not am.two then am=ee[2]end
local function aX(a,hZ,b9)
local as={}for e,o in ipairs(hZ or{})do as[e]=J(o,true)end
if fk==1 then ai(a,aA and as or nil)else aO(a);if fk==2 then if aA then bA(a,2,as,1.2)else bA(a,2,nil,1.2)end else for G,o in ipairs(as)do Z(o,0)end end;Z(a,ah)end
end
if am and am[1]then aX(J(am[1]),am[4])end
local cc=am and am[1]if cc then aO({38,74,62,74,63,100,37,100,38,74})end
ap({J({39,78,38.5,90,34,96},true),J({61,78,61.5,90,66,96},true)},ah)bA({40,80,60,80,61,92,54,94,40,87,40,80},aA and 2 or 3)local h=K[9]local en=J({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bc={table.unpack(en)};bc[#bc+1],bc[#bc+2]=0,113
if cc or h~=2 and h~=6 and h~=7 then aO(bc,not cc and 96)end
local dV={48,100,52,100,54,113,46,113,48,100}if h==1 then ap({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ah);bu(52.5,107,1);bZ({70,96,95,102,100,113,76,113,70,96})
elseif h==2 then ai(bc);aO({37,91,50,114,63,91,50,98,37,91});ap({{37,91,43,103,50,99,57,103,63,91}},0);ai(dV);ak(24,103,8,1);ak(30,96,1,9);ak(69,96,1,9)elseif h==3 then ap({J({36,91,42,98,50,100,58,98,64,91},true),J({33,94,40,102,50,104,60,102,67,94},true)},ah);for e=0,5 do local w=8+e*14;Z({w,111,w+4,105,w+8,111,w+12,105},0)end
elseif h==4 then bA(bc,3,{J({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aO(J({36,90,42,104,50,108,58,104,64,90,50,98}));Z(J({35,92,41,105,50,109,59,105,65,92},true),ah);for e=0,6 do local D=0.5+e*0.357;bu(50+bi(D)*12,91+bp(D)*9,1.3)end
elseif h==5 then bA(bc,2,nil,0.5);aO({37,91,50,114,63,91,50,98,37,91});ap({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ah)elseif h==6 then ai(bc);ai({37,84,63,84,65,97,35,97,37,84});ak(38,90,24,1);ak(38,94,24,1)
elseif h==7 then ai(bc);aO({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for e=0,2 do ak(49,103+e*4,2.4,2.4)end;for G,o in ipairs({8,78})do ak(o,100,14,1);ak(o,103,14,1)end;ak(34,97,1,8);ak(65,97,1,8)elseif h==8 then ap({{37,92,43,102,50,99,57,102,63,92}},ah);ai({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});ak(33,101,3,3);ak(64,101,3,3);ak(43,109,14,1)
else ap({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ah);bZ({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);Z(J({33,94,34,106,42,110,44,107},true),2);Z(J({67,94,68,103,66,108},true),2);bu(66,109,2.4)end
Z(en,ah)for G,o in ipairs({-1,1})do local V=J({50+o*(N-2),46,50+o*(N+3),43,50+o*(N+5.5),48,50+o*(N+3.5),56,50+o*(N-1),61});if cc then aO(V)end;Z(V,ah);if aA then Z(J({50+o*(N+3),47,50+o*(N+0.5),51,50+o*(N+2.5),55},true),0)end end
local fm=J(hp(al));aO(fm,not cc and 74)local c3={50+al[5]+0.5,al[6],50+al[7],al[8],50+al[9],al[10],50+al[11],al[12],50+al[13],al[14],50+al[13]-4,al[14]-2,50+al[11]-6,al[12]-3,50+al[9]-9,al[10],50+al[7]-5,al[8]+3,50+al[5]-3,al[6]+2}
bZ(J(c3),0.85);Z(fm,ah)local V=K[4]for G,o in ipairs({-1,1})do
local w=50+o*aB
local function aZ(...)local c={...};for A=1,#c,2 do c[A]=w+o*c[A];c[A+1]=Q+c[A+1]end;return c end
local u=V==2 and 4.2 or V==3 and 2 or V==5 and 2.6 or 3.3
local ca=V==6 and J(aZ(-6.5,1.5,-2,-2.6,3,-u-0.4,7.5,-2.2),true)or V==5 and J(aZ(-6.5,-0.6,-2,-u,3,-u+0.4,7,1.4),true)or J(aZ(-6.5,0.8,-2.5,-u+0.3,2.5,-u,7,-0.2),true)
local hm=J(aZ(-6.5,0.8,-2,u*0.75,3,u*0.7,7,V==6 and-2 or V==5 and 1.4 or-0.2),true)local eR=V==2 and 2.7 or 2.4
ai(aV(w,Q-(V==3 and 0.2 or 0.5),eR,10,L(eR,u-0.4)))if aA then ak(w-1.3,Q-1.9,1.1,1.1)end
Z(ca,aA and 2 or _.coarse and 0 or 1);if not _.coarse then Z(hm,0)end
if aA and V~=3 then Z(J(aZ(-5,-u-1.2,1,-u-2.6,7,-u+0.2),true),0)end
if V==4 then ap({aZ(6.5,-0.4,10,-3),aZ(4.5,-2.4,7.5,-5.6),aZ(2,-3.2,3.6,-6.4)},0)end
if V==5 or ab>=50 then Z(J(aZ(-5,u+1.8,1,u+3.6,6,u+1.4),true),0)end
if aA then bZ(aZ(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),o>0 and 0.9 or 2.2,2)end
local r=K[5]local c=r==3 and 3.6 or r==5 and 1 or r==6 and 3 or 2.2
local D,Y,cA=-9.5,-10.5,-7.5
if r==2 then D,Y,cA=-8.5,-12.5,-8 elseif r==4 then D,Y,cA=-11.5,-10.5,-6 elseif r==6 then D,Y,cA=-7,-10,-10.5 elseif r==1 then D,Y,cA=-9.5,-10,-9 end
ai(J(aZ(-8,D,0,Y,8.5,cA,1,Y+c,-7.5,D+c)))
end
local C=K[6]local bm=C==4 and 7 or C==5 and 5 or C==1 and 4.2 or 5.2
local ae=hA+(C==2 and 2 or C==3 and 2.5 or C==1 and-1 or 0)local cd=C==3 and 4.5 or C==6 and 4.5 or 2.6
local hL=C==5 and J({52.5,ae-8,53,ae-5},true)or J({53.5,Q-2,50+cd-(C==2 and 0.6 or 0),(Q+ae)/2-1,C==6 and 51 or 52.5,ae-5,54,ae-2},true)
Z(hL,C==3 and ah or 0)if C==5 then Z(aV(50,ae-2.5,4,12,3.6),0)end
Z(J({50-bm,ae-3,50-bm-0.6,ae,50-bm+2,ae+1.2,47.5,ae+0.4,50,ae+2,52.5,ae+0.4,50+bm-2,ae+1.2,50+bm+0.6,ae,50+bm,ae-3},true),0)ai(aV(50-bm*0.52,ae+0.4,1.5,8,0.9));ai(aV(50+bm*0.52,ae+0.4,1.5,8,0.9))
bZ({53,Q+4,56,ae-6,50+bm+2,ae-2,53.5,ae-3,53,Q+4},0.6,2)if aA then ap({{49,ae+4,48.6,z-4},{51,ae+4,51.4,z-4}},0)end
local Y=bl==1 and(K[7]==6 and 6 or 2)or bl==2 and 5 or K[7]local aK,r,a0=-1,-1,0
if Y==2 or Y==6 then aK,r,a0=-2.6,-2.6,1.2 elseif Y==4 then aK,r=0.6,-3 elseif Y==5 then aK,r,a0=2,2,-0.6 end
if Y==6 then
local ac=J({39,z+aK,50,z-0.5,61,z+r,57,z+5,50,z+7,43,z+5});ai(ac);ak(42.5,z+0.6,15,2)else
local d2=Y==3 and 3.6 or 2
ai(J({40,z+aK,46,z-d2,50,z-d2+1,54,z-d2,60,z+r,55,z+a0+0.7,50,z+a0+1,45,z+a0+0.7}))
Z(J({39,z+aK,45,z+a0+0.6,50,z+a0+0.8,55,z+a0+0.6,61,z+r},true),ah)Z(J({43.5,z+a0+(Y==3 and 4 or 3),50,z+a0+(Y==3 and 6 or 4.6),56.5,z+a0+(Y==3 and 4 or 3)},true),0)end
if aA and T~=4 and T~=5 and T~=8 then bZ({45,z+7,55,z+7,53,z+9.5,47,z+9.5,45,z+7},0,2)end
if Y==2 and aA then ap({J({37,z-5,35,z-2,36,z+1},true),J({63,z-5,65,z-2,64,z+1},true)},0)end
local aq=al[16]-89
if T==5 or T==8 then
local l=T==8 and 14 or 0
local a=J({50-N+0.5,50,50-N,66,34,84+aq+l*0.5,42,94+aq+l,50,97+aq+l,58,94+aq+l,66,84+aq+l*0.5,50+N,66,50+N-0.5,50,50+N-5,62,61,z-6,50,z-5,39,z-6,50-N+5,62})
aX(a,{{30,70,37,84+aq,43,93+aq+l},{42,84,46,92+aq+l},{57,84,54,93+aq+l},{70,70,63,84+aq,58,92+aq+l}})local ac=aV(50,z+1.5,9.5,12,4.6);aO(ac);ai(J({42,z+aK*0.4,50,z-1,58,z+r*0.4,50,z+1.6}));Z(J({44,z+3.4,50,z+4.8,56,z+3.4},true),0)
elseif T==4 then aX(J({43,z+7,50,z+5.5,57,z+7,56,93+aq,50,99+aq,44,93+aq}),{{47,z+8,48,96+aq},{53,z+8,52,96+aq}})elseif T==6 then for e=0,33 do local D=0.2+e*0.083;local o=N-4-e%3*3;local w,E=50+bi(D)*o,66+bp(D)*(20+aq-e%2*5);if E>z+3 or w<38 or w>62 then Z({w,E,w+0.4,E+1.6},0)end end
elseif T==7 or T==9 then for G,o in ipairs({false,true})do local a={50-N-0.5,42,50-N+4,42,50-N+6,64,50-N+8,72,50-N+2,70,50-N-0.5,42};aX(o and eL(a)or a)end end
if T==2 or T==5 or T==8 then aX(J({50,z-6.5,57,z-6,64,z-0.5,56,z-1.5,50,z-2.4,44,z-1.5,36,z-0.5,43,z-6}),{{43,z-2,47,z-5},{57,z-2,53,z-5}})
elseif T==3 or T==9 then aX(J({50,z-6,57,z-5.6,65,z-7,70,z-10,69,z-4,60,z-0.6,50,z-2.2,40,z-0.6,31,z-4,30,z-10,35,z-7,43,z-5.6}))end
if ab>=40 then ap({J({42.5,ae,37.5,z-4,37,z+1},true),J({57.5,ae,62.5,z-4,63,z+1},true)},0)end
if ab>=52 then ap({J({37,33,50,31.5,63,33},true),J({40,29,50,27.5,60,29},true)},0)end
if ab>=60 then for G,o in ipairs({-1,1})do local w=50+o*(aB+8);ap({{w,Q-1,w+o*4,Q-4},{w,Q+1,w+o*4.5,Q+1},{w,Q+3,w+o*4,Q+5.5}},0)end;ap({J({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local e=K[12]if e==2 then for o=0,10 do local w=o%2==0 and 34+o*1.1 or 56+o*1.1;bu(w,ae-5+o*7%5,0.45)end
elseif e==3 then bu(62,z-3,1.3)elseif e==4 then ap({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif e==5 then ap({J({50,84+aq,49.4,86+aq,50,88+aq},true),J({35,71,33.6,74,35,77},true),J({65,71,66.4,74,65,77},true)},0)
elseif e==6 then Z({47.5,Q-9,48.6,Q-5},0);Z({52.5,Q-9,51.4,Q-5},0)end
if am and am[2]then
if am[2]=='curls'then
local a={}for o=0,14 do local D=3.35+o*0.253;local l=o%2==0 and 38 or 32;a[#a+1]=50+bi(D)*l;a[#a+1]=42+bp(D)*(l+2)end
for o=7,0,-1 do local D=3.4+o*0.5;a[#a+1]=50+bi(D)*25;a[#a+1]=43+bp(D)*(o%2==0 and 17 or 22)end
local as={};for o=0,6 do local D=3.6+o*0.4;local w,E=50+bi(D)*30,41+bp(D)*29;as[#as+1]={w-3,E+2,w-1,E-2,w+3,E-1,w+2,E+3}end
aX(J(a),as)else
local a=J(am[2]);aX(a,am[3]);if am.two then aX(eL(a))end
end
if am.bun then aX(aV(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if am.crown then for o=0,8 do local D=3.5+o*0.348;aX(aV(50+bi(D)*31,36+bp(D)*31,5.6,10,4.4))end end
if am.braid then for o=0,4 do aX(aV(81-o*0.6,62+o*9,6.4-o*0.5,10,5.4),{{78-o,60+o*9,83-o,65+o*9}})end;ai({76,102,84,102,84,105,76,105,76,102})end
end
if av==2 then for G,o in ipairs({-1,1})do Z(aV(50+o*aB,Q,8.6,18),ah);Z({50+o*(aB+8.6),Q-1,50+o*N,Q-3},ah)end;Z(J({50-aB+8.4,Q-1,50,Q-3,50+aB-8.4,Q-1},true),ah)elseif av==3 then for G,o in ipairs({-1,1})do local w=50+o*aB;Z({w-9,Q-6,w+9,Q-6,w+7.5,Q+6,w-7.5,Q+6,w-9,Q-6},3);ai({w-9.5,Q-7,w+9.5,Q-7,w+9,Q-4.5,w-9,Q-4.5,w-9.5,Q-7});Z({50+o*(aB+9),Q-5,50+o*N,Q-4},2)end;Z({47,Q-3.5,53,Q-3.5},2)
elseif av==4 then local a=J({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aO(a);bA(a,2,{J({24,24,34,10,52,6},true),J({60,23,68,12,76,12},true)},0.9);Z(a,ah);ai(J({19,31,50,24,81,31,76,37,50,32,24,37}))elseif av==5 then ai({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{J({32,12,36,3,44,1},true)});ai(J({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));ak(25,17,50,1);ak(25,20.5,50,1)
elseif av==6 then
local a=J({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aO(a);Z(a,ah);ap({J({26,30,38,16,58,10},true),J({18,60,20,78,34,92},true),J({82,60,80,78,66,92},true),J({46,94,40,104,36,108},true),J({54,94,60,104,66,108},true)},0)
for o=0,10 do local D=3+o*0.33;bu(50+bi(D)*34,46+bp(D)*36,1.6)end
elseif av==7 then ap({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif av==8 then ai(aV(50-aB,Q,8.6,14,7.6));ap({{50-aB-7,Q-4,50-N,Q-12},{50-aB+6,Q-5,50+N-2,25}},2)
elseif av==9 then for G,o in ipairs({-1,1})do local w=50+o*(N+3.5);Z({w,58,w,61},0);bu(w,64,2.6);if aA then ak(w-1.2,62.6,1,1)end end
elseif av==10 then local a=J({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aO(a);Z(a,ah);ap({J({36,18,34,4,30,-2},true),J({50,16,50,2},true),J({64,18,66,4,70,-2},true)},0);Z(J({23,20,50,16,77,20},true),ah)
elseif av==11 then ai(J({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aO(a);Z(a,ah);bu(50,10,3);ak(48.5,4,3,10);ak(46,7.5,8,2.4);ai(J({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif av==13 then for G,o in ipairs({-1,1})do ai(aV(50+o*aB,Q,9,14,7.4))end;ap({{50-aB,Q-3,50+aB,Q-3},{50-aB-8,Q-2,50-N,Q-4},{50+aB+8,Q-2,50+N,Q-4}},1)elseif av==12 then ai(J({58,z+1,70,z+6,72,z+3,82,z+3,81,z+14,73,z+14,71,z+9,58,z+3.5}));ak(74,z+3.4,6,1);ap({J({77,z,80,z-6,76,z-12,80,z-18},true)},0)end
end
local cL,cq={},{}function _.draw(w,E,bP,eW,ab,bl)ab=ab or 30
local ek=ab<15 and 10 or ab>=66 and 66 or ab>=60 and 60 or ab>=58 and 58 or ab>=52 and 52 or ab>=50 and 50 or ab>=40 and 40 or 30
local b_=bP..':'..tostring(eW)..':'..ek..':'..(bl or 0)
local aK=cL[b_]if not aK then
aw,aQ,aA=bP,{},bP>=0.7 and not _.coarse
gk(_.parse(eW),ek,bl)aK={}for e,a in ipairs(aQ)do
local T={a.w or 0}for A=1,#a do T[A+1]=H(a[A]+40,0,255)end
aK[e]=string.char(table.unpack(T))end
aQ=nil
cL[b_]=aK;cq[#cq+1]=b_
if#cq>8 then cL[table.remove(cq,1)]=nil end
end
w,E=x(w),x(E)for G,a in ipairs(aK)do
local N=a:byte(1)if N>0 then local D,T,h=a:byte(2,4);b.cut(w+D-40,E+T-40,h-40,N)else
local c,ac={a:byte(2,-1)},E+b.oy-40
for A=1,#c,2 do c[A],c[A+1]=c[A]+w-40,c[A+1]+ac end
b.g:polyline(c)end
end
end
function _.forget()cL,cq={},{}end
function t.portrait(w,E,a,bP,bl)_.draw(w,E,bP,_.of(a),a.birthY and t.age(a)or a.age,bl)end
local function gQ(...)return(f.F[3012]or f.cold(3012,function()return _,t,d,b,I end))(...)end
f.reg('face',{screens={face=gQ}})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aL=b.L,b.esc,b.unesc
local j,p,F,t,bg=b.World,b.Civic,b.Know,b.Hero,b.Store
local a3={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local f_={[1]={'У�PzeC~A�z@�'},[2]={'�O�X� D@IY�O'},
[3]={'�@Bod]-4 DJ�'},[4]={'��    : +6 '},[5]={'Р �   +1  '},[6]={'М �  +1  '},
[7]={'��PuFzIAYX'},[8]={'����X�C�'},[9]={'Рs�M�*�Pze'},[10]={'З�dP �O� JS'},
[15]={'ХH&] �'},[16]={'Г&]NUpi� Nф'},[17]={'З*C�D�Vy'},}local i={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}i.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}i.on,i.off={},{}function i.tidy(...)return(f.F[3013]or f.cold(3013,function()return i end))(...)end
function i.worn(R)local O=i.SLOT[R];return O~=nil and i.on[O]==R and(i.bag[R]or 0)>0 end
function i.canWear(R)i.tidy();local O=i.SLOT[R];return O~=nil and not i.on[O]and(i.bag[R]or 0)==0 end
local function eq(R,o)return o-(i.worn(R)and 1 or 0)end
function i.dress(...)return(f.F[3014]or f.cold(3014,function()return f,t,i,d,b end))(...)end
function i.catalog()return a3 end
function i.def(R)return a3[R]end
function i.note(R)local C=f_[R];return C and d(C[1],C[2])or''end
function i.shiftRelief(n)return n and(n.load or 1)>=2 and i.hasItem(3)and 4 or 0 end
function i.bagWeight()local N=0
i.tidy()for R,dJ in pairs(i.bag)do
local l=a3[R]if l and not l[9]and R~=1 and R~=2 and R~=7 then N=N+l[4]*eq(R,dJ)end
end
return N
end
function i.bagVolume()local v=0
i.tidy()for R,dJ in pairs(i.bag)do
local l=a3[R]if l and not l[9]and R~=1 and R~=2 and R~=7 then v=v+l[5]*eq(R,dJ)end
end
return v
end
function i.hasItem(R)local a=b.person
if R==1 then return(a and a.rations or 0)>0 end
if R==2 then return(a and a.meds or 0)>0 end
if R==7 then return a and a.tent==true end
return(i.bag[R]or 0)>0
end
function i.initTownState(g)local c=j.Cities()[g]local as={cid=g,dirty=false,stock={},locker={},cash=c and(80+c.class*90)or 100}for G,l in ipairs(a3)do
if b.year>=l[7]then
local gf=(c and c.ghost)and 0 or(c and c.class==1 and l[8]>4 and l[8]~=7)and 0 or(3+(g+l[1])%6)as.stock[l[1]]=gf
end
end
return as
end
function i.packTownState(as)local dM,dN={},{}for e,v in pairs(as.stock or{})do dM[#dM+1]=e..':'..v end
for e,v in pairs(as.locker or{})do if v>0 then dN[#dN+1]=e..':'..v end end
return(as.cash or 100)..'|'..table.concat(dM,',')..'|'..table.concat(dN,',')end
function i.unpackTownState(...)return(f.F[3015]or f.cold(3015,function()return i end))(...)end
function i.localPrice(c,cn)
local a8=1.0
if c and c.now>0 then
for G,B in ipairs(c.items)do
if(B==9 and cn[8]==3)or(B==10 and cn[1]==2)or(B==26 and cn[1]==5)then
a8=0.8
end
end
end
if b.Events and b.Events.priceMult then a8=a8*b.Events.priceMult(c,cn[1])end
return m(1,x(cn[6]*a8))
end
function i.buy(...)return(f.F[3016]or f.cold(3016,function()return f,t,a3,i,F,d,bg,b,j,m end))(...)end
function i.sell(...)return(f.F[3017]or f.cold(3017,function()return f,a3,i,d,bg,b,j,I,m end))(...)end
function i.weeklyRoomRent(c)local eY=p.monthlyRoomRent(c)if not eY then return nil end
return m(4,x(eY*7/30))end
function i.startLease(...)return(f.F[3018]or f.cold(3018,function()return f,i,F,d,b,j,m,x end))(...)end
function i.accrueRentNight()local aj=i.lease
if not aj then return 0 end
local bR=aj.weekly or m(4,x((aj.monthly or 28)/4))aj.weekly=bR
aj.unpaidExact=(aj.unpaidExact or 0.0)+(bR/7.0)
aj.nightsLived=(aj.nightsLived or 0)+1
if aj.nightsLived%7==0 then
return i.settleAccruedRent()end
return 0
end
function i.settleAccruedRent(...)return(f.F[3019]or f.cold(3019,function()return i,b,m,L,x end))(...)end
function i.terminateLease()local aj=i.lease;local a=b.person
if not aj or not a then return 0 end
local eJ=math.ceil((aj.unpaidExact or 0)-1e-6)local b1=(aj.deposit or 0)-eJ
if b1>=0 then
a.cash=a.cash+b1
else
local dH=-b1
local an=L(a.cash,dH)
a.cash=a.cash-an
if dH>an then a.rentDebt=(a.rentDebt or 0)+(dH-an)end
end
i.lease=nil
i.syncHousing()b.dirty=true
return eJ
end
function i.onHexEnter(hy)local hx=j.S(hy)if i.lease and hx~=i.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local gi=i.terminateLease()if bg then
bg.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..d('��  e�]@Bq��FN�M$')..gi)end
end
i.syncHousing()end
function i.syncHousing()
local a=b.person
if not a then return end
local g=j.S(b.hero)local e2=g and i.ownedHome[g]if b.Trip and b.Trip.hotel(g)then a.housing,a.homeCid='hotel',0
elseif i.lease and i.lease.cid==g then a.housing,a.homeCid='rent',g
elseif e2 and not e2.tenant then a.housing,a.homeCid='own',g
elseif g and g==a.home and not a.noKin then a.housing,a.homeCid='relatives',g
else a.housing,a.homeCid='none',0 end
end
function i.homePrice(c)local bR=i.weeklyRoomRent(c)if not bR then return nil end
local aW=p.econState(c)return x(bR*144*(aW.id=='boom'and 1.2 or aW.id=='decline'and 0.7 or 1))
end
function i.buyHome(...)return(f.F[3020]or f.cold(3020,function()return f,p,i,d,b,j,m,x end))(...)end
function i.homeValue(g,u)u=u or i.ownedHome[g]local c=j.Cities()[g]
return u and I((i.homePrice(c)or 200)*(u.f or 1)*(0.3+0.05*u.cond))or 0
end
function i.repairCost(g,u)u=u or i.ownedHome[g];return m(4,I((i.homePrice(j.Cities()[g])or 300)*0.025*(u and u.f or 1)))end
i.flats={}function i.props(g)
local M={}if i.ownedHome[g]then M[1]=i.ownedHome[g]end
for G,u in ipairs(i.flats)do if u.cid==g then M[#M+1]=u end end
return M
end
function i.allProps()local M={}for g,u in pairs(i.ownedHome)do M[#M+1]={g,u}end
for G,u in ipairs(i.flats)do M[#M+1]={u.cid,u}end
return M
end
function i.addProp(g,u)if i.ownedHome[g]then u.cid=g;i.flats[#i.flats+1]=u else u.cid=nil;i.ownedHome[g]=u end
i.syncHousing()return u
end
function i.removeProp(g,u)if i.ownedHome[g]==u then
i.ownedHome[g]=nil
for e,K in ipairs(i.flats)do if K.cid==g then table.remove(i.flats,e);K.cid=nil;i.ownedHome[g]=K;break end end
else for e,K in ipairs(i.flats)do if K==u then table.remove(i.flats,e);break end end end
i.syncHousing()end
function i.moveInto(g,u)
local be=i.ownedHome[g]if be~=u then
for e,K in ipairs(i.flats)do if K==u then table.remove(i.flats,e);break end end
u.cid=nil;i.ownedHome[g]=u
if be then be.cid=g;i.flats[#i.flats+1]=be end
end
u.tenant,u.mode=false,nil
if i.lease and i.lease.cid==g then i.terminateLease()end
i.syncHousing()end
function i.rentIncome(u,c,cX)cX=cX or u.mode
if cX=='rooms'or cX=='beds'then return b.Home.roomIncome(u,c)end
local ca=u.up or{}local e=(u.f or 1)*(0.5+0.06*u.cond)*(1+(ca.furn and 0.2 or 0)+(ca.pipes and 0.12 or 0)+(ca.power and 0.08 or 0)+(ca.stove and 0.05 or 0))
return m(1,I((i.weeklyRoomRent(c)or 6)*e+0.5))end
function i.week(a,q)for G,V in ipairs(i.allProps())do
local g,u=V[1],V[2]local c=j.Cities()[g]a.cash=m(0,a.cash-m(1,x(u.upkeep/4)))if u.tenant and c and not c.ghost and u.cond>=3 then
local cm=i.rentIncome(u,c)a.cash=a.cash+cm
if q then q.earned=q.earned+cm end
end
u.wear=(u.wear or 0)+(not u.tenant and 1 or(u.mode=='beds'or u.mode=='rooms')and(b.Home.count(u,'dorm')>0 and 4 or 3)or 2)if u.wear>=14 then
u.wear=0;u.cond=m(1,u.cond-1)
if u.cond==4 then b.log(d('�'),d('Ж~�uHMs��]')..(b.Market and b.Market.homeName(u)or d(''))..', '..j.title(c)..'.')end
if u.cond==2 and u.tenant then b.log(d('�'),d('Ж~�^ъJ]�j �CR.'))end
end
end
local aj=i.lease
if aj and(a.rentDebt or 0)>0 then
if a.cash>0 then
local an=L(a.cash,a.rentDebt);a.cash=a.cash-an;a.rentDebt=a.rentDebt-an
end
if a.rentDebt>=2*(aj.weekly or 8)then
i.terminateLease()b.log(d('Ж�'),d('�fPR~ABY.'))
if q then q.stopReason=d('�fPR~]Y B~� �CW=R.')end
elseif q and a.rentDebt>0 then
q.stopReason=d('Х� �Y B~�]')..b.dollars(a.rentDebt)
end
end
end
local function h0(...)return(f.F[3021]or f.cold(3021,function()return f,t,a3,i,d,b end))(...)end
local function gK(...)return(f.F[3022]or f.cold(3022,function()return t,a3,i,d,bg,b,j,I,m end))(...)end
local function gG(...)return(f.F[3023]or f.cold(3023,function()return f,a3,i,d,bg,b,j,m,L,x,h0 end))(...)end
function i.pack()local T={}for e,v in pairs(i.bag)do if v>0 then T[#T+1]=e..':'..v end end
local aj=i.lease
local hn=aj and table.concat({aj.cid,aj.kind,aj.weekly or 8,aj.startDay,string.format('%.4f',aj.unpaidExact or 0),aj.deposit or 0},':')or''
local dF={}for g,u in pairs(i.ownedHome)do
dF[#dF+1]=table.concat({g,u.cond,u.upkeep,u.tenant and 1 or 0,u.rentRate},':')end
return table.concat(T,',')..'|'..hn..'|'..table.concat(dF,',')end
function i.unpack(U)i.bag,i.lease,i.ownedHome,i.flats={},nil,{},{}
i.on,i.off={},{}if not U or U==''then return end
local gj,dC,hE=U:match('^([^|]*)|([^|]*)|(.*)$')for a1 in(gj or''):gmatch('[^,]+')do local e,v=a1:match('^(%d+):(%d+)$');if e then i.bag[tonumber(e)]=tonumber(v)end end
if dC and dC~=''then
local g,dz,bR,dO,h9,gA=dC:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if g then
local fB=tonumber(bR)i.lease={cid=tonumber(g),kind=dz,weekly=fB,monthly=fB*4,startDay=tonumber(dO),unpaidExact=tonumber(h9),deposit=tonumber(gA)}
end
end
for a1 in(hE or''):gmatch('[^,]+')do
local g,dl,ia,h2,hN=a1:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if g then i.ownedHome[tonumber(g)]={cond=tonumber(dl),upkeep=tonumber(ia),tenant=h2=='1',rentRate=tonumber(hN)}end
end
end
b.Items=i
f.reg('items_housing',{bagWeight=i.bagWeight,bagVolume=i.bagVolume,weeklyRoomRent=i.weeklyRoomRent,initTownState=i.initTownState,packTownState=i.packTownState,unpackTownState=i.unpackTownState,accrueRentNight=i.accrueRentNight,
settleAccruedRent=i.settleAccruedRent,terminateLease=i.terminateLease,onHexEnter=i.onHexEnter,pack=i.pack,unpack=i.unpack,week_end=i.week,extra=function()local c9={}for g,u in pairs(i.ownedHome)do c9[g]=u.wear or 0 end
return{on=i.on,off=next(i.off)and(function()local ac={};for R in pairs(i.off)do ac[#ac+1]=R end;return ac end)()or nil,fl=i.flats,wear=c9,nights=i.lease and i.lease.nightsLived or nil}end,setExtra=function(w)i.flats=w.fl or{}i.on,i.off=w.on or{},{};for G,R in ipairs(w.off or{})do i.off[R]=1 end
for g,N in pairs(w.wear or{})do if i.ownedHome[g]then i.ownedHome[g].wear=N end end
if i.lease then i.lease.nightsLived=w.nights or 0 end
end,deal_cards=function(aP)if i.lease then
local c=j.Cities()[i.lease.cid]aP[#aP+1]={
d('А (')..(c and j.title(c)or'?')..'): $'..(i.lease.weekly or 8)..d('/= ·Wr@E$')..x(i.lease.unpaidExact),b.go('housing')}end
end,screens={shop=gK,housing=gG},})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d=b.L
local j,t,bg=b.World,b.Hero,b.Store
local y={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function y.shelterInfo(a)local g=j.S(b.hero)local i=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',d('�'),f.cfg.sleepDorm
end
if i and i.syncHousing then i.syncHousing()end
if a.housing=='hotel'then return'home',d('Г�'),f.cfg.sleepHome end
if g and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and i and i.lease and i.lease.kind=='dorm'then
return'dorm',d('��'),f.cfg.sleepDorm
end
local by=a.housing=='own'and d('� ')
or a.housing=='relatives'and d('У ')or d('�ъ�+[ZQ')return'home',by,f.cfg.sleepHome
elseif a.tent then
return'tent',d('�'),f.cfg.sleepTent
end
return'open',d('��F�AV'),f.cfg.sleepOpen
end
function y.shiftEnergyCost()local n=b.Jobs and b.Jobs.current
if not n then return 0 end
local bY=(n.load==1 and 3 or n.load==2 and 5 or 7)+(y.tempo=='hard'and 2 or 0)return bY*8+(t.trait(b.person,'lame')and n.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(n)or 0)
end
local function bI(a)local n=b.Jobs and b.Jobs.current
local g=n and n.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=g,startCraft=g and t.craftLevel(a,g)or 0,}end
function y.dayLimit()local bT=b.Jobs and b.Jobs.current
local cJ=bT and b.weekday()<=5 and bT.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bT.leaveUntil or 0)
return cJ and 15*60 or 23*60,cJ
end
function y.minutesLeft()return y.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function y.spend(eX)if y.minutesLeft()<eX then
local G,cJ=y.dayLimit()b.err=cJ and d('��X[��^@:^wXdCs[�~�G�TC��@�P�.')
or d('�@Iq�~[—�BQG�TC��@�P�.')return false
end
local Y=(b.hour or 8)*60+(b.minute or 0)+eX
b.hour,b.minute=I(Y/60),Y%60
b.dirty=true
return true
end
local fL={[2]=31,[4]=42,[7]=56}
function y.dailyBurn(q)local dA=q and q.loadToday or 1
return(dA==3 and 34 or dA==2 and 31 or 28)+(dA>0 and y.tempo=='hard'and q and q.loadToday and 2 or 0)end
local function gD(a,q)local gl=y.dailyBurn(q)q.loadToday=nil
local aJ=0
local bE=b.Jobs and b.Jobs.current
local e6=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if e6 then aJ=29
elseif j.S(b.hero)and a.cash>=2 then
local b5=y.foodPlan
local fu=(8-b.weekday())%7+1
if b5>2 and a.cash<b5*fu then b5=a.cash>=4*fu and 4 or 2 end
local gz=b.Events and b.Events.foodExtra()or 0
local bF=L(a.cash,b5+gz)a.cash=a.cash-bF
q.foodSpent=q.foodSpent+bF
aJ=fL[b5]or 31
if b5>=7 then a.mood=H((a.mood or 60)+4,0,100);a.stress=m(0,(a.stress or 0)-2)end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aJ=40
elseif bE and j.S(b.hero)and(bE.owed or 0)+2<=bE.weeklyPay*(bE.shiftsDone or 0)/5 then
bE.owed=(bE.owed or 0)+2;aJ=31
q.note=d('�=�zY:PM��.')
elseif j.S(b.hero)and a.satiety<45 then
aJ=26;a.mood=H((a.mood or 60)-4,0,100);a.stress=L(100,(a.stress or 0)+2)q.note=(j.city(b.hero)or{}).class==1 and d('�p~A�=]HFU�A�� X�^UV.')or d('Е���&pTRd*DYU:^ �FQE YT�.')
end
if not bE and not e6 and j.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
q.stopReason=d('�@AorXFBN&WVG�O]�М��F�Р&�G�HDW��P��FBo�A�I��+.')
end
a.satiety=H(a.satiety-gl+aJ,0,100)if aJ==0 and a.satiety<30 then
q.stopCode='hunger'q.stopReason=d('ЕDI�:W�A@�FAhfU.')end
end
function y.passNight(q,ct)local a=b.person
if not a or not a.alive then return'dead'end
q=q or y.acc or bI(a)local i,s=b.Items,b.Jobs
f.emit('day_step',a,q)if a.cash<4 and b.Biz then for G,K in ipairs(b.Biz.firms)do if K.cash>=15 then K.cash=K.cash-10;a.cash=a.cash+10;break end end end
gD(a,q)if i and i.lease then
local hz=(i.lease.weekly or 8)/7.0
i.accrueRentNight()q.rentAccrued=q.rentAccrued+hz
end
local di=ct or(y.shelterInfo(a))local d_=di=='open'and j.city(b.hero)if d_ and not d_.ghost and a.cash>=2 then
local eI=d_.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-eI;q.rentAccrued=q.rentAccrued+eI;di='dorm'q.note=q.note or d('��WG�OTC~�]�М��F�Ж~��.')end
local be=a.health
t.sleepNight(a,di)if a.alive and a.health<35 and be>a.health and not q.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
q.stopCode='ill';q.stopReason=d('ЗeCorX]')..x(a.health)..d('G���PNF=BA�.')
end
local hu,by,ae=b.future(1)local hD=b.year
b.day=hu;b.date(by);b.year=ae;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
q.daysLived=q.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then t.birthday(a)end
if b.year>hD then f.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if s and s.current then q.earned=q.earned+s.closePayWeek(q)end
f.emit('week_end',a,q)end
if not a.alive then y.die(q);return'dead'end
if q.stopReason then return'paused'end
return'ok'end
y.finishDayEvening=y.passNight
function y.die(q)q=q or{}q.stopReason=d('ЖIH[wpJf.')y.remainingDays,y.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if f.screens.bio_end then b.screen='bio_end'end
end
function y.travel(a6,ct,q)local a=b.person
q=q or bI(a)a6=m(1,x(a6))local eZ=ct=='ride'and 24 or 22
while(b.hour or 8)+a6>=eZ do
a6=a6-(eZ-(b.hour or 8))if y.passNight(q,ct)=='dead'then return false,q end
if ct=='ride'then a6=a6-8 end
if a6<=0 then a6=0;break end
end
b.hour=L(22,(b.hour or 8)+m(0,a6))return a.alive,q
end
function y.restDay()local a=b.person
local q=bI(a)a.stress=m(0,(a.stress or 0)-12)a.mood=H((a.mood or 50)+6,0,100)
local bT=b.Jobs and b.Jobs.current
if bT and b.weekday()<=5 then bT.lastShiftDay=b.elapsed end
return y.passNight(q)end
function y.stepOneDay(q)local a=b.person
if not a or not a.alive then return'dead'end
q=q or bI(a)f.emit('morning',a,q)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return y.passNight(q,'dorm')end
if(a.illness or 0)>=2 then
q.stopCode='ill'q.sickDays=(q.sickDays or 0)+1
local as=y.passNight(q)if as~='dead'and(a.illness or 0)>=2 then
q.stopReason=d('�iRE�iATG��@PN ~ASD�.')
return'paused'end
return as
end
local fz=b.weekday()local s=b.Jobs
if s and s.current and fz<=5 and s.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local c=j.Cities()[s.current.cid]if c and#c.cells>2 and a.cash>=1 and j.S(b.hero)==s.current.cid then
a.cash=a.cash-1;q.transitSpent=q.transitSpent+1
end
q.loadToday=s.current.load
local fD,dR=s.workShift(y.tempo)q.daysWorked=q.daysWorked+(fD or 0)if(fD or 0)==0 then q.loadToday=nil end
if dR=='event'and s.pendingEvent then
return'event'elseif type(dR)=='string'then
q.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'q.stopReason=dR
a.stress=m(0,(a.stress or 0)-8)return y.passNight(q)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif fz>=6 then
a.stress=m(0,(a.stress or 0)-12)a.mood=H((a.mood or 50)+6,0,100)end
return y.passNight(q)end
local function bV(q,hV)y.lastReport=q;y.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=f.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif hV then b.screen='week_report'else
local function l(aN,be)local w=x(aN-(be or aN));return(w>=0 and'+'or'')..w end
b.err=q.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..d(' ')..l(a.cash,q.startCash)
..d(' �XHDI')..l(a.energy,q.startEnergy)..d(' ·^�DI')..l(a.satiety,q.startSatiety)..(q.daysWorked>0 and d(' ·^@B&N&+')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=j.S(b.hero)and'place'or'map'end
end
end
y.afterTurn,y.newLedger=bV,bI
function y.resolveShiftChoice(et)f.tx(function()if et then et()end
local q=y.acc or bI(b.person)y.acc=q
local bO=y.passNight(q)if bO=='paused'or bO=='dead'then bV(q,true);return end
if y.remainingDays>0 then y.advanceTurn()else bV(q,q.daysLived>1)end
end)end
function y.advanceTurn(g1)local a=b.person
if not a then return end
if not a.alive then y.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
f.tx(function()local cT=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bQ=g1 or(y.remainingDays>0 and y.remainingDays)or(cT and 7 or 1)local q=y.acc or bI(a)y.acc=q
b.weekTempo=y.tempo
b.cancel=nil
for l=1,bQ do
b.busySub=d(' ')..l..d('  ')..bQ
b.pause(6)local bO=y.stepOneDay(q)if bO=='event'then
if bQ>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bO=y.passNight(q)else
y.remainingDays=bQ-l
b.screen='shift_event'return
end
end
local hH=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bO=='paused'or bO=='dead'or hH then
y.remainingDays=a.alive and m(0,bQ-l)or 0
bV(q,true)return
end
if b.cancel then
b.cancel=nil
y.remainingDays=0
if l<bQ then q.note=d('�D�U@Ej.')end
bV(q,true)return
end
end
y.remainingDays=0
bV(q,bQ>1 or q.daysLived>1)end)end
function y.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function gJ()local bH=b.Jobs and b.Jobs.pendingEvent
if not bH then b.screen='place';return end
b.header(bH.title)local E=b.wrap(bH.desc,82,442,26)for A,e1 in ipairs(bH.opts)do
b.btn(8,m(250,E+20)+(A-1)*76,464,68,e1[1],function()y.resolveShiftChoice(e1[2])
end)end
end
function y.diagnose(a,r)local hS,hT,c4=y.shelterInfo(a)local cu=y.shiftEnergyCost()local g=j.S(b.hero)if(a.illness or 0)>=1 or(r and r.stopCode=='ill')then
local eP=(a.meds or 0)>0
return{title=d('�УЖ�� ЛЕЧЕ�ИЕ: ')..t.illName(a.illness),
body=d('БY�I&O�eCA~G�jBo�XM:W�@PN ~ASD�.'),btn=eP and d('�h�ISD�')
or d('� '),act=function()if eP then
f.tx(function()a.meds=a.meds-1;a.illness=m(0,(a.illness or 1)-1);t.heal(a,8)end)else
b.screen='clinic'end
end}end
if hS=='open'and(cu>c4 or a.energy<50 or(r and r.stopCode=='exhausted'))then
return{title=d('�РИЧИ�А И�Т�ЩЕ�ИЯ: �ЕТ ЖИЛЬЯ!'),body=d('�   �:   �  24 ,    '..m(32,cu)..'. � .'),
btn=g and d('� �')or d('� '),act=b.go(g and'housing'or'map'),}end
if(r and r.stopCode=='exhausted')or a.energy<40 or(cu>0 and cu>c4)then
local dx=(y.tempo=='hard')return{title=dx and d('И�Т�ЩЕ�ИЕ: �ЛИШ��М ТЯЖЁЛЫЙ ТЕМ�!')
or d('ФИЗИЧЕ��АЯ У�ТАЛ��ТЬ (МАЛ� Б��Р��ТИ)'),body=dx
and d('�   '..cu..' ,   � '..c4..'. Т   .')
or d('Б  : '..a.energy..'  100. �  ,     .'),btn=dx and d('��s��Q�')
or d('� '),act=function()f.tx(function()y.tempo='normal';b.weekTempo='normal'y.restDay()end)end}end
if a.satiety<38 then
return{title=d('�Е��Е�А�ИЕ РЕЖЕТ �ИЛЫ И З��Р��ЬЕ!'),body=d('� '..a.satiety..'  100. Г     .'),btn=(g and a.cash>=2)and d('�w=��DYU*�$2F45 �')or d('ИOI� ='),
act=function()if g and a.cash>=2 then
if y.spend(45)then f.tx(function()a.cash=a.cash-2;a.satiety=H(a.satiety+42,0,100);a.mood=H((a.mood or 60)+5,0,100)end)end
else
y.foodPlan=m(4,y.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=d('�Ы����Е �А�РЯЖЕ�ИЕ / �ЫГ�РА�ИЕ ('..(a.stress or 0)..'/100)'),body=d('�L�WB=R]KC70W�ANDM�C=@G�ZMF ~A�X��'),
btn=d('��K��L�'),act=b.go('nerves'),}end
return{title=d('�АМ�ЧУ��Т�ИЕ � ��РМЕ — М�Ж�� �ЕЙ�Т���АТЬ'),body=d('� ('..hT..', +'..c4..' )   � . �: Б =    · � =  · � = / · Б = .'),btn=nil,act=nil,}end
function y.balance(a)local G,ar,aJ=y.shelterInfo(a)local bF=y.shiftEnergyCost()
if a.satiety<25 then aJ=I(aJ*0.65)end
return aJ-bF,ar,aJ,bF
end
local function gM(...)return(f.F[3024]or f.cold(3024,function()return d,b,y end))(...)end
local function gN()local r=y.lastReport;local a=b.person
if not r then b.screen='deals';return end
r.seen=true
b.header(d('И: ')..r.daysLived..d(' .'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local E=78
if r.stopReason then E=b.wrap(r.stopReason,E,444,28,4)+6;b.line(14,E,466,E);E=E+8
elseif r.note then E=b.wrap(r.note,E,444,26,2)+6 end
if b.Habit and not r.usual then r.usual=b.Habit.line()or''end
if(r.usual or'')~=''then E=b.wrap(r.usual,E,444,22,4)+6;b.line(14,E,466,E);E=E+8 end
local b1=a.cash-(r.startCash or a.cash)b.bold(16,E,b.dollars(a.cash)..'  ('..(b1>=0 and'+'or'')..b.dollars(b1)..')',448,26)E=E+38
local aC={}if r.daysWorked>0 then aC[#aC+1]=d(': ')..r.daysWorked end
if r.earned>0 then aC[#aC+1]=d(' ')..b.dollars(r.earned)end
if(r.bizProfit or 0)~=0 then aC[#aC+1]=d('��zRE')..b.dollars(r.bizProfit)end
if r.foodSpent+r.transitSpent>0 then aC[#aC+1]=d('=BAeB')..b.dollars(r.foodSpent+r.transitSpent)end
if r.rentAccrued>=1 then aC[#aC+1]=d('� ')..b.dollars(x(r.rentAccrued))end
if(r.family or 0)~=0 then aC[#aC+1]=d(' ')..(r.family>0 and'+'or'')..b.dollars(r.family)end
if(r.tax or 0)>0 then aC[#aC+1]=d(' ')..b.dollars(r.tax)end
if#aC>0 then E=b.wrap(table.concat(aC,' · '),E,444,25,3)+6 end
if r.craftId then
local l=t.craftLevel(a,r.craftId)-(r.startCraft or 0)if l>0 then b.text(16,E,t.craftName(r.craftId)..' +'..l..' ('..t.craftLevel(a,r.craftId)..'/100)',448,19);E=E+30 end
end
local function ad(hg,aN,be,cH)b.text(16,E,hg,130,20)
b.box(150,E+4,180,16)local K=H(x(176*aN/100),0,176)if K>0 then b.ink(152,E+6,K,12)end
local l=x(aN-(be or aN))b.bold(340,E,x(aN)..(l~=0 and('  '..(l>0 and'+'or'')..l)or'')..(cH and'  !'or''),126,19)E=E+32
end
E=E+4
ad(d('З'),a.health,r.startHealth,a.health<35)
ad(d('Б'),a.energy,r.startEnergy,a.energy<25)ad(d('�'),a.satiety,r.startSatiety,a.satiety<35)ad(d('�'),a.stress or 0,r.startStress,(a.stress or 0)>=60)if r.diary and E<420 then E=b.wrap(d('ИzOS]')..r.diary,E+6,444,23,4)end
local cj=y.diagnose(a,r)if cj.btn and cj.act and a.alive then
E=b.wrap(cj.body,E+8,444,23,4)+8
b.btn(8,L(E,560),464,60,cj.btn,cj.act)elseif b.Facts and E<510 then b.line(14,E+14,466,E+14);b.wrap(b.Owner.news()or b.Alive.news()or d('А +VC��? ')..b.Facts.line(),E+24,444,24,4)end
if y.remainingDays>0 and a.alive then
b.btn(8,640,464,58,d('Ж�JF�J�I]')..y.remainingDays,function()y.advanceTurn(y.remainingDays)end)end
b.bottom(function()b.UI.resume()end,d('З'))
end
function y.pack()return table.concat({y.tempo,y.foodPlan,y.remainingDays},':')end
function y.reset()y.tempo,y.foodPlan,y.remainingDays,y.acc,y.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function y.unpack(U)
y.reset()if not U or U==''then return end
local dY,g2,hJ=U:match('^([^:]+):(%d+):(%d+)$')if dY then y.tempo=dY;y.foodPlan=tonumber(g2)or 4;y.remainingDays=tonumber(hJ)or 0;b.weekTempo=dY end
end
b.Week=y
f.reg('time_week',{advanceTurn=y.advanceTurn,
stepOneDay=y.stepOneDay,pack=y.pack,unpack=y.unpack,deal_cards=function(aP)aP[#aP+1]={d('��W=R]s�='),b.go('week_plan')}if y.lastReport then aP[#aP+1]={d('��=O*T'),b.go('week_report')}end
end,screens={shift_event=gJ,week_plan=gM,week_report=gN,},})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aL,ao=b.L,b.esc,b.unesc,b.roll
local j,p,F,t=b.World,b.Civic,b.Know,b.Hero
local cb={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local f9={{72,0,2100,2,{'Гe�*p�'},2},{73,1908,1931,2,{'�'},2},{74,0,2100,3,{'Гe�*Q'},2},{75,0,2100,3,{'Гe�*Q'},2},
{76,0,2100,1,{'�HXD�'},1,'water'},{77,0,2100,2,{'�HXD�'},1,'water'},{78,1830,2100,1,{'ГYyS['},1,'ore'},{79,1830,2100,1,{'ГYyS['},2,'ore'},
{80,1860,2100,3,{'Э��dC�H'},2},{81,1840,2100,1,{'ЖR�+[e'},1,'station'},{82,1850,2100,1,{'�VL+�*'},2,'farm'},{83,1880,2100,1,{'� '},2,'farm'},{84,0,2100,2,{'Г�O�B��h��'},1},{85,1907,2100,2,{'ТZ&p�*'},1},{86,1900,2100,2,{'� '},1},{87,0,2100,3,{'Б�ELXU'},2},
{88,0,2100,1,{'�K+[S'},1},{89,0,2100,2,{'А'},1},{90,0,1985,2,{'Тф'},1},{91,1924,2100,2,{'Р�'},2},{92,0,1990,1,{'М'},1,'water'},{93,0,2100,2,{'МR+[DLS'},1},{94,0,2100,1,{'Г��*p'},1},{95,1870,2100,2,{'М '},2,'ore'},
{96,1860,2100,3,{'Б�[��N'},2},{97,1925,2100,3,{'Б�[��N'},2},{98,1840,2100,2,{'Б'},2},{99,1870,2100,2,{'�NUCw���'},2},{100,1890,2100,2,{'Б�E=�'},2},{101,1905,2100,3,{'РjdC�H'},2},{102,1920,2100,3,{'� ф'},2},{103,1930,2100,2,{'Б-�'},2},
{104,1900,2100,3,{'АTpS[JQ'},2},{105,1900,2100,3,{'А��LdCw���'},2},{106,0,2100,2,{'Р�N �Ц@J��'},1},{107,1985,2100,2,{'�ф'},1},{108,0,2100,2,{'��TLS'},1},{109,1880,2100,3,{'Р�N �Ц@J��'},1},{110,1890,2100,2,{'��B��'},1},{111,1950,2100,2,{'ТNK+[��N'},2},
{112,1988,2100,2,{'ТRф��*�@'},2},{113,2008,2100,3,{'� '},2},{114,0,2100,2,{'�Y�[�QU'},2},{115,0,2100,2,{'Гe�^'},2},{116,0,2100,1,{'Г'},1},{117,0,2100,1,{'Г'},1},{118,0,2100,2,{'Г'},2},{119,0,2100,2,{'Ш '},2},{120,0,2100,3,{'Ш '},2},
{69,0,2100,1,{'�X e�'},2,'plant'},{70,0,2100,1,{'�X e�'},2,'plant'},{71,0,2100,2,{'�X e�'},2,'plant'},{25,1892,2100,2,{'Гe�CэHV'},1},{26,1892,2100,1,{'Гe�CэHV'},1},{27,1905,2100,2,{'Э�'},2},
{28,1880,2100,2,{'�'},1},{29,1880,2100,1,{'�'},1},{30,1890,2100,2,{'�'},1},{31,0,1938,1,{'И��*p'},1},{32,1912,2100,1,{'А'},1},{33,1914,2100,2,{'А '},1},{34,1912,2100,1,{'ГN�DLS'},1},
{35,1840,1975,1,{'ЖR�+[e'},1,'station'},{36,1840,2100,1,{'ЖR�+[e'},1,'station'},{37,0,2100,1,{'Б'},1},{38,0,2100,1,{'�'},1},{39,0,2100,3,{'Р�N �Ц@J��'},1},
{40,0,2100,1,{'�HTR+[R'},1},{41,0,2100,1,{'�HTR+[R'},1},{42,0,2100,2,{'�HTR�*�'},2},{43,1950,2100,3,{'�HTR�*�'},1},{64,0,2100,3,{'�HdC�H'},2},
{44,1920,2100,2,{'М'},1},{45,1895,1985,2,{'ТRф�+[D��'},2},{46,1926,1990,1,{'РZDLS'},2},{47,1956,2100,2,{'Т'},2},{48,1908,2100,2,{'�'},1},{49,1865,2100,2,{'Ф'},2},{50,0,2100,1,{'�'},1},{51,1800,2100,1,{'�'},1,10},
{52,1850,2100,2,{'� '},1,11},{53,1850,2100,1,{'УD���'},2,4},{54,0,2100,1,{'Б�'},1,3},{55,1860,2100,1,{'Б�'},2,3},{56,0,2100,2,{'А'},2},{57,1890,2100,2,{'�'},2},{58,1965,2100,3,{'�rTR�*�@'},2},{59,1992,2100,2,{'У '},2},{60,1925,2100,2,{'Аэ'},2,'air'},
{61,0,2100,1,{'Ш'},1,'ore'},{62,0,2100,1,{'Р� '},1,'water'},{63,0,2100,1,{'Л'},1,'wood'},{65,0,2100,2,{'Б'},2},{66,0,2100,1,{'�'},1},{67,1870,2100,2,{'УNOCK��'},2,4},{68,1900,2100,2,{'�@dC~�'},2},
}local function h6(c,ad)if not ad then return true end
if ad=='plant'then return(c.now or 0)>0 end
if type(ad)=='number'then return c.services and c.services[ad]and c.services[ad].open>0 end
if ad=='station'then return c.station end
if ad=='air'then return c.air end
for G,h in ipairs(c.cells)do
if ad=='ore'and j.oreAt(h)or ad=='wood'and j.B(h)==1 or ad=='farm'and(j.farmAt(h)or c.class==1)then return true end
for l=1,6 do
local C=j.near(h,l)if C and(ad=='farm'and j.farmAt(C)or ad=='ore'and j.oreAt(C)or ad=='water'and j.W(C)~=nil or ad=='wood'and j.B(C)==1 and j.W(C)==nil)then return true end
end
end
return false
end
local fM={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local s={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function s.role(R)return cb[R]or cb[1]end
function s.craftForCityPlant(c)return fM[c and c.items and c.items[1]or 1]or 3 end
function s.grade(e)return(e<=1 and e or 1+(e-1)*0.5)*0.85 end
function s.effectivePay(a,gh,aG)local eo=t.craftWageBonusPct(a,aG)return x(gh*(1.0+eo/100.0)),eo
end
function s.tierLabel(dW)if dW>=4 then return d('РUXTRI(4/4)')
elseif dW==3 then return d('��^�JD (3/4)')elseif dW==2 then return d('�� (2/4)')else return d('� (1/4)')end
end
function s.listVacancies(g,es,e9)local c=j.Cities()[g]
if not c or c.ghost then return{}end
local em=p.meanWeeklyWage(c)if not em then return{}end
local a=b.person
local aW=p.econState and p.econState(c)or{id='stable',mult=1.0,ratio=0.85}local hU=((c.d and c.d.jobs>c.d.work)and 1.08 or 1.0)*(aW.mult or 1.0)
local fA=I((b.elapsed or 0)/7)local bh={}local gF=b.Items and m(3,x((b.Items.weeklyRoomRent(c)or 6)*0.65))or 5
local g_=math.ceil((14+gF+(#c.cells>2 and 5 or 0))*1.1)local function af(fe,gT,gu,gw,er)
if es and es~=er then return end
local r=cb[fe]if r[3]>1 and b.Days and b.Days.shut(g)then return end
local aG=gu or r[10]local fa=m(g_+(r[3]-1)*4,x(em*s.grade(r[6])*hU))local ig,gg=s.effectivePay(a,fa,aG)
bh[#bh+1]={cid=g,roleId=fe,craftId=aG,tier=r[3],cat=er,title=gw or d(r[4],r[5]),employer=gT,basePay=fa,weeklyPay=ig,bonusPct=gg,reqEdu=r[7],load=r[8],thresh=r[9]}end
if c.class==1 or j.farmAt(c.cells[1])then af(1,d('М�dCD�'),8,nil,1)end
if j.B(c.cells[1])==3 or c.class>=2 then
af(3,d('�@+[DLS'),1,d('�-'),1)end
if c.services and c.services[18]and c.services[18].open>0 then af(2,d('ГeS^�'),10,nil,1)end
if c.business and c.business[19]and c.business[19].open>0 then
local G,fn=p.shopProfile(c,1)af(4,fn,9,nil,1)if c.class>=2 then af(6,fn,9,nil,1)end
end
if c.now>0 then
local a5=s.craftForCityPlant(c)local bN=j.product(c,1)..' №1'af(3,bN,a5,t.craftName(a5)..d(' ()'),1)
af(5,bN,a5,t.craftName(a5),1)if c.now>=2 then af(7,bN,a5,nil,1)end
end
if c.class>=2 or c.now>0 then
af(10,d('ТpU[��N'),11,nil,2)af(20,d('Р=�P�OS'),15,nil,2)end
if c.now>0 then
local bN=j.product(c,1)..' №1'
af(11,bN,11,nil,2)if c.now>=2 then af(8,bN,6,nil,2);af(9,bN,6,nil,2)end
if c.class>=3 then af(12,d('Гe�*�'),11,nil,2)end
end
if c.services and c.services[3]and c.services[3].open>0 then
af(13,d('ГeS[�O�'),12,nil,2)
af(14,d('ГeS[�O�'),12,nil,2)if c.class>=3 then af(15,d('ГeS[�O�'),12,nil,2)end
end
if c.services and c.services[1]and c.services[1].open>0 then
af(16,d('ГeS[Y'),13,nil,2)
end
if c.services and c.services[2]and c.services[2].open>0 then
af(17,d('УO�TV'),13,nil,2)end
if c.class>=2 then
af(18,d('�+[JQ'),14,nil,2)if c.class>=3 then af(19,d('�H�NBe�'),14,nil,2)end
end
af(21,d('РQBAN�'),16,nil,3)if c.class>=2 then
af(22,d('АNMN�'),16,nil,3)af(23,d('�h�+[эN'),16,nil,3)end
if c.class>=3 then
af(24,d('МDNMe�'),16,nil,3)
end
local hq=I((b.elapsed or 0)/28)for e,o in ipairs(f9)do
if b.year>=o[2]and b.year<=o[3]and c.class>=o[4]and h6(c,o[7])and(e9 or ao(g*29+o[1],hq+61,100)<=(c.class>=3 and 50 or 42))then
af(o[1],d(o[5][1],o[5][2]),nil,nil,o[6])end
end
if e9 or aW.id=='boom'then return bh end
local M={}local hG=x((aW.ratio or 0.8)*100)for a7,v in ipairs(bh)do
local u=ao(g*43+v.roleId*7+a7,fA+301,100)if u<=hG then M[#M+1]=v end
end
if#M==0 and#bh>0 and(c.now or 0)>0 then
M[1]=bh[(fA%#bh)+1]
end
return M
end
function s.findRegionalLeads(...)return(f.F[3025]or f.cold(3025,function()return p,s,b,j,I,m,L end))(...)end
function s.findPromotion(...)return(f.F[3026]or f.cold(3026,function()return s,b end))(...)end
function s.evaluate(a,X)if b.Politics and(b.Politics.mayorCid or 0)>0 then
return false,0,d('МэWC�N&�E+.')end
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return false,0,d('�iK DN.')end
if(a.health or 90)<f.cfg.healthHeavyLock and X.load==3 then
return false,0,d('��]eCOC30z[�E��')end
if b.Maim then local cH=b.Maim.unfit(a,X.roleId,X.craftId,X.load);if cH then return false,0,d('�: ')..cH..'.'end end
if(a.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,d('�PN�OsP DH!')end
if(a.edu or 1)<X.reqEdu then
local hv=X.reqEdu==4 and d('�@zZ O�TVB(4/4)')
or X.reqEdu==3 and d('�@ Y=/~�C(3/4)')or d('�@ ��*Q�M(2/4)')return false,0,d('�: ')..hv
end
local ad=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local fj=(a.weeksExp or 0)+m(0,t.age(a)-22)*26
if fj<ad then
return false,0,d('��:W�@ DF��W=R]')..(ad-fj)end
local gt=t.craftLevel(a,X.craftId or 3)local hd=t.brainy(X.craftId)and((a.stats and a.stats[4]or 5)*2)or(X.load or 1)>=3 and(a.stats and a.stats[1]or 5)or(a.stats and a.stats[3]or 5)
local hW=L(35,x(m(a.skills and a.skills.work or 5,gt)*0.5)+hd)local av=L(25,(a.weeksExp or 0)*3)local gP=L(15,((a.edu or 1)-1)*5)local c_=(a.hasRec and 15 or 0)if a.vet and a.vet.w==1 and(X.craftId==24 or X.craftId==16)then c_=c_+8 end
local gn=H((a.stats and a.stats[5]or 5)*2-4,0,16)+H(I(b.Odds.fame(X.cid)/10),-8,6)
local dV=ao(X.cid*31+X.roleId,(b.elapsed or 0)+500,8)-4
if t.trait(a,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(b.elapsed or 0)-(b.Past and b.Past.freed or 0)<1095 then
return false,0,d('��:^^��^�B�LMAX.')
end
local dI=X.craftId==9 or t.brainy(X.craftId)local fo=(dI and b.Items and b.Items.hasItem(4))and 6 or 0
local a_=b.Goods and L(4,b.Goods.bonus('job'))or 0
if dI and(a.weeksExp or 0)<26 then
if t.trait(a,'scar')then a_=a_-5 end
if t.trait(a,'deaf')and not(b.Items and b.Items.hasItem(16))then a_=a_-6 end
if t.trait(a,'record')then a_=a_-8 end
elseif t.trait(a,'record')and(a.weeksExp or 0)<26 then a_=a_-4 end
local aD=hW+av+gP+c_+gn+dV+fo+a_
if X.thresh>0 and aD<X.thresh then
local dX=c_==0 and d('�Z�Z@��')or av<12 and d('� ')or d('��@W�')
if dI and fo==0 then dX=dX..d(' ~ARU*�D�')end
return false,aD,d('� : ')..aD..d('   ')..X.thresh..'. '..dX..'.'end
return true,aD,d('�hMoYdD!')
end
function s.begin(a,g,hB)if b.noJob or s.current or b.rollHero(100)>hB then return false end
local ag,dZ
for G,X in ipairs(s.listVacancies(g,nil,true))do
if X.tier<=3 and s.evaluate(a,X)then
local C=t.craftLevel(a,X.craftId or 3)*2+(a.lastCraft==X.craftId and 30 or 0)+X.tier*4+b.rollHero(22)-(a.familyTier==3 and(a.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not dZ or C>dZ then ag,dZ=X,C end
end
end
if not ag then return false end
local C=4+b.rollHero(H((t.age(a)-17)*12,6,180))s.current={cid=ag.cid,roleId=ag.roleId,craftId=ag.craftId or 3,posTitle=ag.title,tier=ag.tier or 1,employer=ag.employer,basePay=ag.basePay or ag.weeklyPay,
weeklyPay=ag.weeklyPay,hireDay=(b.elapsed or 0)-C*7,shiftsDone=0,weeksWorked=C,load=ag.load,leaveUntil=0,idle=0,raises=0}a.job,a.jobTitle=ag.roleId,ag.title..' · '..ag.employer
if C>=26 then a.hasRec=true end
F.record(g,'jobs',ag.title..' $'..ag.weeklyPay..d('/'),ag.employer,true)
b.log(d('Р'),d('�C�]')..ag.title..' ('..ag.employer..', $'..ag.weeklyPay..d('/).'))return true
end
function s.apply(...)return(f.F[3027]or f.cold(3027,function()return f,s,F,d,b end))(...)end
function s.quit(hQ)local n=s.current;local a=b.person
if not n or not a then return 0 end
if not hQ and b.EduLaw and b.EduLaw.onJobQuit then b.EduLaw.onJobQuit()end
local eD=x(n.weeklyPay*L(5,n.shiftsDone or 0)/5)a.cash=a.cash+eD
s.current=nil
a.job=nil;a.jobTitle=nil
s.pendingEvent=nil
b.dirty=true
return eD
end
function s.guardLeaveTown(bG,e7)local n=s.current
local gC=bG and j.S(bG)or nil
if not n or gC==n.cid or(b.elapsed or 0)<(n.leaveUntil or 0)then
return e7()end
s.leaveCallback=e7
s.leaveDestName=j.shortPlace(bG)b.err=nil
b.screen='job_leave'return false
end
local function gH(...)return(f.F[3028]or f.cold(3028,function()return f,s,d,b,L,x end))(...)end
function s.workShift(dU)
local n=s.current;local a=b.person
if not n or not a then return 0,false end
if n.lastShiftDay==b.elapsed then return 0,nil end
if b.Trip and b.Trip.away()and not b.Trip.cur.f then return b.Trip.shift(),nil end
if(b.elapsed or 0)<(n.leaveUntil or 0)and j.S(b.hero)~=n.cid then
return 0,nil
end
local c=j.Cities()[n.cid]if not c or c.ghost or j.S(b.hero)~=n.cid then
s.quit()return 0,d('УY@ B� (�WC��rI�e N&)')end
n.lastShiftDay=b.elapsed
if((a.chronic or 0)>0 or t.trait(a,'lungs'))and n.load==3 and b.rollHero(100)<=10 then
a.illness=m(a.illness or 0,1)return 0,d('�hD S[M���C—^@BL�+!')end
local bY=(n.load==1 and 3 or n.load==2 and 5 or 7)+(dU=='hard'and 2 or 0)local c6=bY*8-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(n)or 0)
if t.trait(a,'lame')and n.load>=2 then c6=c6+6 end
if a.energy-c6<f.cfg.energyStop then
return 0,d('�~dCD�OC—^@B��U@B[&!')end
a.energy=m(0,a.energy-c6)a.stress=H((a.stress or 0)+(dU=='hard'and 12 or 6)+((n.tier or 1)>=3 and 2 or 0),0,100)
local g4=(a.stress or 0)>=f.cfg.burnoutStress and 0.5 or(dU=='mentor'and 1.5 or 1.0)local aF=n.craftId or 3
local h4=b.Items and((aF<=7 and b.Items.hasItem(5))or(aF==6 and b.Items.hasItem(6)))and 1 or 0
local az=t.craftLevel(a,aF)local aJ=m(1,x(2*g4))+h4
if az>=40 and b.rollHero(100)>(az>=70 and 30 or 55)then aJ=0 end
t.gainCraft(a,aF,aJ)n.weeklyPay=s.effectivePay(a,n.basePay or n.weeklyPay,n.craftId or 3)n.shiftsDone=(n.shiftsDone or 0)+1
if(n.craftId==15 or n.craftId==16)and b.Politics and b.Politics.addFame then
b.Politics.addFame(n.cid,n.roleId==23 and 2 or 1)end
b.hour=L(22,(b.hour or 8)+8)local bL=b.elapsed or 0
if b.weekday()==3 and not s.pendingEvent and(bL-(s.lastEventDay or-30))>=20 and b.rollHero(100)<=40 then
s.lastEventDay=bL
local cQ=m(5,x(n.weeklyPay*0.16))
local cS=m(2,x(cQ*0.5))local bo=(((s.lastEventIdx or 1)-1+b.rollHero(8))%9)+1
s.lastEventIdx=bo
if bo==1 then
s.pendingEvent={title=d('�H�*q�WBD'),desc=d('� �  ('..n.employer..'). �  �    (+$'..cQ..'),    �  .'),opts={{d('�  (+$'..cQ..', -'..(bY*2)..' , +7 .)'),function()
f.tx(function()a.cash=a.cash+cQ;a.energy=m(0,a.energy-bY*2);b.hour=20
a.stress=H((a.stress or 0)+7,0,100);a.hasRec=true;s.pendingEvent=nil
end)end},{d('� 1  (+$'..cS..',   �)'),function()
f.tx(function()a.cash=a.cash+cS;a.energy=m(0,a.energy-bY)a.stress=H((a.stress or 0)+3,0,100);s.pendingEvent=nil
end)end},{d('��Q[AAUs'),function()f.tx(function()s.pendingEvent=nil end)
end},}}elseif bo==2 then
s.pendingEvent={title=d('�OCD�N'),desc=d('� '..n.employer..'   . Е    —  ,      .'),
opts={{d('� ф (+4  , �, +5 .)'),function()f.tx(function()t.gainCraft(a,n.craftId or 3,4);a.hasRec=true
a.stress=H((a.stress or 0)+5,0,100);s.pendingEvent=nil
end)
end},{d('�   (+2  )'),function()f.tx(function()t.gainCraft(a,n.craftId or 3,2);s.pendingEvent=nil end)end},{d('�OQ[�E�Wp'),function()f.tx(function()s.pendingEvent=nil end)
end},}}elseif bo==3 then
local dr=m(4,x(n.weeklyPay*0.12))s.pendingEvent={title=d('БNPuA/ ���&�'),desc=d('�    . Е  —  ф �   $'..dr..';    —  .'),opts={{d('И  (-14 , +3  ,  +$'..cS..')'),function()
f.tx(function()a.energy=m(0,a.energy-14);a.cash=a.cash+cS
t.gainCraft(a,n.craftId or 3,3);s.pendingEvent=nil
end)end},{d('�   � (+4 .)'),function()f.tx(function()a.stress=H((a.stress or 0)+4,0,100);s.pendingEvent=nil end)
end},{d('А � (  -$'..dr..')'),function()f.tx(function()if b.rollHero(100)<=55 then a.cash=m(0,a.cash-dr)end
s.pendingEvent=nil
end)end},}}elseif bo>=5 then
local function aI(c)
return function()f.tx(function()a.cash=m(0,a.cash+(c.cash or 0));a.energy=H(a.energy+(c.en or 0),0,100)a.stress=H((a.stress or 0)+(c.st or 0),0,100);a.mood=H((a.mood or 60)+(c.mood or 0),0,100)a.health=H(a.health+(c.hp or 0),1,100)if c.skill then t.gainCraft(a,n.craftId or 3,c.skill)end
if c.rec then a.hasRec=true end
if c.fame and b.Politics then b.Politics.addFame(n.cid,c.fame)end
if c.trust then for G,h in ipairs(F.contacts)do if h.cid==n.cid then h.trust=H((h.trust or 20)+c.trust,0,100)end end end
s.pendingEvent=nil
end)end
end
local g9=n.load>=2
local fK={[5]={d('�L�JU�'),d('�fBDFDLuHM�LVGЛ�AwN�[A��.'),{d('И   (+6 , +6 )'),aI{st=6,trust=6,cash=3}},
{d('�  �  (+$4)'),aI{cash=4,trust=-3}},{d('�  (+3 )'),aI{st=3}}},[6]={g9 and d('�O�NO�')or d('� �'),d('ЧRU�ZWC�N&QG�@P� N�+Eq�.'),
{d('�R�B� (-16^~FZ@��)'),aI{en=-16,rec=true,trust=5}},{d('�    (-6 , +4 )'),aI{en=-6,trust=4}},{d('�R��E�� (-4zUL)'),aI{trust=-4}}},
[7]={d('�H�� N�'),d('Иp^N��EKSWB�G�JO^&hMof.'),{d('�  (+6 , +8 )'),aI{fame=6,st=8}},
{d('�  (+2 )'),aI{st=2}},{d('�  (+$5, -3 )'),aI{cash=5,trust=-3}}},[8]={d('�NOP Y'),d('��X[&�M�~G����[E$3FqBN�DQ.'),
{d('�DQ[E��B(-$3F-10^~F-12WL�)'),aI{cash=-3,en=-10,st=-12,mood=8,trust=5}},{d('��Iof (-$3F-5WL�)'),aI{cash=-3,st=-5,trust=2}},
{d('�   (+6 )'),aI{en=6,trust=-1}}},[9]={d('�U*DdFUCN~'),d('�h��U��FAOt�+VFS^W*N&QGИD��[YD.'),
{d('Р  (-12 , +5 )'),aI{en=-12,skill=5}},{d('У  (-5 , +2 )'),aI{en=-5,skill=2,trust=2}},{d('Р&�K-DH'),aI{}}},
}local V=fK[bo]s.pendingEvent={title=V[1],desc=V[2],opts={V[3],V[4],V[5]}}else
s.pendingEvent={title=d('Р�=OCoN&'),desc=d('� ,   �  �'..n.employer..'�. �ф � ,     ��!'),opts={{d('� � (-12 ,   +$3/!)'),function()f.tx(function()a.energy=m(0,a.energy-12)
if(n.raises or 0)<3 then n.basePay=(n.basePay or n.weeklyPay)+3;n.raises=(n.raises or 0)+1 end
n.weeklyPay=s.effectivePay(a,n.basePay,n.craftId or 3)b.log(d('�'),d('Р� ! � : $'..n.weeklyPay..'/.'))
s.pendingEvent=nil
end)end},{d('�   (+  )'),function()f.tx(function()a.mood=H((a.mood or 60)+8,0,100)for G,h in ipairs(F.contacts)do if h.cid==n.cid then h.trust=H((h.trust or 20)+6,0,100)end end
s.pendingEvent=nil
end)end},{d('�C�UQ[(LI~)'),function()f.tx(function()s.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function s.closePayWeek(q)local n=s.current;local a=b.person
if not n or not a then return 0 end
local a8=b.weekTempo=='hard'and 1.15 or b.weekTempo=='mentor'and 0.90 or 1.0
local dp=n.shiftsDone or 0
local an=x(n.weeklyPay*L(6,dp)/5*a8)if an>0 and b.EduLaw and b.EduLaw.garnish then an=an-b.EduLaw.garnish(an)end
an=m(0,an-(n.owed or 0));n.owed=nil
a.cash=a.cash+an
n.shiftsDone=0
if dp==0 then
if(b.elapsed or 0)-(n.hireDay or 0)>=6 and(b.elapsed or 0)>(n.leaveUntil or 0)then
n.idle=(n.idle or 0)+1
if n.idle>=2 then
b.log(d('Р'),d('У  : '..n.employer..'.'))
if q then q.stopReason=d('�f Y~]C=RA� =d^@.')end
s.quit()end
end
return an
end
n.idle=0
if dp<3 then return an end
n.weeksWorked=(n.weeksWorked or 0)+1
a.weeksExp=(a.weeksExp or 0)+1
if n.weeksWorked%4==0 then a.hasRec=true end
if a.stats then
local e=n.load==3 and 1 or n.load==2 and 2 or((n.craftId or 0)==16 or(n.craftId or 0)==15)and 5 or t.brainy(n.craftId)and 4 or 3
local au=a.stats[e]or 5
b.Odds.xp(3);b.Odds.grow(e,au<5 and 16 or au<7 and 8 or 4)end
if n.weeksWorked==4 then
F.addContact(d('� ')..p.mayor({originId=n.cid+3}),n.employer,n.cid,10)end
if b.Events and b.Events.onPayWeek then b.Events.onPayWeek(n,q)end
return an
end
local function gI(...)return(f.F[3029]or f.cold(3029,function()return f,p,t,s,d,b,j,I,L end))(...)end
function s.pack()local n=s.current
if not n then return''end
return table.concat({n.cid,n.roleId,aH(n.employer),n.weeklyPay,n.hireDay,n.shiftsDone,
n.weeksWorked,n.load,n.craftId or 3,n.basePay or n.weeklyPay,aH(n.posTitle or''),n.tier or 1,n.leaveUntil or 0},':')end
function s.unpack(U)s.current=nil;s.pendingEvent=nil;s.leaveCallback=nil
if not U or U==''then return end
local a={}for w in(U..':'):gmatch('([^:]*):')do a[#a+1]=w end
if#a>=8 and a[1]~=''then
local fc=tonumber(a[2])or 1
local r=cb[fc]or cb[1]local e4=(a[11]and a[11]~='')and aL(a[11])or d(r[4],r[5])s.current={cid=tonumber(a[1]),roleId=fc,employer=aL(a[3]),weeklyPay=tonumber(a[4]),hireDay=tonumber(a[5]),shiftsDone=tonumber(a[6]),
weeksWorked=tonumber(a[7]),load=tonumber(a[8]),craftId=tonumber(a[9])or r[10]or 3,basePay=tonumber(a[10])or tonumber(a[4]),posTitle=e4,tier=tonumber(a[12])or r[3]or 1,leaveUntil=tonumber(a[13])or 0,}if b.person then
b.person.job=s.current.roleId
b.person.jobTitle=e4..' · '..s.current.employer
end
end
end
b.Jobs=s
f.reg('jobs_career',{workShift=s.workShift,closePayWeek=s.closePayWeek,quit=s.quit,guardLeaveTown=s.guardLeaveTown,pack=s.pack,extra=function()local n=s.current or{}
return{ed=s.lastEventDay,ei=s.lastEventIdx,sd=n.lastShiftDay,idle=n.idle,raises=n.raises,ow=n.owed}end,setExtra=function(w)s.lastEventDay,s.lastEventIdx=w.ed or-30,w.ei or 0
if s.current then s.current.lastShiftDay,s.current.idle,s.current.raises=w.sd,w.idle or 0,w.raises or 0;s.current.owed=w.ow end
end,unpack=s.unpack,deal_cards=function(aP)if s.current then
aP[#aP+1]={(s.current.posTitle or d('Р'))..': $'..s.current.weeklyPay..d('/ (')..s.current.shiftsDone..'/5)',b.go('jobs')}end
end,screens={jobs=gI,job_leave=gH},
})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aL,ao=b.L,b.esc,b.unesc,b.roll
local j,p,F,t,bg=b.World,b.Civic,b.Know,b.Hero,b.Store
local P={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function fd(bK)local ag=0
for l=1,6 do
local co=j.near(bK,l)local r=co and j.road(bK,co)if r then
local aT=type(r)=='number'and j.Roads()[r]or type(r)=='table'and r or nil
local eu=aT and(tonumber(aT[3])or 1)or 1
if eu>ag then ag=eu end
end
end
return ag
end
local function dK(...)return(f.F[3030]or f.cold(3030,function()return F,bg,P,b,j end))(...)end
P.ride=dK
local function hf(bK)if j.W(bK)~=nil then return true end
for l=1,6 do
local co=j.near(bK,l)if co and j.W(co)~=nil then return true end
end
return false
end
function P.syncHere()local g6=b.Items and b.Items.hasItem(8)or false
local eO=false
local ej=false
if P.activeVid>0 then
local v=P.getVehicle(P.activeVid)
if not v or v.hex~=b.hero then P.activeVid=0 end
end
for G,v in ipairs(P.vehicles)do
if v.hex==b.hero then
if P.activeVid==0 and v.cond>0 then P.activeVid=v.id end
if v.kind=='boat'and v.cond>0 then eO=true end
if v.id==P.activeVid and v.cond>0 then
if v.kind=='car'and(v.fuel or 0)>0 then ej=true end
end
end
end
b.boat=g6 or eO
b.car=ej
end
function P.getVehicle(ic)for G,v in ipairs(P.vehicles)do if v.id==ic then return v end end
return nil
end
function P.vehiclesAt(bK)
local M={}for G,v in ipairs(P.vehicles)do if v.hex==bK then M[#M+1]=v end end
return M
end
function P.cargoBonus()local v=P.getVehicle(P.activeVid)if not v or v.hex~=b.hero or v.cond<=0 then return 0,0 end
if P.spec and v.m then local O=P.spec(v);return O[11],O[12]end
if v.kind=='car'then return 120,180 end
if v.kind=='cart'then return 60,90 end
if v.kind=='boat'then return 50,80 end
return 0,0
end
function P.buyVehicle(...)return(f.F[3031]or f.cold(3031,function()return f,d,P,b,j,m end))(...)end
function P.refuelOrRepair(...)return(f.F[3032]or f.cold(3032,function()return f,d,P,b,L end))(...)end
function P.driveTo(bG)return b.Way.start('ride',bG)end
P.roadClass,P.shore=fd,hf
function P.listTickets(...)return(f.F[3033]or f.cold(3033,function()return d,b,j,m,ao,x end))(...)end
function P.buyTicket(...)return(f.F[3034]or f.cold(3034,function()return f,d,b,j,m,L,dK,ao end))(...)end
function P.checkHitchhike(...)return(f.F[3035]or f.cold(3035,function()return t,d,P,b,j,H,m,fd,ao end))(...)end
local function g5(bG,bw)
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(bG,bw)else bw()end
end
local function gL(...)return(f.F[3036]or f.cold(3036,function()return f,t,d,P,b,j,g5,m,L,dK end))(...)end
function P.tripOptions(ih)P.syncHere()local v=P.getVehicle(P.activeVid)if v and v.hex==b.hero and v.cond>0 then
local by=d('Е: ')..P.name(v)
b.btn(8,L(600,ih+8),464,62,by,function()local ff=function()local hC,Y=P.driveTo(b.sel)if not hC then b.err=Y end
end
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(b.sel,ff)else ff()end
end)return true
end
end
function P.pack()
local d5={}for G,v in ipairs(P.vehicles)do
d5[#d5+1]=table.concat({v.id,v.kind,v.hex,v.cond,v.fuel or 0},':')end
return P.activeVid..'|'..table.concat(d5,',')..'|'end
function P.unpack(U)P.vehicles,P.activeVid={},0
if not U or U==''then return end
local ge,id=U:match('^(%d+)|([^|]*)|(.*)$')P.activeVid=tonumber(ge)or 0
for a1 in(id or''):gmatch('[^,]+')do
local R,dz,dw,dl,g0=a1:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if R then
P.vehicles[#P.vehicles+1]={id=tonumber(R),kind=dz,hex=tonumber(dw),cond=tonumber(dl),fuel=tonumber(g0)}
end
end
P.syncHere()end
b.Transit=P
f.reg('transit',{syncHere=P.syncHere,cargoBonus=P.cargoBonus,tripOptions=P.tripOptions,pack=P.pack,unpack=P.unpack,screens={transit=gL,},})
end
do
local b=f.V
local I,L,m,x,H=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,ao=b.L,b.roll
local j,p,F,t=b.World,b.Civic,b.Know,b.Hero
local k={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function k.getFame(g)return(g and k.fame[g])or 0 end
function k.addFame(g,bX)if not g then return 0 end
if(bX or 1)>1 and b.Odds and b.Odds.has('name')then bX=x(bX*1.5)end
k.fame[g]=H((k.fame[g]or 0)+(bX or 1),-100,100)return k.fame[g]end
function k.ensureCityGov(...)return(f.F[3037]or f.cold(3037,function()return k,b,j,H,m,x end))(...)end
function k.changeApproval(g,bX)k.ensureCityGov(g)k.approval[g]=H((k.approval[g]or 55)+bX,0,100)return k.approval[g]end
k.YEAR=312
function k.flow(g)local c=j.Cities()[g]local c7=p.meanWeeklyWage(c)or 25
local fC=m(60,c.d and c.d.work or 0)local an=1.0*fC*c7
local ba=1.0*(c.turnover or 0)/k.YEAR
return{wage=c7,work=fC,pay=an,sales=ba,people=an*0.06,firms=L(ba*0.025,an*0.06),land=an*0.01}end
function k.base(g)local K=k.flow(g);return m(400,x(K.people+K.firms+K.land))end
function k.k(g)return m(6,160*(k.base(g)/80000)^0.85)end
function k.big(g,C)if C==0 then return 0 end
local v,O=math.abs(C)*k.k(g),1
while v/O>=100 do O=O*10 end
return x(v/O)*O*(C<0 and-1 or 1)end
function k.cityBudgetNumbers(...)return(f.F[3038]or f.cold(3038,function()return k,b,j,m,x end))(...)end
function k.mayorSalary()if k.mayorCid<=0 then return 0 end
local c=j.Cities()[k.mayorCid]if not c or c.ghost then return 0 end
return m(40,x((p.meanWeeklyWage(c)or 25)*2.0))end
function k.pollSupport(...)return(f.F[3039]or f.cold(3039,function()return t,F,k,b,j,H,I,m,L,x end))(...)end
function k.giveSpeech(...)return(f.F[3040]or f.cold(3040,function()return f,t,d,k,b,I,m end))(...)end
function k.runCampaignAds(...)return(f.F[3041]or f.cold(3041,function()return f,t,d,k,b,j end))(...)end
function k.runForMayor(...)return(f.F[3042]or f.cold(3042,function()return f,d,k,b,j,H,ao end))(...)end
function k.adjustTax(...)return(f.F[3043]or f.cold(3043,function()return f,d,k,b,H end))(...)end
function k.mayorDecree(...)return(f.F[3044]or f.cold(3044,function()return f,p,d,k,b,j,L end))(...)end
local function gp(c,l)local g=c.id or 0
if g==0 then for A,h in ipairs(j.Cities())do if h==c then g=A;break end end end
local D=k.acts[g]if not D then return end
for G,e in ipairs({'care','clean','safe'})do
if D[e]then l[e]=H((l[e]or 5)+D[e][1],0,10)end
end
if D.care and c.services[3]then c.services[3].open=m(1,c.services[3].open)end
if D.safe and c.services[4]then c.services[4].open=m(1,c.services[4].open)end
if D.edu then for O=1,2 do if c.services[O]then c.services[O].open=m(1,c.services[O].open)end end end
end
local function fb(a,q,dD,bC)k.mayorCid=0;a.jobTitle=nil
k.lastActionMsg=dD
b.log(bC,dD)if q then q.stopReason=dD end
end
local function hX(a,q)local cg=false
for g,D in pairs(k.acts)do
for e,v in pairs(D)do
v[2]=v[2]-1
if v[2]<=0 then D[e]=nil;cg=true end
end
if not next(D)then k.acts[g]=nil end
end
local g=k.mayorCid
local c=g>0 and j.Cities()[g]if g>0 and(not c or c.ghost)then k.mayorCid=0;g=0 end
if g<=0 then if cg then p.refresh()end;return end
local dT,a2,ax=k.ensureCityGov(g)local G,G,hw=k.cityBudgetNumbers(g)a2=a2+hw
if dT>=16 then ax=ax-5
elseif dT>=13 then ax=ax-2
elseif dT<=6 then ax=ax+2 end
if b.Mayor then
k.approval[g]=ax
ax=ax+b.Mayor.week(a,g,q)if k.mayorCid~=g then return end
end
if a2<0 then
ax=ax-6
local D=k.acts[g]or{};k.acts[g]=D
D.clean={m(-4,(D.clean and D.clean[1]or 0)-1),12};cg=true
k.lastActionMsg=d('�  ('..b.dollars(a2)..'):   ,    �.')
b.log(d('Мэ'),k.lastActionMsg)else
local bH=b.rollHero(100)if bH<=8 then
local D=k.acts[g]or{};k.acts[g]=D
D.clean={m(-4,(D.clean and D.clean[1]or 0)-2),8};cg=true;ax=ax-4
k.lastActionMsg=d('�HJEYp]��P FXwOC-4%.')
b.log(d('Мэ'),k.lastActionMsg)elseif bH>=92 then
local eG=k.big(g,130);a2=a2+eG;ax=ax+3
k.lastActionMsg=d('Я�hyB��')..b.dollars(eG)..d(',  +3%.')
end
end
if cg then p.refresh()end
k.treasury[g],k.approval[g]=a2,H(x(ax),0,100)if k.approval[g]<22 or a2<-k.base(g)then
k.treasury[g]=m(0,a2)fb(a,q,d('�U��N~W=UL:Pi�C�э.'),d('�'))
return
end
local fg=k.mayorSalary()a.cash=a.cash+fg
if q then q.earned=(q.earned or 0)+fg end
a.weeksExp=(a.weeksExp or 0)+1
k.termWeeksLeft=m(0,k.termWeeksLeft-1)if k.termWeeksLeft==0 and b.Mayor then b.Mayor.reelect(a,g)
elseif k.termWeeksLeft==0 then
k.lastRunDay=-999
fb(a,q,d('�H�эB�@GМ�J&HQ�^U.'),d('Мэ'))end
end
local function eA(...)return(f.F[3045]or f.cold(3045,function()return f,p,d,k,b,j,m end))(...)end
function k.pack()for g in pairs(k.old)do if j.Cities()[g]then k.ensureCityGov(g)end end
local ds,d1,cx,df={},{},{},{}for g,v in pairs(k.fame)do if v~=0 then ds[#ds+1]=g..':'..v end end
for g,v in pairs(k.cityTax)do d1[#d1+1]=g..':'..v end
for g,v in pairs(k.treasury)do cx[#cx+1]=g..':'..v end
for g,v in pairs(k.approval)do df[#df+1]=g..':'..v end
return table.concat({k.mayorCid,k.termWeeksLeft,table.concat(ds,','),table.concat(d1,','),table.concat(cx,','),table.concat(df,','),2
},'|')end
function k.unpack(U)k.fame,k.cityTax,k.treasury,k.approval={},{},{},{}k.mayorCid,k.termWeeksLeft,k.lastActionMsg=0,0,nil
k.acts,k.lastDecree,k.old={},{},{}
k.lastSpeechDay,k.lastAdsDay,k.lastRunDay=-9,-9,-999
if not U or U==''then return end
local a={}for w in(U..'|'):gmatch('([^|]*)|')do a[#a+1]=w end
k.mayorCid=tonumber(a[1])or 0
k.termWeeksLeft=tonumber(a[2])or 0
local function cW(hY,cP)
for a1 in(hY or''):gmatch('[^,]+')do
local e,v=a1:match('^(%d+):([%-%d]+)$')if e then cP[tonumber(e)]=tonumber(v)end
end
end
cW(a[3],k.fame);cW(a[4],k.cityTax)cW(a[5],k.treasury);cW(a[6],k.approval)if a[7]~='2'then k.old,k.treasury=k.treasury,{}end
end
b.Politics=k
f.reg('politics',{getFame=k.getFame,addFame=k.addFame,changeApproval=k.changeApproval,mayorSalary=k.mayorSalary,runForMayor=k.runForMayor,week_end=hX,city_mod=gp,extra=function()
return{sp=k.lastSpeechDay,ad=k.lastAdsDay,run=k.lastRunDay,acts=k.acts,dec=k.lastDecree}end,setExtra=function(w)k.lastSpeechDay,k.lastAdsDay,k.lastRunDay=w.sp or-9,w.ad or-9,w.run or-999
k.acts,k.lastDecree=w.acts or{},w.dec or{}
if next(k.acts)and#j.Cities()>0 then p.refresh()end
end,pack=k.pack,unpack=k.unpack,deal_cards=function(aP)if k.mayorCid>0 then
local g=k.mayorCid
local c=j.Cities()[g]local G,a2,ax=k.ensureCityGov(g)
aP[#aP+1]={d('Мэ . ')..(c and j.title(c)or'?')..': '..d('�o')..b.dollars(a2)..' · '..ax..'%',b.go('politics')}end
end,screens={mayor=eA,politics=eA},})
end

end