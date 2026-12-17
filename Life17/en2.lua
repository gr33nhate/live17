return function()
local d=L17
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ca=a.L,a.Ltbl
local r,aa,ab=a.World,a.Civic,a.Know
local cC={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cB={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local c1={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local c0={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local c4={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fJ={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local U={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function U.friendTier(bG)bG=bG or 10
if bG>=80 then return c(false,'Close friend')
elseif bG>=55 then return c(false,'Friend')elseif bG>=30 then return c(false,'Buddy')elseif bG>=12 then return c(false,'Acquaintance')else return c(false,'Stranger')end
end
function U.findTrust(h,aF)for J,g in ipairs(ab.contacts)do
if g.cid==h and g.name==aF then return g.trust or 15 end
end
return 10
end
function U.bond(a2,F)local g=ab.addContact(a2.name,a2.role,a2.cid,0)local b1=a2.cid..':'..a2.name
local ex=U.talkDay[b1]~=(a.elapsed or 0)local eP=g.trust or 14
if ex then
U.talkDay[b1]=a.elapsed or 0
g.trust=L(eP+(a.Story and a.Story.trustGain(a.person,F)or F),0,100)end
if eP<55 and g.trust>=55 then
a.log(c(false,'Friends'),c(false,'A new friend: ')..a2.name..'.')end
return g,ex
end
function U.townPeople(h)
local f=r.Cities()[h]if not f or f.ghost then return{}end
local n,v=a.Hero,a.Jobs
local dh=a.Under and a.Under.deadNpcs or{}local ap={}for aZ=1,5 do
local bE,bn,bz,fh=h*61+aZ*17,nil,nil,nil
for J=0,4 do
bz=(bE%2==0)local a6=bz and ca(cB,c0,(bE%#cB)+1)
or ca(cC,c1,(bE%#cC)+1)local e8=aa.mayor({originId=h*13+aZ*7}):match('%S+$')or''bn=a6..' '..e8
if bz then
local eM;for J,g in ipairs(ab.contacts)do if g.name==bn then eM=true end end
if not eM and not dh[bn]then bn=a6..' '..a.Family.surname(e8,true)end
end
if not dh[bn]then break end
if a.Owner and a.Owner.gone(bn)>0 then fh=true;break end
bE=bE+1009
end
if not fh and not dh[bn]then
local an=20+(bE*3)%42
local b3,b4,aL
if aZ<=2 and v and v.current and v.current.cid==h then
aL=v.current.craftId or 3
b3=c(false,'Coworker')b4=(aZ==1 and c(false,'Colleague · ')or c(false,'Senior · '))..n.craftName(aL)elseif aZ==1 then
aL=1
b3=c(false,'Workshop')b4=n.craftName(aL)
elseif aZ==2 then
aL=(f.now>0 and v and v.craftForCityPlant and v.craftForCityPlant(f))or 4
b3=c(false,'Factory gate')b4=n.craftName(aL)elseif aZ==3 or aZ==4 then
aL=aZ==3 and 9 or((h+aZ)%8+1)b3=c(false,'At cafe')
b4=aZ==3 and c(false,'Cafe host')or(c(false,'Local · ')..n.craftName(aL))else
aL=12
b3=c(false,'Neighbor')b4=(f.services and f.services[3]and f.services[3].open>0)and c(false,'Clinic medic')or c(false,'Old-timer')
end
local hT=ca(c4,fJ,(bE%#c4)+1)local bG=U.findTrust(h,bn)ap[#ap+1]={slot=aZ,cid=h,name=bn,age=an,place=b3,role=b4,craftId=aL,trait=hT,tr=(bE%#c4)+1,trust=bG,fem=bz,
}end
end
return ap
end
function U.tryTriggerFriendRequest(j,cN)if U.pendingReq then return true end
if a.jailed and a.jailed()then return false end
local bO=a.elapsed or 0
if not cN and(bO-(U.lastReqDay or-40))<28 then return false end
local ej=r.S(a.hero)local cg={}for dv,g in ipairs(ab.contacts)do
local gV=U.friendReqDay[g.name]or-99
if(g.trust or 0)>=32 and g.cid==ej and(cN or(bO-gV)>=56)then
cg[#cg+1]={idx=dv,c=g}end
end
if#cg==0 then return false end
if not cN and a.rollHero(100)>22 then return false end
local bt=cg[a.rollHero(#cg)]local g=bt.c
local b=a.person
local gP=a.Politics and a.Politics.mayorCid==ej
local cP=a.Jobs and a.Jobs.current~=nil
local ba={1,2,3,4}if cP then ba[#ba+1]=5 end
if gP or(b and b.hasRec)then ba[#ba+1]=6 end
local be=ba[a.rollHero(#ba)]if be==U.lastReqTpl and#ba>1 then
be=ba[1]==be and ba[2]or ba[1]end
U.lastReqTpl=be
U.lastReqDay=bO
U.friendReqDay[g.name]=bO
local f9=(cP and m(6,E(a.Jobs.current.weeklyPay/5)))or 10
local bj=be==1 and(24+a.rollHero(5)*6)or be==2 and 30
or be==3 and 10
or be==4 and 8
or be==5 and f9
or 16
U.pendingReq={idx=bt.idx,name=g.name,role=g.role,cid=g.cid,
tpl=be,amt=bj,}if not cN and a.Habit and a.Habit.settleFriend()then return false end
if j then
j.stopReason=c(false,'Friend ('..g.name..') asks for help!')end
a.screen='friend_req'return true
end
local d_={{false,'money for a doctor'},{false,'a deposit for a room'},{false,'repairs'},{false,'moving house'},{false,'covering a shift'}}U.ASKS=d_
local function em(...)return(d.F[3009]or d.cold(3009,function()return d_,d,ab,c,U,a,L,m,E end))(...)end
function U.settle(z)return em(z)end
a.Social=U
d.reg('social',{townPeople=U.townPeople,tryTriggerFriendRequest=U.tryTriggerFriendRequest,day_step=function(b,j)
for z=#U.owedReturns,1,-1 do
local a8=U.owedReturns[z]if(a.elapsed or 0)>=a8.dueDay then
b.cash=b.cash+a8.amt
if a8.fullAmt and a8.amt<a8.fullAmt then
a.log(c(false,'Friends'),c(false,a8.name..' could only repay $'..a8.amt..' of $'..a8.fullAmt..'.'))
else
a.log(c(false,'Friends'),c(false,a8.name..' repaid $'..a8.amt..'!'))end
table.remove(U.owedReturns,z)end
end
end,week_end=function(b,j)local aQ=a.elapsed or 0
for J,g in ipairs(ab.contacts)do
local gU=U.talkDay[g.cid..':'..g.name]or-99
if(g.trust or 0)>15 and aQ-gU>14 then g.trust=g.trust-1 end
end
for p,I in pairs(U.talkDay)do if aQ-I>60 then U.talkDay[p]=nil end end
U.tryTriggerFriendRequest(j)end,extra=function()return{ow=U.owedReturns,pr=U.pendingReq,ld=U.lastReqDay,lt=U.lastReqTpl,fd=U.friendReqDay,hd=U.helpedDay,td=U.talkDay}
end,setExtra=function(k)U.owedReturns,U.pendingReq=k.ow or{},k.pr
U.lastReqDay,U.lastReqTpl=k.ld or-40,k.lt or 0
U.friendReqDay,U.helpedDay,U.talkDay=k.fd or{},k.hd or{},k.td or{}U.selectedNpc,U.lastLine=nil,nil
end,screens={friend_req=em},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ca,aC,aD=a.L,a.Ltbl,a.esc,a.unesc
local r=a.World
local cC={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local c1={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local cB={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local c0={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local fy={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fx={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local fH={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local fG={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local fw={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fv={'Healthy','Mild illness','Severe illness','Critical condition'}
local n={}function n.statNames()return a.ru and fH or fG end
function n.illName(gZ)return ca(fw,fv,(gZ or 0)+1)end
function n.rollName(b)local a6=b.sex==1 and(a.ru and cC or c1)or(a.ru and cB or c0)local S=a.ru and fy or fx
local p=a.rollHero(#S)b.name=a6[a.rollHero(#a6)]..' '..S[p]..(a.ru and b.sex==2 and(p==3 or p==4 or p>=7)and'а'or'')end
n.POINTS,n.TOP=24,7
function n.reroll()a.hr=1+((a.hr or 19)+O(a.now())%99991+a.seq*17+a.start*103)%100001
local b={sex=a.rollHero(2),
age=17+M(a.rollHero(40),a.rollHero(40)),stats={2,2,2,2,2,2},custom=false,}n.rollName(b)for J=1,n.POINTS-12 do
local p=a.rollHero(6)while b.stats[p]>=n.TOP do p=p%6+1 end
b.stats[p]=b.stats[p]+1
end
b.look=a.Face and a.Face.random(b.sex)or nil
a.candidate=b
return b
end
function n.freePoints(b)local N=b.stats
return n.POINTS-(N[1]+N[2]+N[3]+N[4]+N[5]+N[6])end
function n.birthYear(b)return a.base-b.age-(((b.m or 7)>7 or((b.m or 7)==7 and(b.day or 1)>1))and 1 or 0)end
function n.age(b)if not b then return 22 end
local cf=b.birthY or n.birthYear(b)
local ek=a.current()return a.year-cf-((ek<(b.m or 7)or(ek==(b.m or 7)and a.day<(b.day or 1)))and 1 or 0)end
function n.spawn(aJ)local bi=r.Cities()local bo={}for Q,f in ipairs(bi)do
if not f.ghost and f.pop>0 and(not f.roadNet or f.roadNet==r.mainNet)then bo[#bo+1]=Q end
end
local b=aJ or a.person or n.reroll()b.stats=b.stats or{4,4,4,4,4,4}b.m=b.m or a.rollHero(12)b.day=b.day or a.rollHero(28)b.birthY=n.birthYear(b)local bA=bo[a.rollHero(#bo)]for J=1,12 do
local fe=bo[a.rollHero(#bo)]if(bi[fe].founded or 1500)<=b.birthY then bA=fe;break end
end
b.home=bA
local bw=a.rollHero(3)==1 and bo[a.rollHero(#bo)]or bA
local bW=d.mods.story
if bW and bW.pickTown then
local cZ,g4=bW.pickTown(bo)if cZ then bw=cZ;if g4 then bA=cZ;b.home=cZ end end
end
b.startCid=bw
b.start=bi[bw].cells[1]a.hero,a.sel,a.center=b.start,b.start,b.start
local cn=bi[bA]local eu=a.rollHero(100)b.familyTier=eu<=20 and 3 or eu<=68 and 2 or 1
local gL=cn.services and cn.services[1]and cn.services[1].open>0
b.edu=1
if gL and(b.familyTier>=2 or a.rollHero(100)<=55)then
b.edu=2
if b.age>=21 and b.familyTier==3 and cn.services[2]and cn.services[2].open>0 and b.stats[4]>=6 then
b.edu=4
elseif b.age>=20 and b.stats[3]>=6 and a.rollHero(2)==1 then
b.edu=3
end
end
b.cash=b.familyTier==3 and(85+a.rollHero(60))or b.familyTier==2 and(28+a.rollHero(30))or(8+a.rollHero(14))b.chronic=a.rollHero(4)==1 and 1 or 0
b.housing=bw==bA and'relatives'or'none'b.homeCid=bw==bA and bA or 0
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
b.weeksExp,b.hasRec,b.rentDebt,b.traits=0,false,0,{}
a.person=b
a.logbook={}if a.log then
a.log('',c(false,b.name..' begins adult life in '..r.title(bi[bw])..'.'))end
if a.Know then a.Know.onArrive(bw)end
if a.Store then a.Store.swapActiveTown(bw)end
if bW and bW.begin then bW.begin(b,bw)end
if a.Family then a.Family.begin(b)end
return b
end
local fn={[0]=0,8,18,40,65}local fo={[0]=0.0,0.4,0.8,1.6,2.6}function n.maxVolume(b)local J,ec=0,0
if d.mods.transit and d.mods.transit.cargoBonus then J,ec=d.mods.transit.cargoBonus()end
return d.cfg.baseBagLiters+(fn[b.bagType or 0]or 0)+(ec or 0)end
function n.trait(b,aF)return b and b.traits and b.traits[aF]end
function n.maxWeight(b)local db=(n.trait(b,'lame')and-4 or 0)+(a.Odds and a.Odds.has('pack')and 10 or 0)if d.mods.transit and d.mods.transit.cargoBonus then db=db+(d.mods.transit.cargoBonus()or 0)end
return d.cfg.baseCarryKg+d.cfg.strCarryMult*(b.stats and b.stats[1]or 5)+(db or 0)end
function n.curWeight(b)local bI=fo[b.bagType or 0]+(b.rations or 0)*0.5+(b.meds or 0)*0.1+(b.tent and 2.8 or 0)if d.mods.items_housing and d.mods.items_housing.bagWeight then
bI=bI+d.mods.items_housing.bagWeight()end
return E(bI*10)/10
end
function n.curVolume(b)local bI=(b.rations or 0)*0.7+(b.meds or 0)*0.2+(b.tent and 6.0 or 0)if d.mods.items_housing and d.mods.items_housing.bagVolume then
bI=bI+d.mods.items_housing.bagVolume()
end
return E(bI*10)/10
end
function n.stepEnergy(...)return(d.F[3010]or d.cold(3010,function()return d,n,a,L,m end))(...)end
function n.healthCap(b)local an=n.age(b)local dc=100-m(0,an-50)-m(0,an-70)
if n.trait(b,'lungs')then dc=dc-10 end
return L(dc,25,100)end
function n.heal(b,F)if b.health<n.healthCap(b)then b.health=M(n.healthCap(b),b.health+F)end
end
function n.illnessRisk(b,bc)local u,dZ=2,{}local function aA(F,ht,gA)u=u+F;dZ[#dZ+1]=c(ht,gA)end
local f=r.city(a.hero)local V=a.current()if V==12 or V<=2 then
if a.Items and a.Items.hasItem(17)then u=u+0 else aA(2,'зима без тёплой одежды','winter without a coat')end
end
if f and f.d and f.d.clean<=3 then aA(3,'грязный город','dirty town')end
if b.satiety<30 then aA(6,'недоедание','hunger')end
if b.energy<20 then aA(4,'усталость','exhaustion')end
if(b.stress or 0)>70 then aA(3,'нервы','stress')end
if n.age(b)>55 then aA(2,'возраст','age')end
if n.trait(b,'lungs')then aA(4,'слабые лёгкие','weak lungs')end
if bc=='open'then aA(a.heat(a.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if a.Events and a.Events.illnessRisk then
local T=a.Events.illnessRisk(r.S(a.hero))if T>0 then aA(T,'эпидемия','epidemic')end
end
if a.Odds and a.Odds.has('hard')then u=E(u/2)end
return u,dZ
end
function n.sleepNight(b,bc,h4)local bb=bc=='home'and d.cfg.sleepHome
or bc=='dorm'and d.cfg.sleepDorm
or(bc=='tent'or bc=='ride')and d.cfg.sleepTent
or d.cfg.sleepOpen
if a.Odds then bb=bb+(a.Odds.has('wind')and 8 or 0);if a.Odds.has('nine')and b.illness==0 then n.heal(b,1)end end
local b5=bc~='open'
if a.heat(a.hero)<=0 and not b5 then
bb=O(bb*0.5);b.health=m(0,b.health-6)end
if b.satiety<25 then bb=O(bb*0.65);b.health=m(0,b.health-3)end
b.energy=L(b.energy+bb,0,100)b.stress=m(0,E((b.stress or 0)*(bc=='home'and 0.86 or b5 and 0.9 or 0.97)-0.4))
if b.satiety==0 then b.health=m(0,b.health-5)end
if b.illness==0 then
if b5 and b.satiety>=35 then n.heal(b,1)end
if a.rollHero(1000)<=n.illnessRisk(b,bc)then
b.illness=1
a.log(c(false,'Health'),c(false,'You caught a chill and feel weak.'))
end
elseif b.illness==1 then
local f7=bc=='home'and 40 or b5 and 25 or 5
local u=a.rollHero(100)if u<=f7 then b.illness=0
elseif u>(b5 and(b.satiety<30 and 92 or 98)or 80)then b.illness=2 end
elseif b.meds>0 then
b.meds=b.meds-1;b.illness=b.illness-1
elseif b5 and b.satiety>=35 and a.rollHero(100)<=12 then
b.illness=b.illness-1
else
b.health=m(0,b.health-(b.illness==3 and 10 or 4))end
b.happy=L(E((b.happy or 70)*0.85+(b.mood or 60)*0.15),0,100)local V=(b.mood or 60)-((b.stress or 0)>60 and 1 or 0)b.mood=L(V>60 and V-m(1,O((V-60)*0.1))or V<50 and V+1 or V,0,100)
if b.health<=0 then b.alive=false;b.deathCause=b.deathCause or(b.satiety==0 and'hunger'or b.illness>0 and'illness'or'exhaustion')end
end
function n.birthday(b)b.age=n.age(b)if b.stats and a.Odds then a.Odds.birthday(b)end
b.health=M(b.health,n.healthCap(b))
end
function n.migrateFrom11(...)return(d.F[3011]or d.cold(3011,function()return n,a,L end))(...)end
function n.bioLines(b)local bi,fq=r.Cities(),r.Countries()local du=bi[b.home or 1]or bi[1]local aq=bi[b.startCid or 1]or du
local gy=({c(false,'Basic literacy (left school early)'),
c(false,'Secondary school certificate'),c(false,'Trade school graduate'),c(false,'University degree'),})[b.edu or 1]local gC=({c(false,'The family was poor; day labor began early.'),
c(false,'A modest working family without debts or luxuries.'),c(false,'A well-off family able to fund a solid start.'),})[b.familyTier or 2]local g3=b.startCid~=b.home
and c(false,'Moved before starting out to ')..r.title(aq)..'.'or b.outcast and c(false,'The family lives here too, but the door is shut.')or b.noKin and c(false,'No family is left here.')
or c(false,'The family lives here too.')local fY=(b.chronic or 0)>0
and c(false,'Trait: dust in barns and workshops triggers coughing fits.')or c(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',b.day or 1,b.m or 7,b.birthY or 1910,r.title(du),r.title(fq[du.country])),gC,c(false,'Education: ')..gy,g3,fY,}end
local cz={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fp={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function n.craftName(h)return(a.ru and cz or fp)[h or 3]or cz[3]end
function n.brainy(g)return g~=nil and(g>=11 and g<=16 or g==22)end
function n.craftCount()return#cz end
function n.craftLevel(b,h)return(b and b.crafts and b.crafts[h])or 0 end
function n.craftWageBonusPct(b,h)local aP=n.craftLevel(b,h)local bB=n.brainy(h)and 0.40 or 0.25
return O(aP*bB)
end
function n.craftRankTitle(aP)if aP>=90 then return c(false,'Grandmaster')elseif aP>=70 then return c(false,'Senior Master')elseif aP>=45 then return c(false,'Master')elseif aP>=20 then return c(false,'Journeyman')else return c(false,'Apprentice')end
end
function n.gainCraft(b,h,bC)if not b or not h or h<1 or h>#cz then return 0 end
b.crafts=b.crafts or{}local cK=b.crafts[h]or 0
bC=bC or 1;if bC>0 and a.Odds and a.Odds.has('learn')then bC=bC+O(bC/2)+(bC%2==1 and(a.elapsed or 0)%2 or 0)end
local cr=L(cK+bC,0,100)
b.crafts[h]=cr
b.skills.work=m(b.skills.work or 5,cr)return cr
end
function n.pack()local b=a.person
if not b then return''end
local N=b.stats or{5,5,5,5,5,5}for J,p in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do b[p]=E(b[p]or 0)end
local a5={}for p,A in pairs(b.crafts or{})do if A>0 then a5[#a5+1]=p..':'..A end end
table.sort(a5)return table.concat({aC(b.name or''),b.sex or 1,b.age or 22,b.m or 7,b.day or 1,b.birthY or 1910,N[1],N[2],N[3],N[4],N[5],N[6],b.home or 1,b.startCid or 1,b.start or 1,b.familyTier or 2,b.edu or 1,
b.cash or 0,b.chronic or 0,aC(b.housing or'none'),b.homeCid or 0,b.health or 90,b.energy or 90,b.satiety or 80,b.mood or 70,b.stress or 0,b.happy or 70,b.illness or 0,b.rations or 0,b.meds or 0,b.bagType or 1,b.tent and 1 or 0,b.alive and 1 or 0,aC(table.concat(a5,';'))},',')
end
function n.unpack(_)if not _ or _==''then n.spawn();return end
local f={}for ax in(_..','):gmatch('([^,]*),')do f[#f+1]=ax end
if#f<30 then n.spawn();return end
local ei={}if f[34]and f[34]~=''then
for hi in aD(f[34]):gmatch('[^;]+')do
local p,A=hi:match('^(%d+):(%d+)$')if p then ei[tonumber(p)]=tonumber(A)end
end
end
a.person={name=aD(f[1]),sex=tonumber(f[2])or 1,age=tonumber(f[3])or 22,m=tonumber(f[4])or 7,day=tonumber(f[5])or 1,birthY=tonumber(f[6])or 1910,stats={tonumber(f[7]),tonumber(f[8]),tonumber(f[9]),tonumber(f[10]),tonumber(f[11]),tonumber(f[12])},
home=tonumber(f[13])or 1,startCid=tonumber(f[14])or 1,start=tonumber(f[15])or 1,familyTier=tonumber(f[16])or 2,edu=tonumber(f[17])or 1,cash=tonumber(f[18])or 0,chronic=tonumber(f[19])or 0,housing=aD(f[20]),homeCid=tonumber(f[21])or 0,health=tonumber(f[22])or 90,energy=tonumber(f[23])or 90,satiety=tonumber(f[24])or 80,
mood=tonumber(f[25])or 70,stress=tonumber(f[26])or 0,happy=tonumber(f[27])or 70,illness=tonumber(f[28])or 0,rations=tonumber(f[29])or 0,meds=tonumber(f[30])or 0,bagType=tonumber(f[31])or 1,tent=tonumber(f[32])==1,alive=tonumber(f[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=ei,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local d0={}for p in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do d0[p]=true end
function n.extra()local H={}for p,A in pairs(a.person or{})do if not d0[p]and type(p)=='string'then H[p]=A end end
return H
end
function n.setExtra(f)if not a.person then return end
for p,A in pairs(f)do a.person[p]=A end
a.person.traits=a.person.traits or{}
end
a.Hero=n
d.reg('hero_health',n)
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aI=a.L,a.roll
local n=a.Hero
local ad={}a.Face=ad
ad.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},13},{{false,'Proportions'},7},{{false,'Mark'},6},}local az,ap=1,nil
local ao=true
local bv,bl=math.sin,math.cos
local function K(b,bs)
local F,H=#b/2,{}local function cF(z)if bs then z=m(1,M(F,z))else z=(z-1)%F+1 end;return b[z*2-1],b[z*2]end
local p=F>18 and 2 or F>12 and 3 or 4
for z=1,bs and F-1 or F do
local c6,c7=cF(z-1);local ce,cf=cF(z);local df,dg=cF(z+1);local eo,ep=cF(z+2)for t=0,p-1 do
local f=t/p;local fa,fb=f*f,f*f*f
H[#H+1]=0.5*(2*ce+(df-c6)*f+(2*c6-5*ce+4*df-eo)*fa+(3*ce-c6-3*df+eo)*fb)H[#H+1]=0.5*(2*cf+(dg-c7)*f+(2*c7-5*cf+4*dg-ep)*fa+(3*cf-c7-3*dg+ep)*fb)end
end
if bs then H[#H+1],H[#H+2]=b[F*2-1],b[F*2]else H[#H+1],H[#H+2]=H[1],H[2]end
return H
end
local function eS(f)if#f>=4 then ap[#ap+1]=f end end
local function Z(t,al)for p=0,al or 1 do
local f={}for z=1,M(#t,120),2 do f[z]=E(t[z]*az)+(p==1 and 1 or p==3 and-1 or 0);f[z+1]=E(t[z+1]*az)+(p==2 and 1 or 0)end
eS(f)end
end
local function at(ac,al)for J,b in ipairs(ac)do Z(b,al)end end
local function bD(t,cm,cL,b8)local cI,cV=bl(b8 or 0),bv(b8 or 0)local b,bh,bU={},1e9,-1e9
for z=1,#t,2 do local k,B=t[z]*az,t[z+1]*az;b[z],b[z+1]=k*cI+B*cV,B*cI-k*cV;bh,bU=M(bh,b[z+1]),m(bU,b[z+1])end
local bs={}local function H(g)if#g.p>(ao and 2 or 4)or#g.p==4 and math.abs(g.p[3]-g.p[1])>2 then eS(g.p)end end
local function aA(g,k,B)if b8 then k,B=E(k*cI-B*cV),E(k*cV+B*cI)end;g.p[#g.p+1]=k;g.p[#g.p+1]=B end
for B=O(bh),O(bU),cm do
local A,aU=B+0.5,{}for z=1,#b-3,2 do local G,I=b[z+1],b[z+3];if(G<=A)~=(I<=A)then aU[#aU+1]=b[z]+(A-G)/(I-G)*(b[z+2]-b[z])end end
table.sort(aU)local cx={}for z=1,#aU-1,2 do
local D,G=E(aU[z]),E(aU[z+1])-1
if cL then
local y={}for J,g in ipairs(cL)do for T=1,#g-3,2 do local V,F=g[T+1]*az,g[T+3]*az;if(V<=A)~=(F<=A)then y[#y+1]=E((g[T]+(A/az-g[T+1])/(g[T+3]-g[T+1])*(g[T+2]-g[T]))*az)end end end
table.sort(y)for J,k in ipairs(y)do if k>D and k<G then cx[#cx+1]={D,k-1};D=k+1 end end
end
if G>=D then cx[#cx+1]={D,G}end
end
local aQ={}for J,N in ipairs(cx)do
local g
for p,ag in ipairs(bs)do if ag.a<=N[2]and ag.b>=N[1]then g=table.remove(bs,p);break end end
if g and#g.p>108 then local F=#g.p;local f={p={g.p[F-1],g.p[F]},a=g.a,b=g.b,x=g.x};H(g);g=f end
if not g then g={p={},x=N[1]};aA(g,N[1],B)else
local f=L(g.x,m(g.a,N[1]),M(g.b,N[2]))if cm==1 then if f~=g.x then aA(g,f,B-1)end;aA(g,f,B);g.x=f end
end
local T,e=N[1],N[2];if(g.x-T)>(e-g.x)then T,e=e,T end
if cm>1 or T~=g.x then aA(g,T,B)end;aA(g,e,B)g.a,g.b,g.x=N[1],N[2],e;aQ[#aQ+1]=g
end
for J,ag in ipairs(bs)do H(ag)end
bs=aQ
end
for J,ag in ipairs(bs)do H(ag)end
end
local function am(t,cL)bD(t,1,cL)end
local function b_(t,b8,cm)if ao then bD(t,cm or 3,nil,b8 or 0.8)end end
local function aR(t,gG)local bh,bU=1e9,-1e9
for z=2,#t,2 do bh,bU=M(bh,t[z]),m(bU,t[z])end
bh=m(bh,gG or bh)for B=O(bh*az),O(bU*az),3 do
local A,aU=(B+1.5)/az,{}for z=1,#t-3,2 do local D,G,g,I=t[z],t[z+1],t[z+2],t[z+3];if(G<=A)~=(I<=A)then aU[#aU+1]=D+(A-G)/(I-G)*(g-D)end end
table.sort(aU)for z=1,#aU-1,2 do local D,G=E(aU[z]*az),E(aU[z+1]*az);if G>D then ap[#ap+1]={D,B,G-D,w=3}end end
end
end
local function au(k,B,W,y)ap[#ap+1]={E(k*az),E(B*az),m(1,E(W*az)),w=m(1,E(y*az))}end
local function g1(y)local H,F={},#y;for z=1,F,2 do H[#H+1]=50+y[z];H[#H+1]=y[z+1]end;for z=F-1,1,-2 do if y[z]>0 then H[#H+1]=50-y[z];H[#H+1]=y[z+1]end end;return H end
local function ey(b)local ag={};for z=1,#b,2 do ag[z],ag[z+1]=100-b[z],b[z+1]end;return ag end
local function aW(k,B,u,F,hu)local b={};F=F or 12;for p=0,F do local D=p/F*6.2832;b[#b+1]=k+bl(D)*u;b[#b+1]=B+bv(D)*(hu or u)end;return b end
local function by(k,B,u)am(aW(k,B,u,8))end
local fF={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cE={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local d4={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cE,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cE,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cE,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cE,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function ad.parse(N)local f={}for F in tostring(N or''):gmatch('%d+')do f[#f+1]=tonumber(F)end
for p,b in ipairs(ad.PARTS)do f[p]=m(1,M(b[2],f[p]or 1))end
return f
end
local d2={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local c2={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function ad.random(hy,N,aK)local function u(p,F)return N and aI(N,990+p,F)or a.rollHero(F)end
local e=hy==2
local function aT(p,f)return f[u(p,#f)]end
local as=e and aT(1,{6,7,8,9,10,14,15,16,7,14})or aT(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local f_=d2[aK]and u(13,4)>1 and d2[aK]or e and aT(10,{1,4,3,6,4})or aT(10,{1,2,3,5,6,2})local hP=c2[aK]and u(14,5)<=(aK==24 and 4 or 2)and not(e and c2[aK]==4)and c2[aK]or u(11,3)==1 and(e and aT(12,{2,9,6,3,9})or aT(12,{2,3,4,5,2,12}))or 1
return table.concat({e and aT(2,{1,2,4,5,7,8})or u(2,8),as,u(3,3),e and aT(4,{1,2,4,4,6,5})or aT(4,{1,2,3,5,6,1}),e and aT(5,{2,5,1,4,2})or u(5,6),e and aT(6,{1,2,5,1,4})or u(6,6),e and aT(7,{1,2,3,3,4,6})or aT(7,{1,2,4,5,1,6}),e and 1 or u(8,2)==1 and 1 or u(9,9),f_,hP,u(15,7),u(16,2)==1 and 1 or u(17,6)},'.')
end
local function cQ(N)local F=7;for z=1,#(N or'')do F=(F*31+N:byte(z))%99991 end;return F end
function ad.of(b)if not b.look then b.look=ad.random(b.sex,cQ(b.name))end
local f=b.traits
if f and(f.eye or f.blind)then local t=ad.parse(b.look);t[10]=f.blind and 13 or 8;return table.concat(t,'.')end
return b.look
end
local d3={}for F in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do d3[F]=true end
function ad.full(aF,h)
if aF:find(' ')then return aF end
local cA=a.Family
if cA and cA.p and cA.p.n:match('^%S+')==aF then return cA.p.n end
if a.Social and h then for J,t in ipairs(a.Social.townPeople(h))do if t.name:match('^%S+')==aF then return t.name,t end end end
for J,g in ipairs(a.Know.contacts)do if g.name:match('^%S+')==aF then return g.name,g end end
return aF
end
function ad.who(k,B,bS,ag,bp)local aF,t=ad.full(ag.name,ag.cid)local bz,aK,an=ag.fem,ag.craftId or t and t.craftId,ag.age or t and t.age
if bz==nil then bz=d3[aF:match('^%S+')or'']or false end
local eY=ag.role or t and t.role
if not aK and eY then for p=1,a.Hero.craftCount()do if eY:find(a.Hero.craftName(p),1,true)then aK=p;break end end end
local y=cQ(aF)ad.draw(k,B,bS,ag.look or ad.random(bz and 2 or 1,y,aK),an or 24+y%38,bp)end
function ad.kid(p)if not p.look then
local y,D=cQ(p.n)+(p.b or 0),ad.parse(ad.of(a.person))local t=a.Family and a.Family.p
local G=t and ad.parse(ad.random(t.f and 2 or 1,cQ(t.n)))or ad.parse(ad.random(p.f and 2 or 1,y+5))
local g=ad.parse(ad.random(p.f and 2 or 1,y))for J,s in ipairs({1,3,4,5,6,7,11})do g[s]=aI(y,60+s,2)==1 and D[s]or G[s]end
g[8],g[10]=1,1
p.look=table.concat(g,'.')end
return p.look
end
local fC={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function fU(e,an,bp)local al=ao and 1 or 0
local e3=(an>=58 and e[3]==1)and 3 or an>=66 and 3 or e[3]local bQ=fC[e[11]]if an<15 then bQ={12.6,55,1,1};e[8],e[9],e[10],e[1]=1,e[9]%2==1 and 3 or 1,1,e[1]%2==1 and 2 or 3;if e[4]==3 then e[4]=2 end;if e[5]==3 then e[5]=5 end end
local aG,R,hc,C=bQ[1],bQ[2],64+bQ[3],75+bQ[4]local ar=fF[e[1]]local W=ar[7]local aw,G=e[10],e[8]local as=d4[e[2]]or nil
if as and as[2]and(aw==4 or aw==5 or aw==10 or aw==11)and not as[1]and not as.two then as=d4[2]end
local function aY(b,hK,b8)
local aq={}for p,t in ipairs(hK or{})do aq[p]=K(t,true)end
if e3==1 then am(b,ao and aq or nil)else aR(b);if e3==2 then if ao then bD(b,2,aq,1.2)else bD(b,2,nil,1.2)end else for J,t in ipairs(aq)do Z(t,0)end end;Z(b,al)end
end
if as and as[1]then aY(K(as[1]),as[4])end
local cc=as and as[1]if cc then aR({38,74,62,74,63,100,37,100,38,74})end
at({K({39,78,38.5,90,34,96},true),K({61,78,61.5,90,66,96},true)},al)bD({40,80,60,80,61,92,54,94,40,87,40,80},ao and 2 or 3)local g=e[9]local ea=K({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bd={table.unpack(ea)};bd[#bd+1],bd[#bd+2]=0,113
if cc or g~=2 and g~=6 and g~=7 then aR(bd,not cc and 96)end
local dR={48,100,52,100,54,113,46,113,48,100}if g==1 then at({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},al);by(52.5,107,1);b_({70,96,95,102,100,113,76,113,70,96})
elseif g==2 then am(bd);aR({37,91,50,114,63,91,50,98,37,91});at({{37,91,43,103,50,99,57,103,63,91}},0);am(dR);au(24,103,8,1);au(30,96,1,9);au(69,96,1,9)elseif g==3 then at({K({36,91,42,98,50,100,58,98,64,91},true),K({33,94,40,102,50,104,60,102,67,94},true)},al);for p=0,5 do local k=8+p*14;Z({k,111,k+4,105,k+8,111,k+12,105},0)end
elseif g==4 then bD(bd,3,{K({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aR(K({36,90,42,104,50,108,58,104,64,90,50,98}));Z(K({35,92,41,105,50,109,59,105,65,92},true),al);for p=0,6 do local D=0.5+p*0.357;by(50+bl(D)*12,91+bv(D)*9,1.3)end
elseif g==5 then bD(bd,2,nil,0.5);aR({37,91,50,114,63,91,50,98,37,91});at({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},al)elseif g==6 then am(bd);am({37,84,63,84,65,97,35,97,37,84});au(38,90,24,1);au(38,94,24,1)
elseif g==7 then am(bd);aR({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for p=0,2 do au(49,103+p*4,2.4,2.4)end;for J,t in ipairs({8,78})do au(t,100,14,1);au(t,103,14,1)end;au(34,97,1,8);au(65,97,1,8)elseif g==8 then at({{37,92,43,102,50,99,57,102,63,92}},al);am({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});au(33,101,3,3);au(64,101,3,3);au(43,109,14,1)
else at({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},al);b_({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);Z(K({33,94,34,106,42,110,44,107},true),2);Z(K({67,94,68,103,66,108},true),2);by(66,109,2.4)end
Z(ea,al)for J,t in ipairs({-1,1})do local T=K({50+t*(W-2),46,50+t*(W+3),43,50+t*(W+5.5),48,50+t*(W+3.5),56,50+t*(W-1),61});if cc then aR(T)end;Z(T,al);if ao then Z(K({50+t*(W+3),47,50+t*(W+0.5),51,50+t*(W+2.5),55},true),0)end end
local e4=K(g1(ar));aR(e4,not cc and 74)local hz={50+ar[5]+0.5,ar[6],50+ar[7],ar[8],50+ar[9],ar[10],50+ar[11],ar[12],50+ar[13],ar[14],50+ar[13]-4,ar[14]-2,50+ar[11]-6,ar[12]-3,50+ar[9]-9,ar[10],50+ar[7]-5,ar[8]+3,50+ar[5]-3,ar[6]+2}
b_(K(hz),0.85);Z(e4,al)local T=e[4]for J,t in ipairs({-1,1})do
local k=50+t*aG
local function a0(...)local f={...};for z=1,#f,2 do f[z]=k+t*f[z];f[z+1]=R+f[z+1]end;return f end
local y=T==2 and 4.2 or T==3 and 2 or T==5 and 2.6 or 3.3
local b9=T==6 and K(a0(-6.5,1.5,-2,-2.6,3,-y-0.4,7.5,-2.2),true)or T==5 and K(a0(-6.5,-0.6,-2,-y,3,-y+0.4,7,1.4),true)or K(a0(-6.5,0.8,-2.5,-y+0.3,2.5,-y,7,-0.2),true)
local gW=K(a0(-6.5,0.8,-2,y*0.75,3,y*0.7,7,T==6 and-2 or T==5 and 1.4 or-0.2),true)local eF=T==2 and 2.7 or 2.4
am(aW(k,R-(T==3 and 0.2 or 0.5),eF,10,M(eF,y-0.4)))if ao then au(k-1.3,R-1.9,1.1,1.1)end
Z(b9,ao and 2 or ad.coarse and 0 or 1);if not ad.coarse then Z(gW,0)end
if ao and T~=3 then Z(K(a0(-5,-y-1.2,1,-y-2.6,7,-y+0.2),true),0)end
if T==4 then at({a0(6.5,-0.4,10,-3),a0(4.5,-2.4,7.5,-5.6),a0(2,-3.2,3.6,-6.4)},0)end
if T==5 or an>=50 then Z(K(a0(-5,y+1.8,1,y+3.6,6,y+1.4),true),0)end
if ao then b_(a0(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),t>0 and 0.9 or 2.2,2)end
local u=e[5]local f=u==3 and 3.6 or u==5 and 1 or u==6 and 3 or 2.2
local D,V,a_=-9.5,-10.5,-7.5
if u==2 then D,V,a_=-8.5,-12.5,-8 elseif u==4 then D,V,a_=-11.5,-10.5,-6 elseif u==6 then D,V,a_=-7,-10,-10.5 elseif u==1 then D,V,a_=-9.5,-10,-9 end
am(K(a0(-8,D,0,V,8.5,a_,1,V+f,-7.5,D+f)))
end
local F=e[6]local br=F==4 and 7 or F==5 and 5 or F==1 and 4.2 or 5.2
local ai=hc+(F==2 and 2 or F==3 and 2.5 or F==1 and-1 or 0)local ce=F==3 and 4.5 or F==6 and 4.5 or 2.6
local hq=F==5 and K({52.5,ai-8,53,ai-5},true)or K({53.5,R-2,50+ce-(F==2 and 0.6 or 0),(R+ai)/2-1,F==6 and 51 or 52.5,ai-5,54,ai-2},true)
Z(hq,F==3 and al or 0)if F==5 then Z(aW(50,ai-2.5,4,12,3.6),0)end
Z(K({50-br,ai-3,50-br-0.6,ai,50-br+2,ai+1.2,47.5,ai+0.4,50,ai+2,52.5,ai+0.4,50+br-2,ai+1.2,50+br+0.6,ai,50+br,ai-3},true),0)am(aW(50-br*0.52,ai+0.4,1.5,8,0.9));am(aW(50+br*0.52,ai+0.4,1.5,8,0.9))
b_({53,R+4,56,ai-6,50+br+2,ai-2,53.5,ai-3,53,R+4},0.6,2)if ao then at({{49,ai+4,48.6,C-4},{51,ai+4,51.4,C-4}},0)end
local V=bp==1 and(e[7]==6 and 6 or 2)or bp==2 and 5 or e[7]local ac,u,a1=-1,-1,0
if V==2 or V==6 then ac,u,a1=-2.6,-2.6,1.2 elseif V==4 then ac,u=0.6,-3 elseif V==5 then ac,u,a1=2,2,-0.6 end
if V==6 then
local ag=K({39,C+ac,50,C-0.5,61,C+u,57,C+5,50,C+7,43,C+5});am(ag);au(42.5,C+0.6,15,2)else
local dX=V==3 and 3.6 or 2
am(K({40,C+ac,46,C-dX,50,C-dX+1,54,C-dX,60,C+u,55,C+a1+0.7,50,C+a1+1,45,C+a1+0.7}))
Z(K({39,C+ac,45,C+a1+0.6,50,C+a1+0.8,55,C+a1+0.6,61,C+u},true),al)Z(K({43.5,C+a1+(V==3 and 4 or 3),50,C+a1+(V==3 and 6 or 4.6),56.5,C+a1+(V==3 and 4 or 3)},true),0)end
if ao and G~=4 and G~=5 and G~=8 then b_({45,C+7,55,C+7,53,C+9.5,47,C+9.5,45,C+7},0,2)end
if V==2 and ao then at({K({37,C-5,35,C-2,36,C+1},true),K({63,C-5,65,C-2,64,C+1},true)},0)end
local av=ar[16]-89
if G==5 or G==8 then
local I=G==8 and 14 or 0
local b=K({50-W+0.5,50,50-W,66,34,84+av+I*0.5,42,94+av+I,50,97+av+I,58,94+av+I,66,84+av+I*0.5,50+W,66,50+W-0.5,50,50+W-5,62,61,C-6,50,C-5,39,C-6,50-W+5,62})
aY(b,{{30,70,37,84+av,43,93+av+I},{42,84,46,92+av+I},{57,84,54,93+av+I},{70,70,63,84+av,58,92+av+I}})local ag=aW(50,C+1.5,9.5,12,4.6);aR(ag);am(K({42,C+ac*0.4,50,C-1,58,C+u*0.4,50,C+1.6}));Z(K({44,C+3.4,50,C+4.8,56,C+3.4},true),0)
elseif G==4 then aY(K({43,C+7,50,C+5.5,57,C+7,56,93+av,50,99+av,44,93+av}),{{47,C+8,48,96+av},{53,C+8,52,96+av}})elseif G==6 then for p=0,33 do local D=0.2+p*0.083;local t=W-4-p%3*3;local k,B=50+bl(D)*t,66+bv(D)*(20+av-p%2*5);if B>C+3 or k<38 or k>62 then Z({k,B,k+0.4,B+1.6},0)end end
elseif G==7 or G==9 then for J,t in ipairs({false,true})do local b={50-W-0.5,42,50-W+4,42,50-W+6,64,50-W+8,72,50-W+2,70,50-W-0.5,42};aY(t and ey(b)or b)end end
if G==2 or G==5 or G==8 then aY(K({50,C-6.5,57,C-6,64,C-0.5,56,C-1.5,50,C-2.4,44,C-1.5,36,C-0.5,43,C-6}),{{43,C-2,47,C-5},{57,C-2,53,C-5}})
elseif G==3 or G==9 then aY(K({50,C-6,57,C-5.6,65,C-7,70,C-10,69,C-4,60,C-0.6,50,C-2.2,40,C-0.6,31,C-4,30,C-10,35,C-7,43,C-5.6}))end
if an>=40 then at({K({42.5,ai,37.5,C-4,37,C+1},true),K({57.5,ai,62.5,C-4,63,C+1},true)},0)end
if an>=52 then at({K({37,33,50,31.5,63,33},true),K({40,29,50,27.5,60,29},true)},0)end
if an>=60 then for J,t in ipairs({-1,1})do local k=50+t*(aG+8);at({{k,R-1,k+t*4,R-4},{k,R+1,k+t*4.5,R+1},{k,R+3,k+t*4,R+5.5}},0)end;at({K({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local p=e[12]if p==2 then for t=0,10 do local k=t%2==0 and 34+t*1.1 or 56+t*1.1;by(k,ai-5+t*7%5,0.45)end
elseif p==3 then by(62,C-3,1.3)elseif p==4 then at({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif p==5 then at({K({50,84+av,49.4,86+av,50,88+av},true),K({35,71,33.6,74,35,77},true),K({65,71,66.4,74,65,77},true)},0)
elseif p==6 then Z({47.5,R-9,48.6,R-5},0);Z({52.5,R-9,51.4,R-5},0)end
if as and as[2]then
if as[2]=='curls'then
local b={}for t=0,14 do local D=3.35+t*0.253;local I=t%2==0 and 38 or 32;b[#b+1]=50+bl(D)*I;b[#b+1]=42+bv(D)*(I+2)end
for t=7,0,-1 do local D=3.4+t*0.5;b[#b+1]=50+bl(D)*25;b[#b+1]=43+bv(D)*(t%2==0 and 17 or 22)end
local aq={};for t=0,6 do local D=3.6+t*0.4;local k,B=50+bl(D)*30,41+bv(D)*29;aq[#aq+1]={k-3,B+2,k-1,B-2,k+3,B-1,k+2,B+3}end
aY(K(b),aq)else
local b=K(as[2]);aY(b,as[3]);if as.two then aY(ey(b))end
end
if as.bun then aY(aW(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if as.crown then for t=0,8 do local D=3.5+t*0.348;aY(aW(50+bl(D)*31,36+bv(D)*31,5.6,10,4.4))end end
if as.braid then for t=0,4 do aY(aW(81-t*0.6,62+t*9,6.4-t*0.5,10,5.4),{{78-t,60+t*9,83-t,65+t*9}})end;am({76,102,84,102,84,105,76,105,76,102})end
end
if aw==2 then for J,t in ipairs({-1,1})do Z(aW(50+t*aG,R,8.6,18),al);Z({50+t*(aG+8.6),R-1,50+t*W,R-3},al)end;Z(K({50-aG+8.4,R-1,50,R-3,50+aG-8.4,R-1},true),al)elseif aw==3 then for J,t in ipairs({-1,1})do local k=50+t*aG;Z({k-9,R-6,k+9,R-6,k+7.5,R+6,k-7.5,R+6,k-9,R-6},3);am({k-9.5,R-7,k+9.5,R-7,k+9,R-4.5,k-9,R-4.5,k-9.5,R-7});Z({50+t*(aG+9),R-5,50+t*W,R-4},2)end;Z({47,R-3.5,53,R-3.5},2)
elseif aw==4 then local b=K({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aR(b);bD(b,2,{K({24,24,34,10,52,6},true),K({60,23,68,12,76,12},true)},0.9);Z(b,al);am(K({19,31,50,24,81,31,76,37,50,32,24,37}))elseif aw==5 then am({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{K({32,12,36,3,44,1},true)});am(K({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));au(25,17,50,1);au(25,20.5,50,1)
elseif aw==6 then
local b=K({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aR(b);Z(b,al);at({K({26,30,38,16,58,10},true),K({18,60,20,78,34,92},true),K({82,60,80,78,66,92},true),K({46,94,40,104,36,108},true),K({54,94,60,104,66,108},true)},0)
for t=0,10 do local D=3+t*0.33;by(50+bl(D)*34,46+bv(D)*36,1.6)end
elseif aw==7 then at({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif aw==8 then am(aW(50-aG,R,8.6,14,7.6));at({{50-aG-7,R-4,50-W,R-12},{50-aG+6,R-5,50+W-2,25}},2)
elseif aw==9 then for J,t in ipairs({-1,1})do local k=50+t*(W+3.5);Z({k,58,k,61},0);by(k,64,2.6);if ao then au(k-1.2,62.6,1,1)end end
elseif aw==10 then local b=K({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aR(b);Z(b,al);at({K({36,18,34,4,30,-2},true),K({50,16,50,2},true),K({64,18,66,4,70,-2},true)},0);Z(K({23,20,50,16,77,20},true),al)
elseif aw==11 then am(K({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local b={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aR(b);Z(b,al);by(50,10,3);au(48.5,4,3,10);au(46,7.5,8,2.4);am(K({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif aw==13 then for J,t in ipairs({-1,1})do am(aW(50+t*aG,R,9,14,7.4))end;at({{50-aG,R-3,50+aG,R-3},{50-aG-8,R-2,50-W,R-4},{50+aG+8,R-2,50+W,R-4}},1)elseif aw==12 then am(K({58,C+1,70,C+6,72,C+3,82,C+3,81,C+14,73,C+14,71,C+9,58,C+3.5}));au(74,C+3.4,6,1);at({K({77,C,80,C-6,76,C-12,80,C-18},true)},0)end
end
local cJ,ct={},{}function ad.draw(k,B,bS,eI,an,bp)a.pause(3)an=an or 30
local d8=an<15 and 10 or an>=66 and 66 or an>=60 and 60 or an>=58 and 58 or an>=52 and 52 or an>=50 and 50 or an>=40 and 40 or 30
local b1=bS..':'..tostring(eI)..':'..d8..':'..(bp or 0)
local ac=cJ[b1]if not ac then
az,ap,ao=bS,{},bS>=0.7 and not ad.coarse
fU(ad.parse(eI),d8,bp)a.pause(3)ac={}for p,b in ipairs(ap)do
if p%60==0 then a.pause(1)end
local G={b.w or 0}for z=1,#b do G[z+1]=L(b[z]+40,0,255)end
ac[p]=string.char(table.unpack(G))
end
ap=nil
cJ[b1]=ac;ct[#ct+1]=b1
if#ct>8 then cJ[table.remove(ct,1)]=nil end
end
k,B=E(k),E(B)for J,b in ipairs(ac)do
local W=b:byte(1)if W>0 then local D,G,g=b:byte(2,4);a.cut(k+D-40,B+G-40,g-40,W)else
local f,ag={b:byte(2,-1)},B+a.oy-40
for z=1,#f,2 do f[z],f[z+1]=f[z]+k-40,f[z+1]+ag end
a.g:polyline(f)end
end
end
function ad.forget()cJ,ct={},{}end
function n.portrait(k,B,b,bS,bp)ad.draw(k,B,bS,ad.of(b),b.birthY and n.age(b)or b.age,bp)end
local function gx(...)return(d.F[3012]or d.cold(3012,function()return ad,n,c,a,O end))(...)end
d.reg('face',{screens={face=gx}})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD=a.L,a.esc,a.unesc
local r,aa,ab,n,aV=a.World,a.Civic,a.Know,a.Hero,a.Store
local a4={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local d5={1,2,1,2,1,2,2,3,2,3,1,2,2,3,1,3,1}local function e6(f,Q)if not f or Q>#d5 then return true end
if f.class==1 and not a.Civic.has(f,19)then return Q==1 end
return(f.class or 1)>=(d5[Q]or 1)end
local fz={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},[3]={false,'Physical shift: -4 fatigue'},
[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},[7]={false,'Shelter for the night on the road'},
[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},[15]={false,'Limp: walking costs less'},
[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local i={bag={},lease=nil,ownedHome={},warnExitDest=nil,}i.sold=e6
i.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}
i.on,i.off={},{}function i.tidy(...)return(d.F[3013]or d.cold(3013,function()return i end))(...)end
function i.worn(Q)local N=i.SLOT[Q];return N~=nil and i.on[N]==Q and(i.bag[Q]or 0)>0 end
function i.canWear(Q)i.tidy();local N=i.SLOT[Q];return N~=nil and not i.on[N]and(i.bag[Q]or 0)==0 end
local function ed(Q,t)return t-(i.worn(Q)and 1 or 0)end
function i.dress(...)return(d.F[3014]or d.cold(3014,function()return d,n,i,c,a end))(...)end
function i.catalog()return a4 end
function i.def(Q)return a4[Q]end
function i.note(Q)local F=fz[Q];return F and c(F[1],F[2])or''end
function i.shiftRelief(s)return s and(s.load or 1)>=2 and i.hasItem(3)and 4 or 0 end
function i.bagWeight()local W=0
i.tidy()for Q,bR in pairs(i.bag)do
local I=a4[Q]if I and not I[9]and Q~=1 and Q~=2 and Q~=7 then W=W+I[4]*ed(Q,bR)end
end
return W
end
function i.bagVolume()local A=0
i.tidy()for Q,bR in pairs(i.bag)do
local I=a4[Q]if I and not I[9]and Q~=1 and Q~=2 and Q~=7 then A=A+I[5]*ed(Q,bR)end
end
return A
end
function i.hasItem(Q)local b=a.person
if Q==1 then return(b and b.rations or 0)>0 end
if Q==2 then return(b and b.meds or 0)>0 end
if Q==7 then return b and b.tent==true end
return(i.bag[Q]or 0)>0
end
function i.initTownState(h)local f=r.Cities()[h]local aq={cid=h,dirty=false,stock={},locker={},cash=f and(80+f.class*90)or 100}for J,I in ipairs(a4)do
if a.year>=I[7]then
local fM=(f and f.ghost)and 0 or(f and f.class==1 and I[8]>4 and I[8]~=7)and 0 or(3+(h+I[1])%6)
aq.stock[I[1]]=fM
end
end
return aq
end
function i.packTownState(aq)local dK,dL={},{}for p,A in pairs(aq.stock or{})do dK[#dK+1]=p..':'..A end
for p,A in pairs(aq.locker or{})do if A>0 then dL[#dL+1]=p..':'..A end end
return(aq.cash or 100)..'|'..table.concat(dK,',')..'|'..table.concat(dL,',')
end
function i.unpackTownState(...)return(d.F[3015]or d.cold(3015,function()return i end))(...)end
function i.localPrice(f,co)local bB=1.0
if f and f.now>0 then
for J,dr in ipairs(f.items)do
if(dr==9 and co[8]==3)or(dr==10 and co[1]==2)or(dr==26 and co[1]==5)then
bB=0.8
end
end
end
if a.Events and a.Events.priceMult then bB=bB*a.Events.priceMult(f,co[1])end
return m(1,E(co[6]*bB))end
function i.buy(...)return(d.F[3016]or d.cold(3016,function()return d,n,a4,i,ab,c,aV,a,r,m,e6 end))(...)end
function i.sell(...)return(d.F[3017]or d.cold(3017,function()return d,a4,i,c,aV,a,r,O,m end))(...)end
function i.weeklyRoomRent(f)local eK=aa.monthlyRoomRent(f)if not eK then return nil end
return m(4,E(eK*7/30))end
function i.startLease(...)return(d.F[3018]or d.cold(3018,function()return d,i,ab,c,a,r,m,E end))(...)end
function i.accrueRentNight()local af=i.lease
if not af then return 0 end
local bg=af.weekly or m(4,E((af.monthly or 28)/4))af.weekly=bg
af.unpaidExact=(af.unpaidExact or 0.0)+(bg/7.0)
af.nightsLived=(af.nightsLived or 0)+1
if af.nightsLived%7==0 then
return i.settleAccruedRent()end
return 0
end
function i.settleAccruedRent(...)return(d.F[3019]or d.cold(3019,function()return i,a,m,M,E end))(...)end
function i.terminateLease()local af=i.lease;local b=a.person
if not af or not b then return 0 end
local ew=math.ceil((af.unpaidExact or 0)-1e-6)local b2=(af.deposit or 0)-ew
if b2>=0 then
b.cash=b.cash+b2
else
local dH=-b2
local ah=M(b.cash,dH)
b.cash=b.cash-ah
if dH>ah then b.rentDebt=(b.rentDebt or 0)+(dH-ah)end
end
i.lease=nil
i.syncHousing()a.dirty=true
return ew
end
function i.onHexEnter(g9)local g8=r.S(g9)if i.lease and g8~=i.lease.cid and not(a.Trip and a.Trip.cur)and not(a.Runs and a.Runs.cur)then
local fR=i.terminateLease()if aV then
aV.pushPagedEntry(a.logbook,'logPages','lg',a.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..fR)end
end
i.syncHousing()end
function i.syncHousing()
local b=a.person
if not b then return end
local h=r.S(a.hero)local cu=h and i.ownedHome[h]if a.Trip and a.Trip.hotel(h)then b.housing,b.homeCid='hotel',0
elseif i.lease and i.lease.cid==h then b.housing,b.homeCid='rent',h
elseif cu and not cu.tenant then b.housing,b.homeCid='own',h
elseif h and h==b.home and not b.noKin then b.housing,b.homeCid='relatives',h
else b.housing,b.homeCid='none',0 end
end
function i.homePrice(f)local bg=i.weeklyRoomRent(f)if not bg then return nil end
local bZ=aa.econState(f)return E(bg*144*(bZ.id=='boom'and 1.2 or bZ.id=='decline'and 0.7 or 1))
end
function i.buyHome(...)return(d.F[3020]or d.cold(3020,function()return d,aa,i,c,a,r,m,E end))(...)end
function i.homeValue(h,y)y=y or i.ownedHome[h]local f=r.Cities()[h]
return y and O((i.homePrice(f)or 200)*(y.f or 1)*(0.3+0.05*y.cond))or 0
end
function i.repairCost(h,y)y=y or i.ownedHome[h];return m(4,O((i.homePrice(r.Cities()[h])or 300)*0.025*(y and y.f or 1)))end
i.flats={}function i.props(h)
local H={}if i.ownedHome[h]then H[1]=i.ownedHome[h]end
for J,y in ipairs(i.flats)do if y.cid==h then H[#H+1]=y end end
return H
end
function i.allProps()local H={}for h,y in pairs(i.ownedHome)do H[#H+1]={h,y}end
for J,y in ipairs(i.flats)do H[#H+1]={y.cid,y}end
return H
end
function i.addProp(h,y)if i.ownedHome[h]then y.cid=h;i.flats[#i.flats+1]=y else y.cid=nil;i.ownedHome[h]=y end
i.syncHousing()return y
end
function i.removeProp(h,y)if i.ownedHome[h]==y then
i.ownedHome[h]=nil
for p,e in ipairs(i.flats)do if e.cid==h then table.remove(i.flats,p);e.cid=nil;i.ownedHome[h]=e;break end end
else for p,e in ipairs(i.flats)do if e==y then table.remove(i.flats,p);break end end end
i.syncHousing()end
function i.moveInto(h,y)
local bf=i.ownedHome[h]if bf~=y then
for p,e in ipairs(i.flats)do if e==y then table.remove(i.flats,p);break end end
y.cid=nil;i.ownedHome[h]=y
if bf then bf.cid=h;i.flats[#i.flats+1]=bf end
end
y.tenant,y.mode=false,nil
if i.lease and i.lease.cid==h then i.terminateLease()end
i.syncHousing()end
function i.rentIncome(y,f,cS)cS=cS or y.mode
if cS=='rooms'or cS=='beds'then return a.Home.roomIncome(y,f)end
local b9=y.up or{}local p=(y.f or 1)*(0.5+0.06*y.cond)*(1+(b9.furn and 0.2 or 0)+(b9.pipes and 0.12 or 0)+(b9.power and 0.08 or 0)+(b9.stove and 0.05 or 0))
return m(1,O((i.weeklyRoomRent(f)or 6)*p+0.5))end
function i.week(b,j)for J,T in ipairs(i.allProps())do
local h,y=T[1],T[2]local f=r.Cities()[h]b.cash=m(0,b.cash-m(1,E(y.upkeep/4)))if y.tenant and f and not f.ghost and y.cond>=3 then
local b0=i.rentIncome(y,f)b.cash=b.cash+b0
if j then j.earned=j.earned+b0 end
end
y.wear=(y.wear or 0)+(not y.tenant and 1 or(y.mode=='beds'or y.mode=='rooms')and(a.Home.count(y,'dorm')>0 and 4 or 3)or 2)if y.wear>=14 then
y.wear=0;y.cond=m(1,y.cond-1)
if y.cond==4 then a.log(c(false,'Home'),c(false,'Needs repair: ')..(a.Market and a.Market.homeName(y)or c(false,'house'))..', '..r.title(f)..'.')end
if y.cond==2 and y.tenant then a.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local af=i.lease
if af and(b.rentDebt or 0)>0 then
if b.cash>0 then
local ah=M(b.cash,b.rentDebt);b.cash=b.cash-ah;b.rentDebt=b.rentDebt-ah
end
if b.rentDebt>=2*(af.weekly or 8)then
i.terminateLease()a.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if j then j.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif j and b.rentDebt>0 then
j.stopReason=c(false,'The landlord demands unpaid rent: ')..a.dollars(b.rentDebt)
end
end
end
local function hN(...)return(d.F[3021]or d.cold(3021,function()return d,n,a4,i,c,a end))(...)end
local function gq(...)return(d.F[3022]or d.cold(3022,function()return n,a4,i,c,aV,a,r,O,m end))(...)end
local function gm(...)return(d.F[3023]or d.cold(3023,function()return d,a4,i,c,aV,a,r,m,M,E,hN end))(...)end
function i.pack()local G={}for p,A in pairs(i.bag)do if A>0 then G[#G+1]=p..':'..A end end
local af=i.lease
local gY=af and table.concat({af.cid,af.kind,af.weekly or 8,af.startDay,string.format('%.4f',af.unpaidExact or 0),af.deposit or 0},':')or''
local dF={}for h,y in pairs(i.ownedHome)do
dF[#dF+1]=table.concat({h,y.cond,y.upkeep,y.tenant and 1 or 0,y.rentRate},':')end
return table.concat(G,',')..'|'..gY..'|'..table.concat(dF,',')end
function i.unpack(_)i.bag,i.lease,i.ownedHome,i.flats={},nil,{},{}
i.on,i.off={},{}if not _ or _==''then return end
local fT,dA,hh=_:match('^([^|]*)|([^|]*)|(.*)$')for ax in(fT or''):gmatch('[^,]+')do local p,A=ax:match('^(%d+):(%d+)$');if p then i.bag[tonumber(p)]=tonumber(A)end end
if dA and dA~=''then
local h,dx,bg,hx,hV,gb=dA:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if h then
local fk=tonumber(bg)i.lease={cid=tonumber(h),kind=dx,weekly=fk,monthly=fk*4,startDay=tonumber(hx),unpaidExact=tonumber(hV),deposit=tonumber(gb)}
end
end
for ax in(hh or''):gmatch('[^,]+')do
local h,de,hW,hO,hr=ax:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if h then i.ownedHome[tonumber(h)]={cond=tonumber(de),upkeep=tonumber(hW),tenant=hO=='1',rentRate=tonumber(hr)}end
end
end
a.Items=i
d.reg('items_housing',{bagWeight=i.bagWeight,bagVolume=i.bagVolume,weeklyRoomRent=i.weeklyRoomRent,initTownState=i.initTownState,packTownState=i.packTownState,unpackTownState=i.unpackTownState,accrueRentNight=i.accrueRentNight,
settleAccruedRent=i.settleAccruedRent,terminateLease=i.terminateLease,onHexEnter=i.onHexEnter,pack=i.pack,unpack=i.unpack,week_end=i.week,extra=function()local fi={}for h,y in pairs(i.ownedHome)do fi[h]=y.wear or 0 end
return{on=i.on,off=next(i.off)and(function()local ag={};for Q in pairs(i.off)do ag[#ag+1]=Q end;return ag end)()or nil,fl=i.flats,wear=fi,nights=i.lease and i.lease.nightsLived or nil}end,setExtra=function(k)i.flats=k.fl or{}i.on,i.off=k.on or{},{};for J,Q in ipairs(k.off or{})do i.off[Q]=1 end
for h,W in pairs(k.wear or{})do if i.ownedHome[h]then i.ownedHome[h].wear=W end end
if i.lease then i.lease.nightsLived=k.nights or 0 end
end,deal_cards=function(ae)if i.lease then
local f=r.Cities()[i.lease.cid]ae[#ae+1]={
c(false,'Lease (')..(f and r.title(f)or'?')..'): $'..(i.lease.weekly or 8)..c(false,'/wk · due $')..E(i.lease.unpaidExact),a.go('housing')}end
end,screens={shop=gq,housing=gm},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local r,n,aV=a.World,a.Hero,a.Store
local x={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}a.weekTempo='normal'
function x.shelterInfo(b)local h=r.S(a.hero)local i=a.Items
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),d.cfg.sleepDorm
end
if i and i.syncHousing then i.syncHousing()end
if b.housing=='hotel'then return'home',c(false,'Hotel'),d.cfg.sleepHome end
if h and(b.housing=='relatives'or b.housing=='rent'or b.housing=='own')then
if b.housing=='rent'and i and i.lease and i.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),d.cfg.sleepDorm
end
local bq=b.housing=='own'and c(false,'Own home')
or b.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bq,d.cfg.sleepHome
elseif b.tent then
return'tent',c(false,'Tent'),d.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),d.cfg.sleepOpen
end
function x.shiftEnergyCost()local s=a.Jobs and a.Jobs.current
if not s then return 0 end
local cl=(s.load==1 and 3 or s.load==2 and 5 or 7)+(x.tempo=='hard'and 2 or 0)return cl*8+(n.trait(a.person,'lame')and s.load>=2 and 6 or 0)-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(s)or 0)
end
local function bM(b)local s=a.Jobs and a.Jobs.current
local h=s and s.craftId or nil
return{startCash=b.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=b.health,startEnergy=b.energy,startSatiety=b.satiety,startStress=b.stress or 0,craftId=h,startCraft=h and n.craftLevel(b,h)or 0,}end
function x.dayLimit()local bV=a.Jobs and a.Jobs.current
local cH=bV and a.weekday()<=5 and bV.lastShiftDay~=a.elapsed and(a.elapsed or 0)>=(bV.leaveUntil or 0)
return cH and 15*60 or 23*60,cH
end
function x.minutesLeft()return x.dayLimit()-((a.hour or 8)*60+(a.minute or 0))end
function x.spend(eJ)if x.minutesLeft()<eJ then
local J,cH=x.dayLimit()a.err=cH and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local V=(a.hour or 8)*60+(a.minute or 0)+eJ
a.hour,a.minute=O(V/60),V%60
a.dirty=true
return true
end
local fs={[1]=26,[2]=31,[4]=42,[7]=56,[15]=60,[40]=64}
x.PLANS={1,2,4,7,15,40}function x.foodCost(a9)return a9*a.Civic.here()+(a.Events and a.Events.foodExtra()or 0)end
function x.dailyBurn(j)local dz=j and j.loadToday or 1
return(dz==3 and 34 or dz==2 and 31 or 28)+(dz>0 and x.tempo=='hard'and j and j.loadToday and 2 or 0)
end
local function gd(b,j)local fV=x.dailyBurn(j)j.loadToday=nil
local aN=0
local bH=a.Jobs and a.Jobs.current
local eQ=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
if eQ then aN=29
elseif r.S(a.hero)and b.cash>=2 then
local a9=x.foodPlan
local hQ=(8-a.weekday())%7+1
if a9>2 then
local z=6;while x.PLANS[z]>2 and(x.PLANS[z]>a9 or b.cash<x.foodCost(x.PLANS[z])*hQ)do z=z-1 end
a9=x.PLANS[z]end
j.plan=a9
local bm=x.foodCost(a9)+(b.fc or 0)local aX=M(b.cash,O(bm));b.fc=M(1,bm-O(bm))
b.cash=b.cash-aX
j.foodSpent=j.foodSpent+aX
aN=fs[a9]or 31
if a9>=7 then local p=a.Feast and a.Feast.joy(a9)or 4;b.mood=L((b.mood or 60)+p,0,100);b.stress=m(0,(b.stress or 0)-O(p/2))end
elseif(b.rations or 0)>0 then
b.rations=b.rations-1;aN=40
elseif bH and r.S(a.hero)and(bH.owed or 0)+2<=bH.weeklyPay*(bH.shiftsDone or 0)/5 then
bH.owed=(bH.owed or 0)+2;aN=31
j.note=c(false,'Meals on account: they come off your pay.')elseif r.S(a.hero)and b.satiety<45 then
aN=26;b.mood=L((b.mood or 60)-4,0,100);b.stress=M(100,(b.stress or 0)+2)j.note=(r.city(a.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not bH and not eQ and r.S(a.hero)and b.cash<20 and(a.elapsed or 0)>=(b.poorDay or 0)then
b.poorDay=(a.elapsed or 0)+14
j.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
b.satiety=L(b.satiety-fV+aN,0,100)if aN==0 and b.satiety<30 then
j.stopCode='hunger'j.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function x.passNight(j,cv)local b=a.person
if not b or not b.alive then return'dead'end
j=j or x.acc or bM(b)local i,v=a.Items,a.Jobs
d.emit('day_step',b,j)if b.cash<4 and a.Biz then for J,e in ipairs(a.Biz.firms)do if e.cash>=15 then e.cash=e.cash-10;b.cash=b.cash+10;break end end end
gd(b,j)if i and i.lease then
local hb=(i.lease.weekly or 8)/7.0
i.accrueRentNight()j.rentAccrued=j.rentAccrued+hb
end
local c8=cv or(x.shelterInfo(b))local dU=c8=='open'and r.city(a.hero)if dU and not dU.ghost and b.cash>=2 then
local ev=dU.class>=3 and b.cash>=3 and 3 or 2
b.cash=b.cash-ev;j.rentAccrued=j.rentAccrued+ev;c8='dorm'j.note=j.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local bf=b.health
n.sleepNight(b,c8)if b.alive and b.health<35 and bf>b.health and not j.stopReason and(a.elapsed or 0)>=(b.weakDay or 0)then
b.weakDay=(a.elapsed or 0)+7
j.stopCode='ill';j.stopReason=c(false,'Health is running out: ')..E(b.health)..c(false,'. You need a doctor, food and a roof.')
end
local dD,bq,ai=a.future(1)local hf=a.year
a.day=dD;a.date(bq);a.year=ai;a.elapsed=(a.elapsed or 0)+1
a.hour,a.minute=8,0
j.daysLived=j.daysLived+1
if b.alive and a.current()==(b.m or 7)and a.day==(b.day or 1)then n.birthday(b)end
if a.year>hf then d.emit('year_end',a.year)end
if b.alive and a.weekday()==1 then
if v and v.current then j.earned=j.earned+v.closePayWeek(j)end
d.emit('week_end',b,j)end
if not b.alive then x.die(j);return'dead'end
if j.stopReason then return'paused'end
return'ok'end
x.finishDayEvening=x.passNight
function x.die(j)j=j or{}j.stopReason=c(false,'The hero passed away.')x.remainingDays,x.acc=0,nil
if a.EduLaw and a.EduLaw.checkDeathBio then a.EduLaw.checkDeathBio()end
if d.screens.bio_end then a.screen='bio_end'end
end
function x.travel(a7,cv,j)local b=a.person
j=j or bM(b)a7=m(1,E(a7))local eL=cv=='ride'and 24 or 22
while(a.hour or 8)+a7>=eL do
a7=a7-(eL-(a.hour or 8))if x.passNight(j,cv)=='dead'then return false,j end
if cv=='ride'then a7=a7-8 end
if a7<=0 then a7=0;break end
end
a.hour=M(22,(a.hour or 8)+m(0,a7))return b.alive,j
end
function x.restDay()local b=a.person
local j=bM(b)b.stress=m(0,(b.stress or 0)-12)b.mood=L((b.mood or 50)+6,0,100)
local bV=a.Jobs and a.Jobs.current
if bV and a.weekday()<=5 then bV.lastShiftDay=a.elapsed end
return x.passNight(j)end
function x.stepOneDay(j)local b=a.person
if not b or not b.alive then return'dead'end
j=j or bM(b)d.emit('morning',b,j)if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return x.passNight(j,'dorm')end
if(b.illness or 0)>=2 then
j.stopCode='ill'j.sickDays=(j.sickDays or 0)+1
local aq=x.passNight(j)if aq~='dead'and(b.illness or 0)>=2 then
j.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return aq
end
local cy=a.weekday()local v=a.Jobs
if v and v.current and cy<=5 and v.current.lastShiftDay~=a.elapsed then
a.hour,a.minute=8,0
local f=r.Cities()[v.current.cid]if f and#f.cells>2 and b.cash>=1 and r.S(a.hero)==v.current.cid then
b.cash=b.cash-1;j.transitSpent=j.transitSpent+1
end
j.loadToday=v.current.load
local fm,dN=v.workShift(x.tempo)j.daysWorked=j.daysWorked+(fm or 0)if(fm or 0)==0 then j.loadToday=nil end
if dN=='event'and v.pendingEvent then
return'event'elseif type(dN)=='string'then
j.stopCode=(b.illness or 0)>0 and'ill'or'exhausted'j.stopReason=dN
b.stress=m(0,(b.stress or 0)-8)return x.passNight(j)end
elseif a.Trip and a.Trip.away()and a.Trip.cur.f then a.Trip.shift()elseif cy>=6 then
b.stress=m(0,(b.stress or 0)-12)b.mood=L((b.mood or 50)+6,0,100)end
return x.passNight(j)end
local function bX(j,hD)x.lastReport=j;x.acc=nil;a.busySub=nil
local b=a.person
if not b.alive then a.screen=d.screens.bio_end and'bio_end'or'week_report'
elseif a.Biz and a.Biz.pendingEvent then a.screen='biz_event'elseif a.Social and a.Social.pendingReq then a.screen='friend_req'elseif a.Scene and a.Scene.q[1]then a.screen='scene'elseif a.Events and a.Events.pending then a.screen='world_event'elseif a.Story and a.Story.pending then a.screen='story'
elseif hD then a.screen='week_report'else
local function I(aQ,bf)local k=E(aQ-(bf or aQ));return(k>=0 and'+'or'')..k end
a.err=j.diary or a.weekdays()[a.weekday()]..' '..a.stamp(0):sub(1,5)..': '..c(false,'cash ')..I(b.cash,j.startCash)
..c(false,' · energy ')..I(b.energy,j.startEnergy)..c(false,' · food ')..I(b.satiety,j.startSatiety)..(j.daysWorked>0 and c(false,' · shift done')or'')if a.screen=='shift_event'or a.screen=='week_report'then a.screen=r.S(a.hero)and'place'or'map'end
end
end
x.afterTurn,x.newLedger=bX,bM
function x.resolveShiftChoice(eg)d.tx(function()if eg then eg()end
local j=x.acc or bM(a.person)x.acc=j
local bu=x.passNight(j)if bu=='paused'or bu=='dead'then bX(j,true);return end
if x.remainingDays>0 then x.advanceTurn()else bX(j,j.daysLived>1)end
end)end
function x.advanceTurn(gF)local b=a.person
if not b then return end
if not b.alive then x.die();return end
if a.Jobs and a.Jobs.pendingEvent then a.screen='shift_event';return end
if a.Biz and a.Biz.pendingEvent then a.screen='biz_event';return end
if a.Social and a.Social.pendingReq then a.screen='friend_req';return end
if a.Scene and a.Scene.q[1]then a.screen='scene';return end
d.tx(function()local cP=(a.Jobs and a.Jobs.current~=nil)or(a.Politics and a.Politics.mayorCid>0)or(a.Biz and#a.Biz.firms>0)
local bT=gF or(x.remainingDays>0 and x.remainingDays)or(cP and 7 or 1)local j=x.acc or bM(b)x.acc=j
a.weekTempo=x.tempo
a.cancel=nil
for I=1,bT do
a.busySub=c(false,'day ')..I..c(false,' of ')..bT
a.pause(6)local bu=x.stepOneDay(j)if bu=='event'then
if bT>=20 and a.Jobs and a.Jobs.pendingEvent then
a.Jobs.pendingEvent.opts[3][2]()bu=x.passNight(j)else
x.remainingDays=bT-I
a.screen='shift_event'return
end
end
local hm=(a.Biz and a.Biz.pendingEvent)or(a.Social and a.Social.pendingReq)
or(a.Scene and a.Scene.q[1])or(a.Events and a.Events.pending)or(a.Story and a.Story.pending)if bu=='paused'or bu=='dead'or hm then
x.remainingDays=b.alive and m(0,bT-I)or 0
bX(j,true)return
end
if a.cancel then
a.cancel=nil
x.remainingDays=0
if I<bT then j.note=c(false,'Stopped by you.')end
bX(j,true)return
end
end
x.remainingDays=0
bX(j,bT>1 or j.daysLived>1)end)end
function x.pendingAny()return a.Jobs.pendingEvent or a.Biz and a.Biz.pendingEvent or a.Social and a.Social.pendingReq or a.Scene and a.Scene.q[1]or a.EduLaw and(a.EduLaw.prisonDays or 0)>0 end
local function gp()local aE=a.Jobs and a.Jobs.pendingEvent
if not aE then a.screen='place';return end
a.header(aE.title)local B=a.wrap(aE.desc,82,442,26)for z,cs in ipairs(aE.opts)do
a.btn(8,m(250,B+20)+(z-1)*76,464,68,cs[1],function()x.resolveShiftChoice(cs[2])
end)end
end
function x.diagnose(b,u)local hA,hB,cX=x.shelterInfo(b)local cw=x.shiftEnergyCost()local h=r.S(a.hero)if(b.illness or 0)>=1 or(u and u.stopCode=='ill')then
local eC=(b.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..n.illName(b.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=eC and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if eC then
d.tx(function()b.meds=b.meds-1;b.illness=m(0,(b.illness or 1)-1);n.heal(b,8)end)else
a.screen='clinic'end
end}end
if hA=='open'and(cw>cX or b.energy<50 or(u and u.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..m(32,cw)..' needed per shift. Rent a room or dorm!'),
btn=h and c(false,'Find a room')or c(false,'Open the map'),act=a.go(h and'housing'or'map'),}end
if(u and u.stopCode=='exhausted')or b.energy<40 or(cw>0 and cw>cX)then
local dw=(x.tempo=='hard')return{title=dw and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=dw
and c(false,'Overtime burns '..cw..' energy/day while sleep restores +'..cX..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..b.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=dw and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()d.tx(function()x.tempo='normal';a.weekTempo='normal'x.restDay()end)end}end
if b.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..b.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(h and b.cash>=a.Civic.at(2))and c(false,'Eat at the canteen · 45 min, ')..a.dollars(a.Civic.at(2))
or c(false,'Change the food plan'),act=function()if h and b.cash>=a.Civic.at(2)then
if x.spend(45)then d.tx(function()b.cash=b.cash-a.Civic.at(2);b.satiety=L(b.satiety+42,0,100);b.mood=L((b.mood or 60)+5,0,100)end)end
else
x.foodPlan=m(4,x.foodPlan);a.screen='week_plan'end
end}end
if(b.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(b.stress or 0)..'/100)'),body=c(false,
'High stress halves skill growth at 70+! Unwind at the town park, a bar or a restaurant.'),btn=c(false,'How to calm down'),act=a.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),
body=c(false,'Sleep ('..hB..', +'..cX..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),
btn=nil,act=nil,}end
function x.balance(b)local J,aF,aN=x.shelterInfo(b)local aX=x.shiftEnergyCost()if b.satiety<25 then aN=O(aN*0.65)end
return aN-aX,aF,aN,aX
end
local function gt(...)return(d.F[3024]or d.cold(3024,function()return c,a,x,E end))(...)end
local function gu()local u=x.lastReport;local b=a.person
if not u then a.screen='deals';return end
u.seen=true
a.header(c(false,'Result: ')..u.daysLived..c(false,' d'),a.weekdays()[a.weekday()]..' '..a.stamp(0))
local B=78
if u.stopReason then B=a.wrap(u.stopReason,B,444,28,4)+6;a.line(14,B,466,B);B=B+8
elseif u.note then B=a.wrap(u.note,B,444,26,2)+6 end
if a.Habit and not u.usual then u.usual=a.Habit.line()or''end
if(u.usual or'')~=''then B=a.wrap(u.usual,B,444,22,4)+6;a.line(14,B,466,B);B=B+8 end
local b2=b.cash-(u.startCash or b.cash)a.bold(16,B,a.dollars(b.cash)..'  ('..(b2>=0 and'+'or'')..a.dollars(b2)..')',448,26)B=B+38
local aH={}if u.daysWorked>0 then aH[#aH+1]=c(false,'shifts: ')..u.daysWorked end
if u.earned>0 then aH[#aH+1]=c(false,'earned ')..a.dollars(u.earned)end
if(u.bizProfit or 0)~=0 then aH[#aH+1]=c(false,'business ')..a.dollars(u.bizProfit)end
if u.foodSpent+u.transitSpent>0 then aH[#aH+1]=c(false,'food and fares ')..a.dollars(u.foodSpent+u.transitSpent)end
if u.rentAccrued>=1 then aH[#aH+1]=c(false,'rent ')..a.dollars(E(u.rentAccrued))end
if(u.family or 0)~=0 then aH[#aH+1]=c(false,'family ')..(u.family>0 and'+'or'')..a.dollars(u.family)end
if(u.tax or 0)>0 then aH[#aH+1]=c(false,'taxes ')..a.dollars(u.tax)end
if#aH>0 then B=a.wrap(table.concat(aH,' · '),B,444,25,3)+6 end
if u.craftId then
local I=n.craftLevel(b,u.craftId)-(u.startCraft or 0)if I>0 then a.text(16,B,n.craftName(u.craftId)..' +'..I..' ('..n.craftLevel(b,u.craftId)..'/100)',448,19);B=B+30 end
end
local function aj(gT,aQ,bf,cG)a.text(16,B,gT,130,20)
a.box(150,B+4,180,16)local e=L(E(176*aQ/100),0,176)if e>0 then a.ink(152,B+6,e,12)end
local I=E(aQ-(bf or aQ))a.bold(340,B,E(aQ)..(I~=0 and('  '..(I>0 and'+'or'')..I)or'')..(cG and'  !'or''),126,19)B=B+32
end
B=B+4
aj(c(false,'Health'),b.health,u.startHealth,b.health<35)
aj(c(false,'Energy'),b.energy,u.startEnergy,b.energy<25)aj(c(false,'Food'),b.satiety,u.startSatiety,b.satiety<35)aj(c(false,'Stress'),b.stress or 0,u.startStress,(b.stress or 0)>=60)if u.diary and B<420 then B=a.wrap(c(false,'From the diary: ')..u.diary,B+6,444,23,4)end
local ck=x.diagnose(b,u)if ck.btn and ck.act and b.alive then
B=a.wrap(ck.body,B+8,444,23,4)+8
a.btn(8,M(B,560),464,60,ck.btn,ck.act)elseif a.Facts and B<510 then a.line(14,B+14,466,B+14);a.wrap(a.Owner.news()or a.Alive.news()or c(false,'Did you know? ')..a.Facts.line(),B+24,444,24,4)end
if x.remainingDays>0 and b.alive then
a.btn(8,640,464,58,c(false,'Carry on, days left: ')..x.remainingDays,function()x.advanceTurn(x.remainingDays)end)end
a.bottom(function()a.UI.resume()end,c(false,'Close'))
end
function x.pack()return table.concat({x.tempo,x.foodPlan,x.remainingDays},':')end
function x.reset()x.tempo,x.foodPlan,x.remainingDays,x.acc,x.lastReport='normal',4,0,nil,nil;a.weekTempo='normal'end
function x.unpack(_)
x.reset()if not _ or _==''then return end
local dT,dq,hp=_:match('^([^:]+):(%d+):(%d+)$')if dT then x.tempo=dT;x.foodPlan=tonumber(dq)or 4;x.remainingDays=tonumber(hp)or 0;a.weekTempo=dT end
end
a.Week=x
d.reg('time_week',{advanceTurn=x.advanceTurn,
stepOneDay=x.stepOneDay,pack=x.pack,unpack=x.unpack,deal_cards=function(ae)ae[#ae+1]={c(false,'Week plan: pace and food'),a.go('week_plan')}if x.lastReport then ae[#ae+1]={c(false,'Last result'),a.go('week_report')}end
end,screens={shift_event=gp,week_plan=gt,week_report=gu,},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=a.L,a.esc,a.unesc,a.roll
local r,aa,ab,n=a.World,a.Civic,a.Know,a.Hero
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local fI={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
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
}local function hS(f,aj)if not aj then return true end
if aj=='plant'then return(f.now or 0)>0 end
if type(aj)=='number'then return f.services and f.services[aj]and f.services[aj].open>0 end
if aj=='station'then return f.station end
if aj=='air'then return f.air end
for J,g in ipairs(f.cells)do
if aj=='ore'and r.oreAt(g)or aj=='wood'and r.B(g)==1 or aj=='farm'and(r.farmAt(g)or f.class==1)then return true end
for I=1,6 do
local F=r.near(g,I)if F and(aj=='farm'and r.farmAt(F)or aj=='ore'and r.oreAt(F)or aj=='water'and r.W(F)~=nil or aj=='wood'and r.B(F)==1 and r.W(F)==nil)then return true end
end
end
return false
end
local ft={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local v={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function v.role(Q)return cb[Q]or cb[1]end
function v.craftForCityPlant(f)return ft[f and f.items and f.items[1]or 1]or 3 end
function v.grade(p)return(p<=1 and p or 1+(p-1)*0.5)*0.85 end
function v.effectivePay(b,fO,aL)local eb=n.craftWageBonusPct(b,aL)return E(fO*(1.0+eb/100.0)),eb
end
function v.tierLabel(bF)if bF>=4 then return c(false,'Executive (4/4)')
elseif bF==3 then return c(false,'Senior (3/4)')elseif bF==2 then return c(false,'Specialist (2/4)')else return c(false,'Entry (1/4)')end
end
function v.listVacancies(h,ef,eT)local f=r.Cities()[h]
if not f or f.ghost then return{}end
local d9=aa.meanWeeklyWage(f)if not d9 then return{}end
local b=a.person
local bZ=aa.econState and aa.econState(f)or{id='stable',mult=1.0,ratio=0.85}local hC=((f.d and f.d.jobs>f.d.work)and 1.08 or 1.0)*(bZ.mult or 1.0)*aa.payLevel(f)
local fj=O((a.elapsed or 0)/7)local aJ={}local ge=a.Items and m(3,E((a.Items.weeklyRoomRent(f)or 6)*0.65))or 5
local gD=math.ceil((18*aa.living(f)+ge+(#f.cells>2 and 5 or 0))*1.1)local function ak(eZ,gz,f5,f8,ee)
if ef and ef~=ee then return end
local u=cb[eZ]if u[3]>1 and a.Days and a.Days.shut(h)then return end
local aL=f5 or u[10]local eU=m(gD+(u[3]-1)*4,E(d9*v.grade(u[6])*hC))local h0,fN=v.effectivePay(b,eU,aL)
aJ[#aJ+1]={cid=h,roleId=eZ,craftId=aL,tier=u[3],cat=ee,title=f8 or c(u[4],u[5]),employer=gz,basePay=eU,weeklyPay=h0,bonusPct=fN,reqEdu=u[7],load=u[8],thresh=u[9]}end
if f.class==1 or r.farmAt(f.cells[1])then ak(1,c(false,'Local farm'),8,nil,1)end
if r.B(f.cells[1])==3 or f.class>=2 then
ak(3,c(false,'Tannery & leather shop'),1,c(false,'Tanner & leatherworker'),1)end
if f.services and f.services[18]and f.services[18].open>0 then ak(2,c(false,'Public works'),10,nil,1)end
if f.business and f.business[19]and f.business[19].open>0 then
local J,e5=aa.shopProfile(f,1)ak(4,e5,9,nil,1)if f.class>=2 then ak(6,e5,9,nil,1)end
end
if f.now>0 then
local a5=v.craftForCityPlant(f)local bP=r.product(f,1)..' №1'ak(3,bP,a5,n.craftName(a5)..c(false,' (apprentice)'),1)
ak(5,bP,a5,n.craftName(a5),1)if f.now>=2 then ak(7,bP,a5,nil,1)end
end
if f.class>=2 or f.now>0 then
ak(10,c(false,'Trade office'),11,nil,2)ak(20,c(false,'Town Gazette'),15,nil,2)end
if f.now>0 then
local bP=r.product(f,1)..' №1'
ak(11,bP,11,nil,2)if f.now>=2 then ak(8,bP,6,nil,2);ak(9,bP,6,nil,2)end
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
local g2=O((a.elapsed or 0)/28)for p,t in ipairs(fI)do
if a.year>=t[2]and a.year<=t[3]and f.class>=t[4]and hS(f,t[7])and(eT or aI(h*29+t[1],g2+61,100)<=(f.class>=3 and 50 or 42))then
ak(t[1],c(t[5][1],t[5][2]),nil,nil,t[6])end
end
if eT or bZ.id=='boom'then return aJ end
local H={}local hj=E((bZ.ratio or 0.8)*100)for dv,A in ipairs(aJ)do
local y=aI(h*43+A.roleId*7+dv,fj+301,100)if y<=hj then H[#H+1]=A end
end
if#H==0 and#aJ>0 and(f.now or 0)>0 then
H[1]=aJ[(fj%#aJ)+1]
end
return H
end
function v.findRegionalLeads(...)return(d.F[3025]or d.cold(3025,function()return aa,v,a,r,O,m,M end))(...)end
function v.findPromotion(...)return(d.F[3026]or d.cold(3026,function()return v,a end))(...)end
function v.evaluate(b,X)if a.Politics and(a.Politics.mayorCid or 0)>0 then
return false,0,c(false,'A mayor cannot hold another job.')end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return false,0,c(false,'You are in custody.')end
if(b.health or 90)<d.cfg.healthHeavyLock and X.load==3 then
return false,0,c(false,'Refused: health < 30 for heavy labor')end
if a.Maim then local cG=a.Maim.unfit(b,X.roleId,X.craftId,X.load);if cG then return false,0,c(false,'Refused: ')..cG..'.'end end
if(b.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,c(false,'Welcome back to the ranks!')end
if(b.edu or 1)<X.reqEdu then
local g6=X.reqEdu==4 and c(false,'university degree (4/4) required')
or X.reqEdu==3 and c(false,'college diploma (3/4) required')or c(false,'school certificate (2/4) required')return false,0,c(false,'Refused: ')..g6
end
local aj=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local e2=(b.weeksExp or 0)+m(0,n.age(b)-22)*26
if e2<aj then
return false,0,c(false,'Refused: more weeks of work needed: ')..(aj-e2)end
local f4=n.craftLevel(b,X.craftId or 3)local gO=n.brainy(X.craftId)and((b.stats and b.stats[4]or 5)*2)or(X.load or 1)>=3 and(b.stats and b.stats[1]or 5)or(b.stats and b.stats[3]or 5)
local hE=M(35,E(m(b.skills and b.skills.work or 5,f4)*0.5)+gO)local aw=M(25,(b.weeksExp or 0)*3)local gw=M(15,((b.edu or 1)-1)*5)local cU=(b.hasRec and 15 or 0)if b.vet and b.vet.w==1 and(X.craftId==24 or X.craftId==16)then cU=cU+8 end
local fX=L((b.stats and b.stats[5]or 5)*2-4,0,16)+L(O(a.Odds.fame(X.cid)/10),-8,6)
local dR=aI(X.cid*31+X.roleId,(a.elapsed or 0)+500,8)-4
if n.trait(b,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(a.elapsed or 0)-(a.Past and a.Past.freed or 0)<1095 then
return false,0,c(false,'Refused: no one with a record for three years.')
end
local dI=X.craftId==9 or n.brainy(X.craftId)local e7=(dI and a.Items and a.Items.hasItem(4))and 6 or 0
local bk=a.Goods and M(4,a.Goods.bonus('job'))or 0
if dI and(b.weeksExp or 0)<26 then
if n.trait(b,'scar')then bk=bk-5 end
if n.trait(b,'deaf')and not(a.Items and a.Items.hasItem(16))then bk=bk-6 end
if n.trait(b,'record')then bk=bk-8 end
elseif n.trait(b,'record')and(b.weeksExp or 0)<26 then bk=bk-4 end
local cW=hE+aw+gw+cU+fX+dR+e7+bk
if X.thresh>0 and cW<X.thresh then
local dS=cU==0 and c(false,'A recommendation helps')or aw<12 and c(false,'Get more tenure')or c(false,'Get more skill')
if dI and e7==0 then dS=dS..c(false,' or a formal suit')end
return false,cW,c(false,'Refused: ')..cW..c(false,' points of ')..X.thresh..'. '..dS..'.'end
return true,cW,c(false,'Hired!')
end
function v.begin(b,h,he)if a.noJob or v.current or a.rollHero(100)>he then return false end
local Y,b7
for J,X in ipairs(v.listVacancies(h,nil,true))do
if X.tier<=3 and v.evaluate(b,X)then
local F=n.craftLevel(b,X.craftId or 3)*2+(b.lastCraft==X.craftId and 30 or 0)+X.tier*4+a.rollHero(22)-(b.familyTier==3 and(b.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not b7 or F>b7 then Y,b7=X,F end
end
end
if not Y then return false end
local F=4+a.rollHero(L((n.age(b)-17)*12,6,180))v.current={cid=Y.cid,roleId=Y.roleId,craftId=Y.craftId or 3,posTitle=Y.title,tier=Y.tier or 1,employer=Y.employer,basePay=Y.basePay or Y.weeklyPay,
weeklyPay=Y.weeklyPay,hireDay=(a.elapsed or 0)-F*7,shiftsDone=0,weeksWorked=F,load=Y.load,leaveUntil=0,idle=0,raises=0}b.job,b.jobTitle=Y.roleId,Y.title..' · '..Y.employer
if F>=26 then b.hasRec=true end
ab.record(h,'jobs',Y.title..' $'..Y.weeklyPay..c(false,'/wk'),Y.employer,true)
a.log(c(false,'Job'),c(false,'Your post: ')..Y.title..' ('..Y.employer..', $'..Y.weeklyPay..c(false,'/wk).'))return true
end
function v.apply(...)return(d.F[3027]or d.cold(3027,function()return d,v,ab,c,a end))(...)end
function v.quit(hw)local s=v.current;local b=a.person
if not s or not b then return 0 end
if not hw and a.EduLaw and a.EduLaw.onJobQuit then a.EduLaw.onJobQuit()end
local eq=E(s.weeklyPay*M(5,s.shiftsDone or 0)/5)b.cash=b.cash+eq
v.current=nil
b.job=nil;b.jobTitle=nil
v.pendingEvent=nil
a.dirty=true
return eq
end
function v.guardLeaveTown(bL,eR)local s=v.current
local gc=bL and r.S(bL)or nil
if not s or gc==s.cid or(a.elapsed or 0)<(s.leaveUntil or 0)then
return eR()end
v.leaveCallback=eR
v.leaveDestName=r.shortPlace(bL)a.err=nil
a.screen='job_leave'return false
end
local function gn(...)return(d.F[3028]or d.cold(3028,function()return d,v,c,a,M,E end))(...)end
function v.workShift(dQ)
local s=v.current;local b=a.person
if not s or not b then return 0,false end
if s.lastShiftDay==a.elapsed then return 0,nil end
if a.Trip and a.Trip.away()and not a.Trip.cur.f then return a.Trip.shift(),nil end
if(a.elapsed or 0)<(s.leaveUntil or 0)and r.S(a.hero)~=s.cid then
return 0,nil
end
local f=r.Cities()[s.cid]if not f or f.ghost or r.S(a.hero)~=s.cid then
v.quit()return 0,c(false,'Dismissed for absence (left employer town)')end
s.lastShiftDay=a.elapsed
if((b.chronic or 0)>0 or n.trait(b,'lungs'))and s.load==3 and a.rollHero(100)<=10 then
b.illness=m(b.illness or 0,1)return 0,c(false,'Dust triggered a coughing fit — shift interrupted!')end
local cl=(s.load==1 and 3 or s.load==2 and 5 or 7)+(dQ=='hard'and 2 or 0)local cY=cl*8-(a.Items and a.Items.shiftRelief and a.Items.shiftRelief(s)or 0)
if n.trait(b,'lame')and s.load>=2 then cY=cY+6 end
if b.energy-cY<d.cfg.energyStop then
return 0,c(false,'Exhausted — shift stopped for rest!')end
b.energy=m(0,b.energy-cY)b.stress=L((b.stress or 0)+(dQ=='hard'and 12 or 6)+((s.tier or 1)>=3 and 2 or 0),0,100)
local gI=(b.stress or 0)>=d.cfg.burnoutStress and 0.5 or(dQ=='mentor'and 1.5 or 1.0)local aK=s.craftId or 3
local hR=a.Items and((aK<=7 and a.Items.hasItem(5))or(aK==6 and a.Items.hasItem(6)))and 1 or 0
local aP=n.craftLevel(b,aK)local aN=m(1,E(2*gI))+hR
if aP>=40 and a.rollHero(100)>(aP>=70 and 30 or 55)then aN=0 end
n.gainCraft(b,aK,aN)s.weeklyPay=v.effectivePay(b,s.basePay or s.weeklyPay,s.craftId or 3)s.shiftsDone=(s.shiftsDone or 0)+1
if(s.craftId==15 or s.craftId==16)and a.Politics and a.Politics.addFame then
a.Politics.addFame(s.cid,s.roleId==23 and 2 or 1)end
a.hour=M(22,(a.hour or 8)+8)local bO=a.elapsed or 0
if a.weekday()==3 and not v.pendingEvent and(bO-(v.lastEventDay or-30))>=20 and a.rollHero(100)<=40 then
v.lastEventDay=bO
local cM=m(5,E(s.weeklyPay*0.16))
local cO=m(2,E(cM*0.5))local bt=(((v.lastEventIdx or 1)-1+a.rollHero(8))%9)+1
v.lastEventIdx=bt
if bt==1 then
v.pendingEvent={title=c(false,'Urgent Order on Shift'),desc=c(false,
'A rush order arrived. Boss offers +$'..cM..' for evening overtime, which conflicts with evening study.'),opts={{c(false,'Work late (+$'..cM..', +7 stress)'),function()
d.tx(function()b.cash=b.cash+cM;b.energy=m(0,b.energy-cl*2);a.hour=20
b.stress=L((b.stress or 0)+7,0,100);b.hasRec=true;v.pendingEvent=nil
end)end},{c(false,'Help 1h (+$'..cO..', keep evening)'),function()
d.tx(function()b.cash=b.cash+cO;b.energy=m(0,b.energy-cl)b.stress=L((b.stress or 0)+3,0,100);v.pendingEvent=nil
end)end},{c(false,'Decline & leave on time'),function()d.tx(function()v.pendingEvent=nil end)
end},}}elseif bt==2 then
v.pendingEvent={title=c(false,'Mentoring a Newcomer'),desc=c(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{c(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()d.tx(function()n.gainCraft(b,s.craftId or 3,4);b.hasRec=true
b.stress=L((b.stress or 0)+5,0,100);v.pendingEvent=nil
end)
end},{c(false,'Show basics (+2 skill)'),function()d.tx(function()n.gainCraft(b,s.craftId or 3,2);v.pendingEvent=nil end)end},{c(false,'Focus on own quota'),function()d.tx(function()v.pendingEvent=nil end)
end},}}elseif bt==3 then
local dn=m(4,E(s.weeklyPay*0.12))v.pendingEvent={title=c(false,'Batch Defect / Audit Glitch'),desc=c(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..dn..' shift fine.'),opts={{c(false,'Fix it yourself (-14 en, +3 skill, +$'..cO..')'),function()
d.tx(function()b.energy=m(0,b.energy-14);b.cash=b.cash+cO
n.gainCraft(b,s.craftId or 3,3);v.pendingEvent=nil
end)end},{c(false,'Report formally (+4 stress)'),function()d.tx(function()b.stress=L((b.stress or 0)+4,0,100);v.pendingEvent=nil end)
end},{c(false,'Hope nobody notices (risk -$'..dn..')'),function()d.tx(function()if a.rollHero(100)<=55 then b.cash=m(0,b.cash-dn)end
v.pendingEvent=nil
end)end},}}elseif bt>=5 then
local function aM(f)
return function()d.tx(function()b.cash=m(0,b.cash+(f.cash or 0));b.energy=L(b.energy+(f.en or 0),0,100)b.stress=L((b.stress or 0)+(f.st or 0),0,100);b.mood=L((b.mood or 60)+(f.mood or 0),0,100)b.health=L(b.health+(f.hp or 0),1,100)if f.skill then n.gainCraft(b,s.craftId or 3,f.skill)end
if f.rec then b.hasRec=true end
if f.fame and a.Politics then a.Politics.addFame(s.cid,f.fame)end
if f.trust then for J,g in ipairs(ab.contacts)do if g.cid==s.cid then g.trust=L((g.trust or 20)+f.trust,0,100)end end end
v.pendingEvent=nil
end)end
end
local gM=s.load>=2
local fr={[5]={c(false,'Late wages'),c(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{c(false,'Go with them (+6 stress, +6 trust)'),aM{st=6,trust=6,cash=3}},
{c(false,'Settle your own quietly (+$4)'),aM{cash=4,trust=-3}},{c(false,'Wait in silence (+3 stress)'),aM{st=3}}},[6]={gM and c(false,'A coworker is hurt')or c(false,'A colleague is ill'),c(false,'The person next to you cannot work, but the shift must be finished.'),
{c(false,'Work for two (-16 en, recommendation)'),aM{en=-16,rec=true,trust=5}},{c(false,'Help and call a medic (-6 en, +4 trust)'),aM{en=-6,trust=4}},{c(false,'Do only your part (-4 trust)'),aM{trust=-4}}},
[7]={c(false,'Town inspection'),c(false,'An inspector asks how things are run here. The boss is watching you.'),{c(false,'Tell the truth (+6 fame, +8 stress)'),aM{fame=6,st=8}},
{c(false,'Stay vague (+2 stress)'),aM{st=2}},{c(false,'Praise the boss (+$5, -3 trust)'),aM{cash=5,trust=-3}}},[8]={c(false,'A staff party'),c(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{c(false,'Stay to the end (-$3, -10 en, -12 stress)'),aM{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c(false,'Drop in for an hour (-$3, -5 stress)'),aM{cash=-3,st=-5,trust=2}},
{c(false,'Go home to sleep (+6 en)'),aM{en=6,trust=-1}}},[9]={c(false,'New equipment'),c(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{c(false,'Figure it out (-12 en, +5 skill)'),aM{en=-12,skill=5}},{c(false,'Learn together (-5 en, +2 skill)'),aM{en=-5,skill=2,trust=2}},{c(false,'Keep to the old way'),aM{}}},
}local T=fr[bt]v.pendingEvent={title=T[1],desc=T[2],opts={T[3],T[4],T[5]}}else
v.pendingEvent={title=c(false,'Efficiency Idea at Work'),desc=c(false,
'You spotted a way to streamline work at '..s.employer..'. Drafting it raises your base pay!'),opts={{c(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()d.tx(function()b.energy=m(0,b.energy-12)
if(s.raises or 0)<3 then s.basePay=(s.basePay or s.weeklyPay)+3;s.raises=(s.raises or 0)+1 end
s.weeklyPay=v.effectivePay(b,s.basePay,s.craftId or 3)a.log(c(false,'Career'),c(false,'Pay raised to $'..s.weeklyPay..'/wk!'))
v.pendingEvent=nil
end)end},{c(false,'Share with coworkers (+trust)'),function()d.tx(function()b.mood=L((b.mood or 60)+8,0,100)for J,g in ipairs(ab.contacts)do if g.cid==s.cid then g.trust=L((g.trust or 20)+6,0,100)end end
v.pendingEvent=nil
end)end},{c(false,'Keep quiet (save energy)'),function()d.tx(function()v.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function v.closePayWeek(j)local s=v.current;local b=a.person
if not s or not b then return 0 end
local bB=a.weekTempo=='hard'and 1.15 or a.weekTempo=='mentor'and 0.90 or 1.0
local dj=s.shiftsDone or 0
local ah=E(s.weeklyPay*M(6,dj)/5*bB)if ah>0 and a.EduLaw and a.EduLaw.garnish then ah=ah-a.EduLaw.garnish(ah)end
ah=m(0,ah-(s.owed or 0));s.owed=nil
b.cash=b.cash+ah
s.shiftsDone=0
if dj==0 then
if(a.elapsed or 0)-(s.hireDay or 0)>=6 and(a.elapsed or 0)>(s.leaveUntil or 0)then
s.idle=(s.idle or 0)+1
if s.idle>=2 then
a.log(c(false,'Job'),c(false,'Dismissed for absence: '..s.employer..'.'))
if j then j.stopReason=c(false,'Dismissed: two weeks without a single shift.')end
v.quit()end
end
return ah
end
s.idle=0
if dj<3 then return ah end
s.weeksWorked=(s.weeksWorked or 0)+1
b.weeksExp=(b.weeksExp or 0)+1
if s.weeksWorked%4==0 then b.hasRec=true end
if b.stats then
local p=s.load==3 and 1 or s.load==2 and 2 or((s.craftId or 0)==16 or(s.craftId or 0)==15)and 5 or n.brainy(s.craftId)and 4 or 3
local cK=b.stats[p]or 5
a.Odds.xp(3);a.Odds.grow(p,cK<5 and 16 or cK<7 and 8 or 4)end
if s.weeksWorked==4 then
ab.addContact(c(false,'Supervisor ')..aa.mayor({originId=s.cid+3}),s.employer,s.cid,10)end
if a.Events and a.Events.onPayWeek then a.Events.onPayWeek(s,j)end
return ah
end
local function go(...)return(d.F[3029]or d.cold(3029,function()return d,aa,n,v,c,a,r,O,M end))(...)end
function v.pack()local s=v.current
if not s then return''end
return table.concat({s.cid,s.roleId,aC(s.employer),s.weeklyPay,s.hireDay,s.shiftsDone,
s.weeksWorked,s.load,s.craftId or 3,s.basePay or s.weeklyPay,aC(s.posTitle or''),s.tier or 1,s.leaveUntil or 0},':')end
function v.unpack(_)v.current=nil;v.pendingEvent=nil;v.leaveCallback=nil
if not _ or _==''then return end
local b={}for k in(_..':'):gmatch('([^:]*):')do b[#b+1]=k end
if#b>=8 and b[1]~=''then
local eW=tonumber(b[2])or 1
local u=cb[eW]or cb[1]local eO=(b[11]and b[11]~='')and aD(b[11])or c(u[4],u[5])v.current={cid=tonumber(b[1]),roleId=eW,employer=aD(b[3]),weeklyPay=tonumber(b[4]),hireDay=tonumber(b[5]),shiftsDone=tonumber(b[6]),
weeksWorked=tonumber(b[7]),load=tonumber(b[8]),craftId=tonumber(b[9])or u[10]or 3,basePay=tonumber(b[10])or tonumber(b[4]),posTitle=eO,tier=tonumber(b[12])or u[3]or 1,leaveUntil=tonumber(b[13])or 0,}if a.person then
a.person.job=v.current.roleId
a.person.jobTitle=eO..' · '..v.current.employer
end
end
end
a.Jobs=v
d.reg('jobs_career',{workShift=v.workShift,closePayWeek=v.closePayWeek,quit=v.quit,guardLeaveTown=v.guardLeaveTown,pack=v.pack,extra=function()local s=v.current or{}
return{ed=v.lastEventDay,ei=v.lastEventIdx,sd=s.lastShiftDay,idle=s.idle,raises=s.raises,ow=s.owed}end,setExtra=function(k)v.lastEventDay,v.lastEventIdx=k.ed or-30,k.ei or 0
if v.current then v.current.lastShiftDay,v.current.idle,v.current.raises=k.sd,k.idle or 0,k.raises or 0;v.current.owed=k.ow end
end,unpack=v.unpack,deal_cards=function(ae)if v.current then
ae[#ae+1]={(v.current.posTitle or c(false,'Job'))..': $'..v.current.weeklyPay..c(false,'/wk (')..v.current.shiftsDone..'/5)',a.go('jobs')}end
end,screens={jobs=go,job_leave=gn},
})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=a.L,a.esc,a.unesc,a.roll
local r,aa,ab,n,aV=a.World,a.Civic,a.Know,a.Hero,a.Store
local P={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function eX(bN)local Y=0
for I=1,6 do
local cq=r.near(bN,I)local u=cq and r.road(bN,cq)if u then
local bb=type(u)=='number'and r.Roads()[u]or type(u)=='table'and u or nil
local eh=bb and(tonumber(bb[3])or 1)or 1
if eh>Y then Y=eh end
end
end
return Y
end
local function dJ(...)return(d.F[3030]or d.cold(3030,function()return ab,aV,P,a,r end))(...)end
P.ride=dJ
local function gQ(bN)if r.W(bN)~=nil then return true end
for I=1,6 do
local cq=r.near(bN,I)if cq and r.W(cq)~=nil then return true end
end
return false
end
function P.syncHere()local gK=a.Items and a.Items.hasItem(8)or false
local eB=false
local d6=false
if P.activeVid>0 then
local A=P.getVehicle(P.activeVid)
if not A or A.hex~=a.hero then P.activeVid=0 end
end
for J,A in ipairs(P.vehicles)do
if A.hex==a.hero then
if P.activeVid==0 and A.cond>0 then P.activeVid=A.id end
if A.kind=='boat'and A.cond>0 then eB=true end
if A.id==P.activeVid and A.cond>0 then
if A.kind=='car'and(A.fuel or 0)>0 then d6=true end
end
end
end
a.boat=gK or eB
a.car=d6
end
function P.getVehicle(hX)for J,A in ipairs(P.vehicles)do if A.id==hX then return A end end
return nil
end
function P.vehiclesAt(bN)
local H={}for J,A in ipairs(P.vehicles)do if A.hex==bN then H[#H+1]=A end end
return H
end
function P.cargoBonus()local A=P.getVehicle(P.activeVid)if not A or A.hex~=a.hero or A.cond<=0 then return 0,0 end
if P.spec and A.m then local N=P.spec(A);return N[11],N[12]end
if A.kind=='car'then return 120,180 end
if A.kind=='cart'then return 60,90 end
if A.kind=='boat'then return 50,80 end
return 0,0
end
function P.buyVehicle(...)return(d.F[3031]or d.cold(3031,function()return d,c,P,a,r,m end))(...)end
function P.refuelOrRepair(...)return(d.F[3032]or d.cold(3032,function()return d,c,P,a,M end))(...)end
function P.driveTo(bL)return a.Way.start('ride',bL)end
P.roadClass,P.shore=eX,gQ
function P.listTickets(...)return(d.F[3033]or d.cold(3033,function()return c,a,r,m,aI,E end))(...)end
function P.buyTicket(...)return(d.F[3034]or d.cold(3034,function()return d,c,a,r,m,M,dJ,aI end))(...)end
function P.checkHitchhike(...)return(d.F[3035]or d.cold(3035,function()return n,c,P,a,r,L,m,eX,aI end))(...)end
local function gJ(bL,a6)
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(bL,a6)else a6()end
end
local function gr(...)return(d.F[3036]or d.cold(3036,function()return d,n,c,P,a,r,gJ,m,M,dJ end))(...)end
function P.tripOptions(h2)P.syncHere()local A=P.getVehicle(P.activeVid)if A and A.hex==a.hero and A.cond>0 then
local bq=c(false,'Go by: ')..P.name(A)
a.btn(8,M(600,h2+8),464,62,bq,function()local e_=function()local dG,V=P.driveTo(a.sel)if not dG then a.err=V end
end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(a.sel,e_)else e_()end
end)return true
end
end
function P.pack()
local dY={}for J,A in ipairs(P.vehicles)do
dY[#dY+1]=table.concat({A.id,A.kind,A.hex,A.cond,A.fuel or 0},':')end
return P.activeVid..'|'..table.concat(dY,',')..'|'end
function P.unpack(_)P.vehicles,P.activeVid={},0
if not _ or _==''then return end
local fL,h_=_:match('^(%d+)|([^|]*)|(.*)$')P.activeVid=tonumber(fL)or 0
for ax in(h_ or''):gmatch('[^,]+')do
local Q,dx,gN,de,gE=ax:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if Q then
P.vehicles[#P.vehicles+1]={id=tonumber(Q),kind=dx,hex=tonumber(gN),cond=tonumber(de),fuel=tonumber(gE)}
end
end
P.syncHere()end
a.Transit=P
d.reg('transit',{syncHere=P.syncHere,cargoBonus=P.cargoBonus,tripOptions=P.tripOptions,pack=P.pack,unpack=P.unpack,screens={transit=gr,},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aI=a.L,a.roll
local r,aa,ab,n=a.World,a.Civic,a.Know,a.Hero
local o={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function o.getFame(h)return(h and o.fame[h])or 0 end
function o.addFame(h,bY)if not h then return 0 end
if(bY or 1)>1 and a.Odds and a.Odds.has('name')then bY=E(bY*1.5)end
o.fame[h]=L((o.fame[h]or 0)+(bY or 1),-100,100)return o.fame[h]end
function o.ensureCityGov(...)return(d.F[3037]or d.cold(3037,function()return o,a,r,L,m,E end))(...)end
function o.changeApproval(h,bY)o.ensureCityGov(h)o.approval[h]=L((o.approval[h]or 55)+bY,0,100)return o.approval[h]end
o.YEAR=312
function o.flow(h)local f=r.Cities()[h]local fg=aa.meanWeeklyWage(f)or 25
local fl=m(60,f.d and f.d.work or 0)local ah=1.0*fl*fg
local e1=1.0*(f.turnover or 0)/o.YEAR
return{wage=fg,work=fl,pay=ah,sales=e1,people=ah*0.06,firms=M(e1*0.025,ah*0.06),land=ah*0.01}end
function o.base(h)local e=o.flow(h);return m(400,E(e.people+e.firms+e.land))end
function o.k(h)return m(6,160*(o.base(h)/80000)^0.85)end
function o.big(h,F)if F==0 then return 0 end
local A,N=math.abs(F)*o.k(h),1
while A/N>=100 do N=N*10 end
return E(A/N)*N*(F<0 and-1 or 1)end
function o.cityBudgetNumbers(...)return(d.F[3038]or d.cold(3038,function()return o,a,r,m,E end))(...)end
function o.mayorSalary()if o.mayorCid<=0 then return 0 end
local f=r.Cities()[o.mayorCid]if not f or f.ghost then return 0 end
return m(40,E((aa.meanWeeklyWage(f)or 25)*2.0))end
function o.pollSupport(...)return(d.F[3039]or d.cold(3039,function()return n,ab,o,a,r,L,O,m,M,E end))(...)end
function o.giveSpeech(...)return(d.F[3040]or d.cold(3040,function()return d,n,c,o,a,O,m end))(...)end
function o.runCampaignAds(...)return(d.F[3041]or d.cold(3041,function()return d,n,c,o,a,r end))(...)end
function o.runForMayor(...)return(d.F[3042]or d.cold(3042,function()return d,c,o,a,r,L,aI end))(...)end
function o.adjustTax(...)return(d.F[3043]or d.cold(3043,function()return d,c,o,a,L end))(...)end
function o.mayorDecree(...)return(d.F[3044]or d.cold(3044,function()return d,aa,c,o,a,r,M end))(...)end
local function fZ(f,I)local h=f.id or 0
if h==0 then for z,g in ipairs(r.Cities())do if g==f then h=z;break end end end
local D=o.acts[h]if not D then return end
for J,p in ipairs({'care','clean','safe'})do
if D[p]then I[p]=L((I[p]or 5)+D[p][1],0,10)end
end
if D.care and f.services[3]then f.services[3].open=m(1,f.services[3].open)end
if D.safe and f.services[4]then f.services[4].open=m(1,f.services[4].open)end
if D.edu then for N=1,2 do if f.services[N]then f.services[N].open=m(1,f.services[N].open)end end end
end
local function eV(b,j,aO,hM)o.mayorCid=0;b.jobTitle=nil
o.lastActionMsg=aO
a.log(hM,aO)if j then j.stopReason=aO end
end
local function hG(b,j)local ch=false
for h,D in pairs(o.acts)do
for p,A in pairs(D)do
A[2]=A[2]-1
if A[2]<=0 then D[p]=nil;ch=true end
end
if not next(D)then o.acts[h]=nil end
end
local h=o.mayorCid
local f=h>0 and r.Cities()[h]if h>0 and(not f or f.ghost)then o.mayorCid=0;h=0 end
if h<=0 then if ch then aa.refresh()end;return end
local dP,a3,aB=o.ensureCityGov(h)local J,J,g7=o.cityBudgetNumbers(h)a3=a3+g7
if dP>=16 then aB=aB-5
elseif dP>=13 then aB=aB-2
elseif dP<=6 then aB=aB+2 end
if a.Mayor then
o.approval[h]=aB
aB=aB+a.Mayor.week(b,h,j)if o.mayorCid~=h then return end
end
if a3<0 then
aB=aB-6
local D=o.acts[h]or{};o.acts[h]=D
D.clean={m(-4,(D.clean and D.clean[1]or 0)-1),12};ch=true
o.lastActionMsg=c(false,'Empty treasury ('..a.dollars(a3)..'): services go unpaid, cleanliness and approval drop.')
a.log(c(false,'Mayor'),o.lastActionMsg)else
local aE=a.rollHero(100)if aE<=8 then
local D=o.acts[h]or{};o.acts[h]=D
D.clean={m(-4,(D.clean and D.clean[1]or 0)-2),8};ch=true;aB=aB-4
o.lastActionMsg=c(false,'A sewer main burst: muddy streets, approval -4%.')
a.log(c(false,'Mayor'),o.lastActionMsg)elseif aE>=92 then
local et=o.big(h,130);a3=a3+et;aB=aB+3
o.lastActionMsg=c(false,'The fair brought the treasury ')..a.dollars(et)..c(false,', approval +3%.')
end
end
if ch then aa.refresh()end
o.treasury[h],o.approval[h]=a3,L(E(aB),0,100)if o.approval[h]<22 or a3<-o.base(h)then
o.treasury[h]=m(0,a3)eV(b,j,c(false,'The council voted no confidence: you are no longer mayor.'),c(false,'Impeached'))
return
end
local e0=o.mayorSalary()b.cash=b.cash+e0
if j then j.earned=(j.earned or 0)+e0 end
b.weeksExp=(b.weeksExp or 0)+1
o.termWeeksLeft=m(0,o.termWeeksLeft-1)if o.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(b,h)
elseif o.termWeeksLeft==0 then
o.lastRunDay=-999
eV(b,j,c(false,'Your term as mayor is over. You may run again.'),c(false,'Mayor'))end
end
local function en(...)return(d.F[3045]or d.cold(3045,function()return d,aa,c,o,a,r,m end))(...)end
function o.pack()for h in pairs(o.old)do if r.Cities()[h]then o.ensureCityGov(h)end end
local dp,dW,dV,c5={},{},{},{}for h,A in pairs(o.fame)do if A~=0 then dp[#dp+1]=h..':'..A end end
for h,A in pairs(o.cityTax)do dW[#dW+1]=h..':'..A end
for h,A in pairs(o.treasury)do dV[#dV+1]=h..':'..A end
for h,A in pairs(o.approval)do c5[#c5+1]=h..':'..A end
return table.concat({o.mayorCid,o.termWeeksLeft,table.concat(dp,','),table.concat(dW,','),table.concat(dV,','),table.concat(c5,','),2
},'|')end
function o.unpack(_)o.fame,o.cityTax,o.treasury,o.approval={},{},{},{}o.mayorCid,o.termWeeksLeft,o.lastActionMsg=0,0,nil
o.acts,o.lastDecree,o.old={},{},{}
o.lastSpeechDay,o.lastAdsDay,o.lastRunDay=-9,-9,-999
if not _ or _==''then return end
local b={}for k in(_..'|'):gmatch('([^|]*)|')do b[#b+1]=k end
o.mayorCid=tonumber(b[1])or 0
o.termWeeksLeft=tonumber(b[2])or 0
local function cR(hJ,gv)
for ax in(hJ or''):gmatch('[^,]+')do
local p,A=ax:match('^(%d+):([%-%d]+)$')if p then gv[tonumber(p)]=tonumber(A)end
end
end
cR(b[3],o.fame);cR(b[4],o.cityTax)cR(b[5],o.treasury);cR(b[6],o.approval)if b[7]~='2'then o.old,o.treasury=o.treasury,{}end
end
a.Politics=o
d.reg('politics',{getFame=o.getFame,addFame=o.addFame,changeApproval=o.changeApproval,mayorSalary=o.mayorSalary,runForMayor=o.runForMayor,week_end=hG,city_mod=fZ,extra=function()
return{sp=o.lastSpeechDay,ad=o.lastAdsDay,run=o.lastRunDay,acts=o.acts,dec=o.lastDecree}end,setExtra=function(k)o.lastSpeechDay,o.lastAdsDay,o.lastRunDay=k.sp or-9,k.ad or-9,k.run or-999
o.acts,o.lastDecree=k.acts or{},k.dec or{}
if next(o.acts)and#r.Cities()>0 then aa.refresh()end
end,pack=o.pack,unpack=o.unpack,deal_cards=function(ae)if o.mayorCid>0 then
local h=o.mayorCid
local f=r.Cities()[h]local J,a3,aB=o.ensureCityGov(h)
ae[#ae+1]={c(false,'Mayor ')..(f and r.title(f)or'?')..': '..c(false,'treas ')..a.dollars(a3)..' · '..aB..'%',a.go('politics')}end
end,screens={mayor=en,politics=en},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=a.L,a.esc,a.unesc,a.roll
local r,aa,ab,n,aV=a.World,a.Civic,a.Know,a.Hero,a.Store
local function b6(k)return O(k*100+0.5)/100 end
local q={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function q.countryLaw(bJ)bJ=bJ or 1
local dM=(a.seed or 1)+bJ*97
local fQ=(dM%3)
local ga=(dM%4==0)local f3=L(4+(dM%6)+(a.year>=1970 and 1 or 0),2,10)return{country=bJ,betRule=fQ,debtArrest=ga,courtIndep=f3,}end
function q.localClinicState(h)local f=r.Cities()[h]if not f or f.ghost then return'none',c(false,'No clinic in settlement')end
local gS=ab.visited[h]or ab.get(h,'clinic')if not gS and r.S(a.hero)~=h and not a.debug then
return'unknown',c(false,'Not checked yet (ask locals or call)')end
local e9=f.services and f.services[3]
if not e9 then return'none',c(false,'No hospital here')end
if e9.open<=0 then return'closed',c(false,'Local hospital is closed')end
local ho=(f.d.care<=2)and(aI(h*13,(a.elapsed or 0)+77,100)<=45)if ho then return'full',c(false,'Hospital open, but no beds today')end
return'open',c(false,'Admissions open (doctor on duty)')end
function q.findNearestClinics(...)return(d.F[3046]or d.cold(3046,function()return a,r end))(...)end
function q.visitClinic(...)return(d.F[3047]or d.cold(3047,function()return d,q,n,ab,c,a end))(...)end
function q.charityVisit(...)return(d.F[3048]or d.cold(3048,function()return d,q,n,c,a end))(...)end
function q.availableCourse(...)return(d.F[3049]or d.cold(3049,function()return c,a,r end))(...)end
function q.findNearestSchools(...)return(d.F[3050]or d.cold(3050,function()return aa,q,a,r,m end))(...)end
function q.enroll(...)return(d.F[3051]or d.cold(3051,function()return d,q,c,a,r,m end))(...)end
function q.onJobQuit()local G,b=q.bond,a.person
if not G or not b then return end
local bm=m(1,E(G.fee*G.weeks/8))local eN=M(b.cash,bm)b.cash=b.cash-eN;b.rentDebt=b.rentDebt or 0
q.bond=nil
if q.course then q.course.sponsored=false end
a.log(c(false,'Study'),c(false,'Tuition bond broken: paid back $'..eN..'.'))end
local function eA(aS,j)local b=a.person
b.edu=m(b.edu or 1,aS.targetEdu)if b.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if aS.targetEdu>=4 then a.Odds.grow(6,100)end
end
q.course=nil
local aO=c(false,'Graduated: ')..aS.name..c(false,'. Intellect ')..b.stats[4]..'/10.'a.log(c(false,'Diploma'),aO)if j then j.stopReason=aO else a.err=aO end
end
function q.accrueLoanDays(S,el)if not S or S.principal<=0 or el<=0 then return 0 end
local aA=b6(S.principal*S.rate*el/365.0)S.accruedInt=b6((S.accruedInt or 0)+aA)return aA
end
function q.payLoan(...)return(d.F[3052]or d.cold(3052,function()return d,a,m,M,b6 end))(...)end
function q.creditLimit(...)return(d.F[3053]or d.cold(3053,function()return q,a,O,m end))(...)end
function q.finance(aX)
local cu=math.ceil(aX*0.4);local F=aX-cu
for J,ac in ipairs(q.loans)do if ac.kind=='biz'and ac.principal>0 then return nil,c(false,'Pay off the earlier business loan first.')end end
if a.person.traits and a.person.traits.record then return nil,c(false,'With a record the bank gives no business loan.')end
return cu,F,math.ceil(F*0.0075)end
function q.buyOnCredit(...)return(d.F[3054]or d.cold(3054,function()return q,a,r,m end))(...)end
local function hn(S,j)local Y,A
for F,e in ipairs(a.Biz.firms)do local k=a.Biz.liquidationValue(e);if not e.illegal and k>(A or 0)then Y,A=F,k end end
if not Y then return end
local aF,b=a.Biz.firms[Y].name,a.person
a.Biz.closeAndSellFirm(Y)
q.payLoan(S,M(b.cash,S.principal+S.accruedInt))if j then j.stopReason=c(false,'The bank sold your business for the debt: ')..aF..'.'end
end
function q.garnish(ah)local dO=0
for J,S in ipairs(q.loans)do
if S.principal>0 and(S.stage or 0)>=3 then
local k=M(O(ah/4),math.ceil(S.principal+S.accruedInt))if k>0 then
local z=M(S.accruedInt,k)S.accruedInt=b6(S.accruedInt-z)S.principal=m(0,b6(S.principal-(k-z)))dO=dO+k
end
break
end
end
return dO
end
function q.takeLoan(...)return(d.F[3055]or d.cold(3055,function()return d,q,c,a,r,O,m,b6 end))(...)end
function q.arrestChance(dd,fP)local hv=dd and dd.d and dd.d.safe or 5
local N=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return L((fP or 18)+hv*6-N,5,95)end
function q.mercy(dy)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{O(a.Odds.fame(dy.cid)/5),{false,'your name'}},{dy.hasLawyer and 22 or 0,{false,'the lawyer'}},{dy.speech or 0,{false,'your speech'}},{a.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*M(4,a.Prison and a.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function q.commitTheft(...)return(d.F[3056]or d.cold(3056,function()return d,q,ab,c,a,r,L,m end))(...)end
local d1={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
verdict={false,'Executed by sentence of the court'},work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function q.epitaph()local b=a.person
local g=d1[b.deathCause or'exhaustion']or d1.exhaustion
local dt=c(g[1],g[2])if a.ru and b.sex==2 then dt=dt:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return dt..', '..r.shortPlace(a.hero)..', '..n.age(b)..c(false,' y')
end
function q.lifeSummary()local b=a.person
local H={}local ds,Y=0,nil
ds=a.Items and#a.Items.allProps()or 0
for J,g in ipairs(ab.contacts)do if not Y or(g.trust or 0)>Y.trust then Y=g end end
H[#H+1]=c(false,'Lived in the game: ')..O((a.elapsed or 0)/365)..c(false,' y ')..((a.elapsed or 0)%365)..c(false,' d. Weeks worked: ')..(b.weeksExp or 0)..c(false,'.')
H[#H+1]=c(false,'Left behind: ')..a.dollars(b.cash)..(ds>0 and(c(false,', houses: ')..ds)or'')..((a.Biz and#a.Biz.firms>0)and(c(false,', firms: ')..#a.Biz.firms)or'')..'.'local b7,aP=0,0
for p,A in pairs(b.crafts or{})do if A>aP then b7,aP=p,A end end
if aP>0 then H[#H+1]=c(false,'Best craft: ')..n.craftName(b7)..' '..aP..'/100.'end
if Y and Y.trust>=30 then H[#H+1]=c(false,'Remembered by: ')..Y.name..'.'end
if a.Past then
local ao={}for z=2,#a.Past.life do local T=a.Past.life[z];if T[4]then ao[#ao+1]=T[2]..': '..T[3]end end
for z=m(1,#ao-2),#ao do H[#H+1]=ao[z]end
end
if a.Story and a.Story.epitaphLine then local N=a.Story.epitaphLine();if N then H[#H+1]=N end end
return H
end
function q.checkDeathBio()local b=a.person
if b and not b.alive and not q.bioSaved then
q.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;b.job=nil end
local h3=n.birthYear(b)..'–'..a.year
local er=q.epitaph()local gH=table.concat(n.bioLines(b),'\n')..'\n'..table.concat(q.lifeSummary(),'\n')..'\n'..er
if aV then aV.saveCompletedBio(b.name,h3,er,gH)end
a.dirty=true
a.screen='bio_end'end
end
local function hg(b,j)if q.recovery then
q.recovery.daysLeft=q.recovery.daysLeft-1
n.heal(b,3)if q.recovery.daysLeft<=0 then
b.illness=0
q.recovery=nil
end
end
local aS=q.course
local cy=a.weekday()if aS and cy>=2 and cy<=4 and q.prisonDays<=0 then
if(a.hour or 16)<18 and b.energy>=14 and r.S(a.hero)==aS.cid then
b.energy=m(0,b.energy-10)aS.classesDone=aS.classesDone+1
if aS.classesDone>=aS.classesNeed then eA(aS,j)end
else
aS.missed=(aS.missed or 0)+1
end
end
local f6=r.C(a.hero)for J,S in ipairs(q.loans)do
if S.principal>0 then
q.accrueLoanDays(S,1)if(a.elapsed or 0)>=S.nextDueDay then
S.nextDueDay=(a.elapsed or 0)+7
if b.cash>=S.weeklyPay then
q.payLoan(S,M(S.principal+S.accruedInt,S.weeklyPay))
else
local g5=f6==S.country
S.stage=(S.stage or 0)+1
if S.stage>=4 and S.kind=='biz'then hn(S,j)elseif S.stage==1 and j then
j.stopReason=c(false,'Loan payment overdue: $')..S.weeklyPay..'.'elseif S.stage==3 and j then
j.stopReason=c(false,'The bank will take a quarter of your wages.')elseif S.stage==4 and j then
j.stopReason=c(false,'Court debt judgment issued')elseif S.stage>=5 and g5 and S.kind~='family'and q.countryLaw(S.country).debtArrest and q.prisonDays==0 then
q.prisonDays=7;S.stage=2
if a.Prison then a.Prison.enter(7)end
if j then j.stopReason=c(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
if q.prisonDays>0 then a.Code.day(b,j);if not b.alive then return end
else q.hearing(b,j)end
if q.prisonDays>0 then
q.prisonDays=q.prisonDays-1
q.servedDays=(q.servedDays or 0)+1
b.stress=L((b.stress or 0)+2,0,100)if q.prisonDays==0 then
a.log(c(false,'Court'),c(false,'Sentence served, you are free.'))
if j then j.stopReason=c(false,'Sentence served, you are free.')end
end
end
q.checkDeathBio()end
local function gl(...)return(d.F[3057]or d.cold(3057,function()return d,q,n,c,a,r,m end))(...)end
local function hk(u)return string.format('%.1f%%',u*100)end
local function dk(...)return(d.F[3058]or d.cold(3058,function()return d,q,n,ab,c,a,r,O,eA,m,M,hk end))(...)end
local function gg()local b=a.person
if not b then a.screen='start';return end
a.header(c(false,'A life has ended'))a.bold(16,92,b.name,448,30)a.text(16,134,n.birthYear(b)..'–'..a.year,448,22)local B=a.wrap((q.epitaph()..'.'):gsub('%.%.$','.')..(b.deathNote and' '..b.deathNote or''),172,444,26)+8
a.line(14,B,466,B);B=B+10
for J,N in ipairs(q.lifeSummary())do B=a.wrap(N,B,444,26)+8 end
local eH=n.bioLines(b)local eD=a.Family and#a.Family.next()or 0
for z=1,#eH do if B<(eD>0 and 420 or 500)then B=a.wrap(eH[z],B,444,22,2)+6 end end
if eD>0 then a.btn(8,496,464,64,c(false,'Go on: who is next?'),a.go('heir'))end
a.btn(8,568,464,64,c(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,228,58,c(false,'The evening paper'),a.go('obit'))a.btn(244,640,228,58,c(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)
a.btn(8,706,464,58,c(false,'Main screen'),function()a.inGame=false;a.screen='start'end)end
function q.pack()local g=q.course
local cj=g and table.concat({g.targetEdu,g.cid,aC(g.name),g.classesNeed,g.classesDone,g.missed,g.sponsored and 1 or 0},':')or''
local af={}for J,ac in ipairs(q.loans)do
af[#af+1]=table.concat({ac.id,ac.country,string.format('%.2f',ac.principal),string.format('%.4f',ac.rate),string.format('%.2f',ac.accruedInt),ac.weeklyPay,ac.nextDueDay,ac.stage,ac.kind},':')end
return q.prisonDays..'|'..cj..'|'..table.concat(af,',')
end
function q.unpack(_)q.course,q.loans,q.legalCase,q.recovery,q.prisonDays,q.bioSaved=nil,{},nil,nil,0,false
q.bond,q.charityDay,q.lastSelfStudyDay,q.visitDay,q.servedDays=nil,-99,-1,nil,0
if not _ or _==''then return end
local hl,ci,gX=_:match('^(%d+)|([^|]*)|(.*)$')q.prisonDays=tonumber(hl)or 0
if ci and ci~=''then
local fc,h,bq,f0,fW,dC,hF=ci:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if fc then
q.course={targetEdu=tonumber(fc),cid=tonumber(h),name=aD(bq),classesNeed=tonumber(f0),classesDone=tonumber(fW),missed=tonumber(dC),sponsored=hF=='1'}
end
end
for ax in(gX or''):gmatch('[^,]+')do
local Q,f1,bQ,hs,fK,h1,dD,aq,gR=ax:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if Q then
q.loans[#q.loans+1]={id=tonumber(Q),country=tonumber(f1),principal=tonumber(bQ),rate=tonumber(hs),
accruedInt=tonumber(fK),weeklyPay=tonumber(h1),nextDueDay=tonumber(dD),stage=tonumber(aq),kind=gR}end
end
end
a.EduLaw=q
d.reg('edu_law',{countryLaw=q.countryLaw,arrestChance=q.arrestChance,accrueLoanDays=q.accrueLoanDays,payLoan=q.payLoan,
checkDeathBio=q.checkDeathBio,day_step=hg,week_end=function()local G=q.bond
if G and a.Jobs and a.Jobs.current then
G.weeks=G.weeks-1
if G.weeks<=0 then q.bond=nil end
end
end,extra=function()local g=q.course
return{lc=q.legalCase,rec=q.recovery,bond=q.bond,ch=q.charityDay,st=q.lastSelfStudyDay,
v=q.visitDay,sd=q.servedDays,bio=q.bioSaved,fee=g and g.fee}end,setExtra=function(k)q.legalCase,q.recovery,q.bond=k.lc,k.rec,k.bond
q.charityDay,q.lastSelfStudyDay,q.visitDay,q.servedDays=k.ch or-99,k.st or-1,k.v,k.sd or 0
q.bioSaved=k.bio or false
if q.course then q.course.fee=k.fee or 40 end
end,pack=q.pack,unpack=q.unpack,deal_cards=function(ae)for J,ac in ipairs(q.loans)do
if ac.principal>0 then
ae[#ae+1]={c(false,'Loan: ')..a.dollars(math.ceil(ac.principal+ac.accruedInt)),function()a.open('bank',1)end}
break
end
end
if q.course then
ae[#ae+1]={c(false,'Course: ')..q.course.classesDone..'/'..q.course.classesNeed,function()a.open('edu_law',1)end}end
if q.legalCase then
ae[#ae+1]={c(false,'Court in ')..m(0,q.legalCase.dueDay-(a.elapsed or 0))..c(false,' d: ')..q.legalCase.charge,function()a.open('law',1)end}
end
end,screens={clinic=gl,edu_law=function()dk(1)end,bank=function()dk(2)end,law=function()dk(3)end,bio_end=gg,},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD=a.L,a.esc,a.unesc
local r,aa=a.World,a.Civic
local ay={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local c3={1,1,2,10,40,1,1,2,10}local c_={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local fu={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local cD={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local fB={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local fA={'Discount (volume)','Market price','Premium (margin)'}local w={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=ay,SIZE=c3,
}function w.size(e)return c3[e.fmt]or 1 end
function w.start(ez)local I=ay[ez]local F=I[5]*I[6]*I[7]*(ez==9 and 4 or 1)+I[12]*34+20
local N=F>=10000 and 1000 or F>=1000 and 100 or 10
return E(F/N)*N
end
function w.debtLimit(e)return e.illegal and 55 or m(55,E(w.start(e.fmt)*0.4))end
function w.retail(e)return e.fmt<=2 or e.fmt==9 end
local function bx(e)return a.Plant and a.Plant.has(e)end
function w.branchDef(cd)return c_[cd or 1]or c_[1]end
function w.branchName(cd)local G=w.branchDef(cd);return c(G[2],G[3])end
function w.rawName(cd)local G=w.branchDef(cd);return c(G[4],G[5])end
function w.activeProductsLine(e)if e.illegal then return c(false,'Shadow operations')end
if bx(e)then return a.Plant.line(e)end
local G=w.branchDef(e.prof or 1)local ap=a.ru and G[6]or G[7]local W=L(e.level or 1,1,3)local H={}for z=1,W do H[#H+1]=ap[z]end
return table.concat(H,' + ')end
function w.nextWorkshopProduct(e)local G=w.branchDef(e.prof or 1)local ap=a.ru and G[6]or G[7]local cr=(e.level or 1)+1
return ap[cr]or c(false,'Line modernization')end
function w.optimalStaff(e)if bx(e)then return a.Plant.stats(e).slots end
local I=ay[e.fmt]or ay[1]return m(1,I[5]*(e.level or 1))end
function w.weekNeed(e)if bx(e)then return O(a.Plant.stats(e).cap)end
return w.optimalStaff(e)*ay[e.fmt][6]end
function w.workerWeeklyWage(e)local f=r.Cities()[e.cid]return L(E((aa.meanWeeklyWage(f)or 34)*0.68),14,60)
end
function w.cityProducesBranch(...)return(d.F[3059]or d.cold(3059,function()return w,c,r,M end))(...)end
function w.scanSupplyChain(...)return(d.F[3060]or d.cold(3060,function()return w,r end))(...)end
function w.effectiveSupplyCosts(e)
local D,G,g=w.supplyBase(e)if bx(e)then D=m(1,E(D*a.Plant.stats(e).raw*10)/10)end
return D,G,g
end
function w.supplyBase(...)return(d.F[3061]or d.cold(3061,function()return w,ay,c,cD,c3,a,r,m,E end))(...)end
function w.hasFirmIn(h)for J,e in ipairs(w.firms)do if e.cid==h and e.cond>0 then return true end end
return false
end
function w.raidRiskPct(e)if not e or not e.illegal or e.conserved or e.cond<=0 then return 0 end
return(a.Ward.raid(e))end
function w.listManagerCandidates(h,e)local ao=(e and w.size(e)or 1)^0.6
local H={}for bF=1,3 do
local cp=cD[bF]local bq=aa.mayor({originId=h*19+bF*11})H[bF]={tier=bF,name=bq,role=c(cp[2],cp[3]),exp=cp[4],salary=E(cp[5]*ao),maxShops=cp[8],
}end
return H
end
function w.hireManager(e,aJ)if not e then return false end
return d.tx(function()if not aJ then
e.hasManager=false;e.mgrTier=0;e.mgrName='';e.mgrPay=0
else
e.hasManager=true;e.mgrTier=aJ.tier;e.mgrName=aJ.name;e.mgrPay=aJ.salary
a.log(c(false,'Staff'),c(false,'Hired manager '..aJ.name))end
return true
end)end
function w.openNew(...)return(d.F[3062]or d.cold(3062,function()return d,w,ay,c,a,r,L,m,E end))(...)end
function w.acquireExisting(...)return(d.F[3063]or d.cold(3063,function()return d,w,aa,ay,fu,c,a,r,m,E end))(...)end
function w.upgradeCost(e)local I=ay[e.fmt]or ay[1]return E(I[4]*0.60*(e.level or 1))
end
function w.upgradeFirm(...)return(d.F[3064]or d.cold(3064,function()return d,w,c,a,bx,M end))(...)end
function w.liquidationValue(e)if not e then return 0 end
local I=ay[e.fmt]or ay[1]local gB=E(I[4]*(1+((e.level or 1)-1)*0.4)*(m(0,e.cond)/10.0)*0.55)local hI=E((e.stock or 0)*(e.unitCost or 2)*0.8)return m(0,(e.cash or 0)+hI+gB)
end
function w.closeAndSellFirm(...)return(d.F[3065]or d.cold(3065,function()return d,w,c,a,L,m end))(...)end
function w.transferCash(e,bK)local b=a.person
if not e or not b or bK==0 then return false end
if bK>0 and b.cash<bK then return false,c(false,'Not enough personal cash')end
if bK<0 and e.cash<(-bK)then return false,c(false,'Not enough firm cash')end
return d.tx(function()b.cash=b.cash-bK
e.cash=e.cash+bK
return true
end)end
function w.buyBatch(e,bR)
if not e or e.cond<=0 or bR<=0 then return false end
local ff=(e.supplyMode or 0)==0 and e.unitCost or select(1,w.effectiveSupplyCosts(e))local aX=E(bR*ff)if e.cash<aX then return false,c(false,'Firm cash needed: ')..a.dollars(aX)end
return d.tx(function()e.cash=e.cash-aX
e.unitCost=ff
e.stock=(e.stock or 0)+bR
return true
end)end
function w.payFrom(e,bj)local b=a.person
local D=L(e.cash,0,bj);e.cash=e.cash-D;bj=bj-D
local G=L(b.cash,0,bj);b.cash=b.cash-G;bj=bj-G
e.cash=e.cash-bj
end
local da
local function g_(...)return(d.F[3066]or d.cold(3066,function()return w,cD,a,da,bx,E end))(...)end
da=function(...)return(d.F[3067]or d.cold(3067,function()return d,w,c,a,m end))(...)end
function w.bankrupt(e,j)e.cond=0;e.stock=0;e.conserved=true
e.lastEvent=c(false,'"'..e.name..'" went bankrupt.')a.log(c(false,'Bankrupt'),e.lastEvent)
if j then j.stopReason=e.lastEvent end
end
function w.reopen(e)return 30*w.size(e)end
function w.setConserved(...)return(d.F[3068]or d.cold(3068,function()return d,w,c,a end))(...)end
function w.repairCost(e)return m(8,E((ay[e.fmt]or ay[1])[4]*0.05))end
function w.repair(e)local b,g=a.person,w.repairCost(e)if e.cond>=10 then return false,c(false,'The equipment is fine.')end
if b.cash+m(0,e.cash)<g then return false,c(false,'You need ')..a.dollars(g)end
return d.tx(function()w.payFrom(e,g);e.cond=M(10,e.cond+2);return true end)end
function w.stepFirmWeek(...)return(d.F[3069]or d.cold(3069,function()return w,ay,c,cD,a,r,bx,O,m,g_,M,E end))(...)end
function w.equity(e)return(e.cash or 0)+(e.stock or 0)*(e.unitCost or 0)end
function w.getOwnedOverride(h,p,hU)for J,e in ipairs(w.firms)do
if e.cid==h and e.acqK==p and e.acqU==hU and e.cond>0 then
return{annualSales=(e.lastSales or 0)*312,condition=e.cond}
end
end
return nil
end
function w.getNewFirmsCityDelta(h,f2)local dl,dm=0,0
for J,e in ipairs(w.firms)do
if e.cid==h and e.acqK==0 and not e.illegal and not e.conserved and e.cond>0 then
local d7=(e.lastSales or 0)*312
dl=dl+d7
dm=dm+O(d7*(f2 or 5)/100)end
end
return dl,dm
end
local function fd(a6)return function()local dG,V=a6();a.err=not dG and V or nil end end
local function gk(...)return(d.F[3070]or d.cold(3070,function()return d,c_,w,ay,c,fA,fB,a,r,bx,L,O,m,M,E,fd end))(...)end
function w.credit(...)return(d.F[3071]or d.cold(3071,function()return d,c,a end))(...)end
local function gj(...)return(d.F[3072]or d.cold(3072,function()return w,c,a end))(...)end
local function gh(...)return(d.F[3073]or d.cold(3073,function()return d,w,c,a,m,E,fd end))(...)end
local function gi()local aE=w.pendingEvent
if not aE then a.screen=#w.firms>0 and'business'or'place';return end
a.header(aE.title)local B=a.wrap(aE.desc,80,444,26)for z,cs in ipairs(aE.opts)do
a.btn(8,m(230,B+22)+(z-1)*84,464,74,cs[1],function()cs[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
end)end
end
function w.grow(e)local I,a_=ay[e.fmt]or ay[1],w.size(e)
e.unitCost,e.sellPrice,e.delivery,e.upkeep=I[7],I[8],I[10],I[11]if e.rent>0 then e.rent=I[9]end
e.workers,e.stock,e.cash,e.mgrPay=e.workers*a_,e.stock*a_,e.cash*a_,E((e.mgrPay or 0)*a_^0.6)e.lastSales,e.lastProfit,e.reserve=e.lastSales*a_,e.lastProfit*a_,w.start(e.fmt)
end
function w.pack()local H={}for J,e in ipairs(w.firms)do
H[#H+1]=table.concat({e.id,e.cid,e.fmt,aC(e.name),e.cash,e.stock,e.unitCost,e.sellPrice,e.rent,e.delivery,e.upkeep,e.taxPct,e.workers,e.hasManager and 1 or 0,e.conserved and 1 or 0,e.cond,e.acqK,e.acqU,e.lastSales,e.lastProfit,
e.level or 1,e.illegal and 1 or 0,e.prof or 1,e.priceMode or 2,e.supplyMode or 1,e.mgrTier or 0,aC(e.mgrName or''),e.mgrPay or 0,e.autoDiv and 1 or 0,e.reserve or w.start(e.fmt)},':')end
return w.nextId..'|'..table.concat(H,';')end
function w.unpack(_)w.firms,w.nextId,w.pendingEvent={},1,nil
if not _ or _==''then return end
local ha,dq=_:match('^(%d+)|(.*)$')w.nextId=tonumber(ha)or 1
for ax in(dq or''):gmatch('[^;]+')do
local b={}for k in(ax..':'):gmatch('([^:]*):')do b[#b+1]=k end
if#b>=20 then
w.firms[#w.firms+1]={id=tonumber(b[1]),cid=tonumber(b[2]),fmt=tonumber(b[3]),name=aD(b[4]),
cash=tonumber(b[5]),stock=tonumber(b[6]),unitCost=tonumber(b[7]),sellPrice=tonumber(b[8]),rent=tonumber(b[9]),delivery=tonumber(b[10]),upkeep=tonumber(b[11]),taxPct=tonumber(b[12]),workers=tonumber(b[13]),hasManager=b[14]=='1',conserved=b[15]=='1',
cond=tonumber(b[16]),acqK=tonumber(b[17]),acqU=tonumber(b[18]),lastSales=tonumber(b[19]),lastProfit=tonumber(b[20]),level=tonumber(b[21])or 1,illegal=b[22]=='1',prof=tonumber(b[23])or 1,priceMode=tonumber(b[24])or 2,supplyMode=tonumber(b[25])or 1,
mgrTier=tonumber(b[26])or 0,mgrName=aD(b[27]or''),mgrPay=tonumber(b[28])or 0,autoDiv=b[29]=='1',reserve=tonumber(b[30]),lastEvent='',}end
end
end
a.Biz=w
d.reg('business',{hasFirmIn=w.hasFirmIn,stepFirmWeek=w.stepFirmWeek,upgradeFirm=w.upgradeFirm,
scanSupplyChain=w.scanSupplyChain,getOwnedOverride=w.getOwnedOverride,getNewFirmsCityDelta=w.getNewFirmsCityDelta,week_end=function(J,j)for J,e in ipairs(w.firms)do w.stepFirmWeek(e,nil,j)end
end,extra=function()local es={}for J,e in ipairs(w.firms)do es[e.id]={b=e.boost,i=e.idle,r=e.rest,w=e.wear,e=e.lastEvent,d=e.deal,a=e.age}end
local aE=w.pendingEvent
return{z=1,f=es,ek=aE and aE.kind,ef=aE and aE.firmId,sel=w.selIdx}end,setExtra=function(k)w.selIdx=k.sel or 1
for J,e in ipairs(w.firms)do
if not k.z then w.grow(e)end
local D=k.f and k.f[e.id]if D then e.boost,e.idle,e.rest,e.wear,e.lastEvent,e.deal,e.age=D.b,D.i,D.r,D.w,D.e or'',D.d,D.a end
if k.ek and e.id==k.ef then w.pendingEvent=da(e,k.ek);w.pendingEvent.kind=k.ek end
end
end,pack=w.pack,unpack=w.unpack,deal_cards=function(ae)if#w.firms>0 then
local e=w.firms[1]ae[#ae+1]={e.name..': '..c(false,'cash ')..a.dollars(e.cash)..' ('..(e.lastProfit>=0 and'+'or'')..a.dollars(e.lastProfit)..c(false,' a week)'),
function()a.open('business',1)end}end
end,screens={business=gk,biz_mgr=gj,biz_cash=gh,biz_event=gi,},})
end
do
local a=d.V
local O,M,m,E,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aC,aD,aI=a.L,a.esc,a.unesc,a.roll
local r,aa,ab,n=a.World,a.Civic,a.Know,a.Hero
local fE={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local fD={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local l={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function l.rankTitle()return(a.ru and fE or fD)[l.rank or 0]end
function l.placeBet(...)return(d.F[3074]or d.cold(3074,function()return d,c,l,a,M end))(...)end
function l.settleBet(...)return(d.F[3075]or d.cold(3075,function()return d,c,l,a,E end))(...)end
function l.openBookie(...)return(d.F[3076]or d.cold(3076,function()return d,c,l,a end))(...)end
function l.createPrivateLoan(...)return(d.F[3077]or d.cold(3077,function()return d,c,l,a end))(...)end
function l.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function l.applyContractPayment(...)return(d.F[3078]or d.cold(3078,function()return d,c,a,m,M end))(...)end
function l.resolveOverdue(...)return(d.F[4001]or d.cold(4001,function()return d,ab,c,l,a,r,O,M end))(...)end
function l.orgCitiesInCountry(bJ)local ap={}for h,g in ipairs(r.Cities())do
if not g.ghost and g.country==bJ and g.class>=2 then ap[#ap+1]=h end
end
if#ap==0 then
for h,g in ipairs(r.Cities())do if not g.ghost and g.country==bJ then ap[#ap+1]=h end end
end
return ap
end
function l.joinOrganization(h)if l.rank>0 then return false end
return d.tx(function()l.rank=1;l.orgCid=h;l.endorsements=0
return true
end)end
l.NEED={2,5,9}function l.canPromote()local aj=l.NEED[l.rank]if not aj then return false,c(false,'No higher rank.')end
if l.endorsements<aj then return false,c(false,'Missions needed: ')..aj..c(false,', done ')..l.endorsements end
return true
end
function l.promoteRank(...)return(d.F[4002]or d.cold(4002,function()return d,c,l,a,r,O end))(...)end
function l.runUnionVote(hZ,hY)if l.rank<4 then return false end
return d.tx(function()if hZ>=hY then
return true,'kept'else
l.orgTreasury=0
l.rank=3
return true,'transferred'end
end)end
function l.removeDeadNpc(dE)
l.deadNpcs[dE]=true;if a.Owner then a.Owner.bury(dE)end
for z=#ab.contacts,1,-1 do
if ab.contacts[z].name==dE then table.remove(ab.contacts,z)end
end
end
function l.startMission(h)if l.mission and l.mission.stage~='done'then return false end
l.lastMissionDay=a.elapsed or 0
local a2=aa.mayor({originId=h*19+3})if l.deadNpcs[a2]then a2=a2..' II'end
return d.tx(function()l.mission={id=(a.txSeq or 0)+1,cid=h,targetNpc=a2,reward=55+l.rank*15,stage='conflict',outcome='',
}return true,l.mission
end)end
function l.resolveMission(...)return(d.F[4003]or d.cold(4003,function()return d,n,c,l,a,r,L,O,m,aI end))(...)end
local function hH(b,j)
for J,G in ipairs(l.bets)do
if G.status=='open'and(a.elapsed or 0)>=G.matchDay then l.settleBet(G)end
end
l.betNet4w=O((l.betNet4w or 0)*0.75)for J,g in ipairs(l.contracts)do
if g.status=='active'then
l.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+a.rollHero(10)local ah=M(g.partyCash,12,g.principal+g.interestAcc)if ah>0 and a.rollHero(100)<=75 then
l.applyContractPayment(g,ah)if j then j.earned=(j.earned or 0)+ah end
end
elseif(a.elapsed or 0)>=g.dueDay then
local bm=M(g.principal+g.interestAcc,m(10,O((g.principal+g.interestAcc)*0.25)))g.dueDay=(a.elapsed or 0)+7
if b.cash>=bm then l.applyContractPayment(g,bm)else
g.late=(g.late or 0)+1
b.stress=L((b.stress or 0)+10,0,100)local aO
if g.late>=3 and a.rollHero(100)<=60 then
b.health=m(5,b.health-18);g.interestAcc=g.interestAcc+6
aO=c(false,'The lenders came in person: you were beaten and $6 was added.')else
aO=c(false,'Private debt is overdue: $')..bm..c(false,' due, no money.')
end
a.log(c(false,'Debt'),aO)if j then j.stopReason=aO end
end
end
end
end
for p=#l.contracts,1,-1 do if l.contracts[p].status~='active'then table.remove(l.contracts,p)end end
if l.rank>=2 and b.alive then
local b0=l.rank==2 and 12 or l.rank==3 and 30 or 70
b.cash=b.cash+b0;l.orgTreasury=l.orgTreasury+b0
if j then j.earned=(j.earned or 0)+b0 end
local bg=O((a.elapsed or 0)/7)if l.rank==4 and bg-(l.lastVoteWeek or 0)>=(d.cfg.mafiaTermWeeks or 13)then
l.lastVoteWeek=bg
local f=r.Cities()[l.orgCid]
local F=m(2,#l.orgCitiesInCountry(f and f.country or 1))local cT=0
for J=1,F do if a.rollHero(100)<=52+M(20,l.endorsements)then cT=cT+1 end end
local J,bu=l.runUnionVote(cT,F-cT)local aO=bu=='kept'and c(false,'The union confirmed you as country boss.')or c(false,'The union chose another boss. The treasury went to the successor.')
a.log(c(false,'Union'),aO)if j then j.stopReason=aO end
end
end
end
local function gs(...)return(d.F[4004]or d.cold(4004,function()return d,ab,c,l,a,r,m,M end))(...)end
function l.pack()local c9,cj,di={},{},{}for J,G in ipairs(l.bets)do
c9[#c9+1]=table.concat({G.id,G.cid,G.stake,G.odds10,G.matchDay,G.status},':')end
for J,g in ipairs(l.contracts)do
cj[#cj+1]=table.concat({g.id,g.role,aC(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for p in pairs(l.deadNpcs)do di[#di+1]=aC(p)end
local V=l.mission
local dC=V and table.concat({V.id,V.cid,aC(V.targetNpc),V.reward,V.stage,aC(V.outcome or'')},':')or''return table.concat({l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil
},':')..'|'..table.concat(c9,',')..'|'..table.concat(cj,',')..'|'..table.concat(di,',')..'|'..dC
end
function l.unpack(_)l.bets,l.contracts,l.deadNpcs,l.mission={},{},{},nil
l.bookie,l.lastVoteWeek,l.lastMissionDay,l.lastEveningDay,l.lastBetMsg,l.betSeq=nil,0,-99,-1,nil,0
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=1,0,0,0,0,0,0
if not _ or _==''then return end
local eE,fS,ci,gf,dB=_:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if eE then
local D={}for k in(eE..':'):gmatch('([^:]*):')do D[#D+1]=tonumber(k)or 0 end
l.nextCid,l.rank,l.orgCid,l.endorsements,l.orgTreasury,l.betNet4w,l.selfBanUntil=D[1],D[2],D[3],D[4],D[5],D[6],D[7]end
for ax in(fS or''):gmatch('[^,]+')do
local Q,h,aq,hd,g0,hL=ax:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if Q then l.bets[#l.bets+1]={id=tonumber(Q),cid=tonumber(h),stake=tonumber(aq),odds10=tonumber(hd),matchDay=tonumber(g0),status=hL}end
end
for ax in(ci or''):gmatch('[^,]+')do
local b={};for k in(ax..':'):gmatch('([^:]*):')do b[#b+1]=k end
if#b>=10 then
l.contracts[#l.contracts+1]={id=tonumber(b[1]),role=b[2],party=aD(b[3]),cid=tonumber(b[4]),principal=tonumber(b[5]),interestAcc=tonumber(b[6]),wkFee=tonumber(b[7]),dueDay=tonumber(b[8]),partyCash=tonumber(b[9]),status=b[10],}end
end
for ax in(gf or''):gmatch('[^,]+')do l.deadNpcs[aD(ax)]=true end
if dB and dB~=''then
local b={};for k in(dB..':'):gmatch('([^:]*):')do b[#b+1]=k end
if#b>=6 then
l.mission={id=tonumber(b[1]),cid=tonumber(b[2]),targetNpc=aD(b[3]),reward=tonumber(b[4]),stage=b[5],outcome=aD(b[6])}
end
end
end
a.Under=l
d.reg('underworld',{placeBet=l.placeBet,settleBet=l.settleBet,createPrivateLoan=l.createPrivateLoan,accrueContractWeek=l.accrueContractWeek,applyContractPayment=l.applyContractPayment,promoteRank=l.promoteRank,
runUnionVote=l.runUnionVote,startMission=l.startMission,resolveMission=l.resolveMission,morning=function(b,j)if l.mission and l.mission.stage~='done'and j then
j.stopReason=c(false,'Dangerous mission requires your decision!')
end
end,week_end=hH,extra=function()local eG={}for J,g in ipairs(l.contracts)do if(g.late or 0)~=0 then eG[g.id]=g.late end end
return{b=l.bookie,v=l.lastVoteWeek,m=l.lastMissionDay,e=l.lastEveningDay,s=l.betSeq,late=eG}
end,setExtra=function(k)l.bookie,l.lastVoteWeek,l.lastMissionDay=k.b,k.v or 0,k.m or-99
l.lastEveningDay,l.betSeq=k.e or-1,k.s or 0
for J,g in ipairs(l.contracts)do g.late=k.late and k.late[g.id]or 0 end
end,pack=l.pack,unpack=l.unpack,
deal_cards=function(ae)for J,g in ipairs(l.contracts)do
if g.status=='active'then
ae[#ae+1]={c(false,'Contract #')..g.id..': $'..(g.principal+g.interestAcc),function()a.open('underworld',2)end}break
end
end
if l.mission and l.mission.stage~='done'then
ae[#ae+1]={c(false,'URGENT: Dangerous mission'),function()a.open('underworld',3)end}end
end,screens={underworld=gs},})
end

end