local q=L17
do
local c=q.V
local E,dN,O,u,v,B=q.math.fl,q.math.abs,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aT,aK=c.L,c.Ltbl,c.roll
local y=c.World
local e0={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local e_={}
local eV={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local eU={}
local eX={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local eW={}
local e5={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local e4={}
local e1={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local eY={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local dK={19,20,21,13}local dL={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local dM={__index=function(a,e)local s=dL[e];if s then return rawget(a,s)end end,__newindex=function(a,e,G)rawset(a,dL[e]or e,G)end,}local dF={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local eN={__index=function(a,e)local s=dF[e];if s then return rawget(a,s)end end,
__newindex=function(a,e,G)rawset(a,dF[e]or e,G)end,}local dH={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local cU={}for bh,an in ipairs(dH)do cU[an]=bh end
local eP={__index=function(a,e)local s=cU[e];if s then return rawget(a,s)end end,__newindex=function(a,e,G)rawset(a,cU[e]or e,G)end,}local l={}function l.counts()local g={}
for s=1,#dH do g[s]=0 end
return setmetatable(g,eP)end
function l.addCounts(d_,dv)for s=1,32 do d_[s]=d_[s]+dv[s]end
end
function l.pickLocal(a,R,w)local j=a.cells[1]return aK(j,7000+R*37+(R*j)%853,w)end
c.pickLocal=l.pickLocal
function l.mayor(a,gh)
if not gh and a and a.id and c.Owner and c.Owner.vacant(a.id)>0 then return d('�J�KV[d')end
if a and a.id and c.Politics and c.Politics.mayorCid==a.id and c.person then
return c.person.name
end
local N=(a.originId or a.id or 1)+(c.Power and a.id and c.Power.epoch(a.id)*37 or 0)
local m=(c.seed+N*5)%16+1
local I=(E((c.seed%256+N*5)/16)+N*3)%16+1
return aT(eV,eU,m)..' '..aT(eX,eW,I)end
c.mayor=l.mayor
function l.placeName(e)if e==5 and c.year<1900 then return d('�Ze~��')end
if e==21 and c.year<1955 then return d('Т ')end
return aT(e0,e_,e)or''end
function l.nuclear(a)local V=y.Countries()return c.year>=1960 and not a.ghost and V[a.country].developed and a.class>=3 and l.pickLocal(a,773,4)==1
end
function l.utility(a,e)local V=y.Countries()if e==15 then
if(a.startFall or c.year+1)-1<1885 then return d('�Ge~WPY')end
if l.nuclear(a)then return d('АZY~эG��')end
for C,s in ipairs(a.cells)do
for g=1,6 do local aW=y.near(s,g);if aW and y.stream(s,aW)then return d('ГGэG��')end end
end
return(c.year<1950 or V[a.country].fuel)and d('У ТЭЦ')or d('Г ТЭЦ')end
if e==16 then return d('�Xp BY�')end
if e==17 then return d('�D�C�zO')end
if e==18 then return(c.year>=1900 and V[a.country].high>135 and a.class>2)and d('М')or d('�yd�iX')end
return l.placeName(e)end
c.utility=l.utility
function l.amount(a,e)local V=y.Countries()local d2=(a.startFall or c.year+1)-1
if(e==14 and d2<1910)or(e>=6 and e<=8 and d2<1830)then return 0 end
local am=a.ghost and a.peak or a.basePop or a.pop
local F=V[a.country].high or V[a.country].inc or 90
if e==22 or e==23 then
if a.class==1 then return(e==23 and am>=3000 and F>95 and aK(a.cells[1],412,5)==1)and 1 or 0 end
if am<(e==22 and 12000 or 8000)and aK(a.cells[1],410+e,4)>1 then return 0 end
return B(1+E(am*F/(e==22 and 9500000 or 6800000)),1,96)end
if e>=15 and e<=18 then return 1 end
if e==13 then return a.ghost and(a.was or 0)or a.now end
if e==14 then return a.air and 1 or 0 end
if e==6 then return a.station and 1 or 0 end
if e==7 then return(V[a.country].developed and a.station and(a.class>=4 or V[a.country].cap==a.id))and 1 or 0 end
if e==8 then return(a.station and a.now>1)and 1 or 0 end
if e==9 then return a.class==1 and(aK(a.cells[1],225,4)==1 and 1 or 0)or O(4,a.class-1)end
if a.class==1 then
if e==2 or e==12 then return 0 end
return(aK(a.cells[1],220+e,1000)<=F*({2,0,0.3,0.6,1,0,0,0,0,3,0.5,0})[e]and am>700)and 1 or 0
end
if e==5 then return u(1,E(a.class*F/215))end
if e==2 and(a.class<3 or(a.class==3 and F<85))then return 0 end
local ay=({5,1,2,2,1,1,1,1,1,3,2,1})[e]or 1
return O(96,E((a.class-1)^2*F*ay/155+aK(a.cells[1],233+e,100)/100))end
function l.yearBuilt(a,e,N)local fz=e==14 and 1910 or e==5 and 1900 or(e>=6 and e<=8)and 1830 or(e==21 and 1955)or 0
local Y
if a.ghost then Y=u(a.founded or 1750,(a.startFall or 1950)-1-l.pickLocal(a,e*1000+N,62))elseif e==13 then Y=u(a.founded or 1800,c.tech(a.items[N]or 1),(c.base-66)+aK(a.cells[1],13501+N*9,64))elseif e>=19 then Y=(c.base-67)+l.pickLocal(a,e*500+N,66)
else Y=(c.base-88)+l.pickLocal(a,e*1000+N,86)end
return u(fz,O(c.year,Y))end
c.yearBuilt=l.yearBuilt
function l.private(e)return e==13 or(e>=19 and e<=21)end
function l.shopProfile(a,N)if a.class==1 and N==1 then return 1,d('�PT~�T')end
local bh=N==1 and 1 or N==2 and 7 or l.pickLocal(a,N+2500,10)if bh==6 and c.year<q.cfg.techYears.mobile then
return 4,d('Г')end
if bh==9 and c.year<1920 then
return 4,(c.modernTown(a.id)and d('АZ��KB�Q')or c.year>=1945 and d('Р�K��BP')or d('ШY~B�O�'))
end
return bh,aT(e5,e4,bh)..' №'..N
end
function l.staff(r,N)if not r or N>r.open or not r.filled then return 0,0 end
local function cN(G)return E(G/r.open)+(N<=G%r.open and 1 or 0)end
return cN(r.filled),cN(r.slots)end
c.staff=l.staff
function l.company(a,e,N)
local V=y.Countries()local r=a.business and a.business[e]if not r then return 0,0,0,0,c.base,c.base,0,5 end
local bY=e*501+N
local ci=l.pickLocal(a,bY+660,5)+5
local bd=N>r.open and(a.empty or(c.base+1-l.pickLocal(a,bY+12,26)))or nil
local gG=l.yearBuilt(a,e,N)
local F=V[a.country].inc or 80
local aP=bd and c.decay(ci,bd)or B(v(ci+F/35+l.pickLocal(a,bY+92,4)-5),1,10)local bD=bd and 0 or E(a.market*r.weight*(67+l.pickLocal(a,bY+10,44)+aP)/100)if q.mods.business and q.mods.business.getOwnedOverride then
local dn=q.mods.business.getOwnedOverride(a.id,e,N)if dn then
bD=dn.annualSales
aP=dn.condition
end
end
local dw=E(1.0*bD*V[a.country].rate/100)local gE=E(bD*(4.0+l.pickLocal(a,bY+73,6))/100)local eK=bd and 0 or u(1,O(E(a.pop*0.05),E(bD/(30000+l.pickLocal(a,bY+5,30000)))))
if r.filled then eK=l.staff(r,N)end
return bD,dw,gE,aP,bd,gG,eK,ci
end
c.company=l.company
function l.commerce(a)local V=y.Countries()local f=V[a.country];local w=a.class
local am=a.ghost and a.peak or a.pop
a.business={};a.tax=0.0;a.turnover=0.0;a.firms=0;a.privateCost=0
local dC=0
for C,e in ipairs(dK)do
local aw,F
if e==19 then aw=O(96,1+E(am/1800)+l.pickLocal(a,91,w)-1);F=1
elseif e==20 then aw=w>=2 and O(54,1+E(am/8500))or 0;F=3
elseif e==21 then aw=(w>=3 and c.year>=1910)and O(15,1+E(am/110000))or 0;F=18
else aw=a.ghost and(a.was or 0)or u(a.now,a.before or 0);F=14 end
if aw>0 then
local e9=a.ghost and 0 or e==13 and a.now or u(e==19 and 1 or 0,aw-E(aw*u(0,100-f.inc)/260))a.business[e]=setmetatable({aw,e9,F,0.0,0.0,0,0},eN)dC=dC+F*aw
end
end
a.market=a.pop*(2630.0+f.inc*70+a.now*90+l.pickLocal(a,57,850))/u(1,dC)for C,e in ipairs(dK)do
local r=a.business[e]if r then
for N=1,r.open do
if N%16==0 then c.pause(4)end
local bD,dw,fo=l.company(a,e,N)r.tax=r.tax+dw;r.sales=r.sales+bD;a.privateCost=a.privateCost+fo
end
a.firms=a.firms+r.open;a.tax=a.tax+r.tax;a.turnover=a.turnover+r.sales
end
end
if q.mods.business and q.mods.business.getNewFirmsCityDelta then
local fG,fH=q.mods.business.getNewFirmsCityDelta(a.id,f.rate)a.turnover=a.turnover+fG
a.tax=a.tax+fH
end
end
c.commerce=l.commerce
function l.condition(a,e,N)if l.private(e)then
local C,C,C,j,bd,C,C,ci=l.company(a,e,N)return bd and(j==0 and 6 or 5)or j>=9 and 2 or j>=5 and 3 or 4,j,bd,ci
end
local r=a.services and a.services[e]
if not r or N>r.open then
local ex=a.empty or(c.base-10)local et=c.decay(6,ex)return et==0 and 6 or 5,et,ex,6
end
local aP=r.health
if r.count>1 then
local Z=O(1,(c.year+1-l.yearBuilt(a,e,N))/20)aP=B(96+(aP-96)*Z+l.pickLocal(a,e*1000+N,17)-9,4,100)
end
local bu=B(v(aP/10),1,10)return(bu==10 and l.yearBuilt(a,e,N)>=c.year-7)and 1 or bu>=8 and 2 or bu>=5 and 3 or 4,bu
end
c.condition=l.condition
function l.resolve(a)local V=y.Countries()local f=V[a.country];local eq=a.pop;local am=a.ghost and a.peak or eq
a.style=l.pickLocal(a,11,5)a.birth=(a.empty or c.base)-32-l.pickLocal(a,12,36)a.support=B(48+E((f.inc-85)/2)+l.pickLocal(a,14,55)-26-(a.origin and 20 or 0),1,99)a.tenure=(a.empty or c.base)-O(l.pickLocal(a,17,15),(a.empty or c.base)-a.birth-27)
local aF,dh,cv={},{},{}a.services=aF
local Y=0
for e=1,23 do
local aw=l.private(e)and 0 or l.amount(a,e)if aw>0 then
local eh=e1[e]*(60+l.pickLocal(a,350+e,80))Y=Y+eh*aw
local fJ=({[1]=3,[2]=16,[3]=15,[4]=4,[5]=18})[a.style]
local fb=(fJ==e and 49 or 0)+l.pickLocal(a,520+e,37)-19
dh[e],cv[e]=eh,fb
aF[e]=setmetatable({aw,aw,77+l.pickLocal(a,83+e,22),0,0,0,0,0,0,0,0},dM)end
end
local cF=0.0
for e=1,23 do
local r=aF[e]if r then
r.unit=u(80,E(am*(335+2.15*f.high)*dh[e]/u(1,Y)+dh[e]*0.08))
cF=cF+1.0*r.unit*r.count
end
end
a.need=a.ghost and 0 or cF
a.spend,a.repairs,a.closed,a.waterUse,a.powerUse,a.trash=0.0,0.0,0,0,0,0
if a.ghost then
for C,r in pairs(aF)do r.open=0;r.health=0;a.closed=a.closed+r.count end
a.cover,a.med,a.risk,a.doctors=0,0,0,0
return
end
a.cover=O(100,E(a.income*100.0/u(1,cF)))for e=1,23 do
local r=aF[e]if r then
if a.cover<80 and cv[e]<5 and e~=13 and e~=6 and e~=14 then
local ae=B((80-a.cover-cv[e])/100,0,0.7)r.open=r.count-E(r.count*ae)end
a.closed=a.closed+r.count-r.open
local dQ=1.0*r.open*r.unit
local dc=B(a.cover/100.0*(1+cv[e]/200.0),0.15,1.0)local a7=E(dQ*dc)local cS=5.7+l.pickLocal(a,400+e,26)/10
r.health=B(r.health+6*(1.25*dc-cS*(1-dc)),4,100)r.cost=a7;r.repair=u(0,a7-E(dQ*0.68))
r.kw=E(r.unit/35)+2;r.m3=E(r.unit/145)+1;r.kg=E(r.unit/24)+5
a.spend=a.spend+a7;a.repairs=a.repairs+r.repair
a.powerUse=a.powerUse+r.kw*r.open;a.waterUse=a.waterUse+r.m3*r.open;a.trash=a.trash+r.kg*r.open
end
end
local function bX(e)local r=aF[e];if not r or r.count==0 then return 0 end
return v(r.health*r.open/r.count)end
a.power=bX(15)a.water=v(bX(16)*(0.38+0.0062*a.power))a.sewer=v(bX(17)*(0.45+0.0055*a.power))a.waste=bX(18)local gB=aF[2]and bX(2)or(a.class==1 and 24 or 40)a.med=v(bX(3)*(0.4+0.006*gB)*(0.6+0.004*a.power))
a.doctors=E(a.med*(aF[3]and aF[3].count or 0)*0.54)a.risk=B(v(100-(a.water*0.26+a.sewer*0.21+a.waste*0.2+a.med*0.26+a.power*0.07)),1,99)a.cases=E(eq*a.risk/1900)end
c.resolve=l.resolve
function l.setOpen(a,e,w)if a.open0~=a.services then a.open0,a.openN=a.services,{}end
if a.openN[e]==nil then a.openN[e]=a.services[e].open end
a.services[e].open=w
end
function l.newService(a,e)if not a.services[e]then
a.services[e]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},dM)a.services[e].built=1
end
return a.services[e]end
function c.modernTown(i)
local a=y.Cities()[i or 0]if not a or a.ghost then return false end
local b9=(y.Countries()[a.country]or{}).inc or 80
local dd=a.class>=3 and 1925 or a.class==2 and 1938 or 1968
return c.year>=dd+(b9<50 and 22 or b9<75 and 8 or 0)end
function l.census(a)if a.openN and a.open0==a.services then for e,w in pairs(a.openN)do a.services[e].open=w end;a.openN={}end
local V=y.Countries()local g=l.counts();a.d=g
if a.ghost then return end
local f=V[a.country];local b=a.pop
local function bC(m,I)return l.pickLocal(a,3020+m,I)end
local cJ=(a.gradeCount or 0)>0 and(a.gradeSum/a.gradeCount)or 6
local cI=B(0.52*f.inc+0.27*a.cover+1.6*cJ+1.2*a.now+bC(2,15)-20,5,100)
g.pop=b;g.towns=1
g.kids=a.children or v(b*(140+bC(3,82)+cI*0.41)/1000)g.old=a.seniors or v(b*(105+bC(4,85)+(a.class==1 and 45 or 0)+0.23*(100-cI))/1000)g.adults=u(1,b-g.kids-g.old)g.outside=v(g.adults*(0.10+bC(5,8)/100))local cD=u(1,g.adults-g.outside)
local cB=0
for e=1,23 do
local r=a.services[e]or a.business[e]if r then
if l.private(e)then
r.slots=r.open==0 and 0 or u(r.open,v(r.sales/(e==13 and 21500 or e==19 and 55000 or 31000)))else
r.slots=r.open==0 and 0 or u(r.open,v(r.open*eY[e]*(0.42+0.58*r.health/100)*O(1,(a.basePop or b)/3500)))
end
cB=cB+r.slots
end
end
local gv=v(cD*(0.62+0.003*cI))local fS=u(0,gv-cB)g.jobs=cB+fS
if q.mods.business and q.mods.business.getNewFirmsJobs then
g.jobs=g.jobs+q.mods.business.getNewFirmsJobs(a.id)end
g.work=O(g.jobs,cD)
g.seek=u(0,cD-g.work)local du,c9=0,0
for e=1,23 do
local r=a.services[e]or a.business[e]if r then
du=du+r.slots
local eH=v(1.0*du*g.work/u(1,g.jobs))r.filled=eH-c9;c9=eH
if l.private(e)then g.private=g.private+r.filled else g.public=g.public+r.filled end
end
end
g.own=u(0,g.work-c9)local cj=g.seek/u(1,cD)local bP=B(cI-35*cj,0,100)g.poor=v(b*B(0.52-0.0045*bP+cj*0.42,0.04,0.82))g.rich=O(b-g.poor,v(b*(0.015+0.00155*bP)))g.middle=u(0,b-g.rich-g.poor)
g.pay=1.0*g.work*v(205+bP*19+bC(10,160))g.road=B(v(cJ),1,10)g.clean=B(v(1+9*(0.28*a.water+0.33*a.sewer+0.39*a.waste)/100-O(3,(a.now or 0)*0.9)-(bP<40 and 1.5 or 0)-bC(21,4)*0.8),1,10)local cH=a.services[4]local gf=(cH and cH.open>0)and((cH.health/100)*O(1,cH.filled*400/u(1,b)))or 0
g.safe=B(v(3.4+3*gf+bP*0.032-4.8*cj+bC(11,17)*0.1-0.9),1,10)g.crimes=E(b*(11-g.safe)*0.003)g.doctors=a.doctors
g.care=B(v(1+5.1*a.med/100+1.4*O(1,g.doctors*900/u(1,b))+0.08*cJ),1,10)q.emit('city_mod',a,g)g.safeSum,g.careSum,g.cleanSum,g.roadsSum=g.safe*b,g.care*b,g.clean*b,cJ*b
g.births=E(g.adults*(8+bP*0.1+g.care*0.4)/1000)g.deaths=O(b-1,E(b*(4+(10-g.care)*0.8+(10-g.clean)*0.4)/1000))end
c.census=l.census
function l.meanWeeklyWage(a)if not a or a.ghost or not a.d or a.d.work<=0 then return nil end
return B(v((a.d.pay/a.d.work)/34),22,68)
end
function l.econState(a)if not a or a.ghost or not a.d then
return{id='ghost',tag=d('З'),mult=0,ratio=0,desc=d('�POCDPFu��~p�.')}end
local gz=u(1,(a.d.work or 0)+(a.d.seek or 0))
local cj=(a.d.seek or 0)/gz
local gt=22+(a.cover or 72)*0.22+(1.0-cj)*16+O(10,(a.now or 0)*3)+((a.class or 1)>=3 and 4 or 0)local fr=(((c.seed or 1)+(a.id or 1)*37+E((c.year or 1932)/2)*13)%41)-20
local aP=v(gt+fr+(a.econMod or 0))if aP>=66 then
return{id='boom',tag=d('� ъ�'),mult=1.18,ratio=1.0,desc=d('��  ъ�: �    � � (+18%  ).')}elseif aP>=51 then
return{id='stable',tag=d('�'),mult=1.00,ratio=0.80,
desc=d('�LWY~*JiAtd�C�FJ�hB��.')}elseif aP>=39 then
return{id='stagnant',tag=d('З'),mult=0.88,ratio=0.45,desc=d('� эWVCp�*[X�RT^MF�fG�C(-12%).')}
else
return{id='decline',tag=d('� '),mult=0.75,ratio=0.22,desc=d('У+wB�Ji�*� LB=K(-25% wQ)FSPB�KJiqq�u.')}
end
end
function l.monthlyRoomRent(a)local F=l.meanWeeklyWage(a)if not F then return nil end
local f3=F*52/12
return u(18,v(f3*q.cfg.rentShareOfWage))end
function l.economy()local ak,V,dq=y.Cities(),y.Countries(),y.Roads()
for C,a in ipairs(ak)do
if not a.basePop then a.basePop=a.pop end
a.pop=a.live or a.basePop
end
c.stage(7)for w,f in ipairs(V)do
f.central=(c.seed+w)%2==0;f.rate=7+aK(w,917,4);f.share=14+aK(w,918,12)f.tax,f.turnover,f.income,f.need,f.spend,f.repairs,f.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local ck=0.0
for C,M in ipairs(f.ids)do
c.pause(2)local a=ak[M]a.ruin=a.empty and(c.year>=a.empty+20)or false
l.commerce(a)f.tax=f.tax+a.tax;f.turnover=f.turnover+a.turnover
a.claim=a.ghost and 0 or(a.pop*(135.0-O(40,a.class*6))+12000)ck=ck+a.claim
end
local aD=E(f.tax*(100.0-f.share)/100)local cz,a7=0.0,0.0
for C,M in ipairs(f.ids)do
local a=ak[M]a.sent=f.central and a.tax or E(1.0*a.tax*f.share/100)if f.central and ck>0 then
cz=cz+a.claim
local eD=cz==ck and aD or E(aD*(cz/ck))
a.grant=eD-a7;a7=eD
else a.grant=0 end
a.income=a.tax-a.sent+a.grant
f.income=f.income+a.income
end
f.reserve=f.tax-f.income
f.roadNeed,f.roadPaid=0,0
end
for M,m in ipairs(dq)do
local f=y.country(m[1]);local k=c.quality(M)local p,o=y.xy(m[1]);local N,G=y.xy(m[2])
m.annual=k>=5 and 0 or(1+dN(p-N)+dN(o-G))*({3000,12000,26000,41000})[m[3]or 2]f.roadNeed=(f.roadNeed or 0)+m.annual
end
for C,m in ipairs(dq)do
local f=y.country(m[1])m.paid=E(m.annual*O(1,E((f.reserve or 0)*0.6)/u(1,f.roadNeed or 1)))f.roadPaid=(f.roadPaid or 0)+m.paid
end
for C,a in ipairs(ak)do
c.pause(3);l.resolve(a)local f=V[a.country]f.need=f.need+a.need;f.spend=f.spend+a.spend;f.repairs=f.repairs+a.repairs;f.closed=f.closed+a.closed
a.gradeCount,a.gradeSum=0,0
end
c.stage(8)for M,m in ipairs(dq)do
local N,G=y.city(m[1]),y.city(m[2])local bu=c.roadGrade(M)if N then N.gradeCount=N.gradeCount+1;N.gradeSum=N.gradeSum+bu end
if G and G~=N then G.gradeCount=G.gradeCount+1;G.gradeSum=G.gradeSum+bu end
end
c.world=l.counts()for C,f in ipairs(V)do f.d=l.counts()end
for C,a in ipairs(ak)do
c.pause(2)l.census(a)l.addCounts(V[a.country].d,a.d)end
for C,f in ipairs(V)do f.pop=f.d.pop;l.addCounts(c.world,f.d)end
end
function l.refresh()if c.quiet then return end
local ak,V=y.Cities(),y.Countries()
c.world=l.counts()for C,f in ipairs(V)do f.d=l.counts()end
for C,a in ipairs(ak)do
c.pause(1)l.census(a)l.addCounts(V[a.country].d,a.d)end
for C,f in ipairs(V)do f.pop=f.d.pop;l.addCounts(c.world,f.d)end
end
function l.yearEnd()
local ak=y.Cities()for C,a in ipairs(ak)do
if not a.ghost and a.d then
a.live=u(10,a.d.pop+a.d.births-a.d.deaths)a.pop=a.live
for W,fh in ipairs(a.cells)do y.setP(fh,E(a.pop/#a.cells)+(W<=a.pop%#a.cells and 1 or 0))end
if c.year>=y.airYear()and a.futureAir then a.air=true;a.futureAir=nil end
end
end
y.upgradeRoadsYearly()l.economy()end
c.Civic=l
q.reg('civic',{economy=l.economy,year_end=l.yearEnd})
end
do
local c=q.V
local E,O,u,v,B=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aN,aR=c.L,c.esc,c.unesc
local y=c.World
local x={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function eu(eC)
if not eC then return''end
local D={}for e,A in pairs(eC)do
D[#D+1]=table.concat({aN(e),aN(tostring(A.val or'')),A.obsDay or 0,A.gotDay or 0,aN(A.src or''),A.conf or 1,aN(tostring(A.oldVal or'')),A.oldDay or 0},'~')end
return table.concat(D,'\n')end
local function ft(Y)
local D={}if not Y or Y==''then return D end
for fX in Y:gmatch('[^\n]+')do
local b={}for aQ in(fX..'~'):gmatch('([^~]*)~')do b[#b+1]=aQ end
if b[1]and b[1]~=''then
D[aR(b[1])]={val=aR(b[2]or''),obsDay=tonumber(b[3])or 0,gotDay=tonumber(b[4])or 0,
src=aR(b[5]or''),conf=tonumber(b[6])or 1,oldVal=b[7]~=''and aR(b[7])or nil,oldDay=tonumber(b[8])or 0,}end
end
return D
end
function x.ensureCity(i)if not i or i<=0 then return nil end
if x.activeCid==i and x.facts[i]then return x.facts[i]end
if x.activeCid and x.facts[x.activeCid]and c.Store then
c.Store.writeCityNotes(x.activeCid,eu(x.facts[x.activeCid]))x.facts[x.activeCid]=nil
end
x.activeCid=i
local Y=c.Store and c.Store.readCityNotes(i)or nil
x.facts[i]=ft(Y)return x.facts[i]end
function x.record(i,cO,dA,dv,fn,cc)local bK=x.ensureCity(i)if not bK then return end
local ar=bK[cO]local dV=fn and 2 or 1
local en=c.elapsed or 0
cc=cc or en
if ar then
if ar.conf==2 and dV<2 and cc<=ar.obsDay then
ar.oldVal=tostring(dA);ar.oldDay=cc
return
end
if tostring(ar.val)~=tostring(dA)then
ar.oldVal=ar.val;ar.oldDay=ar.obsDay
end
end
bK[cO]={val=tostring(dA),obsDay=cc,gotDay=en,
src=dv or d(''),conf=dV,oldVal=ar and ar.oldVal or nil,oldDay=ar and ar.oldDay or 0,}c.dirty=true
end
function x.get(i,cO)local bK=x.ensureCity(i)return bK and bK[cO]or nil
end
function x.isStale(d3,bw)if not d3 then return true end
local Z=(c.elapsed or 0)-(d3.obsDay or 0)local fW=bw=='vacancy'and q.cfg.vacancyFreshDays or bw=='price'and q.cfg.priceFreshDays or 30
return Z>fW
end
function x.onArrive(i)if not i or i<=0 then return end
if not x.visited[i]then x.visited[i]=c.elapsed or 0 end
x.seenDay[i]=c.elapsed or 0
x.ensureCity(i)end
function x.level(i)local a=i and y.Cities()[i]if not a then return 0 end
if x.visited[i]or y.S(c.hero)==i or(c.year or 1932)>=1990 then return 2 end
if x.seenDay[i]or(c.year or 1932)>=1920 then return 1 end
if a.country==y.C(c.hero)or(a.pop or 0)>=18000 or(a.class or 1)>=3 then return 1 end
local V=y.Countries()if V[a.country]and V[a.country].cap==i then return 1 end
if c.hero and a.cells and a.cells[1]then
local fP,fQ=y.xy(c.hero);local b3,b4=y.xy(a.cells[1])
if(math.abs(fP-b3)+math.abs(fQ-b4))<=20 then return 1 end
end
return 0
end
function x.approxPop(a,ax)if not a or a.ghost then return d('�')end
local b=a.pop or 0
if(ax or 1)>=2 or c.debug then
if b>=1000000 then return string.format('%.1f',b/1000000)..d(' ')end
if b>=1000 then
local e=v(b/100)/10
local R=(e==E(e))and tostring(E(e))or string.format('%.1f',e)return R..d(' .')end
return b..d(' .')elseif ax==1 then
if b>=1000000 then return'~'..v(b/1000000)..d(' ')elseif b>=90000 then return'~'..(v(b/10000)*10)..d(' .')
elseif b>=10000 then return'~'..(v(b/5000)*5)..d(' .')elseif b>=1500 then return'~'..u(2,v(b/1000))..d(' .')else return d('<1.5 .')end
end
return b>=15000 and d('')or d('')end
function x.publicSummary(i)
local a=i and y.Cities()[i]if not a then return nil end
local l=c.Civic
local ax=x.level(i)local ce=x.approxPop(a,ax)local au=l and l.econState and l.econState(a)or{id='stable',tag=d('�'),desc=''}local eg=a.ghost and d('Р')or a.class==1 and d('�')or d('Г')
local fL=a.ghost and d('Р')or a.class==1 and d('�')or a.class>=3 and d('�z�^d�')or d('Г')if a.ghost then
return{lvl=ax,popStr=ce,econTag=au.tag,mapSub=eg..' · '..ce,lines={d('��-��I@B�F��I+ApGhfBJifU.'),
d('БyO�F�BBWfp�.'),}}end
local eb=a.services and a.services[3]and a.services[3].open>0
local ee=a.services and a.services[2]and a.services[2].open>0
local ea=(a.class or 1)>=2
local fM=a.services and a.services[1]and a.services[1].open>0
local ba={}if eb then ba[#ba+1]=d('�')end
if ee then ba[#ba+1]=d('�УЗ')elseif ea then ba[#ba+1]=d('У�')end
if a.station then ba[#ba+1]=d('Ж/�')end
local bF=l and l.meanWeeklyWage and l.meanWeeklyWage(a)or 28
local fa=v(bF*(au.mult or 1.0))local fY=fL..' ('..ce..d(' .). ')..(au.desc or'')..(ax>=1 and(d(' � : ~$')..fa..d('/.'))or'')local fu=eb and d('Мu�Y*Ji�yO�F�IJ.')
or(a.services and a.services[3])and d('Мu�Y*�Y~yO�A��rp��.')or d('Мu�Y*[^yO�f=K— �KS�w�u.')
local fB=ee and d('�JeO*�IW�F@�CBУO�SU!')or ea and d('�JeO*�IWAB��hVC@�C(�УЗAU).')
or fM and d('�JeO*Ji�ZEW�.')or d('�JeO*�� puO^U.')local fR=(a.now or 0)>0 and(d('�GXD[*')..y.product(a,1)..((a.now or 0)>1 and(', '..y.product(a,2))or''))
or d('ХD[*P�C�BB��CфN')local dy=a.air and d(' s�M BэGL')or a.station and d(' sЕDI/RM')or d(' sАZf/ +G')
if c.Prison and c.Prison.has(i)then dy=dy..d(' · Т�')end
return{lvl=ax,popStr=ce,econTag=au.tag,badge=table.concat(ba,' · '),mapSub=eg..' · '..ce..' · '..au.tag,lines={fY,fu,fB,fR..dy},
}end
function x.verbalThemes(a)if not a then return{}end
if a.ghost then
local by=d('У��fDF�BpW�h.')return{{d('Ч'),by},{d('З+GCBL��'),d('�oO�y� =W.')},
{d('�ф'),d('�M�C�f�Vh.')},{d('Б'),d('�Qz^UF+ApGh.')},}end
local g=a.d
local fj=g.clean>=8 and d('УRMABE[J VFXA�K�JV.')
or g.clean>=5 and d('�A�� �� �F�RNqe�K�BRX.')or d('У +�tWS��F&T�EXfM��.')
local gr=(a.risk or 50)>=58 and d('� Nu VCT�H')or d('�A �CX�H')local fv=not a.services[3]and d('�[^yO��LPOBU.')
or a.services[3].open==0 and d('М�Y~yO�Ap��.')or g.care>=7 and d('М��CMKJ�F��]i�.')or d('�J �O�UF�NuIU�E��.')
local dO=v((g.clean+g.care+g.safe)/3)local fm=dO>=7 and d('� �P]�+VH')or dO>=5 and d('БKG�F�NH')or d('Ж��I=��FKJDGhH')
local gg=(a.power or 0)>=65 and d('����K� �.')or d('��JB���i��O.')local ed=a.services[4]and a.services[4].open>0
local cM
if g.safe>=8 then
cM=ed and d('�A��BoKQzF�JBLWV.')
or d('��JB&�� EBLWV.')elseif g.crimes>0 then
cM=(ed and d('�QzBD����uW; ')or d('�y�B�IU; '))..d('&�C�U�K�Qo�AT�Y.')
else
cM=d('��V�NYFEJ jV.')end
return{{d('Ч'),fj},{d('З+GCBL��'),gr..fv},{d('�ф'),fm..gg},
{d('Б'),cM},}end
function x.addContact(an,cK,i,eF)for C,f in ipairs(x.contacts)do
if f.name==an and f.cid==i then
f.trust=B((f.trust or 50)+(eF or 0),0,100)c.dirty=true
return f
end
end
local aY={id=#x.contacts+1,name=an,role=cK,cid=i,trust=B(14+(eF or 0),0,100)}
x.contacts[#x.contacts+1]=aY
c.dirty=true
return aY
end
function x.cityScale(a)if not a or a.ghost or not a.d then return{}end
local l,g,aF=c.Civic,a.d,a.services or{}local function ao(e)return aF[e]~=nil and aF[e].open>0 end
local function cl(w,m,I,f,Q)return w>=8 and m or w>=6 and I or w>=4 and f or Q end
local au=l.econState(a)local cg=c.Items and c.Items.weeklyRoomRent and c.Items.weeklyRoomRent(a)or 8
local bF=v((l.meanWeeklyWage(a)or 25)*(au.mult or 1))local D={}local function ad(...)local J={...}if c.Story and c.Story.whyTown then J[5]=J[5]..c.Story.whyTown(a.id or y.S(a.cells[1]),J[1])end
D[#D+1]=J
end
ad('clean',d('Ч'),B(g.clean,1,10),cl(g.clean,d('��fhFXA�'),d('t�P]�'),d('� B�BRX'),d('VFXqC��S')),
d('� ')..v(a.water or 0)..d('%F�B')..v(a.sewer or 0)..d('%F�[ �A')..v(a.waste or 0)..'%.'..((a.now or 0)>=2 and d(' � .')or''),g.clean<=3 and d('�fyUCpU���.')or d('�A+GCj�S.'),
{{d('Ж�'),'housing'},{d('Р'),'politics'}})local c3=ao(3)and B(g.care,1,10)or O(3,B(g.care,1,10))ad('care',d('М�'),c3,not aF[3]and d('[^yO�fU')or not ao(3)and d('yO�Ap��')
or cl(c3,d('JBGFNu^U'),d('�O��KT^h'),d('NuIrJU'),d('� LBjeU')),ao(3)and(d('�J��d�*')..(g.doctors or 0)..'.')or d('ЛS��Kw�u.'),
c3<=3 and d('Бy�I�IY*NSCTDEt.')or d('�o�]K$6FJ�=�� �I�QY~Nu.'),{{d('Б�'),'clinic'},{d('��TD['),'shop'}})
ad('safe',d('Б'),B(g.safe,1,10),cl(g.safe,d('�JBLWV'),d('u�CJ'),d('&�CNSCT��'),d('LC&C+�')),
(ao(4)and d('�y�~JiUH')or d('�y�BUH'))..d('�G��^AX*')..c.num(g.crimes or 0)..'.',g.safe>=7 and d('�W��IDG*A�DLwLBY��L��.')or d('�[� �E�CDJ��K��F�L��B�=i��.'),
{{d('�W�B'),'law',1},{d('Р'),'politics'}})local bv=au.id=='boom'and 9 or au.id=='stable'and 7 or au.id=='stagnant'and 4 or 2
if bF>=40 then bv=bv+1 elseif bF<22 then bv=bv-1 end
bv=B(bv,1,10)ad('work',d('Р'),bv,c.lower(au.tag)..d(',  $')..bF..d('�=��'),
au.desc,(a.now or 0)>0 and(d('Г�VC�EdG�*')..y.product(a,1)..'.')or d('�XtU*��FфNfB�DN�.'),{{d('�'),'jobs',1},{d('�� '),'business',2}})
local ew=bF>0 and(cg+14)/bF or 1
local aE=B(v(11-ew*12),1,10)ad('price',d('Ц'),aE,cl(aE,d('��['),d(''),d('+G�~VT'),d('jET��'))..d('FWQA$')..cg,
d('�QAB��~uAъu�K')..B(v(ew*100),5,200)..d('% �V�Me.'),d('��t��SB�K&UIhCWQ.'),
{{d('Ж�'),'housing'},{d('М'),'shop'}})local c8=ao(2)and 10 or(a.class or 1)>=2 and 6 or ao(1)and 4 or 1
ad('edu',d('У�'),c8,ao(2)and d('�IO�SU')or c8==6 and d('WAB@�')or c8==4 and d('ZEW�')or d('S�='),
d('��]i�e��ArMe�LZJ-AJA�.'),ao(2)and d('М�L��C�JeO.')or d('ЗAO�SU]���Q.'),
{{d('У�'),'edu_law',1},{d('Г'),'press'}})local ek=not a.roadNet or a.roadNet==y.mainNet
local cP=B(1+(ek and 3 or 0)+(a.station and 3 or 0)+(a.air and 2 or 0)+((g.road or 5)>=7 and 1 or 0),1,10)ad('way',d('Т'),cP,(a.air and d('L�FZFy�'))or(a.station and d('�I[M'))or(ek and d('ZE+GABZ'))or d('+G LBU'),
d('��E+G ')..(g.road or 5)..'/10.',cP<=4 and d('У�i�A�=:Rz�KLBB[~L[T.')or d('��AE+J�E�u.'),
{{d('�'),'transit',1},{d('А'),'transit',3}})local dU=B(v((g.clean+g.care+g.safe)/3*0.7+(a.power or 50)/100*3),1,10)ad('comf',d('У�'),dU,cl(dU,d('���V'),d(' '),d(' '),d(' ')),
(a.power or 0)>=65 and d('����K� �.')or d('��JBi���KU.'),d('��eU� DiFu��F�VDBBU.'),
{{d('�'),'go_walk'},{d('Л�'),'place',3}})return D
end
function x.visitedCityIds()local D={}for i in pairs(x.visited)do D[#D+1]=i end
return D
end
function x.pack()if x.activeCid and x.facts[x.activeCid]and c.Store then
c.Store.writeCityNotes(x.activeCid,eu(x.facts[x.activeCid]))end
local dB={}for i,g in pairs(x.visited)do
dB[#dB+1]=i..':'..g..':'..(x.seenDay[i]or g)end
local c4={}for C,f in ipairs(x.contacts)do
c4[#c4+1]=table.concat({aN(f.name),aN(f.role),f.cid,f.trust},':')
end
return table.concat(dB,',')..'|'..table.concat(c4,';')end
function x.unpack(Y)x.visited,x.seenDay,x.facts,x.contacts,x.activeCid={},{},{},{},nil
if not Y or Y==''then return end
local gF,fp=Y:match('^([^|]*)|(.*)$')for dg in(gF or''):gmatch('[^,]+')do
local i,fK,dt=dg:match('^(%d+):(%d+):(%d+)$')if i then i=tonumber(i);x.visited[i]=tonumber(fK);x.seenDay[i]=tonumber(dt)end
end
for dg in(fp or''):gmatch('[^;]+')do
local em,gk,i,cP=dg:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if em then
x.contacts[#x.contacts+1]={id=#x.contacts+1,name=aR(em),role=aR(gk),cid=tonumber(i),trust=tonumber(cP)}end
end
end
c.Know=x
q.reg('knowledge',x)
end
do
local c=q.V
local E,O,u,v,B=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aT=c.L,c.Ltbl
local y,l,x=c.World,c.Civic,c.Know
local cr={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cq={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local cW={}local cV={}
local cY={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local e8={}
local K={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function K.friendTier(bo)bo=bo or 10
if bo>=80 then return d('Б��^z')
elseif bo>=55 then return d('�')elseif bo>=30 then return d('�')elseif bo>=12 then return d('З')else return d('��')end
end
function K.findTrust(i,an)for C,f in ipairs(x.contacts)do
if f.cid==i and f.name==an then return f.trust or 15 end
end
return 10
end
function K.bond(bR,w)local f=x.addContact(bR.name,bR.role,bR.cid,0)local bO=bR.cid..':'..bR.name
local d6=K.talkDay[bO]~=(c.elapsed or 0)local er=f.trust or 14
if d6 then
K.talkDay[bO]=c.elapsed or 0
f.trust=B(er+(c.Story and c.Story.trustGain(c.person,w)or w),0,100)end
if er<55 and f.trust>=55 then
c.log(d('�'),d('��^z*')..bR.name..'.')end
return f,d6
end
function K.townPeople(i)
local a=y.Cities()[i]if not a or a.ghost then return{}end
local t,bp=c.Hero,c.Jobs
local c6=c.Under and c.Under.deadNpcs or{}local aB={}for aL=1,5 do
local bn,a3,bf,eI=i*61+aL*17,nil,nil,nil
for C=0,4 do
bf=(bn%2==0)local b6=bf and aT(cq,cV,(bn%#cq)+1)
or aT(cr,cW,(bn%#cr)+1)local ez=l.mayor({originId=i*13+aL*7}):match('%S+$')or''a3=b6..' '..ez
if bf then
local eo;for C,f in ipairs(x.contacts)do if f.name==a3 then eo=true end end
if not eo and not c6[a3]then a3=b6..' '..c.Family.surname(ez,true)end
end
if not c6[a3]then break end
if c.Owner and c.Owner.gone(a3)>0 then eI=true;break end
bn=bn+1009
end
if not eI and not c6[a3]then
local Z=20+(bn*3)%42
local bT,bV,aV
if aL<=2 and bp and bp.current and bp.current.cid==i then
aV=bp.current.craftId or 3
bT=d('� ')bV=(aL==1 and d('� · ')or d('� · '))..t.craftName(aV)elseif aL==1 then
aV=1
bT=d('М')bV=t.craftName(aV)
elseif aL==2 then
aV=(a.now>0 and bp and bp.craftForCityPlant and bp.craftForCityPlant(a))or 4
bT=d('У �')bV=t.craftName(aV)elseif aL==3 or aL==4 then
aV=aL==3 and 9 or((i+aL)%8+1)bT=d('� ф')
bV=aL==3 and d('� ф')or(d('М��^s')..t.craftName(aV))else
aV=12
bT=d('�  �')bV=(a.services and a.services[3]and a.services[3].open>0)and d('ФPN yO�')or d('��G@ JY')
end
local gA=aT(cY,e8,(bn%#cY)+1)local bo=K.findTrust(i,a3)aB[#aB+1]={slot=aL,cid=i,name=a3,age=Z,place=bT,role=bV,craftId=aV,trait=gA,tr=(bn%#cY)+1,trust=bo,fem=bf,
}end
end
return aB
end
function K.tryTriggerFriendRequest(aA,db)if K.pendingReq then return true end
if c.jailed and c.jailed()then return false end
local cG=c.elapsed or 0
if not db and(cG-(K.lastReqDay or-40))<28 then return false end
local dY=y.S(c.hero)local b2={}for bh,f in ipairs(x.contacts)do
local fV=K.friendReqDay[f.name]or-99
if(f.trust or 0)>=32 and f.cid==dY and(db or(cG-fV)>=56)then
b2[#b2+1]={idx=bh,c=f}end
end
if#b2==0 then return false end
if not db and c.rollHero(100)>22 then return false end
local ep=b2[c.rollHero(#b2)]local f=ep.c
local b=c.person
local ca=c.Politics and c.Politics.mayorCid==dY
local ec=c.Jobs and c.Jobs.current~=nil
local aD={1,2,3,4}if ec then aD[#aD+1]=5 end
if ca or(b and b.hasRec)then aD[#aD+1]=6 end
local ap=aD[c.rollHero(#aD)]if ap==K.lastReqTpl and#aD>1 then
ap=aD[1]==ap and aD[2]or aD[1]end
K.lastReqTpl=ap
K.lastReqDay=cG
K.friendReqDay[f.name]=cG
local fs=(ec and u(6,v(c.Jobs.current.weeklyPay/5)))or 10
local U=ap==1 and(24+c.rollHero(5)*6)or ap==2 and 30
or ap==3 and 10
or ap==4 and 8
or ap==5 and fs
or 16
K.pendingReq={idx=ep.idx,name=f.name,role=f.role,cid=f.cid,
tpl=ap,amt=U,}if aA then
aA.stopReason=d('��  ('..f.name..') —  !')end
c.screen='friend_req'return true
end
local function fw()local aj=K.pendingReq;local b=c.person
if not aj or not b then c.screen='place';return end
local f=x.contacts[aj.idx]local c5=f and f.trust or 40
local ap=aj.tpl or 1
local U=aj.amt or 24
local de=u(4,v(U*0.4))c.header(d('� '),aj.name..' · '..K.friendTier(c5)..' '..c5..'/100')
local a2,bH,bx,bt,bs,bB,bA
if ap==1 then
a2=d('��   —       ($'..U..'). Ч   � ,    �. �?�')
bt=b.cash>=U
bs=b.cash>=de
bH=d('� -$'..U..' (+14 ,  )')bx=d('�  -$'..de..' (+4 )')bB=function()
b.cash=b.cash-U
local gi=(c5>=72)or(c.rollHero(100)<=75)K.owedReturns[#K.owedReturns+1]={name=aj.name,amt=gi and U or v(U*0.5),fullAmt=U,dueDay=(c.elapsed or 0)+14}if f then f.trust=B(f.trust+14,0,100)end
c.log(d('�'),d('� '..aj.name..' $'..U..'  .'))
end
bA=function()b.cash=b.cash-de
if f then f.trust=B(f.trust+4,0,100)end
end
elseif ap==2 then
a2=d('�Х      ,   $'..U..'    ! �    ?�')
bt=b.cash>=U
bs=b.cash>=10
bH=d('�  -$'..U..' (+10 ., +15 )')bx=d('��IPW^�^-$10 (-2 z)')bB=function()
b.cash=b.cash-U;b.stress=B((b.stress or 0)+10,0,100)local br=(c.rollHero(100)<=80)and U or v(U*0.6)K.owedReturns[#K.owedReturns+1]={name=aj.name,amt=br,fullAmt=U,dueDay=(c.elapsed or 0)+14}if f then f.trust=B(f.trust+15,0,100)end
c.log(d('�'),d('�  ($'..U..')  �  '..aj.name..'.'))end
bA=function()b.cash=b.cash-10;if f then f.trust=u(0,f.trust-2)end
end
elseif ap==3 then
a2=d('�Л      ! �    �    ($'..U..'). �  ,   ...�')bt=b.cash>=U and b.energy>=30 and b.health>25
bs=b.cash>=(U+8)bH=d('Р  (-$'..U..', -34 , +18 .)')
bx=d('�   (-$'..(U+8)..',  )')bB=function()b.cash=b.cash-U;b.energy=u(0,b.energy-34)b.stress=B((b.stress or 0)+18,0,100);b.health=u(1,b.health-4)if f then f.trust=B(f.trust+14,0,100)end
c.log(d('�'),d('�      '..aj.name..' (-$'..U..', +18 .).'))end
bA=function()b.cash=b.cash-(U+8);if f then f.trust=B(f.trust+8,0,100)end
end
elseif ap==4 then
a2=d('��   �  —  /  $'..U..'      �. �?�')bt=b.cash>=U and b.energy>=26
bs=b.energy>=18
bH=d('�   (-$'..U..', -28 , +14 .)')
bx=d('� 1  (-16 , +6 ., -3 )')bB=function()b.cash=b.cash-U;b.energy=u(0,b.energy-28);b.stress=B((b.stress or 0)+14,0,100)if c.EduLaw and c.EduLaw.course then c.EduLaw.course.missed=(c.EduLaw.course.missed or 0)+1 end
if f then f.trust=B(f.trust+12,0,100)end
c.log(d('�'),d('�  �   '..aj.name..'.'))end
bA=function()b.energy=u(0,b.energy-16);b.stress=B((b.stress or 0)+6,0,100)
if f then f.trust=u(0,f.trust-3)end
end
elseif ap==5 then
a2=d('��  ,       ! � �   �  / (-$'..U..')?»')
bt=(b.cash>=U or(c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1))and b.energy>=24
bs=true
bH=d('�  (-$'..U..', +15 ., +15 )')bx=d('�    (+8 ., -4 )')
bB=function()if c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1 then
c.Jobs.current.shiftsDone=c.Jobs.current.shiftsDone-1
else
b.cash=u(0,b.cash-U)end
b.energy=u(0,b.energy-24);b.stress=B((b.stress or 0)+15,0,100)if f then f.trust=B(f.trust+15,0,100)end
c.log(d('�'),d('� �   '..aj.name..' (  ).'))end
bA=function()b.stress=B((b.stress or 0)+8,0,100);if f then f.trust=u(0,f.trust-4)end
end
else
local ca=c.Politics and c.Politics.mayorCid==aj.cid
a2=ca
and d('�Тf�I�AdG�! МI��d�W^Jф �C��J�? ГGY]��DEjLJS�F�fCz...�')
or d('�У ~i�Y~����d�! �z�A��O��u YMD[? Р��I[]+�]=!�')bt=true
bs=b.cash>=14
bH=ca and d('�   (-8% , +14 )')
or d('� �� (+12 ., +14 )')bx=d('� $14   ф  (+5 )')bB=function()if ca and c.Politics and c.Politics.changeApproval then
c.Politics.changeApproval(aj.cid,-8)else
b.hasRec=false;b.stress=B((b.stress or 0)+12,0,100)end
if f then f.trust=B(f.trust+14,0,100)end
c.log(d('�'),d('Р �   '..aj.name..'.'))
end
bA=function()b.cash=b.cash-14;if f then f.trust=B(f.trust+5,0,100)end
end
end
if c.Talk then a2=c.Talk.request(aj,a2)end
c.card(8,68,116,124);c.Face.who(13,74,1.06,{name=aj.name,cid=aj.cid,role=aj.role},2)local o=u(250,c.wrapAt(a2,136,76,332,27)+20)
local function da()K.pendingReq=nil
if c.Week and c.Week.lastReport and not c.Week.lastReport.seen then
c.screen='week_report'else
c.screen='place'end
end
c.btn(8,o,464,70,bH,function()if not bt then
c.err=d('�CQ�= @B@ ~LV^L��B—RNSCW��r@BiT!')
return
end
q.tx(function()bB();da()end)end)c.btn(8,o+80,464,70,bx,function()if not bs then
c.err=d('�C&�D�� L��I��r=KuDt— ���iTQ.')return
end
q.tx(function()bA();da()end)
end)local c7=(ap==6)and 20 or 18
c.btn(8,o+160,464,70,d('� (-'..c7..' )'),function()q.tx(function()if f then f.trust=u(0,f.trust-c7)end
c.log(d('�'),d('�    ('..aj.name..') —   (-'..c7..').'))
da()end)end)end
c.Social=K
q.reg('social',{townPeople=K.townPeople,tryTriggerFriendRequest=K.tryTriggerFriendRequest,day_step=function(b,aA)for s=#K.owedReturns,1,-1 do
local aX=K.owedReturns[s]if(c.elapsed or 0)>=aX.dueDay then
b.cash=b.cash+aX.amt
if aX.fullAmt and aX.amt<aX.fullAmt then
c.log(d('�'),d(aX.name..'    $'..aX.amt..'  $'..aX.fullAmt..',    .'))
else
c.log(d('�'),d(aX.name..'    +$'..aX.amt..'  �!'))end
table.remove(K.owedReturns,s)end
end
end,week_end=function(b,aA)local bQ=c.elapsed or 0
for C,f in ipairs(x.contacts)do
local fU=K.talkDay[f.cid..':'..f.name]or-99
if(f.trust or 0)>15 and bQ-fU>14 then f.trust=f.trust-1 end
end
for e,g in pairs(K.talkDay)do if bQ-g>60 then K.talkDay[e]=nil end end
K.tryTriggerFriendRequest(aA)end,extra=function()return{ow=K.owedReturns,pr=K.pendingReq,ld=K.lastReqDay,lt=K.lastReqTpl,fd=K.friendReqDay,hd=K.helpedDay,td=K.talkDay}
end,setExtra=function(p)K.owedReturns,K.pendingReq=p.ow or{},p.pr
K.lastReqDay,K.lastReqTpl=p.ld or-40,p.lt or 0
K.friendReqDay,K.helpedDay,K.talkDay=p.fd or{},p.hd or{},p.td or{}K.selectedNpc,K.lastLine=nil,nil
end,screens={friend_req=fw},})
end
do
local c=q.V
local E,O,u,v,B=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aT,aN,aR=c.L,c.Ltbl,c.esc,c.unesc
local y=c.World
local cr={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local cW={}local cq={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local cV={}
local eT={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local eS={}local e7={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local e6={}local eR={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local eQ={}
local t={}function t.statNames()return c.ru and e7 or e6 end
function t.illName(f1)return aT(eR,eQ,(f1 or 0)+1)end
function t.rollName(b)local b6=b.sex==1 and(c.ru and cr or cW)or(c.ru and cq or cV)local ei=c.ru and eT or eS
local e=c.rollHero(#ei)b.name=b6[c.rollHero(#b6)]..' '..ei[e]..(c.ru and b.sex==2 and(e==3 or e==4 or e>=7)and'а'or'')end
function t.reroll()c.hr=1+((c.hr or 19)+E(c.now())%99991+c.seq*17+c.start*103)%100001
local b={sex=c.rollHero(2),age=17+O(c.rollHero(40),c.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}t.rollName(b)for C=1,15 do
local e=c.rollHero(6)while b.stats[e]>=9 do e=e%6+1 end
b.stats[e]=b.stats[e]+1
end
b.look=c.Face and c.Face.random(b.sex)or nil
c.candidate=b
return b
end
function t.freePoints(b)local R=b.stats
return 33-(R[1]+R[2]+R[3]+R[4]+R[5]+R[6])end
function t.birthYear(b)return c.base-b.age-(((b.m or 7)>7 or((b.m or 7)==7 and(b.day or 1)>1))and 1 or 0)end
function t.age(b)if not b then return 22 end
local b1=b.birthY or t.birthYear(b)local dZ=c.current()return c.year-b1-((dZ<(b.m or 7)or(dZ==(b.m or 7)and c.day<(b.day or 1)))and 1 or 0)
end
function t.spawn(fg)local ak=y.Cities()local a4={}for M,a in ipairs(ak)do
if not a.ghost and a.pop>0 and(not a.roadNet or a.roadNet==y.mainNet)then a4[#a4+1]=M end
end
local b=fg or c.person or t.reroll()b.stats=b.stats or{5,5,5,6,6,6}b.m=b.m or c.rollHero(12)
b.day=b.day or c.rollHero(28)b.birthY=t.birthYear(b)local bg=a4[c.rollHero(#a4)]for C=1,12 do
local eG=a4[c.rollHero(#a4)]if(ak[eG].founded or 1500)<=b.birthY then bg=eG;break end
end
b.home=bg
local a9=c.rollHero(3)==1 and a4[c.rollHero(#a4)]or bg
local bJ=q.mods.story
if bJ and bJ.pickTown then
local cQ,f5=bJ.pickTown(a4)if cQ then a9=cQ;if f5 then bg=cQ;b.home=cQ end end
end
b.startCid=a9
b.start=ak[a9].cells[1]c.hero,c.sel,c.center=b.start,b.start,b.start
local b8=ak[bg]local d4=c.rollHero(100)b.familyTier=d4<=20 and 3 or d4<=68 and 2 or 1
local fN=b8.services and b8.services[1]and b8.services[1].open>0
b.edu=1
if fN and(b.familyTier>=2 or c.rollHero(100)<=55)then
b.edu=2
if b.age>=21 and b.familyTier==3 and b8.services[2]and b8.services[2].open>0 and b.stats[4]>=6 then
b.edu=4
elseif b.age>=20 and b.stats[3]>=6 and c.rollHero(2)==1 then
b.edu=3
end
end
b.cash=b.familyTier==3 and(85+c.rollHero(60))or b.familyTier==2 and(28+c.rollHero(30))or(8+c.rollHero(14))
b.chronic=c.rollHero(4)==1 and 1 or 0
b.housing=a9==bg and'relatives'or'none'b.homeCid=a9==bg and bg or 0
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
c.log('',d(b.name..'  �   . '..y.title(ak[a9])..'.'))end
if c.Know then c.Know.onArrive(a9)end
if c.Store then c.Store.swapActiveTown(a9)end
if bJ and bJ.begin then bJ.begin(b,a9)end
if c.Family then c.Family.begin(b)end
return b
end
local eL={[0]=0,8,18,40,65}local eM={[0]=0.0,0.4,0.8,1.6,2.6}function t.maxVolume(b)local C,dS=0,0
if q.mods.transit and q.mods.transit.cargoBonus then C,dS=q.mods.transit.cargoBonus()end
return q.cfg.baseBagLiters+(eL[b.bagType or 0]or 0)+(dS or 0)
end
function t.trait(b,an)return b and b.traits and b.traits[an]end
function t.maxWeight(b)local c1=(t.trait(b,'lame')and-4 or 0)+(c.Odds and c.Odds.has('pack')and 10 or 0)if q.mods.transit and q.mods.transit.cargoBonus then c1=c1+(q.mods.transit.cargoBonus()or 0)end
return q.cfg.baseCarryKg+q.cfg.strCarryMult*(b.stats and b.stats[1]or 5)+(c1 or 0)end
function t.curWeight(b)local am=eM[b.bagType or 0]+(b.rations or 0)*0.5+(b.meds or 0)*0.1+(b.tent and 2.8 or 0)if q.mods.items_housing and q.mods.items_housing.bagWeight then
am=am+q.mods.items_housing.bagWeight()end
return v(am*10)/10
end
function t.curVolume(b)local am=(b.rations or 0)*0.7+(b.meds or 0)*0.2+(b.tent and 6.0 or 0)if q.mods.items_housing and q.mods.items_housing.bagVolume then
am=am+q.mods.items_housing.bagVolume()
end
return v(am*10)/10
end
function t.stepEnergy(b,fO)local fE=b.stats and b.stats[2]or 5
local fZ=B(t.curWeight(b)/u(1,t.maxWeight(b)),0,1.5)local ay=(1.25-0.05*fE)*(1+0.4*fZ)if t.trait(b,'lame')then ay=ay*(q.mods.items_housing and c.Items.hasItem(15)and 1.2 or 1.5)end
if c.Maim then ay=ay*c.Maim.step(b)end
local c0=math.ceil(fO*ay)if(b.illness or 0)==1 then return math.ceil(c0*1.25)elseif(b.illness or 0)>=2 then return c0*2 end
return c0
end
function t.healthCap(b)local Z=t.age(b)local c2=100-u(0,Z-50)-u(0,Z-70)
if t.trait(b,'lungs')then c2=c2-10 end
return B(c2,25,100)end
function t.heal(b,w)if b.health<t.healthCap(b)then b.health=O(t.healthCap(b),b.health+w)end
end
function t.illnessRisk(b,aZ)local J,dD=2,{}local function ad(w,gm,fD)J=J+w;dD[#dD+1]=d(gm,fD)end
local a=y.city(c.hero)local W=c.current()if W==12 or W<=2 then
if c.Items and c.Items.hasItem(17)then J=J+0 else ad(2,'зима без тёплой одежды','winter without a coat')end
end
if a and a.d and a.d.clean<=3 then ad(3,'грязный город','dirty town')end
if b.satiety<30 then ad(6,'недоедание','hunger')end
if b.energy<20 then ad(4,'усталость','exhaustion')end
if(b.stress or 0)>70 then ad(3,'нервы','stress')end
if t.age(b)>55 then ad(2,'возраст','age')end
if t.trait(b,'lungs')then ad(4,'слабые лёгкие','weak lungs')end
if aZ=='open'then ad(c.heat(c.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if c.Events and c.Events.illnessRisk then
local Q=c.Events.illnessRisk(y.S(c.hero))if Q>0 then ad(Q,'эпидемия','epidemic')end
end
if c.Odds and c.Odds.has('hard')then J=v(J/2)end
return J,dD
end
function t.sleepNight(b,aZ,gI)local aY=aZ=='home'and q.cfg.sleepHome
or aZ=='dorm'and q.cfg.sleepDorm
or(aZ=='tent'or aZ=='ride')and q.cfg.sleepTent
or q.cfg.sleepOpen
if c.Odds then aY=aY+(c.Odds.has('wind')and 8 or 0);if c.Odds.has('nine')and b.illness==0 then t.heal(b,1)end end
local bW=aZ~='open'
if c.heat(c.hero)<=0 and not bW then
aY=E(aY*0.5);b.health=u(0,b.health-6)end
if b.satiety<25 then aY=E(aY*0.65);b.health=u(0,b.health-3)end
b.energy=B(b.energy+aY,0,100)b.stress=u(0,v((b.stress or 0)*(aZ=='home'and 0.86 or bW and 0.9 or 0.97)-0.4))
if b.satiety==0 then b.health=u(0,b.health-5)end
if b.illness==0 then
if bW and b.satiety>=35 then t.heal(b,1)end
if c.rollHero(1000)<=t.illnessRisk(b,aZ)then
b.illness=1
c.log(d('З'),d('�f�D@�IBDUC�D.'))
end
elseif b.illness==1 then
local fq=aZ=='home'and 40 or bW and 25 or 5
local J=c.rollHero(100)if J<=fq then b.illness=0
elseif J>(bW and(b.satiety<30 and 92 or 98)or 80)then b.illness=2 end
elseif b.meds>0 then
b.meds=b.meds-1;b.illness=b.illness-1
elseif bW and b.satiety>=35 and c.rollHero(100)<=12 then
b.illness=b.illness-1
else
b.health=u(0,b.health-(b.illness==3 and 10 or 4))end
b.happy=B(v((b.happy or 70)*0.85+(b.mood or 60)*0.15),0,100)local W=(b.mood or 60)-((b.stress or 0)>60 and 1 or 0)b.mood=B(W>60 and W-u(1,E((W-60)*0.1))or W<50 and W+1 or W,0,100)
if b.health<=0 then b.alive=false;b.deathCause=b.deathCause or(b.satiety==0 and'hunger'or b.illness>0 and'illness'or'exhaustion')end
end
function t.birthday(b)b.age=t.age(b)if b.stats and c.Odds then c.Odds.birthday(b)end
b.health=O(b.health,t.healthCap(b))
end
function t.migrateFrom11(fF,gH)local dk,f9,fd=(fF or''):match('^|([^|]+)|([%d,]+)|(.*)$')local m={}for G in(f9 or''):gmatch('%d+')do m[#m+1]=tonumber(G)end
local b=t.reroll()if dk and#m==10 then
b.name,b.sex,b.age=dk,m[1],m[2]
b.stats={5,B(m[3],1,10),5,5,5,B(m[4],1,10)}b.m,b.day,b.home,b.start,b.travel=m[6],m[7],m[8],m[9],m[10]b.skills={work=10,nav=m[4]*8,drive=m[5]*8,count=20}end
c.person=t.spawn(b)if dk and#m==10 then c.hero=m[9];c.sel=m[9];c.center=m[9]end
c.logbook={}for g in(fd or''):gmatch('[^;]+')do c.logbook[#c.logbook+1]=g end
end
function t.bioLines(b)local ak,V=y.Cities(),y.Countries()local df=ak[b.home or 1]or ak[1]local H=ak[b.startCid or 1]or df
local fC=({d('Бe~JiVD'),
d('ШW�^Q�Q'),d('Р�hVC@�'),d('��]O�SU'),})[b.edu or 1]local fI=({d('�~@AuVFJ�YM�L��^z.'),
d('�Y~J�~�F� +dtB��.'),d('��hY~�~ENOB&�.'),})[b.familyTier or 2]local f4=b.startCid~=b.home
and d('�N� �u YM]BtH')..y.title(H)..'.'or b.outcast and d('�~�K�IF��Ip��.')or b.noKin and d('РX� +]jDM.')
or d('РX�CK�I.')local fi=(b.chronic or 0)>0
and d('��hVD*It� BJRe��DfT.')or d('ХGO�� =dtjp�V.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',b.day or 1,b.m or 7,b.birthY or 1910,y.title(df),y.title(V[df.country])),fI,d('�JeO*')..fC,f4,fi,}end
local co={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local eO={}function t.craftName(i)return(c.ru and co or eO)[i or 3]or co[3]end
function t.brainy(f)return f~=nil and(f>=11 and f<=16 or f==22)end
function t.craftCount()return#co end
function t.craftLevel(b,i)return(b and b.crafts and b.crafts[i])or 0 end
function t.craftWageBonusPct(b,i)local ax=t.craftLevel(b,i)local ay=t.brainy(i)and 0.40 or 0.25
return E(ax*ay)
end
function t.craftRankTitle(ax)if ax>=90 then return d('�')elseif ax>=70 then return d('З')elseif ax>=45 then return d('М')elseif ax>=20 then return d('�X�DN')else return d('У')end
end
function t.gainCraft(b,i,bk)if not b or not i or i<1 or i>#co then return 0 end
b.crafts=b.crafts or{}local ar=b.crafts[i]or 0
bk=bk or 1;if bk>0 and c.Odds and c.Odds.has('learn')then bk=bk+E(bk/2)+(bk%2==1 and(c.elapsed or 0)%2 or 0)end
local dl=B(ar+bk,0,100)
b.crafts[i]=dl
b.skills.work=u(b.skills.work or 5,dl)return dl
end
function t.pack()local b=c.person
if not b then return''end
local R=b.stats or{5,5,5,5,5,5}for C,e in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do b[e]=v(b[e]or 0)end
local cy={}for e,G in pairs(b.crafts or{})do if G>0 then cy[#cy+1]=e..':'..G end end
table.sort(cy)return table.concat({aN(b.name or''),b.sex or 1,b.age or 22,b.m or 7,b.day or 1,b.birthY or 1910,R[1],R[2],R[3],R[4],R[5],R[6],b.home or 1,b.startCid or 1,b.start or 1,b.familyTier or 2,b.edu or 1,
b.cash or 0,b.chronic or 0,aN(b.housing or'none'),b.homeCid or 0,b.health or 90,b.energy or 90,b.satiety or 80,b.mood or 70,b.stress or 0,b.happy or 70,b.illness or 0,b.rations or 0,b.meds or 0,b.bagType or 1,b.tent and 1 or 0,b.alive and 1 or 0,aN(table.concat(cy,';'))},',')
end
function t.unpack(Y)if not Y or Y==''then t.spawn();return end
local a={}for aQ in(Y..','):gmatch('([^,]*),')do a[#a+1]=aQ end
if#a<30 then t.spawn();return end
local dW={}if a[34]and a[34]~=''then
for ge in aR(a[34]):gmatch('[^;]+')do
local e,G=ge:match('^(%d+):(%d+)$')if e then dW[tonumber(e)]=tonumber(G)end
end
end
c.person={name=aR(a[1]),sex=tonumber(a[2])or 1,age=tonumber(a[3])or 22,m=tonumber(a[4])or 7,day=tonumber(a[5])or 1,birthY=tonumber(a[6])or 1910,stats={tonumber(a[7]),tonumber(a[8]),tonumber(a[9]),tonumber(a[10]),tonumber(a[11]),tonumber(a[12])},
home=tonumber(a[13])or 1,startCid=tonumber(a[14])or 1,start=tonumber(a[15])or 1,familyTier=tonumber(a[16])or 2,edu=tonumber(a[17])or 1,cash=tonumber(a[18])or 0,chronic=tonumber(a[19])or 0,housing=aR(a[20]),homeCid=tonumber(a[21])or 0,health=tonumber(a[22])or 90,energy=tonumber(a[23])or 90,satiety=tonumber(a[24])or 80,
mood=tonumber(a[25])or 70,stress=tonumber(a[26])or 0,happy=tonumber(a[27])or 70,illness=tonumber(a[28])or 0,rations=tonumber(a[29])or 0,meds=tonumber(a[30])or 0,bagType=tonumber(a[31])or 1,tent=tonumber(a[32])==1,alive=tonumber(a[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=dW,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local dE={}for e in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do dE[e]=true end
function t.extra()local D={}for e,G in pairs(c.person or{})do if not dE[e]and type(e)=='string'then D[e]=G end end
return D
end
function t.setExtra(a)if not c.person then return end
for e,G in pairs(a)do c.person[e]=G end
c.person.traits=c.person.traits or{}
end
c.Hero=t
q.reg('hero_health',t)
end
do
local c=q.V
local E,O,u,v,B=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aK=c.L,c.roll
local t=c.Hero
local S={}c.Face=S
S.PARTS={{{'Л�'},8},{{'��'},16},{{'Ц�[�'},3},{{'Г'},6},{{'Б'},6},
{{'�'},6},{{'Р'},6},{{'Б, '},9},{{'�'},9},{{'��'},13},{{'��'},7},{{'�'},6},}local al,aB=1,nil
local aq=true
local a8,a1=math.sin,math.cos
local function z(b,ao)
local w,D=#b/2,{}local function ct(s)if ao then s=u(1,O(w,s))else s=(s-1)%w+1 end;return b[s*2-1],b[s*2]end
local e=w>18 and 2 or w>12 and 3 or 4
for s=1,ao and w-1 or w do
local cZ,c_=ct(s-1);local b0,b1=ct(s);local b3,b4=ct(s+1);local d0,d1=ct(s+2)for k=0,e-1 do
local a=k/e;local eA,eB=a*a,a*a*a
D[#D+1]=0.5*(2*b0+(b3-cZ)*a+(2*cZ-5*b0+4*b3-d0)*eA+(3*b0-cZ-3*b3+d0)*eB)D[#D+1]=0.5*(2*b1+(b4-c_)*a+(2*c_-5*b1+4*b4-d1)*eA+(3*b1-c_-3*b4+d1)*eB)end
end
if ao then D[#D+1],D[#D+2]=b[w*2-1],b[w*2]else D[#D+1],D[#D+2]=D[1],D[2]end
return D
end
local function es(a)if#a>=4 then aB[#aB+1]=a end end
local function T(k,_)for e=0,_ or 1 do
local a={}for s=1,O(#k,120),2 do a[s]=v(k[s]*al)+(e==1 and 1 or e==3 and-1 or 0);a[s+1]=v(k[s+1]*al)+(e==2 and 1 or 0)end
es(a)end
end
local function ah(av,_)for C,b in ipairs(av)do T(b,_)end end
local function bm(k,b7,cA,bb)local cw,cL=a1(bb or 0),a8(bb or 0)local b,a0,bG={},1e9,-1e9
for s=1,#k,2 do local p,o=k[s]*al,k[s+1]*al;b[s],b[s+1]=p*cw+o*cL,o*cw-p*cL;a0,bG=O(a0,b[s+1]),u(bG,b[s+1])end
local ao={}local function D(f)if#f.p>(aq and 2 or 4)or#f.p==4 and math.abs(f.p[3]-f.p[1])>2 then es(f.p)end end
local function ad(f,p,o)if bb then p,o=v(p*cw-o*cL),v(p*cL+o*cw)end;f.p[#f.p+1]=p;f.p[#f.p+1]=o end
for o=E(a0),E(bG),b7 do
local G,aG=o+0.5,{}for s=1,#b-3,2 do local I,g=b[s+1],b[s+3];if(I<=G)~=(g<=G)then aG[#aG+1]=b[s]+(G-I)/(g-I)*(b[s+2]-b[s])end end
table.sort(aG)local ch={}for s=1,#aG-1,2 do
local m,I=v(aG[s]),v(aG[s+1])-1
if cA then
local j={}for C,f in ipairs(cA)do for Q=1,#f-3,2 do local W,w=f[Q+1]*al,f[Q+3]*al;if(W<=G)~=(w<=G)then j[#j+1]=v((f[Q]+(G/al-f[Q+1])/(f[Q+3]-f[Q+1])*(f[Q+2]-f[Q]))*al)end end end
table.sort(j)for C,p in ipairs(j)do if p>m and p<I then ch[#ch+1]={m,p-1};m=p+1 end end
end
if I>=m then ch[#ch+1]={m,I}end
end
local bQ={}for C,R in ipairs(ch)do
local f
for e,X in ipairs(ao)do if X.a<=R[2]and X.b>=R[1]then f=table.remove(ao,e);break end end
if f and#f.p>108 then local w=#f.p;local a={p={f.p[w-1],f.p[w]},a=f.a,b=f.b,x=f.x};D(f);f=a end
if not f then f={p={},x=R[1]};ad(f,R[1],o)else
local a=B(f.x,u(f.a,R[1]),O(f.b,R[2]))if b7==1 then if a~=f.x then ad(f,a,o-1)end;ad(f,a,o);f.x=a end
end
local Q,A=R[1],R[2];if(f.x-Q)>(A-f.x)then Q,A=A,Q end
if b7>1 or Q~=f.x then ad(f,Q,o)end;ad(f,A,o)f.a,f.b,f.x=R[1],R[2],A;bQ[#bQ+1]=f
end
for C,X in ipairs(ao)do D(X)end
ao=bQ
end
for C,X in ipairs(ao)do D(X)end
end
local function aa(k,cA)bm(k,1,cA)end
local function bM(k,bb,b7)if aq then bm(k,b7 or 3,nil,bb or 0.8)end end
local function az(k,dd)local a0,bG=1e9,-1e9
for s=2,#k,2 do a0,bG=O(a0,k[s]),u(bG,k[s])end
a0=u(a0,dd or a0)for o=E(a0*al),E(bG*al),3 do
local G,aG=(o+1.5)/al,{}for s=1,#k-3,2 do local m,I,f,g=k[s],k[s+1],k[s+2],k[s+3];if(I<=G)~=(g<=G)then aG[#aG+1]=m+(G-I)/(g-I)*(f-m)end end
table.sort(aG)for s=1,#aG-1,2 do local m,I=v(aG[s]*al),v(aG[s+1]*al);if I>m then aB[#aB+1]={m,o,I-m,w=3}end end
end
end
local function ae(p,o,F,j)aB[#aB+1]={v(p*al),v(o*al),u(1,v(F*al)),w=u(1,v(j*al))}end
local function f2(j)local D,w={},#j;for s=1,w,2 do D[#D+1]=50+j[s];D[#D+1]=j[s+1]end;for s=w-1,1,-2 do if j[s]>0 then D[#D+1]=50-j[s];D[#D+1]=j[s+1]end end;return D end
local function d7(b)local X={};for s=1,#b,2 do X[s],X[s+1]=100-b[s],b[s+1]end;return X end
local function aH(p,o,J,w,gn)local b={};w=w or 12;for e=0,w do local m=e/w*6.2832;b[#b+1]=p+a1(m)*J;b[#b+1]=o+a8(m)*(gn or J)end;return b end
local function be(p,o,J)aa(aH(p,o,J,8))end
local e3={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cs={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local dJ={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cs,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cs,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cs,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cs,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function S.parse(R)local a={}for w in tostring(R or''):gmatch('%d+')do a[#a+1]=tonumber(w)end
for e,b in ipairs(S.PARTS)do a[e]=u(1,O(b[2],a[e]or 1))end
return a
end
local dG={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local cX={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function S.random(go,R,aU)local function J(e,w)return R and aK(R,990+e,w)or c.rollHero(w)end
local A=go==2
local function aC(e,a)return a[J(e,#a)]end
local ag=A and aC(1,{6,7,8,9,10,14,15,16,7,14})or aC(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local fk=dG[aU]and J(13,4)>1 and dG[aU]or A and aC(10,{1,4,3,6,4})or aC(10,{1,2,3,5,6,2})local gx=cX[aU]and J(14,5)<=(aU==24 and 4 or 2)and not(A and cX[aU]==4)and cX[aU]or J(11,3)==1 and(A and aC(12,{2,9,6,3,9})or aC(12,{2,3,4,5,2,12}))or 1
return table.concat({A and aC(2,{1,2,4,5,7,8})or J(2,8),ag,J(3,3),A and aC(4,{1,2,4,4,6,5})or aC(4,{1,2,3,5,6,1}),A and aC(5,{2,5,1,4,2})or J(5,6),A and aC(6,{1,2,5,1,4})or J(6,6),A and aC(7,{1,2,3,3,4,6})or aC(7,{1,2,4,5,1,6}),A and 1 or J(8,2)==1 and 1 or J(9,9),fk,gx,J(15,7),J(16,2)==1 and 1 or J(17,6)},'.')
end
local function cC(R)local w=7;for s=1,#(R or'')do w=(w*31+R:byte(s))%99991 end;return w end
function S.of(b)if not b.look then b.look=S.random(b.sex,cC(b.name))end
local a=b.traits
if a and(a.eye or a.blind)then local k=S.parse(b.look);k[10]=a.blind and 13 or 8;return table.concat(k,'.')end
return b.look
end
local dI={}for w in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do dI[w]=true end
function S.full(an,i)
if an:find(' ')then return an end
local cp=c.Family
if cp and cp.p and cp.p.n:match('^%S+')==an then return cp.p.n end
if c.Social and i then for C,k in ipairs(c.Social.townPeople(i))do if k.name:match('^%S+')==an then return k.name,k end end end
for C,f in ipairs(c.Know.contacts)do if f.name:match('^%S+')==an then return f.name,f end end
return an
end
function S.who(p,o,bE,X,a5)local an,k=S.full(X.name,X.cid)local bf,aU,Z=X.fem,X.craftId or k and k.craftId,X.age or k and k.age
if bf==nil then bf=dI[an:match('^%S+')or'']or false end
local cK=X.role or k and k.role
if not aU and cK then for e=1,c.Hero.craftCount()do if cK:find(c.Hero.craftName(e),1,true)then aU=e;break end end end
local j=cC(an)S.draw(p,o,bE,X.look or S.random(bf and 2 or 1,j,aU),Z or 24+j%38,a5)end
function S.kid(e)if not e.look then
local j,m=cC(e.n)+(e.b or 0),S.parse(S.of(c.person))local k=c.Family and c.Family.p
local I=k and S.parse(S.random(k.f and 2 or 1,cC(k.n)))or S.parse(S.random(e.f and 2 or 1,j+5))
local f=S.parse(S.random(e.f and 2 or 1,j))for C,aW in ipairs({1,3,4,5,6,7,11})do f[aW]=aK(j,60+aW,2)==1 and m[aW]or I[aW]end
f[8],f[10]=1,1
e.look=table.concat(f,'.')end
return e.look
end
local e2={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function ff(A,Z,a5)local _=aq and 1 or 0
local ev=(Z>=58 and A[3]==1)and 3 or Z>=66 and 3 or A[3]local bj=e2[A[11]]if Z<15 then bj={12.6,55,1,1};A[8],A[9],A[10],A[1]=1,A[9]%2==1 and 3 or 1,1,A[1]%2==1 and 2 or 3;if A[4]==3 then A[4]=2 end;if A[5]==3 then A[5]=5 end end
local as,L,f8,n=bj[1],bj[2],64+bj[3],75+bj[4]local af=e3[A[1]]local F=af[7]local at,I=A[10],A[8]local ag=dJ[A[2]]or nil
if ag and ag[2]and(at==4 or at==5 or at==10 or at==11)and not ag[1]and not ag.two then ag=dJ[2]end
local function aI(b,gs,bb)
local H={}for e,k in ipairs(gs or{})do H[e]=z(k,true)end
if ev==1 then aa(b,aq and H or nil)else az(b);if ev==2 then if aq then bm(b,2,H,1.2)else bm(b,2,nil,1.2)end else for C,k in ipairs(H)do T(k,0)end end;T(b,_)end
end
if ag and ag[1]then aI(z(ag[1]),ag[4])end
local br=ag and ag[1]if br then az({38,74,62,74,63,100,37,100,38,74})end
ah({z({39,78,38.5,90,34,96},true),z({61,78,61.5,90,66,96},true)},_)bm({40,80,60,80,61,92,54,94,40,87,40,80},aq and 2 or 3)local f=A[9]local dR=z({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local a_={table.unpack(dR)};a_[#a_+1],a_[#a_+2]=0,113
if br or f~=2 and f~=6 and f~=7 then az(a_,not br and 96)end
local gy={48,100,52,100,54,113,46,113,48,100}if f==1 then ah({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},_);be(52.5,107,1);bM({70,96,95,102,100,113,76,113,70,96})
elseif f==2 then aa(a_);az({37,91,50,114,63,91,50,98,37,91});ah({{37,91,43,103,50,99,57,103,63,91}},0);aa(gy);ae(24,103,8,1);ae(30,96,1,9);ae(69,96,1,9)elseif f==3 then ah({z({36,91,42,98,50,100,58,98,64,91},true),z({33,94,40,102,50,104,60,102,67,94},true)},_);for e=0,5 do local p=8+e*14;T({p,111,p+4,105,p+8,111,p+12,105},0)end
elseif f==4 then bm(a_,3,{z({34,93,41,106,50,110,59,106,66,93},true)},-0.6);az(z({36,90,42,104,50,108,58,104,64,90,50,98}));T(z({35,92,41,105,50,109,59,105,65,92},true),_);for e=0,6 do local m=0.5+e*0.357;be(50+a1(m)*12,91+a8(m)*9,1.3)end
elseif f==5 then bm(a_,2,nil,0.5);az({37,91,50,114,63,91,50,98,37,91});ah({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},_)elseif f==6 then aa(a_);aa({37,84,63,84,65,97,35,97,37,84});ae(38,90,24,1);ae(38,94,24,1)
elseif f==7 then aa(a_);az({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for e=0,2 do ae(49,103+e*4,2.4,2.4)end;for C,k in ipairs({8,78})do ae(k,100,14,1);ae(k,103,14,1)end;ae(34,97,1,8);ae(65,97,1,8)elseif f==8 then ah({{37,92,43,102,50,99,57,102,63,92}},_);aa({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});ae(33,101,3,3);ae(64,101,3,3);ae(43,109,14,1)
else ah({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},_);bM({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);T(z({33,94,34,106,42,110,44,107},true),2);T(z({67,94,68,103,66,108},true),2);be(66,109,2.4)end
T(dR,_)for C,k in ipairs({-1,1})do local Q=z({50+k*(F-2),46,50+k*(F+3),43,50+k*(F+5.5),48,50+k*(F+3.5),56,50+k*(F-1),61});if br then az(Q)end;T(Q,_);if aq then T(z({50+k*(F+3),47,50+k*(F+0.5),51,50+k*(F+2.5),55},true),0)end end
local ey=z(f2(af));az(ey,not br and 74)local cN={50+af[5]+0.5,af[6],50+af[7],af[8],50+af[9],af[10],50+af[11],af[12],50+af[13],af[14],50+af[13]-4,af[14]-2,50+af[11]-6,af[12]-3,50+af[9]-9,af[10],50+af[7]-5,af[8]+3,50+af[5]-3,af[6]+2}
bM(z(cN),0.85);T(ey,_)local Q=A[4]for C,k in ipairs({-1,1})do
local p=50+k*as
local function aM(...)local a={...};for s=1,#a,2 do a[s]=p+k*a[s];a[s+1]=L+a[s+1]end;return a end
local j=Q==2 and 4.2 or Q==3 and 2 or Q==5 and 2.6 or 3.3
local bZ=Q==6 and z(aM(-6.5,1.5,-2,-2.6,3,-j-0.4,7.5,-2.2),true)or Q==5 and z(aM(-6.5,-0.6,-2,-j,3,-j+0.4,7,1.4),true)or z(aM(-6.5,0.8,-2.5,-j+0.3,2.5,-j,7,-0.2),true)
local f_=z(aM(-6.5,0.8,-2,j*0.75,3,j*0.7,7,Q==6 and-2 or Q==5 and 1.4 or-0.2),true)local ef=Q==2 and 2.7 or 2.4
aa(aH(p,L-(Q==3 and 0.2 or 0.5),ef,10,O(ef,j-0.4)))if aq then ae(p-1.3,L-1.9,1.1,1.1)end
T(bZ,aq and 2 or S.coarse and 0 or 1);if not S.coarse then T(f_,0)end
if aq and Q~=3 then T(z(aM(-5,-j-1.2,1,-j-2.6,7,-j+0.2),true),0)end
if Q==4 then ah({aM(6.5,-0.4,10,-3),aM(4.5,-2.4,7.5,-5.6),aM(2,-3.2,3.6,-6.4)},0)end
if Q==5 or Z>=50 then T(z(aM(-5,j+1.8,1,j+3.6,6,j+1.4),true),0)end
if aq then bM(aM(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),k>0 and 0.9 or 2.2,2)end
local J=A[5]local a=J==3 and 3.6 or J==5 and 1 or J==6 and 3 or 2.2
local m,W,cn=-9.5,-10.5,-7.5
if J==2 then m,W,cn=-8.5,-12.5,-8 elseif J==4 then m,W,cn=-11.5,-10.5,-6 elseif J==6 then m,W,cn=-7,-10,-10.5 elseif J==1 then m,W,cn=-9.5,-10,-9 end
aa(z(aM(-8,m,0,W,8.5,cn,1,W+a,-7.5,m+a)))
end
local w=A[6]local a6=w==4 and 7 or w==5 and 5 or w==1 and 4.2 or 5.2
local ac=f8+(w==2 and 2 or w==3 and 2.5 or w==1 and-1 or 0)local b0=w==3 and 4.5 or w==6 and 4.5 or 2.6
local gj=w==5 and z({52.5,ac-8,53,ac-5},true)or z({53.5,L-2,50+b0-(w==2 and 0.6 or 0),(L+ac)/2-1,w==6 and 51 or 52.5,ac-5,54,ac-2},true)
T(gj,w==3 and _ or 0)if w==5 then T(aH(50,ac-2.5,4,12,3.6),0)end
T(z({50-a6,ac-3,50-a6-0.6,ac,50-a6+2,ac+1.2,47.5,ac+0.4,50,ac+2,52.5,ac+0.4,50+a6-2,ac+1.2,50+a6+0.6,ac,50+a6,ac-3},true),0)aa(aH(50-a6*0.52,ac+0.4,1.5,8,0.9));aa(aH(50+a6*0.52,ac+0.4,1.5,8,0.9))
bM({53,L+4,56,ac-6,50+a6+2,ac-2,53.5,ac-3,53,L+4},0.6,2)if aq then ah({{49,ac+4,48.6,n-4},{51,ac+4,51.4,n-4}},0)end
local W=a5==1 and(A[7]==6 and 6 or 2)or a5==2 and 5 or A[7]local av,J,aO=-1,-1,0
if W==2 or W==6 then av,J,aO=-2.6,-2.6,1.2 elseif W==4 then av,J=0.6,-3 elseif W==5 then av,J,aO=2,2,-0.6 end
if W==6 then
local X=z({39,n+av,50,n-0.5,61,n+J,57,n+5,50,n+7,43,n+5});aa(X);ae(42.5,n+0.6,15,2)else
local dz=W==3 and 3.6 or 2
aa(z({40,n+av,46,n-dz,50,n-dz+1,54,n-dz,60,n+J,55,n+aO+0.7,50,n+aO+1,45,n+aO+0.7}))
T(z({39,n+av,45,n+aO+0.6,50,n+aO+0.8,55,n+aO+0.6,61,n+J},true),_)T(z({43.5,n+aO+(W==3 and 4 or 3),50,n+aO+(W==3 and 6 or 4.6),56.5,n+aO+(W==3 and 4 or 3)},true),0)end
if aq and I~=4 and I~=5 and I~=8 then bM({45,n+7,55,n+7,53,n+9.5,47,n+9.5,45,n+7},0,2)end
if W==2 and aq then ah({z({37,n-5,35,n-2,36,n+1},true),z({63,n-5,65,n-2,64,n+1},true)},0)end
local ai=af[16]-89
if I==5 or I==8 then
local g=I==8 and 14 or 0
local b=z({50-F+0.5,50,50-F,66,34,84+ai+g*0.5,42,94+ai+g,50,97+ai+g,58,94+ai+g,66,84+ai+g*0.5,50+F,66,50+F-0.5,50,50+F-5,62,61,n-6,50,n-5,39,n-6,50-F+5,62})
aI(b,{{30,70,37,84+ai,43,93+ai+g},{42,84,46,92+ai+g},{57,84,54,93+ai+g},{70,70,63,84+ai,58,92+ai+g}})local X=aH(50,n+1.5,9.5,12,4.6);az(X);aa(z({42,n+av*0.4,50,n-1,58,n+J*0.4,50,n+1.6}));T(z({44,n+3.4,50,n+4.8,56,n+3.4},true),0)
elseif I==4 then aI(z({43,n+7,50,n+5.5,57,n+7,56,93+ai,50,99+ai,44,93+ai}),{{47,n+8,48,96+ai},{53,n+8,52,96+ai}})elseif I==6 then for e=0,33 do local m=0.2+e*0.083;local k=F-4-e%3*3;local p,o=50+a1(m)*k,66+a8(m)*(20+ai-e%2*5);if o>n+3 or p<38 or p>62 then T({p,o,p+0.4,o+1.6},0)end end
elseif I==7 or I==9 then for C,k in ipairs({false,true})do local b={50-F-0.5,42,50-F+4,42,50-F+6,64,50-F+8,72,50-F+2,70,50-F-0.5,42};aI(k and d7(b)or b)end end
if I==2 or I==5 or I==8 then aI(z({50,n-6.5,57,n-6,64,n-0.5,56,n-1.5,50,n-2.4,44,n-1.5,36,n-0.5,43,n-6}),{{43,n-2,47,n-5},{57,n-2,53,n-5}})
elseif I==3 or I==9 then aI(z({50,n-6,57,n-5.6,65,n-7,70,n-10,69,n-4,60,n-0.6,50,n-2.2,40,n-0.6,31,n-4,30,n-10,35,n-7,43,n-5.6}))end
if Z>=40 then ah({z({42.5,ac,37.5,n-4,37,n+1},true),z({57.5,ac,62.5,n-4,63,n+1},true)},0)end
if Z>=52 then ah({z({37,33,50,31.5,63,33},true),z({40,29,50,27.5,60,29},true)},0)end
if Z>=60 then for C,k in ipairs({-1,1})do local p=50+k*(as+8);ah({{p,L-1,p+k*4,L-4},{p,L+1,p+k*4.5,L+1},{p,L+3,p+k*4,L+5.5}},0)end;ah({z({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local e=A[12]if e==2 then for k=0,10 do local p=k%2==0 and 34+k*1.1 or 56+k*1.1;be(p,ac-5+k*7%5,0.45)end
elseif e==3 then be(62,n-3,1.3)elseif e==4 then ah({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif e==5 then ah({z({50,84+ai,49.4,86+ai,50,88+ai},true),z({35,71,33.6,74,35,77},true),z({65,71,66.4,74,65,77},true)},0)
elseif e==6 then T({47.5,L-9,48.6,L-5},0);T({52.5,L-9,51.4,L-5},0)end
if ag and ag[2]then
if ag[2]=='curls'then
local b={}for k=0,14 do local m=3.35+k*0.253;local g=k%2==0 and 38 or 32;b[#b+1]=50+a1(m)*g;b[#b+1]=42+a8(m)*(g+2)end
for k=7,0,-1 do local m=3.4+k*0.5;b[#b+1]=50+a1(m)*25;b[#b+1]=43+a8(m)*(k%2==0 and 17 or 22)end
local H={};for k=0,6 do local m=3.6+k*0.4;local p,o=50+a1(m)*30,41+a8(m)*29;H[#H+1]={p-3,o+2,p-1,o-2,p+3,o-1,p+2,o+3}end
aI(z(b),H)else
local b=z(ag[2]);aI(b,ag[3]);if ag.two then aI(d7(b))end
end
if ag.bun then aI(aH(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ag.crown then for k=0,8 do local m=3.5+k*0.348;aI(aH(50+a1(m)*31,36+a8(m)*31,5.6,10,4.4))end end
if ag.braid then for k=0,4 do aI(aH(81-k*0.6,62+k*9,6.4-k*0.5,10,5.4),{{78-k,60+k*9,83-k,65+k*9}})end;aa({76,102,84,102,84,105,76,105,76,102})end
end
if at==2 then for C,k in ipairs({-1,1})do T(aH(50+k*as,L,8.6,18),_);T({50+k*(as+8.6),L-1,50+k*F,L-3},_)end;T(z({50-as+8.4,L-1,50,L-3,50+as-8.4,L-1},true),_)elseif at==3 then for C,k in ipairs({-1,1})do local p=50+k*as;T({p-9,L-6,p+9,L-6,p+7.5,L+6,p-7.5,L+6,p-9,L-6},3);aa({p-9.5,L-7,p+9.5,L-7,p+9,L-4.5,p-9,L-4.5,p-9.5,L-7});T({50+k*(as+9),L-5,50+k*F,L-4},2)end;T({47,L-3.5,53,L-3.5},2)
elseif at==4 then local b=z({14,31,15,14,34,2,66,1,86,13,86,31,50,25});az(b);bm(b,2,{z({24,24,34,10,52,6},true),z({60,23,68,12,76,12},true)},0.9);T(b,_);aa(z({19,31,50,24,81,31,76,37,50,32,24,37}))elseif at==5 then aa({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{z({32,12,36,3,44,1},true)});aa(z({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));ae(25,17,50,1);ae(25,20.5,50,1)
elseif at==6 then
local b=z({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});az(b);T(b,_);ah({z({26,30,38,16,58,10},true),z({18,60,20,78,34,92},true),z({82,60,80,78,66,92},true),z({46,94,40,104,36,108},true),z({54,94,60,104,66,108},true)},0)
for k=0,10 do local m=3+k*0.33;be(50+a1(m)*34,46+a8(m)*36,1.6)end
elseif at==7 then ah({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif at==8 then aa(aH(50-as,L,8.6,14,7.6));ah({{50-as-7,L-4,50-F,L-12},{50-as+6,L-5,50+F-2,25}},2)
elseif at==9 then for C,k in ipairs({-1,1})do local p=50+k*(F+3.5);T({p,58,p,61},0);be(p,64,2.6);if aq then ae(p-1.2,62.6,1,1)end end
elseif at==10 then local b=z({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});az(b);T(b,_);ah({z({36,18,34,4,30,-2},true),z({50,16,50,2},true),z({64,18,66,4,70,-2},true)},0);T(z({23,20,50,16,77,20},true),_)
elseif at==11 then aa(z({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local b={20,20,50,15,80,20,80,28,50,23,20,28,20,20};az(b);T(b,_);be(50,10,3);ae(48.5,4,3,10);ae(46,7.5,8,2.4);aa(z({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif at==13 then for C,k in ipairs({-1,1})do aa(aH(50+k*as,L,9,14,7.4))end;ah({{50-as,L-3,50+as,L-3},{50-as-8,L-2,50-F,L-4},{50+as+8,L-2,50+F,L-4}},1)elseif at==12 then aa(z({58,n+1,70,n+6,72,n+3,82,n+3,81,n+14,73,n+14,71,n+9,58,n+3.5}));ae(74,n+3.4,6,1);ah({z({77,n,80,n-6,76,n-12,80,n-18},true)},0)end
end
local cx,cd={},{}function S.draw(p,o,bE,ej,Z,a5)Z=Z or 30
local dP=Z<15 and 10 or Z>=66 and 66 or Z>=60 and 60 or Z>=58 and 58 or Z>=52 and 52 or Z>=50 and 50 or Z>=40 and 40 or 30
local bO=bE..':'..tostring(ej)..':'..dP..':'..(a5 or 0)
local av=cx[bO]if not av then
al,aB,aq=bE,{},bE>=0.7 and not S.coarse
ff(S.parse(ej),dP,a5)av={}for e,b in ipairs(aB)do
local I={b.w or 0}for s=1,#b do I[s+1]=B(b[s]+40,0,255)end
av[e]=string.char(table.unpack(I))end
aB=nil
cx[bO]=av;cd[#cd+1]=bO
if#cd>8 then cx[table.remove(cd,1)]=nil end
end
p,o=v(p),v(o)for C,b in ipairs(av)do
local F=b:byte(1)if F>0 then local m,I,f=b:byte(2,4);c.cut(p+m-40,o+I-40,f-40,F)else
local a,X={b:byte(2,-1)},o+c.oy-40
for s=1,#a,2 do a[s],a[s+1]=a[s]+p-40,a[s+1]+X end
c.g:polyline(a)end
end
end
function S.forget()cx,cd={},{}end
function t.portrait(p,o,b,bE,a5)S.draw(p,o,bE,S.of(b),b.birthY and t.age(b)or b.age,a5)end
local function fA()local b=c.candidate or c.person
if not b then c.screen='start';return end
local A=S.parse(S.of(b))c.header(d('�'))local eE=280
if c.frameOn then
eE=238
c.box(160,70,160,164);S.draw(175,84,1.3,b.look,b.age2 or t.age(b))else
c.box(144,66,192,206);S.draw(160,88,1.6,b.look,b.age2 or b.age)end
c.btn(8,84,128,60,d('�'),function()b.look=S.random(b.sex);c.dirty=true end)c.btn(344,84,128,60,b.age2 and d('�')or d('�'),function()b.age2=not b.age2 and 70 or nil end)for e,g in ipairs(S.PARTS)do
local p,o=8+(e-1)%2*236,eE+E((e-1)/2)*72
local function bb(w)A[e]=(A[e]-1+w)%g[2]+1;b.look=table.concat(A,'.');c.dirty=true end
c.text(p,o,d(g[1][1],g[1][2]),228,16,true)c.btn(p,o+20,72,46,'‹',function()bb(-1)end)c.bold(p+74,o+33,A[e]..' / '..g[2],80,18,true)c.btn(p+156,o+20,72,46,'›',function()bb(1)end)
end
if not c.frameOn then c.btn(8,724,464,64,d('Г'),function()b.age2=nil;if c.candidate then c.screen='creator'else c.dirty=true;c.screen='hero'end end)end
end
q.reg('face',{screens={face=fA}})
end
do
local c=q.V
local E,O,u,v,B=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aN,aR=c.L,c.esc,c.unesc
local y,l,x,t,bI=c.World,c.Civic,c.Know,c.Hero,c.Store
local aS={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local eZ={[1]={'У�+GC@B� ='},[2]={'�O��XqDhIy�O'},
[3]={'�&&V*-4 DMD'},[4]={'��    : +6 '},[5]={'Р �   +1  '},[6]={'М �  +1  '},
[7]={'��Ft+IByX'},[8]={'��e�X�C�z'},[9]={'Р�K[^���+G'},[10]={'З[V�yO�qMT'},
[15]={'ХGi* �'},[16]={'Гi*Jd[f� Jф'},[17]={'З�^�C�D�U�'},}local h={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}function h.catalog()return aS end
function h.def(M)return aS[M]end
function h.note(M)local w=eZ[M];return w and d(w[1],w[2])or''end
function h.shiftRelief(aW)return aW and(aW.load or 1)>=2 and h.hasItem(3)and 4 or 0 end
function h.bagWeight()
local F=0
for M,bl in pairs(h.bag)do
local g=aS[M]if g and not g[9]and M~=1 and M~=2 and M~=7 then F=F+g[4]*bl end
end
return F
end
function h.bagVolume()local G=0
for M,bl in pairs(h.bag)do
local g=aS[M]if g and not g[9]and M~=1 and M~=2 and M~=7 then G=G+g[5]*bl end
end
return G
end
function h.hasItem(M)local b=c.person
if M==1 then return(b and b.rations or 0)>0 end
if M==2 then return(b and b.meds or 0)>0 end
if M==7 then return b and b.tent==true end
return(h.bag[M]or 0)>0
end
function h.initTownState(i)local a=y.Cities()[i]
local H={cid=i,dirty=false,stock={},locker={},cash=a and(80+a.class*90)or 100}for C,g in ipairs(aS)do
if c.year>=g[7]then
local bq=(a and a.ghost)and 0 or(a and a.class==1 and g[8]>4 and g[8]~=7)and 0 or(3+(i+g[1])%6)H.stock[g[1]]=bq
end
end
return H
end
function h.packTownState(H)local dr,ds={},{}for e,G in pairs(H.stock or{})do dr[#dr+1]=e..':'..G end
for e,G in pairs(H.locker or{})do if G>0 then ds[#ds+1]=e..':'..G end end
return(H.cash or 100)..'|'..table.concat(dr,',')..'|'..table.concat(ds,',')end
function h.unpackTownState(i,Y)
local H=h.initTownState(i)local dX,gc,gd=(Y or''):match('^(%d+)|([^|]*)|(.*)$')if not dX then return H end
H.cash=tonumber(dX)or 100;H.stock={};H.locker={}for aQ in gc:gmatch('[^,]+')do local e,G=aQ:match('^(%d+):(%d+)$');if e then H.stock[tonumber(e)]=tonumber(G)end end
for aQ in gd:gmatch('[^,]+')do local e,G=aQ:match('^(%d+):(%d+)$');if e then H.locker[tonumber(e)]=tonumber(G)end end
return H
end
function h.localPrice(a,cb)local ay=1.0
if a and a.now>0 then
for C,r in ipairs(a.items)do
if(r==9 and cb[8]==3)or(r==10 and cb[1]==2)or(r==26 and cb[1]==5)then
ay=0.8
end
end
end
if c.Events and c.Events.priceMult then ay=ay*c.Events.priceMult(a,cb[1])end
return u(1,v(cb[6]*ay))end
function h.buy(i,ab,dx)local b=c.person;local g=aS[ab]local a=y.Cities()[i]if not b or not g or not a or a.ghost or c.year<g[7]then return false,d('�')end
local H=bI.swapActiveTown(i)if(H.stock[ab]or 0)<=0 then return false,d('Тe pW@�')end
local aE=h.localPrice(a,g)if b.cash<aE then return false,d('�CQ�=')end
if g[9]and g[9]<=(b.bagType or 0)then return false,d('�A�j�CэZ.')end
if ab==7 and b.tent and not dx then return false,d('�MQ�Rr�C�.')end
if not dx and not g[9]then
if t.curWeight(b)+g[4]>t.maxWeight(b)then return false,d('�Nz E�q(�&+�T/�)')end
if t.curVolume(b)+g[5]>t.maxVolume(b)then return false,d('�CQ��At')end
end
return q.tx(function()b.cash=b.cash-aE
H.stock[ab]=H.stock[ab]-1
H.cash=H.cash+aE
H.dirty=true
if dx then
H.locker[ab]=(H.locker[ab]or 0)+1
elseif g[9]then
b.bagType=u(b.bagType or 0,g[9])elseif ab==1 then b.rations=(b.rations or 0)+1
elseif ab==2 then b.meds=(b.meds or 0)+1
elseif ab==7 then b.tent=true
else h.bag[ab]=(h.bag[ab]or 0)+1 end
x.record(i,'item_'..ab,'$'..aE,d(''),true)return true
end)end
function h.sell(i,ab)local b=c.person;local g=aS[ab];local a=y.Cities()[i]if not b or not g or not a or a.ghost or not h.hasItem(ab)then return false end
local H=bI.swapActiveTown(i)local dp=u(1,E(h.localPrice(a,g)*0.55))if(H.cash or 0)<dp then return false,d('� TC�B=K=')end
return q.tx(function()if ab==1 then b.rations=b.rations-1
elseif ab==2 then b.meds=b.meds-1
elseif ab==7 then b.tent=false
else
h.bag[ab]=h.bag[ab]-1
if h.bag[ab]<=0 then h.bag[ab]=nil end
end
b.cash=b.cash+dp
H.cash=H.cash-dp
H.stock[ab]=(H.stock[ab]or 0)+1
H.dirty=true
return true
end)end
function h.weeklyRoomRent(a)
local el=l.monthlyRoomRent(a)if not el then return nil end
return u(4,v(el*7/30))end
function h.startLease(i,bw)local b=c.person;local a=y.Cities()[i]if not b or not a or a.ghost then return false end
local bi=b.rentDebt or 0
if bi>0 and b.cash>=bi then q.tx(function()b.cash=b.cash-bi;b.rentDebt=0;c.lastMsg=d('���^+ A@� �h*')..c.dollars(bi);c.err=c.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,d('�YMALSC+ A@�*')..c.dollars(b.rentDebt)end
local cu=h.weeklyRoomRent(a)if not cu then return false end
local cT=bw=='dorm'and u(3,v(cu*0.65))
or bw=='apt'and v(cu*1.65)or cu
local bL=bw=='dorm'and 0 or cT
if b.cash<bL then return false,d('��h M A1 =.*')..c.dollars(bL)end
return q.tx(function()if h.lease then h.terminateLease()end
b.cash=b.cash-bL
h.lease={cid=i,kind=bw or'room',weekly=cT,monthly=cT*4,startDay=c.elapsed or 0,unpaidExact=0.0,deposit=bL,nightsLived=0}b.housing='rent';b.homeCid=i
x.record(i,'rent','$'..cT..d('/'),d('+d[ h'),true)
return true
end)end
function h.accrueRentNight()local P=h.lease
if not P then return 0 end
local bc=P.weekly or u(4,v((P.monthly or 28)/4))P.weekly=bc
P.unpaidExact=(P.unpaidExact or 0.0)+(bc/7.0)P.nightsLived=(P.nightsLived or 0)+1
if P.nightsLived%7==0 then
return h.settleAccruedRent()end
return 0
end
function h.settleAccruedRent()local P=h.lease;local b=c.person
if not P or not b then return 0 end
local b5=v(P.unpaidExact-1e-9)if b5<=0 then return 0 end
P.unpaidExact=u(0.0,P.unpaidExact-b5)local a7=O(b.cash,b5)
b.cash=b.cash-a7
local bU=b5-a7
if bU>0 then
local d8=O(P.deposit or 0,bU)P.deposit=(P.deposit or 0)-d8
bU=bU-d8
if bU>0 then b.rentDebt=(b.rentDebt or 0)+bU end
end
return b5
end
function h.terminateLease()local P=h.lease;local b=c.person
if not P or not b then return 0 end
local d5=math.ceil((P.unpaidExact or 0)-1e-6)local dj=(P.deposit or 0)-d5
if dj>=0 then
b.cash=b.cash+dj
else
local bi=-dj
local bS=O(b.cash,bi)b.cash=b.cash-bS
if bi>bS then b.rentDebt=(b.rentDebt or 0)+(bi-bS)end
end
h.lease=nil
h.syncHousing()c.dirty=true
return d5
end
function h.onHexEnter(f7)local f6=y.S(f7)if h.lease and f6~=h.lease.cid and not(c.Trip and c.Trip.cur)and not(c.Runs and c.Runs.cur)then
local fc=h.terminateLease()
if bI then
bI.pushPagedEntry(c.logbook,'logPages','lg',c.stamp(0)..' · '..d('��  dG�*hAp��FJ�K$')..fc)end
end
h.syncHousing()end
function h.syncHousing()local b=c.person
if not b then return end
local i=y.S(c.hero)local aJ=i and h.ownedHome[i]if c.Trip and c.Trip.hotel(i)then b.housing,b.homeCid='hotel',0
elseif h.lease and h.lease.cid==i then b.housing,b.homeCid='rent',i
elseif aJ and not aJ.tenant then b.housing,b.homeCid='own',i
elseif i and i==b.home and not b.noKin then b.housing,b.homeCid='relatives',i
else b.housing,b.homeCid='none',0 end
end
function h.homePrice(a)local bc=h.weeklyRoomRent(a)if not bc then return nil end
local au=l.econState(a)return v(bc*144*(au.id=='boom'and 1.2 or au.id=='decline'and 0.7 or 1))
end
function h.buyHome(i)local b=c.person;local a=y.Cities()[i]if not b or not a or a.ghost or h.ownedHome[i]then return false end
local aE=h.homePrice(a)if not aE then return false,d('З�I+Aj���.')end
if b.cash<aE then return false,d('�]�K')..c.dollars(aE)end
return q.tx(function()if h.lease and h.lease.cid==i then h.terminateLease()end
b.cash=b.cash-aE
local cg=l.monthlyRoomRent(a)or 40
h.ownedHome[i]={cond=8,upkeep=u(4,v(cg*0.18)),tenant=false,rentRate=cg}h.syncHousing()
c.log(d('�'),d('�    . '..y.title(a)..'  '..c.dollars(aE)..'.'))return true
end)end
function h.homeValue(i,j)j=j or h.ownedHome[i]local a=y.Cities()[i]
return j and E((h.homePrice(a)or 200)*(j.f or 1)*(0.3+0.05*j.cond))or 0
end
function h.repairCost(i,j)j=j or h.ownedHome[i];return u(4,E((h.homePrice(y.Cities()[i])or 300)*0.025*(j and j.f or 1)))end
h.flats={}function h.props(i)
local D={}if h.ownedHome[i]then D[1]=h.ownedHome[i]end
for C,j in ipairs(h.flats)do if j.cid==i then D[#D+1]=j end end
return D
end
function h.allProps()local D={}for i,j in pairs(h.ownedHome)do D[#D+1]={i,j}end
for C,j in ipairs(h.flats)do D[#D+1]={j.cid,j}end
return D
end
function h.addProp(i,j)if h.ownedHome[i]then j.cid=i;h.flats[#h.flats+1]=j else j.cid=nil;h.ownedHome[i]=j end
h.syncHousing()return j
end
function h.removeProp(i,j)if h.ownedHome[i]==j then
h.ownedHome[i]=nil
for e,A in ipairs(h.flats)do if A.cid==i then table.remove(h.flats,e);A.cid=nil;h.ownedHome[i]=A;break end end
else for e,A in ipairs(h.flats)do if A==j then table.remove(h.flats,e);break end end end
h.syncHousing()end
function h.moveInto(i,j)
local cR=h.ownedHome[i]if cR~=j then
for e,A in ipairs(h.flats)do if A==j then table.remove(h.flats,e);break end end
j.cid=nil;h.ownedHome[i]=j
if cR then cR.cid=i;h.flats[#h.flats+1]=cR end
end
j.tenant,j.mode=false,nil
if h.lease and h.lease.cid==i then h.terminateLease()end
h.syncHousing()end
function h.rentIncome(j,a,cE)cE=cE or j.mode
if cE=='rooms'or cE=='beds'then return c.Home.roomIncome(j,a)end
local bZ=j.up or{}local e=(j.f or 1)*(0.5+0.06*j.cond)*(1+(bZ.furn and 0.2 or 0)+(bZ.pipes and 0.12 or 0)+(bZ.power and 0.08 or 0)+(bZ.stove and 0.05 or 0))
return u(1,E((h.weeklyRoomRent(a)or 6)*e+0.5))end
function h.week(b,aA)for C,Q in ipairs(h.allProps())do
local i,j=Q[1],Q[2]local a=y.Cities()[i]b.cash=u(0,b.cash-u(1,v(j.upkeep/4)))if j.tenant and a and not a.ghost and j.cond>=3 then
local b9=h.rentIncome(j,a)b.cash=b.cash+b9
if aA then aA.earned=aA.earned+b9 end
end
j.wear=(j.wear or 0)+(not j.tenant and 1 or(j.mode=='beds'or j.mode=='rooms')and(c.Home.count(j,'dorm')>0 and 4 or 3)or 2)if j.wear>=14 then
j.wear=0;j.cond=u(1,j.cond-1)
if j.cond==4 then c.log(d('�'),d('Ж@� �K���*')..(c.Market and c.Market.homeName(j)or d(''))..', '..y.title(a)..'.')end
if j.cond==2 and j.tenant then c.log(d('�'),d('Ж@�fъM*��]yCP.'))end
end
end
local P=h.lease
if P and(b.rentDebt or 0)>0 then
if b.cash>0 then
local bS=O(b.cash,b.rentDebt);b.cash=b.cash-bS;b.rentDebt=b.rentDebt-bS
end
if b.rentDebt>=2*(P.weekly or 8)then
h.terminateLease()c.log(d('Ж�'),d('�RP@BA+.'))
if aA then aA.stopReason=d('�RP@*+ A@� yC =�.')end
elseif aA and b.rentDebt>0 then
aA.stopReason=d('Х���+ A@�*')..c.dollars(b.rentDebt)
end
end
end
local function gu(H,M)local b,g=c.person,aS[M]if(M==7 and b.tent)then c.err=d('�MQ�Rr�C�.');return end
if t.curWeight(b)+g[4]>t.maxWeight(b)or t.curVolume(b)+g[5]>t.maxVolume(b)then
c.err=d('�CL�U��.');return
end
q.tx(function()H.locker[M]=(H.locker[M]or 1)-1;H.dirty=true
if H.locker[M]<=0 then H.locker[M]=nil end
if M==1 then b.rations=(b.rations or 0)+1
elseif M==2 then b.meds=(b.meds or 0)+1
elseif M==7 then b.tent=true
else h.bag[M]=(h.bag[M]or 0)+1 end
end)end
local function fy()local i=y.S(c.hero);local a=y.city(c.hero);local b=c.person
if not i or not a then c.screen='place';return end
local H=bI.swapActiveTown(i)c.header(d('М'),d('Б ')..t.curWeight(b)..'/'..t.maxWeight(b)..d(' , ')..t.curVolume(b)..'/'..t.maxVolume(b)..d('   s TA�B$')..(H.cash or 0))
local bq={}for C,g in ipairs(aS)do
if c.year>=g[7]and((H.stock[g[1]]or 0)>0 or h.hasItem(g[1]))then bq[#bq+1]=g end
end
if#bq==0 then c.wrap(d('�yBD*Ze �Aj+[�.'),120,444,26)end
local m,I=c.pager(630,#bq,6)for e=m,I do
local g=bq[e]local o=72+(e-m)*92
local bj=h.localPrice(a,g)local bl=H.stock[g[1]]or 0
local d9=h.hasItem(g[1])c.card(8,o,464,86)c.bold(16,o+5,d(g[2],g[3]),300,19)c.text(318,o+7,g[4]..d('  · ')..g[5]..d(' '),146,16,true)
c.text(16,o+27,h.note(g[1]),440,16)c.text(16,o+56,bl..d(' .')..(d9 and d(' · ')or''),124,16)if d9 and not g[9]then
c.btn(144,o+44,114,40,d('���$')..u(1,E(bj*0.55)),function()local bz,by=h.sell(i,g[1]);c.err=not bz and(by or d('� .'))or nil
end)end
if bl>0 then
c.btn(260,o+44,98,40,d('� '),function()local bz,by=h.buy(i,g[1],true);c.err=bz and d('�hEBiJhE&J=OC(�Ж@��).')or by
end)c.btn(360,o+44,110,40,d('� $')..bj,function()
local bz,by=h.buy(i,g[1],false);c.err=not bz and by or nil
end)end
end
c.bottom(c.go('place'))end
local function fx()local i=y.S(c.hero);local a=y.city(c.hero);local b=c.person
if not i or not a then c.screen='place';return end
h.syncHousing()
local b_=h.weeklyRoomRent(a)or 8
local H=bI.swapActiveTown(i)local C,gq,gp=c.Week.shelterInfo(b)c.header(d('Ж�'),d('�: ')..gq..'  ·  +'..gp..d('  '))local cf=h.props(i)
c.tabs({d('Г '),d('М� �')..(#cf>0 and' · '..#cf or''),d('Х')})local P=h.lease
local aJ=h.ownedHome[i]local o=208
if c.filter==1 then
if(b.rentDebt or 0)>0 then
c.btn(8,o,464,54,d('��+ A@�*$')..b.rentDebt,function()
if b.cash<=0 then c.err=d('� .');return end
q.tx(function()local p=O(b.cash,b.rentDebt);b.cash=b.cash-p;b.rentDebt=b.rentDebt-p end)end)o=o+62
end
if P and P.cid==i then
local bc=P.weekly or b_
c.card(8,o,464,62)c.bold(16,o+6,(P.kind=='dorm'and d('��t��S')or P.kind=='apt'and d('�ъ�Y~eJ')or d('�'))..' · $'..bc..d('/'),444,19)
c.text(16,o+34,d('�WhEwQC$')..math.ceil(P.unpaidExact-1e-6)..d('  ·   $')..(P.deposit or 0),444,17)o=o+70
c.btn(8,o,464,54,d('�ъ�(J�KE)'),function()c.confirm(d('�ъ?'),d('�d[ pGU�FM p����K+.')..((aJ or i==b.home and not b.noKin)and''or d(' ����I�=.')),function()q.tx(h.terminateLease)end,d('�ъ'))
end)o=o+66
if aJ then c.wrap(d('�[� @��э��~���Q:R���М� @��.'),o,444,23)end
else
if aJ and not aJ.tenant then
c.card(8,o,464,62,function()c.estate=aJ;c.screen='estate'end)
c.bold(16,o+6,d('Жqq�*')..c.Market.homeName(aJ),420,19)c.text(16,o+34,d('��OC')..aJ.cond..d('/10 sYSFZfJ�'),420,17)c.bold(446,o+18,'›',22,26)o=o+70
elseif b.housing=='relatives'then o=c.wrap(d('Ж�Cq��F�QVHМ��Id Bi�V.'),o,444,23)+8
elseif aJ then o=c.wrap(d('�[� @� �VH�OSCd L��C@B�O�Iw�CN� �М� @��.'),o,444,23)+8 end
local gb={{'dorm',d('��t��S'),u(3,v(b_*0.65)),0,'+60'},
{'room',d('�'),b_,b_,'+75'},{'apt',d('�'),v(b_*1.65),v(b_*1.65),d('+75, ')},}for C,X in ipairs(gb)do
c.card(8,o,464,62)c.bold(16,o+6,X[2]..' · $'..X[3]..d('/'),320,19)
c.text(16,o+34,d('XGDI')..X[5]..(X[4]>0 and d(' ·  $')..X[4]or d(' ·  ')),320,16)c.btn(350,o+6,116,50,d('�'),function()local bz,W=h.startLease(i,X[1]);c.err=not bz and W or nil
end)o=o+68
end
end
if h.homePrice(a)and q.screens.homes then c.btn(8,700,464,60,d('�S*efB+�'),c.go('homes'))end
elseif c.filter==2 then
if#cf==0 then c.wrap(d('� эZ]d�CRrO��UH�SC@�:��]���@B����FA�BEWT.'),212,444,26)end
local m,I=c.pager(640,#cf,5)for e=m,I do
local j=cf[e]local cm=208+(e-m)*84
c.card(8,cm,464,78,function()c.estate=j;c.screen='estate'end)c.bold(18,cm+8,c.Market.homeName(j),300,20)c.bold(322,cm+8,d('. ')..j.cond..'/10',120,18,true)
c.text(18,cm+42,j.tenant and j.cond>=3 and(((j.mode=='beds'or j.mode=='rooms')and d('   · +$')or d('  · +$'))..h.rentIncome(j,a)..d('/'))or j==aJ and b.housing=='own'and(d('  �')..(c.Home.roomIncome(j,a)>0 and d(' · � +$')..c.Home.roomIncome(j,a)or''))or c.Home.roomIncome(j,a)>0 and d('  · +$')..c.Home.roomIncome(j,a)or d('DUFZEJX'),420,18)
c.bold(446,cm+26,'›',22,26)end
if h.homePrice(a)and q.screens.homes then c.btn(8,700,464,60,d('� ��'),c.go('homes'))end
else
c.bold(16,o,d('�AJ=OBtэZ]d�'),448,18)o=o+30
local bN={}for M,bl in pairs(H.locker or{})do if bl>0 then bN[#bN+1]=M end end
table.sort(bN)if#bN==0 then c.wrap(d('��H�J��I�A��t�=.'),o,448,24)end
local m,I=c.pager(716,#bN,8)for e=m,I do
local M=bN[e];local g=aS[M]c.btn(8,o+(e-m)*58,464,52,d('З: ')..d(g[2],g[3])..' x'..H.locker[M],function()gu(H,M)end)
end
end
c.bottom(c.go('place'))end
function h.pack()local I={}for e,G in pairs(h.bag)do if G>0 then I[#I+1]=e..':'..G end end
local P=h.lease
local f0=P and table.concat({P.cid,P.kind,P.weekly or 8,P.startDay,string.format('%.4f',P.unpaidExact or 0),P.deposit or 0},':')or''
local dm={}for i,j in pairs(h.ownedHome)do
dm[#dm+1]=table.concat({i,j.cond,j.upkeep,j.tenant and 1 or 0,j.rentRate},':')end
return table.concat(I,',')..'|'..f0..'|'..table.concat(dm,',')end
function h.unpack(Y)h.bag,h.lease,h.ownedHome,h.flats={},nil,{},{}
if not Y or Y==''then return end
local fe,di,ga=Y:match('^([^|]*)|([^|]*)|(.*)$')for aQ in(fe or''):gmatch('[^,]+')do local e,G=aQ:match('^(%d+):(%d+)$');if e then h.bag[tonumber(e)]=tonumber(G)end end
if di and di~=''then
local i,fT,bc,dt,gC,bL=di:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')
if i then
local eJ=tonumber(bc)h.lease={cid=tonumber(i),kind=fT,weekly=eJ,monthly=eJ*4,startDay=tonumber(dt),unpaidExact=tonumber(gC),deposit=tonumber(bL)}end
end
for aQ in(ga or''):gmatch('[^,]+')do
local i,fl,gD,gw,gl=aQ:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
if i then h.ownedHome[tonumber(i)]={cond=tonumber(fl),upkeep=tonumber(gD),tenant=gw=='1',rentRate=tonumber(gl)}end
end
end
c.Items=h
q.reg('items_housing',{bagWeight=h.bagWeight,bagVolume=h.bagVolume,weeklyRoomRent=h.weeklyRoomRent,
initTownState=h.initTownState,packTownState=h.packTownState,unpackTownState=h.unpackTownState,accrueRentNight=h.accrueRentNight,settleAccruedRent=h.settleAccruedRent,terminateLease=h.terminateLease,onHexEnter=h.onHexEnter,
pack=h.pack,unpack=h.unpack,week_end=h.week,extra=function()local cS={}for i,j in pairs(h.ownedHome)do cS[i]=j.wear or 0 end
return{fl=h.flats,wear=cS,nights=h.lease and h.lease.nightsLived or nil}end,setExtra=function(p)
h.flats=p.fl or{}for i,F in pairs(p.wear or{})do if h.ownedHome[i]then h.ownedHome[i].wear=F end end
if h.lease then h.lease.nightsLived=p.nights or 0 end
end,deal_cards=function(dT)if h.lease then
local a=y.Cities()[h.lease.cid]
dT[#dT+1]={d('А (')..(a and y.title(a)or'?')..'): $'..(h.lease.weekly or 8)..d('/= sY�hE$')..v(h.lease.unpaidExact),c.go('housing')}end
end,screens={shop=fy,housing=fx},
})
end
