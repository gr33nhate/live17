local o=L17
do
local a=o.V
local Q,B,q,E,D=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,a9,bl,ac=a.L,a.esc,a.unesc,a.roll
local k,N,X,t=a.World,a.Civic,a.Know,a.Hero
local a_={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
}local function e6(e,S)if not S then return true end
if S=='plant'then return(e.now or 0)>0 end
if type(S)=='number'then return e.services and e.services[S]and e.services[S].open>0 end
if S=='station'then return e.station end
if S=='air'then return e.air end
for C,m in ipairs(e.cells)do
if S=='ore'and k.oreAt(m)or S=='wood'and k.B(m)==1 or S=='farm'and(k.farmAt(m)or e.class==1)then return true end
for Y=1,6 do
local U=k.near(m,Y)if U and(S=='farm'and k.farmAt(U)or S=='ore'and k.oreAt(U)or S=='water'and k.W(U)~=nil or S=='wood'and k.B(U)==1 and k.W(U)==nil)then return true end
end
end
return false
end
local dj={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local j={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function j.role(ad)return a_[ad]or a_[1]end
function j.craftForCityPlant(e)return dj[e and e.items and e.items[1]or 1]or 3 end
function j.grade(G)return(G<=1 and G or 1+(G-1)*0.5)*0.85 end
function j.effectivePay(c,du,bp)local ct=t.craftWageBonusPct(c,bp)return E(du*(1.0+ct/100.0)),ct
end
function j.tierLabel(ch)if ch>=4 then return b(false,'Executive (4/4)')
elseif ch==3 then return b(false,'Senior (3/4)')elseif ch==2 then return b(false,'Specialist (2/4)')else return b(false,'Entry (1/4)')end
end
function j.listVacancies(d,cv,c_)local e=k.Cities()[d]
if not e or e.ghost then return{}end
local cs=N.meanWeeklyWage(e)if not cs then return{}end
local c=a.person
local _=N.econState and N.econState(e)or{id='stable',mult=1.0,ratio=0.85}local eV=((e.d and e.d.jobs>e.d.work)and 1.08 or 1.0)*(_.mult or 1.0)
local dg=Q((a.elapsed or 0)/7)local aC={}local dR=a.Items and q(3,E((a.Items.weeklyRoomRent(e)or 6)*0.65))or 5
local d7=math.ceil((14+dR+(#e.cells>2 and 5 or 0))*1.1)local function J(c6,d4,dL,dO,aN)
if cv and cv~=aN then return end
local I=a_[c6]if I[3]>1 and a.Days and a.Days.shut(d)then return end
local bp=dL or I[10]local c0=q(d7+(I[3]-1)*4,E(cs*j.grade(I[6])*eV))local fb,dr=j.effectivePay(c,c0,bp)
aC[#aC+1]={cid=d,roleId=c6,craftId=bp,tier=I[3],cat=aN,title=dO or b(I[4],I[5]),employer=d4,basePay=c0,weeklyPay=fb,bonusPct=dr,reqEdu=I[7],load=I[8],thresh=I[9]}end
if e.class==1 or k.farmAt(e.cells[1])then J(1,b(false,'Local farm'),8,nil,1)end
if k.B(e.cells[1])==3 or e.class>=2 then
J(3,b(false,'Tannery & leather shop'),1,b(false,'Tanner & leatherworker'),1)end
if e.services and e.services[18]and e.services[18].open>0 then J(2,b(false,'Public works'),10,nil,1)end
if e.business and e.business[19]and e.business[19].open>0 then
local C,db=N.shopProfile(e,1)J(4,db,9,nil,1)if e.class>=2 then J(6,db,9,nil,1)end
end
if e.now>0 then
local a6=j.craftForCityPlant(e)local aI=k.product(e,1)..' №1'J(3,aI,a6,t.craftName(a6)..b(false,' (apprentice)'),1)
J(5,aI,a6,t.craftName(a6),1)if e.now>=2 then J(7,aI,a6,nil,1)end
end
if e.class>=2 or e.now>0 then
J(10,b(false,'Trade office'),11,nil,2)J(20,b(false,'Town Gazette'),15,nil,2)end
if e.now>0 then
local aI=k.product(e,1)..' №1'
J(11,aI,11,nil,2)if e.now>=2 then J(8,aI,6,nil,2);J(9,aI,6,nil,2)end
if e.class>=3 then J(12,b(false,'City Bank'),11,nil,2)end
end
if e.services and e.services[3]and e.services[3].open>0 then
J(13,b(false,'City Hospital'),12,nil,2)
J(14,b(false,'City Hospital'),12,nil,2)if e.class>=3 then J(15,b(false,'City Hospital'),12,nil,2)end
end
if e.services and e.services[1]and e.services[1].open>0 then
J(16,b(false,'Town School'),13,nil,2)
end
if e.services and e.services[2]and e.services[2].open>0 then
J(17,b(false,'University'),13,nil,2)end
if e.class>=2 then
J(18,b(false,'Court chamber'),14,nil,2)if e.class>=3 then J(19,b(false,'Prosecutor office'),14,nil,2)end
end
J(21,b(false,'Town Hall'),16,nil,3)if e.class>=2 then
J(22,b(false,'Municipal office'),16,nil,3)J(23,b(false,'Mayor office'),16,nil,3)end
if e.class>=3 then
J(24,b(false,'City Magistrate'),16,nil,3)
end
local ev=Q((a.elapsed or 0)/28)for G,av in ipairs(dk)do
if a.year>=av[2]and a.year<=av[3]and e.class>=av[4]and e6(e,av[7])and(c_ or ac(d*29+av[1],ev+61,100)<=(e.class>=3 and 50 or 42))then
J(av[1],b(av[5][1],av[5][2]),nil,nil,av[6])end
end
if c_ or _.id=='boom'then return aC end
local y={}local eH=E((_.ratio or 0.8)*100)for ej,l in ipairs(aC)do
local ah=ac(d*43+l.roleId*7+ej,dg+301,100)if ah<=eH then y[#y+1]=l end
end
if#y==0 and#aC>0 and(e.now or 0)>0 then
y[1]=aC[(dg%#aC)+1]
end
return y
end
function j.findRegionalLeads(aD,eL)local am={}local aG,bc=k.xy(a.hero)for d,m in ipairs(k.Cities())do
if d~=aD and not m.ghost then
local _=N.econState and N.econState(m)or{id='stable',tag=''}if _.id~='decline'then
local aj=j.listVacancies(d,eL,false)if#aj==0 then aj=j.listVacancies(d,nil,false)end
if#aj>0 then
local bs={}for C,l in ipairs(aj)do
if not a.person or(a.person.edu or 1)>=(l.reqEdu or 1)then bs[#bs+1]=l end
end
local b7=#bs>0 and bs or aj
table.sort(b7,function(z,M)return z.weeklyPay>M.weeklyPay end)local u=b7[((d-1)%B(3,#b7))+1]local a7,a8=k.xy(m.cells[1])local cz=q(5,(math.abs(aG-a7)+math.abs(bc-a8))*5)local T=k.routeCost(m.cells[1])or(cz*3)local by=(m.services and m.services[2]and m.services[2].open>0)and true or false
local e4=_.id=='boom'and 220 or _.id=='stable'and 120 or 40
am[#am+1]={cid=d,city=m,hex=m.cells[1],distKm=cz,econId=_.id,econTag=_.tag,count=#aj,sample=u,hasUni=by,score=e4+u.weeklyPay-Q(T*0.8),}end
end
end
end
table.sort(am,function(z,M)return z.score>M.score end)return am
end
function j.findPromotion()local i=j.current;local c=a.person
if not i or not c or(i.weeksWorked or 0)<2 then return nil end
local dn=j.listVacancies(i.cid,nil,true)local u=nil
for C,l in ipairs(dn)do
if l.craftId==i.craftId and(j.role(l.roleId)[2]=='mil')==(j.role(i.roleId)[2]=='mil')and(l.tier or 1)>(i.tier or 1)and l.weeklyPay>i.weeklyPay then
local x=j.evaluate(c,l)if x and(not u or l.weeklyPay>u.weeklyPay)then u=l end
end
end
return u
end
function j.evaluate(c,r)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,b(false,'A mayor cannot hold another job.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,b(false,'You are in custody.')end
if(c.health or 90)<o.cfg.healthHeavyLock and r.load==3 then
return false,0,b(false,'Refused: health < 30 for heavy labor')end
if a.Maim then local cr=a.Maim.unfit(c,r.roleId,r.craftId,r.load);if cr then return false,0,b(false,'Refused: ')..cr..'.'end end
if(c.mil or 0)>=r.roleId and r.roleId>=116 then return true,99,b(false,'Welcome back to the ranks!')end
if(c.edu or 1)<r.reqEdu then
local eB=r.reqEdu==4 and b(false,'university degree (4/4) required')
or r.reqEdu==3 and b(false,'college diploma (3/4) required')or b(false,'school certificate (2/4) required')return false,0,b(false,'Refused: ')..eB
end
local S=r.tier==4 and 208 or r.tier==3 and r.reqEdu>=3 and 78 or r.tier==3 and 40 or 0
local da=(c.weeksExp or 0)+q(0,t.age(c)-22)*26
if da<S then
return false,0,b(false,'Refused: more weeks of work needed: ')..(S-da)end
local dK=t.craftLevel(c,r.craftId or 3)local b_=t.brainy(r.craftId)and((c.stats and c.stats[4]or 5)*2)or(r.load or 1)>=3 and(c.stats and c.stats[1]or 5)or(c.stats and c.stats[3]or 5)
local eW=B(35,E(q(c.skills and c.skills.work or 5,dK)*0.5)+b_)local cF=B(25,(c.weeksExp or 0)*3)local d_=B(15,((c.edu or 1)-1)*5)local bE=(c.hasRec and 15 or 0)if c.vet and c.vet.w==1 and(r.craftId==24 or r.craftId==16)then bE=bE+8 end
local dA=D((c.stats and c.stats[5]or 5)*2-4,0,16)+D(Q(a.Odds.fame(r.cid)/10),-8,6)
local e3=ac(r.cid*31+r.roleId,(a.elapsed or 0)+500,8)-4
if t.trait(c,'record')and(r.craftId==14 or r.craftId==16 or r.craftId==24 and r.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,b(false,'Refused: no one with a record for three years.')
end
local cb=r.craftId==9 or t.brainy(r.craftId)local dc=(cb and a.Items and a.Items.hasItem(4))and 6 or 0
local ar=a.Goods and B(4,a.Goods.bonus('job'))or 0
if cb and(c.weeksExp or 0)<26 then
if t.trait(c,'scar')then ar=ar-5 end
if t.trait(c,'deaf')and not(a.Items and a.Items.hasItem(16))then ar=ar-6 end
if t.trait(c,'record')then ar=ar-8 end
elseif t.trait(c,'record')and(c.weeksExp or 0)<26 then ar=ar-4 end
local bG=eW+cF+d_+bE+dA+e3+dc+ar
if r.thresh>0 and bG<r.thresh then
local ci=bE==0 and b(false,'A recommendation helps')or cF<12 and b(false,'Get more tenure')or b(false,'Get more skill')
if cb and dc==0 then ci=ci..b(false,' or a formal suit')end
return false,bG,b(false,'Refused: ')..bG..b(false,' points of ')..r.thresh..'. '..ci..'.'end
return true,bG,b(false,'Hired!')
end
function j.begin(c,d,eC)if a.noJob or j.current or a.rollHero(100)>eC then return false end
local u,aX
for C,r in ipairs(j.listVacancies(d,nil,true))do
if r.tier<=3 and j.evaluate(c,r)then
local U=t.craftLevel(c,r.craftId or 3)*2+(c.lastCraft==r.craftId and 30 or 0)+r.tier*4+a.rollHero(22)-(c.familyTier==3 and(c.edu or 1)>=2 and(r.load or 1)>=2 and 45 or 0)
if not aX or U>aX then u,aX=r,U end
end
end
if not u then return false end
local U=4+a.rollHero(D((t.age(c)-17)*12,6,180))j.current={cid=u.cid,roleId=u.roleId,craftId=u.craftId or 3,posTitle=u.title,tier=u.tier or 1,employer=u.employer,basePay=u.basePay or u.weeklyPay,
weeklyPay=u.weeklyPay,hireDay=(a.elapsed or 0)-U*7,shiftsDone=0,weeksWorked=U,load=u.load,leaveUntil=0,idle=0,raises=0}c.job,c.jobTitle=u.roleId,u.title..' · '..u.employer
if U>=26 then c.hasRec=true end
X.record(d,'jobs',u.title..' $'..u.weeklyPay..b(false,'/wk'),u.employer,true)
a.log(b(false,'Job'),b(false,'Your post: ')..u.title..' ('..u.employer..', $'..u.weeklyPay..b(false,'/wk).'))return true
end
function j.apply(r)local c=a.person
local x,C,L=j.evaluate(c,r)if not x then return false,L end
return o.tx(function()local eU=j.current and j.current.lastShiftDay
if j.current then j.quit(j.current.cid==r.cid and j.current.employer==r.employer)end
j.current={lastShiftDay=eU,cid=r.cid,roleId=r.roleId,craftId=r.craftId or 3,
posTitle=r.title,tier=r.tier or 1,employer=r.employer,basePay=r.basePay or r.weeklyPay,weeklyPay=r.weeklyPay,hireDay=a.elapsed or 0,shiftsDone=0,weeksWorked=0,load=r.load,leaveUntil=0,idle=0,raises=0,}c.job=r.roleId
c.jobTitle=r.title..' · '..r.employer
X.record(r.cid,'jobs',r.title..' $'..r.weeklyPay..b(false,'/wk'),r.employer,true)a.lastMsg=b(false,'Hired as: ')..r.title..' ($'..r.weeklyPay..b(false,'/wk)')if a.log then a.log(b(false,'Job'),b(false,'Hired as '..r.title))end
return true
end),L
end
function j.quit(eR)local i=j.current;local c=a.person
if not i or not c then return 0 end
if not eR and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local cC=E(i.weeklyPay*B(5,i.shiftsDone or 0)/5)c.cash=c.cash+cC
j.current=nil
c.job=nil;c.jobTitle=nil
j.pendingEvent=nil
a.dirty=true
return cC
end
function j.guardLeaveTown(H,cZ)local i=j.current
local aO=H and k.S(H)or nil
if not i or aO==i.cid or(a.elapsed or 0)<(i.leaveUntil or 0)then
return cZ()end
j.leaveCallback=cZ
j.leaveDestName=k.shortPlace(H)a.err=nil
a.screen='job_leave'return false
end
local function dU()local i=j.current;local c=a.person
if not i or not j.leaveCallback then a.screen='map';return end
local dZ=E(i.weeklyPay*B(5,i.shiftsDone or 0)/5)a.header(b(false,'Active Job in Town!'))a.card(8,72,464,128)a.bold(16,82,(i.posTitle or b(false,'Employee'))..' ('..i.employer..')',444,19)a.wrap(b(false,
'You are employed in this town ($'..i.weeklyPay..'/wk). Choose how to handle your job before leaving for '..j.leaveDestName..':'),114,444,21)a.btn(8,224,464,68,b(false,'Resign, collect earned pay (+$'..dZ..') & depart'),function()
local bL=j.leaveCallback;j.leaveCallback=nil
a.screen='map'o.tx(function()j.quit()end)bL()end)local cu=(i.weeksWorked or 0)>=1 or(i.tier or 1)>=2 or c.hasRec
a.btn(8,304,464,68,cu and b(false,'Take 7-day unpaid leave & depart')
or b(false,'Leave opens after one full week'),function()if not cu then a.err=b(false,'Work at least 1 week first');return end
local bL=j.leaveCallback;j.leaveCallback=nil
a.screen='map'o.tx(function()i.leaveUntil=(a.elapsed or 0)+7 end)bL()end)a.btn(8,384,464,64,b(false,'Stay in town (cancel trip)'),function()j.leaveCallback=nil;a.screen='place'end)end
function j.workShift(cg)
local i=j.current;local c=a.person
if not i or not c then return 0,false end
if i.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(i.leaveUntil or 0)and k.S(a.hero)~=i.cid then
return 0,nil
end
local e=k.Cities()[i.cid]if not e or e.ghost or k.S(a.hero)~=i.cid then
j.quit()return 0,b(false,'Dismissed for absence (left employer town)')end
i.lastShiftDay=a.elapsed
if((c.chronic or 0)>0 or t.trait(c,'lungs'))and i.load==3 and a.rollHero(100)<=10 then
c.illness=q(c.illness or 0,1)return 0,b(false,'Dust triggered a coughing fit — shift interrupted!')end
local bT=(i.load==1 and 3 or i.load==2 and 5 or 7)+(cg=='hard'and 2 or 0)local bH=bT*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(i)or 0)
if t.trait(c,'lame')and i.load>=2 then bH=bH+6 end
if c.energy-bH<o.cfg.energyStop then
return 0,b(false,'Exhausted — shift stopped for rest!')end
c.energy=q(0,c.energy-bH)c.stress=D((c.stress or 0)+(cg=='hard'and 12 or 6)+((i.tier or 1)>=3 and 2 or 0),0,100)
local ed=(c.stress or 0)>=o.cfg.burnoutStress and 0.5 or(cg=='mentor'and 1.5 or 1.0)local bo=i.craftId or 3
local e5=a.Items and((bo<=7 and a.Items.hasItem(5))or(bo==6 and a.Items.hasItem(6)))and 1 or 0
local aH=t.craftLevel(c,bo)local ay=q(1,E(2*ed))+e5
if aH>=40 and a.rollHero(100)>(aH>=70 and 30 or 55)then ay=0 end
t.gainCraft(c,bo,ay)i.weeklyPay=j.effectivePay(c,i.basePay or i.weeklyPay,i.craftId or 3)i.shiftsDone=(i.shiftsDone or 0)+1
if(i.craftId==15 or i.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(i.cid,i.roleId==23 and 2 or 1)end
a.hour=B(22,(a.hour or 8)+8)local cU=a.elapsed or 0
if a.weekday()==3 and not j.pendingEvent and(cU-(j.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
j.lastEventDay=cU
local bt=q(5,E(i.weeklyPay*0.16))
local bx=q(2,E(bt*0.5))local aT=(((j.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
j.lastEventIdx=aT
if aT==1 then
j.pendingEvent={title=b(false,'Urgent Order on Shift'),desc=b(false,
'A rush order arrived. Boss offers +$'..bt..' for evening overtime, which conflicts with evening study.'),opts={{b(false,'Work late (+$'..bt..', +7 stress)'),function()
o.tx(function()c.cash=c.cash+bt;c.energy=q(0,c.energy-bT*2);a.hour=20
c.stress=D((c.stress or 0)+7,0,100);c.hasRec=true;j.pendingEvent=nil
end)end},{b(false,'Help 1h (+$'..bx..', keep evening)'),function()
o.tx(function()c.cash=c.cash+bx;c.energy=q(0,c.energy-bT)c.stress=D((c.stress or 0)+3,0,100);j.pendingEvent=nil
end)end},{b(false,'Decline & leave on time'),function()o.tx(function()j.pendingEvent=nil end)
end},}}elseif aT==2 then
j.pendingEvent={title=b(false,'Mentoring a Newcomer'),desc=b(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{b(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()o.tx(function()t.gainCraft(c,i.craftId or 3,4);c.hasRec=true
c.stress=D((c.stress or 0)+5,0,100);j.pendingEvent=nil
end)
end},{b(false,'Show basics (+2 skill)'),function()o.tx(function()t.gainCraft(c,i.craftId or 3,2);j.pendingEvent=nil end)end},{b(false,'Focus on own quota'),function()o.tx(function()j.pendingEvent=nil end)
end},}}elseif aT==3 then
local aQ=q(4,E(i.weeklyPay*0.12))j.pendingEvent={title=b(false,'Batch Defect / Audit Glitch'),desc=b(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..aQ..' shift fine.'),opts={{b(false,'Fix it yourself (-14 en, +3 skill, +$'..bx..')'),function()
o.tx(function()c.energy=q(0,c.energy-14);c.cash=c.cash+bx
t.gainCraft(c,i.craftId or 3,3);j.pendingEvent=nil
end)end},{b(false,'Report formally (+4 stress)'),function()o.tx(function()c.stress=D((c.stress or 0)+4,0,100);j.pendingEvent=nil end)
end},{b(false,'Hope nobody notices (risk -$'..aQ..')'),function()o.tx(function()if a.rollHero(100)<=55 then c.cash=q(0,c.cash-aQ)end
j.pendingEvent=nil
end)end},}}elseif aT>=5 then
local function aa(e)
return function()o.tx(function()c.cash=q(0,c.cash+(e.cash or 0));c.energy=D(c.energy+(e.en or 0),0,100)c.stress=D((c.stress or 0)+(e.st or 0),0,100);c.mood=D((c.mood or 60)+(e.mood or 0),0,100)c.health=D(c.health+(e.hp or 0),1,100)if e.skill then t.gainCraft(c,i.craftId or 3,e.skill)end
if e.rec then c.hasRec=true end
if e.fame and a.Politics then a.Politics.addFame(i.cid,e.fame)end
if e.trust then for C,m in ipairs(X.contacts)do if m.cid==i.cid then m.trust=D((m.trust or 20)+e.trust,0,100)end end end
j.pendingEvent=nil
end)end
end
local ei=i.load>=2
local di={[5]={b(false,'Late wages'),b(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{b(false,'Go with them (+6 stress, +6 trust)'),aa{st=6,trust=6,cash=3}},
{b(false,'Settle your own quietly (+$4)'),aa{cash=4,trust=-3}},{b(false,'Wait in silence (+3 stress)'),aa{st=3}}},[6]={ei and b(false,'A coworker is hurt')or b(false,'A colleague is ill'),b(false,'The person next to you cannot work, but the shift must be finished.'),
{b(false,'Work for two (-16 en, recommendation)'),aa{en=-16,rec=true,trust=5}},{b(false,'Help and call a medic (-6 en, +4 trust)'),aa{en=-6,trust=4}},{b(false,'Do only your part (-4 trust)'),aa{trust=-4}}},
[7]={b(false,'Town inspection'),b(false,'An inspector asks how things are run here. The boss is watching you.'),{b(false,'Tell the truth (+6 fame, +8 stress)'),aa{fame=6,st=8}},
{b(false,'Stay vague (+2 stress)'),aa{st=2}},{b(false,'Praise the boss (+$5, -3 trust)'),aa{cash=5,trust=-3}}},[8]={b(false,'A staff party'),b(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{b(false,'Stay to the end (-$3, -10 en, -12 stress)'),aa{cash=-3,en=-10,st=-12,mood=8,trust=5}},{b(false,'Drop in for an hour (-$3, -5 stress)'),aa{cash=-3,st=-5,trust=2}},
{b(false,'Go home to sleep (+6 en)'),aa{en=6,trust=-1}}},[9]={b(false,'New equipment'),b(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{b(false,'Figure it out (-12 en, +5 skill)'),aa{en=-12,skill=5}},{b(false,'Learn together (-5 en, +2 skill)'),aa{en=-5,skill=2,trust=2}},{b(false,'Keep to the old way'),aa{}}},
}local at=di[aT]j.pendingEvent={title=at[1],desc=at[2],opts={at[3],at[4],at[5]}}else
j.pendingEvent={title=b(false,'Efficiency Idea at Work'),desc=b(false,
'You spotted a way to streamline work at '..i.employer..'. Drafting it raises your base pay!'),opts={{b(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()o.tx(function()c.energy=q(0,c.energy-12)
if(i.raises or 0)<3 then i.basePay=(i.basePay or i.weeklyPay)+3;i.raises=(i.raises or 0)+1 end
i.weeklyPay=j.effectivePay(c,i.basePay,i.craftId or 3)a.log(b(false,'Career'),b(false,'Pay raised to $'..i.weeklyPay..'/wk!'))
j.pendingEvent=nil
end)end},{b(false,'Share with coworkers (+trust)'),function()o.tx(function()c.mood=D((c.mood or 60)+8,0,100)for C,m in ipairs(X.contacts)do if m.cid==i.cid then m.trust=D((m.trust or 20)+6,0,100)end end
j.pendingEvent=nil
end)end},{b(false,'Keep quiet (save energy)'),function()o.tx(function()j.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function j.closePayWeek(w)local i=j.current;local c=a.person
if not i or not c then return 0 end
local ex=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local bR=i.shiftsDone or 0
local ai=E(i.weeklyPay*B(6,bR)/5*ex)if ai>0 and a.EduLaw and a.EduLaw.garnish then ai=ai-a.EduLaw.garnish(ai)end
ai=q(0,ai-(i.owed or 0));i.owed=nil
c.cash=c.cash+ai
i.shiftsDone=0
if bR==0 then
if(a.elapsed or 0)-(i.hireDay or 0)>=6 and(a.elapsed or 0)>(i.leaveUntil or 0)then
i.idle=(i.idle or 0)+1
if i.idle>=2 then
a.log(b(false,'Job'),b(false,'Dismissed for absence: '..i.employer..'.'))
if w then w.stopReason=b(false,'Dismissed: two weeks without a single shift.')end
j.quit()end
end
return ai
end
i.idle=0
if bR<3 then return ai end
i.weeksWorked=(i.weeksWorked or 0)+1
c.weeksExp=(c.weeksExp or 0)+1
if i.weeksWorked%4==0 then c.hasRec=true end
if c.stats then
local G=i.load==3 and 1 or i.load==2 and 2 or((i.craftId or 0)==16 or(i.craftId or 0)==15)and 5 or t.brainy(i.craftId)and 4 or 3
local bq=c.stats[G]or 5
a.Odds.xp(3);a.Odds.grow(G,bq<5 and 16 or bq<7 and 8 or 4)end
if i.weeksWorked==4 then
X.addContact(b(false,'Supervisor ')..N.mayor({originId=i.cid+3}),i.employer,i.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(i,w)end
return ai
end
local function dV()local d=k.S(a.hero);local e=k.city(a.hero);local c=a.person
if not d or not e then a.screen='place';return end
local _=N.econState and N.econState(e)or{id='stable',tag=b(false,'Stable')}a.header(b(false,'Jobs'),k.title(e)..' · '.._.tag)a.tabs({b(false,'Trades'),b(false,'Offices'),b(false,'Town Hall'),b(false,'Region')})
local aN=a.filter or 1
if aN==4 then
a.bold(16,208,b(false,'From the papers: who is hiring now'),448,18)local am=j.findRegionalLeads(d,nil)if#am==0 then
a.wrap(b(false,'No major hiring waves reported in nearby cities right now.'),238,444,20)
else
local z,M=a.pager(716,B(#am,15),5)for O=z,M do
local Z=am[O];local g=236+(O-z)*95
local e7=Z.hasUni and b(false,' · Uni')or''a.card(8,g,464,88)a.bold(16,g+7,k.title(Z.city)..' ['..Z.econTag..'] · ~'..Z.distKm..b(false,' km')..e7,322,17)
a.text(16,g+34,Z.sample.title..' · $'..Z.sample.weeklyPay..b(false,'/wk'),322,16)a.text(16,g+58,Z.sample.employer..b(false,' · openings: ')..Z.count,322,16)a.btn(338,g+18,124,52,b(false,'Travel >'),function()a.sel=Z.hex;a.screen='trip'
end)end
end
a.bottom(a.go('place'))return
end
if j.current then
local i=j.current
local dJ=t.craftLevel(c,i.craftId or 3)local dI=t.craftWageBonusPct(c,i.craftId or 3)local bh=j.findPromotion()a.card(8,204,464,88)a.bold(16,208,(i.posTitle or c.jobTitle or b(false,'Job'))..' · '..j.tierLabel(i.tier or 1),320,16)
a.text(16,232,i.employer..' · $'..i.weeklyPay..' (+'..dI..'%)',320,16)local bF,bW=a.Runs and a.Runs.mode(),a.Hands and a.Hands.kind(i)and a.Hands.take
if bF then a.btn(8,296,bW and 228 or 464,46,a.Runs.cur and b(false,'Your run')or bF=='call'and b(false,'Calls')or b(false,'Runs'),a.go('run'))end
if bW then a.btn(bF and 244 or 8,296,bF and 228 or 464,46,a.Hands.ready()and b(false,'A hard task')or b(false,'A hard task: later'),bW)end
a.text(16,256,t.craftName(i.craftId)..': '..dJ..'/100 · '..b(false,'Shifts ')..i.shiftsDone..'/5',320,15)
if bh then
a.btn(334,206,130,40,b(false,'Promotion'),function()a.confirm(b(false,'Take the promotion?'),bh.title..' · $'..bh.weeklyPay..b(false,'/wk. You earn $')..i.weeklyPay..'.',function()local x,K=j.apply(bh);a.err=not x and K or nil
end,b(false,'Accept'))end)end
a.btn(334,bh and 248 or 226,130,40,b(false,'Resign'),function()a.confirm(b(false,'Resign?'),i.employer..'. '..b(false,'You will be paid for the shifts done and lose the weekly wage.'),function()
o.tx(function()j.quit()end)end,b(false,'Resign'))end)end
local aj=j.listVacancies(d,aN)local ce=j.current and 350 or 204
local eK=Q((712-ce)/80)local cH,ep=a.pager(716,#aj,eK)local eE=a.pageMax
local d0={'Грамота','Школа','Колледж','ВУЗ'}
local d1={'Basic','School','College','Univ.'}for G=cH,ep do
local l=aj[G]if l then
local g=ce+(G-cH)*80
a.card(8,g,464,74)local ds=(l.bonusPct or 0)>0 and(' (+'..l.bonusPct..'%)')or''local d3=(a.ru and d0 or d1)[l.reqEdu or 1]
a.bold(16,g+6,l.title..' · $'..l.weeklyPay..b(false,'/wk')..ds,322,17)local eq=l.load==3 and b(false,'heavy')or l.load==2 and b(false,'on your feet')or b(false,'desk')a.text(16,g+29,l.employer..' · '..eq,322,16)a.text(16,g+50,b(false,'needs: ')..d3..' · '..t.craftName(l.craftId),322,16)
a.btn(340,g+12,122,50,b(false,'Apply'),function()local x,L=j.apply(l)a.err=not x and L or nil
end)end
end
if eE>1 then
elseif#aj<=1 then
local af=ce+(#aj*80)+8
if#aj==0 then
a.wrap(b(false,
'No local openings in this category ('.._.tag..'). Regional newspaper job ads nearby:'),af,444,20)af=af+70
else
a.bold(16,af,b(false,'Newspaper ads — booming neighbor towns:'),448,16)af=af+26
end
local am=j.findRegionalLeads(d,aN)for O=1,B(2,#am)do
local Z=am[O]if af+76<=712 then
a.card(8,af,464,72)a.bold(16,af+6,k.title(Z.city)..' ['..Z.econTag..'] · ~'..Z.distKm..b(false,' km'),320,16)a.text(16,af+34,Z.sample.title..' · $'..Z.sample.weeklyPay..b(false,'/wk'),320,15)
a.btn(336,af+11,126,50,b(false,'Go >'),function()a.sel=Z.hex;a.screen='trip'end)af=af+78
end
end
end
a.bottom(a.go('place'))end
function j.pack()local i=j.current
if not i then return''end
return table.concat({i.cid,i.roleId,a9(i.employer),i.weeklyPay,i.hireDay,i.shiftsDone,
i.weeksWorked,i.load,i.craftId or 3,i.basePay or i.weeklyPay,a9(i.posTitle or''),i.tier or 1,i.leaveUntil or 0},':')end
function j.unpack(ab)j.current=nil;j.pendingEvent=nil;j.leaveCallback=nil
if not ab or ab==''then return end
local c={}for v in(ab..':'):gmatch('([^:]*):')do c[#c+1]=v end
if#c>=8 and c[1]~=''then
local c3=tonumber(c[2])or 1
local I=a_[c3]or a_[1]local cY=(c[11]and c[11]~='')and bl(c[11])or b(I[4],I[5])j.current={cid=tonumber(c[1]),roleId=c3,employer=bl(c[3]),weeklyPay=tonumber(c[4]),hireDay=tonumber(c[5]),shiftsDone=tonumber(c[6]),
weeksWorked=tonumber(c[7]),load=tonumber(c[8]),craftId=tonumber(c[9])or I[10]or 3,basePay=tonumber(c[10])or tonumber(c[4]),posTitle=cY,tier=tonumber(c[12])or I[3]or 1,leaveUntil=tonumber(c[13])or 0,}if a.person then
a.person.job=j.current.roleId
a.person.jobTitle=cY..' · '..j.current.employer
end
end
end
a.Jobs=j
o.reg('jobs_career',{workShift=j.workShift,closePayWeek=j.closePayWeek,quit=j.quit,guardLeaveTown=j.guardLeaveTown,pack=j.pack,extra=function()local i=j.current or{}
return{ed=j.lastEventDay,ei=j.lastEventIdx,sd=i.lastShiftDay,idle=i.idle,raises=i.raises,ow=i.owed}end,setExtra=function(v)j.lastEventDay,j.lastEventIdx=v.ed or-30,v.ei or 0
if j.current then j.current.lastShiftDay,j.current.idle,j.current.raises=v.sd,v.idle or 0,v.raises or 0;j.current.owed=v.ow end
end,unpack=j.unpack,deal_cards=function(ag)if j.current then
ag[#ag+1]={(j.current.posTitle or b(false,'Job'))..': $'..j.current.weeklyPay..b(false,'/wk (')..j.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=dV,job_leave=dU},
})
end
do
local a=o.V
local Q,B,q,E,D=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,a9,bl,ac=a.L,a.esc,a.unesc,a.roll
local k,N,X,t,a0=a.World,a.Civic,a.Know,a.Hero,a.Store
local n={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function c4(aF)local u=0
for Y=1,6 do
local be=k.near(aF,Y)local I=be and k.road(aF,be)if I then
local c1=type(I)=='number'and k.Roads()[I]or type(I)=='table'and I or nil
local cw=c1 and(tonumber(c1[3])or 1)or 1
if cw>u then u=cw end
end
end
return u
end
local function cc(bY,eT,H,eu)local eb,e1=a.hero,a.elapsed*24+(a.hour or 8)local x,w=a.Week.travel(bY,eT)if not x then return false end
a.hero,a.sel,a.center=H,H,H
if a.Items then a.Items.onHexEnter(H)end
n.syncHere()k.updateRoutes()local d=k.S(H)if d then X.onArrive(d);if a0 then a0.swapActiveTown(d)end;a.screen='place'else a.screen='map'end
if w and w.stopReason then a.err=w.stopReason end
if a.Trip then a.Trip.met(bY)end
if a.Body and not(a.Runs and a.Runs.quiet)then a.Body.road(bY)end
if a.Way and not(a.Runs and a.Runs.quiet)then a.Way.roll(eu,eb,H,e1)end
return true
end
n.ride=cc
local function ek(aF)if k.W(aF)~=nil then return true end
for Y=1,6 do
local be=k.near(aF,Y)if be and k.W(be)~=nil then return true end
end
return false
end
function n.syncHere()local eg=a.Items and a.Items.hasItem(8)or false
local cL=false
local co=false
if n.activeVid>0 then
local l=n.getVehicle(n.activeVid)
if not l or l.hex~=a.hero then n.activeVid=0 end
end
for C,l in ipairs(n.vehicles)do
if l.hex==a.hero then
if n.activeVid==0 and l.cond>0 then n.activeVid=l.id end
if l.kind=='boat'and l.cond>0 then cL=true end
if l.id==n.activeVid and l.cond>0 then
if l.kind=='car'and(l.fuel or 0)>0 then co=true end
end
end
end
a.boat=eg or cL
a.car=co
end
function n.getVehicle(aZ)for C,l in ipairs(n.vehicles)do if l.id==aZ then return l end end
return nil
end
function n.vehiclesAt(aF)
local y={}for C,l in ipairs(n.vehicles)do if l.hex==aF then y[#y+1]=l end end
return y
end
function n.cargoBonus()local l=n.getVehicle(n.activeVid)if not l or l.hex~=a.hero or l.cond<=0 then return 0,0 end
if n.spec and l.m then local R=n.spec(l);return R[11],R[12]end
if l.kind=='car'then return 120,180 end
if l.kind=='cart'then return 60,90 end
if l.kind=='boat'then return 50,80 end
return 0,0
end
function n.buyVehicle(al,aY)local d=k.S(a.hero);local e=k.city(a.hero);local c=a.person
if not d or not e or e.ghost or not c then return false,b(false,'Unavailable')end
if al=='car'then
if not aY and a.year<1930 then return false,b(false,'Auto dealerships open in 1930')end
if aY and a.year<1922 then return false,b(false,'No used cars in this era yet')end
if not aY and e.class<2 then return false,b(false,'Need a larger town')end
end
local b8=al=='cart'and 38 or al=='boat'and 46 or(aY and 145 or 320)if c.cash<b8 then return false,b(false,'Need ')..a.dollars(b8)end
return o.tx(function()c.cash=c.cash-b8
local aZ=1
for C,l in ipairs(n.vehicles)do aZ=q(aZ,l.id+1)end
n.vehicles[#n.vehicles+1]={id=aZ,kind=al,hex=a.hero,cond=aY and 5 or 9,fuel=al=='car'and(aY and 8 or 20)or 0,}n.activeVid=aZ
n.syncHere()return true
end)end
function n.refuelOrRepair(l)local c=a.person
if not l or not c then return false end
local aW=n.tank and n.tank(l)or 20
if l.kind=='car'and(l.fuel or 0)<aW then
if c.cash<5 then return false,b(false,'Need $5 for fuel')end
return o.tx(function()c.cash=c.cash-5;l.fuel=aW;n.syncHere();return true end)end
if l.cond<9 then
local cN=a.Items and a.Items.hasItem(9)local T=cN and 0 or n.fixCost and n.fixCost(l)or 14
if c.cash<T then return false,b(false,'Need parts or $')..T end
return o.tx(function()if cN then a.Items.bag[9]=a.Items.bag[9]-1;if a.Items.bag[9]<=0 then a.Items.bag[9]=nil end
else c.cash=c.cash-T end
l.cond=B(10,l.cond+4)n.syncHere()return true
end)end
return false
end
function n.driveTo(H)return a.Way.start('ride',H)end
n.roadClass,n.shore=c4,ek
function n.listTickets(aD,ax)
local as,aB=k.Cities()[aD],k.Cities()[ax]if not as or not aB or as.ghost or aB.ghost or aD==ax then return{}end
local fe,fg=k.xy(as.cells[1]);local ff,fh=k.xy(aB.cells[1])local ao=q(1,math.abs(fe-ff)+math.abs(fg-fh))local y={}if as.roadNet and as.roadNet==aB.roadNet and ao<=45 then
local bi=ac(aD*13+ax,(a.elapsed or 0)+101,6)-1
local bb=q(2,E(ao*(a.year>=1955 and 0.45 or 0.75)))local b5=bb>10
local ba=q(3,E(ao*0.45))+(b5 and 4 or 0)y[#y+1]={mode='bus',tag=b5 and b(false,'With overnight')or b(false,'Cheaper'),
title=b(false,'Coach line'),fare=ba,hours=bb,overnight=b5,seats=bi,toCid=ax}end
if as.railNet and as.railNet==aB.railNet then
local ea=not as.station or not aB.station
if ea then
y[#y+1]={mode='freight',tag=b(false,'Freight spur'),
title=b(false,'Rail spur (freight only, no tickets)'),fare=0,hours=0,seats=-1,toCid=ax}else
local bi=ac(aD*19+ax,(a.elapsed or 0)+202,8)local bb=q(1,E(ao*(a.year>=1955 and 0.28 or 0.40)))local ba=q(5,E(ao*0.70))
y[#y+1]={mode='rail',tag=b(false,'Fastest overland'),title=b(false,'Passenger train'),fare=ba,hours=bb,overnight=bb>12,seats=bi,toCid=ax}end
end
if a.year>=1938 and as.class>=3 and aB.class>=3 and ao>=10 then
local bi=ac(aD*29+ax,(a.elapsed or 0)+303,5)-1
local ba=q(18,E(ao*1.65))y[#y+1]={mode='air',tag=b(false,'Fastest'),title=b(false,'Regional flight'),fare=ba,hours=q(1,E(ao*0.12)),overnight=false,seats=bi,toCid=ax
}end
return y
end
function n.buyTicket(F)local c=a.person
if not F or F.seats<=0 then return false,b(false,'Sold out for today')end
if c.cash<F.fare then return false,b(false,'Not enough cash for ticket')end
return o.tx(function()
c.cash=c.cash-F.fare
local dx=ac(F.toCid*41,(a.elapsed or 0)+(a.hour or 8),100)if F.mode=='air'and dx<=10 then
c.cash=c.cash+F.fare
a.Week.travel(1)return false,b(false,
'Flight cancelled due to weather — ticket refunded in full!')end
local dQ=k.Cities()[F.toCid]c.energy=q(0,c.energy-B(16,q(2,F.hours)))cc(F.hours,'ride',dQ.cells[1],F.mode)return true
end)end
function n.checkHitchhike()
local c5=c4(a.hero)if c5<=0 and not k.city(a.hero)then
return false,b(false,'No road traffic here for hitchhiking.')end
if(a.hour or 8)>=21 then return false,b(false,'Nobody drives at night. Find a place to sleep.')end
local cS=table.concat({a.hero,a.elapsed or 0,a.hour or 8},':')if n.hitchKey==cS then
return n.hitchRes.ok,n.hitchRes.msg,n.hitchRes.destHex
end
local c=a.person
local d6=a.year<1925 and 18 or a.year<1950 and 34 or a.year<1990 and 52 or 36
local eO=c5*10
local dB=((c.stats and c.stats[5]or 5)-5)*4
local dt=t.curVolume(c)>35 and-18 or 0
local bM=D(d6+eO+dB+dt,5,85)local I=ac(a.hero*17+(a.hour or 8)*7,(a.elapsed or 0)+911,100)local x=I<=bM
local H=nil
if x then
local aE,bf=k.city(a.hero),{}for d,m in ipairs(k.Cities())do
if not m.ghost and d~=k.S(a.hero)and(not aE or aE.roadNet==m.roadNet)then
local aM=k.routeSteps(m.cells[1])if aM and aM>=2 and aM<=10 then bf[#bf+1]=m.cells[1]end
end
end
for C,ah in ipairs(bf)do if ah==a.sel then H=ah end end
H=H or bf[ac(a.hero*23,(a.elapsed or 0)*24+(a.hour or 8),q(1,#bf))]if not H then x=false end
end
local L=x and(b(false,'Driver offered a lift to ')..k.shortPlace(H))
or b(false,'No one stopped this hour (wait 1h to try again).')n.hitchKey=cS
n.hitchRes={ok=x,msg=L,destHex=H}return x,L,H
end
local function cK(H,bw)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(H,bw)else bw()end
end
local function dW()local c=a.person;local d=k.S(a.hero);local e=k.city(a.hero)n.syncHere()a.header(b(false,'Travel'),k.shortPlace(a.hero))
a.tabs({b(false,'Tickets'),b(false,'Vehicles'),b(false,'Hitchhike')})if a.filter==1 then
local aO=k.S(a.sel)if not d then
a.wrap(b(false,'Ticket offices are only in settlements.'),216,444,26)elseif not aO or aO==d then
a.bold(16,210,b(false,'Where you can go from here:'),448,19)local aJ={}for ad,m in ipairs(k.Cities())do
if ad~=d and not m.ghost then
local u
for C,F in ipairs(n.listTickets(d,ad))do if F.seats>=0 and(not u or F.fare<u.fare)then u=F end end
if u then aJ[#aJ+1]={m,u}end
end
end
table.sort(aJ,function(v,g)return v[2].fare<g[2].fare end)if#aJ==0 then a.wrap(b(false,'Nothing leaves from here. Try a lift, your own vehicle, or walk.'),248,444,26)end
local z,M=a.pager(716,#aJ,7)for G=z,M do
local m,F=aJ[G][1],aJ[G][2]local g=242+(G-z)*67
a.card(8,g,464,62,function()a.sel=m.cells[1];a.page=1 end)a.bold(16,g+7,k.title(m),330,20)a.text(16,g+35,F.title..' · ~'..F.hours..b(false,' h')..' · '..k.title(k.Countries()[m.country]),340,16)
a.bold(366,g+18,b(false,'from $')..F.fare,96,20,true)end
else
a.bold(16,212,b(false,'To ')..k.title(k.Cities()[aO]),290,21)a.btn(320,206,152,42,b(false,'Other towns'),function()a.sel=a.hero end)local bz=n.listTickets(d,aO)
if#bz==0 then
a.wrap(b(false,'No direct line: these places are not connected. Try changing in another town.'),262,444,26)end
for O,F in ipairs(bz)do
local g=258+(O-1)*96
a.card(8,g,464,88)a.bold(16,g+8,F.title,316,20)if F.seats<0 then
a.text(16,g+42,b(false,'No passenger service'),316,18)else
a.text(16,g+36,'$'..F.fare..' · '..b(false,'takes ')..F.hours..b(false,' h')..(F.overnight and b(false,', overnight')or''),316,18)
a.text(16,g+60,F.seats>0 and(b(false,'seats left: ')..F.seats)or b(false,'sold out today'),316,17)if F.seats>0 then
a.btn(334,g+16,128,56,b(false,'Buy'),function()cK(k.Cities()[F.toCid].cells[1],function()local x,L=n.buyTicket(F)
if not x then a.err=L end
end)end)end
end
end
end
elseif a.filter==2 then
local aE=n.vehiclesAt(a.hero)local g=208
local z,M=a.pager(716,#aE,2)for O=z,M do
local l=aE[O]local aW=n.tank(l)a.card(8,g,464,162)a.bold(16,g+7,n.name(l)..(l.id==n.activeVid and b(false,' · in use')or''),448,20)
a.text(16,g+33,b(false,'condition ')..l.cond..'/10'..(l.kind=='car'and(b(false,' · fuel ')..l.fuel..'/'..aW)or'')..b(false,' · cargo +')..n.spec(l)[11]..b(false,' kg'),448,17)local v,an=14,g+56
local function aV(eo,bw)a.btn(v,an,148,46,eo,bw);v=v+152;if v>400 then v,an=14,an+52 end end
if l.kind=='car'and l.fuel<aW then aV(b(false,'Fuel $5'),function()n.activeVid=l.id;local x,K=n.refuelOrRepair(l);a.err=not x and K or nil end)end
if l.cond<9 then
if d then aV(b(false,'Garage $')..n.fixCost(l),function()a.Fix.service(l)end)end
if l.kind=='boat'or not d then if a.Items.hasItem(9)and(l.kind~='car'or l.fuel>=aW)then aV(b(false,'From parts'),function()local x,K=n.refuelOrRepair(l);a.err=not x and K or nil end)end end
if l.kind~='boat'then aV(b(false,'Yourself · 2 h'),function()a.Fix.garage(l)end)end
end
if l.id~=n.activeVid then aV(b(false,'Use it'),function()o.tx(function()n.activeVid=l.id;n.syncHere();k.updateRoutes()end)end)end
if d then
aV(b(false,'Sell $')..n.value(l),function()a.confirm(b(false,'Sell: ')..n.name(l)..'?',b(false,'You will get ')..a.dollars(n.value(l))..'.',function()a.Market.sellVehicle(l)end,b(false,'Sell'))
end)end
g=g+170
end
if#aE==0 then g=a.wrap(b(false,'None of your vehicles is here. They wait where you left them.'),212,444,24)+8 end
if d and e and not e.ghost then
a.btn(8,574,464,62,b(false,'Market: cars, carts, boats'),a.go('cars'))
end
if#n.vehicles>#aE then a.btn(8,644,464,62,b(false,'Where the rest is: my places'),a.go('spots'))end
else
local x,L,H=n.checkHitchhike()local g=a.wrap(L,216,444,26)if x and H then
a.btn(8,g+16,464,64,b(false,'Take the ride to ')..k.shortPlace(H),function()
cK(H,function()o.tx(function()t.gainCraft(c,8,0)cc(B(12,q(2,(k.routeSteps(H)or 3))),'ride',H,'lift')end)end)end)g=g+80
end
a.btn(8,g+16,464,64,b(false,'Wait by the road for an hour'),function()
if a.Week.spend(60)then c.energy=q(0,c.energy-3)end
end)end
a.bottom(a.go(d and'place'or'map'))end
function n.tripOptions(fi)n.syncHere()local l=n.getVehicle(n.activeVid)if l and l.hex==a.hero and l.cond>0 then
local b4=b(false,'Go by: ')..n.name(l)
a.btn(8,B(600,fi+8),464,62,b4,function()local c7=function()local x,K=n.driveTo(a.sel)if not x then a.err=K end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,c7)else c7()end
end)return true
end
end
function n.pack()
local cm={}for C,l in ipairs(n.vehicles)do
cm[#cm+1]=table.concat({l.id,l.kind,l.hex,l.cond,l.fuel or 0},':')end
return n.activeVid..'|'..table.concat(cm,',')..'|'end
function n.unpack(ab)n.vehicles,n.activeVid={},0
if not ab or ab==''then return end
local dq,e8=ab:match('^(%d+)|([^|]*)|(.*)$')n.activeVid=tonumber(dq)or 0
for bk in(e8 or''):gmatch('[^,]+')do
local ad,em,aG,dF,d8=bk:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if ad then
n.vehicles[#n.vehicles+1]={id=tonumber(ad),kind=em,hex=tonumber(aG),cond=tonumber(dF),fuel=tonumber(d8)}
end
end
n.syncHere()end
a.Transit=n
o.reg('transit',{syncHere=n.syncHere,cargoBonus=n.cargoBonus,tripOptions=n.tripOptions,pack=n.pack,unpack=n.unpack,screens={transit=dW,},})
end
do
local a=o.V
local Q,B,q,E,D=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,ac=a.L,a.roll
local k,N,X,t=a.World,a.Civic,a.Know,a.Hero
local h={fame={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function h.getFame(d)return(d and h.fame[d])or 0 end
function h.addFame(d,ak)if not d then return 0 end
if(ak or 1)>1 and a.Odds and a.Odds.has('name')then ak=E(ak*1.5)end
h.fame[d]=D((h.fame[d]or 0)+(ak or 1),-100,100)return h.fame[d]end
function h.ensureCityGov(d)local e=k.Cities()[d]if not e then return 10,150,55 end
if not h.cityTax[d]then h.cityTax[d]=10 end
if not h.treasury[d]then h.treasury[d]=360+e.class*240 end
if not h.approval[d]then h.approval[d]=D(e.support or 56,35,75)end
return h.cityTax[d],h.treasury[d],h.approval[d]end
function h.changeApproval(d,ak)h.ensureCityGov(d)h.approval[d]=D((h.approval[d]or 55)+ak,0,100)
return h.approval[d]end
function h.potential(d)local e=k.Cities()[d]return D(E((e.pop or 2000)/110)+(e.now or 0)*48,120,1260)end
function h.cityBudgetNumbers(d)local e=k.Cities()[d]if not e or e.ghost then return 0,0,0 end
local aq=h.ensureCityGov(d)local bK=h.potential(d)local dl=aq>14 and q(0.55,1.0-(aq-14)*0.06)or(aq<8 and 1.10 or 1.0)local aU=E(bK*(aq/10.0)*dl)local Y=e.d or{care=5,clean=5,safe=5}
local aK=E(bK*0.74+(Y.care+Y.clean+Y.safe)*(bK*0.012))if a.Mayor then aK=a.Mayor.spending(d)end
local b6=a.Town and a.Town.revenue(d)or 0
if b6>0 then aU=aU+b6 else aK=aK-b6 end
return aU,aK,(aU-aK)
end
function h.mayorSalary()if h.mayorCid<=0 then return 0 end
local e=k.Cities()[h.mayorCid]if not e or e.ghost then return 0 end
return q(40,E((N.meanWeeklyWage(e)or 25)*2.0))end
function h.pollSupport(d)local c=a.person;local e=k.Cities()[d]
if not c or not e then return 0,50 end
local bu=h.getFame(d)local d2=((c.edu or 1)-1)*5
local dC=(c.stats and c.stats[5]or 5)*2
local ee=Q(t.craftLevel(c,16)*0.28)local eF=(a.Past and a.Past.hero(c)or 0)-((c.traits and c.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or h.campPts or 0)
local bV=0
for C,m in ipairs(X.contacts)do if m.cid==d and(m.trust or 0)>=50 then bV=bV+1 end end
local cP=D(E(bu*0.4+d2+dC+ee+B(5,bV)*3+eF),5,96)local cQ=D(e.support or 52,42,74)
return E(cP*100/q(1,cP+cQ)),cQ
end
function h.giveSpeech(d)local c=a.person
if(a.elapsed or 0)==h.lastSpeechDay then
return false,b(false,'Already spoke today — try tomorrow!')
end
if c.energy<10 then return false,b(false,'Need 10 energy to speak')end
return o.tx(function()if not a.Week.spend(120)then return false,a.err end
h.lastSpeechDay=a.elapsed or 0
c.energy=q(0,c.energy-10)local ay=4+Q((c.stats and c.stats[5]or 5)*0.6)
t.gainCraft(c,16,2)local b3=h.addFame(d,ay)h.lastActionMsg=b(false,'Spoke at square! Fame: ')..b3..'/100.'a.log(b(false,'Politics'),h.lastActionMsg)return true
end)end
function h.runCampaignAds(d)
local c=a.person;local e=k.Cities()[d]local T=18+(e and e.class or 1)*8
if c.cash<T then return false,b(false,'Campaign costs ')..a.dollars(T)end
if(a.elapsed or 0)-h.lastAdsDay<3 then return false,b(false,'Leaflets are still up — next batch in a couple of days.')end
return o.tx(function()h.lastAdsDay=a.elapsed or 0
c.cash=c.cash-T
local b3=h.addFame(d,12)t.gainCraft(c,16,3)h.lastActionMsg=b(false,'Published campaign ads! Fame: ')..b3..'/100.'
a.log(b(false,'Politics'),h.lastActionMsg)return true
end)end
function h.runForMayor(d,bI)local c=a.person;local e=k.Cities()[d]if not c or not e or e.ghost then return false end
if(c.edu or 1)<2 then return false,b(false,'Need school certificate (2/4)')end
if not bI and h.getFame(d)<25 then return false,b(false,'Need 25/100 town fame')end
if h.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if not bI and(a.elapsed or 0)-h.lastRunDay<182 then
return false,b(false,'Next election in ')..(182-(a.elapsed or 0)+h.lastRunDay)..b(false,' days')end
if not bI and c.cash<25 then return false,b(false,'Registration fee $25')end
return o.tx(function()if not bI then c.cash=c.cash-25 end
h.lastRunDay=a.elapsed or 0
local eS=h.pollSupport(d)local e0=ac(d*43,(a.elapsed or 0)+811,11)-6
local bv=D(eS+e0,8,94)if bv>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
h.ensureCityGov(d)
h.mayorCid=d
h.termWeeksLeft=52
h.approval[d]=D(bv+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
c.jobTitle=b(false,'Mayor of ')..k.title(e)h.lastActionMsg=b(false,'ELECTED MAYOR ('..bv..'%)!')
a.log(b(false,'Election'),h.lastActionMsg)return true
else
h.addFame(d,5)h.lastActionMsg=b(false,'Got '..bv..'% (need 51%).')a.log(b(false,'Election'),h.lastActionMsg)
return false,h.lastActionMsg
end
end)end
function h.adjustTax(d,ak)if h.mayorCid~=d then return false end
h.ensureCityGov(d)if h.lastDecree.tax==(a.elapsed or 0)then return false,b(false,'Taxes change at most once a day.')end
local cV=h.cityTax[d]local b2=D(cV+ak,4,20)if b2==cV then return false end
return o.tx(function()h.cityTax[d]=b2
h.lastDecree.tax=a.elapsed or 0
local dp=ak>0 and(-ak*2)or(-ak)h.changeApproval(d,dp)
h.lastActionMsg=b(false,'Local tax set to '..b2..'% (approval '..h.approval[d]..'%).')a.log(b(false,'Mayor'),h.lastActionMsg)return true
end)end
function h.mayorDecree(d,ae)local e=k.Cities()[d]if h.mayorCid~=d or not e then return false end
local C,W=h.ensureCityGov(d)local T=ae=='care'and 220 or ae=='edu'and 250 or 190
if W<T then
return false,b(false,
'City treasury lacks funds (need $'..T..', have $'..W..')!')end
if(a.elapsed or 0)-(h.lastDecree[ae]or-99)<14 then
return false,b(false,'Work is under way. Next order in two weeks.')
end
return o.tx(function()h.treasury[d]=W-T
h.lastDecree[ae]=a.elapsed or 0
local z=h.acts[d]or{};h.acts[d]=z
local bq=z[ae]and z[ae][1]or 0
z[ae]={B(4,bq+2),26}N.refresh()local Y,ca=e.d,ae=='care'and 5 or ae=='clean'and 4 or ae=='safe'and-2 or 6
h.changeApproval(d,ca)local fa=ae=='care'and b(false,'Hospitals: care ')..Y.care..'/10'or ae=='clean'and b(false,'Water and streets: ')..Y.clean..'/10'or ae=='safe'and b(false,'Patrols: safety ')..Y.safe..'/10'
or b(false,'Schools and university funded')h.lastActionMsg=fa..' · -$'..T..b(false,' treasury · approval ')..(ca>0 and'+'or'')..ca..'%'a.log(b(false,'Mayor'),h.lastActionMsg)
return true
end)end
local function dD(e,Y)local d=e.id or 0
if d==0 then for O,m in ipairs(k.Cities())do if m==e then d=O;break end end end
local z=h.acts[d]if not z then return end
for C,G in ipairs({'care','clean','safe'})do
if z[G]then Y[G]=D((Y[G]or 5)+z[G][1],0,10)end
end
if z.care and e.services[3]then e.services[3].open=q(1,e.services[3].open)end
if z.safe and e.services[4]then e.services[4].open=q(1,e.services[4].open)end
if z.edu then for R=1,2 do if e.services[R]then e.services[R].open=q(1,e.services[R].open)end end end
end
local function c2(c,w,L,e2)h.mayorCid=0;c.jobTitle=nil
h.lastActionMsg=L
a.log(e2,L)if w then w.stopReason=L end
end
local function eZ(c,w)local a5=false
for d,z in pairs(h.acts)do
for G,l in pairs(z)do
l[2]=l[2]-1
if l[2]<=0 then z[G]=nil;a5=true end
end
if not next(z)then h.acts[d]=nil end
end
local d=h.mayorCid
local e=d>0 and k.Cities()[d]if d>0 and(not e or e.ghost)then h.mayorCid=0;d=0 end
if d<=0 then if a5 then N.refresh()end;return end
local aq,W,P=h.ensureCityGov(d)local C,C,bB=h.cityBudgetNumbers(d)W=W+bB
if aq>=16 then P=P-5
elseif aq>=13 then P=P-2
elseif aq<=6 then P=P+2 end
if a.Mayor then
h.approval[d]=P
P=P+a.Mayor.week(c,d,w)if h.mayorCid~=d then return end
end
if W<0 then
P=P-6
local z=h.acts[d]or{};h.acts[d]=z
z.clean={q(-4,(z.clean and z.clean[1]or 0)-1),12};a5=true
h.lastActionMsg=b(false,'Empty treasury ($'..W..'): services go unpaid, cleanliness and approval drop.')
a.log(b(false,'Mayor'),h.lastActionMsg)else
local cE=a.rollHero(100)if cE<=8 then
local z=h.acts[d]or{};h.acts[d]=z
z.clean={q(-4,(z.clean and z.clean[1]or 0)-2),8};a5=true;P=P-4
h.lastActionMsg=b(false,'A sewer main burst: muddy streets, approval -4%.')
a.log(b(false,'Mayor'),h.lastActionMsg)elseif cE>=92 then
W=W+130;P=P+3
h.lastActionMsg=b(false,'The fair brought $130 to the treasury, approval +3%.')end
end
if a5 then N.refresh()end
h.treasury[d],h.approval[d]=W,D(E(P),0,100)if h.approval[d]<22 or W<-300 then
h.treasury[d]=q(0,W)c2(c,w,b(false,'The council voted no confidence: you are no longer mayor.'),b(false,'Impeached'))
return
end
local c8=h.mayorSalary()c.cash=c.cash+c8
if w then w.earned=(w.earned or 0)+c8 end
c.weeksExp=(c.weeksExp or 0)+1
h.termWeeksLeft=q(0,h.termWeeksLeft-1)if h.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(c,d)
elseif h.termWeeksLeft==0 then
h.lastRunDay=-999
c2(c,w,b(false,'Your term as mayor is over. You may run again.'),b(false,'Mayor'))end
end
local function cB()
local d=k.S(a.hero);local e=k.city(a.hero);local c=a.person
if not d or not e or e.ghost then a.screen=d and'place'or'map';return end
local b0=(h.mayorCid==d)local cR=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==d and a.Jobs.current.craftId==16)
if b0 and o.screens.mayor_office then a.screen='mayor_office';return end
local bu=h.getFame(d)local cX=h.pollSupport(d)a.header(b0 and b(false,'Mayor office')or b(false,'Town Hall'),k.title(e))local g=72
if b0 or cR then
local aq,W,P=h.ensureCityGov(d)local aU,aK,bB=h.cityBudgetNumbers(d)a.card(8,g,464,134)a.bold(16,g+8,b(false,'Treasury ')..a.dollars(W)..b(false,' · weekly ')..(bB>=0 and'+'or'')..a.dollars(bB),444,20)
a.text(16,g+38,b(false,'taxes ')..a.dollars(aU)..b(false,' · spending ')..a.dollars(aK)..b(false,' · tax rate ')..aq..'%',444,17)a.bar(g+64,b(false,'Approval'),P,100)a.text(16,g+104,b(false,'Care ')..e.d.care..b(false,' · Clean ')..e.d.clean..b(false,' · Safety ')..e.d.safe,444,17)
g=g+142
if h.lastActionMsg then g=a.wrap(h.lastActionMsg,g+2,444,22,3)+6 end
else
a.card(8,g,464,62)a.bold(16,g+8,b(false,'Mayor: ')..N.mayor(e),444,20)a.text(16,g+36,b(false,'Only staff and the mayor see the budget.'),444,16)
g=g+70
if h.lastActionMsg then g=a.wrap(h.lastActionMsg,g+2,444,22,3)+6 end
end
a.bar(g+4,bu<0 and b(false,'A bad name')or b(false,'Your fame'),math.abs(bu),100)a.bar(g+40,b(false,'Votes for you'),cX,100)
g=g+84
a.btn(8,g,464,58,b(false,'Speak in the square · 2 h, 10 energy'),function()local x,K=h.giveSpeech(d);a.err=not x and K or nil
end)a.btn(8,g+66,464,58,b(false,'Leaflets and press · $')..(18+e.class*8)..b(false,' · +12 fame'),function()
local x,K=h.runCampaignAds(d);a.err=not x and K or nil
end)local a4=a.Mayor and a.Mayor.camp
if a4 and a4.cid==d then
a.bold(16,g+136,b(false,'You are a candidate. Days to the vote: ')..q(0,a4.day-(a.elapsed or 0)),448,20)
a.text(16,g+164,b(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,g+132,464,58,b(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(d)),function()
a.confirm(b(false,'Run for mayor?'),b(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..cX..b(false,'%, you need 51%. If you win, you leave your job.'),function()
local x,K=a.Mayor.nominate(d);a.err=not x and K or nil
end,b(false,'Run'))end)end
if not cR then
a.btn(8,g+198,464,52,b(false,'Town Hall vacancies'),function()a.open('jobs',3)end)end
if not(a4 and a4.cid==d)then
local an=g+256
a.bold(16,an,b(false,'What a candidate needs'),448,18);an=an+25
for C,m in ipairs(a.Mayor.checks(d))do if an<664 then a.text(16,an,(m[2]and'+ 'or'- ')..m[1],448,17);an=an+22 end end
end
a.bottom(a.go('place'))end
function h.pack()
local bU,cl,ck,bJ={},{},{},{}for d,l in pairs(h.fame)do if l~=0 then bU[#bU+1]=d..':'..l end end
for d,l in pairs(h.cityTax)do cl[#cl+1]=d..':'..l end
for d,l in pairs(h.treasury)do ck[#ck+1]=d..':'..l end
for d,l in pairs(h.approval)do bJ[#bJ+1]=d..':'..l end
return table.concat({h.mayorCid,h.termWeeksLeft,table.concat(bU,','),table.concat(cl,','),table.concat(ck,','),table.concat(bJ,',')},'|')end
function h.unpack(ab)h.fame,h.cityTax,h.treasury,h.approval={},{},{},{}
h.mayorCid,h.termWeeksLeft,h.lastActionMsg=0,0,nil
h.acts,h.lastDecree={},{}h.lastSpeechDay,h.lastAdsDay,h.lastRunDay=-9,-9,-999
if not ab or ab==''then return end
local c={}for v in(ab..'|'):gmatch('([^|]*)|')do c[#c+1]=v end
h.mayorCid=tonumber(c[1])or 0
h.termWeeksLeft=tonumber(c[2])or 0
local function bA(e_,dX)for bk in(e_ or''):gmatch('[^,]+')do
local G,l=bk:match('^(%d+):([%-%d]+)$')if G then dX[tonumber(G)]=tonumber(l)end
end
end
bA(c[3],h.fame);bA(c[4],h.cityTax)
bA(c[5],h.treasury);bA(c[6],h.approval)end
a.Politics=h
o.reg('politics',{getFame=h.getFame,addFame=h.addFame,changeApproval=h.changeApproval,mayorSalary=h.mayorSalary,runForMayor=h.runForMayor,
week_end=eZ,city_mod=dD,extra=function()return{sp=h.lastSpeechDay,ad=h.lastAdsDay,run=h.lastRunDay,acts=h.acts,dec=h.lastDecree}end,setExtra=function(v)h.lastSpeechDay,h.lastAdsDay,h.lastRunDay=v.sp or-9,v.ad or-9,v.run or-999
h.acts,h.lastDecree=v.acts or{},v.dec or{}if next(h.acts)and#k.Cities()>0 then N.refresh()end
end,pack=h.pack,unpack=h.unpack,deal_cards=function(ag)if h.mayorCid>0 then
local d=h.mayorCid
local e=k.Cities()[d]
local C,W,P=h.ensureCityGov(d)ag[#ag+1]={b(false,'Mayor ')..(e and k.title(e)or'?')..': '..b(false,'treas ')..a.dollars(W)..' · '..P..'%',a.go('politics')}end
end,screens={mayor=cB,politics=cB},
})
end
do
local a=o.V
local Q,B,q,E,D=o.math.fl,o.math.min,o.math.max,o.math.round,o.math.clamp
local b,a9,bl,ac=a.L,a.esc,a.unesc,a.roll
local k,N,X,t,a0=a.World,a.Civic,a.Know,a.Hero,a.Store
local function aw(v)return Q(v*100+0.5)/100 end
local f={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function f.countryLaw(bn)bn=bn or 1
local cd=(a.seed or 1)+bn*97
local dw=(cd%3)
local dP=(cd%4==0)local dH=D(4+(cd%6)+(a.year>=1970 and 1 or 0),2,10)return{country=bn,betRule=dw,debtArrest=dP,courtIndep=dH,}end
function f.localClinicState(d)local e=k.Cities()[d]if not e or e.ghost then return'none',b(false,'No clinic in settlement')end
local en=X.visited[d]or X.get(d,'clinic')if not en and k.S(a.hero)~=d and not a.debug then
return'unknown',b(false,'Not checked yet (ask locals or call)')end
local dd=e.services and e.services[3]
if not dd then return'none',b(false,'No hospital here')end
if dd.open<=0 then return'closed',b(false,'Local hospital is closed')end
local eM=(e.d.care<=2)and(ac(d*13,(a.elapsed or 0)+77,100)<=45)if eM then return'full',b(false,'Hospital open, but no beds today')end
return'open',b(false,'Admissions open (doctor on duty)')end
function f.findNearestClinics()local y={}local aG,bc=k.xy(a.hero)for d,m in ipairs(k.Cities())do
if not m.ghost and m.services and m.services[3]and m.services[3].open>0 then
local a7,a8=k.xy(m.cells[1])local ao=math.abs(aG-a7)+math.abs(bc-a8)local aM=k.routeSteps(m.cells[1])local T=k.routeCost(m.cells[1])y[#y+1]={cid=d,city=m,dist=ao,steps=aM,cost=T,hex=m.cells[1]}end
end
table.sort(y,function(z,M)return(z.cost or 9999)<(M.cost or 9999)end)
return y
end
function f.visitClinic(d)local c=a.person;local aL,L=f.localClinicState(d)if aL~='open'then return false,L end
local aP=6+(c.illness or 0)*4
if c.cash<aP then return false,b(false,'Visit costs ')..a.dollars(aP)end
if f.visitDay==a.elapsed then return false,b(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return o.tx(function()f.visitDay=a.elapsed
c.cash=c.cash-aP
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
t.heal(c,12)f.recovery={daysLeft=3+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=d,}X.record(d,'clinic',b(false,'Visit $')..aP,b(false,'clinic'),true)return true
end)end
function f.charityVisit(d)local c=a.person;local aL,L=f.localClinicState(d)if aL~='open'then return false,L end
if(a.elapsed or 0)-f.charityDay<7 then return false,b(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return o.tx(function()f.charityDay=a.elapsed or 0
if(c.illness or 0)>=2 then c.illness=c.illness-1 end
t.heal(c,5)f.recovery={daysLeft=6+(c.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=d}
return true
end)end
function f.availableCourse(d,d9)local c=a.person;local e=k.Cities()[d]if not e or e.ghost then return nil end
local ap=d9 or((c and c.edu or 1)+1)if ap>4 then return nil end
if ap==2 then
if(e.services and e.services[1]and e.services[1].open>0)or(e.class or 1)>=2 and not a.Works.lacks(d,1)then
return{targetEdu=2,name=b(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif ap==3 then
if(e.class or 1)>=2 then
return{targetEdu=3,name=b(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(e.services and e.services[10]and e.services[10].open>0)then
return{targetEdu=3,name=b(false,'Correspondence college'),classes=14,fee=46}end
elseif ap==4 then
if e.services and e.services[2]and e.services[2].open>0 then
return{targetEdu=4,name=b(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(e.power or 0)>=65 and(e.class or 1)>=2 then
return{targetEdu=4,name=b(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
function f.findNearestSchools(et)local y={}local aG,bc=k.xy(a.hero)local dN=k.S(a.hero)for d,m in ipairs(k.Cities())do
if d~=dN and not m.ghost then
local A=f.availableCourse(d,et)if A then
local a7,a8=k.xy(m.cells[1])
local cy=math.abs(aG-a7)+math.abs(bc-a8)local aM=k.routeSteps(m.cells[1])local T=k.routeCost(m.cells[1])local by=(m.services and m.services[2]and m.services[2].open>0)and true or false
local fc=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(m))or 8
local _=N and N.econState and N.econState(m)y[#y+1]={cid=d,city=m,hex=m.cells[1],distKm=q(5,cy*5),steps=aM,sortKey=(T or(cy*12))-(by and 8 or 0),crs=A,hasUni=by,wkRent=fc,econTag=_ and _.tag or'',}end
end
end
table.sort(y,function(z,M)return z.sortKey<M.sortKey end)return y
end
function f.enroll(A,bj)local c=a.person
if not A or f.course then return false end
if bj then
if not(a.Jobs and a.Jobs.current)then return false,b(false,'Employer required')end
elseif c.cash<A.fee then
return false,b(false,'Tuition needed: ')..a.dollars(A.fee)end
return o.tx(function()if not bj then c.cash=c.cash-A.fee end
local b_=q(0,(c.stats and c.stats[4]or 5)-5)local S=q(4,A.classes-b_)
f.course={targetEdu=A.targetEdu,cid=k.S(a.hero)or 1,name=A.name,classesNeed=S,classesDone=0,missed=0,sponsored=bj and true or false,bondWeeks=bj and 8 or 0,fee=A.fee,}if bj then f.bond={weeks=8,fee=A.fee}end
return true
end)end
function f.onJobQuit()local M,c=f.bond,a.person
if not M or not c then return end
local dY=q(1,E(M.fee*M.weeks/8))local bD=B(c.cash,dY)c.cash=c.cash-bD;c.rentDebt=c.rentDebt or 0
f.bond=nil
if f.course then f.course.sponsored=false end
a.log(b(false,'Study'),b(false,'Tuition bond broken: paid back $'..bD..'.'))end
local function cJ(A,w)local c=a.person
c.edu=q(c.edu or 1,A.targetEdu)if c.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if A.targetEdu>=4 then a.Odds.grow(6,100)end
end
f.course=nil
local L=b(false,'Graduated: ')..A.name..b(false,'. Intellect ')..c.stats[4]..'/10.'a.log(b(false,'Diploma'),L)if w then w.stopReason=L else a.err=L end
end
function f.accrueLoanDays(p,br)if not p or p.principal<=0 or br<=0 then return 0 end
local cp=aw(p.principal*p.rate*br/365.0)p.accruedInt=aw((p.accruedInt or 0)+cp)return cp
end
function f.payLoan(p,aA)local c=a.person
if p then aA=B(aA,aw((p.principal or 0)+(p.accruedInt or 0)))end
if not p or not c or aA<=0 or c.cash<math.ceil(aA)then return false end
return o.tx(function()local dy=math.ceil(aA)c.cash=c.cash-dy
local cW=B(p.accruedInt or 0,aA)
p.accruedInt=aw((p.accruedInt or 0)-cW)local eG=aw(aA-cW)p.principal=q(0,aw(p.principal-eG))p.stage=0
p.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function f.creditLimit()local bd=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
bd=bd+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for C,cG in ipairs(a.Biz and a.Biz.firms or{})do if not cG.illegal then bd=bd+q(0,cG.lastProfit or 0)end end
local au=Q(bd*8/10)*10
if a.person.traits and a.person.traits.record then au=Q(au/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then au=q(1000,au)end
return au
end
function f.garnish(ai)local cf=0
for C,p in ipairs(f.loans)do
if p.principal>0 and(p.stage or 0)>=3 then
local v=B(Q(ai/4),math.ceil(p.principal+p.accruedInt))
if v>0 then
local O=B(p.accruedInt,v)p.accruedInt=aw(p.accruedInt-O)p.principal=q(0,aw(p.principal-(v-O)))cf=cf+v
end
break
end
end
return cf
end
function f.takeLoan(b9,eN,e9,al,eh)local c=a.person;local d=k.S(a.hero);local e=k.city(a.hero)
if not c or not d or not e or e.ghost then return false,b(false,'Need a town bank')end
local cM=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local ef=a.Items and next(a.Items.ownedHome)~=nil
for G=#f.loans,1,-1 do if f.loans[G].principal<=0 then table.remove(f.loans,G)end end
for C,V in ipairs(f.loans)do
if V.kind==(al or'general')then return false,b(false,'You already have such a loan. Pay it off first.')end
end
if al=='student'then
if not eh and not cM then
return false,b(false,'Student loan requires guarantor (trust 60+) or income')end
elseif not cM and not ef then
return false,b(false,'Bank requires verified income or owned property')
end
if al~='student'and al~='family'and b9>f.creditLimit()then
return false,b(false,'The bank offers at most ')..a.dollars(f.creditLimit())end
return o.tx(function()local ad=1
for C,V in ipairs(f.loans)do ad=q(ad,V.id+1)end
local p={id=ad,country=e.country,principal=aw(b9),rate=eN,accruedInt=0.0,weeklyPay=e9,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=al or'general',}f.loans[#f.loans+1]=p
c.cash=c.cash+Q(b9)return true,p
end)
end
function f.arrestChance(bN,dv)local eQ=bN and bN.d and bN.d.safe or 5
local R=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return D((dv or 18)+eQ*6-R,5,95)end
function f.mercy(s)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{Q(a.Odds.fame(s.cid)/5),{false,'your name'}},{s.hasLawyer and 22 or 0,{false,'the lawyer'}},{s.speech or 0,{false,'your speech'}},{a.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*B(4,a.Prison and a.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function f.openCase(d,bm,aQ,az,br)if a.Prison then az=B(120,E(az*(1+0.25*B(4,a.Prison.terms))))end
local bg=a.person;if bg and(bg.probation or 0)>(a.elapsed or 0)then az=B(120,az+10);bg.probation=nil end
if a.Mayor then a.Mayor.onCase(bm,az)end
local e=k.Cities()[d]local cx=e and e.country or 1
local s=f.legalCase
if s and s.country==cx then
if not s.charge:find(bm,1,true)then s.charge=s.charge..', '..a.lower(bm)end
s.fine=s.fine+aQ
s.prisonDays=B(120,q(s.prisonDays,az)+Q(B(s.prisonDays,az)/2))return s
end
f.legalCase={country=cx,cid=d,charge=bm,dueDay=(a.elapsed or 0)+(br or 3),fine=aQ,prisonDays=az,hasLawyer=false}return f.legalCase
end
function f.commitTheft()local d=k.S(a.hero);local e=k.city(a.hero);local c=a.person
if not d or not e or e.ghost or not c then return false end
if c.energy<20 then return false,b(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return o.tx(function()c.energy=c.energy-10
local ay=12+e.class*8
local bM=f.arrestChance(e,20)local I=a.rollHero(100)if I<=bM then
f.openCase(d,b(false,'Theft'),ay*2,14,3)for C,m in ipairs(X.contacts)do if m.cid==d then m.trust=q(0,m.trust-18)end end
return false,b(false,'Detained! Court hearing scheduled in 3 days.')else
c.cash=c.cash+ay
c.stress=D((c.stress or 0)+8,0,100)return true,b(false,'Stolen $')..ay
end
end)end
local cn={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function f.epitaph()local c=a.person
local m=cn[c.deathCause or'exhaustion']or cn.exhaustion
local bZ=b(m[1],m[2])if a.ru and c.sex==2 then bZ=bZ:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла ')end
return bZ..', '..k.shortPlace(a.hero)..', '..t.age(c)..b(false,' y')
end
function f.lifeSummary()local c=a.person
local y={}local bX,u=0,nil
bX=a.Items and#a.Items.allProps()or 0
for C,m in ipairs(X.contacts)do if not u or(m.trust or 0)>u.trust then u=m end end
y[#y+1]=b(false,'Lived in the game: ')..Q((a.elapsed or 0)/365)..b(false,' y ')..((a.elapsed or 0)%365)..b(false,' d. Weeks worked: ')..(c.weeksExp or 0)..b(false,'.')
y[#y+1]=b(false,'Left behind: ')..a.dollars(c.cash)..(bX>0 and(b(false,', houses: ')..bX)or'')..((a.Biz and#a.Biz.firms>0)and(b(false,', firms: ')..#a.Biz.firms)or'')..'.'local aX,aH=0,0
for G,l in pairs(c.crafts or{})do if l>aH then aX,aH=G,l end end
if aH>0 then y[#y+1]=b(false,'Best craft: ')..t.craftName(aX)..' '..aH..'/100.'end
if u and u.trust>=30 then y[#y+1]=b(false,'Remembered by: ')..u.name..'.'end
if a.Past then
local a2={}for O=2,#a.Past.life do local at=a.Past.life[O];if at[4]then a2[#a2+1]=at[2]..': '..at[3]end end
for O=q(1,#a2-2),#a2 do y[#y+1]=a2[O]end
end
if a.Story and a.Story.epitaphLine then local R=a.Story.epitaphLine();if R then y[#y+1]=R end end
return y
end
function f.checkDeathBio()local c=a.person
if c and not c.alive and not f.bioSaved then
f.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;c.job=nil end
local fj=t.birthYear(c)..'–'..a.year
local cD=f.epitaph()local ec=table.concat(t.bioLines(c),'\n')..'\n'..table.concat(f.lifeSummary(),'\n')..'\n'..cD
if a0 then a0.saveCompletedBio(c.name,fj,cD,ec)end
a.dirty=true
a.screen='bio_end'end
end
local function eD(c,w)if f.recovery then
f.recovery.daysLeft=f.recovery.daysLeft-1
t.heal(c,3)if f.recovery.daysLeft<=0 then
c.illness=0
f.recovery=nil
end
end
local A=f.course
local df=a.weekday()if A and df>=2 and df<=4 and f.prisonDays<=0 then
if(a.hour or 16)<18 and c.energy>=14 and k.S(a.hero)==A.cid then
c.energy=q(0,c.energy-10)A.classesDone=A.classesDone+1
if A.classesDone>=A.classesNeed then cJ(A,w)end
else
A.missed=(A.missed or 0)+1
end
end
local bP=k.C(a.hero)for C,p in ipairs(f.loans)do
if p.principal>0 then
f.accrueLoanDays(p,1)if(a.elapsed or 0)>=p.nextDueDay then
p.nextDueDay=(a.elapsed or 0)+7
if c.cash>=p.weeklyPay then
f.payLoan(p,B(p.principal+p.accruedInt,p.weeklyPay))
else
local aS=bP==p.country
p.stage=(p.stage or 0)+1
if p.stage==1 and w then
w.stopReason=b(false,'Loan payment overdue: $')..p.weeklyPay..'.'elseif p.stage==3 and w then
w.stopReason=b(false,'The bank will take a quarter of your wages.')
elseif p.stage==4 and w then
w.stopReason=b(false,'Court debt judgment issued')elseif p.stage>=5 and aS and p.kind~='family'and f.countryLaw(p.country).debtArrest and f.prisonDays==0 then
f.prisonDays=7;p.stage=2
if a.Prison then a.Prison.enter(7)end
if w then w.stopReason=b(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
local s=f.legalCase
if s and not s.absent and bP~=s.country and(a.elapsed or 0)>=s.dueDay+30 then
s.absent=true;s.prisonDays=B(120,s.prisonDays+7);s.fine=Q(s.fine*1.5)if w then w.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
end
if s and(a.elapsed or 0)>=s.dueDay and bP==s.country and f.prisonDays<=0 then
local aR=f.countryLaw(s.country)if a.Odds.hit((f.mercy(s)))then
f.legalCase=nil;a.Odds.xp(6)a.log(b(false,'Court'),b(false,'Acquitted: ')..s.charge..'.')if w then w.stopReason=b(false,'The court acquitted you. The judge asked you to keep out of his sight.')end
elseif not(c.probation)and(a.Prison and a.Prison.terms or 0)==0 and s.prisonDays<=30 and not(c.traits and c.traits.record)and c.cash<s.fine then
f.legalCase=nil;c.probation=(a.elapsed or 0)+180
a.log(b(false,'Court'),b(false,'A suspended sentence for half a year: ')..s.charge..'.')
if w then w.stopReason=b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.')end
elseif s.hasLawyer and ac(s.cid,a.elapsed or 1,10)<=aR.courtIndep then
local bD=B(c.cash,Q(s.fine*0.5))c.cash=c.cash-bD
f.legalCase=nil
if w then w.stopReason=b(false,'Lawyer secured a fine instead of prison!')end
elseif c.cash>=s.fine and s.prisonDays<=14 then
c.cash=c.cash-s.fine
f.legalCase=nil
if w then w.stopReason=b(false,'Court collected fine of $'..s.fine)end
else
f.prisonDays=s.prisonDays;f.servedDays=0
c.traits=c.traits or{};c.traits.record=true
f.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
if a.Prison then a.Prison.enter(f.prisonDays)end
if w then w.stopReason=b(false,'Court sentence: '..f.prisonDays..' days in prison')end
end
end
if f.prisonDays>0 then
f.prisonDays=f.prisonDays-1
f.servedDays=(f.servedDays or 0)+1
c.stress=D((c.stress or 0)+2,0,100)if f.prisonDays==0 then
a.log(b(false,'Court'),b(false,'Sentence served, you are free.'))
if w then w.stopReason=b(false,'Sentence served, you are free.')end
end
end
f.checkDeathBio()end
local function dT()local c=a.person;local d=k.S(a.hero)a.header(b(false,'Getting treated'),b(false,'Health ')..c.health..'/100 · '..t.illName(c.illness)..(f.recovery and(b(false,' · recovering, ')..f.recovery.daysLeft..b(false,' d'))or''))
local g=72
if(c.meds or 0)>0 and(c.illness or 0)>0 then
a.btn(8,g,464,56,b(false,'Take your medicine (have ')..c.meds..')',function()o.tx(function()c.meds=c.meds-1;c.illness=q(0,c.illness-1);t.heal(c,6)end)end)g=g+64
end
if d then
local aL,L=f.localClinicState(d)a.bold(16,g+4,k.title(k.Cities()[d])..': '..L,448,18)g=g+34
if aL=='open'then
local aP=6+(c.illness or 0)*4
a.btn(8,g,228,60,b(false,'See a doctor · 2 h · $')..aP,function()local x,K=f.visitClinic(d);a.err=x and b(false,'The doctor examined you and prescribed treatment.')or K
end)a.btn(244,g,228,60,b(false,'Free queue · 5 h'),function()local x,K=f.charityVisit(d);a.err=x and b(false,'You were seen for free. Recovery will be slower.')or K
end)g=g+70
end
end
a.line(14,g,466,g)a.bold(16,g+8,b(false,'Other hospitals nearby'),448,18)g=g+36
local bz=f.findNearestClinics()local U=0
for C,ah in ipairs(bz)do
if ah.cid~=d and U<4 and g+76<=684 then
U=U+1
local d5=ah.cost and t.stepEnergy(c,ah.cost)or 999
local bQ=(c.illness or 0)>=2 or c.health<=35 or d5>c.energy
a.card(8,g,464,72)a.bold(16,g+8,k.title(ah.city),310,19)a.text(16,g+38,(ah.steps and(b(false,'on foot, steps: ')..ah.steps)or b(false,'by transport only'))..(bQ and b(false,' · walking is risky')or''),316,17)
a.btn(334,g+10,130,52,bQ and b(false,'Tickets')or b(false,'Route'),function()a.sel=ah.hex
if bQ and d then a.open('transit',1)else a.screen='trip'end
end)g=g+80
end
end
if U==0 then a.text(16,g,b(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(d and'place'or'hero'))end
local function eI(I)return string.format('%.1f%%',I*100)end
local function bS(bC)local c=a.person;local d=k.S(a.hero);local e=k.city(a.hero)if d and e and e.ghost then d=nil end
a.header(bC==1 and b(false,'Study')or bC==2 and b(false,'Bank')or b(false,'Court and law'),d and k.title(e)or nil)
if bC==1 then
local ez=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,76,b(false,'Education: ')..ez[c.edu or 1]..' ('..(c.edu or 1)..b(false,' of 4) · intellect ')..(c.stats and c.stats[4]or 5),448,18)
local g=106
if f.course then
local m=f.course
local a3=k.Cities()[m.cid]local c9=(d==m.cid)a.bold(16,g,m.name..(a3 and(' · '..k.title(a3))or''),448,19)a.bar(g+30,b(false,'Lessons'),m.classesDone,m.classesNeed)g=a.wrap(c9 and b(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..m.missed..'.'
or b(false,'You left the study town: classes are missed. Missed: ')..m.missed..'.',g+72,444,24)+8
if c9 then
a.btn(8,g,464,58,b(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if f.lastSelfStudyDay==a.elapsed then a.err=b(false,'You have already studied today.');return end
if c.energy<24 then a.err=b(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
f.lastSelfStudyDay=a.elapsed or 0
c.energy=q(0,c.energy-16)m.classesDone=m.classesDone+1
if m.classesDone>=m.classesNeed then cJ(m)end
end)elseif d and f.availableCourse(d,m.targetEdu)then
a.btn(8,g,464,58,b(false,'Transfer here · $12'),function()
if c.cash<12 then a.err=b(false,'You need $12.');return end
o.tx(function()c.cash=c.cash-12;m.cid=d end)end)elseif a3 then
a.btn(8,g,464,58,b(false,'Way back: ')..k.title(a3),function()a.sel=a3.cells[1];a.screen='trip'end)
end
a.btn(8,g+66,464,54,b(false,'Drop out'),function()a.confirm(b(false,'Drop out?'),b(false,'Finished lessons and the fee are lost.'),function()o.tx(function()f.course=nil end)end,b(false,'Drop out'))
end)if f.bond then a.wrap(b(false,'Your employer paid: work ')..f.bond.weeks..b(false,' more weeks or return part of the fee.'),g+134,444,24)end
elseif(c.edu or 1)>=4 then
g=a.wrap(b(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),g,444,26)+10
if d and e.services and e.services[2]and e.services[2].open>0 then
a.btn(8,g,464,60,b(false,'University seminar · $35, 3 h, 16 energy'),function()if f.lastSelfStudyDay==a.elapsed then a.err=b(false,'Enough science for today.');return end
if c.cash<35 or c.energy<20 then a.err=b(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
f.lastSelfStudyDay=a.elapsed
c.cash=c.cash-35;c.energy=c.energy-16
t.gainCraft(c,13,5);t.gainCraft(c,14,3)end)end
else
local ap=(c.edu or 1)+1
local A=d and f.availableCourse(d,ap)if A then
a.bold(16,g,A.name,448,20)g=a.wrap(b(false,'Lessons: ')..A.classes..b(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),g+30,444,24)+8
a.btn(8,g,464,60,b(false,'Enroll and pay · $')..A.fee,function()local x,K=f.enroll(A,false);a.err=not x and K or nil
end)g=g+68
if a.Jobs and a.Jobs.current then
a.btn(8,g,464,60,b(false,'Let the employer pay · 8 weeks bond'),function()
local x,K=f.enroll(A,true);a.err=not x and K or nil
end)g=g+68
end
elseif d then
g=a.wrap((ap==4 and b(false,'A university')or ap==3 and b(false,'A college')or b(false,'A school'))..b(false,' is not available here.'),g,444,26)+4
end
local aS=f.findNearestSchools(A and 4 or ap)if not(A and ap==4)and#aS>0 then
a.bold(16,g+6,A and b(false,'Where the university is:')or b(false,'Nearest towns that teach it:'),448,18)
g=g+34
for O=1,B(4,#aS)do
if g+72<=772 then
local R=aS[O]a.card(8,g,464,70)a.bold(16,g+8,k.title(R.city)..' · ~'..R.distKm..b(false,' km'),320,19)a.text(16,g+38,b(false,'fee $')..R.crs.fee..b(false,' · room $')..R.wkRent..b(false,'/wk · ')..R.econTag,320,17)
a.btn(340,g+9,124,52,b(false,'Route'),function()a.sel=R.hex;a.screen='trip'end)g=g+78
end
end
elseif not A and#aS==0 then
a.wrap(b(false,'Nobody teaches it nearby. Try later: schools open and close.'),g+8,444,24)
end
end
elseif bC==2 then
local g=74
local cq=false
for C,p in ipairs(f.loans)do
if p.principal>0 and g<480 then
cq=true
local cj=p.principal+p.accruedInt
a.card(8,g,464,112)a.bold(16,g+6,(p.kind=='family'and b(false,'Family debt')or p.kind=='student'and b(false,'Student loan')or b(false,'Loan'))..' · '..string.format('$%.2f',cj),444,20)
local eY=({[0]=b(false,'on time'),b(false,'overdue'),b(false,'second notice'),b(false,'wage garnishment'),b(false,'court order')})[B(4,p.stage or 0)]a.text(16,g+34,eI(p.rate)..b(false,' a year · $')..p.weeklyPay..b(false,'/wk · ')..eY,444,17)
a.btn(14,g+60,224,46,b(false,'Pay $25'),function()if not f.payLoan(p,25)then a.err=b(false,'Not enough money.')end
end)a.btn(242,g+60,224,46,b(false,'Pay off'),function()if not f.payLoan(p,cj)then a.err=b(false,'You need ')..a.dollars(math.ceil(cj))end
end)g=g+120
end
end
if not cq then a.text(16,g+4,b(false,'You have no loans.'),448,18);g=g+32 end
if d then
local au=f.creditLimit()g=a.wrap(au>0 and b(false,'The bank offers up to ')..a.dollars(au)..b(false,' at 10.4% a year.')
or b(false,'Without a job, business or house only a student loan is possible.'),g+4,444,24)+8
local v=8
for C,a1 in ipairs({100,400,1000})do
if a1<=au then
a.btn(v,g,149,60,'$'..a1,function()local dh=math.ceil(a1*0.025)
a.confirm(b(false,'Take a loan of $')..a1..'?',b(false,'Payment $')..dh..b(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local x,K=f.takeLoan(a1,0.104,dh,'general',false);a.err=not x and K or nil
end,b(false,'Take it'))end)v=v+157
end
end
if v>8 then g=g+70 end
a.btn(8,g,464,60,b(false,'Student loan $120 · 7.5% · $8 a week'),function()
local cI=false
for C,m in ipairs(X.contacts)do if(m.trust or 0)>=60 then cI=true end end
local x,K=f.takeLoan(120,0.075,8,'student',cI);a.err=not x and K or nil
end)else
a.text(16,g+8,b(false,'Banks are only in towns.'),448,18)end
else
local aR=f.countryLaw(k.C(a.hero))local g=76
a.bold(16,g,k.title(k.Countries()[k.C(a.hero)]or{})or'',448,20)g=a.wrap((aR.betRule==0 and b(false,'Betting is allowed. ')or aR.betRule==1 and b(false,'Betting needs a licence. ')or b(false,'Betting is banned. '))
..(aR.debtArrest and b(false,'Debtors may be jailed for a week. ')or b(false,'No jail for debts. '))..(aR.courtIndep>=7 and b(false,'Courts are independent and a lawyer often helps.')or b(false,'Courts are not independent; a lawyer helps little.')),g+30,444,24)+10
if f.legalCase then
local s=f.legalCase
a.card(8,g,464,92)a.bold(16,g+8,b(false,'Case: ')..s.charge,444,19)local cA=s.dueDay-(a.elapsed or 0)a.text(16,g+36,b(false,'fine $')..s.fine..b(false,' or up to ')..s.prisonDays..b(false,' days in jail'),444,17)
a.text(16,g+60,cA>0 and(b(false,'hearing in ')..cA..b(false,' d'))or b(false,'the court is waiting'),444,17)g=g+100
if not s.hasLawyer then
a.btn(8,g,464,60,b(false,'Hire a lawyer · $35'),function()if c.cash<35 then a.err=b(false,'You need $35.');return end
o.tx(function()c.cash=c.cash-35;s.hasLawyer=true end)end)else a.text(16,g+6,b(false,'Your lawyer is preparing.'),448,18)end
g=g+66
if a.Hands and f.defend and not s.speech then a.btn(8,g,464,60,b(false,'Defend yourself · 2 h'),f.defend);g=g+68 end
local es,ey=f.mercy(s);a.text(16,g,b(false,'Acquittal: ')..es..b(false,' of 100 · ')..a.Odds.why(ey,2),448,15);g=g+24
end
if d then
a.btn(8,g,464,60,b(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(d and'place'or'deals'))
end
local function dS()local c=a.person
if not c then a.screen='start';return end
a.header(b(false,'A life has ended'))a.bold(16,92,c.name,448,30)a.text(16,134,t.birthYear(c)..'–'..a.year,448,22)local g=a.wrap((f.epitaph()..'.'):gsub('%.%.$','.')..(c.deathNote and' '..c.deathNote or''),172,444,26)+8
a.line(14,g,466,g);g=g+10
for C,R in ipairs(f.lifeSummary())do g=a.wrap(R,g,444,26)+8 end
local cT=t.bioLines(c)local cO=a.Family and#a.Family.heirs()or 0
for O=1,#cT do if g<(cO>0 and 420 or 500)then g=a.wrap(cT[O],g,444,22,2)+6 end end
if cO>0 then a.btn(8,496,464,64,b(false,'Go on as your child'),a.go('heir'))end
a.btn(8,568,464,64,b(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,b(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,b(false,'Main screen'),function()a.inGame=false;a.screen='start'end)
end
function f.pack()local m=f.course
local dM=m and table.concat({m.targetEdu,m.cid,a9(m.name),m.classesNeed,m.classesDone,m.missed,m.sponsored and 1 or 0},':')or''local b1={}for C,V in ipairs(f.loans)do
b1[#b1+1]=table.concat({V.id,V.country,string.format('%.2f',V.principal),string.format('%.4f',V.rate),string.format('%.2f',V.accruedInt),V.weeklyPay,V.nextDueDay,V.stage,V.kind},':')
end
return f.prisonDays..'|'..dM..'|'..table.concat(b1,',')end
function f.unpack(ab)f.course,f.loans,f.legalCase,f.recovery,f.prisonDays,f.bioSaved=nil,{},nil,nil,0,false
f.bond,f.charityDay,f.lastSelfStudyDay,f.visitDay,f.servedDays=nil,-99,-1,nil,0
if not ab or ab==''then return end
local eJ,bO,er=ab:match('^(%d+)|([^|]*)|(.*)$')f.prisonDays=tonumber(eJ)or 0
if bO and bO~=''then
local de,d,b4,dE,dz,ew,eX=bO:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if de then
f.course={targetEdu=tonumber(de),cid=tonumber(d),name=bl(b4),classesNeed=tonumber(dE),classesDone=tonumber(dz),missed=tonumber(ew),sponsored=eX=='1'}
end
end
for bk in(er or''):gmatch('[^,]+')do
local ad,dG,bg,eP,dm,fd,eA,aL,el=bk:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if ad then
f.loans[#f.loans+1]={id=tonumber(ad),country=tonumber(dG),principal=tonumber(bg),rate=tonumber(eP),
accruedInt=tonumber(dm),weeklyPay=tonumber(fd),nextDueDay=tonumber(eA),stage=tonumber(aL),kind=el}end
end
end
a.EduLaw=f
o.reg('edu_law',{countryLaw=f.countryLaw,arrestChance=f.arrestChance,accrueLoanDays=f.accrueLoanDays,payLoan=f.payLoan,
checkDeathBio=f.checkDeathBio,day_step=eD,week_end=function()local M=f.bond
if M and a.Jobs and a.Jobs.current then
M.weeks=M.weeks-1
if M.weeks<=0 then f.bond=nil end
end
end,extra=function()local m=f.course
return{lc=f.legalCase,rec=f.recovery,bond=f.bond,ch=f.charityDay,st=f.lastSelfStudyDay,
v=f.visitDay,sd=f.servedDays,bio=f.bioSaved,fee=m and m.fee}end,setExtra=function(v)f.legalCase,f.recovery,f.bond=v.lc,v.rec,v.bond
f.charityDay,f.lastSelfStudyDay,f.visitDay,f.servedDays=v.ch or-99,v.st or-1,v.v,v.sd or 0
f.bioSaved=v.bio or false
if f.course then f.course.fee=v.fee or 40 end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(ag)for C,V in ipairs(f.loans)do
if V.principal>0 then
ag[#ag+1]={string.format('%s: $%.2f (+$%.2f)',b(false,'Loan'),V.principal,V.accruedInt),function()a.open('bank',1)end}
break
end
end
if f.course then
ag[#ag+1]={b(false,'Course: ')..f.course.classesDone..'/'..f.course.classesNeed,function()a.open('edu_law',1)end}end
if f.legalCase then
ag[#ag+1]={b(false,'Court in ')..q(0,f.legalCase.dueDay-(a.elapsed or 0))..b(false,' d: ')..f.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=dT,edu_law=function()bS(1)end,bank=function()bS(2)end,law=function()bS(3)end,bio_end=dS,},})
end
