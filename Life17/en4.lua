local q=L17
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,a7,bk,ae=a.L,a.esc,a.unesc,a.roll
local l,P,Z,t=a.World,a.Civic,a.Know,a.Hero
local aZ={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local dk={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
{76,0,2100,1,{false,'Shipping company'},1,'water'},{77,0,2100,2,{false,'Shipping company'},1,'water'},{78,1830,2100,1,{false,'Survey party'},1,'ore'},{79,1830,2100,1,{false,'Survey party'},2,'ore'},
{80,1860,2100,3,{false,'Tour bureau'},2},{81,1840,2100,1,{false,'Railway'},1,'station'},{82,1850,2100,1,{false,'Vet station'},2,'farm'},{83,1880,2100,1,{false,'Trial farm'},2,'farm'},{84,0,2100,2,{false,'The Shelter Hotel'},1},{85,1907,2100,2,{false,'Taxi depot'},1},{86,1900,2100,2,{false,'Sports club'},1},{87,0,2100,3,{false,'Translation bureau'},2},
{88,0,2100,1,{false,'Cobbler\'s booth'},1},{89,0,2100,2,{false,'Tailor shop'},1},{90,0,1985,2,{false,'Printing house'},1},{91,1924,2100,2,{false,'Radio station'},2},{92,0,1990,1,{false,'Lighthouse'},1,'water'},{93,0,2100,2,{false,'Furniture workshop'},1},{94,0,2100,1,{false,'Pottery yard'},1},{95,1870,2100,2,{false,'Museum of antiquities'},2,'ore'},
{96,1860,2100,3,{false,'Brokerage'},2},{97,1925,2100,3,{false,'Brokerage'},2},{98,1840,2100,2,{false,'Bank'},2},{99,1870,2100,2,{false,'Insurance society'},2},{100,1890,2100,2,{false,'Estate bureau'},2},{101,1905,2100,3,{false,'Advertising bureau'},2},{102,1920,2100,3,{false,'Design studio'},2},{103,1930,2100,2,{false,'Business centre'},2},
{104,1900,2100,3,{false,'Audit chamber'},2},{105,1900,2100,3,{false,'Joint-stock company'},2},{106,0,2100,2,{false,'Central Restaurant'},1},{107,1985,2100,2,{false,'Coffee house'},1},{108,0,2100,2,{false,'Confectionery'},1},{109,1880,2100,3,{false,'Central Restaurant'},1},{110,1890,2100,2,{false,'Delivery service'},1},{111,1950,2100,2,{false,'Freight office'},2},
{112,1988,2100,2,{false,'Call centre'},2},{113,2008,2100,3,{false,'App studio'},2},{114,0,2100,2,{false,'Bar association'},2},{115,0,2100,2,{false,'Town court'},2},{116,0,2100,1,{false,'Garrison'},1},{117,0,2100,1,{false,'Garrison'},1},{118,0,2100,2,{false,'Garrison'},2},{119,0,2100,2,{false,'District staff'},2},{120,0,2100,3,{false,'District staff'},2},
{69,0,2100,1,{false,'Town plant'},2,'plant'},{70,0,2100,1,{false,'Town plant'},2,'plant'},{71,0,2100,2,{false,'Town plant'},2,'plant'},{25,1892,2100,2,{false,'Town electric grid'},1},{26,1892,2100,1,{false,'Town electric grid'},1},{27,1905,2100,2,{false,'Power station'},2},
{28,1880,2100,2,{false,'Waterworks'},1},{29,1880,2100,1,{false,'Waterworks'},1},{30,1890,2100,2,{false,'Waterworks'},1},{31,0,1938,1,{false,'Livery yard'},1},{32,1912,2100,1,{false,'Haulage depot'},1},{33,1914,2100,2,{false,'Bus depot'},1},{34,1912,2100,1,{false,'Garage'},1},
{35,1840,1975,1,{false,'Railway'},1,'station'},{36,1840,2100,1,{false,'Railway'},1,'station'},{37,0,2100,1,{false,'Bakery'},1},{38,0,2100,1,{false,'Canteen'},1},{39,0,2100,3,{false,'Central Restaurant'},1},
{40,0,2100,1,{false,'Building crew'},1},{41,0,2100,1,{false,'Building crew'},1},{42,0,2100,2,{false,'Building trust'},2},{43,1950,2100,3,{false,'Building trust'},1},{64,0,2100,3,{false,'Design office'},2},
{44,1920,2100,2,{false,'Workshops'},1},{45,1895,1985,2,{false,'Telephone exchange'},2},{46,1926,1990,1,{false,'Radio workshop'},2},{47,1956,2100,2,{false,'TV workshop'},2},{48,1908,2100,2,{false,'Cinema'},1},{49,1865,2100,2,{false,'Photo studio'},2},{50,0,2100,1,{false,'Barbershop'},1},{51,1800,2100,1,{false,'Post office'},1,10},
{52,1850,2100,2,{false,'Fire station'},1,11},{53,1850,2100,1,{false,'Police station'},2,4},{54,0,2100,1,{false,'Hospital'},1,3},{55,1860,2100,1,{false,'Hospital'},2,3},{56,0,2100,2,{false,'Pharmacy'},2},{57,1890,2100,2,{false,'Office'},2},{58,1965,2100,3,{false,'Computing centre'},2},{59,1992,2100,2,{false,'Network office'},2},{60,1925,2100,2,{false,'Airfield'},2,'air'},
{61,0,2100,1,{false,'Mine'},1,'ore'},{62,0,2100,1,{false,'Fishing crew'},1,'water'},{63,0,2100,1,{false,'Timber company'},1,'wood'},{65,0,2100,2,{false,'Library'},2},{66,0,2100,1,{false,'Warehouses'},1},{67,1870,2100,2,{false,'Police department'},2,4},{68,1900,2100,2,{false,'Military school'},2},
}local function e9(f,V)if not V then return true end
if V=='plant'then return(f.now or 0)>0 end
if type(V)=='number'then return f.services and f.services[V]and f.services[V].open>0 end
if V=='station'then return f.station end
if V=='air'then return f.air end
for y,m in ipairs(f.cells)do
if V=='ore'and l.oreAt(m)or V=='wood'and l.B(m)==1 or V=='farm'and(l.farmAt(m)or f.class==1)then return true end
for _=1,6 do
local E=l.near(m,_)if E and(V=='farm'and l.farmAt(E)or V=='ore'and l.oreAt(E)or V=='water'and l.W(E)~=nil or V=='wood'and l.B(E)==1 and l.W(E)==nil)then return true end
end
end
return false
end
local dj={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local k={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function k.role(W)return aZ[W]or aZ[1]end
function k.craftForCityPlant(f)return dj[f and f.items and f.items[1]or 1]or 3 end
function k.grade(C)return(C<=1 and C or 1+(C-1)*0.5)*0.85 end
function k.effectivePay(c,du,bo)local cr=t.craftWageBonusPct(c,bo)return B(du*(1.0+cr/100.0)),cr
end
function k.tierLabel(cg)if cg>=4 then return b(false,'Executive (4/4)')
elseif cg==3 then return b(false,'Senior (3/4)')elseif cg==2 then return b(false,'Specialist (2/4)')else return b(false,'Entry (1/4)')end
end
function k.listVacancies(d,ct,cY)local f=l.Cities()[d]
if not f or f.ghost then return{}end
local cq=P.meanWeeklyWage(f)if not cq then return{}end
local c=a.person
local ab=P.econState and P.econState(f)or{id='stable',mult=1.0,ratio=0.85}local eY=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(ab.mult or 1.0)
local dg=T((a.elapsed or 0)/7)local aC={}local dT=a.Items and p(3,B((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local d9=math.ceil((14+dT+(#f.cells>2 and 5 or 0))*1.1)local function L(c4,d6,dM,dQ,aO)
if ct and ct~=aO then return end
local K=aZ[c4]if K[3]>1 and a.Days and a.Days.shut(d)then return end
local bo=dM or K[10]local cZ=p(d9+(K[3]-1)*4,B(cq*k.grade(K[6])*eY))local fe,dr=k.effectivePay(c,cZ,bo)
aC[#aC+1]={cid=d,roleId=c4,craftId=bo,tier=K[3],cat=aO,title=dQ or b(K[4],K[5]),employer=d6,basePay=cZ,weeklyPay=fe,bonusPct=dr,reqEdu=K[7],load=K[8],thresh=K[9]}end
if f.class==1 or l.farmAt(f.cells[1])then L(1,b(false,'Local farm'),8,nil,1)end
if l.B(f.cells[1])==3 or f.class>=2 then
L(3,b(false,'Tannery & leather shop'),1,b(false,'Tanner & leatherworker'),1)end
if f.services and f.services[18]and f.services[18].open>0 then L(2,b(false,'Public works'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local y,da=P.shopProfile(f,1)L(4,da,9,nil,1)if f.class>=2 then L(6,da,9,nil,1)end
end
if f.now>0 then
local a4=k.craftForCityPlant(f)local aI=l.product(f,1)..' №1'L(3,aI,a4,t.craftName(a4)..b(false,' (apprentice)'),1)
L(5,aI,a4,t.craftName(a4),1)if f.now>=2 then L(7,aI,a4,nil,1)end
end
if f.class>=2 or f.now>0 then
L(10,b(false,'Trade office'),11,nil,2)L(20,b(false,'Town Gazette'),15,nil,2)end
if f.now>0 then
local aI=l.product(f,1)..' №1'
L(11,aI,11,nil,2)if f.now>=2 then L(8,aI,6,nil,2);L(9,aI,6,nil,2)end
if f.class>=3 then L(12,b(false,'City Bank'),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
L(13,b(false,'City Hospital'),12,nil,2)
L(14,b(false,'City Hospital'),12,nil,2)if f.class>=3 then L(15,b(false,'City Hospital'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
L(16,b(false,'Town School'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
L(17,b(false,'University'),13,nil,2)end
if f.class>=2 then
L(18,b(false,'Court chamber'),14,nil,2)if f.class>=3 then L(19,b(false,'Prosecutor office'),14,nil,2)end
end
L(21,b(false,'Town Hall'),16,nil,3)if f.class>=2 then
L(22,b(false,'Municipal office'),16,nil,3)L(23,b(false,'Mayor office'),16,nil,3)end
if f.class>=3 then
L(24,b(false,'City Magistrate'),16,nil,3)
end
local ew=T((a.elapsed or 0)/28)for C,aw in ipairs(dk)do
if a.year>=aw[2]and a.year<=aw[3]and f.class>=aw[4]and e9(f,aw[7])and(cY or ae(d*29+aw[1],ew+61,100)<=(f.class>=3 and 50 or 42))then
L(aw[1],b(aw[5][1],aw[5][2]),nil,nil,aw[6])end
end
if cY or ab.id=='boom'then return aC end
local w={}local eI=B((ab.ratio or 0.8)*100)for el,j in ipairs(aC)do
local ak=ae(d*43+j.roleId*7+el,dg+301,100)if ak<=eI then w[#w+1]=j end
end
if#w==0 and#aC>0 and(f.now or 0)>0 then
w[1]=aC[(dg%#aC)+1]
end
return w
end
function k.findRegionalLeads(aD,eO)local ao={}local aG,ba=l.xy(a.hero)for d,m in ipairs(l.Cities())do
if d~=aD and not m.ghost then
local ab=P.econState and P.econState(m)or{id='stable',tag=''}if ab.id~='decline'then
local al=k.listVacancies(d,eO,false)if#al==0 then al=k.listVacancies(d,nil,false)end
if#al>0 then
local bq={}for y,j in ipairs(al)do
if not a.person or(a.person.edu or 1)>=(j.reqEdu or 1)then bq[#bq+1]=j end
end
local b5=#bq>0 and bq or al
table.sort(b5,function(x,Q)return x.weeklyPay>Q.weeklyPay end)local s=b5[((d-1)%H(3,#b5))+1]local a5,a6=l.xy(m.cells[1])local cx=p(5,(math.abs(aG-a5)+math.abs(ba-a6))*5)local O=l.routeCost(m.cells[1])or(cx*3)local bw=(m.services and m.services[2]and m.services[2].open>0)and true or false
local e7=ab.id=='boom'and 220 or ab.id=='stable'and 120 or 40
ao[#ao+1]={cid=d,city=m,hex=m.cells[1],distKm=cx,econId=ab.id,econTag=ab.tag,count=#al,sample=s,hasUni=bw,score=e7+s.weeklyPay-T(O*0.8),}end
end
end
end
table.sort(ao,function(x,Q)return x.score>Q.score end)return ao
end
function k.findPromotion()local i=k.current;local c=a.person
if not i or not c or(i.weeksWorked or 0)<2 then return nil end
local dn=k.listVacancies(i.cid,nil,true)local s=nil
for y,j in ipairs(dn)do
if j.craftId==i.craftId and(k.role(j.roleId)[2]=='mil')==(k.role(i.roleId)[2]=='mil')and(j.tier or 1)>(i.tier or 1)and j.weeklyPay>i.weeklyPay then
local v=k.evaluate(c,j)if v and(not s or j.weeklyPay>s.weeklyPay)then s=j end
end
end
return s
end
function k.evaluate(c,r)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,b(false,'A mayor cannot hold another job.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,b(false,'You are in custody.')end
if(c.health or 90)<q.cfg.healthHeavyLock and r.load==3 then
return false,0,b(false,'Refused: health < 30 for heavy labor')end
if a.Maim then local cp=a.Maim.unfit(c,r.roleId,r.craftId,r.load);if cp then return false,0,b(false,'Refused: ')..cp..'.'end end
if(c.mil or 0)>=r.roleId and r.roleId>=116 then return true,99,b(false,'Welcome back to the ranks!')end
if(c.edu or 1)<r.reqEdu then
local eC=r.reqEdu==4 and b(false,'university degree (4/4) required')
or r.reqEdu==3 and b(false,'college diploma (3/4) required')or b(false,'school certificate (2/4) required')return false,0,b(false,'Refused: ')..eC
end
local V=r.tier==4 and 208 or r.tier==3 and r.reqEdu>=3 and 78 or r.tier==3 and 40 or 0
local c9=(c.weeksExp or 0)+p(0,t.age(c)-22)*26
if c9<V then
return false,0,b(false,'Refused: more weeks of work needed: ')..(V-c9)end
local dL=t.craftLevel(c,r.craftId or 3)local bZ=t.brainy(r.craftId)and((c.stats and c.stats[4]or 5)*2)or(r.load or 1)>=3 and(c.stats and c.stats[1]or 5)or(c.stats and c.stats[3]or 5)
local eZ=H(35,B(p(c.skills and c.skills.work or 5,dL)*0.5)+bZ)local cC=H(25,(c.weeksExp or 0)*3)local d1=H(15,((c.edu or 1)-1)*5)local bD=(c.hasRec and 15 or 0)if c.vet and c.vet.w==1 and(r.craftId==24 or r.craftId==16)then bD=bD+8 end
local dB=D((c.stats and c.stats[5]or 5)*2-4,0,16)+D(T(a.Odds.fame(r.cid)/10),-8,6)
local e6=ae(r.cid*31+r.roleId,(a.elapsed or 0)+500,8)-4
if t.trait(c,'record')and(r.craftId==14 or r.craftId==16 or r.craftId==24 and r.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,b(false,'Refused: no one with a record for three years.')
end
local b9=r.craftId==9 or t.brainy(r.craftId)local db=(b9 and a.Items and a.Items.hasItem(4))and 6 or 0
local at=a.Goods and H(4,a.Goods.bonus('job'))or 0
if b9 and(c.weeksExp or 0)<26 then
if t.trait(c,'scar')then at=at-5 end
if t.trait(c,'deaf')and not(a.Items and a.Items.hasItem(16))then at=at-6 end
if t.trait(c,'record')then at=at-8 end
elseif t.trait(c,'record')and(c.weeksExp or 0)<26 then at=at-4 end
local bF=eZ+cC+d1+bD+dB+e6+db+at
if r.thresh>0 and bF<r.thresh then
local ch=bD==0 and b(false,'A recommendation helps')or cC<12 and b(false,'Get more tenure')or b(false,'Get more skill')
if b9 and db==0 then ch=ch..b(false,' or a formal suit')end
return false,bF,b(false,'Refused: ')..bF..b(false,' points of ')..r.thresh..'. '..ch..'.'end
return true,bF,b(false,'Hired!')
end
function k.begin(c,d,eD)if a.noJob or k.current or a.rollHero(100)>eD then return false end
local s,aW
for y,r in ipairs(k.listVacancies(d,nil,true))do
if r.tier<=3 and k.evaluate(c,r)then
local E=t.craftLevel(c,r.craftId or 3)*2+(c.lastCraft==r.craftId and 30 or 0)+r.tier*4+a.rollHero(22)-(c.familyTier==3 and(c.edu or 1)>=2 and(r.load or 1)>=2 and 45 or 0)
if not aW or E>aW then s,aW=r,E end
end
end
if not s then return false end
local E=4+a.rollHero(D((t.age(c)-17)*12,6,180))k.current={cid=s.cid,roleId=s.roleId,craftId=s.craftId or 3,posTitle=s.title,tier=s.tier or 1,employer=s.employer,basePay=s.basePay or s.weeklyPay,
weeklyPay=s.weeklyPay,hireDay=(a.elapsed or 0)-E*7,shiftsDone=0,weeksWorked=E,load=s.load,leaveUntil=0,idle=0,raises=0}c.job,c.jobTitle=s.roleId,s.title..' · '..s.employer
if E>=26 then c.hasRec=true end
Z.record(d,'jobs',s.title..' $'..s.weeklyPay..b(false,'/wk'),s.employer,true)
a.log(b(false,'Job'),b(false,'Your post: ')..s.title..' ('..s.employer..', $'..s.weeklyPay..b(false,'/wk).'))return true
end
function k.apply(r)local c=a.person
local v,y,N=k.evaluate(c,r)if not v then return false,N end
return q.tx(function()local eX=k.current and k.current.lastShiftDay
if k.current then k.quit(k.current.cid==r.cid and k.current.employer==r.employer)end
k.current={lastShiftDay=eX,cid=r.cid,roleId=r.roleId,craftId=r.craftId or 3,
posTitle=r.title,tier=r.tier or 1,employer=r.employer,basePay=r.basePay or r.weeklyPay,weeklyPay=r.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=r.load,leaveUntil=0,idle=0,raises=0,}c.job=r.roleId
c.jobTitle=r.title..' · '..r.employer
Z.record(r.cid,'jobs',r.title..' $'..r.weeklyPay..b(false,'/wk'),r.employer,true)a.lastMsg=b(false,'Hired as: ')..r.title..' ($'..r.weeklyPay..b(false,'/wk)')if a.log then a.log(b(false,'Job'),b(false,'Hired as '..r.title))end
return true
end),N
end
function k.quit(eU)local i=k.current;local c=a.person
if not i or not c then return 0 end
if not eU and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local cz=B(i.weeklyPay*H(5,i.shiftsDone or 0)/5)c.cash=c.cash+cz
k.current=nil
c.job=nil;c.jobTitle=nil
k.pendingEvent=nil
a.dirty=true
return cz
end
function k.guardLeaveTown(J,cX)local i=k.current
local aP=J and l.S(J)or nil
if not i or aP==i.cid or(a.elapsed or 0)<(i.leaveUntil or 0)then
return cX()end
k.leaveCallback=cX
k.leaveDestName=l.shortPlace(J)a.err=nil
a.screen='job_leave'return false
end
local function dW()local i=k.current;local c=a.person
if not i or not k.leaveCallback then a.screen='map';return end
local d0=B(i.weeklyPay*H(5,i.shiftsDone or 0)/5)a.header(b(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(i.posTitle or b(false,'Employee'))..' ('..i.employer..')',444,19)a.wrap(b(false,
'You are employed in this town ($'..i.weeklyPay..'/wk). Choose how to handle your job before leaving for '..k.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,b(false,'Resign, collect earned pay (+$'..d0..') & depart'),function()
local bK=k.leaveCallback;k.leaveCallback=nil
a.screen='map'q.tx(function()k.quit()end)bK()end)local cs=(i.weeksWorked or 0)>=1 or(i.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,cs and b(false,'Take 7-day unpaid leave & depart')
or b(false,'Leave opens after one full week'),function()if not cs then a.err=b(false,'Work at least 1 week first');return end
local bK=k.leaveCallback;k.leaveCallback=nil
a.screen='map'q.tx(function()i.leaveUntil=(a.elapsed or 0)+7 end)bK()end)a.btn(8,384,464,64,b(false,'Stay in town (cancel trip)'),function()k.leaveCallback=nil;a.screen='place'end)end
function k.workShift(cf)
local i=k.current;local c=a.person
if not i or not c then return 0,false end
if i.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(i.leaveUntil or 0)and l.S(a.hero)~=i.cid then
return 0,nil
end
local f=l.Cities()[i.cid]if not f or f.ghost or l.S(a.hero)~=i.cid then
k.quit()return 0,b(false,'Dismissed for absence (left employer town)')end
i.lastShiftDay=a.elapsed
if((c.chronic or 0)>0 or t.trait(c,'lungs'))and i.load==3 and a.rollHero(100)<=10 then
c.illness=p(c.illness or 0,1)return 0,b(false,'Dust triggered a coughing fit — shift interrupted!')end
local bR=(i.load==1 and 3 or i.load==2 and 5 or 7)+(cf=='hard'and 2 or 0)local bG=bR*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(i)or 0)
if t.trait(c,'lame')and i.load>=2 then bG=bG+6 end
if c.energy-bG<q.cfg.energyStop then
return 0,b(false,'Exhausted — shift stopped for rest!')end
c.energy=p(0,c.energy-bG)c.stress=D((c.stress or 0)+(cf=='hard'and 12 or 6)+((i.tier or 1)>=3 and 2 or 0),0,100)
local ef=(c.stress or 0)>=q.cfg.burnoutStress and 0.5 or(cf=='mentor'and 1.5 or 1.0)local bn=i.craftId or 3
local e8=a.Items and((bn<=7 and a.Items.hasItem(5))or(bn==6 and a.Items.hasItem(6)))and 1 or 0
local aH=t.craftLevel(c,bn)local az=p(1,B(2*ef))+e8
if aH>=40 and a.rollHero(100)>(aH>=70 and 30 or 55)then az=0 end
t.gainCraft(c,bn,az)i.weeklyPay=k.effectivePay(c,i.basePay or i.weeklyPay,i.craftId or 3)i.shiftsDone=(i.shiftsDone or 0)+1
if(i.craftId==15 or i.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(i.cid,i.roleId==23 and 2 or 1)end
a.hour=H(22,(a.hour or 8)+8)local cQ=a.elapsed or 0
if a.weekday()==3 and not k.pendingEvent and(cQ-(k.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
k.lastEventDay=cQ
local br=p(5,B(i.weeklyPay*0.16))
local bv=p(2,B(br*0.5))local aS=(((k.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
k.lastEventIdx=aS
if aS==1 then
k.pendingEvent={title=b(false,'Urgent Order on Shift'),desc=b(false,
'A rush order arrived. Boss offers +$'..br..' for evening overtime, which conflicts with evening study.'),opts={{b(false,'Work late (+$'..br..', +7 stress)'),function()
q.tx(function()c.cash=c.cash+br;c.energy=p(0,c.energy-bR*2);a.hour=20
c.stress=D((c.stress or 0)+7,0,100);c.hasRec=true;k.pendingEvent=nil
end)end},{b(false,'Help 1h (+$'..bv..', keep evening)'),function()
q.tx(function()c.cash=c.cash+bv;c.energy=p(0,c.energy-bR)c.stress=D((c.stress or 0)+3,0,100);k.pendingEvent=nil
end)end},{b(false,'Decline & leave on time'),function()q.tx(function()k.pendingEvent=nil end)
end},}}elseif aS==2 then
k.pendingEvent={title=b(false,'Mentoring a Newcomer'),desc=b(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{b(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()q.tx(function()t.gainCraft(c,i.craftId or 3,4);c.hasRec=true
c.stress=D((c.stress or 0)+5,0,100);k.pendingEvent=nil
end)
end},{b(false,'Show basics (+2 skill)'),function()q.tx(function()t.gainCraft(c,i.craftId or 3,2);k.pendingEvent=nil end)end},{b(false,'Focus on own quota'),function()q.tx(function()k.pendingEvent=nil end)
end},}}elseif aS==3 then
local bS=p(4,B(i.weeklyPay*0.12))k.pendingEvent={title=b(false,'Batch Defect / Audit Glitch'),desc=b(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..bS..' shift fine.'),opts={{b(false,'Fix it yourself (-14 en, +3 skill, +$'..bv..')'),function()
q.tx(function()c.energy=p(0,c.energy-14);c.cash=c.cash+bv
t.gainCraft(c,i.craftId or 3,3);k.pendingEvent=nil
end)end},{b(false,'Report formally (+4 stress)'),function()q.tx(function()c.stress=D((c.stress or 0)+4,0,100);k.pendingEvent=nil end)
end},{b(false,'Hope nobody notices (risk -$'..bS..')'),function()q.tx(function()if a.rollHero(100)<=55 then c.cash=p(0,c.cash-bS)end
k.pendingEvent=nil
end)end},}}elseif aS>=5 then
local function ac(f)
return function()q.tx(function()c.cash=p(0,c.cash+(f.cash or 0));c.energy=D(c.energy+(f.en or 0),0,100)c.stress=D((c.stress or 0)+(f.st or 0),0,100);c.mood=D((c.mood or 60)+(f.mood or 0),0,100)c.health=D(c.health+(f.hp or 0),1,100)if f.skill then t.gainCraft(c,i.craftId or 3,f.skill)end
if f.rec then c.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(i.cid,f.fame)end
if f.trust then for y,m in ipairs(Z.contacts)do if m.cid==i.cid then m.trust=D((m.trust or 20)+f.trust,0,100)end end end
k.pendingEvent=nil
end)end
end
local ek=i.load>=2
local di={[5]={b(false,'Late wages'),b(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{b(false,'Go with them (+6 stress, +6 trust)'),ac{st=6,trust=6,cash=3}},
{b(false,'Settle your own quietly (+$4)'),ac{cash=4,trust=-3}},{b(false,'Wait in silence (+3 stress)'),ac{st=3}}},[6]={ek and b(false,'A coworker is hurt')or b(false,'A colleague is ill'),b(false,'The person next to you cannot work, but the shift must be finished.'),
{b(false,'Work for two (-16 en, recommendation)'),ac{en=-16,rec=true,trust=5}},{b(false,'Help and call a medic (-6 en, +4 trust)'),ac{en=-6,trust=4}},{b(false,'Do only your part (-4 trust)'),ac{trust=-4}}},
[7]={b(false,'Town inspection'),b(false,'An inspector asks how things are run here. The boss is watching you.'),{b(false,'Tell the truth (+6 fame, +8 stress)'),ac{fame=6,st=8}},
{b(false,'Stay vague (+2 stress)'),ac{st=2}},{b(false,'Praise the boss (+$5, -3 trust)'),ac{cash=5,trust=-3}}},[8]={b(false,'A staff party'),b(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{b(false,'Stay to the end (-$3, -10 en, -12 stress)'),ac{cash=-3,en=-10,st=-12,mood=8,trust=5}},{b(false,'Drop in for an hour (-$3, -5 stress)'),ac{cash=-3,st=-5,trust=2}},
{b(false,'Go home to sleep (+6 en)'),ac{en=6,trust=-1}}},[9]={b(false,'New equipment'),b(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{b(false,'Figure it out (-12 en, +5 skill)'),ac{en=-12,skill=5}},{b(false,'Learn together (-5 en, +2 skill)'),ac{en=-5,skill=2,trust=2}},{b(false,'Keep to the old way'),ac{}}},
}local aj=di[aS]k.pendingEvent={title=aj[1],desc=aj[2],opts={aj[3],aj[4],aj[5]}}else
k.pendingEvent={title=b(false,'Efficiency Idea at Work'),desc=b(false,
'You spotted a way to streamline work at '..i.employer..'. Drafting it raises your base pay!'),opts={{b(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()q.tx(function()c.energy=p(0,c.energy-12)
if(i.raises or 0)<3 then i.basePay=(i.basePay or i.weeklyPay)+3;i.raises=(i.raises or 0)+1 end
i.weeklyPay=k.effectivePay(c,i.basePay,i.craftId or 3)a.log(b(false,'Career'),b(false,'Pay raised to $'..i.weeklyPay..'/wk!'))
k.pendingEvent=nil
end)end},{b(false,'Share with coworkers (+trust)'),function()q.tx(function()c.mood=D((c.mood or 60)+8,0,100)for y,m in ipairs(Z.contacts)do if m.cid==i.cid then m.trust=D((m.trust or 20)+6,0,100)end end
k.pendingEvent=nil
end)end},{b(false,'Keep quiet (save energy)'),function()q.tx(function()k.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function k.closePayWeek(z)local i=k.current;local c=a.person
if not i or not c then return 0 end
local ey=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bP=i.shiftsDone or 0
local X=B(i.weeklyPay*H(6,bP)/5*ey)if X>0 and a.EduLaw and a.EduLaw.garnish then X=X-a.EduLaw.garnish(X)end
X=p(0,X-(i.owed or 0));i.owed=nil
c.cash=c.cash+X
i.shiftsDone=0
if bP==0 then
if(a.elapsed or 0)-(i.hireDay or 0)>=6 and(a.elapsed or 0)>(i.leaveUntil or 0)then
i.idle=(i.idle or 0)+1
if i.idle>=2 then
a.log(b(false,'Job'),b(false,'Dismissed for absence: '..i.employer..'.'))
if z then z.stopReason=b(false,'Dismissed: two weeks without a single shift.')end
k.quit()end
end
return X
end
i.idle=0
if bP<3 then return X end
i.weeksWorked=(i.weeksWorked or 0)+1
c.weeksExp=(c.weeksExp or 0)+1
if i.weeksWorked%4==0 then c.hasRec=true end
if c.stats then
local C=i.load==3 and 1 or i.load==2 and 2 or((i.craftId or 0)==16 or(i.craftId or 0)==15)and 5 or t.brainy(i.craftId)and 4 or 3
local bp=c.stats[C]or 5
a.Odds.xp(3);a.Odds.grow(C,bp<5 and 16 or bp<7 and 8 or 4)end
if i.weeksWorked==4 then
Z.addContact(b(false,'Supervisor ')..P.mayor({originId=i.cid+3}),i.employer,i.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(i,z)end
return X
end
local function dX()local d=l.S(a.hero);local f=l.city(a.hero);local c=a.person
if not d or not f then a.screen='place';return end
local ab=P.econState and P.econState(f)or{id='stable',tag=b(false,'Stable')}a.header(b(false,'Jobs'),l.title(f)..' · '..ab.tag)a.tabs({b(false,'Trades'),b(false,'Offices'),b(false,'Town Hall'),b(false,'Region')})
local aO=a.filter or 1
if aO==4 then
a.bold(16,208,b(false,'From the papers: who is hiring now'),448,18)local ao=k.findRegionalLeads(d,nil)if#ao==0 then
a.wrap(b(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local x,Q=a.pager(716,H(#ao,15),5)for R=x,Q do
local aa=ao[R];local h=236+(R-x)*95
local fa=aa.hasUni and b(false,' · Uni')or''a.card(8,h,464,88)a.bold(16,h+7,l.title(aa.city)..' ['..aa.econTag..'] · ~'..aa.distKm..b(false,' km')..fa,322,17)
a.text(16,h+34,aa.sample.title..' · $'..aa.sample.weeklyPay..b(false,'/wk'),322,16)a.text(16,h+58,aa.sample.employer..b(false,' · openings: ')..aa.count,322,16)a.btn(338,h+18,124,52,b(false,'Travel >'),function()a.sel=aa.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if k.current then
local i=k.current
local dK=t.craftLevel(c,i.craftId or 3)local dJ=t.craftWageBonusPct(c,i.craftId or 3)local bf=k.findPromotion()a.card(8,204,464,88)a.bold(16,208,(i.posTitle or c.jobTitle or b(false,'Job'))..' · '..k.tierLabel(i.tier or 1),320,16)
a.text(16,232,i.employer..' · $'..i.weeklyPay..' (+'..dJ..'%)',320,16)local bE,bV=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(i)and a.Hands.take
if bE then a.btn(8,296,bV and 228 or 464,46,a.Runs.cur and b(false,'Your run')or bE=='call'and b(false,'Calls')or b(false,'Runs'),a.go('run'))end
if bV then a.btn(bE and 244 or 8,296,bE and 228 or 464,46,a.Hands.ready()and b(false,'A hard task')or b(false,'A hard task: later'),bV)end
a.text(16,256,t.craftName(i.craftId)..': '..dK..'/100 · '..b(false,'Shifts ')..i.shiftsDone..'/5',320,15)
if bf then
a.btn(334,206,130,40,b(false,'Promotion'),function()a.confirm(b(false,'Take the promotion?'),bf.title..' · $'..bf.weeklyPay..b(false,'/wk. You earn $')..i.weeklyPay..'.',function()local v,F=k.apply(bf);a.err=not v and F or nil
end,b(false,'Accept'))end)end
a.btn(334,bf and 248 or 226,130,40,b(false,'Resign'),function()a.confirm(b(false,'Resign?'),i.employer..'. '..b(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
q.tx(function()k.quit()end)end,b(false,'Resign'))end)end
local al=k.listVacancies(d,aO)local cd=k.current and 350 or 204
local eL=T((712-cd)/80)local cE,er=a.pager(716,#al,eL)local eF=a.pageMax
local d2={'Грамота','Школа','Колледж','ВУЗ'}
local d3={'Basic','School','College','Univ.'}for C=cE,er do
local j=al[C]if j then
local h=cd+(C-cE)*80
a.card(8,h,464,74)local ds=(j.bonusPct or 0)>0 and(' (+'..j.bonusPct..'%)')or''local d5=(a.ru and d2 or d3)[j.reqEdu or 1]
a.bold(16,h+6,j.title..' · $'..j.weeklyPay..b(false,'/wk')..ds,322,17)local es=j.load==3 and b(false,'heavy')or j.load==2 and b(false,'on your feet')or b(false,'desk')a.text(16,h+29,j.employer..' · '..es,322,16)a.text(16,h+50,b(false,'needs: ')..d5..' · '..t.craftName(j.craftId),322,16)
a.btn(340,h+12,122,50,b(false,'Apply'),function()local v,N=k.apply(j)a.err=not v and N or nil
end)end
end
if eF>1 then
elseif#al<=1 then
local ah=cd+(#al*80)+8
if#al==0 then
a.wrap(b(false,
'No local openings in this category ('..ab.tag..'). Regional newspaper job ads nearby:'),ah,444,20)ah=ah+70
else
a.bold(16,ah,b(false,'Newspaper ads — booming neighbor towns:'),448,16)ah=ah+26
end
local ao=k.findRegionalLeads(d,aO)for R=1,H(2,#ao)do
local aa=ao[R]if ah+76<=712 then
a.card(8,ah,464,72)a.bold(16,ah+6,l.title(aa.city)..' ['..aa.econTag..'] · ~'..aa.distKm..b(false,' km'),320,16)a.text(16,ah+34,aa.sample.title..' · $'..aa.sample.weeklyPay..b(false,'/wk'),320,15)
a.btn(336,ah+11,126,50,b(false,'Go >'),function()a.sel=aa.hex;a.screen='trip'end)ah=ah+78
end
end
end
a.bottom(a.go('place'))end
function k.pack()local i=k.current
if not i then return''end
return table.concat({i.cid,i.roleId,a7(i.employer),i.weeklyPay,i.hireDay,i.shiftsDone,
i.weeksWorked,i.load,i.craftId or 3,i.basePay or i.weeklyPay,a7(i.posTitle or''),i.tier or 1,i.leaveUntil or 0},':')end
function k.unpack(ad)k.current=nil;k.pendingEvent=nil;k.leaveCallback=nil
if not ad or ad==''then return end
local c={}for u in(ad..':'):gmatch('([^:]*):')do c[#c+1]=u end
if#c>=8 and c[1]~=''then
local c1=tonumber(c[2])or 1
local K=aZ[c1]or aZ[1]local cW=(c[11]and c[11]~='')and bk(c[11])or b(K[4],K[5])k.current={cid=tonumber(c[1]),roleId=c1,employer=bk(c[3]),weeklyPay=tonumber(c[4]),hireDay=tonumber(c[5]),shiftsDone=tonumber(c[6]),
weeksWorked=tonumber(c[7]),load=tonumber(c[8]),craftId=tonumber(c[9])or K[10]or 3,basePay=tonumber(c[10])or tonumber(c[4]),posTitle=cW,tier=tonumber(c[12])or K[3]or 1,leaveUntil=tonumber(c[13])or 0,}if a.person then
a.person.job=k.current.roleId
a.person.jobTitle=cW..' · '..k.current.employer
end
end
end
a.Jobs=k
q.reg('jobs_career',{workShift=k.workShift,closePayWeek=k.closePayWeek,quit=k.quit,guardLeaveTown=k.guardLeaveTown,pack=k.pack,extra=function()local i=k.current or{}
return{ed=k.lastEventDay,ei=k.lastEventIdx,sd=i.lastShiftDay,idle=i.idle,raises=i.raises,ow=i.owed}end,setExtra=function(u)k.lastEventDay,k.lastEventIdx=u.ed or-30,u.ei or 0
if k.current then k.current.lastShiftDay,k.current.idle,k.current.raises=u.sd,u.idle or 0,u.raises or 0;k.current.owed=u.ow end
end,unpack=k.unpack,deal_cards=function(ai)if k.current then
ai[#ai+1]={(k.current.posTitle or b(false,'Job'))..': $'..k.current.weeklyPay..b(false,'/wk (')..k.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dX,job_leave=dW},
})
end
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,a7,bk,ae=a.L,a.esc,a.unesc,a.roll
local l,P,Z,t,a_=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function c2(aF)local s=0
for _=1,6 do
local bd=l.near(aF,_)local K=bd and l.road(aF,bd)if K then
local c_=type(K)=='number'and l.Roads()[K]or type(K)=='table'and K or nil
local cu=c_ and(tonumber(c_[3])or 1)or 1
if cu>s then s=cu end
end
end
return s
end
local function cb(bX,eW,J,ev)local ed,e4=a.hero,a.elapsed*24+(a.hour or 8)local v,z=a.Week.travel(bX,eW)if not v then return false end
a.hero,a.sel,a.center=J,J,J
if a.Items then a.Items.onHexEnter(J)end
n.syncHere()l.updateRoutes()local d=l.S(J)if d then Z.onArrive(d);if a_ then a_.swapActiveTown(d)end;a.screen='place'else a.screen='map'end
if z and z.stopReason then a.err=z.stopReason end
if a.Trip then a.Trip.met(bX)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(bX)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(ev,ed,J,e4)end
return true
end
n.ride=cb
local function em(aF)if l.W(aF)~=nil then return true end
for _=1,6 do
local bd=l.near(aF,_)if bd and l.W(bd)~=nil then return true end
end
return false
end
function n.syncHere()local ei=a.Items and a.Items.hasItem(8)or false
local cI=false
local cm=false
if n.activeVid>0 then
local j=n.getVehicle(n.activeVid)
if not j or j.hex~=a.hero then n.activeVid=0 end
end
for y,j in ipairs(n.vehicles)do
if j.hex==a.hero then
if n.activeVid==0 and j.cond>0 then n.activeVid=j.id end
if j.kind=='boat'and j.cond>0 then cI=true end
if j.id==n.activeVid and j.cond>0 then
if j.kind=='car'and(j.fuel or 0)>0 then cm=true end
end
end
end
a.boat=ei or cI
a.car=cm
end
function n.getVehicle(aY)for y,j in ipairs(n.vehicles)do if j.id==aY then return j end end
return nil
end
function n.vehiclesAt(aF)
local w={}for y,j in ipairs(n.vehicles)do if j.hex==aF then w[#w+1]=j end end
return w
end
function n.cargoBonus()local j=n.getVehicle(n.activeVid)if not j or j.hex~=a.hero or j.cond<=0 then return 0,0 end
if n.spec and j.m then local G=n.spec(j);return G[11],G[12]end
if j.kind=='car'then return 120,180 end
if j.kind=='cart'then return 60,90 end
if j.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(an,aX)local d=l.S(a.hero);local f=l.city(a.hero);local c=a.person
if not d or not f or f.ghost or not c then return false,b(false,'Unavailable')end
if an=='car'then
if not aX and a.year<1930 then return false,b(false,'Auto dealerships open in 1930')end
if aX and a.year<1922 then return false,b(false,'No used cars in this era yet')end
if not aX and f.class<2 then return false,b(false,'Need a larger town')end
end
local b6=an=='cart'and 38 or an=='boat'and 46 or(aX and 145 or 320)if c.cash<b6 then return false,b(false,'Need ')..a.dollars(b6)end
return q.tx(function()c.cash=c.cash-b6
local aY=1
for y,j in ipairs(n.vehicles)do aY=p(aY,j.id+1)end
n.vehicles[#n.vehicles+1]={id=aY,kind=an,hex=a.hero,cond=aX and 5 or 9,fuel=an=='car'and(aX and 8 or 20)or 0,}n.activeVid=aY
n.syncHere()return true
end)end
function n.refuelOrRepair(j)local c=a.person
if not j or not c then return false end
local aV=n.tank and n.tank(j)or 20
if j.kind=='car'and(j.fuel or 0)<aV then
if c.cash<5 then return false,b(false,'Need $5 for fuel')end
return q.tx(function()c.cash=c.cash-5;j.fuel=aV;n.syncHere();return true end)end
if j.cond<9 then
local cK=a.Items and a.Items.hasItem(9)local O=cK and 0 or n.fixCost and n.fixCost(j)or 14
if c.cash<O then return false,b(false,'Need parts or $')..O end
return q.tx(function()if cK then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-O end
j.cond=H(10,j.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(J)return a.Way.start('ride',J)end
n.roadClass,n.shore=c2,em
function n.listTickets(aD,ay)
local au,aB=l.Cities()[aD],l.Cities()[ay]if not au or not aB or au.ghost or aB.ghost or aD==ay then return{}end
local fh,fj=l.xy(au.cells[1]);local fi,fk=l.xy(aB.cells[1])local aq=p(1,math.abs(fh-fi)+math.abs(fj-fk))local w={}if au.roadNet and au.roadNet==aB.roadNet and aq<=45 then
local bg=ae(aD*13+ay,(a.elapsed or 0)+101,6)-1
local a9=p(2,B(aq*(a.year>=1955 and 0.45 or 0.75)))local b4=a9>10
local a8=p(3,B(aq*0.45))+(b4 and 4 or 0)w[#w+1]={mode='bus',tag=b4 and b(false,'With overnight')or b(false,'Cheaper'),
title=b(false,'Coach line'),fare=a8,hours=a9,overnight=b4,seats=bg,toCid=ay}end
if au.railNet and au.railNet==aB.railNet then
local ec=not au.station or not aB.station
if ec then
w[#w+1]={mode='freight',tag=b(false,'Freight spur'),
title=b(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=ay}else
local bg=ae(aD*19+ay,(a.elapsed or 0)+202,8)local a9=p(1,B(aq*(a.year>=1955 and 0.28 or 0.40)))local a8=p(5,B(aq*0.70))
w[#w+1]={mode='rail',tag=b(false,'Fastest overland'),title=b(false,'Passenger train'),fare=a8,hours=a9,overnight=a9>12,seats=bg,toCid=ay}end
end
if a.year>=1938 and au.class>=3 and aB.class>=3 and aq>=10 then
local bg=ae(aD*29+ay,(a.elapsed or 0)+303,5)-1
local a8=p(18,B(aq*1.65))w[#w+1]={mode='air',tag=b(false,'Fastest'),title=b(false,'Regional flight'),fare=a8,hours=p(1,B(aq*0.12)),overnight=false,seats=bg,toCid=ay
}end
return w
end
function n.buyTicket(I)local c=a.person
if not I or I.seats<=0 then return false,b(false,'Sold out for today')end
if c.cash<I.fare then return false,b(false,'Not enough cash for ticket')end
return q.tx(function()
c.cash=c.cash-I.fare
local dy=ae(I.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if I.mode=='air'and dy<=10 then
c.cash=c.cash+I.fare
a.Week.travel(1)return false,b(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local dS=l.Cities()[I.toCid]c.energy=p(0,c.energy-H(16,p(2,I.hours)))cb(I.hours,'ride',dS.cells[1],I.mode)return true
end)end
function n.checkHitchhike()
local c3=c2(a.hero)if c3<=0 and not l.city(a.hero)then
return false,b(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,b(false,'Nobody drives at night. Find a place to sleep.')end
local cO=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cO then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local c=a.person
local d8=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local eR=c3*10
local dC=((c.stats and c.stats[5]or 5)-5)*4
local dt=t.curVolume(c)>35 and-18 or 0
local bL=D(d8+eR+dC+dt,5,85)local K=ae(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local v=K<=bL
local J=nil
if v then
local aE,be=l.city(a.hero),{}for d,m in ipairs(l.Cities())do
if not m.ghost and d~=l.S(a.hero)and(not aE or aE.roadNet==m.roadNet)then
local aM=l.routeSteps(m.cells[1])if aM and aM>=2 and aM<=10 then be[#be+1]=m.cells[1]end
end
end
for y,ak in ipairs(be)do if ak==a.sel then J=ak end end
J=J or be[ae(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),p(1,#be))]if not J then v=false end
end
local N=v and(b(false,'Driver offered a lift to ')..l.shortPlace(J))
or b(false,'No one stopped this hour (wait 1h to try again).')n.hitchKey=cO
n.hitchRes={ok=v,msg=N,destHex=J}return v,N,J
end
local function cH(J,bu)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(J,bu)else bu()end
end
local function dY()local c=a.person;local d=l.S(a.hero);local f=l.city(a.hero)n.syncHere()a.header(b(false,'Travel'),l.shortPlace(a.hero))
a.tabs({b(false,'Tickets'),b(false,'Vehicles'),b(false,'Hitchhike')})if a.filter==1 then
local aP=l.S(a.sel)if not d then
a.wrap(b(false,'Ticket offices are only in settlements.'),216,444,26)elseif not aP or aP==d then
a.bold(16,210,b(false,'Where you can go from here:'),448,19)local aJ={}for W,m in ipairs(l.Cities())do
if W~=d and not m.ghost then
local s
for y,I in ipairs(n.listTickets(d,W))do if I.seats>=0 and(not s or I.fare<s.fare)then s=I end end
if s then aJ[#aJ+1]={m,s}end
end
end
table.sort(aJ,function(u,h)return u[2].fare<h[2].fare end)if#aJ==0 then a.wrap(b(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local x,Q=a.pager(716,#aJ,7)for C=x,Q do
local m,I=aJ[C][1],aJ[C][2]local h=242+(C-x)*67
a.card(8,h,464,62,function()a.sel=m.cells[1];a.page=1 end)a.bold(16,h+7,l.title(m),330,20)a.text(16,h+35,I.title..' · ~'..I.hours..b(false,' h')..' · '..l.title(l.Countries()[m.country]),340,16)
a.bold(366,h+18,b(false,'from $')..I.fare,96,20,true)end
else
a.bold(16,212,b(false,'To ')..l.title(l.Cities()[aP]),290,21)a.btn(320,206,152,42,b(false,'Other towns'),function()a.sel=a.hero end)local bz=n.listTickets(d,aP)
if#bz==0 then
a.wrap(b(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for R,I in ipairs(bz)do
local h=258+(R-1)*96
a.card(8,h,464,88)a.bold(16,h+8,I.title,316,20)if I.seats<0 then
a.text(16,h+42,b(false,'No passenger service'),316,18)else
a.text(16,h+36,'$'..I.fare..' · '..b(false,'takes ')..I.hours..b(false,' h')..(I.overnight and b(false,', overnight')or''),316,18)
a.text(16,h+60,I.seats>0 and(b(false,'seats left: ')..I.seats)or b(false,'sold out today'),316,17)if I.seats>0 then
a.btn(334,h+16,128,56,b(false,'Buy'),function()cH(l.Cities()[I.toCid].cells[1],function()local v,N=n.buyTicket(I)
if not v then a.err=N end
end)end)end
end
end
end
elseif a.filter==2 then
local aE=n.vehiclesAt(a.hero)local h=208
local x,Q=a.pager(716,#aE,2)for R=x,Q do
local j=aE[R]local aV=n.tank(j)a.card(8,h,464,162)a.bold(16,h+7,n.name(j)..(j.id==n.activeVid and b(false,' · in use')or''),448,20)
a.text(16,h+33,b(false,'condition ')..j.cond..'/10'..(j.kind=='car'and(b(false,' · fuel ')..j.fuel..'/'..aV)or'')..b(false,' · cargo +')..n.spec(j)[11]..b(false,' kg'),448,17)local u,ap=14,h+56
local function aU(eq,bu)a.btn(u,ap,148,46,eq,bu);u=u+152;if u>400 then u,ap=14,ap+52 end end
if j.kind=='car'and j.fuel<aV then aU(b(false,'Fuel $5'),function()n.activeVid=j.id;local v,F=n.refuelOrRepair(j);a.err=not v and F or nil end)end
if j.cond<9 then
if d then aU(b(false,'Garage $')..n.fixCost(j),function()a.Fix.service(j)end)end
if j.kind=='boat'or not d then if a.Items.hasItem(9)and(j.kind~='car'or j.fuel>=aV)then aU(b(false,'From parts'),function()local v,F=n.refuelOrRepair(j);a.err=not v and F or nil end)end end
if j.kind~='boat'then aU(b(false,'Yourself · 2 h'),function()a.Fix.garage(j)end)end
end
if j.id~=n.activeVid then aU(b(false,'Use it'),function()q.tx(function()n.activeVid=j.id;n.syncHere();l.updateRoutes()end)end)end
if d then
aU(b(false,'Sell $')..n.value(j),function()a.confirm(b(false,'Sell: ')..n.name(j)..'?',b(false,'You will get ')..a.dollars(n.value(j))..'.',function()a.Market.sellVehicle(j)end,b(false,'Sell'))
end)end
h=h+170
end
if#aE==0 then h=a.wrap(b(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if d and f and not f.ghost then
a.btn(8,574,464,62,b(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#n.vehicles>#aE then a.btn(8,644,464,62,b(false,'Where the rest is: my places'),a.go('spots'))end
else
local v,N,J=n.checkHitchhike()local h=a.wrap(N,216,444,26)if v and J then
a.btn(8,h+16,464,64,b(false,'Take the ride to ')..l.shortPlace(J),function()
cH(J,function()q.tx(function()t.gainCraft(c,8,0)cb(H(12,p(2,(l.routeSteps(J)or 3))),'ride',J,'lift')end)end)end)h=h+80
end
a.btn(8,h+16,464,64,b(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then c.energy=p(0,c.energy-3)end
end)end
a.bottom(a.go(d and'place'or'map'))end
function n.tripOptions(fl)n.syncHere()local j=n.getVehicle(n.activeVid)if j and j.hex==a.hero and j.cond>0 then
local b3=b(false,'Go by: ')..n.name(j)
a.btn(8,H(600,fl+8),464,62,b3,function()local c5=function()local v,F=n.driveTo(a.sel)if not v then a.err=F end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,c5)else c5()end
end)return true
end
end
function n.pack()
local ck={}for y,j in ipairs(n.vehicles)do
ck[#ck+1]=table.concat({j.id,j.kind,j.hex,j.cond,j.fuel or 0},':')end
return n.activeVid..'|'..table.concat(ck,',')..'|'end
function n.unpack(ad)n.vehicles,n.activeVid={},0
if not ad or ad==''then return end
local dq,fb=ad:match('^(%d+)|([^|]*)|(.*)$')n.activeVid=tonumber(dq)or 0
for bi in(fb or''):gmatch('[^,]+')do
local W,eo,aG,dG,ea=bi:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if W then
n.vehicles[#n.vehicles+1]={id=tonumber(W),kind=eo,hex=tonumber(aG),cond=tonumber(dG),fuel=tonumber(ea)}
end
end
n.syncHere()end
a.Transit=n
q.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dY,},})
end
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,ae=a.L,a.roll
local l,P,Z,t=a.World,a.Civic,a.Know,a.Hero
local e={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function e.getFame(d)return(d and e.fame[d])or 0 end
function e.addFame(d,am)if not d then return 0 end
if(am or 1)>1 and a.Odds and a.Odds.has('name')then am=B(am*1.5)end
e.fame[d]=D((e.fame[d]or 0)+(am or 1),-100,100)return e.fame[d]end
function e.ensureCityGov(d)local f=l.Cities()[d]if not f then return 10,150,55 end
if not e.cityTax[d]then e.cityTax[d]=10 end
local cR=e.old[d]
if cR then
local C=e.base(d)/D(B((f.pop or 2000)/110)+(f.now or 0)*48,120,1260)e.old[d]=nil;e.treasury[d]=B(cR*C)local F=a.Mayor
if F and e.mayorCid==d and F.debt>0 and not F.debtWk then F.debt=B(F.debt*C);F.debtWk=p(1,B(F.debt/28))end
end
if not e.treasury[d]then e.treasury[d]=B(e.base(d)*3)end
if not e.approval[d]then e.approval[d]=D(f.support or 56,35,75)end
return e.cityTax[d],e.treasury[d],e.approval[d]
end
function e.changeApproval(d,am)e.ensureCityGov(d)e.approval[d]=D((e.approval[d]or 55)+am,0,100)return e.approval[d]end
e.YEAR=312
function e.flow(d)local f=l.Cities()[d]local de=P.meanWeeklyWage(f)or 25
local dh=p(60,f.d and f.d.work or 0)local X=1.0*dh*de
local c7=1.0*(f.turnover or 0)/e.YEAR
return{wage=de,work=dh,pay=X,sales=c7,people=X*0.06,firms=H(c7*0.025,X*0.06),land=X*0.01}end
function e.base(d)local ag=e.flow(d);return p(400,B(ag.people+ag.firms+ag.land))end
function e.k(d)return p(6,160*(e.base(d)/80000)^0.85)end
function e.big(d,E)if E==0 then return 0 end
local j,G=math.abs(E)*e.k(d),1
while j/G>=100 do G=G*10 end
return B(j/G)*G*(E<0 and-1 or 1)end
function e.cityBudgetNumbers(d)
local f=l.Cities()[d]if not f or f.ghost then return 0,0,0 end
local as=e.ensureCityGov(d)local bJ=e.base(d)local dl=as>14 and p(0.55,1.0-(as-14)*0.06)or(as<8 and 1.10 or 1.0)local aT=B(bJ*(as/10.0)*dl)
local _=f.d or{care=5,clean=5,safe=5}local aK=B(bJ*0.74+(_.care+_.clean+_.safe)*(bJ*0.012))if a.Mayor then aK=a.Mayor.spending(d)end
local av=a.Town and a.Town.revenue(d)or 0
if av>0 then aT=aT+av else aK=aK-av end
return aT,aK,(aT-aK)end
function e.mayorSalary()if e.mayorCid<=0 then return 0 end
local f=l.Cities()[e.mayorCid]if not f or f.ghost then return 0 end
return p(40,B((P.meanWeeklyWage(f)or 25)*2.0))end
function e.pollSupport(d)
local c=a.person;local f=l.Cities()[d]if not c or not f then return 0,50 end
local bs=e.getFame(d)local d4=((c.edu or 1)-1)*5
local dD=(c.stats and c.stats[5]or 5)*2
local eg=T(t.craftLevel(c,16)*0.28)local eG=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or e.campPts or 0)
local bU=0
for y,m in ipairs(Z.contacts)do if m.cid==d and(m.trust or 0)>=50 then bU=bU+1 end end
local cM=D(B(bs*0.4+d4+dD+eg+H(5,bU)*3+eG),5,96)local cN=D(f.support or 52,42,74)
return B(cM*100/p(1,cM+cN)),cN
end
function e.giveSpeech(d)local c=a.person
if(a.elapsed or 0)==e.lastSpeechDay then
return false,b(false,'Already spoke today — try tomorrow!')
end
if c.energy<10 then return false,b(false,'Need 10 energy to speak')end
return q.tx(function()if not a.Week.spend(120)then return false,a.err end
e.lastSpeechDay=a.elapsed or 0
c.energy=p(0,c.energy-10)local az=4+T((c.stats and c.stats[5]or 5)*0.6)
t.gainCraft(c,16,2)local b2=e.addFame(d,az)e.lastActionMsg=b(false,'Spoke at square! Fame: ')..b2..'/100.'a.log(b(false,'Politics'),e.lastActionMsg)return true
end)end
function e.runCampaignAds(d)
local c=a.person;local f=l.Cities()[d]local O=18+(f and f.class or 1)*8
if c.cash<O then return false,b(false,'Campaign costs ')..a.dollars(O)end
if(a.elapsed or 0)-e.lastAdsDay<3 then return false,b(false,'Leaflets are still up — next batch in a couple of days.')end
return q.tx(function()e.lastAdsDay=a.elapsed or 0
c.cash=c.cash-O
local b2=e.addFame(d,12)t.gainCraft(c,16,3)e.lastActionMsg=b(false,'Published campaign ads! Fame: ')..b2..'/100.'
a.log(b(false,'Politics'),e.lastActionMsg)return true
end)end
function e.runForMayor(d,bH)local c=a.person;local f=l.Cities()[d]if not c or not f or f.ghost then return false end
if(c.edu or 1)<2 then return false,b(false,'Need school certificate (2/4)')end
if not bH and e.getFame(d)<25 then return false,b(false,'Need 25/100 town fame')end
if e.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if not bH and(a.elapsed or 0)-e.lastRunDay<182 then
return false,b(false,'Next election in ')..(182-(a.elapsed or 0)+e.lastRunDay)..b(false,' days')end
if not bH and c.cash<25 then return false,b(false,'Registration fee $25')end
return q.tx(function()if not bH then c.cash=c.cash-25 end
e.lastRunDay=a.elapsed or 0
local eV=e.pollSupport(d)local e3=ae(d*43,(a.elapsed or 0)+811,11)-6
local bt=D(eV+e3,8,94)if bt>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
e.ensureCityGov(d)
e.mayorCid=d
e.termWeeksLeft=52
e.approval[d]=D(bt+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b(false,'Mayor of ')..l.title(f)e.lastActionMsg=b(false,'ELECTED MAYOR ('..bt..'%)!')
a.log(b(false,'Election'),e.lastActionMsg)return true
else
e.addFame(d,5)e.lastActionMsg=b(false,'Got '..bt..'% (need 51%).')a.log(b(false,'Election'),e.lastActionMsg)
return false,e.lastActionMsg
end
end)end
function e.adjustTax(d,am)if e.mayorCid~=d then return false end
e.ensureCityGov(d)if e.lastDecree.tax==(a.elapsed or 0)then return false,b(false,'Taxes change at most once a day.')end
local cS=e.cityTax[d]local b1=D(cS+am,4,20)if b1==cS then return false end
return q.tx(function()e.cityTax[d]=b1
e.lastDecree.tax=a.elapsed or 0
local dp=am>0 and(-am*2)or(-am)e.changeApproval(d,dp)
e.lastActionMsg=b(false,'Local tax set to '..b1..'% (approval '..e.approval[d]..'%).')a.log(b(false,'Mayor'),e.lastActionMsg)return true
end)end
function e.mayorDecree(d,af)local f=l.Cities()[d]if e.mayorCid~=d or not f then return false end
local y,Y=e.ensureCityGov(d)local O=e.big(d,af=='care'and 220 or af=='edu'and 250 or 190)if Y<O then
return false,b(false,'City treasury lacks funds (need '..a.dollars(O)..', have '..a.dollars(Y)..')!')end
if(a.elapsed or 0)-(e.lastDecree[af]or-99)<14 then
return false,b(false,'Work is under way. Next order in two weeks.')end
return q.tx(function()e.treasury[d]=Y-O
e.lastDecree[af]=a.elapsed or 0
local x=e.acts[d]or{};e.acts[d]=x
local bp=x[af]and x[af][1]or 0
x[af]={H(4,bp+2),26}P.refresh()local _,b8=f.d,af=='care'and 5 or af=='clean'and 4 or af=='safe'and-2 or 6
e.changeApproval(d,b8)local fd=af=='care'and b(false,'Hospitals: care ').._.care..'/10'
or af=='clean'and b(false,'Water and streets: ').._.clean..'/10'or af=='safe'and b(false,'Patrols: safety ').._.safe..'/10'or b(false,'Schools and university funded')e.lastActionMsg=fd..' · -'..a.dollars(O)..b(false,' treasury · approval ')..(b8>0 and'+'or'')..b8..'%'
a.log(b(false,'Mayor'),e.lastActionMsg)return true
end)end
local function dE(f,_)local d=f.id or 0
if d==0 then for R,m in ipairs(l.Cities())do if m==f then d=R;break end end end
local x=e.acts[d]if not x then return end
for y,C in ipairs({'care','clean','safe'})do
if x[C]then _[C]=D((_[C]or 5)+x[C][1],0,10)end
end
if x.care and f.services[3]then f.services[3].open=p(1,f.services[3].open)end
if x.safe and f.services[4]then f.services[4].open=p(1,f.services[4].open)end
if x.edu then for G=1,2 do if f.services[G]then f.services[G].open=p(1,f.services[G].open)end end end
end
local function c0(c,z,N,e5)e.mayorCid=0;c.jobTitle=nil
e.lastActionMsg=N
a.log(e5,N)if z then z.stopReason=N end
end
local function e1(c,z)local a3=false
for d,x in pairs(e.acts)do
for C,j in pairs(x)do
j[2]=j[2]-1
if j[2]<=0 then x[C]=nil;a3=true end
end
if not next(x)then e.acts[d]=nil end
end
local d=e.mayorCid
local f=d>0 and l.Cities()[d]if d>0 and(not f or f.ghost)then e.mayorCid=0;d=0 end
if d<=0 then if a3 then P.refresh()end;return end
local as,Y,S=e.ensureCityGov(d)local y,y,bB=e.cityBudgetNumbers(d)Y=Y+bB
if as>=16 then S=S-5
elseif as>=13 then S=S-2
elseif as<=6 then S=S+2 end
if a.Mayor then
e.approval[d]=S
S=S+a.Mayor.week(c,d,z)if e.mayorCid~=d then return end
end
if Y<0 then
S=S-6
local x=e.acts[d]or{};e.acts[d]=x
x.clean={p(-4,(x.clean and x.clean[1]or 0)-1),12};a3=true
e.lastActionMsg=b(false,'Empty treasury ('..a.dollars(Y)..'): services go unpaid, cleanliness and approval drop.')
a.log(b(false,'Mayor'),e.lastActionMsg)else
local cB=a.rollHero(100)if cB<=8 then
local x=e.acts[d]or{};e.acts[d]=x
x.clean={p(-4,(x.clean and x.clean[1]or 0)-2),8};a3=true;S=S-4
e.lastActionMsg=b(false,'A sewer main burst: muddy streets, approval -4%.')
a.log(b(false,'Mayor'),e.lastActionMsg)elseif cB>=92 then
local cD=e.big(d,130);Y=Y+cD;S=S+3
e.lastActionMsg=b(false,'The fair brought the treasury ')..a.dollars(cD)..b(false,', approval +3%.')
end
end
if a3 then P.refresh()end
e.treasury[d],e.approval[d]=Y,D(B(S),0,100)if e.approval[d]<22 or Y<-e.base(d)then
e.treasury[d]=p(0,Y)c0(c,z,b(false,'The council voted no confidence: you are no longer mayor.'),b(false,'Impeached'))
return
end
local c6=e.mayorSalary()c.cash=c.cash+c6
if z then z.earned=(z.earned or 0)+c6 end
c.weeksExp=(c.weeksExp or 0)+1
e.termWeeksLeft=p(0,e.termWeeksLeft-1)if e.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(c,d)
elseif e.termWeeksLeft==0 then
e.lastRunDay=-999
c0(c,z,b(false,'Your term as mayor is over. You may run again.'),b(false,'Mayor'))end
end
local function cy()
local d=l.S(a.hero);local f=l.city(a.hero);local c=a.person
if not d or not f or f.ghost then a.screen=d and'place'or'map';return end
local b_=(e.mayorCid==d)local bx=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16)
if b_ and q.screens.mayor_office then a.screen='mayor_office';return end
local bs=e.getFame(d)local cV=e.pollSupport(d)a.header(b_ and b(false,'Mayor office')or b(false,'Town Hall'),l.title(f))local h=72
if b_ or bx then
local as,Y,S=e.ensureCityGov(d)local aT,aK,bB=e.cityBudgetNumbers(d)a.card(8,h,464,134)a.bold(16,h+8,b(false,'Treasury ')..a.dollars(Y)..b(false,' · weekly ')..(bB>=0 and'+'or'')..a.dollars(bB),444,20)
a.text(16,h+38,b(false,'taxes ')..a.dollars(aT)..b(false,' · spending ')..a.dollars(aK)..b(false,' · tax rate ')..as..'%',444,17)a.bar(h+64,b(false,'Approval'),S,100)a.text(16,h+104,b(false,'Care ')..f.d.care..b(false,' · Clean ')..f.d.clean..b(false,' · Safety ')..f.d.safe,444,17)
h=h+142
if e.lastActionMsg then h=a.wrap(e.lastActionMsg,h+2,444,22,3)+6 end
else
a.card(8,h,464,62)a.bold(16,h+8,b(false,'Mayor: ')..P.mayor(f),444,20)a.text(16,h+36,b(false,'Only staff and the mayor see the budget.'),444,16)
h=h+70
if e.lastActionMsg then h=a.wrap(e.lastActionMsg,h+2,444,22,3)+6 end
end
a.bar(h+4,bs<0 and b(false,'A bad name')or b(false,'Your fame'),math.abs(bs),100)a.bar(h+40,b(false,'Votes for you'),cV,100)
h=h+84
a.btn(8,h,464,58,b(false,'Speak in the square · 2 h, 10 energy'),function()local v,F=e.giveSpeech(d);a.err=not v and F or nil
end)a.btn(8,h+66,464,58,b(false,'Leaflets and press · $')..(18+f.class*8)..b(false,' · +12 fame'),function()
local v,F=e.runCampaignAds(d);a.err=not v and F or nil
end)local a2=a.Mayor and a.Mayor.camp
if a2 and a2.cid==d then
a.bold(16,h+136,b(false,'You are a candidate. Days to the vote: ')..p(0,a2.day-(a.elapsed or 0)),448,20)
a.text(16,h+164,b(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,h+132,464,58,b(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(d)),function()
a.confirm(b(false,'Run for mayor?'),b(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..cV..b(false,'%, you need 51%. If you win, you leave your job.'),function()
local v,F=a.Mayor.nominate(d);a.err=not v and F or nil
end,b(false,'Run'))end)end
if not bx then a.btn(8,h+198,228,52,b(false,'Vacancies'),function()a.open('jobs',3)end)end
a.btn(bx and 8 or 244,h+198,bx and 464 or 228,52,b(false,'Give to the town'),function()a.Purse.go('gift')end)
if not(a2 and a2.cid==d)then
local ap=h+256
a.bold(16,ap,b(false,'What a candidate needs'),448,18);ap=ap+25
for y,m in ipairs(a.Mayor.checks(d))do if ap<664 then a.text(16,ap,(m[2]and'+ 'or'- ')..m[1],448,17);ap=ap+22 end end
end
a.bottom(a.go('place'))
end
function e.pack()for d in pairs(e.old)do if l.Cities()[d]then e.ensureCityGov(d)end end
local bT,cj,ci,bI={},{},{},{}for d,j in pairs(e.fame)do if j~=0 then bT[#bT+1]=d..':'..j end end
for d,j in pairs(e.cityTax)do cj[#cj+1]=d..':'..j end
for d,j in pairs(e.treasury)do ci[#ci+1]=d..':'..j end
for d,j in pairs(e.approval)do bI[#bI+1]=d..':'..j end
return table.concat({e.mayorCid,e.termWeeksLeft,table.concat(bT,','),table.concat(cj,','),table.concat(ci,','),table.concat(bI,','),2
},'|')end
function e.unpack(ad)e.fame,e.cityTax,e.treasury,e.approval={},{},{},{}e.mayorCid,e.termWeeksLeft,e.lastActionMsg=0,0,nil
e.acts,e.lastDecree,e.old={},{},{}
e.lastSpeechDay,e.lastAdsDay,e.lastRunDay=-9,-9,-999
if not ad or ad==''then return end
local c={}for u in(ad..'|'):gmatch('([^|]*)|')do c[#c+1]=u end
e.mayorCid=tonumber(c[1])or 0
e.termWeeksLeft=tonumber(c[2])or 0
local function bA(e2,dZ)
for bi in(e2 or''):gmatch('[^,]+')do
local C,j=bi:match('^(%d+):([%-%d]+)$')if C then dZ[tonumber(C)]=tonumber(j)end
end
end
bA(c[3],e.fame);bA(c[4],e.cityTax)bA(c[5],e.treasury);bA(c[6],e.approval)if c[7]~='2'then e.old,e.treasury=e.treasury,{}end
end
a.Politics=e
q.reg('politics',{getFame=e.getFame,addFame=e.addFame,changeApproval=e.changeApproval,mayorSalary=e.mayorSalary,runForMayor=e.runForMayor,week_end=e1,city_mod=dE,extra=function()
return{sp=e.lastSpeechDay,ad=e.lastAdsDay,run=e.lastRunDay,acts=e.acts,dec=e.lastDecree}end,setExtra=function(u)e.lastSpeechDay,e.lastAdsDay,e.lastRunDay=u.sp or-9,u.ad or-9,u.run or-999
e.acts,e.lastDecree=u.acts or{},u.dec or{}
if next(e.acts)and#l.Cities()>0 then P.refresh()end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(ai)if e.mayorCid>0 then
local d=e.mayorCid
local f=l.Cities()[d]local y,Y,S=e.ensureCityGov(d)
ai[#ai+1]={b(false,'Mayor ')..(f and l.title(f)or'?')..': '..b(false,'treas ')..a.dollars(Y)..' · '..S..'%',a.go('politics')}end
end,screens={mayor=cy,politics=cy},})
end
do
local a=q.V
local T,H,p,B,D=q.math.fl,q.math.min,q.math.max,q.math.round,q.math.clamp
local b,a7,bk,ae=a.L,a.esc,a.unesc,a.roll
local l,P,Z,t,a_=a.World,a.Civic,a.Know,a.Hero,a.Store
local function ax(u)return T(u*100+0.5)/100 end
local g={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function g.countryLaw(bm)bm=bm or 1
local cc=(a.seed or 1)+bm*97
local dw=(cc%3)
local dR=(cc%4==0)local dI=D(4+(cc%6)+(a.year>=1970 and 1 or 0),2,10)return{country=bm,betRule=dw,debtArrest=dR,courtIndep=dI,}end
function g.localClinicState(d)local f=l.Cities()[d]if not f or f.ghost then return'none',b(false,'No clinic in settlement')end
local ep=Z.visited[d]or Z.get(d,'clinic')if not ep and l.S(a.hero)~=d and not a.debug then
return'unknown',b(false,'Not checked yet (ask locals or call)')end
local dc=f.services and f.services[3]
if not dc then return'none',b(false,'No hospital here')end
if dc.open<=0 then return'closed',b(false,'Local hospital is closed')end
local eP=(f.d.care<=2)and(ae(d*13,(a.elapsed or 0)+77,100)<=45)if eP then return'full',b(false,'Hospital open, but no beds today')end
return'open',b(false,'Admissions open (doctor on duty)')end
function g.findNearestClinics()local w={}local aG,ba=l.xy(a.hero)for d,m in ipairs(l.Cities())do
if not m.ghost and m.services and m.services[3]and m.services[3].open>0 then
local a5,a6=l.xy(m.cells[1])local aq=math.abs(aG-a5)+math.abs(ba-a6)local aM=l.routeSteps(m.cells[1])local O=l.routeCost(m.cells[1])w[#w+1]={cid=d,city=m,dist=aq,steps=aM,cost=O,hex=m.cells[1]}end
end
table.sort(w,function(x,Q)return(x.cost or 9999)<(Q.cost or 9999)end)
return w
end
function g.visitClinic(d)local c=a.person;local aL,N=g.localClinicState(d)if aL~='open'then return false,N end
local aQ=6+(c.illness or 0)*4
if c.cash<aQ then return false,b(false,'Visit costs ')..a.dollars(aQ)end
if g.visitDay==a.elapsed then return false,b(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return q.tx(function()g.visitDay=a.elapsed
c.cash=c.cash-aQ
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
t.heal(c,12)g.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=d,}Z.record(d,'clinic',b(false,'Visit $')..aQ,b(false,'clinic'),true)return true
end)end
function g.charityVisit(d)local c=a.person;local aL,N=g.localClinicState(d)if aL~='open'then return false,N end
if(a.elapsed or 0)-g.charityDay<7 then return false,b(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return q.tx(function()g.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
t.heal(c,5)g.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=d}
return true
end)end
function g.availableCourse(d,eb)local c=a.person;local f=l.Cities()[d]if not f or f.ghost then return nil end
local ar=eb or((c and c.edu or 1)+1)if ar>4 then return nil end
if ar==2 then
if(f.services and f.services[1]and f.services[1].open>0)or(f.class or 1)>=2 and not a.Works.lacks(d,1)then
return{targetEdu=2,name=b(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif ar==3 then
if(f.class or 1)>=2 then
return{targetEdu=3,name=b(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(f.services and f.services[10]and f.services[10].open>0)then
return{targetEdu=3,name=b(false,'Correspondence college'),classes=14,fee=46}end
elseif ar==4 then
if f.services and f.services[2]and f.services[2].open>0 then
return{targetEdu=4,name=b(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(f.power or 0)>=65 and(f.class or 1)>=2 then
return{targetEdu=4,name=b(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
function g.findNearestSchools(eu)local w={}local aG,ba=l.xy(a.hero)local dO=l.S(a.hero)for d,m in ipairs(l.Cities())do
if d~=dO and not m.ghost then
local A=g.availableCourse(d,eu)if A then
local a5,a6=l.xy(m.cells[1])
local cw=math.abs(aG-a5)+math.abs(ba-a6)local aM=l.routeSteps(m.cells[1])local O=l.routeCost(m.cells[1])local bw=(m.services and m.services[2]and m.services[2].open>0)and true or false
local ff=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(m))or 8
local ab=P and P.econState and P.econState(m)w[#w+1]={cid=d,city=m,hex=m.cells[1],distKm=p(5,cw*5),steps=aM,sortKey=(O or(cw*12))-(bw and 8 or 0),crs=A,hasUni=bw,wkRent=ff,econTag=ab and ab.tag or'',}end
end
end
table.sort(w,function(x,Q)return x.sortKey<Q.sortKey end)return w
end
function g.enroll(A,bh)local c=a.person
if not A or g.course then return false end
if bh then
if not(a.Jobs and a.Jobs.current)then return false,b(false,'Employer required')end
elseif c.cash<A.fee then
return false,b(false,'Tuition needed: ')..a.dollars(A.fee)end
return q.tx(function()if not bh then c.cash=c.cash-A.fee end
local bZ=p(0,(c.stats and c.stats[4]or 5)-5)local V=p(4,A.classes-bZ)
g.course={targetEdu=A.targetEdu,cid=l.S(a.hero)or 1,name=A.name,classesNeed=V,classesDone=0,missed=0,sponsored=bh and true or false,bondWeeks=bh and 8 or 0,fee=A.fee,}if bh then g.bond={weeks=8,fee=A.fee}end
return true
end)end
function g.onJobQuit()local Q,c=g.bond,a.person
if not Q or not c then return end
local d_=p(1,B(Q.fee*Q.weeks/8))local cT=H(c.cash,d_)c.cash=c.cash-cT;c.rentDebt=c.rentDebt or 0
g.bond=nil
if g.course then g.course.sponsored=false end
a.log(b(false,'Study'),b(false,'Tuition bond broken: paid back $'..cT..'.'))end
local function cG(A,z)local c=a.person
c.edu=p(c.edu or 1,A.targetEdu)if c.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if A.targetEdu>=4 then a.Odds.grow(6,100)end
end
g.course=nil
local N=b(false,'Graduated: ')..A.name..b(false,'. Intellect ')..c.stats[4]..'/10.'a.log(b(false,'Diploma'),N)if z then z.stopReason=N else a.err=N end
end
function g.accrueLoanDays(o,cv)if not o or o.principal<=0 or cv<=0 then return 0 end
local cn=ax(o.principal*o.rate*cv/365.0)o.accruedInt=ax((o.accruedInt or 0)+cn)return cn
end
function g.payLoan(o,aA)local c=a.person
if o then aA=H(aA,ax((o.principal or 0)+(o.accruedInt or 0)))end
if not o or not c or aA<=0 or c.cash<math.ceil(aA)then return false end
return q.tx(function()local dz=math.ceil(aA)c.cash=c.cash-dz
local cU=H(o.accruedInt or 0,aA)
o.accruedInt=ax((o.accruedInt or 0)-cU)local eH=ax(aA-cU)o.principal=p(0,ax(o.principal-eH))o.stage=0
o.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function g.creditLimit()local bb=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bb=bb+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for y,ag in ipairs(a.Biz and a.Biz.firms or{})do if not ag.illegal then bb=bb+p(0,ag.lastProfit or 0)end end
local U=T(bb*8/10)*10
for y,ag in ipairs(a.Biz and a.Biz.firms or{})do if not ag.illegal and ag.cond>0 then U=U+T(a.Biz.liquidationValue(ag)/20)*10 end end
for y,M in ipairs(g.loans)do if M.kind=='biz'then U=U-M.principal end end
U=p(0,T(U/10)*10)if a.person.traits and a.person.traits.record then U=T(U/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then U=p(1000,U)end
return U
end
function g.finance(O)
local av=math.ceil(O*0.4);local E=O-av
for y,M in ipairs(g.loans)do if M.kind=='biz'and M.principal>0 then return nil,b(false,'Pay off the earlier business loan first.')end end
if a.person.traits and a.person.traits.record then return nil,b(false,'With a record the bank gives no business loan.')end
return av,E,math.ceil(E*0.0075)end
function g.buyOnCredit(O,dx)local av,E,bl=g.finance(O)local c=a.person
if not av or c.cash<av then return false,bl end
c.cash=c.cash+E
local v,aj=dx()if not v then c.cash=c.cash-E;return false,aj end
local W=1
for C=#g.loans,1,-1 do if g.loans[C].principal<=0 then table.remove(g.loans,C)end end
for y,M in ipairs(g.loans)do W=p(W,M.id+1)end
g.loans[#g.loans+1]={id=W,country=l.C(a.hero),principal=E*1.0,rate=0.08,accruedInt=0.0,weeklyPay=bl,nextDueDay=(a.elapsed or 0)+21,stage=0,kind='biz'}
return true,aj
end
local function eM(o,z)local s,j
for E,ag in ipairs(a.Biz.firms)do local u=a.Biz.liquidationValue(ag);if not ag.illegal and u>(j or 0)then s,j=E,u end end
if not s then return end
local ez,c=a.Biz.firms[s].name,a.person
a.Biz.closeAndSellFirm(s)
g.payLoan(o,H(c.cash,o.principal+o.accruedInt))if z then z.stopReason=b(false,'The bank sold your business for the debt: ')..ez..'.'end
end
function g.garnish(X)local ce=0
for y,o in ipairs(g.loans)do
if o.principal>0 and(o.stage or 0)>=3 then
local u=H(T(X/4),math.ceil(o.principal+o.accruedInt))if u>0 then
local R=H(o.accruedInt,u)o.accruedInt=ax(o.accruedInt-R)o.principal=p(0,ax(o.principal-(u-R)))ce=ce+u
end
break
end
end
return ce
end
function g.takeLoan(b7,eQ,fc,an,ej)local c=a.person;local d=l.S(a.hero);local f=l.city(a.hero)if not c or not d or not f or f.ghost then return false,b(false,'Need a town bank')end
local cJ=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local eh=a.Items and next(a.Items.ownedHome)~=nil
for C=#g.loans,1,-1 do if g.loans[C].principal<=0 then table.remove(g.loans,C)end end
for y,M in ipairs(g.loans)do
if M.kind==(an or'general')then return false,b(false,'You already have such a loan. Pay it off first.')end
end
if an=='student'then
if not ej and not cJ then
return false,b(false,'Student loan requires guarantor (trust 60+) or income')
end
elseif not cJ and not eh then
return false,b(false,'Bank requires verified income or owned property')end
if an~='student'and an~='family'and b7>g.creditLimit()then
return false,b(false,'The bank offers at most ')..a.dollars(g.creditLimit())
end
return q.tx(function()local W=1
for y,M in ipairs(g.loans)do W=p(W,M.id+1)end
local o={id=W,country=f.country,principal=ax(b7),rate=eQ,accruedInt=0.0,weeklyPay=fc,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=an or'general',
}g.loans[#g.loans+1]=o
c.cash=c.cash+T(b7)return true,o
end)end
function g.arrestChance(bM,dv)local eT=bM and bM.d and bM.d.safe or 5
local G=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return D((dv or 18)+eT*6-G,5,95)end
function g.mercy(bc)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{T(a.Odds.fame(bc.cid)/5),{false,'your name'}},{bc.hasLawyer and 22 or 0,{false,'the lawyer'}},{bc.speech or 0,{false,'your speech'}},{a.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*H(4,a.Prison and a.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function g.commitTheft()local d=l.S(a.hero);local f=l.city(a.hero);local c=a.person
if not d or not f or f.ghost or not c then return false end
if c.energy<20 then return false,b(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return q.tx(function()c.energy=c.energy-10
local az=12+f.class*8
local bL=g.arrestChance(f,20)local K=a.rollHero(100)if K<=bL then
g.openCase(d,b(false,'Theft'),az*2,14,3)for y,m in ipairs(Z.contacts)do if m.cid==d then m.trust=p(0,m.trust-18)end end
return false,b(false,'Detained! Court hearing scheduled in 3 days.')else
c.cash=c.cash+az
c.stress=D((c.stress or 0)+8,0,100)return true,b(false,'Stolen $')..az
end
end)end
local cl={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
verdict={false,'Executed by sentence of the court'},work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function g.epitaph()local c=a.person
local m=cl[c.deathCause or'exhaustion']or cl.exhaustion
local bY=b(m[1],m[2])if a.ru and c.sex==2 then bY=bY:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return bY..', '..l.shortPlace(a.hero)..', '..t.age(c)..b(false,' y')
end
function g.lifeSummary()local c=a.person
local w={}local bW,s=0,nil
bW=a.Items and#a.Items.allProps()or 0
for y,m in ipairs(Z.contacts)do if not s or(m.trust or 0)>s.trust then s=m end end
w[#w+1]=b(false,'Lived in the game: ')..T((a.elapsed or 0)/365)..b(false,' y ')..((a.elapsed or 0)%365)..b(false,' d. Weeks worked: ')..(c.weeksExp or 0)..b(false,'.')
w[#w+1]=b(false,'Left behind: ')..a.dollars(c.cash)..(bW>0 and(b(false,', houses: ')..bW)or'')..((a.Biz and#a.Biz.firms>0)and(b(false,', firms: ')..#a.Biz.firms)or'')..'.'local aW,aH=0,0
for C,j in pairs(c.crafts or{})do if j>aH then aW,aH=C,j end end
if aH>0 then w[#w+1]=b(false,'Best craft: ')..t.craftName(aW)..' '..aH..'/100.'end
if s and s.trust>=30 then w[#w+1]=b(false,'Remembered by: ')..s.name..'.'end
if a.Past then
local a0={}for R=2,#a.Past.life do local aj=a.Past.life[R];if aj[4]then a0[#a0+1]=aj[2]..': '..aj[3]end end
for R=p(1,#a0-2),#a0 do w[#w+1]=a0[R]end
end
if a.Story and a.Story.epitaphLine then local G=a.Story.epitaphLine();if G then w[#w+1]=G end end
return w
end
function g.checkDeathBio()local c=a.person
if c and not c.alive and not g.bioSaved then
g.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;c.job=nil end
local fm=t.birthYear(c)..'–'..a.year
local cA=g.epitaph()local ee=table.concat(t.bioLines(c),'\n')..'\n'..table.concat(g.lifeSummary(),'\n')..'\n'..cA
if a_ then a_.saveCompletedBio(c.name,fm,cA,ee)end
a.dirty=true
a.screen='bio_end'end
end
local function eE(c,z)if g.recovery then
g.recovery.daysLeft=g.recovery.daysLeft-1
t.heal(c,3)if g.recovery.daysLeft<=0 then
c.illness=0
g.recovery=nil
end
end
local A=g.course
local df=a.weekday()if A and df>=2 and df<=4 and g.prisonDays<=0 then
if(a.hour or 16)<18 and c.energy>=14 and l.S(a.hero)==A.cid then
c.energy=p(0,c.energy-10)A.classesDone=A.classesDone+1
if A.classesDone>=A.classesNeed then cG(A,z)end
else
A.missed=(A.missed or 0)+1
end
end
local dP=l.C(a.hero)for y,o in ipairs(g.loans)do
if o.principal>0 then
g.accrueLoanDays(o,1)if(a.elapsed or 0)>=o.nextDueDay then
o.nextDueDay=(a.elapsed or 0)+7
if c.cash>=o.weeklyPay then
g.payLoan(o,H(o.principal+o.accruedInt,o.weeklyPay))
else
local aR=dP==o.country
o.stage=(o.stage or 0)+1
if o.stage>=4 and o.kind=='biz'then eM(o,z)elseif o.stage==1 and z then
z.stopReason=b(false,'Loan payment overdue: $')..o.weeklyPay..'.'elseif o.stage==3 and z then
z.stopReason=b(false,'The bank will take a quarter of your wages.')elseif o.stage==4 and z then
z.stopReason=b(false,'Court debt judgment issued')elseif o.stage>=5 and aR and o.kind~='family'and g.countryLaw(o.country).debtArrest and g.prisonDays==0 then
g.prisonDays=7;o.stage=2
if a.Prison then a.Prison.enter(7)end
if z then z.stopReason=b(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
if g.prisonDays>0 then a.Code.day(c,z);if not c.alive then return end
else g.hearing(c,z)end
if g.prisonDays>0 then
g.prisonDays=g.prisonDays-1
g.servedDays=(g.servedDays or 0)+1
c.stress=D((c.stress or 0)+2,0,100)if g.prisonDays==0 then
a.log(b(false,'Court'),b(false,'Sentence served, you are free.'))
if z then z.stopReason=b(false,'Sentence served, you are free.')end
end
end
g.checkDeathBio()end
local function dV()local c=a.person;local d=l.S(a.hero)a.header(b(false,'Getting treated'),b(false,'Health ')..c.health..'/100 · '..t.illName(c.illness)..(g.recovery and(b(false,' · recovering, ')..g.recovery.daysLeft..b(false,' d'))or''))
local h=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,h,464,56,b(false,'Take your medicine (have ')..c.meds..')',function()q.tx(function()c.meds=c.meds-1;c.illness=p(0,c.illness-1);t.heal(c,6)end)end)h=h+64
end
if d then
local aL,N=g.localClinicState(d)a.bold(16,h+4,l.title(l.Cities()[d])..': '..N,448,18)h=h+34
if aL=='open'then
local aQ=6+(c.illness or 0)*4
a.btn(8,h,228,60,b(false,'See a doctor · 2 h · $')..aQ,function()local v,F=g.visitClinic(d);a.err=v and b(false,'The doctor examined you and prescribed treatment.')or F
end)a.btn(244,h,228,60,b(false,'Free queue · 5 h'),function()local v,F=g.charityVisit(d);a.err=v and b(false,'You were seen for free. Recovery will be slower.')or F
end)h=h+70
end
end
a.line(14,h,466,h)a.bold(16,h+8,b(false,'Other hospitals nearby'),448,18)h=h+36
local bz=g.findNearestClinics()local E=0
for y,ak in ipairs(bz)do
if ak.cid~=d and E<4 and h+76<=684 then
E=E+1
local d7=ak.cost and t.stepEnergy(c,ak.cost)or 999
local bO=(c.illness or 0)>=2 or c.health<=35 or d7>c.energy
a.card(8,h,464,72)a.bold(16,h+8,l.title(ak.city),310,19)a.text(16,h+38,(ak.steps and(b(false,'on foot, steps: ')..ak.steps)or b(false,'by transport only'))..(bO and b(false,' · walking is risky')or''),316,17)
a.btn(334,h+10,130,52,bO and b(false,'Tickets')or b(false,'Route'),function()a.sel=ak.hex
if bO and d then a.open('transit',1)else a.screen='trip'end
end)h=h+80
end
end
if E==0 then a.text(16,h,b(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(d and'place'or'hero'))end
local function eJ(K)return string.format('%.1f%%',K*100)end
local function bQ(bC)local c=a.person;local d=l.S(a.hero);local f=l.city(a.hero)if d and f and f.ghost then d=nil end
a.header(bC==1 and b(false,'Study')or bC==2 and b(false,'Bank')or b(false,'Court and law'),d and l.title(f)or nil)
if bC==1 then
local eA=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,b(false,'Education: ')..eA[c.edu or 1]..' ('..(c.edu or 1)..b(false,' of 4) · intellect ')..(c.stats and c.stats[4]or 5),448,18)
local h=106
if g.course then
local m=g.course
local a1=l.Cities()[m.cid]local c8=(d==m.cid)a.bold(16,h,m.name..(a1 and(' · '..l.title(a1))or''),448,19)a.bar(h+30,b(false,'Lessons'),m.classesDone,m.classesNeed)h=a.wrap(c8 and b(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..m.missed..'.'
or b(false,'You left the study town: classes are missed. Missed: ')..m.missed..'.',h+72,444,24)+8
if c8 then
a.btn(8,h,464,58,b(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if g.lastSelfStudyDay==a.elapsed then a.err=b(false,'You have already studied today.');return end
if c.energy<24 then a.err=b(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
g.lastSelfStudyDay=a.elapsed or 0
c.energy=p(0,c.energy-16)m.classesDone=m.classesDone+1
if m.classesDone>=m.classesNeed then cG(m)end
end)elseif d and g.availableCourse(d,m.targetEdu)then
a.btn(8,h,464,58,b(false,'Transfer here · $12'),function()
if c.cash<12 then a.err=b(false,'You need $12.');return end
q.tx(function()c.cash=c.cash-12;m.cid=d end)end)elseif a1 then
a.btn(8,h,464,58,b(false,'Way back: ')..l.title(a1),function()a.sel=a1.cells[1];a.screen='trip'end)
end
a.btn(8,h+66,464,54,b(false,'Drop out'),function()a.confirm(b(false,'Drop out?'),b(false,'Finished lessons and the fee are lost.'),function()q.tx(function()g.course=nil end)end,b(false,'Drop out'))
end)if g.bond then a.wrap(b(false,'Your employer paid: work ')..g.bond.weeks..b(false,' more weeks or return part of the fee.'),h+134,444,24)end
elseif(c.edu or 1)>=4 then
h=a.wrap(b(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),h,444,26)+10
if d and f.services and f.services[2]and f.services[2].open>0 then
a.btn(8,h,464,60,b(false,'University seminar · $35, 3 h, 16 energy'),function()if g.lastSelfStudyDay==a.elapsed then a.err=b(false,'Enough science for today.');return end
if c.cash<35 or c.energy<20 then a.err=b(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
g.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
t.gainCraft(c,13,5);t.gainCraft(c,14,3)end)end
else
local ar=(c.edu or 1)+1
local A=d and g.availableCourse(d,ar)if A then
a.bold(16,h,A.name,448,20)h=a.wrap(b(false,'Lessons: ')..A.classes..b(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),h+30,444,24)+8
a.btn(8,h,464,60,b(false,'Enroll and pay · $')..A.fee,function()local v,F=g.enroll(A,false);a.err=not v and F or nil
end)h=h+68
if a.Jobs and a.Jobs.current then
a.btn(8,h,464,60,b(false,'Let the employer pay · 8 weeks bond'),function()
local v,F=g.enroll(A,true);a.err=not v and F or nil
end)h=h+68
end
elseif d then
h=a.wrap((ar==4 and b(false,'A university')or ar==3 and b(false,'A college')or b(false,'A school'))..b(false,' is not available here.'),h,444,26)+4
end
local aR=g.findNearestSchools(A and 4 or ar)if not(A and ar==4)and#aR>0 then
a.bold(16,h+6,A and b(false,'Where the university is:')or b(false,'Nearest towns that teach it:'),448,18)
h=h+34
for R=1,H(4,#aR)do
if h+72<=772 then
local G=aR[R]a.card(8,h,464,70)a.bold(16,h+8,l.title(G.city)..' · ~'..G.distKm..b(false,' km'),320,19)a.text(16,h+38,b(false,'fee $')..G.crs.fee..b(false,' · room $')..G.wkRent..b(false,'/wk · ')..G.econTag,320,17)
a.btn(340,h+9,124,52,b(false,'Route'),function()a.sel=G.hex;a.screen='trip'end)h=h+78
end
end
elseif not A and#aR==0 then
a.wrap(b(false,'Nobody teaches it nearby. Try later: schools open and close.'),h+8,444,24)
end
end
elseif bC==2 then
local h=74
local co=false
for y,o in ipairs(g.loans)do
if o.principal>0 and h<480 then
co=true
local bj=o.principal+o.accruedInt
a.card(8,h,464,112)a.bold(16,h+6,(o.kind=='family'and b(false,'Family debt')or o.kind=='student'and b(false,'Student loan')or o.kind=='biz'and b(false,'Business loan')or b(false,'Loan'))..' · '..(bj<10000 and string.format('$%.2f',bj)or a.dollars(math.ceil(bj))),444,20)
local e0=({[0]=b(false,'on time'),b(false,'overdue'),b(false,'second notice'),b(false,'wage garnishment'),b(false,'court order')})[H(4,o.stage or 0)]a.text(16,h+34,eJ(o.rate)..b(false,' a year · ')..a.money(o.weeklyPay)..b(false,'/wk · ')..e0,444,17)
a.btn(14,h+60,224,46,b(false,'Pay ')..a.money(p(25,o.weeklyPay*4)),function()if not g.payLoan(o,p(25,o.weeklyPay*4))then a.err=b(false,'Not enough money.')end
end)a.btn(242,h+60,224,46,b(false,'Pay off'),function()
if not g.payLoan(o,bj)then a.err=b(false,'You need ')..a.dollars(math.ceil(bj))end
end)h=h+120
end
end
if not co then a.text(16,h+4,b(false,'You have no loans.'),448,18);h=h+32 end
if d then
local U=g.creditLimit()h=a.wrap(U>0 and b(false,'The bank offers up to ')..a.dollars(U)..b(false,' at 10.4% a year.')
or b(false,'Without a job, business or house only a student loan is possible.'),h+4,444,24)+8
local u=8
local function ca(E)local G=10;while E/G>=100 do G=G*10 end;return T(E/G)*G end
for y,aN in ipairs(U>4000 and{ca(U/4),ca(U/2),ca(U)}or{100,400,1000})do
if aN<=U then
a.btn(u,h,149,60,a.money(aN),function()local bl=math.ceil(aN*(aN>4000 and 0.01 or 0.025))a.confirm(b(false,'Take a loan of ')..a.dollars(aN)..'?',b(false,'Payment ')..a.dollars(bl)..b(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local v,F=g.takeLoan(aN,0.104,bl,'general',false);a.err=not v and F or nil
end,b(false,'Take it'))end)u=u+157
end
end
if u>8 then h=h+70 end
a.btn(8,h,464,60,b(false,'Student loan $120 · 7.5% · $8 a week'),function()
local cF=false
for y,m in ipairs(Z.contacts)do if(m.trust or 0)>=60 then cF=true end end
local v,F=g.takeLoan(120,0.075,8,'student',cF);a.err=not v and F or nil
end)else
a.text(16,h+8,b(false,'Banks are only in towns.'),448,18)end
else
local by=g.countryLaw(l.C(a.hero))local h=76
a.btn(284,68,188,44,b(false,'The code'),a.go('law_code'))a.bold(16,h,l.title(l.Countries()[l.C(a.hero)]or{})or'',260,20)h=a.wrap((by.betRule==0 and b(false,'Betting is allowed. ')or by.betRule==1 and b(false,'Betting needs a licence. ')or b(false,'Betting is banned. '))
..(by.debtArrest and b(false,'Debtors may be jailed for a week. ')or b(false,'No jail for debts. '))..(by.courtIndep>=7 and b(false,'Courts are independent and a lawyer often helps.')or b(false,'Courts are not independent; a lawyer helps little.')),h+38,444,24)+10
if g.legalCase then
local bc=g.legalCase
h=a.Code.card(bc,h)end
if d then
a.btn(8,h,464,60,b(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(d and'place'or'deals'))end
local function dU()local c=a.person
if not c then a.screen='start';return end
a.header(b(false,'A life has ended'))a.bold(16,92,c.name,448,30)a.text(16,134,t.birthYear(c)..'–'..a.year,448,22)local h=a.wrap((g.epitaph()..'.'):gsub('%.%.$','.')..(c.deathNote and' '..c.deathNote or''),172,444,26)+8
a.line(14,h,466,h);h=h+10
for y,G in ipairs(g.lifeSummary())do h=a.wrap(G,h,444,26)+8 end
local cP=t.bioLines(c)local cL=a.Family and#a.Family.heirs()or 0
for R=1,#cP do if h<(cL>0 and 420 or 500)then h=a.wrap(cP[R],h,444,22,2)+6 end end
if cL>0 then a.btn(8,496,464,64,b(false,'Go on as your child'),a.go('heir'))end
a.btn(8,568,464,64,b(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,b(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,b(false,'Main screen'),function()a.inGame=false;a.screen='start'end)
end
function g.pack()local m=g.course
local dN=m and table.concat({m.targetEdu,m.cid,a7(m.name),m.classesNeed,m.classesDone,m.missed,m.sponsored and 1 or 0},':')or''local b0={}for y,M in ipairs(g.loans)do
b0[#b0+1]=table.concat({M.id,M.country,string.format('%.2f',M.principal),string.format('%.4f',M.rate),string.format('%.2f',M.accruedInt),M.weeklyPay,M.nextDueDay,M.stage,M.kind},':')
end
return g.prisonDays..'|'..dN..'|'..table.concat(b0,',')end
function g.unpack(ad)g.course,g.loans,g.legalCase,g.recovery,g.prisonDays,g.bioSaved=nil,{},nil,nil,0,false
g.bond,g.charityDay,g.lastSelfStudyDay,g.visitDay,g.servedDays=nil,-99,-1,nil,0
if not ad or ad==''then return end
local eK,bN,et=ad:match('^(%d+)|([^|]*)|(.*)$')g.prisonDays=tonumber(eK)or 0
if bN and bN~=''then
local dd,d,b3,dF,dA,ex,e_=bN:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if dd then
g.course={targetEdu=tonumber(dd),cid=tonumber(d),name=bk(b3),classesNeed=tonumber(dF),classesDone=tonumber(dA),missed=tonumber(ex),sponsored=e_=='1'}
end
end
for bi in(et or''):gmatch('[^,]+')do
local W,dH,eN,eS,dm,fg,eB,aL,en=bi:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if W then
g.loans[#g.loans+1]={id=tonumber(W),country=tonumber(dH),principal=tonumber(eN),rate=tonumber(eS),
accruedInt=tonumber(dm),weeklyPay=tonumber(fg),nextDueDay=tonumber(eB),stage=tonumber(aL),kind=en}end
end
end
a.EduLaw=g
q.reg('edu_law',{countryLaw=g.countryLaw,arrestChance=g.arrestChance,accrueLoanDays=g.accrueLoanDays,payLoan=g.payLoan,
checkDeathBio=g.checkDeathBio,day_step=eE,week_end=function()local Q=g.bond
if Q and a.Jobs and a.Jobs.current then
Q.weeks=Q.weeks-1
if Q.weeks<=0 then g.bond=nil end
end
end,extra=function()local m=g.course
return{lc=g.legalCase,rec=g.recovery,bond=g.bond,ch=g.charityDay,st=g.lastSelfStudyDay,
v=g.visitDay,sd=g.servedDays,bio=g.bioSaved,fee=m and m.fee}end,setExtra=function(u)g.legalCase,g.recovery,g.bond=u.lc,u.rec,u.bond
g.charityDay,g.lastSelfStudyDay,g.visitDay,g.servedDays=u.ch or-99,u.st or-1,u.v,u.sd or 0
g.bioSaved=u.bio or false
if g.course then g.course.fee=u.fee or 40 end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(ai)for y,M in ipairs(g.loans)do
if M.principal>0 then
ai[#ai+1]={b(false,'Loan: ')..a.dollars(math.ceil(M.principal+M.accruedInt)),function()a.open('bank',1)end}
break
end
end
if g.course then
ai[#ai+1]={b(false,'Course: ')..g.course.classesDone..'/'..g.course.classesNeed,function()a.open('edu_law',1)end}end
if g.legalCase then
ai[#ai+1]={b(false,'Court in ')..p(0,g.legalCase.dueDay-(a.elapsed or 0))..b(false,' d: ')..g.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=dV,edu_law=function()bQ(1)end,bank=function()bQ(2)end,law=function()bQ(3)end,bio_end=dU,},})
end
