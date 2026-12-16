local p=L17
do
local b=p.V
local X,_,z,y,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,aK,aO=b.L,b.esc,b.unesc
local D=b.World
local v={visited={},seenDay={},facts={},contacts={},activeCid=nil,}local function em(et)
if not et then return''end
local B={}for i,x in pairs(et)do
B[#B+1]=table.concat({aK(i),aK(tostring(x.val or'')),x.obsDay or 0,x.gotDay or 0,aK(x.src or''),x.conf or 1,aK(tostring(x.oldVal or'')),x.oldDay or 0},'~')end
return table.concat(B,'\n')end
local function fa(ab)
local B={}if not ab or ab==''then return B end
for fI in ab:gmatch('[^\n]+')do
local a={}for aN in(fI..'~'):gmatch('([^~]*)~')do a[#a+1]=aN end
if a[1]and a[1]~=''then
B[aO(a[1])]={val=aO(a[2]or''),obsDay=tonumber(a[3])or 0,gotDay=tonumber(a[4])or 0,
src=aO(a[5]or''),conf=tonumber(a[6])or 1,oldVal=a[7]~=''and aO(a[7])or nil,oldDay=tonumber(a[8])or 0,}end
end
return B
end
function v.ensureCity(f)if not f or f<=0 then return nil end
if v.activeCid==f and v.facts[f]then return v.facts[f]end
if v.activeCid and v.facts[v.activeCid]and b.Store then
b.Store.writeCityNotes(v.activeCid,em(v.facts[v.activeCid]))v.facts[v.activeCid]=nil
end
v.activeCid=f
local ab=b.Store and b.Store.readCityNotes(f)or nil
v.facts[f]=fa(ab)return v.facts[f]end
function v.record(f,cN,dw,gg,e5,cf)local bM=v.ensureCity(f)if not bM then return end
local al=bM[cN]local dK=e5 and 2 or 1
local ec=b.elapsed or 0
cf=cf or ec
if al then
if al.conf==2 and dK<2 and cf<=al.obsDay then
al.oldVal=tostring(dw);al.oldDay=cf
return
end
if tostring(al.val)~=tostring(dw)then
al.oldVal=al.val;al.oldDay=al.obsDay
end
end
bM[cN]={val=tostring(dw),obsDay=cf,gotDay=ec,
src=gg or c(false,'in person'),conf=dK,oldVal=al and al.oldVal or nil,oldDay=al and al.oldDay or 0,}b.dirty=true
end
function v.get(f,cN)local bM=v.ensureCity(f)return bM and bM[cN]or nil
end
function v.isStale(dR,by)if not dR then return true end
local V=(b.elapsed or 0)-(dR.obsDay or 0)local fH=by=='vacancy'and p.cfg.vacancyFreshDays or by=='price'and p.cfg.priceFreshDays or 30
return V>fH
end
function v.onArrive(f)if not f or f<=0 then return end
if not v.visited[f]then v.visited[f]=b.elapsed or 0 end
v.seenDay[f]=b.elapsed or 0
v.ensureCity(f)end
function v.level(f)local d=f and D.Cities()[f]if not d then return 0 end
if v.visited[f]or D.S(b.hero)==f or(b.year or 1932)>=1990 then return 2 end
if v.seenDay[f]or(b.year or 1932)>=1920 then return 1 end
if d.country==D.C(b.hero)or(d.pop or 0)>=18000 or(d.class or 1)>=3 then return 1 end
local cs=D.Countries()if cs[d.country]and cs[d.country].cap==f then return 1 end
if b.hero and d.cells and d.cells[1]then
local fz,fA=D.xy(b.hero);local b5,b6=D.xy(d.cells[1])
if(math.abs(fz-b5)+math.abs(fA-b6))<=20 then return 1 end
end
return 0
end
function v.approxPop(d,ax)if not d or d.ghost then return c(false,'deserted')end
local a=d.pop or 0
if(ax or 1)>=2 or b.debug then
if a>=1000000 then return string.format('%.1f',a/1000000)..c(false,'M')end
if a>=1000 then
local i=y(a/100)/10
local T=(i==X(i))and tostring(X(i))or string.format('%.1f',i)return T..c(false,'k')end
return a..c(false,' pop.')elseif ax==1 then
if a>=1000000 then return'~'..y(a/1000000)..c(false,'M')elseif a>=90000 then return'~'..(y(a/10000)*10)..c(false,'k')
elseif a>=10000 then return'~'..(y(a/5000)*5)..c(false,'k')elseif a>=1500 then return'~'..z(2,y(a/1000))..c(false,'k')else return c(false,'<1.5k')end
end
return a>=15000 and c(false,'large')or c(false,'small')end
function v.publicSummary(f)
local d=f and D.Cities()[f]if not d then return nil end
local au=b.Civic
local ax=v.level(f)local ch=v.approxPop(d,ax)local av=au and au.econState and au.econState(d)or{id='stable',tag=c(false,'Normal'),desc=''}local d5=d.ghost and c(false,'Ruins')or d.class==1 and c(false,'Village')or c(false,'City')
local fv=d.ghost and c(false,'Ruins')or d.class==1 and c(false,'Village')or d.class>=3 and c(false,'Major city')or c(false,'Town')if d.ghost then
return{lvl=ax,popStr=ch,econTag=av.tag,mapSub=d5..' · '..ch,lines={c(false,'Once inhabited, the settlement now stands deserted.'),
c(false,'Clinics, shops and schools are closed.'),}}end
local d_=d.services and d.services[3]and d.services[3].open>0
local d2=d.services and d.services[2]and d.services[2].open>0
local dZ=(d.class or 1)>=2
local fw=d.services and d.services[1]and d.services[1].open>0
local a9={}if d_ then a9[#a9+1]=c(false,'Clinic')end
if d2 then a9[#a9+1]=c(false,'Uni')elseif dZ then a9[#a9+1]=c(false,'College')end
if d.station then a9[#a9+1]=c(false,'Rail')end
local bG=au and au.meanWeeklyWage and au.meanWeeklyWage(d)or 28
local eT=y(bG*(av.mult or 1.0))local fJ=fv..' ('..ch..c(false,' pop.). ')..(av.desc or'')..(ax>=1 and(c(false,' Avg pay: ~$')..eT..c(false,'/wk.'))or'')local fc=d_ and c(false,'Healthcare: hospital is open with doctors on duty.')
or(d.services and d.services[3])and c(false,'Healthcare: local hospital is currently closed.')or c(false,'Healthcare: no hospital here — locals travel to nearby towns.')
local fm=d2 and c(false,'Education: has school, college, and a University!')or dZ and c(false,'Education: school and trade college open (no University).')
or fw and c(false,'Education: local school only.')or c(false,'Education: no schools or colleges here.')local fC=(d.now or 0)>0 and(c(false,'Industry: ')..D.product(d,1)..((d.now or 0)>1 and(', '..D.product(d,2))or''))
or c(false,'Economy: small shops and local farms')local du=d.air and c(false,' · Rail & airport')or d.station and c(false,' · Rail station')or c(false,' · Road access')
if b.Prison and b.Prison.has(f)then du=du..c(false,' · Prison')end
return{lvl=ax,popStr=ch,econTag=av.tag,badge=table.concat(a9,' · '),mapSub=d5..' · '..ch..' · '..av.tag,lines={fJ,fc,fm,fC..du},
}end
function v.verbalThemes(d)if not d then return{}end
if d.ghost then
local aM=c(false,'Streets stand empty, shutters nailed shut.')return{{c(false,'Cleanliness'),aM},{c(false,'Health & care'),c(false,'No one left to treat the sick.')},
{c(false,'Comfort'),c(false,'All public utilities have stopped.')},{c(false,'Safety'),c(false,'No patrols; houses stand abandoned.')},}end
local j=d.d
local e1=j.clean>=8 and c(false,'Streets and yards are tidy; water runs steadily.')
or j.clean>=5 and c(false,'Main streets are clean, though water cuts happen in the evening.')or c(false,'Trash piles up by houses and locals complain about unsafe water.')
local gf=(d.risk or 50)>=58 and c(false,'Many people cough in queues. ')or c(false,'Passers-by look healthy. ')local fd=not d.services[3]and c(false,'There is no hospital in this settlement.')
or d.services[3].open==0 and c(false,'The local hospital is closed.')or j.care>=7 and c(false,'Locals praise the doctors; admissions are open.')or c(false,'Doctors see patients, but the queue stretches outside.')
local dD=y((j.clean+j.care+j.safe)/3)local e4=dD>=7 and c(false,'Overall living feels comfortable. ')or dD>=5 and c(false,'Daily life is modest but manageable. ')or c(false,'Life here is rough and services struggle. ')
local f2=(d.power or 0)>=65 and c(false,'Power runs without outages.')or c(false,'Evening outages are common.')local d1=d.services[4]and d.services[4].open>0
local cM
if j.safe>=8 then
cM=d1 and c(false,'A patrol watches the square; evenings are calm.')
or c(false,'Evenings on the streets are quiet and calm.')elseif j.crimes>0 then
cM=(d1 and c(false,'Patrols are rare; ')or c(false,'There is no police post here; '))..c(false,'at the market people warn to watch your pockets.')
else
cM=c(false,'The mood is cautious, though no thefts are reported.')end
return{{c(false,'Cleanliness'),e1},{c(false,'Health & care'),gf..fd},{c(false,'Comfort'),e4..f2},
{c(false,'Safety'),cM},}end
function v.addContact(an,cK,f,ew)for J,g in ipairs(v.contacts)do
if g.name==an and g.cid==f then
g.trust=E((g.trust or 50)+(ew or 0),0,100)b.dirty=true
return g
end
end
local aV={id=#v.contacts+1,name=an,role=cK,cid=f,trust=E(14+(ew or 0),0,100)}
v.contacts[#v.contacts+1]=aV
b.dirty=true
return aV
end
function v.cityScale(d)if not d or d.ghost or not d.d then return{}end
local au,j,dq=b.Civic,d.d,d.services or{}local function ao(i)return dq[i]~=nil and dq[i].open>0 end
local function co(A,t,G,g,M)return A>=8 and t or A>=6 and G or A>=4 and g or M end
local av=au.econState(d)local cj=b.Items and b.Items.weeklyRoomRent and b.Items.weeklyRoomRent(d)or 8
local bG=y((au.meanWeeklyWage(d)or 25)*(av.mult or 1))local B={}local function aa(...)local r={...}if b.Story and b.Story.whyTown then r[5]=r[5]..b.Story.whyTown(d.id or D.S(d.cells[1]),r[1])end
B[#B+1]=r
end
aa('clean',c(false,'Cleanliness'),E(j.clean,1,10),co(j.clean,c(false,'tidy streets, clean water'),c(false,'mostly clean'),c(false,'rubbish and water cuts'),c(false,'dirty, better boil the water')),
c(false,'Water ')..y(d.water or 0)..c(false,'%, sewage ')..y(d.sewer or 0)..c(false,'%, rubbish removal ')..y(d.waste or 0)..'%.'..((d.now or 0)>=2 and c(false,' Factories smoke.')or''),j.clean<=3 and c(false,'You fall ill noticeably more often.')or c(false,'No harm to your health.'),
{{c(false,'Housing'),'housing'},{c(false,'Town Hall'),'politics'}})local c0=ao(3)and E(j.care,1,10)or _(3,E(j.care,1,10))aa('care',c(false,'Medicine'),c0,not dq[3]and c(false,'no hospital here')or not ao(3)and c(false,'the hospital is closed')
or co(c0,c(false,'good doctors, no queues'),c(false,'open every day'),c(false,'queues from dawn'),c(false,'almost never any room')),ao(3)and(c(false,'Doctors in town: ')..(j.doctors or 0)..'.')or c(false,'People go to other towns for treatment.'),
c0<=3 and c(false,'Illness is dangerous here: keep medicine in your bag.')or c(false,'A visit costs from $6; once a week there is a free queue.'),{{c(false,'Clinic'),'clinic'},{c(false,'Buy medicine'),'shop'}})
aa('safe',c(false,'Safety'),E(j.safe,1,10),co(j.safe,c(false,'calm evenings'),c(false,'rare thefts'),c(false,'watch your pockets'),c(false,'stay home after dark')),
(ao(4)and c(false,'Police are at work. ')or c(false,'No police. '))..c(false,'Incidents a year: ')..b.num(j.crimes or 0)..'.',j.safe>=7 and c(false,'The law is strict: offenders are almost surely caught.')or c(false,'Raids are rarer, but so is help.'),
{{c(false,'Law and court'),'law',1},{c(false,'Town Hall'),'politics'}})local bx=av.id=='boom'and 9 or av.id=='stable'and 7 or av.id=='stagnant'and 4 or 2
if bG>=40 then bx=bx+1 elseif bG<22 then bx=bx-1 end
bx=E(bx,1,10)aa('work',c(false,'Work'),bx,b.lower(av.tag)..c(false,', about $')..bG..c(false,' a week'),
av.desc,(d.now or 0)>0 and(c(false,'Main industry: ')..D.product(d,1)..'.')or c(false,'No factories: shops, farms and workshops.'),{{c(false,'Vacancies'),'jobs',1},{c(false,'Own business'),'business',2}})
local eo=bG>0 and(cj+14)/bG or 1
local aC=E(y(11-eo*12),1,10)aa('price',c(false,'Prices'),aC,co(aC,c(false,'cheap to live'),c(false,'bearable'),c(false,'dear for a newcomer'),c(false,'hard to afford'))..c(false,', a room $')..cj,
c(false,'A room and plain food take ')..E(y(eo*100),5,200)..c(false,'% of the usual wage.'),c(false,'A dorm bed costs a third less than a room.'),
{{c(false,'Housing'),'housing'},{c(false,'Shops'),'shop'}})local c5=ao(2)and 10 or(d.class or 1)>=2 and 6 or ao(1)and 4 or 1
aa('edu',c(false,'Education'),c5,ao(2)and c(false,'there is a university')or c5==6 and c(false,'school and college')or c5==4 and c(false,'a school only')or c(false,'nowhere to study'),
c(false,'A diploma opens jobs that pay one and a half to two times more.'),ao(2)and c(false,'You can get a degree here.')or c(false,'You will have to travel for a university.'),
{{c(false,'Study'),'edu_law',1},{c(false,'Newspaper'),'press'}})local d8=not d.roadNet or d.roadNet==D.mainNet
local cO=E(1+(d8 and 3 or 0)+(d.station and 3 or 0)+(d.air and 2 or 0)+((j.road or 5)>=7 and 1 or 0),1,10)aa('way',c(false,'Transport'),cO,(d.air and c(false,'train, coach, plane'))or(d.station and c(false,'there is a station'))or(d8 and c(false,'road and coach only'))or c(false,'hardly any roads'),
c(false,'Road quality ')..(j.road or 5)..'/10.',cO<=4 and c(false,'Leaving is harder: try lifts or your own cart.')or c(false,'Neighbouring towns are easy to reach.'),
{{c(false,'Tickets'),'transit',1},{c(false,'Hitchhike'),'transit',3}})local dJ=E(y((j.clean+j.care+j.safe)/3*0.7+(d.power or 50)/100*3),1,10)aa('comf',c(false,'Comfort'),dJ,co(dJ,c(false,'pleasant to live in'),c(false,'ordinary life'),c(false,'modest life'),c(false,'life is hard')),
(d.power or 0)>=65 and c(false,'Power runs without outages.')or c(false,'The lights go out in the evenings.'),c(false,'Combines cleanliness, medicine, safety and power.'),
{{c(false,'Go for a walk'),'go_walk'},{c(false,'People'),'place',3}})return B
end
function v.visitedCityIds()local B={}for f in pairs(v.visited)do B[#B+1]=f end
return B
end
function v.pack()if v.activeCid and v.facts[v.activeCid]and b.Store then
b.Store.writeCityNotes(v.activeCid,em(v.facts[v.activeCid]))end
local dx={}for f,j in pairs(v.visited)do
dx[#dx+1]=f..':'..j..':'..(v.seenDay[f]or j)end
local c1={}for J,g in ipairs(v.contacts)do
c1[#c1+1]=table.concat({aK(g.name),aK(g.role),g.cid,g.trust},':')
end
return table.concat(dx,',')..'|'..table.concat(c1,';')end
function v.unpack(ab)v.visited,v.seenDay,v.facts,v.contacts,v.activeCid={},{},{},{},nil
if not ab or ab==''then return end
local gq,e6=ab:match('^([^|]*)|(.*)$')for dc in(gq or''):gmatch('[^,]+')do
local f,fr,dn=dc:match('^(%d+):(%d+):(%d+)$')if f then f=tonumber(f);v.visited[f]=tonumber(fr);v.seenDay[f]=tonumber(dn)end
end
for dc in(e6 or''):gmatch('[^;]+')do
local bS,f6,f,cO=dc:match('^([^:]*):([^:]*):(%d+):(%d+)$')
if bS then
v.contacts[#v.contacts+1]={id=#v.contacts+1,name=aO(bS),role=aO(f6),cid=tonumber(f),trust=tonumber(cO)}end
end
end
b.Know=v
p.reg('knowledge',v)
end
do
local b=p.V
local X,_,z,y,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,b1=b.L,b.Ltbl
local D,au,v=b.World,b.Civic,b.Know
local cv={'Илья','Марк','Павел','Антон','Виктор','Лев','Роман','Олег','Пётр','Фёдор','Егор','Яков'}
local cu={'Анна','Вера','Елена','Нина','Ольга','Софья','Мария','Клара','Дина','Зоя','Рита','Лида'}local cS={'Arthur','Martin','Paul','Anton','Victor','Leo','Roman','Oscar','Peter','Theo','Evan','Jacob'}local cR={'Anna','Vera','Helen','Nina','Olga','Sophia','Maria','Clara','Dina','Zoe','Rita','Lydia'}
local cU={'открытый человек','бывалый мастер','любит поговорить','сдержанный нрав','душа компании','знает всех в округе'}local eS={'warm & open','seasoned veteran','loves a good chat','quiet & reserved','life of the cafe','knows everyone around'}
local F={selectedNpc=nil,lastLine=nil,helpedDay={},lastReqDay=-40,talkDay={},lastReqTpl=0,friendReqDay={},pendingReq=nil,owedReturns={},}function F.friendTier(bn)bn=bn or 10
if bn>=80 then return c(false,'Close friend')
elseif bn>=55 then return c(false,'Friend')elseif bn>=30 then return c(false,'Buddy')elseif bn>=12 then return c(false,'Acquaintance')else return c(false,'Stranger')end
end
function F.findTrust(f,an)for J,g in ipairs(v.contacts)do
if g.cid==f and g.name==an then return g.trust or 15 end
end
return 10
end
function F.bond(bT,A)local g=v.addContact(bT.name,bT.role,bT.cid,0)local bR=bT.cid..':'..bT.name
local dV=F.talkDay[bR]~=(b.elapsed or 0)local eh=g.trust or 14
if dV then
F.talkDay[bR]=b.elapsed or 0
g.trust=E(eh+(b.Story and b.Story.trustGain(b.person,A)or A),0,100)end
if eh<55 and g.trust>=55 then
b.log(c(false,'Friends'),c(false,'A new friend: ')..bT.name..'.')end
return g,dV
end
function F.townPeople(f)
local d=D.Cities()[f]if not d or d.ghost then return{}end
local s,ag=b.Hero,b.Jobs
local c3=b.Under and b.Under.deadNpcs or{}local aA={}for aI=1,5 do
local bm,a2,bf,ey=f*61+aI*17,nil,nil,nil
for J=0,4 do
bf=(bm%2==0)local ca=bf and b1(cu,cR,(bm%#cu)+1)
or b1(cv,cS,(bm%#cv)+1)local eq=au.mayor({originId=f*13+aI*7}):match('%S+$')or''a2=ca..' '..eq
if bf then
local ed;for J,g in ipairs(v.contacts)do if g.name==a2 then ed=true end end
if not ed and not c3[a2]then a2=ca..' '..b.Family.surname(eq,true)end
end
if not c3[a2]then break end
if b.Owner and b.Owner.gone(a2)>0 then ey=true;break end
bm=bm+1009
end
if not ey and not c3[a2]then
local V=20+(bm*3)%42
local bV,bY,aR
if aI<=2 and ag and ag.current and ag.current.cid==f then
aR=ag.current.craftId or 3
bV=c(false,'Coworker')bY=(aI==1 and c(false,'Colleague · ')or c(false,'Senior · '))..s.craftName(aR)elseif aI==1 then
aR=1
bV=c(false,'Workshop')bY=s.craftName(aR)
elseif aI==2 then
aR=(d.now>0 and ag and ag.craftForCityPlant and ag.craftForCityPlant(d))or 4
bV=c(false,'Factory gate')bY=s.craftName(aR)elseif aI==3 or aI==4 then
aR=aI==3 and 9 or((f+aI)%8+1)bV=c(false,'At cafe')
bY=aI==3 and c(false,'Cafe host')or(c(false,'Local · ')..s.craftName(aR))else
aR=12
bV=c(false,'Neighbor')bY=(d.services and d.services[3]and d.services[3].open>0)and c(false,'Clinic medic')or c(false,'Old-timer')
end
local gn=b1(cU,eS,(bm%#cU)+1)local bn=F.findTrust(f,a2)aA[#aA+1]={slot=aI,cid=f,name=a2,age=V,place=bV,role=bY,craftId=aR,trait=gn,tr=(bm%#cU)+1,trust=bn,fem=bf,
}end
end
return aA
end
function F.tryTriggerFriendRequest(n,c7)if F.pendingReq then return true end
if b.jailed and b.jailed()then return false end
local cJ=b.elapsed or 0
if not c7 and(cJ-(F.lastReqDay or-40))<28 then return false end
local dN=D.S(b.hero)local b4={}for fB,g in ipairs(v.contacts)do
local fG=F.friendReqDay[g.name]or-99
if(g.trust or 0)>=32 and g.cid==dN and(c7 or(cJ-fG)>=56)then
b4[#b4+1]={idx=fB,c=g}end
end
if#b4==0 then return false end
if not c7 and b.rollHero(100)>22 then return false end
local eg=b4[b.rollHero(#b4)]local g=eg.c
local a=b.person
local cd=b.Politics and b.Politics.mayorCid==dN
local cF=b.Jobs and b.Jobs.current~=nil
local aU={1,2,3,4}if cF then aU[#aU+1]=5 end
if cd or(a and a.hasRec)then aU[#aU+1]=6 end
local ap=aU[b.rollHero(#aU)]if ap==F.lastReqTpl and#aU>1 then
ap=aU[1]==ap and aU[2]or aU[1]end
F.lastReqTpl=ap
F.lastReqDay=cJ
F.friendReqDay[g.name]=cJ
local e8=(cF and z(6,y(b.Jobs.current.weeklyPay/5)))or 10
local R=ap==1 and(24+b.rollHero(5)*6)or ap==2 and 30
or ap==3 and 10
or ap==4 and 8
or ap==5 and e8
or 16
F.pendingReq={idx=eg.idx,name=g.name,role=g.role,cid=g.cid,
tpl=ap,amt=R,}if n then
n.stopReason=c(false,'Friend ('..g.name..') asks for help!')end
b.screen='friend_req'return true
end
local function fe()local ai=F.pendingReq;local a=b.person
if not ai or not a then b.screen='place';return end
local g=v.contacts[ai.idx]local c2=g and g.trust or 40
local ap=ai.tpl or 1
local R=ai.amt or 24
local c9=z(4,y(R*0.4))b.header(c(false,'A friend asks'),ai.name..' · '..F.friendTier(c2)..' '..c2..'/100')
local a1,bI,bz,bu,bt,bC,bB
if ap==1 then
a1=c(false,'"Family medical emergency — I urgently need $'..R..' for two weeks. Times are tight, can you lend it?"')
bu=a.cash>=R
bt=a.cash>=c9
bI=c(false,'Lend $'..R..' (+14 trust, delay risk)')bz=c(false,'Give $'..c9..' gift (+4 trust)')bC=function()
a.cash=a.cash-R
local f4=(c2>=72)or(b.rollHero(100)<=75)F.owedReturns[#F.owedReturns+1]={name=ai.name,amt=f4 and R or y(R*0.5),fullAmt=R,dueDay=(b.elapsed or 0)+14}if g then g.trust=E(g.trust+14,0,100)end
b.log(c(false,'Friends'),c(false,'Lent $'..R..' to '..ai.name))
end
bB=function()a.cash=a.cash-c9
if g then g.trust=E(g.trust+4,0,100)end
end
elseif ap==2 then
a1=c(false,'"Landlord threatens eviction — need a $'..R..' guarantee deposit for two weeks!"')
bu=a.cash>=R
bt=a.cash>=10
bI=c(false,'Post $'..R..' deposit (+10 stress, +15 trust)')bz=c(false,'Chip in -$10 only (-2 trust)')bC=function()
a.cash=a.cash-R;a.stress=E((a.stress or 0)+10,0,100)local br=(b.rollHero(100)<=80)and R or y(R*0.6)F.owedReturns[#F.owedReturns+1]={name=ai.name,amt=br,fullAmt=R,dueDay=(b.elapsed or 0)+14}if g then g.trust=E(g.trust+15,0,100)end
b.log(c(false,'Friends'),c(false,'Backed '..ai.name..' with $'..R))end
bB=function()a.cash=a.cash-10;if g then g.trust=z(0,g.trust-2)end
end
elseif ap==3 then
a1=c(false,
'"Workshop beam cracked! Need heavy hauling all weekend plus $'..R..' in hardware — exhausting work..."')bu=a.cash>=R and a.energy>=30 and a.health>25
bt=a.cash>=(R+8)bI=c(false,'Haul yourself (-$'..R..', -34 en, +18 stress)')
bz=c(false,'Pay movers (-$'..(R+8)..', save health)')bC=function()a.cash=a.cash-R;a.energy=z(0,a.energy-34)a.stress=E((a.stress or 0)+18,0,100);a.health=z(1,a.health-4)if g then g.trust=E(g.trust+14,0,100)end
b.log(c(false,'Friends'),c(false,'Heavy repair for '..ai.name))end
bB=function()a.cash=a.cash-(R+8);if g then g.trust=E(g.trust+8,0,100)end
end
elseif ap==4 then
a1=c(false,
'"Moving elderly parents across town — need $'..R..' for transport and heavy lifting on stairs."')bu=a.cash>=R and a.energy>=26
bt=a.energy>=18
bI=c(false,'Pay & lift (-$'..R..', -28 en, +14 stress)')
bz=c(false,'Help 1h (-16 en, +6 stress, -3 trust)')bC=function()a.cash=a.cash-R;a.energy=z(0,a.energy-28);a.stress=E((a.stress or 0)+14,0,100)if b.EduLaw and b.EduLaw.course then b.EduLaw.course.missed=(b.EduLaw.course.missed or 0)+1 end
if g then g.trust=E(g.trust+12,0,100)end
b.log(c(false,'Friends'),c(false,'Helped '..ai.name..' move house.'))end
bB=function()a.energy=z(0,a.energy-16);a.stress=E((a.stress or 0)+6,0,100)
if g then g.trust=z(0,g.trust-3)end
end
elseif ap==5 then
a1=c(false,'"Boss will fire me if I miss tomorrow — can you cover for me at the cost of your own shift pay (-$'..R..')?"')
bu=(a.cash>=R or(b.Jobs and b.Jobs.current and(b.Jobs.current.shiftsDone or 0)>=1))and a.energy>=24
bt=true
bI=c(false,'Cover shift (-$'..R..', +15 stress, +15 trust)')bz=c(false,'Plead with foreman (+8 stress, -4 trust)')
bC=function()if b.Jobs and b.Jobs.current and(b.Jobs.current.shiftsDone or 0)>=1 then
b.Jobs.current.shiftsDone=b.Jobs.current.shiftsDone-1
else
a.cash=z(0,a.cash-R)end
a.energy=z(0,a.energy-24);a.stress=E((a.stress or 0)+15,0,100)if g then g.trust=E(g.trust+15,0,100)end
b.log(c(false,'Friends'),c(false,'Covered shift for '..ai.name))end
bB=function()a.stress=E((a.stress or 0)+8,0,100);if g then g.trust=z(0,g.trust-4)end
end
else
local cd=b.Politics and b.Politics.mayorCid==ai.cid
a1=cd
and c(false,'"You are Mayor now! Can you quietly cancel a shop fine for my brother? Folks dislike nepotism..."')
or c(false,'"You have a solid reputation! Will you stake your good name to vouch for my nephew?"')bu=true
bt=a.cash>=14
bI=cd and c(false,'Waive fine (-8% approval, +14 trust)')
or c(false,'Spend recommendation (+12 stress, +14 trust)')bz=c(false,'Give $14 toward the fine honestly (+5 trust)')bC=function()if cd and b.Politics and b.Politics.changeApproval then
b.Politics.changeApproval(ai.cid,-8)else
a.hasRec=false;a.stress=E((a.stress or 0)+12,0,100)end
if g then g.trust=E(g.trust+14,0,100)end
b.log(c(false,'Friends'),c(false,'Risked reputation for '..ai.name))
end
bB=function()a.cash=a.cash-14;if g then g.trust=E(g.trust+5,0,100)end
end
end
if b.Talk then a1=b.Talk.request(ai,a1)end
b.card(8,68,116,124);b.Face.who(13,74,1.06,{name=ai.name,cid=ai.cid,role=ai.role},2)local h=z(250,b.wrapAt(a1,136,76,332,27)+20)
local function c6()F.pendingReq=nil
if b.Week and b.Week.lastReport and not b.Week.lastReport.seen then
b.screen='week_report'else
b.screen='place'end
end
b.btn(8,h,464,70,bI,function()if not bu then
b.err=c(false,'Not enough cash/stamina — pick compromise or refuse!')
return
end
p.tx(function()bC();c6()end)end)b.btn(8,h+80,464,70,bz,function()if not bt then
b.err=c(false,'Cannot afford partial help either — must refuse.')return
end
p.tx(function()bB();c6()end)
end)local c4=(ap==6)and 20 or 18
b.btn(8,h+160,464,70,c(false,'Refuse (-'..c4..' trust)'),function()p.tx(function()if g then g.trust=z(0,g.trust-c4)end
b.log(c(false,'Friends'),c(false,'Refused '..ai.name..' (-'..c4..' trust).'))
c6()end)end)end
b.Social=F
p.reg('social',{townPeople=F.townPeople,tryTriggerFriendRequest=F.tryTriggerFriendRequest,day_step=function(a,n)for u=#F.owedReturns,1,-1 do
local aT=F.owedReturns[u]if(b.elapsed or 0)>=aT.dueDay then
a.cash=a.cash+aT.amt
if aT.fullAmt and aT.amt<aT.fullAmt then
b.log(c(false,'Friends'),c(false,aT.name..' could only repay $'..aT.amt..' of $'..aT.fullAmt..'.'))
else
b.log(c(false,'Friends'),c(false,aT.name..' repaid $'..aT.amt..'!'))end
table.remove(F.owedReturns,u)end
end
end,week_end=function(a,n)local ay=b.elapsed or 0
for J,g in ipairs(v.contacts)do
local fF=F.talkDay[g.cid..':'..g.name]or-99
if(g.trust or 0)>15 and ay-fF>14 then g.trust=g.trust-1 end
end
for i,j in pairs(F.talkDay)do if ay-j>60 then F.talkDay[i]=nil end end
F.tryTriggerFriendRequest(n)end,extra=function()return{ow=F.owedReturns,pr=F.pendingReq,ld=F.lastReqDay,lt=F.lastReqTpl,fd=F.friendReqDay,hd=F.helpedDay,td=F.talkDay}
end,setExtra=function(o)F.owedReturns,F.pendingReq=o.ow or{},o.pr
F.lastReqDay,F.lastReqTpl=o.ld or-40,o.lt or 0
F.friendReqDay,F.helpedDay,F.talkDay=o.fd or{},o.hd or{},o.td or{}F.selectedNpc,F.lastLine=nil,nil
end,screens={friend_req=fe},})
end
do
local b=p.V
local X,_,z,y,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,b1,aK,aO=b.L,b.Ltbl,b.esc,b.unesc
local D=b.World
local cv={'Марк','Артур','Павел','Илья','Лев','Максим','Ян','Артём','Фёдор','Олег'}
local cS={'Mark','Arthur','Paul','Ilya','Lev','Max','Jan','Artem','Fedor','Oleg'}local cu={'Нина','Елена','Анна','Мария','Лада','Вера','Алиса','Ольга','Софья','Клара'}local cR={'Nina','Elena','Anna','Maria','Lada','Vera','Alice','Olga','Sofia','Clara'}
local eM={'Линд','Майер','Рудин','Северин','Коваль','Берг','Ветров','Белов'}local eL={'Lind','Meyer','Rudin','Severin','Koval','Berg','Vetrov','Belov'}local eR={'Сила','Выносливость','Ловкость','Интеллект','Харизма','Внимательность'}
local eQ={'Strength','Endurance','Dexterity','Intellect','Charisma','Perception'}local eK={'Нет','Лёгкое недомогание','Тяжёлая болезнь','Критическое состояние'}local eJ={'Healthy','Mild illness','Severe illness','Critical condition'}
local s={}function s.statNames()return b.ru and eR or eQ end
function s.illName(fN)return b1(eK,eJ,(fN or 0)+1)end
function s.rollName(a)local ca=a.sex==1 and(b.ru and cv or cS)or(b.ru and cu or cR)local d6=b.ru and eM or eL
local i=b.rollHero(#d6)a.name=ca[b.rollHero(#ca)]..' '..d6[i]..(b.ru and a.sex==2 and(i==3 or i==4 or i>=7)and'а'or'')end
function s.reroll()b.hr=1+((b.hr or 19)+X(b.now())%99991+b.seq*17+b.start*103)%100001
local a={sex=b.rollHero(2),age=17+_(b.rollHero(40),b.rollHero(40)),
stats={3,3,3,3,3,3},custom=false,}s.rollName(a)for J=1,15 do
local i=b.rollHero(6)while a.stats[i]>=9 do i=i%6+1 end
a.stats[i]=a.stats[i]+1
end
a.look=b.Face and b.Face.random(a.sex)or nil
b.candidate=a
return a
end
function s.freePoints(a)local T=a.stats
return 33-(T[1]+T[2]+T[3]+T[4]+T[5]+T[6])end
function s.birthYear(a)return b.base-a.age-(((a.m or 7)>7 or((a.m or 7)==7 and(a.day or 1)>1))and 1 or 0)end
function s.age(a)if not a then return 22 end
local b3=a.birthY or s.birthYear(a)local dO=b.current()return b.year-b3-((dO<(a.m or 7)or(dO==(a.m or 7)and b.day<(a.day or 1)))and 1 or 0)
end
function s.spawn(e_)local a_=D.Cities()local a3={}for N,d in ipairs(a_)do
if not d.ghost and d.pop>0 and(not d.roadNet or d.roadNet==D.mainNet)then a3[#a3+1]=N end
end
local a=e_ or b.person or s.reroll()a.stats=a.stats or{5,5,5,6,6,6}a.m=a.m or b.rollHero(12)
a.day=a.day or b.rollHero(28)a.birthY=s.birthYear(a)local bg=a3[b.rollHero(#a3)]for J=1,12 do
local ex=a3[b.rollHero(#a3)]if(a_[ex].founded or 1500)<=a.birthY then bg=ex;break end
end
a.home=bg
local a8=b.rollHero(3)==1 and a3[b.rollHero(#a3)]or bg
local bK=p.mods.story
if bK and bK.pickTown then
local cP,fQ=bK.pickTown(a3)if cP then a8=cP;if fQ then bg=cP;a.home=cP end end
end
a.startCid=a8
a.start=a_[a8].cells[1]b.hero,b.sel,b.center=a.start,a.start,a.start
local cc=a_[bg]local dS=b.rollHero(100)a.familyTier=dS<=20 and 3 or dS<=68 and 2 or 1
local fx=cc.services and cc.services[1]and cc.services[1].open>0
a.edu=1
if fx and(a.familyTier>=2 or b.rollHero(100)<=55)then
a.edu=2
if a.age>=21 and a.familyTier==3 and cc.services[2]and cc.services[2].open>0 and a.stats[4]>=6 then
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
a.name..' begins adult life in '..D.title(a_[a8])..'.'))end
if b.Know then b.Know.onArrive(a8)end
if b.Store then b.Store.swapActiveTown(a8)end
if bK and bK.begin then bK.begin(a,a8)end
if b.Family then b.Family.begin(a)end
return a
end
local eF={[0]=0,8,18,40,65}local eG={[0]=0.0,0.4,0.8,1.6,2.6}function s.maxVolume(a)local J,dH=0,0
if p.mods.transit and p.mods.transit.cargoBonus then J,dH=p.mods.transit.cargoBonus()end
return p.cfg.baseBagLiters+(eF[a.bagType or 0]or 0)+(dH or 0)
end
function s.trait(a,an)return a and a.traits and a.traits[an]end
function s.maxWeight(a)local cZ=(s.trait(a,'lame')and-4 or 0)+(b.Odds and b.Odds.has('pack')and 10 or 0)if p.mods.transit and p.mods.transit.cargoBonus then cZ=cZ+(p.mods.transit.cargoBonus()or 0)end
return p.cfg.baseCarryKg+p.cfg.strCarryMult*(a.stats and a.stats[1]or 5)+(cZ or 0)end
function s.curWeight(a)local bs=eG[a.bagType or 0]+(a.rations or 0)*0.5+(a.meds or 0)*0.1+(a.tent and 2.8 or 0)if p.mods.items_housing and p.mods.items_housing.bagWeight then
bs=bs+p.mods.items_housing.bagWeight()end
return y(bs*10)/10
end
function s.curVolume(a)local bs=(a.rations or 0)*0.7+(a.meds or 0)*0.2+(a.tent and 6.0 or 0)if p.mods.items_housing and p.mods.items_housing.bagVolume then
bs=bs+p.mods.items_housing.bagVolume()
end
return y(bs*10)/10
end
function s.stepEnergy(a,fy)local fp=a.stats and a.stats[2]or 5
local fK=E(s.curWeight(a)/z(1,s.maxWeight(a)),0,1.5)local aG=(1.25-0.05*fp)*(1+0.4*fK)if s.trait(a,'lame')then aG=aG*(p.mods.items_housing and b.Items.hasItem(15)and 1.2 or 1.5)end
if b.Maim then aG=aG*b.Maim.step(a)end
local cX=math.ceil(fy*aG)if(a.illness or 0)==1 then return math.ceil(cX*1.25)elseif(a.illness or 0)>=2 then return cX*2 end
return cX
end
function s.healthCap(a)local V=s.age(a)local c_=100-z(0,V-50)-z(0,V-70)
if s.trait(a,'lungs')then c_=c_-10 end
return E(c_,25,100)end
function s.heal(a,A)if a.health<s.healthCap(a)then a.health=_(s.healthCap(a),a.health+A)end
end
function s.illnessRisk(a,aW)local r,dy=2,{}local function aa(A,f8,fo)r=r+A;dy[#dy+1]=c(f8,fo)end
local d=D.city(b.hero)local S=b.current()if S==12 or S<=2 then
if b.Items and b.Items.hasItem(17)then r=r+0 else aa(2,'зима без тёплой одежды','winter without a coat')end
end
if d and d.d and d.d.clean<=3 then aa(3,'грязный город','dirty town')end
if a.satiety<30 then aa(6,'недоедание','hunger')end
if a.energy<20 then aa(4,'усталость','exhaustion')end
if(a.stress or 0)>70 then aa(3,'нервы','stress')end
if s.age(a)>55 then aa(2,'возраст','age')end
if s.trait(a,'lungs')then aa(4,'слабые лёгкие','weak lungs')end
if aW=='open'then aa(b.heat(b.hero)<=5 and 22 or 10,'ночь под открытым небом','sleeping rough')end
if b.Events and b.Events.illnessRisk then
local M=b.Events.illnessRisk(D.S(b.hero))if M>0 then aa(M,'эпидемия','epidemic')end
end
if b.Odds and b.Odds.has('hard')then r=y(r/2)end
return r,dy
end
function s.sleepNight(a,aW,gs)local aV=aW=='home'and p.cfg.sleepHome
or aW=='dorm'and p.cfg.sleepDorm
or(aW=='tent'or aW=='ride')and p.cfg.sleepTent
or p.cfg.sleepOpen
if b.Odds then aV=aV+(b.Odds.has('wind')and 8 or 0);if b.Odds.has('nine')and a.illness==0 then s.heal(a,1)end end
local bZ=aW~='open'
if b.heat(b.hero)<=0 and not bZ then
aV=X(aV*0.5);a.health=z(0,a.health-6)end
if a.satiety<25 then aV=X(aV*0.65);a.health=z(0,a.health-3)end
a.energy=E(a.energy+aV,0,100)a.stress=z(0,y((a.stress or 0)*(aW=='home'and 0.86 or bZ and 0.9 or 0.97)-0.4))
if a.satiety==0 then a.health=z(0,a.health-5)end
if a.illness==0 then
if bZ and a.satiety>=35 then s.heal(a,1)end
if b.rollHero(1000)<=s.illnessRisk(a,aW)then
a.illness=1
b.log(c(false,'Health'),c(false,'You caught a chill and feel weak.'))
end
elseif a.illness==1 then
local e7=aW=='home'and 40 or bZ and 25 or 5
local r=b.rollHero(100)if r<=e7 then a.illness=0
elseif r>(bZ and(a.satiety<30 and 92 or 98)or 80)then a.illness=2 end
elseif a.meds>0 then
a.meds=a.meds-1;a.illness=a.illness-1
elseif bZ and a.satiety>=35 and b.rollHero(100)<=12 then
a.illness=a.illness-1
else
a.health=z(0,a.health-(a.illness==3 and 10 or 4))end
a.happy=E(y((a.happy or 70)*0.85+(a.mood or 60)*0.15),0,100)local S=(a.mood or 60)-((a.stress or 0)>60 and 1 or 0)a.mood=E(S>60 and S-z(1,X((S-60)*0.1))or S<50 and S+1 or S,0,100)
if a.health<=0 then a.alive=false;a.deathCause=a.deathCause or(a.satiety==0 and'hunger'or a.illness>0 and'illness'or'exhaustion')end
end
function s.birthday(a)a.age=s.age(a)if a.stats and b.Odds then b.Odds.birthday(a)end
a.health=_(a.health,s.healthCap(a))
end
function s.migrateFrom11(bO,gr)local dg,fW,eW=(bO or''):match('^|([^|]+)|([%d,]+)|(.*)$')local t={}for I in(fW or''):gmatch('%d+')do t[#t+1]=tonumber(I)end
local a=s.reroll()if dg and#t==10 then
a.name,a.sex,a.age=dg,t[1],t[2]
a.stats={5,E(t[3],1,10),5,5,5,E(t[4],1,10)}a.m,a.day,a.home,a.start,a.travel=t[6],t[7],t[8],t[9],t[10]a.skills={work=10,nav=t[4]*8,drive=t[5]*8,count=20}end
b.person=s.spawn(a)if dg and#t==10 then b.hero=t[9];b.sel=t[9];b.center=t[9]end
b.logbook={}for j in(eW or''):gmatch('[^;]+')do b.logbook[#b.logbook+1]=j end
end
function s.bioLines(a)local a_,cs=D.Cities(),D.Countries()local da=a_[a.home or 1]or a_[1]local C=a_[a.startCid or 1]or da
local fn=({c(false,'Basic literacy (left school early)'),
c(false,'Secondary school certificate'),c(false,'Trade school graduate'),c(false,'University degree'),})[a.edu or 1]local fq=({c(false,'The family was poor; day labor began early.'),
c(false,'A modest working family without debts or luxuries.'),c(false,'A well-off family able to fund a solid start.'),})[a.familyTier or 2]local fP=a.startCid~=a.home
and c(false,'Moved before starting out to ')..D.title(C)..'.'or a.outcast and c(false,'The family lives here too, but the door is shut.')or a.noKin and c(false,'No family is left here.')
or c(false,'The family lives here too.')local e0=(a.chronic or 0)>0
and c(false,'Trait: dust in barns and workshops triggers coughing fits.')or c(false,'No known chronic conditions.')
return{string.format('%02d.%02d.%04d  ·  %s (%s)',a.day or 1,a.m or 7,a.birthY or 1910,D.title(da),D.title(cs[da.country])),fq,c(false,'Education: ')..fn,fP,e0,}end
local cr={'Кожевник','Ткач и портной','Слесарь-металлист','Столяр-плотник','Гончар-стекольщик',
'Механик-сборщик','Часовщик-ювелир','Земледелец','Торговец','Городской мастер','Учёт и финансы','Лечебное дело','Наука и школа','Право и закон','Журналистика','Госслужба и политика','Электрик и связист','Сантехник','Водитель','Повар и пекарь','Строитель','Программист','Фото и кино','Военное дело','Музыка и сцена','Море и недра'
}local eH={'Leatherworker','Weaver & Tailor','Metalworker','Carpenter','Potter & Glazier','Mechanic','Watchmaker','Farmer','Merchant','Public Worker','Accounting & Finance','Medicine','Teaching & Science','Law & Justice','Journalism','Politics & Governance',
'Electrician & Telecom','Plumber','Driver','Cook & Baker','Builder','Programmer','Photo & Film','Soldiering','Music and stage','Sea and earth'}function s.craftName(f)return(b.ru and cr or eH)[f or 3]or cr[3]end
function s.brainy(g)return g~=nil and(g>=11 and g<=16 or g==22)end
function s.craftCount()return#cr end
function s.craftLevel(a,f)return(a and a.crafts and a.crafts[f])or 0 end
function s.craftWageBonusPct(a,f)local ax=s.craftLevel(a,f)local aG=s.brainy(f)and 0.40 or 0.25
return X(ax*aG)
end
function s.craftRankTitle(ax)if ax>=90 then return c(false,'Grandmaster')elseif ax>=70 then return c(false,'Senior Master')elseif ax>=45 then return c(false,'Master')elseif ax>=20 then return c(false,'Journeyman')else return c(false,'Apprentice')end
end
function s.gainCraft(a,f,bj)if not a or not f or f<1 or f>#cr then return 0 end
a.crafts=a.crafts or{}local al=a.crafts[f]or 0
bj=bj or 1;if bj>0 and b.Odds and b.Odds.has('learn')then bj=bj+X(bj/2)+(bj%2==1 and(b.elapsed or 0)%2 or 0)end
local dh=E(al+bj,0,100)
a.crafts[f]=dh
a.skills.work=z(a.skills.work or 5,dh)return dh
end
function s.pack()local a=b.person
if not a then return''end
local T=a.stats or{5,5,5,5,5,5}for J,i in ipairs({'cash','health','energy','satiety','mood','stress','happy'})do a[i]=y(a[i]or 0)end
local cC={}for i,I in pairs(a.crafts or{})do if I>0 then cC[#cC+1]=i..':'..I end end
table.sort(cC)return table.concat({aK(a.name or''),a.sex or 1,a.age or 22,a.m or 7,a.day or 1,a.birthY or 1910,T[1],T[2],T[3],T[4],T[5],T[6],a.home or 1,a.startCid or 1,a.start or 1,a.familyTier or 2,a.edu or 1,
a.cash or 0,a.chronic or 0,aK(a.housing or'none'),a.homeCid or 0,a.health or 90,a.energy or 90,a.satiety or 80,a.mood or 70,a.stress or 0,a.happy or 70,a.illness or 0,a.rations or 0,a.meds or 0,a.bagType or 1,a.tent and 1 or 0,a.alive and 1 or 0,aK(table.concat(cC,';'))},',')
end
function s.unpack(ab)if not ab or ab==''then s.spawn();return end
local d={}for aN in(ab..','):gmatch('([^,]*),')do d[#d+1]=aN end
if#d<30 then s.spawn();return end
local dL={}if d[34]and d[34]~=''then
for f0 in aO(d[34]):gmatch('[^;]+')do
local i,I=f0:match('^(%d+):(%d+)$')if i then dL[tonumber(i)]=tonumber(I)end
end
end
b.person={name=aO(d[1]),sex=tonumber(d[2])or 1,age=tonumber(d[3])or 22,m=tonumber(d[4])or 7,day=tonumber(d[5])or 1,birthY=tonumber(d[6])or 1910,stats={tonumber(d[7]),tonumber(d[8]),tonumber(d[9]),tonumber(d[10]),tonumber(d[11]),tonumber(d[12])},
home=tonumber(d[13])or 1,startCid=tonumber(d[14])or 1,start=tonumber(d[15])or 1,familyTier=tonumber(d[16])or 2,edu=tonumber(d[17])or 1,cash=tonumber(d[18])or 0,chronic=tonumber(d[19])or 0,housing=aO(d[20]),homeCid=tonumber(d[21])or 0,health=tonumber(d[22])or 90,energy=tonumber(d[23])or 90,satiety=tonumber(d[24])or 80,
mood=tonumber(d[25])or 70,stress=tonumber(d[26])or 0,happy=tonumber(d[27])or 70,illness=tonumber(d[28])or 0,rations=tonumber(d[29])or 0,meds=tonumber(d[30])or 0,bagType=tonumber(d[31])or 1,tent=tonumber(d[32])==1,alive=tonumber(d[33])~=0,skills={work=10,nav=10,drive=0,count=20},
crafts=dL,weeksExp=0,hasRec=false,rentDebt=0,traits={},}end
local dz={}for i in('name sex age m day birthY stats home startCid start familyTier edu cash chronic housing homeCid health energy satiety mood stress happy illness rations meds bagType tent alive crafts job jobTitle'):gmatch('%S+')do dz[i]=true end
function s.extra()local B={}for i,I in pairs(b.person or{})do if not dz[i]and type(i)=='string'then B[i]=I end end
return B
end
function s.setExtra(d)if not b.person then return end
for i,I in pairs(d)do b.person[i]=I end
b.person.traits=b.person.traits or{}
end
b.Hero=s
p.reg('hero_health',s)
end
do
local b=p.V
local X,_,z,y,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,ek=b.L,b.roll
local s=b.Hero
local O={}b.Face=O
O.PARTS={{{false,'Face'},8},{{false,'Hair'},16},{{false,'Hair colour'},3},{{false,'Eyes'},6},{{false,'Brows'},6},
{{false,'Nose'},6},{{false,'Mouth'},6},{{false,'Beard'},9},{{false,'Clothes'},9},{{false,'Thing'},13},{{false,'Proportions'},7},{{false,'Mark'},6},}local ak,aA=1,nil
local aq=true
local a7,a0=math.sin,math.cos
local function w(a,ao)
local A,B=#a/2,{}local function cx(u)if ao then u=z(1,_(A,u))else u=(u-1)%A+1 end;return a[u*2-1],a[u*2]end
local i=A>18 and 2 or A>12 and 3 or 4
for u=1,ao and A-1 or A do
local cV,cW=cx(u-1);local b2,b3=cx(u);local b5,b6=cx(u+1);local dP,dQ=cx(u+2)for m=0,i-1 do
local d=m/i;local er,es=d*d,d*d*d
B[#B+1]=0.5*(2*b2+(b5-cV)*d+(2*cV-5*b2+4*b5-dP)*er+(3*b2-cV-3*b5+dP)*es)B[#B+1]=0.5*(2*b3+(b6-cW)*d+(2*cW-5*b3+4*b6-dQ)*er+(3*b3-cW-3*b6+dQ)*es)end
end
if ao then B[#B+1],B[#B+2]=a[A*2-1],a[A*2]else B[#B+1],B[#B+2]=B[1],B[2]end
return B
end
local function ej(d)if#d>=4 then aA[#aA+1]=d end end
local function P(m,W)for i=0,W or 1 do
local d={}for u=1,_(#m,120),2 do d[u]=y(m[u]*ak)+(i==1 and 1 or i==3 and-1 or 0);d[u+1]=y(m[u+1]*ak)+(i==2 and 1 or 0)end
ej(d)end
end
local function ae(am,W)for J,a in ipairs(am)do P(a,W)end end
local function bl(m,cb,cD,ba)local cA,cL=a0(ba or 0),a7(ba or 0)local a,aZ,bH={},1e9,-1e9
for u=1,#m,2 do local o,h=m[u]*ak,m[u+1]*ak;a[u],a[u+1]=o*cA+h*cL,h*cA-o*cL;aZ,bH=_(aZ,a[u+1]),z(bH,a[u+1])end
local ao={}local function B(g)if#g.p>(aq and 2 or 4)or#g.p==4 and math.abs(g.p[3]-g.p[1])>2 then ej(g.p)end end
local function aa(g,o,h)if ba then o,h=y(o*cA-h*cL),y(o*cL+h*cA)end;g.p[#g.p+1]=o;g.p[#g.p+1]=h end
for h=X(aZ),X(bH),cb do
local I,aD=h+0.5,{}for u=1,#a-3,2 do local G,j=a[u+1],a[u+3];if(G<=I)~=(j<=I)then aD[#aD+1]=a[u]+(I-G)/(j-G)*(a[u+2]-a[u])end end
table.sort(aD)local cn={}for u=1,#aD-1,2 do
local t,G=y(aD[u]),y(aD[u+1])-1
if cD then
local k={}for J,g in ipairs(cD)do for M=1,#g-3,2 do local S,A=g[M+1]*ak,g[M+3]*ak;if(S<=I)~=(A<=I)then k[#k+1]=y((g[M]+(I/ak-g[M+1])/(g[M+3]-g[M+1])*(g[M+2]-g[M]))*ak)end end end
table.sort(k)for J,o in ipairs(k)do if o>t and o<G then cn[#cn+1]={t,o-1};t=o+1 end end
end
if G>=t then cn[#cn+1]={t,G}end
end
local ay={}for J,T in ipairs(cn)do
local g
for i,Q in ipairs(ao)do if Q.a<=T[2]and Q.b>=T[1]then g=table.remove(ao,i);break end end
if g and#g.p>108 then local A=#g.p;local d={p={g.p[A-1],g.p[A]},a=g.a,b=g.b,x=g.x};B(g);g=d end
if not g then g={p={},x=T[1]};aa(g,T[1],h)else
local d=E(g.x,z(g.a,T[1]),_(g.b,T[2]))if cb==1 then if d~=g.x then aa(g,d,h-1)end;aa(g,d,h);g.x=d end
end
local M,x=T[1],T[2];if(g.x-M)>(x-g.x)then M,x=x,M end
if cb>1 or M~=g.x then aa(g,M,h)end;aa(g,x,h)g.a,g.b,g.x=T[1],T[2],x;ay[#ay+1]=g
end
for J,Q in ipairs(ao)do B(Q)end
ao=ay
end
for J,Q in ipairs(ao)do B(Q)end
end
local function Y(m,cD)bl(m,1,cD)end
local function bP(m,ba,cb)if aq then bl(m,cb or 3,nil,ba or 0.8)end end
local function az(m,fu)local aZ,bH=1e9,-1e9
for u=2,#m,2 do aZ,bH=_(aZ,m[u]),z(bH,m[u])end
aZ=z(aZ,fu or aZ)for h=X(aZ*ak),X(bH*ak),3 do
local I,aD=(h+1.5)/ak,{}for u=1,#m-3,2 do local t,G,g,j=m[u],m[u+1],m[u+2],m[u+3];if(G<=I)~=(j<=I)then aD[#aD+1]=t+(I-G)/(j-G)*(g-t)end end
table.sort(aD)for u=1,#aD-1,2 do local t,G=y(aD[u]*ak),y(aD[u+1]*ak);if G>t then aA[#aA+1]={t,h,G-t,w=3}end end
end
end
local function af(o,h,L,k)aA[#aA+1]={y(o*ak),y(h*ak),z(1,y(L*ak)),w=z(1,y(k*ak))}end
local function fO(k)local B,A={},#k;for u=1,A,2 do B[#B+1]=50+k[u];B[#B+1]=k[u+1]end;for u=A-1,1,-2 do if k[u]>0 then B[#B+1]=50-k[u];B[#B+1]=k[u+1]end end;return B end
local function dW(a)local Q={};for u=1,#a,2 do Q[u],Q[u+1]=100-a[u],a[u+1]end;return Q end
local function aE(o,h,r,A,f9)local a={};A=A or 12;for i=0,A do local t=i/A*6.2832;a[#a+1]=o+a0(t)*r;a[#a+1]=h+a7(t)*(f9 or r)end;return a end
local function be(o,h,r)Y(aE(o,h,r,8))end
local eP={{0,14,17,17,27,30,29,46,27,62,20,77,9,87,0,89},{0,16,19,19,30,33,32,50,30,66,22,79,10,86,0,87},{0,15,19,18,28,30,29,46,28,64,25,78,13,88,0,89},{0,11,15,14,24,28,26,46,24,64,18,80,9,91,0,93},{0,14,20,17,30,31,30,46,26,61,17,76,7,87,0,89},{0,15,17,18,26,31,28,46,30,64,26,80,13,89,0,90},
{0,14,18,17,26,29,30,48,25,64,19,80,11,88,0,89},{0,14,16,17,25,30,27,46,25,63,16,80,5,91,0,93},}local cw={46,15,34,21,25,33,22,52,17,57,15,38,20,18,34,7,52,5,68,8,80,19,85,38,83,57,78,52,75,33,64,21}local dC={{nil,{21,49,17,32,22,15,38,5,60,4,77,13,84,30,79,49,76,33,69,24,54,26,38,20,28,28,25,38},{{34,18,48,10,66,10},{40,19,56,15,72,19},{24,26,30,14,42,8}}},
{nil,{22,44,20,27,29,13,50,7,71,13,80,27,78,44,75,29,63,22,50,20,37,22,25,29},{{32,19,46,12,60,12},{60,16,70,20,75,27}}},{nil,{21,60,17,51,18,37,23,31,25,44,23,56},two=true},{nil,'curls'},{nil,{22,47,18,27,29,9,50,3,71,9,82,27,78,47,75,29,62,18,50,15,38,18,25,29},{{30,22,36,11,46,5},{42,16,46,10,54,5},{56,15,58,10,66,8},{68,22,70,15,76,16}}},
{{12,98,10,62,13,28,30,7,50,3,70,7,87,28,90,62,88,98,72,101,28,101},cw,{{22,46,25,27,44,13},{78,44,74,26,58,12}},{{17,92,15,64,18,40},{22,96,20,70,20,58},{83,92,85,64,82,40},{78,96,80,70,80,58}}},{{12,74,11,40,22,13,50,3,78,13,89,40,88,74,76,79,24,79},{20,46,19,24,32,9,50,4,68,9,81,24,80,46,75,38,62,39,50,37,38,39,25,38},{{30,34,34,18,44,9},{44,35,46,20,52,9},{58,36,60,20,62,11},{70,35,71,24,70,15}},{{17,70,16,50},{83,70,84,50}}},
{nil,cw,{{22,44,26,26,44,13},{28,26,36,14,50,9},{78,44,74,26,58,12}},bun=true},{nil,cw,{{22,44,26,26,44,13},{78,44,74,26,58,12}},braid=true},{{8,94,14,80,7,66,13,52,9,36,20,13,50,2,80,13,91,36,87,52,93,66,86,80,92,94,76,99,24,99},{21,52,14,36,21,15,42,4,66,5,83,18,87,38,79,53,76,36,66,24,44,21,30,32},{{28,30,36,16,54,8},{46,20,62,13,76,22}},{{13,90,18,78,12,66,17,52},{87,90,82,78,88,66,83,52}}},
false,{nil,{20,52,15,34,20,14,34,2,46,7,56,0,66,6,78,6,85,20,86,36,79,52,75,36,66,30,58,33,50,26,42,33,34,27,25,38},{{30,24,34,12,40,7},{50,22,54,10,60,6},{68,26,72,16,74,12}}},{nil,{24,40,22,26,30,14,42,8,40,2,52,4,66,1,76,12,80,28,77,42,74,30,66,23,54,20,40,21,28,28},{{42,18,50,9,64,5},{54,17,64,12,72,14}}},
{{14,80,10,56,14,26,30,7,50,3,70,7,86,26,90,56,86,80,92,86,74,88,26,88,8,86},{20,56,15,36,22,14,40,5,64,5,80,15,86,38,80,56,78,38,70,27,62,21,46,33,30,35},{{26,33,36,20,56,9},{44,31,58,18,70,13},{70,26,78,32,82,44}},{{16,78,14,58,17,40},{84,78,86,58,83,40}}},
{nil,cw,{{22,44,26,26,44,13},{78,44,74,26,58,12}},crown=true},{{18,64,12,44,18,16,50,3,82,16,88,44,82,64,70,66,30,66},{20,48,17,28,28,10,50,4,72,10,83,28,81,48,78,34,72,30,60,24,44,22,34,30,25,36},{{28,28,38,14,56,9},{48,21,64,15,76,24}}},
}function O.parse(T)local d={}for A in tostring(T or''):gmatch('%d+')do d[#d+1]=tonumber(A)end
for i,a in ipairs(O.PARTS)do d[i]=z(1,_(a[2],d[i]or 1))end
return d
end
local dA={[3]=8,[4]=8,[6]=8,[8]=8,[12]=9,[13]=5,[14]=2,[11]=2,[16]=2,[17]=8,[18]=8,[20]=8,[21]=8,[24]=7,[19]=5,[25]=2,[26]=6}
local cT={[8]=4,[20]=10,[21]=4,[24]=11,[19]=4,[3]=4}function O.random(gb,T,aQ)local function r(i,A)return T and ek(T,990+i,A)or b.rollHero(A)end
local x=gb==2
local function aB(i,d)return d[r(i,#d)]end
local ad=x and aB(1,{6,7,8,9,10,14,15,16,7,14})or aB(1,{1,2,4,5,1,2,3,5,12,13,13,11})
local e2=dA[aQ]and r(13,4)>1 and dA[aQ]or x and aB(10,{1,4,3,6,4})or aB(10,{1,2,3,5,6,2})local gk=cT[aQ]and r(14,5)<=(aQ==24 and 4 or 2)and not(x and cT[aQ]==4)and cT[aQ]or r(11,3)==1 and(x and aB(12,{2,9,6,3,9})or aB(12,{2,3,4,5,2,12}))or 1
return table.concat({x and aB(2,{1,2,4,5,7,8})or r(2,8),ad,r(3,3),x and aB(4,{1,2,4,4,6,5})or aB(4,{1,2,3,5,6,1}),x and aB(5,{2,5,1,4,2})or r(5,6),x and aB(6,{1,2,5,1,4})or r(6,6),x and aB(7,{1,2,3,3,4,6})or aB(7,{1,2,4,5,1,6}),x and 1 or r(8,2)==1 and 1 or r(9,9),e2,gk,r(15,7),r(16,2)==1 and 1 or r(17,6)},'.')
end
local function cG(T)local A=7;for u=1,#(T or'')do A=(A*31+T:byte(u))%99991 end;return A end
function O.of(a)if not a.look then a.look=O.random(a.sex,cG(a.name))end
local d=a.traits
if d and(d.eye or d.blind)then local m=O.parse(a.look);m[10]=d.blind and 13 or 8;return table.concat(m,'.')end
return a.look
end
local dB={}for A in('Анна Вера Елена Нина Ольга Софья Мария Клара Дина Зоя Рита Лида Агата Варя Helen Anna Vera Nina Olga Sophia Maria Clara Dina Zoe Rita Lydia Agatha Barbara'):gmatch('%S+')do dB[A]=true end
function O.full(an,f)
if an:find(' ')then return an end
local ct=b.Family
if ct and ct.p and ct.p.n:match('^%S+')==an then return ct.p.n end
if b.Social and f then for J,m in ipairs(b.Social.townPeople(f))do if m.name:match('^%S+')==an then return m.name,m end end end
for J,g in ipairs(b.Know.contacts)do if g.name:match('^%S+')==an then return g.name,g end end
return an
end
function O.who(o,h,bE,Q,a4)local an,m=O.full(Q.name,Q.cid)local bf,aQ,V=Q.fem,Q.craftId or m and m.craftId,Q.age or m and m.age
if bf==nil then bf=dB[an:match('^%S+')or'']or false end
local cK=Q.role or m and m.role
if not aQ and cK then for i=1,b.Hero.craftCount()do if cK:find(b.Hero.craftName(i),1,true)then aQ=i;break end end end
local k=cG(an)O.draw(o,h,bE,Q.look or O.random(bf and 2 or 1,k,aQ),V or 24+k%38,a4)end
function O.kid(i)if not i.look then
local k,t=cG(i.n)+(i.b or 0),O.parse(O.of(b.person))local m=b.Family and b.Family.p
local G=m and O.parse(O.random(m.f and 2 or 1,cG(m.n)))or O.parse(O.random(i.f and 2 or 1,k+5))
local g=O.parse(O.random(i.f and 2 or 1,k))for J,aj in ipairs({1,3,4,5,6,7,11})do g[aj]=ek(k,60+aj,2)==1 and t[aj]or G[aj]end
g[8],g[10]=1,1
i.look=table.concat(g,'.')end
return i.look
end
local eO={{12,50,0,0},{13.5,49,1,1},{10.5,50,-1,0},{12.5,53,1,1},{11.5,47,-2,-2},{13,51,3,2},{11,51,2,-1}}
local function eY(x,V,a4)local W=aq and 1 or 0
local en=(V>=58 and x[3]==1)and 3 or V>=66 and 3 or x[3]local bi=eO[x[11]]if V<15 then bi={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local ar,H,fV,q=bi[1],bi[2],64+bi[3],75+bi[4]local ac=eP[x[1]]local L=ac[7]local as,G=x[10],x[8]local ad=dC[x[2]]or nil
if ad and ad[2]and(as==4 or as==5 or as==10 or as==11)and not ad[1]and not ad.two then ad=dC[2]end
local function aF(a,gh,ba)
local C={}for i,m in ipairs(gh or{})do C[i]=w(m,true)end
if en==1 then Y(a,aq and C or nil)else az(a);if en==2 then if aq then bl(a,2,C,1.2)else bl(a,2,nil,1.2)end else for J,m in ipairs(C)do P(m,0)end end;P(a,W)end
end
if ad and ad[1]then aF(w(ad[1]),ad[4])end
local br=ad and ad[1]if br then az({38,74,62,74,63,100,37,100,38,74})end
ae({w({39,78,38.5,90,34,96},true),w({61,78,61.5,90,66,96},true)},W)bl({40,80,60,80,61,92,54,94,40,87,40,80},aq and 2 or 3)local g=x[9]local dG=w({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local aX={table.unpack(dG)};aX[#aX+1],aX[#aX+2]=0,113
if br or g~=2 and g~=6 and g~=7 then az(aX,not br and 96)end
local gl={48,100,52,100,54,113,46,113,48,100}if g==1 then ae({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},W);be(52.5,107,1);bP({70,96,95,102,100,113,76,113,70,96})
elseif g==2 then Y(aX);az({37,91,50,114,63,91,50,98,37,91});ae({{37,91,43,103,50,99,57,103,63,91}},0);Y(gl);af(24,103,8,1);af(30,96,1,9);af(69,96,1,9)elseif g==3 then ae({w({36,91,42,98,50,100,58,98,64,91},true),w({33,94,40,102,50,104,60,102,67,94},true)},W);for i=0,5 do local o=8+i*14;P({o,111,o+4,105,o+8,111,o+12,105},0)end
elseif g==4 then bl(aX,3,{w({34,93,41,106,50,110,59,106,66,93},true)},-0.6);az(w({36,90,42,104,50,108,58,104,64,90,50,98}));P(w({35,92,41,105,50,109,59,105,65,92},true),W);for i=0,6 do local t=0.5+i*0.357;be(50+a0(t)*12,91+a7(t)*9,1.3)end
elseif g==5 then bl(aX,2,nil,0.5);az({37,91,50,114,63,91,50,98,37,91});ae({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},W)elseif g==6 then Y(aX);Y({37,84,63,84,65,97,35,97,37,84});af(38,90,24,1);af(38,94,24,1)
elseif g==7 then Y(aX);az({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for i=0,2 do af(49,103+i*4,2.4,2.4)end;for J,m in ipairs({8,78})do af(m,100,14,1);af(m,103,14,1)end;af(34,97,1,8);af(65,97,1,8)elseif g==8 then ae({{37,92,43,102,50,99,57,102,63,92}},W);Y({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});af(33,101,3,3);af(64,101,3,3);af(43,109,14,1)
else ae({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},W);bP({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);P(w({33,94,34,106,42,110,44,107},true),2);P(w({67,94,68,103,66,108},true),2);be(66,109,2.4)end
P(dG,W)for J,m in ipairs({-1,1})do local M=w({50+m*(L-2),46,50+m*(L+3),43,50+m*(L+5.5),48,50+m*(L+3.5),56,50+m*(L-1),61});if br then az(M)end;P(M,W);if aq then P(w({50+m*(L+3),47,50+m*(L+0.5),51,50+m*(L+2.5),55},true),0)end end
local ep=w(fO(ac));az(ep,not br and 74)local gc={50+ac[5]+0.5,ac[6],50+ac[7],ac[8],50+ac[9],ac[10],50+ac[11],ac[12],50+ac[13],ac[14],50+ac[13]-4,ac[14]-2,50+ac[11]-6,ac[12]-3,50+ac[9]-9,ac[10],50+ac[7]-5,ac[8]+3,50+ac[5]-3,ac[6]+2}
bP(w(gc),0.85);P(ep,W)local M=x[4]for J,m in ipairs({-1,1})do
local o=50+m*ar
local function aJ(...)local d={...};for u=1,#d,2 do d[u]=o+m*d[u];d[u+1]=H+d[u+1]end;return d end
local k=M==2 and 4.2 or M==3 and 2 or M==5 and 2.6 or 3.3
local b0=M==6 and w(aJ(-6.5,1.5,-2,-2.6,3,-k-0.4,7.5,-2.2),true)or M==5 and w(aJ(-6.5,-0.6,-2,-k,3,-k+0.4,7,1.4),true)or w(aJ(-6.5,0.8,-2.5,-k+0.3,2.5,-k,7,-0.2),true)
local fL=w(aJ(-6.5,0.8,-2,k*0.75,3,k*0.7,7,M==6 and-2 or M==5 and 1.4 or-0.2),true)local d4=M==2 and 2.7 or 2.4
Y(aE(o,H-(M==3 and 0.2 or 0.5),d4,10,_(d4,k-0.4)))if aq then af(o-1.3,H-1.9,1.1,1.1)end
P(b0,aq and 2 or O.coarse and 0 or 1);if not O.coarse then P(fL,0)end
if aq and M~=3 then P(w(aJ(-5,-k-1.2,1,-k-2.6,7,-k+0.2),true),0)end
if M==4 then ae({aJ(6.5,-0.4,10,-3),aJ(4.5,-2.4,7.5,-5.6),aJ(2,-3.2,3.6,-6.4)},0)end
if M==5 or V>=50 then P(w(aJ(-5,k+1.8,1,k+3.6,6,k+1.4),true),0)end
if aq then bP(aJ(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),m>0 and 0.9 or 2.2,2)end
local r=x[5]local d=r==3 and 3.6 or r==5 and 1 or r==6 and 3 or 2.2
local t,S,cq=-9.5,-10.5,-7.5
if r==2 then t,S,cq=-8.5,-12.5,-8 elseif r==4 then t,S,cq=-11.5,-10.5,-6 elseif r==6 then t,S,cq=-7,-10,-10.5 elseif r==1 then t,S,cq=-9.5,-10,-9 end
Y(w(aJ(-8,t,0,S,8.5,cq,1,S+d,-7.5,t+d)))
end
local A=x[6]local a6=A==4 and 7 or A==5 and 5 or A==1 and 4.2 or 5.2
local U=fV+(A==2 and 2 or A==3 and 2.5 or A==1 and-1 or 0)local b2=A==3 and 4.5 or A==6 and 4.5 or 2.6
local f5=A==5 and w({52.5,U-8,53,U-5},true)or w({53.5,H-2,50+b2-(A==2 and 0.6 or 0),(H+U)/2-1,A==6 and 51 or 52.5,U-5,54,U-2},true)
P(f5,A==3 and W or 0)if A==5 then P(aE(50,U-2.5,4,12,3.6),0)end
P(w({50-a6,U-3,50-a6-0.6,U,50-a6+2,U+1.2,47.5,U+0.4,50,U+2,52.5,U+0.4,50+a6-2,U+1.2,50+a6+0.6,U,50+a6,U-3},true),0)Y(aE(50-a6*0.52,U+0.4,1.5,8,0.9));Y(aE(50+a6*0.52,U+0.4,1.5,8,0.9))
bP({53,H+4,56,U-6,50+a6+2,U-2,53.5,U-3,53,H+4},0.6,2)if aq then ae({{49,U+4,48.6,q-4},{51,U+4,51.4,q-4}},0)end
local S=a4==1 and(x[7]==6 and 6 or 2)or a4==2 and 5 or x[7]local am,r,aL=-1,-1,0
if S==2 or S==6 then am,r,aL=-2.6,-2.6,1.2 elseif S==4 then am,r=0.6,-3 elseif S==5 then am,r,aL=2,2,-0.6 end
if S==6 then
local Q=w({39,q+am,50,q-0.5,61,q+r,57,q+5,50,q+7,43,q+5});Y(Q);af(42.5,q+0.6,15,2)else
local dv=S==3 and 3.6 or 2
Y(w({40,q+am,46,q-dv,50,q-dv+1,54,q-dv,60,q+r,55,q+aL+0.7,50,q+aL+1,45,q+aL+0.7}))
P(w({39,q+am,45,q+aL+0.6,50,q+aL+0.8,55,q+aL+0.6,61,q+r},true),W)P(w({43.5,q+aL+(S==3 and 4 or 3),50,q+aL+(S==3 and 6 or 4.6),56.5,q+aL+(S==3 and 4 or 3)},true),0)end
if aq and G~=4 and G~=5 and G~=8 then bP({45,q+7,55,q+7,53,q+9.5,47,q+9.5,45,q+7},0,2)end
if S==2 and aq then ae({w({37,q-5,35,q-2,36,q+1},true),w({63,q-5,65,q-2,64,q+1},true)},0)end
local ah=ac[16]-89
if G==5 or G==8 then
local j=G==8 and 14 or 0
local a=w({50-L+0.5,50,50-L,66,34,84+ah+j*0.5,42,94+ah+j,50,97+ah+j,58,94+ah+j,66,84+ah+j*0.5,50+L,66,50+L-0.5,50,50+L-5,62,61,q-6,50,q-5,39,q-6,50-L+5,62})
aF(a,{{30,70,37,84+ah,43,93+ah+j},{42,84,46,92+ah+j},{57,84,54,93+ah+j},{70,70,63,84+ah,58,92+ah+j}})local Q=aE(50,q+1.5,9.5,12,4.6);az(Q);Y(w({42,q+am*0.4,50,q-1,58,q+r*0.4,50,q+1.6}));P(w({44,q+3.4,50,q+4.8,56,q+3.4},true),0)
elseif G==4 then aF(w({43,q+7,50,q+5.5,57,q+7,56,93+ah,50,99+ah,44,93+ah}),{{47,q+8,48,96+ah},{53,q+8,52,96+ah}})elseif G==6 then for i=0,33 do local t=0.2+i*0.083;local m=L-4-i%3*3;local o,h=50+a0(t)*m,66+a7(t)*(20+ah-i%2*5);if h>q+3 or o<38 or o>62 then P({o,h,o+0.4,h+1.6},0)end end
elseif G==7 or G==9 then for J,m in ipairs({false,true})do local a={50-L-0.5,42,50-L+4,42,50-L+6,64,50-L+8,72,50-L+2,70,50-L-0.5,42};aF(m and dW(a)or a)end end
if G==2 or G==5 or G==8 then aF(w({50,q-6.5,57,q-6,64,q-0.5,56,q-1.5,50,q-2.4,44,q-1.5,36,q-0.5,43,q-6}),{{43,q-2,47,q-5},{57,q-2,53,q-5}})
elseif G==3 or G==9 then aF(w({50,q-6,57,q-5.6,65,q-7,70,q-10,69,q-4,60,q-0.6,50,q-2.2,40,q-0.6,31,q-4,30,q-10,35,q-7,43,q-5.6}))end
if V>=40 then ae({w({42.5,U,37.5,q-4,37,q+1},true),w({57.5,U,62.5,q-4,63,q+1},true)},0)end
if V>=52 then ae({w({37,33,50,31.5,63,33},true),w({40,29,50,27.5,60,29},true)},0)end
if V>=60 then for J,m in ipairs({-1,1})do local o=50+m*(ar+8);ae({{o,H-1,o+m*4,H-4},{o,H+1,o+m*4.5,H+1},{o,H+3,o+m*4,H+5.5}},0)end;ae({w({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local i=x[12]if i==2 then for m=0,10 do local o=m%2==0 and 34+m*1.1 or 56+m*1.1;be(o,U-5+m*7%5,0.45)end
elseif i==3 then be(62,q-3,1.3)elseif i==4 then ae({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif i==5 then ae({w({50,84+ah,49.4,86+ah,50,88+ah},true),w({35,71,33.6,74,35,77},true),w({65,71,66.4,74,65,77},true)},0)
elseif i==6 then P({47.5,H-9,48.6,H-5},0);P({52.5,H-9,51.4,H-5},0)end
if ad and ad[2]then
if ad[2]=='curls'then
local a={}for m=0,14 do local t=3.35+m*0.253;local j=m%2==0 and 38 or 32;a[#a+1]=50+a0(t)*j;a[#a+1]=42+a7(t)*(j+2)end
for m=7,0,-1 do local t=3.4+m*0.5;a[#a+1]=50+a0(t)*25;a[#a+1]=43+a7(t)*(m%2==0 and 17 or 22)end
local C={};for m=0,6 do local t=3.6+m*0.4;local o,h=50+a0(t)*30,41+a7(t)*29;C[#C+1]={o-3,h+2,o-1,h-2,o+3,h-1,o+2,h+3}end
aF(w(a),C)else
local a=w(ad[2]);aF(a,ad[3]);if ad.two then aF(dW(a))end
end
if ad.bun then aF(aE(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if ad.crown then for m=0,8 do local t=3.5+m*0.348;aF(aE(50+a0(t)*31,36+a7(t)*31,5.6,10,4.4))end end
if ad.braid then for m=0,4 do aF(aE(81-m*0.6,62+m*9,6.4-m*0.5,10,5.4),{{78-m,60+m*9,83-m,65+m*9}})end;Y({76,102,84,102,84,105,76,105,76,102})end
end
if as==2 then for J,m in ipairs({-1,1})do P(aE(50+m*ar,H,8.6,18),W);P({50+m*(ar+8.6),H-1,50+m*L,H-3},W)end;P(w({50-ar+8.4,H-1,50,H-3,50+ar-8.4,H-1},true),W)elseif as==3 then for J,m in ipairs({-1,1})do local o=50+m*ar;P({o-9,H-6,o+9,H-6,o+7.5,H+6,o-7.5,H+6,o-9,H-6},3);Y({o-9.5,H-7,o+9.5,H-7,o+9,H-4.5,o-9,H-4.5,o-9.5,H-7});P({50+m*(ar+9),H-5,50+m*L,H-4},2)end;P({47,H-3.5,53,H-3.5},2)
elseif as==4 then local a=w({14,31,15,14,34,2,66,1,86,13,86,31,50,25});az(a);bl(a,2,{w({24,24,34,10,52,6},true),w({60,23,68,12,76,12},true)},0.9);P(a,W);Y(w({19,31,50,24,81,31,76,37,50,32,24,37}))elseif as==5 then Y({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{w({32,12,36,3,44,1},true)});Y(w({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));af(25,17,50,1);af(25,20.5,50,1)
elseif as==6 then
local a=w({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});az(a);P(a,W);ae({w({26,30,38,16,58,10},true),w({18,60,20,78,34,92},true),w({82,60,80,78,66,92},true),w({46,94,40,104,36,108},true),w({54,94,60,104,66,108},true)},0)
for m=0,10 do local t=3+m*0.33;be(50+a0(t)*34,46+a7(t)*36,1.6)end
elseif as==7 then ae({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif as==8 then Y(aE(50-ar,H,8.6,14,7.6));ae({{50-ar-7,H-4,50-L,H-12},{50-ar+6,H-5,50+L-2,25}},2)
elseif as==9 then for J,m in ipairs({-1,1})do local o=50+m*(L+3.5);P({o,58,o,61},0);be(o,64,2.6);if aq then af(o-1.2,62.6,1,1)end end
elseif as==10 then local a=w({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});az(a);P(a,W);ae({w({36,18,34,4,30,-2},true),w({50,16,50,2},true),w({64,18,66,4,70,-2},true)},0);P(w({23,20,50,16,77,20},true),W)
elseif as==11 then Y(w({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local a={20,20,50,15,80,20,80,28,50,23,20,28,20,20};az(a);P(a,W);be(50,10,3);af(48.5,4,3,10);af(46,7.5,8,2.4);Y(w({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif as==13 then for J,m in ipairs({-1,1})do Y(aE(50+m*ar,H,9,14,7.4))end;ae({{50-ar,H-3,50+ar,H-3},{50-ar-8,H-2,50-L,H-4},{50+ar+8,H-2,50+L,H-4}},1)elseif as==12 then Y(w({58,q+1,70,q+6,72,q+3,82,q+3,81,q+14,73,q+14,71,q+9,58,q+3.5}));af(74,q+3.4,6,1);ae({w({77,q,80,q-6,76,q-12,80,q-18},true)},0)end
end
local cB,cg={},{}function O.draw(o,h,bE,d7,V,a4)V=V or 30
local dF=V<15 and 10 or V>=66 and 66 or V>=60 and 60 or V>=58 and 58 or V>=52 and 52 or V>=50 and 50 or V>=40 and 40 or 30
local bR=bE..':'..tostring(d7)..':'..dF..':'..(a4 or 0)
local am=cB[bR]if not am then
ak,aA,aq=bE,{},bE>=0.7 and not O.coarse
eY(O.parse(d7),dF,a4)am={}for i,a in ipairs(aA)do
local G={a.w or 0}for u=1,#a do G[u+1]=E(a[u]+40,0,255)end
am[i]=string.char(table.unpack(G))end
aA=nil
cB[bR]=am;cg[#cg+1]=bR
if#cg>8 then cB[table.remove(cg,1)]=nil end
end
o,h=y(o),y(h)for J,a in ipairs(am)do
local L=a:byte(1)if L>0 then local t,G,g=a:byte(2,4);b.cut(o+t-40,h+G-40,g-40,L)else
local d,Q={a:byte(2,-1)},h+b.oy-40
for u=1,#d,2 do d[u],d[u+1]=d[u]+o-40,d[u+1]+Q end
b.g:polyline(d)end
end
end
function O.forget()cB,cg={},{}end
function s.portrait(o,h,a,bE,a4)O.draw(o,h,bE,O.of(a),a.birthY and s.age(a)or a.age,a4)end
local function fl()local a=b.candidate or b.person
if not a then b.screen='start';return end
local x=O.parse(O.of(a))b.header(c(false,'Appearance'))local ev=280
if b.frameOn then
ev=238
b.box(160,70,160,164);O.draw(175,84,1.3,a.look,a.age2 or s.age(a))else
b.box(144,66,192,206);O.draw(160,88,1.6,a.look,a.age2 or a.age)end
b.btn(8,84,128,60,c(false,'Random'),function()a.look=O.random(a.sex);b.dirty=true end)b.btn(344,84,128,60,a.age2 and c(false,'Now')or c(false,'Grow old'),function()a.age2=not a.age2 and 70 or nil end)for i,j in ipairs(O.PARTS)do
local o,h=8+(i-1)%2*236,ev+X((i-1)/2)*72
local function ba(A)x[i]=(x[i]-1+A)%j[2]+1;a.look=table.concat(x,'.');b.dirty=true end
b.text(o,h,c(j[1][1],j[1][2]),228,16,true)b.btn(o,h+20,72,46,'‹',function()ba(-1)end)b.bold(o+74,h+33,x[i]..' / '..j[2],80,18,true)b.btn(o+156,h+20,72,46,'›',function()ba(1)end)
end
if not b.frameOn then b.btn(8,724,464,64,c(false,'Done'),function()a.age2=nil;if b.candidate then b.screen='creator'else b.dirty=true;b.screen='hero'end end)end
end
p.reg('face',{screens={face=fl}})
end
do
local b=p.V
local X,_,z,y,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,aK,aO=b.L,b.esc,b.unesc
local D,au,v,s,bp=b.World,b.Civic,b.Know,b.Hero,b.Store
local aP={{1,'Провизия (1 дн.)','Rations (1 day)',0.5,0.7,2,1850,1},
{2,'Лекарство','Medicine',0.1,0.2,5,1850,7},{3,'Рабочая спецовка','Work clothes',1.2,2.5,11,1850,3},{4,'Деловой костюм','Formal suit',1.4,3.0,28,1850,3},{5,'Набор инструмента','Tool kit',2.5,3.0,18,1850,4},{6,'Учебник механики','Mechanics manual',0.8,1.0,9,1850,5},
{7,'Палатка и спальник','Tent & bedroll',2.8,6.0,24,1850,8},{8,'Складная лодка','Folding boat',6.5,12.0,55,1925,8},{9,'Запчасти к мотору','Engine parts',3.2,4.0,22,1910,9},{10,'Мобильный телефон','Mobile phone',0.2,0.3,65,2000,6},{11,'Наплечная сумка +8л','Shoulder bag +8L',0.4,0.0,8,1850,3,1},
{12,'Городской ранец +18л','City pack +18L',0.8,0.0,16,1910,3,2},{13,'Походный рюкзак +40л','Hiking pack +40L',1.6,0.0,34,1920,8,3},{14,'Экспедиционный +65л','Expedition +65L',2.6,0.0,62,1955,8,4},{15,'Трость','Walking cane',0.7,1.0,6,1850,7},
{16,'Слуховой аппарат','Hearing aid',0.4,0.4,48,1930,7},{17,'Тёплое пальто','Warm coat',1.8,3.5,22,1850,3},}local eN={[1]={false,'A supper on the road or when broke'},[2]={false,'Cures one stage of illness'},
[3]={false,'Physical shift: -4 fatigue'},[4]={false,'Office job interview: +6 points'},[5]={false,'Trade skill: +1 more per shift'},[6]={false,'Mechanics skill: +1 more per shift'},
[7]={false,'Shelter for the night on the road'},[8]={false,'Opens routes across water'},[9]={false,'Repairs your own vehicle'},[10]={false,'Call a hospital from afar'},
[15]={false,'Limp: walking costs less'},[16]={false,'Deafness: normal conversations'},[17]={false,'Fewer winter colds'},}local e={bag={},lease=nil,ownedHome={},warnExitDest=nil,
}function e.catalog()return aP end
function e.def(N)return aP[N]end
function e.note(N)local A=eN[N];return A and c(A[1],A[2])or''end
function e.shiftRelief(aj)return aj and(aj.load or 1)>=2 and e.hasItem(3)and 4 or 0 end
function e.bagWeight()
local L=0
for N,bk in pairs(e.bag)do
local j=aP[N]if j and not j[9]and N~=1 and N~=2 and N~=7 then L=L+j[4]*bk end
end
return L
end
function e.bagVolume()local I=0
for N,bk in pairs(e.bag)do
local j=aP[N]if j and not j[9]and N~=1 and N~=2 and N~=7 then I=I+j[5]*bk end
end
return I
end
function e.hasItem(N)local a=b.person
if N==1 then return(a and a.rations or 0)>0 end
if N==2 then return(a and a.meds or 0)>0 end
if N==7 then return a and a.tent==true end
return(e.bag[N]or 0)>0
end
function e.initTownState(f)local d=D.Cities()[f]
local C={cid=f,dirty=false,stock={},locker={},cash=d and(80+d.class*90)or 100}for J,j in ipairs(aP)do
if b.year>=j[7]then
local bq=(d and d.ghost)and 0 or(d and d.class==1 and j[8]>4 and j[8]~=7)and 0 or(3+(f+j[1])%6)C.stock[j[1]]=bq
end
end
return C
end
function e.packTownState(C)local dl,dm={},{}for i,I in pairs(C.stock or{})do dl[#dl+1]=i..':'..I end
for i,I in pairs(C.locker or{})do if I>0 then dm[#dm+1]=i..':'..I end end
return(C.cash or 100)..'|'..table.concat(dl,',')..'|'..table.concat(dm,',')end
function e.unpackTownState(f,ab)
local C=e.initTownState(f)local dM,fZ,f_=(ab or''):match('^(%d+)|([^|]*)|(.*)$')if not dM then return C end
C.cash=tonumber(dM)or 100;C.stock={};C.locker={}for aN in fZ:gmatch('[^,]+')do local i,I=aN:match('^(%d+):(%d+)$');if i then C.stock[tonumber(i)]=tonumber(I)end end
for aN in f_:gmatch('[^,]+')do local i,I=aN:match('^(%d+):(%d+)$');if i then C.locker[tonumber(i)]=tonumber(I)end end
return C
end
function e.localPrice(d,ce)local aG=1.0
if d and d.now>0 then
for J,c8 in ipairs(d.items)do
if(c8==9 and ce[8]==3)or(c8==10 and ce[1]==2)or(c8==26 and ce[1]==5)then
aG=0.8
end
end
end
if b.Events and b.Events.priceMult then aG=aG*b.Events.priceMult(d,ce[1])end
return z(1,y(ce[6]*aG))end
function e.buy(f,Z,ds)local a=b.person;local j=aP[Z]local d=D.Cities()[f]if not a or not j or not d or d.ghost or b.year<j[7]then return false,c(false,'Unavailable')end
local C=bp.swapActiveTown(f)if(C.stock[Z]or 0)<=0 then return false,c(false,'Out of stock')end
local aC=e.localPrice(d,j)if a.cash<aC then return false,c(false,'Not enough money')end
if j[9]and j[9]<=(a.bagType or 0)then return false,c(false,'Your bag is already as good.')end
if Z==7 and a.tent and not ds then return false,c(false,'You already have a tent.')end
if not ds and not j[9]then
if s.curWeight(a)+j[4]>s.maxWeight(a)then return false,c(false,'Too heavy (send to storage)')end
if s.curVolume(a)+j[5]>s.maxVolume(a)then return false,c(false,'Not enough bag volume')end
end
return p.tx(function()a.cash=a.cash-aC
C.stock[Z]=C.stock[Z]-1
C.cash=C.cash+aC
C.dirty=true
if ds then
C.locker[Z]=(C.locker[Z]or 0)+1
elseif j[9]then
a.bagType=z(a.bagType or 0,j[9])elseif Z==1 then a.rations=(a.rations or 0)+1
elseif Z==2 then a.meds=(a.meds or 0)+1
elseif Z==7 then a.tent=true
else e.bag[Z]=(e.bag[Z]or 0)+1 end
v.record(f,'item_'..Z,'$'..aC,c(false,'shop'),true)return true
end)end
function e.sell(f,Z)local a=b.person;local j=aP[Z];local d=D.Cities()[f]if not a or not j or not d or d.ghost or not e.hasItem(Z)then return false end
local C=bp.swapActiveTown(f)local dk=z(1,X(e.localPrice(d,j)*0.55))if(C.cash or 0)<dk then return false,c(false,'Shop out of cash')end
return p.tx(function()if Z==1 then a.rations=a.rations-1
elseif Z==2 then a.meds=a.meds-1
elseif Z==7 then a.tent=false
else
e.bag[Z]=e.bag[Z]-1
if e.bag[Z]<=0 then e.bag[Z]=nil end
end
a.cash=a.cash+dk
C.cash=C.cash-dk
C.stock[Z]=(C.stock[Z]or 0)+1
C.dirty=true
return true
end)end
function e.weeklyRoomRent(d)
local ea=au.monthlyRoomRent(d)if not ea then return nil end
return z(4,y(ea*7/30))end
function e.startLease(f,by)local a=b.person;local d=D.Cities()[f]if not a or not d or d.ghost then return false end
local bh=a.rentDebt or 0
if bh>0 and a.cash>=bh then p.tx(function()a.cash=a.cash-bh;a.rentDebt=0;b.lastMsg=c(false,'The old housing debt is paid: ')..b.dollars(bh);b.err=b.lastMsg;return true end)end
if(a.rentDebt or 0)>0 then return false,c(false,'Pay your housing debt first: ')..b.dollars(a.rentDebt)end
local cy=e.weeklyRoomRent(d)if not cy then return false end
local cQ=by=='dorm'and z(3,y(cy*0.65))
or by=='apt'and y(cy*1.65)or cy
local bN=by=='dorm'and 0 or cQ
if a.cash<bN then return false,c(false,'1-week deposit needed: ')..b.dollars(bN)end
return p.tx(function()if e.lease then e.terminateLease()end
a.cash=a.cash-bN
e.lease={cid=f,kind=by or'room',weekly=cQ,monthly=cQ*4,startDay=b.elapsed or 0,unpaidExact=0.0,deposit=bN,nightsLived=0}a.housing='rent';a.homeCid=f
v.record(f,'rent','$'..cQ..c(false,'/wk'),c(false,'lease'),true)
return true
end)end
function e.accrueRentNight()local K=e.lease
if not K then return 0 end
local bb=K.weekly or z(4,y((K.monthly or 28)/4))K.weekly=bb
K.unpaidExact=(K.unpaidExact or 0.0)+(bb/7.0)K.nightsLived=(K.nightsLived or 0)+1
if K.nightsLived%7==0 then
return e.settleAccruedRent()end
return 0
end
function e.settleAccruedRent()local K=e.lease;local a=b.person
if not K or not a then return 0 end
local b9=y(K.unpaidExact-1e-9)if b9<=0 then return 0 end
K.unpaidExact=z(0.0,K.unpaidExact-b9)local ef=_(a.cash,b9)
a.cash=a.cash-ef
local bX=b9-ef
if bX>0 then
local dX=_(K.deposit or 0,bX)K.deposit=(K.deposit or 0)-dX
bX=bX-dX
if bX>0 then a.rentDebt=(a.rentDebt or 0)+bX end
end
return b9
end
function e.terminateLease()local K=e.lease;local a=b.person
if not K or not a then return 0 end
local dU=math.ceil((K.unpaidExact or 0)-1e-6)local a5=(K.deposit or 0)-dU
if a5>=0 then
a.cash=a.cash+a5
else
local bh=-a5
local bU=_(a.cash,bh)a.cash=a.cash-bU
if bh>bU then a.rentDebt=(a.rentDebt or 0)+(bh-bU)end
end
e.lease=nil
e.syncHousing()b.dirty=true
return dU
end
function e.onHexEnter(fT)local fS=D.S(fT)if e.lease and fS~=e.lease.cid and not(b.Trip and b.Trip.cur)and not(b.Runs and b.Runs.cur)then
local eV=e.terminateLease()
if bp then
bp.pushPagedEntry(b.logbook,'logPages','lg',b.stamp(0)..' · '..c(false,'Town exit: lease closed, settled $')..eV)end
end
e.syncHousing()end
function e.syncHousing()local a=b.person
if not a then return end
local f=D.S(b.hero)local aH=f and e.ownedHome[f]if b.Trip and b.Trip.hotel(f)then a.housing,a.homeCid='hotel',0
elseif e.lease and e.lease.cid==f then a.housing,a.homeCid='rent',f
elseif aH and not aH.tenant then a.housing,a.homeCid='own',f
elseif f and f==a.home and not a.noKin then a.housing,a.homeCid='relatives',f
else a.housing,a.homeCid='none',0 end
end
function e.homePrice(d)local bb=e.weeklyRoomRent(d)if not bb then return nil end
local av=au.econState(d)return y(bb*144*(av.id=='boom'and 1.2 or av.id=='decline'and 0.7 or 1))
end
function e.buyHome(f)local a=b.person;local d=D.Cities()[f]if not a or not d or d.ghost or e.ownedHome[f]then return false end
local aC=e.homePrice(d)if not aC then return false,c(false,'No houses for sale here.')end
if a.cash<aC then return false,c(false,'The house costs ')..b.dollars(aC)end
return p.tx(function()if e.lease and e.lease.cid==f then e.terminateLease()end
a.cash=a.cash-aC
local cj=au.monthlyRoomRent(d)or 40
e.ownedHome[f]={cond=8,upkeep=z(4,y(cj*0.18)),tenant=false,rentRate=cj}e.syncHousing()
b.log(c(false,'Home'),c(false,'Bought a house in '..D.title(d)..' for '..b.dollars(aC)..'.'))return true
end)end
function e.homeValue(f,k)k=k or e.ownedHome[f]local d=D.Cities()[f]
return k and X((e.homePrice(d)or 200)*(k.f or 1)*(0.3+0.05*k.cond))or 0
end
function e.repairCost(f,k)k=k or e.ownedHome[f];return z(4,X((e.homePrice(D.Cities()[f])or 300)*0.025*(k and k.f or 1)))end
e.flats={}function e.props(f)
local B={}if e.ownedHome[f]then B[1]=e.ownedHome[f]end
for J,k in ipairs(e.flats)do if k.cid==f then B[#B+1]=k end end
return B
end
function e.allProps()local B={}for f,k in pairs(e.ownedHome)do B[#B+1]={f,k}end
for J,k in ipairs(e.flats)do B[#B+1]={k.cid,k}end
return B
end
function e.addProp(f,k)if e.ownedHome[f]then k.cid=f;e.flats[#e.flats+1]=k else k.cid=nil;e.ownedHome[f]=k end
e.syncHousing()return k
end
function e.removeProp(f,k)if e.ownedHome[f]==k then
e.ownedHome[f]=nil
for i,x in ipairs(e.flats)do if x.cid==f then table.remove(e.flats,i);x.cid=nil;e.ownedHome[f]=x;break end end
else for i,x in ipairs(e.flats)do if x==k then table.remove(e.flats,i);break end end end
e.syncHousing()end
function e.moveInto(f,k)
local aY=e.ownedHome[f]if aY~=k then
for i,x in ipairs(e.flats)do if x==k then table.remove(e.flats,i);break end end
k.cid=nil;e.ownedHome[f]=k
if aY then aY.cid=f;e.flats[#e.flats+1]=aY end
end
k.tenant,k.mode=false,nil
if e.lease and e.lease.cid==f then e.terminateLease()end
e.syncHousing()end
function e.rentIncome(k,d,cH)cH=cH or k.mode
if cH=='rooms'or cH=='beds'then return b.Home.roomIncome(k,d)end
local b0=k.up or{}local i=(k.f or 1)*(0.5+0.06*k.cond)*(1+(b0.furn and 0.2 or 0)+(b0.pipes and 0.12 or 0)+(b0.power and 0.08 or 0)+(b0.stove and 0.05 or 0))
return z(1,X((e.weeklyRoomRent(d)or 6)*i+0.5))end
function e.week(a,n)for J,M in ipairs(e.allProps())do
local f,k=M[1],M[2]local d=D.Cities()[f]a.cash=z(0,a.cash-z(1,y(k.upkeep/4)))if k.tenant and d and not d.ghost and k.cond>=3 then
local d3=e.rentIncome(k,d)a.cash=a.cash+d3
if n then n.earned=n.earned+d3 end
end
k.wear=(k.wear or 0)+(not k.tenant and 1 or(k.mode=='beds'or k.mode=='rooms')and(b.Home.count(k,'dorm')>0 and 4 or 3)or 2)if k.wear>=14 then
k.wear=0;k.cond=z(1,k.cond-1)
if k.cond==4 then b.log(c(false,'Home'),c(false,'Needs repair: ')..(b.Market and b.Market.homeName(k)or c(false,'house'))..', '..D.title(d)..'.')end
if k.cond==2 and k.tenant then b.log(c(false,'Home'),c(false,'The tenants left: the place is no longer fit to live in.'))end
end
end
local K=e.lease
if K and(a.rentDebt or 0)>0 then
if a.cash>0 then
local bU=_(a.cash,a.rentDebt);a.cash=a.cash-bU;a.rentDebt=a.rentDebt-bU
end
if a.rentDebt>=2*(K.weekly or 8)then
e.terminateLease()b.log(c(false,'Housing'),c(false,'Evicted for unpaid rent.'))
if n then n.stopReason=c(false,'Evicted: more than two weeks of unpaid rent.')end
elseif n and a.rentDebt>0 then
n.stopReason=c(false,'The landlord demands unpaid rent: ')..b.dollars(a.rentDebt)
end
end
end
local function gi(C,N)local a,j=b.person,aP[N]if(N==7 and a.tent)then b.err=c(false,'You already have a tent.');return end
if s.curWeight(a)+j[4]>s.maxWeight(a)or s.curVolume(a)+j[5]>s.maxVolume(a)then
b.err=c(false,'Does not fit in your bag.');return
end
p.tx(function()C.locker[N]=(C.locker[N]or 1)-1;C.dirty=true
if C.locker[N]<=0 then C.locker[N]=nil end
if N==1 then a.rations=(a.rations or 0)+1
elseif N==2 then a.meds=(a.meds or 0)+1
elseif N==7 then a.tent=true
else e.bag[N]=(e.bag[N]or 0)+1 end
end)end
local function fh()local f=D.S(b.hero);local d=D.city(b.hero);local a=b.person
if not f or not d then b.screen='place';return end
local C=bp.swapActiveTown(f)b.header(c(false,'Shops'),c(false,'Bag ')..s.curWeight(a)..'/'..s.maxWeight(a)..c(false,' kg, ')..s.curVolume(a)..'/'..s.maxVolume(a)..c(false,' L  ·  shop cash $')..(C.cash or 0))
local bq={}for J,j in ipairs(aP)do
if b.year>=j[7]and((C.stock[j[1]]or 0)>0 or e.hasItem(j[1]))then bq[#bq+1]=j end
end
if#bq==0 then b.wrap(c(false,'Empty shelves: nothing gets delivered here.'),120,444,26)end
local t,G=b.pager(630,#bq,6)for i=t,G do
local j=bq[i]local h=72+(i-t)*92
local bi=e.localPrice(d,j)local bk=C.stock[j[1]]or 0
local dY=e.hasItem(j[1])b.card(8,h,464,86)b.bold(16,h+5,c(j[2],j[3]),300,19)b.text(318,h+7,j[4]..c(false,' kg · ')..j[5]..c(false,' L'),146,16,true)
b.text(16,h+27,e.note(j[1]),440,16)b.text(16,h+56,bk..c(false,' left')..(dY and c(false,'  · owned')or''),124,16)if dY and not j[9]then
b.btn(144,h+44,114,40,c(false,'Sell $')..z(1,X(bi*0.55)),function()local bA,aM=e.sell(f,j[1]);b.err=not bA and(aM or c(false,'Not bought here.'))or nil
end)end
if bk>0 then
b.btn(260,h+44,98,40,c(false,'Store it'),function()local bA,aM=e.buy(f,j[1],true);b.err=bA and c(false,'Bought and put in storage (Housing).')or aM
end)b.btn(360,h+44,110,40,c(false,'Buy $')..bi,function()
local bA,aM=e.buy(f,j[1],false);b.err=not bA and aM or nil
end)end
end
b.bottom(b.go('place'))end
local function ff()local f=D.S(b.hero);local d=D.city(b.hero);local a=b.person
if not f or not d then b.screen='place';return end
e.syncHousing()
local bc=e.weeklyRoomRent(d)or 8
local C=bp.swapActiveTown(f)local J,ck,b_=b.Week.shelterInfo(a)b.header(c(false,'Housing'),c(false,'Now: ')..ck..'  ·  +'..b_..c(false,' a night'))local ci=e.props(f)
b.tabs({c(false,'Where I live'),c(false,'My property')..(#ci>0 and' · '..#ci or''),c(false,'Storage')})local K=e.lease
local aH=e.ownedHome[f]local h=208
if b.filter==1 then
if(a.rentDebt or 0)>0 then
b.btn(8,h,464,54,c(false,'Pay housing debt: $')..a.rentDebt,function()
if a.cash<=0 then b.err=c(false,'No money.');return end
p.tx(function()local o=_(a.cash,a.rentDebt);a.cash=a.cash-o;a.rentDebt=a.rentDebt-o end)end)h=h+62
end
if K and K.cid==f then
local bb=K.weekly or bc
b.card(8,h,464,62)b.bold(16,h+6,(K.kind=='dorm'and c(false,'Dorm bed')or K.kind=='apt'and c(false,'Rented flat')or c(false,'Room'))..' · $'..bb..c(false,'/wk'),444,19)
b.text(16,h+34,c(false,'Due so far $')..math.ceil(K.unpaidExact-1e-6)..c(false,'  ·  deposit $')..(K.deposit or 0),444,17)h=h+70
b.btn(8,h,464,54,c(false,'Move out (settled by days)'),function()b.confirm(c(false,'Move out?'),c(false,'The lease ends and the deposit covers what is due.')..((aH or f==a.home and not a.noKin)and''or c(false,' You will have no bed here.')),function()p.tx(e.terminateLease)end,c(false,'Move out'))
end)h=h+66
if aH then b.wrap(c(false,'Meanwhile your own property can be let: see My property.'),h,444,23)end
else
if aH and not aH.tenant then
b.card(8,h,464,62,function()b.estate=aH;b.screen='estate'end)
b.bold(16,h+6,c(false,'At home: ')..b.Market.homeName(aH),420,19)b.text(16,h+34,c(false,'condition ')..aH.cond..c(false,'/10 · tap to manage'),420,17)b.bold(446,h+18,'›',22,26)h=h+70
elseif a.housing=='relatives'then h=b.wrap(c(false,'You live with relatives, free. You may also rent.'),h,444,23)+8
elseif aH then h=b.wrap(c(false,'Your own place is let. Rent something simpler or move back in from My property.'),h,444,23)+8 end
local dj={{'dorm',c(false,'Dorm bed'),z(3,y(bc*0.65)),0,'+60'},
{'room',c(false,'Room'),bc,bc,'+75'},{'apt',c(false,'Apartment'),y(bc*1.65),y(bc*1.65),c(false,'+75, calmer')},}for J,Q in ipairs(dj)do
b.card(8,h,464,62)b.bold(16,h+6,Q[2]..' · $'..Q[3]..c(false,'/wk'),320,19)
b.text(16,h+34,c(false,'energy ')..Q[5]..(Q[4]>0 and c(false,' · deposit $')..Q[4]or c(false,' · no deposit')),320,16)b.btn(350,h+6,116,50,c(false,'Rent'),function()local bA,S=e.startLease(f,Q[1]);b.err=not bA and S or nil
end)h=h+68
end
end
if e.homePrice(d)and p.screens.homes then b.btn(8,700,464,60,c(false,'Buy: flats and houses'),b.go('homes'))end
elseif b.filter==2 then
if#ci==0 then b.wrap(c(false,'You own nothing in this town. Buy a place to live in or to let, to a family or bed by bed.'),212,444,26)end
local t,G=b.pager(640,#ci,5)for i=t,G do
local k=ci[i]local cp=208+(i-t)*84
b.card(8,cp,464,78,function()b.estate=k;b.screen='estate'end)b.bold(18,cp+8,b.Market.homeName(k),300,20)b.bold(322,cp+8,c(false,'cond. ')..k.cond..'/10',120,18,true)
b.text(18,cp+42,k.tenant and k.cond>=3 and(((k.mode=='beds'or k.mode=='rooms')and c(false,'let by the room · +$')or c(false,'let to a family · +$'))..e.rentIncome(k,d)..c(false,'/wk'))or k==aH and a.housing=='own'and(c(false,'you live here')..(b.Home.roomIncome(k,d)>0 and c(false,' · lodgers +$')..b.Home.roomIncome(k,d)or''))or b.Home.roomIncome(k,d)>0 and c(false,'rooms let · +$')..b.Home.roomIncome(k,d)or c(false,'empty, costs only'),420,18)
b.bold(446,cp+26,'›',22,26)end
if e.homePrice(d)and p.screens.homes then b.btn(8,700,464,60,c(false,'Buy more'),b.go('homes'))end
else
b.bold(16,h,c(false,'Stored in this town'),448,18)h=h+30
local bQ={}for N,bk in pairs(C.locker or{})do if bk>0 then bQ[#bQ+1]=N end end
table.sort(bQ)if#bQ==0 then b.wrap(c(false,'Empty. Send things here from the shop.'),h,448,24)end
local t,G=b.pager(716,#bQ,8)for i=t,G do
local N=bQ[i];local j=aP[N]b.btn(8,h+(i-t)*58,464,52,c(false,'Take: ')..c(j[2],j[3])..' x'..C.locker[N],function()gi(C,N)end)
end
end
b.bottom(b.go('place'))end
function e.pack()local G={}for i,I in pairs(e.bag)do if I>0 then G[#G+1]=i..':'..I end end
local K=e.lease
local fM=K and table.concat({K.cid,K.kind,K.weekly or 8,K.startDay,string.format('%.4f',K.unpaidExact or 0),K.deposit or 0},':')or''
local di={}for f,k in pairs(e.ownedHome)do
di[#di+1]=table.concat({f,k.cond,k.upkeep,k.tenant and 1 or 0,k.rentRate},':')end
return table.concat(G,',')..'|'..fM..'|'..table.concat(di,',')end
function e.unpack(ab)e.bag,e.lease,e.ownedHome,e.flats={},nil,{},{}
if not ab or ab==''then return end
local eX,df,fY=ab:match('^([^|]*)|([^|]*)|(.*)$')for aN in(eX or''):gmatch('[^,]+')do local i,I=aN:match('^(%d+):(%d+)$');if i then e.bag[tonumber(i)]=tonumber(I)end end
if df and df~=''then
local f,fD,bb,dn,go,bN=df:match('^(%d+):([^:]+):(%d+):(%d+):([%d%.]+):(%d+)$')
if f then
local eD=tonumber(bb)e.lease={cid=tonumber(f),kind=fD,weekly=eD,monthly=eD*4,startDay=tonumber(dn),unpaidExact=tonumber(go),deposit=tonumber(bN)}end
end
for aN in(fY or''):gmatch('[^,]+')do
local f,e3,gp,gj,f7=aN:match('^(%d+):(%d+):(%d+):(%d+):(%d+)$')
if f then e.ownedHome[tonumber(f)]={cond=tonumber(e3),upkeep=tonumber(gp),tenant=gj=='1',rentRate=tonumber(f7)}end
end
end
b.Items=e
p.reg('items_housing',{bagWeight=e.bagWeight,bagVolume=e.bagVolume,weeklyRoomRent=e.weeklyRoomRent,
initTownState=e.initTownState,packTownState=e.packTownState,unpackTownState=e.unpackTownState,accrueRentNight=e.accrueRentNight,settleAccruedRent=e.settleAccruedRent,terminateLease=e.terminateLease,onHexEnter=e.onHexEnter,
pack=e.pack,unpack=e.unpack,week_end=e.week,extra=function()local eA={}for f,k in pairs(e.ownedHome)do eA[f]=k.wear or 0 end
return{fl=e.flats,wear=eA,nights=e.lease and e.lease.nightsLived or nil}end,setExtra=function(o)
e.flats=o.fl or{}for f,L in pairs(o.wear or{})do if e.ownedHome[f]then e.ownedHome[f].wear=L end end
if e.lease then e.lease.nightsLived=o.nights or 0 end
end,deal_cards=function(bv)if e.lease then
local d=D.Cities()[e.lease.cid]
bv[#bv+1]={c(false,'Lease (')..(d and D.title(d)or'?')..'): $'..(e.lease.weekly or 8)..c(false,'/wk · due $')..y(e.lease.unpaidExact),b.go('housing')}end
end,screens={shop=fh,housing=ff},
})
end
do
local b=p.V
local X,_,z,y,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c=b.L
local D,s,bp=b.World,b.Hero,b.Store
local l={tempo='normal',foodPlan=4,remainingDays=0,acc=nil,lastReport=nil,}b.weekTempo='normal'
function l.shelterInfo(a)local f=D.S(b.hero)local e=b.Items
if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then
return'dorm',c(false,'Prison cell'),p.cfg.sleepDorm
end
if e and e.syncHousing then e.syncHousing()end
if a.housing=='hotel'then return'home',c(false,'Hotel'),p.cfg.sleepHome end
if f and(a.housing=='relatives'or a.housing=='rent'or a.housing=='own')then
if a.housing=='rent'and e and e.lease and e.lease.kind=='dorm'then
return'dorm',c(false,'Dormitory'),p.cfg.sleepDorm
end
local bS=a.housing=='own'and c(false,'Own home')
or a.housing=='relatives'and c(false,'Relatives')or c(false,'Rented room')return'home',bS,p.cfg.sleepHome
elseif a.tent then
return'tent',c(false,'Tent'),p.cfg.sleepTent
end
return'open',c(false,'outdoors, no roof'),p.cfg.sleepOpen
end
function l.shiftEnergyCost()local aj=b.Jobs and b.Jobs.current
if not aj then return 0 end
local fk=(aj.load==1 and 3 or aj.load==2 and 5 or 7)+(l.tempo=='hard'and 2 or 0)return fk*8+(s.trait(b.person,'lame')and aj.load>=2 and 6 or 0)-(b.Items and b.Items.shiftRelief and b.Items.shiftRelief(aj)or 0)
end
local function bw(a)local aj=b.Jobs and b.Jobs.current
local f=aj and aj.craftId or nil
return{startCash=a.cash,earned=0,bizProfit=0,bizDivs=0,foodSpent=0,rentAccrued=0,transitSpent=0,daysWorked=0,daysLived=0,stopReason=nil,stopCode=nil,seen=false,
startHealth=a.health,startEnergy=a.energy,startSatiety=a.satiety,startStress=a.stress or 0,craftId=f,startCraft=f and s.craftLevel(a,f)or 0,}end
function l.dayLimit()local bJ=b.Jobs and b.Jobs.current
local cz=bJ and b.weekday()<=5 and bJ.lastShiftDay~=b.elapsed and(b.elapsed or 0)>=(bJ.leaveUntil or 0)
return cz and 15*60 or 23*60,cz
end
function l.minutesLeft()return l.dayLimit()-((b.hour or 8)*60+(b.minute or 0))end
function l.spend(d9)if l.minutesLeft()<d9 then
local J,cz=l.dayLimit()b.err=cz and c(false,'You still have a shift today: no free time left. Press "Day".')
or c(false,'The day is over. Press "Day" to sleep.')return false
end
local S=(b.hour or 8)*60+(b.minute or 0)+d9
b.hour,b.minute=X(S/60),S%60
b.dirty=true
return true
end
local eI={[2]=31,[4]=42,[7]=56}
function l.dailyBurn(n)local de=n and n.loadToday or 1
return(de==3 and 34 or de==2 and 31 or 28)+(de>0 and l.tempo=='hard'and n and n.loadToday and 2 or 0)end
local function fb(a,n)local eZ=l.dailyBurn(n)n.loadToday=nil
local aw=0
local bo=b.Jobs and b.Jobs.current
local ei=b.EduLaw and(b.EduLaw.prisonDays or 0)>0
if ei then aw=29
elseif D.S(b.hero)and a.cash>=2 then
local bW=l.foodPlan
local eu=(8-b.weekday())%7+1
if bW>2 and a.cash<bW*eu then bW=a.cash>=4*eu and 4 or 2 end
local e9=b.Events and b.Events.foodExtra()or 0
local bd=_(a.cash,bW+e9)a.cash=a.cash-bd
n.foodSpent=n.foodSpent+bd
aw=eI[bW]or 31
if bW>=7 then a.mood=E((a.mood or 60)+4,0,100);a.stress=z(0,(a.stress or 0)-2)end
elseif(a.rations or 0)>0 then
a.rations=a.rations-1;aw=40
elseif bo and D.S(b.hero)and(bo.owed or 0)+2<=bo.weeklyPay*(bo.shiftsDone or 0)/5 then
bo.owed=(bo.owed or 0)+2;aw=31
n.note=c(false,'Meals on account: they come off your pay.')
elseif D.S(b.hero)and a.satiety<45 then
aw=26;a.mood=E((a.mood or 60)-4,0,100);a.stress=_(100,(a.stress or 0)+2)n.note=(D.city(b.hero)or{}).class==1 and c(false,'The neighbours fed you: a pie, some advice and more advice.')or c(false,'You ate at the charity kitchen: thin soup, but with a prayer.')
end
if not bo and not ei and D.S(b.hero)and a.cash<20 and(b.elapsed or 0)>=(a.poorDay or 0)then
a.poorDay=(b.elapsed or 0)+14
n.stopReason=c(false,'Money is running out and there is no job. Look into Place, Jobs: simple work is always there, and seasonal work too.')
end
a.satiety=E(a.satiety-eZ+aw,0,100)if aw==0 and a.satiety<30 then
n.stopCode='hunger'n.stopReason=c(false,'Nothing to eat: no money and no rations.')end
end
function l.passNight(n,cl)local a=b.person
if not a or not a.alive then return'dead'end
n=n or l.acc or bw(a)local e,ag=b.Items,b.Jobs
p.emit('day_step',a,n)if a.cash<4 and b.Biz then for J,x in ipairs(b.Biz.firms)do if x.cash>=15 then x.cash=x.cash-10;a.cash=a.cash+10;break end end end
fb(a,n)if e and e.lease then
local fU=(e.lease.weekly or 8)/7.0
e.accrueRentNight()n.rentAccrued=n.rentAccrued+fU
end
local cY=cl or(l.shelterInfo(a))local dt=cY=='open'and D.city(b.hero)if dt and not dt.ghost and a.cash>=2 then
local dT=dt.class>=3 and a.cash>=3 and 3 or 2
a.cash=a.cash-dT;n.rentAccrued=n.rentAccrued+dT;cY='dorm'n.note=n.note or c(false,'Nights at the doss house. Rent a room: Place, Housing.')end
local aY=a.health
s.sleepNight(a,cY)if a.alive and a.health<35 and aY>a.health and not n.stopReason and(b.elapsed or 0)>=(a.weakDay or 0)then
a.weakDay=(b.elapsed or 0)+7
n.stopCode='ill';n.stopReason=c(false,'Health is running out: ')..y(a.health)..c(false,'. You need a doctor, food and a roof.')
end
local fR,bS,U=b.future(1)local fX=b.year
b.day=fR;b.date(bS);b.year=U;b.elapsed=(b.elapsed or 0)+1
b.hour,b.minute=8,0
n.daysLived=n.daysLived+1
if a.alive and b.current()==(a.m or 7)and b.day==(a.day or 1)then s.birthday(a)end
if b.year>fX then p.emit('year_end',b.year)end
if a.alive and b.weekday()==1 then
if ag and ag.current then n.earned=n.earned+ag.closePayWeek(n)end
p.emit('week_end',a,n)end
if not a.alive then l.die(n);return'dead'end
if n.stopReason then return'paused'end
return'ok'end
l.finishDayEvening=l.passNight
function l.die(n)n=n or{}n.stopReason=c(false,'The hero passed away.')l.remainingDays,l.acc=0,nil
if b.EduLaw and b.EduLaw.checkDeathBio then b.EduLaw.checkDeathBio()end
if p.screens.bio_end then b.screen='bio_end'end
end
function l.travel(aS,cl,n)local a=b.person
n=n or bw(a)aS=z(1,y(aS))local eb=cl=='ride'and 24 or 22
while(b.hour or 8)+aS>=eb do
aS=aS-(eb-(b.hour or 8))if l.passNight(n,cl)=='dead'then return false,n end
if cl=='ride'then aS=aS-8 end
if aS<=0 then aS=0;break end
end
b.hour=_(22,(b.hour or 8)+z(0,aS))return a.alive,n
end
function l.restDay()local a=b.person
local n=bw(a)a.stress=z(0,(a.stress or 0)-12)a.mood=E((a.mood or 50)+6,0,100)
local bJ=b.Jobs and b.Jobs.current
if bJ and b.weekday()<=5 then bJ.lastShiftDay=b.elapsed end
return l.passNight(n)end
function l.stepOneDay(n)local a=b.person
if not a or not a.alive then return'dead'end
n=n or bw(a)p.emit('morning',a,n)if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return l.passNight(n,'dorm')end
if(a.illness or 0)>=2 then
n.stopCode='ill'n.sickDays=(n.sickDays or 0)+1
local C=l.passNight(n)if C~='dead'and(a.illness or 0)>=2 then
n.stopReason=c(false,'You are seriously ill and stay in bed. See a doctor or take medicine.')
return'paused'end
return C
end
local ez=b.weekday()local ag=b.Jobs
if ag and ag.current and ez<=5 and ag.current.lastShiftDay~=b.elapsed then
b.hour,b.minute=8,0
local d=D.Cities()[ag.current.cid]if d and#d.cells>2 and a.cash>=1 and D.S(b.hero)==ag.current.cid then
a.cash=a.cash-1;n.transitSpent=n.transitSpent+1
end
n.loadToday=ag.current.load
local eE,dp=ag.workShift(l.tempo)n.daysWorked=n.daysWorked+(eE or 0)if(eE or 0)==0 then n.loadToday=nil end
if dp=='event'and ag.pendingEvent then
return'event'elseif type(dp)=='string'then
n.stopCode=(a.illness or 0)>0 and'ill'or'exhausted'n.stopReason=dp
a.stress=z(0,(a.stress or 0)-8)return l.passNight(n)end
elseif b.Trip and b.Trip.away()and b.Trip.cur.f then b.Trip.shift()elseif ez>=6 then
a.stress=z(0,(a.stress or 0)-12)a.mood=E((a.mood or 50)+6,0,100)end
return l.passNight(n)end
local function bL(n,ge)l.lastReport=n;l.acc=nil;b.busySub=nil
local a=b.person
if not a.alive then b.screen=p.screens.bio_end and'bio_end'or'week_report'
elseif b.Biz and b.Biz.pendingEvent then b.screen='biz_event'elseif b.Social and b.Social.pendingReq then b.screen='friend_req'elseif b.Scene and b.Scene.q[1]then b.screen='scene'elseif b.Events and b.Events.pending then b.screen='world_event'elseif b.Story and b.Story.pending then b.screen='story'
elseif ge then b.screen='week_report'else
local function j(ay,aY)local o=y(ay-(aY or ay));return(o>=0 and'+'or'')..o end
b.err=n.diary or b.weekdays()[b.weekday()]..' '..b.stamp(0):sub(1,5)..': '..c(false,'cash ')..j(a.cash,n.startCash)
..c(false,' · energy ')..j(a.energy,n.startEnergy)..c(false,' · food ')..j(a.satiety,n.startSatiety)..(n.daysWorked>0 and c(false,' · shift done')or'')if b.screen=='shift_event'or b.screen=='week_report'then b.screen=D.S(b.hero)and'place'or'map'end
end
end
l.afterTurn,l.newLedger=bL,bw
function l.resolveShiftChoice(dI)p.tx(function()if dI then dI()end
local n=l.acc or bw(b.person)l.acc=n
local bD=l.passNight(n)if bD=='paused'or bD=='dead'then bL(n,true);return end
if l.remainingDays>0 then l.advanceTurn()else bL(n,n.daysLived>1)end
end)end
function l.advanceTurn(fs)local a=b.person
if not a then return end
if not a.alive then l.die();return end
if b.Jobs and b.Jobs.pendingEvent then b.screen='shift_event';return end
if b.Biz and b.Biz.pendingEvent then b.screen='biz_event';return end
if b.Social and b.Social.pendingReq then b.screen='friend_req';return end
if b.Scene and b.Scene.q[1]then b.screen='scene';return end
p.tx(function()local cF=(b.Jobs and b.Jobs.current~=nil)or(b.Politics and b.Politics.mayorCid>0)or(b.Biz and#b.Biz.firms>0)
local bF=fs or(l.remainingDays>0 and l.remainingDays)or(cF and 7 or 1)local n=l.acc or bw(a)l.acc=n
b.weekTempo=l.tempo
b.cancel=nil
for j=1,bF do
b.busySub=c(false,'day ')..j..c(false,' of ')..bF
b.pause(6)local bD=l.stepOneDay(n)if bD=='event'then
if bF>=20 and b.Jobs and b.Jobs.pendingEvent then
b.Jobs.pendingEvent.opts[3][2]()bD=l.passNight(n)else
l.remainingDays=bF-j
b.screen='shift_event'return
end
end
local f1=(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)
or(b.Scene and b.Scene.q[1])or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)if bD=='paused'or bD=='dead'or f1 then
l.remainingDays=a.alive and z(0,bF-j)or 0
bL(n,true)return
end
if b.cancel then
b.cancel=nil
l.remainingDays=0
if j<bF then n.note=c(false,'Stopped by you.')end
bL(n,true)return
end
end
l.remainingDays=0
bL(n,bF>1 or n.daysLived>1)end)end
function l.pendingAny()return b.Jobs.pendingEvent or b.Biz and b.Biz.pendingEvent or b.Social and b.Social.pendingReq or b.Scene and b.Scene.q[1]or b.EduLaw and(b.EduLaw.prisonDays or 0)>0 end
local function fg()local cE=b.Jobs and b.Jobs.pendingEvent
if not cE then b.screen='place';return end
b.header(cE.title)local h=b.wrap(cE.desc,82,442,26)for u,ee in ipairs(cE.opts)do
b.btn(8,z(250,h+20)+(u-1)*76,464,68,ee[1],function()l.resolveShiftChoice(ee[2])
end)end
end
function l.diagnose(a,r)local gd,ck,b_=l.shelterInfo(a)local cm=l.shiftEnergyCost()local f=D.S(b.hero)if(a.illness or 0)>=1 or(r and r.stopCode=='ill')then
local d0=(a.meds or 0)>0
return{title=c(false,'TREATMENT NEEDED: ')..s.illName(a.illness),
body=c(false,'Illness drains health and doubles fatigue. Food or bars will not cure it — visit a hospital doctor or take medicine!'),btn=d0 and c(false,'Take medicine')
or c(false,'See a doctor'),act=function()if d0 then
p.tx(function()a.meds=a.meds-1;a.illness=z(0,(a.illness or 1)-1);s.heal(a,8)end)else
b.screen='clinic'end
end}end
if gd=='open'and(cm>b_ or a.energy<50 or(r and r.stopCode=='exhausted'))then
return{title=c(false,'EXHAUSTION CAUSE: SLEEPING OUTDOORS!'),body=c(false,'Food restores satiety, but ENERGY comes from sleep! Sleeping outdoors gives only +24 energy vs '..z(32,cm)..' needed per shift. Rent a room or dorm!'),
btn=f and c(false,'Find a room')or c(false,'Open the map'),act=b.go(f and'housing'or'map'),}end
if(r and r.stopCode=='exhausted')or a.energy<40 or(cm>0 and cm>b_)then
local db=(l.tempo=='hard')return{title=db and c(false,'EXHAUSTED: OVERTIME OVERLOAD!')
or c(false,'LOW ENERGY — REST NEEDED'),body=db
and c(false,'Overtime burns '..cm..' energy/day while sleep restores +'..b_..'. Switch to Normal tempo and rest!')
or c(false,'Energy is low ('..a.energy..'/100). Sleep under a roof without working to restore full stamina.'),btn=db and c(false,'Slow down and sleep')
or c(false,'A day of rest'),act=function()p.tx(function()l.tempo='normal';b.weekTempo='normal'l.restDay()end)end}end
if a.satiety<38 then
return{title=c(false,'HUNGER IS DRAINING YOUR STRENGTH!'),body=c(false,
'Satiety dropped to '..a.satiety..'/100! Hunger cuts sleep recovery by 35% and hurts health. Eat at a cafe or raise your food budget!'),btn=(f and a.cash>=2)and c(false,'Eat at the canteen · $2, 45 min')or c(false,'Change the food plan'),
act=function()if f and a.cash>=2 then
if l.spend(45)then p.tx(function()a.cash=a.cash-2;a.satiety=E(a.satiety+42,0,100);a.mood=E((a.mood or 60)+5,0,100)end)end
else
l.foodPlan=z(4,l.foodPlan);b.screen='week_plan'end
end}end
if(a.stress or 0)>=58 then
return{title=c(false,'HIGH STRESS / BURNOUT ('..(a.stress or 0)..'/100)'),body=c(false,'High stress halves skill growth at 70+! Unwind at the town park ($0), bar ($4), or restaurant.'),
btn=c(false,'How to calm down'),act=b.go('nerves'),}end
return{title=c(false,'ALL VITALS HEALTHY & BALANCED'),body=c(false,
'Sleep ('..ck..', +'..b_..' en) and food cover your workload. Energy=sleep, Food=cafe, Stress=park/bar, Illness=clinic.'),btn=nil,act=nil,}end
function l.balance(a)local J,an,aw=l.shelterInfo(a)local bd=l.shiftEnergyCost()
if a.satiety<25 then aw=X(aw*0.65)end
return aw-bd,an,aw,bd
end
local function fi()local a=b.person
b.header(c(false,'Week plan'))local aj=b.Jobs and b.Jobs.current
local eB=(aj and aj.weeklyPay or 0)+(b.Politics and b.Politics.mayorSalary and b.Politics.mayorSalary()or 0)
local bc=(b.Items and b.Items.lease and b.Items.lease.weekly)or 0
local bO=b.Events and b.Events.foodExtra()or 0
local eC=(l.foodPlan+bO)*7
local b7=0
for J,am in ipairs(b.EduLaw and b.EduLaw.loans or{})do if am.principal>0 then b7=b7+am.weeklyPay end end
local a5=eB-bc-eC-b7
b.bold(16,76,c(false,'A week: ')..(a5>=0 and'+'or'')..b.dollars(a5),448,24)b.text(16,110,c(false,'wages ')..b.dollars(eB)..c(false,' · rent ')..b.dollars(bc)..c(false,' · food ')..b.dollars(eC)..(b7>0 and(c(false,' · loan ')..b.dollars(b7))or''),448,17)
local function el(h,gm,dj,al,ga)b.bold(16,h,gm,448,18)for u,Q in ipairs(dj)do
local o=8+(u-1)*157
b.btn(o,h+26,150,60,Q[2],function()ga(Q[1])end)if Q[1]==al then b.box(o+3,h+29,144,54);b.ink(o+6,h+78,138,5)end
end
end
el(146,c(false,'Work pace'),{{'mentor',c(false,'Learn')},{'normal',c(false,'Normal')},{'hard',c(false,'Overtime')}},l.tempo,function(I)l.tempo=I;b.dirty=true end)
b.text(16,236,l.tempo=='mentor'and c(false,'skill grows faster, pay -10%')or l.tempo=='hard'and c(false,'pay +15%, much more tiring')or c(false,'usual pay and fatigue'),448,17)
el(268,c(false,'Food (per day)'),{{2,c(false,'Frugal $')..(2+bO)},{4,c(false,'Normal $')..(4+bO)},{7,c(false,'Hearty $')..(7+bO)}},l.foodPlan,function(I)l.foodPlan=I;b.dirty=true end)local dE,ck,aw,bd=l.balance(a)
b.line(14,368,466,368)b.bold(16,378,c(false,'Will your strength last')..': '..(dE>=0 and c(false,'yes')or c(false,'no')),448,20)local aM=c(false,'Bed: ')..ck..c(false,', sleep gives +')..aw..(bd>0 and(c(false,', a shift takes ')..bd)or'')..'. '
if dE<0 then aM=aM..(aw<=24 and c(false,'Find a roof first.')or c(false,'Slow down.'))end
b.wrap(aM,408,444,25,3)local dd=l.remainingDays
if dd>0 then
b.btn(8,490,464,58,c(false,'Live the paused days: ')..dd,function()l.advanceTurn(dd)end)
end
b.btn(8,556,228,64,c(false,'One week'),function()l.advanceTurn(7)end)b.btn(244,556,228,64,c(false,'One month'),function()b.confirm(c(false,'Live 30 days in a row?'),c(false,'You will live by this plan. Time stops by itself when something important happens: illness, debt, a letter, a decision at work.'),function()l.advanceTurn(30)end,c(false,'Live a month'))
end)b.bottom(b.go('deals'))end
local function fj()local r=l.lastReport;local a=b.person
if not r then b.screen='deals';return end
r.seen=true
b.header(c(false,'Result: ')..r.daysLived..c(false,' d'),b.weekdays()[b.weekday()]..' '..b.stamp(0))
local h=78
if r.stopReason then h=b.wrap(r.stopReason,h,444,28,4)+6;b.line(14,h,466,h);h=h+8
elseif r.note then h=b.wrap(r.note,h,444,26,2)+6 end
local a5=a.cash-(r.startCash or a.cash)b.bold(16,h,b.dollars(a.cash)..'  ('..(a5>=0 and'+'or'')..b.dollars(a5)..')',448,26)
h=h+38
local at={}if r.daysWorked>0 then at[#at+1]=c(false,'shifts: ')..r.daysWorked end
if r.earned>0 then at[#at+1]=c(false,'earned ')..b.dollars(r.earned)end
if(r.bizProfit or 0)~=0 then at[#at+1]=c(false,'business ')..b.dollars(r.bizProfit)end
if r.foodSpent+r.transitSpent>0 then at[#at+1]=c(false,'food and fares ')..b.dollars(r.foodSpent+r.transitSpent)end
if r.rentAccrued>=1 then at[#at+1]=c(false,'rent ')..b.dollars(y(r.rentAccrued))end
if(r.family or 0)~=0 then at[#at+1]=c(false,'family ')..(r.family>0 and'+'or'')..b.dollars(r.family)end
if(r.tax or 0)>0 then at[#at+1]=c(false,'taxes ')..b.dollars(r.tax)end
if#at>0 then h=b.wrap(table.concat(at,' · '),h,444,25,3)+6 end
if r.craftId then
local j=s.craftLevel(a,r.craftId)-(r.startCraft or 0)if j>0 then b.text(16,h,s.craftName(r.craftId)..' +'..j..' ('..s.craftLevel(a,r.craftId)..'/100)',448,19);h=h+30 end
end
local function cI(fE,ay,aY,eU)b.text(16,h,fE,130,20)b.box(150,h+4,180,16)local x=E(y(176*ay/100),0,176)if x>0 then b.ink(152,h+6,x,12)end
local j=y(ay-(aY or ay))b.bold(340,h,y(ay)..(j~=0 and('  '..(j>0 and'+'or'')..j)or'')..(eU and'  !'or''),126,19)
h=h+32
end
h=h+4
cI(c(false,'Health'),a.health,r.startHealth,a.health<35)cI(c(false,'Energy'),a.energy,r.startEnergy,a.energy<25)cI(c(false,'Food'),a.satiety,r.startSatiety,a.satiety<35)cI(c(false,'Stress'),a.stress or 0,r.startStress,(a.stress or 0)>=60)
if r.diary and h<420 then h=b.wrap(c(false,'From the diary: ')..r.diary,h+6,444,23,4)end
local b8=l.diagnose(a,r)if b8.btn and b8.act and a.alive then
h=b.wrap(b8.body,h+8,444,23,4)+8
b.btn(8,_(h,560),464,60,b8.btn,b8.act)elseif b.Facts and h<510 then b.line(14,h+14,466,h+14);b.wrap(b.Owner.news()or b.Alive.news()or c(false,'Did you know? ')..b.Facts.line(),h+24,444,24,4)end
if l.remainingDays>0 and a.alive then
b.btn(8,640,464,58,c(false,'Carry on, days left: ')..l.remainingDays,function()l.advanceTurn(l.remainingDays)end)end
b.bottom(function()b.UI.resume()end,c(false,'Close'))
end
function l.pack()return table.concat({l.tempo,l.foodPlan,l.remainingDays},':')end
function l.reset()l.tempo,l.foodPlan,l.remainingDays,l.acc,l.lastReport='normal',4,0,nil,nil;b.weekTempo='normal'end
function l.unpack(ab)
l.reset()if not ab or ab==''then return end
local dr,ft,f3=ab:match('^([^:]+):(%d+):(%d+)$')if dr then l.tempo=dr;l.foodPlan=tonumber(ft)or 4;l.remainingDays=tonumber(f3)or 0;b.weekTempo=dr end
end
b.Week=l
p.reg('time_week',{advanceTurn=l.advanceTurn,
stepOneDay=l.stepOneDay,pack=l.pack,unpack=l.unpack,deal_cards=function(bv)bv[#bv+1]={c(false,'Week plan: pace and food'),b.go('week_plan')}if l.lastReport then bv[#bv+1]={c(false,'Last result'),b.go('week_report')}end
end,screens={shift_event=fg,week_plan=fi,week_report=fj,},})
end
