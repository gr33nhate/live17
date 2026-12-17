return function()
local e=L17
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,au,ax=b.L,b.esc,b.unesc
local m=b.World
local D={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function fe(fp)
if not fp then return''end
local E={}for n,f in pairs(fp)do
E[#E+1]=table.concat({au(n),au(tostring(f.val or'')),f.obsDay or 0,f.gotDay or 0,au(f.src or''),f.conf or 1,au(tostring(f.oldVal or'')),f.oldDay or 0},'~')end
return table.concat(E,'\n')end
local function gq(V)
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
b.Store.writeCityNotes(D.activeCid,fe(D.facts[D.activeCid]))D.facts[D.activeCid]=nil
end
D.activeCid=g
local V=b.Store and b.Store.readCityNotes(g)or nil
D.facts[g]=gq(V)return D.facts[g]end
function D.record(g,c1,d1,h1,gd,cs)local bX=D.ensureCity(g)if not bX then return end
local ay=bX[c1]local eo=gd and 2 or 1
local eY=b.elapsed or 0
cs=cs or eY
if ay then
if ay.conf==2 and eo<2 and cs<=ay.obsDay then
ay.oldVal=tostring(d1);ay.oldDay=cs
return
end
if tostring(ay.val)~=tostring(d1)then
ay.oldVal=ay.val;ay.oldDay=ay.obsDay
end
end
bX[c1]={val=tostring(d1),obsDay=cs,gotDay=eY,
src=h1 or c(''),conf=eo,oldVal=ay and ay.oldVal or nil,oldDay=ay and ay.oldDay or 0,}b.dirty=true
end
function D.get(g,c1)local bX=D.ensureCity(g)return bX and bX[c1]or nil
end
function D.isStale(eA,eR)if not eA then return true end
local ag=(b.elapsed or 0)-(eA.obsDay or 0)local he=eR=='vacancy'and e.cfg.vacancyFreshDays or eR=='price'and e.cfg.priceFreshDays or 30
return ag>he
end
function D.onArrive(g)if not g or g<=0 then return end
if not D.visited[g]then D.visited[g]=b.elapsed or 0 end
D.seenDay[g]=b.elapsed or 0
D.ensureCity(g)end
function D.level(g)local d=g and m.Cities()[g]if not d then return 0 end
if D.visited[g]or m.S(b.hero)==g or(b.year or 1932)>=1990 then return 2 end
if D.seenDay[g]or(b.year or 1932)>=1920 then return 1 end
if d.country==m.C(b.hero)or(d.pop or 0)>=18000 or(d.class or 1)>=3 then return 1 end
local cD=m.Countries()if cD[d.country]and cD[d.country].cap==g then return 1 end
if b.hero and d.cells and d.cells[1]then
local dz,g4=m.xy(b.hero);local ci,cj=m.xy(d.cells[1])
if(math.abs(dz-ci)+math.abs(g4-cj))<=20 then return 1 end
end
return 0
end
function D.approxPop(d,ap)if not d or d.ghost then return c('�')end
local a=d.pop or 0
if(ap or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..c(' ')end
if a>=1000 then
local n=z(a/100)/10
local M=(n==P(n))and tostring(P(n))or string.format('%.1f',n)return M..c(' .')end
return a..c(' .')elseif ap==1 then
if a>=1000000 then return'~'..z(a/1000000)..c(' ')elseif a>=90000 then return'~'..(z(a/10000)*10)..c(' .')
elseif a>=10000 then return'~'..(z(a/5000)*5)..c(' .')elseif a>=1500 then return'~'..o(2,z(a/1000))..c(' .')else return c('<1.5 .')end
end
return a>=15000 and c('')or c('')end
function D.publicSummary(g)
local d=g and m.Cities()[g]if not d then return nil end
local Y=b.Civic
local ap=D.level(g)local cw=D.approxPop(d,ap)local aY=Y and Y.econState and Y.econState(d)or{id='stable',tag=c('�'),desc=''}local eS=d.ghost and c('Р')or d.class==1 and c('�')or c('Г')
local gY=d.ghost and c('Р')or d.class==1 and c('�')or d.class>=3 and c('���he')or c('Г')if d.ghost then
return{lvl=ap,popStr=cw,econTag=aY.tag,mapSub=eS..' · '..cw,lines={c('���-w�IZA�F�LI^BsHUqOYRN.'),
c('Б�&�F�AAX s�.'),}}end
local eK=d.services and d.services[3]and d.services[3].open>0
local eN=d.services and d.services[2]and d.services[2].open>0
local eJ=(d.class or 1)>=2
local g1=d.services and d.services[1]and d.services[1].open>0
local bt={}if eK then bt[#bt+1]=c('�')end
if eN then bt[#bt+1]=c('�УЗ')elseif eJ then bt[#bt+1]=c('У�')end
if d.station then bt[#bt+1]=c('Ж/�')end
local c3=Y and Y.meanWeeklyWage and Y.meanWeeklyWage(d)or 28
local fV=z(c3*(aY.mult or 1.0))local hg=gY..' ('..cw..c(' .). ')..(aY.desc or'')..(ap>=1 and(c(' � : ~$')..fV..c('/.'))or'')local gt=eK and c('М+�=fOYN��&�F�IO.')
or(d.services and d.services[3])and c('М+�=f�=��&�Bd s�.')or c('М+�=:W�h�&�RN — �� M[�W�+.')
local gM=eN and c('�OV&f�IXFZ�CAУ&�MN!')or eJ and c('�OV&f�IXBAt�U]CZ�C(�УЗBN).')
or g1 and c('�OV&fOYN��EX.')or c('�OV&f� s+URN.')local g5=(d.now or 0)>0 and(c('�H~D�f')..m.product(d,1)..((d.now or 0)>1 and(', '..m.product(d,2))or''))
or c('ХD�fS�C�AA���CфL')local dZ=d.air and c('� ��JqэHK')or d.station and c('� ЕDI/P�J')or c('� Аy /@e')
if b.Prison and b.Prison.has(g)then dZ=dZ..c(' · Т�')end
return{lvl=ap,popStr=cw,econTag=aY.tag,badge=table.concat(bt,' · '),mapSub=eS..' · '..cw..' · '..aY.tag,lines={hg,gt,gM,g5..dZ},
}end
function D.verbalThemes(...)return(e.F[3007]or e.cold(3007,function()return c,z end))(...)end
function D.addContact(aw,cY,g,fr)for J,i in ipairs(D.contacts)do
if i.name==aw and i.cid==g then
i.trust=L((i.trust or 50)+(fr or 0),0,100)b.dirty=true
return i
end
end
local aT={id=#D.contacts+1,name=aw,role=cY,cid=g,trust=L(14+(fr or 0),0,100)}
D.contacts[#D.contacts+1]=aT
b.dirty=true
return aT
end
function D.cityScale(...)return(e.F[3008]or e.cold(3008,function()return c,b,m,L,N,z end))(...)end
function D.visitedCityIds()local E={}for g in pairs(D.visited)do E[#E+1]=g end
return E
end
function D.pack()if D.activeCid and D.facts[D.activeCid]and b.Store then
b.Store.writeCityNotes(D.activeCid,fe(D.facts[D.activeCid]))end
local d2={}for g,H in pairs(D.visited)do
d2[#d2+1]=g..':'..H..':'..(D.seenDay[g]or H)end
local dl={}for J,i in ipairs(D.contacts)do
dl[#dl+1]=table.concat({au(i.name),au(i.role),i.cid,i.trust},':')
end
return table.concat(d2,',')..'|'..table.concat(dl,';')end
function D.unpack(V)D.visited,D.seenDay,D.facts,D.contacts,D.activeCid={},{},{},{},nil
if not V or V==''then return end
local ik,gg=V:match('^([^|]*)|(.*)$')for dC in(ik or''):gmatch('[^,]+')do
local g,gS,dP=dC:match('^(%d+):(%d+):(%d+)$')if g then g=tonumber(g);D.visited[g]=tonumber(gS);D.seenDay[g]=tonumber(dP)end
end
for dC in(gg or''):gmatch('[^;]+')do
local a_,hN,g,cA=dC:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if a_ then
D.contacts[#D.contacts+1]={id=#D.contacts+1,name=ax(a_),role=ax(hN),cid=tonumber(g),trust=tonumber(cA)}end
end
end
b.Know=D
e.reg('knowledge',D)
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,ca=b.L,b.Ltbl
local m,Y,D=b.World,b.Civic,b.Know
local cG={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cF={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local c7={}local c6={}
local da={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local fU={}
local U={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function U.friendTier(bD)bD=bD or 10
if bD>=80 then return c('Б��@�')
elseif bD>=55 then return c('�')elseif bD>=30 then return c('�')elseif bD>=12 then return c('З')else return c('��')end
end
function U.findTrust(g,aw)for J,i in ipairs(D.contacts)do
if i.cid==g and i.name==aw then return i.trust or 15 end
end
return 10
end
function U.bond(b2,G)local i=D.addContact(b2.name,b2.role,b2.cid,0)local b0=b2.cid..':'..b2.name
local eF=U.talkDay[b0]~=(b.elapsed or 0)local e1=i.trust or 14
if eF then
U.talkDay[b0]=b.elapsed or 0
i.trust=L(e1+(b.Story and b.Story.trustGain(b.person,G)or G),0,100)end
if e1<55 and i.trust>=55 then
b.log(c('�'),c('�V@�f')..b2.name..'.')end
return i,eF
end
function U.townPeople(g)
local d=m.Cities()[g]if not d or d.ghost then return{}end
local l,u=b.Hero,b.Jobs
local dm=b.Under and b.Under.deadNpcs or{}local aG={}for a0=1,5 do
local bB,bl,bw,fv=g*61+a0*17,nil,nil,nil
for J=0,4 do
bw=(bB%2==0)local a7=bw and ca(cF,c6,(bB%#cF)+1)
or ca(cG,c7,(bB%#cG)+1)local fl=Y.mayor({originId=g*13+a0*7}):match('%S+$')or''bl=a7..' '..fl
if bw then
local eZ;for J,i in ipairs(D.contacts)do if i.name==bl then eZ=true end end
if not eZ and not dm[bl]then bl=a7..' '..b.Family.surname(fl,true)end
end
if not dm[bl]then break end
if b.Owner and b.Owner.gone(bl)>0 then fv=true;break end
bB=bB+1009
end
if not fv and not dm[bl]then
local ag=20+(bB*3)%42
local b3,b4,aK
if a0<=2 and u and u.current and u.current.cid==g then
aK=u.current.craftId or 3
b3=c('� ')b4=(a0==1 and c('� · ')or c('� · '))..l.craftName(aK)elseif a0==1 then
aK=1
b3=c('М')b4=l.craftName(aK)
elseif a0==2 then
aK=(d.now>0 and u and u.craftForCityPlant and u.craftForCityPlant(d))or 4
b3=c('У �')b4=l.craftName(aK)elseif a0==3 or a0==4 then
aK=a0==3 and 9 or((g+a0)%8+1)b3=c('� ф')
b4=a0==3 and c('�LM�фN')or(c('М��h· ')..l.craftName(aK))else
aK=12
b3=c('��+*E��')b4=(d.services and d.services[3]and d.services[3].open>0)and c('ФSL��&�')or c('�HZ O=')
end
local id=ca(da,fU,(bB%#da)+1)local bD=U.findTrust(g,bl)aG[#aG+1]={slot=a0,cid=g,name=bl,age=ag,place=b3,role=b4,craftId=aK,trait=id,tr=(bB%#da)+1,trust=bD,fem=bw,
}end
end
return aG
end
function U.tryTriggerFriendRequest(j,cR)if U.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local bL=b.elapsed or 0
if not cR and(bL-(U.lastReqDay or-40))<28 then return false end
local eq=m.S(b.hero)local cg={}for dA,i in ipairs(D.contacts)do
local hd=U.friendReqDay[i.name]or-99
if(i.trust or 0)>=32 and i.cid==eq and(cR or(bL-hd)>=56)then
cg[#cg+1]={idx=dA,c=i}end
end
if#cg==0 then return false end
if not cR and b.rollHero(100)>22 then return false end
local bq=cg[b.rollHero(#cg)]local i=bq.c
local a=b.person
local g7=b.Politics and b.Politics.mayorCid==eq
local cT=b.Jobs and b.Jobs.current~=nil
local bb={1,2,3,4}if cT then bb[#bb+1]=5 end
if g7 or(a and a.hasRec)then bb[#bb+1]=6 end
local be=bb[b.rollHero(#bb)]if be==U.lastReqTpl and#bb>1 then
be=bb[1]==be and bb[2]or bb[1]end
U.lastReqTpl=be
U.lastReqDay=bL
U.friendReqDay[i.name]=bL
local gn=(cT and o(6,z(b.Jobs.current.weeklyPay/5)))or 10
local bi=be==1 and(24+b.rollHero(5)*6)or be==2 and 30
or be==3 and 10
or be==4 and 8
or be==5 and gn
or 16
U.pendingReq={idx=bq.idx,name=i.name,role=i.role,cid=i.cid,
tpl=be,amt=bi,}if not cR and b.Habit and b.Habit.settleFriend()then return false end
if j then
j.stopReason=c('��  ('..i.name..') —  !')end
b.screen='friend_req'return true
end
local d5={{'UA�O'},{'J� BZ�'},{''},{''},{'KU��U'}}U.ASKS=d5
local function et(...)return(e.F[3009]or e.cold(3009,function()return d5,e,D,c,U,b,L,o,z end))(...)end
function U.settle(y)return et(y)end
b.Social=U
e.reg('social',{townPeople=U.townPeople,tryTriggerFriendRequest=U.tryTriggerFriendRequest,day_step=function(a,j)
for y=#U.owedReturns,1,-1 do
local a9=U.owedReturns[y]if(b.elapsed or 0)>=a9.dueDay then
a.cash=a.cash+a9.amt
if a9.fullAmt and a9.amt<a9.fullAmt then
b.log(c('�'),c(a9.name..'    $'..a9.amt..'  $'..a9.fullAmt..',    .'))
else
b.log(c('�'),c(a9.name..'    +$'..a9.amt..'  �!'))end
table.remove(U.owedReturns,y)end
end
end,week_end=function(a,j)local aO=b.elapsed or 0
for J,i in ipairs(D.contacts)do
local hc=U.talkDay[i.cid..':'..i.name]or-99
if(i.trust or 0)>15 and aO-hc>14 then i.trust=i.trust-1 end
end
for n,H in pairs(U.talkDay)do if aO-H>60 then U.talkDay[n]=nil end end
U.tryTriggerFriendRequest(j)end,extra=function()return{ow=U.owedReturns,pr=U.pendingReq,ld=U.lastReqDay,lt=U.lastReqTpl,fd=U.friendReqDay,hd=U.helpedDay,td=U.talkDay}
end,setExtra=function(k)U.owedReturns,U.pendingReq=k.ow or{},k.pr
U.lastReqDay,U.lastReqTpl=k.ld or-40,k.lt or 0
U.friendReqDay,U.helpedDay,U.talkDay=k.fd or{},k.hd or{},k.td or{}U.selectedNpc,U.lastLine=nil,nil
end,screens={friend_req=et},})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,ca,au,ax=b.L,b.Ltbl,b.esc,b.unesc
local m=b.World
local cG={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local c7={}local cF={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local c6={}
local fL={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local fK={}local fS={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local fR={}local fJ={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local fI={}
local l={}function l.statNames()return b.ru and fS or fR end
function l.illName(hk)return ca(fJ,fI,(hk or 0)+1)end
function l.rollName(a)local a7=a.sex==1 and(b.ru and cG or c7)or(b.ru and cF or c6)local S=b.ru and fL or fK
local n=b.rollHero(#S)a.name=a7[b.rollHero(#a7)]..' '..S[n]..(b.ru and a.sex==2 and(n==3 or n==4 or n>=7)and'а'or'')end
l.POINTS,l.TOP=24,7
function l.reroll()b.hr=1+((b.hr or 19)+P(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),
age=17+N(b.rollHero(40),b.rollHero(40)),stats={2,2,2,2,2,2},custom=false,}l.rollName(a)for J=1,l.POINTS-12 do
local n=b.rollHero(6)while a.stats[n]>=l.TOP do n=n%6+1 end
a.stats[n]=a.stats[n]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function l.freePoints(a)local M=a.stats
return l.POINTS-(M[1]+M[2]+M[3]+M[4]+M[5]+M[6])end
function l.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function l.age(a)if not a then return 22 end
local cf=a.birthY or l.birthYear(a)
local er=b.current()return b.year-cf-((er<(a.m or 7)or(er==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)end
function l.spawn(aE)local bh=m.Cities()local bm={}for R,d in ipairs(bh)do
if not d.ghost and d.pop>0 and(not d.roadNet or d.roadNet==m.mainNet)then bm[#bm+1]=R end
end
local a=aE or b.person or l.reroll()a.stats=a.stats or{4,4,4,4,4,4}a.m=a.m or b.rollHero(12)a.day=a.day or b.rollHero(28)a.birthY=l.birthYear(a)local bx=bm[b.rollHero(#bm)]for J=1,12 do
local ft=bm[b.rollHero(#bm)]if(bh[ft].founded or 1500)<=a.birthY then bx=ft;break end
end
a.home=bx
local bs=b.rollHero(3)==1 and bm[b.rollHero(#bm)]or bx
local bV=e.mods.story
if bV and bV.pickTown then
local c4,hq=bV.pickTown(bm)if c4 then bs=c4;if hq then bx=c4;a.home=c4 end end
end
a.startCid=bs
a.start=bh[bs].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cn=bh[bx]local eC=b.rollHero(100)a.familyTier=eC<=20 and 3 or eC<=68 and 2 or 1
local g2=cn.services and cn.services[1]and cn.services[1].open>0
a.edu=1
if g2 and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cn.services[2]and cn.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=bs==bx and'relatives'or'none'a.homeCid=bs==bx and bx or 0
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
b.log('',c(a.name..'  �   . '..m.title(bh[bs])..'.'))end
if b.Know then b.Know.onArrive(bs)end
if b.Store then b.Store.swapActiveTown(bs)end
if bV and bV.begin then bV.begin(a,bs)end
if b.Family then b.Family.begin(a)end
return a
end
local fB={[0]=0,8,18,40,65}local fC={[0]=0.0,0.4,0.8,1.6,2.6}function l.maxVolume(a)local J,ei=0,0
if e.mods.transit and e.mods.transit.cargoBonus then J,ei=e.mods.transit.cargoBonus()end
return e.cfg.baseBagLiters+(fB[a.bagType or 0]or 0)+(ei or 0)end
function l.trait(a,aw)return a and a.traits and a.traits[aw]end
function l.maxWeight(a)local dg=(l.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if e.mods.transit and e.mods.transit.cargoBonus then dg=dg+(e.mods.transit.cargoBonus()or 0)end
return e.cfg.baseCarryKg+e.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(dg or 0)end
function l.curWeight(a)local bF=fC[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if e.mods.items_housing and e.mods.items_housing.bagWeight then
bF=bF+e.mods.items_housing.bagWeight()end
return z(bF*10)/10
end
function l.curVolume(a)local bF=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if e.mods.items_housing and e.mods.items_housing.bagVolume then
bF=bF+e.mods.items_housing.bagVolume()
end
return z(bF*10)/10
end
function l.stepEnergy(...)return(e.F[3010]or e.cold(3010,function()return e,l,b,L,o end))(...)end
function l.healthCap(a)local ag=l.age(a)local dh=100-o(0,ag-50)-o(0,ag-70)
if l.trait(a,'lungs')then dh=dh-10 end
return L(dh,25,100)end
function l.heal(a,G)if a.health<l.healthCap(a)then a.health=N(l.healthCap(a),a.health+G)end
end
function l.illnessRisk(a,bc)local t,d4=2,{}local function aC(G,hQ,gP)t=t+G;d4[#d4+1]=c(hQ,gP)end
local d=m.city(b.hero)local _=b.current()if _==12 or _<=2 then
if b.Items and b.Items.hasItem(17)then t=t+0 else aC(2,'зима без тёплой одежды','winter without a coat')end
end
if d and d.d and d.d.clean<=3 then aC(3,'грязный город','dirty town')end
if a.satiety<30 then aC(6,'недоедание','hunger')end
if a.energy<20 then aC(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aC(3,'нервы','stress')end
if l.age(a)>55 then aC(2,'возраст','age')end
if l.trait(a,'lungs')then aC(4,'слабые лёгкие','weak lungs')end
if bc=='open'then aC(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local T=b.Events.illnessRisk(m.S(b.hero))if T>0 then aC(T,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then t=z(t/2)end
return t,d4
end
function l.sleepNight(a,bc,ir)local aT=bc=='home'and e.cfg.sleepHome
or bc=='dorm'and e.cfg.sleepDorm
or(bc=='tent'or bc=='ride')and e.cfg.sleepTent
or e.cfg.sleepOpen
if b.Odds then aT=aT+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then l.heal(a,1)end end
local b5=bc~='open'
if b.heat(b.hero)<=0 and not b5 then
aT=P(aT*0.5);a.health=o(0,a.health-6)end
if a.satiety<25 then aT=P(aT*0.65);a.health=o(0,a.health-3)end
a.energy=L(a.energy+aT,0,100)a.stress=o(0,z((a.stress or 0)*(bc=='home'and 0.86 or b5 and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=o(0,a.health-5)end
if a.illness==0 then
if b5 and a.satiety>=35 then l.heal(a,1)end
if b.rollHero(1000)<=l.illnessRisk(a,bc)then
a.illness=1
b.log(c('З'),c('�*HDZpIADNC��.'))
end
elseif a.illness==1 then
local gl=bc=='home'and 40 or b5 and 25 or 5
local t=b.rollHero(100)if t<=gl then a.illness=0
elseif t>(b5 and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b5 and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=o(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=L(z((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local _=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=L(_>60 and _-o(1,P((_-60)*0.1))or _<50 and _+1 or _,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function l.birthday(a)a.age=l.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=N(a.health,l.healthCap(a))
end
function l.migrateFrom11(...)return(e.F[3011]or e.cold(3011,function()return l,b,L end))(...)end
function l.bioLines(a)local bh,cD=m.Cities(),m.Countries()local dy=bh[a.home or 1]or bh[1]local ar=bh[a.startCid or 1]or dy
local gN=({c('БV�OY]D'),
c('Ш��hQ�Q'),c('Рt�U]CZ�'),c('�^�&�MN'),})[a.edu or 1]local gR=({c('�t ZB+]FO�=J[r��h�.'),
c('�= OWtF�@XVq��.'),c('��U=WtWELUA�D.'),})[a.familyTier or 2]local ho=a.startCid~=a.home
and c('�L�*L+RJ^*�A�G')..m.title(ar)..'.'or a.outcast and c('�t � �IF��Is�.')or a.noKin and c('Р~� ^RC�J�.')
or c('Р~�C� �I�')local f8=(a.chronic or 0)>0
and c('�yU]D:*I �qiOP�N*zD T.')or c('ХH&��R+VRCiU.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,m.title(dy),m.title(cD[dy.country])),gR,c('�OV&f')..gN,ho,f8,}end
local cC={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local fD={}function l.craftName(g)return(b.ru and cC or fD)[g or 3]or cC[3]end
function l.brainy(i)return i~=nil and(i>=11 and i<=16 or i==22)end
function l.craftCount()return#cC end
function l.craftLevel(a,g)return(a and a.crafts and a.crafts[g])or 0 end
function l.craftWageBonusPct(a,g)local ap=l.craftLevel(a,g)local by=l.brainy(g)and 0.40 or 0.25
return P(ap*by)
end
function l.craftRankTitle(ap)if ap>=90 then return c('�')elseif ap>=70 then return c('З')elseif ap>=45 then return c('М')elseif ap>=20 then return c('�')else return c('У')end
end
function l.gainCraft(a,g,bz)if not a or not g or g<1 or g>#cC then return 0 end
a.crafts=a.crafts or{}local ay=a.crafts[g]or 0
bz=bz or 1;if bz>0 and b.Odds and b.Odds.has('learn')then bz=bz+P(bz/2)+(bz%2==1 and(b.elapsed or 0)%2 or 0)end
local cr=L(ay+bz,0,100)
a.crafts[g]=cr
a.skills.work=o(a.skills.work or 5,cr)return cr
end
function l.pack()local a=b.person
if not a then return''end
local M=a.stats or{5,5,5,5,5,5}for J,n in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[n]=z(a[n]or 0)end
local a6={}for n,A in pairs(a.crafts or{})do if A>0 then a6[#a6+1]=n..':'..A end end
table.sort(a6)return table.concat({au(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,M[1],M[2],M[3],M[4],M[5],M[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,au(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,au(table.concat(a6,';'))},',')
end
function l.unpack(V)if not V or V==''then l.spawn();return end
local d={}for aN in(V..','):gmatch('([^,]*),')do d[#d+1]=aN end
if#d<30 then l.spawn();return end
local ep={}if d[34]and d[34]~=''then
for hE in ax(d[34]):gmatch('[^;]+')do
local n,A=hE:match('^(%d+):(%d+)$')if n then ep[tonumber(n)]=tonumber(A)end
end
end
b.person={name=ax(d[1]),sex=tonumber(d[2])or 1,age=tonumber(d[3])or 22,m=tonumber(d[4])or 7,day=tonumber(d[5])or 1,birthY=tonumber(d[6])or 1910,stats={tonumber(d[7]),tonumber(d[8]),tonumber(d[9]),tonumber(d[10]),tonumber(d[11]),tonumber(d[12])},
home=tonumber(d[13])or 1,startCid=tonumber(d[14])or 1,start=tonumber(d[15])or 1,familyTier=tonumber(d[16])or 2,edu=tonumber(d[17])or 1,cash=tonumber(d[18])or 0,chronic=tonumber(d[19])or 0,housing=ax(d[20]),homeCid=tonumber(d[21])or 0,health=tonumber(d[22])or 90,energy=tonumber(d[23])or 90,satiety=tonumber(d[24])or 80,
mood=tonumber(d[25])or 70,stress=tonumber(d[26])or 0,happy=tonumber(d[27])or 70,illness=tonumber(d[28])or 0,rations=tonumber(d[29])or 0,meds=tonumber(d[30])or 0,bagType=tonumber(d[31])or 1,tent=tonumber(d[32])==1,alive=tonumber(d[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=ep,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local d6={}for n in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do d6[n]=true end
function l.extra()local E={}for n,A in pairs(b.person or{})do if not d6[n]and type(n)=='string'then E[n]=A end end
return E
end
function l.setExtra(d)if not b.person then return end
for n,A in pairs(d)do b.person[n]=A end
b.person.traits=b.person.traits or{}
end
b.Hero=l
e.reg('hero_health',l)
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,aP=b.L,b.roll
local l=b.Hero
local ac={}b.Face=ac
ac.PARTS={{{'Л�'},8},{{'��'},16},{{'ЦNPX�'},3},{{'Г'},6},{{'Б'},6},
{{'�'},6},{{'Р'},6},{{'Бe�F'},9},{{'�'},9},{{'��'},13},{{'��'},7},{{'�'},6},}local aB,aG=1,nil
local ak=true
local br,bk=math.sin,math.cos
local function I(a,bp)
local G,E=#a/2,{}local function cJ(y)if bp then y=o(1,N(G,y))else y=(y-1)%G+1 end;return a[y*2-1],a[y*2]end
local n=G>18 and 2 or G>12 and 3 or 4
for y=1,bp and G-1 or G do
local dc,dd=cJ(y-1);local ce,cf=cJ(y);local ci,cj=cJ(y+1);local ev,ew=cJ(y+2)for s=0,n-1 do
local d=s/n;local fn,fo=d*d,d*d*d
E[#E+1]=0.5*(2*ce+(ci-dc)*d+(2*dc-5*ce+4*ci-ev)*fn+(3*ce-dc-3*ci+ev)*fo)E[#E+1]=0.5*(2*cf+(cj-dd)*d+(2*dd-5*cf+4*cj-ew)*fn+(3*cf-dd-3*cj+ew)*fo)end
end
if bp then E[#E+1],E[#E+2]=a[G*2-1],a[G*2]else E[#E+1],E[#E+2]=E[1],E[2]end
return E
end
local function e4(d)if#d>=4 then aG[#aG+1]=d end end
local function aa(s,ai)for n=0,ai or 1 do
local d={}for y=1,N(#s,120),2 do d[y]=z(s[y]*aB)+(n==1 and 1 or n==3 and-1 or 0);d[y+1]=z(s[y+1]*aB)+(n==2 and 1 or 0)end
e4(d)end
end
local function as(ab,ai)for J,a in ipairs(ab)do aa(a,ai)end end
local function bA(s,cm,cP,b8)local cM,cZ=bk(b8 or 0),br(b8 or 0)local a,bg,bT={},1e9,-1e9
for y=1,#s,2 do local k,B=s[y]*aB,s[y+1]*aB;a[y],a[y+1]=k*cM+B*cZ,B*cM-k*cZ;bg,bT=N(bg,a[y+1]),o(bT,a[y+1])end
local bp={}local function E(i)if#i.p>(ak and 2 or 4)or#i.p==4 and math.abs(i.p[3]-i.p[1])>2 then e4(i.p)end end
local function aC(i,k,B)if b8 then k,B=z(k*cM-B*cZ),z(k*cZ+B*cM)end;i.p[#i.p+1]=k;i.p[#i.p+1]=B end
for B=P(bg),P(bT),cm do
local A,aU=B+0.5,{}for y=1,#a-3,2 do local K,H=a[y+1],a[y+3];if(K<=A)~=(H<=A)then aU[#aU+1]=a[y]+(A-K)/(H-K)*(a[y+2]-a[y])end end
table.sort(aU)local cz={}for y=1,#aU-1,2 do
local F,K=z(aU[y]),z(aU[y+1])-1
if cP then
local x={}for J,i in ipairs(cP)do for T=1,#i-3,2 do local _,G=i[T+1]*aB,i[T+3]*aB;if(_<=A)~=(G<=A)then x[#x+1]=z((i[T]+(A/aB-i[T+1])/(i[T+3]-i[T+1])*(i[T+2]-i[T]))*aB)end end end
table.sort(x)for J,k in ipairs(x)do if k>F and k<K then cz[#cz+1]={F,k-1};F=k+1 end end
end
if K>=F then cz[#cz+1]={F,K}end
end
local aO={}for J,M in ipairs(cz)do
local i
for n,ae in ipairs(bp)do if ae.a<=M[2]and ae.b>=M[1]then i=table.remove(bp,n);break end end
if i and#i.p>108 then local G=#i.p;local d={p={i.p[G-1],i.p[G]},a=i.a,b=i.b,x=i.x};E(i);i=d end
if not i then i={p={},x=M[1]};aC(i,M[1],B)else
local d=L(i.x,o(i.a,M[1]),N(i.b,M[2]))if cm==1 then if d~=i.x then aC(i,d,B-1)end;aC(i,d,B);i.x=d end
end
local T,f=M[1],M[2];if(i.x-T)>(f-i.x)then T,f=f,T end
if cm>1 or T~=i.x then aC(i,T,B)end;aC(i,f,B)i.a,i.b,i.x=M[1],M[2],f;aO[#aO+1]=i
end
for J,ae in ipairs(bp)do E(ae)end
bp=aO
end
for J,ae in ipairs(bp)do E(ae)end
end
local function aj(s,cP)bA(s,1,cP)end
local function b_(s,b8,cm)if ak then bA(s,cm or 3,nil,b8 or 0.8)end end
local function aQ(s,gW)local bg,bT=1e9,-1e9
for y=2,#s,2 do bg,bT=N(bg,s[y]),o(bT,s[y])end
bg=o(bg,gW or bg)for B=P(bg*aB),P(bT*aB),3 do
local A,aU=(B+1.5)/aB,{}for y=1,#s-3,2 do local F,K,i,H=s[y],s[y+1],s[y+2],s[y+3];if(K<=A)~=(H<=A)then aU[#aU+1]=F+(A-K)/(H-K)*(i-F)end end
table.sort(aU)for y=1,#aU-1,2 do local F,K=z(aU[y]*aB),z(aU[y+1]*aB);if K>F then aG[#aG+1]={F,B,K-F,w=3}end end
end
end
local function at(k,B,W,x)aG[#aG+1]={z(k*aB),z(B*aB),o(1,z(W*aB)),w=o(1,z(x*aB))}end
local function hm(x)local E,G={},#x;for y=1,G,2 do E[#E+1]=50+x[y];E[#E+1]=x[y+1]end;for y=G-1,1,-2 do if x[y]>0 then E[#E+1]=50-x[y];E[#E+1]=x[y+1]end end;return E end
local function eG(a)local ae={};for y=1,#a,2 do ae[y],ae[y+1]=100-a[y],a[y+1]end;return ae end
local function aW(k,B,t,G,hR)local a={};G=G or 12;for n=0,G do local F=n/G*6.2832;a[#a+1]=k+bk(F)*t;a[#a+1]=B+br(F)*(hR or t)end;return a end
local function bv(k,B,t)aj(aW(k,B,t,8))end
local fQ={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cI={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local ea={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cI,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cI,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cI,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cI,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function ac.parse(M)local d={}for G in tostring(M or''):gmatch('%d+')do d[#d+1]=tonumber(G)end
for n,a in ipairs(ac.PARTS)do d[n]=o(1,N(a[2],d[n]or 1))end
return d
end
local d8={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local c8={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function ac.random(hU,M,aJ)local function t(n,G)return M and aP(M,990+n,G)or b.rollHero(G)end
local f=hU==2
local function aS(n,d)return d[t(n,#d)]end
local ao=f and aS(1,{6,7,8,9,10,14,15,16,7,14})or aS(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local ga=d8[aJ]and t(13,4)>1 and d8[aJ]or f and aS(10,{1,4,3,6,4})or aS(10,{1,2,3,5,6,2})local h9=c8[aJ]and t(14,5)<=(aJ==24 and 4 or 2)and not(f and c8[aJ]==4)and c8[aJ]or t(11,3)==1 and(f and aS(12,{2,9,6,3,9})or aS(12,{2,3,4,5,2,12}))or 1
return table.concat({f and aS(2,{1,2,4,5,7,8})or t(2,8),ao,t(3,3),f and aS(4,{1,2,4,4,6,5})or aS(4,{1,2,3,5,6,1}),f and aS(5,{2,5,1,4,2})or t(5,6),f and aS(6,{1,2,5,1,4})or t(6,6),f and aS(7,{1,2,3,3,4,6})or aS(7,{1,2,4,5,1,6}),f and 1 or t(8,2)==1 and 1 or t(9,9),ga,h9,t(15,7),t(16,2)==1 and 1 or t(17,6)},'.')
end
local function cU(M)local G=7;for y=1,#(M or'')do G=(G*31+M:byte(y))%99991 end;return G end
function ac.of(a)if not a.look then a.look=ac.random(a.sex,cU(a.name))end
local d=a.traits
if d and(d.eye or d.blind)then local s=ac.parse(a.look);s[10]=d.blind and 13 or 8;return table.concat(s,'.')end
return a.look
end
local d9={}for G in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do d9[G]=true end
function ac.full(aw,g)
if aw:find(' ')then return aw end
local cE=b.Family
if cE and cE.p and cE.p.n:match('^%S+')==aw then return cE.p.n end
if b.Social and g then for J,s in ipairs(b.Social.townPeople(g))do if s.name:match('^%S+')==aw then return s.name,s end end end
for J,i in ipairs(b.Know.contacts)do if i.name:match('^%S+')==aw then return i.name,i end end
return aw
end
function ac.who(k,B,bQ,ae,bn)local aw,s=ac.full(ae.name,ae.cid)local bw,aJ,ag=ae.fem,ae.craftId or s and s.craftId,ae.age or s and s.age
if bw==nil then bw=d9[aw:match('^%S+')or'']or false end
local cY=ae.role or s and s.role
if not aJ and cY then for n=1,b.Hero.craftCount()do if cY:find(b.Hero.craftName(n),1,true)then aJ=n;break end end end
local x=cU(aw)ac.draw(k,B,bQ,ae.look or ac.random(bw and 2 or 1,x,aJ),ag or 24+x%38,bn)end
function ac.kid(n)if not n.look then
local x,F=cU(n.n)+(n.b or 0),ac.parse(ac.of(b.person))local s=b.Family and b.Family.p
local K=s and ac.parse(ac.random(s.f and 2 or 1,cU(s.n)))or ac.parse(ac.random(n.f and 2 or 1,x+5))
local i=ac.parse(ac.random(n.f and 2 or 1,x))for J,r in ipairs({1,3,4,5,6,7,11})do i[r]=aP(x,60+r,2)==1 and F[r]or K[r]end
i[8],i[10]=1,1
n.look=table.concat(i,'.')end
return n.look
end
local fP={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function f4(f,ag,bn)local ai=ak and 1 or 0
local fg=(ag>=58 and f[3]==1)and 3 or ag>=66 and 3 or f[3]local bN=fP[f[11]]if ag<15 then bN={12.6,55,1,1};f[8],f[9],f[10],f[1]=1,f[9]%2==1 and 3 or 1,1,f[1]%2==1 and 2 or 3;if f[4]==3 then f[4]=2 end;if f[5]==3 then f[5]=5 end end
local aH,Q,hy,C=bN[1],bN[2],64+bN[3],75+bN[4]local an=fQ[f[1]]local W=an[7]local az,K=f[10],f[8]local ao=ea[f[2]]or nil
if ao and ao[2]and(az==4 or az==5 or az==10 or az==11)and not ao[1]and not ao.two then ao=ea[2]end
local function aZ(a,h5,b8)
local ar={}for n,s in ipairs(h5 or{})do ar[n]=I(s,true)end
if fg==1 then aj(a,ak and ar or nil)else aQ(a);if fg==2 then if ak then bA(a,2,ar,1.2)else bA(a,2,nil,1.2)end else for J,s in ipairs(ar)do aa(s,0)end end;aa(a,ai)end
end
if ao and ao[1]then aZ(I(ao[1]),ao[4])end
local cc=ao and ao[1]if cc then aQ({38,74,62,74,63,100,37,100,38,74})end
as({I({39,78,38.5,90,34,96},true),I({61,78,61.5,90,66,96},true)},ai)bA({40,80,60,80,61,92,54,94,40,87,40,80},ak and 2 or 3)local i=f[9]local eg=I({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local bd={table.unpack(eg)};bd[#bd+1],bd[#bd+2]=0,113
if cc or i~=2 and i~=6 and i~=7 then aQ(bd,not cc and 96)end
local dV={48,100,52,100,54,113,46,113,48,100}if i==1 then as({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ai);bv(52.5,107,1);b_({70,96,95,102,100,113,76,113,70,96})
elseif i==2 then aj(bd);aQ({37,91,50,114,63,91,50,98,37,91});as({{37,91,43,103,50,99,57,103,63,91}},0);aj(dV);at(24,103,8,1);at(30,96,1,9);at(69,96,1,9)elseif i==3 then as({I({36,91,42,98,50,100,58,98,64,91},true),I({33,94,40,102,50,104,60,102,67,94},true)},ai);for n=0,5 do local k=8+n*14;aa({k,111,k+4,105,k+8,111,k+12,105},0)end
elseif i==4 then bA(bd,3,{I({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aQ(I({36,90,42,104,50,108,58,104,64,90,50,98}));aa(I({35,92,41,105,50,109,59,105,65,92},true),ai);for n=0,6 do local F=0.5+n*0.357;bv(50+bk(F)*12,91+br(F)*9,1.3)end
elseif i==5 then bA(bd,2,nil,0.5);aQ({37,91,50,114,63,91,50,98,37,91});as({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ai)elseif i==6 then aj(bd);aj({37,84,63,84,65,97,35,97,37,84});at(38,90,24,1);at(38,94,24,1)
elseif i==7 then aj(bd);aQ({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for n=0,2 do at(49,103+n*4,2.4,2.4)end;for J,s in ipairs({8,78})do at(s,100,14,1);at(s,103,14,1)end;at(34,97,1,8);at(65,97,1,8)elseif i==8 then as({{37,92,43,102,50,99,57,102,63,92}},ai);aj({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});at(33,101,3,3);at(64,101,3,3);at(43,109,14,1)
else as({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ai);b_({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);aa(I({33,94,34,106,42,110,44,107},true),2);aa(I({67,94,68,103,66,108},true),2);bv(66,109,2.4)end
aa(eg,ai)for J,s in ipairs({-1,1})do local T=I({50+s*(W-2),46,50+s*(W+3),43,50+s*(W+5.5),48,50+s*(W+3.5),56,50+s*(W-1),61});if cc then aQ(T)end;aa(T,ai);if ak then aa(I({50+s*(W+3),47,50+s*(W+0.5),51,50+s*(W+2.5),55},true),0)end end
local fh=I(hm(an));aQ(fh,not cc and 74)local hV={50+an[5]+0.5,an[6],50+an[7],an[8],50+an[9],an[10],50+an[11],an[12],50+an[13],an[14],50+an[13]-4,an[14]-2,50+an[11]-6,an[12]-3,50+an[9]-9,an[10],50+an[7]-5,an[8]+3,50+an[5]-3,an[6]+2}
b_(I(hV),0.85);aa(fh,ai)local T=f[4]for J,s in ipairs({-1,1})do
local k=50+s*aH
local function a2(...)local d={...};for y=1,#d,2 do d[y]=k+s*d[y];d[y+1]=Q+d[y+1]end;return d end
local x=T==2 and 4.2 or T==3 and 2 or T==5 and 2.6 or 3.3
local b9=T==6 and I(a2(-6.5,1.5,-2,-2.6,3,-x-0.4,7.5,-2.2),true)or T==5 and I(a2(-6.5,-0.6,-2,-x,3,-x+0.4,7,1.4),true)or I(a2(-6.5,0.8,-2.5,-x+0.3,2.5,-x,7,-0.2),true)
local hh=I(a2(-6.5,0.8,-2,x*0.75,3,x*0.7,7,T==6 and-2 or T==5 and 1.4 or-0.2),true)local eQ=T==2 and 2.7 or 2.4
aj(aW(k,Q-(T==3 and 0.2 or 0.5),eQ,10,N(eQ,x-0.4)))if ak then at(k-1.3,Q-1.9,1.1,1.1)end
aa(b9,ak and 2 or ac.coarse and 0 or 1);if not ac.coarse then aa(hh,0)end
if ak and T~=3 then aa(I(a2(-5,-x-1.2,1,-x-2.6,7,-x+0.2),true),0)end
if T==4 then as({a2(6.5,-0.4,10,-3),a2(4.5,-2.4,7.5,-5.6),a2(2,-3.2,3.6,-6.4)},0)end
if T==5 or ag>=50 then aa(I(a2(-5,x+1.8,1,x+3.6,6,x+1.4),true),0)end
if ak then b_(a2(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),s>0 and 0.9 or 2.2,2)end
local t=f[5]local d=t==3 and 3.6 or t==5 and 1 or t==6 and 3 or 2.2
local F,_,a1=-9.5,-10.5,-7.5
if t==2 then F,_,a1=-8.5,-12.5,-8 elseif t==4 then F,_,a1=-11.5,-10.5,-6 elseif t==6 then F,_,a1=-7,-10,-10.5 elseif t==1 then F,_,a1=-9.5,-10,-9 end
aj(I(a2(-8,F,0,_,8.5,a1,1,_+d,-7.5,F+d)))
end
local G=f[6]local bo=G==4 and 7 or G==5 and 5 or G==1 and 4.2 or 5.2
local af=hy+(G==2 and 2 or G==3 and 2.5 or G==1 and-1 or 0)local ce=G==3 and 4.5 or G==6 and 4.5 or 2.6
local hM=G==5 and I({52.5,af-8,53,af-5},true)or I({53.5,Q-2,50+ce-(G==2 and 0.6 or 0),(Q+af)/2-1,G==6 and 51 or 52.5,af-5,54,af-2},true)
aa(hM,G==3 and ai or 0)if G==5 then aa(aW(50,af-2.5,4,12,3.6),0)end
aa(I({50-bo,af-3,50-bo-0.6,af,50-bo+2,af+1.2,47.5,af+0.4,50,af+2,52.5,af+0.4,50+bo-2,af+1.2,50+bo+0.6,af,50+bo,af-3},true),0)aj(aW(50-bo*0.52,af+0.4,1.5,8,0.9));aj(aW(50+bo*0.52,af+0.4,1.5,8,0.9))
b_({53,Q+4,56,af-6,50+bo+2,af-2,53.5,af-3,53,Q+4},0.6,2)if ak then as({{49,af+4,48.6,C-4},{51,af+4,51.4,C-4}},0)end
local _=bn==1 and(f[7]==6 and 6 or 2)or bn==2 and 5 or f[7]local ab,t,a3=-1,-1,0
if _==2 or _==6 then ab,t,a3=-2.6,-2.6,1.2 elseif _==4 then ab,t=0.6,-3 elseif _==5 then ab,t,a3=2,2,-0.6 end
if _==6 then
local ae=I({39,C+ab,50,C-0.5,61,C+t,57,C+5,50,C+7,43,C+5});aj(ae);at(42.5,C+0.6,15,2)else
local d0=_==3 and 3.6 or 2
aj(I({40,C+ab,46,C-d0,50,C-d0+1,54,C-d0,60,C+t,55,C+a3+0.7,50,C+a3+1,45,C+a3+0.7}))
aa(I({39,C+ab,45,C+a3+0.6,50,C+a3+0.8,55,C+a3+0.6,61,C+t},true),ai)aa(I({43.5,C+a3+(_==3 and 4 or 3),50,C+a3+(_==3 and 6 or 4.6),56.5,C+a3+(_==3 and 4 or 3)},true),0)end
if ak and K~=4 and K~=5 and K~=8 then b_({45,C+7,55,C+7,53,C+9.5,47,C+9.5,45,C+7},0,2)end
if _==2 and ak then as({I({37,C-5,35,C-2,36,C+1},true),I({63,C-5,65,C-2,64,C+1},true)},0)end
local av=an[16]-89
if K==5 or K==8 then
local H=K==8 and 14 or 0
local a=I({50-W+0.5,50,50-W,66,34,84+av+H*0.5,42,94+av+H,50,97+av+H,58,94+av+H,66,84+av+H*0.5,50+W,66,50+W-0.5,50,50+W-5,62,61,C-6,50,C-5,39,C-6,50-W+5,62})
aZ(a,{{30,70,37,84+av,43,93+av+H},{42,84,46,92+av+H},{57,84,54,93+av+H},{70,70,63,84+av,58,92+av+H}})local ae=aW(50,C+1.5,9.5,12,4.6);aQ(ae);aj(I({42,C+ab*0.4,50,C-1,58,C+t*0.4,50,C+1.6}));aa(I({44,C+3.4,50,C+4.8,56,C+3.4},true),0)
elseif K==4 then aZ(I({43,C+7,50,C+5.5,57,C+7,56,93+av,50,99+av,44,93+av}),{{47,C+8,48,96+av},{53,C+8,52,96+av}})elseif K==6 then for n=0,33 do local F=0.2+n*0.083;local s=W-4-n%3*3;local k,B=50+bk(F)*s,66+br(F)*(20+av-n%2*5);if B>C+3 or k<38 or k>62 then aa({k,B,k+0.4,B+1.6},0)end end
elseif K==7 or K==9 then for J,s in ipairs({false,true})do local a={50-W-0.5,42,50-W+4,42,50-W+6,64,50-W+8,72,50-W+2,70,50-W-0.5,42};aZ(s and eG(a)or a)end end
if K==2 or K==5 or K==8 then aZ(I({50,C-6.5,57,C-6,64,C-0.5,56,C-1.5,50,C-2.4,44,C-1.5,36,C-0.5,43,C-6}),{{43,C-2,47,C-5},{57,C-2,53,C-5}})
elseif K==3 or K==9 then aZ(I({50,C-6,57,C-5.6,65,C-7,70,C-10,69,C-4,60,C-0.6,50,C-2.2,40,C-0.6,31,C-4,30,C-10,35,C-7,43,C-5.6}))end
if ag>=40 then as({I({42.5,af,37.5,C-4,37,C+1},true),I({57.5,af,62.5,C-4,63,C+1},true)},0)end
if ag>=52 then as({I({37,33,50,31.5,63,33},true),I({40,29,50,27.5,60,29},true)},0)end
if ag>=60 then for J,s in ipairs({-1,1})do local k=50+s*(aH+8);as({{k,Q-1,k+s*4,Q-4},{k,Q+1,k+s*4.5,Q+1},{k,Q+3,k+s*4,Q+5.5}},0)end;as({I({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local n=f[12]if n==2 then for s=0,10 do local k=s%2==0 and 34+s*1.1 or 56+s*1.1;bv(k,af-5+s*7%5,0.45)end
elseif n==3 then bv(62,C-3,1.3)elseif n==4 then as({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif n==5 then as({I({50,84+av,49.4,86+av,50,88+av},true),I({35,71,33.6,74,35,77},true),I({65,71,66.4,74,65,77},true)},0)
elseif n==6 then aa({47.5,Q-9,48.6,Q-5},0);aa({52.5,Q-9,51.4,Q-5},0)end
if ao and ao[2]then
if ao[2]=='curls'then
local a={}for s=0,14 do local F=3.35+s*0.253;local H=s%2==0 and 38 or 32;a[#a+1]=50+bk(F)*H;a[#a+1]=42+br(F)*(H+2)end
for s=7,0,-1 do local F=3.4+s*0.5;a[#a+1]=50+bk(F)*25;a[#a+1]=43+br(F)*(s%2==0 and 17 or 22)end
local ar={};for s=0,6 do local F=3.6+s*0.4;local k,B=50+bk(F)*30,41+br(F)*29;ar[#ar+1]={k-3,B+2,k-1,B-2,k+3,B-1,k+2,B+3}end
aZ(I(a),ar)else
local a=I(ao[2]);aZ(a,ao[3]);if ao.two then aZ(eG(a))end
end
if ao.bun then aZ(aW(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ao.crown then for s=0,8 do local F=3.5+s*0.348;aZ(aW(50+bk(F)*31,36+br(F)*31,5.6,10,4.4))end end
if ao.braid then for s=0,4 do aZ(aW(81-s*0.6,62+s*9,6.4-s*0.5,10,5.4),{{78-s,60+s*9,83-s,65+s*9}})end;aj({76,102,84,102,84,105,76,105,76,102})end
end
if az==2 then for J,s in ipairs({-1,1})do aa(aW(50+s*aH,Q,8.6,18),ai);aa({50+s*(aH+8.6),Q-1,50+s*W,Q-3},ai)end;aa(I({50-aH+8.4,Q-1,50,Q-3,50+aH-8.4,Q-1},true),ai)elseif az==3 then for J,s in ipairs({-1,1})do local k=50+s*aH;aa({k-9,Q-6,k+9,Q-6,k+7.5,Q+6,k-7.5,Q+6,k-9,Q-6},3);aj({k-9.5,Q-7,k+9.5,Q-7,k+9,Q-4.5,k-9,Q-4.5,k-9.5,Q-7});aa({50+s*(aH+9),Q-5,50+s*W,Q-4},2)end;aa({47,Q-3.5,53,Q-3.5},2)
elseif az==4 then local a=I({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aQ(a);bA(a,2,{I({24,24,34,10,52,6},true),I({60,23,68,12,76,12},true)},0.9);aa(a,ai);aj(I({19,31,50,24,81,31,76,37,50,32,24,37}))elseif az==5 then aj({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{I({32,12,36,3,44,1},true)});aj(I({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));at(25,17,50,1);at(25,20.5,50,1)
elseif az==6 then
local a=I({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aQ(a);aa(a,ai);as({I({26,30,38,16,58,10},true),I({18,60,20,78,34,92},true),I({82,60,80,78,66,92},true),I({46,94,40,104,36,108},true),I({54,94,60,104,66,108},true)},0)
for s=0,10 do local F=3+s*0.33;bv(50+bk(F)*34,46+br(F)*36,1.6)end
elseif az==7 then as({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif az==8 then aj(aW(50-aH,Q,8.6,14,7.6));as({{50-aH-7,Q-4,50-W,Q-12},{50-aH+6,Q-5,50+W-2,25}},2)
elseif az==9 then for J,s in ipairs({-1,1})do local k=50+s*(W+3.5);aa({k,58,k,61},0);bv(k,64,2.6);if ak then at(k-1.2,62.6,1,1)end end
elseif az==10 then local a=I({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aQ(a);aa(a,ai);as({I({36,18,34,4,30,-2},true),I({50,16,50,2},true),I({64,18,66,4,70,-2},true)},0);aa(I({23,20,50,16,77,20},true),ai)
elseif az==11 then aj(I({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aQ(a);aa(a,ai);bv(50,10,3);at(48.5,4,3,10);at(46,7.5,8,2.4);aj(I({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif az==13 then for J,s in ipairs({-1,1})do aj(aW(50+s*aH,Q,9,14,7.4))end;as({{50-aH,Q-3,50+aH,Q-3},{50-aH-8,Q-2,50-W,Q-4},{50+aH+8,Q-2,50+W,Q-4}},1)elseif az==12 then aj(I({58,C+1,70,C+6,72,C+3,82,C+3,81,C+14,73,C+14,71,C+9,58,C+3.5}));at(74,C+3.4,6,1);as({I({77,C,80,C-6,76,C-12,80,C-18},true)},0)end
end
local cN,cu={},{}function ac.draw(k,B,bQ,eU,ag,bn)b.pause(3)ag=ag or 30
local ee=ag<15 and 10 or ag>=66 and 66 or ag>=60 and 60 or ag>=58 and 58 or ag>=52 and 52 or ag>=50 and 50 or ag>=40 and 40 or 30
local b0=bQ..':'..tostring(eU)..':'..ee..':'..(bn or 0)
local ab=cN[b0]if not ab then
aB,aG,ak=bQ,{},bQ>=0.7 and not ac.coarse
f4(ac.parse(eU),ee,bn)b.pause(3)ab={}for n,a in ipairs(aG)do
if n%60==0 then b.pause(1)end
local K={a.w or 0}for y=1,#a do K[y+1]=L(a[y]+40,0,255)end
ab[n]=string.char(table.unpack(K))
end
aG=nil
cN[b0]=ab;cu[#cu+1]=b0
if#cu>8 then cN[table.remove(cu,1)]=nil end
end
k,B=z(k),z(B)for J,a in ipairs(ab)do
local W=a:byte(1)if W>0 then local F,K,i=a:byte(2,4);b.cut(k+F-40,B+K-40,i-40,W)else
local d,ae={a:byte(2,-1)},B+b.oy-40
for y=1,#d,2 do d[y],d[y+1]=d[y]+k-40,d[y+1]+ae end
b.g:polyline(d)end
end
end
function ac.forget()cN,cu={},{}end
function l.portrait(k,B,a,bQ,bn)ac.draw(k,B,bQ,ac.of(a),a.birthY and l.age(a)or a.age,bn)end
local function gL(...)return(e.F[3012]or e.cold(3012,function()return ac,l,c,b,P end))(...)end
e.reg('face',{screens={face=gL}})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,au,ax=b.L,b.esc,b.unesc
local m,Y,D,l,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local a5={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local eb={1,2,1,2,1,2,2,3,2,3,1,2,2,3,1,3,1}local function fj(d,R)if not d or R>#eb then return true end
if d.class==1 and not b.Civic.has(d,19)then return R==1 end
return(d.class or 1)>=(eb[R]or 1)end
local fM={[1]={'УoP@eCZA�@U�'},[2]={'�&N ~� DUIX�&'},[3]={'�UB�]f-4�DJ�'},
[4]={'��    : +6 '},[5]={'Р �   +1  '},[6]={'М �  +1  '},[7]={'��P*�F@�IAX~'},
[8]={'���NP~�C�'},[9]={'РtuW�hoP@e'},[10]={'З�]P��&� JT'},[15]={'ХHYf �'},
[16]={'ГYfOVj�� Oф'},[17]={'ЗhC�DN�'},}local h={bag={},lease=nil,ownedHome={},warnExitDest=nil,}h.sold=fj
h.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}
h.on,h.off={},{}function h.tidy(...)return(e.F[3013]or e.cold(3013,function()return h end))(...)end
function h.worn(R)local M=h.SLOT[R];return M~=nil and h.on[M]==R and(h.bag[R]or 0)>0 end
function h.canWear(R)h.tidy();local M=h.SLOT[R];return M~=nil and not h.on[M]and(h.bag[R]or 0)==0 end
local function ej(R,s)return s-(h.worn(R)and 1 or 0)end
function h.dress(...)return(e.F[3014]or e.cold(3014,function()return e,l,h,c,b end))(...)end
function h.catalog()return a5 end
function h.def(R)return a5[R]end
function h.note(R)local G=fM[R];return G and c(G[1],G[2])or''end
function h.shiftRelief(r)return r and(r.load or 1)>=2 and h.hasItem(3)and 4 or 0 end
function h.bagWeight()local W=0
h.tidy()for R,bO in pairs(h.bag)do
local H=a5[R]if H and not H[9]and R~=1 and R~=2 and R~=7 then W=W+H[4]*ej(R,bO)end
end
return W
end
function h.bagVolume()local A=0
h.tidy()for R,bO in pairs(h.bag)do
local H=a5[R]if H and not H[9]and R~=1 and R~=2 and R~=7 then A=A+H[5]*ej(R,bO)end
end
return A
end
function h.hasItem(R)local a=b.person
if R==1 then return(a and a.rations or 0)>0 end
if R==2 then return(a and a.meds or 0)>0 end
if R==7 then return a and a.tent==true end
return(h.bag[R]or 0)>0
end
function h.initTownState(g)local d=m.Cities()[g]local ar={cid=g,dirty=false,stock={},locker={},cash=d and(80+d.class*90)or 100}for J,H in ipairs(a5)do
if b.year>=H[7]then
local fY=(d and d.ghost)and 0 or(d and d.class==1 and H[8]>4 and H[8]~=7)and 0 or(3+(g+H[1])%6)
ar.stock[H[1]]=fY
end
end
return ar
end
function h.packTownState(ar)local dN,dO={},{}for n,A in pairs(ar.stock or{})do dN[#dN+1]=n..':'..A end
for n,A in pairs(ar.locker or{})do if A>0 then dO[#dO+1]=n..':'..A end end
return(ar.cash or 100)..'|'..table.concat(dN,',')..'|'..table.concat(dO,',')
end
function h.unpackTownState(...)return(e.F[3015]or e.cold(3015,function()return h end))(...)end
function h.localPrice(d,co)local by=1.0
if d and d.now>0 then
for J,dv in ipairs(d.items)do
if(dv==9 and co[8]==3)or(dv==10 and co[1]==2)or(dv==26 and co[1]==5)then
by=0.8
end
end
end
if b.Events and b.Events.priceMult then by=by*b.Events.priceMult(d,co[1])end
return o(1,z(co[6]*by))end
function h.buy(...)return(e.F[3016]or e.cold(3016,function()return e,l,a5,h,D,c,aV,b,m,o,fj end))(...)end
function h.sell(...)return(e.F[3017]or e.cold(3017,function()return e,a5,h,c,aV,b,m,P,o end))(...)end
function h.weeklyRoomRent(d)local eW=Y.monthlyRoomRent(d)if not eW then return nil end
return o(4,z(eW*7/30))end
function h.startLease(...)return(e.F[3018]or e.cold(3018,function()return e,h,D,c,b,m,o,z end))(...)end
function h.accrueRentNight()local ad=h.lease
if not ad then return 0 end
local bS=ad.weekly or o(4,z((ad.monthly or 28)/4))ad.weekly=bS
ad.unpaidExact=(ad.unpaidExact or 0.0)+(bS/7.0)
ad.nightsLived=(ad.nightsLived or 0)+1
if ad.nightsLived%7==0 then
return h.settleAccruedRent()end
return 0
end
function h.settleAccruedRent(...)return(e.F[3019]or e.cold(3019,function()return h,b,o,N,z end))(...)end
function h.terminateLease()local ad=h.lease;local a=b.person
if not ad or not a then return 0 end
local eE=math.ceil((ad.unpaidExact or 0)-1e-6)local b1=(ad.deposit or 0)-eE
if b1>=0 then
a.cash=a.cash+b1
else
local dK=-b1
local al=N(a.cash,dK)
a.cash=a.cash-al
if dK>al then a.rentDebt=(a.rentDebt or 0)+(dK-al)end
end
h.lease=nil
h.syncHousing()b.dirty=true
return eE
end
function h.onHexEnter(hv)local hu=m.S(hv)if h.lease and hu~=h.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local f2=h.terminateLease()if aV then
aV.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..c('�� �e�fUBs�FO� $')..f2)end
end
h.syncHousing()end
function h.syncHousing()
local a=b.person
if not a then return end
local g=m.S(b.hero)local cv=g and h.ownedHome[g]if b.Trip and b.Trip.hotel(g)then a.housing,a.homeCid='hotel',0
elseif h.lease and h.lease.cid==g then a.housing,a.homeCid='rent',g
elseif cv and not cv.tenant then a.housing,a.homeCid='own',g
elseif g and g==a.home and not a.noKin then a.housing,a.homeCid='relatives',g
else a.housing,a.homeCid='none',0 end
end
function h.homePrice(d)local bS=h.weeklyRoomRent(d)if not bS then return nil end
local aY=Y.econState(d)return z(bS*144*(aY.id=='boom'and 1.2 or aY.id=='decline'and 0.7 or 1))
end
function h.buyHome(...)return(e.F[3020]or e.cold(3020,function()return e,Y,h,c,b,m,o,z end))(...)end
function h.homeValue(g,x)x=x or h.ownedHome[g]local d=m.Cities()[g]
return x and P((h.homePrice(d)or 200)*(x.f or 1)*(0.3+0.05*x.cond))or 0
end
function h.repairCost(g,x)x=x or h.ownedHome[g];return o(4,P((h.homePrice(m.Cities()[g])or 300)*0.025*(x and x.f or 1)))end
h.flats={}function h.props(g)
local E={}if h.ownedHome[g]then E[1]=h.ownedHome[g]end
for J,x in ipairs(h.flats)do if x.cid==g then E[#E+1]=x end end
return E
end
function h.allProps()local E={}for g,x in pairs(h.ownedHome)do E[#E+1]={g,x}end
for J,x in ipairs(h.flats)do E[#E+1]={x.cid,x}end
return E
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
function h.rentIncome(x,d,cW)cW=cW or x.mode
if cW=='rooms'or cW=='beds'then return b.Home.roomIncome(x,d)end
local b9=x.up or{}local n=(x.f or 1)*(0.5+0.06*x.cond)*(1+(b9.furn and 0.2 or 0)+(b9.pipes and 0.12 or 0)+(b9.power and 0.08 or 0)+(b9.stove and 0.05 or 0))
return o(1,P((h.weeklyRoomRent(d)or 6)*n+0.5))end
function h.week(a,j)for J,T in ipairs(h.allProps())do
local g,x=T[1],T[2]local d=m.Cities()[g]a.cash=o(0,a.cash-o(1,z(x.upkeep/4)))if x.tenant and d and not d.ghost and x.cond>=3 then
local eP=h.rentIncome(x,d)a.cash=a.cash+eP
if j then j.earned=j.earned+eP end
end
x.wear=(x.wear or 0)+(not x.tenant and 1 or(x.mode=='beds'or x.mode=='rooms')and(b.Home.count(x,'dorm')>0 and 4 or 3)or 2)if x.wear>=14 then
x.wear=0;x.cond=o(1,x.cond-1)
if x.cond==4 then b.log(c('�'),c('ЖZ�*HM tuf')..(b.Market and b.Market.homeName(x)or c(''))..', '..m.title(d)..'.')end
if x.cond==2 and x.tenant then b.log(c('�'),c('ЖZ�WъJf�i��CS.'))end
end
end
local ad=h.lease
if ad and(a.rentDebt or 0)>0 then
if a.cash>0 then
local al=N(a.cash,a.rentDebt);a.cash=a.cash-al;a.rentDebt=a.rentDebt-al
end
if a.rentDebt>=2*(ad.weekly or 8)then
h.terminateLease()b.log(c('Ж�'),c('�dPSZABX.'))
if j then j.stopReason=c('�dPSZ:@X BZ���CR+S.')end
elseif j and a.rentDebt>0 then
j.stopReason=c('Хo�N@X BZ�f')..b.dollars(a.rentDebt)
end
end
end
local function h7(...)return(e.F[3021]or e.cold(3021,function()return e,l,a5,h,c,b end))(...)end
local function gF(...)return(e.F[3022]or e.cold(3022,function()return l,a5,h,c,aV,b,m,P,o end))(...)end
local function gB(...)return(e.F[3023]or e.cold(3023,function()return e,a5,h,c,aV,b,m,o,N,z,h7 end))(...)end
function h.pack()local K={}for n,A in pairs(h.bag)do if A>0 then K[#K+1]=n..':'..A end end
local ad=h.lease
local hj=ad and table.concat({ad.cid,ad.kind,ad.weekly or 8,ad.startDay,string.format('%.4f',ad.unpaidExact or 0),ad.deposit or 0},':')or''
local dI={}for g,x in pairs(h.ownedHome)do
dI[#dI+1]=table.concat({g,x.cond,x.upkeep,x.tenant and 1 or 0,x.rentRate},':')end
return table.concat(K,',')..'|'..hj..'|'..table.concat(dI,',')end
function h.unpack(V)h.bag,h.lease,h.ownedHome,h.flats={},nil,{},{}
h.on,h.off={},{}if not V or V==''then return end
local f3,dG,hD=V:match('^([^|]*)|([^|]*)|(.*)$')for aN in(f3 or''):gmatch('[^,]+')do local n,A=aN:match('^(%d+):(%d+)$');if n then h.bag[tonumber(n)]=tonumber(A)end end
if dG and dG~=''then
local g,dD,bS,dP,ig,gp=dG:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if g then
local fy=tonumber(bS)h.lease={cid=tonumber(g),kind=dD,weekly=fy,monthly=fy*4,startDay=tonumber(dP),unpaidExact=tonumber(ig),deposit=tonumber(gp)}
end
end
for aN in(hD or''):gmatch('[^,]+')do
local g,dj,ih,h8,hO=aN:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if g then h.ownedHome[tonumber(g)]={cond=tonumber(dj),upkeep=tonumber(ih),tenant=h8=='1',rentRate=tonumber(hO)}end
end
end
b.Items=h
e.reg('items_housing',{bagWeight=h.bagWeight,bagVolume=h.bagVolume,weeklyRoomRent=h.weeklyRoomRent,initTownState=h.initTownState,packTownState=h.packTownState,unpackTownState=h.unpackTownState,accrueRentNight=h.accrueRentNight,
settleAccruedRent=h.settleAccruedRent,terminateLease=h.terminateLease,onHexEnter=h.onHexEnter,pack=h.pack,unpack=h.unpack,week_end=h.week,extra=function()local fw={}for g,x in pairs(h.ownedHome)do fw[g]=x.wear or 0 end
return{on=h.on,off=next(h.off)and(function()local ae={};for R in pairs(h.off)do ae[#ae+1]=R end;return ae end)()or nil,fl=h.flats,wear=fw,nights=h.lease and h.lease.nightsLived or nil}end,setExtra=function(k)h.flats=k.fl or{}h.on,h.off=k.on or{},{};for J,R in ipairs(k.off or{})do h.off[R]=1 end
for g,W in pairs(k.wear or{})do if h.ownedHome[g]then h.ownedHome[g].wear=W end end
if h.lease then h.lease.nightsLived=k.nights or 0 end
end,deal_cards=function(am)if h.lease then
local d=m.Cities()[h.lease.cid]am[#am+1]={
c('А (')..(d and m.title(d)or'?')..'): $'..(h.lease.weekly or 8)..c('/+�RpUE$')..z(h.lease.unpaidExact),b.go('housing')}end
end,screens={shop=gF,housing=gB},})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=b.L
local m,l,aV=b.World,b.Hero,b.Store
local w={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function w.shelterInfo(a)local g=m.S(b.hero)local h=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c('�'),e.cfg.sleepDorm
end
if h and h.syncHousing then h.syncHousing()end
if a.housing=='hotel'then return'home',c('Г�'),e.cfg.sleepHome end
if g and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and h and h.lease and h.lease.kind=='dorm'then
return'dorm',c('��'),e.cfg.sleepDorm
end
local a_=a.housing=='own'and c('� ')
or a.housing=='relatives'and c('У ')or c('�ъ�=�^Q')return'home',a_,e.cfg.sleepHome
elseif a.tent then
return'tent',c('�'),e.cfg.sleepTent
end
return'open',c('��F�AN'),e.cfg.sleepOpen
end
function w.shiftEnergyCost()local r=b.Jobs and b.Jobs.current
if not r then return 0 end
local bZ=(r.load==1 and 3 or r.load==2 and 5 or 7)+(w.tempo=='hard'and 2 or 0)return bZ*8+(l.trait(b.person,'lame')and r.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(r)or 0)
end
local function bI(a)local r=b.Jobs and b.Jobs.current
local g=r and r.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=g,startCraft=g and l.craftLevel(a,g)or 0,}end
function w.dayLimit()local bU=b.Jobs and b.Jobs.current
local cL=bU and b.weekday()<=5 and bU.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bU.leaveUntil or 0)
return cL and 15*60 or 23*60,cL
end
function w.minutesLeft()return w.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function w.spend(eV)if w.minutesLeft()<eV then
local J,cL=w.dayLimit()b.err=cL and c('��~ ��WU:Wy~]Ct�uZ�G�MC��U�P�.')
or c('�UIsuZ[ —rBQG�MC��U�P�.')return false
end
local _=(b.hour or 8)*60+(b.minute or 0)+eV
b.hour,b.minute=P(_/60),_%60
b.dirty=true
return true
end
local fF={[1]=26,[2]=31,[4]=42,[7]=56,[15]=60,[40]=64}
w.PLANS={1,2,4,7,15,40}function w.foodCost(ba)return ba*b.Civic.here()+(b.Events and b.Events.foodExtra()or 0)end
function w.dailyBurn(j)local dF=j and j.loadToday or 1
return(dF==3 and 34 or dF==2 and 31 or 28)+(dF>0 and w.tempo=='hard'and j and j.loadToday and 2 or 0)
end
local function gs(a,j)local f5=w.dailyBurn(j)j.loadToday=nil
local aM=0
local bE=b.Jobs and b.Jobs.current
local e2=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if e2 then aM=29
elseif m.S(b.hero)and a.cash>=2 then
local ba=w.foodPlan
local ia=(8-b.weekday())%7+1
if ba>2 then
local y=6;while w.PLANS[y]>2 and(w.PLANS[y]>ba or a.cash<w.foodCost(w.PLANS[y])*ia)do y=y-1 end
ba=w.PLANS[y]end
j.plan=ba
local cl=w.foodCost(ba)+(a.fc or 0)local aX=N(a.cash,P(cl));a.fc=N(1,cl-P(cl))
a.cash=a.cash-aX
j.foodSpent=j.foodSpent+aX
aM=fF[ba]or 31
if ba>=7 then local n=b.Feast and b.Feast.joy(ba)or 4;a.mood=L((a.mood or 60)+n,0,100);a.stress=o(0,(a.stress or 0)-P(n/2))end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aM=40
elseif bE and m.S(b.hero)and(bE.owed or 0)+2<=bE.weeklyPay*(bE.shiftsDone or 0)/5 then
bE.owed=(bE.owed or 0)+2;aM=31
j.note=c('�+�@X:P� r�.')elseif m.S(b.hero)and a.satiety<45 then
aM=26;a.mood=L((a.mood or 60)-4,0,100);a.stress=N(100,(a.stress or 0)+2)j.note=(m.city(b.hero)or{}).class==1 and c('�jZA�+:*HFVNq�� ~oWVN.')or c('ЕA��YjMS]hDXV:W �FQE�XM�.')
end
if not bE and not e2 and m.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
j.stopReason=c('�UA�p~FBOYRNG�Mf�М��F�РY�G�HDR�[P��FB��A�I�u=.')
end
a.satiety=L(a.satiety-f5+aM,0,100)if aM==0 and a.satiety<30 then
j.stopCode='hunger'j.stopReason=c('ЕDI�:RNRAU�FAzdV.')end
end
function w.passNight(j,cx)local a=b.person
if not a or not a.alive then return'dead'end
j=j or w.acc or bI(a)local h,u=b.Items,b.Jobs
e.emit('day_step',a,j)if a.cash<4 and b.Biz then for J,f in ipairs(b.Biz.firms)do if f.cash>=15 then f.cash=f.cash-10;a.cash=a.cash+10;break end end end
gs(a,j)if h and h.lease then
local hx=(h.lease.weekly or 8)/7.0
h.accrueRentNight()j.rentAccrued=j.rentAccrued+hx
end
local de=cx or(w.shelterInfo(a))local dY=de=='open'and m.city(b.hero)if dY and not dY.ghost and a.cash>=2 then
local eD=dY.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-eD;j.rentAccrued=j.rentAccrued+eD;de='dorm'j.note=j.note or c('��RG�&MCZ�f�М��F�ЖZ��.')end
local bf=a.health
l.sleepNight(a,de)if a.alive and a.health<35 and bf>a.health and not j.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
j.stopCode='ill';j.stopReason=c('ЗeC�p~f')..z(a.health)..c('G��POF+BA�.')
end
local dH,a_,af=b.future(1)local hA=b.year
b.day=dH;b.date(a_);b.year=af;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
j.daysLived=j.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then l.birthday(a)end
if b.year>hA then e.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if u and u.current then j.earned=j.earned+u.closePayWeek(j)end
e.emit('week_end',a,j)end
if not a.alive then w.die(j);return'dead'end
if j.stopReason then return'paused'end
return'ok'end
w.finishDayEvening=w.passNight
function w.die(j)j=j or{}j.stopReason=c('ЖIH yjJd.')w.remainingDays,w.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if e.screens.bio_end then b.screen='bio_end'end
end
function w.travel(a8,cx,j)local a=b.person
j=j or bI(a)a8=o(1,z(a8))local eX=cx=='ride'and 24 or 22
while(b.hour or 8)+a8>=eX do
a8=a8-(eX-(b.hour or 8))if w.passNight(j,cx)=='dead'then return false,j end
if cx=='ride'then a8=a8-8 end
if a8<=0 then a8=0;break end
end
b.hour=N(22,(b.hour or 8)+o(0,a8))return a.alive,j
end
function w.restDay()local a=b.person
local j=bI(a)a.stress=o(0,(a.stress or 0)-12)a.mood=L((a.mood or 50)+6,0,100)
local bU=b.Jobs and b.Jobs.current
if bU and b.weekday()<=5 then bU.lastShiftDay=b.elapsed end
return w.passNight(j)end
function w.stepOneDay(j)local a=b.person
if not a or not a.alive then return'dead'end
j=j or bI(a)e.emit('morning',a,j)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return w.passNight(j,'dorm')end
if(a.illness or 0)>=2 then
j.stopCode='ill'j.sickDays=(j.sickDays or 0)+1
local ar=w.passNight(j)if ar~='dead'and(a.illness or 0)>=2 then
j.stopReason=c('��SE��qMG�UPO ZATD�.')
return'paused'end
return ar
end
local cB=b.weekday()local u=b.Jobs
if u and u.current and cB<=5 and u.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local d=m.Cities()[u.current.cid]if d and#d.cells>2 and a.cash>=1 and m.S(b.hero)==u.current.cid then
a.cash=a.cash-1;j.transitSpent=j.transitSpent+1
end
j.loadToday=u.current.load
local fA,dR=u.workShift(w.tempo)j.daysWorked=j.daysWorked+(fA or 0)if(fA or 0)==0 then j.loadToday=nil end
if dR=='event'and u.pendingEvent then
return'event'elseif type(dR)=='string'then
j.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'j.stopReason=dR
a.stress=o(0,(a.stress or 0)-8)return w.passNight(j)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif cB>=6 then
a.stress=o(0,(a.stress or 0)-12)a.mood=L((a.mood or 50)+6,0,100)end
return w.passNight(j)end
local function bW(j,hZ)w.lastReport=j;w.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=e.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif hZ then b.screen='week_report'else
local function H(aO,bf)local k=z(aO-(bf or aO));return(k>=0 and'+'or'')..k end
b.err=j.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(' ')..H(a.cash,j.startCash)
..c('��~HDI')..H(a.energy,j.startEnergy)..c('�W�I')..H(a.satiety,j.startSatiety)..(j.daysWorked>0 and c('�WUBYOY=')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=m.S(b.hero)and'place'or'map'end
end
end
w.afterTurn,w.newLedger=bW,bI
function w.resolveShiftChoice(em)e.tx(function()if em then em()end
local j=w.acc or bI(b.person)w.acc=j
local bP=w.passNight(j)if bP=='paused'or bP=='dead'then bW(j,true);return end
if w.remainingDays>0 then w.advanceTurn()else bW(j,j.daysLived>1)end
end)end
function w.advanceTurn(gV)local a=b.person
if not a then return end
if not a.alive then w.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
e.tx(function()local cT=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bR=gV or(w.remainingDays>0 and w.remainingDays)or(cT and 7 or 1)local j=w.acc or bI(a)w.acc=j
b.weekTempo=w.tempo
b.cancel=nil
for H=1,bR do
b.busySub=c(' ')..H..c('  ')..bR
b.pause(6)local bP=w.stepOneDay(j)if bP=='event'then
if bR>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bP=w.passNight(j)else
w.remainingDays=bR-H
b.screen='shift_event'return
end
end
local hI=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bP=='paused'or bP=='dead'or hI then
w.remainingDays=a.alive and o(0,bR-H)or 0
bW(j,true)return
end
if b.cancel then
b.cancel=nil
w.remainingDays=0
if H<bR then j.note=c('�D�VUEi.')end
bW(j,true)return
end
end
w.remainingDays=0
bW(j,bR>1 or j.daysLived>1)end)end
function w.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function gE()local aF=b.Jobs and b.Jobs.pendingEvent
if not aF then b.screen='place';return end
b.header(aF.title)local B=b.wrap(aF.desc,82,442,26)for y,ct in ipairs(aF.opts)do
b.btn(8,o(250,B+20)+(y-1)*76,464,68,ct[1],function()w.resolveShiftChoice(ct[2])
end)end
end
function w.diagnose(a,t)local hW,hX,c0=w.shelterInfo(a)local cy=w.shiftEnergyCost()local g=m.S(b.hero)if(a.illness or 0)>=1 or(t and t.stopCode=='ill')then
local eM=(a.meds or 0)>0
return{title=c('�УЖ�� ЛЕЧЕ�ИЕ: ')..l.illName(a.illness),
body=c('БX�IY&N eCAZG�iBuB�~M*:RUPO ZATD�.'),btn=eM and c('�o�ITD�')
or c('� '),act=function()if eM then
e.tx(function()a.meds=a.meds-1;a.illness=o(0,(a.illness or 1)-1);l.heal(a,8)end)else
b.screen='clinic'end
end}end
if hW=='open'and(cy>c0 or a.energy<50 or(t and t.stopCode=='exhausted'))then
return{title=c('�РИЧИ�А И�Т�ЩЕ�ИЯ: �ЕТ ЖИЛЬЯ!'),body=c('�   �:   �  24 ,    '..o(32,cy)..'. � .'),
btn=g and c('� �')or c('� '),act=b.go(g and'housing'or'map'),}end
if(t and t.stopCode=='exhausted')or a.energy<40 or(cy>0 and cy>c0)then
local dB=(w.tempo=='hard')return{title=dB and c('И�Т�ЩЕ�ИЕ: �ЛИШ��М ТЯЖЁЛЫЙ ТЕМ�!')
or c('ФИЗИЧЕ��АЯ У�ТАЛ��ТЬ (МАЛ� Б��Р��ТИ)'),body=dB
and c('�   '..cy..' ,   � '..c0..'. Т   .')
or c('Б  : '..a.energy..'  100. �  ,     .'),btn=dB and c('��tq�Q[')
or c('� '),act=function()e.tx(function()w.tempo='normal';b.weekTempo='normal'w.restDay()end)end}end
if a.satiety<38 then
return{title=c('�Е��Е�А�ИЕ РЕЖЕТ �ИЛЫ И З��Р��ЬЕ!'),body=c('� '..a.satiety..'  100. Г     .'),btn=(g and a.cash>=b.Civic.at(2))and c('�y+� DXVh· 45�oF')..b.dollars(b.Civic.at(2))
or c('ИU�� +'),act=function()if g and a.cash>=b.Civic.at(2)then
if w.spend(45)then e.tx(function()a.cash=a.cash-b.Civic.at(2);a.satiety=L(a.satiety+42,0,100);a.mood=L((a.mood or 60)+5,0,100)end)end
else
w.foodPlan=o(4,w.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c('�Ы����Е �А�РЯЖЕ�ИЕ / �ЫГ�РА�ИЕ ('..(a.stress or 0)..'/100)'),body=c('�L��+SfKC70R�AOD�P�C+UG�^��*F ZA�~��'),btn=c('��K�L�'),act=b.go('nerves'),}end
return{title=c('�АМ�ЧУ��Т�ИЕ � ��РМЕ — М�Ж�� �ЕЙ�Т���АТЬ'),
body=c('� ('..hX..', +'..c0..' )   � . �: Б =    · � =  · � = / · Б = .'),
btn=nil,act=nil,}end
function w.balance(a)local J,aw,aM=w.shelterInfo(a)local aX=w.shiftEnergyCost()if a.satiety<25 then aM=P(aM*0.65)end
return aM-aX,aw,aM,aX
end
local function gH(...)return(e.F[3024]or e.cold(3024,function()return c,b,w,z end))(...)end
local function gI()local t=w.lastReport;local a=b.person
if not t then b.screen='deals';return end
t.seen=true
b.header(c('И: ')..t.daysLived..c(' .'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local B=78
if t.stopReason then B=b.wrap(t.stopReason,B,444,28,4)+6;b.line(14,B,466,B);B=B+8
elseif t.note then B=b.wrap(t.note,B,444,26,2)+6 end
if b.Habit and not t.usual then t.usual=b.Habit.line()or''end
if(t.usual or'')~=''then B=b.wrap(t.usual,B,444,22,4)+6;b.line(14,B,466,B);B=B+8 end
local b1=a.cash-(t.startCash or a.cash)b.bold(16,B,b.dollars(a.cash)..'  ('..(b1>=0 and'+'or'')..b.dollars(b1)..')',448,26)B=B+38
local aI={}if t.daysWorked>0 then aI[#aI+1]=c(': ')..t.daysWorked end
if t.earned>0 then aI[#aI+1]=c(' ')..b.dollars(t.earned)end
if(t.bizProfit or 0)~=0 then aI[#aI+1]=c('��@SE')..b.dollars(t.bizProfit)end
if t.foodSpent+t.transitSpent>0 then aI[#aI+1]=c('+BAeB')..b.dollars(t.foodSpent+t.transitSpent)end
if t.rentAccrued>=1 then aI[#aI+1]=c('� ')..b.dollars(z(t.rentAccrued))end
if(t.family or 0)~=0 then aI[#aI+1]=c(' ')..(t.family>0 and'+'or'')..b.dollars(t.family)end
if(t.tax or 0)>0 then aI[#aI+1]=c(' ')..b.dollars(t.tax)end
if#aI>0 then B=b.wrap(table.concat(aI,' · '),B,444,25,3)+6 end
if t.craftId then
local H=l.craftLevel(a,t.craftId)-(t.startCraft or 0)if H>0 then b.text(16,B,l.craftName(t.craftId)..' +'..H..' ('..l.craftLevel(a,t.craftId)..'/100)',448,19);B=B+30 end
end
local function aq(hb,aO,bf,cK)b.text(16,B,hb,130,20)
b.box(150,B+4,180,16)local f=L(z(176*aO/100),0,176)if f>0 then b.ink(152,B+6,f,12)end
local H=z(aO-(bf or aO))b.bold(340,B,z(aO)..(H~=0 and('  '..(H>0 and'+'or'')..H)or'')..(cK and'  !'or''),126,19)B=B+32
end
B=B+4
aq(c('З'),a.health,t.startHealth,a.health<35)
aq(c('Б'),a.energy,t.startEnergy,a.energy<25)aq(c('�'),a.satiety,t.startSatiety,a.satiety<35)aq(c('�'),a.stress or 0,t.startStress,(a.stress or 0)>=60)if t.diary and B<420 then B=b.wrap(c('И@&Tf')..t.diary,B+6,444,23,4)end
local ck=w.diagnose(a,t)if ck.btn and ck.act and a.alive then
B=b.wrap(ck.body,B+8,444,23,4)+8
b.btn(8,N(B,560),464,60,ck.btn,ck.act)elseif b.Facts and B<510 then b.line(14,B+14,466,B+14);b.wrap(b.Owner.news()or b.Alive.news()or c('А =NCA�? ')..b.Facts.line(),B+24,444,24,4)end
if w.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c('Ж�JF�J�If')..w.remainingDays,function()w.advanceTurn(w.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c('З'))
end
function w.pack()return table.concat({w.tempo,w.foodPlan,w.remainingDays},':')end
function w.reset()w.tempo,w.foodPlan,w.remainingDays,w.acc,w.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function w.unpack(V)
w.reset()if not V or V==''then return end
local dX,du,hL=V:match('^([^:]+):(%d+):(%d+)$')if dX then w.tempo=dX;w.foodPlan=tonumber(du)or 4;w.remainingDays=tonumber(hL)or 0;b.weekTempo=dX end
end
b.Week=w
e.reg('time_week',{advanceTurn=w.advanceTurn,
stepOneDay=w.stepOneDay,pack=w.pack,unpack=w.unpack,deal_cards=function(am)am[#am+1]={c('��R+Sftq+'),b.go('week_plan')}if w.lastReport then am[#am+1]={c('��+&hM�'),b.go('week_report')}end
end,screens={shift_event=gE,week_plan=gH,week_report=gI,},})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,au,ax,aP=b.L,b.esc,b.unesc,b.roll
local m,Y,D,l=b.World,b.Civic,b.Know,b.Hero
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
{117,'mil',2,'Сержант','Sergeant',1.15,1,2,28,24},{118,'mil',2,'Лейтенант','Lieutenant',1.50,2,2,42,24},{119,'mil',3,'Полковник','Colonel',2.25,3,1,60,24},{120,'mil',4,'Генерал','General',3.30,3,1,78,24},}local fT={{72,0,2100,2,{'Гehj�'},2},{73,1908,1931,2,{'�'},2},{74,0,2100,3,{'ГehQ'},2},{75,0,2100,3,{'ГehQ'},2},
{76,0,2100,1,{'�H~D�'},1,'water'},{77,0,2100,2,{'�H~D�'},1,'water'},{78,1830,2100,1,{'ГX��T*'},1,'ore'},{79,1830,2100,1,{'ГX��T*'},2,'ore'},
{80,1860,2100,3,{'Э�u]C�H'},2},{81,1840,2100,1,{'ЖS�=@e'},1,'station'},{82,1850,2100,1,{'�NL=�*'},2,'farm'},{83,1880,2100,1,{'� '},2,'farm'},{84,0,2100,2,{'Г�&�B��z��'},1},{85,1907,2100,2,{'Т^Yj�*'},1},{86,1900,2100,2,{'� '},1},{87,0,2100,3,{'Б�EL~V'},2},
{88,0,2100,1,{'�K=�T'},1},{89,0,2100,2,{'А'},1},{90,0,1985,2,{'Тф'},1},{91,1924,2100,2,{'Р�'},2},{92,0,1990,1,{'М'},1,'water'},{93,0,2100,2,{'МS=�DLT'},1},{94,0,2100,1,{'Гu�@j'},1},{95,1870,2100,2,{'М '},2,'ore'},
{96,1860,2100,3,{'Б��uO'},2},{97,1925,2100,3,{'Б��uO'},2},{98,1840,2100,2,{'Б'},2},{99,1870,2100,2,{'�OVCy���'},2},{100,1890,2100,2,{'Б�E+�'},2},{101,1905,2100,3,{'Рi]C�H'},2},{102,1920,2100,3,{'� ф'},2},{103,1930,2100,2,{'Б-�'},2},
{104,1900,2100,3,{'АMjT*JQ'},2},{105,1900,2100,3,{'А�uL]Cy���'},2},{106,0,2100,2,{'Р�O �ЦUJ��'},1},{107,1985,2100,2,{'�ф'},1},{108,0,2100,2,{'�uMLT'},1},{109,1880,2100,3,{'Р�O �ЦUJ��'},1},{110,1890,2100,2,{'�B��'},1},{111,1950,2100,2,{'ТOK=�uO'},2},
{112,1988,2100,2,{'ТSфu�h�U'},2},{113,2008,2100,3,{'�*Z�U'},2},{114,0,2100,2,{'�X� �QV'},2},{115,0,2100,2,{'Г '},2},{116,0,2100,1,{'Г'},1},{117,0,2100,1,{'Г'},1},{118,0,2100,2,{'Г'},2},{119,0,2100,2,{'Ш '},2},{120,0,2100,3,{'Ш '},2},
{69,0,2100,1,{'�~�e�'},2,'plant'},{70,0,2100,1,{'�~�e�'},2,'plant'},{71,0,2100,2,{'�~�e�'},2,'plant'},{25,1892,2100,2,{'Гe�CэHN'},1},{26,1892,2100,1,{'Гe�CэHN'},1},{27,1905,2100,2,{'Э�'},2},
{28,1880,2100,2,{'�'},1},{29,1880,2100,1,{'�'},1},{30,1890,2100,2,{'�'},1},{31,0,1938,1,{'И��@j'},1},{32,1912,2100,1,{'А'},1},{33,1914,2100,2,{'А '},1},{34,1912,2100,1,{'ГOqDLT'},1},
{35,1840,1975,1,{'ЖS�=@e'},1,'station'},{36,1840,2100,1,{'ЖS�=@e'},1,'station'},{37,0,2100,1,{'Б'},1},{38,0,2100,1,{'�'},1},{39,0,2100,3,{'Р�O �ЦUJ��'},1},
{40,0,2100,1,{'�HMS= S'},1},{41,0,2100,1,{'�HMS= S'},1},{42,0,2100,2,{'�HMS�h�'},2},{43,1950,2100,3,{'�HMS�h�'},1},{64,0,2100,3,{'�H]C�H'},2},
{44,1920,2100,2,{'М'},1},{45,1895,1985,2,{'ТSфu= D��'},2},{46,1926,1990,1,{'Р^DLT'},2},{47,1956,2100,2,{'Т'},2},{48,1908,2100,2,{'�'},1},{49,1865,2100,2,{'Ф'},2},{50,0,2100,1,{'�'},1},{51,1800,2100,1,{'�'},1,10},
{52,1850,2100,2,{'��=�D'},1,11},{53,1850,2100,1,{'УD�r��'},2,4},{54,0,2100,1,{'Б�'},1,3},{55,1860,2100,1,{'Б�'},2,3},{56,0,2100,2,{'А'},2},{57,1890,2100,2,{'�'},2},{58,1965,2100,3,{'�pMS�h�U'},2},{59,1992,2100,2,{'У '},2},{60,1925,2100,2,{'Аэ'},2,'air'},
{61,0,2100,1,{'Ш'},1,'ore'},{62,0,2100,1,{'Р� '},1,'water'},{63,0,2100,1,{'Л'},1,'wood'},{65,0,2100,2,{'Б'},2},{66,0,2100,1,{'�'},1},{67,1870,2100,2,{'УOUCK��'},2,4},{68,1900,2100,2,{'�U]CZ�'},2},
}local function ic(d,aq)if not aq then return true end
if aq=='plant'then return(d.now or 0)>0 end
if type(aq)=='number'then return d.services and d.services[aq]and d.services[aq].open>0 end
if aq=='station'then return d.station end
if aq=='air'then return d.air end
for J,i in ipairs(d.cells)do
if aq=='ore'and m.oreAt(i)or aq=='wood'and m.B(i)==1 or aq=='farm'and(m.farmAt(i)or d.class==1)then return true end
for H=1,6 do
local G=m.near(i,H)if G and(aq=='farm'and m.farmAt(G)or aq=='ore'and m.oreAt(G)or aq=='water'and m.W(G)~=nil or aq=='wood'and m.B(G)==1 and m.W(G)==nil)then return true end
end
end
return false
end
local fG={[1]=3,[2]=3,[3]=3,[4]=6,[5]=7,[6]=3,[7]=6,[8]=2,[9]=1,[10]=2,[11]=1,[12]=1,[13]=4,[14]=7,[15]=3,[16]=5,[17]=5,[18]=3,[19]=3,[20]=6,[21]=6,[22]=5,[23]=4,[24]=4,[25]=5,[26]=3,[27]=6,[28]=2,[29]=2,[30]=1,[31]=3,[32]=6,[33]=6,
}local u={current=nil,pendingEvent=nil,lastEventDay=-30,lastEventIdx=0,leaveCallback=nil,leaveDestName='',tabMode=1,}function u.role(R)return cb[R]or cb[1]end
function u.craftForCityPlant(d)return fG[d and d.items and d.items[1]or 1]or 3 end
function u.grade(n)return(n<=1 and n or 1+(n-1)*0.5)*0.85 end
function u.effectivePay(a,f_,aK)local eh=l.craftWageBonusPct(a,aK)return z(f_*(1.0+eh/100.0)),eh
end
function u.tierLabel(bC)if bC>=4 then return c('РV~MSI(4/4)')
elseif bC==3 then return c('� � (3/4)')elseif bC==2 then return c('�� (2/4)')else return c('� (1/4)')end
end
function u.listVacancies(g,el,e5)local d=m.Cities()[g]
if not d or d.ghost then return{}end
local ef=Y.meanWeeklyWage(d)if not ef then return{}end
local a=b.person
local aY=Y.econState and Y.econState(d)or{id='stable',mult=1.0,ratio=0.85}local hY=((d.d and d.d.jobs>d.d.work)and 1.08 or 1.0)*(aY.mult or 1.0)*Y.payLevel(d)
local fx=P((b.elapsed or 0)/7)local aE={}local gu=b.Items and o(3,z((b.Items.weeklyRoomRent(d)or 6)*0.65))or 5
local gT=math.ceil((18*Y.living(d)+gu+(#d.cells>2 and 5 or 0))*1.1)local function ah(fa,gO,gi,gm,ek)
if el and el~=ek then return end
local t=cb[fa]if t[3]>1 and b.Days and b.Days.shut(g)then return end
local aK=gi or t[10]local e6=o(gT+(t[3]-1)*4,z(ef*u.grade(t[6])*hY))local il,fZ=u.effectivePay(a,e6,aK)
aE[#aE+1]={cid=g,roleId=fa,craftId=aK,tier=t[3],cat=ek,title=gm or c(t[4],t[5]),employer=gO,basePay=e6,weeklyPay=il,bonusPct=fZ,reqEdu=t[7],load=t[8],thresh=t[9]}end
if d.class==1 or m.farmAt(d.cells[1])then ah(1,c('М�]CD�'),8,nil,1)end
if m.B(d.cells[1])==3 or d.class>=2 then
ah(3,c('��U=�DLT'),1,c('�-'),1)end
if d.services and d.services[18]and d.services[18].open>0 then ah(2,c('ГeTW'),10,nil,1)end
if d.business and d.business[19]and d.business[19].open>0 then
local J,fi=Y.shopProfile(d,1)ah(4,fi,9,nil,1)if d.class>=2 then ah(6,fi,9,nil,1)end
end
if d.now>0 then
local a6=u.craftForCityPlant(d)local bM=m.product(d,1)..' №1'ah(3,bM,a6,l.craftName(a6)..c(' ()'),1)
ah(5,bM,a6,l.craftName(a6),1)if d.now>=2 then ah(7,bM,a6,nil,1)end
end
if d.class>=2 or d.now>0 then
ah(10,c('ТjV�uO'),11,nil,2)ah(20,c('Р+�P�&T'),15,nil,2)end
if d.now>0 then
local bM=m.product(d,1)..' №1'
ah(11,bM,11,nil,2)if d.now>=2 then ah(8,bM,6,nil,2);ah(9,bM,6,nil,2)end
if d.class>=3 then ah(12,c('Гeh�'),11,nil,2)end
end
if d.services and d.services[3]and d.services[3].open>0 then
ah(13,c('ГeT��&�'),12,nil,2)
ah(14,c('ГeT��&�'),12,nil,2)if d.class>=3 then ah(15,c('ГeT��&�'),12,nil,2)end
end
if d.services and d.services[1]and d.services[1].open>0 then
ah(16,c('ГeT X'),13,nil,2)
end
if d.services and d.services[2]and d.services[2].open>0 then
ah(17,c('У&�MN'),13,nil,2)end
if d.class>=2 then
ah(18,c('�=*JQ'),14,nil,2)if d.class>=3 then ah(19,c('�H�OBe�'),14,nil,2)end
end
ah(21,c('РQBAO�'),16,nil,3)if d.class>=2 then
ah(22,c('АO�O�'),16,nil,3)ah(23,c('�z�=�эO'),16,nil,3)end
if d.class>=3 then
ah(24,c('МDO�e�'),16,nil,3)
end
local hn=P((b.elapsed or 0)/28)for n,s in ipairs(fT)do
if b.year>=s[2]and b.year<=s[3]and d.class>=s[4]and ic(d,s[7])and(e5 or aP(g*29+s[1],hn+61,100)<=(d.class>=3 and 50 or 42))then
ah(s[1],c(s[5][1],s[5][2]),nil,nil,s[6])end
end
if e5 or aY.id=='boom'then return aE end
local E={}local hF=z((aY.ratio or 0.8)*100)for dA,A in ipairs(aE)do
local x=aP(g*43+A.roleId*7+dA,fx+301,100)if x<=hF then E[#E+1]=A end
end
if#E==0 and#aE>0 and(d.now or 0)>0 then
E[1]=aE[(fx%#aE)+1]
end
return E
end
function u.findRegionalLeads(...)return(e.F[3025]or e.cold(3025,function()return Y,u,b,m,P,o,N end))(...)end
function u.findPromotion(...)return(e.F[3026]or e.cold(3026,function()return u,b end))(...)end
function u.evaluate(a,X)if b.Politics and(b.Politics.mayorCid or 0)>0 then
return false,0,c('МэRC�N OY�E=.')end
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return false,0,c('�r DO.')end
if(a.health or 90)<e.cfg.healthHeavyLock and X.load==3 then
return false,0,c('��feC&C30@���E��')end
if b.Maim then local cK=b.Maim.unfit(a,X.roleId,X.craftId,X.load);if cK then return false,0,c('�: ')..cK..'.'end end
if(a.mil or 0)>=X.roleId and X.roleId>=116 then return true,99,c('�PO�UtP DH!')end
if(a.edu or 1)<X.reqEdu then
local hs=X.reqEdu==4 and c('�U@^�&�MNB(4/4)')
or X.reqEdu==3 and c('�U�X+/Z�C(3/4)')or c('�U ��hQ�Q (2/4)')return false,0,c('�: ')..hs
end
local aq=X.tier==4 and 208 or X.tier==3 and X.reqEdu>=3 and 78 or X.tier==3 and 40 or 0
local ff=(a.weeksExp or 0)+o(0,l.age(a)-22)*26
if ff<aq then
return false,0,c('��:RU DF��R+Sf')..(aq-ff)end
local gh=l.craftLevel(a,X.craftId or 3)local g6=l.brainy(X.craftId)and((a.stats and a.stats[4]or 5)*2)or(X.load or 1)>=3 and(a.stats and a.stats[1]or 5)or(a.stats and a.stats[3]or 5)
local h_=N(35,z(o(a.skills and a.skills.work or 5,gh)*0.5)+g6)local az=N(25,(a.weeksExp or 0)*3)local gK=N(15,((a.edu or 1)-1)*5)local cX=(a.hasRec and 15 or 0)if a.vet and a.vet.w==1 and(X.craftId==24 or X.craftId==16)then cX=cX+8 end
local f7=L((a.stats and a.stats[5]or 5)*2-4,0,16)+L(P(b.Odds.fame(X.cid)/10),-8,6)
local dV=aP(X.cid*31+X.roleId,(b.elapsed or 0)+500,8)-4
if l.trait(a,'record')and(X.craftId==14 or X.craftId==16 or X.craftId==24 and X.roleId~=66)and(b.elapsed or 0)-(b.Past and b.Past.freed or 0)<1095 then
return false,0,c('��:WW��W�B�L��A~.')
end
local dL=X.craftId==9 or l.brainy(X.craftId)local fk=(dL and b.Items and b.Items.hasItem(4))and 6 or 0
local bj=b.Goods and N(4,b.Goods.bonus('job'))or 0
if dL and(a.weeksExp or 0)<26 then
if l.trait(a,'scar')then bj=bj-5 end
if l.trait(a,'deaf')and not(b.Items and b.Items.hasItem(16))then bj=bj-6 end
if l.trait(a,'record')then bj=bj-8 end
elseif l.trait(a,'record')and(a.weeksExp or 0)<26 then bj=bj-4 end
local c_=h_+az+gK+cX+f7+dV+fk+bj
if X.thresh>0 and c_<X.thresh then
local dW=cX==0 and c('�^�N ^U��')or az<12 and c('� ')or c('� ')
if dL and fk==0 then dW=dW..c(' ZASVh��')end
return false,c_,c('� : ')..c_..c('   ')..X.thresh..'. '..dW..'.'end
return true,c_,c('�o��X]D!')
end
function u.begin(a,g,hz)if b.noJob or u.current or b.rollHero(100)>hz then return false end
local Z,b7
for J,X in ipairs(u.listVacancies(g,nil,true))do
if X.tier<=3 and u.evaluate(a,X)then
local G=l.craftLevel(a,X.craftId or 3)*2+(a.lastCraft==X.craftId and 30 or 0)+X.tier*4+b.rollHero(22)-(a.familyTier==3 and(a.edu or 1)>=2 and(X.load or 1)>=2 and 45 or 0)
if not b7 or G>b7 then Z,b7=X,G end
end
end
if not Z then return false end
local G=4+b.rollHero(L((l.age(a)-17)*12,6,180))u.current={cid=Z.cid,roleId=Z.roleId,craftId=Z.craftId or 3,posTitle=Z.title,tier=Z.tier or 1,employer=Z.employer,basePay=Z.basePay or Z.weeklyPay,
weeklyPay=Z.weeklyPay,hireDay=(b.elapsed or 0)-G*7,shiftsDone=0,weeksWorked=G,load=Z.load,leaveUntil=0,idle=0,raises=0}a.job,a.jobTitle=Z.roleId,Z.title..' · '..Z.employer
if G>=26 then a.hasRec=true end
D.record(g,'jobs',Z.title..' $'..Z.weeklyPay..c('/'),Z.employer,true)
b.log(c('Р'),c('�C�f')..Z.title..' ('..Z.employer..', $'..Z.weeklyPay..c('/).'))return true
end
function u.apply(...)return(e.F[3027]or e.cold(3027,function()return e,u,D,c,b end))(...)end
function u.quit(hT)local r=u.current;local a=b.person
if not r or not a then return 0 end
if not hT and b.EduLaw and b.EduLaw.onJobQuit then b.EduLaw.onJobQuit()end
local ex=z(r.weeklyPay*N(5,r.shiftsDone or 0)/5)a.cash=a.cash+ex
u.current=nil
a.job=nil;a.jobTitle=nil
u.pendingEvent=nil
b.dirty=true
return ex
end
function u.guardLeaveTown(bH,e3)local r=u.current
local gr=bH and m.S(bH)or nil
if not r or gr==r.cid or(b.elapsed or 0)<(r.leaveUntil or 0)then
return e3()end
u.leaveCallback=e3
u.leaveDestName=m.shortPlace(bH)b.err=nil
b.screen='job_leave'return false
end
local function gC(...)return(e.F[3028]or e.cold(3028,function()return e,u,c,b,N,z end))(...)end
function u.workShift(dU)
local r=u.current;local a=b.person
if not r or not a then return 0,false end
if r.lastShiftDay==b.elapsed then return 0,nil end
if b.Trip and b.Trip.away()and not b.Trip.cur.f then return b.Trip.shift(),nil end
if(b.elapsed or 0)<(r.leaveUntil or 0)and m.S(b.hero)~=r.cid then
return 0,nil
end
local d=m.Cities()[r.cid]if not d or d.ghost or m.S(b.hero)~=r.cid then
u.quit()return 0,c('УXU B� (�RC��pI�e OY)')end
r.lastShiftDay=b.elapsed
if((a.chronic or 0)>0 or l.trait(a,'lungs'))and r.load==3 and b.rollHero(100)<=10 then
a.illness=o(a.illness or 0,1)return 0,c('�zD T Y*A �C—WUBL�=!')end
local bZ=(r.load==1 and 3 or r.load==2 and 5 or 7)+(dU=='hard'and 2 or 0)local c2=bZ*8-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(r)or 0)
if l.trait(a,'lame')and r.load>=2 then c2=c2+6 end
if a.energy-c2<e.cfg.energyStop then
return 0,c('�Z]CD�UC—WUB��VUB Y!')end
a.energy=o(0,a.energy-c2)a.stress=L((a.stress or 0)+(dU=='hard'and 12 or 6)+((r.tier or 1)>=3 and 2 or 0),0,100)
local gZ=(a.stress or 0)>=e.cfg.burnoutStress and 0.5 or(dU=='mentor'and 1.5 or 1.0)local aJ=r.craftId or 3
local ib=b.Items and((aJ<=7 and b.Items.hasItem(5))or(aJ==6 and b.Items.hasItem(6)))and 1 or 0
local ap=l.craftLevel(a,aJ)local aM=o(1,z(2*gZ))+ib
if ap>=40 and b.rollHero(100)>(ap>=70 and 30 or 55)then aM=0 end
l.gainCraft(a,aJ,aM)r.weeklyPay=u.effectivePay(a,r.basePay or r.weeklyPay,r.craftId or 3)r.shiftsDone=(r.shiftsDone or 0)+1
if(r.craftId==15 or r.craftId==16)and b.Politics and b.Politics.addFame then
b.Politics.addFame(r.cid,r.roleId==23 and 2 or 1)end
b.hour=N(22,(b.hour or 8)+8)local bL=b.elapsed or 0
if b.weekday()==3 and not u.pendingEvent and(bL-(u.lastEventDay or-30))>=20 and b.rollHero(100)<=40 then
u.lastEventDay=bL
local cQ=o(5,z(r.weeklyPay*0.16))
local cS=o(2,z(cQ*0.5))local bq=(((u.lastEventIdx or 1)-1+b.rollHero(8))%9)+1
u.lastEventIdx=bq
if bq==1 then
u.pendingEvent={title=c('�H�hs��D'),desc=c('� �  ('..r.employer..'). �  �    (+$'..cQ..'),    �  .'),opts={{c('�  (+$'..cQ..', -'..(bZ*2)..' , +7 .)'),function()
e.tx(function()a.cash=a.cash+cQ;a.energy=o(0,a.energy-bZ*2);b.hour=20
a.stress=L((a.stress or 0)+7,0,100);a.hasRec=true;u.pendingEvent=nil
end)end},{c('� 1  (+$'..cS..',   �)'),function()
e.tx(function()a.cash=a.cash+cS;a.energy=o(0,a.energy-bZ)a.stress=L((a.stress or 0)+3,0,100);u.pendingEvent=nil
end)end},{c('��Q[qAVt'),function()e.tx(function()u.pendingEvent=nil end)
end},}}elseif bq==2 then
u.pendingEvent={title=c('�UCD�O'),desc=c('� '..r.employer..'   . Е    —  ,      .'),
opts={{c('� ф (+4  , �, +5 .)'),function()e.tx(function()l.gainCraft(a,r.craftId or 3,4);a.hasRec=true
a.stress=L((a.stress or 0)+5,0,100);u.pendingEvent=nil
end)
end},{c('�   (+2  )'),function()e.tx(function()l.gainCraft(a,r.craftId or 3,2);u.pendingEvent=nil end)end},{c('�&Q[��E�Rj'),function()e.tx(function()u.pendingEvent=nil end)
end},}}elseif bq==3 then
local ds=o(4,z(r.weeklyPay*0.12))u.pendingEvent={title=c('БOP*A/ �� Y�'),desc=c('�    . Е  —  ф �   $'..ds..';    —  .'),opts={{c('И  (-14 , +3  ,  +$'..cS..')'),function()
e.tx(function()a.energy=o(0,a.energy-14);a.cash=a.cash+cS
l.gainCraft(a,r.craftId or 3,3);u.pendingEvent=nil
end)end},{c('�   � (+4 .)'),function()e.tx(function()a.stress=L((a.stress or 0)+4,0,100);u.pendingEvent=nil end)
end},{c('А � (  -$'..ds..')'),function()e.tx(function()if b.rollHero(100)<=55 then a.cash=o(0,a.cash-ds)end
u.pendingEvent=nil
end)end},}}elseif bq>=5 then
local function aL(d)
return function()e.tx(function()a.cash=o(0,a.cash+(d.cash or 0));a.energy=L(a.energy+(d.en or 0),0,100)a.stress=L((a.stress or 0)+(d.st or 0),0,100);a.mood=L((a.mood or 60)+(d.mood or 0),0,100)a.health=L(a.health+(d.hp or 0),1,100)if d.skill then l.gainCraft(a,r.craftId or 3,d.skill)end
if d.rec then a.hasRec=true end
if d.fame and b.Politics then b.Politics.addFame(r.cid,d.fame)end
if d.trust then for J,i in ipairs(D.contacts)do if i.cid==r.cid then i.trust=L((i.trust or 20)+d.trust,0,100)end end end
u.pendingEvent=nil
end)end
end
local g3=r.load>=2
local fE={[5]={c('�L�JV�'),c('�dBDFDL*HMPrLNGЛ�AyO�[ A o.'),{c('И   (+6 , +6 )'),aL{st=6,trust=6,cash=3}},
{c('�  �  (+$4)'),aL{cash=4,trust=-3}},{c('�  (+3 )'),aL{st=3}}},[6]={g3 and c('�&rOZ[')or c('� �'),c('ЧSV ^RC�N OYQG�UP� O�=Es�.'),
{c('�S�B� (-16WZF^U��)'),aL{en=-16,rec=true,trust=5}},{c('�    (-6 , +4 )'),aL{en=-6,trust=4}},{c('�S��E�� (-4@VL)'),aL{trust=-4}}},
[7]={c('�H���O�'),c('ИjWO�N EKT��G�J&WYM�d.'),{c('�  (+6 , +8 )'),aL{fame=6,st=8}},
{c('�  (+2 )'),aL{st=2}},{c('�  (+$5, -3 )'),aL{cash=5,trust=-3}}},[8]={c('�O&P�X'),c('��~ Y� �ZG����[*E$3FsBO�DQ.'),
{c('�DQ[@Eu�B(-$3F-10WZF-12RL�)'),aL{cash=-3,en=-10,st=-12,mood=8,trust=5}},{c('��I�d (-$3F-5RL�)'),aL{cash=-3,st=-5,trust=2}},
{c('�   (+6 )'),aL{en=6,trust=-1}}},[9]={c('�VhD]FVCOZ'),c('�z�AVo�FA&w�=NFTWRhOYQGИD���XD.'),
{c('Р  (-12 , +5 )'),aL{en=-12,skill=5}},{c('У  (-5 , +2 )'),aL{en=-5,skill=2,trust=2}},{c('РY�K-DH'),aL{}}},
}local T=fE[bq]u.pendingEvent={title=T[1],desc=T[2],opts={T[3],T[4],T[5]}}else
u.pendingEvent={title=c('Р�+�UC�OY'),desc=c('� ,   �  �'..r.employer..'�. �ф � ,     ��!'),opts={{c('� � (-12 ,   +$3/!)'),function()e.tx(function()a.energy=o(0,a.energy-12)
if(r.raises or 0)<3 then r.basePay=(r.basePay or r.weeklyPay)+3;r.raises=(r.raises or 0)+1 end
r.weeklyPay=u.effectivePay(a,r.basePay,r.craftId or 3)b.log(c('�'),c('Р� ! � : $'..r.weeklyPay..'/.'))
u.pendingEvent=nil
end)end},{c('�   (+  )'),function()e.tx(function()a.mood=L((a.mood or 60)+8,0,100)for J,i in ipairs(D.contacts)do if i.cid==r.cid then i.trust=L((i.trust or 20)+6,0,100)end end
u.pendingEvent=nil
end)end},{c('�C�VQ[ (LIZ)'),function()e.tx(function()u.pendingEvent=nil end)end},}}end
return 1,'event'end
return 1,nil
end
function u.closePayWeek(j)local r=u.current;local a=b.person
if not r or not a then return 0 end
local by=b.weekTempo=='hard'and 1.15 or b.weekTempo=='mentor'and 0.90 or 1.0
local dn=r.shiftsDone or 0
local al=z(r.weeklyPay*N(6,dn)/5*by)if al>0 and b.EduLaw and b.EduLaw.garnish then al=al-b.EduLaw.garnish(al)end
al=o(0,al-(r.owed or 0));r.owed=nil
a.cash=a.cash+al
r.shiftsDone=0
if dn==0 then
if(b.elapsed or 0)-(r.hireDay or 0)>=6 and(b.elapsed or 0)>(r.leaveUntil or 0)then
r.idle=(r.idle or 0)+1
if r.idle>=2 then
b.log(c('Р'),c('У  : '..r.employer..'.'))
if j then j.stopReason=c('�d�XZ:@C+SA� +]WU.')end
u.quit()end
end
return al
end
r.idle=0
if dn<3 then return al end
r.weeksWorked=(r.weeksWorked or 0)+1
a.weeksExp=(a.weeksExp or 0)+1
if r.weeksWorked%4==0 then a.hasRec=true end
if a.stats then
local n=r.load==3 and 1 or r.load==2 and 2 or((r.craftId or 0)==16 or(r.craftId or 0)==15)and 5 or l.brainy(r.craftId)and 4 or 3
local ay=a.stats[n]or 5
b.Odds.xp(3);b.Odds.grow(n,ay<5 and 16 or ay<7 and 8 or 4)end
if r.weeksWorked==4 then
D.addContact(c('� ')..Y.mayor({originId=r.cid+3}),r.employer,r.cid,10)end
if b.Events and b.Events.onPayWeek then b.Events.onPayWeek(r,j)end
return al
end
local function gD(...)return(e.F[3029]or e.cold(3029,function()return e,Y,l,u,c,b,m,P,N end))(...)end
function u.pack()local r=u.current
if not r then return''end
return table.concat({r.cid,r.roleId,au(r.employer),r.weeklyPay,r.hireDay,r.shiftsDone,
r.weeksWorked,r.load,r.craftId or 3,r.basePay or r.weeklyPay,au(r.posTitle or''),r.tier or 1,r.leaveUntil or 0},':')end
function u.unpack(V)u.current=nil;u.pendingEvent=nil;u.leaveCallback=nil
if not V or V==''then return end
local a={}for k in(V..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=8 and a[1]~=''then
local e8=tonumber(a[2])or 1
local t=cb[e8]or cb[1]local e0=(a[11]and a[11]~='')and ax(a[11])or c(t[4],t[5])u.current={cid=tonumber(a[1]),roleId=e8,employer=ax(a[3]),weeklyPay=tonumber(a[4]),hireDay=tonumber(a[5]),shiftsDone=tonumber(a[6]),
weeksWorked=tonumber(a[7]),load=tonumber(a[8]),craftId=tonumber(a[9])or t[10]or 3,basePay=tonumber(a[10])or tonumber(a[4]),posTitle=e0,tier=tonumber(a[12])or t[3]or 1,leaveUntil=tonumber(a[13])or 0,}if b.person then
b.person.job=u.current.roleId
b.person.jobTitle=e0..' · '..u.current.employer
end
end
end
b.Jobs=u
e.reg('jobs_career',{workShift=u.workShift,closePayWeek=u.closePayWeek,quit=u.quit,guardLeaveTown=u.guardLeaveTown,pack=u.pack,extra=function()local r=u.current or{}
return{ed=u.lastEventDay,ei=u.lastEventIdx,sd=r.lastShiftDay,idle=r.idle,raises=r.raises,ow=r.owed}end,setExtra=function(k)u.lastEventDay,u.lastEventIdx=k.ed or-30,k.ei or 0
if u.current then u.current.lastShiftDay,u.current.idle,u.current.raises=k.sd,k.idle or 0,k.raises or 0;u.current.owed=k.ow end
end,unpack=u.unpack,deal_cards=function(am)if u.current then
am[#am+1]={(u.current.posTitle or c('Р'))..': $'..u.current.weeklyPay..c('/ (')..u.current.shiftsDone..'/5)',b.go('jobs')}end
end,screens={jobs=gD,job_leave=gC},
})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,au,ax,aP=b.L,b.esc,b.unesc,b.roll
local m,Y,D,l,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local O={vehicles={},
activeVid=0,hitchKey=nil,hitchRes=nil,}local function e9(bJ)local Z=0
for H=1,6 do
local cq=m.near(bJ,H)local t=cq and m.road(bJ,cq)if t then
local aT=type(t)=='number'and m.Roads()[t]or type(t)=='table'and t or nil
local en=aT and(tonumber(aT[3])or 1)or 1
if en>Z then Z=en end
end
end
return Z
end
local function dM(...)return(e.F[3030]or e.cold(3030,function()return D,aV,O,b,m end))(...)end
O.ride=dM
local function g8(bJ)if m.W(bJ)~=nil then return true end
for H=1,6 do
local cq=m.near(bJ,H)if cq and m.W(cq)~=nil then return true end
end
return false
end
function O.syncHere()local g0=b.Items and b.Items.hasItem(8)or false
local eL=false
local ec=false
if O.activeVid>0 then
local A=O.getVehicle(O.activeVid)
if not A or A.hex~=b.hero then O.activeVid=0 end
end
for J,A in ipairs(O.vehicles)do
if A.hex==b.hero then
if O.activeVid==0 and A.cond>0 then O.activeVid=A.id end
if A.kind=='boat'and A.cond>0 then eL=true end
if A.id==O.activeVid and A.cond>0 then
if A.kind=='car'and(A.fuel or 0)>0 then ec=true end
end
end
end
b.boat=g0 or eL
b.car=ec
end
function O.getVehicle(ii)for J,A in ipairs(O.vehicles)do if A.id==ii then return A end end
return nil
end
function O.vehiclesAt(bJ)
local E={}for J,A in ipairs(O.vehicles)do if A.hex==bJ then E[#E+1]=A end end
return E
end
function O.cargoBonus()local A=O.getVehicle(O.activeVid)if not A or A.hex~=b.hero or A.cond<=0 then return 0,0 end
if O.spec and A.m then local M=O.spec(A);return M[11],M[12]end
if A.kind=='car'then return 120,180 end
if A.kind=='cart'then return 60,90 end
if A.kind=='boat'then return 50,80 end
return 0,0
end
function O.buyVehicle(...)return(e.F[3031]or e.cold(3031,function()return e,c,O,b,m,o end))(...)end
function O.refuelOrRepair(...)return(e.F[3032]or e.cold(3032,function()return e,c,O,b,N end))(...)end
function O.driveTo(bH)return b.Way.start('ride',bH)end
O.roadClass,O.shore=e9,g8
function O.listTickets(...)return(e.F[3033]or e.cold(3033,function()return c,b,m,o,aP,z end))(...)end
function O.buyTicket(...)return(e.F[3034]or e.cold(3034,function()return e,c,b,m,o,N,dM,aP end))(...)end
function O.checkHitchhike(...)return(e.F[3035]or e.cold(3035,function()return l,c,O,b,m,L,o,e9,aP end))(...)end
local function g_(bH,a7)
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(bH,a7)else a7()end
end
local function gG(...)return(e.F[3036]or e.cold(3036,function()return e,l,c,O,b,m,g_,o,N,dM end))(...)end
function O.tripOptions(ip)O.syncHere()local A=O.getVehicle(O.activeVid)if A and A.hex==b.hero and A.cond>0 then
local a_=c('Е: ')..O.name(A)
b.btn(8,N(600,ip+8),464,62,a_,function()local fb=function()local dJ,_=O.driveTo(b.sel)if not dJ then b.err=_ end
end
if b.Jobs and b.Jobs.guardLeaveTown then b.Jobs.guardLeaveTown(b.sel,fb)else fb()end
end)return true
end
end
function O.pack()
local d3={}for J,A in ipairs(O.vehicles)do
d3[#d3+1]=table.concat({A.id,A.kind,A.hex,A.cond,A.fuel or 0},':')end
return O.activeVid..'|'..table.concat(d3,',')..'|'end
function O.unpack(V)O.vehicles,O.activeVid={},0
if not V or V==''then return end
local fX,ij=V:match('^(%d+)|([^|]*)|(.*)$')O.activeVid=tonumber(fX)or 0
for aN in(ij or''):gmatch('[^,]+')do
local R,dD,dz,dj,gU=aN:match('^(%d+):([^:]+):(%d+):(%d+):(%d+)$')if R then
O.vehicles[#O.vehicles+1]={id=tonumber(R),kind=dD,hex=tonumber(dz),cond=tonumber(dj),fuel=tonumber(gU)}
end
end
O.syncHere()end
b.Transit=O
e.reg('transit',{syncHere=O.syncHere,cargoBonus=O.cargoBonus,tripOptions=O.tripOptions,pack=O.pack,unpack=O.unpack,screens={transit=gG,},})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,aP=b.L,b.roll
local m,Y,D,l=b.World,b.Civic,b.Know,b.Hero
local p={fame={},old={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function p.getFame(g)return(g and p.fame[g])or 0 end
function p.addFame(g,bY)if not g then return 0 end
if(bY or 1)>1 and b.Odds and b.Odds.has('name')then bY=z(bY*1.5)end
p.fame[g]=L((p.fame[g]or 0)+(bY or 1),-100,100)return p.fame[g]end
function p.ensureCityGov(...)return(e.F[3037]or e.cold(3037,function()return p,b,m,L,o,z end))(...)end
function p.changeApproval(g,bY)p.ensureCityGov(g)p.approval[g]=L((p.approval[g]or 55)+bY,0,100)return p.approval[g]end
p.YEAR=312
function p.flow(g)local d=m.Cities()[g]local c3=Y.meanWeeklyWage(d)or 25
local fz=o(60,d.d and d.d.work or 0)local al=1.0*fz*c3
local fd=1.0*(d.turnover or 0)/p.YEAR
return{wage=c3,work=fz,pay=al,sales=fd,people=al*0.06,firms=N(fd*0.025,al*0.06),land=al*0.01}end
function p.base(g)local f=p.flow(g);return o(400,z(f.people+f.firms+f.land))end
function p.k(g)return o(6,160*(p.base(g)/80000)^0.85)end
function p.big(g,G)if G==0 then return 0 end
local A,M=math.abs(G)*p.k(g),1
while A/M>=100 do M=M*10 end
return z(A/M)*M*(G<0 and-1 or 1)end
function p.cityBudgetNumbers(...)return(e.F[3038]or e.cold(3038,function()return p,b,m,o,z end))(...)end
function p.mayorSalary()if p.mayorCid<=0 then return 0 end
local d=m.Cities()[p.mayorCid]if not d or d.ghost then return 0 end
return o(40,z((Y.meanWeeklyWage(d)or 25)*2.0))end
function p.pollSupport(...)return(e.F[3039]or e.cold(3039,function()return l,D,p,b,m,L,P,o,N,z end))(...)end
function p.giveSpeech(...)return(e.F[3040]or e.cold(3040,function()return e,l,c,p,b,P,o end))(...)end
function p.runCampaignAds(...)return(e.F[3041]or e.cold(3041,function()return e,l,c,p,b,m end))(...)end
function p.runForMayor(...)return(e.F[3042]or e.cold(3042,function()return e,c,p,b,m,L,aP end))(...)end
function p.adjustTax(...)return(e.F[3043]or e.cold(3043,function()return e,c,p,b,L end))(...)end
function p.mayorDecree(...)return(e.F[3044]or e.cold(3044,function()return e,Y,c,p,b,m,N end))(...)end
local function f9(d,H)local g=d.id or 0
if g==0 then for y,i in ipairs(m.Cities())do if i==d then g=y;break end end end
local F=p.acts[g]if not F then return end
for J,n in ipairs({'care','clean','safe'})do
if F[n]then H[n]=L((H[n]or 5)+F[n][1],0,10)end
end
if F.care and d.services[3]then d.services[3].open=o(1,d.services[3].open)end
if F.safe and d.services[4]then d.services[4].open=o(1,d.services[4].open)end
if F.edu then for M=1,2 do if d.services[M]then d.services[M].open=o(1,d.services[M].open)end end end
end
local function e7(a,j,bK,h6)p.mayorCid=0;a.jobTitle=nil
p.lastActionMsg=bK
b.log(h6,bK)if j then j.stopReason=bK end
end
local function h2(a,j)local ch=false
for g,F in pairs(p.acts)do
for n,A in pairs(F)do
A[2]=A[2]-1
if A[2]<=0 then F[n]=nil;ch=true end
end
if not next(F)then p.acts[g]=nil end
end
local g=p.mayorCid
local d=g>0 and m.Cities()[g]if g>0 and(not d or d.ghost)then p.mayorCid=0;g=0 end
if g<=0 then if ch then Y.refresh()end;return end
local dT,a4,aD=p.ensureCityGov(g)local J,J,ht=p.cityBudgetNumbers(g)a4=a4+ht
if dT>=16 then aD=aD-5
elseif dT>=13 then aD=aD-2
elseif dT<=6 then aD=aD+2 end
if b.Mayor then
p.approval[g]=aD
aD=aD+b.Mayor.week(a,g,j)if p.mayorCid~=g then return end
end
if a4<0 then
aD=aD-6
local F=p.acts[g]or{};p.acts[g]=F
F.clean={o(-4,(F.clean and F.clean[1]or 0)-1),12};ch=true
p.lastActionMsg=c('�  ('..b.dollars(a4)..'):   ,    �.')
b.log(c('Мэ'),p.lastActionMsg)else
local aF=b.rollHero(100)if aF<=8 then
local F=p.acts[g]or{};p.acts[g]=F
F.clean={o(-4,(F.clean and F.clean[1]or 0)-2),8};ch=true;aD=aD-4
p.lastActionMsg=c('�HJEXjf��P�F~yUC-4%.')
b.log(c('Мэ'),p.lastActionMsg)elseif aF>=92 then
local eB=p.big(g,130);a4=a4+eB;aD=aD+3
p.lastActionMsg=c('Я�o�B��')..b.dollars(eB)..c(',  +3%.')
end
end
if ch then Y.refresh()end
p.treasury[g],p.approval[g]=a4,L(z(aD),0,100)if p.approval[g]<22 or a4<-p.base(g)then
p.treasury[g]=o(0,a4)e7(a,j,c('�VNPOZR+VL:P��C�э.'),c('�'))
return
end
local fc=p.mayorSalary()a.cash=a.cash+fc
if j then j.earned=(j.earned or 0)+fc end
a.weeksExp=(a.weeksExp or 0)+1
p.termWeeksLeft=o(0,p.termWeeksLeft-1)if p.termWeeksLeft==0 and b.Mayor then b.Mayor.reelect(a,g)
elseif p.termWeeksLeft==0 then
p.lastRunDay=-999
e7(a,j,c('�H�эB�uUGМ��JYHQ[WV.'),c('Мэ'))end
end
local function eu(...)return(e.F[3045]or e.cold(3045,function()return e,Y,c,p,b,m,o end))(...)end
function p.pack()for g in pairs(p.old)do if m.Cities()[g]then p.ensureCityGov(g)end end
local dt,d_,cA,db={},{},{},{}for g,A in pairs(p.fame)do if A~=0 then dt[#dt+1]=g..':'..A end end
for g,A in pairs(p.cityTax)do d_[#d_+1]=g..':'..A end
for g,A in pairs(p.treasury)do cA[#cA+1]=g..':'..A end
for g,A in pairs(p.approval)do db[#db+1]=g..':'..A end
return table.concat({p.mayorCid,p.termWeeksLeft,table.concat(dt,','),table.concat(d_,','),table.concat(cA,','),table.concat(db,','),2
},'|')end
function p.unpack(V)p.fame,p.cityTax,p.treasury,p.approval={},{},{},{}p.mayorCid,p.termWeeksLeft,p.lastActionMsg=0,0,nil
p.acts,p.lastDecree,p.old={},{},{}
p.lastSpeechDay,p.lastAdsDay,p.lastRunDay=-9,-9,-999
if not V or V==''then return end
local a={}for k in(V..'|'):gmatch('([^|]*)|')do a[#a+1]=k end
p.mayorCid=tonumber(a[1])or 0
p.termWeeksLeft=tonumber(a[2])or 0
local function cV(h4,gJ)
for aN in(h4 or''):gmatch('[^,]+')do
local n,A=aN:match('^(%d+):([%-%d]+)$')if n then gJ[tonumber(n)]=tonumber(A)end
end
end
cV(a[3],p.fame);cV(a[4],p.cityTax)cV(a[5],p.treasury);cV(a[6],p.approval)if a[7]~='2'then p.old,p.treasury=p.treasury,{}end
end
b.Politics=p
e.reg('politics',{getFame=p.getFame,addFame=p.addFame,changeApproval=p.changeApproval,mayorSalary=p.mayorSalary,runForMayor=p.runForMayor,week_end=h2,city_mod=f9,extra=function()
return{sp=p.lastSpeechDay,ad=p.lastAdsDay,run=p.lastRunDay,acts=p.acts,dec=p.lastDecree}end,setExtra=function(k)p.lastSpeechDay,p.lastAdsDay,p.lastRunDay=k.sp or-9,k.ad or-9,k.run or-999
p.acts,p.lastDecree=k.acts or{},k.dec or{}
if next(p.acts)and#m.Cities()>0 then Y.refresh()end
end,pack=p.pack,unpack=p.unpack,deal_cards=function(am)if p.mayorCid>0 then
local g=p.mayorCid
local d=m.Cities()[g]local J,a4,aD=p.ensureCityGov(g)
am[#am+1]={c('Мэ . ')..(d and m.title(d)or'?')..': '..c('��')..b.dollars(a4)..' · '..aD..'%',b.go('politics')}end
end,screens={mayor=eu,politics=eu},})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,au,ax,aP=b.L,b.esc,b.unesc,b.roll
local m,Y,D,l,aV=b.World,b.Civic,b.Know,b.Hero,b.Store
local function b6(k)return P(k*100+0.5)/100 end
local q={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function q.countryLaw(cO)cO=cO or 1
local dQ=(b.seed or 1)+cO*97
local f1=(dQ%3)
local go=(dQ%4==0)local gf=L(4+(dQ%6)+(b.year>=1970 and 1 or 0),2,10)return{country=cO,betRule=f1,debtArrest=go,courtIndep=gf,}end
function q.localClinicState(g)local d=m.Cities()[g]if not d or d.ghost then return'none',c('�rSUAN��&�')end
local ha=D.visited[g]or D.get(g,'clinic')if not ha and m.S(b.hero)~=g and not b.debug then
return'unknown',c('Е��RC�Z (����ZAKuM)')end
local fm=d.services and d.services[3]
if not fm then return'none',c('Б�&� �IN')end
if fm.open<=0 then return'closed',c('М�=��&�Bs�')end
local hK=(d.d.care<=2)and(aP(g*13,(b.elapsed or 0)+77,100)<=45)if hK then return'full',c('Б�&�BOYNF��~��RN')end
return'open',c('�z� Y� (O@M)')end
function q.findNearestClinics(...)return(e.F[3046]or e.cold(3046,function()return b,m end))(...)end
function q.visitClinic(...)return(e.F[3047]or e.cold(3047,function()return e,q,l,D,c,b end))(...)end
function q.charityVisit(...)return(e.F[3048]or e.cold(3048,function()return e,q,l,c,b end))(...)end
function q.availableCourse(...)return(e.F[3049]or e.cold(3049,function()return c,b,m end))(...)end
function q.findNearestSchools(...)return(e.F[3050]or e.cold(3050,function()return Y,q,b,m,o end))(...)end
function q.enroll(...)return(e.F[3051]or e.cold(3051,function()return e,q,c,b,m,o end))(...)end
function q.onJobQuit()local K,a=q.bond,b.person
if not K or not a then return end
local cl=o(1,z(K.fee*K.weeks/8))local e_=N(a.cash,cl)a.cash=a.cash-e_;a.rentDebt=a.rentDebt or 0
q.bond=nil
if q.course then q.course.sponsored=false end
b.log(c('У�'),c('Ц  :  $'..e_..'.'))end
local function eI(aR,j)local a=b.person
a.edu=o(a.edu or 1,aR.targetEdu)if a.stats then
b.Odds.grow(4,100);b.Odds.read(15);b.Odds.xp(50)
if aR.targetEdu>=4 then b.Odds.grow(6,100)end
end
q.course=nil
local bK=c('�^rUf')..aR.name..c('. И ')..a.stats[4]..'/10.'b.log(c('�'),bK)if j then j.stopReason=bK else b.err=bK end
end
function q.accrueLoanDays(S,es)if not S or S.principal<=0 or es<=0 then return 0 end
local aC=b6(S.principal*S.rate*es/365.0)S.accruedInt=b6((S.accruedInt or 0)+aC)return aC
end
function q.payLoan(...)return(e.F[3052]or e.cold(3052,function()return e,b,o,N,b6 end))(...)end
function q.creditLimit(...)return(e.F[3053]or e.cold(3053,function()return q,b,P,o end))(...)end
function q.finance(aX)
local cv=math.ceil(aX*0.4);local G=aX-cv
for J,ab in ipairs(q.loans)do if ab.kind=='biz'and ab.principal>0 then return nil,c('�=JBKdMC&h+M�S.')end end
if b.person.traits and b.person.traits.record then return nil,c('�W�����+M�SE���.')end
return cv,G,math.ceil(G*0.0075)end
function q.buyOnCredit(...)return(e.F[3054]or e.cold(3054,function()return q,b,m,o end))(...)end
local function hJ(S,j)local Z,A
for G,f in ipairs(b.Biz.firms)do local k=b.Biz.liquidationValue(f);if not f.illegal and k>(A or 0)then Z,A=G,k end end
if not Z then return end
local aw,a=b.Biz.firms[Z].name,b.person
b.Biz.closeAndSellFirm(Z)
q.payLoan(S,N(a.cash,S.principal+S.accruedInt))if j then j.stopReason=c('Б�*HJ BXA�CSf')..aw..'.'end
end
function q.garnish(al)local dS=0
for J,S in ipairs(q.loans)do
if S.principal>0 and(S.stage or 0)>=3 then
local k=N(P(al/4),math.ceil(S.principal+S.accruedInt))if k>0 then
local y=N(S.accruedInt,k)S.accruedInt=b6(S.accruedInt-y)S.principal=o(0,b6(S.principal-(k-y)))dS=dS+k
end
break
end
end
return dS
end
function q.takeLoan(...)return(e.F[3055]or e.cold(3055,function()return e,q,c,b,m,P,o,b6 end))(...)end
function q.arrestChance(di,f0)local hS=di and di.d and di.d.safe or 5
local M=b.Odds and b.person and b.person.stats and(b.Odds.s(4)-5)*3+(b.Odds.s(6)-5)*2+(b.Odds.s(3)-5)*2 or 0
return L((f0 or 18)+hS*6-M,5,95)end
function q.mercy(dE)return b.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{P(b.Odds.fame(dE.cid)/5),{' '}},{dE.hasLawyer and 22 or 0,{''}},{dE.speech or 0,{' '}},{b.Odds.has('law')and 15 or 0,{'=&CsuV'}},{-7*N(4,b.Prison and b.Prison.terms or 0),{'�CH�'}}},2,75)
end
function q.commitTheft(...)return(e.F[3056]or e.cold(3056,function()return e,q,D,c,b,m,L,o end))(...)end
local d7={
hunger={'УL Y�X~'},illness={'УL Y�X�&'},exhaustion={'�C�LJEe'},age={'УL Y DHD'},violence={'��P d^@S'},road={'��P@e'},
heart={'УL YWL�'},tb={'УL Y�L��s'},ulcer={'У  '},tumor={'У  '},sugar={'УL Y@N'},side={'УL Y U�M'},
verdict={'��*EzVjW�'},work={'���OY'},crash={'��P �z'},crime={'�� Y ��OMS'},luck={'��*ESKW]D'},fire={'��*A�Cs'},river={'��Fd �T'},
food={'УLFYOpIzi'},rabies={'УL Y�UD�'},fall={'��FW��'},bone={'УLFK�pI��'},}function q.epitaph()local a=b.person
local i=d7[a.deathCause or'exhaustion']or d7.exhaustion
local dx=c(i[1],i[2])if b.ru and a.sex==2 then dx=dx:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла '):gsub('^Казнён','Казнена')end
return dx..', '..m.shortPlace(b.hero)..', '..l.age(a)..c(' .')
end
function q.lifeSummary()local a=b.person
local E={}local dw,Z=0,nil
dw=b.Items and#b.Items.allProps()or 0
for J,i in ipairs(D.contacts)do if not Z or(i.trust or 0)>Z.trust then Z=i end end
E[#E+1]=c('�HME f')..P((b.elapsed or 0)/365)..c(' . ')..((b.elapsed or 0)%365)..c('@GТ�VhDf')..(a.weeksExp or 0)..c(' .')
E[#E+1]=c('�DJ�f')..b.dollars(a.cash)..(dw>0 and(c('F^Vf')..dw)or'')..((b.Biz and#b.Biz.firms>0)and(c('F+z�f')..#b.Biz.firms)or'')..'.'local b7,ap=0,0
for n,A in pairs(a.crafts or{})do if A>ap then b7,ap=n,A end end
if ap>0 then E[#E+1]=c('ЛCt�f')..l.craftName(b7)..' '..ap..'/100.'end
if Z and Z.trust>=30 then E[#E+1]=c('�^Mq�Nf')..Z.name..'.'end
if b.Past then
local ak={}for y=2,#b.Past.life do local T=b.Past.life[y];if T[4]then ak[#ak+1]=T[2]..': '..T[3]end end
for y=o(1,#ak-2),#ak do E[#E+1]=ak[y]end
end
if b.Story and b.Story.epitaphLine then local M=b.Story.epitaphLine();if M then E[#E+1]=M end end
return E
end
function q.checkDeathBio()local a=b.person
if a and not a.alive and not q.bioSaved then
q.bioSaved=true
if b.Jobs and b.Jobs.current then b.Jobs.current=nil;a.job=nil end
local iq=l.birthYear(a)..'–'..b.year
local ey=q.epitaph()local gX=table.concat(l.bioLines(a),'\n')..'\n'..table.concat(q.lifeSummary(),'\n')..'\n'..ey
if aV then aV.saveCompletedBio(a.name,iq,ey,gX)end
b.dirty=true
b.screen='bio_end'end
end
local function hC(a,j)if q.recovery then
q.recovery.daysLeft=q.recovery.daysLeft-1
l.heal(a,3)if q.recovery.daysLeft<=0 then
a.illness=0
q.recovery=nil
end
end
local aR=q.course
local cB=b.weekday()if aR and cB>=2 and cB<=4 and q.prisonDays<=0 then
if(b.hour or 16)<18 and a.energy>=14 and m.S(b.hero)==aR.cid then
a.energy=o(0,a.energy-10)aR.classesDone=aR.classesDone+1
if aR.classesDone>=aR.classesNeed then eI(aR,j)end
else
aR.missed=(aR.missed or 0)+1
end
end
local gk=m.C(b.hero)for J,S in ipairs(q.loans)do
if S.principal>0 then
q.accrueLoanDays(S,1)if(b.elapsed or 0)>=S.nextDueDay then
S.nextDueDay=(b.elapsed or 0)+7
if a.cash>=S.weeklyPay then
q.payLoan(S,N(S.principal+S.accruedInt,S.weeklyPay))
else
local hr=gk==S.country
S.stage=(S.stage or 0)+1
if S.stage>=4 and S.kind=='biz'then hJ(S,j)elseif S.stage==1 and j then
j.stopReason=c('�HHU*Q�*E+Mf$')..S.weeklyPay..'.'elseif S.stage==3 and j then
j.stopReason=c('Б��N�L�N�IJV�.')elseif S.stage==4 and j then
j.stopReason=c('�]CUCET&AX')elseif S.stage>=5 and hr and S.kind~='family'and q.countryLaw(S.country).debtArrest and q.prisonDays==0 then
q.prisonDays=7;S.stage=2
if b.Prison then b.Prison.enter(7)end
if j then j.stopReason=c('А� BpKUCUWBEX (7@.)')end
end
end
end
end
end
if q.prisonDays>0 then b.Code.day(a,j);if not a.alive then return end
else q.hearing(a,j)end
if q.prisonDays>0 then
q.prisonDays=q.prisonDays-1
q.servedDays=(q.servedDays or 0)+1
a.stress=L((a.stress or 0)+2,0,100)if q.prisonDays==0 then
b.log(c('�'),c('�H �uUF��y~�'))
if j then j.stopReason=c('�H �uUF��y~�')end
end
end
q.checkDeathBio()end
local function gA(...)return(e.F[3057]or e.cold(3057,function()return e,q,l,c,b,m,o end))(...)end
local function hG(t)return string.format('%.1f%%',t*100)end
local function dp(...)return(e.F[3058]or e.cold(3058,function()return e,q,l,D,c,b,m,P,eI,o,N,hG end))(...)end
local function gv()local a=b.person
if not a then b.screen='start';return end
b.header(c('ЖI�uU'))b.bold(16,92,a.name,448,30)b.text(16,134,l.birthYear(a)..'–'..b.year,448,22)local B=b.wrap((q.epitaph()..'.'):gsub('%.%.$','.')..(a.deathNote and' '..a.deathNote or''),172,444,26)+8
b.line(14,B,466,B);B=B+10
for J,M in ipairs(q.lifeSummary())do B=b.wrap(M,B,444,26)+8 end
local eT=l.bioLines(a)local eO=b.Family and#b.Family.next()or 0
for y=1,#eT do if B<(eO>0 and 420 or 500)then B=b.wrap(eT[y],B,444,22,2)+6 end end
if eO>0 then b.btn(8,496,464,64,c('�HXMfwJ?'),b.go('heir'))end
b.btn(8,568,464,64,c('��V� '),function()b.inGame=false;b.Guide.newGame()end)b.btn(8,640,228,58,c('� '),b.go('obit'))b.btn(244,640,228,58,c('ЗJ��Oф'),function()b.inGame=false;b.open('roster',3)end)
b.btn(8,706,464,58,c('�B��hэO'),function()b.inGame=false;b.screen='start'end)end
function q.pack()local i=q.course
local gj=i and table.concat({i.targetEdu,i.cid,au(i.name),i.classesNeed,i.classesDone,i.missed,i.sponsored and 1 or 0},':')or''
local ad={}for J,ab in ipairs(q.loans)do
ad[#ad+1]=table.concat({ab.id,ab.country,string.format('%.2f',ab.principal),string.format('%.4f',ab.rate),string.format('%.2f',ab.accruedInt),ab.weeklyPay,ab.nextDueDay,ab.stage,ab.kind},':')end
return q.prisonDays..'|'..gj..'|'..table.concat(ad,',')
end
function q.unpack(V)q.course,q.loans,q.legalCase,q.recovery,q.prisonDays,q.bioSaved=nil,{},nil,nil,0,false
q.bond,q.charityDay,q.lastSelfStudyDay,q.visitDay,q.servedDays=nil,-99,-1,nil,0
if not V or V==''then return end
local hH,dk,hi=V:match('^(%d+)|([^|]*)|(.*)$')q.prisonDays=tonumber(hH)or 0
if dk and dk~=''then
local fq,g,a_,gb,f6,hp,h0=dk:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if fq then
q.course={targetEdu=tonumber(fq),cid=tonumber(g),name=ax(a_),classesNeed=tonumber(gb),classesDone=tonumber(f6),missed=tonumber(hp),sponsored=h0=='1'}
end
end
for aN in(hi or''):gmatch('[^,]+')do
local R,gc,bN,hP,fW,im,dH,ar,g9=aN:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if R then
q.loans[#q.loans+1]={id=tonumber(R),country=tonumber(gc),principal=tonumber(bN),rate=tonumber(hP),
accruedInt=tonumber(fW),weeklyPay=tonumber(im),nextDueDay=tonumber(dH),stage=tonumber(ar),kind=g9}end
end
end
b.EduLaw=q
e.reg('edu_law',{countryLaw=q.countryLaw,arrestChance=q.arrestChance,accrueLoanDays=q.accrueLoanDays,payLoan=q.payLoan,
checkDeathBio=q.checkDeathBio,day_step=hC,week_end=function()local K=q.bond
if K and b.Jobs and b.Jobs.current then
K.weeks=K.weeks-1
if K.weeks<=0 then q.bond=nil end
end
end,extra=function()local i=q.course
return{lc=q.legalCase,rec=q.recovery,bond=q.bond,ch=q.charityDay,st=q.lastSelfStudyDay,
v=q.visitDay,sd=q.servedDays,bio=q.bioSaved,fee=i and i.fee}end,setExtra=function(k)q.legalCase,q.recovery,q.bond=k.lc,k.rec,k.bond
q.charityDay,q.lastSelfStudyDay,q.visitDay,q.servedDays=k.ch or-99,k.st or-1,k.v,k.sd or 0
q.bioSaved=k.bio or false
if q.course then q.course.fee=k.fee or 40 end
end,pack=q.pack,unpack=q.unpack,deal_cards=function(am)for J,ab in ipairs(q.loans)do
if ab.principal>0 then
am[#am+1]={c('�: ')..b.dollars(math.ceil(ab.principal+ab.accruedInt)),function()b.open('bank',1)end}
break
end
end
if q.course then
am[#am+1]={c('У�: ')..q.course.classesDone..'/'..q.course.classesNeed,function()b.open('edu_law',1)end}end
if q.legalCase then
am[#am+1]={c('�  ')..o(0,q.legalCase.dueDay-(b.elapsed or 0))..c(' .: ')..q.legalCase.charge,function()b.open('law',1)end}
end
end,screens={clinic=gA,edu_law=function()dp(1)end,bank=function()dp(2)end,law=function()dp(3)end,bio_end=gv,},})
end
do
local b=e.V
local P,N,o,z,L=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c,au,ax=b.L,b.esc,b.unesc
local m,Y=b.World,b.Civic
local aA={{1,'Рыночный ларёк','Market stall',180,1,50,3,5,25,12,5,0,false},
{2,'Магазин','Retail shop',6500,2,45,4,7.5,45,18,8,1,false},{3,'Мастерская','Craft workshop',12000,6,30,5,10,70,28,18,4,false},{4,'Фабрика','Factory',200000,40,48,6,10,800,280,180,30,false},{5,'Промышленный завод','Industrial plant',2200000,240,70,7,11,6400,2200,1400,200,false},
{6,'Подпольный тотализатор','Underground bookie',700,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',1500,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',2900,6,50,3,8,70,20,24,4,true},{9,'Универмаг','Department store',400000,20,45,4,8,1300,400,280,60,false},
}local c9={1,1,2,10,40,1,1,2,10}local c5={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},
3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},
1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},
4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing','Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},
8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto','Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},
6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},}local fH={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,
[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,}local cH={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},
}local fO={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}local fN={}local v={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=aA,SIZE=c9,
}function v.size(f)return c9[f.fmt]or 1 end
function v.start(eH)local H=aA[eH]local G=H[5]*H[6]*H[7]*(eH==9 and 4 or 1)+H[12]*34+20
local M=G>=10000 and 1000 or G>=1000 and 100 or 10
return z(G/M)*M
end
function v.debtLimit(f)return f.illegal and 55 or o(55,z(v.start(f.fmt)*0.4))end
function v.retail(f)return f.fmt<=2 or f.fmt==9 end
local function bu(f)return b.Plant and b.Plant.has(f)end
function v.branchDef(cd)return c5[cd or 1]or c5[1]end
function v.branchName(cd)local K=v.branchDef(cd);return c(K[2],K[3])end
function v.rawName(cd)local K=v.branchDef(cd);return c(K[4],K[5])end
function v.activeProductsLine(f)if f.illegal then return c('ТU�hye')end
if bu(f)then return b.Plant.line(f)end
local K=v.branchDef(f.prof or 1)local aG=b.ru and K[6]or K[7]local W=L(f.level or 1,1,3)local E={}for y=1,W do E[#E+1]=aG[y]end
return table.concat(E,' + ')end
function v.nextWorkshopProduct(f)local K=v.branchDef(f.prof or 1)local aG=b.ru and K[6]or K[7]local cr=(f.level or 1)+1
return aG[cr]or c('М~L&s� �&')end
function v.optimalStaff(f)if bu(f)then return b.Plant.stats(f).slots end
local H=aA[f.fmt]or aA[1]return o(1,H[5]*(f.level or 1))end
function v.weekNeed(f)if bu(f)then return P(b.Plant.stats(f).cap)end
return v.optimalStaff(f)*aA[f.fmt][6]end
function v.workerWeeklyWage(f)local d=m.Cities()[f.cid]return L(z((Y.meanWeeklyWage(d)or 34)*0.68),14,60)
end
function v.cityProducesBranch(...)return(e.F[3059]or e.cold(3059,function()return v,c,m,N end))(...)end
function v.scanSupplyChain(...)return(e.F[3060]or e.cold(3060,function()return v,m end))(...)end
function v.effectiveSupplyCosts(f)
local F,K,i=v.supplyBase(f)if bu(f)then F=o(1,z(F*b.Plant.stats(f).raw*10)/10)end
return F,K,i
end
function v.supplyBase(...)return(e.F[3061]or e.cold(3061,function()return v,aA,c,cH,c9,b,m,o,z end))(...)end
function v.hasFirmIn(g)for J,f in ipairs(v.firms)do if f.cid==g and f.cond>0 then return true end end
return false
end
function v.raidRiskPct(f)if not f or not f.illegal or f.conserved or f.cond<=0 then return 0 end
return(b.Ward.raid(f))end
function v.listManagerCandidates(g,f)local ak=(f and v.size(f)or 1)^0.6
local E={}for bC=1,3 do
local cp=cH[bC]local a_=Y.mayor({originId=g*19+bC*11})E[bC]={tier=bC,name=a_,role=c(cp[2],cp[3]),exp=cp[4],salary=z(cp[5]*ak),maxShops=cp[8],
}end
return E
end
function v.hireManager(f,aE)if not f then return false end
return e.tx(function()if not aE then
f.hasManager=false;f.mgrTier=0;f.mgrName='';f.mgrPay=0
else
f.hasManager=true;f.mgrTier=aE.tier;f.mgrName=aE.name;f.mgrPay=aE.salary
b.log(c('�'),c('� �'..f.name..'�  �� '..aE.name..' ( '..aE.exp..', $'..aE.salary..'/).'))end
return true
end)end
function v.openNew(...)return(e.F[3062]or e.cold(3062,function()return e,v,aA,c,b,m,L,o,z end))(...)end
function v.acquireExisting(...)return(e.F[3063]or e.cold(3063,function()return e,v,Y,aA,fH,c,b,m,o,z end))(...)end
function v.upgradeCost(f)local H=aA[f.fmt]or aA[1]return z(H[4]*0.60*(f.level or 1))
end
function v.upgradeFirm(...)return(e.F[3064]or e.cold(3064,function()return e,v,c,b,bu,N end))(...)end
function v.liquidationValue(f)if not f then return 0 end
local H=aA[f.fmt]or aA[1]local gQ=z(H[4]*(1+((f.level or 1)-1)*0.4)*(o(0,f.cond)/10.0)*0.55)local h3=z((f.stock or 0)*(f.unitCost or 2)*0.8)return o(0,(f.cash or 0)+h3+gQ)
end
function v.closeAndSellFirm(...)return(e.F[3065]or e.cold(3065,function()return e,v,c,b,L,o end))(...)end
function v.transferCash(f,bG)local a=b.person
if not f or not a or bG==0 then return false end
if bG>0 and a.cash<bG then return false,c('�CQN@U�P�S')end
if bG<0 and f.cash<(-bG)then return false,c('� TCSBUCэW')end
return e.tx(function()a.cash=a.cash-bG
f.cash=f.cash+bG
return true
end)end
function v.buyBatch(f,bO)
if not f or f.cond<=0 or bO<=0 then return false end
local fu=(f.supplyMode or 0)==0 and f.unitCost or select(1,v.effectiveSupplyCosts(f))local aX=z(bO*fu)if f.cash<aX then return false,c('�� TC')..b.dollars(aX)end
return e.tx(function()f.cash=f.cash-aX
f.unitCost=fu
f.stock=(f.stock or 0)+bO
return true
end)end
function v.payFrom(f,bi)local a=b.person
local F=L(f.cash,0,bi);f.cash=f.cash-F;bi=bi-F
local K=L(a.cash,0,bi);a.cash=a.cash-K;bi=bi-K
f.cash=f.cash-bi
end
local df
local function hl(...)return(e.F[3066]or e.cold(3066,function()return v,cH,b,df,bu,z end))(...)end
df=function(...)return(e.F[3067]or e.cold(3067,function()return e,v,c,b,o end))(...)end
function v.bankrupt(f,j)f.cond=0;f.stock=0;f.conserved=true
f.lastEvent=c('� �'..f.name..'� .')b.log(c('Б�HD�'),f.lastEvent)
if j then j.stopReason=f.lastEvent end
end
function v.reopen(f)return 30*v.size(f)end
function v.setConserved(f,hB)local a=b.person
if hB then return e.tx(function()f.conserved=true;f.rest=0;f.lastEvent=c('�SEieUfO~VRN.');return true end)end
if f.cond<2 then return false,c('�=JBtufyjV&COM.')end
local i=v.reopen(f)if a.cash<i then return false,c('� ')..b.dollars(i)..'.'end
return e.tx(function()a.cash=a.cash-i;f.conserved=false;f.lastEvent=c('�SEVBY�.');return true end)
end
function v.repairCost(f)return o(8,z((aA[f.fmt]or aA[1])[4]*0.05))end
function v.repair(f)local a,i=b.person,v.repairCost(f)if f.cond>=10 then return false,c('�jV&Cr�')end
if a.cash+o(0,f.cash)<i then return false,c('� ')..b.dollars(i)end
return e.tx(function()v.payFrom(f,i);f.cond=N(10,f.cond+2);return true end)end
function v.stepFirmWeek(...)return(e.F[3068]or e.cold(3068,function()return v,aA,c,cH,b,m,bu,P,o,hl,N,z end))(...)end
function v.equity(f)return(f.cash or 0)+(f.stock or 0)*(f.unitCost or 0)end
function v.getOwnedOverride(g,n,ie)for J,f in ipairs(v.firms)do
if f.cid==g and f.acqK==n and f.acqU==ie and f.cond>0 then
return{annualSales=(f.lastSales or 0)*312,condition=f.cond}
end
end
return nil
end
function v.getNewFirmsCityDelta(g,ge)local dq,dr=0,0
for J,f in ipairs(v.firms)do
if f.cid==g and f.acqK==0 and not f.illegal and not f.conserved and f.cond>0 then
local ed=(f.lastSales or 0)*312
dq=dq+ed
dr=dr+P(ed*(ge or 5)/100)end
end
return dq,dr
end
local function fs(a7)return function()local dJ,_=a7();b.err=not dJ and _ or nil end end
local function gz(...)return(e.F[3069]or e.cold(3069,function()return e,c5,v,aA,c,fN,fO,b,m,bu,L,P,o,N,z,fs end))(...)end
function v.credit(...)return(e.F[3070]or e.cold(3070,function()return e,c,b end))(...)end
local function gy(...)return(e.F[3071]or e.cold(3071,function()return v,c,b end))(...)end
local function gw(...)return(e.F[4001]or e.cold(4001,function()return e,v,c,b,o,z,fs end))(...)end
local function gx()local aF=v.pendingEvent
if not aF then b.screen=#v.firms>0 and'business'or'place';return end
b.header(aF.title)local B=b.wrap(aF.desc,80,444,26)for y,ct in ipairs(aF.opts)do
b.btn(8,o(230,B+22)+(y-1)*84,464,74,ct[1],function()ct[2]()if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then b.screen='week_report'else b.screen='place'end
end)end
end
function v.grow(f)local H,a1=aA[f.fmt]or aA[1],v.size(f)
f.unitCost,f.sellPrice,f.delivery,f.upkeep=H[7],H[8],H[10],H[11]if f.rent>0 then f.rent=H[9]end
f.workers,f.stock,f.cash,f.mgrPay=f.workers*a1,f.stock*a1,f.cash*a1,z((f.mgrPay or 0)*a1^0.6)f.lastSales,f.lastProfit,f.reserve=f.lastSales*a1,f.lastProfit*a1,v.start(f.fmt)
end
function v.pack()local E={}for J,f in ipairs(v.firms)do
E[#E+1]=table.concat({f.id,f.cid,f.fmt,au(f.name),f.cash,f.stock,f.unitCost,f.sellPrice,f.rent,f.delivery,f.upkeep,f.taxPct,f.workers,f.hasManager and 1 or 0,f.conserved and 1 or 0,f.cond,f.acqK,f.acqU,f.lastSales,f.lastProfit,
f.level or 1,f.illegal and 1 or 0,f.prof or 1,f.priceMode or 2,f.supplyMode or 1,f.mgrTier or 0,au(f.mgrName or''),f.mgrPay or 0,f.autoDiv and 1 or 0,f.reserve or v.start(f.fmt)},':')end
return v.nextId..'|'..table.concat(E,';')end
function v.unpack(V)v.firms,v.nextId,v.pendingEvent={},1,nil
if not V or V==''then return end
local hw,du=V:match('^(%d+)|(.*)$')v.nextId=tonumber(hw)or 1
for aN in(du or''):gmatch('[^;]+')do
local a={}for k in(aN..':'):gmatch('([^:]*):')do a[#a+1]=k end
if#a>=20 then
v.firms[#v.firms+1]={id=tonumber(a[1]),cid=tonumber(a[2]),fmt=tonumber(a[3]),name=ax(a[4]),
cash=tonumber(a[5]),stock=tonumber(a[6]),unitCost=tonumber(a[7]),sellPrice=tonumber(a[8]),rent=tonumber(a[9]),delivery=tonumber(a[10]),upkeep=tonumber(a[11]),taxPct=tonumber(a[12]),workers=tonumber(a[13]),hasManager=a[14]=='1',conserved=a[15]=='1',
cond=tonumber(a[16]),acqK=tonumber(a[17]),acqU=tonumber(a[18]),lastSales=tonumber(a[19]),lastProfit=tonumber(a[20]),level=tonumber(a[21])or 1,illegal=a[22]=='1',prof=tonumber(a[23])or 1,priceMode=tonumber(a[24])or 2,supplyMode=tonumber(a[25])or 1,
mgrTier=tonumber(a[26])or 0,mgrName=ax(a[27]or''),mgrPay=tonumber(a[28])or 0,autoDiv=a[29]=='1',reserve=tonumber(a[30]),lastEvent='',}end
end
end
b.Biz=v
e.reg('business',{hasFirmIn=v.hasFirmIn,stepFirmWeek=v.stepFirmWeek,upgradeFirm=v.upgradeFirm,
scanSupplyChain=v.scanSupplyChain,getOwnedOverride=v.getOwnedOverride,getNewFirmsCityDelta=v.getNewFirmsCityDelta,week_end=function(J,j)for J,f in ipairs(v.firms)do v.stepFirmWeek(f,nil,j)end
end,extra=function()local ez={}for J,f in ipairs(v.firms)do ez[f.id]={b=f.boost,i=f.idle,r=f.rest,w=f.wear,e=f.lastEvent,d=f.deal,a=f.age}end
local aF=v.pendingEvent
return{z=1,f=ez,ek=aF and aF.kind,ef=aF and aF.firmId,sel=v.selIdx}end,setExtra=function(k)v.selIdx=k.sel or 1
for J,f in ipairs(v.firms)do
if not k.z then v.grow(f)end
local F=k.f and k.f[f.id]if F then f.boost,f.idle,f.rest,f.wear,f.lastEvent,f.deal,f.age=F.b,F.i,F.r,F.w,F.e or'',F.d,F.a end
if k.ek and f.id==k.ef then v.pendingEvent=df(f,k.ek);v.pendingEvent.kind=k.ek end
end
end,pack=v.pack,unpack=v.unpack,deal_cards=function(am)if#v.firms>0 then
local f=v.firms[1]am[#am+1]={f.name..': '..c(' ')..b.dollars(f.cash)..' ('..(f.lastProfit>=0 and'+'or'')..b.dollars(f.lastProfit)..c('  .)'),
function()b.open('business',1)end}end
end,screens={business=gz,biz_mgr=gy,biz_cash=gw,biz_event=gx,},})
end

end