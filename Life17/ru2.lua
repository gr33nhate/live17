return function()
local d=L17
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ar,av=b.L,b.esc,b.unesc
local q=b.World
local C={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function e9(fj)
if not fj then return''end
local H={}for n,f in pairs(fj)do
H[#H+1]=table.concat({ar(n),ar(tostring(f.val or'')),f.obsDay or 0,f.gotDay or 0,ar(f.src or''),f.conf or 1,ar(tostring(f.oldVal or'')),f.oldDay or 0},'~')end
return table.concat(H,'\n')end
local function gj(V)
local H={}if not V or V==''then return H end
for g6 in V:gmatch('[^\n]+')do
local a={}for aN in(g6..'~'):gmatch('([^~]*)~')do a[#a+1]=aN end
if a[1]and a[1]~=''then
H[av(a[1])]={val=av(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=av(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and av(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return H
end
function C.ensureCity(g)if not g or g<=0 then return nil end
if C.activeCid==g and C.facts[g]then return C.facts[g]end
if C.activeCid and C.facts[C.activeCid]and b.Store then
b.Store.writeCityNotes(C.activeCid,e9(C.facts[C.activeCid]))C.facts[C.activeCid]=nil
end
C.activeCid=g
local V=b.Store and b.Store.readCityNotes(g)or nil
C.facts[g]=gj(V)return C.facts[g]end
function C.record(g,c_,dZ,hS,f6,cr)local bW=C.ensureCity(g)if not bW then return end
local aw=bW[c_]local el=f6 and 2 or 1
local eT=b.elapsed or 0
cr=cr or eT
if aw then
if aw.conf==2 and el<2 and cr<=aw.obsDay then
aw.oldVal=tostring(dZ);aw.oldDay=cr
return
end
if tostring(aw.val)~=tostring(dZ)then
aw.oldVal=aw.val;aw.oldDay=aw.obsDay
end
end
bW[c_]={val=tostring(dZ),obsDay=cr,gotDay=eT,
src=hS or c(''),conf=el,oldVal=aw and aw.oldVal or nil,oldDay=aw and aw.oldDay or 0,}b.dirty=true
end
function C.get(g,c_)local bW=C.ensureCity(g)return bW and bW[c_]or nil
end
function C.isStale(ex,eN)if not ex then return true end
local ag=(b.elapsed or 0)-(ex.obsDay or 0)local g5=eN=='vacancy'and d.cfg.vacancyFreshDays or eN=='price'and d.cfg.priceFreshDays or 30
return ag>g5
end
function C.onArrive(g)if not g or g<=0 then return end
if not C.visited[g]then C.visited[g]=b.elapsed or 0 end
C.seenDay[g]=b.elapsed or 0
C.ensureCity(g)end
function C.level(g)local e=g and q.Cities()[g]if not e then return 0 end
if C.visited[g]or q.S(b.hero)==g or(b.year or 1932)>=1990 then return 2 end
if C.seenDay[g]or(b.year or 1932)>=1920 then return 1 end
if e.country==q.C(b.hero)or(e.pop or 0)>=18000 or(e.class or 1)>=3 then return 1 end
local d5=q.Countries()if d5[e.country]and d5[e.country].cap==g then return 1 end
if b.hero and e.cells and e.cells[1]then
local dv,gW=q.xy(b.hero);local ch,ci=q.xy(e.cells[1])
if(math.abs(dv-ch)+math.abs(gW-ci))<=20 then return 1 end
end
return 0
end
function C.approxPop(e,aG)if not e or e.ghost then return c('�')end
local a=e.pop or 0
if(aG or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..c(' ')end
if a>=1000 then
local n=y(a/100)/10
local N=(n==P(n))and tostring(P(n))or string.format('%.1f',n)return N..c(' .')end
return a..c(' .')elseif aG==1 then
if a>=1000000 then return'~'..y(a/1000000)..c(' ')elseif a>=90000 then return'~'..(y(a/10000)*10)..c(' .')
elseif a>=10000 then return'~'..(y(a/5000)*5)..c(' .')elseif a>=1500 then return'~'..l(2,y(a/1000))..c(' .')else return c('<1.5 .')end
end
return a>=15000 and c('')or c('')end
function C.publicSummary(g)
local e=g and q.Cities()[g]if not e then return nil end
local Y=b.Civic
local aG=C.level(g)local cv=C.approxPop(e,aG)local aY=Y and Y.econState and Y.econState(e)or{id='stable',tag=c('�'),desc=''}local eO=e.ghost and c('Р')or e.class==1 and c('�')or c('Г')
local gP=e.ghost and c('Р')or e.class==1 and c('�')or e.class>=3 and c('���he')or c('Г')if e.ghost then
return{lvl=aG,popStr=cv,econTag=aY.tag,mapSub=eO..' · '..cv,lines={c('���-w�IZA�F�LI^BsHUqOXRN.'),
c('Б�&�F�AAY s�.'),}}end
local eH=e.services and e.services[3]and e.services[3].open>0
local eK=e.services and e.services[2]and e.services[2].open>0
local eG=(e.class or 1)>=2
local gT=e.services and e.services[1]and e.services[1].open>0
local bs={}if eH then bs[#bs+1]=c('�')end
if eK then bs[#bs+1]=c('�УЗ')elseif eG then bs[#bs+1]=c('У�')end
if e.station then bs[#bs+1]=c('Ж/�')end
local c1=Y and Y.meanWeeklyWage and Y.meanWeeklyWage(e)or 28
local fP=y(c1*(aY.mult or 1.0))local g7=gP..' ('..cv..c(' .). ')..(aY.desc or'')..(aG>=1 and(c(' � : ~$')..fP..c('/.'))or'')local gm=eH and c('М+�=fOXN��&�F�IO.')
or(e.services and e.services[3])and c('М+�=f�=��&�Bd s�.')or c('М+�=:W�h�&�RN — �� M[�W�+.')
local gF=eK and c('�OV&f�IYFZ�CAУ&�MN!')or eG and c('�OV&f�IYBAt�U]CZ�C(�УЗBN).')
or gT and c('�OV&fOXN��EY.')or c('�OV&f� s+URN.')local gX=(e.now or 0)>0 and(c('�H~D�f')..q.product(e,1)..((e.now or 0)>1 and(', '..q.product(e,2))or''))
or c('ХD�fS�C�AA���CфL')local dW=e.air and c('� ��JqэHK')or e.station and c('� ЕDI/P�J')or c('� Аy /@e')
if b.Prison and b.Prison.has(g)then dW=dW..c(' · Т�')end
return{lvl=aG,popStr=cv,econTag=aY.tag,badge=table.concat(bs,' · '),mapSub=eO..' · '..cv..' · '..aY.tag,lines={g7,gm,gF,gX..dW},
}end
function C.verbalThemes(...)return(d.F[3007]or d.cold(3007,function()return c,y end))(...)end
function C.addContact(at,cW,g,fl)for L,i in ipairs(C.contacts)do
if i.name==at and i.cid==g then
i.trust=K((i.trust or 50)+(fl or 0),0,100)b.dirty=true
return i
end
end
local aT={id=#C.contacts+1,name=at,role=cW,cid=g,trust=K(14+(fl or 0),0,100)}
C.contacts[#C.contacts+1]=aT
b.dirty=true
return aT
end
function C.cityScale(...)return(d.F[3008]or d.cold(3008,function()return c,b,q,K,M,y end))(...)end
function C.visitedCityIds()local H={}for g in pairs(C.visited)do H[#H+1]=g end
return H
end
function C.pack()if C.activeCid and C.facts[C.activeCid]and b.Store then
b.Store.writeCityNotes(C.activeCid,e9(C.facts[C.activeCid]))end
local d_={}for g,G in pairs(C.visited)do
d_[#d_+1]=g..':'..G..':'..(C.seenDay[g]or G)end
local dj={}for L,i in ipairs(C.contacts)do
dj[#dj+1]=table.concat({ar(i.name),ar(i.role),i.cid,i.trust},':')
end
return table.concat(d_,',')..'|'..table.concat(dj,';')end
function C.unpack(V)C.visited,C.seenDay,C.facts,C.contacts,C.activeCid={},{},{},{},nil
if not V or V==''then return end
local h9,f9=V:match('^([^|]*)|(.*)$')for dy in(h9 or''):gmatch('[^,]+')do
local g,gJ,dL=dy:match('^(%d+):(%d+):(%d+)$')if g then g=tonumber(g);C.visited[g]=tonumber(gJ);C.seenDay[g]=tonumber(dL)end
end
for dy in(f9 or''):gmatch('[^;]+')do
local a_,hD,g,cz=dy:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if a_ then
C.contacts[#C.contacts+1]={id=#C.contacts+1,name=av(a_),role=av(hD),cid=tonumber(g),trust=tonumber(cz)}end
end
end
b.Know=C
d.reg('knowledge',C)
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,b9=b.L,b.Ltbl
local q,Y,C=b.World,b.Civic,b.Know
local cE={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cD={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local c5={}local c4={}
local c8={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fO={}
local S={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function S.friendTier(bC)bC=bC or 10
if bC>=80 then return c('Б��@�')
elseif bC>=55 then return c('�')elseif bC>=30 then return c('�')elseif bC>=12 then return c('З')else return c('��')end
end
function S.findTrust(g,at)for L,i in ipairs(C.contacts)do
if i.cid==g and i.name==at then return i.trust or 15 end
end
return 10
end
function S.bond(b1,F)local i=C.addContact(b1.name,b1.role,b1.cid,0)local b_=b1.cid..':'..b1.name
local eC=S.talkDay[b_]~=(b.elapsed or 0)local eX=i.trust or 14
if eC then
S.talkDay[b_]=b.elapsed or 0
i.trust=K(eX+(b.Story and b.Story.trustGain(b.person,F)or F),0,100)end
if eX<55 and i.trust>=55 then
b.log(c('�'),c('�V@�f')..b1.name..'.')end
return i,eC
end
function S.townPeople(g)
local e=q.Cities()[g]if not e or e.ghost then return{}end
local p,u=b.Hero,b.Jobs
local dk=b.Under and b.Under.deadNpcs or{}local aF={}for a0=1,5 do
local bA,bk,bv,fp=g*61+a0*17,nil,nil,nil
for L=0,4 do
bv=(bA%2==0)local a7=bv and b9(cD,c4,(bA%#cD)+1)
or b9(cE,c5,(bA%#cE)+1)local ff=Y.mayor({originId=g*13+a0*7}):match('%S+$')or''bk=a7..' '..ff
if bv then
local eU;for L,i in ipairs(C.contacts)do if i.name==bk then eU=true end end
if not eU and not dk[bk]then bk=a7..' '..b.Family.surname(ff,true)end
end
if not dk[bk]then break end
if b.Owner and b.Owner.gone(bk)>0 then fp=true;break end
bA=bA+1009
end
if not fp and not dk[bk]then
local ag=20+(bA*3)%42
local b2,b3,aK
if a0<=2 and u and u.current and u.current.cid==g then
aK=u.current.craftId or 3
b2=c('� ')b3=(a0==1 and c('� · ')or c('� · '))..p.craftName(aK)elseif a0==1 then
aK=1
b2=c('М')b3=p.craftName(aK)
elseif a0==2 then
aK=(e.now>0 and u and u.craftForCityPlant and u.craftForCityPlant(e))or 4
b2=c('У �')b3=p.craftName(aK)elseif a0==3 or a0==4 then
aK=a0==3 and 9 or((g+a0)%8+1)b2=c('� ф')
b3=a0==3 and c('�LM�фN')or(c('М��h· ')..p.craftName(aK))else
aK=12
b2=c('��+*E��')b3=(e.services and e.services[3]and e.services[3].open>0)and c('ФSL��&�')or c('�HZ O=')
end
local h3=b9(c8,fO,(bA%#c8)+1)local bC=S.findTrust(g,bk)aF[#aF+1]={slot=a0,cid=g,name=bk,age=ag,place=b2,role=b3,craftId=aK,trait=h3,tr=(bA%#c8)+1,trust=bC,fem=bv,
}end
end
return aF
end
function S.tryTriggerFriendRequest(j,cP)if S.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local bK=b.elapsed or 0
if not cP and(bK-(S.lastReqDay or-40))<28 then return false end
local en=q.S(b.hero)local cf={}for dw,i in ipairs(C.contacts)do
local g4=S.friendReqDay[i.name]or-99
if(i.trust or 0)>=32 and i.cid==en and(cP or(bK-g4)>=56)then
cf[#cf+1]={idx=dw,c=i}end
end
if#cf==0 then return false end
if not cP and b.rollHero(100)>22 then return false end
local bp=cf[b.rollHero(#cf)]local i=bp.c
local a=b.person
local gZ=b.Politics and b.Politics.mayorCid==en
local cR=b.Jobs and b.Jobs.current~=nil
local bb={1,2,3,4}if cR then bb[#bb+1]=5 end
if gZ or(a and a.hasRec)then bb[#bb+1]=6 end
local be=bb[b.rollHero(#bb)]if be==S.lastReqTpl and#bb>1 then
be=bb[1]==be and bb[2]or bb[1]end
S.lastReqTpl=be
S.lastReqDay=bK
S.friendReqDay[i.name]=bK
local gg=(cR and l(6,y(b.Jobs.current.weeklyPay/5)))or 10
local bh=be==1 and(24+b.rollHero(5)*6)or be==2 and 30
or be==3 and 10
or be==4 and 8
or be==5 and gg
or 16
S.pendingReq={idx=bp.idx,name=i.name,role=i.role,cid=i.cid,
tpl=be,amt=bh,}if not cP and b.Habit and b.Habit.settleFriend()then return false end
if j then
j.stopReason=c('��  ('..i.name..') —  !')end
b.screen='friend_req'return true
end
local d2={{'UA�O'},{'J� BZ�'},{''},{''},{'KU��U'}}S.ASKS=d2
local function eq(...)return(d.F[3009]or d.cold(3009,function()return d2,d,C,c,S,b,K,l,y end))(...)end
function S.settle(B)return eq(B)end
b.Social=S
d.reg('social',{townPeople=S.townPeople,tryTriggerFriendRequest=S.tryTriggerFriendRequest,day_step=function(a,j)
for B=#S.owedReturns,1,-1 do
local a9=S.owedReturns[B]if(b.elapsed or 0)>=a9.dueDay then
a.cash=a.cash+a9.amt
if a9.fullAmt and a9.amt<a9.fullAmt then
b.log(c('�'),c(a9.name..'    $'..a9.amt..'  $'..a9.fullAmt..',    .'))
else
b.log(c('�'),c(a9.name..'    +$'..a9.amt..'  �!'))end
table.remove(S.owedReturns,B)end
end
end,week_end=function(a,j)local aO=b.elapsed or 0
for L,i in ipairs(C.contacts)do
local g3=S.talkDay[i.cid..':'..i.name]or-99
if(i.trust or 0)>15 and aO-g3>14 then i.trust=i.trust-1 end
end
for n,G in pairs(S.talkDay)do if aO-G>60 then S.talkDay[n]=nil end end
S.tryTriggerFriendRequest(j)end,extra=function()return{ow=S.owedReturns,pr=S.pendingReq,ld=S.lastReqDay,lt=S.lastReqTpl,fd=S.friendReqDay,hd=S.helpedDay,td=S.talkDay}
end,setExtra=function(k)S.owedReturns,S.pendingReq=k.ow or{},k.pr
S.lastReqDay,S.lastReqTpl=k.ld or-40,k.lt or 0
S.friendReqDay,S.helpedDay,S.talkDay=k.fd or{},k.hd or{},k.td or{}S.selectedNpc,S.lastLine=nil,nil
end,screens={friend_req=eq},})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,b9,ar,av=b.L,b.Ltbl,b.esc,b.unesc
local q=b.World
local cE={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local c5={}local cD={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local c4={}
local fF={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fE={}local fM={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local fL={}local fD={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fC={}
local p={}function p.statNames()return b.ru and fM or fL end
function p.illName(hb)return b9(fD,fC,(hb or 0)+1)end
function p.rollName(a)local a7=a.sex==1 and(b.ru and cE or c5)or(b.ru and cD or c4)local R=b.ru and fF or fE
local n=b.rollHero(#R)a.name=a7[b.rollHero(#a7)]..' '..R[n]..(b.ru and a.sex==2 and(n==3 or n==4 or n>=7)and'а'or'')end
function p.reroll()b.hr=1+((b.hr or 19)+P(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+M(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}p.rollName(a)for L=1,15 do
local n=b.rollHero(6)while a.stats[n]>=9 do n=n%6+1 end
a.stats[n]=a.stats[n]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function p.freePoints(a)local N=a.stats
return 33-(N[1]+N[2]+N[3]+N[4]+N[5]+N[6])end
function p.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function p.age(a)if not a then return 22 end
local ce=a.birthY or p.birthYear(a)local eo=b.current()return b.year-ce-((eo<(a.m or 7)or(eo==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function p.spawn(aD)local b8=q.Cities()local bl={}for T,e in ipairs(b8)do
if not e.ghost and e.pop>0 and(not e.roadNet or e.roadNet==q.mainNet)then bl[#bl+1]=T end
end
local a=aD or b.person or p.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=p.birthYear(a)local bw=bl[b.rollHero(#bl)]for L=1,12 do
local fn=bl[b.rollHero(#bl)]if(b8[fn].founded or 1500)<=a.birthY then bw=fn;break end
end
a.home=bw
local br=b.rollHero(3)==1 and bl[b.rollHero(#bl)]or bw
local bU=d.mods.story
if bU and bU.pickTown then
local c2,hg=bU.pickTown(bl)if c2 then br=c2;if hg then bw=c2;a.home=c2 end end
end
a.startCid=br
a.start=b8[br].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cm=b8[bw]local ez=b.rollHero(100)a.familyTier=ez<=20 and 3 or ez<=68 and 2 or 1
local gU=cm.services and cm.services[1]and cm.services[1].open>0
a.edu=1
if gU and(a.familyTier>=2 or b.rollHero(100)<=55)then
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
b.log('',c(a.name..'  �   . '..q.title(b8[br])..'.'))end
if b.Know then b.Know.onArrive(br)end
if b.Store then b.Store.swapActiveTown(br)end
if bU and bU.begin then bU.begin(a,br)end
if b.Family then b.Family.begin(a)end
return a
end
local fv={[0]=0,8,18,40,65}local fw={[0]=0.0,0.4,0.8,1.6,2.6}function p.maxVolume(a)local L,ef=0,0
if d.mods.transit and d.mods.transit.cargoBonus then L,ef=d.mods.transit.cargoBonus()end
return d.cfg.baseBagLiters+(fv[a.bagType or 0]or 0)+(ef or 0)
end
function p.trait(a,at)return a and a.traits and a.traits[at]end
function p.maxWeight(a)local de=(p.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if d.mods.transit and d.mods.transit.cargoBonus then de=de+(d.mods.transit.cargoBonus()or 0)end
return d.cfg.baseCarryKg+d.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(de or 0)end
function p.curWeight(a)local bE=fw[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if d.mods.items_housing and d.mods.items_housing.bagWeight then
bE=bE+d.mods.items_housing.bagWeight()end
return y(bE*10)/10
end
function p.curVolume(a)local bE=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if d.mods.items_housing and d.mods.items_housing.bagVolume then
bE=bE+d.mods.items_housing.bagVolume()
end
return y(bE*10)/10
end
function p.stepEnergy(...)return(d.F[3010]or d.cold(3010,function()return d,p,b,K,l end))(...)end
function p.healthCap(a)local ag=p.age(a)local df=100-l(0,ag-50)-l(0,ag-70)
if p.trait(a,'lungs')then df=df-10 end
return K(df,25,100)end
function p.heal(a,F)if a.health<p.healthCap(a)then a.health=M(p.healthCap(a),a.health+F)end
end
function p.illnessRisk(a,bc)local t,d1=2,{}local function aA(F,hG,gH)t=t+F;d1[#d1+1]=c(hG,gH)end
local e=q.city(b.hero)local Z=b.current()if Z==12 or Z<=2 then
if b.Items and b.Items.hasItem(17)then t=t+0 else aA(2,'зима без тёплой одежды','winter without a coat')end
end
if e and e.d and e.d.clean<=3 then aA(3,'грязный город','dirty town')end
if a.satiety<30 then aA(6,'недоедание','hunger')end
if a.energy<20 then aA(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aA(3,'нервы','stress')end
if p.age(a)>55 then aA(2,'возраст','age')end
if p.trait(a,'lungs')then aA(4,'слабые лёгкие','weak lungs')end
if bc=='open'then aA(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local U=b.Events.illnessRisk(q.S(b.hero))if U>0 then aA(U,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then t=y(t/2)end
return t,d1
end
function p.sleepNight(a,bc,ie)local aT=bc=='home'and d.cfg.sleepHome
or bc=='dorm'and d.cfg.sleepDorm
or(bc=='tent'or bc=='ride')and d.cfg.sleepTent
or d.cfg.sleepOpen
if b.Odds then aT=aT+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then p.heal(a,1)end end
local b4=bc~='open'
if b.heat(b.hero)<=0 and not b4 then
aT=P(aT*0.5);a.health=l(0,a.health-6)end
if a.satiety<25 then aT=P(aT*0.65);a.health=l(0,a.health-3)end
a.energy=K(a.energy+aT,0,100)a.stress=l(0,y((a.stress or 0)*(bc=='home'and 0.86 or b4 and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=l(0,a.health-5)end
if a.illness==0 then
if b4 and a.satiety>=35 then p.heal(a,1)end
if b.rollHero(1000)<=p.illnessRisk(a,bc)then
a.illness=1
b.log(c('З'),c('�*HDZpIADNC��.'))
end
elseif a.illness==1 then
local ge=bc=='home'and 40 or b4 and 25 or 5
local t=b.rollHero(100)if t<=ge then a.illness=0
elseif t>(b4 and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b4 and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=l(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=K(y((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local Z=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=K(Z>60 and Z-l(1,P((Z-60)*0.1))or Z<50 and Z+1 or Z,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function p.birthday(a)a.age=p.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=M(a.health,p.healthCap(a))
end
function p.migrateFrom11(...)return(d.F[3011]or d.cold(3011,function()return p,b,K end))(...)end
function p.bioLines(...)return(d.F[3012]or d.cold(3012,function()return c,q end))(...)end
local cB={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fx={}function p.craftName(g)return(b.ru and cB or fx)[g or 3]or cB[3]end
function p.brainy(i)return i~=nil and(i>=11 and i<=16 or i==22)end
function p.craftCount()return#cB end
function p.craftLevel(a,g)return(a and a.crafts and a.crafts[g])or 0 end
function p.craftWageBonusPct(a,g)local aG=p.craftLevel(a,g)local bx=p.brainy(g)and 0.40 or 0.25
return P(aG*bx)
end
function p.craftRankTitle(aG)if aG>=90 then return c('�')elseif aG>=70 then return c('З')elseif aG>=45 then return c('М')elseif aG>=20 then return c('�')else return c('У')end
end
function p.gainCraft(a,g,by)if not a or not g or g<1 or g>#cB then return 0 end
a.crafts=a.crafts or{}local aw=a.crafts[g]or 0
by=by or 1;if by>0 and b.Odds and b.Odds.has('learn')then by=by+P(by/2)+(by%2==1 and(b.elapsed or 0)%2 or 0)end
local cq=K(aw+by,0,100)
a.crafts[g]=cq
a.skills.work=l(a.skills.work or 5,cq)return cq
end
function p.pack()local a=b.person
if not a then return''end
local N=a.stats or{5,5,5,5,5,5}for L,n in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[n]=y(a[n]or 0)end
local a6={}for n,z in pairs(a.crafts or{})do if z>0 then a6[#a6+1]=n..':'..z end end
table.sort(a6)return table.concat({ar(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,N[1],N[2],N[3],N[4],N[5],N[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,ar(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,ar(table.concat(a6,';'))},',')
end
function p.unpack(V)if not V or V==''then p.spawn();return end
local e={}for aN in(V..','):gmatch('([^,]*),')do e[#e+1]=aN end
if#e<30 then p.spawn();return end
local em={}if e[34]and e[34]~=''then
for hu in av(e[34]):gmatch('[^;]+')do
local n,z=hu:match('^(%d+):(%d+)$')if n then em[tonumber(n)]=tonumber(z)end
end
end
b.person={name=av(e[1]),sex=tonumber(e[2])or 1,age=tonumber(e[3])or 22,m=tonumber(e[4])or 7,day=tonumber(e[5])or 1,birthY=tonumber(e[6])or 1910,stats={tonumber(e[7]),tonumber(e[8]),tonumber(e[9]),tonumber(e[10]),tonumber(e[11]),tonumber(e[12])},
home=tonumber(e[13])or 1,startCid=tonumber(e[14])or 1,start=tonumber(e[15])or 1,familyTier=tonumber(e[16])or 2,edu=tonumber(e[17])or 1,cash=tonumber(e[18])or 0,chronic=tonumber(e[19])or 0,housing=av(e[20]),homeCid=tonumber(e[21])or 0,health=tonumber(e[22])or 90,energy=tonumber(e[23])or 90,satiety=tonumber(e[24])or 80,
mood=tonumber(e[25])or 70,stress=tonumber(e[26])or 0,happy=tonumber(e[27])or 70,illness=tonumber(e[28])or 0,rations=tonumber(e[29])or 0,meds=tonumber(e[30])or 0,bagType=tonumber(e[31])or 1,tent=tonumber(e[32])==1,alive=tonumber(e[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=em,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local d3={}for n in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do d3[n]=true end
function p.extra()local H={}for n,z in pairs(b.person or{})do if not d3[n]and type(n)=='string'then H[n]=z end end
return H
end
function p.setExtra(e)if not b.person then return end
for n,z in pairs(e)do b.person[n]=z end
b.person.traits=b.person.traits or{}
end
b.Hero=p
d.reg('hero_health',p)
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aP=b.L,b.roll
local p=b.Hero
local ab={}b.Face=ab
ab.PARTS={{{'Л�'},8},{{'��'},16},{{'ЦNPY�'},3},{{'Г'},6},{{'Б'},6},
{{'�'},6},{{'Р'},6},{{'Бe�F'},9},{{'�'},9},{{'��'},13},{{'��'},7},{{'�'},6},}local az,aF=1,nil
local aC=true
local bq,bj=math.sin,math.cos
local function I(a,bo)
local F,H=#a/2,{}local function cH(B)if bo then B=l(1,M(F,B))else B=(B-1)%F+1 end;return a[B*2-1],a[B*2]end
local n=F>18 and 2 or F>12 and 3 or 4
for B=1,bo and F-1 or F do
local da,db=cH(B-1);local cd,ce=cH(B);local ch,ci=cH(B+1);local es,et=cH(B+2)for s=0,n-1 do
local e=s/n;local fh,fi=e*e,e*e*e
H[#H+1]=0.5*(2*cd+(ch-da)*e+(2*da-5*cd+4*ch-es)*fh+(3*cd-da-3*ch+es)*fi)H[#H+1]=0.5*(2*ce+(ci-db)*e+(2*db-5*ce+4*ci-et)*fh+(3*ce-db-3*ci+et)*fi)end
end
if bo then H[#H+1],H[#H+2]=a[F*2-1],a[F*2]else H[#H+1],H[#H+2]=H[1],H[2]end
return H
end
local function e_(e)if#e>=4 then aF[#aF+1]=e end end
local function _(s,ai)for n=0,ai or 1 do
local e={}for B=1,M(#s,120),2 do e[B]=y(s[B]*az)+(n==1 and 1 or n==3 and-1 or 0);e[B+1]=y(s[B+1]*az)+(n==2 and 1 or 0)end
e_(e)end
end
local function ap(aa,ai)for L,a in ipairs(aa)do _(a,ai)end end
local function bz(s,cl,cN,b6)local cK,cX=bj(b6 or 0),bq(b6 or 0)local a,bg,bS={},1e9,-1e9
for B=1,#s,2 do local k,D=s[B]*az,s[B+1]*az;a[B],a[B+1]=k*cK+D*cX,D*cK-k*cX;bg,bS=M(bg,a[B+1]),l(bS,a[B+1])end
local bo={}local function H(i)if#i.p>(aC and 2 or 4)or#i.p==4 and math.abs(i.p[3]-i.p[1])>2 then e_(i.p)end end
local function aA(i,k,D)if b6 then k,D=y(k*cK-D*cX),y(k*cX+D*cK)end;i.p[#i.p+1]=k;i.p[#i.p+1]=D end
for D=P(bg),P(bS),cl do
local z,aU=D+0.5,{}for B=1,#a-3,2 do local J,G=a[B+1],a[B+3];if(J<=z)~=(G<=z)then aU[#aU+1]=a[B]+(z-J)/(G-J)*(a[B+2]-a[B])end end
table.sort(aU)local cy={}for B=1,#aU-1,2 do
local E,J=y(aU[B]),y(aU[B+1])-1
if cN then
local x={}for L,i in ipairs(cN)do for U=1,#i-3,2 do local Z,F=i[U+1]*az,i[U+3]*az;if(Z<=z)~=(F<=z)then x[#x+1]=y((i[U]+(z/az-i[U+1])/(i[U+3]-i[U+1])*(i[U+2]-i[U]))*az)end end end
table.sort(x)for L,k in ipairs(x)do if k>E and k<J then cy[#cy+1]={E,k-1};E=k+1 end end
end
if J>=E then cy[#cy+1]={E,J}end
end
local aO={}for L,N in ipairs(cy)do
local i
for n,ae in ipairs(bo)do if ae.a<=N[2]and ae.b>=N[1]then i=table.remove(bo,n);break end end
if i and#i.p>108 then local F=#i.p;local e={p={i.p[F-1],i.p[F]},a=i.a,b=i.b,x=i.x};H(i);i=e end
if not i then i={p={},x=N[1]};aA(i,N[1],D)else
local e=K(i.x,l(i.a,N[1]),M(i.b,N[2]))if cl==1 then if e~=i.x then aA(i,e,D-1)end;aA(i,e,D);i.x=e end
end
local U,f=N[1],N[2];if(i.x-U)>(f-i.x)then U,f=f,U end
if cl>1 or U~=i.x then aA(i,U,D)end;aA(i,f,D)i.a,i.b,i.x=N[1],N[2],f;aO[#aO+1]=i
end
for L,ae in ipairs(bo)do H(ae)end
bo=aO
end
for L,ae in ipairs(bo)do H(ae)end
end
local function aj(s,cN)bz(s,1,cN)end
local function bZ(s,b6,cl)if aC then bz(s,cl or 3,nil,b6 or 0.8)end end
local function aQ(s,gN)local bg,bS=1e9,-1e9
for B=2,#s,2 do bg,bS=M(bg,s[B]),l(bS,s[B])end
bg=l(bg,gN or bg)for D=P(bg*az),P(bS*az),3 do
local z,aU=(D+1.5)/az,{}for B=1,#s-3,2 do local E,J,i,G=s[B],s[B+1],s[B+2],s[B+3];if(J<=z)~=(G<=z)then aU[#aU+1]=E+(z-J)/(G-J)*(i-E)end end
table.sort(aU)for B=1,#aU-1,2 do local E,J=y(aU[B]*az),y(aU[B+1]*az);if J>E then aF[#aF+1]={E,D,J-E,w=3}end end
end
end
local function aq(k,D,W,x)aF[#aF+1]={y(k*az),y(D*az),l(1,y(W*az)),w=l(1,y(x*az))}end
local function hd(x)local H,F={},#x;for B=1,F,2 do H[#H+1]=50+x[B];H[#H+1]=x[B+1]end;for B=F-1,1,-2 do if x[B]>0 then H[#H+1]=50-x[B];H[#H+1]=x[B+1]end end;return H end
local function eD(a)local ae={};for B=1,#a,2 do ae[B],ae[B+1]=100-a[B],a[B+1]end;return ae end
local function aW(k,D,t,F,hH)local a={};F=F or 12;for n=0,F do local E=n/F*6.2832;a[#a+1]=k+bj(E)*t;a[#a+1]=D+bq(E)*(hH or t)end;return a end
local function bu(k,D,t)aj(aW(k,D,t,8))end
local fK={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cG={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local d8={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cG,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cG,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cG,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cG,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function ab.parse(N)local e={}for F in tostring(N or''):gmatch('%d+')do e[#e+1]=tonumber(F)end
for n,a in ipairs(ab.PARTS)do e[n]=l(1,M(a[2],e[n]or 1))end
return e
end
local d6={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local c6={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function ab.random(hK,N,aJ)local function t(n,F)return N and aP(N,990+n,F)or b.rollHero(F)end
local f=hK==2
local function aS(n,e)return e[t(n,#e)]end
local an=f and aS(1,{6,7,8,9,10,14,15,16,7,14})or aS(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local f3=d6[aJ]and t(13,4)>1 and d6[aJ]or f and aS(10,{1,4,3,6,4})or aS(10,{1,2,3,5,6,2})local h_=c6[aJ]and t(14,5)<=(aJ==24 and 4 or 2)and not(f and c6[aJ]==4)and c6[aJ]or t(11,3)==1 and(f and aS(12,{2,9,6,3,9})or aS(12,{2,3,4,5,2,12}))or 1
return table.concat({f and aS(2,{1,2,4,5,7,8})or t(2,8),an,t(3,3),f and aS(4,{1,2,4,4,6,5})or aS(4,{1,2,3,5,6,1}),f and aS(5,{2,5,1,4,2})or t(5,6),f and aS(6,{1,2,5,1,4})or t(6,6),f and aS(7,{1,2,3,3,4,6})or aS(7,{1,2,4,5,1,6}),f and 1 or t(8,2)==1 and 1 or t(9,9),f3,h_,t(15,7),t(16,2)==1 and 1 or t(17,6)},'.')
end
local function cS(N)local F=7;for B=1,#(N or'')do F=(F*31+N:byte(B))%99991 end;return F end
function ab.of(a)if not a.look then a.look=ab.random(a.sex,cS(a.name))end
local e=a.traits
if e and(e.eye or e.blind)then local s=ab.parse(a.look);s[10]=e.blind and 13 or 8;return table.concat(s,'.')end
return a.look
end
local d7={}for F in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do d7[F]=true end
function ab.full(at,g)
if at:find(' ')then return at end
local cC=b.Family
if cC and cC.p and cC.p.n:match('^%S+')==at then return cC.p.n end
if b.Social and g then for L,s in ipairs(b.Social.townPeople(g))do if s.name:match('^%S+')==at then return s.name,s end end end
for L,i in ipairs(b.Know.contacts)do if i.name:match('^%S+')==at then return i.name,i end end
return at
end
function ab.who(k,D,bP,ae,bm)local at,s=ab.full(ae.name,ae.cid)local bv,aJ,ag=ae.fem,ae.craftId or s and s.craftId,ae.age or s and s.age
if bv==nil then bv=d7[at:match('^%S+')or'']or false end
local cW=ae.role or s and s.role
if not aJ and cW then for n=1,b.Hero.craftCount()do if cW:find(b.Hero.craftName(n),1,true)then aJ=n;break end end end
local x=cS(at)ab.draw(k,D,bP,ae.look or ab.random(bv and 2 or 1,x,aJ),ag or 24+x%38,bm)end
function ab.kid(n)if not n.look then
local x,E=cS(n.n)+(n.b or 0),ab.parse(ab.of(b.person))local s=b.Family and b.Family.p
local J=s and ab.parse(ab.random(s.f and 2 or 1,cS(s.n)))or ab.parse(ab.random(n.f and 2 or 1,x+5))
local i=ab.parse(ab.random(n.f and 2 or 1,x))for L,r in ipairs({1,3,4,5,6,7,11})do i[r]=aP(x,60+r,2)==1 and E[r]or J[r]end
i[8],i[10]=1,1
n.look=table.concat(i,'.')end
return n.look
end
local fJ={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function fZ(f,ag,bm)local ai=aC and 1 or 0
local fb=(ag>=58 and f[3]==1)and 3 or ag>=66 and 3 or f[3]local bM=fJ[f[11]]if ag<15 then bM={12.6,55,1,1};f[8],f[9],f[10],f[1]=1,f[9]%2==1 and 3 or 1,1,f[1]%2==1 and 2 or 3;if f[4]==3 then f[4]=2 end;if f[5]==3 then f[5]=5 end end
local aH,Q,ho,A=bM[1],bM[2],64+bM[3],75+bM[4]local am=fK[f[1]]local W=am[7]local ax,J=f[10],f[8]local an=d8[f[2]]or nil
if an and an[2]and(ax==4 or ax==5 or ax==10 or ax==11)and not an[1]and not an.two then an=d8[2]end
local function aZ(a,hW,b6)
local au={}for n,s in ipairs(hW or{})do au[n]=I(s,true)end
if fb==1 then aj(a,aC and au or nil)else aQ(a);if fb==2 then if aC then bz(a,2,au,1.2)else bz(a,2,nil,1.2)end else for L,s in ipairs(au)do _(s,0)end end;_(a,ai)end
end
if an and an[1]then aZ(I(an[1]),an[4])end
local cb=an and an[1]if cb then aQ({38,74,62,74,63,100,37,100,38,74})end
ap({I({39,78,38.5,90,34,96},true),I({61,78,61.5,90,66,96},true)},ai)bz({40,80,60,80,61,92,54,94,40,87,40,80},aC and 2 or 3)local i=f[9]local ed=I({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bd={table.unpack(ed)};bd[#bd+1],bd[#bd+2]=0,113
if cb or i~=2 and i~=6 and i~=7 then aQ(bd,not cb and 96)end
local dR={48,100,52,100,54,113,46,113,48,100}if i==1 then ap({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ai);bu(52.5,107,1);bZ({70,96,95,102,100,113,76,113,70,96})
elseif i==2 then aj(bd);aQ({37,91,50,114,63,91,50,98,37,91});ap({{37,91,43,103,50,99,57,103,63,91}},0);aj(dR);aq(24,103,8,1);aq(30,96,1,9);aq(69,96,1,9)elseif i==3 then ap({I({36,91,42,98,50,100,58,98,64,91},true),I({33,94,40,102,50,104,60,102,67,94},true)},ai);for n=0,5 do local k=8+n*14;_({k,111,k+4,105,k+8,111,k+12,105},0)end
elseif i==4 then bz(bd,3,{I({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aQ(I({36,90,42,104,50,108,58,104,64,90,50,98}));_(I({35,92,41,105,50,109,59,105,65,92},true),ai);for n=0,6 do local E=0.5+n*0.357;bu(50+bj(E)*12,91+bq(E)*9,1.3)end
elseif i==5 then bz(bd,2,nil,0.5);aQ({37,91,50,114,63,91,50,98,37,91});ap({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ai)elseif i==6 then aj(bd);aj({37,84,63,84,65,97,35,97,37,84});aq(38,90,24,1);aq(38,94,24,1)
elseif i==7 then aj(bd);aQ({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for n=0,2 do aq(49,103+n*4,2.4,2.4)end;for L,s in ipairs({8,78})do aq(s,100,14,1);aq(s,103,14,1)end;aq(34,97,1,8);aq(65,97,1,8)elseif i==8 then ap({{37,92,43,102,50,99,57,102,63,92}},ai);aj({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});aq(33,101,3,3);aq(64,101,3,3);aq(43,109,14,1)
else ap({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ai);bZ({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);_(I({33,94,34,106,42,110,44,107},true),2);_(I({67,94,68,103,66,108},true),2);bu(66,109,2.4)end
_(ed,ai)for L,s in ipairs({-1,1})do local U=I({50+s*(W-2),46,50+s*(W+3),43,50+s*(W+5.5),48,50+s*(W+3.5),56,50+s*(W-1),61});if cb then aQ(U)end;_(U,ai);if aC then _(I({50+s*(W+3),47,50+s*(W+0.5),51,50+s*(W+2.5),55},true),0)end end
local fc=I(hd(am));aQ(fc,not cb and 74)local hL={50+am[5]+0.5,am[6],50+am[7],am[8],50+am[9],am[10],50+am[11],am[12],50+am[13],am[14],50+am[13]-4,am[14]-2,50+am[11]-6,am[12]-3,50+am[9]-9,am[10],50+am[7]-5,am[8]+3,50+am[5]-3,am[6]+2}
bZ(I(hL),0.85);_(fc,ai)local U=f[4]for L,s in ipairs({-1,1})do
local k=50+s*aH
local function a2(...)local e={...};for B=1,#e,2 do e[B]=k+s*e[B];e[B+1]=Q+e[B+1]end;return e end
local x=U==2 and 4.2 or U==3 and 2 or U==5 and 2.6 or 3.3
local b7=U==6 and I(a2(-6.5,1.5,-2,-2.6,3,-x-0.4,7.5,-2.2),true)or U==5 and I(a2(-6.5,-0.6,-2,-x,3,-x+0.4,7,1.4),true)or I(a2(-6.5,0.8,-2.5,-x+0.3,2.5,-x,7,-0.2),true)
local g8=I(a2(-6.5,0.8,-2,x*0.75,3,x*0.7,7,U==6 and-2 or U==5 and 1.4 or-0.2),true)local eM=U==2 and 2.7 or 2.4
aj(aW(k,Q-(U==3 and 0.2 or 0.5),eM,10,M(eM,x-0.4)))if aC then aq(k-1.3,Q-1.9,1.1,1.1)end
_(b7,aC and 2 or ab.coarse and 0 or 1);if not ab.coarse then _(g8,0)end
if aC and U~=3 then _(I(a2(-5,-x-1.2,1,-x-2.6,7,-x+0.2),true),0)end
if U==4 then ap({a2(6.5,-0.4,10,-3),a2(4.5,-2.4,7.5,-5.6),a2(2,-3.2,3.6,-6.4)},0)end
if U==5 or ag>=50 then _(I(a2(-5,x+1.8,1,x+3.6,6,x+1.4),true),0)end
if aC then bZ(a2(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),s>0 and 0.9 or 2.2,2)end
local t=f[5]local e=t==3 and 3.6 or t==5 and 1 or t==6 and 3 or 2.2
local E,Z,a1=-9.5,-10.5,-7.5
if t==2 then E,Z,a1=-8.5,-12.5,-8 elseif t==4 then E,Z,a1=-11.5,-10.5,-6 elseif t==6 then E,Z,a1=-7,-10,-10.5 elseif t==1 then E,Z,a1=-9.5,-10,-9 end
aj(I(a2(-8,E,0,Z,8.5,a1,1,Z+e,-7.5,E+e)))
end
local F=f[6]local bn=F==4 and 7 or F==5 and 5 or F==1 and 4.2 or 5.2
local af=ho+(F==2 and 2 or F==3 and 2.5 or F==1 and-1 or 0)local cd=F==3 and 4.5 or F==6 and 4.5 or 2.6
local hC=F==5 and I({52.5,af-8,53,af-5},true)or I({53.5,Q-2,50+cd-(F==2 and 0.6 or 0),(Q+af)/2-1,F==6 and 51 or 52.5,af-5,54,af-2},true)
_(hC,F==3 and ai or 0)if F==5 then _(aW(50,af-2.5,4,12,3.6),0)end
_(I({50-bn,af-3,50-bn-0.6,af,50-bn+2,af+1.2,47.5,af+0.4,50,af+2,52.5,af+0.4,50+bn-2,af+1.2,50+bn+0.6,af,50+bn,af-3},true),0)aj(aW(50-bn*0.52,af+0.4,1.5,8,0.9));aj(aW(50+bn*0.52,af+0.4,1.5,8,0.9))
bZ({53,Q+4,56,af-6,50+bn+2,af-2,53.5,af-3,53,Q+4},0.6,2)if aC then ap({{49,af+4,48.6,A-4},{51,af+4,51.4,A-4}},0)end
local Z=bm==1 and(f[7]==6 and 6 or 2)or bm==2 and 5 or f[7]local aa,t,a3=-1,-1,0
if Z==2 or Z==6 then aa,t,a3=-2.6,-2.6,1.2 elseif Z==4 then aa,t=0.6,-3 elseif Z==5 then aa,t,a3=2,2,-0.6 end
if Z==6 then
local ae=I({39,A+aa,50,A-0.5,61,A+t,57,A+5,50,A+7,43,A+5});aj(ae);aq(42.5,A+0.6,15,2)else
local dY=Z==3 and 3.6 or 2
aj(I({40,A+aa,46,A-dY,50,A-dY+1,54,A-dY,60,A+t,55,A+a3+0.7,50,A+a3+1,45,A+a3+0.7}))
_(I({39,A+aa,45,A+a3+0.6,50,A+a3+0.8,55,A+a3+0.6,61,A+t},true),ai)_(I({43.5,A+a3+(Z==3 and 4 or 3),50,A+a3+(Z==3 and 6 or 4.6),56.5,A+a3+(Z==3 and 4 or 3)},true),0)end
if aC and J~=4 and J~=5 and J~=8 then bZ({45,A+7,55,A+7,53,A+9.5,47,A+9.5,45,A+7},0,2)end
if Z==2 and aC then ap({I({37,A-5,35,A-2,36,A+1},true),I({63,A-5,65,A-2,64,A+1},true)},0)end
local as=am[16]-89
if J==5 or J==8 then
local G=J==8 and 14 or 0
local a=I({50-W+0.5,50,50-W,66,34,84+as+G*0.5,42,94+as+G,50,97+as+G,58,94+as+G,66,84+as+G*0.5,50+W,66,50+W-0.5,50,50+W-5,62,61,A-6,50,A-5,39,A-6,50-W+5,62})
aZ(a,{{30,70,37,84+as,43,93+as+G},{42,84,46,92+as+G},{57,84,54,93+as+G},{70,70,63,84+as,58,92+as+G}})local ae=aW(50,A+1.5,9.5,12,4.6);aQ(ae);aj(I({42,A+aa*0.4,50,A-1,58,A+t*0.4,50,A+1.6}));_(I({44,A+3.4,50,A+4.8,56,A+3.4},true),0)
elseif J==4 then aZ(I({43,A+7,50,A+5.5,57,A+7,56,93+as,50,99+as,44,93+as}),{{47,A+8,48,96+as},{53,A+8,52,96+as}})elseif J==6 then for n=0,33 do local E=0.2+n*0.083;local s=W-4-n%3*3;local k,D=50+bj(E)*s,66+bq(E)*(20+as-n%2*5);if D>A+3 or k<38 or k>62 then _({k,D,k+0.4,D+1.6},0)end end
elseif J==7 or J==9 then for L,s in ipairs({false,true})do local a={50-W-0.5,42,50-W+4,42,50-W+6,64,50-W+8,72,50-W+2,70,50-W-0.5,42};aZ(s and eD(a)or a)end end
if J==2 or J==5 or J==8 then aZ(I({50,A-6.5,57,A-6,64,A-0.5,56,A-1.5,50,A-2.4,44,A-1.5,36,A-0.5,43,A-6}),{{43,A-2,47,A-5},{57,A-2,53,A-5}})
elseif J==3 or J==9 then aZ(I({50,A-6,57,A-5.6,65,A-7,70,A-10,69,A-4,60,A-0.6,50,A-2.2,40,A-0.6,31,A-4,30,A-10,35,A-7,43,A-5.6}))end
if ag>=40 then ap({I({42.5,af,37.5,A-4,37,A+1},true),I({57.5,af,62.5,A-4,63,A+1},true)},0)end
if ag>=52 then ap({I({37,33,50,31.5,63,33},true),I({40,29,50,27.5,60,29},true)},0)end
if ag>=60 then for L,s in ipairs({-1,1})do local k=50+s*(aH+8);ap({{k,Q-1,k+s*4,Q-4},{k,Q+1,k+s*4.5,Q+1},{k,Q+3,k+s*4,Q+5.5}},0)end;ap({I({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local n=f[12]if n==2 then for s=0,10 do local k=s%2==0 and 34+s*1.1 or 56+s*1.1;bu(k,af-5+s*7%5,0.45)end
elseif n==3 then bu(62,A-3,1.3)elseif n==4 then ap({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif n==5 then ap({I({50,84+as,49.4,86+as,50,88+as},true),I({35,71,33.6,74,35,77},true),I({65,71,66.4,74,65,77},true)},0)
elseif n==6 then _({47.5,Q-9,48.6,Q-5},0);_({52.5,Q-9,51.4,Q-5},0)end
if an and an[2]then
if an[2]=='curls'then
local a={}for s=0,14 do local E=3.35+s*0.253;local G=s%2==0 and 38 or 32;a[#a+1]=50+bj(E)*G;a[#a+1]=42+bq(E)*(G+2)end
for s=7,0,-1 do local E=3.4+s*0.5;a[#a+1]=50+bj(E)*25;a[#a+1]=43+bq(E)*(s%2==0 and 17 or 22)end
local au={};for s=0,6 do local E=3.6+s*0.4;local k,D=50+bj(E)*30,41+bq(E)*29;au[#au+1]={k-3,D+2,k-1,D-2,k+3,D-1,k+2,D+3}end
aZ(I(a),au)else
local a=I(an[2]);aZ(a,an[3]);if an.two then aZ(eD(a))end
end
if an.bun then aZ(aW(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if an.crown then for s=0,8 do local E=3.5+s*0.348;aZ(aW(50+bj(E)*31,36+bq(E)*31,5.6,10,4.4))end end
if an.braid then for s=0,4 do aZ(aW(81-s*0.6,62+s*9,6.4-s*0.5,10,5.4),{{78-s,60+s*9,83-s,65+s*9}})end;aj({76,102,84,102,84,105,76,105,76,102})end
end
if ax==2 then for L,s in ipairs({-1,1})do _(aW(50+s*aH,Q,8.6,18),ai);_({50+s*(aH+8.6),Q-1,50+s*W,Q-3},ai)end;_(I({50-aH+8.4,Q-1,50,Q-3,50+aH-8.4,Q-1},true),ai)elseif ax==3 then for L,s in ipairs({-1,1})do local k=50+s*aH;_({k-9,Q-6,k+9,Q-6,k+7.5,Q+6,k-7.5,Q+6,k-9,Q-6},3);aj({k-9.5,Q-7,k+9.5,Q-7,k+9,Q-4.5,k-9,Q-4.5,k-9.5,Q-7});_({50+s*(aH+9),Q-5,50+s*W,Q-4},2)end;_({47,Q-3.5,53,Q-3.5},2)
elseif ax==4 then local a=I({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aQ(a);bz(a,2,{I({24,24,34,10,52,6},true),I({60,23,68,12,76,12},true)},0.9);_(a,ai);aj(I({19,31,50,24,81,31,76,37,50,32,24,37}))elseif ax==5 then aj({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{I({32,12,36,3,44,1},true)});aj(I({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));aq(25,17,50,1);aq(25,20.5,50,1)
elseif ax==6 then
local a=I({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aQ(a);_(a,ai);ap({I({26,30,38,16,58,10},true),I({18,60,20,78,34,92},true),I({82,60,80,78,66,92},true),I({46,94,40,104,36,108},true),I({54,94,60,104,66,108},true)},0)
for s=0,10 do local E=3+s*0.33;bu(50+bj(E)*34,46+bq(E)*36,1.6)end
elseif ax==7 then ap({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif ax==8 then aj(aW(50-aH,Q,8.6,14,7.6));ap({{50-aH-7,Q-4,50-W,Q-12},{50-aH+6,Q-5,50+W-2,25}},2)
elseif ax==9 then for L,s in ipairs({-1,1})do local k=50+s*(W+3.5);_({k,58,k,61},0);bu(k,64,2.6);if aC then aq(k-1.2,62.6,1,1)end end
elseif ax==10 then local a=I({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aQ(a);_(a,ai);ap({I({36,18,34,4,30,-2},true),I({50,16,50,2},true),I({64,18,66,4,70,-2},true)},0);_(I({23,20,50,16,77,20},true),ai)
elseif ax==11 then aj(I({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aQ(a);_(a,ai);bu(50,10,3);aq(48.5,4,3,10);aq(46,7.5,8,2.4);aj(I({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif ax==13 then for L,s in ipairs({-1,1})do aj(aW(50+s*aH,Q,9,14,7.4))end;ap({{50-aH,Q-3,50+aH,Q-3},{50-aH-8,Q-2,50-W,Q-4},{50+aH+8,Q-2,50+W,Q-4}},1)elseif ax==12 then aj(I({58,A+1,70,A+6,72,A+3,82,A+3,81,A+14,73,A+14,71,A+9,58,A+3.5}));aq(74,A+3.4,6,1);ap({I({77,A,80,A-6,76,A-12,80,A-18},true)},0)end
end
local cL,ct={},{}function ab.draw(k,D,bP,eP,ag,bm)ag=ag or 30
local eb=ag<15 and 10 or ag>=66 and 66 or ag>=60 and 60 or ag>=58 and 58 or ag>=52 and 52 or ag>=50 and 50 or ag>=40 and 40 or 30
local b_=bP..':'..tostring(eP)..':'..eb..':'..(bm or 0)
local aa=cL[b_]if not aa then
az,aF,aC=bP,{},bP>=0.7 and not ab.coarse
fZ(ab.parse(eP),eb,bm)aa={}for n,a in ipairs(aF)do
local J={a.w or 0}for B=1,#a do J[B+1]=K(a[B]+40,0,255)end
aa[n]=string.char(table.unpack(J))end
aF=nil
cL[b_]=aa;ct[#ct+1]=b_
if#ct>8 then cL[table.remove(ct,1)]=nil end
end
k,D=y(k),y(D)for L,a in ipairs(aa)do
local W=a:byte(1)if W>0 then local E,J,i=a:byte(2,4);b.cut(k+E-40,D+J-40,i-40,W)else
local e,ae={a:byte(2,-1)},D+b.oy-40
for B=1,#e,2 do e[B],e[B+1]=e[B]+k-40,e[B+1]+ae end
b.g:polyline(e)end
end
end
function ab.forget()cL,ct={},{}end
function p.portrait(k,D,a,bP,bm)ab.draw(k,D,bP,ab.of(a),a.birthY and p.age(a)or a.age,bm)end
local function gE(...)return(d.F[3013]or d.cold(3013,function()return ab,p,c,b,P end))(...)end
d.reg('face',{screens={face=gE}})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ar,av=b.L,b.esc,b.unesc
local q,Y,C,p,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local a5={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local fG={[1]={'УoP@eCZA�@U�'},[2]={'�&N ~� DUIY�&'},
[3]={'�UB�]f-4�DJ�'},[4]={'��    : +6 '},[5]={'Р �   +1  '},[6]={'М �  +1  '},
[7]={'��P*�F@�IAY~'},[8]={'���NP~�C�'},[9]={'РtuW�hoP@e'},[10]={'З�]P��&� JT'},
[15]={'ХHXf �'},[16]={'ГXfOVi�� Oф'},[17]={'ЗhC�DN�'},}local h={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}h.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}h.on,h.off={},{}function h.tidy(...)return(d.F[3014]or d.cold(3014,function()return h end))(...)end
function h.worn(T)local N=h.SLOT[T];return N~=nil and h.on[N]==T and(h.bag[T]or 0)>0 end
function h.canWear(T)h.tidy();local N=h.SLOT[T];return N~=nil and not h.on[N]and(h.bag[T]or 0)==0 end
local function eg(T,s)return s-(h.worn(T)and 1 or 0)end
function h.dress(...)return(d.F[3015]or d.cold(3015,function()return d,p,h,c,b end))(...)end
function h.catalog()return a5 end
function h.def(T)return a5[T]end
function h.note(T)local F=fG[T];return F and c(F[1],F[2])or''end
function h.shiftRelief(r)return r and(r.load or 1)>=2 and h.hasItem(3)and 4 or 0 end
function h.bagWeight()local W=0
h.tidy()for T,bN in pairs(h.bag)do
local G=a5[T]if G and not G[9]and T~=1 and T~=2 and T~=7 then W=W+G[4]*eg(T,bN)end
end
return W
end
function h.bagVolume()local z=0
h.tidy()for T,bN in pairs(h.bag)do
local G=a5[T]if G and not G[9]and T~=1 and T~=2 and T~=7 then z=z+G[5]*eg(T,bN)end
end
return z
end
function h.hasItem(T)local a=b.person
if T==1 then return(a and a.rations or 0)>0 end
if T==2 then return(a and a.meds or 0)>0 end
if T==7 then return a and a.tent==true end
return(h.bag[T]or 0)>0
end
function h.initTownState(g)local e=q.Cities()[g]local au={cid=g,dirty=false,stock={},locker={},cash=e and(80+e.class*90)or 100}for L,G in ipairs(a5)do
if b.year>=G[7]then
local fS=(e and e.ghost)and 0 or(e and e.class==1 and G[8]>4 and G[8]~=7)and 0 or(3+(g+G[1])%6)au.stock[G[1]]=fS
end
end
return au
end
function h.packTownState(au)local dJ,dK={},{}for n,z in pairs(au.stock or{})do dJ[#dJ+1]=n..':'..z end
for n,z in pairs(au.locker or{})do if z>0 then dK[#dK+1]=n..':'..z end end
return(au.cash or 100)..'|'..table.concat(dJ,',')..'|'..table.concat(dK,',')end
function h.unpackTownState(...)return(d.F[3016]or d.cold(3016,function()return h end))(...)end
function h.localPrice(e,cn)
local bx=1.0
if e and e.now>0 then
for L,dt in ipairs(e.items)do
if(dt==9 and cn[8]==3)or(dt==10 and cn[1]==2)or(dt==26 and cn[1]==5)then
bx=0.8
end
end
end
if b.Events and b.Events.priceMult then bx=bx*b.Events.priceMult(e,cn[1])end
return l(1,y(cn[6]*bx))
end
function h.buy(...)return(d.F[3017]or d.cold(3017,function()return d,p,a5,h,C,c,aV,b,q,l end))(...)end
function h.sell(...)return(d.F[3018]or d.cold(3018,function()return d,a5,h,c,aV,b,q,P,l end))(...)end
function h.weeklyRoomRent(e)local eR=Y.monthlyRoomRent(e)if not eR then return nil end
return l(4,y(eR*7/30))end
function h.startLease(...)return(d.F[3019]or d.cold(3019,function()return d,h,C,c,b,q,l,y end))(...)end
function h.accrueRentNight()local ad=h.lease
if not ad then return 0 end
local bR=ad.weekly or l(4,y((ad.monthly or 28)/4))ad.weekly=bR
ad.unpaidExact=(ad.unpaidExact or 0.0)+(bR/7.0)
ad.nightsLived=(ad.nightsLived or 0)+1
if ad.nightsLived%7==0 then
return h.settleAccruedRent()end
return 0
end
function h.settleAccruedRent(...)return(d.F[3020]or d.cold(3020,function()return h,b,l,M,y end))(...)end
function h.terminateLease()local ad=h.lease;local a=b.person
if not ad or not a then return 0 end
local eB=math.ceil((ad.unpaidExact or 0)-1e-6)local b0=(ad.deposit or 0)-eB
if b0>=0 then
a.cash=a.cash+b0
else
local dG=-b0
local ak=M(a.cash,dG)
a.cash=a.cash-ak
if dG>ak then a.rentDebt=(a.rentDebt or 0)+(dG-ak)end
end
h.lease=nil
h.syncHousing()b.dirty=true
return eB
end
function h.onHexEnter(hl)local hk=q.S(hl)if h.lease and hk~=h.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local fX=h.terminateLease()if aV then
aV.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..c('�� �e�fUBs�FO� $')..fX)end
end
h.syncHousing()end
function h.syncHousing()
local a=b.person
if not a then return end
local g=q.S(b.hero)local cu=g and h.ownedHome[g]if b.Trip and b.Trip.hotel(g)then a.housing,a.homeCid='hotel',0
elseif h.lease and h.lease.cid==g then a.housing,a.homeCid='rent',g
elseif cu and not cu.tenant then a.housing,a.homeCid='own',g
elseif g and g==a.home and not a.noKin then a.housing,a.homeCid='relatives',g
else a.housing,a.homeCid='none',0 end
end
function h.homePrice(e)local bR=h.weeklyRoomRent(e)if not bR then return nil end
local aY=Y.econState(e)return y(bR*144*(aY.id=='boom'and 1.2 or aY.id=='decline'and 0.7 or 1))
end
function h.buyHome(...)return(d.F[3021]or d.cold(3021,function()return d,Y,h,c,b,q,l,y end))(...)end
function h.homeValue(g,x)x=x or h.ownedHome[g]local e=q.Cities()[g]
return x and P((h.homePrice(e)or 200)*(x.f or 1)*(0.3+0.05*x.cond))or 0
end
function h.repairCost(g,x)x=x or h.ownedHome[g];return l(4,P((h.homePrice(q.Cities()[g])or 300)*0.025*(x and x.f or 1)))end
h.flats={}function h.props(g)
local H={}if h.ownedHome[g]then H[1]=h.ownedHome[g]end
for L,x in ipairs(h.flats)do if x.cid==g then H[#H+1]=x end end
return H
end
function h.allProps()local H={}for g,x in pairs(h.ownedHome)do H[#H+1]={g,x}end
for L,x in ipairs(h.flats)do H[#H+1]={x.cid,x}end
return H
end
function h.addProp(g,x)if h.ownedHome[g]then x.cid=g;h.flats[#h.flats+1]=x else x.cid=nil;h.ownedHome[g]=x end
h.syncHousing()return x
end
function h.removeProp(g,x)if h.ownedHome[g]==x then
h.ownedHome[g]=nil
for n,f in ipairs(h.flats)do if f.cid==g then table.remove(h.flats,n);f.cid=nil;h.ownedHome[g]=f;break end end
else for n,f in ipairs(h.flats)do if f==x then table.remove(h.flats,n);break end end end
h.syncHousing()end
function h.moveInto(g,x)
local bf=h.ownedHome[g]if bf~=x then
for n,f in ipairs(h.flats)do if f==x then table.remove(h.flats,n);break end end
x.cid=nil;h.ownedHome[g]=x
if bf then bf.cid=g;h.flats[#h.flats+1]=bf end
end
x.tenant,x.mode=false,nil
if h.lease and h.lease.cid==g then h.terminateLease()end
h.syncHousing()end
function h.rentIncome(x,e,cU)cU=cU or x.mode
if cU=='rooms'or cU=='beds'then return b.Home.roomIncome(x,e)end
local b7=x.up or{}local n=(x.f or 1)*(0.5+0.06*x.cond)*(1+(b7.furn and 0.2 or 0)+(b7.pipes and 0.12 or 0)+(b7.power and 0.08 or 0)+(b7.stove and 0.05 or 0))
return l(1,P((h.weeklyRoomRent(e)or 6)*n+0.5))end
function h.week(a,j)for L,U in ipairs(h.allProps())do
local g,x=U[1],U[2]local e=q.Cities()[g]a.cash=l(0,a.cash-l(1,y(x.upkeep/4)))if x.tenant and e and not e.ghost and x.cond>=3 then
local eL=h.rentIncome(x,e)a.cash=a.cash+eL
if j then j.earned=j.earned+eL end
end
x.wear=(x.wear or 0)+(not x.tenant and 1 or(x.mode=='beds'or x.mode=='rooms')and(b.Home.count(x,'dorm')>0 and 4 or 3)or 2)if x.wear>=14 then
x.wear=0;x.cond=l(1,x.cond-1)
if x.cond==4 then b.log(c('�'),c('ЖZ�*HM tuf')..(b.Market and b.Market.homeName(x)or c(''))..', '..q.title(e)..'.')end
if x.cond==2 and x.tenant then b.log(c('�'),c('ЖZ�WъJf�j��CS.'))end
end
end
local ad=h.lease
if ad and(a.rentDebt or 0)>0 then
if a.cash>0 then
local ak=M(a.cash,a.rentDebt);a.cash=a.cash-ak;a.rentDebt=a.rentDebt-ak
end
if a.rentDebt>=2*(ad.weekly or 8)then
h.terminateLease()b.log(c('Ж�'),c('�dPSZABY.'))
if j then j.stopReason=c('�dPSZ:@Y BZ���CR+S.')end
elseif j and a.rentDebt>0 then
j.stopReason=c('Хo�N@Y BZ�f')..b.dollars(a.rentDebt)
end
end
end
local function hY(...)return(d.F[3022]or d.cold(3022,function()return d,p,a5,h,c,b end))(...)end
local function gy(...)return(d.F[3023]or d.cold(3023,function()return p,a5,h,c,aV,b,q,P,l end))(...)end
local function gu(...)return(d.F[3024]or d.cold(3024,function()return d,a5,h,c,aV,b,q,l,M,y,hY end))(...)end
function h.pack()local J={}for n,z in pairs(h.bag)do if z>0 then J[#J+1]=n..':'..z end end
local ad=h.lease
local ha=ad and table.concat({ad.cid,ad.kind,ad.weekly or 8,ad.startDay,string.format('%.4f',ad.unpaidExact or 0),ad.deposit or 0},':')or''
local dE={}for g,x in pairs(h.ownedHome)do
dE[#dE+1]=table.concat({g,x.cond,x.upkeep,x.tenant and 1 or 0,x.rentRate},':')end
return table.concat(J,',')..'|'..ha..'|'..table.concat(dE,',')end
function h.unpack(V)h.bag,h.lease,h.ownedHome,h.flats={},nil,{},{}
h.on,h.off={},{}if not V or V==''then return end
local fY,dC,ht=V:match('^([^|]*)|([^|]*)|(.*)$')for aN in(fY or''):gmatch('[^,]+')do local n,z=aN:match('^(%d+):(%d+)$');if n then h.bag[tonumber(n)]=tonumber(z)end end
if dC and dC~=''then
local g,dz,bR,dL,h5,gi=dC:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if g then
local fs=tonumber(bR)h.lease={cid=tonumber(g),kind=dz,weekly=fs,monthly=fs*4,startDay=tonumber(dL),unpaidExact=tonumber(h5),deposit=tonumber(gi)}
end
end
for aN in(ht or''):gmatch('[^,]+')do
local g,dh,h6,hZ,hE=aN:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if g then h.ownedHome[tonumber(g)]={cond=tonumber(dh),upkeep=tonumber(h6),tenant=hZ=='1',rentRate=tonumber(hE)}end
end
end
b.Items=h
d.reg('items_housing',{bagWeight=h.bagWeight,bagVolume=h.bagVolume,weeklyRoomRent=h.weeklyRoomRent,initTownState=h.initTownState,packTownState=h.packTownState,unpackTownState=h.unpackTownState,accrueRentNight=h.accrueRentNight,
settleAccruedRent=h.settleAccruedRent,terminateLease=h.terminateLease,onHexEnter=h.onHexEnter,pack=h.pack,unpack=h.unpack,week_end=h.week,extra=function()local fq={}for g,x in pairs(h.ownedHome)do fq[g]=x.wear or 0 end
return{on=h.on,off=next(h.off)and(function()local ae={};for T in pairs(h.off)do ae[#ae+1]=T end;return ae end)()or nil,fl=h.flats,wear=fq,nights=h.lease and h.lease.nightsLived or nil}end,setExtra=function(k)h.flats=k.fl or{}h.on,h.off=k.on or{},{};for L,T in ipairs(k.off or{})do h.off[T]=1 end
for g,W in pairs(k.wear or{})do if h.ownedHome[g]then h.ownedHome[g].wear=W end end
if h.lease then h.lease.nightsLived=k.nights or 0 end
end,deal_cards=function(al)if h.lease then
local e=q.Cities()[h.lease.cid]al[#al+1]={
c('А (')..(e and q.title(e)or'?')..'): $'..(h.lease.weekly or 8)..c('/+�RpUE$')..y(h.lease.unpaidExact),b.go('housing')}end
end,screens={shop=gy,housing=gu},})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=b.L
local q,p,aV=b.World,b.Hero,b.Store
local w={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function w.shelterInfo(a)local g=q.S(b.hero)local h=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c('�'),d.cfg.sleepDorm
end
if h and h.syncHousing then h.syncHousing()end
if a.housing=='hotel'then return'home',c('Г�'),d.cfg.sleepHome end
if g and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and h and h.lease and h.lease.kind=='dorm'then
return'dorm',c('��'),d.cfg.sleepDorm
end
local a_=a.housing=='own'and c('� ')
or a.housing=='relatives'and c('У ')or c('�ъ�=�^Q')return'home',a_,d.cfg.sleepHome
elseif a.tent then
return'tent',c('�'),d.cfg.sleepTent
end
return'open',c('��F�AN'),d.cfg.sleepOpen
end
function w.shiftEnergyCost()local r=b.Jobs and b.Jobs.current
if not r then return 0 end
local bY=(r.load==1 and 3 or r.load==2 and 5 or 7)+(w.tempo=='hard'and 2 or 0)return bY*8+(p.trait(b.person,'lame')and r.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(r)or 0)
end
local function bH(a)local r=b.Jobs and b.Jobs.current
local g=r and r.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=g,startCraft=g and p.craftLevel(a,g)or 0,}end
function w.dayLimit()local bT=b.Jobs and b.Jobs.current
local cJ=bT and b.weekday()<=5 and bT.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bT.leaveUntil or 0)
return cJ and 15*60 or 23*60,cJ
end
function w.minutesLeft()return w.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function w.spend(eQ)if w.minutesLeft()<eQ then
local L,cJ=w.dayLimit()b.err=cJ and c('��~ ��WU:Wy~]Ct�uZ�G�MC��U�P�.')
or c('�UIsuZ[ —rBQG�MC��U�P�.')return false
end
local Z=(b.hour or 8)*60+(b.minute or 0)+eQ
b.hour,b.minute=P(Z/60),Z%60
b.dirty=true
return true
end
local fz={[1]=26,[2]=31,[4]=42,[7]=56,[15]=60,[40]=64}
w.PLANS={1,2,4,7,15,40}function w.foodCost(ba)return ba*b.Civic.here()+(b.Events and b.Events.foodExtra()or 0)end
function w.dailyBurn(j)local dB=j and j.loadToday or 1
return(dB==3 and 34 or dB==2 and 31 or 28)+(dB>0 and w.tempo=='hard'and j and j.loadToday and 2 or 0)
end
local function gl(a,j)local f_=w.dailyBurn(j)j.loadToday=nil
local aM=0
local bD=b.Jobs and b.Jobs.current
local eY=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if eY then aM=29
elseif q.S(b.hero)and a.cash>=2 then
local ba=w.foodPlan
local h0=(8-b.weekday())%7+1
if ba>2 then
local B=6;while w.PLANS[B]>2 and(w.PLANS[B]>ba or a.cash<w.foodCost(w.PLANS[B])*h0)do B=B-1 end
ba=w.PLANS[B]end
j.plan=ba
local ck=w.foodCost(ba)+(a.fc or 0)local aX=M(a.cash,P(ck));a.fc=M(1,ck-P(ck))
a.cash=a.cash-aX
j.foodSpent=j.foodSpent+aX
aM=fz[ba]or 31
if ba>=7 then local n=b.Feast and b.Feast.joy(ba)or 4;a.mood=K((a.mood or 60)+n,0,100);a.stress=l(0,(a.stress or 0)-P(n/2))end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aM=40
elseif bD and q.S(b.hero)and(bD.owed or 0)+2<=bD.weeklyPay*(bD.shiftsDone or 0)/5 then
bD.owed=(bD.owed or 0)+2;aM=31
j.note=c('�+�@Y:P� r�.')elseif q.S(b.hero)and a.satiety<45 then
aM=26;a.mood=K((a.mood or 60)-4,0,100);a.stress=M(100,(a.stress or 0)+2)j.note=(q.city(b.hero)or{}).class==1 and c('�iZA�+:*HFVNq�� ~oWVN.')or c('ЕA��XiMS]hDYV:W �FQE�YM�.')
end
if not bD and not eY and q.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
j.stopReason=c('�UA�p~FBOXRNG�Mf�М��F�РX�G�HDR�[P��FB��A�I�u=.')
end
a.satiety=K(a.satiety-f_+aM,0,100)if aM==0 and a.satiety<30 then
j.stopCode='hunger'j.stopReason=c('ЕDI�:RNRAU�FAzdV.')end
end
function w.passNight(j,cw)local a=b.person
if not a or not a.alive then return'dead'end
j=j or w.acc or bH(a)local h,u=b.Items,b.Jobs
d.emit('day_step',a,j)if a.cash<4 and b.Biz then for L,f in ipairs(b.Biz.firms)do if f.cash>=15 then f.cash=f.cash-10;a.cash=a.cash+10;break end end end
gl(a,j)if h and h.lease then
local hn=(h.lease.weekly or 8)/7.0
h.accrueRentNight()j.rentAccrued=j.rentAccrued+hn
end
local dc=cw or(w.shelterInfo(a))local dV=dc=='open'and q.city(b.hero)if dV and not dV.ghost and a.cash>=2 then
local eA=dV.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-eA;j.rentAccrued=j.rentAccrued+eA;dc='dorm'j.note=j.note or c('��RG�&MCZ�f�М��F�ЖZ��.')end
local bf=a.health
p.sleepNight(a,dc)if a.alive and a.health<35 and bf>a.health and not j.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
j.stopCode='ill';j.stopReason=c('ЗeC�p~f')..y(a.health)..c('G��POF+BA�.')
end
local dD,a_,af=b.future(1)local hq=b.year
b.day=dD;b.date(a_);b.year=af;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
j.daysLived=j.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then p.birthday(a)end
if b.year>hq then d.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if u and u.current then j.earned=j.earned+u.closePayWeek(j)end
d.emit('week_end',a,j)end
if not a.alive then w.die(j);return'dead'end
if j.stopReason then return'paused'end
return'ok'end
w.finishDayEvening=w.passNight
function w.die(j)j=j or{}j.stopReason=c('ЖIH yiJd.')w.remainingDays,w.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if d.screens.bio_end then b.screen='bio_end'end
end
function w.travel(a8,cw,j)local a=b.person
j=j or bH(a)a8=l(1,y(a8))local eS=cw=='ride'and 24 or 22
while(b.hour or 8)+a8>=eS do
a8=a8-(eS-(b.hour or 8))if w.passNight(j,cw)=='dead'then return false,j end
if cw=='ride'then a8=a8-8 end
if a8<=0 then a8=0;break end
end
b.hour=M(22,(b.hour or 8)+l(0,a8))return a.alive,j
end
function w.restDay()local a=b.person
local j=bH(a)a.stress=l(0,(a.stress or 0)-12)a.mood=K((a.mood or 50)+6,0,100)
local bT=b.Jobs and b.Jobs.current
if bT and b.weekday()<=5 then bT.lastShiftDay=b.elapsed end
return w.passNight(j)end
function w.stepOneDay(j)local a=b.person
if not a or not a.alive then return'dead'end
j=j or bH(a)d.emit('morning',a,j)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return w.passNight(j,'dorm')end
if(a.illness or 0)>=2 then
j.stopCode='ill'j.sickDays=(j.sickDays or 0)+1
local au=w.passNight(j)if au~='dead'and(a.illness or 0)>=2 then
j.stopReason=c('��SE��qMG�UPO ZATD�.')
return'paused'end
return au
end
local cA=b.weekday()local u=b.Jobs
if u and u.current and cA<=5 and u.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local e=q.Cities()[u.current.cid]if e and#e.cells>2 and a.cash>=1 and q.S(b.hero)==u.current.cid then
a.cash=a.cash-1;j.transitSpent=j.transitSpent+1
end
j.loadToday=u.current.load
local fu,dN=u.workShift(w.tempo)j.daysWorked=j.daysWorked+(fu or 0)if(fu or 0)==0 then j.loadToday=nil end
if dN=='event'and u.pendingEvent then
return'event'elseif type(dN)=='string'then
j.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'j.stopReason=dN
a.stress=l(0,(a.stress or 0)-8)return w.passNight(j)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif cA>=6 then
a.stress=l(0,(a.stress or 0)-12)a.mood=K((a.mood or 50)+6,0,100)end
return w.passNight(j)end
local function bV(j,hP)w.lastReport=j;w.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=d.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif hP then b.screen='week_report'else
local function G(aO,bf)local k=y(aO-(bf or aO));return(k>=0 and'+'or'')..k end
b.err=j.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(' ')..G(a.cash,j.startCash)
..c('��~HDI')..G(a.energy,j.startEnergy)..c('�W�I')..G(a.satiety,j.startSatiety)..(j.daysWorked>0 and c('�WUBXOX=')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=q.S(b.hero)and'place'or'map'end
end
end
w.afterTurn,w.newLedger=bV,bH
function w.resolveShiftChoice(ej)d.tx(function()if ej then ej()end
local j=w.acc or bH(b.person)w.acc=j
local bO=w.passNight(j)if bO=='paused'or bO=='dead'then bV(j,true);return end
if w.remainingDays>0 then w.advanceTurn()else bV(j,j.daysLived>1)end
end)end
function w.advanceTurn(gM)local a=b.person
if not a then return end
if not a.alive then w.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
d.tx(function()local cR=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bQ=gM or(w.remainingDays>0 and w.remainingDays)or(cR and 7 or 1)local j=w.acc or bH(a)w.acc=j
b.weekTempo=w.tempo
b.cancel=nil
for G=1,bQ do
b.busySub=c(' ')..G..c('  ')..bQ
b.pause(6)local bO=w.stepOneDay(j)if bO=='event'then
if bQ>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bO=w.passNight(j)else
w.remainingDays=bQ-G
b.screen='shift_event'return
end
end
local hy=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bO=='paused'or bO=='dead'or hy then
w.remainingDays=a.alive and l(0,bQ-G)or 0
bV(j,true)return
end
if b.cancel then
b.cancel=nil
w.remainingDays=0
if G<bQ then j.note=c('�D�VUEj.')end
bV(j,true)return
end
end
w.remainingDays=0
bV(j,bQ>1 or j.daysLived>1)end)end
function w.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function gx()local aE=b.Jobs and b.Jobs.pendingEvent
if not aE then b.screen='place';return end
b.header(aE.title)local D=b.wrap(aE.desc,82,442,26)for B,cs in ipairs(aE.opts)do
b.btn(8,l(250,D+20)+(B-1)*76,464,68,cs[1],function()w.resolveShiftChoice(cs[2])
end)end
end
function w.diagnose(a,t)local hM,hN,cZ=w.shelterInfo(a)local cx=w.shiftEnergyCost()local g=q.S(b.hero)if(a.illness or 0)>=1 or(t and t.stopCode=='ill')then
local eJ=(a.meds or 0)>0
return{title=c('�УЖ�� ЛЕЧЕ�ИЕ: ')..p.illName(a.illness),
body=c('БY�IX&N eCAZG�jBuB�~M*:RUPO ZATD�.'),btn=eJ and c('�o�ITD�')
or c('� '),act=function()if eJ then
d.tx(function()a.meds=a.meds-1;a.illness=l(0,(a.illness or 1)-1);p.heal(a,8)end)else
b.screen='clinic'end
end}end
if hM=='open'and(cx>cZ or a.energy<50 or(t and t.stopCode=='exhausted'))then
return{title=c('�РИЧИ�А И�Т�ЩЕ�ИЯ: �ЕТ ЖИЛЬЯ!'),body=c('�   �:   �  24 ,    '..l(32,cx)..'. � .'),
btn=g and c('� �')or c('� '),act=b.go(g and'housing'or'map'),}end
if(t and t.stopCode=='exhausted')or a.energy<40 or(cx>0 and cx>cZ)then
local dx=(w.tempo=='hard')return{title=dx and c('И�Т�ЩЕ�ИЕ: �ЛИШ��М ТЯЖЁЛЫЙ ТЕМ�!')
or c('ФИЗИЧЕ��АЯ У�ТАЛ��ТЬ (МАЛ� Б��Р��ТИ)'),body=dx
and c('�   '..cx..' ,   � '..cZ..'. Т   .')
or c('Б  : '..a.energy..'  100. �  ,     .'),btn=dx and c('��tq�Q[')
or c('� '),act=function()d.tx(function()w.tempo='normal';b.weekTempo='normal'w.restDay()end)end}end
if a.satiety<38 then
return{title=c('�Е��Е�А�ИЕ РЕЖЕТ �ИЛЫ И З��Р��ЬЕ!'),body=c('� '..a.satiety..'  100. Г     .'),btn=(g and a.cash>=b.Civic.at(2))and c('�y+� DYVh· 45�oF')..b.dollars(b.Civic.at(2))
or c('ИU�� +'),act=function()if g and a.cash>=b.Civic.at(2)then
if w.spend(45)then d.tx(function()a.cash=a.cash-b.Civic.at(2);a.satiety=K(a.satiety+42,0,100);a.mood=K((a.mood or 60)+5,0,100)end)end
else
w.foodPlan=l(4,w.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c('�Ы����Е �А�РЯЖЕ�ИЕ / �ЫГ�РА�ИЕ ('..(a.stress or 0)..'/100)'),body=c('�L��+SfKC70R�AOD�P�C+UG�^��*F ZA�~��'),btn=c('��K�L�'),act=b.go('nerves'),}end
return{title=c('�АМ�ЧУ��Т�ИЕ � ��РМЕ — М�Ж�� �ЕЙ�Т���АТЬ'),
body=c('� ('..hN..', +'..cZ..' )   � . �: Б =    · � =  · � = / · Б = .'),
btn=nil,act=nil,}end
function w.balance(a)local L,at,aM=w.shelterInfo(a)local aX=w.shiftEnergyCost()if a.satiety<25 then aM=P(aM*0.65)end
return aM-aX,at,aM,aX
end
local function gA(...)return(d.F[3025]or d.cold(3025,function()return c,b,w,y end))(...)end
local function gB()local t=w.lastReport;local a=b.person
if not t then b.screen='deals';return end
t.seen=true
b.header(c('И: ')..t.daysLived..c(' .'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local D=78
if t.stopReason then D=b.wrap(t.stopReason,D,444,28,4)+6;b.line(14,D,466,D);D=D+8
elseif t.note then D=b.wrap(t.note,D,444,26,2)+6 end
if b.Habit and not t.usual then t.usual=b.Habit.line()or''end
if(t.usual or'')~=''then D=b.wrap(t.usual,D,444,22,4)+6;b.line(14,D,466,D);D=D+8 end
local b0=a.cash-(t.startCash or a.cash)b.bold(16,D,b.dollars(a.cash)..'  ('..(b0>=0 and'+'or'')..b.dollars(b0)..')',448,26)D=D+38
local aI={}if t.daysWorked>0 then aI[#aI+1]=c(': ')..t.daysWorked end
if t.earned>0 then aI[#aI+1]=c(' ')..b.dollars(t.earned)end
if(t.bizProfit or 0)~=0 then aI[#aI+1]=c('��@SE')..b.dollars(t.bizProfit)end
if t.foodSpent+t.transitSpent>0 then aI[#aI+1]=c('+BAeB')..b.dollars(t.foodSpent+t.transitSpent)end
if t.rentAccrued>=1 then aI[#aI+1]=c('� ')..b.dollars(y(t.rentAccrued))end
if(t.family or 0)~=0 then aI[#aI+1]=c(' ')..(t.family>0 and'+'or'')..b.dollars(t.family)end
if(t.tax or 0)>0 then aI[#aI+1]=c(' ')..b.dollars(t.tax)end
if#aI>0 then D=b.wrap(table.concat(aI,' · '),D,444,25,3)+6 end
if t.craftId then
local G=p.craftLevel(a,t.craftId)-(t.startCraft or 0)if G>0 then b.text(16,D,p.craftName(t.craftId)..' +'..G..' ('..p.craftLevel(a,t.craftId)..'/100)',448,19);D=D+30 end
end
local function ao(g2,aO,bf,cI)b.text(16,D,g2,130,20)
b.box(150,D+4,180,16)local f=K(y(176*aO/100),0,176)if f>0 then b.ink(152,D+6,f,12)end
local G=y(aO-(bf or aO))b.bold(340,D,y(aO)..(G~=0 and('  '..(G>0 and'+'or'')..G)or'')..(cI and'  !'or''),126,19)D=D+32
end
D=D+4
ao(c('З'),a.health,t.startHealth,a.health<35)
ao(c('Б'),a.energy,t.startEnergy,a.energy<25)ao(c('�'),a.satiety,t.startSatiety,a.satiety<35)ao(c('�'),a.stress or 0,t.startStress,(a.stress or 0)>=60)if t.diary and D<420 then D=b.wrap(c('И@&Tf')..t.diary,D+6,444,23,4)end
local cj=w.diagnose(a,t)if cj.btn and cj.act and a.alive then
D=b.wrap(cj.body,D+8,444,23,4)+8
b.btn(8,M(D,560),464,60,cj.btn,cj.act)elseif b.Facts and D<510 then b.line(14,D+14,466,D+14);b.wrap(b.Owner.news()or b.Alive.news()or c('А =NCA�? ')..b.Facts.line(),D+24,444,24,4)end
if w.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c('Ж�JF�J�If')..w.remainingDays,function()w.advanceTurn(w.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c('З'))
end
function w.pack()return table.concat({w.tempo,w.foodPlan,w.remainingDays},':')end
function w.reset()w.tempo,w.foodPlan,w.remainingDays,w.acc,w.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function w.unpack(V)
w.reset()if not V or V==''then return end
local dT,ds,hB=V:match('^([^:]+):(%d+):(%d+)$')if dT then w.tempo=dT;w.foodPlan=tonumber(ds)or 4;w.remainingDays=tonumber(hB)or 0;b.weekTempo=dT end
end
b.Week=w
d.reg('time_week',{advanceTurn=w.advanceTurn,
stepOneDay=w.stepOneDay,pack=w.pack,unpack=w.unpack,deal_cards=function(al)al[#al+1]={c('��R+Sftq+'),b.go('week_plan')}if w.lastReport then al[#al+1]={c('��+&hM�'),b.go('week_report')}end
end,screens={shift_event=gx,week_plan=gA,week_report=gB,},})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ar,av,aP=b.L,b.esc,b.unesc,b.roll
local q,Y,C,p=b.World,b.Civic,b.Know,b.Hero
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local fN={{72,0,2100,2,{'Гehi�'},2},{73,1908,1931,2,{'�'},2},{74,0,2100,3,{'ГehQ'},2},{75,0,2100,3,{'ГehQ'},2},
{76,0,2100,1,{'�H~D�'},1,'water'},{77,0,2100,2,{'�H~D�'},1,'water'},{78,1830,2100,1,{'ГY��T*'},1,'ore'},{79,1830,2100,1,{'ГY��T*'},2,'ore'},
{80,1860,2100,3,{'Э�u]C�H'},2},{81,1840,2100,1,{'ЖS�=@e'},1,'station'},{82,1850,2100,1,{'�NL=�*'},2,'farm'},{83,1880,2100,1,{'� '},2,'farm'},{84,0,2100,2,{'Г�&�B��z��'},1},{85,1907,2100,2,{'Т^Xi�*'},1},{86,1900,2100,2,{'� '},1},{87,0,2100,3,{'Б�EL~V'},2},
{88,0,2100,1,{'�K=�T'},1},{89,0,2100,2,{'А'},1},{90,0,1985,2,{'Тф'},1},{91,1924,2100,2,{'Р�'},2},{92,0,1990,1,{'М'},1,'water'},{93,0,2100,2,{'МS=�DLT'},1},{94,0,2100,1,{'Гu�@i'},1},{95,1870,2100,2,{'М '},2,'ore'},
{96,1860,2100,3,{'Б��uO'},2},{97,1925,2100,3,{'Б��uO'},2},{98,1840,2100,2,{'Б'},2},{99,1870,2100,2,{'�OVCy���'},2},{100,1890,2100,2,{'Б�E+�'},2},{101,1905,2100,3,{'Рj]C�H'},2},{102,1920,2100,3,{'� ф'},2},{103,1930,2100,2,{'Б-�'},2},
{104,1900,2100,3,{'АMiT*JQ'},2},{105,1900,2100,3,{'А�uL]Cy���'},2},{106,0,2100,2,{'Р�O �ЦUJ��'},1},{107,1985,2100,2,{'�ф'},1},{108,0,2100,2,{'�uMLT'},1},{109,1880,2100,3,{'Р�O �ЦUJ��'},1},{110,1890,2100,2,{'�B��'},1},{111,1950,2100,2,{'ТOK=�uO'},2},
{112,1988,2100,2,{'ТSфu�h�U'},2},{113,2008,2100,3,{'�*Z�U'},2},{114,0,2100,2,{'�Y� �QV'},2},{115,0,2100,2,{'Г '},2},{116,0,2100,1,{'Г'},1},{117,0,2100,1,{'Г'},1},{118,0,2100,2,{'Г'},2},{119,0,2100,2,{'Ш '},2},{120,0,2100,3,{'Ш '},2},
{69,0,2100,1,{'�~�e�'},2,'plant'},{70,0,2100,1,{'�~�e�'},2,'plant'},{71,0,2100,2,{'�~�e�'},2,'plant'},{25,1892,2100,2,{'Гe�CэHN'},1},{26,1892,2100,1,{'Гe�CэHN'},1},{27,1905,2100,2,{'Э�'},2},
{28,1880,2100,2,{'�'},1},{29,1880,2100,1,{'�'},1},{30,1890,2100,2,{'�'},1},{31,0,1938,1,{'И��@i'},1},{32,1912,2100,1,{'А'},1},{33,1914,2100,2,{'А '},1},{34,1912,2100,1,{'ГOqDLT'},1},
{35,1840,1975,1,{'ЖS�=@e'},1,'station'},{36,1840,2100,1,{'ЖS�=@e'},1,'station'},{37,0,2100,1,{'Б'},1},{38,0,2100,1,{'�'},1},{39,0,2100,3,{'Р�O �ЦUJ��'},1},
{40,0,2100,1,{'�HMS= S'},1},{41,0,2100,1,{'�HMS= S'},1},{42,0,2100,2,{'�HMS�h�'},2},{43,1950,2100,3,{'�HMS�h�'},1},{64,0,2100,3,{'�H]C�H'},2},
{44,1920,2100,2,{'М'},1},{45,1895,1985,2,{'ТSфu= D��'},2},{46,1926,1990,1,{'Р^DLT'},2},{47,1956,2100,2,{'Т'},2},{48,1908,2100,2,{'�'},1},{49,1865,2100,2,{'Ф'},2},{50,0,2100,1,{'�'},1},{51,1800,2100,1,{'�'},1,10},
{52,1850,2100,2,{'��=�D'},1,11},{53,1850,2100,1,{'УD�r��'},2,4},{54,0,2100,1,{'Б�'},1,3},{55,1860,2100,1,{'Б�'},2,3},{56,0,2100,2,{'А'},2},{57,1890,2100,2,{'�'},2},{58,1965,2100,3,{'�pMS�h�U'},2},{59,1992,2100,2,{'У '},2},{60,1925,2100,2,{'Аэ'},2,'air'},
{61,0,2100,1,{'Ш'},1,'ore'},{62,0,2100,1,{'Р� '},1,'water'},{63,0,2100,1,{'Л'},1,'wood'},{65,0,2100,2,{'Б'},2},{66,0,2100,1,{'�'},1},{67,1870,2100,2,{'УOUCK��'},2,4},{68,1900,2100,2,{'�U]CZ�'},2},
}local function h2(e,ao)if not ao then return true end
if ao=='plant'then return(e.now or 0)>0 end
if type(ao)=='number'then return e.services and e.services[ao]and e.services[ao].open>0 end
if ao=='station'then return e.station end
if ao=='air'then return e.air end
for L,i in ipairs(e.cells)do
if ao=='ore'and q.oreAt(i)or ao=='wood'and q.B(i)==1 or ao=='farm'and(q.farmAt(i)or e.class==1)then return true end
for G=1,6 do
local F=q.near(i,G)if F and(ao=='farm'and q.farmAt(F)or ao=='ore'and q.oreAt(F)or ao=='water'and q.W(F)~=nil or ao=='wood'and q.B(F)==1 and q.W(F)==nil)then return true end
end
end
return false
end
local fA={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local u={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function u.role(T)return ca[T]or ca[1]end
function u.craftForCityPlant(e)return fA[e and e.items and e.items[1]or 1]or 3 end
function u.grade(n)return(n<=1 and n or 1+(n-1)*0.5)*0.85 end
function u.effectivePay(a,fU,aK)local ee=p.craftWageBonusPct(a,aK)return y(fU*(1.0+ee/100.0)),ee
end
function u.tierLabel(bB)if bB>=4 then return c('РV~MSI(4/4)')
elseif bB==3 then return c('� � (3/4)')elseif bB==2 then return c('�� (2/4)')else return c('� (1/4)')end
end
function u.listVacancies(g,ei,e0)local e=q.Cities()[g]
if not e or e.ghost then return{}end
local ec=Y.meanWeeklyWage(e)if not ec then return{}end
local a=b.person
local aY=Y.econState and Y.econState(e)or{id='stable',mult=1.0,ratio=0.85}local hO=((e.d and e.d.jobs>e.d.work)and 1.08 or 1.0)*(aY.mult or 1.0)*Y.payLevel(e)
local fr=P((b.elapsed or 0)/7)local aD={}local gn=b.Items and l(3,y((b.Items.weeklyRoomRent(e)or 6)*0.65))or 5
local gK=math.ceil((18*Y.living(e)+gn+(#e.cells>2 and 5 or 0))*1.1)local function ah(e5,gG,gb,gf,eh)
if ei and ei~=eh then return end
local t=ca[e5]if t[3]>1 and b.Days and b.Days.shut(g)then return end
local aK=gb or t[10]local e1=l(gK+(t[3]-1)*4,y(ec*u.grade(t[6])*hO))local ia,fT=u.effectivePay(a,e1,aK)
aD[#aD+1]={cid=g,roleId=e5,craftId=aK,tier=t[3],cat=eh,title=gf or c(t[4],t[5]),employer=gG,basePay=e1,weeklyPay=ia,bonusPct=fT,reqEdu=t[7],load=t[8],thresh=t[9]}end
if e.class==1 or q.farmAt(e.cells[1])then ah(1,c('М�]CD�'),8,nil,1)end
if q.B(e.cells[1])==3 or e.class>=2 then
ah(3,c('��U=�DLT'),1,c('�-'),1)end
if e.services and e.services[18]and e.services[18].open>0 then ah(2,c('ГeTW'),10,nil,1)end
if e.business and e.business[19]and e.business[19].open>0 then
local L,fd=Y.shopProfile(e,1)ah(4,fd,9,nil,1)if e.class>=2 then ah(6,fd,9,nil,1)end
end
if e.now>0 then
local a6=u.craftForCityPlant(e)local bL=q.product(e,1)..' №1'ah(3,bL,a6,p.craftName(a6)..c(' ()'),1)
ah(5,bL,a6,p.craftName(a6),1)if e.now>=2 then ah(7,bL,a6,nil,1)end
end
if e.class>=2 or e.now>0 then
ah(10,c('ТiV�uO'),11,nil,2)ah(20,c('Р+�P�&T'),15,nil,2)end
if e.now>0 then
local bL=q.product(e,1)..' №1'
ah(11,bL,11,nil,2)if e.now>=2 then ah(8,bL,6,nil,2);ah(9,bL,6,nil,2)end
if e.class>=3 then ah(12,c('Гeh�'),11,nil,2)end
end
if e.services and e.services[3]and e.services[3].open>0 then
ah(13,c('ГeT��&�'),12,nil,2)
ah(14,c('ГeT��&�'),12,nil,2)if e.class>=3 then ah(15,c('ГeT��&�'),12,nil,2)end
end
if e.services and e.services[1]and e.services[1].open>0 then
ah(16,c('ГeT Y'),13,nil,2)
end
if e.services and e.services[2]and e.services[2].open>0 then
ah(17,c('У&�MN'),13,nil,2)end
if e.class>=2 then
ah(18,c('�=*JQ'),14,nil,2)if e.class>=3 then ah(19,c('�H�OBe�'),14,nil,2)end
end
ah(21,c('РQBAO�'),16,nil,3)if e.class>=2 then
ah(22,c('АO�O�'),16,nil,3)ah(23,c('�z�=�эO'),16,nil,3)end
if e.class>=3 then
ah(24,c('МDO�e�'),16,nil,3)
end
local he=P((b.elapsed or 0)/28)for n,s in ipairs(fN)do
if b.year>=s[2]and b.year<=s[3]and e.class>=s[4]and h2(e,s[7])and(e0 or aP(g*29+s[1],he+61,100)<=(e.class>=3 and 50 or 42))then
ah(s[1],c(s[5][1],s[5][2]),nil,nil,s[6])end
end
if e0 or aY.id=='boom'then return aD end
local H={}local hv=y((aY.ratio or 0.8)*100)for dw,z in ipairs(aD)do
local x=aP(g*43+z.roleId*7+dw,fr+301,100)if x<=hv then H[#H+1]=z end
end
if#H==0 and#aD>0 and(e.now or 0)>0 then
H[1]=aD[(fr%#aD)+1]
end
return H
end
function u.findRegionalLeads(...)return(d.F[3026]or d.cold(3026,function()return Y,u,b,q,P,l,M end))(...)end
function u.findPromotion(...)return(d.F[3027]or d.cold(3027,function()return u,b end))(...)end
function u.evaluate(a,X)if b.Politics and(b.Politics.mayorCid or 0)>0 then
return false,0,c('МэRC�N OX�E=.')end
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return false,0,c('�r DO.')end
if(a.health or 90)<d.cfg.healthHeavyLock and X.load==3 then
return false,0,c('��feC&C30@���E��')end
if b.Maim then local cI=b.Maim.unfit(a,X.roleId,X.craftId,X.load);if cI then return false,0,c('�: ')..cI..'.'end end
if(a.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,c('�PO�UtP DH!')end
if(a.edu or 1)<X.reqEdu then
local hi=X.reqEdu==4 and c('�U@^�&�MNB(4/4)')
or X.reqEdu==3 and c('�U�Y+/Z�C(3/4)')or c('�U ��hQ�Q (2/4)')return false,0,c('�: ')..hi
end
local ao=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local fa=(a.weeksExp or 0)+l(0,p.age(a)-22)*26
if fa<ao then
return false,0,c('��:RU DF��R+Sf')..(ao-fa)end
local ga=p.craftLevel(a,X.craftId or 3)local gY=p.brainy(X.craftId)and((a.stats and a.stats[4]or 5)*2)or(X.load or 1)>=3 and(a.stats and a.stats[1]or 5)or(a.stats and a.stats[3]or 5)
local hQ=M(35,y(l(a.skills and a.skills.work or 5,ga)*0.5)+gY)local ax=M(25,(a.weeksExp or 0)*3)local gD=M(15,((a.edu or 1)-1)*5)local cV=(a.hasRec and 15 or 0)if a.vet and a.vet.w==1 and(X.craftId==24 or X.craftId==16)then cV=cV+8 end
local f1=K((a.stats and a.stats[5]or 5)*2-4,0,16)+K(P(b.Odds.fame(X.cid)/10),-8,6)
local dR=aP(X.cid*31+X.roleId,(b.elapsed or 0)+500,8)-4
if p.trait(a,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(b.elapsed or 0)-(b.Past and b.Past.freed or 0)<1095 then
return false,0,c('��:WW��W�B�L��A~.')
end
local dH=X.craftId==9 or p.brainy(X.craftId)local fe=(dH and b.Items and b.Items.hasItem(4))and 6 or 0
local bi=b.Goods and M(4,b.Goods.bonus('job'))or 0
if dH and(a.weeksExp or 0)<26 then
if p.trait(a,'scar')then bi=bi-5 end
if p.trait(a,'deaf')and not(b.Items and b.Items.hasItem(16))then bi=bi-6 end
if p.trait(a,'record')then bi=bi-8 end
elseif p.trait(a,'record')and(a.weeksExp or 0)<26 then bi=bi-4 end
local cY=hQ+ax+gD+cV+f1+dR+fe+bi
if X.thresh>0 and cY<X.thresh then
local dS=cV==0 and c('�^�N ^U��')or ax<12 and c('� ')or c('� ')
if dH and fe==0 then dS=dS..c(' ZASVh��')end
return false,cY,c('� : ')..cY..c('   ')..X.thresh..'. '..dS..'.'end
return true,cY,c('�o��Y]D!')
end
function u.begin(a,g,hp)if b.noJob or u.current or b.rollHero(100)>hp then return false end
local ac,dU
for L,X in ipairs(u.listVacancies(g,nil,true))do
if X.tier<=3 and u.evaluate(a,X)then
local F=p.craftLevel(a,X.craftId or 3)*2+(a.lastCraft==X.craftId and 30 or 0)+X.tier*4+b.rollHero(22)-(a.familyTier==3 and(a.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not dU or F>dU then ac,dU=X,F end
end
end
if not ac then return false end
local F=4+b.rollHero(K((p.age(a)-17)*12,6,180))u.current={cid=ac.cid,roleId=ac.roleId,craftId=ac.craftId or 3,posTitle=ac.title,tier=ac.tier or 1,employer=ac.employer,basePay=ac.basePay or ac.weeklyPay,
weeklyPay=ac.weeklyPay,hireDay=(b.elapsed or 0)-F*7,shiftsDone=0,weeksWorked=F,load=ac.load,leaveUntil=0,idle=0,raises=0}a.job,a.jobTitle=ac.roleId,ac.title..' · '..ac.employer
if F>=26 then a.hasRec=true end
C.record(g,'jobs',ac.title..' $'..ac.weeklyPay..c('/'),ac.employer,true)
b.log(c('Р'),c('�C�f')..ac.title..' ('..ac.employer..', $'..ac.weeklyPay..c('/).'))return true
end
function u.apply(...)return(d.F[3028]or d.cold(3028,function()return d,u,C,c,b end))(...)end
function u.quit(hJ)local r=u.current;local a=b.person
if not r or not a then return 0 end
if not hJ and b.EduLaw and b.EduLaw.onJobQuit then b.EduLaw.onJobQuit()end
local eu=y(r.weeklyPay*M(5,r.shiftsDone or 0)/5)a.cash=a.cash+eu
u.current=nil
a.job=nil;a.jobTitle=nil
u.pendingEvent=nil
b.dirty=true
return eu
end
function u.guardLeaveTown(bG,eZ)local r=u.current
local gk=bG and q.S(bG)or nil
if not r or gk==r.cid or(b.elapsed or 0)<(r.leaveUntil or 0)then
return eZ()end
u.leaveCallback=eZ
u.leaveDestName=q.shortPlace(bG)b.err=nil
b.screen='job_leave'return false
end
local function gv(...)return(d.F[3029]or d.cold(3029,function()return d,u,c,b,M,y end))(...)end
function u.workShift(dQ)
local r=u.current;local a=b.person
if not r or not a then return 0,false end
if r.lastShiftDay==b.elapsed then return 0,nil end
if b.Trip and b.Trip.away()and not b.Trip.cur.f then return b.Trip.shift(),nil end
if(b.elapsed or 0)<(r.leaveUntil or 0)and q.S(b.hero)~=r.cid then
return 0,nil
end
local e=q.Cities()[r.cid]if not e or e.ghost or q.S(b.hero)~=r.cid then
u.quit()return 0,c('УYU B� (�RC��pI�e OX)')end
r.lastShiftDay=b.elapsed
if((a.chronic or 0)>0 or p.trait(a,'lungs'))and r.load==3 and b.rollHero(100)<=10 then
a.illness=l(a.illness or 0,1)return 0,c('�zD T X*A �C—WUBL�=!')end
local bY=(r.load==1 and 3 or r.load==2 and 5 or 7)+(dQ=='hard'and 2 or 0)local c0=bY*8-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(r)or 0)
if p.trait(a,'lame')and r.load>=2 then c0=c0+6 end
if a.energy-c0<d.cfg.energyStop then
return 0,c('�Z]CD�UC—WUB��VUB X!')end
a.energy=l(0,a.energy-c0)a.stress=K((a.stress or 0)+(dQ=='hard'and 12 or 6)+((r.tier or 1)>=3 and 2 or 0),0,100)
local gQ=(a.stress or 0)>=d.cfg.burnoutStress and 0.5 or(dQ=='mentor'and 1.5 or 1.0)local aJ=r.craftId or 3
local h1=b.Items and((aJ<=7 and b.Items.hasItem(5))or(aJ==6 and b.Items.hasItem(6)))and 1 or 0
local aG=p.craftLevel(a,aJ)local aM=l(1,y(2*gQ))+h1
if aG>=40 and b.rollHero(100)>(aG>=70 and 30 or 55)then aM=0 end
p.gainCraft(a,aJ,aM)r.weeklyPay=u.effectivePay(a,r.basePay or r.weeklyPay,r.craftId or 3)r.shiftsDone=(r.shiftsDone or 0)+1
if(r.craftId==15 or r.craftId==16)and b.Politics and b.Politics.addFame then
b.Politics.addFame(r.cid,r.roleId==23 and 2 or 1)end
b.hour=M(22,(b.hour or 8)+8)local bK=b.elapsed or 0
if b.weekday()==3 and not u.pendingEvent and(bK-(u.lastEventDay or-30))>=20 and b.rollHero(100)<=40 then
u.lastEventDay=bK
local cO=l(5,y(r.weeklyPay*0.16))
local cQ=l(2,y(cO*0.5))local bp=(((u.lastEventIdx or 1)-1+b.rollHero(8))%9)+1
u.lastEventIdx=bp
if bp==1 then
u.pendingEvent={title=c('�H�hs��D'),desc=c('� �  ('..r.employer..'). �  �    (+$'..cO..'),    �  .'),opts={{c('�  (+$'..cO..', -'..(bY*2)..' , +7 .)'),function()
d.tx(function()a.cash=a.cash+cO;a.energy=l(0,a.energy-bY*2);b.hour=20
a.stress=K((a.stress or 0)+7,0,100);a.hasRec=true;u.pendingEvent=nil
end)end},{c('� 1  (+$'..cQ..',   �)'),function()
d.tx(function()a.cash=a.cash+cQ;a.energy=l(0,a.energy-bY)a.stress=K((a.stress or 0)+3,0,100);u.pendingEvent=nil
end)end},{c('��Q[qAVt'),function()d.tx(function()u.pendingEvent=nil end)
end},}}elseif bp==2 then
u.pendingEvent={title=c('�UCD�O'),desc=c('� '..r.employer..'   . Е    —  ,      .'),
opts={{c('� ф (+4  , �, +5 .)'),function()d.tx(function()p.gainCraft(a,r.craftId or 3,4);a.hasRec=true
a.stress=K((a.stress or 0)+5,0,100);u.pendingEvent=nil
end)
end},{c('�   (+2  )'),function()d.tx(function()p.gainCraft(a,r.craftId or 3,2);u.pendingEvent=nil end)end},{c('�&Q[��E�Ri'),function()d.tx(function()u.pendingEvent=nil end)
end},}}elseif bp==3 then
local dq=l(4,y(r.weeklyPay*0.12))u.pendingEvent={title=c('БOP*A/ �� X�'),desc=c('�    . Е  —  ф �   $'..dq..';    —  .'),opts={{c('И  (-14 , +3  ,  +$'..cQ..')'),function()
d.tx(function()a.energy=l(0,a.energy-14);a.cash=a.cash+cQ
p.gainCraft(a,r.craftId or 3,3);u.pendingEvent=nil
end)end},{c('�   � (+4 .)'),function()d.tx(function()a.stress=K((a.stress or 0)+4,0,100);u.pendingEvent=nil end)
end},{c('А � (  -$'..dq..')'),function()d.tx(function()if b.rollHero(100)<=55 then a.cash=l(0,a.cash-dq)end
u.pendingEvent=nil
end)end},}}elseif bp>=5 then
local function aL(e)
return function()d.tx(function()a.cash=l(0,a.cash+(e.cash or 0));a.energy=K(a.energy+(e.en or 0),0,100)a.stress=K((a.stress or 0)+(e.st or 0),0,100);a.mood=K((a.mood or 60)+(e.mood or 0),0,100)a.health=K(a.health+(e.hp or 0),1,100)if e.skill then p.gainCraft(a,r.craftId or 3,e.skill)end
if e.rec then a.hasRec=true end
if e.fame and b.Politics then b.Politics.addFame(r.cid,e.fame)end
if e.trust then for L,i in ipairs(C.contacts)do if i.cid==r.cid then i.trust=K((i.trust or 20)+e.trust,0,100)end end end
u.pendingEvent=nil
end)end
end
local gV=r.load>=2
local fy={[5]={c('�L�JV�'),c('�dBDFDL*HMPrLNGЛ�AyO�[ A o.'),{c('И   (+6 , +6 )'),aL{st=6,trust=6,cash=3}},
{c('�  �  (+$4)'),aL{cash=4,trust=-3}},{c('�  (+3 )'),aL{st=3}}},[6]={gV and c('�&rOZ[')or c('� �'),c('ЧSV ^RC�N OXQG�UP� O�=Es�.'),
{c('�S�B� (-16WZF^U��)'),aL{en=-16,rec=true,trust=5}},{c('�    (-6 , +4 )'),aL{en=-6,trust=4}},{c('�S��E�� (-4@VL)'),aL{trust=-4}}},
[7]={c('�H���O�'),c('ИiWO�N EKT��G�J&WXM�d.'),{c('�  (+6 , +8 )'),aL{fame=6,st=8}},
{c('�  (+2 )'),aL{st=2}},{c('�  (+$5, -3 )'),aL{cash=5,trust=-3}}},[8]={c('�O&P�Y'),c('��~ X� �ZG����[*E$3FsBO�DQ.'),
{c('�DQ[@Eu�B(-$3F-10WZF-12RL�)'),aL{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c('��I�d (-$3F-5RL�)'),aL{cash=-3,st=-5,trust=2}},
{c('�   (+6 )'),aL{en=6,trust=-1}}},[9]={c('�VhD]FVCOZ'),c('�z�AVo�FA&w�=NFTWRhOXQGИD���YD.'),
{c('Р  (-12 , +5 )'),aL{en=-12,skill=5}},{c('У  (-5 , +2 )'),aL{en=-5,skill=2,trust=2}},{c('РX�K-DH'),aL{}}},
}local U=fy[bp]u.pendingEvent={title=U[1],desc=U[2],opts={U[3],U[4],U[5]}}else
u.pendingEvent={title=c('Р�+�UC�OX'),desc=c('� ,   �  �'..r.employer..'�. �ф � ,     ��!'),opts={{c('� � (-12 ,   +$3/!)'),function()d.tx(function()a.energy=l(0,a.energy-12)
if(r.raises or 0)<3 then r.basePay=(r.basePay or r.weeklyPay)+3;r.raises=(r.raises or 0)+1 end
r.weeklyPay=u.effectivePay(a,r.basePay,r.craftId or 3)b.log(c('�'),c('Р� ! � : $'..r.weeklyPay..'/.'))
u.pendingEvent=nil
end)end},{c('�   (+  )'),function()d.tx(function()a.mood=K((a.mood or 60)+8,0,100)for L,i in ipairs(C.contacts)do if i.cid==r.cid then i.trust=K((i.trust or 20)+6,0,100)end end
u.pendingEvent=nil
end)end},{c('�C�VQ[ (LIZ)'),function()d.tx(function()u.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function u.closePayWeek(j)local r=u.current;local a=b.person
if not r or not a then return 0 end
local bx=b.weekTempo=='hard'and 1.15 or b.weekTempo=='mentor'and 0.90 or 1.0
local dl=r.shiftsDone or 0
local ak=y(r.weeklyPay*M(6,dl)/5*bx)if ak>0 and b.EduLaw and b.EduLaw.garnish then ak=ak-b.EduLaw.garnish(ak)end
ak=l(0,ak-(r.owed or 0));r.owed=nil
a.cash=a.cash+ak
r.shiftsDone=0
if dl==0 then
if(b.elapsed or 0)-(r.hireDay or 0)>=6 and(b.elapsed or 0)>(r.leaveUntil or 0)then
r.idle=(r.idle or 0)+1
if r.idle>=2 then
b.log(c('Р'),c('У  : '..r.employer..'.'))
if j then j.stopReason=c('�d�YZ:@C+SA� +]WU.')end
u.quit()end
end
return ak
end
r.idle=0
if dl<3 then return ak end
r.weeksWorked=(r.weeksWorked or 0)+1
a.weeksExp=(a.weeksExp or 0)+1
if r.weeksWorked%4==0 then a.hasRec=true end
if a.stats then
local n=r.load==3 and 1 or r.load==2 and 2 or((r.craftId or 0)==16 or(r.craftId or 0)==15)and 5 or p.brainy(r.craftId)and 4 or 3
local aw=a.stats[n]or 5
b.Odds.xp(3);b.Odds.grow(n,aw<5 and 16 or aw<7 and 8 or 4)end
if r.weeksWorked==4 then
C.addContact(c('� ')..Y.mayor({originId=r.cid+3}),r.employer,r.cid,10)end
if b.Events and b.Events.onPayWeek then b.Events.onPayWeek(r,j)end
return ak
end
local function gw(...)return(d.F[3030]or d.cold(3030,function()return d,Y,p,u,c,b,q,P,M end))(...)end
function u.pack()local r=u.current
if not r then return''end
return table.concat({r.cid,r.roleId,ar(r.employer),r.weeklyPay,r.hireDay,r.shiftsDone,
r.weeksWorked,r.load,r.craftId or 3,r.basePay or r.weeklyPay,ar(r.posTitle or''),r.tier or 1,r.leaveUntil or 0},':')end
function u.unpack(V)u.current=nil;u.pendingEvent=nil;u.leaveCallback=nil
if not V or V==''then return end
local a={}for k in(V..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=8 and a[1]~=''then
local e3=tonumber(a[2])or 1
local t=ca[e3]or ca[1]local eW=(a[11]and a[11]~='')and av(a[11])or c(t[4],t[5])u.current={cid=tonumber(a[1]),roleId=e3,employer=av(a[3]),weeklyPay=tonumber(a[4]),hireDay=tonumber(a[5]),shiftsDone=tonumber(a[6]),
weeksWorked=tonumber(a[7]),load=tonumber(a[8]),craftId=tonumber(a[9])or t[10]or 3,basePay=tonumber(a[10])or tonumber(a[4]),posTitle=eW,tier=tonumber(a[12])or t[3]or 1,leaveUntil=tonumber(a[13])or 0,}if b.person then
b.person.job=u.current.roleId
b.person.jobTitle=eW..' · '..u.current.employer
end
end
end
b.Jobs=u
d.reg('jobs_career',{workShift=u.workShift,closePayWeek=u.closePayWeek,quit=u.quit,guardLeaveTown=u.guardLeaveTown,pack=u.pack,extra=function()local r=u.current or{}
return{ed=u.lastEventDay,ei=u.lastEventIdx,sd=r.lastShiftDay,idle=r.idle,raises=r.raises,ow=r.owed}end,setExtra=function(k)u.lastEventDay,u.lastEventIdx=k.ed or-30,k.ei or 0
if u.current then u.current.lastShiftDay,u.current.idle,u.current.raises=k.sd,k.idle or 0,k.raises or 0;u.current.owed=k.ow end
end,unpack=u.unpack,deal_cards=function(al)if u.current then
al[#al+1]={(u.current.posTitle or c('Р'))..': $'..u.current.weeklyPay..c('/ (')..u.current.shiftsDone..'/5)',b.go('jobs')}end
end,screens={jobs=gw,job_leave=gv},
})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ar,av,aP=b.L,b.esc,b.unesc,b.roll
local q,Y,C,p,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local O={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function e4(bI)local ac=0
for G=1,6 do
local cp=q.near(bI,G)local t=cp and q.road(bI,cp)if t then
local aT=type(t)=='number'and q.Roads()[t]or type(t)=='table'and t or nil
local ek=aT and(tonumber(aT[3])or 1)or 1
if ek>ac then ac=ek end
end
end
return ac
end
local function dI(...)return(d.F[3031]or d.cold(3031,function()return C,aV,O,b,q end))(...)end
O.ride=dI
local function g_(bI)if q.W(bI)~=nil then return true end
for G=1,6 do
local cp=q.near(bI,G)if cp and q.W(cp)~=nil then return true end
end
return false
end
function O.syncHere()local gS=b.Items and b.Items.hasItem(8)or false
local eI=false
local d9=false
if O.activeVid>0 then
local z=O.getVehicle(O.activeVid)
if not z or z.hex~=b.hero then O.activeVid=0 end
end
for L,z in ipairs(O.vehicles)do
if z.hex==b.hero then
if O.activeVid==0 and z.cond>0 then O.activeVid=z.id end
if z.kind=='boat'and z.cond>0 then eI=true end
if z.id==O.activeVid and z.cond>0 then
if z.kind=='car'and(z.fuel or 0)>0 then d9=true end
end
end
end
b.boat=gS or eI
b.car=d9
end
function O.getVehicle(h7)for L,z in ipairs(O.vehicles)do if z.id==h7 then return z end end
return nil
end
function O.vehiclesAt(bI)
local H={}for L,z in ipairs(O.vehicles)do if z.hex==bI then H[#H+1]=z end end
return H
end
function O.cargoBonus()local z=O.getVehicle(O.activeVid)if not z or z.hex~=b.hero or z.cond<=0 then return 0,0 end
if O.spec and z.m then local N=O.spec(z);return N[11],N[12]end
if z.kind=='car'then return 120,180 end
if z.kind=='cart'then return 60,90 end
if z.kind=='boat'then return 50,80 end
return 0,0
end
function O.buyVehicle(...)return(d.F[3032]or d.cold(3032,function()return d,c,O,b,q,l end))(...)end
function O.refuelOrRepair(...)return(d.F[3033]or d.cold(3033,function()return d,c,O,b,M end))(...)end
function O.driveTo(bG)return b.Way.start('ride',bG)end
O.roadClass,O.shore=e4,g_
function O.listTickets(...)return(d.F[3034]or d.cold(3034,function()return c,b,q,l,aP,y end))(...)end
function O.buyTicket(...)return(d.F[3035]or d.cold(3035,function()return d,c,b,q,l,M,dI,aP end))(...)end
function O.checkHitchhike(...)return(d.F[3036]or d.cold(3036,function()return p,c,O,b,q,K,l,e4,aP end))(...)end
local function gR(bG,a7)
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(bG,a7)else a7()end
end
local function gz(...)return(d.F[3037]or d.cold(3037,function()return d,p,c,O,b,q,gR,l,M,dI end))(...)end
function O.tripOptions(ic)O.syncHere()local z=O.getVehicle(O.activeVid)if z and z.hex==b.hero and z.cond>0 then
local a_=c('Е: ')..O.name(z)
b.btn(8,M(600,ic+8),464,62,a_,function()local e6=function()local dF,Z=O.driveTo(b.sel)if not dF then b.err=Z end
end
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(b.sel,e6)else e6()end
end)return true
end
end
function O.pack()
local d0={}for L,z in ipairs(O.vehicles)do
d0[#d0+1]=table.concat({z.id,z.kind,z.hex,z.cond,z.fuel or 0},':')end
return O.activeVid..'|'..table.concat(d0,',')..'|'end
function O.unpack(V)O.vehicles,O.activeVid={},0
if not V or V==''then return end
local fR,h8=V:match('^(%d+)|([^|]*)|(.*)$')O.activeVid=tonumber(fR)or 0
for aN in(h8 or''):gmatch('[^,]+')do
local T,dz,dv,dh,gL=aN:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if T then
O.vehicles[#O.vehicles+1]={id=tonumber(T),kind=dz,hex=tonumber(dv),cond=tonumber(dh),fuel=tonumber(gL)}
end
end
O.syncHere()end
b.Transit=O
d.reg('transit',{syncHere=O.syncHere,cargoBonus=O.cargoBonus,tripOptions=O.tripOptions,pack=O.pack,unpack=O.unpack,screens={transit=gz,},})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,aP=b.L,b.roll
local q,Y,C,p=b.World,b.Civic,b.Know,b.Hero
local m={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function m.getFame(g)return(g and m.fame[g])or 0 end
function m.addFame(g,bX)if not g then return 0 end
if(bX or 1)>1 and b.Odds and b.Odds.has('name')then bX=y(bX*1.5)end
m.fame[g]=K((m.fame[g]or 0)+(bX or 1),-100,100)return m.fame[g]end
function m.ensureCityGov(...)return(d.F[3038]or d.cold(3038,function()return m,b,q,K,l,y end))(...)end
function m.changeApproval(g,bX)m.ensureCityGov(g)m.approval[g]=K((m.approval[g]or 55)+bX,0,100)return m.approval[g]end
m.YEAR=312
function m.flow(g)local e=q.Cities()[g]local c1=Y.meanWeeklyWage(e)or 25
local ft=l(60,e.d and e.d.work or 0)local ak=1.0*ft*c1
local e8=1.0*(e.turnover or 0)/m.YEAR
return{wage=c1,work=ft,pay=ak,sales=e8,people=ak*0.06,firms=M(e8*0.025,ak*0.06),land=ak*0.01}end
function m.base(g)local f=m.flow(g);return l(400,y(f.people+f.firms+f.land))end
function m.k(g)return l(6,160*(m.base(g)/80000)^0.85)end
function m.big(g,F)if F==0 then return 0 end
local z,N=math.abs(F)*m.k(g),1
while z/N>=100 do N=N*10 end
return y(z/N)*N*(F<0 and-1 or 1)end
function m.cityBudgetNumbers(...)return(d.F[3039]or d.cold(3039,function()return m,b,q,l,y end))(...)end
function m.mayorSalary()if m.mayorCid<=0 then return 0 end
local e=q.Cities()[m.mayorCid]if not e or e.ghost then return 0 end
return l(40,y((Y.meanWeeklyWage(e)or 25)*2.0))end
function m.pollSupport(...)return(d.F[3040]or d.cold(3040,function()return p,C,m,b,q,K,P,l,M,y end))(...)end
function m.giveSpeech(...)return(d.F[3041]or d.cold(3041,function()return d,p,c,m,b,P,l end))(...)end
function m.runCampaignAds(...)return(d.F[3042]or d.cold(3042,function()return d,p,c,m,b,q end))(...)end
function m.runForMayor(...)return(d.F[3043]or d.cold(3043,function()return d,c,m,b,q,K,aP end))(...)end
function m.adjustTax(...)return(d.F[3044]or d.cold(3044,function()return d,c,m,b,K end))(...)end
function m.mayorDecree(...)return(d.F[3045]or d.cold(3045,function()return d,Y,c,m,b,q,M end))(...)end
local function f2(e,G)local g=e.id or 0
if g==0 then for B,i in ipairs(q.Cities())do if i==e then g=B;break end end end
local E=m.acts[g]if not E then return end
for L,n in ipairs({'care','clean','safe'})do
if E[n]then G[n]=K((G[n]or 5)+E[n][1],0,10)end
end
if E.care and e.services[3]then e.services[3].open=l(1,e.services[3].open)end
if E.safe and e.services[4]then e.services[4].open=l(1,e.services[4].open)end
if E.edu then for N=1,2 do if e.services[N]then e.services[N].open=l(1,e.services[N].open)end end end
end
local function e2(a,j,bJ,hX)m.mayorCid=0;a.jobTitle=nil
m.lastActionMsg=bJ
b.log(hX,bJ)if j then j.stopReason=bJ end
end
local function hT(a,j)local cg=false
for g,E in pairs(m.acts)do
for n,z in pairs(E)do
z[2]=z[2]-1
if z[2]<=0 then E[n]=nil;cg=true end
end
if not next(E)then m.acts[g]=nil end
end
local g=m.mayorCid
local e=g>0 and q.Cities()[g]if g>0 and(not e or e.ghost)then m.mayorCid=0;g=0 end
if g<=0 then if cg then Y.refresh()end;return end
local dP,a4,aB=m.ensureCityGov(g)local L,L,hj=m.cityBudgetNumbers(g)a4=a4+hj
if dP>=16 then aB=aB-5
elseif dP>=13 then aB=aB-2
elseif dP<=6 then aB=aB+2 end
if b.Mayor then
m.approval[g]=aB
aB=aB+b.Mayor.week(a,g,j)if m.mayorCid~=g then return end
end
if a4<0 then
aB=aB-6
local E=m.acts[g]or{};m.acts[g]=E
E.clean={l(-4,(E.clean and E.clean[1]or 0)-1),12};cg=true
m.lastActionMsg=c('�  ('..b.dollars(a4)..'):   ,    �.')
b.log(c('Мэ'),m.lastActionMsg)else
local aE=b.rollHero(100)if aE<=8 then
local E=m.acts[g]or{};m.acts[g]=E
E.clean={l(-4,(E.clean and E.clean[1]or 0)-2),8};cg=true;aB=aB-4
m.lastActionMsg=c('�HJEYif��P�F~yUC-4%.')
b.log(c('Мэ'),m.lastActionMsg)elseif aE>=92 then
local ey=m.big(g,130);a4=a4+ey;aB=aB+3
m.lastActionMsg=c('Я�o�B��')..b.dollars(ey)..c(',  +3%.')
end
end
if cg then Y.refresh()end
m.treasury[g],m.approval[g]=a4,K(y(aB),0,100)if m.approval[g]<22 or a4<-m.base(g)then
m.treasury[g]=l(0,a4)e2(a,j,c('�VNPOZR+VL:P��C�э.'),c('�'))
return
end
local e7=m.mayorSalary()a.cash=a.cash+e7
if j then j.earned=(j.earned or 0)+e7 end
a.weeksExp=(a.weeksExp or 0)+1
m.termWeeksLeft=l(0,m.termWeeksLeft-1)if m.termWeeksLeft==0 and b.Mayor then b.Mayor.reelect(a,g)
elseif m.termWeeksLeft==0 then
m.lastRunDay=-999
e2(a,j,c('�H�эB�uUGМ��JXHQ[WV.'),c('Мэ'))end
end
local function er(...)return(d.F[3046]or d.cold(3046,function()return d,Y,c,m,b,q,l end))(...)end
function m.pack()for g in pairs(m.old)do if q.Cities()[g]then m.ensureCityGov(g)end end
local dr,dX,cz,c9={},{},{},{}for g,z in pairs(m.fame)do if z~=0 then dr[#dr+1]=g..':'..z end end
for g,z in pairs(m.cityTax)do dX[#dX+1]=g..':'..z end
for g,z in pairs(m.treasury)do cz[#cz+1]=g..':'..z end
for g,z in pairs(m.approval)do c9[#c9+1]=g..':'..z end
return table.concat({m.mayorCid,m.termWeeksLeft,table.concat(dr,','),table.concat(dX,','),table.concat(cz,','),table.concat(c9,','),2
},'|')end
function m.unpack(V)m.fame,m.cityTax,m.treasury,m.approval={},{},{},{}m.mayorCid,m.termWeeksLeft,m.lastActionMsg=0,0,nil
m.acts,m.lastDecree,m.old={},{},{}
m.lastSpeechDay,m.lastAdsDay,m.lastRunDay=-9,-9,-999
if not V or V==''then return end
local a={}for k in(V..'|'):gmatch('([^|]*)|')do a[#a+1]=k end
m.mayorCid=tonumber(a[1])or 0
m.termWeeksLeft=tonumber(a[2])or 0
local function cT(hV,gC)
for aN in(hV or''):gmatch('[^,]+')do
local n,z=aN:match('^(%d+):([%-%d]+)$')if n then gC[tonumber(n)]=tonumber(z)end
end
end
cT(a[3],m.fame);cT(a[4],m.cityTax)cT(a[5],m.treasury);cT(a[6],m.approval)if a[7]~='2'then m.old,m.treasury=m.treasury,{}end
end
b.Politics=m
d.reg('politics',{getFame=m.getFame,addFame=m.addFame,changeApproval=m.changeApproval,mayorSalary=m.mayorSalary,runForMayor=m.runForMayor,week_end=hT,city_mod=f2,extra=function()
return{sp=m.lastSpeechDay,ad=m.lastAdsDay,run=m.lastRunDay,acts=m.acts,dec=m.lastDecree}end,setExtra=function(k)m.lastSpeechDay,m.lastAdsDay,m.lastRunDay=k.sp or-9,k.ad or-9,k.run or-999
m.acts,m.lastDecree=k.acts or{},k.dec or{}
if next(m.acts)and#q.Cities()>0 then Y.refresh()end
end,pack=m.pack,unpack=m.unpack,deal_cards=function(al)if m.mayorCid>0 then
local g=m.mayorCid
local e=q.Cities()[g]local L,a4,aB=m.ensureCityGov(g)
al[#al+1]={c('Мэ . ')..(e and q.title(e)or'?')..': '..c('��')..b.dollars(a4)..' · '..aB..'%',b.go('politics')}end
end,screens={mayor=er,politics=er},})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ar,av,aP=b.L,b.esc,b.unesc,b.roll
local q,Y,C,p,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local function b5(k)return P(k*100+0.5)/100 end
local o={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function o.countryLaw(cM)cM=cM or 1
local dM=(b.seed or 1)+cM*97
local fW=(dM%3)
local gh=(dM%4==0)local f8=K(4+(dM%6)+(b.year>=1970 and 1 or 0),2,10)return{country=cM,betRule=fW,debtArrest=gh,courtIndep=f8,}end
function o.localClinicState(g)local e=q.Cities()[g]if not e or e.ghost then return'none',c('�rSUAN��&�')end
local g1=C.visited[g]or C.get(g,'clinic')if not g1 and q.S(b.hero)~=g and not b.debug then
return'unknown',c('Е��RC�Z (����ZAKuM)')end
local fg=e.services and e.services[3]
if not fg then return'none',c('Б�&� �IN')end
if fg.open<=0 then return'closed',c('М�=��&�Bs�')end
local hA=(e.d.care<=2)and(aP(g*13,(b.elapsed or 0)+77,100)<=45)if hA then return'full',c('Б�&�BOXNF��~��RN')end
return'open',c('�z� X� (O@M)')end
function o.findNearestClinics(...)return(d.F[3047]or d.cold(3047,function()return b,q end))(...)end
function o.visitClinic(...)return(d.F[3048]or d.cold(3048,function()return d,o,p,C,c,b end))(...)end
function o.charityVisit(...)return(d.F[3049]or d.cold(3049,function()return d,o,p,c,b end))(...)end
function o.availableCourse(...)return(d.F[3050]or d.cold(3050,function()return c,b,q end))(...)end
function o.findNearestSchools(...)return(d.F[3051]or d.cold(3051,function()return Y,o,b,q,l end))(...)end
function o.enroll(...)return(d.F[3052]or d.cold(3052,function()return d,o,c,b,q,l end))(...)end
function o.onJobQuit()local J,a=o.bond,b.person
if not J or not a then return end
local ck=l(1,y(J.fee*J.weeks/8))local eV=M(a.cash,ck)a.cash=a.cash-eV;a.rentDebt=a.rentDebt or 0
o.bond=nil
if o.course then o.course.sponsored=false end
b.log(c('У�'),c('Ц  :  $'..eV..'.'))end
local function eF(aR,j)local a=b.person
a.edu=l(a.edu or 1,aR.targetEdu)if a.stats then
b.Odds.grow(4,100);b.Odds.read(15);b.Odds.xp(50)
if aR.targetEdu>=4 then b.Odds.grow(6,100)end
end
o.course=nil
local bJ=c('�^rUf')..aR.name..c('. И ')..a.stats[4]..'/10.'b.log(c('�'),bJ)if j then j.stopReason=bJ else b.err=bJ end
end
function o.accrueLoanDays(R,ep)if not R or R.principal<=0 or ep<=0 then return 0 end
local aA=b5(R.principal*R.rate*ep/365.0)R.accruedInt=b5((R.accruedInt or 0)+aA)return aA
end
function o.payLoan(...)return(d.F[3053]or d.cold(3053,function()return d,b,l,M,b5 end))(...)end
function o.creditLimit(...)return(d.F[3054]or d.cold(3054,function()return o,b,P,l end))(...)end
function o.finance(aX)
local cu=math.ceil(aX*0.4);local F=aX-cu
for L,aa in ipairs(o.loans)do if aa.kind=='biz'and aa.principal>0 then return nil,c('�=JBKdMC&h+M�S.')end end
if b.person.traits and b.person.traits.record then return nil,c('�W�����+M�SE���.')end
return cu,F,math.ceil(F*0.0075)end
function o.buyOnCredit(...)return(d.F[3055]or d.cold(3055,function()return o,b,q,l end))(...)end
local function hz(R,j)local ac,z
for F,f in ipairs(b.Biz.firms)do local k=b.Biz.liquidationValue(f);if not f.illegal and k>(z or 0)then ac,z=F,k end end
if not ac then return end
local at,a=b.Biz.firms[ac].name,b.person
b.Biz.closeAndSellFirm(ac)
o.payLoan(R,M(a.cash,R.principal+R.accruedInt))if j then j.stopReason=c('Б�*HJ BYA�CSf')..at..'.'end
end
function o.garnish(ak)local dO=0
for L,R in ipairs(o.loans)do
if R.principal>0 and(R.stage or 0)>=3 then
local k=M(P(ak/4),math.ceil(R.principal+R.accruedInt))if k>0 then
local B=M(R.accruedInt,k)R.accruedInt=b5(R.accruedInt-B)R.principal=l(0,b5(R.principal-(k-B)))dO=dO+k
end
break
end
end
return dO
end
function o.takeLoan(...)return(d.F[3056]or d.cold(3056,function()return d,o,c,b,q,P,l,b5 end))(...)end
function o.arrestChance(dg,fV)local hI=dg and dg.d and dg.d.safe or 5
local N=b.Odds and b.person and b.person.stats and(b.Odds.s(4)-5)*3+(b.Odds.s(6)-5)*2+(b.Odds.s(3)-5)*2 or 0
return K((fV or 18)+hI*6-N,5,95)end
function o.mercy(dA)return b.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{P(b.Odds.fame(dA.cid)/5),{' '}},{dA.hasLawyer and 22 or 0,{''}},{dA.speech or 0,{' '}},{b.Odds.has('law')and 15 or 0,{'=&CsuV'}},{-7*M(4,b.Prison and b.Prison.terms or 0),{'�CH�'}}},2,75)
end
function o.commitTheft(...)return(d.F[3057]or d.cold(3057,function()return d,o,C,c,b,q,K,l end))(...)end
local d4={
hunger={'УL X�Y~'},illness={'УL X�Y�&'},exhaustion={'�C�LJEe'},age={'УL X DHD'},violence={'��P d^@S'},road={'��P@e'},
heart={'УL XWL�'},tb={'УL X�L��s'},ulcer={'У  '},tumor={'У  '},sugar={'УL X@N'},side={'УL X U�M'},
verdict={'��*EzViW�'},work={'���OX'},crash={'��P �z'},crime={'�� X ��OMS'},luck={'��*ESKW]D'},fire={'��*A�Cs'},river={'��Fd �T'},
food={'УLFXOpIzj'},rabies={'УL X�UD�'},fall={'��FW��'},bone={'УLFK�pI��'},}function o.epitaph()local a=b.person
local i=d4[a.deathCause or'exhaustion']or d4.exhaustion
local du=c(i[1],i[2])if b.ru and a.sex==2 then du=du:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return du..', '..q.shortPlace(b.hero)..', '..p.age(a)..c(' .')
end
function o.lifeSummary(...)return(d.F[3058]or d.cold(3058,function()return p,C,c,b,P,l end))(...)end
function o.checkDeathBio()local a=b.person
if a and not a.alive and not o.bioSaved then
o.bioSaved=true
if b.Jobs and b.Jobs.current then b.Jobs.current=nil;a.job=nil end
local id=p.birthYear(a)..'–'..b.year
local ev=o.epitaph()local gO=table.concat(p.bioLines(a),'\n')..'\n'..table.concat(o.lifeSummary(),'\n')..'\n'..ev
if aV then aV.saveCompletedBio(a.name,id,ev,gO)end
b.dirty=true
b.screen='bio_end'end
end
local function hs(a,j)if o.recovery then
o.recovery.daysLeft=o.recovery.daysLeft-1
p.heal(a,3)if o.recovery.daysLeft<=0 then
a.illness=0
o.recovery=nil
end
end
local aR=o.course
local cA=b.weekday()if aR and cA>=2 and cA<=4 and o.prisonDays<=0 then
if(b.hour or 16)<18 and a.energy>=14 and q.S(b.hero)==aR.cid then
a.energy=l(0,a.energy-10)aR.classesDone=aR.classesDone+1
if aR.classesDone>=aR.classesNeed then eF(aR,j)end
else
aR.missed=(aR.missed or 0)+1
end
end
local gd=q.C(b.hero)for L,R in ipairs(o.loans)do
if R.principal>0 then
o.accrueLoanDays(R,1)if(b.elapsed or 0)>=R.nextDueDay then
R.nextDueDay=(b.elapsed or 0)+7
if a.cash>=R.weeklyPay then
o.payLoan(R,M(R.principal+R.accruedInt,R.weeklyPay))
else
local hh=gd==R.country
R.stage=(R.stage or 0)+1
if R.stage>=4 and R.kind=='biz'then hz(R,j)elseif R.stage==1 and j then
j.stopReason=c('�HHU*Q�*E+Mf$')..R.weeklyPay..'.'elseif R.stage==3 and j then
j.stopReason=c('Б��N�L�N�IJV�.')elseif R.stage==4 and j then
j.stopReason=c('�]CUCET&AY')elseif R.stage>=5 and hh and R.kind~='family'and o.countryLaw(R.country).debtArrest and o.prisonDays==0 then
o.prisonDays=7;R.stage=2
if b.Prison then b.Prison.enter(7)end
if j then j.stopReason=c('А� BpKUCUWBEY (7@.)')end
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
a.stress=K((a.stress or 0)+2,0,100)if o.prisonDays==0 then
b.log(c('�'),c('�H �uUF��y~�'))
if j then j.stopReason=c('�H �uUF��y~�')end
end
end
o.checkDeathBio()end
local function gt(...)return(d.F[3059]or d.cold(3059,function()return d,o,p,c,b,q,l end))(...)end
local function hw(t)return string.format('%.1f%%',t*100)end
local function dm(...)return(d.F[3060]or d.cold(3060,function()return d,o,p,C,c,b,q,P,eF,l,M,hw end))(...)end
local function go(...)return(d.F[3061]or d.cold(3061,function()return o,p,c,b end))(...)end
function o.pack()local i=o.course
local gc=i and table.concat({i.targetEdu,i.cid,ar(i.name),i.classesNeed,i.classesDone,i.missed,i.sponsored and 1 or 0},':')or''
local ad={}for L,aa in ipairs(o.loans)do
ad[#ad+1]=table.concat({aa.id,aa.country,string.format('%.2f',aa.principal),string.format('%.4f',aa.rate),string.format('%.2f',aa.accruedInt),aa.weeklyPay,aa.nextDueDay,aa.stage,aa.kind},':')end
return o.prisonDays..'|'..gc..'|'..table.concat(ad,',')
end
function o.unpack(V)o.course,o.loans,o.legalCase,o.recovery,o.prisonDays,o.bioSaved=nil,{},nil,nil,0,false
o.bond,o.charityDay,o.lastSelfStudyDay,o.visitDay,o.servedDays=nil,-99,-1,nil,0
if not V or V==''then return end
local hx,di,g9=V:match('^(%d+)|([^|]*)|(.*)$')o.prisonDays=tonumber(hx)or 0
if di and di~=''then
local fk,g,a_,f4,f0,hf,hR=di:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if fk then
o.course={targetEdu=tonumber(fk),cid=tonumber(g),name=av(a_),classesNeed=tonumber(f4),classesDone=tonumber(f0),missed=tonumber(hf),sponsored=hR=='1'}
end
end
for aN in(g9 or''):gmatch('[^,]+')do
local T,f5,bM,hF,fQ,ib,dD,au,g0=aN:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if T then
o.loans[#o.loans+1]={id=tonumber(T),country=tonumber(f5),principal=tonumber(bM),rate=tonumber(hF),
accruedInt=tonumber(fQ),weeklyPay=tonumber(ib),nextDueDay=tonumber(dD),stage=tonumber(au),kind=g0}end
end
end
b.EduLaw=o
d.reg('edu_law',{countryLaw=o.countryLaw,arrestChance=o.arrestChance,accrueLoanDays=o.accrueLoanDays,payLoan=o.payLoan,
checkDeathBio=o.checkDeathBio,day_step=hs,week_end=function()local J=o.bond
if J and b.Jobs and b.Jobs.current then
J.weeks=J.weeks-1
if J.weeks<=0 then o.bond=nil end
end
end,extra=function()local i=o.course
return{lc=o.legalCase,rec=o.recovery,bond=o.bond,ch=o.charityDay,st=o.lastSelfStudyDay,
v=o.visitDay,sd=o.servedDays,bio=o.bioSaved,fee=i and i.fee}end,setExtra=function(k)o.legalCase,o.recovery,o.bond=k.lc,k.rec,k.bond
o.charityDay,o.lastSelfStudyDay,o.visitDay,o.servedDays=k.ch or-99,k.st or-1,k.v,k.sd or 0
o.bioSaved=k.bio or false
if o.course then o.course.fee=k.fee or 40 end
end,pack=o.pack,unpack=o.unpack,deal_cards=function(al)for L,aa in ipairs(o.loans)do
if aa.principal>0 then
al[#al+1]={c('�: ')..b.dollars(math.ceil(aa.principal+aa.accruedInt)),function()b.open('bank',1)end}
break
end
end
if o.course then
al[#al+1]={c('У�: ')..o.course.classesDone..'/'..o.course.classesNeed,function()b.open('edu_law',1)end}end
if o.legalCase then
al[#al+1]={c('�  ')..l(0,o.legalCase.dueDay-(b.elapsed or 0))..c(' .: ')..o.legalCase.charge,function()b.open('law',1)end}
end
end,screens={clinic=gt,edu_law=function()dm(1)end,bank=function()dm(2)end,law=function()dm(3)end,bio_end=go,},})
end
do
local b=d.V
local P,M,l,y,K=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c,ar,av=b.L,b.esc,b.unesc
local q,Y=b.World,b.Civic
local ay={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local c7={1,1,2,10,40,1,1,2,10}local c3={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local fB={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local cF={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local fI={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local fH={}local v={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=ay,SIZE=c7,
}function v.size(f)return c7[f.fmt]or 1 end
function v.start(eE)local G=ay[eE]local F=G[5]*G[6]*G[7]*(eE==9 and 4 or 1)+G[12]*34+20
local N=F>=10000 and 1000 or F>=1000 and 100 or 10
return y(F/N)*N
end
function v.debtLimit(f)return f.illegal and 55 or l(55,y(v.start(f.fmt)*0.4))end
function v.retail(f)return f.fmt<=2 or f.fmt==9 end
local function bt(f)return b.Plant and b.Plant.has(f)end
function v.branchDef(cc)return c3[cc or 1]or c3[1]end
function v.branchName(cc)local J=v.branchDef(cc);return c(J[2],J[3])end
function v.rawName(cc)local J=v.branchDef(cc);return c(J[4],J[5])end
function v.activeProductsLine(f)if f.illegal then return c('ТU�hye')end
if bt(f)then return b.Plant.line(f)end
local J=v.branchDef(f.prof or 1)local aF=b.ru and J[6]or J[7]local W=K(f.level or 1,1,3)local H={}for B=1,W do H[#H+1]=aF[B]end
return table.concat(H,' + ')end
function v.nextWorkshopProduct(f)local J=v.branchDef(f.prof or 1)local aF=b.ru and J[6]or J[7]local cq=(f.level or 1)+1
return aF[cq]or c('М~L&s� �&')end
function v.optimalStaff(f)if bt(f)then return b.Plant.stats(f).slots end
local G=ay[f.fmt]or ay[1]return l(1,G[5]*(f.level or 1))end
function v.weekNeed(f)if bt(f)then return P(b.Plant.stats(f).cap)end
return v.optimalStaff(f)*ay[f.fmt][6]end
function v.workerWeeklyWage(f)local e=q.Cities()[f.cid]return K(y((Y.meanWeeklyWage(e)or 34)*0.68),14,60)
end
function v.cityProducesBranch(...)return(d.F[3062]or d.cold(3062,function()return v,c,q,M end))(...)end
function v.scanSupplyChain(...)return(d.F[3063]or d.cold(3063,function()return v,q end))(...)end
function v.effectiveSupplyCosts(f)
local E,J,i=v.supplyBase(f)if bt(f)then E=l(1,y(E*b.Plant.stats(f).raw*10)/10)end
return E,J,i
end
function v.supplyBase(...)return(d.F[3064]or d.cold(3064,function()return v,ay,c,cF,c7,b,q,l,y end))(...)end
function v.hasFirmIn(g)for L,f in ipairs(v.firms)do if f.cid==g and f.cond>0 then return true end end
return false
end
function v.raidRiskPct(f)if not f or not f.illegal or f.conserved or f.cond<=0 then return 0 end
return(b.Ward.raid(f))end
function v.listManagerCandidates(g,f)local aC=(f and v.size(f)or 1)^0.6
local H={}for bB=1,3 do
local co=cF[bB]local a_=Y.mayor({originId=g*19+bB*11})H[bB]={tier=bB,name=a_,role=c(co[2],co[3]),exp=co[4],salary=y(co[5]*aC),maxShops=co[8],
}end
return H
end
function v.hireManager(f,aD)if not f then return false end
return d.tx(function()if not aD then
f.hasManager=false;f.mgrTier=0;f.mgrName='';f.mgrPay=0
else
f.hasManager=true;f.mgrTier=aD.tier;f.mgrName=aD.name;f.mgrPay=aD.salary
b.log(c('�'),c('� �'..f.name..'�  �� '..aD.name..' ( '..aD.exp..', $'..aD.salary..'/).'))end
return true
end)end
function v.openNew(...)return(d.F[3065]or d.cold(3065,function()return d,v,ay,c,b,q,K,l,y end))(...)end
function v.acquireExisting(...)return(d.F[3066]or d.cold(3066,function()return d,v,Y,ay,fB,c,b,q,l,y end))(...)end
function v.upgradeCost(f)local G=ay[f.fmt]or ay[1]return y(G[4]*0.60*(f.level or 1))
end
function v.upgradeFirm(...)return(d.F[3067]or d.cold(3067,function()return d,v,c,b,bt,M end))(...)end
function v.liquidationValue(f)if not f then return 0 end
local G=ay[f.fmt]or ay[1]local gI=y(G[4]*(1+((f.level or 1)-1)*0.4)*(l(0,f.cond)/10.0)*0.55)local hU=y((f.stock or 0)*(f.unitCost or 2)*0.8)return l(0,(f.cash or 0)+hU+gI)
end
function v.closeAndSellFirm(...)return(d.F[3068]or d.cold(3068,function()return d,v,c,b,K,l end))(...)end
function v.transferCash(f,bF)local a=b.person
if not f or not a or bF==0 then return false end
if bF>0 and a.cash<bF then return false,c('�CQN@U�P�S')end
if bF<0 and f.cash<(-bF)then return false,c('� TCSBUCэW')end
return d.tx(function()a.cash=a.cash-bF
f.cash=f.cash+bF
return true
end)end
function v.buyBatch(f,bN)
if not f or f.cond<=0 or bN<=0 then return false end
local fo=(f.supplyMode or 0)==0 and f.unitCost or select(1,v.effectiveSupplyCosts(f))local aX=y(bN*fo)if f.cash<aX then return false,c('�� TC')..b.dollars(aX)end
return d.tx(function()f.cash=f.cash-aX
f.unitCost=fo
f.stock=(f.stock or 0)+bN
return true
end)end
function v.payFrom(f,bh)local a=b.person
local E=K(f.cash,0,bh);f.cash=f.cash-E;bh=bh-E
local J=K(a.cash,0,bh);a.cash=a.cash-J;bh=bh-J
f.cash=f.cash-bh
end
local dd
local function hc(...)return(d.F[3069]or d.cold(3069,function()return v,cF,b,dd,bt,y end))(...)end
dd=function(...)return(d.F[3070]or d.cold(3070,function()return d,v,c,b,l end))(...)end
function v.bankrupt(f,j)f.cond=0;f.stock=0;f.conserved=true
f.lastEvent=c('� �'..f.name..'� .')b.log(c('Б�HD�'),f.lastEvent)
if j then j.stopReason=f.lastEvent end
end
function v.reopen(f)return 30*v.size(f)end
function v.setConserved(f,hr)local a=b.person
if hr then return d.tx(function()f.conserved=true;f.rest=0;f.lastEvent=c('�SEjeUfO~VRN.');return true end)end
if f.cond<2 then return false,c('�=JBtufyiV&COM.')end
local i=v.reopen(f)if a.cash<i then return false,c('� ')..b.dollars(i)..'.'end
return d.tx(function()a.cash=a.cash-i;f.conserved=false;f.lastEvent=c('�SEVBX�.');return true end)
end
function v.repairCost(f)return l(8,y((ay[f.fmt]or ay[1])[4]*0.05))end
function v.repair(f)local a,i=b.person,v.repairCost(f)if f.cond>=10 then return false,c('�iV&Cr�')end
if a.cash+l(0,f.cash)<i then return false,c('� ')..b.dollars(i)end
return d.tx(function()v.payFrom(f,i);f.cond=M(10,f.cond+2);return true end)end
function v.stepFirmWeek(...)return(d.F[3071]or d.cold(3071,function()return v,ay,c,cF,b,q,bt,P,l,hc,M,y end))(...)end
function v.equity(f)return(f.cash or 0)+(f.stock or 0)*(f.unitCost or 0)end
function v.getOwnedOverride(g,n,h4)for L,f in ipairs(v.firms)do
if f.cid==g and f.acqK==n and f.acqU==h4 and f.cond>0 then
return{annualSales=(f.lastSales or 0)*312,condition=f.cond}
end
end
return nil
end
function v.getNewFirmsCityDelta(g,f7)local dn,dp=0,0
for L,f in ipairs(v.firms)do
if f.cid==g and f.acqK==0 and not f.illegal and not f.conserved and f.cond>0 then
local ea=(f.lastSales or 0)*312
dn=dn+ea
dp=dp+P(ea*(f7 or 5)/100)end
end
return dn,dp
end
local function fm(a7)return function()local dF,Z=a7();b.err=not dF and Z or nil end end
local function gs(...)return(d.F[3072]or d.cold(3072,function()return d,c3,v,ay,c,fH,fI,b,q,bt,K,P,l,M,y,fm end))(...)end
function v.credit(...)return(d.F[4001]or d.cold(4001,function()return d,c,b end))(...)end
local function gr(...)return(d.F[4002]or d.cold(4002,function()return v,c,b end))(...)end
local function gp(...)return(d.F[4003]or d.cold(4003,function()return d,v,c,b,l,y,fm end))(...)end
local function gq()local aE=v.pendingEvent
if not aE then b.screen=#v.firms>0 and'business'or'place';return end
b.header(aE.title)local D=b.wrap(aE.desc,80,444,26)for B,cs in ipairs(aE.opts)do
b.btn(8,l(230,D+22)+(B-1)*84,464,74,cs[1],function()cs[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function v.grow(f)local G,a1=ay[f.fmt]or ay[1],v.size(f)
f.unitCost,f.sellPrice,f.delivery,f.upkeep=G[7],G[8],G[10],G[11]if f.rent>0 then f.rent=G[9]end
f.workers,f.stock,f.cash,f.mgrPay=f.workers*a1,f.stock*a1,f.cash*a1,y((f.mgrPay or 0)*a1^0.6)f.lastSales,f.lastProfit,f.reserve=f.lastSales*a1,f.lastProfit*a1,v.start(f.fmt)
end
function v.pack()local H={}for L,f in ipairs(v.firms)do
H[#H+1]=table.concat({f.id,f.cid,f.fmt,ar(f.name),f.cash,f.stock,f.unitCost,f.sellPrice,f.rent,f.delivery,f.upkeep,f.taxPct,f.workers,f.hasManager and 1 or 0,f.conserved and 1 or 0,f.cond,f.acqK,f.acqU,f.lastSales,f.lastProfit,
f.level or 1,f.illegal and 1 or 0,f.prof or 1,f.priceMode or 2,f.supplyMode or 1,f.mgrTier or 0,ar(f.mgrName or''),f.mgrPay or 0,f.autoDiv and 1 or 0,f.reserve or v.start(f.fmt)},':')end
return v.nextId..'|'..table.concat(H,';')end
function v.unpack(V)v.firms,v.nextId,v.pendingEvent={},1,nil
if not V or V==''then return end
local hm,ds=V:match('^(%d+)|(.*)$')v.nextId=tonumber(hm)or 1
for aN in(ds or''):gmatch('[^;]+')do
local a={}for k in(aN..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=20 then
v.firms[#v.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=av(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=av(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=v
d.reg('business',{hasFirmIn=v.hasFirmIn,stepFirmWeek=v.stepFirmWeek,upgradeFirm=v.upgradeFirm,
scanSupplyChain=v.scanSupplyChain,getOwnedOverride=v.getOwnedOverride,getNewFirmsCityDelta=v.getNewFirmsCityDelta,week_end=function(L,j)for L,f in ipairs(v.firms)do v.stepFirmWeek(f,nil,j)end
end,extra=function()local ew={}for L,f in ipairs(v.firms)do ew[f.id]={b=f.boost,i=f.idle,r=f.rest,w=f.wear,e=f.lastEvent,d=f.deal,a=f.age}end
local aE=v.pendingEvent
return{z=1,f=ew,ek=aE and aE.kind,ef=aE and aE.firmId,sel=v.selIdx}end,setExtra=function(k)v.selIdx=k.sel or 1
for L,f in ipairs(v.firms)do
if not k.z then v.grow(f)end
local E=k.f and k.f[f.id]if E then f.boost,f.idle,f.rest,f.wear,f.lastEvent,f.deal,f.age=E.b,E.i,E.r,E.w,E.e or'',E.d,E.a end
if k.ek and f.id==k.ef then v.pendingEvent=dd(f,k.ek);v.pendingEvent.kind=k.ek end
end
end,pack=v.pack,unpack=v.unpack,deal_cards=function(al)if#v.firms>0 then
local f=v.firms[1]al[#al+1]={f.name..': '..c(' ')..b.dollars(f.cash)..' ('..(f.lastProfit>=0 and'+'or'')..b.dollars(f.lastProfit)..c('  .)'),
function()b.open('business',1)end}end
end,screens={business=gs,biz_mgr=gr,biz_cash=gp,biz_event=gq,},})
end

end