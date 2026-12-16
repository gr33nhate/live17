local p=L17
do
local c=p.V
local z,c9,P,v,u,w=p.math.fl,p.math.abs,p.math.min,p.math.max,p.math.round,p.math.clamp
local d,aG,az=c.L,c.Ltbl,c.roll
local y=c.World
local ek={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local ej={'School','University','Hospital','Police station','Bus station','Rail station','Rail depot','Freight terminal','Landmarks','Post office','Fire station','Museum','Factories','Airport','Power station','Water works','Sewage plant','Waste service','Shop','Office','Shopping mall','Maternity clinic','Nursing home'}
local ef={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local ee={'Lev','Roman','Mark','Philip','Adam','Viktor','Yuri','Arthur','Pavel','Timur','Ilya','Anton','Michael','Daniel','Boris','Jan'}
local eh={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local eg={'Vetrov','Koval','Belov','Meyer','Lange','Severin','Rudin','Lind','Turov','Green','Kim','Stein','Nord','Berg','Sato','Kramer'}
local ep={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local eo={'Groceries','Bakery','Clothing','Hardware','Books','Electronics','Pharmacy','Outdoor gear','Auto parts','Second-hand'}
local el={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local ei={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local c6={19,20,21,13}local c7={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local c8={__index=function(a,f)local k=c7[f];if k then return rawget(a,k)end end,__newindex=function(a,f,K)rawset(a,c7[f]or f,K)end,}local c1={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local d7={__index=function(a,f)local k=c1[f];if k then return rawget(a,k)end end,
__newindex=function(a,f,K)rawset(a,c1[f]or f,K)end,}local c3={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local co={}for a5,ai in ipairs(c3)do co[ai]=a5 end
local d9={__index=function(a,f)local k=co[f];if k then return rawget(a,k)end end,__newindex=function(a,f,K)rawset(a,co[f]or f,K)end,}local i={}function i.counts()local g={}
for k=1,#c3 do g[k]=0 end
return setmetatable(g,d9)end
function i.addCounts(dk,cS)for k=1,32 do dk[k]=dk[k]+cS[k]end
end
function i.pickLocal(a,L,q)local H=a.cells[1]return az(H,7000+L*37+(L*H)%853,q)end
c.pickLocal=i.pickLocal
function i.mayor(a,fp)
if not fp and a and a.id and c.Owner and c.Owner.vacant(a.id)>0 then return d(false,'being chosen')end
if a and a.id and c.Politics and c.Politics.mayorCid==a.id and c.person then
return c.person.name
end
local I=(a.originId or a.id or 1)+(c.Power and a.id and c.Power.epoch(a.id)*37 or 0)
local l=(c.seed+I*5)%16+1
local G=(z((c.seed%256+I*5)/16)+I*3)%16+1
return aG(ef,ee,l)..' '..aG(eh,eg,G)end
c.mayor=i.mayor
function i.placeName(f)if f==5 and c.year<1900 then return d(false,'Coach station')end
if f==21 and c.year<1955 then return d(false,'Market hall')end
return aG(ek,ej,f)or''end
function i.nuclear(a)local R=y.Countries()return c.year>=1960 and not a.ghost and R[a.country].developed and a.class>=3 and i.pickLocal(a,773,4)==1
end
function i.utility(a,f)local R=y.Countries()if f==15 then
if(a.startFall or c.year+1)-1<1885 then return d(false,'Steam boiler house')end
if i.nuclear(a)then return d(false,'Nuclear power station')end
for B,k in ipairs(a.cells)do
for g=1,6 do local bf=y.near(k,g);if bf and y.stream(k,bf)then return d(false,'Hydropower station')end end
end
return(c.year<1950 or R[a.country].fuel)and d(false,'Coal power plant')or d(false,'Gas power plant')end
if f==16 then return d(false,'Water pumping')end
if f==17 then return d(false,'Sewage treatment')end
if f==18 then return(c.year>=1900 and R[a.country].high>135 and a.class>2)and d(false,'Waste incinerator')or d(false,'Landfill')end
return i.placeName(f)end
c.utility=i.utility
function i.amount(a,f)local R=y.Countries()local dn=(a.startFall or c.year+1)-1
if(f==14 and dn<1910)or(f>=6 and f<=8 and dn<1830)then return 0 end
local ah=a.ghost and a.peak or a.basePop or a.pop
local D=R[a.country].high or R[a.country].inc or 90
if f==22 or f==23 then
if a.class==1 then return(f==23 and ah>=3000 and D>95 and az(a.cells[1],412,5)==1)and 1 or 0 end
if ah<(f==22 and 12000 or 8000)and az(a.cells[1],410+f,4)>1 then return 0 end
return w(1+z(ah*D/(f==22 and 9500000 or 6800000)),1,96)end
if f>=15 and f<=18 then return 1 end
if f==13 then return a.ghost and(a.was or 0)or a.now end
if f==14 then return a.air and 1 or 0 end
if f==6 then return a.station and 1 or 0 end
if f==7 then return(R[a.country].developed and a.station and(a.class>=4 or R[a.country].cap==a.id))and 1 or 0 end
if f==8 then return(a.station and a.now>1)and 1 or 0 end
if f==9 then return a.class==1 and(az(a.cells[1],225,4)==1 and 1 or 0)or P(4,a.class-1)end
if a.class==1 then
if f==2 or f==12 then return 0 end
return(az(a.cells[1],220+f,1000)<=D*({2,0,0.3,0.6,1,0,0,0,0,3,0.5,0})[f]and ah>700)and 1 or 0
end
if f==5 then return v(1,z(a.class*D/215))end
if f==2 and(a.class<3 or(a.class==3 and D<85))then return 0 end
local bi=({5,1,2,2,1,1,1,1,1,3,2,1})[f]or 1
return P(96,z((a.class-1)^2*D*bi/155+az(a.cells[1],233+f,100)/100))end
function i.yearBuilt(a,f,I)local eO=f==14 and 1910 or f==5 and 1900 or(f>=6 and f<=8)and 1830 or(f==21 and 1955)or 0
local _
if a.ghost then _=v(a.founded or 1750,(a.startFall or 1950)-1-i.pickLocal(a,f*1000+I,62))elseif f==13 then _=v(a.founded or 1800,c.tech(a.items[I]or 1),(c.base-66)+az(a.cells[1],13501+I*9,64))elseif f>=19 then _=(c.base-67)+i.pickLocal(a,f*500+I,66)
else _=(c.base-88)+i.pickLocal(a,f*1000+I,86)end
return v(eO,P(c.year,_))end
c.yearBuilt=i.yearBuilt
function i.private(f)return f==13 or(f>=19 and f<=21)end
function i.shopProfile(a,I)if a.class==1 and I==1 then return 1,d(false,'Village general store')end
local a5=I==1 and 1 or I==2 and 7 or i.pickLocal(a,I+2500,10)if a5==6 and c.year<p.cfg.techYears.mobile then
return 4,d(false,'Haberdashery')end
if a5==9 and c.year<1920 then
return 4,(c.modernTown(a.id)and d(false,'Garage & car hire')or c.year>=1945 and d(false,'Car & cart repairs')or d(false,'Saddlery & smithy'))
end
return a5,aG(ep,eo,a5)..' №'..I
end
function i.staff(m,I)if not m or I>m.open or not m.filled then return 0,0 end
local function ck(K)return z(K/m.open)+(I<=K%m.open and 1 or 0)end
return ck(m.filled),ck(m.slots)end
c.staff=i.staff
function i.company(a,f,I)
local R=y.Countries()local m=a.business and a.business[f]if not m then return 0,0,0,0,c.base,c.base,0,5 end
local bD=f*501+I
local bT=i.pickLocal(a,bD+660,5)+5
local a1=I>m.open and(a.empty or(c.base+1-i.pickLocal(a,bD+12,26)))or nil
local fK=i.yearBuilt(a,f,I)
local D=R[a.country].inc or 80
local aF=a1 and c.decay(bT,a1)or w(u(bT+D/35+i.pickLocal(a,bD+92,4)-5),1,10)local bm=a1 and 0 or z(a.market*m.weight*(67+i.pickLocal(a,bD+10,44)+aF)/100)if p.mods.business and p.mods.business.getOwnedOverride then
local cP=p.mods.business.getOwnedOverride(a.id,f,I)if cP then
bm=cP.annualSales
aF=cP.condition
end
end
local cT=z(1.0*bm*R[a.country].rate/100)local fH=z(bm*(4.0+i.pickLocal(a,bD+73,6))/100)local d4=a1 and 0 or v(1,P(z(a.pop*0.05),z(bm/(30000+i.pickLocal(a,bD+5,30000)))))
if m.filled then d4=i.staff(m,I)end
return bm,cT,fH,aF,a1,fK,d4,bT
end
c.company=i.company
function i.commerce(a)local R=y.Countries()local e=R[a.country];local q=a.class
local ah=a.ghost and a.peak or a.pop
a.business={};a.tax=0.0;a.turnover=0.0;a.firms=0;a.privateCost=0
local cZ=0
for B,f in ipairs(c6)do
local ap,D
if f==19 then ap=P(96,1+z(ah/1800)+i.pickLocal(a,91,q)-1);D=1
elseif f==20 then ap=q>=2 and P(54,1+z(ah/8500))or 0;D=3
elseif f==21 then ap=(q>=3 and c.year>=1910)and P(15,1+z(ah/110000))or 0;D=18
else ap=a.ghost and(a.was or 0)or v(a.now,a.before or 0);D=14 end
if ap>0 then
local et=a.ghost and 0 or f==13 and a.now or v(f==19 and 1 or 0,ap-z(ap*v(0,100-e.inc)/260))a.business[f]=setmetatable({ap,et,D,0.0,0.0,0,0},d7)cZ=cZ+D*ap
end
end
a.market=a.pop*(2630.0+e.inc*70+a.now*90+i.pickLocal(a,57,850))/v(1,cZ)for B,f in ipairs(c6)do
local m=a.business[f]if m then
for I=1,m.open do
if I%16==0 then c.pause(4)end
local bm,cT,eF=i.company(a,f,I)m.tax=m.tax+cT;m.sales=m.sales+bm;a.privateCost=a.privateCost+eF
end
a.firms=a.firms+m.open;a.tax=a.tax+m.tax;a.turnover=a.turnover+m.sales
end
end
if p.mods.business and p.mods.business.getNewFirmsCityDelta then
local eV,eW=p.mods.business.getNewFirmsCityDelta(a.id,e.rate)a.turnover=a.turnover+eV
a.tax=a.tax+eW
end
end
c.commerce=i.commerce
function i.condition(a,f,I)if i.private(f)then
local B,B,B,H,a1,B,B,bT=i.company(a,f,I)return a1 and(H==0 and 6 or 5)or H>=9 and 2 or H>=5 and 3 or 4,H,a1,bT
end
local m=a.services and a.services[f]
if not m or I>m.open then
local dT=a.empty or(c.base-10)local dP=c.decay(6,dT)return dP==0 and 6 or 5,dP,dT,6
end
local aF=m.health
if m.count>1 then
local T=P(1,(c.year+1-i.yearBuilt(a,f,I))/20)aF=w(96+(aF-96)*T+i.pickLocal(a,f*1000+I,17)-9,4,100)
end
local be=w(u(aF/10),1,10)return(be==10 and i.yearBuilt(a,f,I)>=c.year-7)and 1 or be>=8 and 2 or be>=5 and 3 or 4,be
end
c.condition=i.condition
function i.resolve(a)local R=y.Countries()local e=R[a.country];local dK=a.pop;local ah=a.ghost and a.peak or dK
a.style=i.pickLocal(a,11,5)a.birth=(a.empty or c.base)-32-i.pickLocal(a,12,36)a.support=w(48+z((e.inc-85)/2)+i.pickLocal(a,14,55)-26-(a.origin and 20 or 0),1,99)a.tenure=(a.empty or c.base)-P(i.pickLocal(a,17,15),(a.empty or c.base)-a.birth-27)
local av,cM,b3={},{},{}a.services=av
local _=0
for f=1,23 do
local ap=i.private(f)and 0 or i.amount(a,f)if ap>0 then
local dC=el[f]*(60+i.pickLocal(a,350+f,80))_=_+dC*ap
local eY=({[1]=3,[2]=16,[3]=15,[4]=4,[5]=18})[a.style]
local ev=(eY==f and 49 or 0)+i.pickLocal(a,520+f,37)-19
cM[f],b3[f]=dC,ev
av[f]=setmetatable({ap,ap,77+i.pickLocal(a,83+f,22),0,0,0,0,0,0,0,0},c8)end
end
local cc=0.0
for f=1,23 do
local m=av[f]if m then
m.unit=v(80,z(ah*(335+2.15*e.high)*cM[f]/v(1,_)+cM[f]*0.08))
cc=cc+1.0*m.unit*m.count
end
end
a.need=a.ghost and 0 or cc
a.spend,a.repairs,a.closed,a.waterUse,a.powerUse,a.trash=0.0,0.0,0,0,0,0
if a.ghost then
for B,m in pairs(av)do m.open=0;m.health=0;a.closed=a.closed+m.count end
a.cover,a.med,a.risk,a.doctors=0,0,0,0
return
end
a.cover=P(100,z(a.income*100.0/v(1,cc)))for f=1,23 do
local m=av[f]if m then
if a.cover<80 and b3[f]<5 and f~=13 and f~=6 and f~=14 then
local Z=w((80-a.cover-b3[f])/100,0,0.7)m.open=m.count-z(m.count*Z)end
a.closed=a.closed+m.count-m.open
local dc=1.0*m.open*m.unit
local cH=w(a.cover/100.0*(1+b3[f]/200.0),0.15,1.0)local by=z(dc*cH)local fJ=5.7+i.pickLocal(a,400+f,26)/10
m.health=w(m.health+6*(1.25*cH-fJ*(1-cH)),4,100)m.cost=by;m.repair=v(0,by-z(dc*0.68))
m.kw=z(m.unit/35)+2;m.m3=z(m.unit/145)+1;m.kg=z(m.unit/24)+5
a.spend=a.spend+by;a.repairs=a.repairs+m.repair
a.powerUse=a.powerUse+m.kw*m.open;a.waterUse=a.waterUse+m.m3*m.open;a.trash=a.trash+m.kg*m.open
end
end
local function bC(f)local m=av[f];if not m or m.count==0 then return 0 end
return u(m.health*m.open/m.count)end
a.power=bC(15)a.water=u(bC(16)*(0.38+0.0062*a.power))a.sewer=u(bC(17)*(0.45+0.0055*a.power))a.waste=bC(18)local fF=av[2]and bC(2)or(a.class==1 and 24 or 40)a.med=u(bC(3)*(0.4+0.006*fF)*(0.6+0.004*a.power))
a.doctors=z(a.med*(av[3]and av[3].count or 0)*0.54)a.risk=w(u(100-(a.water*0.26+a.sewer*0.21+a.waste*0.2+a.med*0.26+a.power*0.07)),1,99)a.cases=z(dK*a.risk/1900)end
c.resolve=i.resolve
function i.setOpen(a,f,q)if a.open0~=a.services then a.open0,a.openN=a.services,{}end
if a.openN[f]==nil then a.openN[f]=a.services[f].open end
a.services[f].open=q
end
function i.newService(a,f)if not a.services[f]then
a.services[f]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},c8)a.services[f].built=1
end
return a.services[f]end
function c.modernTown(o)
local a=y.Cities()[o or 0]if not a or a.ghost then return false end
local dy=(y.Countries()[a.country]or{}).inc or 80
local cI=a.class>=3 and 1925 or a.class==2 and 1938 or 1968
return c.year>=cI+(dy<50 and 22 or dy<75 and 8 or 0)end
function i.census(a)if a.openN and a.open0==a.services then for f,q in pairs(a.openN)do a.services[f].open=q end;a.openN={}end
local R=y.Countries()local g=i.counts();a.d=g
if a.ghost then return end
local e=R[a.country];local b=a.pop
local function bl(l,G)return i.pickLocal(a,3020+l,G)end
local cg=(a.gradeCount or 0)>0 and(a.gradeSum/a.gradeCount)or 6
local cf=w(0.52*e.inc+0.27*a.cover+1.6*cg+1.2*a.now+bl(2,15)-20,5,100)
g.pop=b;g.towns=1
g.kids=a.children or u(b*(140+bl(3,82)+cf*0.41)/1000)g.old=a.seniors or u(b*(105+bl(4,85)+(a.class==1 and 45 or 0)+0.23*(100-cf))/1000)g.adults=v(1,b-g.kids-g.old)g.outside=u(g.adults*(0.10+bl(5,8)/100))local cb=v(1,g.adults-g.outside)
local b9=0
for f=1,23 do
local m=a.services[f]or a.business[f]if m then
if i.private(f)then
m.slots=m.open==0 and 0 or v(m.open,u(m.sales/(f==13 and 21500 or f==19 and 55000 or 31000)))else
m.slots=m.open==0 and 0 or v(m.open,u(m.open*ei[f]*(0.42+0.58*m.health/100)*P(1,(a.basePop or b)/3500)))
end
b9=b9+m.slots
end
end
local fA=u(cb*(0.62+0.003*cf))local e6=v(0,fA-b9)g.jobs=b9+e6
if p.mods.business and p.mods.business.getNewFirmsJobs then
g.jobs=g.jobs+p.mods.business.getNewFirmsJobs(a.id)end
g.work=P(g.jobs,cb)
g.seek=v(0,cb-g.work)local cR,cE=0,0
for f=1,23 do
local m=a.services[f]or a.business[f]if m then
cR=cR+m.slots
local d2=u(1.0*cR*g.work/v(1,g.jobs))m.filled=d2-cE;cE=d2
if i.private(f)then g.private=g.private+m.filled else g.public=g.public+m.filled end
end
end
g.own=v(0,g.work-cE)local bU=g.seek/v(1,cb)local bv=w(cf-35*bU,0,100)g.poor=u(b*w(0.52-0.0045*bv+bU*0.42,0.04,0.82))g.rich=P(b-g.poor,u(b*(0.015+0.00155*bv)))g.middle=v(0,b-g.rich-g.poor)
g.pay=1.0*g.work*u(205+bv*19+bl(10,160))g.road=w(u(cg),1,10)g.clean=w(u(1+9*(0.28*a.water+0.33*a.sewer+0.39*a.waste)/100-P(3,(a.now or 0)*0.9)-(bv<40 and 1.5 or 0)-bl(21,4)*0.8),1,10)local ce=a.services[4]local fn=(ce and ce.open>0)and((ce.health/100)*P(1,ce.filled*400/v(1,b)))or 0
g.safe=w(u(3.4+3*fn+bv*0.032-4.8*bU+bl(11,17)*0.1-0.9),1,10)g.crimes=z(b*(11-g.safe)*0.003)g.doctors=a.doctors
g.care=w(u(1+5.1*a.med/100+1.4*P(1,g.doctors*900/v(1,b))+0.08*cg),1,10)p.emit('city_mod',a,g)g.safeSum,g.careSum,g.cleanSum,g.roadsSum=g.safe*b,g.care*b,g.clean*b,cg*b
g.births=z(g.adults*(8+bv*0.1+g.care*0.4)/1000)g.deaths=P(b-1,z(b*(4+(10-g.care)*0.8+(10-g.clean)*0.4)/1000))end
c.census=i.census
function i.meanWeeklyWage(a)if not a or a.ghost or not a.d or a.d.work<=0 then return nil end
return w(u((a.d.pay/a.d.work)/34),22,68)
end
function i.econState(a)if not a or a.ghost or not a.d then
return{id='ghost',tag=d(false,'Abandoned'),mult=0,ratio=0,desc=d(false,'Settlement stands abandoned.')}end
local fD=v(1,(a.d.work or 0)+(a.d.seek or 0))
local bU=(a.d.seek or 0)/fD
local fz=22+(a.cover or 72)*0.22+(1.0-bU)*16+P(10,(a.now or 0)*3)+((a.class or 1)>=3 and 4 or 0)local eI=(((c.seed or 1)+(a.id or 1)*37+z((c.year or 1932)/2)*13)%41)-20
local aF=u(fz+eI+(a.econMod or 0))if aF>=66 then
return{id='boom',tag=d(false,'Booming'),mult=1.18,ratio=1.0,desc=d(false,'Economic boom: plants and offices are actively hiring (+18% pay).')}elseif aF>=51 then
return{id='stable',tag=d(false,'Stable'),mult=1.00,ratio=0.80,
desc=d(false,'Steady local economy with normal wages and openings.')}elseif aF>=39 then
return{id='stagnant',tag=d(false,'Stagnant'),mult=0.88,ratio=0.45,desc=d(false,'Local stagnation: few open positions and modest pay (-12%).')}
else
return{id='decline',tag=d(false,'In decline'),mult=0.75,ratio=0.22,desc=d(false,'Economic decline: scarce jobs (-25% pay); locals look to neighboring towns.')}
end
end
function i.monthlyRoomRent(a)local D=i.meanWeeklyWage(a)if not D then return nil end
local fg=D*52/12
return v(18,u(fg*p.cfg.rentShareOfWage))end
function i.economy()local af,R,cQ=y.Cities(),y.Countries(),y.Roads()
for B,a in ipairs(af)do
if not a.basePop then a.basePop=a.pop end
a.pop=a.live or a.basePop
end
c.stage(7)for q,e in ipairs(R)do
e.central=(c.seed+q)%2==0;e.rate=7+az(q,917,4);e.share=14+az(q,918,12)e.tax,e.turnover,e.income,e.need,e.spend,e.repairs,e.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local bV=0.0
for B,aU in ipairs(e.ids)do
c.pause(2)local a=af[aU]a.ruin=a.empty and(c.year>=a.empty+20)or false
i.commerce(a)e.tax=e.tax+a.tax;e.turnover=e.turnover+a.turnover
a.claim=a.ghost and 0 or(a.pop*(135.0-P(40,a.class*6))+12000)bV=bV+a.claim
end
local au=z(e.tax*(100.0-e.share)/100)local b7,by=0.0,0.0
for B,aU in ipairs(e.ids)do
local a=af[aU]a.sent=e.central and a.tax or z(1.0*a.tax*e.share/100)if e.central and bV>0 then
b7=b7+a.claim
local dZ=b7==bV and au or z(au*(b7/bV))
a.grant=dZ-by;by=dZ
else a.grant=0 end
a.income=a.tax-a.sent+a.grant
e.income=e.income+a.income
end
e.reserve=e.tax-e.income
e.roadNeed,e.roadPaid=0,0
end
for aU,l in ipairs(cQ)do
local e=y.country(l[1]);local h=c.quality(aU)local n,A=y.xy(l[1]);local I,K=y.xy(l[2])
l.annual=h>=5 and 0 or(1+c9(n-I)+c9(A-K))*({3000,12000,26000,41000})[l[3]or 2]e.roadNeed=(e.roadNeed or 0)+l.annual
end
for B,l in ipairs(cQ)do
local e=y.country(l[1])l.paid=z(l.annual*P(1,z((e.reserve or 0)*0.6)/v(1,e.roadNeed or 1)))e.roadPaid=(e.roadPaid or 0)+l.paid
end
for B,a in ipairs(af)do
c.pause(3);i.resolve(a)local e=R[a.country]e.need=e.need+a.need;e.spend=e.spend+a.spend;e.repairs=e.repairs+a.repairs;e.closed=e.closed+a.closed
a.gradeCount,a.gradeSum=0,0
end
c.stage(8)for aU,l in ipairs(cQ)do
local I,K=y.city(l[1]),y.city(l[2])local be=c.roadGrade(aU)if I then I.gradeCount=I.gradeCount+1;I.gradeSum=I.gradeSum+be end
if K and K~=I then K.gradeCount=K.gradeCount+1;K.gradeSum=K.gradeSum+be end
end
c.world=i.counts()for B,e in ipairs(R)do e.d=i.counts()end
for B,a in ipairs(af)do
c.pause(2)i.census(a)i.addCounts(R[a.country].d,a.d)end
for B,e in ipairs(R)do e.pop=e.d.pop;i.addCounts(c.world,e.d)end
end
function i.refresh()if c.quiet then return end
local af,R=y.Cities(),y.Countries()
c.world=i.counts()for B,e in ipairs(R)do e.d=i.counts()end
for B,a in ipairs(af)do
c.pause(1)i.census(a)i.addCounts(R[a.country].d,a.d)end
for B,e in ipairs(R)do e.pop=e.d.pop;i.addCounts(c.world,e.d)end
end
function i.yearEnd()
local af=y.Cities()for B,a in ipairs(af)do
if not a.ghost and a.d then
a.live=v(10,a.d.pop+a.d.births-a.d.deaths)a.pop=a.live
for S,ez in ipairs(a.cells)do y.setP(ez,z(a.pop/#a.cells)+(S<=a.pop%#a.cells and 1 or 0))end
if c.year>=y.airYear()and a.futureAir then a.air=true;a.futureAir=nil end
end
end
y.upgradeRoadsYearly()i.economy()end
c.Civic=i
p.reg('civic',{economy=i.economy,year_end=i.yearEnd})
end
do
local c=p.V
local z,P,v,u,w=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local d,aJ,aP=c.L,c.esc,c.unesc
local y=c.World
local r={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function dQ(dY)
if not dY then return''end
local F={}for f,x in pairs(dY)do
F[#F+1]=table.concat({aJ(f),aJ(tostring(x.val or'')),x.obsDay or 0,x.gotDay or 0,aJ(x.src or''),x.conf or 1,aJ(tostring(x.oldVal or'')),x.oldDay or 0},'~')end
return table.concat(F,'\n')end
local function eK(_)
local F={}if not _ or _==''then return F end
for fa in _:gmatch('[^\n]+')do
local b={}for cU in(fa..'~'):gmatch('([^~]*)~')do b[#b+1]=cU end
if b[1]and b[1]~=''then
F[aP(b[1])]={val=aP(b[2]or''),obsDay=tonumber(b[3])or 0,gotDay=tonumber(b[4])or 0,
src=aP(b[5]or''),conf=tonumber(b[6])or 1,oldVal=b[7]~=''and aP(b[7])or nil,oldDay=tonumber(b[8])or 0,}end
end
return F
end
function r.ensureCity(o)if not o or o<=0 then return nil end
if r.activeCid==o and r.facts[o]then return r.facts[o]end
if r.activeCid and r.facts[r.activeCid]and c.Store then
c.Store.writeCityNotes(r.activeCid,dQ(r.facts[r.activeCid]))r.facts[r.activeCid]=nil
end
r.activeCid=o
local _=c.Store and c.Store.readCityNotes(o)or nil
r.facts[o]=eK(_)return r.facts[o]end
function r.record(o,cl,cX,cS,eE,bO)local bs=r.ensureCity(o)if not bs then return end
local am=bs[cl]local dg=eE and 2 or 1
local dH=c.elapsed or 0
bO=bO or dH
if am then
if am.conf==2 and dg<2 and bO<=am.obsDay then
am.oldVal=tostring(cX);am.oldDay=bO
return
end
if tostring(am.val)~=tostring(cX)then
am.oldVal=am.val;am.oldDay=am.obsDay
end
end
bs[cl]={val=tostring(cX),obsDay=bO,gotDay=dH,
src=cS or d(false,'in person'),conf=dg,oldVal=am and am.oldVal or nil,oldDay=am and am.oldDay or 0,}c.dirty=true
end
function r.get(o,cl)local bs=r.ensureCity(o)return bs and bs[cl]or nil
end
function r.isStale(dp,dA)if not dp then return true end
local T=(c.elapsed or 0)-(dp.obsDay or 0)local e9=dA=='vacancy'and p.cfg.vacancyFreshDays or dA=='price'and p.cfg.priceFreshDays or 30
return T>e9
end
function r.onArrive(o)if not o or o<=0 then return end
if not r.visited[o]then r.visited[o]=c.elapsed or 0 end
r.seenDay[o]=c.elapsed or 0
r.ensureCity(o)end
function r.level(o)local a=o and y.Cities()[o]if not a then return 0 end
if r.visited[o]or y.S(c.hero)==o or(c.year or 1932)>=1990 then return 2 end
if r.seenDay[o]or(c.year or 1932)>=1920 then return 1 end
if a.country==y.C(c.hero)or(a.pop or 0)>=18000 or(a.class or 1)>=3 then return 1 end
local R=y.Countries()if R[a.country]and R[a.country].cap==o then return 1 end
if c.hero and a.cells and a.cells[1]then
local e3,e4=y.xy(c.hero);local bH,bI=y.xy(a.cells[1])
if(math.abs(e3-bH)+math.abs(e4-bI))<=20 then return 1 end
end
return 0
end
function r.approxPop(a,aq)if not a or a.ghost then return d(false,'deserted')end
local b=a.pop or 0
if(aq or 1)>=2 or c.debug then
if b>=1000000 then return string.format('%.1f',b/1000000)..d(false,'M')end
if b>=1000 then
local f=u(b/100)/10
local L=(f==z(f))and tostring(z(f))or string.format('%.1f',f)return L..d(false,'k')end
return b..d(false,' pop.')elseif aq==1 then
if b>=1000000 then return'~'..u(b/1000000)..d(false,'M')elseif b>=90000 then return'~'..(u(b/10000)*10)..d(false,'k')
elseif b>=10000 then return'~'..(u(b/5000)*5)..d(false,'k')elseif b>=1500 then return'~'..v(2,u(b/1000))..d(false,'k')else return d(false,'<1.5k')end
end
return b>=15000 and d(false,'large')or d(false,'small')end
function r.publicSummary(o)
local a=o and y.Cities()[o]if not a then return nil end
local i=c.Civic
local aq=r.level(o)local bQ=r.approxPop(a,aq)local ax=i and i.econState and i.econState(a)or{id='stable',tag=d(false,'Normal'),desc=''}local dB=a.ghost and d(false,'Ruins')or a.class==1 and d(false,'Village')or d(false,'City')
local e_=a.ghost and d(false,'Ruins')or a.class==1 and d(false,'Village')or a.class>=3 and d(false,'Major city')or d(false,'Town')if a.ghost then
return{lvl=aq,popStr=bQ,econTag=ax.tag,mapSub=dB..' · '..bQ,lines={d(false,'Once inhabited, the settlement now stands deserted.'),
d(false,'Clinics, shops and schools are closed.'),}}end
local du=a.services and a.services[3]and a.services[3].open>0
local dx=a.services and a.services[2]and a.services[2].open>0
local dt=(a.class or 1)>=2
local e0=a.services and a.services[1]and a.services[1].open>0
local a_={}if du then a_[#a_+1]=d(false,'Clinic')end
if dx then a_[#a_+1]=d(false,'Uni')elseif dt then a_[#a_+1]=d(false,'College')end
if a.station then a_[#a_+1]=d(false,'Rail')end
local bo=i and i.meanWeeklyWage and i.meanWeeklyWage(a)or 28
local eu=u(bo*(ax.mult or 1.0))local fb=e_..' ('..bQ..d(false,' pop.). ')..(ax.desc or'')..(aq>=1 and(d(false,' Avg pay: ~$')..eu..d(false,'/wk.'))or'')local eL=du and d(false,'Healthcare: hospital is open with doctors on duty.')
or(a.services and a.services[3])and d(false,'Healthcare: local hospital is currently closed.')or d(false,'Healthcare: no hospital here — locals travel to nearby towns.')
local eQ=dx and d(false,'Education: has school, college, and a University!')or dt and d(false,'Education: school and trade college open (no University).')
or e0 and d(false,'Education: local school only.')or d(false,'Education: no schools or colleges here.')local e5=(a.now or 0)>0 and(d(false,'Industry: ')..y.product(a,1)..((a.now or 0)>1 and(', '..y.product(a,2))or''))
or d(false,'Economy: small shops and local farms')local cV=a.air and d(false,' · Rail & airport')or a.station and d(false,' · Rail station')or d(false,' · Road access')
if c.Prison and c.Prison.has(o)then cV=cV..d(false,' · Prison')end
return{lvl=aq,popStr=bQ,econTag=ax.tag,badge=table.concat(a_,' · '),mapSub=dB..' · '..bQ..' · '..ax.tag,lines={fb,eL,eQ,e5..cV},
}end
function r.verbalThemes(a)if not a then return{}end
if a.ghost then
local fi=d(false,'Streets stand empty, shutters nailed shut.')return{{d(false,'Cleanliness'),fi},{d(false,'Health & care'),d(false,'No one left to treat the sick.')},
{d(false,'Comfort'),d(false,'All public utilities have stopped.')},{d(false,'Safety'),d(false,'No patrols; houses stand abandoned.')},}end
local g=a.d
local eB=g.clean>=8 and d(false,'Streets and yards are tidy; water runs steadily.')
or g.clean>=5 and d(false,'Main streets are clean, though water cuts happen in the evening.')or d(false,'Trash piles up by houses and locals complain about unsafe water.')
local fx=(a.risk or 50)>=58 and d(false,'Many people cough in queues. ')or d(false,'Passers-by look healthy. ')local eM=not a.services[3]and d(false,'There is no hospital in this settlement.')
or a.services[3].open==0 and d(false,'The local hospital is closed.')or g.care>=7 and d(false,'Locals praise the doctors; admissions are open.')or d(false,'Doctors see patients, but the queue stretches outside.')
local da=u((g.clean+g.care+g.safe)/3)local eD=da>=7 and d(false,'Overall living feels comfortable. ')or da>=5 and d(false,'Daily life is modest but manageable. ')or d(false,'Life here is rough and services struggle. ')
local fo=(a.power or 0)>=65 and d(false,'Power runs without outages.')or d(false,'Evening outages are common.')local dw=a.services[4]and a.services[4].open>0
local cj
if g.safe>=8 then
cj=dw and d(false,'A patrol watches the square; evenings are calm.')
or d(false,'Evenings on the streets are quiet and calm.')elseif g.crimes>0 then
cj=(dw and d(false,'Patrols are rare; ')or d(false,'There is no police post here; '))..d(false,'at the market people warn to watch your pockets.')
else
cj=d(false,'The mood is cautious, though no thefts are reported.')end
return{{d(false,'Cleanliness'),eB},{d(false,'Health & care'),fx..eM},{d(false,'Comfort'),eD..fo},
{d(false,'Safety'),cj},}end
function r.addContact(ai,ch,o,d0)for B,e in ipairs(r.contacts)do
if e.name==ai and e.cid==o then
e.trust=w((e.trust or 50)+(d0 or 0),0,100)c.dirty=true
return e
end
end
local aL={id=#r.contacts+1,name=ai,role=ch,cid=o,trust=w(14+(d0 or 0),0,100)}
r.contacts[#r.contacts+1]=aL
c.dirty=true
return aL
end
function r.cityScale(a)if not a or a.ghost or not a.d then return{}end
local i,g,av=c.Civic,a.d,a.services or{}local function aj(f)return av[f]~=nil and av[f].open>0 end
local function bW(q,l,G,e,O)return q>=8 and l or q>=6 and G or q>=4 and e or O end
local ax=i.econState(a)local dO=c.Items and c.Items.weeklyRoomRent and c.Items.weeklyRoomRent(a)or 8
local bo=u((i.meanWeeklyWage(a)or 25)*(ax.mult or 1))local F={}local function W(...)local C={...}if c.Story and c.Story.whyTown then C[5]=C[5]..c.Story.whyTown(a.id or y.S(a.cells[1]),C[1])end
F[#F+1]=C
end
W('clean',d(false,'Cleanliness'),w(g.clean,1,10),bW(g.clean,d(false,'tidy streets, clean water'),d(false,'mostly clean'),d(false,'rubbish and water cuts'),d(false,'dirty, better boil the water')),
d(false,'Water ')..u(a.water or 0)..d(false,'%, sewage ')..u(a.sewer or 0)..d(false,'%, rubbish removal ')..u(a.waste or 0)..'%.'..((a.now or 0)>=2 and d(false,' Factories smoke.')or''),g.clean<=3 and d(false,'You fall ill noticeably more often.')or d(false,'No harm to your health.'),
{{d(false,'Housing'),'housing'},{d(false,'Town Hall'),'politics'}})local cy=aj(3)and w(g.care,1,10)or P(3,w(g.care,1,10))W('care',d(false,'Medicine'),cy,not av[3]and d(false,'no hospital here')or not aj(3)and d(false,'the hospital is closed')
or bW(cy,d(false,'good doctors, no queues'),d(false,'open every day'),d(false,'queues from dawn'),d(false,'almost never any room')),aj(3)and(d(false,'Doctors in town: ')..(g.doctors or 0)..'.')or d(false,'People go to other towns for treatment.'),
cy<=3 and d(false,'Illness is dangerous here: keep medicine in your bag.')or d(false,'A visit costs from $6; once a week there is a free queue.'),{{d(false,'Clinic'),'clinic'},{d(false,'Buy medicine'),'shop'}})
W('safe',d(false,'Safety'),w(g.safe,1,10),bW(g.safe,d(false,'calm evenings'),d(false,'rare thefts'),d(false,'watch your pockets'),d(false,'stay home after dark')),
(aj(4)and d(false,'Police are at work. ')or d(false,'No police. '))..d(false,'Incidents a year: ')..c.num(g.crimes or 0)..'.',g.safe>=7 and d(false,'The law is strict: offenders are almost surely caught.')or d(false,'Raids are rarer, but so is help.'),
{{d(false,'Law and court'),'edu_law',3},{d(false,'Town Hall'),'politics'}})local bg=ax.id=='boom'and 9 or ax.id=='stable'and 7 or ax.id=='stagnant'and 4 or 2
if bo>=40 then bg=bg+1 elseif bo<22 then bg=bg-1 end
bg=w(bg,1,10)W('work',d(false,'Work'),bg,c.lower(ax.tag)..d(false,', about $')..bo..d(false,' a week'),
ax.desc,(a.now or 0)>0 and(d(false,'Main industry: ')..y.product(a,1)..'.')or d(false,'No factories: shops, farms and workshops.'),{{d(false,'Vacancies'),'jobs',1},{d(false,'Own business'),'business',2}})
local dS=bo>0 and(dO+14)/bo or 1
local dM=w(u(11-dS*12),1,10)W('price',d(false,'Prices'),dM,bW(dM,d(false,'cheap to live'),d(false,'bearable'),d(false,'dear for a newcomer'),d(false,'hard to afford'))..d(false,', a room $')..dO,
d(false,'A room and plain food take ')..w(u(dS*100),5,200)..d(false,'% of the usual wage.'),d(false,'A dorm bed costs a third less than a room.'),
{{d(false,'Housing'),'housing'},{d(false,'Shops'),'shop'}})local cD=aj(2)and 10 or(a.class or 1)>=2 and 6 or aj(1)and 4 or 1
W('edu',d(false,'Education'),cD,aj(2)and d(false,'there is a university')or cD==6 and d(false,'school and college')or cD==4 and d(false,'a school only')or d(false,'nowhere to study'),
d(false,'A diploma opens jobs that pay one and a half to two times more.'),aj(2)and d(false,'You can get a degree here.')or d(false,'You will have to travel for a university.'),
{{d(false,'Study'),'edu_law',1},{d(false,'Newspaper'),'press'}})local dF=not a.roadNet or a.roadNet==y.mainNet
local cm=w(1+(dF and 3 or 0)+(a.station and 3 or 0)+(a.air and 2 or 0)+((g.road or 5)>=7 and 1 or 0),1,10)W('way',d(false,'Transport'),cm,(a.air and d(false,'train, coach, plane'))or(a.station and d(false,'there is a station'))or(dF and d(false,'road and coach only'))or d(false,'hardly any roads'),
d(false,'Road quality ')..(g.road or 5)..'/10.',cm<=4 and d(false,'Leaving is harder: try lifts or your own cart.')or d(false,'Neighbouring towns are easy to reach.'),
{{d(false,'Tickets'),'transit',1},{d(false,'Hitchhike'),'transit',3}})local df=w(u((g.clean+g.care+g.safe)/3*0.7+(a.power or 50)/100*3),1,10)W('comf',d(false,'Comfort'),df,bW(df,d(false,'pleasant to live in'),d(false,'ordinary life'),d(false,'modest life'),d(false,'life is hard')),
(a.power or 0)>=65 and d(false,'Power runs without outages.')or d(false,'The lights go out in the evenings.'),d(false,'Combines cleanliness, medicine, safety and power.'),
{{d(false,'Go for a walk'),'go_walk'},{d(false,'People'),'place',3}})return F
end
function r.visitedCityIds()local F={}for o in pairs(r.visited)do F[#F+1]=o end
return F
end
function r.pack()if r.activeCid and r.facts[r.activeCid]and c.Store then
c.Store.writeCityNotes(r.activeCid,dQ(r.facts[r.activeCid]))end
local cY={}for o,g in pairs(r.visited)do
cY[#cY+1]=o..':'..g..':'..(r.seenDay[o]or g)end
local cz={}for B,e in ipairs(r.contacts)do
cz[#cz+1]=table.concat({aJ(e.name),aJ(e.role),e.cid,e.trust},':')
end
return table.concat(cY,',')..'|'..table.concat(cz,';')end
function r.unpack(_)r.visited,r.seenDay,r.facts,r.contacts,r.activeCid={},{},{},{},nil
if not _ or _==''then return end
local fI,eG=_:match('^([^|]*)|(.*)$')for cL in(fI or''):gmatch('[^,]+')do
local o,eZ,fv=cL:match('^(%d+):(%d+):(%d+)$')if o then o=tonumber(o);r.visited[o]=tonumber(eZ);r.seenDay[o]=tonumber(fv)end
end
for cL in(eG or''):gmatch('[^;]+')do
local dG,fs,o,cm=cL:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if dG then
r.contacts[#r.contacts+1]={id=#r.contacts+1,name=aP(dG),role=aP(fs),cid=tonumber(o),trust=tonumber(cm)}end
end
end
c.Know=r
p.reg('knowledge',r)
end
do
local c=p.V
local z,P,v,u,w=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local d,aG=c.L,c.Ltbl
local y,i,r=c.World,c.Civic,c.Know
local b0={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local b_={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local cq={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local cp={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local cs={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local es={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local E={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function E.friendTier(a9)a9=a9 or 10
if a9>=80 then return d(false,'Close friend')
elseif a9>=55 then return d(false,'Friend')elseif a9>=30 then return d(false,'Buddy')elseif a9>=12 then return d(false,'Acquaintance')else return d(false,'Stranger')end
end
function E.findTrust(o,ai)for B,e in ipairs(r.contacts)do
if e.cid==o and e.name==ai then return e.trust or 15 end
end
return 10
end
function E.bond(bx,q)local e=r.addContact(bx.name,bx.role,bx.cid,0)local bu=bx.cid..':'..bx.name
local dr=E.talkDay[bu]~=(c.elapsed or 0)local dL=e.trust or 14
if dr then
E.talkDay[bu]=c.elapsed or 0
e.trust=w(dL+(c.Story and c.Story.trustGain(c.person,q)or q),0,100)end
if dL<55 and e.trust>=55 then
c.log(d(false,'Friends'),d(false,'A new friend: ')..bx.name..'.')end
return e,dr
end
function E.townPeople(o)
local a=y.Cities()[o]if not a or a.ghost then return{}end
local t,ba=c.Hero,c.Jobs
local cB=c.Under and c.Under.deadNpcs or{}local as={}for aA=1,5 do
local a8,aT,a3,d3=o*61+aA*17,nil,nil,nil
for B=0,4 do
a3=(a8%2==0)local bJ=a3 and aG(b_,cp,(a8%#b_)+1)
or aG(b0,cq,(a8%#b0)+1)local dV=i.mayor({originId=o*13+aA*7}):match('%S+$')or''aT=bJ..' '..dV
if a3 then
local dI;for B,e in ipairs(r.contacts)do if e.name==aT then dI=true end end
if not dI and not cB[aT]then aT=bJ..' '..c.Family.surname(dV,true)end
end
if not cB[aT]then break end
if c.Owner and c.Owner.gone(aT)>0 then d3=true;break end
a8=a8+1009
end
if not d3 and not cB[aT]then
local T=20+(a8*3)%42
local bz,bA,aI
if aA<=2 and ba and ba.current and ba.current.cid==o then
aI=ba.current.craftId or 3
bz=d(false,'Coworker')bA=(aA==1 and d(false,'Colleague · ')or d(false,'Senior · '))..t.craftName(aI)elseif aA==1 then
aI=1
bz=d(false,'Workshop')bA=t.craftName(aI)
elseif aA==2 then
aI=(a.now>0 and ba and ba.craftForCityPlant and ba.craftForCityPlant(a))or 4
bz=d(false,'Factory gate')bA=t.craftName(aI)elseif aA==3 or aA==4 then
aI=aA==3 and 9 or((o+aA)%8+1)bz=d(false,'At cafe')
bA=aA==3 and d(false,'Cafe host')or(d(false,'Local · ')..t.craftName(aI))else
aI=12
bz=d(false,'Neighbor')bA=(a.services and a.services[3]and a.services[3].open>0)and d(false,'Clinic medic')or d(false,'Old-timer')
end
local fE=aG(cs,es,(a8%#cs)+1)local a9=E.findTrust(o,aT)as[#as+1]={slot=aA,cid=o,name=aT,age=T,place=bz,role=bA,craftId=aI,trait=fE,tr=(a8%#cs)+1,trust=a9,fem=a3,
}end
end
return as
end
function E.tryTriggerFriendRequest(bN,cG)if E.pendingReq then return true end
if c.jailed and c.jailed()then return false end
local cd=c.elapsed or 0
if not cG and(cd-(E.lastReqDay or-40))<28 then return false end
local di=y.S(c.hero)local bG={}for a5,e in ipairs(r.contacts)do
local e8=E.friendReqDay[e.name]or-99
if(e.trust or 0)>=32 and e.cid==di and(cG or(cd-e8)>=56)then
bG[#bG+1]={idx=a5,c=e}end
end
if#bG==0 then return false end
if not cG and c.rollHero(100)>22 then return false end
local dJ=bG[c.rollHero(#bG)]local e=dJ.c
local b=c.person
local bM=c.Politics and c.Politics.mayorCid==di
local dv=c.Jobs and c.Jobs.current~=nil
local au={1,2,3,4}if dv then au[#au+1]=5 end
if bM or(b and b.hasRec)then au[#au+1]=6 end
local ak=au[c.rollHero(#au)]if ak==E.lastReqTpl and#au>1 then
ak=au[1]==ak and au[2]or au[1]end
E.lastReqTpl=ak
E.lastReqDay=cd
E.friendReqDay[e.name]=cd
local eJ=(dv and v(6,u(c.Jobs.current.weeklyPay/5)))or 10
local Q=ak==1 and(24+c.rollHero(5)*6)or ak==2 and 30
or ak==3 and 10
or ak==4 and 8
or ak==5 and eJ
or 16
E.pendingReq={idx=dJ.idx,name=e.name,role=e.role,cid=e.cid,
tpl=ak,amt=Q,}if bN then
bN.stopReason=d(false,'Friend ('..e.name..') asks for help!')end
c.screen='friend_req'return true
end
local function eN()local ae=E.pendingReq;local b=c.person
if not ae or not b then c.screen='place';return end
local e=r.contacts[ae.idx]local cA=e and e.trust or 40
local ak=ae.tpl or 1
local Q=ae.amt or 24
local cJ=v(4,u(Q*0.4))c.header(d(false,'A friend asks'),ae.name..' · '..E.friendTier(cA)..' '..cA..'/100')
local aS,bq,bh,bd,bc,bk,bj
if ak==1 then
aS=d(false,'"Family medical emergency — I urgently need $'..Q..' for two weeks. Times are tight, can you lend it?"')
bd=b.cash>=Q
bc=b.cash>=cJ
bq=d(false,'Lend $'..Q..' (+14 trust, delay risk)')bh=d(false,'Give $'..cJ..' gift (+4 trust)')bk=function()
b.cash=b.cash-Q
local fq=(cA>=72)or(c.rollHero(100)<=75)E.owedReturns[#E.owedReturns+1]={name=ae.name,amt=fq and Q or u(Q*0.5),fullAmt=Q,dueDay=(c.elapsed or 0)+14}if e then e.trust=w(e.trust+14,0,100)end
c.log(d(false,'Friends'),d(false,'Lent $'..Q..' to '..ae.name))
end
bj=function()b.cash=b.cash-cJ
if e then e.trust=w(e.trust+4,0,100)end
end
elseif ak==2 then
aS=d(false,'"Landlord threatens eviction — need a $'..Q..' guarantee deposit for two weeks!"')
bd=b.cash>=Q
bc=b.cash>=10
bq=d(false,'Post $'..Q..' deposit (+10 stress, +15 trust)')bh=d(false,'Chip in -$10 only (-2 trust)')bk=function()
b.cash=b.cash-Q;b.stress=w((b.stress or 0)+10,0,100)local bb=(c.rollHero(100)<=80)and Q or u(Q*0.6)E.owedReturns[#E.owedReturns+1]={name=ae.name,amt=bb,fullAmt=Q,dueDay=(c.elapsed or 0)+14}if e then e.trust=w(e.trust+15,0,100)end
c.log(d(false,'Friends'),d(false,'Backed '..ae.name..' with $'..Q))end
bj=function()b.cash=b.cash-10;if e then e.trust=v(0,e.trust-2)end
end
elseif ak==3 then
aS=d(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..Q..' in hardware — exhausting work..."')bd=b.cash>=Q and b.energy>=30 and b.health>25
bc=b.cash>=(Q+8)bq=d(false,'Haul yourself (-$'..Q..', -34 en, +18 stress)')
bh=d(false,'Pay movers (-$'..(Q+8)..', save health)')bk=function()b.cash=b.cash-Q;b.energy=v(0,b.energy-34)b.stress=w((b.stress or 0)+18,0,100);b.health=v(1,b.health-4)if e then e.trust=w(e.trust+14,0,100)end
c.log(d(false,'Friends'),d(false,'Heavy repair for '..ae.name))end
bj=function()b.cash=b.cash-(Q+8);if e then e.trust=w(e.trust+8,0,100)end
end
elseif ak==4 then
aS=d(false,
'"Moving elderly parents across town — need $'..Q..' for transport and heavy lifting on stairs."')bd=b.cash>=Q and b.energy>=26
bc=b.energy>=18
bq=d(false,'Pay & lift (-$'..Q..', -28 en, +14 stress)')
bh=d(false,'Help 1h (-16 en, +6 stress, -3 trust)')bk=function()b.cash=b.cash-Q;b.energy=v(0,b.energy-28);b.stress=w((b.stress or 0)+14,0,100)if c.EduLaw and c.EduLaw.course then c.EduLaw.course.missed=(c.EduLaw.course.missed or 0)+1 end
if e then e.trust=w(e.trust+12,0,100)end
c.log(d(false,'Friends'),d(false,'Helped '..ae.name..' move house.'))end
bj=function()b.energy=v(0,b.energy-16);b.stress=w((b.stress or 0)+6,0,100)
if e then e.trust=v(0,e.trust-3)end
end
elseif ak==5 then
aS=d(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..Q..')?"')
bd=(b.cash>=Q or(c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1))and b.energy>=24
bc=true
bq=d(false,'Cover shift (-$'..Q..', +15 stress, +15 trust)')bh=d(false,'Plead with foreman (+8 stress, -4 trust)')
bk=function()if c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1 then
c.Jobs.current.shiftsDone=c.Jobs.current.shiftsDone-1
else
b.cash=v(0,b.cash-Q)end
b.energy=v(0,b.energy-24);b.stress=w((b.stress or 0)+15,0,100)if e then e.trust=w(e.trust+15,0,100)end
c.log(d(false,'Friends'),d(false,'Covered shift for '..ae.name))end
bj=function()b.stress=w((b.stress or 0)+8,0,100);if e then e.trust=v(0,e.trust-4)end
end
else
local bM=c.Politics and c.Politics.mayorCid==ae.cid
aS=bM
and d(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or d(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')bd=true
bc=b.cash>=14
bq=bM and d(false,'Waive fine (-8% approval, +14 trust)')
or d(false,'Spend recommendation (+12 stress, +14 trust)')bh=d(false,'Give $14 toward the fine honestly (+5 trust)')bk=function()if bM and c.Politics and c.Politics.changeApproval then
c.Politics.changeApproval(ae.cid,-8)else
b.hasRec=false;b.stress=w((b.stress or 0)+12,0,100)end
if e then e.trust=w(e.trust+14,0,100)end
c.log(d(false,'Friends'),d(false,'Risked reputation for '..ae.name))
end
bj=function()b.cash=b.cash-14;if e then e.trust=w(e.trust+5,0,100)end
end
end
if c.Talk then aS=c.Talk.request(ae,aS)end
c.card(8,68,116,124);c.Face.who(13,74,1.06,{name=ae.name,cid=ae.cid,role=ae.role},2)local A=v(250,c.wrapAt(aS,136,76,332,27)+20)
local function cF()E.pendingReq=nil
if c.Week and c.Week.lastReport and not c.Week.lastReport.seen then
c.screen='week_report'else
c.screen='place'end
end
c.btn(8,A,464,70,bq,function()if not bd then
c.err=d(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
p.tx(function()bk();cF()end)end)c.btn(8,A+80,464,70,bh,function()if not bc then
c.err=d(false,'Cannot afford partial help either — must refuse.')return
end
p.tx(function()bj();cF()end)
end)local cC=(ak==6)and 20 or 18
c.btn(8,A+160,464,70,d(false,'Refuse (-'..cC..' trust)'),function()p.tx(function()if e then e.trust=v(0,e.trust-cC)end
c.log(d(false,'Friends'),d(false,'Refused '..ae.name..' (-'..cC..' trust).'))
cF()end)end)end
c.Social=E
p.reg('social',{townPeople=E.townPeople,tryTriggerFriendRequest=E.tryTriggerFriendRequest,day_step=function(b,bN)for k=#E.owedReturns,1,-1 do
local aK=E.owedReturns[k]if(c.elapsed or 0)>=aK.dueDay then
b.cash=b.cash+aK.amt
if aK.fullAmt and aK.amt<aK.fullAmt then
c.log(d(false,'Friends'),d(false,aK.name..' could only repay $'..aK.amt..' of $'..aK.fullAmt..'.'))
else
c.log(d(false,'Friends'),d(false,aK.name..' repaid $'..aK.amt..'!'))end
table.remove(E.owedReturns,k)end
end
end,week_end=function(b,bN)local bw=c.elapsed or 0
for B,e in ipairs(r.contacts)do
local e7=E.talkDay[e.cid..':'..e.name]or-99
if(e.trust or 0)>15 and bw-e7>14 then e.trust=e.trust-1 end
end
for f,g in pairs(E.talkDay)do if bw-g>60 then E.talkDay[f]=nil end end
E.tryTriggerFriendRequest(bN)end,extra=function()return{ow=E.owedReturns,pr=E.pendingReq,ld=E.lastReqDay,lt=E.lastReqTpl,fd=E.friendReqDay,hd=E.helpedDay,td=E.talkDay}
end,setExtra=function(n)E.owedReturns,E.pendingReq=n.ow or{},n.pr
E.lastReqDay,E.lastReqTpl=n.ld or-40,n.lt or 0
E.friendReqDay,E.helpedDay,E.talkDay=n.fd or{},n.hd or{},n.td or{}E.selectedNpc,E.lastLine=nil,nil
end,screens={friend_req=eN},})
end
do
local c=p.V
local z,P,v,u,w=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local d,aG,aJ,aP=c.L,c.Ltbl,c.esc,c.unesc
local y=c.World
local b0={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local cq={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local b_={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local cp={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local ed={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local ec={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local er={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local eq={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local eb={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local ea={'Healthy','Mild illness','Severe illness','Critical condition'}
local t={}function t.statNames()return c.ru and er or eq end
function t.illName(fe)return aG(eb,ea,(fe or 0)+1)end
function t.rollName(b)local bJ=b.sex==1 and(c.ru and b0 or cq)or(c.ru and b_ or cp)local dD=c.ru and ed or ec
local f=c.rollHero(#dD)b.name=bJ[c.rollHero(#bJ)]..' '..dD[f]..(c.ru and b.sex==2 and(f==3 or f==4 or f>=7)and'а'or'')end
function t.reroll()c.hr=1+((c.hr or 19)+z(c.now())%99991+c.seq*17+c.start*103)%100001
local b={sex=c.rollHero(2),age=17+P(c.rollHero(40),c.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}t.rollName(b)for B=1,15 do
local f=c.rollHero(6)while b.stats[f]>=9 do f=f%6+1 end
b.stats[f]=b.stats[f]+1
end
b.look=c.Face and c.Face.random(b.sex)or nil
c.candidate=b
return b
end
function t.freePoints(b)local L=b.stats
return 33-(L[1]+L[2]+L[3]+L[4]+L[5]+L[6])end
function t.birthYear(b)return c.base-b.age-(((b.m or 7)>7 or((b.m or 7)==7 and(b.day or 1)>1))and 1 or 0)end
function t.age(b)if not b then return 22 end
local bF=b.birthY or t.birthYear(b)local dj=c.current()return c.year-bF-((dj<(b.m or 7)or(dj==(b.m or 7)and c.day<(b.day or 1)))and 1 or 0)
end
function t.spawn(ey)local af=y.Cities()local aV={}for aU,a in ipairs(af)do
if not a.ghost and a.pop>0 and(not a.roadNet or a.roadNet==y.mainNet)then aV[#aV+1]=aU end
end
local b=ey or c.person or t.reroll()b.stats=b.stats or{5,5,5,6,6,6}b.m=b.m or c.rollHero(12)
b.day=b.day or c.rollHero(28)b.birthY=t.birthYear(b)local a4=aV[c.rollHero(#aV)]for B=1,12 do
local d1=aV[c.rollHero(#aV)]if(af[d1].founded or 1500)<=b.birthY then a4=d1;break end
end
b.home=a4
local aZ=c.rollHero(3)==1 and aV[c.rollHero(#aV)]or a4
local br=p.mods.story
if br and br.pickTown then
local cn,fj=br.pickTown(aV)if cn then aZ=cn;if fj then a4=cn;b.home=cn end end
end
b.startCid=aZ
b.start=af[aZ].cells[1]c.hero,c.sel,c.center=b.start,b.start,b.start
local bL=af[a4]local dq=c.rollHero(100)b.familyTier=dq<=20 and 3 or dq<=68 and 2 or 1
local e1=bL.services and bL.services[1]and bL.services[1].open>0
b.edu=1
if e1 and(b.familyTier>=2 or c.rollHero(100)<=55)then
b.edu=2
if b.age>=21 and b.familyTier==3 and bL.services[2]and bL.services[2].open>0 and b.stats[4]>=6 then
b.edu=4
elseif b.age>=20 and b.stats[3]>=6 and c.rollHero(2)==1 then
b.edu=3
end
end
b.cash=b.familyTier==3 and(85+c.rollHero(60))or b.familyTier==2 and(28+c.rollHero(30))or(8+c.rollHero(14))
b.chronic=c.rollHero(4)==1 and 1 or 0
b.housing=aZ==a4 and'relatives'or'none'b.homeCid=aZ==a4 and a4 or 0
b.health=92
b.energy=90
b.satiety=85
b.mood=72
b.stress=10
b.happy=72
b.illness=0
b.sleepDebt=0
b.rations=2
b.meds=b.chronic>0 and 1 or 0
b.bagType=1
b.skills={work=b.edu>=3 and 20 or 5,nav=5,drive=0,count=b.stats[4]*4}b.crafts=b.crafts or{}b.travel=0
b.alive=true
b.weeksExp,b.hasRec,b.rentDebt,b.traits=0,false,0,{}c.person=b
c.logbook={}if c.log then
c.log('',d(false,
b.name..' begins adult life in '..y.title(af[aZ])..'.'))end
if c.Know then c.Know.onArrive(aZ)end
if c.Store then c.Store.swapActiveTown(aZ)end
if br and br.begin then br.begin(b,aZ)end
if c.Family then c.Family.begin(b)end
return b
end
local d5={[0]=0,8,18,40,65}local d6={[0]=0.0,0.4,0.8,1.6,2.6}function t.maxVolume(b)local B,de=0,0
if p.mods.transit and p.mods.transit.cargoBonus then B,de=p.mods.transit.cargoBonus()end
return p.cfg.baseBagLiters+(d5[b.bagType or 0]or 0)+(de or 0)
end
function t.trait(b,ai)return b and b.traits and b.traits[ai]end
function t.maxWeight(b)local cw=(t.trait(b,'lame')and-4 or 0)+(c.Odds and c.Odds.has('pack')and 10 or 0)if p.mods.transit and p.mods.transit.cargoBonus then cw=cw+(p.mods.transit.cargoBonus()or 0)end
return p.cfg.baseCarryKg+p.cfg.strCarryMult*(b.stats and b.stats[1]or 5)+(cw or 0)end
function t.curWeight(b)local ah=d6[b.bagType or 0]+(b.rations or 0)*0.5+(b.meds or 0)*0.1+(b.tent and 2.8 or 0)if p.mods.items_housing and p.mods.items_housing.bagWeight then
ah=ah+p.mods.items_housing.bagWeight()end
return u(ah*10)/10
end
function t.curVolume(b)local ah=(b.rations or 0)*0.7+(b.meds or 0)*0.2+(b.tent and 6.0 or 0)if p.mods.items_housing and p.mods.items_housing.bagVolume then
ah=ah+p.mods.items_housing.bagVolume()
end
return u(ah*10)/10
end
function t.stepEnergy(b,e2)local eT=b.stats and b.stats[2]or 5
local fc=w(t.curWeight(b)/v(1,t.maxWeight(b)),0,1.5)local bi=(1.25-0.05*eT)*(1+0.4*fc)if t.trait(b,'lame')then bi=bi*(p.mods.items_housing and c.Items.hasItem(15)and 1.2 or 1.5)end
local cv=math.ceil(e2*bi)if(b.illness or 0)==1 then return math.ceil(cv*1.25)elseif(b.illness or 0)>=2 then return cv*2 end
return cv
end
function t.healthCap(b)local T=t.age(b)local cx=100-v(0,T-50)-v(0,T-70)if t.trait(b,'lungs')then cx=cx-10 end
return w(cx,25,100)end
function t.heal(b,q)if b.health<t.healthCap(b)then b.health=P(t.healthCap(b),b.health+q)end
end
function t.illnessRisk(b,aM)local C,c_=2,{}local function W(q,ft,eS)C=C+q;c_[#c_+1]=d(ft,eS)end
local a=y.city(c.hero)
local S=c.current()if S==12 or S<=2 then
if c.Items and c.Items.hasItem(17)then C=C+0 else W(2,'зима без тёплой одежды','winter without a coat')end
end
if a and a.d and a.d.clean<=3 then W(3,'грязный город','dirty town')end
if b.satiety<30 then W(6,'недоедание','hunger')end
if b.energy<20 then W(4,'усталость','exhaustion')end
if(b.stress or 0)>70 then W(3,'нервы','stress')end
if t.age(b)>55 then W(2,'возраст','age')end
if t.trait(b,'lungs')then W(4,'слабые лёгкие','weak lungs')end
if aM=='open'then W(c.heat(c.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if c.Events and c.Events.illnessRisk then
local O=c.Events.illnessRisk(y.S(c.hero))if O>0 then W(O,'эпидемия','epidemic')end
end
if c.Odds and c.Odds.has('hard')then C=u(C/2)end
return C,c_
end
function t.sleepNight(b,aM,fM)local aL=aM=='home'and p.cfg.sleepHome
or aM=='dorm'and p.cfg.sleepDorm
or(aM=='tent'or aM=='ride')and p.cfg.sleepTent
or p.cfg.sleepOpen
if c.Odds then aL=aL+(c.Odds.has('wind')and 8 or 0);if c.Odds.has('nine')and b.illness==0 then t.heal(b,1)end end
local bB=aM~='open'
if c.heat(c.hero)<=0 and not bB then
aL=z(aL*0.5);b.health=v(0,b.health-6)end
if b.satiety<25 then aL=z(aL*0.65);b.health=v(0,b.health-3)end
b.energy=w(b.energy+aL,0,100)b.stress=v(0,u((b.stress or 0)*(aM=='home'and 0.86 or bB and 0.9 or 0.97)-0.4))
if b.satiety==0 then b.health=v(0,b.health-5)end
if b.illness==0 then
if bB and b.satiety>=35 then t.heal(b,1)end
if c.rollHero(1000)<=t.illnessRisk(b,aM)then
b.illness=1
c.log(d(false,'Health'),d(false,'You caught a chill and feel weak.'))
end
elseif b.illness==1 then
local eH=aM=='home'and 40 or bB and 25 or 5
local C=c.rollHero(100)if C<=eH then b.illness=0
elseif C>(bB and(b.satiety<30 and 92 or 98)or 80)then b.illness=2 end
elseif b.meds>0 then
b.meds=b.meds-1;b.illness=b.illness-1
elseif bB and b.satiety>=35 and c.rollHero(100)<=12 then
b.illness=b.illness-1
else
b.health=v(0,b.health-(b.illness==3 and 10 or 4))end
b.happy=w(u((b.happy or 70)*0.85+(b.mood or 60)*0.15),0,100)local S=(b.mood or 60)-((b.stress or 0)>60 and 1 or 0)b.mood=w(S>60 and S-v(1,z((S-60)*0.1))or S<50 and S+1 or S,0,100)
if b.health<=0 then b.alive=false;b.deathCause=b.deathCause or(b.satiety==0 and'hunger'or b.illness>0 and'illness'or'exhaustion')end
end
function t.birthday(b)b.age=t.age(b)if b.stats and c.Odds then c.Odds.birthday(b)end
b.health=P(b.health,t.healthCap(b))
end
function t.migrateFrom11(eU,fL)local cN,fl,ew=(eU or''):match('^|([^|]+)|([%d,]+)|(.*)$')local l={}for K in(fl or''):gmatch('%d+')do l[#l+1]=tonumber(K)end
local b=t.reroll()if cN and#l==10 then
b.name,b.sex,b.age=cN,l[1],l[2]
b.stats={5,w(l[3],1,10),5,5,5,w(l[4],1,10)}b.m,b.day,b.home,b.start,b.travel=l[6],l[7],l[8],l[9],l[10]b.skills={work=10,nav=l[4]*8,drive=l[5]*8,count=20}end
c.person=t.spawn(b)if cN and#l==10 then c.hero=l[9];c.sel=l[9];c.center=l[9]end
c.logbook={}for g in(ew or''):gmatch('[^;]+')do c.logbook[#c.logbook+1]=g end
end
function t.bioLines(b)local af,R=y.Cities(),y.Countries()local cK=af[b.home or 1]or af[1]local aO=af[b.startCid or 1]or cK
local eR=({d(false,'Basic literacy (left school early)'),
d(false,'Secondary school certificate'),d(false,'Trade school graduate'),d(false,'University degree'),})[b.edu or 1]local eX=({d(false,'The family was poor; day labor began early.'),
d(false,'A modest working family without debts or luxuries.'),d(false,'A well-off family able to fund a solid start.'),})[b.familyTier or 2]local fh=b.startCid~=b.home
and d(false,'Moved before starting out to ')..y.title(aO)..'.'or b.outcast and d(false,'The family lives here too, but the door is shut.')or b.noKin and d(false,'No family is left here.')
or d(false,'The family lives here too.')local eA=(b.chronic or 0)>0
and d(false,'Trait: dust in barns and workshops triggers coughing fits.')or d(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',b.day or 1,b.m or 7,b.birthY or 1910,y.title(cK),y.title(R[cK.country])),eX,d(false,'Education: ')..eR,fh,eA,}end
local bY={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local d8={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function t.craftName(o)return(c.ru and bY or d8)[o or 3]or bY[3]end
function t.brainy(e)return e~=nil and(e>=11 and e<=16 or e==22)end
function t.craftCount()return#bY end
function t.craftLevel(b,o)return(b and b.crafts and b.crafts[o])or 0 end
function t.craftWageBonusPct(b,o)local aq=t.craftLevel(b,o)local bi=t.brainy(o)and 0.40 or 0.25
return z(aq*bi)
end
function t.craftRankTitle(aq)if aq>=90 then return d(false,'Grandmaster')elseif aq>=70 then return d(false,'Senior Master')elseif aq>=45 then return d(false,'Master')elseif aq>=20 then return d(false,'Journeyman')else return d(false,'Apprentice')end
end
function t.gainCraft(b,o,a6)if not b or not o or o<1 or o>#bY then return 0 end
b.crafts=b.crafts or{}local am=b.crafts[o]or 0
a6=a6 or 1;if a6>0 and c.Odds and c.Odds.has('learn')then a6=a6+z(a6/2)+(a6%2==1 and(c.elapsed or 0)%2 or 0)end
local cO=w(am+a6,0,100)
b.crafts[o]=cO
b.skills.work=v(b.skills.work or 5,cO)return cO
end
function t.pack()local b=c.person
if not b then return''end
local L=b.stats or{5,5,5,5,5,5}for B,f in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do b[f]=u(b[f]or 0)end
local b6={}for f,K in pairs(b.crafts or{})do if K>0 then b6[#b6+1]=f..':'..K end end
table.sort(b6)return table.concat({aJ(b.name or''),b.sex or 1,b.age or 22,b.m or 7,b.day or 1,b.birthY or 1910,L[1],L[2],L[3],L[4],L[5],L[6],b.home or 1,b.startCid or 1,b.start or 1,b.familyTier or 2,b.edu or 1,
b.cash or 0,b.chronic or 0,aJ(b.housing or'none'),b.homeCid or 0,b.health or 90,b.energy or 90,b.satiety or 80,b.mood or 70,b.stress or 0,b.happy or 70,b.illness or 0,b.rations or 0,b.meds or 0,b.bagType or 1,b.tent and 1 or 0,b.alive and 1 or 0,aJ(table.concat(b6,';'))},',')
end
function t.unpack(_)if not _ or _==''then t.spawn();return end
local a={}for cU in(_..','):gmatch('([^,]*),')do a[#a+1]=cU end
if#a<30 then t.spawn();return end
local dh={}if a[34]and a[34]~=''then
for fm in aP(a[34]):gmatch('[^;]+')do
local f,K=fm:match('^(%d+):(%d+)$')if f then dh[tonumber(f)]=tonumber(K)end
end
end
c.person={name=aP(a[1]),sex=tonumber(a[2])or 1,age=tonumber(a[3])or 22,m=tonumber(a[4])or 7,day=tonumber(a[5])or 1,birthY=tonumber(a[6])or 1910,stats={tonumber(a[7]),tonumber(a[8]),tonumber(a[9]),tonumber(a[10]),tonumber(a[11]),tonumber(a[12])},
home=tonumber(a[13])or 1,startCid=tonumber(a[14])or 1,start=tonumber(a[15])or 1,familyTier=tonumber(a[16])or 2,edu=tonumber(a[17])or 1,cash=tonumber(a[18])or 0,chronic=tonumber(a[19])or 0,housing=aP(a[20]),homeCid=tonumber(a[21])or 0,health=tonumber(a[22])or 90,energy=tonumber(a[23])or 90,satiety=tonumber(a[24])or 80,
mood=tonumber(a[25])or 70,stress=tonumber(a[26])or 0,happy=tonumber(a[27])or 70,illness=tonumber(a[28])or 0,rations=tonumber(a[29])or 0,meds=tonumber(a[30])or 0,bagType=tonumber(a[31])or 1,tent=tonumber(a[32])==1,alive=tonumber(a[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=dh,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local c0={}for f in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do c0[f]=true end
function t.extra()local F={}for f,K in pairs(c.person or{})do if not c0[f]and type(f)=='string'then F[f]=K end end
return F
end
function t.setExtra(a)if not c.person then return end
for f,K in pairs(a)do c.person[f]=K end
c.person.traits=c.person.traits or{}
end
c.Hero=t
p.reg('hero_health',t)
end
do
local c=p.V
local z,P,v,u,w=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local d,az=c.L,c.roll
local t=c.Hero
local N={}c.Face=N
N.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},12},{{false,'Proportions'},7},{{false,'Mark'},6},}local ag,as=1,nil
local al=true
local aY,aR=math.sin,math.cos
local function s(b,aj)
local q,F=#b/2,{}local function b2(k)if aj then k=v(1,P(q,k))else k=(k-1)%q+1 end;return b[k*2-1],b[k*2]end
local f=q>18 and 2 or q>12 and 3 or 4
for k=1,aj and q-1 or q do
local ct,cu=b2(k-1);local bE,bF=b2(k);local bH,bI=b2(k+1);local dl,dm=b2(k+2)for h=0,f-1 do
local a=h/f;local dW,dX=a*a,a*a*a
F[#F+1]=0.5*(2*bE+(bH-ct)*a+(2*ct-5*bE+4*bH-dl)*dW+(3*bE-ct-3*bH+dl)*dX)F[#F+1]=0.5*(2*bF+(bI-cu)*a+(2*cu-5*bF+4*bI-dm)*dW+(3*bF-cu-3*bI+dm)*dX)end
end
if aj then F[#F+1],F[#F+2]=b[q*2-1],b[q*2]else F[#F+1],F[#F+2]=F[1],F[2]end
return F
end
local function dN(a)if#a>=4 then as[#as+1]=a end end
local function M(h,U)for f=0,U or 1 do
local a={}for k=1,P(#h,120),2 do a[k]=u(h[k]*ag)+(f==1 and 1 or f==3 and-1 or 0);a[k+1]=u(h[k+1]*ag)+(f==2 and 1 or 0)end
dN(a)end
end
local function ac(ao,U)for B,b in ipairs(ao)do M(b,U)end end
local function a7(h,bK,b8,a0)local b4,ci=aR(a0 or 0),aY(a0 or 0)local b,aQ,bp={},1e9,-1e9
for k=1,#h,2 do local n,A=h[k]*ag,h[k+1]*ag;b[k],b[k+1]=n*b4+A*ci,A*b4-n*ci;aQ,bp=P(aQ,b[k+1]),v(bp,b[k+1])end
local aj={}local function F(e)if#e.p>(al and 2 or 4)or#e.p==4 and math.abs(e.p[3]-e.p[1])>2 then dN(e.p)end end
local function W(e,n,A)if a0 then n,A=u(n*b4-A*ci),u(n*ci+A*b4)end;e.p[#e.p+1]=n;e.p[#e.p+1]=A end
for A=z(aQ),z(bp),bK do
local K,aw=A+0.5,{}for k=1,#b-3,2 do local G,g=b[k+1],b[k+3];if(G<=K)~=(g<=K)then aw[#aw+1]=b[k]+(K-G)/(g-G)*(b[k+2]-b[k])end end
table.sort(aw)local bS={}for k=1,#aw-1,2 do
local l,G=u(aw[k]),u(aw[k+1])-1
if b8 then
local H={}for B,e in ipairs(b8)do for O=1,#e-3,2 do local S,q=e[O+1]*ag,e[O+3]*ag;if(S<=K)~=(q<=K)then H[#H+1]=u((e[O]+(K/ag-e[O+1])/(e[O+3]-e[O+1])*(e[O+2]-e[O]))*ag)end end end
table.sort(H)for B,n in ipairs(H)do if n>l and n<G then bS[#bS+1]={l,n-1};l=n+1 end end
end
if G>=l then bS[#bS+1]={l,G}end
end
local bw={}for B,L in ipairs(bS)do
local e
for f,Y in ipairs(aj)do if Y.a<=L[2]and Y.b>=L[1]then e=table.remove(aj,f);break end end
if e and#e.p>108 then local q=#e.p;local a={p={e.p[q-1],e.p[q]},a=e.a,b=e.b,x=e.x};F(e);e=a end
if not e then e={p={},x=L[1]};W(e,L[1],A)else
local a=w(e.x,v(e.a,L[1]),P(e.b,L[2]))if bK==1 then if a~=e.x then W(e,a,A-1)end;W(e,a,A);e.x=a end
end
local O,x=L[1],L[2];if(e.x-O)>(x-e.x)then O,x=x,O end
if bK>1 or O~=e.x then W(e,O,A)end;W(e,x,A)e.a,e.b,e.x=L[1],L[2],x;bw[#bw+1]=e
end
for B,Y in ipairs(aj)do F(Y)end
aj=bw
end
for B,Y in ipairs(aj)do F(Y)end
end
local function X(h,b8)a7(h,1,b8)end
local function bt(h,a0,bK)if al then a7(h,bK or 3,nil,a0 or 0.8)end end
local function ar(h,cI)local aQ,bp=1e9,-1e9
for k=2,#h,2 do aQ,bp=P(aQ,h[k]),v(bp,h[k])end
aQ=v(aQ,cI or aQ)for A=z(aQ*ag),z(bp*ag),3 do
local K,aw=(A+1.5)/ag,{}for k=1,#h-3,2 do local l,G,e,g=h[k],h[k+1],h[k+2],h[k+3];if(G<=K)~=(g<=K)then aw[#aw+1]=l+(K-G)/(g-G)*(e-l)end end
table.sort(aw)for k=1,#aw-1,2 do local l,G=u(aw[k]*ag),u(aw[k+1]*ag);if G>l then as[#as+1]={l,A,G-l,w=3}end end
end
end
local function Z(n,A,D,H)as[#as+1]={u(n*ag),u(A*ag),v(1,u(D*ag)),w=v(1,u(H*ag))}end
local function ff(H)local F,q={},#H;for k=1,q,2 do F[#F+1]=50+H[k];F[#F+1]=H[k+1]end;for k=q-1,1,-2 do if H[k]>0 then F[#F+1]=50-H[k];F[#F+1]=H[k+1]end end;return F end
local function ds(b)local Y={};for k=1,#b,2 do Y[k],Y[k+1]=100-b[k],b[k+1]end;return Y end
local function aC(n,A,C,q,fu)local b={};q=q or 12;for f=0,q do local l=f/q*6.2832;b[#b+1]=n+aR(l)*C;b[#b+1]=A+aY(l)*(fu or C)end;return b end
local function a2(n,A,C)X(aC(n,A,C,8))end
local en={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local b1={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local c5={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},b1,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,b1,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,b1,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,b1,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function N.parse(L)local a={}for q in tostring(L or''):gmatch('%d+')do a[#a+1]=tonumber(q)end
for f,b in ipairs(N.PARTS)do a[f]=v(1,P(b[2],a[f]or 1))end
return a
end
local c2={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local cr={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function N.random(fw,L,aH)local function C(f,q)return L and az(L,990+f,q)or c.rollHero(q)end
local x=fw==2
local function at(f,a)return a[C(f,#a)]end
local ab=x and at(1,{6,7,8,9,10,14,15,16,7,14})or at(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local eC=c2[aH]and C(13,4)>1 and c2[aH]or x and at(10,{1,4,3,6,4})or at(10,{1,2,3,5,6,2})local fB=cr[aH]and C(14,5)<=(aH==24 and 4 or 2)and not(x and cr[aH]==4)and cr[aH]or C(11,3)==1 and(x and at(12,{2,9,6,3,9})or at(12,{2,3,4,5,2,12}))or 1
return table.concat({x and at(2,{1,2,4,5,7,8})or C(2,8),ab,C(3,3),x and at(4,{1,2,4,4,6,5})or at(4,{1,2,3,5,6,1}),x and at(5,{2,5,1,4,2})or C(5,6),x and at(6,{1,2,5,1,4})or C(6,6),x and at(7,{1,2,3,3,4,6})or at(7,{1,2,4,5,1,6}),x and 1 or C(8,2)==1 and 1 or C(9,9),eC,fB,C(15,7),C(16,2)==1 and 1 or C(17,6)},'.')
end
local function ca(L)local q=7;for k=1,#(L or'')do q=(q*31+L:byte(k))%99991 end;return q end
function N.of(b)if not b.look then b.look=N.random(b.sex,ca(b.name))end
return b.look
end
local c4={}for q in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do c4[q]=true end
function N.full(ai,o)if ai:find(' ')then return ai end
local bZ=c.Family
if bZ and bZ.p and bZ.p.n:match('^%S+')==ai then return bZ.p.n end
if c.Social and o then for B,h in ipairs(c.Social.townPeople(o))do if h.name:match('^%S+')==ai then return h.name,h end end end
for B,e in ipairs(c.Know.contacts)do if e.name:match('^%S+')==ai then return e.name,e end end
return ai
end
function N.who(n,A,bn,Y,aW)local ai,h=N.full(Y.name,Y.cid)local a3,aH,T=Y.fem,Y.craftId or h and h.craftId,Y.age or h and h.age
if a3==nil then a3=c4[ai:match('^%S+')or'']or false end
local ch=Y.role or h and h.role
if not aH and ch then for f=1,c.Hero.craftCount()do if ch:find(c.Hero.craftName(f),1,true)then aH=f;break end end end
local H=ca(ai)N.draw(n,A,bn,Y.look or N.random(a3 and 2 or 1,H,aH),T or 24+H%38,aW)end
function N.kid(f)
if not f.look then
local H,l=ca(f.n)+(f.b or 0),N.parse(N.of(c.person))local h=c.Family and c.Family.p
local G=h and N.parse(N.random(h.f and 2 or 1,ca(h.n)))or N.parse(N.random(f.f and 2 or 1,H+5))local e=N.parse(N.random(f.f and 2 or 1,H))
for B,bf in ipairs({1,3,4,5,6,7,11})do e[bf]=az(H,60+bf,2)==1 and l[bf]or G[bf]end
e[8],e[10]=1,1
f.look=table.concat(e,'.')end
return f.look
end
local em={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}local function ex(x,T,aW)
local U=al and 1 or 0
local dR=(T>=58 and x[3]==1)and 3 or T>=66 and 3 or x[3]local bR=em[x[11]]if T<15 then bR={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local aD,J,fk,j=bR[1],bR[2],64+bR[3],75+bR[4]
local aa=en[x[1]]local D=aa[7]local an,G=x[10],x[8]local ab=c5[x[2]]or nil
if ab and ab[2]and(an==4 or an==5 or an==10 or an==11)and not ab[1]and not ab.two then ab=c5[2]end
local function ay(b,fy,a0)local aO={}for f,h in ipairs(fy or{})do aO[f]=s(h,true)end
if dR==1 then X(b,al and aO or nil)else ar(b);if dR==2 then if al then a7(b,2,aO,1.2)else a7(b,2,nil,1.2)end else for B,h in ipairs(aO)do M(h,0)end end;M(b,U)end
end
if ab and ab[1]then ay(s(ab[1]),ab[4])end
local bb=ab and ab[1]
if bb then ar({38,74,62,74,63,100,37,100,38,74})end
ac({s({39,78,38.5,90,34,96},true),s({61,78,61.5,90,66,96},true)},U)a7({40,80,60,80,61,92,54,94,40,87,40,80},al and 2 or 3)local e=x[9]local dd=s({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local aN={table.unpack(dd)};aN[#aN+1],aN[#aN+2]=0,113
if bb or e~=2 and e~=6 and e~=7 then ar(aN,not bb and 96)end
local fC={48,100,52,100,54,113,46,113,48,100}if e==1 then ac({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},U);a2(52.5,107,1);bt({70,96,95,102,100,113,76,113,70,96})
elseif e==2 then X(aN);ar({37,91,50,114,63,91,50,98,37,91});ac({{37,91,43,103,50,99,57,103,63,91}},0);X(fC);Z(24,103,8,1);Z(30,96,1,9);Z(69,96,1,9)elseif e==3 then ac({s({36,91,42,98,50,100,58,98,64,91},true),s({33,94,40,102,50,104,60,102,67,94},true)},U);for f=0,5 do local n=8+f*14;M({n,111,n+4,105,n+8,111,n+12,105},0)end
elseif e==4 then a7(aN,3,{s({34,93,41,106,50,110,59,106,66,93},true)},-0.6);ar(s({36,90,42,104,50,108,58,104,64,90,50,98}));M(s({35,92,41,105,50,109,59,105,65,92},true),U);for f=0,6 do local l=0.5+f*0.357;a2(50+aR(l)*12,91+aY(l)*9,1.3)end
elseif e==5 then a7(aN,2,nil,0.5);ar({37,91,50,114,63,91,50,98,37,91});ac({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},U)elseif e==6 then X(aN);X({37,84,63,84,65,97,35,97,37,84});Z(38,90,24,1);Z(38,94,24,1)
elseif e==7 then X(aN);ar({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do Z(49,103+f*4,2.4,2.4)end;for B,h in ipairs({8,78})do Z(h,100,14,1);Z(h,103,14,1)end;Z(34,97,1,8);Z(65,97,1,8)elseif e==8 then ac({{37,92,43,102,50,99,57,102,63,92}},U);X({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});Z(33,101,3,3);Z(64,101,3,3);Z(43,109,14,1)
else ac({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},U);bt({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);M(s({33,94,34,106,42,110,44,107},true),2);M(s({67,94,68,103,66,108},true),2);a2(66,109,2.4)end
M(dd,U)for B,h in ipairs({-1,1})do local O=s({50+h*(D-2),46,50+h*(D+3),43,50+h*(D+5.5),48,50+h*(D+3.5),56,50+h*(D-1),61});if bb then ar(O)end;M(O,U);if al then M(s({50+h*(D+3),47,50+h*(D+0.5),51,50+h*(D+2.5),55},true),0)end end
local dU=s(ff(aa));ar(dU,not bb and 74)local ck={50+aa[5]+0.5,aa[6],50+aa[7],aa[8],50+aa[9],aa[10],50+aa[11],aa[12],50+aa[13],aa[14],50+aa[13]-4,aa[14]-2,50+aa[11]-6,aa[12]-3,50+aa[9]-9,aa[10],50+aa[7]-5,aa[8]+3,50+aa[5]-3,aa[6]+2}
bt(s(ck),0.85);M(dU,U)local O=x[4]for B,h in ipairs({-1,1})do
local n=50+h*aD
local function aB(...)local a={...};for k=1,#a,2 do a[k]=n+h*a[k];a[k+1]=J+a[k+1]end;return a end
local H=O==2 and 4.2 or O==3 and 2 or O==5 and 2.6 or 3.3
local fG=O==6 and s(aB(-6.5,1.5,-2,-2.6,3,-H-0.4,7.5,-2.2),true)or O==5 and s(aB(-6.5,-0.6,-2,-H,3,-H+0.4,7,1.4),true)or s(aB(-6.5,0.8,-2.5,-H+0.3,2.5,-H,7,-0.2),true)
local fd=s(aB(-6.5,0.8,-2,H*0.75,3,H*0.7,7,O==6 and-2 or O==5 and 1.4 or-0.2),true)local dz=O==2 and 2.7 or 2.4
X(aC(n,J-(O==3 and 0.2 or 0.5),dz,10,P(dz,H-0.4)))if al then Z(n-1.3,J-1.9,1.1,1.1)end
M(fG,al and 2 or N.coarse and 0 or 1);if not N.coarse then M(fd,0)end
if al and O~=3 then M(s(aB(-5,-H-1.2,1,-H-2.6,7,-H+0.2),true),0)end
if O==4 then ac({aB(6.5,-0.4,10,-3),aB(4.5,-2.4,7.5,-5.6),aB(2,-3.2,3.6,-6.4)},0)end
if O==5 or T>=50 then M(s(aB(-5,H+1.8,1,H+3.6,6,H+1.4),true),0)end
if al then bt(aB(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),h>0 and 0.9 or 2.2,2)end
local C=x[5]local a=C==3 and 3.6 or C==5 and 1 or C==6 and 3 or 2.2
local l,S,bX=-9.5,-10.5,-7.5
if C==2 then l,S,bX=-8.5,-12.5,-8 elseif C==4 then l,S,bX=-11.5,-10.5,-6 elseif C==6 then l,S,bX=-7,-10,-10.5 elseif C==1 then l,S,bX=-9.5,-10,-9 end
X(s(aB(-8,l,0,S,8.5,bX,1,S+a,-7.5,l+a)))
end
local q=x[6]local aX=q==4 and 7 or q==5 and 5 or q==1 and 4.2 or 5.2
local V=fk+(q==2 and 2 or q==3 and 2.5 or q==1 and-1 or 0)local bE=q==3 and 4.5 or q==6 and 4.5 or 2.6
local fr=q==5 and s({52.5,V-8,53,V-5},true)or s({53.5,J-2,50+bE-(q==2 and 0.6 or 0),(J+V)/2-1,q==6 and 51 or 52.5,V-5,54,V-2},true)
M(fr,q==3 and U or 0)if q==5 then M(aC(50,V-2.5,4,12,3.6),0)end
M(s({50-aX,V-3,50-aX-0.6,V,50-aX+2,V+1.2,47.5,V+0.4,50,V+2,52.5,V+0.4,50+aX-2,V+1.2,50+aX+0.6,V,50+aX,V-3},true),0)X(aC(50-aX*0.52,V+0.4,1.5,8,0.9));X(aC(50+aX*0.52,V+0.4,1.5,8,0.9))
bt({53,J+4,56,V-6,50+aX+2,V-2,53.5,V-3,53,J+4},0.6,2)if al then ac({{49,V+4,48.6,j-4},{51,V+4,51.4,j-4}},0)end
local S=aW==1 and(x[7]==6 and 6 or 2)or aW==2 and 5 or x[7]local ao,C,aE=-1,-1,0
if S==2 or S==6 then ao,C,aE=-2.6,-2.6,1.2 elseif S==4 then ao,C=0.6,-3 elseif S==5 then ao,C,aE=2,2,-0.6 end
if S==6 then
local Y=s({39,j+ao,50,j-0.5,61,j+C,57,j+5,50,j+7,43,j+5});X(Y);Z(42.5,j+0.6,15,2)else
local cW=S==3 and 3.6 or 2
X(s({40,j+ao,46,j-cW,50,j-cW+1,54,j-cW,60,j+C,55,j+aE+0.7,50,j+aE+1,45,j+aE+0.7}))
M(s({39,j+ao,45,j+aE+0.6,50,j+aE+0.8,55,j+aE+0.6,61,j+C},true),U)M(s({43.5,j+aE+(S==3 and 4 or 3),50,j+aE+(S==3 and 6 or 4.6),56.5,j+aE+(S==3 and 4 or 3)},true),0)end
if al and G~=4 and G~=5 and G~=8 then bt({45,j+7,55,j+7,53,j+9.5,47,j+9.5,45,j+7},0,2)end
if S==2 and al then ac({s({37,j-5,35,j-2,36,j+1},true),s({63,j-5,65,j-2,64,j+1},true)},0)end
local ad=aa[16]-89
if G==5 or G==8 then
local g=G==8 and 14 or 0
local b=s({50-D+0.5,50,50-D,66,34,84+ad+g*0.5,42,94+ad+g,50,97+ad+g,58,94+ad+g,66,84+ad+g*0.5,50+D,66,50+D-0.5,50,50+D-5,62,61,j-6,50,j-5,39,j-6,50-D+5,62})
ay(b,{{30,70,37,84+ad,43,93+ad+g},{42,84,46,92+ad+g},{57,84,54,93+ad+g},{70,70,63,84+ad,58,92+ad+g}})local Y=aC(50,j+1.5,9.5,12,4.6);ar(Y);X(s({42,j+ao*0.4,50,j-1,58,j+C*0.4,50,j+1.6}));M(s({44,j+3.4,50,j+4.8,56,j+3.4},true),0)
elseif G==4 then ay(s({43,j+7,50,j+5.5,57,j+7,56,93+ad,50,99+ad,44,93+ad}),{{47,j+8,48,96+ad},{53,j+8,52,96+ad}})elseif G==6 then for f=0,33 do local l=0.2+f*0.083;local h=D-4-f%3*3;local n,A=50+aR(l)*h,66+aY(l)*(20+ad-f%2*5);if A>j+3 or n<38 or n>62 then M({n,A,n+0.4,A+1.6},0)end end
elseif G==7 or G==9 then for B,h in ipairs({false,true})do local b={50-D-0.5,42,50-D+4,42,50-D+6,64,50-D+8,72,50-D+2,70,50-D-0.5,42};ay(h and ds(b)or b)end end
if G==2 or G==5 or G==8 then ay(s({50,j-6.5,57,j-6,64,j-0.5,56,j-1.5,50,j-2.4,44,j-1.5,36,j-0.5,43,j-6}),{{43,j-2,47,j-5},{57,j-2,53,j-5}})
elseif G==3 or G==9 then ay(s({50,j-6,57,j-5.6,65,j-7,70,j-10,69,j-4,60,j-0.6,50,j-2.2,40,j-0.6,31,j-4,30,j-10,35,j-7,43,j-5.6}))end
if T>=40 then ac({s({42.5,V,37.5,j-4,37,j+1},true),s({57.5,V,62.5,j-4,63,j+1},true)},0)end
if T>=52 then ac({s({37,33,50,31.5,63,33},true),s({40,29,50,27.5,60,29},true)},0)end
if T>=60 then for B,h in ipairs({-1,1})do local n=50+h*(aD+8);ac({{n,J-1,n+h*4,J-4},{n,J+1,n+h*4.5,J+1},{n,J+3,n+h*4,J+5.5}},0)end;ac({s({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=x[12]if f==2 then for h=0,10 do local n=h%2==0 and 34+h*1.1 or 56+h*1.1;a2(n,V-5+h*7%5,0.45)end
elseif f==3 then a2(62,j-3,1.3)elseif f==4 then ac({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then ac({s({50,84+ad,49.4,86+ad,50,88+ad},true),s({35,71,33.6,74,35,77},true),s({65,71,66.4,74,65,77},true)},0)
elseif f==6 then M({47.5,J-9,48.6,J-5},0);M({52.5,J-9,51.4,J-5},0)end
if ab and ab[2]then
if ab[2]=='curls'then
local b={}for h=0,14 do local l=3.35+h*0.253;local g=h%2==0 and 38 or 32;b[#b+1]=50+aR(l)*g;b[#b+1]=42+aY(l)*(g+2)end
for h=7,0,-1 do local l=3.4+h*0.5;b[#b+1]=50+aR(l)*25;b[#b+1]=43+aY(l)*(h%2==0 and 17 or 22)end
local aO={};for h=0,6 do local l=3.6+h*0.4;local n,A=50+aR(l)*30,41+aY(l)*29;aO[#aO+1]={n-3,A+2,n-1,A-2,n+3,A-1,n+2,A+3}end
ay(s(b),aO)else
local b=s(ab[2]);ay(b,ab[3]);if ab.two then ay(ds(b))end
end
if ab.bun then ay(aC(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ab.crown then for h=0,8 do local l=3.5+h*0.348;ay(aC(50+aR(l)*31,36+aY(l)*31,5.6,10,4.4))end end
if ab.braid then for h=0,4 do ay(aC(81-h*0.6,62+h*9,6.4-h*0.5,10,5.4),{{78-h,60+h*9,83-h,65+h*9}})end;X({76,102,84,102,84,105,76,105,76,102})end
end
if an==2 then for B,h in ipairs({-1,1})do M(aC(50+h*aD,J,8.6,18),U);M({50+h*(aD+8.6),J-1,50+h*D,J-3},U)end;M(s({50-aD+8.4,J-1,50,J-3,50+aD-8.4,J-1},true),U)elseif an==3 then for B,h in ipairs({-1,1})do local n=50+h*aD;M({n-9,J-6,n+9,J-6,n+7.5,J+6,n-7.5,J+6,n-9,J-6},3);X({n-9.5,J-7,n+9.5,J-7,n+9,J-4.5,n-9,J-4.5,n-9.5,J-7});M({50+h*(aD+9),J-5,50+h*D,J-4},2)end;M({47,J-3.5,53,J-3.5},2)
elseif an==4 then local b=s({14,31,15,14,34,2,66,1,86,13,86,31,50,25});ar(b);a7(b,2,{s({24,24,34,10,52,6},true),s({60,23,68,12,76,12},true)},0.9);M(b,U);X(s({19,31,50,24,81,31,76,37,50,32,24,37}))elseif an==5 then X({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{s({32,12,36,3,44,1},true)});X(s({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));Z(25,17,50,1);Z(25,20.5,50,1)
elseif an==6 then
local b=s({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});ar(b);M(b,U);ac({s({26,30,38,16,58,10},true),s({18,60,20,78,34,92},true),s({82,60,80,78,66,92},true),s({46,94,40,104,36,108},true),s({54,94,60,104,66,108},true)},0)
for h=0,10 do local l=3+h*0.33;a2(50+aR(l)*34,46+aY(l)*36,1.6)end
elseif an==7 then ac({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif an==8 then X(aC(50-aD,J,8.6,14,7.6));ac({{50-aD-7,J-4,50-D,J-12},{50-aD+6,J-5,50+D-2,25}},2)
elseif an==9 then for B,h in ipairs({-1,1})do local n=50+h*(D+3.5);M({n,58,n,61},0);a2(n,64,2.6);if al then Z(n-1.2,62.6,1,1)end end
elseif an==10 then local b=s({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});ar(b);M(b,U);ac({s({36,18,34,4,30,-2},true),s({50,16,50,2},true),s({64,18,66,4,70,-2},true)},0);M(s({23,20,50,16,77,20},true),U)
elseif an==11 then X(s({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local b={20,20,50,15,80,20,80,28,50,23,20,28,20,20};ar(b);M(b,U);a2(50,10,3);Z(48.5,4,3,10);Z(46,7.5,8,2.4);X(s({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif an==12 then X(s({58,j+1,70,j+6,72,j+3,82,j+3,81,j+14,73,j+14,71,j+9,58,j+3.5}));Z(74,j+3.4,6,1);ac({s({77,j,80,j-6,76,j-12,80,j-18},true)},0)end
end
local b5,bP={},{}function N.draw(n,A,bn,dE,T,aW)
T=T or 30
local db=T<15 and 10 or T>=66 and 66 or T>=60 and 60 or T>=58 and 58 or T>=52 and 52 or T>=50 and 50 or T>=40 and 40 or 30
local bu=bn..':'..tostring(dE)..':'..db..':'..(aW or 0)local ao=b5[bu]if not ao then
ag,as,al=bn,{},bn>=0.7 and not N.coarse
ex(N.parse(dE),db,aW)ao={}for f,b in ipairs(as)do
local G={b.w or 0}for k=1,#b do G[k+1]=w(b[k]+40,0,255)end
ao[f]=string.char(table.unpack(G))end
as=nil
b5[bu]=ao;bP[#bP+1]=bu
if#bP>8 then b5[table.remove(bP,1)]=nil end
end
n,A=u(n),u(A)for B,b in ipairs(ao)do
local D=b:byte(1)if D>0 then local l,G,e=b:byte(2,4);c.cut(n+l-40,A+G-40,e-40,D)else
local a,Y={b:byte(2,-1)},A+c.oy-40
for k=1,#a,2 do a[k],a[k+1]=a[k]+n-40,a[k+1]+Y end
c.g:polyline(a)end
end
end
function N.forget()b5,bP={},{}end
function t.portrait(n,A,b,bn,aW)N.draw(n,A,bn,N.of(b),b.birthY and t.age(b)or b.age,aW)end
local function eP()local b=c.candidate or c.person
if not b then c.screen='start';return end
local x=N.parse(N.of(b))c.header(d(false,'Appearance'))
local d_=280
if c.frameOn then
d_=238
c.box(160,70,160,164);N.draw(175,84,1.3,b.look,b.age2 or t.age(b))else
c.box(144,66,192,206);N.draw(160,88,1.6,b.look,b.age2 or b.age)end
c.btn(8,84,128,60,d(false,'Random'),function()b.look=N.random(b.sex);c.dirty=true end)
c.btn(344,84,128,60,b.age2 and d(false,'Now')or d(false,'Grow old'),function()b.age2=not b.age2 and 70 or nil end)for f,g in ipairs(N.PARTS)do
local n,A=8+(f-1)%2*236,d_+z((f-1)/2)*72
local function a0(q)x[f]=(x[f]-1+q)%g[2]+1;b.look=table.concat(x,'.');c.dirty=true end
c.text(n,A,d(g[1][1],g[1][2]),228,16,true)c.btn(n,A+20,72,46,'‹',function()a0(-1)end)c.bold(n+74,A+33,x[f]..' / '..g[2],80,18,true)c.btn(n+156,A+20,72,46,'›',function()a0(1)end)end
if not c.frameOn then c.btn(8,724,464,64,d(false,'Done'),function()b.age2=nil;if c.candidate then c.screen='creator'else c.dirty=true;c.screen='hero'end end)end
end
p.reg('face',{screens={face=eP}})
end
