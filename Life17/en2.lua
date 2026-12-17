return function()
local d=L17
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,au,ax=b.L,b.esc,b.unesc
local l=b.World
local D={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function fc(fm)
if not fm then return''end
local E={}for q,f in pairs(fm)do
E[#E+1]=table.concat({au(q),au(tostring(f.val or'')),f.obsDay or 0,f.gotDay or 0,au(f.src or''),f.conf or 1,au(tostring(f.oldVal or'')),f.oldDay or 0},'~')end
return table.concat(E,'\n')end
local function gp(V)
local E={}if not V or V==''then return E end
for hf in V:gmatch('[^\n]+')do
local a={}for aN in(hf..'~'):gmatch('([^~]*)~')do a[#a+1]=aN end
if a[1]and a[1]~=''then
E[ax(a[1])]={val=ax(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=ax(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and ax(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return E
end
function D.ensureCity(g)if not g or g<=0 then return nil end
if D.activeCid==g and D.facts[g]then return D.facts[g]end
if D.activeCid and D.facts[D.activeCid]and b.Store then
b.Store.writeCityNotes(D.activeCid,fc(D.facts[D.activeCid]))D.facts[D.activeCid]=nil
end
D.activeCid=g
local V=b.Store and b.Store.readCityNotes(g)or nil
D.facts[g]=gp(V)return D.facts[g]end
function D.record(g,c0,d0,h0,gb,cr)local bW=D.ensureCity(g)if not bW then return end
local ay=bW[c0]local em=gb and 2 or 1
local eW=b.elapsed or 0
cr=cr or eW
if ay then
if ay.conf==2 and em<2 and cr<=ay.obsDay then
ay.oldVal=tostring(d0);ay.oldDay=cr
return
end
if tostring(ay.val)~=tostring(d0)then
ay.oldVal=ay.val;ay.oldDay=ay.obsDay
end
end
bW[c0]={val=tostring(d0),obsDay=cr,gotDay=eW,
src=h0 or c(false,'in person'),conf=em,oldVal=ay and ay.oldVal or nil,oldDay=ay and ay.oldDay or 0,}b.dirty=true
end
function D.get(g,c0)local bW=D.ensureCity(g)return bW and bW[c0]or nil
end
function D.isStale(ey,eP)if not ey then return true end
local ag=(b.elapsed or 0)-(ey.obsDay or 0)local he=eP=='vacancy'and d.cfg.vacancyFreshDays or eP=='price'and d.cfg.priceFreshDays or 30
return ag>he
end
function D.onArrive(g)if not g or g<=0 then return end
if not D.visited[g]then D.visited[g]=b.elapsed or 0 end
D.seenDay[g]=b.elapsed or 0
D.ensureCity(g)end
function D.level(g)local e=g and l.Cities()[g]if not e then return 0 end
if D.visited[g]or l.S(b.hero)==g or(b.year or 1932)>=1990 then return 2 end
if D.seenDay[g]or(b.year or 1932)>=1920 then return 1 end
if e.country==l.C(b.hero)or(e.pop or 0)>=18000 or(e.class or 1)>=3 then return 1 end
local cC=l.Countries()if cC[e.country]and cC[e.country].cap==g then return 1 end
if b.hero and e.cells and e.cells[1]then
local dy,g4=l.xy(b.hero);local ch,ci=l.xy(e.cells[1])
if(math.abs(dy-ch)+math.abs(g4-ci))<=20 then return 1 end
end
return 0
end
function D.approxPop(e,ap)if not e or e.ghost then return c(false,'deserted')end
local a=e.pop or 0
if(ap or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..c(false,'M')end
if a>=1000 then
local q=y(a/100)/10
local M=(q==Q(q))and tostring(Q(q))or string.format('%.1f',q)return M..c(false,'k')end
return a..c(false,' pop.')elseif ap==1 then
if a>=1000000 then return'~'..y(a/1000000)..c(false,'M')elseif a>=90000 then return'~'..(y(a/10000)*10)..c(false,'k')
elseif a>=10000 then return'~'..(y(a/5000)*5)..c(false,'k')elseif a>=1500 then return'~'..m(2,y(a/1000))..c(false,'k')else return c(false,'<1.5k')end
end
return a>=15000 and c(false,'large')or c(false,'small')end
function D.publicSummary(g)
local e=g and l.Cities()[g]if not e then return nil end
local aa=b.Civic
local ap=D.level(g)local cv=D.approxPop(e,ap)local aY=aa and aa.econState and aa.econState(e)or{id='stable',tag=c(false,'Normal'),desc=''}local eQ=e.ghost and c(false,'Ruins')or e.class==1 and c(false,'Village')or c(false,'City')
local gY=e.ghost and c(false,'Ruins')or e.class==1 and c(false,'Village')or e.class>=3 and c(false,'Major city')or c(false,'Town')if e.ghost then
return{lvl=ap,popStr=cv,econTag=aY.tag,mapSub=eQ..' · '..cv,lines={c(false,'Once inhabited, the settlement now stands deserted.'),
c(false,'Clinics, shops and schools are closed.'),}}end
local eI=e.services and e.services[3]and e.services[3].open>0
local eL=e.services and e.services[2]and e.services[2].open>0
local eH=(e.class or 1)>=2
local g1=e.services and e.services[1]and e.services[1].open>0
local bs={}if eI then bs[#bs+1]=c(false,'Clinic')end
if eL then bs[#bs+1]=c(false,'Uni')elseif eH then bs[#bs+1]=c(false,'College')end
if e.station then bs[#bs+1]=c(false,'Rail')end
local c2=aa and aa.meanWeeklyWage and aa.meanWeeklyWage(e)or 28
local fT=y(c2*(aY.mult or 1.0))local hg=gY..' ('..cv..c(false,' pop.). ')..(aY.desc or'')..(ap>=1 and(c(false,' Avg pay: ~$')..fT..c(false,'/wk.'))or'')local gs=eI and c(false,'Healthcare: hospital is open with doctors on duty.')
or(e.services and e.services[3])and c(false,'Healthcare: local hospital is currently closed.')or c(false,'Healthcare: no hospital here — locals travel to nearby towns.')
local gM=eL and c(false,'Education: has school, college, and a University!')or eH and c(false,'Education: school and trade college open (no University).')
or g1 and c(false,'Education: local school only.')or c(false,'Education: no schools or colleges here.')local g5=(e.now or 0)>0 and(c(false,'Industry: ')..l.product(e,1)..((e.now or 0)>1 and(', '..l.product(e,2))or''))
or c(false,'Economy: small shops and local farms')local dY=e.air and c(false,' · Rail & airport')or e.station and c(false,' · Rail station')or c(false,' · Road access')
if b.Prison and b.Prison.has(g)then dY=dY..c(false,' · Prison')end
return{lvl=ap,popStr=cv,econTag=aY.tag,badge=table.concat(bs,' · '),mapSub=eQ..' · '..cv..' · '..aY.tag,lines={hg,gs,gM,g5..dY},
}end
function D.verbalThemes(...)return(d.F[3007]or d.cold(3007,function()return c,y end))(...)end
function D.addContact(aw,cX,g,fp)for J,i in ipairs(D.contacts)do
if i.name==aw and i.cid==g then
i.trust=L((i.trust or 50)+(fp or 0),0,100)b.dirty=true
return i
end
end
local aT={id=#D.contacts+1,name=aw,role=cX,cid=g,trust=L(14+(fp or 0),0,100)}
D.contacts[#D.contacts+1]=aT
b.dirty=true
return aT
end
function D.cityScale(...)return(d.F[3008]or d.cold(3008,function()return c,b,l,L,N,y end))(...)end
function D.visitedCityIds()local E={}for g in pairs(D.visited)do E[#E+1]=g end
return E
end
function D.pack()if D.activeCid and D.facts[D.activeCid]and b.Store then
b.Store.writeCityNotes(D.activeCid,fc(D.facts[D.activeCid]))end
local d1={}for g,H in pairs(D.visited)do
d1[#d1+1]=g..':'..H..':'..(D.seenDay[g]or H)end
local dk={}for J,i in ipairs(D.contacts)do
dk[#dk+1]=table.concat({au(i.name),au(i.role),i.cid,i.trust},':')
end
return table.concat(d1,',')..'|'..table.concat(dk,';')end
function D.unpack(V)D.visited,D.seenDay,D.facts,D.contacts,D.activeCid={},{},{},{},nil
if not V or V==''then return end
local ii,ge=V:match('^([^|]*)|(.*)$')for dB in(ii or''):gmatch('[^,]+')do
local g,gS,dO=dB:match('^(%d+):(%d+):(%d+)$')if g then g=tonumber(g);D.visited[g]=tonumber(gS);D.seenDay[g]=tonumber(dO)end
end
for dB in(ge or''):gmatch('[^;]+')do
local a_,hM,g,cz=dB:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if a_ then
D.contacts[#D.contacts+1]={id=#D.contacts+1,name=ax(a_),role=ax(hM),cid=tonumber(g),trust=tonumber(cz)}end
end
end
b.Know=D
d.reg('knowledge',D)
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,b9=b.L,b.Ltbl
local l,aa,D=b.World,b.Civic,b.Know
local cF={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cE={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local c6={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local c5={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local c9={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fS={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local T={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function T.friendTier(bC)bC=bC or 10
if bC>=80 then return c(false,'Close friend')
elseif bC>=55 then return c(false,'Friend')elseif bC>=30 then return c(false,'Buddy')elseif bC>=12 then return c(false,'Acquaintance')else return c(false,'Stranger')end
end
function T.findTrust(g,aw)for J,i in ipairs(D.contacts)do
if i.cid==g and i.name==aw then return i.trust or 15 end
end
return 10
end
function T.bond(b0,G)local i=D.addContact(b0.name,b0.role,b0.cid,0)local bZ=b0.cid..':'..b0.name
local eD=T.talkDay[bZ]~=(b.elapsed or 0)local e_=i.trust or 14
if eD then
T.talkDay[bZ]=b.elapsed or 0
i.trust=L(e_+(b.Story and b.Story.trustGain(b.person,G)or G),0,100)end
if e_<55 and i.trust>=55 then
b.log(c(false,'Friends'),c(false,'A new friend: ')..b0.name..'.')end
return i,eD
end
function T.townPeople(g)
local e=l.Cities()[g]if not e or e.ghost then return{}end
local p,u=b.Hero,b.Jobs
local dl=b.Under and b.Under.deadNpcs or{}local aF={}for a0=1,5 do
local bA,bk,bv,ft=g*61+a0*17,nil,nil,nil
for J=0,4 do
bv=(bA%2==0)local a7=bv and b9(cE,c5,(bA%#cE)+1)
or b9(cF,c6,(bA%#cF)+1)local fi=aa.mayor({originId=g*13+a0*7}):match('%S+$')or''bk=a7..' '..fi
if bv then
local eX;for J,i in ipairs(D.contacts)do if i.name==bk then eX=true end end
if not eX and not dl[bk]then bk=a7..' '..b.Family.surname(fi,true)end
end
if not dl[bk]then break end
if b.Owner and b.Owner.gone(bk)>0 then ft=true;break end
bA=bA+1009
end
if not ft and not dl[bk]then
local ag=20+(bA*3)%42
local b1,b3,aK
if a0<=2 and u and u.current and u.current.cid==g then
aK=u.current.craftId or 3
b1=c(false,'Coworker')b3=(a0==1 and c(false,'Colleague · ')or c(false,'Senior · '))..p.craftName(aK)elseif a0==1 then
aK=1
b1=c(false,'Workshop')b3=p.craftName(aK)
elseif a0==2 then
aK=(e.now>0 and u and u.craftForCityPlant and u.craftForCityPlant(e))or 4
b1=c(false,'Factory gate')b3=p.craftName(aK)elseif a0==3 or a0==4 then
aK=a0==3 and 9 or((g+a0)%8+1)b1=c(false,'At cafe')
b3=a0==3 and c(false,'Cafe host')or(c(false,'Local · ')..p.craftName(aK))else
aK=12
b1=c(false,'Neighbor')b3=(e.services and e.services[3]and e.services[3].open>0)and c(false,'Clinic medic')or c(false,'Old-timer')
end
local ib=b9(c9,fS,(bA%#c9)+1)local bC=T.findTrust(g,bk)aF[#aF+1]={slot=a0,cid=g,name=bk,age=ag,place=b1,role=b3,craftId=aK,trait=ib,tr=(bA%#c9)+1,trust=bC,fem=bv,
}end
end
return aF
end
function T.tryTriggerFriendRequest(j,cQ)if T.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local bK=b.elapsed or 0
if not cQ and(bK-(T.lastReqDay or-40))<28 then return false end
local eo=l.S(b.hero)local cf={}for dz,i in ipairs(D.contacts)do
local hd=T.friendReqDay[i.name]or-99
if(i.trust or 0)>=32 and i.cid==eo and(cQ or(bK-hd)>=56)then
cf[#cf+1]={idx=dz,c=i}end
end
if#cf==0 then return false end
if not cQ and b.rollHero(100)>22 then return false end
local bp=cf[b.rollHero(#cf)]local i=bp.c
local a=b.person
local g7=b.Politics and b.Politics.mayorCid==eo
local cS=b.Jobs and b.Jobs.current~=nil
local ba={1,2,3,4}if cS then ba[#ba+1]=5 end
if g7 or(a and a.hasRec)then ba[#ba+1]=6 end
local bd=ba[b.rollHero(#ba)]if bd==T.lastReqTpl and#ba>1 then
bd=ba[1]==bd and ba[2]or ba[1]end
T.lastReqTpl=bd
T.lastReqDay=bK
T.friendReqDay[i.name]=bK
local gl=(cS and m(6,y(b.Jobs.current.weeklyPay/5)))or 10
local bh=bd==1 and(24+b.rollHero(5)*6)or bd==2 and 30
or bd==3 and 10
or bd==4 and 8
or bd==5 and gl
or 16
T.pendingReq={idx=bp.idx,name=i.name,role=i.role,cid=i.cid,
tpl=bd,amt=bh,}if not cQ and b.Habit and b.Habit.settleFriend()then return false end
if j then
j.stopReason=c(false,'Friend ('..i.name..') asks for help!')end
b.screen='friend_req'return true
end
local d4={{false,'money for a doctor'},{false,'a deposit for a room'},{false,'repairs'},{false,'moving house'},{false,'covering a shift'}}T.ASKS=d4
local function er(...)return(d.F[3009]or d.cold(3009,function()return d4,d,D,c,T,b,L,m,y end))(...)end
function T.settle(C)return er(C)end
b.Social=T
d.reg('social',{townPeople=T.townPeople,tryTriggerFriendRequest=T.tryTriggerFriendRequest,day_step=function(a,j)
for C=#T.owedReturns,1,-1 do
local a9=T.owedReturns[C]if(b.elapsed or 0)>=a9.dueDay then
a.cash=a.cash+a9.amt
if a9.fullAmt and a9.amt<a9.fullAmt then
b.log(c(false,'Friends'),c(false,a9.name..' could only repay $'..a9.amt..' of $'..a9.fullAmt..'.'))
else
b.log(c(false,'Friends'),c(false,a9.name..' repaid $'..a9.amt..'!'))end
table.remove(T.owedReturns,C)end
end
end,week_end=function(a,j)local aO=b.elapsed or 0
for J,i in ipairs(D.contacts)do
local hc=T.talkDay[i.cid..':'..i.name]or-99
if(i.trust or 0)>15 and aO-hc>14 then i.trust=i.trust-1 end
end
for q,H in pairs(T.talkDay)do if aO-H>60 then T.talkDay[q]=nil end end
T.tryTriggerFriendRequest(j)end,extra=function()return{ow=T.owedReturns,pr=T.pendingReq,ld=T.lastReqDay,lt=T.lastReqTpl,fd=T.friendReqDay,hd=T.helpedDay,td=T.talkDay}
end,setExtra=function(k)T.owedReturns,T.pendingReq=k.ow or{},k.pr
T.lastReqDay,T.lastReqTpl=k.ld or-40,k.lt or 0
T.friendReqDay,T.helpedDay,T.talkDay=k.fd or{},k.hd or{},k.td or{}T.selectedNpc,T.lastLine=nil,nil
end,screens={friend_req=er},})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,b9,au,ax=b.L,b.Ltbl,b.esc,b.unesc
local l=b.World
local cF={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local c6={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local cE={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local c5={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local fJ={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fI={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local fQ={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local fP={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local fH={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fG={'Healthy','Mild illness','Severe illness','Critical condition'}
local p={}function p.statNames()return b.ru and fQ or fP end
function p.illName(hk)return b9(fH,fG,(hk or 0)+1)end
function p.rollName(a)local a7=a.sex==1 and(b.ru and cF or c6)or(b.ru and cE or c5)local R=b.ru and fJ or fI
local q=b.rollHero(#R)a.name=a7[b.rollHero(#a7)]..' '..R[q]..(b.ru and a.sex==2 and(q==3 or q==4 or q>=7)and'а'or'')end
function p.reroll()b.hr=1+((b.hr or 19)+Q(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+N(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}p.rollName(a)for J=1,15 do
local q=b.rollHero(6)while a.stats[q]>=9 do q=q%6+1 end
a.stats[q]=a.stats[q]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function p.freePoints(a)local M=a.stats
return 33-(M[1]+M[2]+M[3]+M[4]+M[5]+M[6])end
function p.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function p.age(a)if not a then return 22 end
local ce=a.birthY or p.birthYear(a)local ep=b.current()return b.year-ce-((ep<(a.m or 7)or(ep==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function p.spawn(aI)local bg=l.Cities()local bl={}for U,e in ipairs(bg)do
if not e.ghost and e.pop>0 and(not e.roadNet or e.roadNet==l.mainNet)then bl[#bl+1]=U end
end
local a=aI or b.person or p.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=p.birthYear(a)local bw=bl[b.rollHero(#bl)]for J=1,12 do
local fr=bl[b.rollHero(#bl)]if(bg[fr].founded or 1500)<=a.birthY then bw=fr;break end
end
a.home=bw
local br=b.rollHero(3)==1 and bl[b.rollHero(#bl)]or bw
local bU=d.mods.story
if bU and bU.pickTown then
local c3,hq=bU.pickTown(bl)if c3 then br=c3;if hq then bw=c3;a.home=c3 end end
end
a.startCid=br
a.start=bg[br].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cm=bg[bw]local eA=b.rollHero(100)a.familyTier=eA<=20 and 3 or eA<=68 and 2 or 1
local g2=cm.services and cm.services[1]and cm.services[1].open>0
a.edu=1
if g2 and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cm.services[2]and cm.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))
a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=br==bw and'relatives'or'none'a.homeCid=br==bw and bw or 0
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
a.name..' begins adult life in '..l.title(bg[br])..'.'))end
if b.Know then b.Know.onArrive(br)end
if b.Store then b.Store.swapActiveTown(br)end
if bU and bU.begin then bU.begin(a,br)end
if b.Family then b.Family.begin(a)end
return a
end
local fz={[0]=0,8,18,40,65}local fA={[0]=0.0,0.4,0.8,1.6,2.6}function p.maxVolume(a)local J,eg=0,0
if d.mods.transit and d.mods.transit.cargoBonus then J,eg=d.mods.transit.cargoBonus()end
return d.cfg.baseBagLiters+(fz[a.bagType or 0]or 0)+(eg or 0)
end
function p.trait(a,aw)return a and a.traits and a.traits[aw]end
function p.maxWeight(a)local df=(p.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if d.mods.transit and d.mods.transit.cargoBonus then df=df+(d.mods.transit.cargoBonus()or 0)end
return d.cfg.baseCarryKg+d.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(df or 0)end
function p.curWeight(a)local bE=fA[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if d.mods.items_housing and d.mods.items_housing.bagWeight then
bE=bE+d.mods.items_housing.bagWeight()end
return y(bE*10)/10
end
function p.curVolume(a)local bE=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if d.mods.items_housing and d.mods.items_housing.bagVolume then
bE=bE+d.mods.items_housing.bagVolume()
end
return y(bE*10)/10
end
function p.stepEnergy(...)return(d.F[3010]or d.cold(3010,function()return d,p,b,L,m end))(...)end
function p.healthCap(a)local ag=p.age(a)local dg=100-m(0,ag-50)-m(0,ag-70)
if p.trait(a,'lungs')then dg=dg-10 end
return L(dg,25,100)end
function p.heal(a,G)if a.health<p.healthCap(a)then a.health=N(p.healthCap(a),a.health+G)end
end
function p.illnessRisk(a,bb)local t,d3=2,{}local function aC(G,hP,gP)t=t+G;d3[#d3+1]=c(hP,gP)end
local e=l.city(b.hero)local Z=b.current()if Z==12 or Z<=2 then
if b.Items and b.Items.hasItem(17)then t=t+0 else aC(2,'зима без тёплой одежды','winter without a coat')end
end
if e and e.d and e.d.clean<=3 then aC(3,'грязный город','dirty town')end
if a.satiety<30 then aC(6,'недоедание','hunger')end
if a.energy<20 then aC(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aC(3,'нервы','stress')end
if p.age(a)>55 then aC(2,'возраст','age')end
if p.trait(a,'lungs')then aC(4,'слабые лёгкие','weak lungs')end
if bb=='open'then aC(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local S=b.Events.illnessRisk(l.S(b.hero))if S>0 then aC(S,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then t=y(t/2)end
return t,d3
end
function p.sleepNight(a,bb,ip)local aT=bb=='home'and d.cfg.sleepHome
or bb=='dorm'and d.cfg.sleepDorm
or(bb=='tent'or bb=='ride')and d.cfg.sleepTent
or d.cfg.sleepOpen
if b.Odds then aT=aT+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then p.heal(a,1)end end
local b4=bb~='open'
if b.heat(b.hero)<=0 and not b4 then
aT=Q(aT*0.5);a.health=m(0,a.health-6)end
if a.satiety<25 then aT=Q(aT*0.65);a.health=m(0,a.health-3)end
a.energy=L(a.energy+aT,0,100)a.stress=m(0,y((a.stress or 0)*(bb=='home'and 0.86 or b4 and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=m(0,a.health-5)end
if a.illness==0 then
if b4 and a.satiety>=35 then p.heal(a,1)end
if b.rollHero(1000)<=p.illnessRisk(a,bb)then
a.illness=1
b.log(c(false,'Health'),c(false,'You caught a chill and feel weak.'))
end
elseif a.illness==1 then
local gj=bb=='home'and 40 or b4 and 25 or 5
local t=b.rollHero(100)if t<=gj then a.illness=0
elseif t>(b4 and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b4 and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=m(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=L(y((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local Z=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=L(Z>60 and Z-m(1,Q((Z-60)*0.1))or Z<50 and Z+1 or Z,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function p.birthday(a)a.age=p.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=N(a.health,p.healthCap(a))
end
function p.migrateFrom11(...)return(d.F[3011]or d.cold(3011,function()return p,b,L end))(...)end
function p.bioLines(a)local bg,cC=l.Cities(),l.Countries()local dx=bg[a.home or 1]or bg[1]local ar=bg[a.startCid or 1]or dx
local gN=({c(false,'Basic literacy (left school early)'),
c(false,'Secondary school certificate'),c(false,'Trade school graduate'),c(false,'University degree'),})[a.edu or 1]local gR=({c(false,'The family was poor; day labor began early.'),
c(false,'A modest working family without debts or luxuries.'),c(false,'A well-off family able to fund a solid start.'),})[a.familyTier or 2]local ho=a.startCid~=a.home
and c(false,'Moved before starting out to ')..l.title(ar)..'.'or a.outcast and c(false,'The family lives here too, but the door is shut.')or a.noKin and c(false,'No family is left here.')
or c(false,'The family lives here too.')local f6=(a.chronic or 0)>0
and c(false,'Trait: dust in barns and workshops triggers coughing fits.')or c(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,l.title(dx),l.title(cC[dx.country])),gR,c(false,'Education: ')..gN,ho,f6,}end
local cB={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fB={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function p.craftName(g)return(b.ru and cB or fB)[g or 3]or cB[3]end
function p.brainy(i)return i~=nil and(i>=11 and i<=16 or i==22)end
function p.craftCount()return#cB end
function p.craftLevel(a,g)return(a and a.crafts and a.crafts[g])or 0 end
function p.craftWageBonusPct(a,g)local ap=p.craftLevel(a,g)local bx=p.brainy(g)and 0.40 or 0.25
return Q(ap*bx)
end
function p.craftRankTitle(ap)if ap>=90 then return c(false,'Grandmaster')elseif ap>=70 then return c(false,'Senior Master')elseif ap>=45 then return c(false,'Master')elseif ap>=20 then return c(false,'Journeyman')else return c(false,'Apprentice')end
end
function p.gainCraft(a,g,by)if not a or not g or g<1 or g>#cB then return 0 end
a.crafts=a.crafts or{}local ay=a.crafts[g]or 0
by=by or 1;if by>0 and b.Odds and b.Odds.has('learn')then by=by+Q(by/2)+(by%2==1 and(b.elapsed or 0)%2 or 0)end
local cq=L(ay+by,0,100)
a.crafts[g]=cq
a.skills.work=m(a.skills.work or 5,cq)return cq
end
function p.pack()local a=b.person
if not a then return''end
local M=a.stats or{5,5,5,5,5,5}for J,q in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[q]=y(a[q]or 0)end
local a6={}for q,x in pairs(a.crafts or{})do if x>0 then a6[#a6+1]=q..':'..x end end
table.sort(a6)return table.concat({au(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,M[1],M[2],M[3],M[4],M[5],M[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,au(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,au(table.concat(a6,';'))},',')
end
function p.unpack(V)if not V or V==''then p.spawn();return end
local e={}for aN in(V..','):gmatch('([^,]*),')do e[#e+1]=aN end
if#e<30 then p.spawn();return end
local en={}if e[34]and e[34]~=''then
for hD in ax(e[34]):gmatch('[^;]+')do
local q,x=hD:match('^(%d+):(%d+)$')if q then en[tonumber(q)]=tonumber(x)end
end
end
b.person={name=ax(e[1]),sex=tonumber(e[2])or 1,age=tonumber(e[3])or 22,m=tonumber(e[4])or 7,day=tonumber(e[5])or 1,birthY=tonumber(e[6])or 1910,stats={tonumber(e[7]),tonumber(e[8]),tonumber(e[9]),tonumber(e[10]),tonumber(e[11]),tonumber(e[12])},
home=tonumber(e[13])or 1,startCid=tonumber(e[14])or 1,start=tonumber(e[15])or 1,familyTier=tonumber(e[16])or 2,edu=tonumber(e[17])or 1,cash=tonumber(e[18])or 0,chronic=tonumber(e[19])or 0,housing=ax(e[20]),homeCid=tonumber(e[21])or 0,health=tonumber(e[22])or 90,energy=tonumber(e[23])or 90,satiety=tonumber(e[24])or 80,
mood=tonumber(e[25])or 70,stress=tonumber(e[26])or 0,happy=tonumber(e[27])or 70,illness=tonumber(e[28])or 0,rations=tonumber(e[29])or 0,meds=tonumber(e[30])or 0,bagType=tonumber(e[31])or 1,tent=tonumber(e[32])==1,alive=tonumber(e[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=en,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local d5={}for q in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do d5[q]=true end
function p.extra()local E={}for q,x in pairs(b.person or{})do if not d5[q]and type(q)=='string'then E[q]=x end end
return E
end
function p.setExtra(e)if not b.person then return end
for q,x in pairs(e)do b.person[q]=x end
b.person.traits=b.person.traits or{}
end
b.Hero=p
d.reg('hero_health',p)
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aP=b.L,b.roll
local p=b.Hero
local ac={}b.Face=ac
ac.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},13},{{false,'Proportions'},7},{{false,'Mark'},6},}local aB,aF=1,nil
local ak=true
local bq,bj=math.sin,math.cos
local function I(a,bo)
local G,E=#a/2,{}local function cI(C)if bo then C=m(1,N(G,C))else C=(C-1)%G+1 end;return a[C*2-1],a[C*2]end
local q=G>18 and 2 or G>12 and 3 or 4
for C=1,bo and G-1 or G do
local db,dc=cI(C-1);local cd,ce=cI(C);local ch,ci=cI(C+1);local et,eu=cI(C+2)for s=0,q-1 do
local e=s/q;local fk,fl=e*e,e*e*e
E[#E+1]=0.5*(2*cd+(ch-db)*e+(2*db-5*cd+4*ch-et)*fk+(3*cd-db-3*ch+et)*fl)E[#E+1]=0.5*(2*ce+(ci-dc)*e+(2*dc-5*ce+4*ci-eu)*fk+(3*ce-dc-3*ci+eu)*fl)end
end
if bo then E[#E+1],E[#E+2]=a[G*2-1],a[G*2]else E[#E+1],E[#E+2]=E[1],E[2]end
return E
end
local function e2(e)if#e>=4 then aF[#aF+1]=e end end
local function _(s,ai)for q=0,ai or 1 do
local e={}for C=1,N(#s,120),2 do e[C]=y(s[C]*aB)+(q==1 and 1 or q==3 and-1 or 0);e[C+1]=y(s[C+1]*aB)+(q==2 and 1 or 0)end
e2(e)end
end
local function as(ab,ai)for J,a in ipairs(ab)do _(a,ai)end end
local function bz(s,cl,cO,b7)local cL,cY=bj(b7 or 0),bq(b7 or 0)local a,bf,bS={},1e9,-1e9
for C=1,#s,2 do local k,A=s[C]*aB,s[C+1]*aB;a[C],a[C+1]=k*cL+A*cY,A*cL-k*cY;bf,bS=N(bf,a[C+1]),m(bS,a[C+1])end
local bo={}local function E(i)if#i.p>(ak and 2 or 4)or#i.p==4 and math.abs(i.p[3]-i.p[1])>2 then e2(i.p)end end
local function aC(i,k,A)if b7 then k,A=y(k*cL-A*cY),y(k*cY+A*cL)end;i.p[#i.p+1]=k;i.p[#i.p+1]=A end
for A=Q(bf),Q(bS),cl do
local x,aU=A+0.5,{}for C=1,#a-3,2 do local K,H=a[C+1],a[C+3];if(K<=x)~=(H<=x)then aU[#aU+1]=a[C]+(x-K)/(H-K)*(a[C+2]-a[C])end end
table.sort(aU)local cy={}for C=1,#aU-1,2 do
local F,K=y(aU[C]),y(aU[C+1])-1
if cO then
local w={}for J,i in ipairs(cO)do for S=1,#i-3,2 do local Z,G=i[S+1]*aB,i[S+3]*aB;if(Z<=x)~=(G<=x)then w[#w+1]=y((i[S]+(x/aB-i[S+1])/(i[S+3]-i[S+1])*(i[S+2]-i[S]))*aB)end end end
table.sort(w)for J,k in ipairs(w)do if k>F and k<K then cy[#cy+1]={F,k-1};F=k+1 end end
end
if K>=F then cy[#cy+1]={F,K}end
end
local aO={}for J,M in ipairs(cy)do
local i
for q,ae in ipairs(bo)do if ae.a<=M[2]and ae.b>=M[1]then i=table.remove(bo,q);break end end
if i and#i.p>108 then local G=#i.p;local e={p={i.p[G-1],i.p[G]},a=i.a,b=i.b,x=i.x};E(i);i=e end
if not i then i={p={},x=M[1]};aC(i,M[1],A)else
local e=L(i.x,m(i.a,M[1]),N(i.b,M[2]))if cl==1 then if e~=i.x then aC(i,e,A-1)end;aC(i,e,A);i.x=e end
end
local S,f=M[1],M[2];if(i.x-S)>(f-i.x)then S,f=f,S end
if cl>1 or S~=i.x then aC(i,S,A)end;aC(i,f,A)i.a,i.b,i.x=M[1],M[2],f;aO[#aO+1]=i
end
for J,ae in ipairs(bo)do E(ae)end
bo=aO
end
for J,ae in ipairs(bo)do E(ae)end
end
local function aj(s,cO)bz(s,1,cO)end
local function bY(s,b7,cl)if ak then bz(s,cl or 3,nil,b7 or 0.8)end end
local function aQ(s,gW)local bf,bS=1e9,-1e9
for C=2,#s,2 do bf,bS=N(bf,s[C]),m(bS,s[C])end
bf=m(bf,gW or bf)for A=Q(bf*aB),Q(bS*aB),3 do
local x,aU=(A+1.5)/aB,{}for C=1,#s-3,2 do local F,K,i,H=s[C],s[C+1],s[C+2],s[C+3];if(K<=x)~=(H<=x)then aU[#aU+1]=F+(x-K)/(H-K)*(i-F)end end
table.sort(aU)for C=1,#aU-1,2 do local F,K=y(aU[C]*aB),y(aU[C+1]*aB);if K>F then aF[#aF+1]={F,A,K-F,w=3}end end
end
end
local function at(k,A,W,w)aF[#aF+1]={y(k*aB),y(A*aB),m(1,y(W*aB)),w=m(1,y(w*aB))}end
local function hm(w)local E,G={},#w;for C=1,G,2 do E[#E+1]=50+w[C];E[#E+1]=w[C+1]end;for C=G-1,1,-2 do if w[C]>0 then E[#E+1]=50-w[C];E[#E+1]=w[C+1]end end;return E end
local function eE(a)local ae={};for C=1,#a,2 do ae[C],ae[C+1]=100-a[C],a[C+1]end;return ae end
local function aW(k,A,t,G,hQ)local a={};G=G or 12;for q=0,G do local F=q/G*6.2832;a[#a+1]=k+bj(F)*t;a[#a+1]=A+bq(F)*(hQ or t)end;return a end
local function bu(k,A,t)aj(aW(k,A,t,8))end
local fO={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cH={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local d9={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cH,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cH,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cH,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cH,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function ac.parse(M)local e={}for G in tostring(M or''):gmatch('%d+')do e[#e+1]=tonumber(G)end
for q,a in ipairs(ac.PARTS)do e[q]=m(1,N(a[2],e[q]or 1))end
return e
end
local d7={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local c7={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function ac.random(hT,M,aJ)local function t(q,G)return M and aP(M,990+q,G)or b.rollHero(G)end
local f=hT==2
local function aS(q,e)return e[t(q,#e)]end
local ao=f and aS(1,{6,7,8,9,10,14,15,16,7,14})or aS(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local f8=d7[aJ]and t(13,4)>1 and d7[aJ]or f and aS(10,{1,4,3,6,4})or aS(10,{1,2,3,5,6,2})local h8=c7[aJ]and t(14,5)<=(aJ==24 and 4 or 2)and not(f and c7[aJ]==4)and c7[aJ]or t(11,3)==1 and(f and aS(12,{2,9,6,3,9})or aS(12,{2,3,4,5,2,12}))or 1
return table.concat({f and aS(2,{1,2,4,5,7,8})or t(2,8),ao,t(3,3),f and aS(4,{1,2,4,4,6,5})or aS(4,{1,2,3,5,6,1}),f and aS(5,{2,5,1,4,2})or t(5,6),f and aS(6,{1,2,5,1,4})or t(6,6),f and aS(7,{1,2,3,3,4,6})or aS(7,{1,2,4,5,1,6}),f and 1 or t(8,2)==1 and 1 or t(9,9),f8,h8,t(15,7),t(16,2)==1 and 1 or t(17,6)},'.')
end
local function cT(M)local G=7;for C=1,#(M or'')do G=(G*31+M:byte(C))%99991 end;return G end
function ac.of(a)if not a.look then a.look=ac.random(a.sex,cT(a.name))end
local e=a.traits
if e and(e.eye or e.blind)then local s=ac.parse(a.look);s[10]=e.blind and 13 or 8;return table.concat(s,'.')end
return a.look
end
local d8={}for G in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do d8[G]=true end
function ac.full(aw,g)
if aw:find(' ')then return aw end
local cD=b.Family
if cD and cD.p and cD.p.n:match('^%S+')==aw then return cD.p.n end
if b.Social and g then for J,s in ipairs(b.Social.townPeople(g))do if s.name:match('^%S+')==aw then return s.name,s end end end
for J,i in ipairs(b.Know.contacts)do if i.name:match('^%S+')==aw then return i.name,i end end
return aw
end
function ac.who(k,A,bP,ae,bm)local aw,s=ac.full(ae.name,ae.cid)local bv,aJ,ag=ae.fem,ae.craftId or s and s.craftId,ae.age or s and s.age
if bv==nil then bv=d8[aw:match('^%S+')or'']or false end
local cX=ae.role or s and s.role
if not aJ and cX then for q=1,b.Hero.craftCount()do if cX:find(b.Hero.craftName(q),1,true)then aJ=q;break end end end
local w=cT(aw)ac.draw(k,A,bP,ae.look or ac.random(bv and 2 or 1,w,aJ),ag or 24+w%38,bm)end
function ac.kid(q)if not q.look then
local w,F=cT(q.n)+(q.b or 0),ac.parse(ac.of(b.person))local s=b.Family and b.Family.p
local K=s and ac.parse(ac.random(s.f and 2 or 1,cT(s.n)))or ac.parse(ac.random(q.f and 2 or 1,w+5))
local i=ac.parse(ac.random(q.f and 2 or 1,w))for J,r in ipairs({1,3,4,5,6,7,11})do i[r]=aP(w,60+r,2)==1 and F[r]or K[r]end
i[8],i[10]=1,1
q.look=table.concat(i,'.')end
return q.look
end
local fN={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function f2(f,ag,bm)local ai=ak and 1 or 0
local fe=(ag>=58 and f[3]==1)and 3 or ag>=66 and 3 or f[3]local bM=fN[f[11]]if ag<15 then bM={12.6,55,1,1};f[8],f[9],f[10],f[1]=1,f[9]%2==1 and 3 or 1,1,f[1]%2==1 and 2 or 3;if f[4]==3 then f[4]=2 end;if f[5]==3 then f[5]=5 end end
local aG,P,hy,B=bM[1],bM[2],64+bM[3],75+bM[4]local an=fO[f[1]]local W=an[7]local az,K=f[10],f[8]local ao=d9[f[2]]or nil
if ao and ao[2]and(az==4 or az==5 or az==10 or az==11)and not ao[1]and not ao.two then ao=d9[2]end
local function aZ(a,h4,b7)
local ar={}for q,s in ipairs(h4 or{})do ar[q]=I(s,true)end
if fe==1 then aj(a,ak and ar or nil)else aQ(a);if fe==2 then if ak then bz(a,2,ar,1.2)else bz(a,2,nil,1.2)end else for J,s in ipairs(ar)do _(s,0)end end;_(a,ai)end
end
if ao and ao[1]then aZ(I(ao[1]),ao[4])end
local cb=ao and ao[1]if cb then aQ({38,74,62,74,63,100,37,100,38,74})end
as({I({39,78,38.5,90,34,96},true),I({61,78,61.5,90,66,96},true)},ai)bz({40,80,60,80,61,92,54,94,40,87,40,80},ak and 2 or 3)local i=f[9]local ee=I({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bc={table.unpack(ee)};bc[#bc+1],bc[#bc+2]=0,113
if cb or i~=2 and i~=6 and i~=7 then aQ(bc,not cb and 96)end
local dU={48,100,52,100,54,113,46,113,48,100}if i==1 then as({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ai);bu(52.5,107,1);bY({70,96,95,102,100,113,76,113,70,96})
elseif i==2 then aj(bc);aQ({37,91,50,114,63,91,50,98,37,91});as({{37,91,43,103,50,99,57,103,63,91}},0);aj(dU);at(24,103,8,1);at(30,96,1,9);at(69,96,1,9)elseif i==3 then as({I({36,91,42,98,50,100,58,98,64,91},true),I({33,94,40,102,50,104,60,102,67,94},true)},ai);for q=0,5 do local k=8+q*14;_({k,111,k+4,105,k+8,111,k+12,105},0)end
elseif i==4 then bz(bc,3,{I({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aQ(I({36,90,42,104,50,108,58,104,64,90,50,98}));_(I({35,92,41,105,50,109,59,105,65,92},true),ai);for q=0,6 do local F=0.5+q*0.357;bu(50+bj(F)*12,91+bq(F)*9,1.3)end
elseif i==5 then bz(bc,2,nil,0.5);aQ({37,91,50,114,63,91,50,98,37,91});as({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ai)elseif i==6 then aj(bc);aj({37,84,63,84,65,97,35,97,37,84});at(38,90,24,1);at(38,94,24,1)
elseif i==7 then aj(bc);aQ({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for q=0,2 do at(49,103+q*4,2.4,2.4)end;for J,s in ipairs({8,78})do at(s,100,14,1);at(s,103,14,1)end;at(34,97,1,8);at(65,97,1,8)elseif i==8 then as({{37,92,43,102,50,99,57,102,63,92}},ai);aj({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});at(33,101,3,3);at(64,101,3,3);at(43,109,14,1)
else as({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ai);bY({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);_(I({33,94,34,106,42,110,44,107},true),2);_(I({67,94,68,103,66,108},true),2);bu(66,109,2.4)end
_(ee,ai)for J,s in ipairs({-1,1})do local S=I({50+s*(W-2),46,50+s*(W+3),43,50+s*(W+5.5),48,50+s*(W+3.5),56,50+s*(W-1),61});if cb then aQ(S)end;_(S,ai);if ak then _(I({50+s*(W+3),47,50+s*(W+0.5),51,50+s*(W+2.5),55},true),0)end end
local ff=I(hm(an));aQ(ff,not cb and 74)local hU={50+an[5]+0.5,an[6],50+an[7],an[8],50+an[9],an[10],50+an[11],an[12],50+an[13],an[14],50+an[13]-4,an[14]-2,50+an[11]-6,an[12]-3,50+an[9]-9,an[10],50+an[7]-5,an[8]+3,50+an[5]-3,an[6]+2}
bY(I(hU),0.85);_(ff,ai)local S=f[4]for J,s in ipairs({-1,1})do
local k=50+s*aG
local function a2(...)local e={...};for C=1,#e,2 do e[C]=k+s*e[C];e[C+1]=P+e[C+1]end;return e end
local w=S==2 and 4.2 or S==3 and 2 or S==5 and 2.6 or 3.3
local b8=S==6 and I(a2(-6.5,1.5,-2,-2.6,3,-w-0.4,7.5,-2.2),true)or S==5 and I(a2(-6.5,-0.6,-2,-w,3,-w+0.4,7,1.4),true)or I(a2(-6.5,0.8,-2.5,-w+0.3,2.5,-w,7,-0.2),true)
local hh=I(a2(-6.5,0.8,-2,w*0.75,3,w*0.7,7,S==6 and-2 or S==5 and 1.4 or-0.2),true)local eO=S==2 and 2.7 or 2.4
aj(aW(k,P-(S==3 and 0.2 or 0.5),eO,10,N(eO,w-0.4)))if ak then at(k-1.3,P-1.9,1.1,1.1)end
_(b8,ak and 2 or ac.coarse and 0 or 1);if not ac.coarse then _(hh,0)end
if ak and S~=3 then _(I(a2(-5,-w-1.2,1,-w-2.6,7,-w+0.2),true),0)end
if S==4 then as({a2(6.5,-0.4,10,-3),a2(4.5,-2.4,7.5,-5.6),a2(2,-3.2,3.6,-6.4)},0)end
if S==5 or ag>=50 then _(I(a2(-5,w+1.8,1,w+3.6,6,w+1.4),true),0)end
if ak then bY(a2(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),s>0 and 0.9 or 2.2,2)end
local t=f[5]local e=t==3 and 3.6 or t==5 and 1 or t==6 and 3 or 2.2
local F,Z,a1=-9.5,-10.5,-7.5
if t==2 then F,Z,a1=-8.5,-12.5,-8 elseif t==4 then F,Z,a1=-11.5,-10.5,-6 elseif t==6 then F,Z,a1=-7,-10,-10.5 elseif t==1 then F,Z,a1=-9.5,-10,-9 end
aj(I(a2(-8,F,0,Z,8.5,a1,1,Z+e,-7.5,F+e)))
end
local G=f[6]local bn=G==4 and 7 or G==5 and 5 or G==1 and 4.2 or 5.2
local af=hy+(G==2 and 2 or G==3 and 2.5 or G==1 and-1 or 0)local cd=G==3 and 4.5 or G==6 and 4.5 or 2.6
local hL=G==5 and I({52.5,af-8,53,af-5},true)or I({53.5,P-2,50+cd-(G==2 and 0.6 or 0),(P+af)/2-1,G==6 and 51 or 52.5,af-5,54,af-2},true)
_(hL,G==3 and ai or 0)if G==5 then _(aW(50,af-2.5,4,12,3.6),0)end
_(I({50-bn,af-3,50-bn-0.6,af,50-bn+2,af+1.2,47.5,af+0.4,50,af+2,52.5,af+0.4,50+bn-2,af+1.2,50+bn+0.6,af,50+bn,af-3},true),0)aj(aW(50-bn*0.52,af+0.4,1.5,8,0.9));aj(aW(50+bn*0.52,af+0.4,1.5,8,0.9))
bY({53,P+4,56,af-6,50+bn+2,af-2,53.5,af-3,53,P+4},0.6,2)if ak then as({{49,af+4,48.6,B-4},{51,af+4,51.4,B-4}},0)end
local Z=bm==1 and(f[7]==6 and 6 or 2)or bm==2 and 5 or f[7]local ab,t,a3=-1,-1,0
if Z==2 or Z==6 then ab,t,a3=-2.6,-2.6,1.2 elseif Z==4 then ab,t=0.6,-3 elseif Z==5 then ab,t,a3=2,2,-0.6 end
if Z==6 then
local ae=I({39,B+ab,50,B-0.5,61,B+t,57,B+5,50,B+7,43,B+5});aj(ae);at(42.5,B+0.6,15,2)else
local d_=Z==3 and 3.6 or 2
aj(I({40,B+ab,46,B-d_,50,B-d_+1,54,B-d_,60,B+t,55,B+a3+0.7,50,B+a3+1,45,B+a3+0.7}))
_(I({39,B+ab,45,B+a3+0.6,50,B+a3+0.8,55,B+a3+0.6,61,B+t},true),ai)_(I({43.5,B+a3+(Z==3 and 4 or 3),50,B+a3+(Z==3 and 6 or 4.6),56.5,B+a3+(Z==3 and 4 or 3)},true),0)end
if ak and K~=4 and K~=5 and K~=8 then bY({45,B+7,55,B+7,53,B+9.5,47,B+9.5,45,B+7},0,2)end
if Z==2 and ak then as({I({37,B-5,35,B-2,36,B+1},true),I({63,B-5,65,B-2,64,B+1},true)},0)end
local av=an[16]-89
if K==5 or K==8 then
local H=K==8 and 14 or 0
local a=I({50-W+0.5,50,50-W,66,34,84+av+H*0.5,42,94+av+H,50,97+av+H,58,94+av+H,66,84+av+H*0.5,50+W,66,50+W-0.5,50,50+W-5,62,61,B-6,50,B-5,39,B-6,50-W+5,62})
aZ(a,{{30,70,37,84+av,43,93+av+H},{42,84,46,92+av+H},{57,84,54,93+av+H},{70,70,63,84+av,58,92+av+H}})local ae=aW(50,B+1.5,9.5,12,4.6);aQ(ae);aj(I({42,B+ab*0.4,50,B-1,58,B+t*0.4,50,B+1.6}));_(I({44,B+3.4,50,B+4.8,56,B+3.4},true),0)
elseif K==4 then aZ(I({43,B+7,50,B+5.5,57,B+7,56,93+av,50,99+av,44,93+av}),{{47,B+8,48,96+av},{53,B+8,52,96+av}})elseif K==6 then for q=0,33 do local F=0.2+q*0.083;local s=W-4-q%3*3;local k,A=50+bj(F)*s,66+bq(F)*(20+av-q%2*5);if A>B+3 or k<38 or k>62 then _({k,A,k+0.4,A+1.6},0)end end
elseif K==7 or K==9 then for J,s in ipairs({false,true})do local a={50-W-0.5,42,50-W+4,42,50-W+6,64,50-W+8,72,50-W+2,70,50-W-0.5,42};aZ(s and eE(a)or a)end end
if K==2 or K==5 or K==8 then aZ(I({50,B-6.5,57,B-6,64,B-0.5,56,B-1.5,50,B-2.4,44,B-1.5,36,B-0.5,43,B-6}),{{43,B-2,47,B-5},{57,B-2,53,B-5}})
elseif K==3 or K==9 then aZ(I({50,B-6,57,B-5.6,65,B-7,70,B-10,69,B-4,60,B-0.6,50,B-2.2,40,B-0.6,31,B-4,30,B-10,35,B-7,43,B-5.6}))end
if ag>=40 then as({I({42.5,af,37.5,B-4,37,B+1},true),I({57.5,af,62.5,B-4,63,B+1},true)},0)end
if ag>=52 then as({I({37,33,50,31.5,63,33},true),I({40,29,50,27.5,60,29},true)},0)end
if ag>=60 then for J,s in ipairs({-1,1})do local k=50+s*(aG+8);as({{k,P-1,k+s*4,P-4},{k,P+1,k+s*4.5,P+1},{k,P+3,k+s*4,P+5.5}},0)end;as({I({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local q=f[12]if q==2 then for s=0,10 do local k=s%2==0 and 34+s*1.1 or 56+s*1.1;bu(k,af-5+s*7%5,0.45)end
elseif q==3 then bu(62,B-3,1.3)elseif q==4 then as({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif q==5 then as({I({50,84+av,49.4,86+av,50,88+av},true),I({35,71,33.6,74,35,77},true),I({65,71,66.4,74,65,77},true)},0)
elseif q==6 then _({47.5,P-9,48.6,P-5},0);_({52.5,P-9,51.4,P-5},0)end
if ao and ao[2]then
if ao[2]=='curls'then
local a={}for s=0,14 do local F=3.35+s*0.253;local H=s%2==0 and 38 or 32;a[#a+1]=50+bj(F)*H;a[#a+1]=42+bq(F)*(H+2)end
for s=7,0,-1 do local F=3.4+s*0.5;a[#a+1]=50+bj(F)*25;a[#a+1]=43+bq(F)*(s%2==0 and 17 or 22)end
local ar={};for s=0,6 do local F=3.6+s*0.4;local k,A=50+bj(F)*30,41+bq(F)*29;ar[#ar+1]={k-3,A+2,k-1,A-2,k+3,A-1,k+2,A+3}end
aZ(I(a),ar)else
local a=I(ao[2]);aZ(a,ao[3]);if ao.two then aZ(eE(a))end
end
if ao.bun then aZ(aW(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ao.crown then for s=0,8 do local F=3.5+s*0.348;aZ(aW(50+bj(F)*31,36+bq(F)*31,5.6,10,4.4))end end
if ao.braid then for s=0,4 do aZ(aW(81-s*0.6,62+s*9,6.4-s*0.5,10,5.4),{{78-s,60+s*9,83-s,65+s*9}})end;aj({76,102,84,102,84,105,76,105,76,102})end
end
if az==2 then for J,s in ipairs({-1,1})do _(aW(50+s*aG,P,8.6,18),ai);_({50+s*(aG+8.6),P-1,50+s*W,P-3},ai)end;_(I({50-aG+8.4,P-1,50,P-3,50+aG-8.4,P-1},true),ai)elseif az==3 then for J,s in ipairs({-1,1})do local k=50+s*aG;_({k-9,P-6,k+9,P-6,k+7.5,P+6,k-7.5,P+6,k-9,P-6},3);aj({k-9.5,P-7,k+9.5,P-7,k+9,P-4.5,k-9,P-4.5,k-9.5,P-7});_({50+s*(aG+9),P-5,50+s*W,P-4},2)end;_({47,P-3.5,53,P-3.5},2)
elseif az==4 then local a=I({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aQ(a);bz(a,2,{I({24,24,34,10,52,6},true),I({60,23,68,12,76,12},true)},0.9);_(a,ai);aj(I({19,31,50,24,81,31,76,37,50,32,24,37}))elseif az==5 then aj({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{I({32,12,36,3,44,1},true)});aj(I({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));at(25,17,50,1);at(25,20.5,50,1)
elseif az==6 then
local a=I({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aQ(a);_(a,ai);as({I({26,30,38,16,58,10},true),I({18,60,20,78,34,92},true),I({82,60,80,78,66,92},true),I({46,94,40,104,36,108},true),I({54,94,60,104,66,108},true)},0)
for s=0,10 do local F=3+s*0.33;bu(50+bj(F)*34,46+bq(F)*36,1.6)end
elseif az==7 then as({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif az==8 then aj(aW(50-aG,P,8.6,14,7.6));as({{50-aG-7,P-4,50-W,P-12},{50-aG+6,P-5,50+W-2,25}},2)
elseif az==9 then for J,s in ipairs({-1,1})do local k=50+s*(W+3.5);_({k,58,k,61},0);bu(k,64,2.6);if ak then at(k-1.2,62.6,1,1)end end
elseif az==10 then local a=I({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aQ(a);_(a,ai);as({I({36,18,34,4,30,-2},true),I({50,16,50,2},true),I({64,18,66,4,70,-2},true)},0);_(I({23,20,50,16,77,20},true),ai)
elseif az==11 then aj(I({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aQ(a);_(a,ai);bu(50,10,3);at(48.5,4,3,10);at(46,7.5,8,2.4);aj(I({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif az==13 then for J,s in ipairs({-1,1})do aj(aW(50+s*aG,P,9,14,7.4))end;as({{50-aG,P-3,50+aG,P-3},{50-aG-8,P-2,50-W,P-4},{50+aG+8,P-2,50+W,P-4}},1)elseif az==12 then aj(I({58,B+1,70,B+6,72,B+3,82,B+3,81,B+14,73,B+14,71,B+9,58,B+3.5}));at(74,B+3.4,6,1);as({I({77,B,80,B-6,76,B-12,80,B-18},true)},0)end
end
local cM,ct={},{}function ac.draw(k,A,bP,eS,ag,bm)ag=ag or 30
local ec=ag<15 and 10 or ag>=66 and 66 or ag>=60 and 60 or ag>=58 and 58 or ag>=52 and 52 or ag>=50 and 50 or ag>=40 and 40 or 30
local bZ=bP..':'..tostring(eS)..':'..ec..':'..(bm or 0)
local ab=cM[bZ]if not ab then
aB,aF,ak=bP,{},bP>=0.7 and not ac.coarse
f2(ac.parse(eS),ec,bm)ab={}for q,a in ipairs(aF)do
local K={a.w or 0}for C=1,#a do K[C+1]=L(a[C]+40,0,255)end
ab[q]=string.char(table.unpack(K))end
aF=nil
cM[bZ]=ab;ct[#ct+1]=bZ
if#ct>8 then cM[table.remove(ct,1)]=nil end
end
k,A=y(k),y(A)for J,a in ipairs(ab)do
local W=a:byte(1)if W>0 then local F,K,i=a:byte(2,4);b.cut(k+F-40,A+K-40,i-40,W)else
local e,ae={a:byte(2,-1)},A+b.oy-40
for C=1,#e,2 do e[C],e[C+1]=e[C]+k-40,e[C+1]+ae end
b.g:polyline(e)end
end
end
function ac.forget()cM,ct={},{}end
function p.portrait(k,A,a,bP,bm)ac.draw(k,A,bP,ac.of(a),a.birthY and p.age(a)or a.age,bm)end
local function gL(...)return(d.F[3012]or d.cold(3012,function()return ac,p,c,b,Q end))(...)end
d.reg('face',{screens={face=gL}})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,au,ax=b.L,b.esc,b.unesc
local l,aa,D,p,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local a5={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local fK={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local h={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}h.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}h.on,h.off={},{}function h.tidy(...)return(d.F[3013]or d.cold(3013,function()return h end))(...)end
function h.worn(U)local M=h.SLOT[U];return M~=nil and h.on[M]==U and(h.bag[U]or 0)>0 end
function h.canWear(U)h.tidy();local M=h.SLOT[U];return M~=nil and not h.on[M]and(h.bag[U]or 0)==0 end
local function eh(U,s)return s-(h.worn(U)and 1 or 0)end
function h.dress(...)return(d.F[3014]or d.cold(3014,function()return d,p,h,c,b end))(...)end
function h.catalog()return a5 end
function h.def(U)return a5[U]end
function h.note(U)local G=fK[U];return G and c(G[1],G[2])or''end
function h.shiftRelief(r)return r and(r.load or 1)>=2 and h.hasItem(3)and 4 or 0 end
function h.bagWeight()local W=0
h.tidy()for U,bN in pairs(h.bag)do
local H=a5[U]if H and not H[9]and U~=1 and U~=2 and U~=7 then W=W+H[4]*eh(U,bN)end
end
return W
end
function h.bagVolume()local x=0
h.tidy()for U,bN in pairs(h.bag)do
local H=a5[U]if H and not H[9]and U~=1 and U~=2 and U~=7 then x=x+H[5]*eh(U,bN)end
end
return x
end
function h.hasItem(U)local a=b.person
if U==1 then return(a and a.rations or 0)>0 end
if U==2 then return(a and a.meds or 0)>0 end
if U==7 then return a and a.tent==true end
return(h.bag[U]or 0)>0
end
function h.initTownState(g)local e=l.Cities()[g]local ar={cid=g,dirty=false,stock={},locker={},cash=e and(80+e.class*90)or 100}for J,H in ipairs(a5)do
if b.year>=H[7]then
local fW=(e and e.ghost)and 0 or(e and e.class==1 and H[8]>4 and H[8]~=7)and 0 or(3+(g+H[1])%6)ar.stock[H[1]]=fW
end
end
return ar
end
function h.packTownState(ar)local dM,dN={},{}for q,x in pairs(ar.stock or{})do dM[#dM+1]=q..':'..x end
for q,x in pairs(ar.locker or{})do if x>0 then dN[#dN+1]=q..':'..x end end
return(ar.cash or 100)..'|'..table.concat(dM,',')..'|'..table.concat(dN,',')end
function h.unpackTownState(...)return(d.F[3015]or d.cold(3015,function()return h end))(...)end
function h.localPrice(e,cn)
local bx=1.0
if e and e.now>0 then
for J,du in ipairs(e.items)do
if(du==9 and cn[8]==3)or(du==10 and cn[1]==2)or(du==26 and cn[1]==5)then
bx=0.8
end
end
end
if b.Events and b.Events.priceMult then bx=bx*b.Events.priceMult(e,cn[1])end
return m(1,y(cn[6]*bx))
end
function h.buy(...)return(d.F[3016]or d.cold(3016,function()return d,p,a5,h,D,c,aV,b,l,m end))(...)end
function h.sell(...)return(d.F[3017]or d.cold(3017,function()return d,a5,h,c,aV,b,l,Q,m end))(...)end
function h.weeklyRoomRent(e)local eU=aa.monthlyRoomRent(e)if not eU then return nil end
return m(4,y(eU*7/30))end
function h.startLease(...)return(d.F[3018]or d.cold(3018,function()return d,h,D,c,b,l,m,y end))(...)end
function h.accrueRentNight()local ad=h.lease
if not ad then return 0 end
local bR=ad.weekly or m(4,y((ad.monthly or 28)/4))ad.weekly=bR
ad.unpaidExact=(ad.unpaidExact or 0.0)+(bR/7.0)
ad.nightsLived=(ad.nightsLived or 0)+1
if ad.nightsLived%7==0 then
return h.settleAccruedRent()end
return 0
end
function h.settleAccruedRent(...)return(d.F[3019]or d.cold(3019,function()return h,b,m,N,y end))(...)end
function h.terminateLease()local ad=h.lease;local a=b.person
if not ad or not a then return 0 end
local eC=math.ceil((ad.unpaidExact or 0)-1e-6)local b_=(ad.deposit or 0)-eC
if b_>=0 then
a.cash=a.cash+b_
else
local dJ=-b_
local al=N(a.cash,dJ)
a.cash=a.cash-al
if dJ>al then a.rentDebt=(a.rentDebt or 0)+(dJ-al)end
end
h.lease=nil
h.syncHousing()b.dirty=true
return eC
end
function h.onHexEnter(hv)local hu=l.S(hv)if h.lease and hu~=h.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local f0=h.terminateLease()if aV then
aV.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..f0)end
end
h.syncHousing()end
function h.syncHousing()
local a=b.person
if not a then return end
local g=l.S(b.hero)local cu=g and h.ownedHome[g]if b.Trip and b.Trip.hotel(g)then a.housing,a.homeCid='hotel',0
elseif h.lease and h.lease.cid==g then a.housing,a.homeCid='rent',g
elseif cu and not cu.tenant then a.housing,a.homeCid='own',g
elseif g and g==a.home and not a.noKin then a.housing,a.homeCid='relatives',g
else a.housing,a.homeCid='none',0 end
end
function h.homePrice(e)local bR=h.weeklyRoomRent(e)if not bR then return nil end
local aY=aa.econState(e)return y(bR*144*(aY.id=='boom'and 1.2 or aY.id=='decline'and 0.7 or 1))
end
function h.buyHome(...)return(d.F[3020]or d.cold(3020,function()return d,aa,h,c,b,l,m,y end))(...)end
function h.homeValue(g,w)w=w or h.ownedHome[g]local e=l.Cities()[g]
return w and Q((h.homePrice(e)or 200)*(w.f or 1)*(0.3+0.05*w.cond))or 0
end
function h.repairCost(g,w)w=w or h.ownedHome[g];return m(4,Q((h.homePrice(l.Cities()[g])or 300)*0.025*(w and w.f or 1)))end
h.flats={}function h.props(g)
local E={}if h.ownedHome[g]then E[1]=h.ownedHome[g]end
for J,w in ipairs(h.flats)do if w.cid==g then E[#E+1]=w end end
return E
end
function h.allProps()local E={}for g,w in pairs(h.ownedHome)do E[#E+1]={g,w}end
for J,w in ipairs(h.flats)do E[#E+1]={w.cid,w}end
return E
end
function h.addProp(g,w)if h.ownedHome[g]then w.cid=g;h.flats[#h.flats+1]=w else w.cid=nil;h.ownedHome[g]=w end
h.syncHousing()return w
end
function h.removeProp(g,w)if h.ownedHome[g]==w then
h.ownedHome[g]=nil
for q,f in ipairs(h.flats)do if f.cid==g then table.remove(h.flats,q);f.cid=nil;h.ownedHome[g]=f;break end end
else for q,f in ipairs(h.flats)do if f==w then table.remove(h.flats,q);break end end end
h.syncHousing()end
function h.moveInto(g,w)
local be=h.ownedHome[g]if be~=w then
for q,f in ipairs(h.flats)do if f==w then table.remove(h.flats,q);break end end
w.cid=nil;h.ownedHome[g]=w
if be then be.cid=g;h.flats[#h.flats+1]=be end
end
w.tenant,w.mode=false,nil
if h.lease and h.lease.cid==g then h.terminateLease()end
h.syncHousing()end
function h.rentIncome(w,e,cV)cV=cV or w.mode
if cV=='rooms'or cV=='beds'then return b.Home.roomIncome(w,e)end
local b8=w.up or{}local q=(w.f or 1)*(0.5+0.06*w.cond)*(1+(b8.furn and 0.2 or 0)+(b8.pipes and 0.12 or 0)+(b8.power and 0.08 or 0)+(b8.stove and 0.05 or 0))
return m(1,Q((h.weeklyRoomRent(e)or 6)*q+0.5))end
function h.week(a,j)for J,S in ipairs(h.allProps())do
local g,w=S[1],S[2]local e=l.Cities()[g]a.cash=m(0,a.cash-m(1,y(w.upkeep/4)))if w.tenant and e and not e.ghost and w.cond>=3 then
local eN=h.rentIncome(w,e)a.cash=a.cash+eN
if j then j.earned=j.earned+eN end
end
w.wear=(w.wear or 0)+(not w.tenant and 1 or(w.mode=='beds'or w.mode=='rooms')and(b.Home.count(w,'dorm')>0 and 4 or 3)or 2)if w.wear>=14 then
w.wear=0;w.cond=m(1,w.cond-1)
if w.cond==4 then b.log(c(false,'Home'),c(false,'Needs repair: ')..(b.Market and b.Market.homeName(w)or c(false,'house'))..', '..l.title(e)..'.')end
if w.cond==2 and w.tenant then b.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local ad=h.lease
if ad and(a.rentDebt or 0)>0 then
if a.cash>0 then
local al=N(a.cash,a.rentDebt);a.cash=a.cash-al;a.rentDebt=a.rentDebt-al
end
if a.rentDebt>=2*(ad.weekly or 8)then
h.terminateLease()b.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if j then j.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif j and a.rentDebt>0 then
j.stopReason=c(false,'The landlord demands unpaid rent: ')..b.dollars(a.rentDebt)
end
end
end
local function h6(...)return(d.F[3021]or d.cold(3021,function()return d,p,a5,h,c,b end))(...)end
local function gE(...)return(d.F[3022]or d.cold(3022,function()return p,a5,h,c,aV,b,l,Q,m end))(...)end
local function gA(...)return(d.F[3023]or d.cold(3023,function()return d,a5,h,c,aV,b,l,m,N,y,h6 end))(...)end
function h.pack()local K={}for q,x in pairs(h.bag)do if x>0 then K[#K+1]=q..':'..x end end
local ad=h.lease
local hj=ad and table.concat({ad.cid,ad.kind,ad.weekly or 8,ad.startDay,string.format('%.4f',ad.unpaidExact or 0),ad.deposit or 0},':')or''
local dH={}for g,w in pairs(h.ownedHome)do
dH[#dH+1]=table.concat({g,w.cond,w.upkeep,w.tenant and 1 or 0,w.rentRate},':')end
return table.concat(K,',')..'|'..hj..'|'..table.concat(dH,',')end
function h.unpack(V)h.bag,h.lease,h.ownedHome,h.flats={},nil,{},{}
h.on,h.off={},{}if not V or V==''then return end
local f1,dF,hC=V:match('^([^|]*)|([^|]*)|(.*)$')for aN in(f1 or''):gmatch('[^,]+')do local q,x=aN:match('^(%d+):(%d+)$');if q then h.bag[tonumber(q)]=tonumber(x)end end
if dF and dF~=''then
local g,dC,bR,dO,id,go=dF:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if g then
local fw=tonumber(bR)h.lease={cid=tonumber(g),kind=dC,weekly=fw,monthly=fw*4,startDay=tonumber(dO),unpaidExact=tonumber(id),deposit=tonumber(go)}
end
end
for aN in(hC or''):gmatch('[^,]+')do
local g,di,ie,h7,hN=aN:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if g then h.ownedHome[tonumber(g)]={cond=tonumber(di),upkeep=tonumber(ie),tenant=h7=='1',rentRate=tonumber(hN)}end
end
end
b.Items=h
d.reg('items_housing',{bagWeight=h.bagWeight,bagVolume=h.bagVolume,weeklyRoomRent=h.weeklyRoomRent,initTownState=h.initTownState,packTownState=h.packTownState,unpackTownState=h.unpackTownState,accrueRentNight=h.accrueRentNight,
settleAccruedRent=h.settleAccruedRent,terminateLease=h.terminateLease,onHexEnter=h.onHexEnter,pack=h.pack,unpack=h.unpack,week_end=h.week,extra=function()local fu={}for g,w in pairs(h.ownedHome)do fu[g]=w.wear or 0 end
return{on=h.on,off=next(h.off)and(function()local ae={};for U in pairs(h.off)do ae[#ae+1]=U end;return ae end)()or nil,fl=h.flats,wear=fu,nights=h.lease and h.lease.nightsLived or nil}end,setExtra=function(k)h.flats=k.fl or{}h.on,h.off=k.on or{},{};for J,U in ipairs(k.off or{})do h.off[U]=1 end
for g,W in pairs(k.wear or{})do if h.ownedHome[g]then h.ownedHome[g].wear=W end end
if h.lease then h.lease.nightsLived=k.nights or 0 end
end,deal_cards=function(am)if h.lease then
local e=l.Cities()[h.lease.cid]am[#am+1]={
c(false,'Lease (')..(e and l.title(e)or'?')..'): $'..(h.lease.weekly or 8)..c(false,'/wk · due $')..y(h.lease.unpaidExact),b.go('housing')}end
end,screens={shop=gE,housing=gA},})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=b.L
local l,p,aV=b.World,b.Hero,b.Store
local z={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function z.shelterInfo(a)local g=l.S(b.hero)local h=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),d.cfg.sleepDorm
end
if h and h.syncHousing then h.syncHousing()end
if a.housing=='hotel'then return'home',c(false,'Hotel'),d.cfg.sleepHome end
if g and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and h and h.lease and h.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),d.cfg.sleepDorm
end
local a_=a.housing=='own'and c(false,'Own home')
or a.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',a_,d.cfg.sleepHome
elseif a.tent then
return'tent',c(false,'Tent'),d.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),d.cfg.sleepOpen
end
function z.shiftEnergyCost()local r=b.Jobs and b.Jobs.current
if not r then return 0 end
local ck=(r.load==1 and 3 or r.load==2 and 5 or 7)+(z.tempo=='hard'and 2 or 0)return ck*8+(p.trait(b.person,'lame')and r.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(r)or 0)
end
local function bH(a)local r=b.Jobs and b.Jobs.current
local g=r and r.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=g,startCraft=g and p.craftLevel(a,g)or 0,}end
function z.dayLimit()local bT=b.Jobs and b.Jobs.current
local cK=bT and b.weekday()<=5 and bT.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bT.leaveUntil or 0)
return cK and 15*60 or 23*60,cK
end
function z.minutesLeft()return z.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function z.spend(eT)if z.minutesLeft()<eT then
local J,cK=z.dayLimit()b.err=cK and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local Z=(b.hour or 8)*60+(b.minute or 0)+eT
b.hour,b.minute=Q(Z/60),Z%60
b.dirty=true
return true
end
local fD={[2]=31,[4]=42,[7]=56}
function z.dailyBurn(j)local dE=j and j.loadToday or 1
return(dE==3 and 34 or dE==2 and 31 or 28)+(dE>0 and z.tempo=='hard'and j and j.loadToday and 2 or 0)end
local function gr(a,j)local f3=z.dailyBurn(j)j.loadToday=nil
local aM=0
local bD=b.Jobs and b.Jobs.current
local e0=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if e0 then aM=29
elseif l.S(b.hero)and a.cash>=2 then
local b2=z.foodPlan
local fo=(8-b.weekday())%7+1
if b2>2 and a.cash<b2*fo then b2=a.cash>=4*fo and 4 or 2 end
local gm=b.Events and b.Events.foodExtra()or 0
local aX=N(a.cash,b2+gm)a.cash=a.cash-aX
j.foodSpent=j.foodSpent+aX
aM=fD[b2]or 31
if b2>=7 then a.mood=L((a.mood or 60)+4,0,100);a.stress=m(0,(a.stress or 0)-2)end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aM=40
elseif bD and l.S(b.hero)and(bD.owed or 0)+2<=bD.weeklyPay*(bD.shiftsDone or 0)/5 then
bD.owed=(bD.owed or 0)+2;aM=31
j.note=c(false,'Meals on account: they come off your pay.')
elseif l.S(b.hero)and a.satiety<45 then
aM=26;a.mood=L((a.mood or 60)-4,0,100);a.stress=N(100,(a.stress or 0)+2)j.note=(l.city(b.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not bD and not e0 and l.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
j.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
a.satiety=L(a.satiety-f3+aM,0,100)if aM==0 and a.satiety<30 then
j.stopCode='hunger'j.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function z.passNight(j,cw)local a=b.person
if not a or not a.alive then return'dead'end
j=j or z.acc or bH(a)local h,u=b.Items,b.Jobs
d.emit('day_step',a,j)if a.cash<4 and b.Biz then for J,f in ipairs(b.Biz.firms)do if f.cash>=15 then f.cash=f.cash-10;a.cash=a.cash+10;break end end end
gr(a,j)if h and h.lease then
local hx=(h.lease.weekly or 8)/7.0
h.accrueRentNight()j.rentAccrued=j.rentAccrued+hx
end
local dd=cw or(z.shelterInfo(a))local dX=dd=='open'and l.city(b.hero)if dX and not dX.ghost and a.cash>=2 then
local eB=dX.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-eB;j.rentAccrued=j.rentAccrued+eB;dd='dorm'j.note=j.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local be=a.health
p.sleepNight(a,dd)if a.alive and a.health<35 and be>a.health and not j.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
j.stopCode='ill';j.stopReason=c(false,'Health is running out: ')..y(a.health)..c(false,'. You need a doctor, food and a roof.')
end
local dG,a_,af=b.future(1)local hA=b.year
b.day=dG;b.date(a_);b.year=af;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
j.daysLived=j.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then p.birthday(a)end
if b.year>hA then d.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if u and u.current then j.earned=j.earned+u.closePayWeek(j)end
d.emit('week_end',a,j)end
if not a.alive then z.die(j);return'dead'end
if j.stopReason then return'paused'end
return'ok'end
z.finishDayEvening=z.passNight
function z.die(j)j=j or{}j.stopReason=c(false,'The hero passed away.')z.remainingDays,z.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if d.screens.bio_end then b.screen='bio_end'end
end
function z.travel(a8,cw,j)local a=b.person
j=j or bH(a)a8=m(1,y(a8))local eV=cw=='ride'and 24 or 22
while(b.hour or 8)+a8>=eV do
a8=a8-(eV-(b.hour or 8))if z.passNight(j,cw)=='dead'then return false,j end
if cw=='ride'then a8=a8-8 end
if a8<=0 then a8=0;break end
end
b.hour=N(22,(b.hour or 8)+m(0,a8))return a.alive,j
end
function z.restDay()local a=b.person
local j=bH(a)a.stress=m(0,(a.stress or 0)-12)a.mood=L((a.mood or 50)+6,0,100)
local bT=b.Jobs and b.Jobs.current
if bT and b.weekday()<=5 then bT.lastShiftDay=b.elapsed end
return z.passNight(j)end
function z.stepOneDay(j)local a=b.person
if not a or not a.alive then return'dead'end
j=j or bH(a)d.emit('morning',a,j)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return z.passNight(j,'dorm')end
if(a.illness or 0)>=2 then
j.stopCode='ill'j.sickDays=(j.sickDays or 0)+1
local ar=z.passNight(j)if ar~='dead'and(a.illness or 0)>=2 then
j.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return ar
end
local cA=b.weekday()local u=b.Jobs
if u and u.current and cA<=5 and u.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local e=l.Cities()[u.current.cid]if e and#e.cells>2 and a.cash>=1 and l.S(b.hero)==u.current.cid then
a.cash=a.cash-1;j.transitSpent=j.transitSpent+1
end
j.loadToday=u.current.load
local fy,dQ=u.workShift(z.tempo)j.daysWorked=j.daysWorked+(fy or 0)if(fy or 0)==0 then j.loadToday=nil end
if dQ=='event'and u.pendingEvent then
return'event'elseif type(dQ)=='string'then
j.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'j.stopReason=dQ
a.stress=m(0,(a.stress or 0)-8)return z.passNight(j)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif cA>=6 then
a.stress=m(0,(a.stress or 0)-12)a.mood=L((a.mood or 50)+6,0,100)end
return z.passNight(j)end
local function bV(j,hY)z.lastReport=j;z.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=d.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif hY then b.screen='week_report'else
local function H(aO,be)local k=y(aO-(be or aO));return(k>=0 and'+'or'')..k end
b.err=j.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(false,'cash ')..H(a.cash,j.startCash)
..c(false,' · energy ')..H(a.energy,j.startEnergy)..c(false,' · food ')..H(a.satiety,j.startSatiety)..(j.daysWorked>0 and c(false,' · shift done')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=l.S(b.hero)and'place'or'map'end
end
end
z.afterTurn,z.newLedger=bV,bH
function z.resolveShiftChoice(ek)d.tx(function()if ek then ek()end
local j=z.acc or bH(b.person)z.acc=j
local bO=z.passNight(j)if bO=='paused'or bO=='dead'then bV(j,true);return end
if z.remainingDays>0 then z.advanceTurn()else bV(j,j.daysLived>1)end
end)end
function z.advanceTurn(gV)local a=b.person
if not a then return end
if not a.alive then z.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
d.tx(function()local cS=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bQ=gV or(z.remainingDays>0 and z.remainingDays)or(cS and 7 or 1)local j=z.acc or bH(a)z.acc=j
b.weekTempo=z.tempo
b.cancel=nil
for H=1,bQ do
b.busySub=c(false,'day ')..H..c(false,' of ')..bQ
b.pause(6)local bO=z.stepOneDay(j)if bO=='event'then
if bQ>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bO=z.passNight(j)else
z.remainingDays=bQ-H
b.screen='shift_event'return
end
end
local hH=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bO=='paused'or bO=='dead'or hH then
z.remainingDays=a.alive and m(0,bQ-H)or 0
bV(j,true)return
end
if b.cancel then
b.cancel=nil
z.remainingDays=0
if H<bQ then j.note=c(false,'Stopped by you.')end
bV(j,true)return
end
end
z.remainingDays=0
bV(j,bQ>1 or j.daysLived>1)end)end
function z.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function gD()local aE=b.Jobs and b.Jobs.pendingEvent
if not aE then b.screen='place';return end
b.header(aE.title)local A=b.wrap(aE.desc,82,442,26)for C,cs in ipairs(aE.opts)do
b.btn(8,m(250,A+20)+(C-1)*76,464,68,cs[1],function()z.resolveShiftChoice(cs[2])
end)end
end
function z.diagnose(a,t)local hV,hW,c_=z.shelterInfo(a)local cx=z.shiftEnergyCost()local g=l.S(b.hero)if(a.illness or 0)>=1 or(t and t.stopCode=='ill')then
local eK=(a.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..p.illName(a.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=eK and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if eK then
d.tx(function()a.meds=a.meds-1;a.illness=m(0,(a.illness or 1)-1);p.heal(a,8)end)else
b.screen='clinic'end
end}end
if hV=='open'and(cx>c_ or a.energy<50 or(t and t.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..m(32,cx)..' needed per shift. Rent a room or dorm!'),
btn=g and c(false,'Find a room')or c(false,'Open the map'),act=b.go(g and'housing'or'map'),}end
if(t and t.stopCode=='exhausted')or a.energy<40 or(cx>0 and cx>c_)then
local dA=(z.tempo=='hard')return{title=dA and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=dA
and c(false,'Overtime burns '..cx..' energy/day while sleep restores +'..c_..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..a.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=dA and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()d.tx(function()z.tempo='normal';b.weekTempo='normal'z.restDay()end)end}end
if a.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..a.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(g and a.cash>=2)and c(false,'Eat at the canteen · $2, 45 min')or c(false,'Change the food plan'),
act=function()if g and a.cash>=2 then
if z.spend(45)then d.tx(function()a.cash=a.cash-2;a.satiety=L(a.satiety+42,0,100);a.mood=L((a.mood or 60)+5,0,100)end)end
else
z.foodPlan=m(4,z.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(a.stress or 0)..'/100)'),body=c(false,'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
btn=c(false,'How to calm down'),act=b.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),body=c(false,
'Sleep ('..hW..', +'..c_..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),btn=nil,act=nil,}end
function z.balance(a)local J,aw,aM=z.shelterInfo(a)local aX=z.shiftEnergyCost()
if a.satiety<25 then aM=Q(aM*0.65)end
return aM-aX,aw,aM,aX
end
local function gG(...)return(d.F[3024]or d.cold(3024,function()return c,b,z end))(...)end
local function gH()local t=z.lastReport;local a=b.person
if not t then b.screen='deals';return end
t.seen=true
b.header(c(false,'Result: ')..t.daysLived..c(false,' d'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local A=78
if t.stopReason then A=b.wrap(t.stopReason,A,444,28,4)+6;b.line(14,A,466,A);A=A+8
elseif t.note then A=b.wrap(t.note,A,444,26,2)+6 end
if b.Habit and not t.usual then t.usual=b.Habit.line()or''end
if(t.usual or'')~=''then A=b.wrap(t.usual,A,444,22,4)+6;b.line(14,A,466,A);A=A+8 end
local b_=a.cash-(t.startCash or a.cash)b.bold(16,A,b.dollars(a.cash)..'  ('..(b_>=0 and'+'or'')..b.dollars(b_)..')',448,26)A=A+38
local aH={}if t.daysWorked>0 then aH[#aH+1]=c(false,'shifts: ')..t.daysWorked end
if t.earned>0 then aH[#aH+1]=c(false,'earned ')..b.dollars(t.earned)end
if(t.bizProfit or 0)~=0 then aH[#aH+1]=c(false,'business ')..b.dollars(t.bizProfit)end
if t.foodSpent+t.transitSpent>0 then aH[#aH+1]=c(false,'food and fares ')..b.dollars(t.foodSpent+t.transitSpent)end
if t.rentAccrued>=1 then aH[#aH+1]=c(false,'rent ')..b.dollars(y(t.rentAccrued))end
if(t.family or 0)~=0 then aH[#aH+1]=c(false,'family ')..(t.family>0 and'+'or'')..b.dollars(t.family)end
if(t.tax or 0)>0 then aH[#aH+1]=c(false,'taxes ')..b.dollars(t.tax)end
if#aH>0 then A=b.wrap(table.concat(aH,' · '),A,444,25,3)+6 end
if t.craftId then
local H=p.craftLevel(a,t.craftId)-(t.startCraft or 0)if H>0 then b.text(16,A,p.craftName(t.craftId)..' +'..H..' ('..p.craftLevel(a,t.craftId)..'/100)',448,19);A=A+30 end
end
local function aq(hb,aO,be,cJ)b.text(16,A,hb,130,20)
b.box(150,A+4,180,16)local f=L(y(176*aO/100),0,176)if f>0 then b.ink(152,A+6,f,12)end
local H=y(aO-(be or aO))b.bold(340,A,y(aO)..(H~=0 and('  '..(H>0 and'+'or'')..H)or'')..(cJ and'  !'or''),126,19)A=A+32
end
A=A+4
aq(c(false,'Health'),a.health,t.startHealth,a.health<35)
aq(c(false,'Energy'),a.energy,t.startEnergy,a.energy<25)aq(c(false,'Food'),a.satiety,t.startSatiety,a.satiety<35)aq(c(false,'Stress'),a.stress or 0,t.startStress,(a.stress or 0)>=60)if t.diary and A<420 then A=b.wrap(c(false,'From the diary: ')..t.diary,A+6,444,23,4)end
local cj=z.diagnose(a,t)if cj.btn and cj.act and a.alive then
A=b.wrap(cj.body,A+8,444,23,4)+8
b.btn(8,N(A,560),464,60,cj.btn,cj.act)elseif b.Facts and A<510 then b.line(14,A+14,466,A+14);b.wrap(b.Owner.news()or b.Alive.news()or c(false,'Did you know? ')..b.Facts.line(),A+24,444,24,4)end
if z.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c(false,'Carry on, days left: ')..z.remainingDays,function()z.advanceTurn(z.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c(false,'Close'))
end
function z.pack()return table.concat({z.tempo,z.foodPlan,z.remainingDays},':')end
function z.reset()z.tempo,z.foodPlan,z.remainingDays,z.acc,z.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function z.unpack(V)
z.reset()if not V or V==''then return end
local dW,dt,hK=V:match('^([^:]+):(%d+):(%d+)$')if dW then z.tempo=dW;z.foodPlan=tonumber(dt)or 4;z.remainingDays=tonumber(hK)or 0;b.weekTempo=dW end
end
b.Week=z
d.reg('time_week',{advanceTurn=z.advanceTurn,
stepOneDay=z.stepOneDay,pack=z.pack,unpack=z.unpack,deal_cards=function(am)am[#am+1]={c(false,'Week plan: pace and food'),b.go('week_plan')}if z.lastReport then am[#am+1]={c(false,'Last result'),b.go('week_report')}end
end,screens={shift_event=gD,week_plan=gG,week_report=gH,},})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,au,ax,aP=b.L,b.esc,b.unesc,b.roll
local l,aa,D,p=b.World,b.Civic,b.Know,b.Hero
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local fR={{72,0,2100,2,{false,'Town orchestra'},2},{73,1908,1931,2,{false,'Cinema'},2},{74,0,2100,3,{false,'Town theatre'},2},{75,0,2100,3,{false,'Town theatre'},2},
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
}local function ia(e,aq)if not aq then return true end
if aq=='plant'then return(e.now or 0)>0 end
if type(aq)=='number'then return e.services and e.services[aq]and e.services[aq].open>0 end
if aq=='station'then return e.station end
if aq=='air'then return e.air end
for J,i in ipairs(e.cells)do
if aq=='ore'and l.oreAt(i)or aq=='wood'and l.B(i)==1 or aq=='farm'and(l.farmAt(i)or e.class==1)then return true end
for H=1,6 do
local G=l.near(i,H)if G and(aq=='farm'and l.farmAt(G)or aq=='ore'and l.oreAt(G)or aq=='water'and l.W(G)~=nil or aq=='wood'and l.B(G)==1 and l.W(G)==nil)then return true end
end
end
return false
end
local fE={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local u={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function u.role(U)return ca[U]or ca[1]end
function u.craftForCityPlant(e)return fE[e and e.items and e.items[1]or 1]or 3 end
function u.grade(q)return(q<=1 and q or 1+(q-1)*0.5)*0.85 end
function u.effectivePay(a,fY,aK)local ef=p.craftWageBonusPct(a,aK)return y(fY*(1.0+ef/100.0)),ef
end
function u.tierLabel(bB)if bB>=4 then return c(false,'Executive (4/4)')
elseif bB==3 then return c(false,'Senior (3/4)')elseif bB==2 then return c(false,'Specialist (2/4)')else return c(false,'Entry (1/4)')end
end
function u.listVacancies(g,ej,e3)local e=l.Cities()[g]
if not e or e.ghost then return{}end
local ed=aa.meanWeeklyWage(e)if not ed then return{}end
local a=b.person
local aY=aa.econState and aa.econState(e)or{id='stable',mult=1.0,ratio=0.85}local hX=((e.d and e.d.jobs>e.d.work)and 1.08 or 1.0)*(aY.mult or 1.0)
local fv=Q((b.elapsed or 0)/7)local aI={}local gt=b.Items and m(3,y((b.Items.weeklyRoomRent(e)or 6)*0.65))or 5
local gT=math.ceil((14+gt+(#e.cells>2 and 5 or 0))*1.1)local function ah(e8,gO,gg,gk,ei)
if ej and ej~=ei then return end
local t=ca[e8]if t[3]>1 and b.Days and b.Days.shut(g)then return end
local aK=gg or t[10]local e4=m(gT+(t[3]-1)*4,y(ed*u.grade(t[6])*hX))local ij,fX=u.effectivePay(a,e4,aK)
aI[#aI+1]={cid=g,roleId=e8,craftId=aK,tier=t[3],cat=ei,title=gk or c(t[4],t[5]),employer=gO,basePay=e4,weeklyPay=ij,bonusPct=fX,reqEdu=t[7],load=t[8],thresh=t[9]}end
if e.class==1 or l.farmAt(e.cells[1])then ah(1,c(false,'Local farm'),8,nil,1)end
if l.B(e.cells[1])==3 or e.class>=2 then
ah(3,c(false,'Tannery & leather shop'),1,c(false,'Tanner & leatherworker'),1)end
if e.services and e.services[18]and e.services[18].open>0 then ah(2,c(false,'Public works'),10,nil,1)end
if e.business and e.business[19]and e.business[19].open>0 then
local J,fg=aa.shopProfile(e,1)ah(4,fg,9,nil,1)if e.class>=2 then ah(6,fg,9,nil,1)end
end
if e.now>0 then
local a6=u.craftForCityPlant(e)local bL=l.product(e,1)..' №1'ah(3,bL,a6,p.craftName(a6)..c(false,' (apprentice)'),1)
ah(5,bL,a6,p.craftName(a6),1)if e.now>=2 then ah(7,bL,a6,nil,1)end
end
if e.class>=2 or e.now>0 then
ah(10,c(false,'Trade office'),11,nil,2)ah(20,c(false,'Town Gazette'),15,nil,2)end
if e.now>0 then
local bL=l.product(e,1)..' №1'
ah(11,bL,11,nil,2)if e.now>=2 then ah(8,bL,6,nil,2);ah(9,bL,6,nil,2)end
if e.class>=3 then ah(12,c(false,'City Bank'),11,nil,2)end
end
if e.services and e.services[3]and e.services[3].open>0 then
ah(13,c(false,'City Hospital'),12,nil,2)
ah(14,c(false,'City Hospital'),12,nil,2)if e.class>=3 then ah(15,c(false,'City Hospital'),12,nil,2)end
end
if e.services and e.services[1]and e.services[1].open>0 then
ah(16,c(false,'Town School'),13,nil,2)
end
if e.services and e.services[2]and e.services[2].open>0 then
ah(17,c(false,'University'),13,nil,2)end
if e.class>=2 then
ah(18,c(false,'Court chamber'),14,nil,2)if e.class>=3 then ah(19,c(false,'Prosecutor office'),14,nil,2)end
end
ah(21,c(false,'Town Hall'),16,nil,3)if e.class>=2 then
ah(22,c(false,'Municipal office'),16,nil,3)ah(23,c(false,'Mayor office'),16,nil,3)end
if e.class>=3 then
ah(24,c(false,'City Magistrate'),16,nil,3)
end
local hn=Q((b.elapsed or 0)/28)for q,s in ipairs(fR)do
if b.year>=s[2]and b.year<=s[3]and e.class>=s[4]and ia(e,s[7])and(e3 or aP(g*29+s[1],hn+61,100)<=(e.class>=3 and 50 or 42))then
ah(s[1],c(s[5][1],s[5][2]),nil,nil,s[6])end
end
if e3 or aY.id=='boom'then return aI end
local E={}local hE=y((aY.ratio or 0.8)*100)for dz,x in ipairs(aI)do
local w=aP(g*43+x.roleId*7+dz,fv+301,100)if w<=hE then E[#E+1]=x end
end
if#E==0 and#aI>0 and(e.now or 0)>0 then
E[1]=aI[(fv%#aI)+1]
end
return E
end
function u.findRegionalLeads(...)return(d.F[3025]or d.cold(3025,function()return aa,u,b,l,Q,m,N end))(...)end
function u.findPromotion(...)return(d.F[3026]or d.cold(3026,function()return u,b end))(...)end
function u.evaluate(a,X)if b.Politics and(b.Politics.mayorCid or 0)>0 then
return false,0,c(false,'A mayor cannot hold another job.')end
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return false,0,c(false,'You are in custody.')end
if(a.health or 90)<d.cfg.healthHeavyLock and X.load==3 then
return false,0,c(false,'Refused: health < 30 for heavy labor')end
if b.Maim then local cJ=b.Maim.unfit(a,X.roleId,X.craftId,X.load);if cJ then return false,0,c(false,'Refused: ')..cJ..'.'end end
if(a.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,c(false,'Welcome back to the ranks!')end
if(a.edu or 1)<X.reqEdu then
local hs=X.reqEdu==4 and c(false,'university degree (4/4) required')
or X.reqEdu==3 and c(false,'college diploma (3/4) required')or c(false,'school certificate (2/4) required')return false,0,c(false,'Refused: ')..hs
end
local aq=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local fd=(a.weeksExp or 0)+m(0,p.age(a)-22)*26
if fd<aq then
return false,0,c(false,'Refused: more weeks of work needed: ')..(aq-fd)end
local gf=p.craftLevel(a,X.craftId or 3)local g6=p.brainy(X.craftId)and((a.stats and a.stats[4]or 5)*2)or(X.load or 1)>=3 and(a.stats and a.stats[1]or 5)or(a.stats and a.stats[3]or 5)
local hZ=N(35,y(m(a.skills and a.skills.work or 5,gf)*0.5)+g6)local az=N(25,(a.weeksExp or 0)*3)local gK=N(15,((a.edu or 1)-1)*5)local cW=(a.hasRec and 15 or 0)if a.vet and a.vet.w==1 and(X.craftId==24 or X.craftId==16)then cW=cW+8 end
local f5=L((a.stats and a.stats[5]or 5)*2-4,0,16)+L(Q(b.Odds.fame(X.cid)/10),-8,6)
local dU=aP(X.cid*31+X.roleId,(b.elapsed or 0)+500,8)-4
if p.trait(a,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(b.elapsed or 0)-(b.Past and b.Past.freed or 0)<1095 then
return false,0,c(false,'Refused: no one with a record for three years.')
end
local dK=X.craftId==9 or p.brainy(X.craftId)local fh=(dK and b.Items and b.Items.hasItem(4))and 6 or 0
local bi=b.Goods and N(4,b.Goods.bonus('job'))or 0
if dK and(a.weeksExp or 0)<26 then
if p.trait(a,'scar')then bi=bi-5 end
if p.trait(a,'deaf')and not(b.Items and b.Items.hasItem(16))then bi=bi-6 end
if p.trait(a,'record')then bi=bi-8 end
elseif p.trait(a,'record')and(a.weeksExp or 0)<26 then bi=bi-4 end
local cZ=hZ+az+gK+cW+f5+dU+fh+bi
if X.thresh>0 and cZ<X.thresh then
local dV=cW==0 and c(false,'A recommendation helps')or az<12 and c(false,'Get more tenure')or c(false,'Get more skill')
if dK and fh==0 then dV=dV..c(false,' or a formal suit')end
return false,cZ,c(false,'Refused: ')..cZ..c(false,' points of ')..X.thresh..'. '..dV..'.'end
return true,cZ,c(false,'Hired!')
end
function u.begin(a,g,hz)if b.noJob or u.current or b.rollHero(100)>hz then return false end
local Y,b6
for J,X in ipairs(u.listVacancies(g,nil,true))do
if X.tier<=3 and u.evaluate(a,X)then
local G=p.craftLevel(a,X.craftId or 3)*2+(a.lastCraft==X.craftId and 30 or 0)+X.tier*4+b.rollHero(22)-(a.familyTier==3 and(a.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not b6 or G>b6 then Y,b6=X,G end
end
end
if not Y then return false end
local G=4+b.rollHero(L((p.age(a)-17)*12,6,180))u.current={cid=Y.cid,roleId=Y.roleId,craftId=Y.craftId or 3,posTitle=Y.title,tier=Y.tier or 1,employer=Y.employer,basePay=Y.basePay or Y.weeklyPay,
weeklyPay=Y.weeklyPay,hireDay=(b.elapsed or 0)-G*7,shiftsDone=0,weeksWorked=G,load=Y.load,leaveUntil=0,idle=0,raises=0}a.job,a.jobTitle=Y.roleId,Y.title..' · '..Y.employer
if G>=26 then a.hasRec=true end
D.record(g,'jobs',Y.title..' $'..Y.weeklyPay..c(false,'/wk'),Y.employer,true)
b.log(c(false,'Job'),c(false,'Your post: ')..Y.title..' ('..Y.employer..', $'..Y.weeklyPay..c(false,'/wk).'))return true
end
function u.apply(...)return(d.F[3027]or d.cold(3027,function()return d,u,D,c,b end))(...)end
function u.quit(hS)local r=u.current;local a=b.person
if not r or not a then return 0 end
if not hS and b.EduLaw and b.EduLaw.onJobQuit then b.EduLaw.onJobQuit()end
local ev=y(r.weeklyPay*N(5,r.shiftsDone or 0)/5)a.cash=a.cash+ev
u.current=nil
a.job=nil;a.jobTitle=nil
u.pendingEvent=nil
b.dirty=true
return ev
end
function u.guardLeaveTown(bG,e1)local r=u.current
local gq=bG and l.S(bG)or nil
if not r or gq==r.cid or(b.elapsed or 0)<(r.leaveUntil or 0)then
return e1()end
u.leaveCallback=e1
u.leaveDestName=l.shortPlace(bG)b.err=nil
b.screen='job_leave'return false
end
local function gB(...)return(d.F[3028]or d.cold(3028,function()return d,u,c,b,N,y end))(...)end
function u.workShift(dT)
local r=u.current;local a=b.person
if not r or not a then return 0,false end
if r.lastShiftDay==b.elapsed then return 0,nil end
if b.Trip and b.Trip.away()and not b.Trip.cur.f then return b.Trip.shift(),nil end
if(b.elapsed or 0)<(r.leaveUntil or 0)and l.S(b.hero)~=r.cid then
return 0,nil
end
local e=l.Cities()[r.cid]if not e or e.ghost or l.S(b.hero)~=r.cid then
u.quit()return 0,c(false,'Dismissed for absence (left employer town)')end
r.lastShiftDay=b.elapsed
if((a.chronic or 0)>0 or p.trait(a,'lungs'))and r.load==3 and b.rollHero(100)<=10 then
a.illness=m(a.illness or 0,1)return 0,c(false,'Dust triggered a coughing fit — shift interrupted!')end
local ck=(r.load==1 and 3 or r.load==2 and 5 or 7)+(dT=='hard'and 2 or 0)local c1=ck*8-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(r)or 0)
if p.trait(a,'lame')and r.load>=2 then c1=c1+6 end
if a.energy-c1<d.cfg.energyStop then
return 0,c(false,'Exhausted — shift stopped for rest!')end
a.energy=m(0,a.energy-c1)a.stress=L((a.stress or 0)+(dT=='hard'and 12 or 6)+((r.tier or 1)>=3 and 2 or 0),0,100)
local gZ=(a.stress or 0)>=d.cfg.burnoutStress and 0.5 or(dT=='mentor'and 1.5 or 1.0)local aJ=r.craftId or 3
local h9=b.Items and((aJ<=7 and b.Items.hasItem(5))or(aJ==6 and b.Items.hasItem(6)))and 1 or 0
local ap=p.craftLevel(a,aJ)local aM=m(1,y(2*gZ))+h9
if ap>=40 and b.rollHero(100)>(ap>=70 and 30 or 55)then aM=0 end
p.gainCraft(a,aJ,aM)r.weeklyPay=u.effectivePay(a,r.basePay or r.weeklyPay,r.craftId or 3)r.shiftsDone=(r.shiftsDone or 0)+1
if(r.craftId==15 or r.craftId==16)and b.Politics and b.Politics.addFame then
b.Politics.addFame(r.cid,r.roleId==23 and 2 or 1)end
b.hour=N(22,(b.hour or 8)+8)local bK=b.elapsed or 0
if b.weekday()==3 and not u.pendingEvent and(bK-(u.lastEventDay or-30))>=20 and b.rollHero(100)<=40 then
u.lastEventDay=bK
local cP=m(5,y(r.weeklyPay*0.16))
local cR=m(2,y(cP*0.5))local bp=(((u.lastEventIdx or 1)-1+b.rollHero(8))%9)+1
u.lastEventIdx=bp
if bp==1 then
u.pendingEvent={title=c(false,'Urgent Order on Shift'),desc=c(false,
'A rush order arrived. Boss offers +$'..cP..' for evening overtime, which conflicts with evening study.'),opts={{c(false,'Work late (+$'..cP..', +7 stress)'),function()
d.tx(function()a.cash=a.cash+cP;a.energy=m(0,a.energy-ck*2);b.hour=20
a.stress=L((a.stress or 0)+7,0,100);a.hasRec=true;u.pendingEvent=nil
end)end},{c(false,'Help 1h (+$'..cR..', keep evening)'),function()
d.tx(function()a.cash=a.cash+cR;a.energy=m(0,a.energy-ck)a.stress=L((a.stress or 0)+3,0,100);u.pendingEvent=nil
end)end},{c(false,'Decline & leave on time'),function()d.tx(function()u.pendingEvent=nil end)
end},}}elseif bp==2 then
u.pendingEvent={title=c(false,'Mentoring a Newcomer'),desc=c(false,'A green rookie joined your unit. Coaching them takes patience, but earns respect and skill mastery.'),
opts={{c(false,'Mentor rookie (+4 skill, rec, +5 stress)'),function()d.tx(function()p.gainCraft(a,r.craftId or 3,4);a.hasRec=true
a.stress=L((a.stress or 0)+5,0,100);u.pendingEvent=nil
end)
end},{c(false,'Show basics (+2 skill)'),function()d.tx(function()p.gainCraft(a,r.craftId or 3,2);u.pendingEvent=nil end)end},{c(false,'Focus on own quota'),function()d.tx(function()u.pendingEvent=nil end)
end},}}elseif bp==3 then
local dr=m(4,y(r.weeklyPay*0.12))u.pendingEvent={title=c(false,'Batch Defect / Audit Glitch'),desc=c(false,
'Someone left a flaw before inspection. Fixing it yourself costs stamina; ignoring it risks a $'..dr..' shift fine.'),opts={{c(false,'Fix it yourself (-14 en, +3 skill, +$'..cR..')'),function()
d.tx(function()a.energy=m(0,a.energy-14);a.cash=a.cash+cR
p.gainCraft(a,r.craftId or 3,3);u.pendingEvent=nil
end)end},{c(false,'Report formally (+4 stress)'),function()d.tx(function()a.stress=L((a.stress or 0)+4,0,100);u.pendingEvent=nil end)
end},{c(false,'Hope nobody notices (risk -$'..dr..')'),function()d.tx(function()if b.rollHero(100)<=55 then a.cash=m(0,a.cash-dr)end
u.pendingEvent=nil
end)end},}}elseif bp>=5 then
local function aL(e)
return function()d.tx(function()a.cash=m(0,a.cash+(e.cash or 0));a.energy=L(a.energy+(e.en or 0),0,100)a.stress=L((a.stress or 0)+(e.st or 0),0,100);a.mood=L((a.mood or 60)+(e.mood or 0),0,100)a.health=L(a.health+(e.hp or 0),1,100)if e.skill then p.gainCraft(a,r.craftId or 3,e.skill)end
if e.rec then a.hasRec=true end
if e.fame and b.Politics then b.Politics.addFame(r.cid,e.fame)end
if e.trust then for J,i in ipairs(D.contacts)do if i.cid==r.cid then i.trust=L((i.trust or 20)+e.trust,0,100)end end end
u.pendingEvent=nil
end)end
end
local g3=r.load>=2
local fC={[5]={c(false,'Late wages'),c(false,'The till is empty and the foreman asks everyone to wait. People want to go to the owner.'),{c(false,'Go with them (+6 stress, +6 trust)'),aL{st=6,trust=6,cash=3}},
{c(false,'Settle your own quietly (+$4)'),aL{cash=4,trust=-3}},{c(false,'Wait in silence (+3 stress)'),aL{st=3}}},[6]={g3 and c(false,'A coworker is hurt')or c(false,'A colleague is ill'),c(false,'The person next to you cannot work, but the shift must be finished.'),
{c(false,'Work for two (-16 en, recommendation)'),aL{en=-16,rec=true,trust=5}},{c(false,'Help and call a medic (-6 en, +4 trust)'),aL{en=-6,trust=4}},{c(false,'Do only your part (-4 trust)'),aL{trust=-4}}},
[7]={c(false,'Town inspection'),c(false,'An inspector asks how things are run here. The boss is watching you.'),{c(false,'Tell the truth (+6 fame, +8 stress)'),aL{fame=6,st=8}},
{c(false,'Stay vague (+2 stress)'),aL{st=2}},{c(false,'Praise the boss (+$5, -3 trust)'),aL{cash=5,trust=-3}}},[8]={c(false,'A staff party'),c(false,'An anniversary tonight. Everyone chips in $3 and tomorrow starts early.'),
{c(false,'Stay to the end (-$3, -10 en, -12 stress)'),aL{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c(false,'Drop in for an hour (-$3, -5 stress)'),aL{cash=-3,st=-5,trust=2}},
{c(false,'Go home to sleep (+6 en)'),aL{en=6,trust=-1}}},[9]={c(false,'New equipment'),c(false,'New equipment has arrived and nobody knows how to use it. The manual is thick.'),
{c(false,'Figure it out (-12 en, +5 skill)'),aL{en=-12,skill=5}},{c(false,'Learn together (-5 en, +2 skill)'),aL{en=-5,skill=2,trust=2}},{c(false,'Keep to the old way'),aL{}}},
}local S=fC[bp]u.pendingEvent={title=S[1],desc=S[2],opts={S[3],S[4],S[5]}}else
u.pendingEvent={title=c(false,'Efficiency Idea at Work'),desc=c(false,
'You spotted a way to streamline work at '..r.employer..'. Drafting it raises your base pay!'),opts={{c(false,'Implement idea (-12 en, base pay +$3/wk!)'),function()d.tx(function()a.energy=m(0,a.energy-12)
if(r.raises or 0)<3 then r.basePay=(r.basePay or r.weeklyPay)+3;r.raises=(r.raises or 0)+1 end
r.weeklyPay=u.effectivePay(a,r.basePay,r.craftId or 3)b.log(c(false,'Career'),c(false,'Pay raised to $'..r.weeklyPay..'/wk!'))
u.pendingEvent=nil
end)end},{c(false,'Share with coworkers (+trust)'),function()d.tx(function()a.mood=L((a.mood or 60)+8,0,100)for J,i in ipairs(D.contacts)do if i.cid==r.cid then i.trust=L((i.trust or 20)+6,0,100)end end
u.pendingEvent=nil
end)end},{c(false,'Keep quiet (save energy)'),function()d.tx(function()u.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function u.closePayWeek(j)local r=u.current;local a=b.person
if not r or not a then return 0 end
local bx=b.weekTempo=='hard'and 1.15 or b.weekTempo=='mentor'and 0.90 or 1.0
local dm=r.shiftsDone or 0
local al=y(r.weeklyPay*N(6,dm)/5*bx)if al>0 and b.EduLaw and b.EduLaw.garnish then al=al-b.EduLaw.garnish(al)end
al=m(0,al-(r.owed or 0));r.owed=nil
a.cash=a.cash+al
r.shiftsDone=0
if dm==0 then
if(b.elapsed or 0)-(r.hireDay or 0)>=6 and(b.elapsed or 0)>(r.leaveUntil or 0)then
r.idle=(r.idle or 0)+1
if r.idle>=2 then
b.log(c(false,'Job'),c(false,'Dismissed for absence: '..r.employer..'.'))
if j then j.stopReason=c(false,'Dismissed: two weeks without a single shift.')end
u.quit()end
end
return al
end
r.idle=0
if dm<3 then return al end
r.weeksWorked=(r.weeksWorked or 0)+1
a.weeksExp=(a.weeksExp or 0)+1
if r.weeksWorked%4==0 then a.hasRec=true end
if a.stats then
local q=r.load==3 and 1 or r.load==2 and 2 or((r.craftId or 0)==16 or(r.craftId or 0)==15)and 5 or p.brainy(r.craftId)and 4 or 3
local ay=a.stats[q]or 5
b.Odds.xp(3);b.Odds.grow(q,ay<5 and 16 or ay<7 and 8 or 4)end
if r.weeksWorked==4 then
D.addContact(c(false,'Supervisor ')..aa.mayor({originId=r.cid+3}),r.employer,r.cid,10)end
if b.Events and b.Events.onPayWeek then b.Events.onPayWeek(r,j)end
return al
end
local function gC(...)return(d.F[3029]or d.cold(3029,function()return d,aa,p,u,c,b,l,Q,N end))(...)end
function u.pack()local r=u.current
if not r then return''end
return table.concat({r.cid,r.roleId,au(r.employer),r.weeklyPay,r.hireDay,r.shiftsDone,
r.weeksWorked,r.load,r.craftId or 3,r.basePay or r.weeklyPay,au(r.posTitle or''),r.tier or 1,r.leaveUntil or 0},':')end
function u.unpack(V)u.current=nil;u.pendingEvent=nil;u.leaveCallback=nil
if not V or V==''then return end
local a={}for k in(V..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=8 and a[1]~=''then
local e6=tonumber(a[2])or 1
local t=ca[e6]or ca[1]local eZ=(a[11]and a[11]~='')and ax(a[11])or c(t[4],t[5])u.current={cid=tonumber(a[1]),roleId=e6,employer=ax(a[3]),weeklyPay=tonumber(a[4]),hireDay=tonumber(a[5]),shiftsDone=tonumber(a[6]),
weeksWorked=tonumber(a[7]),load=tonumber(a[8]),craftId=tonumber(a[9])or t[10]or 3,basePay=tonumber(a[10])or tonumber(a[4]),posTitle=eZ,tier=tonumber(a[12])or t[3]or 1,leaveUntil=tonumber(a[13])or 0,}if b.person then
b.person.job=u.current.roleId
b.person.jobTitle=eZ..' · '..u.current.employer
end
end
end
b.Jobs=u
d.reg('jobs_career',{workShift=u.workShift,closePayWeek=u.closePayWeek,quit=u.quit,guardLeaveTown=u.guardLeaveTown,pack=u.pack,extra=function()local r=u.current or{}
return{ed=u.lastEventDay,ei=u.lastEventIdx,sd=r.lastShiftDay,idle=r.idle,raises=r.raises,ow=r.owed}end,setExtra=function(k)u.lastEventDay,u.lastEventIdx=k.ed or-30,k.ei or 0
if u.current then u.current.lastShiftDay,u.current.idle,u.current.raises=k.sd,k.idle or 0,k.raises or 0;u.current.owed=k.ow end
end,unpack=u.unpack,deal_cards=function(am)if u.current then
am[#am+1]={(u.current.posTitle or c(false,'Job'))..': $'..u.current.weeklyPay..c(false,'/wk (')..u.current.shiftsDone..'/5)',b.go('jobs')}end
end,screens={jobs=gC,job_leave=gB},
})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,au,ax,aP=b.L,b.esc,b.unesc,b.roll
local l,aa,D,p,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local O={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function e7(bI)local Y=0
for H=1,6 do
local cp=l.near(bI,H)local t=cp and l.road(bI,cp)if t then
local aT=type(t)=='number'and l.Roads()[t]or type(t)=='table'and t or nil
local el=aT and(tonumber(aT[3])or 1)or 1
if el>Y then Y=el end
end
end
return Y
end
local function dL(...)return(d.F[3030]or d.cold(3030,function()return D,aV,O,b,l end))(...)end
O.ride=dL
local function g8(bI)if l.W(bI)~=nil then return true end
for H=1,6 do
local cp=l.near(bI,H)if cp and l.W(cp)~=nil then return true end
end
return false
end
function O.syncHere()local g0=b.Items and b.Items.hasItem(8)or false
local eJ=false
local ea=false
if O.activeVid>0 then
local x=O.getVehicle(O.activeVid)
if not x or x.hex~=b.hero then O.activeVid=0 end
end
for J,x in ipairs(O.vehicles)do
if x.hex==b.hero then
if O.activeVid==0 and x.cond>0 then O.activeVid=x.id end
if x.kind=='boat'and x.cond>0 then eJ=true end
if x.id==O.activeVid and x.cond>0 then
if x.kind=='car'and(x.fuel or 0)>0 then ea=true end
end
end
end
b.boat=g0 or eJ
b.car=ea
end
function O.getVehicle(ig)for J,x in ipairs(O.vehicles)do if x.id==ig then return x end end
return nil
end
function O.vehiclesAt(bI)
local E={}for J,x in ipairs(O.vehicles)do if x.hex==bI then E[#E+1]=x end end
return E
end
function O.cargoBonus()local x=O.getVehicle(O.activeVid)if not x or x.hex~=b.hero or x.cond<=0 then return 0,0 end
if O.spec and x.m then local M=O.spec(x);return M[11],M[12]end
if x.kind=='car'then return 120,180 end
if x.kind=='cart'then return 60,90 end
if x.kind=='boat'then return 50,80 end
return 0,0
end
function O.buyVehicle(...)return(d.F[3031]or d.cold(3031,function()return d,c,O,b,l,m end))(...)end
function O.refuelOrRepair(...)return(d.F[3032]or d.cold(3032,function()return d,c,O,b,N end))(...)end
function O.driveTo(bG)return b.Way.start('ride',bG)end
O.roadClass,O.shore=e7,g8
function O.listTickets(...)return(d.F[3033]or d.cold(3033,function()return c,b,l,m,aP,y end))(...)end
function O.buyTicket(...)return(d.F[3034]or d.cold(3034,function()return d,c,b,l,m,N,dL,aP end))(...)end
function O.checkHitchhike(...)return(d.F[3035]or d.cold(3035,function()return p,c,O,b,l,L,m,e7,aP end))(...)end
local function g_(bG,a7)
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(bG,a7)else a7()end
end
local function gF(...)return(d.F[3036]or d.cold(3036,function()return d,p,c,O,b,l,g_,m,N,dL end))(...)end
function O.tripOptions(il)O.syncHere()local x=O.getVehicle(O.activeVid)if x and x.hex==b.hero and x.cond>0 then
local a_=c(false,'Go by: ')..O.name(x)
b.btn(8,N(600,il+8),464,62,a_,function()local e9=function()local dI,Z=O.driveTo(b.sel)if not dI then b.err=Z end
end
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(b.sel,e9)else e9()end
end)return true
end
end
function O.pack()
local d2={}for J,x in ipairs(O.vehicles)do
d2[#d2+1]=table.concat({x.id,x.kind,x.hex,x.cond,x.fuel or 0},':')end
return O.activeVid..'|'..table.concat(d2,',')..'|'end
function O.unpack(V)O.vehicles,O.activeVid={},0
if not V or V==''then return end
local fV,ih=V:match('^(%d+)|([^|]*)|(.*)$')O.activeVid=tonumber(fV)or 0
for aN in(ih or''):gmatch('[^,]+')do
local U,dC,dy,di,gU=aN:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if U then
O.vehicles[#O.vehicles+1]={id=tonumber(U),kind=dC,hex=tonumber(dy),cond=tonumber(di),fuel=tonumber(gU)}
end
end
O.syncHere()end
b.Transit=O
d.reg('transit',{syncHere=O.syncHere,cargoBonus=O.cargoBonus,tripOptions=O.tripOptions,pack=O.pack,unpack=O.unpack,screens={transit=gF,},})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aP=b.L,b.roll
local l,aa,D,p=b.World,b.Civic,b.Know,b.Hero
local n={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function n.getFame(g)return(g and n.fame[g])or 0 end
function n.addFame(g,bX)if not g then return 0 end
if(bX or 1)>1 and b.Odds and b.Odds.has('name')then bX=y(bX*1.5)end
n.fame[g]=L((n.fame[g]or 0)+(bX or 1),-100,100)return n.fame[g]end
function n.ensureCityGov(...)return(d.F[3037]or d.cold(3037,function()return n,b,l,L,m,y end))(...)end
function n.changeApproval(g,bX)n.ensureCityGov(g)n.approval[g]=L((n.approval[g]or 55)+bX,0,100)return n.approval[g]end
n.YEAR=312
function n.flow(g)local e=l.Cities()[g]local c2=aa.meanWeeklyWage(e)or 25
local fx=m(60,e.d and e.d.work or 0)local al=1.0*fx*c2
local fb=1.0*(e.turnover or 0)/n.YEAR
return{wage=c2,work=fx,pay=al,sales=fb,people=al*0.06,firms=N(fb*0.025,al*0.06),land=al*0.01}end
function n.base(g)local f=n.flow(g);return m(400,y(f.people+f.firms+f.land))end
function n.k(g)return m(6,160*(n.base(g)/80000)^0.85)end
function n.big(g,G)if G==0 then return 0 end
local x,M=math.abs(G)*n.k(g),1
while x/M>=100 do M=M*10 end
return y(x/M)*M*(G<0 and-1 or 1)end
function n.cityBudgetNumbers(...)return(d.F[3038]or d.cold(3038,function()return n,b,l,m,y end))(...)end
function n.mayorSalary()if n.mayorCid<=0 then return 0 end
local e=l.Cities()[n.mayorCid]if not e or e.ghost then return 0 end
return m(40,y((aa.meanWeeklyWage(e)or 25)*2.0))end
function n.pollSupport(...)return(d.F[3039]or d.cold(3039,function()return p,D,n,b,l,L,Q,m,N,y end))(...)end
function n.giveSpeech(...)return(d.F[3040]or d.cold(3040,function()return d,p,c,n,b,Q,m end))(...)end
function n.runCampaignAds(...)return(d.F[3041]or d.cold(3041,function()return d,p,c,n,b,l end))(...)end
function n.runForMayor(...)return(d.F[3042]or d.cold(3042,function()return d,c,n,b,l,L,aP end))(...)end
function n.adjustTax(...)return(d.F[3043]or d.cold(3043,function()return d,c,n,b,L end))(...)end
function n.mayorDecree(...)return(d.F[3044]or d.cold(3044,function()return d,aa,c,n,b,l,N end))(...)end
local function f7(e,H)local g=e.id or 0
if g==0 then for C,i in ipairs(l.Cities())do if i==e then g=C;break end end end
local F=n.acts[g]if not F then return end
for J,q in ipairs({'care','clean','safe'})do
if F[q]then H[q]=L((H[q]or 5)+F[q][1],0,10)end
end
if F.care and e.services[3]then e.services[3].open=m(1,e.services[3].open)end
if F.safe and e.services[4]then e.services[4].open=m(1,e.services[4].open)end
if F.edu then for M=1,2 do if e.services[M]then e.services[M].open=m(1,e.services[M].open)end end end
end
local function e5(a,j,bJ,h5)n.mayorCid=0;a.jobTitle=nil
n.lastActionMsg=bJ
b.log(h5,bJ)if j then j.stopReason=bJ end
end
local function h1(a,j)local cg=false
for g,F in pairs(n.acts)do
for q,x in pairs(F)do
x[2]=x[2]-1
if x[2]<=0 then F[q]=nil;cg=true end
end
if not next(F)then n.acts[g]=nil end
end
local g=n.mayorCid
local e=g>0 and l.Cities()[g]if g>0 and(not e or e.ghost)then n.mayorCid=0;g=0 end
if g<=0 then if cg then aa.refresh()end;return end
local dS,a4,aD=n.ensureCityGov(g)local J,J,ht=n.cityBudgetNumbers(g)a4=a4+ht
if dS>=16 then aD=aD-5
elseif dS>=13 then aD=aD-2
elseif dS<=6 then aD=aD+2 end
if b.Mayor then
n.approval[g]=aD
aD=aD+b.Mayor.week(a,g,j)if n.mayorCid~=g then return end
end
if a4<0 then
aD=aD-6
local F=n.acts[g]or{};n.acts[g]=F
F.clean={m(-4,(F.clean and F.clean[1]or 0)-1),12};cg=true
n.lastActionMsg=c(false,'Empty treasury ('..b.dollars(a4)..'): services go unpaid, cleanliness and approval drop.')
b.log(c(false,'Mayor'),n.lastActionMsg)else
local aE=b.rollHero(100)if aE<=8 then
local F=n.acts[g]or{};n.acts[g]=F
F.clean={m(-4,(F.clean and F.clean[1]or 0)-2),8};cg=true;aD=aD-4
n.lastActionMsg=c(false,'A sewer main burst: muddy streets, approval -4%.')
b.log(c(false,'Mayor'),n.lastActionMsg)elseif aE>=92 then
local ez=n.big(g,130);a4=a4+ez;aD=aD+3
n.lastActionMsg=c(false,'The fair brought the treasury ')..b.dollars(ez)..c(false,', approval +3%.')
end
end
if cg then aa.refresh()end
n.treasury[g],n.approval[g]=a4,L(y(aD),0,100)if n.approval[g]<22 or a4<-n.base(g)then
n.treasury[g]=m(0,a4)e5(a,j,c(false,'The council voted no confidence: you are no longer mayor.'),c(false,'Impeached'))
return
end
local fa=n.mayorSalary()a.cash=a.cash+fa
if j then j.earned=(j.earned or 0)+fa end
a.weeksExp=(a.weeksExp or 0)+1
n.termWeeksLeft=m(0,n.termWeeksLeft-1)if n.termWeeksLeft==0 and b.Mayor then b.Mayor.reelect(a,g)
elseif n.termWeeksLeft==0 then
n.lastRunDay=-999
e5(a,j,c(false,'Your term as mayor is over. You may run again.'),c(false,'Mayor'))end
end
local function es(...)return(d.F[3045]or d.cold(3045,function()return d,aa,c,n,b,l,m end))(...)end
function n.pack()for g in pairs(n.old)do if l.Cities()[g]then n.ensureCityGov(g)end end
local ds,dZ,cz,da={},{},{},{}for g,x in pairs(n.fame)do if x~=0 then ds[#ds+1]=g..':'..x end end
for g,x in pairs(n.cityTax)do dZ[#dZ+1]=g..':'..x end
for g,x in pairs(n.treasury)do cz[#cz+1]=g..':'..x end
for g,x in pairs(n.approval)do da[#da+1]=g..':'..x end
return table.concat({n.mayorCid,n.termWeeksLeft,table.concat(ds,','),table.concat(dZ,','),table.concat(cz,','),table.concat(da,','),2
},'|')end
function n.unpack(V)n.fame,n.cityTax,n.treasury,n.approval={},{},{},{}n.mayorCid,n.termWeeksLeft,n.lastActionMsg=0,0,nil
n.acts,n.lastDecree,n.old={},{},{}
n.lastSpeechDay,n.lastAdsDay,n.lastRunDay=-9,-9,-999
if not V or V==''then return end
local a={}for k in(V..'|'):gmatch('([^|]*)|')do a[#a+1]=k end
n.mayorCid=tonumber(a[1])or 0
n.termWeeksLeft=tonumber(a[2])or 0
local function cU(h3,gI)
for aN in(h3 or''):gmatch('[^,]+')do
local q,x=aN:match('^(%d+):([%-%d]+)$')if q then gI[tonumber(q)]=tonumber(x)end
end
end
cU(a[3],n.fame);cU(a[4],n.cityTax)cU(a[5],n.treasury);cU(a[6],n.approval)if a[7]~='2'then n.old,n.treasury=n.treasury,{}end
end
b.Politics=n
d.reg('politics',{getFame=n.getFame,addFame=n.addFame,changeApproval=n.changeApproval,mayorSalary=n.mayorSalary,runForMayor=n.runForMayor,week_end=h1,city_mod=f7,extra=function()
return{sp=n.lastSpeechDay,ad=n.lastAdsDay,run=n.lastRunDay,acts=n.acts,dec=n.lastDecree}end,setExtra=function(k)n.lastSpeechDay,n.lastAdsDay,n.lastRunDay=k.sp or-9,k.ad or-9,k.run or-999
n.acts,n.lastDecree=k.acts or{},k.dec or{}
if next(n.acts)and#l.Cities()>0 then aa.refresh()end
end,pack=n.pack,unpack=n.unpack,deal_cards=function(am)if n.mayorCid>0 then
local g=n.mayorCid
local e=l.Cities()[g]local J,a4,aD=n.ensureCityGov(g)
am[#am+1]={c(false,'Mayor ')..(e and l.title(e)or'?')..': '..c(false,'treas ')..b.dollars(a4)..' · '..aD..'%',b.go('politics')}end
end,screens={mayor=es,politics=es},})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,au,ax,aP=b.L,b.esc,b.unesc,b.roll
local l,aa,D,p,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local function b5(k)return Q(k*100+0.5)/100 end
local o={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function o.countryLaw(cN)cN=cN or 1
local dP=(b.seed or 1)+cN*97
local f_=(dP%3)
local gn=(dP%4==0)local gd=L(4+(dP%6)+(b.year>=1970 and 1 or 0),2,10)return{country=cN,betRule=f_,debtArrest=gn,courtIndep=gd,}end
function o.localClinicState(g)local e=l.Cities()[g]if not e or e.ghost then return'none',c(false,'No clinic in settlement')end
local ha=D.visited[g]or D.get(g,'clinic')if not ha and l.S(b.hero)~=g and not b.debug then
return'unknown',c(false,'Not checked yet (ask locals or call)')end
local fj=e.services and e.services[3]
if not fj then return'none',c(false,'No hospital here')end
if fj.open<=0 then return'closed',c(false,'Local hospital is closed')end
local hJ=(e.d.care<=2)and(aP(g*13,(b.elapsed or 0)+77,100)<=45)if hJ then return'full',c(false,'Hospital open, but no beds today')end
return'open',c(false,'Admissions open (doctor on duty)')end
function o.findNearestClinics(...)return(d.F[3046]or d.cold(3046,function()return b,l end))(...)end
function o.visitClinic(...)return(d.F[3047]or d.cold(3047,function()return d,o,p,D,c,b end))(...)end
function o.charityVisit(...)return(d.F[3048]or d.cold(3048,function()return d,o,p,c,b end))(...)end
function o.availableCourse(...)return(d.F[3049]or d.cold(3049,function()return c,b,l end))(...)end
function o.findNearestSchools(...)return(d.F[3050]or d.cold(3050,function()return aa,o,b,l,m end))(...)end
function o.enroll(...)return(d.F[3051]or d.cold(3051,function()return d,o,c,b,l,m end))(...)end
function o.onJobQuit()local K,a=o.bond,b.person
if not K or not a then return end
local gJ=m(1,y(K.fee*K.weeks/8))local eY=N(a.cash,gJ)a.cash=a.cash-eY;a.rentDebt=a.rentDebt or 0
o.bond=nil
if o.course then o.course.sponsored=false end
b.log(c(false,'Study'),c(false,'Tuition bond broken: paid back $'..eY..'.'))end
local function eG(aR,j)local a=b.person
a.edu=m(a.edu or 1,aR.targetEdu)if a.stats then
b.Odds.grow(4,100);b.Odds.read(15);b.Odds.xp(50)
if aR.targetEdu>=4 then b.Odds.grow(6,100)end
end
o.course=nil
local bJ=c(false,'Graduated: ')..aR.name..c(false,'. Intellect ')..a.stats[4]..'/10.'b.log(c(false,'Diploma'),bJ)if j then j.stopReason=bJ else b.err=bJ end
end
function o.accrueLoanDays(R,eq)if not R or R.principal<=0 or eq<=0 then return 0 end
local aC=b5(R.principal*R.rate*eq/365.0)R.accruedInt=b5((R.accruedInt or 0)+aC)return aC
end
function o.payLoan(...)return(d.F[3052]or d.cold(3052,function()return d,b,m,N,b5 end))(...)end
function o.creditLimit(...)return(d.F[3053]or d.cold(3053,function()return o,b,Q,m end))(...)end
function o.finance(aX)
local cu=math.ceil(aX*0.4);local G=aX-cu
for J,ab in ipairs(o.loans)do if ab.kind=='biz'and ab.principal>0 then return nil,c(false,'Pay off the earlier business loan first.')end end
if b.person.traits and b.person.traits.record then return nil,c(false,'With a record the bank gives no business loan.')end
return cu,G,math.ceil(G*0.0075)end
function o.buyOnCredit(...)return(d.F[3054]or d.cold(3054,function()return o,b,l,m end))(...)end
local function hI(R,j)local Y,x
for G,f in ipairs(b.Biz.firms)do local k=b.Biz.liquidationValue(f);if not f.illegal and k>(x or 0)then Y,x=G,k end end
if not Y then return end
local aw,a=b.Biz.firms[Y].name,b.person
b.Biz.closeAndSellFirm(Y)
o.payLoan(R,N(a.cash,R.principal+R.accruedInt))if j then j.stopReason=c(false,'The bank sold your business for the debt: ')..aw..'.'end
end
function o.garnish(al)local dR=0
for J,R in ipairs(o.loans)do
if R.principal>0 and(R.stage or 0)>=3 then
local k=N(Q(al/4),math.ceil(R.principal+R.accruedInt))if k>0 then
local C=N(R.accruedInt,k)R.accruedInt=b5(R.accruedInt-C)R.principal=m(0,b5(R.principal-(k-C)))dR=dR+k
end
break
end
end
return dR
end
function o.takeLoan(...)return(d.F[3055]or d.cold(3055,function()return d,o,c,b,l,Q,m,b5 end))(...)end
function o.arrestChance(dh,fZ)local hR=dh and dh.d and dh.d.safe or 5
local M=b.Odds and b.person and b.person.stats and(b.Odds.s(4)-5)*3+(b.Odds.s(6)-5)*2+(b.Odds.s(3)-5)*2 or 0
return L((fZ or 18)+hR*6-M,5,95)end
function o.mercy(dD)return b.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{Q(b.Odds.fame(dD.cid)/5),{false,'your name'}},{dD.hasLawyer and 22 or 0,{false,'the lawyer'}},{dD.speech or 0,{false,'your speech'}},{b.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*N(4,b.Prison and b.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function o.commitTheft(...)return(d.F[3056]or d.cold(3056,function()return d,o,D,c,b,l,L,m end))(...)end
local d6={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
verdict={false,'Executed by sentence of the court'},work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function o.epitaph()local a=b.person
local i=d6[a.deathCause or'exhaustion']or d6.exhaustion
local dw=c(i[1],i[2])if b.ru and a.sex==2 then dw=dw:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return dw..', '..l.shortPlace(b.hero)..', '..p.age(a)..c(false,' y')
end
function o.lifeSummary()local a=b.person
local E={}local dv,Y=0,nil
dv=b.Items and#b.Items.allProps()or 0
for J,i in ipairs(D.contacts)do if not Y or(i.trust or 0)>Y.trust then Y=i end end
E[#E+1]=c(false,'Lived in the game: ')..Q((b.elapsed or 0)/365)..c(false,' y ')..((b.elapsed or 0)%365)..c(false,' d. Weeks worked: ')..(a.weeksExp or 0)..c(false,'.')
E[#E+1]=c(false,'Left behind: ')..b.dollars(a.cash)..(dv>0 and(c(false,', houses: ')..dv)or'')..((b.Biz and#b.Biz.firms>0)and(c(false,', firms: ')..#b.Biz.firms)or'')..'.'local b6,ap=0,0
for q,x in pairs(a.crafts or{})do if x>ap then b6,ap=q,x end end
if ap>0 then E[#E+1]=c(false,'Best craft: ')..p.craftName(b6)..' '..ap..'/100.'end
if Y and Y.trust>=30 then E[#E+1]=c(false,'Remembered by: ')..Y.name..'.'end
if b.Past then
local ak={}for C=2,#b.Past.life do local S=b.Past.life[C];if S[4]then ak[#ak+1]=S[2]..': '..S[3]end end
for C=m(1,#ak-2),#ak do E[#E+1]=ak[C]end
end
if b.Story and b.Story.epitaphLine then local M=b.Story.epitaphLine();if M then E[#E+1]=M end end
return E
end
function o.checkDeathBio()local a=b.person
if a and not a.alive and not o.bioSaved then
o.bioSaved=true
if b.Jobs and b.Jobs.current then b.Jobs.current=nil;a.job=nil end
local im=p.birthYear(a)..'–'..b.year
local ew=o.epitaph()local gX=table.concat(p.bioLines(a),'\n')..'\n'..table.concat(o.lifeSummary(),'\n')..'\n'..ew
if aV then aV.saveCompletedBio(a.name,im,ew,gX)end
b.dirty=true
b.screen='bio_end'end
end
local function hB(a,j)if o.recovery then
o.recovery.daysLeft=o.recovery.daysLeft-1
p.heal(a,3)if o.recovery.daysLeft<=0 then
a.illness=0
o.recovery=nil
end
end
local aR=o.course
local cA=b.weekday()if aR and cA>=2 and cA<=4 and o.prisonDays<=0 then
if(b.hour or 16)<18 and a.energy>=14 and l.S(b.hero)==aR.cid then
a.energy=m(0,a.energy-10)aR.classesDone=aR.classesDone+1
if aR.classesDone>=aR.classesNeed then eG(aR,j)end
else
aR.missed=(aR.missed or 0)+1
end
end
local gi=l.C(b.hero)for J,R in ipairs(o.loans)do
if R.principal>0 then
o.accrueLoanDays(R,1)if(b.elapsed or 0)>=R.nextDueDay then
R.nextDueDay=(b.elapsed or 0)+7
if a.cash>=R.weeklyPay then
o.payLoan(R,N(R.principal+R.accruedInt,R.weeklyPay))
else
local hr=gi==R.country
R.stage=(R.stage or 0)+1
if R.stage>=4 and R.kind=='biz'then hI(R,j)elseif R.stage==1 and j then
j.stopReason=c(false,'Loan payment overdue: $')..R.weeklyPay..'.'elseif R.stage==3 and j then
j.stopReason=c(false,'The bank will take a quarter of your wages.')elseif R.stage==4 and j then
j.stopReason=c(false,'Court debt judgment issued')elseif R.stage>=5 and hr and R.kind~='family'and o.countryLaw(R.country).debtArrest and o.prisonDays==0 then
o.prisonDays=7;R.stage=2
if b.Prison then b.Prison.enter(7)end
if j then j.stopReason=c(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
if o.prisonDays>0 then b.Code.day(a,j);if not a.alive then return end
else o.hearing(a,j)end
if o.prisonDays>0 then
o.prisonDays=o.prisonDays-1
o.servedDays=(o.servedDays or 0)+1
a.stress=L((a.stress or 0)+2,0,100)if o.prisonDays==0 then
b.log(c(false,'Court'),c(false,'Sentence served, you are free.'))
if j then j.stopReason=c(false,'Sentence served, you are free.')end
end
end
o.checkDeathBio()end
local function gz(...)return(d.F[3057]or d.cold(3057,function()return d,o,p,c,b,l,m end))(...)end
local function hF(t)return string.format('%.1f%%',t*100)end
local function dn(...)return(d.F[3058]or d.cold(3058,function()return d,o,p,D,c,b,l,Q,eG,m,N,hF end))(...)end
local function gu()local a=b.person
if not a then b.screen='start';return end
b.header(c(false,'A life has ended'))b.bold(16,92,a.name,448,30)b.text(16,134,p.birthYear(a)..'–'..b.year,448,22)local A=b.wrap((o.epitaph()..'.'):gsub('%.%.$','.')..(a.deathNote and' '..a.deathNote or''),172,444,26)+8
b.line(14,A,466,A);A=A+10
for J,M in ipairs(o.lifeSummary())do A=b.wrap(M,A,444,26)+8 end
local eR=p.bioLines(a)local eM=b.Family and#b.Family.heirs()or 0
for C=1,#eR do if A<(eM>0 and 420 or 500)then A=b.wrap(eR[C],A,444,22,2)+6 end end
if eM>0 then b.btn(8,496,464,64,c(false,'Go on as your child'),b.go('heir'))end
b.btn(8,568,464,64,c(false,'Start a new life'),function()b.inGame=false;b.Guide.newGame()end)b.btn(8,640,228,58,c(false,'The evening paper'),b.go('obit'))b.btn(244,640,228,58,c(false,'Hall of biographies'),function()b.inGame=false;b.open('roster',3)end)
b.btn(8,706,464,58,c(false,'Main screen'),function()b.inGame=false;b.screen='start'end)end
function o.pack()local i=o.course
local gh=i and table.concat({i.targetEdu,i.cid,au(i.name),i.classesNeed,i.classesDone,i.missed,i.sponsored and 1 or 0},':')or''
local ad={}for J,ab in ipairs(o.loans)do
ad[#ad+1]=table.concat({ab.id,ab.country,string.format('%.2f',ab.principal),string.format('%.4f',ab.rate),string.format('%.2f',ab.accruedInt),ab.weeklyPay,ab.nextDueDay,ab.stage,ab.kind},':')end
return o.prisonDays..'|'..gh..'|'..table.concat(ad,',')
end
function o.unpack(V)o.course,o.loans,o.legalCase,o.recovery,o.prisonDays,o.bioSaved=nil,{},nil,nil,0,false
o.bond,o.charityDay,o.lastSelfStudyDay,o.visitDay,o.servedDays=nil,-99,-1,nil,0
if not V or V==''then return end
local hG,dj,hi=V:match('^(%d+)|([^|]*)|(.*)$')o.prisonDays=tonumber(hG)or 0
if dj and dj~=''then
local fn,g,a_,f9,f4,hp,h_=dj:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if fn then
o.course={targetEdu=tonumber(fn),cid=tonumber(g),name=ax(a_),classesNeed=tonumber(f9),classesDone=tonumber(f4),missed=tonumber(hp),sponsored=h_=='1'}
end
end
for aN in(hi or''):gmatch('[^,]+')do
local U,ga,bM,hO,fU,ik,dG,ar,g9=aN:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if U then
o.loans[#o.loans+1]={id=tonumber(U),country=tonumber(ga),principal=tonumber(bM),rate=tonumber(hO),
accruedInt=tonumber(fU),weeklyPay=tonumber(ik),nextDueDay=tonumber(dG),stage=tonumber(ar),kind=g9}end
end
end
b.EduLaw=o
d.reg('edu_law',{countryLaw=o.countryLaw,arrestChance=o.arrestChance,accrueLoanDays=o.accrueLoanDays,payLoan=o.payLoan,
checkDeathBio=o.checkDeathBio,day_step=hB,week_end=function()local K=o.bond
if K and b.Jobs and b.Jobs.current then
K.weeks=K.weeks-1
if K.weeks<=0 then o.bond=nil end
end
end,extra=function()local i=o.course
return{lc=o.legalCase,rec=o.recovery,bond=o.bond,ch=o.charityDay,st=o.lastSelfStudyDay,
v=o.visitDay,sd=o.servedDays,bio=o.bioSaved,fee=i and i.fee}end,setExtra=function(k)o.legalCase,o.recovery,o.bond=k.lc,k.rec,k.bond
o.charityDay,o.lastSelfStudyDay,o.visitDay,o.servedDays=k.ch or-99,k.st or-1,k.v,k.sd or 0
o.bioSaved=k.bio or false
if o.course then o.course.fee=k.fee or 40 end
end,pack=o.pack,unpack=o.unpack,deal_cards=function(am)for J,ab in ipairs(o.loans)do
if ab.principal>0 then
am[#am+1]={c(false,'Loan: ')..b.dollars(math.ceil(ab.principal+ab.accruedInt)),function()b.open('bank',1)end}
break
end
end
if o.course then
am[#am+1]={c(false,'Course: ')..o.course.classesDone..'/'..o.course.classesNeed,function()b.open('edu_law',1)end}end
if o.legalCase then
am[#am+1]={c(false,'Court in ')..m(0,o.legalCase.dueDay-(b.elapsed or 0))..c(false,' d: ')..o.legalCase.charge,function()b.open('law',1)end}
end
end,screens={clinic=gz,edu_law=function()dn(1)end,bank=function()dn(2)end,law=function()dn(3)end,bio_end=gu,},})
end
do
local b=d.V
local Q,N,m,y,L=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,au,ax=b.L,b.esc,b.unesc
local l,aa=b.World,b.Civic
local aA={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local c8={1,1,2,10,40,1,1,2,10}local c4={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local fF={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local cG={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local fM={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local fL={'Discount (volume)','Market price','Premium (margin)'}local v={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=aA,SIZE=c8,
}function v.size(f)return c8[f.fmt]or 1 end
function v.start(eF)local H=aA[eF]local G=H[5]*H[6]*H[7]*(eF==9 and 4 or 1)+H[12]*34+20
local M=G>=10000 and 1000 or G>=1000 and 100 or 10
return y(G/M)*M
end
function v.debtLimit(f)return f.illegal and 55 or m(55,y(v.start(f.fmt)*0.4))end
function v.retail(f)return f.fmt<=2 or f.fmt==9 end
local function bt(f)return b.Plant and b.Plant.has(f)end
function v.branchDef(cc)return c4[cc or 1]or c4[1]end
function v.branchName(cc)local K=v.branchDef(cc);return c(K[2],K[3])end
function v.rawName(cc)local K=v.branchDef(cc);return c(K[4],K[5])end
function v.activeProductsLine(f)if f.illegal then return c(false,'Shadow operations')end
if bt(f)then return b.Plant.line(f)end
local K=v.branchDef(f.prof or 1)local aF=b.ru and K[6]or K[7]local W=L(f.level or 1,1,3)local E={}for C=1,W do E[#E+1]=aF[C]end
return table.concat(E,' + ')end
function v.nextWorkshopProduct(f)local K=v.branchDef(f.prof or 1)local aF=b.ru and K[6]or K[7]local cq=(f.level or 1)+1
return aF[cq]or c(false,'Line modernization')end
function v.optimalStaff(f)if bt(f)then return b.Plant.stats(f).slots end
local H=aA[f.fmt]or aA[1]return m(1,H[5]*(f.level or 1))end
function v.weekNeed(f)if bt(f)then return Q(b.Plant.stats(f).cap)end
return v.optimalStaff(f)*aA[f.fmt][6]end
function v.workerWeeklyWage(f)local e=l.Cities()[f.cid]return L(y((aa.meanWeeklyWage(e)or 34)*0.68),14,60)
end
function v.cityProducesBranch(...)return(d.F[3059]or d.cold(3059,function()return v,c,l,N end))(...)end
function v.scanSupplyChain(...)return(d.F[3060]or d.cold(3060,function()return v,l end))(...)end
function v.effectiveSupplyCosts(f)
local F,K,i=v.supplyBase(f)if bt(f)then F=m(1,y(F*b.Plant.stats(f).raw*10)/10)end
return F,K,i
end
function v.supplyBase(...)return(d.F[3061]or d.cold(3061,function()return v,aA,c,cG,c8,b,l,m,y end))(...)end
function v.hasFirmIn(g)for J,f in ipairs(v.firms)do if f.cid==g and f.cond>0 then return true end end
return false
end
function v.raidRiskPct(f)if not f or not f.illegal or f.conserved or f.cond<=0 then return 0 end
return(b.Ward.raid(f))end
function v.listManagerCandidates(g,f)local ak=(f and v.size(f)or 1)^0.6
local E={}for bB=1,3 do
local co=cG[bB]local a_=aa.mayor({originId=g*19+bB*11})E[bB]={tier=bB,name=a_,role=c(co[2],co[3]),exp=co[4],salary=y(co[5]*ak),maxShops=co[8],
}end
return E
end
function v.hireManager(f,aI)if not f then return false end
return d.tx(function()if not aI then
f.hasManager=false;f.mgrTier=0;f.mgrName='';f.mgrPay=0
else
f.hasManager=true;f.mgrTier=aI.tier;f.mgrName=aI.name;f.mgrPay=aI.salary
b.log(c(false,'Staff'),c(false,'Hired manager '..aI.name))end
return true
end)end
function v.openNew(...)return(d.F[3062]or d.cold(3062,function()return d,v,aA,c,b,l,L,m,y end))(...)end
function v.acquireExisting(...)return(d.F[3063]or d.cold(3063,function()return d,v,aa,aA,fF,c,b,l,m,y end))(...)end
function v.upgradeCost(f)local H=aA[f.fmt]or aA[1]return y(H[4]*0.60*(f.level or 1))
end
function v.upgradeFirm(...)return(d.F[3064]or d.cold(3064,function()return d,v,c,b,bt,N end))(...)end
function v.liquidationValue(f)if not f then return 0 end
local H=aA[f.fmt]or aA[1]local gQ=y(H[4]*(1+((f.level or 1)-1)*0.4)*(m(0,f.cond)/10.0)*0.55)local h2=y((f.stock or 0)*(f.unitCost or 2)*0.8)return m(0,(f.cash or 0)+h2+gQ)
end
function v.closeAndSellFirm(...)return(d.F[3065]or d.cold(3065,function()return d,v,c,b,L,m end))(...)end
function v.transferCash(f,bF)local a=b.person
if not f or not a or bF==0 then return false end
if bF>0 and a.cash<bF then return false,c(false,'Not enough personal cash')end
if bF<0 and f.cash<(-bF)then return false,c(false,'Not enough firm cash')end
return d.tx(function()a.cash=a.cash-bF
f.cash=f.cash+bF
return true
end)end
function v.buyBatch(f,bN)
if not f or f.cond<=0 or bN<=0 then return false end
local fs=(f.supplyMode or 0)==0 and f.unitCost or select(1,v.effectiveSupplyCosts(f))local aX=y(bN*fs)if f.cash<aX then return false,c(false,'Firm cash needed: ')..b.dollars(aX)end
return d.tx(function()f.cash=f.cash-aX
f.unitCost=fs
f.stock=(f.stock or 0)+bN
return true
end)end
function v.payFrom(f,bh)local a=b.person
local F=L(f.cash,0,bh);f.cash=f.cash-F;bh=bh-F
local K=L(a.cash,0,bh);a.cash=a.cash-K;bh=bh-K
f.cash=f.cash-bh
end
local de
local function hl(...)return(d.F[3066]or d.cold(3066,function()return v,cG,b,de,bt,y end))(...)end
de=function(...)return(d.F[3067]or d.cold(3067,function()return d,v,c,b,m end))(...)end
function v.bankrupt(f,j)f.cond=0;f.stock=0;f.conserved=true
f.lastEvent=c(false,'"'..f.name..'" went bankrupt.')b.log(c(false,'Bankrupt'),f.lastEvent)
if j then j.stopReason=f.lastEvent end
end
function v.reopen(f)return 30*v.size(f)end
function v.setConserved(...)return(d.F[3068]or d.cold(3068,function()return d,v,c,b end))(...)end
function v.repairCost(f)return m(8,y((aA[f.fmt]or aA[1])[4]*0.05))end
function v.repair(f)local a,i=b.person,v.repairCost(f)if f.cond>=10 then return false,c(false,'The equipment is fine.')end
if a.cash+m(0,f.cash)<i then return false,c(false,'You need ')..b.dollars(i)end
return d.tx(function()v.payFrom(f,i);f.cond=N(10,f.cond+2);return true end)end
function v.stepFirmWeek(...)return(d.F[3069]or d.cold(3069,function()return v,aA,c,cG,b,l,bt,Q,m,hl,N,y end))(...)end
function v.equity(f)return(f.cash or 0)+(f.stock or 0)*(f.unitCost or 0)end
function v.getOwnedOverride(g,q,ic)for J,f in ipairs(v.firms)do
if f.cid==g and f.acqK==q and f.acqU==ic and f.cond>0 then
return{annualSales=(f.lastSales or 0)*312,condition=f.cond}
end
end
return nil
end
function v.getNewFirmsCityDelta(g,gc)local dp,dq=0,0
for J,f in ipairs(v.firms)do
if f.cid==g and f.acqK==0 and not f.illegal and not f.conserved and f.cond>0 then
local eb=(f.lastSales or 0)*312
dp=dp+eb
dq=dq+Q(eb*(gc or 5)/100)end
end
return dp,dq
end
local function fq(a7)return function()local dI,Z=a7();b.err=not dI and Z or nil end end
local function gy(...)return(d.F[3070]or d.cold(3070,function()return d,c4,v,aA,c,fL,fM,b,l,bt,L,Q,m,N,y,fq end))(...)end
function v.credit(...)return(d.F[3071]or d.cold(3071,function()return d,c,b end))(...)end
local function gx(...)return(d.F[3072]or d.cold(3072,function()return v,c,b end))(...)end
local function gv(...)return(d.F[3073]or d.cold(3073,function()return d,v,c,b,m,y,fq end))(...)end
local function gw()local aE=v.pendingEvent
if not aE then b.screen=#v.firms>0 and'business'or'place';return end
b.header(aE.title)local A=b.wrap(aE.desc,80,444,26)for C,cs in ipairs(aE.opts)do
b.btn(8,m(230,A+22)+(C-1)*84,464,74,cs[1],function()cs[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function v.grow(f)local H,a1=aA[f.fmt]or aA[1],v.size(f)
f.unitCost,f.sellPrice,f.delivery,f.upkeep=H[7],H[8],H[10],H[11]if f.rent>0 then f.rent=H[9]end
f.workers,f.stock,f.cash,f.mgrPay=f.workers*a1,f.stock*a1,f.cash*a1,y((f.mgrPay or 0)*a1^0.6)f.lastSales,f.lastProfit,f.reserve=f.lastSales*a1,f.lastProfit*a1,v.start(f.fmt)
end
function v.pack()local E={}for J,f in ipairs(v.firms)do
E[#E+1]=table.concat({f.id,f.cid,f.fmt,au(f.name),f.cash,f.stock,f.unitCost,f.sellPrice,f.rent,f.delivery,f.upkeep,f.taxPct,f.workers,f.hasManager and 1 or 0,f.conserved and 1 or 0,f.cond,f.acqK,f.acqU,f.lastSales,f.lastProfit,
f.level or 1,f.illegal and 1 or 0,f.prof or 1,f.priceMode or 2,f.supplyMode or 1,f.mgrTier or 0,au(f.mgrName or''),f.mgrPay or 0,f.autoDiv and 1 or 0,f.reserve or v.start(f.fmt)},':')end
return v.nextId..'|'..table.concat(E,';')end
function v.unpack(V)v.firms,v.nextId,v.pendingEvent={},1,nil
if not V or V==''then return end
local hw,dt=V:match('^(%d+)|(.*)$')v.nextId=tonumber(hw)or 1
for aN in(dt or''):gmatch('[^;]+')do
local a={}for k in(aN..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=20 then
v.firms[#v.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=ax(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=ax(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=v
d.reg('business',{hasFirmIn=v.hasFirmIn,stepFirmWeek=v.stepFirmWeek,upgradeFirm=v.upgradeFirm,
scanSupplyChain=v.scanSupplyChain,getOwnedOverride=v.getOwnedOverride,getNewFirmsCityDelta=v.getNewFirmsCityDelta,week_end=function(J,j)for J,f in ipairs(v.firms)do v.stepFirmWeek(f,nil,j)end
end,extra=function()local ex={}for J,f in ipairs(v.firms)do ex[f.id]={b=f.boost,i=f.idle,r=f.rest,w=f.wear,e=f.lastEvent,d=f.deal,a=f.age}end
local aE=v.pendingEvent
return{z=1,f=ex,ek=aE and aE.kind,ef=aE and aE.firmId,sel=v.selIdx}end,setExtra=function(k)v.selIdx=k.sel or 1
for J,f in ipairs(v.firms)do
if not k.z then v.grow(f)end
local F=k.f and k.f[f.id]if F then f.boost,f.idle,f.rest,f.wear,f.lastEvent,f.deal,f.age=F.b,F.i,F.r,F.w,F.e or'',F.d,F.a end
if k.ek and f.id==k.ef then v.pendingEvent=de(f,k.ek);v.pendingEvent.kind=k.ek end
end
end,pack=v.pack,unpack=v.unpack,deal_cards=function(am)if#v.firms>0 then
local f=v.firms[1]am[#am+1]={f.name..': '..c(false,'cash ')..b.dollars(f.cash)..' ('..(f.lastProfit>=0 and'+'or'')..b.dollars(f.lastProfit)..c(false,' a week)'),
function()b.open('business',1)end}end
end,screens={business=gy,biz_mgr=gx,biz_cash=gv,biz_event=gw,},})
end

end