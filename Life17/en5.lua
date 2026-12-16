local p=L17
do
local a=p.V
local H,z,o,A,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,bc=a.L,a.roll
local l,Q,al,K=a.World,a.Civic,a.Know,a.Hero
local h={fame={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function h.getFame(e)return(e and h.fame[e])or 0 end
function h.addFame(e,Z)if not e then return 0 end
if(Z or 1)>1 and a.Odds and a.Odds.has('name')then Z=A(Z*1.5)end
h.fame[e]=E((h.fame[e]or 0)+(Z or 1),-100,100)return h.fame[e]end
function h.ensureCityGov(e)local j=l.Cities()[e]if not j then return 10,150,55 end
if not h.cityTax[e]then h.cityTax[e]=10 end
if not h.treasury[e]then h.treasury[e]=360+j.class*240 end
if not h.approval[e]then h.approval[e]=E(j.support or 56,35,75)end
return h.cityTax[e],h.treasury[e],h.approval[e]end
function h.changeApproval(e,Z)h.ensureCityGov(e)h.approval[e]=E((h.approval[e]or 55)+Z,0,100)
return h.approval[e]end
function h.potential(e)local j=l.Cities()[e]return E(A((j.pop or 2000)/110)+(j.now or 0)*48,120,1260)end
function h.cityBudgetNumbers(e)local j=l.Cities()[e]if not j or j.ghost then return 0,0,0 end
local ae=h.ensureCityGov(e)local bk=h.potential(e)local cT=ae>14 and o(0.55,1.0-(ae-14)*0.06)or(ae<8 and 1.10 or 1.0)local aD=A(bk*(ae/10.0)*cT)local m=j.d or{care=5,clean=5,safe=5}
local at=A(bk*0.74+(m.care+m.clean+m.safe)*(bk*0.012))if a.Mayor then at=a.Mayor.spending(e)end
local bQ=a.Town and a.Town.revenue(e)or 0
if bQ>0 then aD=aD+bQ else at=at-bQ end
return aD,at,(aD-at)
end
function h.mayorSalary()if h.mayorCid<=0 then return 0 end
local j=l.Cities()[h.mayorCid]if not j or j.ghost then return 0 end
return o(40,A((Q.meanWeeklyWage(j)or 25)*2.0))end
function h.pollSupport(e)local d=a.person;local j=l.Cities()[e]
if not d or not j then return 0,50 end
local a0=h.getFame(e)local ds=((d.edu or 1)-1)*5
local c3=(d.stats and d.stats[5]or 5)*2
local dD=H(K.craftLevel(d,16)*0.28)local d8=(a.Past and a.Past.hero(d)or 0)-((d.traits and d.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or h.campPts or 0)
local bB=0
for w,k in ipairs(al.contacts)do if k.cid==e and(k.trust or 0)>=50 then bB=bB+1 end end
local cq=E(A(a0*0.4+ds+c3+dD+z(5,bB)*3+d8),5,96)local cr=E(j.support or 52,42,74)
return A(cq*100/o(1,cq+cr)),cr
end
function h.giveSpeech(e)local d=a.person
if(a.elapsed or 0)==h.lastSpeechDay then
return false,c(false,'Already spoke today — try tomorrow!')
end
if d.energy<10 then return false,c(false,'Need 10 energy to speak')end
return p.tx(function()if not a.Week.spend(120)then return false,a.err end
h.lastSpeechDay=a.elapsed or 0
d.energy=o(0,d.energy-10)local aM=4+H((d.stats and d.stats[5]or 5)*0.6)
K.gainCraft(d,16,2)local bO=h.addFame(e,aM)h.lastActionMsg=c(false,'Spoke at square! Fame: ')..bO..'/100.'a.log(c(false,'Politics'),h.lastActionMsg)return true
end)end
function h.runCampaignAds(e)
local d=a.person;local j=l.Cities()[e]local F=18+(j and j.class or 1)*8
if d.cash<F then return false,c(false,'Campaign costs ')..a.dollars(F)end
if(a.elapsed or 0)-h.lastAdsDay<3 then return false,c(false,'Leaflets are still up — next batch in a couple of days.')end
return p.tx(function()h.lastAdsDay=a.elapsed or 0
d.cash=d.cash-F
local bO=h.addFame(e,12)K.gainCraft(d,16,3)h.lastActionMsg=c(false,'Published campaign ads! Fame: ')..bO..'/100.'
a.log(c(false,'Politics'),h.lastActionMsg)return true
end)end
function h.runForMayor(e,bf)local d=a.person;local j=l.Cities()[e]if not d or not j or j.ghost then return false end
if(d.edu or 1)<2 then return false,c(false,'Need school certificate (2/4)')end
if not bf and h.getFame(e)<25 then return false,c(false,'Need 25/100 town fame')end
if h.mayorCid>0 then return false,c(false,'You are already a mayor.')end
if not bf and(a.elapsed or 0)-h.lastRunDay<182 then
return false,c(false,'Next election in ')..(182-(a.elapsed or 0)+h.lastRunDay)..c(false,' days')end
if not bf and d.cash<25 then return false,c(false,'Registration fee $25')end
return p.tx(function()if not bf then d.cash=d.cash-25 end
h.lastRunDay=a.elapsed or 0
local en=h.pollSupport(e)local eu=bc(e*43,(a.elapsed or 0)+811,11)-6
local a1=E(en+eu,8,94)if a1>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
h.ensureCityGov(e)
h.mayorCid=e
h.termWeeksLeft=52
h.approval[e]=E(a1+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
d.jobTitle=c(false,'Mayor of ')..l.title(j)h.lastActionMsg=c(false,'ELECTED MAYOR ('..a1..'%)!')
a.log(c(false,'Election'),h.lastActionMsg)return true
else
h.addFame(e,5)h.lastActionMsg=c(false,'Got '..a1..'% (need 51%).')a.log(c(false,'Election'),h.lastActionMsg)
return false,h.lastActionMsg
end
end)end
function h.adjustTax(e,Z)if h.mayorCid~=e then return false end
h.ensureCityGov(e)if h.lastDecree.tax==(a.elapsed or 0)then return false,c(false,'Taxes change at most once a day.')end
local cy=h.cityTax[e]local bN=E(cy+Z,4,20)if bN==cy then return false end
return p.tx(function()h.cityTax[e]=bN
h.lastDecree.tax=a.elapsed or 0
local cV=Z>0 and(-Z*2)or(-Z)h.changeApproval(e,cV)
h.lastActionMsg=c(false,'Local tax set to '..bN..'% (approval '..h.approval[e]..'%).')a.log(c(false,'Mayor'),h.lastActionMsg)return true
end)end
function h.mayorDecree(e,U)local j=l.Cities()[e]if h.mayorCid~=e or not j then return false end
local w,O=h.ensureCityGov(e)local F=U=='care'and 220 or U=='edu'and 250 or 190
if O<F then
return false,c(false,
'City treasury lacks funds (need $'..F..', have $'..O..')!')end
if(a.elapsed or 0)-(h.lastDecree[U]or-99)<14 then
return false,c(false,'Work is under way. Next order in two weeks.')
end
return p.tx(function()h.treasury[e]=O-F
h.lastDecree[U]=a.elapsed or 0
local s=h.acts[e]or{};h.acts[e]=s
local db=s[U]and s[U][1]or 0
s[U]={z(4,db+2),26}Q.refresh()local m,bT=j.d,U=='care'and 5 or U=='clean'and 4 or U=='safe'and-2 or 6
h.changeApproval(e,bT)local eB=U=='care'and c(false,'Hospitals: care ')..m.care..'/10'or U=='clean'and c(false,'Water and streets: ')..m.clean..'/10'or U=='safe'and c(false,'Patrols: safety ')..m.safe..'/10'
or c(false,'Schools and university funded')h.lastActionMsg=eB..' · -$'..F..c(false,' treasury · approval ')..(bT>0 and'+'or'')..bT..'%'a.log(c(false,'Mayor'),h.lastActionMsg)
return true
end)end
local function c4(j,m)local e=j.id or 0
if e==0 then for y,k in ipairs(l.Cities())do if k==j then e=y;break end end end
local s=h.acts[e]if not s then return end
for w,B in ipairs({'care','clean','safe'})do
if s[B]then m[B]=E((m[B]or 5)+s[B][1],0,10)end
end
if s.care and j.services[3]then j.services[3].open=o(1,j.services[3].open)end
if s.safe and j.services[4]then j.services[4].open=o(1,j.services[4].open)end
if s.edu then for N=1,2 do if j.services[N]then j.services[N].open=o(1,j.services[N].open)end end end
end
local function cE(d,q,V,ev)h.mayorCid=0;d.jobTitle=nil
h.lastActionMsg=V
a.log(ev,V)if q then q.stopReason=V end
end
local function eq(d,q)local aK=false
for e,s in pairs(h.acts)do
for B,P in pairs(s)do
P[2]=P[2]-1
if P[2]<=0 then s[B]=nil;aK=true end
end
if not next(s)then h.acts[e]=nil end
end
local e=h.mayorCid
local j=e>0 and l.Cities()[e]if e>0 and(not j or j.ghost)then h.mayorCid=0;e=0 end
if e<=0 then if aK then Q.refresh()end;return end
local ae,O,J=h.ensureCityGov(e)local w,w,a9=h.cityBudgetNumbers(e)O=O+a9
if ae>=16 then J=J-5
elseif ae>=13 then J=J-2
elseif ae<=6 then J=J+2 end
if a.Mayor then
h.approval[e]=J
J=J+a.Mayor.week(d,e,q)if h.mayorCid~=e then return end
end
if O<0 then
J=J-6
local s=h.acts[e]or{};h.acts[e]=s
s.clean={o(-4,(s.clean and s.clean[1]or 0)-1),12};aK=true
h.lastActionMsg=c(false,'Empty treasury ($'..O..'): services go unpaid, cleanliness and approval drop.')
a.log(c(false,'Mayor'),h.lastActionMsg)else
local Y=a.rollHero(100)if Y<=8 then
local s=h.acts[e]or{};h.acts[e]=s
s.clean={o(-4,(s.clean and s.clean[1]or 0)-2),8};aK=true;J=J-4
h.lastActionMsg=c(false,'A sewer main burst: muddy streets, approval -4%.')
a.log(c(false,'Mayor'),h.lastActionMsg)elseif Y>=92 then
O=O+130;J=J+3
h.lastActionMsg=c(false,'The fair brought $130 to the treasury, approval +3%.')end
end
if aK then Q.refresh()end
h.treasury[e],h.approval[e]=O,E(A(J),0,100)if h.approval[e]<22 or O<-300 then
h.treasury[e]=o(0,O)cE(d,q,c(false,'The council voted no confidence: you are no longer mayor.'),c(false,'Impeached'))
return
end
local cF=h.mayorSalary()d.cash=d.cash+cF
if q then q.earned=(q.earned or 0)+cF end
d.weeksExp=(d.weeksExp or 0)+1
h.termWeeksLeft=o(0,h.termWeeksLeft-1)if h.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(d,e)
elseif h.termWeeksLeft==0 then
h.lastRunDay=-999
cE(d,q,c(false,'Your term as mayor is over. You may run again.'),c(false,'Mayor'))end
end
local function ch()
local e=l.S(a.hero);local j=l.city(a.hero);local d=a.person
if not e or not j or j.ghost then a.screen=e and'place'or'map';return end
local bH=(h.mayorCid==e)local ct=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16)
if bH and p.screens.mayor_office then a.screen='mayor_office';return end
local a0=h.getFame(e)local cD=h.pollSupport(e)a.header(bH and c(false,'Mayor office')or c(false,'Town Hall'),l.title(j))local i=72
if bH or ct then
local ae,O,J=h.ensureCityGov(e)local aD,at,a9=h.cityBudgetNumbers(e)a.card(8,i,464,134)a.bold(16,i+8,c(false,'Treasury ')..a.dollars(O)..c(false,' · weekly ')..(a9>=0 and'+'or'')..a.dollars(a9),444,20)
a.text(16,i+38,c(false,'taxes ')..a.dollars(aD)..c(false,' · spending ')..a.dollars(at)..c(false,' · tax rate ')..ae..'%',444,17)a.bar(i+64,c(false,'Approval'),J,100)a.text(16,i+104,c(false,'Care ')..j.d.care..c(false,' · Clean ')..j.d.clean..c(false,' · Safety ')..j.d.safe,444,17)
i=i+142
if h.lastActionMsg then i=a.wrap(h.lastActionMsg,i+2,444,22,3)+6 end
else
a.card(8,i,464,62)a.bold(16,i+8,c(false,'Mayor: ')..Q.mayor(j),444,20)a.text(16,i+36,c(false,'Only staff and the mayor see the budget.'),444,16)
i=i+70
if h.lastActionMsg then i=a.wrap(h.lastActionMsg,i+2,444,22,3)+6 end
end
a.bar(i+4,a0<0 and c(false,'A bad name')or c(false,'Your fame'),math.abs(a0),100)a.bar(i+40,c(false,'Votes for you'),cD,100)
i=i+84
a.btn(8,i,464,58,c(false,'Speak in the square · 2 h, 10 energy'),function()local G,I=h.giveSpeech(e);a.err=not G and I or nil
end)a.btn(8,i+66,464,58,c(false,'Leaflets and press · $')..(18+j.class*8)..c(false,' · +12 fame'),function()
local G,I=h.runCampaignAds(e);a.err=not G and I or nil
end)local aI=a.Mayor and a.Mayor.camp
if aI and aI.cid==e then
a.bold(16,i+136,c(false,'You are a candidate. Days to the vote: ')..o(0,aI.day-(a.elapsed or 0)),448,20)
a.text(16,i+164,c(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,i+132,464,58,c(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(e)),function()
a.confirm(c(false,'Run for mayor?'),c(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..cD..c(false,'%, you need 51%. If you win, you leave your job.'),function()
local G,I=a.Mayor.nominate(e);a.err=not G and I or nil
end,c(false,'Run'))end)end
if not ct then
a.btn(8,i+198,464,52,c(false,'Town Hall vacancies'),function()a.open('jobs',3)end)end
if not(aI and aI.cid==e)then
local av=i+256
a.bold(16,av,c(false,'What a candidate needs'),448,18);av=av+25
for w,k in ipairs(a.Mayor.checks(e))do if av<664 then a.text(16,av,(k[2]and'+ 'or'- ')..k[1],448,17);av=av+22 end end
end
a.bottom(a.go('place'))end
function h.pack()
local bA,b3,b2,bi={},{},{},{}for e,P in pairs(h.fame)do if P~=0 then bA[#bA+1]=e..':'..P end end
for e,P in pairs(h.cityTax)do b3[#b3+1]=e..':'..P end
for e,P in pairs(h.treasury)do b2[#b2+1]=e..':'..P end
for e,P in pairs(h.approval)do bi[#bi+1]=e..':'..P end
return table.concat({h.mayorCid,h.termWeeksLeft,table.concat(bA,','),table.concat(b3,','),table.concat(b2,','),table.concat(bi,',')},'|')end
function h.unpack(ab)h.fame,h.cityTax,h.treasury,h.approval={},{},{},{}
h.mayorCid,h.termWeeksLeft,h.lastActionMsg=0,0,nil
h.acts,h.lastDecree={},{}h.lastSpeechDay,h.lastAdsDay,h.lastRunDay=-9,-9,-999
if not ab or ab==''then return end
local d={}for t in(ab..'|'):gmatch('([^|]*)|')do d[#d+1]=t end
h.mayorCid=tonumber(d[1])or 0
h.termWeeksLeft=tonumber(d[2])or 0
local function a3(es,dr)for aU in(es or''):gmatch('[^,]+')do
local B,P=aU:match('^(%d+):([%-%d]+)$')if B then dr[tonumber(B)]=tonumber(P)end
end
end
a3(d[3],h.fame);a3(d[4],h.cityTax)
a3(d[5],h.treasury);a3(d[6],h.approval)end
a.Politics=h
p.reg('politics',{getFame=h.getFame,addFame=h.addFame,changeApproval=h.changeApproval,mayorSalary=h.mayorSalary,runForMayor=h.runForMayor,
week_end=eq,city_mod=c4,extra=function()return{sp=h.lastSpeechDay,ad=h.lastAdsDay,run=h.lastRunDay,acts=h.acts,dec=h.lastDecree}end,setExtra=function(t)h.lastSpeechDay,h.lastAdsDay,h.lastRunDay=t.sp or-9,t.ad or-9,t.run or-999
h.acts,h.lastDecree=t.acts or{},t.dec or{}if next(h.acts)and#l.Cities()>0 then Q.refresh()end
end,pack=h.pack,unpack=h.unpack,deal_cards=function(X)if h.mayorCid>0 then
local e=h.mayorCid
local j=l.Cities()[e]
local w,O,J=h.ensureCityGov(e)X[#X+1]={c(false,'Mayor ')..(j and l.title(j)or'?')..': '..c(false,'treas ')..a.dollars(O)..' · '..J..'%',a.go('politics')}end
end,screens={mayor=ch,politics=ch},
})
end
do
local a=p.V
local H,z,o,A,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,a_,be,bc=a.L,a.esc,a.unesc,a.roll
local l,Q,al,K,b5=a.World,a.Civic,a.Know,a.Hero,a.Store
local function ak(t)return H(t*100+0.5)/100 end
local g={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function g.countryLaw(aX)aX=aX or 1
local bX=(a.seed or 1)+aX*97
local c_=(bX%3)
local de=(bX%4==0)local c9=E(4+(bX%6)+(a.year>=1970 and 1 or 0),2,10)return{country=aX,betRule=c_,debtArrest=de,courtIndep=c9,}end
function g.localClinicState(e)local j=l.Cities()[e]if not j or j.ghost then return'none',c(false,'No clinic in settlement')end
local dM=al.visited[e]or al.get(e,'clinic')if not dM and l.S(a.hero)~=e and not a.debug then
return'unknown',c(false,'Not checked yet (ask locals or call)')end
local cI=j.services and j.services[3]
if not cI then return'none',c(false,'No hospital here')end
if cI.open<=0 then return'closed',c(false,'Local hospital is closed')end
local ei=(j.d.care<=2)and(bc(e*13,(a.elapsed or 0)+77,100)<=45)if ei then return'full',c(false,'Hospital open, but no beds today')end
return'open',c(false,'Admissions open (doctor on duty)')end
function g.findNearestClinics()local v={}local bE,bF=l.xy(a.hero)for e,k in ipairs(l.Cities())do
if not k.ghost and k.services and k.services[3]and k.services[3].open>0 then
local bs,bt=l.xy(k.cells[1])local di=math.abs(bE-bs)+math.abs(bF-bt)local bY=l.routeSteps(k.cells[1])local F=l.routeCost(k.cells[1])v[#v+1]={cid=e,city=k,dist=di,steps=bY,cost=F,hex=k.cells[1]}end
end
table.sort(v,function(s,x)return(s.cost or 9999)<(x.cost or 9999)end)
return v
end
function g.visitClinic(e)local d=a.person;local C,V=g.localClinicState(e)if C~='open'then return false,V end
local aA=6+(d.illness or 0)*4
if d.cash<aA then return false,c(false,'Visit costs ')..a.dollars(aA)end
if g.visitDay==a.elapsed then return false,c(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return p.tx(function()g.visitDay=a.elapsed
d.cash=d.cash-aA
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
K.heal(d,12)g.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=e,}al.record(e,'clinic',c(false,'Visit $')..aA,c(false,'clinic'),true)return true
end)end
function g.charityVisit(e)local d=a.person;local C,V=g.localClinicState(e)if C~='open'then return false,V end
if(a.elapsed or 0)-g.charityDay<7 then return false,c(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return p.tx(function()g.charityDay=a.elapsed or 0
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
K.heal(d,5)g.recovery={daysLeft=6+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=e}
return true
end)end
function g.availableCourse(e,dx)local d=a.person;local j=l.Cities()[e]if not j or j.ghost then return nil end
local ad=dx or((d and d.edu or 1)+1)if ad>4 then return nil end
if ad==2 then
if(j.services and j.services[1]and j.services[1].open>0)or(j.class or 1)>=2 and not a.Works.lacks(e,1)then
return{targetEdu=2,name=c(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif ad==3 then
if(j.class or 1)>=2 then
return{targetEdu=3,name=c(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(j.services and j.services[10]and j.services[10].open>0)then
return{targetEdu=3,name=c(false,'Correspondence college'),classes=14,fee=46}end
elseif ad==4 then
if j.services and j.services[2]and j.services[2].open>0 then
return{targetEdu=4,name=c(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(j.power or 0)>=65 and(j.class or 1)>=2 then
return{targetEdu=4,name=c(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
function g.findNearestSchools(dX)local v={}local bE,bF=l.xy(a.hero)local dc=l.S(a.hero)for e,k in ipairs(l.Cities())do
if e~=dc and not k.ghost then
local u=g.availableCourse(e,dX)if u then
local bs,bt=l.xy(k.cells[1])
local cf=math.abs(bE-bs)+math.abs(bF-bt)local bY=l.routeSteps(k.cells[1])local F=l.routeCost(k.cells[1])local co=(k.services and k.services[2]and k.services[2].open>0)and true or false
local eC=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(k))or 8
local ci=Q and Q.econState and Q.econState(k)v[#v+1]={cid=e,city=k,hex=k.cells[1],distKm=o(5,cf*5),steps=bY,sortKey=(F or(cf*12))-(co and 8 or 0),crs=u,hasUni=co,wkRent=eC,econTag=ci and ci.tag or'',}end
end
end
table.sort(v,function(s,x)return s.sortKey<x.sortKey end)return v
end
function g.enroll(u,aT)local d=a.person
if not u or g.course then return false end
if aT then
if not(a.Jobs and a.Jobs.current)then return false,c(false,'Employer required')end
elseif d.cash<u.fee then
return false,c(false,'Tuition needed: ')..a.dollars(u.fee)end
return p.tx(function()if not aT then d.cash=d.cash-u.fee end
local dK=o(0,(d.stats and d.stats[4]or 5)-5)local d2=o(4,u.classes-dK)
g.course={targetEdu=u.targetEdu,cid=l.S(a.hero)or 1,name=u.name,classesNeed=d2,classesDone=0,missed=0,sponsored=aT and true or false,bondWeeks=aT and 8 or 0,fee=u.fee,}if aT then g.bond={weeks=8,fee=u.fee}end
return true
end)end
function g.onJobQuit()local x,d=g.bond,a.person
if not x or not d then return end
local ay=o(1,A(x.fee*x.weeks/8))local ba=z(d.cash,ay)d.cash=d.cash-ba;d.rentDebt=d.rentDebt or 0
g.bond=nil
if g.course then g.course.sponsored=false end
a.log(c(false,'Study'),c(false,'Tuition bond broken: paid back $'..ba..'.'))end
local function cm(u,q)local d=a.person
d.edu=o(d.edu or 1,u.targetEdu)if d.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if u.targetEdu>=4 then a.Odds.grow(6,100)end
end
g.course=nil
local V=c(false,'Graduated: ')..u.name..c(false,'. Intellect ')..d.stats[4]..'/10.'a.log(c(false,'Diploma'),V)if q then q.stopReason=V else a.err=V end
end
function g.accrueLoanDays(n,aY)if not n or n.principal<=0 or aY<=0 then return 0 end
local b6=ak(n.principal*n.rate*aY/365.0)n.accruedInt=ak((n.accruedInt or 0)+b6)return b6
end
function g.payLoan(n,aq)local d=a.person
if n then aq=z(aq,ak((n.principal or 0)+(n.accruedInt or 0)))end
if not n or not d or aq<=0 or d.cash<math.ceil(aq)then return false end
return p.tx(function()local c1=math.ceil(aq)d.cash=d.cash-c1
local cB=z(n.accruedInt or 0,aq)
n.accruedInt=ak((n.accruedInt or 0)-cB)local ea=ak(aq-cB)n.principal=o(0,ak(n.principal-ea))n.stage=0
n.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function g.creditLimit()local aN=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
aN=aN+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for w,b in ipairs(a.Biz and a.Biz.firms or{})do if not b.illegal then aN=aN+o(0,b.lastProfit or 0)end end
local ah=H(aN*8/10)*10
if a.person.traits and a.person.traits.record then ah=H(ah/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then ah=o(1000,ah)end
return ah
end
function g.garnish(d9)local b_=0
for w,n in ipairs(g.loans)do
if n.principal>0 and(n.stage or 0)>=3 then
local t=z(H(d9/4),math.ceil(n.principal+n.accruedInt))
if t>0 then
local y=z(n.accruedInt,t)n.accruedInt=ak(n.accruedInt-y)n.principal=o(0,ak(n.principal-(t-y)))b_=b_+t
end
break
end
end
return b_
end
function g.takeLoan(bS,ek,eA,aa,dF)local d=a.person;local e=l.S(a.hero);local j=l.city(a.hero)
if not d or not e or not j or j.ghost then return false,c(false,'Need a town bank')end
local cn=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local dE=a.Items and next(a.Items.ownedHome)~=nil
for B=#g.loans,1,-1 do if g.loans[B].principal<=0 then table.remove(g.loans,B)end end
for w,M in ipairs(g.loans)do
if M.kind==(aa or'general')then return false,c(false,'You already have such a loan. Pay it off first.')end
end
if aa=='student'then
if not dF and not cn then
return false,c(false,'Student loan requires guarantor (trust 60+) or income')end
elseif not cn and not dE then
return false,c(false,'Bank requires verified income or owned property')
end
if aa~='student'and aa~='family'and bS>g.creditLimit()then
return false,c(false,'The bank offers at most ')..a.dollars(g.creditLimit())end
return p.tx(function()local ac=1
for w,M in ipairs(g.loans)do ac=o(ac,M.id+1)end
local n={id=ac,country=j.country,principal=ak(bS),rate=ek,accruedInt=0.0,weeklyPay=eA,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=aa or'general',}g.loans[#g.loans+1]=n
d.cash=d.cash+H(bS)return true,n
end)
end
function g.arrestChance(bp,cY)local bW=bp and bp.d and bp.d.safe or 5
local N=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return E((cY or 18)+bW*6-N,5,95)end
function g.mercy(r)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{H(a.Odds.fame(r.cid)/5),{false,'your name'}},{r.hasLawyer and 22 or 0,{false,'the lawyer'}},{a.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*z(4,a.Prison and a.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function g.openCase(e,aW,cl,ao,aY)if a.Prison then ao=z(120,A(ao*(1+0.25*z(4,a.Prison.terms))))end
local aR=a.person;if aR and(aR.probation or 0)>(a.elapsed or 0)then ao=z(120,ao+10);aR.probation=nil end
if a.Mayor then a.Mayor.onCase(aW,ao)end
local j=l.Cities()[e]local ce=j and j.country or 1
local r=g.legalCase
if r and r.country==ce then
if not r.charge:find(aW,1,true)then r.charge=r.charge..', '..a.lower(aW)end
r.fine=r.fine+cl
r.prisonDays=z(120,o(r.prisonDays,ao)+H(z(r.prisonDays,ao)/2))return r
end
g.legalCase={country=ce,cid=e,charge=aW,dueDay=(a.elapsed or 0)+(aY or 3),fine=cl,prisonDays=ao,hasLawyer=false}return g.legalCase
end
function g.commitTheft()local e=l.S(a.hero);local j=l.city(a.hero);local d=a.person
if not e or not j or j.ghost or not d then return false end
if d.energy<20 then return false,c(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return p.tx(function()d.energy=d.energy-10
local aM=12+j.class*8
local bo=g.arrestChance(j,20)local ap=a.rollHero(100)if ap<=bo then
g.openCase(e,c(false,'Theft'),aM*2,14,3)for w,k in ipairs(al.contacts)do if k.cid==e then k.trust=o(0,k.trust-18)end end
return false,c(false,'Detained! Court hearing scheduled in 3 days.')else
d.cash=d.cash+aM
d.stress=E((d.stress or 0)+8,0,100)return true,c(false,'Stolen $')..aM
end
end)end
local b4={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function g.epitaph()local d=a.person
local k=b4[d.deathCause or'exhaustion']or b4.exhaustion
local bD=c(k[1],k[2])if a.ru and d.sex==2 then bD=bD:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла ')end
return bD..', '..l.shortPlace(a.hero)..', '..K.age(d)..c(false,' y')
end
function g.lifeSummary()local d=a.person
local v={}local bC,aw=0,nil
bC=a.Items and#a.Items.allProps()or 0
for w,k in ipairs(al.contacts)do if not aw or(k.trust or 0)>aw.trust then aw=k end end
v[#v+1]=c(false,'Lived in the game: ')..H((a.elapsed or 0)/365)..c(false,' y ')..((a.elapsed or 0)%365)..c(false,' d. Weeks worked: ')..(d.weeksExp or 0)..c(false,'.')
v[#v+1]=c(false,'Left behind: ')..a.dollars(d.cash)..(bC>0 and(c(false,', houses: ')..bC)or'')..((a.Biz and#a.Biz.firms>0)and(c(false,', firms: ')..#a.Biz.firms)or'')..'.'local cK,a4=0,0
for B,P in pairs(d.crafts or{})do if P>a4 then cK,a4=B,P end end
if a4>0 then v[#v+1]=c(false,'Best craft: ')..K.craftName(cK)..' '..a4..'/100.'end
if aw and aw.trust>=30 then v[#v+1]=c(false,'Remembered by: ')..aw.name..'.'end
if a.Past then
local aG={}for y=2,#a.Past.life do local bw=a.Past.life[y];if bw[4]then aG[#aG+1]=bw[2]..': '..bw[3]end end
for y=o(1,#aG-2),#aG do v[#v+1]=aG[y]end
end
if a.Story and a.Story.epitaphLine then local N=a.Story.epitaphLine();if N then v[#v+1]=N end end
return v
end
function g.checkDeathBio()local d=a.person
if d and not d.alive and not g.bioSaved then
g.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;d.job=nil end
local eI=K.birthYear(d)..'–'..a.year
local cj=g.epitaph()local dB=table.concat(K.bioLines(d),'\n')..'\n'..table.concat(g.lifeSummary(),'\n')..'\n'..cj
if b5 then b5.saveCompletedBio(d.name,eI,cj,dB)end
a.dirty=true
a.screen='bio_end'end
end
local function d7(d,q)if g.recovery then
g.recovery.daysLeft=g.recovery.daysLeft-1
K.heal(d,3)if g.recovery.daysLeft<=0 then
d.illness=0
g.recovery=nil
end
end
local u=g.course
local cN=a.weekday()if u and cN>=2 and cN<=4 and g.prisonDays<=0 then
if(a.hour or 16)<18 and d.energy>=14 and l.S(a.hero)==u.cid then
d.energy=o(0,d.energy-10)u.classesDone=u.classesDone+1
if u.classesDone>=u.classesNeed then cm(u,q)end
else
u.missed=(u.missed or 0)+1
end
end
local br=l.C(a.hero)for w,n in ipairs(g.loans)do
if n.principal>0 then
g.accrueLoanDays(n,1)if(a.elapsed or 0)>=n.nextDueDay then
n.nextDueDay=(a.elapsed or 0)+7
if d.cash>=n.weeklyPay then
g.payLoan(n,z(n.principal+n.accruedInt,n.weeklyPay))
else
local aC=br==n.country
n.stage=(n.stage or 0)+1
if n.stage==1 and q then
q.stopReason=c(false,'Loan payment overdue: $')..n.weeklyPay..'.'elseif n.stage==3 and q then
q.stopReason=c(false,'The bank will take a quarter of your wages.')
elseif n.stage==4 and q then
q.stopReason=c(false,'Court debt judgment issued')elseif n.stage>=5 and aC and n.kind~='family'and g.countryLaw(n.country).debtArrest and g.prisonDays==0 then
g.prisonDays=7;n.stage=2
if a.Prison then a.Prison.enter(7)end
if q then q.stopReason=c(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
local r=g.legalCase
if r and not r.absent and br~=r.country and(a.elapsed or 0)>=r.dueDay+30 then
r.absent=true;r.prisonDays=z(120,r.prisonDays+7);r.fine=H(r.fine*1.5)if q then q.stopReason=c(false,'Tried in absence: a harsher sentence waits if you return.')end
end
if r and(a.elapsed or 0)>=r.dueDay and br==r.country and g.prisonDays<=0 then
local aB=g.countryLaw(r.country)if a.Odds.hit((g.mercy(r)))then
g.legalCase=nil;a.Odds.xp(6)a.log(c(false,'Court'),c(false,'Acquitted: ')..r.charge..'.')if q then q.stopReason=c(false,'The court acquitted you. The judge asked you to keep out of his sight.')end
elseif not(d.probation)and(a.Prison and a.Prison.terms or 0)==0 and r.prisonDays<=30 and not(d.traits and d.traits.record)and d.cash<r.fine then
g.legalCase=nil;d.probation=(a.elapsed or 0)+180
a.log(c(false,'Court'),c(false,'A suspended sentence for half a year: ')..r.charge..'.')
if q then q.stopReason=c(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.')end
elseif r.hasLawyer and bc(r.cid,a.elapsed or 1,10)<=aB.courtIndep then
local ba=z(d.cash,H(r.fine*0.5))d.cash=d.cash-ba
g.legalCase=nil
if q then q.stopReason=c(false,'Lawyer secured a fine instead of prison!')end
elseif d.cash>=r.fine and r.prisonDays<=14 then
d.cash=d.cash-r.fine
g.legalCase=nil
if q then q.stopReason=c(false,'Court collected fine of $'..r.fine)end
else
g.prisonDays=r.prisonDays;g.servedDays=0
d.traits=d.traits or{};d.traits.record=true
g.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
if a.Prison then a.Prison.enter(g.prisonDays)end
if q then q.stopReason=c(false,'Court sentence: '..g.prisonDays..' days in prison')end
end
end
if g.prisonDays>0 then
g.prisonDays=g.prisonDays-1
g.servedDays=(g.servedDays or 0)+1
d.stress=E((d.stress or 0)+2,0,100)if g.prisonDays==0 then
a.log(c(false,'Court'),c(false,'Sentence served, you are free.'))
if q then q.stopReason=c(false,'Sentence served, you are free.')end
end
end
g.checkDeathBio()end
local function dp()local d=a.person;local e=l.S(a.hero)a.header(c(false,'Getting treated'),c(false,'Health ')..d.health..'/100 · '..K.illName(d.illness)..(g.recovery and(c(false,' · recovering, ')..g.recovery.daysLeft..c(false,' d'))or''))
local i=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,i,464,56,c(false,'Take your medicine (have ')..d.meds..')',function()p.tx(function()d.meds=d.meds-1;d.illness=o(0,d.illness-1);K.heal(d,6)end)end)i=i+64
end
if e then
local C,V=g.localClinicState(e)a.bold(16,i+4,l.title(l.Cities()[e])..': '..V,448,18)i=i+34
if C=='open'then
local aA=6+(d.illness or 0)*4
a.btn(8,i,228,60,c(false,'See a doctor · 2 h · $')..aA,function()local G,I=g.visitClinic(e);a.err=G and c(false,'The doctor examined you and prescribed treatment.')or I
end)a.btn(244,i,228,60,c(false,'Free queue · 5 h'),function()local G,I=g.charityVisit(e);a.err=G and c(false,'You were seen for free. Recovery will be slower.')or I
end)i=i+70
end
end
a.line(14,i,466,i)a.bold(16,i+8,c(false,'Other hospitals nearby'),448,18)i=i+36
local aP=g.findNearestClinics()local an=0
for w,S in ipairs(aP)do
if S.cid~=e and an<4 and i+76<=684 then
an=an+1
local dt=S.cost and K.stepEnergy(d,S.cost)or 999
local bu=(d.illness or 0)>=2 or d.health<=35 or dt>d.energy
a.card(8,i,464,72)a.bold(16,i+8,l.title(S.city),310,19)a.text(16,i+38,(S.steps and(c(false,'on foot, steps: ')..S.steps)or c(false,'by transport only'))..(bu and c(false,' · walking is risky')or''),316,17)
a.btn(334,i+10,130,52,bu and c(false,'Tickets')or c(false,'Route'),function()a.sel=S.hex
if bu and e then a.open('transit',1)else a.screen='trip'end
end)i=i+80
end
end
if an==0 then a.text(16,i,c(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(e and'place'or'hero'))end
local function ec(ap)return string.format('%.1f%%',ap*100)end
local function dq()local d=a.person;local e=l.S(a.hero);local j=l.city(a.hero)if e and j and j.ghost then e=nil end
a.header(c(false,'Study, bank and law'))
a.tabs({c(false,'Study'),c(false,'Bank'),c(false,'Law')})if a.filter==1 then
local d0=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,c(false,'Education: ')..d0[d.edu or 1]..' ('..(d.edu or 1)..c(false,' of 4) · intellect ')..(d.stats and d.stats[4]or 5),448,18)
local i=240
if g.course then
local k=g.course
local aH=l.Cities()[k.cid]local cG=(e==k.cid)a.bold(16,i,k.name..(aH and(' · '..l.title(aH))or''),448,19)a.bar(i+30,c(false,'Lessons'),k.classesDone,k.classesNeed)i=a.wrap(cG and c(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..k.missed..'.'
or c(false,'You left the study town: classes are missed. Missed: ')..k.missed..'.',i+72,444,24)+8
if cG then
a.btn(8,i,464,58,c(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if g.lastSelfStudyDay==a.elapsed then a.err=c(false,'You have already studied today.');return end
if d.energy<24 then a.err=c(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
g.lastSelfStudyDay=a.elapsed or 0
d.energy=o(0,d.energy-16)k.classesDone=k.classesDone+1
if k.classesDone>=k.classesNeed then cm(k)end
end)elseif e and g.availableCourse(e,k.targetEdu)then
a.btn(8,i,464,58,c(false,'Transfer here · $12'),function()
if d.cash<12 then a.err=c(false,'You need $12.');return end
p.tx(function()d.cash=d.cash-12;k.cid=e end)end)elseif aH then
a.btn(8,i,464,58,c(false,'Way back: ')..l.title(aH),function()a.sel=aH.cells[1];a.screen='trip'end)
end
a.btn(8,i+66,464,54,c(false,'Drop out'),function()a.confirm(c(false,'Drop out?'),c(false,'Finished lessons and the fee are lost.'),function()p.tx(function()g.course=nil end)end,c(false,'Drop out'))
end)if g.bond then a.wrap(c(false,'Your employer paid: work ')..g.bond.weeks..c(false,' more weeks or return part of the fee.'),i+134,444,24)end
elseif(d.edu or 1)>=4 then
i=a.wrap(c(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),i,444,26)+10
if e and j.services and j.services[2]and j.services[2].open>0 then
a.btn(8,i,464,60,c(false,'University seminar · $35, 3 h, 16 energy'),function()if g.lastSelfStudyDay==a.elapsed then a.err=c(false,'Enough science for today.');return end
if d.cash<35 or d.energy<20 then a.err=c(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
g.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
K.gainCraft(d,13,5);K.gainCraft(d,14,3)end)end
else
local ad=(d.edu or 1)+1
local u=e and g.availableCourse(e,ad)if u then
a.bold(16,i,u.name,448,20)i=a.wrap(c(false,'Lessons: ')..u.classes..c(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),i+30,444,24)+8
a.btn(8,i,464,60,c(false,'Enroll and pay · $')..u.fee,function()local G,I=g.enroll(u,false);a.err=not G and I or nil
end)i=i+68
if a.Jobs and a.Jobs.current then
a.btn(8,i,464,60,c(false,'Let the employer pay · 8 weeks bond'),function()
local G,I=g.enroll(u,true);a.err=not G and I or nil
end)i=i+68
end
elseif e then
i=a.wrap((ad==4 and c(false,'A university')or ad==3 and c(false,'A college')or c(false,'A school'))..c(false,' is not available here.'),i,444,26)+4
end
local aC=g.findNearestSchools(u and 4 or ad)if not(u and ad==4)and#aC>0 then
a.bold(16,i+6,u and c(false,'Where the university is:')or c(false,'Nearest towns that teach it:'),448,18)
i=i+34
for y=1,z(4,#aC)do
if i+72<=772 then
local N=aC[y]a.card(8,i,464,70)a.bold(16,i+8,l.title(N.city)..' · ~'..N.distKm..c(false,' km'),320,19)a.text(16,i+38,c(false,'fee $')..N.crs.fee..c(false,' · room $')..N.wkRent..c(false,'/wk · ')..N.econTag,320,17)
a.btn(340,i+9,124,52,c(false,'Route'),function()a.sel=N.hex;a.screen='trip'end)i=i+78
end
end
elseif not u and#aC==0 then
a.wrap(c(false,'Nobody teaches it nearby. Try later: schools open and close.'),i+8,444,24)
end
end
elseif a.filter==2 then
local i=208
local b8=false
for w,n in ipairs(g.loans)do
if n.principal>0 and i<480 then
b8=true
local b0=n.principal+n.accruedInt
a.card(8,i,464,112)a.bold(16,i+6,(n.kind=='family'and c(false,'Family debt')or n.kind=='student'and c(false,'Student loan')or c(false,'Loan'))..' · '..string.format('$%.2f',b0),444,20)
local ep=({[0]=c(false,'on time'),c(false,'overdue'),c(false,'second notice'),c(false,'wage garnishment'),c(false,'court order')})[z(4,n.stage or 0)]a.text(16,i+34,ec(n.rate)..c(false,' a year · $')..n.weeklyPay..c(false,'/wk · ')..ep,444,17)
a.btn(14,i+60,224,46,c(false,'Pay $25'),function()if not g.payLoan(n,25)then a.err=c(false,'Not enough money.')end
end)a.btn(242,i+60,224,46,c(false,'Pay off'),function()if not g.payLoan(n,b0)then a.err=c(false,'You need ')..a.dollars(math.ceil(b0))end
end)i=i+120
end
end
if not b8 then a.text(16,i+4,c(false,'You have no loans.'),448,18);i=i+32 end
if e then
local ah=g.creditLimit()i=a.wrap(ah>0 and c(false,'The bank offers up to ')..a.dollars(ah)..c(false,' at 10.4% a year.')
or c(false,'Without a job, business or house only a student loan is possible.'),i+4,444,24)+8
local t=8
for w,T in ipairs({100,400,1000})do
if T<=ah then
a.btn(t,i,149,60,'$'..T,function()local cO=math.ceil(T*0.025)
a.confirm(c(false,'Take a loan of $')..T..'?',c(false,'Payment $')..cO..c(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local G,I=g.takeLoan(T,0.104,cO,'general',false);a.err=not G and I or nil
end,c(false,'Take it'))end)t=t+157
end
end
if t>8 then i=i+70 end
a.btn(8,i,464,60,c(false,'Student loan $120 · 7.5% · $8 a week'),function()
local am=false
for w,k in ipairs(al.contacts)do if(k.trust or 0)>=60 then am=true end end
local G,I=g.takeLoan(120,0.075,8,'student',am);a.err=not G and I or nil
end)else
a.text(16,i+8,c(false,'Banks are only in towns.'),448,18)end
else
local aB=g.countryLaw(l.C(a.hero))local i=210
a.bold(16,i,l.title(l.Countries()[l.C(a.hero)]or{})or'',448,20)i=a.wrap((aB.betRule==0 and c(false,'Betting is allowed. ')or aB.betRule==1 and c(false,'Betting needs a licence. ')or c(false,'Betting is banned. '))
..(aB.debtArrest and c(false,'Debtors may be jailed for a week. ')or c(false,'No jail for debts. '))..(aB.courtIndep>=7 and c(false,'Courts are independent and a lawyer often helps.')or c(false,'Courts are not independent; a lawyer helps little.')),i+30,444,24)+10
if g.legalCase then
local r=g.legalCase
a.card(8,i,464,92)a.bold(16,i+8,c(false,'Case: ')..r.charge,444,19)local cg=r.dueDay-(a.elapsed or 0)a.text(16,i+36,c(false,'fine $')..r.fine..c(false,' or up to ')..r.prisonDays..c(false,' days in jail'),444,17)
a.text(16,i+60,cg>0 and(c(false,'hearing in ')..cg..c(false,' d'))or c(false,'the court is waiting'),444,17)i=i+100
if not r.hasLawyer then
a.btn(8,i,464,60,c(false,'Hire a lawyer · $35'),function()if d.cash<35 then a.err=c(false,'You need $35.');return end
p.tx(function()d.cash=d.cash-35;r.hasLawyer=true end)end)else a.text(16,i+6,c(false,'Your lawyer is preparing.'),448,18)end
i=i+66
local dU,d_=g.mercy(r);a.text(16,i,c(false,'Acquittal: ')..dU..c(false,' of 100 · ')..a.Odds.why(d_,2),448,15);i=i+24
end
if e then
a.btn(8,i,464,60,c(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(e and'place'or'deals'))end
local function dj()local d=a.person
if not d then a.screen='start';return end
a.header(c(false,'A life has ended'))
a.bold(16,92,d.name,448,30)a.text(16,134,K.birthYear(d)..'–'..a.year,448,22)local i=a.wrap((g.epitaph()..'.'):gsub('%.%.$','.')..(d.deathNote and' '..d.deathNote or''),172,444,26)+8
a.line(14,i,466,i);i=i+10
for w,N in ipairs(g.lifeSummary())do i=a.wrap(N,i,444,26)+8 end
local cu=K.bioLines(d)local cp=a.Family and#a.Family.heirs()or 0
for y=1,#cu do if i<(cp>0 and 420 or 500)then i=a.wrap(cu[y],i,444,22,2)+6 end end
if cp>0 then a.btn(8,496,464,64,c(false,'Go on as your child'),a.go('heir'))end
a.btn(8,568,464,64,c(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,c(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,c(false,'Main screen'),function()a.inGame=false;a.screen='start'end)
end
function g.pack()local k=g.course
local da=k and table.concat({k.targetEdu,k.cid,a_(k.name),k.classesNeed,k.classesDone,k.missed,k.sponsored and 1 or 0},':')or''local bJ={}for w,M in ipairs(g.loans)do
bJ[#bJ+1]=table.concat({M.id,M.country,string.format('%.2f',M.principal),string.format('%.4f',M.rate),string.format('%.2f',M.accruedInt),M.weeklyPay,M.nextDueDay,M.stage,M.kind},':')
end
return g.prisonDays..'|'..da..'|'..table.concat(bJ,',')end
function g.unpack(ab)g.course,g.loans,g.legalCase,g.recovery,g.prisonDays,g.bioSaved=nil,{},nil,nil,0,false
g.bond,g.charityDay,g.lastSelfStudyDay,g.visitDay,g.servedDays=nil,-99,-1,nil,0
if not ab or ab==''then return end
local ed,bq,dR=ab:match('^(%d+)|([^|]*)|(.*)$')g.prisonDays=tonumber(ed)or 0
if bq and bq~=''then
local cJ,e,ai,c6,c2,dZ,eo=bq:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if cJ then
g.course={targetEdu=tonumber(cJ),cid=tonumber(e),name=be(ai),classesNeed=tonumber(c6),classesDone=tonumber(c2),missed=tonumber(dZ),sponsored=eo=='1'}
end
end
for aU in(dR or''):gmatch('[^,]+')do
local ac,c7,aR,el,cU,eD,d1,C,dL=aU:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if ac then
g.loans[#g.loans+1]={id=tonumber(ac),country=tonumber(c7),principal=tonumber(aR),rate=tonumber(el),
accruedInt=tonumber(cU),weeklyPay=tonumber(eD),nextDueDay=tonumber(d1),stage=tonumber(C),kind=dL}end
end
end
a.EduLaw=g
p.reg('edu_law',{countryLaw=g.countryLaw,arrestChance=g.arrestChance,accrueLoanDays=g.accrueLoanDays,payLoan=g.payLoan,
checkDeathBio=g.checkDeathBio,day_step=d7,week_end=function()local x=g.bond
if x and a.Jobs and a.Jobs.current then
x.weeks=x.weeks-1
if x.weeks<=0 then g.bond=nil end
end
end,extra=function()local k=g.course
return{lc=g.legalCase,rec=g.recovery,bond=g.bond,ch=g.charityDay,st=g.lastSelfStudyDay,
v=g.visitDay,sd=g.servedDays,bio=g.bioSaved,fee=k and k.fee}end,setExtra=function(t)g.legalCase,g.recovery,g.bond=t.lc,t.rec,t.bond
g.charityDay,g.lastSelfStudyDay,g.visitDay,g.servedDays=t.ch or-99,t.st or-1,t.v,t.sd or 0
g.bioSaved=t.bio or false
if g.course then g.course.fee=t.fee or 40 end
end,pack=g.pack,unpack=g.unpack,deal_cards=function(X)for w,M in ipairs(g.loans)do
if M.principal>0 then
X[#X+1]={string.format('%s: $%.2f (+$%.2f)',c(false,'Loan'),M.principal,M.accruedInt),function()a.open('edu_law',2)end}
break
end
end
if g.course then
X[#X+1]={c(false,'Course: ')..g.course.classesDone..'/'..g.course.classesNeed,function()a.open('edu_law',1)end}end
if g.legalCase then
X[#X+1]={c(false,'Court in ')..o(0,g.legalCase.dueDay-(a.elapsed or 0))..c(false,' d: ')..g.legalCase.charge,function()a.open('edu_law',3)end}
end
end,screens={clinic=dp,edu_law=dq,bio_end=dj,},})
end
do
local a=p.V
local H,z,o,A,E=p.math.fl,p.math.min,p.math.max,p.math.round,p.math.clamp
local c,a_,be=a.L,a.esc,a.unesc
local l,Q=a.World,a.Civic
local L={{1,'Рыночный ларёк','Market stall',120,1,50,3,6,25,12,5,0,false},
{2,'Магазин','Retail shop',380,2,45,4,8,45,18,8,1,false},{3,'Мастерская','Craft workshop',420,3,30,5,9,35,14,9,2,false},{4,'Фабрика','Factory',1600,4,48,6,10,80,28,18,3,false},{5,'Промышленный завод','Industrial plant',4200,6,70,7,11,160,55,35,5,false},
{6,'Подпольный тотализатор','Underground bookie',160,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',260,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',480,3,50,3,8,35,10,12,2,true},{9,'Универмаг','Department store',3200,2,45,4,8,130,40,28,6,false},
}local bh={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing',
'Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto',
'Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}local cP={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}local af={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},}local cR={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}
local cQ={'Discount (volume)','Market price','Premium (margin)'}local f={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=L,}function f.retail(b)return b.fmt<=2 or b.fmt==9 end
local function ar(b)return a.Plant and a.Plant.has(b)end
function f.branchDef(D)return bh[D or 1]or bh[1]end
function f.branchName(D)local x=f.branchDef(D);return c(x[2],x[3])end
function f.rawName(D)local x=f.branchDef(D);return c(x[4],x[5])end
function f.activeProductsLine(b)
if b.illegal then return c(false,'Shadow operations')end
if ar(b)then return a.Plant.line(b)end
local x=f.branchDef(b.prof or 1)local aP=a.ru and x[6]or x[7]local ez=E(b.level or 1,1,3)local v={}for y=1,ez do v[#v+1]=aP[y]end
return table.concat(v,' + ')
end
function f.nextWorkshopProduct(b)local x=f.branchDef(b.prof or 1)local aP=a.ru and x[6]or x[7]local d5=(b.level or 1)+1
return aP[d5]or c(false,'Line modernization')end
function f.optimalStaff(b)if ar(b)then return a.Plant.stats(b).slots end
local m=L[b.fmt]or L[1]return o(1,m[5]*(b.level or 1))end
function f.workerWeeklyWage(b)local j=l.Cities()[b.cid]return E(A((Q.meanWeeklyWage(j)or 34)*0.58),14,38)end
function f.cityProducesBranch(e,D)local k=l.Cities()[e]
if not k or k.ghost then return false,nil end
local x=f.branchDef(D)if k.now>0 and k.items then
for B=1,z(3,#k.items)do
local am=k.items[B]if x[9][am]then return true,l.goods(am)end
end
end
local S=k.cells[1]if D==1 and l.oreAt(S)then return true,c(false,'Local ore')end
if D==2 and(l.B(S)==3 or l.farmAt(S))then return true,c(false,'Local hides & cotton')end
if D==3 and l.B(S)==1 then return true,c(false,'Local timber')end
if D==4 and(l.farmAt(S)or l.B(S)==2)then return true,c(false,'Local farms')end
return false,nil
end
function f.scanSupplyChain(e,D)local dP,dO=f.cityProducesBranch(e,D)local b9,ca,bl=nil,nil,999
local cb=l.Cities()[e]if cb then
local eE,eG=l.xy(cb.cells[1])for bL,a8 in ipairs(l.Cities())do
if bL~=e and not a8.ghost then
local G,dC=f.cityProducesBranch(bL,D)if G then
local eF,eH=l.xy(a8.cells[1])local m=math.abs(eE-eF)+math.abs(eG-eH)if m<bl then bl,b9,ca=m,bL,dC end
end
end
end
end
return{localOk=dP,localGood=dO,neighborCid=b9,neighborGood=ca,neighborDist=bl}
end
function f.effectiveSupplyCosts(b)local s,x,k=f.supplyBase(b)if ar(b)then s=o(1,A(s*a.Plant.stats(b).raw))end
return s,x,k
end
function f.supplyBase(b)local m=L[b.fmt]or L[1]if b.illegal then return b.unitCost,b.delivery,c(false,'Shadow channels')end
if(b.supplyMode or 0)==0 then return b.unitCost,b.delivery,c(false,'Standard wholesale')end
local a7=(b.mgrTier and af[b.mgrTier])and af[b.mgrTier][6]or 1.0
local W=f.scanSupplyChain(b.cid,b.prof or 1)if b.supplyMode==1 then
if W.localOk then
return o(1,A(m[7]*0.75*a7)),0,c(false,'Local raw (-25%)')else
return o(1,A(m[7]*1.25*a7)),b.delivery,c(false,'Middlemen (+25%)')end
else
if W.neighborCid then
local a8=l.Cities()[W.neighborCid]local dG=a.Transit and#a.Transit.vehicles>0
local df=dG and o(2,A(W.neighborDist*0.6))or o(5,A(W.neighborDist*1.3))return o(1,A(m[7]*0.72*a7)),df,c(false,'From ')..l.title(a8)else
return o(1,A(m[7]*1.18*a7)),b.delivery,c(false,'Distant supply')
end
end
end
function f.hasFirmIn(e)for w,b in ipairs(f.firms)do if b.cid==e and b.cond>0 then return true end end
return false
end
function f.raidRiskPct(b)if not b or not b.illegal or b.conserved or b.cond<=0 then return 0 end
local j=l.Cities()[b.cid]local bW=(j and j.d and j.d.safe)or 5
return E(bW*5+8-(b.level or 1)*4,5,48)end
function f.listManagerCandidates(e)local v={}for bd=1,3 do
local aQ=af[bd]local ai=Q.mayor({originId=e*19+bd*11})v[bd]={tier=bd,name=ai,role=c(aQ[2],aQ[3]),exp=aQ[4],salary=aQ[5],maxShops=aQ[8],
}end
return v
end
function f.hireManager(b,aJ)if not b then return false end
return p.tx(function()if not aJ then
b.hasManager=false;b.mgrTier=0;b.mgrName='';b.mgrPay=0
else
b.hasManager=true;b.mgrTier=aJ.tier;b.mgrName=aJ.name;b.mgrPay=aJ.salary
a.log(c(false,'Staff'),c(false,'Hired manager '..aJ.name))end
return true
end)end
function f.openNew(e,_,dJ,dd,dy,bm)
local d=a.person;local j=l.Cities()[e];local m=L[_]if not d or not j or j.ghost or not m then return false,c(false,'Unavailable')end
local cs=dJ or 0
local b1=m[4]+cs
if d.cash<b1 then return false,c(false,'Need ')..a.dollars(b1)end
local c0=l.Countries()[j.country].rate or 5
local bG=m[13]and not dy
local D=bm or f.chosenBranch or 1
return p.tx(function()d.cash=d.cash-b1
local ac=f.nextId;f.nextId=f.nextId+1
local W=f.scanSupplyChain(e,D)
local cZ=bm==nil and 0 or((not W.localOk and W.neighborCid)and 2 or 1)local ai=dd or((bG or _==9 or _<=2)and c(m[2],m[3])or(c(m[2],m[3])..' · '..f.branchName(D)))local b={id=ac,cid=e,fmt=_,prof=D,name=ai,cash=cs,stock=0,
unitCost=m[7],sellPrice=m[8],priceMode=2,supplyMode=cZ,rent=m[9],delivery=m[10],upkeep=m[11],taxPct=bG and 0 or E(A(c0*0.25),3,12),workers=bm==nil and m[12]or o(1,m[12]),hasManager=false,mgrTier=0,mgrName='',mgrPay=0,
autoDiv=false,reserve=120,conserved=false,cond=9,level=1,illegal=bG,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.log then a.log(c(false,'Business'),c(false,'Opened '..ai))end
return true,b
end)end
function f.acquireExisting(e,B,aF,cW)local d=a.person;local j=l.Cities()[e]if not d or not j or j.ghost or not j.business or not j.business[B]then return false,c(false,'Unavailable')end
for w,bx in ipairs(f.firms)do
if bx.cid==e and bx.acqK==B and bx.acqU==aF then return false,c(false,'Already owned')end
end
local w,w,w,cd,c5=Q.company(j,B,aF)local _=B==13 and 5 or 2
local m=L[_]local bj=cW or A(m[4]*(c5 and 0.55 or 1.15)*o(2,cd)/8)if d.cash<bj then return false,c(false,'Asking price: ')..a.dollars(bj)end
local dh=(B==13 and j.items and cP[j.items[1]])or f.chosenBranch or 1
return p.tx(function()d.cash=d.cash-bj
local ac=f.nextId;f.nextId=f.nextId+1
local ai=B==13 and(c(false,'Plant "')..l.product(j,1)..'»')or select(2,Q.shopProfile(j,aF))
local b={id=ac,cid=e,fmt=_,prof=dh,name=ai,cash=80,stock=20,unitCost=m[7],sellPrice=m[8],priceMode=2,supplyMode=1,rent=0,delivery=m[10],upkeep=m[11],taxPct=5,workers=m[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=160,
conserved=false,cond=o(3,cd),level=1,illegal=false,acqK=B,acqU=aF,lastSales=0,lastProfit=0,lastEvent='',}f.firms[#f.firms+1]=b
f.selIdx=#f.firms
if a.Town then a.Town.touch();a.Town.settle(e)end
if a.log then a.log(c(false,'Acquisition'),c(false,'Bought '..ai))end
return true,b
end)end
function f.upgradeCost(b)local m=L[b.fmt]or L[1]return A(m[4]*0.60*(b.level or 1))end
function f.upgradeFirm(b)local d=a.person
if not b or b.cond<=0 then return false,c(false,'Enterprise closed')end
if(b.level or 1)>=5 then return false,c(false,'Max level 5 reached!')end
local F=f.upgradeCost(b)if d.cash<F then return false,c(false,'Upgrade costs ')..a.dollars(F)end
local d3=f.nextWorkshopProduct(b)return p.tx(function()d.cash=d.cash-F
if ar(b)then a.Plant.grow(b)else b.level=(b.level or 1)+1 end
b.cond=z(10,(b.cond or 8)+2)b.lastEvent=(b.level<=3 and not b.illegal)and c(false,'Opened Workshop #'..b.level..': '..d3..'!')or c(false,'Expanded capacity (Lv.'..b.level..')!')
if a.log then a.log(c(false,'Expansion'),b.name..' — '..b.lastEvent)end
return true
end)end
function f.liquidationValue(b)if not b then return 0 end
local m=L[b.fmt]or L[1]local dv=A(m[4]*(1+((b.level or 1)-1)*0.4)*(o(0,b.cond)/10.0)*0.55)
local er=A((b.stock or 0)*(b.unitCost or 2)*0.8)return o(0,(b.cash or 0)+er+dv)end
function f.closeAndSellFirm(a2)local b=f.firms[a2];local d=a.person
if not b or not d then return false end
local bR=f.liquidationValue(b)return p.tx(function()
d.cash=d.cash+bR
if a.Under and a.Under.bookie and a.Under.bookie.cid==b.cid and b.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(c(false,'Business Sold'),c(false,'Sold '..b.name..' (+$'..bR..').'))end
table.remove(f.firms,a2)f.selIdx=E(f.selIdx,1,o(1,#f.firms))return true,bR
end)end
function f.transferCash(b,as)local d=a.person
if not b or not d or as==0 then return false end
if as>0 and d.cash<as then return false,c(false,'Not enough personal cash')end
if as<0 and b.cash<(-as)then return false,c(false,'Not enough firm cash')end
return p.tx(function()d.cash=d.cash-as
b.cash=b.cash+as
return true
end)end
function f.buyBatch(b,bV)
if not b or b.cond<=0 or bV<=0 then return false end
local aV=(b.supplyMode or 0)==0 and b.unitCost or select(1,f.effectiveSupplyCosts(b))local F=bV*aV
if b.cash<F then return false,c(false,'Firm cash needed: ')..a.dollars(F)end
return p.tx(function()
b.cash=b.cash-F
b.unitCost=aV
b.stock=(b.stock or 0)+bV
return true
end)end
function f.payFrom(b,T)local d=a.person
local s=E(b.cash,0,T);b.cash=b.cash-s;T=T-s
local x=E(d.cash,0,T);d.cash=d.cash-x;T=T-x
b.cash=b.cash-T
end
local bn
local function dT(b,q)if a.jailed and a.jailed()then return false end
if f.pendingEvent or b.illegal or f.retail(b)or b.conserved then return false end
local dV=(b.mgrTier and af[b.mgrTier])and af[b.mgrTier][9]or 1.0
local bo=A(14*dV*(ar(b)and a.Plant.stats(b).calm or 1))
if a.rollHero(100)>bo then return false end
local aa=a.rollHero(3)f.pendingEvent=bn(b,aa)f.pendingEvent.kind=aa
if q then q.stopReason=f.pendingEvent.title end
return true
end
bn=function(b,aa)local d=a.person
if aa==1 then
return{firmId=b.id,title=c(false,'Factory Emergency · Machine Injury!'),desc=c(false,'At "'..b.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),
opts={{c(false,'Pay clinic, family aid & safety guards (-$85)'),function()p.tx(function()f.payFrom(b,85)b.lastEvent=c(false,'Paid medical care & safety guards')
a.log(c(false,'Emergency'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c(false,'Blame the worker (-$15, inspection & court risk!)'),function()p.tx(function()f.payFrom(b,15);b.cond=o(1,b.cond-1)
b.lastEvent=c(false,'Workers angry over injury handling!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(b.cid,c(false,'Workplace safety violation'),180,14,4)end
a.log(c(false,'Scandal'),b.name..c(false,': a complaint to the inspectors after the injury!'))
f.pendingEvent=nil
end)end},}}elseif aa==2 then
return{firmId=b.id,title=c(false,'Emergency · Workshop Fire!'),desc=c(false,'Wiring caught fire near the raw material bay at "'..b.name..'"!'),
opts={{c(false,'Pay fire & electrical crew (-$70, save stock)'),function()p.tx(function()f.payFrom(b,70)b.lastEvent=c(false,'Fire contained, stock saved (-$70)')
a.log(c(false,'Fire'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},{c(false,'Fight fire ourselves ($0 · lose stock & -3 cond)'),function()p.tx(function()b.stock=0;b.cond=o(1,b.cond-3)
b.lastEvent=c(false,'Raw stock burned, machines damaged (-3)!')a.log(c(false,'Fire'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}else
return{firmId=b.id,title=c(false,'Labor Dispute · Strike Threat'),
desc=c(false,'Workers at "'..b.name..'" demand a $40 bonus this week or threaten a walkout:'),opts={{c(false,'Pay crew bonus (-$40, output +20%)'),function()
p.tx(function()f.payFrom(b,40);b.boost=1
b.lastEvent=c(false,'Bonus paid — crew boosted output!')f.pendingEvent=nil
end)end},{c(false,'Refuse demands (1-week strike shutdown!)'),function()
p.tx(function()b.idle=1
b.lastEvent=c(false,'The shop will stand idle for a week!')a.log(c(false,'Strike'),b.name..': '..b.lastEvent)f.pendingEvent=nil
end)end},}}end
end
function f.bankrupt(b,q)b.cond=0;b.stock=0;b.conserved=true
b.lastEvent=c(false,'"'..b.name..'" went bankrupt.')a.log(c(false,'Bankrupt'),b.lastEvent)if q then q.stopReason=b.lastEvent end
end
function f.setConserved(b,d6)local d=a.person
if d6 then return p.tx(function()b.conserved=true;b.rest=0;b.lastEvent=c(false,'Mothballed: no costs.');return true end)end
if b.cond<2 then return false,c(false,'Repair first: the equipment is wrecked.')end
if d.cash<30 then return false,c(false,'You need $30 to reopen.')end
return p.tx(function()d.cash=d.cash-30;b.conserved=false;b.lastEvent=c(false,'Open again.');return true end)
end
function f.repairCost(b)return o(8,A((L[b.fmt]or L[1])[4]*0.05))end
function f.repair(b)local d,k=a.person,f.repairCost(b)if b.cond>=10 then return false,c(false,'The equipment is fine.')end
if d.cash+o(0,b.cash)<k then return false,c(false,'You need ')..a.dollars(k)end
return p.tx(function()f.payFrom(b,k);b.cond=z(10,b.cond+2);return true end)end
function f.stepFirmWeek(b,R,q)if not b or b.cond<=0 then return 0 end
local j=l.Cities()[b.cid]if not j or j.ghost or b.conserved then
b.rest=(b.rest or 0)+1
if b.rest%4==0 or not j or j.ghost then b.cond=o(0,b.cond-1)end
b.lastSales=0;b.lastProfit=0
return 0
end
local dI=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local dH=l.C(a.hero)~=j.country
if(dI or dH)and not b.hasManager then
local ay=b.rent+b.upkeep+(b.workers or 0)*f.workerWeeklyWage(b)b.cash=b.cash-ay
b.lastSales=0;b.lastProfit=-ay
b.lastEvent=c(false,'Nobody in charge: costs -$')..ay
if q then q.bizProfit=(q.bizProfit or 0)-ay end
if b.cash<-55 then f.bankrupt(b,q)end
return b.lastProfit
end
local m=L[b.fmt]or L[1]
local aj=f.optimalStaff(b)local cL=m[6]local C=R==nil and ar(b)and a.Plant.stats(b)or nil
local bK=C and C.cap or aj*cL
local cA=(not b.hasManager and l.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local aZ=z(aj,(b.workers or 0)-(R==nil and a.Works and a.Works.away(b)or 0)+cA)if R~=nil and aZ==0 then aZ=aj end
local aO=C and H(bK*aZ/aj)or aZ*cL
local a6=1.0
if C then
local dY=(b.hasManager and({2,3,12})[b.mgrTier]or 1)+C.order
if C.teams>dY then a6=0.62 end
elseif R==nil and(b.level or 1)>=2 and not b.illegal then
local dS=(b.hasManager and b.mgrTier and af[b.mgrTier])and af[b.mgrTier][8]or 1
if(b.level or 1)>dS then
a6=0.62
end
end
local ag,az=b.unitCost,b.delivery
if R==nil then
ag,az=f.effectiveSupplyCosts(b)if C then az=H(az*C.del)end
if a.Town and a.Town.store(b)then az=H(az/2)end
if b.illegal then
local ej=f.raidRiskPct(b)if a.rollHero(100)<=ej then
local cH=o(0,b.cash)b.cash=0;b.stock=0;b.cond=o(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-cH
b.lastEvent=c(false,'POLICE RAID! Seized $'..cH..'!')
a.log(c(false,'Raid'),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c(false,'Illegal enterprise'),90+(b.level or 1)*30,21,3)end
if q then q.stopReason=b.lastEvent end
return b.lastProfit
end
end
if b.hasManager and b.stock<aO and b.cash>=ag*5 then
local bM=z(aO-b.stock,H((b.cash*0.72)/ag))if bM>0 then
b.cash=b.cash-bM*ag
b.unitCost=ag
b.stock=b.stock+bM
end
end
if cA==1 and a.person and b.stock<aO*0.5 then
local bU=z(aO,H(o(0,b.cash+25)*0.8/o(1,ag)))
if bU>0 then b.cash=b.cash-bU*ag;b.unitCost=ag;b.stock=b.stock+bU end
end
dT(b,q)end
local du=H(bK*(b.cond/10.0))local eh=(b.fmt>=4 and not b.illegal and not(C and C.power)and((j.power or 70)<40 or a.Works and a.Works.lacks(b.cid,15)))and 0.5 or 1.0
local a5=H(z(b.stock,z(du,aO))*eh*a6)local ax=1.0
if R==nil then
if(b.idle or 0)>0 then b.idle=b.idle-1;a5=0 end
if(b.boost or 0)>0 then b.boost=b.boost-1;ax=1.2 end
if a.Events and a.Events.bizMult then ax=ax*a.Events.bizMult(b)end
if C then a5=H(z(a5*C.work,b.stock))end
if b.deal then ax=ax*b.deal.m;b.deal.w=b.deal.w-1;if b.deal.w<=0 then b.deal=nil end end
b.wear=(b.wear or 0)+(C and C.wear or 1)if b.wear>=13 then b.wear=0;b.cond=o(1,b.cond-1)end
end
local dN=R~=nil and 0 or C and C.val or(((b.level or 1)-1)*2)
local bb=b.priceMode or 2
local em=R~=nil and b.sellPrice or((bb==1 and o(ag+1,m[8]-1)or bb==3 and(m[8]+3)or m[8])+dN)local eg=bb==1 and 1.28 or bb==3 and 0.74 or 1.0
local dW=(b.hasManager and b.mgrTier and af[b.mgrTier])and af[b.mgrTier][7]or 1.0
local cw=1.0
if R==nil then
local dQ=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local ex=dQ>14 and 0.82 or 1.0
local cx=a.rollHero(100)cw=(cx<=20 and 0.50 or cx>=82 and 1.25 or 1.0)*ex
end
local cX=R or H((C and C.dem or bK)*cw*eg*dW*ax)local aE=z(a5,o(0,cX))local cc=aE*b.unitCost
b.stock=b.stock-aE
local aS=aE*em
local bg=f.workerWeeklyWage(b)
local bI=(b.workers or 0)*bg+(b.hasManager and(b.mgrPay or 30)or 0)local ew=b.illegal and 0 or A(aS*(b.taxPct or 5)/100.0)local dg=aE>0 and(R~=nil and b.delivery or az)or 0
local aL=bI+b.rent+dg+b.upkeep+ew+(C and C.keep or 0)
b.lastTax=nil
if R==nil and not b.illegal then
local am=aS-cc-aL
local an=A(o(0,am-250)*0.25+o(0,am-1000)*0.2)if an>0 then aL=aL+an;b.lastTax=an end
end
b.cash=b.cash+aS-aL
b.lastSales=aS
b.lastProfit=aS-cc-aL
if R==nil then
if aE==0 and(b.workers or 0)>0 then
b.lastEvent=c(false,'Idle: 0 raw stock, paid -$ '..bI..' wages!')elseif(b.workers or 0)>aj then
b.lastEvent=c(false,'Overstaffed by '..((b.workers or 0)-aj)..'!')
elseif(b.level or 1)>=2 and a6<1.0 then
b.lastEvent=c(false,'Need senior manager for '..b.level..' workshops!')else
b.lastEvent=c(false,'Sold '..aE..' u · Payroll -$'..bI)
end
end
local bv=0
if R==nil and b.autoDiv and b.cash>(b.reserve or 120)and a.person then
bv=b.cash-(b.reserve or 120)b.cash=b.reserve or 120
a.person.cash=a.person.cash+bv
end
if q then
q.bizProfit=(q.bizProfit or 0)+b.lastProfit
q.bizDivs=(q.bizDivs or 0)+bv
end
if R==nil and b.cash<-55 then
f.bankrupt(b,q)end
return b.lastProfit
end
function f.equity(b)return(b.cash or 0)+(b.stock or 0)*(b.unitCost or 0)end
function f.getOwnedOverride(e,B,aF)for w,b in ipairs(f.firms)do
if b.cid==e and b.acqK==B and b.acqU==aF and b.cond>0 then
return{annualSales=(b.lastSales or 0)*52,condition=b.cond}end
end
return nil
end
function f.getNewFirmsCityDelta(e,c8)local by,bz=0,0
for w,b in ipairs(f.firms)do
if b.cid==e and b.acqK==0 and not b.illegal and not b.conserved and b.cond>0 then
local b7=(b.lastSales or 0)*52
by=by+b7
bz=bz+H(b7*(c8 or 5)/100)end
end
return by,bz
end
local function au(dw)return function()local G,I=dw();a.err=not G and I or nil end end
local function dn()local e=l.S(a.hero);local j=l.city(a.hero);local d=a.person
if e and j and j.ghost then e=nil end
a.header(c(false,'My business'),c(false,'Wallet ')..a.dollars(d.cash))a.tabs({c(false,'Mine'),c(false,'Open new'),c(false,'Shadow')})if a.filter==1 then
if#f.firms==0 then
a.wrap(c(false,
'You own nothing yet. A market stall for $200 feeds one person and needs no workers. See "Open new".'),216,444,26)else
f.selIdx=E(f.selIdx,1,#f.firms)local b=f.firms[f.selIdx]local aV,w,et=f.effectiveSupplyCosts(b)local aj=f.optimalStaff(b)
local bg=f.workerWeeklyWage(b)local eb=(b.workers or 0)*bg+(b.hasManager and(b.mgrPay or 0)or 0)local dA=l.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#f.firms>1 and 330 or 444,20)if#f.firms>1 then
a.btn(358,210,106,40,f.selIdx..' / '..#f.firms..' ›',function()f.selIdx=(f.selIdx%#f.firms)+1 end)
end
a.text(16,240,l.title(dA)..' · '..f.activeProductsLine(b),336,17)a.text(16,264,c(false,'Cash ')..a.dollars(b.cash)..c(false,' · raw ')..b.stock..c(false,' · last week ')..a.dollars(b.lastProfit),444,18)a.text(16,290,c(false,'Workers ')..(b.workers or 0)..c(false,' of ')..aj..(a.Works.away(b)>0 and c(false,' (on site ')..a.Works.away(b)..')'or'')..c(false,' · wages $')..eb..c(false,' · gear ')..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c(false,'Closed, not working.')or b.lastEvent~=''and b.lastEvent or c(false,'Results come on Monday.'),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c(false,'Reopen · $30'),au(function()return f.setConserved(b,false)end))
a.btn(8,436,464,60,c(false,'Repair · $')..f.repairCost(b),au(function()return f.repair(b)end))a.btn(8,504,464,60,c(false,'Cash and sale'),a.go('biz_cash'))elseif b.cond>0 then
a.btn(8,366,228,54,c(false,'Fire a worker'),function()
if(b.workers or 0)>0 then p.tx(function()b.workers=b.workers-1 end)end
end)a.btn(244,366,228,54,c(false,'Hire · $')..bg..c(false,'/wk'),function()if(b.workers or 0)>=aj then a.err=c(false,'No more places: an extra worker would be paid for nothing.');return end
p.tx(function()b.workers=(b.workers or 0)+1 end)end)a.btn(8,428,228,54,c(false,'Raw, 40 pcs · $')..(40*aV),au(function()return f.buyBatch(b,40)end))a.btn(244,428,228,54,b.illegal and et or(b.supplyMode==1 and c(false,'Raw: local')or b.supplyMode==2 and c(false,'Raw: imported')or c(false,'Raw: wholesale'))..' $'..aV,function()
if not b.illegal then p.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,490,228,54,(a.ru and cR or cQ)[b.priceMode or 2],function()p.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)a.btn(244,490,228,54,b.hasManager and b.mgrName or c(false,'Hire a manager'),a.go('biz_mgr'))
a.btn(8,552,228,54,c(false,'Repair · $')..f.repairCost(b),au(function()return f.repair(b)end))a.btn(244,552,228,54,c(false,'Cash and sale'),a.go('biz_cash'))if ar(b)then
a.btn(8,614,464,58,f.retail(b)and c(false,'The building: departments and counters')or c(false,'The building: workshops and equipment'),function()a.Plant.open(b)end)
elseif(b.level or 1)<5 then
local ey=f.upgradeCost(b)local cM=((b.level or 1)<3 and not b.illegal and(c(false,'New shop: ')..f.nextWorkshopProduct(b))or c(false,'Expand capacity'))..' · '..a.dollars(ey)a.btn(8,614,464,58,cM,function()
a.confirm(c(false,'Expand?'),cM..c(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),au(function()return f.upgradeFirm(b)end),c(false,'Expand'))
end)end
a.text(16,684,c(false,'Weekly results are counted on Monday morning.'),448,17)else
a.btn(8,420,464,60,c(false,'Sell what is left · ')..a.dollars(f.liquidationValue(b)),function()f.closeAndSellFirm(f.selIdx)end)
end
end
elseif not e then
a.wrap(c(false,'You need to be in a living settlement.'),216,444,26)elseif a.filter==2 then
local D=f.chosenBranch or 1
local eJ=f.branchDef(D)local W=f.scanSupplyChain(e,D)
a.btn(8,206,464,56,c(false,'Branch: ')..f.branchName(D)..'  ›',function()f.chosenBranch=(D%#bh)+1 end)local i=a.wrap(c(false,'Raw: ')..f.rawName(D)..'. '..(W.localOk and(c(false,'Found here (')..W.localGood..c(false,'), a quarter cheaper.'))
or W.neighborCid and(c(false,'Bring from ')..l.title(l.Cities()[W.neighborCid])..'.')or c(false,'Imported only, dearer.')),270,444,23,3)+6
for B,y in ipairs({1,2,3,4,9})do
local m=L[y]local F=m[4]+80
a.btn(8,i+(B-1)*60,464,54,c(m[2],m[3])..' · '..a.dollars(F)..(a.Power.needs(y)and(a.Power.granted(e,y,D)and c(false,' · permitted')or c(false,' · permit needed'))or m[12]>0 and(c(false,' · workers ')..m[12])or c(false,' · no workers')),function()
if a.Power.needs(y)then a.Power.pick={f=y};a.screen='permit';return end
if d.cash<F then a.err=c(false,'You are short of ')..a.dollars(F-d.cash);return end
a.confirm(c(false,'Open: ')..c(m[2],m[3])..'?',f.branchName(D)..', '..l.title(j)..'. '..c(false,'Price ')..a.dollars(F)..c(false,', of which $80 goes to the firm for raw stock.'),function()
local G,I=f.openNew(e,y,80,nil,false,D)if G then a.filter=1 else a.err=I end
end,c(false,'Open'))end)end
i=i+5*60
if j.business and j.business[13]and j.business[13].count>0 and i+54<=686 then
a.btn(8,i,464,54,c(false,'Buy the town plant: ')..l.product(j,1),function()
local cC=a.Town.plan(e);for y=1,cC.n do local bP=cC[y];if bP.t=='obj'and bP.k==13 and bP.u==1 then a.Owner.go(e,y);return end end
a.err=c(false,'The plant is already sold.')end)end
else
local i=a.wrap(c(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial.'),214,444,25)+10
for a2,_ in ipairs({6,7,8})do
local m=L[_]a.btn(8,i+(a2-1)*70,464,62,c(m[2],m[3])..' · '..a.dollars(m[4]+60),function()a.confirm(c(false,'Open an illegal business?'),c(m[2],m[3])..'. '..c(false,'Weekly raid risk: ')..f.raidRiskPct({illegal=true,cond=9,level=1,cid=e})..'%.',function()
local G,I=f.openNew(e,_,60)if G then
if _==6 and a.Under then a.Under.bookie={cid=e,licensed=false,cash=60,reserved=0}end
a.filter=1
else a.err=I end
end,c(false,'Open'))end)end
end
a.bottom(a.go(e and'place'or'hero'))end
local function dm()
local b=f.firms[f.selIdx]if not b then a.screen='business';return end
a.header(c(false,'Manager'),b.name)local i=a.wrap(c(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local ef={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local ee={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for y,k in ipairs(f.listManagerCandidates(b.cid))do
local cS=b.hasManager and b.mgrTier==k.tier
a.card(8,i,464,112)a.bold(16,i+8,k.name,320,20)a.text(16,i+36,k.role..' · $'..k.salary..c(false,'/wk'),320,17)a.wrap((a.ru and ef or ee)[y],i+62,444,20,2)
if cS then a.text(340,i+16,c(false,'hired'),120,18,true)else a.btn(340,i+8,124,46,c(false,'Hire'),function()f.hireManager(b,k);a.screen='business'end)end
i=i+120
end
if b.hasManager then
a.btn(8,i+4,464,58,c(false,'Dismiss the manager'),function()f.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
local function dk()local b=f.firms[f.selIdx];local d=a.person
if not b or not d then a.screen='business';return end
a.header(c(false,'Firm cash'),b.name)a.bold(16,74,c(false,'Firm ')..a.dollars(b.cash)..c(false,'   you ')..a.dollars(d.cash),448,22)
a.text(16,112,c(false,'Put into the firm'),448,18)a.text(16,206,c(false,'Take for yourself'),448,18)for y,s in ipairs({50,250,1000})do
local t=8+(y-1)*158
a.btn(t,136,148,56,'+$'..s,au(function()return f.transferCash(b,s)end))
a.btn(t,230,148,56,'-$'..s,au(function()return f.transferCash(b,-s)end))end
local bZ=o(0,(b.cash or 0)-(b.reserve or 120))a.btn(8,296,464,58,c(false,'Take all above the reserve $')..(b.reserve or 120)..' · $'..bZ,function()
if bZ>0 then f.transferCash(b,-bZ)else a.err=c(false,'Nothing above the reserve.')end
end)a.btn(8,362,228,58,c(false,'Reserve: $')..(b.reserve or 120)..'  ›',function()local ap=b.reserve or 120
p.tx(function()b.reserve=ap<120 and 120 or ap<240 and 240 or ap<500 and 500 or ap<1000 and 1000 or 60 end)
end)a.btn(244,362,228,58,c(false,'Weekly payout: ')..(b.autoDiv and c(false,'on')or c(false,'off')),function()p.tx(function()b.autoDiv=not b.autoDiv end)end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c(false,'Mothball (no costs, no profit)'),function()f.setConserved(b,true)end)
end
local cv=f.liquidationValue(b)a.btn(8,506,464,62,c(false,'Sell the business · ')..a.dollars(cv),function()a.confirm(c(false,'Sell the business?'),b.name..'. '..c(false,'You will get ')..a.dollars(cv)..c(false,' including the cash. This cannot be undone.'),function()
f.closeAndSellFirm(f.selIdx);a.screen='business'end,c(false,'Sell'))end)a.bottom(a.go('business'))end
local function dl()local Y=f.pendingEvent
if not Y then a.screen=#f.firms>0 and'business'or'place';return end
a.header(Y.title)
local i=a.wrap(Y.desc,80,444,26)for y,cz in ipairs(Y.opts)do
a.btn(8,o(230,i+22)+(y-1)*84,464,74,cz[1],function()cz[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
end)end
end
function f.pack()
local v={}for w,b in ipairs(f.firms)do
v[#v+1]=table.concat({b.id,b.cid,b.fmt,a_(b.name),b.cash,b.stock,b.unitCost,b.sellPrice,b.rent,b.delivery,b.upkeep,b.taxPct,b.workers,b.hasManager and 1 or 0,b.conserved and 1 or 0,b.cond,b.acqK,b.acqU,b.lastSales,b.lastProfit,
b.level or 1,b.illegal and 1 or 0,b.prof or 1,b.priceMode or 2,b.supplyMode or 1,b.mgrTier or 0,a_(b.mgrName or''),b.mgrPay or 0,b.autoDiv and 1 or 0,b.reserve or 120},':')end
return f.nextId..'|'..table.concat(v,';')end
function f.unpack(ab)f.firms,f.nextId,f.pendingEvent={},1,nil
if not ab or ab==''then return end
local d4,dz=ab:match('^(%d+)|(.*)$')f.nextId=tonumber(d4)or 1
for aU in(dz or''):gmatch('[^;]+')do
local d={}for t in(aU..':'):gmatch('([^:]*):')do d[#d+1]=t end
if#d>=20 then
f.firms[#f.firms+1]={id=tonumber(d[1]),cid=tonumber(d[2]),fmt=tonumber(d[3]),name=be(d[4]),
cash=tonumber(d[5]),stock=tonumber(d[6]),unitCost=tonumber(d[7]),sellPrice=tonumber(d[8]),rent=tonumber(d[9]),delivery=tonumber(d[10]),upkeep=tonumber(d[11]),taxPct=tonumber(d[12]),workers=tonumber(d[13]),hasManager=d[14]=='1',conserved=d[15]=='1',
cond=tonumber(d[16]),acqK=tonumber(d[17]),acqU=tonumber(d[18]),lastSales=tonumber(d[19]),lastProfit=tonumber(d[20]),level=tonumber(d[21])or 1,illegal=d[22]=='1',prof=tonumber(d[23])or 1,priceMode=tonumber(d[24])or 2,supplyMode=tonumber(d[25])or 1,
mgrTier=tonumber(d[26])or 0,mgrName=be(d[27]or''),mgrPay=tonumber(d[28])or 0,autoDiv=d[29]=='1',reserve=tonumber(d[30])or 120,lastEvent='',}end
end
end
a.Biz=f
p.reg('business',{hasFirmIn=f.hasFirmIn,stepFirmWeek=f.stepFirmWeek,upgradeFirm=f.upgradeFirm,
scanSupplyChain=f.scanSupplyChain,getOwnedOverride=f.getOwnedOverride,getNewFirmsCityDelta=f.getNewFirmsCityDelta,week_end=function(w,q)for w,b in ipairs(f.firms)do f.stepFirmWeek(b,nil,q)end
end,extra=function()local ck={}for w,b in ipairs(f.firms)do ck[b.id]={b=b.boost,i=b.idle,r=b.rest,w=b.wear,e=b.lastEvent}end
local Y=f.pendingEvent
return{f=ck,ek=Y and Y.kind,ef=Y and Y.firmId,sel=f.selIdx}end,setExtra=function(t)f.selIdx=t.sel or 1
for w,b in ipairs(f.firms)do
local s=t.f and t.f[b.id]if s then b.boost,b.idle,b.rest,b.wear,b.lastEvent=s.b,s.i,s.r,s.w,s.e or''end
if t.ek and b.id==t.ef then f.pendingEvent=bn(b,t.ek);f.pendingEvent.kind=t.ek end
end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(X)if#f.firms>0 then
local b=f.firms[1]X[#X+1]={b.name..': '..c(false,'cash ')..a.dollars(b.cash)..' ('..(b.lastProfit>=0 and'+'or'')..a.dollars(b.lastProfit)..c(false,' a week)'),
function()a.open('business',1)end}end
end,screens={business=dn,biz_mgr=dm,biz_cash=dk,biz_event=dl,},})
end
