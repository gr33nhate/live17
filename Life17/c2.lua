return{function()
local f=L17
do
local b=f.V
local G,ek,L,m,y,I=f.math.fl,f.math.abs,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,a5,ao=b.L,b.Ltbl,b.roll
local j=b.World
local f7={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local f6={'School','University','Hospital','Police station','Bus station','Rail station','Rail depot','Freight terminal','Landmarks','Post office','Fire station','Museum','Factories','Airport','Power station','Water works','Sewage plant','Waste service','Shop','Office','Shopping mall','Maternity clinic','Nursing home'}
local f_={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local fZ={'Lev','Roman','Mark','Philip','Adam','Viktor','Yuri','Arthur','Pavel','Timur','Ilya','Anton','Michael','Daniel','Boris','Jan'}
local f1={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local f0={'Vetrov','Koval','Belov','Meyer','Lange','Severin','Rudin','Lind','Turov','Green','Kim','Stein','Nord','Berg','Sato','Kramer'}
local gd={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local gc={'Groceries','Bakery','Clothing','Hardware','Books','Electronics','Pharmacy','Outdoor gear','Auto parts','Second-hand'}
local f8={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local f3={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local eh={19,20,21,13}local ei={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local fV,fU={2,0,0.3,0.6,1,0,0,0,0,3,0.5,0},{5,1,2,2,1,1,1,1,1,3,2,1}local fS,fT={3,16,15,4,18},{3000,12000,26000,41000}local ej={__index=function(c,e)local z=ei[e];if z then return rawget(c,z)end end,__newindex=function(c,e,v)rawset(c,ei[e]or e,v)end,
}local eb={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local fK={__index=function(c,e)local z=eb[e];if z then return rawget(c,z)end end,__newindex=function(c,e,v)rawset(c,eb[e]or e,v)end,}local ed={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local db={}for a8,as in ipairs(ed)do db[as]=a8 end
local fM={__index=function(c,e)local z=db[e];if z then return rawget(c,z)end end,__newindex=function(c,e,v)rawset(c,db[e]or e,v)end,}local k={}function k.counts()local n={}
for z=1,#ed do n[z]=0 end
return setmetatable(n,fM)end
function k.addCounts(cT,dR)for z=1,32 do cT[z]=cT[z]+dR[z]end
end
function k.pickLocal(c,O,C)local u=c.cells[1]return ao(u,7000+O*37+(O*u)%853,C)end
b.pickLocal=k.pickLocal
function k.mayor(c,hQ)
if not hQ and c and c.id and b.Owner and b.Owner.vacant(c.id)>0 then return d(-23)end
if c and c.id and b.Politics and b.Politics.mayorCid==c.id and b.person then
return b.person.name
end
local W=(c.originId or c.id or 1)+(b.Power and c.id and b.Power.epoch(c.id)*37 or 0)
local D=(b.seed+W*5)%16+1
local T=(G((b.seed%256+W*5)/16)+W*3)%16+1
return a5(f_,fZ,D)..' '..a5(f1,f0,T)end
b.mayor=k.mayor
function k.placeName(e)if e==5 and b.year<1900 then return d(-24)end
if e==21 and b.year<1955 then return d(-25)end
return a5(f7,f6,e)or''end
function k.nuclear(c)local aa=j.Countries()return b.year>=1960 and not c.ghost and aa[c.country].developed and c.class>=3 and k.pickLocal(c,773,4)==1
end
function k.utility(...)return(f.F[3006]or f.cold(3006,function()return k,d,b,j end))(...)end
b.utility=k.utility
function k.amount(c,e)local aa=j.Countries()local eG=(c.startFall or b.year+1)-1
if(e==14 and eG<1910)or(e>=6 and e<=8 and eG<1830)then return 0 end
local ay=c.ghost and c.peak or c.basePop or c.pop
local N=aa[c.country].high or aa[c.country].inc or 90
if e==22 or e==23 then
if c.class==1 then return(e==23 and ay>=3000 and N>95 and ao(c.cells[1],412,5)==1)and 1 or 0 end
if ay<(e==22 and 12000 or 8000)and ao(c.cells[1],410+e,4)>1 then return 0 end
return I(1+G(ay*N/(e==22 and 9500000 or 6800000)),1,96)end
if e>=15 and e<=18 then return 1 end
if e==13 then return c.ghost and(c.was or 0)or c.now end
if e==14 then return c.air and 1 or 0 end
if e==6 then return c.station and 1 or 0 end
if e==7 then return(aa[c.country].developed and c.station and(c.class>=4 or aa[c.country].cap==c.id))and 1 or 0 end
if e==8 then return(c.station and c.now>1)and 1 or 0 end
if e==9 then return c.class==1 and(ao(c.cells[1],225,4)==1 and 1 or 0)or L(4,c.class-1)end
if c.class==1 then
if e==2 or e==12 then return 0 end
return(ao(c.cells[1],220+e,1000)<=N*fV[e]and ay>700)and 1 or 0
end
if e==5 then return m(1,G(c.class*N/215))end
if e==2 and(c.class<3 or(c.class==3 and N<85))then return 0 end
local a9=fU[e]or 1
return L(96,G((c.class-1)^2*N*a9/155+ao(c.cells[1],233+e,100)/100))end
function k.yearBuilt(c,e,W)local gU=e==14 and 1910 or e==5 and 1900 or(e>=6 and e<=8)and 1830 or(e==21 and 1955)or 0
local U
if c.ghost then U=m(c.founded or 1750,(c.startFall or 1950)-1-k.pickLocal(c,e*1000+W,62))
elseif e==13 then U=m(c.founded or 1800,b.tech(c.items[W]or 1),(b.base-66)+ao(c.cells[1],13501+W*9,64))elseif e>=19 then U=(b.base-67)+k.pickLocal(c,e*500+W,66)else U=(b.base-88)+k.pickLocal(c,e*1000+W,86)end
return m(gU,L(b.year,U))
end
b.yearBuilt=k.yearBuilt
function k.has(c,e)local B=c and(c.services and c.services[e]or c.business and c.business[e])return B~=nil and(B.open or 0)>0
end
function k.private(e)return e==13 or(e>=19 and e<=21)end
function k.shopProfile(c,W)if c.class==1 and W==1 then return 1,d(-35)end
local a8=W==1 and 1 or W==2 and 7 or k.pickLocal(c,W+2500,10)if a8==6 and b.year<f.cfg.techYears.mobile then
return 4,d(-36)end
if a8==9 and b.year<1920 then
return 4,(b.modernTown(c.id)and d(-37)or b.year>=1945 and d(-38)or d(-39))
end
return a8,a5(gd,gc,a8)..' №'..W
end
function k.staff(B,W)if not B or W>B.open or not B.filled then return 0,0 end
local function c5(v)return G(v/B.open)+(W<=v%B.open and 1 or 0)end
return c5(B.filled),c5(B.slots)end
b.staff=k.staff
function k.company(c,e,W)
local aa=j.Countries()local B=c.business and c.business[e]if not B then return 0,0,0,0,b.base,b.base,0,5 end
local bD=e*501+W
local cA=k.pickLocal(c,bD+660,5)+5
local bu=W>B.open and(c.empty or(b.base+1-k.pickLocal(c,bD+12,26)))or nil
local iq=k.yearBuilt(c,e,W)
local N=aa[c.country].inc or 80
local aD=bu and b.decay(cA,bu)or I(y(cA+N/35+k.pickLocal(c,bD+92,4)-5),1,10)local bb=bu and 0 or G(c.market*B.weight*(67+k.pickLocal(c,bD+10,44)+aD)/100)if f.mods.business and f.mods.business.getOwnedOverride then
local dH=f.mods.business.getOwnedOverride(c.id,e,W)if dH then
bb=dH.annualSales
aD=dH.condition
end
end
local dT=G(1.0*bb*aa[c.country].rate/100)local ii=G(bb*(4.0+k.pickLocal(c,bD+73,6))/100)local fH=bu and 0 or m(1,L(G(c.pop*0.05),G(bb/(30000+k.pickLocal(c,bD+5,30000)))))
if B.filled then fH=k.staff(B,W)end
return bb,dT,ii,aD,bu,iq,fH,cA
end
b.company=k.company
function k.commerce(c)local aa=j.Countries()local h=aa[c.country];local C=c.class
local ay=c.ghost and c.peak or c.pop
c.business={};c.tax=0.0;c.turnover=0.0;c.firms=0;c.privateCost=0
local d7=0
for H,e in ipairs(eh)do
local aN,N
if e==19 then aN=L(96,1+G(ay/1800)+k.pickLocal(c,91,C)-1);N=1
elseif e==20 then aN=C>=2 and L(54,1+G(ay/8500))or 0;N=3
elseif e==21 then aN=(C>=3 and b.year>=1910)and L(15,1+G(ay/110000))or 0;N=18
else aN=c.ghost and(c.was or 0)or m(c.now,c.before or 0);N=14 end
if aN>0 then
local gi=c.ghost and 0 or e==13 and c.now or m(e==19 and 1 or 0,aN-G(aN*m(0,100-h.inc)/260))c.business[e]=setmetatable({aN,gi,N,0.0,0.0,0,0},fK)d7=d7+N*aN
end
end
c.market=c.pop*(2630.0+h.inc*70+c.now*90+k.pickLocal(c,57,850))/m(1,d7)for H,e in ipairs(eh)do
local B=c.business[e]if B then
for W=1,B.open do
if W%16==0 then b.pause(4)end
local bb,dT,bG=k.company(c,e,W)B.tax=B.tax+dT;B.sales=B.sales+bb;c.privateCost=c.privateCost+bG
end
c.firms=c.firms+B.open;c.tax=c.tax+B.tax;c.turnover=c.turnover+B.sales
end
end
if f.mods.business and f.mods.business.getNewFirmsCityDelta then
local g0,g1=f.mods.business.getNewFirmsCityDelta(c.id,h.rate)c.turnover=c.turnover+g0
c.tax=c.tax+g1
end
end
b.commerce=k.commerce
function k.condition(c,e,W)if k.private(e)then
local H,H,H,u,bu,H,H,cA=k.company(c,e,W)return bu and(u==0 and 6 or 5)or u>=9 and 2 or u>=5 and 3 or 4,u,bu,cA
end
local B=c.services and c.services[e]
if not B or W>B.open then
local fo=c.empty or(b.base-10)local fj=b.decay(6,fo)return fj==0 and 6 or 5,fj,fo,6
end
local aD=B.health
if B.count>1 then
local ab=L(1,(b.year+1-k.yearBuilt(c,e,W))/20)aD=I(96+(aD-96)*ab+k.pickLocal(c,e*1000+W,17)-9,4,100)
end
local bK=I(y(aD/10),1,10)return(bK==10 and k.yearBuilt(c,e,W)>=b.year-7)and 1 or bK>=8 and 2 or bK>=5 and 3 or 4,bK
end
b.condition=k.condition
function k.resolve(c)local aa=j.Countries()local h=aa[c.country];local e5=c.pop;local ay=c.ghost and c.peak or e5
c.style=k.pickLocal(c,11,5)c.birth=(c.empty or b.base)-32-k.pickLocal(c,12,36)c.support=I(48+G((h.inc-85)/2)+k.pickLocal(c,14,55)-26-(c.origin and 20 or 0),1,99)c.tenure=(c.empty or b.base)-L(k.pickLocal(c,17,15),(c.empty or b.base)-c.birth-27)
local bs,dC,cM={},{},{}c.services=bs
local U=0
for e=1,23 do
local aN=k.private(e)and 0 or k.amount(c,e)if aN>0 then
local eW=f8[e]*(60+k.pickLocal(c,350+e,80))U=U+eW*aN
local g3=fS[c.style]local a1=(g3==e and 49 or 0)+k.pickLocal(c,520+e,37)-19
dC[e],cM[e]=eW,a1
bs[e]=setmetatable({aN,aN,77+k.pickLocal(c,83+e,22),0,0,0,0,0,0,0,0},ej)end
end
local ad=0.0
for e=1,23 do
local B=bs[e]if B then
B.unit=m(80,G(ay*(335+2.15*h.high)*dC[e]/m(1,U)+dC[e]*0.08))ad=ad+1.0*B.unit*B.count
end
end
c.need=c.ghost and 0 or ad
c.spend,c.repairs,c.closed,c.waterUse,c.powerUse,c.trash=0.0,0.0,0,0,0,0
if c.ghost then
for H,B in pairs(bs)do B.open=0;B.health=0;c.closed=c.closed+B.count end
c.cover,c.med,c.risk,c.doctors=0,0,0,0
return
end
c.cover=L(100,G(c.income*100.0/m(1,ad)))
for e=1,23 do
local B=bs[e]if B then
if c.cover<80 and cM[e]<5 and e~=13 and e~=6 and e~=14 then
local ak=I((80-c.cover-cM[e])/100,0,0.7)B.open=B.count-G(B.count*ak)end
c.closed=c.closed+B.count-B.open
local en=1.0*B.open*B.unit
local du=I(c.cover/100.0*(1+cM[e]/200.0),0.15,1.0)
local b7=G(en*du)local da=5.7+k.pickLocal(c,400+e,26)/10
B.health=I(B.health+6*(1.25*du-da*(1-du)),4,100)B.cost=b7;B.repair=m(0,b7-G(en*0.68))B.kw=G(B.unit/35)+2;B.m3=G(B.unit/145)+1;B.kg=G(B.unit/24)+5
c.spend=c.spend+b7;c.repairs=c.repairs+B.repair
c.powerUse=c.powerUse+B.kw*B.open;c.waterUse=c.waterUse+B.m3*B.open;c.trash=c.trash+B.kg*B.open
end
end
local function cc(e)local B=bs[e];if not B or B.count==0 then return 0 end
return y(B.health*B.open/B.count)
end
c.power=cc(15)c.water=y(cc(16)*(0.38+0.0062*c.power))c.sewer=y(cc(17)*(0.45+0.0055*c.power))c.waste=cc(18)local ie=bs[2]and cc(2)or(c.class==1 and 24 or 40)c.med=y(cc(3)*(0.4+0.006*ie)*(0.6+0.004*c.power))
c.doctors=G(c.med*(bs[3]and bs[3].count or 0)*0.54)c.risk=I(y(100-(c.water*0.26+c.sewer*0.21+c.waste*0.2+c.med*0.26+c.power*0.07)),1,99)c.cases=G(e5*c.risk/1900)end
b.resolve=k.resolve
function k.setOpen(c,e,C)if c.open0~=c.services then c.open0,c.openN=c.services,{}end
if c.openN[e]==nil then c.openN[e]=c.services[e].open end
c.services[e].open=C
end
function k.newService(c,e)if not c.services[e]then
c.services[e]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},ej)c.services[e].built=1
end
return c.services[e]end
function b.modernTown(g)
local c=j.Cities()[g or 0]if not c or c.ghost then return false end
local cr=(j.Countries()[c.country]or{}).inc or 80
local dv=c.class>=3 and 1925 or c.class==2 and 1938 or 1968
return b.year>=dv+(cr<50 and 22 or cr<75 and 8 or 0)end
function k.census(c)if c.openN and c.open0==c.services then for e,C in pairs(c.openN)do c.services[e].open=C end;c.openN={}end
local aa=j.Countries()local n=k.counts();c.d=n
if c.ghost then return end
local h=aa[c.country];local a=c.pop
local function bN(D,T)return k.pickLocal(c,3020+D,T)end
local c2=(c.gradeCount or 0)>0 and(c.gradeSum/c.gradeCount)or 6
local c0=I(0.52*h.inc+0.27*c.cover+1.6*c2+1.2*c.now+bN(2,15)-20,5,100)
n.pop=a;n.towns=1
n.kids=c.children or y(a*(140+bN(3,82)+c0*0.41)/1000)n.old=c.seniors or y(a*(105+bN(4,85)+(c.class==1 and 45 or 0)+0.23*(100-c0))/1000)n.adults=m(1,a-n.kids-n.old)n.outside=y(n.adults*(0.10+bN(5,8)/100))local cX=m(1,n.adults-n.outside)
local cS=0
for e=1,23 do
local B=c.services[e]or c.business[e]if B then
if k.private(e)then
B.slots=B.open==0 and 0 or m(B.open,y(B.sales/(e==13 and 21500 or e==19 and 55000 or 31000)))else
B.slots=B.open==0 and 0 or m(B.open,y(B.open*f3[e]*(0.42+0.58*B.health/100)*L(1,(c.basePop or a)/3500)))
end
cS=cS+B.slots
end
end
local h6=y(cX*(0.62+0.003*c0))local hi=m(0,h6-cS)n.jobs=cS+hi
if f.mods.business and f.mods.business.getNewFirmsJobs then
n.jobs=n.jobs+f.mods.business.getNewFirmsJobs(c.id)end
n.work=L(n.jobs,cX)
n.seek=m(0,cX-n.work)local dQ,ds=0,0
for e=1,23 do
local B=c.services[e]or c.business[e]if B then
dQ=dQ+B.slots
local fA=y(1.0*dQ*n.work/m(1,n.jobs))B.filled=fA-ds;ds=fA
if k.private(e)then n.private=n.private+B.filled else n.public=n.public+B.filled end
end
end
n.own=m(0,n.work-ds)local cC=n.seek/m(1,cX)local b4=I(c0-35*cC,0,100)n.poor=y(a*I(0.52-0.0045*b4+cC*0.42,0.04,0.82))n.rich=L(a-n.poor,y(a*(0.015+0.00155*b4)))n.middle=m(0,a-n.rich-n.poor)
n.pay=1.0*n.work*y(205+b4*19+bN(10,160))n.road=I(y(c2),1,10)n.clean=I(y(1+9*(0.28*c.water+0.33*c.sewer+0.39*c.waste)/100-L(3,(c.now or 0)*0.9)-(b4<40 and 1.5 or 0)-bN(21,4)*0.8),1,10)local c_=c.services[4]local hO=(c_ and c_.open>0)and((c_.health/100)*L(1,c_.filled*400/m(1,a)))or 0
n.safe=I(y(3.4+3*hO+b4*0.032-4.8*cC+bN(11,17)*0.1-0.9),1,10)n.crimes=G(a*(11-n.safe)*0.003)n.doctors=c.doctors
n.care=I(y(1+5.1*c.med/100+1.4*L(1,n.doctors*900/m(1,a))+0.08*c2),1,10)f.emit('city_mod',c,n)n.safeSum,n.careSum,n.cleanSum,n.roadsSum=n.safe*a,n.care*a,n.clean*a,c2*a
n.births=G(n.adults*(8+b4*0.1+n.care*0.4)/1000)n.deaths=L(a-1,G(a*(4+(10-n.care)*0.8+(10-n.clean)*0.4)/1000))end
b.census=k.census
function k.meanWeeklyWage(c)if not c or c.ghost or not c.d or c.d.work<=0 then return nil end
return I(y((c.d.pay/c.d.work)/34),22,68)
end
function k.econState(c)if not c or c.ghost or not c.d then
return{id='ghost',tag=d(-40),mult=0,ratio=0,desc=d(-41)}end
local ib=m(1,(c.d.work or 0)+(c.d.seek or 0))
local cC=(c.d.seek or 0)/ib
local h4=22+(c.cover or 72)*0.22+(1.0-cC)*16+L(10,(c.now or 0)*3)+((c.class or 1)>=3 and 4 or 0)local gE=(((b.seed or 1)+(c.id or 1)*37+G((b.year or 1932)/2)*13)%41)-20
local aD=y(h4+gE+(c.econMod or 0))if aD>=66 then
return{id='boom',tag=d(-42),mult=1.18,ratio=1.0,desc=d(-43)}elseif aD>=51 then
return{id='stable',tag=d(-44),mult=1.00,ratio=0.80,
desc=d(-45)}elseif aD>=39 then
return{id='stagnant',tag=d(-46),mult=0.88,ratio=0.45,desc=d(-47)}
else
return{id='decline',tag=d(-48),mult=0.75,ratio=0.22,desc=d(-49)}
end
end
local fY,f5,ga={0.72,0.9,1.1,1.35,1.7},{0.92,0.96,1.1,1.24,1.4},{0.75,0.9,1.15,1.4,1.75}local f2={boom=1.1,stable=1,stagnant=0.95,decline=0.88}function k.living(c)if not c or c.ghost or not c.d then return 1 end
return(fY[c.class or 1]or 1.7)*(f2[k.econState(c).id]or 1)*(0.95+((c.id or 1)*29+(b.seed or 1))%11/100)
end
function k.payLevel(c)return f5[c and c.class or 1]or 1.4 end
function k.here()return k.living(j.city(b.hero))end
function k.at(C)return m(1,y(C*k.here()))end
function k.monthlyRoomRent(c)local N=k.meanWeeklyWage(c)if not N then return nil end
local hx=N*52/12
return m(14,y(hx*f.cfg.rentShareOfWage*(ga[c.class or 1]or 1.75)))end
function k.economy()local aq,aa,dM=j.Cities(),j.Countries(),j.Roads()for H,c in ipairs(aq)do
if not c.basePop then c.basePop=c.pop end
c.pop=c.live or c.basePop
end
b.stage(7)for C,h in ipairs(aa)do
h.central=(b.seed+C)%2==0;h.rate=7+ao(C,917,4);h.share=14+ao(C,918,12)h.tax,h.turnover,h.income,h.need,h.spend,h.repairs,h.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local cD=0.0
for H,Q in ipairs(h.ids)do
b.pause(2)local c=aq[Q]c.ruin=c.empty and(b.year>=c.empty+20)or false
k.commerce(c)h.tax=h.tax+c.tax;h.turnover=h.turnover+c.turnover
c.claim=c.ghost and 0 or(c.pop*(135.0-L(40,c.class*6))+12000)cD=cD+c.claim
end
local aT=G(h.tax*(100.0-h.share)/100)
local cQ,b7=0.0,0.0
for H,Q in ipairs(h.ids)do
local c=aq[Q]c.sent=h.central and c.tax or G(1.0*c.tax*h.share/100)if h.central and cD>0 then
cQ=cQ+c.claim
local fx=cQ==cD and aT or G(aT*(cQ/cD))c.grant=fx-b7;b7=fx
else c.grant=0 end
c.income=c.tax-c.sent+c.grant
h.income=h.income+c.income
end
h.reserve=h.tax-h.income
h.roadNeed,h.roadPaid=0,0
end
for Q,D in ipairs(dM)do
local h=j.country(D[1]);local p=b.quality(Q)local w,E=j.xy(D[1]);local W,v=j.xy(D[2])D.annual=p>=5 and 0 or(1+ek(w-W)+ek(E-v))*fT[D[3]or 2]
h.roadNeed=(h.roadNeed or 0)+D.annual
end
for H,D in ipairs(dM)do
local h=j.country(D[1])D.paid=G(D.annual*L(1,G((h.reserve or 0)*0.6)/m(1,h.roadNeed or 1)))h.roadPaid=(h.roadPaid or 0)+D.paid
end
for H,c in ipairs(aq)do
b.pause(3);k.resolve(c)local h=aa[c.country]
h.need=h.need+c.need;h.spend=h.spend+c.spend;h.repairs=h.repairs+c.repairs;h.closed=h.closed+c.closed
c.gradeCount,c.gradeSum=0,0
end
b.stage(8)for Q,D in ipairs(dM)do
local W,v=j.city(D[1]),j.city(D[2])local bK=b.roadGrade(Q)if W then W.gradeCount=W.gradeCount+1;W.gradeSum=W.gradeSum+bK end
if v and v~=W then v.gradeCount=v.gradeCount+1;v.gradeSum=v.gradeSum+bK end
end
b.world=k.counts()for H,h in ipairs(aa)do h.d=k.counts()end
for H,c in ipairs(aq)do
b.pause(2)k.census(c)k.addCounts(aa[c.country].d,c.d)end
for H,h in ipairs(aa)do h.pop=h.d.pop;k.addCounts(b.world,h.d)end
end
function k.refresh()if b.quiet then return end
local aq,aa=j.Cities(),j.Countries()b.world=k.counts()for H,h in ipairs(aa)do h.d=k.counts()end
for H,c in ipairs(aq)do
b.pause(1)k.census(c)k.addCounts(aa[c.country].d,c.d)
end
for H,h in ipairs(aa)do h.pop=h.d.pop;k.addCounts(b.world,h.d)end
end
function k.yearEnd()local aq=j.Cities()for H,c in ipairs(aq)do
if not c.ghost and c.d then
c.live=m(10,c.d.pop+c.d.births-c.d.deaths)c.pop=c.live
for Y,gt in ipairs(c.cells)do j.setP(gt,G(c.pop/#c.cells)+(Y<=c.pop%#c.cells and 1 or 0))end
if b.year>=j.airYear()and c.futureAir then c.air=true;c.futureAir=nil end
end
end
j.upgradeRoadsYearly()k.economy()end
b.Civic=k
f.reg('civic',{economy=k.economy,year_end=k.yearEnd})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aM=b.L,b.esc,b.unesc
local j=b.World
local F={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function fk(fw)
if not fw then return''end
local M={}for e,K in pairs(fw)do
M[#M+1]=table.concat({aH(e),aH(tostring(K.val or'')),K.obsDay or 0,K.gotDay or 0,aH(K.src or''),K.conf or 1,aH(tostring(K.oldVal or'')),K.oldDay or 0},'~')end
return table.concat(M,'\n')end
local function gH(U)
local M={}if not U or U==''then return M end
for hq in U:gmatch('[^\n]+')do
local a={}for a3 in(hq..'~'):gmatch('([^~]*)~')do a[#a+1]=a3 end
if a[1]and a[1]~=''then
M[aM(a[1])]={val=aM(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=aM(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and aM(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return M
end
function F.ensureCity(g)if not g or g<=0 then return nil end
if F.activeCid==g and F.facts[g]then return F.facts[g]end
if F.activeCid and F.facts[F.activeCid]and b.Store then
b.Store.writeCityNotes(F.activeCid,fk(F.facts[F.activeCid]))F.facts[F.activeCid]=nil
end
F.activeCid=g
local U=b.Store and b.Store.readCityNotes(g)or nil
F.facts[g]=gH(U)return F.facts[g]end
function F.record(g,c6,d4,dR,gy,cu)local bY=F.ensureCity(g)if not bY then return end
local au=bY[c6]local ex=gy and 2 or 1
local e1=b.elapsed or 0
cu=cu or e1
if au then
if au.conf==2 and ex<2 and cu<=au.obsDay then
au.oldVal=tostring(d4);au.oldDay=cu
return
end
if tostring(au.val)~=tostring(d4)then
au.oldVal=au.val;au.oldDay=au.obsDay
end
end
bY[c6]={val=tostring(d4),obsDay=cu,gotDay=e1,
src=dR or d(-50),conf=ex,oldVal=au and au.oldVal or nil,oldDay=au and au.oldDay or 0,}b.dirty=true
end
function F.get(g,c6)local bY=F.ensureCity(g)return bY and bY[c6]or nil
end
function F.isStale(eH,eU)if not eH then return true end
local ab=(b.elapsed or 0)-(eH.obsDay or 0)local hp=eU=='vacancy'and f.cfg.vacancyFreshDays or eU=='price'and f.cfg.priceFreshDays or 30
return ab>hp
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
local dx,hg=j.xy(b.hero);local cl,cm=j.xy(c.cells[1])
if(math.abs(dx-cl)+math.abs(hg-cm))<=20 then return 1 end
end
return 0
end
function F.approxPop(c,az)if not c or c.ghost then return d(-51)end
local a=c.pop or 0
if(az or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..d(-52)end
if a>=1000 then
local e=y(a/100)/10
local O=(e==G(e))and tostring(G(e))or string.format('%.1f',e)return O..d(-53)end
return a..d(-54)elseif az==1 then
if a>=1000000 then return'~'..y(a/1000000)..d(-52)elseif a>=90000 then return'~'..(y(a/10000)*10)..d(-53)
elseif a>=10000 then return'~'..(y(a/5000)*5)..d(-53)elseif a>=1500 then return'~'..m(2,y(a/1000))..d(-53)else return d(-55)end
end
return a>=15000 and d(-56)or d(-57)end
function F.publicSummary(g)
local c=g and j.Cities()[g]if not c then return nil end
local k=b.Civic
local az=F.level(g)local cw=F.approxPop(c,az)local aX=k and k.econState and k.econState(c)or{id='stable',tag=d(-58),desc=''}local eV=c.ghost and d(-59)or c.class==1 and d(-60)or d(-61)
local g9=c.ghost and d(-59)or c.class==1 and d(-60)or c.class>=3 and d(-62)or d(-63)if c.ghost then
return{lvl=az,popStr=cw,econTag=aX.tag,mapSub=eV..' · '..cw,lines={d(-64),
d(-65),}}end
local eP=c.services and c.services[3]and c.services[3].open>0
local eS=c.services and c.services[2]and c.services[2].open>0
local eO=(c.class or 1)>=2
local hd=c.services and c.services[1]and c.services[1].open>0
local bt={}if eP then bt[#bt+1]=d(-66)end
if eS then bt[#bt+1]=d(-67)elseif eO then bt[#bt+1]=d(-68)end
if c.station then bt[#bt+1]=d(-69)end
local c8=k and k.meanWeeklyWage and k.meanWeeklyWage(c)or 28
local gj=y(c8*(aX.mult or 1.0))local hr=g9..' ('..cw..d(-70)..(aX.desc or'')..(az>=1 and(d(-71)..gj..d(-72))or'')local gK=eP and d(-73)
or(c.services and c.services[3])and d(-74)or d(-75)
local gX=eS and d(-76)or eO and d(-77)
or hd and d(-78)or d(-79)local hh=(c.now or 0)>0 and(d(-80)..j.product(c,1)..((c.now or 0)>1 and(', '..j.product(c,2))or''))
or d(-81)local d1=c.air and d(-82)or c.station and d(-83)or d(-84)
if b.Prison and b.Prison.has(g)then d1=d1..d(-85)end
return{lvl=az,popStr=cw,econTag=aX.tag,badge=table.concat(bt,' · '),mapSub=eV..' · '..cw..' · '..aX.tag,lines={hr,gK,gX,hh..d1},
}end
function F.verbalThemes(...)return(f.F[3007]or f.cold(3007,function()return d,y end))(...)end
function F.addContact(as,c3,g,fy)for H,h in ipairs(F.contacts)do
if h.name==as and h.cid==g then
h.trust=I((h.trust or 50)+(fy or 0),0,100)b.dirty=true
return h
end
end
local aU={id=#F.contacts+1,name=as,role=c3,cid=g,trust=I(14+(fy or 0),0,100)}
F.contacts[#F.contacts+1]=aU
b.dirty=true
return aU
end
function F.cityScale(...)return(f.F[3008]or f.cold(3008,function()return d,b,j,I,L,y end))(...)end
function F.visitedCityIds()local M={}for g in pairs(F.visited)do M[#M+1]=g end
return M
end
function F.pack()if F.activeCid and F.facts[F.activeCid]and b.Store then
b.Store.writeCityNotes(F.activeCid,fk(F.facts[F.activeCid]))end
local d5={}for g,n in pairs(F.visited)do
d5[#d5+1]=g..':'..n..':'..(F.seenDay[g]or n)end
local dn={}for H,h in ipairs(F.contacts)do
dn[#dn+1]=table.concat({aH(h.name),aH(h.role),h.cid,h.trust},':')
end
return table.concat(d5,',')..'|'..table.concat(dn,';')end
function F.unpack(U)F.visited,F.seenDay,F.facts,F.contacts,F.activeCid={},{},{},{},nil
if not U or U==''then return end
local il,gz=U:match('^([^|]*)|(.*)$')for dz in(il or''):gmatch('[^,]+')do
local g,g4,dP=dz:match('^(%d+):(%d+):(%d+)$')if g then g=tonumber(g);F.visited[g]=tonumber(g4);F.seenDay[g]=tonumber(dP)end
end
for dz in(gz or''):gmatch('[^;]+')do
local bz,hS,g,cB=dz:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if bz then
F.contacts[#F.contacts+1]={id=#F.contacts+1,name=aM(bz),role=aM(hS),cid=tonumber(g),trust=tonumber(cB)}end
end
end
b.Know=F
f.reg('knowledge',F)
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,a5=b.L,b.Ltbl
local j,k,F=b.World,b.Civic,b.Know
local cI={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cH={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local dd={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local dc={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local df={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local gh={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local S={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function S.friendTier(bE)bE=bE or 10
if bE>=80 then return d(-195)
elseif bE>=55 then return d(-196)elseif bE>=30 then return d(-197)elseif bE>=12 then return d(-198)else return d(-199)end
end
function S.findTrust(g,as)for H,h in ipairs(F.contacts)do
if h.cid==g and h.name==as then return h.trust or 15 end
end
return 10
end
function S.bond(b6,C)local h=F.addContact(b6.name,b6.role,b6.cid,0)local b3=b6.cid..':'..b6.name
local eM=S.talkDay[b3]~=(b.elapsed or 0)local e7=h.trust or 14
if eM then
S.talkDay[b3]=b.elapsed or 0
h.trust=I(e7+(b.Story and b.Story.trustGain(b.person,C)or C),0,100)end
if e7<55 and h.trust>=55 then
b.log(d(-200),d(-201)..b6.name..'.')end
return h,eM
end
function S.townPeople(g)
local c=j.Cities()[g]if not c or c.ghost then return{}end
local r,t=b.Hero,b.Jobs
local dp=b.Under and b.Under.deadNpcs or{}local aR={}for aZ=1,5 do
local bC,bl,bw,fB=g*61+aZ*17,nil,nil,nil
for H=0,4 do
bw=(bC%2==0)local bx=bw and a5(cH,dc,(bC%#cH)+1)
or a5(cI,dd,(bC%#cI)+1)local ft=k.mayor({originId=g*13+aZ*7}):match('%S+$')or''bl=bx..' '..ft
if bw then
local e2;for H,h in ipairs(F.contacts)do if h.name==bl then e2=true end end
if not e2 and not dp[bl]then bl=bx..' '..b.Family.surname(ft,true)end
end
if not dp[bl]then break end
if b.Owner and b.Owner.gone(bl)>0 then fB=true;break end
bC=bC+1009
end
if not fB and not dp[bl]then
local ab=20+(bC*3)%42
local b8,b9,aG
if aZ<=2 and t and t.current and t.current.cid==g then
aG=t.current.craftId or 3
b8=d(-202)b9=(aZ==1 and d(-203)or d(-204))..r.craftName(aG)elseif aZ==1 then
aG=1
b8=d(-205)b9=r.craftName(aG)
elseif aZ==2 then
aG=(c.now>0 and t and t.craftForCityPlant and t.craftForCityPlant(c))or 4
b8=d(-206)b9=r.craftName(aG)elseif aZ==3 or aZ==4 then
aG=aZ==3 and 9 or((g+aZ)%8+1)b8=d(-207)
b9=aZ==3 and d(-208)or(d(-209)..r.craftName(aG))else
aG=12
b8=d(-210)b9=(c.services and c.services[3]and c.services[3].open>0)and d(-211)or d(-212)
end
local id=a5(df,gh,(bC%#df)+1)local bE=S.findTrust(g,bl)aR[#aR+1]={slot=aZ,cid=g,name=bl,age=ab,place=b8,role=b9,craftId=aG,trait=id,tr=(bC%#df)+1,trust=bE,fem=bw,
}end
end
return aR
end
function S.tryTriggerFriendRequest(q,cU)if S.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local bM=b.elapsed or 0
if not cU and(bM-(S.lastReqDay or-40))<28 then return false end
local ez=j.S(b.hero)local cj={}for a8,h in ipairs(F.contacts)do
local ho=S.friendReqDay[h.name]or-99
if(h.trust or 0)>=32 and h.cid==ez and(cU or(bM-ho)>=56)then
cj[#cj+1]={idx=a8,c=h}end
end
if#cj==0 then return false end
if not cU and b.rollHero(100)>22 then return false end
local bq=cj[b.rollHero(#cj)]local h=bq.c
local a=b.person
local hk=b.Politics and b.Politics.mayorCid==ez
local cV=b.Jobs and b.Jobs.current~=nil
local aT={1,2,3,4}if cV then aT[#aT+1]=5 end
if hk or(a and a.hasRec)then aT[#aT+1]=6 end
local bf=aT[b.rollHero(#aT)]if bf==S.lastReqTpl and#aT>1 then
bf=aT[1]==bf and aT[2]or aT[1]end
S.lastReqTpl=bf
S.lastReqDay=bM
S.friendReqDay[h.name]=bM
local gF=(cV and m(6,y(b.Jobs.current.weeklyPay/5)))or 10
local gk=bf==1 and(24+b.rollHero(5)*6)or bf==2 and 30
or bf==3 and 10
or bf==4 and 8
or bf==5 and gF
or 16
S.pendingReq={idx=bq.idx,name=h.name,role=h.role,cid=h.cid,
tpl=bf,amt=gk,}if not cU and b.Habit and b.Habit.settleFriend()then return false end
if q then
q.stopReason=d('03L'..h.name..'03M','03N'..h.name..'03O')end
b.screen='friend_req'return true
end
local d9={{'03P','03P'},{'03Q','03Q'},{'03R','03R'},{'03S','03S'},{'03T','03T'}}S.ASKS=d9
local function eB(...)return(f.F[3009]or f.cold(3009,function()return d9,f,F,d,S,b,I,m,y end))(...)end
function S.settle(z)return eB(z)end
b.Social=S
f.reg('social',{townPeople=S.townPeople,tryTriggerFriendRequest=S.tryTriggerFriendRequest,day_step=function(a,q)
for z=#S.owedReturns,1,-1 do
local aL=S.owedReturns[z]if(b.elapsed or 0)>=aL.dueDay then
a.cash=a.cash+aL.amt
if aL.fullAmt and aL.amt<aL.fullAmt then
b.log(d(-200),d(aL.name..'04g'..aL.amt..' из $'..aL.fullAmt..'04h',aL.name..'04i'..aL.amt..' of $'..aL.fullAmt..'.'))
else
b.log(d(-200),d(aL.name..'04j'..aL.amt..'04k',aL.name..'04l'..aL.amt..'!'))end
table.remove(S.owedReturns,z)end
end
end,week_end=function(a,q)local aO=b.elapsed or 0
for H,h in ipairs(F.contacts)do
local hn=S.talkDay[h.cid..':'..h.name]or-99
if(h.trust or 0)>15 and aO-hn>14 then h.trust=h.trust-1 end
end
for e,n in pairs(S.talkDay)do if aO-n>60 then S.talkDay[e]=nil end end
S.tryTriggerFriendRequest(q)end,extra=function()return{ow=S.owedReturns,pr=S.pendingReq,ld=S.lastReqDay,lt=S.lastReqTpl,fd=S.friendReqDay,hd=S.helpedDay,td=S.talkDay}
end,setExtra=function(w)S.owedReturns,S.pendingReq=w.ow or{},w.pr
S.lastReqDay,S.lastReqTpl=w.ld or-40,w.lt or 0
S.friendReqDay,S.helpedDay,S.talkDay=w.fd or{},w.hd or{},w.td or{}S.selectedNpc,S.lastLine=nil,nil
end,screens={friend_req=eB},})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,a5,aH,aM=b.L,b.Ltbl,b.esc,b.unesc
local j=b.World
local cI={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local dd={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local cH={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local dc={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local fX={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fW={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local gf={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local ge={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local fR={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fQ={'Healthy','Mild illness','Severe illness','Critical condition'}
local r={}function r.statNames()return b.ru and gf or ge end
function r.illName(hu)return a5(fR,fQ,(hu or 0)+1)end
function r.rollName(a)local bx=a.sex==1 and(b.ru and cI or dd)or(b.ru and cH or dc)local eX=b.ru and fX or fW
local e=b.rollHero(#eX)a.name=bx[b.rollHero(#bx)]..' '..eX[e]..(b.ru and a.sex==2 and(e==3 or e==4 or e>=7)and'а'or'')end
r.POINTS,r.TOP=24,7
function r.reroll()b.hr=1+((b.hr or 19)+G(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),
age=17+L(b.rollHero(40),b.rollHero(40)),stats={2,2,2,2,2,2},custom=false,}r.rollName(a)for H=1,r.POINTS-12 do
local e=b.rollHero(6)while a.stats[e]>=r.TOP do e=e%6+1 end
a.stats[e]=a.stats[e]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function r.freePoints(a)local O=a.stats
return r.POINTS-(O[1]+O[2]+O[3]+O[4]+O[5]+O[6])end
function r.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function r.age(a)if not a then return 22 end
local ci=a.birthY or r.birthYear(a)
local eA=b.current()return b.year-ci-((eA<(a.m or 7)or(eA==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)end
function r.spawn(bj)local aq=j.Cities()local bm={}for Q,c in ipairs(aq)do
if not c.ghost and c.pop>0 and(not c.roadNet or c.roadNet==j.mainNet)then bm[#bm+1]=Q end
end
local a=bj or b.person or r.reroll()a.stats=a.stats or{4,4,4,4,4,4}a.m=a.m or b.rollHero(12)a.day=a.day or b.rollHero(28)a.birthY=r.birthYear(a)local by=bm[b.rollHero(#bm)]for H=1,12 do
local fz=bm[b.rollHero(#bm)]if(aq[fz].founded or 1500)<=a.birthY then by=fz;break end
end
a.home=by
local be=b.rollHero(3)==1 and bm[b.rollHero(#bm)]or by
local bW=f.mods.story
if bW and bW.pickTown then
local c9,hz=bW.pickTown(bm)if c9 then be=c9;if hz then by=c9;a.home=c9 end end
end
a.startCid=be
a.start=aq[be].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cq=aq[by]local eJ=b.rollHero(100)a.familyTier=eJ<=20 and 3 or eJ<=68 and 2 or 1
local he=cq.services and cq.services[1]and cq.services[1].open>0
a.edu=1
if he and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cq.services[2]and cq.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=be==by and'relatives'or'none'a.homeCid=be==by and by or 0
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
a.weeksExp,a.hasRec,a.rentDebt,a.traits=0,false,0,{}
b.person=a
b.logbook={}if b.log then
b.log('',d(a.name..'04m'..j.title(aq[be])..'.',a.name..'04n'..j.title(aq[be])..'.'))end
if b.Know then b.Know.onArrive(be)end
if b.Store then b.Store.swapActiveTown(be)end
if bW and bW.begin then bW.begin(a,be)end
if b.Family then b.Family.begin(a)end
return a
end
local fI={[0]=0,8,18,40,65}local fJ={[0]=0.0,0.4,0.8,1.6,2.6}function r.maxVolume(a)local H,er=0,0
if f.mods.transit and f.mods.transit.cargoBonus then H,er=f.mods.transit.cargoBonus()end
return f.cfg.baseBagLiters+(fI[a.bagType or 0]or 0)+(er or 0)end
function r.trait(a,as)return a and a.traits and a.traits[as]end
function r.maxWeight(a)local dk=(r.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if f.mods.transit and f.mods.transit.cargoBonus then dk=dk+(f.mods.transit.cargoBonus()or 0)end
return f.cfg.baseCarryKg+f.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(dk or 0)end
function r.curWeight(a)local ay=fJ[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if f.mods.items_housing and f.mods.items_housing.bagWeight then
ay=ay+f.mods.items_housing.bagWeight()end
return y(ay*10)/10
end
function r.curVolume(a)local ay=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if f.mods.items_housing and f.mods.items_housing.bagVolume then
ay=ay+f.mods.items_housing.bagVolume()
end
return y(ay*10)/10
end
function r.stepEnergy(...)return(f.F[3010]or f.cold(3010,function()return f,r,b,I,m end))(...)end
function r.healthCap(a)local ab=r.age(a)local dl=100-m(0,ab-50)-m(0,ab-70)
if r.trait(a,'lungs')then dl=dl-10 end
return I(dl,25,100)end
function r.heal(a,C)if a.health<r.healthCap(a)then a.health=L(r.healthCap(a),a.health+C)end
end
function r.illnessRisk(a,bc)local s,d8=2,{}local function aE(C,hU,g_)s=s+C;d8[#d8+1]=d(hU,g_)end
local c=j.city(b.hero)local Y=b.current()if Y==12 or Y<=2 then
if b.Items and b.Items.hasItem(17)then s=s+0 else aE(2,'зима без тёплой одежды','winter without a coat')end
end
if c and c.d and c.d.clean<=3 then aE(3,'грязный город','dirty town')end
if a.satiety<30 then aE(6,'недоедание','hunger')end
if a.energy<20 then aE(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aE(3,'нервы','stress')end
if r.age(a)>55 then aE(2,'возраст','age')end
if r.trait(a,'lungs')then aE(4,'слабые лёгкие','weak lungs')end
if bc=='open'then aE(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local V=b.Events.illnessRisk(j.S(b.hero))if V>0 then aE(V,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then s=y(s/2)end
return s,d8
end
function r.sleepNight(a,bc,ir)local aU=bc=='home'and f.cfg.sleepHome
or bc=='dorm'and f.cfg.sleepDorm
or(bc=='tent'or bc=='ride')and f.cfg.sleepTent
or f.cfg.sleepOpen
if b.Odds then aU=aU+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then r.heal(a,1)end end
local ca=bc~='open'
if b.heat(b.hero)<=0 and not ca then
aU=G(aU*0.5);a.health=m(0,a.health-6)end
if a.satiety<25 then aU=G(aU*0.65);a.health=m(0,a.health-3)end
a.energy=I(a.energy+aU,0,100)a.stress=m(0,y((a.stress or 0)*(bc=='home'and 0.86 or ca and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=m(0,a.health-5)end
if a.illness==0 then
if ca and a.satiety>=35 then r.heal(a,1)end
if b.rollHero(1000)<=r.illnessRisk(a,bc)then
a.illness=1
b.log(d(-7),d(-306))
end
elseif a.illness==1 then
local gC=bc=='home'and 40 or ca and 25 or 5
local s=b.rollHero(100)if s<=gC then a.illness=0
elseif s>(ca and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif ca and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=m(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=I(y((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local Y=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=I(Y>60 and Y-m(1,G((Y-60)*0.1))or Y<50 and Y+1 or Y,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function r.birthday(a)a.age=r.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=L(a.health,r.healthCap(a))
end
function r.migrateFrom11(...)return(f.F[3011]or f.cold(3011,function()return r,b,I end))(...)end
function r.bioLines(a)local aq,aa=j.Cities(),j.Countries()local dw=aq[a.home or 1]or aq[1]local at=aq[a.startCid or 1]or dw
local gY=({d(-307),
d(-308),d(-309),d(-310),})[a.edu or 1]local g2=({d(-311),
d(-312),d(-313),})[a.familyTier or 2]local hy=a.startCid~=a.home
and d(-314)..j.title(at)..'.'or a.outcast and d(-315)or a.noKin and d(-316)
or d(-317)local gv=(a.chronic or 0)>0
and d(-318)or d(-319)
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,j.title(dw),j.title(aa[dw.country])),g2,d(-320)..gY,hy,gv,}end
local cF={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fL={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function r.craftName(g)return(b.ru and cF or fL)[g or 3]or cF[3]end
function r.brainy(h)return h~=nil and(h>=11 and h<=16 or h==22)end
function r.craftCount()return#cF end
function r.craftLevel(a,g)return(a and a.crafts and a.crafts[g])or 0 end
function r.craftWageBonusPct(a,g)local az=r.craftLevel(a,g)local a9=r.brainy(g)and 0.40 or 0.25
return G(az*a9)
end
function r.craftRankTitle(az)if az>=90 then return d(-321)elseif az>=70 then return d(-322)elseif az>=45 then return d(-323)elseif az>=20 then return d(-324)else return d(-325)end
end
function r.gainCraft(a,g,bA)if not a or not g or g<1 or g>#cF then return 0 end
a.crafts=a.crafts or{}local au=a.crafts[g]or 0
bA=bA or 1;if bA>0 and b.Odds and b.Odds.has('learn')then bA=bA+G(bA/2)+(bA%2==1 and(b.elapsed or 0)%2 or 0)end
local dF=I(au+bA,0,100)
a.crafts[g]=dF
a.skills.work=m(a.skills.work or 5,dF)return dF
end
function r.pack()local a=b.person
if not a then return''end
local O=a.stats or{5,5,5,5,5,5}for H,e in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[e]=y(a[e]or 0)end
local a6={}for e,v in pairs(a.crafts or{})do if v>0 then a6[#a6+1]=e..':'..v end end
table.sort(a6)return table.concat({aH(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,O[1],O[2],O[3],O[4],O[5],O[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,aH(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,aH(table.concat(a6,';'))},',')
end
function r.unpack(U)if not U or U==''then r.spawn();return end
local c={}for a3 in(U..','):gmatch('([^,]*),')do c[#c+1]=a3 end
if#c<30 then r.spawn();return end
local ey={}if c[34]and c[34]~=''then
for hL in aM(c[34]):gmatch('[^;]+')do
local e,v=hL:match('^(%d+):(%d+)$')if e then ey[tonumber(e)]=tonumber(v)end
end
end
b.person={name=aM(c[1]),sex=tonumber(c[2])or 1,age=tonumber(c[3])or 22,m=tonumber(c[4])or 7,day=tonumber(c[5])or 1,birthY=tonumber(c[6])or 1910,stats={tonumber(c[7]),tonumber(c[8]),tonumber(c[9]),tonumber(c[10]),tonumber(c[11]),tonumber(c[12])},
home=tonumber(c[13])or 1,startCid=tonumber(c[14])or 1,start=tonumber(c[15])or 1,familyTier=tonumber(c[16])or 2,edu=tonumber(c[17])or 1,cash=tonumber(c[18])or 0,chronic=tonumber(c[19])or 0,housing=aM(c[20]),homeCid=tonumber(c[21])or 0,health=tonumber(c[22])or 90,energy=tonumber(c[23])or 90,satiety=tonumber(c[24])or 80,
mood=tonumber(c[25])or 70,stress=tonumber(c[26])or 0,happy=tonumber(c[27])or 70,illness=tonumber(c[28])or 0,rations=tonumber(c[29])or 0,meds=tonumber(c[30])or 0,bagType=tonumber(c[31])or 1,tent=tonumber(c[32])==1,alive=tonumber(c[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=ey,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local ea={}for e in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do ea[e]=true end
function r.extra()local M={}for e,v in pairs(b.person or{})do if not ea[e]and type(e)=='string'then M[e]=v end end
return M
end
function r.setExtra(c)if not b.person then return end
for e,v in pairs(c)do b.person[e]=v end
b.person.traits=b.person.traits or{}
end
b.Hero=r
f.reg('hero_health',r)
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,ao=b.L,b.roll
local r=b.Hero
local _={}b.Face=_
_.PARTS={{{'056','056'},8},{{'057','057'},16},{{'058','058'},3},{{'059','059'},6},{{'05A','05A'},6},
{{'05B','05B'},6},{{'05C','05C'},6},{{'05D','05D'},9},{{'05E','05E'},9},{{'05F','05F'},13},{{'05G','05G'},7},{{'05H','05H'},6},}local aw,aR=1,nil
local aA=true
local br,bk=math.sin,math.cos
local function J(a,bp)
local C,M=#a/2,{}local function cK(z)if bp then z=m(1,L(C,z))else z=(z-1)%C+1 end;return a[z*2-1],a[z*2]end
local e=C>18 and 2 or C>12 and 3 or 4
for z=1,bp and C-1 or C do
local dh,di=cK(z-1);local ch,ci=cK(z);local cl,cm=cK(z+1);local eD,eE=cK(z+2)for p=0,e-1 do
local c=p/e;local fu,fv=c*c,c*c*c
M[#M+1]=0.5*(2*ch+(cl-dh)*c+(2*dh-5*ch+4*cl-eD)*fu+(3*ch-dh-3*cl+eD)*fv)M[#M+1]=0.5*(2*ci+(cm-di)*c+(2*di-5*ci+4*cm-eE)*fu+(3*ci-di-3*cm+eE)*fv)end
end
if bp then M[#M+1],M[#M+2]=a[C*2-1],a[C*2]else M[#M+1],M[#M+2]=M[1],M[2]end
return M
end
local function fa(c)if#c>=4 then aR[#aR+1]=c end end
local function Z(p,ah)for e=0,ah or 1 do
local c={}for z=1,L(#p,120),2 do c[z]=y(p[z]*aw)+(e==1 and 1 or e==3 and-1 or 0);c[z+1]=y(p[z+1]*aw)+(e==2 and 1 or 0)end
fa(c)end
end
local function ap(aK,ah)for H,a in ipairs(aK)do Z(a,ah)end end
local function bB(p,cp,cR,cd)local cO,c4=bk(cd or 0),br(cd or 0)local a,bh,bU={},1e9,-1e9
for z=1,#p,2 do local w,E=p[z]*aw,p[z+1]*aw;a[z],a[z+1]=w*cO+E*c4,E*cO-w*c4;bh,bU=L(bh,a[z+1]),m(bU,a[z+1])end
local bp={}local function M(h)if#h.p>(aA and 2 or 4)or#h.p==4 and math.abs(h.p[3]-h.p[1])>2 then fa(h.p)end end
local function aE(h,w,E)if cd then w,E=y(w*cO-E*c4),y(w*c4+E*cO)end;h.p[#h.p+1]=w;h.p[#h.p+1]=E end
for E=G(bh),G(bU),cp do
local v,aV=E+0.5,{}for z=1,#a-3,2 do local T,n=a[z+1],a[z+3];if(T<=v)~=(n<=v)then aV[#aV+1]=a[z]+(v-T)/(n-T)*(a[z+2]-a[z])end end
table.sort(aV)local cz={}for z=1,#aV-1,2 do
local D,T=y(aV[z]),y(aV[z+1])-1
if cR then
local u={}for H,h in ipairs(cR)do for V=1,#h-3,2 do local Y,C=h[V+1]*aw,h[V+3]*aw;if(Y<=v)~=(C<=v)then u[#u+1]=y((h[V]+(v/aw-h[V+1])/(h[V+3]-h[V+1])*(h[V+2]-h[V]))*aw)end end end
table.sort(u)for H,w in ipairs(u)do if w>D and w<T then cz[#cz+1]={D,w-1};D=w+1 end end
end
if T>=D then cz[#cz+1]={D,T}end
end
local aO={}for H,O in ipairs(cz)do
local h
for e,ac in ipairs(bp)do if ac.a<=O[2]and ac.b>=O[1]then h=table.remove(bp,e);break end end
if h and#h.p>108 then local C=#h.p;local c={p={h.p[C-1],h.p[C]},a=h.a,b=h.b,x=h.x};M(h);h=c end
if not h then h={p={},x=O[1]};aE(h,O[1],E)else
local c=I(h.x,m(h.a,O[1]),L(h.b,O[2]))if cp==1 then if c~=h.x then aE(h,c,E-1)end;aE(h,c,E);h.x=c end
end
local V,K=O[1],O[2];if(h.x-V)>(K-h.x)then V,K=K,V end
if cp>1 or V~=h.x then aE(h,V,E)end;aE(h,K,E)h.a,h.b,h.x=O[1],O[2],K;aO[#aO+1]=h
end
for H,ac in ipairs(bp)do M(ac)end
bp=aO
end
for H,ac in ipairs(bp)do M(ac)end
end
local function ai(p,cR)bB(p,1,cR)end
local function b2(p,cd,cp)if aA then bB(p,cp or 3,nil,cd or 0.8)end end
local function aP(p,dv)local bh,bU=1e9,-1e9
for z=2,#p,2 do bh,bU=L(bh,p[z]),m(bU,p[z])end
bh=m(bh,dv or bh)for E=G(bh*aw),G(bU*aw),3 do
local v,aV=(E+1.5)/aw,{}for z=1,#p-3,2 do local D,T,h,n=p[z],p[z+1],p[z+2],p[z+3];if(T<=v)~=(n<=v)then aV[#aV+1]=D+(v-T)/(n-T)*(h-D)end end
table.sort(aV)for z=1,#aV-1,2 do local D,T=y(aV[z]*aw),y(aV[z+1]*aw);if T>D then aR[#aR+1]={D,E,T-D,w=3}end end
end
end
local function ak(w,E,N,u)aR[#aR+1]={y(w*aw),y(E*aw),m(1,y(N*aw)),w=m(1,y(u*aw))}end
local function hv(u)local M,C={},#u;for z=1,C,2 do M[#M+1]=50+u[z];M[#M+1]=u[z+1]end;for z=C-1,1,-2 do if u[z]>0 then M[#M+1]=50-u[z];M[#M+1]=u[z+1]end end;return M end
local function eN(a)local ac={};for z=1,#a,2 do ac[z],ac[z+1]=100-a[z],a[z+1]end;return ac end
local function aW(w,E,s,C,hV)local a={};C=C or 12;for e=0,C do local D=e/C*6.2832;a[#a+1]=w+bk(D)*s;a[#a+1]=E+br(D)*(hV or s)end;return a end
local function bv(w,E,s)ai(aW(w,E,s,8))end
local gb={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cJ={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local ef={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cJ,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cJ,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cJ,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cJ,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function _.parse(O)local c={}for C in tostring(O or''):gmatch('%d+')do c[#c+1]=tonumber(C)end
for e,a in ipairs(_.PARTS)do c[e]=m(1,L(a[2],c[e]or 1))end
return c
end
local ec={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local de={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function _.random(hX,O,aF)local function s(e,C)return O and ao(O,990+e,C)or b.rollHero(C)end
local K=hX==2
local function aS(e,c)return c[s(e,#c)]end
local am=K and aS(1,{6,7,8,9,10,14,15,16,7,14})or aS(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local gx=ec[aF]and s(13,4)>1 and ec[aF]or K and aS(10,{1,4,3,6,4})or aS(10,{1,2,3,5,6,2})local h8=de[aF]and s(14,5)<=(aF==24 and 4 or 2)and not(K and de[aF]==4)and de[aF]or s(11,3)==1 and(K and aS(12,{2,9,6,3,9})or aS(12,{2,3,4,5,2,12}))or 1
return table.concat({K and aS(2,{1,2,4,5,7,8})or s(2,8),am,s(3,3),K and aS(4,{1,2,4,4,6,5})or aS(4,{1,2,3,5,6,1}),K and aS(5,{2,5,1,4,2})or s(5,6),K and aS(6,{1,2,5,1,4})or s(6,6),K and aS(7,{1,2,3,3,4,6})or aS(7,{1,2,4,5,1,6}),K and 1 or s(8,2)==1 and 1 or s(9,9),gx,h8,s(15,7),s(16,2)==1 and 1 or s(17,6)},'.')
end
local function cW(O)local C=7;for z=1,#(O or'')do C=(C*31+O:byte(z))%99991 end;return C end
function _.of(a)if not a.look then a.look=_.random(a.sex,cW(a.name))end
local c=a.traits
if c and(c.eye or c.blind)then local p=_.parse(a.look);p[10]=c.blind and 13 or 8;return table.concat(p,'.')end
return a.look
end
local ee={}for C in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do ee[C]=true end
function _.full(as,g)
if as:find(' ')then return as end
local cG=b.Family
if cG and cG.p and cG.p.n:match('^%S+')==as then return cG.p.n end
if b.Social and g then for H,p in ipairs(b.Social.townPeople(g))do if p.name:match('^%S+')==as then return p.name,p end end end
for H,h in ipairs(b.Know.contacts)do if h.name:match('^%S+')==as then return h.name,h end end
return as
end
function _.who(w,E,bQ,ac,bn)local as,p=_.full(ac.name,ac.cid)local bw,aF,ab=ac.fem,ac.craftId or p and p.craftId,ac.age or p and p.age
if bw==nil then bw=ee[as:match('^%S+')or'']or false end
local c3=ac.role or p and p.role
if not aF and c3 then for e=1,b.Hero.craftCount()do if c3:find(b.Hero.craftName(e),1,true)then aF=e;break end end end
local u=cW(as)_.draw(w,E,bQ,ac.look or _.random(bw and 2 or 1,u,aF),ab or 24+u%38,bn)end
function _.kid(e)if not e.look then
local u,D=cW(e.n)+(e.b or 0),_.parse(_.of(b.person))local p=b.Family and b.Family.p
local T=p and _.parse(_.random(p.f and 2 or 1,cW(p.n)))or _.parse(_.random(e.f and 2 or 1,u+5))
local h=_.parse(_.random(e.f and 2 or 1,u))for H,o in ipairs({1,3,4,5,6,7,11})do h[o]=ao(u,60+o,2)==1 and D[o]or T[o]end
h[8],h[10]=1,1
e.look=table.concat(h,'.')end
return e.look
end
local f9={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function gr(K,ab,bn)local ah=aA and 1 or 0
local fn=(ab>=58 and K[3]==1)and 3 or ab>=66 and 3 or K[3]local cx=f9[K[11]]if ab<15 then cx={12.6,55,1,1};K[8],K[9],K[10],K[1]=1,K[9]%2==1 and 3 or 1,1,K[1]%2==1 and 2 or 3;if K[4]==3 then K[4]=2 end;if K[5]==3 then K[5]=5 end end
local aB,R,hG,A=cx[1],cx[2],64+cx[3],75+cx[4]local al=gb[K[1]]local N=al[7]local av,T=K[10],K[8]local am=ef[K[2]]or nil
if am and am[2]and(av==4 or av==5 or av==10 or av==11)and not am[1]and not am.two then am=ef[2]end
local function aY(a,h3,cd)
local at={}for e,p in ipairs(h3 or{})do at[e]=J(p,true)end
if fn==1 then ai(a,aA and at or nil)else aP(a);if fn==2 then if aA then bB(a,2,at,1.2)else bB(a,2,nil,1.2)end else for H,p in ipairs(at)do Z(p,0)end end;Z(a,ah)end
end
if am and am[1]then aY(J(am[1]),am[4])end
local cg=am and am[1]if cg then aP({38,74,62,74,63,100,37,100,38,74})end
ap({J({39,78,38.5,90,34,96},true),J({61,78,61.5,90,66,96},true)},ah)bB({40,80,60,80,61,92,54,94,40,87,40,80},aA and 2 or 3)local h=K[9]local ep=J({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bd={table.unpack(ep)};bd[#bd+1],bd[#bd+2]=0,113
if cg or h~=2 and h~=6 and h~=7 then aP(bd,not cg and 96)end
local dW={48,100,52,100,54,113,46,113,48,100}if h==1 then ap({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ah);bv(52.5,107,1);b2({70,96,95,102,100,113,76,113,70,96})
elseif h==2 then ai(bd);aP({37,91,50,114,63,91,50,98,37,91});ap({{37,91,43,103,50,99,57,103,63,91}},0);ai(dW);ak(24,103,8,1);ak(30,96,1,9);ak(69,96,1,9)elseif h==3 then ap({J({36,91,42,98,50,100,58,98,64,91},true),J({33,94,40,102,50,104,60,102,67,94},true)},ah);for e=0,5 do local w=8+e*14;Z({w,111,w+4,105,w+8,111,w+12,105},0)end
elseif h==4 then bB(bd,3,{J({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aP(J({36,90,42,104,50,108,58,104,64,90,50,98}));Z(J({35,92,41,105,50,109,59,105,65,92},true),ah);for e=0,6 do local D=0.5+e*0.357;bv(50+bk(D)*12,91+br(D)*9,1.3)end
elseif h==5 then bB(bd,2,nil,0.5);aP({37,91,50,114,63,91,50,98,37,91});ap({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ah)elseif h==6 then ai(bd);ai({37,84,63,84,65,97,35,97,37,84});ak(38,90,24,1);ak(38,94,24,1)
elseif h==7 then ai(bd);aP({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for e=0,2 do ak(49,103+e*4,2.4,2.4)end;for H,p in ipairs({8,78})do ak(p,100,14,1);ak(p,103,14,1)end;ak(34,97,1,8);ak(65,97,1,8)elseif h==8 then ap({{37,92,43,102,50,99,57,102,63,92}},ah);ai({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});ak(33,101,3,3);ak(64,101,3,3);ak(43,109,14,1)
else ap({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ah);b2({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);Z(J({33,94,34,106,42,110,44,107},true),2);Z(J({67,94,68,103,66,108},true),2);bv(66,109,2.4)end
Z(ep,ah)for H,p in ipairs({-1,1})do local V=J({50+p*(N-2),46,50+p*(N+3),43,50+p*(N+5.5),48,50+p*(N+3.5),56,50+p*(N-1),61});if cg then aP(V)end;Z(V,ah);if aA then Z(J({50+p*(N+3),47,50+p*(N+0.5),51,50+p*(N+2.5),55},true),0)end end
local fp=J(hv(al));aP(fp,not cg and 74)local c5={50+al[5]+0.5,al[6],50+al[7],al[8],50+al[9],al[10],50+al[11],al[12],50+al[13],al[14],50+al[13]-4,al[14]-2,50+al[11]-6,al[12]-3,50+al[9]-9,al[10],50+al[7]-5,al[8]+3,50+al[5]-3,al[6]+2}
b2(J(c5),0.85);Z(fp,ah)local V=K[4]for H,p in ipairs({-1,1})do
local w=50+p*aB
local function a0(...)local c={...};for z=1,#c,2 do c[z]=w+p*c[z];c[z+1]=R+c[z+1]end;return c end
local u=V==2 and 4.2 or V==3 and 2 or V==5 and 2.6 or 3.3
local ce=V==6 and J(a0(-6.5,1.5,-2,-2.6,3,-u-0.4,7.5,-2.2),true)or V==5 and J(a0(-6.5,-0.6,-2,-u,3,-u+0.4,7,1.4),true)or J(a0(-6.5,0.8,-2.5,-u+0.3,2.5,-u,7,-0.2),true)
local hs=J(a0(-6.5,0.8,-2,u*0.75,3,u*0.7,7,V==6 and-2 or V==5 and 1.4 or-0.2),true)local eT=V==2 and 2.7 or 2.4
ai(aW(w,R-(V==3 and 0.2 or 0.5),eT,10,L(eT,u-0.4)))if aA then ak(w-1.3,R-1.9,1.1,1.1)end
Z(ce,aA and 2 or _.coarse and 0 or 1);if not _.coarse then Z(hs,0)end
if aA and V~=3 then Z(J(a0(-5,-u-1.2,1,-u-2.6,7,-u+0.2),true),0)end
if V==4 then ap({a0(6.5,-0.4,10,-3),a0(4.5,-2.4,7.5,-5.6),a0(2,-3.2,3.6,-6.4)},0)end
if V==5 or ab>=50 then Z(J(a0(-5,u+1.8,1,u+3.6,6,u+1.4),true),0)end
if aA then b2(a0(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local s=K[5]local c=s==3 and 3.6 or s==5 and 1 or s==6 and 3 or 2.2
local D,Y,cE=-9.5,-10.5,-7.5
if s==2 then D,Y,cE=-8.5,-12.5,-8 elseif s==4 then D,Y,cE=-11.5,-10.5,-6 elseif s==6 then D,Y,cE=-7,-10,-10.5 elseif s==1 then D,Y,cE=-9.5,-10,-9 end
ai(J(a0(-8,D,0,Y,8.5,cE,1,Y+c,-7.5,D+c)))
end
local C=K[6]local bo=C==4 and 7 or C==5 and 5 or C==1 and 4.2 or 5.2
local ae=hG+(C==2 and 2 or C==3 and 2.5 or C==1 and-1 or 0)local ch=C==3 and 4.5 or C==6 and 4.5 or 2.6
local hR=C==5 and J({52.5,ae-8,53,ae-5},true)or J({53.5,R-2,50+ch-(C==2 and 0.6 or 0),(R+ae)/2-1,C==6 and 51 or 52.5,ae-5,54,ae-2},true)
Z(hR,C==3 and ah or 0)if C==5 then Z(aW(50,ae-2.5,4,12,3.6),0)end
Z(J({50-bo,ae-3,50-bo-0.6,ae,50-bo+2,ae+1.2,47.5,ae+0.4,50,ae+2,52.5,ae+0.4,50+bo-2,ae+1.2,50+bo+0.6,ae,50+bo,ae-3},true),0)ai(aW(50-bo*0.52,ae+0.4,1.5,8,0.9));ai(aW(50+bo*0.52,ae+0.4,1.5,8,0.9))
b2({53,R+4,56,ae-6,50+bo+2,ae-2,53.5,ae-3,53,R+4},0.6,2)if aA then ap({{49,ae+4,48.6,A-4},{51,ae+4,51.4,A-4}},0)end
local Y=bn==1 and(K[7]==6 and 6 or 2)or bn==2 and 5 or K[7]local aK,s,a2=-1,-1,0
if Y==2 or Y==6 then aK,s,a2=-2.6,-2.6,1.2 elseif Y==4 then aK,s=0.6,-3 elseif Y==5 then aK,s,a2=2,2,-0.6 end
if Y==6 then
local ac=J({39,A+aK,50,A-0.5,61,A+s,57,A+5,50,A+7,43,A+5});ai(ac);ak(42.5,A+0.6,15,2)else
local d3=Y==3 and 3.6 or 2
ai(J({40,A+aK,46,A-d3,50,A-d3+1,54,A-d3,60,A+s,55,A+a2+0.7,50,A+a2+1,45,A+a2+0.7}))
Z(J({39,A+aK,45,A+a2+0.6,50,A+a2+0.8,55,A+a2+0.6,61,A+s},true),ah)Z(J({43.5,A+a2+(Y==3 and 4 or 3),50,A+a2+(Y==3 and 6 or 4.6),56.5,A+a2+(Y==3 and 4 or 3)},true),0)end
if aA and T~=4 and T~=5 and T~=8 then b2({45,A+7,55,A+7,53,A+9.5,47,A+9.5,45,A+7},0,2)end
if Y==2 and aA then ap({J({37,A-5,35,A-2,36,A+1},true),J({63,A-5,65,A-2,64,A+1},true)},0)end
local ar=al[16]-89
if T==5 or T==8 then
local n=T==8 and 14 or 0
local a=J({50-N+0.5,50,50-N,66,34,84+ar+n*0.5,42,94+ar+n,50,97+ar+n,58,94+ar+n,66,84+ar+n*0.5,50+N,66,50+N-0.5,50,50+N-5,62,61,A-6,50,A-5,39,A-6,50-N+5,62})
aY(a,{{30,70,37,84+ar,43,93+ar+n},{42,84,46,92+ar+n},{57,84,54,93+ar+n},{70,70,63,84+ar,58,92+ar+n}})local ac=aW(50,A+1.5,9.5,12,4.6);aP(ac);ai(J({42,A+aK*0.4,50,A-1,58,A+s*0.4,50,A+1.6}));Z(J({44,A+3.4,50,A+4.8,56,A+3.4},true),0)
elseif T==4 then aY(J({43,A+7,50,A+5.5,57,A+7,56,93+ar,50,99+ar,44,93+ar}),{{47,A+8,48,96+ar},{53,A+8,52,96+ar}})elseif T==6 then for e=0,33 do local D=0.2+e*0.083;local p=N-4-e%3*3;local w,E=50+bk(D)*p,66+br(D)*(20+ar-e%2*5);if E>A+3 or w<38 or w>62 then Z({w,E,w+0.4,E+1.6},0)end end
elseif T==7 or T==9 then for H,p in ipairs({false,true})do local a={50-N-0.5,42,50-N+4,42,50-N+6,64,50-N+8,72,50-N+2,70,50-N-0.5,42};aY(p and eN(a)or a)end end
if T==2 or T==5 or T==8 then aY(J({50,A-6.5,57,A-6,64,A-0.5,56,A-1.5,50,A-2.4,44,A-1.5,36,A-0.5,43,A-6}),{{43,A-2,47,A-5},{57,A-2,53,A-5}})
elseif T==3 or T==9 then aY(J({50,A-6,57,A-5.6,65,A-7,70,A-10,69,A-4,60,A-0.6,50,A-2.2,40,A-0.6,31,A-4,30,A-10,35,A-7,43,A-5.6}))end
if ab>=40 then ap({J({42.5,ae,37.5,A-4,37,A+1},true),J({57.5,ae,62.5,A-4,63,A+1},true)},0)end
if ab>=52 then ap({J({37,33,50,31.5,63,33},true),J({40,29,50,27.5,60,29},true)},0)end
if ab>=60 then for H,p in ipairs({-1,1})do local w=50+p*(aB+8);ap({{w,R-1,w+p*4,R-4},{w,R+1,w+p*4.5,R+1},{w,R+3,w+p*4,R+5.5}},0)end;ap({J({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local e=K[12]if e==2 then for p=0,10 do local w=p%2==0 and 34+p*1.1 or 56+p*1.1;bv(w,ae-5+p*7%5,0.45)end
elseif e==3 then bv(62,A-3,1.3)elseif e==4 then ap({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif e==5 then ap({J({50,84+ar,49.4,86+ar,50,88+ar},true),J({35,71,33.6,74,35,77},true),J({65,71,66.4,74,65,77},true)},0)
elseif e==6 then Z({47.5,R-9,48.6,R-5},0);Z({52.5,R-9,51.4,R-5},0)end
if am and am[2]then
if am[2]=='curls'then
local a={}for p=0,14 do local D=3.35+p*0.253;local n=p%2==0 and 38 or 32;a[#a+1]=50+bk(D)*n;a[#a+1]=42+br(D)*(n+2)end
for p=7,0,-1 do local D=3.4+p*0.5;a[#a+1]=50+bk(D)*25;a[#a+1]=43+br(D)*(p%2==0 and 17 or 22)end
local at={};for p=0,6 do local D=3.6+p*0.4;local w,E=50+bk(D)*30,41+br(D)*29;at[#at+1]={w-3,E+2,w-1,E-2,w+3,E-1,w+2,E+3}end
aY(J(a),at)else
local a=J(am[2]);aY(a,am[3]);if am.two then aY(eN(a))end
end
if am.bun then aY(aW(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if am.crown then for p=0,8 do local D=3.5+p*0.348;aY(aW(50+bk(D)*31,36+br(D)*31,5.6,10,4.4))end end
if am.braid then for p=0,4 do aY(aW(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;ai({76,102,84,102,84,105,76,105,76,102})end
end
if av==2 then for H,p in ipairs({-1,1})do Z(aW(50+p*aB,R,8.6,18),ah);Z({50+p*(aB+8.6),R-1,50+p*N,R-3},ah)end;Z(J({50-aB+8.4,R-1,50,R-3,50+aB-8.4,R-1},true),ah)elseif av==3 then for H,p in ipairs({-1,1})do local w=50+p*aB;Z({w-9,R-6,w+9,R-6,w+7.5,R+6,w-7.5,R+6,w-9,R-6},3);ai({w-9.5,R-7,w+9.5,R-7,w+9,R-4.5,w-9,R-4.5,w-9.5,R-7});Z({50+p*(aB+9),R-5,50+p*N,R-4},2)end;Z({47,R-3.5,53,R-3.5},2)
elseif av==4 then local a=J({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aP(a);bB(a,2,{J({24,24,34,10,52,6},true),J({60,23,68,12,76,12},true)},0.9);Z(a,ah);ai(J({19,31,50,24,81,31,76,37,50,32,24,37}))elseif av==5 then ai({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{J({32,12,36,3,44,1},true)});ai(J({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));ak(25,17,50,1);ak(25,20.5,50,1)
elseif av==6 then
local a=J({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aP(a);Z(a,ah);ap({J({26,30,38,16,58,10},true),J({18,60,20,78,34,92},true),J({82,60,80,78,66,92},true),J({46,94,40,104,36,108},true),J({54,94,60,104,66,108},true)},0)
for p=0,10 do local D=3+p*0.33;bv(50+bk(D)*34,46+br(D)*36,1.6)end
elseif av==7 then ap({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif av==8 then ai(aW(50-aB,R,8.6,14,7.6));ap({{50-aB-7,R-4,50-N,R-12},{50-aB+6,R-5,50+N-2,25}},2)
elseif av==9 then for H,p in ipairs({-1,1})do local w=50+p*(N+3.5);Z({w,58,w,61},0);bv(w,64,2.6);if aA then ak(w-1.2,62.6,1,1)end end
elseif av==10 then local a=J({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aP(a);Z(a,ah);ap({J({36,18,34,4,30,-2},true),J({50,16,50,2},true),J({64,18,66,4,70,-2},true)},0);Z(J({23,20,50,16,77,20},true),ah)
elseif av==11 then ai(J({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aP(a);Z(a,ah);bv(50,10,3);ak(48.5,4,3,10);ak(46,7.5,8,2.4);ai(J({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif av==13 then for H,p in ipairs({-1,1})do ai(aW(50+p*aB,R,9,14,7.4))end;ap({{50-aB,R-3,50+aB,R-3},{50-aB-8,R-2,50-N,R-4},{50+aB+8,R-2,50+N,R-4}},1)elseif av==12 then ai(J({58,A+1,70,A+6,72,A+3,82,A+3,81,A+14,73,A+14,71,A+9,58,A+3.5}));ak(74,A+3.4,6,1);ap({J({77,A,80,A-6,76,A-12,80,A-18},true)},0)end
end
local cP,cv={},{}function _.draw(w,E,bQ,eY,ab,bn)b.pause(3)ab=ab or 30
local em=ab<15 and 10 or ab>=66 and 66 or ab>=60 and 60 or ab>=58 and 58 or ab>=52 and 52 or ab>=50 and 50 or ab>=40 and 40 or 30
local b3=bQ..':'..tostring(eY)..':'..em..':'..(bn or 0)
local aK=cP[b3]if not aK then
aw,aR,aA=bQ,{},bQ>=0.7 and not _.coarse
gr(_.parse(eY),em,bn)b.pause(3)aK={}for e,a in ipairs(aR)do
if e%60==0 then b.pause(1)end
local T={a.w or 0}for z=1,#a do T[z+1]=I(a[z]+40,0,255)end
aK[e]=string.char(table.unpack(T))
end
aR=nil
cP[b3]=aK;cv[#cv+1]=b3
if#cv>8 then cP[table.remove(cv,1)]=nil end
end
w,E=y(w),y(E)for H,a in ipairs(aK)do
local N=a:byte(1)if N>0 then local D,T,h=a:byte(2,4);b.cut(w+D-40,E+T-40,h-40,N)else
local c,ac={a:byte(2,-1)},E+b.oy-40
for z=1,#c,2 do c[z],c[z+1]=c[z]+w-40,c[z+1]+ac end
b.g:polyline(c)end
end
end
function _.forget()cP,cv={},{}end
function r.portrait(w,E,a,bQ,bn)_.draw(w,E,bQ,_.of(a),a.birthY and r.age(a)or a.age,bn)end
local function gW(...)return(f.F[3012]or f.cold(3012,function()return _,r,d,b,G end))(...)end
f.reg('face',{screens={face=gW}})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aM=b.L,b.esc,b.unesc
local j,k,F,r,bi=b.World,b.Civic,b.Know,b.Hero,b.Store
local a4={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local eg={1,2,1,2,1,2,2,3,2,3,1,2,2,3,1,3,1}local function fr(c,Q)if not c or Q>#eg then return true end
if c.class==1 and not b.Civic.has(c,19)then return Q==1 end
return(c.class or 1)>=(eg[Q]or 1)end
local f4={[1]={'05N','05N'},[2]={'05O','05O'},[3]={'05P','05P'},
[4]={'05Q','05Q'},[5]={'05R','05R'},[6]={'05S','05S'},[7]={'05T','05T'},
[8]={'05U','05U'},[9]={'05V','05V'},[10]={'05W','05W'},[15]={'05X','05X'},
[16]={'05Y','05Y'},[17]={'05Z','05Z'},}local i={bag={},lease=nil,ownedHome={},warnExitDest=nil,}i.sold=fr
i.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}
i.on,i.off={},{}function i.tidy(...)return(f.F[3013]or f.cold(3013,function()return i end))(...)end
function i.worn(Q)local O=i.SLOT[Q];return O~=nil and i.on[O]==Q and(i.bag[Q]or 0)>0 end
function i.canWear(Q)i.tidy();local O=i.SLOT[Q];return O~=nil and not i.on[O]and(i.bag[Q]or 0)==0 end
local function es(Q,p)return p-(i.worn(Q)and 1 or 0)end
function i.dress(...)return(f.F[3014]or f.cold(3014,function()return f,r,i,d,b end))(...)end
function i.catalog()return a4 end
function i.def(Q)return a4[Q]end
function i.note(Q)local C=f4[Q];return C and d(C[1],C[2])or''end
function i.shiftRelief(o)return o and(o.load or 1)>=2 and i.hasItem(3)and 4 or 0 end
function i.bagWeight()local N=0
i.tidy()for Q,dK in pairs(i.bag)do
local n=a4[Q]if n and not n[9]and Q~=1 and Q~=2 and Q~=7 then N=N+n[4]*es(Q,dK)end
end
return N
end
function i.bagVolume()local v=0
i.tidy()for Q,dK in pairs(i.bag)do
local n=a4[Q]if n and not n[9]and Q~=1 and Q~=2 and Q~=7 then v=v+n[5]*es(Q,dK)end
end
return v
end
function i.hasItem(Q)local a=b.person
if Q==1 then return(a and a.rations or 0)>0 end
if Q==2 then return(a and a.meds or 0)>0 end
if Q==7 then return a and a.tent==true end
return(i.bag[Q]or 0)>0
end
function i.initTownState(g)local c=j.Cities()[g]local at={cid=g,dirty=false,stock={},locker={},cash=c and(80+c.class*90)or 100}for H,n in ipairs(a4)do
if b.year>=n[7]then
local gm=(c and c.ghost)and 0 or(c and c.class==1 and n[8]>4 and n[8]~=7)and 0 or(3+(g+n[1])%6)
at.stock[n[1]]=gm
end
end
return at
end
function i.packTownState(at)local dN,dO={},{}for e,v in pairs(at.stock or{})do dN[#dN+1]=e..':'..v end
for e,v in pairs(at.locker or{})do if v>0 then dO[#dO+1]=e..':'..v end end
return(at.cash or 100)..'|'..table.concat(dN,',')..'|'..table.concat(dO,',')
end
function i.unpackTownState(...)return(f.F[3015]or f.cold(3015,function()return i end))(...)end
function i.localPrice(c,cs)local a9=1.0
if c and c.now>0 then
for H,B in ipairs(c.items)do
if(B==9 and cs[8]==3)or(B==10 and cs[1]==2)or(B==26 and cs[1]==5)then
a9=0.8
end
end
end
if b.Events and b.Events.priceMult then a9=a9*b.Events.priceMult(c,cs[1])end
return m(1,y(cs[6]*a9))end
function i.buy(...)return(f.F[3016]or f.cold(3016,function()return f,r,a4,i,F,d,bi,b,j,m,fr end))(...)end
function i.sell(...)return(f.F[3017]or f.cold(3017,function()return f,a4,i,d,bi,b,j,G,m end))(...)end
function i.weeklyRoomRent(c)local e_=k.monthlyRoomRent(c)if not e_ then return nil end
return m(4,y(e_*7/30))end
function i.startLease(...)return(f.F[3018]or f.cold(3018,function()return f,i,F,d,b,j,m,y end))(...)end
function i.accrueRentNight()local aj=i.lease
if not aj then return 0 end
local bT=aj.weekly or m(4,y((aj.monthly or 28)/4))aj.weekly=bT
aj.unpaidExact=(aj.unpaidExact or 0.0)+(bT/7.0)
aj.nightsLived=(aj.nightsLived or 0)+1
if aj.nightsLived%7==0 then
return i.settleAccruedRent()end
return 0
end
function i.settleAccruedRent(...)return(f.F[3019]or f.cold(3019,function()return i,b,m,L,y end))(...)end
function i.terminateLease()local aj=i.lease;local a=b.person
if not aj or not a then return 0 end
local eL=math.ceil((aj.unpaidExact or 0)-1e-6)local b5=(aj.deposit or 0)-eL
if b5>=0 then
a.cash=a.cash+b5
else
local dI=-b5
local an=L(a.cash,dI)
a.cash=a.cash-an
if dI>an then a.rentDebt=(a.rentDebt or 0)+(dI-an)end
end
i.lease=nil
i.syncHousing()b.dirty=true
return eL
end
function i.onHexEnter(hE)local hD=j.S(hE)if i.lease and hD~=i.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local gp=i.terminateLease()if bi then
bi.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..d(-371)..gp)end
end
i.syncHousing()end
function i.syncHousing()
local a=b.person
if not a then return end
local g=j.S(b.hero)local e4=g and i.ownedHome[g]if b.Trip and b.Trip.hotel(g)then a.housing,a.homeCid='hotel',0
elseif i.lease and i.lease.cid==g then a.housing,a.homeCid='rent',g
elseif e4 and not e4.tenant then a.housing,a.homeCid='own',g
elseif g and g==a.home and not a.noKin then a.housing,a.homeCid='relatives',g
else a.housing,a.homeCid='none',0 end
end
function i.homePrice(c)local bT=i.weeklyRoomRent(c)if not bT then return nil end
local aX=k.econState(c)return y(bT*144*(aX.id=='boom'and 1.2 or aX.id=='decline'and 0.7 or 1))
end
function i.buyHome(...)return(f.F[3020]or f.cold(3020,function()return f,k,i,d,b,j,m,y end))(...)end
function i.homeValue(g,u)u=u or i.ownedHome[g]local c=j.Cities()[g]
return u and G((i.homePrice(c)or 200)*(u.f or 1)*(0.3+0.05*u.cond))or 0
end
function i.repairCost(g,u)u=u or i.ownedHome[g];return m(4,G((i.homePrice(j.Cities()[g])or 300)*0.025*(u and u.f or 1)))end
i.flats={}function i.props(g)
local M={}if i.ownedHome[g]then M[1]=i.ownedHome[g]end
for H,u in ipairs(i.flats)do if u.cid==g then M[#M+1]=u end end
return M
end
function i.allProps()local M={}for g,u in pairs(i.ownedHome)do M[#M+1]={g,u}end
for H,u in ipairs(i.flats)do M[#M+1]={u.cid,u}end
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
local bg=i.ownedHome[g]if bg~=u then
for e,K in ipairs(i.flats)do if K==u then table.remove(i.flats,e);break end end
u.cid=nil;i.ownedHome[g]=u
if bg then bg.cid=g;i.flats[#i.flats+1]=bg end
end
u.tenant,u.mode=false,nil
if i.lease and i.lease.cid==g then i.terminateLease()end
i.syncHousing()end
function i.rentIncome(u,c,cZ)cZ=cZ or u.mode
if cZ=='rooms'or cZ=='beds'then return b.Home.roomIncome(u,c)end
local ce=u.up or{}local e=(u.f or 1)*(0.5+0.06*u.cond)*(1+(ce.furn and 0.2 or 0)+(ce.pipes and 0.12 or 0)+(ce.power and 0.08 or 0)+(ce.stove and 0.05 or 0))
return m(1,G((i.weeklyRoomRent(c)or 6)*e+0.5))end
function i.week(a,q)for H,V in ipairs(i.allProps())do
local g,u=V[1],V[2]local c=j.Cities()[g]a.cash=m(0,a.cash-m(1,y(u.upkeep/4)))if u.tenant and c and not c.ghost and u.cond>=3 then
local cr=i.rentIncome(u,c)a.cash=a.cash+cr
if q then q.earned=q.earned+cr end
end
u.wear=(u.wear or 0)+(not u.tenant and 1 or(u.mode=='beds'or u.mode=='rooms')and(b.Home.count(u,'dorm')>0 and 4 or 3)or 2)if u.wear>=14 then
u.wear=0;u.cond=m(1,u.cond-1)
if u.cond==4 then b.log(d(-374),d(-377)..(b.Market and b.Market.homeName(u)or d(-378))..', '..j.title(c)..'.')end
if u.cond==2 and u.tenant then b.log(d(-374),d(-379))end
end
end
local aj=i.lease
if aj and(a.rentDebt or 0)>0 then
if a.cash>0 then
local an=L(a.cash,a.rentDebt);a.cash=a.cash-an;a.rentDebt=a.rentDebt-an
end
if a.rentDebt>=2*(aj.weekly or 8)then
i.terminateLease()b.log(d(-124),d(-380))
if q then q.stopReason=d(-381)end
elseif q and a.rentDebt>0 then
q.stopReason=d(-382)..b.dollars(a.rentDebt)
end
end
end
local function h5(...)return(f.F[3021]or f.cold(3021,function()return f,r,a4,i,d,b end))(...)end
local function gQ(...)return(f.F[3022]or f.cold(3022,function()return r,a4,i,d,bi,b,j,G,m end))(...)end
local function gM(...)return(f.F[3023]or f.cold(3023,function()return f,a4,i,d,bi,b,j,m,L,y,h5 end))(...)end
function i.pack()local T={}for e,v in pairs(i.bag)do if v>0 then T[#T+1]=e..':'..v end end
local aj=i.lease
local ht=aj and table.concat({aj.cid,aj.kind,aj.weekly or 8,aj.startDay,string.format('%.4f',aj.unpaidExact or 0),aj.deposit or 0},':')or''
local dG={}for g,u in pairs(i.ownedHome)do
dG[#dG+1]=table.concat({g,u.cond,u.upkeep,u.tenant and 1 or 0,u.rentRate},':')end
return table.concat(T,',')..'|'..ht..'|'..table.concat(dG,',')end
function i.unpack(U)i.bag,i.lease,i.ownedHome,i.flats={},nil,{},{}
i.on,i.off={},{}if not U or U==''then return end
local gq,dD,hK=U:match('^([^|]*)|([^|]*)|(.*)$')for a3 in(gq or''):gmatch('[^,]+')do local e,v=a3:match('^(%d+):(%d+)$');if e then i.bag[tonumber(e)]=tonumber(v)end end
if dD and dD~=''then
local g,dA,bT,dP,ig,gG=dD:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if g then
local fE=tonumber(bT)i.lease={cid=tonumber(g),kind=dA,weekly=fE,monthly=fE*4,startDay=tonumber(dP),unpaidExact=tonumber(ig),deposit=tonumber(gG)}
end
end
for a3 in(hK or''):gmatch('[^,]+')do
local g,dm,ih,h7,hT=a3:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if g then i.ownedHome[tonumber(g)]={cond=tonumber(dm),upkeep=tonumber(ih),tenant=h7=='1',rentRate=tonumber(hT)}end
end
end
b.Items=i
f.reg('items_housing',{bagWeight=i.bagWeight,bagVolume=i.bagVolume,weeklyRoomRent=i.weeklyRoomRent,initTownState=i.initTownState,packTownState=i.packTownState,unpackTownState=i.unpackTownState,accrueRentNight=i.accrueRentNight,
settleAccruedRent=i.settleAccruedRent,terminateLease=i.terminateLease,onHexEnter=i.onHexEnter,pack=i.pack,unpack=i.unpack,week_end=i.week,extra=function()local da={}for g,u in pairs(i.ownedHome)do da[g]=u.wear or 0 end
return{on=i.on,off=next(i.off)and(function()local ac={};for Q in pairs(i.off)do ac[#ac+1]=Q end;return ac end)()or nil,fl=i.flats,wear=da,nights=i.lease and i.lease.nightsLived or nil}end,setExtra=function(w)i.flats=w.fl or{}i.on,i.off=w.on or{},{};for H,Q in ipairs(w.off or{})do i.off[Q]=1 end
for g,N in pairs(w.wear or{})do if i.ownedHome[g]then i.ownedHome[g].wear=N end end
if i.lease then i.lease.nightsLived=w.nights or 0 end
end,deal_cards=function(aQ)if i.lease then
local c=j.Cities()[i.lease.cid]aQ[#aQ+1]={
d(-439)..(c and j.title(c)or'?')..'): $'..(i.lease.weekly or 8)..d(-440)..y(i.lease.unpaidExact),b.go('housing')}end
end,screens={shop=gQ,housing=gM},})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d=b.L
local j,r,bi=b.World,b.Hero,b.Store
local x={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function x.shelterInfo(a)local g=j.S(b.hero)local i=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',d(-441),f.cfg.sleepDorm
end
if i and i.syncHousing then i.syncHousing()end
if a.housing=='hotel'then return'home',d(-442),f.cfg.sleepHome end
if g and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and i and i.lease and i.lease.kind=='dorm'then
return'dorm',d(-443),f.cfg.sleepDorm
end
local bz=a.housing=='own'and d(-444)
or a.housing=='relatives'and d(-445)or d(-446)return'home',bz,f.cfg.sleepHome
elseif a.tent then
return'tent',d(-447),f.cfg.sleepTent
end
return'open',d(-448),f.cfg.sleepOpen
end
function x.shiftEnergyCost()local o=b.Jobs and b.Jobs.current
if not o then return 0 end
local b_=(o.load==1 and 3 or o.load==2 and 5 or 7)+(x.tempo=='hard'and 2 or 0)return b_*8+(r.trait(b.person,'lame')and o.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(o)or 0)
end
local function bJ(a)local o=b.Jobs and b.Jobs.current
local g=o and o.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=g,startCraft=g and r.craftLevel(a,g)or 0,}end
function x.dayLimit()local bV=b.Jobs and b.Jobs.current
local cN=bV and b.weekday()<=5 and bV.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bV.leaveUntil or 0)
return cN and 15*60 or 23*60,cN
end
function x.minutesLeft()return x.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function x.spend(eZ)if x.minutesLeft()<eZ then
local H,cN=x.dayLimit()b.err=cN and d(-449)
or d(-450)return false
end
local Y=(b.hour or 8)*60+(b.minute or 0)+eZ
b.hour,b.minute=G(Y/60),Y%60
b.dirty=true
return true
end
local fO={[1]=26,[2]=31,[4]=42,[7]=56,[15]=60,[40]=64}
x.PLANS={1,2,4,7,15,40}function x.foodCost(ba)return ba*b.Civic.here()+(b.Events and b.Events.foodExtra()or 0)end
function x.dailyBurn(q)local dB=q and q.loadToday or 1
return(dB==3 and 34 or dB==2 and 31 or 28)+(dB>0 and x.tempo=='hard'and q and q.loadToday and 2 or 0)
end
local function gJ(a,q)local gs=x.dailyBurn(q)q.loadToday=nil
local aJ=0
local bF=b.Jobs and b.Jobs.current
local e8=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if e8 then aJ=29
elseif j.S(b.hero)and a.cash>=2 then
local ba=x.foodPlan
local h9=(8-b.weekday())%7+1
if ba>2 then
local z=6;while x.PLANS[z]>2 and(x.PLANS[z]>ba or a.cash<x.foodCost(x.PLANS[z])*h9)do z=z-1 end
ba=x.PLANS[z]end
q.plan=ba
local dr=x.foodCost(ba)+(a.fc or 0)local bG=L(a.cash,G(dr));a.fc=L(1,dr-G(dr))
a.cash=a.cash-bG
q.foodSpent=q.foodSpent+bG
aJ=fO[ba]or 31
if ba>=7 then local e=b.Feast and b.Feast.joy(ba)or 4;a.mood=I((a.mood or 60)+e,0,100);a.stress=m(0,(a.stress or 0)-G(e/2))end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aJ=40
elseif bF and j.S(b.hero)and(bF.owed or 0)+2<=bF.weeklyPay*(bF.shiftsDone or 0)/5 then
bF.owed=(bF.owed or 0)+2;aJ=31
q.note=d(-451)elseif j.S(b.hero)and a.satiety<45 then
aJ=26;a.mood=I((a.mood or 60)-4,0,100);a.stress=L(100,(a.stress or 0)+2)q.note=(j.city(b.hero)or{}).class==1 and d(-452)or d(-453)
end
if not bF and not e8 and j.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
q.stopReason=d(-454)
end
a.satiety=I(a.satiety-gs+aJ,0,100)if aJ==0 and a.satiety<30 then
q.stopCode='hunger'q.stopReason=d(-455)end
end
function x.passNight(q,cy)local a=b.person
if not a or not a.alive then return'dead'end
q=q or x.acc or bJ(a)local i,t=b.Items,b.Jobs
f.emit('day_step',a,q)if a.cash<4 and b.Biz then for H,K in ipairs(b.Biz.firms)do if K.cash>=15 then K.cash=K.cash-10;a.cash=a.cash+10;break end end end
gJ(a,q)if i and i.lease then
local hF=(i.lease.weekly or 8)/7.0
i.accrueRentNight()q.rentAccrued=q.rentAccrued+hF
end
local dj=cy or(x.shelterInfo(a))local d0=dj=='open'and j.city(b.hero)if d0 and not d0.ghost and a.cash>=2 then
local eK=d0.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-eK;q.rentAccrued=q.rentAccrued+eK;dj='dorm'q.note=q.note or d(-456)end
local bg=a.health
r.sleepNight(a,dj)if a.alive and a.health<35 and bg>a.health and not q.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
q.stopCode='ill';q.stopReason=d(-457)..y(a.health)..d(-458)
end
local hA,bz,ae=b.future(1)local hJ=b.year
b.day=hA;b.date(bz);b.year=ae;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
q.daysLived=q.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then r.birthday(a)end
if b.year>hJ then f.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if t and t.current then q.earned=q.earned+t.closePayWeek(q)end
f.emit('week_end',a,q)end
if not a.alive then x.die(q);return'dead'end
if q.stopReason then return'paused'end
return'ok'end
x.finishDayEvening=x.passNight
function x.die(q)q=q or{}q.stopReason=d(-459)x.remainingDays,x.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if f.screens.bio_end then b.screen='bio_end'end
end
function x.travel(a7,cy,q)local a=b.person
q=q or bJ(a)a7=m(1,y(a7))local e0=cy=='ride'and 24 or 22
while(b.hour or 8)+a7>=e0 do
a7=a7-(e0-(b.hour or 8))if x.passNight(q,cy)=='dead'then return false,q end
if cy=='ride'then a7=a7-8 end
if a7<=0 then a7=0;break end
end
b.hour=L(22,(b.hour or 8)+m(0,a7))return a.alive,q
end
function x.restDay()local a=b.person
local q=bJ(a)a.stress=m(0,(a.stress or 0)-12)a.mood=I((a.mood or 50)+6,0,100)
local bV=b.Jobs and b.Jobs.current
if bV and b.weekday()<=5 then bV.lastShiftDay=b.elapsed end
return x.passNight(q)end
function x.stepOneDay(q)local a=b.person
if not a or not a.alive then return'dead'end
q=q or bJ(a)f.emit('morning',a,q)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return x.passNight(q,'dorm')end
if(a.illness or 0)>=2 then
q.stopCode='ill'q.sickDays=(q.sickDays or 0)+1
local at=x.passNight(q)if at~='dead'and(a.illness or 0)>=2 then
q.stopReason=d(-460)
return'paused'end
return at
end
local fC=b.weekday()local t=b.Jobs
if t and t.current and fC<=5 and t.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local c=j.Cities()[t.current.cid]if c and#c.cells>2 and a.cash>=1 and j.S(b.hero)==t.current.cid then
a.cash=a.cash-1;q.transitSpent=q.transitSpent+1
end
q.loadToday=t.current.load
local fG,dS=t.workShift(x.tempo)q.daysWorked=q.daysWorked+(fG or 0)if(fG or 0)==0 then q.loadToday=nil end
if dS=='event'and t.pendingEvent then
return'event'elseif type(dS)=='string'then
q.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'q.stopReason=dS
a.stress=m(0,(a.stress or 0)-8)return x.passNight(q)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif fC>=6 then
a.stress=m(0,(a.stress or 0)-12)a.mood=I((a.mood or 50)+6,0,100)end
return x.passNight(q)end
local function bX(q,h_)x.lastReport=q;x.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=f.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif h_ then b.screen='week_report'else
local function n(aO,bg)local w=y(aO-(bg or aO));return(w>=0 and'+'or'')..w end
b.err=q.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..d(-461)..n(a.cash,q.startCash)
..d(-462)..n(a.energy,q.startEnergy)..d(-463)..n(a.satiety,q.startSatiety)..(q.daysWorked>0 and d(-464)or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=j.S(b.hero)and'place'or'map'end
end
end
x.afterTurn,x.newLedger=bX,bJ
function x.resolveShiftChoice(ev)f.tx(function()if ev then ev()end
local q=x.acc or bJ(b.person)x.acc=q
local bP=x.passNight(q)if bP=='paused'or bP=='dead'then bX(q,true);return end
if x.remainingDays>0 then x.advanceTurn()else bX(q,q.daysLived>1)end
end)end
function x.advanceTurn(g7)local a=b.person
if not a then return end
if not a.alive then x.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
f.tx(function()local cV=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bS=g7 or(x.remainingDays>0 and x.remainingDays)or(cV and 7 or 1)local q=x.acc or bJ(a)x.acc=q
b.weekTempo=x.tempo
b.cancel=nil
for n=1,bS do
b.busySub=d(-465)..n..d(-466)..bS
b.pause(6)local bP=x.stepOneDay(q)if bP=='event'then
if bS>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bP=x.passNight(q)else
x.remainingDays=bS-n
b.screen='shift_event'return
end
end
local hN=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bP=='paused'or bP=='dead'or hN then
x.remainingDays=a.alive and m(0,bS-n)or 0
bX(q,true)return
end
if b.cancel then
b.cancel=nil
x.remainingDays=0
if n<bS then q.note=d(-467)end
bX(q,true)return
end
end
x.remainingDays=0
bX(q,bS>1 or q.daysLived>1)end)end
function x.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function gP()local bI=b.Jobs and b.Jobs.pendingEvent
if not bI then b.screen='place';return end
b.header(bI.title)local E=b.wrap(bI.desc,82,442,26)for z,e3 in ipairs(bI.opts)do
b.btn(8,m(250,E+20)+(z-1)*76,464,68,e3[1],function()x.resolveShiftChoice(e3[2])
end)end
end
function x.diagnose(a,s)local hY,fm,cb=x.shelterInfo(a)local bR=x.shiftEnergyCost()local g=j.S(b.hero)if(a.illness or 0)>=1 or(s and s.stopCode=='ill')then
local eR=(a.meds or 0)>0
return{title=d(-468)..r.illName(a.illness),
body=d(-469),btn=eR and d(-470)
or d(-471),act=function()if eR then
f.tx(function()a.meds=a.meds-1;a.illness=m(0,(a.illness or 1)-1);r.heal(a,8)end)else
b.screen='clinic'end
end}end
if hY=='open'and(bR>cb or a.energy<50 or(s and s.stopCode=='exhausted'))then
return{title=d(-472),body=d('07P'..m(32,bR)..'07Q','07R'..m(32,bR)..'07S'),
btn=g and d(-477)or d(-478),act=b.go(g and'housing'or'map'),}end
if(s and s.stopCode=='exhausted')or a.energy<40 or(bR>0 and bR>cb)then
local dy=(x.tempo=='hard')return{title=dy and d(-479)
or d(-480),body=dy
and d('07X'..bR..'07Y'..cb..'07Z','07a'..bR..'07b'..cb..'07c')
or d('07d'..a.energy..'07e','07f'..a.energy..'07g'),btn=dy and d(-491)
or d(-492),act=function()f.tx(function()x.tempo='normal';b.weekTempo='normal'x.restDay()end)end}end
if a.satiety<38 then
return{title=d(-493),body=d('07k'..a.satiety..'07l',
'07m'..a.satiety..'07n'),btn=(g and a.cash>=b.Civic.at(2))and d(-498)..b.dollars(b.Civic.at(2))
or d(-499),act=function()if g and a.cash>=b.Civic.at(2)then
if x.spend(45)then f.tx(function()a.cash=a.cash-b.Civic.at(2);a.satiety=I(a.satiety+42,0,100);a.mood=I((a.mood or 60)+5,0,100)end)end
else
x.foodPlan=m(4,x.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=d('07q'..(a.stress or 0)..'/100)','07r'..(a.stress or 0)..'/100)'),body=d(-502),btn=d(-503),act=b.go('nerves'),}end
return{title=d(-504),
body=d('07v'..fm..', +'..cb..'07w','Sleep ('..fm..', +'..cb..'07x'),
btn=nil,act=nil,}end
function x.balance(a)local H,as,aJ=x.shelterInfo(a)local bG=x.shiftEnergyCost()if a.satiety<25 then aJ=G(aJ*0.65)end
return aJ-bG,as,aJ,bG
end
local function gS(...)return(f.F[4001]or f.cold(4001,function()return d,b,x,y end))(...)end
local function gT()local s=x.lastReport;local a=b.person
if not s then b.screen='deals';return end
s.seen=true
b.header(d(-536)..s.daysLived..d(-537),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local E=78
if s.stopReason then E=b.wrap(s.stopReason,E,444,28,4)+6;b.line(14,E,466,E);E=E+8
elseif s.note then E=b.wrap(s.note,E,444,26,2)+6 end
if b.Habit and not s.usual then s.usual=b.Habit.line()or''end
if(s.usual or'')~=''then E=b.wrap(s.usual,E,444,22,4)+6;b.line(14,E,466,E);E=E+8 end
local b5=a.cash-(s.startCash or a.cash)b.bold(16,E,b.dollars(a.cash)..'  ('..(b5>=0 and'+'or'')..b.dollars(b5)..')',448,26)E=E+38
local aC={}if s.daysWorked>0 then aC[#aC+1]=d(-538)..s.daysWorked end
if s.earned>0 then aC[#aC+1]=d(-539)..b.dollars(s.earned)end
if(s.bizProfit or 0)~=0 then aC[#aC+1]=d(-540)..b.dollars(s.bizProfit)end
if s.foodSpent+s.transitSpent>0 then aC[#aC+1]=d(-541)..b.dollars(s.foodSpent+s.transitSpent)end
if s.rentAccrued>=1 then aC[#aC+1]=d(-542)..b.dollars(y(s.rentAccrued))end
if(s.family or 0)~=0 then aC[#aC+1]=d(-543)..(s.family>0 and'+'or'')..b.dollars(s.family)end
if(s.tax or 0)>0 then aC[#aC+1]=d(-544)..b.dollars(s.tax)end
if#aC>0 then E=b.wrap(table.concat(aC,' · '),E,444,25,3)+6 end
if s.craftId then
local n=r.craftLevel(a,s.craftId)-(s.startCraft or 0)if n>0 then b.text(16,E,r.craftName(s.craftId)..' +'..n..' ('..r.craftLevel(a,s.craftId)..'/100)',448,19);E=E+30 end
end
local function ad(hm,aO,bg,cL)b.text(16,E,hm,130,20)
b.box(150,E+4,180,16)local K=I(y(176*aO/100),0,176)if K>0 then b.ink(152,E+6,K,12)end
local n=y(aO-(bg or aO))b.bold(340,E,y(aO)..(n~=0 and('  '..(n>0 and'+'or'')..n)or'')..(cL and'  !'or''),126,19)E=E+32
end
E=E+4
ad(d(-7),a.health,s.startHealth,a.health<35)
ad(d(-8),a.energy,s.startEnergy,a.energy<25)ad(d(-9),a.satiety,s.startSatiety,a.satiety<35)ad(d(-545),a.stress or 0,s.startStress,(a.stress or 0)>=60)if s.diary and E<420 then E=b.wrap(d(-546)..s.diary,E+6,444,23,4)end
local cn=x.diagnose(a,s)if cn.btn and cn.act and a.alive then
E=b.wrap(cn.body,E+8,444,23,4)+8
b.btn(8,L(E,560),464,60,cn.btn,cn.act)elseif b.Facts and E<510 then b.line(14,E+14,466,E+14);b.wrap(b.Owner.news()or b.Alive.news()or d(-547)..b.Facts.line(),E+24,444,24,4)end
if x.remainingDays>0 and a.alive then
b.btn(8,640,464,58,d(-548)..x.remainingDays,function()x.advanceTurn(x.remainingDays)end)end
b.bottom(function()b.UI.resume()end,d(-549))
end
function x.pack()return table.concat({x.tempo,x.foodPlan,x.remainingDays},':')end
function x.reset()x.tempo,x.foodPlan,x.remainingDays,x.acc,x.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function x.unpack(U)
x.reset()if not U or U==''then return end
local dZ,g8,hP=U:match('^([^:]+):(%d+):(%d+)$')if dZ then x.tempo=dZ;x.foodPlan=tonumber(g8)or 4;x.remainingDays=tonumber(hP)or 0;b.weekTempo=dZ end
end
b.Week=x
f.reg('time_week',{advanceTurn=x.advanceTurn,
stepOneDay=x.stepOneDay,pack=x.pack,unpack=x.unpack,deal_cards=function(aQ)aQ[#aQ+1]={d(-550),b.go('week_plan')}if x.lastReport then aQ[#aQ+1]={d(-551),b.go('week_report')}end
end,screens={shift_event=gP,week_plan=gS,week_report=gT,},})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aM,ao=b.L,b.esc,b.unesc,b.roll
local j,k,F,r=b.World,b.Civic,b.Know,b.Hero
local cf={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local gg={{72,0,2100,2,{'08e','08e'},2},{73,1908,1931,2,{'08f','08f'},2},{74,0,2100,3,{'08g','08g'},2},{75,0,2100,3,{'08g','08g'},2},
{76,0,2100,1,{'08h','08h'},1,'water'},{77,0,2100,2,{'08h','08h'},1,'water'},{78,1830,2100,1,{'08i','08i'},1,'ore'},{79,1830,2100,1,{'08i','08i'},2,'ore'},
{80,1860,2100,3,{'08j','08j'},2},{81,1840,2100,1,{'08k','08k'},1,'station'},{82,1850,2100,1,{'08l','08l'},2,'farm'},{83,1880,2100,1,{'08m','08m'},2,'farm'},{84,0,2100,2,{'08n','08n'},1},{85,1907,2100,2,{'08o','08o'},1},{86,1900,2100,2,{'08p','08p'},1},{87,0,2100,3,{'08q','08q'},2},
{88,0,2100,1,{'08r','08r'},1},{89,0,2100,2,{'08s','08s'},1},{90,0,1985,2,{'08t','08t'},1},{91,1924,2100,2,{'08u','08u'},2},{92,0,1990,1,{'08v','08v'},1,'water'},{93,0,2100,2,{'08w','08w'},1},{94,0,2100,1,{'08x','08x'},1},{95,1870,2100,2,{'08y','08y'},2,'ore'},
{96,1860,2100,3,{'08z','08z'},2},{97,1925,2100,3,{'08z','08z'},2},{98,1840,2100,2,{'08+','08+'},2},{99,1870,2100,2,{'08-','08-'},2},{100,1890,2100,2,{'090','090'},2},{101,1905,2100,3,{'091','091'},2},{102,1920,2100,3,{'092','092'},2},{103,1930,2100,2,{'093','093'},2},
{104,1900,2100,3,{'094','094'},2},{105,1900,2100,3,{'095','095'},2},{106,0,2100,2,{'096','096'},1},{107,1985,2100,2,{'097','097'},1},{108,0,2100,2,{'098','098'},1},{109,1880,2100,3,{'096','096'},1},{110,1890,2100,2,{'099','099'},1},{111,1950,2100,2,{'09A','09A'},2},
{112,1988,2100,2,{'09B','09B'},2},{113,2008,2100,3,{'09C','09C'},2},{114,0,2100,2,{'09D','09D'},2},{115,0,2100,2,{'09E','09E'},2},{116,0,2100,1,{'09F','09F'},1},{117,0,2100,1,{'09F','09F'},1},{118,0,2100,2,{'09F','09F'},2},{119,0,2100,2,{'09G','09G'},2},{120,0,2100,3,{'09G','09G'},2},
{69,0,2100,1,{'09H','09H'},2,'plant'},{70,0,2100,1,{'09H','09H'},2,'plant'},{71,0,2100,2,{'09H','09H'},2,'plant'},{25,1892,2100,2,{'09I','09I'},1},{26,1892,2100,1,{'09I','09I'},1},{27,1905,2100,2,{'09J','09J'},2},
{28,1880,2100,2,{'09K','09K'},1},{29,1880,2100,1,{'09K','09K'},1},{30,1890,2100,2,{'09K','09K'},1},{31,0,1938,1,{'09L','09L'},1},{32,1912,2100,1,{'09M','09M'},1},{33,1914,2100,2,{'09N','09N'},1},{34,1912,2100,1,{'09O','09O'},1},
{35,1840,1975,1,{'08k','08k'},1,'station'},{36,1840,2100,1,{'08k','08k'},1,'station'},{37,0,2100,1,{'09P','09P'},1},{38,0,2100,1,{'09Q','09Q'},1},{39,0,2100,3,{'096','096'},1},
{40,0,2100,1,{'09R','09R'},1},{41,0,2100,1,{'09R','09R'},1},{42,0,2100,2,{'09S','09S'},2},{43,1950,2100,3,{'09S','09S'},1},{64,0,2100,3,{'09T','09T'},2},
{44,1920,2100,2,{'09U','09U'},1},{45,1895,1985,2,{'09V','09V'},2},{46,1926,1990,1,{'09W','09W'},2},{47,1956,2100,2,{'09X','09X'},2},{48,1908,2100,2,{'08f','08f'},1},{49,1865,2100,2,{'09Y','09Y'},2},{50,0,2100,1,{'09Z','09Z'},1},{51,1800,2100,1,{'09a','09a'},1,10},
{52,1850,2100,2,{'09b','09b'},1,11},{53,1850,2100,1,{'09c','09c'},2,4},{54,0,2100,1,{'09d','09d'},1,3},{55,1860,2100,1,{'09d','09d'},2,3},{56,0,2100,2,{'09e','09e'},2},{57,1890,2100,2,{'09f','09f'},2},{58,1965,2100,3,{'09g','09g'},2},{59,1992,2100,2,{'09h','09h'},2},{60,1925,2100,2,{'09i','09i'},2,'air'},
{61,0,2100,1,{'09j','09j'},1,'ore'},{62,0,2100,1,{'09k','09k'},1,'water'},{63,0,2100,1,{'09l','09l'},1,'wood'},{65,0,2100,2,{'09m','09m'},2},{66,0,2100,1,{'09n','09n'},1},{67,1870,2100,2,{'09o','09o'},2,4},{68,1900,2100,2,{'09p','09p'},2},
}local function ic(c,ad)if not ad then return true end
if ad=='plant'then return(c.now or 0)>0 end
if type(ad)=='number'then return c.services and c.services[ad]and c.services[ad].open>0 end
if ad=='station'then return c.station end
if ad=='air'then return c.air end
for H,h in ipairs(c.cells)do
if ad=='ore'and j.oreAt(h)or ad=='wood'and j.B(h)==1 or ad=='farm'and(j.farmAt(h)or c.class==1)then return true end
for n=1,6 do
local C=j.near(h,n)if C and(ad=='farm'and j.farmAt(C)or ad=='ore'and j.oreAt(C)or ad=='water'and j.W(C)~=nil or ad=='wood'and j.B(C)==1 and j.W(C)==nil)then return true end
end
end
return false
end
local fP={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local t={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function t.role(Q)return cf[Q]or cf[1]end
function t.craftForCityPlant(c)return fP[c and c.items and c.items[1]or 1]or 3 end
function t.grade(e)return(e<=1 and e or 1+(e-1)*0.5)*0.85 end
function t.effectivePay(a,go,aG)local eq=r.craftWageBonusPct(a,aG)return y(go*(1.0+eq/100.0)),eq
end
function t.tierLabel(dX)if dX>=4 then return d(-628)
elseif dX==3 then return d(-629)elseif dX==2 then return d(-630)else return d(-631)end
end
function t.listVacancies(g,eu,fb)local c=j.Cities()[g]
if not c or c.ghost then return{}end
local eo=k.meanWeeklyWage(c)if not eo then return{}end
local a=b.person
local aX=k.econState and k.econState(c)or{id='stable',mult=1.0,ratio=0.85}local hZ=((c.d and c.d.jobs>c.d.work)and 1.08 or 1.0)*(aX.mult or 1.0)*k.payLevel(c)
local fD=G((b.elapsed or 0)/7)local bj={}local gL=b.Items and m(3,y((b.Items.weeklyRoomRent(c)or 6)*0.65))or 5
local g5=math.ceil((18*k.living(c)+gL+(#c.cells>2 and 5 or 0))*1.1)local function af(fg,gZ,gB,gD,et)
if eu and eu~=et then return end
local s=cf[fg]if s[3]>1 and b.Days and b.Days.shut(g)then return end
local aG=gB or s[10]local fc=m(g5+(s[3]-1)*4,y(eo*t.grade(s[6])*hZ))local im,gn=t.effectivePay(a,fc,aG)
bj[#bj+1]={cid=g,roleId=fg,craftId=aG,tier=s[3],cat=et,title=gD or d(s[4],s[5]),employer=gZ,basePay=fc,weeklyPay=im,bonusPct=gn,reqEdu=s[7],load=s[8],thresh=s[9]}end
if c.class==1 or j.farmAt(c.cells[1])then af(1,d(-632),8,nil,1)end
if j.B(c.cells[1])==3 or c.class>=2 then
af(3,d(-633),1,d(-634),1)end
if c.services and c.services[18]and c.services[18].open>0 then af(2,d(-635),10,nil,1)end
if c.business and c.business[19]and c.business[19].open>0 then
local H,fq=k.shopProfile(c,1)af(4,fq,9,nil,1)if c.class>=2 then af(6,fq,9,nil,1)end
end
if c.now>0 then
local a6=t.craftForCityPlant(c)local bO=j.product(c,1)..' №1'af(3,bO,a6,r.craftName(a6)..d(-636),1)
af(5,bO,a6,r.craftName(a6),1)if c.now>=2 then af(7,bO,a6,nil,1)end
end
if c.class>=2 or c.now>0 then
af(10,d(-637),11,nil,2)af(20,d(-638),15,nil,2)end
if c.now>0 then
local bO=j.product(c,1)..' №1'
af(11,bO,11,nil,2)if c.now>=2 then af(8,bO,6,nil,2);af(9,bO,6,nil,2)end
if c.class>=3 then af(12,d(-639),11,nil,2)end
end
if c.services and c.services[3]and c.services[3].open>0 then
af(13,d(-640),12,nil,2)
af(14,d(-640),12,nil,2)if c.class>=3 then af(15,d(-640),12,nil,2)end
end
if c.services and c.services[1]and c.services[1].open>0 then
af(16,d(-641),13,nil,2)
end
if c.services and c.services[2]and c.services[2].open>0 then
af(17,d(-642),13,nil,2)end
if c.class>=2 then
af(18,d(-643),14,nil,2)if c.class>=3 then af(19,d(-644),14,nil,2)end
end
af(21,d(-645),16,nil,3)if c.class>=2 then
af(22,d(-646),16,nil,3)af(23,d(-647),16,nil,3)end
if c.class>=3 then
af(24,d(-648),16,nil,3)
end
local hw=G((b.elapsed or 0)/28)for e,p in ipairs(gg)do
if b.year>=p[2]and b.year<=p[3]and c.class>=p[4]and ic(c,p[7])and(fb or ao(g*29+p[1],hw+61,100)<=(c.class>=3 and 50 or 42))then
af(p[1],d(p[5][1],p[5][2]),nil,nil,p[6])end
end
if fb or aX.id=='boom'then return bj end
local M={}local hM=y((aX.ratio or 0.8)*100)for a8,v in ipairs(bj)do
local u=ao(g*43+v.roleId*7+a8,fD+301,100)if u<=hM then M[#M+1]=v end
end
if#M==0 and#bj>0 and(c.now or 0)>0 then
M[1]=bj[(fD%#bj)+1]
end
return M
end
function t.findRegionalLeads(...)return(f.F[4002]or f.cold(4002,function()return k,t,b,j,G,m,L end))(...)end
function t.findPromotion(...)return(f.F[4003]or f.cold(4003,function()return t,b end))(...)end
function t.evaluate(a,X)if b.Politics and(b.Politics.mayorCid or 0)>0 then
return false,0,d(-649)end
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return false,0,d(-650)end
if(a.health or 90)<f.cfg.healthHeavyLock and X.load==3 then
return false,0,d(-651)end
if b.Maim then local cL=b.Maim.unfit(a,X.roleId,X.craftId,X.load);if cL then return false,0,d(-652)..cL..'.'end end
if(a.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,d(-653)end
if(a.edu or 1)<X.reqEdu then
local hB=X.reqEdu==4 and d(-654)
or X.reqEdu==3 and d(-655)or d(-656)return false,0,d(-652)..hB
end
local ad=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local fl=(a.weeksExp or 0)+m(0,r.age(a)-22)*26
if fl<ad then
return false,0,d(-657)..(ad-fl)end
local gA=r.craftLevel(a,X.craftId or 3)local hj=r.brainy(X.craftId)and((a.stats and a.stats[4]or 5)*2)or(X.load or 1)>=3 and(a.stats and a.stats[1]or 5)or(a.stats and a.stats[3]or 5)
local h0=L(35,y(m(a.skills and a.skills.work or 5,gA)*0.5)+hj)local av=L(25,(a.weeksExp or 0)*3)local gV=L(15,((a.edu or 1)-1)*5)local c1=(a.hasRec and 15 or 0)if a.vet and a.vet.w==1 and(X.craftId==24 or X.craftId==16)then c1=c1+8 end
local gu=I((a.stats and a.stats[5]or 5)*2-4,0,16)+I(G(b.Odds.fame(X.cid)/10),-8,6)
local dW=ao(X.cid*31+X.roleId,(b.elapsed or 0)+500,8)-4
if r.trait(a,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(b.elapsed or 0)-(b.Past and b.Past.freed or 0)<1095 then
return false,0,d(-658)
end
local dJ=X.craftId==9 or r.brainy(X.craftId)local fs=(dJ and b.Items and b.Items.hasItem(4))and 6 or 0
local a1=b.Goods and L(4,b.Goods.bonus('job'))or 0
if dJ and(a.weeksExp or 0)<26 then
if r.trait(a,'scar')then a1=a1-5 end
if r.trait(a,'deaf')and not(b.Items and b.Items.hasItem(16))then a1=a1-6 end
if r.trait(a,'record')then a1=a1-8 end
elseif r.trait(a,'record')and(a.weeksExp or 0)<26 then a1=a1-4 end
local aD=h0+av+gV+c1+gu+dW+fs+a1
if X.thresh>0 and aD<X.thresh then
local dY=c1==0 and d(-659)or av<12 and d(-660)or d(-661)
if dJ and fs==0 then dY=dY..d(-662)end
return false,aD,d(-663)..aD..d(-664)..X.thresh..'. '..dY..'.'end
return true,aD,d(-665)
end
function t.begin(a,g,hH)if b.noJob or t.current or b.rollHero(100)>hH then return false end
local ag,d_
for H,X in ipairs(t.listVacancies(g,nil,true))do
if X.tier<=3 and t.evaluate(a,X)then
local C=r.craftLevel(a,X.craftId or 3)*2+(a.lastCraft==X.craftId and 30 or 0)+X.tier*4+b.rollHero(22)-(a.familyTier==3 and(a.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not d_ or C>d_ then ag,d_=X,C end
end
end
if not ag then return false end
local C=4+b.rollHero(I((r.age(a)-17)*12,6,180))t.current={cid=ag.cid,roleId=ag.roleId,craftId=ag.craftId or 3,posTitle=ag.title,tier=ag.tier or 1,employer=ag.employer,basePay=ag.basePay or ag.weeklyPay,
weeklyPay=ag.weeklyPay,hireDay=(b.elapsed or 0)-C*7,shiftsDone=0,weeksWorked=C,load=ag.load,leaveUntil=0,idle=0,raises=0}a.job,a.jobTitle=ag.roleId,ag.title..' · '..ag.employer
if C>=26 then a.hasRec=true end
F.record(g,'jobs',ag.title..' $'..ag.weeklyPay..d(-369),ag.employer,true)
b.log(d(-666),d(-667)..ag.title..' ('..ag.employer..', $'..ag.weeklyPay..d(-668))return true
end
function t.apply(...)return(f.F[4004]or f.cold(4004,function()return f,t,F,d,b end))(...)end
function t.quit(hW)local o=t.current;local a=b.person
if not o or not a then return 0 end
if not hW and b.EduLaw and b.EduLaw.onJobQuit then b.EduLaw.onJobQuit()end
local eF=y(o.weeklyPay*L(5,o.shiftsDone or 0)/5)a.cash=a.cash+eF
t.current=nil
a.job=nil;a.jobTitle=nil
t.pendingEvent=nil
b.dirty=true
return eF
end
function t.guardLeaveTown(bH,e9)local o=t.current
local gI=bH and j.S(bH)or nil
if not o or gI==o.cid or(b.elapsed or 0)<(o.leaveUntil or 0)then
return e9()end
t.leaveCallback=e9
t.leaveDestName=j.shortPlace(bH)b.err=nil
b.screen='job_leave'return false
end
local function gN(...)return(f.F[4005]or f.cold(4005,function()return f,t,d,b,L,y end))(...)end
function t.workShift(dV)
local o=t.current;local a=b.person
if not o or not a then return 0,false end
if o.lastShiftDay==b.elapsed then return 0,nil end
if b.Trip and b.Trip.away()and not b.Trip.cur.f then return b.Trip.shift(),nil end
if(b.elapsed or 0)<(o.leaveUntil or 0)and j.S(b.hero)~=o.cid then
return 0,nil
end
local c=j.Cities()[o.cid]if not c or c.ghost or j.S(b.hero)~=o.cid then
t.quit()return 0,d(-689)end
o.lastShiftDay=b.elapsed
if((a.chronic or 0)>0 or r.trait(a,'lungs'))and o.load==3 and b.rollHero(100)<=10 then
a.illness=m(a.illness or 0,1)return 0,d(-690)end
local b_=(o.load==1 and 3 or o.load==2 and 5 or 7)+(dV=='hard'and 2 or 0)local c7=b_*8-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(o)or 0)
if r.trait(a,'lame')and o.load>=2 then c7=c7+6 end
if a.energy-c7<f.cfg.energyStop then
return 0,d(-691)end
a.energy=m(0,a.energy-c7)a.stress=I((a.stress or 0)+(dV=='hard'and 12 or 6)+((o.tier or 1)>=3 and 2 or 0),0,100)
local ha=(a.stress or 0)>=f.cfg.burnoutStress and 0.5 or(dV=='mentor'and 1.5 or 1.0)local aF=o.craftId or 3
local ia=b.Items and((aF<=7 and b.Items.hasItem(5))or(aF==6 and b.Items.hasItem(6)))and 1 or 0
local az=r.craftLevel(a,aF)local aJ=m(1,y(2*ha))+ia
if az>=40 and b.rollHero(100)>(az>=70 and 30 or 55)then aJ=0 end
r.gainCraft(a,aF,aJ)o.weeklyPay=t.effectivePay(a,o.basePay or o.weeklyPay,o.craftId or 3)o.shiftsDone=(o.shiftsDone or 0)+1
if(o.craftId==15 or o.craftId==16)and b.Politics and b.Politics.addFame then
b.Politics.addFame(o.cid,o.roleId==23 and 2 or 1)end
b.hour=L(22,(b.hour or 8)+8)local bM=b.elapsed or 0
if b.weekday()==3 and not t.pendingEvent and(bM-(t.lastEventDay or-30))>=20 and b.rollHero(100)<=40 then
t.lastEventDay=bM
local b0=m(5,y(o.weeklyPay*0.16))
local b1=m(2,y(b0*0.5))local bq=(((t.lastEventIdx or 1)-1+b.rollHero(8))%9)+1
t.lastEventIdx=bq
if bq==1 then
t.pendingEvent={title=d(-692),desc=d('0Ar'..o.employer..'0As'..b0..'0At',
'0Au'..b0..'0Av'),opts={{d('0Aw'..b0..', -'..(b_*2)..'0Ax','0Ay'..b0..'0Az'),function()
f.tx(function()a.cash=a.cash+b0;a.energy=m(0,a.energy-b_*2);b.hour=20
a.stress=I((a.stress or 0)+7,0,100);a.hasRec=true;t.pendingEvent=nil
end)end},{d('0A+'..b1..'0A-','0B0'..b1..'0B1'),function()
f.tx(function()a.cash=a.cash+b1;a.energy=m(0,a.energy-b_)a.stress=I((a.stress or 0)+3,0,100);t.pendingEvent=nil
end)end},{d(-706),function()f.tx(function()t.pendingEvent=nil end)
end},}}elseif bq==2 then
t.pendingEvent={title=d(-707),desc=d('В '..o.employer..'0B4','0B5'),
opts={{d(-710),function()f.tx(function()r.gainCraft(a,o.craftId or 3,4);a.hasRec=true
a.stress=I((a.stress or 0)+5,0,100);t.pendingEvent=nil
end)
end},{d(-711),function()f.tx(function()r.gainCraft(a,o.craftId or 3,2);t.pendingEvent=nil end)end},{d(-712),function()f.tx(function()t.pendingEvent=nil end)
end},}}elseif bq==3 then
local co=m(4,y(o.weeklyPay*0.12))t.pendingEvent={title=d(-713),desc=d('0BA'..co..'0BB',
'0BC'..co..'0BD'),opts={{d('0BE'..b1..')','0BF'..b1..')'),function()
f.tx(function()a.energy=m(0,a.energy-14);a.cash=a.cash+b1
r.gainCraft(a,o.craftId or 3,3);t.pendingEvent=nil
end)end},{d(-720),function()f.tx(function()a.stress=I((a.stress or 0)+4,0,100);t.pendingEvent=nil end)
end},{d('0BH'..co..')','0BI'..co..')'),function()f.tx(function()if b.rollHero(100)<=55 then a.cash=m(0,a.cash-co)end
t.pendingEvent=nil
end)end},}}elseif bq>=5 then
local function aI(c)
return function()f.tx(function()a.cash=m(0,a.cash+(c.cash or 0));a.energy=I(a.energy+(c.en or 0),0,100)a.stress=I((a.stress or 0)+(c.st or 0),0,100);a.mood=I((a.mood or 60)+(c.mood or 0),0,100)a.health=I(a.health+(c.hp or 0),1,100)if c.skill then r.gainCraft(a,o.craftId or 3,c.skill)end
if c.rec then a.hasRec=true end
if c.fame and b.Politics then b.Politics.addFame(o.cid,c.fame)end
if c.trust then for H,h in ipairs(F.contacts)do if h.cid==o.cid then h.trust=I((h.trust or 20)+c.trust,0,100)end end end
t.pendingEvent=nil
end)end
end
local hf=o.load>=2
local fN={[5]={d(-723),d(-724),{d(-725),aI{st=6,trust=6,cash=3}},
{d(-726),aI{cash=4,trust=-3}},{d(-727),aI{st=3}}},[6]={hf and d(-728)or d(-729),d(-730),
{d(-731),aI{en=-16,rec=true,trust=5}},{d(-732),aI{en=-6,trust=4}},{d(-733),aI{trust=-4}}},
[7]={d(-734),d(-735),{d(-736),aI{fame=6,st=8}},
{d(-737),aI{st=2}},{d(-738),aI{cash=5,trust=-3}}},[8]={d(-739),d(-740),
{d(-741),aI{cash=-3,en=-10,st=-12,mood=8,trust=5}},{d(-742),aI{cash=-3,st=-5,trust=2}},
{d(-743),aI{en=6,trust=-1}}},[9]={d(-744),d(-745),
{d(-746),aI{en=-12,skill=5}},{d(-747),aI{en=-5,skill=2,trust=2}},{d(-748),aI{}}},
}local V=fN[bq]t.pendingEvent={title=V[1],desc=V[2],opts={V[3],V[4],V[5]}}else
t.pendingEvent={title=d(-749),desc=d('0Bk'..o.employer..'0Bl',
'0Bm'..o.employer..'0Bn'),opts={{d(-754),function()f.tx(function()a.energy=m(0,a.energy-12)
if(o.raises or 0)<3 then o.basePay=(o.basePay or o.weeklyPay)+3;o.raises=(o.raises or 0)+1 end
o.weeklyPay=t.effectivePay(a,o.basePay,o.craftId or 3)b.log(d(-755),d('0Bq'..o.weeklyPay..'0Br','0Bs'..o.weeklyPay..'/wk!'))
t.pendingEvent=nil
end)end},{d(-759),function()f.tx(function()a.mood=I((a.mood or 60)+8,0,100)for H,h in ipairs(F.contacts)do if h.cid==o.cid then h.trust=I((h.trust or 20)+6,0,100)end end
t.pendingEvent=nil
end)end},{d(-760),function()f.tx(function()t.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function t.closePayWeek(q)local o=t.current;local a=b.person
if not o or not a then return 0 end
local a9=b.weekTempo=='hard'and 1.15 or b.weekTempo=='mentor'and 0.90 or 1.0
local dq=o.shiftsDone or 0
local an=y(o.weeklyPay*L(6,dq)/5*a9)if an>0 and b.EduLaw and b.EduLaw.garnish then an=an-b.EduLaw.garnish(an)end
an=m(0,an-(o.owed or 0));o.owed=nil
a.cash=a.cash+an
o.shiftsDone=0
if dq==0 then
if(b.elapsed or 0)-(o.hireDay or 0)>=6 and(b.elapsed or 0)>(o.leaveUntil or 0)then
o.idle=(o.idle or 0)+1
if o.idle>=2 then
b.log(d(-666),d('0Bv'..o.employer..'.','0Bw'..o.employer..'.'))
if q then q.stopReason=d(-763)end
t.quit()end
end
return an
end
o.idle=0
if dq<3 then return an end
o.weeksWorked=(o.weeksWorked or 0)+1
a.weeksExp=(a.weeksExp or 0)+1
if o.weeksWorked%4==0 then a.hasRec=true end
if a.stats then
local e=o.load==3 and 1 or o.load==2 and 2 or((o.craftId or 0)==16 or(o.craftId or 0)==15)and 5 or r.brainy(o.craftId)and 4 or 3
local au=a.stats[e]or 5
b.Odds.xp(3);b.Odds.grow(e,au<5 and 16 or au<7 and 8 or 4)end
if o.weeksWorked==4 then
F.addContact(d(-764)..k.mayor({originId=o.cid+3}),o.employer,o.cid,10)end
if b.Events and b.Events.onPayWeek then b.Events.onPayWeek(o,q)end
return an
end
local function gO(...)return(f.F[4006]or f.cold(4006,function()return f,k,r,t,d,b,j,G,L end))(...)end
function t.pack()local o=t.current
if not o then return''end
return table.concat({o.cid,o.roleId,aH(o.employer),o.weeklyPay,o.hireDay,o.shiftsDone,
o.weeksWorked,o.load,o.craftId or 3,o.basePay or o.weeklyPay,aH(o.posTitle or''),o.tier or 1,o.leaveUntil or 0},':')end
function t.unpack(U)t.current=nil;t.pendingEvent=nil;t.leaveCallback=nil
if not U or U==''then return end
local a={}for w in(U..':'):gmatch('([^:]*):')do a[#a+1]=w end
if#a>=8 and a[1]~=''then
local fe=tonumber(a[2])or 1
local s=cf[fe]or cf[1]local e6=(a[11]and a[11]~='')and aM(a[11])or d(s[4],s[5])t.current={cid=tonumber(a[1]),roleId=fe,employer=aM(a[3]),weeklyPay=tonumber(a[4]),hireDay=tonumber(a[5]),shiftsDone=tonumber(a[6]),
weeksWorked=tonumber(a[7]),load=tonumber(a[8]),craftId=tonumber(a[9])or s[10]or 3,basePay=tonumber(a[10])or tonumber(a[4]),posTitle=e6,tier=tonumber(a[12])or s[3]or 1,leaveUntil=tonumber(a[13])or 0,}if b.person then
b.person.job=t.current.roleId
b.person.jobTitle=e6..' · '..t.current.employer
end
end
end
b.Jobs=t
f.reg('jobs_career',{workShift=t.workShift,closePayWeek=t.closePayWeek,quit=t.quit,guardLeaveTown=t.guardLeaveTown,pack=t.pack,extra=function()local o=t.current or{}
return{ed=t.lastEventDay,ei=t.lastEventIdx,sd=o.lastShiftDay,idle=o.idle,raises=o.raises,ow=o.owed}end,setExtra=function(w)t.lastEventDay,t.lastEventIdx=w.ed or-30,w.ei or 0
if t.current then t.current.lastShiftDay,t.current.idle,t.current.raises=w.sd,w.idle or 0,w.raises or 0;t.current.owed=w.ow end
end,unpack=t.unpack,deal_cards=function(aQ)if t.current then
aQ[#aQ+1]={(t.current.posTitle or d(-666))..': $'..t.current.weeklyPay..d(-799)..t.current.shiftsDone..'/5)',b.go('jobs')}end
end,screens={jobs=gO,job_leave=gN},
})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,aH,aM,ao=b.L,b.esc,b.unesc,b.roll
local j,k,F,r,bi=b.World,b.Civic,b.Know,b.Hero,b.Store
local P={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function ff(bL)local ag=0
for n=1,6 do
local ct=j.near(bL,n)local s=ct and j.road(bL,ct)if s then
local aU=type(s)=='number'and j.Roads()[s]or type(s)=='table'and s or nil
local ew=aU and(tonumber(aU[3])or 1)or 1
if ew>ag then ag=ew end
end
end
return ag
end
local function dL(...)return(f.F[4007]or f.cold(4007,function()return F,bi,P,b,j end))(...)end
P.ride=dL
local function hl(bL)if j.W(bL)~=nil then return true end
for n=1,6 do
local ct=j.near(bL,n)if ct and j.W(ct)~=nil then return true end
end
return false
end
function P.syncHere()local hc=b.Items and b.Items.hasItem(8)or false
local eQ=false
local el=false
if P.activeVid>0 then
local v=P.getVehicle(P.activeVid)
if not v or v.hex~=b.hero then P.activeVid=0 end
end
for H,v in ipairs(P.vehicles)do
if v.hex==b.hero then
if P.activeVid==0 and v.cond>0 then P.activeVid=v.id end
if v.kind=='boat'and v.cond>0 then eQ=true end
if v.id==P.activeVid and v.cond>0 then
if v.kind=='car'and(v.fuel or 0)>0 then el=true end
end
end
end
b.boat=hc or eQ
b.car=el
end
function P.getVehicle(ij)for H,v in ipairs(P.vehicles)do if v.id==ij then return v end end
return nil
end
function P.vehiclesAt(bL)
local M={}for H,v in ipairs(P.vehicles)do if v.hex==bL then M[#M+1]=v end end
return M
end
function P.cargoBonus()local v=P.getVehicle(P.activeVid)if not v or v.hex~=b.hero or v.cond<=0 then return 0,0 end
if P.spec and v.m then local O=P.spec(v);return O[11],O[12]end
if v.kind=='car'then return 120,180 end
if v.kind=='cart'then return 60,90 end
if v.kind=='boat'then return 50,80 end
return 0,0
end
function P.buyVehicle(...)return(f.F[4008]or f.cold(4008,function()return f,d,P,b,j,m end))(...)end
function P.refuelOrRepair(...)return(f.F[4009]or f.cold(4009,function()return f,d,P,b,L end))(...)end
function P.driveTo(bH)return b.Way.start('ride',bH)end
P.roadClass,P.shore=ff,hl
function P.listTickets(...)return(f.F[4010]or f.cold(4010,function()return d,b,j,m,ao,y end))(...)end
function P.buyTicket(...)return(f.F[4011]or f.cold(4011,function()return f,d,b,j,m,L,dL,ao end))(...)end
function P.checkHitchhike(...)return(f.F[4012]or f.cold(4012,function()return r,d,P,b,j,I,m,ff,ao end))(...)end
local function hb(bH,bx)
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(bH,bx)else bx()end
end
local function gR(...)return(f.F[4013]or f.cold(4013,function()return f,r,d,P,b,j,hb,m,L,dL end))(...)end
function P.tripOptions(ip)P.syncHere()local v=P.getVehicle(P.activeVid)if v and v.hex==b.hero and v.cond>0 then
local bz=d(-855)..P.name(v)
b.btn(8,L(600,ip+8),464,62,bz,function()local fh=function()local hI,Y=P.driveTo(b.sel)if not hI then b.err=Y end
end
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(b.sel,fh)else fh()end
end)return true
end
end
function P.pack()
local d6={}for H,v in ipairs(P.vehicles)do
d6[#d6+1]=table.concat({v.id,v.kind,v.hex,v.cond,v.fuel or 0},':')end
return P.activeVid..'|'..table.concat(d6,',')..'|'end
function P.unpack(U)P.vehicles,P.activeVid={},0
if not U or U==''then return end
local gl,ik=U:match('^(%d+)|([^|]*)|(.*)$')P.activeVid=tonumber(gl)or 0
for a3 in(ik or''):gmatch('[^,]+')do
local Q,dA,dx,dm,g6=a3:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if Q then
P.vehicles[#P.vehicles+1]={id=tonumber(Q),kind=dA,hex=tonumber(dx),cond=tonumber(dm),fuel=tonumber(g6)}
end
end
P.syncHere()end
b.Transit=P
f.reg('transit',{syncHere=P.syncHere,cargoBonus=P.cargoBonus,tripOptions=P.tripOptions,pack=P.pack,unpack=P.unpack,screens={transit=gR,},})
end
do
local b=f.V
local G,L,m,y,I=f.math.fl,f.math.min,f.math.max,f.math.round,f.math.clamp
local d,ao=b.L,b.roll
local j,k,F,r=b.World,b.Civic,b.Know,b.Hero
local l={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function l.getFame(g)return(g and l.fame[g])or 0 end
function l.addFame(g,bZ)if not g then return 0 end
if(bZ or 1)>1 and b.Odds and b.Odds.has('name')then bZ=y(bZ*1.5)end
l.fame[g]=I((l.fame[g]or 0)+(bZ or 1),-100,100)return l.fame[g]end
function l.ensureCityGov(...)return(f.F[4014]or f.cold(4014,function()return l,b,j,I,m,y end))(...)end
function l.changeApproval(g,bZ)l.ensureCityGov(g)l.approval[g]=I((l.approval[g]or 55)+bZ,0,100)return l.approval[g]end
l.YEAR=312
function l.flow(g)local c=j.Cities()[g]local c8=k.meanWeeklyWage(c)or 25
local fF=m(60,c.d and c.d.work or 0)local an=1.0*fF*c8
local bb=1.0*(c.turnover or 0)/l.YEAR
return{wage=c8,work=fF,pay=an,sales=bb,people=an*0.06,firms=L(bb*0.025,an*0.06),land=an*0.01}end
function l.base(g)local K=l.flow(g);return m(400,y(K.people+K.firms+K.land))end
function l.k(g)return m(6,160*(l.base(g)/80000)^0.85)end
function l.big(g,C)if C==0 then return 0 end
local v,O=math.abs(C)*l.k(g),1
while v/O>=100 do O=O*10 end
return y(v/O)*O*(C<0 and-1 or 1)end
function l.cityBudgetNumbers(...)return(f.F[4015]or f.cold(4015,function()return l,b,j,m,y end))(...)end
function l.mayorSalary()if l.mayorCid<=0 then return 0 end
local c=j.Cities()[l.mayorCid]if not c or c.ghost then return 0 end
return m(40,y((k.meanWeeklyWage(c)or 25)*2.0))end
function l.pollSupport(...)return(f.F[4016]or f.cold(4016,function()return r,F,l,b,j,I,G,m,L,y end))(...)end
function l.giveSpeech(...)return(f.F[4017]or f.cold(4017,function()return f,r,d,l,b,G,m end))(...)end
function l.runCampaignAds(...)return(f.F[4018]or f.cold(4018,function()return f,r,d,l,b,j end))(...)end
function l.runForMayor(...)return(f.F[4019]or f.cold(4019,function()return f,d,l,b,j,I,ao end))(...)end
function l.adjustTax(...)return(f.F[4020]or f.cold(4020,function()return f,d,l,b,I end))(...)end
function l.mayorDecree(...)return(f.F[4021]or f.cold(4021,function()return f,k,d,l,b,j,L end))(...)end
local function gw(c,n)local g=c.id or 0
if g==0 then for z,h in ipairs(j.Cities())do if h==c then g=z;break end end end
local D=l.acts[g]if not D then return end
for H,e in ipairs({'care','clean','safe'})do
if D[e]then n[e]=I((n[e]or 5)+D[e][1],0,10)end
end
if D.care and c.services[3]then c.services[3].open=m(1,c.services[3].open)end
if D.safe and c.services[4]then c.services[4].open=m(1,c.services[4].open)end
if D.edu then for O=1,2 do if c.services[O]then c.services[O].open=m(1,c.services[O].open)end end end
end
local function fd(a,q,dE,bD)l.mayorCid=0;a.jobTitle=nil
l.lastActionMsg=dE
b.log(bD,dE)if q then q.stopReason=dE end
end
local function h1(a,q)local ck=false
for g,D in pairs(l.acts)do
for e,v in pairs(D)do
v[2]=v[2]-1
if v[2]<=0 then D[e]=nil;ck=true end
end
if not next(D)then l.acts[g]=nil end
end
local g=l.mayorCid
local c=g>0 and j.Cities()[g]if g>0 and(not c or c.ghost)then l.mayorCid=0;g=0 end
if g<=0 then if ck then k.refresh()end;return end
local dU,a_,ax=l.ensureCityGov(g)local H,H,hC=l.cityBudgetNumbers(g)a_=a_+hC
if dU>=16 then ax=ax-5
elseif dU>=13 then ax=ax-2
elseif dU<=6 then ax=ax+2 end
if b.Mayor then
l.approval[g]=ax
ax=ax+b.Mayor.week(a,g,q)if l.mayorCid~=g then return end
end
if a_<0 then
ax=ax-6
local D=l.acts[g]or{};l.acts[g]=D
D.clean={m(-4,(D.clean and D.clean[1]or 0)-1),12};ck=true
l.lastActionMsg=d('0Dy'..b.dollars(a_)..'0Dz','0D+'..b.dollars(a_)..'0D-')
b.log(d(-882),l.lastActionMsg)else
local bI=b.rollHero(100)if bI<=8 then
local D=l.acts[g]or{};l.acts[g]=D
D.clean={m(-4,(D.clean and D.clean[1]or 0)-2),8};ck=true;ax=ax-4
l.lastActionMsg=d(-896)
b.log(d(-882),l.lastActionMsg)elseif bI>=92 then
local eI=l.big(g,130);a_=a_+eI;ax=ax+3
l.lastActionMsg=d(-897)..b.dollars(eI)..d(-898)
end
end
if ck then k.refresh()end
l.treasury[g],l.approval[g]=a_,I(y(ax),0,100)if l.approval[g]<22 or a_<-l.base(g)then
l.treasury[g]=m(0,a_)fd(a,q,d(-899),d(-900))
return
end
local fi=l.mayorSalary()a.cash=a.cash+fi
if q then q.earned=(q.earned or 0)+fi end
a.weeksExp=(a.weeksExp or 0)+1
l.termWeeksLeft=m(0,l.termWeeksLeft-1)if l.termWeeksLeft==0 and b.Mayor then b.Mayor.reelect(a,g)
elseif l.termWeeksLeft==0 then
l.lastRunDay=-999
fd(a,q,d(-901),d(-882))end
end
local function eC(...)return(f.F[4022]or f.cold(4022,function()return f,k,d,l,b,j,m end))(...)end
function l.pack()for g in pairs(l.old)do if j.Cities()[g]then l.ensureCityGov(g)end end
local dt,d2,cB,dg={},{},{},{}for g,v in pairs(l.fame)do if v~=0 then dt[#dt+1]=g..':'..v end end
for g,v in pairs(l.cityTax)do d2[#d2+1]=g..':'..v end
for g,v in pairs(l.treasury)do cB[#cB+1]=g..':'..v end
for g,v in pairs(l.approval)do dg[#dg+1]=g..':'..v end
return table.concat({l.mayorCid,l.termWeeksLeft,table.concat(dt,','),table.concat(d2,','),table.concat(cB,','),table.concat(dg,','),2
},'|')end
function l.unpack(U)l.fame,l.cityTax,l.treasury,l.approval={},{},{},{}l.mayorCid,l.termWeeksLeft,l.lastActionMsg=0,0,nil
l.acts,l.lastDecree,l.old={},{},{}
l.lastSpeechDay,l.lastAdsDay,l.lastRunDay=-9,-9,-999
if not U or U==''then return end
local a={}for w in(U..'|'):gmatch('([^|]*)|')do a[#a+1]=w end
l.mayorCid=tonumber(a[1])or 0
l.termWeeksLeft=tonumber(a[2])or 0
local function cY(h2,cT)
for a3 in(h2 or''):gmatch('[^,]+')do
local e,v=a3:match('^(%d+):([%-%d]+)$')if e then cT[tonumber(e)]=tonumber(v)end
end
end
cY(a[3],l.fame);cY(a[4],l.cityTax)cY(a[5],l.treasury);cY(a[6],l.approval)if a[7]~='2'then l.old,l.treasury=l.treasury,{}end
end
b.Politics=l
f.reg('politics',{getFame=l.getFame,addFame=l.addFame,changeApproval=l.changeApproval,mayorSalary=l.mayorSalary,runForMayor=l.runForMayor,week_end=h1,city_mod=gw,extra=function()
return{sp=l.lastSpeechDay,ad=l.lastAdsDay,run=l.lastRunDay,acts=l.acts,dec=l.lastDecree}end,setExtra=function(w)l.lastSpeechDay,l.lastAdsDay,l.lastRunDay=w.sp or-9,w.ad or-9,w.run or-999
l.acts,l.lastDecree=w.acts or{},w.dec or{}
if next(l.acts)and#j.Cities()>0 then k.refresh()end
end,pack=l.pack,unpack=l.unpack,deal_cards=function(aQ)if l.mayorCid>0 then
local g=l.mayorCid
local c=j.Cities()[g]local H,a_,ax=l.ensureCityGov(g)
aQ[#aQ+1]={d(-929)..(c and j.title(c)or'?')..': '..d(-930)..b.dollars(a_)..' · '..ax..'%',b.go('politics')}end
end,screens={mayor=eC,politics=eC},})
end

end}