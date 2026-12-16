local p=L17
do
local b=p.V
local Y,_,A,z,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,aL,aP=b.L,b.esc,b.unesc
local E=b.World
local w={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function eo(ev)
if not ev then return''end
local C={}for i,y in pairs(ev)do
C[#C+1]=table.concat({aL(i),aL(tostring(y.val or'')),y.obsDay or 0,y.gotDay or 0,aL(y.src or''),y.conf or 1,aL(tostring(y.oldVal or'')),y.oldDay or 0},'~')end
return table.concat(C,'\n')end
local function fc(ac)
local C={}if not ac or ac==''then return C end
for fK in ac:gmatch('[^\n]+')do
local a={}for aO in(fK..'~'):gmatch('([^~]*)~')do a[#a+1]=aO end
if a[1]and a[1]~=''then
C[aP(a[1])]={val=aP(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=aP(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and aP(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return C
end
function w.ensureCity(f)if not f or f<=0 then return nil end
if w.activeCid==f and w.facts[f]then return w.facts[f]end
if w.activeCid and w.facts[w.activeCid]and b.Store then
b.Store.writeCityNotes(w.activeCid,eo(w.facts[w.activeCid]))w.facts[w.activeCid]=nil
end
w.activeCid=f
local ac=b.Store and b.Store.readCityNotes(f)or nil
w.facts[f]=fc(ac)return w.facts[f]end
function w.record(f,cO,dx,gj,e7,cg)local bN=w.ensureCity(f)if not bN then return end
local al=bN[cO]local dM=e7 and 2 or 1
local ee=b.elapsed or 0
cg=cg or ee
if al then
if al.conf==2 and dM<2 and cg<=al.obsDay then
al.oldVal=tostring(dx);al.oldDay=cg
return
end
if tostring(al.val)~=tostring(dx)then
al.oldVal=al.val;al.oldDay=al.obsDay
end
end
bN[cO]={val=tostring(dx),obsDay=cg,gotDay=ee,
src=gj or c(false,'in person'),conf=dM,oldVal=al and al.oldVal or nil,oldDay=al and al.oldDay or 0,}b.dirty=true
end
function w.get(f,cO)local bN=w.ensureCity(f)return bN and bN[cO]or nil
end
function w.isStale(dT,bz)if not dT then return true end
local V=(b.elapsed or 0)-(dT.obsDay or 0)local fJ=bz=='vacancy'and p.cfg.vacancyFreshDays or bz=='price'and p.cfg.priceFreshDays or 30
return V>fJ
end
function w.onArrive(f)if not f or f<=0 then return end
if not w.visited[f]then w.visited[f]=b.elapsed or 0 end
w.seenDay[f]=b.elapsed or 0
w.ensureCity(f)end
function w.level(f)local d=f and E.Cities()[f]if not d then return 0 end
if w.visited[f]or E.S(b.hero)==f or(b.year or 1932)>=1990 then return 2 end
if w.seenDay[f]or(b.year or 1932)>=1920 then return 1 end
if d.country==E.C(b.hero)or(d.pop or 0)>=18000 or(d.class or 1)>=3 then return 1 end
local ct=E.Countries()if ct[d.country]and ct[d.country].cap==f then return 1 end
if b.hero and d.cells and d.cells[1]then
local fB,fC=E.xy(b.hero);local b6,b7=E.xy(d.cells[1])
if(math.abs(fB-b6)+math.abs(fC-b7))<=20 then return 1 end
end
return 0
end
function w.approxPop(d,ay)if not d or d.ghost then return c(false,'deserted')end
local a=d.pop or 0
if(ay or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..c(false,'M')end
if a>=1000 then
local i=z(a/100)/10
local J=(i==Y(i))and tostring(Y(i))or string.format('%.1f',i)return J..c(false,'k')end
return a..c(false,' pop.')elseif ay==1 then
if a>=1000000 then return'~'..z(a/1000000)..c(false,'M')elseif a>=90000 then return'~'..(z(a/10000)*10)..c(false,'k')
elseif a>=10000 then return'~'..(z(a/5000)*5)..c(false,'k')elseif a>=1500 then return'~'..A(2,z(a/1000))..c(false,'k')else return c(false,'<1.5k')end
end
return a>=15000 and c(false,'large')or c(false,'small')end
function w.publicSummary(f)
local d=f and E.Cities()[f]if not d then return nil end
local av=b.Civic
local ay=w.level(f)local ci=w.approxPop(d,ay)local aw=av and av.econState and av.econState(d)or{id='stable',tag=c(false,'Normal'),desc=''}local d7=d.ghost and c(false,'Ruins')or d.class==1 and c(false,'Village')or c(false,'City')
local fx=d.ghost and c(false,'Ruins')or d.class==1 and c(false,'Village')or d.class>=3 and c(false,'Major city')or c(false,'Town')if d.ghost then
return{lvl=ay,popStr=ci,econTag=aw.tag,mapSub=d7..' · '..ci,lines={c(false,'Once inhabited, the settlement now stands deserted.'),
c(false,'Clinics, shops and schools are closed.'),}}end
local d1=d.services and d.services[3]and d.services[3].open>0
local d4=d.services and d.services[2]and d.services[2].open>0
local d0=(d.class or 1)>=2
local fy=d.services and d.services[1]and d.services[1].open>0
local a9={}if d1 then a9[#a9+1]=c(false,'Clinic')end
if d4 then a9[#a9+1]=c(false,'Uni')elseif d0 then a9[#a9+1]=c(false,'College')end
if d.station then a9[#a9+1]=c(false,'Rail')end
local bH=av and av.meanWeeklyWage and av.meanWeeklyWage(d)or 28
local eV=z(bH*(aw.mult or 1.0))local fL=fx..' ('..ci..c(false,' pop.). ')..(aw.desc or'')..(ay>=1 and(c(false,' Avg pay: ~$')..eV..c(false,'/wk.'))or'')local fe=d1 and c(false,'Healthcare: hospital is open with doctors on duty.')
or(d.services and d.services[3])and c(false,'Healthcare: local hospital is currently closed.')or c(false,'Healthcare: no hospital here — locals travel to nearby towns.')
local fo=d4 and c(false,'Education: has school, college, and a University!')or d0 and c(false,'Education: school and trade college open (no University).')
or fy and c(false,'Education: local school only.')or c(false,'Education: no schools or colleges here.')local fE=(d.now or 0)>0 and(c(false,'Industry: ')..E.product(d,1)..((d.now or 0)>1 and(', '..E.product(d,2))or''))
or c(false,'Economy: small shops and local farms')local dv=d.air and c(false,' · Rail & airport')or d.station and c(false,' · Rail station')or c(false,' · Road access')
if b.Prison and b.Prison.has(f)then dv=dv..c(false,' · Prison')end
return{lvl=ay,popStr=ci,econTag=aw.tag,badge=table.concat(a9,' · '),mapSub=d7..' · '..ci..' · '..aw.tag,lines={fL,fe,fo,fE..dv},
}end
function w.verbalThemes(d)if not d then return{}end
if d.ghost then
local aN=c(false,'Streets stand empty, shutters nailed shut.')return{{c(false,'Cleanliness'),aN},{c(false,'Health & care'),c(false,'No one left to treat the sick.')},
{c(false,'Comfort'),c(false,'All public utilities have stopped.')},{c(false,'Safety'),c(false,'No patrols; houses stand abandoned.')},}end
local j=d.d
local e3=j.clean>=8 and c(false,'Streets and yards are tidy; water runs steadily.')
or j.clean>=5 and c(false,'Main streets are clean, though water cuts happen in the evening.')or c(false,'Trash piles up by houses and locals complain about unsafe water.')
local gi=(d.risk or 50)>=58 and c(false,'Many people cough in queues. ')or c(false,'Passers-by look healthy. ')local ff=not d.services[3]and c(false,'There is no hospital in this settlement.')
or d.services[3].open==0 and c(false,'The local hospital is closed.')or j.care>=7 and c(false,'Locals praise the doctors; admissions are open.')or c(false,'Doctors see patients, but the queue stretches outside.')
local dE=z((j.clean+j.care+j.safe)/3)local e6=dE>=7 and c(false,'Overall living feels comfortable. ')or dE>=5 and c(false,'Daily life is modest but manageable. ')or c(false,'Life here is rough and services struggle. ')
local f5=(d.power or 0)>=65 and c(false,'Power runs without outages.')or c(false,'Evening outages are common.')local d3=d.services[4]and d.services[4].open>0
local cN
if j.safe>=8 then
cN=d3 and c(false,'A patrol watches the square; evenings are calm.')
or c(false,'Evenings on the streets are quiet and calm.')elseif j.crimes>0 then
cN=(d3 and c(false,'Patrols are rare; ')or c(false,'There is no police post here; '))..c(false,'at the market people warn to watch your pockets.')
else
cN=c(false,'The mood is cautious, though no thefts are reported.')end
return{{c(false,'Cleanliness'),e3},{c(false,'Health & care'),gi..ff},{c(false,'Comfort'),e6..f5},
{c(false,'Safety'),cN},}end
function w.addContact(an,cL,f,ey)for K,g in ipairs(w.contacts)do
if g.name==an and g.cid==f then
g.trust=F((g.trust or 50)+(ey or 0),0,100)b.dirty=true
return g
end
end
local aW={id=#w.contacts+1,name=an,role=cL,cid=f,trust=F(14+(ey or 0),0,100)}
w.contacts[#w.contacts+1]=aW
b.dirty=true
return aW
end
function w.cityScale(d)if not d or d.ghost or not d.d then return{}end
local av,j,dr=b.Civic,d.d,d.services or{}local function ao(i)return dr[i]~=nil and dr[i].open>0 end
local function cp(B,t,H,g,P)return B>=8 and t or B>=6 and H or B>=4 and g or P end
local aw=av.econState(d)local ck=b.Items and b.Items.weeklyRoomRent and b.Items.weeklyRoomRent(d)or 8
local bH=z((av.meanWeeklyWage(d)or 25)*(aw.mult or 1))local C={}local function aa(...)local s={...}if b.Story and b.Story.whyTown then s[5]=s[5]..b.Story.whyTown(d.id or E.S(d.cells[1]),s[1])end
C[#C+1]=s
end
aa('clean',c(false,'Cleanliness'),F(j.clean,1,10),cp(j.clean,c(false,'tidy streets, clean water'),c(false,'mostly clean'),c(false,'rubbish and water cuts'),c(false,'dirty, better boil the water')),
c(false,'Water ')..z(d.water or 0)..c(false,'%, sewage ')..z(d.sewer or 0)..c(false,'%, rubbish removal ')..z(d.waste or 0)..'%.'..((d.now or 0)>=2 and c(false,' Factories smoke.')or''),j.clean<=3 and c(false,'You fall ill noticeably more often.')or c(false,'No harm to your health.'),
{{c(false,'Housing'),'housing'},{c(false,'Town Hall'),'politics'}})local c1=ao(3)and F(j.care,1,10)or _(3,F(j.care,1,10))aa('care',c(false,'Medicine'),c1,not dr[3]and c(false,'no hospital here')or not ao(3)and c(false,'the hospital is closed')
or cp(c1,c(false,'good doctors, no queues'),c(false,'open every day'),c(false,'queues from dawn'),c(false,'almost never any room')),ao(3)and(c(false,'Doctors in town: ')..(j.doctors or 0)..'.')or c(false,'People go to other towns for treatment.'),
c1<=3 and c(false,'Illness is dangerous here: keep medicine in your bag.')or c(false,'A visit costs from $6; once a week there is a free queue.'),{{c(false,'Clinic'),'clinic'},{c(false,'Buy medicine'),'shop'}})
aa('safe',c(false,'Safety'),F(j.safe,1,10),cp(j.safe,c(false,'calm evenings'),c(false,'rare thefts'),c(false,'watch your pockets'),c(false,'stay home after dark')),
(ao(4)and c(false,'Police are at work. ')or c(false,'No police. '))..c(false,'Incidents a year: ')..b.num(j.crimes or 0)..'.',j.safe>=7 and c(false,'The law is strict: offenders are almost surely caught.')or c(false,'Raids are rarer, but so is help.'),
{{c(false,'Law and court'),'law',1},{c(false,'Town Hall'),'politics'}})local by=aw.id=='boom'and 9 or aw.id=='stable'and 7 or aw.id=='stagnant'and 4 or 2
if bH>=40 then by=by+1 elseif bH<22 then by=by-1 end
by=F(by,1,10)aa('work',c(false,'Work'),by,b.lower(aw.tag)..c(false,', about $')..bH..c(false,' a week'),
aw.desc,(d.now or 0)>0 and(c(false,'Main industry: ')..E.product(d,1)..'.')or c(false,'No factories: shops, farms and workshops.'),{{c(false,'Vacancies'),'jobs',1},{c(false,'Own business'),'business',2}})
local eq=bH>0 and(ck+14)/bH or 1
local aD=F(z(11-eq*12),1,10)aa('price',c(false,'Prices'),aD,cp(aD,c(false,'cheap to live'),c(false,'bearable'),c(false,'dear for a newcomer'),c(false,'hard to afford'))..c(false,', a room $')..ck,
c(false,'A room and plain food take ')..F(z(eq*100),5,200)..c(false,'% of the usual wage.'),c(false,'A dorm bed costs a third less than a room.'),
{{c(false,'Housing'),'housing'},{c(false,'Shops'),'shop'}})local c6=ao(2)and 10 or(d.class or 1)>=2 and 6 or ao(1)and 4 or 1
aa('edu',c(false,'Education'),c6,ao(2)and c(false,'there is a university')or c6==6 and c(false,'school and college')or c6==4 and c(false,'a school only')or c(false,'nowhere to study'),
c(false,'A diploma opens jobs that pay one and a half to two times more.'),ao(2)and c(false,'You can get a degree here.')or c(false,'You will have to travel for a university.'),
{{c(false,'Study'),'edu_law',1},{c(false,'Newspaper'),'press'}})local ea=not d.roadNet or d.roadNet==E.mainNet
local cP=F(1+(ea and 3 or 0)+(d.station and 3 or 0)+(d.air and 2 or 0)+((j.road or 5)>=7 and 1 or 0),1,10)aa('way',c(false,'Transport'),cP,(d.air and c(false,'train, coach, plane'))or(d.station and c(false,'there is a station'))or(ea and c(false,'road and coach only'))or c(false,'hardly any roads'),
c(false,'Road quality ')..(j.road or 5)..'/10.',cP<=4 and c(false,'Leaving is harder: try lifts or your own cart.')or c(false,'Neighbouring towns are easy to reach.'),
{{c(false,'Tickets'),'transit',1},{c(false,'Hitchhike'),'transit',3}})local dL=F(z((j.clean+j.care+j.safe)/3*0.7+(d.power or 50)/100*3),1,10)aa('comf',c(false,'Comfort'),dL,cp(dL,c(false,'pleasant to live in'),c(false,'ordinary life'),c(false,'modest life'),c(false,'life is hard')),
(d.power or 0)>=65 and c(false,'Power runs without outages.')or c(false,'The lights go out in the evenings.'),c(false,'Combines cleanliness, medicine, safety and power.'),
{{c(false,'Go for a walk'),'go_walk'},{c(false,'People'),'place',3}})return C
end
function w.visitedCityIds()local C={}for f in pairs(w.visited)do C[#C+1]=f end
return C
end
function w.pack()if w.activeCid and w.facts[w.activeCid]and b.Store then
b.Store.writeCityNotes(w.activeCid,eo(w.facts[w.activeCid]))end
local dy={}for f,j in pairs(w.visited)do
dy[#dy+1]=f..':'..j..':'..(w.seenDay[f]or j)end
local c2={}for K,g in ipairs(w.contacts)do
c2[#c2+1]=table.concat({aL(g.name),aL(g.role),g.cid,g.trust},':')
end
return table.concat(dy,',')..'|'..table.concat(c2,';')end
function w.unpack(ac)w.visited,w.seenDay,w.facts,w.contacts,w.activeCid={},{},{},{},nil
if not ac or ac==''then return end
local gt,e8=ac:match('^([^|]*)|(.*)$')for dd in(gt or''):gmatch('[^,]+')do
local f,ft,dp=dd:match('^(%d+):(%d+):(%d+)$')if f then f=tonumber(f);w.visited[f]=tonumber(ft);w.seenDay[f]=tonumber(dp)end
end
for dd in(e8 or''):gmatch('[^;]+')do
local bT,f9,f,cP=dd:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if bT then
w.contacts[#w.contacts+1]={id=#w.contacts+1,name=aP(bT),role=aP(f9),cid=tonumber(f),trust=tonumber(cP)}end
end
end
b.Know=w
p.reg('knowledge',w)
end
do
local b=p.V
local Y,_,A,z,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,b2=b.L,b.Ltbl
local E,av,w=b.World,b.Civic,b.Know
local cw={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cv={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local cT={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local cS={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local cV={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local eU={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local G={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function G.friendTier(bn)bn=bn or 10
if bn>=80 then return c(false,'Close friend')
elseif bn>=55 then return c(false,'Friend')elseif bn>=30 then return c(false,'Buddy')elseif bn>=12 then return c(false,'Acquaintance')else return c(false,'Stranger')end
end
function G.findTrust(f,an)for K,g in ipairs(w.contacts)do
if g.cid==f and g.name==an then return g.trust or 15 end
end
return 10
end
function G.bond(bU,B)local g=w.addContact(bU.name,bU.role,bU.cid,0)local bS=bU.cid..':'..bU.name
local dX=G.talkDay[bS]~=(b.elapsed or 0)local ej=g.trust or 14
if dX then
G.talkDay[bS]=b.elapsed or 0
g.trust=F(ej+(b.Story and b.Story.trustGain(b.person,B)or B),0,100)end
if ej<55 and g.trust>=55 then
b.log(c(false,'Friends'),c(false,'A new friend: ')..bU.name..'.')end
return g,dX
end
function G.townPeople(f)
local d=E.Cities()[f]if not d or d.ghost then return{}end
local q,ah=b.Hero,b.Jobs
local c4=b.Under and b.Under.deadNpcs or{}local aB={}for aJ=1,5 do
local bm,a2,bf,eA=f*61+aJ*17,nil,nil,nil
for K=0,4 do
bf=(bm%2==0)local cb=bf and b2(cv,cS,(bm%#cv)+1)
or b2(cw,cT,(bm%#cw)+1)local es=av.mayor({originId=f*13+aJ*7}):match('%S+$')or''a2=cb..' '..es
if bf then
local ef;for K,g in ipairs(w.contacts)do if g.name==a2 then ef=true end end
if not ef and not c4[a2]then a2=cb..' '..b.Family.surname(es,true)end
end
if not c4[a2]then break end
if b.Owner and b.Owner.gone(a2)>0 then eA=true;break end
bm=bm+1009
end
if not eA and not c4[a2]then
local V=20+(bm*3)%42
local bW,bZ,aS
if aJ<=2 and ah and ah.current and ah.current.cid==f then
aS=ah.current.craftId or 3
bW=c(false,'Coworker')bZ=(aJ==1 and c(false,'Colleague · ')or c(false,'Senior · '))..q.craftName(aS)elseif aJ==1 then
aS=1
bW=c(false,'Workshop')bZ=q.craftName(aS)
elseif aJ==2 then
aS=(d.now>0 and ah and ah.craftForCityPlant and ah.craftForCityPlant(d))or 4
bW=c(false,'Factory gate')bZ=q.craftName(aS)elseif aJ==3 or aJ==4 then
aS=aJ==3 and 9 or((f+aJ)%8+1)bW=c(false,'At cafe')
bZ=aJ==3 and c(false,'Cafe host')or(c(false,'Local · ')..q.craftName(aS))else
aS=12
bW=c(false,'Neighbor')bZ=(d.services and d.services[3]and d.services[3].open>0)and c(false,'Clinic medic')or c(false,'Old-timer')
end
local gq=b2(cV,eU,(bm%#cV)+1)local bn=G.findTrust(f,a2)aB[#aB+1]={slot=aJ,cid=f,name=a2,age=V,place=bW,role=bZ,craftId=aS,trait=gq,tr=(bm%#cV)+1,trust=bn,fem=bf,
}end
end
return aB
end
function G.tryTriggerFriendRequest(n,c8)if G.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local cK=b.elapsed or 0
if not c8 and(cK-(G.lastReqDay or-40))<28 then return false end
local dP=E.S(b.hero)local b5={}for fD,g in ipairs(w.contacts)do
local fI=G.friendReqDay[g.name]or-99
if(g.trust or 0)>=32 and g.cid==dP and(c8 or(cK-fI)>=56)then
b5[#b5+1]={idx=fD,c=g}end
end
if#b5==0 then return false end
if not c8 and b.rollHero(100)>22 then return false end
local ei=b5[b.rollHero(#b5)]local g=ei.c
local a=b.person
local ce=b.Politics and b.Politics.mayorCid==dP
local cG=b.Jobs and b.Jobs.current~=nil
local aV={1,2,3,4}if cG then aV[#aV+1]=5 end
if ce or(a and a.hasRec)then aV[#aV+1]=6 end
local ap=aV[b.rollHero(#aV)]if ap==G.lastReqTpl and#aV>1 then
ap=aV[1]==ap and aV[2]or aV[1]end
G.lastReqTpl=ap
G.lastReqDay=cK
G.friendReqDay[g.name]=cK
local fa=(cG and A(6,z(b.Jobs.current.weeklyPay/5)))or 10
local S=ap==1 and(24+b.rollHero(5)*6)or ap==2 and 30
or ap==3 and 10
or ap==4 and 8
or ap==5 and fa
or 16
G.pendingReq={idx=ei.idx,name=g.name,role=g.role,cid=g.cid,
tpl=ap,amt=S,}if n then
n.stopReason=c(false,'Friend ('..g.name..') asks for help!')end
b.screen='friend_req'return true
end
local function fg()local aj=G.pendingReq;local a=b.person
if not aj or not a then b.screen='place';return end
local g=w.contacts[aj.idx]local c3=g and g.trust or 40
local ap=aj.tpl or 1
local S=aj.amt or 24
local da=A(4,z(S*0.4))b.header(c(false,'A friend asks'),aj.name..' · '..G.friendTier(c3)..' '..c3..'/100')
local a1,bJ,bA,bu,bt,bD,bC
if ap==1 then
a1=c(false,'"Family medical emergency — I urgently need $'..S..' for two weeks. Times are tight, can you lend it?"')
bu=a.cash>=S
bt=a.cash>=da
bJ=c(false,'Lend $'..S..' (+14 trust, delay risk)')bA=c(false,'Give $'..da..' gift (+4 trust)')bD=function()
a.cash=a.cash-S
local f7=(c3>=72)or(b.rollHero(100)<=75)G.owedReturns[#G.owedReturns+1]={name=aj.name,amt=f7 and S or z(S*0.5),fullAmt=S,dueDay=(b.elapsed or 0)+14}if g then g.trust=F(g.trust+14,0,100)end
b.log(c(false,'Friends'),c(false,'Lent $'..S..' to '..aj.name))
end
bC=function()a.cash=a.cash-da
if g then g.trust=F(g.trust+4,0,100)end
end
elseif ap==2 then
a1=c(false,'"Landlord threatens eviction — need a $'..S..' guarantee deposit for two weeks!"')
bu=a.cash>=S
bt=a.cash>=10
bJ=c(false,'Post $'..S..' deposit (+10 stress, +15 trust)')bA=c(false,'Chip in -$10 only (-2 trust)')bD=function()
a.cash=a.cash-S;a.stress=F((a.stress or 0)+10,0,100)local br=(b.rollHero(100)<=80)and S or z(S*0.6)G.owedReturns[#G.owedReturns+1]={name=aj.name,amt=br,fullAmt=S,dueDay=(b.elapsed or 0)+14}if g then g.trust=F(g.trust+15,0,100)end
b.log(c(false,'Friends'),c(false,'Backed '..aj.name..' with $'..S))end
bC=function()a.cash=a.cash-10;if g then g.trust=A(0,g.trust-2)end
end
elseif ap==3 then
a1=c(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..S..' in hardware — exhausting work..."')bu=a.cash>=S and a.energy>=30 and a.health>25
bt=a.cash>=(S+8)bJ=c(false,'Haul yourself (-$'..S..', -34 en, +18 stress)')
bA=c(false,'Pay movers (-$'..(S+8)..', save health)')bD=function()a.cash=a.cash-S;a.energy=A(0,a.energy-34)a.stress=F((a.stress or 0)+18,0,100);a.health=A(1,a.health-4)if g then g.trust=F(g.trust+14,0,100)end
b.log(c(false,'Friends'),c(false,'Heavy repair for '..aj.name))end
bC=function()a.cash=a.cash-(S+8);if g then g.trust=F(g.trust+8,0,100)end
end
elseif ap==4 then
a1=c(false,
'"Moving elderly parents across town — need $'..S..' for transport and heavy lifting on stairs."')bu=a.cash>=S and a.energy>=26
bt=a.energy>=18
bJ=c(false,'Pay & lift (-$'..S..', -28 en, +14 stress)')
bA=c(false,'Help 1h (-16 en, +6 stress, -3 trust)')bD=function()a.cash=a.cash-S;a.energy=A(0,a.energy-28);a.stress=F((a.stress or 0)+14,0,100)if b.EduLaw and b.EduLaw.course then b.EduLaw.course.missed=(b.EduLaw.course.missed or 0)+1 end
if g then g.trust=F(g.trust+12,0,100)end
b.log(c(false,'Friends'),c(false,'Helped '..aj.name..' move house.'))end
bC=function()a.energy=A(0,a.energy-16);a.stress=F((a.stress or 0)+6,0,100)
if g then g.trust=A(0,g.trust-3)end
end
elseif ap==5 then
a1=c(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..S..')?"')
bu=(a.cash>=S or(b.Jobs and b.Jobs.current and(b.Jobs.current.shiftsDone or 0)>=1))and a.energy>=24
bt=true
bJ=c(false,'Cover shift (-$'..S..', +15 stress, +15 trust)')bA=c(false,'Plead with foreman (+8 stress, -4 trust)')
bD=function()if b.Jobs and b.Jobs.current and(b.Jobs.current.shiftsDone or 0)>=1 then
b.Jobs.current.shiftsDone=b.Jobs.current.shiftsDone-1
else
a.cash=A(0,a.cash-S)end
a.energy=A(0,a.energy-24);a.stress=F((a.stress or 0)+15,0,100)if g then g.trust=F(g.trust+15,0,100)end
b.log(c(false,'Friends'),c(false,'Covered shift for '..aj.name))end
bC=function()a.stress=F((a.stress or 0)+8,0,100);if g then g.trust=A(0,g.trust-4)end
end
else
local ce=b.Politics and b.Politics.mayorCid==aj.cid
a1=ce
and c(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or c(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')bu=true
bt=a.cash>=14
bJ=ce and c(false,'Waive fine (-8% approval, +14 trust)')
or c(false,'Spend recommendation (+12 stress, +14 trust)')bA=c(false,'Give $14 toward the fine honestly (+5 trust)')bD=function()if ce and b.Politics and b.Politics.changeApproval then
b.Politics.changeApproval(aj.cid,-8)else
a.hasRec=false;a.stress=F((a.stress or 0)+12,0,100)end
if g then g.trust=F(g.trust+14,0,100)end
b.log(c(false,'Friends'),c(false,'Risked reputation for '..aj.name))
end
bC=function()a.cash=a.cash-14;if g then g.trust=F(g.trust+5,0,100)end
end
end
if b.Talk then a1=b.Talk.request(aj,a1)end
b.card(8,68,116,124);b.Face.who(13,74,1.06,{name=aj.name,cid=aj.cid,role=aj.role},2)local h=A(250,b.wrapAt(a1,136,76,332,27)+20)
local function c7()G.pendingReq=nil
if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then
b.screen='week_report'else
b.screen='place'end
end
b.btn(8,h,464,70,bJ,function()if not bu then
b.err=c(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
p.tx(function()bD();c7()end)end)b.btn(8,h+80,464,70,bA,function()if not bt then
b.err=c(false,'Cannot afford partial help either — must refuse.')return
end
p.tx(function()bC();c7()end)
end)local c5=(ap==6)and 20 or 18
b.btn(8,h+160,464,70,c(false,'Refuse (-'..c5..' trust)'),function()p.tx(function()if g then g.trust=A(0,g.trust-c5)end
b.log(c(false,'Friends'),c(false,'Refused '..aj.name..' (-'..c5..' trust).'))
c7()end)end)end
b.Social=G
p.reg('social',{townPeople=G.townPeople,tryTriggerFriendRequest=G.tryTriggerFriendRequest,day_step=function(a,n)for u=#G.owedReturns,1,-1 do
local aU=G.owedReturns[u]if(b.elapsed or 0)>=aU.dueDay then
a.cash=a.cash+aU.amt
if aU.fullAmt and aU.amt<aU.fullAmt then
b.log(c(false,'Friends'),c(false,aU.name..' could only repay $'..aU.amt..' of $'..aU.fullAmt..'.'))
else
b.log(c(false,'Friends'),c(false,aU.name..' repaid $'..aU.amt..'!'))end
table.remove(G.owedReturns,u)end
end
end,week_end=function(a,n)local az=b.elapsed or 0
for K,g in ipairs(w.contacts)do
local fH=G.talkDay[g.cid..':'..g.name]or-99
if(g.trust or 0)>15 and az-fH>14 then g.trust=g.trust-1 end
end
for i,j in pairs(G.talkDay)do if az-j>60 then G.talkDay[i]=nil end end
G.tryTriggerFriendRequest(n)end,extra=function()return{ow=G.owedReturns,pr=G.pendingReq,ld=G.lastReqDay,lt=G.lastReqTpl,fd=G.friendReqDay,hd=G.helpedDay,td=G.talkDay}
end,setExtra=function(o)G.owedReturns,G.pendingReq=o.ow or{},o.pr
G.lastReqDay,G.lastReqTpl=o.ld or-40,o.lt or 0
G.friendReqDay,G.helpedDay,G.talkDay=o.fd or{},o.hd or{},o.td or{}G.selectedNpc,G.lastLine=nil,nil
end,screens={friend_req=fg},})
end
do
local b=p.V
local Y,_,A,z,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,b2,aL,aP=b.L,b.Ltbl,b.esc,b.unesc
local E=b.World
local cw={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local cT={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local cv={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local cS={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local eO={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local eN={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local eT={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local eS={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local eM={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local eL={'Healthy','Mild illness','Severe illness','Critical condition'}
local q={}function q.statNames()return b.ru and eT or eS end
function q.illName(fP)return b2(eM,eL,(fP or 0)+1)end
function q.rollName(a)local cb=a.sex==1 and(b.ru and cw or cT)or(b.ru and cv or cS)local d8=b.ru and eO or eN
local i=b.rollHero(#d8)a.name=cb[b.rollHero(#cb)]..' '..d8[i]..(b.ru and a.sex==2 and(i==3 or i==4 or i>=7)and'а'or'')end
function q.reroll()b.hr=1+((b.hr or 19)+Y(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+_(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}q.rollName(a)for K=1,15 do
local i=b.rollHero(6)while a.stats[i]>=9 do i=i%6+1 end
a.stats[i]=a.stats[i]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function q.freePoints(a)local J=a.stats
return 33-(J[1]+J[2]+J[3]+J[4]+J[5]+J[6])end
function q.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function q.age(a)if not a then return 22 end
local b4=a.birthY or q.birthYear(a)local dQ=b.current()return b.year-b4-((dQ<(a.m or 7)or(dQ==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function q.spawn(e1)local a_=E.Cities()local a3={}for v,d in ipairs(a_)do
if not d.ghost and d.pop>0 and(not d.roadNet or d.roadNet==E.mainNet)then a3[#a3+1]=v end
end
local a=e1 or b.person or q.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=q.birthYear(a)local bg=a3[b.rollHero(#a3)]for K=1,12 do
local ez=a3[b.rollHero(#a3)]if(a_[ez].founded or 1500)<=a.birthY then bg=ez;break end
end
a.home=bg
local a8=b.rollHero(3)==1 and a3[b.rollHero(#a3)]or bg
local bL=p.mods.story
if bL and bL.pickTown then
local cQ,fS=bL.pickTown(a3)if cQ then a8=cQ;if fS then bg=cQ;a.home=cQ end end
end
a.startCid=a8
a.start=a_[a8].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cd=a_[bg]local dU=b.rollHero(100)a.familyTier=dU<=20 and 3 or dU<=68 and 2 or 1
local fz=cd.services and cd.services[1]and cd.services[1].open>0
a.edu=1
if fz and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cd.services[2]and cd.services[2].open>0 and a.stats[4]>=6 then
a.edu=4
elseif a.age>=20 and a.stats[3]>=6 and b.rollHero(2)==1 then
a.edu=3
end
end
a.cash=a.familyTier==3 and(85+b.rollHero(60))or a.familyTier==2 and(28+b.rollHero(30))or(8+b.rollHero(14))
a.chronic=b.rollHero(4)==1 and 1 or 0
a.housing=a8==bg and'relatives'or'none'a.homeCid=a8==bg and bg or 0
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
a.name..' begins adult life in '..E.title(a_[a8])..'.'))end
if b.Know then b.Know.onArrive(a8)end
if b.Store then b.Store.swapActiveTown(a8)end
if bL and bL.begin then bL.begin(a,a8)end
if b.Family then b.Family.begin(a)end
return a
end
local eH={[0]=0,8,18,40,65}local eI={[0]=0.0,0.4,0.8,1.6,2.6}function q.maxVolume(a)local K,dI=0,0
if p.mods.transit and p.mods.transit.cargoBonus then K,dI=p.mods.transit.cargoBonus()end
return p.cfg.baseBagLiters+(eH[a.bagType or 0]or 0)+(dI or 0)
end
function q.trait(a,an)return a and a.traits and a.traits[an]end
function q.maxWeight(a)local c_=(q.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if p.mods.transit and p.mods.transit.cargoBonus then c_=c_+(p.mods.transit.cargoBonus()or 0)end
return p.cfg.baseCarryKg+p.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(c_ or 0)end
function q.curWeight(a)local bs=eI[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if p.mods.items_housing and p.mods.items_housing.bagWeight then
bs=bs+p.mods.items_housing.bagWeight()end
return z(bs*10)/10
end
function q.curVolume(a)local bs=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if p.mods.items_housing and p.mods.items_housing.bagVolume then
bs=bs+p.mods.items_housing.bagVolume()
end
return z(bs*10)/10
end
function q.stepEnergy(a,fA)local fr=a.stats and a.stats[2]or 5
local fM=F(q.curWeight(a)/A(1,q.maxWeight(a)),0,1.5)local aH=(1.25-0.05*fr)*(1+0.4*fM)if q.trait(a,'lame')then aH=aH*(p.mods.items_housing and b.Items.hasItem(15)and 1.2 or 1.5)end
if b.Maim then aH=aH*b.Maim.step(a)end
local cY=math.ceil(fA*aH)if(a.illness or 0)==1 then return math.ceil(cY*1.25)elseif(a.illness or 0)>=2 then return cY*2 end
return cY
end
function q.healthCap(a)local V=q.age(a)local c0=100-A(0,V-50)-A(0,V-70)
if q.trait(a,'lungs')then c0=c0-10 end
return F(c0,25,100)end
function q.heal(a,B)if a.health<q.healthCap(a)then a.health=_(q.healthCap(a),a.health+B)end
end
function q.illnessRisk(a,aX)local s,dz=2,{}local function aa(B,gb,fq)s=s+B;dz[#dz+1]=c(gb,fq)end
local d=E.city(b.hero)local T=b.current()if T==12 or T<=2 then
if b.Items and b.Items.hasItem(17)then s=s+0 else aa(2,'зима без тёплой одежды','winter without a coat')end
end
if d and d.d and d.d.clean<=3 then aa(3,'грязный город','dirty town')end
if a.satiety<30 then aa(6,'недоедание','hunger')end
if a.energy<20 then aa(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aa(3,'нервы','stress')end
if q.age(a)>55 then aa(2,'возраст','age')end
if q.trait(a,'lungs')then aa(4,'слабые лёгкие','weak lungs')end
if aX=='open'then aa(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local P=b.Events.illnessRisk(E.S(b.hero))if P>0 then aa(P,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then s=z(s/2)end
return s,dz
end
function q.sleepNight(a,aX,gv)local aW=aX=='home'and p.cfg.sleepHome
or aX=='dorm'and p.cfg.sleepDorm
or(aX=='tent'or aX=='ride')and p.cfg.sleepTent
or p.cfg.sleepOpen
if b.Odds then aW=aW+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then q.heal(a,1)end end
local b_=aX~='open'
if b.heat(b.hero)<=0 and not b_ then
aW=Y(aW*0.5);a.health=A(0,a.health-6)end
if a.satiety<25 then aW=Y(aW*0.65);a.health=A(0,a.health-3)end
a.energy=F(a.energy+aW,0,100)a.stress=A(0,z((a.stress or 0)*(aX=='home'and 0.86 or b_ and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=A(0,a.health-5)end
if a.illness==0 then
if b_ and a.satiety>=35 then q.heal(a,1)end
if b.rollHero(1000)<=q.illnessRisk(a,aX)then
a.illness=1
b.log(c(false,'Health'),c(false,'You caught a chill and feel weak.'))
end
elseif a.illness==1 then
local e9=aX=='home'and 40 or b_ and 25 or 5
local s=b.rollHero(100)if s<=e9 then a.illness=0
elseif s>(b_ and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif b_ and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=A(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=F(z((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local T=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=F(T>60 and T-A(1,Y((T-60)*0.1))or T<50 and T+1 or T,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function q.birthday(a)a.age=q.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=_(a.health,q.healthCap(a))
end
function q.migrateFrom11(bP,gu)local dh,fY,eY=(bP or''):match('^|([^|]+)|([%d,]+)|(.*)$')local t={}for L in(fY or''):gmatch('%d+')do t[#t+1]=tonumber(L)end
local a=q.reroll()if dh and#t==10 then
a.name,a.sex,a.age=dh,t[1],t[2]
a.stats={5,F(t[3],1,10),5,5,5,F(t[4],1,10)}a.m,a.day,a.home,a.start,a.travel=t[6],t[7],t[8],t[9],t[10]a.skills={work=10,nav=t[4]*8,drive=t[5]*8,count=20}end
b.person=q.spawn(a)if dh and#t==10 then b.hero=t[9];b.sel=t[9];b.center=t[9]end
b.logbook={}for j in(eY or''):gmatch('[^;]+')do b.logbook[#b.logbook+1]=j end
end
function q.bioLines(a)local a_,ct=E.Cities(),E.Countries()local db=a_[a.home or 1]or a_[1]local D=a_[a.startCid or 1]or db
local fp=({c(false,'Basic literacy (left school early)'),
c(false,'Secondary school certificate'),c(false,'Trade school graduate'),c(false,'University degree'),})[a.edu or 1]local fs=({c(false,'The family was poor; day labor began early.'),
c(false,'A modest working family without debts or luxuries.'),c(false,'A well-off family able to fund a solid start.'),})[a.familyTier or 2]local fR=a.startCid~=a.home
and c(false,'Moved before starting out to ')..E.title(D)..'.'or a.outcast and c(false,'The family lives here too, but the door is shut.')or a.noKin and c(false,'No family is left here.')
or c(false,'The family lives here too.')local e2=(a.chronic or 0)>0
and c(false,'Trait: dust in barns and workshops triggers coughing fits.')or c(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,E.title(db),E.title(ct[db.country])),fs,c(false,'Education: ')..fp,fR,e2,}end
local cs={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local eJ={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function q.craftName(f)return(b.ru and cs or eJ)[f or 3]or cs[3]end
function q.brainy(g)return g~=nil and(g>=11 and g<=16 or g==22)end
function q.craftCount()return#cs end
function q.craftLevel(a,f)return(a and a.crafts and a.crafts[f])or 0 end
function q.craftWageBonusPct(a,f)local ay=q.craftLevel(a,f)local aH=q.brainy(f)and 0.40 or 0.25
return Y(ay*aH)
end
function q.craftRankTitle(ay)if ay>=90 then return c(false,'Grandmaster')elseif ay>=70 then return c(false,'Senior Master')elseif ay>=45 then return c(false,'Master')elseif ay>=20 then return c(false,'Journeyman')else return c(false,'Apprentice')end
end
function q.gainCraft(a,f,bj)if not a or not f or f<1 or f>#cs then return 0 end
a.crafts=a.crafts or{}local al=a.crafts[f]or 0
bj=bj or 1;if bj>0 and b.Odds and b.Odds.has('learn')then bj=bj+Y(bj/2)+(bj%2==1 and(b.elapsed or 0)%2 or 0)end
local di=F(al+bj,0,100)
a.crafts[f]=di
a.skills.work=A(a.skills.work or 5,di)return di
end
function q.pack()local a=b.person
if not a then return''end
local J=a.stats or{5,5,5,5,5,5}for K,i in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[i]=z(a[i]or 0)end
local cD={}for i,L in pairs(a.crafts or{})do if L>0 then cD[#cD+1]=i..':'..L end end
table.sort(cD)return table.concat({aL(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,J[1],J[2],J[3],J[4],J[5],J[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,aL(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,aL(table.concat(cD,';'))},',')
end
function q.unpack(ac)if not ac or ac==''then q.spawn();return end
local d={}for aO in(ac..','):gmatch('([^,]*),')do d[#d+1]=aO end
if#d<30 then q.spawn();return end
local dN={}if d[34]and d[34]~=''then
for f3 in aP(d[34]):gmatch('[^;]+')do
local i,L=f3:match('^(%d+):(%d+)$')if i then dN[tonumber(i)]=tonumber(L)end
end
end
b.person={name=aP(d[1]),sex=tonumber(d[2])or 1,age=tonumber(d[3])or 22,m=tonumber(d[4])or 7,day=tonumber(d[5])or 1,birthY=tonumber(d[6])or 1910,stats={tonumber(d[7]),tonumber(d[8]),tonumber(d[9]),tonumber(d[10]),tonumber(d[11]),tonumber(d[12])},
home=tonumber(d[13])or 1,startCid=tonumber(d[14])or 1,start=tonumber(d[15])or 1,familyTier=tonumber(d[16])or 2,edu=tonumber(d[17])or 1,cash=tonumber(d[18])or 0,chronic=tonumber(d[19])or 0,housing=aP(d[20]),homeCid=tonumber(d[21])or 0,health=tonumber(d[22])or 90,energy=tonumber(d[23])or 90,satiety=tonumber(d[24])or 80,
mood=tonumber(d[25])or 70,stress=tonumber(d[26])or 0,happy=tonumber(d[27])or 70,illness=tonumber(d[28])or 0,rations=tonumber(d[29])or 0,meds=tonumber(d[30])or 0,bagType=tonumber(d[31])or 1,tent=tonumber(d[32])==1,alive=tonumber(d[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=dN,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local dA={}for i in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do dA[i]=true end
function q.extra()local C={}for i,L in pairs(b.person or{})do if not dA[i]and type(i)=='string'then C[i]=L end end
return C
end
function q.setExtra(d)if not b.person then return end
for i,L in pairs(d)do b.person[i]=L end
b.person.traits=b.person.traits or{}
end
b.Hero=q
p.reg('hero_health',q)
end
do
local b=p.V
local Y,_,A,z,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,em=b.L,b.roll
local q=b.Hero
local Q={}b.Face=Q
Q.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},13},{{false,'Proportions'},7},{{false,'Mark'},6},}local ab,aB=1,nil
local ar=true
local a7,a0=math.sin,math.cos
local function x(a,ao)
local B,C=#a/2,{}local function cy(u)if ao then u=A(1,_(B,u))else u=(u-1)%B+1 end;return a[u*2-1],a[u*2]end
local i=B>18 and 2 or B>12 and 3 or 4
for u=1,ao and B-1 or B do
local cW,cX=cy(u-1);local b3,b4=cy(u);local b6,b7=cy(u+1);local dR,dS=cy(u+2)for l=0,i-1 do
local d=l/i;local et,eu=d*d,d*d*d
C[#C+1]=0.5*(2*b3+(b6-cW)*d+(2*cW-5*b3+4*b6-dR)*et+(3*b3-cW-3*b6+dR)*eu)C[#C+1]=0.5*(2*b4+(b7-cX)*d+(2*cX-5*b4+4*b7-dS)*et+(3*b4-cX-3*b7+dS)*eu)end
end
if ao then C[#C+1],C[#C+2]=a[B*2-1],a[B*2]else C[#C+1],C[#C+2]=C[1],C[2]end
return C
end
local function el(d)if#d>=4 then aB[#aB+1]=d end end
local function R(l,X)for i=0,X or 1 do
local d={}for u=1,_(#l,120),2 do d[u]=z(l[u]*ab)+(i==1 and 1 or i==3 and-1 or 0);d[u+1]=z(l[u+1]*ab)+(i==2 and 1 or 0)end
el(d)end
end
local function af(am,X)for K,a in ipairs(am)do R(a,X)end end
local function bl(l,cc,cE,ba)local cB,cM=a0(ba or 0),a7(ba or 0)local a,aZ,bI={},1e9,-1e9
for u=1,#l,2 do local o,h=l[u]*ab,l[u+1]*ab;a[u],a[u+1]=o*cB+h*cM,h*cB-o*cM;aZ,bI=_(aZ,a[u+1]),A(bI,a[u+1])end
local ao={}local function C(g)if#g.p>(ar and 2 or 4)or#g.p==4 and math.abs(g.p[3]-g.p[1])>2 then el(g.p)end end
local function aa(g,o,h)if ba then o,h=z(o*cB-h*cM),z(o*cM+h*cB)end;g.p[#g.p+1]=o;g.p[#g.p+1]=h end
for h=Y(aZ),Y(bI),cc do
local L,aE=h+0.5,{}for u=1,#a-3,2 do local H,j=a[u+1],a[u+3];if(H<=L)~=(j<=L)then aE[#aE+1]=a[u]+(L-H)/(j-H)*(a[u+2]-a[u])end end
table.sort(aE)local co={}for u=1,#aE-1,2 do
local t,H=z(aE[u]),z(aE[u+1])-1
if cE then
local k={}for K,g in ipairs(cE)do for P=1,#g-3,2 do local T,B=g[P+1]*ab,g[P+3]*ab;if(T<=L)~=(B<=L)then k[#k+1]=z((g[P]+(L/ab-g[P+1])/(g[P+3]-g[P+1])*(g[P+2]-g[P]))*ab)end end end
table.sort(k)for K,o in ipairs(k)do if o>t and o<H then co[#co+1]={t,o-1};t=o+1 end end
end
if H>=t then co[#co+1]={t,H}end
end
local az={}for K,J in ipairs(co)do
local g
for i,N in ipairs(ao)do if N.a<=J[2]and N.b>=J[1]then g=table.remove(ao,i);break end end
if g and#g.p>108 then local B=#g.p;local d={p={g.p[B-1],g.p[B]},a=g.a,b=g.b,x=g.x};C(g);g=d end
if not g then g={p={},x=J[1]};aa(g,J[1],h)else
local d=F(g.x,A(g.a,J[1]),_(g.b,J[2]))if cc==1 then if d~=g.x then aa(g,d,h-1)end;aa(g,d,h);g.x=d end
end
local P,y=J[1],J[2];if(g.x-P)>(y-g.x)then P,y=y,P end
if cc>1 or P~=g.x then aa(g,P,h)end;aa(g,y,h)g.a,g.b,g.x=J[1],J[2],y;az[#az+1]=g
end
for K,N in ipairs(ao)do C(N)end
ao=az
end
for K,N in ipairs(ao)do C(N)end
end
local function Z(l,cE)bl(l,1,cE)end
local function bQ(l,ba,cc)if ar then bl(l,cc or 3,nil,ba or 0.8)end end
local function aA(l,fw)local aZ,bI=1e9,-1e9
for u=2,#l,2 do aZ,bI=_(aZ,l[u]),A(bI,l[u])end
aZ=A(aZ,fw or aZ)for h=Y(aZ*ab),Y(bI*ab),3 do
local L,aE=(h+1.5)/ab,{}for u=1,#l-3,2 do local t,H,g,j=l[u],l[u+1],l[u+2],l[u+3];if(H<=L)~=(j<=L)then aE[#aE+1]=t+(L-H)/(j-H)*(g-t)end end
table.sort(aE)for u=1,#aE-1,2 do local t,H=z(aE[u]*ab),z(aE[u+1]*ab);if H>t then aB[#aB+1]={t,h,H-t,w=3}end end
end
end
local function ag(o,h,O,k)aB[#aB+1]={z(o*ab),z(h*ab),A(1,z(O*ab)),w=A(1,z(k*ab))}end
local function fQ(k)local C,B={},#k;for u=1,B,2 do C[#C+1]=50+k[u];C[#C+1]=k[u+1]end;for u=B-1,1,-2 do if k[u]>0 then C[#C+1]=50-k[u];C[#C+1]=k[u+1]end end;return C end
local function dY(a)local N={};for u=1,#a,2 do N[u],N[u+1]=100-a[u],a[u+1]end;return N end
local function aF(o,h,s,B,gc)local a={};B=B or 12;for i=0,B do local t=i/B*6.2832;a[#a+1]=o+a0(t)*s;a[#a+1]=h+a7(t)*(gc or s)end;return a end
local function be(o,h,s)Z(aF(o,h,s,8))end
local eR={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cx={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local dD={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cx,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cx,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cx,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cx,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function Q.parse(J)local d={}for B in tostring(J or''):gmatch('%d+')do d[#d+1]=tonumber(B)end
for i,a in ipairs(Q.PARTS)do d[i]=A(1,_(a[2],d[i]or 1))end
return d
end
local dB={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local cU={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function Q.random(ge,J,aR)local function s(i,B)return J and em(J,990+i,B)or b.rollHero(B)end
local y=ge==2
local function aC(i,d)return d[s(i,#d)]end
local ae=y and aC(1,{6,7,8,9,10,14,15,16,7,14})or aC(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local e4=dB[aR]and s(13,4)>1 and dB[aR]or y and aC(10,{1,4,3,6,4})or aC(10,{1,2,3,5,6,2})local gn=cU[aR]and s(14,5)<=(aR==24 and 4 or 2)and not(y and cU[aR]==4)and cU[aR]or s(11,3)==1 and(y and aC(12,{2,9,6,3,9})or aC(12,{2,3,4,5,2,12}))or 1
return table.concat({y and aC(2,{1,2,4,5,7,8})or s(2,8),ae,s(3,3),y and aC(4,{1,2,4,4,6,5})or aC(4,{1,2,3,5,6,1}),y and aC(5,{2,5,1,4,2})or s(5,6),y and aC(6,{1,2,5,1,4})or s(6,6),y and aC(7,{1,2,3,3,4,6})or aC(7,{1,2,4,5,1,6}),y and 1 or s(8,2)==1 and 1 or s(9,9),e4,gn,s(15,7),s(16,2)==1 and 1 or s(17,6)},'.')
end
local function cH(J)local B=7;for u=1,#(J or'')do B=(B*31+J:byte(u))%99991 end;return B end
function Q.of(a)if not a.look then a.look=Q.random(a.sex,cH(a.name))end
local d=a.traits
if d and(d.eye or d.blind)then local l=Q.parse(a.look);l[10]=d.blind and 13 or 8;return table.concat(l,'.')end
return a.look
end
local dC={}for B in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do dC[B]=true end
function Q.full(an,f)
if an:find(' ')then return an end
local cu=b.Family
if cu and cu.p and cu.p.n:match('^%S+')==an then return cu.p.n end
if b.Social and f then for K,l in ipairs(b.Social.townPeople(f))do if l.name:match('^%S+')==an then return l.name,l end end end
for K,g in ipairs(b.Know.contacts)do if g.name:match('^%S+')==an then return g.name,g end end
return an
end
function Q.who(o,h,bF,N,a4)local an,l=Q.full(N.name,N.cid)local bf,aR,V=N.fem,N.craftId or l and l.craftId,N.age or l and l.age
if bf==nil then bf=dC[an:match('^%S+')or'']or false end
local cL=N.role or l and l.role
if not aR and cL then for i=1,b.Hero.craftCount()do if cL:find(b.Hero.craftName(i),1,true)then aR=i;break end end end
local k=cH(an)Q.draw(o,h,bF,N.look or Q.random(bf and 2 or 1,k,aR),V or 24+k%38,a4)end
function Q.kid(i)if not i.look then
local k,t=cH(i.n)+(i.b or 0),Q.parse(Q.of(b.person))local l=b.Family and b.Family.p
local H=l and Q.parse(Q.random(l.f and 2 or 1,cH(l.n)))or Q.parse(Q.random(i.f and 2 or 1,k+5))
local g=Q.parse(Q.random(i.f and 2 or 1,k))for K,ak in ipairs({1,3,4,5,6,7,11})do g[ak]=em(k,60+ak,2)==1 and t[ak]or H[ak]end
g[8],g[10]=1,1
i.look=table.concat(g,'.')end
return i.look
end
local eQ={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function e_(y,V,a4)local X=ar and 1 or 0
local ep=(V>=58 and y[3]==1)and 3 or V>=66 and 3 or y[3]local bi=eQ[y[11]]if V<15 then bi={12.6,55,1,1};y[8],y[9],y[10],y[1]=1,y[9]%2==1 and 3 or 1,1,y[1]%2==1 and 2 or 3;if y[4]==3 then y[4]=2 end;if y[5]==3 then y[5]=5 end end
local as,I,fX,r=bi[1],bi[2],64+bi[3],75+bi[4]local ad=eR[y[1]]local O=ad[7]local at,H=y[10],y[8]local ae=dD[y[2]]or nil
if ae and ae[2]and(at==4 or at==5 or at==10 or at==11)and not ae[1]and not ae.two then ae=dD[2]end
local function aG(a,gk,ba)
local D={}for i,l in ipairs(gk or{})do D[i]=x(l,true)end
if ep==1 then Z(a,ar and D or nil)else aA(a);if ep==2 then if ar then bl(a,2,D,1.2)else bl(a,2,nil,1.2)end else for K,l in ipairs(D)do R(l,0)end end;R(a,X)end
end
if ae and ae[1]then aG(x(ae[1]),ae[4])end
local br=ae and ae[1]if br then aA({38,74,62,74,63,100,37,100,38,74})end
af({x({39,78,38.5,90,34,96},true),x({61,78,61.5,90,66,96},true)},X)bl({40,80,60,80,61,92,54,94,40,87,40,80},ar and 2 or 3)local g=y[9]local dH=x({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local aY={table.unpack(dH)};aY[#aY+1],aY[#aY+2]=0,113
if br or g~=2 and g~=6 and g~=7 then aA(aY,not br and 96)end
local go={48,100,52,100,54,113,46,113,48,100}if g==1 then af({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},X);be(52.5,107,1);bQ({70,96,95,102,100,113,76,113,70,96})
elseif g==2 then Z(aY);aA({37,91,50,114,63,91,50,98,37,91});af({{37,91,43,103,50,99,57,103,63,91}},0);Z(go);ag(24,103,8,1);ag(30,96,1,9);ag(69,96,1,9)elseif g==3 then af({x({36,91,42,98,50,100,58,98,64,91},true),x({33,94,40,102,50,104,60,102,67,94},true)},X);for i=0,5 do local o=8+i*14;R({o,111,o+4,105,o+8,111,o+12,105},0)end
elseif g==4 then bl(aY,3,{x({34,93,41,106,50,110,59,106,66,93},true)},-0.6);aA(x({36,90,42,104,50,108,58,104,64,90,50,98}));R(x({35,92,41,105,50,109,59,105,65,92},true),X);for i=0,6 do local t=0.5+i*0.357;be(50+a0(t)*12,91+a7(t)*9,1.3)end
elseif g==5 then bl(aY,2,nil,0.5);aA({37,91,50,114,63,91,50,98,37,91});af({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},X)elseif g==6 then Z(aY);Z({37,84,63,84,65,97,35,97,37,84});ag(38,90,24,1);ag(38,94,24,1)
elseif g==7 then Z(aY);aA({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for i=0,2 do ag(49,103+i*4,2.4,2.4)end;for K,l in ipairs({8,78})do ag(l,100,14,1);ag(l,103,14,1)end;ag(34,97,1,8);ag(65,97,1,8)elseif g==8 then af({{37,92,43,102,50,99,57,102,63,92}},X);Z({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});ag(33,101,3,3);ag(64,101,3,3);ag(43,109,14,1)
else af({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},X);bQ({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);R(x({33,94,34,106,42,110,44,107},true),2);R(x({67,94,68,103,66,108},true),2);be(66,109,2.4)end
R(dH,X)for K,l in ipairs({-1,1})do local P=x({50+l*(O-2),46,50+l*(O+3),43,50+l*(O+5.5),48,50+l*(O+3.5),56,50+l*(O-1),61});if br then aA(P)end;R(P,X);if ar then R(x({50+l*(O+3),47,50+l*(O+0.5),51,50+l*(O+2.5),55},true),0)end end
local er=x(fQ(ad));aA(er,not br and 74)local gf={50+ad[5]+0.5,ad[6],50+ad[7],ad[8],50+ad[9],ad[10],50+ad[11],ad[12],50+ad[13],ad[14],50+ad[13]-4,ad[14]-2,50+ad[11]-6,ad[12]-3,50+ad[9]-9,ad[10],50+ad[7]-5,ad[8]+3,50+ad[5]-3,ad[6]+2}
bQ(x(gf),0.85);R(er,X)local P=y[4]for K,l in ipairs({-1,1})do
local o=50+l*as
local function aK(...)local d={...};for u=1,#d,2 do d[u]=o+l*d[u];d[u+1]=I+d[u+1]end;return d end
local k=P==2 and 4.2 or P==3 and 2 or P==5 and 2.6 or 3.3
local b1=P==6 and x(aK(-6.5,1.5,-2,-2.6,3,-k-0.4,7.5,-2.2),true)or P==5 and x(aK(-6.5,-0.6,-2,-k,3,-k+0.4,7,1.4),true)or x(aK(-6.5,0.8,-2.5,-k+0.3,2.5,-k,7,-0.2),true)
local fN=x(aK(-6.5,0.8,-2,k*0.75,3,k*0.7,7,P==6 and-2 or P==5 and 1.4 or-0.2),true)local d6=P==2 and 2.7 or 2.4
Z(aF(o,I-(P==3 and 0.2 or 0.5),d6,10,_(d6,k-0.4)))if ar then ag(o-1.3,I-1.9,1.1,1.1)end
R(b1,ar and 2 or Q.coarse and 0 or 1);if not Q.coarse then R(fN,0)end
if ar and P~=3 then R(x(aK(-5,-k-1.2,1,-k-2.6,7,-k+0.2),true),0)end
if P==4 then af({aK(6.5,-0.4,10,-3),aK(4.5,-2.4,7.5,-5.6),aK(2,-3.2,3.6,-6.4)},0)end
if P==5 or V>=50 then R(x(aK(-5,k+1.8,1,k+3.6,6,k+1.4),true),0)end
if ar then bQ(aK(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),l>0 and 0.9 or 2.2,2)end
local s=y[5]local d=s==3 and 3.6 or s==5 and 1 or s==6 and 3 or 2.2
local t,T,cr=-9.5,-10.5,-7.5
if s==2 then t,T,cr=-8.5,-12.5,-8 elseif s==4 then t,T,cr=-11.5,-10.5,-6 elseif s==6 then t,T,cr=-7,-10,-10.5 elseif s==1 then t,T,cr=-9.5,-10,-9 end
Z(x(aK(-8,t,0,T,8.5,cr,1,T+d,-7.5,t+d)))
end
local B=y[6]local a6=B==4 and 7 or B==5 and 5 or B==1 and 4.2 or 5.2
local U=fX+(B==2 and 2 or B==3 and 2.5 or B==1 and-1 or 0)local b3=B==3 and 4.5 or B==6 and 4.5 or 2.6
local f8=B==5 and x({52.5,U-8,53,U-5},true)or x({53.5,I-2,50+b3-(B==2 and 0.6 or 0),(I+U)/2-1,B==6 and 51 or 52.5,U-5,54,U-2},true)
R(f8,B==3 and X or 0)if B==5 then R(aF(50,U-2.5,4,12,3.6),0)end
R(x({50-a6,U-3,50-a6-0.6,U,50-a6+2,U+1.2,47.5,U+0.4,50,U+2,52.5,U+0.4,50+a6-2,U+1.2,50+a6+0.6,U,50+a6,U-3},true),0)Z(aF(50-a6*0.52,U+0.4,1.5,8,0.9));Z(aF(50+a6*0.52,U+0.4,1.5,8,0.9))
bQ({53,I+4,56,U-6,50+a6+2,U-2,53.5,U-3,53,I+4},0.6,2)if ar then af({{49,U+4,48.6,r-4},{51,U+4,51.4,r-4}},0)end
local T=a4==1 and(y[7]==6 and 6 or 2)or a4==2 and 5 or y[7]local am,s,aM=-1,-1,0
if T==2 or T==6 then am,s,aM=-2.6,-2.6,1.2 elseif T==4 then am,s=0.6,-3 elseif T==5 then am,s,aM=2,2,-0.6 end
if T==6 then
local N=x({39,r+am,50,r-0.5,61,r+s,57,r+5,50,r+7,43,r+5});Z(N);ag(42.5,r+0.6,15,2)else
local dw=T==3 and 3.6 or 2
Z(x({40,r+am,46,r-dw,50,r-dw+1,54,r-dw,60,r+s,55,r+aM+0.7,50,r+aM+1,45,r+aM+0.7}))
R(x({39,r+am,45,r+aM+0.6,50,r+aM+0.8,55,r+aM+0.6,61,r+s},true),X)R(x({43.5,r+aM+(T==3 and 4 or 3),50,r+aM+(T==3 and 6 or 4.6),56.5,r+aM+(T==3 and 4 or 3)},true),0)end
if ar and H~=4 and H~=5 and H~=8 then bQ({45,r+7,55,r+7,53,r+9.5,47,r+9.5,45,r+7},0,2)end
if T==2 and ar then af({x({37,r-5,35,r-2,36,r+1},true),x({63,r-5,65,r-2,64,r+1},true)},0)end
local ai=ad[16]-89
if H==5 or H==8 then
local j=H==8 and 14 or 0
local a=x({50-O+0.5,50,50-O,66,34,84+ai+j*0.5,42,94+ai+j,50,97+ai+j,58,94+ai+j,66,84+ai+j*0.5,50+O,66,50+O-0.5,50,50+O-5,62,61,r-6,50,r-5,39,r-6,50-O+5,62})
aG(a,{{30,70,37,84+ai,43,93+ai+j},{42,84,46,92+ai+j},{57,84,54,93+ai+j},{70,70,63,84+ai,58,92+ai+j}})local N=aF(50,r+1.5,9.5,12,4.6);aA(N);Z(x({42,r+am*0.4,50,r-1,58,r+s*0.4,50,r+1.6}));R(x({44,r+3.4,50,r+4.8,56,r+3.4},true),0)
elseif H==4 then aG(x({43,r+7,50,r+5.5,57,r+7,56,93+ai,50,99+ai,44,93+ai}),{{47,r+8,48,96+ai},{53,r+8,52,96+ai}})elseif H==6 then for i=0,33 do local t=0.2+i*0.083;local l=O-4-i%3*3;local o,h=50+a0(t)*l,66+a7(t)*(20+ai-i%2*5);if h>r+3 or o<38 or o>62 then R({o,h,o+0.4,h+1.6},0)end end
elseif H==7 or H==9 then for K,l in ipairs({false,true})do local a={50-O-0.5,42,50-O+4,42,50-O+6,64,50-O+8,72,50-O+2,70,50-O-0.5,42};aG(l and dY(a)or a)end end
if H==2 or H==5 or H==8 then aG(x({50,r-6.5,57,r-6,64,r-0.5,56,r-1.5,50,r-2.4,44,r-1.5,36,r-0.5,43,r-6}),{{43,r-2,47,r-5},{57,r-2,53,r-5}})
elseif H==3 or H==9 then aG(x({50,r-6,57,r-5.6,65,r-7,70,r-10,69,r-4,60,r-0.6,50,r-2.2,40,r-0.6,31,r-4,30,r-10,35,r-7,43,r-5.6}))end
if V>=40 then af({x({42.5,U,37.5,r-4,37,r+1},true),x({57.5,U,62.5,r-4,63,r+1},true)},0)end
if V>=52 then af({x({37,33,50,31.5,63,33},true),x({40,29,50,27.5,60,29},true)},0)end
if V>=60 then for K,l in ipairs({-1,1})do local o=50+l*(as+8);af({{o,I-1,o+l*4,I-4},{o,I+1,o+l*4.5,I+1},{o,I+3,o+l*4,I+5.5}},0)end;af({x({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local i=y[12]if i==2 then for l=0,10 do local o=l%2==0 and 34+l*1.1 or 56+l*1.1;be(o,U-5+l*7%5,0.45)end
elseif i==3 then be(62,r-3,1.3)elseif i==4 then af({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif i==5 then af({x({50,84+ai,49.4,86+ai,50,88+ai},true),x({35,71,33.6,74,35,77},true),x({65,71,66.4,74,65,77},true)},0)
elseif i==6 then R({47.5,I-9,48.6,I-5},0);R({52.5,I-9,51.4,I-5},0)end
if ae and ae[2]then
if ae[2]=='curls'then
local a={}for l=0,14 do local t=3.35+l*0.253;local j=l%2==0 and 38 or 32;a[#a+1]=50+a0(t)*j;a[#a+1]=42+a7(t)*(j+2)end
for l=7,0,-1 do local t=3.4+l*0.5;a[#a+1]=50+a0(t)*25;a[#a+1]=43+a7(t)*(l%2==0 and 17 or 22)end
local D={};for l=0,6 do local t=3.6+l*0.4;local o,h=50+a0(t)*30,41+a7(t)*29;D[#D+1]={o-3,h+2,o-1,h-2,o+3,h-1,o+2,h+3}end
aG(x(a),D)else
local a=x(ae[2]);aG(a,ae[3]);if ae.two then aG(dY(a))end
end
if ae.bun then aG(aF(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ae.crown then for l=0,8 do local t=3.5+l*0.348;aG(aF(50+a0(t)*31,36+a7(t)*31,5.6,10,4.4))end end
if ae.braid then for l=0,4 do aG(aF(81-l*0.6,62+l*9,6.4-l*0.5,10,5.4),{{78-l,60+l*9,83-l,65+l*9}})end;Z({76,102,84,102,84,105,76,105,76,102})end
end
if at==2 then for K,l in ipairs({-1,1})do R(aF(50+l*as,I,8.6,18),X);R({50+l*(as+8.6),I-1,50+l*O,I-3},X)end;R(x({50-as+8.4,I-1,50,I-3,50+as-8.4,I-1},true),X)elseif at==3 then for K,l in ipairs({-1,1})do local o=50+l*as;R({o-9,I-6,o+9,I-6,o+7.5,I+6,o-7.5,I+6,o-9,I-6},3);Z({o-9.5,I-7,o+9.5,I-7,o+9,I-4.5,o-9,I-4.5,o-9.5,I-7});R({50+l*(as+9),I-5,50+l*O,I-4},2)end;R({47,I-3.5,53,I-3.5},2)
elseif at==4 then local a=x({14,31,15,14,34,2,66,1,86,13,86,31,50,25});aA(a);bl(a,2,{x({24,24,34,10,52,6},true),x({60,23,68,12,76,12},true)},0.9);R(a,X);Z(x({19,31,50,24,81,31,76,37,50,32,24,37}))elseif at==5 then Z({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{x({32,12,36,3,44,1},true)});Z(x({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));ag(25,17,50,1);ag(25,20.5,50,1)
elseif at==6 then
local a=x({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});aA(a);R(a,X);af({x({26,30,38,16,58,10},true),x({18,60,20,78,34,92},true),x({82,60,80,78,66,92},true),x({46,94,40,104,36,108},true),x({54,94,60,104,66,108},true)},0)
for l=0,10 do local t=3+l*0.33;be(50+a0(t)*34,46+a7(t)*36,1.6)end
elseif at==7 then af({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif at==8 then Z(aF(50-as,I,8.6,14,7.6));af({{50-as-7,I-4,50-O,I-12},{50-as+6,I-5,50+O-2,25}},2)
elseif at==9 then for K,l in ipairs({-1,1})do local o=50+l*(O+3.5);R({o,58,o,61},0);be(o,64,2.6);if ar then ag(o-1.2,62.6,1,1)end end
elseif at==10 then local a=x({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});aA(a);R(a,X);af({x({36,18,34,4,30,-2},true),x({50,16,50,2},true),x({64,18,66,4,70,-2},true)},0);R(x({23,20,50,16,77,20},true),X)
elseif at==11 then Z(x({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};aA(a);R(a,X);be(50,10,3);ag(48.5,4,3,10);ag(46,7.5,8,2.4);Z(x({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif at==13 then for K,l in ipairs({-1,1})do Z(aF(50+l*as,I,9,14,7.4))end;af({{50-as,I-3,50+as,I-3},{50-as-8,I-2,50-O,I-4},{50+as+8,I-2,50+O,I-4}},1)elseif at==12 then Z(x({58,r+1,70,r+6,72,r+3,82,r+3,81,r+14,73,r+14,71,r+9,58,r+3.5}));ag(74,r+3.4,6,1);af({x({77,r,80,r-6,76,r-12,80,r-18},true)},0)end
end
local cC,ch={},{}function Q.draw(o,h,bF,d9,V,a4)V=V or 30
local dG=V<15 and 10 or V>=66 and 66 or V>=60 and 60 or V>=58 and 58 or V>=52 and 52 or V>=50 and 50 or V>=40 and 40 or 30
local bS=bF..':'..tostring(d9)..':'..dG..':'..(a4 or 0)
local am=cC[bS]if not am then
ab,aB,ar=bF,{},bF>=0.7 and not Q.coarse
e_(Q.parse(d9),dG,a4)am={}for i,a in ipairs(aB)do
local H={a.w or 0}for u=1,#a do H[u+1]=F(a[u]+40,0,255)end
am[i]=string.char(table.unpack(H))end
aB=nil
cC[bS]=am;ch[#ch+1]=bS
if#ch>8 then cC[table.remove(ch,1)]=nil end
end
o,h=z(o),z(h)for K,a in ipairs(am)do
local O=a:byte(1)if O>0 then local t,H,g=a:byte(2,4);b.cut(o+t-40,h+H-40,g-40,O)else
local d,N={a:byte(2,-1)},h+b.oy-40
for u=1,#d,2 do d[u],d[u+1]=d[u]+o-40,d[u+1]+N end
b.g:polyline(d)end
end
end
function Q.forget()cC,ch={},{}end
function q.portrait(o,h,a,bF,a4)Q.draw(o,h,bF,Q.of(a),a.birthY and q.age(a)or a.age,a4)end
local function fn()local a=b.candidate or b.person
if not a then b.screen='start';return end
local y=Q.parse(Q.of(a))b.header(c(false,'Appearance'))local ex=280
if b.frameOn then
ex=238
b.box(160,70,160,164);Q.draw(175,84,1.3,a.look,a.age2 or q.age(a))else
b.box(144,66,192,206);Q.draw(160,88,1.6,a.look,a.age2 or a.age)end
b.btn(8,84,128,60,c(false,'Random'),function()a.look=Q.random(a.sex);b.dirty=true end)b.btn(344,84,128,60,a.age2 and c(false,'Now')or c(false,'Grow old'),function()a.age2=not a.age2 and 70 or nil end)for i,j in ipairs(Q.PARTS)do
local o,h=8+(i-1)%2*236,ex+Y((i-1)/2)*72
local function ba(B)y[i]=(y[i]-1+B)%j[2]+1;a.look=table.concat(y,'.');b.dirty=true end
b.text(o,h,c(j[1][1],j[1][2]),228,16,true)b.btn(o,h+20,72,46,'‹',function()ba(-1)end)b.bold(o+74,h+33,y[i]..' / '..j[2],80,18,true)b.btn(o+156,h+20,72,46,'›',function()ba(1)end)
end
if not b.frameOn then b.btn(8,724,464,64,c(false,'Done'),function()a.age2=nil;if b.candidate then b.screen='creator'else b.dirty=true;b.screen='hero'end end)end
end
p.reg('face',{screens={face=fn}})
end
do
local b=p.V
local Y,_,A,z,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,aL,aP=b.L,b.esc,b.unesc
local E,av,w,q,bp=b.World,b.Civic,b.Know,b.Hero,b.Store
local aQ={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local eP={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local e={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}e.SLOT={[3]='suit',[4]='suit',[17]='coat',[15]='cane',[16]='ear'}e.on,e.off={},{}function e.tidy()local ab=e.SLOT
for i,v in pairs(e.on)do if(e.bag[v]or 0)<=0 then e.on[i]=nil end end
for v in pairs(e.off)do if(e.bag[v]or 0)<=0 then e.off[v]=nil end end
local bw
for v,l in pairs(e.bag)do if l>0 and ab[v]and not e.on[ab[v]]and not e.off[v]then bw=bw or{};bw[#bw+1]=v end end
if bw then table.sort(bw);for K,v in ipairs(bw)do if not e.on[ab[v]]then e.on[ab[v]]=v end end end
end
function e.worn(v)local J=e.SLOT[v];return J~=nil and e.on[J]==v and(e.bag[v]or 0)>0 end
function e.canWear(v)e.tidy();local J=e.SLOT[v];return J~=nil and not e.on[J]and(e.bag[v]or 0)==0 end
local function dJ(v,l)return l-(e.worn(v)and 1 or 0)end
function e.dress(v)local J,a=e.SLOT[v],b.person
if not J or(e.bag[v]or 0)<=0 then return false end
local aq,fZ=e.on[J],e.off[v]return p.tx(function()if aq==v then e.on[J]=nil;for i in pairs(e.bag)do if e.SLOT[i]==J then e.off[i]=1 end end
else e.on[J]=v;e.off[v]=nil;if aq then e.off[aq]=1 end end
if q.curWeight(a)>q.maxWeight(a)or q.curVolume(a)>q.maxVolume(a)then
e.on[J],e.off[v]=aq,fZ;if aq then e.off[aq]=nil end
b.err=c(false,'There is no room in the bag for it.');return false
end
return true
end)end
function e.catalog()return aQ end
function e.def(v)return aQ[v]end
function e.note(v)local B=eP[v];return B and c(B[1],B[2])or''end
function e.shiftRelief(ak)return ak and(ak.load or 1)>=2 and e.hasItem(3)and 4 or 0 end
function e.bagWeight()local O=0
e.tidy()for v,bk in pairs(e.bag)do
local j=aQ[v]if j and not j[9]and v~=1 and v~=2 and v~=7 then O=O+j[4]*dJ(v,bk)end
end
return O
end
function e.bagVolume()local L=0
e.tidy()for v,bk in pairs(e.bag)do
local j=aQ[v]if j and not j[9]and v~=1 and v~=2 and v~=7 then L=L+j[5]*dJ(v,bk)end
end
return L
end
function e.hasItem(v)local a=b.person
if v==1 then return(a and a.rations or 0)>0 end
if v==2 then return(a and a.meds or 0)>0 end
if v==7 then return a and a.tent==true end
return(e.bag[v]or 0)>0
end
function e.initTownState(f)local d=E.Cities()[f]local D={cid=f,dirty=false,stock={},locker={},cash=d and(80+d.class*90)or 100}for K,j in ipairs(aQ)do
if b.year>=j[7]then
local bq=(d and d.ghost)and 0 or(d and d.class==1 and j[8]>4 and j[8]~=7)and 0 or(3+(f+j[1])%6)D.stock[j[1]]=bq
end
end
return D
end
function e.packTownState(D)local dm,dn={},{}for i,L in pairs(D.stock or{})do dm[#dm+1]=i..':'..L end
for i,L in pairs(D.locker or{})do if L>0 then dn[#dn+1]=i..':'..L end end
return(D.cash or 100)..'|'..table.concat(dm,',')..'|'..table.concat(dn,',')end
function e.unpackTownState(f,ac)local D=e.initTownState(f)local dO,f1,f2=(ac or''):match('^(%d+)|([^|]*)|(.*)$')if not dO then return D end
D.cash=tonumber(dO)or 100;D.stock={};D.locker={}
for aO in f1:gmatch('[^,]+')do local i,L=aO:match('^(%d+):(%d+)$');if i then D.stock[tonumber(i)]=tonumber(L)end end
for aO in f2:gmatch('[^,]+')do local i,L=aO:match('^(%d+):(%d+)$');if i then D.locker[tonumber(i)]=tonumber(L)end end
return D
end
function e.localPrice(d,cf)
local aH=1.0
if d and d.now>0 then
for K,c9 in ipairs(d.items)do
if(c9==9 and cf[8]==3)or(c9==10 and cf[1]==2)or(c9==26 and cf[1]==5)then
aH=0.8
end
end
end
if b.Events and b.Events.priceMult then aH=aH*b.Events.priceMult(d,cf[1])end
return A(1,z(cf[6]*aH))
end
function e.buy(f,W,dt)local a=b.person;local j=aQ[W]local d=E.Cities()[f]if not a or not j or not d or d.ghost or b.year<j[7]then return false,c(false,'Unavailable')end
local D=bp.swapActiveTown(f)if(D.stock[W]or 0)<=0 then return false,c(false,'Out of stock')end
local aD=e.localPrice(d,j)if a.cash<aD then return false,c(false,'Not enough money')end
if j[9]and j[9]<=(a.bagType or 0)then return false,c(false,'Your bag is already as good.')end
if W==7 and a.tent and not dt then return false,c(false,'You already have a tent.')end
if not dt and not j[9]and not e.canWear(W)then
if q.curWeight(a)+j[4]>q.maxWeight(a)then return false,c(false,'Too heavy (send to storage)')end
if q.curVolume(a)+j[5]>q.maxVolume(a)then return false,c(false,'Not enough bag volume')end
end
return p.tx(function()a.cash=a.cash-aD
D.stock[W]=D.stock[W]-1
D.cash=D.cash+aD
D.dirty=true
if dt then
D.locker[W]=(D.locker[W]or 0)+1
elseif j[9]then
a.bagType=A(a.bagType or 0,j[9])elseif W==1 then a.rations=(a.rations or 0)+1
elseif W==2 then a.meds=(a.meds or 0)+1
elseif W==7 then a.tent=true
else e.bag[W]=(e.bag[W]or 0)+1 end
w.record(f,'item_'..W,'$'..aD,c(false,'shop'),true)return true
end)end
function e.sell(f,W)local a=b.person;local j=aQ[W];local d=E.Cities()[f]
if not a or not j or not d or d.ghost or not e.hasItem(W)then return false end
local D=bp.swapActiveTown(f)local dl=A(1,Y(e.localPrice(d,j)*0.55))if(D.cash or 0)<dl then return false,c(false,'Shop out of cash')end
return p.tx(function()
if W==1 then a.rations=a.rations-1
elseif W==2 then a.meds=a.meds-1
elseif W==7 then a.tent=false
else
e.bag[W]=e.bag[W]-1
if e.bag[W]<=0 then e.bag[W]=nil end
end
a.cash=a.cash+dl
D.cash=D.cash-dl
D.stock[W]=(D.stock[W]or 0)+1
D.dirty=true
return true
end)end
function e.weeklyRoomRent(d)local ec=av.monthlyRoomRent(d)if not ec then return nil end
return A(4,z(ec*7/30))end
function e.startLease(f,bz)local a=b.person;local d=E.Cities()[f]if not a or not d or d.ghost then return false end
local bh=a.rentDebt or 0
if bh>0 and a.cash>=bh then p.tx(function()a.cash=a.cash-bh;a.rentDebt=0;b.lastMsg=c(false,'The old housing debt is paid: ')..b.dollars(bh);b.err=b.lastMsg;return true end)end
if(a.rentDebt or 0)>0 then return false,c(false,'Pay your housing debt first: ')..b.dollars(a.rentDebt)end
local cz=e.weeklyRoomRent(d)if not cz then return false end
local cR=bz=='dorm'and A(3,z(cz*0.65))or bz=='apt'and z(cz*1.65)or cz
local bO=bz=='dorm'and 0 or cR
if a.cash<bO then return false,c(false,'1-week deposit needed: ')..b.dollars(bO)end
return p.tx(function()if e.lease then e.terminateLease()end
a.cash=a.cash-bO
e.lease={cid=f,kind=bz or'room',weekly=cR,monthly=cR*4,startDay=b.elapsed or 0,unpaidExact=0.0,deposit=bO,nightsLived=0}a.housing='rent';a.homeCid=f
w.record(f,'rent','$'..cR..c(false,'/wk'),c(false,'lease'),true)return true
end)end
function e.accrueRentNight()local M=e.lease
if not M then return 0 end
local bb=M.weekly or A(4,z((M.monthly or 28)/4))M.weekly=bb
M.unpaidExact=(M.unpaidExact or 0.0)+(bb/7.0)
M.nightsLived=(M.nightsLived or 0)+1
if M.nightsLived%7==0 then
return e.settleAccruedRent()end
return 0
end
function e.settleAccruedRent()local M=e.lease;local a=b.person
if not M or not a then return 0 end
local ca=z(M.unpaidExact-1e-9)if ca<=0 then return 0 end
M.unpaidExact=A(0.0,M.unpaidExact-ca)local eh=_(a.cash,ca)a.cash=a.cash-eh
local bY=ca-eh
if bY>0 then
local dZ=_(M.deposit or 0,bY)M.deposit=(M.deposit or 0)-dZ
bY=bY-dZ
if bY>0 then a.rentDebt=(a.rentDebt or 0)+bY end
end
return ca
end
function e.terminateLease()local M=e.lease;local a=b.person
if not M or not a then return 0 end
local dW=math.ceil((M.unpaidExact or 0)-1e-6)local a5=(M.deposit or 0)-dW
if a5>=0 then
a.cash=a.cash+a5
else
local bh=-a5
local bV=_(a.cash,bh)
a.cash=a.cash-bV
if bh>bV then a.rentDebt=(a.rentDebt or 0)+(bh-bV)end
end
e.lease=nil
e.syncHousing()b.dirty=true
return dW
end
function e.onHexEnter(fV)local fU=E.S(fV)if e.lease and fU~=e.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local eX=e.terminateLease()if bp then
bp.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..eX)end
end
e.syncHousing()end
function e.syncHousing()
local a=b.person
if not a then return end
local f=E.S(b.hero)local aI=f and e.ownedHome[f]if b.Trip and b.Trip.hotel(f)then a.housing,a.homeCid='hotel',0
elseif e.lease and e.lease.cid==f then a.housing,a.homeCid='rent',f
elseif aI and not aI.tenant then a.housing,a.homeCid='own',f
elseif f and f==a.home and not a.noKin then a.housing,a.homeCid='relatives',f
else a.housing,a.homeCid='none',0 end
end
function e.homePrice(d)local bb=e.weeklyRoomRent(d)if not bb then return nil end
local aw=av.econState(d)return z(bb*144*(aw.id=='boom'and 1.2 or aw.id=='decline'and 0.7 or 1))
end
function e.buyHome(f)local a=b.person;local d=E.Cities()[f]if not a or not d or d.ghost or e.ownedHome[f]then return false end
local aD=e.homePrice(d)if not aD then return false,c(false,'No houses for sale here.')end
if a.cash<aD then return false,c(false,'The house costs ')..b.dollars(aD)end
return p.tx(function()if e.lease and e.lease.cid==f then e.terminateLease()end
a.cash=a.cash-aD
local ck=av.monthlyRoomRent(d)or 40
e.ownedHome[f]={cond=8,upkeep=A(4,z(ck*0.18)),tenant=false,rentRate=ck}e.syncHousing()
b.log(c(false,'Home'),c(false,'Bought a house in '..E.title(d)..' for '..b.dollars(aD)..'.'))return true
end)end
function e.homeValue(f,k)k=k or e.ownedHome[f]local d=E.Cities()[f]
return k and Y((e.homePrice(d)or 200)*(k.f or 1)*(0.3+0.05*k.cond))or 0
end
function e.repairCost(f,k)k=k or e.ownedHome[f];return A(4,Y((e.homePrice(E.Cities()[f])or 300)*0.025*(k and k.f or 1)))end
e.flats={}function e.props(f)
local C={}if e.ownedHome[f]then C[1]=e.ownedHome[f]end
for K,k in ipairs(e.flats)do if k.cid==f then C[#C+1]=k end end
return C
end
function e.allProps()local C={}for f,k in pairs(e.ownedHome)do C[#C+1]={f,k}end
for K,k in ipairs(e.flats)do C[#C+1]={k.cid,k}end
return C
end
function e.addProp(f,k)if e.ownedHome[f]then k.cid=f;e.flats[#e.flats+1]=k else k.cid=nil;e.ownedHome[f]=k end
e.syncHousing()return k
end
function e.removeProp(f,k)if e.ownedHome[f]==k then
e.ownedHome[f]=nil
for i,y in ipairs(e.flats)do if y.cid==f then table.remove(e.flats,i);y.cid=nil;e.ownedHome[f]=y;break end end
else for i,y in ipairs(e.flats)do if y==k then table.remove(e.flats,i);break end end end
e.syncHousing()end
function e.moveInto(f,k)
local aq=e.ownedHome[f]if aq~=k then
for i,y in ipairs(e.flats)do if y==k then table.remove(e.flats,i);break end end
k.cid=nil;e.ownedHome[f]=k
if aq then aq.cid=f;e.flats[#e.flats+1]=aq end
end
k.tenant,k.mode=false,nil
if e.lease and e.lease.cid==f then e.terminateLease()end
e.syncHousing()end
function e.rentIncome(k,d,cI)cI=cI or k.mode
if cI=='rooms'or cI=='beds'then return b.Home.roomIncome(k,d)end
local b1=k.up or{}local i=(k.f or 1)*(0.5+0.06*k.cond)*(1+(b1.furn and 0.2 or 0)+(b1.pipes and 0.12 or 0)+(b1.power and 0.08 or 0)+(b1.stove and 0.05 or 0))
return A(1,Y((e.weeklyRoomRent(d)or 6)*i+0.5))end
function e.week(a,n)for K,P in ipairs(e.allProps())do
local f,k=P[1],P[2]local d=E.Cities()[f]a.cash=A(0,a.cash-A(1,z(k.upkeep/4)))if k.tenant and d and not d.ghost and k.cond>=3 then
local d5=e.rentIncome(k,d)a.cash=a.cash+d5
if n then n.earned=n.earned+d5 end
end
k.wear=(k.wear or 0)+(not k.tenant and 1 or(k.mode=='beds'or k.mode=='rooms')and(b.Home.count(k,'dorm')>0 and 4 or 3)or 2)if k.wear>=14 then
k.wear=0;k.cond=A(1,k.cond-1)
if k.cond==4 then b.log(c(false,'Home'),c(false,'Needs repair: ')..(b.Market and b.Market.homeName(k)or c(false,'house'))..', '..E.title(d)..'.')end
if k.cond==2 and k.tenant then b.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local M=e.lease
if M and(a.rentDebt or 0)>0 then
if a.cash>0 then
local bV=_(a.cash,a.rentDebt);a.cash=a.cash-bV;a.rentDebt=a.rentDebt-bV
end
if a.rentDebt>=2*(M.weekly or 8)then
e.terminateLease()b.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if n then n.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif n and a.rentDebt>0 then
n.stopReason=c(false,'The landlord demands unpaid rent: ')..b.dollars(a.rentDebt)
end
end
end
local function gl(D,v)local a,j=b.person,aQ[v]if(v==7 and a.tent)then b.err=c(false,'You already have a tent.');return end
if not e.canWear(v)and(q.curWeight(a)+j[4]>q.maxWeight(a)or q.curVolume(a)+j[5]>q.maxVolume(a))then
b.err=c(false,'Does not fit in your bag.');return
end
p.tx(function()D.locker[v]=(D.locker[v]or 1)-1;D.dirty=true
if D.locker[v]<=0 then D.locker[v]=nil end
if v==1 then a.rations=(a.rations or 0)+1
elseif v==2 then a.meds=(a.meds or 0)+1
elseif v==7 then a.tent=true
else e.bag[v]=(e.bag[v]or 0)+1 end
end)end
local function fj()local f=E.S(b.hero);local d=E.city(b.hero);local a=b.person
if not f or not d then b.screen='place';return end
local D=bp.swapActiveTown(f)b.header(c(false,'Shops'),c(false,'Bag ')..q.curWeight(a)..'/'..q.maxWeight(a)..c(false,' kg, ')..q.curVolume(a)..'/'..q.maxVolume(a)..c(false,' L  ·  shop cash $')..(D.cash or 0))
local bq={}for K,j in ipairs(aQ)do
if b.year>=j[7]and((D.stock[j[1]]or 0)>0 or e.hasItem(j[1]))then bq[#bq+1]=j end
end
if#bq==0 then b.wrap(c(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local t,H=b.pager(630,#bq,6)for i=t,H do
local j=bq[i]local h=72+(i-t)*92
local bi=e.localPrice(d,j)local bk=D.stock[j[1]]or 0
local d_=e.hasItem(j[1])b.card(8,h,464,86)b.bold(16,h+5,c(j[2],j[3]),300,19)b.text(318,h+7,j[4]..c(false,' kg · ')..j[5]..c(false,' L'),146,16,true)
b.text(16,h+27,e.note(j[1]),440,16)b.text(16,h+56,bk..c(false,' left')..(d_ and c(false,'  · owned')or''),124,16)if d_ and not j[9]then
b.btn(144,h+44,114,40,c(false,'Sell $')..A(1,Y(bi*0.55)),function()local bB,aN=e.sell(f,j[1]);b.err=not bB and(aN or c(false,'Not bought here.'))or nil
end)end
if bk>0 then
b.btn(260,h+44,98,40,c(false,'Store it'),function()local bB,aN=e.buy(f,j[1],true);b.err=bB and c(false,'Bought and put in storage (Housing).')or aN
end)b.btn(360,h+44,110,40,c(false,'Buy $')..bi,function()
local bB,aN=e.buy(f,j[1],false);b.err=not bB and aN or nil
end)end
end
b.bottom(b.go('place'))end
local function fh()local f=E.S(b.hero);local d=E.city(b.hero);local a=b.person
if not f or not d then b.screen='place';return end
e.syncHousing()
local bc=e.weeklyRoomRent(d)or 8
local D=bp.swapActiveTown(f)local K,cl,b0=b.Week.shelterInfo(a)b.header(c(false,'Housing'),c(false,'Now: ')..cl..'  ·  +'..b0..c(false,' a night'))local cj=e.props(f)
b.tabs({c(false,'Where I live'),c(false,'My property')..(#cj>0 and' · '..#cj or''),c(false,'Storage')})local M=e.lease
local aI=e.ownedHome[f]local h=208
if b.filter==1 then
if(a.rentDebt or 0)>0 then
b.btn(8,h,464,54,c(false,'Pay housing debt: $')..a.rentDebt,function()
if a.cash<=0 then b.err=c(false,'No money.');return end
p.tx(function()local o=_(a.cash,a.rentDebt);a.cash=a.cash-o;a.rentDebt=a.rentDebt-o end)end)h=h+62
end
if M and M.cid==f then
local bb=M.weekly or bc
b.card(8,h,464,62)b.bold(16,h+6,(M.kind=='dorm'and c(false,'Dorm bed')or M.kind=='apt'and c(false,'Rented flat')or c(false,'Room'))..' · $'..bb..c(false,'/wk'),444,19)
b.text(16,h+34,c(false,'Due so far $')..math.ceil(M.unpaidExact-1e-6)..c(false,'  ·  deposit $')..(M.deposit or 0),444,17)h=h+70
b.btn(8,h,464,54,c(false,'Move out (settled by days)'),function()b.confirm(c(false,'Move out?'),c(false,'The lease ends and the deposit covers what is due.')..((aI or f==a.home and not a.noKin)and''or c(false,' You will have no bed here.')),function()p.tx(e.terminateLease)end,c(false,'Move out'))
end)h=h+66
if aI then b.wrap(c(false,'Meanwhile your own property can be let: see My property.'),h,444,23)end
else
if aI and not aI.tenant then
b.card(8,h,464,62,function()b.estate=aI;b.screen='estate'end)
b.bold(16,h+6,c(false,'At home: ')..b.Market.homeName(aI),420,19)b.text(16,h+34,c(false,'condition ')..aI.cond..c(false,'/10 · tap to manage'),420,17)b.bold(446,h+18,'›',22,26)h=h+70
elseif a.housing=='relatives'then h=b.wrap(c(false,'You live with relatives, free. You may also rent.'),h,444,23)+8
elseif aI then h=b.wrap(c(false,'Your own place is let. Rent something simpler or move back in from My property.'),h,444,23)+8 end
local dk={{'dorm',c(false,'Dorm bed'),A(3,z(bc*0.65)),0,'+60'},
{'room',c(false,'Room'),bc,bc,'+75'},{'apt',c(false,'Apartment'),z(bc*1.65),z(bc*1.65),c(false,'+75, calmer')},}for K,N in ipairs(dk)do
b.card(8,h,464,62)b.bold(16,h+6,N[2]..' · $'..N[3]..c(false,'/wk'),320,19)
b.text(16,h+34,c(false,'energy ')..N[5]..(N[4]>0 and c(false,' · deposit $')..N[4]or c(false,' · no deposit')),320,16)b.btn(350,h+6,116,50,c(false,'Rent'),function()local bB,T=e.startLease(f,N[1]);b.err=not bB and T or nil
end)h=h+68
end
end
if e.homePrice(d)and p.screens.homes then b.btn(8,700,464,60,c(false,'Buy: flats and houses'),b.go('homes'))end
elseif b.filter==2 then
if#cj==0 then b.wrap(c(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local t,H=b.pager(640,#cj,5)for i=t,H do
local k=cj[i]local cq=208+(i-t)*84
b.card(8,cq,464,78,function()b.estate=k;b.screen='estate'end)b.bold(18,cq+8,b.Market.homeName(k),300,20)b.bold(322,cq+8,c(false,'cond. ')..k.cond..'/10',120,18,true)
b.text(18,cq+42,k.tenant and k.cond>=3 and(((k.mode=='beds'or k.mode=='rooms')and c(false,'let by the room · +$')or c(false,'let to a family · +$'))..e.rentIncome(k,d)..c(false,'/wk'))or k==aI and a.housing=='own'and(c(false,'you live here')..(b.Home.roomIncome(k,d)>0 and c(false,' · lodgers +$')..b.Home.roomIncome(k,d)or''))or b.Home.roomIncome(k,d)>0 and c(false,'rooms let · +$')..b.Home.roomIncome(k,d)or c(false,'empty, costs only'),420,18)
b.bold(446,cq+26,'›',22,26)end
if e.homePrice(d)and p.screens.homes then b.btn(8,700,464,60,c(false,'Buy more'),b.go('homes'))end
else
b.bold(16,h,c(false,'Stored in this town'),448,18)h=h+30
local bR={}for v,bk in pairs(D.locker or{})do if bk>0 then bR[#bR+1]=v end end
table.sort(bR)if#bR==0 then b.wrap(c(false,'Empty. Send things here from the shop.'),h,448,24)end
local t,H=b.pager(716,#bR,8)for i=t,H do
local v=bR[i];local j=aQ[v]b.btn(8,h+(i-t)*58,464,52,c(false,'Take: ')..c(j[2],j[3])..' x'..D.locker[v],function()gl(D,v)end)
end
end
b.bottom(b.go('place'))end
function e.pack()local H={}for i,L in pairs(e.bag)do if L>0 then H[#H+1]=i..':'..L end end
local M=e.lease
local fO=M and table.concat({M.cid,M.kind,M.weekly or 8,M.startDay,string.format('%.4f',M.unpaidExact or 0),M.deposit or 0},':')or''
local dj={}for f,k in pairs(e.ownedHome)do
dj[#dj+1]=table.concat({f,k.cond,k.upkeep,k.tenant and 1 or 0,k.rentRate},':')end
return table.concat(H,',')..'|'..fO..'|'..table.concat(dj,',')end
function e.unpack(ac)e.bag,e.lease,e.ownedHome,e.flats={},nil,{},{}
e.on,e.off={},{}if not ac or ac==''then return end
local eZ,dg,f0=ac:match('^([^|]*)|([^|]*)|(.*)$')for aO in(eZ or''):gmatch('[^,]+')do local i,L=aO:match('^(%d+):(%d+)$');if i then e.bag[tonumber(i)]=tonumber(L)end end
if dg and dg~=''then
local f,fF,bb,dp,gr,bO=dg:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')if f then
local eF=tonumber(bb)e.lease={cid=tonumber(f),kind=fF,weekly=eF,monthly=eF*4,startDay=tonumber(dp),unpaidExact=tonumber(gr),deposit=tonumber(bO)}
end
end
for aO in(f0 or''):gmatch('[^,]+')do
local f,e5,gs,gm,ga=aO:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')if f then e.ownedHome[tonumber(f)]={cond=tonumber(e5),upkeep=tonumber(gs),tenant=gm=='1',rentRate=tonumber(ga)}end
end
end
b.Items=e
p.reg('items_housing',{bagWeight=e.bagWeight,bagVolume=e.bagVolume,weeklyRoomRent=e.weeklyRoomRent,initTownState=e.initTownState,packTownState=e.packTownState,unpackTownState=e.unpackTownState,accrueRentNight=e.accrueRentNight,
settleAccruedRent=e.settleAccruedRent,terminateLease=e.terminateLease,onHexEnter=e.onHexEnter,pack=e.pack,unpack=e.unpack,week_end=e.week,extra=function()local eC={}for f,k in pairs(e.ownedHome)do eC[f]=k.wear or 0 end
return{on=e.on,off=next(e.off)and(function()local N={};for v in pairs(e.off)do N[#N+1]=v end;return N end)()or nil,fl=e.flats,wear=eC,nights=e.lease and e.lease.nightsLived or nil}end,setExtra=function(o)e.flats=o.fl or{}e.on,e.off=o.on or{},{};for K,v in ipairs(o.off or{})do e.off[v]=1 end
for f,O in pairs(o.wear or{})do if e.ownedHome[f]then e.ownedHome[f].wear=O end end
if e.lease then e.lease.nightsLived=o.nights or 0 end
end,deal_cards=function(bv)if e.lease then
local d=E.Cities()[e.lease.cid]bv[#bv+1]={
c(false,'Lease (')..(d and E.title(d)or'?')..'): $'..(e.lease.weekly or 8)..c(false,'/wk · due $')..z(e.lease.unpaidExact),b.go('housing')}end
end,screens={shop=fj,housing=fh},})
end
do
local b=p.V
local Y,_,A,z,F=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c=b.L
local E,q,bp=b.World,b.Hero,b.Store
local m={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function m.shelterInfo(a)local f=E.S(b.hero)local e=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),p.cfg.sleepDorm
end
if e and e.syncHousing then e.syncHousing()end
if a.housing=='hotel'then return'home',c(false,'Hotel'),p.cfg.sleepHome end
if f and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and e and e.lease and e.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),p.cfg.sleepDorm
end
local bT=a.housing=='own'and c(false,'Own home')
or a.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bT,p.cfg.sleepHome
elseif a.tent then
return'tent',c(false,'Tent'),p.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),p.cfg.sleepOpen
end
function m.shiftEnergyCost()local ak=b.Jobs and b.Jobs.current
if not ak then return 0 end
local fm=(ak.load==1 and 3 or ak.load==2 and 5 or 7)+(m.tempo=='hard'and 2 or 0)return fm*8+(q.trait(b.person,'lame')and ak.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(ak)or 0)
end
local function bx(a)local ak=b.Jobs and b.Jobs.current
local f=ak and ak.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=f,startCraft=f and q.craftLevel(a,f)or 0,}end
function m.dayLimit()local bK=b.Jobs and b.Jobs.current
local cA=bK and b.weekday()<=5 and bK.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bK.leaveUntil or 0)
return cA and 15*60 or 23*60,cA
end
function m.minutesLeft()return m.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function m.spend(eb)if m.minutesLeft()<eb then
local K,cA=m.dayLimit()b.err=cA and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local T=(b.hour or 8)*60+(b.minute or 0)+eb
b.hour,b.minute=Y(T/60),T%60
b.dirty=true
return true
end
local eK={[2]=31,[4]=42,[7]=56}
function m.dailyBurn(n)local df=n and n.loadToday or 1
return(df==3 and 34 or df==2 and 31 or 28)+(df>0 and m.tempo=='hard'and n and n.loadToday and 2 or 0)end
local function fd(a,n)local e0=m.dailyBurn(n)n.loadToday=nil
local ax=0
local bo=b.Jobs and b.Jobs.current
local ek=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if ek then ax=29
elseif E.S(b.hero)and a.cash>=2 then
local bX=m.foodPlan
local ew=(8-b.weekday())%7+1
if bX>2 and a.cash<bX*ew then bX=a.cash>=4*ew and 4 or 2 end
local fb=b.Events and b.Events.foodExtra()or 0
local bd=_(a.cash,bX+fb)a.cash=a.cash-bd
n.foodSpent=n.foodSpent+bd
ax=eK[bX]or 31
if bX>=7 then a.mood=F((a.mood or 60)+4,0,100);a.stress=A(0,(a.stress or 0)-2)end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;ax=40
elseif bo and E.S(b.hero)and(bo.owed or 0)+2<=bo.weeklyPay*(bo.shiftsDone or 0)/5 then
bo.owed=(bo.owed or 0)+2;ax=31
n.note=c(false,'Meals on account: they come off your pay.')
elseif E.S(b.hero)and a.satiety<45 then
ax=26;a.mood=F((a.mood or 60)-4,0,100);a.stress=_(100,(a.stress or 0)+2)n.note=(E.city(b.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not bo and not ek and E.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
n.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
a.satiety=F(a.satiety-e0+ax,0,100)if ax==0 and a.satiety<30 then
n.stopCode='hunger'n.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function m.passNight(n,cm)local a=b.person
if not a or not a.alive then return'dead'end
n=n or m.acc or bx(a)local e,ah=b.Items,b.Jobs
p.emit('day_step',a,n)if a.cash<4 and b.Biz then for K,y in ipairs(b.Biz.firms)do if y.cash>=15 then y.cash=y.cash-10;a.cash=a.cash+10;break end end end
fd(a,n)if e and e.lease then
local fW=(e.lease.weekly or 8)/7.0
e.accrueRentNight()n.rentAccrued=n.rentAccrued+fW
end
local cZ=cm or(m.shelterInfo(a))local du=cZ=='open'and E.city(b.hero)if du and not du.ghost and a.cash>=2 then
local dV=du.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-dV;n.rentAccrued=n.rentAccrued+dV;cZ='dorm'n.note=n.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local aq=a.health
q.sleepNight(a,cZ)if a.alive and a.health<35 and aq>a.health and not n.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
n.stopCode='ill';n.stopReason=c(false,'Health is running out: ')..z(a.health)..c(false,'. You need a doctor, food and a roof.')
end
local fT,bT,U=b.future(1)local f_=b.year
b.day=fT;b.date(bT);b.year=U;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
n.daysLived=n.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then q.birthday(a)end
if b.year>f_ then p.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if ah and ah.current then n.earned=n.earned+ah.closePayWeek(n)end
p.emit('week_end',a,n)end
if not a.alive then m.die(n);return'dead'end
if n.stopReason then return'paused'end
return'ok'end
m.finishDayEvening=m.passNight
function m.die(n)n=n or{}n.stopReason=c(false,'The hero passed away.')m.remainingDays,m.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if p.screens.bio_end then b.screen='bio_end'end
end
function m.travel(aT,cm,n)local a=b.person
n=n or bx(a)aT=A(1,z(aT))local ed=cm=='ride'and 24 or 22
while(b.hour or 8)+aT>=ed do
aT=aT-(ed-(b.hour or 8))if m.passNight(n,cm)=='dead'then return false,n end
if cm=='ride'then aT=aT-8 end
if aT<=0 then aT=0;break end
end
b.hour=_(22,(b.hour or 8)+A(0,aT))return a.alive,n
end
function m.restDay()local a=b.person
local n=bx(a)a.stress=A(0,(a.stress or 0)-12)a.mood=F((a.mood or 50)+6,0,100)
local bK=b.Jobs and b.Jobs.current
if bK and b.weekday()<=5 then bK.lastShiftDay=b.elapsed end
return m.passNight(n)end
function m.stepOneDay(n)local a=b.person
if not a or not a.alive then return'dead'end
n=n or bx(a)p.emit('morning',a,n)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return m.passNight(n,'dorm')end
if(a.illness or 0)>=2 then
n.stopCode='ill'n.sickDays=(n.sickDays or 0)+1
local D=m.passNight(n)if D~='dead'and(a.illness or 0)>=2 then
n.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return D
end
local eB=b.weekday()local ah=b.Jobs
if ah and ah.current and eB<=5 and ah.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local d=E.Cities()[ah.current.cid]if d and#d.cells>2 and a.cash>=1 and E.S(b.hero)==ah.current.cid then
a.cash=a.cash-1;n.transitSpent=n.transitSpent+1
end
n.loadToday=ah.current.load
local eG,dq=ah.workShift(m.tempo)n.daysWorked=n.daysWorked+(eG or 0)if(eG or 0)==0 then n.loadToday=nil end
if dq=='event'and ah.pendingEvent then
return'event'elseif type(dq)=='string'then
n.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'n.stopReason=dq
a.stress=A(0,(a.stress or 0)-8)return m.passNight(n)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif eB>=6 then
a.stress=A(0,(a.stress or 0)-12)a.mood=F((a.mood or 50)+6,0,100)end
return m.passNight(n)end
local function bM(n,gh)m.lastReport=n;m.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=p.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif gh then b.screen='week_report'else
local function j(az,aq)local o=z(az-(aq or az));return(o>=0 and'+'or'')..o end
b.err=n.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(false,'cash ')..j(a.cash,n.startCash)
..c(false,' · energy ')..j(a.energy,n.startEnergy)..c(false,' · food ')..j(a.satiety,n.startSatiety)..(n.daysWorked>0 and c(false,' · shift done')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=E.S(b.hero)and'place'or'map'end
end
end
m.afterTurn,m.newLedger=bM,bx
function m.resolveShiftChoice(dK)p.tx(function()if dK then dK()end
local n=m.acc or bx(b.person)m.acc=n
local bE=m.passNight(n)if bE=='paused'or bE=='dead'then bM(n,true);return end
if m.remainingDays>0 then m.advanceTurn()else bM(n,n.daysLived>1)end
end)end
function m.advanceTurn(fu)local a=b.person
if not a then return end
if not a.alive then m.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
p.tx(function()local cG=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bG=fu or(m.remainingDays>0 and m.remainingDays)or(cG and 7 or 1)local n=m.acc or bx(a)m.acc=n
b.weekTempo=m.tempo
b.cancel=nil
for j=1,bG do
b.busySub=c(false,'day ')..j..c(false,' of ')..bG
b.pause(6)local bE=m.stepOneDay(n)if bE=='event'then
if bG>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bE=m.passNight(n)else
m.remainingDays=bG-j
b.screen='shift_event'return
end
end
local f4=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bE=='paused'or bE=='dead'or f4 then
m.remainingDays=a.alive and A(0,bG-j)or 0
bM(n,true)return
end
if b.cancel then
b.cancel=nil
m.remainingDays=0
if j<bG then n.note=c(false,'Stopped by you.')end
bM(n,true)return
end
end
m.remainingDays=0
bM(n,bG>1 or n.daysLived>1)end)end
function m.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function fi()local cF=b.Jobs and b.Jobs.pendingEvent
if not cF then b.screen='place';return end
b.header(cF.title)local h=b.wrap(cF.desc,82,442,26)for u,eg in ipairs(cF.opts)do
b.btn(8,A(250,h+20)+(u-1)*76,464,68,eg[1],function()m.resolveShiftChoice(eg[2])
end)end
end
function m.diagnose(a,s)local gg,cl,b0=m.shelterInfo(a)local cn=m.shiftEnergyCost()local f=E.S(b.hero)if(a.illness or 0)>=1 or(s and s.stopCode=='ill')then
local d2=(a.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..q.illName(a.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=d2 and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if d2 then
p.tx(function()a.meds=a.meds-1;a.illness=A(0,(a.illness or 1)-1);q.heal(a,8)end)else
b.screen='clinic'end
end}end
if gg=='open'and(cn>b0 or a.energy<50 or(s and s.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..A(32,cn)..' needed per shift. Rent a room or dorm!'),
btn=f and c(false,'Find a room')or c(false,'Open the map'),act=b.go(f and'housing'or'map'),}end
if(s and s.stopCode=='exhausted')or a.energy<40 or(cn>0 and cn>b0)then
local dc=(m.tempo=='hard')return{title=dc and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=dc
and c(false,'Overtime burns '..cn..' energy/day while sleep restores +'..b0..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..a.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=dc and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()p.tx(function()m.tempo='normal';b.weekTempo='normal'm.restDay()end)end}end
if a.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..a.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(f and a.cash>=2)and c(false,'Eat at the canteen · $2, 45 min')or c(false,'Change the food plan'),
act=function()if f and a.cash>=2 then
if m.spend(45)then p.tx(function()a.cash=a.cash-2;a.satiety=F(a.satiety+42,0,100);a.mood=F((a.mood or 60)+5,0,100)end)end
else
m.foodPlan=A(4,m.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(a.stress or 0)..'/100)'),body=c(false,'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
btn=c(false,'How to calm down'),act=b.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),body=c(false,
'Sleep ('..cl..', +'..b0..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),btn=nil,act=nil,}end
function m.balance(a)local K,an,ax=m.shelterInfo(a)local bd=m.shiftEnergyCost()
if a.satiety<25 then ax=Y(ax*0.65)end
return ax-bd,an,ax,bd
end
local function fk()local a=b.person
b.header(c(false,'Week plan'))local ak=b.Jobs and b.Jobs.current
local eD=(ak and ak.weeklyPay or 0)+(b.Politics and b.Politics.mayorSalary and b.Politics.mayorSalary()or 0)
local bc=(b.Items and b.Items.lease and b.Items.lease.weekly)or 0
local bP=b.Events and b.Events.foodExtra()or 0
local eE=(m.foodPlan+bP)*7
local b8=0
for K,am in ipairs(b.EduLaw and b.EduLaw.loans or{})do if am.principal>0 then b8=b8+am.weeklyPay end end
local a5=eD-bc-eE-b8
b.bold(16,76,c(false,'A week: ')..(a5>=0 and'+'or'')..b.dollars(a5),448,24)b.text(16,110,c(false,'wages ')..b.dollars(eD)..c(false,' · rent ')..b.dollars(bc)..c(false,' · food ')..b.dollars(eE)..(b8>0 and(c(false,' · loan ')..b.dollars(b8))or''),448,17)
local function en(h,gp,dk,al,gd)b.bold(16,h,gp,448,18)for u,N in ipairs(dk)do
local o=8+(u-1)*157
b.btn(o,h+26,150,60,N[2],function()gd(N[1])end)if N[1]==al then b.box(o+3,h+29,144,54);b.ink(o+6,h+78,138,5)end
end
end
en(146,c(false,'Work pace'),{{'mentor',c(false,'Learn')},{'normal',c(false,'Normal')},{'hard',c(false,'Overtime')}},m.tempo,function(L)m.tempo=L;b.dirty=true end)
b.text(16,236,m.tempo=='mentor'and c(false,'skill grows faster, pay -10%')or m.tempo=='hard'and c(false,'pay +15%, much more tiring')or c(false,'usual pay and fatigue'),448,17)
en(268,c(false,'Food (per day)'),{{2,c(false,'Frugal $')..(2+bP)},{4,c(false,'Normal $')..(4+bP)},{7,c(false,'Hearty $')..(7+bP)}},m.foodPlan,function(L)m.foodPlan=L;b.dirty=true end)local dF,cl,ax,bd=m.balance(a)
b.line(14,368,466,368)b.bold(16,378,c(false,'Will your strength last')..': '..(dF>=0 and c(false,'yes')or c(false,'no')),448,20)local aN=c(false,'Bed: ')..cl..c(false,', sleep gives +')..ax..(bd>0 and(c(false,', a shift takes ')..bd)or'')..'. '
if dF<0 then aN=aN..(ax<=24 and c(false,'Find a roof first.')or c(false,'Slow down.'))end
b.wrap(aN,408,444,25,3)local de=m.remainingDays
if de>0 then
b.btn(8,490,464,58,c(false,'Live the paused days: ')..de,function()m.advanceTurn(de)end)
end
b.btn(8,556,228,64,c(false,'One week'),function()m.advanceTurn(7)end)b.btn(244,556,228,64,c(false,'One month'),function()b.confirm(c(false,'Live 30 days in a row?'),c(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()m.advanceTurn(30)end,c(false,'Live a month'))
end)b.bottom(b.go('deals'))end
local function fl()local s=m.lastReport;local a=b.person
if not s then b.screen='deals';return end
s.seen=true
b.header(c(false,'Result: ')..s.daysLived..c(false,' d'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local h=78
if s.stopReason then h=b.wrap(s.stopReason,h,444,28,4)+6;b.line(14,h,466,h);h=h+8
elseif s.note then h=b.wrap(s.note,h,444,26,2)+6 end
local a5=a.cash-(s.startCash or a.cash)b.bold(16,h,b.dollars(a.cash)..'  ('..(a5>=0 and'+'or'')..b.dollars(a5)..')',448,26)
h=h+38
local au={}if s.daysWorked>0 then au[#au+1]=c(false,'shifts: ')..s.daysWorked end
if s.earned>0 then au[#au+1]=c(false,'earned ')..b.dollars(s.earned)end
if(s.bizProfit or 0)~=0 then au[#au+1]=c(false,'business ')..b.dollars(s.bizProfit)end
if s.foodSpent+s.transitSpent>0 then au[#au+1]=c(false,'food and fares ')..b.dollars(s.foodSpent+s.transitSpent)end
if s.rentAccrued>=1 then au[#au+1]=c(false,'rent ')..b.dollars(z(s.rentAccrued))end
if(s.family or 0)~=0 then au[#au+1]=c(false,'family ')..(s.family>0 and'+'or'')..b.dollars(s.family)end
if(s.tax or 0)>0 then au[#au+1]=c(false,'taxes ')..b.dollars(s.tax)end
if#au>0 then h=b.wrap(table.concat(au,' · '),h,444,25,3)+6 end
if s.craftId then
local j=q.craftLevel(a,s.craftId)-(s.startCraft or 0)if j>0 then b.text(16,h,q.craftName(s.craftId)..' +'..j..' ('..q.craftLevel(a,s.craftId)..'/100)',448,19);h=h+30 end
end
local function cJ(fG,az,aq,eW)b.text(16,h,fG,130,20)b.box(150,h+4,180,16)local y=F(z(176*az/100),0,176)if y>0 then b.ink(152,h+6,y,12)end
local j=z(az-(aq or az))b.bold(340,h,z(az)..(j~=0 and('  '..(j>0 and'+'or'')..j)or'')..(eW and'  !'or''),126,19)
h=h+32
end
h=h+4
cJ(c(false,'Health'),a.health,s.startHealth,a.health<35)cJ(c(false,'Energy'),a.energy,s.startEnergy,a.energy<25)cJ(c(false,'Food'),a.satiety,s.startSatiety,a.satiety<35)cJ(c(false,'Stress'),a.stress or 0,s.startStress,(a.stress or 0)>=60)
if s.diary and h<420 then h=b.wrap(c(false,'From the diary: ')..s.diary,h+6,444,23,4)end
local b9=m.diagnose(a,s)if b9.btn and b9.act and a.alive then
h=b.wrap(b9.body,h+8,444,23,4)+8
b.btn(8,_(h,560),464,60,b9.btn,b9.act)elseif b.Facts and h<510 then b.line(14,h+14,466,h+14);b.wrap(b.Owner.news()or b.Alive.news()or c(false,'Did you know? ')..b.Facts.line(),h+24,444,24,4)end
if m.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c(false,'Carry on, days left: ')..m.remainingDays,function()m.advanceTurn(m.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c(false,'Close'))
end
function m.pack()return table.concat({m.tempo,m.foodPlan,m.remainingDays},':')end
function m.reset()m.tempo,m.foodPlan,m.remainingDays,m.acc,m.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function m.unpack(ac)
m.reset()if not ac or ac==''then return end
local ds,fv,f6=ac:match('^([^:]+):(%d+):(%d+)$')if ds then m.tempo=ds;m.foodPlan=tonumber(fv)or 4;m.remainingDays=tonumber(f6)or 0;b.weekTempo=ds end
end
b.Week=m
p.reg('time_week',{advanceTurn=m.advanceTurn,
stepOneDay=m.stepOneDay,pack=m.pack,unpack=m.unpack,deal_cards=function(bv)bv[#bv+1]={c(false,'Week plan: pace and food'),b.go('week_plan')}if m.lastReport then bv[#bv+1]={c(false,'Last result'),b.go('week_report')}end
end,screens={shift_event=fi,week_plan=fk,week_report=fl,},})
end
