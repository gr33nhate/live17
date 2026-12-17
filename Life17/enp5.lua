return{[1]=function(T,_,aq,b,av,ar,a,O,K,s,F)
return function()local c,A,f=ar.cur,_.current,a.person
local i=ar.grade()ar.cur,ar.msg=nil,nil
ar.count=ar.count+1
local j=''
if c.g then
for X,e in ipairs(aq.contacts)do if e.cid==c.h then e.trust=O((e.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=K(100,(a.Family.p.love or 50)+6)end
f.mood=O((f.mood or 60)+4,0,100)j=b(false,' The presents were welcome.')
end
if c.f then
for X,N in ipairs(a.Biz.firms)do if N.id==c.f then
local u=({1,1.12,1.25,1.4})[i]if u>1 then N.deal={m=u,w=8};j=j..b(false,' Orders: sales +')..F((u-1)*100)..b(false,'% for eight weeks.')end
end end
elseif A then
local au=F(A.weeklyPay*({0,0.1,0.25,0.45})[i])if au>0 then f.cash=f.cash+au;j=j..b(false,' Bonus $')..au..'.'end
local az=({0,1,3,6})[i]+(c.k=='study'and i>1 and 3 or 0)if az>0 then T.gainCraft(f,A.craftId or 3,az);j=j..' '..T.craftName(A.craftId or 3)..' +'..az..'.'end
if i==4 or i==3 and c.k=='study'then
f.hasRec=true
if(A.raises or 0)<6 then A.basePay=(A.basePay or A.weeklyPay)+(i==4 and 3 or 2);A.raises=(A.raises or 0)+1;A.weeklyPay=_.effectivePay(f,A.basePay,A.craftId or 3);j=j..b(false,' Your pay is now $')..A.weeklyPay..b(false,' a week.')end
elseif i==1 then f.stress=K(100,(f.stress or 0)+10);ar.next=s()+90 end
A.leaveUntil=0
end
a.log(b(false,'Business trip'),({b(false,'Back with nothing.'),b(false,'It went as usual.'),b(false,'The job is done.'),b(false,'A brilliant trip.')})[i])
av.push('trip_end',{c=c.c,g=i,m=j})end
end,
[2]=function(I,_,a_,b,ar,a,k,d7,ei,v,F)
return function(N)local aE,f=k.S(a.hero),a.person
if ar.cur then a.err=b(false,'You are on a trip already.');return false end
if not aE or aE~=N.cid then a.err=b(false,'The samples are in the firm\'s store: go there first.');return false end
if N.deal then a.err=b(false,'Orders from the last fair are not done yet.');return false end
local g=ar.place(aE,'fair')if not g then a.err=b(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local bW=14+F(d7(aE,g)*1.2)+4*a_.fair[3]
a.confirm(b(false,'Take the goods to a trade fair?'),k.title(k.Cities()[g])..b(false,', days: ')..a_.fair[3]..b(false,'. Tickets, a stall and a hotel: ')..a.dollars(bW)..b(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if f.cash+v(0,N.cash)<bW then a.err=b(false,'You need ')..a.dollars(bW)..'.';return end
_.guardLeaveTown(k.Cities()[g].cells[1],function()I.tx(function()a.Biz.payFrom(N,bW);if ei(g,'fair',a_.fair[3],0,N.id)then a.screen='mission'end;return true end)end)
end,b(false,'Go'))end
end,
[3]=function(dz,a_,b,w,ar,a,k,J,a9,s)
return function()local c=ar.cur
if not c then a.screen=k.S(a.hero)and'place'or'map';return end
local dk=s()>=c.e
a.header(b(false,'Business trip'),k.title(k.Cities()[c.c])..b(false,' · days left ')..a9())a.bold(16,76,b(false,'Done'),100,19)for e=1,c.n do local x=J(300/c.n);local o=120+(e-1)*x;if e<=c.p then a.ink(o,80,x-5,14)else a.box(o,80,x-5,14)end end
a.bold(424,76,c.p..'/'..c.n,50,19)local d=a.wrap(ar.msg or w(a_[c.k][2])..b(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if ar.away()then
for D,l in ipairs(dz)do
if(not l[10]or l[10]==c.k)and d<560 then
local c4=c.u[D]a.card(8,d,464,58,not c4 and not dk and function()ar.act(D)end or nil)a.bold(18,d+6,w(l[1]),440,18)a.text(18,d+31,c4 and b(false,'done')or l[2]..b(false,' h · energy -')..l[3]..(l[4]>0 and b(false,' · task +')..l[4]or l[4]<0 and b(false,' · task ')..l[4]or'')..(l[5]>0 and b(false,' · with luck')or''),440,16)
d=d+64
end
end
else a.wrap(b(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),d,444,24);d=d+80 end
local i=ar.grade()a.btn(8,622,464,58,b(false,'Go home · ')..({b(false,'failed'),b(false,'so-so'),b(false,'good'),b(false,'brilliant')})[i],function()
if dk or i>=3 then ar.back()else a.confirm(b(false,'Go home early?'),b(false,'The job is not done: there will be hardly any bonus.'),ar.back,b(false,'Go home'))end
end)a.bottom(a.go('place'))
end
end,
[4]=function(b,bQ,dZ,a,k)
return function(eZ)local f=a.person
local cT,t,m,cd=a.EduLaw,a.Politics,a.Biz,a.Jobs
if cT and(cT.prisonDays or 0)>0 then return b(false,'Prisoner')end
if t and t.mayorCid>0 then return b(false,'Mayor of ')..k.title(k.Cities()[t.mayorCid])end
local aU,n,c2
for X,N in ipairs(m and m.firms or{})do if N.illegal then c2=true else n=(n or 0)+1;if not aU or N.fmt*10+(N.level or 1)>aU.fmt*10+(aU.level or 1)then aU=N end end end
if aU then
local eY=aU.fmt==9 and b(false,'Department store owner')or aU.fmt>=5 and((aU.level or 1)>=3 and b(false,'Plant owner')or b(false,'Factory owner'))or aU.fmt>=3 and b(false,'Workshop owner')or b(false,'Business owner')
return eY..(n>1 and b(false,', firms: ')..n or'')end
if c2 then return b(false,'Shadow dealer')end
if cd and cd.current then return cd.current.posTitle or f.jobTitle or''end
if f.traits and f.traits.record and bQ.freed then return b(false,'Former prisoner')end
return bQ.vetText(f)or dZ.originTitle()end
end,
[5]=function(T,b,bQ,a,k,O,r,v)
return function(f,a8)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local aX,cG,c3=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if aX then a.Jobs.quit();aX.shiftsDone,aX.owed,cG=0,0,f.cash end
local eb=a.noEvents;a.noEvents=true
local bB=a.Week.newLedger(f)for X=1,a8 do
f.satiety=v(f.satiety,60);f.energy=v(f.energy,60);f.illness=0;f.health=v(f.health,45)bB.stopReason=nil;f.cash,f.rentDebt=v(f.cash,cG),c3
if a.Week.passNight(bB,'dorm')=='dead'then break end
end
a.noEvents=eb
if not f.alive then return''end
T.gainCraft(f,24,18);f.cash=v(f.cash,cG)+45;f.rentDebt=c3
f.stress=O((f.stress or 0)+28,0,100)local ay,h='',r(100)local dc=r(100)<=25+T.craftLevel(f,24)/4
if h<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return b(false,'You did not come back.')
elseif h<=30 then f.health=v(20,f.health-30);ay=b(false,'Wounded: a month in hospital. ')end
if aX and k.S(a.hero)==aX.cid then a.Jobs.current=aX;f.job,f.jobTitle=aX.roleId,aX.posTitle..' · '..(aX.employer or'');ay=ay..b(false,'Your post was kept for you. ')end
f.vet={y=a.year,w=1,m=dc and 1 or 0,live=1}bQ.add(b(false,'The front. ')..ay,true)return b(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..ay..(dc and b(false,'A medal on your chest. ')or'')..b(false,'How the war ends will be decided without you.')
end
end,
[6]=function(aq,b,R,av,a,k,r,J,v,K,s)
return function(a8)local g=k.S(a.hero)local aY=a8>7 and R.town(g)or g
R.from=nil
if aY and aY~=g then
R.from=g
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=k.cityHex(aY);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();k.updateRoutes()aq.onArrive(aY);if a.Store.swapActiveTown then a.Store.swapActiveTown(aY)end
a.log(b(false,'Court'),b(false,'Your town has no prison. A barred railway car took you to ')..k.title(k.Cities()[aY])..'.')end
if a8>7 and a.Purse then a.Purse.seize()end
R.act,R.resp,R.guard,R.dig,R.total,R.served='quiet',15+K(25,(a.Under and a.Under.rank or 0)*10),50,0,a8,0
R.terms,R.asked,R.next=R.terms+1,-99,s()+8+r(4)av.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local t=a.Politics
if t then
for g,N in pairs(t.fame)do t.fame[g]=N<0 and N or J(N*0.45)end
if a.Mayor then a.Mayor.fall(b(false,'The sentence is in force: you are no longer mayor.'))end
end
for X,c in ipairs(aq.contacts)do c.trust=v(5,J((c.trust or 14)*0.75))end
if R.terms<=2 then av.push(R.terms==2 and'jail_back'or'jail_first',{})else R.next=s()+3 end
end
end,
[7]=function(I,aA,T,b,R,a,O,r,J,s)
return function()local f=a.person
local H=a.Code.board()-R.served
if H>0 then return false,R.kind=='death'and b(false,'The board does not hear those sentenced to death.')or b(false,'You may ask in: ')..a.Code.span(H)..'.'end
if s()-R.asked<14 then return false,b(false,'The board meets every two weeks.')end
return I.tx(function()R.asked=s()local d4=O(R.guard-10+f.stats[5]*2+J(T.craftLevel(f,14)/3)-R.terms*8-(R.kills or 0)*12,3,92)
if r(100)<=d4 then
aA.prisonDays=1;R.kind,R.kill=nil,nil
a.err=b(false,'The board agreed: you are free tomorrow.')else a.err=b(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
end,
[8]=function(I,aA,b,R,a,k,J,v,K)
return function(Y)local f=a.person
return I.tx(function()R.e=nil
if Y then
local a9=aA.prisonDays
aA.prisonDays=0
local g=k.S(a.hero)or 1
local cx=aA.openCase(g,b(false,'Escape'),200,K(25*365,a9)+40+K(365,J(a9/4)),10)cx.kills=R.kills;R.kind,R.kill,R.kills=nil,nil,nil
if a.Past then a.Past.add(b(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=b(false,'You are out. Better cross the border within ten days.')a.screen=k.S(a.hero)and'place'or'map'else
R.dig=20;R.guard=v(0,R.guard-30)local aC=R.late(25);aA.prisonDays=aA.prisonDays+aC;R.total=R.total+aC;f.health=v(8,f.health-10)
a.err=b(false,'Caught in the yard. Term +')..a.Code.span(aC)..'.';a.screen='prison'end
return true
end)end
end,
[9]=function(dA,I,aA,b,R,w,a,k,K)
return function()local f=a.person
if not a.jailed()then a.screen=k.S(a.hero)and'place'or'map';return end
if R.e then a.screen='escape';return end
local q=aA.prisonDays
a.header(b(false,'Prison of ')..k.title(k.city(a.hero)),a.Code.left()..(R.terms>1 and b(false,' · sentence number ')..R.terms or''))a.bar(70,b(false,'Health'),f.health,100)a.bar(102,b(false,'Stress'),f.stress or 0,100)
a.bar(134,b(false,'Respect'),R.resp,100)a.bar(166,b(false,'Guards'),R.guard,100)a.bold(16,202,b(false,'How the days are spent'),448,19)for D,l in ipairs(dA)do
local d=230+(D-1)*60
local dj=R.act==l[1]a.card(8,d,464,55,function()I.tx(function()R.act=l[1]end)end)
if dj then a.box(11,d+3,458,49);a.box(12,d+4,456,47)end
a.bold(20,d+5,(dj and'● 'or'')..w(l[2])..(l[1]=='dig'and R.dig>0 and' · '..R.dig..'%'or''),440,19)a.text(20,d+30,w(l[3]),440,16)end
a.btn(8,598,110,56,b(false,'Day'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b(false,'Week'),function()a.Week.advanceTurn(K(7,q))end)a.btn(244,598,110,56,b(false,'Month'),function()a.Week.advanceTurn(K(30,q))end)a.btn(362,598,110,56,q<365 and b(false,'To the end')or b(false,'Year'),function()a.Week.advanceTurn(K(365,q))end)
if R.dig>=100 then a.btn(8,660,149,56,b(false,'Escape!'),function()a.confirm(b(false,'Escape tonight?'),b(false,'If caught, the term grows by a tenth. If you get away, this country will look for you.'),R.escape,b(false,'Escape'))end)
else a.btn(8,660,149,56,b(false,'Parole'),function()local Y,u=R.parole();if not Y then a.err=u end end)end
a.btn(165,660,150,56,b(false,'Petitions'),a.go('plea'))a.btn(323,660,149,56,b(false,'Menu'),a.go('menu'))a.text(16,728,b(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,b(false,'and public service for three years.'),448,17)end
end,
[10]=function(b,y,S,a,s)
return function(g)local f=a.person
local aW=a.Past and a.Past.hero(f)or 0
local am=aW>0 and 35 or 45
local d5=not(f.traits and f.traits.record)or s()-(a.Past and a.Past.freed or 0)>=1095
return{{b(false,'school certificate'),(f.edu or 1)>=2},{b(false,'fame ')..S.getFame(g)..b(false,' of ')..am,S.getFame(g)>=am},{b(false,'half a year of work')..(aW>0 and b(false,' (not for a war hero)')or''),aW>0 or(f.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b(false,'you live in this town'),f.housing~='none'and f.homeCid==g},{b(false,'no record in the last 3 years'),d5},{b(false,'no pending case'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(false,'deposit ')..a.dollars(y.deposit(g)),f.cash>=y.deposit(g)},}end
end,
[11]=function(I,aN,b,y,S,a,k,s)
return function(g)for X,c in ipairs(y.checks(g))do if not c[2]then return false,b(false,'Condition not met: ')..c[1]..'.'end end
if S.mayorCid>0 then return false,b(false,'You are already a mayor.')end
if s()-S.lastRunDay<182 then return false,b(false,'Next election in ')..(182-s()+S.lastRunDay)..b(false,' days')end
return I.tx(function()local f=a.person
f.cash=f.cash-y.deposit(g)S.lastRunDay=s()y.camp={cid=g,day=s()+28,pts=0,deb=s()+12}
a.log(b(false,'Election'),b(false,'You are a candidate for mayor. The vote is in 4 weeks, your rival is ')..aN.mayor(k.Cities()[g])..'.')return true
end)end
end,
[12]=function(b,y,S,a)
return function(cZ,a8)if y.camp then
y.camp=nil
a.log(b(false,'Election'),b(false,'You were struck off the ballot because of the criminal case.'))end
local g=S.mayorCid
if g<=0 then return end
S.changeApproval(g,-25)a.log(b(false,'Scandal'),b(false,'The papers: a case against the mayor, ')..a.lower(cZ)..b(false,'. Approval -25%.'))if a8>=21 or S.approval[g]<35 then y.fall(b(false,'The council dismissed you pending trial: ')..a.lower(cZ)..'.')end
end
end,
[13]=function(b,y,S,a,O,r,F)
return function(f,g)local X,X,bS=S.ensureCityGov(g)local b6=O(F(bS*0.82+8-y.susp/4)+r(9)-5,5,92)y.terms=y.terms+1
if y.terms>=3 then y.fall(b(false,'Three terms are the legal limit. The town thanks you.'));return end
if b6>=51 then
S.termWeeksLeft=52
a.log(b(false,'Election'),b(false,'Re-elected with ')..b6..'%.')if a.Past then a.Past.add(b(false,'Re-elected mayor: ')..b6..'%.')end
else y.fall(b(false,'The term is over and the election lost: ')..b6..'%.')end
end
end,
[14]=function(b,y,cV,S,av,a,k,r,J,v,K,s)
return function(f,g,bB)local n=y.mood(g)if S.approval[g]>65 then n=n-1 end
if k.S(a.hero)~=g then y.away=y.away+1;if y.away>=2 then n=n-4 end else y.away=0 end
if y.debt>0 then y.debt=v(0,y.debt-(y.debtWk or 1));if y.debt==0 then y.debtWk=nil end end
y.susp=v(0,y.susp-1)if y.susp>8 and r(100)<=y.susp/3+K(10,y.took/S.base(g)*20)then
local bI=y.took
a.Purse.owe(g,bI)local cx=a.EduLaw.openCase(g,bI>0 and b(false,'Embezzlement')or b(false,'Corruption'),120+J(K(bI,4000000)/4),a.Purse.term(g,bI),7);if a.Code.grand(g,bI)then cx.grand=1 end
if bB then bB.stopReason=b(false,'Auditors found traces of bribes. A trial is set.')end
y.susp=0
return 0
end
if s()>=y.next and k.S(a.hero)==g and S.mayorCid==g then
local e=cV[r(#cV)]if e~=y.last and av.push(e,{c=g})then y.last=e;y.next=s()+12+r(12)end
end
return n
end
end,
[15]=function(I,T,b,dK,y,S,w,a,k,r,ed,J,v,K,s)
return function()local g=S.mayorCid
local f=a.person
if g<=0 or k.S(a.hero)~=g then a.screen='politics';return end
local p=k.Cities()[g]local eT,cN,bS=S.ensureCityGov(g)local eE,eL,de=S.cityBudgetNumbers(g)
local function aw(aV)return function()local Y,u=aV();if not Y then a.err=u or b(false,'Not now.')end end end
a.header(b(false,'Town Hall: ')..k.title(p),b(false,'treasury ')..a.Purse.short(cN)..b(false,' · approval ')..bS..'%')
a.tabs({b(false,'Budget'),b(false,'Works'),b(false,'Affairs'),b(false,'The town')})if a.filter==1 then
local d=206
for X,a5 in ipairs(dK)do
local b1,ec=y.level(g,a5[1]),ed(p,a5)a.bold(14,d+4,w(a5[2]),226,19)if ec then
for e=1,6 do local o=14+(e-1)*26;if b1>=e*25 then a.ink(o,d+33,22,12)else a.box(o,d+33,22,12)end end
a.text(176,d+29,b1..'%',50,18)a.bold(222,d+28,a.Purse.short(y.cost(g,a5)),92,18,true)a.hit(8,d,306,56,function()a.Purse.go('line',a5[1])end,w(a5[2]))a.btn(318,d+4,74,48,'-',aw(function()return y.change(g,a5[1],-25)end))a.btn(398,d+4,74,48,'+',aw(function()return y.change(g,a5[1],25)end))
else
a.text(14,d+30,b(false,'none in town, people travel'),296,16)a.btn(318,d+4,154,48,b(false,'Build'),function()a.filter=2 end)end
a.line(14,d+57,466,d+57)d=d+61
end
a.bold(14,d+12,b(false,'Tax ')..eT..'%',226,20)
a.btn(244,d+4,110,48,'-2%',aw(function()return S.adjustTax(g,-2)end))a.btn(362,d+4,110,48,'+2%',aw(function()return S.adjustTax(g,2)end))d=d+60
a.text(14,d,b(false,'taxes ')..a.Purse.short(eE)..b(false,' · spending ')..a.Purse.short(eL)..b(false,' · result ')..(de>=0 and'+'or'')..a.Purse.short(de)..b(false,'/wk'),452,18)
local aK=y.mood(g)a.wrap(b(false,'Mood from the budget: ')..(aK==0 and'0'or(aK>0 and'+'or'')..string.format('%.1f',aK))..b(false,'% a week. Below 50% half of the institutions close, at 0% all of them.'),d+26,444,22,3)
elseif a.filter==2 then
local d=206
local ax,l,H=a.Town.menu(g,0,7,606)local dt=a.Town.site(g)for h=l,H do
local u=ax[h]local j=u[1]local i=type(j)=='number'and(p.services[j]or p.business[j])local bU,b8=0,nil
for X,E in pairs(a.Town.own[g]or{})do if E.k=='m'and E.s==tostring(j)then if E.w then b8=K(b8 or 99,E.w)else bU=bU+1 end end end
local by=j=='park'and bU+((p.class or 1)>=2 and not(a.Works.gone[g]or{})['park:1']and 1 or 0)or v(i and i.open or 0,bU)a.bold(14,d+3,w(u[2]),300,19)a.text(14,d+28,(b8 and(b(false,'building, weeks: ')..b8)or(by>0 and b(false,'have: ')..by or b(false,'none')))..' · '..a.Town.effect(g,u),316,16)
local b0=dt and a.Works.plan(g,dt,'build',tostring(j),'city')a.btn(336,d+2,136,48,b0 and a.Purse.short(a.Works.usual(g,b0))or b(false,'no land'),function()if b0 then a.Works.tender(b0)else a.err=b(false,'There is no free land left: something must go.')end
end)a.line(14,d+53,466,d+53)d=d+56
end
a.btn(8,664,228,56,b(false,'Plan: raze, repair'),function()a.Town.show(g)end)a.btn(244,664,228,56,b(false,'All buildings'),function()a.Town.cid=g;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b(false,'Approval'),bS,100)a.text(16,246,b(false,'Weeks to the election: ')..S.termWeeksLeft..b(false,' · salary $')..S.mayorSalary()..b(false,'/wk · term ')..(y.terms+1)..b(false,' of 3'),448,17)
local d=276
local function H(eq,aV)a.btn(8,d,464,54,eq,aV);d=d+60 end
H(b(false,'Receive citizens · 3 h · approval +4'),aw(function()if s()-y.meet<7 then return false,b(false,'Reception is once a week.')end
if not a.Week.spend(180)then return false,a.err end
return I.tx(function()y.meet=s();S.changeApproval(g,4);T.gainCraft(f,16,2);f.stress=K(100,(f.stress or 0)+5);a.err=b(false,'Forty people, thirty-eight requests and one thank-you.');return true end)
end))H(b(false,'Ask the capital for money · 2 h'),aw(function()if s()-y.grant<90 then return false,b(false,'Once in three months. Wait ')..(90-s()+y.grant)..b(false,' days.')end
if not a.Week.spend(120)then return false,a.err end
return I.tx(function()y.grant=s()local Y=r(100)<=35+J(T.craftLevel(f,16)/2)+f.stats[5]*2
local n=S.big(g,120+(p.class or 1)*110)if Y then S.treasury[g]=cN+n;a.err=b(false,'The capital gave ')..a.dollars(n)..'.'else a.err=b(false,'The capital replied: "Hold on."')end
return true
end)end))H(y.debt>0 and b(false,'Town loan: left ')..a.dollars(y.debt)or b(false,'Take a town loan of ')..a.dollars(S.big(g,600)),aw(function()if y.debt>0 then return false,b(false,'Repaid at ')..a.dollars(y.debtWk or 1)..b(false,' a week.')end
return I.tx(function()y.debt,y.debtWk=S.big(g,690),S.big(g,24);S.treasury[g]=cN+S.big(g,600);a.err=b(false,'The treasury is refilled. Repay ')..a.dollars(y.debtWk)..b(false,' a week, with interest.');return true end)
end))a.btn(8,d,228,54,b(false,'Take from the treasury'),function()a.Purse.go('steal')end)a.btn(244,d,228,54,b(false,'Flee abroad'),function()a.Purse.go('flee')end);d=d+60
a.btn(8,d,228,54,b(false,'Give to the town'),function()a.Purse.go('gift')end)
a.btn(244,d,228,54,b(false,'Resign'),function()a.confirm(b(false,'Resign as mayor?'),b(false,'No election for half a year.'),function()I.tx(function()y.fall(b(false,'You resigned.'));a.screen='politics';return true end)end,b(false,'Resign'))
end);d=d+60
if S.lastActionMsg then d=a.wrap(S.lastActionMsg,d+6,444,22,3)end
a.wrap(b(false,'Below 22% approval or a treasury a week of taxes in the red the council removes you. Two weeks out of town cost votes too.'),v(d+6,660),444,21,3)
else
local q=p.d
local d=212
local function b5(n,ae)a.bold(16,d,n,170,19);for e=1,10 do local o=190+(e-1)*22;if e<=ae then a.ink(o,d+4,18,14)else a.box(o,d+4,18,14)end end;a.bold(416,d,tostring(ae),50,20,true);d=d+36 end
b5(b(false,'Health care'),q.care);b5(b(false,'Cleanliness'),q.clean);b5(b(false,'Safety'),q.safe);b5(b(false,'Roads'),q.road)
d=d+6
local function aR(l,H)a.text(16,d,l,270,18);a.bold(280,d,tostring(H),186,19,true);d=d+30 end
aR(b(false,'People'),a.num(q.pop));aR(b(false,'Looking for work'),a.num(q.seek));aR(b(false,'Poor'),a.num(q.poor));aR(b(false,'Firms'),a.num(p.firms))
aR(b(false,'Born and died a year'),a.num(q.births)..' / '..a.num(q.deaths))local W,ad=a.Past.ruinText(g)if W then d=a.wrap(b(false,'The town is recovering: ')..W..'.',d+4,444,22,2)end
a.btn(8,648,228,60,b(false,'Town plan'),function()a.Town.show(g)end)
a.btn(244,648,228,60,b(false,'All figures'),function()a.Town.cid=g;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
end,
[16]=function(aN,ai,bR)
return function(g,D,eB)local E=ai.plan(g)[D]local W={k='lot',c=eB}if E.t=='obj'then W.b,W.bk='bld',E.k
elseif E.t=='park'or E.t=='church'or E.t=='bank'or E.t=='club'then W.b,W.bk='bld',E.t
elseif E.t=='own'and E.o.k=='m'then W.b,W.bk='bld',tonumber(E.o.s)or E.o.s
elseif E.t=='own'and E.o.k=='clear'then W.b=nil
elseif E.t=='free'then W.b=nil
elseif ai.LAND[E.t]then W.b=E.t
else return false end
bR.drop(g,E)ai.own[g]=ai.own[g]or{}ai.own[g][D]=W
ai.touch();aN.refresh()return true
end
end,
[17]=function(I,ap,ai,a,k,bR,v,F)
return function(g,D)local E=ai.plan(g)[D]local h=E.t=='own'and E.o
if not h or h.k~='firm'then return false end
local N,n=bR.firm(h.f)if not N then return false end
return I.tx(function()if(N.acqK or 0)>0 then bR.drop(g,{t='obj',k=N.acqK,u=N.acqU})end
local eJ=ap.retail(N)ap.closeAndSellFirm(n)ai.own[g][D]={k='lot',b='bld',bk=eJ and 19 or 13,c=v((ai.own[g][D]or{}).c or 0,F(ai.land(g,D)+(a.Items.homePrice(k.Cities()[g])or 400)*0.3))}for A,C in pairs(ai.own[g])do if C.f==N.id and C.k~='lot'then ai.own[g][A]={k='lot',b='bld',bk=13,c=v(C.c or 0,20)}end end
ai.touch()return true
end)end
end,
[18]=function(I,b,t,S,a,k,r,d8,eh,aF,bA,v,K,s,F,bd,ds,eS)
return function(g,h,n)local f=a.person
if f.cash<n then return false,b(false,'You are short of ')..a.dollars(n-f.cash)..'.'end
if s()-d8(g,h)<60 then return false,b(false,'You have been shown the door. Wait a couple of months.')end
if(h.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return I.tx(function()local a6,am=bd(g,h),t.need(g,h)
h.n=(h.n or 0)+1
if not eS(g,h)then
bA(g,h,0);ds(g,h)S.addFame(g,-5)if r(100)<=20+t.law(g)*5 then
a.EduLaw.openCase(g,b(false,'Attempted bribery'),F(K(n,400)/2),15,7)t.msg=aF(h)and a6..b(false,' counts the money aloud, before witnesses. The witnesses stood behind the wardrobe. You get the money back, the trial is in a week.')
or a6..b(false,' presses a button under the desk. A policeman walks in. You keep the money, but the trial is in a week.')else t.msg=a6..b(false,' looks at the envelope, then at you: "Take it. And close the door from the outside."')end
a.log(aF(h)and b(false,'Police')or b(false,'Town Hall'),b(false,'The bribe was refused.'))return true
end
if n<am then
bA(g,h,1)if h.n>=4 or n<am*0.2 and h.n>=2 then
ds(g,h)t.msg=a6..b(false,' stands up: "We are wasting public time." Better stay away for a couple of months.')
else
h.say=n<am*0.35 and b(false,'"Is this for tea? I do not drink tea." The sum offended him.')or n<am*0.7 and b(false,'"I am hard of hearing. Speak louder, much louder."')
or b(false,'"I almost heard you. Just a little louder."')end
return true
end
f.cash=f.cash-n
bA(g,h,1)if h.k=='plot'then t.take(g,h.i,n)elseif h.k=='permit'then t.perm[t.key(g,h.f,h.b)]={t=s()+180,d=h.d};if t.app and t.app.c==g then t.app=nil end
elseif h.k=='case'then a.EduLaw.legalCase=nil
elseif h.k=='roof'then t.roof[g]={e=t.epoch(g),t=s()+180}elseif aF(h)then local aa=a.Street.get();aa.cop[g]=t.chiefEra(g);local U=k.Cities()[g].country;aa.heat[U]=v(0,(aa.heat[U]or 0)-20)end
t.trail[#t.trail+1]={c=g,s=n,r=eh(g,h,n),w=12,h=aF(h)and 1 or nil}t.msg=a6..(h.k=='plot'and b(false,' picks up the phone: "Declare the building unsafe. Yes, today." The plot is yours, now call a contractor.')
or h.k=='permit'and b(false,' stamps it without looking: "The environment is in good hands." The permit is valid for half a year.')or h.k=='roof'and b(false,' draws a circle on the town map and writes in it: "All quiet here." For half a year it will be.')
or aF(h)and b(false,' puts the envelope in the safe and the glasses in a pocket. Without them he sees far worse. Now an envelope is due every week: ')..a.dollars(t.chiefFee(g))..'.'
or b(false,' leafs through the file and drops it into the fireplace. "What case? I see no case."'))a.log(aF(h)and b(false,'Police')or b(false,'Town Hall'),(aF(h)and b(false,'You came to terms with the police chief: ')or b(false,'You came to terms with the mayor: '))..a.dollars(n)..'.')
return true
end)end
end,
[19]=function(I,b,t,S,ai,a,k,O,aF,ep,v,bd)
return function()local g,h,f=k.S(a.hero),t.deal,a.person
if not g or not h or S.mayorCid==g and not aF(h)or h.k=='case'and not a.EduLaw.legalCase and not t.msg then a.screen=g and'place'or'map';return end
local p=k.Cities()[g]local bT=h.back or h.k=='plot'and'town'or h.k=='permit'and'permit'or'place'a.header(b(false,'A talk without witnesses'),k.title(p))local a6,e=bd(g,h),ep(g,h)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=a6,cid=g,craftId=aF(h)and 24 or 16,slot=aF(h)and 71 or 70},nil)
a.bold(136,78,(aF(h)and b(false,'Police chief ')or b(false,'Mayor '))..a6,334,20)a.text(136,108,e==nil and b(false,'Takes money or not: unknown')or e and b(false,'They say: takes. And is building a villa')or b(false,'They say: honest. A pity'),334,17)
a.text(136,134,b(false,'Order in the country: ')..t.lawWord(g),334,17)a.text(136,160,b(false,'In the town ')..p.d.safe..'/10 · '..b(false,'you have ')..a.dollars(f.cash),334,17)if t.msg then
local d=a.wrap(t.msg,216,444,27)
a.btn(8,v(380,d+24),464,68,b(false,'Go on'),function()t.msg,t.deal=nil,nil;a.screen=h.k=='permit'and not h.back and'business'or bT end)a.bottom(function()t.msg,t.deal=nil,nil;a.screen=bT end)return
end
if aF(h)and t.paid(g)then
a.wrap(b(false,'"All quiet, the town is asleep. And you go along." Every week it costs ')..a.dollars(t.chiefFee(g))..'.',216,444,27)
a.btn(8,400,464,62,b(false,'Stop paying'),function()I.tx(function()a.Street.get().cop[g]=nil;return true end)end)a.bottom(a.go(bT));return
end
local bl=h.k=='plot'and b(false,'You need the whole plot, to be cleared: ')..ai.nameOf(g,h.i)or h.k=='case'and b(false,'You need the case closed: ')..a.lower(a.EduLaw.legalCase.charge)
or h.k=='permit'and b(false,'You need a permit: ')..t.title(h.f,h.b)or h.k=='roof'and(t.roofed(g)and b(false,'Already covers you, days left: ')..t.roofed(g)..b(false,'. You may extend it')or b(false,'Let him not notice your illegal business for half a year'))
or b(false,'Let the police look the other way: fewer raids, less searching')local d=a.wrap(h.say or bl..'.',208,444,24,3)local l,H=a.Odds.guess(t.need(g,h),g*83+(aF(h)and 1 or 2))
d=a.wrap(l and e~=false and b(false,'You would say such a person wants ')..a.dollars(l)..b(false,' to ')..a.dollars(H)..'.'or b(false,'What he wants is unknown. A plain envelope is enough for some, a whole pack is too little for others.'),v(d+4,262),444,21,2)
local function aw(aV)return function()local Y,u=aV();if not Y then a.err=u or b(false,'Not now.')end end end
d=v(d+6,312)if e==nil then a.btn(8,d,464,52,b(false,'Ask around first · 2 h, $5'),aw(function()return t.ask(g,h)end))end
h.sum=O(h.sum or 50,5,v(5,f.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(h.sum),448,30,true)local ab=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 5
for A=0,2 do local n=ab*({1,5,20})[A+1]a.btn(8+A*156,428,152,50,'+'..n,function()h.sum=h.sum+n end)
a.btn(8+A*156,482,152,50,'-'..n,function()h.sum=v(5,h.sum-n)end)end
a.btn(8,540,464,64,b(false,'Put into the envelope ')..a.dollars(h.sum),function()if(h.n or 0)>0 then aw(function()return t.offer(g,h,h.sum)end)();return end
a.confirm(b(false,'Offer a bribe?'),a.dollars(h.sum)..b(false,'. An honest one refuses and may call the police. One who takes does it at once, but for three months it may come to light: then a trial.'),aw(function()return t.offer(g,h,h.sum)end),b(false,'Offer'))
end)a.wrap(b(false,'A generous envelope covers the secretary too: the more you give, the less they talk. With a new person in the office you start again.'),612,444,21,4)
a.bottom(a.go(bT))end
end,
[20]=function(S,dU,ai,a,k,O,v,K,F)
return function(g,N,H,q,cn)local p=k.Cities()[g]local c,n=p.class or 1,ai.districts(p)local br,c6=q==1 and n>1,q==n and n>1 or n==1
local bu=p.d or{}local eD=(bu.poor or 0)/v(1,bu.pop or 1)
local en=(bu.seek or 0)/v(1,(bu.seek or 0)+(bu.work or 0))local ad={}local function x(ae,bD,bw)ae=F(ae);if ae~=0 then ad[#ad+1]={ae,bD,bw}end;return ae end
local j=62
j=j+x(-dU[H]*(N==3 and 6 or 11)*(br and 1.7 or c6 and 0.6 or 1)*(cn and 0.4 or 1),'дым и грохот','smoke and noise')
j=j+x(-(c-1)*(br and 13 or c6 and 2 or 6),br and'центр богатого города'or'город небедный',br and'the centre of a rich town'or'the town is not poor')j=j+x(K(26,eD*45),'городу нужны деньги','the town needs money')j=j+x(K(24,en*170),'людям нужна работа','people need jobs')
local cH=a.Ward.info(g,q).wealth
if n>1 then j=j+x((5-cH)*2,cH>5 and'район богатый'or'район бедный',cH>5 and'a rich district'or'a poor district')end
if br and c>=2 then j=j+x(-10,'жители центра напишут жалобу','the centre will complain')end
j=j+x(K(8,S.getFame(g)/8),'вас здесь знают','you are known here')if a.person.traits and a.person.traits.record then j=j+x(-12,'у вас судимость','you have a record')end
table.sort(ad,function(o,d)return math.abs(o[1])>math.abs(d[1])end)return O(j,2,97),ad
end
end,
[21]=function(I,b,t,a,r,s)
return function(g,N,H,q,cn)local f,n=a.person,t.fee(g)if t.app then return false,b(false,'One paper is already being considered.')end
local e=t.key(g,N,H)if(t.deny[e..':'..q]or 0)>s()then return false,b(false,'Refused here. Again in ')..(t.deny[e..':'..q]-s())..b(false,' days, or another district.')end
if f.cash<n then return false,b(false,'You need ')..a.dollars(n)..'.'end
if not a.Week.spend(60)then return false,a.err end
return I.tx(function()f.cash=f.cash-n
t.app={c=g,f=N,b=H,d=q,k=cn and 1 or nil,t=s()+6+r(9)}a.log(b(false,'Papers'),b(false,'Application filed: ')..t.title(N,H)..'.')return true
end)end
end,
[22]=function(b,t,a,r,s)
return function()local l=t.app
if not l then return end
t.app=nil
local e=t.key(l.c,l.f,l.b)local c,ad=t.chance(l.c,l.f,l.b,l.d,l.k)local j
if r(100)<=c then t.perm[e]={t=s()+180,d=l.d,k=l.k};j=b(false,'Permit granted: ')..t.title(l.f,l.b)..b(false,'. Valid for half a year.')
else
t.deny[e..':'..l.d]=s()+60
local W;for X,o in ipairs(ad)do if o[1]<0 then W=b(o[2],o[3]);break end end
j=b(false,'Refused: ')..t.title(l.f,l.b)..(W and b(false,'. Reason: ')..W or'')..'.'end
a.log(b(false,'Papers'),j)return j
end
end,
[23]=function(ap,b,t,a)
return function(g,N,H)local o=t.granted(g,N,H)if not o then return false,b(false,'A town permit is needed.')end
local cq=o.k and t.filterCost(N)or 0
if a.person.cash<ap.FORMATS[N][4]+ap.start(N)+cq then return false,b(false,'You need ')..a.dollars(ap.FORMATS[N][4]+ap.start(N)+cq)..'.'end
local Y,C=ap.openNew(g,N,ap.start(N),nil,false,H)if not Y then return false,C end
a.person.cash=a.person.cash-cq
t.perm[t.key(g,N,H)]=nil
t.settle(ap.firms[#ap.firms],o)return true
end
end,
[24]=function(I,ap,b,t,S,ai,a,k,O,J,v,K,s)
return function()local g,h=k.S(a.hero),t.pick
local p=g and k.Cities()[g]if not p or p.ghost or not h then a.screen='business';return end
local n=ai.districts(p)h.d=O(h.d or n,1,n)local aT=ap.chosenBranch or 1
a.header(b(false,'A permit for production'),t.title(h.f,aT))local l=t.app
if l then
a.wrap(b(false,'The committee is considering: ')..t.title(l.f,l.b)..', '..k.title(k.Cities()[l.c])..b(false,'. The answer in days: ')..v(1,l.t-s())..'.',90,444,28)
if l.c==g and S.mayorCid~=g then a.btn(8,230,464,62,b(false,'Talk to the mayor'),function()t.go({k='permit',f=l.f,b=l.b,d=l.d})end)end
a.btn(8,304,464,62,b(false,'Withdraw the application'),function()I.tx(function()t.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local o=t.granted(g,h.f,aT)if o then
a.wrap(b(false,'The permit is here: ')..a.Ward.name(g,o.d or 1)..b(false,', days left ')..o.t-s()..b(false,'. The business will open in this district, the plot is set aside.')..(o.k and b(false,' The paper demands filters: another ')..a.dollars(t.filterCost(h.f))..'.'or''),90,444,27)
local c7=ap.FORMATS[h.f][4]+ap.start(h.f)+(o.k and t.filterCost(h.f)or 0)a.btn(8,260,464,70,b(false,'Open · ')..a.dollars(ap.FORMATS[h.f][4]+ap.start(h.f)+(o.k and t.filterCost(h.f)or 0)),function()if a.person.cash<c7 then ap.credit(c7,a.upper(t.title(h.f,aT)),function()return t.open(g,h.f,aT)end);return end
local Y,u=t.open(g,h.f,aT)if Y then a.screen='business';a.filter=1;a.navFilter=true else a.err=u end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b(false,'Where to put it'),448,20)local x=J(464/n)for e=1,n do
a.btn(8+(e-1)*x,102,x-4,54,n==1 and b(false,'By the village')or a.Ward.name(g,e),function()h.d=e end)
if e==h.d then a.ink(14+(e-1)*x,148,x-16,5)end
end
a.btn(8,166,464,54,(h.k and'● 'or'○ ')..b(false,'Fit filters · ')..a.dollars(t.filterCost(h.f)),function()h.k=not h.k end)local c,ad=t.chance(g,h.f,aT,h.d,h.k)a.bar(236,b(false,'Chance'),c,100)
local d=280
for e=1,K(5,#ad)do a.bold(16,d,(ad[e][1]>0 and'+'or'')..ad[e][1],60,19);a.text(80,d,b(ad[e][2],ad[e][3]),384,19);d=d+28 end
d=432
local function aw(aV)return function()local Y,u=aV();if not Y then a.err=u or b(false,'Not now.')end end end
a.btn(8,d,464,62,b(false,'File the application · 1 h, ')..a.dollars(t.fee(g)),aw(function()return t.file(g,h.f,aT,h.d,h.k)end))if S.mayorCid==g then
a.btn(8,d+72,464,62,b(false,'Sign it yourself'),function()
a.confirm(b(false,'Sign it yourself?'),b(false,'Quick, but the town will see the mayor serving himself. Approval falls and the auditors may take interest.'),function()t.sign(g,h.f,aT,h.d)end,b(false,'Sign'))
end)else a.btn(8,d+72,464,62,b(false,'Talk to the mayor'),function()t.go({k='permit',f=h.f,b=aT,d=h.d})end)end
a.wrap(b(false,'The answer comes in a week or two. After a refusal choose another district or branch, or try here again in two months.'),d+148,444,23,4)
a.bottom(a.go('business'))end
end,
[25]=function(I,b,y,t,S,dX,w,a,v)
return function()local E=t.office()if not E then a.screen='deals';return end
local g=E=='mayor'and S.mayorCid or t.clerk().cid
a.header(b(false,'How you serve'),E=='mayor'and b(false,'you are the mayor')or t.clerk().posTitle)local d=78
for X,j in ipairs(dX)do
a.card(8,d,464,124,function()I.tx(function()t.st=j[1];return true end)end)if t.st==j[1]then a.box(11,d+3,458,118)end
a.bold(20,d+10,(t.st==j[1]and'● 'or'○ ')..w(j[2])..(j[1]=='take'and' · +'..a.dollars(t.income(g))..b(false,'/wk')or''),430,21)a.wrap(w(j[3]),d+42,432,23,3)d=d+134
end
local q=E=='mayor'and y.susp or t.dirt
a.bar(d+6,b(false,'Traces'),q,100)a.wrap((t.st=='honest'and E=='clerk'and b(false,'Weeks to the rise: ')..v(1,12-t.honor)..'. 'or'')
..b(false,'Order in the country: ')..t.lawWord(g)..b(false,'. The stricter it is, the sooner traces are found.'),d+46,444,24,3)a.bottom(a.go('deals'))end
end,
[26]=function(aM,I,m,aA,b,w,a,k,r,bj,v,s)
return function(e)local f,g=a.person,k.S(a.hero)local C,D=m.find(f,e)if not C or not g then return false end
if bj(C)then return false,b(false,'The treatment still holds.')end
local aa,aQ=aA.localClinicState(g)if aa~='open'then return false,aQ end
local n=m.price(e,C.s)if f.cash<n then return false,b(false,'You need ')..a.dollars(n)..'.'end
if not a.Week.spend(240)then return false,a.err end
return I.tx(function()f.cash=f.cash-n
local c0,el,d6=m.odds(e,C.s)local W=r(100)if W<=d6 then m.die(e,b(false,'The operation took three hours. The surgeon did all he could.'));return true end
if aM[e][5]then f.energy=v(5,f.energy-40)end
local h=r(100)if h<=c0 then table.remove(f.ail,D);m.msg=w(aM[e][1])..b(false,': cured.')elseif h<=c0+el then C.h=s()+182;C.s=v(1,C.s-1);m.msg=w(aM[e][1])..b(false,': it has gone quiet. Repeat the treatment in half a year.')
else C.f=s();m.msg=w(aM[e][1])..b(false,': it did not help. You may try again.')end
a.log(b(false,'Hospital'),m.msg)return true
end)end
end,
[27]=function(I,m,aA,b,a,k,s)
return function()
local f,g=a.person,k.S(a.hero)if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aQ=aA.localClinicState(g)if aa~='open'then return false,aQ end
if f.cash<8 then return false,b(false,'The check-up costs $8.')end
if not a.Week.spend(120)then return false,a.err end
return I.tx(function()f.cash=f.cash-8;f.exam=s()local n=0
for X,C in ipairs(f.ail or{})do if not C.v then n=n+1;C.v=1 end end
m.msg=n>0 and b(false,'The doctor frowned and wrote something down. An illness you did not know of was found.')or b(false,'The doctor listened, tapped and said "Fit". Nothing new was found.')
return true
end)end
end,
[28]=function(I,m,aA,b,a,k,v)
return function()
local f,g=a.person,k.S(a.hero)local h=f.inj
if not h or h.c then return false,b(false,'The injury is being treated.')end
if not g then return false,b(false,'Doctors are found in towns.')end
local aa,aQ=aA.localClinicState(g)
if aa~='open'then return false,aQ end
if f.cash<12 then return false,b(false,'You need $12.')end
if not a.Week.spend(120)then return false,a.err end
return I.tx(function()f.cash=f.cash-12;h.c=1;h.w=v(1,math.ceil(h.w*0.6));m.msg=b(false,'Plaster and bandages. It will heal faster and cleanly.');return true end)
end
end,
[29]=function(m,b,a,r,es)
return function(em)local f=a.person
if not f or not f.alive or a.noEvents then return end
if es(em*0.012*(a.year<1960 and 1.3 or 1))then
if r(100)<=14 then m.die('crash',b(false,'A wet road, a lorry coming the other way. The watch stopped at 16:40.'));return end
a.err=m.hurt(f,({'ribs','head','leg','arm'})[r(4)],b(false,'An accident on the way.'))if a.Maim and r(100)<=7 then a.err=a.Maim.give(f,({'leg','lame','eye','arm'})[r(4)],b(false,'An accident on the way.'))or a.err end
end
end
end,
[30]=function(aM,m,b,w,a,k,bj,K)
return function(f)local ad,j={},0
local function x(n,bD,bw)if n>=0.1 then j=j+n;ad[#ad+1]={n,b(bD,bw)}end end
x(m.ageRisk(f),'возраст','age')
for X,C in ipairs(f.ail or{})do
if C.v or C.s>=2 then local q=aM[C.k];if q[3]>0 and not bj(C)then x(C.s==3 and K(90,q[3]*40)or C.s==2 and q[3]*9 or q[3]*2.5,a.lower(w(q[1])),a.lower(w(q[1])))end end
end
local A,p=a.Jobs and a.Jobs.current,k.city(a.hero)if A and(A.load or 1)>=2 then x((A.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'опасная работа','dangerous work')end
if(f.health or 80)<40 then x((40-f.health)*0.8,'слабое здоровье','poor health')end
if(f.illness or 0)>=2 then x(f.illness*12,'тяжёлая болезнь','a serious illness')end
if(f.satiety or 60)<20 then x(15,'голод','hunger')end
if f.housing=='none'and not f.tent then x(4,'ночёвки на улице','nights in the open')end
if p and p.d and p.d.safe and p.d.safe<=4 then x((5-p.d.safe)*0.22,'опасный город','a dangerous town')end
x(0.6,'случай','chance')table.sort(ad,function(o,d)return o[1]>d[1]end)return K(99,j),ad
end
end,
[31]=function(aM,m,T,dF,b,dW,w,a,k,bj,K,s,F)
return function()local f=a.person
local W,ad=m.risk(f)a.header(b(false,'Health'),a.years(T.age(f))..b(false,' · the most health ')..T.healthCap(f))a.bar(76,b(false,'Health'),f.health,100)a.bold(16,108,b(false,'Risk to die within a year: ')..(W<1 and'<1'or tostring(F(W)))..'%',448,22)
local j=''for e=1,K(4,#ad)do j=j..(e>1 and', 'or'')..ad[e][2]..' '..(ad[e][1]<1 and'<1'or tostring(F(ad[e][1])))end
local d=a.wrap(b(false,'It is made of: ')..j..'.',138,444,22,2)+6
a.line(14,d,466,d);d=d+8
local function aw(aV)return function()local Y,u=aV();if not Y then a.err=u or b(false,'Not now.')else a.err=m.msg end;m.msg=nil end end
if(f.illness or 0)>0 then
a.card(8,d,464,58,a.go('clinic'));a.bold(18,d+6,T.illName(f.illness),420,19);a.text(18,d+32,b(false,'a chill or fever: a doctor or medicine'),420,16);a.bold(446,d+12,'›',22,26);d=d+64
end
if f.inj then
a.card(8,d,464,58);a.bold(18,d+6,w(dF[f.inj.k][1]),300,19);a.text(18,d+32,b(false,'heals in weeks: ')..f.inj.w..(f.inj.c and b(false,' · treated')or''),310,16)if not f.inj.c then a.btn(344,d+6,122,46,b(false,'Treat · $12'),aw(m.heal))end
d=d+64
end
if a.Maim and k.S(a.hero)then local bL=a.Maim.rows(f,d);if m.msg then a.err=m.msg;m.msg=nil end;d=bL end
local bd=0
for X,C in ipairs(f.ail or{})do
if(C.v or C.s>=2)and d<540 then
bd=bd+1
a.card(8,d,464,58);a.bold(18,d+6,w(aM[C.k][1])..' · '..w(dW[C.s]),320,18)
a.text(18,d+32,bj(C)and b(false,'quiet, days left: ')..C.h-s()or w(aM[C.k][2]),320,16)if not bj(C)then
a.btn(344,d+6,122,46,b(false,'Treat'),function()local c,L,q=m.odds(C.k,C.s)a.confirm(w(aM[C.k][1]),a.upper(w(aM[C.k][6]))..', '..a.dollars(m.price(C.k,C.s))..b(false,'. Cures it: ')..c..b(false,'%, quiet for half a year: ')..K(100-c,L)..'%'..(q>0 and b(false,'. Risk to die on the table: ')..q..'%'or'')..'.',aw(function()return m.treat(C.k)end),b(false,'Treat it'))
end)end
d=d+64
end
end
if bd==0 and not f.inj and(f.illness or 0)==0 then d=a.wrap(b(false,'You feel nothing. Good, but some illnesses are silent at first: have a check-up once a year.'),d+6,444,24)+8 end
a.btn(8,610,228,62,b(false,'Check-up · 2 h, $8'),aw(m.exam))a.btn(244,610,228,62,b(false,'Hospitals'),a.go('clinic'))if f.exam then a.text(16,582,b(false,'Last check-up, days ago: ')..s()-f.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
end,
[32]=function(a,k,aS,v,F)
return function(g,u)
local p,ax=k.Cities()[g],{}if u=='plane'then
local cQ,bL=k.xy(p.cells[1])for V,c in ipairs(k.Cities())do if V~=g and not c.ghost and(c.air or c.class>=3)then
local dx,dy=k.xy(c.cells[1]);local q=v(aS(cQ-dx),aS(bL-dy));local ag={}for e=0,q do ag[e+1]=1+F(cQ+(dx-cQ)*e/q)+F(bL+(dy-bL)*e/q)*a.cols end
if q>=4 then ax[#ax+1]={V,q,ag}end
end end
else
local aE,h,e,bv={},{},1,{}for X,c in ipairs(p.cells)do aE[c]=0;bv[c]=0;h[#h+1]=c end
if p.stop and not aE[p.stop]then aE[p.stop]=0;bv[p.stop]=0;h[#h+1]=p.stop end
local dq={[g]=true}while e<=#h do
local D=h[e];e=e+1
local j=k.S(D)if j and not dq[j]and not k.Cities()[j].ghost and(u~='train'or k.Cities()[j].station)then
dq[j]=true
local ag,l={},D
while l and l~=0 do table.insert(ag,1,l);l=aE[l]end
if#ag>=3 then ax[#ax+1]={j,#ag-1,ag}end
end
if bv[D]<60 then for q=1,6 do
local A=k.near(D,q)if A and not aE[A]and(u=='train'and k.railed(D,A)or u~='train'and k.road(D,A))then aE[A]=D;bv[A]=bv[D]+1;h[#h+1]=A end
end end
end
end
table.sort(ax,function(l,H)if l[2]~=H[2]then return l[2]<H[2]end;return l[1]<H[1]end)
return ax
end
end,
[33]=function(bm,_,B,a,J,v,K,s,eA,F,eX)
return function()local A,u=_.current,B.mode()if not u then return{}end
local aJ=A.cid..':'..s()..':'..u..B.n
if B.day and B.day.k==aJ then return B.day.l end
local aD,ay=eX(A.cid,u),{}local ee=u=='call'and 9 or({14,22,34,99})[B.grade()]*(u=='plane'and 2 or 1)while#aD>2 and aD[#aD][2]>ee do aD[#aD]=nil end
for e=1,K(3,#aD)do
local l,H=J((e-1)*#aD/K(3,#aD))+1,J(e*#aD/K(3,#aD))
local x=aD[l+a.roll(A.cid*7+e,s()+B.n,H-l+1)-1]local L=v(1,F(x[2]*eA(u)))ay[e]={to=x[1],d=x[2],path=x[3],h=L,pay=v(3,F(A.weeklyPay*((u=='call'and 0.06 or 0.1)+L*0.016))),g=a.roll(A.cid+e,s()+5,#bm)}end
B.day={k=aJ,l=ay}return ay
end
end,
[34]=function(a,k,J)
return function(c)local l,H=c.path,c.n
local aE,aY=J((c.i-1)*(#l-1)/H)+1,J(c.i*(#l-1)/H)+1
local j={a=aE,b=aY,hill=0,wood=0,water=0}for e=aE+1,aY do
local L=l[e]if L<=a.totalHex and L>=1 then
if k.W(L)then j.water=j.water+1 elseif k.T(L)==3 then j.hill=j.hill+1 elseif k.B(L)==1 then j.wood=j.wood+1 end
if e>1 and k.stream(l[e-1],L)then j.river=true end
local p=k.S(L);if p and e<#l and p~=c.h and p~=c.to and not k.Cities()[p].ghost then j.town=p end
end
end
j.night=(c.clock%24)>=21 or c.clock%24<5
return j
end
end,
[35]=function(I,_,b,B,a,k,O,r,K,s,F,cL,bK)
return function(E)local A,f=_.current,a.person
if B.cur then return false end
if B.mode()=='call'and s()<(B.rest or 0)then a.err=b(false,'The next call comes in days: ')..B.rest-s()..'.';return false end
if k.S(a.hero)~=A.cid then a.err=b(false,'A run begins in the town of your job.');return false end
if f.energy<45 then a.err=b(false,'The tired are not let drive: you need 45 energy.');return false end
if(f.illness or 0)>0 or f.inj then a.err=b(false,'The doctor did not let you go.');return false end
if A.lastShiftDay==s()or(a.hour or 8)>12 then a.err=b(false,'Too late today. Runs leave in the morning.');return false end
return I.tx(function()local c={m=B.mode(),h=A.cid,to=E.to,path=E.path,d=E.d,hrs=E.h,pay=E.pay,g=E.g,n=#E.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local c9=c.m=='call'and O(F(E.d/2),2,4)or O(F(E.d/3),3,6)if c.m=='plane'then c.n=c9 else c.q=K(1,c9/c.n)end
if c.m=='call'then B.rest=s()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+r(14)elseif c.m=='plane'then c.pax=4+r(a.year<1950 and 8 or 40)end
B.cur=c;A.lastShiftDay=s();cL(c);bK(c);a.screen='run'return true
end)end
end,
[36]=function(T,_,B,a,O,r,v)
return function(c,aj)local f=a.person
c.late=c.late+(aj.t or 0);c.load=O(c.load+(aj.l or 0),0,100);c.z=c.z+(aj.z or 0);c.fuel=O(c.fuel+(aj.fu or 0),0,100)c.used=c.used+v(0,aj.t or 0);c.clock=c.clock+(aj.t or 0)/60
f.cash=f.cash+(aj.c or 0);f.mood=O((f.mood or 60)+(aj.m or 0),0,100)
if aj.f and a.Politics then a.Politics.addFame(c.h,aj.f)end
if aj.k then T.gainCraft(f,_.current and _.current.craftId or 19,aj.k)end
if aj.r and r(100)<=aj.r then B.crash(c)end
end
end,
[37]=function(b,B,a,r,v)
return function(c)local f=a.person
c.load=v(0,c.load-35);c.late=c.late+50;c.used=c.used+50
if r(100)<=(c.m=='plane'and 12 or 5)then
a.Body.die('crash',c.m=='plane'and b(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or b(false,'It was not far to the town. Others delivered the load.'))
B.cur=nil;return
end
c.msg=(c.msg or'')..' '..(a.Body.hurt(f,({'ribs','arm','head','cut'})[r(4)],b(false,'An accident on the run.'))or'')end
end,
[38]=function(T,_,bg,a,O,v,F,bG)
return function(c,e)local j,A=bG(c),_.current
local W
if c.m=='plane'then W=e==1 and 3+j.hill*5+(c.wx==3 and 10 or 0)or e==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
local dn=c.m=='train'and 0.5 or 1
W=5+j.hill*4+(j.river and 2 or 0)+(j.night and 5 or 0)+(bg.ADD[c.wx]+(c.wx==5 and(j.hill>0 or j.river)and 8 or 0))*dn
W=W*({0.35,1,1.4+(bg.FAST[c.wx]-1.4)*dn})[e]end
W=W*(1+v(0,c.z-40)/50)*(1.15-T.craftLevel(a.person,A and A.craftId or 19)/160)
return O(F(W*(c.q or 1)),1,85)end
end,
[39]=function(I,cb,b,B,w,d1,a,k,O,r,ba,v,K,F,bG,bK)
return function(e)local c=B.cur
if not c or c.ev or c.fin then return false end
if c.broken then a.err=b(false,'First mend the vehicle.');return false end
return I.tx(function()local j,f=bG(c),a.person
local h=c.q or 1;c.sp=e
local u,eF=B.minutes(c,e),B.risk(c,e)c.msg=nil
c.late=c.late+u-(c.q and c.hrs*60/c.n*1.04 or F(c.hrs*60/c.n*1.04));c.used=c.used+u;c.clock=c.clock+u/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[e]*h)+(j.night and 5*h or 0)if c.m=='plane'then c.fuel=c.fuel-F(86/c.n*(1-c.wind[e]*0.1)*(e==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[e]*h-K(12,j.hill*5*h)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else c.fuel=c.fuel-(c.q and 92/c.n*({0.8,0.95,1.15})[e]or F(80/c.n*({0.85,1,1.4})[e]))end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=v(0,c.load-40);c.used=c.used+90;c.msg=b(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else c.late=c.late+40;c.used=c.used+40;c.msg=b(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if r(100)<=eF then
local bc=r(3)if c.q and c.m~='train'and a.Fix and c.i<c.n and r(100)<=55 then a.Fix.breakdown(c)else
c.msg=(c.msg and c.msg..' 'or'')..w(d1[c.m][bc])ba(c,12+r(18));c.load=v(0,c.load-5-r(14))if r(100)<=7 then B.crash(c)end
end
end
if not f.alive then return true end
if c.m=='bus'and j.town and not c.q then local n=r(9)-4;c.pax=O(c.pax+n,2,40)end
if c.q and c.m=='bus'and B.here(c)and c.stop~=c.i and not(c.i>1 and k.S(c.path[c.i+1])==k.S(c.path[c.i]))then
c.load=v(0,c.load-12);c.msg=(c.msg and c.msg..' 'or'')..b(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=r(3),s=r(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=r(4),g=1}else B.arrive()end
return true
end
bK(c)local p=c.q and B.here(c)if p and p~=c.seen then c.seen=p;c.msg=(c.msg and c.msg..' 'or'')..b(false,'You drove into ')..k.title(k.Cities()[p])..(c.m=='train'and'.'or b(false,'. There is a filling station here.'))end
if not c.broken and r(100)<=55*h then
local aD=#cb[c.m];local C=r(aD);if C==c.last then C=C%aD+1 end
c.ev=C;c.last=C
end
return true
end)end
end,
[40]=function(I,b,B,a,O,r,cs,v,K)
return function()local c=B.cur
if not c or c.ev or c.fin then return false end
local p=c.q and B.here(c)if c.z<10 and not(p and c.m=='bus'and c.stop~=c.i)then a.err=b(false,'You are not tired yet, and nobody gets off here.');return false end
return I.tx(function()c.z=v(0,c.z-22);cs(c,{t=p and c.m=='bus'and 8 or 15})c.msg=b(false,'You stood a while. Your legs remembered what they are for.')if p and c.m=='bus'and c.stop~=c.i then local ay,df=r(5),r(6);c.stop=c.i;c.pax=O(c.pax-ay+df,2,40);c.load=K(100,c.load+6);c.msg=b(false,'A stop. Got off: ')..ay..b(false,', got on: ')..df..'.'end
return true
end)end
end,
[41]=function(I,b,B,a,cs)
return function()local c=B.cur
if not B.here(c)then a.err=b(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if c.fuel>92 then a.err=b(false,'The tank is full.');return false end
if a.person.cash<2 then a.err=b(false,'You need $2.');return false end
return I.tx(function()a.person.cash=a.person.cash-2;c.fuel=100;cs(c,{t=8});c.msg=b(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
end,
[42]=function(I,b,B,a,O,r,ba,v,K,F)
return function(e)local c=B.cur;local N=c.fin
local am=O(4-F((N.w+N.s+(N.wx>1 and 2 or 0))/2.4),1,3)return I.tx(function()c.fin=nil
if e==am then c.load=K(100,c.load+6);c.msg=b(false,'You stopped door to door. The stationmaster saluted.')elseif e<am then ba(c,8);c.msg=b(false,'You braked early and crept to the platform before the band.')
else c.load=v(0,c.load-22);c.msg=b(false,'You overshot the platform by two carriages. The suitcases went on foot.');if e-am>1 and r(12)==1 then B.crash(c)end end
if a.person.alive then B.arrive()end
return true
end)end
end,
[43]=function(I,b,B,a,r,v,K)
return function(e)local c=B.cur;local N=c.fin
return I.tx(function()if e==5 then
if c.fuel<12 then a.err=b(false,'Not enough petrol for another circle.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;N.w=r(4);return true
end
c.fin=nil
local di=(e-N.w)%4
if di==0 then c.load=K(100,c.load+8);c.msg=b(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif di==2 then c.load=v(0,c.load-25);c.msg=b(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if r(100)<=5 then B.crash(c)end
else c.load=v(0,c.load-10);c.msg=b(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if a.person.alive then B.arrive()end
return true
end)end
end,
[44]=function(T,_,b,dO,B,w,cg,a,k,O,J,v,K,s,F)
return function()local c,A,f=B.cur,_.current,a.person
local co=c.back and c.h or c.to
local cv=v(1,F(c.used/60))if c.q and c.plan then c.late=F(c.used-c.plan)end
if A then A.leaveUntil=s()+J(cv/12)+6 end
f.energy=v(8,f.energy-F(c.z*0.7))
c.at=1;c.over=nil;c.used=0;c.late=F(c.late);c.load=F(c.load)if c.q and c.m~='train'then c.fuel=100;if not c.back then c.msg=(c.msg and c.msg..' 'or'')..b(false,'They filled the tank at the terminus.')end end
B.quiet=true
local Y=cg.ride(cv,'ride',k.Cities()[co].cells[1])B.quiet=nil
if not Y or not f.alive then B.cur=nil;return end
B.km=B.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local bz,i=c.late+(c.out or 0),3
if bz>10 then i=i-1 end;if bz>45 then i=i-1 end;if bz>120 then i=i-1 end;if c.load<75 then i=i-1 end;if c.load<45 then i=i-1 end
if c.m=='call'then i=c.stars and v(0,c.stars-(i<2 and 1 or 0))or 0 end
i=v(0,i)local au=F(c.pay*({0.2,0.6,1,1.35})[i+1])B.n=B.n+1;B.best=v(B.best,c.d*10)f.cash=f.cash+au
local j=({b(false,'The run went badly.'),b(false,'You got there, and that will do.'),b(false,'A good run.'),b(false,'A run like clockwork.')})[i+1]
j=j..' '..(bz>5 and b(false,'Minutes late: ')..bz or b(false,'On time'))..'. '..w(dO[c.m])..': '..c.load..'%. '..b(false,'Run money ')..a.dollars(au)..'.'if A then
A.leaveUntil=0;A.shiftsDone=K(6,(A.shiftsDone or 0)+O(F(cv*2/8),1,4));A.lastShiftDay=s()
local az=1+i;T.gainCraft(f,A.craftId or 19,az);j=j..' '..T.craftName(A.craftId or 19)..' +'..az..'.'end
if B.n%6==0 and B.n<=18 then j=j..b(false,' You are trusted with longer runs.')end
a.log(b(false,'Run'),k.title(k.Cities()[c.to])..'. '..j)
B.cur=nil;B.last=(c.msg and c.msg..' 'or'')..j
a.Items.syncHousing();a.screen='run'end
end,
[45]=function(I,b,B,a,r,v,cL,bK)
return function()local c,f=B.cur,a.person
if not c or not c.at then return false end
if f.energy<30 then a.err=b(false,'Sleep first: you need 30 energy.');return false end
if(a.hour or 8)>16 then a.err=b(false,'They will not let you out at night. In the morning.');return false end
return I.tx(function()local h={};for e=#c.path,1,-1 do h[#h+1]=c.path[e]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev,c.seen,c.stop=h,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
c.out=c.q and v(0,c.late)or nil;cL(c)if c.pax then c.pax=5+r(16)end
bK(c);a.screen='run'return true
end)end
end,
[46]=function(bg,a,k,J,v,K)
return function(c)local ex=a.oy;a.oy=0
local as=c.at and#c.path or K(#c.path,J((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local dm=k.travel(c.path,as,c.m=='plane')local o,d=dm(c.path[as])if c.m=='plane'then
local ab,ae=dm(c.path[#c.path]);local q=v(1,((ab-o)^2+(ae-d)^2)^0.5)for e=34,K(q,420),22 do local l,H=o+(ab-o)*e/q,d+(ae-d)*e/q;local C,N=l+(ab-o)*12/q,H+(ae-d)*12/q
if l>2 and l<478 and C>2 and C<478 and H>90 and H<425 then for h=-1,1 do a.line(l,H+h,C,N+h)end end end
end
if c.wx and not c.at then bg.paint(c.q and c.wx or c.wx,86,428)end
a.cut(o-30,d-21,60,36);a.box(o-30,d-21,60,36);a.box(o-29,d-20,58,34);a.pic(c.m,o,d-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=ex
end
end,
[47]=function(I,dB,bm,cb,dE,_,b,B,dS,dV,bg,w,a,k,d2,aS,c_,J,ct,ba,v,F,eH,bG)
return function()local c,A=B.cur,_.current
if not c then
local u=B.mode()if not u then a.screen='jobs';return end
a.header(u=='call'and b(false,'Calls to the villages')or b(false,'Runs'),b(false,'leave in the morning · runs ')..B.n..b(false,', km ')..B.km)local d=80
if B.last then d=a.wrap(B.last,d,444,24,7)+12 end
local ax=B.offers()if#ax==0 then a.wrap(u=='plane'and b(false,'There are no other airfields yet.')or b(false,'Nowhere to go: no town is linked with this one.'),d,444,26)end
for e,E in ipairs(ax)do
a.card(8,d,464,96,function()B.last=nil;B.start(E)end)a.bold(18,d+8,k.title(k.Cities()[E.to]),290,22);a.bold(330,d+8,a.dollars(E.pay),110,22)a.text(18,d+40,E.d*10 ..b(false,' km · hours one way ')..E.h,430,18)
a.text(18,d+66,u=='call'and w(dB[A.craftId])or u=='lorry'and b(false,'load: ')..w(bm[E.g])or u=='train'and b(false,'a passenger train')or u=='bus'and b(false,'with stops on the way')or b(false,'passengers and mail'),430,17)
a.text(446,d+34,'›',20,24)d=d+104
end
if d<560 then a.wrap(u=='call'and b(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or b(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),d+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not c.at and not c.ev and not c.fin and a.Rules.gate('run')then return end
local co=c.back and c.h or c.to
eH(c)a.header(k.title(k.Cities()[c.back and c.to or c.h])..' - '..k.title(k.Cities()[co]),c.at and b(false,'arrived')or c_(c)..' · '..w(d2[c.wx])..b(false,' · km left ')..c.d*10-J(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b(false,'You are in ')..k.title(k.Cities()[c.to])..(c.late>5 and b(false,', minutes late: ')..c.late or b(false,', on time'))..'. '..b(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b(false,'Get to work'),function()if a.person.energy<15 then a.err=b(false,'Rest first: you need 15 energy.')else I.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b(false,'The run home'),c.todo and function()a.confirm(b(false,'Leave without doing the work?'),b(false,'They waited for you. Such a trip is hardly paid.'),B.home,b(false,'Leave'))end or B.home)
a.btn(244,616,228,62,b(false,'Look round the town'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if c.q then
local n,c5=B.spare(c),c.t0+c.plan/60
a.text(16,418,b(false,'Due ')..c_({clock=c5})..(c5>=24 and b(false,' tomorrow')or'')..(n>=0 and b(false,' · to spare: ')or b(false,' · late by: '))..aS(n),300,17)
else a.text(16,418,c.late>5 and b(false,'Late, min: ')..F(c.late)or c.late<-5 and b(false,'Early, min: ')..-F(c.late)or b(false,'On schedule'),220,17)end
if c.pax then a.text(c.q and 324 or 246,418,b(false,'On board: ')..c.pax,c.q and 142 or 220,17)elseif c.m=='lorry'then a.text(324,418,w(bm[c.back and c.g%#bm+1 or c.g]),142,17)end
local cK=c.m=='train'and a.year<1956
ct(16,440,c.m=='lorry'and b(false,'Load is whole')or c.m=='train'and b(false,'Order')or b(false,'Content'),c.load)ct(246,440,cK and b(false,'Steam')or b(false,'Fuel'),cK and c.st or c.fuel)
ct(16,460,b(false,'Tiredness'),c.z)a.line(14,482,466,482)local d=488
if c.msg and not c.fin then d=a.wrap(c.msg,d,444,19,3)+4 end
if c.broken and a.Fix then return a.Fix.panel(c,d,'run')end
if c.ev then
local C=cb[c.m][c.ev]d=a.wrap(w(C[1]),d,444,22,4)+8
for e=1,2 do a.btn(8,652+(e-1)*62,464,58,w(C[e+1][1]),function()B.answer(e)end)end
return
end
if c.fin then
local N=c.fin
if c.m=='train'then
d=a.wrap(b(false,'The platform is ahead. The train is ')..w(({{false,'light'},{false,'usual'},{false,'heavy'}})[N.w])..b(false,', the speed is ')..w(({{false,'low'},{false,'middling'},{false,'full'}})[N.s])..b(false,', the rails are ')..(N.wx>1 and b(false,'wet')or b(false,'dry'))..b(false,'. The heavier, faster and wetter, the earlier one brakes.'),d,444,24,5)+10
for e,n in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do a.btn(8,594+(e-1)*60,464,56,w(n),function()B.brake(e)end)end
else
d=a.wrap(b(false,'The strip is below. The wind blows ')..w(dS[N.w])..b(false,'. One lands into the wind: point the nose where it comes from.'),d,444,24,4)+10
d=586
for e,n in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do a.btn(8+(e-1)%2*236,d+J((e-1)/2)*62,228,56,w(n),function()B.land(e)end)end
a.btn(8,d+124,464,54,b(false,'Circle again · fuel -10'),function()B.land(5)end)
end
return
end
local j=bG(c)local l={}if j.hill>0 then l[#l+1]=b(false,'hills')end
if j.wood>0 then l[#l+1]=b(false,'forest')end
if j.water>0 then l[#l+1]=b(false,'water')end
if j.river and c.m~='plane'then l[#l+1]=b(false,'a bridge')end
if j.night then l[#l+1]=b(false,'night')end
if j.town and j.town~=B.here(c)then l[#l+1]=b(false,'the town of ')..k.title(k.Cities()[j.town])end
if c.q then d=a.wrap(b(false,'Weather: ')..bg.ahead(c.sky,c.i)..'.',d,410,21,2)end
if d<570 then d=a.wrap(b(false,'Ahead: ')..(l[1]and table.concat(l,', ')or b(false,'an even road'))..'.',d,410,21,1)+4 end
d=606
for e=1,3 do
local o=8+(e-1)*156
a.card(o,d,152,96,function()B.go(e)end)a.bold(o+4,d+8,w((c.m=='plane'and dE or dV)[e]),144,20,true)a.text(o+4,d+38,c.m=='plane'and(c.wind[e]>0 and b(false,'tail wind ')..c.wind[e]or c.wind[e]<0 and b(false,'head wind ')..-c.wind[e]or b(false,'calm'))or v(1,F(B.minutes(c,e)))..b(false,' min'),144,16,true)
a.text(o+4,d+66,b(false,'risk ')..B.risk(c,e)..'%',144,17,true)end
d=d+104
local x=c.q and 152 or 228
a.btn(8,d,x,56,b(false,'Stop'),B.halt)if cK then a.btn(c.q and 164 or 244,d,x,56,b(false,'Coal'),function()I.tx(function()c.st=c.st+26;c.z=c.z+4*(c.q or 1);if c.st>100 then c.st=70;ba(c,10);c.load=v(0,c.load-6);c.msg=b(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif c.m~='plane'then a.btn(c.q and 164 or 244,d,x,56,B.here(c)and b(false,'Petrol · $2')or b(false,'Petrol'),B.fill)end
if c.q then a.btn(320,d,152,56,b(false,'Drive on'),B.onward)end
a.Rules.mark('run',440,566)end
end,
[48]=function(ah,a,r)
return function(A)local e=ah.kind(A)if e=='cut'then return({'cut','dx','cut','scale'})[r(4)]elseif e=='dx'then return r(2)==1 and'dx'or'scale'elseif e=='scale'and A.roleId==55 then return r(2)==1 and'dx'or'scale'end
if e=='motor'or e=='wheel'then if a.year<1912 then return'load'end;return r(3)==1 and(e=='motor'and'wheel'or'motor')or e end
if e=='wire'and a.year<1890 then return'pipes'end
if ah.more and ah.more[e]then return ah.more[e](A)end
return e
end
end,
[49]=function(ak,ah,T,_,b,w,a,r,v,K,s,F)
return function(aG,eV)local c,f,A=ah.cur,a.person,_.current
c.stars,c.text=aG,eV
a.Odds.xp(2+aG*3)if c.gig then c.gain=a.Gigs.done(c,aG);return end
local bE=a.Runs and a.Runs.cur
if bE and bE.at and bE.todo then bE.todo,bE.stars=nil,aG end
if#ah.log<4 and(aG==3 and r(2)==1 or aG==0 and r(3)==1)then ah.log[#ah.log+1]={k=c.k,s=aG,d=s()+15+r(40)}end
local j=''ah.n=ah.n+1;if aG==3 then ah.three=ah.three+1 end
if A then
local au=aG>0 and v(1,F(A.weeklyPay*({0.04,0.09,0.16})[aG]))or 0
if au>0 then f.cash=f.cash+au;j=b(false,'Extra pay ')..a.dollars(au)..'. 'end
local az=({1,1,2,4})[aG+1];T.gainCraft(f,A.craftId or 3,az);j=j..T.craftName(A.craftId or 3)..' +'..az..'. 'if aG==0 then f.stress=K(100,(f.stress or 0)+8);j=j..b(false,'Stress +8. ')end
if aG==3 then
f.mood=K(100,(f.mood or 60)+8)if a.Politics then a.Politics.addFame(A.cid,2)end
j=j..b(false,'People talk of you. ')if ah.three%5==0 then f.hasRec=true;j=j..b(false,'The boss wrote you a reference. ')end
end
end
c.gain=j
a.log(b(false,'Work'),w(ak[c.k].name)..': '..({b(false,'a failure'),b(false,'it will do'),b(false,'well done'),b(false,'brilliant')})[aG+1]..'.')end
end,
[50]=function(bN,bO,aS,r,J,b7)
return function(c,bb)c.w,c.h=bb==1 and 4 or 5,bb==3 and 5 or 4
local x,L=c.w,c.h
local ac
for X=1,60 do
local as,bk,ag=1,{[1]=true},{1}
while as~=x*L do
local E={}for q=1,4 do local o,d=(as-1)%x+bN[q],J((as-1)/x)+bO[q];if o>=0 and o<x and d>=0 and d<L and not bk[1+o+d*x]then E[#E+1]=1+o+d*x end end
if#E==0 then break end
as=E[r(#E)];bk[as]=true;ag[#ag+1]=as
end
if as==x*L and(not ac or aS(#ag-(x+L+1))<aS(#ac-(x+L+1)))then ac=ag end
end
ac=ac or(function()local h={};for o=1,x do h[o]=o end;for d=2,L do h[#h+1]=d*x end;return h end)()local u={}for D=1,x*L do u[D]=({5,3,3,7,5})[r(5)]end
local function bY(l,H)local C=H-l;return C==1 and 2 or C==-1 and 4 or C==x and 3 or 1 end
for e,D in ipairs(ac)do
local l=e==1 and 4 or bY(D,ac[e-1]);local H=e==#ac and 2 or bY(D,ac[e+1])
u[D]=(1<<(l-1))|(1<<(H-1))end
local am=0
for D=1,x*L do local n=r(4)-1;local eW=u[D];u[D]=b7(eW,n)end
for X,D in ipairs(ac)do for n=0,3 do local l=u[D];local e=X;local ey=e==1 and 4 or bY(D,ac[e-1]);local ez=e==#ac and 2 or bY(D,ac[e+1]);if b7(l,n)==(1<<(ey-1))|(1<<(ez-1))then am=am+n;break end end end
c.m,c.need,c.n=u,am,0
end
end,
[51]=function(ak,b,a,aH,at,J,K,b7)
return function(c,d)local da=ak.pipes.lit(c)local j=J(K(420/c.w,440/c.h));local cP=J(240-j*c.w/2)a.text(16,d,b(false,'Turns: ')..c.n..b(false,' · a master needs ')..c.need,448,18);d=d+32
a.ink(cP-16,d+j/2-5,16,11);a.ink(cP+j*c.w,d+j*(c.h-0.5)-5,16,11)for D=1,c.w*c.h do
local o,b9=cP+(D-1)%c.w*j,d+J((D-1)/c.w)*j
a.box(o,b9,j,j)local bs,bt,p=o+j/2,b9+j/2,7
for q=1,4 do if c.m[D]&(1<<(q-1))~=0 then
local cm,a1=q==4 and o or q==2 and bs or bs-p,q==1 and b9 or q==3 and bt or bt-p
local cl,ck=q%2==0 and j/2 or p*2,q%2==1 and j/2 or p*2
a.ink(cm,a1,cl,ck);if not da[D]then if q%2==0 then a.cut(cm,a1+3,cl,ck-6)else a.cut(cm+3,a1,cl-6,ck)end end
end end
if da[D]then a.ink(bs-10,bt-10,20,20)else a.ink(bs-10,bt-10,20,20);a.cut(bs-7,bt-7,14,14)end
a.hit(o,b9,j,j,aH(function()c.m[D]=b7(c.m[D],1);c.n=c.n+1
local X,Y=ak.pipes.lit(c)if Y then at(c.n<=c.need+3 and 3 or c.n<=c.need*2+4 and 2 or 1,b(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
end,
[52]=function(_,b,dR,w,d_,a,aH,r,at,J,v)
return function(c,d)local A=_.current;local p=d_[dR[A and A.craftId or 3]or 3]a.bold(16,d,b(false,'Wanted ')..c.size..b(false,' mm, now ')..c.size+c.over,448,22)
a.text(16,d+30,b(false,'Passes left: ')..c.max-c.n,448,18);d=d+66
local E,x=a.oy,40+c.over*1.7
a.ink(20,d+20,34,170);a.cut(26,d+30,8,150);a.ink(54,d+78,14,54)a.box(68,d+105-x,300,x*2);a.box(69,d+106-x,298,x*2-2)for e=0,7 do a.line(80+e*36,d+105-x,72+e*36,d+105+x)end
for e=0,18 do a.ink(68+e*16,d+64,9,2);a.ink(68+e*16,d+145,9,2)end
a.g:polyline({368,d+105-J(x)+E,386,d+85-J(x)+E,440,d+85-J(x)+E,440,d+105-J(x)+E,368,d+105-J(x)+E})a.text(372,d+52,b(false,'to'),60,16)d=d+226
if c.msg then a.text(16,d,c.msg,448,19,true)end
d=d+34
local cI=({3,2,1})[c.a]local a7={{9,3+cI},{4,cI-1>0 and cI-1 or 1},{1,0}}for e=1,3 do
local o=8+(e-1)*156
a.btn(o,d,152,92,'',aH(function()local l,H=a7[e][1],a7[e][2];local c1=v(1,l-H+r(H*2+1)-1)c.over=c.over-c1;c.n=c.n+1;c.msg=b(false,'Taken off ')..c1..b(false,' mm')
if c.over<0 then
if c.over==-1 then at(1,b(false,'A millimetre too thin. They took the part, but made a face.'))else at(0,b(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif c.over==0 then at(3,b(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif c.n>=c.max then at(c.over<=2 and 2 or c.over<=6 and 1 or 0,b(false,'The tool is blunt. Millimetres over: ')..c.over..'.')end
end))a.text(o+4,d+12,w(p[e]),144,16,true);a.bold(o+4,d+50,a7[e][2]==0 and'1'or v(1,a7[e][1]-a7[e][2])..'-'..a7[e][1]+a7[e][2],144,22,true)end
a.btn(8,d+106,464,58,b(false,'Hand it in as it is'),aH(function()at(c.over<=1 and 3 or c.over<=3 and 2 or c.over<=8 and 1 or 0,b(false,'Handed in. Millimetres over: ')..c.over..'.')end))
end
end,
[53]=function(b,eg,at,eu)
return function(c,eP,n)local h=c.q[c.i];local am=h[2]-h[1]if eP~=am then c.bad=c.bad+1;c.note=b(false,'Last buyer: wrong, it should be ')..eu(am)..'.'else c.more=c.more+n-eg(am);c.note=b(false,'The last buyer is content.')end
c.put={};c.i=c.i+1
if c.i>3 then c.i=3;at(c.bad==0 and(c.more<=1 and 3 or 2)or c.bad==1 and 1 or 0,c.bad==0 and b(false,'The queue melted away. Even the lapdog bowed.')or b(false,'You counted it together, aloud, with the whole shop.'))end
end
end,
[54]=function(_,b,dM,cf,w,a,aH,at,J)
return function(c,d)local A=_.current;local y=not c.gig and A and A.craftId==23 and cf or dM
if not c.go then
d=a.wrap(y==cf and b(false,'The film tore. Join the pieces like this:')or b(false,'The waiter said it in one breath:'),d,444,26)+12
for e,D in ipairs(c.s)do a.bold(60,d+(e-1)*46,e..'. '..w(y[D]),380,26)end
a.btn(8,600,464,70,b(false,'Got it'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',aH(function()c.go=1 end));return
end
a.text(16,d,b(false,'What was number ')..#c.put+1 ..'?',448,21);d=d+36
for e=1,#c.s do a.box(8+(e-1)*77,d,72,40);if c.put[e]then a.text(10+(e-1)*77,d+12,w(y[c.put[e]]),68,14,true)end end
d=d+60
for D=1,9 do a.btn(8+(D-1)%3*156,d+J((D-1)/3)*92,152,84,w(y[D]),aH(function()c.put[#c.put+1]=D
if#c.put==#c.s then
local Y=0;for e=1,#c.s do if c.s[e]==c.put[e]then Y=Y+1 end end
local cz=#c.s-Y
at(cz==0 and 3 or cz<=2 and 1 or 0,cz==0 and b(false,'Word for word. Somebody at the third table wept with pleasure.')or y==cf and b(false,'The wedding came before they met. The hall decided it was art.')or b(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
end,
[55]=function(r,dv)
return function(c,bb)for X=1,400 do
c.s={}for e=1,4 do local p=r(bb==1 and 2 or 3);local l=r(4);local H=l%4+1;if p==2 and r(2)==1 then l=e end;c.s[e]={p,l,H}end
c.n=r(2)==1 and 1 or bb==1 and 3 or r(3)local a4,dw=0,0
for i=1,4 do if dv(c,i)==c.n then a4=a4+1;dw=i end end
if a4==1 then c.who=dw;break end
end
if not c.who then c.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};c.n=2;c.who=1;for i=1,4 do if dv(c,i)==2 then c.who=i end end end
c.lives=2;c.loot=r(4)end
end,
[56]=function(b,dL,w,a,ch,aH,at)
return function(c,d)d=a.wrap(b(false,'Missing: ')..w(dL[c.loot])..b(false,'. Told the truth: ')..c.n..b(false,' of 4.'),d,444,26,3)+14
for e=1,4 do
local j=c.s[e]a.card(8,d,464,92,aH(function()if e==c.who then at(c.lives==2 and 3 or 2,b(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else c.lives=c.lives-1;if c.lives==0 then at(0,b(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else a.err=b(false,'It does not fit. One answer is left.')end end
end))a.bold(20,d+12,w(ch[e]),430,20)local l,H=w(ch[j[2]]),w(ch[j[3]])a.text(20,d+48,j[1]==1 and b(false,'"Guilty: ')..a.lower(l)..b(false,'"')or j[1]==2 and(j[2]==e and b(false,'"It was not me"')or b(false,'"Certainly not: ')..a.lower(l)..b(false,'"'))or b(false,'"Either ')..a.lower(l)..b(false,' or ')..a.lower(H)..b(false,'"'),440,19)
d=d+100
end
a.text(16,d+4,b(false,'Tap the guilty one.'),448,18,true)end
end,
[57]=function(bN,bO,a,r,J)
return function(c,bb)local x,L=5,bb==1 and 4 or 5
local ac
for e=1,80 do
if e%10==0 then a.pause(3)end
local as=r(x*L);local bk,ag={[as]=true},{as}
while true do
local E,cr={},9
for q=1,4 do
local o,d=(as-1)%x+bN[q],J((as-1)/x)+bO[q];local A=1+o+d*x
if o>=0 and o<x and d>=0 and d<L and not bk[A]then
local n=0;for C=1,4 do local l,H=o+bN[C],d+bO[C];if l>=0 and l<x and H>=0 and H<L and not bk[1+l+H*x]then n=n+1 end end
if n<cr then cr,E=n,{A}elseif n==cr then E[#E+1]=A end
end
end
if#E==0 then break end
as=E[r(#E)];bk[as]=true;ag[#ag+1]=as
end
if#ag>=x*L-5 and#ag<=x*L-1 and(not ac or#ag<#ac)then ac=ag elseif not ac and#ag==x*L then c.full=ag end
end
ac=ac or c.full or{1,2,3,4,5,10,9,8,7,6};c.full=nil
c.w,c.h,c.p,c.all,c.back=x,L,{ac[1]},#ac,0
c.free={};for D=1,x*L do c.free[D]=0 end;for X,D in ipairs(ac)do c.free[D]=1 end
c.best=ac
end
end,
[58]=function(b,a,aS,at,J)
return function(c,D,eO,ef)local cw=c.p[#c.p]if#c.p>1 and(D==c.p[#c.p-1]or D==cw)then c.p[#c.p]=nil;c.back=c.back+1;return end
if eO[D]then return end
local d9,ea=aS((D-1)%c.w-(cw-1)%c.w),aS(J((D-1)/c.w)-J((cw-1)/c.w))
if d9+ea~=1 then a.err=b(false,'Only to the next square.');return end
c.p[#c.p+1]=D
if#c.p==c.all then at(c.back<=1 and 3 or c.back<=8 and 2 or 1,ef and b(false,'The field lies as if combed. The rooks came to check and approved.')or b(false,'The block is done, and no dog was met twice.'))end
end
end,
[59]=function(ak,ah,_,b,av,w,a,k,aH,d3,at)
return function()local c=ah.cur
if not c then a.screen=k.S(a.hero)and'place'or'map';return end
local i=ak[c.k]a.header(w(i.name),c.gig and a.Gigs.title(c)or _.current and _.current.posTitle or nil)if c.stars then
a.Pen.seal(c.stars,c.quit and b(false,'You stepped back')or nil)local d=a.wrap(c.text,330,444,28,5)+12
a.wrap(c.gain,d,444,24,4)a.btn(8,560,464,70,b(false,'Go on'),function()local c8=c.gig;ah.cur=nil;if c8 then a.Gigs.leave(c8)elseif a.Runs and a.Runs.cur and a.Runs.cur.at then a.screen='run'elseif ah.back=='week'then ah.back=nil;av.close()else a.screen='jobs'end end)
return
end
if not c.seenHow then
a.Rules.page(c.k,78)a.btn(8,548,464,70,c.was and b(false,'Go on playing')or b(false,'Begin'),aH(function()c.seenHow,c.was=1,1 end))if c.gig and not c.gig.dark and not c.gig.hard and not c.was then a.btn(8,624,464,54,b(false,'Do it like everybody, no game'),aH(function()at(1,b(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if c.book then return d3(c)end
i.draw(c,72)if ah.cur==c and not c.stars then a.Rules.mark(c.k,(i.at or{438,64})[1],(i.at or{438,64})[2],aH(function()c.seenHow=nil end))end
end
end,
[60]=function(aN,T,b,av,aB,w,G,a,k,r,bi,cC)
return function(ae,z)local j,p=w(ae),k.Cities()[z.cid]if j:find('{o}',1,true)then
local E
for X,h in ipairs(aB.townPeople(z.cid))do if h.name~=z.name and(not E or r(2)==1)then E=h end end
G.other=E and E.name
j=j:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(l,H)return'{o} '..(E and E.fem and H or l)end):gsub('{o}',(E and bi(E.name)or b(false,'A neighbour')))
end
if j:find('{w}',1,true)then local E=cC(p);j=j:gsub('{w}',E and k.title(E)or b(false,'Faraway'))end
j=j:gsub('{h}',bi(a.person.name)):gsub('{m}',(aN.mayor(p):gsub('%%',''))):gsub('{r}',T.craftName(z.craftId)):gsub('{p}',p.items and p.items[1]and k.product(p,1)or'')
return av.say({j,j},{f=z.fem,c=z.cid})end
end,
[61]=function(cc,G,cj,r)
return function(eC,z,eU)local o,a2,ci=cj(z),{},{}for X,h in ipairs(eC)do
local ae=type(h[1])=='table'and h[1]or h
local c=ae~=h and h[2]if not(c and not cc[c](o))and not(ae~=h and h[3]and h[3]~=eU)then
local x=ae[1]or ae[2]local L=#x*131+(x:byte(8)or 0)*7+(x:byte(-9)or 0)+(x:byte(14)or 0)local b3=false
for X,j in ipairs(G.seen)do if j==L then b3=true;break end end
ci[#ci+1]={ae,L}if not b3 then a2[#a2+1]={ae,L};if c or(ae~=h and h[3])then a2[#a2+1]=a2[#a2]end end
end
end
local U=#a2>0 and a2 or ci
if#U==0 then return''end
local i=U[r(#U)]G.seen[#G.seen+1]=i[2]if#G.seen>60 then table.remove(G.seen,1)end
return G.fill(i[1],z)end
end,
[62]=function(aN,cc,aq,b,G,a,k,cj,cC,s,an,F)
return function(z)local f,o,p=a.person,cj(z),k.Cities()[z.cid]
local U={}local function aC(bD,bw)U[#U+1]={bD,bw}end
if(f.illness or 0)>0 then aC('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(f.stress or 0)>60 then aC('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if f.energy<30 then aC('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not o.job then aC('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if o.m>=9 and a.Items and not a.Items.hasItem(17)and o.heat<12 then aC('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if f.housing=='none'then aC('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if f.cash>600 and not cc.boss(o)then aC('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if o.job and(f.tenure or 0)>=0 and not f.hasRec then aC('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local i=a.Goods.tip(z.cid);if i then aC(i,i)end end
local x=cC(p)if x then
local au=F((aN.meanWeeklyWage(x)or 20)*(aN.econState(x).mult or 1))aC('«В городе '..x.ru..' платят около $'..au..' в неделю. '..(x.now>0 and'Делают там: '..a.lower(k.product(x,1))..'».'or'Заводов нет, зато тихо».'),'"In '..x.en..' they pay about $'..au..' a week."')
if an(z.slot,s(),2)==1 then aq.record(x.id,'jobs',b(false,'about $')..au..b(false,' a week'),z.name,false)end
end
local h=U[(s()+z.slot+#G.seen)%#U+1]G.seen[#G.seen+1]=-s()if#G.seen>60 then table.remove(G.seen,1)end
return b(h[1],h[2])end
end,
[63]=function(bM,dG,aq,b,dH,dI,dJ,dQ,dT,dY,aB,G,a,r,bh,bi,aJ,ba,v,s,bc,an,F)
return function(z,aL)
local f=a.person
if f.energy<4 then a.err=b(false,'You are too tired to talk.');return false end
if not a.Week.spend(30)then return false end
f.energy=v(0,f.energy-3)local bJ,aK=z.tr,G.moodOf(z)local af=dJ[aL][bJ]
local e=aJ(z)if G.last[e]==aL and af>0 then af=af-1 end
G.last[e]=aL
if aL=='complain'and aK==4 then af=3 elseif aK==4 and af>1 then af=af-1 elseif aK==1 and af==1 then af=2 end
local a0=({[0]=-2,4,7,10})[af]G.said=nil
if aL=='joke'then
local Y=r(100)<=30+(f.stats[5]or 5)*4+af*9+(a.Goods and a.Goods.bonus('joke')or 0)G.said=bc(dG,z)G.line=bc(Y and dH or dT,z)a0=Y and 6+af*2 or(aK==4 or af==1)and-2 or 1
bh(f,Y and 7 or-2,Y and-6 or 2)elseif aL=='life'then
local n=G.known[e]or 0
if n<5 and z.trust>=dY[n+1]and(af>0 or z.trust>=25)then
local dr=dI[n+1]G.known[e]=n+1
G.line=G.fill(dr[(an(z.cid*7+z.slot,40+n,#dr))],z)a0=9
elseif n>=5 then G.line=b(false,'You know this life almost by heart. It is still pleasant to listen.');a0=4
else G.line=bc(bM.life,z);a0=n==0 and 1 or 2 end
bh(f,3,-3)elseif aL=='advice'then G.line=G.advice(z);bh(f,2,-2)elseif af==0 then G.line=bc(bM[aL],z);bh(f,-1,1)else
local dg=aL=='gossip'and a.Events and a.Events.news
if dg and r(4)==1 then G.line=b(false,'"Heard? ')..dg..b(false,'"')else G.line=bc(dQ[aL],z,bJ)end
if aL=='complain'then bh(f,2,-9)else bh(f,4,-3)end
end
if a0<0 then ba(z,-a0)else
local X,bx=aB.bond(z,F(a0*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not bx then a.err=b(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if aL=='gossip'and af>0 and G.other and r(8)==1 then
for X,c in ipairs(aq.contacts)do if c.name==G.other and c.cid==z.cid then c.trust=v(0,(c.trust or 14)-3);G.said=b(false,'Word reached the person you discussed: ')..bi(c.name)..b(false,' -3 trust.')end end
end
G.other=nil
if r(5)<=2 and G.askDay[e]~=s()then G.askDay[e]=s();G.question(z)end
return a0
end
end,
[64]=function(ca,I,aq,b,av,G,a,O)
return function(z,e)local h=ca[G.ask or 0];local l=h and h[2][e]
if not l then return false end
local f,aj=a.person,l[4]if aj and(aj.cash or 0)<0 and f.cash<-aj.cash then a.err=b(false,'Not enough money.');return false end
return I.tx(function()local n,bJ=l[2],tostring(z.tr)if l[5]and l[5]:find(bJ,1,true)then n=n+3 end
if l[6]and l[6]:find(bJ,1,true)then n=n-4 end
local c=aq.addContact(z.name,z.role,z.cid,0)c.trust=O((c.trust or 14)+n,0,100)local eR=aj and av.fx(f,aj,{n=z.name,f=z.fem,c=z.cid})or''G.said=nil
G.line=G.fill(l[3],z)..' '..b(false,'Trust ')..(n>0 and'+'or'')..n..'. '..eR
G.ask=nil
return true
end)end
end,
[65]=function(T,b,aB,G,a,v,s)
return function(z)local f=a.person
if f.energy<10 then a.err=b(false,'You need at least 10 energy.');return end
if f.learnDay==a.elapsed then a.err=b(false,'Enough lessons for today.');return end
if not a.Week.spend(60)then return end
f.learnDay=a.elapsed;f.energy=v(0,f.energy-7)local b1=T.gainCraft(f,z.craftId,z.trust>=55 and 3 or 2)local A=a.Jobs and a.Jobs.current
if A and A.craftId==z.craftId then A.weeklyPay=a.Jobs.effectivePay(f,A.basePay,z.craftId)end
aB.bond(z,5)G.said=nil
G.line=T.craftName(z.craftId)..': '..(b1 or T.craftLevel(f,z.craftId))..'/100. '..({b(false,'"Remember it with your hands, not your head."'),b(false,'"Again. And again. Now it is almost not a shame."'),b(false,'"Who taught you that? Oh, I did, yesterday."'),b(false,'"Spoiled it? Good. It is educational damage."')})[s()%4+1]
end
end,
[66]=function(aq,b,aB,G,a,k,O,s)
return function(z)local f=a.person
if f.cash<4 then a.err=b(false,'You need $4.');return end
if not a.Week.spend(60)then return end
f.cash=f.cash-4;f.satiety=O((f.satiety or 50)+32,0,100);f.mood=O((f.mood or 60)+7,0,100)local X,bx=aB.bond(z,13)
local dp=a.Items and a.Items.weeklyRoomRent(k.Cities()[z.cid])if dp then aq.record(z.cid,'rent','$'..dp..b(false,'/wk'),z.name,false)end
G.said=nil
G.line=not bx and b(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({b(false,'You ate the soup in silence and argued about the compote.'),b(false,'You shared lunch and talked about how the town lives.'),b(false,'The cutlets were of different sizes. You got the bigger one.'),b(false,'"You pay? Then a pie as well."')})[s()%3+1]
end
end,
[67]=function(I,b,aB,G,a,s)
return function(z)local f=a.person
if s()-(aB.helpedDay[z.name]or-99)<14 then a.err=b(false,'This friend helped you recently. Wait a couple of weeks.');return end
I.tx(function()aB.helpedDay[z.name]=s();f.hasRec=true
if f.cash<15 then f.cash=f.cash+12 end
a.log(b(false,'Friends'),z.name..b(false,' gave a recommendation.'))G.said=nil;G.line=b(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
end,
[68]=function(I,aq,b,G,a,O,J,aJ,K,s,F)
return function(z,V)local ak,f=a.Goods,a.person
local e=aJ(z)if s()-(G.gift[e]or-99)<7 then a.err=b(false,'One present a week, or it looks like a bribe.');return false end
local af,cF=ak.liking(V,z.tr)
return I.tx(function()if not ak.take(V)then return false end
G.gift[e]=s()local n=af==0 and-2 or K(18,F((5+cF^0.5*2)*(af==2 and 1.4 or 0.8)))local c=aq.addContact(z.name,z.role,z.cid,0)c.trust=O((c.trust or 14)+n,0,100)G.list,G.said=nil,nil
G.line=G.fill(af==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or af==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},z)..' '..b(false,'Trust ')..(n>0 and'+'or'')..n..'.'if a.Family and a.Family.p and a.Family.p.n==z.name and n>0 then a.Family.p.love=O(a.Family.p.love+J(n/2),0,100)end
return true
end)end
end,
[69]=function(ca,b,dN,aB,w,d0,G,a,O,J,ek,aJ,bA,et,v,K)
return function()local z,f=aB.selectedNpc,a.person
if not z or not f then a.screen='place';return end
z.trust=aB.findTrust(z.cid,z.name);z.tr=z.tr or 1
local aK=G.moodOf(z)a.header(z.name,z.age..b(false,' y · ')..z.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,z,aK==1 and 1 or aK==4 and 2 or nil)a.bold(134,72,aB.friendTier(z.trust),220,20);a.text(360,75,z.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,J(328*O(z.trust,0,100)/100),8)a.text(134,120,z.trait,332,18);a.text(134,145,b(false,'Today ')..w(dN[aK]),332,17)
a.text(134,170,z.place..b(false,' · known of their life: ')..(G.known[aJ(z)]or 0)..'/5',332,16)local d=210
if G.said then d=a.wrap(G.said,d,448,22,3)+4 end
if G.line then d=a.wrap(G.line,d,448,25,G.said and 4 or 6)+4 end
if G.ask then
d=a.wrap(G.askText,v(d+4,300),448,26,5)+10
for e,l in ipairs(ca[G.ask][2])do a.btn(8,d,464,58,w(l[1]),function()G.answer(z,e)end);d=d+64 end
a.bottom(function()G.ask=nil end);return
end
if G.list then
local U=a.Goods.gifts()
a.bold(16,366,b(false,'What to give?'),448,20)if#U==0 then a.wrap(b(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for e=1,K(8,#U)do local q=a.Items.def(U[e]);a.btn(8+(e-1)%2*236,396+J((e-1)/2)*58,228,52,b(q[2],q[3]),function()G.give(z,U[e])end)end
a.bottom(function()G.list=nil end);return
end
d=366
a.text(16,d-2,b(false,'Talk, half an hour:'),448,16)
for e,h in ipairs(d0)do a.btn(8+(e-1)%2*236,d+19+J((e-1)/2)*49,228,44,w(h[2]),function()G.say(z,h[1])end)end
d=d+219
local aP={{b(false,'Learn the trade'),bA},{b(false,'Lunch · $4, 1 h'),et}}if a.Goods then aP[#aP+1]={b(false,'Give a present...'),function()G.list=true end}end
if z.trust>=55 then aP[#aP+1]={b(false,'Ask for help'),ek}end
local be=a.Family
if be and be.p and be.p.n==z.name then aP[#aP+1]={b(false,'Family'),a.go('family')}elseif be and be.canCourt(z)then aP[#aP+1]={b(false,'Date · 2 h, $4'),function()be.court(z)end}end
local x=#aP>4 and 152 or 228
local cD=#aP>4 and 3 or 2
for e,l in ipairs(aP)do a.btn(8+(e-1)%cD*(x+4+(cD==2 and 4 or 0)),d+J((e-1)/cD)*49,x,44,l[1],function()l[2](z)end)end
a.bottom(function()a.open('place',3)end)end
end,
[70]=function(ak,a,k,db,v,cF,an,F)
return function(p,q)local i=ak[q[1]]if not i or not p then return cF(p,q)end
local u=1
if i.here then u=p.id and p.id%10==i.here and 0.8 or 1.45
else
u=db(p,i)and 0.65 or 1+(an((p.id or 1)*53+q[1],8,31)-16)/100
if p.class==1 and not db(p,i)then u=u*1.12 end
if i.south then u=u*(k.Z(p.cells[1])==3 and 0.6 or k.Z(p.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then u=u*a.Events.priceMult(p,q[1])end
return v(1,F(q[6]*u))end
end,
[71]=function(I,aI,Z,al,b,bo,a,k)
return function(g,V)local f,q,p=a.person,aI[V],k.Cities()[g]
if not f or not q or not p or p.ghost or not al.hasItem(V)then return false end
local aa=bo.swapActiveTown(g)local au=Z.payout(p,V)if(aa.cash or 0)<au then return false,b(false,'Shop out of cash')end
return I.tx(function()if V==1 then f.rations=f.rations-1 elseif V==2 then f.meds=f.meds-1 elseif V==7 then f.tent=false
else Z.take(V)end
f.cash=f.cash+au;aa.cash=aa.cash-au;aa.stock[V]=(aa.stock[V]or 0)+1;aa.dirty=true
return true
end)end
end,
[72]=function(I,aI,aN,ak,Z,al,aq,b,av,w,a,k,O,r,K,F)
return function(V)local f,i,q=a.person,ak[V],aI[V]if not i or i.k~='now'or(al.bag[V]or 0)<=0 then return false end
if i.fx.satiety and f.satiety>=96 and not i.fx.mood then a.err=b(false,'You are full.');return false end
return I.tx(function()
Z.take(V)local p=''if i.lottery then
local W=r(1000)local cO=W<=2 and 250 or W<=12 and 40 or W<=50 and 10 or W<=143 and 3 or 0
p=cO>0 and av.fx(f,{cash=cO,mood=cO>=10 and 12 or 5},{})..b(false,' The number matched!')or av.fx(f,{mood=-1},{})..' '..({b(false,'No luck. But the paper is good.'),b(false,'One digit short. As for everybody.'),b(false,'The ticket next to yours won.')})[r(3)]
else
p=av.fx(f,i.fx,{})if i.risk and r(100)<=i.risk[1]then p=p..' '..av.fx(f,i.risk[2],{})..' '..w(i.risk[3])end
if i.kids and a.Family then local n=0;for X,e in ipairs(a.Family.atHome())do e.bond=O(e.bond+i.kids,0,100);n=n+1 end;if n>0 then p=p..b(false,' The children are delighted.')end end
if i.guide then
local U,o,d={},k.xy(a.hero)for D,c in ipairs(k.Cities())do if not c.ghost and c.cells[1]and c.cells[1]~=a.hero and not aq.visited[D]then local l,H=k.xy(c.cells[1]);U[#U+1]={math.abs(l-o)+math.abs(H-d),D}end end
table.sort(U,function(l,H)return l[1]==H[1]and l[2]<H[2]or l[1]<H[1]end)
for e=1,K(2,#U)do
local c=k.Cities()[U[e][2]]aq.record(U[e][2],'jobs',b(false,'about $')..F((aN.meanWeeklyWage(c)or 20)*(aN.econState(c).mult or 1))..b(false,' a week'),b(false,'guidebook'),false)aq.record(U[e][2],'rent','$'..al.weeklyRoomRent(c)..b(false,'/wk'),b(false,'guidebook'),false)
p=p..(e==1 and b(false,' Noted: ')or', ')..k.title(c)end
if#U>0 then p=p..'.'end
end
end
Z.line=b(q[2],q[3])..'. '..p
a.err=Z.line
return true
end)end
end,
[73]=function(aI,cR,cU,ak,Z,a,k,v,ev,an,F)
return function(g)local U,p,b2={},k.Cities()[g],ev()if not p or p.ghost then return U end
for e=1,p.class+1 do
local V=cU-1+an(g*41+e*17,b2+3,cR)for X=1,cR do local i,q=ak[V],aI[V];if i.k=='keep'and i.n>=30 and not i.here and q[6]>=5 and a.year>=q[7]and not(q[10]and a.year>q[10]+25)then break end;V=V>=#aI and cU or V+1 end
local aJ=g..':'..b2..':'..V
if not Z.sold[aJ]then Z.sold[aJ]=nil;local cp;for X,E in ipairs(U)do cp=cp or E.id==V end;if not cp then U[#U+1]={id=V,key=aJ,pr=v(1,F(aI[V][6]*(0.3+an(V+g,b2,20)/100))),dud=an(V*3+g,b2+1,100)<=22}end end
end
return U
end
end,
[74]=function(I,aI,ak,Z,T,al,b,bo,a,J,v)
return function(g,ab)local f,q,i=a.person,aI[ab.id],ak[ab.id]if f.cash<ab.pr then return false,b(false,'Not enough money')end
if(al.bag[ab.id]or 0)>0 then return false,b(false,'You already have one.')end
if not i.home and not al.canWear(ab.id)and(T.curWeight(f)+q[4]>T.maxWeight(f)or T.curVolume(f)+q[5]>T.maxVolume(f))then return false,b(false,'Does not fit in your bag.')end
return I.tx(function()f.cash=f.cash-ab.pr;Z.sold[ab.key]=1
if i.home then local aa=bo.swapActiveTown(g);aa.locker[ab.id]=(aa.locker[ab.id]or 0)+(ab.dud and 0 or 1);aa.dirty=true
elseif not ab.dud then al.bag[ab.id]=1;Z.w[ab.id]=v(4,J(i.n/2))end
a.err=ab.dud and b(false,'At home it fell into parts, some of them spare. The seller is gone.')or i.home and b(false,'Bought and put in storage (Housing).')or b(false,'Lucky: it will serve a while.')
return true
end)end
end,
[75]=function(aI,dC,ak,Z,T,al,b,bo,w,a,k,J)
return function()local g,p,f=k.S(a.hero),k.city(a.hero),a.person
if not g or not p then a.screen='place';return end
local aa=Z.restock(bo.swapActiveTown(g))a.header(b(false,'Shops'),b(false,'Bag ')..T.curWeight(f)..'/'..T.maxWeight(f)..b(false,' kg, ')..T.curVolume(f)..'/'..T.maxVolume(f)..b(false,' L · till $')..(aa.cash or 0))
local a1={{},{},{},{},{},{},{},{}}for X,q in ipairs(aI)do
if a.year>=q[7]and((aa.stock[q[1]]or 0)>0 or al.hasItem(q[1]))then local U=a1[Z.dep(q[1])];U[#U+1]=q end
end
local eI=Z.used(g)a1[8]=eI
Z.d=Z.d or 1
for e=1,8 do
local o,d=8+(e-1)%4*117,68+J((e-1)/4)*45
a.btn(o,d,113,41,w(dC[e])..' '..#a1[e],function()Z.d=e;a.page=1 end)if e==Z.d then a.ink(o+5,d+35,103,4)end
end
local ax=a1[Z.d]if#ax==0 then
a.wrap(p.ghost and b(false,'Empty shelves: nothing gets delivered here.')or b(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local l,H=a.pager(634,#ax,5)for e=l,H do
local d=162+(e-l)*93
a.card(8,d,464,88)if Z.d==8 then
local ab=ax[e];local q=aI[ab.id]a.bold(16,d+5,b(q[2],q[3]),300,19);a.text(318,d+7,b(false,'new $')..al.localPrice(p,q),146,16,true)a.text(16,d+28,al.note(ab.id),446,16)
a.text(16,d+58,b(false,'used, no promises'),320,16)a.btn(344,d+46,126,40,b(false,'Buy $')..ab.pr,function()local Y,u=Z.buyUsed(g,ab);if not Y then a.err=u end end)else
local q=ax[e];local V=q[1]local cE,b4,bZ,i=al.localPrice(p,q),aa.stock[V]or 0,al.hasItem(V),ak[V]
local eQ=i and(cE<=q[6]*0.8 and b(false,' · cheap')or cE>=q[6]*1.25 and b(false,' · dear'))or''a.bold(16,d+5,b(q[2],q[3]),270,19)a.text(288,d+7,q[4]..b(false,' kg · ')..q[5]..b(false,' L')..eQ,178,16,true)a.text(16,d+28,al.note(V),446,16)
local a9=bZ and i and i.n and Z.w[V]a.text(16,d+58,(b4>0 and b4..b(false,' left')or'')..(a9 and b(false,' wk ')..a9 or bZ and(al.worn(V)and b(false,' worn')or b(false,' owned'))or''),120,16)local dh=i and i.k=='now'if bZ and dh then a.btn(138,d+46,100,40,b(false,'Use'),function()Z.use(V)end)
elseif b4>0 and not q[9]and not dh then
a.btn(138,d+46,100,40,b(false,'Store it'),function()local Y,aQ=al.buy(g,V,true);a.err=Y and b(false,'Bought and put in storage (Housing).')or aQ
end)end
if bZ and not q[9]then a.btn(241,d+46,114,40,b(false,'Sell $')..Z.payout(p,V),function()local Y,aQ=al.sell(g,V);a.err=not Y and(aQ or b(false,'Not bought here.'))or nil end)end
if b4>0 then a.btn(358,d+46,112,40,b(false,'Buy $')..cE,function()local Y,aQ=al.buy(g,V,false);if not Y then a.err=aQ end end)end
end
end
a.bottom(a.go('place'))end
end,
[76]=function(I,m,aZ,T,b,a,bp,bV,r,cB,s,bF,bH)
return function()if m.reh==s()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if bH(14)then return false end
if not bp.spend(120)then return false end
return I.tx(function()local f=a.person
m.reh=s();f.energy=f.energy-14
T.gainCraft(f,aZ,bF()<50 and 2 or 1)m.tie=bV(m.tie+5+r(4));cB(1)for X,u in ipairs(m.m)do if r(3)==1 then u.s=bV(u.s+1)end end
a.err=#m.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..m.tie..'.'return true
end)end
end,
[77]=function(I,m,aZ,T,b,w,cW,cX,a,bp,O,r,s,F,bF,bH)
return function(e)if bH(18)then return false end
if m.wr and s()-m.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(s()-m.wr)..'.';return false end
if not bp.spend(180)then return false end
return I.tx(function()local f=a.person
f.energy=f.energy-18;m.wr=s()local p=w(cW[r(#cW)])..' '..w(cX[r(#cX)])local eK=math.abs((f.mood or 60)-55)/15+(f.stress or 0)/40
local h=O(F(1+bF()/16+(f.stats[4]+f.stats[6])/6+eK+r(4)-3),1,10)
if#m.songs>=8 then local x=1;for D,j in ipairs(m.songs)do if j.q<m.songs[x].q then x=D end end;table.remove(m.songs,x)end
m.songs[#m.songs+1]={t=p,k=e,q=h,h=0}T.gainCraft(f,aZ,1)a.err='«'..p..'»: '..(h>=9 and b(false,'everyone fell silent, then asked to hear it again.')or h>=6 and b(false,'a good song.')or h>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..p..'».')return true
end)end
end,
[78]=function(m,bP,w,a,an)
return function(g)local ay,bC={},a.year*12+a.current()for e=1,3 do
local j=g*71+e*13
local N=an(j,bC,2)==1
local n=w((N and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[an(j,bC+3,4)])..' '..w(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[an(j,bC+4,6)])
local by;for X,u in ipairs(m.m)do if u.n==n then by=true end end
if not by then ay[#ay+1]={n=n,f=N,i=an(j,bC+1,#bP),s=15+an(j,bC+2,60),h=70,c=g}end
end
return ay
end
end,
[79]=function(I,m,bn,aO,b,y,a,k,r,J,cy,s,F,bH)
return function(e)local f,g=a.person,k.S(a.hero)if not g or k.Cities()[g].ghost then return false end
local L=aO[e]if#m.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if m.last[g]and s()-m.last[g]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(m.pop[g]or 0)<L[6]then a.err=b(false,'This hall wants a name people know: you need ')..L[6]..b(false,', you have ')..J(m.pop[g]or 0)..'.';return false end
if f.cash<L[3]then a.err=b(false,'The rent is ')..a.dollars(L[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if bH(26)then return false end
return I.tx(function()
f.cash=f.cash-L[3]local h={};for D=1,5 do h[D]=r(#bn);for A=1,D-1 do if h[A]==h[D]then h[D]=h[D]%#bn+1 end end end
m.gig={c=g,k=e,i=1,q=h,p=0,n=y.crowd(g,e),hall=12+F(cy()),air=70}a.screen='gig';return true
end)end
end,
[80]=function(I,m,bM,aZ,dD,aO,T,b,y,w,a,k,bp,cY,bV,O,r,J,v,cB,s,F,eM)
return function(l)local i,f=m.gig,a.person
if not i or i.done then return end
I.tx(function()if l==5 then if i.big then a.err=b(false,'The big song has been played tonight.');return false end;i.big=true end
local L,bq,bl=y.effect(l)if i.air+bq<0 then i.say=b(false,'No strength left: you lost it halfway and finished on your feet.')elseif bl then i.say=w(dD[l])elseif L>4 then i.say=b(false,'Polite applause.')else i.say=w(bM[l])end
L=L+r(5)-3
i.hall=O(i.hall+L,0,100);i.air=O(i.air+bq,0,100);i.prev=l;i.p=i.p+(bl and 3 or 0)i.i=i.i+1
if i.i>5 then
local L=aO[i.k]local a3=O(i.hall/100,0,1)local b3=m.last[i.c]and s()-m.last[i.c]<28
local ej=F(i.n*L[4]/100*(i.k==1 and a3*1.6 or 1))
local cA=F(ej/(1+#m.m*0.2))local az=F(a3*(6+i.k*4)*(b3 and 0.3 or 1)*(1-(m.pop[i.c]or 0)/160)-(a3<0.3 and 4 or 0))f.cash=f.cash+cA;f.energy=v(3,f.energy-26);f.mood=O((f.mood or 60)+F(a3*16-4),0,100);f.stress=O((f.stress or 0)+F(6-a3*14),0,100)
cY(i.c,az);if az>0 then eM(i.c,az)end
m.last[i.c]=s();m.n=m.n+1;m.best=v(m.best,i.n);cB(a3>0.5 and 6 or-4)T.gainCraft(f,aZ,2);for X,j in ipairs(m.songs)do j.h=bV(j.h+F(j.q*a3*L[2]^0.3/2))end
if a.Politics and az>2 then a.Politics.addFame(i.c,J(az/3))end
i.done,i.got,i.up,i.gr=true,cA,az,a3
m.tour[i.c]=s()local n=0;for c,q in pairs(m.tour)do if s()-q>70 then m.tour[c]=nil else n=n+1 end end
if n>=5 then
m.tour={};m.tours=(m.tours or 0)+1
local dl=20+y.fame()*4;f.cash=f.cash+dl;i.tour=dl
for c in pairs(m.pop)do cY(c,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),k.title(k.Cities()[i.c])..', '..a.lower(w(L[1]))..b(false,': public ')..i.n..', +'..a.dollars(cA)..'.')
bp.spend(180)end
return true
end)end
end,
[81]=function(I,m,b,a,k,a4,cy,s,F)
return function()local j,f=a4(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#m.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if m.rd and s()-m.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(s()-m.rd)..'.';return false end
if f.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if k.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return I.tx(function()f.cash=f.cash-60;m.rd=s()local h=0;for X,o in ipairs(m.songs)do h=h+o.q end;h=h/#m.songs*0.5+cy()*0.5
m.recs[#m.recs+1]={t=j.t,q=F(h*10),w=40}
if#m.recs>4 then table.remove(m.recs,1)end
a.err=b(false,'The record ')..j.t..b(false,' is out. It pays every week while people remember it.')a.log(b(false,'Music'),a.err);return true
end)
end
end,
[82]=function(a)
return function(D)local M=a.Pen
return function(P,Q,e)
if D==1 then M.limb(P(4),Q(70),0.8*e,P(30),Q(78),0.8*e,1);M.ball(P(6),Q(70),6*e,4,4*e);M.path({P(0),Q(84),P(28),Q(62)})elseif D==2 then M.ball(P(-20),Q(52),10*e,2,2.5*e);M.ball(P(20),Q(56),12*e,2,2*e);M.ball(P(0),Q(26),17*e,3);M.box(P(-30),Q(52),20*e,22*e);M.path({P(20),Q(56),P(20),Q(4)})
elseif D==3 then M.limb(P(14),Q(96),1.4*e,P(14),Q(54),1.6*e,1);M.shape({P(4),Q(58),P(24),Q(58),P(22),Q(42),P(30),Q(22),P(22),Q(4),P(6),Q(4),P(-2),Q(22),P(6),Q(42)},3,2)elseif D==4 then M.shape({P(8),Q(84),P(30),Q(84),P(38),Q(90),P(38),Q(76),P(30),Q(81),P(8),Q(81)},1);M.box(P(14),Q(82),10*e,6*e)
elseif D==5 then for h=-3,3 do M.path({P(h*3),Q(72),P(h*3),Q(50)})end;M.box(P(-12),Q(73),24*e,24*e);M.box(P(-18),Q(75),6*e,28*e);M.box(P(12),Q(75),6*e,28*e)elseif D==6 then M.box(P(-26),Q(44),52*e,5*e);for h=0,8 do M.path({P(-24+h*6),Q(44),P(-24+h*6),Q(39)})end;M.shape({P(-28),Q(39),P(28),Q(39),P(28),Q(4),P(-28),Q(4)},4)
elseif D==7 then M.ball(P(12),Q(80),2.6*e,1);M.path({P(12),Q(79),P(12),Q(2)});M.path({P(13),Q(79),P(13),Q(2)});M.path({P(4),Q(1),P(20),Q(1)})else M.limb(P(6),Q(54),1.2*e,P(34),Q(72),1.2*e,1);M.ball(P(4),Q(53),4*e,1);M.ball(P(-3),Q(50),9*e,3);M.ball(P(8),Q(56),7*e,3)end
end
end
end,
[83]=function(m,a,O,J,eo,K,F)
return function(d,i)local M=a.Pen
local n=1+#m.m;local dd=i and J((i.hall or 0)/25)or 1
d=d+a.oy
local bX=O(F((i and i.n or 8)^0.5*1.3),4,17)M.show('stage'..n..dd..bX..(i and i.i or 0),8,d,471,d+200,function()for aR=0,1 do for e=1,bX-aR do
local o=240+(e-(bX-aR+1)/2)*448/bX;local ao=d+186-aR*13
if e*7%5<dd then local C=e%2==0 and 1 or-1;M.limb(o+C*8,ao+12,3,o+C*13,ao-17,2.5,1);M.ball(o+C*13,ao-20,3,2)end
local cu=(e*5+aR)%4
if cu==0 then M.shape({o-14,ao-3,o+14,ao-3,o+14,ao-5,o+8,ao-5,o+7,ao-12,o-7,ao-12,o-8,ao-5,o-14,ao-5},1)elseif cu==1 then M.ball(o,ao-9,4,1)end
M.ball(o,ao,8,cu==3 and 2 or 1);M.shape({o-14,ao+26,o-13,ao+13,o-5,ao+8,o+5,ao+8,o+13,ao+13,o+14,ao+26},aR==0 and 1 or 4)end end
M.lines(34,d+148,412,12,3);M.box(34,d+146,412,16);M.solid(30,d+143,420,4)for e=0,8 do local o=60+e*45;M.ball(o,d+141,6,2,4)end
for e=1,n do
local o=240+(e-(n+1)/2)*K(86,330/n);local u=m.m[e-(e>(n+1)/2 and 1 or 0)];local aW=e==J((n+1)/2)local p=aW and a.person or u or m.m[1];if aW then u=nil else u=m.m[e<J((n+1)/2)and e or e-1]end
M.man(o,d+141,92,{coat=aW and 1 or e%2==0 and 3 or 2,legs=1,fem=aW and a.person.female or u and u.f,hat=aW and'bowler'or nil,arms=u and u.i==6 and{12,46,-14,46}or u and u.i==4 and{16,80,10,80}or{17,62,-4,54},hold=eo(u and u.i or 8),step=e%2==1})
end
for e=0,10 do M.path({90+e*30,d+122,46+e*39,d+143})end;M.path({80,d+122,400,d+122});M.mark({80,d+122,400,d+122,450,d+143,30,d+143})for C=-1,1 do for h=0,1 do M.ball(240+C*30,d+32+h+(C==0 and 5 or 0),4,2,6)end end
M.shape({196,d+40,284,d+40,264,d+50,216,d+50},3);for e=0,6 do M.path({208+e*11,d+50,208+e*11,d+56})end;M.path({240,d+20,240,d+40});M.path({200,d+40,240,d+20,280,d+40})
for C=-1,1,2 do local o=240+C*232
local f={o,d+6,o-C*96,d+6,o-C*88,d+50,o-C*62,d+92,o-C*34,d+108,o-C*52,d+143,o,d+143}for e=1,8 do M.path({o-C*e*11,d+20,o-C*e*9,d+56,o-C*e*4.4,d+106});M.path({o-C*e*4.4,d+110,o-C*e*6,d+143})end
M.shape({o,d+103,o-C*37,d+104,o-C*35,d+111,o,d+110},1);M.shape(f,2)
end
for e=0,7 do local o=8+e*58;M.shape({o,d+5,o+58,d+5,o+50,d+18,o+29,d+25,o+8,d+18},3,1)end
M.solid(8,d,464,5)M.path({120,d+122,120,d+90,170,d+78,210,d+92,262,d+72,310,d+90,360,d+80,360,d+122})M.ball(318,d+66,12,4);M.box(8,d,463,200)end)
end
end,
[84]=function(I,m,bn,cS,aO,b,y,w,a,k,a4,F,cJ)
return function()local i=m.gig
if not i then a.screen='band';return end
if not i.done and a.Rules.gate('gig')then return end
if not i.done then y.effect(1)end
a.header(k.title(k.Cities()[i.c])..', '..a.lower(w(aO[i.k][1])),b(false,'public ')..i.n..(i.done and''or b(false,' · number ')..i.i..b(false,' of 5')))
cJ(70,i)if a.dry then return end
if i.done then
a.bold(16,290,i.gr>0.75 and b(false,'They would not let you go')or i.gr>0.5 and b(false,'A good night')or i.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local d=a.wrap((i.say or'')..' '..b(false,'Your share is ')..a.dollars(i.got)..b(false,'. Fame in town ')..(i.up>=0 and'+'or'')..i.up..b(false,', now ')..F(m.pop[i.c]or 0)..'.',340,444,28)
if i.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(i.tour)..b(false,', people talk of you everywhere.'),d+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()I.tx(function()m.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(false,'Hall'),i.hall,100);a.bar(304,b(false,'Strength'),i.air,100)a.Rules.mark('gig',440,332)a.wrap(i.say or b(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(w(bn[i.q[i.i]][1]),378,444,23,2)local du=i.i<5 and bn[i.q[i.i+1]][2]if du then a.text(16,428,b(false,'After that they seem to want: ')..a.lower(w(cS[du]))..'.',448,16)end
for e,q in ipairs(cS)do
local er=e==5 and a4()and'«'..a4().t..'»'or w(q);local d=452+(e-1)*46
local L,bq,bl=y.effect(e)a.card(8,d,464,43,function()y.number(e)end)if bl then a.ink(16,d+15,12,12)end
a.bold(36,d+10,er,236,18)a.text(272,d+11,e==5 and i.big and b(false,'already played')or b(false,'hall ')..(L>=0 and'+'or'')..L..b(false,', strength ')..(bq>0 and'+'or'')..bq,190,16)
end
end
end,
[85]=function(m,b,y,ce,bf,w,a,cJ)
return function()a.header(b(false,'Music'),b(false,'your name on the poster'))m.pick=m.pick or{n=1,s=1}cJ(72)local d=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local aa=bf[m.pick.s]a.btn(8,d,464,60,b(false,'Name: ')..w(ce[m.pick.n])..' ›',function()m.pick.n=m.pick.n%#ce+1 end)a.btn(8,d+68,464,60,b(false,'Play: ')..a.lower(w(aa[1]))..' ›',function()repeat m.pick.s=m.pick.s%#bf+1 until a.year>=bf[m.pick.s][2]and a.year<=bf[m.pick.s][3]end)
a.btn(8,d+136,464,70,b(false,'Face the public'),function()y.start(w(ce[m.pick.n]),m.pick.s);m.pick=nil end)a.bottom(a.back)end
end,
[86]=function(m,aO,y,cg,k,s,F)
return function(g)local U={}for e,p in ipairs(k.Cities())do if e~=g and not p.ghost then
local H;for X,cM in ipairs(cg.listTickets(g,e))do if cM.seats>0 and(not H or cM.fare<H.fare)then H=cM end end
if H then
local bx=not m.last[e]or s()-m.last[e]>=28
local b_=1;for X,L in ipairs(y.halls(e))do if(m.pop[e]or 0)>=aO[L][6]then b_=L end end
U[#U+1]={c=e,tk=H,cost=F(H.fare*(1+#m.m*0.2)),fresh=bx,gain=F(y.crowd(e,b_)*aO[b_][4]/100/(1+#m.m*0.2))-aO[b_][3]}
end
end end
table.sort(U,function(l,H)if l.fresh~=H.fresh then return l.fresh end;local o,d=l.gain-l.cost,H.gain-H.cost;if o~=d then return o>d end;return l.c<H.c end)return U
end
end,
[87]=function(m,aZ,aO,bP,a_,b,y,bf,w,a,k,v,s,F,eG,bF,eN)
return function()if not m.on then return eN()end
if m.gig then a.screen='gig';return end
local g,f=k.S(a.hero),a.person
if g and k.Cities()[g].ghost then g=nil end
a.header('«'..m.name..'»',y.rank()..b(false,' · concerts ')..m.n)
a.text(16,78,w(bf[m.st][1])..b(false,' · mastery ')..bF()..(#m.m>0 and b(false,' · harmony ')..m.tie or''),448,18)a.bar(106,b(false,'Fame'),y.fame(),100)a.text(16,132,(m.roy or 0)>0 and b(false,'Records bring ')..a.dollars(m.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not g then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local d=a.wrap(b(false,'In this town you are known at ')..F(m.pop[g]or 0)..b(false,' of 100. ')..(m.last[g]and s()-m.last[g]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for X,e in ipairs(y.halls(g))do local L=aO[e]a.btn(8,d,464,62,w(L[1])..((m.pop[g]or 0)<L[6]and b(false,' · fame needed ')..L[6]or b(false,' · public ')..y.crowd(g,e)..(L[3]>0 and b(false,' · rent ')..a.dollars(L[3])or'')),function()y.play(e)end);d=d+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),y.rehearse)end
elseif a.filter==2 then
local U=g and eG(g)or{}if#U==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local l,H=a.pager(618,#U,5)for e=l,H do local W=U[e];local d=208+(e-l)*80
a.card(8,d,464,74,function()y.go(W)end)a.bold(20,d+11,k.title(k.Cities()[W.c]),250,20)a.text(20,d+42,b(false,'fame ')..F(m.pop[W.c]or 0)..(W.fresh and b(false,' · takings about ')..a.dollars(v(1,W.gain))or b(false,' · played lately')),300,17)
a.bold(330,d+25,b(false,'Go · ')..a.dollars(W.cost),130,18)end
elseif a.filter==3 then
for e,j in ipairs(m.songs)do local d=206+(e-1)*37
a.text(16,d+6,'«'..j.t..'», '..w(a_[j.k]),290,18)for h=1,10 do if h<=j.q then a.ink(316+h*14,d+9,10,12)else a.box(316+h*14,d+9,10,12)end end end
if#m.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for e=1,3 do a.btn(8+(e-1)*157,512,150,60,b(false,'New ')..a.lower(w(a_[e])),function()y.compose(e)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),y.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local d=206
for e,u in ipairs(m.m)do
a.card(8,d,464,66);a.Face.who(13,d+3,0.54,{name=u.n,cid=u.c or 1,fem=u.f,craftId=aZ},u.h>70 and 1 or u.h<30 and 2 or nil)a.bold(80,d+8,u.n,240,19);a.text(80,d+36,w(bP[u.i])..' '..u.s..b(false,' · spirits ')..u.h,260,17)a.btn(352,d+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),u.n..b(false,' will leave and the others will not like it.'),function()y.fire(e)end)end)
d=d+71
end
if g and#m.m<4 then
local U=y.people(g)a.bold(16,d+2,#U>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);d=d+28
for X,u in ipairs(U)do if d<620 then
a.card(8,d,464,60);a.Face.who(13,d+2,0.48,{name=u.n,cid=u.c,fem=u.f,craftId=aZ})a.bold(80,d+7,u.n,240,19);a.text(80,d+33,w(bP[u.i])..b(false,', plays at ')..u.s..b(false,' of 100'),260,17)a.btn(352,d+8,112,44,b(false,'Invite'),function()y.hire(u)end);d=d+65 end end
elseif not g then a.text(16,d+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
end,
[88]=function(dP,w,k,an)
return function(g)local p=k.Cities()[g]local n=(dP.dead[g]or 0)local bi=w(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[an(g*7,731+n,6)])local ew=w(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[an(g*11,733+n,7)])
return bi..' '..ew,12+p.class*14+(10-(p.d and p.d.safe or 5))*3+an(g,735+n,15)end
end}