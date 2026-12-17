return function()
local d=L17
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,b9=b.L,b.Ltbl
local r,_,aa=b.World,b.Civic,b.Know
local cB={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cA={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local c0={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local c_={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local c3={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fC={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local T={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function T.friendTier(bF)bF=bF or 10
if bF>=80 then return c(false,'Close friend')
elseif bF>=55 then return c(false,'Friend')elseif bF>=30 then return c(false,'Buddy')elseif bF>=12 then return c(false,'Acquaintance')else return c(false,'Stranger')end
end
function T.findTrust(h,aF)for I,g in ipairs(aa.contacts)do
if g.cid==h and g.name==aF then return g.trust or 15 end
end
return 10
end
function T.bond(a1,E)local g=aa.addContact(a1.name,a1.role,a1.cid,0)local b0=a1.cid..':'..a1.name
local eu=T.talkDay[b0]~=(b.elapsed or 0)local eK=g.trust or 14
if eu then
T.talkDay[b0]=b.elapsed or 0
g.trust=K(eK+(b.Story and b.Story.trustGain(b.person,E)or E),0,100)end
if eK<55 and g.trust>=55 then
b.log(c(false,'Friends'),c(false,'A new friend: ')..a1.name..'.')end
return g,eu
end
function T.townPeople(h)
local f=r.Cities()[h]if not f or f.ghost then return{}end
local o,v=b.Hero,b.Jobs
local dg=b.Under and b.Under.deadNpcs or{}local ao={}for aY=1,5 do
local bD,bl,by,fb=h*61+aY*17,nil,nil,nil
for I=0,4 do
by=(bD%2==0)local a5=by and b9(cA,c_,(bD%#cA)+1)
or b9(cB,c0,(bD%#cB)+1)local e2=_.mayor({originId=h*13+aY*7}):match('%S+$')or''bl=a5..' '..e2
if by then
local eH;for I,g in ipairs(aa.contacts)do if g.name==bl then eH=true end end
if not eH and not dg[bl]then bl=a5..' '..b.Family.surname(e2,true)end
end
if not dg[bl]then break end
if b.Owner and b.Owner.gone(bl)>0 then fb=true;break end
bD=bD+1009
end
if not fb and not dg[bl]then
local an=20+(bD*3)%42
local b2,b3,aL
if aY<=2 and v and v.current and v.current.cid==h then
aL=v.current.craftId or 3
b2=c(false,'Coworker')b3=(aY==1 and c(false,'Colleague · ')or c(false,'Senior · '))..o.craftName(aL)elseif aY==1 then
aL=1
b2=c(false,'Workshop')b3=o.craftName(aL)
elseif aY==2 then
aL=(f.now>0 and v and v.craftForCityPlant and v.craftForCityPlant(f))or 4
b2=c(false,'Factory gate')b3=o.craftName(aL)elseif aY==3 or aY==4 then
aL=aY==3 and 9 or((h+aY)%8+1)b2=c(false,'At cafe')
b3=aY==3 and c(false,'Cafe host')or(c(false,'Local · ')..o.craftName(aL))else
aL=12
b2=c(false,'Neighbor')b3=(f.services and f.services[3]and f.services[3].open>0)and c(false,'Clinic medic')or c(false,'Old-timer')
end
local hI=b9(c3,fC,(bD%#c3)+1)local bF=T.findTrust(h,bl)ao[#ao+1]={slot=aY,cid=h,name=bl,age=an,place=b2,role=b3,craftId=aL,trait=hI,tr=(bD%#c3)+1,trust=bF,fem=by,
}end
end
return ao
end
function T.tryTriggerFriendRequest(j,cM)if T.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local bN=b.elapsed or 0
if not cM and(bN-(T.lastReqDay or-40))<28 then return false end
local eg=r.S(b.hero)local cf={}for ds,g in ipairs(aa.contacts)do
local gL=T.friendReqDay[g.name]or-99
if(g.trust or 0)>=32 and g.cid==eg and(cM or(bN-gL)>=56)then
cf[#cf+1]={idx=ds,c=g}end
end
if#cf==0 then return false end
if not cM and b.rollHero(100)>22 then return false end
local bs=cf[b.rollHero(#cf)]local g=bs.c
local a=b.person
local gF=b.Politics and b.Politics.mayorCid==eg
local cO=b.Jobs and b.Jobs.current~=nil
local a9={1,2,3,4}if cO then a9[#a9+1]=5 end
if gF or(a and a.hasRec)then a9[#a9+1]=6 end
local bd=a9[b.rollHero(#a9)]if bd==T.lastReqTpl and#a9>1 then
bd=a9[1]==bd and a9[2]or a9[1]end
T.lastReqTpl=bd
T.lastReqDay=bN
T.friendReqDay[g.name]=bN
local f1=(cO and m(6,D(b.Jobs.current.weeklyPay/5)))or 10
local bh=bd==1 and(24+b.rollHero(5)*6)or bd==2 and 30
or bd==3 and 10
or bd==4 and 8
or bd==5 and f1
or 16
T.pendingReq={idx=bs.idx,name=g.name,role=g.role,cid=g.cid,
tpl=bd,amt=bh,}if not cM and b.Habit and b.Habit.settleFriend()then return false end
if j then
j.stopReason=c(false,'Friend ('..g.name..') asks for help!')end
b.screen='friend_req'return true
end
local dY={{false,'money for a doctor'},{false,'a deposit for a room'},{false,'repairs'},{false,'moving house'},{false,'covering a shift'}}T.ASKS=dY
local function ej(...)return(d.F[3009]or d.cold(3009,function()return dY,d,aa,c,T,b,K,m,D end))(...)end
function T.settle(z)return ej(z)end
b.Social=T
d.reg('social',{townPeople=T.townPeople,tryTriggerFriendRequest=T.tryTriggerFriendRequest,day_step=function(a,j)
for z=#T.owedReturns,1,-1 do
local a7=T.owedReturns[z]if(b.elapsed or 0)>=a7.dueDay then
a.cash=a.cash+a7.amt
if a7.fullAmt and a7.amt<a7.fullAmt then
b.log(c(false,'Friends'),c(false,a7.name..' could only repay $'..a7.amt..' of $'..a7.fullAmt..'.'))
else
b.log(c(false,'Friends'),c(false,a7.name..' repaid $'..a7.amt..'!'))end
table.remove(T.owedReturns,z)end
end
end,week_end=function(a,j)local aP=b.elapsed or 0
for I,g in ipairs(aa.contacts)do
local gK=T.talkDay[g.cid..':'..g.name]or-99
if(g.trust or 0)>15 and aP-gK>14 then g.trust=g.trust-1 end
end
for q,H in pairs(T.talkDay)do if aP-H>60 then T.talkDay[q]=nil end end
T.tryTriggerFriendRequest(j)end,extra=function()return{ow=T.owedReturns,pr=T.pendingReq,ld=T.lastReqDay,lt=T.lastReqTpl,fd=T.friendReqDay,hd=T.helpedDay,td=T.talkDay}
end,setExtra=function(k)T.owedReturns,T.pendingReq=k.ow or{},k.pr
T.lastReqDay,T.lastReqTpl=k.ld or-40,k.lt or 0
T.friendReqDay,T.helpedDay,T.talkDay=k.fd or{},k.hd or{},k.td or{}T.selectedNpc,T.lastLine=nil,nil
end,screens={friend_req=ej},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,b9,aC,aD=b.L,b.Ltbl,b.esc,b.unesc
local r=b.World
local cB={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local c0={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local cA={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local c_={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local fr={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fq={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local fA={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local fz={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local fp={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fo={'Healthy','Mild illness','Severe illness','Critical condition'}
local o={}function o.statNames()return b.ru and fA or fz end
function o.illName(gP)return b9(fp,fo,(gP or 0)+1)end
function o.rollName(a)local a5=a.sex==1 and(b.ru and cB or c0)or(b.ru and cA or c_)local R=b.ru and fr or fq
local q=b.rollHero(#R)a.name=a5[b.rollHero(#a5)]..' '..R[q]..(b.ru and a.sex==2 and(q==3 or q==4 or q>=7)and'а'or'')end
function o.reroll()b.hr=1+((b.hr or 19)+O(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+L(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}o.rollName(a)for I=1,15 do
local q=b.rollHero(6)while a.stats[q]>=9 do q=q%6+1 end
a.stats[q]=a.stats[q]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function o.freePoints(a)local N=a.stats
return 33-(N[1]+N[2]+N[3]+N[4]+N[5]+N[6])end
function o.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function o.age(a)if not a then return 22 end
local ce=a.birthY or o.birthYear(a)local eh=b.current()return b.year-ce-((eh<(a.m or 7)or(eh==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function o.spawn(aJ)local b8=r.Cities()local bm={}for S,f in ipairs(b8)do
if not f.ghost and f.pop>0 and(not f.roadNet or f.roadNet==r.mainNet)then bm[#bm+1]=S end
end
local a=aJ or b.person or o.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=o.birthYear(a)local bz=bm[b.rollHero(#bm)]for I=1,12 do
local e8=bm[b.rollHero(#bm)]if(b8[e8].founded or 1500)<=a.birthY then bz=e8;break end
end
a.home=bz
local bv=b.rollHero(3)==1 and bm[b.rollHero(#bm)]or bz
local bV=d.mods.story
if bV and bV.pickTown then
local cY,gU=bV.pickTown(bm)if cY then bv=cY;if gU then bz=cY;a.home=cY end end
end
a.startCid=bv
a.start=b8[bv].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cm=b8[bz]local er=b.rollHero(100)a.familyTier=er<=20 and 3 or er<=68 and 2 or 1
local gB=cm.services and cm.services[1]and cm.services[1].open>0
a.edu=1
if gB and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cm.services[2]and cm.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))
a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=bv==bz and'relatives'or'none'a.homeCid=bv==bz and bz or 0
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
b.log('',c(false,
a.name..' begins adult life in '..r.title(b8[bv])..'.'))end
if b.Know then b.Know.onArrive(bv)end
if b.Store then b.Store.swapActiveTown(bv)end
if bV and bV.begin then bV.begin(a,bv)end
if b.Family then b.Family.begin(a)end
return a
end
local fh={[0]=0,8,18,40,65}local fi={[0]=0.0,0.4,0.8,1.6,2.6}function o.maxVolume(a)local I,d9=0,0
if d.mods.transit and d.mods.transit.cargoBonus then I,d9=d.mods.transit.cargoBonus()end
return d.cfg.baseBagLiters+(fh[a.bagType or 0]or 0)+(d9 or 0)
end
function o.trait(a,aF)return a and a.traits and a.traits[aF]end
function o.maxWeight(a)local da=(o.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if d.mods.transit and d.mods.transit.cargoBonus then da=da+(d.mods.transit.cargoBonus()or 0)end
return d.cfg.baseCarryKg+d.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(da or 0)end
function o.curWeight(a)local bH=fi[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if d.mods.items_housing and d.mods.items_housing.bagWeight then
bH=bH+d.mods.items_housing.bagWeight()end
return D(bH*10)/10
end
function o.curVolume(a)local bH=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if d.mods.items_housing and d.mods.items_housing.bagVolume then
bH=bH+d.mods.items_housing.bagVolume()
end
return D(bH*10)/10
end
function o.stepEnergy(...)return(d.F[3010]or d.cold(3010,function()return d,o,b,K,m end))(...)end
function o.healthCap(a)local an=o.age(a)local db=100-m(0,an-50)-m(0,an-70)
if o.trait(a,'lungs')then db=db-10 end
return K(db,25,100)end
function o.heal(a,E)if a.health<o.healthCap(a)then a.health=L(o.healthCap(a),a.health+E)end
end
function o.illnessRisk(a,bb)local u,dX=2,{}local function az(E,hi,gr)u=u+E;dX[#dX+1]=c(hi,gr)end
local f=r.city(b.hero)local U=b.current()if U==12 or U<=2 then
if b.Items and b.Items.hasItem(17)then u=u+0 else az(2,'зима без тёплой одежды','winter without a coat')end
end
if f and f.d and f.d.clean<=3 then az(3,'грязный город','dirty town')end
if a.satiety<30 then az(6,'недоедание','hunger')end
if a.energy<20 then az(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then az(3,'нервы','stress')end
if o.age(a)>55 then az(2,'возраст','age')end
if o.trait(a,'lungs')then az(4,'слабые лёгкие','weak lungs')end
if bb=='open'then az(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local V=b.Events.illnessRisk(r.S(b.hero))if V>0 then az(V,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then u=D(u/2)end
return u,dX
end
function o.sleepNight(a,bb,hU)local ba=bb=='home'and d.cfg.sleepHome
or bb=='dorm'and d.cfg.sleepDorm
or(bb=='tent'or bb=='ride')and d.cfg.sleepTent
or d.cfg.sleepOpen
if b.Odds then ba=ba+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then o.heal(a,1)end end
local b4=bb~='open'
if b.heat(b.hero)<=0 and not b4 then
ba=O(ba*0.5);a.health=m(0,a.health-6)end
if a.satiety<25 then ba=O(ba*0.65);a.health=m(0,a.health-3)end
a.energy=K(a.energy+ba,0,100)a.stress=m(0,D((a.stress or 0)*(bb=='home'and 0.86 or b4 and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=m(0,a.health-5)end
if a.illness==0 then
if b4 and a.satiety>=35 then o.heal(a,1)end
if b.rollHero(1000)<=o.illnessRisk(a,bb)then
a.illness=1
b.log(c(false,'Health'),c(false,'You caught a chill and feel weak.'))
end
elseif a.illness==1 then
local f_=bb=='home'and 40 or b4 and 25 or 5
local u=b.rollHero(100)if u<=f_ then a.illness=0
elseif u>(b4 and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b4 and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=m(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=K(D((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local U=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=K(U>60 and U-m(1,O((U-60)*0.1))or U<50 and U+1 or U,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function o.birthday(a)a.age=o.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=L(a.health,o.healthCap(a))
end
function o.migrateFrom11(...)return(d.F[3011]or d.cold(3011,function()return o,b,K end))(...)end
function o.bioLines(...)return(d.F[3012]or d.cold(3012,function()return c,r end))(...)end
local cy={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fj={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function o.craftName(h)return(b.ru and cy or fj)[h or 3]or cy[3]end
function o.brainy(g)return g~=nil and(g>=11 and g<=16 or g==22)end
function o.craftCount()return#cy end
function o.craftLevel(a,h)return(a and a.crafts and a.crafts[h])or 0 end
function o.craftWageBonusPct(a,h)local bn=o.craftLevel(a,h)local bA=o.brainy(h)and 0.40 or 0.25
return O(bn*bA)
end
function o.craftRankTitle(bn)if bn>=90 then return c(false,'Grandmaster')elseif bn>=70 then return c(false,'Senior Master')elseif bn>=45 then return c(false,'Master')elseif bn>=20 then return c(false,'Journeyman')else return c(false,'Apprentice')end
end
function o.gainCraft(a,h,bB)if not a or not h or h<1 or h>#cy then return 0 end
a.crafts=a.crafts or{}local cJ=a.crafts[h]or 0
bB=bB or 1;if bB>0 and b.Odds and b.Odds.has('learn')then bB=bB+O(bB/2)+(bB%2==1 and(b.elapsed or 0)%2 or 0)end
local cq=K(cJ+bB,0,100)
a.crafts[h]=cq
a.skills.work=m(a.skills.work or 5,cq)return cq
end
function o.pack()local a=b.person
if not a then return''end
local N=a.stats or{5,5,5,5,5,5}for I,q in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[q]=D(a[q]or 0)end
local a4={}for q,A in pairs(a.crafts or{})do if A>0 then a4[#a4+1]=q..':'..A end end
table.sort(a4)return table.concat({aC(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,N[1],N[2],N[3],N[4],N[5],N[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,aC(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,aC(table.concat(a4,';'))},',')
end
function o.unpack(Z)if not Z or Z==''then o.spawn();return end
local f={}for aw in(Z..','):gmatch('([^,]*),')do f[#f+1]=aw end
if#f<30 then o.spawn();return end
local ef={}if f[34]and f[34]~=''then
for g7 in aD(f[34]):gmatch('[^;]+')do
local q,A=g7:match('^(%d+):(%d+)$')if q then ef[tonumber(q)]=tonumber(A)end
end
end
b.person={name=aD(f[1]),sex=tonumber(f[2])or 1,age=tonumber(f[3])or 22,m=tonumber(f[4])or 7,day=tonumber(f[5])or 1,birthY=tonumber(f[6])or 1910,stats={tonumber(f[7]),tonumber(f[8]),tonumber(f[9]),tonumber(f[10]),tonumber(f[11]),tonumber(f[12])},
home=tonumber(f[13])or 1,startCid=tonumber(f[14])or 1,start=tonumber(f[15])or 1,familyTier=tonumber(f[16])or 2,edu=tonumber(f[17])or 1,cash=tonumber(f[18])or 0,chronic=tonumber(f[19])or 0,housing=aD(f[20]),homeCid=tonumber(f[21])or 0,health=tonumber(f[22])or 90,energy=tonumber(f[23])or 90,satiety=tonumber(f[24])or 80,
mood=tonumber(f[25])or 70,stress=tonumber(f[26])or 0,happy=tonumber(f[27])or 70,illness=tonumber(f[28])or 0,rations=tonumber(f[29])or 0,meds=tonumber(f[30])or 0,bagType=tonumber(f[31])or 1,tent=tonumber(f[32])==1,alive=tonumber(f[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=ef,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local dZ={}for q in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do dZ[q]=true end
function o.extra()local M={}for q,A in pairs(b.person or{})do if not dZ[q]and type(q)=='string'then M[q]=A end end
return M
end
function o.setExtra(f)if not b.person then return end
for q,A in pairs(f)do b.person[q]=A end
b.person.traits=b.person.traits or{}
end
b.Hero=o
d.reg('hero_health',o)
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aI=b.L,b.roll
local o=b.Hero
local ac={}b.Face=ac
ac.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},13},{{false,'Proportions'},7},{{false,'Mark'},6},}local ay,ao=1,nil
local aB=true
local bu,bj=math.sin,math.cos
local function J(a,br)
local E,M=#a/2,{}local function cE(z)if br then z=m(1,L(E,z))else z=(z-1)%E+1 end;return a[z*2-1],a[z*2]end
local q=E>18 and 2 or E>12 and 3 or 4
for z=1,br and E-1 or E do
local c5,c6=cE(z-1);local cd,ce=cE(z);local de,df=cE(z+1);local el,em=cE(z+2)for t=0,q-1 do
local f=t/q;local e4,e5=f*f,f*f*f
M[#M+1]=0.5*(2*cd+(de-c5)*f+(2*c5-5*cd+4*de-el)*e4+(3*cd-c5-3*de+el)*e5)M[#M+1]=0.5*(2*ce+(df-c6)*f+(2*c6-5*ce+4*df-em)*e4+(3*ce-c6-3*df+em)*e5)end
end
if br then M[#M+1],M[#M+2]=a[E*2-1],a[E*2]else M[#M+1],M[#M+2]=M[1],M[2]end
return M
end
local function eN(f)if#f>=4 then ao[#ao+1]=f end end
local function Y(t,al)for q=0,al or 1 do
local f={}for z=1,L(#t,120),2 do f[z]=D(t[z]*ay)+(q==1 and 1 or q==3 and-1 or 0);f[z+1]=D(t[z+1]*ay)+(q==2 and 1 or 0)end
eN(f)end
end
local function as(ab,al)for I,a in ipairs(ab)do Y(a,al)end end
local function bC(t,cl,cK,b6)local cH,cU=bj(b6 or 0),bu(b6 or 0)local a,bg,bT={},1e9,-1e9
for z=1,#t,2 do local k,F=t[z]*ay,t[z+1]*ay;a[z],a[z+1]=k*cH+F*cU,F*cH-k*cU;bg,bT=L(bg,a[z+1]),m(bT,a[z+1])end
local br={}local function M(g)if#g.p>(aB and 2 or 4)or#g.p==4 and math.abs(g.p[3]-g.p[1])>2 then eN(g.p)end end
local function az(g,k,F)if b6 then k,F=D(k*cH-F*cU),D(k*cU+F*cH)end;g.p[#g.p+1]=k;g.p[#g.p+1]=F end
for F=O(bg),O(bT),cl do
local A,aT=F+0.5,{}for z=1,#a-3,2 do local G,H=a[z+1],a[z+3];if(G<=A)~=(H<=A)then aT[#aT+1]=a[z]+(A-G)/(H-G)*(a[z+2]-a[z])end end
table.sort(aT)local cw={}for z=1,#aT-1,2 do
local C,G=D(aT[z]),D(aT[z+1])-1
if cK then
local y={}for I,g in ipairs(cK)do for V=1,#g-3,2 do local U,E=g[V+1]*ay,g[V+3]*ay;if(U<=A)~=(E<=A)then y[#y+1]=D((g[V]+(A/ay-g[V+1])/(g[V+3]-g[V+1])*(g[V+2]-g[V]))*ay)end end end
table.sort(y)for I,k in ipairs(y)do if k>C and k<G then cw[#cw+1]={C,k-1};C=k+1 end end
end
if G>=C then cw[#cw+1]={C,G}end
end
local aP={}for I,N in ipairs(cw)do
local g
for q,ag in ipairs(br)do if ag.a<=N[2]and ag.b>=N[1]then g=table.remove(br,q);break end end
if g and#g.p>108 then local E=#g.p;local f={p={g.p[E-1],g.p[E]},a=g.a,b=g.b,x=g.x};M(g);g=f end
if not g then g={p={},x=N[1]};az(g,N[1],F)else
local f=K(g.x,m(g.a,N[1]),L(g.b,N[2]))if cl==1 then if f~=g.x then az(g,f,F-1)end;az(g,f,F);g.x=f end
end
local V,e=N[1],N[2];if(g.x-V)>(e-g.x)then V,e=e,V end
if cl>1 or V~=g.x then az(g,V,F)end;az(g,e,F)g.a,g.b,g.x=N[1],N[2],e;aP[#aP+1]=g
end
for I,ag in ipairs(br)do M(ag)end
br=aP
end
for I,ag in ipairs(br)do M(ag)end
end
local function am(t,cK)bC(t,1,cK)end
local function bZ(t,b6,cl)if aB then bC(t,cl or 3,nil,b6 or 0.8)end end
local function aQ(t,gw)local bg,bT=1e9,-1e9
for z=2,#t,2 do bg,bT=L(bg,t[z]),m(bT,t[z])end
bg=m(bg,gw or bg)for F=O(bg*ay),O(bT*ay),3 do
local A,aT=(F+1.5)/ay,{}for z=1,#t-3,2 do local C,G,g,H=t[z],t[z+1],t[z+2],t[z+3];if(G<=A)~=(H<=A)then aT[#aT+1]=C+(A-G)/(H-G)*(g-C)end end
table.sort(aT)for z=1,#aT-1,2 do local C,G=D(aT[z]*ay),D(aT[z+1]*ay);if G>C then ao[#ao+1]={C,F,G-C,w=3}end end
end
end
local function at(k,F,W,y)ao[#ao+1]={D(k*ay),D(F*ay),m(1,D(W*ay)),w=m(1,D(y*ay))}end
local function gS(y)local M,E={},#y;for z=1,E,2 do M[#M+1]=50+y[z];M[#M+1]=y[z+1]end;for z=E-1,1,-2 do if y[z]>0 then M[#M+1]=50-y[z];M[#M+1]=y[z+1]end end;return M end
local function ev(a)local ag={};for z=1,#a,2 do ag[z],ag[z+1]=100-a[z],a[z+1]end;return ag end
local function aV(k,F,u,E,hj)local a={};E=E or 12;for q=0,E do local C=q/E*6.2832;a[#a+1]=k+bj(C)*u;a[#a+1]=F+bu(C)*(hj or u)end;return a end
local function bx(k,F,u)am(aV(k,F,u,8))end
local fy={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cD={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local d2={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cD,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cD,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cD,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cD,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function ac.parse(N)local f={}for E in tostring(N or''):gmatch('%d+')do f[#f+1]=tonumber(E)end
for q,a in ipairs(ac.PARTS)do f[q]=m(1,L(a[2],f[q]or 1))end
return f
end
local d0={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local c1={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function ac.random(hn,N,aK)local function u(q,E)return N and aI(N,990+q,E)or b.rollHero(E)end
local e=hn==2
local function aS(q,f)return f[u(q,#f)]end
local aq=e and aS(1,{6,7,8,9,10,14,15,16,7,14})or aS(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local fS=d0[aK]and u(13,4)>1 and d0[aK]or e and aS(10,{1,4,3,6,4})or aS(10,{1,2,3,5,6,2})local hE=c1[aK]and u(14,5)<=(aK==24 and 4 or 2)and not(e and c1[aK]==4)and c1[aK]or u(11,3)==1 and(e and aS(12,{2,9,6,3,9})or aS(12,{2,3,4,5,2,12}))or 1
return table.concat({e and aS(2,{1,2,4,5,7,8})or u(2,8),aq,u(3,3),e and aS(4,{1,2,4,4,6,5})or aS(4,{1,2,3,5,6,1}),e and aS(5,{2,5,1,4,2})or u(5,6),e and aS(6,{1,2,5,1,4})or u(6,6),e and aS(7,{1,2,3,3,4,6})or aS(7,{1,2,4,5,1,6}),e and 1 or u(8,2)==1 and 1 or u(9,9),fS,hE,u(15,7),u(16,2)==1 and 1 or u(17,6)},'.')
end
local function cP(N)local E=7;for z=1,#(N or'')do E=(E*31+N:byte(z))%99991 end;return E end
function ac.of(a)if not a.look then a.look=ac.random(a.sex,cP(a.name))end
local f=a.traits
if f and(f.eye or f.blind)then local t=ac.parse(a.look);t[10]=f.blind and 13 or 8;return table.concat(t,'.')end
return a.look
end
local d1={}for E in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do d1[E]=true end
function ac.full(aF,h)
if aF:find(' ')then return aF end
local cz=b.Family
if cz and cz.p and cz.p.n:match('^%S+')==aF then return cz.p.n end
if b.Social and h then for I,t in ipairs(b.Social.townPeople(h))do if t.name:match('^%S+')==aF then return t.name,t end end end
for I,g in ipairs(b.Know.contacts)do if g.name:match('^%S+')==aF then return g.name,g end end
return aF
end
function ac.who(k,F,bR,ag,bo)local aF,t=ac.full(ag.name,ag.cid)local by,aK,an=ag.fem,ag.craftId or t and t.craftId,ag.age or t and t.age
if by==nil then by=d1[aF:match('^%S+')or'']or false end
local eT=ag.role or t and t.role
if not aK and eT then for q=1,b.Hero.craftCount()do if eT:find(b.Hero.craftName(q),1,true)then aK=q;break end end end
local y=cP(aF)ac.draw(k,F,bR,ag.look or ac.random(by and 2 or 1,y,aK),an or 24+y%38,bo)end
function ac.kid(q)if not q.look then
local y,C=cP(q.n)+(q.b or 0),ac.parse(ac.of(b.person))local t=b.Family and b.Family.p
local G=t and ac.parse(ac.random(t.f and 2 or 1,cP(t.n)))or ac.parse(ac.random(q.f and 2 or 1,y+5))
local g=ac.parse(ac.random(q.f and 2 or 1,y))for I,s in ipairs({1,3,4,5,6,7,11})do g[s]=aI(y,60+s,2)==1 and C[s]or G[s]end
g[8],g[10]=1,1
q.look=table.concat(g,'.')end
return q.look
end
local fv={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function fN(e,an,bo)local al=aB and 1 or 0
local eZ=(an>=58 and e[3]==1)and 3 or an>=66 and 3 or e[3]local bP=fv[e[11]]if an<15 then bP={12.6,55,1,1};e[8],e[9],e[10],e[1]=1,e[9]%2==1 and 3 or 1,1,e[1]%2==1 and 2 or 3;if e[4]==3 then e[4]=2 end;if e[5]==3 then e[5]=5 end end
local aG,Q,g1,B=bP[1],bP[2],64+bP[3],75+bP[4]local ap=fy[e[1]]local W=ap[7]local av,G=e[10],e[8]local aq=d2[e[2]]or nil
if aq and aq[2]and(av==4 or av==5 or av==10 or av==11)and not aq[1]and not aq.two then aq=d2[2]end
local function aX(a,hz,b6)
local ar={}for q,t in ipairs(hz or{})do ar[q]=J(t,true)end
if eZ==1 then am(a,aB and ar or nil)else aQ(a);if eZ==2 then if aB then bC(a,2,ar,1.2)else bC(a,2,nil,1.2)end else for I,t in ipairs(ar)do Y(t,0)end end;Y(a,al)end
end
if aq and aq[1]then aX(J(aq[1]),aq[4])end
local cb=aq and aq[1]if cb then aQ({38,74,62,74,63,100,37,100,38,74})end
as({J({39,78,38.5,90,34,96},true),J({61,78,61.5,90,66,96},true)},al)bC({40,80,60,80,61,92,54,94,40,87,40,80},aB and 2 or 3)local g=e[9]local d7=J({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bc={table.unpack(d7)};bc[#bc+1],bc[#bc+2]=0,113
if cb or g~=2 and g~=6 and g~=7 then aQ(bc,not cb and 96)end
local dO={48,100,52,100,54,113,46,113,48,100}if g==1 then as({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},al);bx(52.5,107,1);bZ({70,96,95,102,100,113,76,113,70,96})
elseif g==2 then am(bc);aQ({37,91,50,114,63,91,50,98,37,91});as({{37,91,43,103,50,99,57,103,63,91}},0);am(dO);at(24,103,8,1);at(30,96,1,9);at(69,96,1,9)elseif g==3 then as({J({36,91,42,98,50,100,58,98,64,91},true),J({33,94,40,102,50,104,60,102,67,94},true)},al);for q=0,5 do local k=8+q*14;Y({k,111,k+4,105,k+8,111,k+12,105},0)end
elseif g==4 then bC(bc,3,{J({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aQ(J({36,90,42,104,50,108,58,104,64,90,50,98}));Y(J({35,92,41,105,50,109,59,105,65,92},true),al);for q=0,6 do local C=0.5+q*0.357;bx(50+bj(C)*12,91+bu(C)*9,1.3)end
elseif g==5 then bC(bc,2,nil,0.5);aQ({37,91,50,114,63,91,50,98,37,91});as({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},al)elseif g==6 then am(bc);am({37,84,63,84,65,97,35,97,37,84});at(38,90,24,1);at(38,94,24,1)
elseif g==7 then am(bc);aQ({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for q=0,2 do at(49,103+q*4,2.4,2.4)end;for I,t in ipairs({8,78})do at(t,100,14,1);at(t,103,14,1)end;at(34,97,1,8);at(65,97,1,8)elseif g==8 then as({{37,92,43,102,50,99,57,102,63,92}},al);am({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});at(33,101,3,3);at(64,101,3,3);at(43,109,14,1)
else as({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},al);bZ({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);Y(J({33,94,34,106,42,110,44,107},true),2);Y(J({67,94,68,103,66,108},true),2);bx(66,109,2.4)end
Y(d7,al)for I,t in ipairs({-1,1})do local V=J({50+t*(W-2),46,50+t*(W+3),43,50+t*(W+5.5),48,50+t*(W+3.5),56,50+t*(W-1),61});if cb then aQ(V)end;Y(V,al);if aB then Y(J({50+t*(W+3),47,50+t*(W+0.5),51,50+t*(W+2.5),55},true),0)end end
local e_=J(gS(ap));aQ(e_,not cb and 74)local ho={50+ap[5]+0.5,ap[6],50+ap[7],ap[8],50+ap[9],ap[10],50+ap[11],ap[12],50+ap[13],ap[14],50+ap[13]-4,ap[14]-2,50+ap[11]-6,ap[12]-3,50+ap[9]-9,ap[10],50+ap[7]-5,ap[8]+3,50+ap[5]-3,ap[6]+2}
bZ(J(ho),0.85);Y(e_,al)local V=e[4]for I,t in ipairs({-1,1})do
local k=50+t*aG
local function a_(...)local f={...};for z=1,#f,2 do f[z]=k+t*f[z];f[z+1]=Q+f[z+1]end;return f end
local y=V==2 and 4.2 or V==3 and 2 or V==5 and 2.6 or 3.3
local b7=V==6 and J(a_(-6.5,1.5,-2,-2.6,3,-y-0.4,7.5,-2.2),true)or V==5 and J(a_(-6.5,-0.6,-2,-y,3,-y+0.4,7,1.4),true)or J(a_(-6.5,0.8,-2.5,-y+0.3,2.5,-y,7,-0.2),true)
local gM=J(a_(-6.5,0.8,-2,y*0.75,3,y*0.7,7,V==6 and-2 or V==5 and 1.4 or-0.2),true)local eB=V==2 and 2.7 or 2.4
am(aV(k,Q-(V==3 and 0.2 or 0.5),eB,10,L(eB,y-0.4)))if aB then at(k-1.3,Q-1.9,1.1,1.1)end
Y(b7,aB and 2 or ac.coarse and 0 or 1);if not ac.coarse then Y(gM,0)end
if aB and V~=3 then Y(J(a_(-5,-y-1.2,1,-y-2.6,7,-y+0.2),true),0)end
if V==4 then as({a_(6.5,-0.4,10,-3),a_(4.5,-2.4,7.5,-5.6),a_(2,-3.2,3.6,-6.4)},0)end
if V==5 or an>=50 then Y(J(a_(-5,y+1.8,1,y+3.6,6,y+1.4),true),0)end
if aB then bZ(a_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),t>0 and 0.9 or 2.2,2)end
local u=e[5]local f=u==3 and 3.6 or u==5 and 1 or u==6 and 3 or 2.2
local C,U,aZ=-9.5,-10.5,-7.5
if u==2 then C,U,aZ=-8.5,-12.5,-8 elseif u==4 then C,U,aZ=-11.5,-10.5,-6 elseif u==6 then C,U,aZ=-7,-10,-10.5 elseif u==1 then C,U,aZ=-9.5,-10,-9 end
am(J(a_(-8,C,0,U,8.5,aZ,1,U+f,-7.5,C+f)))
end
local E=e[6]local bq=E==4 and 7 or E==5 and 5 or E==1 and 4.2 or 5.2
local ai=g1+(E==2 and 2 or E==3 and 2.5 or E==1 and-1 or 0)local cd=E==3 and 4.5 or E==6 and 4.5 or 2.6
local hf=E==5 and J({52.5,ai-8,53,ai-5},true)or J({53.5,Q-2,50+cd-(E==2 and 0.6 or 0),(Q+ai)/2-1,E==6 and 51 or 52.5,ai-5,54,ai-2},true)
Y(hf,E==3 and al or 0)if E==5 then Y(aV(50,ai-2.5,4,12,3.6),0)end
Y(J({50-bq,ai-3,50-bq-0.6,ai,50-bq+2,ai+1.2,47.5,ai+0.4,50,ai+2,52.5,ai+0.4,50+bq-2,ai+1.2,50+bq+0.6,ai,50+bq,ai-3},true),0)am(aV(50-bq*0.52,ai+0.4,1.5,8,0.9));am(aV(50+bq*0.52,ai+0.4,1.5,8,0.9))
bZ({53,Q+4,56,ai-6,50+bq+2,ai-2,53.5,ai-3,53,Q+4},0.6,2)if aB then as({{49,ai+4,48.6,B-4},{51,ai+4,51.4,B-4}},0)end
local U=bo==1 and(e[7]==6 and 6 or 2)or bo==2 and 5 or e[7]local ab,u,a0=-1,-1,0
if U==2 or U==6 then ab,u,a0=-2.6,-2.6,1.2 elseif U==4 then ab,u=0.6,-3 elseif U==5 then ab,u,a0=2,2,-0.6 end
if U==6 then
local ag=J({39,B+ab,50,B-0.5,61,B+u,57,B+5,50,B+7,43,B+5});am(ag);at(42.5,B+0.6,15,2)else
local dV=U==3 and 3.6 or 2
am(J({40,B+ab,46,B-dV,50,B-dV+1,54,B-dV,60,B+u,55,B+a0+0.7,50,B+a0+1,45,B+a0+0.7}))
Y(J({39,B+ab,45,B+a0+0.6,50,B+a0+0.8,55,B+a0+0.6,61,B+u},true),al)Y(J({43.5,B+a0+(U==3 and 4 or 3),50,B+a0+(U==3 and 6 or 4.6),56.5,B+a0+(U==3 and 4 or 3)},true),0)end
if aB and G~=4 and G~=5 and G~=8 then bZ({45,B+7,55,B+7,53,B+9.5,47,B+9.5,45,B+7},0,2)end
if U==2 and aB then as({J({37,B-5,35,B-2,36,B+1},true),J({63,B-5,65,B-2,64,B+1},true)},0)end
local au=ap[16]-89
if G==5 or G==8 then
local H=G==8 and 14 or 0
local a=J({50-W+0.5,50,50-W,66,34,84+au+H*0.5,42,94+au+H,50,97+au+H,58,94+au+H,66,84+au+H*0.5,50+W,66,50+W-0.5,50,50+W-5,62,61,B-6,50,B-5,39,B-6,50-W+5,62})
aX(a,{{30,70,37,84+au,43,93+au+H},{42,84,46,92+au+H},{57,84,54,93+au+H},{70,70,63,84+au,58,92+au+H}})local ag=aV(50,B+1.5,9.5,12,4.6);aQ(ag);am(J({42,B+ab*0.4,50,B-1,58,B+u*0.4,50,B+1.6}));Y(J({44,B+3.4,50,B+4.8,56,B+3.4},true),0)
elseif G==4 then aX(J({43,B+7,50,B+5.5,57,B+7,56,93+au,50,99+au,44,93+au}),{{47,B+8,48,96+au},{53,B+8,52,96+au}})elseif G==6 then for q=0,33 do local C=0.2+q*0.083;local t=W-4-q%3*3;local k,F=50+bj(C)*t,66+bu(C)*(20+au-q%2*5);if F>B+3 or k<38 or k>62 then Y({k,F,k+0.4,F+1.6},0)end end
elseif G==7 or G==9 then for I,t in ipairs({false,true})do local a={50-W-0.5,42,50-W+4,42,50-W+6,64,50-W+8,72,50-W+2,70,50-W-0.5,42};aX(t and ev(a)or a)end end
if G==2 or G==5 or G==8 then aX(J({50,B-6.5,57,B-6,64,B-0.5,56,B-1.5,50,B-2.4,44,B-1.5,36,B-0.5,43,B-6}),{{43,B-2,47,B-5},{57,B-2,53,B-5}})
elseif G==3 or G==9 then aX(J({50,B-6,57,B-5.6,65,B-7,70,B-10,69,B-4,60,B-0.6,50,B-2.2,40,B-0.6,31,B-4,30,B-10,35,B-7,43,B-5.6}))end
if an>=40 then as({J({42.5,ai,37.5,B-4,37,B+1},true),J({57.5,ai,62.5,B-4,63,B+1},true)},0)end
if an>=52 then as({J({37,33,50,31.5,63,33},true),J({40,29,50,27.5,60,29},true)},0)end
if an>=60 then for I,t in ipairs({-1,1})do local k=50+t*(aG+8);as({{k,Q-1,k+t*4,Q-4},{k,Q+1,k+t*4.5,Q+1},{k,Q+3,k+t*4,Q+5.5}},0)end;as({J({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local q=e[12]if q==2 then for t=0,10 do local k=t%2==0 and 34+t*1.1 or 56+t*1.1;bx(k,ai-5+t*7%5,0.45)end
elseif q==3 then bx(62,B-3,1.3)elseif q==4 then as({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif q==5 then as({J({50,84+au,49.4,86+au,50,88+au},true),J({35,71,33.6,74,35,77},true),J({65,71,66.4,74,65,77},true)},0)
elseif q==6 then Y({47.5,Q-9,48.6,Q-5},0);Y({52.5,Q-9,51.4,Q-5},0)end
if aq and aq[2]then
if aq[2]=='curls'then
local a={}for t=0,14 do local C=3.35+t*0.253;local H=t%2==0 and 38 or 32;a[#a+1]=50+bj(C)*H;a[#a+1]=42+bu(C)*(H+2)end
for t=7,0,-1 do local C=3.4+t*0.5;a[#a+1]=50+bj(C)*25;a[#a+1]=43+bu(C)*(t%2==0 and 17 or 22)end
local ar={};for t=0,6 do local C=3.6+t*0.4;local k,F=50+bj(C)*30,41+bu(C)*29;ar[#ar+1]={k-3,F+2,k-1,F-2,k+3,F-1,k+2,F+3}end
aX(J(a),ar)else
local a=J(aq[2]);aX(a,aq[3]);if aq.two then aX(ev(a))end
end
if aq.bun then aX(aV(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if aq.crown then for t=0,8 do local C=3.5+t*0.348;aX(aV(50+bj(C)*31,36+bu(C)*31,5.6,10,4.4))end end
if aq.braid then for t=0,4 do aX(aV(81-t*0.6,62+t*9,6.4-t*0.5,10,5.4),{{78-t,60+t*9,83-t,65+t*9}})end;am({76,102,84,102,84,105,76,105,76,102})end
end
if av==2 then for I,t in ipairs({-1,1})do Y(aV(50+t*aG,Q,8.6,18),al);Y({50+t*(aG+8.6),Q-1,50+t*W,Q-3},al)end;Y(J({50-aG+8.4,Q-1,50,Q-3,50+aG-8.4,Q-1},true),al)elseif av==3 then for I,t in ipairs({-1,1})do local k=50+t*aG;Y({k-9,Q-6,k+9,Q-6,k+7.5,Q+6,k-7.5,Q+6,k-9,Q-6},3);am({k-9.5,Q-7,k+9.5,Q-7,k+9,Q-4.5,k-9,Q-4.5,k-9.5,Q-7});Y({50+t*(aG+9),Q-5,50+t*W,Q-4},2)end;Y({47,Q-3.5,53,Q-3.5},2)
elseif av==4 then local a=J({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aQ(a);bC(a,2,{J({24,24,34,10,52,6},true),J({60,23,68,12,76,12},true)},0.9);Y(a,al);am(J({19,31,50,24,81,31,76,37,50,32,24,37}))elseif av==5 then am({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{J({32,12,36,3,44,1},true)});am(J({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));at(25,17,50,1);at(25,20.5,50,1)
elseif av==6 then
local a=J({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aQ(a);Y(a,al);as({J({26,30,38,16,58,10},true),J({18,60,20,78,34,92},true),J({82,60,80,78,66,92},true),J({46,94,40,104,36,108},true),J({54,94,60,104,66,108},true)},0)
for t=0,10 do local C=3+t*0.33;bx(50+bj(C)*34,46+bu(C)*36,1.6)end
elseif av==7 then as({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif av==8 then am(aV(50-aG,Q,8.6,14,7.6));as({{50-aG-7,Q-4,50-W,Q-12},{50-aG+6,Q-5,50+W-2,25}},2)
elseif av==9 then for I,t in ipairs({-1,1})do local k=50+t*(W+3.5);Y({k,58,k,61},0);bx(k,64,2.6);if aB then at(k-1.2,62.6,1,1)end end
elseif av==10 then local a=J({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aQ(a);Y(a,al);as({J({36,18,34,4,30,-2},true),J({50,16,50,2},true),J({64,18,66,4,70,-2},true)},0);Y(J({23,20,50,16,77,20},true),al)
elseif av==11 then am(J({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aQ(a);Y(a,al);bx(50,10,3);at(48.5,4,3,10);at(46,7.5,8,2.4);am(J({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif av==13 then for I,t in ipairs({-1,1})do am(aV(50+t*aG,Q,9,14,7.4))end;as({{50-aG,Q-3,50+aG,Q-3},{50-aG-8,Q-2,50-W,Q-4},{50+aG+8,Q-2,50+W,Q-4}},1)elseif av==12 then am(J({58,B+1,70,B+6,72,B+3,82,B+3,81,B+14,73,B+14,71,B+9,58,B+3.5}));at(74,B+3.4,6,1);as({J({77,B,80,B-6,76,B-12,80,B-18},true)},0)end
end
local cI,cs={},{}function ac.draw(k,F,bR,eD,an,bo)an=an or 30
local d5=an<15 and 10 or an>=66 and 66 or an>=60 and 60 or an>=58 and 58 or an>=52 and 52 or an>=50 and 50 or an>=40 and 40 or 30
local b0=bR..':'..tostring(eD)..':'..d5..':'..(bo or 0)
local ab=cI[b0]if not ab then
ay,ao,aB=bR,{},bR>=0.7 and not ac.coarse
fN(ac.parse(eD),d5,bo)ab={}for q,a in ipairs(ao)do
local G={a.w or 0}for z=1,#a do G[z+1]=K(a[z]+40,0,255)end
ab[q]=string.char(table.unpack(G))end
ao=nil
cI[b0]=ab;cs[#cs+1]=b0
if#cs>8 then cI[table.remove(cs,1)]=nil end
end
k,F=D(k),D(F)for I,a in ipairs(ab)do
local W=a:byte(1)if W>0 then local C,G,g=a:byte(2,4);b.cut(k+C-40,F+G-40,g-40,W)else
local f,ag={a:byte(2,-1)},F+b.oy-40
for z=1,#f,2 do f[z],f[z+1]=f[z]+k-40,f[z+1]+ag end
b.g:polyline(f)end
end
end
function ac.forget()cI,cs={},{}end
function o.portrait(k,F,a,bR,bo)ac.draw(k,F,bR,ac.of(a),a.birthY and o.age(a)or a.age,bo)end
local function gp(...)return(d.F[3013]or d.cold(3013,function()return ac,o,c,b,O end))(...)end
d.reg('face',{screens={face=gp}})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD=b.L,b.esc,b.unesc
local r,_,aa,o,aU=b.World,b.Civic,b.Know,b.Hero,b.Store
local a3={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local fs={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local i={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}i.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}i.on,i.off={},{}function i.tidy(...)return(d.F[3014]or d.cold(3014,function()return i end))(...)end
function i.worn(S)local N=i.SLOT[S];return N~=nil and i.on[N]==S and(i.bag[S]or 0)>0 end
function i.canWear(S)i.tidy();local N=i.SLOT[S];return N~=nil and not i.on[N]and(i.bag[S]or 0)==0 end
local function ea(S,t)return t-(i.worn(S)and 1 or 0)end
function i.dress(...)return(d.F[3015]or d.cold(3015,function()return d,o,i,c,b end))(...)end
function i.catalog()return a3 end
function i.def(S)return a3[S]end
function i.note(S)local E=fs[S];return E and c(E[1],E[2])or''end
function i.shiftRelief(s)return s and(s.load or 1)>=2 and i.hasItem(3)and 4 or 0 end
function i.bagWeight()local W=0
i.tidy()for S,bQ in pairs(i.bag)do
local H=a3[S]if H and not H[9]and S~=1 and S~=2 and S~=7 then W=W+H[4]*ea(S,bQ)end
end
return W
end
function i.bagVolume()local A=0
i.tidy()for S,bQ in pairs(i.bag)do
local H=a3[S]if H and not H[9]and S~=1 and S~=2 and S~=7 then A=A+H[5]*ea(S,bQ)end
end
return A
end
function i.hasItem(S)local a=b.person
if S==1 then return(a and a.rations or 0)>0 end
if S==2 then return(a and a.meds or 0)>0 end
if S==7 then return a and a.tent==true end
return(i.bag[S]or 0)>0
end
function i.initTownState(h)local f=r.Cities()[h]local ar={cid=h,dirty=false,stock={},locker={},cash=f and(80+f.class*90)or 100}for I,H in ipairs(a3)do
if b.year>=H[7]then
local fF=(f and f.ghost)and 0 or(f and f.class==1 and H[8]>4 and H[8]~=7)and 0 or(3+(h+H[1])%6)ar.stock[H[1]]=fF
end
end
return ar
end
function i.packTownState(ar)local dH,dI={},{}for q,A in pairs(ar.stock or{})do dH[#dH+1]=q..':'..A end
for q,A in pairs(ar.locker or{})do if A>0 then dI[#dI+1]=q..':'..A end end
return(ar.cash or 100)..'|'..table.concat(dH,',')..'|'..table.concat(dI,',')end
function i.unpackTownState(...)return(d.F[3016]or d.cold(3016,function()return i end))(...)end
function i.localPrice(f,cn)
local bA=1.0
if f and f.now>0 then
for I,dq in ipairs(f.items)do
if(dq==9 and cn[8]==3)or(dq==10 and cn[1]==2)or(dq==26 and cn[1]==5)then
bA=0.8
end
end
end
if b.Events and b.Events.priceMult then bA=bA*b.Events.priceMult(f,cn[1])end
return m(1,D(cn[6]*bA))
end
function i.buy(...)return(d.F[3017]or d.cold(3017,function()return d,o,a3,i,aa,c,aU,b,r,m end))(...)end
function i.sell(...)return(d.F[3018]or d.cold(3018,function()return d,a3,i,c,aU,b,r,O,m end))(...)end
function i.weeklyRoomRent(f)local eF=_.monthlyRoomRent(f)if not eF then return nil end
return m(4,D(eF*7/30))end
function i.startLease(...)return(d.F[3019]or d.cold(3019,function()return d,i,aa,c,b,r,m,D end))(...)end
function i.accrueRentNight()local af=i.lease
if not af then return 0 end
local bf=af.weekly or m(4,D((af.monthly or 28)/4))af.weekly=bf
af.unpaidExact=(af.unpaidExact or 0.0)+(bf/7.0)
af.nightsLived=(af.nightsLived or 0)+1
if af.nightsLived%7==0 then
return i.settleAccruedRent()end
return 0
end
function i.settleAccruedRent(...)return(d.F[3020]or d.cold(3020,function()return i,b,m,L,D end))(...)end
function i.terminateLease()local af=i.lease;local a=b.person
if not af or not a then return 0 end
local et=math.ceil((af.unpaidExact or 0)-1e-6)local b1=(af.deposit or 0)-et
if b1>=0 then
a.cash=a.cash+b1
else
local dE=-b1
local ah=L(a.cash,dE)
a.cash=a.cash-ah
if dE>ah then a.rentDebt=(a.rentDebt or 0)+(dE-ah)end
end
i.lease=nil
i.syncHousing()b.dirty=true
return et
end
function i.onHexEnter(gZ)local gY=r.S(gZ)if i.lease and gY~=i.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local fK=i.terminateLease()if aU then
aU.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..fK)end
end
i.syncHousing()end
function i.syncHousing()
local a=b.person
if not a then return end
local h=r.S(b.hero)local ct=h and i.ownedHome[h]if b.Trip and b.Trip.hotel(h)then a.housing,a.homeCid='hotel',0
elseif i.lease and i.lease.cid==h then a.housing,a.homeCid='rent',h
elseif ct and not ct.tenant then a.housing,a.homeCid='own',h
elseif h and h==a.home and not a.noKin then a.housing,a.homeCid='relatives',h
else a.housing,a.homeCid='none',0 end
end
function i.homePrice(f)local bf=i.weeklyRoomRent(f)if not bf then return nil end
local bY=_.econState(f)return D(bf*144*(bY.id=='boom'and 1.2 or bY.id=='decline'and 0.7 or 1))
end
function i.buyHome(...)return(d.F[3021]or d.cold(3021,function()return d,_,i,c,b,r,m,D end))(...)end
function i.homeValue(h,y)y=y or i.ownedHome[h]local f=r.Cities()[h]
return y and O((i.homePrice(f)or 200)*(y.f or 1)*(0.3+0.05*y.cond))or 0
end
function i.repairCost(h,y)y=y or i.ownedHome[h];return m(4,O((i.homePrice(r.Cities()[h])or 300)*0.025*(y and y.f or 1)))end
i.flats={}function i.props(h)
local M={}if i.ownedHome[h]then M[1]=i.ownedHome[h]end
for I,y in ipairs(i.flats)do if y.cid==h then M[#M+1]=y end end
return M
end
function i.allProps()local M={}for h,y in pairs(i.ownedHome)do M[#M+1]={h,y}end
for I,y in ipairs(i.flats)do M[#M+1]={y.cid,y}end
return M
end
function i.addProp(h,y)if i.ownedHome[h]then y.cid=h;i.flats[#i.flats+1]=y else y.cid=nil;i.ownedHome[h]=y end
i.syncHousing()return y
end
function i.removeProp(h,y)if i.ownedHome[h]==y then
i.ownedHome[h]=nil
for q,e in ipairs(i.flats)do if e.cid==h then table.remove(i.flats,q);e.cid=nil;i.ownedHome[h]=e;break end end
else for q,e in ipairs(i.flats)do if e==y then table.remove(i.flats,q);break end end end
i.syncHousing()end
function i.moveInto(h,y)
local be=i.ownedHome[h]if be~=y then
for q,e in ipairs(i.flats)do if e==y then table.remove(i.flats,q);break end end
y.cid=nil;i.ownedHome[h]=y
if be then be.cid=h;i.flats[#i.flats+1]=be end
end
y.tenant,y.mode=false,nil
if i.lease and i.lease.cid==h then i.terminateLease()end
i.syncHousing()end
function i.rentIncome(y,f,cR)cR=cR or y.mode
if cR=='rooms'or cR=='beds'then return b.Home.roomIncome(y,f)end
local b7=y.up or{}local q=(y.f or 1)*(0.5+0.06*y.cond)*(1+(b7.furn and 0.2 or 0)+(b7.pipes and 0.12 or 0)+(b7.power and 0.08 or 0)+(b7.stove and 0.05 or 0))
return m(1,O((i.weeklyRoomRent(f)or 6)*q+0.5))end
function i.week(a,j)for I,V in ipairs(i.allProps())do
local h,y=V[1],V[2]local f=r.Cities()[h]a.cash=m(0,a.cash-m(1,D(y.upkeep/4)))if y.tenant and f and not f.ghost and y.cond>=3 then
local b_=i.rentIncome(y,f)a.cash=a.cash+b_
if j then j.earned=j.earned+b_ end
end
y.wear=(y.wear or 0)+(not y.tenant and 1 or(y.mode=='beds'or y.mode=='rooms')and(b.Home.count(y,'dorm')>0 and 4 or 3)or 2)if y.wear>=14 then
y.wear=0;y.cond=m(1,y.cond-1)
if y.cond==4 then b.log(c(false,'Home'),c(false,'Needs repair: ')..(b.Market and b.Market.homeName(y)or c(false,'house'))..', '..r.title(f)..'.')end
if y.cond==2 and y.tenant then b.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local af=i.lease
if af and(a.rentDebt or 0)>0 then
if a.cash>0 then
local ah=L(a.cash,a.rentDebt);a.cash=a.cash-ah;a.rentDebt=a.rentDebt-ah
end
if a.rentDebt>=2*(af.weekly or 8)then
i.terminateLease()b.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if j then j.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif j and a.rentDebt>0 then
j.stopReason=c(false,'The landlord demands unpaid rent: ')..b.dollars(a.rentDebt)
end
end
end
local function hC(...)return(d.F[3022]or d.cold(3022,function()return d,o,a3,i,c,b end))(...)end
local function gi(...)return(d.F[3023]or d.cold(3023,function()return o,a3,i,c,aU,b,r,O,m end))(...)end
local function ge(...)return(d.F[3024]or d.cold(3024,function()return d,a3,i,c,aU,b,r,m,L,D,hC end))(...)end
function i.pack()local G={}for q,A in pairs(i.bag)do if A>0 then G[#G+1]=q..':'..A end end
local af=i.lease
local gO=af and table.concat({af.cid,af.kind,af.weekly or 8,af.startDay,string.format('%.4f',af.unpaidExact or 0),af.deposit or 0},':')or''
local dC={}for h,y in pairs(i.ownedHome)do
dC[#dC+1]=table.concat({h,y.cond,y.upkeep,y.tenant and 1 or 0,y.rentRate},':')end
return table.concat(G,',')..'|'..gO..'|'..table.concat(dC,',')end
function i.unpack(Z)i.bag,i.lease,i.ownedHome,i.flats={},nil,{},{}
i.on,i.off={},{}if not Z or Z==''then return end
local fM,dx,g6=Z:match('^([^|]*)|([^|]*)|(.*)$')for aw in(fM or''):gmatch('[^,]+')do local q,A=aw:match('^(%d+):(%d+)$');if q then i.bag[tonumber(q)]=tonumber(A)end end
if dx and dx~=''then
local h,du,bf,hm,hK,f3=dx:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if h then
local fe=tonumber(bf)i.lease={cid=tonumber(h),kind=du,weekly=fe,monthly=fe*4,startDay=tonumber(hm),unpaidExact=tonumber(hK),deposit=tonumber(f3)}
end
end
for aw in(g6 or''):gmatch('[^,]+')do
local h,dd,hL,hD,hg=aw:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if h then i.ownedHome[tonumber(h)]={cond=tonumber(dd),upkeep=tonumber(hL),tenant=hD=='1',rentRate=tonumber(hg)}end
end
end
b.Items=i
d.reg('items_housing',{bagWeight=i.bagWeight,bagVolume=i.bagVolume,weeklyRoomRent=i.weeklyRoomRent,initTownState=i.initTownState,packTownState=i.packTownState,unpackTownState=i.unpackTownState,accrueRentNight=i.accrueRentNight,
settleAccruedRent=i.settleAccruedRent,terminateLease=i.terminateLease,onHexEnter=i.onHexEnter,pack=i.pack,unpack=i.unpack,week_end=i.week,extra=function()local fc={}for h,y in pairs(i.ownedHome)do fc[h]=y.wear or 0 end
return{on=i.on,off=next(i.off)and(function()local ag={};for S in pairs(i.off)do ag[#ag+1]=S end;return ag end)()or nil,fl=i.flats,wear=fc,nights=i.lease and i.lease.nightsLived or nil}end,setExtra=function(k)i.flats=k.fl or{}i.on,i.off=k.on or{},{};for I,S in ipairs(k.off or{})do i.off[S]=1 end
for h,W in pairs(k.wear or{})do if i.ownedHome[h]then i.ownedHome[h].wear=W end end
if i.lease then i.lease.nightsLived=k.nights or 0 end
end,deal_cards=function(ae)if i.lease then
local f=r.Cities()[i.lease.cid]ae[#ae+1]={
c(false,'Lease (')..(f and r.title(f)or'?')..'): $'..(i.lease.weekly or 8)..c(false,'/wk · due $')..D(i.lease.unpaidExact),b.go('housing')}end
end,screens={shop=gi,housing=ge},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=b.L
local r,o,aU=b.World,b.Hero,b.Store
local x={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function x.shelterInfo(a)local h=r.S(b.hero)local i=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),d.cfg.sleepDorm
end
if i and i.syncHousing then i.syncHousing()end
if a.housing=='hotel'then return'home',c(false,'Hotel'),d.cfg.sleepHome end
if h and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and i and i.lease and i.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),d.cfg.sleepDorm
end
local bp=a.housing=='own'and c(false,'Own home')
or a.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bp,d.cfg.sleepHome
elseif a.tent then
return'tent',c(false,'Tent'),d.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),d.cfg.sleepOpen
end
function x.shiftEnergyCost()local s=b.Jobs and b.Jobs.current
if not s then return 0 end
local ck=(s.load==1 and 3 or s.load==2 and 5 or 7)+(x.tempo=='hard'and 2 or 0)return ck*8+(o.trait(b.person,'lame')and s.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(s)or 0)
end
local function bL(a)local s=b.Jobs and b.Jobs.current
local h=s and s.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=h,startCraft=h and o.craftLevel(a,h)or 0,}end
function x.dayLimit()local bU=b.Jobs and b.Jobs.current
local cG=bU and b.weekday()<=5 and bU.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bU.leaveUntil or 0)
return cG and 15*60 or 23*60,cG
end
function x.minutesLeft()return x.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function x.spend(eE)if x.minutesLeft()<eE then
local I,cG=x.dayLimit()b.err=cG and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local U=(b.hour or 8)*60+(b.minute or 0)+eE
b.hour,b.minute=O(U/60),U%60
b.dirty=true
return true
end
local fl={[1]=26,[2]=31,[4]=42,[7]=56,[15]=60,[40]=64}
x.PLANS={1,2,4,7,15,40}function x.foodCost(a8)return a8*b.Civic.here()+(b.Events and b.Events.foodExtra()or 0)end
function x.dailyBurn(j)local dw=j and j.loadToday or 1
return(dw==3 and 34 or dw==2 and 31 or 28)+(dw>0 and x.tempo=='hard'and j and j.loadToday and 2 or 0)
end
local function f5(a,j)local fO=x.dailyBurn(j)j.loadToday=nil
local aN=0
local bG=b.Jobs and b.Jobs.current
local eL=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if eL then aN=29
elseif r.S(b.hero)and a.cash>=2 then
local a8=x.foodPlan
local hF=(8-b.weekday())%7+1
if a8>2 then
local z=6;while x.PLANS[z]>2 and(x.PLANS[z]>a8 or a.cash<x.foodCost(x.PLANS[z])*hF)do z=z-1 end
a8=x.PLANS[z]end
j.plan=a8
local bk=x.foodCost(a8)+(a.fc or 0)local aW=L(a.cash,O(bk));a.fc=L(1,bk-O(bk))
a.cash=a.cash-aW
j.foodSpent=j.foodSpent+aW
aN=fl[a8]or 31
if a8>=7 then local q=b.Feast and b.Feast.joy(a8)or 4;a.mood=K((a.mood or 60)+q,0,100);a.stress=m(0,(a.stress or 0)-O(q/2))end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aN=40
elseif bG and r.S(b.hero)and(bG.owed or 0)+2<=bG.weeklyPay*(bG.shiftsDone or 0)/5 then
bG.owed=(bG.owed or 0)+2;aN=31
j.note=c(false,'Meals on account: they come off your pay.')elseif r.S(b.hero)and a.satiety<45 then
aN=26;a.mood=K((a.mood or 60)-4,0,100);a.stress=L(100,(a.stress or 0)+2)j.note=(r.city(b.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not bG and not eL and r.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
j.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
a.satiety=K(a.satiety-fO+aN,0,100)if aN==0 and a.satiety<30 then
j.stopCode='hunger'j.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function x.passNight(j,cu)local a=b.person
if not a or not a.alive then return'dead'end
j=j or x.acc or bL(a)local i,v=b.Items,b.Jobs
d.emit('day_step',a,j)if a.cash<4 and b.Biz then for I,e in ipairs(b.Biz.firms)do if e.cash>=15 then e.cash=e.cash-10;a.cash=a.cash+10;break end end end
f5(a,j)if i and i.lease then
local g0=(i.lease.weekly or 8)/7.0
i.accrueRentNight()j.rentAccrued=j.rentAccrued+g0
end
local c7=cu or(x.shelterInfo(a))local dS=c7=='open'and r.city(b.hero)if dS and not dS.ghost and a.cash>=2 then
local es=dS.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-es;j.rentAccrued=j.rentAccrued+es;c7='dorm'j.note=j.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local be=a.health
o.sleepNight(a,c7)if a.alive and a.health<35 and be>a.health and not j.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
j.stopCode='ill';j.stopReason=c(false,'Health is running out: ')..D(a.health)..c(false,'. You need a doctor, food and a roof.')
end
local dA,bp,ai=b.future(1)local g4=b.year
b.day=dA;b.date(bp);b.year=ai;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
j.daysLived=j.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then o.birthday(a)end
if b.year>g4 then d.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if v and v.current then j.earned=j.earned+v.closePayWeek(j)end
d.emit('week_end',a,j)end
if not a.alive then x.die(j);return'dead'end
if j.stopReason then return'paused'end
return'ok'end
x.finishDayEvening=x.passNight
function x.die(j)j=j or{}j.stopReason=c(false,'The hero passed away.')x.remainingDays,x.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if d.screens.bio_end then b.screen='bio_end'end
end
function x.travel(a6,cu,j)local a=b.person
j=j or bL(a)a6=m(1,D(a6))local eG=cu=='ride'and 24 or 22
while(b.hour or 8)+a6>=eG do
a6=a6-(eG-(b.hour or 8))if x.passNight(j,cu)=='dead'then return false,j end
if cu=='ride'then a6=a6-8 end
if a6<=0 then a6=0;break end
end
b.hour=L(22,(b.hour or 8)+m(0,a6))return a.alive,j
end
function x.restDay()local a=b.person
local j=bL(a)a.stress=m(0,(a.stress or 0)-12)a.mood=K((a.mood or 50)+6,0,100)
local bU=b.Jobs and b.Jobs.current
if bU and b.weekday()<=5 then bU.lastShiftDay=b.elapsed end
return x.passNight(j)end
function x.stepOneDay(j)local a=b.person
if not a or not a.alive then return'dead'end
j=j or bL(a)d.emit('morning',a,j)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return x.passNight(j,'dorm')end
if(a.illness or 0)>=2 then
j.stopCode='ill'j.sickDays=(j.sickDays or 0)+1
local ar=x.passNight(j)if ar~='dead'and(a.illness or 0)>=2 then
j.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return ar
end
local cx=b.weekday()local v=b.Jobs
if v and v.current and cx<=5 and v.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local f=r.Cities()[v.current.cid]if f and#f.cells>2 and a.cash>=1 and r.S(b.hero)==v.current.cid then
a.cash=a.cash-1;j.transitSpent=j.transitSpent+1
end
j.loadToday=v.current.load
local fg,dK=v.workShift(x.tempo)j.daysWorked=j.daysWorked+(fg or 0)if(fg or 0)==0 then j.loadToday=nil end
if dK=='event'and v.pendingEvent then
return'event'elseif type(dK)=='string'then
j.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'j.stopReason=dK
a.stress=m(0,(a.stress or 0)-8)return x.passNight(j)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif cx>=6 then
a.stress=m(0,(a.stress or 0)-12)a.mood=K((a.mood or 50)+6,0,100)end
return x.passNight(j)end
local function bW(j,hs)x.lastReport=j;x.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=d.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif hs then b.screen='week_report'else
local function H(aP,be)local k=D(aP-(be or aP));return(k>=0 and'+'or'')..k end
b.err=j.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(false,'cash ')..H(a.cash,j.startCash)
..c(false,' · energy ')..H(a.energy,j.startEnergy)..c(false,' · food ')..H(a.satiety,j.startSatiety)..(j.daysWorked>0 and c(false,' · shift done')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=r.S(b.hero)and'place'or'map'end
end
end
x.afterTurn,x.newLedger=bW,bL
function x.resolveShiftChoice(ed)d.tx(function()if ed then ed()end
local j=x.acc or bL(b.person)x.acc=j
local bt=x.passNight(j)if bt=='paused'or bt=='dead'then bW(j,true);return end
if x.remainingDays>0 then x.advanceTurn()else bW(j,j.daysLived>1)end
end)end
function x.advanceTurn(gv)local a=b.person
if not a then return end
if not a.alive then x.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
d.tx(function()local cO=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bS=gv or(x.remainingDays>0 and x.remainingDays)or(cO and 7 or 1)local j=x.acc or bL(a)x.acc=j
b.weekTempo=x.tempo
b.cancel=nil
for H=1,bS do
b.busySub=c(false,'day ')..H..c(false,' of ')..bS
b.pause(6)local bt=x.stepOneDay(j)if bt=='event'then
if bS>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bt=x.passNight(j)else
x.remainingDays=bS-H
b.screen='shift_event'return
end
end
local hb=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bt=='paused'or bt=='dead'or hb then
x.remainingDays=a.alive and m(0,bS-H)or 0
bW(j,true)return
end
if b.cancel then
b.cancel=nil
x.remainingDays=0
if H<bS then j.note=c(false,'Stopped by you.')end
bW(j,true)return
end
end
x.remainingDays=0
bW(j,bS>1 or j.daysLived>1)end)end
function x.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function gh()local aE=b.Jobs and b.Jobs.pendingEvent
if not aE then b.screen='place';return end
b.header(aE.title)local F=b.wrap(aE.desc,82,442,26)for z,cr in ipairs(aE.opts)do
b.btn(8,m(250,F+20)+(z-1)*76,464,68,cr[1],function()x.resolveShiftChoice(cr[2])
end)end
end
function x.diagnose(a,u)local hp,hq,cW=x.shelterInfo(a)local cv=x.shiftEnergyCost()local h=r.S(b.hero)if(a.illness or 0)>=1 or(u and u.stopCode=='ill')then
local ez=(a.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..o.illName(a.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=ez and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if ez then
d.tx(function()a.meds=a.meds-1;a.illness=m(0,(a.illness or 1)-1);o.heal(a,8)end)else
b.screen='clinic'end
end}end
if hp=='open'and(cv>cW or a.energy<50 or(u and u.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..m(32,cv)..' needed per shift. Rent a room or dorm!'),
btn=h and c(false,'Find a room')or c(false,'Open the map'),act=b.go(h and'housing'or'map'),}end
if(u and u.stopCode=='exhausted')or a.energy<40 or(cv>0 and cv>cW)then
local dt=(x.tempo=='hard')return{title=dt and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=dt
and c(false,'Overtime burns '..cv..' energy/day while sleep restores +'..cW..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..a.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=dt and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()d.tx(function()x.tempo='normal';b.weekTempo='normal'x.restDay()end)end}end
if a.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..a.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(h and a.cash>=b.Civic.at(2))and c(false,'Eat at the canteen · 45 min, ')..b.dollars(b.Civic.at(2))
or c(false,'Change the food plan'),act=function()if h and a.cash>=b.Civic.at(2)then
if x.spend(45)then d.tx(function()a.cash=a.cash-b.Civic.at(2);a.satiety=K(a.satiety+42,0,100);a.mood=K((a.mood or 60)+5,0,100)end)end
else
x.foodPlan=m(4,x.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(a.stress or 0)..'/100)'),body=c(false,
'High stress halves skill growth at 70+! Unwind at the town park, a bar or a restaurant.'),btn=c(false,'How to calm down'),act=b.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),
body=c(false,'Sleep ('..hq..', +'..cW..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),
btn=nil,act=nil,}end
function x.balance(a)local I,aF,aN=x.shelterInfo(a)local aW=x.shiftEnergyCost()if a.satiety<25 then aN=O(aN*0.65)end
return aN-aW,aF,aN,aW
end
local function gl(...)return(d.F[3025]or d.cold(3025,function()return c,b,x,D end))(...)end
local function gm()local u=x.lastReport;local a=b.person
if not u then b.screen='deals';return end
u.seen=true
b.header(c(false,'Result: ')..u.daysLived..c(false,' d'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local F=78
if u.stopReason then F=b.wrap(u.stopReason,F,444,28,4)+6;b.line(14,F,466,F);F=F+8
elseif u.note then F=b.wrap(u.note,F,444,26,2)+6 end
if b.Habit and not u.usual then u.usual=b.Habit.line()or''end
if(u.usual or'')~=''then F=b.wrap(u.usual,F,444,22,4)+6;b.line(14,F,466,F);F=F+8 end
local b1=a.cash-(u.startCash or a.cash)b.bold(16,F,b.dollars(a.cash)..'  ('..(b1>=0 and'+'or'')..b.dollars(b1)..')',448,26)F=F+38
local aH={}if u.daysWorked>0 then aH[#aH+1]=c(false,'shifts: ')..u.daysWorked end
if u.earned>0 then aH[#aH+1]=c(false,'earned ')..b.dollars(u.earned)end
if(u.bizProfit or 0)~=0 then aH[#aH+1]=c(false,'business ')..b.dollars(u.bizProfit)end
if u.foodSpent+u.transitSpent>0 then aH[#aH+1]=c(false,'food and fares ')..b.dollars(u.foodSpent+u.transitSpent)end
if u.rentAccrued>=1 then aH[#aH+1]=c(false,'rent ')..b.dollars(D(u.rentAccrued))end
if(u.family or 0)~=0 then aH[#aH+1]=c(false,'family ')..(u.family>0 and'+'or'')..b.dollars(u.family)end
if(u.tax or 0)>0 then aH[#aH+1]=c(false,'taxes ')..b.dollars(u.tax)end
if#aH>0 then F=b.wrap(table.concat(aH,' · '),F,444,25,3)+6 end
if u.craftId then
local H=o.craftLevel(a,u.craftId)-(u.startCraft or 0)if H>0 then b.text(16,F,o.craftName(u.craftId)..' +'..H..' ('..o.craftLevel(a,u.craftId)..'/100)',448,19);F=F+30 end
end
local function aj(gJ,aP,be,cF)b.text(16,F,gJ,130,20)
b.box(150,F+4,180,16)local e=K(D(176*aP/100),0,176)if e>0 then b.ink(152,F+6,e,12)end
local H=D(aP-(be or aP))b.bold(340,F,D(aP)..(H~=0 and('  '..(H>0 and'+'or'')..H)or'')..(cF and'  !'or''),126,19)F=F+32
end
F=F+4
aj(c(false,'Health'),a.health,u.startHealth,a.health<35)
aj(c(false,'Energy'),a.energy,u.startEnergy,a.energy<25)aj(c(false,'Food'),a.satiety,u.startSatiety,a.satiety<35)aj(c(false,'Stress'),a.stress or 0,u.startStress,(a.stress or 0)>=60)if u.diary and F<420 then F=b.wrap(c(false,'From the diary: ')..u.diary,F+6,444,23,4)end
local cj=x.diagnose(a,u)if cj.btn and cj.act and a.alive then
F=b.wrap(cj.body,F+8,444,23,4)+8
b.btn(8,L(F,560),464,60,cj.btn,cj.act)elseif b.Facts and F<510 then b.line(14,F+14,466,F+14);b.wrap(b.Owner.news()or b.Alive.news()or c(false,'Did you know? ')..b.Facts.line(),F+24,444,24,4)end
if x.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c(false,'Carry on, days left: ')..x.remainingDays,function()x.advanceTurn(x.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c(false,'Close'))
end
function x.pack()return table.concat({x.tempo,x.foodPlan,x.remainingDays},':')end
function x.reset()x.tempo,x.foodPlan,x.remainingDays,x.acc,x.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function x.unpack(Z)
x.reset()if not Z or Z==''then return end
local dQ,dp,he=Z:match('^([^:]+):(%d+):(%d+)$')if dQ then x.tempo=dQ;x.foodPlan=tonumber(dp)or 4;x.remainingDays=tonumber(he)or 0;b.weekTempo=dQ end
end
b.Week=x
d.reg('time_week',{advanceTurn=x.advanceTurn,
stepOneDay=x.stepOneDay,pack=x.pack,unpack=x.unpack,deal_cards=function(ae)ae[#ae+1]={c(false,'Week plan: pace and food'),b.go('week_plan')}if x.lastReport then ae[#ae+1]={c(false,'Last result'),b.go('week_report')}end
end,screens={shift_event=gh,week_plan=gl,week_report=gm,},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=b.L,b.esc,b.unesc,b.roll
local r,_,aa,o=b.World,b.Civic,b.Know,b.Hero
local ca={{1,'farm',1,'Подёнщик на ферме','Farm day-laborer',0.55,1,3,0,8},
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local fB={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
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
}local function hH(f,aj)if not aj then return true end
if aj=='plant'then return(f.now or 0)>0 end
if type(aj)=='number'then return f.services and f.services[aj]and f.services[aj].open>0 end
if aj=='station'then return f.station end
if aj=='air'then return f.air end
for I,g in ipairs(f.cells)do
if aj=='ore'and r.oreAt(g)or aj=='wood'and r.B(g)==1 or aj=='farm'and(r.farmAt(g)or f.class==1)then return true end
for H=1,6 do
local E=r.near(g,H)if E and(aj=='farm'and r.farmAt(E)or aj=='ore'and r.oreAt(E)or aj=='water'and r.W(E)~=nil or aj=='wood'and r.B(E)==1 and r.W(E)==nil)then return true end
end
end
return false
end
local fm={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local v={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function v.role(S)return ca[S]or ca[1]end
function v.craftForCityPlant(f)return fm[f and f.items and f.items[1]or 1]or 3 end
function v.grade(q)return(q<=1 and q or 1+(q-1)*0.5)*0.85 end
function v.effectivePay(a,fH,aL)local d8=o.craftWageBonusPct(a,aL)return D(fH*(1.0+d8/100.0)),d8
end
function v.tierLabel(bE)if bE>=4 then return c(false,'Executive (4/4)')
elseif bE==3 then return c(false,'Senior (3/4)')elseif bE==2 then return c(false,'Specialist (2/4)')else return c(false,'Entry (1/4)')end
end
function v.listVacancies(h,ec,eO)local f=r.Cities()[h]
if not f or f.ghost then return{}end
local d6=_.meanWeeklyWage(f)if not d6 then return{}end
local a=b.person
local bY=_.econState and _.econState(f)or{id='stable',mult=1.0,ratio=0.85}local hr=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(bY.mult or 1.0)*_.payLevel(f)
local fd=O((b.elapsed or 0)/7)local aJ={}local f6=b.Items and m(3,D((b.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local gt=math.ceil((18*_.living(f)+f6+(#f.cells>2 and 5 or 0))*1.1)local function ak(eU,gq,fY,f0,eb)
if ec and ec~=eb then return end
local u=ca[eU]if u[3]>1 and b.Days and b.Days.shut(h)then return end
local aL=fY or u[10]local eP=m(gt+(u[3]-1)*4,D(d6*v.grade(u[6])*hr))local hQ,fG=v.effectivePay(a,eP,aL)
aJ[#aJ+1]={cid=h,roleId=eU,craftId=aL,tier=u[3],cat=eb,title=f0 or c(u[4],u[5]),employer=gq,basePay=eP,weeklyPay=hQ,bonusPct=fG,reqEdu=u[7],load=u[8],thresh=u[9]}end
if f.class==1 or r.farmAt(f.cells[1])then ak(1,c(false,'Local farm'),8,nil,1)end
if r.B(f.cells[1])==3 or f.class>=2 then
ak(3,c(false,'Tannery & leather shop'),1,c(false,'Tanner & leatherworker'),1)end
if f.services and f.services[18]and f.services[18].open>0 then ak(2,c(false,'Public works'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local I,e0=_.shopProfile(f,1)ak(4,e0,9,nil,1)if f.class>=2 then ak(6,e0,9,nil,1)end
end
if f.now>0 then
local a4=v.craftForCityPlant(f)local bO=r.product(f,1)..' №1'ak(3,bO,a4,o.craftName(a4)..c(false,' (apprentice)'),1)
ak(5,bO,a4,o.craftName(a4),1)if f.now>=2 then ak(7,bO,a4,nil,1)end
end
if f.class>=2 or f.now>0 then
ak(10,c(false,'Trade office'),11,nil,2)ak(20,c(false,'Town Gazette'),15,nil,2)end
if f.now>0 then
local bO=r.product(f,1)..' №1'
ak(11,bO,11,nil,2)if f.now>=2 then ak(8,bO,6,nil,2);ak(9,bO,6,nil,2)end
if f.class>=3 then ak(12,c(false,'City Bank'),11,nil,2)end
end
if f.services and f.services[3]and f.services[3].open>0 then
ak(13,c(false,'City Hospital'),12,nil,2)
ak(14,c(false,'City Hospital'),12,nil,2)if f.class>=3 then ak(15,c(false,'City Hospital'),12,nil,2)end
end
if f.services and f.services[1]and f.services[1].open>0 then
ak(16,c(false,'Town School'),13,nil,2)
end
if f.services and f.services[2]and f.services[2].open>0 then
ak(17,c(false,'University'),13,nil,2)end
if f.class>=2 then
ak(18,c(false,'Court chamber'),14,nil,2)if f.class>=3 then ak(19,c(false,'Prosecutor office'),14,nil,2)end
end
ak(21,c(false,'Town Hall'),16,nil,3)if f.class>=2 then
ak(22,c(false,'Municipal office'),16,nil,3)ak(23,c(false,'Mayor office'),16,nil,3)end
if f.class>=3 then
ak(24,c(false,'City Magistrate'),16,nil,3)
end
local gT=O((b.elapsed or 0)/28)for q,t in ipairs(fB)do
if b.year>=t[2]and b.year<=t[3]and f.class>=t[4]and hH(f,t[7])and(eO or aI(h*29+t[1],gT+61,100)<=(f.class>=3 and 50 or 42))then
ak(t[1],c(t[5][1],t[5][2]),nil,nil,t[6])end
end
if eO or bY.id=='boom'then return aJ end
local M={}local g8=D((bY.ratio or 0.8)*100)for ds,A in ipairs(aJ)do
local y=aI(h*43+A.roleId*7+ds,fd+301,100)if y<=g8 then M[#M+1]=A end
end
if#M==0 and#aJ>0 and(f.now or 0)>0 then
M[1]=aJ[(fd%#aJ)+1]
end
return M
end
function v.findRegionalLeads(...)return(d.F[3026]or d.cold(3026,function()return _,v,b,r,O,m,L end))(...)end
function v.findPromotion(...)return(d.F[3027]or d.cold(3027,function()return v,b end))(...)end
function v.evaluate(a,X)if b.Politics and(b.Politics.mayorCid or 0)>0 then
return false,0,c(false,'A mayor cannot hold another job.')end
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return false,0,c(false,'You are in custody.')end
if(a.health or 90)<d.cfg.healthHeavyLock and X.load==3 then
return false,0,c(false,'Refused: health < 30 for heavy labor')end
if b.Maim then local cF=b.Maim.unfit(a,X.roleId,X.craftId,X.load);if cF then return false,0,c(false,'Refused: ')..cF..'.'end end
if(a.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,c(false,'Welcome back to the ranks!')end
if(a.edu or 1)<X.reqEdu then
local gW=X.reqEdu==4 and c(false,'university degree (4/4) required')
or X.reqEdu==3 and c(false,'college diploma (3/4) required')or c(false,'school certificate (2/4) required')return false,0,c(false,'Refused: ')..gW
end
local aj=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local eY=(a.weeksExp or 0)+m(0,o.age(a)-22)*26
if eY<aj then
return false,0,c(false,'Refused: more weeks of work needed: ')..(aj-eY)end
local fX=o.craftLevel(a,X.craftId or 3)local gE=o.brainy(X.craftId)and((a.stats and a.stats[4]or 5)*2)or(X.load or 1)>=3 and(a.stats and a.stats[1]or 5)or(a.stats and a.stats[3]or 5)
local ht=L(35,D(m(a.skills and a.skills.work or 5,fX)*0.5)+gE)local av=L(25,(a.weeksExp or 0)*3)local go=L(15,((a.edu or 1)-1)*5)local cT=(a.hasRec and 15 or 0)if a.vet and a.vet.w==1 and(X.craftId==24 or X.craftId==16)then cT=cT+8 end
local fQ=K((a.stats and a.stats[5]or 5)*2-4,0,16)+K(O(b.Odds.fame(X.cid)/10),-8,6)
local dO=aI(X.cid*31+X.roleId,(b.elapsed or 0)+500,8)-4
if o.trait(a,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(b.elapsed or 0)-(b.Past and b.Past.freed or 0)<1095 then
return false,0,c(false,'Refused: no one with a record for three years.')
end
local dF=X.craftId==9 or o.brainy(X.craftId)local e1=(dF and b.Items and b.Items.hasItem(4))and 6 or 0
local bi=b.Goods and L(4,b.Goods.bonus('job'))or 0
if dF and(a.weeksExp or 0)<26 then
if o.trait(a,'scar')then bi=bi-5 end
if o.trait(a,'deaf')and not(b.Items and b.Items.hasItem(16))then bi=bi-6 end
if o.trait(a,'record')then bi=bi-8 end
elseif o.trait(a,'record')and(a.weeksExp or 0)<26 then bi=bi-4 end
local cV=ht+av+go+cT+fQ+dO+e1+bi
if X.thresh>0 and cV<X.thresh then
local dP=cT==0 and c(false,'A recommendation helps')or av<12 and c(false,'Get more tenure')or c(false,'Get more skill')
if dF and e1==0 then dP=dP..c(false,' or a formal suit')end
return false,cV,c(false,'Refused: ')..cV..c(false,' points of ')..X.thresh..'. '..dP..'.'end
return true,cV,c(false,'Hired!')
end
function v.begin(a,h,g3)if b.noJob or v.current or b.rollHero(100)>g3 then return false end
local ad,dR
for I,X in ipairs(v.listVacancies(h,nil,true))do
if X.tier<=3 and v.evaluate(a,X)then
local E=o.craftLevel(a,X.craftId or 3)*2+(a.lastCraft==X.craftId and 30 or 0)+X.tier*4+b.rollHero(22)-(a.familyTier==3 and(a.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not dR or E>dR then ad,dR=X,E end
end
end
if not ad then return false end
local E=4+b.rollHero(K((o.age(a)-17)*12,6,180))v.current={cid=ad.cid,roleId=ad.roleId,craftId=ad.craftId or 3,posTitle=ad.title,tier=ad.tier or 1,employer=ad.employer,basePay=ad.basePay or ad.weeklyPay,
weeklyPay=ad.weeklyPay,hireDay=(b.elapsed or 0)-E*7,shiftsDone=0,weeksWorked=E,load=ad.load,leaveUntil=0,idle=0,raises=0}a.job,a.jobTitle=ad.roleId,ad.title..' · '..ad.employer
if E>=26 then a.hasRec=true end
aa.record(h,'jobs',ad.title..' $'..ad.weeklyPay..c(false,'/wk'),ad.employer,true)
b.log(c(false,'Job'),c(false,'Your post: ')..ad.title..' ('..ad.employer..', $'..ad.weeklyPay..c(false,'/wk).'))return true
end
function v.apply(...)return(d.F[3028]or d.cold(3028,function()return d,v,aa,c,b end))(...)end
function v.quit(hl)local s=v.current;local a=b.person
if not s or not a then return 0 end
if not hl and b.EduLaw and b.EduLaw.onJobQuit then b.EduLaw.onJobQuit()end
local en=D(s.weeklyPay*L(5,s.shiftsDone or 0)/5)a.cash=a.cash+en
v.current=nil
a.job=nil;a.jobTitle=nil
v.pendingEvent=nil
b.dirty=true
return en
end
function v.guardLeaveTown(bK,eM)local s=v.current
local f4=bK and r.S(bK)or nil
if not s or f4==s.cid or(b.elapsed or 0)<(s.leaveUntil or 0)then
return eM()end
v.leaveCallback=eM
v.leaveDestName=r.shortPlace(bK)b.err=nil
b.screen='job_leave'return false
end
local function gf(...)return(d.F[3029]or d.cold(3029,function()return d,v,c,b,L,D end))(...)end
function v.workShift(dN)
local s=v.current;local a=b.person
if not s or not a then return 0,false end
if s.lastShiftDay==b.elapsed then return 0,nil end
if b.Trip and b.Trip.away()and not b.Trip.cur.f then return b.Trip.shift(),nil end
if(b.elapsed or 0)<(s.leaveUntil or 0)and r.S(b.hero)~=s.cid then
return 0,nil
end
local f=r.Cities()[s.cid]if not f or f.ghost or r.S(b.hero)~=s.cid then
v.quit()return 0,c(false,'Dismissed for absence (left employer town)')end
s.lastShiftDay=b.elapsed
if((a.chronic or 0)>0 or o.trait(a,'lungs'))and s.load==3 and b.rollHero(100)<=10 then
a.illness=m(a.illness or 0,1)return 0,c(false,'Dust triggered a coughing fit — shift interrupted!')end
local ck=(s.load==1 and 3 or s.load==2 and 5 or 7)+(dN=='hard'and 2 or 0)local cX=ck*8-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(s)or 0)
if o.trait(a,'lame')and s.load>=2 then cX=cX+6 end
if a.energy-cX<d.cfg.energyStop then
return 0,c(false,'Exhausted — shift stopped for rest!')end
a.energy=m(0,a.energy-cX)a.stress=K((a.stress or 0)+(dN=='hard'and 12 or 6)+((s.tier or 1)>=3 and 2 or 0),0,100)
local gy=(a.stress or 0)>=d.cfg.burnoutStress and 0.5 or(dN=='mentor'and 1.5 or 1.0)local aK=s.craftId or 3
local hG=b.Items and((aK<=7 and b.Items.hasItem(5))or(aK==6 and b.Items.hasItem(6)))and 1 or 0
local bn=o.craftLevel(a,aK)local aN=m(1,D(2*gy))+hG
if bn>=40 and b.rollHero(100)>(bn>=70 and 30 or 55)then aN=0 end
o.gainCraft(a,aK,aN)s.weeklyPay=v.effectivePay(a,s.basePay or s.weeklyPay,s.craftId or 3)s.shiftsDone=(s.shiftsDone or 0)+1
if(s.craftId==15 or s.craftId==16)and b.Politics and b.Politics.addFame then
b.Politics.addFame(s.cid,s.roleId==23 and 2 or 1)end
b.hour=L(22,(b.hour or 8)+8)local bN=b.elapsed or 0
if b.weekday()==3 and not v.pendingEvent and(bN-(v.lastEventDay or-30))>=20 and b.rollHero(100)<=40 then
v.lastEventDay=bN
local cL=m(5,D(s.weeklyPay*0.16))
local cN=m(2,D(cL*0.5))local bs=(((v.lastEventIdx or 1)-1+b.rollHero(8))%9)+1
v.lastEventIdx=bs
if bs==1 then
v.pendingEvent={title=c(false,'Urgent Order on Shift'),desc=c(false,
'A rush order arrived. Boss offers +$'..cL..' for evening overtime, which conflicts with evening study.'),opts={{c(false,'Work late (+$'..cL..', +7 stress)'),function()
d.tx(function()a.cash=a.cash+cL;a.energy=m(0,a.energy-ck*2);b.hour=20
a.stress=K((a.stress or 0)+7,0,100);a.hasRec=true;v.pendingEvent=nil
end)end},{c(false,'Help 1h (+$'..cN..', keep evening)'),function()
d.tx(function()a.cash=a.cash+cN;a.energy=m(0,a.energy-ck)a.stress=K((a.stress or 0)+3,0,100);v.pendingEvent=nil
end)end},{c(false,'Decline & leave on time'),function()d.tx(function()v.pendingEvent=nil end)
end},}}elseif bs==2 then
v.pendingEvent={title=c(false,'Mentoring a Newcomer'),desc=c(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{c(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()d.tx(function()o.gainCraft(a,s.craftId or 3,4);a.hasRec=true
a.stress=K((a.stress or 0)+5,0,100);v.pendingEvent=nil
end)
end},{c(false,'Show basics (+2 skill)'),function()d.tx(function()o.gainCraft(a,s.craftId or 3,2);v.pendingEvent=nil end)end},{c(false,'Focus on own quota'),function()d.tx(function()v.pendingEvent=nil end)
end},}}elseif bs==3 then
local dm=m(4,D(s.weeklyPay*0.12))v.pendingEvent={title=c(false,'Batch Defect / Audit Glitch'),desc=c(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..dm..' shift fine.'),opts={{c(false,'Fix it yourself (-14 en, +3 skill, +$'..cN..')'),function()
d.tx(function()a.energy=m(0,a.energy-14);a.cash=a.cash+cN
o.gainCraft(a,s.craftId or 3,3);v.pendingEvent=nil
end)end},{c(false,'Report formally (+4 stress)'),function()d.tx(function()a.stress=K((a.stress or 0)+4,0,100);v.pendingEvent=nil end)
end},{c(false,'Hope nobody notices (risk -$'..dm..')'),function()d.tx(function()if b.rollHero(100)<=55 then a.cash=m(0,a.cash-dm)end
v.pendingEvent=nil
end)end},}}elseif bs>=5 then
local function aM(f)
return function()d.tx(function()a.cash=m(0,a.cash+(f.cash or 0));a.energy=K(a.energy+(f.en or 0),0,100)a.stress=K((a.stress or 0)+(f.st or 0),0,100);a.mood=K((a.mood or 60)+(f.mood or 0),0,100)a.health=K(a.health+(f.hp or 0),1,100)if f.skill then o.gainCraft(a,s.craftId or 3,f.skill)end
if f.rec then a.hasRec=true end
if f.fame and b.Politics then b.Politics.addFame(s.cid,f.fame)end
if f.trust then for I,g in ipairs(aa.contacts)do if g.cid==s.cid then g.trust=K((g.trust or 20)+f.trust,0,100)end end end
v.pendingEvent=nil
end)end
end
local gC=s.load>=2
local fk={[5]={c(false,'Late wages'),c(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{c(false,'Go with them (+6 stress, +6 trust)'),aM{st=6,trust=6,cash=3}},
{c(false,'Settle your own quietly (+$4)'),aM{cash=4,trust=-3}},{c(false,'Wait in silence (+3 stress)'),aM{st=3}}},[6]={gC and c(false,'A coworker is hurt')or c(false,'A colleague is ill'),c(false,'The person next to you cannot work, but the shift must be finished.'),
{c(false,'Work for two (-16 en, recommendation)'),aM{en=-16,rec=true,trust=5}},{c(false,'Help and call a medic (-6 en, +4 trust)'),aM{en=-6,trust=4}},{c(false,'Do only your part (-4 trust)'),aM{trust=-4}}},
[7]={c(false,'Town inspection'),c(false,'An inspector asks how things are run here. The boss is watching you.'),{c(false,'Tell the truth (+6 fame, +8 stress)'),aM{fame=6,st=8}},
{c(false,'Stay vague (+2 stress)'),aM{st=2}},{c(false,'Praise the boss (+$5, -3 trust)'),aM{cash=5,trust=-3}}},[8]={c(false,'A staff party'),c(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{c(false,'Stay to the end (-$3, -10 en, -12 stress)'),aM{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c(false,'Drop in for an hour (-$3, -5 stress)'),aM{cash=-3,st=-5,trust=2}},
{c(false,'Go home to sleep (+6 en)'),aM{en=6,trust=-1}}},[9]={c(false,'New equipment'),c(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{c(false,'Figure it out (-12 en, +5 skill)'),aM{en=-12,skill=5}},{c(false,'Learn together (-5 en, +2 skill)'),aM{en=-5,skill=2,trust=2}},{c(false,'Keep to the old way'),aM{}}},
}local V=fk[bs]v.pendingEvent={title=V[1],desc=V[2],opts={V[3],V[4],V[5]}}else
v.pendingEvent={title=c(false,'Efficiency Idea at Work'),desc=c(false,
'You spotted a way to streamline work at '..s.employer..'. Drafting it raises your base pay!'),opts={{c(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()d.tx(function()a.energy=m(0,a.energy-12)
if(s.raises or 0)<3 then s.basePay=(s.basePay or s.weeklyPay)+3;s.raises=(s.raises or 0)+1 end
s.weeklyPay=v.effectivePay(a,s.basePay,s.craftId or 3)b.log(c(false,'Career'),c(false,'Pay raised to $'..s.weeklyPay..'/wk!'))
v.pendingEvent=nil
end)end},{c(false,'Share with coworkers (+trust)'),function()d.tx(function()a.mood=K((a.mood or 60)+8,0,100)for I,g in ipairs(aa.contacts)do if g.cid==s.cid then g.trust=K((g.trust or 20)+6,0,100)end end
v.pendingEvent=nil
end)end},{c(false,'Keep quiet (save energy)'),function()d.tx(function()v.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function v.closePayWeek(j)local s=v.current;local a=b.person
if not s or not a then return 0 end
local bA=b.weekTempo=='hard'and 1.15 or b.weekTempo=='mentor'and 0.90 or 1.0
local di=s.shiftsDone or 0
local ah=D(s.weeklyPay*L(6,di)/5*bA)if ah>0 and b.EduLaw and b.EduLaw.garnish then ah=ah-b.EduLaw.garnish(ah)end
ah=m(0,ah-(s.owed or 0));s.owed=nil
a.cash=a.cash+ah
s.shiftsDone=0
if di==0 then
if(b.elapsed or 0)-(s.hireDay or 0)>=6 and(b.elapsed or 0)>(s.leaveUntil or 0)then
s.idle=(s.idle or 0)+1
if s.idle>=2 then
b.log(c(false,'Job'),c(false,'Dismissed for absence: '..s.employer..'.'))
if j then j.stopReason=c(false,'Dismissed: two weeks without a single shift.')end
v.quit()end
end
return ah
end
s.idle=0
if di<3 then return ah end
s.weeksWorked=(s.weeksWorked or 0)+1
a.weeksExp=(a.weeksExp or 0)+1
if s.weeksWorked%4==0 then a.hasRec=true end
if a.stats then
local q=s.load==3 and 1 or s.load==2 and 2 or((s.craftId or 0)==16 or(s.craftId or 0)==15)and 5 or o.brainy(s.craftId)and 4 or 3
local cJ=a.stats[q]or 5
b.Odds.xp(3);b.Odds.grow(q,cJ<5 and 16 or cJ<7 and 8 or 4)end
if s.weeksWorked==4 then
aa.addContact(c(false,'Supervisor ').._.mayor({originId=s.cid+3}),s.employer,s.cid,10)end
if b.Events and b.Events.onPayWeek then b.Events.onPayWeek(s,j)end
return ah
end
local function gg(...)return(d.F[3030]or d.cold(3030,function()return d,_,o,v,c,b,r,O,L end))(...)end
function v.pack()local s=v.current
if not s then return''end
return table.concat({s.cid,s.roleId,aC(s.employer),s.weeklyPay,s.hireDay,s.shiftsDone,
s.weeksWorked,s.load,s.craftId or 3,s.basePay or s.weeklyPay,aC(s.posTitle or''),s.tier or 1,s.leaveUntil or 0},':')end
function v.unpack(Z)v.current=nil;v.pendingEvent=nil;v.leaveCallback=nil
if not Z or Z==''then return end
local a={}for k in(Z..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=8 and a[1]~=''then
local eR=tonumber(a[2])or 1
local u=ca[eR]or ca[1]local eJ=(a[11]and a[11]~='')and aD(a[11])or c(u[4],u[5])v.current={cid=tonumber(a[1]),roleId=eR,employer=aD(a[3]),weeklyPay=tonumber(a[4]),hireDay=tonumber(a[5]),shiftsDone=tonumber(a[6]),
weeksWorked=tonumber(a[7]),load=tonumber(a[8]),craftId=tonumber(a[9])or u[10]or 3,basePay=tonumber(a[10])or tonumber(a[4]),posTitle=eJ,tier=tonumber(a[12])or u[3]or 1,leaveUntil=tonumber(a[13])or 0,}if b.person then
b.person.job=v.current.roleId
b.person.jobTitle=eJ..' · '..v.current.employer
end
end
end
b.Jobs=v
d.reg('jobs_career',{workShift=v.workShift,closePayWeek=v.closePayWeek,quit=v.quit,guardLeaveTown=v.guardLeaveTown,pack=v.pack,extra=function()local s=v.current or{}
return{ed=v.lastEventDay,ei=v.lastEventIdx,sd=s.lastShiftDay,idle=s.idle,raises=s.raises,ow=s.owed}end,setExtra=function(k)v.lastEventDay,v.lastEventIdx=k.ed or-30,k.ei or 0
if v.current then v.current.lastShiftDay,v.current.idle,v.current.raises=k.sd,k.idle or 0,k.raises or 0;v.current.owed=k.ow end
end,unpack=v.unpack,deal_cards=function(ae)if v.current then
ae[#ae+1]={(v.current.posTitle or c(false,'Job'))..': $'..v.current.weeklyPay..c(false,'/wk (')..v.current.shiftsDone..'/5)',b.go('jobs')}end
end,screens={jobs=gg,job_leave=gf},
})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=b.L,b.esc,b.unesc,b.roll
local r,_,aa,o,aU=b.World,b.Civic,b.Know,b.Hero,b.Store
local P={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function eS(bM)local ad=0
for H=1,6 do
local cp=r.near(bM,H)local u=cp and r.road(bM,cp)if u then
local ba=type(u)=='number'and r.Roads()[u]or type(u)=='table'and u or nil
local ee=ba and(tonumber(ba[3])or 1)or 1
if ee>ad then ad=ee end
end
end
return ad
end
local function dG(...)return(d.F[3031]or d.cold(3031,function()return aa,aU,P,b,r end))(...)end
P.ride=dG
local function gG(bM)if r.W(bM)~=nil then return true end
for H=1,6 do
local cp=r.near(bM,H)if cp and r.W(cp)~=nil then return true end
end
return false
end
function P.syncHere()local gA=b.Items and b.Items.hasItem(8)or false
local ey=false
local d3=false
if P.activeVid>0 then
local A=P.getVehicle(P.activeVid)
if not A or A.hex~=b.hero then P.activeVid=0 end
end
for I,A in ipairs(P.vehicles)do
if A.hex==b.hero then
if P.activeVid==0 and A.cond>0 then P.activeVid=A.id end
if A.kind=='boat'and A.cond>0 then ey=true end
if A.id==P.activeVid and A.cond>0 then
if A.kind=='car'and(A.fuel or 0)>0 then d3=true end
end
end
end
b.boat=gA or ey
b.car=d3
end
function P.getVehicle(hM)for I,A in ipairs(P.vehicles)do if A.id==hM then return A end end
return nil
end
function P.vehiclesAt(bM)
local M={}for I,A in ipairs(P.vehicles)do if A.hex==bM then M[#M+1]=A end end
return M
end
function P.cargoBonus()local A=P.getVehicle(P.activeVid)if not A or A.hex~=b.hero or A.cond<=0 then return 0,0 end
if P.spec and A.m then local N=P.spec(A);return N[11],N[12]end
if A.kind=='car'then return 120,180 end
if A.kind=='cart'then return 60,90 end
if A.kind=='boat'then return 50,80 end
return 0,0
end
function P.buyVehicle(...)return(d.F[3032]or d.cold(3032,function()return d,c,P,b,r,m end))(...)end
function P.refuelOrRepair(...)return(d.F[3033]or d.cold(3033,function()return d,c,P,b,L end))(...)end
function P.driveTo(bK)return b.Way.start('ride',bK)end
P.roadClass,P.shore=eS,gG
function P.listTickets(...)return(d.F[3034]or d.cold(3034,function()return c,b,r,m,aI,D end))(...)end
function P.buyTicket(...)return(d.F[3035]or d.cold(3035,function()return d,c,b,r,m,L,dG,aI end))(...)end
function P.checkHitchhike(...)return(d.F[3036]or d.cold(3036,function()return o,c,P,b,r,K,m,eS,aI end))(...)end
local function gz(bK,a5)
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(bK,a5)else a5()end
end
local function gj(...)return(d.F[3037]or d.cold(3037,function()return d,o,c,P,b,r,gz,m,L,dG end))(...)end
function P.tripOptions(hS)P.syncHere()local A=P.getVehicle(P.activeVid)if A and A.hex==b.hero and A.cond>0 then
local bp=c(false,'Go by: ')..P.name(A)
b.btn(8,L(600,hS+8),464,62,bp,function()local eV=function()local dD,U=P.driveTo(b.sel)if not dD then b.err=U end
end
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(b.sel,eV)else eV()end
end)return true
end
end
function P.pack()
local dW={}for I,A in ipairs(P.vehicles)do
dW[#dW+1]=table.concat({A.id,A.kind,A.hex,A.cond,A.fuel or 0},':')end
return P.activeVid..'|'..table.concat(dW,',')..'|'end
function P.unpack(Z)P.vehicles,P.activeVid={},0
if not Z or Z==''then return end
local fE,hP=Z:match('^(%d+)|([^|]*)|(.*)$')P.activeVid=tonumber(fE)or 0
for aw in(hP or''):gmatch('[^,]+')do
local S,du,gD,dd,gu=aw:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if S then
P.vehicles[#P.vehicles+1]={id=tonumber(S),kind=du,hex=tonumber(gD),cond=tonumber(dd),fuel=tonumber(gu)}
end
end
P.syncHere()end
b.Transit=P
d.reg('transit',{syncHere=P.syncHere,cargoBonus=P.cargoBonus,tripOptions=P.tripOptions,pack=P.pack,unpack=P.unpack,screens={transit=gj,},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aI=b.L,b.roll
local r,_,aa,o=b.World,b.Civic,b.Know,b.Hero
local n={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function n.getFame(h)return(h and n.fame[h])or 0 end
function n.addFame(h,bX)if not h then return 0 end
if(bX or 1)>1 and b.Odds and b.Odds.has('name')then bX=D(bX*1.5)end
n.fame[h]=K((n.fame[h]or 0)+(bX or 1),-100,100)return n.fame[h]end
function n.ensureCityGov(...)return(d.F[3038]or d.cold(3038,function()return n,b,r,K,m,D end))(...)end
function n.changeApproval(h,bX)n.ensureCityGov(h)n.approval[h]=K((n.approval[h]or 55)+bX,0,100)return n.approval[h]end
n.YEAR=312
function n.flow(h)local f=r.Cities()[h]local fa=_.meanWeeklyWage(f)or 25
local ff=m(60,f.d and f.d.work or 0)local ah=1.0*ff*fa
local eX=1.0*(f.turnover or 0)/n.YEAR
return{wage=fa,work=ff,pay=ah,sales=eX,people=ah*0.06,firms=L(eX*0.025,ah*0.06),land=ah*0.01}end
function n.base(h)local e=n.flow(h);return m(400,D(e.people+e.firms+e.land))end
function n.k(h)return m(6,160*(n.base(h)/80000)^0.85)end
function n.big(h,E)if E==0 then return 0 end
local A,N=math.abs(E)*n.k(h),1
while A/N>=100 do N=N*10 end
return D(A/N)*N*(E<0 and-1 or 1)end
function n.cityBudgetNumbers(...)return(d.F[3039]or d.cold(3039,function()return n,b,r,m,D end))(...)end
function n.mayorSalary()if n.mayorCid<=0 then return 0 end
local f=r.Cities()[n.mayorCid]if not f or f.ghost then return 0 end
return m(40,D((_.meanWeeklyWage(f)or 25)*2.0))end
function n.pollSupport(...)return(d.F[3040]or d.cold(3040,function()return o,aa,n,b,r,K,O,m,L,D end))(...)end
function n.giveSpeech(...)return(d.F[3041]or d.cold(3041,function()return d,o,c,n,b,O,m end))(...)end
function n.runCampaignAds(...)return(d.F[3042]or d.cold(3042,function()return d,o,c,n,b,r end))(...)end
function n.runForMayor(...)return(d.F[3043]or d.cold(3043,function()return d,c,n,b,r,K,aI end))(...)end
function n.adjustTax(...)return(d.F[3044]or d.cold(3044,function()return d,c,n,b,K end))(...)end
function n.mayorDecree(...)return(d.F[3045]or d.cold(3045,function()return d,_,c,n,b,r,L end))(...)end
local function fR(f,H)local h=f.id or 0
if h==0 then for z,g in ipairs(r.Cities())do if g==f then h=z;break end end end
local C=n.acts[h]if not C then return end
for I,q in ipairs({'care','clean','safe'})do
if C[q]then H[q]=K((H[q]or 5)+C[q][1],0,10)end
end
if C.care and f.services[3]then f.services[3].open=m(1,f.services[3].open)end
if C.safe and f.services[4]then f.services[4].open=m(1,f.services[4].open)end
if C.edu then for N=1,2 do if f.services[N]then f.services[N].open=m(1,f.services[N].open)end end end
end
local function eQ(a,j,aO,hB)n.mayorCid=0;a.jobTitle=nil
n.lastActionMsg=aO
b.log(hB,aO)if j then j.stopReason=aO end
end
local function hv(a,j)local cg=false
for h,C in pairs(n.acts)do
for q,A in pairs(C)do
A[2]=A[2]-1
if A[2]<=0 then C[q]=nil;cg=true end
end
if not next(C)then n.acts[h]=nil end
end
local h=n.mayorCid
local f=h>0 and r.Cities()[h]if h>0 and(not f or f.ghost)then n.mayorCid=0;h=0 end
if h<=0 then if cg then _.refresh()end;return end
local dM,a2,aA=n.ensureCityGov(h)local I,I,gX=n.cityBudgetNumbers(h)a2=a2+gX
if dM>=16 then aA=aA-5
elseif dM>=13 then aA=aA-2
elseif dM<=6 then aA=aA+2 end
if b.Mayor then
n.approval[h]=aA
aA=aA+b.Mayor.week(a,h,j)if n.mayorCid~=h then return end
end
if a2<0 then
aA=aA-6
local C=n.acts[h]or{};n.acts[h]=C
C.clean={m(-4,(C.clean and C.clean[1]or 0)-1),12};cg=true
n.lastActionMsg=c(false,'Empty treasury ('..b.dollars(a2)..'): services go unpaid, cleanliness and approval drop.')
b.log(c(false,'Mayor'),n.lastActionMsg)else
local aE=b.rollHero(100)if aE<=8 then
local C=n.acts[h]or{};n.acts[h]=C
C.clean={m(-4,(C.clean and C.clean[1]or 0)-2),8};cg=true;aA=aA-4
n.lastActionMsg=c(false,'A sewer main burst: muddy streets, approval -4%.')
b.log(c(false,'Mayor'),n.lastActionMsg)elseif aE>=92 then
local eq=n.big(h,130);a2=a2+eq;aA=aA+3
n.lastActionMsg=c(false,'The fair brought the treasury ')..b.dollars(eq)..c(false,', approval +3%.')
end
end
if cg then _.refresh()end
n.treasury[h],n.approval[h]=a2,K(D(aA),0,100)if n.approval[h]<22 or a2<-n.base(h)then
n.treasury[h]=m(0,a2)eQ(a,j,c(false,'The council voted no confidence: you are no longer mayor.'),c(false,'Impeached'))
return
end
local eW=n.mayorSalary()a.cash=a.cash+eW
if j then j.earned=(j.earned or 0)+eW end
a.weeksExp=(a.weeksExp or 0)+1
n.termWeeksLeft=m(0,n.termWeeksLeft-1)if n.termWeeksLeft==0 and b.Mayor then b.Mayor.reelect(a,h)
elseif n.termWeeksLeft==0 then
n.lastRunDay=-999
eQ(a,j,c(false,'Your term as mayor is over. You may run again.'),c(false,'Mayor'))end
end
local function ek(...)return(d.F[3046]or d.cold(3046,function()return d,_,c,n,b,r,m end))(...)end
function n.pack()for h in pairs(n.old)do if r.Cities()[h]then n.ensureCityGov(h)end end
local dn,dU,dT,c4={},{},{},{}for h,A in pairs(n.fame)do if A~=0 then dn[#dn+1]=h..':'..A end end
for h,A in pairs(n.cityTax)do dU[#dU+1]=h..':'..A end
for h,A in pairs(n.treasury)do dT[#dT+1]=h..':'..A end
for h,A in pairs(n.approval)do c4[#c4+1]=h..':'..A end
return table.concat({n.mayorCid,n.termWeeksLeft,table.concat(dn,','),table.concat(dU,','),table.concat(dT,','),table.concat(c4,','),2
},'|')end
function n.unpack(Z)n.fame,n.cityTax,n.treasury,n.approval={},{},{},{}n.mayorCid,n.termWeeksLeft,n.lastActionMsg=0,0,nil
n.acts,n.lastDecree,n.old={},{},{}
n.lastSpeechDay,n.lastAdsDay,n.lastRunDay=-9,-9,-999
if not Z or Z==''then return end
local a={}for k in(Z..'|'):gmatch('([^|]*)|')do a[#a+1]=k end
n.mayorCid=tonumber(a[1])or 0
n.termWeeksLeft=tonumber(a[2])or 0
local function cQ(hy,gn)
for aw in(hy or''):gmatch('[^,]+')do
local q,A=aw:match('^(%d+):([%-%d]+)$')if q then gn[tonumber(q)]=tonumber(A)end
end
end
cQ(a[3],n.fame);cQ(a[4],n.cityTax)cQ(a[5],n.treasury);cQ(a[6],n.approval)if a[7]~='2'then n.old,n.treasury=n.treasury,{}end
end
b.Politics=n
d.reg('politics',{getFame=n.getFame,addFame=n.addFame,changeApproval=n.changeApproval,mayorSalary=n.mayorSalary,runForMayor=n.runForMayor,week_end=hv,city_mod=fR,extra=function()
return{sp=n.lastSpeechDay,ad=n.lastAdsDay,run=n.lastRunDay,acts=n.acts,dec=n.lastDecree}end,setExtra=function(k)n.lastSpeechDay,n.lastAdsDay,n.lastRunDay=k.sp or-9,k.ad or-9,k.run or-999
n.acts,n.lastDecree=k.acts or{},k.dec or{}
if next(n.acts)and#r.Cities()>0 then _.refresh()end
end,pack=n.pack,unpack=n.unpack,deal_cards=function(ae)if n.mayorCid>0 then
local h=n.mayorCid
local f=r.Cities()[h]local I,a2,aA=n.ensureCityGov(h)
ae[#ae+1]={c(false,'Mayor ')..(f and r.title(f)or'?')..': '..c(false,'treas ')..b.dollars(a2)..' · '..aA..'%',b.go('politics')}end
end,screens={mayor=ek,politics=ek},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=b.L,b.esc,b.unesc,b.roll
local r,_,aa,o,aU=b.World,b.Civic,b.Know,b.Hero,b.Store
local function b5(k)return O(k*100+0.5)/100 end
local p={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function p.countryLaw(bI)bI=bI or 1
local dJ=(b.seed or 1)+bI*97
local fJ=(dJ%3)
local f2=(dJ%4==0)local fW=K(4+(dJ%6)+(b.year>=1970 and 1 or 0),2,10)return{country=bI,betRule=fJ,debtArrest=f2,courtIndep=fW,}end
function p.localClinicState(h)local f=r.Cities()[h]if not f or f.ghost then return'none',c(false,'No clinic in settlement')end
local gI=aa.visited[h]or aa.get(h,'clinic')if not gI and r.S(b.hero)~=h and not b.debug then
return'unknown',c(false,'Not checked yet (ask locals or call)')end
local e3=f.services and f.services[3]
if not e3 then return'none',c(false,'No hospital here')end
if e3.open<=0 then return'closed',c(false,'Local hospital is closed')end
local hd=(f.d.care<=2)and(aI(h*13,(b.elapsed or 0)+77,100)<=45)if hd then return'full',c(false,'Hospital open, but no beds today')end
return'open',c(false,'Admissions open (doctor on duty)')end
function p.findNearestClinics(...)return(d.F[3047]or d.cold(3047,function()return b,r end))(...)end
function p.visitClinic(...)return(d.F[3048]or d.cold(3048,function()return d,p,o,aa,c,b end))(...)end
function p.charityVisit(...)return(d.F[3049]or d.cold(3049,function()return d,p,o,c,b end))(...)end
function p.availableCourse(...)return(d.F[3050]or d.cold(3050,function()return c,b,r end))(...)end
function p.findNearestSchools(...)return(d.F[3051]or d.cold(3051,function()return _,p,b,r,m end))(...)end
function p.enroll(...)return(d.F[3052]or d.cold(3052,function()return d,p,c,b,r,m end))(...)end
function p.onJobQuit()local G,a=p.bond,b.person
if not G or not a then return end
local bk=m(1,D(G.fee*G.weeks/8))local eI=L(a.cash,bk)a.cash=a.cash-eI;a.rentDebt=a.rentDebt or 0
p.bond=nil
if p.course then p.course.sponsored=false end
b.log(c(false,'Study'),c(false,'Tuition bond broken: paid back $'..eI..'.'))end
local function ex(aR,j)local a=b.person
a.edu=m(a.edu or 1,aR.targetEdu)if a.stats then
b.Odds.grow(4,100);b.Odds.read(15);b.Odds.xp(50)
if aR.targetEdu>=4 then b.Odds.grow(6,100)end
end
p.course=nil
local aO=c(false,'Graduated: ')..aR.name..c(false,'. Intellect ')..a.stats[4]..'/10.'b.log(c(false,'Diploma'),aO)if j then j.stopReason=aO else b.err=aO end
end
function p.accrueLoanDays(R,ei)if not R or R.principal<=0 or ei<=0 then return 0 end
local az=b5(R.principal*R.rate*ei/365.0)R.accruedInt=b5((R.accruedInt or 0)+az)return az
end
function p.payLoan(...)return(d.F[3053]or d.cold(3053,function()return d,b,m,L,b5 end))(...)end
function p.creditLimit(...)return(d.F[3054]or d.cold(3054,function()return p,b,O,m end))(...)end
function p.finance(aW)
local ct=math.ceil(aW*0.4);local E=aW-ct
for I,ab in ipairs(p.loans)do if ab.kind=='biz'and ab.principal>0 then return nil,c(false,'Pay off the earlier business loan first.')end end
if b.person.traits and b.person.traits.record then return nil,c(false,'With a record the bank gives no business loan.')end
return ct,E,math.ceil(E*0.0075)end
function p.buyOnCredit(...)return(d.F[3055]or d.cold(3055,function()return p,b,r,m end))(...)end
local function hc(R,j)local ad,A
for E,e in ipairs(b.Biz.firms)do local k=b.Biz.liquidationValue(e);if not e.illegal and k>(A or 0)then ad,A=E,k end end
if not ad then return end
local aF,a=b.Biz.firms[ad].name,b.person
b.Biz.closeAndSellFirm(ad)
p.payLoan(R,L(a.cash,R.principal+R.accruedInt))if j then j.stopReason=c(false,'The bank sold your business for the debt: ')..aF..'.'end
end
function p.garnish(ah)local dL=0
for I,R in ipairs(p.loans)do
if R.principal>0 and(R.stage or 0)>=3 then
local k=L(O(ah/4),math.ceil(R.principal+R.accruedInt))if k>0 then
local z=L(R.accruedInt,k)R.accruedInt=b5(R.accruedInt-z)R.principal=m(0,b5(R.principal-(k-z)))dL=dL+k
end
break
end
end
return dL
end
function p.takeLoan(...)return(d.F[3056]or d.cold(3056,function()return d,p,c,b,r,O,m,b5 end))(...)end
function p.arrestChance(dc,fI)local hk=dc and dc.d and dc.d.safe or 5
local N=b.Odds and b.person and b.person.stats and(b.Odds.s(4)-5)*3+(b.Odds.s(6)-5)*2+(b.Odds.s(3)-5)*2 or 0
return K((fI or 18)+hk*6-N,5,95)end
function p.mercy(dv)return b.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{O(b.Odds.fame(dv.cid)/5),{false,'your name'}},{dv.hasLawyer and 22 or 0,{false,'the lawyer'}},{dv.speech or 0,{false,'your speech'}},{b.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*L(4,b.Prison and b.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function p.commitTheft(...)return(d.F[3057]or d.cold(3057,function()return d,p,aa,c,b,r,K,m end))(...)end
local d_={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
verdict={false,'Executed by sentence of the court'},work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function p.epitaph()local a=b.person
local g=d_[a.deathCause or'exhaustion']or d_.exhaustion
local dr=c(g[1],g[2])if b.ru and a.sex==2 then dr=dr:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return dr..', '..r.shortPlace(b.hero)..', '..o.age(a)..c(false,' y')
end
function p.lifeSummary(...)return(d.F[3058]or d.cold(3058,function()return o,aa,c,b,O,m end))(...)end
function p.checkDeathBio()local a=b.person
if a and not a.alive and not p.bioSaved then
p.bioSaved=true
if b.Jobs and b.Jobs.current then b.Jobs.current=nil;a.job=nil end
local hT=o.birthYear(a)..'–'..b.year
local eo=p.epitaph()local gx=table.concat(o.bioLines(a),'\n')..'\n'..table.concat(p.lifeSummary(),'\n')..'\n'..eo
if aU then aU.saveCompletedBio(a.name,hT,eo,gx)end
b.dirty=true
b.screen='bio_end'end
end
local function g5(a,j)if p.recovery then
p.recovery.daysLeft=p.recovery.daysLeft-1
o.heal(a,3)if p.recovery.daysLeft<=0 then
a.illness=0
p.recovery=nil
end
end
local aR=p.course
local cx=b.weekday()if aR and cx>=2 and cx<=4 and p.prisonDays<=0 then
if(b.hour or 16)<18 and a.energy>=14 and r.S(b.hero)==aR.cid then
a.energy=m(0,a.energy-10)aR.classesDone=aR.classesDone+1
if aR.classesDone>=aR.classesNeed then ex(aR,j)end
else
aR.missed=(aR.missed or 0)+1
end
end
local fZ=r.C(b.hero)for I,R in ipairs(p.loans)do
if R.principal>0 then
p.accrueLoanDays(R,1)if(b.elapsed or 0)>=R.nextDueDay then
R.nextDueDay=(b.elapsed or 0)+7
if a.cash>=R.weeklyPay then
p.payLoan(R,L(R.principal+R.accruedInt,R.weeklyPay))
else
local gV=fZ==R.country
R.stage=(R.stage or 0)+1
if R.stage>=4 and R.kind=='biz'then hc(R,j)elseif R.stage==1 and j then
j.stopReason=c(false,'Loan payment overdue: $')..R.weeklyPay..'.'elseif R.stage==3 and j then
j.stopReason=c(false,'The bank will take a quarter of your wages.')elseif R.stage==4 and j then
j.stopReason=c(false,'Court debt judgment issued')elseif R.stage>=5 and gV and R.kind~='family'and p.countryLaw(R.country).debtArrest and p.prisonDays==0 then
p.prisonDays=7;R.stage=2
if b.Prison then b.Prison.enter(7)end
if j then j.stopReason=c(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
if p.prisonDays>0 then b.Code.day(a,j);if not a.alive then return end
else p.hearing(a,j)end
if p.prisonDays>0 then
p.prisonDays=p.prisonDays-1
p.servedDays=(p.servedDays or 0)+1
a.stress=K((a.stress or 0)+2,0,100)if p.prisonDays==0 then
b.log(c(false,'Court'),c(false,'Sentence served, you are free.'))
if j then j.stopReason=c(false,'Sentence served, you are free.')end
end
end
p.checkDeathBio()end
local function gd(...)return(d.F[3059]or d.cold(3059,function()return d,p,o,c,b,r,m end))(...)end
local function g9(u)return string.format('%.1f%%',u*100)end
local function dj(...)return(d.F[3060]or d.cold(3060,function()return d,p,o,aa,c,b,r,O,ex,m,L,g9 end))(...)end
local function f8(...)return(d.F[3061]or d.cold(3061,function()return p,o,c,b end))(...)end
function p.pack()local g=p.course
local ci=g and table.concat({g.targetEdu,g.cid,aC(g.name),g.classesNeed,g.classesDone,g.missed,g.sponsored and 1 or 0},':')or''
local af={}for I,ab in ipairs(p.loans)do
af[#af+1]=table.concat({ab.id,ab.country,string.format('%.2f',ab.principal),string.format('%.4f',ab.rate),string.format('%.2f',ab.accruedInt),ab.weeklyPay,ab.nextDueDay,ab.stage,ab.kind},':')end
return p.prisonDays..'|'..ci..'|'..table.concat(af,',')
end
function p.unpack(Z)p.course,p.loans,p.legalCase,p.recovery,p.prisonDays,p.bioSaved=nil,{},nil,nil,0,false
p.bond,p.charityDay,p.lastSelfStudyDay,p.visitDay,p.servedDays=nil,-99,-1,nil,0
if not Z or Z==''then return end
local ha,ch,gN=Z:match('^(%d+)|([^|]*)|(.*)$')p.prisonDays=tonumber(ha)or 0
if ch and ch~=''then
local e6,h,bp,fT,fP,dz,hu=ch:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if e6 then
p.course={targetEdu=tonumber(e6),cid=tonumber(h),name=aD(bp),classesNeed=tonumber(fT),classesDone=tonumber(fP),missed=tonumber(dz),sponsored=hu=='1'}
end
end
for aw in(gN or''):gmatch('[^,]+')do
local S,fU,bP,hh,fD,hR,dA,ar,gH=aw:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if S then
p.loans[#p.loans+1]={id=tonumber(S),country=tonumber(fU),principal=tonumber(bP),rate=tonumber(hh),
accruedInt=tonumber(fD),weeklyPay=tonumber(hR),nextDueDay=tonumber(dA),stage=tonumber(ar),kind=gH}end
end
end
b.EduLaw=p
d.reg('edu_law',{countryLaw=p.countryLaw,arrestChance=p.arrestChance,accrueLoanDays=p.accrueLoanDays,payLoan=p.payLoan,
checkDeathBio=p.checkDeathBio,day_step=g5,week_end=function()local G=p.bond
if G and b.Jobs and b.Jobs.current then
G.weeks=G.weeks-1
if G.weeks<=0 then p.bond=nil end
end
end,extra=function()local g=p.course
return{lc=p.legalCase,rec=p.recovery,bond=p.bond,ch=p.charityDay,st=p.lastSelfStudyDay,
v=p.visitDay,sd=p.servedDays,bio=p.bioSaved,fee=g and g.fee}end,setExtra=function(k)p.legalCase,p.recovery,p.bond=k.lc,k.rec,k.bond
p.charityDay,p.lastSelfStudyDay,p.visitDay,p.servedDays=k.ch or-99,k.st or-1,k.v,k.sd or 0
p.bioSaved=k.bio or false
if p.course then p.course.fee=k.fee or 40 end
end,pack=p.pack,unpack=p.unpack,deal_cards=function(ae)for I,ab in ipairs(p.loans)do
if ab.principal>0 then
ae[#ae+1]={c(false,'Loan: ')..b.dollars(math.ceil(ab.principal+ab.accruedInt)),function()b.open('bank',1)end}
break
end
end
if p.course then
ae[#ae+1]={c(false,'Course: ')..p.course.classesDone..'/'..p.course.classesNeed,function()b.open('edu_law',1)end}end
if p.legalCase then
ae[#ae+1]={c(false,'Court in ')..m(0,p.legalCase.dueDay-(b.elapsed or 0))..c(false,' d: ')..p.legalCase.charge,function()b.open('law',1)end}
end
end,screens={clinic=gd,edu_law=function()dj(1)end,bank=function()dj(2)end,law=function()dj(3)end,bio_end=f8,},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD=b.L,b.esc,b.unesc
local r,_=b.World,b.Civic
local ax={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local c2={1,1,2,10,40,1,1,2,10}local cZ={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local fn={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local cC={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local fu={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local ft={'Discount (volume)','Market price','Premium (margin)'}local w={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=ax,SIZE=c2,
}function w.size(e)return c2[e.fmt]or 1 end
function w.start(ew)local H=ax[ew]local E=H[5]*H[6]*H[7]*(ew==9 and 4 or 1)+H[12]*34+20
local N=E>=10000 and 1000 or E>=1000 and 100 or 10
return D(E/N)*N
end
function w.debtLimit(e)return e.illegal and 55 or m(55,D(w.start(e.fmt)*0.4))end
function w.retail(e)return e.fmt<=2 or e.fmt==9 end
local function bw(e)return b.Plant and b.Plant.has(e)end
function w.branchDef(cc)return cZ[cc or 1]or cZ[1]end
function w.branchName(cc)local G=w.branchDef(cc);return c(G[2],G[3])end
function w.rawName(cc)local G=w.branchDef(cc);return c(G[4],G[5])end
function w.activeProductsLine(e)if e.illegal then return c(false,'Shadow operations')end
if bw(e)then return b.Plant.line(e)end
local G=w.branchDef(e.prof or 1)local ao=b.ru and G[6]or G[7]local W=K(e.level or 1,1,3)local M={}for z=1,W do M[#M+1]=ao[z]end
return table.concat(M,' + ')end
function w.nextWorkshopProduct(e)local G=w.branchDef(e.prof or 1)local ao=b.ru and G[6]or G[7]local cq=(e.level or 1)+1
return ao[cq]or c(false,'Line modernization')end
function w.optimalStaff(e)if bw(e)then return b.Plant.stats(e).slots end
local H=ax[e.fmt]or ax[1]return m(1,H[5]*(e.level or 1))end
function w.weekNeed(e)if bw(e)then return O(b.Plant.stats(e).cap)end
return w.optimalStaff(e)*ax[e.fmt][6]end
function w.workerWeeklyWage(e)local f=r.Cities()[e.cid]return K(D((_.meanWeeklyWage(f)or 34)*0.68),14,60)
end
function w.cityProducesBranch(...)return(d.F[3062]or d.cold(3062,function()return w,c,r,L end))(...)end
function w.scanSupplyChain(...)return(d.F[3063]or d.cold(3063,function()return w,r end))(...)end
function w.effectiveSupplyCosts(e)
local C,G,g=w.supplyBase(e)if bw(e)then C=m(1,D(C*b.Plant.stats(e).raw*10)/10)end
return C,G,g
end
function w.supplyBase(...)return(d.F[3064]or d.cold(3064,function()return w,ax,c,cC,c2,b,r,m,D end))(...)end
function w.hasFirmIn(h)for I,e in ipairs(w.firms)do if e.cid==h and e.cond>0 then return true end end
return false
end
function w.raidRiskPct(e)if not e or not e.illegal or e.conserved or e.cond<=0 then return 0 end
return(b.Ward.raid(e))end
function w.listManagerCandidates(h,e)local aB=(e and w.size(e)or 1)^0.6
local M={}for bE=1,3 do
local co=cC[bE]local bp=_.mayor({originId=h*19+bE*11})M[bE]={tier=bE,name=bp,role=c(co[2],co[3]),exp=co[4],salary=D(co[5]*aB),maxShops=co[8],
}end
return M
end
function w.hireManager(e,aJ)if not e then return false end
return d.tx(function()if not aJ then
e.hasManager=false;e.mgrTier=0;e.mgrName='';e.mgrPay=0
else
e.hasManager=true;e.mgrTier=aJ.tier;e.mgrName=aJ.name;e.mgrPay=aJ.salary
b.log(c(false,'Staff'),c(false,'Hired manager '..aJ.name))end
return true
end)end
function w.openNew(...)return(d.F[3065]or d.cold(3065,function()return d,w,ax,c,b,r,K,m,D end))(...)end
function w.acquireExisting(...)return(d.F[3066]or d.cold(3066,function()return d,w,_,ax,fn,c,b,r,m,D end))(...)end
function w.upgradeCost(e)local H=ax[e.fmt]or ax[1]return D(H[4]*0.60*(e.level or 1))
end
function w.upgradeFirm(...)return(d.F[3067]or d.cold(3067,function()return d,w,c,b,bw,L end))(...)end
function w.liquidationValue(e)if not e then return 0 end
local H=ax[e.fmt]or ax[1]local gs=D(H[4]*(1+((e.level or 1)-1)*0.4)*(m(0,e.cond)/10.0)*0.55)local hx=D((e.stock or 0)*(e.unitCost or 2)*0.8)return m(0,(e.cash or 0)+hx+gs)
end
function w.closeAndSellFirm(...)return(d.F[3068]or d.cold(3068,function()return d,w,c,b,K,m end))(...)end
function w.transferCash(e,bJ)local a=b.person
if not e or not a or bJ==0 then return false end
if bJ>0 and a.cash<bJ then return false,c(false,'Not enough personal cash')end
if bJ<0 and e.cash<(-bJ)then return false,c(false,'Not enough firm cash')end
return d.tx(function()a.cash=a.cash-bJ
e.cash=e.cash+bJ
return true
end)end
function w.buyBatch(e,bQ)
if not e or e.cond<=0 or bQ<=0 then return false end
local e9=(e.supplyMode or 0)==0 and e.unitCost or select(1,w.effectiveSupplyCosts(e))local aW=D(bQ*e9)if e.cash<aW then return false,c(false,'Firm cash needed: ')..b.dollars(aW)end
return d.tx(function()e.cash=e.cash-aW
e.unitCost=e9
e.stock=(e.stock or 0)+bQ
return true
end)end
function w.payFrom(e,bh)local a=b.person
local C=K(e.cash,0,bh);e.cash=e.cash-C;bh=bh-C
local G=K(a.cash,0,bh);a.cash=a.cash-G;bh=bh-G
e.cash=e.cash-bh
end
local c9
local function gQ(...)return(d.F[3069]or d.cold(3069,function()return w,cC,b,c9,bw,D end))(...)end
c9=function(...)return(d.F[3070]or d.cold(3070,function()return d,w,c,b,m end))(...)end
function w.bankrupt(e,j)e.cond=0;e.stock=0;e.conserved=true
e.lastEvent=c(false,'"'..e.name..'" went bankrupt.')b.log(c(false,'Bankrupt'),e.lastEvent)
if j then j.stopReason=e.lastEvent end
end
function w.reopen(e)return 30*w.size(e)end
function w.setConserved(...)return(d.F[3071]or d.cold(3071,function()return d,w,c,b end))(...)end
function w.repairCost(e)return m(8,D((ax[e.fmt]or ax[1])[4]*0.05))end
function w.repair(e)local a,g=b.person,w.repairCost(e)if e.cond>=10 then return false,c(false,'The equipment is fine.')end
if a.cash+m(0,e.cash)<g then return false,c(false,'You need ')..b.dollars(g)end
return d.tx(function()w.payFrom(e,g);e.cond=L(10,e.cond+2);return true end)end
function w.stepFirmWeek(...)return(d.F[3072]or d.cold(3072,function()return w,ax,c,cC,b,r,bw,O,m,gQ,L,D end))(...)end
function w.equity(e)return(e.cash or 0)+(e.stock or 0)*(e.unitCost or 0)end
function w.getOwnedOverride(h,q,hJ)for I,e in ipairs(w.firms)do
if e.cid==h and e.acqK==q and e.acqU==hJ and e.cond>0 then
return{annualSales=(e.lastSales or 0)*312,condition=e.cond}
end
end
return nil
end
function w.getNewFirmsCityDelta(h,fV)local dk,dl=0,0
for I,e in ipairs(w.firms)do
if e.cid==h and e.acqK==0 and not e.illegal and not e.conserved and e.cond>0 then
local d4=(e.lastSales or 0)*312
dk=dk+d4
dl=dl+O(d4*(fV or 5)/100)end
end
return dk,dl
end
local function e7(a5)return function()local dD,U=a5();b.err=not dD and U or nil end end
local function gc(...)return(d.F[3073]or d.cold(3073,function()return d,cZ,w,ax,c,ft,fu,b,r,bw,K,O,m,L,D,e7 end))(...)end
function w.credit(...)return(d.F[3074]or d.cold(3074,function()return d,c,b end))(...)end
local function gb(...)return(d.F[3075]or d.cold(3075,function()return w,c,b end))(...)end
local function f9(...)return(d.F[3076]or d.cold(3076,function()return d,w,c,b,m,D,e7 end))(...)end
local function ga()local aE=w.pendingEvent
if not aE then b.screen=#w.firms>0 and'business'or'place';return end
b.header(aE.title)local F=b.wrap(aE.desc,80,444,26)for z,cr in ipairs(aE.opts)do
b.btn(8,m(230,F+22)+(z-1)*84,464,74,cr[1],function()cr[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function w.grow(e)local H,aZ=ax[e.fmt]or ax[1],w.size(e)
e.unitCost,e.sellPrice,e.delivery,e.upkeep=H[7],H[8],H[10],H[11]if e.rent>0 then e.rent=H[9]end
e.workers,e.stock,e.cash,e.mgrPay=e.workers*aZ,e.stock*aZ,e.cash*aZ,D((e.mgrPay or 0)*aZ^0.6)e.lastSales,e.lastProfit,e.reserve=e.lastSales*aZ,e.lastProfit*aZ,w.start(e.fmt)
end
function w.pack()local M={}for I,e in ipairs(w.firms)do
M[#M+1]=table.concat({e.id,e.cid,e.fmt,aC(e.name),e.cash,e.stock,e.unitCost,e.sellPrice,e.rent,e.delivery,e.upkeep,e.taxPct,e.workers,e.hasManager and 1 or 0,e.conserved and 1 or 0,e.cond,e.acqK,e.acqU,e.lastSales,e.lastProfit,
e.level or 1,e.illegal and 1 or 0,e.prof or 1,e.priceMode or 2,e.supplyMode or 1,e.mgrTier or 0,aC(e.mgrName or''),e.mgrPay or 0,e.autoDiv and 1 or 0,e.reserve or w.start(e.fmt)},':')end
return w.nextId..'|'..table.concat(M,';')end
function w.unpack(Z)w.firms,w.nextId,w.pendingEvent={},1,nil
if not Z or Z==''then return end
local g_,dp=Z:match('^(%d+)|(.*)$')w.nextId=tonumber(g_)or 1
for aw in(dp or''):gmatch('[^;]+')do
local a={}for k in(aw..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=20 then
w.firms[#w.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=aD(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=aD(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=w
d.reg('business',{hasFirmIn=w.hasFirmIn,stepFirmWeek=w.stepFirmWeek,upgradeFirm=w.upgradeFirm,
scanSupplyChain=w.scanSupplyChain,getOwnedOverride=w.getOwnedOverride,getNewFirmsCityDelta=w.getNewFirmsCityDelta,week_end=function(I,j)for I,e in ipairs(w.firms)do w.stepFirmWeek(e,nil,j)end
end,extra=function()local ep={}for I,e in ipairs(w.firms)do ep[e.id]={b=e.boost,i=e.idle,r=e.rest,w=e.wear,e=e.lastEvent,d=e.deal,a=e.age}end
local aE=w.pendingEvent
return{z=1,f=ep,ek=aE and aE.kind,ef=aE and aE.firmId,sel=w.selIdx}end,setExtra=function(k)w.selIdx=k.sel or 1
for I,e in ipairs(w.firms)do
if not k.z then w.grow(e)end
local C=k.f and k.f[e.id]if C then e.boost,e.idle,e.rest,e.wear,e.lastEvent,e.deal,e.age=C.b,C.i,C.r,C.w,C.e or'',C.d,C.a end
if k.ek and e.id==k.ef then w.pendingEvent=c9(e,k.ek);w.pendingEvent.kind=k.ek end
end
end,pack=w.pack,unpack=w.unpack,deal_cards=function(ae)if#w.firms>0 then
local e=w.firms[1]ae[#ae+1]={e.name..': '..c(false,'cash ')..b.dollars(e.cash)..' ('..(e.lastProfit>=0 and'+'or'')..b.dollars(e.lastProfit)..c(false,' a week)'),
function()b.open('business',1)end}end
end,screens={business=gc,biz_mgr=gb,biz_cash=f9,biz_event=ga,},})
end
do
local b=d.V
local O,L,m,D,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=b.L,b.esc,b.unesc,b.roll
local r,_,aa,o=b.World,b.Civic,b.Know,b.Hero
local fx={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local fw={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local l={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function l.rankTitle()return(b.ru and fx or fw)[l.rank or 0]end
function l.placeBet(...)return(d.F[3077]or d.cold(3077,function()return d,c,l,b,L end))(...)end
function l.settleBet(...)return(d.F[4001]or d.cold(4001,function()return d,c,l,b,D end))(...)end
function l.openBookie(...)return(d.F[4002]or d.cold(4002,function()return d,c,l,b end))(...)end
function l.createPrivateLoan(...)return(d.F[4003]or d.cold(4003,function()return d,c,l,b end))(...)end
function l.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function l.applyContractPayment(...)return(d.F[4004]or d.cold(4004,function()return d,c,b,m,L end))(...)end
function l.resolveOverdue(...)return(d.F[4005]or d.cold(4005,function()return d,aa,c,l,b,r,O,L end))(...)end
function l.orgCitiesInCountry(bI)local ao={}for h,g in ipairs(r.Cities())do
if not g.ghost and g.country==bI and g.class>=2 then ao[#ao+1]=h end
end
if#ao==0 then
for h,g in ipairs(r.Cities())do if not g.ghost and g.country==bI then ao[#ao+1]=h end end
end
return ao
end
function l.joinOrganization(h)if l.rank>0 then return false end
return d.tx(function()l.rank=1;l.orgCid=h;l.endorsements=0
return true
end)end
l.NEED={2,5,9}function l.canPromote()local aj=l.NEED[l.rank]if not aj then return false,c(false,'No higher rank.')end
if l.endorsements<aj then return false,c(false,'Missions needed: ')..aj..c(false,', done ')..l.endorsements end
return true
end
function l.promoteRank(...)return(d.F[4006]or d.cold(4006,function()return d,c,l,b,r,O end))(...)end
function l.runUnionVote(hO,hN)if l.rank<4 then return false end
return d.tx(function()if hO>=hN then
return true,'kept'else
l.orgTreasury=0
l.rank=3
return true,'transferred'end
end)end
function l.removeDeadNpc(dB)
l.deadNpcs[dB]=true;if b.Owner then b.Owner.bury(dB)end
for z=#aa.contacts,1,-1 do
if aa.contacts[z].name==dB then table.remove(aa.contacts,z)end
end
end
function l.startMission(h)if l.mission and l.mission.stage~='done'then return false end
l.lastMissionDay=b.elapsed or 0
local a1=_.mayor({originId=h*19+3})if l.deadNpcs[a1]then a1=a1..' II'end
return d.tx(function()l.mission={id=(b.txSeq or 0)+1,cid=h,targetNpc=a1,reward=55+l.rank*15,stage='conflict',outcome='',
}return true,l.mission
end)end
function l.resolveMission(...)return(d.F[4007]or d.cold(4007,function()return d,o,c,l,b,r,K,O,m,aI end))(...)end
local function hw(a,j)
for I,G in ipairs(l.bets)do
if G.status=='open'and(b.elapsed or 0)>=G.matchDay then l.settleBet(G)end
end
l.betNet4w=O((l.betNet4w or 0)*0.75)for I,g in ipairs(l.contracts)do
if g.status=='active'then
l.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+b.rollHero(10)local ah=L(g.partyCash,12,g.principal+g.interestAcc)if ah>0 and b.rollHero(100)<=75 then
l.applyContractPayment(g,ah)if j then j.earned=(j.earned or 0)+ah end
end
elseif(b.elapsed or 0)>=g.dueDay then
local bk=L(g.principal+g.interestAcc,m(10,O((g.principal+g.interestAcc)*0.25)))g.dueDay=(b.elapsed or 0)+7
if a.cash>=bk then l.applyContractPayment(g,bk)else
g.late=(g.late or 0)+1
a.stress=K((a.stress or 0)+10,0,100)local aO
if g.late>=3 and b.rollHero(100)<=60 then
a.health=m(5,a.health-18);g.interestAcc=g.interestAcc+6
aO=c(false,'The lenders came in person: you were beaten and $6 was added.')else
aO=c(false,'Private debt is overdue: $')..bk..c(false,' due, no money.')
end
b.log(c(false,'Debt'),aO)if j then j.stopReason=aO end
end
end
end
end
for q=#l.contracts,1,-1 do if l.contracts[q].status~='active'then table.remove(l.contracts,q)end end
if l.rank>=2 and a.alive then
local b_=l.rank==2 and 12 or l.rank==3 and 30 or 70
a.cash=a.cash+b_;l.orgTreasury=l.orgTreasury+b_
if j then j.earned=(j.earned or 0)+b_ end
local bf=O((b.elapsed or 0)/7)if l.rank==4 and bf-(l.lastVoteWeek or 0)>=(d.cfg.mafiaTermWeeks or 13)then
l.lastVoteWeek=bf
local f=r.Cities()[l.orgCid]
local E=m(2,#l.orgCitiesInCountry(f and f.country or 1))local cS=0
for I=1,E do if b.rollHero(100)<=52+L(20,l.endorsements)then cS=cS+1 end end
local I,bt=l.runUnionVote(cS,E-cS)local aO=bt=='kept'and c(false,'The union confirmed you as country boss.')or c(false,'The union chose another boss. The treasury went to the successor.')
b.log(c(false,'Union'),aO)if j then j.stopReason=aO end
end
end
end
local function gk(...)return(d.F[4008]or d.cold(4008,function()return d,aa,c,l,b,r,m,L end))(...)end
function l.pack()local c8,ci,dh={},{},{}for I,G in ipairs(l.bets)do
c8[#c8+1]=table.concat({G.id,G.cid,G.stake,G.odds10,G.matchDay,G.status},':')end
for I,g in ipairs(l.contracts)do
ci[#ci+1]=table.concat({g.id,g.role,aC(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for q in pairs(l.deadNpcs)do dh[#dh+1]=aC(q)end
local U=l.mission
local dz=U and table.concat({U.id,U.cid,aC(U.targetNpc),U.reward,U.stage,aC(U.outcome or'')},':')or''return table.concat({l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil
},':')..'|'..table.concat(c8,',')..'|'..table.concat(ci,',')..'|'..table.concat(dh,',')..'|'..dz
end
function l.unpack(Z)l.bets,l.contracts,l.deadNpcs,l.mission={},{},{},nil
l.bookie,l.lastVoteWeek,l.lastMissionDay,l.lastEveningDay,l.lastBetMsg,l.betSeq=nil,0,-99,-1,nil,0
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=1,0,0,0,0,0,0
if not Z or Z==''then return end
local eA,fL,ch,f7,dy=Z:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if eA then
local C={}for k in(eA..':'):gmatch('([^:]*):')do C[#C+1]=tonumber(k)or 0 end
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=C[1],C[2],C[3],C[4],C[5],C[6],C[7]end
for aw in(fL or''):gmatch('[^,]+')do
local S,h,ar,g2,gR,hA=aw:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if S then l.bets[#l.bets+1]={id=tonumber(S),cid=tonumber(h),stake=tonumber(ar),odds10=tonumber(g2),matchDay=tonumber(gR),status=hA}end
end
for aw in(ch or''):gmatch('[^,]+')do
local a={};for k in(aw..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=10 then
l.contracts[#l.contracts+1]={id=tonumber(a[1]),role=a[2],party=aD(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aw in(f7 or''):gmatch('[^,]+')do l.deadNpcs[aD(aw)]=true end
if dy and dy~=''then
local a={};for k in(dy..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=6 then
l.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=aD(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=aD(a[6])}
end
end
end
b.Under=l
d.reg('underworld',{placeBet=l.placeBet,settleBet=l.settleBet,createPrivateLoan=l.createPrivateLoan,accrueContractWeek=l.accrueContractWeek,applyContractPayment=l.applyContractPayment,promoteRank=l.promoteRank,
runUnionVote=l.runUnionVote,startMission=l.startMission,resolveMission=l.resolveMission,morning=function(a,j)if l.mission and l.mission.stage~='done'and j then
j.stopReason=c(false,'Dangerous mission requires your decision!')
end
end,week_end=hw,extra=function()local eC={}for I,g in ipairs(l.contracts)do eC[g.id]=g.late end
return{b=l.bookie,v=l.lastVoteWeek,m=l.lastMissionDay,e=l.lastEveningDay,s=l.betSeq,late=eC}end,setExtra=function(k)
l.bookie,l.lastVoteWeek,l.lastMissionDay=k.b,k.v or 0,k.m or-99
l.lastEveningDay,l.betSeq=k.e or-1,k.s or 0
for I,g in ipairs(l.contracts)do g.late=k.late and k.late[g.id]or 0 end
end,pack=l.pack,unpack=l.unpack,deal_cards=function(ae)
for I,g in ipairs(l.contracts)do
if g.status=='active'then
ae[#ae+1]={c(false,'Contract #')..g.id..': $'..(g.principal+g.interestAcc),function()b.open('underworld',2)end}break
end
end
if l.mission and l.mission.stage~='done'then
ae[#ae+1]={c(false,'URGENT: Dangerous mission'),function()b.open('underworld',3)end}
end
end,screens={underworld=gk},})
end

end