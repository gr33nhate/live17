local q=L17
do
local c=q.V
local F,dO,P,v,w,D=q.math.fl,q.math.abs,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aU,aK=c.L,c.Ltbl,c.roll
local z=c.World
local e2={'Школа','Университет','Больница','Участок полиции','Автостанция','Вокзал','Локомотивное депо','Грузовой терминал','Достопримечательности','Почта','Пожарная часть','Музей','Заводы','Аэропорт','Энергостанция','Водоканал','Очистные','Вывоз отходов','Магазин','Офис','Торговый центр','Роддом','Дом престарелых'}
local e1={}
local eX={'Лев','Роман','Марк','Филипп','Адам','Виктор','Юрий','Артур','Павел','Тимур','Илья','Антон','Михаил','Даниил','Борис','Ян'}local eW={}
local eZ={'Ветров','Коваль','Белов','Майер','Ланге','Северин','Рудин','Линд','Туров','Грин','Ким','Штайн','Норд','Берг','Сато','Крамер'}local eY={}
local e7={'Продукты','Булочная','Одежда','Хозтовары','Книги','Электроника','Аптека','Туризм и снасти','Запчасти','Комиссионка'}local e6={}
local e3={390,720,1180,250,190,420,550,460,55,90,240,140,660,1700,760,430,470,305,0,0,0,585,340}local e_={38,280,155,46,26,56,92,38,5,16,32,15,0,480,94,36,44,31,0,0,0,74,39}local dL={19,20,21,13}local dM={count=1,open=2,health=3,unit=4,cost=5,repair=6,kw=7,m3=8,kg=9,slots=10,filled=11}
local dN={__index=function(a,e)local s=dM[e];if s then return rawget(a,s)end end,__newindex=function(a,e,H)rawset(a,dM[e]or e,H)end,}local dG={count=1,open=2,weight=3,tax=4,sales=5,slots=6,filled=7}local eP={__index=function(a,e)local s=dG[e];if s then return rawget(a,s)end end,
__newindex=function(a,e,H)rawset(a,dG[e]or e,H)end,}local dI={'pop','kids','adults','old','work','jobs','seek','outside','public','private','own','poor','middle','rich','pay','births','deaths','clinics','homes','doctors','beds','residents','birthBeds','crimes','safeSum','careSum','cleanSum','roadsSum','towns','childLoss','adultLoss','oldLoss','safe','care','clean','road'}
local cV={}for bi,an in ipairs(dI)do cV[an]=bi end
local eR={__index=function(a,e)local s=cV[e];if s then return rawget(a,s)end end,__newindex=function(a,e,H)rawset(a,cV[e]or e,H)end,}local l={}function l.counts()local h={}
for s=1,#dI do h[s]=0 end
return setmetatable(h,eR)end
function l.addCounts(d1,dw)for s=1,32 do d1[s]=d1[s]+dw[s]end
end
function l.pickLocal(a,L,x)local j=a.cells[1]return aK(j,7000+L*37+(L*j)%853,x)end
c.pickLocal=l.pickLocal
function l.mayor(a,gk)
if not gk and a and a.id and c.Owner and c.Owner.vacant(a.id)>0 then return d('�J�KUw')end
if a and a.id and c.Politics and c.Politics.mayorCid==a.id and c.person then
return c.person.name
end
local O=(a.originId or a.id or 1)+(c.Power and a.id and c.Power.epoch(a.id)*37 or 0)
local m=(c.seed+O*5)%16+1
local J=(F((c.seed%256+O*5)/16)+O*3)%16+1
return aU(eX,eW,m)..' '..aU(eZ,eY,J)end
c.mayor=l.mayor
function l.placeName(e)if e==5 and c.year<1900 then return d('�Zo~��')end
if e==21 and c.year<1955 then return d('Т ')end
return aU(e2,e1,e)or''end
function l.nuclear(a)local W=z.Countries()return c.year>=1960 and not a.ghost and W[a.country].developed and a.class>=3 and l.pickLocal(a,773,4)==1
end
function l.utility(a,e)local W=z.Countries()if e==15 then
if(a.startFall or c.year+1)-1<1885 then return d('�Go~WPY')end
if l.nuclear(a)then return d('АZY~эG��')end
for C,s in ipairs(a.cells)do
for h=1,6 do local aX=z.near(s,h);if aX and z.stream(s,aX)then return d('ГGэG��')end end
end
return(c.year<1950 or W[a.country].fuel)and d('У ТЭЦ')or d('Г ТЭЦ')end
if e==16 then return d('�Xp� BY�')end
if e==17 then return d('�D�CzO')end
if e==18 then return(c.year>=1900 and W[a.country].high>135 and a.class>2)and d('М')or d('�[�fX=')end
return l.placeName(e)end
c.utility=l.utility
function l.amount(a,e)local W=z.Countries()local d4=(a.startFall or c.year+1)-1
if(e==14 and d4<1910)or(e>=6 and e<=8 and d4<1830)then return 0 end
local am=a.ghost and a.peak or a.basePop or a.pop
local G=W[a.country].high or W[a.country].inc or 90
if e==22 or e==23 then
if a.class==1 then return(e==23 and am>=3000 and G>95 and aK(a.cells[1],412,5)==1)and 1 or 0 end
if am<(e==22 and 12000 or 8000)and aK(a.cells[1],410+e,4)>1 then return 0 end
return D(1+F(am*G/(e==22 and 9500000 or 6800000)),1,96)end
if e>=15 and e<=18 then return 1 end
if e==13 then return a.ghost and(a.was or 0)or a.now end
if e==14 then return a.air and 1 or 0 end
if e==6 then return a.station and 1 or 0 end
if e==7 then return(W[a.country].developed and a.station and(a.class>=4 or W[a.country].cap==a.id))and 1 or 0 end
if e==8 then return(a.station and a.now>1)and 1 or 0 end
if e==9 then return a.class==1 and(aK(a.cells[1],225,4)==1 and 1 or 0)or P(4,a.class-1)end
if a.class==1 then
if e==2 or e==12 then return 0 end
return(aK(a.cells[1],220+e,1000)<=G*({2,0,0.3,0.6,1,0,0,0,0,3,0.5,0})[e]and am>700)and 1 or 0
end
if e==5 then return v(1,F(a.class*G/215))end
if e==2 and(a.class<3 or(a.class==3 and G<85))then return 0 end
local ay=({5,1,2,2,1,1,1,1,1,3,2,1})[e]or 1
return P(96,F((a.class-1)^2*G*ay/155+aK(a.cells[1],233+e,100)/100))end
function l.yearBuilt(a,e,O)local fB=e==14 and 1910 or e==5 and 1900 or(e>=6 and e<=8)and 1830 or(e==21 and 1955)or 0
local Y
if a.ghost then Y=v(a.founded or 1750,(a.startFall or 1950)-1-l.pickLocal(a,e*1000+O,62))elseif e==13 then Y=v(a.founded or 1800,c.tech(a.items[O]or 1),(c.base-66)+aK(a.cells[1],13501+O*9,64))elseif e>=19 then Y=(c.base-67)+l.pickLocal(a,e*500+O,66)
else Y=(c.base-88)+l.pickLocal(a,e*1000+O,86)end
return v(fB,P(c.year,Y))end
c.yearBuilt=l.yearBuilt
function l.private(e)return e==13 or(e>=19 and e<=21)end
function l.shopProfile(a,O)if a.class==1 and O==1 then return 1,d('�PT~�T')end
local bi=O==1 and 1 or O==2 and 7 or l.pickLocal(a,O+2500,10)if bi==6 and c.year<q.cfg.techYears.mobile then
return 4,d('Г')end
if bi==9 and c.year<1920 then
return 4,(c.modernTown(a.id)and d('АZ��KB�Q')or c.year>=1945 and d('Р�K��BP�')or d('Ш�Y~B�O�'))
end
return bi,aU(e7,e6,bi)..' №'..O
end
function l.staff(r,O)if not r or O>r.open or not r.filled then return 0,0 end
local function cP(H)return F(H/r.open)+(O<=H%r.open and 1 or 0)end
return cP(r.filled),cP(r.slots)end
c.staff=l.staff
function l.company(a,e,O)
local W=z.Countries()local r=a.business and a.business[e]if not r then return 0,0,0,0,c.base,c.base,0,5 end
local b_=e*501+O
local ck=l.pickLocal(a,b_+660,5)+5
local be=O>r.open and(a.empty or(c.base+1-l.pickLocal(a,b_+12,26)))or nil
local gJ=l.yearBuilt(a,e,O)
local G=W[a.country].inc or 80
local aP=be and c.decay(ck,be)or D(w(ck+G/35+l.pickLocal(a,b_+92,4)-5),1,10)local bF=be and 0 or F(a.market*r.weight*(67+l.pickLocal(a,b_+10,44)+aP)/100)if q.mods.business and q.mods.business.getOwnedOverride then
local dp=q.mods.business.getOwnedOverride(a.id,e,O)if dp then
bF=dp.annualSales
aP=dp.condition
end
end
local dx=F(1.0*bF*W[a.country].rate/100)local gH=F(bF*(4.0+l.pickLocal(a,b_+73,6))/100)local eM=be and 0 or v(1,P(F(a.pop*0.05),F(bF/(30000+l.pickLocal(a,b_+5,30000)))))
if r.filled then eM=l.staff(r,O)end
return bF,dx,gH,aP,be,gJ,eM,ck
end
c.company=l.company
function l.commerce(a)local W=z.Countries()local f=W[a.country];local x=a.class
local am=a.ghost and a.peak or a.pop
a.business={};a.tax=0.0;a.turnover=0.0;a.firms=0;a.privateCost=0
local dD=0
for C,e in ipairs(dL)do
local aw,G
if e==19 then aw=P(96,1+F(am/1800)+l.pickLocal(a,91,x)-1);G=1
elseif e==20 then aw=x>=2 and P(54,1+F(am/8500))or 0;G=3
elseif e==21 then aw=(x>=3 and c.year>=1910)and P(15,1+F(am/110000))or 0;G=18
else aw=a.ghost and(a.was or 0)or v(a.now,a.before or 0);G=14 end
if aw>0 then
local fb=a.ghost and 0 or e==13 and a.now or v(e==19 and 1 or 0,aw-F(aw*v(0,100-f.inc)/260))a.business[e]=setmetatable({aw,fb,G,0.0,0.0,0,0},eP)dD=dD+G*aw
end
end
a.market=a.pop*(2630.0+f.inc*70+a.now*90+l.pickLocal(a,57,850))/v(1,dD)for C,e in ipairs(dL)do
local r=a.business[e]if r then
for O=1,r.open do
if O%16==0 then c.pause(4)end
local bF,dx,fq=l.company(a,e,O)r.tax=r.tax+dx;r.sales=r.sales+bF;a.privateCost=a.privateCost+fq
end
a.firms=a.firms+r.open;a.tax=a.tax+r.tax;a.turnover=a.turnover+r.sales
end
end
if q.mods.business and q.mods.business.getNewFirmsCityDelta then
local fI,fJ=q.mods.business.getNewFirmsCityDelta(a.id,f.rate)a.turnover=a.turnover+fI
a.tax=a.tax+fJ
end
end
c.commerce=l.commerce
function l.condition(a,e,O)if l.private(e)then
local C,C,C,j,be,C,C,ck=l.company(a,e,O)return be and(j==0 and 6 or 5)or j>=9 and 2 or j>=5 and 3 or 4,j,be,ck
end
local r=a.services and a.services[e]
if not r or O>r.open then
local ez=a.empty or(c.base-10)local ev=c.decay(6,ez)return ev==0 and 6 or 5,ev,ez,6
end
local aP=r.health
if r.count>1 then
local Z=P(1,(c.year+1-l.yearBuilt(a,e,O))/20)aP=D(96+(aP-96)*Z+l.pickLocal(a,e*1000+O,17)-9,4,100)
end
local bw=D(w(aP/10),1,10)return(bw==10 and l.yearBuilt(a,e,O)>=c.year-7)and 1 or bw>=8 and 2 or bw>=5 and 3 or 4,bw
end
c.condition=l.condition
function l.resolve(a)local W=z.Countries()local f=W[a.country];local es=a.pop;local am=a.ghost and a.peak or es
a.style=l.pickLocal(a,11,5)a.birth=(a.empty or c.base)-32-l.pickLocal(a,12,36)a.support=D(48+F((f.inc-85)/2)+l.pickLocal(a,14,55)-26-(a.origin and 20 or 0),1,99)a.tenure=(a.empty or c.base)-P(l.pickLocal(a,17,15),(a.empty or c.base)-a.birth-27)
local aF,di,cx={},{},{}a.services=aF
local Y=0
for e=1,23 do
local aw=l.private(e)and 0 or l.amount(a,e)if aw>0 then
local ej=e3[e]*(60+l.pickLocal(a,350+e,80))Y=Y+ej*aw
local fL=({[1]=3,[2]=16,[3]=15,[4]=4,[5]=18})[a.style]
local fd=(fL==e and 49 or 0)+l.pickLocal(a,520+e,37)-19
di[e],cx[e]=ej,fd
aF[e]=setmetatable({aw,aw,77+l.pickLocal(a,83+e,22),0,0,0,0,0,0,0,0},dN)end
end
local cH=0.0
for e=1,23 do
local r=aF[e]if r then
r.unit=v(80,F(am*(335+2.15*f.high)*di[e]/v(1,Y)+di[e]*0.08))
cH=cH+1.0*r.unit*r.count
end
end
a.need=a.ghost and 0 or cH
a.spend,a.repairs,a.closed,a.waterUse,a.powerUse,a.trash=0.0,0.0,0,0,0,0
if a.ghost then
for C,r in pairs(aF)do r.open=0;r.health=0;a.closed=a.closed+r.count end
a.cover,a.med,a.risk,a.doctors=0,0,0,0
return
end
a.cover=P(100,F(a.income*100.0/v(1,cH)))for e=1,23 do
local r=aF[e]if r then
if a.cover<80 and cx[e]<5 and e~=13 and e~=6 and e~=14 then
local af=D((80-a.cover-cx[e])/100,0,0.7)r.open=r.count-F(r.count*af)end
a.closed=a.closed+r.count-r.open
local dR=1.0*r.open*r.unit
local dd=D(a.cover/100.0*(1+cx[e]/200.0),0.15,1.0)local a8=F(dR*dd)local cT=5.7+l.pickLocal(a,400+e,26)/10
r.health=D(r.health+6*(1.25*dd-cT*(1-dd)),4,100)r.cost=a8;r.repair=v(0,a8-F(dR*0.68))
r.kw=F(r.unit/35)+2;r.m3=F(r.unit/145)+1;r.kg=F(r.unit/24)+5
a.spend=a.spend+a8;a.repairs=a.repairs+r.repair
a.powerUse=a.powerUse+r.kw*r.open;a.waterUse=a.waterUse+r.m3*r.open;a.trash=a.trash+r.kg*r.open
end
end
local function bZ(e)local r=aF[e];if not r or r.count==0 then return 0 end
return w(r.health*r.open/r.count)end
a.power=bZ(15)a.water=w(bZ(16)*(0.38+0.0062*a.power))a.sewer=w(bZ(17)*(0.45+0.0055*a.power))a.waste=bZ(18)local gE=aF[2]and bZ(2)or(a.class==1 and 24 or 40)a.med=w(bZ(3)*(0.4+0.006*gE)*(0.6+0.004*a.power))
a.doctors=F(a.med*(aF[3]and aF[3].count or 0)*0.54)a.risk=D(w(100-(a.water*0.26+a.sewer*0.21+a.waste*0.2+a.med*0.26+a.power*0.07)),1,99)a.cases=F(es*a.risk/1900)end
c.resolve=l.resolve
function l.setOpen(a,e,x)if a.open0~=a.services then a.open0,a.openN=a.services,{}end
if a.openN[e]==nil then a.openN[e]=a.services[e].open end
a.services[e].open=x
end
function l.newService(a,e)if not a.services[e]then
a.services[e]=setmetatable({1,1,92,0,0,0,0,0,0,0,0},dN)a.services[e].built=1
end
return a.services[e]end
function c.modernTown(i)
local a=z.Cities()[i or 0]if not a or a.ghost then return false end
local cb=(z.Countries()[a.country]or{}).inc or 80
local de=a.class>=3 and 1925 or a.class==2 and 1938 or 1968
return c.year>=de+(cb<50 and 22 or cb<75 and 8 or 0)end
function l.census(a)if a.openN and a.open0==a.services then for e,x in pairs(a.openN)do a.services[e].open=x end;a.openN={}end
local W=z.Countries()local h=l.counts();a.d=h
if a.ghost then return end
local f=W[a.country];local b=a.pop
local function bE(m,J)return l.pickLocal(a,3020+m,J)end
local cL=(a.gradeCount or 0)>0 and(a.gradeSum/a.gradeCount)or 6
local cK=D(0.52*f.inc+0.27*a.cover+1.6*cL+1.2*a.now+bE(2,15)-20,5,100)
h.pop=b;h.towns=1
h.kids=a.children or w(b*(140+bE(3,82)+cK*0.41)/1000)h.old=a.seniors or w(b*(105+bE(4,85)+(a.class==1 and 45 or 0)+0.23*(100-cK))/1000)h.adults=v(1,b-h.kids-h.old)h.outside=w(h.adults*(0.10+bE(5,8)/100))local cF=v(1,h.adults-h.outside)
local cD=0
for e=1,23 do
local r=a.services[e]or a.business[e]if r then
if l.private(e)then
r.slots=r.open==0 and 0 or v(r.open,w(r.sales/(e==13 and 21500 or e==19 and 55000 or 31000)))else
r.slots=r.open==0 and 0 or v(r.open,w(r.open*e_[e]*(0.42+0.58*r.health/100)*P(1,(a.basePop or b)/3500)))
end
cD=cD+r.slots
end
end
local gy=w(cF*(0.62+0.003*cK))local fU=v(0,gy-cD)h.jobs=cD+fU
if q.mods.business and q.mods.business.getNewFirmsJobs then
h.jobs=h.jobs+q.mods.business.getNewFirmsJobs(a.id)end
h.work=P(h.jobs,cF)
h.seek=v(0,cF-h.work)local dv,da=0,0
for e=1,23 do
local r=a.services[e]or a.business[e]if r then
dv=dv+r.slots
local eJ=w(1.0*dv*h.work/v(1,h.jobs))r.filled=eJ-da;da=eJ
if l.private(e)then h.private=h.private+r.filled else h.public=h.public+r.filled end
end
end
h.own=v(0,h.work-da)local cl=h.seek/v(1,cF)local bR=D(cK-35*cl,0,100)h.poor=w(b*D(0.52-0.0045*bR+cl*0.42,0.04,0.82))h.rich=P(b-h.poor,w(b*(0.015+0.00155*bR)))h.middle=v(0,b-h.rich-h.poor)
h.pay=1.0*h.work*w(205+bR*19+bE(10,160))h.road=D(w(cL),1,10)h.clean=D(w(1+9*(0.28*a.water+0.33*a.sewer+0.39*a.waste)/100-P(3,(a.now or 0)*0.9)-(bR<40 and 1.5 or 0)-bE(21,4)*0.8),1,10)local cJ=a.services[4]local gi=(cJ and cJ.open>0)and((cJ.health/100)*P(1,cJ.filled*400/v(1,b)))or 0
h.safe=D(w(3.4+3*gi+bR*0.032-4.8*cl+bE(11,17)*0.1-0.9),1,10)h.crimes=F(b*(11-h.safe)*0.003)h.doctors=a.doctors
h.care=D(w(1+5.1*a.med/100+1.4*P(1,h.doctors*900/v(1,b))+0.08*cL),1,10)q.emit('city_mod',a,h)h.safeSum,h.careSum,h.cleanSum,h.roadsSum=h.safe*b,h.care*b,h.clean*b,cL*b
h.births=F(h.adults*(8+bR*0.1+h.care*0.4)/1000)h.deaths=P(b-1,F(b*(4+(10-h.care)*0.8+(10-h.clean)*0.4)/1000))end
c.census=l.census
function l.meanWeeklyWage(a)if not a or a.ghost or not a.d or a.d.work<=0 then return nil end
return D(w((a.d.pay/a.d.work)/34),22,68)
end
function l.econState(a)if not a or a.ghost or not a.d then
return{id='ghost',tag=d('З'),mult=0,ratio=0,desc=d('��POCDPFs��~p�.')}end
local gC=v(1,(a.d.work or 0)+(a.d.seek or 0))
local cl=(a.d.seek or 0)/gC
local gw=22+(a.cover or 72)*0.22+(1.0-cl)*16+P(10,(a.now or 0)*3)+((a.class or 1)>=3 and 4 or 0)local ft=(((c.seed or 1)+(a.id or 1)*37+F((c.year or 1932)/2)*13)%41)-20
local aP=w(gw+ft+(a.econMod or 0))if aP>=66 then
return{id='boom',tag=d('� ъ�'),mult=1.18,ratio=1.0,desc=d('��  ъ�: �    � � (+18%  ).')}elseif aP>=51 then
return{id='stable',tag=d('�'),mult=1.00,ratio=0.80,
desc=d('�LWY~&JfAyjC�FJ�eB���')}elseif aP>=39 then
return{id='stagnant',tag=d('З'),mult=0.88,ratio=0.45,desc=d('� эWUCpD&wX�RT^MF�dG�C(-12%).')}
else
return{id='decline',tag=d('� '),mult=0.75,ratio=0.22,desc=d('У�uB�Jf�&� LB+K(-25% uQ)FSPB�KJfrr�s.')}
end
end
function l.monthlyRoomRent(a)local G=l.meanWeeklyWage(a)if not G then return nil end
local f5=G*52/12
return v(18,w(f5*q.cfg.rentShareOfWage))end
function l.economy()local al,W,dr=z.Cities(),z.Countries(),z.Roads()
for C,a in ipairs(al)do
if not a.basePop then a.basePop=a.pop end
a.pop=a.live or a.basePop
end
c.stage(7)for x,f in ipairs(W)do
f.central=(c.seed+x)%2==0;f.rate=7+aK(x,917,4);f.share=14+aK(x,918,12)f.tax,f.turnover,f.income,f.need,f.spend,f.repairs,f.closed=0.0,0.0,0.0,0.0,0.0,0.0,0
local cm=0.0
for C,u in ipairs(f.ids)do
c.pause(2)local a=al[u]a.ruin=a.empty and(c.year>=a.empty+20)or false
l.commerce(a)f.tax=f.tax+a.tax;f.turnover=f.turnover+a.turnover
a.claim=a.ghost and 0 or(a.pop*(135.0-P(40,a.class*6))+12000)cm=cm+a.claim
end
local aD=F(f.tax*(100.0-f.share)/100)local cB,a8=0.0,0.0
for C,u in ipairs(f.ids)do
local a=al[u]a.sent=f.central and a.tax or F(1.0*a.tax*f.share/100)if f.central and cm>0 then
cB=cB+a.claim
local eF=cB==cm and aD or F(aD*(cB/cm))
a.grant=eF-a8;a8=eF
else a.grant=0 end
a.income=a.tax-a.sent+a.grant
f.income=f.income+a.income
end
f.reserve=f.tax-f.income
f.roadNeed,f.roadPaid=0,0
end
for u,m in ipairs(dr)do
local f=z.country(m[1]);local k=c.quality(u)local o,p=z.xy(m[1]);local O,H=z.xy(m[2])
m.annual=k>=5 and 0 or(1+dO(o-O)+dO(p-H))*({3000,12000,26000,41000})[m[3]or 2]f.roadNeed=(f.roadNeed or 0)+m.annual
end
for C,m in ipairs(dr)do
local f=z.country(m[1])m.paid=F(m.annual*P(1,F((f.reserve or 0)*0.6)/v(1,f.roadNeed or 1)))f.roadPaid=(f.roadPaid or 0)+m.paid
end
for C,a in ipairs(al)do
c.pause(3);l.resolve(a)local f=W[a.country]f.need=f.need+a.need;f.spend=f.spend+a.spend;f.repairs=f.repairs+a.repairs;f.closed=f.closed+a.closed
a.gradeCount,a.gradeSum=0,0
end
c.stage(8)for u,m in ipairs(dr)do
local O,H=z.city(m[1]),z.city(m[2])local bw=c.roadGrade(u)if O then O.gradeCount=O.gradeCount+1;O.gradeSum=O.gradeSum+bw end
if H and H~=O then H.gradeCount=H.gradeCount+1;H.gradeSum=H.gradeSum+bw end
end
c.world=l.counts()for C,f in ipairs(W)do f.d=l.counts()end
for C,a in ipairs(al)do
c.pause(2)l.census(a)l.addCounts(W[a.country].d,a.d)end
for C,f in ipairs(W)do f.pop=f.d.pop;l.addCounts(c.world,f.d)end
end
function l.refresh()if c.quiet then return end
local al,W=z.Cities(),z.Countries()
c.world=l.counts()for C,f in ipairs(W)do f.d=l.counts()end
for C,a in ipairs(al)do
c.pause(1)l.census(a)l.addCounts(W[a.country].d,a.d)end
for C,f in ipairs(W)do f.pop=f.d.pop;l.addCounts(c.world,f.d)end
end
function l.yearEnd()
local al=z.Cities()for C,a in ipairs(al)do
if not a.ghost and a.d then
a.live=v(10,a.d.pop+a.d.births-a.d.deaths)a.pop=a.live
for X,fj in ipairs(a.cells)do z.setP(fj,F(a.pop/#a.cells)+(X<=a.pop%#a.cells and 1 or 0))end
if c.year>=z.airYear()and a.futureAir then a.air=true;a.futureAir=nil end
end
end
z.upgradeRoadsYearly()l.economy()end
c.Civic=l
q.reg('civic',{economy=l.economy,year_end=l.yearEnd})
end
do
local c=q.V
local F,P,v,w,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aN,aR=c.L,c.esc,c.unesc
local z=c.World
local y={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function ew(eE)
if not eE then return''end
local E={}for e,B in pairs(eE)do
E[#E+1]=table.concat({aN(e),aN(tostring(B.val or'')),B.obsDay or 0,B.gotDay or 0,aN(B.src or''),B.conf or 1,aN(tostring(B.oldVal or'')),B.oldDay or 0},'~')end
return table.concat(E,'\n')end
local function fv(Y)
local E={}if not Y or Y==''then return E end
for fZ in Y:gmatch('[^\n]+')do
local b={}for aQ in(fZ..'~'):gmatch('([^~]*)~')do b[#b+1]=aQ end
if b[1]and b[1]~=''then
E[aR(b[1])]={val=aR(b[2]or''),obsDay=tonumber(b[3])or 0,gotDay=tonumber(b[4])or 0,
src=aR(b[5]or''),conf=tonumber(b[6])or 1,oldVal=b[7]~=''and aR(b[7])or nil,oldDay=tonumber(b[8])or 0,}end
end
return E
end
function y.ensureCity(i)if not i or i<=0 then return nil end
if y.activeCid==i and y.facts[i]then return y.facts[i]end
if y.activeCid and y.facts[y.activeCid]and c.Store then
c.Store.writeCityNotes(y.activeCid,ew(y.facts[y.activeCid]))y.facts[y.activeCid]=nil
end
y.activeCid=i
local Y=c.Store and c.Store.readCityNotes(i)or nil
y.facts[i]=fv(Y)return y.facts[i]end
function y.record(i,cQ,dB,dw,fp,ce)local bM=y.ensureCity(i)if not bM then return end
local ar=bM[cQ]local dX=fp and 2 or 1
local ep=c.elapsed or 0
ce=ce or ep
if ar then
if ar.conf==2 and dX<2 and ce<=ar.obsDay then
ar.oldVal=tostring(dB);ar.oldDay=ce
return
end
if tostring(ar.val)~=tostring(dB)then
ar.oldVal=ar.val;ar.oldDay=ar.obsDay
end
end
bM[cQ]={val=tostring(dB),obsDay=ce,gotDay=ep,
src=dw or d(''),conf=dX,oldVal=ar and ar.oldVal or nil,oldDay=ar and ar.oldDay or 0,}c.dirty=true
end
function y.get(i,cQ)local bM=y.ensureCity(i)return bM and bM[cQ]or nil
end
function y.isStale(d5,by)if not d5 then return true end
local Z=(c.elapsed or 0)-(d5.obsDay or 0)local fY=by=='vacancy'and q.cfg.vacancyFreshDays or by=='price'and q.cfg.priceFreshDays or 30
return Z>fY
end
function y.onArrive(i)if not i or i<=0 then return end
if not y.visited[i]then y.visited[i]=c.elapsed or 0 end
y.seenDay[i]=c.elapsed or 0
y.ensureCity(i)end
function y.level(i)local a=i and z.Cities()[i]if not a then return 0 end
if y.visited[i]or z.S(c.hero)==i or(c.year or 1932)>=1990 then return 2 end
if y.seenDay[i]or(c.year or 1932)>=1920 then return 1 end
if a.country==z.C(c.hero)or(a.pop or 0)>=18000 or(a.class or 1)>=3 then return 1 end
local W=z.Countries()if W[a.country]and W[a.country].cap==i then return 1 end
if c.hero and a.cells and a.cells[1]then
local fR,fS=z.xy(c.hero);local b5,b6=z.xy(a.cells[1])
if(math.abs(fR-b5)+math.abs(fS-b6))<=20 then return 1 end
end
return 0
end
function y.approxPop(a,ax)if not a or a.ghost then return d('�')end
local b=a.pop or 0
if(ax or 1)>=2 or c.debug then
if b>=1000000 then return string.format('%.1f',b/1000000)..d(' ')end
if b>=1000 then
local e=w(b/100)/10
local L=(e==F(e))and tostring(F(e))or string.format('%.1f',e)return L..d(' .')end
return b..d(' .')elseif ax==1 then
if b>=1000000 then return'~'..w(b/1000000)..d(' ')elseif b>=90000 then return'~'..(w(b/10000)*10)..d(' .')
elseif b>=10000 then return'~'..(w(b/5000)*5)..d(' .')elseif b>=1500 then return'~'..v(2,w(b/1000))..d(' .')else return d('<1.5 .')end
end
return b>=15000 and d('')or d('')end
function y.publicSummary(i)
local a=i and z.Cities()[i]if not a then return nil end
local l=c.Civic
local ax=y.level(i)local cg=y.approxPop(a,ax)local au=l and l.econState and l.econState(a)or{id='stable',tag=d('�'),desc=''}local ei=a.ghost and d('Р')or a.class==1 and d('�')or d('Г')
local fN=a.ghost and d('Р')or a.class==1 and d('�')or a.class>=3 and d('�z�^j')or d('Г')if a.ghost then
return{lvl=ax,popStr=cg,econTag=au.tag,mapSub=ei..' · '..cg,lines={d('��-��I@B�F��I�ApGedBJfdV.'),
d('Б[O�F�BBWdp�.'),}}end
local ed=a.services and a.services[3]and a.services[3].open>0
local eg=a.services and a.services[2]and a.services[2].open>0
local ec=(a.class or 1)>=2
local fO=a.services and a.services[1]and a.services[1].open>0
local bb={}if ed then bb[#bb+1]=d('�')end
if eg then bb[#bb+1]=d('�УЗ')elseif ec then bb[#bb+1]=d('У�')end
if a.station then bb[#bb+1]=d('Ж/�')end
local bH=l and l.meanWeeklyWage and l.meanWeeklyWage(a)or 28
local fc=w(bH*(au.mult or 1.0))local f_=fN..' ('..cg..d(' .). ')..(au.desc or'')..(ax>=1 and(d(' � : ~$')..fc..d('/.'))or'')local fw=ed and d('Мs�Y&Jf�[O�F�IJ.')
or(a.services and a.services[3])and d('Мs�Y&�Y~[O�A�qp��.')or d('Мs�Y&w^[O�d+K— �KS�u�s.')
local fD=eg and d('�J=O&�IW�F@�CBУO�SV!')or ec and d('�J=O&�IWAB��eUC@�C(�УЗAV).')
or fO and d('�J=O&Jf�ZEW�.')or d('�J=O&� psO^V.')local fT=(a.now or 0)>0 and(d('�GXDw&')..z.product(a,1)..((a.now or 0)>1 and(', '..z.product(a,2))or''))
or d('ХDw&P�C�BB�D�CфN')local dz=a.air and d(' t�M BэGL')or a.station and d(' tЕDI/RM')or d(' tАZd/ j')
if c.Prison and c.Prison.has(i)then dz=dz..d(' · Т�')end
return{lvl=ax,popStr=cg,econTag=au.tag,badge=table.concat(bb,' · '),mapSub=ei..' · '..cg..' · '..au.tag,lines={f_,fw,fD,fT..dz},
}end
function y.verbalThemes(a)if not a then return{}end
if a.ghost then
local bA=d('У��dDF�BpWe.')return{{d('Ч'),bA},{d('ЗjCBL��'),d('�iO�[� +W.')},
{d('�ф'),d('�M�C��d�Ue.')},{d('Б'),d('�Qz^VF�ApGe.')},}end
local h=a.d
local fl=h.clean>=8 and d('УRMABEwJ UFXA�K�JU.')
or h.clean>=5 and d('�A�� �� DF�RNro�K�BRX.')or d('У �= WS��F*T�EXdM��.')
local gu=(a.risk or 50)>=58 and d('� Ns UCT�H')or d('�A �CX�H')local fx=not a.services[3]and d('�w^[O��LPOBV.')
or a.services[3].open==0 and d('М�Y~[O�Ap��.')or h.care>=7 and d('М��CMKJF��]f�.')or d('�J �O�VF�NsIV�E��.')
local dP=w((h.clean+h.care+h.safe)/3)local fo=dP>=7 and d('� �P]��UH')or dP>=5 and d('БKG�F�NH')or d('Ж��I+�DFKJDGeH')
local gj=(a.power or 0)>=65 and d('����K� �.')or d('�JB����f�O.')local ef=a.services[4]and a.services[4].open>0
local cO
if h.safe>=8 then
cO=ef and d('�A�BiKQzFJBLWU.')
or d('�JB*�� EBLWU.')elseif h.crimes>0 then
cO=(ef and d('�QzBD����sW; ')or d('�[�B�IV; '))..d('*�C=V�K�Qi�AT�Y.')
else
cO=d('��U�NYFEJ h�U.')end
return{{d('Ч'),fl},{d('ЗjCBL��'),gu..fx},{d('�ф'),fo..gj},
{d('Б'),cO},}end
function y.addContact(an,cM,i,eH)for C,f in ipairs(y.contacts)do
if f.name==an and f.cid==i then
f.trust=D((f.trust or 50)+(eH or 0),0,100)c.dirty=true
return f
end
end
local aZ={id=#y.contacts+1,name=an,role=cM,cid=i,trust=D(14+(eH or 0),0,100)}
y.contacts[#y.contacts+1]=aZ
c.dirty=true
return aZ
end
function y.cityScale(a)if not a or a.ghost or not a.d then return{}end
local l,h,aF=c.Civic,a.d,a.services or{}local function ao(e)return aF[e]~=nil and aF[e].open>0 end
local function cn(x,m,J,f,R)return x>=8 and m or x>=6 and J or x>=4 and f or R end
local au=l.econState(a)local ci=c.Items and c.Items.weeklyRoomRent and c.Items.weeklyRoomRent(a)or 8
local bH=w((l.meanWeeklyWage(a)or 25)*(au.mult or 1))local E={}local function ad(...)local K={...}if c.Story and c.Story.whyTown then K[5]=K[5]..c.Story.whyTown(a.id or z.S(a.cells[1]),K[1])end
E[#E+1]=K
end
ad('clean',d('Ч'),D(h.clean,1,10),cn(h.clean,d('��deFXA�'),d('y�P]D'),d('� B�BRX'),d('UFXrC��S')),
d('� ')..w(a.water or 0)..d('%,  ')..w(a.sewer or 0)..d('%F�w �A')..w(a.waste or 0)..'%.'..((a.now or 0)>=2 and d(' � .')or''),h.clean<=3 and d('�d[VCpV����')or d('�AjCh�S.'),
{{d('Ж�'),'housing'},{d('Р'),'politics'}})local c4=ao(3)and D(h.care,1,10)or P(3,D(h.care,1,10))ad('care',d('М�'),c4,not aF[3]and d('w^[O�dV')or not ao(3)and d('[O�Ap��')
or cn(c4,d('JBjFNs^V'),d('�O��KT^e'),d('NsIqJV'),d('� LBhoV')),ao(3)and(d('�J�j&')..(h.doctors or 0)..'.')or d('ЛS��Ku�s.'),
c4<=3 and d('Б[�I�IY&NSCTDEy�')or d('�i�]K$6FJ�+�� �I�QY~Ns.'),{{d('Б�'),'clinic'},{d('��TDw'),'shop'}})
ad('safe',d('Б'),D(h.safe,1,10),cn(h.safe,d('JBLWU'),d('s�CJ'),d('*�CN�SCT��'),d('L�C�*C��')),
(ao(4)and d('�[�~JfVH')or d('�[�BVH'))..d('�G��^AX&')..c.num(h.crimes or 0)..'.',h.safe>=7 and d('�W��IDG&A�DLuLBY��L��.')or d('�w� �E�CDJ��K��F�L��B�+f��.'),
{{d('�W�B'),'law',1},{d('Р'),'politics'}})local bx=au.id=='boom'and 9 or au.id=='stable'and 7 or au.id=='stagnant'and 4 or 2
if bH>=40 then bx=bx+1 elseif bH<22 then bx=bx-1 end
bx=D(bx,1,10)ad('work',d('Р'),bx,c.lower(au.tag)..d(',  $')..bH..d('�+��'),
au.desc,(a.now or 0)>0 and(d('Г�UC�Ej�&')..z.product(a,1)..'.')or d('�X= V&��FфNdB�DN��'),{{d('�'),'jobs',1},{d('�� '),'business',2}})
local ey=bH>0 and(ci+14)/bH or 1
local aE=D(w(11-ey*12),1,10)ad('price',d('Ц'),aE,cn(aE,d('��w'),d(''),d('jE~UT'),d('hET��'))..d('FWQA$')..ci,
d('�QAB��~sAъs�K')..D(w(ey*100),5,200)..d('% �UEM=.'),d('��y��SBDK*VIeCWQ.'),
{{d('Ж�'),'housing'},{d('М'),'shop'}})local c9=ao(2)and 10 or(a.class or 1)>=2 and 6 or ao(1)and 4 or 1
ad('edu',d('У�'),c9,ao(2)and d('�IO�SV')or c9==6 and d('WAB@�')or c9==4 and d('ZEW�')or d('S�+'),
d('�]f�o��AqM=��LZJ-AJA��'),ao(2)and d('М�L��C�J=O�')or d('ЗAO�SV]���Q.'),
{{d('У�'),'edu_law',1},{d('Г'),'press'}})local em=not a.roadNet or a.roadNet==z.mainNet
local cR=D(1+(em and 3 or 0)+(a.station and 3 or 0)+(a.air and 2 or 0)+((h.road or 5)>=7 and 1 or 0),1,10)ad('way',d('Т'),cR,(a.air and d('L�FZF[�'))or(a.station and d('�IwM'))or(em and d('ZEjABZ'))or d('j LBV'),
d('��Ej ')..(h.road or 5)..'/10.',cR<=4 and d('У�f�A�+:Rz�KLBBw~LwT.')or d('��A�E�J�E�s.'),
{{d('�'),'transit',1},{d('А'),'transit',3}})local dW=D(w((h.clean+h.care+h.safe)/3*0.7+(a.power or 50)/100*3),1,10)ad('comf',d('У�'),dW,cn(dW,d('���U'),d(' '),d(' '),d(' ')),
(a.power or 0)>=65 and d('����K� �.')or d('�JBf���KV.'),d('��oV� DfFs��F�UDBBV.'),
{{d('�'),'go_walk'},{d('Л�'),'place',3}})return E
end
function y.visitedCityIds()local E={}for i in pairs(y.visited)do E[#E+1]=i end
return E
end
function y.pack()if y.activeCid and y.facts[y.activeCid]and c.Store then
c.Store.writeCityNotes(y.activeCid,ew(y.facts[y.activeCid]))end
local dC={}for i,h in pairs(y.visited)do
dC[#dC+1]=i..':'..h..':'..(y.seenDay[i]or h)end
local c5={}for C,f in ipairs(y.contacts)do
c5[#c5+1]=table.concat({aN(f.name),aN(f.role),f.cid,f.trust},':')
end
return table.concat(dC,',')..'|'..table.concat(c5,';')end
function y.unpack(Y)y.visited,y.seenDay,y.facts,y.contacts,y.activeCid={},{},{},{},nil
if not Y or Y==''then return end
local gI,fr=Y:match('^([^|]*)|(.*)$')for dh in(gI or''):gmatch('[^,]+')do
local i,fM,du=dh:match('^(%d+):(%d+):(%d+)$')if i then i=tonumber(i);y.visited[i]=tonumber(fM);y.seenDay[i]=tonumber(du)end
end
for dh in(fr or''):gmatch('[^;]+')do
local eo,gn,i,cR=dh:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if eo then
y.contacts[#y.contacts+1]={id=#y.contacts+1,name=aR(eo),role=aR(gn),cid=tonumber(i),trust=tonumber(cR)}end
end
end
c.Know=y
q.reg('knowledge',y)
end
do
local c=q.V
local F,P,v,w,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aU=c.L,c.Ltbl
local z,l,y=c.World,c.Civic,c.Know
local ct={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cs={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local cX={}local cW={}
local cZ={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fa={}
local M={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function M.friendTier(bp)bp=bp or 10
if bp>=80 then return d('Б��^z')
elseif bp>=55 then return d('�')elseif bp>=30 then return d('�')elseif bp>=12 then return d('З')else return d('��')end
end
function M.findTrust(i,an)for C,f in ipairs(y.contacts)do
if f.cid==i and f.name==an then return f.trust or 15 end
end
return 10
end
function M.bond(bT,x)local f=y.addContact(bT.name,bT.role,bT.cid,0)local bQ=bT.cid..':'..bT.name
local d8=M.talkDay[bQ]~=(c.elapsed or 0)local et=f.trust or 14
if d8 then
M.talkDay[bQ]=c.elapsed or 0
f.trust=D(et+(c.Story and c.Story.trustGain(c.person,x)or x),0,100)end
if et<55 and f.trust>=55 then
c.log(d('�'),d('�=^z&')..bT.name..'.')end
return f,d8
end
function M.townPeople(i)
local a=z.Cities()[i]if not a or a.ghost then return{}end
local t,bq=c.Hero,c.Jobs
local c7=c.Under and c.Under.deadNpcs or{}local aB={}for aL=1,5 do
local bo,a4,bg,eK=i*61+aL*17,nil,nil,nil
for C=0,4 do
bg=(bo%2==0)local b8=bg and aU(cs,cW,(bo%#cs)+1)
or aU(ct,cX,(bo%#ct)+1)local eB=l.mayor({originId=i*13+aL*7}):match('%S+$')or''a4=b8..' '..eB
if bg then
local eq;for C,f in ipairs(y.contacts)do if f.name==a4 then eq=true end end
if not eq and not c7[a4]then a4=b8..' '..c.Family.surname(eB,true)end
end
if not c7[a4]then break end
if c.Owner and c.Owner.gone(a4)>0 then eK=true;break end
bo=bo+1009
end
if not eK and not c7[a4]then
local Z=20+(bo*3)%42
local bV,bX,aW
if aL<=2 and bq and bq.current and bq.current.cid==i then
aW=bq.current.craftId or 3
bV=d('� ')bX=(aL==1 and d('� · ')or d('� · '))..t.craftName(aW)elseif aL==1 then
aW=1
bV=d('М')bX=t.craftName(aW)
elseif aL==2 then
aW=(a.now>0 and bq and bq.craftForCityPlant and bq.craftForCityPlant(a))or 4
bV=d('У �')bX=t.craftName(aW)elseif aL==3 or aL==4 then
aW=aL==3 and 9 or((i+aL)%8+1)bV=d('� ф')
bX=aL==3 and d('� ф')or(d('М��^t')..t.craftName(aW))else
aW=12
bV=d('��s E��')bX=(a.services and a.services[3]and a.services[3].open>0)and d('ФPN [O�')or d('��G@ JY')
end
local gD=aU(cZ,fa,(bo%#cZ)+1)local bp=M.findTrust(i,a4)aB[#aB+1]={slot=aL,cid=i,name=a4,age=Z,place=bV,role=bX,craftId=aW,trait=gD,tr=(bo%#cZ)+1,trust=bp,fem=bg,
}end
end
return aB
end
function M.tryTriggerFriendRequest(aA,dc)if M.pendingReq then return true end
if c.jailed and c.jailed()then return false end
local cI=c.elapsed or 0
if not dc and(cI-(M.lastReqDay or-40))<28 then return false end
local d_=z.S(c.hero)local b4={}for bi,f in ipairs(y.contacts)do
local fX=M.friendReqDay[f.name]or-99
if(f.trust or 0)>=32 and f.cid==d_ and(dc or(cI-fX)>=56)then
b4[#b4+1]={idx=bi,c=f}end
end
if#b4==0 then return false end
if not dc and c.rollHero(100)>22 then return false end
local er=b4[c.rollHero(#b4)]local f=er.c
local b=c.person
local cc=c.Politics and c.Politics.mayorCid==d_
local ee=c.Jobs and c.Jobs.current~=nil
local aD={1,2,3,4}if ee then aD[#aD+1]=5 end
if cc or(b and b.hasRec)then aD[#aD+1]=6 end
local ap=aD[c.rollHero(#aD)]if ap==M.lastReqTpl and#aD>1 then
ap=aD[1]==ap and aD[2]or aD[1]end
M.lastReqTpl=ap
M.lastReqDay=cI
M.friendReqDay[f.name]=cI
local fu=(ee and v(6,w(c.Jobs.current.weeklyPay/5)))or 10
local U=ap==1 and(24+c.rollHero(5)*6)or ap==2 and 30
or ap==3 and 10
or ap==4 and 8
or ap==5 and fu
or 16
M.pendingReq={idx=er.idx,name=f.name,role=f.role,cid=f.cid,
tpl=ap,amt=U,}if aA then
aA.stopReason=d('��  ('..f.name..') —  !')end
c.screen='friend_req'return true
end
local function fy()local ak=M.pendingReq;local b=c.person
if not ak or not b then c.screen='place';return end
local f=y.contacts[ak.idx]local c6=f and f.trust or 40
local ap=ak.tpl or 1
local U=ak.amt or 24
local df=v(4,w(U*0.4))c.header(d('� '),ak.name..' · '..M.friendTier(c6)..' '..c6..'/100')
local a3,bJ,bz,bu,bt,bD,bC
if ap==1 then
a3=d('��   —       ($'..U..'). Ч   � ,    �. �?�')
bu=b.cash>=U
bt=b.cash>=df
bJ=d('� -$'..U..' (+14 ,  )')bz=d('�  -$'..df..' (+4 )')bD=function()
b.cash=b.cash-U
local gl=(c6>=72)or(c.rollHero(100)<=75)M.owedReturns[#M.owedReturns+1]={name=ak.name,amt=gl and U or w(U*0.5),fullAmt=U,dueDay=(c.elapsed or 0)+14}if f then f.trust=D(f.trust+14,0,100)end
c.log(d('�'),d('� '..ak.name..' $'..U..'  .'))
end
bC=function()b.cash=b.cash-df
if f then f.trust=D(f.trust+4,0,100)end
end
elseif ap==2 then
a3=d('�Х      ,   $'..U..'    ! �    ?�')
bu=b.cash>=U
bt=b.cash>=10
bJ=d('�  -$'..U..' (+10 ., +15 )')bz=d('��IPW^�^-$10 (-2 z)')bD=function()
b.cash=b.cash-U;b.stress=D((b.stress or 0)+10,0,100)local bs=(c.rollHero(100)<=80)and U or w(U*0.6)M.owedReturns[#M.owedReturns+1]={name=ak.name,amt=bs,fullAmt=U,dueDay=(c.elapsed or 0)+14}if f then f.trust=D(f.trust+15,0,100)end
c.log(d('�'),d('�  ($'..U..')  �  '..ak.name..'.'))end
bC=function()b.cash=b.cash-10;if f then f.trust=v(0,f.trust-2)end
end
elseif ap==3 then
a3=d('�Л      ! �    �    ($'..U..'). �  ,   ...�')bu=b.cash>=U and b.energy>=30 and b.health>25
bt=b.cash>=(U+8)bJ=d('Р  (-$'..U..', -34 , +18 .)')
bz=d('�   (-$'..(U+8)..',  )')bD=function()b.cash=b.cash-U;b.energy=v(0,b.energy-34)b.stress=D((b.stress or 0)+18,0,100);b.health=v(1,b.health-4)if f then f.trust=D(f.trust+14,0,100)end
c.log(d('�'),d('�      '..ak.name..' (-$'..U..', +18 .).'))end
bC=function()b.cash=b.cash-(U+8);if f then f.trust=D(f.trust+8,0,100)end
end
elseif ap==4 then
a3=d('��   �  —  /  $'..U..'      �. �?�')bu=b.cash>=U and b.energy>=26
bt=b.energy>=18
bJ=d('�   (-$'..U..', -28 , +14 .)')
bz=d('� 1  (-16 , +6 ., -3 )')bD=function()b.cash=b.cash-U;b.energy=v(0,b.energy-28);b.stress=D((b.stress or 0)+14,0,100)if c.EduLaw and c.EduLaw.course then c.EduLaw.course.missed=(c.EduLaw.course.missed or 0)+1 end
if f then f.trust=D(f.trust+12,0,100)end
c.log(d('�'),d('�  �   '..ak.name..'.'))end
bC=function()b.energy=v(0,b.energy-16);b.stress=D((b.stress or 0)+6,0,100)
if f then f.trust=v(0,f.trust-3)end
end
elseif ap==5 then
a3=d('��  ,       ! � �   �  / (-$'..U..')?»')
bu=(b.cash>=U or(c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1))and b.energy>=24
bt=true
bJ=d('�  (-$'..U..', +15 ., +15 )')bz=d('�    (+8 ., -4 )')
bD=function()if c.Jobs and c.Jobs.current and(c.Jobs.current.shiftsDone or 0)>=1 then
c.Jobs.current.shiftsDone=c.Jobs.current.shiftsDone-1
else
b.cash=v(0,b.cash-U)end
b.energy=v(0,b.energy-24);b.stress=D((b.stress or 0)+15,0,100)if f then f.trust=D(f.trust+15,0,100)end
c.log(d('�'),d('� �   '..ak.name..' (  ).'))end
bC=function()b.stress=D((b.stress or 0)+8,0,100);if f then f.trust=v(0,f.trust-4)end
end
else
local cc=c.Politics and c.Politics.mayorCid==ak.cid
a3=cc
and d('�Тd�I�Aj�! МI��jW^Jф �C��EJ�? ГjY]�=DEhLJS�F�dCz...�')
or d('�У ~f�Y~����j! �z�A��E�O��s YMDw? Р��Iw]��]+!�')bu=true
bt=b.cash>=14
bJ=cc and d('�   (-8% , +14 )')
or d('� �� (+12 ., +14 )')bz=d('� $14   ф  (+5 )')bD=function()if cc and c.Politics and c.Politics.changeApproval then
c.Politics.changeApproval(ak.cid,-8)else
b.hasRec=false;b.stress=D((b.stress or 0)+12,0,100)end
if f then f.trust=D(f.trust+14,0,100)end
c.log(d('�'),d('Р �   '..ak.name..'.'))
end
bC=function()b.cash=b.cash-14;if f then f.trust=D(f.trust+5,0,100)end
end
end
if c.Talk then a3=c.Talk.request(ak,a3)end
c.card(8,68,116,124);c.Face.who(13,74,1.06,{name=ak.name,cid=ak.cid,role=ak.role},2)local p=v(250,c.wrapAt(a3,136,76,332,27)+20)
local function db()M.pendingReq=nil
if c.Week and c.Week.lastReport and not c.Week.lastReport.seen then
c.screen='week_report'else
c.screen='place'end
end
c.btn(8,p,464,70,bJ,function()if not bu then
c.err=d('�CQ�+ @B@ ~LU^L��B—RNSCW��q@BfT!')
return
end
q.tx(function()bD();db()end)end)c.btn(8,p+80,464,70,bz,function()if not bt then
c.err=d('�C*�D�� L��I�q+KsDy— ���fTQ.')return
end
q.tx(function()bC();db()end)
end)local c8=(ap==6)and 20 or 18
c.btn(8,p+160,464,70,d('� (-'..c8..' )'),function()q.tx(function()if f then f.trust=v(0,f.trust-c8)end
c.log(d('�'),d('�    ('..ak.name..') —   (-'..c8..').'))
db()end)end)end
c.Social=M
q.reg('social',{townPeople=M.townPeople,tryTriggerFriendRequest=M.tryTriggerFriendRequest,day_step=function(b,aA)for s=#M.owedReturns,1,-1 do
local aY=M.owedReturns[s]if(c.elapsed or 0)>=aY.dueDay then
b.cash=b.cash+aY.amt
if aY.fullAmt and aY.amt<aY.fullAmt then
c.log(d('�'),d(aY.name..'    $'..aY.amt..'  $'..aY.fullAmt..',    .'))
else
c.log(d('�'),d(aY.name..'    +$'..aY.amt..'  �!'))end
table.remove(M.owedReturns,s)end
end
end,week_end=function(b,aA)local bS=c.elapsed or 0
for C,f in ipairs(y.contacts)do
local fW=M.talkDay[f.cid..':'..f.name]or-99
if(f.trust or 0)>15 and bS-fW>14 then f.trust=f.trust-1 end
end
for e,h in pairs(M.talkDay)do if bS-h>60 then M.talkDay[e]=nil end end
M.tryTriggerFriendRequest(aA)end,extra=function()return{ow=M.owedReturns,pr=M.pendingReq,ld=M.lastReqDay,lt=M.lastReqTpl,fd=M.friendReqDay,hd=M.helpedDay,td=M.talkDay}
end,setExtra=function(o)M.owedReturns,M.pendingReq=o.ow or{},o.pr
M.lastReqDay,M.lastReqTpl=o.ld or-40,o.lt or 0
M.friendReqDay,M.helpedDay,M.talkDay=o.fd or{},o.hd or{},o.td or{}M.selectedNpc,M.lastLine=nil,nil
end,screens={friend_req=fy},})
end
do
local c=q.V
local F,P,v,w,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aU,aN,aR=c.L,c.Ltbl,c.esc,c.unesc
local z=c.World
local ct={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local cX={}local cs={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local cW={}
local eV={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local eU={}local e9={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local e8={}local eT={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local eS={}
local t={}function t.statNames()return c.ru and e9 or e8 end
function t.illName(f3)return aU(eT,eS,(f3 or 0)+1)end
function t.rollName(b)local b8=b.sex==1 and(c.ru and ct or cX)or(c.ru and cs or cW)local ek=c.ru and eV or eU
local e=c.rollHero(#ek)b.name=b8[c.rollHero(#b8)]..' '..ek[e]..(c.ru and b.sex==2 and(e==3 or e==4 or e>=7)and'а'or'')end
function t.reroll()c.hr=1+((c.hr or 19)+F(c.now())%99991+c.seq*17+c.start*103)%100001
local b={sex=c.rollHero(2),age=17+P(c.rollHero(40),c.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}t.rollName(b)for C=1,15 do
local e=c.rollHero(6)while b.stats[e]>=9 do e=e%6+1 end
b.stats[e]=b.stats[e]+1
end
b.look=c.Face and c.Face.random(b.sex)or nil
c.candidate=b
return b
end
function t.freePoints(b)local L=b.stats
return 33-(L[1]+L[2]+L[3]+L[4]+L[5]+L[6])end
function t.birthYear(b)return c.base-b.age-(((b.m or 7)>7 or((b.m or 7)==7 and(b.day or 1)>1))and 1 or 0)end
function t.age(b)if not b then return 22 end
local b3=b.birthY or t.birthYear(b)local d0=c.current()return c.year-b3-((d0<(b.m or 7)or(d0==(b.m or 7)and c.day<(b.day or 1)))and 1 or 0)
end
function t.spawn(fi)local al=z.Cities()local a5={}for u,a in ipairs(al)do
if not a.ghost and a.pop>0 and(not a.roadNet or a.roadNet==z.mainNet)then a5[#a5+1]=u end
end
local b=fi or c.person or t.reroll()b.stats=b.stats or{5,5,5,6,6,6}b.m=b.m or c.rollHero(12)
b.day=b.day or c.rollHero(28)b.birthY=t.birthYear(b)local bh=a5[c.rollHero(#a5)]for C=1,12 do
local eI=a5[c.rollHero(#a5)]if(al[eI].founded or 1500)<=b.birthY then bh=eI;break end
end
b.home=bh
local ba=c.rollHero(3)==1 and a5[c.rollHero(#a5)]or bh
local bL=q.mods.story
if bL and bL.pickTown then
local cS,f7=bL.pickTown(a5)if cS then ba=cS;if f7 then bh=cS;b.home=cS end end
end
b.startCid=ba
b.start=al[ba].cells[1]c.hero,c.sel,c.center=b.start,b.start,b.start
local ca=al[bh]local d6=c.rollHero(100)b.familyTier=d6<=20 and 3 or d6<=68 and 2 or 1
local fP=ca.services and ca.services[1]and ca.services[1].open>0
b.edu=1
if fP and(b.familyTier>=2 or c.rollHero(100)<=55)then
b.edu=2
if b.age>=21 and b.familyTier==3 and ca.services[2]and ca.services[2].open>0 and b.stats[4]>=6 then
b.edu=4
elseif b.age>=20 and b.stats[3]>=6 and c.rollHero(2)==1 then
b.edu=3
end
end
b.cash=b.familyTier==3 and(85+c.rollHero(60))or b.familyTier==2 and(28+c.rollHero(30))or(8+c.rollHero(14))
b.chronic=c.rollHero(4)==1 and 1 or 0
b.housing=ba==bh and'relatives'or'none'b.homeCid=ba==bh and bh or 0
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
c.log('',d(b.name..'  �   . '..z.title(al[ba])..'.'))end
if c.Know then c.Know.onArrive(ba)end
if c.Store then c.Store.swapActiveTown(ba)end
if bL and bL.begin then bL.begin(b,ba)end
if c.Family then c.Family.begin(b)end
return b
end
local eN={[0]=0,8,18,40,65}local eO={[0]=0.0,0.4,0.8,1.6,2.6}function t.maxVolume(b)local C,dT=0,0
if q.mods.transit and q.mods.transit.cargoBonus then C,dT=q.mods.transit.cargoBonus()end
return q.cfg.baseBagLiters+(eN[b.bagType or 0]or 0)+(dT or 0)
end
function t.trait(b,an)return b and b.traits and b.traits[an]end
function t.maxWeight(b)local c2=(t.trait(b,'lame')and-4 or 0)+(c.Odds and c.Odds.has('pack')and 10 or 0)if q.mods.transit and q.mods.transit.cargoBonus then c2=c2+(q.mods.transit.cargoBonus()or 0)end
return q.cfg.baseCarryKg+q.cfg.strCarryMult*(b.stats and b.stats[1]or 5)+(c2 or 0)end
function t.curWeight(b)local am=eO[b.bagType or 0]+(b.rations or 0)*0.5+(b.meds or 0)*0.1+(b.tent and 2.8 or 0)if q.mods.items_housing and q.mods.items_housing.bagWeight then
am=am+q.mods.items_housing.bagWeight()end
return w(am*10)/10
end
function t.curVolume(b)local am=(b.rations or 0)*0.7+(b.meds or 0)*0.2+(b.tent and 6.0 or 0)if q.mods.items_housing and q.mods.items_housing.bagVolume then
am=am+q.mods.items_housing.bagVolume()
end
return w(am*10)/10
end
function t.stepEnergy(b,fQ)local fG=b.stats and b.stats[2]or 5
local f0=D(t.curWeight(b)/v(1,t.maxWeight(b)),0,1.5)local ay=(1.25-0.05*fG)*(1+0.4*f0)if t.trait(b,'lame')then ay=ay*(q.mods.items_housing and c.Items.hasItem(15)and 1.2 or 1.5)end
if c.Maim then ay=ay*c.Maim.step(b)end
local c1=math.ceil(fQ*ay)if(b.illness or 0)==1 then return math.ceil(c1*1.25)elseif(b.illness or 0)>=2 then return c1*2 end
return c1
end
function t.healthCap(b)local Z=t.age(b)local c3=100-v(0,Z-50)-v(0,Z-70)
if t.trait(b,'lungs')then c3=c3-10 end
return D(c3,25,100)end
function t.heal(b,x)if b.health<t.healthCap(b)then b.health=P(t.healthCap(b),b.health+x)end
end
function t.illnessRisk(b,a_)local K,dE=2,{}local function ad(x,gp,fF)K=K+x;dE[#dE+1]=d(gp,fF)end
local a=z.city(c.hero)local X=c.current()if X==12 or X<=2 then
if c.Items and c.Items.hasItem(17)then K=K+0 else ad(2,'зима без тёплой одежды','winter without a coat')end
end
if a and a.d and a.d.clean<=3 then ad(3,'грязный город','dirty town')end
if b.satiety<30 then ad(6,'недоедание','hunger')end
if b.energy<20 then ad(4,'усталость','exhaustion')end
if(b.stress or 0)>70 then ad(3,'нервы','stress')end
if t.age(b)>55 then ad(2,'возраст','age')end
if t.trait(b,'lungs')then ad(4,'слабые лёгкие','weak lungs')end
if a_=='open'then ad(c.heat(c.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if c.Events and c.Events.illnessRisk then
local R=c.Events.illnessRisk(z.S(c.hero))if R>0 then ad(R,'эпидемия','epidemic')end
end
if c.Odds and c.Odds.has('hard')then K=w(K/2)end
return K,dE
end
function t.sleepNight(b,a_,gL)local aZ=a_=='home'and q.cfg.sleepHome
or a_=='dorm'and q.cfg.sleepDorm
or(a_=='tent'or a_=='ride')and q.cfg.sleepTent
or q.cfg.sleepOpen
if c.Odds then aZ=aZ+(c.Odds.has('wind')and 8 or 0);if c.Odds.has('nine')and b.illness==0 then t.heal(b,1)end end
local bY=a_~='open'
if c.heat(c.hero)<=0 and not bY then
aZ=F(aZ*0.5);b.health=v(0,b.health-6)end
if b.satiety<25 then aZ=F(aZ*0.65);b.health=v(0,b.health-3)end
b.energy=D(b.energy+aZ,0,100)b.stress=v(0,w((b.stress or 0)*(a_=='home'and 0.86 or bY and 0.9 or 0.97)-0.4))
if b.satiety==0 then b.health=v(0,b.health-5)end
if b.illness==0 then
if bY and b.satiety>=35 then t.heal(b,1)end
if c.rollHero(1000)<=t.illnessRisk(b,a_)then
b.illness=1
c.log(d('З'),d('�d�D@�IBDVC�D.'))
end
elseif b.illness==1 then
local fs=a_=='home'and 40 or bY and 25 or 5
local K=c.rollHero(100)if K<=fs then b.illness=0
elseif K>(bY and(b.satiety<30 and 92 or 98)or 80)then b.illness=2 end
elseif b.meds>0 then
b.meds=b.meds-1;b.illness=b.illness-1
elseif bY and b.satiety>=35 and c.rollHero(100)<=12 then
b.illness=b.illness-1
else
b.health=v(0,b.health-(b.illness==3 and 10 or 4))end
b.happy=D(w((b.happy or 70)*0.85+(b.mood or 60)*0.15),0,100)local X=(b.mood or 60)-((b.stress or 0)>60 and 1 or 0)b.mood=D(X>60 and X-v(1,F((X-60)*0.1))or X<50 and X+1 or X,0,100)
if b.health<=0 then b.alive=false;b.deathCause=b.deathCause or(b.satiety==0 and'hunger'or b.illness>0 and'illness'or'exhaustion')end
end
function t.birthday(b)b.age=t.age(b)if b.stats and c.Odds then c.Odds.birthday(b)end
b.health=P(b.health,t.healthCap(b))
end
function t.migrateFrom11(fH,gK)local dl,gb,ff=(fH or''):match('^|([^|]+)|([%d,]+)|(.*)$')local m={}for H in(gb or''):gmatch('%d+')do m[#m+1]=tonumber(H)end
local b=t.reroll()if dl and#m==10 then
b.name,b.sex,b.age=dl,m[1],m[2]
b.stats={5,D(m[3],1,10),5,5,5,D(m[4],1,10)}b.m,b.day,b.home,b.start,b.travel=m[6],m[7],m[8],m[9],m[10]b.skills={work=10,nav=m[4]*8,drive=m[5]*8,count=20}end
c.person=t.spawn(b)if dl and#m==10 then c.hero=m[9];c.sel=m[9];c.center=m[9]end
c.logbook={}for h in(ff or''):gmatch('[^;]+')do c.logbook[#c.logbook+1]=h end
end
function t.bioLines(b)local al,W=z.Cities(),z.Countries()local dg=al[b.home or 1]or al[1]local I=al[b.startCid or 1]or dg
local fE=({d('Б=~JfUD'),
d('ШW�^Q�Q'),d('Р��eUC@�'),d('�]O�SV'),})[b.edu or 1]local fK=({d('��~@AsUFJ�YM�L��^z.'),
d('�Y~J�~�F� [= B��.'),d('��eY~�~ENOB*�.'),})[b.familyTier or 2]local f6=b.startCid~=b.home
and d('�N� �s YM]ByH')..z.title(I)..'.'or b.outcast and d('��~�K�IF��Ip��.')or b.noKin and d('РX� �]hDM�.')
or d('РX�CK�I�')local fk=(b.chronic or 0)>0
and d('��eUD&Iy� BJRo��DdT.')or d('ХGO�� += hpU.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',b.day or 1,b.m or 7,b.birthY or 1910,z.title(dg),z.title(W[dg.country])),fK,d('�J=O&')..fE,f6,fk,}end
local cq={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local eQ={}function t.craftName(i)return(c.ru and cq or eQ)[i or 3]or cq[3]end
function t.brainy(f)return f~=nil and(f>=11 and f<=16 or f==22)end
function t.craftCount()return#cq end
function t.craftLevel(b,i)return(b and b.crafts and b.crafts[i])or 0 end
function t.craftWageBonusPct(b,i)local ax=t.craftLevel(b,i)local ay=t.brainy(i)and 0.40 or 0.25
return F(ax*ay)
end
function t.craftRankTitle(ax)if ax>=90 then return d('�')elseif ax>=70 then return d('З')elseif ax>=45 then return d('М')elseif ax>=20 then return d('�X�DN')else return d('У')end
end
function t.gainCraft(b,i,bl)if not b or not i or i<1 or i>#cq then return 0 end
b.crafts=b.crafts or{}local ar=b.crafts[i]or 0
bl=bl or 1;if bl>0 and c.Odds and c.Odds.has('learn')then bl=bl+F(bl/2)+(bl%2==1 and(c.elapsed or 0)%2 or 0)end
local dm=D(ar+bl,0,100)
b.crafts[i]=dm
b.skills.work=v(b.skills.work or 5,dm)return dm
end
function t.pack()local b=c.person
if not b then return''end
local L=b.stats or{5,5,5,5,5,5}for C,e in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do b[e]=w(b[e]or 0)end
local cA={}for e,H in pairs(b.crafts or{})do if H>0 then cA[#cA+1]=e..':'..H end end
table.sort(cA)return table.concat({aN(b.name or''),b.sex or 1,b.age or 22,b.m or 7,b.day or 1,b.birthY or 1910,L[1],L[2],L[3],L[4],L[5],L[6],b.home or 1,b.startCid or 1,b.start or 1,b.familyTier or 2,b.edu or 1,
b.cash or 0,b.chronic or 0,aN(b.housing or'none'),b.homeCid or 0,b.health or 90,b.energy or 90,b.satiety or 80,b.mood or 70,b.stress or 0,b.happy or 70,b.illness or 0,b.rations or 0,b.meds or 0,b.bagType or 1,b.tent and 1 or 0,b.alive and 1 or 0,aN(table.concat(cA,';'))},',')
end
function t.unpack(Y)if not Y or Y==''then t.spawn();return end
local a={}for aQ in(Y..','):gmatch('([^,]*),')do a[#a+1]=aQ end
if#a<30 then t.spawn();return end
local dY={}if a[34]and a[34]~=''then
for gh in aR(a[34]):gmatch('[^;]+')do
local e,H=gh:match('^(%d+):(%d+)$')if e then dY[tonumber(e)]=tonumber(H)end
end
end
c.person={name=aR(a[1]),sex=tonumber(a[2])or 1,age=tonumber(a[3])or 22,m=tonumber(a[4])or 7,day=tonumber(a[5])or 1,birthY=tonumber(a[6])or 1910,stats={tonumber(a[7]),tonumber(a[8]),tonumber(a[9]),tonumber(a[10]),tonumber(a[11]),tonumber(a[12])},
home=tonumber(a[13])or 1,startCid=tonumber(a[14])or 1,start=tonumber(a[15])or 1,familyTier=tonumber(a[16])or 2,edu=tonumber(a[17])or 1,cash=tonumber(a[18])or 0,chronic=tonumber(a[19])or 0,housing=aR(a[20]),homeCid=tonumber(a[21])or 0,health=tonumber(a[22])or 90,energy=tonumber(a[23])or 90,satiety=tonumber(a[24])or 80,
mood=tonumber(a[25])or 70,stress=tonumber(a[26])or 0,happy=tonumber(a[27])or 70,illness=tonumber(a[28])or 0,rations=tonumber(a[29])or 0,meds=tonumber(a[30])or 0,bagType=tonumber(a[31])or 1,tent=tonumber(a[32])==1,alive=tonumber(a[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=dY,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local dF={}for e in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do dF[e]=true end
function t.extra()local E={}for e,H in pairs(c.person or{})do if not dF[e]and type(e)=='string'then E[e]=H end end
return E
end
function t.setExtra(a)if not c.person then return end
for e,H in pairs(a)do c.person[e]=H end
c.person.traits=c.person.traits or{}
end
c.Hero=t
q.reg('hero_health',t)
end
do
local c=q.V
local F,P,v,w,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aK=c.L,c.roll
local t=c.Hero
local S={}c.Face=S
S.PARTS={{{'Л�'},8},{{'��'},16},{{'Ц�[�'},3},{{'Г'},6},{{'Б'},6},
{{'�'},6},{{'Р'},6},{{'Бj�F'},9},{{'�'},9},{{'��'},13},{{'��'},7},{{'�'},6},}local ae,aB=1,nil
local aq=true
local a9,a2=math.sin,math.cos
local function A(b,ao)
local x,E=#b/2,{}local function cv(s)if ao then s=v(1,P(x,s))else s=(s-1)%x+1 end;return b[s*2-1],b[s*2]end
local e=x>18 and 2 or x>12 and 3 or 4
for s=1,ao and x-1 or x do
local c_,c0=cv(s-1);local b2,b3=cv(s);local b5,b6=cv(s+1);local d2,d3=cv(s+2)for k=0,e-1 do
local a=k/e;local eC,eD=a*a,a*a*a
E[#E+1]=0.5*(2*b2+(b5-c_)*a+(2*c_-5*b2+4*b5-d2)*eC+(3*b2-c_-3*b5+d2)*eD)E[#E+1]=0.5*(2*b3+(b6-c0)*a+(2*c0-5*b3+4*b6-d3)*eC+(3*b3-c0-3*b6+d3)*eD)end
end
if ao then E[#E+1],E[#E+2]=b[x*2-1],b[x*2]else E[#E+1],E[#E+2]=E[1],E[2]end
return E
end
local function eu(a)if#a>=4 then aB[#aB+1]=a end end
local function T(k,aa)for e=0,aa or 1 do
local a={}for s=1,P(#k,120),2 do a[s]=w(k[s]*ae)+(e==1 and 1 or e==3 and-1 or 0);a[s+1]=w(k[s+1]*ae)+(e==2 and 1 or 0)end
eu(a)end
end
local function ai(av,aa)for C,b in ipairs(av)do T(b,aa)end end
local function bn(k,b9,cC,bc)local cy,cN=a2(bc or 0),a9(bc or 0)local b,a1,bI={},1e9,-1e9
for s=1,#k,2 do local o,p=k[s]*ae,k[s+1]*ae;b[s],b[s+1]=o*cy+p*cN,p*cy-o*cN;a1,bI=P(a1,b[s+1]),v(bI,b[s+1])end
local ao={}local function E(f)if#f.p>(aq and 2 or 4)or#f.p==4 and math.abs(f.p[3]-f.p[1])>2 then eu(f.p)end end
local function ad(f,o,p)if bc then o,p=w(o*cy-p*cN),w(o*cN+p*cy)end;f.p[#f.p+1]=o;f.p[#f.p+1]=p end
for p=F(a1),F(bI),b9 do
local H,aG=p+0.5,{}for s=1,#b-3,2 do local J,h=b[s+1],b[s+3];if(J<=H)~=(h<=H)then aG[#aG+1]=b[s]+(H-J)/(h-J)*(b[s+2]-b[s])end end
table.sort(aG)local cj={}for s=1,#aG-1,2 do
local m,J=w(aG[s]),w(aG[s+1])-1
if cC then
local j={}for C,f in ipairs(cC)do for R=1,#f-3,2 do local X,x=f[R+1]*ae,f[R+3]*ae;if(X<=H)~=(x<=H)then j[#j+1]=w((f[R]+(H/ae-f[R+1])/(f[R+3]-f[R+1])*(f[R+2]-f[R]))*ae)end end end
table.sort(j)for C,o in ipairs(j)do if o>m and o<J then cj[#cj+1]={m,o-1};m=o+1 end end
end
if J>=m then cj[#cj+1]={m,J}end
end
local bS={}for C,L in ipairs(cj)do
local f
for e,V in ipairs(ao)do if V.a<=L[2]and V.b>=L[1]then f=table.remove(ao,e);break end end
if f and#f.p>108 then local x=#f.p;local a={p={f.p[x-1],f.p[x]},a=f.a,b=f.b,x=f.x};E(f);f=a end
if not f then f={p={},x=L[1]};ad(f,L[1],p)else
local a=D(f.x,v(f.a,L[1]),P(f.b,L[2]))if b9==1 then if a~=f.x then ad(f,a,p-1)end;ad(f,a,p);f.x=a end
end
local R,B=L[1],L[2];if(f.x-R)>(B-f.x)then R,B=B,R end
if b9>1 or R~=f.x then ad(f,R,p)end;ad(f,B,p)f.a,f.b,f.x=L[1],L[2],B;bS[#bS+1]=f
end
for C,V in ipairs(ao)do E(V)end
ao=bS
end
for C,V in ipairs(ao)do E(V)end
end
local function ab(k,cC)bn(k,1,cC)end
local function bO(k,bc,b9)if aq then bn(k,b9 or 3,nil,bc or 0.8)end end
local function az(k,de)local a1,bI=1e9,-1e9
for s=2,#k,2 do a1,bI=P(a1,k[s]),v(bI,k[s])end
a1=v(a1,de or a1)for p=F(a1*ae),F(bI*ae),3 do
local H,aG=(p+1.5)/ae,{}for s=1,#k-3,2 do local m,J,f,h=k[s],k[s+1],k[s+2],k[s+3];if(J<=H)~=(h<=H)then aG[#aG+1]=m+(H-J)/(h-J)*(f-m)end end
table.sort(aG)for s=1,#aG-1,2 do local m,J=w(aG[s]*ae),w(aG[s+1]*ae);if J>m then aB[#aB+1]={m,p,J-m,w=3}end end
end
end
local function af(o,p,G,j)aB[#aB+1]={w(o*ae),w(p*ae),v(1,w(G*ae)),w=v(1,w(j*ae))}end
local function f4(j)local E,x={},#j;for s=1,x,2 do E[#E+1]=50+j[s];E[#E+1]=j[s+1]end;for s=x-1,1,-2 do if j[s]>0 then E[#E+1]=50-j[s];E[#E+1]=j[s+1]end end;return E end
local function d9(b)local V={};for s=1,#b,2 do V[s],V[s+1]=100-b[s],b[s+1]end;return V end
local function aH(o,p,K,x,gq)local b={};x=x or 12;for e=0,x do local m=e/x*6.2832;b[#b+1]=o+a2(m)*K;b[#b+1]=p+a9(m)*(gq or K)end;return b end
local function bf(o,p,K)ab(aH(o,p,K,8))end
local e5={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cu={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local dK={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cu,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cu,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cu,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cu,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function S.parse(L)local a={}for x in tostring(L or''):gmatch('%d+')do a[#a+1]=tonumber(x)end
for e,b in ipairs(S.PARTS)do a[e]=v(1,P(b[2],a[e]or 1))end
return a
end
local dH={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local cY={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function S.random(gr,L,aV)local function K(e,x)return L and aK(L,990+e,x)or c.rollHero(x)end
local B=gr==2
local function aC(e,a)return a[K(e,#a)]end
local ah=B and aC(1,{6,7,8,9,10,14,15,16,7,14})or aC(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local fm=dH[aV]and K(13,4)>1 and dH[aV]or B and aC(10,{1,4,3,6,4})or aC(10,{1,2,3,5,6,2})local gA=cY[aV]and K(14,5)<=(aV==24 and 4 or 2)and not(B and cY[aV]==4)and cY[aV]or K(11,3)==1 and(B and aC(12,{2,9,6,3,9})or aC(12,{2,3,4,5,2,12}))or 1
return table.concat({B and aC(2,{1,2,4,5,7,8})or K(2,8),ah,K(3,3),B and aC(4,{1,2,4,4,6,5})or aC(4,{1,2,3,5,6,1}),B and aC(5,{2,5,1,4,2})or K(5,6),B and aC(6,{1,2,5,1,4})or K(6,6),B and aC(7,{1,2,3,3,4,6})or aC(7,{1,2,4,5,1,6}),B and 1 or K(8,2)==1 and 1 or K(9,9),fm,gA,K(15,7),K(16,2)==1 and 1 or K(17,6)},'.')
end
local function cE(L)local x=7;for s=1,#(L or'')do x=(x*31+L:byte(s))%99991 end;return x end
function S.of(b)if not b.look then b.look=S.random(b.sex,cE(b.name))end
local a=b.traits
if a and(a.eye or a.blind)then local k=S.parse(b.look);k[10]=a.blind and 13 or 8;return table.concat(k,'.')end
return b.look
end
local dJ={}for x in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do dJ[x]=true end
function S.full(an,i)
if an:find(' ')then return an end
local cr=c.Family
if cr and cr.p and cr.p.n:match('^%S+')==an then return cr.p.n end
if c.Social and i then for C,k in ipairs(c.Social.townPeople(i))do if k.name:match('^%S+')==an then return k.name,k end end end
for C,f in ipairs(c.Know.contacts)do if f.name:match('^%S+')==an then return f.name,f end end
return an
end
function S.who(o,p,bG,V,a6)local an,k=S.full(V.name,V.cid)local bg,aV,Z=V.fem,V.craftId or k and k.craftId,V.age or k and k.age
if bg==nil then bg=dJ[an:match('^%S+')or'']or false end
local cM=V.role or k and k.role
if not aV and cM then for e=1,c.Hero.craftCount()do if cM:find(c.Hero.craftName(e),1,true)then aV=e;break end end end
local j=cE(an)S.draw(o,p,bG,V.look or S.random(bg and 2 or 1,j,aV),Z or 24+j%38,a6)end
function S.kid(e)if not e.look then
local j,m=cE(e.n)+(e.b or 0),S.parse(S.of(c.person))local k=c.Family and c.Family.p
local J=k and S.parse(S.random(k.f and 2 or 1,cE(k.n)))or S.parse(S.random(e.f and 2 or 1,j+5))
local f=S.parse(S.random(e.f and 2 or 1,j))for C,aX in ipairs({1,3,4,5,6,7,11})do f[aX]=aK(j,60+aX,2)==1 and m[aX]or J[aX]end
f[8],f[10]=1,1
e.look=table.concat(f,'.')end
return e.look
end
local e4={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function fh(B,Z,a6)local aa=aq and 1 or 0
local ex=(Z>=58 and B[3]==1)and 3 or Z>=66 and 3 or B[3]local bk=e4[B[11]]if Z<15 then bk={12.6,55,1,1};B[8],B[9],B[10],B[1]=1,B[9]%2==1 and 3 or 1,1,B[1]%2==1 and 2 or 3;if B[4]==3 then B[4]=2 end;if B[5]==3 then B[5]=5 end end
local as,N,ga,n=bk[1],bk[2],64+bk[3],75+bk[4]local ag=e5[B[1]]local G=ag[7]local at,J=B[10],B[8]local ah=dK[B[2]]or nil
if ah and ah[2]and(at==4 or at==5 or at==10 or at==11)and not ah[1]and not ah.two then ah=dK[2]end
local function aI(b,gv,bc)
local I={}for e,k in ipairs(gv or{})do I[e]=A(k,true)end
if ex==1 then ab(b,aq and I or nil)else az(b);if ex==2 then if aq then bn(b,2,I,1.2)else bn(b,2,nil,1.2)end else for C,k in ipairs(I)do T(k,0)end end;T(b,aa)end
end
if ah and ah[1]then aI(A(ah[1]),ah[4])end
local bs=ah and ah[1]if bs then az({38,74,62,74,63,100,37,100,38,74})end
ai({A({39,78,38.5,90,34,96},true),A({61,78,61.5,90,66,96},true)},aa)bn({40,80,60,80,61,92,54,94,40,87,40,80},aq and 2 or 3)local f=B[9]local dS=A({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local a0={table.unpack(dS)};a0[#a0+1],a0[#a0+2]=0,113
if bs or f~=2 and f~=6 and f~=7 then az(a0,not bs and 96)end
local gB={48,100,52,100,54,113,46,113,48,100}if f==1 then ai({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},aa);bf(52.5,107,1);bO({70,96,95,102,100,113,76,113,70,96})
elseif f==2 then ab(a0);az({37,91,50,114,63,91,50,98,37,91});ai({{37,91,43,103,50,99,57,103,63,91}},0);ab(gB);af(24,103,8,1);af(30,96,1,9);af(69,96,1,9)elseif f==3 then ai({A({36,91,42,98,50,100,58,98,64,91},true),A({33,94,40,102,50,104,60,102,67,94},true)},aa);for e=0,5 do local o=8+e*14;T({o,111,o+4,105,o+8,111,o+12,105},0)end
elseif f==4 then bn(a0,3,{A({34,93,41,106,50,110,59,106,66,93},true)},-0.6);az(A({36,90,42,104,50,108,58,104,64,90,50,98}));T(A({35,92,41,105,50,109,59,105,65,92},true),aa);for e=0,6 do local m=0.5+e*0.357;bf(50+a2(m)*12,91+a9(m)*9,1.3)end
elseif f==5 then bn(a0,2,nil,0.5);az({37,91,50,114,63,91,50,98,37,91});ai({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},aa)elseif f==6 then ab(a0);ab({37,84,63,84,65,97,35,97,37,84});af(38,90,24,1);af(38,94,24,1)
elseif f==7 then ab(a0);az({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for e=0,2 do af(49,103+e*4,2.4,2.4)end;for C,k in ipairs({8,78})do af(k,100,14,1);af(k,103,14,1)end;af(34,97,1,8);af(65,97,1,8)elseif f==8 then ai({{37,92,43,102,50,99,57,102,63,92}},aa);ab({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});af(33,101,3,3);af(64,101,3,3);af(43,109,14,1)
else ai({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},aa);bO({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);T(A({33,94,34,106,42,110,44,107},true),2);T(A({67,94,68,103,66,108},true),2);bf(66,109,2.4)end
T(dS,aa)for C,k in ipairs({-1,1})do local R=A({50+k*(G-2),46,50+k*(G+3),43,50+k*(G+5.5),48,50+k*(G+3.5),56,50+k*(G-1),61});if bs then az(R)end;T(R,aa);if aq then T(A({50+k*(G+3),47,50+k*(G+0.5),51,50+k*(G+2.5),55},true),0)end end
local eA=A(f4(ag));az(eA,not bs and 74)local cP={50+ag[5]+0.5,ag[6],50+ag[7],ag[8],50+ag[9],ag[10],50+ag[11],ag[12],50+ag[13],ag[14],50+ag[13]-4,ag[14]-2,50+ag[11]-6,ag[12]-3,50+ag[9]-9,ag[10],50+ag[7]-5,ag[8]+3,50+ag[5]-3,ag[6]+2}
bO(A(cP),0.85);T(eA,aa)local R=B[4]for C,k in ipairs({-1,1})do
local o=50+k*as
local function aM(...)local a={...};for s=1,#a,2 do a[s]=o+k*a[s];a[s+1]=N+a[s+1]end;return a end
local j=R==2 and 4.2 or R==3 and 2 or R==5 and 2.6 or 3.3
local b0=R==6 and A(aM(-6.5,1.5,-2,-2.6,3,-j-0.4,7.5,-2.2),true)or R==5 and A(aM(-6.5,-0.6,-2,-j,3,-j+0.4,7,1.4),true)or A(aM(-6.5,0.8,-2.5,-j+0.3,2.5,-j,7,-0.2),true)
local f1=A(aM(-6.5,0.8,-2,j*0.75,3,j*0.7,7,R==6 and-2 or R==5 and 1.4 or-0.2),true)local eh=R==2 and 2.7 or 2.4
ab(aH(o,N-(R==3 and 0.2 or 0.5),eh,10,P(eh,j-0.4)))if aq then af(o-1.3,N-1.9,1.1,1.1)end
T(b0,aq and 2 or S.coarse and 0 or 1);if not S.coarse then T(f1,0)end
if aq and R~=3 then T(A(aM(-5,-j-1.2,1,-j-2.6,7,-j+0.2),true),0)end
if R==4 then ai({aM(6.5,-0.4,10,-3),aM(4.5,-2.4,7.5,-5.6),aM(2,-3.2,3.6,-6.4)},0)end
if R==5 or Z>=50 then T(A(aM(-5,j+1.8,1,j+3.6,6,j+1.4),true),0)end
if aq then bO(aM(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),k>0 and 0.9 or 2.2,2)end
local K=B[5]local a=K==3 and 3.6 or K==5 and 1 or K==6 and 3 or 2.2
local m,X,cp=-9.5,-10.5,-7.5
if K==2 then m,X,cp=-8.5,-12.5,-8 elseif K==4 then m,X,cp=-11.5,-10.5,-6 elseif K==6 then m,X,cp=-7,-10,-10.5 elseif K==1 then m,X,cp=-9.5,-10,-9 end
ab(A(aM(-8,m,0,X,8.5,cp,1,X+a,-7.5,m+a)))
end
local x=B[6]local a7=x==4 and 7 or x==5 and 5 or x==1 and 4.2 or 5.2
local ac=ga+(x==2 and 2 or x==3 and 2.5 or x==1 and-1 or 0)local b2=x==3 and 4.5 or x==6 and 4.5 or 2.6
local gm=x==5 and A({52.5,ac-8,53,ac-5},true)or A({53.5,N-2,50+b2-(x==2 and 0.6 or 0),(N+ac)/2-1,x==6 and 51 or 52.5,ac-5,54,ac-2},true)
T(gm,x==3 and aa or 0)if x==5 then T(aH(50,ac-2.5,4,12,3.6),0)end
T(A({50-a7,ac-3,50-a7-0.6,ac,50-a7+2,ac+1.2,47.5,ac+0.4,50,ac+2,52.5,ac+0.4,50+a7-2,ac+1.2,50+a7+0.6,ac,50+a7,ac-3},true),0)ab(aH(50-a7*0.52,ac+0.4,1.5,8,0.9));ab(aH(50+a7*0.52,ac+0.4,1.5,8,0.9))
bO({53,N+4,56,ac-6,50+a7+2,ac-2,53.5,ac-3,53,N+4},0.6,2)if aq then ai({{49,ac+4,48.6,n-4},{51,ac+4,51.4,n-4}},0)end
local X=a6==1 and(B[7]==6 and 6 or 2)or a6==2 and 5 or B[7]local av,K,aO=-1,-1,0
if X==2 or X==6 then av,K,aO=-2.6,-2.6,1.2 elseif X==4 then av,K=0.6,-3 elseif X==5 then av,K,aO=2,2,-0.6 end
if X==6 then
local V=A({39,n+av,50,n-0.5,61,n+K,57,n+5,50,n+7,43,n+5});ab(V);af(42.5,n+0.6,15,2)else
local dA=X==3 and 3.6 or 2
ab(A({40,n+av,46,n-dA,50,n-dA+1,54,n-dA,60,n+K,55,n+aO+0.7,50,n+aO+1,45,n+aO+0.7}))
T(A({39,n+av,45,n+aO+0.6,50,n+aO+0.8,55,n+aO+0.6,61,n+K},true),aa)T(A({43.5,n+aO+(X==3 and 4 or 3),50,n+aO+(X==3 and 6 or 4.6),56.5,n+aO+(X==3 and 4 or 3)},true),0)end
if aq and J~=4 and J~=5 and J~=8 then bO({45,n+7,55,n+7,53,n+9.5,47,n+9.5,45,n+7},0,2)end
if X==2 and aq then ai({A({37,n-5,35,n-2,36,n+1},true),A({63,n-5,65,n-2,64,n+1},true)},0)end
local aj=ag[16]-89
if J==5 or J==8 then
local h=J==8 and 14 or 0
local b=A({50-G+0.5,50,50-G,66,34,84+aj+h*0.5,42,94+aj+h,50,97+aj+h,58,94+aj+h,66,84+aj+h*0.5,50+G,66,50+G-0.5,50,50+G-5,62,61,n-6,50,n-5,39,n-6,50-G+5,62})
aI(b,{{30,70,37,84+aj,43,93+aj+h},{42,84,46,92+aj+h},{57,84,54,93+aj+h},{70,70,63,84+aj,58,92+aj+h}})local V=aH(50,n+1.5,9.5,12,4.6);az(V);ab(A({42,n+av*0.4,50,n-1,58,n+K*0.4,50,n+1.6}));T(A({44,n+3.4,50,n+4.8,56,n+3.4},true),0)
elseif J==4 then aI(A({43,n+7,50,n+5.5,57,n+7,56,93+aj,50,99+aj,44,93+aj}),{{47,n+8,48,96+aj},{53,n+8,52,96+aj}})elseif J==6 then for e=0,33 do local m=0.2+e*0.083;local k=G-4-e%3*3;local o,p=50+a2(m)*k,66+a9(m)*(20+aj-e%2*5);if p>n+3 or o<38 or o>62 then T({o,p,o+0.4,p+1.6},0)end end
elseif J==7 or J==9 then for C,k in ipairs({false,true})do local b={50-G-0.5,42,50-G+4,42,50-G+6,64,50-G+8,72,50-G+2,70,50-G-0.5,42};aI(k and d9(b)or b)end end
if J==2 or J==5 or J==8 then aI(A({50,n-6.5,57,n-6,64,n-0.5,56,n-1.5,50,n-2.4,44,n-1.5,36,n-0.5,43,n-6}),{{43,n-2,47,n-5},{57,n-2,53,n-5}})
elseif J==3 or J==9 then aI(A({50,n-6,57,n-5.6,65,n-7,70,n-10,69,n-4,60,n-0.6,50,n-2.2,40,n-0.6,31,n-4,30,n-10,35,n-7,43,n-5.6}))end
if Z>=40 then ai({A({42.5,ac,37.5,n-4,37,n+1},true),A({57.5,ac,62.5,n-4,63,n+1},true)},0)end
if Z>=52 then ai({A({37,33,50,31.5,63,33},true),A({40,29,50,27.5,60,29},true)},0)end
if Z>=60 then for C,k in ipairs({-1,1})do local o=50+k*(as+8);ai({{o,N-1,o+k*4,N-4},{o,N+1,o+k*4.5,N+1},{o,N+3,o+k*4,N+5.5}},0)end;ai({A({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local e=B[12]if e==2 then for k=0,10 do local o=k%2==0 and 34+k*1.1 or 56+k*1.1;bf(o,ac-5+k*7%5,0.45)end
elseif e==3 then bf(62,n-3,1.3)elseif e==4 then ai({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif e==5 then ai({A({50,84+aj,49.4,86+aj,50,88+aj},true),A({35,71,33.6,74,35,77},true),A({65,71,66.4,74,65,77},true)},0)
elseif e==6 then T({47.5,N-9,48.6,N-5},0);T({52.5,N-9,51.4,N-5},0)end
if ah and ah[2]then
if ah[2]=='curls'then
local b={}for k=0,14 do local m=3.35+k*0.253;local h=k%2==0 and 38 or 32;b[#b+1]=50+a2(m)*h;b[#b+1]=42+a9(m)*(h+2)end
for k=7,0,-1 do local m=3.4+k*0.5;b[#b+1]=50+a2(m)*25;b[#b+1]=43+a9(m)*(k%2==0 and 17 or 22)end
local I={};for k=0,6 do local m=3.6+k*0.4;local o,p=50+a2(m)*30,41+a9(m)*29;I[#I+1]={o-3,p+2,o-1,p-2,o+3,p-1,o+2,p+3}end
aI(A(b),I)else
local b=A(ah[2]);aI(b,ah[3]);if ah.two then aI(d9(b))end
end
if ah.bun then aI(aH(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ah.crown then for k=0,8 do local m=3.5+k*0.348;aI(aH(50+a2(m)*31,36+a9(m)*31,5.6,10,4.4))end end
if ah.braid then for k=0,4 do aI(aH(81-k*0.6,62+k*9,6.4-k*0.5,10,5.4),{{78-k,60+k*9,83-k,65+k*9}})end;ab({76,102,84,102,84,105,76,105,76,102})end
end
if at==2 then for C,k in ipairs({-1,1})do T(aH(50+k*as,N,8.6,18),aa);T({50+k*(as+8.6),N-1,50+k*G,N-3},aa)end;T(A({50-as+8.4,N-1,50,N-3,50+as-8.4,N-1},true),aa)elseif at==3 then for C,k in ipairs({-1,1})do local o=50+k*as;T({o-9,N-6,o+9,N-6,o+7.5,N+6,o-7.5,N+6,o-9,N-6},3);ab({o-9.5,N-7,o+9.5,N-7,o+9,N-4.5,o-9,N-4.5,o-9.5,N-7});T({50+k*(as+9),N-5,50+k*G,N-4},2)end;T({47,N-3.5,53,N-3.5},2)
elseif at==4 then local b=A({14,31,15,14,34,2,66,1,86,13,86,31,50,25});az(b);bn(b,2,{A({24,24,34,10,52,6},true),A({60,23,68,12,76,12},true)},0.9);T(b,aa);ab(A({19,31,50,24,81,31,76,37,50,32,24,37}))elseif at==5 then ab({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{A({32,12,36,3,44,1},true)});ab(A({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));af(25,17,50,1);af(25,20.5,50,1)
elseif at==6 then
local b=A({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});az(b);T(b,aa);ai({A({26,30,38,16,58,10},true),A({18,60,20,78,34,92},true),A({82,60,80,78,66,92},true),A({46,94,40,104,36,108},true),A({54,94,60,104,66,108},true)},0)
for k=0,10 do local m=3+k*0.33;bf(50+a2(m)*34,46+a9(m)*36,1.6)end
elseif at==7 then ai({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif at==8 then ab(aH(50-as,N,8.6,14,7.6));ai({{50-as-7,N-4,50-G,N-12},{50-as+6,N-5,50+G-2,25}},2)
elseif at==9 then for C,k in ipairs({-1,1})do local o=50+k*(G+3.5);T({o,58,o,61},0);bf(o,64,2.6);if aq then af(o-1.2,62.6,1,1)end end
elseif at==10 then local b=A({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});az(b);T(b,aa);ai({A({36,18,34,4,30,-2},true),A({50,16,50,2},true),A({64,18,66,4,70,-2},true)},0);T(A({23,20,50,16,77,20},true),aa)
elseif at==11 then ab(A({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local b={20,20,50,15,80,20,80,28,50,23,20,28,20,20};az(b);T(b,aa);bf(50,10,3);af(48.5,4,3,10);af(46,7.5,8,2.4);ab(A({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif at==13 then for C,k in ipairs({-1,1})do ab(aH(50+k*as,N,9,14,7.4))end;ai({{50-as,N-3,50+as,N-3},{50-as-8,N-2,50-G,N-4},{50+as+8,N-2,50+G,N-4}},1)elseif at==12 then ab(A({58,n+1,70,n+6,72,n+3,82,n+3,81,n+14,73,n+14,71,n+9,58,n+3.5}));af(74,n+3.4,6,1);ai({A({77,n,80,n-6,76,n-12,80,n-18},true)},0)end
end
local cz,cf={},{}function S.draw(o,p,bG,el,Z,a6)Z=Z or 30
local dQ=Z<15 and 10 or Z>=66 and 66 or Z>=60 and 60 or Z>=58 and 58 or Z>=52 and 52 or Z>=50 and 50 or Z>=40 and 40 or 30
local bQ=bG..':'..tostring(el)..':'..dQ..':'..(a6 or 0)
local av=cz[bQ]if not av then
ae,aB,aq=bG,{},bG>=0.7 and not S.coarse
fh(S.parse(el),dQ,a6)av={}for e,b in ipairs(aB)do
local J={b.w or 0}for s=1,#b do J[s+1]=D(b[s]+40,0,255)end
av[e]=string.char(table.unpack(J))end
aB=nil
cz[bQ]=av;cf[#cf+1]=bQ
if#cf>8 then cz[table.remove(cf,1)]=nil end
end
o,p=w(o),w(p)for C,b in ipairs(av)do
local G=b:byte(1)if G>0 then local m,J,f=b:byte(2,4);c.cut(o+m-40,p+J-40,f-40,G)else
local a,V={b:byte(2,-1)},p+c.oy-40
for s=1,#a,2 do a[s],a[s+1]=a[s]+o-40,a[s+1]+V end
c.g:polyline(a)end
end
end
function S.forget()cz,cf={},{}end
function t.portrait(o,p,b,bG,a6)S.draw(o,p,bG,S.of(b),b.birthY and t.age(b)or b.age,a6)end
local function fC()local b=c.candidate or c.person
if not b then c.screen='start';return end
local B=S.parse(S.of(b))c.header(d('�'))local eG=280
if c.frameOn then
eG=238
c.box(160,70,160,164);S.draw(175,84,1.3,b.look,b.age2 or t.age(b))else
c.box(144,66,192,206);S.draw(160,88,1.6,b.look,b.age2 or b.age)end
c.btn(8,84,128,60,d('�'),function()b.look=S.random(b.sex);c.dirty=true end)c.btn(344,84,128,60,b.age2 and d('�')or d('�'),function()b.age2=not b.age2 and 70 or nil end)for e,h in ipairs(S.PARTS)do
local o,p=8+(e-1)%2*236,eG+F((e-1)/2)*72
local function bc(x)B[e]=(B[e]-1+x)%h[2]+1;b.look=table.concat(B,'.');c.dirty=true end
c.text(o,p,d(h[1][1],h[1][2]),228,16,true)c.btn(o,p+20,72,46,'‹',function()bc(-1)end)c.bold(o+74,p+33,B[e]..' / '..h[2],80,18,true)c.btn(o+156,p+20,72,46,'›',function()bc(1)end)
end
if not c.frameOn then c.btn(8,724,464,64,d('Г'),function()b.age2=nil;if c.candidate then c.screen='creator'else c.dirty=true;c.screen='hero'end end)end
end
q.reg('face',{screens={face=fC}})
end
do
local c=q.V
local F,P,v,w,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local d,aN,aR=c.L,c.esc,c.unesc
local z,l,y,t,bK=c.World,c.Civic,c.Know,c.Hero,c.Store
local aT={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local e0={[1]={'У�jC@B� +'},[2]={'�O��XrDeI[�O'},
[3]={'�**U&-4 DMD'},[4]={'��    : +6 '},[5]={'Р �   +1  '},[6]={'М �  +1  '},
[7]={'���Fy�IB[X'},[8]={'��o�X�C�z'},[9]={'Р�Kw^���j'},[10]={'ЗwU�[O�rMT'},
[15]={'ХGf& �'},[16]={'Гf&J=�d� Jф'},[17]={'З�^�C�D�V�'},}local g={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}g.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}g.on,g.off={},{}function g.tidy()local ae=g.SLOT
for e,u in pairs(g.on)do if(g.bag[u]or 0)<=0 then g.on[e]=nil end end
for u in pairs(g.off)do if(g.bag[u]or 0)<=0 then g.off[u]=nil end end
local bv
for u,k in pairs(g.bag)do if k>0 and ae[u]and not g.on[ae[u]]and not g.off[u]then bv=bv or{};bv[#bv+1]=u end end
if bv then table.sort(bv);for C,u in ipairs(bv)do if not g.on[ae[u]]then g.on[ae[u]]=u end end end
end
function g.worn(u)local L=g.SLOT[u];return L~=nil and g.on[L]==u and(g.bag[u]or 0)>0 end
function g.canWear(u)g.tidy();local L=g.SLOT[u];return L~=nil and not g.on[L]and(g.bag[u]or 0)==0 end
local function dV(u,k)return k-(g.worn(u)and 1 or 0)end
function g.dress(u)local L,b=g.SLOT[u],c.person
if not L or(g.bag[u]or 0)<=0 then return false end
local aS,gc=g.on[L],g.off[u]return q.tx(function()if aS==u then g.on[L]=nil;for e in pairs(g.bag)do if g.SLOT[e]==L then g.off[e]=1 end end
else g.on[L]=u;g.off[u]=nil;if aS then g.off[aS]=1 end end
if t.curWeight(b)>t.maxWeight(b)or t.curVolume(b)>t.maxVolume(b)then
g.on[L],g.off[u]=aS,gc;if aS then g.off[aS]=nil end
c.err=d('� C+K�A~ZR�.');return false
end
return true
end)end
function g.catalog()return aT end
function g.def(u)return aT[u]end
function g.note(u)local x=e0[u];return x and d(x[1],x[2])or''end
function g.shiftRelief(aX)return aX and(aX.load or 1)>=2 and g.hasItem(3)and 4 or 0 end
function g.bagWeight()local G=0
g.tidy()for u,bm in pairs(g.bag)do
local h=aT[u]if h and not h[9]and u~=1 and u~=2 and u~=7 then G=G+h[4]*dV(u,bm)end
end
return G
end
function g.bagVolume()local H=0
g.tidy()for u,bm in pairs(g.bag)do
local h=aT[u]if h and not h[9]and u~=1 and u~=2 and u~=7 then H=H+h[5]*dV(u,bm)end
end
return H
end
function g.hasItem(u)local b=c.person
if u==1 then return(b and b.rations or 0)>0 end
if u==2 then return(b and b.meds or 0)>0 end
if u==7 then return b and b.tent==true end
return(g.bag[u]or 0)>0
end
function g.initTownState(i)local a=z.Cities()[i]local I={cid=i,dirty=false,stock={},locker={},cash=a and(80+a.class*90)or 100}for C,h in ipairs(aT)do
if c.year>=h[7]then
local br=(a and a.ghost)and 0 or(a and a.class==1 and h[8]>4 and h[8]~=7)and 0 or(3+(i+h[1])%6)I.stock[h[1]]=br
end
end
return I
end
function g.packTownState(I)local ds,dt={},{}for e,H in pairs(I.stock or{})do ds[#ds+1]=e..':'..H end
for e,H in pairs(I.locker or{})do if H>0 then dt[#dt+1]=e..':'..H end end
return(I.cash or 100)..'|'..table.concat(ds,',')..'|'..table.concat(dt,',')end
function g.unpackTownState(i,Y)local I=g.initTownState(i)local dZ,gf,gg=(Y or''):match('^(%d+)|([^|]*)|(.*)$')if not dZ then return I end
I.cash=tonumber(dZ)or 100;I.stock={};I.locker={}
for aQ in gf:gmatch('[^,]+')do local e,H=aQ:match('^(%d+):(%d+)$');if e then I.stock[tonumber(e)]=tonumber(H)end end
for aQ in gg:gmatch('[^,]+')do local e,H=aQ:match('^(%d+):(%d+)$');if e then I.locker[tonumber(e)]=tonumber(H)end end
return I
end
function g.localPrice(a,cd)
local ay=1.0
if a and a.now>0 then
for C,r in ipairs(a.items)do
if(r==9 and cd[8]==3)or(r==10 and cd[1]==2)or(r==26 and cd[1]==5)then
ay=0.8
end
end
end
if c.Events and c.Events.priceMult then ay=ay*c.Events.priceMult(a,cd[1])end
return v(1,w(cd[6]*ay))
end
function g.buy(i,_,dy)local b=c.person;local h=aT[_]local a=z.Cities()[i]if not b or not h or not a or a.ghost or c.year<h[7]then return false,d('�')end
local I=bK.swapActiveTown(i)if(I.stock[_]or 0)<=0 then return false,d('Т= pW@�')end
local aE=g.localPrice(a,h)if b.cash<aE then return false,d('�CQ�+')end
if h[9]and h[9]<=(b.bagType or 0)then return false,d('�A�h�CэZ.')end
if _==7 and b.tent and not dy then return false,d('�MQ�Rq�C�.')end
if not dy and not h[9]and not g.canWear(_)then
if t.curWeight(b)+h[4]>t.maxWeight(b)then return false,d('�N�z E�r(�*��T/�)')end
if t.curVolume(b)+h[5]>t.maxVolume(b)then return false,d('�CQ��Ay')end
end
return q.tx(function()b.cash=b.cash-aE
I.stock[_]=I.stock[_]-1
I.cash=I.cash+aE
I.dirty=true
if dy then
I.locker[_]=(I.locker[_]or 0)+1
elseif h[9]then
b.bagType=v(b.bagType or 0,h[9])elseif _==1 then b.rations=(b.rations or 0)+1
elseif _==2 then b.meds=(b.meds or 0)+1
elseif _==7 then b.tent=true
else g.bag[_]=(g.bag[_]or 0)+1 end
y.record(i,'item_'.._,'$'..aE,d(''),true)return true
end)end
function g.sell(i,_)local b=c.person;local h=aT[_];local a=z.Cities()[i]
if not b or not h or not a or a.ghost or not g.hasItem(_)then return false end
local I=bK.swapActiveTown(i)local dq=v(1,F(g.localPrice(a,h)*0.55))if(I.cash or 0)<dq then return false,d('� TC�B+K+')end
return q.tx(function()
if _==1 then b.rations=b.rations-1
elseif _==2 then b.meds=b.meds-1
elseif _==7 then b.tent=false
else
g.bag[_]=g.bag[_]-1
if g.bag[_]<=0 then g.bag[_]=nil end
end
b.cash=b.cash+dq
I.cash=I.cash-dq
I.stock[_]=(I.stock[_]or 0)+1
I.dirty=true
return true
end)end
function g.weeklyRoomRent(a)local en=l.monthlyRoomRent(a)if not en then return nil end
return v(4,w(en*7/30))end
function g.startLease(i,by)local b=c.person;local a=z.Cities()[i]if not b or not a or a.ghost then return false end
local bj=b.rentDebt or 0
if bj>0 and b.cash>=bj then q.tx(function()b.cash=b.cash-bj;b.rentDebt=0;c.lastMsg=d('���^[ A@� �e&')..c.dollars(bj);c.err=c.lastMsg;return true end)end
if(b.rentDebt or 0)>0 then return false,d('�YMALSC[ A@�&')..c.dollars(b.rentDebt)end
local cw=g.weeklyRoomRent(a)if not cw then return false end
local cU=by=='dorm'and v(3,w(cw*0.65))or by=='apt'and w(cw*1.65)or cw
local bN=by=='dorm'and 0 or cU
if b.cash<bN then return false,d('��e M A1 +.&')..c.dollars(bN)end
return q.tx(function()if g.lease then g.terminateLease()end
b.cash=b.cash-bN
g.lease={cid=i,kind=by or'room',weekly=cU,monthly=cU*4,startDay=c.elapsed or 0,unpaidExact=0.0,deposit=bN,nightsLived=0}b.housing='rent';b.homeCid=i
y.record(i,'rent','$'..cU..d('/'),d('�=� e'),true)return true
end)end
function g.accrueRentNight()local Q=g.lease
if not Q then return 0 end
local bd=Q.weekly or v(4,w((Q.monthly or 28)/4))Q.weekly=bd
Q.unpaidExact=(Q.unpaidExact or 0.0)+(bd/7.0)
Q.nightsLived=(Q.nightsLived or 0)+1
if Q.nightsLived%7==0 then
return g.settleAccruedRent()end
return 0
end
function g.settleAccruedRent()local Q=g.lease;local b=c.person
if not Q or not b then return 0 end
local b7=w(Q.unpaidExact-1e-9)if b7<=0 then return 0 end
Q.unpaidExact=v(0.0,Q.unpaidExact-b7)local a8=P(b.cash,b7)b.cash=b.cash-a8
local bW=b7-a8
if bW>0 then
local ea=P(Q.deposit or 0,bW)Q.deposit=(Q.deposit or 0)-ea
bW=bW-ea
if bW>0 then b.rentDebt=(b.rentDebt or 0)+bW end
end
return b7
end
function g.terminateLease()local Q=g.lease;local b=c.person
if not Q or not b then return 0 end
local d7=math.ceil((Q.unpaidExact or 0)-1e-6)local dk=(Q.deposit or 0)-d7
if dk>=0 then
b.cash=b.cash+dk
else
local bj=-dk
local bU=P(b.cash,bj)
b.cash=b.cash-bU
if bj>bU then b.rentDebt=(b.rentDebt or 0)+(bj-bU)end
end
g.lease=nil
g.syncHousing()c.dirty=true
return d7
end
function g.onHexEnter(f9)local f8=z.S(f9)if g.lease and f8~=g.lease.cid and not(c.Trip and c.Trip.cur)and not(c.Runs and c.Runs.cur)then
local fe=g.terminateLease()if bK then
bK.pushPagedEntry(c.logbook,'logPages','lg',c.stamp(0)..' · '..d('��  j�&eAp��FJ�K$')..fe)end
end
g.syncHousing()end
function g.syncHousing()
local b=c.person
if not b then return end
local i=z.S(c.hero)local aJ=i and g.ownedHome[i]if c.Trip and c.Trip.hotel(i)then b.housing,b.homeCid='hotel',0
elseif g.lease and g.lease.cid==i then b.housing,b.homeCid='rent',i
elseif aJ and not aJ.tenant then b.housing,b.homeCid='own',i
elseif i and i==b.home and not b.noKin then b.housing,b.homeCid='relatives',i
else b.housing,b.homeCid='none',0 end
end
function g.homePrice(a)local bd=g.weeklyRoomRent(a)if not bd then return nil end
local au=l.econState(a)return w(bd*144*(au.id=='boom'and 1.2 or au.id=='decline'and 0.7 or 1))
end
function g.buyHome(i)local b=c.person;local a=z.Cities()[i]if not b or not a or a.ghost or g.ownedHome[i]then return false end
local aE=g.homePrice(a)if not aE then return false,d('З�I�Ah���.')end
if b.cash<aE then return false,d('�  ')..c.dollars(aE)end
return q.tx(function()if g.lease and g.lease.cid==i then g.terminateLease()end
b.cash=b.cash-aE
local ci=l.monthlyRoomRent(a)or 40
g.ownedHome[i]={cond=8,upkeep=v(4,w(ci*0.18)),tenant=false,rentRate=ci}g.syncHousing()
c.log(d('�'),d('�    . '..z.title(a)..'  '..c.dollars(aE)..'.'))return true
end)end
function g.homeValue(i,j)j=j or g.ownedHome[i]local a=z.Cities()[i]
return j and F((g.homePrice(a)or 200)*(j.f or 1)*(0.3+0.05*j.cond))or 0
end
function g.repairCost(i,j)j=j or g.ownedHome[i];return v(4,F((g.homePrice(z.Cities()[i])or 300)*0.025*(j and j.f or 1)))end
g.flats={}function g.props(i)
local E={}if g.ownedHome[i]then E[1]=g.ownedHome[i]end
for C,j in ipairs(g.flats)do if j.cid==i then E[#E+1]=j end end
return E
end
function g.allProps()local E={}for i,j in pairs(g.ownedHome)do E[#E+1]={i,j}end
for C,j in ipairs(g.flats)do E[#E+1]={j.cid,j}end
return E
end
function g.addProp(i,j)if g.ownedHome[i]then j.cid=i;g.flats[#g.flats+1]=j else j.cid=nil;g.ownedHome[i]=j end
g.syncHousing()return j
end
function g.removeProp(i,j)if g.ownedHome[i]==j then
g.ownedHome[i]=nil
for e,B in ipairs(g.flats)do if B.cid==i then table.remove(g.flats,e);B.cid=nil;g.ownedHome[i]=B;break end end
else for e,B in ipairs(g.flats)do if B==j then table.remove(g.flats,e);break end end end
g.syncHousing()end
function g.moveInto(i,j)
local aS=g.ownedHome[i]if aS~=j then
for e,B in ipairs(g.flats)do if B==j then table.remove(g.flats,e);break end end
j.cid=nil;g.ownedHome[i]=j
if aS then aS.cid=i;g.flats[#g.flats+1]=aS end
end
j.tenant,j.mode=false,nil
if g.lease and g.lease.cid==i then g.terminateLease()end
g.syncHousing()end
function g.rentIncome(j,a,cG)cG=cG or j.mode
if cG=='rooms'or cG=='beds'then return c.Home.roomIncome(j,a)end
local b0=j.up or{}local e=(j.f or 1)*(0.5+0.06*j.cond)*(1+(b0.furn and 0.2 or 0)+(b0.pipes and 0.12 or 0)+(b0.power and 0.08 or 0)+(b0.stove and 0.05 or 0))
return v(1,F((g.weeklyRoomRent(a)or 6)*e+0.5))end
function g.week(b,aA)for C,R in ipairs(g.allProps())do
local i,j=R[1],R[2]local a=z.Cities()[i]b.cash=v(0,b.cash-v(1,w(j.upkeep/4)))if j.tenant and a and not a.ghost and j.cond>=3 then
local cb=g.rentIncome(j,a)b.cash=b.cash+cb
if aA then aA.earned=aA.earned+cb end
end
j.wear=(j.wear or 0)+(not j.tenant and 1 or(j.mode=='beds'or j.mode=='rooms')and(c.Home.count(j,'dorm')>0 and 4 or 3)or 2)if j.wear>=14 then
j.wear=0;j.cond=v(1,j.cond-1)
if j.cond==4 then c.log(d('�'),d('Ж@� �K���&')..(c.Market and c.Market.homeName(j)or d(''))..', '..z.title(a)..'.')end
if j.cond==2 and j.tenant then c.log(d('�'),d('Ж@�dъM&��][CP.'))end
end
end
local Q=g.lease
if Q and(b.rentDebt or 0)>0 then
if b.cash>0 then
local bU=P(b.cash,b.rentDebt);b.cash=b.cash-bU;b.rentDebt=b.rentDebt-bU
end
if b.rentDebt>=2*(Q.weekly or 8)then
g.terminateLease()c.log(d('Ж�'),d('�RP@BA[.'))
if aA then aA.stopReason=d('�RP@&[ A@� [C +�.')end
elseif aA and b.rentDebt>0 then
aA.stopReason=d('Х���[ A@�&')..c.dollars(b.rentDebt)
end
end
end
local function gx(I,u)local b,h=c.person,aT[u]if(u==7 and b.tent)then c.err=d('�MQ�Rq�C�.');return end
if not g.canWear(u)and(t.curWeight(b)+h[4]>t.maxWeight(b)or t.curVolume(b)+h[5]>t.maxVolume(b))then
c.err=d('�CL�V��.');return
end
q.tx(function()I.locker[u]=(I.locker[u]or 1)-1;I.dirty=true
if I.locker[u]<=0 then I.locker[u]=nil end
if u==1 then b.rations=(b.rations or 0)+1
elseif u==2 then b.meds=(b.meds or 0)+1
elseif u==7 then b.tent=true
else g.bag[u]=(g.bag[u]or 0)+1 end
end)end
local function fA()local i=z.S(c.hero);local a=z.city(c.hero);local b=c.person
if not i or not a then c.screen='place';return end
local I=bK.swapActiveTown(i)c.header(d('М'),d('Б ')..t.curWeight(b)..'/'..t.maxWeight(b)..d(' , ')..t.curVolume(b)..'/'..t.maxVolume(b)..d('   t TA�B$')..(I.cash or 0))
local br={}for C,h in ipairs(aT)do
if c.year>=h[7]and((I.stock[h[1]]or 0)>0 or g.hasItem(h[1]))then br[#br+1]=h end
end
if#br==0 then c.wrap(d('�[BD&Zo �Ah=�.'),120,444,26)end
local m,J=c.pager(630,#br,6)for e=m,J do
local h=br[e]local p=72+(e-m)*92
local bk=g.localPrice(a,h)local bm=I.stock[h[1]]or 0
local eb=g.hasItem(h[1])c.card(8,p,464,86)c.bold(16,p+5,d(h[2],h[3]),300,19)c.text(318,p+7,h[4]..d('  · ')..h[5]..d(' '),146,16,true)
c.text(16,p+27,g.note(h[1]),440,16)c.text(16,p+56,bm..d(' .')..(eb and d(' · ')or''),124,16)if eb and not h[9]then
c.btn(144,p+44,114,40,d('�G�$')..v(1,F(bk*0.55)),function()local bB,bA=g.sell(i,h[1]);c.err=not bB and(bA or d('� .'))or nil
end)end
if bm>0 then
c.btn(260,p+44,98,40,d('� '),function()local bB,bA=g.buy(i,h[1],true);c.err=bB and d('�eEBfJeE*J+OC(�Ж@��).')or bA
end)c.btn(360,p+44,110,40,d('� $')..bk,function()
local bB,bA=g.buy(i,h[1],false);c.err=not bB and bA or nil
end)end
end
c.bottom(c.go('place'))end
local function fz()local i=z.S(c.hero);local a=z.city(c.hero);local b=c.person
if not i or not a then c.screen='place';return end
g.syncHousing()
local b1=g.weeklyRoomRent(a)or 8
local I=bK.swapActiveTown(i)local C,gt,gs=c.Week.shelterInfo(b)c.header(d('Ж�'),d('�: ')..gt..'  ·  +'..gs..d('  '))local ch=g.props(i)
c.tabs({d('Г '),d('М� �')..(#ch>0 and' · '..#ch or''),d('Х')})local Q=g.lease
local aJ=g.ownedHome[i]local p=208
if c.filter==1 then
if(b.rentDebt or 0)>0 then
c.btn(8,p,464,54,d('��[ A@�&$')..b.rentDebt,function()
if b.cash<=0 then c.err=d('� .');return end
q.tx(function()local o=P(b.cash,b.rentDebt);b.cash=b.cash-o;b.rentDebt=b.rentDebt-o end)end)p=p+62
end
if Q and Q.cid==i then
local bd=Q.weekly or b1
c.card(8,p,464,62)c.bold(16,p+6,(Q.kind=='dorm'and d('��y��S')or Q.kind=='apt'and d('�ъ�Y~oJ')or d('�'))..' · $'..bd..d('/'),444,19)
c.text(16,p+34,d('�WeEuQC$')..math.ceil(Q.unpaidExact-1e-6)..d('  ·   $')..(Q.deposit or 0),444,17)p=p+70
c.btn(8,p,464,54,d('�ъ�(J�KE)'),function()c.confirm(d('�ъ?'),d('�=� pGV�FM p����K[.')..((aJ or i==b.home and not b.noKin)and''or d(' ���I�+�')),function()q.tx(g.terminateLease)end,d('�ъ'))
end)p=p+66
if aJ then c.wrap(d('�w� @��э��~���Q:R���М� @��.'),p,444,23)end
else
if aJ and not aJ.tenant then
c.card(8,p,464,62,function()c.estate=aJ;c.screen='estate'end)
c.bold(16,p+6,d('Ж  : ')..c.Market.homeName(aJ),420,19)c.text(16,p+34,d(' ')..aJ.cond..d('/10 tYSFZdJ�'),420,17)c.bold(446,p+18,'›',22,26)p=p+70
elseif b.housing=='relatives'then p=c.wrap(d('Ж�CrG�F�QUHМ��I[ Bf�U.'),p,444,23)+8
elseif aJ then p=c.wrap(d('�w� @� �UH�OSC[ L��C@B�O�IuCN� �М� @��.'),p,444,23)+8 end
local ge={{'dorm',d('��y��S'),v(3,w(b1*0.65)),0,'+60'},
{'room',d('�'),b1,b1,'+75'},{'apt',d('�'),w(b1*1.65),w(b1*1.65),d('+75, ')},}for C,V in ipairs(ge)do
c.card(8,p,464,62)c.bold(16,p+6,V[2]..' · $'..V[3]..d('/'),320,19)
c.text(16,p+34,d('XGDI')..V[5]..(V[4]>0 and d(' ·  $')..V[4]or d(' ·  ')),320,16)c.btn(350,p+6,116,50,d('�'),function()local bB,X=g.startLease(i,V[1]);c.err=not bB and X or nil
end)p=p+68
end
end
if g.homePrice(a)and q.screens.homes then c.btn(8,700,464,60,d('�S&odB��'),c.go('homes'))end
elseif c.filter==2 then
if#ch==0 then c.wrap(d('� эZ]jCRqO�EVH�SC@�:��]���@B���E�FA�BEWT.'),212,444,26)end
local m,J=c.pager(640,#ch,5)for e=m,J do
local j=ch[e]local co=208+(e-m)*84
c.card(8,co,464,78,function()c.estate=j;c.screen='estate'end)c.bold(18,co+8,c.Market.homeName(j),300,20)c.bold(322,co+8,d('. ')..j.cond..'/10',120,18,true)
c.text(18,co+42,j.tenant and j.cond>=3 and(((j.mode=='beds'or j.mode=='rooms')and d('   · +$')or d('  · +$'))..g.rentIncome(j,a)..d('/'))or j==aJ and b.housing=='own'and(d('  �')..(c.Home.roomIncome(j,a)>0 and d(' · � +$')..c.Home.roomIncome(j,a)or''))or c.Home.roomIncome(j,a)>0 and d('  · +$')..c.Home.roomIncome(j,a)or d('DVFZEJX'),420,18)
c.bold(446,co+26,'›',22,26)end
if g.homePrice(a)and q.screens.homes then c.btn(8,700,464,60,d('� ��'),c.go('homes'))end
else
c.bold(16,p,d('�AJ+OByэZ]j'),448,18)p=p+30
local bP={}for u,bm in pairs(I.locker or{})do if bm>0 then bP[#bP+1]=u end end
table.sort(bP)if#bP==0 then c.wrap(d('�DH�J��I�A��y�+.'),p,448,24)end
local m,J=c.pager(716,#bP,8)for e=m,J do
local u=bP[e];local h=aT[u]c.btn(8,p+(e-m)*58,464,52,d('З: ')..d(h[2],h[3])..' x'..I.locker[u],function()gx(I,u)end)
end
end
c.bottom(c.go('place'))end
function g.pack()local J={}for e,H in pairs(g.bag)do if H>0 then J[#J+1]=e..':'..H end end
local Q=g.lease
local f2=Q and table.concat({Q.cid,Q.kind,Q.weekly or 8,Q.startDay,string.format('%.4f',Q.unpaidExact or 0),Q.deposit or 0},':')or''
local dn={}for i,j in pairs(g.ownedHome)do
dn[#dn+1]=table.concat({i,j.cond,j.upkeep,j.tenant and 1 or 0,j.rentRate},':')end
return table.concat(J,',')..'|'..f2..'|'..table.concat(dn,',')end
function g.unpack(Y)g.bag,g.lease,g.ownedHome,g.flats={},nil,{},{}
g.on,g.off={},{}if not Y or Y==''then return end
local fg,dj,gd=Y:match('^([^|]*)|([^|]*)|(.*)$')for aQ in(fg or''):gmatch('[^,]+')do local e,H=aQ:match('^(%d+):(%d+)$');if e then g.bag[tonumber(e)]=tonumber(H)end end
if dj and dj~=''then
local i,fV,bd,du,gF,bN=dj:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if i then
local eL=tonumber(bd)g.lease={cid=tonumber(i),kind=fV,weekly=eL,monthly=eL*4,startDay=tonumber(du),unpaidExact=tonumber(gF),deposit=tonumber(bN)}
end
end
for aQ in(gd or''):gmatch('[^,]+')do
local i,fn,gG,gz,go=aQ:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if i then g.ownedHome[tonumber(i)]={cond=tonumber(fn),upkeep=tonumber(gG),tenant=gz=='1',rentRate=tonumber(go)}end
end
end
c.Items=g
q.reg('items_housing',{bagWeight=g.bagWeight,bagVolume=g.bagVolume,weeklyRoomRent=g.weeklyRoomRent,initTownState=g.initTownState,packTownState=g.packTownState,unpackTownState=g.unpackTownState,accrueRentNight=g.accrueRentNight,
settleAccruedRent=g.settleAccruedRent,terminateLease=g.terminateLease,onHexEnter=g.onHexEnter,pack=g.pack,unpack=g.unpack,week_end=g.week,extra=function()local cT={}for i,j in pairs(g.ownedHome)do cT[i]=j.wear or 0 end
return{on=g.on,off=next(g.off)and(function()local V={};for u in pairs(g.off)do V[#V+1]=u end;return V end)()or nil,fl=g.flats,wear=cT,nights=g.lease and g.lease.nightsLived or nil}end,setExtra=function(o)g.flats=o.fl or{}g.on,g.off=o.on or{},{};for C,u in ipairs(o.off or{})do g.off[u]=1 end
for i,G in pairs(o.wear or{})do if g.ownedHome[i]then g.ownedHome[i].wear=G end end
if g.lease then g.lease.nightsLived=o.nights or 0 end
end,deal_cards=function(dU)if g.lease then
local a=z.Cities()[g.lease.cid]dU[#dU+1]={
d('А (')..(a and z.title(a)or'?')..'): $'..(g.lease.weekly or 8)..d('/+ tY�eE$')..w(g.lease.unpaidExact),c.go('housing')}end
end,screens={shop=fA,housing=fz},})
end
