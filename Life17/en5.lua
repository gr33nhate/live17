local n=L17
do
local a=n.V
local D,y,q,G,I=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,aT=a.L,a.roll
local m,O,W,L=a.World,a.Civic,a.Know,a.Hero
local k={fame={},mayorCid=0,termWeeksLeft=0,cityTax={},
treasury={},approval={},lastSpeechDay=-9,lastAdsDay=-9,lastRunDay=-999,acts={},lastDecree={},lastActionMsg=nil,}function k.getFame(e)return(e and k.fame[e])or 0 end
function k.addFame(e,ae)if not e then return 0 end
if(ae or 1)>1 and a.Odds and a.Odds.has('name')then ae=G(ae*1.5)end
k.fame[e]=I((k.fame[e]or 0)+(ae or 1),-100,100)return k.fame[e]end
function k.ensureCityGov(e)local l=m.Cities()[e]if not l then return 10,150,55 end
if not k.cityTax[e]then k.cityTax[e]=10 end
if not k.treasury[e]then k.treasury[e]=360+l.class*240 end
if not k.approval[e]then k.approval[e]=I(l.support or 56,35,75)end
return k.cityTax[e],k.treasury[e],k.approval[e]end
function k.changeApproval(e,ae)k.ensureCityGov(e)k.approval[e]=I((k.approval[e]or 55)+ae,0,100)
return k.approval[e]end
function k.potential(e)local l=m.Cities()[e]return I(G((l.pop or 2000)/110)+(l.now or 0)*48,120,1260)end
function k.cityBudgetNumbers(e)local l=m.Cities()[e]if not l or l.ghost then return 0,0,0 end
local ap=k.ensureCityGov(e)local bJ=k.potential(e)local dt=ap>14 and q(0.55,1.0-(ap-14)*0.06)or(ap<8 and 1.10 or 1.0)local aS=G(bJ*(ap/10.0)*dt)local r=l.d or{care=5,clean=5,safe=5}
local aI=G(bJ*0.74+(r.care+r.clean+r.safe)*(bJ*0.012))if a.Mayor then aI=a.Mayor.spending(e)end
local cl=a.Town and a.Town.revenue(e)or 0
if cl>0 then aS=aS+cl else aI=aI-cl end
return aS,aI,(aS-aI)
end
function k.mayorSalary()if k.mayorCid<=0 then return 0 end
local l=m.Cities()[k.mayorCid]if not l or l.ghost then return 0 end
return q(40,G((O.meanWeeklyWage(l)or 25)*2.0))end
function k.pollSupport(e)local d=a.person;local l=m.Cities()[e]
if not d or not l then return 0,50 end
local bm=k.getFame(e)local d9=((d.edu or 1)-1)*5
local dK=(d.stats and d.stats[5]or 5)*2
local el=D(L.craftLevel(d,16)*0.28)local eU=(a.Past and a.Past.hero(d)or 0)-((d.traits and d.traits.record)and 14 or 0)-((a.Under and a.Under.rank or 0)>0 and 6 or 0)+(a.Mayor and a.Mayor.camp and a.Mayor.camp.pts or k.campPts or 0)
local b2=0
for x,g in ipairs(W.contacts)do if g.cid==e and(g.trust or 0)>=50 then b2=b2+1 end end
local cU=I(G(bm*0.4+d9+dK+el+y(5,b2)*3+eU),5,96)local cW=I(l.support or 52,42,74)
return G(cU*100/q(1,cU+cW)),cW
end
function k.giveSpeech(e)local d=a.person
if(a.elapsed or 0)==k.lastSpeechDay then
return false,c(false,'Already spoke today — try tomorrow!')
end
if d.energy<10 then return false,c(false,'Need 10 energy to speak')end
return n.tx(function()if not a.Week.spend(120)then return false,a.err end
k.lastSpeechDay=a.elapsed or 0
d.energy=q(0,d.energy-10)local a5=4+D((d.stats and d.stats[5]or 5)*0.6)
L.gainCraft(d,16,2)local cj=k.addFame(e,a5)k.lastActionMsg=c(false,'Spoke at square! Fame: ')..cj..'/100.'a.log(c(false,'Politics'),k.lastActionMsg)return true
end)end
function k.runCampaignAds(e)
local d=a.person;local l=m.Cities()[e]local J=18+(l and l.class or 1)*8
if d.cash<J then return false,c(false,'Campaign costs ')..a.dollars(J)end
if(a.elapsed or 0)-k.lastAdsDay<3 then return false,c(false,'Leaflets are still up — next batch in a couple of days.')end
return n.tx(function()k.lastAdsDay=a.elapsed or 0
d.cash=d.cash-J
local cj=k.addFame(e,12)L.gainCraft(d,16,3)k.lastActionMsg=c(false,'Published campaign ads! Fame: ')..cj..'/100.'
a.log(c(false,'Politics'),k.lastActionMsg)return true
end)end
function k.runForMayor(e,bD)local d=a.person;local l=m.Cities()[e]if not d or not l or l.ghost then return false end
if(d.edu or 1)<2 then return false,c(false,'Need school certificate (2/4)')end
if not bD and k.getFame(e)<25 then return false,c(false,'Need 25/100 town fame')end
if k.mayorCid>0 then return false,c(false,'You are already a mayor.')end
if not bD and(a.elapsed or 0)-k.lastRunDay<182 then
return false,c(false,'Next election in ')..(182-(a.elapsed or 0)+k.lastRunDay)..c(false,' days')end
if not bD and d.cash<25 then return false,c(false,'Registration fee $25')end
return n.tx(function()if not bD then d.cash=d.cash-25 end
k.lastRunDay=a.elapsed or 0
local e9=k.pollSupport(e)local fh=aT(e*43,(a.elapsed or 0)+811,11)-6
local bn=I(e9+fh,8,94)if bn>=51 then
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
k.ensureCityGov(e)
k.mayorCid=e
k.termWeeksLeft=52
k.approval[e]=I(bn+5,45,80)if a.Mayor then a.Mayor.terms,a.Mayor.next,a.Mayor.susp,a.Mayor.away=0,(a.elapsed or 0)+10,0,0 end
d.jobTitle=c(false,'Mayor of ')..m.title(l)k.lastActionMsg=c(false,'ELECTED MAYOR ('..bn..'%)!')
a.log(c(false,'Election'),k.lastActionMsg)return true
else
k.addFame(e,5)k.lastActionMsg=c(false,'Got '..bn..'% (need 51%).')a.log(c(false,'Election'),k.lastActionMsg)
return false,k.lastActionMsg
end
end)end
function k.adjustTax(e,ae)if k.mayorCid~=e then return false end
k.ensureCityGov(e)if k.lastDecree.tax==(a.elapsed or 0)then return false,c(false,'Taxes change at most once a day.')end
local c4=k.cityTax[e]local ci=I(c4+ae,4,20)if ci==c4 then return false end
return n.tx(function()k.cityTax[e]=ci
k.lastDecree.tax=a.elapsed or 0
local dv=ae>0 and(-ae*2)or(-ae)k.changeApproval(e,dv)
k.lastActionMsg=c(false,'Local tax set to '..ci..'% (approval '..k.approval[e]..'%).')a.log(c(false,'Mayor'),k.lastActionMsg)return true
end)end
function k.mayorDecree(e,ab)local l=m.Cities()[e]if k.mayorCid~=e or not l then return false end
local x,U=k.ensureCityGov(e)local J=ab=='care'and 220 or ab=='edu'and 250 or 190
if U<J then
return false,c(false,
'City treasury lacks funds (need $'..J..', have $'..U..')!')end
if(a.elapsed or 0)-(k.lastDecree[ab]or-99)<14 then
return false,c(false,'Work is under way. Next order in two weeks.')
end
return n.tx(function()k.treasury[e]=U-J
k.lastDecree[ab]=a.elapsed or 0
local u=k.acts[e]or{};k.acts[e]=u
local dR=u[ab]and u[ab][1]or 0
u[ab]={y(4,dR+2),26}O.refresh()local r,cm=l.d,ab=='care'and 5 or ab=='clean'and 4 or ab=='safe'and-2 or 6
k.changeApproval(e,cm)local fr=ab=='care'and c(false,'Hospitals: care ')..r.care..'/10'or ab=='clean'and c(false,'Water and streets: ')..r.clean..'/10'or ab=='safe'and c(false,'Patrols: safety ')..r.safe..'/10'
or c(false,'Schools and university funded')k.lastActionMsg=fr..' · -$'..J..c(false,' treasury · approval ')..(cm>0 and'+'or'')..cm..'%'a.log(c(false,'Mayor'),k.lastActionMsg)
return true
end)end
local function dL(l,r)local e=l.id or 0
if e==0 then for C,g in ipairs(m.Cities())do if g==l then e=C;break end end end
local u=k.acts[e]if not u then return end
for x,B in ipairs({'care','clean','safe'})do
if u[B]then r[B]=I((r[B]or 5)+u[B][1],0,10)end
end
if u.care and l.services[3]then l.services[3].open=q(1,l.services[3].open)end
if u.safe and l.services[4]then l.services[4].open=q(1,l.services[4].open)end
if u.edu then for T=1,2 do if l.services[T]then l.services[T].open=q(1,l.services[T].open)end end end
end
local function dc(d,p,K,fi)k.mayorCid=0;d.jobTitle=nil
k.lastActionMsg=K
a.log(fi,K)if p then p.stopReason=K end
end
local function fc(d,p)local a0=false
for e,u in pairs(k.acts)do
for B,V in pairs(u)do
V[2]=V[2]-1
if V[2]<=0 then u[B]=nil;a0=true end
end
if not next(u)then k.acts[e]=nil end
end
local e=k.mayorCid
local l=e>0 and m.Cities()[e]if e>0 and(not l or l.ghost)then k.mayorCid=0;e=0 end
if e<=0 then if a0 then O.refresh()end;return end
local ap,U,M=k.ensureCityGov(e)local x,x,bv=k.cityBudgetNumbers(e)U=U+bv
if ap>=16 then M=M-5
elseif ap>=13 then M=M-2
elseif ap<=6 then M=M+2 end
if a.Mayor then
k.approval[e]=M
M=M+a.Mayor.week(d,e,p)if k.mayorCid~=e then return end
end
if U<0 then
M=M-6
local u=k.acts[e]or{};k.acts[e]=u
u.clean={q(-4,(u.clean and u.clean[1]or 0)-1),12};a0=true
k.lastActionMsg=c(false,'Empty treasury ($'..U..'): services go unpaid, cleanliness and approval drop.')
a.log(c(false,'Mayor'),k.lastActionMsg)else
local ad=a.rollHero(100)if ad<=8 then
local u=k.acts[e]or{};k.acts[e]=u
u.clean={q(-4,(u.clean and u.clean[1]or 0)-2),8};a0=true;M=M-4
k.lastActionMsg=c(false,'A sewer main burst: muddy streets, approval -4%.')
a.log(c(false,'Mayor'),k.lastActionMsg)elseif ad>=92 then
U=U+130;M=M+3
k.lastActionMsg=c(false,'The fair brought $130 to the treasury, approval +3%.')end
end
if a0 then O.refresh()end
k.treasury[e],k.approval[e]=U,I(G(M),0,100)if k.approval[e]<22 or U<-300 then
k.treasury[e]=q(0,U)dc(d,p,c(false,'The council voted no confidence: you are no longer mayor.'),c(false,'Impeached'))
return
end
local dd=k.mayorSalary()d.cash=d.cash+dd
if p then p.earned=(p.earned or 0)+dd end
d.weeksExp=(d.weeksExp or 0)+1
k.termWeeksLeft=q(0,k.termWeeksLeft-1)if k.termWeeksLeft==0 and a.Mayor then a.Mayor.reelect(d,e)
elseif k.termWeeksLeft==0 then
k.lastRunDay=-999
dc(d,p,c(false,'Your term as mayor is over. You may run again.'),c(false,'Mayor'))end
end
local function cL()
local e=m.S(a.hero);local l=m.city(a.hero);local d=a.person
if not e or not l or l.ghost then a.screen=e and'place'or'map';return end
local b8=(k.mayorCid==e)local cZ=(a.Jobs and a.Jobs.current and a.Jobs.current.cid==e and a.Jobs.current.craftId==16)
if b8 and n.screens.mayor_office then a.screen='mayor_office';return end
local bm=k.getFame(e)local db=k.pollSupport(e)a.header(b8 and c(false,'Mayor office')or c(false,'Town Hall'),m.title(l))local h=72
if b8 or cZ then
local ap,U,M=k.ensureCityGov(e)local aS,aI,bv=k.cityBudgetNumbers(e)a.card(8,h,464,134)a.bold(16,h+8,c(false,'Treasury ')..a.dollars(U)..c(false,' · weekly ')..(bv>=0 and'+'or'')..a.dollars(bv),444,20)
a.text(16,h+38,c(false,'taxes ')..a.dollars(aS)..c(false,' · spending ')..a.dollars(aI)..c(false,' · tax rate ')..ap..'%',444,17)a.bar(h+64,c(false,'Approval'),M,100)a.text(16,h+104,c(false,'Care ')..l.d.care..c(false,' · Clean ')..l.d.clean..c(false,' · Safety ')..l.d.safe,444,17)
h=h+142
if k.lastActionMsg then h=a.wrap(k.lastActionMsg,h+2,444,22,3)+6 end
else
a.card(8,h,464,62)a.bold(16,h+8,c(false,'Mayor: ')..O.mayor(l),444,20)a.text(16,h+36,c(false,'Only staff and the mayor see the budget.'),444,16)
h=h+70
if k.lastActionMsg then h=a.wrap(k.lastActionMsg,h+2,444,22,3)+6 end
end
a.bar(h+4,bm<0 and c(false,'A bad name')or c(false,'Your fame'),math.abs(bm),100)a.bar(h+40,c(false,'Votes for you'),db,100)
h=h+84
a.btn(8,h,464,58,c(false,'Speak in the square · 2 h, 10 energy'),function()local z,o=k.giveSpeech(e);a.err=not z and o or nil
end)a.btn(8,h+66,464,58,c(false,'Leaflets and press · $')..(18+l.class*8)..c(false,' · +12 fame'),function()
local z,o=k.runCampaignAds(e);a.err=not z and o or nil
end)local aZ=a.Mayor and a.Mayor.camp
if aZ and aZ.cid==e then
a.bold(16,h+136,c(false,'You are a candidate. Days to the vote: ')..q(0,aZ.day-(a.elapsed or 0)),448,20)
a.text(16,h+164,c(false,'Speak, print leaflets, wait for the debate.'),448,17)else
a.btn(8,h+132,464,58,c(false,'Run for mayor · deposit ')..a.dollars(a.Mayor.deposit(e)),function()
a.confirm(c(false,'Run for mayor?'),c(false,'The campaign lasts 4 weeks and you must be in town on election day. Polls give you about ')..db..c(false,'%, you need 51%. If you win, you leave your job.'),function()
local z,o=a.Mayor.nominate(e);a.err=not z and o or nil
end,c(false,'Run'))end)end
if not cZ then
a.btn(8,h+198,464,52,c(false,'Town Hall vacancies'),function()a.open('jobs',3)end)end
if not(aZ and aZ.cid==e)then
local aK=h+256
a.bold(16,aK,c(false,'What a candidate needs'),448,18);aK=aK+25
for x,g in ipairs(a.Mayor.checks(e))do if aK<664 then a.text(16,aK,(g[2]and'+ 'or'- ')..g[1],448,17);aK=aK+22 end end
end
a.bottom(a.go('place'))end
function k.pack()
local b1,cv,cu,bG={},{},{},{}for e,V in pairs(k.fame)do if V~=0 then b1[#b1+1]=e..':'..V end end
for e,V in pairs(k.cityTax)do cv[#cv+1]=e..':'..V end
for e,V in pairs(k.treasury)do cu[#cu+1]=e..':'..V end
for e,V in pairs(k.approval)do bG[#bG+1]=e..':'..V end
return table.concat({k.mayorCid,k.termWeeksLeft,table.concat(b1,','),table.concat(cv,','),table.concat(cu,','),table.concat(bG,',')},'|')end
function k.unpack(Z)k.fame,k.cityTax,k.treasury,k.approval={},{},{},{}
k.mayorCid,k.termWeeksLeft,k.lastActionMsg=0,0,nil
k.acts,k.lastDecree={},{}k.lastSpeechDay,k.lastAdsDay,k.lastRunDay=-9,-9,-999
if not Z or Z==''then return end
local d={}for v in(Z..'|'):gmatch('([^|]*)|')do d[#d+1]=v end
k.mayorCid=tonumber(d[1])or 0
k.termWeeksLeft=tonumber(d[2])or 0
local function bp(ff,d8)for aj in(ff or''):gmatch('[^,]+')do
local B,V=aj:match('^(%d+):([%-%d]+)$')if B then d8[tonumber(B)]=tonumber(V)end
end
end
bp(d[3],k.fame);bp(d[4],k.cityTax)
bp(d[5],k.treasury);bp(d[6],k.approval)end
a.Politics=k
n.reg('politics',{getFame=k.getFame,addFame=k.addFame,changeApproval=k.changeApproval,mayorSalary=k.mayorSalary,runForMayor=k.runForMayor,
week_end=fc,city_mod=dL,extra=function()return{sp=k.lastSpeechDay,ad=k.lastAdsDay,run=k.lastRunDay,acts=k.acts,dec=k.lastDecree}end,setExtra=function(v)k.lastSpeechDay,k.lastAdsDay,k.lastRunDay=v.sp or-9,v.ad or-9,v.run or-999
k.acts,k.lastDecree=v.acts or{},v.dec or{}if next(k.acts)and#m.Cities()>0 then O.refresh()end
end,pack=k.pack,unpack=k.unpack,deal_cards=function(Q)if k.mayorCid>0 then
local e=k.mayorCid
local l=m.Cities()[e]
local x,U,M=k.ensureCityGov(e)Q[#Q+1]={c(false,'Mayor ')..(l and m.title(l)or'?')..': '..c(false,'treas ')..a.dollars(U)..' · '..M..'%',a.go('politics')}end
end,screens={mayor=cL,politics=cL},
})
end
do
local a=n.V
local D,y,q,G,I=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,as,ay,aT=a.L,a.esc,a.unesc,a.roll
local m,O,W,L,cz=a.World,a.Civic,a.Know,a.Hero,a.Store
local function ax(v)return D(v*100+0.5)/100 end
local j={course=nil,recovery=nil,loans={},legalCase=nil,prisonDays=0,bioSaved=false,lastSelfStudyDay=-1,bond=nil,charityDay=-99,}function j.countryLaw(aE)aE=aE or 1
local co=(a.seed or 1)+aE*97
local dD=(co%3)
local dU=(co%4==0)local dQ=I(4+(co%6)+(a.year>=1970 and 1 or 0),2,10)return{country=aE,betRule=dD,debtArrest=dU,courtIndep=dQ,}end
function j.localClinicState(e)local l=m.Cities()[e]if not l or l.ghost then return'none',c(false,'No clinic in settlement')end
local eu=W.visited[e]or W.get(e,'clinic')if not eu and m.S(a.hero)~=e and not a.debug then
return'unknown',c(false,'Not checked yet (ask locals or call)')end
local dg=l.services and l.services[3]
if not dg then return'none',c(false,'No hospital here')end
if dg.open<=0 then return'closed',c(false,'Local hospital is closed')end
local e3=(l.d.care<=2)and(aT(e*13,(a.elapsed or 0)+77,100)<=45)if e3 then return'full',c(false,'Hospital open, but no beds today')end
return'open',c(false,'Admissions open (doctor on duty)')end
function j.findNearestClinics()local E={}local b5,b6=m.xy(a.hero)for e,g in ipairs(m.Cities())do
if not g.ghost and g.services and g.services[3]and g.services[3].open>0 then
local bS,bT=m.xy(g.cells[1])local dY=math.abs(b5-bS)+math.abs(b6-bT)local cp=m.routeSteps(g.cells[1])local J=m.routeCost(g.cells[1])E[#E+1]={cid=e,city=g,dist=dY,steps=cp,cost=J,hex=g.cells[1]}end
end
table.sort(E,function(u,t)return(u.cost or 9999)<(t.cost or 9999)end)
return E
end
function j.visitClinic(e)local d=a.person;local F,K=j.localClinicState(e)if F~='open'then return false,K end
local am=6+(d.illness or 0)*4
if d.cash<am then return false,c(false,'Visit costs ')..a.dollars(am)end
if j.visitDay==a.elapsed then return false,c(false,'The doctor has already seen you today.')end
if not a.Week.spend(120)then return false,a.err end
return n.tx(function()j.visitDay=a.elapsed
d.cash=d.cash-am
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
L.heal(d,12)j.recovery={daysLeft=3+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+4,
cid=e,}W.record(e,'clinic',c(false,'Visit $')..am,c(false,'clinic'),true)return true
end)end
function j.charityVisit(e)local d=a.person;local F,K=j.localClinicState(e)if F~='open'then return false,K end
if(a.elapsed or 0)-j.charityDay<7 then return false,c(false,'The free queue is once a week.')end
if not a.Week.spend(300)then return false,a.err end
return n.tx(function()j.charityDay=a.elapsed or 0
if(d.illness or 0)>=2 then d.illness=d.illness-1 end
L.heal(d,5)j.recovery={daysLeft=6+(d.illness or 0)*2,followupDay=(a.elapsed or 0)+7,cid=e}
return true
end)end
function j.availableCourse(e,ef)local d=a.person;local l=m.Cities()[e]if not l or l.ghost then return nil end
local an=ef or((d and d.edu or 1)+1)if an>4 then return nil end
if an==2 then
if(l.services and l.services[1]and l.services[1].open>0)or(l.class or 1)>=2 and not a.Works.lacks(e,1)then
return{targetEdu=2,name=c(false,'Evening school (certificate)'),classes=8,fee=18}end
elseif an==3 then
if(l.class or 1)>=2 then
return{targetEdu=3,name=c(false,'Trade & technical college'),classes=12,fee=42}
elseif(a.year or 1932)>=1978 and(l.services and l.services[10]and l.services[10].open>0)then
return{targetEdu=3,name=c(false,'Correspondence college'),classes=14,fee=46}end
elseif an==4 then
if l.services and l.services[2]and l.services[2].open>0 then
return{targetEdu=4,name=c(false,'State University degree'),classes=18,fee=95}elseif(a.year or 1932)>=1998 and(l.power or 0)>=65 and(l.class or 1)>=2 then
return{targetEdu=4,name=c(false,'Online university (>=1998)'),classes=20,fee=85}
end
end
return nil
end
function j.findNearestSchools(eH)local E={}local b5,b6=m.xy(a.hero)local dS=m.S(a.hero)for e,g in ipairs(m.Cities())do
if e~=dS and not g.ghost then
local A=j.availableCourse(e,eH)if A then
local bS,bT=m.xy(g.cells[1])
local cJ=math.abs(b5-bS)+math.abs(b6-bT)local cp=m.routeSteps(g.cells[1])local J=m.routeCost(g.cells[1])local cS=(g.services and g.services[2]and g.services[2].open>0)and true or false
local ft=(a.Items and a.Items.weeklyRoomRent and a.Items.weeklyRoomRent(g))or 8
local cM=O and O.econState and O.econState(g)E[#E+1]={cid=e,city=g,hex=g.cells[1],distKm=q(5,cJ*5),steps=cp,sortKey=(J or(cJ*12))-(cS and 8 or 0),crs=A,hasUni=cS,wkRent=ft,econTag=cM and cM.tag or'',}end
end
end
table.sort(E,function(u,t)return u.sortKey<t.sortKey end)return E
end
function j.enroll(A,be)local d=a.person
if not A or j.course then return false end
if be then
if not(a.Jobs and a.Jobs.current)then return false,c(false,'Employer required')end
elseif d.cash<A.fee then
return false,c(false,'Tuition needed: ')..a.dollars(A.fee)end
return n.tx(function()if not be then d.cash=d.cash-A.fee end
local es=q(0,(d.stats and d.stats[4]or 5)-5)local a9=q(4,A.classes-es)
j.course={targetEdu=A.targetEdu,cid=m.S(a.hero)or 1,name=A.name,classesNeed=a9,classesDone=0,missed=0,sponsored=be and true or false,bondWeeks=be and 8 or 0,fee=A.fee,}if be then j.bond={weeks=8,fee=A.fee}end
return true
end)end
function j.onJobQuit()local t,d=j.bond,a.person
if not t or not d then return end
local al=q(1,G(t.fee*t.weeks/8))local bx=y(d.cash,al)d.cash=d.cash-bx;d.rentDebt=d.rentDebt or 0
j.bond=nil
if j.course then j.course.sponsored=false end
a.log(c(false,'Study'),c(false,'Tuition bond broken: paid back $'..bx..'.'))end
local function cQ(A,p)local d=a.person
d.edu=q(d.edu or 1,A.targetEdu)if d.stats then
a.Odds.grow(4,100);a.Odds.read(15);a.Odds.xp(50)
if A.targetEdu>=4 then a.Odds.grow(6,100)end
end
j.course=nil
local K=c(false,'Graduated: ')..A.name..c(false,'. Intellect ')..d.stats[4]..'/10.'a.log(c(false,'Diploma'),K)if p then p.stopReason=K else a.err=K end
end
function j.accrueLoanDays(s,bk)if not s or s.principal<=0 or bk<=0 then return 0 end
local cA=ax(s.principal*s.rate*bk/365.0)s.accruedInt=ax((s.accruedInt or 0)+cA)return cA
end
function j.payLoan(s,aC)local d=a.person
if s then aC=y(aC,ax((s.principal or 0)+(s.accruedInt or 0)))end
if not s or not d or aC<=0 or d.cash<math.ceil(aC)then return false end
return n.tx(function()local dI=math.ceil(aC)d.cash=d.cash-dI
local c9=y(s.accruedInt or 0,aC)
s.accruedInt=ax((s.accruedInt or 0)-c9)local eV=ax(aC-c9)s.principal=q(0,ax(s.principal-eV))s.stage=0
s.nextDueDay=(a.elapsed or 0)+7
return true
end)end
function j.creditLimit()local at=a.Jobs and a.Jobs.current and a.Jobs.current.weeklyPay or 0
at=at+(a.Politics and a.Politics.mayorSalary and a.Politics.mayorSalary()or 0)for x,b in ipairs(a.Biz and a.Biz.firms or{})do if not b.illegal then at=at+q(0,b.lastProfit or 0)end end
local au=D(at*8/10)*10
if a.person.traits and a.person.traits.record then au=D(au/20)*10 end
if a.Items and next(a.Items.ownedHome)~=nil then au=q(1000,au)end
return au
end
function j.garnish(bb)local cr=0
for x,s in ipairs(j.loans)do
if s.principal>0 and(s.stage or 0)>=3 then
local v=y(D(bb/4),math.ceil(s.principal+s.accruedInt))
if v>0 then
local C=y(s.accruedInt,v)s.accruedInt=ax(s.accruedInt-C)s.principal=q(0,ax(s.principal-(v-C)))cr=cr+v
end
break
end
end
return cr
end
function j.takeLoan(ao,e5,fq,ag,en)local d=a.person;local e=m.S(a.hero);local l=m.city(a.hero)
if not d or not e or not l or l.ghost then return false,c(false,'Need a town bank')end
local cR=(a.Jobs and a.Jobs.current~=nil)or(a.Biz and a.Biz.firms and#a.Biz.firms>0)local em=a.Items and next(a.Items.ownedHome)~=nil
for B=#j.loans,1,-1 do if j.loans[B].principal<=0 then table.remove(j.loans,B)end end
for x,S in ipairs(j.loans)do
if S.kind==(ag or'general')then return false,c(false,'You already have such a loan. Pay it off first.')end
end
if ag=='student'then
if not en and not cR then
return false,c(false,'Student loan requires guarantor (trust 60+) or income')end
elseif not cR and not em then
return false,c(false,'Bank requires verified income or owned property')
end
if ag~='student'and ag~='family'and ao>j.creditLimit()then
return false,c(false,'The bank offers at most ')..a.dollars(j.creditLimit())end
return n.tx(function()local R=1
for x,S in ipairs(j.loans)do R=q(R,S.id+1)end
local s={id=R,country=l.country,principal=ax(ao),rate=e5,accruedInt=0.0,weeklyPay=fq,nextDueDay=(a.elapsed or 0)+7,stage=0,kind=ag or'general',}j.loans[#j.loans+1]=s
d.cash=d.cash+D(ao)return true,s
end)
end
function j.arrestChance(bP,dB)local e7=bP and bP.d and bP.d.safe or 5
local T=a.Odds and a.person and a.person.stats and(a.Odds.s(4)-5)*3+(a.Odds.s(6)-5)*2+(a.Odds.s(3)-5)*2 or 0
return I((dB or 18)+e7*6-T,5,95)end
function j.mercy(w)return a.Odds.calc(6,{{k=4,w=3},{k=5,w=3},{D(a.Odds.fame(w.cid)/5),{false,'your name'}},{w.hasLawyer and 22 or 0,{false,'the lawyer'}},{a.Odds.has('law')and 15 or 0,{false,'knowing the law'}},{-7*y(4,a.Prison and a.Prison.terms or 0),{false,'earlier terms'}}},2,75)
end
function j.openCase(e,bj,cP,aB,bk)if a.Prison then aB=y(120,G(aB*(1+0.25*y(4,a.Prison.terms))))end
local bc=a.person;if bc and(bc.probation or 0)>(a.elapsed or 0)then aB=y(120,aB+10);bc.probation=nil end
if a.Mayor then a.Mayor.onCase(bj,aB)end
local l=m.Cities()[e]local cI=l and l.country or 1
local w=j.legalCase
if w and w.country==cI then
if not w.charge:find(bj,1,true)then w.charge=w.charge..', '..a.lower(bj)end
w.fine=w.fine+cP
w.prisonDays=y(120,q(w.prisonDays,aB)+D(y(w.prisonDays,aB)/2))return w
end
j.legalCase={country=cI,cid=e,charge=bj,dueDay=(a.elapsed or 0)+(bk or 3),fine=cP,prisonDays=aB,hasLawyer=false}return j.legalCase
end
function j.commitTheft()local e=m.S(a.hero);local l=m.city(a.hero);local d=a.person
if not e or not l or l.ghost or not d then return false end
if d.energy<20 then return false,c(false,'You need at least 20 energy.')end
if not a.Week.spend(120)then return false,a.err end
return n.tx(function()d.energy=d.energy-10
local a5=12+l.class*8
local bO=j.arrestChance(l,20)local Y=a.rollHero(100)if Y<=bO then
j.openCase(e,c(false,'Theft'),a5*2,14,3)for x,g in ipairs(W.contacts)do if g.cid==e then g.trust=q(0,g.trust-18)end end
return false,c(false,'Detained! Court hearing scheduled in 3 days.')else
d.cash=d.cash+a5
d.stress=I((d.stress or 0)+8,0,100)return true,c(false,'Stolen $')..a5
end
end)end
local cy={
hunger={false,'Died of hunger'},illness={false,'Died of illness'},exhaustion={false,'Health gave out'},age={false,'Died of old age'},violence={false,'Killed on a dangerous job'},road={false,'Died on the road'},
heart={false,'Died of a heart attack'},tb={false,'Died of tuberculosis'},ulcer={false,'Died of an ulcer'},tumor={false,'Died of a tumour'},sugar={false,'Died of diabetes'},side={false,'Died of appendicitis'},
work={false,'Killed at work'},crash={false,'Killed in a crash'},crime={false,'Killed by robbers'},luck={false,'Killed by absurd chance'},fire={false,'Killed by a gas blast'},river={false,'Died saving a child'},
food={false,'Poisoned by mushrooms'},rabies={false,'Died of rabies'},fall={false,'Fell off a roof'},bone={false,'Choked on a fish bone'},}function j.epitaph()local d=a.person
local g=cy[d.deathCause or'exhaustion']or cy.exhaustion
local b4=c(g[1],g[2])if a.ru and d.sex==2 then b4=b4:gsub('^Умер([ ,])','Умерла%1'):gsub('^Погиб ','Погибла ')end
return b4..', '..m.shortPlace(a.hero)..', '..L.age(d)..c(false,' y')
end
function j.lifeSummary()local d=a.person
local E={}local b3,aL=0,nil
b3=a.Items and#a.Items.allProps()or 0
for x,g in ipairs(W.contacts)do if not aL or(g.trust or 0)>aL.trust then aL=g end end
E[#E+1]=c(false,'Lived in the game: ')..D((a.elapsed or 0)/365)..c(false,' y ')..((a.elapsed or 0)%365)..c(false,' d. Weeks worked: ')..(d.weeksExp or 0)..c(false,'.')
E[#E+1]=c(false,'Left behind: ')..a.dollars(d.cash)..(b3>0 and(c(false,', houses: ')..b3)or'')..((a.Biz and#a.Biz.firms>0)and(c(false,', firms: ')..#a.Biz.firms)or'')..'.'local di,bq=0,0
for B,V in pairs(d.crafts or{})do if V>bq then di,bq=B,V end end
if bq>0 then E[#E+1]=c(false,'Best craft: ')..L.craftName(di)..' '..bq..'/100.'end
if aL and aL.trust>=30 then E[#E+1]=c(false,'Remembered by: ')..aL.name..'.'end
if a.Past then
local aX={}for C=2,#a.Past.life do local bY=a.Past.life[C];if bY[4]then aX[#aX+1]=bY[2]..': '..bY[3]end end
for C=q(1,#aX-2),#aX do E[#E+1]=aX[C]end
end
if a.Story and a.Story.epitaphLine then local T=a.Story.epitaphLine();if T then E[#E+1]=T end end
return E
end
function j.checkDeathBio()local d=a.person
if d and not d.alive and not j.bioSaved then
j.bioSaved=true
if a.Jobs and a.Jobs.current then a.Jobs.current=nil;d.job=nil end
local fz=L.birthYear(d)..'–'..a.year
local cN=j.epitaph()local aO=table.concat(L.bioLines(d),'\n')..'\n'..table.concat(j.lifeSummary(),'\n')..'\n'..cN
if cz then cz.saveCompletedBio(d.name,fz,cN,aO)end
a.dirty=true
a.screen='bio_end'end
end
local function eS(d,p)if j.recovery then
j.recovery.daysLeft=j.recovery.daysLeft-1
L.heal(d,3)if j.recovery.daysLeft<=0 then
d.illness=0
j.recovery=nil
end
end
local A=j.course
local dl=a.weekday()if A and dl>=2 and dl<=4 and j.prisonDays<=0 then
if(a.hour or 16)<18 and d.energy>=14 and m.S(a.hero)==A.cid then
d.energy=q(0,d.energy-10)A.classesDone=A.classesDone+1
if A.classesDone>=A.classesNeed then cQ(A,p)end
else
A.missed=(A.missed or 0)+1
end
end
local bR=m.C(a.hero)for x,s in ipairs(j.loans)do
if s.principal>0 then
j.accrueLoanDays(s,1)if(a.elapsed or 0)>=s.nextDueDay then
s.nextDueDay=(a.elapsed or 0)+7
if d.cash>=s.weeklyPay then
j.payLoan(s,y(s.principal+s.accruedInt,s.weeklyPay))
else
local aQ=bR==s.country
s.stage=(s.stage or 0)+1
if s.stage==1 and p then
p.stopReason=c(false,'Loan payment overdue: $')..s.weeklyPay..'.'elseif s.stage==3 and p then
p.stopReason=c(false,'The bank will take a quarter of your wages.')
elseif s.stage==4 and p then
p.stopReason=c(false,'Court debt judgment issued')elseif s.stage>=5 and aQ and s.kind~='family'and j.countryLaw(s.country).debtArrest and j.prisonDays==0 then
j.prisonDays=7;s.stage=2
if a.Prison then a.Prison.enter(7)end
if p then p.stopReason=c(false,'Detained for defying court debt order (7d)')end
end
end
end
end
end
local w=j.legalCase
if w and not w.absent and bR~=w.country and(a.elapsed or 0)>=w.dueDay+30 then
w.absent=true;w.prisonDays=y(120,w.prisonDays+7);w.fine=D(w.fine*1.5)if p then p.stopReason=c(false,'Tried in absence: a harsher sentence waits if you return.')end
end
if w and(a.elapsed or 0)>=w.dueDay and bR==w.country and j.prisonDays<=0 then
local aP=j.countryLaw(w.country)if a.Odds.hit((j.mercy(w)))then
j.legalCase=nil;a.Odds.xp(6)a.log(c(false,'Court'),c(false,'Acquitted: ')..w.charge..'.')if p then p.stopReason=c(false,'The court acquitted you. The judge asked you to keep out of his sight.')end
elseif not(d.probation)and(a.Prison and a.Prison.terms or 0)==0 and w.prisonDays<=30 and not(d.traits and d.traits.record)and d.cash<w.fine then
j.legalCase=nil;d.probation=(a.elapsed or 0)+180
a.log(c(false,'Court'),c(false,'A suspended sentence for half a year: ')..w.charge..'.')
if p then p.stopReason=c(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.')end
elseif w.hasLawyer and aT(w.cid,a.elapsed or 1,10)<=aP.courtIndep then
local bx=y(d.cash,D(w.fine*0.5))d.cash=d.cash-bx
j.legalCase=nil
if p then p.stopReason=c(false,'Lawyer secured a fine instead of prison!')end
elseif d.cash>=w.fine and w.prisonDays<=14 then
d.cash=d.cash-w.fine
j.legalCase=nil
if p then p.stopReason=c(false,'Court collected fine of $'..w.fine)end
else
j.prisonDays=w.prisonDays;j.servedDays=0
d.traits=d.traits or{};d.traits.record=true
j.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
if a.Prison then a.Prison.enter(j.prisonDays)end
if p then p.stopReason=c(false,'Court sentence: '..j.prisonDays..' days in prison')end
end
end
if j.prisonDays>0 then
j.prisonDays=j.prisonDays-1
j.servedDays=(j.servedDays or 0)+1
d.stress=I((d.stress or 0)+2,0,100)if j.prisonDays==0 then
a.log(c(false,'Court'),c(false,'Sentence served, you are free.'))
if p then p.stopReason=c(false,'Sentence served, you are free.')end
end
end
j.checkDeathBio()end
local function d5()local d=a.person;local e=m.S(a.hero)a.header(c(false,'Getting treated'),c(false,'Health ')..d.health..'/100 · '..L.illName(d.illness)..(j.recovery and(c(false,' · recovering, ')..j.recovery.daysLeft..c(false,' d'))or''))
local h=72
if(d.meds or 0)>0 and(d.illness or 0)>0 then
a.btn(8,h,464,56,c(false,'Take your medicine (have ')..d.meds..')',function()n.tx(function()d.meds=d.meds-1;d.illness=q(0,d.illness-1);L.heal(d,6)end)end)h=h+64
end
if e then
local F,K=j.localClinicState(e)a.bold(16,h+4,m.title(m.Cities()[e])..': '..K,448,18)h=h+34
if F=='open'then
local am=6+(d.illness or 0)*4
a.btn(8,h,228,60,c(false,'See a doctor · 2 h · $')..am,function()local z,o=j.visitClinic(e);a.err=z and c(false,'The doctor examined you and prescribed treatment.')or o
end)a.btn(244,h,228,60,c(false,'Free queue · 5 h'),function()local z,o=j.charityVisit(e);a.err=z and c(false,'You were seen for free. Recovery will be slower.')or o
end)h=h+70
end
end
a.line(14,h,466,h)a.bold(16,h+8,c(false,'Other hospitals nearby'),448,18)h=h+36
local N=j.findNearestClinics()local ah=0
for x,_ in ipairs(N)do
if _.cid~=e and ah<4 and h+76<=684 then
ah=ah+1
local ea=_.cost and L.stepEnergy(d,_.cost)or 999
local bU=(d.illness or 0)>=2 or d.health<=35 or ea>d.energy
a.card(8,h,464,72)a.bold(16,h+8,m.title(_.city),310,19)a.text(16,h+38,(_.steps and(c(false,'on foot, steps: ').._.steps)or c(false,'by transport only'))..(bU and c(false,' · walking is risky')or''),316,17)
a.btn(334,h+10,130,52,bU and c(false,'Tickets')or c(false,'Route'),function()a.sel=_.hex
if bU and e then a.open('transit',1)else a.screen='trip'end
end)h=h+80
end
end
if ah==0 then a.text(16,h,c(false,'No other open hospitals are known.'),448,18)end
a.bottom(a.go(e and'place'or'hero'))end
local function eX(Y)return string.format('%.1f%%',Y*100)end
local function d6()local d=a.person;local e=m.S(a.hero);local l=m.city(a.hero)if e and l and l.ghost then e=nil end
a.header(c(false,'Study, bank and law'))
a.tabs({c(false,'Study'),c(false,'Bank'),c(false,'Law')})if a.filter==1 then
local eK=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,c(false,'Education: ')..eK[d.edu or 1]..' ('..(d.edu or 1)..c(false,' of 4) · intellect ')..(d.stats and d.stats[4]or 5),448,18)
local h=240
if j.course then
local g=j.course
local aY=m.Cities()[g.cid]local de=(e==g.cid)a.bold(16,h,g.name..(aY and(' · '..m.title(aY))or''),448,19)a.bar(h+30,c(false,'Lessons'),g.classesDone,g.classesNeed)h=a.wrap(de and c(false,'Classes run Tue, Wed and Thu evenings if you are in town with 14 energy. Missed: ')..g.missed..'.'
or c(false,'You left the study town: classes are missed. Missed: ')..g.missed..'.',h+72,444,24)+8
if de then
a.btn(8,h,464,58,c(false,'Study alone · 2 h, 16 energy · +1 lesson'),function()
if j.lastSelfStudyDay==a.elapsed then a.err=c(false,'You have already studied today.');return end
if d.energy<24 then a.err=c(false,'You need at least 24 energy.');return end
if not a.Week.spend(120)then return end
j.lastSelfStudyDay=a.elapsed or 0
d.energy=q(0,d.energy-16)g.classesDone=g.classesDone+1
if g.classesDone>=g.classesNeed then cQ(g)end
end)elseif e and j.availableCourse(e,g.targetEdu)then
a.btn(8,h,464,58,c(false,'Transfer here · $12'),function()
if d.cash<12 then a.err=c(false,'You need $12.');return end
n.tx(function()d.cash=d.cash-12;g.cid=e end)end)elseif aY then
a.btn(8,h,464,58,c(false,'Way back: ')..m.title(aY),function()a.sel=aY.cells[1];a.screen='trip'end)
end
a.btn(8,h+66,464,54,c(false,'Drop out'),function()a.confirm(c(false,'Drop out?'),c(false,'Finished lessons and the fee are lost.'),function()n.tx(function()j.course=nil end)end,c(false,'Drop out'))
end)if j.bond then a.wrap(c(false,'Your employer paid: work ')..j.bond.weeks..c(false,' more weeks or return part of the fee.'),h+134,444,24)end
elseif(d.edu or 1)>=4 then
h=a.wrap(c(false,'You have a degree. Doctors, lawyers, scientists and bankers are open to you.'),h,444,26)+10
if e and l.services and l.services[2]and l.services[2].open>0 then
a.btn(8,h,464,60,c(false,'University seminar · $35, 3 h, 16 energy'),function()if j.lastSelfStudyDay==a.elapsed then a.err=c(false,'Enough science for today.');return end
if d.cash<35 or d.energy<20 then a.err=c(false,'You need $35 and 20 energy.');return end
if not a.Week.spend(180)then return end
j.lastSelfStudyDay=a.elapsed
d.cash=d.cash-35;d.energy=d.energy-16
L.gainCraft(d,13,5);L.gainCraft(d,14,3)end)end
else
local an=(d.edu or 1)+1
local A=e and j.availableCourse(e,an)if A then
a.bold(16,h,A.name,448,20)h=a.wrap(c(false,'Lessons: ')..A.classes..c(false,', evenings on Tue, Wed and Thu. Fits with a job. The diploma adds +1 intellect.'),h+30,444,24)+8
a.btn(8,h,464,60,c(false,'Enroll and pay · $')..A.fee,function()local z,o=j.enroll(A,false);a.err=not z and o or nil
end)h=h+68
if a.Jobs and a.Jobs.current then
a.btn(8,h,464,60,c(false,'Let the employer pay · 8 weeks bond'),function()
local z,o=j.enroll(A,true);a.err=not z and o or nil
end)h=h+68
end
elseif e then
h=a.wrap((an==4 and c(false,'A university')or an==3 and c(false,'A college')or c(false,'A school'))..c(false,' is not available here.'),h,444,26)+4
end
local aQ=j.findNearestSchools(A and 4 or an)if not(A and an==4)and#aQ>0 then
a.bold(16,h+6,A and c(false,'Where the university is:')or c(false,'Nearest towns that teach it:'),448,18)
h=h+34
for C=1,y(4,#aQ)do
if h+72<=772 then
local T=aQ[C]a.card(8,h,464,70)a.bold(16,h+8,m.title(T.city)..' · ~'..T.distKm..c(false,' km'),320,19)a.text(16,h+38,c(false,'fee $')..T.crs.fee..c(false,' · room $')..T.wkRent..c(false,'/wk · ')..T.econTag,320,17)
a.btn(340,h+9,124,52,c(false,'Route'),function()a.sel=T.hex;a.screen='trip'end)h=h+78
end
end
elseif not A and#aQ==0 then
a.wrap(c(false,'Nobody teaches it nearby. Try later: schools open and close.'),h+8,444,24)
end
end
elseif a.filter==2 then
local h=208
local cC=false
for x,s in ipairs(j.loans)do
if s.principal>0 and h<480 then
cC=true
local cs=s.principal+s.accruedInt
a.card(8,h,464,112)a.bold(16,h+6,(s.kind=='family'and c(false,'Family debt')or s.kind=='student'and c(false,'Student loan')or c(false,'Loan'))..' · '..string.format('$%.2f',cs),444,20)
local fb=({[0]=c(false,'on time'),c(false,'overdue'),c(false,'second notice'),c(false,'wage garnishment'),c(false,'court order')})[y(4,s.stage or 0)]a.text(16,h+34,eX(s.rate)..c(false,' a year · $')..s.weeklyPay..c(false,'/wk · ')..fb,444,17)
a.btn(14,h+60,224,46,c(false,'Pay $25'),function()if not j.payLoan(s,25)then a.err=c(false,'Not enough money.')end
end)a.btn(242,h+60,224,46,c(false,'Pay off'),function()if not j.payLoan(s,cs)then a.err=c(false,'You need ')..a.dollars(math.ceil(cs))end
end)h=h+120
end
end
if not cC then a.text(16,h+4,c(false,'You have no loans.'),448,18);h=h+32 end
if e then
local au=j.creditLimit()h=a.wrap(au>0 and c(false,'The bank offers up to ')..a.dollars(au)..c(false,' at 10.4% a year.')
or c(false,'Without a job, business or house only a student loan is possible.'),h+4,444,24)+8
local v=8
for x,aa in ipairs({100,400,1000})do
if aa<=au then
a.btn(v,h,149,60,'$'..aa,function()local bg=math.ceil(aa*0.025)
a.confirm(c(false,'Take a loan of $')..aa..'?',c(false,'Payment $')..bg..c(false,' a week, 10.4% a year. After three missed payments the bank takes a quarter of your wages.'),function()
local z,o=j.takeLoan(aa,0.104,bg,'general',false);a.err=not z and o or nil
end,c(false,'Take it'))end)v=v+157
end
end
if v>8 then h=h+70 end
a.btn(8,h,464,60,c(false,'Student loan $120 · 7.5% · $8 a week'),function()
local aA=false
for x,g in ipairs(W.contacts)do if(g.trust or 0)>=60 then aA=true end end
local z,o=j.takeLoan(120,0.075,8,'student',aA);a.err=not z and o or nil
end)else
a.text(16,h+8,c(false,'Banks are only in towns.'),448,18)end
else
local aP=j.countryLaw(m.C(a.hero))local h=210
a.bold(16,h,m.title(m.Countries()[m.C(a.hero)]or{})or'',448,20)h=a.wrap((aP.betRule==0 and c(false,'Betting is allowed. ')or aP.betRule==1 and c(false,'Betting needs a licence. ')or c(false,'Betting is banned. '))
..(aP.debtArrest and c(false,'Debtors may be jailed for a week. ')or c(false,'No jail for debts. '))..(aP.courtIndep>=7 and c(false,'Courts are independent and a lawyer often helps.')or c(false,'Courts are not independent; a lawyer helps little.')),h+30,444,24)+10
if j.legalCase then
local w=j.legalCase
a.card(8,h,464,92)a.bold(16,h+8,c(false,'Case: ')..w.charge,444,19)local cK=w.dueDay-(a.elapsed or 0)a.text(16,h+36,c(false,'fine $')..w.fine..c(false,' or up to ')..w.prisonDays..c(false,' days in jail'),444,17)
a.text(16,h+60,cK>0 and(c(false,'hearing in ')..cK..c(false,' d'))or c(false,'the court is waiting'),444,17)h=h+100
if not w.hasLawyer then
a.btn(8,h,464,60,c(false,'Hire a lawyer · $35'),function()if d.cash<35 then a.err=c(false,'You need $35.');return end
n.tx(function()d.cash=d.cash-35;w.hasLawyer=true end)end)else a.text(16,h+6,c(false,'Your lawyer is preparing.'),448,18)end
h=h+66
local eD,eJ=j.mercy(w);a.text(16,h,c(false,'Acquittal: ')..eD..c(false,' of 100 · ')..a.Odds.why(eJ,2),448,15);h=h+24
end
if e then
a.btn(8,h,464,60,c(false,'Dark deeds'),a.go('street'))end
end
a.bottom(a.go(e and'place'or'deals'))end
local function d0()local d=a.person
if not d then a.screen='start';return end
a.header(c(false,'A life has ended'))
a.bold(16,92,d.name,448,30)a.text(16,134,L.birthYear(d)..'–'..a.year,448,22)local h=a.wrap((j.epitaph()..'.'):gsub('%.%.$','.')..(d.deathNote and' '..d.deathNote or''),172,444,26)+8
a.line(14,h,466,h);h=h+10
for x,T in ipairs(j.lifeSummary())do h=a.wrap(T,h,444,26)+8 end
local c0=L.bioLines(d)local cT=a.Family and#a.Family.heirs()or 0
for C=1,#c0 do if h<(cT>0 and 420 or 500)then h=a.wrap(c0[C],h,444,22,2)+6 end end
if cT>0 then a.btn(8,496,464,64,c(false,'Go on as your child'),a.go('heir'))end
a.btn(8,568,464,64,c(false,'Start a new life'),function()a.inGame=false;a.Guide.newGame()end)a.btn(8,640,464,58,c(false,'Hall of biographies'),function()a.inGame=false;a.open('roster',3)end)a.btn(8,706,464,58,c(false,'Main screen'),function()a.inGame=false;a.screen='start'end)
end
function j.pack()local g=j.course
local a3=g and table.concat({g.targetEdu,g.cid,as(g.name),g.classesNeed,g.classesDone,g.missed,g.sponsored and 1 or 0},':')or''local cb={}for x,S in ipairs(j.loans)do
cb[#cb+1]=table.concat({S.id,S.country,string.format('%.2f',S.principal),string.format('%.4f',S.rate),string.format('%.2f',S.accruedInt),S.weeklyPay,S.nextDueDay,S.stage,S.kind},':')
end
return j.prisonDays..'|'..a3..'|'..table.concat(cb,',')end
function j.unpack(Z)j.course,j.loans,j.legalCase,j.recovery,j.prisonDays,j.bioSaved=nil,{},nil,nil,0,false
j.bond,j.charityDay,j.lastSelfStudyDay,j.visitDay,j.servedDays=nil,-99,-1,nil,0
if not Z or Z==''then return end
local eY,a2,ez=Z:match('^(%d+)|([^|]*)|(.*)$')j.prisonDays=tonumber(eY)or 0
if a2 and a2~=''then
local dh,e,av,dN,dJ,cf,fa=a2:match('^(%d+):(%d+):([^:]*):(%d+):(%d+):(%d+):(%d+)$')if dh then
j.course={targetEdu=tonumber(dh),cid=tonumber(e),name=ay(av),classesNeed=tonumber(dN),classesDone=tonumber(dJ),missed=tonumber(cf),sponsored=fa=='1'}
end
end
for aj in(ez or''):gmatch('[^,]+')do
local R,dO,bc,e6,du,fu,eL,F,et=aj:match('^(%d+):(%d+):([%d%.]+):([%d%.]+):([%d%.]+):(%d+):(%d+):(%d+):([^:]+)$')if R then
j.loans[#j.loans+1]={id=tonumber(R),country=tonumber(dO),principal=tonumber(bc),rate=tonumber(e6),
accruedInt=tonumber(du),weeklyPay=tonumber(fu),nextDueDay=tonumber(eL),stage=tonumber(F),kind=et}end
end
end
a.EduLaw=j
n.reg('edu_law',{countryLaw=j.countryLaw,arrestChance=j.arrestChance,accrueLoanDays=j.accrueLoanDays,payLoan=j.payLoan,
checkDeathBio=j.checkDeathBio,day_step=eS,week_end=function()local t=j.bond
if t and a.Jobs and a.Jobs.current then
t.weeks=t.weeks-1
if t.weeks<=0 then j.bond=nil end
end
end,extra=function()local g=j.course
return{lc=j.legalCase,rec=j.recovery,bond=j.bond,ch=j.charityDay,st=j.lastSelfStudyDay,
v=j.visitDay,sd=j.servedDays,bio=j.bioSaved,fee=g and g.fee}end,setExtra=function(v)j.legalCase,j.recovery,j.bond=v.lc,v.rec,v.bond
j.charityDay,j.lastSelfStudyDay,j.visitDay,j.servedDays=v.ch or-99,v.st or-1,v.v,v.sd or 0
j.bioSaved=v.bio or false
if j.course then j.course.fee=v.fee or 40 end
end,pack=j.pack,unpack=j.unpack,deal_cards=function(Q)for x,S in ipairs(j.loans)do
if S.principal>0 then
Q[#Q+1]={string.format('%s: $%.2f (+$%.2f)',c(false,'Loan'),S.principal,S.accruedInt),function()a.open('edu_law',2)end}
break
end
end
if j.course then
Q[#Q+1]={c(false,'Course: ')..j.course.classesDone..'/'..j.course.classesNeed,function()a.open('edu_law',1)end}end
if j.legalCase then
Q[#Q+1]={c(false,'Court in ')..q(0,j.legalCase.dueDay-(a.elapsed or 0))..c(false,' d: ')..j.legalCase.charge,function()a.open('edu_law',3)end}
end
end,screens={clinic=d5,edu_law=d6,bio_end=d0,},})
end
do
local a=n.V
local D,y,q,G,I=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,as,ay=a.L,a.esc,a.unesc
local m,O=a.World,a.Civic
local P={{1,'Рыночный ларёк','Market stall',120,1,50,3,6,25,12,5,0,false},
{2,'Магазин','Retail shop',380,2,45,4,8,45,18,8,1,false},{3,'Мастерская','Craft workshop',420,3,30,5,9,35,14,9,2,false},{4,'Фабрика','Factory',1600,4,48,6,10,80,28,18,3,false},{5,'Промышленный завод','Industrial plant',4200,6,70,7,11,160,55,35,5,false},
{6,'Подпольный тотализатор','Underground bookie',160,2,35,2,7,18,0,6,1,true},{7,'Ростовщическая касса','Shadow loan office',260,2,45,2,8,22,0,8,1,true},{8,'Подпольный цех','Bootleg workshop',480,3,50,3,8,35,10,12,2,true},{9,'Универмаг','Department store',3200,2,45,4,8,130,40,28,6,false},
}local bF={{1,'Металлообработка','Metalworks','Чугун, прокат и медь','Cast iron, steel & copper',{'Кастрюли и посуда','Отопительные батареи','Инструмент и станки'},{'Cookware & pots','Heating radiators','Tools & machinery'},3,{[1]=true,[6]=true,[15]=true,[16]=true,[18]=true,[19]=true,[26]=true,[31]=true}},
{2,'Текстиль и кожа','Textiles & Leather','Хлопок, шерсть и кожа','Cotton, wool & hides',{'Постельное бельё','Верхняя одежда','Кожаная обувь и сумки'},{'Bed linen & cloth','Outerwear & suits','Leather boots & bags'},1,{[8]=true,[9]=true,[10]=true,[28]=true,[29]=true,[30]=true}},
{3,'Дерево и мебель','Wood & Paper','Круглый лес и доски','Timber & planks',{'Тара и доски','Домашняя мебель','Бумага и отделка'},{'Crates & lumber','Home furniture','Paper & joinery'},4,{[13]=true,[23]=true,[24]=true}},{4,'Пищевой комбинат','Food Processing',
'Зерно, рыба и мясо','Grain, fish & meat',{'Мука, хлеб и крупы','Консервы и колбасы','Кондитерская и напитки'},{'Bread & flour','Canned meat & fish','Confectionery & drinks'},8,{[17]=true,[22]=true,[25]=true}},{5,'Электротехника и авто','Electrics & Auto',
'Свинец, кабель и резина','Lead, cable & rubber',{'Аккумуляторы и батареи','Приборы и насосы','Автозапчасти и моторы'},{'Storage batteries','Pumps & appliances','Auto parts & engines'},6,{[2]=true,[4]=true,[7]=true,[11]=true,[12]=true,[14]=true,[20]=true,[21]=true,[27]=true,[32]=true,[33]=true}},
}local dn={[1]=1,[2]=5,[3]=1,[4]=5,[5]=1,[6]=1,[7]=5,[8]=2,[9]=2,[10]=2,[11]=5,[12]=5,[13]=3,[14]=5,[15]=1,[16]=1,[17]=4,[18]=1,[19]=1,[20]=5,[21]=5,[22]=4,[23]=3,[24]=3,[25]=4,[26]=1,[27]=5,[28]=2,[29]=2,[30]=5,[31]=1,[32]=5,[33]=5,
}local aq={{1,'Младший управляющий','Junior clerk',28,20,1.08,1.00,2,0.85},{2,'Начальник производства','Operations manager',64,44,0.96,1.08,3,0.50},{3,'Коммерческий директор','Executive director',92,76,0.85,1.22,5,0.25},}local dq={'Демпинг (сбыт+)','Рыночная цена','Премиум (маржа+)'}
local dp={'Discount (volume)','Market price','Premium (margin)'}local i={nextId=1,firms={},selIdx=1,chosenBranch=1,pendingEvent=nil,FORMATS=P,}function i.retail(b)return b.fmt<=2 or b.fmt==9 end
local function aD(b)return a.Plant and a.Plant.has(b)end
function i.branchDef(H)return bF[H or 1]or bF[1]end
function i.branchName(H)local t=i.branchDef(H);return c(t[2],t[3])end
function i.rawName(H)local t=i.branchDef(H);return c(t[4],t[5])end
function i.activeProductsLine(b)
if b.illegal then return c(false,'Shadow operations')end
if aD(b)then return a.Plant.line(b)end
local t=i.branchDef(b.prof or 1)local N=a.ru and t[6]or t[7]local fp=I(b.level or 1,1,3)local E={}for C=1,fp do E[#E+1]=N[C]end
return table.concat(E,' + ')
end
function i.nextWorkshopProduct(b)local t=i.branchDef(b.prof or 1)local N=a.ru and t[6]or t[7]local eO=(b.level or 1)+1
return N[eO]or c(false,'Line modernization')end
function i.optimalStaff(b)if aD(b)then return a.Plant.stats(b).slots end
local r=P[b.fmt]or P[1]return q(1,r[5]*(b.level or 1))end
function i.workerWeeklyWage(b)local l=m.Cities()[b.cid]return I(G((O.meanWeeklyWage(l)or 34)*0.58),14,38)end
function i.cityProducesBranch(e,H)local g=m.Cities()[e]
if not g or g.ghost then return false,nil end
local t=i.branchDef(H)if g.now>0 and g.items then
for B=1,y(3,#g.items)do
local aA=g.items[B]if t[9][aA]then return true,m.goods(aA)end
end
end
local _=g.cells[1]if H==1 and m.oreAt(_)then return true,c(false,'Local ore')end
if H==2 and(m.B(_)==3 or m.farmAt(_))then return true,c(false,'Local hides & cotton')end
if H==3 and m.B(_)==1 then return true,c(false,'Local timber')end
if H==4 and(m.farmAt(_)or m.B(_)==2)then return true,c(false,'Local farms')end
return false,nil
end
function i.scanSupplyChain(e,H)local ex,ew=i.cityProducesBranch(e,H)local cD,cE,bK=nil,nil,999
local cF=m.Cities()[e]if cF then
local fv,fx=m.xy(cF.cells[1])for cg,bu in ipairs(m.Cities())do
if cg~=e and not bu.ghost then
local z,ek=i.cityProducesBranch(cg,H)if z then
local fw,fy=m.xy(bu.cells[1])local r=math.abs(fv-fw)+math.abs(fx-fy)if r<bK then bK,cD,cE=r,cg,ek end
end
end
end
end
return{localOk=ex,localGood=ew,neighborCid=cD,neighborGood=cE,neighborDist=bK}
end
function i.effectiveSupplyCosts(b)local u,t,g=i.supplyBase(b)if aD(b)then u=q(1,G(u*a.Plant.stats(b).raw))end
return u,t,g
end
function i.supplyBase(b)local r=P[b.fmt]or P[1]if b.illegal then return b.unitCost,b.delivery,c(false,'Shadow channels')end
if(b.supplyMode or 0)==0 then return b.unitCost,b.delivery,c(false,'Standard wholesale')end
local bt=(b.mgrTier and aq[b.mgrTier])and aq[b.mgrTier][6]or 1.0
local ac=i.scanSupplyChain(b.cid,b.prof or 1)if b.supplyMode==1 then
if ac.localOk then
return q(1,G(r[7]*0.75*bt)),0,c(false,'Local raw (-25%)')else
return q(1,G(r[7]*1.25*bt)),b.delivery,c(false,'Middlemen (+25%)')end
else
if ac.neighborCid then
local bu=m.Cities()[ac.neighborCid]local eo=a.Transit and#a.Transit.vehicles>0
local dV=eo and q(2,G(ac.neighborDist*0.6))or q(5,G(ac.neighborDist*1.3))return q(1,G(r[7]*0.72*bt)),dV,c(false,'From ')..m.title(bu)else
return q(1,G(r[7]*1.18*bt)),b.delivery,c(false,'Distant supply')
end
end
end
function i.hasFirmIn(e)for x,b in ipairs(i.firms)do if b.cid==e and b.cond>0 then return true end end
return false
end
function i.raidRiskPct(b)if not b or not b.illegal or b.conserved or b.cond<=0 then return 0 end
return(a.Ward.raid(b))end
function i.listManagerCandidates(e)
local E={}for bC=1,3 do
local a8=aq[bC]local av=O.mayor({originId=e*19+bC*11})E[bC]={tier=bC,name=av,role=c(a8[2],a8[3]),exp=a8[4],salary=a8[5],maxShops=a8[8],}end
return E
end
function i.hireManager(b,a_)if not b then return false end
return n.tx(function()if not a_ then
b.hasManager=false;b.mgrTier=0;b.mgrName='';b.mgrPay=0
else
b.hasManager=true;b.mgrTier=a_.tier;b.mgrName=a_.name;b.mgrPay=a_.salary
a.log(c(false,'Staff'),c(false,'Hired manager '..a_.name))
end
return true
end)end
function i.openNew(e,af,er,dT,eg,bL)local d=a.person;local l=m.Cities()[e];local r=P[af]if not d or not l or l.ghost or not r then return false,c(false,'Unavailable')end
local cX=er or 0
local ct=r[4]+cX
if d.cash<ct then return false,c(false,'Need ')..a.dollars(ct)end
local dG=m.Countries()[l.country].rate or 5
local b7=r[13]and not eg
local H=bL or i.chosenBranch or 1
return n.tx(function()
d.cash=d.cash-ct
local R=i.nextId;i.nextId=i.nextId+1
local ac=i.scanSupplyChain(e,H)local dC=bL==nil and 0 or((not ac.localOk and ac.neighborCid)and 2 or 1)local av=dT or((b7 or af==9 or af<=2)and c(r[2],r[3])or(c(r[2],r[3])..' · '..i.branchName(H)))
local b={id=R,cid=e,fmt=af,prof=H,name=av,cash=cX,stock=0,unitCost=r[7],sellPrice=r[8],priceMode=2,supplyMode=dC,rent=r[9],delivery=r[10],upkeep=r[11],taxPct=b7 and 0 or I(G(dG*0.25),3,12),workers=bL==nil and r[12]or q(1,r[12]),
hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=120,conserved=false,cond=9,level=1,illegal=b7,acqK=0,acqU=0,lastSales=0,lastProfit=0,lastEvent='',}i.firms[#i.firms+1]=b
i.selIdx=#i.firms
if a.log then a.log(c(false,'Business'),c(false,'Opened '..av))end
return true,b
end)end
function i.acquireExisting(e,B,aV,dz)local d=a.person;local l=m.Cities()[e]if not d or not l or l.ghost or not l.business or not l.business[B]then return false,c(false,'Unavailable')end
for x,bZ in ipairs(i.firms)do
if bZ.cid==e and bZ.acqK==B and bZ.acqU==aV then return false,c(false,'Already owned')end
end
local x,x,x,cH,dM=O.company(l,B,aV)local af=B==13 and 5 or 2
local r=P[af]local bH=dz or G(r[4]*(dM and 0.55 or 1.15)*q(2,cH)/8)if d.cash<bH then return false,c(false,'Asking price: ')..a.dollars(bH)end
local dX=(B==13 and l.items and dn[l.items[1]])or i.chosenBranch or 1
return n.tx(function()d.cash=d.cash-bH
local R=i.nextId;i.nextId=i.nextId+1
local av=B==13 and(c(false,'Plant "')..m.product(l,1)..'»')or select(2,O.shopProfile(l,aV))
local b={id=R,cid=e,fmt=af,prof=dX,name=av,cash=80,stock=20,unitCost=r[7],sellPrice=r[8],priceMode=2,supplyMode=1,rent=0,delivery=r[10],upkeep=r[11],taxPct=5,workers=r[12],hasManager=false,mgrTier=0,mgrName='',mgrPay=0,autoDiv=false,reserve=160,
conserved=false,cond=q(3,cH),level=1,illegal=false,acqK=B,acqU=aV,lastSales=0,lastProfit=0,lastEvent='',}i.firms[#i.firms+1]=b
i.selIdx=#i.firms
if a.Town then a.Town.touch();a.Town.settle(e)end
if a.log then a.log(c(false,'Acquisition'),c(false,'Bought '..av))end
return true,b
end)end
function i.upgradeCost(b)local r=P[b.fmt]or P[1]return G(r[4]*0.60*(b.level or 1))end
function i.upgradeFirm(b)local d=a.person
if not b or b.cond<=0 then return false,c(false,'Enterprise closed')end
if(b.level or 1)>=5 then return false,c(false,'Max level 5 reached!')end
local J=i.upgradeCost(b)if d.cash<J then return false,c(false,'Upgrade costs ')..a.dollars(J)end
local eM=i.nextWorkshopProduct(b)return n.tx(function()d.cash=d.cash-J
if aD(b)then a.Plant.grow(b)else b.level=(b.level or 1)+1 end
b.cond=y(10,(b.cond or 8)+2)b.lastEvent=(b.level<=3 and not b.illegal)and c(false,'Opened Workshop #'..b.level..': '..eM..'!')or c(false,'Expanded capacity (Lv.'..b.level..')!')
if a.log then a.log(c(false,'Expansion'),b.name..' — '..b.lastEvent)end
return true
end)end
function i.liquidationValue(b)if not b then return 0 end
local r=P[b.fmt]or P[1]local ec=G(r[4]*(1+((b.level or 1)-1)*0.4)*(q(0,b.cond)/10.0)*0.55)
local fe=G((b.stock or 0)*(b.unitCost or 2)*0.8)return q(0,(b.cash or 0)+fe+ec)end
function i.closeAndSellFirm(bo)local b=i.firms[bo];local d=a.person
if not b or not d then return false end
local aG=i.liquidationValue(b)return n.tx(function()
d.cash=d.cash+aG
if a.Under and a.Under.bookie and a.Under.bookie.cid==b.cid and b.fmt==6 then
a.Under.bookie=nil
end
if a.log then a.log(c(false,'Business Sold'),c(false,'Sold '..b.name..' (+$'..aG..').'))end
table.remove(i.firms,bo)i.selIdx=I(i.selIdx,1,q(1,#i.firms))return true,aG
end)end
function i.transferCash(b,aF)local d=a.person
if not b or not d or aF==0 then return false end
if aF>0 and d.cash<aF then return false,c(false,'Not enough personal cash')end
if aF<0 and b.cash<(-aF)then return false,c(false,'Not enough firm cash')end
return n.tx(function()d.cash=d.cash-aF
b.cash=b.cash+aF
return true
end)end
function i.buyBatch(b,cn)
if not b or b.cond<=0 or cn<=0 then return false end
local bf=(b.supplyMode or 0)==0 and b.unitCost or select(1,i.effectiveSupplyCosts(b))local J=cn*bf
if b.cash<J then return false,c(false,'Firm cash needed: ')..a.dollars(J)end
return n.tx(function()
b.cash=b.cash-J
b.unitCost=bf
b.stock=(b.stock or 0)+cn
return true
end)end
function i.payFrom(b,aa)local d=a.person
local u=I(b.cash,0,aa);b.cash=b.cash-u;aa=aa-u
local t=I(d.cash,0,aa);d.cash=d.cash-t;aa=aa-t
b.cash=b.cash-aa
end
local bN
local function eC(b,p)if a.jailed and a.jailed()then return false end
if i.pendingEvent or b.illegal or i.retail(b)or b.conserved then return false end
local eF=(b.mgrTier and aq[b.mgrTier])and aq[b.mgrTier][9]or 1.0
local bO=G(14*eF*(aD(b)and a.Plant.stats(b).calm or 1))
if a.rollHero(100)>bO then return false end
local ag=a.rollHero(3)i.pendingEvent=bN(b,ag)i.pendingEvent.kind=ag
if p then p.stopReason=i.pendingEvent.title end
return true
end
bN=function(b,ag)local d=a.person
if ag==1 then
return{firmId=b.id,title=c(false,'Factory Emergency · Machine Injury!'),desc=c(false,'At "'..b.name..'", a machinist\'s sleeve caught in a lathe! The shop floor has stopped and awaits your decision:'),
opts={{c(false,'Pay clinic, family aid & safety guards (-$85)'),function()n.tx(function()i.payFrom(b,85)b.lastEvent=c(false,'Paid medical care & safety guards')
a.log(c(false,'Emergency'),b.name..': '..b.lastEvent)i.pendingEvent=nil
end)end},{c(false,'Blame the worker (-$15, inspection & court risk!)'),function()n.tx(function()i.payFrom(b,15);b.cond=q(1,b.cond-1)
b.lastEvent=c(false,'Workers angry over injury handling!')if a.rollHero(100)<=50 and a.EduLaw then
a.EduLaw.openCase(b.cid,c(false,'Workplace safety violation'),180,14,4)end
a.log(c(false,'Scandal'),b.name..c(false,': a complaint to the inspectors after the injury!'))
i.pendingEvent=nil
end)end},}}elseif ag==2 then
return{firmId=b.id,title=c(false,'Emergency · Workshop Fire!'),desc=c(false,'Wiring caught fire near the raw material bay at "'..b.name..'"!'),
opts={{c(false,'Pay fire & electrical crew (-$70, save stock)'),function()n.tx(function()i.payFrom(b,70)b.lastEvent=c(false,'Fire contained, stock saved (-$70)')
a.log(c(false,'Fire'),b.name..': '..b.lastEvent)i.pendingEvent=nil
end)end},{c(false,'Fight fire ourselves ($0 · lose stock & -3 cond)'),function()n.tx(function()b.stock=0;b.cond=q(1,b.cond-3)
b.lastEvent=c(false,'Raw stock burned, machines damaged (-3)!')a.log(c(false,'Fire'),b.name..': '..b.lastEvent)i.pendingEvent=nil
end)end},}}else
return{firmId=b.id,title=c(false,'Labor Dispute · Strike Threat'),
desc=c(false,'Workers at "'..b.name..'" demand a $40 bonus this week or threaten a walkout:'),opts={{c(false,'Pay crew bonus (-$40, output +20%)'),function()
n.tx(function()i.payFrom(b,40);b.boost=1
b.lastEvent=c(false,'Bonus paid — crew boosted output!')i.pendingEvent=nil
end)end},{c(false,'Refuse demands (1-week strike shutdown!)'),function()
n.tx(function()b.idle=1
b.lastEvent=c(false,'The shop will stand idle for a week!')a.log(c(false,'Strike'),b.name..': '..b.lastEvent)i.pendingEvent=nil
end)end},}}end
end
function i.bankrupt(b,p)b.cond=0;b.stock=0;b.conserved=true
b.lastEvent=c(false,'"'..b.name..'" went bankrupt.')a.log(c(false,'Bankrupt'),b.lastEvent)if p then p.stopReason=b.lastEvent end
end
function i.setConserved(b,eR)local d=a.person
if eR then return n.tx(function()b.conserved=true;b.rest=0;b.lastEvent=c(false,'Mothballed: no costs.');return true end)end
if b.cond<2 then return false,c(false,'Repair first: the equipment is wrecked.')end
if d.cash<30 then return false,c(false,'You need $30 to reopen.')end
return n.tx(function()d.cash=d.cash-30;b.conserved=false;b.lastEvent=c(false,'Open again.');return true end)
end
function i.repairCost(b)return q(8,G((P[b.fmt]or P[1])[4]*0.05))end
function i.repair(b)local d,g=a.person,i.repairCost(b)if b.cond>=10 then return false,c(false,'The equipment is fine.')end
if d.cash+q(0,b.cash)<g then return false,c(false,'You need ')..a.dollars(g)end
return n.tx(function()i.payFrom(b,g);b.cond=y(10,b.cond+2);return true end)end
function i.stepFirmWeek(b,X,p)if not b or b.cond<=0 then return 0 end
local l=m.Cities()[b.cid]if not l or l.ghost or b.conserved then
b.rest=(b.rest or 0)+1
if b.rest%4==0 or not l or l.ghost then b.cond=q(0,b.cond-1)end
b.lastSales=0;b.lastProfit=0
return 0
end
local eq=a.EduLaw and(a.EduLaw.prisonDays or 0)>0
local ep=m.C(a.hero)~=l.country
if(eq or ep)and not b.hasManager then
local al=b.rent+b.upkeep+(b.workers or 0)*i.workerWeeklyWage(b)b.cash=b.cash-al
b.lastSales=0;b.lastProfit=-al
b.lastEvent=c(false,'Nobody in charge: costs -$')..al
if p then p.bizProfit=(p.bizProfit or 0)-al end
if b.cash<-55 then i.bankrupt(b,p)end
return b.lastProfit
end
local r=P[b.fmt]or P[1]
local aw=i.optimalStaff(b)local dj=r[6]local F=X==nil and aD(b)and a.Plant.stats(b)or nil
local cc=F and F.cap or aw*dj
local c6=(not b.hasManager and m.S(a.hero)==b.cid and(b.fmt<=3 or b.fmt==9))and 1 or 0
local bl=y(aw,(b.workers or 0)-(X==nil and a.Works and a.Works.away(b)or 0)+c6)if X~=nil and bl==0 then bl=aw end
local a6=F and D(cc*bl/aw)or bl*dj
local bs=1.0
if F then
local eI=(b.hasManager and({2,3,12})[b.mgrTier]or 1)+F.order
if F.teams>eI then bs=0.62 end
elseif X==nil and(b.level or 1)>=2 and not b.illegal then
local eB=(b.hasManager and b.mgrTier and aq[b.mgrTier])and aq[b.mgrTier][8]or 1
if(b.level or 1)>eB then
bs=0.62
end
end
local ar,aN=b.unitCost,b.delivery
if X==nil then
ar,aN=i.effectiveSupplyCosts(b)if F then aN=D(aN*F.del)end
if a.Town and a.Town.store(b)then aN=D(aN/2)end
if b.illegal then
local e4=i.raidRiskPct(b)if a.rollHero(100)<=e4 then
local df=q(0,b.cash)b.cash=0;b.stock=0;b.cond=q(0,b.cond-4);b.conserved=true
b.lastSales=0;b.lastProfit=-df
b.lastEvent=c(false,'POLICE RAID! Seized $'..df..'!')
a.log(c(false,'Raid'),b.name..': '..b.lastEvent)if a.EduLaw then a.EduLaw.openCase(b.cid,c(false,'Illegal enterprise'),90+(b.level or 1)*30,21,3)end
if p then p.stopReason=b.lastEvent end
return b.lastProfit
end
end
if b.hasManager and b.stock<a6 and b.cash>=ar*5 then
local ch=y(a6-b.stock,D((b.cash*0.72)/ar))if ch>0 then
b.cash=b.cash-ch*ar
b.unitCost=ar
b.stock=b.stock+ch
end
end
if c6==1 and a.person and b.stock<a6*0.5 then
local aH=y(a6,D(q(0,b.cash+25)*0.8/q(1,ar)))
if aH>0 then b.cash=b.cash-aH*ar;b.unitCost=ar;b.stock=b.stock+aH end
end
eC(b,p)end
local eb=D(cc*(b.cond/10.0))local e2=(b.fmt>=4 and not b.illegal and not(F and F.power)and((l.power or 70)<40 or a.Works and a.Works.lacks(b.cid,15)))and 0.5 or 1.0
local br=D(y(b.stock,y(eb,a6))*e2*bs)local az=1.0
if X==nil then
if(b.idle or 0)>0 then b.idle=b.idle-1;br=0 end
if(b.boost or 0)>0 then b.boost=b.boost-1;az=1.2 end
if a.Events and a.Events.bizMult then az=az*a.Events.bizMult(b)end
if F then br=D(y(br*F.work,b.stock))end
if b.illegal or i.retail(b)then az=az*a.Ward.trade(b)end
if b.deal then az=az*b.deal.m;b.deal.w=b.deal.w-1;if b.deal.w<=0 then b.deal=nil end end
b.wear=(b.wear or 0)+(F and F.wear or 1)if b.wear>=13 then b.wear=0;b.cond=q(1,b.cond-1)end
end
local ev=X~=nil and 0 or F and F.val or(((b.level or 1)-1)*2)local by=b.priceMode or 2
local e8=X~=nil and b.sellPrice or((by==1 and q(ar+1,r[8]-1)or by==3 and(r[8]+3)or r[8])+ev)local e0=by==1 and 1.28 or by==3 and 0.74 or 1.0
local eG=(b.hasManager and b.mgrTier and aq[b.mgrTier])and aq[b.mgrTier][7]or 1.0
local c2=1.0
if X==nil then
local ey=(a.Politics and a.Politics.cityTax and a.Politics.cityTax[b.cid])or 10
local fk=ey>14 and 0.82 or 1.0
local c3=a.rollHero(100)c2=(c3<=20 and 0.50 or c3>=82 and 1.25 or 1.0)*fk
end
local dA=X or D((F and F.dem or cc)*c2*e0*eG*az)local aU=y(br,q(0,dA))local cG=aU*b.unitCost
b.stock=b.stock-aU
local bd=aU*e8
local bE=i.workerWeeklyWage(b)local b9=(b.workers or 0)*bE+(b.hasManager and(b.mgrPay or 30)or 0)local fj=b.illegal and 0 or G(bd*(b.taxPct or 5)/100.0)local dW=aU>0 and(X~=nil and b.delivery or aN)or 0
local a4=b9+b.rent+dW+b.upkeep+fj+(F and F.keep or 0)b.lastTax=nil
if X==nil and not b.illegal then
local aA=bd-cG-a4
local ah=G(q(0,aA-250)*0.25+q(0,aA-1000)*0.2)if ah>0 then a4=a4+ah;b.lastTax=ah end
end
b.cash=b.cash+bd-a4
b.lastSales=bd
b.lastProfit=bd-cG-a4
if X==nil then
if aU==0 and(b.workers or 0)>0 then
b.lastEvent=c(false,'Idle: 0 raw stock, paid -$ '..b9..' wages!')
elseif(b.workers or 0)>aw then
b.lastEvent=c(false,'Overstaffed by '..((b.workers or 0)-aw)..'!')elseif(b.level or 1)>=2 and bs<1.0 then
b.lastEvent=c(false,'Need senior manager for '..b.level..' workshops!')
else
b.lastEvent=c(false,'Sold '..aU..' u · Payroll -$'..b9)end
end
local bW=0
if X==nil and b.autoDiv and b.cash>(b.reserve or 120)and a.person then
bW=b.cash-(b.reserve or 120)b.cash=b.reserve or 120
a.person.cash=a.person.cash+bW
end
if p then
p.bizProfit=(p.bizProfit or 0)+b.lastProfit
p.bizDivs=(p.bizDivs or 0)+bW
end
if X==nil and b.cash<-55 then
i.bankrupt(b,p)end
return b.lastProfit
end
function i.equity(b)return(b.cash or 0)+(b.stock or 0)*(b.unitCost or 0)
end
function i.getOwnedOverride(e,B,aV)for x,b in ipairs(i.firms)do
if b.cid==e and b.acqK==B and b.acqU==aV and b.cond>0 then
return{annualSales=(b.lastSales or 0)*52,condition=b.cond}end
end
return nil
end
function i.getNewFirmsCityDelta(e,dP)
local b_,b0=0,0
for x,b in ipairs(i.firms)do
if b.cid==e and b.acqK==0 and not b.illegal and not b.conserved and b.cond>0 then
local cB=(b.lastSales or 0)*52
b_=b_+cB
b0=b0+D(cB*(dP or 5)/100)end
end
return b_,b0
end
local function aJ(ee)return function()local z,o=ee();a.err=not z and o or nil end end
local function d4()local e=m.S(a.hero);local l=m.city(a.hero);local d=a.person
if e and l and l.ghost then e=nil end
a.header(c(false,'My business'),c(false,'Wallet ')..a.dollars(d.cash))
a.tabs({c(false,'Mine'),c(false,'Open new'),c(false,'Shadow')})if a.filter==1 then
if#i.firms==0 then
a.wrap(c(false,
'You own nothing yet. A market stall for $200 feeds one person and needs no workers. See "Open new".'),216,444,26)else
i.selIdx=I(i.selIdx,1,#i.firms)local b=i.firms[i.selIdx]local bf=i.effectiveSupplyCosts(b)local aw=i.optimalStaff(b)
local bE=i.workerWeeklyWage(b)local eW=(b.workers or 0)*bE+(b.hasManager and(b.mgrPay or 0)or 0)local ej=m.Cities()[b.cid]a.card(8,206,464,152)a.bold(16,212,b.name,#i.firms>1 and 330 or 444,20)if#i.firms>1 then
a.btn(358,210,106,40,i.selIdx..' / '..#i.firms..' ›',function()i.selIdx=(i.selIdx%#i.firms)+1 end)
end
a.text(16,240,m.title(ej)..' · '..i.activeProductsLine(b),336,17)a.text(16,264,c(false,'Cash ')..a.dollars(b.cash)..c(false,' · raw ')..b.stock..c(false,' · last week ')..a.dollars(b.lastProfit),444,18)a.text(16,290,c(false,'Workers ')..(b.workers or 0)..c(false,' of ')..aw..(a.Works.away(b)>0 and c(false,' (on site ')..a.Works.away(b)..')'or'')..c(false,' · wages $')..eW..c(false,' · gear ')..b.cond..'/10',444,18)
a.wrap(b.conserved and b.cond>0 and c(false,'Closed, not working.')or b.lastEvent~=''and b.lastEvent or c(false,'Results come on Monday.'),316,444,19,2)if b.cond>0 and b.conserved then
a.btn(8,368,464,60,c(false,'Reopen · $30'),aJ(function()return i.setConserved(b,false)end))
a.btn(8,436,464,60,c(false,'Repair · $')..i.repairCost(b),aJ(function()return i.repair(b)end))a.btn(8,504,464,60,c(false,'Cash and sale'),a.go('biz_cash'))elseif b.cond>0 then
a.btn(8,366,228,54,c(false,'Fire a worker'),function()
if(b.workers or 0)>0 then n.tx(function()b.workers=b.workers-1 end)end
end)a.btn(244,366,228,54,c(false,'Hire · $')..bE..c(false,'/wk'),function()if(b.workers or 0)>=aw then a.err=c(false,'No more places: an extra worker would be paid for nothing.');return end
n.tx(function()b.workers=(b.workers or 0)+1 end)end)a.btn(8,428,228,54,c(false,'Raw, 40 pcs · $')..(40*bf),aJ(function()return i.buyBatch(b,40)end))a.btn(244,428,228,54,b.illegal and c(false,'Raid risk ')..i.raidRiskPct(b)..'% ›'or(b.supplyMode==1 and c(false,'Raw: local')or b.supplyMode==2 and c(false,'Raw: imported')or c(false,'Raw: wholesale'))..(b.illegal and''or' $'..bf),function()
if b.illegal then a.Ward.risk(b)else n.tx(function()b.supplyMode=(b.supplyMode==1)and 2 or 1 end)end
end)a.btn(8,490,228,54,(a.ru and dq or dp)[b.priceMode or 2],function()n.tx(function()b.priceMode=((b.priceMode or 2)%3)+1 end)end)
a.btn(244,490,228,54,b.hasManager and b.mgrName or c(false,'Hire a manager'),a.go('biz_mgr'))a.btn(8,552,228,54,c(false,'Repair · $')..i.repairCost(b),aJ(function()return i.repair(b)end))a.btn(244,552,228,54,c(false,'Cash and sale'),a.go('biz_cash'))
if aD(b)then
a.btn(8,614,464,58,i.retail(b)and c(false,'The building: departments and counters')or c(false,'The building: workshops and equipment'),function()a.Plant.open(b)end)elseif(b.level or 1)<5 then
local fm=i.upgradeCost(b)local dk=((b.level or 1)<3 and not b.illegal and(c(false,'New shop: ')..i.nextWorkshopProduct(b))or c(false,'Expand capacity'))..' · '..a.dollars(fm)a.btn(8,614,464,58,dk,function()a.confirm(c(false,'Expand?'),dk..c(false,'. It needs workers and raw stock. From the second shop on you need a manager.'),aJ(function()return i.upgradeFirm(b)end),c(false,'Expand'))
end)end
a.text(16,684,c(false,'Weekly results are counted on Monday morning.'),448,17)else
a.btn(8,420,464,60,c(false,'Sell what is left · ')..a.dollars(i.liquidationValue(b)),function()i.closeAndSellFirm(i.selIdx)end)
end
end
elseif not e then
a.wrap(c(false,'You need to be in a living settlement.'),216,444,26)elseif a.filter==2 then
local H=i.chosenBranch or 1
local fA=i.branchDef(H)local ac=i.scanSupplyChain(e,H)
a.btn(8,206,464,56,c(false,'Branch: ')..i.branchName(H)..'  ›',function()i.chosenBranch=(H%#bF)+1 end)local h=a.wrap(c(false,'Raw: ')..i.rawName(H)..'. '..(ac.localOk and(c(false,'Found here (')..ac.localGood..c(false,'), a quarter cheaper.'))
or ac.neighborCid and(c(false,'Bring from ')..m.title(m.Cities()[ac.neighborCid])..'.')or c(false,'Imported only, dearer.')),270,444,23,3)+6
for B,C in ipairs({1,2,3,4,9})do
local r=P[C]local J=r[4]+80
a.btn(8,h+(B-1)*60,464,54,c(r[2],r[3])..' · '..a.dollars(J)..(a.Power.needs(C)and(a.Power.granted(e,C,H)and c(false,' · permitted')or c(false,' · permit needed'))or r[12]>0 and(c(false,' · workers ')..r[12])or c(false,' · no workers')),function()
if a.Power.needs(C)then a.Power.pick={f=C};a.screen='permit';return end
if d.cash<J then a.err=c(false,'You are short of ')..a.dollars(J-d.cash);return end
a.confirm(c(false,'Open: ')..c(r[2],r[3])..'?',i.branchName(H)..', '..m.title(l)..'. '..c(false,'Price ')..a.dollars(J)..c(false,', of which $80 goes to the firm for raw stock.'),function()
local z,o=i.openNew(e,C,80,nil,false,H)if z then a.filter=1 else a.err=o end
end,c(false,'Open'))end)end
h=h+5*60
if l.business and l.business[13]and l.business[13].count>0 and h+54<=686 then
a.btn(8,h,464,54,c(false,'Buy the town plant: ')..m.product(l,1),function()
local da=a.Town.plan(e);for C=1,da.n do local ba=da[C];if ba.t=='obj'and ba.k==13 and ba.u==1 then a.Owner.go(e,C);return end end
a.err=c(false,'The plant is already sold.')end)end
else
local h=a.wrap(c(false,
'No taxes and quick profit. But every week a raid may take the cash and put you on trial. The risk depends on the district and on whom you pay.'),214,444,25)+10
for bo,af in ipairs({6,7,8})do
local r=P[af]a.btn(8,h+(bo-1)*70,464,62,c(r[2],r[3])..' · '..a.dollars(r[4]+60),function()
if af==6 and a.Under and a.Under.bookie then a.err=c(false,'You already have an office.');return end
a.Ward.choose(af)end)end
end
a.bottom(a.go(e and'place'or'hero'))end
local function d3()local b=i.firms[i.selIdx]
if not b then a.screen='business';return end
a.header(c(false,'Manager'),b.name)local h=a.wrap(c(false,'Buys raw stock for the crew and runs the business while you are away.'),74,444,24)+8
local e_={'сырьё на 8% дороже, до 2 цехов','сырьё на 4% дешевле, до 3 цехов или 9 отделов, аварий вдвое меньше','сырьё на 15% дешевле, продажи +22%, аварий вчетверо меньше'}local eZ={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for C,g in ipairs(i.listManagerCandidates(b.cid))do
local aW=b.hasManager and b.mgrTier==g.tier
a.card(8,h,464,112)a.bold(16,h+8,g.name,320,20)a.text(16,h+36,g.role..' · $'..g.salary..c(false,'/wk'),320,17)a.wrap((a.ru and e_ or eZ)[C],h+62,444,20,2)
if aW then a.text(340,h+16,c(false,'hired'),120,18,true)else a.btn(340,h+8,124,46,c(false,'Hire'),function()i.hireManager(b,g);a.screen='business'end)end
h=h+120
end
if b.hasManager then
a.btn(8,h+4,464,58,c(false,'Dismiss the manager'),function()i.hireManager(b,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
local function d1()local b=i.firms[i.selIdx];local d=a.person
if not b or not d then a.screen='business';return end
a.header(c(false,'Firm cash'),b.name)a.bold(16,74,c(false,'Firm ')..a.dollars(b.cash)..c(false,'   you ')..a.dollars(d.cash),448,22)
a.text(16,112,c(false,'Put into the firm'),448,18)a.text(16,206,c(false,'Take for yourself'),448,18)for C,u in ipairs({50,250,1000})do
local v=8+(C-1)*158
a.btn(v,136,148,56,'+$'..u,aJ(function()return i.transferCash(b,u)end))
a.btn(v,230,148,56,'-$'..u,aJ(function()return i.transferCash(b,-u)end))end
local cq=q(0,(b.cash or 0)-(b.reserve or 120))a.btn(8,296,464,58,c(false,'Take all above the reserve $')..(b.reserve or 120)..' · $'..cq,function()
if cq>0 then i.transferCash(b,-cq)else a.err=c(false,'Nothing above the reserve.')end
end)a.btn(8,362,228,58,c(false,'Reserve: $')..(b.reserve or 120)..'  ›',function()local Y=b.reserve or 120
n.tx(function()b.reserve=Y<120 and 120 or Y<240 and 240 or Y<500 and 500 or Y<1000 and 1000 or 60 end)
end)a.btn(244,362,228,58,c(false,'Weekly payout: ')..(b.autoDiv and c(false,'on')or c(false,'off')),function()n.tx(function()b.autoDiv=not b.autoDiv end)end)if b.cond>0 and not b.conserved then
a.btn(8,440,464,58,c(false,'Mothball (no costs, no profit)'),function()i.setConserved(b,true)end)
end
local c1=i.liquidationValue(b)a.btn(8,506,464,62,c(false,'Sell the business · ')..a.dollars(c1),function()a.confirm(c(false,'Sell the business?'),b.name..'. '..c(false,'You will get ')..a.dollars(c1)..c(false,' including the cash. This cannot be undone.'),function()
i.closeAndSellFirm(i.selIdx);a.screen='business'end,c(false,'Sell'))end)a.bottom(a.go('business'))end
local function d2()local ad=i.pendingEvent
if not ad then a.screen=#i.firms>0 and'business'or'place';return end
a.header(ad.title)
local h=a.wrap(ad.desc,80,444,26)for C,c5 in ipairs(ad.opts)do
a.btn(8,q(230,h+22)+(C-1)*84,464,74,c5[1],function()c5[2]()if a.Week and a.Week.lastReport and not a.Week.lastReport.seen then a.screen='week_report'else a.screen='place'end
end)end
end
function i.pack()
local E={}for x,b in ipairs(i.firms)do
E[#E+1]=table.concat({b.id,b.cid,b.fmt,as(b.name),b.cash,b.stock,b.unitCost,b.sellPrice,b.rent,b.delivery,b.upkeep,b.taxPct,b.workers,b.hasManager and 1 or 0,b.conserved and 1 or 0,b.cond,b.acqK,b.acqU,b.lastSales,b.lastProfit,
b.level or 1,b.illegal and 1 or 0,b.prof or 1,b.priceMode or 2,b.supplyMode or 1,b.mgrTier or 0,as(b.mgrName or''),b.mgrPay or 0,b.autoDiv and 1 or 0,b.reserve or 120},':')end
return i.nextId..'|'..table.concat(E,';')end
function i.unpack(Z)i.firms,i.nextId,i.pendingEvent={},1,nil
if not Z or Z==''then return end
local eN,ei=Z:match('^(%d+)|(.*)$')i.nextId=tonumber(eN)or 1
for aj in(ei or''):gmatch('[^;]+')do
local d={}for v in(aj..':'):gmatch('([^:]*):')do d[#d+1]=v end
if#d>=20 then
i.firms[#i.firms+1]={id=tonumber(d[1]),cid=tonumber(d[2]),fmt=tonumber(d[3]),name=ay(d[4]),
cash=tonumber(d[5]),stock=tonumber(d[6]),unitCost=tonumber(d[7]),sellPrice=tonumber(d[8]),rent=tonumber(d[9]),delivery=tonumber(d[10]),upkeep=tonumber(d[11]),taxPct=tonumber(d[12]),workers=tonumber(d[13]),hasManager=d[14]=='1',conserved=d[15]=='1',
cond=tonumber(d[16]),acqK=tonumber(d[17]),acqU=tonumber(d[18]),lastSales=tonumber(d[19]),lastProfit=tonumber(d[20]),level=tonumber(d[21])or 1,illegal=d[22]=='1',prof=tonumber(d[23])or 1,priceMode=tonumber(d[24])or 2,supplyMode=tonumber(d[25])or 1,
mgrTier=tonumber(d[26])or 0,mgrName=ay(d[27]or''),mgrPay=tonumber(d[28])or 0,autoDiv=d[29]=='1',reserve=tonumber(d[30])or 120,lastEvent='',}end
end
end
a.Biz=i
n.reg('business',{hasFirmIn=i.hasFirmIn,stepFirmWeek=i.stepFirmWeek,upgradeFirm=i.upgradeFirm,
scanSupplyChain=i.scanSupplyChain,getOwnedOverride=i.getOwnedOverride,getNewFirmsCityDelta=i.getNewFirmsCityDelta,week_end=function(x,p)for x,b in ipairs(i.firms)do i.stepFirmWeek(b,nil,p)end
end,extra=function()local cO={}for x,b in ipairs(i.firms)do cO[b.id]={b=b.boost,i=b.idle,r=b.rest,w=b.wear,e=b.lastEvent}end
local ad=i.pendingEvent
return{f=cO,ek=ad and ad.kind,ef=ad and ad.firmId,sel=i.selIdx}end,setExtra=function(v)i.selIdx=v.sel or 1
for x,b in ipairs(i.firms)do
local u=v.f and v.f[b.id]if u then b.boost,b.idle,b.rest,b.wear,b.lastEvent=u.b,u.i,u.r,u.w,u.e or''end
if v.ek and b.id==v.ef then i.pendingEvent=bN(b,v.ek);i.pendingEvent.kind=v.ek end
end
end,pack=i.pack,unpack=i.unpack,deal_cards=function(Q)if#i.firms>0 then
local b=i.firms[1]Q[#Q+1]={b.name..': '..c(false,'cash ')..a.dollars(b.cash)..' ('..(b.lastProfit>=0 and'+'or'')..a.dollars(b.lastProfit)..c(false,' a week)'),
function()a.open('business',1)end}end
end,screens={business=d4,biz_mgr=d3,biz_cash=d1,biz_event=d2,},})
end
do
local a=n.V
local D,y,q,G,I=n.math.fl,n.math.min,n.math.max,n.math.round,n.math.clamp
local c,as,ay,aT=a.L,a.esc,a.unesc,a.roll
local m,O,W,L=a.World,a.Civic,a.Know,a.Hero
local ds={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local dr={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local f={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function f.rankTitle()return(a.ru and ds or dr)[f.rank or 0]end
function f.placeBet(e,bB,eQ,eA)local d=a.person
if not d or bB<=0 or d.cash<bB then return false,c(false,'Not enough cash')end
if(a.elapsed or 0)<(f.selfBanUntil or 0)then
return false,c(false,'Voluntary self-exclusion active')end
if f.bookie and f.bookie.cid==e then
return false,c(false,'Bookmaker cannot bet in own shop')
end
return n.tx(function()d.cash=d.cash-bB
for B=#f.bets,1,-1 do if f.bets[B].status~='open'then table.remove(f.bets,B)end end
f.betSeq=(f.betSeq or 0)+1
local R=f.betSeq
local t={id=R,cid=e,stake=bB,odds10=eQ or 24,matchDay=eA or((a.elapsed or 0)+(6-y(5,a.weekday()))),
status='open',}f.bets[#f.bets+1]=t
return true,t
end)end
function f.settleBet(t,eh)local d=a.person
if not t or t.status~='open'or not d then return false end
return n.tx(function()local aR=eh
if not aR then
local Y=a.rollHero(100)
aR=Y<=6 and'cancel'or Y<=42 and'win'or'loss'end
if aR=='cancel'then
d.cash=d.cash+t.stake
t.status='cancelled'f.lastBetMsg=c(false,'Match rained out — $'..t.stake..' stake refunded.')elseif aR=='win'then
local aG=G(t.stake*t.odds10/10.0)d.cash=d.cash+aG
f.betNet4w=(f.betNet4w or 0)+(aG-t.stake)t.status='won'f.lastBetMsg=c(false,'WIN 2:1! Payout +$'..aG..'!')
else
f.betNet4w=(f.betNet4w or 0)-t.stake
t.status='lost'f.lastBetMsg=c(false,'LOSS 0:2! Lost stake -$'..t.stake..'.')end
return true,t.status
end)end
function f.openBookie(e,a7,dH)
local d=a.person
local bi=dH or 60
if a.Biz and a.Biz.openNew then
local z,b=a.Biz.openNew(e,6,bi,a7 and c(false,'Licensed Bookie')or c(false,'Shadow Bookie'),a7)if not z then return false,b end
f.bookie={cid=e,licensed=a7 and true or false,cash=bi,reserved=0,firmId=b.id}
return true
end
local am=(a7 and 60 or 15)+bi
if not d or d.cash<am then return false,c(false,'Need ')..a.dollars(am)end
return n.tx(function()d.cash=d.cash-am
f.bookie={cid=e,licensed=a7 and true or false,cash=bi,reserved=0}return true
end)end
function f.createPrivateLoan(bA,eT,e,ao,fs,c8)local d=a.person
if not d or ao<=0 then return false end
local aW=0
for x,g in ipairs(f.contracts)do
if g.status=='active'then
aW=aW+1
if bA=='borrower'and g.role=='borrower'then return false,c(false,'Repay your current private debt first.')end
end
end
if aW>=3 then return false,c(false,'No more than three contracts at once.')end
if bA=='lender'and d.cash<ao then return false,c(false,'Not enough cash to lend')end
return n.tx(function()
if bA=='lender'then d.cash=d.cash-ao else d.cash=d.cash+ao end
local R=f.nextCid;f.nextCid=f.nextCid+1
local g={id=R,role=bA,party=eT,cid=e,principal=ao,interestAcc=0,wkFee=fs,dueDay=(a.elapsed or 0)+7,
partyCash=c8~=nil and c8 or ao,status='active',}f.contracts[#f.contracts+1]=g
return true,g
end)end
function f.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function f.applyContractPayment(g,ai)local d=a.person
if not g or g.status~='active'or ai<=0 then return false end
if g.role=='lender'then
ai=y(ai,g.partyCash or ai)if ai<=0 then return false,c(false,'Debtor has $0')end
elseif d.cash<ai then
return false,c(false,'Not enough cash')end
return n.tx(function()g.late=0
if g.role=='lender'then
g.partyCash=q(0,(g.partyCash or 0)-ai)d.cash=d.cash+ai
else
d.cash=d.cash-ai
end
local cY=y(g.interestAcc or 0,ai)
g.interestAcc=(g.interestAcc or 0)-cY
local e1=ai-cY
g.principal=q(0,g.principal-e1)if g.principal==0 and g.interestAcc==0 then g.status='closed'end
return true,g.principal
end)end
function f.resolveOverdue(g,bh)local d=a.person;if not g or g.status~='active'then return false end
return n.tx(function()if bh=='forgive'then
g.principal=0;g.interestAcc=0;g.status='closed'W.addContact(g.party,c(false,'debtor'),g.cid,12)elseif bh=='negotiate'then
g.dueDay=(a.elapsed or 0)+7
local c7=y(g.partyCash or 0,D((g.principal+g.interestAcc)*0.35))
if c7>0 then f.applyContractPayment(g,c7)end
elseif bh=='court'then
if d.cash<10 then a.err=c(false,'The court fee is $10.')end
if d.cash>=10 then
d.cash=d.cash-10
local a1=y(g.partyCash or 0,g.principal+g.interestAcc)if a1>0 then f.applyContractPayment(g,a1)end
end
elseif bh=='intimidate'then
local a1=y(g.partyCash or 0,g.principal+g.interestAcc)if a1>0 then f.applyContractPayment(g,a1)end
W.addContact(g.party,c(false,'debtor'),g.cid,-35)local l=m.Cities()[g.cid]local dx=(a.EduLaw and a.EduLaw.arrestChance(l,15))or 35
if a.rollHero(100)<=dx and a.EduLaw then
a.EduLaw.openCase(g.cid,c(false,'Extortion'),45,14,3)end
end
return true
end)end
function f.orgCitiesInCountry(aE)local N={}for e,g in ipairs(m.Cities())do
if not g.ghost and g.country==aE and g.class>=2 then N[#N+1]=e end
end
if#N==0 then
for e,g in ipairs(m.Cities())do if not g.ghost and g.country==aE then N[#N+1]=e end end
end
return N
end
function f.joinOrganization(e)if f.rank>0 then return false end
return n.tx(function()f.rank=1;f.orgCid=e;f.endorsements=0
return true
end)end
f.NEED={2,5,9}function f.canPromote()local a9=f.NEED[f.rank]if not a9 then return false,c(false,'No higher rank.')end
if f.endorsements<a9 then return false,c(false,'Missions needed: ')..a9..c(false,', done ')..f.endorsements end
return true
end
function f.promoteRank(cw,fl)local e=f.orgCid>0 and f.orgCid or m.S(a.hero)or 1
local l=m.Cities()[e]local bQ=fl or#f.orgCitiesInCountry(l and l.country or 1)return n.tx(function()
if f.rank==1 and f.endorsements>=2 then
f.rank=2;f.orgTreasury=120;return true
elseif f.rank==2 then
f.rank=3;f.orgTreasury=f.orgTreasury+250;return true
elseif f.rank==3 then
if bQ<2 then return false,c(false,'Single-city org: max rank is City Boss')end
local fn=cw or bQ
if fn*2>bQ then
f.rank=4;f.orgTreasury=f.orgTreasury+600;f.lastVoteWeek=D((a.elapsed or 0)/7)return true
end
return false,c(false,'Need majority of active city organizations')
end
return false
end)end
function f.runUnionVote(cw,fo)if f.rank<4 then return false end
return n.tx(function()if cw>=fo then
return true,'kept'else
f.orgTreasury=0
f.rank=3
return true,'transferred'end
end)end
function f.removeDeadNpc(ck)
f.deadNpcs[ck]=true;if a.Owner then a.Owner.bury(ck)end
for C=#W.contacts,1,-1 do
if W.contacts[C].name==ck then table.remove(W.contacts,C)end
end
end
function f.startMission(e)if f.mission and f.mission.stage~='done'then return false end
f.lastMissionDay=a.elapsed or 0
local bw=O.mayor({originId=e*19+3})if f.deadNpcs[bw]then bw=bw..' II'end
return n.tx(function()f.mission={id=(a.txSeq or 0)+1,cid=e,targetNpc=bw,reward=55+f.rank*15,stage='conflict',outcome='',
}return true,f.mission
end)end
function f.resolveMission(ak,bV)local o=f.mission;local d=a.person
if not o or o.stage=='done'or not d then return false end
if ak=='ask_kill'then
return n.tx(function()o.stage='confirm_kill';return true end)
elseif ak=='cancel_kill'then
return n.tx(function()o.stage='conflict';return true end)end
return n.tx(function()local l=m.Cities()[o.cid]local Y=bV or a.rollHero(100)local cx=bV and 0 or L.craftLevel(d,24)if ak=='abort'then
o.stage='done';o.outcome='aborted'if f.rank>0 then f.endorsements=q(0,f.endorsements-1)end
elseif ak=='negotiate'then
if Y<=60 then
d.cash=d.cash+D(o.reward*0.5)o.stage='done';o.outcome='negotiated'else
o.outcome='talks_failed'return true,o.outcome
end
elseif ak=='nonlethal'then
if Y<=15-D(cx/8)then
d.health=0;d.alive=false;d.deathCause='violence'o.stage='done';o.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,o.outcome
else
d.cash=d.cash+o.reward
d.health=q(5,d.health-12)
f.endorsements=(f.endorsements or 0)+1
o.stage='done';o.outcome='completed_nonlethal'end
elseif ak=='confirm_kill'and o.stage=='confirm_kill'then
if Y<=18-D(cx/8)then
d.health=0;d.alive=false;d.deathCause='violence'o.stage='done';o.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,o.outcome
else
f.removeDeadNpc(o.targetNpc)d.cash=d.cash+o.reward
d.stress=I((d.stress or 0)+25,0,100)f.endorsements=(f.endorsements or 0)+1
o.stage='done';o.outcome='target_killed'
end
else
return false
end
if o.stage=='done'and ak~='abort'and d.alive then
local dy=(a.EduLaw and a.EduLaw.arrestChance(l,ak=='confirm_kill'and 32 or 16))or 30
local dw=bV or aT(o.id*37,(a.elapsed or 0)+707,100)if dw<=q(6,dy-D(cx/5))and a.EduLaw then
a.EduLaw.openCase(o.cid,ak=='confirm_kill'and c(false,'Violent felony')or c(false,'Assault & raid'),120,ak=='confirm_kill'and 60 or 21,3)o.outcome=o.outcome..'+arrested'end
end
return true,o.outcome
end)end
local function fd(d,p)
for x,t in ipairs(f.bets)do
if t.status=='open'and(a.elapsed or 0)>=t.matchDay then f.settleBet(t)end
end
f.betNet4w=D((f.betNet4w or 0)*0.75)for x,g in ipairs(f.contracts)do
if g.status=='active'then
f.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+a.rollHero(10)local bb=y(g.partyCash,12,g.principal+g.interestAcc)if bb>0 and a.rollHero(100)<=75 then
f.applyContractPayment(g,bb)if p then p.earned=(p.earned or 0)+bb end
end
elseif(a.elapsed or 0)>=g.dueDay then
local al=y(g.principal+g.interestAcc,q(10,D((g.principal+g.interestAcc)*0.25)))g.dueDay=(a.elapsed or 0)+7
if d.cash>=al then f.applyContractPayment(g,al)else
g.late=(g.late or 0)+1
d.stress=I((d.stress or 0)+10,0,100)local K
if g.late>=3 and a.rollHero(100)<=60 then
d.health=q(5,d.health-18);g.interestAcc=g.interestAcc+6
K=c(false,'The lenders came in person: you were beaten and $6 was added.')else
K=c(false,'Private debt is overdue: $')..al..c(false,' due, no money.')
end
a.log(c(false,'Debt'),K)if p then p.stopReason=K end
end
end
end
end
for B=#f.contracts,1,-1 do if f.contracts[B].status~='active'then table.remove(f.contracts,B)end end
if f.rank>=2 and d.alive then
local at=f.rank==2 and 12 or f.rank==3 and 30 or 70
d.cash=d.cash+at;f.orgTreasury=f.orgTreasury+at
if p then p.earned=(p.earned or 0)+at end
local bg=D((a.elapsed or 0)/7)if f.rank==4 and bg-(f.lastVoteWeek or 0)>=(n.cfg.mafiaTermWeeks or 13)then
f.lastVoteWeek=bg
local l=m.Cities()[f.orgCid]
local ah=q(2,#f.orgCitiesInCountry(l and l.country or 1))local bz=0
for x=1,ah do if a.rollHero(100)<=52+y(20,f.endorsements)then bz=bz+1 end end
local x,aR=f.runUnionVote(bz,ah-bz)local K=aR=='kept'and c(false,'The union confirmed you as country boss.')or c(false,'The union chose another boss. The treasury went to the successor.')
a.log(c(false,'Union'),K)if p then p.stopReason=K end
end
end
end
local function d7()local d=a.person;local e=m.S(a.hero);local l=m.city(a.hero)if e and l and l.ghost then e=nil end
a.header(c(false,'Club and underworld'))a.tabs({c(false,'Betting'),c(false,'Loans'),c(false,'Syndicate')})
if a.filter==1 then
local aM=a.EduLaw and a.EduLaw.countryLaw(m.C(a.hero))local bI=(a.elapsed or 0)<f.selfBanUntil
a.text(16,210,c(false,'Recent weeks: ')..a.dollars(f.betNet4w)..(bI and(c(false,' · ban ')..(f.selfBanUntil-a.elapsed)..c(false,' d'))or''),448,18)
local h=240
if f.lastBetMsg then h=a.wrap(f.lastBetMsg,h,444,24,2)+8 end
if e then
if not bI then
for x,F in ipairs({5,20})do
a.btn(F==5 and 8 or 244,h,228,60,c(false,'Bet $')..F,function()if not a.Week.spend(30)then return end
local z,t=f.placeBet(e,F,24)
if not z then a.err=t else f.settleBet(t)end
end)end
a.text(16,h+66,c(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)h=h+94
end
a.btn(8,h,464,58,c(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if f.lastEveningDay==a.elapsed then a.err=c(false,'You already worked there today.');return end
if d.energy<15 then a.err=c(false,'You need at least 15 energy.');return end
if a.Week.spend(180)then
f.lastEveningDay=a.elapsed
d.cash=d.cash+7;d.energy=d.energy-9
f.lastBetMsg=c(false,'Evening at the counter: +$7.')end
end)h=h+66
local dE=f.bookie
if not dE then
a.btn(8,h,464,58,c(false,'Open your own office · $220'),function()
if not aM or aM.betRule~=0 then a.Ward.choose(6);return end
a.confirm(c(false,'Open a bookmaker office?'),aM and aM.betRule==0 and c(false,'Betting is legal in this country.')or c(false,'This is illegal here: a raid is possible every week.'),function()
local z,o=f.openBookie(e,aM and aM.betRule==0,60)if z then a.open('business',1)else a.err=o end
end,c(false,'Open'))end)else
a.btn(8,h,464,58,c(false,'Manage your office'),function()a.open('business',1)end)end
if not bI then
a.btn(8,h+66,464,54,c(false,'Ban myself from betting for 28 days'),function()n.tx(function()f.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local N={}for x,g in ipairs(f.contracts)do if g.status=='active'then N[#N+1]=g end end
local h=208
if#N==0 then h=a.wrap(c(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),h+4,444,24)+8 end
for x,g in ipairs(N)do
a.card(8,h,464,102)a.bold(16,h+6,g.party..' · '..(g.role=='lender'and c(false,'owes you $')or c(false,'you owe $'))..(g.principal+g.interestAcc),444,19)a.text(16,h+30,c(false,'per week +$')..g.wkFee..(g.role=='borrower'and(c(false,' · due in ')..q(0,g.dueDay-(a.elapsed or 0))..c(false,' d'))or''),444,16)
if g.role=='lender'then
a.btn(14,h+52,110,44,c(false,'Talk'),function()f.resolveOverdue(g,'negotiate')end)a.btn(128,h+52,110,44,c(false,'Court $10'),function()f.resolveOverdue(g,'court')end)a.btn(242,h+52,110,44,c(false,'Forgive'),function()f.resolveOverdue(g,'forgive')end)
a.btn(356,h+52,110,44,c(false,'Threaten'),function()f.resolveOverdue(g,'intimidate')end)else
local aO=g.principal+g.interestAcc
a.btn(14,h+52,224,44,c(false,'Pay $')..y(20,aO),function()local z,o=f.applyContractPayment(g,y(20,aO));a.err=not z and o or nil end)
a.btn(242,h+52,224,44,c(false,'Pay off: $')..aO,function()local z,o=f.applyContractPayment(g,aO);a.err=not z and o or nil end)end
h=h+110
end
if e and#N<3 then
a.btn(8,h,464,58,c(false,'Lend the baker $60 for $3 a week'),function()
local z,o=f.createPrivateLoan('lender',c(false,'Baker'),e,60,3,23);a.err=not z and o or nil
end)a.btn(8,h+66,464,58,c(false,'Borrow $50 for $4 a week'),function()a.confirm(c(false,'Take a private loan?'),c(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local z,o=f.createPrivateLoan('borrower',c(false,'Private lender'),e,50,4,200);a.err=not z and o or nil
end,c(false,'Take it'))end)end
else
a.bold(16,210,f.rankTitle(),448,21)if f.rank>0 then a.text(16,238,c(false,'Missions done: ')..f.endorsements..c(false,' · treasury ')..a.dollars(f.orgTreasury),448,17)end
local o=f.mission
if o and o.stage~='done'then
local h=a.wrap(c(false,'Mission: ')..o.targetNpc..c(false,'. Pay $')..o.reward..c(false,'. You may die here yourself or end up in court.'),270,444,24)
if o.stage=='confirm_kill'then
h=a.wrap(c(false,'This cannot be undone: the person is gone for good.'),h+8,444,24)a.btn(8,h+16,464,64,c(false,'Step back'),function()f.resolveMission('cancel_kill')end)
a.btn(8,h+90,464,64,c(false,'Confirm the killing'),function()f.resolveMission('confirm_kill')end)else
local ba={{c(false,'Refuse'),'abort'},{c(false,'Negotiate'),'negotiate'},{c(false,'Do it without blood'),'nonlethal'},{c(false,'Kill...'),'ask_kill'}}
for C,aH in ipairs(ba)do
a.btn(8,h+16+(C-1)*68,464,60,aH[1],function()f.resolveMission(aH[2])local cd=f.mission
if cd and aH[2]~='ask_kill'and d.alive then
a.err=({aborted=c(false,'You refused.'),negotiated=c(false,'Settled: half the pay is yours.'),talks_failed=c(false,'Talks failed. Decide again.'),completed_nonlethal=c(false,'Done. You were paid.')})[(cd.outcome or''):gsub('%+arrested','')]or a.err
if(cd.outcome or''):find('arrested',1,true)then a.err=c(false,'You were detained: a trial is set.')end
end
end)end
end
elseif e then
local ca=7-((a.elapsed or 0)-f.lastMissionDay)a.btn(8,276,464,62,ca>0 and(c(false,'No missions, come back in ')..ca..c(false,' d'))or c(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if ca>0 then return end
if d.energy<25 then a.err=c(false,'You need at least 25 energy.');return end
if a.Week.spend(240)then d.energy=d.energy-20;f.startMission(e)end
end)if f.rank==0 then
a.btn(8,346,464,62,c(false,'Join the city group'),function()
a.confirm(c(false,'Join the group?'),c(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
f.joinOrganization(e)for x,g in ipairs(W.contacts)do if g.cid==e then g.trust=q(0,(g.trust or 0)-8)end end
end,c(false,'Join'))end)else
local z,dm=f.canPromote()a.btn(8,346,464,62,c(false,'Ask for the next rank'),function()
if not z then a.err=dm;return end
local dZ,ed=f.promoteRank();a.err=not dZ and ed or nil
end)if not z then a.text(16,416,dm,448,17)end
end
end
end
a.bottom(a.go(e and'place'or'deals'))end
function f.pack()local bM,a3,bX={},{},{}for x,t in ipairs(f.bets)do
bM[#bM+1]=table.concat({t.id,t.cid,t.stake,t.odds10,t.matchDay,t.status},':')end
for x,g in ipairs(f.contracts)do
a3[#a3+1]=table.concat({g.id,g.role,as(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for B in pairs(f.deadNpcs)do bX[#bX+1]=as(B)end
local o=f.mission
local cf=o and table.concat({o.id,o.cid,as(o.targetNpc),o.reward,o.stage,as(o.outcome or'')},':')or''return table.concat({f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil
},':')..'|'..table.concat(bM,',')..'|'..table.concat(a3,',')..'|'..table.concat(bX,',')..'|'..cf
end
function f.unpack(Z)f.bets,f.contracts,f.deadNpcs,f.mission={},{},{},nil
f.bookie,f.lastVoteWeek,f.lastMissionDay,f.lastEveningDay,f.lastBetMsg,f.betSeq=nil,0,-99,-1,nil,0
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=1,0,0,0,0,0,0
if not Z or Z==''then return end
local cV,dF,a2,d_,ce=Z:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if cV then
local u={}for v in(cV..':'):gmatch('([^:]*):')do u[#u+1]=tonumber(v)or 0 end
f.nextCid,f.rank,f.orgCid,f.endorsements,f.orgTreasury,f.betNet4w,f.selfBanUntil=u[1],u[2],u[3],u[4],u[5],u[6],u[7]end
for aj in(dF or''):gmatch('[^,]+')do
local R,e,F,eP,eE,fg=aj:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if R then f.bets[#f.bets+1]={id=tonumber(R),cid=tonumber(e),stake=tonumber(F),odds10=tonumber(eP),matchDay=tonumber(eE),status=fg}end
end
for aj in(a2 or''):gmatch('[^,]+')do
local d={};for v in(aj..':'):gmatch('([^:]*):')do d[#d+1]=v end
if#d>=10 then
f.contracts[#f.contracts+1]={id=tonumber(d[1]),role=d[2],party=ay(d[3]),cid=tonumber(d[4]),principal=tonumber(d[5]),interestAcc=tonumber(d[6]),wkFee=tonumber(d[7]),dueDay=tonumber(d[8]),partyCash=tonumber(d[9]),status=d[10],}end
end
for aj in(d_ or''):gmatch('[^,]+')do f.deadNpcs[ay(aj)]=true end
if ce and ce~=''then
local d={};for v in(ce..':'):gmatch('([^:]*):')do d[#d+1]=v end
if#d>=6 then
f.mission={id=tonumber(d[1]),cid=tonumber(d[2]),targetNpc=ay(d[3]),reward=tonumber(d[4]),stage=d[5],outcome=ay(d[6])}
end
end
end
a.Under=f
n.reg('underworld',{placeBet=f.placeBet,settleBet=f.settleBet,createPrivateLoan=f.createPrivateLoan,accrueContractWeek=f.accrueContractWeek,applyContractPayment=f.applyContractPayment,promoteRank=f.promoteRank,
runUnionVote=f.runUnionVote,startMission=f.startMission,resolveMission=f.resolveMission,morning=function(d,p)if f.mission and f.mission.stage~='done'and p then
p.stopReason=c(false,'Dangerous mission requires your decision!')
end
end,week_end=fd,extra=function()local c_={}for x,g in ipairs(f.contracts)do c_[g.id]=g.late end
return{b=f.bookie,v=f.lastVoteWeek,m=f.lastMissionDay,e=f.lastEveningDay,s=f.betSeq,late=c_}end,setExtra=function(v)
f.bookie,f.lastVoteWeek,f.lastMissionDay=v.b,v.v or 0,v.m or-99
f.lastEveningDay,f.betSeq=v.e or-1,v.s or 0
for x,g in ipairs(f.contracts)do g.late=v.late and v.late[g.id]or 0 end
end,pack=f.pack,unpack=f.unpack,deal_cards=function(Q)
for x,g in ipairs(f.contracts)do
if g.status=='active'then
Q[#Q+1]={c(false,'Contract #')..g.id..': $'..(g.principal+g.interestAcc),function()a.open('underworld',2)end}break
end
end
if f.mission and f.mission.stage~='done'then
Q[#Q+1]={c(false,'URGENT: Dangerous mission'),function()a.open('underworld',3)end}
end
end,screens={underworld=d7},})
end
